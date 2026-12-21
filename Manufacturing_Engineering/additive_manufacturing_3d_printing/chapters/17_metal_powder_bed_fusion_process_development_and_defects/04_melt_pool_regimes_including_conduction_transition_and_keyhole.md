## Melt Pool Regimes Including Conduction, Transition and Keyhole


### Overview

In Laser Powder Bed Fusion of metals (PBF-LB/M, also called Selective Laser Melting), the laser creates a small, moving pool of liquid metal that solidifies behind the beam. The **melt pool regime** is the physical mode in which that pool is formed. It is determined by how much of the laser's energy is absorbed and how concentrated it is at the surface. Three regimes are commonly distinguished:

- **Conduction mode:** Heat is carried into the material mainly by thermal conduction from the surface. The surface stays largely intact. The pool is shallow, wide, and approximately semi-circular or semi-elliptical in cross-section.
- **Transition mode:** Surface temperatures approach the boiling point locally. A shallow vapour depression forms and fluctuates. The pool is deeper than in conduction mode, and its shape is intermediate between a bowl and a bullet.
- **Keyhole mode:** The surface is locally vaporized strongly enough that recoil pressure drives a deep, narrow vapour cavity (the keyhole) into the liquid. Multiple reflections of the beam inside the cavity raise absorptivity sharply. The pool is deep and narrow, with a depth-to-width ratio well above the conduction value.

Regime selection matters because each regime has a different defect signature, different sensitivity to parameter drift, and different consequences for density, surface finish, microstructure, and productivity. A parameter set is usually chosen to sit in stable conduction or stable transition mode, with a margin from the keyhole instability threshold [Inference: the preferred margin is alloy- and application-dependent].

Two refreshers are used throughout:

- **Absorptivity $A$** is the fraction of incident laser power that heats the material. For a fibre laser at about 1070 nm, the effective absorptivity of a powder bed is higher than for a flat solid because of multiple reflections between particles.
- **Melt pool depth $D$ and width $W$** are the maximum penetration below the powder surface and the maximum track width in a transverse cross-section.

### Physical Basis

#### Energy deposition and the heat-conduction limit

For a moving Gaussian beam of power $P$ and absorptivity $A$, the absorbed power is $q = A\,P$. In conduction mode, the heat is delivered at the surface and diffuses inward. The thermal diffusion length during the interaction time $\tau = d/v$ (spot diameter $d$ over scan speed $v$) is about

$$\ell_{\text{th}} \approx \sqrt{\alpha\,\tau} = \sqrt{\frac{\alpha\,d}{v}}$$

where $\alpha$ is thermal diffusivity. With $\alpha \approx 4\times10^{-6}\ \text{m}^2/\text{s}$, $d \approx 100\ \mu\text{m}$, and $v \approx 1\ \text{m/s}$, the result is $\ell_{\text{th}} \approx 20\ \mu\text{m}$, which is of the same order as the layer thickness and smaller than typical pool widths [Inference: order-of-magnitude estimate with approximate property values]. This is why PBF-LB/M pools are shallow in conduction mode and why the temperature field is strongly localized.

#### Recoil pressure and the keyhole threshold

When the surface temperature approaches the boiling temperature $T_b$, evaporation produces a recoil pressure on the liquid surface. A commonly used form (Anisimov-type, Clausius–Clapeyron based) is

$$p_r \approx 0.54\,p_0\exp\!\left[\frac{\Delta H_v\,(T - T_b)}{R_g\,T\,T_b}\right]$$

where $p_0$ is ambient pressure, $\Delta H_v$ is the molar enthalpy of vaporization, $R_g$ is the gas constant, and $T$ is the surface temperature. The factor 0.54 is the commonly quoted ratio of recoil pressure to saturation pressure at the boiling point. The pressure rises exponentially with temperature. Once it exceeds the restoring pressures of surface tension and hydrostatic forces, the liquid surface is depressed into a cavity.

The restoring surface-tension pressure scale for a cavity of radius $r$ is approximately

$$p_\sigma \approx \frac{2\,\gamma}{r}$$

with $\gamma$ the surface tension. For $\gamma \approx 1.7\ \text{N/m}$ and $r \approx 50\ \mu\text{m}$, $p_\sigma \approx 6.8\times10^{4}$ Pa. Recoil pressures near the boiling point are of order $10^5$ Pa (about atmospheric), so the recoil pressure can exceed the capillary restoring pressure once the surface temperature exceeds the boiling point by a modest amount [Inference: order-of-magnitude comparison with approximate values].

