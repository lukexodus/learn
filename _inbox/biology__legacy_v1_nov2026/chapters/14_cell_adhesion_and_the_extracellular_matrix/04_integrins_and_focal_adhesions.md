## Integrins and Focal Adhesions


### Scope and Overview

**Integrins** are heterodimeric (α/β) transmembrane receptors that bind extracellular matrix (ECM) ligands (and, in some cases, counter-receptors on other cells) and link them to the intracellular cytoskeleton. They are the principal metazoan receptors for cell–matrix adhesion and function as **bidirectional signaling devices**: intracellular signals regulate their ligand-binding affinity ("inside-out" signaling), and ligand binding and mechanical load trigger intracellular responses ("outside-in" signaling).

**Focal adhesions (FAs)** are micron-scale, integrin-based, multiprotein assemblies that connect the ECM to the actin cytoskeleton (typically through stress fibers). They transmit force, organize signaling, and regulate adhesion turnover, migration, proliferation, survival, and differentiation. They belong to a broader family of **integrin adhesion complexes (IACs)** that includes nascent adhesions, focal complexes, fibrillar adhesions, podosomes, invadopodia, hemidesmosomes, and reticular adhesions.

**Key Points**

- Humans express **18 α and 8 β subunits** that combine into **24 known integrin heterodimers**, with distinct but overlapping ligand specificities.
- Integrins exist in conformational states with low, intermediate, and high ligand affinity; activation is controlled by **talin** and **kindlin** binding to the β-subunit cytoplasmic tail.
- Focal adhesions are force-dependent: tension recruits and reinforces components (talin, vinculin, and others), and adhesion maturation depends on myosin II contractility and the stiffness of the substrate.
- The **adhesome** (the set of proteins associated with integrin adhesions) comprises on the order of 2,000 proteins in proteomic datasets, with a smaller "consensus" core of a few dozen to ~60 frequently detected proteins.
- Integrin dysfunction underlies bleeding disorders (Glanzmann thrombasthenia), immunodeficiency (leukocyte adhesion deficiency), skin blistering, muscular dystrophies, and cancer progression; integrin antagonists are used clinically.
- Quantitative values (sizes, forces, lifetimes, copy numbers) vary with cell type, substrate, and measurement method; the numbers below are representative orders of magnitude.

### Integrin Family

#### Subunit Pairing and Ligand Classes

The 24 human integrin heterodimers can be grouped by ligand preference and evolutionary lineage.

| Subfamily | Heterodimers | Principal ligands | Notes |
| --- | --- | --- | --- |
| **RGD-binding** | α5β1, α8β1, αvβ1, αvβ3, αvβ5, αvβ6, αvβ8, αIIbβ3 | Fibronectin, vitronectin, fibrinogen, latent TGF-β, osteopontin | Recognize the Arg-Gly-Asp tripeptide |
| **Collagen-binding (αI domain)** | α1β1, α2β1, α10β1, α11β1 | Collagens (GFOGER and related motifs) | Contain an inserted αI (A) domain |
| **Laminin-binding** | α3β1, α6β1, α7β1, α6β4 | Laminins | α6β4 anchors hemidesmosomes |
| **Leukocyte (β2, αI domain)** | αLβ2 (LFA-1), αMβ2 (Mac-1), αXβ2 (p150,95), αDβ2 | ICAMs, iC3b, fibrinogen | Leukocyte adhesion and trafficking |
| **LDV-binding / α4 family** | α4β1, α4β7, α9β1 | VCAM-1, MAdCAM-1, fibronectin CS-1/EDA, tenascin-C | Leukocyte homing and other roles |

Some integrins have additional ligands beyond these classes, and many ligands bind multiple integrins, so the assignment is simplified.

#### Domain Architecture

Both subunits are type I transmembrane proteins with large extracellular domains, single transmembrane helices, and generally short cytoplasmic tails (β4 is a notable exception with a long cytoplasmic domain).

| Subunit | Major extracellular domains | Cytoplasmic features |
| --- | --- | --- |
| **α subunit** | β-propeller (head), thigh, calf-1, calf-2 (leg); some have an **αI (A) domain** inserted in the β-propeller | Short tail with a conserved membrane-proximal **GFFKR** motif; binds regulators such as SHARPIN, filamin, and others |
| **β subunit** | βI (A) domain (contains MIDAS), hybrid domain, PSI domain, four EGF repeats, β-tail domain | **NPxY/NxxY** motifs (membrane-proximal and membrane-distal) that bind talin and kindlin; also bind filamin, tensin, and others |

