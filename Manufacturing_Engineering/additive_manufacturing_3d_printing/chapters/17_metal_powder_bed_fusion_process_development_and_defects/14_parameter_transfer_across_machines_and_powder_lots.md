## Parameter Transfer Across Machines and Powder Lots


### Overview

Parameter transfer is the engineering discipline of taking a laser powder bed fusion (PBF-LB/M) parameter set that is known to produce acceptable parts on one machine and one powder lot, and reproducing equivalent part quality on a different machine, a different laser, a different site, or a new powder lot. Setpoints such as laser power, scan speed, hatch spacing and layer thickness are inputs to the machine, not the physical conditions that form the part. Two machines given identical setpoints can deliver different energy to the powder bed, and two powder lots can absorb and melt differently under the same delivered energy. Transfer therefore means matching the physical outcomes (melt pool geometry, thermal history, defect population and properties) rather than copying numbers.

**Key Points**

- Setpoint equivalence does not imply physical equivalence. Verify delivered power, spot size, focus, gas flow and recoating at the build plane.
- Volumetric energy density $E_v = P/(v\,h\,t)$ is a useful bookkeeping quantity but not a transfer invariant. Matching it across machines with different spot sizes or absorptivity gives mismatched melt pools.
- Powder lot variability enters through chemistry, particle size distribution (PSD), morphology, internal porosity, moisture and reuse history. Each can shift the effective process window.
- A defensible transfer is staged: hardware audit, powder inspection, single tracks, process window, density cubes, witness coupons, geometry builds, mechanical and microstructural equivalence, then a frozen parameter set with ongoing monitoring.
- Machine, powder lot and their interaction should be treated as statistical factors, with equivalence testing against pre-defined margins.
- Behavior varies by machine vendor, firmware version, alloy and geometry. Treat every numerical value here as illustrative, not as a vendor or standards limit.

---

### Why Parameters Do Not Transfer Directly

#### Machine-side sources of variation

| Factor | Mechanism | How it shifts the process | Verification method |
| --- | --- | --- | --- |
| Delivered laser power | Source drift, optical train losses, protective window contamination, nonlinear power-command response | Changes absorbed energy and melt pool size | Thermal power meter at the build plane at several setpoints; built-in power monitor cross-checks |
| Spot size and profile | Focus offset, beam quality ($M^2$), thermal lensing, f-theta field curvature | Changes intensity, melt pool width, keyhole threshold | Beam profiler (D4σ or second-moment width), focus sweep, multi-position checks |
| Position in build field | Angle of incidence, scanner calibration error, ellipticity at field edges | Spot size and power vary with position, so melt pools vary across the plate | Calibration plate mapping; test coupons at center, corners and edges |
| Multi-laser systems | Each laser has its own power, focus and alignment, and overlap zones add stitching effects | Different outcomes per laser and in overlap regions | Treat each laser as a separate "machine" in qualification |
| Scan system dynamics | Galvo acceleration, jump delay, laser on/off delay, skywriting | Effective scan speed and edge energy differ from nominal | Compare commanded and measured track length, start/stop features |
| Exposure definition | Continuous scan versus point exposure (modulated) strategies | Same-looking numbers describe different physical processes | Convert to an effective speed (see below) |
| Gas flow | Flow velocity, uniformity, inlet/outlet geometry, filter loading | Spatter and plume removal change; downstream regions can see laser attenuation and spatter redeposition | Anemometry, flow-region coupon layout, filter maintenance logs |
| Atmosphere | Residual oxygen and moisture | Oxidation, spatter, porosity, surface condition | Oxygen sensor, dew point, leak check |
| Recoater and dosing | Blade material and wear, recoater speed, dosing factor, powder bed packing | Effective layer thickness and bed density differ from nominal | Layer thickness measurement, powder bed imaging, mass-based dosing check |
| Plate temperature | Baseplate preheat, thermal contact, plate thickness | Affects cooling rate, residual stress, microstructure | Thermocouple check, preheat calibration |
| Software and firmware | Stripe/island sizes, rotation angles, contour/up-skin/down-skin handling, parameter naming | Different default behavior for the same named parameters | Export build files; diff all exposure parameters, not only core hatch values |

