## G Protein Coupled Receptors


### Overview and Core Concepts

**G protein-coupled receptors (GPCRs)** are the largest family of membrane receptors in eukaryotes. They detect extracellular signals and transmit them to the cell interior by activating heterotrimeric G proteins and, in parallel, other effectors such as arrestins. The human genome encodes roughly 800 GPCRs, and about 35% of approved drugs act on them (estimates vary by source and counting method).

Key terms:

- **GPCR (seven-transmembrane receptor, 7TM receptor):** a membrane protein with seven α-helical transmembrane segments, an extracellular N-terminus, and an intracellular C-terminus.
- **Heterotrimeric G protein:** a signal transducer composed of Gα, Gβ, and Gγ subunits. Gα binds and hydrolyzes guanine nucleotides (GDP/GTP).
- **Effector:** an enzyme or ion channel regulated by activated G protein subunits, such as adenylyl cyclase or phospholipase C-β.
- **Second messenger:** a small intracellular molecule generated or released after effector activation, such as cAMP, IP₃, DAG, or Ca²⁺.
- **GEF (guanine nucleotide exchange factor):** a protein that promotes GDP release so GTP can bind. The activated GPCR acts as the GEF for its G protein.
- **GAP (GTPase-activating protein):** a protein that accelerates GTP hydrolysis. Regulators of G protein signaling (RGS proteins) are GAPs for Gα.

**Key Points**

- GPCRs detect an exceptionally diverse set of stimuli: photons, odorants, tastants, ions, amines, lipids, peptides, and large glycoprotein hormones.
- Signal amplification occurs at multiple levels. One activated receptor can activate many G proteins, and each effector produces many second-messenger molecules.
- Signaling is terminated by intrinsic GTPase activity, RGS proteins, receptor phosphorylation, arrestin binding, and second-messenger degradation.
- GPCRs signal through G proteins and through G protein-independent routes (notably β-arrestin scaffolding).

### Structure of GPCRs

#### Architecture

All GPCRs share a conserved seven-helix bundle (TM1 to TM7) connected by three extracellular loops (ECL1 to ECL3) and three intracellular loops (ICL1 to ICL3). Helix 8, an amphipathic helix running parallel to the membrane, follows TM7 in many receptors.

| Region | Features | Functional role |
| --- | --- | --- |
| **N-terminus** | Variable length, from short tails to large ligand-binding domains | Ligand recognition (especially in Class B, C, and adhesion receptors); often glycosylated |
| **TM bundle** | Seven α-helices | Houses the orthosteric binding pocket; undergoes rearrangement on activation |
| **Extracellular loops** | Variable | Contribute to ligand selectivity and access; ECL2 often forms a disulfide bond with TM3 |
| **Intracellular loops** | ICL2 and ICL3 especially | Contact G proteins and arrestins; ICL3 is long and variable in many receptors |
| **C-terminus** | Serine/threonine-rich in many receptors | Phosphorylation sites by GRKs that recruit arrestin |

#### Conserved Motifs

Several microswitches are conserved in Class A receptors and mark the activation pathway. Residue numbering below follows the Ballesteros-Weinstein scheme where relevant.

| Motif | Location | Role |
| --- | --- | --- |
| **DRY (E/DRY)** | End of TM3 | Ionic lock stabilizing the inactive state; arginine contacts the G protein in the active state |
| **NPxxY** | TM7 | Rearranges during activation and participates in the water-mediated hydrogen-bond network |
| **CWxP** | TM6 | "Toggle switch" region linking ligand binding to TM6 movement |
| **PIF** | TM3, TM5, TM6 | Core triad transmitting conformational change from the ligand pocket to the cytoplasmic side |
| **Sodium-binding site** | Pocket in the helical core (D2.50) | Allosteric Na⁺ site that stabilizes inactive states in many Class A receptors |

#### Structural Biology Milestones