**Ligand-binding pocket.** Ligands bind at the interface of the β-propeller and βI domain (in integrins without αI domains), or at the αI domain (in αI-containing integrins). The **metal ion-dependent adhesion site (MIDAS)** coordinates a divalent cation (typically Mg²⁺ in the physiological state), with flanking **ADMIDAS** and **SyMBS/LIMBS** sites that regulate affinity (Ca²⁺ at high concentrations is generally inhibitory for many integrins, whereas Mn²⁺ strongly activates them).

**RGD recognition.** The Arg side chain engages the β-propeller (Asp residues in the α subunit), and the Asp carboxylate coordinates the MIDAS metal ion. Surrounding residues and synergy sites (for example, **PHSRN** in fibronectin FNIII₉) tune specificity.

### Conformational States and Activation

#### Three Principal Conformations

| State | Headpiece | Leg/ectodomain | Affinity |
| --- | --- | --- | --- |
| **Bent-closed (BC)** | Closed | Bent at the genu | Low |
| **Extended-closed (EC)** | Closed | Extended | Intermediate (debated) |
| **Extended-open (EO)** | Open (swung-out hybrid domain) | Extended | High |

Activation involves **extension** of the ectodomain and **hybrid-domain swing-out**, which reshapes the βI domain and ligand-binding site. The relative importance of the intermediate states and the precise pathway from bent to extended are still being refined, and whether extension precedes or follows opening can differ between integrins and experimental conditions.

A simplified equilibrium description treats activation as a shift in the equilibrium between low- and high-affinity states:

$$K_{\text{act}} = \frac{[\text{high-affinity}]}{[\text{low-affinity}]}$$

and the apparent affinity for ligand then depends on this equilibrium and on the intrinsic affinity of each state:

$$K_{d,\text{app}}^{-1} = \frac{K_{d,L}^{-1} + K_{\text{act}}\,K_{d,H}^{-1}}{1 + K_{\text{act}}}$$

where $K_{d,L}$ and $K_{d,H}$ are the dissociation constants of the low- and high-affinity conformations. Shifting $K_{\text{act}}$ upward increases apparent affinity even without any change in the intrinsic properties of each state.

#### Inside-Out Activation

```mermaid
flowchart TD
    A["Agonist signal: chemokine, antigen receptor, growth factor, platelet agonist"] --> B["GPCR or receptor tyrosine kinase signaling"]
    B --> C["Rap1 GTPase activation (via GEFs such as CalDAG-GEFI, RAPL)"]
    C --> D["Rap1 effector RIAM recruits talin to plasma membrane"]
    D --> E["PIP2 synthesis by PIP5K1C; talin autoinhibition relieved"]
    E --> F["Talin head (F3) binds beta-integrin NPxY; kindlin binds distal NPxY"]
    F --> G["Disruption of alpha-beta transmembrane/cytoplasmic salt bridge"]
    G --> H["Separation of integrin tails and ectodomain extension"]
    H --> I["High-affinity extended-open integrin: ligand binding and clustering"]
```

Key elements:

- **Talin** (about 270 kDa) has an N-terminal **FERM head** (F0–F3) and a long **rod** composed of 13 helical bundles (R1–R13). In the cytosol, talin is autoinhibited by head–rod interactions. Activation involves **PIP2**, **Rap1–RIAM**, and mechanical or other cues. The talin F3 subdomain binds the membrane-proximal NPxY of the β tail, and this interaction, together with membrane-proximal interactions, disrupts the α–β **inner-membrane clasp** and unclasps the transmembrane helices.
- **Kindlins** (kindlin-1, -2, -3) are FERM-domain proteins that bind the membrane-distal NxxY motif of the β tail and cooperate with talin for full activation. Kindlin-3 is required for activation of leukocyte and platelet integrins.
- **Negative regulators:** filamin, SHARPIN, ICAP-1, DOK1, and others can compete with talin or stabilize the inactive state.
- **Rap1** and **PKC** pathways are common upstream activators.

#### Outside-In Signaling

Ligand binding and clustering trigger recruitment and activation of **FAK**, **Src-family kinases**, **ILK–PINCH–parvin (IPP) complexes**, **paxillin**, **p130Cas**, and small GTPases. Integrin engagement cooperates with growth factor receptors (EGFR, PDGFR, VEGFR) to promote **ERK/MAPK** and **PI3K–Akt** signaling. Loss of integrin engagement in normal epithelial and endothelial cells triggers **anoikis**.

