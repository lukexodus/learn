## Volumetric Energy Density and Its Limits

### Overview

**Volumetric energy density** ($E_v$) is the most widely quoted composite parameter in Laser Powder Bed Fusion of metals (PBF-LB/M, also called Selective Laser Melting). It collapses four primary inputs into one number:

- **Laser power** $P$ (W)
- **Scan speed** $v$ (mm/s)
- **Hatch spacing** $h$, the centre-to-centre distance between adjacent scan tracks (mm)
- **Layer thickness** $t$, the nominal vertical increment of the build platform (mm)

It estimates how much laser energy is delivered to each unit volume of the powder layer. It is attractive because it is easy to compute, has units that look physical, and often correlates with part density within a narrow family of parameter sets. It is also frequently misused as if it were a universal design variable, which it is not. This reference covers the definition, the physical rationale, the quantitative reasons it fails, and better complementary metrics.

### Definition and Derivation

Each scan track deposits energy per unit track length, called the **linear energy density**:

$$E_l = \frac{P}{v}\quad[\text{J/mm}]$$

Dividing by the cross-sectional area $h\,t$ swept per unit length gives the **areal** and **volumetric** forms:

$$E_a = \frac{P}{v\,h}\quad[\text{J/mm}^2]$$



$$E_v = \frac{P}{v\,h\,t}\quad[\text{J/mm}^3]$$

The theoretical volumetric build rate (ignoring recoating, jump, and dwell time) is

$$\dot V = v\,h\,t = \frac{P}{E_v}$$

At fixed power, a higher $E_v$ therefore means a lower build rate. At fixed $E_v$, build rate scales linearly with power, which is why high-productivity systems use higher power and multiple lasers.

**Unit conversions:**

- $1\ \text{J/mm}^3 = 10^3\ \text{J/cm}^3 = 10^9\ \text{J/m}^3$
- Energy per unit mass is $E_m = E_v/\rho$. For a 316L-type steel with $\rho \approx 7.9\times10^{-3}$ g/mm³, an $E_v$ of 75.8 J/mm³ corresponds to roughly 9.6 MJ/kg.

**Order-of-magnitude comparison with the energy needed to melt:** Heating a steel from room temperature to melting and supplying latent heat takes roughly 1 MJ/kg (using approximately $c_p\approx500$ J/kg·K, a temperature rise near 1400 K, and a latent heat near 270 kJ/kg; approximate handbook-style values) [Inference: order-of-magnitude only]. The delivered $E_v$ is therefore several times higher than the theoretical melting energy, even after allowing for absorptivity below unity. The difference is spent on reflection, conduction into the solid below, remelting of previous layers, evaporation, and heating of material that is never melted. This shows that $E_v$ is a *delivered input*, not a *deposited-in-melt* quantity.

**Lineage:** The idea is derived from welding **heat input** ($P/v$ per unit length) and from earlier laser sintering practice, extended by dividing by the hatch and layer geometry [Unverified: confirm the first publications that introduced $E_v$ for PBF-LB/M before citing an origin].

### Physical Rationale

$E_v$ captures a real trade-off: energy delivered must be enough to melt the powder and remelt part of the layer below, but not so much that it vaporizes material or destabilizes the melt pool.

- **Low $E_v$:** Insufficient melting leads to lack-of-fusion voids (irregular pores, often containing unmelted powder) and poor interlayer bonding.
- **Intermediate $E_v$:** Stable overlapping tracks, with relative density commonly above 99%.
- **High $E_v$:** Deep vapour depressions (keyholes), pore entrapment, spatter, preferential evaporation of volatile elements, excessive heat accumulation, and coarser microstructure.

Experimental density-versus-$E_v$ curves therefore often show a rise, a plateau, and sometimes a decline at very high values. The curve's *position* depends strongly on which combination of $P$, $v$, $h$, and $t$ produced each $E_v$, which is the central limitation.

### Typical Ranges (Illustrative)

These ranges are literature-order values for orientation only. They depend on machine, spot size, powder, layer thickness, and scan strategy [Inference].

| Alloy | Commonly reported $E_v$ window (J/mm³) | Comment |
| --- | --- | --- |
| 316L stainless steel | ~50–100 | Wide process window |
| Ti-6Al-4V | ~40–90 | Strict atmosphere control needed |
| Inconel 718 | ~50–100 | Sensitive to residual stress and cracking |
| AlSi10Mg | ~40–80 | Low absorptivity, high conductivity; mass-loss and spatter at high power |