For point-exposure systems, an effective scan speed can be estimated from point distance $d_p$, exposure time $t_e$ and point-to-point delay $t_j$:

$$v_{\mathrm{eff}} = \frac{d_p}{t_e + t_j}$$

Whether $t_j$ is included depends on the vendor implementation, so confirm in documentation before converting.

#### Powder-lot sources of variation

| Attribute | Mechanism | Process effect | Typical test method (verify current edition) |
| --- | --- | --- | --- |
| Chemistry within specification | Minor-element differences (for example sulfur in 316L, Si/Mg in Al alloys, interstitials in Ti alloys) | Alters melt pool shape through surface-tension effects, evaporation losses, cracking susceptibility, and final properties | ICP-OES/OES; inert gas fusion for O/N/H (ASTM E1409, E1447 family); combustion for C/S (ASTM E1019 family) |
| Oxygen, nitrogen, hydrogen | Atomization and handling history; surface oxide scales with specific surface area | Strength and ductility shifts (especially Ti alloys); gas porosity (Al alloys, hydrogen) | Inert gas fusion analysis |
| PSD | Atomization conditions and sieving | Packing density, flow, spreadability, spatter, effective layer thickness, oxide surface area | Laser diffraction (ISO 13320, ASTM B822); image analysis |
| Morphology | Satellites, irregular particles, agglomerates | Flowability and bed density | SEM, dynamic image analysis (ISO 13322) |
| Internal porosity | Entrapped atomization gas (hollow particles) | Gas pores in parts that persist after HIP only if surface-connected pores are absent and gas is not trapped, so results vary | Helium pycnometry, particle cross-section metallography, CT |
| Flowability | Cohesion, moisture, fines fraction | Spreading defects, streaking, short feeds | Hall flow (ASTM B213), Carney flow (ASTM B964), avalanche or rheometer methods (see ASTM F3049 for guidance) |
| Apparent and tap density | Packing behavior | Layer packing density and bed thermal conductivity | ASTM B212, B527 |
| Absorptivity (reflectance) | Surface oxide, composition, roughness | Fraction of laser energy absorbed | Integrating sphere spectrophotometry |
| Moisture | Hygroscopic oxides, humid storage | Hydrogen porosity (Al), spatter, poor flow | Drying protocol, Karl Fischer or mass-loss methods |
| Reuse history | Spatter pickup, oxygen increase, PSD shift | Gradual drift in lot properties | Tracking per ASTM F3456 reuse schemes |

Lot sampling must be representative. Riffling and sampling per recognized practice (for example ASTM B215) reduces segregation bias before measuring PSD, chemistry or flow.

---

### Physical Basis for Transfer

#### Volumetric energy density and its limits

$$E_v = \frac{P}{v\,h\,t}$$

where $P$ is power at the powder bed (W), $v$ is scan speed (mm/s), $h$ is hatch spacing (mm), and $t$ is layer thickness (mm), giving $E_v$ in J/mm³. $E_v$ is dimensionally convenient, but it assumes that power and speed trade off linearly. Melt pool physics is not that simple: heat conduction depends on $\sqrt{v}$-type scaling, spot size sets intensity, and absorptivity changes with the melting mode (conduction versus keyhole). Two parameter sets with identical $E_v$ but different $(P, v)$ combinations can land in different regimes (lack of fusion, conduction, keyhole, balling). Use $E_v$ for sanity checks and reporting, not as the transfer criterion.

#### Normalized enthalpy

A better first-order scaling variable is the normalized enthalpy, which combines absorbed power, thermal diffusion and beam size:

$$\frac{\Delta H}{h_s} = \frac{A\,P}{h_s\sqrt{\pi\,\alpha\,v\,\sigma^{3}}}$$

where $A$ is effective absorptivity, $P$ is power at the powder bed (W), $h_s$ is the volumetric enthalpy at melting (J/m³), $\alpha$ is thermal diffusivity (m²/s), $v$ is scan speed (m/s) and $\sigma$ is the beam radius (m). The ratio is dimensionless, since the denominator has units of m³/s, which converts W into J/m³. Published work links high normalized enthalpy to keyhole-mode melting, with a threshold on the order of 30 reported for several alloys; the exact value depends on alloy and machine [Inference].

