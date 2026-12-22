## Pyroptosis and Ferroptosis


### Overview

**Pyroptosis** is a regulated, lytic, inflammatory form of cell death executed by **gasdermin** pore-forming proteins after cleavage by inflammatory caspases (or, in some contexts, other proteases). It is tightly linked to innate immune detection of pathogens and danger signals, and it releases the cytokines IL-1β and IL-18 together with other danger signals.

**Ferroptosis** is a regulated, non-apoptotic cell death driven by **iron-dependent peroxidation of polyunsaturated phospholipids** in cellular membranes, occurring when the cell's lipid-repair defenses (chiefly the GPX4 system) are overwhelmed. It does not depend on caspases or on gasdermin or MLKL pores.

Both are regulated forms of necrosis-like death, and both end in loss of plasma membrane integrity. They differ in what damages the membrane: a protein pore in pyroptosis, and chemical oxidation of lipids in ferroptosis.

### Prerequisites

| Concept | Concise definition | Why it is needed first |
| --- | --- | --- |
| Innate immunity and pattern recognition | Germline-encoded receptors detect conserved microbial patterns (PAMPs) and host danger signals (DAMPs) | Pyroptosis is triggered by such sensors |
| Inflammasome | A cytosolic multiprotein platform that activates caspase-1 | It is the classical pyroptosis initiator |
| Caspases | Cysteine proteases that cleave after aspartate; inflammatory caspases (caspase-1, -4, -5, -11) differ from apoptotic caspases (caspase-3, -7) | Caspase-1 and the LPS-sensing caspases cleave gasdermin D |
| Cytokines (IL-1β, IL-18) | Signaling proteins produced as inactive precursors that require proteolytic maturation | Their release is a hallmark of pyroptosis |
| Plasma membrane integrity | The lipid bilayer separates the cytosol from the extracellular space | Both death modes end in its failure |
| Regulated necrosis | Lytic death controlled by defined molecular machinery (for example necroptosis) | Provides the category into which both fall |
| Polyunsaturated fatty acids (PUFAs) | Fatty acids with two or more C=C double bonds; the bis-allylic hydrogens between double bonds are easily abstracted | These are the substrates of ferroptotic peroxidation |
| Free radicals and ROS | Species with unpaired electrons or reactive oxygen species, which can start chain reactions | Lipid peroxidation is a radical chain reaction |
| Redox couple: glutathione (GSH) | A cysteine-containing tripeptide antioxidant; GSH is the reduced form and GSSG the oxidized form | GPX4 uses GSH to detoxify lipid peroxides |
| Iron biochemistry | Fe²⁺ (ferrous) can donate electrons to peroxides (Fenton chemistry) generating radicals | Iron catalyzes lipid peroxidation |

**Learning progression:** We begin with pyroptosis because its logic (sense, cleave, form a pore) is a protein-level cascade that parallels other death pathways. We then turn to ferroptosis, which requires a chemical idea, radical chain oxidation of lipids, that is a different kind of reasoning. Comparing the two at the end shows that "lytic death" is not one mechanism.

### Concrete Entry Points

**Analogy.**

- *Pyroptosis* is a fire alarm that also breaks the door. A sensor detects smoke, activates a switch (caspase), and the switch assembles a pore that both sounds the alarm (IL-1β) and opens the cell.
- *Ferroptosis* is rust. No dedicated executioner machine is required. Iron and oxygen slowly oxidize the membrane, and the cell survives only as long as its antioxidant repair crew (GPX4 and GSH) keeps up.

**Two concrete scenarios.**

1. *Macrophages exposed to cytosolic bacterial lipopolysaccharide (LPS).* Caspase-11 (mouse) or caspase-4/5 (human) cleaves gasdermin D, pores form, and the cell lyses and releases inflammatory signals. This is pyroptosis.
2. *Cultured cells treated with erastin or RSL3 in iron-containing medium.* Erastin blocks cystine import (depleting GSH) and RSL3 inhibits GPX4. Lipid peroxides accumulate and cells die. Death is blocked by ferrostatin-1 (a radical-trapping antioxidant) or iron chelators, but not by caspase inhibitors. This is ferroptosis.

### Part 1: Pyroptosis

#### Definition and Historical Development

- **1992 onward:** Caspase-1 (then "ICE") was shown to cleave pro-IL-1β, and macrophage death after *Shigella* infection was linked to it.
- **2001:** The term "pyroptosis" (Greek *pyro*, fire, and *ptosis*, falling) was introduced for caspase-1-dependent inflammatory macrophage death.
- **2011:** Caspase-11 was shown to respond to cytosolic LPS (the "non-canonical" inflammasome pathway).
- **2015:** Gasdermin D (GSDMD) was identified as the substrate whose cleavage by inflammatory caspases triggers pyroptosis.
- **2016 onward:** Structural work showed that the N-terminal fragment assembles into large pores, and other gasdermins (for example GSDME) were linked to pyroptosis in other settings.

#### Gasdermin Family

Gasdermins share a two-domain design: an N-terminal pore-forming domain (GSDM-NT) held inactive by a C-terminal autoinhibitory domain (GSDM-CT) until a protease severs the linker.

