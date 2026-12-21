## Fluid Dynamics in Extrusion and Inkjet Systems


### Overview

Fluid dynamics governs how material is conveyed, shaped, and deposited in extrusion-based and droplet-based Additive Manufacturing (AM). In **material extrusion (MEX)**, including Fused Filament Fabrication (FFF/FDM), pellet extrusion, and Direct Ink Writing (DIW), a continuous stream of viscous polymer melt, paste, or ink is forced through a nozzle and deposited as a bead or filament. In **inkjet-based processes** (material jetting, binder jetting, bioprinting with drop-on-demand heads), discrete picoliter-scale droplets are ejected, fly, impact, spread, and solidify or cure. In both families, rheology, pressure-driven flow, free-surface dynamics, and interfacial phenomena determine dimensional accuracy, bonding, defects, and throughput.

**Key Points**

- Extrusion is dominated by **high-viscosity, low-Reynolds-number (creeping) flow**, where viscous pressure drop, shear thinning, viscoelasticity (die swell), and thermal history control bead geometry and interlayer bonding.
- Inkjet is dominated by the **competition between inertial, viscous, and capillary forces** at small scales, described by the dimensionless Reynolds ($Re$), Weber ($We$), Ohnesorge ($Oh$), and Capillary ($Ca$) numbers.
- Both families require control of **start/stop transients**, since pressure propagation, compressibility, and material memory produce lag, oozing, and stringing in extrusion and satellite droplets or misdirected jets in inkjet.
- Numerical values are typical orders of magnitude [Unverified] and depend on material, machine, and operating conditions.

```mermaid
flowchart TD
    A["Fluid Dynamics in AM Deposition"] --> B["Extrusion-based<br/>(FFF, pellet, DIW, bioprinting)"]
    A --> C["Droplet-based<br/>(material jetting, binder jetting, DOD)"]
    B --> B1["Creeping flow, Re << 1"]
    B --> B2["Shear thinning, viscoelasticity"]
    B --> B3["Pressure drop, die swell, stringing"]
    B --> B4["Bead shape, spreading, bonding"]
    C --> C1["Actuation: piezo / thermal"]
    C --> C2["Jet formation and breakup"]
    C --> C3["Flight, impact, spreading"]
    C --> C4["Solidification or cure"]
```

---

### Fundamental Governing Equations

#### Conservation Laws

For an incompressible Newtonian or generalized-Newtonian fluid, mass and momentum conservation (Navier-Stokes) are:

$$\nabla\cdot\mathbf{u}=0$$



$$\rho\left(\frac{\partial\mathbf{u}}{\partial t}+\mathbf{u}\cdot\nabla\mathbf{u}\right)=-\nabla p+\nabla\cdot\boldsymbol{\tau}+\rho\mathbf{g}+\mathbf{f}_{\sigma}$$

where $\mathbf{u}$ is velocity, $p$ is pressure, $\boldsymbol{\tau}$ is the viscous (deviatoric) stress tensor, and $\mathbf{f}_{\sigma}$ is the surface-tension body force at free surfaces. Energy conservation governs thermal behavior in melt extrusion:

$$\rho c_p\left(\frac{\partial T}{\partial t}+\mathbf{u}\cdot\nabla T\right)=\nabla\cdot(k\nabla T)+\boldsymbol{\tau}:\nabla\mathbf{u}$$

where the last term is viscous dissipation (shear heating).

#### Dimensionless Numbers

| Number | Definition | Physical meaning | Typical regime |
| --- | --- | --- | --- |
| Reynolds $Re$ | $\dfrac{\rho U L}{\mu}$ | Inertia / viscous | FFF nozzle: $\ll1$; inkjet: ~1 to 100 |
| Weber $We$ | $\dfrac{\rho U^2 L}{\sigma}$ | Inertia / surface tension | Inkjet: ~1 to 100 |
| Capillary $Ca$ | $\dfrac{\mu U}{\sigma}$ | Viscous / surface tension | Bead spreading, drop impact |
| Ohnesorge $Oh$ | $\dfrac{\mu}{\sqrt{\rho\sigma L}}=\dfrac{\sqrt{We}}{Re}$ | Viscous / (inertia x surface tension) | Inkjet printability |
| Weissenberg $Wi$ | $\lambda\dot\gamma$ | Elastic / viscous (relaxation time $\lambda$) | Die swell, melt fracture |
| Deborah $De$ | $\lambda/t_{obs}$ | Relaxation / observation time | Start-stop response |
| Bond (Eötvös) $Bo$ | $\dfrac{\rho g L^2}{\sigma}$ | Gravity / surface tension | Bead sagging, large drops |
| Péclet $Pe$ | $\dfrac{\rho c_p U L}{k}$ | Advective / conductive heat | Nozzle thermal entry length |
| Brinkman $Br$ | $\dfrac{\mu U^2}{k\,\Delta T}$ | Viscous heating / conduction | High-shear melt flow |

---

### Rheology of AM Feedstocks

#### Shear Viscosity Models

Most AM feedstocks are **shear-thinning**: viscosity decreases with shear rate $\dot\gamma$.