#### Multiple reflections and absorptivity jump

A deep depression acts as an optical trap. The beam reflects repeatedly off the cavity walls, and each reflection deposits additional energy. The effective absorptivity can rise from values near the flat-surface level to a much higher value, which in turn deepens the cavity. This **positive feedback** is why the transition to keyhole mode is abrupt rather than gradual, and why small parameter changes near the threshold can cause large changes in depth. In-situ synchrotron X-ray imaging and absorptivity measurements (Khairallah et al., 2016; Cunningham et al., 2019; Trapp et al., 2017) report this behaviour [Unverified: confirm quantitative absorptivity values in the cited sources, since they vary with material, powder state, and measurement method].

#### Melt flow: Marangoni and recoil-driven convection

Surface-tension gradients ($\partial\gamma/\partial T$) drive Marangoni flow. In many alloys $\partial\gamma/\partial T<0$, so flow runs from the hot centre to the cooler edge and tends to widen and flatten the pool. Surface-active elements (notably sulphur and oxygen in steels) can reverse the sign and produce inward flow with a deeper, narrower pool. The Marangoni number characterises the competition between surface-tension-driven convection and diffusion:

$$\text{Ma} = \frac{\left|\partial\gamma/\partial T\right|\,\Delta T\,L}{\mu\,\alpha}$$

with characteristic temperature difference $\Delta T$, length $L$, and dynamic viscosity $\mu$. High Marangoni numbers imply strong convection that redistributes heat and can matter more than conduction for pool shape, particularly in transition mode [Inference: relative importance varies by alloy and parameters].

### Regime Descriptions

#### Conduction mode

**Characteristics:**

- Surface temperatures stay below, or only slightly above, the boiling point. Evaporation and recoil pressure are weak.
- The vapour depression is negligible, and the pool surface is nearly flat.
- Depth-to-width ratio is low. A ratio $D/W \lesssim 0.5$ is often cited as characteristic of conduction mode [Unverified: threshold varies by source and by how $D$ and $W$ are defined].
- Absorptivity stays at the powder-bed level and varies little with small parameter changes. The pool is therefore **stable and predictable**.
- Spatter and plume are relatively low.

**Advantages:** Good repeatability, smooth tracks, low risk of keyhole porosity, and low composition change from evaporation.

**Drawbacks:** Shallow penetration requires thin layers and adequate hatch overlap. Productivity (build rate $\dot V = v\,h\,t$) is limited because the power and speed cannot be increased far without leaving the regime.

**Typical defect risk:** Lack of fusion, if penetration is insufficient for the layer thickness, and balling at high speed, where an elongated pool becomes unstable (Plateau–Rayleigh instability, with instability when track length $L$ exceeds roughly $\pi$ times diameter $D$).

#### Transition mode

**Characteristics:**

- Surface temperature reaches or locally exceeds the boiling point. A shallow, fluctuating vapour depression forms and collapses intermittently.
- Pool depth and shape vary along the track. Absorptivity is higher and less steady than in conduction mode.
- Depth-to-width ratios commonly lie between conduction and keyhole values.
- The pool is more productive in terms of penetration per unit power.

**Characteristics of the boundaries:** Conduction-to-transition and transition-to-keyhole boundaries are gradual and **not sharp**. Different authors place them at different values of normalized enthalpy or depth-to-width ratio [Unverified].

**Typical defect risk:** Occasional pores from intermittent depression collapse, spatter, and variation along the track. Many production parameter sets lie in transition mode, because it gives useful penetration with acceptable stability [Inference].

#### Keyhole mode

**Characteristics:**

- A deep, narrow vapour cavity forms and is held open by recoil pressure.
- Multiple reflections raise absorptivity strongly. Depth can exceed the pool width several times over, and the depth-to-width ratio is large (values above about 0.8 to 1 are frequently cited as keyhole-like) [Unverified: threshold varies by source].
- The cavity oscillates. Its walls can pinch off, collapse, and trap vapour or gas as bubbles that freeze in as pores.
- Vapour plume and spatter are strong. Powder in the neighbourhood of the track can be pushed away (denudation).

**Advantages:** Deep penetration, which tolerates thicker layers and gives high energy coupling.

**Drawbacks:** Keyhole porosity, strong sensitivity to small parameter changes, spatter, evaporation of volatile elements (composition shift), and more irregular surfaces.

