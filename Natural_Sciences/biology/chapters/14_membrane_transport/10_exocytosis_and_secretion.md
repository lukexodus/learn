## Exocytosis and Secretion


### Overview

Exocytosis is the process by which a membrane-bound vesicle fuses with the plasma membrane, releasing its luminal contents into the extracellular space and incorporating the vesicle membrane (lipids and membrane proteins) into the cell surface. It is the counterpart of endocytosis and completes the trafficking cycle that balances plasma membrane area and composition.

**Secretion** is the broader physiological outcome: the regulated or constitutive release of proteins, peptides, neurotransmitters, hormones, enzymes, extracellular matrix components, and lipids. Exocytosis underlies neurotransmission, endocrine signaling, digestive enzyme release, immune effector function (cytokines, cytotoxic granules, histamine), wound repair, cell migration, cytokinesis, and delivery of transporters and receptors to the cell surface.

**Key Points**

- Exocytosis is executed by a conserved **SNARE-SM-tethering** machinery that couples vesicle docking, priming, and membrane fusion.
- Secretion occurs through **constitutive** (continuous, unregulated) and **regulated** (stimulus-triggered, usually Ca²⁺-dependent) pathways.
- Cargo is synthesized in the ER, modified in the Golgi, sorted at the trans-Golgi network (TGN), and delivered to the plasma membrane in transport carriers or secretory granules.
- Not all secretion proceeds through the classical ER-Golgi route; **unconventional protein secretion** pathways exist for cargo lacking signal peptides.

---

### The Secretory Pathway

The classical route for soluble secreted proteins and membrane proteins follows sequential compartments:

```mermaid
flowchart LR
    A[Ribosome + SRP: signal peptide] --> B[Rough ER: translocation, folding, N-glycosylation]
    B -->|COPII vesicles| C[ERGIC]
    C --> D[cis-Golgi]
    D --> E[medial-Golgi]
    E --> F[trans-Golgi / TGN]
    F -->|Constitutive carriers| G[Plasma membrane]
    F -->|Immature secretory granule| H[Mature secretory granule]
    H -->|Ca2+ stimulus| G
    C -.->|COPI retrograde| B
    D -.->|COPI retrograde| C
```

#### Stages

1. **Targeting and translocation**: An N-terminal signal peptide is recognized by the signal recognition particle (SRP); the ribosome-nascent chain complex docks at the Sec61 translocon, and the polypeptide enters the ER lumen (co-translationally in most cases).
2. **ER processing**: signal peptidase cleavage, N-linked glycosylation (oligosaccharyltransferase), disulfide bond formation (PDI family), and folding assisted by chaperones (BiP/GRP78, calnexin/calreticulin). Misfolded proteins are retained and can be retrotranslocated for ER-associated degradation (ERAD).
3. **ER export**: Correctly folded cargo is packaged into **COPII-coated vesicles** at ER exit sites (Sar1 GTPase, Sec23/24 cargo adaptor, Sec13/31 outer coat).
4. **ERGIC and Golgi transit**: Cargo moves through the ER-Golgi intermediate compartment and Golgi stacks (by cisternal maturation and/or vesicular transport, which remain debated for different cargo classes). **COPI vesicles** (Arf1, coatomer) retrieve resident ER and Golgi proteins (for example, KDEL-bearing proteins via the KDEL receptor).
5. **Golgi modification**: glycan trimming and elaboration, sulfation, proteolytic processing (for example, furin/PC1/3-mediated prohormone cleavage), and **mannose-6-phosphate** tagging of lysosomal enzymes.
6. **TGN sorting**: cargo is sorted into constitutive carriers, secretory granules, lysosome-directed vesicles, or endosome-directed carriers. Sorting to different plasma membrane domains occurs in polarized cells (apical vs. basolateral).

---

### Constitutive vs. Regulated Secretion

