## Laser Matter Interaction and Absorptivity


### Overview

Laser–matter interaction describes how coherent, monochromatic light is reflected, absorbed, transmitted, and scattered by a material, and how the absorbed fraction is converted into heat, phase change, vapor recoil, and plasma effects. In additive manufacturing (AM), it governs laser powder bed fusion (LPBF, also called selective laser melting, SLM, or DMLS), polymer selective laser sintering (SLS), laser directed energy deposition (L-DED), laser-based wire deposition, and laser-assisted processes such as laser metal deposition cladding. The fraction of incident laser power that couples into the material, the **absorptivity** $A$, is one of the most influential and least certain inputs in thermal models of these processes.

This reference covers optical fundamentals (Fresnel reflection, the Drude model, skin depth), absorptivity of bulk metals and powder beds, dependence on wavelength, temperature, surface state, and incidence angle, melting regimes (conduction mode, transition, keyhole mode), multiple reflections, vapor plume and spatter interactions, polymer absorption at CO₂ laser wavelengths, beam profiles and sources, heat source modeling, measurement methods, and process implications. Numerical values are typical ranges that vary with material, surface condition, measurement method, and process parameters.

**Key Points**

- Energy conservation at a surface requires $A + R + T = 1$, where $R$ is reflectivity and $T$ is transmissivity. For opaque metals, $T \approx 0$ and $A = 1 - R$.
- Metals absorb laser light through free-electron (intraband) and bound-electron (interband) mechanisms, and absorption occurs within a skin depth on the order of tens of nanometers, so heat is deposited essentially at the surface.
- Absorptivity depends strongly on wavelength, material, temperature, surface roughness, oxidation, angle of incidence, polarization, and physical state (solid, liquid, powder).
- Powder beds exhibit higher effective absorptivity than flat solid surfaces because of multiple reflections between particles, and the laser penetrates the powder layer to a depth of a few particle diameters.
- In keyhole mode, vapor depression formation and multiple internal reflections increase effective absorptivity dramatically, often to values approaching 0.7 to 0.9, at the cost of instability and keyhole porosity.
- High-reflectivity metals (copper, gold, silver, aluminum) are difficult to process with near-infrared lasers; shorter wavelengths (green, blue) substantially improve coupling for copper and gold.
- Polymers couple efficiently to CO₂ lasers at 10.6 µm through vibrational absorption, while near-infrared absorption requires added absorbers.

### Electromagnetic Foundations

**Complex Refractive Index**

A material's optical response is described by the complex refractive index:

$$\tilde{n} = n + i\kappa$$

where $n$ is the refractive index and $\kappa$ is the extinction coefficient. The complex dielectric function is related by $\tilde{\varepsilon} = \tilde{n}^2 = \varepsilon_1 + i\varepsilon_2$, with:

$$\varepsilon_1 = n^2 - \kappa^2, \qquad \varepsilon_2 = 2n\kappa$$

**Absorption Coefficient and Penetration Depth**

The intensity decays with depth according to the Beer–Lambert law:

$$I(z) = I_0\,\exp(-\alpha z), \qquad \alpha = \frac{4\pi\kappa}{\lambda}$$

The **optical penetration depth** (skin depth) is:

$$\delta_{opt} = \frac{1}{\alpha} = \frac{\lambda}{4\pi\kappa}$$

For metals at near-infrared wavelengths, $\kappa$ is large (often several units), so $\delta_{opt}$ is on the order of 10 to 30 nm. This means absorption is effectively a surface phenomenon, and heat subsequently diffuses inward by conduction.

**Normal-Incidence Fresnel Reflectivity**

For light at normal incidence from vacuum or air onto a surface:

$$R = \frac{(n - 1)^2 + \kappa^2}{(n + 1)^2 + \kappa^2}, \qquad A = 1 - R$$

**Oblique Incidence and Polarization**

For angle of incidence $\theta_i$, reflectivity differs for **s-polarized** (electric field perpendicular to the plane of incidence) and **p-polarized** (electric field in the plane of incidence) light. Using the Fresnel equations for a complex index, the reflectivities $R_s(\theta_i)$ and $R_p(\theta_i)$ diverge as the angle increases. p-polarized light shows a **pseudo-Brewster angle** near which reflectivity is at a minimum, meaning absorptivity is maximum. For metals, the pseudo-Brewster angle lies at large angles from normal (commonly 70° to 85°). [Inference] In LPBF with near-normal beam incidence, angular effects on flat surfaces are minor, but they become significant on inclined melt pool walls and keyhole walls, which are highly non-normal to the beam.

**Polarization Effects in Keyholes and Cutting**

In deep cavities, the local angle of incidence on steep walls approaches the pseudo-Brewster region, so polarization affects coupling. Circular polarization is commonly used to reduce direction-dependent variation. [Inference] The magnitude of polarization effects in AM melt pools is typically small compared with other uncertainties.

### Absorption Mechanisms

**Free-Electron Absorption (Drude Model)**

In metals, conduction electrons respond to the oscillating field. The Drude dielectric function is:

$$\tilde{\varepsilon}(\omega) = 1 - \frac{\omega_p^2}{\omega^2 + i\omega\gamma_D}$$

where $\omega_p$ is the plasma frequency and $\gamma_D = 1/\tau_D$ is the damping (collision) rate. The plasma frequency is:

$$\omega_p = \sqrt{\frac{n_e e^2}{\varepsilon_0 m_e}}$$

Photon energies below the plasma energy (typical for infrared and visible light on metals) are mostly reflected because electrons screen the field. Absorption arises through electron–phonon and electron–electron collisions, characterized by $\gamma_D$.

**Hagen–Rubens Relation**

At long wavelengths (far infrared), where $\omega\tau_D \ll 1$, the absorptivity of a metal is related to its DC electrical resistivity $\rho_e$ by:

$$A \approx 2\sqrt{\frac{2\varepsilon_0\,\omega\,\rho_e}{1}} = 2\sqrt{\frac{4\pi\varepsilon_0 c\,\rho_e}{\lambda}}$$

An equivalent practical form states that $A \propto \sqrt{\rho_e/\lambda}$. [Inference] This relation applies only at long wavelengths (for example, CO₂ laser at 10.6 µm, and less well at 1 µm), and it explains why absorptivity rises with temperature (resistivity increases) and why high-conductivity metals reflect strongly. The approximation becomes inaccurate in the near-infrared where interband transitions contribute.

**Interband Transitions**

Bound electrons can be excited across band gaps when photon energy exceeds a threshold. These transitions produce spectral features in the absorption curve:

- **Copper and gold:** Interband absorption begins in the visible (around 2.1 eV for Cu, approximately 590 nm, and around 2.4 eV for Au, approximately 520 nm). Below this photon energy (longer wavelength), reflectivity is very high, which is why these metals look reddish or yellowish and why green and blue lasers couple much better than near-infrared.
- **Aluminum:** An interband absorption feature near 800 nm (around 1.5 eV) produces a local absorptivity increase, but absorptivity at 1064 nm remains low.
- **Iron, nickel, titanium (transition metals):** Overlapping d-band transitions cause relatively higher absorptivity across the near-infrared compared with noble metals.

**Photon Energy Reference**

$$E_{ph}\ (\text{eV}) \approx \frac{1239.8}{\lambda\ (\text{nm})}$$

**Approximate Laser Wavelengths in AM**

| Laser Type | Wavelength | Photon Energy | Primary AM Use |
| --- | --- | --- | --- |
| CO₂ | 10.6 µm | ~0.12 eV | Polymer SLS, some ceramic/polymer processing |
| Nd:YAG | 1064 nm | ~1.17 eV | Early LPBF and DED systems; also pulsed systems |
| Yb-fiber | ~1070 nm (range 1060–1080 nm) | ~1.16 eV | Dominant source for metal LPBF and L-DED |
| Disk (Yb:YAG) | 1030 nm | ~1.20 eV | DED and some PBF systems |
| Diode (direct) | 800–980 nm (multi-wavelength stacks) | ~1.3–1.5 eV | DED; also emerging PBF with direct diode approaches |
| Green (frequency-doubled) | ~515–532 nm | ~2.4 eV | Copper, gold processing |
| Blue (diode) | ~445–450 nm | ~2.76 eV | Copper processing, research and commercial pilots |
| Frequency-tripled Nd:YVO₄ | 355 nm | ~3.5 eV | Vat photopolymerization, micromachining |
| Femtosecond Ti:sapphire | ~800 nm (pulsed) | ~1.55 eV | Two-photon polymerization, micromachining |

### Absorptivity of Bulk Metals

**Representative Values**

Values depend on surface finish, oxidation, and measurement method. They are indicative ranges for room-temperature polished or lightly oxidized solid surfaces at normal incidence.

| Material | ~1 µm (Yb-fiber/Nd:YAG) | ~532 nm | ~450 nm | 10.6 µm (CO₂) | Comment |
| --- | --- | --- | --- | --- | --- |
| Stainless steel 316L | ~0.30–0.40 | ~0.40–0.50 | ~0.45–0.55 | ~0.05–0.10 | Workhorse LPBF material |
| Ti-6Al-4V | ~0.35–0.50 | ~0.45–0.55 | ~0.50–0.60 | ~0.08–0.12 | Moderate absorptivity |
| Inconel 718 / 625 | ~0.30–0.45 | ~0.40–0.50 | ~0.45–0.55 | ~0.08–0.12 | Similar to stainless steel |
| Aluminum alloys (AlSi10Mg) | ~0.05–0.15 | ~0.10–0.20 | ~0.15–0.25 | ~0.02–0.05 | High reflectivity; oxide layer modifies absorption |
| Copper (pure) | ~0.02–0.06 | ~0.35–0.45 | ~0.55–0.65 | ~0.01–0.03 | Green and blue lasers couple far better |
| Gold | ~0.02–0.05 | ~0.35–0.45 | ~0.55–0.65 | ~0.01–0.02 | Strong interband edge near 520 nm |
| Tungsten | ~0.40–0.55 | ~0.45–0.55 | ~0.50–0.60 | ~0.03–0.05 | High melting point |
| Silver | ~0.02–0.04 | ~0.03–0.05 | ~0.04–0.07 | ~0.01 | Extremely reflective across visible and IR |

[Unverified] Absorptivity values vary widely across published sources due to differences in surface roughness, oxide layers, measurement technique, and temperature. These entries are order-of-magnitude indicators for process planning, not design data.

**Temperature Dependence**

Absorptivity generally increases with temperature because of rising electrical resistivity and increased electron–phonon scattering, and because of oxide layer growth. A linear approximation over a moderate range is:

$$A(T) \approx A_0 \left[1 + \beta_A\,(T - T_0)\right]$$

where $\beta_A$ is an empirical coefficient. Near and above the melting point, abrupt changes occur: liquid metals often have absorptivity somewhat different from the solid, and surface tension-driven oxide dynamics and vaporization further alter coupling. [Inference] Published temperature-dependent data for liquid metals are sparse and inconsistent.

**Surface State Effects**

| Factor | Effect on Absorptivity |
| --- | --- |
| Surface roughness | Increases absorptivity through multiple reflections in valleys and increased effective angle of incidence |
| Oxidation (for example, Fe oxides, TiO₂, Al₂O₃) | Commonly increases absorptivity for many metals at near-infrared; oxide thickness and chemistry matter |
| Contamination and coatings (graphite spray, black paint) | Strongly increase absorptivity; historically used to improve coupling in early laser processing |
| Polishing | Decreases absorptivity (higher specular reflectivity) |
| Laser-induced surface modification (LIPSS, melt texture) | Can increase absorptivity over subsequent passes |

### Absorptivity of Powder Beds

**Mechanism: Multiple Reflections**

A powder layer behaves as a porous medium. Incident light undergoes multiple reflections among particles, each of which absorbs a fraction $A_{particle}$ of the incident light. The effective absorptivity of a powder bed is higher than the flat-solid value. A simplified geometric model for a sphere-packed bed predicts effective absorptivity as a function of single-particle absorptivity $A_s$ and bed porosity.

**Key Dependences**

| Parameter | Effect on Effective Absorptivity |
| --- | --- |
| Particle absorptivity $A_s$ | Primary driver; higher base absorptivity leads to higher bed absorptivity |
| Packing density | Higher packing reduces the number of reflection paths but improves thermal contact; effect depends on regime |
| Particle size distribution | Broader distributions fill voids and change reflection paths |
| Layer thickness | Thin layers transmit some light to the substrate below; thick layers saturate at a maximum value |
| Particle shape and surface roughness | Satellite particles and surface texture can increase absorption |
| Oxide content on powder | Commonly increases absorptivity |
| Wavelength | Follows the solid's spectral trend, but less steeply due to multiple reflections |

**Representative Effective Absorptivity Values (Near-IR, Room Temperature)**

| Material | Powder Bed Effective Absorptivity (approx.) | Flat Solid Comparison |
| --- | --- | --- |
| 316L / stainless | ~0.60–0.75 | ~0.30–0.40 |
| Ti-6Al-4V | ~0.60–0.75 | ~0.35–0.50 |
| Inconel 718 | ~0.60–0.75 | ~0.30–0.45 |
| AlSi10Mg | ~0.35–0.55 | ~0.05–0.15 |
| Copper | ~0.15–0.30 | ~0.02–0.06 |

[Unverified] Powder bed absorptivity measurements (for example, by integrating sphere or calorimetry) vary between studies and methods, and values reported above are indicative ranges. A nominal range of about 0.6 to 0.7 is commonly quoted for many steels and nickel alloys.

**Penetration into the Powder Layer**

Light penetration into a powder bed is limited to a depth on the order of a few particle diameters (roughly 2 to 3 layers of particles for typical monodisperse packing), because each reflection/absorption event attenuates the beam. Consequently, the volumetric heat source within a powder layer is distributed over a depth comparable to the layer thickness (20 to 60 µm), while the solid substrate below absorbs light only at its surface after the powder melts. A ray-tracing approach models the depth-dependent deposition.

**Transition from Powder to Consolidated Material**

As the powder melts and consolidates into a track, absorptivity drops toward the solid or liquid value unless a keyhole forms. This dynamic causes the coupling efficiency to vary over a single scan track. [Inference] Uniform constant-absorptivity assumptions in thermal simulations therefore introduce systematic error, which is often absorbed into calibrated effective absorptivity values.

### Melting Regimes and Dynamic Absorptivity

As power density increases, melt pool behavior transitions through distinct regimes, each with different effective absorptivity.

| Regime | Condition | Melt Pool Shape | Effective Absorptivity |
| --- | --- | --- | --- |
| Conduction mode | Low power density, high scan speed | Shallow, nearly hemispherical, depth-to-width ratio less than ~0.5 | Close to the surface absorptivity $A_0$ |
| Transition mode | Intermediate power density | Increasing depth, partial vapor depression | Gradual increase in effective absorptivity |
| Keyhole mode | High power density, low speed | Deep, narrow; vapor depression (keyhole); depth-to-width ratio often exceeds ~1 | Substantially higher (commonly ~0.7–0.9 or higher) due to multiple reflections |

**Keyhole Physics**

- **Recoil pressure:** Evaporation at temperatures near or above the boiling point exerts pressure on the melt surface, approximated as $P_r \approx 0.54\,P_0 \exp\left[\dfrac{L_v\,(T - T_b)}{R_g\,T\,T_b}\right]$, where $P_0$ is ambient pressure, $L_v$ is the molar latent heat of vaporization, and $T_b$ is the boiling temperature. The factor 0.54 arises from kinetic theory of evaporation into vacuum (Knight model, commonly used in AM).
- **Keyhole formation threshold:** Keyholes form when recoil pressure overcomes surface tension and hydrodynamic pressure. A normalized enthalpy criterion, often written as:

$$\frac{\Delta H}{h_s} = \frac{A\,P}{h_s\,\rho\,\sqrt{\pi\,\alpha_d\,v\,r_b^3}}$$

where $\Delta H$ is the specific enthalpy deposited, $h_s$ is the enthalpy at melting, $\alpha_d$ is thermal diffusivity, $v$ is scan speed, and $r_b$ is the beam radius. Keyhole mode is commonly associated with $\Delta H/h_s$ exceeding a threshold on the order of 30 to 35. [Inference] The threshold value is reported by specific studies for specific alloys and should not be treated as universal.

- **Multiple reflections:** A deep keyhole acts as a cavity in which light undergoes repeated reflections. The effective absorptivity of a cavity increases with aspect ratio. For a cylindrical cavity of depth-to-radius ratio $\Gamma$, a simple model suggests effective absorptivity approaches unity as $\Gamma \to \infty$ for any nonzero wall absorptivity. [Inference] Real keyholes are dynamic and irregular, so the effective absorptivity fluctuates in time.

**Keyhole Instability and Porosity**

Keyhole oscillation and collapse trap vapor, forming spherical keyhole pores. High-speed X-ray imaging at synchrotron facilities has shown pore formation and ejection dynamics, as well as spatter and denudation. [Inference] Keyhole porosity can be mitigated by operating in conduction or transition mode, using beam shaping, or modulating power.

**Effective (Dynamic) Absorptivity Estimation**

Effective absorptivity in a given build is often estimated by calorimetry (comparing absorbed to incident energy), by calibrating thermal models to melt pool dimensions, or by direct measurement using an integrating sphere or calorimeter under representative conditions. Reported effective absorptivity for LPBF of stainless steel and Ti-6Al-4V often falls between about 0.3 and 0.9 depending on regime, which reflects real process variability and measurement uncertainty.

### Laser Beam Characteristics

**Gaussian Beam Profile**

A single-mode fundamental Gaussian beam has irradiance:

$$I(r) = \frac{2P}{\pi w_0^2}\exp\left(-\frac{2r^2}{w_0^2}\right)$$

where $P$ is beam power and $w_0$ is the $1/e^2$ beam radius (waist). The peak irradiance is $I_0 = 2P/(\pi w_0^2)$. The Rayleigh range (depth of focus) is:

$$z_R = \frac{\pi w_0^2}{M^2\lambda}$$

where $M^2$ is the beam quality factor (equal to 1 for an ideal Gaussian beam, and typically 1.05 to 1.2 for single-mode fiber lasers in LPBF; multimode lasers have higher values).

**Beam Shapes Beyond Gaussian**

| Profile | Description | AM Relevance |
| --- | --- | --- |
| Gaussian | Peak at center; smooth decay | Standard for single-mode fiber lasers |
| Top-hat (flat-top) | Uniform intensity within a region | Reduces peak temperature and keyhole tendency; used in DED and some PBF |
| Ring or annular | Low-intensity center, high-intensity ring | Commercial adjustable beam mode fiber lasers; reduces spatter and porosity in some studies [Inference] |
| Multi-spot or multi-beam | Several foci | Increase productivity or control thermal fields |
| Elliptical / line-shaped | Anisotropic heating | Used for preheating and post-heating |
| Dynamic shaped (oscillating, wobbling) | Fast beam oscillation in a pattern | Widening melt pool, altering solidification [Inference] |

**Spot Size and Power Density**

Typical LPBF beam diameters are roughly 50 to 120 µm (1/e² diameter) for commonly used systems, with powers from a few hundred watts up to 1 kW or more for some multi-laser platforms. Power density is:

$$I_{avg} = \frac{P}{\pi r_b^2}$$

For $P = 300$ W and $r_b = 40$ µm, the average irradiance is about $6 \times 10^{9}$ W/m² (equivalent to 600 kW/cm²).

**Interaction Time**

The effective interaction (dwell) time at a point is:

$$t_{int} = \frac{2 r_b}{v}$$

For $r_b = 40$ µm and $v = 1$ m/s, $t_{int} = 80\ \mu\text{s}$. The thermal diffusion length during that time is $\sqrt{\alpha_d t_{int}}$, which for $\alpha_d \approx 5 \times 10^{-6}$ m²/s is about 20 µm, comparable to the beam radius. This scaling shows that heat conduction and beam motion are of similar order in LPBF.

**Pulsed versus Continuous Wave**

| Mode | Characteristics | AM Usage |
| --- | --- | --- |
| Continuous wave (CW) | Constant power | Dominant in modern LPBF and DED |
| Modulated / quasi-CW | Power modulation in pulses from microseconds to milliseconds | Point-exposure strategies and some early LPBF systems |
| Nanosecond pulsed | High peak power, short pulse | Micromachining, surface texturing; thermal effects differ |
| Femtosecond / picosecond | Ultrashort pulses; non-thermal ablation | Micro-AM, two-photon polymerization, precision cutting |

For ultrashort pulses, electron and lattice temperatures decouple on picosecond scales (two-temperature model), and material removal can proceed before significant heat conduction. This regime is less common in bulk AM.

### Polymer Laser Absorption

**CO₂ Laser and Polymer Powders**

