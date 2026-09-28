## Smooth and Cardiac Muscle


### Overview

Smooth and cardiac muscle are the two non-skeletal muscle types, both composed of involuntarily controlled contractile tissue but differing substantially from skeletal muscle — and from each other — in cellular structure, excitation-contraction coupling mechanisms, and regulatory control. Both retain the fundamental actin-myosin cross-bridge cycling mechanism underlying force generation, but each has evolved distinct structural and regulatory adaptations suited to its physiological role: rhythmic, high-force pumping in the heart, versus sustained, graded, and often autonomous tone in hollow visceral organs and vasculature.

---

## Part I: Cardiac Muscle

### Structural Features

- Composed of individual, mononucleated (or occasionally binucleated) cells called **cardiomyocytes**, joined end-to-end and laterally by specialized junctional complexes called **intercalated discs**.
- Intercalated discs contain three principal junction types:
  - **Desmosomes**: provide mechanical adhesion between adjacent cells, resisting the mechanical stress of repeated contraction.
  - **Fascia adherens**: anchor actin filaments to the membrane, providing structural continuity of the contractile apparatus across cell boundaries.
  - **Gap junctions**: composed of connexin proteins (predominantly connexin-43 in ventricular myocardium), providing low-resistance electrical continuity between adjacent cells, enabling the heart to function as an electrical syncytium — depolarization spreads directly from cell to cell without requiring a chemical synapse at every junction.
- Cardiomyocytes retain the sarcomeric striation pattern of skeletal muscle, reflecting the shared fundamental actin-myosin contractile mechanism.

### Cardiac Excitation-Contraction Coupling: Calcium-Induced Calcium Release (CICR)

- Cardiac T-tubules contain **L-type Ca²⁺ channels (DHPR)**, but unlike skeletal muscle, cardiac DHPR is not mechanically coupled to the SR ryanodine receptor (**RyR2**).
- Depolarization opens cardiac DHPR, allowing a small extracellular Ca²⁺ influx; this influx itself, rather than a direct mechanical/conformational link, triggers RyR2 to open and release the much larger intracellular Ca²⁺ store from the SR — this chemically triggered mechanism is termed **calcium-induced calcium release (CICR)**.
- Because cardiac contraction depends on this initial extracellular Ca²⁺ influx, cardiac muscle (unlike skeletal muscle) cannot contract in the complete absence of extracellular Ca²⁺.

$$\text{Ca}^{2+}_{extracellular} \xrightarrow{\text{L-type channel}} \text{small Ca}^{2+} \text{ influx} \xrightarrow{\text{triggers}} \text{RyR2 opens} \rightarrow \text{large SR Ca}^{2+} \text{ release}$$

### Cardiac Pacemaker Activity and Conduction

- Specialized **autorhythmic cells** (notably in the sinoatrial node) generate spontaneous action potentials via a slow spontaneous depolarization ("funny current," $I_f$, mediated by HCN channels) during diastole, without requiring external neural input to initiate each beat — this **intrinsic automaticity** is a defining feature distinguishing cardiac muscle from both skeletal and most smooth muscle.
- Autonomic input (sympathetic and parasympathetic) modulates heart rate and contractility but is not required to initiate contraction, unlike skeletal muscle's absolute dependence on somatic motor neuron input.

```mermaid
flowchart TD
    A[SA node spontaneous depolarization] --> B[Action potential spreads via gap junctions]
    B --> C[L-type Ca2+ channel opens: small extracellular Ca2+ influx]
    C --> D[RyR2 activation: CICR - large SR Ca2+ release]
    D --> E[Ca2+ binds Troponin C]
    E --> F[Cross-bridge cycling: sarcomeric contraction]
    F --> G[SERCA2a reuptake + Na/Ca exchanger extrusion]
    G --> H[Relaxation]
```

---

## Part II: Smooth Muscle

### Structural Features

- Lacks the organized sarcomeric striation of skeletal and cardiac muscle (hence "smooth"), though it contains the same fundamental actin and myosin proteins, arranged in a less rigidly ordered lattice.
- Thin filaments attach to **dense bodies** (cytoplasmic) and **dense plaques** (membrane-associated), which are functionally analogous to Z-discs, anchoring the contractile apparatus and transmitting force to the cell membrane and extracellular matrix.
- Two principal functional subtypes:
  - **Single-unit (visceral) smooth muscle**: cells are electrically coupled via gap junctions, functioning as a syncytium (e.g., intestinal wall, uterus, most blood vessels), often exhibiting spontaneous, myogenic pacemaker activity independent of neural input.
  - **Multi-unit smooth muscle**: cells are largely electrically independent, each individually innervated, allowing fine, graded, independently controlled contraction (e.g., iris muscles, piloerector muscles, ductus deferens).

### Smooth Muscle Excitation-Contraction Coupling

