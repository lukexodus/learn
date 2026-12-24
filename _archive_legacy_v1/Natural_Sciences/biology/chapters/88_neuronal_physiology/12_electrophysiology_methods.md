## Electrophysiology Methods


### Overview

Electrophysiology encompasses the experimental techniques used to record and manipulate the electrical activity of neurons and neural circuits, spanning from single-channel current measurements to population-level field potentials. Method selection depends fundamentally on the spatial scale of interest (single channel, single cell, local circuit, or whole-brain) and whether the goal is recording, stimulation, or both.

### Patch-Clamp Recording

**Key Points**

- The foundational technique for high-resolution electrophysiology, using a glass micropipette (tip diameter ~1 μm) pressed against a cell membrane to form a high-resistance seal (gigaohm seal, or "gigaseal") that electrically isolates a patch of membrane and minimizes leak current.
- Enables measurement of currents at the single-channel to whole-cell level with high signal-to-noise ratio.

**Configurations**

| Configuration | Description | Typical Use |
| --- | --- | --- |
| Cell-attached | Pipette sealed to intact membrane, cell interior undisturbed | Single-channel currents in native intracellular environment |
| Whole-cell | Membrane patch ruptured, pipette solution continuous with cytoplasm | Whole-cell currents, intracellular access for dialysis or dye-filling |
| Inside-out | Patch excised, cytoplasmic face exposed to bath | Studying intracellular channel regulation, applying second messengers directly |
| Outside-out | Patch excised, extracellular face exposed to bath | Studying receptor pharmacology with rapid solution exchange |
| Perforated patch | Pore-forming antibiotics (e.g., amphotericin B) create ionic continuity without full rupture | Whole-cell recording while preserving intracellular signaling machinery |

**Recording Modes**

- **Voltage-clamp**: The membrane potential is held (clamped) at a command value by a feedback amplifier that injects whatever current is necessary to counteract the cell's own currents; the injected current is recorded and directly reflects the ionic current flowing across the membrane at that fixed voltage. Essential for isolating and characterizing specific ionic conductances independent of the confounding voltage changes those currents would otherwise produce.
- **Current-clamp**: A defined current (including zero) is injected into the cell, and the resulting membrane potential is recorded — the natural mode for observing action potentials, EPSPs/IPSPs, and other voltage phenomena as they would occur physiologically.

### Extracellular and Multi-Electrode Recording

**Key Points**

- **Extracellular single-unit recording**: A sharp or blunt electrode placed near (not inside) a neuron detects the extracellular voltage deflection accompanying action potentials, without direct intracellular access; lower fidelity for subthreshold events but far less invasive and more stable for chronic recording.
- **Multi-electrode arrays (MEAs)**: Grids of extracellular electrodes (in vitro on a culture dish, or in vivo as implanted silicon probes) enabling simultaneous recording from many neurons; spike sorting algorithms are then applied to assign detected extracellular waveforms to putative individual neurons based on waveform shape.
- **Tetrodes**: Bundles of four closely spaced electrodes exploiting the differential amplitude of a single neuron's spike across each of the four channels to improve spike-sorting accuracy relative to single electrodes.

### Field Potential Recordings

- **Local field potential (LFP)**: The low-frequency-filtered extracellular voltage signal, reflecting summed synaptic currents (and to a lesser extent other slow transmembrane currents) from many neurons in the volume surrounding the electrode, rather than individual spikes.
- **Electroencephalography (EEG)**: Scalp-surface recording of large-scale summed cortical field potentials, primarily reflecting synchronized postsynaptic potentials from large populations of pyramidal neurons with aligned dendritic orientation; high temporal resolution but limited spatial resolution and signal attenuation/distortion from intervening tissue.
- **Electrocorticography (ECoG)**: Direct recording from the cortical surface (subdural or epidural), bypassing the skull and scalp attenuation of EEG, at the cost of requiring surgical implantation.

### Sharp-Electrode Intracellular Recording

A precursor and complement to patch-clamp, using a very fine, high-resistance glass microelectrode (filled with an electrolyte solution) impaled directly through the cell membrane. Provides direct intracellular voltage access without requiring gigaseal formation, though generally with a lower signal-to-noise ratio and greater membrane damage than patch-clamp.

### Voltage-Clamp Current Isolation: Pharmacological and Ionic Substitution

