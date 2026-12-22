## Brassinosteroids

Brassinosteroids (BRs) are polyhydroxylated steroidal plant hormones. They promote cell elongation and division, vascular differentiation, photomorphogenesis, fertility, and stress adaptation. Unlike animal steroids, they are perceived at the cell surface by a leucine-rich-repeat receptor kinase (BRI1), and the signal runs through a phosphorylation cascade that controls the stability and localization of the BZR1/BES1 transcription factors.

**Key Points**

- Brassinolide (BL, $\mathrm{C_{28}H_{48}O_6}$) is the most active natural BR. Its precursor castasterone (CS, $\mathrm{C_{28}H_{48}O_5}$) is the dominant active BR in some species, including rice.
- BRs are synthesized from the membrane sterol campesterol through a network of cytochrome P450 reactions (CYP90, CYP85, CYP724 families) and one 5$\alpha$-reductase (DET2). Mutants lacking these enzymes are dwarfs rescued by BL.
- BRs act mostly locally, near where they are made. Long-distance transport is limited and species-dependent.
- The receptor is BRASSINOSTEROID INSENSITIVE1 (BRI1), a plasma-membrane receptor kinase. BL binds its extracellular domain and promotes association with SERK co-receptors such as BAK1.
- Without BR, the GSK3-like kinase BIN2 phosphorylates BZR1 and BES1, which keeps them in the cytoplasm and marks them for degradation. With BR, BIN2 is inhibited, the phosphatase PP2A dephosphorylates BZR1/BES1, and they enter the nucleus to regulate thousands of genes.
- BZR1/BES1 also repress the BR biosynthetic genes (*DWF4*, *CPD*, *ROT3*, *BR6ox1*), giving strong negative feedback that stabilizes BR levels.
- BR dose responses are often bell-shaped. Low concentrations promote growth, and high concentrations inhibit it in some tissues such as roots.
- Applications include BR-deficient semi-dwarf and erect-leaf cereal alleles, BR biosynthesis inhibitors such as brassinazole (research use), and BR sprays for stress tolerance, where results vary widely.

### Discovery and History

- **1970:** Mitchell and colleagues described growth-promoting lipid extracts ("brassins") from rape (*Brassica napus*) pollen.
- **1979:** Grove and colleagues isolated about 4 mg of crystalline brassinolide from roughly 40 kg of bee-collected rape pollen and determined its structure.
- **1980s to early 1990s:** Related compounds, including castasterone, were identified in many species. BRs were shown to be widespread, and a rice lamina inclination bioassay was developed.
- **1991 to 1996:** Arabidopsis dwarf mutants (*det2*, *cpd*, *dwf4*) and BR-insensitive mutants (*bri1*) established that BRs are endogenous hormones. *DET2* was cloned and found to encode a steroid 5$\alpha$-reductase homolog.
- **1997:** *BRI1* was cloned and found to encode a leucine-rich-repeat receptor kinase.
- **2000s:** BAK1 was identified as a co-receptor. BIN2, BSU1, BZR1, and BES1 were identified and ordered into a pathway. BL binding to the BRI1 ectodomain was demonstrated (2005).
- **2011 to 2013:** Crystal structures of the BRI1 ectodomain with BL, and of the BRI1–BL–SERK complex, showed how the steroid acts as a "molecular glue" between receptor and co-receptor.

### Chemical Structure

BRs are C27, C28, or C29 steroids with a 5$\alpha$-cholestane skeleton, named by the number of carbons in the side chain.

| Compound | Features | Activity |
| --- | --- | --- |
| Brassinolide (BL) | 7-oxa-6-ketone lactone in ring B, 2$\alpha$,3$\alpha$-diol, 22R,23R-diol, 24S-methyl | Highest in most bioassays |
| Castasterone (CS) | 6-ketone in ring B (no lactone), 2$\alpha$,3$\alpha$-diol, 22R,23R-diol | Lower than BL in many assays. It is the end product and main active BR in some species (e.g., rice) |
| Typhasterol, teasterone | 3$\beta$ or 3$\alpha$ hydroxyl, 2-deoxy | Biosynthetic intermediates with weak activity |
| 6-Deoxo-BRs | No oxygen at C-6 | Intermediates of the late C-6 oxidation route |
| 24-Epibrassinolide, 28-homobrassinolide | Synthetic or minor natural analogs | Used in research and agriculture |