**Typical defect risk:** Spherical or round pores at the bottom of deep pools and at scan start, end, and turnaround locations, where speed and power are locally changing.

### Regime Comparison

| Feature | Conduction | Transition | Keyhole |
| --- | --- | --- | --- |
| Surface temperature | Below or near $T_b$ | Around $T_b$ locally | Well above $T_b$ in the cavity |
| Vapour depression | Negligible | Shallow, fluctuating | Deep, narrow, sustained |
| Recoil pressure | Weak | Moderate | Strong |
| Absorptivity | Near powder-bed level; steady | Increasing; variable | High; strongly enhanced by multiple reflections |
| Cross-section shape | Wide, shallow (bowl) | Intermediate | Narrow, deep (bullet or nail) |
| Depth-to-width ratio | Low (often below about 0.5) | Intermediate | High (often above about 0.8 to 1) |
| Process stability | High | Moderate | Low; sensitive to parameters |
| Main defect | Lack of fusion, balling | Occasional pores, spatter | Keyhole pores, spatter, evaporation |
| Productivity | Lower | Intermediate | Higher penetration per layer; higher risk |

All depth-to-width values are order-of-magnitude indicators that depend on material, powder state, and definitions.

### Regime Prediction Metrics

#### Normalized enthalpy

A widely used dimensionless metric compares absorbed energy with the enthalpy needed to melt the material:

$$\frac{\Delta H}{h_s} = \frac{A\,P}{\pi\,\rho\,h_s\sqrt{\alpha\,v\,\sigma^{3}}}$$

Here $\rho$ is density, $h_s$ the enthalpy at melting (per unit mass), $\alpha$ thermal diffusivity, $v$ scan speed, and $\sigma$ the beam radius (or Gaussian parameter). This form was developed for laser welding (Hann et al., 2011) and applied to PBF-LB/M by King et al. (2014). Prefactor conventions and the definitions of $h_s$ and $\sigma$ differ among sources, and published keyhole-transition thresholds differ between welding-derived values and PBF-derived values [Unverified: confirm the exact form and numerical thresholds in the specific source before use].

The metric contains power, speed, spot size, absorptivity, and material properties in a physically motivated combination ($P/\sqrt{v\,\sigma^3}$). Volumetric energy density does not, which is why normalized enthalpy tends to correlate better with melt pool depth and regime than $P/(v\,h\,t)$ does (see Scipioni Bertoli et al., 2017).

#### Dimensionless power and speed

Rescaling power and speed with beam radius $r_b$, conductivity $k$, melting and ambient temperatures $T_m$ and $T_0$, and diffusivity $\alpha$ gives process-map axes that collapse results from different materials:

$$q^{*} = \frac{A\,P}{r_b\,k\,(T_m - T_0)}, \qquad v^{*} = \frac{v\,r_b}{\alpha}$$

This scaling comes from earlier welding process maps (Ion, Shercliff, and Ashby, 1992) [Unverified: confirm definitions in the source].

#### Depth-to-width ratio

Experimental cross-sections give $D/W$ directly. It is the most direct measure of regime from metallography. Because the transitions are gradual, $D/W$ is better read as a continuum than as a three-way switch [Inference].

#### Analytical estimate of width

For a high-speed moving point source on a semi-infinite body (Rosenthal solution), an approximate full melt-pool width is

$$W \approx \sqrt{\frac{8\,A\,P}{\pi\,e\,\rho\,c_p\,v\,(T_m - T_0)}}$$

where $e$ is Euler's number and $c_p$ is specific heat. This neglects latent heat, temperature-dependent properties, powder thermal properties, Marangoni convection, and keyholing. It is a conduction-mode estimate only, and it under-predicts depth once a keyhole forms [Inference: quantitative accuracy varies with alloy and regime].

#### Keyhole threshold from a thermal criterion

A simple analytical keyhole criterion compares the peak surface temperature of a Gaussian moving source with the boiling temperature. The peak temperature rise scales approximately as

$$\Delta T_{\max} \propto \frac{A\,P}{k\,\sqrt{v\,\sigma\,\alpha^{-1}}\,\sigma}$$

so that, at fixed material and spot size, the threshold lies on a curve of the form $P \propto \sqrt{v}$ in a power–speed plane, matching the $P/\sqrt{v}$ scaling in the normalized enthalpy [Inference: derived from scaling arguments, and the proportionality constants depend on beam profile and boundary conditions].

### Power–Speed Process Map

