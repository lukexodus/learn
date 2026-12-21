## Process Parameters Including Power, Speed, Hatch and Layer Thickness


### Overview

In Laser Powder Bed Fusion of metals (PBF-LB/M, also called Selective Laser Melting or SLM), a focused laser selectively melts regions of a thin powder layer. The consolidated cross-section is then lowered, a fresh powder layer is spread, and the cycle repeats. Part density, surface quality, microstructure, residual stress, and build rate depend mainly on four coupled parameters:

- **Laser power** $P$
- **Scan speed** $v$
- **Hatch spacing** $h$
- **Layer thickness** $t$

These parameters control how much energy enters the material per unit volume, how big and stable the melt pool is, and how neighbouring tracks and layers fuse together. Developing a parameter set means finding a *process window* in which melt pools are stable and overlap enough to produce fully dense material, without entering regimes that create porosity or instability.

### Primary Parameter Definitions

| Parameter | Symbol | Typical unit | Typical range (order of magnitude) | Primary role |
| --- | --- | --- | --- | --- |
| Laser power | $P$ | W | 100–500 W (up to ~1000 W on high-productivity systems) | Energy delivery rate; melt pool size and depth |
| Scan speed | $v$ | mm/s | 300–2000 mm/s (higher on some systems) | Interaction time; cooling rate; build rate |
| Hatch spacing | $h$ | µm or mm | 50–150 µm | Track-to-track overlap; fusion between adjacent tracks |
| Layer thickness | $t$ | µm | 20–60 µm (up to 100 µm or more for productivity) | Layer-to-layer fusion; resolution; build rate |
| Spot diameter | $d$ | µm | 50–120 µm | Intensity distribution; melt pool width |

Ranges are broad literature-order values. They vary with machine, alloy, powder, and vendor, and they are not qualified parameter sets.

### Secondary and Scan-Strategy Parameters

The four primary parameters operate alongside others that also affect results:

- **Spot size and beam profile:** A Gaussian beam has a peak intensity roughly twice its mean. Shaped beams (ring, top-hat, adjustable) change the thermal gradient and spatter behaviour.
- **Scan strategy:** Common choices are unidirectional, bidirectional, stripe, or island (checkerboard) patterns. The vector rotation per layer is often a non-divisor of 360° (67° is frequently used) to reduce anisotropy.
- **Contour or border passes:** Separate parameters control the outline for surface finish and dimensional accuracy. Hatch-to-contour offset and contour power and speed are typically tuned independently.
- **Up-skin and down-skin parameters:** Surfaces facing up or down (overhangs) often use reduced energy to limit dross and over-melting, because heat conducts poorly into the powder below.
- **Preheating (build plate or bed temperature):** Preheating lowers thermal gradients and residual stress. It is more common for crack-susceptible alloys.
- **Shielding gas and flow:** The argon or nitrogen stream removes spatter and condensate. If it is poorly managed, particles can attenuate the beam or land in the powder bed.
- **Pulsed (point-exposure) systems:** Some machines expose discrete points instead of scanning continuously. The effective speed is approximately

$$v_{\text{eff}} \approx \frac{d_p}{t_e + t_j}$$

where $d_p$ is the point distance, $t_e$ the exposure time, and $t_j$ the jump (laser-off) time.

### Laser Power

**Role:** Power sets the rate of energy delivered to the powder bed. Only the absorbed fraction $A$ heats the material:

$$q = A\,P$$

**Absorptivity:** The effective absorptivity of a powder bed at 1070 nm (the common fibre-laser wavelength) is generally higher than that of the flat solid, because of multiple reflections between particles. Approximate relative behaviour:

- Steels and nickel alloys: moderate absorptivity
- Titanium alloys: moderate
- Aluminium alloys: lower, which is one reason higher power is commonly used
- Copper: very low at 1070 nm. Green (~515 nm) and blue lasers are used because absorptivity is much higher at shorter wavelengths.

Exact values depend on powder, surface state, and melt pool condition (absorptivity rises sharply once a vapour depression forms).

**Effects of increasing power at constant speed:**

