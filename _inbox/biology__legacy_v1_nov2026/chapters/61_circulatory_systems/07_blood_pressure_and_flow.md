## Blood Pressure and Flow


### Overview

**Blood pressure** is the lateral force per unit area that circulating blood exerts on vessel walls, usually expressed in millimeters of mercury (mmHg). **Blood flow** is the volume of blood moving past a point per unit time (mL/min or L/min). The two are linked by resistance: flow occurs because pressure differs between two points, and the magnitude of flow depends on how much the vessels oppose it. Together, pressure and flow determine whether tissues receive adequate oxygen and nutrients and whether wastes are removed.

**Key Points**

- Flow is driven by a **pressure gradient** ($\Delta P$), not by absolute pressure.
- Flow is directly proportional to the gradient and inversely proportional to resistance: $Q = \Delta P / R$.
- Resistance depends on vessel radius (to the fourth power), vessel length, and blood viscosity; the radius dominates.
- Arterial pressure is set by cardiac output and total peripheral resistance, and is regulated over seconds (neural), minutes to hours (hormonal), and days to years (renal) timescales.
- Mean arterial pressure (MAP) is the pressure that effectively drives perfusion of organs.
- Local mechanisms match flow to tissue metabolic demand, even when systemic pressure is held constant.

---

### Prerequisite Refreshers

- **Cardiac output (CO):** Volume of blood ejected by a ventricle per minute, $CO = HR \times SV$, where $HR$ is heart rate and $SV$ is stroke volume.
- **Total peripheral resistance (TPR):** The combined resistance of all systemic vessels arranged in parallel; arterioles contribute the largest share.
- **Compliance:** The change in vessel volume per unit change in pressure, $C = \Delta V / \Delta P$. Veins are far more compliant than arteries.
- **Baroreceptors:** Stretch-sensitive sensory nerve endings in the carotid sinus and aortic arch that report arterial pressure to the brainstem.

---

### Core Definitions

| Term | Definition | Typical resting adult human value |
| --- | --- | --- |
| **Systolic pressure ($P_{sys}$)** | Peak arterial pressure during ventricular ejection | ~120 mmHg |
| **Diastolic pressure ($P_{dia}$)** | Lowest arterial pressure, just before the next ejection | ~80 mmHg |
| **Pulse pressure (PP)** | $P_{sys} - P_{dia}$ | ~40 mmHg |
| **Mean arterial pressure (MAP)** | Time-averaged arterial pressure | ~93 mmHg |
| **Central venous pressure (CVP)** | Pressure in the right atrium and great veins | ~2–8 mmHg |
| **Cardiac output (CO)** | Volume pumped per minute | ~5 L/min |
| **Total peripheral resistance (TPR)** | Systemic resistance | ~1 mmHg·min/mL (≈ 18–20 mmHg·min/L) |

Values vary with age, sex, body size, posture, fitness, and measurement method.

---

### Physical Principles of Flow

#### Pressure, Flow, and Resistance

The hemodynamic form of Ohm's law:

$$Q = \frac{\Delta P}{R}$$

For the whole systemic circulation:

$$CO = \frac{MAP - CVP}{TPR}$$

Rearranged:

$$MAP = CO \times TPR + CVP$$

Because CVP is small, this is often simplified to $MAP \approx CO \times TPR$.

#### Poiseuille's Law

For steady, laminar flow of a Newtonian fluid in a rigid cylindrical tube:

$$Q = \frac{\pi \Delta P r^4}{8 \eta L}$$



$$R = \frac{8 \eta L}{\pi r^4}$$

where $r$ is the radius, $\eta$ is viscosity, and $L$ is length. Real blood is non-Newtonian (shear-thinning), vessels are elastic and branching, and flow is pulsatile, so the law is a first approximation.

**Example**

If vessel radius doubles (all else constant), the change in flow is:

$$\frac{Q_{new}}{Q_{old}} = \frac{(2r)^4}{r^4} = 16$$

**Output**

```plaintext
Doubling the radius increases flow 16-fold at constant pressure gradient.
```

#### Resistances in Series and Parallel

Series (e.g., artery → arteriole → capillary within one organ):

$$R_{total} = R_1 + R_2 + \dots + R_n$$

Parallel (organs supplied by separate branches of the aorta):

$$\frac{1}{R_{total}} = \frac{1}{R_1} + \frac{1}{R_2} + \dots + \frac{1}{R_n}$$

Because organ beds are in parallel, total resistance is lower than that of any single bed, and dilating one bed redistributes flow with a smaller effect on overall pressure.

**Example**

Three parallel beds with $R_1 = 6$, $R_2 = 6$, and $R_3 = 6$ (arbitrary units):

$$\frac{1}{R_{total}} = \frac{1}{6}+\frac{1}{6}+\frac{1}{6} = \frac{1}{2} \Rightarrow R_{total} = 2$$

**Output**

```plaintext
R_total = 2 (lower than any individual resistance)
```