At fixed spot size, layer thickness, and hatch spacing, plotting power against speed gives a regime map. Boundaries curve rather than run as straight lines through the origin, because absorptivity increases with intensity and because conduction and convection have different speed dependencies.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 430" width="640" height="430" role="img" aria-label="(svg_diagram) Melt pool regime map in power-speed space">
<title>(svg_diagram) Melt Pool Regime Map in Power–Speed Space (schematic)</title>
<rect width="640" height="430" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">(svg_diagram) Melt Pool Regime Map in Power–Speed Space (schematic)</text>
<polygon points="70,340 600,340 600,170 540,200 400,250 250,290 130,320" fill="#d5ecd5" />
<polygon points="70,340 130,320 250,290 400,250 540,200 600,170 600,110 540,140 400,185 250,235 130,285 70,310" fill="#f7e3b8" />
<polygon points="70,310 130,285 250,235 400,185 540,140 600,110 600,50 70,50" fill="#f6d5d5" />
<polyline points="130,320 250,290 400,250 540,200 600,170" fill="none" stroke="#444444" stroke-width="1.5" />
<polyline points="130,285 250,235 400,185 540,140 600,110" fill="none" stroke="#444444" stroke-width="1.5" />
<line x1="70" y1="340" x2="600" y2="340" stroke="#222222" stroke-width="1.5" />
<line x1="70" y1="50" x2="70" y2="340" stroke="#222222" stroke-width="1.5" />
<g font-family="sans-serif" font-size="11" fill="#222222" text-anchor="middle">
<line x1="70" y1="340" x2="70" y2="345" stroke="#222222" /><text x="70" y="358">0</text>
<line x1="202.5" y1="340" x2="202.5" y2="345" stroke="#222222" /><text x="202.5" y="358">500</text>
<line x1="335" y1="340" x2="335" y2="345" stroke="#222222" /><text x="335" y="358">1000</text>
<line x1="467.5" y1="340" x2="467.5" y2="345" stroke="#222222" /><text x="467.5" y="358">1500</text>
<line x1="600" y1="340" x2="600" y2="345" stroke="#222222" /><text x="600" y="358">2000</text>
</g>
<g font-family="sans-serif" font-size="11" fill="#222222" text-anchor="end">
<text x="64" y="344">0</text>
<text x="64" y="271.5">100</text>
<text x="64" y="199">200</text>
<text x="64" y="126.5">300</text>
<text x="64" y="54">400</text>
</g>
<text x="335" y="380" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Scan speed v (mm/s)</text>
<text x="22" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111" transform="rotate(-90 22 195)">Laser power P (W)</text>
<g font-family="sans-serif" font-size="12" fill="#222222" text-anchor="middle">
<text x="150" y="95">Keyhole</text>
<text x="360" y="150">Transition</text>
<text x="470" y="290">Conduction</text>
<text x="470" y="306" font-size="11">(including lack of fusion</text>
<text x="470" y="320" font-size="11">at very low P/v)</text>
</g>
<text x="335" y="408" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Boundaries are gradual, curved, and material-, spot-size-, and machine-specific; illustrative only.</text>
</svg>

### Cross-Section Shapes by Regime

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-label="(svg_diagram) Melt pool cross-sections by regime">
<title>(svg_diagram) Melt Pool Cross-Sections by Regime (schematic)</title>
<rect width="720" height="300" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">(svg_diagram) Melt Pool Cross-Sections by Regime (schematic)</text>
<g>
<rect x="20" y="70" width="210" height="200" fill="#cfd4da" />
<line x1="20" y1="70" x2="230" y2="70" stroke="#8a6d1f" stroke-width="1" stroke-dasharray="4,3" />
<path d="M45,70 A60,36 0 0,0 205,70 Z" fill="#4a78c2" fill-opacity="0.5" stroke="#1f4e9c" stroke-width="1.5" />
<text x="125" y="52" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Conduction</text>
<text x="125" y="288" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">D/W low; shallow bowl</text>
</g>
<g>
<rect x="250" y="70" width="210" height="200" fill="#cfd4da" />
<line x1="250" y1="70" x2="460" y2="70" stroke="#8a6d1f" stroke-width="1" stroke-dasharray="4,3" />
<path d="M285,70 C285,150 320,160 355,160 C390,160 425,150 425,70 Z" fill="#4a78c2" fill-opacity="0.5" stroke="#1f4e9c" stroke-width="1.5" />
<path d="M340,70 Q355,92 370,70" fill="none" stroke="#a63a3a" stroke-width="1.5" />
<text x="355" y="52" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Transition</text>
<text x="355" y="288" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">intermediate; shallow depression</text>
</g>
<g>
<rect x="480" y="70" width="210" height="200" fill="#cfd4da" />
<line x1="480" y1="70" x2="690" y2="70" stroke="#8a6d1f" stroke-width="1" stroke-dasharray="4,3" />
<path d="M525,70 C525,130 545,215 585,235 C625,215 645,130 645,70 Z" fill="#4a78c2" fill-opacity="0.5" stroke="#1f4e9c" stroke-width="1.5" />
<path d="M570,70 L580,170 L590,170 L600,70 Z" fill="#ffffff" stroke="#a63a3a" stroke-width="1.2" />
<circle cx="585" cy="205" r="5" fill="#ffffff" stroke="#a63a3a" stroke-width="1.2" />
<text x="585" y="52" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Keyhole</text>
<text x="585" y="288" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">D/W high; cavity and trapped pore</text>
</g>
</svg>

