## Nanoparticle Jetting and Metal Drop Jetting


### Overview

**Material jetting** is a family of additive processes in which a printhead ejects small droplets of liquid feedstock onto a build surface, and each layer is solidified before the next is deposited. Photopolymer jetting solidifies droplets with UV light. Two related approaches extend jetting to metals and ceramics:

1. **Nanoparticle jetting (NPJ)** prints a liquid *suspension* (colloidal ink) of metal or ceramic nanoparticles through inkjet-style printheads. The liquid carrier evaporates on a heated build tray, which leaves a solid but porous "green" part. A furnace cycle then removes residual organics and *sinters* the particles (fuses them by atomic diffusion below the melting point) into a dense part. A second jetted ink forms support structures.
2. **Metal drop jetting (MDJ)**, also called liquid metal jetting, melts bulk metal in a heated crucible and ejects individual *molten* droplets through a nozzle using a pneumatic, piezoelectric, or magnetohydrodynamic (MHD, Lorentz-force) pulse. Each droplet freezes on impact and fuses to its neighbors, so no binder, debinding, or sintering is needed.

Both differ from **binder jetting** (a liquid binder glues a powder bed, then the part is sintered), which is a separate process family.

**Key Points**

- NPJ is a colloid-processing problem: ink stability, viscosity, particle size, nozzle clogging, and sintering shrinkage dominate the engineering.
- MDJ is a liquid-metal fluid-dynamics and heat-transfer problem: oxide control, droplet ejection stability, impact and solidification, and interlayer fusion dominate.
- Molten metals have low viscosity and high surface tension, so their dimensionless printability number sits far above the window used for polymer inks. NPJ inks are formulated to sit inside that window.
- NPJ parts shrink substantially during sintering (typically tens of percent by volume), so geometry must be compensated. MDJ parts shrink only through solidification and cooling.
- Resolution is finer in NPJ (picoliter drops). Material choice is broader in MDJ for low-melting alloys such as aluminum and solders.
- Commercial availability, supported materials, and quoted specifications change over time. Values here are representative and should be verified against vendor documentation and datasheets. [Unverified: current commercial catalogs]

(svg_diagram) of the two process chains:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 390" width="800" height="390" role="img" aria-labelledby="njTitle">
<title id="njTitle">Nanoparticle Jetting vs Metal Drop Jetting Process Chains (svg_diagram)</title>
<rect x="0" y="0" width="800" height="390" fill="#f8f9fa" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">NPJ vs MDJ Process Chains (svg_diagram)</text>
<text x="16" y="60" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1e40af">Nanoparticle jetting (NPJ): liquid suspension, then sinter</text>
<rect x="16" y="70" width="118" height="80" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="75" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Nanoparticle ink</text>
<text x="75" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">and support ink</text>
<text x="75" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">in cartridges</text>
<rect x="146" y="70" width="118" height="80" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="205" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Heated piezo</text>
<text x="205" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">printhead jets</text>
<text x="205" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">picoliter drops</text>
<rect x="276" y="70" width="118" height="80" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="335" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Heated tray</text>
<text x="335" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">evaporates the</text>
<text x="335" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">liquid carrier</text>
<rect x="406" y="70" width="118" height="80" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="465" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Green part</text>
<text x="465" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">inside support</text>
<text x="465" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">(solid, porous)</text>
<rect x="536" y="70" width="118" height="80" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="595" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Furnace: debind</text>
<text x="595" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">and sinter</text>
<text x="595" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">(large shrinkage)</text>
<rect x="666" y="70" width="118" height="80" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="725" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Dense part,</text>
<text x="725" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">support removed,</text>
<text x="725" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">finish if needed</text>
<line x1="134" y1="110" x2="146" y2="110" stroke="#444444" stroke-width="2" marker-end="url(#arrJ)" />
<line x1="264" y1="110" x2="276" y2="110" stroke="#444444" stroke-width="2" marker-end="url(#arrJ)" />
<line x1="394" y1="110" x2="406" y2="110" stroke="#444444" stroke-width="2" marker-end="url(#arrJ)" />
<line x1="524" y1="110" x2="536" y2="110" stroke="#444444" stroke-width="2" marker-end="url(#arrJ)" />
<line x1="654" y1="110" x2="666" y2="110" stroke="#444444" stroke-width="2" marker-end="url(#arrJ)" />
<text x="16" y="200" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#166534">Metal drop jetting (MDJ): molten drops freeze on impact</text>
<rect x="16" y="210" width="118" height="80" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="75" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Metal feedstock</text>
<text x="75" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">(wire or ingot)</text>
<text x="75" y="271" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">fed to crucible</text>
<rect x="146" y="210" width="118" height="80" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="205" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Melt in sealed</text>
<text x="205" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">inert-gas</text>
<text x="205" y="271" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">chamber</text>
<rect x="276" y="210" width="118" height="80" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="335" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Pulse ejects</text>
<text x="335" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">one molten drop</text>
<text x="335" y="271" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">(MHD/pneumatic)</text>
<rect x="406" y="210" width="118" height="80" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="465" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Drop lands,</text>
<text x="465" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">spreads, and</text>
<text x="465" y="271" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">solidifies</text>
<rect x="536" y="210" width="118" height="80" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="595" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Drops fuse into</text>
<text x="595" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">lines, then</text>
<text x="595" y="271" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">layers</text>
<rect x="666" y="210" width="118" height="80" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="725" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">As-built metal</text>
<text x="725" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">part; optional</text>
<text x="725" y="271" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">heat treat, machine</text>
<line x1="134" y1="250" x2="146" y2="250" stroke="#444444" stroke-width="2" marker-end="url(#arrJ)" />
<line x1="264" y1="250" x2="276" y2="250" stroke="#444444" stroke-width="2" marker-end="url(#arrJ)" />
<line x1="394" y1="250" x2="406" y2="250" stroke="#444444" stroke-width="2" marker-end="url(#arrJ)" />
<line x1="524" y1="250" x2="536" y2="250" stroke="#444444" stroke-width="2" marker-end="url(#arrJ)" />
<line x1="654" y1="250" x2="666" y2="250" stroke="#444444" stroke-width="2" marker-end="url(#arrJ)" />
<rect x="16" y="318" width="768" height="56" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="400" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Key contrast</text>
<text x="400" y="361" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">NPJ solidifies by evaporation then sintering (shrinks); MDJ solidifies by freezing (no sintering step)</text>
</svg>

