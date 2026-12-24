## Polymer Melt Flow and Rheology


### Overview

Rheology is the study of how materials deform and flow under applied stress. In polymer additive manufacturing (AM), rheology governs whether a material can be extruded through a nozzle, how a deposited road spreads and bonds to its neighbors, how powder particles coalesce during sintering, how a photopolymer resin recoats, and how a jetted droplet spreads on a substrate. Polymer melts and resins are viscoelastic: they exhibit both viscous (liquid-like) and elastic (solid-like) responses, and their behavior depends strongly on shear rate, temperature, time scale, molecular weight, and composition.

This reference covers viscosity models, temperature dependence, viscoelasticity, extensional flow, flow through nozzles and channels, filled-polymer rheology, measurement techniques, and process-specific implications for material extrusion (FFF/FDM and pellet extrusion), polymer powder bed fusion, vat photopolymerization, material jetting, and direct ink writing. Numerical values are typical order-of-magnitude figures that vary with material grade, molecular weight, and conditions.

**Key Points**

- Most polymer melts are **shear-thinning**: viscosity decreases as shear rate increases, with a Newtonian plateau at low shear rates.
- Viscosity depends strongly on temperature, following Arrhenius behavior well above the glass transition temperature $T_g$ and WLF behavior closer to $T_g$.
- Zero-shear viscosity scales approximately with molecular weight as $\eta_0 \propto M_w^{1}$ below the entanglement threshold and $\eta_0 \propto M_w^{3.4}$ above it.
- Viscoelasticity produces die swell, melt fracture, and time-dependent stress relaxation, all of which affect dimensional accuracy in extrusion.
- Interlayer bond strength in extrusion and neck growth in powder sintering depend on the time the polymer remains in a mobile state, which is controlled by rheology and thermal history together.
- Fillers (carbon fiber, glass fiber, nanoparticles) increase viscosity, introduce yield-stress behavior, and induce flow-direction-dependent fiber orientation.

### Fundamental Concepts

**Shear Flow Definitions**

For simple shear between parallel plates, the shear stress $\tau$, shear rate $\dot{\gamma}$, and viscosity $\eta$ are related by:

$$\tau = \eta \, \dot{\gamma}$$

For a Newtonian fluid $\eta$ is constant. For polymer melts, the **apparent viscosity** $\eta(\dot{\gamma}) = \tau / \dot{\gamma}$ varies with shear rate.

**Newtonian, Shear-Thinning, Shear-Thickening, and Yield-Stress Fluids**

| Behavior | Stress–Rate Relationship | Typical AM Example |
| --- | --- | --- |
| Newtonian | $\tau = \eta\dot{\gamma}$, $\eta$ constant | Low-viscosity photopolymer resins, many inkjet fluids |
| Shear-thinning (pseudoplastic) | $\eta$ decreases with $\dot{\gamma}$ | Thermoplastic melts in FFF, filled resins |
| Shear-thickening (dilatant) | $\eta$ increases with $\dot{\gamma}$ | Some concentrated suspensions [Inference] |
| Bingham / Herschel–Bulkley (yield stress) | Flow only above a critical stress $\tau_y$ | Direct ink writing inks, highly filled pastes, gel-like resins |

**Shear Rate in Common AM Flows**

| Process Region | Typical Shear Rate Range (1/s) |
| --- | --- |
| FFF nozzle flow | ~$10^2$ – $10^4$ |
| FFF road spreading and bonding after deposition | ~$10^{-2}$ – $10^{1}$ [Inference] |
| Polymer powder coalescence (sintering) | Very low, effectively quasi-static |
| Vat photopolymerization recoating | ~$10^{0}$ – $10^{2}$ |
| Inkjet / material jetting through nozzle | ~$10^{4}$ – $10^{6}$ |
| Direct ink writing through tapered nozzle | ~$10^{1}$ – $10^{3}$ |

### Viscosity Models

**Power-Law (Ostwald–de Waele)**

$$\eta = K \dot{\gamma}^{\,n-1}$$

where $K$ is the consistency index and $n$ is the power-law index ($n < 1$ for shear-thinning). The model is simple and widely used for nozzle flow estimates, but it fails at very low and very high shear rates where plateaus appear.

**Carreau–Yasuda Model**

$$\eta(\dot{\gamma}) = \eta_\infty + \left(\eta_0 - \eta_\infty\right)\left[1 + \left(\lambda \dot{\gamma}\right)^a\right]^{\frac{n-1}{a}}$$

