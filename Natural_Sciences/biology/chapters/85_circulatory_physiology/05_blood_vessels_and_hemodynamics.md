## Blood Vessels and Hemodynamics


### Overview

Hemodynamics describes the physical principles governing blood flow, pressure, and resistance within the vascular system. The vasculature is not a passive set of pipes — vessel structure varies systematically by function (conduction, resistance, exchange, capacitance), and flow is governed by predictable physical laws modified by the unique rheological properties of blood.

### Vascular Architecture by Function

| Vessel Type | Primary Function | Structural Features |
| --- | --- | --- |
| Elastic (conducting) arteries | Pressure reservoir, dampen pulsatility | Thick elastin-rich media (aorta, pulmonary trunk) |
| Muscular arteries | Distribution | Thick smooth muscle media |
| Arterioles | Resistance regulation | High smooth muscle:lumen ratio; principal site of peripheral resistance |
| Capillaries | Exchange | Single endothelial layer, no smooth muscle; largest total cross-sectional area |
| Venules/veins | Capacitance (blood reservoir) | Thin walls, large compliance; contain ~60–70% of total blood volume |

```mermaid
flowchart LR
    A["Elastic Arteries<br/>(pressure reservoir)"] --> B["Muscular Arteries<br/>(distribution)"]
    B --> C["Arterioles<br/>(resistance control)"]
    C --> D["Capillaries<br/>(exchange)"]
    D --> E["Venules<br/>(collection)"]
    E --> F["Veins<br/>(capacitance)"]
```

### Poiseuille's Law and Vascular Resistance

Flow through a vessel is governed by:

$$Q = \frac{\pi \Delta P r^4}{8 \eta L}$$

where $Q$ is volumetric flow rate, $\Delta P$ is the pressure gradient, $r$ is vessel radius, $\eta$ is blood viscosity, and $L$ is vessel length. Rearranged into an Ohm's-law analog:

$$Q = \frac{\Delta P}{R}, \quad R = \frac{8 \eta L}{\pi r^4}$$

**Key Points**

- Resistance ($R$) varies with the **fourth power** of radius — a 2-fold decrease in radius increases resistance 16-fold
- This radius dependence makes arteriolar smooth muscle tone the dominant physiological lever for controlling both local blood flow and total peripheral resistance (TPR)
- Resistances in series sum directly: $R_{total} = R_1 + R_2 + R_3...$
- Resistances in parallel: $\dfrac{1}{R_{total}} = \dfrac{1}{R_1} + \dfrac{1}{R_2} + \dfrac{1}{R_3}...$ (parallel arrangement, as in organ systems fed by the aorta, lowers total resistance below any individual branch)

### Mean Arterial Pressure and Cardiac Output Relationship

$$MAP = CO \times TPR$$



$$MAP \approx DBP + \frac{1}{3}(SBP - DBP)$$

where $DBP$ and $SBP$ are diastolic and systolic blood pressure respectively. The $\frac{1}{3}$ weighting (rather than a simple average) reflects that diastole occupies a larger fraction of the cardiac cycle at physiological heart rates.

### Velocity, Cross-Sectional Area, and the Continuity Principle

$$v = \frac{Q}{A}$$

Flow velocity is inversely proportional to total cross-sectional area at any level of the circulation (continuity of flow). Despite individual capillaries being narrow, the enormous number of parallel capillaries produces the largest total cross-sectional area of any vascular level, and therefore the slowest flow velocity — functionally optimal, since it maximizes transit time for diffusional exchange.

### Laminar vs. Turbulent Flow — Reynolds Number

$$Re = \frac{\rho v D}{\eta}$$

where $\rho$ is blood density, $v$ is velocity, $D$ is vessel diameter, and $\eta$ is viscosity. Flow is typically laminar below $Re \approx 2000$ and becomes turbulent above this threshold. Turbulence increases with high velocity, large diameter, low viscosity (e.g., anemia), and is common at branch points, sites of vessel narrowing (stenosis), or valve pathology — clinically detectable as bruits or murmurs.

### Blood as a Non-Newtonian Fluid

Blood viscosity is not constant; it depends on:

- **Hematocrit**: viscosity increases roughly exponentially with hematocrit above physiological range
- **Vessel diameter (Fåhraeus–Lindqvist effect)**: apparent viscosity decreases in very small vessels (<300 μm) because red blood cells migrate axially, leaving a cell-poor layer near the vessel wall that reduces effective friction
- **Shear rate**: at low shear rates (low flow), red cells aggregate (rouleaux formation), increasing viscosity; at high shear rates, viscosity falls

[Inference — general hemorheological principle, not a fixed numeric claim] This shear-thinning behavior means blood viscosity, and therefore resistance, can shift with flow conditions even when vessel geometry is unchanged, though the magnitude of the effect depends on local hematocrit and vessel caliber.

### Vascular Compliance

$$C = \frac{\Delta V}{\Delta P}$$

Compliance describes the volume change per unit pressure change. Veins are approximately 20-fold more compliant than arteries of comparable size, consistent with their role as a volume reservoir. Arterial compliance decreases with age (arterial stiffening), which — for a given stroke volume — raises systolic pressure and widens pulse pressure, since a stiffer vessel accommodates the same volume with a larger pressure excursion.

### Pulse Pressure and Arterial Pressure Waveform

$$PP = SBP - DBP$$