**Key Points**

- Because whole-cell currents reflect the sum of multiple simultaneously active conductances, isolating a specific current typically requires combining voltage-clamp protocols with pharmacological blockers (e.g., tetrodotoxin to block voltage-gated Na⁺ channels, isolating K⁺ or Ca²⁺ currents) or ionic substitution (e.g., replacing extracellular Na⁺ with an impermeant cation).
- Subtraction protocols (e.g., comparing currents with and without a specific blocker present) are commonly used to computationally isolate the blocker-sensitive current component.

### Stimulation Techniques

- **Electrical stimulation**: Direct current or voltage pulses delivered via an electrode to depolarize nearby axons or somata; lacks cell-type specificity since all excitable elements near the electrode tip are activated indiscriminately.
- **Optogenetics**: Genetically targeted expression of light-sensitive ion channels or pumps (e.g., channelrhodopsin-2 for excitation, halorhodopsin or archaerhodopsin for inhibition) in specific, often genetically defined, neuronal populations, allowing millisecond-precision, cell-type-specific control of activity via light delivery (commonly through an implanted optical fiber).
- **Chemogenetics (e.g., DREADDs)**: Engineered receptors expressed in target neurons that are activated selectively by an otherwise inert exogenous ligand, providing cell-type-specific modulation with slower onset/offset kinetics than optogenetics but without requiring chronic light delivery hardware.

### Signal Processing Considerations

**Key Points**

- **Spike sorting**: Extracellular waveforms are typically processed through filtering (to isolate the spike-frequency band, commonly 300 Hz–6 kHz), thresholding or template matching for spike detection, and clustering algorithms (e.g., based on principal component analysis of waveform shape) to assign spikes to putative single units.
- **Series resistance compensation**: In whole-cell patch-clamp, the access resistance between the pipette and cell interior introduces a voltage error and slows the effective clamp speed; electronic series resistance compensation is applied to partially correct for this, though incomplete compensation remains a common source of measurement error, particularly for fast or large currents. [Inference: the specific degree of achievable compensation depends on amplifier hardware, cell geometry, and experimenter settings, and is not a fixed universal value.]

### Diagram: Patch-Clamp Configuration Derivation

```mermaid
flowchart TD
    GS[Gigaseal Formed - Cell-Attached] --> WC[Rupture Patch]
    GS --> IO[Pull Pipette Away]
    WC --> WholeCell[Whole-Cell Configuration]
    IO --> InsideOut[Inside-Out Configuration]
    WholeCell --> PullAway[Pull Pipette Away From Cell]
    PullAway --> OutsideOut[Outside-Out Configuration]
    GS --> Perf[Antibiotic Pore Formation]
    Perf --> PerfPatch[Perforated Patch Configuration]
```

### Worked Example

**Scenario**: A researcher wants to isolate and measure the voltage-gated Ca²⁺ current in a hippocampal pyramidal neuron using whole-cell voltage-clamp.

**Step-by-step**:

1. A gigaseal is formed on the soma using a patch pipette filled with an internal solution designed to block confounding K⁺ currents (e.g., substituting intracellular K⁺ with Cs⁺, which does not permeate most K⁺ channels).
2. The patch is ruptured to achieve whole-cell configuration, establishing electrical and chemical continuity between the pipette and cytoplasm.
3. Tetrodotoxin (TTX) is applied to the extracellular bath to block voltage-gated Na⁺ channels, eliminating the fast inward Na⁺ current that would otherwise contaminate the recording.
4. The membrane potential is stepped from a hyperpolarized holding potential (e.g., −80 mV) to a series of depolarized test potentials under voltage-clamp.
5. With Na⁺ and K⁺ currents pharmacologically and ionically suppressed, the remaining inward current at each test potential predominantly reflects Ca²⁺ influx through voltage-gated Ca²⁺ channels, allowing construction of a current-voltage (I-V) relationship characterizing the cell's Ca²⁺ conductance.

### Related Topics

- Voltage-gated ion channel biophysics and Hodgkin-Huxley modeling
- Spike-sorting algorithms and unit isolation quality metrics
- Optogenetic opsin variants and viral delivery strategies
- In vivo silicon probe and Neuropixels recording technology
- Series resistance and space-clamp error in voltage-clamp recording
- Local field potential current-source density analysis