- **Bacteriorhodopsin** provided an early seven-helix template, but it is not a GPCR and does not couple to G proteins.
- **Bovine rhodopsin** (2000) was the first GPCR crystal structure.
- **β₂-adrenergic receptor** (2007) was the first structure of a ligand-activated GPCR.
- The **β₂AR-Gs complex** (2011) captured the receptor with its G protein, showing a large outward movement of TM6 on the cytoplasmic side.
- **Cryo-EM** has since produced hundreds of GPCR-G protein and GPCR-arrestin complexes, enabling analysis of ligand-specific active states.

The 2012 Nobel Prize in Chemistry recognized work on GPCRs (Lefkowitz and Kobilka).

### Classification of GPCRs

Two systems are common: the **A-F system** (all species) and the **GRAFS system** (human receptors).

| GRAFS class | A-F equivalent | Approximate human members | Features | Examples |
| --- | --- | --- | --- | --- |
| **Rhodopsin (Class A)** | A | ~700 including olfactory receptors | Short N-terminus; ligand binds within the TM bundle; the largest family | β-adrenergic, muscarinic, opioid, rhodopsin, dopamine receptors |
| **Secretin (Class B1)** | B | ~15 | Large extracellular hormone-binding domain; peptide hormone ligands | Glucagon, GLP-1, PTH, calcitonin, CRF receptors |
| **Adhesion (Class B2)** | B | ~30 | Very long N-terminus with adhesion motifs; autoproteolytic GAIN domain | CD97, latrophilins |
| **Glutamate (Class C)** | C | ~22 | Large Venus flytrap domain; obligate dimers | mGluRs, GABA-B, calcium-sensing receptor, taste receptors T1R |
| **Frizzled/Taste2 (Class F)** | F | ~11 | Cysteine-rich domain; bind Wnt (Frizzled); signals via Dishevelled and other effectors | Frizzled 1-10, Smoothened |

Counts are approximate and depend on the classification scheme and genome annotation.

### Heterotrimeric G Proteins

#### Subunit Composition

- **Gα:** contains a Ras-like GTPase domain and a helical domain. It binds GDP in the resting state and GTP when active. Gα is membrane-anchored by lipid modifications (N-myristoylation or palmitoylation, depending on the family).
- **Gβγ:** a tightly associated dimer. Gβ has a seven-bladed propeller structure, and Gγ is prenylated, anchoring the complex to the membrane. Humans have 5 Gβ and 12 Gγ genes.

#### Gα Families

| Family | Representative members | Main effector(s) | Main second messenger(s) | Toxin sensitivity |
| --- | --- | --- | --- | --- |
| **Gαs** | Gαs, Gαolf | Stimulates adenylyl cyclase | ↑ cAMP | Cholera toxin (ADP-ribosylation locks Gαs in the active state) |
| **Gαi/o** | Gαi1-3, Gαo, Gαt (transducin), Gαz | Inhibits adenylyl cyclase (most); Gβγ activates GIRK channels and inhibits Ca²⁺ channels; transducin activates PDE6 | ↓ cAMP; ↓ cGMP (transducin) | Pertussis toxin (ADP-ribosylation uncouples Gαi/o from receptors; Gαz is insensitive) |
| **Gαq/11** | Gαq, Gα11, Gα14, Gα15/16 | Activates phospholipase C-β | ↑ IP₃, DAG, Ca²⁺ | Insensitive to cholera and pertussis toxin; inhibited by YM-254890 and FR900359 (research tools) |
| **Gα12/13** | Gα12, Gα13 | Activates RhoGEFs (p115-RhoGEF, LARG, PDZ-RhoGEF) | Rho activation | Insensitive to both toxins |

### The G Protein Activation Cycle

```mermaid
flowchart TD
    A["Inactive: Gα-GDP bound to Gβγ, receptor unliganded"] --> B["Ligand binds receptor; receptor adopts active conformation"]
    B --> C["Receptor acts as GEF: GDP released from Gα"]
    C --> D["Nucleotide-free complex; GTP (high cellular concentration) binds Gα"]
    D --> E["Gα-GTP and Gβγ dissociate or rearrange from receptor and each other"]
    E --> F["Gα-GTP and Gβγ each regulate effectors"]
    F --> G["Gα intrinsic GTPase hydrolyzes GTP to GDP (accelerated by RGS)"]
    G --> H["Gα-GDP reassociates with Gβγ"]
    H --> A
```