### Where $E_v$ Fails

#### 1. Equal, log-linear weighting of dissimilar variables

Taking the logarithm of $E_v$:

$$\ln E_v = \ln P - \ln v - \ln h - \ln t$$

Every variable enters with the same weight. Melt pool physics does not. For a moving point source in the conduction regime, the melt pool width scales approximately as

$$W \propto \sqrt{\frac{A\,P}{v}}$$

and the dimensionless melting-mode metric (normalized enthalpy, defined below) scales with $P/\sqrt{v}$, not $P/v$. Doubling both $P$ and $v$ keeps $E_l$ and $E_v$ constant but changes the absorbed-enthalpy ratio by a factor of about $2/\sqrt{2}=\sqrt{2}$. The peak temperature, the depth, and the vapour-recoil pressure all respond to power and speed differently from $P/v$.

#### 2. Hatch and layer thickness act geometrically, not as simple divisors

Hatch spacing and layer thickness do not matter through their product $h\,t$. They matter through **overlap** between melt tracks and layers. Modelling each track cross-section as a half-ellipse of width $W$ and depth $D$ (measured from the powder surface), full fusion requires

$$\left(\frac{h}{W}\right)^2 + \left(\frac{t}{D}\right)^2 \le 1$$

This form follows Tang, Pistorius, and Beuth (2017) [Unverified: confirm their exact definition of $D$ and any added margin factor]. It is a threshold condition on *two separate ratios*, so two parameter sets with identical $h\,t$ can lie on opposite sides of the boundary.

#### 3. Absorptivity is ignored

Only the absorbed power $A\,P$ heats the material. Effective absorptivity depends on:

- Material and wavelength (copper at 1070 nm absorbs far less than at ~515 nm)
- Powder morphology and surface oxide
- The melt pool state, since absorptivity rises sharply when a vapour depression forms and multiple reflections trap the beam

Two machines with different wavelengths or beam delivery systems can show different $A$ at the same nominal $E_v$.

#### 4. Spot size and beam profile are ignored

A smaller spot at the same $P$ raises intensity. Nominally identical $E_v$ values on machines with different spot diameters (or on the same machine at different focus offsets, or at different positions in the scan field) produce different melt pool regimes. A Gaussian profile and a flat-top profile with the same $P$ also differ in peak intensity.

#### 5. Melting regime is invisible to $E_v$

Conduction mode, transition mode, and keyhole mode have very different pore-formation mechanisms. $E_v$ does not indicate which regime the process is in. Keyhole pores can occur at a moderate $E_v$ if the power density is high, while lack of fusion can occur at the same $E_v$ if speed is high and power is low.

#### 6. Scan strategy, heat accumulation, and geometry are ignored

At the same $E_v$, results change with:

- Vector length, stripe or island size, and per-layer rotation
- Interlayer time and part cross-section (local heat accumulation)
- Preheating of the plate or bed
- Up-skin, down-skin, and contour parameters
- Turnaround points where the beam accelerates or decelerates

#### 7. Powder properties and effective layer thickness

The nominal $t$ is the platform increment, not the actual deposited layer. Powder packing density (often around 50–60% of solid density), recoater behaviour, and the particle size distribution mean the real layer can differ from the nominal one, particularly in early layers or after part shrinkage. The powder-bed thermal conductivity is also far below that of solid metal. None of this is represented in $E_v$.

#### 8. Process by-products and environment

Gas flow, plume attenuation of the beam, spatter, and denudation (powder removal near the track by vapour recoil and gas entrainment) alter the energy that actually reaches the bed. They vary across the build plate even at identical nominal parameters.

#### 9. Machine calibration and variability

Actual delivered power, spot diameter, and focus position differ from nominal, drift with time, and vary with position in the scan field (f-theta lens effects). Comparing $E_v$ between machines is therefore unreliable unless power and spot size are independently measured.

#### 10. It says nothing about thermal history

The cooling rate and thermal gradient control microstructure, cell size, texture, and residual stress. Different $(P, v)$ pairs at the same $E_v$ give different cooling rates, so $E_v$ cannot predict these properties.

#### 11. Different productivity at equal $E_v$

Equal $E_v$ values can differ in $\dot V = P/E_v$ by large factors. Using $E_v$ alone as a "quality equivalent" hides this.

