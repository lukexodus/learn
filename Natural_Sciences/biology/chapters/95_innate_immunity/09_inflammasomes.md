## Inflammasomes

### Definition and Overview

Inflammasomes are cytosolic multiprotein signaling complexes assembled by innate immune sensor proteins in response to pathogen-associated molecular patterns (PAMPs) and danger-associated molecular patterns (DAMPs). Their principal function is to activate **caspase-1**, which in turn proteolytically matures the pro-inflammatory cytokines **IL-1β** and **IL-18** and cleaves **gasdermin D**, driving a lytic, inflammatory form of programmed cell death called **pyroptosis**.

### General Architecture

A canonical inflammasome consists of three core components:

1. **Sensor protein**: A pattern recognition receptor, typically a member of the NOD-like receptor (NLR) family (e.g., NLRP3, NLRP1, NLRC4) or other sensors such as AIM2 or Pyrin, which detects a specific PAMP, DAMP, or perturbation of cellular homeostasis.
2. **Adaptor protein**: **ASC** (Apoptosis-associated Speck-like protein containing a CARD), which bridges the sensor to the effector via its two protein-interaction domains — a pyrin domain (PYD) and a caspase activation and recruitment domain (CARD). Not all sensors require ASC (e.g., some NLRC4 activation can proceed via direct CARD-CARD interaction).
3. **Effector protease**: **Pro-caspase-1**, recruited via CARD-CARD interactions, which undergoes proximity-induced autoproteolytic activation to yield active caspase-1.

$$\text{Sensor (PYD)} \rightleftharpoons \text{ASC (PYD-CARD)} \rightleftharpoons \text{Pro-caspase-1 (CARD)} \rightarrow \text{Active Caspase-1}$$

### Domain Structure of NLR Sensors

NLR family sensors typically share a tripartite domain architecture:

- **N-terminal effector domain**: A PYD, CARD, or baculovirus inhibitor of apoptosis repeat (BIR) domain that mediates downstream protein-protein interactions.
- **Central NACHT domain**: An ATPase domain (NOD/NACHT) that mediates self-oligomerization upon activation, driven by ATP-dependent conformational change.
- **C-terminal leucine-rich repeat (LRR) domain**: Involved in ligand sensing and/or autoinhibition in the resting state.

### The Two-Signal Model of NLRP3 Activation

The **NLRP3 inflammasome**, the most extensively studied, is generally activated through two discrete signals:

**Signal 1 — Priming**

Engagement of pattern recognition receptors (e.g., Toll-like receptors) or cytokine receptors activates NF-κB signaling, which:

- Upregulates transcription of *NLRP3* and pro-IL-1β, since baseline expression is otherwise insufficient for robust inflammasome assembly.
- Induces post-translational licensing modifications on NLRP3 (e.g., deubiquitination) required for subsequent activation.

**Signal 2 — Activation**

A second, distinct stimulus triggers actual inflammasome assembly. Unlike many PRRs, NLRP3 does not appear to bind its activating stimuli directly; instead, it is thought to respond to convergent downstream cellular perturbations. Recognized activating triggers include:

- Extracellular ATP acting on the P2X7 receptor (inducing K⁺ efflux)
- Pore-forming toxins
- Particulate/crystalline matter (e.g., monosodium urate crystals in gout, cholesterol crystals in atherosclerosis, silica, asbestos, and aluminum-salt adjuvants)
- Lysosomal membrane destabilization following particle phagocytosis
- Mitochondrial dysfunction and reactive oxygen species (ROS) production