- Smooth muscle contraction can be triggered by multiple, non-exclusive mechanisms: membrane depolarization (electromechanical coupling), receptor-mediated signaling without necessarily requiring depolarization (pharmacomechanical coupling), and myogenic stretch-activation.
- Ca²⁺ enters via voltage-gated Ca²⁺ channels (electromechanical coupling) and/or is released from the sarcoplasmic reticulum via IP₃-receptor activation downstream of Gq-coupled receptor signaling (pharmacomechanical coupling, e.g., in response to norepinephrine acting on α1-adrenergic receptors).
- Critically, smooth muscle lacks troponin. Instead, Ca²⁺ regulation operates via a distinct molecular pathway:
  1. Ca²⁺ binds **calmodulin**, forming a Ca²⁺-calmodulin complex.
  2. Ca²⁺-calmodulin activates **myosin light-chain kinase (MLCK)**.
  3. MLCK phosphorylates the myosin regulatory light chain, which is required for myosin to bind actin and cycle cross-bridges — the inverse regulatory logic compared to striated muscle, where regulation occurs at the thin filament (troponin-tropomyosin), not the thick filament.
  4. Relaxation requires **myosin light-chain phosphatase (MLCP)** to dephosphorylate the light chain, terminating cross-bridge cycling.

$$\text{Ca}^{2+} + \text{calmodulin} \rightarrow \text{Ca}^{2+}\text{-CaM} \xrightarrow{\text{activates}} \text{MLCK} \xrightarrow{\text{phosphorylates}} \text{myosin light chain} \rightarrow \text{cross-bridge cycling}$$

### Diagram: Smooth Muscle vs. Striated Muscle Regulation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 240">
<text x="260" y="20" font-size="14" font-weight="bold" text-anchor="middle">Thin-Filament vs. Thick-Filament Regulation (svg_diagram)</text>
<text x="40" y="50" font-size="12" font-weight="bold">Striated muscle (thin-filament regulation)</text>
<rect x="40" y="60" width="200" height="20" fill="#3a6fd8" />
<text x="45" y="75" font-size="9" fill="white">Ca2+ binds Troponin C on actin</text>
<rect x="40" y="90" width="200" height="20" fill="#c9432c" />
<text x="45" y="105" font-size="9" fill="white">Tropomyosin shifts, myosin binds freely</text>
<text x="280" y="50" font-size="12" font-weight="bold">Smooth muscle (thick-filament regulation)</text>
<rect x="280" y="60" width="200" height="20" fill="#3a6fd8" />
<text x="285" y="75" font-size="9" fill="white">Ca2+ binds calmodulin</text>
<rect x="280" y="90" width="200" height="20" fill="#e8a13a" />
<text x="285" y="105" font-size="9" fill="black">MLCK phosphorylates myosin light chain</text>
<rect x="280" y="120" width="200" height="20" fill="#c9432c" />
<text x="285" y="135" font-size="9" fill="white">Phosphorylated myosin cycles on actin</text>
</svg>

### The Latch State

- A distinctive feature of smooth muscle allowing sustained, low-energy-cost tension maintenance: as MLCK activity declines (following a fall in Ca²⁺-calmodulin), a proportion of myosin cross-bridges become dephosphorylated while still attached to actin, cycling extremely slowly ("latched"), maintaining tension with minimal ATP consumption.
- This mechanism is physiologically important for tissues requiring sustained tone with low metabolic cost, such as vascular smooth muscle maintaining vessel diameter over prolonged periods.
- [Inference] The precise molecular basis distinguishing the latch state from simple rigor is still debated in some detail, though the prevailing model involves dephosphorylated but still-attached (slowly cycling) cross-bridges rather than a rigor-like permanently locked state.

### Comparative Summary

| Feature | Skeletal | Cardiac | Smooth |
| --- | --- | --- | --- |
| Striations | Present | Present | Absent |
| Nuclei | Multinucleated | Mono/binucleated | Mononucleated |
| Control | Voluntary | Involuntary | Involuntary |
| Ca²⁺ trigger source | SR (mechanical DHPR-RyR1 coupling) | Extracellular influx triggers SR release (CICR) | SR (IP₃) and/or extracellular influx |
| Ca²⁺ sensor | Troponin C (thin filament) | Troponin C (thin filament) | Calmodulin (thick filament, via MLCK) |
| Intrinsic pacemaker activity | Absent | Present (SA node) | Present in single-unit type |
| Gap junctions | Absent | Present | Present (single-unit type) |
| Fatigue resistance | Fiber-type dependent | Very high (continuous, oxidative) | Very high (latch state) |

### Clinical Correlations

- **Arrhythmias and gap junction dysfunction**: Connexin-43 mutations or acquired gap junction remodeling (e.g., post-myocardial infarction fibrosis) can disrupt normal electrical propagation through the cardiac syncytium, predisposing to reentrant arrhythmias.
- **Calcium channel blockers**: Pharmacologically exploit the distinct E-C coupling dependence on extracellular Ca²⁺ influx in cardiac and smooth (particularly vascular) muscle to reduce contractility and vascular tone, with comparatively limited direct effect on skeletal muscle, which does not require extracellular Ca²⁺ influx to trigger contraction.
- **Preeclampsia and vascular smooth muscle dysregulation**: [Inference] Altered vascular smooth muscle tone regulation, potentially involving impaired latch-state or nitric oxide-mediated relaxation pathways, is implicated in the pathophysiology, though the condition is understood to be multifactorial and involve additional placental and systemic contributors beyond smooth muscle regulation alone.

**Related Topics**

- Cardiac action potential phases and ion channel basis of automaticity
- Vascular smooth muscle regulation and blood pressure control
- Autonomic nervous system modulation of cardiac and smooth muscle
- Gap junction structure and connexin biology
- Comparative pharmacology of Ca²⁺ channel blockers across muscle types