| Gasdermin | Activating protease (examples) | Notes |
| --- | --- | --- |
| GSDMD | Caspase-1, -4, -5, -11; neutrophil elastase and cathepsin G (reported in neutrophils); caspase-8 in some contexts | Main executor of inflammasome-driven pyroptosis |
| GSDME (DFNA5) | Caspase-3 | Can convert apoptosis into lytic secondary-necrosis-like death in cells that express it |
| GSDMA | Streptococcal protease SpeB (reported) | Epithelial role |
| GSDMB | Granzyme A (reported), with debated details | Role is contested and context-dependent |
| GSDMC | Caspase-8 (reported) | Linked to some tumor and epithelial contexts |
| DFNB59 (PJVK) | Not an established pyroptosis effector | Family member with a distinct function in the auditory system |

The table reflects commonly reported relationships; research on GSDMA, GSDMB, and GSDMC is evolving and details may differ among studies.

#### Sensors and Inflammasomes

An **inflammasome** typically has three parts: a sensor, an adaptor (ASC, which contains a PYD and a CARD), and an effector caspase (pro-caspase-1). Assembly proceeds by homotypic domain interactions (PYD–PYD, CARD–CARD) that nucleate filaments, and ASC forms a large "speck."

| Sensor | Typical activators | Domain layout (summary) |
| --- | --- | --- |
| NLRP3 | Potassium efflux, crystals (monosodium urate, cholesterol), extracellular ATP, mitochondrial dysfunction; requires a priming step | PYD, NACHT, LRR |
| NLRC4 (with NAIP) | Bacterial flagellin and type III secretion apparatus proteins | CARD, NACHT, LRR |
| NLRP1 | Proteolytic cleavage of the N-terminus ("functional degradation"), some viral proteases, and other signals | Variable by species |
| CARD8 | Similar functional-degradation mechanism; sensitive to dipeptidyl peptidase inhibitors | FIIND, CARD |
| AIM2 | Cytosolic double-stranded DNA | HIN-200, PYD |
| Pyrin | Inactivation of RhoA by bacterial toxins | PYD, B-box, coiled coil, B30.2 |
| Non-canonical (caspase-4/5/11) | Cytosolic LPS bound directly by the caspase's CARD | CARD, protease |

#### Step-by-Step Mechanism (Canonical NLRP3 Pathway)

1. **Priming (signal 1).** A PAMP or cytokine (for example LPS acting through TLR4, or TNF) activates NF-κB, upregulating NLRP3 and *IL1B* (the gene for pro-IL-1β). Post-translational licensing of NLRP3 also contributes.
2. **Activation (signal 2).** A second stimulus (for example nigericin, ATP via P2X7, crystalline particles) triggers NLRP3 activation. K⁺ efflux is a common upstream event, though not the only one.
3. **Assembly.** NLRP3 oligomerizes and nucleates ASC filaments, which recruit pro-caspase-1.
4. **Autoproteolysis.** Proximity-induced cleavage generates active caspase-1.
5. **Substrate cleavage.** Caspase-1 cleaves pro-IL-1β and pro-IL-18 into mature forms and cleaves GSDMD between its N- and C-terminal domains.
6. **Pore formation.** GSDMD-NT binds acidic phospholipids (phosphoinositides, phosphatidylserine, cardiolipin) on the inner leaflet of the plasma membrane and oligomerizes into pores of inner diameter roughly 10–20 nm.
7. **Release.** Mature IL-1β and IL-18 exit through pores, and ion fluxes drive cell swelling.
8. **Lysis.** Final plasma membrane rupture depends on the membrane protein **NINJ1**, which has been reported to mediate rupture downstream of pore formation. Cells may release some cytokine before they lyse.

**Non-canonical pathway.** In mouse cells caspase-11 (and in human cells caspases-4 and -5) directly binds cytosolic LPS, self-activates, and cleaves GSDMD. This does not itself process IL-1β efficiently, but GSDMD pores cause K⁺ efflux that activates NLRP3 and caspase-1 secondarily.

```mermaid
flowchart TD
    P1["Signal 1: PAMP/DAMP via TLR, NF-kB priming"] --> UP["Upregulation of NLRP3 and pro-IL-1b"]
    S2["Signal 2: K+ efflux, crystals, ATP, toxins"] --> NLRP3["NLRP3 activation"]
    UP --> NLRP3
    NLRP3 --> ASC["ASC speck assembly"]
    ASC --> C1["Pro-caspase-1 to active caspase-1"]
    C1 --> IL["Cleavage of pro-IL-1b and pro-IL-18"]
    C1 --> GSDMD["Cleavage of GSDMD"]
    LPS["Cytosolic LPS"] --> C11["Caspase-4/5/11 activation"]
    C11 --> GSDMD
    GSDMD --> NT["GSDMD-NT binds inner membrane lipids"]
    NT --> PORE["Pore formation"]
    PORE --> REL["IL-1b and IL-18 release"]
    PORE --> NINJ["NINJ1-mediated membrane rupture"]
    NINJ --> LYSIS["Lytic pyroptosis and DAMP release"]
```

#### Morphology and Hallmarks

