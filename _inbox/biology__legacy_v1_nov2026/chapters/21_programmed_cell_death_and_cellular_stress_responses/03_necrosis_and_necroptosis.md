## Necrosis and Necroptosis


### Overview

**Necrosis** is a morphological and functional pattern of cell death in which the cell swells, its plasma membrane loses integrity, and intracellular contents spill into the surroundings, usually provoking inflammation. It was long considered purely accidental. **Necroptosis** is a *regulated* form of necrotic death. It is executed by a defined molecular pathway built on the kinases RIPK1 and RIPK3 and the pseudokinase MLKL, and it proceeds when caspase-mediated apoptosis is blocked or unavailable.

The central idea is that a necrotic-looking death can be either an uncontrolled accident or a genetically encoded program. The two are distinguished by mechanism, not by appearance alone.

### Prerequisites

Each prerequisite is needed because necrosis and necroptosis are defined by what happens to the plasma membrane and which molecules cause it.

| Concept | Concise definition | Why it is needed first |
| --- | --- | --- |
| Plasma membrane integrity | The lipid bilayer keeps ions, proteins, and metabolites separated from the extracellular space | Loss of integrity is the defining event of necrosis |
| Ion gradients and ATP | Pumps such as Na⁺/K⁺-ATPase use ATP to keep Na⁺ low and K⁺ high inside cells | Energy failure collapses these gradients and causes swelling |
| Apoptosis | A caspase-dependent, non-lytic death in which the cell shrinks and packages itself into membrane-bound fragments | It is the contrast case and the pathway necroptosis backs up |
| Caspases | Cysteine proteases that cleave substrates after aspartate residues; caspase-8 is an initiator caspase | Caspase-8 actively suppresses necroptosis |
| Kinase and phosphorylation | A kinase transfers a phosphate group to a protein, switching its activity or interactions | Necroptosis is a phosphorylation cascade |
| Pseudokinase | A kinase-like domain with little or no catalytic activity that acts as a scaffold or switch | MLKL is a pseudokinase |
| Ubiquitination | Attachment of ubiquitin chains that regulate protein stability or signaling | Ubiquitin chains on RIPK1 decide between survival and death |
| Death receptor | A cell-surface receptor (for example TNFR1, Fas) that signals death or survival upon ligand binding | It is the usual starting point of the pathway |
| DAMPs | Damage-associated molecular patterns, intracellular molecules that act as danger signals when released | They explain why necrosis causes inflammation |
| ROS | Reactive oxygen species, chemically reactive oxygen-containing molecules | They amplify necrotic damage |

**Learning progression:** We start with accidental necrosis because it shows what lytic death looks like and what drives it. We then add regulation, the question of how a cell can choose to die this way, which is necroptosis. Understanding necrosis first matters because necroptosis ends in the same membrane failure, only triggered by a protein machine instead of an injury.

### Concrete Entry Points

**Analogy.**

- *Apoptosis* is a controlled demolition. The building is dismantled and the debris is bagged for removal.
- *Accidental necrosis* is a pipe bursting. Water floods the neighborhood and nobody planned it.
- *Necroptosis* is a deliberate sabotage mechanism that a building installs for the case where the demolition crew is locked out. The result looks like the burst pipe, but someone pulled a lever.

**Two concrete scenarios.**

1. *Myocardial infarction.* A blocked coronary artery starves heart muscle of oxygen. ATP falls, ion balance fails, cells swell and burst, and neutrophils flood in. This is mostly accidental necrosis, although regulated necrosis pathways may contribute.
2. *Cultured cells treated with TNF plus a caspase inhibitor.* Normally TNF can trigger apoptosis. With caspases chemically blocked, cells still die, but they swell and lyse. This death is prevented by inhibitors of RIPK1, RIPK3, or MLKL. That is necroptosis.

### Part 1: Necrosis

#### Classification

The Nomenclature Committee on Cell Death (NCCD) distinguishes two broad categories.

- **Accidental cell death (ACD):** an instantaneous, uncontrollable collapse caused by severe physical, chemical, or mechanical insults. It cannot be blocked by genetic or pharmacological interference with a signaling pathway.
- **Regulated cell death (RCD):** death that depends on defined molecular machinery and can be modulated. Regulated necrosis types include necroptosis, pyroptosis, ferroptosis, parthanatos, and mitochondrial permeability transition (MPT)-driven necrosis.

In current usage, "necrosis" is best treated as a descriptive term (swelling plus membrane rupture). The word alone does not tell you whether the death was accidental or regulated.

#### Morphology

**Cytoplasmic and membrane changes:**