#### Catch Bonds and Force Dependence

The α5β1–fibronectin interaction behaves as a **catch bond** over a range of forces: lifetime increases with tension before decreasing at higher loads. Slip and catch behavior can be described with the Bell and two-pathway models:

$$k_{\text{off}}(F) = k_0\exp\!\left(\frac{F x_b}{k_B T}\right) \quad \text{(slip bond)}$$



$$k_{\text{off}}(F) = k_c\exp\!\left(-\frac{F x_c}{k_B T}\right) + k_s\exp\!\left(\frac{F x_s}{k_B T}\right) \quad \text{(catch-slip bond)}$$

where $F$ is force, $k_B T$ is thermal energy, and $x_b$, $x_c$, $x_s$ are characteristic distances along the reaction coordinate. Force stabilizes the extended-open state and can promote tighter ligand binding.

### Focal Adhesion Architecture

#### Layered Nanostructure

Super-resolution (iPALM) studies reveal a stratified architecture in the axial (z) direction, roughly 100–200 nm thick from the plasma membrane to the actin layer:

| Layer | Approximate position from membrane | Representative proteins |
| --- | --- | --- |
| **Integrin signaling layer** | ~0–20 nm | Integrin cytoplasmic tails, FAK, paxillin |
| **Force-transduction layer** | ~20–60 nm | Talin (rod spans layers), vinculin, ILK |
| **Actin-regulatory layer** | ~60–100+ nm | Zyxin, VASP, α-actinin, actin filaments |

Talin is oriented with its head near the membrane and its C-terminal rod/actin-binding domain closer to the actin layer, so that it can span the integrin–actin linkage. The exact z-coordinates differ between studies and cell types.

#### Core Components

| Protein | Class | Key roles |
| --- | --- | --- |
| **Talin-1/-2** | Adaptor and mechanosensor | Activates integrins; binds actin, vinculin, PIP2, kindlin; unfolds under force to expose vinculin-binding sites |
| **Kindlins (FERMT1–3)** | FERM adaptor | Integrin activation and clustering; mutations cause Kindler syndrome (kindlin-1) and LAD-III (kindlin-3) |
| **Vinculin** | Adaptor | Binds unfolded talin and α-catenin; reinforces adhesion; catch-bond with actin |
| **Paxillin** | Scaffold | LD motifs bind FAK, vinculin, ILK; phosphorylated tyrosines recruit CrkII, Csk |
| **FAK (PTK2)** | Non-receptor tyrosine kinase | Autophosphorylation at Y397 creates a Src SH2-binding site; regulates turnover and survival |
| **Src-family kinases** | Tyrosine kinases | Phosphorylate FAK, paxillin, p130Cas |
| **p130Cas (BCAR1)** | Scaffold, mechanosensor | Stretch exposes phosphorylation sites; activates Rac via Crk–DOCK180 |
| **ILK–PINCH–parvin** | Scaffold complex | Links integrins to actin; ILK is considered a pseudokinase |
| **α-Actinin** | Actin crosslinker | Bundles actin; binds integrin β tails, zyxin, and vinculin |
| **Filamin** | Actin crosslinker | Competes with talin at β tails; mechanosensing |
| **Tensin** | Adaptor | Characteristic of fibrillar adhesions; binds β tails and actin |
| **Zyxin, VASP** | Actin regulators | Mechanosensitive recruitment; promote stress fiber repair |
| **Arp2/3, formins (mDia)** | Actin nucleators | Nascent adhesion formation and stress fiber elongation |
| **Myosin II** | Motor | Generates tension that matures adhesions |
| **LIM-domain proteins** | Mechanosensors | Recognize strained actin filaments and adhesions |

#### Types of Integrin Adhesions

| Type | Approximate size | Location and features |
| --- | --- | --- |
| **Nascent adhesions** | <0.25 µm | Form in the lamellipodium; short-lived (about a minute); driven by actin polymerization; low myosin dependence |
| **Focal complexes** | ~0.5–1 µm | Rac/Cdc42-dependent; at the lamellipodium–lamellum boundary |
| **Focal adhesions** | ~1–5 µm (can be longer) | RhoA/ROCK and myosin II dependent; anchor ventral stress fibers; lifetimes of tens of minutes |
| **Fibrillar adhesions** | Elongated, several µm | Enriched in α5β1, tensin; translocate centripetally; assemble fibronectin fibrils |
| **Podosomes / invadopodia** | ~0.5–1 µm | Actin-core structures with a surrounding adhesion ring; ECM degradation via MMPs (more prominent in macrophages, osteoclasts, some cancer cells) |
| **Hemidesmosomes** | Variable | α6β4 integrin and collagen XVII; link to keratin intermediate filaments |
| **Reticular adhesions** | Small, flat, clathrin-containing | αvβ5 integrin plaques lacking talin and actin; persist during mitosis |

