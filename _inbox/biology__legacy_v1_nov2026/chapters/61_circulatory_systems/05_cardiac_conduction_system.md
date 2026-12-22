## Cardiac Conduction System


### Overview

The **cardiac conduction system** is a network of specialized cardiomyocytes that initiates and distributes the electrical impulses coordinating each heartbeat. Unlike skeletal muscle, which depends on motor neuron input, the heart is **myogenic**: it generates its own rhythmic excitation. The conduction system ensures that the atria contract before the ventricles, that the ventricles contract in a synchronized, apex-to-base sequence, and that heart rate can be adjusted to meet physiological demand.

**Key Points**

- The **sinoatrial (SA) node** is the dominant pacemaker because it has the fastest spontaneous depolarization rate.
- The **atrioventricular (AV) node** delays the impulse (~0.1 s) so that ventricular filling can finish before ventricular contraction.
- The **His–Purkinje system** conducts impulses rapidly (up to ~2–4 m/s) to produce near-simultaneous ventricular depolarization.
- Electrical continuity between atria and ventricles exists normally only through the AV node and bundle of His, because the fibrous cardiac skeleton insulates the rest of the AV junction.
- Autonomic input does not initiate the heartbeat; it modulates rate (chronotropy), conduction velocity (dromotropy), and contractility (inotropy).

---

### Prerequisite Refreshers

- **Membrane potential:** The voltage difference across a cell membrane, set by ion concentration gradients and selective permeability. Cardiomyocytes have a resting potential of about −85 to −90 mV; nodal cells are less negative.
- **Gap junctions:** Channels formed by connexin proteins (e.g., Cx43, Cx40, Cx45) that permit ionic current to pass directly between adjacent cells, allowing the myocardium to function as a functional syncytium.
- **Intercalated discs:** Cell-to-cell junctions of cardiac muscle that contain gap junctions, desmosomes, and fascia adherens.
- **Cardiac skeleton:** A dense fibrous framework surrounding the valve orifices; it electrically insulates atria from ventricles.

---

### Anatomy of the Conduction System

```mermaid
flowchart TD
    SA[SA node: primary pacemaker] --> INT[Internodal and interatrial pathways: Bachmann's bundle]
    INT --> AV[AV node: conduction delay]
    AV --> HIS[Bundle of His]
    HIS --> LBB[Left bundle branch]
    HIS --> RBB[Right bundle branch]
    LBB --> LAF[Left anterior fascicle]
    LBB --> LPF[Left posterior fascicle]
    LAF --> PUR[Purkinje fibers]
    LPF --> PUR
    RBB --> PUR
    PUR --> VM[Ventricular myocardium]
```

#### Sinoatrial (SA) Node

- **Location:** Subepicardial region at the junction of the superior vena cava and right atrium, near the superior end of the **crista terminalis**.
- **Size:** Approximately 10–20 mm long and 2–3 mm thick in adult humans [Inference: dimensions vary among individuals and studies].
- **Cell types:** Small, pale pacemaker cells with few myofibrils, sparse organelles for contraction, and low gap-junction density (mainly Cx45 and Cx30.2), embedded in a connective tissue matrix.
- **Blood supply:** The SA nodal artery, arising from the right coronary artery in about 60% of humans and from the left circumflex in the remainder.
- **Intrinsic rate:** About 100 beats per minute in denervated adult human hearts; resting rates of 60–80 bpm reflect dominant vagal tone.

#### Atrial Conduction Pathways

- Impulses spread cell to cell across the atrial myocardium at ~0.3–1 m/s.
- Preferential conduction routes, including **Bachmann's bundle** (interatrial band carrying the impulse to the left atrium), speed activation. The existence of discrete anatomically defined "internodal tracts" has been debated; the term describes preferential, not insulated, pathways.

#### Atrioventricular (AV) Node

- **Location:** Within the **triangle of Koch** in the right atrium, bounded by the tendon of Todaro, the septal leaflet of the tricuspid valve, and the coronary sinus ostium.
- **Zones:** Transitional (atrionodal), compact, and penetrating regions.
- **Blood supply:** The AV nodal artery, typically from the right coronary artery in right-dominant hearts (~80–90%).
- **Intrinsic rate:** ~40–60 bpm, serving as a subsidiary pacemaker.
- **Conduction velocity:** ~0.02–0.05 m/s, the slowest in the heart.

