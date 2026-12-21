## Heat Transfer in Layerwise Processes


### Overview

Every layerwise additive manufacturing (AM) process is fundamentally a thermal process. Material is deposited, melted, sintered, softened, or cured in thin increments, and the resulting temperature history controls solidification microstructure, residual stress, distortion, porosity, interlayer bonding, and dimensional accuracy. Heat transfer in AM differs from conventional manufacturing because heat input is localized, moving, intermittent, and repeated thousands of times as layers accumulate.

This reference covers the governing equations, heat source models, boundary conditions, process-specific thermal behavior, dimensionless numbers, scaling relationships, simulation approaches, and measurement techniques. Numerical values are typical order-of-magnitude figures that vary with material, machine, and parameters.

**Key Points**

- Heat is delivered by a moving, localized source (laser, electron beam, arc, nozzle, UV light, or print head) and removed by conduction into the substrate and previously built layers, convection to gas or powder, and radiation.
- Cooling rates in metal powder bed fusion are commonly on the order of $10^5$ to $10^7$ K/s at the melt pool, far above those of casting.
- Thermal gradient $G$ and solidification rate $R$ together determine solidification morphology and grain structure.
- Repeated thermal cycling from subsequent layers causes intrinsic heat treatment, residual stress accumulation, and in some alloys in-situ phase transformation.
- Polymer processes are governed by different thermal physics: glass transition, crystallization kinetics, and viscous flow dominate over melt pool dynamics.

### Fundamental Heat Transfer Modes

**Conduction**

Conduction is the dominant mode of heat removal from the melt region into solid material. Fourier's law gives the heat flux:

$$\mathbf{q} = -k \nabla T$$

where $k$ is thermal conductivity (W/m·K). In powder beds, effective conductivity is far lower than that of the bulk solid because of point contacts between particles and gas-filled pores.

**Convection**

Convective heat loss occurs at free surfaces exposed to shield gas flow, chamber atmosphere, or ambient air:

$$q_{conv} = h \left(T_s - T_\infty\right)$$

where $h$ is the convective heat transfer coefficient. Typical values range from roughly 10 to 100 W/m²·K for gas flow over a build surface, depending on flow velocity and geometry. [Inference] Effective $h$ in enclosed powder bed chambers is often calibrated against experiments instead of computed from first principles.

**Radiation**

Radiative loss follows the Stefan–Boltzmann law:

$$q_{rad} = \varepsilon \sigma \left(T_s^4 - T_\infty^4\right)$$

where $\varepsilon$ is emissivity and $\sigma = 5.67 \times 10^{-8}$ W/m²·K⁴. Radiation becomes significant at melt pool temperatures and in high-temperature build chambers, and in vacuum (electron beam processes) it is one of the few available loss modes from free surfaces.

**Phase Change and Latent Heat**

Melting and solidification absorb and release latent heat. The apparent heat capacity method treats latent heat through a modified specific heat over the melting range:

$$c_{p,eff}(T) = c_p(T) + L_f \frac{\partial f_l}{\partial T}$$

where $L_f$ is latent heat of fusion and $f_l$ is liquid fraction.

### Governing Energy Equation

The transient heat conduction equation with a volumetric source term is:

$$\rho c_p \frac{\partial T}{\partial t} = \nabla \cdot \left(k \nabla T\right) + \dot{Q}(\mathbf{x}, t)$$

where $\rho$ is density, $c_p$ is specific heat, and $\dot{Q}$ is the volumetric heat source. In the Lagrangian form with a source moving at velocity $v$ along $x$, and accounting for advective transport in a moving reference frame:

$$\rho c_p \left(\frac{\partial T}{\partial t} + v \frac{\partial T}{\partial x}\right) = \nabla \cdot \left(k \nabla T\right) + \dot{Q}$$

**Boundary Conditions**

