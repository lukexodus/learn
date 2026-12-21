## Interlayer Bonding and Anisotropy Control


In Fused Filament Fabrication (FFF) / Fused Deposition Modeling (FDM), a part is a stack of welded polymer roads (extruded lines). Strength inside a road comes from the polymer itself. Strength across the interface between roads depends on how well two molten surfaces fuse before they cool below the temperature at which chains stop moving. This mismatch makes printed parts anisotropic: strong along the roads, weaker between layers. Controlling it means managing the thermal history of every interface, the geometry of the road stack, and the orientation of the part relative to its load.

**Key Points**

- Anisotropy is a consequence of the process, not a defect of a particular printer. Roads are continuous along the toolpath, but each interlayer interface is a weld formed in a few seconds of cooling.
- Interlayer bond strength is governed by three things: the temperature of the interface when the new road lands, the time the interface stays above the glass transition (amorphous polymers) or crystallization onset (semi-crystalline polymers), and the bonded area fraction left by road geometry and voids.
- The cheapest improvements are thermal: moderately higher nozzle temperature, less part cooling, a warmer chamber, dry filament and correct flow. Geometry (wider lines, moderate layer height) and part orientation come next.
- The most effective design measure is to orient the part so the principal load runs along the roads, not across layer interfaces.
- The numeric ranges, material constants and model outputs below are typical or illustrative values, not guarantees. Real behavior varies with printer, hotend, filament batch, enclosure and test method.

### Fundamentals

#### Origin of Anisotropy

- **Road continuity:** Loads along a road are carried by continuous, oriented polymer. Loads across a road must pass through welds.
- **Weld history:** Each road is deposited onto a layer that has already been cooling. The interface sits at an intermediate temperature and cools quickly, so chain interdiffusion is incomplete.
- **Geometry:** Roads have rounded cross-sections, so the flat bonded width between layers is smaller than the line width, and small voids remain at road junctions.
- **Chain orientation:** Shear in the nozzle aligns chains along the road direction, which stiffens and strengthens that direction.
- **Residual stress:** Cooling contraction produces stress at interfaces that can pre-load welds toward failure (see the thermal model below).

#### Orientation Conventions

Specimens are described by the axes of the build coordinate system (X, Y in the build plane, Z vertical). ISO/ASTM 52921 and ASTM F2971 define the naming and reporting conventions for additive-manufacturing test specimens. Verify the current editions before citing them in a test report.

| Orientation | Long axis | Layer interfaces relative to load | Typical outcome |
| --- | --- | --- | --- |
| XYZ (flat) | X | Parallel to load | Highest strength, governed by roads and raster angle |
| XZY (on edge) | X | Parallel to load, interfaces mostly in shear | Strength between flat and upright, sensitive to bond quality |
| ZXY (upright) | Z | Normal to load | Lowest strength, governed by interlayer bonds |

#### Quantifying Anisotropy

The simplest metric is the strength ratio:

$$A = \frac{\sigma_Z}{\sigma_{XY}}$$

Reported ratios for well-tuned PLA, PETG and ABS parts are often in the range of roughly 0.5 to 0.9, and can drop below 0.3 for cold, heavily fan-cooled or under-extruded prints [Unverified: published values vary widely with machine, material, specimen design and test method]. Elongation at break shows even stronger anisotropy than strength, because interlayer failures are usually brittle. Stiffness anisotropy is generally milder than strength anisotropy [Unverified: typical behavior, varies by material and raster pattern].

When comparing configurations, report the mean and standard deviation of each direction and propagate the uncertainty of the ratio (for independent measurements):

$$\frac{s_A}{A} \approx \sqrt{\left(\frac{s_Z}{\bar{\sigma}_Z}\right)^2 + \left(\frac{s_{XY}}{\bar{\sigma}_{XY}}\right)^2}$$

For multiaxial loading, the Tsai–Hill criterion for a plane-stress orthotropic ply is a common first-pass failure model. Direction 1 is along the roads, direction 2 is transverse (including Z), and $X$, $Y$ and $S$ are the corresponding longitudinal, transverse and shear strengths:

$$\left(\frac{\sigma_1}{X}\right)^2 - \frac{\sigma_1\sigma_2}{X^2} + \left(\frac{\sigma_2}{Y}\right)^2 + \left(\frac{\tau_{12}}{S}\right)^2 = 1$$

Treating a printed part as a laminate is an approximation, because real FFF parts have voids, seams and perimeter/infill interfaces.

### Bond Formation Physics

Bonding between two molten roads proceeds through overlapping stages:

1. **Contact and wetting:** The new road, still soft and pressed by the nozzle, conforms to the previous layer and establishes intimate contact.
2. **Neck growth:** Surface tension and nozzle pressure push the contact region outward.
3. **Interdiffusion (healing):** Polymer chains cross the interface by reptation, entangling with chains from the other side.
4. **Solidification:** The interface falls below the glass transition temperature $T_g$ (amorphous polymers) or crystallizes (semi-crystalline polymers), and the weld freezes.

#### Neck Growth