### Process Families Compared

| Attribute | Nanoparticle jetting (NPJ) | Metal drop jetting (MDJ) |
| --- | --- | --- |
| Feedstock | Suspension of metal or ceramic nanoparticles in a liquid carrier, plus a support ink | Bulk metal (wire, ingot, shot) melted in a crucible |
| State at the nozzle | Two-phase colloid (solid particles in liquid) | Single-phase molten metal |
| Drop generation | Piezoelectric drop-on-demand in heated multi-nozzle printheads | Pneumatic, piezoelectric, or MHD pulse (drop-on-demand), or continuous Rayleigh breakup |
| Typical drop scale | Picoliter (nozzle tens of micrometers) | Nanoliter range (nozzle roughly 50 to 500 µm) [Inference: varies by system] |
| How the drop solidifies | Carrier evaporates; particles then sinter in a furnace | Freezes on impact by heat loss to substrate and gas |
| Dimensional change after printing | Large sintering shrinkage that must be compensated | Small solidification and thermal contraction |
| Typical materials | Stainless steel (316L) and oxide ceramics (alumina, zirconia) reported by vendors [Unverified: current catalog] | Aluminum alloys, solders, tin, zinc, other low-melting alloys |
| Feature scale | Fine features and thin walls | Coarser; features follow splat size |
| Main defect sources | Nozzle clogging, particle settling, sintering distortion, support interaction | Oxide films, satellite drops, lack of fusion, entrapped gas |
| Main hazards | Nanoparticle exposure, flammable solvents, furnace atmospheres | Molten metal, high temperature, inert-gas asphyxiation |

### Nanoparticle Jetting

#### Process chain

1. **Cartridges** hold one ink for the part material and one for the support material. Inks are kept stable by agitation or recirculation.
2. **Printheads** with thousands of piezoelectric nozzles eject picoliter droplets of both inks. The printheads are heated so the carrier has a printable viscosity.
3. **Heated build tray**: the carrier evaporates from each layer, leaving packed nanoparticles plus residual dispersant and binder. Evaporation at an elevated build temperature (a few hundred degrees Celsius for high-boiling carriers) is how the vendor-described NPJ process dries each layer [Inference: exact temperatures and carrier chemistry are proprietary and vary].
4. **Green part**: a solid, porous body of particles embedded in support. Its relative density (solid fraction) is a key variable for later shrinkage.
5. **Debinding and sintering** in a furnace removes organics and densifies the particles into a coherent solid. Support material is removed before or after sintering, depending on its design.
6. **Finishing**: surface finishing, heat treatment, or machining as needed.

#### Ink formulation

A jettable nanoparticle ink is a balance among printhead requirements, colloidal stability, and sintering behavior.