- **Top surface:** convection plus radiation, plus evaporative loss at high power densities.
- **Bottom surface:** contact conduction into the build plate, which is often held at a controlled temperature (for example, preheated to 80 to 200 °C for some metal PBF, or several hundred °C for some alloys).
- **Lateral surfaces:** conduction into surrounding loose powder (PBF) or convection to atmosphere (DED, extrusion).

### Heat Source Models

**Goldak Double-Ellipsoid Model**

Originally developed for arc welding, this model is widely used for DED, WAAM, and sometimes PBF:

$$q_f(x,y,z) = \frac{6\sqrt{3}\, f_f\, Q}{a_f b c \pi\sqrt{\pi}} \exp\left(-\frac{3x^2}{a_f^2} - \frac{3y^2}{b^2} - \frac{3z^2}{c^2}\right)$$

with an analogous rear-ellipsoid expression using $a_r$ and $f_r$. Here $Q = \eta P$ is absorbed power, $\eta$ is absorptivity, and $a_f$, $a_r$, $b$, $c$ are shape parameters calibrated to melt pool dimensions.

**Gaussian Surface Flux**

For laser beams on a surface:

$$q(r) = \frac{2 \eta P}{\pi r_b^2} \exp\left(-\frac{2 r^2}{r_b^2}\right)$$

where $r_b$ is the beam radius (the $1/e^2$ radius) and $r$ is radial distance from the beam center.

**Volumetric and Penetration Models**

Keyhole-mode melting in high-energy-density conditions involves multiple reflections and vapor-recoil-driven cavity formation. [Inference] Surface Gaussian models underpredict melt pool depth in keyhole mode, so volumetric or ray-tracing models are commonly used in such regimes.

**Absorptivity**

Absorptivity $\eta$ depends on material, wavelength, surface condition, powder layer, and whether keyhole formation occurs. Powder layers often show higher effective absorptivity than polished bulk metal due to multiple reflections among particles. Reported values vary widely across studies and measurement methods.

### Analytical Solutions and Scaling

**Rosenthal Solution**

For a point source moving at constant speed $v$ on a semi-infinite solid, the quasi-steady temperature field is:

$$T - T_0 = \frac{\eta P}{2\pi k R} \exp\left(-\frac{v\,(R + \xi)}{2\alpha}\right)$$

where $\xi = x - vt$ is the moving coordinate, $R = \sqrt{\xi^2 + y^2 + z^2}$, and $\alpha = k / (\rho c_p)$ is thermal diffusivity. This solution neglects latent heat, temperature-dependent properties, and surface losses, and it diverges at the source location. It is best used for qualitative trends, not quantitative prediction.

**Melt Pool Scaling**

Simple scaling suggests melt pool width $w$ and depth $d$ increase with $P/\sqrt{v}$ in the conduction-limited regime.

**Volumetric Energy Density**

A common, though simplistic, process metric for laser PBF is:

$$E_v = \frac{P}{v \, h \, t}$$

where $h$ is hatch spacing and $t$ is layer thickness (J/mm³). [Inference] $E_v$ does not capture beam shape, scan strategy, powder absorptivity, or melt pool dynamics, so identical $E_v$ values can yield different quality outcomes.

### Dimensionless Numbers

| Number | Definition | Physical Meaning |
| --- | --- | --- |
| Péclet | $Pe = \dfrac{v\, L}{\alpha}$ | Ratio of advective (source motion) to diffusive heat transport; high $Pe$ yields elongated, comet-shaped melt pools |
| Biot | $Bi = \dfrac{h L}{k}$ | Ratio of surface convection to internal conduction; small $Bi$ implies near-uniform temperature within a part |
| Fourier | $Fo = \dfrac{\alpha t}{L^2}$ | Dimensionless time for heat diffusion across length $L$ |
| Stefan | $Ste = \dfrac{c_p \Delta T}{L_f}$ | Sensible to latent heat ratio |
| Marangoni | $Ma = \dfrac{\left|\partial \gamma / \partial T\right| \Delta T\, L}{\mu \alpha}$ | Surface-tension-driven flow strength relative to viscous and thermal diffusion |
| Prandtl | $Pr = \dfrac{\nu}{\alpha}$ | Momentum to thermal diffusivity ratio; very low for liquid metals |

