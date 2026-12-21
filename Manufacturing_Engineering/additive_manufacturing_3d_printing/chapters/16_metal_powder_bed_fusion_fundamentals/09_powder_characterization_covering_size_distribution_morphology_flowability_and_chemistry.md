## Powder Characterization Covering Size Distribution, Morphology, Flowability and Chemistry


### Overview

In metal powder bed fusion (PBF), the feedstock is the raw material of every layer. In laser powder bed fusion (L-PBF, also PBF-LB/M) a laser melts the powder under inert gas. In electron beam powder bed fusion (EB-PBF, also PBF-EB/M) an electron beam melts it under vacuum. **Powder characterization** is the set of measurements that describe what the powder is (chemistry, phases, internal structure) and how it behaves (size, shape, density, flow, spreading, moisture, reactivity).

Powder properties influence the process in four ways:

- **Spreading:** size distribution, shape, cohesion, and moisture decide whether a uniform, dense layer can be recoated.
- **Energy coupling:** surface oxide, particle size, and packing change how much laser or beam energy the bed absorbs and how heat conducts through it.
- **Part chemistry:** impurities and interstitials (oxygen, nitrogen, hydrogen, carbon) carry into the part and can degrade ductility and fatigue life.
- **Defect formation:** hollow particles, oversize particles, and contaminants can leave pores, lack-of-fusion flaws, and inclusions.

**Key Points**

- Characterize **incoming lots** against a specification and **reused powder** over its life, because properties drift with reuse.
- No single test predicts spreading performance. Qualification combines size, morphology, density, flow, and chemistry data.
- Laser diffraction reports **volume-weighted** distributions, while image analysis often reports **number-weighted** ones. The two are not directly interchangeable.
- Interstitial elements (O, N, H) are usually measured by inert gas fusion. Bulk composition is measured by ICP or spark/arc optical emission techniques.
- Flow tests that work for coarse powders (Hall funnel) can fail for fine, cohesive AM powders, so Carney funnels, dynamic rheometry, and spreading tests are common additions.
- Standard references include ISO/ASTM 52907 (feedstock characterization for metal AM) and ASTM F3049 (guide to characterizing metal powders for AM). Verify current editions and applicability.

### Why Each Property Matters

| Property | Primary influence on the process | Typical consequence of a deviation |
| --- | --- | --- |
| Particle size distribution (PSD) | Spreadability, packing density, melt stability, surface finish | Streaks, short feeds, lack of fusion, rough surfaces |
| Fines fraction | Cohesion, flow, oxygen pickup, spatter and fume behavior | Poor flow, agglomeration, higher oxygen |
| Coarse tail (oversize) | Layer-thickness compatibility | Scratches, blade damage, unmelted particles |
| Morphology (sphericity, satellites) | Flow, packing, bed uniformity | Low bed density, patchy layers |
| Internal porosity | Retained gas pores in parts | Porosity that may survive hot isostatic pressing (HIP) |
| Apparent and tap density | Packing potential, dose volume | Layer shrinkage variation, poor reproducibility |
| Flowability | Dosing and recoating | Dose variation, defects in layers |
| Chemistry and interstitials | Mechanical properties, specification compliance | Reduced ductility, failed certification |
| Moisture and surface chemistry | Cohesion, porosity, hydrogen pickup | Agglomeration, gas porosity, hydrogen embrittlement |
| Absorptivity and thermal conductivity | Melt pool size and stability | Process window shifts |

### Sampling and Sample Preparation

Every measurement is only as good as the sample it was made on. Powders **segregate** by size and density during pouring, transport, and vibration, so a grab sample from the top of a container is rarely representative.

1. **Obtain a representative lot sample** according to a recognized sampling practice (for example, ASTM B215 or ISO 3954 for metal powders). Take increments from several locations and depths.
2. **Reduce the sample with a rotary micro-riffler or spinning riffler**, which divides the powder into statistically equivalent sub-samples. Avoid cone-and-quarter splitting, which is prone to bias.
3. **Dry and condition the sample** consistently before tests sensitive to moisture (flow, density), following the supplier's or laboratory's written procedure. Aluminum and other moisture-sensitive powders need controlled handling.
4. **Handle under inert gas or controlled atmosphere** for reactive alloys when the test could be affected by oxidation.
5. **Record lot number, sampling location, date, ambient humidity, and temperature.**
6. **Repeat measurements** (commonly at least three) and report mean and standard deviation. Single measurements of non-uniform powders are weak evidence.

