## Melt Pool Physics and Marangoni Convection


### Overview

The melt pool is the small, transient volume of liquid metal created when a concentrated heat source (laser, electron beam, or electric arc) melts feedstock and substrate in metal additive manufacturing (AM). In laser powder bed fusion (LPBF), electron beam powder bed fusion (EB-PBF), laser directed energy deposition (L-DED), and wire arc additive manufacturing (WAAM), the melt pool is where heat transfer, fluid flow, phase change, and solidification are coupled. Its size, shape, temperature field, and flow pattern determine track geometry, porosity, surface roughness, spatter, segregation, grain structure, and residual stress.

Melt pools in LPBF are typically tens to a few hundred micrometers wide and deep, with lifetimes of tens to hundreds of microseconds, peak surface temperatures that can approach or exceed the boiling point, and flow velocities on the order of 0.1 to several m/s. In DED and WAAM, pools are millimeter scale and last milliseconds to seconds. The governing physics comprises conservation of mass, momentum, and energy in a free-surface liquid with steep temperature gradients, together with surface-tension-driven (Marangoni) flow, recoil pressure, buoyancy, and, for arc processes, electromagnetic forces.

This reference covers governing equations, driving forces, Marangoni convection and its dependence on composition, dimensionless numbers, melt pool regimes, instabilities and defects, powder-melt interactions, modeling approaches, experimental observation, and process implications. Numerical values are typical order-of-magnitude figures that vary with alloy, machine, and parameters.

**Key Points**

- Melt pool behavior is controlled by a competition among surface tension gradients (Marangoni stress), recoil pressure, capillary forces, thermal buoyancy, viscous dissipation, and, in arc processes, Lorentz forces.
- For most pure metals and many alloys the surface tension decreases with temperature ($\partial\gamma/\partial T < 0$), producing outward surface flow from the hot center toward the cooler edge, which yields wide, shallow pools. Trace surface-active elements (sulfur, oxygen) can reverse the sign of $\partial\gamma/\partial T$, producing inward flow and narrow, deep pools.
- Marangoni number values in AM are commonly very large (order $10^3$ to $10^5$ or more), so convection, not conduction, dominates heat transport in the pool interior in many conditions. [Inference] The exact magnitude depends strongly on the definition of the characteristic length and temperature difference.
- Increasing power density transitions the pool from conduction mode through transition mode to keyhole mode, where recoil pressure depresses the surface and multiple reflections raise absorptivity.
- Instabilities (balling, humping, keyhole collapse, Plateau–Rayleigh-type capillary instability, spatter) are direct consequences of melt pool hydrodynamics and are major sources of defects.

### Governing Equations

**Mass Conservation (Incompressible Liquid)**

$$\nabla \cdot \mathbf{u} = 0$$

**Momentum Conservation (Navier–Stokes with Body Forces)**

$$\rho\left(\frac{\partial \mathbf{u}}{\partial t} + \mathbf{u}\cdot\nabla\mathbf{u}\right) = -\nabla p + \mu\nabla^2\mathbf{u} + \mathbf{F}_b + \mathbf{F}_D$$

where $\mathbf{F}_b$ collects body forces (gravity and thermal buoyancy, plus Lorentz force in arc processes) and $\mathbf{F}_D$ is a Darcy-type damping term that suppresses velocity in the mushy and solid regions.

**Buoyancy (Boussinesq Approximation)**

$$\mathbf{F}_b = \rho\,\mathbf{g}\,\beta_T\,(T - T_{ref})$$

with thermal expansion coefficient $\beta_T$. Buoyancy is generally weak compared with Marangoni and recoil forces in micrometer-to-sub-millimeter melt pools, but becomes more relevant in large DED and WAAM pools.

**Energy Conservation with Phase Change**

$$\rho c_p\left(\frac{\partial T}{\partial t} + \mathbf{u}\cdot\nabla T\right) = \nabla\cdot(k\nabla T) + \dot{Q}_{source} - \dot{Q}_{latent}$$

where latent heat is handled through the enthalpy-porosity or apparent heat capacity method. The enthalpy formulation writes total enthalpy as $H = c_p T + f_l L_f$, with liquid fraction $f_l$ varying between 0 and 1 across the mushy zone.

**Mushy Zone Damping (Carman–Kozeny Type)**

$$\mathbf{F}_D = -C_m\,\frac{(1 - f_l)^2}{f_l^3 + \epsilon_s}\,\mathbf{u}$$

where $C_m$ is a large mushy-zone constant and $\epsilon_s$ is a small number preventing division by zero. The constant $C_m$ is a numerical parameter whose choice can influence results. [Inference] Sensitivity of predicted flow to $C_m$ is commonly checked during model validation.

**Free-Surface Tracking**

The liquid–gas interface is tracked with volume-of-fluid (VOF), level-set, or phase-field methods. The volume fraction $F$ of liquid obeys:

$$\frac{\partial F}{\partial t} + \mathbf{u}\cdot\nabla F = 0$$

**Interfacial Boundary Conditions**

The normal and tangential stress balances at the free surface combine capillary pressure, recoil pressure, and Marangoni shear:

$$p = p_{amb} + \gamma\kappa_c + P_{r}, \qquad \mu\frac{\partial u_t}{\partial n} = \frac{\partial \gamma}{\partial T}\frac{\partial T}{\partial s}$$

where $\kappa_c$ is the local interface curvature, $P_r$ is recoil pressure, $n$ is the surface normal, and $s$ is the tangential coordinate. The tangential condition is the Marangoni boundary condition.