**Power-law (Ostwald-de Waele):**

$$\eta=K\dot\gamma^{\,n-1}$$

with consistency index $K$ and flow index $n$ ($n<1$ shear-thinning; $n=1$ Newtonian; $n>1$ shear-thickening).

**Carreau-Yasuda:** captures both Newtonian plateaus:

$$\eta=\eta_\infty+(\eta_0-\eta_\infty)\left[1+(\lambda\dot\gamma)^a\right]^{\frac{n-1}{a}}$$

**Cross model:**

$$\eta=\eta_\infty+\frac{\eta_0-\eta_\infty}{1+(\lambda\dot\gamma)^{m}}$$

**Herschel-Bulkley (yield-stress fluids: pastes, inks, hydrogels, ceramic slurries):**

$$\tau=\tau_y+K\dot\gamma^{\,n}\quad(\tau>\tau_y),\qquad \dot\gamma=0\quad(\tau\le\tau_y)$$

The yield stress $\tau_y$ allows a paste to hold shape after deposition (low recovery time, rapid structure rebuild), which is critical for DIW.

#### Temperature Dependence

**Arrhenius form** (above $T_g$ by about 100 K or more):

$$\eta(T)=\eta_{ref}\exp\left[\frac{E_a}{R}\left(\frac{1}{T}-\frac{1}{T_{ref}}\right)\right]$$

**Williams-Landel-Ferry (WLF)** (near $T_g$ for amorphous polymers):

$$\log_{10}a_T=-\frac{C_1(T-T_{ref})}{C_2+(T-T_{ref})}$$

The combined shift factor $a_T$ rescales viscosity curves onto a master curve, so that $\eta(\dot\gamma,T)=a_T\,\eta_{ref}(a_T\dot\gamma)$.

#### Viscoelasticity

Polymer melts store elastic energy. A simple linear model is the Maxwell element:

$$\tau+\lambda\frac{d\tau}{dt}=\eta\dot\gamma$$

The first normal stress difference $N_1=\tau_{11}-\tau_{22}$ grows with shear rate, and it drives extrudate swell and flow instabilities. The Cox-Merz empirical rule relates steady-shear viscosity to complex viscosity: $\eta(\dot\gamma)\approx|\eta^*(\omega)|$ at $\omega=\dot\gamma$ (valid for many but not all melts) [Unverified for specific materials].

#### Thixotropy and Structural Recovery

Inks with microstructure (nanoclay, cellulose, particle-laden pastes) break down under shear and rebuild at rest. A structural parameter $\lambda_s\in[0,1]$ evolves as:

$$\frac{d\lambda_s}{dt}=k_{build}(1-\lambda_s)-k_{break}\dot\gamma\,\lambda_s$$

with viscosity and yield stress increasing with $\lambda_s$. Fast recovery after the nozzle exit preserves bead shape; slow recovery causes slumping.

**Example: Shear Rate at Nozzle Wall**

For power-law flow of volumetric rate $Q$ through a circular nozzle of radius $R$, the apparent and true wall shear rates are:

$$\dot\gamma_{app}=\frac{4Q}{\pi R^3},\qquad \dot\gamma_{w}=\frac{3n+1}{4n}\dot\gamma_{app}$$

A 0.4 mm nozzle ($R=0.2$ mm) with filament diameter $D_f=1.75$ mm feeding at $v_f=2$ mm/s gives:

$$Q=\frac{\pi D_f^2}{4}v_f=\frac{\pi(1.75)^2}{4}(2)\approx4.81\ \mathrm{mm^3/s}$$



$$\dot\gamma_{app}=\frac{4(4.81)}{\pi(0.2)^3}\approx765\ \mathrm{s^{-1}}$$

**Output:** apparent wall shear rate of about 770 s$^{-1}$, and with $n=0.4$, $\dot\gamma_w=\frac{3(0.4)+1}{4(0.4)}(765)=1.375\times765\approx1052\ \mathrm{s^{-1}}$, which lies in the shear-thinning regime for typical thermoplastics.

---

### Extrusion Fluid Dynamics

#### Process Chain

```mermaid
flowchart LR
    F["Feedstock drive<br/>(gears, screw, piston, pneumatic)"] --> L["Liquefier / barrel<br/>heating, melting"]
    L --> C["Contraction zone<br/>entrance pressure loss"]
    C --> N["Nozzle land<br/>fully developed flow"]
    N --> E["Exit<br/>die swell, relaxation"]
    E --> D["Deposition<br/>squeeze, spreading, bonding"]
    D --> S["Cooling / cure<br/>solidification"]
```

#### Pressure Drop in the Nozzle

For **Newtonian** laminar flow in a circular tube of radius $R$ and length $L$ (Hagen-Poiseuille):

$$\Delta p=\frac{8\mu L Q}{\pi R^4}$$

For a **power-law** fluid:

$$\Delta p=\frac{2KL}{R}\left(\frac{3n+1}{n}\frac{Q}{\pi R^3}\right)^{n}$$

For a **Herschel-Bulkley** fluid (yield stress $\tau_y$), the flow only begins when the wall shear stress exceeds $\tau_y$, and the minimum pressure to initiate flow is:

