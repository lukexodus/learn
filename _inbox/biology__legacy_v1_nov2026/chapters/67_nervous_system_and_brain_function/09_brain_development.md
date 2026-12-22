## Brain Development


### Overview

Brain development is the continuous sequence of molecular, cellular, and circuit-level events that builds a functioning nervous system from a sheet of embryonic ectoderm. In humans it begins about three weeks after fertilization and continues into the third decade of life. It integrates genetically encoded programs (transcription factors, morphogens), cell-cell signaling, neural activity, and environmental inputs.

**Key Points**

- The nervous system arises from the **neural plate**, a thickened region of dorsal ectoderm, through **neural induction** and **neurulation**.
- The neural tube is regionalized along two axes: anteroposterior (forebrain to spinal cord) and dorsoventral (sensory to motor).
- Neural stem cells (neuroepithelial and radial glial cells) generate neurons first and glia later, in a temporally ordered sequence.
- Neurons migrate, extend axons along molecular guidance cues, and form synapses in excess.
- Programmed cell death, activity-dependent synaptic pruning, and myelination refine circuits well into adolescence and early adulthood.
- Developmental errors at each stage produce characteristic disorders, such as neural tube defects, microcephaly, lissencephaly, and neurodevelopmental conditions.

```mermaid
flowchart LR
    A["Gastrulation"] --> B["Neural induction"]
    B --> C["Neurulation"]
    C --> D["Regionalization"]
    D --> E["Neurogenesis and gliogenesis"]
    E --> F["Neuronal migration"]
    F --> G["Axon guidance and synaptogenesis"]
    G --> H["Cell death, pruning, myelination"]
    H --> I["Mature circuits"]
```

### Embryonic Foundations

#### Gastrulation and the Germ Layers

During gastrulation, the embryo reorganizes into three germ layers: **ectoderm**, **mesoderm**, and **endoderm**. The central nervous system (CNS) derives from ectoderm. The peripheral nervous system (PNS) derives mainly from the **neural crest** and cranial **placodes**, which are also ectodermal in origin. The mesodermal **notochord** forms along the midline and is a key source of signals that pattern the overlying neural tissue.

#### Neural Induction

Neural induction is the process by which a region of ectoderm adopts a neural rather than epidermal fate.

- **Spemann–Mangold organizer (1924):** Grafting the amphibian dorsal blastopore lip into a host embryo induced a secondary neural axis. The amniote equivalent is **Hensen's node**.
- **BMP inhibition:** Bone morphogenetic proteins (BMPs) promote epidermal fate. Organizer-secreted antagonists (**noggin**, **chordin**, **follistatin**) bind BMPs and block their signaling, which allows ectoderm to become neural. In amniotes, FGF signaling and Wnt inhibition also contribute.
- **Default model:** Ectodermal cells that are shielded from BMP signaling adopt a neural fate by default.

#### Neurulation

**Primary neurulation** transforms the flat neural plate into a hollow **neural tube**:

1. **Neural plate formation:** Ectoderm thickens along the dorsal midline.
2. **Shaping and bending:** Convergent extension narrows and lengthens the plate. Apical constriction at median and dorsolateral hinge points raises the neural folds.
3. **Fusion:** The folds meet at the dorsal midline and fuse. In humans, fusion begins near the hindbrain–cervical boundary and zips in both directions.
4. **Neuropore closure:** The anterior and posterior neuropores close at approximately the end of the fourth week after fertilization.

**Secondary neurulation** forms the lowest (sacral and coccygeal) spinal cord segments by cavitation of a condensed mesenchymal cord.

**Neural crest** cells arise at the border of the neural plate and the epidermis. They undergo an epithelial-to-mesenchymal transition and delaminate to migrate throughout the embryo. Their derivatives include dorsal root ganglia, sympathetic and parasympathetic ganglia, Schwann cells, the enteric nervous system, adrenal medullary cells, and melanocytes.

**Key Points**

- Failure of neural tube closure causes **neural tube defects (NTDs)**. Failure of anterior closure causes **anencephaly**, failure of posterior closure causes **spina bifida**, and failure along the whole axis causes **craniorachischisis**.
- Folate (folic acid) supplementation reduces NTD risk. Planar cell polarity genes (e.g., *VANGL2*) are required for convergent extension and closure.

### Regionalization of the Neural Tube

#### Anteroposterior Patterning

The neural tube first forms three **primary vesicles**, which subdivide into five **secondary vesicles**.