### Assembly, Maturation, and Disassembly

```mermaid
flowchart TD
    A["Integrin activation by talin and kindlin; ligand binding to ECM"] --> B["Nascent adhesion in lamellipodium: clustering, FAK, paxillin, Arp2/3-driven actin"]
    B --> C["Focal complex: Rac/Cdc42 activity, early vinculin recruitment"]
    C --> D["Maturation: myosin II tension unfolds talin rod, vinculin binds, actin crosslinking by alpha-actinin"]
    D --> E["Focal adhesion on ventral stress fiber; RhoA/ROCK active; growth and reinforcement"]
    E --> F["Fibrillar adhesion: alpha5beta1 translocates, tensin-rich, fibronectin fibrillogenesis"]
    E --> G["Disassembly: FAK-Src signaling, calpain cleavage of talin, microtubule-targeted delivery of dynamin and MMP14, endocytosis"]
    F --> G
```

#### Assembly Steps

1. **Activation and clustering.** Talin and kindlin activate integrins; multivalent ligands and the glycocalyx (and in some models, a ligand-size-dependent clustering mechanism) promote nanoscale clustering.
2. **Nascent adhesion.** Arp2/3-nucleated branched actin in the lamellipodium supports initial adhesion assembly. FAK and paxillin are recruited early.
3. **Force-dependent maturation.** Retrograde actin flow and myosin II contractility pull on talin, exposing **cryptic vinculin-binding sites (VBSs)** in the talin rod. Vinculin binding reinforces the linkage to actin. α-Actinin crosslinks and formin-driven elongation build stress fibers. Adhesion area grows roughly in proportion to local force (for classical focal adhesions, a stress of about 5 nN/µm² has been reported in some studies, a value that is debated and cell dependent).
4. **Steady state.** Mature FAs undergo continuous exchange of components, with residence times that vary by protein from seconds (for example, some scaffold proteins) to minutes (for example, integrin and talin dwell times).

#### Disassembly

- **Calpain-2** cleaves talin, FAK, paxillin, and other components.
- **FAK–Src–paxillin** phosphorylation cycles promote turnover.
- **Microtubule targeting** delivers dynamin, MMP-14, and other factors to adhesions; adhesion disassembly is accelerated at microtubule contact sites.
- **Clathrin- and caveolin-mediated endocytosis** internalizes integrins; Rab11, Rab4, Rab25, and the sorting nexin SNX17 regulate **recycling**, while degradative routing sends integrins to lysosomes.
- **Phosphatases** (for example, PTP-PEST, SHP2) dephosphorylate adhesion components.

### The Molecular Clutch and Force Transmission

The **molecular clutch model** explains how substrate stiffness and actin flow set traction and adhesion growth:

1. Myosin II and actin polymerization drive **retrograde flow** at velocity $v_f$.
2. Clutch molecules (talin, vinculin, integrin–ligand bonds) bind and unbind, transmitting load to the substrate.
3. The loading rate on a newly engaged clutch is approximately

$$r \approx \kappa_{\text{eff}}\,v_f$$

where $\kappa_{\text{eff}}$ is the effective stiffness of the substrate–bond system.

4. On **soft substrates**, loading is slow; bonds dissociate before reaching the reinforcement threshold; flow remains fast ("frictional slippage") and traction is low.
5. On **stiff substrates**, loading is fast; clutches reach the threshold for talin unfolding and vinculin recruitment, adhesions reinforce, retrograde flow slows, and traction increases.
6. At very high stiffness, bonds may fail faster than they can reinforce, giving a biphasic dependence of traction or migration speed on stiffness in some systems.

**Force magnitudes.** Individual integrin tensions measured with DNA-based or FRET tension sensors typically fall in the range of a few to tens of pN; total traction stress under focal adhesions is typically on the order of kPa. Talin rod domains unfold at roughly 5–25 pN depending on the domain, and each unfolding event exposes VBSs and changes the end-to-end extension by tens of nm.

