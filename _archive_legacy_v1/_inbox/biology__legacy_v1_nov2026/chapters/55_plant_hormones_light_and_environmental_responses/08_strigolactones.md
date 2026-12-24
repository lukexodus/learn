## Strigolactones

Strigolactones (SLs) are carotenoid-derived plant hormones and rhizosphere signals. As hormones they inhibit shoot branching (tillering), shape root architecture, promote leaf senescence and secondary growth, and modulate stress responses. As exuded signals they stimulate hyphal branching of arbuscular mycorrhizal (AM) fungi and trigger germination of root-parasitic plants such as *Striga*, *Orobanche*, and *Phelipanche*. Perception uses an unusual mechanism in which the α/β-hydrolase receptor D14 cleaves the hormone and the hydrolysis products help drive SCF$^{\mathrm{MAX2/D3}}$-dependent degradation of SMXL/D53 repressor proteins.

**Key Points**

- SLs are terpenoid lactones with a conserved butenolide D-ring linked through an enol ether bridge to a variable A-B(-C) part. Canonical SLs (such as 5-deoxystrigol and strigol) have a tricyclic ABC lactone, and non-canonical SLs (such as carlactone, carlactonoic acid, and methyl carlactonoate) lack the canonical B-C rings.
- Biosynthesis begins in the plastid. The isomerase D27 converts all-*trans*-$\beta$-carotene to 9-*cis*-$\beta$-carotene, CCD7 cleaves it to 9-*cis*-$\beta$-apo-10'-carotenal, and CCD8 converts this to the central precursor carlactone (CL).
- Cytochrome P450 enzymes of the MAX1 (CYP711A) family convert carlactone to carlactonoic acid (CLA) and, in some species, onward to canonical SLs. Later steps diversify SLs in a species-specific way.
- The receptor D14 (DWARF14) is an α/β-hydrolase that binds and hydrolyzes SLs. The F-box protein D3/MAX2 and the SMXL6/7/8 (in Arabidopsis) or D53 (in rice) repressors complete the core pathway.
- Without SL, SMXL/D53 proteins repress transcription through TOPLESS-family corepressors. SL-bound D14 recruits SCF$^{\mathrm{MAX2/D3}}$, which ubiquitinates SMXL/D53, and the 26S proteasome degrades them.
- SL signaling in shoots inhibits bud outgrowth partly through the transcription factor TEOSINTE BRANCHED1 (TB1, or BRC1 in Arabidopsis) and through effects on auxin transport.
- SL synthesis rises under phosphate (and, in some species, nitrogen) deficiency, which links SL exudation to nutrient-seeking, AM symbiosis, and parasitic plant germination.
- The D14-related protein KAI2 perceives karrikins and an as-yet unidentified endogenous KAI2 ligand (KL) through the same MAX2 F-box protein and SMAX1/SMXL2 repressors. The SL and KAI2 pathways are related but distinct.

### Discovery and History