$$\Delta p_{min}=\frac{2\tau_yL}{R}$$

The plug-flow region radius in the tube is $r_p=\tau_y R/\tau_w$, where $\tau_w=\Delta p\,R/(2L)$.

**Total liquefier pressure drop** combines contributions:

$$\Delta p_{total}=\Delta p_{liquefier}+\Delta p_{entrance}+\Delta p_{nozzle\ land}$$

The **entrance (Bagley) pressure drop** arises from converging flow and elongation into the nozzle; it is often comparable to or larger than the land pressure drop for short nozzles. It is measured by capillary rheometry using dies of different $L/D$ (Bagley correction):

$$\Delta p_{measured}=\Delta p_{ent}+\frac{2\tau_wL}{R}$$

**Example: Newtonian Pressure Drop**

A melt with $\mu=500$ Pa·s flows through a nozzle of radius $R=0.2$ mm and land length $L=1$ mm at $Q=4.81\ \mathrm{mm^3/s}=4.81\times10^{-9}\ \mathrm{m^3/s}$:

$$\Delta p=\frac{8(500)(1\times10^{-3})(4.81\times10^{-9})}{\pi(2\times10^{-4})^4}=\frac{1.924\times10^{-8}}{5.027\times10^{-15}}\approx3.83\times10^{6}\ \mathrm{Pa}$$

**Output:** about 3.8 MPa for the land alone. Shear thinning typically lowers the real value, while the entrance loss adds to it. [Inference] Real liquefier pressure drops in FFF often fall in the 1 to 10 MPa range depending on material, nozzle diameter, and flow rate.

#### Maximum Volumetric Flow Rate (Liquefier Limit)

Flow rate is limited by heat transfer into the filament, filament buckling, drive-gear slip, and pressure limits. A simple thermal estimate uses the Graetz-type scaling: the filament core reaches melt temperature only if

$$\frac{L_{heated}}{D_f\,Pe}\gtrsim\text{const}$$

i.e., heated length must scale with flow rate and filament diameter. Exceeding the melt capacity leaves unmelted cores that raise pressure and cause under-extrusion and clicking at the feeder. The filament also acts as a piston, so **Euler buckling** limits the feed force:

$$F_{cr}=\frac{\pi^2EI}{(KL_{free})^2},\qquad I=\frac{\pi D_f^4}{64}$$

#### Die Swell (Extrudate Swell)

On exiting the nozzle, viscoelastic melts relax and the extrudate diameter grows relative to the die diameter. The swell ratio:

$$B=\frac{D_{extrudate}}{D_{die}}$$

For Newtonian fluids, $B\approx1.13$ at low Reynolds numbers. For viscoelastic melts, $B$ increases with wall shear stress and decreases with die length (longer land allows stress relaxation). An approximate Tanner relation:

$$B\approx0.13+\left[1+\tfrac{1}{2}\left(\frac{N_1}{2\tau_w}\right)^2\right]^{1/6}$$

Die swell alters bead width and requires calibration of nozzle diameter versus printed width. Higher flow rates (larger $Wi$), shorter land length, and higher molecular weight increase swell.

#### Flow Instabilities and Melt Fracture

At sufficiently high wall shear stress (of order 0.1 to 0.5 MPa for many polymers [Unverified]), extrudate surfaces become rough ("sharkskin") and, at higher stress, exhibit gross distortion (stick-slip melt fracture). Consequences in FFF include surface defects and variable bead dimensions. Mitigations: raise melt temperature, increase nozzle diameter, use processing aids, or reduce flow rate.

#### Start-Stop Transients, Stringing, and Pressure Advance

The extrusion system behaves as a compliant hydraulic circuit: the melt is slightly compressible, the filament flexes, and the liquefier stores elastic energy. Modeling the liquefier as a first-order system:

$$\tau_p\frac{dp}{dt}+p=R_h\,Q_{in}$$

with hydraulic resistance $R_h$ and time constant $\tau_p=R_hC_h$ (compliance $C_h$). The consequences are:

- **Lag at start:** flow at the nozzle lags feed motion, producing under-extrusion at line starts and corners.
- **Overrun at stop:** stored pressure continues to extrude after feed stops, producing blobs, oozing, and stringing.
- **Mitigation:** retraction moves, pressure (linear) advance that feeds ahead of velocity changes, coasting, and wiping. Control law (pressure advance, illustrative):

$$E_{cmd}(t)=E_{nominal}(t)+K_{pa}\frac{dQ}{dt}$$

where $K_{pa}$ is an empirically tuned coefficient.

**Example: Firmware Pressure-Advance Configuration (Illustrative)**

```gcode
; Klipper-style illustrative configuration and tuning command
SET_PRESSURE_ADVANCE ADVANCE=0.045 SMOOTH_TIME=0.04
; Tune by printing a test pattern with ramped K values and selecting the value
; that gives sharpest corners without gaps.
```

[Unverified] Typical advance values depend on extruder type (direct versus Bowden), filament, and temperature; tune empirically for each system.

#### Thermal Effects in the Liquefier