**Thermal Boundary Conditions at the Free Surface**

$$-k\frac{\partial T}{\partial n} = q_{laser} - h_c(T - T_\infty) - \varepsilon\sigma(T^4 - T_\infty^4) - q_{evap}$$

with evaporative cooling flux:

$$q_{evap} = \dot{m}_{evap}\,L_v, \qquad \dot{m}_{evap} \approx 0.82\,(1-\beta_r)\,\frac{P_{sat}(T)}{\sqrt{2\pi R_s T}}$$

where $P_{sat}$ is the saturation vapor pressure, $R_s$ is the specific gas constant of the vapor, and $\beta_r$ is a retro-diffusion (condensation) coefficient. [Inference] The prefactor and retro-diffusion treatment vary between models and are calibrated or assumed.

### Driving Forces on the Melt Pool

| Force | Origin | Direction and Effect | Relative Importance |
| --- | --- | --- | --- |
| Marangoni stress | Surface tension gradient from temperature (and composition) gradient | Tangential; drives surface flow toward higher surface tension | Dominant in many conduction and transition mode pools |
| Recoil pressure | Evaporation-induced momentum | Normal; depresses the surface, drives keyhole and melt expulsion | Dominant at high power density |
| Capillary (surface tension) force | Curvature of the free surface | Normal; smooths the surface, drives balling and Plateau–Rayleigh instability | Important for track shape and stability |
| Thermal buoyancy | Density variation with temperature | Volumetric; weak in small pools | Minor in LPBF, more important in DED and WAAM |
| Hydrostatic and gravity | Weight of liquid | Volumetric | Minor for micrometer-scale pools |
| Lorentz force | Current–magnetic field interaction (arc processes) | Volumetric; drives inward-downward flow | Relevant for WAAM and arc DED |
| Vapor jet shear and ambient gas entrainment | High-speed vapor plume | Tangential and normal at surface; entrains powder and gas | Drives denudation, spatter |
| Viscous force | Fluid viscosity | Resists motion | Damps small-scale perturbations |

### Marangoni Convection

**Surface Tension and Temperature**

Surface tension is commonly approximated by a linear temperature dependence:

$$\gamma(T) = \gamma_m + \frac{\partial\gamma}{\partial T}\,(T - T_m)$$

where $\gamma_m$ is the surface tension at the melting temperature. For most pure liquid metals the coefficient is negative, typically on the order of $-0.1$ to $-0.5 \times 10^{-3}$ N/(m·K). Surface tension values for liquid metals near melting are commonly on the order of 1 N/m (for example, near 1.6 to 1.9 N/m for iron- and nickel-based alloys).

**Marangoni Stress**

The tangential stress at the surface is:

$$\tau_M = \frac{\partial\gamma}{\partial T}\,\nabla_s T$$

where $\nabla_s T$ is the surface tangential temperature gradient. Fluid moves along the surface from regions of low surface tension toward regions of high surface tension.

**Flow Direction**

| Sign of $\partial\gamma/\partial T$ | Flow at Free Surface | Resulting Pool Shape |
| --- | --- | --- |
| Negative (typical for pure metals and low-sulfur steels) | Outward from hot center toward cooler edge; return flow downward and inward beneath the surface | Wide and shallow; heat carried laterally |
| Positive (surface-active elements present, for example S or O in steels within a window of concentration and temperature) | Inward from edge toward hot center; flow turns downward at the center | Narrow and deep; heat carried toward pool bottom |

The outward flow generates a wide, shallow pool (conduction-dominated appearance), while inward flow produces deep penetration. This is well documented in arc welding of steels with varying sulfur content and is relevant to AM alloys with oxygen or sulfur contamination. [Inference] The degree to which trace-element-driven reversal operates in LPBF, given short times and inert atmospheres, is alloy-specific and less established than in conventional welding.

**Surface-Active Elements: Sahoo–Debroy Model**

For binary Fe–S systems, the temperature and composition dependence of surface tension is commonly modeled via a thermodynamic adsorption formulation:

$$\gamma = \gamma_m^{0} + \left(\frac{\partial\gamma}{\partial T}\right)_{a}(T - T_m) - R_g T\,\Gamma_s \ln\left[1 + k_{seg}\,a_s\,\exp\left(-\frac{\Delta H^0}{R_g T}\right)\right]$$

where $\Gamma_s$ is the surface excess at saturation, $k_{seg}$ is a segregation constant, $a_s$ is the activity of the surface-active solute, and $\Delta H^0$ is the standard heat of adsorption. The model yields a temperature coefficient $\partial\gamma/\partial T$ that changes sign at a critical temperature depending on solute content. [Inference] Parameters are system-specific, and their application to multicomponent AM alloys is approximate.

**Compositional Marangoni Flow**

Gradients in composition (for example, evaporative loss of volatile elements such as Mg, Zn, or Al from the melt surface) also create surface tension gradients. In AM of Ti-6Al-4V and Al alloys, selective evaporation can locally change composition and thus surface tension and flow.

**Marangoni Number**

$$Ma = \frac{\left|\partial\gamma/\partial T\right|\,\Delta T\,L}{\mu\,\alpha_d}$$

where $\Delta T$ is the characteristic temperature difference across the pool, $L$ is a characteristic length (commonly pool width or radius), $\mu$ is dynamic viscosity, and $\alpha_d$ is thermal diffusivity. Because liquid metals have very low Prandtl numbers ($Pr \sim 0.01$), $Ma$ can be expressed as $Ma = Re \cdot Pr$, where the Reynolds number is based on the Marangoni velocity scale.