### Keyhole Instability and Pore Formation

Keyhole mode is unstable on short time scales. The cavity continuously changes depth, and at times its walls collapse faster than the vapour can escape. Several mechanisms have been identified in high-speed X-ray imaging studies (Cunningham et al., 2019; Zhao et al., 2020; Martin et al., 2019) [Unverified: confirm which mechanisms each study reports]:

- **Cavity collapse (bottom-pinch-off):** Fluid flow closes the cavity near its bottom, trapping a vapour bubble that is then swept toward the pool boundary and may be captured by the solidification front.
- **Bubble entrainment from the cavity wall:** Instabilities of the wall detach bubbles, which can be carried by melt flow.
- **Rear-wall instabilities:** The solidifying back wall can bulge and close the cavity.
- **Scan start and end effects:** At the start of a track, the laser dwells while the cavity forms. At the end, the cavity collapses when the laser turns off. Both locations have higher pore probability [Inference: consistent with reports of vector-end pores, but magnitude depends on machine and strategy].
- **Turnarounds:** Beam deceleration raises local linear energy density $E_l(x) = P/v(x)$ and can push a locally conduction or transition track into keyhole mode.

Pores that arise from keyhole instability are typically **round**, in contrast with the irregular, often elongated, voids typical of lack of fusion. Gas porosity can also come from dissolved or entrapped gas in the powder (for example from atomization), independent of regime [Inference].

### Regime Behaviour Across Alloys

Absorptivity, thermal properties, and surface tension differ among alloys, which shifts the regime boundaries on a power–speed map:

| Alloy family | Relevant property differences | Qualitative regime consequence |
| --- | --- | --- |
| Steels (for example 316L) | Moderate absorptivity, moderate conductivity | Wide conduction and transition window |
| Titanium alloys (for example Ti-6Al-4V) | Lower conductivity, moderate absorptivity, high reactivity | Conduction and transition accessible; strict atmosphere control matters |
| Nickel superalloys (for example Inconel 718) | Low conductivity, moderate absorptivity | Heat accumulates readily; keyhole and cracking sensitivity are linked [Inference] |
| Aluminium alloys (for example AlSi10Mg) | High conductivity, lower absorptivity at 1070 nm, volatile elements | Higher power needed to melt; keyhole onset and spatter at high power; mass loss of volatile elements |
| Copper and copper alloys | Very low absorptivity at 1070 nm, very high conductivity | Hard to melt in conduction mode with infrared lasers; sudden jump into keyhole is common; green (about 515 nm) or blue lasers raise absorptivity substantially |

All entries are qualitative generalizations. Quantitative boundaries must be determined experimentally or with validated models.

### Regime Identification Methods

1. **Single-track cross-sections:** Scan single tracks over a range of $P$ and $v$ on a powder layer or substrate, then section, polish, and etch to measure $D$, $W$, and shape. Regimes show up as bowl, intermediate, or nail-like profiles.
2. **Top-view track quality:** Continuous, smooth tracks indicate stable conduction or transition. Balling (discontinuous beads) indicates excess speed for a given power, and irregular, rough tracks with spatter indicate unstable transition or keyhole behaviour.
3. **In-situ X-ray imaging:** Synchrotron high-speed radiography observes the cavity directly (Cunningham et al., 2019; Zhao et al., 2020). It is a research technique and not a production tool.
4. **Direct absorptivity measurement:** Integrating-sphere and calorimetric methods (Trapp et al., 2017) quantify the absorptivity change across regimes.
5. **Acoustic and optical emissions:** Photodiodes, spectrometers, and acoustic sensors detect changes in plume intensity and spectral lines associated with keyhole formation, and are studied as in-situ monitors [Unverified: reliability of regime classification depends on the sensor, alloy, and calibration].
6. **Coaxial melt pool imaging:** Pool size and brightness statistics serve as indirect regime indicators in monitoring systems.
7. **Multi-physics simulation:** Thermal-fluid models (for example Khairallah et al., 2016) reproduce depression, spatter, and pore formation, at high computational cost.