#### Step-by-Step Mechanism

1. **Resting state:** the G protein is a Gα(GDP)βγ heterotrimer, and the receptor may be pre-coupled or collide with it by lateral diffusion.
2. **Agonist binding:** the ligand stabilizes the active receptor conformation. Intracellular ends of TM5 and TM6 move outward, opening a cavity.
3. **Nucleotide exchange:** the C-terminal α5 helix of Gα inserts into this cavity. This disrupts the GDP pocket, and GDP is released. Cellular GTP (about 10-fold higher than GDP) then binds.
4. **Activation:** GTP binding changes the switch regions of Gα and reduces its affinity for both the receptor and Gβγ. The subunits dissociate or rearrange (some evidence suggests subunit rearrangement without full dissociation in certain systems).
5. **Effector regulation:** both Gα-GTP and free Gβγ interact with downstream effectors.
6. **Termination:** Gα hydrolyzes GTP to GDP (a slow process with a rate on the order of seconds to tens of seconds for isolated Gα). RGS proteins can accelerate it by orders of magnitude. Gα-GDP then rebinds Gβγ.

### Major Signaling Pathways

#### Gs-cAMP-PKA Pathway

Adenylyl cyclase (AC) converts ATP to cAMP:

$$\text{ATP} \xrightarrow{\text{AC}} \text{cAMP} + \text{PP}_i$$

Phosphodiesterases (PDEs) degrade cAMP to 5'-AMP, terminating the signal.

- cAMP binds the regulatory subunits of **protein kinase A (PKA)**, releasing the catalytic subunits.
- PKA phosphorylates targets including metabolic enzymes, ion channels, and the transcription factor **CREB** at Ser133.
- Other cAMP effectors include **EPAC** (a GEF for Rap) and **HCN and cyclic nucleotide-gated channels**.
- Example: epinephrine acting on β-adrenergic receptors in liver and muscle activates PKA, which phosphorylates phosphorylase kinase, promoting glycogen breakdown.

#### Gi/o Pathway

- Gαi inhibits most AC isoforms, decreasing cAMP.
- Free Gβγ activates **G protein-gated inwardly rectifying K⁺ (GIRK) channels**, causing hyperpolarization (for example, muscarinic M2 receptors slowing the heart).
- Gβγ also inhibits N-type and P/Q-type voltage-gated Ca²⁺ channels, reducing neurotransmitter release.
- In photoreceptors, transducin (Gαt) activates cGMP phosphodiesterase (PDE6), lowering cGMP and closing cGMP-gated channels.

#### Gq/11-PLC-IP₃/DAG Pathway

Phospholipase C-β (PLC-β) cleaves **phosphatidylinositol 4,5-bisphosphate (PIP₂)**:

$$\text{PIP}_2 \xrightarrow{\text{PLC-}\beta} \text{IP}_3 + \text{DAG}$$

- **IP₃** binds IP₃ receptors on the endoplasmic reticulum, releasing stored Ca²⁺ into the cytosol.
- **DAG** remains in the membrane and, with Ca²⁺, activates **protein kinase C (PKC)** isoforms.
- Ca²⁺ binds **calmodulin** and activates CaMKs, calcineurin, and other targets.
- Store depletion triggers store-operated Ca²⁺ entry (STIM-Orai).

#### G12/13-Rho Pathway

- Gα12/13 activate RhoGEFs, which load RhoA with GTP.
- Active RhoA stimulates ROCK (Rho kinase), regulating actin cytoskeleton, contractility, and gene expression (such as through SRF).

#### Gβγ Signaling

Free Gβγ regulates GIRK and Ca²⁺ channels, certain AC and PLC-β isoforms, PI3Kγ, and GRKs (which are recruited to the membrane by Gβγ).

#### Pathway Summary

