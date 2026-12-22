## Regulation of Circulation


### Overview

Circulatory regulation is the set of control mechanisms that match blood flow and blood pressure to the metabolic demands of tissues. These mechanisms keep arterial pressure within a narrow range, redistribute cardiac output among organs, and adjust blood volume over longer periods. The system works as layered negative-feedback loops running on different time scales:

| Time scale | Dominant mechanisms | Typical effectors |
| --- | --- | --- |
| Beat to beat (milliseconds to seconds) | Autonomic reflexes (baroreflex), intrinsic cardiac mechanisms | Heart rate, contractility, arteriolar and venous tone |
| Minutes | Hormonal (catecholamines, angiotensin II, vasopressin), local metabolic and endothelial control | Vascular smooth muscle, kidney |
| Hours to days | Renal fluid-volume control, aldosterone, ANP/BNP | Blood volume, sodium and water balance |
| Weeks to months | Vascular remodeling, angiogenesis, cardiac hypertrophy | Vessel number and structure, ventricular mass |

Behavior described here is for typical healthy mammals (mostly humans). Quantitative values vary with species, age, fitness, posture and disease, and the numbers below are approximate teaching values.

### Foundational Hemodynamics

Regulation acts on a small set of physical variables. Each is defined briefly here because the rest of the topic builds on it.

**Cardiac output (CO)** is the volume of blood the ventricle ejects per minute:

$$CO = HR \times SV$$

where $HR$ is heart rate (beats/min) and $SV$ is stroke volume (mL/beat).

**Blood flow** through any vascular bed follows the circulatory analogue of Ohm's law:

$$Q = \frac{\Delta P}{R}$$

where $Q$ is flow, $\Delta P$ is the pressure difference across the bed and $R$ is vascular resistance.

**Mean arterial pressure (MAP)** is the time-averaged pressure driving flow through the systemic circuit:

$$MAP \approx CO \times TPR + CVP \approx CO \times TPR$$

where $TPR$ is total peripheral resistance and $CVP$ is central venous pressure (near 0 to 5 mmHg, so often neglected). A common bedside estimate is:

$$MAP \approx P_{diastolic} + \tfrac{1}{3}(P_{systolic} - P_{diastolic})$$

**Poiseuille's relation** shows why arterioles are the main resistance vessels. For laminar flow in a cylinder:

$$R = \frac{8 \eta L}{\pi r^{4}}$$

where $\eta$ is blood viscosity, $L$ is vessel length and $r$ is vessel radius. Resistance scales with $1/r^{4}$, so small changes in radius cause very large changes in resistance and flow.

**Capillary exchange** is governed by the Starling relationship:

$$J_v = K_f\left[(P_c - P_i) - \sigma(\pi_c - \pi_i)\right]$$

where $J_v$ is net fluid filtration, $K_f$ is the filtration coefficient, $P_c$ and $P_i$ are capillary and interstitial hydrostatic pressures, $\pi_c$ and $\pi_i$ are capillary and interstitial oncotic pressures, and $\sigma$ is the reflection coefficient. Control of pre-capillary and post-capillary resistance therefore regulates capillary pressure and fluid exchange.

**Key Points**

- Pressure is controlled mainly by varying $CO$ and $TPR$.
- Flow distribution among organs is controlled mainly by arteriolar radius, which is tiny in absolute terms but enormous in effect because of the $r^{4}$ dependence.
- Veins are capacitance vessels holding roughly 60 to 70% of blood volume, so venous tone strongly affects venous return and preload.

### Worked Quantitative Examples

**Example 1: Pressure and resistance**

A resting adult has $HR = 72$ beats/min and $SV = 70$ mL.

$$CO = 72 \times 70\ \text{mL} = 5040\ \text{mL/min} \approx 5.0\ \text{L/min}$$

For a blood pressure of 120/80 mmHg:

$$MAP \approx 80 + \tfrac{1}{3}(120 - 80) \approx 93\ \text{mmHg}$$