| Component | Role | Notes |
| --- | --- | --- |
| Nanoparticles (metal or ceramic) | Build material | Diameter must be far smaller than the nozzle to avoid clogging. A common rule of thumb is particle size below about 1/50 of the nozzle diameter. |
| Liquid carrier (organic solvent blend) | Dispersion medium | Boiling point sets evaporation rate and heated-head behavior. |
| Dispersant (steric or electrosteric) | Prevents agglomeration | Organic shell on each particle that must later burn out cleanly. |
| Surfactant / wetting agent | Controls surface tension and wetting | Affects drop shape and spreading on the previous layer. |
| Binder or rheology modifier | Green strength, viscosity control | Increases residual organics to be removed during debinding. |

Typical drop-on-demand printhead requirements are representative orders of magnitude only. Real limits are printhead specific.

| Property | Representative window |
| --- | --- |
| Viscosity at jetting temperature | about 2 to 30 mPa·s |
| Surface tension | about 25 to 40 mN/m |
| Particle size | tens to low hundreds of nanometers, always far below nozzle diameter |
| Solids loading | tens of volume percent, limited by viscosity |
| Printability number $Z$ | about 1 to 10 (see below) |

#### Printability number

Three dimensionless numbers describe droplet formation. For a fluid of density $\rho$, surface tension $\gamma$, dynamic viscosity $\eta$, ejected at speed $v$ through an orifice of diameter $d$:

$$Re = \frac{\rho v d}{\eta}, \qquad We = \frac{\rho v^{2} d}{\gamma}, \qquad Oh = \frac{\eta}{\sqrt{\gamma \rho d}}, \qquad Z = \frac{1}{Oh} = \frac{Re}{\sqrt{We}}$$

$Re$ compares inertia to viscous forces, $We$ compares inertia to surface tension, and $Oh$ (the Ohnesorge number) compares viscous forces to the combination of inertia and surface tension. A commonly cited drop-on-demand printable window is about $1 < Z < 10$ (published bounds differ somewhat between studies). Below the window, viscous dissipation prevents ejection. Above it, long ligaments and satellite droplets form.

#### Colloidal stability

Two particles in a liquid interact through attractive van der Waals forces and repulsive forces from surface charge (electrostatic) or adsorbed polymer layers (steric). The classical DLVO model sums these. For two equal spheres of radius $R$ separated by a small gap $h$, the van der Waals attraction is approximately:

$$V_A \approx -\frac{A_H R}{12 h}$$

where $A_H$ is the Hamaker constant. Metals have large Hamaker constants, so metal nanoparticle inks need strong steric stabilization. In polar media, a zeta potential with magnitude above roughly 30 mV is a common rule-of-thumb indicator of electrostatic stability. In nonpolar organic carriers, steric dispersants do most of the work.

Even a stable colloid sediments slowly. For a dilute suspension, the Stokes settling velocity of a sphere of radius $r$ is:

$$v_s = \frac{2(\rho_p - \rho_f) g r^{2}}{9 \eta}$$

where $\rho_p$ and $\rho_f$ are particle and fluid densities and $g$ is gravitational acceleration. Because $v_s \propto r^{2}$, larger particles settle much faster, and dense metal particles in a light carrier can settle noticeably over a day. This is why cartridges are agitated or recirculated. Hindered settling at high solids loading slows the real rate, so the dilute Stokes value is an upper-bound estimate.

#### Viscosity versus solids loading

Viscosity rises steeply with particle volume fraction $\phi$. The Krieger-Dougherty relation gives the relative viscosity:

$$\eta_r = \frac{\eta}{\eta_c} = \left(1 - \frac{\phi}{\phi_m}\right)^{-[\eta]\phi_m}$$

where $\eta_c$ is the carrier viscosity, $\phi_m$ is the maximum packing fraction (about 0.64 for random close packing of monodisperse spheres), and $[\eta]$ is the intrinsic viscosity (2.5 for hard spheres). Because $\eta_r$ diverges as $\phi \to \phi_m$, the printable solids loading is capped far below the maximum packing. This sets a ceiling on green density.

#### Jetting and droplet landing

- **Waveform**: the piezo drive pulse (rise time, dwell, amplitude) sets drop speed and volume. Typical drop speeds are several meters per second. [Inference: head dependent]
- **Heated heads** lower viscosity but accelerate evaporation at the nozzle, which can form dried plugs. Idle nozzles need purging or recirculation.
- **Evaporation and the coffee-ring effect**: as a sessile drop dries, outward capillary flow carries particles to the contact line and builds up edges. Mixed solvents with different boiling points, Marangoni flows, and substrate temperature control are used to suppress it.
- **Layer buildup**: each drop dries to a small deposit of packed particles. Layer height is set by solids loading and the volume jetted per area, and is typically a few to a few tens of micrometers. [Inference: vendor dependent]

#### Support material

A second jetted ink fills overhangs and cavities. It must survive the drying and sintering cycle well enough to hold the part, must not fuse to it, and must be removable afterward, for example by breaking away or dissolving. The exact support chemistry and removal method are vendor specific. [Inference]

#### Debinding and sintering