| Pathway | Effector | Second messenger | Downstream kinase/target | Example receptor |
| --- | --- | --- | --- | --- |
| Gs | Adenylyl cyclase (↑) | ↑ cAMP | PKA, EPAC | β₁/β₂-adrenergic, glucagon, V2 vasopressin |
| Gi/o | Adenylyl cyclase (↓), GIRK, Ca²⁺ channels | ↓ cAMP | PKA (reduced) | M2 muscarinic, α₂-adrenergic, μ-opioid, D2 dopamine |
| Gq/11 | PLC-β | IP₃, DAG, Ca²⁺ | PKC, CaMK, calcineurin | M1/M3 muscarinic, α₁-adrenergic, H1 histamine, AT1 |
| G12/13 | RhoGEF | Active RhoA | ROCK | Thrombin (PAR1), LPA, S1P receptors |

### Signal Amplification and Kinetics

Amplification can be written schematically for a cascade with gains $g_1, g_2, \ldots, g_n$ at each step:

$$A_{total} = \prod_{i=1}^{n} g_i$$

In rod photoreceptors, one activated rhodopsin can activate on the order of hundreds of transducin molecules. Each activated PDE6 then hydrolyzes cGMP at very high rates. These figures are approximate and depend on species and conditions.

Typical timescales (approximate):

| Event | Timescale |
| --- | --- |
| Ligand binding | Microseconds to seconds (depends on ligand) |
| Receptor activation and G protein activation | Milliseconds to seconds |
| Second-messenger rise (cAMP, IP₃, Ca²⁺) | Seconds |
| Gene transcription through CREB | Minutes to hours |
| Desensitization (GRK/arrestin) | Seconds to minutes |
| Internalization | Minutes |

### Termination, Desensitization, and Trafficking

#### Mechanisms

- **Intrinsic GTPase activity** of Gα.
- **RGS proteins** accelerate GTP hydrolysis (GAP activity).
- **Second-messenger degradation:** PDEs for cAMP and cGMP; IP₃ phosphatases and kinases; Ca²⁺ pumps (SERCA, PMCA) and exchangers.
- **Homologous desensitization:** G protein-coupled receptor kinases (GRKs 1-7) phosphorylate agonist-occupied receptors. This promotes high-affinity binding of **β-arrestins**, which sterically block G protein coupling.
- **Heterologous desensitization:** second-messenger-dependent kinases (PKA, PKC) phosphorylate receptors regardless of agonist occupancy, reducing responsiveness to other agonists.
- **Internalization:** β-arrestins act as adaptors linking receptors to **clathrin and AP2**, driving endocytosis. Receptors are then either recycled to the surface (resensitization) or sent to lysosomes for degradation (down-regulation).

#### β-Arrestin Signaling

β-arrestins also act as scaffolds that recruit signaling proteins such as Src, ERK1/2, and JNK3. Some reports describe sustained signaling from internalized receptors in endosomes. [Inference] The relative contribution of arrestin-scaffolded versus G protein-dependent signaling to ERK activation is context-dependent and still debated.

### Ligand Pharmacology at GPCRs

Ligands may be:

- **Full agonists, partial agonists, neutral antagonists, and inverse agonists** (see two-state and ternary complex models).
- **Allosteric modulators (PAMs, NAMs):** bind topographically distinct sites. Examples include cinacalcet (PAM at the calcium-sensing receptor) and maraviroc (a CCR5 allosteric antagonist).
- **Biased agonists:** stabilize receptor conformations that favor one pathway (for example G protein versus β-arrestin). Bias is quantified relative to a reference agonist using methods such as the operational model. Therapeutic benefit of bias is under active investigation, and its clinical importance remains an open question.

#### Constitutive Activity

Many GPCRs show agonist-independent basal activity. Inverse agonists reduce it, whereas neutral antagonists do not alter it.

#### Oligomerization

GPCRs can form homodimers and heterodimers. Class C receptors are obligate dimers (for example GABA-B requires GABA-B1 and GABA-B2). For Class A receptors, the extent and functional importance of dimerization remains debated and may depend on receptor type and expression level.

### Representative Receptors and Physiology