### Particle Size Distribution

#### Metrics

A PSD is described by cumulative percentiles. The notation $D_x$ means that $x$ percent of the particles (by the chosen weighting) are smaller than this diameter.

- $D_{10}$: the fines end of the distribution.
- $D_{50}$: the median.
- $D_{90}$: the coarse end of the distribution.

The width of the distribution is summarized by the **span**:

$$\mathrm{Span} = \frac{D_{90} - D_{10}}{D_{50}}$$

Mean diameters are defined from the particle counts $n_i$ and diameters $d_i$ in size classes:

$$D[3,2] = \frac{\sum n_i d_i^3}{\sum n_i d_i^2} \qquad D[4,3] = \frac{\sum n_i d_i^4}{\sum n_i d_i^3}$$

$D[3,2]$ is the surface-area-weighted (Sauter) mean and is the relevant mean for surface-controlled phenomena such as oxidation and moisture adsorption. $D[4,3]$ is the volume-weighted mean and is the quantity usually reported alongside laser diffraction.

For spherical particles of density $\rho$, the mass-specific surface area is approximately

$$S_m = \frac{6}{\rho\,D[3,2]}$$

**Example**

For 316L ($\rho \approx 7990\ \mathrm{kg/m^3}$) with $D[3,2] = 28\ \mu m$:

$$S_m = \frac{6}{7990 \times 28\times10^{-6}} \approx 26.8\ \mathrm{m^2/kg} \approx 0.027\ \mathrm{m^2/g}$$

Surface areas this low are usually measured by krypton gas adsorption (BET method) because nitrogen adsorption is not sensitive enough. Real powders have rough surfaces and satellites, so measured values exceed the smooth-sphere estimate.

#### Weighting Matters

The same powder gives different $D_{50}$ values depending on whether particles are counted or weighted by volume. A few large particles account for much of the volume, while a large number of fines can account for a small fraction of mass.

- **Volume-weighted** (laser diffraction, sieving by mass): sensitive to the coarse tail.
- **Number-weighted** (image analysis, SEM counting): sensitive to fines and satellites.
- Always report the weighting, the method, and the dispersion conditions together with percentile values.

#### Measurement Methods

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Laser diffraction (ISO 13320, ASTM B822) | Scattering angle pattern converted to a volume distribution | Fast, repeatable, wide dynamic range | Assumes spherical particles; needs optical constants for Mie theory; dispersion-sensitive; poor shape information |
| Dynamic image analysis (ISO 13322-2) | Particles in free fall or flow imaged; size and shape computed per particle | Gives size and shape together; detects oversize particles | Sensitivity depends on resolution; fines can be missed |
| Static image analysis / microscopy (ISO 13322-1) | Particles on a slide imaged and measured | Direct visual evidence of satellites and agglomerates | Small statistics; operator and preparation effects |
| Sieve analysis (ASTM B214, ISO 4497) | Mechanical separation by aperture | Simple; gives mass fractions; can quantify oversize | Poor resolution below about 20 µm; fine powders blind or agglomerate on meshes; needs calibrated sieves |
| Coulter / electrical sensing zone | Volume of particle displaces electrolyte | Direct volume measurement | Requires suspension in electrolyte; less common for reactive metals |
| SEM image analysis | High-resolution images of particles and cross-sections | Fine detail of morphology and internal pores | Low throughput |

Practical notes on laser diffraction:

- **Dry dispersion** (compressed-air disperser) avoids contact with liquid, which is helpful for reactive metals, but dispersion pressure must be chosen so agglomerates break up without fracturing particles. Soft or ductile powders (for example, aluminum) can deform at high pressure.
- **Wet dispersion** in a suitable liquid with a dispersant and ultrasound can give better deagglomeration but may be unsuitable for water-reactive powders.
- **Optical model:** the Fraunhofer approximation is simpler, while the Mie model requires the complex refractive index of the metal. Differences matter most for the fine end of the distribution [qualitative guidance; method-dependent].
- Laser diffraction can mask a few large particles that matter for layer-thickness compatibility. Use sieving or dynamic image analysis to quantify oversize content.

#### Typical Size Windows

These windows are approximate and vary by supplier, alloy, and machine.

| Process | Typical nominal range | Typical layer thickness |
| --- | --- | --- |
| L-PBF (fine) | 10–45 µm | 20–40 µm |
| L-PBF (standard) | 15–45 µm or 20–63 µm | 30–60 µm |
| EB-PBF | 45–106 µm | 50–100 µm |
| Directed energy deposition (for comparison) | 45–150 µm | not layer-limited in the same way |

