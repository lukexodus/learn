## Overhangs, Downskin and Upskin Parameter Sets


### Overview

In metal Powder Bed Fusion (PBF), a laser or electron beam selectively melts thin powder layers, typically 20–100 µm thick. Most machines do not expose every region of a layer with one parameter set. Instead, the slicer classifies each region of a layer by its geometric relationship to the layers above and below, then assigns it a dedicated set of exposure parameters (laser power, scan speed, hatch spacing, focus offset, scan pattern, and so on).

Key terms used in this reference:

- **Overhang**: a feature whose surface is inclined away from the vertical so that part of each new layer is melted over loose powder and not over solid metal.
- **Overhang angle $\theta$**: the angle between the surface and the horizontal baseplate plane. Smaller $\theta$ means a more severe overhang. Some software instead reports the angle from the vertical, so check the convention.
- **Downskin**: the region of a layer with no solidified material (or only powder) in the layers directly below it. It forms the underside of overhangs, bridges, and the first layers above supports.
- **Upskin**: the region of a layer with no solidified material in the layers directly above it. It forms the final top surfaces and shallow upward-facing slopes.
- **Core (infill)**: the interior region with solid material both above and below. It is exposed with the bulk, productivity-oriented parameter set.
- **Contour (border)**: the outline scan that follows the part boundary and sets dimensional accuracy and side-surface finish.

The reason for separate sets is that heat flow, melt-pool geometry, and remelting conditions differ by region. A downskin melts over low-conductivity powder and overheats. An upskin has nothing above it to remelt and smooth it, so it needs enough energy to close porosity at the surface. The core can use the highest-productivity parameters because it is surrounded by solid material.

**Key Points**

- Region types are derived automatically from the sliced geometry by comparing each layer with its neighbors, then each type receives its own parameter set.
- Downskin parameters generally reduce the energy delivered per unit length to limit melt-pool sinking, dross, and overheating, and trade this against porosity and strength in the thin affected zone.
- Upskin parameters generally ensure full densification and a smooth top surface, and can include remelting or contour-style passes.
- The number of layers assigned to downskin or upskin (the **skin depth** or layer count) is a tunable parameter and interacts with layer thickness.
- Values are strongly machine-, alloy-, powder-, and layer-thickness-specific, so any numbers in this reference are indicative starting points that must be qualified on the target process.

### Physical Basis

#### Heat Conduction Through Powder Versus Solid

Loose metal powder in gas has an effective thermal conductivity on the order of 0.1–1 W/m·K, versus roughly 7 W/m·K for solid Ti-6Al-4V, 10–15 W/m·K for nickel superalloys and 316L, and over 100 W/m·K for aluminium alloys. When a laser track is placed over powder, heat cannot leave through the layer below. The consequences are:

1. The melt pool becomes larger and deeper than in the core for the same energy input.
2. The pool penetrates into the powder bed below and drags in loosely attached particles by capillary and Marangoni forces. The solidified underside becomes rough and loaded with partially fused particles, known as **dross**.
3. The overhanging section is poorly restrained and tends to sag under gravity and curl upward under thermal-gradient stress.

#### Overhang Geometry and Unsupported Fraction

Each layer of thickness $t$ extends beyond the layer below by a horizontal offset:

$$\Delta x = t\cot\theta$$

The unsupported fraction of the melt track depends on the ratio of $\Delta x$ to the melt-pool width $w$. A simple screening quantity is:

$$\eta=\min\!\left(1,\;\frac{\Delta x}{w}\right)=\min\!\left(1,\;\frac{t\cot\theta}{w}\right)$$

When $\eta\to 0$ the track is almost fully supported by solid below and behaves like a core track. When $\eta\to 1$ the whole track sits over powder, as in the first layers of a horizontal ceiling. This is an idealized geometric measure. It ignores melt-pool depth (which means a track also partially remelts the layers below), thermal history, and powder-bed behavior, so it is useful only for qualitative comparison.

**Example**

Compute the horizontal offset and unsupported fraction for several overhang angles at $t=40\ \mu m$ and an assumed melt-pool width $w=120\ \mu m$.