For two equal spheres of radius $a$ with surface tension $\Gamma$ and Newtonian viscosity $\eta$, the Frenkel viscous-sintering result for small necks is:

$$\left(\frac{x}{a}\right)^2 = \frac{3\,\Gamma\,t}{2\,\eta\,a}$$

where $x$ is the neck radius and $t$ is time. FFF models by Bellehumeur, Sun and co-workers adapt this idea to filaments with a time-varying temperature. Real melts are viscoelastic and shear-thinning, so this is a scaling guide, not a predictor.

**Example**

Take $\Gamma = 0.035$ N/m, $\eta = 10^4$ Pa·s (placeholder), and $a = 0.25$ mm:

- $x^2/a^2 = 3(0.035)\,t / (2 \times 10^4 \times 2.5\times10^{-4}) = 0.021\,t$.
- After 1 s, $x/a \approx 0.14$. After 10 s, $x/a \approx 0.46$.

[Inference] Surface tension alone grows the neck slowly relative to the few seconds an interface stays hot, which is why nozzle pressure (squish), correct flow and a hot interface matter more than waiting.

#### Chain Interdiffusion and Healing

Reptation theory (de Gennes, Wool) predicts that the degree of healing $X$, the fraction of bulk strength recovered at a weld, grows with contact time $t$ approximately as:

$$X(t) \approx \left(\frac{t}{t_{rep}(T)}\right)^{1/4}, \qquad t < t_{rep}$$

where $t_{rep}$ is the reptation time, which falls steeply with temperature. An Arrhenius form around a reference temperature $T_{ref}$ is commonly used over narrow ranges:

$$t_{rep}(T) = t_{ref}\exp\left[\frac{E_a}{R}\left(\frac{1}{T}-\frac{1}{T_{ref}}\right)\right]$$

For a cooling interface, the temperature varies in time, so healing accumulates as:

$$X = \min\left[1,\ \left(\int_0^{t_g}\frac{dt}{t_{rep}(T(t))}\right)^{1/4}\right]$$

where $t_g$ is the time at which the interface falls below $T_g$ (or the crystallization onset). Below that point chain mobility is negligible and no further healing is counted. The $1/4$ exponent makes healing quite insensitive to any single variable. A doubling of effective weld time raises $X$ by only about 19%.

### Thermal History of the Interface

#### Lumped Cooling of a Road

A freshly extruded road is thin, so a lumped-capacitance model is a reasonable first approximation. Its time constant is:

$$\tau = \frac{\rho\, c_p\,(V/A_s)}{h_c}$$

where $\rho$ is density, $c_p$ is specific heat, $V/A_s$ is volume over exposed surface area (per unit length, road cross-section area over perimeter) and $h_c$ is the convective heat transfer coefficient. The road cools as:

$$T(t) = T_{amb} + (T_{noz} - T_{amb})\,e^{-t/\tau}$$

The lumped model is acceptable when the Biot number, based on $V/A_s$ and the polymer conductivity $k$, is small:

$$Bi = \frac{h_c\,(V/A_s)}{k} < 0.1$$

Larger or wider roads have larger $V/A_s$, so they cool more slowly. Forced convection from a part cooling fan raises $h_c$ and shortens $\tau$. Typical orders of magnitude are tens of W/(m²·K) for still air in an enclosure and roughly 50 to 150 W/(m²·K) under direct fan airflow [Unverified: depends strongly on fan, duct and geometry].

#### Interface Temperature

When a hot road lands on a layer that has already cooled for the layer time $t_{layer}$, the initial contact temperature of two bodies of the same material (equal thermal effusivity) is the mean of the two surface temperatures. In general, with effusivity $e = \sqrt{k\rho c_p}$:

$$T_c = \frac{e_1 T_1 + e_2 T_2}{e_1 + e_2}$$

The interface then cools toward ambient. A short layer time means a hotter previous layer and a hotter, longer-lived interface. A long layer time lets the previous layer approach ambient, so the interface starts near the mean of nozzle and ambient temperatures and cools quickly.

For a solid layer with area $A_{layer}$, the toolpath length is approximately $A_{layer}/w$ and the printing time is:

$$t_{layer} \approx \frac{A_{layer}}{w\,v}$$

**Example**

A 20 × 20 mm solid layer at $w = 0.45$ mm and $v = 60$ mm/s: path length $\approx 400/0.45 \approx 889$ mm, so $t_{layer} \approx 14.8$ s. Large parts have long layer times and cooler interfaces. Small parts have short layer times and hotter interfaces, and they may need a minimum-layer-time slowdown to avoid distortion.

### Worked Computational Model

The script below combines the lumped cooling model, the mean-temperature contact rule and the non-isothermal reptation integral, and adds the geometric bonded-width fraction $\phi$. All material parameters are placeholders chosen for demonstration, not measured data, so use the output for trends and relative comparisons only.