### Melt Pool Thermal Fluid Dynamics

In metal processes, conduction alone is not sufficient to describe the melt pool. Key additional phenomena include:

- **Marangoni convection:** Surface tension gradients drive flow along the free surface. The sign of $\partial \gamma / \partial T$ depends on composition, particularly on surface-active elements such as sulfur and oxygen, and changes the flow direction and resulting pool shape (wide and shallow versus narrow and deep).
- **Recoil pressure:** Evaporation at high temperatures exerts pressure on the melt surface, depressing it and potentially creating a keyhole.
- **Buoyancy and electromagnetic forces:** Usually secondary in laser processes but more relevant in arc-based DED.
- **Spatter and denudation:** Vapor flow entrains powder and ejects droplets, altering local heat input and powder supply.

### Solidification and Microstructure

Solidification morphology is commonly described by the thermal gradient $G$ (K/m) and solidification front velocity $R$ (m/s):

- The ratio $G/R$ influences the stability of the solid–liquid interface (planar, cellular, columnar dendritic, equiaxed dendritic).
- The product $G \cdot R$ equals the cooling rate and correlates with microstructural scale (finer cells or dendrites at higher cooling rates).

The relationship between primary dendrite arm spacing $\lambda_1$ and cooling rate $\dot{T}$ is often fitted empirically as:

$$\lambda_1 = a \, \dot{T}^{-n}$$

where $a$ and $n$ are material-specific constants, with $n$ commonly reported near 1/3 for many alloys. [Inference] The exponent and constant should be fitted for each alloy and process.

Columnar-to-equiaxed transition (CET) is promoted by lower $G$ and higher $R$, and is relevant to controlling texture in DED and PBF.

### Thermal Cycling and Intrinsic Heat Treatment

As new layers are added, previously solidified layers are reheated to temperatures that may fall below the melting point but well above ambient. Consequences include:

- **Intrinsic heat treatment:** Precipitation, tempering, or phase transformation in the already-built material.
- **Residual stress evolution:** Cyclic thermal expansion and contraction produce inelastic strain accumulation.
- **Heat accumulation:** In tall, thin, or poorly conducting geometries, interpass temperature rises and melt pool size grows layer to layer.

A simplified characterization of interlayer heat accumulation compares the layer cycle time $t_{layer}$ to the thermal diffusion time of the part:

$$t_{diff} \approx \frac{L^2}{\alpha}$$

When $t_{layer} \ll t_{diff}$, heat accumulates; when $t_{layer} \gg t_{diff}$, each layer cools substantially before the next.

### Residual Stress and Distortion

Thermally induced residual stress arises from constrained thermal strain. A first-order estimate of thermal stress under full constraint is:

$$\sigma_{th} = E\, \alpha_{th}\, \Delta T$$

where $E$ is Young's modulus and $\alpha_{th}$ is the coefficient of thermal expansion. Actual residual stress is bounded by the temperature-dependent yield strength, since plastic deformation limits stress at elevated temperatures.

The temperature gradient mechanism (TGM) model describes how a steep gradient through the layer thickness causes upper regions to expand against cooler, stiffer regions beneath, leading to compressive plastic strain on heating and tensile residual stress in the top layers after cooling.

**Mitigation Strategies**

- Substrate and chamber preheating to reduce $\Delta T$ and gradients.
- Scan strategy optimization (island scanning, rotated hatch angles between layers, stripe orientation).
- Support structures acting as thermal conduits and mechanical anchors.
- Post-build stress relief heat treatment, typically before removal from the build plate for metal PBF.

### Process-Specific Thermal Behavior

**Laser Powder Bed Fusion (LPBF)**