| Primary vesicle | Secondary vesicle | Major adult derivatives | Cavity |
| --- | --- | --- | --- |
| Prosencephalon (forebrain) | Telencephalon | Cerebral cortex, hippocampus, basal ganglia, olfactory bulb | Lateral ventricles |
| Prosencephalon | Diencephalon | Thalamus, hypothalamus, epithalamus, retina | Third ventricle |
| Mesencephalon (midbrain) | Mesencephalon | Tectum (colliculi), tegmentum, cerebral peduncles | Cerebral aqueduct |
| Rhombencephalon (hindbrain) | Metencephalon | Pons, cerebellum | Fourth ventricle (upper) |
| Rhombencephalon | Myelencephalon | Medulla oblongata | Fourth ventricle (lower), central canal |
| Spinal cord | Spinal cord | Spinal cord | Central canal |

**Signaling centers (secondary organizers)** release morphogens that pattern adjacent tissue:

| Organizer | Key signals | Patterning role |
| --- | --- | --- |
| Anterior neural ridge | FGF8 | Telencephalic identity, rostral cortex |
| Cortical hem | Wnt, BMP | Hippocampus, medial cortex |
| Zona limitans intrathalamica | Shh | Thalamic and prethalamic subdivisions |
| Isthmic organizer (midbrain–hindbrain boundary) | FGF8, Wnt1 | Midbrain and cerebellum |
| Floor plate | Shh | Ventral neural tube |
| Roof plate | BMP, Wnt | Dorsal neural tube |

**Hindbrain segmentation:** The hindbrain divides into eight **rhombomeres** (r1–r8). Nested **Hox** gene expression domains, controlled partly by **retinoic acid** gradients, specify rhombomere identity. *Egr2* (Krox20) marks r3 and r5. Eph/ephrin signaling maintains boundaries between rhombomeres.

#### Dorsoventral Patterning

Opposing morphogen gradients pattern the dorsoventral axis:

- **Sonic hedgehog (Shh)** comes from the notochord and later the floor plate. It specifies ventral cell types in a concentration-dependent manner.
- **BMP and Wnt** come from the roof plate and surrounding ectoderm. They specify dorsal cell types.

Progenitor domains are defined by transcription factors. Class I homeodomain proteins (e.g., Pax6, Pax7, Dbx1/2, Irx3) are repressed by Shh. Class II proteins (e.g., Nkx2.2, Nkx6.1, Olig2) are induced by Shh. Cross-repression between neighboring factors sharpens the boundaries between domains.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 440" width="720" height="440" font-family="Arial, Helvetica, sans-serif">

<rect x="0" y="0" width="720" height="440" fill="`#ffffff`" stroke="`#cccccc`" />

<text x="360" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="`#222222`">Dorsoventral Patterning of the Neural Tube (svg_diagram)</text>

<rect x="270" y="50" width="120" height="24" fill="`#9ecae1`" stroke="`#444444`" />

<rect x="270" y="74" width="120" height="90" fill="`#c6dbef`" stroke="`#444444`" />

<rect x="270" y="164" width="120" height="28" fill="`#fdd0a2`" stroke="`#444444`" />

<rect x="270" y="192" width="120" height="28" fill="`#fdd0a2`" stroke="`#444444`" />

<rect x="270" y="220" width="120" height="28" fill="`#fdd0a2`" stroke="`#444444`" />

<rect x="270" y="248" width="120" height="28" fill="`#fd8d3c`" stroke="`#444444`" />

<rect x="270" y="276" width="120" height="28" fill="`#e6550d`" stroke="`#444444`" />

<rect x="270" y="304" width="120" height="24" fill="`#a63603`" stroke="`#444444`" />

<ellipse cx="330" cy="364" rx="40" ry="22" fill="`#fdae6b`" stroke="`#444444`" />

<text x="330" y="66" text-anchor="middle" font-size="12" fill="`#111111`">Roof plate</text>

<text x="330" y="124" text-anchor="middle" font-size="12" fill="`#111111`">dP1–dP6</text>

<text x="330" y="182" text-anchor="middle" font-size="12" fill="`#111111`">p0</text>

<text x="330" y="210" text-anchor="middle" font-size="12" fill="`#111111`">p1</text>

<text x="330" y="238" text-anchor="middle" font-size="12" fill="`#111111`">p2</text>

<text x="330" y="266" text-anchor="middle" font-size="12" fill="`#111111`">pMN</text>

<text x="330" y="294" text-anchor="middle" font-size="12" fill="`#ffffff`">p3</text>

<text x="330" y="320" text-anchor="middle" font-size="12" fill="`#ffffff`">Floor plate</text>

<text x="330" y="368" text-anchor="middle" font-size="12" fill="`#111111`">Notochord</text>

<text x="405" y="66" font-size="12" fill="`#222222`">Roof plate (BMP/Wnt source)</text>

<text x="405" y="123" font-size="12" fill="`#222222`">Dorsal progenitors (Pax3/7, Atoh1)</text>

<text x="405" y="182" font-size="12" fill="`#222222`">p0 → V0 interneurons</text>

<text x="405" y="210" font-size="12" fill="`#222222`">p1 → V1 interneurons</text>

<text x="405" y="238" font-size="12" fill="`#222222`">p2 → V2 interneurons</text>