- **1966:** Strigol was isolated from cotton root exudate as the first germination stimulant for *Striga*.
- **1970s to 1990s:** Strigol and related molecules (sorgolactone, alectrol, orobanchol) were characterized as parasitic weed germination stimulants.
- **2005:** SLs were shown to stimulate hyphal branching of AM fungi, which indicated a role as rhizosphere signals for symbiosis.
- **2005 to 2007:** Branching mutants in pea (*rms*), Arabidopsis (*max*), petunia (*dad*), and rice (*d*, *htd*) were found to define a carotenoid-derived branching inhibitor. Grafting experiments suggested a graft-transmissible signal.
- **2008:** SLs were identified as the branching-inhibiting hormone (Gomez-Roldan et al.; Umehara et al.), unifying the two roles.
- **2009 to 2012:** Cloning of *D14*/*DAD2*/*RMS3* and *D3*/*MAX2* defined perception. The hydrolase activity of D14 was characterized and the receptor mechanism debated.
- **2012:** Carlactone was proposed as the biosynthetic precursor (Alder et al.), and later confirmed as the product of CCD8.
- **2013 to 2014:** SL-dependent degradation of the rice repressor D53 and its Arabidopsis homologs SMXL6/7/8 was demonstrated.
- **2018 to 2020s:** Structural, biochemical, and genetic studies clarified how D14 hydrolysis, a covalent intermediate, and conformational change relate to signaling. Further SL transporters and biosynthetic branches were identified.

### Chemical Structure

SLs share a butenolide D-ring (a methylated $\alpha,\beta$-unsaturated $\gamma$-lactone) attached via an enol ether to the rest of the molecule at the C-2' carbon. The D-ring and the enol ether bridge are essential for bioactivity in the hormone pathway.

| Class | Examples | Features |
| --- | --- | --- |
| Canonical SLs, strigol-type | Strigol, 5-deoxystrigol (5DS), sorgolactone | Tricyclic ABC lactone with a specific C-ring stereochemistry (often 8bS-like configuration, depending on nomenclature) |
| Canonical SLs, orobanchol-type | Orobanchol, 4-deoxyorobanchol (ent-2'-epi-5DS) | Opposite C-ring configuration compared with strigol-type |
| Non-canonical SLs | Carlactone (CL), carlactonoic acid (CLA), methyl carlactonoate (MeCLA), heliolactone, zealactone | Lack the canonical B-C rings. CL is the common precursor |
| Synthetic analogs | GR24 (racemic mixture), GR5, Nijmegen-1 (a debranones-related series), and others | Research tools and germination stimulants |

Stereochemistry matters for activity. GR24 is usually supplied as a racemate, and its enantiomers behave differently. The 5DS-configured enantiomer (GR24$^{5DS}$) acts mainly through D14, while the *ent*-5DS-configured enantiomer (GR24$^{ent\text{-}5DS}$) acts mainly through KAI2 and the karrikin pathway, so racemic GR24 activates both pathways and must be interpreted with care.

SLs are produced at very low levels (picomolar to low-nanomolar in root exudates, with higher amounts under phosphate starvation), and they are chemically unstable in water, particularly at alkaline pH, because the enol ether and D-ring hydrolyze.

### Biosynthesis

**Core pathway (plastid and beyond)**

1. **D27** (an iron-containing isomerase) converts all-*trans*-$\beta$-carotene to 9-*cis*-$\beta$-carotene.
2. **CCD7** (CAROTENOID CLEAVAGE DIOXYGENASE7, also called MAX3, RMS5, D17/HTD1) cleaves 9-*cis*-$\beta$-carotene to produce 9-*cis*-$\beta$-apo-10'-carotenal and $\beta$-ionone.
3. **CCD8** (MAX4, RMS1, D10) converts 9-*cis*-$\beta$-apo-10'-carotenal through a complex rearrangement to carlactone (CL). CL is the first compound with the SL D-ring.

**Downstream diversification**

4. **MAX1** (CYP711A1 in Arabidopsis) oxidizes CL at C-19 to produce carlactonoic acid (CLA). MAX1 analogs vary among species. In rice, the MAX1 homologs Os900 and Os1400 produce different downstream products, including 4-deoxyorobanchol (via carlactonoic acid and the enzyme named for orobanchol synthesis) and orobanchol.
5. In Arabidopsis, **LBO** (LATERAL BRANCHING OXIDOREDUCTASE, a 2-oxoglutarate-dependent dioxygenase) acts on methyl carlactonoate to form a hydroxylated product that is a candidate for the endogenous branching-inhibiting SL.
6. Methylation of CLA to MeCLA is attributed to a methyltransferase (CLAMT), and further oxidations, hydroxylations, acetylation, and ring-closing steps generate species-specific canonical and non-canonical SLs.

Which SL is the active hormone in a given species and tissue varies, and it is an active research area. In Arabidopsis, carlactone-derived compounds such as MeCLA or its oxidized product are strong candidates, and in rice, orobanchol and 4-deoxyorobanchol are the main canonical SLs.

```mermaid
flowchart TD
    subgraph Plastid
        BCT["all-trans-beta-carotene"] -->|"D27 (isomerase)"| BC9["9-cis-beta-carotene"]
        BC9 -->|"CCD7 (MAX3 / D17)"| APO["9-cis-beta-apo-10'-carotenal"]
        APO -->|"CCD8 (MAX4 / D10)"| CL["Carlactone (CL)"]
    end
    subgraph ER["Cytosol / ER"]
        CL -->|"MAX1 (CYP711A)"| CLA["Carlactonoic acid (CLA)"]
        CLA -->|"CLAMT (methyltransferase)"| MECLA["Methyl carlactonoate (MeCLA)"]
        MECLA -->|"LBO (2-ODD)"| OHM["Hydroxylated MeCLA (candidate SL)"]
        CLA -->|"MAX1 homologs and other P450s"| CAN["Canonical SLs: 4-deoxyorobanchol, orobanchol, 5DS, strigol"]
    end
```

The diagram is simplified. Branch points and enzymes differ among species, and not every enzyme assignment is established in every plant.

**Regulation of biosynthesis**

- **Phosphate deficiency:** Low inorganic phosphate (Pi) strongly induces SL biosynthesis genes (*D27*, *CCD7*, *CCD8*, *MAX1*) and SL exudation in many species, including rice, tomato, and sorghum. This increases AM fungal colonization and parasitic seed germination. Nitrogen deficiency has a similar effect in some species.
- **Feedback:** SL-deficient and SL-insensitive mutants show increased expression of *CCD7* and *CCD8*, which indicates negative feedback from signaling on biosynthesis. Auxin promotes *CCD7* and *CCD8* expression in the stem [Inference, in several species].
- **Tissue sites:** Synthesis occurs in roots (the main source of exuded SLs) and in the shoot, including near nodes and vascular tissue, so both local and long-distance signaling exist.

### Transport and Exudation

- **Xylem transport:** SLs and precursors can move from root to shoot in the xylem in some species. Grafting experiments show that SL-deficient scions are rescued by wild-type rootstocks.
- **Shoot-derived SLs:** Local synthesis in the stem can also regulate buds, so transport is not strictly required for branching control in all conditions.
- **PDR1 (PLEIOTROPIC DRUG RESISTANCE1):** An ABC transporter (ABCG family) identified in *Petunia hybrida* that exports SLs from root cells into the rhizosphere and also directs SL distribution in the shoot. Related ABCG transporters function in other species.
- **Other carriers:** Additional transporters, such as members of the NPF family and a tomato ABC transporter, have been implicated in SL movement [Inference, since full inventories are incomplete].
- **Exudation:** SLs are released from roots into the soil, where they diffuse over short distances (millimeters to centimeters) and hydrolyze over hours to days, and soil pH strongly affects their stability.

### Perception and Signal Transduction

**Core components**

| Component | Rice | Arabidopsis | Petunia / pea | Role |
| --- | --- | --- | --- | --- |
| Receptor (α/β-hydrolase) | D14 | AtD14 | DAD2 / RMS3 | Binds and hydrolyzes SLs, activates signaling |
| F-box protein | D3 | MAX2 (ORE9) | PhMAX2A / RMS4 | Substrate-recognition subunit of SCF E3 ubiquitin ligase |
| Repressors (class I Clp-ATPase-like) | D53 | SMXL6, SMXL7, SMXL8 | PsSMXL (pea orthologs) | Repress SL-responsive transcription, degraded in response to SL |
| Transcription factors | IPA1, TB1 | BRC1, BRC2, and others | PsBRC1 | Downstream effectors controlling bud outgrowth |

(An α/β-hydrolase is an enzyme family defined by a conserved fold. Hydrolase refers to catalysis of bond cleavage with water. An F-box protein is the substrate-recognition subunit of an SCF-type E3 ubiquitin ligase, an enzyme complex that attaches ubiquitin chains to target proteins and marks them for proteasomal degradation.)

**Signaling sequence**

*Low SL (pathway off)*

1. D14 is inactive. SMXL6/7/8 (or D53) proteins interact with TOPLESS (TPL/TPR) corepressors, which recruit histone deacetylases.
2. Target genes are repressed. In rice, D53 also binds IPA1 and so inhibits IPA1-dependent activation of tillering-suppressing genes.
3. Buds remain active, and shoot branching or tillering increases.

*High SL (pathway on)*

1. SL enters the D14 catalytic pocket, which contains a conserved Ser–His–Asp catalytic triad.
2. D14 nucleophilically attacks the D-ring and hydrolyzes the SL, producing a D-ring-derived product and the ABC-ring-derived portion. Hydrolysis involves a covalently linked intermediate, which stabilizes D14 in an active conformation. The precise relationship between catalysis and signaling has been refined by structural work, and the field still discusses whether the intact ligand, the covalently bound intermediate, or a hydrolysis product is the final activator [Inference, mechanistic detail remains under investigation].
3. The SL-bound or modified D14 undergoes conformational changes and binds the F-box protein D3/MAX2, with the C-terminal helix of D3 also contributing to the interaction.
4. The SCF$^{\mathrm{D3/MAX2}}$ ubiquitin ligase polyubiquitinates the SMXL/D53 repressor, which is degraded by the 26S proteasome. Efficient degradation involves the SL-dependent assembly of D14, D3/MAX2, and SMXL/D53.
5. D14 itself is also destabilized by SL perception and degraded, which provides a feedback mechanism.
6. Released target genes (for example *BRC1*/*TB1*) are expressed, and bud outgrowth is inhibited.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 480" width="800" role="img" aria-labelledby="sl-svg-title">
<title id="sl-svg-title">Strigolactone Signaling Switch (svg_diagram)</title>
<rect width="800" height="480" fill="#ffffff" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">Strigolactone Signaling Switch (svg_diagram)</text>
<rect x="20" y="50" width="370" height="410" rx="10" fill="#f5f7fa" stroke="#9aa5b1" />
<text x="205" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Low SL: pathway OFF</text>
<rect x="85" y="98" width="240" height="38" rx="8" fill="#e0e0e0" stroke="#777777" />
<text x="205" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">D14 (inactive)</text>
<rect x="85" y="160" width="240" height="38" rx="8" fill="#7fb2e5" stroke="#2f5f8f" />
<text x="205" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">SMXL6/7/8 or D53</text>
<line x1="205" y1="200" x2="205" y2="228" stroke="#333333" stroke-width="2" marker-end="url(#arrsl)" />
<text x="220" y="219" font-family="Arial, sans-serif" font-size="12" fill="#222222">recruits</text>
<rect x="85" y="232" width="240" height="38" rx="8" fill="#e8e8a8" stroke="#8a8a20" />
<text x="205" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">TOPLESS corepressor</text>
<line x1="205" y1="272" x2="205" y2="304" stroke="#c0392b" stroke-width="3" />
<line x1="185" y1="308" x2="225" y2="308" stroke="#c0392b" stroke-width="3" />
<text x="220" y="294" font-family="Arial, sans-serif" font-size="12" fill="#222222">represses</text>
<text x="205" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">BRC1/TB1 and other targets silent</text>
<text x="205" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#c0392b">Buds grow: more branches or tillers</text>
<rect x="410" y="50" width="370" height="410" rx="10" fill="#f5f7fa" stroke="#9aa5b1" />
<text x="595" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">High SL: pathway ON</text>
<circle cx="452" cy="118" r="22" fill="#8ad18a" stroke="#2d7a2d" />
<text x="452" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">SL</text>
<text x="490" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" fill="#222222">+</text>
<rect x="505" y="98" width="170" height="40" rx="8" fill="#c9a7e8" stroke="#6b3f94" />
<text x="590" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">D14 (hydrolase)</text>
<line x1="585" y1="140" x2="585" y2="168" stroke="#333333" stroke-width="2" marker-end="url(#arrsl)" />
<text x="600" y="159" font-family="Arial, sans-serif" font-size="12" fill="#222222">binds D3/MAX2</text>
<rect x="475" y="172" width="220" height="38" rx="8" fill="#e8e8a8" stroke="#8a8a20" />
<text x="585" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">SCF(D3/MAX2) + D14</text>
<line x1="585" y1="212" x2="585" y2="236" stroke="#333333" stroke-width="2" marker-end="url(#arrsl)" />
<text x="600" y="229" font-family="Arial, sans-serif" font-size="12" fill="#222222">ubiquitinates</text>
<rect x="475" y="240" width="220" height="38" rx="8" fill="#f2a0a0" stroke="#a03030" />
<text x="585" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">SMXL/D53 degraded</text>
<line x1="585" y1="280" x2="585" y2="304" stroke="#333333" stroke-width="2" marker-end="url(#arrsl)" />
<text x="600" y="297" font-family="Arial, sans-serif" font-size="12" fill="#222222">26S proteasome</text>
<rect x="475" y="308" width="220" height="38" rx="8" fill="#7fb2e5" stroke="#2f5f8f" />
<text x="585" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Target genes derepressed</text>
<line x1="585" y1="348" x2="585" y2="372" stroke="#333333" stroke-width="2" marker-end="url(#arrsl)" />
<text x="600" y="365" font-family="Arial, sans-serif" font-size="12" fill="#222222">activates</text>
<rect x="475" y="376" width="220" height="38" rx="8" fill="#8ad18a" stroke="#2d7a2d" />
<text x="585" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">BRC1/TB1 and targets ON</text>
<text x="595" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#2d7a2d">Bud outgrowth inhibited</text>
</svg>