#### Bundle of His, Bundle Branches, and Purkinje Fibers

- **Bundle of His (atrioventricular bundle):** Penetrates the central fibrous body and membranous septum; the only normal electrical bridge between atria and ventricles.
- **Right bundle branch (RBB):** Passes down the right side of the interventricular septum, through the **moderator band** to the anterior papillary muscle.
- **Left bundle branch (LBB):** Fans out on the left side of the septum into the **left anterior** and **left posterior fascicles** (with an inconsistent septal fascicle in many hearts).
- **Purkinje fibers:** Large-diameter, glycogen-rich cells with sparse myofibrils and abundant gap junctions, forming a subendocardial network. They have the fastest conduction in the heart (~2–4 m/s).

#### Summary Table of Components

| Component | Intrinsic rate (bpm, approx.) | Conduction velocity (m/s, approx.) | Primary role |
| --- | --- | --- | --- |
| SA node | 60–100 | 0.01–0.1 (within node) | Primary pacemaker |
| Atrial myocardium | n/a | 0.3–1.0 | Atrial activation |
| AV node | 40–60 | 0.02–0.05 | Delay and filter |
| Bundle of His | 40–60 | 1–2 | Atrioventricular link |
| Bundle branches | 20–40 | 1–3 | Septal and ventricular distribution |
| Purkinje fibers | 20–40 | 2–4 | Rapid ventricular activation |
| Ventricular myocardium | n/a | 0.3–1.0 | Contraction |

Reported values vary by species, preparation, and measurement method.

---

### Electrophysiology of Cardiac Cells

Cardiac cells show two principal action potential types: **fast-response** (atrial and ventricular myocytes, His–Purkinje) and **slow-response** (SA and AV nodal cells).

#### Pacemaker (Slow-Response) Action Potential

Nodal cells have no stable resting potential. Instead, they show **phase 4 spontaneous diastolic depolarization**, which drives the membrane toward threshold.

| Phase | Event | Main currents |
| --- | --- | --- |
| **Phase 4** | Slow diastolic depolarization (maximum diastolic potential ~−60 mV) | $I_f$ (funny current, HCN channels, mixed $Na^+/K^+$ inward), $I_{Ca,T}$, decay of $I_K$, and the $Na^+/Ca^{2+}$ exchanger driven by spontaneous sarcoplasmic reticulum $Ca^{2+}$ release |
| **Phase 0** | Upstroke (slow) | $I_{Ca,L}$ (L-type $Ca^{2+}$ channels) |
| **Phase 3** | Repolarization | $I_K$ (delayed rectifier, $I_{Kr}$ and $I_{Ks}$) |

Nodal cells lack a prominent phase 1 and phase 2. The mechanism of automaticity is described as a coupling of the **membrane clock** (surface ion channels) and the **calcium clock** (rhythmic sarcoplasmic reticulum $Ca^{2+}$ release); the relative contribution of each remains an active research topic.

#### Ventricular (Fast-Response) Action Potential

| Phase | Event | Main currents |
| --- | --- | --- |
| **Phase 4** | Resting potential (~−90 mV) | $I_{K1}$ (inward rectifier) |
| **Phase 0** | Rapid upstroke | $I_{Na}$ (fast voltage-gated $Na^+$ channels) |
| **Phase 1** | Early partial repolarization | $I_{to}$ (transient outward $K^+$) |
| **Phase 2** | Plateau (~200–300 ms) | $I_{Ca,L}$ balanced by $I_K$ |
| **Phase 3** | Repolarization | $I_{Kr}$, $I_{Ks}$, $I_{K1}$ |

#### Schematic Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" width="680" height="300" font-family="Arial, Helvetica, sans-serif">
<title>Pacemaker vs Ventricular Action Potential (svg_diagram)</title>
<text x="340" y="20" font-size="15" font-weight="bold" text-anchor="middle">Pacemaker vs Ventricular Action Potential (svg_diagram)</text>