- Cell and organelle swelling, historically called *oncosis*
- Mitochondrial swelling with amorphous densities
- Dilated endoplasmic reticulum, loss of ribosomes
- Plasma membrane blebbing followed by rupture
- Leakage of cytoplasmic enzymes (for example lactate dehydrogenase, LDH)

**Nuclear changes (seen in tissue sections):**

- *Pyknosis:* nuclear shrinkage with dense, hyperbasophilic chromatin
- *Karyorrhexis:* fragmentation of the nucleus
- *Karyolysis:* fading of the nucleus as DNases digest chromatin

Eosinophilia (increased pink staining) develops in the cytoplasm because of protein denaturation and loss of RNA.

(svg_diagram) Morphology comparison:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-label="Morphology of healthy, apoptotic and necrotic cells (svg_diagram)">
<title>Cell Death Morphology (svg_diagram)</title>
<rect width="720" height="300" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Cell Death Morphology (svg_diagram)</text>
<circle cx="120" cy="140" r="55" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="3" />
<circle cx="120" cy="140" r="20" fill="#7aa7d9" stroke="#2b6cb0" stroke-width="2" />
<ellipse cx="95" cy="165" rx="9" ry="5" fill="#9ec5ee" stroke="#2b6cb0" stroke-width="1" />
<ellipse cx="150" cy="118" rx="9" ry="5" fill="#9ec5ee" stroke="#2b6cb0" stroke-width="1" />
<text x="120" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Healthy</text>
<text x="120" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Intact membrane</text>
<circle cx="335" cy="140" r="34" fill="#fdf0e0" stroke="#c05621" stroke-width="3" />
<circle cx="333" cy="140" r="11" fill="#744210" />
<circle cx="305" cy="116" r="8" fill="#fdf0e0" stroke="#c05621" stroke-width="2" />
<circle cx="368" cy="112" r="7" fill="#fdf0e0" stroke="#c05621" stroke-width="2" />
<circle cx="372" cy="165" r="8" fill="#fdf0e0" stroke="#c05621" stroke-width="2" />
<circle cx="400" cy="128" r="9" fill="#fdf0e0" stroke="#c05621" stroke-width="2" />
<circle cx="410" cy="158" r="7" fill="#fdf0e0" stroke="#c05621" stroke-width="2" />
<text x="360" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Apoptotic</text>
<text x="360" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Shrinkage, blebs, apoptotic bodies</text>
<circle cx="600" cy="140" r="72" fill="#fde8e8" stroke="#c53030" stroke-width="3" stroke-dasharray="14 8" />
<circle cx="600" cy="140" r="18" fill="#feb2b2" stroke="#c53030" stroke-width="2" stroke-dasharray="4 3" />
<ellipse cx="565" cy="165" rx="14" ry="9" fill="#fbd5d5" stroke="#c53030" stroke-width="1" />
<ellipse cx="632" cy="112" rx="14" ry="9" fill="#fbd5d5" stroke="#c53030" stroke-width="1" />
<ellipse cx="570" cy="108" rx="12" ry="8" fill="#fbd5d5" stroke="#c53030" stroke-width="1" />
<circle cx="686" cy="122" r="4" fill="#c53030" />
<circle cx="700" cy="150" r="3" fill="#c53030" />
<circle cx="690" cy="186" r="4" fill="#c53030" />
<circle cx="520" cy="190" r="3" fill="#c53030" />
<circle cx="608" cy="224" r="4" fill="#c53030" />
<text x="600" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Necrotic / Necroptotic</text>
<text x="600" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Swelling, rupture, DAMP release</text>
</svg>

#### Causes of Accidental Necrosis

- **Ischemia and hypoxia:** reduced blood flow or oxygen delivery
- **Toxins and chemicals:** for example carbon tetrachloride, acetaminophen overdose, heavy metals
- **Physical injury:** extreme heat or cold, crush trauma, radiation
- **Immune attack:** complement-mediated membrane attack complex, cytotoxic effector mechanisms
- **Infection:** pore-forming bacterial toxins, direct cytolytic viral replication

#### Molecular Mechanism of Energy-Failure Necrosis

1. **ATP depletion.** Loss of oxygen halts oxidative phosphorylation. Anaerobic glycolysis yields little ATP and produces lactate, lowering intracellular pH.
2. **Pump failure.** Na⁺/K⁺-ATPase stops, so Na⁺ and water enter the cell and the cell swells. Ca²⁺-ATPases also fail.
3. **Calcium overload.** Intracellular Ca²⁺ rises and activates calpains (proteases), phospholipases (membrane damage), and endonucleases (DNA damage).
4. **Mitochondrial permeability transition.** Ca²⁺ and ROS promote opening of the permeability transition pore (regulated in part by cyclophilin D), which dissipates the mitochondrial membrane potential and deepens the ATP crisis.
5. **ROS and lipid damage.** Oxidative injury is amplified, especially upon reperfusion (restoration of blood flow).
6. **Lysosomal membrane permeabilization.** Lysosomal hydrolases (for example cathepsins) leak into the cytosol.
7. **Plasma membrane rupture.** Contents are released as DAMPs.

