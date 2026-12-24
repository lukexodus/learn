## Lack of Fusion, Keyhole Porosity and Balling


### Overview

In Laser Powder Bed Fusion of metals (PBF-LB/M, also called Selective Laser Melting), three of the most common process-induced defects are **lack of fusion (LOF)**, **keyhole porosity**, and **balling**. They arise from different physical mechanisms and sit in different corners of the process window. Together they bound the region in which dense, smooth, stable tracks can be produced:

- **Lack of fusion:** Regions of powder or previously solidified material that were never fully melted or bonded. Voids are typically irregular, elongated, and sometimes contain partially melted particles.
- **Keyhole porosity:** Round (near-spherical) pores formed when an unstable vapour cavity collapses and traps gas or vapour in the pool.
- **Balling:** Breakup of an elongated liquid track into a row of spheres, producing discontinuous, beaded tracks and rough layers that can seed lack of fusion in subsequent layers.

Because the same four primary inputs (power $P$, speed $v$, hatch spacing $h$, layer thickness $t$) govern all three, a parameter change that cures one often triggers another. A process window is therefore best understood as the region between the "too little energy or unstable track" boundary and the "too much power density" boundary.

Refreshers used throughout:

- **Melt pool width $W$ and depth $D$** are the maximum track width and the penetration below the powder surface in a transverse cross-section.
- **Melt pool regimes:** conduction mode (shallow, bowl-shaped pool with a nearly flat surface), transition mode (shallow fluctuating vapour depression), and keyhole mode (deep, narrow vapour cavity sustained by recoil pressure, with multiple reflections raising absorptivity).
- **Relative density** is the measured density of the part divided by the density of the fully dense alloy.

### Defect Comparison

| Feature | Lack of fusion | Keyhole porosity | Balling |
| --- | --- | --- | --- |
| Typical shape | Irregular, elongated, flat or crack-like; often in the plane of a layer or between tracks | Round or near-spherical; often at the bottom of the melt pool | Spherical beads along the track; discontinuous track |
| Typical size | From tens of micrometres to millimetres | Typically tens of micrometres [Unverified: varies with regime and alloy] | Bead size comparable to track width |
| Typical contents | Unmelted or partially melted powder, gas | Metal vapour, shielding gas | Not a pore itself; a surface and track defect |
| Dominant cause | Insufficient melt depth or overlap | Cavity collapse at high power density or unstable keyhole | Plateau–Rayleigh-type instability of the liquid track, poor wetting |
| Parameter region | Low energy input, high speed, large $h$ or $t$ | High $P$, low $v$ | High $v$ (long, narrow track), oxygen contamination, low energy |
| Effect on properties | Strong reduction in fatigue life and ductility | Reduces density; generally less harmful than LOF per unit volume [Inference] | Roughness; bead obstructs recoating; seeds LOF in the next layer |

### Lack of Fusion

#### Mechanism

Lack of fusion occurs when the melt pool does not reach far enough, in width or depth, to fuse with the neighbouring track or the layer below. The tracks are modelled as half-ellipses of width $W$ and depth $D$ (measured from the powder surface). The valley between two adjacent tracks must be remelted by the next pass. For full fusion, the geometric overlap condition is

$$\left(\frac{h}{W}\right)^2 + \left(\frac{t}{D}\right)^2 \le 1$$

This form follows Tang, Pistorius, and Beuth (2017) [Unverified: confirm the exact definition of $D$ and any additional margin factor before use]. It shows that LOF can arise from either direction:

- **Lateral:** hatch spacing too large for the track width ($h/W$ too high), leaving an unmelted channel between tracks.
- **Vertical:** layer thickness too large for the penetration ($t/D$ too high), so the new layer does not fuse to the one below.
- **Combined:** both ratios individually below one, but the sum of squares exceeding one.

#### Contributing factors