#### Viscosity and Hematocrit

Blood viscosity is roughly 3–4 times that of water at normal hematocrit (~40–45%) and rises steeply with hematocrit. In small vessels, the **Fåhræus–Lindqvist effect** (axial migration of red cells and a plasma-rich layer near the wall) reduces apparent viscosity, partly offsetting the rise from high hematocrit. Polycythemia increases viscosity and resistance, whereas anemia lowers it.

#### Laminar Versus Turbulent Flow

The Reynolds number predicts flow regime:

$$Re = \frac{\rho v D}{\eta}$$

where $\rho$ is density, $v$ is mean velocity, $D$ is diameter, and $\eta$ is viscosity. Flow is typically laminar at $Re < 2000$ and may become turbulent above roughly 3000, with a transitional range between them. Turbulence arises at high velocities, constrictions (stenoses), and sharp bends, and produces audible **bruits** and **murmurs**. Turbulent flow requires more pressure to drive the same flow.

#### Velocity and Cross-Sectional Area

Continuity of flow gives:

$$v = \frac{Q}{A}$$

Total cross-sectional area is smallest in the aorta (~3–5 cm²) and largest in the capillaries (several hundred to ~1000 times greater), so velocity is highest in the aorta and lowest in the capillaries, favoring exchange.

| Segment | Relative total cross-sectional area | Relative velocity |
| --- | --- | --- |
| Aorta | 1 | Highest |
| Arteries and arterioles | Increasing | Decreasing |
| Capillaries | Largest | Lowest |
| Venules and veins | Decreasing | Increasing |
| Vena cavae | ~2× the aorta | Moderately high |

#### Wall Tension (Law of Laplace)

For a thin-walled cylinder:

$$T = P \cdot r$$



$$\sigma = \frac{P \cdot r}{h}$$

where $T$ is wall tension, $\sigma$ is wall stress, and $h$ is wall thickness. Capillaries withstand pressure through their tiny radius, whereas aneurysms (greater $r$) experience more tension at the same pressure, increasing rupture risk.

#### Shear Stress

For Poiseuille flow, wall shear stress is:

$$\tau = \frac{4 \eta Q}{\pi r^3}$$

Laminar shear (~10–20 dyn/cm² in many arteries) stimulates endothelial nitric oxide production and a protective phenotype. Low or oscillatory shear at bends and bifurcations favors endothelial dysfunction and plaque development.

---

### Pressure Profile of the Circulation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 360" width="680" height="360" font-family="Arial, Helvetica, sans-serif">
<title>Pressure Profile Along the Systemic Circulation (svg_diagram)</title>
<text x="340" y="22" font-size="15" font-weight="bold" text-anchor="middle">Pressure Profile Along the Systemic Circulation (svg_diagram)</text>

<line x1="70" y1="50" x2="70" y2="290" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="290" x2="640" y2="290" stroke="#333" stroke-width="1.5" />
<text x="22" y="170" font-size="11" transform="rotate(-90 22 170)" text-anchor="middle">Pressure (mmHg)</text>

<text x="62" y="294" font-size="10" text-anchor="end">0</text>
<text x="62" y="234" font-size="10" text-anchor="end">25</text>
<text x="62" y="174" font-size="10" text-anchor="end">50</text>
<text x="62" y="114" font-size="10" text-anchor="end">75</text>
<text x="62" y="54" font-size="10" text-anchor="end">100</text>
<line x1="70" y1="230" x2="640" y2="230" stroke="#ddd" />
<line x1="70" y1="170" x2="640" y2="170" stroke="#ddd" />
<line x1="70" y1="110" x2="640" y2="110" stroke="#ddd" />
<line x1="70" y1="50" x2="640" y2="50" stroke="#ddd" />

<polyline points="100,56 170,60 240,70" fill="none" stroke="#8b1a1a" stroke-width="2.5" />
<polyline points="100,92 170,95 240,100" fill="none" stroke="#c97b7b" stroke-width="2.5" stroke-dasharray="6,3" />

<polyline points="240,85 300,100 340,200 380,240 430,250 480,265 540,280 600,288" fill="none" stroke="#1f4e79" stroke-width="2.5" />

<text x="170" y="48" font-size="10" fill="#8b1a1a" text-anchor="middle">Systolic</text>
<text x="170" y="116" font-size="10" fill="#c97b7b" text-anchor="middle">Diastolic</text>
<text x="300" y="82" font-size="10" fill="#1f4e79" text-anchor="middle">Mean</text>
<text x="165" y="310" font-size="10" text-anchor="middle">Aorta / arteries</text>
<text x="340" y="310" font-size="10" text-anchor="middle">Arterioles</text>
<text x="440" y="310" font-size="10" text-anchor="middle">Capillaries</text>
<text x="530" y="310" font-size="10" text-anchor="middle">Venules / veins</text>
<text x="610" y="310" font-size="10" text-anchor="middle">Vena cava</text>
<text x="340" y="345" font-size="10" text-anchor="middle">Schematic; values approximate and not to scale</text>
</svg>