**Marangoni Velocity Scale**

A scaling based on balancing the Marangoni stress with viscous stress gives:

$$u_M \sim \frac{\left|\partial\gamma/\partial T\right|\,\Delta T}{\mu}$$

An alternative scaling for high-Reynolds-number boundary-layer flow gives:

$$u_M \sim \left(\frac{\left|\partial\gamma/\partial T\right|\,\Delta T}{\rho\,L}\right)^{1/2}$$

For $\left|\partial\gamma/\partial T\right| \sim 3\times10^{-4}$ N/(m·K), $\Delta T \sim 1000$ K, $\rho \sim 7000$ kg/m³, and $L \sim 100$ µm:

$$u_M \sim \left(\frac{3\times10^{-4}\times 1000}{7000\times 10^{-4}}\right)^{1/2} = \left(\frac{0.3}{0.7}\right)^{1/2} \approx 0.65\ \text{m/s}$$

[Inference] This order-of-magnitude estimate is consistent with surface velocities on the order of 0.1 to 2 m/s reported in simulations and in X-ray tracer-particle observations of LPBF melt pools.

**Thermal Effect of Convection**

The convective-to-conductive heat transport ratio is the Péclet number $Pe = u L/\alpha_d$. With $u \sim 0.5$ m/s, $L \sim 100$ µm, and $\alpha_d \sim 5\times10^{-6}$ m²/s, $Pe \sim 10$, so convection substantially redistributes heat within the pool. In liquid metals with low Prandtl numbers, the thermal boundary layer is thicker than the momentum boundary layer, so the relationship between $Ma$ and heat transport differs from that in higher-Prandtl-number fluids.

### Dimensionless Numbers

| Number | Definition | Meaning in Melt Pool | Typical Order in LPBF |
| --- | --- | --- | --- |
| Marangoni | $\dfrac{|\partial\gamma/\partial T|\,\Delta T\,L}{\mu\alpha_d}$ | Surface-tension-driven flow vs. viscous and thermal diffusion | $10^{3}$–$10^{5}$ [Inference] |
| Prandtl | $\dfrac{\mu c_p}{k}$ | Momentum vs. thermal diffusion | ~0.01–0.1 |
| Reynolds | $\dfrac{\rho u L}{\mu}$ | Inertia vs. viscous forces | ~10–$10^{3}$ (based on Marangoni velocity) |
| Péclet | $\dfrac{u L}{\alpha_d}$ | Advection vs. conduction | ~1–50 |
| Weber | $\dfrac{\rho u^2 L}{\gamma}$ | Inertia vs. surface tension | ~$10^{-2}$–1 |
| Capillary | $\dfrac{\mu u}{\gamma}$ | Viscous vs. surface tension | ~$10^{-3}$–$10^{-2}$ |
| Bond (Eötvös) | $\dfrac{\rho g L^2}{\gamma}$ | Gravity vs. surface tension | ~$10^{-4}$–$10^{-2}$ in LPBF (gravity negligible) |
| Ohnesorge | $\dfrac{\mu}{\sqrt{\rho\gamma L}}$ | Viscous vs. inertial and surface tension | Small |
| Rayleigh | $\dfrac{g\beta_T\Delta T L^3}{\nu\alpha_d}$ | Buoyancy-driven convection | Small for micrometer-scale pools |
| Stefan | $\dfrac{c_p\Delta T}{L_f}$ | Sensible vs. latent heat | ~1–5 |
| Weissenberg | not applicable (Newtonian liquid metal) | — | — |

[Inference] The orders listed are estimates from typical property and process values; the precise values depend on the choice of characteristic scales, which vary between publications.

### Melt Pool Regimes and Geometry

**Conduction Mode**

- Low power density or high scan speed; evaporation is weak.
- The surface remains approximately flat; shape is shallow and wide with depth-to-width ratio commonly below about 0.5.
- Marangoni flow (outward for $\partial\gamma/\partial T < 0$) dominates internal convection.
- Absorptivity is approximately equal to the surface absorptivity.

**Transition Mode**

- Increasing power density causes intermittent surface depression from recoil pressure.
- Melt pool depth and width rise; oscillations appear.
- Keyhole formation is intermittent, and pore formation risk increases.

**Keyhole Mode**

- Recoil pressure depresses the surface into a vapor-filled cavity (keyhole) with aspect ratios often exceeding unity.
- Multiple reflections in the cavity raise absorptivity substantially, often to 0.7 to 0.9.
- The keyhole fluctuates, collapsing periodically, which can trap gas and form spherical pores.
- Flow is dominated by recoil-pressure-driven circulation around the keyhole, with a rear-wall melt flow and upward ejection at the rear.

**Approximate Regime Criterion**

A normalized enthalpy criterion correlates keyhole onset:

$$\frac{\Delta H}{h_s} = \frac{A\,P}{h_s\,\rho\sqrt{\pi\,\alpha_d\,v\,r_b^3}}$$

Keyhole-mode operation is commonly associated with values of this ratio exceeding roughly 30 to 35 in reported studies. [Inference] The threshold depends on alloy and other conditions and is not a universal constant.

**Melt Pool Shape Scaling**

Rosenthal-type scaling predicts that melt pool length grows with power and decreases with scan speed in the conduction regime:

$$L_{pool} \approx \frac{A\,P}{2\pi k\,(T_m - T_0)}\cdot\text{(function of Péclet number)}$$

For high Péclet numbers ($Pe = v\,w/\alpha_d$ where $w$ is pool width), the pool elongates into a teardrop shape. [Inference] Conduction-only scalings underpredict pool width and depth when convection redistributes heat, so calibrated effective conductivity or explicit convection modeling is used.

**Typical Melt Pool Dimensions**

| Process | Width | Depth | Length | Lifetime (order) |
| --- | --- | --- | --- | --- |
| LPBF (steel, Ti, Ni alloys) | ~80–200 µm | ~30–150 µm | ~200–800 µm | 0.1–1 ms |
| EB-PBF | ~200–800 µm | ~100–500 µm | ~1–several mm | ~1–10 ms |
| L-DED (powder) | ~0.5–3 mm | ~0.2–2 mm | ~1–10 mm | ~10–500 ms |
| WAAM | ~4–15 mm | ~2–8 mm | ~10–50 mm | ~0.1–several s |

### Recoil Pressure and Evaporation

**Recoil Pressure Model**

$$P_r = 0.54\,P_{0}\,\exp\left[\frac{L_v\,(T - T_b)}{R_g\,T\,T_b}\right]$$

where $P_0$ is ambient pressure, $L_v$ is the molar latent heat of vaporization, $T_b$ is the boiling temperature at ambient pressure, and $R_g$ is the universal gas constant. The factor 0.54 comes from kinetic theory of evaporation into vacuum and is widely used in AM simulations (Knight-type formulation).

**Consequences**

- The exponential temperature dependence means small temperature increases near the boiling point create large pressure increases, so recoil pressure switches on abruptly above a threshold surface temperature.
- Evaporation removes energy (latent heat) and material, limiting the maximum surface temperature.
- Metal vapor jets with velocities of tens to hundreds of m/s entrain surrounding gas and particles, leading to denudation and spatter.

**Keyhole Stability**

Keyhole depth is determined by balance between recoil pressure (pushing walls outward) and surface tension and hydrodynamic pressure (pushing walls inward). Instabilities arise when the keyhole aspect ratio is large or the wall geometry becomes inclined, causing pore pinch-off. Studies using high-speed synchrotron X-ray imaging report keyhole pore formation, pore migration, and pore ejection at the pool's rear, and the effect of scan speed and power on keyhole regimes. [Inference] Exact thresholds depend on material and machine.

### Powder–Melt Pool Interaction

**Powder Denudation**

The metal vapor jet creates an inward gas flow (Bernoulli entrainment) that drags particles toward the melt pool, leaving a powder-depleted zone on each side of the track. The denuded width can be comparable to or larger than the melt pool width, altering the effective layer thickness and the melt pool size of adjacent tracks.

**Spatter Classes**

| Type | Origin | Characteristics |
| --- | --- | --- |
| Metallic (melt pool) spatter | Melt ejected by recoil pressure and vapor jet; also from keyhole collapse | Large droplets, often oxidized, flying in the scan direction and upward |
| Powder (entrained) spatter | Particles entrained and heated by the vapor jet, sometimes agglomerated | Partially melted; typically larger than virgin powder |
| Hot-particle plume | Heated but not ejected powder | Emission visible in high-speed imaging |

Spatter landing on the bed can cause lack-of-fusion defects in subsequent layers and contaminate recycled powder.

**Powder Coalescence and Wetting**

Wetting of the substrate by the melt determines track continuity. Good wetting yields smooth, continuous tracks; poor wetting (often due to oxide films) promotes balling. The contact angle $\theta_c$ follows Young's equation:

$$\cos\theta_c = \frac{\gamma_{sv} - \gamma_{sl}}{\gamma_{lv}}$$

Oxygen contamination can reduce wetting through surface oxide layers and alter $\gamma$ through surface-active effects.

### Capillary Instabilities and Track Defects

**Plateau–Rayleigh Instability**

A long liquid cylinder of radius $r_c$ is unstable to perturbations with wavelength exceeding its circumference ($\lambda_{pert} > 2\pi r_c$), and the most unstable wavelength for an inviscid cylinder is approximately:

$$\lambda_{max} \approx 9.02\,r_c$$

Applied to a molten track, the instability predicts breakup into spherical droplets (balling) when the track length-to-width ratio is large and the track is not constrained by the substrate. A commonly cited criterion for stability of a molten track is:

$$\frac{L_{pool}}{w_{pool}} < \pi$$

for a free cylinder, with modified criteria accounting for contact angle and substrate constraint. [Inference] The pure cylinder criterion is approximate; real tracks are partially embedded and have substrate support, so observed stability limits depend on wetting and geometry.

**Balling**

Balling produces discontinuous, bead-like tracks. Contributing factors:

- High scan speed producing an elongated, narrow pool.
- Low energy input, limiting wetting.
- Oxygen contamination.
- High surface tension and viscosity.

**Humping**

At high scan speeds and high power, a periodic bead-and-valley pattern (humping) appears because a strong rearward melt flow accumulates liquid periodically. The underlying mechanism involves a high-speed, narrow liquid channel and capillary instability of the rear liquid column. [Inference] Humping is better documented in welding and high-speed DED, and it also appears in LPBF at high speeds.

**Melt Pool Oscillations**

Surface tension and inertia produce characteristic oscillation frequencies. For a spherical droplet in Rayleigh's limit, the fundamental frequency is:

$$f_R = \frac{1}{2\pi}\sqrt{\frac{8\gamma}{\rho r_d^3}}$$

For $\gamma = 1.8$ N/m, $\rho = 7000$ kg/m³, and $r_d = 50$ µm, $f_R \approx \dfrac{1}{2\pi}\sqrt{\dfrac{14.4}{7000\times1.25\times10^{-13}}} \approx 20$ kHz. [Inference] Real melt pools are not free spheres, so measured oscillation frequencies differ, but the scale of tens of kilohertz is consistent with coaxial photodiode signal spectra reported in some studies.

**Lack of Fusion and Incomplete Melting**

Shallow pools that do not penetrate the previous layer produce lack-of-fusion porosity. Conversely, overly deep, keyhole-mode pools produce keyhole porosity. Both are expressed in a process map of power versus speed, with lack-of-fusion at low energy density and keyhole porosity at high energy density, and a stable process window in between.

### Thermocapillary Effects on Microstructure and Composition

**Temperature Gradient and Solidification Conditions**

Flow redistributes heat, altering the thermal gradient $G$ and solidification rate $R$ along the melt pool boundary. Inward flow (positive $\partial\gamma/\partial T$) carries hot liquid to the pool bottom, increasing pool depth and modifying $G$ near the bottom boundary. Outward flow produces shallower pools with larger lateral gradients.

**Solute Transport**

Convection enhances mixing in the liquid, reducing macrosegregation within the pool but can transport solute-enriched liquid toward the rear, where it freezes last. Fluid flow near the solidification front carries away rejected solute, influencing dendrite and cell morphology. [Inference] Convective influence on microsegregation at the dendrite scale is limited because interdendritic liquid is largely stagnant in the mushy zone.

**Dendrite Fragmentation and Grain Nucleation**

Strong fluid flow can fragment dendrite tips and transport fragments into the bulk liquid, acting as nucleation sites for equiaxed grains. Convective flow also carries particulates (oxides, partially melted powder, inoculant particles) to different regions of the pool.

**Surface Roughness**

Track edge and top-surface finish result from the combination of Marangoni redistribution, capillary forces, and partially melted powder sticking to track edges. Larger-than-nominal Marangoni velocities tend to spread the liquid and flatten the track top, whereas instabilities roughen it.

### Electron Beam and Arc Processes

**EB-PBF**

In vacuum, evaporative effects are pronounced because the ambient pressure is low, and evaporation of volatile elements (for example, Al from Ti-6Al-4V) changes composition. Electron beams deposit energy volumetrically over a depth that scales with beam energy and material density, while a preheated powder bed reduces thermal gradients. Charge accumulation in powder (smoke) can cause particle repulsion in EB-PBF. [Inference] The smoke phenomenon is tied to powder conductivity and oxide layers, and it is managed with preheat sintering steps.

**Arc-Based DED (WAAM)**

Lorentz forces $\mathbf{F}_L = \mathbf{J}\times\mathbf{B}$ drive inward and downward flow in the pool, competing with Marangoni flow. Arc pressure and droplet impact add momentum at the pool surface. Pool size is large, so buoyancy and gravity are comparatively more significant, and the pool's weight influences geometry. Surface-active element content influences penetration and bead shape, as in conventional arc welding.

### Modeling and Simulation Approaches

| Approach | Captures | Limitations |
| --- | --- | --- |
| Analytical conduction (Rosenthal, Eagar–Tsai) | Pool size trends, cooling rate | No convection, no phase-change dynamics; underpredicts width in convection-dominated pools |
| Effective-conductivity models | Approximate convective transport by enhancing $k$ in the liquid | Crude; requires calibration |
| Thermal-fluid CFD with free surface (VOF, level-set) | Marangoni flow, recoil pressure, keyhole, spatter, track formation | Very high computational cost; short domain |
| Discrete element method (DEM) plus CFD | Realistic powder spreading, powder–melt interaction | Even higher computational cost |
| Lattice Boltzmann method | Melt pool flow with complex boundaries | Requires careful treatment of thermal and phase-change coupling |
| Smoothed-particle hydrodynamics (SPH) and mesh-free methods | Large surface deformations, spatter | Accuracy of surface tension and thermal treatment vary |
| Phase-field models | Interface dynamics, solidification coupling | Expensive; often limited to small domains |
| Ray tracing coupled to CFD | Dynamic absorptivity through keyhole | Adds computational cost |
| Part-scale thermal FEA | Temperature history and residual stress | Uses calibrated heat sources; no pool hydrodynamics |
| Reduced-order and scaling models | Keyhole threshold, pool dimensions | Fast; limited generality |
| Machine-learning surrogates | Melt pool dimension prediction, process maps | Data-dependent; extrapolation risk |

**Typical Material Properties Used in Melt Pool Models**

| Property | Approximate Value (316L, near melting) | Notes |
| --- | --- | --- |
| Density (liquid) | ~7000 kg/m³ | Temperature-dependent |
| Dynamic viscosity | ~$5$–$7\times10^{-3}$ Pa·s | Decreases with temperature |
| Surface tension | ~1.6–1.9 N/m | Composition and oxygen dependent |
| $\partial\gamma/\partial T$ | ~$-0.3$ to $-0.5\times10^{-3}$ N/(m·K) (low sulfur) | Sign can reverse with surface-active elements |
| Thermal conductivity (liquid) | ~20–35 W/(m·K) | Temperature dependent |
| Specific heat | ~700–800 J/(kg·K) (liquid) | Approximate |
| Latent heat of fusion | ~$2.6$–$2.8\times10^{5}$ J/kg | Approximate |