For the same material and the same scan speed, holding normalized enthalpy constant between machine A and machine B gives a first-order power scaling rule:

$$P_B = P_A\,\frac{A_A}{A_B}\left(\frac{\sigma_B}{\sigma_A}\right)^{3/2}$$

This rule is a starting point for experiments, not a guarantee. Absorptivity is not constant between conduction and keyhole modes, and the rule ignores changes in hatch overlap and layer coverage.

#### Melt pool geometry as the transfer target

A first-order analytical estimate of melt pool width for a moving point source (Rosenthal-type solution) is:

$$W \approx \sqrt{\frac{8\,A\,P}{\pi\,e\,\rho\,c_p\,v\,(T_m - T_0)}}$$

with density $\rho$, specific heat $c_p$, melting temperature $T_m$, initial temperature $T_0$ and Euler's number $e$. This indicates $W \propto \sqrt{AP/v}$. It is useful for understanding trends (for example, how a 5% power deficit changes width by roughly 2.5%) but its quantitative accuracy for LPBF melt pools, particularly in keyhole mode, is limited [Inference].

Practical transfer uses measured melt pool width $W$ and depth $D$ from single tracks. A commonly used lack-of-fusion criterion relates hatch spacing $h$, layer thickness $t$, width $W$ and depth $D$:

$$\left(\frac{h}{W}\right)^2 + \left(\frac{t}{D}\right)^2 \le 1$$

Here $D$ is the melt pool depth measured from the top of the powder layer. This form follows published melt pool overlap models; confirm the depth definition in the original reference before applying it to your own measurements. If the target machine reproduces $W$ and $D$ within tolerance at the same $h$ and $t$, lack-of-fusion risk is comparable regardless of how setpoints differ.

---

### Transfer Strategy Overview

The transfer logic is: audit inputs, match the physical intermediates (absorbed energy, melt pool, thermal history), and then confirm the outputs (density, defects, microstructure, properties).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img">
<title>Transfer Logic: Match the Melt Pool, Not the Setpoints (svg_diagram)</title>
<rect x="0" y="0" width="780" height="360" fill="#ffffff" stroke="#999999" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Transfer Logic: Match the Melt Pool, Not the Setpoints (svg_diagram)</text>
<rect x="20" y="60" width="200" height="220" rx="8" fill="#eef2f7" stroke="#333333" />
<text x="120" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Inputs</text>
<text x="120" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Machine: power, spot,</text>
<text x="120" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">focus, gas flow, recoater</text>
<text x="120" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Powder lot: chemistry,</text>
<text x="120" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PSD, morphology, moisture</text>
<text x="120" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Setpoints: P, v, h, t,</text>
<text x="120" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">scan strategy</text>
<rect x="290" y="60" width="200" height="220" rx="8" fill="#fdf3e1" stroke="#333333" />
<text x="390" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Physical Intermediates</text>
<text x="390" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Absorbed energy</text>
<text x="390" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Melt pool width and depth</text>
<text x="390" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Thermal history</text>
<text x="390" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(cooling rate, interlayer time)</text>
<text x="390" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Spatter and plume load</text>
<text x="390" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Effective layer thickness</text>
<rect x="560" y="60" width="200" height="220" rx="8" fill="#e8f5e9" stroke="#333333" />
<text x="660" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Outputs</text>
<text x="660" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Density and defect population</text>
<text x="660" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Surface roughness, accuracy</text>
<text x="660" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Microstructure and texture</text>
<text x="660" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Residual stress, distortion</text>
<text x="660" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Mechanical properties</text>
<line x1="220" y1="170" x2="288" y2="170" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="490" y1="170" x2="558" y2="170" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<path d="M 390 282 L 390 316 L 120 316 L 120 284" fill="none" stroke="#333333" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="255" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Adjust setpoints until intermediates match the reference</text>
</svg>

**Staged equivalence ladder**