### Information Flow Diagram (Mermaid)

```mermaid
flowchart LR
    P["Power P"] --> EV["E_v = P / (v h t)"]
    V["Speed v"] --> EV
    H["Hatch h"] --> EV
    T["Layer thickness t"] --> EV
    EV --> SCREEN["Screening and reporting"]
    A["Absorptivity A"] --> MP["Actual melt pool: width, depth, regime"]
    D["Spot size and beam profile"] --> MP
    P --> MP
    V --> MP
    S["Scan strategy and heat accumulation"] --> MP
    POW["Powder size, packing, effective layer"] --> MP
    G["Gas flow, spatter, plume"] --> MP
    H --> OVL["Track and layer overlap"]
    T --> OVL
    MP --> OVL
    OVL --> OUT["Density, defects, microstructure"]
    MP --> OUT
    EV -. "does not contain" .-> A
    EV -. "does not contain" .-> D
```

### Same $E_v$, Different Outcomes (Schematic)

The plot below illustrates the qualitative behaviour reported in the literature: curves of relative density versus $E_v$ for different $(P, v)$ families do not coincide. The values are schematic, not measured data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420" width="640" height="420" role="img" aria-label="(svg_diagram) Relative density versus volumetric energy density, schematic">
<title>(svg_diagram) Relative Density vs Volumetric Energy Density (schematic)</title>
<rect width="640" height="420" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">(svg_diagram) Relative Density vs Volumetric Energy Density (schematic)</text>
<line x1="70" y1="330" x2="600" y2="330" stroke="#222222" stroke-width="1.5" />
<line x1="70" y1="50" x2="70" y2="330" stroke="#222222" stroke-width="1.5" />
<g stroke="#dddddd" stroke-width="1">
<line x1="70" y1="106" x2="600" y2="106" />
<line x1="70" y1="162" x2="600" y2="162" />
<line x1="70" y1="218" x2="600" y2="218" />
<line x1="70" y1="274" x2="600" y2="274" />
</g>
<g font-family="sans-serif" font-size="11" fill="#222222" text-anchor="middle">
<text x="70" y="348">20</text>
<text x="176" y="348">40</text>
<text x="282" y="348">60</text>
<text x="388" y="348">80</text>
<text x="494" y="348">100</text>
<text x="600" y="348">120</text>
</g>
<g font-family="sans-serif" font-size="11" fill="#222222" text-anchor="end">
<text x="64" y="54">100</text>
<text x="64" y="110">98</text>
<text x="64" y="166">96</text>
<text x="64" y="222">94</text>
<text x="64" y="278">92</text>
<text x="64" y="334">90</text>
</g>
<text x="335" y="372" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Volumetric energy density E_v (J/mm³)</text>
<text x="22" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111" transform="rotate(-90 22 190)">Relative density (%)</text>
<polyline points="70,302 176,190 255,89 335,58 441,61 547,84" fill="none" stroke="#1f4e9c" stroke-width="2.5" />
<polyline points="70,324 176,274 255,204 335,120 441,92 547,120" fill="none" stroke="#a63a3a" stroke-width="2.5" stroke-dasharray="7,4" />
<line x1="295" y1="50" x2="295" y2="330" stroke="#555555" stroke-width="1.2" stroke-dasharray="3,3" />
<circle cx="295" cy="74" r="5" fill="#1f4e9c" />
<circle cx="295" cy="162" r="5" fill="#a63a3a" />
<line x1="311" y1="78" x2="311" y2="158" stroke="#111111" stroke-width="1.2" />
<line x1="306" y1="78" x2="316" y2="78" stroke="#111111" stroke-width="1.2" />
<line x1="306" y1="158" x2="316" y2="158" stroke="#111111" stroke-width="1.2" />
<text x="320" y="122" font-family="sans-serif" font-size="11" fill="#111111">density gap at</text>
<text x="320" y="136" font-family="sans-serif" font-size="11" fill="#111111">equal E_v</text>
<text x="300" y="320" font-family="sans-serif" font-size="11" fill="#555555">E_v = 62.5</text>
<line x1="400" y1="232" x2="430" y2="232" stroke="#1f4e9c" stroke-width="2.5" />
<text x="436" y="236" font-family="sans-serif" font-size="11" fill="#111111">Parameter family A</text>
<line x1="400" y1="254" x2="430" y2="254" stroke="#a63a3a" stroke-width="2.5" stroke-dasharray="7,4" />
<text x="436" y="258" font-family="sans-serif" font-size="11" fill="#111111">Parameter family B</text>
<text x="335" y="402" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Illustrative curves only; families differ in P, v, spot size, or machine.</text>
</svg>

