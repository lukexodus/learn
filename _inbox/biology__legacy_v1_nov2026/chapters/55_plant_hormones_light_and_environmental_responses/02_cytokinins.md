## Cytokinins

### Overview

**Cytokinins (CKs)** are a class of plant hormones that promote cell division (cytokinesis), shoot formation, and delay of leaf senescence. Chemically, most are N⁶-substituted adenine derivatives. They are synthesized mainly in root tips, but also in shoot meristems, developing seeds and young leaves. They act locally (paracrine) and over long distances through the xylem and phloem. They control the balance between cell proliferation and differentiation in meristems, and they interact with auxin, the hormone that drives apical dominance and root initiation.

**Key Points**

- Cytokinins are N⁶-substituted adenine (or, for some synthetic compounds, phenylurea) molecules.
- The classic effect is stimulation of cell division in the presence of auxin.
- The **auxin:cytokinin ratio** determines organogenic outcome in tissue culture.
- Signaling occurs through a **multistep phosphorelay** (a two-component-like system adapted to eukaryotes).
- Active levels are set by a balance of biosynthesis (IPT, CYP735A, LOG), transport, conjugation and irreversible degradation (CKX).

---

### Historical Background

| Year | Milestone |
| --- | --- |
| 1913 | Haberlandt reports a diffusible wound factor from phloem that induces cell division in potato tuber tissue. |
| 1955 | Miller, Skoog and colleagues isolate **kinetin** (6-furfurylaminopurine) from autoclaved herring-sperm DNA. It is an artifact, not a natural plant hormone. |
| 1957 | Skoog and Miller show that the **auxin:cytokinin ratio** controls root versus shoot organogenesis in tobacco pith cultures. |
| 1961–1963 | **Zeatin** is isolated from immature maize endosperm (Miller; Letham), the first naturally occurring cytokinin. |
| 1965 | The term "cytokinin" is adopted for compounds promoting cytokinesis. |
| 1978–1980s | Agrobacterium T-DNA is found to carry an *ipt* (isopentenyltransferase) gene, linking cytokinin biosynthesis to crown gall tumors. |
| 2001 | CRE1/AHK4 is identified as a cytokinin receptor. |
| 2001–2007 | Plant IPT genes are cloned (2001) and the CYP735A hydroxylases and the LOG pathway are characterized (2004–2007). |

---

### Chemical Structure and Classification

#### Natural Cytokinins

Cytokinins are classified by the N⁶ side chain.

**Isoprenoid cytokinins** have an isopentenyl-derived side chain:

| Name | Abbreviation | Side chain feature | Comment |
| --- | --- | --- | --- |
| N⁶-(Δ²-isopentenyl)adenine | iP | Isopentenyl | Abundant in phloem; precursor of tZ |
| *trans*-Zeatin | tZ | Hydroxylated, *trans* | Highly active; dominant xylem-borne form |
| *cis*-Zeatin | cZ | Hydroxylated, *cis* | Generally lower activity; important in some monocots and during early development |
| Dihydrozeatin | DHZ | Saturated side chain | Resistant to many CKX enzymes |

**Aromatic cytokinins** carry a benzyl-type side chain. They include N⁶-benzyladenine (BAP, found in trace amounts in some species) and the topolins (ortho- and meta-topolin).

#### Synthetic Cytokinins

- **Adenine-type:** kinetin, BAP (widely used in tissue culture).
- **Phenylurea-type:** diphenylurea (DPU), **thidiazuron (TDZ)**, forchlorfenuron (CPPU). These lack the purine ring, are strongly active in bioassays, and also act as inhibitors of cytokinin oxidase/dehydrogenase.

#### Molecular Forms (Metabolic Interconversion)

| Form | Role |
| --- | --- |
| **Free base** (e.g., tZ, iP) | Biologically active; binds receptors |
| **Riboside** (e.g., tZR) | Major transport form |
| **Ribotide** (nucleotide monophosphate) | Biosynthetic precursor; substrate for LOG enzymes |
| **N7- and N9-glucosides** | Largely inactive and considered irreversible deactivation products |
| **O-glucosides** (on the zeatin hydroxyl) | Reversible storage form; hydrolyzable by β-glucosidases |

---

### Biosynthesis