A convergent mechanistic step downstream of many of these signal 2 triggers is a **reduction in intracellular K⁺ concentration**, which is considered a common and broadly necessary (though [Inference: not universally sufficient across all reported contexts] trigger for NLRP3 oligomerization.

```mermaid
flowchart TD
    A[Signal 1: PAMP/Cytokine via TLR] --> B[NF-kB Activation]
    B --> C[NLRP3 and pro-IL-1B Transcription]
    C --> D[Priming Complete]
    D --> E[Signal 2: ATP, Crystals, Pore-forming Toxins]
    E --> F[K+ Efflux / Lysosomal Damage / ROS]
    F --> G[NLRP3 Oligomerization]
    G --> H[ASC Recruitment and Speck Formation]
    H --> I[Pro-caspase-1 Recruitment]
    I --> J[Active Caspase-1]
    J --> K[Pro-IL-1B to IL-1B]
    J --> L[Pro-IL-18 to IL-18]
    J --> M[Gasdermin D Cleavage]
    M --> N[Pyroptosis]
```

### Major Inflammasome Types and Their Ligands

| Sensor | Ligand/Trigger | Notes |
| --- | --- | --- |
| NLRP3 | K⁺ efflux, crystals, ATP, pore-forming toxins, ROS | Requires priming; most broadly studied and disease-associated |
| NLRP1 | Anthrax lethal toxin (protease cleavage), certain viral proteases (human) | Human NLRP1 has an N-terminal extension enabling functional degradation-based activation |
| NLRC4 | Bacterial flagellin and type III secretion system rod/needle proteins, sensed indirectly via NAIP proteins | NAIP acts as the direct ligand-binding co-receptor |
| AIM2 | Cytosolic double-stranded DNA | Not an NLR; contains a HIN-200 DNA-binding domain and a PYD; ASC-dependent |
| Pyrin | Inactivation of RhoA GTPase by bacterial toxins | Senses pathogen effector activity rather than a direct PAMP; mutations cause Familial Mediterranean Fever |

### Downstream Effector Mechanisms

**Cytokine Maturation**

Pro-IL-1β and pro-IL-18 are synthesized as inactive precursors lacking a conventional signal peptide, so they cannot be secreted via the classical ER-Golgi pathway. Active caspase-1 cleaves both precursors into their mature, biologically active forms, which are then released via non-canonical secretion pathways closely linked to gasdermin D pore formation.

**Pyroptosis**

Active caspase-1 cleaves **gasdermin D (GSDMD)** between its N-terminal and C-terminal domains. The liberated N-terminal fragment oligomerizes and inserts into the plasma membrane, forming large pores (approximately 10-20 nm diameter). This results in:

- Osmotic cell swelling and lytic rupture
- Release of mature IL-1β and IL-18 through the gasdermin pores (and/or upon terminal membrane rupture)
- Release of additional DAMPs (e.g., HMGB1, ATP) that amplify local inflammation

Pyroptosis is mechanistically and morphologically distinct from **apoptosis**: pyroptosis is lytic and pro-inflammatory (membrane rupture, cytokine release), whereas apoptosis is generally non-lytic and immunologically silent (membrane blebbing, apoptotic body formation, efferocytic clearance).

| Feature | Pyroptosis | Apoptosis |
| --- | --- | --- |
| Key protease | Caspase-1 (canonical), caspase-4/5/11 (non-canonical) | Caspase-3/6/7 (executioner), caspase-8/9 (initiator) |
| Membrane integrity | Lost (gasdermin pores, lysis) | Preserved until late/secondary necrosis |
| Inflammatory outcome | Pro-inflammatory (cytokine/DAMP release) | Generally non-inflammatory |
| Key effector | Gasdermin D | Not applicable |

### The Non-Canonical Inflammasome Pathway

A parallel pathway allows direct cytosolic sensing of bacterial **lipopolysaccharide (LPS)**:

- **Caspase-11** in mice (and its human orthologs **caspase-4 and caspase-5**) bind cytosolic LPS directly via their CARD domains, independent of TLR4.
- This activates caspase-11/4/5 directly, which cleave gasdermin D to induce pyroptosis.
- Critically, caspase-11/4/5 do **not** directly process pro-IL-1β/IL-18; instead, the resulting K⁺ efflux from pyroptotic pore formation can secondarily activate the canonical NLRP3-ASC-caspase-1 pathway, linking the two pathways.

```mermaid
flowchart LR
    A[Cytosolic LPS] --> B["Caspase-11/4/5 (direct binding)"]
    B --> C[Gasdermin D Cleavage]
    C --> D[Pyroptosis and K+ Efflux]
    D --> E[Secondary NLRP3 Activation]
    E --> F[Caspase-1 Activation]
    F --> G[IL-1B / IL-18 Maturation]
```

### Regulation of Inflammasome Activity

Given the destructive potential of unchecked activation, inflammasome signaling is tightly controlled:

- **Transcriptional/priming control**: Restriction of NLRP3 and pro-IL-1β expression to primed cells prevents inappropriate assembly.
- **Post-translational modifications**: Ubiquitination, phosphorylation, and NEK7 kinase-dependent licensing regulate NLRP3 oligomerization competence.
- **Negative regulators**: Proteins such as NLRP12 and CARD-only proteins (COPs)/PYD-only proteins (POPs) can competitively inhibit inflammasome assembly.
- **Autophagy**: Selective autophagic degradation of inflammasome components and damaged mitochondria (mitophagy) limits chronic activation.
- **Anti-inflammatory cytokines**: IL-10 and other regulatory signals dampen priming signals upstream of inflammasome assembly.

### Inflammasomes in Disease

**Autoinflammatory Syndromes**

Gain-of-function mutations in inflammasome components cause monogenic autoinflammatory diseases:

- **Cryopyrin-associated periodic syndromes (CAPS)**: Constitutively active NLRP3 mutations causing recurrent fever and systemic inflammation.
- **Familial Mediterranean Fever (FMF)**: *MEFV* gene mutations affecting Pyrin regulation.

**Metabolic Disease**

NLRP3 inflammasome activation by cholesterol crystals and free fatty acids is implicated in **atherosclerosis** and **type 2 diabetes** (via IL-1β-mediated pancreatic β-cell dysfunction).

**Gout**

Monosodium urate crystal phagocytosis directly activates the NLRP3 inflammasome, driving acute inflammatory arthritis; this mechanistic understanding underlies the clinical use of IL-1-targeted biologics in refractory gout.

**Neurodegenerative Disease**

NLRP3 activation by aggregated amyloid-β and other misfolded protein species has been implicated in neuroinflammation associated with Alzheimer's disease. [Inference: the precise causal contribution versus correlative association in human neurodegenerative pathology remains an active area of research.]

**Infectious Disease**

Inflammasome activation is generally protective against many pathogens (clearing infected cells, recruiting immune effectors), but excessive activation can contribute to pathological hyperinflammation, as implicated in severe systemic inflammatory responses during certain bacterial sepsis and viral infections.

### Therapeutic Targeting

- **IL-1 pathway blockade**: Anakinra (IL-1 receptor antagonist), canakinumab (anti-IL-1β monoclonal antibody), and rilonacept (IL-1 trap) are used clinically in CAPS, FMF, gout flares, and other IL-1-driven conditions.
- **Direct NLRP3 inhibitors**: Small-molecule NLRP3 inhibitors (e.g., MCC950 and related clinical-stage compounds) are under investigation for inflammatory and metabolic diseases, though as of the available literature, clinical approval status for this drug class should be verified against current regulatory sources given the fast-moving nature of this field. [Unverified: specific regulatory approval status may have changed]

**Key Points**

- Inflammasomes are cytosolic sensor-adaptor-effector complexes that activate caspase-1 to mature IL-1β/IL-18 and cleave gasdermin D.
- NLRP3 activation typically requires two signals: transcriptional priming (Signal 1) and a distinct activating stimulus (Signal 2), commonly converging on K⁺ efflux.
- Gasdermin D pore formation drives pyroptosis, a lytic and highly pro-inflammatory form of cell death distinct from apoptosis.
- The non-canonical pathway (caspase-11/4/5) senses cytosolic LPS directly and can secondarily trigger canonical NLRP3 activation.
- Dysregulated inflammasome activity underlies autoinflammatory syndromes, gout, and contributes to metabolic and neurodegenerative disease, making IL-1 pathway components validated therapeutic targets.

**Related Topics**

- Pattern Recognition Receptors and Toll-Like Receptor Signaling
- Pyroptosis and Gasdermin Family Proteins
- Caspase Families and Programmed Cell Death Pathways
- Cytokine Signaling: IL-1 Family Biology
- Autoinflammatory and Autoimmune Disease Mechanisms
- NF-κB Signaling Pathway
- Macrophage Activation and Phagocytosis