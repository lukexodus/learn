## Ultrafast Laser Processing in Additive Contexts


### Overview and Scope

**Ultrafast laser processing** uses pulses with durations from roughly 10 fs to about 10 ps. This covers femtosecond (below 1 ps) and picosecond sources, and sometimes pulses of tens to hundreds of picoseconds. Because the pulse ends before significant heat leaves the focal region, energy deposition is highly localized in space and time, and the interaction is dominated by nonlinear absorption. This makes ultrafast lasers useful for feature sizes and materials that nanosecond or continuous-wave (CW) lasers handle poorly.

The term "additive contexts" covers three groups of processes:

| Group | Role of the ultrafast laser | Examples |
| --- | --- | --- |
| **Direct additive** | Builds or modifies material voxel by voxel | Two-photon polymerization (TPP), multiphoton photoreduction of metal ions, ultrafast powder bed fusion and nanoparticle sintering (research stage) |
| **Additive-adjacent** | Transfers, joins, or writes inside a volume | Laser-induced forward transfer (LIFT), ultrafast glass welding, direct laser writing and selective laser-induced etching (SLE) in transparent materials |
| **Hybrid and post-processing** | Subtractive or surface operations on printed parts | Micro-drilling, cutting, texturing (including laser-induced periodic surface structures), ablative finishing, support or feature removal |

**Key Points**

- Nonlinear absorption (multiphoton and tunnel ionization, avalanche ionization) confines energy deposition to the focal volume, even inside transparent media.
- Ultrashort pulses reduce, but do not eliminate, thermal effects. At megahertz repetition rates, heat accumulation can reintroduce thermal behavior.
- Ultrafast sources are expensive and have low average power compared with CW fibre lasers used in metal powder bed fusion, so the process is chosen where resolution, material range, or heat-affected zone control outweighs throughput.
- Parameter values in this reference are typical orders of magnitude. Actual windows depend on material, optics, laser, and test method.

```mermaid
flowchart LR
    U["Ultrafast laser processing in additive contexts"] --> A["Direct additive"]
    U --> B["Additive-adjacent"]
    U --> C["Hybrid and post-processing"]
    A --> A1["Two-photon polymerization"]
    A --> A2["Multiphoton photoreduction"]
    A --> A3["Ultrafast PBF and sintering"]
    B --> B1["Laser-induced forward transfer"]
    B --> B2["Glass welding"]
    B --> B3["Direct writing and SLE in glass"]
    C --> C1["Micro-drilling and cutting"]
    C --> C2["Texturing and LIPSS"]
    C --> C3["Ablative finishing"]
```

### Ultrafast Laser Fundamentals

#### Pulse Parameters

| Parameter | Symbol | Typical range | Role |
| --- | --- | --- | --- |
| Pulse duration (FWHM) | $\tau$ | 10 fs – 10 ps | Sets peak intensity and energy-coupling regime |
| Pulse energy | $E_p$ | nJ (oscillators, TPP) to mJ (amplified systems) | Sets fluence for a given spot |
| Repetition rate | $f_{rep}$ | Single shot to about 100 MHz; bursts at MHz–GHz | Sets throughput and heat accumulation |
| Wavelength | $\lambda$ | 343, 515, 780, 800, 1030, 1064 nm common | Sets focusing limit and linear absorption |
| Average power | $P_{avg} = E_p f_{rep}$ | mW (TPP) to hundreds of W (research systems) | Sets throughput |
| Focal waist (1/e² radius) | $w_0$ | 0.2 – 50 µm | Sets resolution and fluence |
| Beam quality | $M^2$ | 1.0 – 1.5 typical | Sets achievable focus |

Useful relations for a Gaussian beam with Gaussian temporal profile are:

$$F_0 = \frac{2E_p}{\pi w_0^2} \qquad I_0 \approx \frac{0.94\,F_0}{\tau}$$

where $F_0$ is peak fluence and $I_0$ is peak intensity. For a scanned beam of speed $v$, the pulse overlap and effective pulses per spot are:

$$O = 1 - \frac{v}{2w_0 f_{rep}} \qquad N_{eff} \approx \frac{2w_0 f_{rep}}{v} = \frac{1}{1-O}$$

The focal waist for a beam of input radius $w_{in}$ focused by a lens of focal length $f$ is approximately:

$$w_0 \approx \frac{M^2\lambda f}{\pi w_{in}}$$

#### Timescales of Interaction