Most organic polymers absorb strongly at 10.6 µm through vibrational modes (C–H, C–O, C–N, C=O). The absorption coefficient is large, and penetration depth in the polymer powder is on the order of tens to hundreds of micrometers depending on packing and scattering. Polyamide (PA12, PA11), polypropylene, TPU, and many polyesters are processed by CO₂-laser SLS because of this coupling.

**Near-Infrared Absorption and Absorber Additives**

At ~1 µm, pristine unfilled polymers absorb weakly and scatter strongly, so effective coupling is low. Additives such as carbon black, graphite, or NIR-absorbing dyes raise absorptivity and allow diode or fiber laser use. Colorant and filler choice therefore affects processability and final part color.

**Scattering in Polymer Powder Beds**

The powder bed scatters light, and the effective penetration depth depends on particle size, refractive index, and packing. A diffusion-type or Kubelka–Munk description can be applied:

$$\frac{K}{S} = \frac{(1 - R_\infty)^2}{2R_\infty}$$

where $K$ is the absorption coefficient, $S$ is the scattering coefficient, and $R_\infty$ is the diffuse reflectance of an optically thick layer. [Inference] Kubelka–Munk analysis assumes diffuse illumination and is an approximation for collimated laser beams.

**Energy Density for Polymer SLS**

A common process-window metric is:

$$E_{A} = \frac{P}{v\,h_s}$$

where $h_s$ is scan spacing, yielding areal energy density (J/mm²). Sintering quality depends on both $E_A$ and bed temperature. [Inference] Empirical processing windows are machine- and material-specific.

**Multi Jet Fusion and High-Speed Sintering Analogy**

Although these processes do not use a laser beam, they rely on the same absorptivity principle: infrared-absorbing inks deposited on selected areas raise local absorptivity, so a broad-spectrum lamp heats treated areas above the melting point while untreated powder remains below it.

### Vapor Plume, Spatter, and Atmosphere Interactions

**Plume Attenuation**

Metal vapor and entrained ionized species (a weakly ionized plume) can absorb or scatter incident light, a process called **inverse Bremsstrahlung** absorption in plasma, which scales as $\lambda^3$ and therefore is more significant for CO₂ lasers than for 1 µm lasers. At LPBF power densities and pressures (argon at near-atmospheric pressure), plume attenuation of 1 µm light is typically small, though it can be non-negligible at high power. [Inference] Plume effects are more pronounced in high-power DED and welding; in LPBF the gas flow removes spatter and condensate, preventing laser beam attenuation and contamination of optics.

**Laser–Spatter Interaction**

Spatter particles ejected from the melt pool cross the laser beam, absorbing and scattering energy and sometimes falling back on the powder bed where they form defects. Spatter formation correlates with recoil pressure, powder entrainment by the metal vapor jet, and melt pool instabilities.

**Gas Flow and Denudation**

Ambient gas entrainment by the vapor jet (Bernoulli effect) sweeps powder toward the melt pool, leaving a denuded zone adjacent to the track. The lateral extent of denudation influences the local powder layer thickness and therefore the absorptivity and melt depth of adjacent tracks.

**Atmosphere**

Oxygen content affects surface oxidation and, in turn, absorptivity and wetting. Reactive atmospheres alter coupling and melt pool behavior. Inert argon or nitrogen at near-atmospheric pressure is typical in LPBF, while vacuum conditions apply to electron beam processes (a different beam–matter interaction mechanism that does not rely on optical absorptivity).

### Heat Source Modeling

**Surface Gaussian Flux**

For moderate power densities in conduction mode, the heat flux can be written as:

$$q(r) = \frac{2\,A\,P}{\pi r_b^2}\exp\left(-\frac{2r^2}{r_b^2}\right)$$

where $A$ is absorptivity. The absorbed power $Q = A\,P$ is the key parameter calibrated in models.

**Volumetric Heat Source in Powder**

A depth-distributed source captures deposition through a powder layer:

$$q(r, z) = \frac{2\,A\,P}{\pi r_b^2}\,\frac{\beta_v}{1 - e^{-\beta_v L_p}}\,e^{-\beta_v z}\exp\left(-\frac{2r^2}{r_b^2}\right), \quad 0 \le z \le L_p$$

where $\beta_v$ is an effective extinction coefficient of the powder layer and $L_p$ is layer thickness. [Inference] The form shown applies to a layer-limited Beer–Lambert-type attenuation and requires calibration of $\beta_v$.

**Goldak and Conical Sources**

Double-ellipsoid (Goldak) and conical (or cylindrical with depth-dependent intensity) heat sources approximate keyhole-mode heating by distributing power volumetrically. Their shape parameters are fitted to measured melt pool cross-sections. The conical source with linearly decaying intensity is widely used for keyhole welding and deep-penetration AM simulations.

**Ray Tracing**

Monte Carlo ray tracing follows discrete rays through a geometric representation of a powder bed or keyhole, applying Fresnel reflection at each interaction to determine spatially resolved absorption. This method is used to compute effective absorptivity as a function of powder packing and keyhole shape and to supply heat source distributions for thermal models. Computational cost scales with the number of rays and geometric complexity.

**Energy Balance**

A simplified balance for a scan track links absorbed power to melting:

$$A\,P = \rho\,v\,A_{cs}\left[c_p\,(T_m - T_0) + L_f\right] + Q_{loss}$$