Structural features required for high activity include:

- the 2$\alpha$,3$\alpha$-vicinal diol in ring A,
- the 22R,23R-vicinal diol in the side chain,
- an oxygenated ring B (a 6-ketone or 7-oxa-6-ketone lactone),
- a trans A/B ring junction (5$\alpha$).

Natural BRs occur at very low levels (pollen and immature seeds are richest, vegetative tissues often contain picogram to low-nanogram amounts per gram fresh weight, varying by species).

### Biosynthesis

**Sterol precursors**

BRs derive from the plant sterol campesterol. The upstream sterol pathway runs from cycloartenol through steps that include FACKEL (FK), HYDRA1 (HYD1), STEROL METHYLTRANSFERASE enzymes, DWF7/STE1, DWF5, and DWF1/DIM. Mutants in these genes show dwarfism that BL partly or wholly rescues, but some (for example *fk*) also show defects from altered membrane sterol composition that BL cannot rescue.

**Core BR pathway**

1. Campesterol is converted to campestanol, a step requiring the 5$\alpha$-reductase DET2.
2. Campestanol is converted to castasterone by two parallel routes, which differ in when C-6 oxidation occurs:
   - **Late C-6 oxidation route:** campestanol $\rightarrow$ 6-deoxocathasterone $\rightarrow$ 6-deoxoteasterone $\rightarrow$ 3-dehydro-6-deoxoteasterone $\rightarrow$ 6-deoxotyphasterol $\rightarrow$ 6-deoxocastasterone $\rightarrow$ castasterone.
   - **Early C-6 oxidation route:** campestanol $\rightarrow$ 6-oxocampestanol $\rightarrow$ cathasterone $\rightarrow$ teasterone $\rightarrow$ 3-dehydroteasterone $\rightarrow$ typhasterol $\rightarrow$ castasterone.
3. Castasterone is converted to brassinolide by a Baeyer–Villiger oxidation catalyzed by CYP85A2 (BR6ox2). In Arabidopsis, BL is the final product, while in rice CS accumulates because BL is barely detectable.

The routes are connected by shared cytochrome P450 enzymes and form a metabolic grid, not a single line.

| Enzyme (Arabidopsis) | Reaction | Notes |
| --- | --- | --- |
| DET2 | 5$\alpha$-Reduction (campesterol side to campestanol) | First committed BR-specific step |
| DWF4 / CYP90B1 | C-22 hydroxylation | A major regulated, rate-limiting step. Its overexpression increases growth |
| CYP90C1 (ROT3), CYP90D1 | C-23 hydroxylation | Partly redundant, allow a shortcut that bypasses some intermediates |
| CPD / CYP90A1 | Originally described as C-23 hydroxylase, later shown to catalyze C-3 oxidation | Step assignments have been revised in the literature |
| CYP85A1, CYP85A2 | C-6 oxidation, and (A2) conversion of CS to BL | Key to the final steps |

Which route predominates varies by species and tissue. In Arabidopsis and tomato the late C-6 route is often dominant. Individual enzyme step assignments continue to be refined.

```mermaid
flowchart TD
    SQ["Sterol pathway (FK, HYD1, DWF7, DWF5, DWF1)"] --> CAMP["Campesterol"]
    CAMP -->|"DET2 (5-alpha reductase) and related steps"| CAMPA["Campestanol"]
    CAMPA -->|"DWF4 (C-22 hydroxylation)"| DOCT["6-deoxocathasterone"]
    DOCT -->|"CYP90C1 / CYP90D1 (C-23 hydroxylation)"| DOT["6-deoxoteasterone"]
    DOT -->|"CPD / CYP90A1 (C-3 oxidation)"| D3["3-dehydro-6-deoxoteasterone"]
    D3 --> DOTY["6-deoxotyphasterol"]
    DOTY -->|"C-2 hydroxylation"| DOCS["6-deoxocastasterone"]
    DOCS -->|"CYP85A1 / CYP85A2 (C-6 oxidation)"| CS["Castasterone"]
    CAMPA -->|"early C-6 oxidation route"| OXO["6-oxocampestanol"]
    OXO --> CATH["Cathasterone"]
    CATH --> TEA["Teasterone"]
    TEA --> D3T["3-dehydroteasterone"]
    D3T --> TY["Typhasterol"]
    TY --> CS
    CS -->|"CYP85A2 (Baeyer-Villiger oxidation)"| BL["Brassinolide"]
    CS -->|"BAS1 / CYP734A (C-26 hydroxylation)"| INACT["Inactive forms"]
    BL -->|"BAS1, SOB7, glucosylation, sulfonation"| INACT
```