```python
import math

t = 40.0      # layer thickness, um
w = 120.0     # assumed melt-pool width, um

print("theta_deg  delta_x_um  eta")
for theta in (80, 60, 45, 30, 20, 10, 5):
    dx = t / math.tan(math.radians(theta))
    eta = min(1.0, dx / w)
    print(f"{theta:9d}  {dx:10.1f}  {eta:4.2f}")
```

**Output**

```text
theta_deg  delta_x_um  eta
       80         7.1  0.06
       60        23.1  0.19
       45        40.0  0.33
       30        69.3  0.58
       20       109.9  0.92
       10       226.9  1.00
       5        457.2  1.00
```

At 45° the offset equals one layer thickness and roughly a third of the track is unsupported in this model. Below about 20° almost the whole track is over powder, which is why shallow overhangs are the most demanding region type.

### Region Classification

#### How the Slicer Classifies Regions

Most build-preparation software derives regions by Boolean operations between consecutive layer cross-sections. Let $S_i$ denote the set of solid area (the 2D cross-section polygon) at layer $i$. For $n_d$ downskin layers and $n_u$ upskin layers:

$$D_i = S_i \setminus \bigcap_{j=1}^{n_d} S_{i-j}$$



$$U_i = S_i \setminus \bigcap_{j=1}^{n_u} S_{i+j}$$



$$C_i = S_i \setminus (D_i \cup U_i)$$

where $D_i$, $U_i$, and $C_i$ are the downskin, upskin, and core regions at layer $i$. In words, a point in layer $i$ is downskin if at least one of the $n_d$ layers beneath is empty at that location, and upskin if at least one of the $n_u$ layers above is empty at that location. Overlaps (a point that is both downskin and upskin, such as in a thin horizontal plate) are resolved by a priority rule in the software, commonly downskin first, though this varies by vendor.

Implementations also commonly apply:

- **Angle thresholds**: only regions where the local surface angle is below a threshold (for example around 45° for downskin) are assigned the downskin set, which prevents steep walls from being treated as overhangs.
- **Minimum area filters**: tiny slivers are merged into the core to avoid jitter between parameter sets.
- **Offset or buffer zones**: the region is expanded by a small distance to account for melt-pool width, so the boundary between sets is not at the exact geometric edge.

#### Skin Depth

The number of layers assigned to downskin or upskin sets, and thus the **skin thickness**, is:

$$T_{skin}=n\,t$$

Larger $n$ extends the special treatment deeper into the part, which affects surface quality in the first layers but also lowers productivity and can cause a visible mechanical property gradient. Typical values are one to a few layers for downskin, and a few to several layers for upskin, with the total depth often chosen to be a few hundred micrometres at most [verify against machine documentation].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-labelledby="skin-title">
<title id="skin-title">Region Types in a Sliced Part (svg_diagram)</title>
<rect width="760" height="360" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Region Types in a Sliced Part (svg_diagram)</text>
<rect x="60" y="310" width="440" height="22" fill="#9aa5b1" stroke="#444444" stroke-width="2" />
<text x="280" y="326" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Baseplate</text>
<polygon points="140,300 420,300 420,80 300,80 140,200" fill="#d6eaf8" stroke="#1b4f72" stroke-width="2" />
<polygon points="300,80 420,80 420,100 300,100" fill="#abebc6" stroke="#1e8449" stroke-width="2" />
<polygon points="140,200 300,80 300,100 160,205" fill="#f5b7b1" stroke="#922b21" stroke-width="2" />
<polygon points="140,300 420,300 420,282 140,282" fill="#fdebd0" stroke="#935116" stroke-width="2" />
<line x1="140" y1="200" x2="300" y2="80" stroke="#c0392b" stroke-width="3" stroke-dasharray="8,4" />
<text x="280" y="190" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Core (infill)</text>
<text x="360" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Upskin</text>
<text x="196" y="226" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#922b21">Downskin</text>
<text x="280" y="296" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Base layers</text>
<text x="530" y="110" font-family="sans-serif" font-size="12" fill="#111111">Upskin: nothing above;</text>
<text x="530" y="126" font-family="sans-serif" font-size="12" fill="#111111">needs surface densification</text>
<text x="530" y="190" font-family="sans-serif" font-size="12" fill="#111111">Downskin: melts over powder;</text>
<text x="530" y="206" font-family="sans-serif" font-size="12" fill="#111111">reduced energy, dross control</text>
<text x="530" y="260" font-family="sans-serif" font-size="12" fill="#111111">Core: full-productivity set</text>
<text x="530" y="276" font-family="sans-serif" font-size="12" fill="#111111">(solid above and below)</text>
</svg>