<text x="405" y="266" font-size="12" fill="`#222222`">pMN → motor neurons (Olig2)</text>

<text x="405" y="294" font-size="12" fill="`#222222`">p3 → V3 interneurons (Nkx2.2)</text>

<text x="405" y="320" font-size="12" fill="`#222222`">Floor plate (Shh source)</text>

<text x="405" y="368" font-size="12" fill="`#222222`">Notochord (Shh source)</text>

<line x1="235" y1="54" x2="235" y2="190" stroke="`#3182bd`" stroke-width="3" marker-end="url(#arrBlue)" />

<text x="226" y="100" text-anchor="end" font-size="12" fill="`#3182bd`">BMP / Wnt</text>

<text x="226" y="116" text-anchor="end" font-size="12" fill="`#3182bd`">high dorsally</text>

<line x1="235" y1="324" x2="235" y2="214" stroke="`#e6550d`" stroke-width="3" marker-end="url(#arrOrange)" />

<text x="226" y="276" text-anchor="end" font-size="12" fill="`#e6550d`">Shh</text>

<text x="226" y="292" text-anchor="end" font-size="12" fill="`#e6550d`">high ventrally</text>

<text x="360" y="420" text-anchor="middle" font-size="12" fill="`#444444`">Progenitor identity depends on the local morphogen concentration (spinal cord cross-section, schematic)</text>

</svg>

**Morphogen gradient model.** A secreted morphogen produced at a source and degraded or sequestered in tissue is often approximated by a reaction–diffusion equation:

$$\frac{\partial C}{\partial t} = D\frac{\partial^2 C}{\partial x^2} - kC$$

At steady state with a fixed source concentration $C_0$ at $x=0$, the solution is an exponential gradient:

$$C(x) = C_0 e^{-x/\lambda}, \qquad \lambda = \sqrt{\frac{D}{k}}$$

Here $D$ is the effective diffusion coefficient, $k$ is the degradation rate, and $\lambda$ is the decay length. A cell adopts a given fate where $C$ crosses a threshold $C_{th}$, at position:

$$x_{th} = \lambda \ln\frac{C_0}{C_{th}}$$

**Example**

Assume $\lambda = 40\ \mu m$ and $C_0 = 1$ (arbitrary units), with two fate thresholds at $C_{th,1}=0.2$ and $C_{th,2}=0.05$:

- $x_1 = 40\ln 5 \approx 64.4\ \mu m$
- $x_2 = 40\ln 20 \approx 119.8\ \mu m$

The intermediate domain therefore spans about $55.4\ \mu m$. Real neural tube patterning also involves temporal integration of signaling duration, receptor feedback (e.g., Ptch1 upregulation), and transcription-factor cross-repression, so this single-gradient model is a simplification.

### Neural Progenitors and Neurogenesis

#### Progenitor Cell Types

- **Neuroepithelial cells:** These form a pseudostratified epithelium and undergo **interkinetic nuclear migration**, in which nuclei move between the apical (ventricular) and basal surfaces in step with the cell cycle. Early on they divide symmetrically to expand the pool.
- **Radial glial cells (RGCs):** These are apical progenitors that express Pax6, Sox2, GLAST, and BLBP. They produce neurons directly or via intermediate progenitors, and their long basal processes serve as migratory scaffolds.
- **Intermediate progenitors (basal progenitors):** These are Tbr2 (Eomes)-positive cells that divide in the subventricular zone. They typically undergo a limited number of divisions to amplify neuron output.
- **Outer radial glia (oRG/bRG):** These basal radial glia are greatly expanded in primates and other gyrencephalic species. They contribute to the large human outer subventricular zone.

```mermaid
flowchart TD
    NE["Neuroepithelial cell"] --> RG["Radial glial cell"]
    RG -->|"asymmetric division"| N1["Neuron"]
    RG -->|"asymmetric division"| IP["Intermediate progenitor (Tbr2+)"]
    RG -->|"delamination"| ORG["Outer radial glia"]
    IP --> N2["Neurons"]
    ORG --> N3["Neurons"]
    RG -->|"gliogenic switch"| AST["Astrocytes"]
    RG --> OPC["Oligodendrocyte precursor cells"]
    OPC --> OL["Oligodendrocytes"]
    YS["Yolk sac progenitors"] --> MG["Microglia"]
```

#### Control of Cell Fate Decisions