- The melt pool widens and deepens.
- Overlap with the previous layer improves, which reduces lack-of-fusion defects.
- Past a threshold, a deep vapour depression (keyhole) forms. It can collapse and trap pores.
- Spatter, vapour plume, and powder denudation intensify. Denudation is the removal of powder near the track by vapour recoil and gas entrainment.
- Preferential evaporation of volatile elements (for example Mg, Zn, or Al in some alloys) can shift composition.

### Scan Speed

**Role:** Speed sets the laser-material interaction time, so it sets the energy deposited per unit track length ($P/v$) and the cooling rate.

**Effects of increasing speed at constant power:**

- The melt pool becomes narrower and shallower, and its tail elongates.
- Cooling rates rise. In LPBF they are commonly cited on the order of $10^5$–$10^7$ K/s, which produces fine cellular or dendritic structures.
- Build rate improves.
- At very high speeds with sufficient power, the elongated melt track can become unstable and break into droplets. This is called **balling**.

**Balling criterion:** A long liquid cylinder becomes unstable when its length $L$ exceeds roughly $\pi$ times its diameter $D$. This is the Plateau–Rayleigh instability. In single-track studies this explains discontinuous tracks at high speed.

### Hatch Spacing

**Role:** Hatch spacing is the centre-to-centre distance between adjacent parallel scan tracks within a layer. It controls how much neighbouring melt pools overlap.

**Overlap:** If the melt track width is $W$, the lateral overlap fraction is approximately

$$\text{overlap} \approx 1 - \frac{h}{W}$$

**Effects:**

- If $h$ is too large relative to $W$, unmelted or partly fused material remains between tracks, forming elongated lack-of-fusion voids.
- If $h$ is too small, material is remelted excessively, reducing build rate and increasing heat accumulation.
- Hatch spacing influences surface roughness and the texture and microstructure produced by overlapping solidification fronts.

A common rule of thumb sets $h$ at roughly 60–85% of the experimentally measured track width [Inference: rule of thumb, which varies with alloy, track profile, and layer thickness].

### Layer Thickness

**Role:** Layer thickness is the nominal vertical increment of the build platform. It governs how deep a melt pool must penetrate to fuse the new layer to the one below.

**Effects:**

- A thicker layer increases build rate in proportion to $t$ but requires deeper penetration (higher energy or lower speed). It also increases stair-step roughness on inclined surfaces and reduces fine-feature resolution.
- A thinner layer improves resolution and surface finish and reduces required penetration depth, but more layers lengthen build time and increase recoating cycles and defect-propagation opportunities.
- Powder size distribution constrains the choice. A rule of thumb is that $t$ should be near or modestly above the powder median size ($D_{50}$) and that $D_{90}$ should not greatly exceed $t$, otherwise coarse particles can be dragged by the recoater and cause streaks [Inference: rule of thumb, varies by powder flowability and recoater type].
- The actual deposited powder layer can differ from the nominal $t$. Powder packing density (often around 50–60% of solid density) and bed compaction mean the true layer thickness can drift, especially in early layers.

### Energy Density Metrics

Several composite metrics are used to compare parameter sets:

$$E_l = \frac{P}{v} \quad \text{(linear energy density, J/mm)}$$



$$E_a = \frac{P}{v\,h} \quad \text{(areal energy density, J/mm}^2\text{)}$$



$$E_v = \frac{P}{v\,h\,t} \quad \text{(volumetric energy density, J/mm}^3\text{)}$$

Build rate (volume of material consolidated per unit time, ignoring recoating and jump time) is

$$\dot{V} = v\,h\,t = \frac{P}{E_v}$$

**Example:**

For $P = 200$ W, $v = 800$ mm/s, $h = 0.11$ mm, $t = 0.03$ mm:

$$E_v = \frac{200}{800 \times 0.11 \times 0.03} = \frac{200}{2.64} \approx 75.8\ \text{J/mm}^3$$



$$\dot{V} = 800 \times 0.11 \times 0.03 = 2.64\ \text{mm}^3/\text{s} \approx 9.5\ \text{cm}^3/\text{h}$$

**Limitations of volumetric energy density:** $E_v$ is a convenient screening metric, but it is not a reliable single predictor of quality. Different combinations of $P$, $v$, $h$, and $t$ with the same $E_v$ can produce very different melt pool regimes and densities, because melt pool physics depends on $P$ and $v$ non-linearly and on absorptivity, beam size, and heat conduction, none of which appear in $E_v$. Use it for comparison within a narrow family of parameters, not as a universal design rule (see Scipioni Bertoli et al., 2017).