Taking $CVP \approx 0$:

$$TPR \approx \frac{93\ \text{mmHg}}{5.0\ \text{L/min}} \approx 18.6\ \text{mmHg·min/L}$$

**Example 2: The fourth-power effect**

If an arteriole constricts so its radius falls to 50% of the original:

$$\frac{R_{new}}{R_{old}} = \left(\frac{1}{0.5}\right)^{4} = 16$$

Resistance rises 16-fold, and flow at constant pressure falls to about 1/16. Conversely, a roughly 19% increase in radius ($1.19^{4} \approx 2.0$) about doubles flow at constant pressure.

**Example 3: Compensating for blood loss**

Suppose acute hemorrhage lowers $SV$ from 70 mL to 55 mL while $HR$ stays at 72:

$$CO = 72 \times 55 = 3960\ \text{mL/min} \approx 4.0\ \text{L/min}$$

If $TPR$ remained 18.6, then $MAP \approx 4.0 \times 18.6 \approx 74\ \text{mmHg}$. The baroreflex responds by raising $HR$ (for example to 95 beats/min) and constricting arterioles and veins:

$$CO = 95 \times 55 = 5225\ \text{mL/min} \approx 5.2\ \text{L/min}$$

With $TPR$ raised to about 20, $MAP \approx 5.2 \times 20 \approx 104\ \text{mmHg}$, so pressure is restored or slightly over-corrected in this simplified arithmetic. Real responses are graded and dynamic, and the numbers are illustrative only.

### Intrinsic Regulation of the Heart

The heart adjusts its own output even when denervated, as in a transplanted heart.

#### Frank–Starling Mechanism

Greater end-diastolic filling (preload) stretches ventricular myocytes and produces a stronger contraction on the next beat. Stroke volume therefore tracks venous return, which matches the output of the two ventricles over time. Proposed cellular bases include length-dependent increases in myofilament Ca²⁺ sensitivity (troponin C binding), reduced interfilament lattice spacing, and titin-based strain sensing. The relative contribution of each is still debated.

#### Other Intrinsic Effects

- **Bowditch (treppe) effect:** Increased heart rate raises contractile force, owing to cumulative intracellular Ca²⁺ loading.
- **Anrep effect:** Sudden increases in afterload (aortic pressure) are followed by a slower rise in contractility.
- **Bainbridge reflex:** Atrial stretch can increase heart rate. This is partly a vagally mediated reflex, and its net importance in humans is modest and variable. [Inference] The effect is probably clearest when baseline vagal tone is high.
- **Sinoatrial node automaticity:** The SA node depolarizes spontaneously through a "membrane clock" (the hyperpolarization-activated "funny" current $I_f$ carried by HCN channels, plus T-type and L-type Ca²⁺ currents) and a "calcium clock" (rhythmic sarcoplasmic reticulum Ca²⁺ release driving Na⁺/Ca²⁺ exchange). Autonomic input modulates the slope of phase-4 diastolic depolarization.

### Autonomic Control of the Heart

The vocabulary used for cardiac modulation is:

| Term | Meaning |
| --- | --- |
| Chronotropy | Rate of SA node firing |
| Inotropy | Contractile strength |
| Dromotropy | Conduction velocity (especially AV node) |
| Lusitropy | Rate of myocardial relaxation |

#### Sympathetic Input

Postganglionic sympathetic neurons release norepinephrine, and the adrenal medulla releases epinephrine. Both act on cardiac **β1-adrenergic receptors**, coupled to $G_s$.

1. Receptor activation stimulates adenylyl cyclase and raises cAMP.
2. cAMP activates protein kinase A (PKA).
3. PKA phosphorylates L-type Ca²⁺ channels (more Ca²⁺ entry), phospholamban (faster SERCA reuptake, which increases lusitropy), troponin I (faster relaxation), and ryanodine receptors.
4. In the SA node, cAMP also directly increases HCN channel opening, which steepens diastolic depolarization.