### Regime Selection and Process Window Development

**Regime and hatch/layer geometry:** Hatch spacing and layer thickness are chosen from the measured track width and depth. Using the half-ellipse overlap criterion for full fusion,

$$\left(\frac{h}{W}\right)^{2} + \left(\frac{t}{D}\right)^{2} \le 1$$

(following Tang, Pistorius, and Beuth, 2017) [Unverified: confirm the exact definition of $D$ and any added margin factor], conduction-mode pools have small $D$, so the layer thickness must be small relative to $W$, whereas keyhole pools have large $D$ but narrow $W$, so hatch spacing must be reduced. Both limits therefore constrain productivity in different ways.

**Practical selection strategy:**

1. Run single-track experiments across a grid of $P$ and $v$ at the chosen spot size and layer thickness.
2. Classify each track by cross-section and surface appearance.
3. Identify a candidate region with continuous tracks, adequate depth ($D$ comfortably above the layer thickness, usually 1.5 to 2 times is cited as a rule of thumb [Unverified]), and distance from the keyhole onset.
4. Choose hatch spacing from the measured width using the overlap criterion.
5. Build density cubes in the candidate region and measure density by metallography or X-ray computed tomography, not by Archimedes alone, which can miss small near-surface or localized porosity.
6. Check regime at scan starts, ends, and turnarounds, using power ramping or skywriting where needed.
7. Test robustness across the build plate, powder lots, and machine drift.

### Worked Example: Classifying Candidate Parameters

Assume a 316L-like material with the following illustrative properties: $A = 0.4$, $\rho = 7900\ \text{kg/m}^3$, $c_p = 500\ \text{J/(kg·K)}$, $T_m = 1700$ K, $T_0 = 293$ K, $\alpha = 4\times10^{-6}\ \text{m}^2/\text{s}$, beam radius $\sigma = 40\ \mu\text{m}$. Use $h_s = c_p\,(T_m - T_0) + L_f$ with $L_f = 2.7\times10^{5}\ \text{J/kg}$, giving about $h_s \approx 9.7\times10^{5}\ \text{J/kg}$.

For $P = 200$ W and $v = 0.8$ m/s:

$$\frac{\Delta H}{h_s} = \frac{0.4 \times 200}{\pi \times 7900 \times 9.7\times10^{5} \times \sqrt{4\times10^{-6} \times 0.8 \times (40\times10^{-6})^{3}}}$$

The product under the square root is $4\times10^{-6}\times0.8\times6.4\times10^{-14}=2.05\times10^{-19}$, whose square root is $4.53\times10^{-10}$. The denominator is $\pi\times7900\times9.7\times10^{5}\times4.53\times10^{-10}\approx 10.9$, so

$$\frac{\Delta H}{h_s}\approx\frac{80}{10.9}\approx 7.3$$

This lies in the range often associated with transition behaviour for steels, but the exact boundary values depend on the source and definitions [Unverified]. Doubling power to 400 W at the same speed doubles the metric (about 14.7), and doubling speed to 1.6 m/s at 200 W lowers it by $\sqrt{2}$ (about 5.2).

**Example:**

```python
import math

# Illustrative 316L-like properties (SI units)
A, rho, cp = 0.4, 7900.0, 500.0
Tm, T0, Lf = 1700.0, 293.0, 2.7e5
alpha, sigma = 4.0e-6, 40.0e-6
hs = cp * (Tm - T0) + Lf  # J/kg, enthalpy at melting (simplified)

def normalized_enthalpy(P, v):
    """Delta H / h_s = A P / (pi rho hs sqrt(alpha v sigma^3))."""
    return A * P / (math.pi * rho * hs * math.sqrt(alpha * v * sigma ** 3))

def rosenthal_width(P, v):
    """High-speed Rosenthal conduction-mode full width, metres."""
    return math.sqrt(8.0 * A * P / (math.pi * math.e * rho * cp * v * (Tm - T0)))

def classify(nh, lo=5.0, hi=12.0):
    """Placeholder thresholds only; replace with values from your own data or source."""
    if nh < lo:
        return "conduction-like"
    if nh < hi:
        return "transition-like"
    return "keyhole-like"

print("P(W)  v(mm/s)  dH/hs   W_cond(um)  class")
for P, v in [(150, 1200), (200, 800), (200, 1600), (300, 800), (400, 800)]:
    nh = normalized_enthalpy(P, v / 1000.0)
    W = rosenthal_width(P, v / 1000.0) * 1e6
    print(f"{P:4d}  {v:7d}  {nh:6.2f}  {W:9.1f}   {classify(nh)}")
```