#### Core Pathway

1. **N-prenylation of adenine nucleotides.** Adenylate isopentenyltransferases (**IPT**) transfer a dimethylallyl group from **dimethylallyl diphosphate (DMAPP)** to the N⁶ position of ATP or ADP, forming iP riboside 5′-triphosphate or 5′-diphosphate (iPRTP, iPRDP).
2. **Hydroxylation to tZ-type.** Cytochrome P450 monooxygenases **CYP735A1/CYP735A2** hydroxylate the side chain of iP-nucleotides, producing tZ-nucleotides.
3. **Activation.** **LONELY GUY (LOG)** phosphoribohydrolases convert nucleotide monophosphates directly into the active free-base cytokinin, bypassing the older assumed two-step route of dephosphorylation then deribosylation.
4. **Alternative source: tRNA.** Certain tRNA-IPT enzymes (in *Arabidopsis*, IPT2 and IPT9) prenylate adenine at position 37 of specific tRNAs. Turnover of these tRNAs yields mainly **cZ-type** cytokinins.

```mermaid
flowchart TD
    DMAPP["DMAPP (from MEP / MVA pathways)"] --> IPT["IPT (adenylate isopentenyltransferase)"]
    ATP["ATP / ADP"] --> IPT
    IPT --> iPN["iP-ribotides (iPRTP / iPRDP / iPRMP)"]
    iPN --> CYP["CYP735A1 / CYP735A2"]
    CYP --> tZN["tZ-ribotides"]
    iPN --> LOG1["LOG (phosphoribohydrolase)"]
    tZN --> LOG2["LOG (phosphoribohydrolase)"]
    LOG1 --> iP["iP free base (active)"]
    LOG2 --> tZ["tZ free base (active)"]
    tRNA["tRNA prenylation (tRNA-IPT)"] --> cZ["cZ-type cytokinins"]
    tZ --> CKX["CKX (irreversible cleavage)"]
    iP --> CKX
    tZ --> OGT["O-glucosylation (reversible storage)"]
    tZ --> NGT["N-glucosylation (irreversible)"]
```

#### Precursor Supply

DMAPP is supplied by the plastidial **MEP pathway** and the cytosolic **MVA pathway**. Isotope-labeling work in *Arabidopsis* indicates that iP-type cytokinins derive mainly from MEP-derived DMAPP, while tZ-type side chains receive contributions from both pathways [Inference: the exact ratio may vary with species, tissue and developmental state].

#### Sites of Synthesis

- Root apical meristem and root cap (historically considered the principal site).
- Shoot apical meristem and young leaf primordia.
- Developing seeds and fruits.
- Vascular tissues (cambium, phloem companion cells).
- Nodules, in symbiotic legumes.

Different *IPT* family members show distinct expression patterns (e.g., AtIPT3 in phloem companion cells and AtIPT5 in root tips), supporting localized, tissue-specific hormone production.

---

### Transport

| Route | Dominant forms | Direction | Notes |
| --- | --- | --- | --- |
| **Xylem** | tZ-type (especially tZ riboside) | Root → shoot | Conveys root-derived nutritional status signals to the shoot; **ABCG14** loads cytokinins into the xylem in roots |
| **Phloem** | iP-type | Shoot → root | Involved in shoot-to-root feedback on root growth and nodulation |
| **Cell-to-cell** | Free bases and ribosides | Local | Mediated by **PUP** (purine permeases), **ENT** (equilibrative nucleoside transporters) and **AZG** transporters |

Cytokinins are not polarly transported in the way auxin is, but their local distribution is still tightly patterned through transporter placement and localized metabolism.

---

### Metabolism and Inactivation

#### Cytokinin Oxidase/Dehydrogenase (CKX)

**CKX** is a FAD-dependent enzyme that irreversibly cleaves the unsaturated N⁶ side chain of iP, tZ and their ribosides, releasing adenine (or its derivative) and an aldehyde. *Arabidopsis* has seven *CKX* genes with different subcellular locations (vacuole, apoplast, cytosol), allowing compartment-specific control. Dihydrozeatin and aromatic cytokinins resist most CKX activity.

#### Conjugation

