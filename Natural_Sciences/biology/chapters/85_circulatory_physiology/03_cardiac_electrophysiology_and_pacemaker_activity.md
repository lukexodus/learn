## Cardiac Electrophysiology and Pacemaker Activity

### Overview

Cardiac electrophysiology describes how the heart generates and propagates the electrical impulses that trigger coordinated mechanical contraction. Unlike skeletal muscle, cardiac tissue is autorhythmic — specialized cells can spontaneously depolarize without external neural input — and the entire myocardium functions as an electrical syncytium due to gap junctions at intercalated discs.

### Cardiac Muscle Cell Types

Two functionally distinct populations exist:

- **Contractile (working) myocardial cells**: atrial and ventricular muscle, responsible for mechanical force generation. Make up the vast majority of cardiac mass.
- **Autorhythmic (pacemaker/conducting) cells**: specialized, non-contractile cells that generate and conduct electrical impulses. Comprise the sinoatrial (SA) node, atrioventricular (AV) node, bundle of His, bundle branches, and Purkinje fibers.

### The Cardiac Conduction System

**Key Points**

- SA node (right atrial wall, near superior vena cava): primary pacemaker, intrinsic rate ~60–100 bpm
- Internodal pathways: conduct impulse through atria to AV node
- AV node (floor of right atrium, near interatrial septum): imposes a ~100 ms conduction delay; intrinsic rate ~40–60 bpm
- Bundle of His: only electrical connection between atria and ventricles (annulus fibrosus is otherwise insulating)
- Left and right bundle branches: conduct down interventricular septum
- Purkinje fibers: rapid conduction network (~2–4 m/s) throughout ventricular myocardium; intrinsic rate ~20–40 bpm

The conduction delay at the AV node is functionally essential: it allows atrial contraction to complete before ventricular contraction begins, optimizing ventricular filling.

```mermaid
flowchart TD
    SA["SA Node<br/>(60-100 bpm)"] --> IA[Internodal Pathways]
    IA --> AV["AV Node<br/>(40-60 bpm)<br/>~100ms delay"]
    AV --> HIS[Bundle of His]
    HIS --> LBB[Left Bundle Branch]
    HIS --> RBB[Right Bundle Branch]
    LBB --> PF1["Purkinje Fibers<br/>(20-40 bpm)"]
    RBB --> PF2["Purkinje Fibers<br/>(20-40 bpm)"]
```

### Ionic Basis of the Pacemaker Potential

Autorhythmic cells lack a stable resting potential. Instead, they exhibit spontaneous slow diastolic depolarization (the "pacemaker potential") that drives the membrane from approximately -60 mV toward threshold (~-40 mV). Three principal currents contribute:

1. **Funny current ($I_f$)**: a mixed Na⁺/K⁺ inward current activated by hyperpolarization at the end of the preceding action potential. Carried by HCN (hyperpolarization-activated cyclic nucleotide-gated) channels. Provides the initial slow depolarization slope.
2. **T-type Ca²⁺ current ($I_{Ca,T}$)**: transient calcium current activated at more depolarized potentials during the later part of diastolic depolarization, contributing to the final approach to threshold.
3. **Decaying K⁺ current ($I_K$)**: outward potassium current from the prior action potential that progressively deactivates, removing a hyperpolarizing influence and allowing net inward current to dominate.

At threshold, **L-type Ca²⁺ channels** ($I_{Ca,L}$) open, producing the upstroke of the pacemaker action potential. This is a critical distinction from working myocardial cells, where the upstroke is driven by fast Na⁺ channels.

### Pacemaker Action Potential Phases (SA/AV Node)

| Phase | Name | Mechanism |
| --- | --- | --- |
| 4 | Spontaneous depolarization | $I_f$ (HCN channels) → $I_{Ca,T}$ → declining $I_K$ |
| 0 | Upstroke | $I_{Ca,L}$ (L-type Ca²⁺ channels) activate at threshold (~-40 mV) |
| 3 | Repolarization | $I_{Ca,L}$ inactivates; $I_K$ (delayed rectifier) activates, K⁺ efflux |

There is no true phase 1 or 2 (plateau) in nodal cells, distinguishing them from ventricular action potentials.

### Working Myocardial Action Potential (Contrast)

Ventricular/atrial contractile cells have a stable resting potential (~-90 mV) and a distinct five-phase action potential:

- **Phase 4**: stable resting potential, dominated by $I_{K1}$ (inward rectifier K⁺ current)
- **Phase 0**: rapid upstroke via fast voltage-gated Na⁺ channels ($I_{Na}$)
- **Phase 1**: brief early repolarization, transient outward K⁺ current ($I_{to}$)
- **Phase 2**: plateau, balance of inward $I_{Ca,L}$ and outward $I_K$ — this phase is responsible for the prolonged refractory period and prevents tetanic contraction
- **Phase 3**: repolarization, dominated by delayed rectifier K⁺ currents ($I_{Kr}$, $I_{Ks}$)

$$V_m(t) \approx V_{rest} + \sum_i g_i(t)(V_m - E_i)$$

where $g_i$ represents time- and voltage-dependent conductance for ion species $i$, and $E_i$ is that ion's Nernst equilibrium potential.

### Overdrive Suppression and Pacemaker Hierarchy

The SA node dominates because it has the fastest intrinsic rate of spontaneous depolarization. Latent pacemakers (AV node, Purkinje fibers) are continuously depolarized by the propagating SA impulse before they reach their own threshold — a phenomenon termed **overdrive suppression**. If the SA node fails or conduction is blocked, a subsidiary pacemaker escapes and assumes rhythm control at its own slower intrinsic rate (junctional escape rhythm ~40–60 bpm, ventricular escape rhythm ~20–40 bpm).

### Autonomic Modulation