**Parallel pathway: karrikin and KAI2 signaling**

- KARRIKIN INSENSITIVE2 (KAI2, also called HTL) is a paralog of D14. It perceives karrikins (butenolide compounds from smoke of burnt vegetation that stimulate germination) and an unidentified endogenous ligand, KL.
- KAI2 also signals through the same F-box protein MAX2, but it targets the repressors SMAX1 and SMXL2 (SMAX1-LIKE2) for degradation, and these control seed germination, hypocotyl elongation, root hair and leaf morphology, and drought responses.
- D14 and KAI2 therefore share the F-box component but differ in receptor and repressor identity, and this separation underlies the distinct physiological outputs of the two pathways.
- Because *max2* mutants lose both SL and KAI2 signaling, their phenotypes combine SL-deficient features (increased branching) and KAI2-related ones (for example altered seed germination and leaf shape). Comparison with *d14* and *kai2* single mutants is therefore needed to attribute a trait to one pathway.

**Downstream targets and cross-regulation**

- **TB1/BRC1:** The transcription factors TEOSINTE BRANCHED1 (maize and rice), BRANCHED1 (Arabidopsis), and orthologs inhibit bud outgrowth. SL promotes *BRC1* expression in axillary buds in several species, though in some conditions (especially in pea) SL regulation of bud outgrowth also occurs largely independently of BRC1 transcription [Inference, pathway weighting varies by species].
- **IPA1 (IDEAL PLANT ARCHITECTURE1, an SPL transcription factor):** In rice, D53 represses IPA1, which restricts tillering, and SL-triggered degradation of D53 releases IPA1 to activate target genes including *TB1*.
- **Auxin:** SL acts on auxin transport (see below), and auxin in turn influences SL synthesis, so the two form a feedback network.
- **Hormone-integrating nodes:** SMXL6/7/8 also bind DNA and regulate their own promoters and other targets, including the auxin-transport-related gene *PIN1* in some contexts, giving transcriptional control in addition to corepressor function [Inference, based on recent studies].