- **Low energy input or insufficient melt depth:** low power, high speed, or low absorptivity (for example aluminium alloys and copper at infrared wavelengths).
- **Large hatch spacing or layer thickness** relative to measured melt pool size.
- **Effective layer thicker than nominal:** the actual deposited powder layer can exceed the platform increment, particularly in the first layers or after recoater-induced bed disturbances. Powder packing is typically only about 50 to 60% of solid density.
- **Balling and rough surfaces** that leave beads or depressions the next layer cannot fully remelt.
- **Spatter and denudation:** large spatter particles landing on the bed, and powder removed near the track, create thickness variation.
- **Plume attenuation and gas flow:** a condensate plume between laser and bed reduces the delivered power, and gas flow differences across the plate produce position-dependent LOF.
- **Seams and strategy boundaries:** inadequate overlap at stripe or island boundaries, or at contour–hatch interfaces (see below).
- **Powder condition:** poor flowability, humidity, excessive fines, or oxide layers that impede wetting.
- **Machine drift:** reduced delivered laser power (for example contaminated optics), defocus, or scanner calibration errors, including multi-laser stitching misalignment.

#### Morphology and detection

- **In micrographs:** irregular voids with sharp corners, often aligned between tracks or layers, sometimes with visible unmelted particles inside.
- **Orientation:** typically elongated in the build plane (perpendicular to the build direction), which makes them especially detrimental to fatigue and to tensile loading in the build direction.
- **Detection:** metallography, X-ray computed tomography (CT) with sufficient resolution for the defect size, ultrasonic methods, and in-situ monitoring (melt pool imaging and photodiodes). Archimedes density can miss localized LOF clusters and small-volume defects.

#### Mitigation

- Increase absorbed energy: raise $P$, lower $v$, or use a wavelength with higher absorptivity for the alloy.
- Reduce hatch spacing and layer thickness in line with measured $W$ and $D$ using the overlap criterion above.
- Offset stripe and island grids between layers, and increase seam overlap.
- Reduce the contour–hatch gap so that contour and hatch tracks overlap.
- Manage gas flow and spatter, keep optics clean, and verify delivered power and focus.
- Ensure powder quality and handle it to minimize moisture pick-up.
- Apply post-build **hot isostatic pressing (HIP)** to close internal voids, noting that surface-connected pores do not close and that HIP does not cure every defect, particularly those containing trapped gas that re-expands on subsequent heat treatment [Inference: effectiveness depends on defect type, size, and connectivity].

### Keyhole Porosity

#### Mechanism

At high power density, the surface temperature exceeds the boiling point and recoil pressure from evaporation depresses the liquid surface into a deep, narrow cavity (the keyhole). Multiple reflections of the beam inside the cavity raise absorptivity sharply, deepening the cavity further. This positive feedback makes the transition from conduction to keyhole abrupt.

A commonly used (Anisimov-type) form for recoil pressure is

$$p_r \approx 0.54\,p_0\exp\!\left[\frac{\Delta H_v\,(T - T_b)}{R_g\,T\,T_b}\right]$$

where $p_0$ is ambient pressure, $\Delta H_v$ the molar enthalpy of vaporization, $R_g$ the gas constant, $T$ the surface temperature, and $T_b$ the boiling temperature. Pressure rises exponentially with temperature, so small increases in surface temperature near the threshold produce large changes in cavity depth.

The cavity is not static. High-speed X-ray imaging studies (Cunningham et al., 2019; Zhao et al., 2020; Martin et al., 2019) report several routes to pore formation [Unverified: confirm which mechanisms each study reports]:

- **Cavity collapse near the bottom:** fluid flow pinches the cavity, trapping a vapour bubble that may be carried toward the pool boundary and frozen in by the advancing solidification front.
- **Instability at the moving keyhole tip:** fluctuations at the front or bottom of the cavity release bubbles.
- **Bubble entrainment from the cavity wall** by melt flow.
- **Rear-wall bulging** that closes the cavity.
- **Scan start and end:** at the start, the laser dwells while the cavity forms. At the end, the cavity collapses when the laser turns off. Both locations have a higher pore probability [Inference: consistent with reports of vector-end pores; magnitude is machine- and strategy-dependent].
- **Turnarounds:** deceleration raises local linear energy density, $E_l(x) = P/v(x)$, which can drive a locally transitional track into keyhole mode.