**Normalized enthalpy:** An alternative metric for melting-mode classification compares absorbed energy with the enthalpy required to melt the material:

$$\frac{\Delta H}{h_s} = \frac{A\,P}{\rho\,h_s \sqrt{\pi\,\alpha\,v\,\sigma^3}}$$

Here $\alpha$ is thermal diffusivity, $\sigma$ the beam radius, $\rho$ density, and $h_s$ the enthalpy at melting. This is the form used in the LPBF literature following King et al. (2014), who build on Hann et al. (2011) for welding. Definitions of $h_s$ and $\sigma$ differ among references, and published keyhole-transition thresholds differ between welding-derived values and values reported for LPBF [Unverified: confirm the definitions and threshold in the specific source before applying a numerical cut-off].

### Melt Pool Estimation and Overlap Criterion

**Analytical estimate (Rosenthal moving point source):** For a point source moving at speed $v$ on a semi-infinite body, the temperature field is

$$T - T_0 = \frac{A\,P}{2\pi k R}\exp\!\left(-\frac{v\,(R + \xi)}{2\alpha}\right)$$

with $\xi = x - vt$ the coordinate along the scan direction relative to the source, $R = \sqrt{\xi^2 + y^2 + z^2}$, $k$ the thermal conductivity, and $\alpha$ the thermal diffusivity. For high speeds, an approximate full width of the melt pool is

$$W \approx \sqrt{\frac{8\,A\,P}{\pi\,e\,\rho\,c_p\,v\,(T_m - T_0)}}$$

where $e$ is Euler's number, $c_p$ is specific heat, and $T_m$ is the melting temperature. This neglects latent heat, temperature-dependent properties, powder thermal properties, convection (Marangoni flow), and the keyhole regime. Treat it as a first estimate and calibrate against single-track experiments [Inference: quantitative accuracy varies with alloy and regime].

**Geometric overlap criterion:** Modelling each track cross-section as a half-ellipse of width $W$ and depth $D$ (measured from the powder surface), full fusion between neighbouring tracks and layers requires

$$\left(\frac{h}{W}\right)^2 + \left(\frac{t}{D}\right)^2 \le 1$$

This form follows Tang, Pistorius, and Beuth (2017) [Unverified: confirm their exact definition of $D$ and any additional margin factors before use]. It shows that hatch spacing and layer thickness must be considered together: increasing $t$ requires more depth $D$, and increasing $h$ requires more width $W$.

### Parameter Effects Diagram (Mermaid)

```mermaid
flowchart LR
    P["Laser power P"] --> E["Energy input per volume"]
    V["Scan speed v"] --> E
    H["Hatch spacing h"] --> E
    T["Layer thickness t"] --> E
    E --> MP["Melt pool width, depth, stability"]
    MP --> REG{"Melting regime"}
    REG -->|"too little"| LOF["Lack of fusion, balling"]
    REG -->|"balanced"| DENSE["Dense, stable tracks"]
    REG -->|"too much"| KEY["Keyhole pores, spatter, overheating"]
    MP --> MICRO["Cooling rate, microstructure, residual stress"]
```

### Process Window (Power–Speed Map)

A process window is the region of parameter space that gives acceptable density and quality. Plotting power against speed at fixed $h$, $t$, and material gives a map with these regimes, shown schematically below.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420" width="640" height="420" role="img" aria-label="(svg_diagram) Power-speed process map">
<title>(svg_diagram) Power–Speed Process Map (schematic)</title>
<rect width="640" height="420" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">(svg_diagram) Power–Speed Process Map (schematic)</text>
<polygon points="70,340 600,122.5 600,340" fill="#f6d5d5" />
<polygon points="70,340 335,50 600,50 600,122.5" fill="#d5ecd5" />
<polygon points="70,340 335,50 70,50" fill="#f7e3b8" />
<line x1="70" y1="340" x2="600" y2="122.5" stroke="#444444" stroke-width="1.5" />
<line x1="70" y1="340" x2="335" y2="50" stroke="#444444" stroke-width="1.5" />
<line x1="468" y1="50" x2="468" y2="177" stroke="#7a2e2e" stroke-width="1.2" stroke-dasharray="5,4" />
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
<g font-family="sans-serif" font-size="12" fill="#222222">
<text x="80" y="120">Keyhole /</text>
<text x="80" y="136">overheating</text>
<text x="480" y="125" text-anchor="middle">Stable melting</text>
<text x="480" y="141" text-anchor="middle">(process window)</text>
<text x="400" y="290" text-anchor="middle">Lack of fusion /</text>
<text x="400" y="306" text-anchor="middle">insufficient energy</text>
<text x="473" y="66" font-size="11" fill="#7a2e2e">balling / spatter</text>
<text x="473" y="79" font-size="11" fill="#7a2e2e">risk at high v</text>
</g>
<circle cx="282" cy="195" r="5" fill="#1f4e9c" />
<text x="292" y="192" font-family="sans-serif" font-size="11" fill="#1f4e9c">200 W, 800 mm/s</text>
<text x="335" y="402" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Boundaries drawn at 0.15 and 0.40 J/mm linear energy (P/v); illustrative only.</text>
</svg>