**Output:**



```
P(W)  v(mm/s)  dH/hs   W_cond(um)  class
 150  1200    3.06     93.5   conduction-like
 200  800     7.34     130.0   transition-like
 200  1600    5.19     91.9   transition-like
 300  800     11.0     159.2   transition-like
 400  800     14.7     183.8   keyhole-like
```

The thresholds in `classify` are placeholders for demonstration and are not literature values. The Rosenthal width is a conduction-mode estimate and does not describe keyhole geometry. Any regime assignment must be confirmed by cross-sections or in-situ data.

### Regime Transition Logic Diagram (Mermaid)

```mermaid
flowchart TD
    IN["Absorbed power A x P at speed v and spot size"] --> T{"Peak surface temperature vs boiling point"}
    T -->|"below T_b"| CM["Conduction mode: bowl-shaped pool"]
    T -->|"approaches or slightly exceeds T_b"| TM["Transition mode: shallow, fluctuating depression"]
    T -->|"well above T_b"| RP["Strong recoil pressure"]
    RP --> KD["Deep vapour cavity forms"]
    KD --> MR["Multiple reflections raise absorptivity"]
    MR --> KD
    MR --> KM["Keyhole mode: deep, narrow pool"]
    KM --> INS{"Cavity stable?"}
    INS -->|"no"| POR["Collapse: trapped bubble becomes keyhole pore"]
    INS -->|"yes"| STB["Stable deep penetration"]
    CM --> LOF{"Penetration enough for layer thickness?"}
    LOF -->|"no"| LF["Lack of fusion"]
    LOF -->|"yes"| OKC["Dense track"]
```

### Defect–Regime Relationships

| Defect or symptom | Associated regime or condition | Typical corrective direction |
| --- | --- | --- |
| Lack of fusion (irregular voids, unmelted powder) | Conduction mode with insufficient depth or overlap | Raise $P$, lower $v$, reduce $h$ or $t$ |
| Balling or discontinuous tracks | High $v$, elongated conduction or transition pool | Lower $v$, moderate $P$ increase, improve gas purity |
| Keyhole porosity (round pores at pool bottom) | Keyhole mode, unstable cavity | Lower $P$ or raise $v$, reduce power density, manage turnarounds |
| Pores at scan start, end, turnaround | Local $P/v(x)$ rise, cavity formation or collapse | Skywriting, power ramping, contour remelt, adjusted vector length |
| Spatter and denudation | Transition and keyhole modes | Lower power density, optimise gas flow |
| Composition change | Strong evaporation in keyhole mode | Lower energy, verify chemistry after build |
| Rough tracks and surface | Unstable transition and keyhole pools, balling | Reduce power density, tune contour parameters |
| Process drift sensitivity | Operation close to the keyhole threshold | Move away from threshold; monitor in situ |

### Practical Guidance

1. **Treat regimes as a continuum.** Boundaries are gradual, and measured depth-to-width ratio is more informative than a three-way label.
2. **Use physics-based metrics over $E_v$ for regime.** Normalized enthalpy or dimensionless power and speed account for spot size, absorptivity, and material properties.
3. **Calibrate absorptivity.** The effective $A$ is not a constant: it depends on powder, wavelength, surface state, and regime.
4. **Mind position dependence.** Spot size, focus, and gas flow vary across the plate, which can shift regime locally.
5. **Verify with direct observation.** Cross-sections, X-ray computed tomography, and in-situ monitoring are the reference methods. Models and thresholds give first estimates.
6. **Report spot size and wavelength with any parameter set.** A parameter set without them cannot be mapped onto a regime.

**Key Points:**