| Receptor | Ligand | G protein | Physiological role |
| --- | --- | --- | --- |
| **Rhodopsin** | Photon (11-cis-retinal to all-trans-retinal) | Gt (Gαt) | Phototransduction in rods |
| **β₁-adrenergic** | Epinephrine, norepinephrine | Gs | Increases heart rate and contractility |
| **β₂-adrenergic** | Epinephrine | Gs | Bronchodilation, vasodilation |
| **α₁-adrenergic** | Norepinephrine | Gq | Vasoconstriction |
| **α₂-adrenergic** | Norepinephrine | Gi | Inhibits transmitter release |
| **M2 muscarinic** | Acetylcholine | Gi/o | Slows heart rate (vagal effect) |
| **M3 muscarinic** | Acetylcholine | Gq | Smooth muscle contraction, glandular secretion |
| **μ-opioid** | Endorphins, morphine | Gi/o | Analgesia, respiratory depression |
| **D1 and D2 dopamine** | Dopamine | Gs (D1-like), Gi (D2-like) | Reward, motor control |
| **5-HT receptors** | Serotonin | Gs, Gi, or Gq depending on subtype (5-HT3 is a ligand-gated channel, not a GPCR) | Mood, gut motility, vasoconstriction |
| **H1 histamine** | Histamine | Gq | Allergic response |
| **GLP-1 receptor** | GLP-1 | Gs | Enhances glucose-dependent insulin secretion |
| **Olfactory receptors** | Odorants | Golf (Gαolf) | Smell |
| **Taste receptors (T1R, T2R)** | Sweet, umami, bitter compounds | Gustducin and related G proteins | Taste |
| **Calcium-sensing receptor** | Extracellular Ca²⁺ | Gq/11, Gi | Regulates parathyroid hormone secretion |

### Diagram: GPCR Signaling Cascade

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" width="900" height="460" role="img">
<title>G Protein Coupled Receptors (svg_diagram)</title>
<rect width="900" height="460" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">GPCR Signaling Cascade (svg_diagram)</text>
<text x="80" y="70" font-family="sans-serif" font-size="12" fill="#333333">Extracellular</text>
<rect x="40" y="180" width="820" height="30" fill="#e8e8e8" stroke="#666666" stroke-width="2" />
<text x="780" y="200" font-family="sans-serif" font-size="12" fill="#111111">Plasma membrane</text>
<text x="80" y="440" font-family="sans-serif" font-size="12" fill="#333333">Cytosol</text>
<circle cx="150" cy="110" r="18" fill="#ffd9a0" stroke="#8a5a00" stroke-width="2" />
<text x="150" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">L</text>
<rect x="120" y="150" width="80" height="90" rx="12" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<text x="160" y="198" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">GPCR</text>
<text x="160" y="214" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">(7TM)</text>
<line x1="150" y1="130" x2="155" y2="148" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<rect x="220" y="250" width="70" height="40" rx="8" fill="#d9f2d9" stroke="#2f7a2f" stroke-width="2" />
<text x="255" y="268" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Gα-GDP</text>
<text x="255" y="282" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">+ Gβγ</text>
<line x1="205" y1="225" x2="225" y2="250" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<text x="320" y="275" font-family="sans-serif" font-size="11" fill="#333333">GDP to GTP exchange</text>
<line x1="295" y1="270" x2="395" y2="270" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<rect x="400" y="240" width="90" height="40" rx="8" fill="#b6e6b6" stroke="#2f7a2f" stroke-width="2" />
<text x="445" y="264" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Gα-GTP</text>
<rect x="400" y="295" width="90" height="30" rx="8" fill="#e0d6f5" stroke="#5b3ea8" stroke-width="2" />
<text x="445" y="315" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Gβγ</text>
<rect x="540" y="150" width="130" height="50" rx="8" fill="#fff0b3" stroke="#997a00" stroke-width="2" />
<text x="605" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Adenylyl cyclase</text>
<text x="605" y="186" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">(Gs ↑ / Gi ↓)</text>
<rect x="700" y="150" width="130" height="50" rx="8" fill="#fff0b3" stroke="#997a00" stroke-width="2" />
<text x="765" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">PLC-β</text>
<text x="765" y="186" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">(Gq)</text>
<line x1="490" y1="258" x2="560" y2="205" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<line x1="490" y1="262" x2="720" y2="205" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<rect x="540" y="330" width="130" height="40" rx="8" fill="#ffd6d6" stroke="#a02020" stroke-width="2" />
<text x="605" y="355" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">cAMP → PKA</text>
<rect x="700" y="330" width="150" height="40" rx="8" fill="#ffd6d6" stroke="#a02020" stroke-width="2" />
<text x="775" y="355" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">IP3 / DAG → Ca2+, PKC</text>
<line x1="605" y1="250" x2="605" y2="328" stroke="#333333" stroke-width="2" marker-end="url(#g1)" stroke-dasharray="5 3" />
<line x1="775" y1="250" x2="775" y2="328" stroke="#333333" stroke-width="2" marker-end="url(#g1)" stroke-dasharray="5 3" />
<text x="450" y="415" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Schematic: Gα-GTP and Gβγ regulate effectors; termination by GTP hydrolysis, RGS proteins, GRK/arrestin</text>
</svg>