```mermaid
flowchart TD
    A[Define reference parameter set and target machine and lot] --> B[Hardware equivalence audit]
    B --> C{Power, spot, focus, gas flow, O2 within tolerance?}
    C -- No --> D[Calibrate hardware or apply measured compensation]
    D --> B
    C -- Yes --> E[Powder lot incoming inspection]
    E --> F{Lot within acceptance window?}
    F -- No --> G[Reject, blend, or re-baseline parameters]
    F -- Yes --> H[Single-track array and melt pool matching]
    H --> I[Process window map and density cubes]
    I --> J{Density and defect population equivalent?}
    J -- No --> K[Adjust power, speed, hatch, focus and repeat]
    K --> H
    J -- Yes --> L[Witness coupons and geometry builds]
    L --> M[Mechanical, microstructure and dimensional equivalence testing]
    M --> N{Equivalent within pre-defined margins?}
    N -- No --> K
    N -- Yes --> O[Freeze parameter set and issue control plan with monitoring]
```

---

### Machine-to-Machine Transfer Protocol

#### Step 1: Define scope and acceptance criteria before testing

Record the reference configuration: machine model, firmware version, laser(s), optics configuration, alloy, powder lot, layer thickness, and the complete exposure parameter set (core hatch, contour, up-skin, down-skin, supports, border, stripe/island settings, rotation). Define equivalence criteria up front, for example relative density, pore size distribution limits, tensile properties within a margin, surface roughness limits, and dimensional tolerances.

#### Step 2: Hardware equivalence audit

1. Measure laser power at the build plane across the commanded range (for example 20% to 100% in steps) and fit a response curve. Do not assume a linear command-to-power relationship.
2. Characterize spot size and focus position, and repeat at several field positions.
3. Check scanner calibration using a calibration plate; record positional error and any field-dependent distortion.
4. Measure gas flow at several plate positions and verify oxygen level before and during the build.
5. Check recoater condition, layer thickness consistency and powder bed uniformity (layer imaging if available).
6. Confirm plate preheat accuracy.
7. Compare exported build-file parameters between systems for naming differences, defaults and hidden strategy settings.

Correct the power setpoint for measured delivery. If the target machine delivers $P_{\mathrm{meas}}$ for a calibration setpoint $P_{\mathrm{set,cal}}$ and the response is linear in the range of interest:

$$P_{\mathrm{set},B} = P_{\mathrm{target}}\,\frac{P_{\mathrm{set,cal}}}{P_{\mathrm{meas,cal}}}$$

If the response is nonlinear, interpolate on the measured curve rather than using a single ratio.

#### Step 3: Single-track and melt pool matching

Print arrays of single tracks (bead-on-powder and bead-on-plate) over a $P$–$v$ grid bracketing the reference setpoint on both machines, at multiple plate positions. Section, polish and etch, then measure width, depth, height, continuity and balling. Compare melt pool geometry between reference and target for the same nominal combination, and identify the setpoints on the target machine that reproduce the reference $W$ and $D$. Use normalized enthalpy scaling to choose the initial grid center, then refine experimentally.

#### Step 4: Process window map and density cubes

Build cubes (for example 10 mm) across a $P$–$v$ matrix at fixed $h$ and $t$, with replicates and at least center and edge plate positions. Measure relative density (metallography or CT; Archimedes density has limited sensitivity at very low porosity levels). Map the boundaries: lack-of-fusion at low energy, keyhole porosity at high energy, balling at high speed and low power. Place the operating point at the center of the acceptable window instead of at the throughput-maximizing edge, so that residual machine and lot variation does not push the process across a boundary.

#### Step 5: Witness coupons and geometry builds

Core parameters are verified on bulk cubes, but geometry-dependent parameter sets do not transfer automatically. Contour, up-skin, down-skin, support, thin-wall and overhang exposure all depend on local heat accumulation, which varies with scan system dynamics and gas flow. Build geometry-specific artifacts: thin walls, overhang angles, small holes, lattice or fine features, and a representative production part. Measure surface roughness, dimensional accuracy, distortion and local porosity.

#### Step 6: Mechanical, microstructure and thermal post-processing equivalence

Build tensile and fatigue specimens in the relevant orientations and positions (see ASTM F3122 for guidance on evaluating mechanical properties of metal AM materials). Apply the same post-build thermal process (stress relief, HIP, heat treatment) and compare microstructure (grain size, texture, phase fractions, defect statistics) alongside properties. Post-processing can mask or amplify differences, so compare both as-built and post-processed states when the application permits.

#### Step 7: Freeze and control

Lock the parameter set under change control, define monitored variables (see below), and define re-qualification triggers (laser replacement, optics change, firmware update, relocation, recoater change, powder supplier change).