The total force on an adhesion of area $A$ with average traction stress $\sigma_T$ is:

$$F = \sigma_T\,A$$

**Example:** an adhesion with $A = 2\ \mu\text{m}^2$ and $\sigma_T = 2\ \text{kPa}$ carries:

$$F = (2\times10^{3}\ \text{Pa})(2\times10^{-12}\ \text{m}^2) = 4\times10^{-9}\ \text{N} = 4\ \text{nN}$$

If each integrin–ligand link bears about 10 pN, this corresponds to roughly $4\times10^{-9}/10^{-11} = 400$ load-bearing integrins, which is a lower bound on engaged integrin count because force is shared unevenly and many integrins are unloaded.

#### Mechanosensing Modules

- **Talin:** force-dependent unfolding exposes VBSs; also modulates RIAM and other binding partners.
- **Vinculin:** binds unfolded talin; its actin binding exhibits asymmetric catch-bond behavior that favors force-directed alignment.
- **p130Cas:** stretch exposes tyrosine phosphorylation sites in its substrate domain.
- **FAK:** force and integrin clustering promote autophosphorylation and downstream signaling.
- **LIM-domain proteins** (zyxin, paxillin family, testin, TRIP6) recognize strained actin filaments.
- **YAP/TAZ:** stiffness and cytoskeletal tension promote nuclear localization and transcription of proliferation and survival genes.

### Signaling Pathways Downstream of Integrins

#### FAK–Src Axis

Integrin clustering promotes FAK autophosphorylation at **Y397**, creating a docking site for Src SH2 domains. Src then phosphorylates FAK at additional tyrosines (for example, **Y576/Y577** in the activation loop, **Y861**, **Y925**), paxillin, p130Cas, and other substrates. This complex regulates:

- **Cell survival** via PI3K–Akt.
- **Proliferation** via Grb2–Sos–Ras–ERK (Y925 docking of Grb2).
- **Migration and turnover** via p130Cas–Crk–DOCK180–Rac and paxillin–GIT–PIX–PAK pathways.
- **Nuclear functions** of FAK (for example, regulation of p53 stability) described in some contexts.

#### Rho-Family GTPase Coordination

| GTPase | Typical adhesion association | Effectors |
| --- | --- | --- |
| **Rac1** | Nascent adhesions and lamellipodia | WAVE complex, Arp2/3, PAK |
| **Cdc42** | Filopodia and polarity | WASP/N-WASP, PAK, IQGAP |
| **RhoA** | Mature focal adhesions and stress fibers | ROCK, mDia; increases myosin light chain phosphorylation |

Integrin engagement transiently activates Rac, then suppresses and re-engages RhoA through GEFs (for example, GEF-H1, LARG, p190RhoGEF) and GAPs (for example, p190RhoGAP), producing a spatiotemporal sequence that supports protrusion followed by contraction.

#### Crosstalk with Growth Factor Receptors

Integrins and receptor tyrosine kinases cooperate physically and functionally. For example, αvβ3 associates with VEGFR2 and PDGFR, α6β4 amplifies HER2 and EGFR signaling, and α5β1 modulates EGFR. Integrin-dependent adhesion is often required for full growth factor responsiveness ("anchorage dependence").

#### Integrin-Dependent Activation of Latent TGF-β

Integrins **αvβ6** and **αvβ8** (and others, including αvβ1 and αvβ3 in certain contexts) bind the RGD motif in the latency-associated peptide (LAP) of latent TGF-β. Cell-generated traction (for αvβ6) or protease-dependent mechanisms (for αvβ8) release active TGF-β. This is relevant to **fibrosis**, wound healing, and immune regulation.

### Integrin Trafficking

- **Endocytosis:** clathrin-mediated (via adaptors such as Dab2, ARH, and Numb), caveolin-dependent, and clathrin-independent routes.
- **Recycling:** short loop (Rab4) and long loop (Rab11, Rab25; Arf6) to the plasma membrane; the **PKB/Akt–Rab11-FIP** and **Rab21–α-integrin binding** pathways regulate specific subunits.
- **Sorting nexins** (SNX17, SNX31) retrieve integrins from lysosomal degradation.
- **Active versus inactive pools:** conformation-specific antibodies show that both conformations can traffic, with active integrins preferentially internalized and recycled by certain adaptors.
- **Endosomal signaling:** active integrins can signal from endosomes (for example, FAK, Src).
- **Degradation:** ubiquitin-dependent sorting to lysosomes (for example, via Hrs and ESCRT machinery).