- Melt pool dimensions commonly on the order of tens to a few hundred micrometers in width and depth.
- Layer thickness typically 20 to 60 µm for many alloys.
- Heat removal is dominated by conduction into the solidified part and the build plate; loose powder acts as a thermal insulator.
- Overhangs and downward-facing surfaces are prone to overheating because conduction into powder is poor compared with conduction into solid.

**Electron Beam Powder Bed Fusion (EB-PBF)**

- Operates in vacuum, so there is no gas convection; radiation and conduction dominate.
- The powder bed is commonly preheated and held at elevated temperature, which sinters the powder cake and reduces thermal gradients and residual stress, at the cost of surface finish and powder-cake removal effort.
- Beam scanning at very high speeds allows multi-spot heating and in-layer thermal management.

**Directed Energy Deposition (DED) and WAAM**

- Larger melt pools (millimeter scale), higher deposition rates, and greater heat input than PBF.
- Heat accumulation in large parts is a primary concern, often managed through interpass temperature control, dwell times, or active cooling.
- Cooling rates are lower than in LPBF, yielding coarser microstructures.

**Polymer Powder Bed Fusion (SLS and related)**

- Part-bed temperature is held slightly below the polymer melting onset to reduce the energy needed for fusion and to avoid warping and curling.
- For semi-crystalline polymers such as PA12, a **processing window** exists between the onset of melting and the onset of crystallization on cooling; the gap between them determines how stable the process is.
- Cooling in the powder cake after the build is slow, and the cooling profile influences crystallinity and dimensional stability.

**Material Extrusion (FFF/FDM)**

- Filament is heated above its glass transition temperature (amorphous polymers) or melting point (semi-crystalline polymers), extruded, and deposited onto previously deposited material.
- Interlayer bond strength is governed by **polymer diffusion and reptation** across the interface while the interface temperature remains above the glass transition temperature. The time above $T_g$ is therefore a key variable.
- Chamber temperature, bed temperature, part cooling fan speed, and print speed determine interfacial temperature.
- Bond formation is often modeled with a healing or welding degree that depends on time and temperature:

$$D_h = \left(\frac{t_w}{t_{rep}(T)}\right)^{1/4}$$

where $t_w$ is the welding time above $T_g$ and $t_{rep}(T)$ is the reptation time at temperature $T$. [Inference] The exponent and the applicability of this model vary between polymer systems and are simplified for extrusion conditions.

**Vat Photopolymerization (SLA, DLP, MSLA)**

- Photopolymerization is exothermic. Heat released by polymerization, combined with absorbed light energy, can raise local resin temperature.
- Resin viscosity is strongly temperature dependent, so vat temperature affects recoating, peel forces, and print speed.
- Continuous processes that use an oxygen-permeable window rely on thermal management to dissipate exothermic heat from thick, fast builds.

**Material Jetting and Binder Jetting**

- Material jetting involves UV-cured droplets; heat from curing and from heated print heads (for wax or hot-melt materials) influences droplet spreading and adhesion.
- Binder jetting occurs near ambient temperature during printing; the critical thermal step is the subsequent curing, debinding, and sintering, which follows thermal profiles that control shrinkage and densification.

### Powder Bed Thermal Properties

Effective thermal conductivity of a powder bed depends on particle size distribution, packing density, contact area between particles, gas type and pressure, and temperature. Key points:

- Conductivity of a loose metal powder bed in inert gas is commonly one to two orders of magnitude lower than the bulk solid.
- Gas conductivity matters: helium has higher thermal conductivity than argon or nitrogen, and reducing chamber pressure reduces gas-mediated conduction between particles.
- After melting, the solidified layer has properties close to bulk, producing a sharp contrast in conductivity between consolidated and unconsolidated material, which explains overheating under overhangs.

A common modeling approach uses an effective conductivity that is a function of relative density and temperature, transitioning to bulk values on consolidation.

### Modeling and Simulation Approaches