Viscous dissipation heats the melt, which is significant for highly viscous melts at high shear rates. The Brinkman number indicates importance:

$$Br=\frac{\mu U^2}{k\,\Delta T}$$

$Br\gtrsim1$ indicates that viscous heating is comparable to conduction and can cause temperature rise and a local viscosity drop (thermal runaway tendency at extreme rates).

---

### Bead Formation, Deposition Flow, and Bonding

#### Squeeze Flow and Bead Geometry

After exiting, the filament is pressed against the substrate and previous layers by the nozzle tip at a gap $h$ (layer height) and travels at print speed $v_p$. Mass conservation gives the cross-sectional area of the deposited bead:

$$A_{bead}=\frac{Q}{v_p}$$

The bead is often approximated as a rounded rectangle or stadium shape of width $w$ and height $h$:

$$A_{bead}\approx h(w-h)+\frac{\pi h^2}{4}$$

**Example: Required Extrusion Multiplier**

For $h=0.2$ mm and $w=0.45$ mm at $v_p=50$ mm/s:

$$A_{bead}\approx0.2(0.25)+\frac{\pi(0.04)}{4}=0.05+0.0314=0.0814\ \mathrm{mm^2}$$



$$Q=A_{bead}v_p=0.0814\times50\approx4.07\ \mathrm{mm^3/s}$$

**Output:** a volumetric rate of about 4.07 mm$^3$/s, corresponding to a filament feed of $v_f=Q/(\pi D_f^2/4)=4.07/2.405\approx1.69$ mm/s for 1.75 mm filament. This is the basis of slicer flow calculations; an extrusion multiplier near 1.0 compensates for filament diameter tolerance and compressibility.

#### Lubrication (Squeeze) Flow Under the Nozzle

For a thin gap $h$ much less than the nozzle width, pressure-driven Couette-Poiseuille flow in the gap obeys the lubrication approximation:

$$\frac{\partial p}{\partial x}=\eta\frac{\partial^2u}{\partial z^2}$$

The pressure under the nozzle tip resists flow when the gap is too small, producing back-pressure, nozzle drag over previous layers, and excessive bead widening. Bead width grows roughly with $Q/(v_ph)$ and is also influenced by die swell and surface tension.

#### Cooling, Solidification, and Bonding

Interlayer bond strength in FFF depends on the **temperature history** at the interface: bonding requires chain interdiffusion while the interface is above $T_g$ (amorphous) or above the crystallization/melting range (semi-crystalline). A common description is the **welding (healing) degree** based on reptation theory:

$$D_h(t)=\left(\frac{t}{t_w(T)}\right)^{1/4}\quad\text{with } D_h\le1$$

where $t_w(T)$ is the characteristic reptation (welding) time, strongly temperature-dependent. Full strength requires $D_h\to1$ within the time the interface stays hot. [Inference] The $t^{1/4}$ dependence follows the reptation model for interdiffusion; for real processes it is used as an approximation and is sensitive to molecular weight and thermal history.

**Cooling of a deposited bead** is often approximated as a lumped system with convective and radiative loss:

$$\rho c_pV\frac{dT}{dt}=-hA_s(T-T_\infty)-\varepsilon\sigma A_s(T^4-T_{\infty}^4)$$

The Biot number $Bi=h L_c/k$ indicates whether the bead is thermally thin; for thin polymer beads, $Bi\ll1$ is a reasonable approximation, but the polymer's low $k$ often yields internal gradients [Inference].

#### Sagging, Slumping, and Filament Stability (DIW)

For self-supporting spanning filaments of length $L_s$ and diameter $d$, gravity-driven deflection is resisted by the yield stress and elastic modulus of the ink. A yield-stress criterion for shape retention of an unsupported layer stack of height $H$:

$$\tau_y\gtrsim\rho gH$$

For spanning filaments, deflection of a beam with distributed self weight:

$$\delta_{max}=\frac{5\,\rho g A L_s^4}{384\,E I}$$