```python
#!/usr/bin/env python3
"""Illustrative interlayer weld model: lumped cooling + contact temperature + reptation scaling.

All material parameters are placeholders for demonstration, not measured data.
"""
import argparse
import math

R_GAS = 8.314  # J/(mol K)


def road_geometry(h, w):
    """Rounded-rectangle road: cross-section area and perimeter (mm^2, mm)."""
    area = h * (w - h) + math.pi * h * h / 4
    perimeter = 2 * (w - h) + math.pi * h
    return area, perimeter


def tau_lumped(rho, cp, v_over_a_m, h_conv):
    """Thermal time constant in s: rho * cp * (V/A_surface) / h."""
    return rho * cp * v_over_a_m / h_conv


def interface_history(t_nozzle, t_amb, t_layer, tau, dt=0.01):
    """Previous layer cools for t_layer s, new road touches it, interface starts at
    the mean temperature (same material, equal effusivity) and relaxes to ambient."""
    t_prev = t_amb + (t_nozzle - t_amb) * math.exp(-t_layer / tau)
    t_i0 = 0.5 * (t_nozzle + t_prev)
    n = int(10 * tau / dt)
    hist = [(i * dt, t_amb + (t_i0 - t_amb) * math.exp(-i * dt / tau)) for i in range(n + 1)]
    return t_prev, t_i0, hist


def healing(hist, tg, t_ref, trep_ref, ea):
    """Non-isothermal reptation scaling: X = min(1, (integral dt / t_rep(T))^(1/4)).
    Only time above Tg counts."""
    dt = hist[1][0] - hist[0][0]
    total = 0.0
    above = 0.0
    for t, temp in hist:
        if temp <= tg:
            break
        trep = trep_ref * math.exp(ea / R_GAS * (1 / (temp + 273.15) - 1 / (t_ref + 273.15)))
        total += dt / trep
        above = t
    return min(1.0, total ** 0.25), above


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--nozzle", type=float, default=210.0)
    p.add_argument("--ambient", type=float, default=25.0)
    p.add_argument("--tg", type=float, default=60.0)
    p.add_argument("--layer-h", type=float, default=0.2)
    p.add_argument("--width", type=float, default=0.45)
    p.add_argument("--rho", type=float, default=1240.0, help="kg/m^3")
    p.add_argument("--cp", type=float, default=1800.0, help="J/(kg K)")
    p.add_argument("--k", type=float, default=0.13, help="W/(m K)")
    p.add_argument("--t-ref", type=float, default=200.0, help="C, reference for t_rep")
    p.add_argument("--trep-ref", type=float, default=1.0, help="s, placeholder")
    p.add_argument("--ea", type=float, default=80e3, help="J/mol, placeholder")
    p.add_argument("--h-conv", type=float, nargs="+", default=[20.0, 60.0, 120.0])
    p.add_argument("--layer-times", type=float, nargs="+", default=[1.0, 3.0, 6.0, 12.0, 30.0])
    a = p.parse_args()

    area, perim = road_geometry(a.layer_h, a.width)
    v_over_a = (area / perim) * 1e-3  # m
    phi = (a.width - a.layer_h) / a.width

    print(f"Road area {area:.4f} mm^2, perimeter {perim:.3f} mm, V/A {v_over_a * 1e3:.4f} mm")
    print(f"Minimum bonded-width fraction phi = (w-h)/w = {phi:.3f}")
    for h_conv in a.h_conv:
        tau = tau_lumped(a.rho, a.cp, v_over_a, h_conv)
        biot = h_conv * v_over_a / a.k
        print(f"\nh = {h_conv:.0f} W/m2K  tau = {tau:.2f} s  Biot = {biot:.3f}")
        print(f"{'layer_t[s]':>10} {'T_prev[C]':>10} {'T_int0[C]':>10} {'t>Tg[s]':>8} {'X':>6} {'phi*X':>6}")
        for lt in a.layer_times:
            t_prev, t_i0, hist = interface_history(a.nozzle, a.ambient, lt, tau)
            x, t_above = healing(hist, a.tg, a.t_ref, a.trep_ref, a.ea)
            print(f"{lt:10.1f} {t_prev:10.1f} {t_i0:10.1f} {t_above:8.2f} {x:6.2f} {phi * x:6.2f}")


if __name__ == "__main__":
    main()
```

Run with defaults (PLA-like placeholders: 210 °C nozzle, 25 °C ambient, $T_g$ = 60 °C, 0.2 mm layers, 0.45 mm lines):

```bash
python3 interlayer_model.py
```

**Output**

```plaintext
Road area 0.0814 mm^2, perimeter 1.128 mm, V/A 0.0722 mm
Minimum bonded-width fraction phi = (w-h)/w = 0.556

h = 20 W/m2K  tau = 8.05 s  Biot = 0.011
layer_t[s]  T_prev[C]  T_int0[C]  t>Tg[s]      X  phi*X
       1.0      188.4      199.2    12.92   1.00   0.56
       3.0      152.5      181.2    12.04   0.84   0.47
       6.0      112.8      161.4    10.95   0.67   0.37
      12.0       66.7      138.3     9.46   0.50   0.28
      30.0       29.5      119.7     8.01   0.39   0.22

h = 60 W/m2K  tau = 2.68 s  Biot = 0.033
layer_t[s]  T_prev[C]  T_int0[C]  t>Tg[s]      X  phi*X
       1.0      152.5      181.2     4.01   0.64   0.36
       3.0       85.5      147.8     3.36   0.43   0.24
       6.0       44.8      127.4     2.88   0.33   0.18
      12.0       27.1      118.6     2.63   0.29   0.16
      30.0       25.0      117.5     2.60   0.29   0.16

h = 120 W/m2K  tau = 1.34 s  Biot = 0.067
layer_t[s]  T_prev[C]  T_int0[C]  t>Tg[s]      X  phi*X
       1.0      112.8      161.4     1.82   0.43   0.24
       3.0       44.8      127.4     1.44   0.28   0.16
       6.0       27.1      118.6     1.31   0.25   0.14
      12.0       25.0      117.5     1.30   0.24   0.14
      30.0       25.0      117.5     1.30   0.24   0.14
```