#### Why Pump Failure Causes Swelling: Worked Example

The equilibrium (Nernst) potential for an ion describes the electrical driving force a concentration gradient can generate:

$$E_{\text{ion}} = \frac{RT}{zF}\ln\frac{[\text{ion}]_{\text{out}}}{[\text{ion}]_{\text{in}}}$$

Here $R$ is the gas constant (8.314 J·mol⁻¹·K⁻¹), $T$ is absolute temperature, $z$ is the ion charge, and $F$ is the Faraday constant (96485 C·mol⁻¹).

**Example.** At 37 °C ($T = 310$ K), $RT/F \approx 26.7$ mV. Using approximate textbook mammalian concentrations:

- K⁺: out 5 mM, in 140 mM, so $E_K = 26.7\ \text{mV} \times \ln(5/140) \approx 26.7 \times (-3.33) \approx -89$ mV
- Na⁺: out 145 mM, in 12 mM, so $E_{Na} = 26.7\ \text{mV} \times \ln(145/12) \approx 26.7 \times 2.49 \approx +67$ mV

**Interpretation:** Both gradients exist only because ATP-driven pumps maintain them. When ATP collapses, the gradients dissipate and Na⁺ flows in, with water following osmotically, causing swelling. These concentrations are approximate and vary by cell type.

#### Tissue Patterns of Necrosis

| Pattern | Typical setting | Key features |
| --- | --- | --- |
| Coagulative | Ischemic infarcts in solid organs (heart, kidney, spleen) | Protein denaturation preserves tissue architecture for days; "ghost" outlines of cells |
| Liquefactive | Brain infarcts, bacterial abscesses | Hydrolytic enzymes digest tissue into a liquid mass |
| Caseous | Tuberculosis and some fungal infections | Cheese-like, amorphous granular debris inside granulomas |
| Fat (enzymatic) | Acute pancreatitis | Lipases release fatty acids that form calcium soaps (saponification) |
| Fat (traumatic) | Breast or subcutaneous trauma | Local fat injury with inflammatory response |
| Fibrinoid | Immune-complex vasculitis, severe hypertension | Deposition of fibrin-like proteinaceous material in vessel walls |
| Gangrenous | Limb ischemia | Coagulative necrosis (dry); superimposed bacterial infection yields liquefactive features (wet) |

#### Consequences

- Released DAMPs (for example HMGB1, ATP, nucleic acids, heat shock proteins, S100 proteins) activate pattern-recognition receptors on neighbors and immune cells.
- Inflammation recruits neutrophils and macrophages, which clear debris but may add collateral damage.
- Outcomes include resolution, scar formation, abscess, or calcification (dystrophic calcification).

#### Necrosis versus Apoptosis

| Feature | Necrosis (accidental) | Apoptosis |
| --- | --- | --- |
| Cell size | Swollen | Shrunken |
| Plasma membrane | Ruptured early | Intact until late (blebbing) |
| Nucleus | Karyolysis, pyknosis, karyorrhexis | Chromatin condensation, orderly fragmentation |
| DNA | Random degradation | Often internucleosomal fragments (~180–200 bp ladder) |
| Caspase dependence | No | Yes |
| ATP requirement | Cells fail from ATP depletion | Requires ATP for execution |
| Cell contents | Released | Packaged in apoptotic bodies |
| Phagocytosis | Secondary, often inflammatory | Efficient "eat-me" signaling (for example phosphatidylserine exposure) |
| Inflammation | Typically strong | Typically minimal |

### Part 2: Necroptosis

#### Definition and Historical Development

Necroptosis is a regulated, lytic, caspase-independent cell death that depends on RIPK3 and MLKL. Key milestones:

- **Around 2000:** Death receptor stimulation (Fas) was shown to cause an alternative, caspase-independent death requiring RIPK1 when apoptosis was blocked.
- **2005:** The term "necroptosis" was introduced alongside the small-molecule RIPK1 inhibitor necrostatin-1.
- **2009:** RIPK3 was identified as essential for TNF-induced programmed necrosis.
- **2012:** MLKL was identified as a key downstream effector.

#### Molecular Components