A widely used rule of thumb ties the layer thickness $t$ to the coarse tail:

$$t \gtrsim 2\,D_{90}$$

This is a guideline that varies with recoater type and powder, so qualified process settings take precedence. When layers are only slightly thicker than the largest particles, those particles wedge under the recoater, drag, and leave defects.

**Example**

The following script computes percentiles, span, density ratios, and flow indices from tabulated data. It interpolates between size-class edges, so it is a coarse approximation of a real instrument result.

```python
import numpy as np

# Cumulative volume distribution from size classes (upper edge in um)
edges = np.array([10, 15, 20, 25, 30, 35, 40, 45, 50, 63], dtype=float)
vol_pct = np.array([1, 4, 12, 20, 24, 18, 11, 6, 3, 1], dtype=float)
cum = np.cumsum(vol_pct)               # cumulative % undersize

def dx(p):
    return float(np.interp(p, cum, edges))

d10, d50, d90 = dx(10), dx(50), dx(90)
span = (d90 - d10) / d50
fines = float(np.interp(15, edges, cum))      # % below 15 um
oversize = 100.0 - float(np.interp(45, edges, cum))   # % above 45 um

print(f"D10 = {d10:.2f} um")
print(f"D50 = {d50:.2f} um")
print(f"D90 = {d90:.2f} um")
print(f"Span = {span:.2f}")
print(f"Fines (<15 um) = {fines:.1f} %")
print(f"Oversize (>45 um) = {oversize:.1f} %")

# Density-based flow indices
rho_app, rho_tap, rho_th = 4.20, 4.85, 7.99    # g/cm^3 (316L-type powder)
hausner = rho_tap / rho_app
carr = 100.0 * (rho_tap - rho_app) / rho_tap
print(f"Hausner ratio = {hausner:.2f}")
print(f"Carr index = {carr:.1f} %")
print(f"Apparent density = {100*rho_app/rho_th:.1f} % of theoretical")
print(f"Tap density = {100*rho_tap/rho_th:.1f} % of theoretical")
```

**Output**

```text
D10 = 17.08 um
D50 = 27.71 um
D90 = 40.00 um
Span = 0.83
Fines (<15 um) = 5.0 %
Oversize (>45 um) = 4.0 %
Hausner ratio = 1.15
Carr index = 13.4 %
Apparent density = 52.6 % of theoretical
Tap density = 60.7 % of theoretical
```

This powder fits a 15–45 µm window with a modest 4% above 45 µm. Whether 4% oversize is acceptable depends on the specification and the layer thickness in use.

### Particle Morphology

#### Shape Descriptors

Morphology is quantified from projected images of particles. ISO 9276-6 covers descriptive and quantitative representation of particle shape. Common descriptors:

| Descriptor | Definition | Ideal sphere value |
| --- | --- | --- |
| Circularity | $4\pi A / P^2$ (area $A$, perimeter $P$) | 1 |
| Aspect ratio | Minimum Feret diameter / maximum Feret diameter | 1 |
| Convexity / solidity | Particle area / convex hull area | 1 |
| Sphericity (Wadell) | Surface area of a sphere of equal volume / actual surface area | 1 |

The projected-image descriptors approximate the true three-dimensional sphericity and are the ones most instruments report.

**Example**

A particle with equivalent-area diameter 30 µm has $A = \pi (15)^2 \approx 707\ \mu m^2$. A perfect circle would have $P = 30\pi \approx 94.2\ \mu m$. If a satellite-decorated particle has a measured perimeter of 110 µm:

$$\mathrm{Circularity} = \frac{4\pi (707)}{110^2} \approx 0.73$$

A drop from 1.0 to 0.73 indicates a markedly irregular outline.

#### Common Morphological Features

| Feature | Description | Typical origin | Effect |
| --- | --- | --- | --- |
| Satellites | Small particles fused to larger ones | Gas atomization (collisions of droplets) | Interlocking, lower flow and bed density |
| Hollow particles / internal pores | Entrapped atomization gas | Gas atomization | Residual pores in parts; can persist after HIP |
| Irregular or elongated particles | Non-spherical solidification | Water atomization, crushed powder, flawed gas atomization | Poor flow, low packing |
| Splats / flakes | Flattened droplets | Droplet impact in atomization chamber | Spreading defects |
| Agglomerates | Clusters held by cohesion or sintering | Fines, moisture, long storage | Poor flow, size-measurement errors |
| Spatter particles | Ejected droplets from melting, found in recycled powder | Laser interaction | Oversize particles, oxidized surfaces |
| Fused or sintered particles | Necked particles | High-temperature exposure (EB-PBF, reuse) | Large irregular lumps |

