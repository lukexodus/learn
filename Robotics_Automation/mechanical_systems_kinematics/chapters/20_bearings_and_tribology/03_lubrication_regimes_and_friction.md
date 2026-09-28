## Lubrication regimes and friction


### Overview

Tribology — the study of friction, wear, and lubrication between surfaces in relative motion — classifies the interaction between two lubricated surfaces into distinct **lubrication regimes**, each governed by different dominant physical mechanisms and each producing characteristically different friction, wear, and load-carrying behavior. Understanding these regimes and their transitions is foundational to both sliding contact (journal) bearing design and rolling contact bearing design, since both bearing families are ultimately tribological systems whose performance depends on which regime they operate in.

### The Stribeck Curve

The **Stribeck curve** is the standard graphical representation of how friction coefficient $\mu$ varies as a function of a dimensionless (or composite) operating parameter, typically plotted as:

$$\frac{\mu N}{P}$$

on the horizontal axis (viscosity $\mu$ × speed $N$ ÷ unit load $P$ — the same grouping that appears inside the Sommerfeld number used in journal bearing analysis), against friction coefficient on the vertical axis. The curve traces a characteristic shape: high friction at low values of $\mu N/P$, a steep decline through an intermediate region, a friction minimum, and then a gradual rise at high $\mu N/P$ values.

This single curve captures the transition through all three primary lubrication regimes as operating conditions (speed, load, viscosity) change.

### Boundary Lubrication

**Physical mechanism:** at low speed, high load, or insufficient lubricant viscosity/supply, the fluid film separating the two surfaces is too thin (often on the order of molecular dimensions or comparable to surface roughness) to prevent direct contact between surface asperities (microscopic roughness peaks). Load is carried substantially or entirely by these asperity contacts rather than by fluid pressure.

**Friction characteristics:** friction coefficient is relatively high (commonly in the range of $\mu \approx 0.1$–$0.3$ for typical lubricated metal-on-metal boundary contact, though highly dependent on the specific boundary additive chemistry) and largely governed by the shear strength of thin adsorbed molecular films and any chemically-formed boundary films (from anti-wear or extreme-pressure additives) rather than by bulk fluid viscosity.

**Boundary additives:** lubricant formulations rely on **anti-wear (AW)** and **extreme-pressure (EP)** additives that chemically react with the metal surface under the high local pressure and temperature at asperity contacts, forming a sacrificial, low-shear-strength surface film (e.g., zinc dialkyldithiophosphate, ZDDP, is a widely used AW additive; various sulfur- and phosphorus-based compounds serve as EP additives). [Unverified] The specific chemistry, effectiveness, and film-forming temperature range of these additives is highly formulation-specific and governed by ongoing lubricant chemistry development, so selection of an appropriate lubricant for a boundary-lubrication-dominated application should reference current lubricant manufacturer specifications rather than generic additive names alone.

**Typical occurrence:** startup and shutdown of hydrodynamic bearings (before/after a full film is established), heavily loaded low-speed gear meshes, and any sliding contact operating persistently at low $\mu N/P$.

### Mixed (Partial) Lubrication

**Physical mechanism:** an intermediate regime where the fluid film is thick enough to carry a substantial portion of the load hydrodynamically, but asperity peaks still make intermittent contact, so load is shared between fluid film pressure and residual asperity contact.

**Friction characteristics:** friction coefficient decreases through this regime as $\mu N/P$ increases (more of the load is carried by the fluid film, reducing the asperity-contact contribution to friction), following the descending portion of the Stribeck curve. Wear rate also generally decreases through this regime as asperity contact frequency diminishes, though it does not reach zero until full-film conditions are established.

**Typical occurrence:** many real-world gear and cam-follower contacts operate persistently in the mixed regime rather than achieving full-film separation, because the combination of high contact pressure and limited entrainment speed at these conliformal/non-conformal contacts often prevents a fully separating film — this is why gear and cam surface finish, hardness, and boundary additive performance remain critical design considerations even in well-lubricated systems.

### Full-Film (Hydrodynamic and Elastohydrodynamic) Lubrication