### Parameter Fundamentals

#### Energy Density Metrics

The linear energy density $E_l$ and volumetric energy density $E_v$ are widely used to compare parameter sets:

$$E_l=\frac{P}{v},\qquad E_v=\frac{P}{v\,h\,t}$$

where $P$ is laser power (W), $v$ is scan speed (mm/s), $h$ is hatch spacing (mm), and $t$ is layer thickness (mm). $E_l$ is in J/mm and $E_v$ in J/mm³. $E_l$ is the more relevant quantity for contour and single-track scans such as downskin, since hatch spacing may not apply. These are screening metrics. Real melt-pool behavior depends on absorptivity, scan length, spot size, shielding gas flow, and keyhole-mode transitions, so equal $E_v$ does not guarantee equal quality.

#### Parameters That Differ Between Region Types

| Parameter | Core | Downskin | Upskin | Contour |
| --- | --- | --- | --- | --- |
| Laser power $P$ | High | Reduced | Moderate to high | Reduced to moderate |
| Scan speed $v$ | Moderate to high | Often increased | Moderate | Reduced to moderate |
| Linear energy $E_l$ | Highest | Lowest (to limit sinking) | Near core | Moderate |
| Hatch spacing $h$ | Largest | Reduced or single track | Slightly reduced | Not applicable |
| Focus offset | Nominal | Often defocused for wider, shallower pool | Nominal or defocused | Nominal |
| Scan pattern | Stripe / island, rotated | Stripe or single contour-like tracks | Stripe, may add remelt | Contour, possibly multiple |
| Layer count | Remaining layers | $n_d$ layers | $n_u$ layers | Every layer |

This table describes general tendencies. The exact direction of any single parameter depends on the alloy and machine, and some systems intentionally raise energy in downskin regions to avoid lack of fusion, which is why parameter sets must be calibrated.

#### Downskin Strategy Options

Different strategies exist, and they can be combined:

| Strategy | Principle | Benefit | Risk |
| --- | --- | --- | --- |
| Reduced linear energy | Lower $P$ or higher $v$ | Smaller melt pool, less sinking and dross | Lack of fusion, porosity, balling |
| Single-track or reduced hatch pattern | Fewer overlapping tracks | Less heat accumulation | Weak interlayer bonding |
| Defocusing | Larger, shallower spot | Reduced penetration into powder | Less melting efficiency, wider track |
| Reduced scan length / short vectors | Limits heat build-up per track | More uniform temperature | Lower productivity |
| Pulsed or modulated exposure | Controls energy delivery | Fine control of heat | Machine-specific, complex tuning |
| Contour-first sequencing | Melt border before infill | Defines edge geometry | Can raise edge residual stress |
| Powder-bed compaction effects ignored | Not a strategy, but a caveat | Not applicable | Dross depends on local powder condition |

A common qualitative picture is that downskin quality shows a **processing window**: too little energy causes lack of fusion and balling on the underside, and too much causes dross and sagging. The best parameter set lies between these limits and moves with overhang angle.

#### Upskin Strategy Options