[Unverified] Liquid-metal property data at high temperature are sparse and vary among sources, so values should be checked against the specific alloy and temperature range.

**Numerical Practices**

- Use grid spacing of a few micrometers (or finer near the free surface) to resolve surface tension and recoil pressure effects.
- Use small time steps constrained by the capillary wave condition:

$$\Delta t \le \sqrt{\frac{\rho\,(\Delta x)^3}{2\pi\gamma}}$$

- Apply a Marangoni boundary condition as a tangential surface force implemented through a continuum surface force (CSF) formulation, distributing it in a thin interfacial region.
- Validate against cross-sectional melt pool dimensions, high-speed video, and synchrotron X-ray imaging where available.

**Example**

A minimal Python script that evaluates Marangoni velocity scaling, dimensionless numbers, the Rayleigh oscillation frequency, and the recoil-pressure temperature dependence for illustrative 316L-like properties. All values are illustrative and approximate.

```python
import numpy as np

# Illustrative 316L-like liquid properties (approximate)
rho   = 7000.0        # kg/m^3
mu    = 6.0e-3        # Pa.s
gamma = 1.8           # N/m
dgdT  = -4.0e-4       # N/(m.K)
k     = 30.0          # W/(m.K)
cp    = 780.0         # J/(kg.K)
alpha = k / (rho * cp)

# Melt pool scales
L   = 100e-6          # m, characteristic length
dT  = 1000.0          # K, surface temperature difference

# Marangoni scalings
u_visc  = abs(dgdT) * dT / mu                      # viscous-balance scale (upper bound)
u_inert = np.sqrt(abs(dgdT) * dT / (rho * L))      # inertial (boundary-layer) scale

Ma = abs(dgdT) * dT * L / (mu * alpha)
Pr = mu * cp / k
Re = rho * u_inert * L / mu
Pe = u_inert * L / alpha
We = rho * u_inert**2 * L / gamma

print(f"u (inertial scale) = {u_inert:.2f} m/s, u (viscous scale) = {u_visc:.1f} m/s")
print(f"Ma = {Ma:.0f}, Pr = {Pr:.3f}, Re = {Re:.0f}, Pe = {Pe:.1f}, We = {We:.3f}")

# Rayleigh oscillation frequency of a droplet of radius r
r_d = 50e-6
f_R = (1 / (2 * np.pi)) * np.sqrt(8 * gamma / (rho * r_d**3))
print(f"Rayleigh frequency = {f_R/1e3:.1f} kHz")

# Recoil pressure vs temperature (Knight-type), iron-like values
P0  = 101325.0
Lv  = 3.4e5 * 0.0558    # J/mol  (approx. 3.4e5 J/kg * 0.0558 kg/mol)
Tb  = 3130.0            # K
Rg  = 8.314
for T in [2800, 3000, 3130, 3300, 3500]:
    Pr_rec = 0.54 * P0 * np.exp(Lv * (T - Tb) / (Rg * T * Tb))
    print(f"T = {T} K  recoil pressure = {Pr_rec/1e3:8.1f} kPa")
```

**Output**

```text
u (inertial scale) = <value> m/s, u (viscous scale) = <value> m/s
Ma = <value>, Pr = <value>, Re = <value>, Pe = <value>, We = <value>
Rayleigh frequency = <value> kHz
T = 2800 K  recoil pressure = <value> kPa
T = 3000 K  recoil pressure = <value> kPa
T = 3130 K  recoil pressure = <value> kPa
T = 3300 K  recoil pressure = <value> kPa
T = 3500 K  recoil pressure = <value> kPa
```

The printed numbers follow directly from the inputs. The viscous-balance velocity scale greatly exceeds the inertial scale and is an upper bound because it neglects inertia, which dominates at these Reynolds numbers. The recoil pressure output shows a steep, near-exponential increase with temperature above the boiling point, consistent with the abrupt onset of keyhole formation. The latent heat value used is an approximation.

### Diagram: Marangoni Flow Patterns

The following raw SVG contrasts outward Marangoni flow (negative $\partial\gamma/\partial T$) with inward flow (positive $\partial\gamma/\partial T$) in a melt pool cross-section.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-label="Marangoni flow patterns in a melt pool cross-section">
<title>Marangoni Flow Patterns in a Melt Pool (svg_diagram)</title>
<defs>
<marker id="mf" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse">
<path d="M0,0 L10,5 L0,10 z" fill="#1d4ed8"/>
</marker>
<marker id="mh" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse">
<path d="M0,0 L10,5 L0,10 z" fill="#b91c1c"/>
</marker>
</defs>
<rect x="0" y="0" width="760" height="400" fill="#ffffff"/>
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">Marangoni Flow Patterns in a Melt Pool (svg_diagram)</text>

<text x="190" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">dγ/dT < 0: outward surface flow</text>

<rect x="30" y="110" width="320" height="200" fill="`#e5e7eb`" stroke="`#374151`"/>

<path d="M 90 110 Q 90 240 190 240 Q 290 240 290 110 Z" fill="`#fdba74`" stroke="`#b91c1c`" stroke-width="2"/>

<text x="190" y="205" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Wide, shallow pool</text>

<circle cx="190" cy="100" r="6" fill="`#b91c1c`"/>

<text x="190" y="90" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#b91c1c`">Heat source (hot center)</text>