- Cell swelling with large bubble-like protrusions, sometimes called *pyroptotic bodies*
- Early plasma membrane permeabilization, with rapid uptake of dyes such as propidium iodide
- Nuclear condensation, with DNA damage less ordered than in classical apoptosis
- ASC speck formation (a micron-scale perinuclear focus, visible by microscopy)
- Release of IL-1β, IL-18, LDH, HMGB1, and other DAMPs
- Caspase-1 activity detectable (cleaved p20 fragment) by immunoblot

#### Regulation and Resolution

- **Membrane repair.** ESCRT-III machinery can remove damaged membrane, so cells with limited pore numbers may survive and continue to secrete cytokines ("hyperactivated" state).
- **Cytokine control.** Caspase-1 activity is restrained by endogenous inhibitors in some contexts. Details vary by cell type.
- **Inflammasome inhibitors.** MCC950 (also called CRID3) targets NLRP3 (reported). Disulfiram has been reported to inhibit GSDMD pore formation, and necrosulfonamide has also been reported to block GSDMD. Specificity of these compounds is under active study.
- **Negative regulators.** Some proteins containing only a CARD or PYD domain (COPs and POPs) can interfere with assembly. The physiological importance of specific examples varies.
- **Autophagy and mitophagy** are reported to dampen inflammasome activation by removing triggers.

#### Physiology and Disease

| Context | Summary of evidence |
| --- | --- |
| Antibacterial defense | Pyroptosis removes the intracellular replicative niche and exposes bacteria to other immune cells |
| Sepsis | Excess non-canonical inflammasome activation by LPS contributes to septic shock in mouse models |
| Autoinflammatory disease | Gain-of-function *NLRP3* variants cause cryopyrin-associated periodic syndromes (CAPS); *MEFV* (pyrin) variants cause familial Mediterranean fever |
| Gout and crystal diseases | Urate crystals activate NLRP3 |
| Atherosclerosis | Cholesterol crystals activate NLRP3 in mouse models |
| Neurodegeneration | Inflammasome activation is reported in models and human tissue; causal roles are under investigation |
| Cancer | Context-dependent. Pyroptosis can be antitumor (immunogenic) or promote tumor-supportive inflammation. Chemotherapy-induced GSDME cleavage has been linked to some toxicities |
| Antiviral defense | AIM2 and other sensors respond to viral nucleic acids |

#### Quantitative Notes

**Percent LDH release** (a membrane-rupture readout) uses the standard formula:

$$\%\ \text{cytotoxicity} = \frac{A_{\text{exp}} - A_{\text{spont}}}{A_{\text{max}} - A_{\text{spont}}} \times 100$$

where $A_{\text{spont}}$ is untreated and $A_{\text{max}}$ is fully lysed cells.

**Worked example.** With $A_{\text{spont}} = 0.15$ and $A_{\text{max}} = 1.55$, a sample with $A = 0.85$ gives $(0.85 - 0.15)/(1.55 - 0.15) = 0.70/1.40 = 50\%$.

**Interpretation of IL-1β versus LDH:** Because IL-1β can exit through pores before lysis, IL-1β release and LDH release need not be proportional. Measuring only one can mislead.

### Part 2: Ferroptosis

#### Definition and Historical Development

- **2003:** A small molecule, erastin, was found to selectively kill RAS-mutant cells with a non-apoptotic mechanism.
- **2008:** RSL3 and RSL5 were identified in related screens as non-apoptotic killers.
- **2012:** The term "ferroptosis" (from Latin *ferrum*, iron) was coined for this iron-dependent death, and the role of glutathione depletion was described.
- **2014:** GPX4 was identified as the central regulator and the direct target of RSL3, and lipid peroxides as the lethal agents.
- **2019 onward:** Parallel defense systems (FSP1–CoQ10, GCH1–BH4, DHODH) were described, expanding the picture beyond GPX4 alone.

#### Core Chemistry: Lipid Peroxidation

Lipid peroxidation is a radical chain reaction in three stages:

1. **Initiation.** A radical or reactive iron species abstracts a bis-allylic hydrogen from a PUFA chain (L–H), producing a carbon-centered lipid radical (L•). Enzymatic initiation by lipoxygenases (for example ALOX15) and by cytochrome P450 oxidoreductase (POR) has been reported.
2. **Propagation.** L• reacts with molecular oxygen to form a lipid peroxyl radical (LOO•). LOO• abstracts hydrogen from a neighboring PUFA, producing a lipid hydroperoxide (LOOH) and a new L•, so the chain continues.
3. **Termination.** Chain-breaking antioxidants donate hydrogen to LOO•, or two radicals combine.

$$\text{L–H} \xrightarrow{\text{initiator}} \text{L}^{\bullet} \xrightarrow{\text{O}_2} \text{LOO}^{\bullet} \xrightarrow{\text{L–H}} \text{LOOH} + \text{L}^{\bullet}$$

**Iron's role.** Fe²⁺ reacts with lipid hydroperoxides in a Fenton-type reaction to produce alkoxyl radicals (LO•), which feed more propagation:

$$\text{Fe}^{2+} + \text{LOOH} \rightarrow \text{Fe}^{3+} + \text{LO}^{\bullet} + \text{OH}^{-}$$