Trafficking supports front–rear polarity in migration, cytokinesis, invasion, and adhesion renewal.

### Integrins in Physiology and Development

| System | Integrin(s) | Function |
| --- | --- | --- |
| **Platelets** | αIIbβ3 | Fibrinogen binding; platelet aggregation (activated by inside-out signaling through Rap1, talin, kindlin-3) |
| **Leukocytes** | αLβ2, αMβ2, α4β1, α4β7 | Rolling arrest, firm adhesion, transendothelial migration, gut homing |
| **Skin** | α3β1, α6β4, α2β1, α5β1 | Basement membrane anchorage (hemidesmosomes), keratinocyte migration |
| **Skeletal muscle** | α7β1, α5β1 | Laminin adhesion, myotendinous junction, force transmission |
| **Bone** | αvβ3 | Osteoclast attachment (sealing zone) and bone resorption |
| **Nervous system** | α3β1, α6β1, α5β1, α7β1 | Axon guidance, neuronal migration, synaptic plasticity |
| **Angiogenesis** | αvβ3, αvβ5, α5β1 | Endothelial migration, survival, vessel stabilization |
| **Embryonic development** | α5β1, β1 family | β1-null embryos die around implantation; α5- or fibronectin-null embryos have severe mesodermal defects |

Genetic models (knockouts) show broad phenotypic diversity across subunits, from embryonic lethality (β1, α5, αv in part) to specific tissue defects (α3 in kidney and skin, α6 and β4 in skin and nerve, α7 in muscle).

### Pathophysiology and Therapeutics

#### Genetic Diseases

| Disease | Gene | Features |
| --- | --- | --- |
| **Glanzmann thrombasthenia** | *ITGA2B*, *ITGB3* | Bleeding due to defective αIIbβ3 |
| **Leukocyte adhesion deficiency I (LAD-I)** | *ITGB2* | Recurrent infections, impaired neutrophil extravasation |
| **LAD-III** | *FERMT3* (kindlin-3) | Combined integrin activation failure; bleeding plus immunodeficiency |
| **Junctional epidermolysis bullosa with pyloric atresia** | *ITGA6*, *ITGB4* | Severe skin blistering |
| **Kindler syndrome** | *FERMT1* (kindlin-1) | Skin blistering, photosensitivity, poikiloderma |
| **Integrin α3-related nephrotic syndrome (interstitial lung and kidney disease)** | *ITGA3* | Congenital nephrotic syndrome, lung and skin involvement |
| **α7-integrin–related congenital myopathy** | *ITGA7* | Muscle weakness; reported in a small number of families |

#### Cancer

- Integrin expression and activation correlate with invasion, metastasis, therapy resistance, and survival of tumor cells (for example, αvβ3 in melanoma, α6β4 in carcinomas, α5β1 in several tumors).
- Integrin-mediated adhesion to ECM contributes to **cell adhesion-mediated drug resistance (CAM-DR)** in some contexts, including myeloma.
- Integrin-containing **extracellular vesicles (exosomes)** have been proposed to direct organotropic metastasis (for example, α6β4 and α6β1 for lung; αvβ5 for liver), a finding that remains under investigation.
- FAK overexpression and amplification occur in many tumor types.

#### Fibrosis

Integrin αvβ6 and related integrins activate latent TGF-β in epithelial and fibroblast compartments, driving myofibroblast differentiation and matrix deposition. Matrix stiffening creates a feedback loop that reinforces integrin–FAK–YAP signaling.

#### Therapeutic Agents

| Agent | Target | Indication / status |
| --- | --- | --- |
| **Abciximab, eptifibatide, tirofiban** | αIIbβ3 | Antiplatelet therapy in acute coronary syndromes and percutaneous coronary intervention |
| **Natalizumab** | α4 integrins (α4β1, α4β7) | Multiple sclerosis, Crohn's disease; associated with progressive multifocal leukoencephalopathy (PML) risk |
| **Vedolizumab** | α4β7 | Ulcerative colitis, Crohn's disease (gut-selective) |
| **Lifitegrast** | αLβ2 (LFA-1) | Dry eye disease |
| **Cilengitide** | αvβ3/αvβ5 (RGD peptidomimetic) | Failed in a phase III glioblastoma trial; illustrates challenges of targeting integrins in cancer |
| **FAK inhibitors** (for example, defactinib, VS-4718) | FAK | Clinical investigation in cancer, mostly in combination settings |