The result is positive chronotropy, inotropy, dromotropy and lusitropy.

#### Parasympathetic Input

Vagal postganglionic neurons release acetylcholine onto **M2 muscarinic receptors**, coupled to $G_i$.

1. Adenylyl cyclase is inhibited and cAMP falls.
2. The $\beta\gamma$ subunits open GIRK K⁺ channels, which hyperpolarizes nodal cells.
3. The SA node slows and AV conduction is delayed.

Vagal innervation is dense at the SA and AV nodes and sparse in ventricular myocardium, so parasympathetic control is mainly chronotropic and dromotropic. At rest, vagal tone dominates; the intrinsic SA node rate (about 100 beats/min in young adults, an approximate figure) is held down to roughly 60 to 80 beats/min.

#### Preload, Afterload and Contractility

| Determinant | Definition | Principal regulators |
| --- | --- | --- |
| Preload | Ventricular wall stress or volume at end of diastole | Venous return, venous tone, blood volume, atrial contraction |
| Afterload | Load the ventricle must overcome during ejection | Arterial pressure, aortic impedance, TPR |
| Contractility | Force generation at a given preload | Sympathetic tone, circulating catecholamines, Ca²⁺ handling, drugs |

### Regulation of Vessels

#### Vascular Smooth Muscle Contraction

Vasoconstriction depends on Ca²⁺-calmodulin activation of myosin light chain kinase (MLCK), which phosphorylates myosin light chain. Relaxation involves myosin light chain phosphatase (MLCP). Pathways that raise cGMP (nitric oxide, natriuretic peptides) or cAMP (β2 receptors) promote relaxation. Pathways through $G_q$ (α1 receptors, angiotensin II AT1, endothelin ET-A, vasopressin V1) raise IP₃ and intracellular Ca²⁺ and promote contraction.

#### Myogenic Response

Arterioles contract when intravascular pressure rises and relax when it falls, independently of nerves or hormones. Stretch-activated depolarization opens voltage-gated Ca²⁺ channels. This stabilizes flow and capillary pressure against pressure fluctuations, a process called **autoregulation**, notable in brain, kidney, heart and skeletal muscle. Cerebral autoregulation, for example, keeps flow roughly constant across a mean arterial pressure window of about 60 to 150 mmHg (approximate; it shifts in chronic hypertension).

#### Metabolic (Local) Control

Active tissue produces vasodilator metabolites that relax local arterioles and precapillary sphincters:

- Decreased $P_{O_2}$ and increased $P_{CO_2}$
- Increased $[H^{+}]$ (lower pH), lactate and extracellular $K^{+}$
- Adenosine (from ATP breakdown; especially important in myocardium)
- Increased osmolarity and inorganic phosphate

This produces **active hyperemia** (flow rises with metabolic rate) and **reactive hyperemia** (a flow overshoot after temporary occlusion).

#### Endothelial Control

The endothelium senses shear stress and chemical signals and releases mediators:

- **Nitric oxide (NO):** Synthesized by endothelial NO synthase from L-arginine. It diffuses to smooth muscle, activates soluble guanylyl cyclase, raises cGMP, activates PKG and causes relaxation. Increased shear stress and acetylcholine acting on endothelial M3 receptors stimulate NO release.
- **Prostacyclin (PGI₂):** Vasodilator and inhibitor of platelet aggregation.
- **Endothelium-derived hyperpolarizing factors (EDHF):** Hyperpolarize smooth muscle through K⁺ channels and gap junctions.
- **Endothelin-1:** Potent vasoconstrictor.

Endothelial dysfunction (reduced NO bioavailability) is associated with hypertension, atherosclerosis and diabetes.

#### Organ-Specific Patterns