which shows that stiffness (storage modulus $G'$) recovery rate after extrusion controls whether features sag.

#### Rheological Printability Window for DIW

```mermaid
flowchart TD
    I["DIW ink design"] --> Y["Yield stress τ_y<br/>shape retention"]
    I --> S["Shear thinning<br/>low extrusion pressure"]
    I --> R["Fast recovery<br/>thixotropic rebuild"]
    I --> G["Storage modulus G' > G''<br/>at rest"]
    Y --> P["Printable window"]
    S --> P
    R --> P
    G --> P
    P --> X["Constraints: nozzle clogging, particle size,<br/>filament fracture, buckling"]
```

**Clogging criterion:** For particle-laden inks, the nozzle diameter should exceed the largest particle by a safety factor (commonly $D_{nozzle}\gtrsim 5\text{ to }10\,d_{particle}$ [Unverified]), and particle volume fraction must stay below the jamming threshold (near ~0.64 for monodisperse spheres, lower for cohesive or irregular particles).

---

### Screw and Pellet Extrusion

Large-format AM uses screw extruders. The drag-flow volumetric output of a metering screw section:

$$Q_d=\tfrac{1}{2}\pi^2D^2N\,h\sin\phi\cos\phi$$

with barrel diameter $D$, screw speed $N$, channel depth $h$, and helix angle $\phi$. The net flow combines drag flow with pressure flow and leakage:

$$Q=Q_d-Q_p-Q_l=\alpha_dN-\beta_d\frac{\Delta p}{\eta}$$

The operating point (screw-die matching) is the intersection of the screw characteristic and die characteristic:

$$Q_{screw}(\Delta p)=Q_{die}(\Delta p)$$

Key concerns are melting and mixing, residence-time distribution (degradation risk), and pulsation from screw rotation or pellet feeding that modulates $Q$ and bead width. Closed-loop pressure feedback and gear pumps are used to stabilize flow.

---

### Inkjet Fluid Dynamics

#### Process Chain

```mermaid
flowchart LR
    A["Actuation<br/>piezo pulse or thermal bubble"] --> B["Pressure wave<br/>in chamber and nozzle"]
    B --> C["Meniscus motion<br/>and ligament formation"]
    C --> D["Pinch-off<br/>main drop + satellites"]
    D --> E["Flight<br/>velocity, drag, trajectory"]
    E --> F["Impact<br/>spreading, recoil, splash"]
    F --> G["Solidification<br/>UV cure, cooling, evaporation, binder wetting"]
```

#### Printability: The $Oh$-$We$ Map

Drop formation depends on $Re$, $We$, and $Oh$ evaluated with nozzle diameter $d_n$ and ejection velocity $U$:

$$Oh=\frac{\mu}{\sqrt{\rho\sigma d_n}}$$

A widely used empirical printability criterion uses the inverse Ohnesorge number $Z=1/Oh$:

$$4\lesssim Z\lesssim14\quad(\text{Derby, commonly cited window})$$

- $Z<\sim4$: viscosity too high, drop ejection suppressed by viscous dissipation.
- $Z>\sim14$: low viscosity, unstable jets with satellite droplets.

[Unverified] Different studies report slightly different windows (e.g., lower bounds of about 1 to 2 and upper bounds near 10 to 14), and they depend on waveform, nozzle geometry, and fluid viscoelasticity.

A minimum velocity for drop ejection follows from energy balance (surface energy of the new drop must be supplied by kinetic energy), commonly approximated as a Weber-number threshold:

$$We\gtrsim4\quad\Rightarrow\quad U_{min}\approx\sqrt{\frac{4\sigma}{\rho d_n}}$$

**Example: Printability Check for a UV Ink**

Ink properties: $\rho=1000$ kg/m$^3$, $\mu=10$ mPa·s, $\sigma=30$ mN/m; nozzle diameter $d_n=30$ µm; ejection velocity $U=7$ m/s.

$$Oh=\frac{0.010}{\sqrt{1000\times0.030\times30\times10^{-6}}}=\frac{0.010}{\sqrt{9\times10^{-4}}}=\frac{0.010}{0.030}=0.333$$



$$Z=\frac{1}{Oh}=3.0$$



$$Re=\frac{\rho Ud_n}{\mu}=\frac{1000\times7\times30\times10^{-6}}{0.010}=21,\qquad We=\frac{\rho U^2d_n}{\sigma}=\frac{1000\times49\times30\times10^{-6}}{0.030}=49$$

**Output:** $Z=3.0$ sits slightly below the commonly cited printable window (about 4 to 14), so the ink is marginal: viscous dissipation is significant and ejection may need a stronger waveform or elevated head temperature to reduce viscosity. Many commercial UV inks are jetted warm (for example 40 to 70 °C) to reach a few mPa·s to around 10 to 12 mPa·s [Unverified, head-dependent].

#### Drop Volume and Size

The volume of a spherical drop of diameter $d_d$ is:

$$V=\frac{\pi d_d^3}{6}$$

A 30 µm drop has a volume of about 14 pL. Typical head drop volumes range from about 1 pL to tens of pL, with modern printheads offering grayscale (multiple drops per pixel) to vary deposited volume.

#### Actuation: Piezoelectric vs Thermal

| Property | Piezoelectric drop-on-demand | Thermal (bubble-jet) |
| --- | --- | --- |
| Mechanism | Piezo deformation pressurizes chamber | Vapor bubble expands from resistive heater |
| Fluid compatibility | Wide: UV inks, solvents, particle suspensions, hot-melt waxes | Mostly aqueous, heat-tolerant |
| Thermal stress on ink | Low (or controlled head heating) | High at heater surface |
| Waveform control | Flexible, multi-pulse | Limited |
| AM use | Dominant (material jetting, binder jetting) | Some binder jetting and bioprinting |

#### Waveform and Acoustic Resonance

The pressure pulse travels as an acoustic wave in the channel. The channel resonance sets the optimum pulse width. For a channel of length $L_c$ and speed of sound $c$ in the ink:

$$t_{pulse}\approx\frac{L_c}{c}$$

(often called the acoustic time, with optimum pulse width near $L_c/c$ for a simple trapezoidal push-pull waveform). The waveform is tuned to maximize drop velocity and minimize satellites and residual meniscus oscillations. Residual oscillation limits maximum jetting frequency; a damping (cancellation) pulse is commonly applied to suppress it.

```mermaid
flowchart TD
    W["Drive waveform<br/>(voltage pulse)"] --> P["Pressure wave in channel"]
    P --> M["Meniscus retracts, then pushes out"]
    M --> T["Liquid thread (ligament)"]
    T --> BU["Breakup at neck<br/>(Rayleigh-Plateau)"]
    BU --> MD["Main drop"]
    BU --> SD["Satellite drops"]
    MD --> IMP["Impact on substrate"]
    SD --> IMP
    P --> RES["Residual oscillation<br/>limits frequency"]
```

#### Jet Breakup and Satellite Drops

A liquid cylinder of radius $R_j$ is unstable to disturbances with wavelength $\lambda>2\pi R_j$ (Rayleigh-Plateau). The fastest growing wavelength of an inviscid jet is approximately:

$$\lambda_{opt}\approx9.01R_j$$

and the characteristic breakup time scale is:

$$\tau_{RP}\sim\sqrt{\frac{\rho R_j^3}{\sigma}}$$

Higher viscosity (or polymer additives that resist thinning) delays breakup and promotes longer, more stable ligaments. The tail may break into satellites that land off-target. Satellite suppression uses waveform shaping, higher viscosity, slight increases in polymer content, or higher head temperature.

**Viscoelastic inks:** Adding high-molecular-weight polymers increases extensional viscosity and slows filament thinning, which stabilizes the drop but can prevent pinch-off if elasticity is too high. The relevant time scale is the elastocapillary relaxation time.

#### Flight and Drop Placement

Drop motion in air follows:

$$m\frac{d\mathbf{v}}{dt}=-\frac{1}{2}\rho_aC_DA\,|\mathbf{v}|\mathbf{v}+m\mathbf{g}$$

For micro-drops, drag causes rapid deceleration over millimeters, so standoff distance must be small (typically around 0.5 to 2 mm [Unverified]). Placement error from velocity angle error $\theta_e$ over a standoff distance $h_s$ is approximately:

$$\Delta x\approx h_s\tan\theta_e+\text{(carrier motion term)}\;v_{head}\,\frac{h_s}{v_d}$$

where the last term compensates for head travel speed $v_{head}$ during the flight time $t_f\approx h_s/v_d$ at drop velocity $v_d$.

#### Drop Impact, Spreading, and Wetting

Impact outcome depends on $We$, $Re$, substrate wettability, and surface roughness. The maximum spreading factor $\beta_{max}=D_{max}/D_0$ for a drop impacting a solid surface can be estimated by several empirical correlations; one widely used form for capillary-dominated to viscous regimes is:

$$\beta_{max}\approx\sqrt{\frac{We+12}{3(1-\cos\theta_a)+4\,We/\sqrt{Re}}}$$

where $\theta_a$ is the advancing contact angle (Pasandideh-Fard form). [Inference] This correlation is approximate and validated mainly for specific liquid-substrate pairs; treat results as order-of-magnitude.

**Example: Spreading Factor**

With $We=49$, $Re=21$, $\theta_a=60°$ ($\cos\theta_a=0.5$):

$$\beta_{max}\approx\sqrt{\frac{49+12}{3(0.5)+4(49)/\sqrt{21}}}=\sqrt{\frac{61}{1.5+42.77}}=\sqrt{\frac{61}{44.27}}\approx1.17$$

**Output:** $\beta_{max}\approx1.2$. This is lower than typical micro-drop spreading in practice, where droplets commonly spread by a factor of 1.5 to 3 before recoiling and equilibrating to the contact angle [Unverified]; the discrepancy reflects the limits of the correlation in the viscous regime and the need for experimental calibration.

Key phenomena:

- **Splashing threshold:** occurs at high $We$; microscale AM drops usually stay below the splash regime (capillary-dominated deposition) [Inference].
- **Coalescence and line formation:** successive drops merge; at low drop spacing, continuous lines can exhibit a bulging instability. Stable lines require drop spacing in a window relative to drop diameter, and the substrate temperature and cure timing influence stability.
- **Coffee-ring effect:** evaporation-driven capillary flow carries particles to the contact line, producing ring deposits. Mitigation uses Marangoni flows via co-solvents, substrate heating, or particle shape changes.
- **Wetting control:** surface treatment, substrate energy, and ink formulation adjust contact angle. High contact angle gives small, tall features; low angle gives flatter, wider features.

#### Solidification Mechanisms

| Mechanism | Process | Fluid-dynamic implication |
| --- | --- | --- |
| UV photopolymerization | PolyJet-type material jetting | Must jet at low viscosity, cure quickly to fix shape; oxygen inhibition and cure depth set layer smoothness |
| Cooling (phase change) | Hot-melt wax or thermoplastic jetting | Freezing time vs spreading time sets drop height |
| Evaporation / drying | Conductive inks, ceramic inks | Coffee-ring effect, film shrinkage |
| Binder infiltration into powder | Binder jetting | Capillary penetration governs saturation and bleed |
| Sintering / post-processing | Metal and ceramic inks | Particle packing in dried deposit |

#### Capillary Infiltration in Binder Jetting

Binder drops infiltrate the powder bed by capillary action. For an idealized capillary of radius $r_c$, the penetration depth follows the Washburn equation:

$$h(t)=\sqrt{\frac{\gamma\,r_c\cos\theta}{2\mu}\,t}$$

The capillary pressure is:

$$p_c=\frac{2\gamma\cos\theta}{r_c}$$

Smaller effective pore radius gives higher capillary pressure but slower infiltration. The resulting saturation and lateral spreading of the binder affect feature resolution, bleeding, and green strength. Saturation level is defined as binder volume per available pore volume:

$$S=\frac{V_{binder}}{\varepsilon\,V_{bed}}$$

where $\varepsilon$ is the bed porosity. [Inference] Typical target saturations are in the range of tens of percent, and the optimum depends on the powder, binder chemistry, and layer thickness.

**Example: Washburn Penetration Time Scale**

For $\gamma=0.03$ N/m, $r_c=5$ µm, $\theta=30°$, $\mu=3$ mPa·s, penetration depth $h=100$ µm:

$$t=\frac{2\mu h^2}{\gamma r_c\cos\theta}=\frac{2(0.003)(1\times10^{-4})^2}{0.03(5\times10^{-6})(0.866)}=\frac{6\times10^{-11}}{1.299\times10^{-7}}\approx4.6\times10^{-4}\ \mathrm{s}$$

**Output:** penetration over 100 µm takes under a millisecond in this idealized model, so infiltration is fast relative to layer cycle times. Real penetration is slower and more complex because pores are tortuous and binder also spreads laterally and evaporates. [Inference]

---

### Bioprinting and Shear-Sensitive Fluids

Cell-laden bioinks add a biological constraint to fluid dynamics: cell viability depends on the shear stress history and extensional stress at the nozzle. The wall shear stress for a power-law fluid in a tube is:

$$\tau_w=\frac{\Delta p\,R}{2L}$$

Viability decreases with increasing $\tau_w$ and exposure time; nozzle diameters, tapered nozzles (conical), and low-pressure, low-viscosity formulations help limit damage. [Unverified] Commonly cited thresholds for cell damage are on the order of several kPa or higher for sustained shear but vary widely by cell type and exposure duration.

Conical nozzles reduce pressure drop relative to cylindrical nozzles of the same exit diameter and reduce the maximum wall shear stress at the exit, at the cost of a more complex entrance flow.

---

### Comparison of Extrusion and Inkjet Regimes

| Aspect | Extrusion (FFF, DIW) | Inkjet (material/binder jetting) |
| --- | --- | --- |
| Reynolds number | Very low (creeping) | Low to moderate (~1 to 100) |
| Dominant forces | Viscous, pressure, elastic | Inertia, surface tension, viscous |
| Typical viscosity | 10$^2$ to 10$^6$ Pa·s (melts, pastes) | ~3 to 15 mPa·s at jetting temperature |
| Feature size | ~0.1 to 1 mm beads | ~10 to 100 µm drops |
| Key instabilities | Melt fracture, die swell, stick-slip, buckling | Rayleigh-Plateau breakup, satellites, nozzle clogging |
| Start-stop issues | Pressure lag, oozing, stringing | Meniscus ringing, first-drop problem, weeping |
| Solidification | Cooling, cure, solvent loss | UV cure, cooling, evaporation, infiltration |
| Throughput lever | Nozzle diameter, liquefier capacity | Nozzle count, frequency, drop volume |

[Unverified] The ranges in this table are typical order-of-magnitude values.

---

### Simulation and Modeling Approaches

| Approach | Captures | Use |
| --- | --- | --- |
| Lubrication / analytical | Pressure drop, flow rate, die swell estimates | Quick design |
| CFD with generalized Newtonian models | Nozzle flow, pressure, shear-rate fields | Nozzle optimization |
| Viscoelastic CFD (Oldroyd-B, Giesekus, PTT) | Die swell, elastic instabilities | Melt fracture analysis |
| Volume of Fluid (VOF) / Level Set | Free-surface motion: bead shape, drop formation, impact | Extrusion bead and inkjet simulations |
| Lattice Boltzmann | Multiphase flow, complex wetting | Drop impact on structured surfaces |
| Smoothed Particle Hydrodynamics (SPH) | Free surface flows, large deformations | Bead spreading and splashing |
| Coupled thermal-flow | Interlayer temperature and bonding | FFF process window |
| Acoustic/lumped-parameter models | Printhead channel resonance | Waveform design |

**Example: Minimal Extrusion Pressure Model in Python**

```python
import numpy as np

def power_law_dp(K, n, Q, R, L):
    """Pressure drop (Pa) for power-law fluid in a circular tube.
    K: consistency (Pa s^n), n: flow index, Q: flow rate (m^3/s),
    R: tube radius (m), L: land length (m)."""
    gamma_app = 4.0 * Q / (np.pi * R**3)            # apparent wall shear rate
    tau_w = K * ((3*n + 1) / (4*n) * gamma_app)**n  # wall shear stress
    return 2.0 * tau_w * L / R

def hb_min_pressure(tau_y, R, L):
    """Minimum pressure to start flow of a Herschel-Bulkley fluid."""
    return 2.0 * tau_y * L / R

# Illustrative polymer melt
K, n = 2.0e4, 0.4
R, L = 0.2e-3, 1.0e-3
for vf in (1.0, 2.0, 4.0):                          # filament feed, mm/s
    Q = np.pi * (1.75e-3)**2 / 4 * vf * 1e-3        # m^3/s
    dp = power_law_dp(K, n, Q, R, L)
    print(f"feed {vf:>3.1f} mm/s -> dp = {dp/1e6:.2f} MPa")

# Illustrative DIW paste
print(f"HB start pressure = {hb_min_pressure(300.0, 0.25e-3, 10e-3)/1e3:.1f} kPa")
```

[Unverified] Parameters are illustrative and not measured values for a specific material. The model ignores entrance loss, viscous heating, and compressibility.

---

### Defects and Diagnosis

| Symptom | Fluid-dynamic cause | Remedy |
| --- | --- | --- |
| Under-extrusion, clicking feeder | Pressure exceeds drive capability; incomplete melting; clog | Raise temperature, reduce speed or layer height, larger nozzle |
| Stringing, oozing | Residual pressure, low viscosity at rest | Retraction, pressure advance, lower temperature, coasting |
| Bead-width variation at corners | Start-stop lag; acceleration effects | Pressure advance, reduced acceleration |
| Die swell dimensional error | Normal-stress relaxation | Calibrate width vs nozzle, longer land, adjust temperature |
| Sharkskin or rough surface | Wall shear stress above critical | Lower flow, higher temperature, larger nozzle |
| Sagging of DIW features | Yield stress or recovery too low | Formulate higher $\tau_y$, faster thixotropic rebuild, in-situ curing |
| Nozzle clogging (DIW) | Particle jamming, agglomerates | Filter, reduce particle size or loading, larger nozzle |
| Satellite drops (inkjet) | Long ligament breakup | Tune waveform, increase viscosity slightly, adjust temperature |
| Misdirected or missing jets | Air bubbles, wetted nozzle plate, partial clog | Purge, wipe, degas ink, maintain nozzle plate hydrophobicity |
| Bleeding and feature spread (binder jetting) | Excess saturation, low capillary resistance | Reduce binder volume, adjust powder wetting |
| Coffee-ring deposit | Evaporation-driven flow | Co-solvent, substrate heating, faster cure |
| Low interlayer strength (FFF) | Interface cools before healing | Raise nozzle/chamber temperature, reduce cooling fan, slower speed |

---

### Design and Process Guidelines

- Characterize feedstock with **rheometry** (rotational and capillary) across the shear-rate and temperature range of the process, and fit a constitutive model (power-law, Carreau-Yasuda, Herschel-Bulkley).
- Size nozzles and liquefiers with a **pressure budget** including entrance effects, and verify drive force margin against buckling and gear slip.
- Select nozzle diameter relative to **particle size** (for filled systems) and target bead dimensions; account for die swell.
- For DIW, design inks with **yield stress, shear thinning, and fast recovery**; verify with oscillatory rheology ($G'>G''$ at rest, yielding at a known stress).
- For inkjet, verify $Oh$ and $We$ windows, then optimize **waveform** and **head temperature**; control dissolved gas and filtration.
- Maintain **standoff distance** and head-substrate alignment for accurate drop placement.
- Plan **solidification timing** (cure, cooling, drying) relative to spreading time to control feature fidelity.
- Validate with calibration artifacts: single-wall extrusion width, line continuity, drop-placement grids, and bridging and overhang tests.

---

### Conclusion

Fluid dynamics in extrusion and inkjet systems links material rheology and interfacial physics to deposition quality. Extrusion is a creeping, pressure-driven, rheology-dominated process in which shear thinning, viscoelastic die swell, yield stress, thermal history, and pressure transients control bead geometry, interlayer bonding, and start-stop accuracy. Inkjet is an inertia-capillary-viscous process in which the Ohnesorge and Weber numbers, acoustic waveform design, jet breakup, drop impact, and solidification or infiltration determine drop placement and resolution. In both families, a quantitative understanding of dimensionless groups, constitutive models, and transient behavior enables predictable process windows, defect diagnosis, and rational formulation and parameter tuning.

### Related Topics

- Polymer rheology: capillary rheometry, Bagley and Rabinowitsch corrections
- Interlayer bonding and reptation-based healing models in FFF
- Direct ink writing ink formulation and oscillatory rheology
- Piezoelectric printhead design and waveform optimization
- Drop impact, wetting, and contact-line dynamics on powders and solid substrates
- Binder jetting saturation, infiltration, and bleed control
- Bioprinting: bioink rheology, shear stress, and cell viability
- CFD/VOF modeling of extrusion bead formation and inkjet drop formation
- Screw extrusion and large-format pellet AM process control
- Thermal management and cooling in material extrusion