The following figure orders the laser pulse durations against the material response times. The key idea is that fs and ps pulses end before electron–lattice energy transfer and melting develop, while nanosecond pulses overlap with them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 360" width="920" height="360" role="img" aria-label="Timescales of ultrafast laser-matter interaction on a logarithmic time axis">
<title>Timescales of Ultrafast Laser–Matter Interaction (svg_diagram)</title>
<rect x="0" y="0" width="920" height="360" fill="#ffffff" />
<text x="460" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Timescales of Ultrafast Laser–Matter Interaction (svg_diagram)</text>
<text x="460" y="42" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Order-of-magnitude ranges for metals; values vary with material and excitation</text>
<line x1="240" y1="52" x2="240" y2="300" stroke="#dddddd" />
<line x1="309" y1="52" x2="309" y2="300" stroke="#dddddd" />
<line x1="378" y1="52" x2="378" y2="300" stroke="#dddddd" />
<line x1="447" y1="52" x2="447" y2="300" stroke="#dddddd" />
<line x1="516" y1="52" x2="516" y2="300" stroke="#dddddd" />
<line x1="584" y1="52" x2="584" y2="300" stroke="#dddddd" />
<line x1="653" y1="52" x2="653" y2="300" stroke="#dddddd" />
<line x1="722" y1="52" x2="722" y2="300" stroke="#dddddd" />
<line x1="791" y1="52" x2="791" y2="300" stroke="#dddddd" />
<line x1="860" y1="52" x2="860" y2="300" stroke="#dddddd" />
<text x="230" y="80" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Laser pulse duration</text>
<rect x="309" y="62" width="138" height="26" rx="3" fill="#2a7fb8" />
<text x="378" y="79" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">fs: 10 fs–1 ps</text>
<rect x="447" y="62" width="69" height="26" rx="3" fill="#2a9d8f" />
<text x="481" y="79" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">ps: 1–10 ps</text>
<rect x="653" y="62" width="138" height="26" rx="3" fill="#c27c0e" />
<text x="722" y="79" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">ns: 1–100 ns</text>
<text x="230" y="124" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Electron thermalization</text>
<rect x="309" y="106" width="69" height="26" rx="3" fill="#8e6bbf" />
<text x="343" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">10–100 fs</text>
<text x="230" y="168" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Electron–lattice coupling</text>
<rect x="447" y="150" width="69" height="26" rx="3" fill="#a24f93" />
<text x="481" y="167" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">1–10 ps</text>
<text x="230" y="212" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Melt, spallation, plume</text>
<rect x="516" y="194" width="137" height="26" rx="3" fill="#d1604d" />
<text x="584" y="211" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">10 ps–1 ns</text>
<text x="230" y="256" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Heat diffusion, 1–10 µm</text>
<rect x="722" y="238" width="138" height="26" rx="3" fill="#5c6b73" />
<text x="791" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">10 ns–10 µs (continues)</text>
<line x1="729" y1="52" x2="729" y2="280" stroke="#b22222" stroke-dasharray="4,3" />
<line x1="860" y1="52" x2="860" y2="280" stroke="#b22222" stroke-dasharray="4,3" />
<text x="723" y="276" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#b22222">80 MHz period (12.5 ns)</text>
<text x="854" y="276" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#b22222">1 MHz period (1 µs)</text>
<line x1="240" y1="300" x2="860" y2="300" stroke="#333333" stroke-width="1.5" />
<text x="240" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">1 fs</text>
<text x="309" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">10 fs</text>
<text x="378" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">100 fs</text>
<text x="447" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">1 ps</text>
<text x="516" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">10 ps</text>
<text x="584" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">100 ps</text>
<text x="653" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">1 ns</text>
<text x="722" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">10 ns</text>
<text x="791" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">100 ns</text>
<text x="860" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">1 µs</text>
<text x="550" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Time (logarithmic scale)</text>
</svg>

#### Energy Coupling in Metals: Two-Temperature Model

Absorbed energy first heats the conduction electrons, which thermalize among themselves within tens of femtoseconds. They then transfer energy to the lattice over roughly 1–10 ps. The **two-temperature model** (Anisimov, 1974) describes this with coupled equations for electron temperature $T_e$ and lattice temperature $T_l$:

$$C_e(T_e)\frac{\partial T_e}{\partial t} = \nabla\cdot\left(\kappa_e\nabla T_e\right) - G\left(T_e - T_l\right) + S(\mathbf{r},t)$$



$$C_l\frac{\partial T_l}{\partial t} = G\left(T_e - T_l\right)$$

where $C_e$ and $C_l$ are electron and lattice heat capacities, $\kappa_e$ the electron thermal conductivity, $G$ the electron–phonon coupling constant, and $S$ the laser source term. The coupling time scales roughly as $C_e/G$. When $\tau$ is much shorter than this time, energy is deposited before lattice heating begins, which limits the heat-affected zone. Model outputs are sensitive to temperature-dependent material parameters, so they are best used for trends.

#### Energy Coupling in Dielectrics and Polymers

Transparent materials do not absorb linearly at the laser wavelength. Free electrons are generated by photoionization and then amplified by avalanche ionization. The **Keldysh parameter** distinguishes the photoionization regime:

$$\gamma = \frac{\omega}{e}\sqrt{\frac{m_{r}\,c\,n\,\varepsilon_0\,E_g}{I}}$$

where $\omega$ is the angular frequency, $m_r$ the reduced electron–hole mass, $n$ the refractive index, $E_g$ the band gap, and $I$ the intensity. Values of $\gamma$ well below 1 indicate tunnel ionization, well above 1 indicate multiphoton ionization, and intermediate values a mixture. For multiphoton ionization, the minimum photon number is $N = \lceil E_g/\hbar\omega\rceil$. For fused silica ($E_g \approx 9$ eV), $N \approx 6$ at 800 nm and $N \approx 8$ at 1030 nm.

A simplified rate equation for free-electron density $n_e$ is:

$$\frac{dn_e}{dt} = \sigma_N I^N + \alpha_{av}\,I\,n_e - \frac{n_e}{\tau_r}$$

where $\sigma_N$ is the $N$-photon ionization coefficient, $\alpha_{av}$ the avalanche coefficient, and $\tau_r$ the recombination or trapping time. Modification thresholds are often associated with $n_e$ approaching the critical density:

$$n_c = \frac{\varepsilon_0 m_e\omega^2}{e^2}$$

which is of order $10^{21}\ \mathrm{cm^{-3}}$ in the near-infrared.

In photopolymers, the photoinitiator undergoes **two-photon absorption (TPA)**, whose rate scales as $I^2$. TPA strength is reported as a cross-section $\sigma_2$ in Göppert-Mayer (GM) units ($1\ \mathrm{GM} = 10^{-50}\ \mathrm{cm^4\,s\,photon^{-1}}$). Values range from fractions of a GM for some commercial initiators to hundreds of GM or more for engineered ones.