**Why PUFAs matter.** The C–H bond at the bis-allylic position between two double bonds is weaker than a C–H bond in a saturated or monounsaturated chain, so PUFAs are far more susceptible. Phospholipids containing arachidonic acid (20:4) and adrenic acid (22:4) esterified at the *sn*-2 position, especially phosphatidylethanolamines (PE), are widely reported as key substrates.

**Worked example.** A phospholipid with a saturated chain (for example 16:0) has no bis-allylic hydrogens. A PE with arachidonoyl (20:4) has three bis-allylic methylene groups (each with two hydrogens, six in total). Therefore, increasing PUFA-PE content raises susceptibility, while enriching membranes with monounsaturated fatty acids (MUFAs) lowers it. This is why exogenous MUFAs (for example oleate) have been reported to protect cells in many systems.

#### Lipid Supply for Ferroptosis

| Enzyme | Role |
| --- | --- |
| ACSL4 | Activates long-chain PUFAs (arachidonate, adrenate) to acyl-CoA |
| LPCAT3 | Incorporates PUFA-CoA into membrane lysophospholipids, forming PUFA-containing phospholipids |
| ACSL3 and SCD1 | Support MUFA incorporation, generally protective |
| ALOX family, POR | Proposed sources of lipid peroxide initiation, with debated relative contributions |

ACSL4 expression is often used as a marker of ferroptosis sensitivity.

#### Cellular Defense Systems

| System | Mechanism |
| --- | --- |
| **System xc⁻ (SLC7A11/SLC3A2)** | Imports cystine in exchange for glutamate; cystine is reduced to cysteine, the limiting precursor of GSH |
| **GSH–GPX4 axis** | GPX4 (a selenoprotein) uses GSH to reduce phospholipid hydroperoxides (PL-OOH) to lipid alcohols (PL-OH), consuming GSH to GSSG |
| **FSP1–CoQ10–NAD(P)H** | FSP1 (ferroptosis suppressor protein 1, previously AIFM2) reduces ubiquinone (CoQ10) to ubiquinol, a lipophilic radical-trapping antioxidant, independent of GPX4 |
| **GCH1–BH4** | GTP cyclohydrolase 1 produces tetrahydrobiopterin (BH4), reported to act as a radical-trapping antioxidant and support CoQ10 levels |
| **DHODH** | Reported to reduce CoQ10 in mitochondria (the contribution varies by cell type) |
| **Vitamin E (α-tocopherol)** | A lipophilic radical-trapping antioxidant that breaks propagation chains |
| **NRF2 pathway** | A transcription factor program that upregulates many antioxidant and iron-handling genes (including *SLC7A11*) |
| **ESCRT-III membrane repair** | Reported to limit damage in some contexts |

A **selenocysteine** residue in GPX4's active site makes the enzyme efficient. Selenocysteine incorporation depends on selenium availability and on the mevalonate pathway (via isopentenylation of the selenocysteine tRNA), linking cholesterol-pathway metabolism to ferroptosis sensitivity.

#### Iron Handling

- **Uptake:** Transferrin (TF) binds Fe³⁺ and enters cells via transferrin receptor 1 (TFRC) endocytosis. Endosomal STEAP3 reduces Fe³⁺ to Fe²⁺, which is exported to the cytosol through DMT1.
- **Labile iron pool:** A small cytosolic pool of redox-active Fe²⁺. This is the catalytically dangerous pool.
- **Storage:** Ferritin (FTH1 and FTL) stores iron in a less reactive form.
- **Ferritinophagy:** The cargo receptor NCOA4 delivers ferritin to autophagosomes and lysosomes, releasing iron. This promotes ferroptosis sensitivity.
- **Export:** Ferroportin (SLC40A1) exports iron.
- **Regulation:** Iron regulatory proteins (IRP1/2) and hepcidin (a systemic hormone that degrades ferroportin) control iron status.

#### Step-by-Step Execution

1. A trigger lowers antioxidant defense (cystine deprivation, GSH depletion, GPX4 inhibition) or increases oxidative pressure.
2. Labile iron and enzymatic or non-enzymatic initiators start PUFA-phospholipid peroxidation.
3. Radical chain propagation spreads peroxides through the membrane when repair (GPX4, FSP1–CoQ10) is insufficient.
4. Peroxidized lipids and their breakdown products (for example 4-hydroxynonenal, malondialdehyde) damage proteins and alter membrane structure, thickness, and permeability.
5. Membrane damage leads to loss of integrity (the precise final rupture step is still being defined) and release of DAMPs. A role for NINJ1 in some ferroptosis settings has been reported, though conclusions vary by study.

Ferroptosis can propagate between neighboring cells in waves in culture, [Inference] likely through spread of peroxidation-related signals or ion and lipid changes, though the exact mechanism remains under investigation.