### Worked Examples

#### Example 1: Same $E_v$ from Different Power–Speed Pairs

Fix $h = 0.10$ mm and $t = 0.04$ mm, so $h\,t = 0.004$ mm². Choose four pairs with the same ratio $P/v = 0.25$ J/mm:

| $P$ (W) | $v$ (mm/s) | $E_l$ (J/mm) | $E_v$ (J/mm³) | $P/\sqrt{v}$ (relative to first) | Build rate (cm³/h) |
| --- | --- | --- | --- | --- | --- |
| 150 | 600 | 0.25 | 62.5 | 1.00 | 8.64 |
| 200 | 800 | 0.25 | 62.5 | 1.15 | 11.52 |
| 300 | 1200 | 0.25 | 62.5 | 1.41 | 17.28 |
| 400 | 1600 | 0.25 | 62.5 | 1.63 | 23.04 |

All four have identical $E_v$, but the quantity $P/\sqrt{v}$, which is proportional to normalized enthalpy at fixed material and spot size, increases by about 63% from the first to the last. The faster, higher-power pairs have different melt pool depth, vapour recoil, and cooling rate, and are more likely to enter the transition or keyhole regime or generate more spatter [Inference: the actual regime depends on spot size, alloy, and machine]. Their build rates also differ by almost a factor of three.

#### Example 2: Same $h\,t$, Different Overlap

Assume, hypothetically, that single-track experiments gave $W = 0.13$ mm and $D = 0.09$ mm. Compare four hatch and layer combinations:

| $h$ (mm) | $t$ (mm) | $h\,t$ (mm²) | $(h/W)^2+(t/D)^2$ | Result |
| --- | --- | --- | --- | --- |
| 0.08 | 0.06 | 0.0048 | 0.82 | Pass |
| 0.12 | 0.04 | 0.0048 | 1.05 | Fail |
| 0.11 | 0.03 | 0.0033 | 0.83 | Pass |
| 0.11 | 0.06 | 0.0066 | 1.16 | Fail |

The first two rows have identical $h\,t$, so $E_v$ is identical at the same $P$ and $v$, but they fall on opposite sides of the overlap criterion. Conversely, the third row has a *higher* $E_v$ than the fourth (smaller $h\,t$) and passes, and the fourth fails because $t/D$ is too large even though its $E_v$ is half as high as the third row's. This follows from the geometric condition, not the energy balance.

### Better and Complementary Metrics

#### Normalized enthalpy

A melting-mode metric compares absorbed energy with the enthalpy needed to melt, using thermal diffusivity $\alpha$, beam radius $\sigma$, density $\rho$, and enthalpy at melting $h_s$ (per unit mass):

$$\frac{\Delta H}{h_s} = \frac{A\,P}{\pi\,\rho\,h_s\sqrt{\alpha\,v\,\sigma^3}}$$

It combines power, speed, spot size, absorptivity, and material properties, and it has been used to correlate keyhole-mode melting in PBF-LB/M (King et al., 2014, building on Hann et al., 2011). Prefactor conventions and the definitions of $h_s$ and $\sigma$ differ among sources, and published keyhole-transition thresholds differ between welding-derived and PBF-derived values [Unverified: confirm the exact form and threshold in the source before applying a numerical cut-off].

#### Normalized power and speed (process maps)

Dimensionless heat input and speed combine power, speed, spot size, and material properties into axes on which results from different materials can be compared:

$$q^* = \frac{A\,P}{r_b\,k\,(T_m - T_0)}, \qquad v^* = \frac{v\,r_b}{\alpha}$$

where $r_b$ is the beam radius, $k$ thermal conductivity, and $T_m$ and $T_0$ the melting and ambient temperatures. This scaling comes from earlier welding work (Ion, Shercliff, and Ashby, 1992) [Unverified: confirm definitions before use].

#### Melt pool geometry

Measured or modelled $W$, $D$, and depth-to-width ratio from single-track cross-sections give direct information about overlap and about the conduction-versus-keyhole transition. A depth-to-width ratio near 0.5 is often cited as a transition indicator [Unverified: threshold varies by source and alloy].