#### Reading the Results

- **Cooling rate dominates.** With weak convection (20 W/(m²·K), an enclosed, still-air case), a 1 s layer time keeps the interface above $T_g$ for about 12.9 s and healing saturates ($X = 1.00$). With strong convection (120 W/(m²·K), direct fan airflow) the same layer time leaves only about 1.8 s above $T_g$ and $X$ falls to 0.43.
- **Layer time matters until the previous layer reaches ambient.** At 20 W/(m²·K), $X$ keeps falling from 1.00 to 0.39 as layer time grows from 1 s to 30 s. At 60 and 120 W/(m²·K) it plateaus (0.29 and 0.24) because the previous layer is already at ambient. The plateau interface temperature, 117.5 °C, is simply the mean of 210 °C and 25 °C under the contact-temperature rule.
- **Geometry and thermal history multiply.** The bonded-width fraction $\phi = 0.556$ is applied on top of $X$. A rough strength estimate is $\sigma_Z \approx \phi\,X\,\sigma_{bulk}$ [Inference: a heuristic that ignores voids, residual stress and stress concentrations, so use it only to rank settings].
- **Temperature sensitivity is moderate.** At 200 °C the placeholder activation energy gives $E_a/(RT^2) \approx 0.043\ \text{K}^{-1}$, so +10 K raises the instantaneous healing rate by about 54% and $X$ by about 11% because of the 1/4 exponent. Nozzle temperature also raises the interface temperature by roughly half of the change (mean-temperature rule) and lengthens the time above $T_g$, so the practical effect is larger than the rate term alone.
- **Lumped-model check.** All Biot numbers are below 0.1, so the lumped assumption holds within the model's own simplifications.

#### Trying Other Settings

Because $\tau \propto V/A_s$, a thicker, wider road cools more slowly. For a 0.3 mm layer at 0.6 mm width, $V/A_s \approx 0.104$ mm, about 1.44 times the default, so the time constants are about 1.44 times longer. The bonded fraction becomes $\phi = 0.5$, however. Explore the trade-off with:

```bash
python3 interlayer_model.py --layer-h 0.3 --width 0.6
python3 interlayer_model.py --nozzle 220 --h-conv 20 60
python3 interlayer_model.py --tg 105 --nozzle 245 --t-ref 240
```

#### Limitations

- Conduction into the previous layers, the bed and neighboring roads is ignored.
- The latent heat of crystallization is ignored, so the model suits amorphous polymers best. For semi-crystalline materials, replace $T_g$ with the crystallization onset temperature and expect different behavior.
- The reptation parameters ($t_{ref}$, $E_a$) are placeholders. Absolute values of $X$ are not predictions.
- Squish pressure, shear-thinning rheology, void content and residual stress are not modeled.
- The same-material mean-temperature contact rule assumes perfect contact.

### Road Geometry, Voids and Bonded Area

For a layer height $h$ and line width $w$, the common rounded-rectangle road has cross-section area:

$$A_r = h\,(w-h) + \frac{\pi h^2}{4}$$

If roads are placed on a rectangular grid with pitch $w$ and layer spacing $h$, the void fraction between roads is:

$$\varphi_{void} = 1 - \frac{A_r}{h\,w}$$

The flat contact between consecutive layers is approximately the straight section of the road, so the bonded-width fraction is:

$$\phi \approx \frac{w-h}{w}$$

**Example**

For $h = 0.2$ mm and $w = 0.45$ mm: $A_r = 0.0814$ mm², $\varphi_{void} = 1 - 0.0814/0.09 \approx 9.6\%$, and $\phi \approx 0.556$. Raising the width to 0.6 mm at the same layer height gives $\phi \approx 0.667$. Raising the layer height to 0.3 mm at 0.6 mm width gives $\phi = 0.5$.