```mermaid
flowchart TD
    CYS["Cystine uptake via system xc-"] --> GSH["Cysteine and GSH synthesis"]
    GSH --> GPX4["GPX4 reduces PL-OOH to PL-OH"]
    FSP1["FSP1 regenerates ubiquinol (CoQ10H2)"] --> TRAP["Radical trapping"]
    GPX4 --> SAFE["Membrane protected"]
    TRAP --> SAFE
    ACSL4["ACSL4 and LPCAT3 build PUFA-phospholipids"] --> SUB["Peroxidation-prone substrate"]
    FE["Labile Fe2+ (TFRC uptake, ferritinophagy)"] --> INIT["Lipid peroxidation initiation and propagation"]
    SUB --> INIT
    INIT --> ACC["PL-OOH accumulation"]
    SAFE -.->|"defense fails: erastin, RSL3, GSH depletion"| ACC
    ACC --> DMG["Membrane damage and rupture"]
    DMG --> OUT["Ferroptotic death and DAMP release"]
```

#### Morphology and Hallmarks

- Cells appear rounded and detach in culture; the nucleus is typically of normal size without chromatin condensation
- Mitochondria are smaller than normal, with increased membrane density and reduced or vanished cristae (an electron microscopy finding commonly reported)
- Ruptured outer mitochondrial membrane in some cases
- Loss of plasma membrane integrity in late stages
- Accumulation of lipid peroxidation markers (BODIPY-C11 oxidation, 4-HNE adducts, MDA)
- Not accompanied by caspase-3 cleavage

#### Inducers and Inhibitors

| Compound | Class | Mechanism | Comment |
| --- | --- | --- | --- |
| Erastin, imidazole ketone erastin (IKE) | Inducer (class I) | Inhibits system xc⁻ | Depletes GSH; IKE has better in vivo properties |
| Sulfasalazine | Inducer | Inhibits system xc⁻ | Approved drug used for another indication; effects are modest |
| Sorafenib | Inducer | Reported to inhibit system xc⁻ | Its ferroptosis mechanism varies by cell type |
| RSL3, ML162 | Inducer (class II) | Inhibit GPX4 (RSL3 is a covalent inhibitor; some reports question direct binding of ML162) | Mechanism details debated for some compounds |
| FIN56 | Inducer (class III) | Promotes GPX4 degradation and depletes CoQ10 |  |
| FINO2 | Inducer (class IV) | Oxidizes iron and inactivates GPX4 indirectly |  |
| iFSP1 | Inducer (sensitizer) | Inhibits FSP1 |  |
| Ferrostatin-1 (Fer-1), liproxstatin-1 | Inhibitors | Lipophilic radical-trapping antioxidants | Standard rescue agents |
| Deferoxamine, ciclopirox | Inhibitors | Iron chelators | Reduce labile iron |
| Vitamin E, CoQ10 analogs (idebenone) | Inhibitors | Radical trapping |  |
| Deuterated PUFAs (D-PUFAs) | Inhibitors | Deuterium at bis-allylic positions slows hydrogen abstraction (kinetic isotope effect) | Used to prove lipid peroxidation dependence |
| Zileuton (reported) | Inhibitor | 5-LOX inhibitor with radical-trapping properties | Mechanism likely multiple |

#### Physiology and Disease

| Context | Summary of evidence |
| --- | --- |
| Embryonic development and tissue homeostasis | *Gpx4* knockout is embryonic lethal in mice; conditional deletion in various tissues causes cell loss |
| Ischemia-reperfusion injury | Ferroptosis inhibitors protect in animal models of kidney, liver, brain, and heart injury |
| Acute kidney injury | Proximal tubule cells are highly sensitive in models; ferroptosis can spread across tubule segments |
| Neurodegeneration | Iron accumulation and lipid peroxidation are reported in Parkinson's, Alzheimer's, and Huntington's disease models and tissue; causal roles in humans are still being assessed |
| Cancer | Therapy-resistant and mesenchymal-state cells often depend on GPX4, creating a vulnerability. Tumor suppressors such as p53 and BAP1 can repress *SLC7A11*, and some cancers upregulate NRF2 or FSP1 to resist |
| Immunity | T-cell ferroptosis can limit antitumor immunity; some immunotherapies are reported to promote tumor cell ferroptosis through interferon-γ-driven *SLC7A11* repression |
| Infection | Pathogens can modulate host iron and lipids (for example *Pseudomonas aeruginosa* lipoxygenase has been reported to promote host ferroptosis) |
| Hemochromatosis and iron overload | Excess iron is a risk factor for oxidative damage; the direct role of ferroptosis in these diseases is under study |

#### Quantitative Notes

**C11-BODIPY ratio.** In the common lipid peroxidation probe, oxidation shifts fluorescence emission from red (reduced) to green (oxidized). A simple index is:

$$\text{Oxidation ratio} = \frac{I_{\text{green}}}{I_{\text{green}} + I_{\text{red}}}$$

**Worked example.** If a control sample has $I_{\text{green}} = 200$ and $I_{\text{red}} = 800$, ratio $= 200/1000 = 0.20$. After RSL3 treatment with $I_{\text{green}} = 700$ and $I_{\text{red}} = 300$, ratio $= 700/1000 = 0.70$. The shift from 0.20 to 0.70 is consistent with lipid peroxidation, and rescue by ferrostatin-1 (ratio returning toward 0.25, for example) would support ferroptosis.

**Kinetic isotope effect.** Replacing hydrogen with deuterium at the bis-allylic site slows C–H(D) cleavage by a factor reported to be much greater than 1 for this reaction type, which is the basis for D-PUFA protection. [Unverified] I cannot confirm a specific isotope effect value here, as it depends on conditions.