| Segment | Approx. mean pressure (mmHg) |
| --- | --- |
| Aorta | ~93 (120/80) |
| Large arteries | ~90 |
| Arterioles (start → end) | ~80 → ~35 |
| Capillaries | ~35 (arterial end) → ~15 (venous end) |
| Venules and small veins | ~15 → ~10 |
| Vena cava | ~2–5 |
| Right atrium | ~0–5 |
| Pulmonary artery | ~25/8 (mean ~15) |
| Left atrium | ~8 |

The largest pressure drop occurs across the arterioles, consistent with their role as the main resistance vessels. Pressure pulsations are strongly damped by the time blood reaches the capillaries.

---

### Arterial Pressure Determinants

#### Pulse Pressure and Compliance

Pulse pressure is approximately:

$$PP \approx \frac{SV}{C_a}$$

where $C_a$ is arterial compliance. Higher stroke volume or stiffer (less compliant) arteries increase pulse pressure. Aging-related arterial stiffening typically raises systolic pressure and lowers diastolic pressure, widening pulse pressure.

#### Mean Arterial Pressure Estimation

Because diastole lasts longer than systole at normal heart rates:

$$MAP \approx P_{dia} + \frac{1}{3}\left(P_{sys} - P_{dia}\right)$$

This estimate becomes less accurate at high heart rates when diastole is shortened.

**Example**

For $P_{sys} = 130\ mmHg$ and $P_{dia} = 85\ mmHg$:

$$MAP \approx 85 + \frac{1}{3}(45) = 100\ mmHg$$



$$PP = 130 - 85 = 45\ mmHg$$

**Output**

```plaintext
MAP ≈ 100 mmHg
PP  = 45 mmHg
```

#### Windkessel Effect

Elastic arteries (aorta and large branches) stretch during systole, storing a portion of the stroke volume, and recoil during diastole to maintain forward flow. This converts intermittent cardiac ejection into more continuous flow in the periphery and sustains diastolic pressure. The two-element Windkessel model describes the arterial tree with a compliance ($C$) in parallel with a resistance ($R$):

$$\frac{dP}{dt} = -\frac{P}{RC} + \frac{Q_{in}(t)}{C}$$

During diastole ($Q_{in} = 0$), pressure decays exponentially:

$$P(t) = P_0 \, e^{-t/(RC)}$$

where $RC$ is the time constant of diastolic pressure decay.

**Example**

With $P_0 = 120\ mmHg$, $R = 1.0\ mmHg \cdot s/mL$, $C = 1.5\ mL/mmHg$, and $t = 0.5\ s$:

$$P(0.5) = 120\, e^{-0.5/1.5} \approx 120 \times 0.7165 \approx 86\ mmHg$$

**Output**

```plaintext
P(0.5 s) ≈ 86.0 mmHg
```

These are illustrative parameters rather than measured physiological constants.

#### Wave Reflection and Pulse Wave Velocity

Arterial pressure waves travel at the **pulse wave velocity (PWV)**, which rises with stiffness. The Moens–Korteweg relation approximates this as:

$$PWV = \sqrt{\frac{E h}{2 \rho r}}$$

where $E$ is the wall elastic modulus, $h$ is wall thickness, $\rho$ is blood density, and $r$ is the lumen radius. Reflected waves return from branch points and the arteriolar bed; in young, compliant arteries, they arrive in diastole (augmenting diastolic pressure), whereas in stiff arteries, they arrive earlier, in late systole, raising systolic pressure. The Moens–Korteweg relation is an idealization for thin-walled, linearly elastic tubes.

---

### Cardiac Output and Venous Return

#### Frank–Starling Relationship

Greater end-diastolic filling stretches sarcomeres toward optimal overlap and increases myofilament $Ca^{2+}$ sensitivity, raising stroke volume. At steady state, **venous return equals cardiac output**, because the circulation is a closed loop.

#### Venous Return Determinants

$$VR = \frac{P_{msf} - P_{RA}}{R_{VR}}$$

where $P_{msf}$ is the **mean systemic filling pressure** (the pressure that would exist in the circulation if the heart stopped and pressures equilibrated; ~7 mmHg in humans), $P_{RA}$ is right atrial pressure, and $R_{VR}$ is the resistance to venous return.

Mechanisms promoting venous return:

1. **Skeletal muscle pump** with venous valves.
2. **Respiratory pump** (lower intrathoracic pressure during inspiration).
3. **Venoconstriction** via sympathetic tone, shifting blood from the compliant venous reservoir toward the heart.
4. **Gravity and posture changes**, which strongly influence venous pooling.

#### Cardiac and Vascular Function Curves (Guyton Analysis)

The steady-state operating point is the intersection of the **cardiac function curve** (CO versus right atrial pressure) and the **vascular function curve** (venous return versus right atrial pressure).