#### Powder Production Routes

| Route | Typical morphology | Typical features | Common use |
| --- | --- | --- | --- |
| Inert gas atomization (GA) | Mostly spherical | Satellites, some hollow particles | Dominant for L-PBF |
| Plasma atomization (PA) | Highly spherical | Low satellite and low internal pore content; costlier | Ti alloys, high-quality powder |
| Plasma rotating electrode process (PREP) | Highly spherical | Typically narrow, lower-fines distribution with few satellites; coarser, lower yield in fine sizes | Reactive alloys |
| Electrode-induction melting gas atomization (EIGA) | Spherical | Crucible-free; used for reactive alloys | Ti and Ti-Al |
| Water atomization | Irregular | Higher oxygen; low cost | Limited in PBF, more common in binder jetting |
| Plasma spheroidization | Spherical (reshaped from irregular) | Can convert crushed or irregular feed | Refractory metals and some ceramics |

Product quality varies by supplier and process settings, so these are general tendencies.

#### Methods

- **SEM** (secondary-electron imaging) for satellites, surface texture, and agglomerates.
- **Dynamic image analysis** for population statistics of size and shape.
- **Metallographic cross-sections** of mounted, polished powder for internal porosity, microstructure, and shell/core structure.
- **X-ray micro-computed tomography (µCT)** for three-dimensional internal porosity counts and sizes. Resolution limits apply for fine powders.
- **EBSD** (electron backscatter diffraction) on cross-sections for grain structure and phase identification.

### Density and Porosity

Several densities are used, and each answers a different question.

| Density | Definition | Standard method (examples) | Use |
| --- | --- | --- | --- |
| Apparent (bulk) density | Mass per unit volume of loosely poured powder | ASTM B212 (Hall funnel), B417 (Carney funnel) | Dosing, packing potential |
| Tap density | Density after mechanical tapping to constant volume | ASTM B527, ISO 3953 | Maximum packing under vibration |
| Skeletal density | Mass / volume excluding open pores and inter-particle voids, measured by gas displacement | Helium pycnometry (ASTM B923) | Detects closed internal porosity |
| Theoretical density | Density of fully dense alloy | Reference or calculation | Normalization |

The **Hausner ratio** and **Carr compressibility index** use apparent and tap densities:

$$H_R = \frac{\rho_{tap}}{\rho_{app}} \qquad C = 100\,\frac{\rho_{tap}-\rho_{app}}{\rho_{tap}}$$

The **closed (internal) porosity fraction** can be estimated from skeletal density:

$$\varphi_{closed} \approx 1 - \frac{\rho_{skeletal}}{\rho_{theoretical}}$$

**Example**

A powder with a measured helium skeletal density of 7.93 g/cm³ against a theoretical 7.99 g/cm³ has $\varphi_{closed} \approx 1 - 7.93/7.99 \approx 0.75\%$ closed porosity. Even small amounts of gas-filled porosity can matter, because entrapped argon does not dissolve in the metal and can re-expand during later heat treatment [behavior depends on alloy and thermal history].

Typical apparent densities for spherical metal powders are around 40–60% of theoretical density, with tap densities some points higher. Values depend strongly on PSD, morphology, and moisture.

### Flowability

**Flowability** describes how readily a powder flows under gravity or applied stress. Because no single number covers all flow regimes, several tests are used.

#### Static and Index Tests

| Test | Description | Notes |
| --- | --- | --- |
| Hall flow (ASTM B213) | Time for a fixed mass (typically 50 g) to pass through a calibrated funnel with a 2.54 mm orifice | Fine, cohesive powders often fail to flow through the Hall funnel |
| Carney flow (ASTM B964) | Same principle with a larger 5.08 mm orifice | Allows more AM powders to be ranked |
| Hausner ratio, Carr index | From apparent and tap density | Fast; sensitive to tapping protocol |
| Angle of repose | Slope of a poured or drained heap | Highly method-dependent |

Interpretation scales for the Hausner ratio, Carr index, and angle of repose originate in pharmaceutical powder practice. Their applicability to metal AM powders is a convention and not a validated spreading predictor [Inference].