#### Lack-of-fusion overlap criterion

The $(h/W)^2+(t/D)^2\le1$ condition above, used with measured or simulated $W$ and $D$, addresses the geometric failure that $E_v$ cannot.

#### Direct measurement

- Relative density by the Archimedes method (can miss near-surface or small-volume defects), metallography, or X-ray computed tomography
- In-situ monitoring: melt pool imaging, coaxial photodiodes, thermal cameras
- Numerical simulation: analytical (Rosenthal, Eagar–Tsai type) or thermal–fluid models

### Example: Computing and Comparing Metrics in Python

```python
import math

def ved(P, v, h, t):
    """E_v in J/mm^3 (P in W, v in mm/s, h and t in mm)."""
    return P / (v * h * t)

def linear_energy(P, v):
    """E_l in J/mm."""
    return P / v

def build_rate_cm3_h(v, h, t):
    """Theoretical build rate in cm^3/h (ignores recoating and jump time)."""
    return v * h * t * 3.6

def enthalpy_proxy(P, v):
    """Proportional to normalized enthalpy when A, rho, alpha, sigma, h_s are fixed."""
    return P / math.sqrt(v)

def overlap_criterion(h, t, W, D):
    """(h/W)^2 + (t/D)^2; values <= 1 indicate sufficient overlap in this simple model."""
    return (h / W) ** 2 + (t / D) ** 2

h, t = 0.10, 0.04
print("Same E_v, different P and v")
for P, v in [(150, 600), (200, 800), (300, 1200), (400, 1600)]:
    print(f"P={P:3d} W, v={v:4d} mm/s: Ev={ved(P, v, h, t):.1f} J/mm^3, "
          f"El={linear_energy(P, v):.3f} J/mm, P/sqrt(v)={enthalpy_proxy(P, v):.2f}, "
          f"build={build_rate_cm3_h(v, h, t):.2f} cm^3/h")

print()
print("Overlap check with assumed W=0.13 mm, D=0.09 mm")
W, D = 0.13, 0.09
for h2, t2 in [(0.08, 0.06), (0.12, 0.04), (0.11, 0.03), (0.11, 0.06)]:
    c = overlap_criterion(h2, t2, W, D)
    status = "PASS" if c <= 1 else "FAIL"
    print(f"h={h2:.2f} mm, t={t2:.2f} mm, h*t={h2 * t2:.4f} mm^2, criterion={c:.2f}, {status}")
```

**Output:**



```
Same E_v, different P and v
P=150 W, v= 600 mm/s: Ev=62.5 J/mm^3, El=0.250 J/mm, P/sqrt(v)=6.12, build=8.64 cm^3/h
P=200 W, v= 800 mm/s: Ev=62.5 J/mm^3, El=0.250 J/mm, P/sqrt(v)=7.07, build=11.52 cm^3/h
P=300 W, v=1200 mm/s: Ev=62.5 J/mm^3, El=0.250 J/mm, P/sqrt(v)=8.66, build=17.28 cm^3/h
P=400 W, v=1600 mm/s: Ev=62.5 J/mm^3, El=0.250 J/mm, P/sqrt(v)=10.00, build=23.04 cm^3/h

Overlap check with assumed W=0.13 mm, D=0.09 mm
h=0.08 mm, t=0.06 mm, h*t=0.0048 mm^2, criterion=0.82, PASS
h=0.12 mm, t=0.04 mm, h*t=0.0048 mm^2, criterion=1.05, FAIL
h=0.11 mm, t=0.03 mm, h*t=0.0033 mm^2, criterion=0.83, PASS
h=0.11 mm, t=0.06 mm, h*t=0.0066 mm^2, criterion=1.16, FAIL
```

The melt pool dimensions $W$ and $D$ are hypothetical inputs for demonstration. In practice they come from single-track cross-sections or a validated thermal model.

### Practical Guidance for Using $E_v$