```mermaid
flowchart TD
    A[Change in blood volume or venous tone] --> B[Shift of vascular function curve]
    C[Change in contractility or heart rate] --> D[Shift of cardiac function curve]
    B --> E[New intersection: operating point]
    D --> E
    E --> F[New steady-state CO and right atrial pressure]
```

| Intervention | Cardiac curve | Vascular curve | Net result |
| --- | --- | --- | --- |
| Increased contractility | Shifts up and left | No change | ↑ CO, ↓ right atrial pressure |
| Hemorrhage (volume loss) | No change | Shifts down and left | ↓ CO, ↓ right atrial pressure |
| Venoconstriction | No change | Shifts right (higher $P_{msf}$) | ↑ CO, ↑ right atrial pressure |
| Arteriolar vasodilation | No change | Rotates upward (lower $R_{VR}$) | ↑ CO |
| Heart failure | Shifts down and right | Adapts via fluid retention | ↓ CO, ↑ right atrial pressure |

---

### Regulation of Blood Pressure and Flow

#### Overview of Time Scales

| Time scale | Mechanisms |
| --- | --- |
| **Seconds** | Baroreceptor reflex, chemoreceptor reflex, CNS ischemic response |
| **Minutes to hours** | Renin–angiotensin–aldosterone system (RAAS), vasopressin (ADH), capillary fluid shifts, stress relaxation of vessels |
| **Days to years** | Renal pressure natriuresis and control of extracellular fluid volume |

#### Neural Regulation: The Baroreceptor Reflex

```mermaid
flowchart TD
    A[Arterial pressure falls] --> B[Decreased baroreceptor firing: carotid sinus, aortic arch]
    B --> C[Nucleus tractus solitarius in medulla]
    C --> D[Sympathetic outflow increases]
    C --> E[Vagal outflow decreases]
    D --> F[Arteriolar and venous constriction]
    D --> G[Increased contractility]
    D --> H[Increased heart rate]
    E --> H
    F --> I[Increased TPR and venous return]
    G --> J[Increased CO]
    H --> J
    I --> K[Arterial pressure restored]
    J --> K
```

- **Afferents:** Carotid sinus via the glossopharyngeal nerve (cranial nerve IX); aortic arch via the vagus nerve (cranial nerve X).
- **Integration:** Nucleus tractus solitarius, with output to the caudal and rostral ventrolateral medulla and nucleus ambiguus.
- **Efferents:** Sympathetic (β1 and α1 effects) and parasympathetic (M2) fibers.
- **Operating range:** Most sensitive near normal pressure; adapts (resets) in chronic hypertension, so it contributes mainly to short-term regulation.
- **Cardiopulmonary (low-pressure) receptors** in the atria and great veins respond to volume and influence sympathetic and hormonal output, including ADH and renal sympathetic nerve activity.

#### Chemoreceptor and Central Ischemic Reflexes

- **Peripheral chemoreceptors** (carotid and aortic bodies) respond to low $PO_2$, high $PCO_2$, and low pH, producing sympathetic vasoconstriction.
- **CNS ischemic response:** A strong sympathetic surge occurs when brainstem perfusion falls severely.
- **Cushing reflex:** Raised intracranial pressure compromises brainstem blood flow, producing hypertension, often with bradycardia and irregular respiration.

#### Hormonal Regulation

| Hormone | Source | Main vascular and volume effects |
| --- | --- | --- |
| **Angiotensin II** | Formed via renin → angiotensin I → ACE | Vasoconstriction, aldosterone release, thirst, ADH release |
| **Aldosterone** | Adrenal cortex | $Na^+$ and water retention in the distal nephron |
| **Vasopressin (ADH)** | Posterior pituitary | Water retention; vasoconstriction at high concentrations |
| **Epinephrine** | Adrenal medulla | Cardiac stimulation; vasodilation (β2) or vasoconstriction (α1) depending on bed |
| **Atrial natriuretic peptide (ANP)** | Atrial myocytes | Vasodilation, natriuresis, diuresis; counters RAAS |
| **Bradykinin** | Kallikrein–kinin system | Vasodilation via endothelial NO and prostaglandins |

```mermaid
flowchart LR
    A[Low renal perfusion or low Na+ delivery] --> B[Renin release from juxtaglomerular cells]
    B --> C[Angiotensinogen to Angiotensin I]
    C --> D[ACE converts to Angiotensin II]
    D --> E[Vasoconstriction]
    D --> F[Aldosterone release]
    D --> G[ADH release and thirst]
    F --> H[Na+ and water retention]
    G --> H
    E --> I[Increased arterial pressure]
    H --> I
```

#### Renal Control: Pressure Natriuresis

The kidneys excrete more sodium and water when arterial pressure rises and less when it falls. Over days, this feedback adjusts extracellular fluid volume and cardiac output until arterial pressure returns to a **set point**. Long-term hypertension is generally understood to involve a rightward shift of the pressure–natriuresis curve, so that a higher pressure is required to excrete a given sodium load [Inference: the relative contribution of renal versus vascular mechanisms differs among patients and remains debated].