| Flow character | Carr index (%) | Hausner ratio | Angle of repose (°) |
| --- | --- | --- | --- |
| Excellent | ≤ 10 | 1.00–1.11 | 25–30 |
| Good | 11–15 | 1.12–1.18 | 31–35 |
| Fair | 16–20 | 1.19–1.25 | 36–40 |
| Passable | 21–25 | 1.26–1.34 | 41–45 |
| Poor | 26–31 | 1.35–1.45 | 46–55 |
| Very poor | 32–37 | 1.46–1.59 | 56–65 |
| Very, very poor | > 38 | > 1.60 | > 66 |

The angle of repose from a heap of height $h$ and base radius $r$ is

$$\theta = \arctan\!\left(\frac{h}{r}\right)$$

#### Dynamic and Stress-Based Tests

| Technique | What it measures | Typical outputs |
| --- | --- | --- |
| Powder rheometer (for example, FT4-type) | Energy to move a blade through a conditioned powder bed under controlled flow | Basic flowability energy (BFE), specific energy (SE), aeration energy, conditioned bulk density, compressibility, permeability |
| Rotating drum (avalanche) analyzers | Avalanching behavior of powder in a slowly rotating drum | Avalanche angle, break energy, cohesive index |
| Shear cell (ring or annular) | Failure stress of a consolidated powder under normal load | Cohesion, angle of internal friction, flow function |
| Spreadability or layer-density test | Powder spread by an actual or analog recoater and the resulting layer imaged or weighed | Layer density, coverage, roughness, streak count |

The **flow function coefficient** from shear-cell data is defined from the major consolidation stress $\sigma_1$ and the unconfined yield strength $\sigma_c$:

$$ff_c = \frac{\sigma_1}{\sigma_c}$$

| $ff_c$ | Flow behavior |
| --- | --- |
| < 1 | Not flowing |
| 1–2 | Very cohesive |
| 2–4 | Cohesive |
| 4–10 | Easy flowing |
| > 10 | Free flowing |

**Example**

A shear-cell test at $\sigma_1 = 4.0\ \mathrm{kPa}$ gives $\sigma_c = 0.5\ \mathrm{kPa}$, so $ff_c = 8$, in the easy-flowing range. Note that the stress levels in shear cells are much higher than the very low stresses acting during recoating. Rheometer and spreading tests at low stress are often more representative of actual recoater behavior.

#### Interpreting Flow Data

- **Low energy does not automatically mean good spreading.** A powder can flow well in a funnel but still spread into a low-density layer. Where possible, validate a flow metric against spreading performance for the specific machine [Inference; empirical].
- **Fines raise cohesion** because cohesive forces scale roughly with particle size while weight scales with size cubed, so fine fractions produce a high cohesion-to-weight ratio (granular Bond number).
- **Moisture raises cohesion** through liquid bridges. Re-test after drying if flow is poor.
- **Electrostatic charging** during handling can change flow and cause adhesion to surfaces.
- **Particle shape and satellites** raise inter-particle friction and interlocking.
- **Test conditions** (humidity, temperature, vibration history, conditioning step) must be controlled and reported to compare data across labs.

### Chemistry and Surface Characterization

#### Bulk Chemical Composition

Alloy composition must remain within the limits of the applicable material specification, such as ASTM F3184 (316L), F3055 (Ni alloy 718), F2924 and F3001 (Ti-6Al-4V and ELI), or F3318 (AlSi10Mg), depending on alloy. Always confirm the current specification edition.

| Technique | Measures | Notes |
| --- | --- | --- |
| ICP-OES / ICP-MS | Major, minor, and trace metallic elements after acid digestion | Digestion of refractory or passive alloys needs care |
| Spark / arc optical emission | Metallic elements on consolidated samples | Powder must be pressed or melted into a button |
| X-ray fluorescence (XRF) | Elemental composition, mostly non-destructive | Lower sensitivity for light elements |
| Combustion / infrared absorption (ASTM E1019) | Carbon and sulfur | Used for steels and Ni alloys |
| Inert gas fusion (for example, ASTM E1409 for Ti; also for O/N/H generally) | Oxygen, nitrogen, hydrogen | Standard for interstitials |

#### Interstitials and Why They Matter

Oxygen, nitrogen, and hydrogen are the key impurity elements.