#### Ablation Threshold and Efficiency

Crater depth per pulse in the low-fluence regime follows a logarithmic law:

$$d(F) = \delta\ln\!\left(\frac{F}{F_{th}}\right)$$

where $\delta$ is an effective penetration depth and $F_{th}$ the threshold fluence. At higher fluence a second regime with a larger effective depth often appears.

The **Liu method** (Liu, 1982) extracts $w_0$ and $F_{th}$ from measured crater diameters $D$ at several pulse energies:

$$D^2 = 2w_0^2\ln\!\left(\frac{F_0}{F_{th}}\right) = 2w_0^2\ln\!\left(\frac{E_p}{E_{th}}\right)$$

A plot of $D^2$ against $\ln E_p$ is linear, with slope $2w_0^2$ and intercept giving $E_{th}$, from which $F_{th} = 2E_{th}/(\pi w_0^2)$.

For a Gaussian beam in the logarithmic regime, the removed volume per pulse is:

$$V_p = \frac{\pi}{4}\,w_0^2\,\delta\,\ln^2\!\left(\frac{F_0}{F_{th}}\right)$$

The energy-specific removal $V_p/E_p$ is maximal at:

$$F_{opt} = e^2 F_{th} \approx 7.4\,F_{th}$$

(Neuenschwander and co-workers). This follows from the single-logarithmic model, so real optima shift when a second regime, plasma shielding, or heat accumulation appears. The relation sets a practical rule: with a given spot size, pulse energy should be chosen near $e^2F_{th}$, and extra average power is best used by increasing repetition rate, splitting the beam into several spots, or enlarging the spot.

**Incubation** lowers the threshold for repeated pulses on the same site:

$$F_{th}(N) = F_{th}(1)\,N^{S-1}$$

where $S \le 1$ is an incubation coefficient. A value of $S<1$ indicates cumulative modification such as defect formation or roughening, so thresholds measured at single-shot conditions overestimate the threshold for scanned processing.

#### Heat Accumulation and Burst Mode

The characteristic thermal diffusion time across the focal spot is:

$$t_d = \frac{w_0^2}{4D}$$

where $D = \kappa/(\rho c_p)$ is the thermal diffusivity. When the pulse period $1/f_{rep}$ is shorter than $t_d$ and successive pulses overlap spatially, residual heat accumulates and the process behaves partly like a CW or nanosecond thermal process. This affects recast layers, discoloration, and heat-affected zones, and in glass it enables ultrafast welding. Mitigation options:

- Increase scan speed so that pulses are spatially separated (galvanometer or polygon scanners reach tens to hundreds of m/s).
- Reduce repetition rate or use pulse picking.
- Use **GHz burst mode**, in which a burst of closely spaced low-energy pulses is delivered; at suitable settings, ablation cooling has been reported to improve removal efficiency (Kerse et al., *Nature*, 2016). Benefits depend on material and parameters.

#### Nonlinear Propagation

When peak power exceeds the critical power for self-focusing:

$$P_{cr} \approx \frac{3.77\,\lambda^2}{8\pi\,n_0\,n_2}$$

(with $n_0$ the linear and $n_2$ the nonlinear refractive index), the beam can self-focus and form filaments in transparent media. For fused silica, $P_{cr}$ is of order a few MW near 800 nm. Filamentation elongates and distorts the modified region, which is undesirable for precise 3D writing, so deep writing normally uses high numerical aperture (NA) focusing, moderate pulse energies, and spherical-aberration correction.

**Key Points**

- Metals are governed by electron–phonon coupling, and dielectrics by photo- and avalanche ionization.
- Efficient ablation targets a fluence near $e^2F_{th}$, with the threshold corrected for incubation.
- Heat accumulation depends on repetition rate and scan speed jointly, not on pulse duration alone.
- Critical-power self-focusing limits clean deep writing in transparent materials.

### Process Families

#### Two-Photon Polymerization

**Two-photon polymerization (TPP)** is a direct-laser-writing process in which a tightly focused near-infrared femtosecond beam initiates polymerization in a photoresist only where two-photon absorption exceeds a threshold. Since absorption scales as $I^2$ and the intensity is high only near the focus, polymerization is confined to a voxel inside the volume, so arbitrary 3D geometry can be written without layer-wise recoating. It was introduced for 3D microfabrication by Maruo, Nakamura, and Kawata (1997), and a micro-bull sculpture with sub-diffraction-limit features was shown by Kawata et al. (*Nature*, 2001).

**Resolution.** For a diffraction-limited focus of numerical aperture NA, the ideal intensity point spread function has a FWHM of about $0.51\lambda/\mathrm{NA}$. The TPA response scales as $I^2$, which narrows the effective FWHM by $1/\sqrt{2}$ to about $0.36\lambda/\mathrm{NA}$; for $\lambda = 780$ nm and NA = 1.4 this gives about 200 nm. Because polymerization occurs only above a dose threshold, the written voxel can be smaller than the focus by adjusting exposure. Using a threshold model with Gaussian beam profile, the dose ratio $q = I_0^2 t/D_{th}$ (with exposure time $t$ and threshold dose $D_{th}$) gives:

$$d_{xy} = w_0\sqrt{\ln q} \qquad \ell_z = 2z_R\sqrt{\sqrt{q}-1} \qquad z_R = \frac{\pi w_0^2 n}{\lambda}$$