Integrin antagonists have shown paradoxical effects in some settings (for example, low-dose RGD mimetics promoting angiogenesis in preclinical studies), which complicates drug development.

### Experimental Methods

| Method | Application | Notes |
| --- | --- | --- |
| **Immunofluorescence (vinculin, paxillin, phospho-FAK Y397)** | Visualize and quantify FAs | Most common readout; sizes, numbers, and intensities depend on imaging conditions |
| **TIRF microscopy** | Imaging within ~100–200 nm of the coverslip | Ideal for dynamic adhesion imaging |
| **Super-resolution (iPALM, STORM, STED, SIM)** | Nanoscale architecture and layering | iPALM resolves the z-axis stratification |
| **FRAP and single-molecule tracking** | Protein exchange kinetics | Residence times and diffusion within adhesions |
| **Traction force microscopy (TFM)** | Cell-generated stress on elastic gels | Pa–kPa range; requires inversion with regularization |
| **Micropillar arrays** | Local force measurement | Discrete force per pillar |
| **FRET tension sensors (for example, talin and vinculin TSMods)** | Molecular tension across a protein | Calibrated pN-range springs |
| **DNA tension probes (tension gauge tethers, hairpin probes)** | Integrin force thresholds | Force thresholds in the tens of pN |
| **Conformation-specific antibodies (for example, 9EG7, HUTS-4, SNAKA51, 12G10)** | Detect active (extended-open) β1 integrin | Reporter specificity depends on the epitope and integrin |
| **Mn²⁺ or activating antibody treatment** | Force integrins into the high-affinity state | Non-physiological but useful as controls |
| **Adhesion, spreading, and migration assays** | Functional readouts | Coating density and ligand type are critical |
| **Proximity labeling (BioID, APEX) and adhesion isolation proteomics** | Adhesome composition | Crosslink-based isolation of ventral membranes |
| **Optical and magnetic tweezers, AFM single-molecule force spectroscopy** | Bond lifetimes and unfolding forces | Catch-bond and talin unfolding measurements |
| **CRISPR knockouts, knock-ins, and rescue constructs** | Mutational analysis | Test NPxY mutants, talin or kindlin binding-deficient alleles |

#### Example: Quantifying Focal Adhesions from Immunofluorescence (Python, illustrative)

The following script segments adhesion-like objects from a synthetic intensity image and reports their number and mean area, as a simplified version of a typical FA analysis pipeline.

```python
import numpy as np
from scipy import ndimage as ndi

# Synthetic 2D image (pixels = 0.1 um) with a few bright adhesion-like blobs
rng = np.random.default_rng(11)
img = rng.normal(0.1, 0.03, size=(200, 200))

def add_blob(image, cy, cx, ry, rx, amp):
    yy, xx = np.ogrid[:image.shape[0], :image.shape[1]]
    mask = ((yy - cy) / ry) ** 2 + ((xx - cx) / rx) ** 2 <= 1.0
    image[mask] += amp
    return image

for (cy, cx, ry, rx) in [(50, 60, 6, 14), (110, 120, 5, 18), (150, 60, 7, 10), (80, 160, 4, 12)]:
    img = add_blob(img, cy, cx, ry, rx, 0.8)

# Smooth, threshold (simple global threshold), and label connected components
smooth = ndi.gaussian_filter(img, sigma=1.0)
threshold = smooth.mean() + 2.0 * smooth.std()
binary = smooth > threshold
labels, n = ndi.label(binary)

pixel_um = 0.1
areas_px = ndi.sum(binary, labels, index=np.arange(1, n + 1))
areas_um2 = areas_px * pixel_um ** 2

# Filter out very small objects (noise) below 0.2 um^2
keep = areas_um2 >= 0.2
print(f"Detected objects: {n}")
print(f"Adhesions kept (>= 0.2 um^2): {keep.sum()}")
print(f"Mean area of kept adhesions: {areas_um2[keep].mean():.2f} um^2")
```

**Output**



```
Detected objects: 4
Adhesions kept (>= 0.2 um^2): 4
Mean area of kept adhesions: 2.51 um^2
```

The exact numbers depend on the random seed, smoothing, and thresholding choices; the data are synthetic. Real pipelines add background subtraction, local adaptive thresholding, and size and shape filters (for example, aspect ratio), and report results per cell with statistics across independent experiments.

#### Example: Interpreting an Adhesion Stiffness Experiment