| Strategy | Principle | Benefit | Risk |
| --- | --- | --- | --- |
| Increased energy or reduced hatch in upskin layers | Ensure full density up to the surface | Closes near-surface porosity | Heat accumulation, spatter, possible overmelting |
| Remelting pass (re-scan) | Second pass over the final layers | Smoother top surface, reduced porosity | Added build time, stress, possible evaporation |
| Contour-style or low-speed finishing pass | Smaller melt pool for a refined surface | Lower roughness | Time cost |
| Defocused finishing pass | Spreads energy, smooths surface | Better surface finish | Machine-dependent |
| Reduced layer thickness in upskin zone | More layers for the same depth | Finer stair-stepping | Longer build; not supported on all systems |

Upskin surfaces suffer from **staircase effect** on inclined surfaces: the surface is built from discrete layers, giving a roughness that scales with layer thickness and the inclination angle. A first-order estimate of the staircase contribution to arithmetic mean roughness for a surface inclined at angle $\theta$ to the horizontal, ignoring powder adhesion and melt-pool effects, is:

$$R_{a,stair}\approx\frac{t\cos\theta}{4}$$

This follows from a sawtooth profile of height $t\cos\theta$ and gives the lowest roughness for near-vertical walls. Real roughness is typically higher because partially melted particles adhere to the surface and melt-pool dynamics add further variation [empirical, varies by machine and alloy].

**Example**

Estimate the staircase roughness for upward-facing surfaces at several inclination angles with $t=30\ \mu m$ and $t=60\ \mu m$.

```python
import math

print("theta_deg  Ra_t30_um  Ra_t60_um")
for theta in (90, 75, 60, 45, 30, 15, 5):
    ra30 = 30 * math.cos(math.radians(theta)) / 4
    ra60 = 60 * math.cos(math.radians(theta)) / 4
    print(f"{theta:9d}  {ra30:9.2f}  {ra60:9.2f}")
```

**Output**

```text
theta_deg  Ra_t30_um  Ra_t60_um
       90       0.00       0.00
       75       1.94       3.88
       60       3.75       7.50
       45       5.30      10.61
       30       6.50      12.99
       15       7.24      14.49
       5        7.47      14.94
```

Here $\theta$ is measured from the horizontal, so shallow upward-facing slopes (small $\theta$) show the largest staircase contribution. This is a geometric lower bound and ignores powder adhesion, so measured values are usually higher.

### Defects Associated With Overhangs

| Defect | Region | Mechanism | Indicators | Mitigation |
| --- | --- | --- | --- | --- |
| Dross | Downskin | Melt pool sinks into powder, attracting particles | Rough, lumpy underside | Reduce linear energy, tune focus, add supports, change orientation |
| Sagging / sinking | Downskin | Gravity and capillary pull on low-support melt | Deformed underside, dimensional error | Shorter vectors, supports, lower energy |
| Overhang curl | Downskin and above | Thermal-gradient stress lifts the overhang edge | Edge rise, recoater contact | Supports, preheat, scan strategy, reduce energy |
| Lack of fusion on downskin | Downskin | Energy too low or bad powder contact | Voids on underside, weak interface | Raise energy within window, adjust hatch |
| Balling | Downskin / contour | Unstable melt pool breaks into beads | Spherical bead trains | Adjust speed and power ratio, hatch spacing |
| Porosity near top | Upskin | Insufficient energy or entrapped gas, no remelt from above | Pores in last layers, rough surface | Increase upskin energy, remelt |
| Surface stair-stepping | Upskin on slopes | Layer discretization | Visible steps, high roughness | Thinner layers, upskin finishing pass, machining |
| Spatter redeposition | All, especially upskin | Ejected particles land on surface | Beaded top surface | Gas flow management, parameter tuning |
| Interface seam / banding | Transition between sets | Abrupt parameter change | Visible line, density change | Overlap zones, gradual transition, tuned offsets |

Because several defects share symptoms (a rough underside may be dross or lack of fusion), diagnosis uses microscopy, CT scanning, and cross-sections, not only visual inspection.

### Interaction With Supports

Supports and downskin parameters work together. A support under an overhang provides a conduction path, so for the same geometry, downskin parameters can be less conservative when supports are present. Conversely, in low-conductivity alloys such as Ti-6Al-4V, supports carry less heat away, so overhang quality depends more heavily on downskin parameters and orientation.