| Organ | Dominant control | Notes |
| --- | --- | --- |
| Brain | Myogenic, $P_{CO_2}$ and metabolic | Highly sensitive to $CO_2$; little sympathetic override, so flow is protected |
| Heart | Metabolic (adenosine, $O_2$ demand) | Coronary flow occurs mainly in diastole in the left ventricle |
| Skeletal muscle | Metabolic at exercise; sympathetic at rest | Large reserve; flow can rise many-fold with exercise |
| Skin | Sympathetic and thermoregulatory | Large flow changes for heat exchange |
| Kidney | Myogenic and tubuloglomerular feedback | Autoregulates glomerular filtration rate over a wide pressure range |
| Lung | Hypoxic pulmonary vasoconstriction | Local alveolar hypoxia diverts flow to better-ventilated regions (opposite of systemic response) |
| Gut and liver | Metabolic, neural, hormonal | Postprandial hyperemia; hepatic arterial buffer response |

### Neural Control of Circulation

#### Central Integration

Cardiovascular control centers in the medulla oblongata integrate sensory input and set autonomic output:

- **Nucleus tractus solitarius (NTS):** Receives baroreceptor and chemoreceptor afferents.
- **Caudal ventrolateral medulla (CVLM):** Inhibitory relay (GABAergic) to the RVLM.
- **Rostral ventrolateral medulla (RVLM):** Provides tonic excitatory drive to preganglionic sympathetic neurons in the intermediolateral column of the spinal cord.
- **Nucleus ambiguus and dorsal motor nucleus of the vagus:** Source of cardiac parasympathetic outflow.
- Higher centers (hypothalamus, cortex, limbic system) modulate this control during stress, thermoregulation and exercise.

Sympathetic vasomotor nerves normally maintain a baseline partial constriction (**vasomotor tone**). Withdrawing tone dilates; increasing tone constricts.

#### Receptor Types in Vessels

| Receptor | G-protein | Typical location | Effect |
| --- | --- | --- | --- |
| α1-adrenergic | $G_q$ | Most arterioles and veins | Vasoconstriction |
| β2-adrenergic | $G_s$ | Skeletal muscle and coronary vessels | Vasodilation (mainly to circulating epinephrine) |
| M3 muscarinic (endothelial) | $G_q$ | Endothelium | NO-mediated vasodilation |
| V1 (vasopressin) | $G_q$ | Vascular smooth muscle | Vasoconstriction |
| AT1 (angiotensin II) | $G_q$ | Vascular smooth muscle | Vasoconstriction |

#### The Arterial Baroreflex

Baroreceptors are mechanosensitive nerve endings in the walls of the **carotid sinus** (afferents via glossopharyngeal nerve, CN IX) and **aortic arch** (afferents via vagus nerve, CN X). They respond to wall stretch, which depends on pressure and its rate of change.

1. A pressure rise increases baroreceptor firing.
2. The NTS is excited, which excites vagal neurons and excites the CVLM.
3. The CVLM inhibits the RVLM, lowering sympathetic outflow.
4. Heart rate falls, contractility falls, arterioles dilate and veins relax, so pressure returns toward the set point.

The reflex operates in reverse when pressure falls. Operating characteristics (approximate): firing threshold near 50 to 60 mmHg, saturation near 180 to 200 mmHg, and maximal sensitivity near normal resting pressure. The baroreflex is excellent at buffering rapid changes (posture, hemorrhage, Valsalva), but in sustained hypertension it **resets** to a higher pressure set point, so it does not by itself prevent chronic hypertension.

```mermaid
flowchart TD
    A["Arterial pressure falls (standing, hemorrhage)"] --> B["Baroreceptor stretch decreases"]
    B --> C["Afferent firing falls in CN IX and CN X"]
    C --> D["NTS activity falls"]
    D --> E["Vagal output to SA node falls"]
    D --> F["CVLM inhibition of RVLM falls"]
    F --> G["Sympathetic outflow rises"]
    E --> H["Heart rate rises"]
    G --> H
    G --> I["Contractility rises"]
    G --> J["Arteriolar constriction raises TPR"]
    G --> K["Venoconstriction raises preload"]
    H --> L["CO rises"]
    I --> L
    K --> L
    L --> M["MAP restored toward set point"]
    J --> M
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="780" height="320" role="img" aria-labelledby="t1">

<title id="t1">Baroreflex Negative Feedback Loop (svg_diagram)</title>

<rect x="0" y="0" width="780" height="320" fill="`#ffffff`" />