**Debinding** removes dispersants, binders, and residual carrier by controlled heating, often in a protective or reducing atmosphere for metals. Heating too fast generates gas faster than it can escape, which causes blisters or cracks.

**Sintering** is diffusion-driven densification. The driving force is the reduction of total surface and interface energy. Nanoparticles sinter at lower temperatures than coarse powders because of their very high surface-to-volume ratio and size-dependent melting point depression. The early stage of neck growth between two spheres of radius $a$ follows the Kuczynski form:

$$\left(\frac{x}{a}\right)^{n} = \frac{F(T)}{a^{m}}\, t$$

where $x$ is the neck radius, $t$ is time, and $F(T)$ is a temperature-dependent term that follows an Arrhenius law through the diffusion coefficient $D = D_0 \exp\left(-Q/RT\right)$ ($Q$ is the activation energy, $R$ the gas constant, $T$ the absolute temperature). The exponents depend on the dominant mass-transport mechanism:

| Mechanism | $n$ | $m$ | Densifies? |
| --- | --- | --- | --- |
| Surface diffusion | 7 | 4 | No (coarsening only) |
| Lattice (volume) diffusion from surface | 5 | 3 | No |
| Grain-boundary diffusion | 6 | 4 | Yes |
| Lattice diffusion from grain boundary | 4 | 3 | Yes |
| Viscous or plastic flow | 2 | 1 | Yes |

Because only some mechanisms densify, the heating schedule must favor densification over coarsening. Grain growth that is too rapid traps pores and limits final density. Typical sintering ranges are representative: austenitic stainless steels in the low-to-mid 1300 °C range in vacuum or reducing atmosphere, and zirconia and alumina ceramics around 1400 to 1600 °C in air. [Inference: nanoparticle inks and vendor cycles may sinter at lower temperatures]

**Shrinkage and compensation.** Mass is conserved during sintering and the part shrinks isotropically in the ideal case, so with green relative density $\rho_g$ and final relative density $\rho_f$:

$$\text{linear shrinkage } s = 1 - \left(\frac{\rho_g}{\rho_f}\right)^{1/3}, \qquad \text{pre-scale factor } k = \frac{1}{1-s} = \left(\frac{\rho_f}{\rho_g}\right)^{1/3}$$

**Example**

A green part at 55 percent relative density sintered to 98 percent shrinks linearly by $s = 1 - (0.55/0.98)^{1/3} \approx 17.5\%$, and volumetrically by about 44 percent. A 20.00 mm final dimension must be printed at about $20 \times 1.212 = 24.2$ mm. Real parts deviate from the ideal because shrinkage is anisotropic (layer orientation, support, gravity sag, friction with the setter surface), so compensation factors are calibrated per axis from test prints.

### Metal Drop Jetting

#### Droplet generation methods

| Method | Principle | Characteristics |
| --- | --- | --- |
| Continuous jet with Rayleigh breakup (uniform droplet spraying) | A steady liquid jet breaks into uniform drops under a modulated disturbance | High drop rate; drops generated continuously, so deflection or interruption is needed for patterning |
| Pneumatic drop-on-demand | A gas pressure pulse pushes liquid through the nozzle | Simple; moderate frequency |
| Piezoelectric drop-on-demand | A piezo actuator compresses the melt chamber | Good control; temperature limits of the actuator restrict it mainly to lower-melting alloys |
| Magnetohydrodynamic (MHD) drop-on-demand | A pulsed electromagnetic field creates a Lorentz force in the conductive melt | Contact-free actuation inside the hot zone; suitable for conductive metals including aluminum |

In MHD jetting, the force per unit volume on the conducting melt is $\mathbf{f} = \mathbf{J} \times \mathbf{B}$, with current density $\mathbf{J}$ and magnetic flux density $\mathbf{B}$. The pressure pulse across a force region of length $L$ is roughly $p \approx J B L$.

**Example**

Ejecting a molten-aluminum drop through a 100 µm nozzle at 4 m/s requires overcoming capillary pressure and supplying kinetic energy: $p \approx 4\gamma/d + \tfrac{1}{2}\rho v^{2}$. With $\gamma = 0.86$ N/m and $\rho = 2375$ kg/m³, this is about $34\ \text{kPa} + 19\ \text{kPa} \approx 53\ \text{kPa}$. A field of 0.5 T, a current density of $2\times10^{7}$ A/m², and a 5 mm force region give $p \approx 50\ \text{kPa}$, the same order of magnitude. This is a first-order estimate that ignores viscous losses, nozzle geometry, and how the current is actually induced.

#### Wire-fed aluminum systems