### Part 3: Comparison

#### Side-by-Side Features

| Feature | Pyroptosis | Ferroptosis |
| --- | --- | --- |
| Executing event | Gasdermin pore formation | Iron-dependent PUFA-phospholipid peroxidation |
| Key initiator | Inflammasome or LPS-sensing caspases | Loss of GPX4/GSH or other antioxidant defense |
| Caspase dependence | Yes (inflammatory caspases; GSDME needs caspase-3) | No |
| Iron dependence | No | Yes |
| Key rescue agents | Caspase-1 inhibitors, GSDMD or NLRP3 inhibitors, genetic knockout | Fer-1, liproxstatin-1, iron chelators, D-PUFAs |
| Cytokine release | Prominent (IL-1β, IL-18) | Not a defining feature |
| Mitochondrial morphology | Not a defining feature | Shrunken with reduced cristae |
| Nuclear morphology | Condensation without classical laddering | Normal-sized nucleus |
| Typical role | Host defense, inflammation | Tissue injury, tumor suppression, therapy response |
| Immunogenic | Yes | Reported to be immunogenic in some settings (DAMP release); effects are context-dependent |

#### Comparison with Other Death Modes

| Death mode | Executor | Typical inhibitors | Outcome |
| --- | --- | --- | --- |
| Apoptosis | Caspase-3/7 | zVAD-fmk | Non-lytic fragmentation (initially) |
| Necroptosis | RIPK3 and MLKL | Necrostatin-1s, GSK'872, necrosulfonamide (human) | Lytic |
| Pyroptosis | Gasdermin pores | Caspase-1 inhibitors, MCC950 (NLRP3) | Lytic |
| Ferroptosis | Lipid peroxides | Ferrostatin-1, iron chelators | Lytic |

#### Decision Workflow for Classifying a Lytic Death

This is a heuristic starting point, not a definitive classifier.

```mermaid
flowchart TD
    A["Cells show membrane permeability and lytic death"] --> B{"Rescued by ferrostatin-1, liproxstatin-1, or iron chelator?"}
    B -->|"Yes"| C["Consistent with ferroptosis: confirm lipid peroxidation, GPX4 or xc- involvement"]
    B -->|"No"| D{"Rescued by caspase-1 inhibitor, or GSDMD or inflammasome knockout?"}
    D -->|"Yes"| E["Consistent with pyroptosis: confirm GSDMD-NT and IL-1b release"]
    D -->|"No"| F{"Rescued by RIPK1/RIPK3 inhibitor or MLKL knockout?"}
    F -->|"Yes"| G["Consistent with necroptosis"]
    F -->|"No"| H["Consider apoptosis with secondary necrosis, parthanatos, MPT-driven necrosis, or accidental necrosis"]
```

### Experimental Toolkit

#### Pyroptosis Assays

1. **Prime and trigger** bone marrow-derived macrophages or THP-1 cells: LPS (priming), then nigericin or ATP (NLRP3 activation).
2. **Membrane permeability:** SYTOX Green or propidium iodide uptake by live-cell imaging, plus LDH release.
3. **Cytokine release:** IL-1β ELISA on supernatant.
4. **Western blot:** cleaved caspase-1 (p20), cleaved GSDMD-NT (around 30 kDa for human and mouse GSDMD N-terminal fragment), cleaved IL-1β (p17).
5. **ASC speck imaging** by immunofluorescence.
6. **Controls and rescue:** *Casp1*, *Gsdmd*, or *Nlrp3* knockout cells; MCC950; caspase-1 inhibitor VX-765 (reported); K⁺-containing medium (high extracellular K⁺ blocks NLRP3 activation).

**Example: Analysis Script**

```python
# Percent LDH release and IL-1b summary for a pyroptosis experiment
spont = 0.15   # A490 untreated
maxlys = 1.55  # A490 detergent-lysed

samples = {
    "Untreated":              {"a490": 0.15, "il1b_pg_ml": 5},
    "LPS alone":              {"a490": 0.20, "il1b_pg_ml": 40},
    "LPS + nigericin":        {"a490": 0.95, "il1b_pg_ml": 1800},
    "LPS + nigericin + MCC950": {"a490": 0.30, "il1b_pg_ml": 120},
    "Gsdmd KO + LPS + nigericin": {"a490": 0.35, "il1b_pg_ml": 250},
}

def pct(a):
    return (a - spont) / (maxlys - spont) * 100

for name, d in samples.items():
    print(f"{name:<30} LDH = {pct(d['a490']):5.1f}%   IL-1b = {d['il1b_pg_ml']:>5} pg/mL")
```

**Output** (expected, calculated by hand from the formula, not executed; the IL-1β values are illustrative placeholders, not measured data):

```plaintext
Untreated                      LDH =   0.0%   IL-1b =     5 pg/mL
LPS alone                      LDH =   3.6%   IL-1b =    40 pg/mL
LPS + nigericin                LDH =  57.1%   IL-1b =  1800 pg/mL
LPS + nigericin + MCC950       LDH =  10.7%   IL-1b =   120 pg/mL
Gsdmd KO + LPS + nigericin     LDH =  14.3%   IL-1b =   250 pg/mL
```