- **N-glucosylation** (UGT76C1/C2 in *Arabidopsis*) gives stable, essentially inactive conjugates.
- **O-glucosylation** (zeatin O-glucosyltransferases) gives reversible conjugates that can be hydrolyzed to release active zeatin.

#### Simplified Homeostasis Model

For a lumped active-cytokinin pool of concentration $C$ in a tissue:

$$\frac{dC}{dt} = k_{syn} + k_{rel}[C_{store}] + J_{in} - (k_{ckx} + k_{conj})C - J_{out}$$

where $k_{syn}$ is the biosynthetic input (via IPT/CYP735A/LOG), $k_{rel}$ the release rate from reversible stores, $J_{in}$ and $J_{out}$ net transport fluxes, and $k_{ckx}$, $k_{conj}$ the first-order inactivation rates. At steady state, $dC/dt = 0$. This is an illustrative simplification; real systems involve spatial compartmentation and feedback (e.g., cytokinin induces *CKX* expression).

---

### Perception and Signal Transduction

#### The Multistep Phosphorelay

Cytokinin signaling is a phosphorelay derived from bacterial two-component systems.

1. **Perception.** Cytokinin binds the **CHASE domain** of a membrane-bound **histidine kinase receptor**: **AHK2, AHK3** or **AHK4/CRE1/WOL** in *Arabidopsis*. Much of this receptor pool resides on the **endoplasmic reticulum** membrane, with a fraction at the plasma membrane. Receptors bind tZ and iP with affinities in the low-nanomolar range in vitro, with isoform-specific preferences [behavior varies with assay conditions].
2. **Autophosphorylation.** Ligand binding triggers autophosphorylation of a conserved histidine, followed by transfer of the phosphoryl group to an aspartate in the receiver domain.
3. **Phosphotransfer.** **Arabidopsis histidine phosphotransfer proteins (AHP1–5)** accept the phosphate and shuttle between the cytosol and nucleus. AHP6 is a pseudo-phosphotransfer protein that **inhibits** signaling.
4. **Response regulator activation.** In the nucleus, AHPs phosphorylate **type-B ARRs** (*Arabidopsis* Response Regulators), a family of eleven MYB-like transcription factors (e.g., ARR1, ARR2, ARR10, ARR11, ARR12).
5. **Transcription.** Activated type-B ARRs induce primary-response genes, including **type-A ARRs**, **cytokinin response factors (CRFs)**, and genes involved in cell cycle and meristem control.
6. **Negative feedback.** The ten **type-A ARRs** (e.g., ARR5, ARR7, ARR15) are small response regulators that lack DNA-binding domains and attenuate signaling, probably by competing for phosphoryl groups from AHPs. They are rapidly induced by cytokinin and are widely used as reporter readouts.

(svg_diagram) is included in the label of the following illustration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" font-family="Arial, sans-serif" font-size="13">
<rect x="0" y="0" width="720" height="360" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111">Cytokinin Multistep Phosphorelay (svg_diagram)</text>
<rect x="250" y="40" width="220" height="34" rx="6" fill="#e8f4e8" stroke="#2e7d32" />
<text x="360" y="62" text-anchor="middle" fill="#111">Cytokinin (tZ, iP)</text>
<rect x="210" y="95" width="300" height="44" rx="6" fill="#e3edf9" stroke="#1565c0" />
<text x="360" y="113" text-anchor="middle" fill="#111">AHK2 / AHK3 / AHK4 receptor</text>
<text x="360" y="130" text-anchor="middle" fill="#111">(CHASE domain, histidine kinase)</text>
<text x="530" y="122" fill="#555" font-size="12">ER membrane</text>
<rect x="250" y="170" width="220" height="40" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="360" y="195" text-anchor="middle" fill="#111">AHP1–5 (phosphate shuttle)</text>
<rect x="20" y="240" width="680" height="100" rx="10" fill="none" stroke="#777" stroke-dasharray="6,4" />
<text x="36" y="258" fill="#555" font-size="12">Nucleus</text>
<rect x="50" y="275" width="230" height="44" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="165" y="294" text-anchor="middle" fill="#111">Type-B ARR (phosphorylated)</text>
<text x="165" y="311" text-anchor="middle" fill="#111">transcription factor</text>
<rect x="320" y="275" width="190" height="44" rx="6" fill="#e0f7fa" stroke="#00838f" />
<text x="415" y="294" text-anchor="middle" fill="#111">Cytokinin-response</text>
<text x="415" y="311" text-anchor="middle" fill="#111">genes (CRFs, cell cycle)</text>
<rect x="545" y="275" width="145" height="44" rx="6" fill="#ffebee" stroke="#c62828" />
<text x="617" y="294" text-anchor="middle" fill="#111">Type-A ARR</text>
<text x="617" y="311" text-anchor="middle" fill="#111">(negative feedback)</text>
<line x1="360" y1="74" x2="360" y2="95" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="360" y1="139" x2="360" y2="170" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="372" y="158" fill="#555" font-size="12">P</text>
<line x1="300" y1="210" x2="190" y2="275" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="225" y="236" fill="#555" font-size="12">P</text>
<line x1="280" y1="297" x2="320" y2="297" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="510" y1="297" x2="545" y2="297" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<path d="M617,275 L617,190 L478,190" fill="none" stroke="#c62828" stroke-width="1.5" stroke-dasharray="5,3" />
<line x1="478" y1="180" x2="478" y2="200" stroke="#c62828" stroke-width="2.5" />
<text x="545" y="182" fill="#c62828" font-size="12">inhibits phosphorelay</text>
</svg>