| Approach | Scale | Captures | Limitations |
| --- | --- | --- | --- |
| Analytical (Rosenthal, Eagar–Tsai) | Melt pool | Trends in pool size vs $P$, $v$ | No latent heat, constant properties |
| High-fidelity CFD (melt pool) | ~10 µm to ~1 mm | Marangoni flow, recoil pressure, keyhole, spatter, powder dynamics | Very high computational cost; only short track lengths |
| Thermal FEA (part scale, moving source) | mm to cm | Temperature history, melt pool size, interlayer effects | Needs calibration of heat source and boundary conditions |
| Layer lumping / inherent strain | Part scale | Fast distortion and residual stress prediction | Relies on calibrated inherent strain values |
| Mesoscale (phase field, cellular automata, kinetic Monte Carlo) | Microstructure | Grain growth, texture, dendritic morphology | Requires thermal history input; computationally demanding |
| Reduced-order and data-driven models | Any | Fast prediction, digital twins | Training data requirements; extrapolation risk |

**Element Activation**

Part-scale finite element analysis commonly uses **element birth** (quiet or inactive elements become active as material is deposited) or **layer lumping**, where multiple physical layers are combined into one computational layer to reduce cost.

**Example**

A minimal one-dimensional explicit finite-difference transient conduction model with a moving surface flux, illustrating the numerical structure (simplified, not a validated process model):

```python
import numpy as np

# Material properties (illustrative, constant)
k = 20.0          # W/m-K
rho = 7800.0      # kg/m^3
cp = 500.0        # J/kg-K
alpha = k / (rho * cp)

# Domain: 1D column through a build plate and layers
L = 5e-3          # m, total depth
nx = 200
dx = L / nx
dt = 0.4 * dx**2 / alpha   # stability: dt <= dx^2 / (2*alpha)

T = np.full(nx, 300.0)     # K, initial temperature
T_amb = 300.0

# Surface heat flux pulse (illustrative)
q_surface = 5e8   # W/m^2, applied during the pulse
t_pulse = 2e-4    # s
h_conv = 50.0     # W/m^2-K

t = 0.0
t_end = 2e-3
while t < t_end:
    Tn = T.copy()
    # interior nodes: explicit diffusion
    T[1:-1] = Tn[1:-1] + alpha * dt / dx**2 * (Tn[2:] - 2*Tn[1:-1] + Tn[:-2])
    # top surface: energy balance on a half-cell
    q_in = q_surface if t < t_pulse else 0.0
    q_loss = h_conv * (Tn[0] - T_amb)
    T[0] = Tn[0] + (2*dt/(rho*cp*dx)) * (q_in - q_loss + k*(Tn[1]-Tn[0])/dx)
    # bottom: fixed temperature (build plate)
    T[-1] = T_amb
    t += dt

print(f"Peak-surface residual temperature after {t_end*1e3:.1f} ms: {T[0]:.1f} K")
```

**Output**

```text
Peak-surface residual temperature after 2.0 ms: <value in K>
```

The exact value depends on the parameters and discretization; this example demonstrates the explicit scheme and its stability limit ($\Delta t \le \Delta x^2 / 2\alpha$) and omits latent heat, radiation, temperature-dependent properties, and multi-dimensional effects.

### Thermal Process Diagram