- **Notch–Delta lateral inhibition:** A cell that commits to neuronal differentiation upregulates Delta and activates Notch in neighbors. Notch signaling promotes *Hes1/Hes5* expression, which represses **proneural** genes and keeps neighbors as progenitors.
- **Proneural bHLH factors:** *Neurog1/2*, *Ascl1* (Mash1), and *NeuroD* drive neuronal differentiation.
- **Cleavage plane orientation:** Divisions with a vertical cleavage plane distribute apical determinants equally (symmetric). Oblique or horizontal divisions can yield asymmetric daughters. Numb and the Par complex are among the polarity regulators involved.
- **Cell cycle length:** Lengthening of G1 correlates with a shift from proliferation to neurogenesis.
- **Temporal competence:** Progenitors change their competence over time. Early cortical progenitors generate deep-layer neurons, and later progenitors generate upper-layer neurons. Heterochronic transplantation experiments showed that progenitor competence becomes progressively restricted.

#### Radial Unit Hypothesis

The radial unit hypothesis proposes that the cortical surface area depends on the number of radial progenitor units (founder cells in the ventricular zone), while cortical thickness depends on the number of neurons generated per unit:

$$A \propto N_{\text{units}}, \qquad T \propto n_{\text{neurons per unit}}$$

Because early symmetric divisions expand the pool exponentially ($N = N_0 2^n$ after $n$ divisions), small changes in the number of expansion cycles produce large changes in cortex size. This is relevant to both microcephaly and evolutionary cortical expansion.

#### Example: Expected-Value Model of Progenitor Pool Dynamics

The following simplified model tracks the expected numbers of progenitors and neurons across phases of division. Each division is symmetric proliferative (2 progenitors), symmetric neurogenic (2 neurons), or asymmetric (1 progenitor + 1 neuron).

```python
def expected_neurogenesis(p0, schedule):
    """
    schedule: list of (n_cycles, p_sp, p_sn, p_a)
      p_sp = probability of symmetric proliferative division
      p_sn = probability of symmetric neurogenic division
      p_a  = probability of asymmetric division
    Returns expected (progenitors, neurons) after all phases.
    """
    progenitors, neurons = float(p0), 0.0
    for n_cycles, p_sp, p_sn, p_a in schedule:
        assert abs(p_sp + p_sn + p_a - 1.0) < 1e-9
        for _ in range(n_cycles):
            new_neurons = progenitors * (2 * p_sn + p_a)
            progenitors = progenitors * (2 * p_sp + p_a)
            neurons += new_neurons
    return progenitors, neurons

# Phase 1: expansion; Phase 2: asymmetric neurogenesis; Phase 3: terminal neurogenic division
baseline = [(3, 1.0, 0.0, 0.0), (5, 0.0, 0.0, 1.0), (1, 0.0, 1.0, 0.0)]
extra_cycle = [(4, 1.0, 0.0, 0.0), (5, 0.0, 0.0, 1.0), (1, 0.0, 1.0, 0.0)]

for label, sched in [("Baseline", baseline), ("One extra expansion cycle", extra_cycle)]:
    p, n = expected_neurogenesis(1000, sched)
    print(f"{label}: progenitors={p:,.0f}, neurons={n:,.0f}")
```

**Output**

```text
Baseline: progenitors=0, neurons=56,000
One extra expansion cycle: progenitors=0, neurons=112,000
```

A single additional symmetric expansion cycle doubles neuron output. Real cortical neurogenesis includes intermediate progenitors, oRG cells, variable cell cycle lengths, and cell death, so this deterministic model illustrates the scaling principle only.

#### Gliogenesis

After the main neurogenic phase, many progenitors undergo a **gliogenic switch**.

- **Astrocytes:** Their generation is promoted by JAK–STAT signaling (via CNTF/LIF-family cytokines), Notch, BMP, and the transcription factor NFIA. Developing astrocytes secrete synaptogenic factors such as thrombospondins, hevin, and glypicans.
- **Oligodendrocytes:** Oligodendrocyte precursor cells (OPCs) arise in waves from Olig2-expressing and other regionally specific progenitor domains. They proliferate, migrate, and differentiate into myelinating cells.
- **Microglia:** Unlike neurons and macroglia, microglia derive from yolk-sac erythromyeloid progenitors that colonize the brain early in embryogenesis. They participate in synaptic pruning and clearance of dying cells.

#### Adult Neurogenesis

In rodents, neural stem cells persist in the **subgranular zone** of the hippocampal dentate gyrus and the **subventricular zone** lining the lateral ventricles, where they supply new granule cells and olfactory bulb interneurons. Whether substantial hippocampal neurogenesis continues into adulthood in humans remains actively debated, because published studies report conflicting findings.

### Neuronal Migration

Newly born neurons travel from germinal zones to their final positions through several modes.

| Mode | Description | Examples |
| --- | --- | --- |
| Radial locomotion | Neurons crawl along radial glial fibers | Excitatory cortical projection neurons |
| Somal translocation | The soma moves by shortening a long leading process attached to the pia | Early-born cortical neurons |
| Tangential migration | Neurons move parallel to the surface, independent of radial glia | Cortical interneurons from the ganglionic eminences; olfactory bulb precursors via the rostral migratory stream |
| Chain migration | Neurons migrate along one another | Neuroblasts in the rostral migratory stream |