**Interpretation:** Strong LDH and IL-1β release occur only with priming plus the second signal, and both NLRP3 inhibition and GSDMD loss reduce them, consistent with NLRP3–GSDMD pyroptosis. Residual IL-1β in the *Gsdmd* knockout is plausible because other release routes exist.

#### Ferroptosis Assays

1. **Induce** with RSL3 (GPX4 inhibition), erastin or IKE (system xc⁻ inhibition), or by GPX4 genetic deletion. Titrate in your cell line; sensitivity varies widely.
2. **Viability:** CellTiter-Glo or similar, plus SYTOX uptake for kinetics. The IncuCyte-style time-lapse with SYTOX gives death kinetics.
3. **Lipid peroxidation:** C11-BODIPY(581/591) by flow cytometry or microscopy, or immunoblot for 4-HNE adducts, or lipidomics for oxidized phospholipids (the most specific readout).
4. **Rescue panel:** Fer-1 or liproxstatin-1, deferoxamine, and a negative-control panel including a caspase inhibitor (zVAD-fmk) and a necroptosis inhibitor (Nec-1s) that should not rescue.
5. **Pathway markers:** GPX4, SLC7A11, ACSL4, FTH1, TFRC protein levels; GSH measurement; labile iron probes (for example FerroOrange).
6. **Genetic tests:** ACSL4 loss usually confers resistance; GPX4 or FSP1 loss sensitizes.

**Example: Analysis Script**

```python
# Dose-response summary and C11-BODIPY oxidation ratio
bodipy = {
    "Vehicle":              {"red": 800, "green": 200},
    "RSL3":                 {"red": 300, "green": 700},
    "RSL3 + Fer-1":         {"red": 760, "green": 240},
    "RSL3 + zVAD-fmk":      {"red": 320, "green": 680},
    "RSL3 + deferoxamine":  {"red": 700, "green": 300},
}

for name, d in bodipy.items():
    ratio = d["green"] / (d["green"] + d["red"])
    print(f"{name:<24} oxidation ratio = {ratio:.2f}")
```

**Output** (expected, calculated by hand, not executed; the intensities are illustrative placeholders, not measured data):

```plaintext
Vehicle                  oxidation ratio = 0.20
RSL3                     oxidation ratio = 0.70
RSL3 + Fer-1             oxidation ratio = 0.24
RSL3 + zVAD-fmk          oxidation ratio = 0.68
RSL3 + deferoxamine      oxidation ratio = 0.30
```

**Interpretation:** Ferrostatin-1 and iron chelation suppress peroxidation, whereas a caspase inhibitor does not. That pattern fits ferroptosis and argues against apoptosis.

#### Common Pitfalls

- **Pyroptosis:** LDH or dye uptake alone does not establish pyroptosis; show caspase-1 or GSDMD dependence, and verify priming. Different cell types need different triggers.
- **Pyroptosis:** In human cells, some commonly used caspase-1 inhibitors cross-react with other caspases. Prefer genetic confirmation.
- **Pyroptosis:** GSDME in cancer cells can convert chemotherapy-induced apoptosis into lytic death, which resembles secondary necrosis.
- **Ferroptosis:** A single reporter such as C11-BODIPY can also change with other oxidative stress; combine with rescue by radical-trapping agents and, ideally, lipidomics.
- **Ferroptosis:** Ferrostatin-1 can have off-target effects, and radical-trapping antioxidants can also protect from other oxidative deaths. Pair with iron chelation and genetic evidence.
- **Ferroptosis:** Cell density, medium cystine and serum iron content strongly affect sensitivity, so protocols should control these.
- **Both:** Several death modes can occur at once in the same culture (for example in PANoptosis), so single-marker conclusions are weak.

### Crosstalk and Integration

- **PANoptosis.** Pyroptosis, apoptosis, and necroptosis machinery can assemble together in complexes (for example the ZBP1 PANoptosome). The biological and conceptual boundaries of this idea are debated.
- **GSDME and apoptosis.** Caspase-3 cleaves GSDME, so in GSDME-expressing cells apoptosis can become lytic.
- **Inflammasome and ferroptosis.** [Inference] Oxidized lipids and iron overload can act as danger signals that feed inflammasome activation, and inflammatory cytokines can in turn affect iron handling (for example through hepcidin). The extent of this loop in specific diseases is not firmly established.
- **Shared membrane rupture.** NINJ1 has been implicated in plasma membrane rupture across several lytic death modes, though its role in each is still being resolved.
- **Immunogenicity.** Both release DAMPs, and both are being studied for combination with immunotherapy. Their inflammatory effects can help or harm depending on tissue and timing.

### Therapeutic Perspectives

- **Pyroptosis inhibition:** NLRP3 inhibitors (MCC950 and clinical-stage analogs), IL-1 blockade (anakinra, canakinumab, rilonacept) in CAPS and other autoinflammatory conditions, and experimental GSDMD inhibitors. Check clinical registries for the current status of agents.
- **Pyroptosis induction in cancer:** Strategies to trigger GSDME- or GSDMD-mediated death are being explored, but toxicity from systemic inflammation is a concern.
- **Ferroptosis induction in cancer:** Targeting GPX4, system xc⁻, or FSP1 in therapy-resistant or persister cells is an active research area. Drug-like GPX4 inhibitors face pharmacological challenges, and no ferroptosis-inducing agent has an established standard-of-care role in my knowledge. I cannot verify the latest trial results.
- **Ferroptosis inhibition:** Radical-trapping antioxidants, iron chelators, and D-PUFAs are explored for neurodegeneration and ischemic injury, but clinical efficacy remains to be established.