where $d_{xy}$ is the lateral voxel diameter, $\ell_z$ the axial voxel length, and $z_R$ the Rayleigh range. The model ignores radical diffusion, oxygen inhibition, and high-NA vector effects, so it is a trend guide. Axial voxels are typically 2–4 times longer than they are wide.

| Dose ratio $q$ | $d_{xy}/w_0$ |
| --- | --- |
| 1.2 | 0.43 |
| 1.5 | 0.64 |
| 2 | 0.83 |
| 4 | 1.18 |
| 10 | 1.52 |

Since $I_0 \propto P$, the dose ratio scales as $q \propto P^2 t$. Small power changes therefore move the feature size strongly, and the usable window between the polymerization threshold and optical damage (microexplosions, bubble formation) is often narrow.

Sub-diffraction approaches include STED-inspired inhibition beams and related depletion schemes, which have produced features well below 100 nm (reviewed by Fischer and Wegener, *Laser & Photonics Reviews*, 2013).

**Scanning modes.** Galvanometer scanning writes fast within a field of view of a few hundred micrometres. Piezo-stage scanning is slower but more precise, and combined stage and galvo scanning with stitching extends the size of printed objects. Stitching introduces boundary artifacts if calibration is imperfect.

**Typical outputs.** Photonic crystals, microoptics, micromechanical metamaterials, microfluidic components, cell scaffolds, and micro-robots.

#### Direct Writing in Transparent Materials

When focused inside glass or crystals, femtosecond pulses can change the material without ablating the surface. Three modification types are commonly distinguished in fused silica and similar glasses:

| Type | Appearance | Typical use |
| --- | --- | --- |
| Type I | Smooth, mostly isotropic refractive index change | Optical waveguides (Davis et al., *Optics Letters*, 1996) |
| Type II | Birefringent nanogratings with period near $\lambda/(2n)$, oriented perpendicular to polarization (Shimotsuma et al., *Physical Review Letters*, 2003) | Birefringent elements, etch-selective paths |
| Type III | Voids from microexplosions | Optical memory, scattering marks |

**Selective laser-induced etching (SLE)** first exposes a 3D pattern inside glass, then immerses the part in an etchant (commonly aqueous KOH or HF) that removes modified regions much faster than unmodified material (Marcinkevičius et al., *Optics Letters*, 2001). Reported etch-rate contrasts are of order $10^2$–$10^3$ for suitable conditions, which allows channels, free-form cavities, and mechanisms to be cut out of a solid block. It is a laser-defined, subtractive-and-additive-like route to 3D glass microstructures, and it is often grouped with AM techniques for glass. HF and strong alkali are hazardous (see Safety).

**Ultrafast welding.** Focusing pulses at an interface between two transparent pieces, or glass and silicon, can create a small molten zone through heat accumulation at kilohertz to megahertz repetition rates. This joins components without adhesives. Direct optical contact (very small gap, typically below about 1 µm [Inference: depends on material and setup]) is usually required.

#### Laser-Induced Forward Transfer

In **laser-induced forward transfer (LIFT)** (Bohandy et al., 1986), a laser pulse is focused through a transparent carrier onto a thin donor layer, and a small volume of donor material is propelled onto a receiver substrate placed at a short distance. With femtosecond pulses and thin metal donor films (tens to hundreds of nanometres), small droplets with diameters on the order of a micrometre or below have been jetted and stacked into 3D metal pillars (e.g., Zenou et al., *Scientific Reports*, 2015). Transfer regimes include spallation of a solid disc, blister formation, and jetting, depending on fluence, film thickness, and gap. Ultrafast LIFT of metals offers small voxels, while viscous inks and pastes are more often transferred with nanosecond lasers.

Constraints: donor preparation, limited material set, receiver gap control, and variable droplet shape and placement accuracy.

#### Multiphoton Photoreduction

Focusing femtosecond pulses in a solution or polymer film containing metal ions (for example silver or gold salts) with a reducing or sensitizing species can reduce ions to metal inside the focal volume, which allows writing of metallic microstructures. The process reuses the confinement principle of TPP. Challenges include conductivity (porous or nanoparticle-composed lines have lower conductivity than bulk), line roughness, and slow write speed.

#### Ultrafast Powder Bed Fusion and Sintering

Standard laser powder bed fusion (PBF) uses CW or quasi-CW fibre lasers at hundreds of watts. Research has explored picosecond and femtosecond sources to melt or sinter powders, to process nanoparticle layers, and to reach finer features. The published body of work is smaller than for CW systems [Inference: based on relative literature volume]. At the high repetition rates required for useful throughput, heat accumulation forms a melt pool, so the process may behave partly like conventional PBF. Reported motivations include finer minimum feature size, reduced heat-affected zones, and processing of difficult materials, while the main limitation is low average power and hence low build rate. Treat claims of improved density or mechanical properties as system dependent.

#### Ultrafast Post-Processing of Printed Parts

| Operation | Purpose | Notes |
| --- | --- | --- |
| Micro-drilling | Cooling holes, filters, vents, fluidic ports in PBF metals or ceramics | Percussion, trepanning, or helical strategies; ultrashort pulses reduce recast and microcracking |
| Cutting and trimming | Remove supports, tabs, or excess features on delicate parts | Narrow kerf, minimal thermal damage |
| Texturing | Wettability, friction, biological response, optical appearance | Micro-pillars, grooves, LIPSS |
| Ablative finishing | Reduce roughness peaks on as-built surfaces | Low heat but low removal rate; best for small areas or final touch-up |
| Marking and coding | Part identification on printed parts | Low heat marking on sensitive materials |