A representative architecture feeds metal wire into a heated crucible. A ceramic nozzle at the bottom is surrounded by the actuator. The whole head operates in an inert-gas environment (typically argon) to limit oxidation. A heated build platform and motion system position the substrate beneath the stationary head. A commercial implementation of this type is the Xerox ElemX, whose jetting technology originated with Vader Systems' MagnetoJet. [Unverified: current availability and specifications; verify with the vendor]

#### Fluid dynamics of molten metals

Liquid metals have very low viscosity (around 1 mPa·s for molten aluminum) and high surface tension (several tenths of N/m), so their printability number is far larger than for polymer inks:

- A 100 µm nozzle with molten aluminum gives $Z$ in the hundreds, compared with about 4 for a typical nanoparticle ink. The 1 to 10 window therefore does not apply directly to molten metals. [Inference: stable metal jetting is achieved through nozzle design, pulse shaping, and ejection velocity control instead of viscous damping.]
- The ejection Weber number must exceed a threshold (on the order of a few) for the fluid to leave the nozzle against surface tension, but not be so large that the drop splashes or breaks into satellites.
- **Oxide films**: aluminum forms an oxide skin on contact with trace oxygen. The skin alters the effective surface tension, can clog the nozzle, and becomes entrained between deposited drops as a bond-weakening defect. Inert atmospheres, oxygen monitoring, and nozzle cleaning cycles are therefore central to process control.
- **Wetting**: contact angle between melt and nozzle material determines whether liquid pins at the orifice edge. Poor nozzle wetting control causes drop misdirection.

**Rayleigh breakup of a continuous jet.** A cylindrical liquid jet of diameter $d$ is unstable to disturbances with wavelength $\lambda > \pi d$, and the fastest-growing wavelength for an inviscid jet is about $\lambda \approx 4.51\,d$. Conserving volume, each wavelength forms one drop:

$$\frac{\pi}{6}d_{drop}^{3} = \frac{\pi}{4}d^{2}\lambda \;\;\Rightarrow\;\; d_{drop} \approx 1.89\,d, \qquad f = \frac{v}{\lambda}$$

So a continuous jet of molten metal produces drops about 1.9 times the jet diameter, at a frequency set by the jet speed and the modulation wavelength.

#### Impact, spreading, and solidification

When a drop of diameter $d_0$ hits a substrate, it flattens into a splat of diameter $D$. An energy-balance estimate of the maximum spreading factor $\beta = D/d_0$ (Pasandideh-Fard type) is:

$$\beta = \sqrt{\frac{We + 12}{3(1-\cos\theta) + 4\,We/\sqrt{Re}}}$$

where $\theta$ is the contact angle. This neglects solidification during spreading, so it gives an upper bound on splat size for metals. A pancake-shaped splat of diameter $D$ and volume equal to the original sphere has thickness $h = \tfrac{2}{3}d_0^{3}/D^{2}$.

Whether the next layer fuses depends on the thermal state of the surface:

- **Substrate too cold**: the drop freezes before it wets, producing weak interfaces, voids, and lack of fusion.
- **Substrate or part too hot**: the deposit stays molten or soft too long, so features sag and surface quality degrades.
- **Remelting**: for good metallurgical bonding, a newly arrived drop should locally remelt a thin skin of the underlying material. The superheat of the drop, the platform temperature, and the drop rate control this.
- **Cooling rates** in drop-based deposition are high, which tends to give fine microstructures, but also residual stress. [Inference: magnitudes depend on alloy, drop size, and platform temperature.]

The Stefan number $Ste = c_p \Delta T / L_f$ (specific heat times temperature difference over latent heat of fusion) compares sensible and latent heat and helps estimate how much of the drop's heat must be extracted before it freezes.

#### Toolpath and layer-height planning

For drops of volume $V_d$ placed on a grid with spacing $p_x$ along the line and $p_y$ between lines, volume conservation (ignoring porosity) gives the layer height:

$$h_{layer} = \frac{V_d}{p_x\,p_y}$$

**Example**

A 200 µm drop has $V_d = \tfrac{\pi}{6}(200\ \mu\text{m})^{3} \approx 4.19\times10^{6}\ \mu\text{m}^3$ (about 4.2 nL). Placed at 250 µm spacing in both directions, the layer height is $4.19\times10^{6}/62{,}500 \approx 67\ \mu\text{m}$. Drop spacing must be small enough relative to the splat diameter that neighboring splats overlap, otherwise gaps remain. A spacing of roughly half the splat diameter or less is a typical starting point. [Inference: tune by test prints]

#### Support and geometry

MDJ builds are dominated by how fast and where drops freeze. Overhangs are limited by the angle at which a drop can be held by a solidified base. Steep overhangs or bridges generally require support, either a separate removable material or sacrificial geometry that is machined off. [Inference: practical limits depend on the alloy, drop temperature, and platform temperature]

#### Post-processing