where $A_{cs}$ is the melt cross-sectional area, $L_f$ is the latent heat of fusion per unit mass, and $Q_{loss}$ includes conduction to surroundings, convection, radiation, and vaporization. The melting efficiency is the fraction of absorbed energy used in heating and melting the material. [Inference] Melting efficiency in LPBF is often on the order of tens of percent, and conduction losses to the substrate account for the remainder in many conditions.

**Worked Example: Absorbed Power and Melt Cross-Section**

For 316L with $P = 200$ W, effective absorptivity $A = 0.6$, $v = 0.8$ m/s, $\rho = 7900$ kg/m³, $c_p = 500$ J/(kg·K), $T_m - T_0 = 1400$ K, and $L_f = 2.7 \times 10^5$ J/kg:

Absorbed power:

$$Q = A\,P = 0.6 \times 200 = 120\ \text{W}$$

Volumetric energy required per unit volume to heat and melt:

$$e_v = \rho\left[c_p (T_m - T_0) + L_f\right] = 7900 \times \left[500 \times 1400 + 2.7 \times 10^{5}\right] = 7900 \times 9.7 \times 10^{5} \approx 7.66 \times 10^{9}\ \text{J/m}^3$$

If 100% of absorbed power went to melting, the melt cross-sectional area would be:

$$A_{cs} = \frac{Q}{e_v\,v} = \frac{120}{7.66 \times 10^{9} \times 0.8} \approx 1.96 \times 10^{-8}\ \text{m}^2 = 1.96 \times 10^{4}\ \mu\text{m}^2$$

For a semicircular melt pool of radius $r_m$, $A_{cs} = \pi r_m^2/2$ gives $r_m \approx 112\ \mu\text{m}$. Real pools are smaller because of conduction losses and a melting efficiency below 1, so this number is an upper bound. [Inference] With a melting efficiency of about 0.3 to 0.5, the predicted radius falls in the range of roughly 60 to 80 µm, which is consistent with typical LPBF melt pool dimensions.

### Measurement of Absorptivity

| Technique | Principle | Notes |
| --- | --- | --- |
| Integrating sphere with spectrophotometer | Measures hemispherical reflectance and transmittance of powders and solids; $A = 1 - R - T$ | Room temperature; wavelength-resolved; does not capture melt dynamics |
| Calorimetry | Measures temperature rise of a substrate or sample after a laser pulse or track | Gives effective absorptivity under process-like conditions; requires careful loss accounting |
| Direct reflectance measurement with laser and power meter | Laser reflected from sample into an integrating sphere or large-area detector | Works for bulk and powder; sensitive to angular reflection |
| Ellipsometry | Measures polarization change on reflection to obtain $n$ and $\kappa$ | Flat, smooth solids; yields optical constants |
| Photoacoustic or photothermal methods | Detects heating from absorbed light | Sensitive to small absorption |
| In-situ with integrating sphere on LPBF testbed | Captures reflected light during scanning | Provides dynamic absorptivity through melting and keyhole transitions |
| High-speed imaging with synchrotron X-ray | Visualizes keyhole and vapor depression depth | Not a direct absorptivity measurement, but supports correlation with effective absorptivity |
| Inverse thermal modeling | Fit absorptivity to match measured melt pool geometry or temperature | Common in simulation; compensates for unmodeled physics |
| Pyrometry and thermal imaging | Indirect temperature-based estimates | Emissivity uncertainty confounds conversion to absorptivity |

**Kirchhoff's Law Note**

For a surface in thermal equilibrium, spectral emissivity equals spectral absorptivity at the same wavelength and direction: $\varepsilon_\lambda = A_\lambda$. This relationship allows emissivity measurements to inform absorptivity at the same wavelength, but the two are not equal across different wavelengths, so emissivity at pyrometer wavelengths does not give laser absorptivity at 1070 nm directly. [Inference] Practical application requires spectral data at the wavelength of interest.

### Numerical Example: Absorptivity Calculation from Optical Constants

The following script computes normal-incidence absorptivity and optical penetration depth from complex refractive indices at 1070 nm. The optical constants are illustrative and vary by source and temperature.

```python
import numpy as np

def absorptivity_normal(n, k):
    R = ((n - 1) ** 2 + k ** 2) / ((n + 1) ** 2 + k ** 2)
    return 1.0 - R, R

def penetration_depth(k, wavelength_nm):
    # delta = lambda / (4 pi k), returns nm
    return wavelength_nm / (4.0 * np.pi * k)

materials = {
    # name: (n, k) at ~1070 nm (illustrative values)
    "Stainless steel": (3.5, 4.2),
    "Titanium alloy":  (3.3, 4.0),
    "Aluminum":        (1.5, 9.5),
    "Copper":          (0.25, 6.9),
}

wavelength = 1070.0  # nm
for name, (n, k) in materials.items():
    A, R = absorptivity_normal(n, k)
    d = penetration_depth(k, wavelength)
    print(f"{name:16s} A = {A:.3f}  R = {R:.3f}  delta = {d:5.1f} nm")

# Multiple-reflection amplification in a cylindrical cavity (simple model)
def cavity_absorptivity(A_wall, aspect_ratio):
    # Approximate fraction escaping ~ opening area / (opening + wall area)
    # with f_escape = 1 / (1 + 4*aspect_ratio) (simplified geometric estimate)
    f_escape = 1.0 / (1.0 + 4.0 * aspect_ratio)
    return A_wall / (A_wall + (1.0 - A_wall) * f_escape)

for ar in [0.0, 0.5, 1.0, 2.0, 5.0]:
    print(f"Cavity aspect ratio {ar:3.1f}  A_eff = {cavity_absorptivity(0.3, ar):.3f}")
```