<text x="390" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">Baroreflex Negative Feedback Loop (svg_diagram)</text>

<rect x="20" y="70" width="130" height="70" rx="8" fill="`#e3f2fd`" stroke="`#1565c0`" />

<text x="85" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Arterial pressure</text>

<text x="85" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">changes (MAP)</text>

<rect x="175" y="70" width="130" height="70" rx="8" fill="`#fff3e0`" stroke="`#ef6c00`" />

<text x="240" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Baroreceptors</text>

<text x="240" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">carotid sinus,</text>

<text x="240" y="129" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">aortic arch</text>

<rect x="330" y="70" width="130" height="70" rx="8" fill="`#f3e5f5`" stroke="`#6a1b9a`" />

<text x="395" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Medulla</text>

<text x="395" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">NTS, CVLM, RVLM,</text>

<text x="395" y="129" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">nucleus ambiguus</text>

<rect x="485" y="70" width="130" height="70" rx="8" fill="`#e8f5e9`" stroke="`#2e7d32`" />

<text x="550" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Autonomic output</text>

<text x="550" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">sympathetic and</text>

<text x="550" y="129" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">vagal balance shifts</text>

<rect x="640" y="70" width="120" height="70" rx="8" fill="`#ffebee`" stroke="`#c62828`" />

<text x="700" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Effectors</text>

<text x="700" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">HR, SV, TPR,</text>

<text x="700" y="129" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">venous tone</text>

<line x1="150" y1="105" x2="173" y2="105" stroke="#333" stroke-width="2" marker-end="url(#arr)" />

<line x1="305" y1="105" x2="328" y2="105" stroke="#333" stroke-width="2" marker-end="url(#arr)" />

<line x1="460" y1="105" x2="483" y2="105" stroke="#333" stroke-width="2" marker-end="url(#arr)" />

<line x1="615" y1="105" x2="638" y2="105" stroke="#333" stroke-width="2" marker-end="url(#arr)" />

<path d="M 700 140 L 700 230 L 85 230 L 85 142" fill="none" stroke="#333" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />

<text x="390" y="255" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Negative feedback: the response opposes the original change in MAP</text>

<text x="390" y="285" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">MAP = CO × TPR, where CO = HR × SV</text>

</svg>

#### Chemoreceptor Reflexes

- **Peripheral chemoreceptors** (carotid and aortic bodies) respond to low $P_{O_2}$, high $P_{CO_2}$ and low pH. They increase ventilation, and also raise sympathetic vasoconstrictor drive.
- **Central chemoreceptors** (medulla) respond mainly to $CO_2$-driven changes in cerebrospinal fluid pH.
- The net heart-rate response depends on ventilation: a primary chemoreflex slows the heart, but concurrent hyperventilation can offset this and produce tachycardia. [Inference] This is why heart-rate responses to hypoxia vary across experimental conditions.

#### Cardiopulmonary (Low-Pressure) Receptors

Stretch receptors in the atria, great veins and pulmonary vessels sense central blood volume. Increased filling suppresses sympathetic activity to the kidney, inhibits vasopressin release and promotes natriuresis, linking neural monitoring of volume to long-term fluid balance.

#### Other Neural Reflexes