The boundary positions are material-, machine-, and parameter-set-specific. In practice, the lower and upper boundaries are not exactly straight lines through the origin, because absorptivity and melt pool mode change with intensity.

### Track and Layer Overlap Geometry

The cross-section below shows how hatch spacing and layer thickness interact with melt pool width and depth.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-label="(svg_diagram) Melt track overlap cross-section">
<title>(svg_diagram) Melt Track Overlap Cross-Section (schematic)</title>
<rect width="640" height="300" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">(svg_diagram) Melt Track Overlap Cross-Section (schematic)</text>
<rect x="40" y="145" width="560" height="110" fill="#cfd4da" />
<rect x="40" y="100" width="560" height="45" fill="#f3e9c6" />
<path d="M52.5,100 A97.5,120 0 0,0 247.5,100 Z" fill="#4a78c2" fill-opacity="0.45" stroke="#1f4e9c" stroke-width="1.5" />
<path d="M217.5,100 A97.5,120 0 0,0 412.5,100 Z" fill="#4a78c2" fill-opacity="0.45" stroke="#1f4e9c" stroke-width="1.5" />
<path d="M382.5,100 A97.5,120 0 0,0 577.5,100 Z" fill="#4a78c2" fill-opacity="0.45" stroke="#1f4e9c" stroke-width="1.5" />
<line x1="40" y1="100" x2="600" y2="100" stroke="#8a6d1f" stroke-width="1" stroke-dasharray="4,3" />
<g stroke="#111111" stroke-width="1.2" fill="none">
<line x1="150" y1="84" x2="315" y2="84" />
<line x1="150" y1="78" x2="150" y2="90" />
<line x1="315" y1="78" x2="315" y2="90" />
<line x1="382.5" y1="62" x2="577.5" y2="62" />
<line x1="382.5" y1="56" x2="382.5" y2="68" />
<line x1="577.5" y1="56" x2="577.5" y2="68" />
<line x1="28" y1="100" x2="28" y2="145" />
<line x1="22" y1="100" x2="34" y2="100" />
<line x1="22" y1="145" x2="34" y2="145" />
<line x1="315" y1="100" x2="315" y2="220" stroke-dasharray="4,3" />
</g>
<g font-family="sans-serif" font-size="12" fill="#111111">
<text x="232" y="76" text-anchor="middle">h (hatch spacing)</text>
<text x="480" y="52" text-anchor="middle">W (track width)</text>
<text x="12" y="127">t</text>
<text x="322" y="190">D</text>
<text x="46" y="94" font-size="11">powder surface</text>
<text x="320" y="247" text-anchor="middle">Previously consolidated layers</text>
<text x="320" y="285" text-anchor="middle" font-size="11" fill="#444444">Valley between adjacent tracks must be remelted: (h/W)² + (t/D)² ≤ 1</text>
</g>
</svg>

### Defect–Parameter Relationships