### Open Questions

- The structural and biophysical details of the final plasma membrane rupture step in each death mode
- The relative contributions of enzymatic versus non-enzymatic lipid peroxidation in different tissues
- Which lipid species and organelles are the earliest sites of damage in ferroptosis
- How cells decide between inflammatory pyroptosis, hyperactivation with survival, and apoptosis
- Reliable, specific biomarkers for ferroptosis and pyroptosis in human tissue
- How to manipulate each pathway selectively without disrupting normal immune or redox function

### Checkpoints

Before moving on, you should be able to answer these without looking back. If not, revisit the named prerequisite.

1. What are the two domains of gasdermin D, and what does cleavage do? *(prerequisite: caspases, proteolytic activation)*
2. Why does NLRP3 activation usually need two signals?
3. Why is a PUFA-containing phospholipid more susceptible to peroxidation than one with saturated chains? *(prerequisite: PUFAs and bis-allylic hydrogens)*
4. State the reaction that GPX4 catalyzes and the cofactor it consumes. *(prerequisite: redox and glutathione)*
5. A culture dies after RSL3 treatment. Ferrostatin-1 rescues but zVAD-fmk does not. What does this suggest?
6. Why can IL-1β release and LDH release be dissociated in pyroptosis?
7. Name two GPX4-independent ferroptosis defense systems.
8. How does a *Gsdmd* knockout differ from an *Nlrp3* knockout in what it would block?

**Answer key:**

1. GSDMD-NT (pore-forming) and GSDMD-CT (autoinhibitory); cleavage releases the N-terminus to bind membrane lipids and oligomerize into pores.
2. Signal 1 (priming) upregulates NLRP3 and pro-IL-1β; signal 2 triggers assembly and activation.
3. PUFAs have bis-allylic C–H bonds that are weak and easily abstracted, starting radical chain reactions.
4. GPX4 reduces phospholipid hydroperoxides (PL-OOH) to alcohols (PL-OH), consuming GSH (oxidized to GSSG).
5. A ferroptosis-like, caspase-independent, radical-dependent death; confirm with iron chelators and lipid peroxidation measurements.
6. IL-1β can pass through gasdermin pores before the cell lyses, and lysis requires additional rupture events.
7. FSP1–CoQ10 and GCH1–BH4 (also DHODH in mitochondria, vitamin E).
8. *Gsdmd* loss blocks pore formation regardless of which inflammasome or caspase activates it; *Nlrp3* loss blocks only NLRP3-dependent activation, leaving other sensors (NLRC4, AIM2, non-canonical caspases) intact.

### Summary

**Key Points**

- Pyroptosis is gasdermin-pore-mediated lytic death, typically triggered by inflammasomes or by cytosolic LPS sensing through caspase-4/5/11, and it releases IL-1β and IL-18.
- GSDMD is cleaved by inflammatory caspases; its N-terminal fragment forms pores in the plasma membrane, and NINJ1 has been reported to be needed for final rupture.
- Ferroptosis is iron-dependent death caused by peroxidation of PUFA-containing phospholipids when defenses fail.
- The core defense is the system xc⁻–GSH–GPX4 axis, supported by FSP1–CoQ10 and GCH1–BH4; ACSL4 and LPCAT3 supply peroxidation-prone lipids.
- Pyroptosis is caspase-dependent and iron-independent; ferroptosis is caspase-independent and iron-dependent. Rescue profiles help distinguish them.
- Proving either requires pathway-specific genetic or pharmacological evidence, not morphology or membrane leakage alone.
- Behavior varies by species, cell type, culture conditions, and stimulus, so conclusions should be validated in the system of interest.

**Conclusion**

Pyroptosis and ferroptosis are two regulated, lytic death programs with different engines. Pyroptosis is an immune-signaling cascade that ends in a protein pore, whereas ferroptosis is a metabolic and redox failure that ends in oxidized membranes. Both matter for infection, inflammation, ischemic injury, neurodegeneration, and cancer. Correct classification depends on testing mechanism, using rescue agents, markers, and genetics together.

**Related Topics**

- Inflammasome structure and assembly (NLRP3, NLRC4, AIM2, NLRP1, CARD8)
- Gasdermin pore structure and membrane repair
- NINJ1 and plasma membrane rupture
- Inflammatory cytokines: IL-1 family biology
- Lipid peroxidation chemistry and radical-trapping antioxidants
- Iron metabolism, ferritinophagy, and hepcidin
- Selenoproteins and the mevalonate pathway
- NRF2 and the antioxidant response
- PANoptosis and cell death crosstalk
- Immunogenic cell death and cancer immunotherapy
- Cuproptosis and other emerging regulated cell death modes
- Autoinflammatory diseases (CAPS, familial Mediterranean fever)