| Reflex | Trigger | Response |
| --- | --- | --- |
| Cushing reflex | Raised intracranial pressure reduces brain perfusion | Marked rise in arterial pressure, often with bradycardia |
| Bezold–Jarisch reflex | Chemical or mechanical stimulation of cardiac vagal afferents | Bradycardia, vasodilation, hypotension |
| Diving reflex | Face immersion, breath-holding | Bradycardia, peripheral vasoconstriction, redistribution toward heart and brain |
| Exercise pressor reflex | Muscle mechanoreceptors and metaboreceptors | Increased sympathetic outflow, rise in HR and pressure |
| Central command | Motor cortex signals at exercise onset | Rapid vagal withdrawal, increased heart rate |
| Respiratory sinus arrhythmia | Breathing cycle | Heart rate rises on inspiration, falls on expiration (vagal modulation) |

### Hormonal and Humoral Regulation

#### Catecholamines

Epinephrine and norepinephrine from the adrenal medulla increase heart rate and contractility (β1), dilate skeletal muscle and coronary vessels (β2) and constrict many other vascular beds (α1).

#### Renin–Angiotensin–Aldosterone System (RAAS)

Triggers for renin release by the juxtaglomerular cells of the kidney include reduced renal perfusion pressure, reduced NaCl delivery to the macula densa and β1-sympathetic stimulation.

```mermaid
flowchart LR
    A["Low renal perfusion or low NaCl at macula densa or sympathetic activation"] --> B["Renin released from juxtaglomerular cells"]
    B --> C["Angiotensinogen from liver converted to Angiotensin I"]
    C --> D["ACE in lung endothelium converts to Angiotensin II"]
    D --> E["Vasoconstriction via AT1 receptors"]
    D --> F["Aldosterone release from adrenal cortex"]
    D --> G["ADH release and thirst"]
    D --> H["Increased sympathetic activity"]
    F --> I["Renal Na+ and water retention raises blood volume"]
    G --> I
    E --> J["Higher TPR and MAP"]
    I --> J
```

Angiotensin II is a potent vasoconstrictor that also promotes aldosterone secretion, thirst and vasopressin release, and stimulates tissue remodeling. Aldosterone increases Na⁺ reabsorption in the distal nephron (through epithelial Na⁺ channels and Na⁺/K⁺-ATPase), which expands extracellular volume.

#### Vasopressin (Antidiuretic Hormone, ADH)

Released from the posterior pituitary in response to increased plasma osmolality or a substantial fall in blood volume or pressure. It acts on V2 receptors in the collecting duct (inserting aquaporin-2 water channels) to conserve water, and on V1 receptors to constrict vessels at higher concentrations.

#### Natriuretic Peptides

- **Atrial natriuretic peptide (ANP)** is released from atrial myocytes on stretch.
- **B-type natriuretic peptide (BNP)** is released mainly from ventricular myocytes on stretch.
- They act through particulate guanylyl cyclase receptors (raising cGMP) to promote natriuresis and diuresis, vasodilation and inhibition of renin and aldosterone.
- They oppose RAAS and lower blood volume and pressure. BNP and its precursor fragment are used clinically as markers of heart failure.

#### Other Mediators

| Mediator | Source | Circulatory effect |
| --- | --- | --- |
| Histamine | Mast cells | Vasodilation, increased capillary permeability |
| Bradykinin | Kallikrein-kinin system | Vasodilation (partly NO and prostacyclin), increased permeability |
| Serotonin (5-HT) | Platelets, enterochromaffin cells | Vasoconstriction or dilation depending on receptor and bed |
| Thyroid hormone | Thyroid | Increases heart rate, contractility and metabolic vasodilation |
| Cortisol | Adrenal cortex | Permissive for vascular responsiveness to catecholamines |
| Prostaglandins | Many tissues | Mostly vasodilation (PGE₂, PGI₂); thromboxane A₂ constricts |

### Long-Term Control by the Kidney

Because the kidney excretes more Na⁺ and water as arterial pressure rises (**pressure natriuresis**), blood volume and therefore CO fall until pressure returns to the set point at which intake equals output. This renal-fluid feedback is considered the dominant long-term determinant of mean arterial pressure. Shifts of the pressure-natriuresis curve (by excess aldosterone, RAAS activity, renal disease or high salt intake in salt-sensitive individuals) produce sustained hypertension. The precise relative contribution of the renal and neural mechanisms to chronic hypertension remains an area of active research.