**Output**

```text
Stainless steel  A = <value>  R = <value>  delta = <value> nm
Titanium alloy   A = <value>  R = <value>  delta = <value> nm
Aluminum         A = <value>  R = <value>  delta = <value> nm
Copper           A = <value>  R = <value>  delta = <value> nm
Cavity aspect ratio 0.0  A_eff = <value>
...
```

The printed values follow from the illustrative optical constants and the simplified geometric cavity model. The Fresnel calculation yields a low absorptivity for aluminum and copper and higher values for steel and titanium, and the skin depth is on the order of tens of nanometers, which confirms surface-localized absorption. The cavity model illustrates qualitatively that effective absorptivity rises with aspect ratio as repeated reflections trap light; it is a simplification and does not represent real keyhole geometry or dynamics.

### Diagram: Energy Partition at a Powder Bed

The following raw SVG illustrates the partition of incident laser power into reflected, absorbed, and lost components, along with multiple reflections in the powder layer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" role="img" aria-label="Laser energy partition at a powder bed">
<title>Laser Energy Partition at a Powder Bed (svg_diagram)</title>
<rect x="0" y="0" width="720" height="420" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">Laser Energy Partition at a Powder Bed (svg_diagram)</text>
<rect x="80" y="330" width="560" height="50" fill="#9ca3af" stroke="#374151" />
<text x="360" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Solid substrate / previously consolidated layers</text>
<circle cx="200" cy="300" r="14" fill="#d1d5db" stroke="#374151" />
<circle cx="232" cy="306" r="14" fill="#d1d5db" stroke="#374151" />
<circle cx="264" cy="300" r="14" fill="#d1d5db" stroke="#374151" />
<circle cx="296" cy="306" r="14" fill="#d1d5db" stroke="#374151" />
<circle cx="328" cy="300" r="14" fill="#d1d5db" stroke="#374151" />
<circle cx="392" cy="300" r="14" fill="#d1d5db" stroke="#374151" />
<circle cx="424" cy="306" r="14" fill="#d1d5db" stroke="#374151" />
<circle cx="456" cy="300" r="14" fill="#d1d5db" stroke="#374151" />
<circle cx="488" cy="306" r="14" fill="#d1d5db" stroke="#374151" />
<circle cx="520" cy="300" r="14" fill="#d1d5db" stroke="#374151" />
<ellipse cx="360" cy="312" rx="30" ry="16" fill="#fb923c" stroke="#b91c1c" />
<text x="360" y="316" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111">Melt pool</text>
<text x="200" y="283" font-family="sans-serif" font-size="11" fill="#111">Powder particles</text>
<line x1="360" y1="60" x2="360" y2="262" stroke="#b91c1c" stroke-width="3" marker-end="url(#la)" />
<text x="372" y="95" font-family="sans-serif" font-size="12" fill="#111">Incident laser power P</text>
<line x1="300" y1="262" x2="205" y2="140" stroke="#1d4ed8" stroke-width="2" marker-end="url(#lb)" />
<text x="80" y="135" font-family="sans-serif" font-size="11" fill="#111">Specular / diffuse reflection R</text>
<line x1="410" y1="262" x2="500" y2="190" stroke="#1d4ed8" stroke-width="2" marker-end="url(#lb)" />
<text x="505" y="185" font-family="sans-serif" font-size="11" fill="#111">Multiple reflections, re-absorbed</text>
<line x1="440" y1="282" x2="540" y2="250" stroke="#1d4ed8" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#lb)" />
<text x="395" y="240" font-family="sans-serif" font-size="11" fill="#b91c1c">Absorbed Q = A·P</text>
<text x="360" y="402" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#555">Schematic only; not to scale. A + R + T = 1; T ≈ 0 for metals</text>
</svg>

### Interaction Workflow

```mermaid
flowchart TD
    A[Laser source: wavelength, power, beam profile, polarization] --> B[Beam delivery: optics, scanner, focus]
    B --> C[Surface: powder bed or solid]
    C --> D{Interaction at surface}
    D --> E[Reflection R]
    D --> F[Absorption A within skin depth]
    D --> G[Transmission T ~ 0 for metals]
    F --> H[Heating and melting]
    C --> I[Multiple reflections in powder layer]
    I --> F
    H --> J{Power density regime}
    J -- Low --> K[Conduction mode: A near surface value]
    J -- Medium --> L[Transition mode]
    J -- High --> M[Keyhole mode: vapor depression]
    M --> N[Multiple reflections in cavity: A rises]
    M --> O[Recoil pressure, spatter, instability]
    K --> P[Melt pool geometry and solidification]
    L --> P
    N --> P
    O --> Q[Keyhole porosity, spatter defects]
```

### Modeling and Simulation Approaches