### Physiological Roles

**Shoot branching and tillering**

- SL-deficient and SL-insensitive mutants (for example *max1*, *max2*, *max3*, *max4*, *d10*, *d14*, *d3*, *d17*) show increased shoot branching in Arabidopsis, increased tillering and dwarfism in rice, and highly branched growth in pea and petunia.
- Two main models explain bud inhibition by SL, and they are not mutually exclusive:
  1. **Auxin transport canalization model.** Bud outgrowth requires the bud to establish export of auxin into the main stem. SL reduces the abundance of PIN auxin exporters on the plasma membrane (by promoting their endocytosis), which limits the capacity of the main stem to take in auxin from additional buds. SL therefore increases competition between buds.
  2. **Second messenger model.** Auxin in the main stem indirectly inhibits buds through SL and cytokinin as second messengers. Auxin promotes SL synthesis and suppresses cytokinin synthesis, and SL acts in the bud, often via BRC1, to inhibit outgrowth, whereas cytokinin promotes it.
- Sugar signals also act: sucrose availability in the bud promotes outgrowth and can counteract the effect of SL. This links branching to carbon supply [Inference, evidence has grown in recent studies, and the weighting versus auxin is debated].

**Root architecture and growth**

- SLs inhibit lateral root formation and adventitious rooting in some species and promote root hair elongation, with effects dependent on nutrient status and auxin level.
- SL influence on primary root meristem size and on the response to phosphate starvation helps modulate root system architecture in soils with patchy nutrient supply.