**Inside-out layering:** In the neocortex, early-born neurons form the deep layers, and later-born neurons migrate past them to occupy progressively more superficial layers. This pattern was established by birthdating experiments (Angevine and Sidman, Rakic).

**Reelin signaling:** Cajal–Retzius cells in the marginal zone secrete **Reelin**. It binds VLDLR and ApoER2 receptors and signals through the adaptor Dab1 to regulate neuronal positioning and layer formation. Disrupting this pathway produces inverted or disorganized layering (as in the *reeler* mouse).

**Interneuron origins:** In rodents, most cortical GABAergic interneurons originate in the subpallium. The **medial ganglionic eminence (MGE)** gives rise to parvalbumin and somatostatin interneurons, and the **caudal ganglionic eminence (CGE)** gives rise to VIP and other interneuron classes. Guidance cues such as the chemokine CXCL12 help direct their migration. The proportion of human interneurons from non-subpallial sources is contested.

**Cerebellar migration:** Granule cell precursors proliferate in the **external granular layer** under Shh stimulation from Purkinje cells, then migrate inward along Bergmann glia. Dysregulated Shh signaling in these precursors is implicated in a subtype of medulloblastoma.

**Key Points**

- Migration defects cause cortical malformations: *LIS1* (*PAFAH1B1*) and *DCX* mutations cause lissencephaly or subcortical band heterotopia, *RELN* mutations cause lissencephaly with cerebellar hypoplasia, and *FLNA* mutations cause periventricular nodular heterotopia.
- Cdk5/p35 signaling, microtubule dynamics, and nuclear translocation (nucleokinesis) machinery are required for neuronal motility.

### Cortical Layering and Arealization

#### Laminar Identity

| Layer | Representative markers | Main projection / role |
| --- | --- | --- |
| I (marginal zone) | Reelin (Cajal–Retzius cells) | Local, organizer of layering |
| II/III | Cux1, Cux2, Satb2 | Callosal and intracortical projections |
| IV | Rorb | Thalamic input (granular layer in sensory areas) |
| V | Fezf2, Bcl11b (Ctip2) | Subcerebral projections (e.g., corticospinal) |
| VI | Tbr1, Foxp2 | Corticothalamic projections |
| Subplate (transient) | Various | Guides thalamocortical axons during development |

