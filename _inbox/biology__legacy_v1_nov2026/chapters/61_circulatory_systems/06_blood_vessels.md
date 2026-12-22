## Blood Vessels


### Overview

**Blood vessels** form a closed network of tubes that transports blood between the heart and the tissues. In mammals, this network is organized into the **systemic circuit** (left heart → body → right heart) and the **pulmonary circuit** (right heart → lungs → left heart). The vessels are not passive pipes: their walls contain endothelium, smooth muscle, and connective tissue that actively regulate flow, pressure, exchange, and immune cell trafficking.

**Key Points**

- Vessel classes in the direction of flow: **arteries → arterioles → capillaries → venules → veins**.
- Arteries carry blood away from the heart; veins carry blood toward the heart. Oxygen content is not the defining criterion (pulmonary arteries carry deoxygenated blood).
- Wall structure follows function: elastic arteries buffer pulsatile pressure, muscular arteries and arterioles regulate distribution and resistance, capillaries permit exchange, and veins act as compliant reservoirs.
- Vascular resistance depends very strongly on vessel radius (proportional to $1/r^4$ for ideal laminar flow).
- The endothelium is a metabolically active organ that secretes vasoactive, anticoagulant, and inflammatory mediators.

---

### Prerequisite Refreshers

- **Endothelium:** A single layer of squamous cells lining the lumen of all blood vessels and the heart (where it is called endocardium). It forms a selective, non-thrombogenic barrier.
- **Smooth muscle:** Involuntary, non-striated muscle that contracts under autonomic, hormonal, and local control; in vessels, its tone sets the lumen diameter.
- **Laminar flow:** Smooth, orderly flow in which fluid moves in parallel layers; velocity is highest at the vessel center and approaches zero at the wall.
- **Hemodynamics:** The physics of blood flow, relating pressure, flow, and resistance.

---

### General Wall Structure

Except for capillaries and the smallest venules, vessel walls have three concentric layers (**tunics**).

| Tunic | Composition | Main function |
| --- | --- | --- |
| **Tunica intima** | Endothelium, basement membrane, thin subendothelial connective tissue; internal elastic lamina in arteries | Smooth lining, barrier, signaling, regulation of coagulation and tone |
| **Tunica media** | Smooth muscle cells, elastic fibers, collagen; external elastic lamina in larger arteries | Contractile control of diameter, elastic recoil, wall strength |
| **Tunica adventitia (externa)** | Collagen and elastic fibers, fibroblasts, nerves, small vessels | Anchoring, structural support, innervation |

Large vessels have their own blood supply, the **vasa vasorum**, in the adventitia and outer media, because diffusion from the lumen cannot nourish a thick wall. Autonomic nerve terminals (**nervi vasorum**) reach the adventitia–media border.

```mermaid
flowchart LR
    A[Elastic artery] --> B[Muscular artery]
    B --> C[Arteriole]
    C --> D[Capillary bed]
    D --> E[Venule]
    E --> F[Vein]
    F --> G[Large vein: vena cava]
```

---

### Arteries

#### Elastic (Conducting) Arteries

- **Examples:** Aorta, pulmonary trunk, common carotid, subclavian, common iliac.
- **Structure:** Thick media rich in concentric **elastic lamellae** (the human aorta has dozens of layers) alternating with smooth muscle and collagen.
- **Function:** The **Windkessel effect**. During systole, the wall stretches and stores part of the stroke volume; during diastole, elastic recoil continues to push blood forward, converting pulsatile ejection into more continuous flow and sustaining diastolic pressure.

#### Muscular (Distributing) Arteries

- **Examples:** Coronary, brachial, femoral, radial, renal, mesenteric arteries.
- **Structure:** Media dominated by smooth muscle, with distinct internal and external elastic laminae.
- **Function:** Distribute blood to organs; moderate regulation of regional flow.

#### Arterioles (Resistance Vessels)

- **Diameter:** Typically < 100 µm (often ~10–50 µm in the terminal portions).
- **Structure:** One to a few layers of smooth muscle; the terminal arteriole is followed by **metarterioles** with discontinuous muscle in some beds, and a **precapillary sphincter** at each capillary origin.
- **Function:** The principal site of systemic vascular resistance. Small changes in radius produce large changes in resistance and pressure, so arterioles control both regional flow and mean arterial pressure.