- **Heat treatment** (for example precipitation hardening of heat-treatable aluminum alloys) to reach target strength.
- **Hot isostatic pressing (HIP)** to close internal pores in critical parts.
- **Machining** of mating surfaces, since as-built surfaces show droplet texture and stair-stepping.
- **Support or sacrificial-material removal** if separate support was used.

### Worked Example: Printability, Settling, Viscosity, Impact, and Shrinkage

**Example**

The script below calculates the quantities used to screen both processes. Property values are representative round numbers and must be replaced with measured data for a real material.

```python
import math

def dimensionless(rho, gamma, eta, d, v):
    re = rho * v * d / eta
    we = rho * v**2 * d / gamma
    z = re / math.sqrt(we)          # Z = 1/Oh = sqrt(gamma*rho*d)/eta
    return re, we, z

# 1. Printability numbers
cases = {
    "Molten Al, 100 um nozzle": dict(rho=2375, gamma=0.86, eta=1.3e-3, d=100e-6, v=4.0),
    "316L nano-ink, 30 um nozzle": dict(rho=1800, gamma=0.032, eta=10e-3, d=30e-6, v=7.0),
}
for name, p in cases.items():
    re, we, z = dimensionless(**p)
    print(f"{name}: Re = {re:.1f}, We = {we:.2f}, Z = {z:.1f}")

# 2. Rayleigh breakup of a continuous molten-Al jet
d_jet, v_jet = 100e-6, 4.0
d_drop = 1.89 * d_jet
lam = 4.51 * d_jet
f = v_jet / lam
mass = 2375 * math.pi / 6 * d_drop**3
print(f"Rayleigh breakup: drop diameter = {d_drop*1e6:.0f} um, "
      f"frequency = {f/1e3:.1f} kHz, drop mass = {mass*1e9:.1f} ug")

# 3. Splat spreading of a 200 um molten-Al drop (no solidification)
re, we, _ = dimensionless(2375, 0.86, 1.3e-3, 200e-6, 3.0)
theta = math.radians(90)
beta = math.sqrt((we + 12) / (3 * (1 - math.cos(theta)) + 4 * we / math.sqrt(re)))
d0 = 200.0
D = beta * d0
h = (2 / 3) * d0**3 / D**2
print(f"Splat (no solidification): beta = {beta:.2f}, D = {D:.0f} um, h = {h:.1f} um")

# 4. Stokes settling of 316L particles in a light carrier (dilute limit)
g = 9.81
for dia_nm in (30, 100, 300):
    r = dia_nm * 1e-9 / 2
    v = 2 * (8000 - 800) * g * r**2 / (9 * 3e-3)
    print(f"{dia_nm:>3} nm particle: settling {v*86400*1e3:.3f} mm/day")

# 5. Krieger-Dougherty viscosity versus solids loading (carrier 3 mPa s)
eta_c = 3.0
for phi in (0.20, 0.30, 0.40, 0.50):
    eta_r = (1 - phi / 0.64) ** (-2.5 * 0.64)
    print(f"phi = {phi:.2f}: eta_r = {eta_r:.2f}, eta = {eta_c * eta_r:.1f} mPa s")

# 6. Sintering shrinkage to 98 % relative density
rho_f = 0.98
for rho_g in (0.45, 0.50, 0.55, 0.60):
    s = 1 - (rho_g / rho_f) ** (1 / 3)
    print(f"green {rho_g*100:.0f}%: linear shrinkage {s*100:.1f} %, "
          f"volumetric {(1 - rho_g/rho_f)*100:.1f} %, scale factor {1/(1-s):.3f}")
```

**Output**

```text
Molten Al, 100 um nozzle: Re = 730.8, We = 4.42, Z = 347.6
316L nano-ink, 30 um nozzle: Re = 37.8, We = 82.69, Z = 4.2
Rayleigh breakup: drop diameter = 189 um, frequency = 8.9 kHz, drop mass = 8.4 ug
Splat (no solidification): beta = 2.17, D = 434 um, h = 28.3 um
 30 nm particle: settling 0.102 mm/day
100 nm particle: settling 1.130 mm/day
300 nm particle: settling 10.171 mm/day
phi = 0.20: eta_r = 1.82, eta = 5.5 mPa s
phi = 0.30: eta_r = 2.75, eta = 8.3 mPa s
phi = 0.40: eta_r = 4.80, eta = 14.4 mPa s
phi = 0.50: eta_r = 11.38, eta = 34.1 mPa s
green 45%: linear shrinkage 22.9 %, volumetric 54.1 %, scale factor 1.296
green 50%: linear shrinkage 20.1 %, volumetric 49.0 %, scale factor 1.251
green 55%: linear shrinkage 17.5 %, volumetric 43.9 %, scale factor 1.212
green 60%: linear shrinkage 15.1 %, volumetric 38.8 %, scale factor 1.178
```