---

### Powder-Lot Transfer Protocol

#### Incoming inspection and acceptance window

Define acceptance limits for each lot attribute, informed by the powder specification (for example ISO/ASTM 52907 for feedstock requirements and ASTM F3049 for characterization guidance) and by the demonstrated process window. The values below are illustrative examples only, not standard limits.

| Attribute | Example acceptance approach | Rationale |
| --- | --- | --- |
| PSD ($D_{10}$, $D_{50}$, $D_{90}$) | Within a band around the qualified lot; $D_{90}$ constrained relative to layer thickness | Oversize particles cause recoater streaking and local lack of fusion |
| Oxygen (Ti alloys) | Below alloy specification with margin | Ductility and fatigue sensitivity |
| Hydrogen/moisture (Al alloys) | Below an internal limit; dry before use | Hydrogen porosity |
| Flowability | Within qualified range by the same method | Spreading quality |
| Apparent/tap density | Within qualified range | Bed packing and effective layer thickness |
| Particle internal porosity | Below internal threshold | Gas pores in parts |
| Chemistry | Within alloy specification, with tighter internal limits for critical minor elements | Melt pool behavior, cracking, properties |

#### Lot-to-lot qualification

1. Run a reduced standard build (single tracks, a small number of density cubes, tensile bars) with the new lot on the qualified machine and parameter set.
2. Compare against the reference lot using pre-defined metrics (melt pool width/depth, density, defects, tensile properties).
3. If the lot passes, release it for production with ongoing monitoring.
4. If it fails marginally, adjust parameters (power or speed trim) or blend with a qualified lot, then re-verify.
5. If it fails significantly, quarantine and investigate (chemistry, handling, moisture, PSD).

#### First-order compensation heuristics

| Observed lot difference | Expected process effect | First-order response |
| --- | --- | --- |
| Lower effective absorptivity | Smaller melt pool at same setpoints, higher lack-of-fusion risk | Increase power approximately in proportion to the absorptivity ratio in conduction mode [Inference] |
| Coarser PSD (large $D_{90}$) | Recoater streaking, uneven layers | Tighten sieving; verify layer coverage |
| Finer PSD (more fines) | Poorer flow, more spatter and soot, higher oxide surface area | Check flow and oxygen; review gas flow settings |
| Higher interstitials (Ti, O/N) | Higher strength, lower ductility | Cannot be fixed by laser parameters; reject or blend to meet specification |
| Higher hydrogen or moisture (Al) | Gas porosity | Dry powder per validated protocol; verify with density and CT |
| Minor-element shifts (S in 316L) | Altered melt pool depth/width ratio through Marangoni flow | Re-measure melt pool geometry and adjust window position |
| Hollow particles | Gas pores that survive in parts | Reject or blend; verify by powder cross-section and CT |

For absorptivity-driven corrections, the power scale factor in conduction mode is approximately $P_2 = P_1\,A_1/A_2$. This does not hold well in keyhole mode, where multiple reflections reduce sensitivity to surface absorptivity [Inference]. Always confirm with melt pool measurements.

#### Powder reuse as a lot attribute

Reused powder drifts over time through oxygen pickup, spatter-induced coarse particles, fines depletion and PSD shifts. Reuse schemes (for example batch blending and refresh ratios, described in ASTM F3456) turn this drift into a controlled, bounded quantity. Treat each reuse generation or blended batch as a lot to be tested against the acceptance window.

---

### Worked Example

**Example**

Scenario: transfer an illustrative 316L parameter set from machine A to machine B.

Reference (machine A, illustrative values): $P = 195$ W, $v = 1083$ mm/s, $h = 0.09$ mm, $t = 0.04$ mm, beam diameter 80 µm (radius $\sigma_A = 40$ µm).

$$E_v = \frac{195}{1083 \times 0.09 \times 0.04} \approx 50.0\ \mathrm{J/mm^3}$$

Machine B has a larger spot (90 µm diameter, $\sigma_B = 45$ µm), same material, and the same absorptivity is assumed. Holding normalized enthalpy constant at the same speed:

$$P_B = 195 \times \left(\frac{45}{40}\right)^{3/2} \approx 232.7\ \mathrm{W}$$