<line x1="185" y1="118" x2="105" y2="118" stroke="`#1d4ed8`" stroke-width="2.5" marker-end="url(#mf)"/>

<line x1="195" y1="118" x2="275" y2="118" stroke="`#1d4ed8`" stroke-width="2.5" marker-end="url(#mf)"/>

<path d="M 105 130 Q 110 210 190 225" fill="none" stroke="`#1d4ed8`" stroke-width="2" marker-end="url(#mf)"/>

<path d="M 275 130 Q 270 210 190 225" fill="none" stroke="`#1d4ed8`" stroke-width="2" marker-end="url(#mf)"/>

<text x="190" y="335" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Surface flow: hot center to cool edge; return flow below</text>

<text x="570" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">dγ/dT > 0: inward surface flow</text>

<rect x="410" y="110" width="320" height="200" fill="`#e5e7eb`" stroke="`#374151`"/>

<path d="M 500 110 Q 510 290 570 290 Q 630 290 640 110 Z" fill="`#fdba74`" stroke="`#b91c1c`" stroke-width="2"/>

<text x="570" y="205" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Narrow, deep pool</text>

<circle cx="570" cy="100" r="6" fill="`#b91c1c`"/>

<text x="570" y="90" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#b91c1c`">Heat source (hot center)</text>

<line x1="515" y1="118" x2="560" y2="118" stroke="`#1d4ed8`" stroke-width="2.5" marker-end="url(#mf)"/>

<line x1="625" y1="118" x2="580" y2="118" stroke="`#1d4ed8`" stroke-width="2.5" marker-end="url(#mf)"/>

<path d="M 570 128 L 570 270" fill="none" stroke="`#1d4ed8`" stroke-width="2.5" marker-end="url(#mf)"/>

<text x="570" y="335" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Surface flow: edge to center; downward jet carries heat to depth</text>

<text x="380" y="382" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#555">Schematic only; not to scale</text>

</svg>

### Melt Pool Force Balance Workflow

```mermaid
flowchart TD
    A[Heat source: P, v, beam size, absorptivity] --> B[Surface temperature field]
    B --> C[Surface tension gradient]
    B --> D[Evaporation and recoil pressure]
    B --> E[Thermal buoyancy]
    C --> F[Marangoni stress: tau = dgamma/dT x grad T]
    F --> G{Sign of dgamma/dT}
    G -- Negative --> H[Outward surface flow: wide shallow pool]
    G -- Positive --> I[Inward surface flow: narrow deep pool]
    D --> J{Recoil pressure vs surface tension}
    J -- Below --> K[Conduction or transition mode]
    J -- Above --> L[Keyhole mode]
    L --> M[Multiple reflections: higher absorptivity]
    L --> N[Keyhole collapse: pore formation]
    D --> O[Vapor jet: denudation and spatter]
    H --> P[Track geometry and G, R at solidification front]
    I --> P
    K --> P
    M --> P
    P --> Q[Microstructure, porosity, surface roughness]
    N --> Q
    O --> Q
```

### Experimental Observation and Measurement

| Technique | What It Reveals | Notes |
| --- | --- | --- |
| High-speed synchrotron X-ray imaging (radiography) | Keyhole shape, pore formation, particle motion, flow via tracer particles | Research-grade; often on small coupons with laser-on-plate or thin powder layers |
| High-speed optical imaging (visible and NIR) | Surface motion, spatter trajectories, plume, pool boundary | Limited view of interior; illumination often needed |
| Coaxial pyrometry and photodiodes | Integrated melt pool emission, oscillations | Signal correlates with pool size and instabilities; requires calibration |
| Coaxial and off-axis thermal imaging | Surface temperature field, pool length and width, cooling rates | Emissivity assumptions affect temperature accuracy |
| Metallographic cross-sections | Final melt pool depth and width, boundaries | Post-mortem; provides validation data for models |
| Tracer particles in transparent or X-ray contrast media | Internal flow velocities | Used in analog and research setups |
| Acoustic emission | Keyhole fluctuations and spatter events | Indirect; requires signal interpretation |
| Optical coherence tomography (inline coherent imaging) | Keyhole depth and surface topography in real time | Emerging in laser welding and some AM research |
| Ex-situ profilometry | Track topography, roughness, humping | Post-process |

[Inference] Interpretation of in-situ signals as defect predictors is empirical and machine-specific, so signal thresholds require calibration against ex-situ inspection such as CT scanning.

### Worked Example: Estimating Marangoni-Driven Heat Transport

Consider an LPBF melt pool in a steel-like alloy with width $w = 120$ µm (so $L = w/2 = 60$ µm), a surface temperature difference of $\Delta T = 800$ K between the center and the edge, $\left|\partial\gamma/\partial T\right| = 4\times10^{-4}$ N/(m·K), $\rho = 7000$ kg/m³, $\mu = 6\times10^{-3}$ Pa·s, and $\alpha_d = 5.5\times10^{-6}$ m²/s.

Marangoni number:

$$Ma = \frac{4\times10^{-4}\times 800\times 60\times10^{-6}}{6\times10^{-3}\times 5.5\times10^{-6}} = \frac{1.92\times10^{-5}}{3.3\times10^{-8}} \approx 5.8\times10^{2}$$

Using an inertial velocity scale:

$$u_M \sim \left(\frac{|\partial\gamma/\partial T|\,\Delta T}{\rho\,L}\right)^{1/2} = \left(\frac{0.32}{7000\times 60\times10^{-6}}\right)^{1/2} = \left(\frac{0.32}{0.42}\right)^{1/2} \approx 0.87\ \text{m/s}$$