#### Contributing factors

- High power or low speed, so that the power density at the surface and the normalized enthalpy exceed the keyhole threshold.
- Small spot size or tight focus (higher intensity at the same power).
- Alloys with low thermal conductivity (heat accumulates) or with volatile elements.
- Heat accumulation from short vectors, short interlayer times, or small cross-sections.
- Absorptivity feedback in alloys that couple strongly once a depression forms.
- Overlapping tracks and remelting that repeatedly cycle the same region.

**Prediction metric:** Normalized enthalpy is widely used to indicate keyhole onset:

$$\frac{\Delta H}{h_s} = \frac{A\,P}{\pi\,\rho\,h_s\sqrt{\alpha\,v\,\sigma^{3}}}$$

where $A$ is absorptivity, $\rho$ density, $h_s$ the enthalpy at melting per unit mass, $\alpha$ thermal diffusivity, $v$ scan speed, and $\sigma$ the beam radius. Prefactor conventions and the definitions of $h_s$ and $\sigma$ differ among sources (Hann et al., 2011; King et al., 2014), and published keyhole thresholds differ between welding-derived and PBF-derived values [Unverified: confirm the exact form and threshold in the specific source before applying a numerical cut-off].

A depth-to-width ratio $D/W$ above about 0.8 to 1 is often cited as keyhole-like, and a value below about 0.5 as conduction-like [Unverified: thresholds vary by source and definition].

#### Morphology and detection

- **Shape:** round or near-spherical pores, typically tens of micrometres in diameter, often located near the bottom of the melt pool (visible in cross-section as a row of pores at pool-boundary depth) [Unverified: size ranges vary by alloy and parameters].
- **Distribution:** frequently clustered at scan starts, ends, turnarounds, and stripe or island boundaries.
- **Detection:** metallography, CT, and in-situ acoustic or optical monitoring, whose signatures are studied as keyhole indicators [Unverified: reliability depends on sensor and calibration].

**Distinguishing from gas porosity:** Round pores can also originate from gas entrapped in the powder during atomization or from dissolved gas, independent of regime. Powder-origin gas pores tend to be spread more uniformly and may be present in the feedstock when sectioned [Inference].

#### Mitigation

- Reduce power or increase speed to lower normalized enthalpy, moving toward conduction or stable transition mode.
- Increase spot size (defocus within the allowed range) to reduce intensity.
- Manage turnarounds: skywriting (laser off during acceleration and deceleration) or power ramping near vector ends [vendor-specific implementation].
- Reduce heat accumulation with longer vectors, island or stripe strategies with distributed exposure order, or added interlayer delay.
- Use contour remelting or a re-melt pass cautiously, as it can also add heat.
- Apply HIP to close subsurface pores, subject to the limitations noted above.

### Balling

#### Mechanism

Balling is the breakup of a molten track into spheres. Two related mechanisms are commonly described:

1. **Plateau–Rayleigh capillary instability:** A long liquid cylinder is unstable when its length $L$ exceeds roughly $\pi$ times its diameter $D_c$. Surface tension then drives the cylinder to break into droplets to reduce surface area. For a moving melt track at high speed, the pool becomes elongated and narrow, increasing $L/D_c$. A commonly cited criterion is

$$\frac{L}{D_c} > \pi$$

This is a simplified criterion. Real melt tracks are supported by a substrate, so the limit is modified by contact angle and substrate wetting, and Marangoni flow and recoil also act [Inference].

2. **Insufficient wetting:** Poor wetting of the liquid metal on the underlying solid, often because of oxide films, contamination, or a cold substrate, makes the liquid contract into beads instead of spreading along the track. Oxygen levels in the atmosphere, oxides on the powder, and oxygen-rich layers on previous tracks all contribute.