Higher flow (slight over-extrusion) squeezes plastic into junction voids and widens the necks, but it also degrades dimensional accuracy and surface quality. Calibrate flow first, then judge any intentional deviation by test data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" font-family="sans-serif" font-size="12">
<rect width="720" height="330" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Road Stack Cross-Section: Bonded Necks and Voids (svg_diagram)</text>
<g fill="#9ecae1" stroke="#1f4e79" stroke-width="1.5">
<rect x="130" y="100" width="96" height="48" rx="22" />
<rect x="230" y="100" width="96" height="48" rx="22" />
<rect x="330" y="100" width="96" height="48" rx="22" />
<rect x="430" y="100" width="96" height="48" rx="22" />
<rect x="130" y="148" width="96" height="48" rx="22" />
<rect x="230" y="148" width="96" height="48" rx="22" />
<rect x="330" y="148" width="96" height="48" rx="22" />
<rect x="430" y="148" width="96" height="48" rx="22" />
<rect x="130" y="196" width="96" height="48" rx="22" />
<rect x="230" y="196" width="96" height="48" rx="22" />
<rect x="330" y="196" width="96" height="48" rx="22" />
<rect x="430" y="196" width="96" height="48" rx="22" />
</g>
<g fill="none" stroke="#d62728" stroke-width="1.5">
<circle cx="228" cy="148" r="10" />
<circle cx="328" cy="148" r="10" />
<circle cx="428" cy="148" r="10" />
<circle cx="228" cy="196" r="10" />
<circle cx="328" cy="196" r="10" />
<circle cx="428" cy="196" r="10" />
</g>
<line x1="152" y1="148" x2="204" y2="148" stroke="#d62728" stroke-width="4" />
<line x1="330" y1="94" x2="330" y2="58" stroke="#111111" stroke-width="2" marker-end="url(#arr)" />
<line x1="330" y1="250" x2="330" y2="284" stroke="#111111" stroke-width="2" marker-end="url(#arr)" />
<text x="342" y="74" fill="#111111">Z load</text>
<text x="342" y="272" fill="#111111">Z load</text>
<line x1="124" y1="172" x2="68" y2="172" stroke="#111111" stroke-width="2" marker-end="url(#arr)" />
<line x1="532" y1="172" x2="588" y2="172" stroke="#111111" stroke-width="2" marker-end="url(#arr)" />
<text x="40" y="192" fill="#111111">XY load</text>
<text x="560" y="192" fill="#111111">XY load</text>
<text x="360" y="306" text-anchor="middle" fill="#111111">Red bar: bonded interface, about w - h wide. Red circles: voids at road junctions.</text>
<text x="360" y="322" text-anchor="middle" fill="#111111">Z load passes only through the bonded interfaces. XY load runs along continuous roads.</text>
</svg>
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 316" width="720" height="316" font-family="sans-serif" font-size="12">
<rect width="720" height="316" fill="#ffffff" />
<text x="360" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Specimen Orientation Versus Load Direction (svg_diagram)</text>

<text x="110" y="108" text-anchor="middle" font-weight="bold" fill="`#111111`">XYZ (flat)</text>

<rect x="50" y="130" width="120" height="24" fill="`#c7e9c0`" stroke="`#238b45`" stroke-width="1.5" />

<line x1="50" y1="136" x2="170" y2="136" stroke="`#238b45`" />

<line x1="50" y1="142" x2="170" y2="142" stroke="`#238b45`" />

<line x1="50" y1="148" x2="170" y2="148" stroke="`#238b45`" />

<line x1="48" y1="142" x2="14" y2="142" stroke="`#111111`" stroke-width="2" marker-end="url(#arr2)" />

<line x1="172" y1="142" x2="206" y2="142" stroke="`#111111`" stroke-width="2" marker-end="url(#arr2)" />

<text x="350" y="92" text-anchor="middle" font-weight="bold" fill="`#111111`">XZY (on edge)</text>

<rect x="290" y="110" width="120" height="64" fill="`#fdd0a2`" stroke="`#e6550d`" stroke-width="1.5" />

<line x1="290" y1="118" x2="410" y2="118" stroke="`#e6550d`" />

<line x1="290" y1="126" x2="410" y2="126" stroke="`#e6550d`" />

<line x1="290" y1="134" x2="410" y2="134" stroke="`#e6550d`" />

<line x1="290" y1="142" x2="410" y2="142" stroke="`#e6550d`" />

<line x1="290" y1="150" x2="410" y2="150" stroke="`#e6550d`" />

<line x1="290" y1="158" x2="410" y2="158" stroke="`#e6550d`" />

<line x1="290" y1="166" x2="410" y2="166" stroke="`#e6550d`" />

<line x1="288" y1="142" x2="254" y2="142" stroke="`#111111`" stroke-width="2" marker-end="url(#arr2)" />

<line x1="412" y1="142" x2="446" y2="142" stroke="`#111111`" stroke-width="2" marker-end="url(#arr2)" />

<text x="577" y="46" text-anchor="middle" font-weight="bold" fill="`#111111`">ZXY (upright)</text>

<rect x="555" y="80" width="44" height="140" fill="`#fcbba1`" stroke="`#cb181d`" stroke-width="1.5" />

<line x1="555" y1="92" x2="599" y2="92" stroke="`#cb181d`" />

<line x1="555" y1="104" x2="599" y2="104" stroke="`#cb181d`" />

<line x1="555" y1="116" x2="599" y2="116" stroke="`#cb181d`" />

<line x1="555" y1="128" x2="599" y2="128" stroke="`#cb181d`" />