#### Local Regulation of Flow

Local control matches regional flow to tissue need, even when systemic pressure is constant.

- **Metabolic (active) hyperemia:** Increased metabolism releases vasodilator metabolites (adenosine, $H^+$, $CO_2$, $K^+$, lactate, and decreased $PO_2$), increasing flow.
- **Reactive hyperemia:** A temporary flow overshoot after a brief occlusion.
- **Myogenic autoregulation (Bayliss effect):** Stretch from elevated pressure triggers smooth muscle contraction, stabilizing flow.
- **Endothelium-derived factors:** Nitric oxide and prostacyclin dilate; endothelin-1 constricts.
- **Shear-stress-dependent dilation (flow-mediated dilation):** Increased flow raises endothelial NO production.
- **Tubuloglomerular feedback** (kidney) and **hypoxic pulmonary vasoconstriction** (lung) are organ-specific examples.

| Organ | Autoregulation strength | Notes |
| --- | --- | --- |
| Brain | Strong (approx. MAP 60–150 mmHg) | Sensitive to arterial $PCO_2$ |
| Kidney | Strong (approx. MAP 80–180 mmHg) | Myogenic and tubuloglomerular feedback |
| Heart | Strong | Metabolic; high oxygen extraction |
| Skeletal muscle | Moderate at rest; large range with exercise | Metabolic vasodilation |
| Skin | Weak; controlled by thermoregulation | Sympathetic control dominates |

Autoregulatory ranges are approximate and differ among individuals and conditions.

---

### Capillary Exchange and Fluid Balance

Net fluid movement across capillary walls follows the **Starling principle**:

$$J_v = K_f\left[(P_c - P_i) - \sigma(\pi_c - \pi_i)\right]$$

where $J_v$ is net filtration, $K_f$ is the filtration coefficient, $P_c$ and $P_i$ are capillary and interstitial hydrostatic pressures, $\pi_c$ and $\pi_i$ are capillary and interstitial oncotic pressures, and $\sigma$ is the reflection coefficient.

**Example**

With $P_c = 25\ mmHg$ (mean), $P_i = -2\ mmHg$, $\pi_c = 25\ mmHg$, $\pi_i = 8\ mmHg$, and $\sigma = 0.9$:

$$J_v / K_f = (25 + 2) - 0.9(25 - 8) = 27 - 15.3 = +11.7\ mmHg$$

**Output**

```plaintext
Net driving pressure ≈ +11.7 mmHg (net filtration)
```

The lymphatic system returns excess filtered fluid (about 2–4 L/day in humans) to the venous circulation. Contemporary revisions of the classical Starling model, which incorporate the endothelial glycocalyx, indicate that net reabsorption at the venous end of capillaries is smaller than classically portrayed. Values vary among tissues and models.

**Causes of Edema**

| Cause | Mechanism |
| --- | --- |
| Increased capillary hydrostatic pressure | Heart failure, venous obstruction, volume overload |
| Decreased plasma oncotic pressure | Hypoalbuminemia (liver disease, nephrotic syndrome, malnutrition) |
| Increased capillary permeability | Inflammation, burns, sepsis (lower $\sigma$) |
| Lymphatic obstruction | Lymphedema, filariasis, surgery |

---

### Regional Blood Flow Distribution

Approximate distribution of resting cardiac output in an adult human:

| Organ or region | % of cardiac output | Notes |
| --- | --- | --- |
| Liver (hepatic artery + portal vein) | ~25–27% | Receives about one-quarter of CO; most via the portal vein |
| Kidneys | ~20–22% | Very high flow relative to mass |
| Skeletal muscle | ~15–20% (resting) | Can exceed 80% during intense exercise |
| Brain | ~12–15% | Roughly constant across activity levels |
| Gastrointestinal tract | ~20–25% (including hepatic portal supply) | Rises after meals |
| Heart (coronary) | ~4–5% | High oxygen extraction |
| Skin | ~5–8% | Highly variable with temperature |
| Other | ~5–10% | Bone, adipose tissue, and others |

Percentages overlap in some references (for example, portal-supplied liver flow counted with the gut), so published values do not sum exactly to 100%.

---

### Exercise, Posture, and Other Physiological Challenges

#### Dynamic Exercise

- Sympathetic activation and withdrawal of vagal tone raise heart rate and contractility.
- Metabolic vasodilation in working muscle lowers regional resistance; vasoconstriction in the gut, kidney, and skin redistributes flow.
- The muscle pump and respiratory pump increase venous return.
- Cardiac output can rise four- to six-fold in healthy adults (higher in trained athletes).
- Systolic pressure rises, whereas mean arterial pressure rises only modestly because TPR falls; diastolic pressure typically changes little.

#### Static (Isometric) Exercise