**Hydrodynamic lubrication (conformal contacts):** at sufficiently high $\mu N/P$, the fluid film fully separates the surfaces, and friction is governed purely by viscous shearing of the lubricant film — no asperity contact occurs, and (in principle) zero wear results. This is the target operating regime for journal bearings, as covered in sliding contact bearing design, where the load-carrying wedge action described by the Reynolds equation generates sufficient film pressure at normal operating speeds.

**Friction characteristics in the full-film regime:** friction coefficient is typically very low ($\mu \approx 0.001$–$0.01$ for well-designed hydrodynamic bearings) and, notably, **increases slightly with increasing $\mu N/P$** past the friction minimum — this is because viscous shear losses in the film scale with speed and viscosity, so a thicker/faster film, while safer against asperity contact, dissipates more energy through fluid shear. This is the physical reason the Stribeck curve rises again on its right-hand side rather than friction continuing to decrease indefinitely with speed.

**Elastohydrodynamic lubrication (EHL) — non-conformal contacts:** for highly loaded, non-conformal (line or point) contacts such as gear teeth, rolling bearing elements, and cam-follower pairs, classical hydrodynamic theory (which assumes rigid surfaces and constant viscosity) breaks down because contact pressures are high enough to cause both:

- **Elastic deformation** of the contacting surfaces (flattening the contact zone, similar in concept to Hertzian contact stress analysis), and
- **Piezoviscous** lubricant behavior — viscosity increases dramatically (often by several orders of magnitude) under the extreme local pressure within the contact zone.

These two effects together allow a thin but coherent lubricant film (typically on the order of tens to a few hundred nanometers) to form and separate the surfaces even under contact pressures that would instantly collapse a classical hydrodynamic film — this is the operative lubrication mechanism inside rolling-element bearings and gear tooth meshes, distinct from the thick-film hydrodynamic mechanism in journal bearings despite both being "full-film" regimes.

**EHL film thickness (Dowson-Higginson type formula, simplified functional form):**

$$h_{\min} \propto U^{0.7}\, G^{0.54}\, W^{-0.13}$$

where $U$ is a dimensionless speed parameter, $G$ is a dimensionless materials parameter (incorporating the piezoviscosity coefficient and elastic modulus), and $W$ is a dimensionless load parameter. [Unverified] This is a simplified representation of the general functional form found in EHL film thickness correlations; the specific numerical coefficients and exponents vary between different published EHL formulas (Dowson-Higginson, Hamrock-Dowson, and others), each calibrated for particular contact geometries (line vs. point contact), so a specific design calculation should reference the applicable published correlation and its stated range of validity rather than this generalized form.

**Key EHL design insight:** film thickness in EHL contacts is remarkably **insensitive to load** (the weak $W^{-0.13}$ exponent) compared to its sensitivity to speed and lubricant properties — meaning that increasing load on a gear tooth or bearing element contact reduces film thickness only modestly, while a drop in speed or a reduction in lubricant viscosity (e.g., from overheating) can reduce film thickness much more significantly and disproportionately increase wear risk.

### Friction Coefficient Ranges by Regime (Representative)

| Regime | Typical Friction Coefficient | Wear Risk | Governing Mechanism |
| --- | --- | --- | --- |
| Boundary | 0.1 – 0.3 | High | Asperity contact, boundary additive films |
| Mixed | 0.01 – 0.1 (transitional) | Moderate, decreasing | Partial fluid film + intermittent asperity contact |
| Hydrodynamic (full film, conformal) | 0.001 – 0.01 | Very low (ideally none) | Viscous shear of separating fluid film |
| Elastohydrodynamic (full film, non-conformal) | 0.01 – 0.1 (higher than hydrodynamic due to high shear rates/piezoviscosity) | Low if film maintained | Elastic deformation + piezoviscous film |

[Unverified] These ranges are broadly representative figures drawn from tribology reference literature; actual values for any specific lubricant-surface combination depend on surface finish, additive chemistry, temperature, and load/speed specifics, and should be confirmed through bearing or lubricant testing/manufacturer data for design-critical applications.

### Design Implications Across Regimes