| Feature | Constitutive secretion | Regulated secretion |
| --- | --- | --- |
| Trigger | None; continuous | External stimulus (typically Ca²⁺ rise) |
| Storage | Minimal; carriers fuse soon after formation | Cargo stored in secretory granules/vesicles |
| Cargo examples | Extracellular matrix proteins (collagen), serum proteins (albumin), membrane proteins | Insulin, digestive zymogens, neurotransmitters, neuropeptides, histamine |
| Cell types | All cells | Neurons, endocrine, exocrine, mast cells, platelets, etc. |
| Cargo concentration | No | Yes: granules concentrate and condense content |
| Sorting mechanism | Default pathway (bulk flow, with signals for polarized targeting) | Requires sorting signals and cargo aggregation at the TGN |
| Speed of release | Slow, steady | Fast (ms to seconds after stimulus) |

#### Sorting into Regulated Granules

- **Sorting-for-entry model**: cargo aggregates in the mildly acidic (pH ~6.0 to 6.5), Ca²⁺-rich TGN, and interacts with membrane-associated sorting receptors or lipid microdomains (for example, chromogranins A/B, secretogranin II, carboxypeptidase E for peptide hormones).
- **Sorting-by-retention**: non-granule cargo is removed from immature granules by clathrin-AP1-dependent budding during maturation.
- **Granule maturation**: immature granules acidify (V-ATPase), undergo prohormone convertase activity, condense contents, and become competent for stimulus-triggered fusion.

**Example: Insulin biosynthesis and secretion**

1. Preproinsulin is translocated into the ER; signal peptide cleavage yields proinsulin.
2. Proinsulin folds with three disulfide bonds and travels to the Golgi.
3. In immature granules, PC1/3 and PC2 cleave proinsulin; carboxypeptidase E trims basic residues, generating insulin and C-peptide.
4. Zn²⁺-dependent crystallization of insulin hexamers occurs in mature granules (ZnT8 transports Zn²⁺).
5. Glucose stimulates β-cell metabolism, raising ATP/ADP, closing K_ATP channels, depolarizing the cell, opening voltage-gated Ca²⁺ channels, and triggering exocytosis of granules.

---

### Molecular Machinery of Vesicle Fusion

Vesicle exocytosis proceeds through sequential stages: **tethering, docking, priming, and fusion**.

```mermaid
flowchart TD
    A[Vesicle transport along cytoskeleton] --> B[Tethering: Rab GTPases, exocyst, long tethers]
    B --> C[Docking: close apposition to plasma membrane]
    C --> D[Priming: Munc13/Munc18 template SNARE assembly, partially zippered trans-SNARE complex]
    D --> E[Ca2+ influx: synaptotagmin binds Ca2+ and phospholipids]
    E --> F[Fusion pore opening: full SNARE zippering]
    F --> G{Pore fate}
    G --> H[Full collapse fusion]
    G --> I[Kiss-and-run transient fusion]
    H --> J[Vesicle membrane merges with plasma membrane, cargo released]
    I --> K[Pore closes, vesicle retrieved intact]
```

#### SNARE Proteins

SNAREs (Soluble N-ethylmaleimide-sensitive factor Attachment protein REceptors) supply the minimal fusion machinery. Cognate SNAREs on the vesicle (v-SNARE) and target membrane (t-SNARE) assemble into a parallel four-helix bundle.

| Location | Neuronal SNARE example | Helix contribution |
| --- | --- | --- |
| Vesicle membrane | **VAMP2 (synaptobrevin-2)** | R-SNARE (1 helix) |
| Plasma membrane | **Syntaxin-1A** | Qa-SNARE (1 helix) |
| Plasma membrane | **SNAP-25** | Qb and Qc (2 helices, palmitoylated linker) |

The bundle's central ionic "0-layer" contains one arginine (R) from the R-SNARE and three glutamines (Q) from the Q-SNAREs, giving the R/Q classification.

##### Zippering Model

SNARE assembly proceeds from the N-terminus toward the C-terminal membrane anchors, generating force that brings the two bilayers into close contact and drives hemifusion and pore opening. The energy released by complex formation (on the order of tens of $k_BT$ per SNARE complex; estimates vary between methods) offsets the energetic barrier to fusion:

$$\Delta G_{fusion} \approx \Delta G_{hydration} + \Delta G_{bending} + \Delta G_{stalk} \quad [\text{conceptual decomposition; values not universal}]$$

