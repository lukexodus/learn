## Neurotransmitters and Receptors

### Overview

Neurotransmitters are endogenous chemical messengers released from presynaptic axon terminals that bind to specific receptor proteins on postsynaptic (or presynaptic) membranes, converting a chemical signal back into an electrical or biochemical response. Receptors fall into two structural superfamilies — ionotropic (ligand-gated ion channels) and metabotropic (G-protein-coupled receptors, GPCRs) — which differ fundamentally in speed, mechanism, and downstream effect.

### Criteria for Classification as a Neurotransmitter

A substance is classically defined as a neurotransmitter if it satisfies:

- **Synthesis**: Present in the presynaptic neuron, with the enzymatic machinery for its synthesis localized there.
- **Storage and Release**: Stored in presynaptic vesicles and released in a calcium-dependent manner upon depolarization.
- **Receptor Action**: Specific receptors for the substance exist on the postsynaptic membrane, and exogenous application mimics the endogenous effect.
- **Termination Mechanism**: A mechanism exists (enzymatic degradation, reuptake, or diffusion) to terminate its action, ensuring temporally precise signaling.

### Major Neurotransmitter Classes

**Small-Molecule Neurotransmitters**

| Class | Examples | Primary Synthesis Precursor |
| --- | --- | --- |
| Amino acids | Glutamate, GABA, Glycine | Glutamine, glucose |
| Biogenic amines (catecholamines) | Dopamine, Norepinephrine, Epinephrine | Tyrosine |
| Biogenic amines (indoleamine) | Serotonin (5-HT) | Tryptophan |
| Cholinergic | Acetylcholine | Choline + Acetyl-CoA |
| Purines | ATP, Adenosine | ATP metabolism |

**Neuropeptides**

Synthesized as larger precursor propeptides in the cell body, cleaved during axonal transport, and released typically at higher stimulation frequencies than small-molecule transmitters. Examples: substance P, endorphins, oxytocin, vasopressin, neuropeptide Y. [Inference: exact release-frequency thresholds vary by synapse type and are not universal across all peptidergic systems.]

**Gasotransmitters**

Nitric oxide (NO) and carbon monoxide (CO) are synthesized on demand (not vesicularly stored), diffuse freely across membranes, and often act retrogradely from postsynaptic to presynaptic sites.

### Ionotropic Receptors (Ligand-Gated Ion Channels)

**Key Points**

- Direct coupling between ligand binding and ion channel opening — no intermediate signaling step.
- Response latency: sub-millisecond to a few milliseconds.
- Multimeric transmembrane proteins (typically pentameric for Cys-loop family; tetrameric for glutamate receptors).
- Mediate fast synaptic transmission (fast EPSPs/IPSPs).

**Representative Examples**

- **Nicotinic acetylcholine receptor (nAChR)**: Pentameric, cation-permeable (Na⁺/K⁺, some Ca²⁺), excitatory at neuromuscular junctions and CNS synapses.
- **GABA-A receptor**: Pentameric, Cl⁻-permeable, the primary fast inhibitory receptor in the CNS; allosteric binding sites for benzodiazepines and barbiturates modulate channel kinetics.
- **Glycine receptor**: Cl⁻-permeable, predominant fast inhibitory receptor in spinal cord and brainstem.
- **Ionotropic glutamate receptors**: Subdivided into AMPA, NMDA, and kainate receptors.
  - AMPA receptors mediate fast excitatory transmission via Na⁺/K⁺ flux.
  - NMDA receptors are both ligand- and voltage-gated: they require glutamate binding plus membrane depolarization to relieve a resting Mg²⁺ block, and are significantly Ca²⁺-permeable — a property central to synaptic plasticity mechanisms such as long-term potentiation.

### Metabotropic Receptors (G-Protein-Coupled Receptors)

**Key Points**

- Indirect coupling: ligand binding activates a heterotrimeric G-protein, which then modulates downstream effector enzymes or ion channels.
- Response latency: tens of milliseconds to seconds; effects are typically slower but longer-lasting and more modulatory than ionotropic responses.
- Seven-transmembrane-domain structural motif.
- Enables signal amplification, since one activated receptor can engage multiple G-protein cycles.

**G-Protein Subtype Pathways**

| G-protein subtype | Primary effector | Second messenger effect |
| --- | --- | --- |
| Gs | Adenylyl cyclase (stimulate) | ↑ cAMP → PKA activation |
| Gi/o | Adenylyl cyclase (inhibit) | ↓ cAMP |
| Gq/11 | Phospholipase C | ↑ IP₃/DAG → Ca²⁺ release, PKC activation |

**Representative Examples**