#### Additional Regulators

- **AHP6** acts as a competitive inhibitor of phosphotransfer. In protoxylem specification it patterns xylem versus phloem identity.
- **CRFs** (AP2/ERF-family transcription factors) mediate a branch of the response independent of the type-B ARR cascade.
- The ethylene-signaling kinase CTR1 and other histidine-kinase-based sensors (ethylene receptors) are phylogenetically related to this system, but they signal through different downstream components.

---

### Physiological Roles

#### Cell Division and Organogenesis

Cytokinin promotes G1/S and G2/M progression, partly via induction of **D-type cyclins** (e.g., *CYCD3;1*). In culture, the combination of auxin and cytokinin is required for sustained division of callus cells.

#### The Auxin:Cytokinin Ratio

**Auxin** is the hormone (e.g., indole-3-acetic acid, IAA) that promotes root initiation, cell elongation and apical dominance. Define the culture medium ratio:

$$R = \frac{[\text{auxin}]}{[\text{cytokinin}]}$$

| Ratio $R$ | Typical outcome (tobacco pith, classic result) |
| --- | --- |
| High | Root regeneration |
| Intermediate (≈ 1) | Undifferentiated callus growth |
| Low | Shoot regeneration |

The precise thresholds vary with species, explant type, and the specific auxin and cytokinin used.

#### Shoot Apical Meristem (SAM)

- Cytokinin signaling activates ***WUSCHEL (WUS)***, a homeodomain gene that maintains stem-cell identity in the organizing center.
- WUS in turn represses several type-A ARRs, strengthening local cytokinin signaling.
- The CLAVATA3 peptide restricts WUS expression, providing a negative-feedback loop.
- KNOX transcription factors such as STM induce *IPT7*, sustaining cytokinin production at the meristem.

#### Root Meristem

Cytokinin promotes **differentiation** at the transition zone. Through ARR1 it induces *SHY2/IAA3*, which represses auxin transport and signaling, setting the final size of the root meristem. Cytokinin therefore generally **inhibits primary root elongation** and lateral root initiation, opposite to its effect in shoots.

#### Apical Dominance and Bud Outgrowth

Apical dominance is the suppression of axillary buds by the shoot tip. Auxin from the shoot apex suppresses local cytokinin biosynthesis in the stem, while cytokinin applied to axillary buds promotes their outgrowth. **Strigolactones** (carotenoid-derived branching-inhibitor hormones) act antagonistically to cytokinin in bud outgrowth.

#### Delay of Leaf Senescence

Cytokinins maintain chlorophyll, photosynthetic proteins and membrane integrity, and they promote **sink strength** (nutrient mobilization toward cytokinin-treated tissue), partly by inducing cell wall invertase. The **Richmond–Lang effect** (1957) showed that cytokinin application delays yellowing in detached leaves.

#### Chloroplast Development and Light Responses