[Inference] Several SNARE complexes acting cooperatively (approximately 1 to 3 or more per fusion event at the synapse, depending on preparation and study) are thought to be sufficient for rapid fusion.

#### SNARE Regulators

| Protein | Function |
| --- | --- |
| **Munc18-1 (SM protein)** | Binds closed syntaxin; templates SNARE assembly |
| **Munc13-1** | MUN domain opens syntaxin and promotes priming; C1 and C2 domains respond to diacylglycerol (DAG) and Ca²⁺ |
| **Synaptotagmin-1** | Ca²⁺ sensor for fast synchronous release (two C2 domains bind Ca²⁺, phospholipids, and SNAREs) |
| **Complexin** | Clamps partially assembled SNARE complexes and facilitates Ca²⁺-triggered release |
| **RIM, RIM-BP, ELKS, Bassoon/Piccolo** | Active zone scaffolding; localize Ca²⁺ channels and vesicles |
| **NSF and α-SNAP** | ATPase disassembling cis-SNARE complexes after fusion, recycling SNAREs |
| **CAPS** | Priming factor in dense-core vesicle exocytosis |
| **Rabs (Rab3, Rab27) and effectors (Rabphilin, Granuphilin, Slp)** | Granule docking and tethering |
| **Exocyst complex (Sec3, Sec5, Sec6, Sec8, Sec10, Sec15, Exo70, Exo84)** | Tethers constitutive secretory vesicles at sites of polarized growth |

#### Fusion Pore

- The initial **fusion pore** is a nanometer-scale aqueous channel connecting vesicle lumen and extracellular space (initial conductance approximately 100 to 500 pS by electrophysiological measurement in chromaffin and mast cells).
- Pore expansion (full collapse) or closure (kiss-and-run) determines whether cargo is released fully and how membrane retrieval occurs.
- Pore behavior is influenced by SNARE transmembrane domains, synaptotagmin, lipid composition (cholesterol, PIP₂), and cargo/matrix properties (for example, granule matrix expansion, dense-core cargo retention).

---

### Calcium Triggering

#### Coupling of Ca²⁺ Entry to Release

- At fast synapses, voltage-gated Ca²⁺ channels (Cav2.1/2.2) sit within tens of nanometers of primed vesicles (**nanodomain coupling**). Release probability depends steeply on intracellular Ca²⁺:

$$P_r \propto [Ca^{2+}]^n, \quad n \approx 3 \text{ to } 5$$

where $n$ (cooperativity) reflects multiple Ca²⁺ ions binding synaptotagmin's C2 domains.

- Neuroendocrine cells may have more distant coupling (**microdomain** or bulk Ca²⁺), producing slower, more graded release.

#### Synaptotagmin Family

| Isoform | Roles |
| --- | --- |
| Syt1, Syt2, Syt9 | Fast synchronous release (Ca²⁺ affinity in the tens of μM range in the presence of phospholipids) |
| Syt7 | High-affinity Ca²⁺ sensor; asynchronous release and facilitation |
| Syt3, Syt5, Syt10 | Specialized functions in endocrine and neuroendocrine secretion (isoform roles vary by cell type) |

---

### Types and Modes of Exocytosis

| Mode | Description | Example |
| --- | --- | --- |
| **Constitutive exocytosis** | Continuous vesicle fusion, no stimulus | Collagen secretion by fibroblasts |
| **Regulated exocytosis** | Ca²⁺-triggered fusion of stored vesicles | Neurotransmitter release, insulin secretion |
| **Synaptic vesicle exocytosis** | Small clear vesicles (~40 nm) at active zones; ms latency | Neuromuscular junction, CNS synapses |
| **Dense-core vesicle exocytosis** | Larger (~100 to 300 nm) vesicles releasing neuropeptides and monoamines; slower kinetics | Chromaffin cells, peptidergic neurons |
| **Compound exocytosis** | Granule-to-granule fusion followed by release at the plasma membrane | Mast cells, pancreatic acinar cells, eosinophils |
| **Lysosomal (Ca²⁺-regulated) exocytosis** | Exocytosis of lysosomes for membrane repair | Plasma membrane repair (synaptotagmin-7, VAMP7) |
| **Kiss-and-run** | Transient fusion pore opening and closure | Neurons, endocrine cells (prevalence remains debated) |
| **Full-collapse fusion** | Vesicle membrane merges with the plasma membrane | Many secretory cell types |
| **Apocrine / holocrine secretion** | Release by membrane budding or cell disintegration (not vesicle fusion) | Mammary gland lipid secretion (apocrine), sebaceous glands (holocrine) |