- **Ti alloys:** oxygen stabilizes the hexagonal α phase and raises strength but reduces ductility and toughness, so specifications cap it tightly. Typical specified maxima are about 0.13 wt% for ELI grades and about 0.20 wt% for standard Ti-6Al-4V [verify the current specification].
- **Aluminum alloys:** hydrogen from adsorbed moisture and hydroxides is a key porosity concern, because hydrogen has high solubility in liquid aluminum and low solubility in the solid.
- **Steels and Ni alloys:** excess oxygen forms oxide inclusions and spatter, while carbon and nitrogen control must meet specification limits.
- **Hydrogen in Ti:** pickup can cause embrittlement and is often limited to a few hundred ppm or less [specification-dependent].

#### Surface Oxide and Particle Size

Oxygen content scales with specific surface area, so fine powders carry more oxygen than coarse ones at the same oxide thickness. For a spherical particle of diameter $d$, density $\rho$, with a thin oxide shell of thickness $\delta$ and oxide density $\rho_{ox}$, the oxygen mass fraction from the shell is approximately

$$w_O \approx f_O \,\frac{6\,\delta\,\rho_{ox}}{\rho\, d}$$

where $f_O$ is the mass fraction of oxygen in the oxide.

**Example**

For Ti-6Al-4V powder ($\rho \approx 4.43$ g/cm³) with $d = 30\ \mu m$, an assumed 5 nm TiO₂ shell ($\rho_{ox} \approx 4.2$ g/cm³, $f_O \approx 0.40$):

$$w_O \approx 0.40 \times \frac{6 \times 5\times10^{-9} \times 4.2}{4.43 \times 30\times10^{-6}} \approx 3.8\times10^{-4} \approx 0.038\ \mathrm{wt\%}$$

Halving the particle diameter doubles this contribution to roughly 0.076 wt%. The oxide thickness here is an illustrative assumption. Real powders also contain dissolved oxygen in the bulk metal, so the shell model gives a surface-contribution estimate and not a total oxygen prediction.

#### Surface and Phase Analysis

| Technique | Information | Typical use |
| --- | --- | --- |
| XPS (X-ray photoelectron spectroscopy) | Surface composition and oxidation states (top few nm) | Oxide chemistry, contamination |
| AES (Auger electron spectroscopy) / ToF-SIMS | Surface and depth composition | Oxide thickness and distribution |
| EDS (energy-dispersive X-ray spectroscopy) in SEM | Local composition of particles and inclusions | Segregation, foreign particles |
| XRD (X-ray diffraction) | Crystalline phases | Phase fractions (for example, α/β in Ti, martensite/austenite in steels) |
| Metallography and EBSD | Microstructure and grain size inside particles | Rapid-solidification structure, cell/dendrite size |
| TGA / DSC | Mass change and thermal events on heating | Oxidation tendency, moisture or hydroxide loss, phase transitions |

#### Moisture and Volatiles

- **Loss on drying** or **thermogravimetric analysis** gives total volatile content.
- **Karl Fischer titration** measures water specifically, which suits small moisture levels.
- Moisture limits are supplier- and machine-specific. Keep powders sealed, with desiccant or inert gas, and monitor relative humidity in handling areas.

#### Contamination

- Foreign particles from other alloys or from handling (ceramic, polymer, tool wear) create inclusions that cannot be melted away.
- Detect by image analysis and EDS, by sieving and visual inspection, or by dedicated contamination screening such as magnet and density separation. Hot-extraction and metallographic checks on printed witness samples add confirmation.
- Use dedicated equipment per alloy family to limit cross-contamination.

### Other Properties Affecting the Process

- **Optical absorptivity:** the powder bed absorbs more laser energy than a flat polished solid of the same metal, because of multiple reflections between particles. Measurement uses integrating-sphere reflectometry at the laser wavelength [values depend on alloy, oxide state, and wavelength].
- **Effective thermal conductivity of the bed:** a loose bed in gas conducts heat poorly, typically a few tenths of W/m·K at atmospheric pressure, far below the solid metal [approximate; depends on packing, gas, and temperature].
- **Electrostatic charge:** measured by Faraday cup or charge-to-mass tests, relevant in dry, high-friction handling.
- **Magnetic or conductive behavior:** relevant to EB-PBF charging and smoke tendency, where powder conductivity and partial sintering control stability.
- **Sintering/caking tendency:** relevant to EB-PBF and high-temperature L-PBF, evaluated by heating powder and measuring cake strength.

### Powder Reuse and Aging

Unmelted powder is normally recovered, sieved, and reused. Its properties evolve with each cycle, so reused powder needs monitoring against defined limits.