| Situation | Typical approach |
| --- | --- |
| Overhang above ~45° | Core-like or lightly modified downskin set, usually no supports |
| Overhang between roughly 30° and 45° | Dedicated downskin set, supports optional by surface requirement |
| Overhang below ~30° | Supports usually required, downskin set tuned for the support interface |
| Horizontal ceiling | Supports required, or redesign as arch / teardrop |
| Surfaces that will be machined | Accept rougher downskin, add machining stock |

Angles above are indicative and machine- and alloy-dependent. Qualify using overhang coupons.

### Material Considerations

| Alloy | Overhang behavior | Notes |
| --- | --- | --- |
| AlSi10Mg | High conductivity helps dissipate heat, but high thermal expansion drives curling | Downskin quality depends strongly on supports and baseplate preheat |
| Ti-6Al-4V | Low conductivity, heat accumulates in overhangs | Downskin parameter tuning is critical, often with reduced linear energy |
| 316L | Moderate conductivity, ductile | Forgiving parameter window, dross still present at shallow angles |
| IN718 / Ni superalloys | Low conductivity, crack-prone | Overhang stress can cause cracking, so downskin and supports are co-designed |
| Maraging steel | Moderate conductivity | Standard downskin practice; surface hardens after aging |
| Copper alloys | Very high conductivity and reflectivity | Narrow processing windows, high power needed, downskin is sensitive |

This table is qualitative. Alloy behavior also depends on powder size distribution, oxygen content, and machine optics.

### Parameter Development Workflow

#### Design-of-Experiments Approach

1. **Fix the core parameters** from a validated density process window.
2. **Print overhang coupons**: a wedge or stepped-angle specimen with angles from about 90° down to 10° or lower, plus bridges and horizontal holes, with and without supports.
3. **Vary one factor family at a time** for the downskin set: power, scan speed, hatch spacing, defocus, and downskin layer count. Use a factorial or response-surface design to capture interactions.
4. **Measure responses**: underside roughness ($R_a$, $S_a$), dross height, dimensional deviation (sag), CT porosity near the underside, and microstructure cross-section.
5. **Repeat for upskin**: vary power, speed, hatch, remelt, and upskin layer count, measuring top-surface roughness and near-surface porosity by CT or sectioning.
6. **Check transitions**: inspect the interface between core, downskin, and upskin for density or surface discontinuities.
7. **Validate on a geometric benchmark** containing mixed features (inclined planes, holes, ceilings), and on a functional part.
8. **Lock and document** the parameter set against machine, powder lot, layer thickness, atmosphere, and software version.

#### Metrics

$$\text{Sag}=z_{nominal}-z_{measured},\qquad \text{Dross height}=z_{max}-z_{mean}$$

Typical quantities tracked are underside roughness, sag at fixed bridge span, density in the skin zone, critical angle (smallest angle meeting a roughness limit), and added build time per unit skin area.

#### Design of Experiments Example

A simple full-factorial screening for downskin on a given alloy, using three factors at two levels each, requires $2^3=8$ runs. The following generates the run table:

```python
import itertools

levels = {
    "power_factor": (0.6, 0.9),     # fraction of core power
    "speed_factor": (1.0, 1.4),     # fraction of core speed
    "defocus_mm":   (0.0, 1.0),     # focus offset
}

names = list(levels)
runs = list(itertools.product(*levels.values()))
print("run  " + "  ".join(f"{n:13s}" for n in names))
for i, r in enumerate(runs, 1):
    print(f"{i:3d}  " + "  ".join(f"{v:13.1f}" for v in r))
print(f"\nTotal runs: {len(runs)}")
```

**Output**

```text
run  power_factor   speed_factor   defocus_mm   
  1            0.6            1.0            0.0
  2            0.6            1.0            1.0
  3            0.6            1.4            0.0
  4            0.6            1.4            1.0
  5            0.9            1.0            0.0
  6            0.9            1.0            1.0
  7            0.9            1.4            0.0
  8            0.9            1.4            1.0

Total runs: 8
```