Note: **Apocrine** and **holocrine** are histological descriptions of secretion modes that do not depend on canonical SNARE-mediated exocytosis; **merocrine** secretion is the standard exocytosis-based mode.

---

### Membrane Retrieval After Exocytosis

Exocytosis adds membrane area; cells must retrieve it to maintain size and composition. Pathways include:

- **Clathrin-mediated endocytosis** (dominant at many synapses and secretory cells).
- **Ultrafast endocytosis** (~50 to 100 ms in hippocampal synapses under physiological temperatures) via clathrin-independent, actin- and dynamin-dependent mechanisms at the periactive zone.
- **Bulk endocytosis** under strong stimulation.
- **Kiss-and-run** retrieval (rapid pore closure).

Relative contributions depend on cell type, temperature, and stimulus intensity.

**Vesicle cycle at the synapse**

1. Neurotransmitter loading (vesicular transporters driven by V-ATPase proton gradient, for example, VGLUT for glutamate, VMAT for monoamines).
2. Docking and priming at the active zone.
3. Ca²⁺-triggered fusion.
4. Membrane retrieval and vesicle regeneration.
5. Refilling and re-entry into the releasable pool.

---

### Polarized Secretion

In polarized epithelia and neurons, exocytosis is spatially targeted:

- **Apical vs. basolateral sorting** at the TGN and recycling endosomes uses distinct signals: basolateral targeting by tyrosine or dileucine motifs recognized by AP1B and AP4; apical targeting by GPI anchors, lipid raft association, N- or O-glycans, and specific luminal or transmembrane determinants.
- **Exocyst** and **Rab11/Rab8** guide vesicles to specific plasma membrane domains (for example, primary cilia, growth cones, bud tips in yeast).
- Neurons use kinesin motors (KIF1A for synaptic vesicle precursors, KIF5 for others) on microtubules for axonal delivery, and myosin V/VI on actin for local capture.

---

### Cytoskeletal Transport and Regulation

| Component | Role |
| --- | --- |
| Kinesins (plus-end-directed motors) | Long-range anterograde vesicle transport |
| Dyneins (minus-end-directed) | Retrograde transport |
| Myosin V (Myo5a) | Local actin-based transport and capture at the cortex |
| Cortical actin | Barrier limiting granule access; remodeled by stimulation (for example, via Rho family GTPases and myosin II) to permit docking |
| Septins | Scaffolding and diffusion barriers at membrane domains |

---

### Unconventional Secretion

Some proteins lacking a signal peptide exit cells by routes bypassing the ER-Golgi pathway:

| Pathway | Example cargo | Mechanism |
| --- | --- | --- |
| **Type I**: direct translocation across the plasma membrane | FGF2, HIV Tat | PI(4,5)P₂-dependent oligomerization forms pores |
| **Type II**: ABC transporter-mediated | Yeast a-factor | ATP-dependent export |
| **Type III**: autophagosome/endosome-based | IL-1β (in some contexts), Acb1 | Autophagosome-like intermediates or MVB fusion |
| **Type IV**: Golgi bypass for membrane proteins | CFTR (ΔF508 rescue under stress) | Trafficking through GRASP55-dependent routes |
| **Extracellular vesicles (exosomes, microvesicles)** | Diverse RNAs, proteins | MVB fusion with the plasma membrane (exosomes, ESCRT- and tetraspanin-associated) or direct budding (microvesicles) |

Classification schemes continue to evolve, and several mechanisms remain incompletely defined [Inference].