<text x="170" y="42" font-size="12" font-weight="bold" text-anchor="middle">SA node cell</text>
<line x1="40" y1="60" x2="40" y2="250" stroke="#333" stroke-width="1.5" />
<line x1="40" y1="250" x2="320" y2="250" stroke="#333" stroke-width="1.5" />
<line x1="40" y1="190" x2="320" y2="190" stroke="#aaa" stroke-dasharray="4,3" />
<text x="330" y="193" font-size="9" fill="#555">Threshold</text>
<polyline points="40,215 90,190 105,95 130,105 170,200 180,225 230,190 245,95 270,105 310,200" fill="none" stroke="#1f4e79" stroke-width="2.5" />
<text x="60" y="235" font-size="9" fill="#1f4e79">Phase 4</text>
<text x="108" y="85" font-size="9" fill="#1f4e79">Phase 0</text>
<text x="135" y="140" font-size="9" fill="#1f4e79">Phase 3</text>
<text x="15" y="160" font-size="9" transform="rotate(-90 15 160)" text-anchor="middle">Membrane potential</text>

<text x="510" y="42" font-size="12" font-weight="bold" text-anchor="middle">Ventricular myocyte</text>
<line x1="390" y1="60" x2="390" y2="250" stroke="#333" stroke-width="1.5" />
<line x1="390" y1="250" x2="660" y2="250" stroke="#333" stroke-width="1.5" />
<polyline points="390,235 440,235 450,75 460,95 475,100 560,105 590,140 610,235 660,235" fill="none" stroke="#8b1a1a" stroke-width="2.5" />
<text x="400" y="228" font-size="9" fill="#8b1a1a">Phase 4</text>
<text x="418" y="130" font-size="9" fill="#8b1a1a">Phase 0</text>
<text x="460" y="70" font-size="9" fill="#8b1a1a">Phase 1</text>
<text x="500" y="95" font-size="9" fill="#8b1a1a">Phase 2 (plateau)</text>
<text x="595" y="190" font-size="9" fill="#8b1a1a">Phase 3</text>
<text x="365" y="160" font-size="9" transform="rotate(-90 365 160)" text-anchor="middle">Membrane potential</text>
<text x="340" y="285" font-size="10" text-anchor="middle">Time (not to scale; schematic only)</text>
</svg>

The SA node trace rises gradually in phase 4 until threshold, while the ventricular trace sits at a stable resting potential until stimulated and exhibits a long plateau.

---

### Impulse Propagation Sequence

1. **SA node firing:** Spontaneous depolarization reaches threshold and the impulse is conducted into the surrounding atrial myocardium.
2. **Atrial activation:** Right atrial activation precedes left; the wave spreads over roughly 80–100 ms. This corresponds to the **P wave**.
3. **AV nodal delay:** ~100 ms of slow conduction; this corresponds to most of the **PR segment** and produces the isoelectric line.
4. **His bundle and bundle branches:** Rapid conduction; the impulse activates the **interventricular septum first** (left-to-right septal depolarization), then the ventricular apex.
5. **Purkinje activation:** The impulse reaches the subendocardium across both ventricles nearly simultaneously.
6. **Ventricular myocardial spread:** Depolarization proceeds from endocardium to epicardium and from apex to base, producing the **QRS complex** (~80–100 ms total duration in healthy adults).
7. **Ventricular repolarization:** Typically epicardium to endocardium, producing the **T wave**.

**Example**

Conduction time estimate for a simplified path in an adult human:

| Segment | Approx. duration |
| --- | --- |
| SA node to atrial activation | ~30–50 ms |
| AV nodal delay | ~70–100 ms |
| His–Purkinje conduction | ~40 ms |
| Ventricular activation (QRS) | ~80–100 ms |

These values are representative; actual timings differ with age, autonomic state, and species.

---

### Mechanisms Underlying Key Properties

#### Automaticity

The ability of a cell to spontaneously reach threshold. The rate of firing depends on:

- The slope of phase 4.
- The level of maximum diastolic potential.
- The threshold potential.

The SA node's phase 4 is steeper than that of the AV node or Purkinje fibers, so the SA node reaches threshold first and **overdrive suppresses** lower pacemakers, which are reset by each incoming impulse before they can fire spontaneously.

#### Conduction Velocity