Cytokinin promotes the conversion of etioplasts to chloroplasts, increases chlorophyll biosynthesis and stimulates expression of light-harvesting genes. In darkness, cytokinin-treated *Arabidopsis* seedlings show short hypocotyls and partial de-etiolation, a phenotype resembling light-grown growth.

#### Nutrient Signaling

Nitrate availability induces *IPT3* (via the nitrate transceptor NRT1.1/NPF6.3) and tZ-type production via *CYP735A*, providing a long-distance root-to-shoot signal of nitrogen status.

#### Symbiosis and Pathogen Interactions

- In legumes, the cytokinin receptor **LHK1** (*Lotus*) is a key regulator of nodule organogenesis. Gain-of-function alleles produce spontaneous nodules.
- *Agrobacterium tumefaciens* T-DNA carries an *ipt* gene whose expression in host cells causes cytokinin overproduction and crown gall tumors.
- *Rhodococcus fascians* induces leafy galls through cytokinin secretion.

#### Stress Responses

Cytokinin levels and signaling generally decline under drought and salinity. Experimental transgenic lines with stress- or senescence-activated *IPT* expression (e.g., the *SARK* promoter) maintained photosynthesis and yield under drought in tobacco and other species [behavior varies with species, promoter and growth conditions].

#### Cross-Talk with Other Hormones

| Hormone | Interaction |
| --- | --- |
| **Auxin** | Mutual regulation of biosynthesis, transport and signaling; antagonistic in root and apical dominance, cooperative in cell division |
| **Abscisic acid (ABA)** | Generally antagonistic in stomatal regulation, seed germination and stress responses |
| **Ethylene** | Cytokinin can stabilize ACS enzymes and increase ethylene production; shared effects on root growth |
| **Gibberellin** | Antagonistic in SAM maintenance and differentiation |
| **Strigolactone** | Antagonistic in axillary bud outgrowth |

---

### Genetic Evidence

| Genotype / Line | Phenotype |
| --- | --- |
| *Arabidopsis* *ahk2 ahk3 cre1* triple mutant | Severely dwarfed shoots, small SAM, enlarged roots, reduced cytokinin sensitivity |
| *Arabidopsis* *ipt1 ipt3 ipt5 ipt7* quadruple mutant | Reduced cytokinin content, small SAM, enlarged root system |
| *Arabidopsis* *ckx3 ckx5* | Enlarged inflorescence meristems, more flowers and seeds |
| *Arabidopsis* *wol* (*cre1* allele) | Reduced vascular cell divisions; loss of phloem and a single protoxylem pole |
| *Arabidopsis* *ahp6* | Disrupted protoxylem patterning |
| Rice *Gn1a* (*OsCKX2*) loss-of-function | Higher grain number per panicle |
| Rice *log* mutants | Meristem defects and reduced inflorescence branching |
| *SAG12::IPT* transgenic plants | Autoregulated cytokinin production at senescence onset, delaying leaf senescence without gross developmental abnormalities |

---

### Experimental Methods

#### Bioassays (Classical)

- **Tobacco callus assay:** cytokinin-dependent callus growth in the presence of auxin.
- **Amaranthus betacyanin assay:** cytokinin-induced pigment synthesis in dark-grown cotyledons.
- **Detached leaf chlorophyll retention (wheat or radish).**
- **Cucumber or radish cotyledon expansion.**

#### Quantification

- **LC-MS/MS** (UHPLC coupled with tandem MS) with deuterated or ¹³C/¹⁵N-labeled internal standards is the standard method for profiling free bases, ribosides, nucleotides and conjugates.
- Sample purification often uses mixed-mode solid-phase extraction.

#### Reporter Lines

- ***ARR5::GUS*** and ***pTCSn::GFP*** report cytokinin signaling output (response), not hormone concentration.
- Fluorescent nanosensors and biosensor designs are under active development [Unverified: sensitivity and dynamic range vary across published systems].

#### Genetic Tools

- Inducible overexpression of *CKX* (to deplete cytokinin) or *IPT* (to elevate it).
- Receptor mutants and dominant-negative type-B ARR constructs.

---

### Practical Examples

**Example: Preparing a shoot-induction medium**

A common regeneration medium uses Murashige and Skoog (MS) basal salts supplemented with 1.0 mg/L BAP and 0.1 mg/L NAA (naphthaleneacetic acid, a synthetic auxin).