where $\eta_0$ is the zero-shear viscosity, $\eta_\infty$ is the infinite-shear viscosity (often neglected for polymer melts), $\lambda$ is a characteristic relaxation time, $a$ is a transition-width parameter (Carreau is $a = 2$), and $n$ is the power-law index in the shear-thinning region.

**Cross Model**

$$\eta(\dot{\gamma}) = \frac{\eta_0}{1 + \left(\lambda \dot{\gamma}\right)^{1-n}}$$

**Herschel–Bulkley Model (Yield Stress)**

$$\tau = \tau_y + K \dot{\gamma}^{\,n}, \qquad \tau > \tau_y$$

Used for filled inks, pastes, and gelled resins where flow begins only after a critical stress is exceeded.

**Model Selection Guidance**

| Model | Strengths | Limitations |
| --- | --- | --- |
| Power-law | Analytical solutions for pipe/nozzle flow | No plateaus; inaccurate outside the fitted range |
| Cross / Carreau–Yasuda | Captures zero-shear plateau and shear-thinning | More parameters; needs wide-range data |
| Herschel–Bulkley | Yield stress and shear-thinning | Yield stress is method-dependent [Inference] |

### Temperature and Pressure Dependence

**Arrhenius Behavior**

At temperatures well above $T_g$ (typically beyond roughly $T_g + 100$ K for many polymers), viscosity follows:

$$\eta(T) = \eta_{ref} \exp\left[\frac{E_a}{R_g}\left(\frac{1}{T} - \frac{1}{T_{ref}}\right)\right]$$

where $E_a$ is the flow activation energy and $R_g$ is the gas constant. Polymers with stiff backbones (polycarbonate, PEI) generally show higher activation energies than flexible-chain polymers (polyethylene), so their viscosity is more temperature-sensitive.

**Williams–Landel–Ferry (WLF) Behavior**

Near $T_g$, free-volume effects dominate and the shift factor $a_T$ follows:

$$\log_{10} a_T = -\frac{C_1 \left(T - T_{ref}\right)}{C_2 + \left(T - T_{ref}\right)}$$

where $C_1$ and $C_2$ are material constants (the "universal" values of about 17.44 and 51.6 K apply when $T_{ref} = T_g$, but fitted values are preferred). The shift factor enables **time–temperature superposition (TTS)**: rheological data at different temperatures collapse onto a single master curve by shifting along the frequency or rate axis.

**Combined Temperature–Shear Model**

Viscosity is often written as the product of a temperature shift and a shear-rate function:

$$\eta(T, \dot{\gamma}) = a_T \, \eta_{ref}\left(a_T \dot{\gamma}\right)$$

**Pressure Dependence**

Viscosity increases with pressure because free volume decreases. The effect is commonly modeled as $\eta \propto \exp(\beta_p P)$ and matters in high-pressure processes such as injection molding and, to a lesser extent, high-speed or small-nozzle extrusion. [Inference] In typical FFF nozzle pressures (on the order of a few MPa to tens of MPa), pressure dependence is usually secondary to temperature and shear effects.

### Molecular Structure Effects

**Molecular Weight and Entanglement**

Zero-shear viscosity depends on weight-average molecular weight $M_w$:

$$\eta_0 = \begin{cases} k_1 M_w & M_w < M_c \\ k_2 M_w^{3.4} & M_w > M_c \end{cases}$$

where $M_c$ is the critical molecular weight for entanglement. The 3.4 exponent is an empirical value that applies to many linear polymers and is commonly reported between about 3.4 and 3.6.

**Molecular Weight Distribution**

A broader distribution increases shear sensitivity and can shift the onset of shear thinning to lower rates. Narrow distributions show a sharper Newtonian-to-power-law transition.

**Branching**

Long-chain branching increases zero-shear viscosity and strain hardening in extension, while reducing viscosity at high shear rates relative to linear analogues of similar $M_w$.

**Thermo-Oxidative and Hydrolytic Degradation**

Molecular weight change alters rheology and therefore process behavior:

- **Chain scission** (for example, hydrolysis in polyamides, polyesters, and polycarbonate with moisture) decreases $M_w$ and viscosity.
- **Crosslinking or chain extension** (for example, post-condensation in reused polyamide powder in powder bed fusion) increases $M_w$ and viscosity.