The diagram is simplified. Intermediate hydroxylations in the early route are interleaved, and enzyme assignments differ among species.

**Regulation of biosynthesis**

- Transcription of *DWF4*, *CPD*, *ROT3*, and *BR6ox1* is repressed by BZR1 and BES1 when BR signaling is high, and induced when BR is low. Mutants with reduced BR signaling (such as *bri1*) accumulate high BR levels as a result.
- Light, auxin, and developmental cues modulate BR gene expression, with the highest synthesis in young, rapidly growing tissue.

### Catabolism and Conjugation

| Pathway | Enzyme | Result |
| --- | --- | --- |
| C-26 hydroxylation | BAS1 (CYP734A1), and related CYP734A enzymes | Inactivation. Overexpression of *BAS1* produces BR-deficient dwarfs |
| Hydroxylation by CYP72C1 (SOB7) | Cytochrome P450 | Inactivation of BL and CS |
| Glucosylation | UDP-glucosyltransferases (e.g., UGT73C5) | Glucosides, mainly inactive storage or removal forms |
| Sulfonation | Sulfotransferases | Inactivation |
| Acylation | Acyltransferases | Fatty-acid conjugates (found in some species) |

*BAS1* expression is itself influenced by light and by phytochrome B, linking environmental cues to BR levels. Final BR concentration at a site reflects synthesis, inactivation, and local transport.

### Transport

- Compared with auxin, BRs show little long-distance transport in Arabidopsis. Grafting studies indicate that BR biosynthetic precursors can move, but active BR acts mostly where synthesized or in adjacent cells.
- In pea, some evidence supports limited movement of BR between organs, so the extent of transport varies by species [Inference, from mixed grafting results].
- Epidermal BR perception is sufficient to drive shoot growth in Arabidopsis, even though inner tissues also contribute, showing non-cell-autonomous coordination between tissue layers.
- Transporters for BRs are poorly defined. Specific carriers have been proposed, but the picture is incomplete.

### Perception and Signal Transduction

**Receptors and co-receptors**

| Component | Type | Role |
| --- | --- | --- |
| BRI1 | Leucine-rich-repeat receptor kinase (Ser/Thr, with some Tyr activity) | Primary BL receptor. Ectodomain has about 25 LRRs and a 70-amino-acid "island domain" that forms the BL-binding site |
| BRL1, BRL3 | BRI1-like receptors | Bind BL and function in vascular tissue. BRL2/VH1 does not bind BL |
| BAK1 (SERK3), SERK1, SERK4 | Co-receptor kinases | Recruited by the BL-bound BRI1 surface, with transphosphorylation of kinase domains |
| BKI1 | Membrane-associated inhibitor | Binds BRI1 kinase domain and keeps it inactive until BR arrives |
| BSK1, CDG1 | Receptor-like cytoplasmic kinases | Transmit the signal downstream of BRI1 |

Binding affinity for BL is in the low-nanomolar range (often reported around 10 nM, depending on the assay).

**Signaling sequence**

*Without BR (pathway off)*

1. BKI1 binds BRI1 and prevents co-receptor association.
2. The GSK3-like kinase BIN2 (BRASSINOSTEROID INSENSITIVE2) is active. It phosphorylates BZR1 and BES1.
3. Phosphorylated BZR1/BES1 bind 14-3-3 proteins, are retained in the cytoplasm, and are degraded through the proteasome.
4. Target genes remain largely unexpressed.

*With BR (pathway on)*