**Laser-induced periodic surface structures (LIPSS).** Near threshold, linearly polarized ultrashort pulses produce self-organized ripples. Low-spatial-frequency LIPSS (LSFL) on metals commonly follow the surface plasmon polariton model:

$$\Lambda_{LSFL} \approx \frac{\lambda}{\mathrm{Re}(\eta)} \qquad \eta = \sqrt{\frac{\varepsilon_d\,\varepsilon_m}{\varepsilon_d+\varepsilon_m}}$$

where $\varepsilon_m$ is the complex permittivity of the metal and $\varepsilon_d$ that of the surrounding medium (1 in air). LSFL on metals typically have periods slightly below $\lambda$ and are oriented perpendicular to polarization. High-spatial-frequency LIPSS (HSFL) have periods below about $\lambda/2$. Other materials follow different mechanisms. Researchers reported surface wetting, tribology, color, and cell-adhesion changes on laser-textured implants and lattices. Outcomes depend on starting roughness, which on as-built PBF surfaces can be larger than the ripple period, so a smoother initial surface or a first ablation pass may be required.

#### Parallelization and Throughput Strategies

Because single-focus writing is slow, several approaches multiply the number of simultaneous writing spots:

- **Diffractive optical elements and spatial light modulators (SLMs)** split the beam into multiple foci, which can be dynamically reconfigured.
- **Microlens arrays** create a regular grid of foci for periodic structures.
- **Digital micromirror devices (DMDs) with temporal focusing** project a whole 2D pattern at once, so layers can be written in a single exposure while the 3D confinement of nonlinear absorption is retained [Inference: throughput gains depend on available pulse energy, which is divided among all spots].
- **Fast scanners** (resonant mirrors, acousto-optic deflectors, polygon scanners) raise scan rates.

Dividing a beam reduces the energy per spot, so parallelization is limited by laser pulse energy and by the requirement that each focus stays above its threshold.

#### Process Comparison

| Process | Typical feature size | Typical materials | Throughput | Main limitation |
| --- | --- | --- | --- | --- |
| TPP | 0.1 – 1 µm | Photoresins, hybrid polymers, hydrogels | Low to moderate | Small volumes, material set |
| SLE | 1 – 10 µm channels, 10 µm and up for structures | Fused silica, some glasses and crystals | Moderate | Etching time, hazardous etchants |
| LIFT | 0.5 – few µm voxels | Thin-film metals, some inks | Low to moderate | Donor preparation, placement accuracy |
| Photoreduction | 0.1 – few µm lines | Ag, Au (in matrices) | Low | Conductivity, roughness |
| Ultrafast PBF | Tens of µm (research) | Metals, ceramics (research) | Low | Average power |
| Ultrafast post-processing | 1 – 100 µm | Metals, ceramics, polymers, glass | Low to moderate | Removal rate, cost |

```mermaid
flowchart TD
    S["Define goal"] --> Q1{"Need new 3D voxel-scale structure?"}
    Q1 -->|"Polymer or hydrogel"| P1["Two-photon polymerization"]
    Q1 -->|"Glass or crystal"| P2["Direct writing or SLE"]
    Q1 -->|"Metal microvoxels"| P3["LIFT or photoreduction"]
    Q1 -->|"No"| Q2{"Modify an existing printed part?"}
    Q2 -->|"Holes, cuts, supports"| P4["Ultrafast drilling and cutting"]
    Q2 -->|"Surface function"| P5["Texturing and LIPSS"]
    Q2 -->|"Roughness"| P6["Ablative finishing or alternative polishing"]
    Q2 -->|"Join transparent parts"| P7["Ultrafast welding"]
```

### System Architecture

#### Laser Sources

- **Yb-doped fibre, rod, and thin-disk lasers** at 1030–1064 nm, with durations from about 200 fs to 10 ps, and harmonics at 515 and 343–355 nm. These dominate micromachining and post-processing.
- **Ti:sapphire oscillators and amplifiers** at about 800 nm, used in research and in some TPP systems.
- **Erbium-fibre lasers** at 1560 nm, frequency doubled to about 780 nm, widely used for TPP at 80–100 MHz repetition rate with nanojoule-level pulses.
- **Optical parametric amplifiers** for wavelength tunability.

TPP typically uses oscillators or low-energy fibre sources at tens of MHz with mW average power at the sample. Micromachining uses amplified sources at kHz to MHz with pulse energies of microjoules to tens of microjoules.

#### Beam Delivery and Motion

A typical machine includes a beam expander, an attenuator (half-wave plate and polarizer), a pulse picker or shutter, a scanner (galvanometer, polygon, or acousto-optic), a focusing element (objective for TPP or f-theta lens for micromachining), and precision stages. For TPP, immersion objectives with NA 1.0–1.4 are common. Dispersion compensation (pre-chirping) keeps the pulse short at the focus, as normal-dispersion optics stretch femtosecond pulses.

#### Control and Data Flow

```mermaid
flowchart LR
    A["CAD model"] --> B["Slicing or hatching"]
    B --> C["Toolpath: polylines, voxels, or hole recipes"]
    C --> D["Controller: sync scanner, stage, shutter, power"]
    D --> E["Laser exposure"]
    E --> F["In-situ monitoring: interface finder, plasma, camera"]
    F -->|"feedback"| D
    E --> G["Development, etching, or cleaning"]
    G --> H["Inspection: SEM, optical, micro-CT"]
    H -->|"recipe update"| B
```

#### In-Situ Monitoring

- **Interface finding:** reflected light or confocal signals locate the substrate or resin interface, which is essential for TPP stack height accuracy.
- **Fluorescence or scattering during writing:** gives a feedback signal for polymerization or modification.
- **Plasma emission and acoustic signals:** indicate ablation state in micromachining.
- **Coaxial cameras:** allow alignment and visual verification of drilled holes or written structures.