Determined by:

- **Upstroke velocity** ($dV/dt_{max}$) of the action potential; fast $Na^+$-channel-dependent upstrokes conduct faster than $Ca^{2+}$-dependent ones.
- **Cell diameter** (larger cells have lower internal resistance).
- **Gap-junction coupling** (density and connexin isoform).
- **Tissue architecture** (fiber orientation and anisotropy).

In cable-theory terms, the length constant $\lambda$ depends on membrane and axial resistances:

$$\lambda = \sqrt{\frac{r_m}{r_i}}$$

where $r_m$ is membrane resistance per unit length and $r_i$ is intracellular axial resistance per unit length. Larger $\lambda$ favors faster, safer propagation.

#### Refractoriness

- **Effective refractory period (ERP):** The interval after an action potential during which a new propagating impulse cannot be initiated. It protects the heart from tetanic contraction.
- **Relative refractory period (RRP):** A stronger-than-normal stimulus can initiate an action potential.
- The AV node shows **decremental conduction**: the premature impulse is conducted more slowly, providing a filter against rapid atrial rates (e.g., in atrial fibrillation).

#### Excitability and Safety Factor

The **safety factor** is the ratio of current generated by the activated tissue to the current needed to excite the next tissue. Values above 1 allow reliable conduction; reduced safety factor (e.g., from ischemia or fibrosis) can cause conduction block.

---

### Autonomic Modulation

| Parameter | Sympathetic (β1-adrenergic) | Parasympathetic (M2 muscarinic) |
| --- | --- | --- |
| Neurotransmitter | Norepinephrine (and circulating epinephrine) | Acetylcholine |
| Second messenger | ↑ cAMP, ↑ PKA | ↓ cAMP; $G_{\beta\gamma}$ activates $I_{K,ACh}$ |
| SA node effect | ↑ slope of phase 4, ↑ rate | ↓ slope of phase 4, hyperpolarization, ↓ rate |
| AV node effect | ↑ conduction velocity, ↓ delay | ↑ delay, may cause block at high intensity |
| Atrial/ventricular effects | ↑ contractility, shorter action potential | ↓ atrial contractility; sparse ventricular effect |

- **Resting vagal tone** dominates; blocking vagal input in healthy adults raises heart rate toward the intrinsic rate.
- Approximate intrinsic rate in humans can be estimated by an age-related formula (e.g., $118.1 - 0.57 \times age$ bpm), though this is a population estimate [Inference: individual values vary].
- **Heart rate variability (HRV)** reflects the dynamic balance of autonomic inputs on the SA node.

#### Neural Pathways

- **Sympathetic:** Preganglionic neurons in the upper thoracic spinal cord (T1–T4/5) synapse in cervical and stellate ganglia; postganglionic fibers reach nodes and myocardium.
- **Parasympathetic:** Vagus nerve (cranial nerve X) preganglionic fibers synapse on intracardiac ganglia; the right vagus mainly influences the SA node and the left vagus mainly influences the AV node.

---

### The Electrocardiogram (ECG) as a Window on Conduction

| ECG component | Electrical event | Normal adult human duration (approx.) |
| --- | --- | --- |
| **P wave** | Atrial depolarization | < 120 ms |
| **PR interval** | Atrial depolarization plus AV nodal delay | 120–200 ms |
| **QRS complex** | Ventricular depolarization | 80–100 ms (< 120 ms) |
| **ST segment** | Plateau phase of ventricular action potentials | Isoelectric |
| **T wave** | Ventricular repolarization | Variable |
| **QT interval** | Total ventricular depolarization and repolarization | ~350–440 ms; rate-dependent |

The heart-rate-corrected QT interval can be estimated with **Bazett's formula**:

$$QT_c = \frac{QT}{\sqrt{RR}}$$

where $QT$ and $RR$ are in seconds. Bazett's correction overcorrects at high heart rates and undercorrects at low ones, so other formulas (Fridericia, Framingham) are used in many contexts.

**Example**

For $QT = 0.36\ s$ and $HR = 75\ bpm$:

$$RR = \frac{60}{75} = 0.8\ s$$



$$QT_c = \frac{0.36}{\sqrt{0.8}} \approx 0.402\ s = 402\ ms$$