At that power and the same $v$, $h$, $t$, machine B's volumetric energy density is about 59.7 J/mm³, roughly 19% higher than the reference. This shows concretely why matching $E_v$ alone would have under-driven machine B's melt pool.

Machine B's power audit shows that a setpoint of 195 W delivers 185 W at the plate (assuming a linear response). The corrected setpoint for 232.7 W at the plate is:

$$P_{\mathrm{set},B} = 232.7 \times \frac{195}{185} \approx 245.3\ \mathrm{W}$$

Powder lot 2 has a lower effective absorptivity (0.60 versus 0.65 for lot 1; illustrative). In conduction mode, a first-order correction on machine B gives $245.3 \times 0.65/0.60 \approx$ 265.7 W setpoint-equivalent... but this extrapolation is large and sits closer to the keyhole boundary. The appropriate action is to confirm with single tracks and density cubes rather than apply the scaling blindly.

The following Python code reproduces the arithmetic:

```python
import math

def ved(P, v, h, t):
    """Volumetric energy density in J/mm^3 (P in W, v in mm/s, h and t in mm)."""
    return P / (v * h * t)

def scale_power(P_a, A_a, A_b, sigma_a, sigma_b):
    """Constant normalized-enthalpy power scaling at equal scan speed."""
    return P_a * (A_a / A_b) * (sigma_b / sigma_a) ** 1.5

P_a, v, h, t = 195.0, 1083.0, 0.09, 0.04
P_b = scale_power(P_a, 1.0, 1.0, 40e-6, 45e-6)
cal = 185.0 / 195.0            # measured / commanded at plate for machine B

print(f"E_v (A)           = {ved(P_a, v, h, t):.2f} J/mm3")
print(f"P_B at plate      = {P_b:.2f} W")
print(f"E_v (B, same v,h,t) = {ved(P_b, v, h, t):.2f} J/mm3")
print(f"Setpoint for B    = {P_b / cal:.2f} W")
```

**Output**

```text
E_v (A)           = 50.02 J/mm3
P_B at plate      = 232.68 W
E_v (B, same v,h,t) = 59.68 J/mm3
Setpoint for B    = 245.26 W
```

**Conclusion of the example:** the scaled values are starting points. The final parameters must be confirmed by melt pool measurements, density and defect analysis on machine B with the specific powder lot.

---

### Statistical Framework

#### Variance components for machine and lot effects

To quantify how much of the observed variation arises from machines, lots, their interaction, and repeatability, build a crossed experiment: each machine builds specimens from each powder lot, with replicates. A random-effects model is:

$$y_{ijk} = \mu + M_i + L_j + (ML)_{ij} + \varepsilon_{ijk}$$

where $M_i$ is the machine effect, $L_j$ the lot effect, $(ML)_{ij}$ the interaction and $\varepsilon_{ijk}$ the replicate error. For a balanced design with $a$ machines, $b$ lots and $n$ replicates, method-of-moments estimates are:

$$\hat\sigma^2_\varepsilon = MS_E,\quad \hat\sigma^2_{ML} = \frac{MS_{ML}-MS_E}{n},\quad \hat\sigma^2_M = \frac{MS_M-MS_{ML}}{bn},\quad \hat\sigma^2_L = \frac{MS_L-MS_{ML}}{an}$$

Negative estimates are set to zero. With only two machines the machine variance estimate is very uncertain; treat machine as a fixed effect and report the mean difference with a confidence interval, or include more machines or lasers before drawing population-level conclusions.