| Property | Typical change with reuse | Mechanism | Monitoring method |
| --- | --- | --- | --- |
| Oxygen content | Rises (especially in Ti, Al; alloy- and atmosphere-dependent) | Heat exposure, spatter, humidity | Inert gas fusion |
| PSD | Shifts as fines are lost to fume and spatter and as agglomerates form | Spatter, sieving, selective entrainment | Laser diffraction, sieving |
| Morphology | More irregular or oversize particles | Spatter, partial fusion | Dynamic image analysis, SEM |
| Flowability | May improve initially (fines removed) or degrade (agglomeration, oxide) | Combined effects [Inference] | Rheometer, Hall/Carney |
| Moisture | Increases with exposure to humid air | Hygroscopic oxide and hydroxide layers | Karl Fischer, TGA |
| Composition | Evaporation of volatile elements (for example, Al in Ti-6Al-4V, Mg and Zn in aluminum alloys) | Melt pool vaporization | ICP, XRF |
| Hardness / microstructure | Oxide and microstructure shifts | Thermal exposure | Metallography |

Common reuse strategies include blending used powder with virgin powder to hold properties in range, tracking the number of build cycles or cumulative exposure per lot, and defining rejection limits for oxygen and PSD. These strategies must be validated for each alloy, machine, and application.

### Qualification Workflow

```mermaid
flowchart TD
    A["Receive powder lot with certificate of analysis"] --> B["Representative sampling and riffling"]
    B --> C["Chemistry: ICP or OES, O/N/H, C/S"]
    B --> D["Size: laser diffraction, sieving, image analysis"]
    B --> E["Morphology: SEM, dynamic image analysis"]
    B --> F["Density: apparent, tap, skeletal"]
    B --> G["Flow: Hall or Carney, rheometer, spreadability"]
    B --> H["Moisture: Karl Fischer or TGA"]
    C --> I{"All results within specification?"}
    D --> I
    E --> I
    F --> I
    G --> I
    H --> I
    I -- "No" --> J["Quarantine lot; investigate; reject or condition powder"]
    J --> K["Re-test after drying or sieving, if permitted"]
    K --> I
    I -- "Yes" --> L["Release lot; assign traceability ID"]
    L --> M["Build with witness samples and test coupons"]
    M --> N["Recover and sieve unused powder"]
    N --> O["Re-characterize reused powder at defined intervals"]
    O --> P{"Within reuse limits?"}
    P -- "Yes" --> L
    P -- "No" --> Q["Blend with virgin powder or retire lot"]
```

### Certificate of Analysis and Traceability

A useful certificate of analysis (CoA) and lot record includes:

1. Supplier, alloy designation, specification reference, and production route (for example, gas atomization with argon).
2. Lot or heat number, production date, and quantity.
3. Chemical composition including O, N, H, C, and S.
4. PSD percentiles ($D_{10}$, $D_{50}$, $D_{90}$) with method and weighting stated.
5. Apparent and tap density, and Hall or Carney flow where applicable.
6. Morphology notes or image evidence (for example, SEM images).
7. Storage and packaging conditions (inert-gas sealed, desiccant).
8. Reuse history for the operator's lots: build count, sieve mesh, blend ratio, test dates.

### Safety and Handling

- Fine metal powders are **combustible**, and reactive alloys (aluminum, titanium, magnesium) can ignite or explode in dust form. Combustion hazard testing (for example, minimum ignition energy and explosion severity) is part of a site hazard assessment.
- Control ignition sources, ground and bond equipment, use conductive tooling and suitable PPE, and follow applicable site and national requirements.
- Avoid inhalation and skin contact. Use appropriate local exhaust, respirators, and powder-compatible vacuum systems.
- Do not mix reactive powder residues with water or incompatible waste.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Testing a non-representative sample | Misleading PSD and chemistry | Use riffling and documented sampling |
| Comparing data across methods without noting weighting | False "out-of-spec" or "in-spec" results | Report method, weighting, dispersion conditions |
| Overly aggressive dry dispersion | Particle breakage or deformation, falsely fine PSD | Pressure titration study to find the plateau |
| Skipping moisture control | Variable flow and hydrogen porosity | Dry and condition samples consistently |
| Relying on Hall flow alone | Fine powders may not flow, so no ranking | Add Carney, rheometer, and spreading tests |
| Ignoring oversize tail | Recoater damage and defects | Sieve and image analysis for oversize content |
| Measuring only the bulk oxygen | Misses where oxygen resides | Combine with surface analysis (XPS, TGA) |
| Not tracking reused powder | Drifting properties and out-of-window builds | Scheduled re-characterization with limits |