| Approach | Use | Notes |
| --- | --- | --- |
| Fresnel equations with optical constants | Flat-surface absorptivity vs. wavelength, angle, polarization | Needs reliable $n$, $\kappa$ as functions of temperature |
| Drude–Lorentz models | Spectral dependence including interband transitions | Parameters fitted to data |
| Ray tracing in powder beds | Effective absorptivity and depth-resolved heat deposition | Geometric optics; valid when particle size much larger than wavelength |
| Discrete element method (DEM) plus ray tracing | Realistic powder packing and absorptivity | Computationally intensive |
| Wave-optics (FDTD, Mie scattering) | Sub-wavelength particles and surface structures | Computationally demanding; used for nanoparticles and LIPSS |
| Volumetric heat source models (Goldak, conical, cylindrical) | Part-scale thermal simulations | Require calibration against measured pool dimensions |
| Multiphysics melt pool CFD with ray tracing | Keyhole, recoil, Marangoni, dynamic absorptivity | High fidelity; short track lengths only |
| Reduced-order and scaling models | Keyhole threshold, melt pool size estimation | Fast; limited applicability |
| Data-driven models | Predict melt pool dimensions and effective absorptivity from process parameters | Need training data; extrapolation risk |

### Process Implications and Defects

| Symptom | Laser–Matter Interaction Cause | Mitigation |
| --- | --- | --- |
| Poor melting or lack of fusion on Al and Cu alloys | Low absorptivity at 1 µm; high reflectivity and high thermal conductivity | Higher power, shorter-wavelength lasers (green, blue), preheating, surface-modified powders |
| Keyhole porosity | Excess power density; vapor depression collapse | Reduce power or raise speed; beam shaping; remelt strategies |
| Inconsistent track width and depth | Varying effective absorptivity from powder-to-solid transition, denudation, oxidation | Control powder layer uniformity, gas flow, oxygen level |
| Spatter and powder contamination | Recoil pressure and vapor jet; ambient gas entrainment | Optimize gas flow, scan strategy, parameters |
| Balling | Unstable melt track at high speed; Plateau–Rayleigh-type instability | Lower speed, improved wetting, oxygen control |
| Reflection damage to optics (high-reflectivity metals) | Back-reflection into the laser delivery path | Use isolators, tilt components, maintain coatings |
| Surface discoloration and oxide formation | Oxygen contamination raising absorptivity locally | Maintain inert atmosphere; monitor oxygen |
| Laser power drift or optics contamination | Attenuation of delivered power; reduced effective absorbed energy | Routine power calibration and optics maintenance |
| Part-to-part variation across build plate | Incidence angle changes at the plate edges (scanner field curvature), gas flow variation | Machine calibration, parameter zones, gas-flow design |

### Safety Considerations

Industrial AM lasers are typically Class 4 and present eye and skin hazards from direct and diffusely scattered radiation, fire risk, and fume and particulate hazards. Enclosed systems with interlocks are standard in commercial machines. Appropriate laser safety standards, wavelength-specific eyewear ratings, and site-specific procedures apply. [Inference] Specific regulatory requirements vary by region and should be confirmed with applicable standards (for example, IEC 60825 series) and local authorities.

### Design and Process Selection Considerations

1. **Match wavelength to material:** Use near-infrared for steels, titanium, and nickel alloys; consider green or blue wavelengths for copper, gold, and other high-reflectivity metals.
2. **Choose the melting regime deliberately:** Conduction mode favors stability and low porosity; keyhole mode favors depth and throughput in DED and welding.
3. **Calibrate effective absorptivity:** Use calorimetry or melt pool measurements with the actual powder lot and machine instead of assuming literature values.
4. **Control powder characteristics:** Particle size distribution, oxide content, layer thickness, and packing density influence absorptivity.
5. **Monitor the optical train:** Protective windows, lenses, and scanners degrade, reducing delivered power and changing the focus.
6. **Consider beam shaping:** Ring, top-hat, and multi-spot profiles change the intensity distribution and can reduce keyholing and spatter.
7. **Manage atmosphere:** Maintain low and stable oxygen levels, and use appropriate gas flow to remove plume and spatter.
8. **For polymers:** Match the laser wavelength to the polymer's absorption band, or add NIR absorbers for shorter wavelengths.

**Conclusion**

Laser–matter interaction determines how much of the delivered optical power becomes heat in the workpiece. Fresnel reflection, governed by the complex refractive index, sets the baseline absorptivity of a surface, while the Drude free-electron response and interband transitions explain the strong wavelength dependence between metals such as steel, titanium, aluminum, and copper. Powder beds raise effective absorptivity through multiple reflections, and keyhole formation raises it further at the cost of instability and porosity. Absorptivity varies with temperature, surface state, angle, polarization, and melting regime, so effective values used in thermal models are commonly calibrated against measurements. For polymers, vibrational absorption at the CO₂ wavelength allows efficient sintering, while absorbers enable near-infrared processing. Quantitative values of absorptivity, extinction coefficients, and thresholds vary with material, machine, and measurement method, so they should be validated for each system and application.

**Related Topics**

- Heat Transfer in Layerwise Processes
- Photochemistry and Light Matter Interaction
- Melt Pool Dynamics and Keyhole Physics
- Solidification and Crystallization Kinetics
- Laser Powder Bed Fusion Process Parameters and Scan Strategies
- Directed Energy Deposition Process Physics
- Powder Characteristics and Powder Bed Packing
- Beam Shaping and Multi-Beam Strategies in PBF
- Processing Copper and Reflective Alloys with Green and Blue Lasers
- Process Monitoring: Coaxial Melt Pool Sensing and Optical Tomography