**Marangoni flow** (surface-tension-driven convection) also affects pool shape. Surface-active elements such as oxygen and sulphur in steels can change the sign of $\partial\gamma/\partial T$ and therefore the flow direction, altering pool geometry and track stability [Inference: effect depends on alloy and composition].

#### Regimes and types

Single-track experiments over a power–speed grid (for example Yadroitsev et al., 2010) typically describe a progression with increasing speed at fixed power:

| Track appearance | Typical condition |
| --- | --- |
| Continuous, smooth, uniform track | Moderate power and speed; stable window |
| Continuous with wavy or irregular width | Higher speed; track begins to destabilize |
| Distortion or humps | Higher speed with insufficient power; unstable pool |
| Discontinuous track, droplet chains | High speed and high power with an elongated pool (capillary-driven balling) |
| Isolated beads, partial melting | Very low energy input, poor wetting |

Two types are sometimes distinguished: a **high-energy** type from a long, narrow pool at high speed and high power, and a **low-energy** type from insufficient melting and poor wetting [Inference: classification varies between authors].

#### Contributing factors

- **High scan speed** (elongated pool) with the power increased to compensate.
- **Low power** (insufficient melting, poor wetting).
- **Oxygen and moisture:** high oxygen in the atmosphere or powder, humidity, and oxide films.
- **Thick powder layers or poor spreading:** thin powder over a rough surface or an uneven layer.
- **Previous layer roughness:** beads that protrude can disturb the recoater, create shadowing, and produce wavy layers.
- **Powder properties:** very fine powder with high surface area and oxide content can aggravate balling [Inference].
- **Spatter and denudation:** these can leave areas of the bed with insufficient powder, causing local bead formation.

#### Consequences

- Rough top surface and wavy track edges.
- Protruding beads that collide with the recoater blade, causing streaking, recoater damage, or build failure.
- Voids beneath beads in the next layer, which seed lack of fusion and reduce density.
- In extreme cases, build stoppage.

#### Mitigation

- Reduce scan speed or raise power moderately, while avoiding the keyhole regime.
- Keep the track in the stable window determined from single-track experiments.
- Improve atmosphere purity (low oxygen), dry the powder, and use fresh or properly handled powder.
- Use thinner layers or adjust layer thickness for adequate wetting.
- Use laser re-melting or optimized contour settings to smooth the surface where appropriate, accepting the added heat input and time.
- Adjust spot size or focus offset to widen the pool.

### Process Window Interplay

The three defects occupy different regions on a power–speed map at fixed spot size, hatch spacing, and layer thickness. Their boundaries are curved and material-, spot-size-, and machine-specific.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 440" width="640" height="440" role="img" aria-label="(svg_diagram) Defect regions in a power-speed process map">
<title>(svg_diagram) Defect Regions in a Power–Speed Process Map (schematic)</title>
<rect width="640" height="440" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">(svg_diagram) Defect Regions in a Power–Speed Process Map (schematic)</text>
<polygon points="70,340 600,340 600,235 400,255 250,285 130,315" fill="#f6d5d5" />
<polygon points="130,315 250,285 400,255 600,235 600,150 400,150 250,200 130,260 100,290" fill="#d5ecd5" />
<polygon points="70,340 130,315 100,290 70,300" fill="#f6d5d5" />
<polygon points="70,300 100,290 130,260 250,200 400,150 600,150 600,50 70,50" fill="#f7e3b8" />
<polygon points="400,150 600,150 600,100 400,115" fill="#e6d3ee" />
<polyline points="130,315 250,285 400,255 600,235" fill="none" stroke="#444444" stroke-width="1.5" />
<polyline points="100,290 130,260 250,200 400,150 600,150" fill="none" stroke="#444444" stroke-width="1.5" />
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
<text x="200" y="110">Keyhole porosity</text>
<text x="200" y="126" font-size="11">(high P, low v)</text>
<text x="400" y="215">Dense, stable window</text>
<text x="400" y="310">Lack of fusion</text>
<text x="400" y="326" font-size="11">(low energy, high v)</text>
<text x="500" y="128" font-size="11">Balling</text>
<text x="500" y="141" font-size="11">(high v, elongated pool)</text>
</g>
<text x="335" y="408" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Boundaries are gradual, curved, and material-, spot-size-, hatch-, and layer-specific; illustrative only.</text>
<text x="335" y="424" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Balling can also occur at low energy with poor wetting, and LOF can occur from overlap errors inside the window.</text>
</svg>