**Key Points**

- Dispersion management, beam pointing stability, and focus control matter as much as laser specifications for TPP and SLE.
- Parallel foci require additional calibration of intensity uniformity.

### Process Parameters and Typical Windows

The values below are order-of-magnitude starting points. All values are system, material, and test dependent.

| Process | Pulse duration | Repetition rate | Typical energy or power | Scan speed | Notes |
| --- | --- | --- | --- | --- | --- |
| TPP | 80–200 fs | 50–100 MHz | Tens of mW at the objective or below, set by threshold | 1–100 mm/s (galvo up to several hundred mm/s in some systems) | Dose scales with $P^2 t$ |
| Type I waveguide writing | 100–500 fs | 100 kHz–10 MHz | 10 nJ–1 µJ | 0.1–10 mm/s | Heat accumulation often used |
| SLE exposure | 200 fs–1 ps | 100 kHz–1 MHz | 100 nJ–1 µJ | 1–50 mm/s | Etch contrast depends on polarization and pulse energy |
| LIFT (thin-film metal) | 100 fs–ps | Single shot to kHz | Near threshold | – | Gap and film thickness critical |
| Drilling and cutting | 0.2–10 ps | 100 kHz–several MHz | µJ to tens of µJ, average W to tens of W | Tens of mm/s to m/s | Helical or trepanning for round, low-taper holes |
| LIPSS texturing | 0.1–10 ps | 100 kHz–1 MHz | Near to about 2× threshold | Set for overlap of 80–95% | Linear polarization for aligned ripples |

### Practical Examples

#### Example 1: Pulse Parameter Calculator for Ultrafast Ablation

This script chooses a pulse energy near the energy-efficient optimum $F_{opt} = e^2F_{th}(N)$, then estimates the scan speed, thermal-accumulation indicators, and rough removal rate. The inputs for threshold, incubation coefficient, penetration depth, and diffusivity are assumed values; replace them with measured data (for example from a Liu-method fit).

```python
import math

# --- inputs (assumed; replace with measured values) ---
lam     = 1.030e-6    # wavelength, m
f_len   = 0.100       # focal length, m
w_in    = 3.0e-3      # input beam radius (1/e^2), m
M2      = 1.1         # beam quality factor
tau     = 300e-15     # pulse duration (FWHM), s
f_rep   = 1.0e6       # repetition rate, Hz
overlap = 0.90        # pulse overlap along scan direction
Fth1    = 0.30        # single-pulse threshold fluence, J/cm^2 (material specific)
S       = 0.85        # incubation coefficient (material specific)
delta   = 20e-9       # effective penetration depth, m (material specific)
D       = 4e-6        # thermal diffusivity, m^2/s

w0    = M2 * lam * f_len / (math.pi * w_in)   # focal waist, m
A_cm2 = math.pi * (w0 * 100) ** 2             # pi*w0^2 in cm^2

N     = 1.0 / (1.0 - overlap)                 # effective pulses per spot
v     = 2 * w0 * f_rep * (1.0 - overlap)      # scan speed, m/s
Fth_N = Fth1 * N ** (S - 1.0)                 # incubation-corrected threshold
F_opt = math.e ** 2 * Fth_N                   # energy-efficient fluence
Ep    = F_opt * A_cm2 / 2.0                   # pulse energy, J
P_avg = Ep * f_rep                            # average power, W
I_pk  = 0.94 * F_opt / tau                    # peak intensity, W/cm^2
t_d   = w0 ** 2 / (4 * D)                     # thermal diffusion time, s
V_p   = math.pi * w0 ** 2 * delta             # volume per pulse at F = e^2*Fth, m^3
mrr   = V_p * f_rep * 1e9 * 60                # mm^3/min

print(f"w0 = {w0*1e6:.2f} um")
print(f"pulses per spot N = {N:.0f}")
print(f"scan speed = {v:.2f} m/s")
print(f"F_th(N) = {Fth_N:.3f} J/cm^2")
print(f"F_opt = {F_opt:.3f} J/cm^2")
print(f"E_p,opt = {Ep*1e6:.2f} uJ  (P_avg = {P_avg:.2f} W)")
print(f"I_peak = {I_pk:.2e} W/cm^2")
print(f"t_d = {t_d*1e6:.2f} us; pulses within t_d = {t_d*f_rep:.1f}")
print(f"MRR = {mrr:.3f} mm^3/min  ({mrr/P_avg:.3f} mm^3/min/W)")
```

**Output**



```
w0 = 12.02 um
pulses per spot N = 10
scan speed = 2.40 m/s
F_th(N) = 0.212 J/cm^2
F_opt = 1.569 J/cm^2
E_p,opt = 3.56 uJ  (P_avg = 3.56 W)
I_peak = 4.92e+12 W/cm^2
t_d = 9.03 us; pulses within t_d = 9.0
MRR = 0.545 mm^3/min  (0.153 mm^3/min/W)
```

The result shows the typical constraint: the optimum pulse energy is only a few microjoules for this spot. A laser with, say, 40 W of average power cannot be used efficiently in a single beam at 1 MHz. Using it efficiently requires raising the repetition rate (with faster scanning to avoid accumulation), splitting the beam into several spots, or enlarging the spot. About nine pulses arrive within one thermal diffusion time, so heat accumulation is possible; check results experimentally. The removal rate is an estimate for the logarithmic regime and ignores plasma shielding and surface roughening. Behavior may vary with material and surface condition.