**Nutrient responses**

- Phosphate starvation increases SL production, which shifts shoot architecture (less branching, which reduces demand for phosphate) and root architecture, and enhances AM symbiosis.
- Nitrogen deficiency promotes SL in some species, and the response is weaker or absent in others.

**Arbuscular mycorrhizal symbiosis**

- SLs in root exudates induce spore germination and extensive hyphal branching in AM fungi (Glomeromycota), and they increase fungal mitochondrial metabolism.
- SL-deficient mutants (for example in rice, pea, and tomato) show reduced mycorrhizal colonization, which can be partly restored by applying GR24.
- Many non-mycorrhizal plant lineages (for example the Brassicaceae) have retained SL signaling and biosynthesis genes for other developmental roles [Inference, with loss of AM symbiosis in these lineages often accompanied by loss of symbiosis-specific genes, but not of SL genes].
- SLs act with other symbiotic signals (such as the lipochitooligosaccharides and chitooligosaccharides from the fungus) to establish the common symbiosis signaling pathway.

**Parasitic plant interactions**

- Seeds of root-parasitic plants (*Striga*, *Orobanche*, *Phelipanche*, *Alectra*) stay dormant until SLs from a host root cross a threshold concentration. Germination in these species depends on a clade of receptors (KAI2d or ShHTL type) that are derived from KAI2 and detect SLs, not D14 itself.
- SLs therefore benefit parasites, and SL-reduced varieties of sorghum, rice, or pea show lower parasitic infection. The trade-off is that reduced SL also alters plant architecture and AM symbiosis.
- Some varieties of sorghum carry loss-of-function alleles of *LOW GERMINATION STIMULANT1* (*LGS1*, a sulfotransferase-like gene) that change the SL profile toward SLs that are poor germination stimulants, giving *Striga* resistance in the field.

**Leaf senescence, stem thickening, and development**

- SL promotes leaf senescence, and SL mutants show delayed senescence in Arabidopsis.
- SLs promote secondary growth (cambial activity) in stems and hypocotyls, leading to thicker stems.
- SLs affect internode elongation and plant height, leaf shape and size, and seedling photomorphogenesis. SL-deficient rice and Arabidopsis plants are shorter than wild type in some conditions.
- Light signaling, including through the phytochrome and cryptochrome pathways, and the shade response (low red to far-red light ratio) influence bud outgrowth in part through BRC1 and SL signaling [Inference, partly species-specific].

**Stress responses**

- SL-deficient and SL-insensitive plants often show reduced drought and salt tolerance, partly because of altered stomatal responses to abscisic acid and changes in root and shoot architecture.
- SL signaling interacts with abscisic acid, and with oxidative stress responses [Inference, results vary and the direction of the interaction depends on species and conditions].

### Hormone Crosstalk