```python
import numpy as np

# a machines x b powder lots x n replicates (UTS in MPa, illustrative data)
data = np.array([
    [[648, 652, 645, 650], [655, 658, 651, 654], [642, 646, 640, 644]],
    [[660, 664, 658, 662], [671, 668, 673, 669], [652, 655, 650, 653]],
], dtype=float)

a, b, n = data.shape
gm = data.mean()
mM = data.mean(axis=(1, 2))
mL = data.mean(axis=(0, 2))
mC = data.mean(axis=2)

SS_M  = b * n * np.sum((mM - gm) ** 2)
SS_L  = a * n * np.sum((mL - gm) ** 2)
SS_ML = n * np.sum((mC - mM[:, None] - mL[None, :] + gm) ** 2)
SS_E  = np.sum((data - mC[:, :, None]) ** 2)

MS_M, MS_L = SS_M / (a - 1), SS_L / (b - 1)
MS_ML = SS_ML / ((a - 1) * (b - 1))
MS_E  = SS_E / (a * b * (n - 1))

comp = {
    "machine":       max((MS_M - MS_ML) / (b * n), 0.0),
    "lot":           max((MS_L - MS_ML) / (a * n), 0.0),
    "machine x lot": max((MS_ML - MS_E) / n, 0.0),
    "repeatability": MS_E,
}
tot = sum(comp.values())
for k, v in comp.items():
    print(f"{k:14s} var={v:7.2f}  share={100*v/tot:5.1f}%")
print(f"machine means: A={mM[0]:.1f}  B={mM[1]:.1f}")
```

**Output**

```text
machine        var=  76.49  share= 55.7%
lot            var=  51.03  share= 37.1%
machine x lot  var=   3.25  share=  2.4%
repeatability  var=   6.64  share=  4.8%
machine means: A=648.8  B=661.2
```

Interpretation (for this synthetic dataset): most of the variation comes from machine and lot effects, with little interaction, so a single offset correction per machine and a lot acceptance window would address most of the spread. In real data, a large interaction term indicates that a lot behaves differently on different machines, which requires lot qualification per machine.

#### Equivalence testing

A non-significant difference test does not prove equivalence. Use two one-sided tests (TOST) with a pre-defined equivalence margin $\Delta$ (for example derived from design allowables or engineering tolerance). With sample means $\bar x_A$, $\bar x_B$ and standard error $SE$ of the difference:

$$t_1 = \frac{(\bar x_A - \bar x_B) + \Delta}{SE},\qquad t_2 = \frac{(\bar x_A - \bar x_B) - \Delta}{SE}$$

Equivalence is concluded when $t_1$ exceeds the upper critical value and $t_2$ is below the lower critical value (both one-sided tests reject at the chosen significance level). For properties with strict minimums (for example yield strength, fatigue life), also assess lower tolerance bounds rather than means alone.

#### Process capability and robustness

For a key characteristic with lower and upper limits $LSL$, $USL$:

$$C_{pk} = \min\left(\frac{USL-\mu}{3\sigma},\ \frac{\mu-LSL}{3\sigma}\right)$$

Compute $C_{pk}$ pooling variation across the machines and lots that production will use, not within a single reference condition. Robust parameter design places the operating point where the response is least sensitive to combined machine and lot variation, typically the center of the process window.

#### Experimental design considerations

- Treat machine, laser, plate position and powder lot as blocking or random factors.
- Randomize build locations and orientation, because gas flow and recoater direction create systematic spatial effects.
- Replicate across builds, not only within a build, because build-to-build variation is often larger than within-build variation.
- Use space-filling or response-surface designs near the operating point for efficient window mapping, and Bayesian or Gaussian-process surrogate models to transfer information from the reference machine to the target with fewer experiments [Inference].

---

### In-Situ Monitoring as a Transfer Metric

In-situ sensing provides a continuous, machine-independent-in-principle record of process behavior. Common modalities:

- **Coaxial melt pool monitoring** (photodiodes or cameras) records emission intensity and melt pool size proxies.
- **Off-axis or layerwise imaging** detects recoating anomalies, super-elevation and spatter.
- **Optical tomography** accumulates layerwise emission maps.
- **Power and scanner logging** records actual laser state versus command.

Signals are not directly comparable across machines because sensor spectral response, optical path and calibration differ. A common approach is to use a calibration or reference build on each machine, define signal distributions for the qualified process, and monitor deviations from that distribution rather than comparing absolute signal levels across machines. Correlate signal statistics with ex-situ results (density, CT, metallography) so that the monitoring thresholds mean something physically.

---

### Failure Signatures and Diagnostics