### Experimental Methods

| Method | Measures | Principle |
| --- | --- | --- |
| **Radioligand binding** | Affinity ($K_d$, $K_i$), receptor density ($B_{max}$) | Labeled ligand binding to membranes or cells |
| **[³⁵S]GTPγS binding** | G protein activation | Non-hydrolyzable GTP analog accumulates on Gα after receptor activation |
| **cAMP assays (HTRF, GloSensor, ELISA)** | Gs and Gi signaling | Detect cAMP accumulation or inhibition (Gi assays commonly use forskolin to raise baseline cAMP) |
| **Calcium imaging (Fluo-4, Fura-2, aequorin)** | Gq signaling | Fluorescent or luminescent Ca²⁺ readout |
| **IP-One / IP₁ accumulation** | Gq signaling | Lithium blocks IP₁ degradation, allowing accumulation |
| **BRET/FRET biosensors** | G protein activation, arrestin recruitment, conformational change | Energy transfer between tagged partners |
| **β-arrestin recruitment (PathHunter, Tango)** | Arrestin coupling | Enzyme complementation or transcriptional reporter |
| **SRE/CRE/NFAT reporter assays** | Pathway activity | Reporter gene expression downstream of specific pathways |
| **X-ray crystallography, cryo-EM** | Structure | Atomic models of receptor-ligand and receptor-transducer complexes |
| **Deep mutational scanning, MD simulation** | Structure-function relationships | Variant effect mapping and conformational dynamics |

#### Example: Quantifying a Dose-Response

**Example**

The following Python script fits a four-parameter logistic (Hill) model to simulated cAMP assay data for a Gs-coupled receptor agonist. Parameter values are illustrative.

```python
import numpy as np
from scipy.optimize import curve_fit

rng = np.random.default_rng(seed=7)

def hill(logc, bottom, top, logec50, n):
    return bottom + (top - bottom) / (1 + 10 ** ((logec50 - logc) * n))

# Agonist concentrations, 10 pM to 10 uM (log10 M)
logc = np.linspace(-11, -5, 13)

# True (illustrative) parameters
true = dict(bottom=5.0, top=100.0, logec50=-8.0, n=1.0)
y_true = hill(logc, **true)
y_obs = y_true + rng.normal(0, 3, size=logc.size)

popt, pcov = curve_fit(hill, logc, y_obs, p0=[0, 100, -8, 1])
bottom, top, logec50, n = popt
print(f"Bottom   = {bottom:.1f}")
print(f"Top      = {top:.1f}")
print(f"pEC50    = {-logec50:.2f}")
print(f"EC50     = {10**logec50 * 1e9:.2f} nM")
print(f"Hill n   = {n:.2f}")
```

**Output**

Exact values vary with the random noise and library version. A typical run is close to:

```text
Bottom   = ~5
Top      = ~100
pEC50    = ~8.0
EC50     = ~10 nM
Hill n   = ~1.0
```