<line x1="555" y1="140" x2="599" y2="140" stroke="`#cb181d`" />

<line x1="555" y1="152" x2="599" y2="152" stroke="`#cb181d`" />

<line x1="555" y1="164" x2="599" y2="164" stroke="`#cb181d`" />

<line x1="555" y1="176" x2="599" y2="176" stroke="`#cb181d`" />

<line x1="555" y1="188" x2="599" y2="188" stroke="`#cb181d`" />

<line x1="555" y1="200" x2="599" y2="200" stroke="`#cb181d`" />

<line x1="555" y1="212" x2="599" y2="212" stroke="`#cb181d`" />

<line x1="577" y1="78" x2="577" y2="54" stroke="`#111111`" stroke-width="2" marker-end="url(#arr2)" />

<line x1="577" y1="222" x2="577" y2="246" stroke="`#111111`" stroke-width="2" marker-end="url(#arr2)" />

<g fill="#111111" text-anchor="middle">
<text x="110" y="276">Layers parallel to load</text>
<text x="110" y="292">Strength set by roads</text>
<text x="110" y="308">Typically strongest</text>
<text x="350" y="276">Layers parallel to load</text>
<text x="350" y="292">Interfaces loaded in shear</text>
<text x="350" y="308">Between flat and upright</text>
<text x="577" y="276">Layers normal to load</text>
<text x="577" y="292">Strength set by interlayer bonds</text>
<text x="577" y="308">Typically weakest</text>
</g>
</svg>

### Process Parameters

| Parameter | Direction for stronger interlayer bond | Mechanism | Trade-off |
| --- | --- | --- | --- |
| Nozzle temperature | Raise by roughly 5 to 15 °C above the lowest clean setting | Hotter interface, longer time above $T_g$, lower viscosity | Stringing, sag, loss of fine detail, degradation at the extremes |
| Part cooling fan | Reduce, or turn off for structural parts | Lower $h_c$, longer $\tau$ | Poorer overhangs, bridging and small features |
| Chamber / ambient temperature | Raise (enclosure or active heating) | Smaller $\Delta T$, slower interface cooling, less warp | Heat creep, electronics and motor limits |
| Layer height | Moderate (about 50 to 75% of nozzle diameter) | Thicker roads cool more slowly, but $\phi$ falls as $h$ approaches $w$ | Resolution versus bond quality |
| Line width | Raise (about 110 to 150% of nozzle diameter) | Raises $\phi = (w-h)/w$ and bonded area | Detail and dimensional accuracy |
| Print speed | Non-monotonic | Slower speed lengthens layer time (cooler interfaces) but avoids flow lag and under-extrusion | Must stay below the maximum volumetric flow of the hotend |
| Minimum layer time | Use the shortest value that avoids distortion | Short layer times keep interfaces hot | Small parts can overheat and deform |
| Flow ratio | Calibrated (small positive deviation sometimes helps) | Fills junction voids, pressurizes necks | Over-extrusion hurts accuracy |
| Nozzle diameter | Larger | Greater thermal mass and bonded area | Needs higher temperature and flow capacity |
| Filament moisture | Dry | Avoids steam voids and unstable extrusion | Needs drying equipment |
| Raster / infill orientation | Align roads with the principal load | Uses the strong direction | Constrains infill and appearance |
| Perimeter count | Increase | More continuous load paths, fewer perimeter/infill interfaces | Time and material |

### Slicer Settings and G-code

Setting names differ between slicers and versions. As examples, Cura exposes Minimum Layer Time and Fan Speed, PrusaSlicer exposes Cooling settings under Filament, and OrcaSlicer groups similar controls under Cooling and Strength. Check your version.

A practical starting profile for functional (load-bearing) PETG or ABS-type parts:

| Setting | Starting point |
| --- | --- |
| Layer height | 0.2 to 0.28 mm on a 0.4 mm nozzle |
| Line width | 0.45 to 0.5 mm |
| Nozzle temperature | Upper-middle of the filament's recommended range |
| Part cooling fan | 0 to 30% (ABS/ASA, nylon, PC: off or near off) |
| Wall count | 3 to 5 |
| Infill | 30 to 60%, with a pattern that supports the load |
| Flow ratio | Calibrated value |
| Minimum layer time | 5 to 10 s, with low fan |

[Inference] These are starting points to test, not recommendations for every printer.

Chamber control examples (Marlin, if a chamber heater is configured):

```gcode
M141 S50     ; set chamber target to 50 C
M191 S50     ; wait for chamber to reach 50 C
M106 S0      ; part cooling fan off
```

Klipper chamber heaters depend on the printer configuration, for example:

```gcode
SET_HEATER_TEMPERATURE HEATER=chamber_heater TARGET=50
```

Check the heater name in your own configuration. A passive enclosure with a heated bed commonly reaches 35 to 50 °C [Unverified: setup-dependent]. Stay within the temperature ratings of motors, electronics and cables.

### Material Considerations