**Output**

```plaintext
RR  = 0.80 s
QTc = 0.402 s (402 ms)
```

#### Mean Electrical Axis

The mean QRS axis reflects the average direction of ventricular depolarization in the frontal plane. In healthy adults it typically lies between about −30° and +90°. Left or right axis deviation can accompany conduction abnormalities, ventricular hypertrophy, or infarction.

---

### Computational Illustration

A minimal Python example estimating heart rate, PR delay contribution, and QTc from timing values:

```python
import math

def conduction_summary(rr_s, qt_s, pr_s, qrs_s):
    hr = 60.0 / rr_s
    qtc_bazett = qt_s / math.sqrt(rr_s)
    return {
        "HR_bpm": round(hr, 1),
        "PR_ms": round(pr_s * 1000),
        "QRS_ms": round(qrs_s * 1000),
        "QTc_Bazett_ms": round(qtc_bazett * 1000),
    }

print(conduction_summary(rr_s=0.8, qt_s=0.36, pr_s=0.16, qrs_s=0.09))
```

**Output**

```plaintext
{'HR_bpm': 75.0, 'PR_ms': 160, 'QRS_ms': 90, 'QTc_Bazett_ms': 402}
```

---

### Subsidiary Pacemakers and Escape Rhythms

If the SA node fails or its impulses are blocked, lower pacemakers take over (**escape rhythms**):

| Escape source | Typical rate (bpm) | ECG features |
| --- | --- | --- |
| Atrial focus | 60–80 | Abnormal P wave morphology |
| AV junction | 40–60 | Narrow QRS, P wave absent, inverted, or retrograde |
| Ventricular (Purkinje) | 20–40 | Wide QRS |

Slower escape rhythms from lower sites are less reliable; ventricular escape rhythms are unstable and often insufficient to maintain adequate cardiac output.

---

### Developmental Origin

- During early development, the primitive heart tube shows pacemaker activity in its venous (inflow) pole, which later becomes the SA node.
- The transcription factors **Tbx3**, **Tbx18**, **Shox2**, and **Isl1** contribute to the pacemaker gene program, whereas **Nkx2-5** promotes working-myocardium phenotypes; the details of the regulatory networks are still under investigation.
- The AV node and His–Purkinje system derive from specialized myocardial lineages; Purkinje cells arise by recruitment of ventricular myocytes along the endocardial surface (a process influenced by endothelin and Notch signaling [Inference: signaling details come primarily from animal model studies]).
- Gap-junction isoform expression changes with development and differs across conduction compartments (e.g., Cx40 in the His–Purkinje system, Cx43 in the working ventricle, Cx45 in the nodes).

---

### Comparative Aspects

| Group | Conduction features |
| --- | --- |
| **Fish** | Pacemaker tissue in the sinus venosus; slower rates; no distinct His–Purkinje system |
| **Amphibians and reptiles** | Sinus venosus pacemaker; ventricular conduction mostly through trabecular myocardium |
| **Birds** | Well-developed Purkinje network penetrating the full ventricular wall thickness |
| **Mammals** | SA node, AV node, His bundle, bundle branches, and Purkinje fibers; in many species (e.g., sheep, cattle, pigs), Purkinje fibers penetrate deeply into the wall, whereas in humans and dogs they are mostly subendocardial |

Mammalian heart rate and the timing of conduction scale with body size; small mammals (e.g., mice) have very short PR and QRS durations and heart rates of 500–700 bpm.

---

### Pathophysiology and Clinical Correlates

#### Disorders of Impulse Formation

| Disorder | Mechanism |
| --- | --- |
| **Sinus bradycardia / tachycardia** | SA node rate below 60 or above 100 bpm; may be physiological (athletes, exercise) or pathological |
| **Sick sinus syndrome** | SA node dysfunction, often with fibrosis; causes bradycardia, pauses, or alternating bradycardia–tachycardia |
| **Ectopic foci** | Abnormal automaticity or triggered activity (early or delayed afterdepolarizations) outside the SA node |

#### Disorders of Conduction