Moisture content control is therefore a rheology control issue. Hygroscopic filaments such as nylon, PETG, and PVA require drying prior to extrusion.

### Viscoelasticity

**Maxwell Model**

A single-element Maxwell model combines a spring (modulus $G$) and dashpot (viscosity $\eta$) in series:

$$\tau_{rel} = \frac{\eta}{G}, \qquad \sigma(t) = \sigma_0 \exp\left(-\frac{t}{\tau_{rel}}\right)$$

Real polymers exhibit a spectrum of relaxation times, described by a generalized Maxwell model:

$$G(t) = \sum_{i=1}^{N} G_i \exp\left(-\frac{t}{\tau_i}\right)$$

**Small-Amplitude Oscillatory Shear (SAOS)**

Applying a sinusoidal strain $\gamma(t) = \gamma_0 \sin(\omega t)$ yields:

- **Storage modulus** $G'(\omega)$: elastic (stored) energy.
- **Loss modulus** $G''(\omega)$: viscous (dissipated) energy.
- **Complex viscosity** $\eta^*(\omega) = \dfrac{\sqrt{G'^2 + G''^2}}{\omega}$.
- **Loss tangent** $\tan\delta = G''/G'$.

The **Cox–Merz rule** empirically relates complex viscosity to steady shear viscosity for many unfilled polymer melts:

$$\eta^*(\omega) \approx \eta(\dot{\gamma})\Big|_{\dot{\gamma} = \omega}$$

[Inference] The Cox–Merz rule often fails for filled polymers, polymer blends, and systems with strong structure formation, so it should be verified for such materials.

**Terminal Region and Crossover**

At low frequencies in the terminal region, a linear polymer melt shows $G' \propto \omega^2$ and $G'' \propto \omega$. The crossover frequency where $G' = G''$ gives a characteristic relaxation time, $\tau \approx 1/\omega_c$.

**Dimensionless Numbers**

| Number | Definition | Meaning |
| --- | --- | --- |
| Weissenberg | $Wi = \lambda \dot{\gamma}$ | Ratio of elastic to viscous effects in steady shear |
| Deborah | $De = \dfrac{\lambda}{t_{process}}$ | Ratio of material relaxation time to process time scale |
| Reynolds | $Re = \dfrac{\rho v D}{\eta}$ | Inertia versus viscous forces; $Re \ll 1$ in nearly all polymer melt flows |
| Capillary | $Ca = \dfrac{\eta v}{\gamma_s}$ | Viscous versus surface tension forces |
| Ohnesorge | $Oh = \dfrac{\eta}{\sqrt{\rho \gamma_s L}}$ | Viscous versus inertial and surface tension forces, key for jetting |

Polymer melt flows are almost always creeping flows ($Re \ll 1$), so inertia is negligible and flow is dominated by viscous and elastic stresses.

### Extensional Flow

Flow through contractions, such as a filament entering the nozzle cone, involves extensional (stretching) deformation as well as shear.

**Extensional Viscosity**

The steady uniaxial extensional viscosity is:

$$\eta_E = \frac{\sigma_E}{\dot{\varepsilon}}$$

For a Newtonian fluid, the Trouton ratio is $\eta_E / \eta = 3$. Polymer melts often exceed this value significantly and can show strain hardening, particularly branched polymers.

**Consequences in AM**

- **Entrance pressure drop:** Extensional stresses at the nozzle contraction add to the shear pressure drop and can be a substantial contribution in short-land or conical nozzles.
- **Die swell (extrudate swell):** Elastic recovery on exit causes the extrudate to swell beyond the nozzle diameter. The swell ratio $B = D_{extrudate}/D_{nozzle}$ generally increases with shear rate and decreases with longer nozzle land length (more relaxation time in the die).
- **Melt fracture:** Above a critical wall shear stress (commonly on the order of $10^5$ Pa for many polymers), surface defects such as sharkskin or gross distortion occur. [Inference] The onset depends on polymer, die geometry, and temperature, and is not always a significant factor at the lower throughput of desktop FFF.

### Flow in Nozzles and Channels

**Pressure Drop for Power-Law Fluids in a Circular Capillary**

For a power-law fluid in a capillary of radius $R$ and length $L$ at volumetric flow rate $Q$, the pressure drop is:

$$\Delta P = \frac{2 K L}{R}\left(\frac{3n + 1}{n}\cdot\frac{Q}{\pi R^3}\right)^{n}$$

**Wall Shear Rate**

The apparent (Newtonian) wall shear rate is:

$$\dot{\gamma}_{a} = \frac{4Q}{\pi R^3}$$

and the **Rabinowitsch correction** gives the true wall shear rate for non-Newtonian fluids:

$$\dot{\gamma}_{w} = \frac{3n + 1}{4n}\,\dot{\gamma}_a$$

**Bagley Correction**

Entrance effects are separated from fully developed flow by measuring pressure drop across capillaries of different $L/D$ at the same rate and extrapolating to $L/D = 0$. The intercept is the entrance pressure drop $\Delta P_{ent}$, and the corrected wall shear stress is:

$$\tau_w = \frac{\left(\Delta P - \Delta P_{ent}\right) R}{2L}$$

**Filament Buckling and Driving Pressure in FFF**

In FFF, the solid filament acts as a piston. The maximum pressure it can generate is limited by the filament's buckling load, drive gear grip, and slippage. The Euler critical load for a slender filament column is:

$$F_{cr} = \frac{\pi^2 E I}{\left(K_e L_u\right)^2}$$

where $E$ is the filament modulus (temperature-dependent), $I$ is the area moment of inertia, $L_u$ is the unsupported length, and $K_e$ is the end-condition factor. Insufficient extrusion force relative to the pressure drop leads to under-extrusion, skipped steps, or filament grinding.

**Volumetric Flow Limit**

The maximum volumetric flow rate of an FFF hotend is limited by heat transfer into the filament (melt zone length) and by pressure drop through the nozzle. Higher flow rates require greater melt capacity, higher temperature, larger nozzle diameter, or lower-viscosity material, but higher temperatures risk degradation.

### Process-Specific Rheology

**Material Extrusion (FFF/FDM)**

Flow through the nozzle depends on viscosity at the nozzle temperature and wall shear rate. After deposition, the extrudate cools while bonding to adjacent material. Interlayer and inter-road adhesion arises from **polymer chain interdiffusion and reptation** across the interface while the temperature remains above $T_g$ (amorphous) or above crystallization onset (semi-crystalline).

The healing degree model expresses interface bond development:

$$D_h(t) = \left(\frac{t}{t_{rep}(T)}\right)^{1/4}$$

where $t_{rep}$ is the reptation time, which scales strongly with temperature through the same viscosity-temperature shift factors. [Inference] This relationship is a simplified scaling model; its quantitative accuracy depends on polymer system and thermal history.

The **road shape** after deposition results from competing effects of extrusion, surface tension, and gravity, with viscous sintering/coalescence between adjacent roads. The rate of neck growth between two roads is often modeled with the Frenkel equation (see next section).

**Polymer Powder Bed Fusion (SLS, MJF)**

Coalescence of molten particles is driven by surface tension and resisted by viscosity. The Frenkel model for neck growth between two equal spheres of radius $r_p$ is:

$$\left(\frac{x}{r_p}\right)^2 = \frac{3 \gamma_s}{2 \eta\, r_p}\, t$$

where $x$ is the neck radius, $\gamma_s$ is the surface tension, and $\eta$ is the viscosity. Frenkel's model assumes Newtonian viscous flow and small deformations. Extensions by Pokluda (coalescence with time-dependent radius) and Mazur–Hopper (viscoelastic effects) add realism.

**Key Points for Powder Bed Fusion**

- High zero-shear viscosity (high $M_w$) slows coalescence and can trap porosity.
- Reused powder with elevated $M_w$ can show poor coalescence, leading to a rough "orange peel" surface finish. [Inference] This is commonly attributed to increased viscosity, although powder morphology and other aging effects also contribute.
- The low shear regime means zero-shear viscosity, not the high-shear behavior measured in capillary rheometry, governs densification.

**Vat Photopolymerization**

Resin viscosity affects:

- Recoating speed and layer uniformity in top-down and bottom-up configurations.
- Separation (peel) forces in bottom-up systems, where viscous flow into the gap beneath a rising part generates suction-like forces.
- Resin flow into small features and channels.

Viscosity typically ranges from tens to a few thousand mPa·s at process temperature for many commercial resins, and is often reduced by warming the vat. Viscosity changes during cure: as conversion increases, viscosity rises rapidly, gelation occurs, and the material transitions from fluid to a solid network.

**Material Jetting and Inkjet**

Jettable fluids must fall within a printability window defined by the Ohnesorge number or its inverse, the $Z$ number:

$$Z = \frac{1}{Oh} = \frac{\sqrt{\rho\, \gamma_s\, a}}{\eta}$$

where $a$ is a characteristic length, typically the nozzle diameter. A commonly cited printable range is approximately $1 < Z < 10$, with low $Z$ causing viscous damping that prevents droplet ejection and high $Z$ causing satellite droplets. [Inference] These limits are empirical guidelines and vary between print head designs and fluids. Jetting viscosities are generally low, often on the order of 5 to 20 mPa·s at jetting temperature, which is why jettable photopolymers and waxes are heated.

**Direct Ink Writing (DIW) and Paste Extrusion**

DIW inks require a combination of shear-thinning (to extrude), a yield stress (to hold shape), and rapid structural recovery (thixotropy) after deposition. Herschel–Bulkley parameters and recovery time govern printability and filament shape retention.

### Filled and Composite Polymer Rheology

**Viscosity Increase with Filler Loading**

For suspensions of rigid spherical particles, the Einstein relation gives the dilute limit:

$$\eta_r = 1 + 2.5\,\phi$$

where $\eta_r = \eta_{susp}/\eta_{matrix}$ and $\phi$ is the filler volume fraction. At higher loadings the Krieger–Dougherty model applies:

$$\eta_r = \left(1 - \frac{\phi}{\phi_m}\right)^{-[\eta]\phi_m}$$

where $\phi_m$ is the maximum packing fraction and $[\eta]$ is the intrinsic viscosity (2.5 for spheres). Viscosity diverges as $\phi \to \phi_m$.

**Fiber Filled Systems**

- Short carbon and glass fibers increase viscosity more than spherical fillers at the same loading because of higher aspect ratio and fiber interaction.
- Fibers align with the flow direction during extrusion, producing anisotropic mechanical properties. Fiber orientation evolves through the nozzle and during deposition, and is often described by the Folgar–Tucker model with an orientation tensor $\mathbf{a}_2$. [Inference] Fiber breakage during compounding and extrusion reduces the effective aspect ratio and is a significant, material-dependent factor.
- Nozzle abrasion is a practical issue, and hardened steel or ruby-tipped nozzles are commonly used for filled filaments.

**Nanofillers**

Nanoclays, carbon nanotubes, and graphene can form percolated networks at low loadings, producing a low-frequency plateau in $G'$ and apparent yield stress. The percolation threshold depends on aspect ratio and dispersion quality.

**Effect on Die Swell and Surface Finish**

Fillers typically reduce die swell (by restricting elastic recovery) and may increase surface roughness of extruded roads.

### Semi-Crystalline Polymer Rheology

- **Above the melting temperature**, the melt behaves similarly to amorphous melts with viscosity governed by molecular weight and temperature.
- **Below the melting temperature but above $T_g$**, rapid crystallization dramatically increases viscosity as crystals form and act as physical crosslinks. Crystallization rate therefore controls the time window during which interfacial diffusion and coalescence are possible.
- **Non-isothermal crystallization** during cooling of deposited roads means that rheological and kinetic models must be coupled to describe bonding.

For amorphous polymers, viscosity rises continuously on cooling toward $T_g$, following WLF behavior, and bonding ceases when mobility is lost near $T_g$.

### Rheological Measurement Techniques

| Technique | Measures | Typical Range / Notes |
| --- | --- | --- |
| Rotational rheometer (parallel plate, cone-and-plate) | $\eta(\dot{\gamma})$, $G'$, $G''$, creep, stress relaxation | Low to moderate shear rates; temperature control; TTS master curves |
| Capillary rheometer | Viscosity at high shear rates (up to ~$10^5$ 1/s) | Bagley and Rabinowitsch corrections required; relevant to nozzle flow |
| Melt flow indexer (MFI / MVR) | Single-point melt flow rate (g/10 min) at specified temperature and load | Quality control; not sufficient for process modeling |
| Extensional rheometers (SER, filament stretching, Rheotens) | $\eta_E$, strain hardening | Specialized; useful for branching assessment |
| DMA | Temperature-dependent moduli, $T_g$ | Solid-state and near-$T_g$ behavior |
| DSC | $T_g$, $T_m$, crystallization, conversion | Complements rheology for thermal transitions |
| Photo-rheometer | Viscosity and modulus evolution during UV cure | Resin gelation and vitrification |
| Inline / in-nozzle pressure sensing | Process-relevant pressure and apparent viscosity | Research and monitoring settings |

**Measurement Practices**

- Dry hygroscopic polymers before testing to prevent hydrolytic degradation during measurement.
- Verify linear viscoelastic range with an amplitude sweep before frequency sweeps.
- Confirm thermal stability with a time sweep at constant temperature and frequency to detect degradation or crosslinking.
- Use plate gaps and geometries appropriate to the material, and account for wall slip in highly filled systems.

### Modeling and Simulation

| Approach | Captures | Notes |
| --- | --- | --- |
| Analytical capillary models | Pressure drop and shear rate in nozzle | Fast; limited to simple geometry |
| Generalized Newtonian CFD | Non-Newtonian viscosity with temperature dependence | Common in commercial and open-source solvers for nozzle flow |
| Viscoelastic CFD (Oldroyd-B, Giesekus, PTT, XPP) | Die swell, elastic effects, extensional response | More complex; requires relaxation spectrum |
| Free-surface flow (VOF, level-set, SPH) | Road shape, bead spreading, droplet spreading | Coupled with thermal fields |
| Thermo-rheological coupling | Interface temperature history and healing | Often coupled with reptation models |
| Particle/fiber orientation models | Fiber alignment and anisotropy | Folgar–Tucker and reduced-strain closure variants |
| Data-driven surrogates | Fast prediction of extrusion behavior | Require training data and validation |

**Example**

A minimal Python script that fits a Carreau model to illustrative viscosity data, applies an Arrhenius shift, and estimates nozzle pressure drop with a power-law approximation. All values are illustrative and not from a specific material.

```python
import numpy as np
from scipy.optimize import curve_fit

# Illustrative viscosity data at reference temperature (Pa.s)
shear_rate = np.array([1, 10, 100, 1e3, 1e4])          # 1/s
eta_data   = np.array([3000, 2400, 1100, 290, 70])     # Pa.s

def carreau(gd, eta0, lam, n):
    return eta0 * (1 + (lam * gd) ** 2) ** ((n - 1) / 2)

popt, _ = curve_fit(carreau, shear_rate, eta_data,
                    p0=[3000, 0.1, 0.4], maxfev=10000)
eta0, lam, n = popt
print(f"eta0={eta0:.0f} Pa.s, lambda={lam:.3f} s, n={n:.2f}")

# Arrhenius temperature shift
Ea = 60e3        # J/mol (illustrative)
Rg = 8.314
T_ref, T = 483.15, 503.15   # K
aT = np.exp(Ea / Rg * (1 / T - 1 / T_ref))
print(f"Shift factor aT = {aT:.3f}")

# Power-law capillary pressure drop using local power-law fit
# (using the fitted n; K obtained from viscosity at a reference shear rate)
gd_ref = 1e3
K = carreau(gd_ref, *popt) * gd_ref ** (1 - n) * aT
R = 0.2e-3       # nozzle radius, m
L = 1.0e-3       # land length, m
Q = 5e-9         # volumetric flow rate, m^3/s (about 5 mm^3/s)
dP = (2 * K * L / R) * ((3 * n + 1) / n * Q / (np.pi * R ** 3)) ** n
gw = (3 * n + 1) / (4 * n) * 4 * Q / (np.pi * R ** 3)
print(f"True wall shear rate = {gw:.0f} 1/s, dP = {dP/1e6:.2f} MPa")
```

**Output**

```text
eta0=..., lambda=..., n=...
Shift factor aT = ...
True wall shear rate = ... 1/s, dP = ... MPa
```

The printed values depend on the fit convergence and inputs. The example demonstrates the workflow: fit a shear-thinning model, shift it for temperature, then estimate nozzle wall shear rate and pressure drop. The power-law approximation is evaluated at a single reference shear rate, so accuracy decreases if the operating shear rate is far from $\dot{\gamma}_{ref}$.

### Rheology Diagram

The following raw SVG illustrates a typical shear-thinning viscosity curve with the AM process shear rate ranges overlaid.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" role="img" aria-label="Polymer melt viscosity versus shear rate with process windows">
<title>Polymer Melt Viscosity Curve and Process Windows (svg_diagram)</title>
<rect x="0" y="0" width="720" height="420" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">Polymer Melt Viscosity Curve and Process Windows (svg_diagram)</text>
<line x1="80" y1="350" x2="660" y2="350" stroke="#333" stroke-width="2" />
<line x1="80" y1="350" x2="80" y2="55" stroke="#333" stroke-width="2" />
<text x="370" y="395" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Shear rate (1/s, log scale)</text>
<text x="22" y="200" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111" transform="rotate(-90 22 200)">Viscosity (Pa·s, log scale)</text>
<rect x="80" y="55" width="100" height="295" fill="#dcfce7" opacity="0.6" />
<text x="130" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Sintering,</text>
<text x="130" y="86" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">road bonding</text>
<rect x="300" y="55" width="130" height="295" fill="#fef9c3" opacity="0.7" />
<text x="365" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">FFF nozzle</text>
<text x="365" y="86" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">flow</text>
<rect x="540" y="55" width="120" height="295" fill="#fee2e2" opacity="0.7" />
<text x="600" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Jetting</text>
<path d="M 80 110 L 180 112 Q 240 130 300 185 Q 380 255 480 290 L 660 320" fill="none" stroke="#1d4ed8" stroke-width="3" />
<text x="140" y="104" font-family="sans-serif" font-size="11" fill="#111">Newtonian plateau (eta0)</text>
<text x="420" y="275" font-family="sans-serif" font-size="11" fill="#111">Shear-thinning (power-law region)</text>
<text x="360" y="410" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#555">Schematic only; not to scale</text>
</svg>

### Rheology-Process Relationship

```mermaid
flowchart TD
    A[Material: M_w, MWD, branching, fillers, moisture] --> B[Rheological properties]
    T[Temperature history] --> B
    B --> C[Viscosity eta and shear-thinning index n]
    B --> D[Viscoelasticity: G', G'', relaxation time]
    B --> E[Yield stress and thixotropy]
    C --> F[Nozzle pressure drop and flow limit]
    D --> G[Die swell and dimensional accuracy]
    C --> H[Coalescence and sintering rate]
    C --> I[Reptation and interlayer bonding]
    E --> J[Shape retention in DIW]
    F --> K[Under-extrusion or over-pressure]
    G --> L[Geometric accuracy]
    H --> M[Density and surface finish in PBF]
    I --> N[Interlayer strength and anisotropy]
```

### Defects and Rheology-Related Failure Modes

| Symptom | Rheological Cause | Mitigation |
| --- | --- | --- |
| Under-extrusion, filament grinding | Pressure drop exceeds drive capability; viscosity too high | Increase temperature, reduce speed, larger nozzle, drier filament |
| Stringing and oozing | Low viscosity at nozzle temperature, residual pressure in melt | Lower temperature, tune retraction, reduce moisture |
| Bubbling, voids, rough extrudate | Moisture-driven steam and hydrolysis | Drying to recommended moisture levels |
| Weak interlayer bonding | Insufficient time above $T_g$ or crystallization onset for reptation | Increase chamber or bed temperature, slow cooling, optimize speed |
| Excess die swell, dimensional variation | Elastic recovery on exit | Longer land length, lower shear rate, adjust temperature |
| Orange peel surface (PBF) | High viscosity from aged powder, poor coalescence | Increase powder refresh ratio, adjust temperature |
| Incomplete fusion or porosity (PBF) | Insufficient coalescence time at low temperature and high viscosity | Adjust energy input and part-bed temperature |
| Clogging with filled polymers | Fiber jamming, filler agglomeration, degradation in dead zones | Larger nozzle, hardened nozzle, optimized temperature |
| Droplet satellites or failure to eject (jetting) | $Z$ number outside printable window | Adjust temperature, waveform, and formulation |
| Sagging or slumping (DIW) | Insufficient yield stress or slow structure recovery | Rheology modifiers, adjusted formulation |

### Material Design and Selection Considerations

1. **Match viscosity to process:** Low-to-moderate melt viscosity at process temperature for extrusion; very low viscosity for jetting; very high zero-shear viscosity with controlled thermal window for sintering and bonding.
2. **Manage moisture:** Hygroscopic polymers require drying, and storage in sealed or desiccated environments preserves rheology.
3. **Control thermal exposure:** Residence time at elevated temperature alters molecular weight, so avoid long dwell in hot ends and powder chambers.
4. **Account for filler effects:** Increase nozzle size, adjust temperature, and validate flow at the intended filler loading.
5. **Characterize at process conditions:** Use rheometry at process-relevant temperatures and shear rates, combined with thermal analysis, instead of relying on single-point MFI values.
6. **Design for orientation effects:** For fiber-filled materials, account for fiber alignment in mechanical design and path planning.

### Worked Example: Wall Shear Rate and Pressure Drop in an FFF Nozzle

Consider a 0.4 mm diameter nozzle ($R = 0.2$ mm) with a 1.0 mm land length, volumetric flow rate $Q = 10$ mm³/s ($10^{-8}$ m³/s), and a power-law melt with $n = 0.4$ and $K = 8000$ Pa·sⁿ (illustrative values).

Apparent wall shear rate:

$$\dot{\gamma}_a = \frac{4Q}{\pi R^3} = \frac{4 \times 10^{-8}}{\pi \,(2\times10^{-4})^3} \approx 1.59 \times 10^{3}\ \text{s}^{-1}$$

True wall shear rate via Rabinowitsch correction:

$$\dot{\gamma}_w = \frac{3n + 1}{4n}\,\dot{\gamma}_a = \frac{2.2}{1.6} \times 1.59 \times 10^{3} \approx 2.19 \times 10^{3}\ \text{s}^{-1}$$

Wall shear stress:

$$\tau_w = K\,\dot{\gamma}_w^{\,n} = 8000 \times \left(2.19\times 10^{3}\right)^{0.4} \approx 8000 \times 22.0 \approx 1.76 \times 10^{5}\ \text{Pa}$$

Pressure drop across the land (neglecting entrance effects):

$$\Delta P = \frac{2 \tau_w L}{R} = \frac{2 \times 1.76\times10^{5} \times 10^{-3}}{2\times10^{-4}} \approx 1.76 \times 10^{6}\ \text{Pa} \approx 1.8\ \text{MPa}$$

The estimate shows that land-region pressure drop is on the order of a couple of MPa for these conditions. [Inference] Real hotend pressures are typically higher because of the conical entry region, extensional contributions, and filled or cooler material, so this calculation is a lower bound for the nozzle land only. The wall shear stress of about $1.8 \times 10^5$ Pa is of the same order as reported melt fracture onset stresses for some polymers, illustrating why high flow rates through small nozzles can produce extrudate surface defects.

### Practical Workflow for Rheological Characterization

1. Condition the sample (drying, vacuum oven) to a documented moisture level.
2. Run a time sweep at the expected process temperature to confirm thermal stability.
3. Run an amplitude sweep to locate the linear viscoelastic region.
4. Run frequency sweeps at multiple temperatures and construct a TTS master curve using WLF or Arrhenius shift factors.
5. Run capillary rheometry at process-relevant high shear rates, applying Bagley and Rabinowitsch corrections.
6. Fit a viscosity model (Cross or Carreau–Yasuda) across the combined dataset.
7. Use fitted parameters in nozzle pressure-drop estimates, CFD, or thermo-rheological bonding models.
8. Validate predictions with extrusion pressure measurements or test prints.

**Conclusion**

Rheology links polymer molecular structure, composition, and temperature to the flow and deformation behavior that AM processes rely on. Shear-thinning viscosity controls nozzle pressure and extrusion limits, viscoelasticity governs die swell and dimensional accuracy, low-shear viscosity and surface tension control coalescence in powder bed fusion, and time-dependent mobility above $T_g$ or before crystallization controls interlayer bonding. Fillers, moisture, degradation, and semi-crystalline behavior add further complexity. Reliable process development depends on characterizing materials across process-relevant temperature and shear-rate ranges and on using models with clearly understood assumptions. Quantitative values vary with material, machine, and conditions, so models and estimates should be validated experimentally for each application.

**Related Topics**

- Heat Transfer in Layerwise Processes
- Solidification and Crystallization Kinetics
- Polymer Interdiffusion, Reptation, and Interlayer Bond Strength
- Viscous Sintering and Coalescence Models for Polymer Powders
- Photopolymerization Chemistry and Cure Kinetics
- Fiber Orientation in Short-Fiber Composite Extrusion
- Nozzle and Hotend Design for Material Extrusion
- Inkjet Fluid Dynamics and Printability Windows
- Direct Ink Writing Rheology and Ink Formulation
- Thermal and Hydrolytic Degradation of Polymers in AM