| Material | Approx. $T_g$ (°C) | Interlayer behavior | Notes |
| --- | --- | --- | --- |
| PLA | 55–65 | Good bonding if hot, moderate sensitivity to cooling | Short time window above $T_g$; high fan reduces Z strength |
| PETG | ~80 | Often good bonding, ductile | Wide temperature tolerance, prone to stringing |
| ABS / ASA | 100–105 | Good bonding when warm, poor when cooled | Needs an enclosure; cooling and drafts cause layer splitting |
| PC | 145–150 | Excellent when hot, very sensitive to cooling | Needs high-temperature hotend and heated chamber |
| Nylon (PA) | ~40–60 (dry) | Semi-crystalline, crystallization shrinkage | Hygroscopic; moisture strongly degrades bonds |
| PP | about −10 to 0 | Semi-crystalline, adheres poorly even to itself if cooled | Warps heavily, needs a warm chamber |
| TPU | varies | Soft segments bond well, anisotropy is mild | Slow printing, direct drive preferred |

These transition temperatures are approximate and vary by grade, additives and moisture. For semi-crystalline polymers the relevant temperature for the model above is closer to the crystallization onset than to $T_g$, and crystallization during cooling adds shrinkage stress at the interfaces [Unverified: grade-dependent].

### Fibre-Filled and Reinforced Filaments

- Short fibres (carbon or glass) align along the extrusion direction. This raises XY stiffness and strength and often increases anisotropy, because the fibres do not cross the layer interface.
- Fibre content raises viscosity and reduces interfacial polymer mobility, so interlayer strength can be lower than that of the unfilled polymer [Unverified: varies by product].
- Abrasive fillers wear brass nozzles. Hardened steel or other wear-resistant nozzles change thermal behavior slightly, so re-tune temperature after a nozzle change.
- Continuous-fibre systems (a separate technology) raise the load-bearing capacity along fibre paths but do not by themselves fix weak Z-direction interfaces.

### Controlling Anisotropy by Design and Orientation

1. **Align load with roads.** Place the print orientation so tensile, bending and shear loads run along roads. Avoid designs where interlayer interfaces carry tension.
2. **Use perimeters as the primary load path.** Walls are continuous roads. Increase wall count before increasing infill for most functional parts.
3. **Break up long weak planes.** For tall thin parts that must be loaded in Z, add fillets, ribs and gussets that increase the bonded cross-section.
4. **Split and reassemble.** Printing a part as several flat pieces and joining them with fasteners, adhesive or interlocking features moves the load into the strong direction.
5. **Use cross-layer raster angles.** Alternating 0/90 or ±45 patterns reduce in-plane anisotropy.
6. **Avoid stress risers at layer lines.** Rounded transitions, generous fillets and chamfers reduce peak stress at interfaces.
7. **Embed fasteners and inserts with care.** Keep loaded bosses oriented so the screw axis is not parallel to the Z build direction when the bolt places the layers in tension.
8. **Consider research-stage approaches.** Non-planar and conical slicing, interlocking or sinusoidal layer interfaces, in-situ local heating of the interface (laser or infrared pre-heating) and Z-direction reinforcement are active research topics. Availability and benefits vary.

### Post-Processing

- **Annealing:** Heating a printed part above $T_g$ for a period can raise crystallinity in semi-crystalline polymers such as PLA and relax residual stress, which can improve heat resistance and sometimes interlayer strength. Shrinkage and warping are common, so support the part and test dimensional change. Reported temperatures and times vary widely, for example roughly 60 to 100 °C for 30 to 120 min for PLA [Unverified: results depend on grade, geometry and heating method].
- **Solvent or vapor welding:** Surface treatments such as acetone smoothing for ABS can fuse the outer skin, improving surface sealing more than internal bonding. They can also weaken or distort parts, and solvents require ventilation and fire safety.
- **Coatings and impregnation:** Epoxy or resin coatings can seal surface voids and add some strength, but they do not repair weak internal bonds.

### Testing and Characterization

#### Mechanical Tests

| Test | Typical standard | Purpose |
| --- | --- | --- |
| Tensile | ASTM D638 (Types I, IV, V), ISO 527-2 | Strength, modulus and elongation per orientation |
| Flexural | ASTM D790, ISO 178 | Bending strength; sensitive to the outer layer interfaces |
| Impact | ASTM D256, ISO 179 | Notch sensitivity, interlayer brittleness |
| Short-beam shear | ASTM D2344 (a composites standard, applied by analogy) | Interlaminar shear strength |
| Specimen and reporting practice | ASTM F2971, ISO/ASTM 52921 | Orientation naming and reporting of AM specimens |

Verify the standards and editions that apply to your use case.

#### Procedure

1. Print specimens of each orientation (XYZ, XZY, ZXY) on the same plate in randomized positions to avoid location bias.
2. Dry the filament, calibrate flow, and keep all other parameters fixed.
3. Condition specimens at a consistent temperature and humidity, and test at a constant rate.
4. Test at least five specimens per condition, and report the mean, standard deviation and failure location.
5. Compute $A = \sigma_Z/\sigma_{XY}$ with propagated uncertainty.
6. Change one parameter at a time between series (for example, nozzle temperature in 5 °C steps, or fan speed in 25% steps).

#### Microstructure and Failure Analysis