| Feature | Elastic artery | Muscular artery | Arteriole |
| --- | --- | --- | --- |
| Approx. lumen diameter (human) | 10–25 mm (aorta) | 0.5–10 mm | 10–100 µm |
| Dominant media component | Elastin | Smooth muscle | Smooth muscle (1–3 layers) |
| Main role | Pressure buffering | Distribution | Resistance control |
| Pressure pulsatility | High | Moderate | Strongly damped |

Dimensions are approximate and vary by species and vessel.

---

### Capillaries

Capillaries are the exchange vessels, with diameters of ~5–10 µm, approximately the diameter of a red blood cell. Their walls consist of a single endothelial layer, a basement membrane, and **pericytes** (contractile, regulatory cells wrapping the endothelium).

#### Capillary Types

| Type | Structure | Location | Permeability |
| --- | --- | --- | --- |
| **Continuous** | Uninterrupted endothelium with tight junctions; intercellular clefts | Muscle, lung, skin, adipose tissue, CNS | Small solutes, gases, water via clefts; transport via vesicles |
| **Continuous (blood–brain barrier)** | Extensive tight junctions, few vesicles, astrocytic end-feet, pericytes | Brain, retina | Highly restricted; relies on specific transporters |
| **Fenestrated** | Pores (~60–80 nm) bridged by a thin diaphragm | Kidney glomerulus, intestinal villi, endocrine glands | High water and small-solute permeability |
| **Sinusoidal (discontinuous)** | Large gaps, incomplete or absent basement membrane | Liver, spleen, bone marrow | Passage of proteins and cells |

#### Mechanisms of Exchange

1. **Diffusion:** Gases ($O_2$, $CO_2$) and lipid-soluble molecules cross by diffusion down concentration gradients; the primary mode of exchange.
2. **Bulk flow (filtration and reabsorption):** Driven by hydrostatic and oncotic pressure differences (Starling forces).
3. **Vesicular transport (transcytosis):** Carries macromolecules such as albumin and insulin across endothelial cells.
4. **Paracellular pathways:** Water, ions, and small solutes pass through intercellular clefts or large pores.

#### Starling Principle

Net fluid movement across the capillary wall is described by:

$$J_v = K_f\left[(P_c - P_i) - \sigma(\pi_c - \pi_i)\right]$$

where $J_v$ is net filtration rate, $K_f$ is the filtration coefficient (permeability × surface area), $P_c$ and $P_i$ are capillary and interstitial hydrostatic pressures, $\pi_c$ and $\pi_i$ are capillary and interstitial oncotic pressures, and $\sigma$ is the reflection coefficient.

**Example**

Consider textbook values for a skeletal muscle capillary: arterial end $P_c = 35\ mmHg$, venous end $P_c = 15\ mmHg$, $P_i = 0\ mmHg$, $\pi_c = 25\ mmHg$, $\pi_i = 0\ mmHg$, and $\sigma = 1$.

Arterial end net driving pressure:

$$(35 - 0) - (25 - 0) = +10\ mmHg$$

Venous end net driving pressure:

$$(15 - 0) - (25 - 0) = -10\ mmHg$$

**Output**

```plaintext
Arterial end: +10 mmHg  (net filtration)
Venous end:   -10 mmHg  (net reabsorption)
```

These are idealized values; in many tissues, net filtration occurs along the entire capillary length, and the lymphatic system returns the excess fluid. Revised Starling models (including the endothelial glycocalyx) predict less reabsorption than the classical model suggests.

#### Capillary Flow Regulation