### Illustration: Cumulative Particle Size Distribution

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-label="Cumulative undersize curve of a powder with D10, D50 and D90 marked">
<rect width="760" height="400" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Cumulative Particle Size Distribution (svg_diagram)</text>
<g stroke="#e0e0e0" stroke-width="1">
<line x1="80" y1="262.5" x2="700" y2="262.5" />
<line x1="80" y1="195" x2="700" y2="195" />
<line x1="80" y1="127.5" x2="700" y2="127.5" />
<line x1="80" y1="60" x2="700" y2="60" />
</g>
<line x1="80" y1="330" x2="700" y2="330" stroke="#111111" stroke-width="2" />
<line x1="80" y1="60" x2="80" y2="330" stroke="#111111" stroke-width="2" />
<g font-family="Arial, sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="80" y="348">0</text>
<text x="175.4" y="348">10</text>
<text x="270.8" y="348">20</text>
<text x="366.1" y="348">30</text>
<text x="461.5" y="348">40</text>
<text x="556.9" y="348">50</text>
<text x="652.3" y="348">60</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111" text-anchor="end">
<text x="72" y="334">0</text>
<text x="72" y="266.5">25</text>
<text x="72" y="199">50</text>
<text x="72" y="131.5">75</text>
<text x="72" y="64">100</text>
</g>
<text x="390" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Particle diameter (µm)</text>
<text x="26" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111" transform="rotate(-90 26 195)">Cumulative undersize (vol %)</text>
<polyline points="127.7,330 175.4,327.3 223.1,316.5 270.8,284.1 318.5,230.1 366.1,165.3 413.8,116.7 461.5,87 509.2,70.8 556.9,62.7 680.9,60" fill="none" stroke="#3b5b92" stroke-width="3" />
<g stroke="#d00000" stroke-width="1.5" stroke-dasharray="4,4">
<line x1="80" y1="303" x2="242.9" y2="303" />
<line x1="242.9" y1="303" x2="242.9" y2="330" />
<line x1="80" y1="195" x2="344.3" y2="195" />
<line x1="344.3" y1="195" x2="344.3" y2="330" />
<line x1="80" y1="87" x2="461.5" y2="87" />
<line x1="461.5" y1="87" x2="461.5" y2="330" />
</g>
<g fill="#d00000">
<circle cx="242.9" cy="303" r="5" />
<circle cx="344.3" cy="195" r="5" />
<circle cx="461.5" cy="87" r="5" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#d00000">
<text x="250" y="296">D10 ≈ 17.1 µm</text>
<text x="352" y="188">D50 ≈ 27.7 µm</text>
<text x="469" y="100">D90 = 40.0 µm</text>
</g>
<text x="80" y="392" font-family="Arial, sans-serif" font-size="12" fill="#111111">Example data from the worked calculation; a narrow, steep curve indicates a tighter distribution (smaller span).</text>
</svg>

**Conclusion**

Powder characterization turns feedstock from a variable into a controlled input. Size distribution sets the compatible layer thickness and packing. Morphology and internal porosity determine spreading quality and the risk of retained pores. Density-based indices, rheometry, and spreading tests describe how the powder actually behaves in the recoating step. Bulk chemistry, interstitial content, surface oxide, and moisture decide whether the printed part meets its material specification. These properties are interdependent: fine fractions improve packing potential but raise cohesion and oxygen pickup, and reuse shifts all of them over time. A sound qualification plan combines representative sampling, complementary measurement methods with their weighting and conditions stated, defined acceptance limits, lot traceability, and scheduled re-testing of reused powder. Specific limits and windows vary by alloy, machine, specification, and application, so they should be set by qualification testing and the applicable standards.

**Related Topics**

- Powder production: gas, plasma, and rotating-electrode atomization
- Recoater types and powder spreading mechanics
- Powder reuse strategies, sieving, blending, and recovery
- Material specifications for PBF alloys (ASTM F3184, F3055, F2924, F3318)
- Oxygen and hydrogen control in Ti and Al alloy powders
- Discrete element modeling of powder spreading
- Powder bed absorptivity and effective thermal conductivity
- Powder handling safety: combustibility, ignition sensitivity, and explosion testing
- Statistical process control of powder lots and witness-sample testing
- EB-PBF powder requirements: sintering, conductivity, and smoke