**Interpretation**

- The nano-ink sits inside the 1 to 10 printability window ($Z \approx 4$), whereas molten aluminum sits two orders of magnitude above it ($Z \approx 350$). Metal jetting therefore relies on a controlled pressure pulse and an ejection Weber number just above the capillary threshold (about 4.4 here) instead of viscous damping.
- The Rayleigh result (189 µm drops at roughly 9 kHz from a 100 µm jet) matches the volume balance for a continuous jet. Drop-on-demand systems typically produce drops closer to the nozzle diameter instead.
- The splat estimate (about 2.2 times the drop diameter) is an upper bound because it neglects freezing during spreading. Real metal splats are usually smaller and thicker.
- Even 100 nm metal particles settle on the order of a millimeter per day in a dilute light carrier, which is why cartridge agitation or recirculation is needed. Hindered settling at high loading slows this somewhat.
- In this example, loadings up to about 40 vol% stay below roughly 15 mPa·s, whereas 50 vol% reaches about 34 mPa·s and would exceed the viscosity window of many printheads. The achievable green density is therefore capped by the viscosity limit.
- Lower green density directly increases sintering shrinkage, from about 15 percent linear at 60 percent green density to about 23 percent at 45 percent. Because the pre-scale factor spans 1.18 to 1.30, small changes in green density shift final dimensions significantly, so process stability in ink loading and printing matters as much as the compensation factor itself.

### Development and Qualification Workflow

```mermaid
flowchart TD
    A["Define part requirements:<br/>material, tolerance, size"] --> B{"Which route fits?"}
    B -- "Fine features, ceramics or steel" --> C["Nanoparticle jetting path"]
    B -- "Larger parts, aluminum or low-melt alloys" --> D["Metal drop jetting path"]
    C --> C1["Ink qualification:<br/>viscosity, stability, particle size"]
    C1 --> C2["Tune jetting window<br/>and drive waveform"]
    C2 --> C3["Print green part<br/>with support ink"]
    C3 --> C4["Debind and sinter<br/>with shrinkage compensation"]
    C4 --> E
    D --> D1["Set up melt and atmosphere:<br/>oxide control, nozzle selection"]
    D1 --> D2["Tune drop pulse:<br/>velocity, satellites, placement"]
    D2 --> D3["Set drop pitch, layer height,<br/>platform temperature"]
    D3 --> D4["Print and monitor<br/>thermal state"]
    D4 --> E["Post-process:<br/>support removal, heat treat, machining"]
    E --> F["Characterize: density, microstructure,<br/>mechanical and dimensional data"]
    F --> G{"Meets specification?"}
    G -- "No" --> H["Adjust ink or melt, jetting,<br/>thermal and sintering parameters"]
    H --> B
    G -- "Yes" --> I["Release process with<br/>documented parameters"]
```

### Design Guidelines

| Process | Guideline | Rationale |
| --- | --- | --- |
| NPJ | Apply per-axis shrinkage compensation derived from calibration prints | Sintering shrinkage is large and not perfectly isotropic |
| NPJ | Keep wall thicknesses and masses reasonably uniform | Uneven sections debind and densify at different rates, causing distortion |
| NPJ | Avoid long unsupported spans and heavy overhangs unless support geometry is validated | Parts soften at sintering temperature and sag under gravity |
| NPJ | Provide access paths for support removal in cavities | Enclosed support cannot be removed |
| NPJ | Design features above the vendor's stated minimum wall and gap sizes | Fine gaps can close through support or particle fusion [Inference] |
| MDJ | Choose drop pitch and layer height from drop volume and splat size | Controls overlap, porosity, and surface texture |
| MDJ | Keep overhang angles within validated limits or add sacrificial support | Drops must freeze before they sag or flow |
| MDJ | Leave machining stock on critical surfaces | As-built surfaces show droplet texture and stair-stepping |
| MDJ | Avoid isolated thin features that heat up rapidly and lose shape | Local heat accumulation delays freezing |
| MDJ | Orient critical load directions with respect to layer interfaces, then validate | Interlayer bonding differs from in-layer bonding |

Design limits depend on the machine, material, and process settings and should be validated with test geometries.

### Characterization and Validation

| Property | Method |
| --- | --- |
| Ink viscosity and surface tension | Rheometer and tensiometer at jetting temperature |
| Particle size and stability | Dynamic light scattering, zeta potential, sedimentation tests |
| Drop speed, volume, and satellite formation | Stroboscopic or high-speed imaging of drops in flight |
| Green density | Geometric or Archimedes measurement before sintering |
| Sintering behavior | Dilatometry and thermogravimetric analysis (TGA) of debinding |
| Final density and porosity | Archimedes method, metallography, micro-CT |
| Microstructure | Optical or electron microscopy, EBSD for grain structure |
| Oxide content and interface quality (MDJ) | Cross-section microscopy, fractography |
| Mechanical properties | Tensile and hardness tests in several build orientations |
| Dimensional accuracy | CMM or optical scanning, compared with compensated CAD |
| Surface roughness | Contact profilometry or optical profilometry |