**Goal:** test whether substrate stiffness regulates focal adhesion size and nuclear YAP.

1. Prepare polyacrylamide gels of approximately 1 kPa and 30 kPa, coupled to a matched density of fibronectin.
2. Seed cells at low density and allow 18–24 h of spreading.
3. Fix and stain for vinculin or paxillin (FAs), phalloidin (F-actin), and YAP.
4. Quantify FA area and number per cell, cell area, and nuclear-to-cytoplasmic YAP ratio.
5. Include controls: a ROCK inhibitor (Y-27632) or a myosin II inhibitor (blebbistatin) on stiff gels; an integrin-blocking antibody or RGD peptide competitor.

**Output (typical expected trend)**

| Condition | FA size | Stress fibers | Nuclear YAP |
| --- | --- | --- | --- |
| Soft (~1 kPa) | Small, nascent-like | Sparse | Low |
| Stiff (~30 kPa) | Large, elongated | Prominent | High |
| Stiff plus ROCK or myosin inhibitor | Reduced and disassembled | Reduced | Reduced |

Magnitudes vary with cell type, ligand density, and analysis choices.

### Evolution and Model Organisms

- Integrins are found across metazoans; an ancestral integrin–adhesome toolkit (including talin, ILK, paxillin, and parvin) appears to predate animals in some unicellular relatives, whereas the full set of integrin subunits expanded in vertebrates.
- *Drosophila* has 5 α and 2 β subunits (for example, PS integrins; *myospheroid*/βPS is required for muscle attachment).
- *C. elegans* has 2 α and 1 β subunit (*ina-1*, *pat-2*, *pat-3*), used extensively to study muscle attachment and adhesion.
- Zebrafish and mouse knockouts support tissue-specific analyses of integrin and adhesome components.

### Common Pitfalls and Interpretation Notes

- **Adhesion size is not strength.** FA area correlates with traction in some systems but not all; molecular tension and stress should be measured directly when force is the question.
- **Plastic and glass are non-physiological.** They are orders of magnitude stiffer than tissue and strongly activate adhesion and YAP signaling by default.
- **2D versus 3D.** Classical FAs in 2D culture differ from adhesions in 3D matrices, where adhesions are smaller, more diffuse, and signaling is distinct.
- **Conformation antibodies report epitopes, not affinity directly.** Interpretation requires calibration and controls.
- **Mn²⁺ is a tool, not physiology.** It forces integrins into a high-affinity state regardless of upstream signaling.
- **Redundancy.** Integrins and adhesome proteins show extensive redundancy (for example, talin-1 and talin-2, kindlin isoforms); knockouts can produce mild phenotypes.
- **Pharmacological inhibitors have off-target effects.** Blebbistatin is photo-unstable, and Y-27632 inhibits several kinases; use multiple perturbations.
- **Behavior may vary.** Bond lifetimes, force thresholds, and adhesion dynamics depend on cell type, ligand, temperature, and measurement method.

### Conclusion

Integrins are heterodimeric, bidirectional signaling receptors whose affinity is controlled by conformational equilibria set by talin, kindlin, and mechanical force. Their engagement of ECM ligands nucleates the assembly of focal adhesions: layered, force-responsive protein assemblies that link the ECM to the actin cytoskeleton, convert tension into biochemical signals (FAK–Src, Rho GTPases, YAP/TAZ), and regulate migration, survival, differentiation, and tissue mechanics. Adhesion assembly, maturation, and turnover are coordinated by actin dynamics, myosin contractility, trafficking, and proteolysis. Defects in integrin function cause hematologic, immune, skin, muscle, and kidney disorders, and integrin signaling contributes to fibrosis and cancer, which makes integrins and their adhesion partners established and investigational therapeutic targets.

**Related Topics**

- Integrin conformational dynamics and structural biology
- Talin and vinculin mechanosensing and molecular clutch modeling
- Kindlin function and integrin activation in platelets and leukocytes
- FAK–Src signaling and adhesion turnover
- Integrin trafficking, endosomal signaling, and recycling pathways
- Hemidesmosomes and the integrin α6β4–plectin–keratin axis
- Podosomes, invadopodia, and ECM degradation
- Integrin activation of latent TGF-β in fibrosis
- Integrin-targeted therapeutics and antibody drugs
- Adhesome proteomics and proximity labeling
- Mechanotransduction through YAP/TAZ and stiffness sensing
- Leukocyte adhesion cascade and trafficking