| Protein | Domain architecture (summary) | Role |
| --- | --- | --- |
| TNFR1 | Extracellular TNF-binding domain, intracellular death domain | Receptor that nucleates signaling complexes |
| TRADD | Death domain | Adaptor that recruits RIPK1, TRAF2 and FADD |
| TRAF2, cIAP1/2 | RING E3 ubiquitin ligases | Add ubiquitin chains to RIPK1 and other components, promoting survival signaling |
| LUBAC (HOIP, HOIL-1, SHARPIN) | E3 ligase complex | Adds linear (M1) ubiquitin chains, stabilizing the survival complex |
| TAK1/TAB, IKK, NEMO | Kinases and adaptors | Drive NF-κB and MAPK signaling and phosphorylate RIPK1 to restrain its death activity |
| CYLD, A20 | Deubiquitinases | Remove ubiquitin chains from RIPK1, allowing death complex formation |
| RIPK1 | N-terminal kinase domain, intermediate domain with RHIM, C-terminal death domain | Scaffold and kinase; a branch point between survival, apoptosis, and necroptosis |
| FADD | Death domain, death effector domain (DED) | Adaptor linking RIPK1 to caspase-8 |
| Caspase-8 | Two DEDs, protease domain | Initiates apoptosis; with cFLIP, restrains necroptosis |
| cFLIP (long form) | Two DEDs, catalytically inactive caspase-like domain | Partner of caspase-8 |
| RIPK3 | N-terminal kinase domain, RHIM | Core necroptotic kinase; phosphorylates MLKL |
| MLKL | N-terminal four-helix bundle (4HB), brace region, C-terminal pseudokinase domain | Executioner that permeabilizes the plasma membrane |
| ZBP1 (DAI) | Zα nucleic acid-binding domains, RHIM | Senses Z-form nucleic acids and recruits RIPK3 |
| TRIF | TIR domain, RHIM | Adaptor for TLR3 and TLR4 that can recruit RIPK3 |

**RHIM defined:** The RIP homotypic interaction motif (RHIM) is a short protein sequence that lets RHIM-containing proteins assemble into amyloid-like, fibrillar structures. This oligomerization is how RIPK1, RIPK3, ZBP1, and TRIF engage one another.

#### Step-by-Step Signaling After TNF Stimulation

1. **TNF binds TNFR1,** which trimerizes and recruits TRADD, TRAF2, cIAP1/2, and RIPK1, forming **complex I** at the membrane.
2. **Ubiquitination of RIPK1** (including K63-linked chains from cIAPs and M1-linear chains from LUBAC) recruits TAK1 and IKK. NF-κB and MAPK signaling promotes survival gene expression. This checkpoint also keeps RIPK1 kinase activity low.
3. **Switch to death.** If RIPK1 is deubiquitinated, or if cIAPs, TAK1, or IKK activity is lost (for example with SMAC mimetics, which degrade cIAPs), RIPK1 leaves the membrane and assembles cytosolic death complexes.
4. **Apoptotic branch.** FADD and caspase-8, with cFLIP, form complex IIa (RIPK1 kinase-independent) or IIb (RIPK1 kinase-dependent). Active caspase-8 drives apoptosis and cleaves RIPK1, RIPK3, and CYLD, which shuts down necroptosis.
5. **Necroptotic branch.** If caspase-8 activity is blocked (inhibitors, viral proteins) or genetically absent, RIPK1 and RIPK3 interact through their RHIMs to form the **necrosome**.
6. **RIPK3 activation.** RIPK3 autophosphorylates (human S227, mouse T231/S232 are commonly cited sites) and becomes active.
7. **MLKL phosphorylation.** RIPK3 phosphorylates the MLKL pseudokinase domain (human T357/S358; mouse S345 are widely used readouts).
8. **MLKL conformational change and oligomerization,** exposing the N-terminal 4HB domain.
9. **Membrane translocation.** MLKL oligomers bind phosphoinositides on the inner leaflet of the plasma membrane and permeabilize it.
10. **Lysis and DAMP release.**

```mermaid
flowchart TD
    TNF["TNF binds TNFR1"] --> CI["Complex I: TRADD, TRAF2, cIAP1/2, RIPK1, LUBAC"]
    CI --> NFKB["NF-kB and MAPK signaling: survival"]
    CI -->|"deubiquitination or cIAP loss"| CII["Cytosolic RIPK1 complexes"]
    CII --> IIab["Complex IIa/IIb: FADD, caspase-8, cFLIP"]
    IIab -->|"caspase-8 active"| APOP["Apoptosis"]
    IIab -->|"caspase-8 blocked or absent"| NEC["Necrosome: RIPK1 and RIPK3 via RHIM"]
    NEC --> P3["RIPK3 autophosphorylation"]
    P3 --> PM["RIPK3 phosphorylates MLKL"]
    PM --> OLIGO["MLKL oligomerization"]
    OLIGO --> MEM["MLKL binds plasma membrane phosphoinositides"]
    MEM --> LYSIS["Membrane permeabilization and rupture"]
    LYSIS --> DAMP["DAMP release and inflammation"]
```