Péclet number based on this velocity:

$$Pe = \frac{u_M\,L}{\alpha_d} = \frac{0.87\times 60\times10^{-6}}{5.5\times10^{-6}} \approx 9.5$$

The Péclet number of order 10 indicates that convective transport is comparable to or greater than conduction across the pool, so a conduction-only model would underpredict lateral heat spreading. The laser dwell time of a point at scan speed $v = 1$ m/s is about $2 r_b/v \approx 80\ \mu\text{s}$, and the fluid traverses the pool half-width in roughly $L/u_M \approx 70\ \mu\text{s}$, which is comparable to the pool lifetime. [Inference] This timescale match indicates that the flow can reach a quasi-steady circulation during the pool's existence, though transients and oscillations remain significant. The Marangoni number computed here is lower than the range quoted in the dimensionless-number table because the table spans a range of temperature differences and length definitions, and this example uses a modest $L$ and a moderate $\Delta T$.

### Defects and Failure Modes Related to Melt Pool Physics

| Symptom | Melt Pool Physics Cause | Mitigation |
| --- | --- | --- |
| Keyhole porosity | Recoil pressure exceeds stabilizing forces; keyhole collapse traps vapor | Reduce power density, raise scan speed, use beam shaping, modulate power |
| Lack of fusion | Shallow pool; insufficient overlap and penetration | Increase energy density, reduce hatch spacing, optimize layer thickness |
| Balling | Capillary (Plateau–Rayleigh) instability of an elongated track, poor wetting | Reduce speed, improve wetting, reduce oxygen |
| Humping | Strong rearward flow at high speed producing periodic bead structure | Reduce speed or power, adjust beam profile |
| Spatter and denudation | Vapor jet entrainment, recoil-driven droplet ejection | Optimize gas flow, scan strategy, parameters |
| Rough top surface and edge adhesion | Marangoni redistribution, satellite particle attachment, instabilities | Contour passes, parameter tuning, remelting |
| Composition change (Mg, Zn, Al depletion) | Selective evaporation from hot surface | Lower peak temperature, adjust chamber pressure, compensate powder composition |
| Variable track width | Changes in absorptivity, powder layer, or pool temperature | Stabilize powder layer, gas flow, and power delivery |
| Excess penetration variability | Flow reversal from trace surface-active elements | Control oxygen, sulfur, and feedstock chemistry |
| Dross on overhangs | Gravity and poor conduction into powder below overhang | Reduce energy in downskin regions, use supports |

### Design and Process Control Considerations

1. **Operate in a stable regime:** Choose power and speed to stay in conduction or controlled transition mode for critical parts, reserving keyhole mode for applications that value penetration and rate.
2. **Control atmosphere:** Maintain low oxygen levels and effective gas flow to manage oxidation, spatter removal, and surface-tension consistency.
3. **Manage feedstock chemistry:** Sulfur, oxygen, and other surface-active elements in powder lots can shift Marangoni flow direction and pool shape, so track powder lot composition.
4. **Use beam shaping:** Ring, top-hat, and oscillating beams redistribute heat input, changing temperature gradients and thereby Marangoni stress.
5. **Tune scan strategy:** Shorter vectors, contour passes, and remelting alter thermal history and melt pool stability.
6. **Account for denudation:** Adjust hatch spacing, layer thickness, and gas flow direction to accommodate powder redistribution near the track.
7. **Calibrate models:** Use effective absorptivity and mushy-zone parameters fitted to measured pool dimensions, and validate with high-speed imaging where available.
8. **Monitor in situ:** Coaxial photodiodes, thermal cameras, and acoustic sensors can flag unstable pool behavior, provided their signals are calibrated against ex-situ inspection.
9. **Consider material-specific behavior:** High-thermal-conductivity, high-reflectivity alloys (aluminum, copper) and volatile-element alloys (Ti-6Al-4V, Mg- or Zn-containing alloys) show distinct melt pool and evaporation behavior.

**Conclusion**

Melt pool physics unifies heat transfer, fluid dynamics, phase change, and surface phenomena in metal AM. Marangoni convection, driven by temperature- and composition-dependent surface tension, redistributes heat and mass within the pool, shaping its width, depth, and thermal gradients. Recoil pressure from evaporation governs the transition from conduction to keyhole mode and is the principal source of keyhole porosity, spatter, and denudation, while capillary instabilities control balling and humping. Dimensionless numbers such as the Marangoni, Péclet, Weber, and Reynolds numbers quantify the relative importance of these mechanisms and explain why convection-dominated behavior is typical in melt pools. Accurate prediction requires coupled thermal-fluid models with free-surface tracking, validated against in-situ observation such as synchrotron X-ray imaging and cross-sectional measurements. Numerical values, thresholds, and material properties vary with alloy, machine, and process parameters, so they should be validated for each application.

**Related Topics**

- Laser Matter Interaction and Absorptivity
- Heat Transfer in Layerwise Processes
- Solidification and Crystallization Kinetics
- Keyhole Dynamics and Porosity Formation
- Powder Spreading, Denudation, and Spatter
- Residual Stress and Distortion in Metal AM
- Beam Shaping and Multi-Beam Strategies
- Process Monitoring: Coaxial Melt Pool Sensing and Optical Tomography
- Computational Fluid Dynamics of Melt Pools
- Alloy Design for Additive Manufacturing