Because most bearing and gear systems transition through multiple regimes during a normal operating cycle (e.g., a journal bearing starts in boundary lubrication at rest, passes through mixed lubrication during spin-up, and reaches full-film hydrodynamic lubrication only at running speed), design attention must address:

1. **Startup/shutdown wear protection** — since boundary lubrication conditions are unavoidable during these transients, surface treatments (running-in coatings), boundary additive-rich lubricants, or auxiliary lubrication (pre-lube pumps in large turbine bearings) are used to minimize wear during these periods.
2. **Sustained mixed-regime operation** — where full-film separation cannot be achieved even at rated operating speed (common in heavily loaded gear meshes and cam-follower systems), surface hardness, finish quality, and EP/AW additive performance become the primary wear-control levers rather than attempting to force full-film hydrodynamic behavior.
3. **Full-film regime margin** — ensuring adequate film thickness margin above combined surface roughness across the expected range of speed, load, and temperature (viscosity) variation the system will encounter in service, since a design that only just achieves full-film separation at nominal conditions may fall back into mixed/boundary lubrication under a load spike, speed reduction, or lubricant overheating event.

### Illustration — The Stribeck Curve

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" font-family="sans-serif">
<text x="320" y="26" text-anchor="middle" font-size="17" font-weight="bold">Stribeck Curve: Friction vs. Lubrication Regime (svg_diagram)</text>
<line x1="90" y1="300" x2="580" y2="300" stroke="#333" stroke-width="2" />
<line x1="90" y1="300" x2="90" y2="60" stroke="#333" stroke-width="2" />
<text x="335" y="325" text-anchor="middle" font-size="12">μN / P →</text>
<text x="50" y="180" text-anchor="middle" font-size="12" transform="rotate(-90 50 180)">Friction coefficient μ →</text>
<path d="M 100 100 Q 180 280 280 290 Q 380 295 480 250 Q 540 220 570 190" fill="none" stroke="#2b5d8a" stroke-width="3" />
<line x1="180" y1="60" x2="180" y2="300" stroke="#999" stroke-dasharray="4,3" />
<line x1="380" y1="60" x2="380" y2="300" stroke="#999" stroke-dasharray="4,3" />

<text x="130" y="80" text-anchor="middle" font-size="12" fill="`#c0392b`">Boundary</text>

<text x="270" y="80" text-anchor="middle" font-size="12" fill="`#a84300`">Mixed</text>

<text x="480" y="80" text-anchor="middle" font-size="12" fill="`#1a7a3c`">Hydrodynamic / EHL</text>

<circle cx="290" cy="291" r="5" fill="#1a7a3c" />
<text x="330" y="310" font-size="11" fill="#1a7a3c">Friction minimum</text>
</svg>

### Lubrication Regime Assessment Flow

```mermaid
flowchart TD
    A[Identify contact type: conformal e.g. journal bearing, or non-conformal e.g. gear/rolling element] --> B[Estimate operating mu, N, P across full duty cycle including startup]
    B --> C{muN/P consistently high across duty cycle?}
    C -->|Yes, conformal contact| D[Full hydrodynamic film expected: verify h_min via Reynolds/Sommerfeld analysis]
    C -->|Yes, non-conformal contact| E[EHL film expected: verify h_min via EHL correlation, check against roughness]
    C -->|No, low or variable muN/P| F[Boundary or mixed regime unavoidable at some point in cycle]
    F --> G[Select lubricant with adequate AW/EP additive package]
    G --> H[Specify surface hardness/finish to manage asperity wear]
    D --> I[Confirm margin above roughness across load/speed/temperature range]
    E --> I
    H --> I
```

**Related Topics**

- Sommerfeld number and journal bearing hydrodynamic design
- Elastohydrodynamic lubrication in gear tooth and rolling bearing contacts
- Anti-wear and extreme-pressure lubricant additive chemistry
- Surface roughness measurement and its role in film thickness margin
- Wear mechanisms: adhesive, abrasive, fatigue (pitting/spalling), and corrosive wear
- Lubricant viscosity grading (ISO VG, SAE) and viscosity-temperature behavior