| Disorder | Description |
| --- | --- |
| **First-degree AV block** | PR interval > 200 ms; every impulse conducted |
| **Second-degree AV block, Mobitz I (Wenckebach)** | Progressive PR prolongation until a beat is dropped (AV nodal decremental conduction) |
| **Second-degree AV block, Mobitz II** | Intermittent dropped beats without PR prolongation; usually infranodal and more likely to progress |
| **Third-degree (complete) AV block** | No AV conduction; atria and ventricles beat independently with a junctional or ventricular escape rhythm |
| **Right bundle branch block (RBBB)** | Delayed right ventricular activation; wide QRS with a characteristic rSR′ pattern in V1 |
| **Left bundle branch block (LBBB)** | Delayed left ventricular activation; wide QRS, with abnormal septal activation |
| **Fascicular blocks** | Block of the left anterior or posterior fascicle, altering the QRS axis |

#### Reentry and Tachyarrhythmias

Reentry requires (1) two conduction pathways, (2) unidirectional block in one, and (3) slow conduction in the other so that the tissue recovers before the circuit returns.

```mermaid
flowchart TD
    A[Impulse arrives at bifurcation] --> B[Pathway 1: unidirectional block]
    A --> C[Pathway 2: slow conduction]
    C --> D[Impulse reaches distal tissue]
    D --> E[Retrograde conduction up Pathway 1]
    E --> F[Tissue recovered from refractoriness]
    F --> A
```

- **AV nodal reentrant tachycardia (AVNRT):** Reentry using dual AV nodal pathways (fast and slow).
- **AV reentrant tachycardia (AVRT):** Uses an **accessory pathway** (e.g., bundle of Kent in **Wolff–Parkinson–White syndrome**) that bypasses the AV node, producing a short PR interval and a **delta wave** (slurred QRS upstroke).
- **Atrial fibrillation:** Chaotic atrial activation, often triggered by ectopic foci around the pulmonary vein ostia; the AV node's filtering restricts ventricular response, producing an irregularly irregular rhythm.
- **Ventricular tachycardia and fibrillation:** Reentry around scar tissue (e.g., post-infarction) or functional circuits; ventricular fibrillation causes loss of effective pumping and is lethal without prompt defibrillation.

#### Channelopathies

| Condition | Gene / channel | Consequence |
| --- | --- | --- |
| **Long QT syndrome (LQT1)** | *KCNQ1* ($I_{Ks}$) | Delayed repolarization; risk of torsades de pointes |
| **Long QT syndrome (LQT2)** | *KCNH2* ($I_{Kr}$) | As above |
| **Long QT syndrome (LQT3)** | *SCN5A* (gain of function, $I_{Na}$) | Persistent late sodium current |
| **Brugada syndrome** | *SCN5A* (loss of function, commonly) | ST elevation in right precordial leads, risk of ventricular arrhythmia |
| **Catecholaminergic polymorphic VT (CPVT)** | *RYR2*, *CASQ2* | Diastolic $Ca^{2+}$ leak; adrenergically triggered arrhythmia |

Genotype–phenotype relationships are complex, and penetrance varies.

#### Drug and Electrolyte Effects

- **Hyperkalemia:** Depolarizes resting potential, inactivates $Na^+$ channels, slows conduction; ECG shows peaked T waves, widened QRS, and eventually a sine-wave pattern.
- **Hypokalemia:** Prolongs repolarization; U waves appear and arrhythmia risk rises.
- **Hypocalcemia / hypercalcemia:** Lengthen / shorten the QT interval, respectively.
- **Vaughan Williams classification** of antiarrhythmics: Class I ($Na^+$ channel blockers), Class II (β-blockers), Class III ($K^+$ channel blockers), Class IV ($Ca^{2+}$ channel blockers); other agents (e.g., adenosine, digoxin) do not fit neatly into this scheme.

---

### Therapeutic Interventions Targeting Conduction