- **Fractography:** Smooth, flat interlayer separation indicates poor healing. Fibrillated or ductile surfaces indicate a good weld.
- **Density / porosity:** Archimedes density compared with bulk density gives porosity:

$$\text{porosity} = 1 - \frac{\rho_{part}}{\rho_{bulk}}$$

- **Sectioning and microscopy:** Polish or cut cross-sections to measure neck widths and void sizes directly.
- **X-ray CT:** Reveals internal voids and seam defects (where available).
- **Thermal imaging:** An infrared camera shows the surface temperature of the previous layer at the moment of deposition and can be compared with the model's $T_{prev}$ values, with care for emissivity.

### Diagnostic Workflow

```mermaid
flowchart TD
    A["Weak Z strength or delamination"] --> B{"Filament dry and extrusion calibrated?"}
    B -- "No" --> B1["Dry filament, calibrate flow and temperature"] --> A
    B -- "Yes" --> C{"Fan or drafts cooling the part?"}
    C -- "Yes" --> C1["Reduce fan, enclose, raise chamber temperature"] --> D["Retest orientation series"]
    C -- "No" --> E{"Nozzle temperature at low end of range?"}
    E -- "Yes" --> E1["Raise in 5 C steps, watch stringing and sag"] --> D
    E -- "No" --> F{"Bonded fraction low? Narrow lines or tall layers"}
    F -- "Yes" --> F1["Widen lines, reduce layer height, check flow ratio"] --> D
    F -- "No" --> G{"Large part with long layer times?"}
    G -- "Yes" --> G1["Increase temperature, reduce fan, add chamber heat, consider printing hotter"] --> D
    G -- "No" --> H["Redesign orientation, add ribs, split part, consider annealing"]
    D --> I{"Anisotropy ratio acceptable?"}
    I -- "No" --> B
    I -- "Yes" --> J["Save profile and record settings"]
```

### Troubleshooting

| Symptom | Likely cause | Adjustment |
| --- | --- | --- |
| Layers split along visible lines under light load | Cold interface (low temperature, high fan, drafts) | Raise nozzle temperature, reduce fan, enclose the printer |
| Part delaminates only in tall thin sections | Narrow cross-section with high fan exposure, or shrinkage stress | Reduce fan, widen the section, add chamber heat |
| Delamination worse on large flat layers | Long layer times let the previous layer cool | Raise temperature, reduce fan, print multiple parts together to keep layers warm |
| Splits at corners or tall thin walls in ABS/ASA/PC | Thermal gradients and shrinkage | Chamber heating, no fan, a draft shield |
| Good strength in test but weak in service | Test-orientation mismatch, creep or fatigue at interfaces | Test in the service orientation, rotate part so loads follow roads |
| Gaps between perimeter and infill | Low flow, low overlap, mismatched line widths | Increase perimeter/infill overlap, check flow ratio |
| Brittle failure with smooth fracture surfaces | Wet filament, over-cooled interfaces, degraded material | Dry filament, increase temperature, use fresh filament |
| Bond improves then strings and sags appear | Temperature raised too far | Back off in 5 °C steps, retune retraction and cooling |
| Strength varies between plate positions | Uneven bed heating or drafts | Randomize test positions, shield the printer, check bed uniformity |

### Common Pitfalls

- Testing only in the XY orientation and assuming the result represents the part in service.
- Comparing parameter sets that differ in several variables at once, so the cause cannot be identified.
- Raising nozzle temperature indefinitely. Past a point, polymer degradation and dimensional loss outweigh the bond gain.
- Using fan cooling "to be safe" for structural parts, then blaming the filament for delamination.
- Treating model outputs with placeholder parameters as predictions rather than trend indicators.
- Confusing in-plane road adhesion (perimeter-to-infill, road-to-road) with interlayer adhesion. Both matter, and each fails differently.
- Ignoring moisture, especially for nylon, PETG and TPU.
- Annealing without allowing for shrinkage and warping.
- Printing a single small test part and judging bond quality, when short layer times make that case unrepresentative of large parts.

**Conclusion**

Interlayer bonding is a race between cooling and chain interdiffusion at every interface. The thermal history of the weld (nozzle temperature, layer time, convection and chamber temperature), the geometry of the road stack (line width, layer height, flow and voids), and the orientation of the part together set how close Z-direction strength comes to XY strength. The illustrative model shows the main trend: strong convection or long layer times can cut the healing fraction by a factor of two or more, while a warmer interface and lower cooling restore it. Measure the anisotropy ratio directly on specimens in each orientation, change one variable at a time, and design parts so the principal loads follow the roads rather than the layer interfaces.

**Related Topics**

- First layer adhesion and warping control
- Temperature, flow and retraction calibration
- Cooling strategy, fan control and minimum layer time
- Enclosures, chamber heating and thermal management
- Raster angle, infill patterns and wall strategy
- Fibre-filled and continuous-fibre reinforced composites
- Annealing, crystallinity and post-print heat treatment
- Mechanical testing standards for additively manufactured parts
- Non-planar slicing and interlocking layer interfaces
- Moisture management for hygroscopic filaments