### Troubleshooting

| Process | Symptom | Likely cause | Possible adjustment |
| --- | --- | --- | --- |
| NPJ | Missing or misdirected drops | Partially clogged nozzle, particle agglomerates | Filter and recirculate ink, purge, review dispersant |
| NPJ | Edge buildup and uneven layers | Coffee-ring effect during drying | Adjust solvent blend and tray temperature |
| NPJ | Cracks or blisters after heating | Debinding too fast; trapped gas | Slow the heating profile through the organic burnout range |
| NPJ | Dimensional error or sag after sintering | Inaccurate shrinkage factor; gravity; friction with setter | Recalibrate per axis, add support geometry, use low-friction setters |
| NPJ | Low final density | Low green density or insufficient sintering | Raise loading within viscosity limit, adjust temperature and time |
| NPJ | Support fused to part | Support and part sintering behavior too similar | Revise support ink or cycle with vendor guidance |
| NPJ | Color or settling variation between cartridges | Sedimentation | Agitate or recirculate and keep shelf-life limits |
| MDJ | Satellite drops | Pulse too strong or too long; nozzle wetting | Shape the pulse waveform, reduce velocity, check nozzle |
| MDJ | No ejection or erratic drops | Oxide clog, low pulse energy, nozzle fouling | Check atmosphere oxygen level, clean or replace nozzle |
| MDJ | Porosity and lack of fusion | Platform too cold, drop pitch too large | Raise platform temperature, tighten drop pitch |
| MDJ | Sagging or slumped features | Part too hot; drop rate too high | Lower platform temperature, add dwell time or cooling |
| MDJ | Warping | Residual thermal stress | Adjust scan strategy and platform temperature, anneal |
| MDJ | Rough surface | Droplet texture; large layer height | Use smaller drops or pitch, machine the surface |

**Note:** corrective effectiveness varies with the machine, material, and process configuration, and behavior may vary between systems.

### Safety and Handling

- Metal nanoparticles can be inhaled and may be combustible or pyrophoric when dry. Handle inks and any dried deposits with the exposure controls, ventilation, and personal protective equipment required by the safety data sheet.
- Organic carriers are often flammable, so control ignition sources, store inks as specified, and ensure ventilation.
- Debinding and sintering furnaces use reducing, inert, or vacuum atmospheres. Hydrogen-containing atmospheres require appropriate gas-safety systems. Follow furnace manufacturer procedures.
- Molten metal presents burn and splash hazards. Use proper shielding, personal protective equipment, and lockout procedures for crucible maintenance. Moisture contacting molten metal can cause violent steam eruptions.
- Inert gases such as argon displace oxygen and can cause asphyxiation in enclosed spaces. Use oxygen monitoring where required.
- MHD actuators use strong currents and magnetic fields. Follow electrical safety practice and manufacturer guidance, particularly for people with implanted medical devices.
- Dispose of ink, support residues, and metal waste according to local regulations.

**Conclusion**

Nanoparticle jetting and metal drop jetting bring material jetting to metals and ceramics through opposite routes. NPJ prints a stable colloid at picoliter scale, builds a green part by evaporation, and relies on sintering for density, so success depends on ink rheology and stability, green density, and shrinkage compensation. MDJ ejects molten metal drops that freeze on impact, so success depends on oxide control, a stable pulse, correct drop pitch, and a platform temperature that gives fusion without sagging. The printability number $Z$ explains why the two fluids behave differently at the nozzle. Simple models for settling, viscosity, spreading, and shrinkage allow screening before experiments, but final process windows must be established by measurement on the specific machine, material lot, and settings.

**Related Topics**

- Drop-on-demand printhead physics: waveform design, meniscus dynamics, and satellite suppression
- Colloidal science for ceramic and metal inks: DLVO theory, dispersants, and rheology
- Debinding and sintering kinetics: densification versus grain growth, atmosphere control
- Sintering distortion modeling and compensation for jetted green parts
- Magnetohydrodynamics of liquid-metal ejection and electromagnetic actuator design
- Oxide formation and mitigation in aluminum melts and inert-atmosphere control
- Droplet impact, wetting, and solidification modeling for molten metals
- Interlayer bonding and microstructure development in drop-based metal deposition
- Post-processing of jetted metal parts: HIP, heat treatment, and machining
- Comparison of metal AM routes: powder bed fusion, binder jetting, directed energy deposition, and material jetting