1. BL binds the BRI1 ectodomain, which promotes association with BAK1/SERK co-receptors.
2. BKI1 is released, and BRI1 and BAK1 transphosphorylate each other, fully activating the receptor complex.
3. BRI1 phosphorylates BSK1 and CDG1, which phosphorylate and activate the phosphatase BSU1 (BRI1 SUPPRESSOR1).
4. BSU1 dephosphorylates BIN2 at phosphotyrosine 200, inhibiting it. The F-box protein KIB1 also contributes by promoting BIN2 degradation.
5. The phosphatase PP2A dephosphorylates BZR1 and BES1. Unphosphorylated BZR1/BES1 enter the nucleus and accumulate.
6. BZR1/BES1 bind promoters and regulate transcription of thousands of genes.

(A 14-3-3 protein is an adaptor that binds phosphorylated serine or threonine motifs. Here it holds BZR1/BES1 in the cytoplasm.)

```mermaid
flowchart LR
    BL["Brassinolide"] -->|"binds ectodomain"| BRI1["BRI1"]
    BRI1 -->|"recruits"| BAK1["BAK1 / SERK co-receptors"]
    BRI1 -->|"phosphorylates"| BSK["BSK1 / CDG1"]
    BSK --> BSU1["BSU1"]
    BSU1 -->|"dephosphorylates pTyr200 (inhibits)"| BIN2["BIN2"]
    BIN2 -->|"phosphorylates (inactivates)"| BZR["BZR1 / BES1"]
    PP2A["PP2A"] -->|"dephosphorylates (activates)"| BZR
    BZR -->|"nuclear transcription factors"| TARG["Growth genes (SAUR, XTH, EXP, PRE)"]
    BZR -->|"represses"| BIOS["DWF4, CPD, ROT3, BR6ox1"]
    BIOS -->|"synthesis"| BL
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 500" width="800" role="img" aria-labelledby="br-svg-title">
<title id="br-svg-title">Brassinosteroid Signaling Switch (svg_diagram)</title>
<rect width="800" height="500" fill="#ffffff" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">Brassinosteroid Signaling Switch (svg_diagram)</text>
<rect x="20" y="50" width="370" height="430" rx="10" fill="#f5f7fa" stroke="#9aa5b1" />
<text x="205" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Low BR: pathway OFF</text>
<rect x="85" y="98" width="240" height="40" rx="8" fill="#f9c784" stroke="#a66a14" />
<text x="205" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">BRI1 (inactive, BKI1 bound)</text>
<text x="205" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">no BSK1/BSU1 relay</text>
<rect x="85" y="180" width="240" height="38" rx="8" fill="#7fb2e5" stroke="#2f5f8f" />
<text x="205" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">BIN2 (active kinase)</text>
<line x1="205" y1="220" x2="205" y2="246" stroke="#333333" stroke-width="2" marker-end="url(#arr4)" />
<text x="220" y="238" font-family="Arial, sans-serif" font-size="12" fill="#222222">phosphorylates</text>
<rect x="85" y="250" width="240" height="38" rx="8" fill="#e0e0e0" stroke="#777777" />
<text x="205" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">BZR1/BES1 (phosphorylated)</text>
<text x="205" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">14-3-3 binding, cytoplasmic retention</text>
<rect x="85" y="318" width="240" height="38" rx="8" fill="#f2a0a0" stroke="#a03030" />
<text x="205" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Proteasomal degradation</text>
<text x="205" y="458" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#c0392b">Growth genes OFF</text>
<rect x="410" y="50" width="370" height="430" rx="10" fill="#f5f7fa" stroke="#9aa5b1" />
<text x="595" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">BR present: pathway ON</text>
<circle cx="455" cy="118" r="22" fill="#8ad18a" stroke="#2d7a2d" />
<text x="455" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">BL</text>
<text x="492" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" fill="#222222">+</text>
<rect x="510" y="98" width="150" height="40" rx="8" fill="#c9a7e8" stroke="#6b3f94" />
<text x="585" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">BRI1 + BAK1</text>
<line x1="585" y1="140" x2="585" y2="176" stroke="#333333" stroke-width="2" marker-end="url(#arr4)" />
<text x="600" y="162" font-family="Arial, sans-serif" font-size="12" fill="#222222">transphosphorylation</text>
<rect x="475" y="180" width="220" height="38" rx="8" fill="#e8e8a8" stroke="#8a8a20" />
<text x="585" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">BSK1/CDG1 then BSU1</text>
<line x1="585" y1="220" x2="585" y2="246" stroke="#c0392b" stroke-width="3" />
<line x1="565" y1="248" x2="605" y2="248" stroke="#c0392b" stroke-width="3" />
<text x="615" y="238" font-family="Arial, sans-serif" font-size="12" fill="#222222">inhibits (pTyr200)</text>
<rect x="475" y="252" width="220" height="38" rx="8" fill="#f2a0a0" stroke="#a03030" />
<text x="585" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">BIN2 (inactive)</text>
<line x1="585" y1="292" x2="585" y2="314" stroke="#333333" stroke-width="2" marker-end="url(#arr4)" />
<text x="600" y="308" font-family="Arial, sans-serif" font-size="12" fill="#222222">PP2A dephosphorylates</text>
<rect x="465" y="318" width="240" height="38" rx="8" fill="#7fb2e5" stroke="#2f5f8f" />
<text x="585" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">BZR1/BES1 (dephosphorylated)</text>
<line x1="585" y1="358" x2="585" y2="382" stroke="#333333" stroke-width="2" marker-end="url(#arr4)" />
<text x="600" y="374" font-family="Arial, sans-serif" font-size="12" fill="#222222">enter nucleus</text>
<rect x="475" y="386" width="220" height="38" rx="8" fill="#8ad18a" stroke="#2d7a2d" />
<text x="585" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">BRRE / E-box genes ON</text>
<text x="595" y="458" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#2d7a2d">Cell elongation and growth ON</text>
</svg>

**Transcription factors**

- BZR1 and BES1 (also called BZR2) are close paralogs of a plant-specific transcription factor family, with several relatives (BEH1 to BEH4) that are partly redundant.
- BZR1 was originally associated with the BR-response element (BRRE, core CGTGT/CG) and repression of biosynthetic genes. BES1 was associated with E-box sites (CANNTG) and activation of growth genes. Genome-wide studies show that both factors bind both element types.
- Partner proteins shape the output. BES1 interacts with BIM bHLH factors and with chromatin regulators, and BZR1 interacts with PIFs, ARFs, and DELLAs (see crosstalk).
- Direct targets include cell-wall remodeling genes (expansins, xyloglucan endotransglucosylases/hydrolases), SAUR auxin-responsive genes, and *PRE* (PACLOBUTRAZOL RESISTANCE) bHLH genes that feed into a growth-promoting bHLH module [Inference, as the full module wiring is still being refined].
- Mobility-shift analysis on Western blots (dephosphorylated BZR1/BES1 migrate faster) is a classic readout of BR signaling status.

**Beyond transcription**

- BR signaling can promote acid growth by regulating plasma-membrane H$^+$-ATPase activity in some contexts. BIN2 also phosphorylates cellulose synthase subunits, linking BR status to wall synthesis [Inference, effect sizes vary by tissue].
- BRI1 undergoes clathrin-mediated endocytosis, and ubiquitination (for example by the E3 ligases PUB12/PUB13) influences its turnover. The signaling contribution of endosomal BRI1 is still debated.

### Physiological Roles

**Cell elongation and growth**

- BRs promote cell elongation, particularly in hypocotyls, petioles, and internodes, and promote cell division in meristems. BR-deficient and insensitive mutants are dwarfs with short, dark-green, round leaves.
- Epidermis-localized BR signaling can drive growth of the whole shoot, and inner tissues restrict or coordinate it.

**Photomorphogenesis**

Dark-grown BR-deficient or insensitive seedlings (e.g., *det2*, *cpd*, *bri1*) show a de-etiolated phenotype: short hypocotyl, open and expanded cotyledons, and expression of light-regulated genes even in darkness. BZR1 and PIF4 (PHYTOCHROME-INTERACTING FACTOR4, a light-regulated bHLH transcription factor) co-regulate growth genes, which links BR to light and temperature responses such as warm-temperature hypocotyl elongation.

**Vascular development**

BRs promote xylem differentiation and the organization of vascular bundles. BRL1 and BRL3 are expressed in vascular tissue, and BIN2 also receives input from peptide-signaling pathways that regulate vascular cell fate. Mechanistic details of this crosstalk are an active research area.

**Root development**

- BR signaling is required for root meristem size and cell elongation.
- Dose responses are often bell-shaped: low BR promotes and high BR inhibits root growth in Arabidopsis.
- BRs also affect root hair development, lateral root initiation, and gravitropism, with effects that depend on auxin and ethylene context.

**Stomata and leaves**

- BR signaling regulates stomatal development, but the direction of the effect differs between organs, for example hypocotyl versus cotyledon, through BIN2-mediated phosphorylation of components of the stomatal MAPK pathway.
- BRs affect leaf shape, leaf angle, and, in some cases, senescence. Effects on senescence are context-dependent.

**Reproduction**

- BR-deficient mutants show reduced fertility from defects in anther and pollen development and reduced filament elongation.
- BRs influence flowering time (BR-deficient Arabidopsis often flowers late, partly via *FLC*), seed size, and fruit development. In tomato, BR can influence ripening and carotenoid accumulation.

**Seed germination**

BRs promote germination and can partly compensate for gibberellin deficiency in some assays, and they counteract abscisic acid (ABA) inhibition of germination.

**Stress responses**

- BRs can enhance tolerance to cold, heat, salinity, and certain pathogens in exogenous application studies, with effects that vary by species, dose, and timing.
- Under drought, BR signaling is often dampened. In Arabidopsis, BES1 can be degraded by selective autophagy, and ABA and drought pathways modify BIN2 activity. Overexpression of BRL3 in the vasculature has been reported to improve drought tolerance without the growth penalty of broad BRI1 overexpression.
- BAK1 also serves as a co-receptor for immune receptors (such as FLS2, the flagellin receptor). BR and pattern-triggered immunity interact antagonistically in some conditions, through BZR1-dependent transcription and competition for shared components, and cooperatively in others.

### Hormone Crosstalk

| Hormone or signal | Interaction with BR |
| --- | --- |
| Auxin | Synergistic in hypocotyl elongation. BZR1 interacts with ARF6 and PIF4 (the BZR1–ARF6–PIF4 module), and BR induces many *SAUR* genes that are also auxin-responsive |
| Gibberellin | DELLA proteins (nuclear growth repressors that GA signaling degrades) bind BZR1 and inhibit its DNA binding. GA therefore promotes BR output by lowering DELLA levels. Both are needed for full elongation |
| Abscisic acid | Largely antagonistic in germination and growth. BIN2 can phosphorylate SnRK2 kinases and the transcription factor ABI5, so the direction of regulation depends on tissue and context |
| Ethylene | High BR levels stabilize ACS5 and ACS9, raising ethylene production, whereas low BR levels have little effect on it |
| Strigolactone | BES1 is reported as a target of degradation involving the strigolactone-associated F-box protein MAX2 |
| Cytokinin | Synergistic in some tissues and antagonistic in others |
| Light | Phytochrome and cryptochrome signaling influence BR biosynthesis (including *BAS1*) and BZR1 activity through PIF interaction |
| Immune signals | BR signaling can dampen pattern-triggered defense, and immune activation can dampen growth, reflecting a growth–defense trade-off |

### Evolution

- BR biosynthesis genes, BRI1-type receptors, and the BIN2–BZR1/BES1 module are well established in angiosperms, and BR-related genes are reported in gymnosperms and lycophytes such as *Selaginella*.
- BR-like compounds have been reported in algae and bryophytes, but a canonical BRI1 ortholog and endogenous BR synthesis in bryophytes are not firmly established [Inference, findings are debated]. GSK3-like kinases and BZR-like proteins are present in these lineages, which suggests that parts of the downstream module are ancient and BR perception arose later.
- The BRI1/BAK1 receptor–co-receptor design is shared with immune receptors, which indicates diversification of leucine-rich-repeat receptor kinase signaling within land plants.

### Genetic and Mutant Analysis

| Mutant | Gene / lesion | Class | Typical phenotype | Rescued by BL? |
| --- | --- | --- | --- | --- |
| *det2* | 5$\alpha$-Reductase | Biosynthesis | Dwarf, de-etiolated in the dark | Yes |
| *cpd* | CYP90A1 | Biosynthesis | Severe dwarf, de-etiolated, male sterile | Yes |
| *dwf4* | CYP90B1 | Biosynthesis | Dwarf | Yes |
| *bri1* (strong or null alleles) | BRI1 | Perception | Severe dwarf, BR-insensitive, elevated BR levels from relieved feedback | No |
| *bak1* | BAK1 co-receptor | Perception | Mild BR phenotype alone, because SERK1 and SERK4 are partially redundant | Not applicable |
| *bin2-1* | Gain-of-function BIN2 (resistant to inhibition) | Constitutive repression | Dwarf resembling BR deficiency | No |
| *bzr1-1D*, *bes1-D* | Stabilized transcription factors (gain-of-function) | Constitutive response | Suppress BR-deficient and some *bri1* dwarf phenotypes, and are resistant to brassinazole | Not applicable |
| Rice *d61*, *d2*, *d11* | OsBRI1, CYP90D2, CYP724B1 | Perception or biosynthesis | Dwarf, erect leaves (weak alleles), smaller grains | *d2* and *d11*, yes; *d61*, no |
| Barley *uzu* | HvBRI1 | Perception | Semi-dwarf, lodging resistance, temperature-sensitive | No |
| Tomato *dwarf* | CYP85A1 (C-6 oxidase) | Biosynthesis | Dwarf | Yes |

Phenotype strength depends on allele, species, and growth conditions. BR-deficient mutants are rescued by BL, whereas BR-insensitive mutants are not.

### Experimental Methods

**Bioassays**

- Rice lamina inclination assay: BR increases the angle between leaf blade and sheath.
- Bean second-internode assay.
- Arabidopsis dark-grown hypocotyl and root-growth assays, often with BL or 24-epibrassinolide at nanomolar to micromolar concentrations.

**Quantification**

LC–MS/MS with isotope-labeled internal standards is the standard method. Derivatization of the vicinal diols (for example with boronate or ionizable tags) improves detection of the very low natural levels.

**Reporters and readouts**

- BRI1-GFP, BZR1-YFP, and BES1-GFP fusions track receptor localization and transcription-factor nuclear accumulation.
- Phospho-shift Western blots of BZR1/BES1 report signaling status.
- Marker genes: BR-induced (*SAUR15*, *TCH4/XTH22*, *EXP* genes) and BR-repressed (*DWF4*, *CPD*), the latter reflecting feedback.

**Chemical tools**

| Tool | Target | Use |
| --- | --- | --- |
| Brassinazole (Brz), Brz220 | DWF4/CYP90B1 inhibition | Creates BR deficiency, phenocopies *det2* or *cpd* |
| Propiconazole | Triazole inhibitor of BR biosynthesis | Reported inhibitor of BR synthesis, also used as a fungicide |
| Bikinin | ATP-competitive inhibitor of BIN2 and other GSK3-like kinases | Activates BR signaling without BR |
| 24-Epibrassinolide, 28-homobrassinolide | Applied BR agonists | Exogenous BR supply |

A standard distinction: Brz-treated seedlings are rescued by BL, whereas *bri1* mutants are not.

### Quantitative Modeling

**Dose–response**

BR growth responses are often bell-shaped, which can be described conceptually by a substrate-inhibition-type function:

$$R = R_{max}\frac{c}{K_m + c + c^{2}/K_i}$$

Here $c$ is BR concentration, $K_m$ is the half-saturation constant, and $K_i$ is the inhibition constant at high concentration. The maximum response occurs at:

$$c^{*}=\sqrt{K_mK_i}$$

**Negative feedback in biosynthesis**

BR-driven repression of biosynthetic genes can be approximated as:

$$\frac{dB}{dt}=\frac{V_{max}}{1+(B/K_i)^{n}}-k_{deg}B$$

At steady state, synthesis equals loss. Without feedback, $B_{ss}=V_{max}/k_{deg}$, so any change in synthetic capacity changes BR level proportionally. With feedback, $B_{ss}$ rises much less than $V_{max}$.

**Example: Feedback Buffering of Steady-State BR Level**

The parameters are illustrative and arbitrary (not measured data).

```python
K, n, k = 1.0, 2, 1.0   # arbitrary units