#### The Caspase-8 Checkpoint

Caspase-8 acts as a molecular brake on necroptosis. The caspase-8–cFLIP(long) heterodimer has restricted protease activity that cleaves RIPK1 (at Asp324 in human RIPK1), RIPK3, and CYLD, preventing necrosome assembly. By contrast, a caspase-8–cFLIP(short) pairing lacks this activity and tends to permit necroptosis. This explains why pan-caspase inhibitors such as zVAD-fmk do not merely fail to stop death; they can unmask necroptosis.

#### Alternative Initiating Routes

| Initiator | Mechanism |
| --- | --- |
| TNFR1 | Classical route described above |
| Fas, TRAIL receptors | Death receptor signaling can engage RIPK1 when caspase-8 is inhibited |
| TLR3, TLR4 | The adaptor TRIF recruits RIPK3 through RHIM interactions, in some contexts independent of RIPK1 |
| ZBP1 (DAI) | Senses Z-form nucleic acids (for example during influenza infection) and recruits RIPK3 directly |
| Interferon signaling | Can sensitize cells by upregulating components such as ZBP1 and MLKL |

#### Execution: How MLKL Kills

- **Activation:** Phosphorylation of MLKL's pseudokinase domain is thought to release autoinhibition and expose the 4HB domain.
- **Oligomerization and trafficking:** MLKL oligomers move to the plasma membrane.
- **Membrane binding:** The 4HB domain interacts with negatively charged phospholipids, notably phosphoinositides.
- **Permeabilization:** The precise physical mechanism (direct pore formation, ion channel activity, membrane destabilization) is still debated, and reported models differ.
- **Role of NINJ1:** NINJ1 is a membrane protein implicated in plasma membrane rupture in other lytic death types. I cannot verify the current consensus on its contribution to necroptotic rupture.

#### Negative Regulation and Membrane Repair

- **Caspase-8 cleavage** of necrosome components (see above).
- **Phosphorylation of RIPK1** by IKK, TBK1, and MK2 restrains its kinase-dependent death function.
- **ESCRT-III machinery** can shed damaged membrane regions, delaying lysis and allowing a time window in which cells may signal before dying. Whether this is physiologically exploited in vivo varies by context.
- **Proteasomal degradation and phosphatases** can turn over active components. Specific roles vary by cell type.
- **PGAM5** was once proposed as a downstream necroptosis mediator, but this role is disputed.

#### Viral Manipulation

Necroptosis serves as a backup host defense when viruses block apoptosis, and viruses have evolved countermeasures:

- Murine cytomegalovirus encodes vIRA (M45), a RHIM-containing protein that blocks RIPK3 and ZBP1 signaling.
- Herpes simplex virus 1 ICP6 contains a RHIM; its effect depends on species (it can inhibit necroptosis in human cells and trigger it in mouse cells).
- Poxviruses and others encode caspase inhibitors (for example CrmA, B13R/Spi2) that block apoptosis but can leave cells vulnerable to necroptosis in some settings.

#### Genetic Evidence

| Genotype in mice | Observed outcome |
| --- | --- |
| *Ripk3* or *Mlkl* knockout | Viable and fertile with no gross developmental defect, so necroptosis is dispensable for normal development |
| *Casp8* or *Fadd* knockout | Embryonic lethality (around mid-gestation), rescued by deleting *Ripk3* or *Mlkl* |
| *Ripk1* knockout | Perinatal lethality, rescued by combined loss of *Ripk3* and *Casp8* (or *Fadd*) |
| *Sharpin* mutation (cpdm) | Severe skin inflammation, ameliorated by blocking caspase-8–dependent and RIPK3-dependent death |

**Key inference from genetics:** The caspase-8–FADD–RIPK3 axis during development suppresses a lethal necroptosis program. This is a strong argument that necroptosis is a genuine, regulated pathway and not merely an experimental artifact.

Humans with mutations that make RIPK1 resistant to caspase-8 cleavage have been described as having an autoinflammatory syndrome. These cases point to RIPK1 cleavage as a human-relevant safeguard.

#### Physiology and Disease