**Key Points**

- **Exosomes** (~30 to 150 nm) are intraluminal vesicles of multivesicular bodies released when MVBs fuse with the plasma membrane; they carry proteins, lipids, and RNAs and mediate intercellular communication.
- IL-1β release involves inflammasome activation, gasdermin D pore formation, and other mechanisms; the relative contribution of each route is context-dependent.

---

### Regulation and Signaling Control

| Regulator | Effect on exocytosis |
| --- | --- |
| **Ca²⁺ (via channels, ER release)** | Primary trigger for regulated exocytosis |
| **cAMP / PKA and Epac** | Potentiate release (for example, GLP-1 enhancement of insulin secretion) |
| **DAG / PKC** | Activates Munc13 and phosphorylates SNAP-25 or other targets, enhancing priming |
| **PI(4,5)P₂** | Membrane cofactor for priming and fusion; interacts with syntaxin, synaptotagmin, CAPS |
| **Botulinum and tetanus neurotoxins** | Cleave SNAREs and block release (see below) |
| **G protein-coupled receptors (presynaptic)** | Modulate Ca²⁺ channels and release probability (for example, GABA_B, mGluRs, opioid receptors) |
| **Phosphorylation** | Modulates synapsin (vesicle clustering), SNAP-25, Munc18, and complexin |
| **Short-term plasticity** | Facilitation via residual Ca²⁺ (Syt7), depression via vesicle depletion |

---

### Clinical and Toxicological Relevance

#### Neurotoxins Targeting SNAREs

| Toxin | SNARE target | Effect |
| --- | --- | --- |
| Botulinum neurotoxin A, E | SNAP-25 | Flaccid paralysis (blocks acetylcholine release) |
| Botulinum neurotoxin B, D, F, G; tetanus toxin | VAMP2 (synaptobrevin) | Botulism (peripheral); tetanus (spastic paralysis, central inhibitory neuron blockade) |
| Botulinum neurotoxin C | Syntaxin-1 (and SNAP-25) | Blocks release |

Botulinum toxins are zinc-dependent metalloproteases; therapeutic use (for example, cervical dystonia, spasticity, cosmetic applications) exploits localized blockade. Use is medically supervised.

#### Disease Associations

- **Diabetes mellitus**: impaired insulin granule exocytosis (β-cell dysfunction) and altered first-phase secretion are features of type 2 diabetes; K_ATP channel mutations cause neonatal diabetes or congenital hyperinsulinism.
- **Cystic fibrosis**: defective CFTR trafficking and function alter epithelial secretion (Cl⁻ and mucus hydration).
- **Familial hemophagocytic lymphohistiocytosis (FHL) types 3 to 5, Griscelli syndrome type 2, Chediak-Higashi syndrome**: defects in Munc13-4, syntaxin-11, Munc18-2, Rab27a, or LYST impair cytotoxic granule exocytosis.
- **Hermansky-Pudlak syndrome**: defects in lysosome-related organelle biogenesis affect platelet dense granules and melanosomes.
- **Neurodevelopmental and neuropsychiatric disorders**: variants in STXBP1 (Munc18-1), STX1B, SNAP25, and SYT1 are linked to epileptic encephalopathy and intellectual disability.
- **Collagen secretion defects**: mutations in SEC23A (cranio-lenticulo-sutural dysplasia) impair COPII-mediated procollagen export.
- **Alpha-1 antitrypsin deficiency**: misfolded Z variant retained in the ER, causing liver disease and lung emphysema.

Clinical descriptions are simplified for conceptual understanding and do not replace medical references.

---

### Experimental Approaches