def steady_state(Vmax):
    lo, hi = 0.0, Vmax / k            # B cannot exceed the no-feedback value
    for _ in range(60):
        mid = (lo + hi) / 2
        net = Vmax / (1 + (mid / K) ** n) - k * mid
        if net > 0:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2

print(f"{'Vmax':>6} {'with feedback':>15} {'no feedback':>13}")
for V in (2.0, 10.0, 30.0):
    print(f"{V:6.1f} {steady_state(V):15.2f} {V / k:13.2f}")
```

**Output**



```
  Vmax   with feedback   no feedback
   2.0            1.00          2.00
  10.0            2.00         10.00
  30.0            3.00         30.00
```

A fifteen-fold rise in synthetic capacity raises the BR level only three-fold with feedback, but fifteen-fold without it. This is the conceptual reason BR levels are relatively stable, and why strong receptor mutants, which lose the repressive feedback, accumulate BRs. Real tissues add transport, compartmentation, and tissue-specific enzyme expression, so this single-compartment model is a simplification.

### Agricultural and Biotechnological Applications

- **Plant architecture:** Weak BR-deficient or BR-signaling alleles produce semi-dwarf stature and erect leaves, which allow denser planting and reduce lodging. Examples include barley *uzu* and weak rice *d61* alleles. Strong alleles cause severe dwarfism and sterility, so allele strength is critical.
- **Grain and yield traits:** In rice, BR signaling components such as the GSK3-like kinase OsGSK2 influence grain size and filling [Inference, trait effects depend on genetic background].
- **Stress tolerance:** Foliar or seed application of 24-epibrassinolide or 28-homobrassinolide has been reported to improve tolerance to cold, heat, salinity, and drought. Results vary widely among species, doses, and timing, and optimal doses are narrow because of the bell-shaped response.
- **Commercial use:** BR-based plant growth regulators are registered or marketed in some countries. Regulatory status differs by jurisdiction.
- **Chemical genetics:** Brassinazole and bikinin are research tools, not field products. Triazole fungicides such as propiconazole can have off-target BR-inhibiting effects, which contributes to growth retardation.
- **Genetic engineering:** Cell-type-specific or stress-inducible modification of BR pathway genes (for example vascular-specific BRL3 expression) aims to gain stress benefits without whole-plant growth penalties.

### Common Misconceptions

- **"BRs act like animal steroid hormones through nuclear receptors."** BR perception occurs at the plasma membrane through a receptor kinase, and the signal reaches the nucleus through a phosphorylation cascade.
- **"BRs are transported long distances like auxin."** Most evidence indicates local action, though transport varies by species.
- **"Brassinolide is the only active BR."** Castasterone and other BRs are active and, in some species, predominate.
- **"BR-deficient and BR-insensitive mutants are the same."** BR-deficient mutants are rescued by BL application, and receptor or signaling mutants are not.
- **"BAK1 works only in BR signaling."** BAK1 and other SERKs also act as co-receptors in immune signaling and other pathways.
- **"More BR always means more growth."** Dose responses are bell-shaped, and excess BR can inhibit growth, particularly in roots.
- **"BRs are the same as sterols."** Sterols are membrane components, and BRs are specific oxidized sterol derivatives at very low concentrations.

**Conclusion**

Brassinosteroids are steroidal hormones whose levels are set by DWF4/CPD-type cytochrome P450 biosynthesis from campesterol, inactivation by BAS1-type enzymes and conjugation, and strong BZR1/BES1-mediated feedback. Perception at the cell surface by BRI1 and SERK co-receptors triggers a BSK–BSU1 relay that inhibits the kinase BIN2, which allows dephosphorylated BZR1/BES1 to enter the nucleus and regulate growth, light, and stress-related genes. Crosstalk with auxin, gibberellin, ABA, ethylene, light, and immune signaling places BR at a hub that balances growth against stress and defense. Because BR deficiency, insensitivity, and excess each have distinct consequences, agricultural use depends on tuning BR output through allele strength, tissue-specific control, or careful dosing.

**Related Topics**

- BRI1 and SERK co-receptor structure and receptor kinase signaling
- GSK3-like kinases (BIN2) and substrate phosphorylation networks
- BZR1/BES1 transcriptional networks and chromatin regulation
- Cytochrome P450 enzymes in plant steroid and hormone metabolism
- Growth–defense trade-offs and BAK1-mediated immunity
- Auxin–BR–PIF4 modules in light and temperature responses
- DELLA proteins and gibberellin–BR crosstalk
- Cell-wall remodeling and cellulose synthesis in elongating cells
- Vascular development and peptide hormone signaling
- Semi-dwarf alleles and plant architecture in cereal breeding