| Hormone or signal | Interaction with SL |
| --- | --- |
| Auxin | Auxin from the shoot apex promotes SL biosynthesis (*CCD7*, *CCD8*), and SL decreases PIN-mediated auxin export in the stem, which together control bud competition |
| Cytokinin | Antagonistic in axillary bud control. Cytokinin promotes outgrowth. SL can counteract it, and auxin suppresses cytokinin synthesis |
| Sugars | Sucrose promotes bud release and can reduce the influence of SL, which couples branching to carbon status |
| Gibberellin | Gibberellin signaling can reduce SL signaling effects through destabilization of DELLA-related and SL signaling components, with interaction in the rice tillering and stem elongation response [Inference, context-dependent] |
| Abscisic acid | SL promotes ABA-dependent stomatal closure in some conditions. ABA also regulates SL synthesis genes under stress in some species [Inference, mixed evidence] |
| Brassinosteroids | BES1 is reported to be destabilized through MAX2-dependent degradation, and BR can interact with SL in branching and shoot growth [Inference, mechanisms under study] |
| Karrikin and KAI2 signaling | Share MAX2 and have partly overlapping physiological effects, such as seedling photomorphogenesis |
| Phosphate and nitrogen status | Low nutrient availability strongly induces SL synthesis, so SL integrates nutrient and hormonal control of architecture |

### Evolution

- SL biosynthesis (D27, CCD7, CCD8, MAX1-type enzymes), D14-type receptors, and MAX2 are found in land plants. The bryophyte *Marchantia paleacea* produces and exudes SLs, and the liverwort relies on SL signaling for rhizoid development and for interaction with AM fungi, which suggests an ancient role in rhizosphere communication [Inference, based on a small number of bryophyte species].
- Charophyte algae of the Charales and Coleochaetales contain SL-related genes and some synthesize SL-like compounds, while the moss *Physcomitrium patens* has *CCD7* and *CCD8* orthologs, produces carlactone-type compounds, and uses SL-like signals in colony spacing. Precise D14-type perception in bryophytes remains debated, and the paralog KAI2 has diversified into multiple clades [Inference].
- The SL and KAI2 receptor families expanded and diversified in angiosperms. In parasitic Orobanchaceae, KAI2-derived receptors (KAI2d or ShHTL) evolved to detect SL with high sensitivity, which allows the parasite to detect host roots.
- Loss of AM symbiosis in some lineages is associated with loss of genes required for symbiosis, but the SL pathway is largely retained, which shows a developmental role beyond symbiosis.

### Genetic and Mutant Analysis