- Melt pool regimes (conduction, transition, keyhole) are set by absorbed power density and interaction time, which determine surface temperature, recoil pressure, and the depth of the vapour depression.
- In conduction mode the pool is shallow and stable. In keyhole mode a deep cavity held open by recoil pressure raises absorptivity through multiple reflections, giving a positive feedback that makes the transition abrupt and the pool unstable.
- Transition mode is intermediate and common in production. Boundaries between regimes are gradual and depend on material, spot size, and definitions.
- Normalized enthalpy $\Delta H/h_s \propto A\,P/\sqrt{v\,\sigma^{3}}$ and dimensionless power–speed maps are better regime predictors than volumetric energy density.
- Keyhole porosity is typically round and arises from cavity collapse, often at scan starts, ends, and turnarounds. Lack of fusion is irregular and typical of conduction mode with insufficient depth or overlap.
- Alloy properties (absorptivity, conductivity, volatility, surface tension) shift regime boundaries. Copper at infrared wavelengths and aluminium alloys are particularly sensitive.
- Single-track cross-sections, in-situ X-ray imaging, absorptivity measurement, acoustic and optical monitoring, and multi-physics simulation are the main identification tools.
- Hatch spacing and layer thickness must be matched to the measured width and depth through an overlap criterion, so regime choice constrains productivity and quality together.

**Conclusion:**

The melt pool regime links laser parameters to defect formation. Conduction mode is stable but shallow, keyhole mode is deep but prone to pore-forming instability, and transition mode lies between them. Because boundaries are gradual and depend on absorptivity, spot size, and alloy, robust parameter development locates the regimes experimentally with single-track cross-sections, supports the classification with physics-based metrics, and then selects a stable operating point with margin from the keyhole threshold. Final validation uses density, defect, and property measurements on parts built across the plate and across powder lots.

**References (compiled from recall; confirm bibliographic details before citing) [Unverified]:**

- Rosenthal, D. (1946). The theory of moving sources of heat and its application to metal treatments. *Transactions of the ASME*.
- Ion, J. C., Shercliff, H. R., & Ashby, M. F. (1992). Diagrams for laser materials processing. *Acta Metallurgica et Materialia*.
- Hann, D. B., Iammi, J., & Folkes, J. (2011). A simple methodology for predicting laser-weld properties from material and laser parameters. *Journal of Physics D: Applied Physics*.
- King, W. E., Barth, H. D., Castillo, V. M., et al. (2014). Observation of keyhole-mode laser melting in laser powder-bed fusion additive manufacturing. *Journal of Materials Processing Technology*.
- Khairallah, S. A., Anderson, A. T., Rubenchik, A., & King, W. E. (2016). Laser powder-bed fusion additive manufacturing: Physics of complex melt flow and formation mechanisms of pores, spatter, and denudation zones. *Acta Materialia*.
- Trapp, J., Rubenchik, A. M., Guss, G., & Matthews, M. J. (2017). In situ absorptivity measurements of metallic powders during laser powder-bed fusion additive manufacturing. *Applied Materials Today*.
- Tang, M., Pistorius, P. C., & Beuth, J. L. (2017). Prediction of lack-of-fusion porosity for powder bed fusion. *Additive Manufacturing*.
- Scipioni Bertoli, U., Wolfer, A. J., Matthews, M. J., Delplanque, J.-P. R., & Schoenung, J. M. (2017). On the limitations of Volumetric Energy Density as a design parameter for Selective Laser Melting. *Materials & Design*.
- Cunningham, R., Zhao, C., Parab, N., et al. (2019). Keyhole threshold and morphology in laser melting revealed by ultrahigh-speed x-ray imaging. *Science*.
- Martin, A. A., Calta, N. P., Khairallah, S. A., et al. (2019). Dynamics of pore formation during laser powder bed fusion additive manufacturing. *Nature Communications*.
- Zhao, C., Parab, N. D., Li, X., et al. (2020). Critical instability at moving keyhole tip generates porosity in laser melting. *Science*.

**Related Topics:**

- Normalized enthalpy and dimensionless process maps in detail
- Single-track experiments and cross-section analysis
- Keyhole porosity formation mechanisms and mitigation
- Lack-of-fusion porosity models and overlap criteria
- Balling, spatter, and denudation
- Recoil pressure, evaporation, and plume dynamics
- Marangoni convection and surface-active elements
- Absorptivity measurement and wavelength effects (infrared, green, blue lasers)
- In-situ monitoring: photodiodes, acoustic sensing, coaxial imaging, and X-ray imaging
- Multi-physics melt pool simulation
- Process window development and design of experiments