Sustained contraction compresses vessels, raising TPR and causing a pronounced rise in both systolic and diastolic pressure (the **pressor response**), driven by the exercise pressor reflex and central command.

#### Orthostatic Challenge (Standing)

Standing shifts ~500–700 mL of blood into the legs and abdomen. Falling venous return reduces stroke volume and arterial pressure, unloading the baroreceptors. Reflex tachycardia and vasoconstriction restore pressure within seconds; failure causes **orthostatic hypotension**.

#### Hemorrhage

| Stage | Approx. blood loss (adult) | Compensation and signs |
| --- | --- | --- |
| I | < 15% | Minimal change; heart rate may be normal |
| II | 15–30% | Tachycardia, narrowed pulse pressure, vasoconstriction |
| III | 30–40% | Hypotension, marked tachycardia, altered mental status |
| IV | > 40% | Severe shock, life-threatening |

Compensation includes baroreflex-mediated sympathetic activation, RAAS and ADH activation, and shift of interstitial fluid into capillaries (transcapillary refill).

#### Diving, Heat, and Altitude

- **Diving reflex** (in diving mammals and, to a lesser degree, in humans): bradycardia and peripheral vasoconstriction conserve oxygen for the heart and brain.
- **Heat exposure:** Cutaneous vasodilation lowers TPR and increases skin blood flow, shifting blood volume peripherally.
- **High altitude:** Hypoxia triggers chemoreceptor-driven sympathetic activation, hypoxic pulmonary vasoconstriction (raising pulmonary pressure), and increased hematocrit over time.

---

### Pulmonary Circulation

The pulmonary circuit carries the same cardiac output as the systemic circuit at much lower pressure.

| Feature | Pulmonary | Systemic |
| --- | --- | --- |
| Mean arterial pressure | ~15 mmHg | ~93 mmHg |
| Vascular resistance | ~1/10 of systemic | High |
| Arterial wall | Thin, less muscular | Thick |
| Response to hypoxia | Vasoconstriction | Usually vasodilation |

Because pulmonary resistance is low, the pressure gradient needed to drive 5 L/min is small:

$$PVR = \frac{P_{PA,mean} - P_{LA}}{CO}$$

**Example**

With $P_{PA,mean} = 15\ mmHg$, $P_{LA} = 8\ mmHg$, and $CO = 5\ L/min$:

$$PVR = \frac{15 - 8}{5} = 1.4\ mmHg \cdot min/L\ (\text{Wood units})$$

**Output**

```plaintext
PVR = 1.4 Wood units
```

Pulmonary vascular resistance falls with recruitment and distension of capillaries as flow rises, protecting the lung from large pressure increases during exercise.

---

### Measurement of Blood Pressure and Flow

#### Blood Pressure Measurement

| Method | Principle | Notes |
| --- | --- | --- |
| **Auscultatory (Korotkoff)** | A cuff is inflated above systolic pressure and slowly deflated; sounds appear (phase I = systolic) and disappear (phase V ≈ diastolic) as turbulent flow begins and ends | Standard clinical reference technique |
| **Oscillometric** | Cuff pressure oscillations are analyzed to estimate MAP; systolic and diastolic values are derived by algorithm | Used by automated devices; algorithms vary among manufacturers |
| **Intra-arterial catheter** | Pressure transducer connected to an arterial line | Continuous and accurate; invasive |
| **Tonometry and volume-clamp methods** | Applanation or finger-cuff photoplethysmography | Noninvasive continuous estimation |
| **Ambulatory blood pressure monitoring (ABPM)** | Automated measurements over 24 h | Detects white-coat and masked hypertension |

Measurement accuracy depends on correct cuff size, arm position at heart level, rest period, and technique. Cuffs that are too small overestimate pressure.

#### Blood Flow Measurement

| Method | Principle |
| --- | --- |
| **Electromagnetic flowmeter** | Blood moving in a magnetic field induces a voltage proportional to velocity |
| **Doppler ultrasound** | Frequency shift of reflected ultrasound gives velocity; flow estimated as $Q = v \times A$ |
| **Transit-time ultrasound** | Compares upstream and downstream ultrasound travel times |
| **Fick principle** | Flow derived from oxygen consumption and arteriovenous oxygen difference |
| **Thermodilution** | A cold bolus injected into the right atrium; temperature curve at the pulmonary artery yields CO |
| **Indicator (dye) dilution** | Concentration–time curve of an injected tracer |
| **Phase-contrast MRI** | Velocity-encoded imaging of flow in vessels |
| **Laser Doppler flowmetry and laser speckle imaging** | Microcirculatory flow |

**Fick Principle**

$$CO = \frac{\dot{V}_{O_2}}{C_a O_2 - C_v O_2}$$

where $\dot{V}_{O_2}$ is oxygen consumption and $C_aO_2 - C_vO_2$ is the arteriovenous oxygen content difference.

**Example**

With $\dot{V}_{O_2} = 250\ mL/min$, $C_aO_2 = 20\ mL/dL$, and $C_vO_2 = 15\ mL/dL$:

$$CO = \frac{250}{(20 - 15)\ mL/dL} = 50\ dL/min = 5.0\ L/min$$

**Output**

```plaintext
CO = 5.0 L/min
```

---

### Calculation Script Example

```python
import math

def map_estimate(p_sys, p_dia):
    return p_dia + (p_sys - p_dia) / 3.0

def pulse_pressure(p_sys, p_dia):
    return p_sys - p_dia

def tpr(map_mmhg, cvp_mmhg, co_l_min):
    """Total peripheral resistance in mmHg·min/L."""
    return (map_mmhg - cvp_mmhg) / co_l_min

def poiseuille_ratio(r_old, r_new):
    """Resistance ratio R_new / R_old for a radius change (all else constant)."""
    return (r_old / r_new) ** 4

def fick_co(vo2_ml_min, cao2_ml_dl, cvo2_ml_dl):
    """Cardiac output in L/min from the Fick principle."""
    return vo2_ml_min / ((cao2_ml_dl - cvo2_ml_dl) * 10.0)

def starling_net(pc, pi, pi_c, pi_i, sigma=1.0):
    return (pc - pi) - sigma * (pi_c - pi_i)

p_sys, p_dia = 120, 80
mean_ap = map_estimate(p_sys, p_dia)
print("MAP:", round(mean_ap, 1))
print("PP:", pulse_pressure(p_sys, p_dia))
print("TPR:", round(tpr(mean_ap, 3, 5.0), 1))
print("Resistance ratio (radius x0.8):", round(poiseuille_ratio(1.0, 0.8), 2))
print("Fick CO:", round(fick_co(250, 20, 15), 2))
print("Starling net:", round(starling_net(25, -2, 25, 8, 0.9), 1))
```

**Output**

```plaintext
MAP: 93.3
PP: 40
TPR: 18.1
Resistance ratio (radius x0.8): 2.44
Fick CO: 5.0
Starling net: 11.7
```

---

### Comparative and Evolutionary Perspectives

| Group | Pressure and flow features |
| --- | --- |
| **Fish** | Single circuit; heart pressure drops across the gills, so systemic pressure is lower (~30–60 mmHg in many teleosts, varying with species) |
| **Amphibians and reptiles** | Double circulation with partial mixing; flow patterns between pulmonary and systemic circuits can be adjusted (shunting) |
| **Birds and mammals** | Fully separated circuits; high systemic pressure; mean arterial pressure is roughly similar (~90–110 mmHg) across most mammals regardless of size |
| **Giraffe** | Very high arterial pressure at heart level (reported ~200 mmHg or more) to perfuse the brain ~2 m above the heart; thick arterial walls, tight skin, and specialized vascular features resist leg edema |
| **Small mammals** | Very high heart rates (hundreds of bpm), high mass-specific cardiac output |
| **Large mammals** | Lower resting heart rates; heart rate scales approximately as $HR \propto M^{-0.25}$ |
| **Diving mammals** | Marked bradycardia, peripheral vasoconstriction, and blood-flow redistribution |
| **Open circulation invertebrates** | Low pressure (typically a few mmHg); hemolymph bathes tissues directly; flow assisted by body movement |

Scaling relationships are empirical and have exceptions.

---

### Pathophysiology and Clinical Correlates

| Condition | Pressure and flow basis |
| --- | --- |
| **Hypertension** | Sustained elevation of arterial pressure from increased CO and/or TPR; leads to ventricular hypertrophy, vascular remodeling, and end-organ damage (kidney, retina, brain) |
| **Hypotension and shock** | Inadequate perfusion pressure and tissue flow; types include hypovolemic, cardiogenic, obstructive, and distributive |
| **Orthostatic hypotension** | Failure of baroreflex or venous return compensation upon standing |
| **Atherosclerotic stenosis** | Luminal narrowing sharply increases resistance (via the $r^4$ dependence) and turbulence; flow falls distal to critical stenoses |
| **Aortic stenosis** | Left ventricular outflow obstruction; high intraventricular systolic pressure; reduced stroke volume if severe |
| **Aortic regurgitation** | Wide pulse pressure (low diastolic pressure due to backflow, high systolic due to larger stroke volume) |
| **Arteriovenous fistula** | Low-resistance shunt around capillaries; raises venous return and cardiac output, lowers diastolic pressure |
| **Pulmonary hypertension** | Increased pulmonary vascular resistance; right ventricular overload |
| **Heart failure** | Reduced cardiac output with elevated filling pressures and neurohumoral activation (RAAS, sympathetic) |
| **Edema** | Imbalance of Starling forces or lymphatic drainage |
| **Peripheral artery disease** | Reduced limb perfusion; exertional claudication; reduced ankle–brachial index |
| **Raynaud's phenomenon** | Reversible digital vasospasm |

#### Hypertension Classification (Adult Humans)