Pulse pressure is influenced by stroke volume (directly) and arterial compliance (inversely). The arterial pressure waveform is not simply a passive transmission of ventricular ejection; it includes a **dicrotic notch**, corresponding to aortic valve closure, and reflected pressure waves from peripheral resistance sites that summate with the forward-traveling wave, an effect that becomes more pronounced with arterial stiffening.

### Capillary Exchange — Starling Forces

Fluid movement across capillary walls is governed by the balance of hydrostatic and oncotic pressures:

$$J_v = K_f [(P_c - P_i) - \sigma(\pi_c - \pi_i)]$$

where $J_v$ is net fluid flux, $K_f$ is the filtration coefficient, $P_c$/$P_i$ are capillary and interstitial hydrostatic pressures, $\pi_c$/$\pi_i$ are capillary and interstitial oncotic pressures, and $\sigma$ is the reflection coefficient for plasma proteins.

| Force | Direction | Typical Driver |
| --- | --- | --- |
| Capillary hydrostatic pressure ($P_c$) | Favors filtration (out of capillary) | Arterial pressure, arteriolar tone |
| Interstitial hydrostatic pressure ($P_i$) | Usually favors filtration (slightly negative interstitium) | Tissue compliance |
| Capillary oncotic pressure ($\pi_c$) | Favors reabsorption (into capillary) | Plasma protein (albumin) concentration |
| Interstitial oncotic pressure ($\pi_i$) | Favors filtration | Small amount of filtered protein |

Net filtration typically dominates at the arteriolar end of the capillary bed, with reabsorption favored toward the venular end in the classical model, though the lymphatic system returns the majority of net filtered fluid and protein to the circulation rather than the capillary bed fully reabsorbing it locally — a revision of the traditional strict Starling balance supported by more recent microvascular physiology.

### Autoregulation of Local Blood Flow

Tissues (notably brain, kidney, heart) maintain relatively constant blood flow across a range of perfusion pressures via:

- **Myogenic mechanism**: vascular smooth muscle stretches with increased pressure, triggering reflexive constriction (intrinsic to the vessel wall)
- **Metabolic mechanism**: accumulation of local vasodilator metabolites (adenosine, CO₂, H⁺, K⁺) during hypoperfusion promotes local vasodilation, matching flow to metabolic demand

### Venous Return

Venous return to the heart is promoted by:

- Skeletal muscle pump (contraction compresses veins, one-way valves prevent backflow)
- Respiratory pump (negative intrathoracic pressure during inspiration draws venous blood toward the thorax)
- Venous tone (sympathetically mediated venoconstriction reduces venous capacitance, shifting blood centrally)
- Pressure gradient maintained by right atrial pressure remaining lower than peripheral venous pressure

Behavioral responses of venous return to posture, exercise, or volume status can vary based on individual autonomic tone and hydration status, and quantitative predictions require accounting for the specific physiological context.

### SVG: Pressure and Cross-Sectional Area Across the Vascular Tree (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380">
<rect width="720" height="380" fill="#ffffff" />
<text x="360" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Pressure and Cross-Sectional Area vs. Vascular Level (svg_diagram)</text>
<line x1="60" y1="330" x2="680" y2="330" stroke="#333" stroke-width="1.5" />
<line x1="60" y1="50" x2="60" y2="330" stroke="#333" stroke-width="1.5" />
<text x="370" y="365" font-size="12" text-anchor="middle" fill="#333">Vascular Level</text>

<text x="90" y="350" font-size="10" text-anchor="middle" fill="#555">Aorta</text>

<text x="220" y="350" font-size="10" text-anchor="middle" fill="#555">Arteries</text>

<text x="350" y="350" font-size="10" text-anchor="middle" fill="#555">Arterioles</text>

<text x="480" y="350" font-size="10" text-anchor="middle" fill="#555">Capillaries</text>

<text x="610" y="350" font-size="10" text-anchor="middle" fill="#555">Veins/VC</text>



<path d="M 90,80 C 150,85 200,95 260,110 C 310,140 340,220 380,260 C 420,290 460,300 500,305 C 560,310 620,315 650,318" fill="none" stroke="`#c01c28`" stroke-width="2.5" />

<text x="120" y="70" font-size="11" fill="`#c01c28`" font-weight="bold">Mean Pressure</text>



<path d="M 90,320 C 150,318 200,310 260,290 C 310,250 340,120 380,90 C 420,110 460,220 500,290 C 560,310 620,315 650,315" fill="none" stroke="`#1a5fb4`" stroke-width="2.5" />

<text x="420" y="80" font-size="11" fill="`#1a5fb4`" font-weight="bold">Total Cross-Sectional Area</text>



<path d="M 90,300 C 150,302 200,305 260,308 C 310,312 340,320 380,323 C 420,318 460,300 500,270 C 560,220 620,180 650,160" fill="none" stroke="`#2ec27e`" stroke-width="2" stroke-dasharray="5,3" />

<text x="580" y="150" font-size="11" fill="`#2ec27e`" font-weight="bold">Velocity</text>

</svg>

### Related Topics

- Cardiac Electrophysiology and Pacemaker Activity
- Regulation of arteriolar tone: neural, humoral, and local factors
- Lymphatic system and interstitial fluid balance
- Cardiovascular reflexes: baroreceptor and chemoreceptor control
- Shock physiology: hemodynamic classification and compensatory mechanisms
- Capillary microcirculation and the glycocalyx layer