| Method | Measures |
| --- | --- |
| **Membrane capacitance (patch clamp)** | Fusion increases cell membrane area, measured as capacitance increase ($C_m \approx 1\ \mu\text{F/cm}^2$); resolution of single vesicle events (aF to fF) |
| **Amperometry (carbon fiber electrode)** | Oxidation of catecholamines released from single vesicles (chromaffin cells) |
| **Electrophysiology (EPSCs/IPSCs, mEPSC/mIPSC)** | Quantal synaptic release; determine quantal size and release probability |
| **TIRF microscopy** | Visualizes single granules near the plasma membrane and their fusion (loss of fluorescence or cargo release) |
| **pHluorin (pH-sensitive GFP) imaging** | Fluorescence increases upon vesicle lumen exposure to neutral extracellular pH (for example, vGlut-pHluorin, synapto-pHluorin) |
| **FM dyes (FM1-43)** | Report endocytosis and exocytosis cycles by dye uptake and destaining |
| **Electron microscopy, flash-and-freeze** | Millisecond-resolution ultrastructure of vesicle fusion and retrieval |
| **Cryo-electron tomography** | Native-state architecture of SNARE-mediated tethers and docked vesicles |
| **In vitro reconstitution** | Liposome fusion assays with purified SNAREs and regulators (lipid mixing, content mixing) |
| **Secretion assays (ELISA, radioimmunoassay, pulse-chase)** | Quantify secretion and kinetics |
| **Genetic tools** | Knockout/knockdown, CRISPR, tetanus toxin light chain expression, conditional mutants |

**Quantal analysis**

Synaptic release is quantized. The mean postsynaptic response (mean number of quanta released) follows:

$$m = n \cdot p$$

where $n$ is the number of release sites and $p$ is the release probability. The binomial model predicts:

$$\text{mean} = n p q, \qquad \text{variance} = n p (1 - p) q^2$$

where $q$ is the quantal size (amplitude of the response to a single vesicle). The variance-mean analysis across different Ca²⁺ concentrations can be used to extract $n$, $p$, and $q$ [subject to assumptions of uniform $p$ and $q$, which are not always valid].

##### Worked Example

At a synapse with $n = 10$ release sites, $p = 0.3$, $q = 20\ \text{pA}$:

$$\text{mean} = 10 \times 0.3 \times 20 = 60\ \text{pA}$$



$$\text{variance} = 10 \times 0.3 \times 0.7 \times 400 = 840\ \text{pA}^2 \quad (\text{SD} \approx 29\ \text{pA})$$

#### Simulation Example

A quick Monte Carlo simulation of quantal release:

```python
import numpy as np

rng = np.random.default_rng(42)

n_sites = 10       # release sites
p_release = 0.3    # release probability per site
q = 20.0           # quantal size in pA
n_trials = 10_000

# Number of vesicles released per trial ~ Binomial(n, p)
released = rng.binomial(n_sites, p_release, size=n_trials)
amplitudes = released * q

print(f"Mean amplitude    : {amplitudes.mean():6.2f} pA")
print(f"Variance          : {amplitudes.var():6.2f} pA^2")
print(f"Failure rate      : {(released == 0).mean():.3f}")
print(f"Theoretical mean  : {n_sites * p_release * q:6.2f} pA")
print(f"Theoretical var   : {n_sites * p_release * (1 - p_release) * q**2:6.2f} pA^2")
```

**Output** (approximate; simulation results vary slightly with random seed)

```plaintext
Mean amplitude    :  60.0 pA
Variance          : 840.0 pA^2
Failure rate      : 0.028
Theoretical mean  :  60.00 pA
Theoretical var   : 840.00 pA^2
```

The theoretical failure rate is $(1-p)^n = 0.7^{10} \approx 0.028$, matching the simulation.

---

### Quantitative Aspects of Membrane Balance

Fusion of a spherical vesicle of radius $r_v$ with a cell of surface area $A_c$ increases area by approximately $4\pi r_v^2$ (assuming full collapse and neglecting stretching):

$$\Delta A = 4\pi r_v^2$$

**Worked example**: A 20 nm radius synaptic vesicle adds:

$$\Delta A = 4\pi (20\ \text{nm})^2 \approx 5.0 \times 10^3\ \text{nm}^2 = 5.0 \times 10^{-3}\ \mu\text{m}^2$$

Relating capacitance to area using $c_m \approx 1\ \mu\text{F/cm}^2 = 10\ \text{fF}/\mu\text{m}^2$:

$$\Delta C_m \approx 10\ \text{fF}/\mu\text{m}^2 \times 5.0 \times 10^{-3}\ \mu\text{m}^2 \approx 0.05\ \text{fF}$$

A 150 nm radius dense-core vesicle adds about $0.28\ \mu\text{m}^2$, or $\Delta C_m \approx 2.8$ fF, which is within the resolution of high-quality patch-clamp capacitance recordings.

---

### Common Pitfalls and Misconceptions

- **Equating exocytosis solely with neurotransmission.** It is a universal cellular process spanning constitutive secretion, membrane repair, cytokinesis, and delivery of surface proteins.
- **Assuming Ca²⁺ triggers all exocytosis.** Constitutive secretion is Ca²⁺-independent; some forms of secretion involve different triggers (for example, cAMP, DAG, or mechanical stimuli).
- **Treating SNAREs alone as sufficient in vivo.** Reconstituted SNAREs can fuse liposomes slowly; SM proteins, Munc13, synaptotagmin, and complexin are needed for the speed, regulation, and fidelity seen in cells.
- **Assuming kiss-and-run is dominant.** Its prevalence is debated and varies by cell type and stimulation conditions.
- **Confusing merocrine, apocrine, and holocrine secretion.** Only merocrine secretion uses classical vesicle exocytosis.
- **Overlooking membrane retrieval.** Sustained secretion depends on efficient endocytosis and membrane recycling.
- **Assuming secretory granules and synaptic vesicles are equivalent.** They differ in size, cargo, biogenesis, priming factors (for example, CAPS in dense-core vesicles versus Munc13 in synaptic vesicles), and release kinetics.
- **Assuming every secreted protein has a signal peptide.** Unconventional secretion routes exist.

---

### Summary Table of Key Concepts

| Concept | Key features |
| --- | --- |
| Constitutive secretion | Continuous, Ca²⁺-independent; default pathway |
| Regulated secretion | Granule storage; Ca²⁺-triggered |
| COPII / COPI | ER-to-Golgi anterograde / Golgi-to-ER retrograde transport |
| SNARE complex | VAMP2 + syntaxin-1 + SNAP-25 four-helix bundle; drives fusion |
| Munc18 / Munc13 | Template SNARE assembly, prime vesicles |
| Synaptotagmin | Ca²⁺ sensor; couples Ca²⁺ to fusion |
| Complexin | Clamps and facilitates release |
| NSF / α-SNAP | Disassemble cis-SNARE complexes |
| Exocyst | Tethering of constitutive secretory vesicles |
| Fusion pore | Initial aqueous channel; determines full collapse vs. kiss-and-run |
| Unconventional secretion | Leaderless proteins and extracellular vesicles |
| Quantal release | $m = n p$; variance $= n p (1-p) q^2$ |

---

### Conclusion

Exocytosis and secretion integrate biosynthetic trafficking, molecular sorting, and precise membrane fusion to deliver proteins, lipids, hormones, and neurotransmitters to the extracellular environment. The classical secretory pathway moves cargo through the ER, Golgi, and TGN to constitutive or regulated routes, while SNARE proteins, SM proteins, tethers, and Ca²⁺ sensors control the timing and specificity of vesicle fusion. Membrane retrieval, cytoskeletal transport, polarized targeting, and unconventional secretion routes complete the picture. Defects in any step contribute to diabetes, neurological disorders, immune deficiencies, and other diseases, and the machinery is a target of powerful toxins and therapeutic strategies.

### Related Topics

- SNARE-mediated membrane fusion biophysics and hemifusion intermediates
- Synaptic transmission, short-term plasticity, and presynaptic active zone organization
- ER protein folding, quality control, unfolded protein response, and ERAD
- Golgi structure, cisternal maturation, and glycosylation
- Extracellular vesicles: exosome biogenesis, cargo sorting, and functional roles
- Insulin secretion and pancreatic β-cell physiology
- Cytotoxic granule exocytosis and immunological synapse
- Membrane repair mechanisms and lysosomal exocytosis
- Polarized trafficking, primary cilia, and epithelial cell biology
- Neurotoxin mechanisms and therapeutic uses of botulinum toxin