| Mutant | Gene / lesion | Class | Phenotype | Rescued by SL? |
| --- | --- | --- | --- | --- |
| *max1* (Arabidopsis) | CYP711A1 | Biosynthesis | Increased branching | Yes (GR24) |
| *max3*, *max4* (Arabidopsis); *rms5*, *rms1* (pea); *d17*/*htd1*, *d10* (rice); *dad3*, *dad1* (petunia) | CCD7, CCD8 | Biosynthesis | Highly branched or tillering, semi-dwarf | Yes |
| *d27* (rice) | Isomerase | Biosynthesis | Increased tillering, dwarf | Yes |
| *max2* (Arabidopsis), *d3* (rice), *rms4* (pea) | F-box | Perception (shared with KAI2) | Increased branching, plus KAI2-pathway phenotypes | No |
| *d14* (rice), *atd14* (Arabidopsis), *rms3* (pea), *dad2* (petunia) | Receptor | Perception | Increased branching, SL-insensitive | No |
| *d53* (rice, gain-of-function) | Mutations in the degron-like region of the repressor | Stabilized repressor | Dwarf, high tillering, resistant to SL | No |
| *smxl6 smxl7 smxl8* (Arabidopsis) | Repressors | Loss of repression | Suppress the high-branching phenotype of *max2* | Not applicable |
| *kai2* (*htl*) | KAI2 | Karrikin and KL perception | Reduced seed germination, elongated hypocotyl, altered leaf shape | Not rescued by SL |
| *pdr1* (petunia) | ABC transporter | Transport | Reduced exudation and altered branching | Partly |

SL-deficient mutants are rescued by SL or GR24, and SL-insensitive mutants are not. Because grafting a wild-type root to a mutant scion can restore branching in biosynthetic mutants but not in perception mutants, grafts also help distinguish the classes. Phenotype severity varies with species and growth conditions.

### Experimental Methods

**Detection and quantification**

- LC–MS/MS with multiple reaction monitoring is the standard approach. Plant tissue and root exudates are extracted and enriched (often by solid-phase extraction), and deuterated internal standards correct for losses. Because SLs are scarce and unstable, large starting amounts and rapid handling are common.
- Bioassays measure parasitic seed germination (*Striga* or *Phelipanche* seeds conditioned and exposed to extracts) and AM fungal hyphal branching. These are sensitive but not specific.
- Fluorescent probes based on SL scaffolds (for example Yoshimulactone Green, YLG) release a fluorophore when hydrolyzed by D14-type hydrolases, and they are used to monitor receptor activity.

**Functional assays**

- Branching and tillering counts under controlled growth. Bud outgrowth assays in pea (including excised nodes in vitro) test hormone interactions.
- Grafting between wild type and mutants to assess biosynthesis versus perception.
- Marker gene expression (*BRC1*/*TB1*, *D53*, *SMXL*, *CCD7*/*CCD8*) by qPCR, and protein-stability assays using SMXL/D53 fusions.
- Protein–protein interaction assays (yeast two-hybrid, co-immunoprecipitation, split luciferase) for D14–D3/MAX2–SMXL complex formation, and *in vitro* ubiquitination assays.
- Differential scanning fluorimetry and enzyme kinetics with purified D14 to assess ligand binding and hydrolysis.

**Chemical tools**

| Tool | Target | Use |
| --- | --- | --- |
| GR24 (racemic) | Agonist of both D14 and KAI2 (via different enantiomers) | Standard SL analog, concentrations often 1 to 10 $\mu$M in plants. Interpretation requires enantiomer awareness |
| GR24$^{5DS}$ and GR24$^{ent\text{-}5DS}$ | Enantiomer-pure analogs | Discriminate between D14-dependent and KAI2-dependent responses |
| TIS108, tolfenpyrad-related compounds, and other biosynthesis inhibitors | Inhibit SL biosynthetic enzymes or SL levels | Reduce SL levels, used to test SL involvement and to probe parasitic seed germination |
| Fluridone, abamine-type inhibitors | Carotenoid or CCD inhibition, nonspecific | Reduce carotenoid-derived signals including SL [Inference, secondary effects possible] |
| Yoshimulactone Green (YLG) | Fluorogenic substrate of D14-type hydrolases | Visualize receptor activity |
| Karrikin (KAR$_1$, KAR$_2$) | KAI2 agonists | Separate KAI2 from D14 responses |
| Phosphate-limited growth | Natural inducer of SL synthesis | Induce endogenous SL production |

### Quantitative Modeling

**Receptor occupancy**

For a single-site model, the fraction of receptor bound with ligand $L$ (SL) with dissociation constant $K_d$ is:

$$\theta = \frac{[L]}{K_d + [L]}$$

Because D14 also hydrolyzes SL, an enzyme-kinetic view is also appropriate. With Michaelis–Menten kinetics, the rate of ligand turnover is:

$$v = \frac{V_{max}[L]}{K_m + [L]}$$

Hydrolysis lowers the SL concentration over time, which makes response duration dependent on enzyme turnover. D14 is a slow enzyme, with turnover on the order of one molecule per minute to hour, so it behaves partly as a single-turnover ligand sensor [Inference, based on in vitro studies].

**Dynamics of SL level and feedback**

A simple model of SL concentration $S$ with synthesis repressed by signaling output $R$ is:

$$\frac{dS}{dt}=\frac{V}{1+(R/K_R)^{n}}-k_{deg}S, \qquad R=\frac{S^{m}}{K_S^{m}+S^{m}}$$

Because SL signaling negatively regulates its own biosynthetic genes, the steady-state SL level is buffered against changes in maximal synthesis rate.

**Example: Feedback Buffering of SL Level**

The parameters are illustrative and arbitrary (not measured data).

```python
K_R, K_S, n, m, k = 0.5, 1.0, 2, 1, 1.0   # arbitrary units

def steady_state(V):
    lo, hi = 0.0, V / k          # S cannot exceed the no-feedback level
    for _ in range(80):
        S = (lo + hi) / 2
        R = S**m / (K_S**m + S**m)
        net = V / (1 + (R / K_R) ** n) - k * S
        if net > 0:
            lo = S
        else:
            hi = S
    return (lo + hi) / 2

print(f"{'Vmax':>6} {'with feedback':>15} {'no feedback':>13}")
for V in (1.0, 4.0, 16.0):
    print(f"{V:6.1f} {steady_state(V):15.2f} {V / k:13.2f}")
```

**Output**



```
  Vmax   with feedback   no feedback
   1.0            0.74           1.00
   4.0            1.97           4.00
  16.0            4.95          16.00
```

A sixteen-fold rise in synthetic capacity raises the steady-state SL level by about 6.7-fold with feedback and 16-fold without it. This is the quantitative logic of feedback buffering, and it fits the observation that SL-insensitive mutants overexpress biosynthesis genes. The values are illustrative and the model ignores transport, compartmentation, and enzyme-level regulation.

**Phosphate-dependent induction**

A Hill-type function can describe the increase in SL synthesis as available phosphate $P_i$ falls:

$$V(P_i)=V_{min}+(V_{max}-V_{min})\frac{K_P^{h}}{K_P^{h}+P_i^{h}}$$

Here $K_P$ is the phosphate level at half-maximal induction and $h$ is a cooperativity coefficient. This captures the saturating increase in synthesis under starvation, though real regulation also involves systemic phosphate-status signals [Inference, conceptual simplification].

### Agricultural and Biotechnological Applications

- **Parasitic weed control:** *Striga* and *Orobanche* cause large losses in cereals and legumes in parts of Africa and the Mediterranean. Approaches include:
  - Suicidal germination, in which synthetic SL analogs such as GR24 stimulate germination in the absence of a host, so seeds die. Practical use is limited by cost, SL stability, and field delivery.
  - Breeding or engineering crops with SLs that are weaker germination stimulants (for example *lgs1* sorghum), with the caveat of altered AM symbiosis or plant architecture.
  - Agrochemicals that inhibit SL-dependent germination, or that block the parasite's SL receptor (ShHTL-type receptors).
- **Plant architecture:** SL pathway alleles influence tillering and branching, and weak alleles could tune architecture to improve yield. For example, *IPA1* alleles have been used in rice breeding for ideal plant architecture.
- **Phosphorus use efficiency:** Because SLs link phosphate status to root architecture and mycorrhization, manipulating SL could improve nutrient acquisition [Inference, field data are limited].
- **Drought and stress tolerance:** SL application or modification of SL signaling may modulate stress responses, but trade-offs with growth and results vary among species [Inference].
- **Horticulture:** SL analogs and biosynthesis inhibitors can be used to modulate branching in ornamentals, though commercial use is limited.
- **Biocontrol and symbiosis:** SL signaling is investigated to enhance AM colonization in low-input agriculture, and microbial inoculants may take advantage of SL signals.

Production and stability remain constraints. Natural SLs are expensive to obtain, chemically unstable, and difficult to synthesize, which has driven development of simpler, more stable analogs.

### Common Misconceptions

- **"SLs are only parasitic-plant germination stimulants."** SLs are endogenous hormones that control branching, root development, and senescence, and plants did not evolve them to feed parasites.
- **"D14 is a conventional receptor that only binds the hormone."** D14 is also an enzyme that hydrolyzes SL, and the roles of catalysis and conformational change in signaling are still being resolved.
- **"MAX2 is specific to strigolactone signaling."** MAX2 is shared with KAI2 signaling, so *max2* phenotypes combine SL and KAI2 effects.
- **"GR24 specifically activates the SL pathway."** Racemic GR24 activates both D14 and KAI2 pathways, so enantiomer-pure analogs or mutants are needed to attribute effects.
- **"SL acts the same way in all plants."** The active SL, the weighting of TB1/BRC1-dependent versus auxin-transport mechanisms, and nutrient responses differ among species.
- **"SL is made only in roots and moves to shoots."** Shoots also synthesize SL, and local synthesis contributes to bud inhibition.
- **"SL-deficient mutants and SL-insensitive mutants are the same."** Biosynthesis mutants are rescued by SL, and perception mutants are not.
- **"SLs are just branching inhibitors."** In addition to branching control, they regulate rhizosphere interactions, stress responses, leaf senescence, and secondary growth.

**Conclusion**

Strigolactones are carotenoid-derived hormones and rhizosphere signals produced from $\beta$-carotene through D27, CCD7, and CCD8 to carlactone, then diversified by MAX1-type cytochrome P450 and other enzymes. They are perceived by the α/β-hydrolase receptor D14, which acts together with the F-box protein D3/MAX2 to trigger proteasomal degradation of SMXL6/7/8 (D53) repressors, releasing transcriptional programs that include TB1/BRC1 and limit bud outgrowth. SL levels are regulated by nutrient status, especially phosphate, and by feedback from signaling, auxin, and sugars. As exuded signals, SLs recruit AM fungi and also expose roots to parasitic plants, whose receptors evolved from the KAI2 family. A parallel KAI2–MAX2–SMAX1/SMXL2 pathway handles karrikins and an endogenous ligand, and its overlap with SL signaling makes receptor- and repressor-level genetics essential for correct interpretation. Agricultural interest centers on managing parasitic weeds, tuning architecture, and improving nutrient acquisition, with trade-offs among these roles.

**Related Topics**

- Carotenoid cleavage dioxygenases and apocarotenoid signaling
- Karrikin and KAI2 signaling and smoke-stimulated germination
- Auxin transport, canalization, and apical dominance
- Axillary bud dormancy and outgrowth control (TB1/BRC1, sugars, cytokinin)
- Arbuscular mycorrhizal symbiosis and the common symbiosis signaling pathway
- Phosphate starvation responses and root system architecture
- Parasitic plant biology: *Striga*, *Orobanche*, and *Phelipanche*
- α/β-hydrolase fold receptors and enzyme-receptor ligand mechanisms
- SCF E3 ubiquitin ligases and Clp-ATPase-like repressor degradation
- Rice tillering and ideal plant architecture (IPA1, D53)