### Venous Return and Capacitance Regulation

Venous return equals cardiac output at steady state. It is determined by the pressure gradient between the **mean systemic filling pressure** and right atrial pressure, divided by venous resistance. Mechanisms that alter it:

- **Venoconstriction** (sympathetic α1) shifts blood from capacitance vessels to the central circulation, increasing preload.
- **Skeletal muscle pump:** Contracting muscles compress veins; one-way venous valves direct flow toward the heart.
- **Respiratory pump:** Inspiration lowers thoracic pressure and raises abdominal pressure, assisting return.
- **Blood volume** changes (hemorrhage, fluid loss, volume expansion) shift the filling pressure.

### Integrated Responses

#### Standing Up (Orthostasis)

Standing pools roughly 500 to 800 mL of blood in the legs and splanchnic veins (approximate), lowering venous return, $SV$ and arterial pressure. The baroreflex rapidly increases heart rate, constricts arterioles and veins and raises vasoconstrictor tone. Delayed contributors include renin release and vasopressin secretion. Failure of this response causes orthostatic hypotension.

#### Exercise

| Variable (approximate, young adult) | Rest | Intense exercise |
| --- | --- | --- |
| Heart rate (beats/min) | 60–75 | 170–200 (declines with age) |
| Stroke volume (mL) | 70 | 100–130 (higher in trained athletes) |
| Cardiac output (L/min) | 5 | 20–30 |
| Skeletal muscle share of CO | ~20% | ~80% |
| Mean arterial pressure | ~93 mmHg | Moderately elevated |

Active muscle vasodilation (local metabolites, NO) lowers regional resistance greatly, while sympathetic vasoconstriction in kidney, gut and inactive tissues redistributes flow, so TPR falls overall and MAP rises only modestly despite the large rise in CO. Tissue values vary with fitness, exercise type and posture.

#### Hemorrhage and Shock

1. **Compensated phase:** Baroreflex activation, RAAS and vasopressin release, and fluid shifts from interstitium into capillaries maintain pressure. Blood flow is redirected away from skin, gut and kidney.
2. **Decompensated phase:** With continued loss, compensatory mechanisms fail, and tissue hypoxia, acidosis and loss of vascular responsiveness lead to a vicious cycle.
3. The central nervous system ischemic response and renal volume conservation are late and emergency mechanisms.

#### Thermoregulation

Heat exposure reduces sympathetic vasoconstrictor tone to skin and recruits an active vasodilator system, increasing skin blood flow to lose heat. Cold exposure causes cutaneous vasoconstriction. Skin blood flow can range from near zero to several liters per minute (approximate range).

### Comparative Perspectives

Regulatory strategies differ among animal groups.

| Group | Features |
| --- | --- |
| Crustaceans (e.g., lobster) | Neurogenic heart: a cardiac ganglion generates rhythm; neurohormones (serotonin, octopamine, proctolin, others) modulate rate and force |
| Insects | Open circulation through a dorsal vessel; largely myogenic with neuromodulatory control [details vary by species and developmental stage] |
| Molluscs | Myogenic hearts with neural and neurohormonal modulation (for example, serotonin and FMRFamide-related peptides) |
| Fishes | Single circuit; the heart receives inhibitory vagal cholinergic input and adrenergic stimulation (nerves and circulating catecholamines); hypoxia commonly causes reflex bradycardia; gill vascular resistance is regulated |
| Amphibians and many reptiles | Incomplete ventricular separation allows regulated shunting between pulmonary and systemic circuits through changes in pulmonary and systemic resistance and cholinergic and adrenergic control |
| Crocodilians | Anatomically separated ventricles but a shunt via the left aorta can be switched on during diving |
| Birds and mammals | Fully separated ventricles; high arterial pressure; strong baroreflex and autonomic control; birds typically have higher cardiac output relative to mammals of similar mass |
| Diving mammals (seals, whales) | Pronounced diving bradycardia and peripheral vasoconstriction, conserving oxygen for the brain and heart |
| Giraffe | Very high arterial pressure at the heart (roughly twice that of most mammals, an approximate figure) with thick-walled arteries and tight skin to limit fluid filtration in the legs |