| Context | Evidence summary |
| --- | --- |
| Antiviral defense | RIPK3- and ZBP1-dependent death limits some viruses in mice |
| Ischemia-reperfusion injury | Necroptosis inhibitors or genetic loss reduce damage in animal models of kidney, heart, and brain injury |
| Inflammatory bowel disease | Intestinal epithelial caspase-8 deficiency in mice drives RIPK3-dependent inflammation; MLKL and RIPK3 are reported to be elevated in some patient tissue |
| Skin inflammation | Epidermal loss of caspase-8, FADD, or SHARPIN can drive necroptotic inflammation in mice |
| Neurodegeneration (ALS, multiple sclerosis, Alzheimer's disease) | Necroptosis markers and protective effects of inhibitors are reported in models and some human tissue; causal contribution in humans remains under investigation |
| Sepsis and systemic inflammatory response | TNF-induced shock models depend on RIPK1 and RIPK3 |
| Cancer | Context-dependent. RIPK3 is often silenced epigenetically in tumor cells, and necroptosis can be immunogenic; in some tumor settings necroptotic signaling is reported to promote tumor-supportive inflammation |
| Atherosclerosis | Macrophage necroptosis has been implicated in plaque necrotic core formation in mouse models |

#### Immunological Consequences

- Necroptotic cells release DAMPs (HMGB1, ATP, IL-33, IL-1α, mitochondrial DNA), making this death **immunogenic**.
- Necroptotic cells can promote cross-priming of CD8⁺ T cells in some experimental systems.
- MLKL activation can occur without immediate death, and sublethal MLKL activity has been reported to influence extracellular vesicle release and signaling.

#### Relationship to Other Cell Death Modes

| Mode | Trigger or initiator | Core executors | Common inhibitors | Membrane outcome |
| --- | --- | --- | --- | --- |
| Apoptosis | Intrinsic or extrinsic signals | Caspase-3/7 (after caspase-8/9) | zVAD-fmk | Initially intact, packaged fragments |
| Necroptosis | Death receptors, TLRs, ZBP1 with caspase-8 blocked | RIPK1/RIPK3, MLKL | Nec-1s, GSK'872, necrosulfonamide (human) | MLKL-mediated rupture |
| Pyroptosis | Inflammasomes, caspase-1/4/5/11 | Gasdermin pores | Disulfiram (reported GSDMD inhibitor), caspase inhibitors | Gasdermin pores, IL-1β/IL-18 release |
| Ferroptosis | Iron-dependent lipid peroxidation, GPX4 loss | Peroxidized membrane lipids | Ferrostatin-1, liproxstatin-1 | Lipid damage, rupture |
| Parthanatos | DNA damage, PARP1 hyperactivation | PARP1, AIF | PARP inhibitors | Late loss of integrity |
| MPT-driven necrosis | Ca²⁺ overload, oxidative stress | Cyclophilin D, permeability transition pore | Cyclosporin A | Energy collapse, swelling |

**PANoptosis** describes a context in which pyroptosis, apoptosis, and necroptosis machinery assemble together (for example around ZBP1), reflecting extensive crosstalk. How much this is a distinct process versus coordinated overlap is an active area of discussion.

### Quantitative Notes

#### Percent Cytotoxicity from an LDH Release Assay

LDH, a cytosolic enzyme, appears in the medium when membranes rupture. Its activity is read as absorbance (commonly around 490 nm):

$$\%\ \text{cytotoxicity} = \frac{A_{\text{exp}} - A_{\text{spont}}}{A_{\text{max}} - A_{\text{spont}}} \times 100$$

where $A_{\text{spont}}$ is untreated (spontaneous release), $A_{\text{max}}$ is fully lysed cells, and $A_{\text{exp}}$ is the experimental sample.

**Worked example.** Let $A_{\text{spont}} = 0.20$ and $A_{\text{max}} = 1.80$.

- A TNF + SMAC mimetic + zVAD sample with $A = 1.00$ gives $(1.00 - 0.20)/(1.80 - 0.20) = 0.8/1.6 = 50\%$.
- The same condition plus a RIPK1 inhibitor with $A = 0.40$ gives $0.2/1.6 = 12.5\%$.

The reduction from 50% to 12.5% is consistent with RIPK1-dependent death.

#### Switch-Like Commitment (Conceptual Model)

[Inference] Commitment to necroptosis is often described as switch-like. A generic way to capture this is a Hill function relating the fraction of active executioner to a signal level $S$:

$$f = \frac{S^{n}}{K^{n} + S^{n}}$$

where $K$ is the half-activation level and $n$ is the Hill coefficient. Larger $n$ gives a sharper threshold. This is an abstraction for intuition; I cannot verify specific parameter values for the necroptosis pathway.

### Experimental Toolkit

#### Common Inducers

| Treatment | Components | Purpose |
| --- | --- | --- |
| TSZ | TNF + SMAC mimetic + zVAD-fmk | Canonical necroptosis induction in many human and mouse cells |
| TCZ | TNF + cycloheximide + zVAD-fmk | Alternative that blocks protein synthesis and survival gene expression |
| TNF + zVAD-fmk | TNF with caspase inhibition | Works in sensitive cell lines (for example L929) |
| Poly(I:C) + zVAD-fmk | TLR3 activation | TRIF-dependent necroptosis |
| Virus infection or ZBP1 activators | Nucleic acid sensing | ZBP1-dependent necroptosis |

#### Common Inhibitors

| Compound | Target | Notes |
| --- | --- | --- |
| Necrostatin-1 | RIPK1 (allosteric) | Also inhibits IDO; Nec-1s (7-Cl-O-Nec-1) is more specific |
| GSK'872, GSK'840 | RIPK3 kinase | At high concentrations, RIPK3 inhibitors have been reported to trigger apoptosis |
| Necrosulfonamide (NSA) | Human MLKL (covalent, Cys86) | Does not act on mouse MLKL |
| Genetic tools | RIPK3 or MLKL knockout, kinase-dead knock-in | Most definitive evidence |

#### Readouts

- **Membrane permeability:** Propidium iodide or SYTOX uptake, LDH release (live-cell kinetic imaging recommended)
- **Pathway activation:** Western blot for phospho-RIPK1 (S166), phospho-RIPK3, phospho-MLKL (human T357/S358; mouse S345), which are the standard markers
- **DAMP release:** HMGB1 or ATP in the supernatant
- **Pathway dependence:** Rescue by RIPK1, RIPK3, or MLKL inhibition or knockout, with demonstrated caspase independence
- **Ultrastructure:** Electron microscopy showing swelling and membrane rupture

#### Typical Protocol Outline (Adherent Human HT-29 Cells)

1. Seed cells in 96-well plates and allow attachment overnight. HT-29 expresses RIPK3, which is required. Some lines (for example HeLa) silence RIPK3 and cannot undergo necroptosis unless RIPK3 is reintroduced.
2. Pre-treat for roughly 30 minutes with zVAD-fmk and a SMAC mimetic, plus inhibitors in rescue wells.
3. Add TNF and incubate for several hours.
4. Measure LDH release or SYTOX uptake, and collect lysates for phospho-MLKL blotting.
5. Include controls: untreated, TNF alone, zVAD alone, and fully lysed wells.

Typical literature concentration ranges vary, so titrate each reagent in your specific cell line.

#### Pitfalls

- Morphology and membrane leakage alone do not prove necroptosis; show RIPK3 or MLKL dependence.
- Nec-1 has off-target effects; prefer Nec-1s and genetic confirmation.
- High-dose zVAD-fmk has reported off-target activities.
- Species differences matter (for example NSA works on human but not mouse MLKL; phospho-site numbering differs).
- Late apoptotic cells can undergo **secondary necrosis**, which looks lytic but is caspase-dependent and not necroptosis.

**Example: Analysis Script**

```python
spont = 0.20   # A490 of untreated cells (spontaneous LDH release)
maxlys = 1.80  # A490 of detergent-lysed cells (maximum LDH release)

samples = {
    "zVAD alone": 0.23,
    "TNF alone": 0.25,
    "TNF + SMAC mimetic": 0.32,
    "TSZ": 1.00,
    "TSZ + Nec-1s": 0.40,
    "TSZ + GSK'872": 0.35,
}

def percent_cytotoxicity(a490):
    return (a490 - spont) / (maxlys - spont) * 100

for name, a490 in samples.items():
    print(f"{name:<20} A490 = {a490:.2f}  cytotoxicity = {percent_cytotoxicity(a490):5.1f}%")
```

**Output** (expected, calculated by hand from the formula, not executed):

```plaintext
zVAD alone           A490 = 0.23  cytotoxicity =   1.9%
TNF alone            A490 = 0.25  cytotoxicity =   3.1%
TNF + SMAC mimetic   A490 = 0.32  cytotoxicity =   7.5%
TSZ                  A490 = 1.00  cytotoxicity =  50.0%
TSZ + Nec-1s         A490 = 0.40  cytotoxicity =  12.5%
TSZ + GSK'872        A490 = 0.35  cytotoxicity =   9.4%
```

**Interpretation:** Only the full TSZ condition causes substantial lysis, and both a RIPK1 inhibitor and a RIPK3 inhibitor largely rescue it, consistent with necroptosis.

#### Decision Workflow for Classifying Lytic Death

This is a heuristic starting point and not a definitive classifier.

```mermaid
flowchart TD
    A["Cells show membrane permeability and lytic morphology"] --> B{"Rescued by pan-caspase inhibitor?"}
    B -->|"Yes"| C["Caspase-dependent: consider apoptosis with secondary necrosis or pyroptosis"]
    B -->|"No or sensitized"| D{"Rescued by RIPK1/RIPK3 inhibitor or MLKL knockout?"}
    D -->|"Yes"| E["Consistent with necroptosis"]
    D -->|"No"| F{"Rescued by ferrostatin-1 or iron chelation?"}
    F -->|"Yes"| G["Consistent with ferroptosis"]
    F -->|"No"| H{"Rescued by PARP inhibitor or cyclophilin D inhibitor?"}
    H -->|"Yes"| I["Consider parthanatos or MPT-driven necrosis"]
    H -->|"No"| J["Consider accidental necrosis or other mechanisms"]
```

### Therapeutic Perspectives

- **Inhibition** of RIPK1, RIPK3, or MLKL is being explored for inflammatory, ischemic, and neurodegenerative diseases. Clinical RIPK1 inhibitors (for example GSK2982772, DNL747) have been reported in trials; consult current trial registries for status and results.
- **Activation** of necroptosis in cancer is explored as a way to bypass apoptosis resistance and to promote immunogenic death. Because RIPK3 is often silenced in tumors, restoring its expression (for example with hypomethylating agents) is a proposed strategy.
- Because necroptosis is dispensable for normal mouse development, inhibition may have a favorable safety margin in principle, but long-term effects in humans are not established.

### Open Questions

- The exact biophysical mechanism by which oligomerized MLKL permeabilizes membranes
- Which effector proteins besides MLKL contribute to rupture
- The relative importance of necroptosis versus other regulated necrosis in specific human diseases
- How sublethal MLKL signaling shapes immunity
- Validation and specificity of necroptosis biomarkers in patient tissue

### Checkpoints

Before moving on, you should be able to answer these without looking back. If not, revisit the named prerequisite.

1. Why does ATP depletion lead to cell swelling? *(prerequisite: ion gradients and pumps)*
2. Name the three nuclear changes seen in necrosis and describe each in one phrase.
3. What distinguishes accidental cell death from regulated cell death according to the NCCD framework?
4. What is the function of the RHIM domain?
5. Why does adding zVAD-fmk to TNF-treated cells sometimes increase lytic death?
6. Which phosphorylation event directly activates MLKL, and which kinase performs it?
7. A cell line shows no response to TSZ. Name one likely explanation and a way to test it.

**Answer key:**

1. Pumps stop, Na⁺ and water enter, and Ca²⁺ rises.
2. Pyknosis (shrunken, dense nucleus), karyorrhexis (fragmentation), karyolysis (fading by DNA digestion).
3. ACD is an uncontrollable collapse from severe insult; RCD depends on defined molecular machinery and can be modulated.
4. It mediates amyloid-like oligomerization of RIPK1, RIPK3, ZBP1, and TRIF.
5. It blocks caspase-8, removing the brake on necrosome assembly.
6. RIPK3 phosphorylates the MLKL pseudokinase domain (human T357/S358).
7. The line may lack RIPK3 (epigenetic silencing); test by western blot or by re-expressing RIPK3.

### Summary

**Key Points**

- Necrosis is a lytic death pattern marked by swelling and membrane rupture; it can be accidental (energy failure, toxins, trauma) or regulated.
- Necroptosis is regulated necrosis executed by RIPK3 and MLKL, typically initiated through RIPK1 when caspase-8 activity is blocked or absent.
- Caspase-8 with cFLIP is the key brake; deleting it in mice is lethal unless RIPK3 or MLKL is also deleted.
- MLKL phosphorylation, oligomerization, and membrane binding cause rupture, though the exact physical mechanism is debated.
- Necroptosis is immunogenic because it releases DAMPs, and it contributes to antiviral defense and to several inflammatory and ischemic diseases.
- Proving necroptosis requires pathway evidence (RIPK1, RIPK3, or MLKL dependence), not morphology alone.
- Behavior varies by species, cell type, and stimulus, so conclusions should be validated in the system of interest.

**Conclusion**

Necrosis and necroptosis share a common endpoint, plasma membrane failure and inflammatory release of cell contents, but they differ in origin. Accidental necrosis follows overwhelming injury and energy collapse. Necroptosis follows a specific kinase-driven program that serves as a backup host defense when apoptosis is blocked. Distinguishing them relies on mechanistic tests such as caspase independence, pathway-specific inhibitors, and genetic evidence, plus phospho-marker detection.

**Related Topics**

- Apoptosis: intrinsic and extrinsic pathways, caspase cascades
- Pyroptosis: inflammasomes and gasdermin pores
- Ferroptosis: lipid peroxidation and GPX4
- Parthanatos and mitochondrial permeability transition
- PANoptosis and the ZBP1 PANoptosome
- Efferocytosis and clearance of dying cells
- Damage-associated molecular patterns and sterile inflammation
- Ischemia-reperfusion injury
- TNF receptor signaling and ubiquitin regulation (LUBAC, cIAPs)
- Immunogenic cell death in cancer therapy
- RIPK1 inhibitors and clinical translation