**Key Points**

- **Sympathetic stimulation** (norepinephrine → β1-adrenergic receptors → increased cAMP): increases $I_f$ channel activity and shifts activation curve, steepens phase 4 slope, increases $I_{Ca,L}$ → positive chronotropy (increased heart rate) and positive dromotropy (faster AV conduction)
- **Parasympathetic stimulation** (acetylcholine → M2 muscarinic receptors): activates $I_{K,ACh}$ (increases K⁺ efflux, hyperpolarizes cell), decreases $I_f$ and $I_{Ca,L}$ via decreased cAMP → negative chronotropy and negative dromotropy. Vagal tone dominates at rest, which is why resting heart rate (~70 bpm) is below the SA node's fully intrinsic rate (~100 bpm, observed after complete autonomic blockade)

### Refractory Periods and Their Functional Role

Cardiac cells have long absolute refractory periods (ARP), roughly coincident with the plateau phase, during which no stimulus — regardless of strength — can elicit a new action potential. This is due to sustained inactivation of Na⁺ channels. The ARP in ventricular muscle (~200–250 ms) approximates the duration of mechanical contraction, which [Inference — established physiological principle, not directly measurable at the bedside] prevents tetanic summation and ensures the heart always relaxes between beats, permitting diastolic filling.

### Electrocardiographic Correlation

| ECG Feature | Electrical Event |
| --- | --- |
| P wave | Atrial depolarization |
| PR interval | AV nodal delay + conduction through atria |
| QRS complex | Ventricular depolarization |
| ST segment | Ventricular plateau (phase 2) |
| T wave | Ventricular repolarization |

The absence of a discrete deflection for SA/AV nodal depolarization on surface ECG reflects the small mass of nodal tissue relative to ventricular muscle.

### Clinical Correlates

- **Sick sinus syndrome**: SA node dysfunction, may require artificial pacemaker
- **AV block** (1st, 2nd, 3rd degree): impaired conduction through the AV node or His-Purkinje system; complete (3rd degree) block results in AV dissociation, ventricles driven by escape rhythm
- **Ivabradine**: selective $I_f$ channel blocker, reduces heart rate without affecting contractility — a direct pharmacological application of pacemaker current physiology
- Behavioral and pharmacologic effects on conduction velocity and rate can vary with electrolyte status (particularly K⁺ and Ca²⁺), autonomic tone, and drug interactions, and clinical presentation should not be inferred from mechanism alone.

### SVG: Pacemaker vs. Working Myocyte Action Potentials (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420">
<rect width="720" height="420" fill="#ffffff" />
<text x="360" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Pacemaker vs. Working Myocyte Action Potentials (svg_diagram)</text>

<line x1="60" y1="360" x2="680" y2="360" stroke="#333" stroke-width="1.5" />
<line x1="60" y1="60" x2="60" y2="360" stroke="#333" stroke-width="1.5" />
<text x="370" y="395" font-size="12" text-anchor="middle" fill="#333">Time (ms)</text>
<text x="25" y="210" font-size="12" text-anchor="middle" fill="#333" transform="rotate(-90 25 210)">Membrane Potential (mV)</text>

<line x1="60" y1="210" x2="680" y2="210" stroke="#bbb" stroke-dasharray="4,4" />
<text x="45" y="214" font-size="10" text-anchor="end" fill="#666">0</text>
<text x="45" y="100" font-size="10" text-anchor="end" fill="#666">+20</text>
<text x="45" y="330" font-size="10" text-anchor="end" fill="#666">-80</text>


<path d="M 100,300 L 130,300 L 145,100 L 175,110 L 260,120 L 300,320 L 340,300 L 680,300" fill="none" stroke="`#1a5fb4`" stroke-width="2.5" />

<text x="180" y="90" font-size="11" fill="`#1a5fb4`" font-weight="bold">Working Myocyte</text>

<text x="150" y="130" font-size="10" fill="`#1a5fb4`">0</text>

<text x="230" y="115" font-size="10" fill="`#1a5fb4`">2 (plateau)</text>

<text x="310" y="305" font-size="10" fill="`#1a5fb4`">3</text>



<path d="M 400,320 C 440,300 460,280 480,240 L 500,120 L 520,300 C 560,325 590,320 620,290" fill="none" stroke="`#c01c28`" stroke-width="2.5" />

<text x="410" y="345" font-size="11" fill="`#c01c28`" font-weight="bold">Pacemaker (SA node)</text>

<text x="435" y="255" font-size="10" fill="`#c01c28`">4 (I_f, I_Ca-T)</text>

<text x="490" y="150" font-size="10" fill="`#c01c28`">0 (I_Ca-L)</text>

<text x="555" y="310" font-size="10" fill="`#c01c28`">3 (I_K)</text>


<line x1="400" y1="240" x2="500" y2="240" stroke="#c01c28" stroke-dasharray="2,3" stroke-width="1" />
<text x="405" y="235" font-size="9" fill="#c01c28">threshold ~-40mV</text>

<rect x="560" y="60" width="14" height="14" fill="#1a5fb4" />
<text x="580" y="71" font-size="11" fill="#333">Ventricular myocyte</text>
<rect x="560" y="80" width="14" height="14" fill="#c01c28" />
<text x="580" y="91" font-size="11" fill="#333">SA nodal cell</text>
</svg>

### Related Topics

- Cardiac muscle excitation-contraction coupling and calcium-induced calcium release (CICR)
- Frank-Starling mechanism and ventricular preload
- Cardiac cycle: pressure-volume relationships and Wiggers diagram
- Arrhythmogenesis: reentry circuits, afterdepolarizations, and triggered activity
- Baroreceptor reflex and autonomic control of cardiac output
- Pharmacology of antiarrhythmic drugs (Vaughan Williams classification)