### Clinical Correlates and Pharmacology

The following is educational context and not medical advice.

| Condition or drug class | Mechanism related to regulation |
| --- | --- |
| Essential hypertension | Multifactorial: increased TPR, renal sodium handling abnormalities, sympathetic overactivity, RAAS activity, baroreflex resetting |
| Heart failure | Low CO triggers sustained sympathetic and RAAS activation; initially compensatory, later maladaptive (remodeling, congestion) |
| β-blockers | Block β1 receptors, lowering heart rate and contractility |
| ACE inhibitors and ARBs | Reduce angiotensin II formation (ACE inhibitors) or block AT1 receptors (ARBs); reduce vasoconstriction and aldosterone |
| Calcium channel blockers | Block L-type Ca²⁺ channels, relaxing arterial smooth muscle and (for some agents) slowing the AV node |
| Diuretics | Reduce blood volume by promoting renal Na⁺ and water excretion |
| Nitrates | Release NO, causing venodilation and some arterial dilation, reducing preload |
| Vasopressors (e.g., norepinephrine) | Activate α1 receptors to increase TPR in shock |
| Autonomic neuropathy | Loss of reflex control, causing orthostatic hypotension |

### Common Misconceptions

- **"Heart rate alone determines cardiac output."** Stroke volume and its regulators (preload, afterload, contractility) matter equally.
- **"The baroreflex sets long-term blood pressure."** It buffers short-term changes and resets in chronic hypertension; long-term control involves renal fluid-volume regulation.
- **"Vasodilation always lowers pressure."** Local vasodilation in one bed is compensated by constriction elsewhere; only a net fall in TPR (without compensatory CO increase) lowers MAP.
- **"Sympathetic activation constricts all vessels."** β2 receptors and metabolic signals can dilate beds such as skeletal muscle and coronary vessels.

**Key Points**

- Pressure and flow are regulated by controlling $CO$ (via $HR$ and $SV$), $TPR$ (arteriolar radius) and venous capacitance.
- Local (myogenic, metabolic, endothelial) mechanisms match flow to tissue need, while neural and hormonal systems regulate whole-body pressure and volume.
- The arterial baroreflex is the primary rapid negative-feedback loop; the kidney with RAAS, vasopressin and natriuretic peptides governs long-term volume and pressure.
- The $1/r^{4}$ dependence of resistance makes small arteriolar radius changes dominant in flow distribution.
- Regulatory solutions vary across taxa, from neurogenic invertebrate hearts to the regulated shunts of reptiles and the diving responses of marine mammals.

**Conclusion**

Circulatory regulation integrates intrinsic cardiac properties, local vascular signals, autonomic reflexes and endocrine and renal mechanisms into a hierarchy of feedback loops operating from milliseconds to months. Understanding each layer, its receptors and effectors, and how they interact explains normal responses to posture, exercise, heat and blood loss, and the pathophysiology and pharmacology of cardiovascular disease.

**Related Topics**

- Cardiac electrophysiology and the cardiac action potential
- Structure and function of blood vessels (arteries, arterioles, capillaries, veins)
- Capillary exchange and the lymphatic system
- Blood pressure measurement and hypertension
- Renal physiology and fluid–electrolyte balance
- Cardiovascular adaptations to exercise and altitude
- Comparative cardiovascular physiology (diving reflex, reptilian shunting)
- Shock and cardiovascular pathophysiology
- Pharmacology of autonomic and cardiovascular drugs