| Symptom after transfer | Likely causes | Diagnostic actions |
| --- | --- | --- |
| Lack-of-fusion porosity (irregular, often elongated pores) | Delivered power lower than assumed, larger spot, focus offset, lower absorptivity lot, thicker effective layers | Re-measure power and spot; check layer thickness; compare single-track depth and width |
| Keyhole porosity (round, deep pores) | Power too high after compensation, smaller spot, sulfur/chemistry shift, scan speed too low | Reduce energy; check normalized enthalpy; review melt pool depth/width ratio |
| Balling, rough tracks | High speed with low power, oxygen contamination, poor wetting | Check atmosphere; adjust speed; examine tracks |
| Position-dependent defects | Gas flow nonuniformity, field-edge spot distortion, spatter redeposition | Map defects by plate position; recheck gas flow and scanner calibration |
| Streaking, short feeds, layer defects | Recoater damage, oversize particles, poor flow, dosing | Inspect recoater; check PSD and flow; adjust dosing |
| Cracking | Powder chemistry shift (critical minor elements), higher residual stress, preheat difference | Compare chemistry; verify plate temperature; revisit scan strategy |
| Surface roughness or dimensional drift | Contour parameters not transferred, beam offset error, spot size | Re-tune contour and beam compensation on geometry artifacts |
| Mechanical property shift with good density | Microstructure/texture difference, interstitial content, different thermal history | EBSD, chemistry, compare cooling conditions and post-processing |
| Gradual drift over time | Optics contamination, filter loading, powder reuse effects | Review maintenance logs, power measurements, and powder tracking |

---

### Governance, Documentation and Standards

Transfer results are only as useful as their traceability. Maintain:

- A parameter lineage record (source set, changes, rationale, test evidence).
- Machine calibration and maintenance records.
- Powder lot certificates, incoming test results and reuse history.
- Change-control triggers and requalification criteria.

Relevant standards and guidance (verify current editions and applicability to the alloy and industry):

- ISO/ASTM 52907: feedstock technical requirements for metal powders.
- ASTM F3049: guide for characterizing properties of metal powders used in AM.
- ASTM F3456: guide for powder reuse schemes in powder bed fusion.
- ISO/ASTM 52904: practice for metal PBF processes to meet critical applications.
- ISO/ASTM 52930: installation, operation and performance qualification (IQ/OQ/PQ) of PBF-LB equipment.
- ISO/ASTM 52941: acceptance tests for laser-beam PBF machines for aerospace applications.
- ISO/ASTM 52920: qualification principles for AM processes and production sites.
- ASTM F3122: evaluating mechanical properties of metal materials made via AM.
- Alloy-specific specifications (for example ASTM F2924 and F3001 for Ti-6Al-4V, F3055 for alloy 718, F3184 for 316L, F3318 for AlSi10Mg) and industry requirements such as NASA-STD-6030 for spaceflight hardware.

---

### Common Pitfalls

- Copying the parameter table and checking only density on one cube in one position.
- Using $E_v$ as the sole equivalence metric.
- Assuming power command equals power at the plate, or that the response is linear.
- Qualifying at the plate center only.
- Ignoring geometry-dependent parameters (contour, skin, supports).
- Treating a new powder lot as equivalent because the certificate is within specification, when the specification allows ranges wider than the process window.
- Testing a single build, so build-to-build variation is invisible.
- Failing to retest after optics cleaning, laser service, firmware update or filter change.
- Comparing in-situ sensor signal levels across different machines directly.
- Declaring equivalence from a non-significant hypothesis test instead of an equivalence test with a pre-defined margin.

---

### Conclusion

Successful parameter transfer is a measurement-driven process: audit what the machine actually delivers, characterize what the powder actually is, match the melt pool and its consequences instead of the setpoints, and prove equivalence statistically against margins defined beforehand. Physics-based scaling such as normalized enthalpy narrows the search, but empirical confirmation on the target machine and lot is always required. Controlled change management and monitoring keep the transferred process stable over time.

---

### Related Topics

**Related Topics**

- Process window mapping and defect regime boundaries (lack of fusion, keyhole, balling)
- Laser calibration, beam characterization and machine acceptance testing
- Powder characterization methods and powder reuse management
- Melt pool physics, Marangoni convection and keyhole dynamics
- Scan strategies, contour/skin parameter development and residual stress
- Design of experiments and variance component analysis for AM qualification
- In-situ monitoring, signal calibration and closed-loop control
- Multi-laser stitching and overlap zone qualification
- Digital twins and transfer learning for process development
- Qualification and certification frameworks for critical AM parts