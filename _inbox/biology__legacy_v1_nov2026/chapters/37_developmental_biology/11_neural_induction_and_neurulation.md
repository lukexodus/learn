## Neural Induction and Neurulation


### Overview

Neural induction is the process by which a region of dorsal embryonic ectoderm is instructed to adopt a neural fate rather than an epidermal fate, forming the **neural plate**. Neurulation is the subsequent set of morphogenetic events by which the neural plate is remodeled into the **neural tube**, the precursor of the brain and spinal cord. Together they establish the central nervous system (CNS) primordium and the adjacent neural crest. Molecular details, the relative importance of individual signals, and the timing of events differ among species, so statements below are typical of the cited model organism (*Xenopus*, zebrafish, chick, mouse, human) unless stated otherwise.

**Key Points**

- Neural induction is driven largely by **inhibition of BMP signaling** in the dorsal ectoderm, together with **FGF signaling** and modulation of **Wnt signaling**. The relative contribution of each differs between species.
- The classical source of neural-inducing activity is the **organizer** (Spemann organizer in amphibians; shield in zebrafish; Hensen's node in chick; node in mouse), which secretes BMP antagonists such as Noggin, Chordin, and Follistatin.
- The neural plate is regionalized along the anterior-posterior (A-P) axis by Wnt, FGF, and retinoic acid (RA) gradients and along the dorsoventral (D-V) axis by Shh and BMP/Wnt signals.
- Neurulation occurs by two main modes: **primary neurulation** (folding of the neural plate into a tube) and **secondary neurulation** (cavitation of a solid mesenchymal condensation, forming the caudal spinal cord).
- Failure of neural tube closure causes **neural tube defects** (NTDs), among the most common severe human congenital malformations.

### Core Terminology

| Term | Definition |
| --- | --- |
| Neural induction | Specification of ectoderm as neural tissue by signals from adjacent tissue or by intrinsic signaling changes |
| Neural plate | Thickened columnar epithelium of presumptive neural ectoderm on the dorsal surface |
| Neural plate border | Region between neural plate and non-neural ectoderm; source of neural crest and cranial placodes |
| Neural folds | Elevated lateral margins of the neural plate during folding |
| Neural groove | Midline depression of the neural plate |
| Neural tube | Closed epithelial tube derived from the neural plate |
| Neuropore | Open end of the neural tube (anterior and posterior neuropores) that closes late |
| Neural crest | Migratory, multipotent cell population arising at the neural plate border or dorsal neural tube |
| Primary neurulation | Neural tube formation by bending and fusion of the neural plate |
| Secondary neurulation | Neural tube formation by condensation and cavitation of mesenchyme (tail bud region) |
| Convergent extension (CE) | Narrowing of tissue in one axis and elongation in the perpendicular axis through cell intercalation |
| Apical constriction | Shortening of the apical surface of epithelial cells, driving bending |
| Medial hinge point (MHP) / dorsolateral hinge points (DLHP) | Sites of localized bending in the neural plate |
| Default model | Hypothesis that ectoderm adopts a neural fate unless BMP signaling instructs epidermis |
| Competence | The ability of ectoderm to respond to neural-inducing signals, which declines over time |
| Secondary body axis | Ectopic axis formed after organizer transplantation |

### Historical Foundations

- **Spemann and Mangold (1924):** Grafting the dorsal blastopore lip of an early newt gastrula to the ventral side of a host induced a secondary neural axis, with host cells contributing to the induced neural tissue. This established the organizer concept.
- **Nieuwkoop and others (mid-20th century):** Studies of tissue recombination showed that neural induction involves both an initial "activation" (anterior neural character) and a later "transformation" (posteriorization), the **activation-transformation model**.
- **Hemmati-Brivanlou and Melton (1990s):** Dissociated *Xenopus* animal cap cells adopt neural fate when BMP signaling is reduced (for example, by dominant-negative activin receptor or follistatin), supporting the **default model**.
- **Lamb et al. (1993), Sasai et al. (1994):** Noggin and Chordin, secreted by the organizer, were identified as BMP antagonists with neuralizing activity.
- **Later work in chick and mouse:** Showed that BMP inhibition alone is frequently insufficient and that **FGF** signaling and **Wnt** inhibition have important roles; the relative weighting remains an active research topic [Inference: the default model is a useful simplification, not a complete explanation in amniotes].

### Neural Induction: Molecular Mechanisms

#### BMP Inhibition (Default Model)

- BMP ligands (BMP2, BMP4, BMP7) signal through type I/II serine-threonine kinase receptors, phosphorylating SMAD1/5/8, which with SMAD4 enter the nucleus and promote epidermal gene expression while suppressing neural genes.
- Organizer-derived antagonists bind BMP ligands extracellularly and prevent receptor binding: **Noggin**, **Chordin** (homolog of *Drosophila* Short gastrulation, Sog), **Follistatin**, and in some contexts **Cerberus** (also antagonizing Nodal and Wnt).
- **Tolloid/BMP1** metalloproteases cleave Chordin, and **Twisted gastrulation (Tsg)** modulates the Chordin-BMP complex, shaping the BMP gradient (a pathway conserved in the *Drosophila* Dpp/Sog system with an inverted D-V axis).
- Resulting low BMP signaling permits expression of early neural genes (for example, *Sox2*, *Sox3*, *Zic* family, *Geminin*, *Otx2* anteriorly).

#### FGF Signaling

- FGF signaling through receptor tyrosine kinases and the **MAPK/ERK** pathway promotes neural character, in part by phosphorylating the linker region of SMAD1, which reduces BMP-SMAD activity, and in part by independent induction of neural genes.
- In chick, FGF from the node and underlying tissue is an early requirement for neural induction. In zebrafish and *Xenopus*, FGF contributes but its necessity versus sufficiency differs among studies and experimental conditions [Unverified: precise requirement hierarchy is model- and assay-dependent].

#### Wnt Signaling

- Wnt/β-catenin signaling must be **low** for anterior neural (forebrain) specification and **high** for posterior neural fate.
- Wnt antagonists (Dkk1, Frzb, Cerberus, Secreted Frizzled) secreted by the anterior organizer and anterior endomesoderm protect the rostral neural plate from posteriorization.
- Early maternal Wnt/β-catenin signaling is required to form the organizer itself, but later Wnt activity in prospective neural ectoderm biases cells away from neural fate in some contexts.

#### Nodal Signaling

- Nodal/Activin signaling (through SMAD2/3) establishes mesendoderm and the organizer. Its inhibition (for example, by Lefty, Cerberus, or in cultured stem cells by SB431542) is used in directed neural differentiation of pluripotent cells.

#### Intrinsic and Epigenetic Factors

- **Geminin** interacts with Brg1 chromatin remodeling components and promotes neural fate; **Sox2** and **Zic** factors maintain neural competence; **Churchill** and **Sip1** (ZEB2) are among factors described as acting downstream of FGF to repress mesodermal genes.
- Competence of ectoderm is restricted in time (for example, late gastrula ectoderm loses responsiveness to some neural inducers) and in space.

```mermaid
flowchart TD
    ORG["Organizer / node / shield"] -->|"secretes Noggin, Chordin, Follistatin"| BMPINH["Extracellular BMP inhibition"]
    ORG -->|"FGF and Wnt antagonists such as Dkk1, Cerberus"| FGFWNT["FGF activity up, Wnt activity low anteriorly"]
    BMPINH --> LOWBMP["Low BMP-SMAD1/5/8 signaling in dorsal ectoderm"]
    FGFWNT --> LOWBMP
    LOWBMP --> NEURALGENES["Sox2, Sox3, Zic, Geminin, Otx2"]
    NEURALGENES --> NP["Neural plate"]
    BMPHIGH["High BMP signaling ventrally"] --> EPI["Epidermis"]
    NP --> REG["A-P and D-V regionalization"]
```

#### Anterior-Posterior Regionalization

| Signal | Effect on neural plate |
| --- | --- |
| Low Wnt, low FGF, low RA | Forebrain (prosencephalon) identity (*Otx2*, *Six3*, *Foxg1*) |
| Moderate FGF/RA | Midbrain and hindbrain (*Otx2* boundary with *Gbx2*; isthmic organizer FGF8) |
| High Wnt, FGF, RA | Hindbrain and spinal cord (*Hox* genes expressed with colinear anterior limits) |

- The **isthmic organizer** (midbrain-hindbrain boundary), defined by the *Otx2*/*Gbx2* interface and expression of *Fgf8* and *Wnt1*, patterns the adjacent midbrain and cerebellum.
- The **anterior neural ridge** and **zona limitans intrathalamica** act as local signaling centers (FGF8 and Shh, respectively) patterning the forebrain.
- Hindbrain segments (**rhombomeres**) form with *Hox* gene boundaries and *Krox20* (*Egr2*) in rhombomeres 3 and 5, a segmentation-like pattern that relies on Eph/ephrin signaling for boundary sharpening.

### Neural Plate Border and Neural Crest Induction

- The neural plate border is specified at intermediate BMP levels together with Wnt and FGF, expressing *Pax3/7*, *Msx1*, *Zic1*, and *Tfap2*.
- Neural crest specifier genes include *Snail1/2*, *Foxd3*, *Sox9/10*, and *Twist*.
- Neural crest cells undergo an epithelial-to-mesenchymal transition (EMT), delaminate, and migrate widely to form peripheral neurons and glia, melanocytes, craniofacial cartilage and bone, and parts of the heart outflow tract.
- Cranial placodes (lens, olfactory, otic, trigeminal, and others) arise from the adjacent pre-placodal region.

### Neurulation

#### Primary Neurulation

Primary neurulation forms the brain and most of the spinal cord. The sequence in amniotes is:

1. **Neural plate shaping:** Cells of the plate elongate along the apical-basal axis (columnar thickening), assisted by microtubule-dependent elongation, while convergent extension narrows the plate mediolaterally and lengthens it along the A-P axis, mediated by **planar cell polarity (PCP)** signaling (Vangl2, Celsr1, Frizzled, Dishevelled, Prickle).
2. **Bending:** Localized **apical constriction** driven by actomyosin contractility (with regulators such as Shroom3, Rho kinase, and myosin II) forms hinge points. The **medial hinge point** is induced by notochord signals including Shh; **dorsolateral hinge points** form in the dorsal neural folds in response to BMP/Noggin balance and interaction with surface ectoderm.
3. **Elevation:** Neural folds rise, driven by force from adjacent surface ectoderm, underlying mesoderm expansion, and hydrostatic and extracellular matrix (hyaluronan) contributions. Mechanical forces from several tissues contribute, and their relative importance varies by species and level of the axis.
4. **Convergence and fusion:** The folds meet at the dorsal midline, and the neural ectoderm and surface ectoderm separate, with surface ectoderm sealing over the tube. Cell protrusions (lamellipodia, filopodia) from the apposed folds, and cadherin switching (N-cadherin in neural tissue, E-cadherin in surface ectoderm), contribute to fusion and separation.
5. **Neuropore closure:** In humans, closure is not a single zipper but starts at multiple sites; the **anterior neuropore** closes at about day 25 and the **posterior neuropore** at about day 27-28 of gestation (about 4 weeks), with some variability reported across sources.

#### Closure Initiation Sites (Mouse and Human)

| Site | Location | Notes |
| --- | --- | --- |
| Closure 1 | Hindbrain/cervical boundary | Spreads rostrally and caudally in a zipper-like way |
| Closure 2 | Forebrain-midbrain boundary (mouse) | Bidirectional closure |
| Closure 3 | Rostral end of forebrain | Zippering caudally |
| Posterior neuropore | Caudal end | Closes by zippering, with a transition to secondary neurulation |

Human closure sites are not identical to the mouse pattern and the existence and number of discrete sites in humans is less certain [Inference: based largely on comparative embryology and limited human embryo data].

#### Secondary Neurulation

- Occurs caudal to the posterior neuropore (approximately sacral and coccygeal levels in humans; lower spinal cord).
- Mesenchymal cells from the tail bud condense into a **medullary cord**, then undergo mesenchymal-to-epithelial transition and form lumens that coalesce into a central canal continuous with that of the primary tube.
- The terminal portion of the neural tube later regresses into the filum terminale.

#### Species Differences

- **Amphibians and teleosts:** In *Xenopus*, neurulation is similar to the amniote pattern with a hollow neural tube; zebrafish forms a **neural keel** (solid rod) that cavitates later (a form of secondary-like neurulation involving midline-crossing divisions), though terminology varies.
- **Chick:** Classic model for neurulation mechanics; anterior closure patterns differ from mouse.
- **Mouse:** Main genetic model for neural tube closure, with more than 200 mutants showing NTDs.

```mermaid
flowchart LR
    A["Ectoderm"] -->|"neural induction"| B["Neural plate"]
    B -->|"shaping and convergent extension"| C["Elongated, narrowed plate"]
    C -->|"hinge point formation and apical constriction"| D["Neural groove with raised folds"]
    D -->|"fold elevation and apposition"| E["Fusion at dorsal midline"]
    E --> F["Closed neural tube with neural crest delaminating"]
    F --> G["Neuropore closure"]
    G --> H["Secondary neurulation caudally"]
```

#### Cellular and Mechanical Basis

**Apical constriction** shortens the apical surface so that a population of cells forms a wedge shape. A simple geometric relationship links the apical width $a$, basal width $b$, and cell height $h$ to the bending angle $\theta$ of an epithelial sheet formed by $n$ cells:

$$\theta \approx n \cdot \frac{b - a}{h}$$

where $\theta$ is in radians and the approximation holds for small angles. This idealized relation ignores tissue thickness changes and neighbor-cell mechanics, so it is a conceptual aid rather than a predictive model [Inference: simplified geometric model].

**Convergent extension** conserves area approximately, so narrowing by a factor $r_w < 1$ in width is accompanied by lengthening by roughly $1 / r_w$ in length:

$$L_{\text{after}} \approx \frac{L_{\text{before}}}{r_w}$$

This relation is valid only to the extent that the tissue thickness and total area are conserved.

### Dorsoventral Patterning of the Neural Tube

- **Ventral:** The notochord and later floor plate secrete **Sonic hedgehog (Shh)**, forming a ventral-to-dorsal gradient. Class II genes (*Nkx2.2*, *Nkx6.1*, *Olig2*) are induced; Class I genes (*Pax6*, *Pax7*, *Irx3*, *Dbx1/2*) are repressed at different thresholds, and cross-repression sharpens domain boundaries. The resulting progenitor domains (p3, pMN, p2, p1, p0) produce V3 interneurons, motor neurons, V2, V1, and V0 interneurons, respectively.
- **Dorsal:** BMP and Wnt from the roof plate and overlying ectoderm induce dorsal identities (*Pax3/7*, *Msx*, *Math1/Atoh1*, *Gsh1/2*) and dorsal interneuron classes (dI1-dI6).
- Gradient interpretation depends on both signal concentration and exposure duration, and on Gli transcription factor processing (Gli3 repressor, Gli2 activator) and Ptch1 feedback [Inference: the relative weight of time versus dose is still studied].

### Human Disease: Neural Tube Defects

| Defect | Description |
| --- | --- |
| Anencephaly | Failure of anterior neuropore closure; absence of major portions of brain and skull; incompatible with long-term survival |
| Craniorachischisis | Open neural tube from brain through spinal cord; associated with core PCP gene mutations in mouse models (for example, *Vangl2*) |
| Spina bifida (myelomeningocele) | Failure of posterior closure with exposed spinal cord and meninges |
| Spina bifida occulta | Vertebral arch defect with intact skin cover; often asymptomatic |
| Encephalocele | Herniation of brain through a skull defect |
| Tethered cord / lipomyelomeningocele | Often associated with secondary neurulation defects |

**Risk factors and prevention**

- Folate status is a major modifiable factor. Periconceptional folic acid supplementation and food fortification substantially reduce the risk of NTDs in many populations, and public health guidance recommends supplementation before conception; individuals should follow guidance from a healthcare provider, since doses and recommendations differ by risk category.
- Other recognized factors include maternal diabetes, obesity, certain anti-seizure medications (for example, valproate), hyperthermia, and genetic variants affecting folate metabolism, PCP signaling, and closure mechanics. The inheritance is multifactorial in most cases.
- Mutation of genes such as *VANGL1/2*, *CELSR1*, *SHROOM3*, *GRHL2/3*, and *PAX3* has been implicated in human or mouse NTDs, with evidence strength varying by gene.

### Experimental Approaches

- **Grafting and explants:** Organizer transplants and animal cap assays test neural inducing activity (animal cap expression of *Sox2* or *NCAM* indicates neuralization; epidermal keratin indicates epidermis).
- **Misexpression and loss-of-function:** mRNA injection, electroporation (chick), morpholinos, CRISPR/Cas9, and conditional knockouts. Dominant-negative receptors and small-molecule inhibitors (for example, dorsomorphin/LDN193189 for BMP, SB431542 for Nodal/Activin/TGF-β) are used.
- **Live imaging:** Light-sheet and confocal imaging of fluorescent membrane and cytoskeletal reporters to track apical constriction, intercalation, and fusion dynamics in zebrafish, chick, and mouse (ex utero culture).
- **Directed differentiation of pluripotent stem cells:** **Dual SMAD inhibition** (BMP plus Nodal/Activin/TGF-β inhibition) efficiently converts human embryonic or induced pluripotent stem cells into neural progenitors, and neural tube-like organoids ("neuruloids," micropatterned neural-plate-border models) recapitulate aspects of induction and patterning [Inference: they model but do not fully recapitulate in vivo neurulation].

**Example: Idealized animal cap assay readout (typical outline; protocols vary by laboratory)**

1. Inject *Xenopus* embryos at 1-2 cell stage with mRNA for the test factor (for example, *noggin*) or a control.
2. Dissect animal caps at blastula stage and culture them to sibling gastrula or neurula stage.
3. Assay marker genes by RT-PCR or in situ hybridization.

```python
# Illustrative interpretation helper for animal cap RT-PCR marker results
# Values are qualitative: True = marker detected above control threshold
markers = {
    "Sox2": True,            # early neural
    "NCAM": True,            # pan-neural
    "Epidermal keratin": False,
    "Xbra": False            # pan-mesoderm; absence argues against mesoderm induction
}

def classify(m):
    if m["Sox2"] and m["NCAM"] and not m["Epidermal keratin"]:
        return "Neuralized (mesoderm-free)" if not m["Xbra"] else "Neural plus mesodermal contamination"
    if m["Epidermal keratin"] and not m["Sox2"]:
        return "Epidermal"
    return "Mixed / ambiguous"

print(classify(markers))
```

**Output**

```text
Neuralized (mesoderm-free)
```

This is a logic illustration with hypothetical inputs, not experimental data.

### Visual Summary

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img" aria-labelledby="nn-title">
<title id="nn-title">Neurulation Stages (svg_diagram)</title>
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Primary Neurulation, Transverse Sections (svg_diagram)</text>

<text x="90" y="56" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#222222`">1. Neural plate</text>

<path d="M 20 150 L 160 150" fill="none" stroke="`#7f6000`" stroke-width="3" />

<rect x="45" y="136" width="90" height="14" fill="`#2e75b6`" stroke="`#1f4e79`" stroke-width="1" />

<ellipse cx="90" cy="175" rx="14" ry="10" fill="`#c5e0b4`" stroke="`#385723`" stroke-width="1.5" />

<text x="90" y="205" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#444444`">notochord below</text>

<text x="90" y="125" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#444444`">plate (blue)</text>

<text x="270" y="56" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#222222`">2. Bending</text>

<path d="M 200 150 L 235 150 L 255 165 L 285 165 L 305 150 L 340 150" fill="none" stroke="`#7f6000`" stroke-width="3" />

<path d="M 235 144 L 255 159 L 285 159 L 305 144" fill="none" stroke="`#2e75b6`" stroke-width="8" />

<ellipse cx="270" cy="185" rx="14" ry="10" fill="`#c5e0b4`" stroke="`#385723`" stroke-width="1.5" />

<text x="270" y="215" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#444444`">hinge point + folds</text>

<text x="450" y="56" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#222222`">3. Elevation</text>

<path d="M 380 150 L 400 150 L 415 185 L 485 185 L 500 150 L 520 150" fill="none" stroke="`#7f6000`" stroke-width="3" />

<path d="M 400 144 L 415 179 L 485 179 L 500 144" fill="none" stroke="`#2e75b6`" stroke-width="8" />

<ellipse cx="450" cy="205" rx="14" ry="10" fill="`#c5e0b4`" stroke="`#385723`" stroke-width="1.5" />

<text x="450" y="235" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#444444`">folds rise, groove deepens</text>

<text x="620" y="56" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#222222`">4. Closed tube</text>

<path d="M 560 130 L 680 130" fill="none" stroke="`#7f6000`" stroke-width="3" />

<circle cx="620" cy="165" r="22" fill="none" stroke="`#2e75b6`" stroke-width="8" />

<circle cx="620" cy="165" r="9" fill="`#ffffff`" stroke="`#999999`" stroke-width="1" />

<circle cx="600" cy="138" r="4" fill="`#c00000`" />

<circle cx="640" cy="138" r="4" fill="`#c00000`" />

<ellipse cx="620" cy="205" rx="14" ry="10" fill="`#c5e0b4`" stroke="`#385723`" stroke-width="1.5" />

<text x="620" y="235" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#444444`">neural crest (red) delaminating</text>

<text x="360" y="285" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#444444`">Brown line: surface ectoderm. Blue: neural ectoderm. Green: notochord.</text>

<text x="360" y="305" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#555555`">Schematic only; proportions, cell numbers, and timing are not to scale</text>

</svg>

### Common Misconceptions and Cautions

- Neural induction is not caused by a single "neural inducer." It reflects combined inhibition of BMP and Wnt, activation of FGF, and context-dependent responses that vary among species.
- The default model describes dissociated amphibian ectoderm; amniote embryos show a more complex requirement for FGF and for signals from the node and underlying tissues, so the model should be applied cautiously.
- "Neural induction" and "neurulation" are different processes: the former specifies fate and the latter shapes the tissue. They overlap in time but are mechanistically distinct.
- Neural tube closure in humans does not occur as a single zipper from one end, and closure-site numbering from mouse studies does not map perfectly to human embryos.
- The timing of closure in humans is given in gestational or post-fertilization days, and numeric values vary depending on whether the reference counts from conception or from the last menstrual period.
- Folic acid reduces, but does not eliminate, NTD risk, and some NTD subtypes (for example, those linked to core PCP gene variants) are not obviously folate-responsive [Inference: based on mixed epidemiological and animal-model evidence].

**Conclusion**

Neural induction converts dorsal ectoderm into the neural plate through a combination of BMP antagonism, FGF signaling, and Wnt modulation that is initiated by the organizer, then refined by regionalizing signals along the A-P and D-V axes. Neurulation uses convergent extension, apical constriction, tissue elevation, and fusion to build the closed neural tube, with a distinct secondary mechanism forming the caudal end. Molecular and mechanical failures at any of these steps produce neural tube defects and other CNS malformations, which makes this process central to both developmental biology and human health.

**Related Topics**

- Embryonic induction and the Spemann-Mangold organizer
- BMP, FGF, Wnt, and Nodal signaling pathways
- Neural crest induction, EMT, and migration
- Planar cell polarity and convergent extension
- Dorsoventral patterning of the spinal cord by Shh and BMP
- Hindbrain segmentation and Hox gene regulation
- Cranial placodes and sensory organ development
- Neural tube defects: genetics, epidemiology, and prevention
- Directed differentiation of neural progenitors from pluripotent stem cells
- Neural tube organoids and neuruloids