The factor levels are illustrative. Real ranges must come from machine limits and prior single-track and density studies. Replicates are needed to estimate noise.

### Process Chain Implications

- **Surface finishing**: downskin surfaces are the roughest as-built surfaces, so critical downskin faces usually need machining, abrasive flow, or chemical or electrochemical polishing. Add machining stock.
- **Fatigue**: rough downskin and near-surface porosity in upskin act as crack initiation sites, so fatigue-critical surfaces should face up or sideways, or be machined.
- **Heat treatment and HIP**: Hot Isostatic Pressing closes internal porosity, including skin-adjacent pores, but does not close surface-connected pores or smooth roughness.
- **Inspection**: CT scanning can resolve skin-zone defects, with resolution limits relative to roughness and feature size.
- **Build time**: dedicated skin sets add scan length. Sparse hatching, larger layers in the core, and limiting skin depth can offset this.

### Workflow Diagram

```mermaid
flowchart TD
    A["Sliced geometry, layer i"] --> B["Compare with layers i-n_d .. i+n_u"]
    B --> C{"Solid in layers below?"}
    C -- No --> D["Downskin region: reduced-energy set"]
    C -- Yes --> E{"Solid in layers above?"}
    E -- No --> F["Upskin region: surface-densification set, optional remelt"]
    E -- Yes --> G["Core region: productivity set"]
    A --> H["Boundary of each region"]
    H --> I["Contour set: accuracy and side finish"]
    D --> J["Apply scan pattern and vector ordering"]
    F --> J
    G --> J
    I --> J
    J --> K["Expose layer; inspect and calibrate on coupons"]
    K --> L{"Roughness, density, and sag within limits?"}
    L -- No --> M["Adjust power, speed, hatch, focus, skin depth"]
    M --> B
    L -- Yes --> N["Lock parameter set for machine, alloy, and powder lot"]
```

### Best-Practice Checklist

- Verify the overhang angle convention (from horizontal or from vertical) in the software before applying thresholds.
- Treat numerical guidelines as starting points and qualify them with overhang coupons on the target machine and powder lot.
- Develop core parameters first, then downskin, upskin, and contour sets, because each depends on a validated density baseline.
- Tune downskin energy inside its processing window: too low causes lack of fusion and balling, too high causes dross and sagging.
- Keep skin depth to the minimum that gives the required surface quality, to protect productivity and property uniformity.
- Orient critical surfaces upward or sideways so they avoid downskin roughness.
- Use supports where the downskin set alone cannot hold the surface, and coordinate support-interface parameters with downskin parameters.
- Inspect transitions between parameter sets for density and surface discontinuities.
- Re-qualify the full parameter family when powder lot, layer thickness, machine optics, or software version changes.
- Provide machining stock on functionally critical downskin faces.

**Conclusion**

Overhangs, downskin, and upskin parameter sets reflect the fact that heat flow, melt-pool behavior, and remelting conditions change with a region's position relative to the solid material above and below it. Downskin sets control overheating over powder to limit dross, sag, and curl. Upskin sets ensure full densification and a smoother top surface. Core and contour sets give productivity and dimensional accuracy. Effective practice combines geometry-derived region classification, calibrated parameter sets per region, orientation and support decisions that reduce the severity of overhangs, and post-processing planned for the rougher surfaces that remain. All parameter values depend on the specific machine, alloy, powder, and layer thickness, so each set must be qualified by test builds.

**Related Topics**

- Support design for thermal management, anchoring, and removability
- Melt-pool dynamics, keyhole and conduction modes, and balling
- Contour and border scan strategy for dimensional accuracy
- Scan strategy optimization (stripe width, island size, layer rotation)
- Staircase effect, surface roughness, and post-process finishing
- Residual stress, distortion, and geometric compensation
- Lack-of-fusion and gas porosity formation and detection
- In-situ monitoring of melt pool and layer-wise imaging
- Design-for-additive-manufacturing rules for overhangs, holes, and bridges
- Parameter optimization using design of experiments and machine learning