Notes on interpreting the map:

- The **lower boundary** of the stable window is set by LOF (insufficient penetration or overlap), and is strongly influenced by hatch spacing and layer thickness through the overlap criterion.
- The **upper boundary** is set by keyhole onset, which depends on power density and spot size.
- The **high-speed boundary** is limited by balling, where tracks destabilize regardless of the energy per unit length.
- A window defined from single tracks does not by itself guarantee dense parts, because hatch overlap, layer fusion, strategy seams, and position on the plate also determine LOF.

### Defect Formation Pathways (Mermaid)

```mermaid
flowchart TD
    IN["Process inputs: P, v, h, t, spot size, atmosphere, powder"] --> MP["Melt pool: width W, depth D, regime, stability"]
    MP --> Q1{"Overlap satisfied? (h/W)^2 + (t/D)^2 <= 1"}
    Q1 -->|"no"| LOF["Lack of fusion: irregular voids between tracks or layers"]
    MP --> Q2{"Cavity formed and stable?"}
    Q2 -->|"cavity collapses"| KP["Keyhole porosity: round pores at pool bottom"]
    MP --> Q3{"Track length / diameter > pi, or poor wetting?"}
    Q3 -->|"yes"| BAL["Balling: bead chains and rough track"]
    BAL --> RC["Rough layer disturbs recoating"]
    RC --> LOF
    Q1 -->|"yes"| OK["Dense track fusion"]
    Q2 -->|"stable or no cavity"| OK
    Q3 -->|"no"| OK
```

### Worked Example: Overlap Check and Defect Classification

A single-track study on a 316L-like alloy gives, for one parameter set, a track width $W = 0.13$ mm and a depth $D = 0.09$ mm (hypothetical values for demonstration). Four candidate hatch and layer combinations are compared:

| $h$ (mm) | $t$ (mm) | $(h/W)^2$ | $(t/D)^2$ | Sum | Prediction |
| --- | --- | --- | --- | --- | --- |
| 0.08 | 0.06 | 0.379 | 0.444 | 0.82 | Fused |
| 0.12 | 0.04 | 0.852 | 0.198 | 1.05 | Lack of fusion expected |
| 0.11 | 0.03 | 0.716 | 0.111 | 0.83 | Fused |
| 0.11 | 0.06 | 0.716 | 0.444 | 1.16 | Lack of fusion expected |

The second and fourth rows exceed unity. In the second row, the hatch spacing is too large relative to the track width. In the fourth row, the layer thickness is too large relative to the depth.

**Example:**