| Defect or symptom | Typical parameter cause | Typical corrective direction |
| --- | --- | --- |
| Lack of fusion (irregular voids, often containing unmelted powder) | Low energy, high $v$, large $h$, large $t$ | Raise $P$ or lower $v$; reduce $h$ or $t$ |
| Keyhole porosity (rounded pores at the bottom of deep melt pools; often at scan start, end, or turnaround) | High $P$, low $v$, excessive power density | Lower $P$ or raise $v$; use ramped or adjusted power near turnarounds |
| Balling or discontinuous tracks | High $v$ with elongated melt pool; oxidised or contaminated environment | Reduce $v$; increase $P$ moderately; improve gas purity |
| Spatter, denudation, soot | High power, strong vapour recoil, poor gas flow | Lower power density; optimise gas flow |
| High surface roughness | Large $t$, large $h$, balling, partially melted adhered particles | Reduce $t$ and $h$; tune contour parameters |
| Dross or distortion on down-skin surfaces | Heat accumulation over powder with low conductivity | Use reduced-energy down-skin parameters; add supports |
| Residual stress, cracking, warping | Steep thermal gradients, long scan vectors, crack-susceptible alloy | Shorten vectors, change scan strategy, preheat; behaviour is alloy dependent |
| Composition drift | Preferential evaporation of volatile elements at high energy | Lower energy density; verify chemistry after build |

### Typical Starting Ranges (Illustrative)

These are order-of-magnitude literature-style ranges for orientation only. They are machine-, powder-, and vendor-dependent and must be re-derived by experiment [Inference].

| Alloy | $P$ (W) | $v$ (mm/s) | $h$ (µm) | $t$ (µm) | Notes |
| --- | --- | --- | --- | --- | --- |
| 316L stainless steel | 150–350 | 600–1100 | 80–120 | 20–50 | Wide process window |
| Ti-6Al-4V | 150–300 | 800–1300 | 80–120 | 30–60 | Reactive; strict atmosphere control |
| Inconel 718 | 200–320 | 800–1100 | 80–110 | 30–50 | Prone to residual stress |
| AlSi10Mg | 300–400 | 1000–1600 | 100–130 | 30–50 | Low absorptivity, high conductivity; preheat sometimes used |

### Parameter Development Workflow

1. **Characterize powder and machine:** Record particle size distribution, flowability, chemistry, spot size, and gas conditions.
2. **Single-track experiments:** Scan tracks over a range of $P$ and $v$ on a powder layer or substrate. Measure width, depth, continuity, and regime (conduction vs keyhole) from cross-sections.
3. **Single-layer or wall tests:** Add hatch spacing and examine overlap and surface condition.
4. **Cube or coupon series (design of experiments):** Vary $P$, $v$, and $h$ at a chosen $t$. Measure relative density (Archimedes method, metallography, or X-ray computed tomography). Archimedes alone can miss near-surface or small-volume defects.
5. **Refine boundary and strategy parameters:** Tune contour, up-skin, down-skin, scan rotation, stripe width, and vector length.
6. **Validate with mechanical and microstructural tests:** Tensile, fatigue, hardness, and microstructural analysis in multiple build orientations.
7. **Check robustness:** Repeat across build plate positions, different jobs, and powder lots, since gas flow and local conditions can shift results.

### Example: Screening Parameters in Python

```python
import numpy as np
from itertools import product

def ved(P, v, h, t):
    """Volumetric energy density in J/mm^3 (P in W, v in mm/s, h and t in mm)."""
    return P / (v * h * t)

def build_rate_cm3_h(v, h, t):
    """Theoretical build rate in cm^3/h, ignoring recoating and jump time."""
    return v * h * t * 3600.0 / 1000.0

def melt_width_rosenthal(A, P, v, rho, cp, Tm, T0=293.0):
    """High-speed Rosenthal thick-plate width estimate in metres.
    v in m/s. Ignores latent heat, convection, powder properties, and keyholing.
    """
    q = A * P
    return np.sqrt(8.0 * q / (np.pi * np.e * rho * cp * v * (Tm - T0)))

# Illustrative 316L-like values
P, v, h, t = 200.0, 800.0, 0.11, 0.03
print(f"VED   = {ved(P, v, h, t):.1f} J/mm^3")
print(f"Build = {build_rate_cm3_h(v, h, t):.1f} cm^3/h")
W = melt_width_rosenthal(A=0.4, P=P, v=v / 1000.0, rho=7900.0, cp=500.0, Tm=1700.0)
print(f"Width ~ {W * 1000:.3f} mm,  h/W = {h / (W * 1000):.2f}")

# Candidate screening grid (filters on E_v only; use as a starting DoE, not a verdict)
for Pc, vc in product([150, 200, 250, 300], [600, 800, 1000, 1200]):
    Ev = ved(Pc, vc, h, t)
    if 40.0 <= Ev <= 100.0:
        print(f"P={Pc} W, v={vc} mm/s -> Ev={Ev:.1f} J/mm^3")
```