#### Example 2: Woodpile Toolpath for Two-Photon Polymerization

This script generates a vendor-neutral toolpath for a **woodpile photonic crystal**, a structure of stacked, orthogonally alternating rods. The layer spacing $c = a/\sqrt{2}$ gives a face-centered-cubic-like arrangement, where $a$ is the in-plane rod pitch. Layers 2 and 3 of each four-layer period are shifted by $a/2$. The output is a CSV of rod segments that must be converted to the instrument's native job format (system specific).

```python
import math, csv

a      = 1.5               # in-plane rod pitch, um
c      = a / math.sqrt(2)  # layer spacing, um
size   = 30.0              # footprint edge, um
layers = 12                # three 4-layer periods
v_scan = 10.0              # mm/s (system specific)

rods = []   # (x0, y0, x1, y1, z)
for k in range(layers):
    z      = k * c
    phase  = k % 4
    offset = a / 2 if phase in (2, 3) else 0.0
    along_y = phase in (0, 2)                  # layers 0,2: rods along y; 1,3: along x
    n = int((size - offset) / a) + 1           # rods in this layer
    for i in range(n):
        p = offset + i * a
        if along_y:
            rods.append((p, 0.0, p, size, z))
        else:
            rods.append((0.0, p, size, p, z))

with open("woodpile_toolpath.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["x0_um", "y0_um", "x1_um", "y1_um", "z_um"])
    w.writerows(rods)

length_um = sum(math.hypot(r[2] - r[0], r[3] - r[1]) for r in rods)
print(f"rods = {len(rods)}")
print(f"total path length = {length_um:.0f} um")
print(f"pure write time at {v_scan:.0f} mm/s = {length_um/1000/v_scan:.3f} s")
print(f"layer-center height = {(layers-1)*c:.2f} um")
```

**Output**



```
rods = 246
total path length = 7380 um
pure write time at 10 mm/s = 0.738 s
layer-center height = 11.67 um
```

The write time excludes stage repositioning, interface finding, and shutter delays, so it is a lower bound. For layers to fuse, the axial voxel length should exceed the layer spacing $c \approx 1.06$ µm, so check the voxel model (axial length $\ell_z = 2z_R\sqrt{\sqrt q - 1}$) at the chosen power. Rods that are too thin or too widely spaced can collapse or shrink during development and drying, and shrinkage should be measured and compensated in the CAD geometry.

#### Example 3: Ultrafast Texturing of an As-Built Lattice Surface

**Procedure**

1. Characterize the as-built roughness with profilometry or confocal microscopy. If roughness peaks exceed the intended texture depth, first apply a low-fluence ablative pass or an appropriate finishing step.
2. Determine $F_{th}$ and $S$ on a flat witness coupon of the same alloy and build orientation (Liu method).
3. Select a starting window: pulse duration 200 fs–10 ps, 1030 or 515 nm, linear polarization, fluence near to about 2 times the incubation-corrected threshold, and 80–95% overlap, with line pitch chosen against the target feature spacing.
4. Run a small design-of-experiments array of fluence, overlap, and number of passes on the coupon. Inspect each patch by SEM and measure the ripple period and orientation. Compare the LSFL period against $\Lambda_{LSFL}$ from the plasmon model.
5. Transfer the best recipe to the curved or lattice surface. Focus tracking is needed because fluence varies with incidence angle and defocus on struts. Use 3D scanning or reduced field size for curved areas.
6. Verify function (contact angle, friction, or cell response) and cleanliness (debris, oxide layer), since high-fluence texturing can leave redeposited nanoparticles.

Expect strong dependence on the oxide state and on polarization relative to the scan direction. Treat the starting window as illustrative.

### Materials Considerations

- **Photoresins for TPP:** acrylates, hybrid organic–inorganic materials (for example zirconium or silicon-based sol–gels), epoxies such as SU-8, and hydrogels. Initiator choice sets TPA efficiency and the threshold window. Shrinkage during polymerization and development can distort structures.
- **Glasses:** fused silica is the reference material for SLE and waveguides. Borosilicate and other glasses respond differently, and crack formation can limit writing.
- **Metals:** thresholds are lower than for dielectrics and vary with oxide layers, surface roughness, and incubation. Ultrafast ablation thresholds for common metals are typically of order $0.1$–$1\ \mathrm{J/cm^2}$ for single pulses (material and condition dependent).
- **Ceramics and printed green bodies:** brittleness and porosity affect drilling quality. Debris and microcracks must be inspected.
- **Polymers:** linear absorption at the harmonic wavelengths (343 or 515 nm) may allow cleaner ablation than the fundamental. Thermal accumulation can still melt or char thermoplastics.

### Defects, Limitations, and Troubleshooting

| Problem | Likely cause | Mitigation |
| --- | --- | --- |
| TPP structures collapse or detach | Weak adhesion, shrinkage, capillary forces during drying | Adhesion promoters, anchoring supports, critical-point drying, pre-compensated geometry |
| Bubbles or microexplosions in resin | Power too high or local heating | Lower power, reduce exposure time, increase scan speed |
| Stitching marks | Field boundary misalignment | Overlap fields, recalibrate stage and galvo, use continuous stage motion |
| Distorted or elongated focus at depth | Spherical aberration from refractive index mismatch, self-focusing | Index-matched immersion, aberration correction, lower pulse energy |
| Cracking in glass during writing | Stress from modification | Reduce pulse energy, adjust spacing, anneal if appropriate |
| Low SLE selectivity | Wrong polarization, insufficient exposure, etchant condition | Optimize polarization relative to writing direction and etch parameters |
| Recast and burrs in drilled holes | Heat accumulation, excess fluence, plasma shielding | Lower repetition rate, increase scan speed, use trepanning with lower fluence, burst mode tests |
| Hole taper | Beam convergence and wall absorption | Helical drilling with tilt compensation, defocus offset |
| Debris and redeposition | Ablation plume condensation | Assist gas, extraction, post-clean, lower fluence |
| LIPSS inconsistency | Roughness, oxide variations, polarization drift | Pre-smoothing, stabilized polarization, shorter scan areas |
| Weak welds in glass | Gap too large, insufficient accumulation | Improve contact pressure and surface flatness, adjust repetition rate and pulse energy |
| LIFT droplets misplaced | Gap variation, donor film defects | Control gap, use uniform donor films, optimize fluence near threshold |