1. **Report all inputs, not just $E_v$.** State $P$, $v$, $h$, $t$, spot diameter, wavelength, atmosphere, powder specification, scan strategy, and machine, because a single $E_v$ value cannot be reproduced from itself.
2. **Compare within families.** Use $E_v$ to rank parameter sets that differ in only one variable (or in a narrow band of the others), not to compare different machines or very different $(P, v)$ pairs.
3. **Prefer process maps.** Plot results on a power–speed map at fixed $h$ and $t$, and mark boundaries between lack of fusion, stable melting, and keyhole or spatter regimes.
4. **Decouple selection.** Select $P$ and $v$ from single-track results (width, depth, continuity). Then choose $h$ from the measured track width and $t$ from the melt depth and the powder size distribution, and verify with the overlap criterion.
5. **Use $E_v$ as a screening filter only.** In a design of experiments, restrict candidate sets to a plausible $E_v$ band, then discriminate with physics-based metrics and measurements.
6. **Validate with direct measurement.** Confirm density with metallography or computed tomography, and check mechanical properties across build orientations and positions on the plate.
7. **Do not transfer parameters blindly.** A parameter set with an attractive $E_v$ on one machine or powder lot must be re-qualified on another.

**Key Points:**

- $E_v = P/(v\,h\,t)$ is the delivered laser energy per unit nominal powder-layer volume. It is a convenient screening and reporting quantity.
- $E_v$ weights all four variables equally in log space, whereas melt pool physics does not. Normalized enthalpy scales with $P/\sqrt{v}$, and overlap depends on the ratios $h/W$ and $t/D$ as a threshold condition.
- $E_v$ omits absorptivity, spot size and beam profile, melting regime, scan strategy, heat accumulation, powder properties, gas flow and spatter, and machine calibration.
- Identical $E_v$ values can give different densities, defect types, cooling rates, and microstructures, and build rates that differ widely ($\dot V = P/E_v$).
- Combine $E_v$ with melt pool geometry, normalized enthalpy or normalized process maps, the lack-of-fusion overlap criterion, and direct density measurement.
- Always report the individual parameters and re-qualify any parameter set on the target machine and powder.

**Conclusion:**

Volumetric energy density is a useful first-pass descriptor and a convenient way to report parameter sets, but it compresses a high-dimensional, nonlinear thermal-fluid process into one number. Its validity is limited to narrow families of parameters on a single machine and material. Robust parameter development separates the roles of the variables. Power and speed set the melt pool size and regime, hatch spacing sets lateral overlap, and layer thickness sets vertical overlap and resolution. Each is checked with melt pool measurements and direct quality metrics rather than inferred from $E_v$.

**References (compiled from recall; confirm bibliographic details before citing) [Unverified]:**

- Scipioni Bertoli, U., Wolfer, A. J., Matthews, M. J., Delplanque, J.-P. R., & Schoenung, J. M. (2017). On the limitations of Volumetric Energy Density as a design parameter for Selective Laser Melting. *Materials & Design*.
- Prashanth, K. G., Scudino, S., Maity, T., Das, J., & Eckert, J. (2017). Is the energy density a reliable parameter for materials synthesis by selective laser melting? *Materials Research Letters*.
- King, W. E., Barth, H. D., Castillo, V. M., et al. (2014). Observation of keyhole-mode laser melting in laser powder-bed fusion additive manufacturing. *Journal of Materials Processing Technology*.
- Hann, D. B., Iammi, J., & Folkes, J. (2011). A simple methodology for predicting laser-weld properties from material and laser parameters. *Journal of Physics D: Applied Physics*.
- Tang, M., Pistorius, P. C., & Beuth, J. L. (2017). Prediction of lack-of-fusion porosity for powder bed fusion. *Additive Manufacturing*.
- Ion, J. C., Shercliff, H. R., & Ashby, M. F. (1992). Diagrams for laser materials processing. *Acta Metallurgica et Materialia*.
- Kamath, C., El-dasher, B., Gallegos, G. F., King, W. E., & Sisto, A. (2014). Density of additively-manufactured, 316L SS parts using laser powder-bed fusion at powers up to 400 W. *International Journal of Advanced Manufacturing Technology*.
- Rosenthal, D. (1946). The theory of moving sources of heat and its application to metal treatments. *Transactions of the ASME*.

**Related Topics:**

- Melt pool regimes: conduction, transition, and keyhole mode
- Normalized enthalpy and dimensionless process maps
- Single-track experiments and cross-section analysis
- Lack-of-fusion porosity models and overlap criteria
- Keyhole porosity, balling, spatter, and denudation
- Design of experiments for parameter optimization
- Scan strategies, skin parameters, and heat accumulation
- Powder characteristics, recoating, and effective layer thickness
- In-situ monitoring and melt pool diagnostics
- Density measurement: Archimedes, metallography, and X-ray computed tomography