```python
import math

def overlap_sum(h, t, W, D):
    """(h/W)^2 + (t/D)^2; values above 1 predict lack of fusion in the simple half-ellipse model."""
    return (h / W) ** 2 + (t / D) ** 2

def plateau_rayleigh_ratio(L, Dc):
    """Track length-to-diameter ratio; values above pi indicate capillary instability."""
    return L / Dc

def depth_to_width_class(D, W, lo=0.5, hi=1.0):
    """Placeholder thresholds only; confirm in your source or with your own data."""
    r = D / W
    if r < lo:
        return "conduction-like"
    if r < hi:
        return "transition-like"
    return "keyhole-like"

def recoil_pressure(T, Tb=3086.0, dHv=3.4e5 * 0.0558, p0=101325.0, Rg=8.314):
    """Anisimov-type recoil pressure (Pa); dHv = molar enthalpy (J/mol), here illustrative for iron."""
    return 0.54 * p0 * math.exp(dHv * (T - Tb) / (Rg * T * Tb))

W, D = 0.13, 0.09
print("Overlap check (W = 0.13 mm, D = 0.09 mm)")
for h, t in [(0.08, 0.06), (0.12, 0.04), (0.11, 0.03), (0.11, 0.06)]:
    s = overlap_sum(h, t, W, D)
    print(f"h={h:.2f}, t={t:.2f}: sum={s:.2f} -> {'fused' if s <= 1 else 'LOF expected'}")

print()
print("Regime from depth-to-width ratio (placeholder thresholds)")
for D2, W2 in [(0.05, 0.14), (0.09, 0.13), (0.20, 0.12)]:
    print(f"D={D2:.2f}, W={W2:.2f}: D/W={D2 / W2:.2f} -> {depth_to_width_class(D2, W2)}")

print()
print("Balling check for a long narrow track")
for L, Dc in [(0.25, 0.12), (0.50, 0.12)]:
    r = plateau_rayleigh_ratio(L, Dc)
    print(f"L={L:.2f} mm, Dc={Dc:.2f} mm: L/Dc={r:.2f} -> {'unstable (balling risk)' if r > math.pi else 'stable'}")

print()
print("Recoil pressure rise above boiling (illustrative, iron-like)")
for T in (3000, 3100, 3300, 3500):
    print(f"T={T} K: p_r={recoil_pressure(T):.2e} Pa")
```

**Output:**



```
Overlap check (W = 0.13 mm, D = 0.09 mm)
h=0.08, t=0.06: sum=0.82 -> fused
h=0.12, t=0.04: sum=1.05 -> LOF expected
h=0.11, t=0.03: sum=0.83 -> fused
h=0.11, t=0.06: sum=1.16 -> LOF expected

Regime from depth-to-width ratio (placeholder thresholds)
D=0.05, W=0.14: D/W=0.36 -> conduction-like
D=0.09, W=0.13: D/W=0.69 -> transition-like
D=0.20, W=0.12: D/W=1.67 -> keyhole-like

Balling check for a long narrow track
L=0.25 mm, Dc=0.12 mm: L/Dc=2.08 -> stable
L=0.50 mm, Dc=0.12 mm: L/Dc=4.17 -> unstable (balling risk)

Recoil pressure rise above boiling (illustrative, iron-like)
T=3000 K: p_r=...
```

The recoil-pressure line values depend on the property inputs used and are shown here only to illustrate the exponential rise. When running the script, the printed values will follow from the formula and inputs, and they are a first-order scaling illustration, not a validated model [Inference]. The $W$ and $D$ values and the thresholds in `depth_to_width_class` are hypothetical or placeholder values and must be replaced by measurements and sourced thresholds.

### Distinguishing Defects in Practice

| Observation | Likely defect | Confirmation |
| --- | --- | --- |
| Irregular voids between tracks or layers, unmelted particles inside | Lack of fusion | Cross-section, CT; check overlap criterion |
| Round pores along the bottom of melt pools | Keyhole porosity | Cross-section showing pool boundaries; check $D/W$ and normalized enthalpy |
| Round pores clustered at vector ends or turnarounds | Keyhole pores from local $P/v(x)$ rise | CT with scan-path overlay; adjust skywriting or power ramp |
| Beaded, discontinuous single tracks | Balling | Single-track top view |
| Recoater streaks or collisions, raised beads | Balling or spatter-induced bumps | Layer-wise imaging, inspection of recoater |
| Round pores spread through feedstock-like distribution | Gas porosity from powder | Feedstock sectioning, density of powder particles |
| Low density, but no clear pore type | Mixed LOF and keyhole | CT with pore shape statistics (sphericity) |