#### Limitations

- **Throughput:** average power and write speed are low compared with industrial AM. [Inference: parallelization and higher-power systems will narrow but not close this gap for volume manufacturing.]
- **Volume:** high-resolution TPP volumes are small, and scaling relies on stitching, parallel foci, or hybrid processes.
- **Materials:** printable material sets for TPP and LIFT are narrower than for conventional AM, and functional metals and ceramics typically need conversion steps.
- **Cost and complexity:** ultrafast lasers need precise alignment and environmental control.
- **Modeling uncertainty:** two-temperature and rate-equation models depend on parameters that are hard to measure, so they predict trends better than absolute thresholds.

### Characterization and Validation

| Property | Method | Notes |
| --- | --- | --- |
| Feature size and shape | SEM, AFM, optical profilometry | Coating of polymers may be needed for SEM |
| Internal geometry | Micro-CT, X-ray nano-CT, confocal microscopy | Check hidden channels and cavities |
| Ablation threshold | Liu method with crater imaging | Report number of pulses and incubation fit |
| Refractive index change | Quantitative phase imaging, near-field profiling | For waveguides and gratings |
| Optical performance | Spectrophotometry, mode profiling, loss measurement | For photonic and waveguide structures |
| Mechanical response of microstructures | Nanoindentation, in-situ micro-compression | Size effects and shrinkage influence results |
| Surface function | Goniometry, tribometer, cell assays | Report preparation and aging |
| Etch selectivity (SLE) | Etch-depth versus time on modified and unmodified regions | Compare multiple polarization orientations |
| Heat-affected zone | Cross-section microscopy, microhardness, EBSD | Check for recast, microcracks, and phase changes |

**Key Points**

- Report pulse duration, repetition rate, overlap, polarization, focusing optics, and environment, since all affect results.
- Include replicate counts and use witness coupons of the same material and orientation.

### Safety Considerations

- **Laser hazards:** these are typically Class 4 systems, with invisible infrared beams and strong specular and diffuse reflections. Follow the applicable standards (for example IEC 60825-1 and ANSI Z136.1), use interlocked enclosures and appropriate eyewear for the wavelength and pulse regime.
- **Ablation products:** ultrafast ablation generates nanoparticles. Use fume extraction with suitable filtration and handle metal dusts with their own hazards in mind.
- **Secondary X-rays:** X-ray emission has been reported at high intensities and repetition rates during ultrafast ablation of metals. [Inference: risk rises with intensity above roughly $10^{13}\ \mathrm{W/cm^2}$ and with high repetition rate.] Assess with a radiation measurement and add shielding as required by the local risk assessment.
- **Chemicals:** photoresins and photoinitiators can be skin sensitizers. Developers and solvents need ventilation. HF and concentrated KOH used for SLE require specific training, appropriate protective equipment, and emergency procedures.

### Frontier Directions

- **Higher-throughput TPP:** multi-focus, DMD-based, and temporal-focusing schemes, plus higher-power fibre sources.
- **Sub-diffraction writing:** STED-inspired and photoinhibition schemes for features below 100 nm.
- **Hybrid additive–ultrafast subtractive machines:** combining PBF or deposition with in-process ultrafast machining to finish features.
- **Burst-mode processing:** optimization of burst structure for removal efficiency and surface quality.
- **Functional materials:** TPP of ceramics via pre-ceramic polymers, of metals via photoreduction or nanoparticle inks, and of stimuli-responsive polymers.
- **Machine-learning process control:** closed-loop control from in-situ sensing and data-driven parameter selection.

**Conclusion**

Ultrafast lasers contribute to additive manufacturing at three levels: they directly build micro- and nanoscale structures through nonlinear absorption (TPP, photoreduction), they enable transfer, writing, and joining in volumes and thin films (LIFT, direct writing, SLE, welding), and they refine printed parts through low-heat drilling, cutting, and texturing. Effective use requires matching fluence to the ablation or modification threshold (including incubation), managing heat accumulation through scan speed, repetition rate, and bursts, and accounting for dispersion, focusing, and nonlinear propagation. The dominant limitations are throughput, build volume, and material availability, which parallel writing, higher-power sources, and hybrid process chains are working to relieve.

**Related Topics**

- Two-photon polymerization and nanoscale 3D printing
- Selective laser-induced etching and 3D glass micromachining
- Laser-induced forward transfer and printed electronics
- Laser powder bed fusion process physics and melt-pool dynamics
- Laser–material interaction: absorption, reflectivity, and plasma effects
- Laser-induced periodic surface structures and functional surfaces
- Micro-drilling and cutting of additively manufactured components
- Beam shaping, spatial light modulators, and multi-focus parallelization
- Photoinitiator chemistry and photoresins for multiphoton lithography
- Surface finishing and post-processing of metal AM parts
- Laser safety classification and facility design
- In-situ monitoring and closed-loop control for laser processes