Classification thresholds differ among guidelines (for example, American and European), and categories are periodically revised. A representative scheme based on office measurements:

| Category | Systolic (mmHg) | Diastolic (mmHg) |
| --- | --- | --- |
| Normal | < 120 | and < 80 |
| Elevated | 120–129 | and < 80 |
| Stage 1 | 130–139 | or 80–89 |
| Stage 2 | ≥ 140 | or ≥ 90 |
| Hypertensive crisis | > 180 | and/or > 120 |

Diagnosis requires repeated measurements under standardized conditions. Individual treatment decisions depend on total cardiovascular risk and should be made by qualified clinicians.

#### Antihypertensive Drug Targets (Conceptual)

| Class | Primary target |
| --- | --- |
| ACE inhibitors / ARBs | Block angiotensin II formation or receptor |
| Calcium channel blockers | Reduce vascular smooth muscle contraction and cardiac contractility |
| Thiazide-type diuretics | Reduce volume via renal sodium excretion |
| β-blockers | Reduce heart rate, contractility, and renin release |
| Mineralocorticoid receptor antagonists | Block aldosterone effects |
| Vasodilators | Directly relax vascular smooth muscle |

---

### Practical Study Examples

**Example: Why Does a Small Vasoconstriction Matter?**

A 20% decrease in arteriolar radius (to $0.8r$) increases resistance by:

$$\frac{1}{0.8^4} = \frac{1}{0.4096} \approx 2.44$$

so resistance rises by about 144%, and flow at a fixed pressure gradient falls to about 41% of its original value. This explains why modest changes in arteriolar tone control regional flow and systemic pressure.

**Example: Predicting the Effect of Hemorrhage on Pulse Pressure**

Blood loss reduces stroke volume, so $PP \approx SV/C_a$ falls. Reflex vasoconstriction raises diastolic pressure. The combined effect is a narrowed pulse pressure, an early clinical sign of volume loss.

**Example: Exercise and Mean Arterial Pressure**

During dynamic leg exercise, $CO$ rises (for example, from 5 to 15 L/min) while $TPR$ falls because of muscle vasodilation. If TPR falls from 18 to 8 mmHg·min/L, then:

$$MAP \approx 15 \times 8 + 3 = 123\ mmHg$$

which is higher than rest (~93 mmHg), but far less than it would be if TPR had not fallen (15 × 18 + 3 = 273 mmHg).

**Output**

```plaintext
MAP (exercise) ≈ 123 mmHg vs. hypothetical 273 mmHg with unchanged TPR
```

These figures are illustrative; real exercise responses vary, and the 8 mmHg·min/L value is chosen for demonstration.

**Example: Interpreting a Wide Pulse Pressure**

A reading of 160/50 mmHg yields $PP = 110\ mmHg$. Possible contributors include stiff, noncompliant arteries (older age), aortic regurgitation, high-output states (anemia, hyperthyroidism, arteriovenous fistula), or bradycardia with increased stroke volume. Further assessment would be required to distinguish these causes.

---

### Summary of Structure–Function and Control Pairings

| Element | Role in pressure and flow |
| --- | --- |
| Elastic arteries | Windkessel buffering; pulse pressure damping |
| Arterioles | Primary resistance; set TPR and regional flow |
| Capillaries | Exchange; large total cross-sectional area, low velocity |
| Veins | Capacitance and venous return |
| Heart | Pressure generation and cardiac output |
| Baroreceptor reflex | Rapid pressure homeostasis |
| RAAS, ADH, ANP | Intermediate and long-term volume and tone control |
| Kidneys | Long-term pressure set point through sodium and water balance |
| Endothelium | Local flow- and shear-dependent vasomotor control |
| Lymphatics | Return of filtered fluid |

---

**Conclusion**

Blood pressure and flow arise from the interaction of the heart's pumping action, the resistance and compliance of the vascular tree, and the volume and viscosity of blood. Flow follows pressure gradients and is dominated by vessel radius through the $r^4$ dependence of resistance. The arterial tree converts pulsatile ejection into smoother flow through its elasticity, arterioles distribute flow and generate most of the pressure drop, capillaries exchange materials under Starling forces, and veins store and return blood. Rapid neural reflexes, intermediate hormonal systems, and slower renal mechanisms keep mean arterial pressure within a narrow range, while local metabolic, myogenic, and endothelial mechanisms match flow to tissue demand. Disruption at any level produces conditions such as hypertension, shock, edema, and ischemia.

**Related Topics**

- Baroreceptor reflex and autonomic cardiovascular control
- Renin–angiotensin–aldosterone system
- Capillary exchange and Starling forces
- Hemodynamics: laminar flow, turbulence, and rheology of blood
- Regulation of cardiac output (preload, afterload, contractility)
- Regional and special circulations (coronary, cerebral, renal, pulmonary)
- Hypertension and cardiovascular risk
- Circulatory shock and fluid resuscitation
- Lymphatic circulation and edema
- Exercise physiology of the cardiovascular system