**Sphericity as a discriminator:** CT-derived pore sphericity and volume statistics are often used to separate keyhole or gas pores (high sphericity) from LOF (low sphericity, large equivalent diameter). The thresholds depend on resolution and segmentation, so they must be calibrated for each dataset [Inference].

### Parameter Development Workflow for Defect Control

1. **Characterize powder and machine:** particle size distribution, flowability, chemistry, moisture, oxygen level, delivered power, spot size, and focus.
2. **Single-track matrix:** scan tracks over a grid of $P$ and $v$ at the intended spot size and layer thickness. Record top-view quality (continuous, balled, irregular) and cross-section $W$, $D$, and shape.
3. **Define the stable band:** select tracks that are continuous, show adequate depth relative to $t$ (a ratio $D/t$ of roughly 1.5 to 2 is a cited rule of thumb [Unverified]), and lie away from the keyhole onset.
4. **Choose hatch and layer:** select $h$ from the measured $W$ and $t$ from $D$ using the overlap criterion with an added margin [Inference: margin choice is practice-dependent].
5. **Build density cubes:** vary $P$, $v$, and $h$ around the candidate set. Measure density by metallography or CT. Use Archimedes only as a screening method.
6. **Check position and strategy effects:** inspect seams, vector ends, contour–hatch interfaces, overhangs, and thin sections across the plate.
7. **Apply mitigation:** skywriting or power ramping for keyhole at turnarounds, overlap and offset for seams, atmosphere control for balling.
8. **Validate properties:** mechanical and fatigue testing in multiple orientations, because LOF is often the most damaging for fatigue and ductility.
9. **Qualify robustness:** repeat across powder lots, machine states, and build positions.

### Quantifying Porosity Impact

- **Relative density:** $\rho_{\text{rel}} = \rho_{\text{meas}}/\rho_{\text{theor}}$. A value above 99.5% is a common target for structural alloys, but the requirement depends on application [Unverified: acceptance thresholds depend on specification and standard].
- **Defect size and location matter more than total porosity:** fatigue performance is dominated by the largest, sharpest, and nearest-to-surface defects. Extreme-value statistics on CT data are commonly used to estimate the largest expected defect.
- **Murakami's $\sqrt{\text{area}}$ parameter** is one approach to relate defect size to fatigue limit [Unverified: confirm applicability and constants to AM alloys in a specific source].

### Interaction With Other Defects and Process Features

- **Spatter and denudation** reduce effective powder supply and create local LOF.
- **Cracking** (hot cracking and solidification cracking) interacts with LOF, since voids and sharp pores are crack initiation sites.
- **Residual stress and distortion** can disturb recoating and create powder thickness variations that cause LOF.
- **Contour and skin parameters:** a gap between contour and hatch leaves sub-surface LOF just inside the edge. Excess overlap there causes overheating and keyhole-type pores.
- **Down-skin regions:** low conductivity of powder beneath can cause dross and local overheating, with associated pores.

**Key Points:**

- Lack of fusion, keyhole porosity, and balling arise from different mechanisms: insufficient overlap or penetration, unstable vapour-cavity collapse, and capillary or wetting instability of the liquid track, respectively.
- The simple geometric criterion $(h/W)^2+(t/D)^2\le1$ shows that lack of fusion depends separately on lateral overlap and vertical penetration, so it cannot be inferred from energy density alone.
- Keyhole porosity is associated with high power density and cavity instability. Recoil pressure rises exponentially with temperature, and absorptivity feedback makes the transition abrupt. Pores are usually round and cluster at vector starts, ends, and turnarounds.
- Balling arises when an elongated pool exceeds the Plateau–Rayleigh limit ($L/D_c \gtrsim \pi$) or wets poorly because of oxidation or low energy. It roughens the layer and can seed lack of fusion.
- The stable process window is bounded below by lack of fusion, above by keyhole onset, and at high speed by balling. Single-track windows must be confirmed by hatch, layer, strategy, and plate-position effects.
- Lack of fusion voids are usually the most harmful for fatigue and ductility because they are large, irregular, and planar.
- Identification uses cross-sections, CT with shape statistics, single-track top views, and in-situ monitoring.
- Mitigations include adjusting energy relative to the overlap criterion, power-density control, turnaround management, atmosphere and powder control, seam overlap and offset, and HIP for internal voids where appropriate.