Molar concentrations:

$$[\text{BAP}] = \frac{1.0\ \text{mg/L}}{225.25\ \text{g/mol}} \approx 4.44\ \mu\text{M}$$



$$[\text{NAA}] = \frac{0.1\ \text{mg/L}}{186.21\ \text{g/mol}} \approx 0.54\ \mu\text{M}$$

The molar ratio is

$$R = \frac{0.54}{4.44} \approx 0.12$$

which is a low auxin:cytokinin ratio, favoring shoot formation in many dicot explants. Because responses are species-dependent, concentrations are typically optimized empirically.

**Output**

| Parameter | Value |
| --- | --- |
| BAP | ≈ 4.44 µM |
| NAA | ≈ 0.54 µM |
| Auxin:cytokinin molar ratio | ≈ 0.12 |

**Example: Delaying senescence in cut flowers**

Dipping or pulsing cut flowers (e.g., lilies, alstroemeria) in a BAP solution can slow leaf yellowing, because cytokinin maintains chlorophyll and protein levels. Effectiveness depends on species and dose.

**Example: Interpreting a CKX overexpression phenotype**

Plants overexpressing *CKX* have reduced cytokinin content. The expected phenotype is a smaller shoot meristem, slow shoot growth and delayed leaf initiation, with enlarged root systems and increased lateral roots. The phenotype is consistent with cytokinin acting as a positive regulator of shoot growth and a negative regulator of root growth.

---

### Agricultural and Biotechnological Applications

| Application | Compound / Approach | Purpose |
| --- | --- | --- |
| Plant tissue culture | BAP, kinetin, TDZ, meta-topolin | Shoot multiplication and regeneration; meta-topolin can reduce physiological disorders such as hyperhydricity in some species |
| Fruit size enhancement | Forchlorfenuron (CPPU) | Increases fruit size in kiwifruit and grapes |
| Cotton defoliation | Thidiazuron (at defoliant rates) | Promotes leaf abscission, partly through induced ethylene |
| Fruit thinning | BAP (with other regulators) | Used in apple and other orchard crops |
| Postharvest quality | Cytokinin dips or sprays | Delay of leaf and floral senescence |
| Crop improvement | *CKX* gene targeting (e.g., rice *Gn1a*) | Increased grain number and yield potential |
| Transgenic strategies | *SAG12::IPT* or stress-inducible *IPT* | Delayed senescence and improved stress tolerance |

Regulatory status and permitted uses of synthetic cytokinins differ by country and crop.

---

### Common Misconceptions

- **"Cytokinins are made only in roots."** Roots are a major source, but shoot meristems, leaves and seeds also synthesize them.
- **"Kinetin is a natural plant hormone."** Kinetin was first isolated as a DNA degradation artifact. Its natural occurrence in plants has been reported in some studies but remains debated [Unverified].
- **"Cytokinin always promotes growth."** Effects are organ-specific: it promotes shoot growth but restrains primary root elongation.
- **"The reporter signal equals hormone concentration."** TCSn and ARR5 reporters measure pathway output, which also depends on receptor and signaling-component abundance.

---

### Conclusion

Cytokinins are N⁶-substituted adenine-type hormones, synthesized through IPT, CYP735A and LOG enzymes and inactivated mainly by CKX and conjugation. They signal through a receptor histidine kinase–AHP–type-B ARR phosphorelay that induces type-A ARR negative feedback. They drive cell division, shoot meristem maintenance, delayed senescence, chloroplast development and nutrient signaling, and they act in a balance with auxin that governs organogenesis. Their commercial importance spans plant tissue culture, fruit production and crop-yield engineering.

**Related Topics**

- Auxins: biosynthesis, polar transport and signaling (TIR1/AFB–Aux/IAA)
- Strigolactones and shoot branching control
- Abscisic acid and stress signaling
- Ethylene biosynthesis and signaling
- Gibberellins and growth regulation
- Plant tissue culture and regeneration (callus induction, somatic embryogenesis)
- Shoot apical meristem regulation (WUS–CLV3 feedback)
- Leaf senescence and nutrient remobilization
- Legume–rhizobia nodulation signaling
- Two-component and phosphorelay signaling systems
- Plant hormone profiling by LC-MS/MS