Transcriptional cross-regulation drives subtype choice: for example, *Fezf2*/*Bcl11b* promote subcerebral identity, while *Satb2* represses *Bcl11b* to promote callosal identity.

#### Area Patterning

Two non-exclusive models describe how cortical areas (motor, somatosensory, visual, auditory) arise:

- **Protomap hypothesis:** Intrinsic, genetically encoded gradients in progenitors establish a rough area map before thalamic input arrives.
- **Protocortex hypothesis:** Thalamocortical afferents and activity refine and help define area identity.

Current evidence supports an integrated view. Graded transcription factors (**Emx2** high caudomedially, **Pax6** and **Sp8** high rostrolaterally, **COUP-TFI**) are shaped by signaling centers (FGF8 from the anterior neural ridge, Wnt/BMP from the cortical hem). Experimentally increasing FGF8 shifts area boundaries, and *Emx2* mutants show altered area proportions.

### Development of Selected Regions

- **Spinal cord:** Dorsoventral patterning (see the Shh/BMP gradients above) yields sensory relay interneurons dorsally and motor neurons in the ventral horn. Motor neuron columns are organized by Hox-dependent rostrocaudal identity.
- **Cerebellum:** It arises from the rhombic lip and ventricular zone of the metencephalon. Purkinje cells are generated early and granule cells later. Postnatal granule cell proliferation continues in humans for roughly the first year (approximate).
- **Hippocampus:** It forms from the medial telencephalon adjacent to the cortical hem under Wnt/BMP influence.
- **Peripheral nervous system:** Neural crest and placodal derivatives build sensory ganglia, autonomic ganglia, and the enteric nervous system. Schwann cells myelinate peripheral axons.

### Axon Guidance

A **growth cone** at the tip of each extending axon senses environmental cues and steers by remodeling its actin and microtubule cytoskeleton.

| Cue family | Receptor(s) | Typical effect |
| --- | --- | --- |
| Netrins | DCC (attraction); UNC5 (repulsion) | Attract or repel, depending on receptor composition |
| Slits | Robo | Repulsion |
| Semaphorins | Neuropilins, Plexins | Mostly repulsion (e.g., Sema3A) |
| Ephrins | Eph receptors | Contact-mediated repulsion or attraction (bidirectional signaling) |
| Cell adhesion molecules | Cadherins, L1, NCAM | Fasciculation, contact adhesion |
| Neurotrophins, morphogens (Shh, Wnt, BMP) | Trk receptors, Smoothened, Frizzled | Guidance and trophic effects |

**Midline crossing:** Spinal commissural axons are attracted to the floor plate by netrin-1 (via DCC). After crossing, they become responsive to repulsive Slit via Robo receptors, which prevents recrossing and sends them along the contralateral side.

**Retinotopic mapping:** Sperry's **chemoaffinity hypothesis** proposed that axons carry positional labels matched to targets. In the retinotectal (retinocollicular) projection, opposing gradients of EphA receptors in the retina and ephrin-A ligands in the tectum/superior colliculus guide temporal retinal axons to anterior targets and nasal axons to posterior targets. Gradients of EphB/ephrin-B help order the dorsoventral axis.

**Pioneer axons and fasciculation:** The first axons to traverse a pathway (pioneers) lay down routes that later axons follow. Cyclic nucleotide levels in the growth cone can switch a response between attraction and repulsion.

### Synapse Formation

**Synaptogenesis** requires matching presynaptic and postsynaptic specializations.

- **Adhesion molecules:** Neurexin–neuroligin, SynCAMs, LRRTMs, and cerebellin–GluD2 complexes help initiate and stabilize synapses.
- **Neuromuscular junction (NMJ):** Motor neurons release **agrin**, which binds LRP4 and activates **MuSK** on muscle, clustering acetylcholine receptors.
- **Astrocyte contributions:** Thrombospondins promote structural synapse formation, and hevin and glypicans promote recruitment of AMPA receptors.
- **Silent synapses:** Early excitatory synapses may contain NMDA receptors but few AMPA receptors. They become functional by activity-dependent AMPA receptor insertion.
- **Receptor subunit switch:** Immature synapses are enriched in GluN2B-containing NMDA receptors, with a developmental shift toward GluN2A, which changes plasticity properties.

**Developmental GABA excitation.** In immature neurons, high intracellular chloride (from high NKCC1 and low KCC2 activity) makes GABA-A receptor activation depolarizing. The chloride reversal potential follows the Nernst relation:

$$E_{Cl} = -\frac{RT}{F}\ln\frac{[Cl^-]_o}{[Cl^-]_i}$$

With illustrative values at $37^\circ C$ ($RT/F \approx 26.7\ mV$) and $[Cl^-]_o = 120\ mM$:

- Immature neuron, $[Cl^-]_i = 30\ mM$: $E_{Cl} \approx -37\ mV$ (depolarizing relative to a typical resting potential).
- Mature neuron, $[Cl^-]_i = 5\ mM$: $E_{Cl} \approx -85\ mV$ (hyperpolarizing).

These numbers are illustrative and vary by cell type and preparation.

### Programmed Cell Death and Trophic Support

Neurons are overproduced, and in many regions roughly half die during development (the fraction varies by region and species).

- **Neurotrophic factor hypothesis:** Neurons compete for limited target-derived survival factors. Levi-Montalcini and Hamburger's work on **nerve growth factor (NGF)** established this principle.
- **Neurotrophin family:** NGF, BDNF, NT-3, and NT-4 act through Trk receptors (TrkA, TrkB, TrkC) to promote survival, and through p75NTR which can promote death in some contexts.
- **Cell death machinery:** The apoptotic pathway involves Bcl-2 family members (e.g., Bax) and caspases (e.g., caspase-3).
- **Function:** Cell death matches neuron numbers to target size, removes erroneous connections, and eliminates transient populations (e.g., many Cajal–Retzius cells and subplate neurons).

### Activity-Dependent Refinement and Critical Periods

#### Experience and Activity Shape Circuits

Early circuit assembly is largely molecularly guided. Refinement then depends on neural activity, both spontaneous and sensory-evoked.

- **Retinal waves:** Spontaneous correlated bursts in the developing retina drive refinement of retinogeniculate eye-specific segregation before vision begins.
- **Hebbian plasticity:** Synapses whose pre- and postsynaptic activity is correlated are strengthened, and uncorrelated inputs are weakened. This is often summarized with the informal phrase "cells that fire together wire together."
- **Competition:** At the NMJ, muscle fibers initially receive input from multiple motor neurons. Activity-dependent competition eliminates all but one.
- **Microglia and complement:** Complement proteins (C1q, C3) tag synapses for microglial engulfment in the developing visual system.

#### Critical and Sensitive Periods

A **critical period** is a limited time window when particular experiences have an outsized effect on circuit organization. The classic example is **ocular dominance plasticity**: Hubel and Wiesel showed that monocular deprivation in kittens during a sensitive window shifts cortical responses toward the open eye. In humans, an analogous phenomenon underlies **amblyopia** from untreated childhood strabismus or cataract.

- **Opening:** It depends on maturation of inhibitory circuits (especially parvalbumin interneurons) and GABA signaling.
- **Closing:** Mechanisms include perineuronal nets, myelin-associated inhibitors acting via the Nogo receptor, and changes in NMDA receptor composition.
- **Reopening:** In rodents, manipulations such as enzymatic degradation of perineuronal nets or certain pharmacological treatments can partially reopen plasticity. Their translational value in humans is not established.
- **Human "sensitive periods":** Phonemic perception narrows over the first year of life, and the capacity to acquire first-language grammar declines with age. These periods appear less sharply bounded than rodent critical periods.

**Key Points**

- Early deprivation, such as severe institutional neglect, is associated with lasting differences in cognitive and neural outcomes. Some recovery occurs with early intervention.
- Overproduction followed by activity-dependent elimination creates circuits tuned to the actual sensory environment.

### Myelination

**Myelin** is a lipid-rich insulating sheath that speeds axonal conduction.

- **CNS:** Oligodendrocytes extend multiple processes, each wrapping a different axon segment (an internode). Myelin proteins include MBP, PLP, and MOG.
- **PNS:** Each Schwann cell forms a single internode. Axonal **neuregulin-1** (type III) signaling regulates PNS myelination.
- **Size threshold:** Myelination generally occurs on larger-caliber axons, in the CNS above roughly $0.2\ \mu m$ diameter (approximate).
- **Activity dependence:** Neuronal activity can modulate oligodendrocyte differentiation and myelin formation.

**Conduction velocity scaling:** For unmyelinated axons, velocity scales approximately with the square root of diameter ($v \propto \sqrt{d}$). For myelinated axons, it scales approximately linearly ($v \propto d$), often approximated as $v \approx 6d$ m/s for outer fiber diameter $d$ in micrometers in mammalian fibers. These are rules of thumb that vary by fiber type.

The **g-ratio** quantifies myelin thickness:

$$g = \frac{d_{axon}}{D_{fiber}}$$

where $d_{axon}$ is axon diameter and $D_{fiber}$ is total fiber diameter including myelin. Theoretical analyses suggest optimal conduction at $g \approx 0.6$–$0.7$.

**Human timeline:** Myelination begins prenatally in the brainstem and spinal cord, proceeds rapidly during the first two years in sensory and motor pathways, and continues in association regions (e.g., prefrontal cortex) into the third decade.

### Human Developmental Timeline

All timings are approximate and vary between individuals.

| Stage | Key events |
| --- | --- |
| Weeks 3–4 | Neural plate, neurulation, neural tube closure, primary vesicles |
| Week 5 onward | Five secondary vesicles; cortical neurogenesis begins in the following weeks |
| Weeks ~8–20 | Expansion of progenitor zones, large-scale neuronal migration, cortical plate formation |
| ~Week 20–25 | Production of most excitatory cortical neurons largely complete; gliogenesis increases |
| Second to third trimester | Gyrification, thalamocortical afferent ingrowth, accelerating synaptogenesis, onset of myelination in the brainstem |
| Birth | Brain mass roughly 350–400 g, about a quarter of adult mass (about 1.3–1.4 kg) |
| First 2 years | Brain volume roughly doubles in the first year; peak synaptogenesis in sensory cortices; about 80% of adult volume by age 2 |
| Early childhood | About 90% of adult volume by ages 5–6; synaptic pruning begins in earnest |
| Adolescence | Prefrontal remodeling, cortical thinning, continued white matter growth |
| Early adulthood | Association cortex myelination continues, with white matter volume still rising |

Population-scale MRI reference charts report that total gray matter volume peaks in childhood (about age 6 years), subcortical gray matter peaks around mid-adolescence (about 14 years), and white matter volume peaks in the late twenties. These estimates derive from large pooled datasets and vary with methodology.

The overproduction-then-elimination pattern of synapses is region-specific. Synaptic density in sensory cortices peaks earlier than in prefrontal cortex, according to postmortem studies.

### Environmental and Epigenetic Influences

| Factor | Effect on development |
| --- | --- |
| Folate | Neural tube closure; deficiency raises NTD risk |
| Iodine and thyroid hormone | Required for neuronal migration, myelination, and synaptogenesis; severe deficiency causes cretinism |
| Iron and other micronutrients | Myelination, dopamine function, hippocampal development |
| Prenatal alcohol | Fetal alcohol spectrum disorders (neuronal death, migration, and growth defects) |
| Teratogenic drugs (e.g., valproate) | Increased risk of NTDs and neurodevelopmental outcomes |
| Prenatal infection (e.g., Zika virus, CMV, rubella) | Zika infects neural progenitors and is associated with microcephaly |
| Glucocorticoids and early adversity | Altered stress-axis programming and limbic development |
| Sex steroids | Organizational effects on sexually dimorphic circuits (well characterized in rodents) |
| Enriched sensory-social environments | Promote synaptic refinement and plasticity |

**Epigenetic regulation:** Developmental gene expression programs are stabilized or changed by DNA methylation (read by MeCP2), histone modifications, Polycomb repressors, non-coding RNAs, and ATP-dependent chromatin remodelers. The neural-progenitor BAF complex (npBAF) switches subunit composition to the neuron-specific BAF (nBAF) during differentiation. REST represses neuronal genes in non-neuronal cells.

### Neurodevelopmental Disorders

| Disorder | Developmental process affected | Examples of genetic or environmental causes |
| --- | --- | --- |
| Anencephaly, spina bifida | Neural tube closure | Folate deficiency, PCP pathway genes |
| Holoprosencephaly | Midline forebrain patterning | *SHH*, *ZIC2*, *SIX3*, *TGIF1* |
| Primary microcephaly | Progenitor proliferation, centrosome function | *ASPM*, *WDR62*, *MCPH1*, *CDK5RAP2*; Zika virus |
| Megalencephaly | Overgrowth | PI3K–AKT–mTOR pathway genes (e.g., *PTEN*) |
| Lissencephaly | Neuronal migration | *LIS1*, *DCX*, *RELN* |
| Periventricular heterotopia | Neuronal migration | *FLNA* |
| Rett syndrome | Postnatal synaptic maturation | *MECP2* |
| Fragile X syndrome | Activity-dependent protein synthesis at synapses | *FMR1* CGG repeat expansion |
| Autism spectrum disorder | Synapse formation, excitation/inhibition balance | Polygenic and rare variants, including *SHANK3*, *NRXN1*, *CHD8* |
| Fetal alcohol spectrum disorders | Cell death, migration, growth | Prenatal ethanol exposure |

Schizophrenia is widely considered to have neurodevelopmental origins. A hypothesis links excessive adolescent synaptic pruning to variation in the complement gene *C4*, but this remains a hypothesis under active investigation, not a settled mechanism.

### Comparative and Evolutionary Perspectives

- Humans have approximately 86 billion neurons in the whole brain, with about 16 billion in the cerebral cortex.
- Primate and especially human cortical expansion is associated with an enlarged population of outer radial glia, an expanded outer subventricular zone, and prolonged neurogenesis.
- Human-specific gene duplications and variants have been implicated in cortical development. Examples include *ARHGAP11B* (increases basal progenitor numbers in experimental models), *NOTCH2NL* (modulates Notch signaling and progenitor expansion), and *SRGAP2C* (slows synaptic spine maturation, extending the period of synaptic plasticity). Whether these changes account for human-specific cognitive abilities is an [Inference] and remains under investigation.
- **Neoteny**, the prolonged timeline of synaptic maturation and myelination in humans compared with other primates, is a recurring theme in comparative studies.

### Research Methods and Model Systems

| Approach | Use |
| --- | --- |
| Mouse, zebrafish, *Xenopus*, chick, *Drosophila*, *C. elegans* | Genetic, live-imaging, and embryological manipulations; each offers different advantages |
| BrdU/EdU birthdating | Label dividing cells to determine when neurons are born |
| Cre-lox lineage tracing, MADM | Track the progeny of defined progenitors |
| In utero electroporation | Manipulate gene expression in cortical progenitors of embryonic rodents |
| Single-cell RNA-seq and spatial transcriptomics | Define cell types, lineages, and gene programs across development |
| Organotypic slice culture and live imaging | Observe migration and division in real time |
| Brain organoids (from human pluripotent stem cells) | Model aspects of human corticogenesis and disease; they lack vasculature and have limited maturation |
| MRI, diffusion tensor imaging, EEG | Noninvasive study of human brain growth, white matter, and function |
| Human fetal tissue atlases and iPSC models | Study human-specific mechanisms and patient-derived mutations |

Findings from model organisms may not translate directly to humans, and organoid maturation state and reproducibility vary between protocols.

**Conclusion**

Brain development proceeds from induction of neural tissue to patterning of the neural tube, then to progenitor expansion, neurogenesis, migration, axon guidance, synapse formation, and extensive activity-dependent refinement, ending with myelination. Each step relies on defined molecular signals (e.g., BMP inhibition, Shh, Notch, Reelin, netrins, ephrins) combined with neural activity and environmental inputs. The overproduction-and-elimination strategy lets experience tune circuits, but it also makes development vulnerable to genetic and environmental perturbation, with consequences that span neural tube defects, malformations of cortical development, and neurodevelopmental and psychiatric disorders.

**Related Topics**

- Neural crest development and neurocristopathies
- Morphogen signaling (Shh, BMP, Wnt, FGF, retinoic acid) in embryonic patterning
- Cortical neurogenesis and gyrification mechanisms
- Synaptic plasticity: long-term potentiation, long-term depression, and homeostatic scaling
- Glial biology: astrocytes, oligodendrocytes, and microglia
- Epigenetic regulation of neural gene expression
- Neurodevelopmental disorders and their animal models
- Adolescent brain maturation and reward circuitry
- Human brain organoids and stem cell models
- Evolution of the vertebrate and primate brain