- **Pacemakers:** Implanted devices sense intrinsic activity and deliver electrical pulses via leads in the right atrium and/or ventricle (and sometimes the coronary sinus for **cardiac resynchronization therapy**). Conduction system pacing (His-bundle or left bundle branch area pacing) aims to engage the native conduction network for more physiological activation; clinical use is evolving.
- **Implantable cardioverter-defibrillators (ICDs):** Detect and terminate life-threatening ventricular arrhythmias through antitachycardia pacing or shocks.
- **Catheter ablation:** Destroys arrhythmogenic tissue (e.g., accessory pathways, the slow pathway in AVNRT, or pulmonary vein ostia for atrial fibrillation) using radiofrequency, cryothermal, or pulsed-field energy.
- **Antiarrhythmic drugs:** Modify ion-channel function, with potential for proarrhythmia.
- **Defibrillation and cardioversion:** A shock depolarizes myocardium simultaneously, terminating reentrant circuits and allowing the SA node to resume control.

---

### Experimental Methods

- **Surface ECG and Holter monitoring:** Noninvasive recording of electrical activity.
- **Intracardiac electrograms and electrophysiology studies:** Catheter-based mapping of activation sequence and conduction intervals (e.g., AH and HV intervals; the HV interval, typically ~35–55 ms, reflects His-to-ventricle conduction).
- **Patch clamp:** Records ionic currents from single isolated cardiomyocytes.
- **Optical mapping:** Uses voltage- and calcium-sensitive dyes to visualize propagation across tissue.
- **Computational models:** Hodgkin–Huxley-type and ionic models (e.g., Noble, Luo–Rudy, ten Tusscher) simulate cellular and tissue conduction.
- **Genetically modified animals and stem-cell-derived cardiomyocytes:** Used to study pacemaker gene function and channelopathies.

---

### Practical Study Examples

**Example: Why Does the AV Node Delay Matter?**

If the AV node conducted at the speed of the His–Purkinje system, ventricular contraction would start almost immediately after atrial contraction began, before the ventricles had received the atrial contribution to filling. The ~100 ms delay ensures that atrial systole finishes and that stroke volume is optimized.

**Example: Interpreting a Dropped Beat**

An ECG shows progressively lengthening PR intervals (e.g., 180, 220, 260 ms) followed by a P wave not followed by a QRS, after which the pattern resets. This matches **Mobitz I (Wenckebach)** second-degree block, consistent with decremental conduction in the AV node.

**Example: Predicting the Pacemaker After SA Node Failure**

If the SA node stops firing and the AV junction takes over, a narrow-QRS rhythm of about 40–60 bpm is expected, because the His bundle is activated normally and ventricular depolarization proceeds via the usual pathway.

---

### Summary of Structure–Function Pairings

| Structure | Key feature | Functional consequence |
| --- | --- | --- |
| SA node | Steep phase 4 slope, $I_f$, calcium clock | Dominant pacemaker |
| Atrial pathways | Preferential conduction, Bachmann's bundle | Coordinated atrial contraction |
| AV node | Small cells, few gap junctions, $Ca^{2+}$-dependent upstroke | Delay and filtering |
| Fibrous skeleton | Electrical insulation | Single AV conduction route |
| His bundle and bundle branches | Insulated, large-diameter fibers | Rapid, organized distribution |
| Purkinje fibers | Large diameter, high gap-junction density | Near-synchronous ventricular activation |
| Autonomic innervation | β1 and M2 receptor signaling | Rate and conduction modulation |

---

**Conclusion**

The cardiac conduction system couples intrinsic automaticity with an anatomically specialized sequence of delay and rapid distribution, ensuring efficient atrioventricular timing and synchronized ventricular contraction. Its function rests on the interplay of ion channels (such as $I_f$, $I_{Ca,L}$, $I_{Na}$, and potassium currents), gap-junction coupling, tissue architecture, and autonomic regulation. Disruption at any level, from channelopathies and fibrosis to ischemia and electrolyte disturbances, produces rhythm and conduction disorders that can be recognized on the ECG and treated with drugs, devices, or ablation.

**Related Topics**

- Cardiac action potentials and ion channel physiology
- Excitation–contraction coupling in cardiomyocytes
- Electrocardiogram (ECG) interpretation and lead systems
- Arrhythmia mechanisms and classification
- Autonomic regulation of heart rate and heart rate variability
- Pacemakers, ICDs, and cardiac resynchronization therapy
- Catheter ablation techniques
- Inherited arrhythmia syndromes and channelopathies
- Computational modeling of cardiac electrophysiology
- Regulation of cardiac output