The fitted $EC_{50}$ should lie near 10 nM, consistent with the simulated $\text{pEC}_{50} = 8.0$. A Hill slope near 1 is typical of simple, non-cooperative receptor-response coupling.

### Clinical and Pharmacological Relevance

- **Therapeutic targets:** GPCRs are targets for beta blockers (β₁-adrenergic antagonists), antihistamines (H1 antagonists), opioid analgesics, antipsychotics (D2 antagonists and partial agonists), angiotensin receptor blockers (AT1 antagonists), GLP-1 receptor agonists (type 2 diabetes and obesity), triptans (5-HT1B/1D agonists), and many others.
- **Loss-of-function and gain-of-function mutations:** examples include nephrogenic diabetes insipidus (V2 receptor loss of function), retinitis pigmentosa (rhodopsin mutations, many causing misfolding), familial hypocalciuric hypercalcemia (CaSR inactivating mutations), and precocious puberty (activating LH receptor mutations).
- **Autoantibodies:** in Graves disease, stimulating antibodies activate the TSH receptor.
- **Toxin-mediated disease:** cholera toxin permanently activates Gαs in intestinal epithelium, causing severe secretory diarrhea. Pertussis toxin uncouples Gαi/o from receptors.
- **Oncogenic G proteins:** activating mutations in GNAS (Gαs), GNAQ and GNA11 (Gαq/11, common in uveal melanoma) are well-documented drivers in specific tumor types.
- **Drug discovery trends:** structure-based design, allosteric modulators, biased ligands, and targeting of orphan GPCRs (receptors with no identified endogenous ligand).
- **Safety considerations:** off-target GPCR activity (for example 5-HT2B agonism and cardiac valvulopathy) is a recognized liability screened for during drug development.

### Common Misconceptions

- **"GPCRs always signal through G proteins."** Many also signal through arrestins and other partners, and some receptors show strong G protein-independent signaling.
- **"G protein subunits must fully dissociate."** Dissociation is the textbook model, but some evidence supports rearrangement without complete separation in certain systems.
- **"Only Gα is the active signaling component."** Gβγ regulates numerous effectors directly.
- **"One GPCR couples to one G protein."** Many receptors couple promiscuously to several G protein families, with preferences that can vary by cell type, ligand, and expression level.
- **"GPCRs are all alike in structure."** The seven-helix core is conserved, but ligand-binding regions, activation mechanisms, and dimerization requirements differ widely among classes.
- **"Receptor desensitization is the same as degradation."** Desensitization is functional uncoupling, whereas down-regulation involves reduced receptor number.

**Conclusion**

G protein-coupled receptors are seven-transmembrane proteins that convert diverse extracellular stimuli into intracellular signals by activating heterotrimeric G proteins (Gs, Gi/o, Gq/11, G12/13) and arrestin-dependent pathways. Ligand binding triggers outward movement of TM6, which opens a cavity on the cytoplasmic face that allows GDP-GTP exchange on Gα. Gα-GTP and Gβγ then regulate effectors such as adenylyl cyclase, phospholipase C-β, RhoGEFs, and ion channels, producing second messengers that are amplified across the cascade. Signals are terminated by GTP hydrolysis, RGS proteins, GRK-mediated phosphorylation, β-arrestin binding, and second-messenger degradation. Because GPCRs regulate nearly every physiological process, they remain central targets of drug discovery, and ongoing structural and pharmacological advances (cryo-EM, allosteric modulators, and biased signaling) continue to expand the opportunities for therapeutic intervention.

**Related Topics**

- Heterotrimeric G protein structure and Gα switch regions
- Second messengers: cAMP, cGMP, IP₃, DAG, and calcium signaling
- Protein kinase A, protein kinase C, and CaM kinase signaling
- β-arrestin function, receptor endocytosis, and trafficking
- RGS proteins and regulation of G protein signaling
- Phototransduction, olfaction, and taste signaling
- Biased agonism and allosteric modulation of GPCRs
- GPCR structural biology: X-ray crystallography and cryo-EM
- Orphan GPCRs and drug discovery
- Receptor tyrosine kinase signaling and crosstalk with GPCRs