**Conclusion:**

Lack of fusion, keyhole porosity, and balling define the edges of the PBF-LB/M process window. Lack of fusion reflects insufficient melt depth or overlap, keyhole porosity reflects excess power density and cavity collapse, and balling reflects an unstable or poorly wetting liquid track. Because each has a distinct morphology, location, and cause, diagnosis from cross-sections and CT is a reliable guide to which direction to move the parameters. Robust parameter development combines single-track experiments, physics-based criteria for overlap and regime, strategy and turnaround control, and direct density and property validation across the build plate and powder lots.

**References (compiled from recall; confirm bibliographic details before citing) [Unverified]:**

- Rayleigh, Lord (1878). On the instability of jets. *Proceedings of the London Mathematical Society*.
- Yadroitsev, I., Gusarov, A., Yadroitsava, I., & Smurov, I. (2010). Single track formation in selective laser melting of metal powders. *Journal of Materials Processing Technology*.
- Gu, D., & Shen, Y. (2009). Balling phenomena in direct laser sintering of stainless steel powder: Metallurgical mechanisms and control methods. *Materials & Design*.
- King, W. E., Barth, H. D., Castillo, V. M., et al. (2014). Observation of keyhole-mode laser melting in laser powder-bed fusion additive manufacturing. *Journal of Materials Processing Technology*.
- Hann, D. B., Iammi, J., & Folkes, J. (2011). A simple methodology for predicting laser-weld properties from material and laser parameters. *Journal of Physics D: Applied Physics*.
- Khairallah, S. A., Anderson, A. T., Rubenchik, A., & King, W. E. (2016). Laser powder-bed fusion additive manufacturing: Physics of complex melt flow and formation mechanisms of pores, spatter, and denudation zones. *Acta Materialia*.
- Tang, M., Pistorius, P. C., & Beuth, J. L. (2017). Prediction of lack-of-fusion porosity for powder bed fusion. *Additive Manufacturing*.
- Cunningham, R., Zhao, C., Parab, N., et al. (2019). Keyhole threshold and morphology in laser melting revealed by ultrahigh-speed x-ray imaging. *Science*.
- Martin, A. A., Calta, N. P., Khairallah, S. A., et al. (2019). Dynamics of pore formation during laser powder bed fusion additive manufacturing. *Nature Communications*.
- Zhao, C., Parab, N. D., Li, X., et al. (2020). Critical instability at moving keyhole tip generates porosity in laser melting. *Science*.
- Scipioni Bertoli, U., Wolfer, A. J., Matthews, M. J., Delplanque, J.-P. R., & Schoenung, J. M. (2017). On the limitations of Volumetric Energy Density as a design parameter for Selective Laser Melting. *Materials & Design*.
- Murakami, Y. (2002). *Metal Fatigue: Effects of Small Defects and Nonmetallic Inclusions*. Elsevier.

**Related Topics:**

- Melt pool regimes and normalized enthalpy process maps
- Single-track experiments and cross-section analysis
- Overlap criteria and lack-of-fusion porosity models
- Spatter, denudation, and shielding gas flow design
- Scan strategies, skywriting, and turnaround control
- Powder characteristics, oxygen pick-up, and moisture control
- Hot cracking and residual stress in powder bed fusion
- X-ray computed tomography for pore characterization and sphericity analysis
- In-situ monitoring: photodiodes, acoustic sensing, melt pool imaging
- Hot isostatic pressing and post-process densification
- Fatigue behaviour and defect-size-based life prediction