The following raw SVG illustrates the dominant heat flow paths in a laser powder bed fusion melt pool.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" role="img" aria-label="Heat flow paths in laser powder bed fusion">
<title>Heat Flow Paths in Laser Powder Bed Fusion (svg_diagram)</title>
<rect x="0" y="0" width="720" height="400" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">Heat Flow Paths in Laser Powder Bed Fusion (svg_diagram)</text>
<rect x="80" y="330" width="560" height="40" fill="#9ca3af" stroke="#374151" />
<text x="360" y="355" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Build plate (conduction sink, optionally preheated)</text>
<rect x="80" y="230" width="190" height="100" fill="#fde68a" stroke="#a16207" />
<text x="175" y="285" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Loose powder (low k)</text>
<rect x="450" y="230" width="190" height="100" fill="#fde68a" stroke="#a16207" />
<text x="545" y="285" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Loose powder (low k)</text>
<rect x="270" y="230" width="180" height="100" fill="#d1d5db" stroke="#374151" />
<text x="360" y="300" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Solidified part (high k)</text>
<ellipse cx="360" cy="230" rx="50" ry="24" fill="#fb923c" stroke="#b91c1c" />
<text x="360" y="234" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Melt pool</text>
<line x1="360" y1="60" x2="360" y2="200" stroke="#dc2626" stroke-width="3" marker-end="url(#arr)" />
<text x="372" y="90" font-family="sans-serif" font-size="12" fill="#111">Laser input (absorbed fraction η)</text>
<line x1="340" y1="250" x2="340" y2="320" stroke="#b91c1c" stroke-width="2" marker-end="url(#arr)" />
<text x="200" y="215" font-family="sans-serif" font-size="11" fill="#111">Conduction to part and plate</text>
<line x1="410" y1="215" x2="500" y2="160" stroke="#b91c1c" stroke-width="2" marker-end="url(#arr)" />
<text x="505" y="155" font-family="sans-serif" font-size="11" fill="#111">Convection and radiation</text>
<line x1="310" y1="215" x2="230" y2="160" stroke="#b91c1c" stroke-width="2" marker-end="url(#arr)" />
<text x="90" y="155" font-family="sans-serif" font-size="11" fill="#111">Evaporation and spatter</text>
</svg>

### Process Thermal Workflow

```mermaid
flowchart TD
    A[Process parameters: power, speed, hatch, layer thickness] --> B[Heat input and absorptivity]
    B --> C[Melt pool formation]
    C --> D[Conduction, convection, radiation losses]
    D --> E[Thermal gradient G and solidification rate R]
    E --> F[Microstructure: grain size, texture, phases]
    D --> G[Thermal cycling from subsequent layers]
    G --> H[Intrinsic heat treatment]
    G --> I[Residual stress accumulation]
    I --> J[Distortion, cracking, delamination]
    F --> K[Mechanical properties]
    H --> K
    J --> L[Geometric accuracy and part quality]
```

### Thermal Defects and Their Causes

| Defect | Thermal Cause | Typical Mitigation |
| --- | --- | --- |
| Lack-of-fusion porosity | Insufficient energy density, melt pool too shallow or narrow for overlap | Increase power or reduce speed; adjust hatch spacing |
| Keyhole porosity | Excess energy density, unstable vapor cavity collapse | Reduce power or increase speed; adjust beam profile |
| Balling | High scan speed or low energy producing unstable elongated melt tracks (Plateau–Rayleigh-type instability) | Reduce speed; improve wetting; control oxygen |
| Hot cracking | Wide solidification range, high thermal strain during final solidification stages | Alloy modification, scan strategy, preheating |
| Delamination and warping | Residual stress exceeding interlayer or plate adhesion | Preheating, support design, stress-relief scans |
| Overhang dross | Poor conduction into powder beneath downward-facing surfaces | Reduced energy in downskin regions, supports |
| Weak interlayer bonds (FFF) | Interface cools below $T_g$ before sufficient polymer diffusion | Raise chamber and bed temperature, reduce fan cooling, slow print speed |
| Curling (polymer PBF) | Uneven cooling and crystallization shrinkage | Tighter control of part-bed temperature |

### Thermal Monitoring and Measurement