- **Muscarinic acetylcholine receptors (M1–M5)**: Mix of Gq (M1, M3, M5) and Gi (M2, M4) coupling.
- **Metabotropic glutamate receptors (mGluR1–8)**: Groups I (Gq), II and III (Gi/o), modulate synaptic excitability and plasticity.
- **GABA-B receptors**: Gi/o-coupled, typically presynaptic (inhibiting neurotransmitter release) or postsynaptic (activating K⁺ channels, producing slow IPSPs).
- **Dopamine receptors (D1–D5)**: D1-class (D1, D5) are Gs-coupled; D2-class (D2, D3, D4) are Gi-coupled.
- **Adrenergic receptors (α1, α2, β1–3)**: α1 is Gq-coupled; α2 is Gi-coupled; β subtypes are Gs-coupled.

### Signal Termination Mechanisms

- **Enzymatic degradation**: Acetylcholinesterase hydrolyzes acetylcholine in the synaptic cleft; monoamine oxidase (MAO) and catechol-O-methyltransferase (COMT) degrade catecholamines and serotonin.
- **Presynaptic reuptake**: Transporter proteins (e.g., dopamine transporter DAT, serotonin transporter SERT, norepinephrine transporter NET) actively pump neurotransmitter back into the presynaptic terminal, terminating synaptic action and enabling vesicle refilling.
- **Diffusion**: Gasotransmitters and some peptides simply diffuse away from the release site; their action ends by dilution and independent enzymatic clearance rather than reuptake.

### Excitatory vs. Inhibitory Action

Whether a neurotransmitter is excitatory or inhibitory is determined by the receptor's associated ion channel, not by the transmitter molecule itself. For example, glutamate is excitatory because ionotropic glutamate receptors are cation channels that depolarize the membrane, while GABA is inhibitory because GABA-A receptors are Cl⁻ channels that typically hyperpolarize (or shunt) the membrane. The same transmitter binding different receptor subtypes can, in principle, produce different or even opposing physiological effects.

### Diagram: Ionotropic vs. Metabotropic Signal Transduction

```mermaid
flowchart LR
    L[Neurotransmitter Binds Receptor]
    L --> A[Ionotropic Receptor]
    L --> B[Metabotropic Receptor]

    A --> A1[Channel Pore Opens Directly]
    A1 --> A2[Ion Flux: Na+/K+/Cl-/Ca2+]
    A2 --> A3[Fast Membrane Potential Change<br/>ms timescale]

    B --> B1[G-protein Activation]
    B1 --> B2[Effector Enzyme Modulated<br/>Adenylyl Cyclase / PLC]
    B2 --> B3[Second Messenger Cascade<br/>cAMP / IP3-DAG]
    B3 --> B4[Slow, Modulatory Response<br/>sec to min timescale]
```

### Worked Example

**Scenario**: A glutamatergic synapse releases glutamate onto a postsynaptic spine containing both AMPA and NMDA receptors, with the membrane initially at resting potential (−70 mV).

**Step-by-step**:

1. Glutamate binds AMPA receptors, opening Na⁺/K⁺ channels; net Na⁺ influx depolarizes the local membrane.
2. Glutamate also binds NMDA receptors, but at resting potential the channel pore is occluded by extracellular Mg²⁺ — negligible current flows.
3. If AMPA-driven depolarization is sufficient (often requiring summation from repeated or multiple synaptic inputs), the Mg²⁺ block is electrostatically expelled from the NMDA channel.
4. With both glutamate bound and the Mg²⁺ block relieved, the NMDA channel conducts Na⁺, K⁺, and notably Ca²⁺.
5. Ca²⁺ influx activates intracellular kinases (e.g., CaMKII), initiating molecular cascades associated with long-term potentiation.

This coincidence-detection property (requiring both ligand binding and depolarization) is why NMDA receptors are often described as molecular correlates of associative learning. [Inference: the precise causal sufficiency of NMDA-dependent LTP for behavioral learning in vivo remains an active research question and is not established with the same certainty as the receptor's biophysical gating mechanism.]

### Clinical and Pharmacological Correlates

- **Benzodiazepines**: Positive allosteric modulators at GABA-A receptors, increasing Cl⁻ channel opening frequency.
- **SSRIs**: Block SERT, increasing synaptic serotonin availability.
- **L-DOPA**: Dopamine precursor used in Parkinson's disease to compensate for nigrostriatal dopaminergic neuron loss.
- **Curare/succinylcholine**: Block or desensitize nicotinic receptors at the neuromuscular junction, producing paralysis.
- **Ketamine/PCP**: NMDA receptor channel blockers (open-channel blockers acting within the pore).

### Related Topics

- Synaptic vesicle cycle and calcium-triggered exocytosis
- Receptor desensitization and downregulation
- Long-term potentiation and long-term depression
- Second messenger systems (cAMP/PKA and IP₃/DAG/PKC pathways)
- Neuromuscular junction physiology
- Presynaptic autoreceptors and feedback inhibition
- Pharmacology of psychoactive drugs at neurotransmitter systems