- **Precapillary sphincters** and arteriolar tone adjust the number of perfused capillaries (**capillary recruitment**).
- **Vasomotion:** Intermittent, rhythmic contraction of arterioles and metarterioles in some tissues.
- Total capillary cross-sectional area is very large (several hundred times the aorta's), so blood velocity is lowest here, maximizing time for exchange.

---

### Veins

#### Structure

- **Venules:** Postcapillary venules (10–50 µm) consist of endothelium and pericytes and are the main site of leukocyte extravasation and inflammatory permeability changes. Muscular venules have one or two smooth muscle layers.
- **Small and medium veins:** Thinner media than comparable arteries, thick adventitia, and **venous valves**.
- **Large veins:** Vena cavae and pulmonary veins; the adventitia is the thickest layer and often contains longitudinal smooth muscle bundles.

#### Venous Valves

- Paired, semilunar endothelial folds with a collagen/elastin core that prevent retrograde flow.
- Most abundant in the limbs, absent in the vena cavae, and rare in the brain and viscera.
- Work together with the **skeletal muscle pump** and the **respiratory pump** to return blood against gravity.

#### Venous Capacitance

Veins are highly compliant and contain ~60–70% of the total blood volume at rest in humans (approximate), serving as a **capacitance reservoir**. Sympathetic venoconstriction mobilizes this volume to increase venous return and cardiac preload.

| Feature | Artery | Vein |
| --- | --- | --- |
| Wall thickness | Thick | Thin |
| Lumen | Narrow, round | Wide, often collapsed in section |
| Elastic laminae | Prominent | Weak or absent |
| Valves | Absent (except at semilunar valve roots) | Present in medium veins, especially in the limbs |
| Pressure | High and pulsatile | Low and mostly steady |
| Compliance | Low | High (~10–30 times arterial in many beds) |

#### Venous Return Mechanisms

1. **Residual pressure** from the heart and capillaries.
2. **Skeletal muscle pump:** Contracting muscles compress veins; valves force blood toward the heart.
3. **Respiratory pump:** Inspiration lowers intrathoracic pressure and raises abdominal pressure, promoting flow toward the right atrium.
4. **Venoconstriction:** Sympathetic stimulation reduces venous capacity.
5. **Cardiac suction:** Ventricular relaxation and descent of the AV plane contribute to atrial filling.

---

### Schematic of Vessel Wall Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" font-family="Arial, Helvetica, sans-serif">
<title>Artery vs Vein Wall Structure (svg_diagram)</title>
<text x="320" y="22" font-size="15" font-weight="bold" text-anchor="middle">Artery vs Vein Wall Structure (svg_diagram)</text>

<text x="160" y="50" font-size="13" font-weight="bold" text-anchor="middle">Artery</text>
<circle cx="160" cy="180" r="110" fill="#e8c7a0" stroke="#7a5230" stroke-width="2" />
<circle cx="160" cy="180" r="95" fill="#c97b7b" stroke="#8b1a1a" stroke-width="2" />
<circle cx="160" cy="180" r="55" fill="#f2e3e3" stroke="#8b1a1a" stroke-width="2" />
<circle cx="160" cy="180" r="38" fill="#ffffff" stroke="#555" stroke-width="1.5" />
<text x="160" y="184" font-size="10" text-anchor="middle">Lumen</text>

<text x="480" y="50" font-size="13" font-weight="bold" text-anchor="middle">Vein</text>
<ellipse cx="480" cy="180" rx="125" ry="105" fill="#e8c7a0" stroke="#7a5230" stroke-width="2" />
<ellipse cx="480" cy="180" rx="95" ry="80" fill="#d6a6c4" stroke="#6b3a6b" stroke-width="2" />
<ellipse cx="480" cy="180" rx="85" ry="70" fill="#f2e3f2" stroke="#6b3a6b" stroke-width="2" />
<ellipse cx="480" cy="180" rx="75" ry="60" fill="#ffffff" stroke="#555" stroke-width="1.5" />
<text x="480" y="184" font-size="10" text-anchor="middle">Lumen (wide)</text>

<text x="160" y="300" font-size="10" text-anchor="middle" fill="#7a5230">Adventitia (outer ring)</text>
<text x="160" y="314" font-size="10" text-anchor="middle" fill="#8b1a1a">Media (thick, red ring)</text>
<text x="160" y="328" font-size="10" text-anchor="middle" fill="#555">Intima (thin pale ring)</text>

<text x="480" y="300" font-size="10" text-anchor="middle" fill="#7a5230">Adventitia (thick outer layer)</text>
<text x="480" y="314" font-size="10" text-anchor="middle" fill="#6b3a6b">Media (thin, purple ring)</text>
<text x="480" y="328" font-size="10" text-anchor="middle" fill="#555">Intima (thin pale ring)</text>
<text x="320" y="365" font-size="10" text-anchor="middle">Schematic cross-sections; not to scale</text>
</svg>

---

### Hemodynamics of Blood Vessels

#### Pressure Profile Along the Circulation

Approximate mean pressures in an adult human at rest:

| Segment | Mean pressure (mmHg) |
| --- | --- |
| Aorta | ~93 (120/80) |
| Large arteries | ~90 |
| Arterioles | Falls from ~80 to ~35 |
| Capillaries | ~35 (arterial end) to ~15 (venous end) |
| Venules and small veins | ~15 to ~10 |
| Vena cava | ~2–5 |
| Right atrium | ~0–5 |

The largest pressure drop occurs across the arterioles, consistent with their role as the primary resistance vessels.

#### Flow, Pressure, and Resistance

The hemodynamic analogue of Ohm's law:

$$Q = \frac{\Delta P}{R}$$

where $Q$ is flow, $\Delta P$ is the pressure difference between two points, and $R$ is resistance.

For steady laminar flow of a Newtonian fluid in a rigid cylindrical tube, **Poiseuille's law** gives:

$$Q = \frac{\pi \Delta P r^4}{8 \eta L}$$

and the resistance is:

$$R = \frac{8 \eta L}{\pi r^4}$$

where $r$ is the radius, $\eta$ is the fluid viscosity, and $L$ is the vessel length. Real blood is non-Newtonian (shear-thinning), vessels are compliant and branching, and flow is pulsatile, so Poiseuille's law is a first approximation.

**Example**

If an arteriole's radius is reduced by 50% (to $r/2$) with all other factors constant:

$$\frac{R_{new}}{R_{old}} = \frac{1/(r/2)^4}{1/r^4} = 16$$

**Output**

```plaintext
Resistance increases 16-fold; flow falls to 1/16 at the same pressure difference.
```

#### Total Peripheral Resistance and Mean Arterial Pressure

$$MAP = CO \times TPR + CVP$$

which is often simplified, when CVP is small, to $MAP \approx CO \times TPR$. A common bedside estimate is:

$$MAP \approx P_{dia} + \frac{1}{3}(P_{sys} - P_{dia})$$

**Example**

For $P_{sys} = 120\ mmHg$ and $P_{dia} = 80\ mmHg$:

$$MAP \approx 80 + \frac{1}{3}(40) = 93.3\ mmHg$$

**Output**

```plaintext
MAP ≈ 93.3 mmHg
```

#### Series and Parallel Resistances

Resistances of vessels arranged in series add:

$$R_{total} = R_1 + R_2 + \dots + R_n$$

Resistances in parallel combine as reciprocals:

$$\frac{1}{R_{total}} = \frac{1}{R_1} + \frac{1}{R_2} + \dots + \frac{1}{R_n}$$

Because the organs are arranged in parallel, the total systemic resistance is lower than the resistance of any single organ bed, and a change in one organ's resistance redistributes flow without necessarily changing overall pressure.

#### Velocity and Cross-Sectional Area

For continuity of flow, velocity is inversely proportional to total cross-sectional area:

$$v = \frac{Q}{A}$$

| Segment | Relative total cross-sectional area | Relative velocity |
| --- | --- | --- |
| Aorta | 1 | Highest |
| Arterioles | Increasing | Decreasing |
| Capillaries | Largest (~several hundred–1000×) | Lowest |
| Venules and veins | Decreasing | Increasing |

#### Wall Tension: Law of Laplace

For a thin-walled cylinder:

$$T = P \cdot r$$

and wall stress:

$$\sigma = \frac{P \cdot r}{h}$$

where $T$ is wall tension, $P$ is transmural pressure, $r$ is the radius, and $h$ is the wall thickness. Capillaries tolerate high pressures with a very thin wall because of their tiny radius, whereas large vessels such as the aorta require thick, strong walls. In an aneurysm, increasing radius raises wall tension, which can create a positive feedback toward rupture.

#### Compliance and Pulse Pressure

Compliance describes the change in volume for a change in pressure:

$$C = \frac{\Delta V}{\Delta P}$$

Pulse pressure is:

$$PP = P_{sys} - P_{dia}$$

and is approximately proportional to stroke volume divided by arterial compliance. Stiffening of arteries with age reduces compliance and raises pulse pressure, particularly systolic pressure.

#### Flow Type and the Reynolds Number

$$Re = \frac{\rho v D}{\eta}$$

where $\rho$ is fluid density, $v$ is mean velocity, $D$ is the vessel diameter, and $\eta$ is viscosity. Flow is typically laminar when $Re < 2000$. Turbulence may occur in the ascending aorta at peak systolic velocities, at stenoses, or at bifurcations, and produces audible bruits and murmurs.

#### Shear Stress

For Poiseuille flow, wall shear stress is:

$$\tau = \frac{4 \eta Q}{\pi r^3}$$

Physiological laminar shear stress (~10–20 dyn/cm² in many arteries) promotes endothelial nitric oxide production and an anti-inflammatory phenotype, whereas low or oscillatory shear at bends and bifurcations is associated with atherosclerosis susceptibility.

---

### Calculation Script Example

```python
import math

def poiseuille_resistance(eta_pa_s, length_m, radius_m):
    """Resistance (Pa·s/m^3) of a rigid cylindrical tube."""
    return 8.0 * eta_pa_s * length_m / (math.pi * radius_m ** 4)

def reynolds_number(rho_kg_m3, v_m_s, diameter_m, eta_pa_s):
    return rho_kg_m3 * v_m_s * diameter_m / eta_pa_s

def map_estimate(p_sys, p_dia):
    return p_dia + (p_sys - p_dia) / 3.0

eta = 3.5e-3          # approximate blood viscosity, Pa·s
L = 0.05              # 5 cm arteriole segment
r1 = 25e-6            # 25 µm radius
r2 = r1 / 2           # radius halved

R1 = poiseuille_resistance(eta, L, r1)
R2 = poiseuille_resistance(eta, L, r2)

print("Resistance ratio (halved radius):", round(R2 / R1, 1))
print("Reynolds number (aorta):",
      round(reynolds_number(1060, 0.4, 0.025, eta)))
print("MAP:", round(map_estimate(120, 80), 1))
```

**Output**

```plaintext
Resistance ratio (halved radius): 16.0
Reynolds number (aorta): 3029
MAP: 93.3
```

The aortic Reynolds number in this example exceeds 2000 because of the chosen peak-velocity input; transitional or locally disturbed flow can occur at peak systole in a healthy aorta, and the result depends strongly on the velocity and diameter assumed.

---

### Regulation of Vascular Tone

#### Neural Control

- **Sympathetic vasoconstrictor fibers:** Release norepinephrine, which acts on $\alpha_1$-adrenergic receptors to cause vasoconstriction; tonic firing sets baseline tone. Arterioles of the skin, gut, and kidney are densely innervated.
- **Sympathetic vasodilation:** Skeletal muscle arterioles also carry $\beta_2$ receptors responsive to circulating epinephrine, producing vasodilation at low concentrations.
- **Parasympathetic influences:** Limited in most beds; important in genital, salivary gland, and some cranial vessels.

#### Endothelium-Derived Mediators

| Mediator | Source | Effect |
| --- | --- | --- |
| **Nitric oxide (NO)** | eNOS from L-arginine | Smooth muscle relaxation via cGMP; inhibits platelet aggregation |
| **Prostacyclin ($PGI_2$)** | Cyclooxygenase pathway | Vasodilation, platelet inhibition |
| **Endothelium-derived hyperpolarizing factor (EDHF)** | Endothelium | Smooth muscle hyperpolarization, particularly in small vessels |
| **Endothelin-1 (ET-1)** | Endothelium | Potent, long-lasting vasoconstriction |
| **Thromboxane $A_2$** | Platelets | Vasoconstriction and platelet activation |

#### Humoral Control

- **Angiotensin II:** Potent vasoconstrictor; stimulates aldosterone release.
- **Vasopressin (ADH):** Vasoconstriction at high concentrations; water retention at lower ones.
- **Atrial natriuretic peptide (ANP):** Vasodilation and natriuresis.
- **Epinephrine and norepinephrine** (adrenal medulla): Receptor-dependent effects.
- **Kinins (bradykinin):** Vasodilation via endothelial NO and prostaglandins.

#### Local (Metabolic and Myogenic) Control

- **Active hyperemia:** Increased metabolism produces vasodilator metabolites (adenosine, $H^+$, $CO_2$, $K^+$, lactate, decreased $O_2$), raising local flow.
- **Reactive hyperemia:** Flow overshoot after temporary occlusion.
- **Autoregulation:** Brain, kidney, and heart maintain relatively constant flow over a range of perfusion pressures.
- **Myogenic response:** Stretch of smooth muscle by increased pressure triggers contraction (Bayliss effect), stabilizing capillary pressure.
- **Hypoxic pulmonary vasoconstriction:** Pulmonary arterioles constrict in poorly ventilated alveoli, directing blood to better-ventilated regions (opposite to most systemic beds, where hypoxia causes dilation).

#### Smooth Muscle Contraction Mechanism

Vasoconstrictor stimuli raise intracellular $Ca^{2+}$ (via voltage-gated channels and $IP_3$-mediated release from the sarcoplasmic reticulum). $Ca^{2+}$ binds calmodulin, activating **myosin light chain kinase (MLCK)**, which phosphorylates myosin light chains to enable cross-bridge cycling. Relaxation occurs when $Ca^{2+}$ falls and **myosin light chain phosphatase (MLCP)** dephosphorylates myosin. The **RhoA/Rho kinase** pathway inhibits MLCP and thereby enhances $Ca^{2+}$ sensitivity.

NO signaling: NO activates soluble guanylyl cyclase, increasing cGMP, which activates protein kinase G and lowers cytosolic $Ca^{2+}$ and sensitivity.

---

### Blood Pressure Regulation (Vascular Perspective)

```mermaid
flowchart TD
    A[Fall in arterial pressure] --> B[Baroreceptor firing decreases]
    B --> C[Medullary cardiovascular centers]
    C --> D[Sympathetic output increases]
    C --> E[Vagal output decreases]
    D --> F[Arteriolar and venous constriction]
    D --> G[Increased heart rate and contractility]
    E --> G
    F --> H[Pressure restored]
    G --> H
    A --> I[Renal perfusion falls: renin release]
    I --> J[Angiotensin II: vasoconstriction, aldosterone]
    J --> H
```

- **Short-term:** The baroreceptor reflex (carotid sinus and aortic arch) responds within seconds.
- **Intermediate:** Renin–angiotensin–aldosterone system and capillary fluid shifts.
- **Long-term:** Renal control of blood volume (pressure natriuresis).

---

### Lymphatic Vessels (Accessory Circulation)

The lymphatic system is a one-way, low-pressure drainage network that returns interstitial fluid, proteins, and immune cells to the venous circulation.

- **Lymphatic capillaries:** Blind-ended, with overlapping endothelial flaps (button-like junctions) anchored by filaments; they take up interstitial fluid.
- **Collecting vessels:** Contain valves and smooth muscle; spontaneous contraction (lymphangion pumping) propels lymph.
- **Lymph nodes:** Filter lymph and house immune cells.
- **Thoracic duct and right lymphatic duct:** Return lymph to the venous system at the junctions of the subclavian and internal jugular veins.
- **Functions:** Fluid balance, absorption of dietary lipids (lacteals in intestinal villi), and immune surveillance.

Lymphatic dysfunction results in **lymphedema**.

---

### Specialized and Regional Circulations

| Circulation | Distinctive features |
| --- | --- |
| **Coronary** | High oxygen extraction; left ventricular flow mostly during diastole; strong metabolic autoregulation |
| **Cerebral** | Tight autoregulation; blood–brain barrier; sensitive to $CO_2$ (hypercapnia dilates vessels) |
| **Pulmonary** | Low pressure (~25/8 mmHg), low resistance, thin-walled arteries; hypoxic vasoconstriction |
| **Renal** | High flow (~20–25% of cardiac output); myogenic and tubuloglomerular feedback autoregulation; two capillary beds in series (glomerular and peritubular) |
| **Hepatic portal** | Dual supply (hepatic artery and portal vein); sinusoidal capillaries |
| **Cutaneous** | Thermoregulation; arteriovenous anastomoses; strong sympathetic control |
| **Skeletal muscle** | Large flow range; metabolic vasodilation during exercise; muscle pump |
| **Splanchnic** | Large capacitance; postprandial hyperemia |
| **Fetal** | Shunts (foramen ovale, ductus arteriosus, ductus venosus) and umbilical vessels |

#### Portal Systems

A **portal system** consists of two capillary beds linked in series by a portal vein. Examples are the **hepatic portal system** (intestine → liver) and the **hypothalamic–hypophyseal portal system** (hypothalamus → anterior pituitary).

---

### Development of Blood Vessels

- **Vasculogenesis:** De novo formation of vessels from endothelial precursors (angioblasts) in the embryo, forming the primitive vascular plexus.
- **Angiogenesis:** Sprouting of new vessels from existing ones; driven by **VEGF-A** binding to VEGFR2, with **Notch/Dll4** signaling selecting tip cells and stalk cells.
- **Arteriogenesis:** Remodeling and enlargement of existing collateral vessels in response to increased flow and shear stress.
- **Maturation:** Recruitment of pericytes and smooth muscle cells (PDGF-B/PDGFR-β, angiopoietin–Tie2 signaling) stabilizes vessels.
- **Arterial–venous specification:** Involves Notch signaling and the transcription factor COUP-TFII, which favors venous identity [Inference: pathway details derive mainly from animal model studies].
- **Postnatal angiogenesis:** Occurs in wound healing, the female reproductive cycle, exercise adaptation, and tumor growth (tumor angiogenesis is a therapeutic target).

---

### Comparative Aspects

| Group | Vascular features |
| --- | --- |
| **Invertebrates (open circulation, e.g., arthropods and most molluscs)** | Hemolymph leaves vessels and bathes tissues in sinuses (hemocoel); low pressure |
| **Closed circulation invertebrates (e.g., annelids, cephalopods)** | Vessels fully enclose blood; cephalopods have accessory (branchial) hearts |
| **Fish** | Single circuit; gill capillaries followed by systemic capillaries; moderate systemic pressure |
| **Amphibians and reptiles** | Double circulation with partial mixing in many species |
| **Birds and mammals** | Complete double circulation; high-pressure systemic arteries; arterial pressure scales weakly with body size, whereas mean pressure is roughly similar across most mammals |
| **Giraffe** | Very high arterial pressure (~200+ mmHg at the heart level, reported values vary) and thick-walled arterioles; tight skin and specialized valves and vascular structures limit lower-leg edema |
| **Diving mammals** | Large venous sinuses, retia mirabilia, and strong peripheral vasoconstriction during dives |

Countercurrent exchange systems (**retia mirabilia**) in fish swim bladders, bird legs, and the carotid rete of some ungulates conserve heat or concentrate gases.

---

### Pathology and Clinical Correlates

| Condition | Vessel-level basis |
| --- | --- |
| **Atherosclerosis** | Subendothelial lipid and inflammatory plaque formation in medium and large arteries; endothelial dysfunction, LDL retention, macrophage foam cells, smooth muscle migration, fibrous cap |
| **Arteriosclerosis (stiffening)** | Loss of elastin, collagen cross-linking, and calcification; increases pulse pressure |
| **Hypertension** | Elevated arterial pressure; often increased peripheral resistance and vascular remodeling |
| **Aneurysm** | Localized dilation, commonly aortic, due to wall weakening and elevated wall tension |
| **Aortic dissection** | Tear in the intima allows blood to enter the media, creating a false lumen |
| **Thrombosis and embolism** | Clot formation (Virchow's triad: stasis, endothelial injury, hypercoagulability) and migration |
| **Varicose veins** | Incompetent venous valves and dilated tortuous superficial veins |
| **Deep vein thrombosis (DVT)** | Thrombus in deep veins, with risk of pulmonary embolism |
| **Vasculitis** | Inflammation of vessel walls (e.g., giant cell arteritis, Kawasaki disease) |
| **Raynaud's phenomenon** | Episodic digital vasospasm |
| **Edema** | Imbalance of Starling forces or lymphatic obstruction |
| **Shock** | Inadequate tissue perfusion; hypovolemic, cardiogenic, obstructive, or distributive (e.g., septic or anaphylactic vasodilation) |
| **Diabetic microangiopathy** | Basement membrane thickening and capillary dysfunction in the retina, kidney, and nerves |

Clinical presentations and prevalence vary with population, risk factors, and diagnostic criteria.

---

### Assessment and Measurement Methods

- **Sphygmomanometry (auscultatory and oscillometric):** Noninvasive blood pressure measurement; Korotkoff sounds arise from turbulent flow as the cuff pressure falls through the arterial pressure range.
- **Arterial line:** Invasive continuous pressure monitoring.
- **Pulse palpation and ankle–brachial index (ABI):** Screen for peripheral arterial disease.
- **Doppler and duplex ultrasound:** Flow velocity and vessel anatomy; thrombus detection.
- **Angiography (CT, MR, catheter):** Lumen imaging; assess stenosis and aneurysm.
- **Intravascular ultrasound (IVUS) and optical coherence tomography (OCT):** Wall and plaque characterization.
- **Pulse wave velocity (PWV):** Index of arterial stiffness.
- **Flow-mediated dilation (FMD):** Noninvasive endothelial function assessment.
- **Wire and pressure myography:** Ex vivo functional studies of isolated vessels.
- **Intravital microscopy and laser speckle imaging:** Visualization of microcirculation.

---

### Practical Study Examples

**Example: Why Are Arterioles the Main Resistance Site?**

The resistance of a tube scales as $1/r^4$, and arterioles combine a small radius with an actively adjustable, muscular wall. Although capillaries are smaller, there are so many in parallel that their combined resistance is lower than that of the arterioles. Consequently, the largest pressure drop in the circulation occurs across the arterioles.

**Example: Predicting the Effect of a Vasodilator**

A drug dilates systemic arterioles, reducing $TPR$. If cardiac output is unchanged, $MAP = CO \times TPR$ falls. Baroreceptor unloading then raises sympathetic output and heart rate, partially compensating. Local flow to the dilated beds increases.

**Example: Edema from Low Plasma Protein**

In severe hypoalbuminemia, plasma oncotic pressure ($\pi_c$) falls. Using the Starling equation, the net filtration force increases, so more fluid enters the interstitium. When lymphatic return is overwhelmed, interstitial fluid accumulates as edema.

**Example: Standing Up Quickly**

Gravity increases venous pooling in the legs, reducing venous return and cardiac output. The baroreceptor reflex rapidly raises sympathetic tone, constricting arterioles and veins and raising heart rate. Failure of this reflex or of the venous pump produces **orthostatic hypotension**.

---

### Summary of Structure–Function Pairings

| Vessel | Distinguishing structure | Function |
| --- | --- | --- |
| Aorta and large arteries | Abundant elastin | Windkessel buffering of pulsatile pressure |
| Muscular arteries | Thick smooth muscle media | Distribution of blood to organs |
| Arterioles | Dense muscle, small radius | Primary resistance and flow control |
| Capillaries | One-cell-thick wall, high total surface area | Exchange of gases, nutrients, and wastes |
| Postcapillary venules | Pericytes, permeable junctions | Leukocyte extravasation, fluid exchange |
| Veins | Thin media, valves, high compliance | Blood return and volume reservoir |
| Lymphatics | Blind-ended capillaries, valves | Return of interstitial fluid and immune surveillance |

---

**Conclusion**

Blood vessels are structurally and functionally specialized conduits whose wall composition, caliber, and regulatory mechanisms determine how blood is buffered, distributed, exchanged, and returned. Elastic arteries smooth pulsatile output, arterioles set resistance and regional flow, capillaries permit exchange governed by diffusion and Starling forces, and veins hold and return blood. Neural, humoral, endothelial, and local metabolic signals continuously adjust vascular tone, while developmental angiogenic programs and vascular remodeling adapt the network to physiological demand. Disorders of vessel structure and regulation underlie major diseases, including hypertension, atherosclerosis, aneurysm, and thromboembolism.

**Related Topics**

- Blood pressure regulation and the baroreceptor reflex
- Hemodynamics and Poiseuille's law
- Capillary exchange and Starling forces
- Endothelial function and nitric oxide signaling
- Lymphatic system structure and function
- Angiogenesis and vascular development
- Atherosclerosis pathophysiology
- Microcirculation and tissue perfusion
- Regional circulations (coronary, cerebral, pulmonary, renal)
- Comparative circulatory systems across animals