| Technique | Measures | Notes |
| --- | --- | --- |
| Pyrometry (single-color, two-color) | Melt pool or surface temperature signal | Fast, coaxial; two-color methods reduce sensitivity to emissivity |
| Thermal (IR) cameras | Surface temperature fields and cooling | Requires emissivity calibration; emissivity varies with temperature and surface state |
| High-speed imaging | Melt pool morphology, spatter | Often paired with synchrotron X-ray imaging for research |
| Synchrotron X-ray imaging | Keyhole dynamics, pore formation | Research-grade, not production-deployed |
| Thermocouples | Substrate and build plate temperatures | Point measurements, limited spatial resolution |
| Layerwise optical tomography | Layer-wise thermal or emission signatures | Used for process signatures and anomaly detection |
| Melt pool monitoring (photodiodes) | Integrated emission intensity | Correlates with energy input and defects; requires calibration |

[Inference] The relationship between in-situ thermal signals and final part properties is empirical and machine-specific; signal thresholds for defect detection generally need calibration against ex-situ inspection such as CT scanning.

### Design and Process Implications

1. **Geometry:** Thin walls, sharp overhangs, and massive-to-thin transitions produce different thermal conditions. Design guidelines often recommend gradual transitions and minimum overhang angles.
2. **Part orientation:** Orientation controls heat conduction paths, support requirements, and the layer cross-sectional area (which sets the interlayer cooling time).
3. **Scan strategy:** Reducing scan vector length, rotating hatch angles between layers, and using contour passes all alter local heat accumulation.
4. **Interlayer dwell time:** Minimum layer times or cooling pauses manage heat accumulation, which is particularly important for small cross-sections.
5. **Preheating:** Raises the baseline temperature, lowers gradients and residual stress, but can coarsen microstructure or affect powder reuse and surface quality.
6. **Material selection:** High-conductivity alloys (for example, aluminum and copper alloys) dissipate heat quickly but reflect more laser energy at common wavelengths, making processing harder. Low-conductivity alloys (for example, titanium and nickel superalloys) retain heat, leading to larger melt pools and higher thermal gradients near the source.

### Worked Example: Interlayer Heat Accumulation Check

Consider a small metal part where the characteristic length is $L = 10$ mm and thermal diffusivity is $\alpha = 6 \times 10^{-6}$ m²/s (an illustrative value for a low-conductivity alloy at elevated temperature).

The thermal diffusion time is:

$$t_{diff} \approx \frac{L^2}{\alpha} = \frac{(0.010)^2}{6 \times 10^{-6}} \approx 16.7 \text{ s}$$

If the layer cycle time (scanning plus recoating) is about 8 s, then $t_{layer} < t_{diff}$, indicating heat is likely to accumulate from layer to layer. Options include adding interlayer dwell, increasing the number of parts in the build to lengthen the cycle, or reducing power on later layers. [Inference] This is a screening-level estimate; real behavior depends on geometry, conduction paths to the plate, and preheat conditions.

**Conclusion**

Heat transfer governs nearly every quality outcome in layerwise manufacturing. Localized, moving heat sources produce extreme gradients and cooling rates, while repeated layer deposition imposes cyclic thermal histories that shape microstructure, residual stress, and defects. Understanding conduction, convection, radiation, phase change, and melt pool fluid dynamics, together with process-specific behavior in metal, polymer, and photopolymer systems, enables rational parameter selection, geometry design, and thermal monitoring. Analytical scaling offers quick insight, while part-scale and melt-pool-scale simulations provide quantitative prediction when calibrated against measurements. Behavior varies with material, machine, and parameters, so models and rules of thumb should be validated for each application.

**Related Topics**

- Solidification Theory and Microstructure Evolution in AM
- Residual Stress Mechanics and Distortion Compensation
- Laser–Material Interaction and Absorptivity
- Melt Pool Fluid Dynamics and Keyhole Physics
- Polymer Crystallization Kinetics and Interlayer Adhesion
- Part-Scale Thermomechanical Simulation and Inherent Strain Methods
- In-Situ Process Monitoring and Closed-Loop Thermal Control
- Scan Strategy and Support Design for Thermal Management
- Thermal Properties of Powders and Powder Bed Conduction
- Post-Process Heat Treatment and Hot Isostatic Pressing