**Output:**



```
VED   = 75.8 J/mm^3
Build = 9.5 cm^3/h
Width ~ 0.130 mm,  h/W = 0.85
```

The grid loop then prints the candidate combinations whose $E_v$ lies in the chosen band. The values above use illustrative property inputs and a simple conduction model, so they are first estimates. A hatch-to-width ratio of 0.85 means roughly 15% lateral overlap, so the width and overlap should be verified by cross-sectioning.

**Key Points:**

- The four primary parameters ($P$, $v$, $h$, $t$) jointly determine melt pool geometry, overlap, density, surface quality, microstructure, and build rate. They cannot be tuned in isolation.
- Volumetric energy density $E_v = P/(v\,h\,t)$ is a useful screening metric but not a universal predictor. Identical $E_v$ can produce different regimes.
- Too little energy produces lack of fusion and balling. Too much produces keyhole porosity, spatter, evaporation, and heat accumulation.
- Hatch spacing relative to track width and layer thickness relative to melt depth are linked by the overlap criterion $(h/W)^2 + (t/D)^2 \le 1$.
- Layer thickness trades build rate against resolution, surface finish, and the penetration depth required. It must be consistent with the powder size distribution.
- Build rate is $\dot V = v\,h\,t$. Raising productivity requires a matched increase in energy delivery, such as higher power or multiple lasers.
- Absorptivity depends on material, wavelength, and melt pool condition, so power is not directly transferable between alloys or machines.
- Any published parameter set must be re-validated on the user's own machine, powder lot, and geometry.

**Conclusion:**

Process parameter development in PBF-LB/M is the search for a stable melt pool regime that fuses each track to its neighbours and each layer to the one below, without triggering defect-forming instabilities. Combining physics-based estimates (Rosenthal-type width, normalized enthalpy, geometric overlap) with single-track, single-layer, and cube-level experiments is a systematic route to a qualified parameter window.

**References (compiled from recall; confirm bibliographic details before citing) [Unverified]:**

- Rosenthal, D. (1946). The theory of moving sources of heat and its application to metal treatments. *Transactions of the ASME*.
- Hann, D. B., Iammi, J., & Folkes, J. (2011). A simple methodology for predicting laser-weld properties from material and laser parameters. *Journal of Physics D: Applied Physics*.
- King, W. E. et al. (2014). Observation of keyhole-mode laser melting in laser powder-bed fusion additive manufacturing. *Journal of Materials Processing Technology*.
- Yadroitsev, I. et al. (2010). Single track formation in selective laser melting of metal powders. *Journal of Materials Processing Technology*.
- Khairallah, S. A. et al. (2016). Laser powder-bed fusion additive manufacturing: Physics of complex melt flow and formation mechanisms of pores, spatter, and denudation zones. *Acta Materialia*.
- Tang, M., Pistorius, P. C., & Beuth, J. L. (2017). Prediction of lack-of-fusion porosity for powder bed fusion. *Additive Manufacturing*.
- Scipioni Bertoli, U. et al. (2017). On the limitations of Volumetric Energy Density as a design parameter for Selective Laser Melting. *Materials & Design*.
- Aboulkhair, N. T. et al. (2019). 3D printing of aluminium alloys: Additive manufacturing of aluminium alloys using selective laser melting. *Progress in Materials Science*.

**Related Topics:**

- Melt pool regimes: conduction mode, transition mode, and keyhole mode
- Single-track experiments and cross-section analysis
- Design of experiments for parameter optimization
- Scan strategies: stripe, island, rotation, and contour/skin parameters
- Powder characteristics and recoating (particle size distribution, flowability, spreadability)
- Spatter, denudation, and shielding gas flow
- Residual stress, distortion, and preheating
- In-situ monitoring: melt pool imaging, photodiodes, and thermal sensing
- Density measurement: Archimedes, metallography, and CT
- Heat treatment and hot isostatic pressing (HIP) for porosity closure