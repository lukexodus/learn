## Rheology of Pastes, Gels and Inks


### Overview and Scope

**Rheology** is the study of how materials deform and flow under applied stress. Pastes, gels and functional inks sit between solids and liquids. At rest they hold their shape like a soft solid, and above a critical stress they flow like a liquid. This **yield-stress** behavior is what allows them to be pushed through a fine nozzle and then stay where they are placed. It underlies extrusion-based additive manufacturing (including direct ink writing), ceramic and metal paste extrusion, cementitious and food printing, and cell-laden hydrogel printing.

This reference covers the quantities, models, microstructural origins, test methods, artifacts and process links needed to characterize and design such materials.

**Key Points**

- A paste is a concentrated particle suspension. A gel is a system-spanning network with $G'>G''$ and weak frequency dependence. An ink is a formulation designed for a deposition process, and it is usually a paste or gel.
- The practical signature of a printable yield-stress ink is a solid-like linear response at rest, shear thinning under flow, and fast structural recovery after shear stops.
- **Yield stress is not a single number.** Static, dynamic and apparent values differ by method and by loading history, so always report the method.
- Flow-curve parameters ($\tau_y$, $K$, $n$) describe steady flow. Oscillatory moduli ($G'$, $G''$) describe the structure at small deformation. Time-dependent tests (thixotropy) describe how fast structure breaks and rebuilds.
- Wall slip, evaporation, sedimentation, edge fracture and unstandardized sample preparation are the dominant sources of bad rheology data for pastes.
- Numeric ranges in this reference are starting heuristics and vary with composition, batch, temperature and instrument.

### Basic Definitions

Consider simple shear of a layer of thickness $h$ between two plates, with the top plate displaced by $\Delta x$ under a tangential force $F$ on area $A$.

| Quantity | Definition | Unit |
| --- | --- | --- |
| Shear strain $\gamma$ | $\gamma=\Delta x/h$ | dimensionless (often %) |
| Shear rate $\dot\gamma$ | $\dot\gamma=d\gamma/dt$ | s$^{-1}$ |
| Shear stress $\tau$ | $\tau=F/A$ | Pa |
| Apparent viscosity $\eta$ | $\eta=\tau/\dot\gamma$ | Pa·s |
| Shear modulus $G$ | $G=\tau/\gamma$ for a purely elastic solid | Pa |
| Newtonian fluid | $\eta$ independent of $\dot\gamma$ |  |
| Shear thinning | $\eta$ decreases as $\dot\gamma$ increases |  |
| Shear thickening | $\eta$ increases as $\dot\gamma$ increases |  |

### Material Classes and the Origin of Yield Stress

| Class | Microstructure | Origin of elasticity and yield stress | Examples |
| --- | --- | --- | --- |
| Concentrated suspension (paste) | Hard or weakly interacting particles at high volume fraction $\phi$ | Particle contacts and jamming (crowding) | Ceramic, metal and solder pastes |
| Colloidal gel | Attractive particles forming a connected, often fractal network | Interparticle bonds that must be stretched or broken | Flocculated ceramic slurries, fumed silica gels, carbon black inks |
| Jammed soft particles | Swollen microgels, emulsion droplets or bubbles packed together | Particle deformation (interfacial tension or polymer elasticity) | Microgel suspensions, emulsions, foams, granular hydrogels |
| Polymer gel | Crosslinked or physically associated polymer network | Rubber-like network elasticity | Alginate with $\text{Ca}^{2+}$, gelatin, crosslinked silicone |
| Micellar or entangled solution | Packed micelles or entangled chains | Transient network or micelle packing | Pluronic gels, concentrated polysaccharide solutions |
| Fiber or rod network | High-aspect-ratio particles in contact | Mechanical contacts and entanglement, percolating at low $\phi$ | Cellulose nanofibrils, nanotubes, whiskers |

Yield stress and plateau modulus generally increase steeply, often as a power law, with the solids fraction above a percolation or jamming threshold. Exponents depend on interaction type and structure [Unverified for any specific system]. For crosslinked networks, an ideal affine rubber-elasticity estimate of the modulus is:

$$G\approx\frac{\rho R_g T}{M_c}$$

where $\rho$ is polymer density, $R_g$ the gas constant, $T$ absolute temperature and $M_c$ the molar mass between crosslinks [Inference: real networks deviate from the ideal affine value because of entanglements and defects].

### Flow Behavior and Constitutive Models

**Common steady-shear models**

| Model | Equation | Typical use |
| --- | --- | --- |
| Newtonian | $\tau=\eta\dot\gamma$ | Simple liquids, vehicles |
| Power law | $\tau=K\dot\gamma^{\,n}$ | Shear-thinning fluids without yield stress over a limited range |
| Bingham | $\tau=\tau_y+\eta_p\dot\gamma$ | Yield-stress fluids with linear flow above yield |
| Herschel–Bulkley | $\tau=\tau_y+K\dot\gamma^{\,n}$ | Most yield-stress, shear-thinning pastes and gels |
| Casson | $\sqrt{\tau}=\sqrt{\tau_{yc}}+\sqrt{\eta_c\dot\gamma}$ | Some concentrated suspensions, chocolate, blood |
| Cross | $\eta=\eta_\infty+\dfrac{\eta_0-\eta_\infty}{1+(\lambda\dot\gamma)^{m}}$ | Polymer solutions with Newtonian plateaus |
| Carreau | $\eta=\eta_\infty+(\eta_0-\eta_\infty)\left[1+(\lambda\dot\gamma)^2\right]^{\frac{n-1}{2}}$ | Polymer solutions and melts with Newtonian plateaus |

In the Herschel–Bulkley (HB) model, $\tau_y$ is the yield stress, $K$ the consistency index (Pa·s$^n$) and $n$ the flow index. Values $n<1$ describe shear thinning. The apparent viscosity is:

$$\eta_{app}=\frac{\tau_y}{\dot\gamma}+K\dot\gamma^{\,n-1}$$

which diverges as $\dot\gamma\to0$, a feature of the ideal model. Real materials have very high but finite viscosity at low stress and may creep slowly below the yield stress.

**Numerical regularization**

Simulations (for example finite-element nozzle flow) avoid the singularity by using a smoothed viscosity, such as the Papanastasiou form:

$$\eta=\frac{\tau_y}{\dot\gamma}\left(1-e^{-m\dot\gamma}\right)+K\dot\gamma^{\,n-1}$$

where $m$ is a large regularization parameter. Results depend on $m$, so check convergence.

**Cox–Merz rule**

The empirical Cox–Merz rule equates the complex viscosity at angular frequency $\omega$ to the steady viscosity at shear rate $\dot\gamma=\omega$. It works for many polymer solutions and melts, but it commonly fails for gels and structured pastes because oscillation at small amplitude does not break the structure the way steady shear does.

**Suspension viscosity versus volume fraction**

For dilute hard spheres, the Einstein relation gives the relative viscosity (suspension viscosity divided by solvent viscosity) as $\eta_r=1+2.5\phi$. Over the full concentration range, the Krieger–Dougherty relation gives:

$$\eta_r=\left(1-\frac{\phi}{\phi_m}\right)^{-[\eta]\phi_m}$$

where $[\eta]=2.5$ for spheres and $\phi_m$ is the maximum packing fraction (about 0.64 for monodisperse random close packing). For $\phi=0.30$, $0.45$ and $0.55$, with $\phi_m=0.64$, this gives $\eta_r\approx2.8$, $7.0$ and $23.1$. The relation describes suspensions without yield stress. Attractive interactions, broad size distributions and non-spherical particles shift $\phi_m$ and add a yield stress.

### Rheology Modifiers and Microstructure Design

| Additive | Mechanism | Typical effect | Pitfalls |
| --- | --- | --- | --- |
| Fumed silica | Hydrogen-bonded particle network | Yield stress and thixotropy in resins, silicones and solvents | Sensitive to moisture and surface chemistry, aggregates |
| Nanoclay (for example Laponite) | Charged discs forming a network or glass | Yield stress, shear thinning in aqueous systems | Sensitive to salt and pH, ages over time |
| Cellulose nanofibrils / nanocrystals | Entangled rod network | Shear thinning, yield stress at low loading | Batch variation, drying changes structure |
| Polysaccharide thickeners (xanthan, HEC, CMC) | Entangled or weakly associated chains | Shear thinning, weak-gel behavior | Degrade under strong shear, temperature and salt sensitivity |
| Carbomers (neutralized) | Swollen jammed microgels | Clear yield-stress gels, fast recovery | Sensitive to pH, ionic strength |
| Dispersants (polyelectrolyte, steric) | Repel particles | Lower viscosity at high solids loading | Overdosing can raise ionic strength or destabilize |
| Polymer binders (PVA, methylcellulose) | Bridging, entanglement | Higher yield stress and green strength | Some gel with temperature, can skin on drying |
| Block-copolymer micelles (Pluronic) | Micelle packing and thermoreversible gelation | Temperature-triggered stiffening | Strongly temperature and concentration dependent |

Dispersion state controls everything in particle systems. Zeta potential, pH, ionic strength and dispersant dose decide whether particles repel (low viscosity, weak network) or attract (gel, high yield stress). Poor deagglomeration gives lumps, noisy rheology and clogged nozzles.

### Linear Viscoelasticity and Oscillatory Rheology

A **small-amplitude oscillatory shear (SAOS)** test imposes $\gamma(t)=\gamma_0\sin\omega t$ and measures the stress response:

$$\tau(t)=\gamma_0\left[G'\sin\omega t+G''\cos\omega t\right]$$

- $G'$ is the **storage modulus**, the elastic (in-phase) part, a measure of energy stored.
- $G''$ is the **loss modulus**, the viscous (out-of-phase) part, a measure of energy dissipated.
- $\tan\delta=G''/G'$. Values well below 1 mean solid-like behavior.
- $|G^*|=\sqrt{G'^2+G''^2}$ is the complex modulus, and $\eta^*=|G^*|/\omega$ the complex viscosity.

**Maxwell model.** A spring and dashpot in series with relaxation time $\lambda_r$ and modulus $G$ give:

$$G'=G\,\frac{\omega^2\lambda_r^2}{1+\omega^2\lambda_r^2},\qquad G''=G\,\frac{\omega\lambda_r}{1+\omega^2\lambda_r^2}$$

This describes a viscoelastic liquid with $G'\to0$ at low frequency. A yield-stress gel instead shows a $G'$ plateau down to the lowest accessible frequency.

**Gel point.** At the sol–gel transition, Winter and Chambon showed that $G'(\omega)\sim G''(\omega)\sim\omega^{\,n}$ with $\tan\delta=\tan(n\pi/2)$ independent of frequency, where $0<n<1$ is the relaxation exponent. This is used to locate the gel point during crosslinking.

**Standard SAOS tests**

| Test | Variable swept | Reveals |
| --- | --- | --- |
| Strain (amplitude) sweep | $\gamma_0$ at fixed $\omega$ | Linear viscoelastic region (LVR), plateau $G'_0$, limit of linearity, crossover, yielding |
| Frequency sweep | $\omega$ at fixed $\gamma_0$ inside the LVR | Network character, relaxation, solid-like or liquid-like |
| Time sweep | $t$ at fixed $\omega$, $\gamma_0$ | Aging, structure recovery, gelation, curing, drying |
| Temperature sweep | $T$ at fixed $\omega$, $\gamma_0$ | Gelation and melting temperature, thermal stability |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 360" width="680" height="360" role="img" aria-labelledby="rheo-amp-title">
<title id="rheo-amp-title">Amplitude Sweep of a Yield-Stress Gel (svg_diagram)</title>
<text x="340" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Amplitude Sweep of a Yield-Stress Gel (svg_diagram)</text>
<rect x="80" y="50" width="163" height="230" fill="#4C9BE8" fill-opacity="0.10" />
<rect x="243" y="50" width="185" height="230" fill="#E8A34C" fill-opacity="0.10" />
<rect x="428" y="50" width="172" height="230" fill="#4CAF50" fill-opacity="0.10" />
<line x1="80" y1="222.5" x2="600" y2="222.5" stroke="currentColor" stroke-opacity="0.2" />
<line x1="80" y1="165" x2="600" y2="165" stroke="currentColor" stroke-opacity="0.2" />
<line x1="80" y1="107.5" x2="600" y2="107.5" stroke="currentColor" stroke-opacity="0.2" />
<line x1="210" y1="50" x2="210" y2="280" stroke="currentColor" stroke-opacity="0.2" />
<line x1="340" y1="50" x2="340" y2="280" stroke="currentColor" stroke-opacity="0.2" />
<line x1="470" y1="50" x2="470" y2="280" stroke="currentColor" stroke-opacity="0.2" />
<line x1="80" y1="50" x2="80" y2="280" stroke="currentColor" />
<line x1="80" y1="280" x2="600" y2="280" stroke="currentColor" />
<text x="161" y="68" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Linear region</text>
<text x="335" y="68" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Yielding</text>
<text x="514" y="68" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Flow (G'' &gt; G')</text>
<polyline points="80,90 142,90 210,91 272,92 340,99 402,124 470,168 532,218 600,257" fill="none" stroke="#1F5FA8" stroke-width="2.5" />
<polyline points="80,150 142,150 210,150 272,147 340,139 402,135 470,149 532,182 600,223" fill="none" stroke="#C77A1E" stroke-width="2.5" stroke-dasharray="6 4" />
<text x="100" y="82" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1F5FA8">G' (storage)</text>
<text x="100" y="170" font-family="sans-serif" font-size="13" font-weight="bold" fill="#C77A1E">G'' (loss)</text>
<circle cx="428" cy="140.5" r="5" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="432" y1="136" x2="452" y2="116" stroke="currentColor" stroke-dasharray="3 3" />
<text x="456" y="112" font-family="sans-serif" font-size="12" fill="currentColor">G' = G'' (about 4.7 % strain)</text>
<text x="80" y="298" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">0.01</text>
<text x="210" y="298" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">0.1</text>
<text x="340" y="298" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">1</text>
<text x="470" y="298" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">10</text>
<text x="600" y="298" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">100</text>
<text x="72" y="284" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">10</text>
<text x="72" y="226" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">100</text>
<text x="72" y="169" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">1k</text>
<text x="72" y="111" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">10k</text>
<text x="72" y="54" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">100k</text>
<text x="340" y="322" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Strain amplitude γ0 (%)</text>
<text transform="translate(22,165) rotate(-90)" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Modulus (Pa)</text>
<text x="340" y="346" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Schematic drawn from the illustrative data used in the worked example</text>
</svg>

### Yielding and Nonlinear Oscillatory Response

Beyond the LVR, $G'$ falls and the material begins to flow. Three features are commonly read from an amplitude sweep.

- **Limit of linearity:** the strain at which $G'$ departs from its plateau by a chosen tolerance (for example 5%). It marks the onset of structural damage.
- **Crossover ($G'=G''$):** a convenient, widely used marker of the solid-to-liquid transition. The stress at the crossover is $|G^*|\gamma_0$, evaluated there.
- **Peak in $G''$:** attractive gels often show a maximum in $G''$ before the crossover (a "weak strain overshoot"), reflecting energy dissipated as bonds rupture. Some systems show two-step yielding, where an initial bond or cage breakage is followed by a later breakup of clusters.

**Large-amplitude oscillatory shear (LAOS)** drives the sample deep into the nonlinear regime. The stress waveform is no longer sinusoidal. Elastic Lissajous–Bowditch plots (stress versus strain) and Fourier harmonics (such as the ratio of the third to the first harmonic intensity, $I_3/I_1$) quantify intra-cycle strain stiffening or softening and shear thinning or thickening. LAOS is more informative than the SAOS sweep for extrusion-relevant deformation but needs careful analysis.

### Yield Stress: Definitions and Measurement

The **static yield stress** is the stress needed to start flow from rest. The **dynamic yield stress** is the stress extrapolated to zero shear rate on the flow curve of an already flowing material. For thixotropic materials, the static value is typically larger because the structure has had time to rebuild. Results also depend on the measurement time scale, so some authors call any measured value an "apparent yield stress".

| Method | Procedure | Result | Pitfalls |
| --- | --- | --- | --- |
| Descending flow curve + HB fit | Fit $\tau$ versus $\dot\gamma$ from high to low rate | Dynamic yield stress | Depends on the shear-rate range and model |
| Stress ramp or creep | Increase stress slowly and watch strain or viscosity | Static yield stress, viscosity bifurcation | Slow, sensitive to history |
| Amplitude sweep | Read limit of linearity or crossover | Oscillatory yield stress | Definition-dependent, frequency-dependent |
| Startup at constant shear rate | Apply a low steady rate and read the stress peak | Static yield stress | Slip and edge effects |
| Vane torque test | Rotate a vane slowly in the sample, record peak torque $T_m$ | Static yield stress | Needs a fixed geometry and low rotation speed |
| Squeeze flow, slump or inclined plane | Field-style deformation under gravity or load | Approximate yield stress | Model assumptions, less precise |

For a vane of diameter $D$ and height $H$ that yields a cylindrical surface, the yield stress follows from the peak torque $T_m$:

$$\tau_y=\frac{2T_m}{\pi D^{3}\left(\dfrac{H}{D}+\dfrac{1}{3}\right)}$$

The vane method largely avoids slip because the sample shears against itself.

### Thixotropy, Aging and Time-Dependent Behavior

**Thixotropy** is a reversible, time-dependent decrease in viscosity (or yield stress) under shear and its recovery when shear stops. It must be distinguished from other time effects:

- **Viscoelasticity** is a time-dependent response that does not require structural change.
- **Aging** in soft glassy materials is a slow structural evolution at rest, such as a $G'$ that rises roughly with the logarithm of time.
- **Rejuvenation** is the erasure of aging history by strong shear.
- **Irreversible degradation** is permanent breakdown, such as polymer chain scission or particle fracture.

**Structure-parameter model**

A minimal kinetic model describes the internal structure with a parameter $\lambda\in[0,1]$ (1 for fully built, 0 for fully broken):

$$\frac{d\lambda}{dt}=k_b(1-\lambda)-k_d\dot\gamma\lambda$$

where $k_b$ is a buildup rate and $k_d$ a breakdown coefficient. The steady state under shear is $\lambda_{ss}=\dfrac{k_b}{k_b+k_d\dot\gamma}$. The structure relaxes toward it exponentially with time constant $\theta=\dfrac{1}{k_b+k_d\dot\gamma}$. At rest ($\dot\gamma=0$) the recovery time constant is $1/k_b$ and $\lambda_{ss}=1$. Starting from $\lambda_0$, the time to reach a target level $\lambda_t$ at rest is:

$$t=-\frac{1}{k_b}\ln\!\left(\frac{1-\lambda_t}{1-\lambda_0}\right)$$

The yield stress and viscosity are then coupled to $\lambda$ (for example $\tau_y=\lambda\tau_{y0}$). This is a simplified phenomenological model. Real materials can show multiple time scales [Inference].

**Tests for thixotropy**

- **Three-interval thixotropy test (3ITT):** rest (low strain or rate), then a high shear interval, then rest again, tracking the recovery of $G'$ or viscosity in the third interval. The fraction recovered after a fixed time and the time to 80% or 95% recovery are the key outputs.
- **Hysteresis loop:** shear rate is ramped up then down. A loop area indicates thixotropy, but the area depends on ramp rate and history, so it is semi-quantitative.
- **Stress overshoot at startup:** the peak and decay shape reflect structure breakdown.
- **Oscillatory time sweep after pre-shear:** monitors $G'(t)$ recovery at small strain.

**Loading history.** Thixotropic and aging pastes remember how they were loaded. A standard protocol with a fixed pre-shear and rest time is essential for reproducibility.

### Temperature, Gelation and Chemistry

Viscosity often follows an Arrhenius-type dependence:

$$\eta(T)=\eta_{ref}\exp\!\left[\frac{E_a}{R_g}\left(\frac{1}{T}-\frac{1}{T_{ref}}\right)\right]$$

where $E_a$ is an activation energy. Thermoreversible gels such as gelatin (gels on cooling) and many micellar copolymer solutions (gel on warming) show a sharp change of $G'$ near a transition temperature that can be located with a temperature sweep. Thermally or UV-cured inks show a time- or dose-dependent $G'$ rise as crosslinks form. A time sweep with the curing stimulus applied monitors the gel point and final modulus. Evaporation of solvent raises the effective solids fraction and stiffens the paste, so solvent traps or humidity control are needed during testing.

### Measurement Geometries and Artifacts

| Geometry | Best for | Notes |
| --- | --- | --- |
| Cone-and-plate | Homogeneous shear, flow curves | Truncation gap must exceed the largest particle by a safe factor, limited to fine particles |
| Parallel plates | Adjustable gap, pastes with larger particles, easy loading | Shear rate varies radially, so a correction is needed for non-Newtonian samples |
| Concentric cylinders (Couette) | Low-viscosity or settling suspensions, evaporation control | Larger sample volume |
| Vane-in-cup | Yield stress and slip-prone pastes | Complex flow field |
| Capillary or ram rheometer | High shear rates and process-relevant pressure-driven flow | Needs entrance-loss and slip corrections |

**Parallel-plate corrections.** For plates of radius $R$ and gap $h$ rotating at angular speed $\Omega$, the edge shear rate is $\dot\gamma_R=\Omega R/h$. For non-Newtonian samples, the edge stress from the measured torque $T$ is:

$$\tau_R=\frac{T}{2\pi R^{3}}\left(3+\frac{d\ln T}{d\ln\dot\gamma_R}\right)$$

**Capillary corrections.** For a capillary of radius $R$ and length $L$ with flow rate $Q$, the apparent shear rate is $\dot\gamma_a=4Q/(\pi R^3)$. The Bagley correction separates entrance loss from the fully developed pressure drop:

$$\Delta P=\Delta P_{ent}+2\tau_w\frac{L}{R}$$

by plotting $\Delta P$ against $L/R$ at fixed $\dot\gamma_a$ for several capillary lengths. The intercept gives $\Delta P_{ent}$ and the slope gives $2\tau_w$. The Rabinowitsch correction then gives the true wall shear rate:

$$\dot\gamma_w=\frac{3n'+1}{4n'}\,\dot\gamma_a,\qquad n'=\frac{d\ln\tau_w}{d\ln\dot\gamma_a}$$

**Wall slip.** Pastes often develop a thin lubricating layer of solvent or low-particle-concentration fluid at smooth walls, so the sample slides instead of shearing. Slip lowers measured stress, causes gap-dependent results and produces apparent yield-stress plateaus. In parallel plates with slip at both surfaces, the apparent rate is $\dot\gamma_a=\dot\gamma+2v_s/h$, where $v_s$ is the slip velocity. In capillary flow, Mooney's analysis gives $\dot\gamma_a=\dot\gamma_{true}+4v_s/R$ at fixed wall stress. Plotting apparent shear rate against $1/h$ (or $1/R$) at constant stress gives a straight line whose slope yields $v_s$. Remedies are serrated, sandblasted or cross-hatched surfaces, adhesive sandpaper, and vane geometries.

**Other artifacts**

- **Shear banding:** coexisting flowing and non-flowing bands have been reported in many yield-stress fluids at low rates, so a measured "steady" stress below a critical shear rate may not describe homogeneous flow.
- **Edge fracture, sample ejection and inertia:** at high rates, the sample can be expelled or fractured, giving a false stress drop.
- **Evaporation and skinning:** raise the modulus over time. Use a solvent trap or humid chamber.
- **Sedimentation and migration:** change local solids fraction in low-yield-stress or large-particle suspensions.
- **Particle size versus gap:** a gap of at least roughly ten particle diameters is a common guideline [Unverified].
- **Instrument limits:** very low torque, very high modulus (compliance of the geometry) and inertia at high frequency restrict the valid range.
- **Temperature:** viscous heating at high rates and thermal gradients distort data.

### Linking Rheology to Extrusion and Deposition

An extrusion process exposes the material to a sequence of very different deformations. Each stage is controlled by a different rheological property.

| Stage | Typical deformation | Governing property |
| --- | --- | --- |
| Storage and loading | Near-zero shear, long times | Static yield stress, sedimentation stability, aging |
| Flow in the barrel and nozzle | High shear rate, pressure-driven flow | Flow curve ($\tau_y$, $K$, $n$), wall slip, pressure dependence |
| Deposition and rest | Shear stops abruptly | Thixotropic recovery time, $G'$ rebuild |
| Self-support | Static load from its own weight | $G'$, $\tau_y$ |
| Fusion between layers | Slow flow driven by surface tension | Low-stress viscosity, surface tension |

**Nozzle flow.** In a round tube of radius $R$ and length $L$, the wall stress is $\tau_w=\Delta P\,R/(2L)$. Flow of a yield-stress material starts only when $\tau_w>\tau_y$, so the minimum tube pressure is $\Delta P_{min}=2L\tau_y/R$. The central region where $\tau<\tau_y$ moves as an unyielded plug of radius $r_p=R\tau_y/\tau_w$. For a power-law fluid, the wall shear rate is $\dot\gamma_w=\dfrac{3n+1}{4n}\dfrac{4Q}{\pi R^3}$, and for an HB fluid it is $\dot\gamma_w=\left(\dfrac{\tau_w-\tau_y}{K}\right)^{1/n}$. Fine nozzles can reach shear rates of several thousand reciprocal seconds or more, so flow curves should be measured to cover the process range [Unverified for any specific nozzle].

**Dimensionless groups**

- The **Bingham number** $Bn=\dfrac{\tau_y}{K\dot\gamma^{\,n}}$ compares yield to viscous stress at a characteristic rate. A large $Bn$ means plug-dominated flow.
- The **Deborah number** $De=\lambda_r/t_p$ compares the material relaxation time $\lambda_r$ to the process time $t_p$, and the **Weissenberg number** $Wi=\lambda_r\dot\gamma$ compares elastic to viscous stress in flow. Large values signal elastic effects such as die swell.
- The **yield–gravity ratio** $\tau_y/(\rho g H)$ compares yield stress to the hydrostatic stress of a structure of height $H$. A value below roughly 1 means the structure risks collapse.
- The **capillary stress scale** $\sigma/R_f$, where $\sigma$ is surface tension and $R_f$ a filament radius, indicates whether surface tension can round or coalesce features.

**Shape retention.** A column of ink height $H$ loads its base with about $\rho g H$. A simple idealized estimate with a von Mises criterion gives a self-supporting height of about $\sqrt{3}\,\tau_y/(\rho g)$. Real structures fail sooner because of rate effects, lateral spreading and finite recovery time, so apply a safety factor [Inference].

**Sedimentation.** A particle of radius $a$ and density contrast $\Delta\rho$ in a Newtonian liquid settles at the Stokes velocity $v_{St}=\dfrac{2\Delta\rho g a^2}{9\eta}$. A yield-stress medium can arrest settling entirely when the yield stress exceeds roughly $0.14\,\Delta\rho\,g\,a$ [Unverified: derived for a sphere in an unbounded Bingham fluid, and it varies with model and boundaries].

**Pressure-driven phase separation.** In pressure-driven paste flow, the liquid phase can migrate faster than the particle network, so the paste dewaters, stiffens and can jam. Shear rheometry in a rheometer does not capture this. Capillary or ram-extrusion tests are the appropriate check.

### Characterization Workflow

```mermaid
flowchart TD
    A["Prepare ink: disperse, degas, record batch and age"] --> B["Load sample, trim, apply solvent trap"]
    B --> C["Standard pre-shear then fixed rest time"]
    C --> D["Time sweep: monitor G-prime recovery to a plateau"]
    D --> E["Amplitude sweep: plateau, limit of linearity, crossover"]
    E --> F["Frequency sweep inside the linear region"]
    F --> G["Three-interval thixotropy test at process-relevant shear"]
    G --> H["Descending flow curve: fit Herschel-Bulkley"]
    H --> I{"Slip or gap dependence suspected?"}
    I -- "Yes" --> J["Repeat with rough surfaces or vane, test several gaps"]
    I -- "No" --> K["Compare static yield methods: vane, startup, amplitude"]
    J --> K
    K --> L["Capillary or ram test for pressure-driven flow and dewatering"]
    L --> M["Correlate with print or process tests"]
```

```mermaid
flowchart TD
    A["Linear region at rest"] --> B{"G-prime greater than G-double-prime?"}
    B -- "No" --> C["Viscoelastic liquid: no yield stress, fluid-like"]
    B -- "Yes" --> D{"G-prime nearly independent of frequency?"}
    D -- "No" --> E["Entangled or weakly structured solid-like system"]
    D -- "Yes" --> F["Gel or jammed paste with yield stress"]
    F --> G{"Recovery after high shear fast?"}
    G -- "Yes" --> H["Good shape retention in extrusion processes"]
    G -- "No" --> I["Slow recovery: slumping risk, reformulate or add cure"]
```

**Standardized test protocol**

1. Record composition, batch, age, temperature and storage.
2. Load the sample without trapping air. Trim excess and apply a solvent trap.
3. Equilibrate to the test temperature.
4. Apply a defined pre-shear (rate and duration) and a defined rest time before each test.
5. Run a time sweep at small strain to confirm the structure has stabilized.
6. Run the amplitude sweep (commonly at 1 Hz or 1 rad/s), then a frequency sweep inside the LVR.
7. Run the thixotropy test at a shear rate representative of the process.
8. Run a descending flow curve, from high to low shear rate, allowing time to approach steady state at each point.
9. Repeat a subset with a rough geometry or vane to detect slip.
10. Replicate with fresh samples. Do not reuse a sample after yielding.

### Worked Example

**Example**

An illustrative paste is characterized by (1) a synthetic flow curve built from $\tau_y=150$ Pa, $K=40$ Pa·s$^n$, $n=0.4$ with $\pm2\%$ scatter, (2) an illustrative amplitude sweep, and (3) a structure-parameter model with $k_b=0.05$ s$^{-1}$, $k_d=0.002$ and $\tau_{y0}=180$ Pa. The code fits the HB model by scanning the yield stress and doing a log-log regression for $K$ and $n$, finds the crossover and limit of linearity from the sweep, and evaluates thixotropic recovery.

```python
import math


# ---------- 1. Herschel-Bulkley fit of a flow curve ----------
def hb_stress(gd, ty, K, n):
    return ty + K * gd**n


def fit_hb(gd, tau, step=0.1):
    """Scan the yield stress; for each trial do a log-log regression of (tau - ty)
    versus shear rate to obtain n and K; keep the trial with the smallest
    relative error in stress."""
    best = None
    ty = 0.0
    ty_max = 0.98 * min(tau)
    while ty <= ty_max:
        x = [math.log(g) for g in gd]
        y = [math.log(t - ty) for t in tau]
        mx, my = sum(x) / len(x), sum(y) / len(y)
        sxx = sum((a - mx) ** 2 for a in x)
        sxy = sum((a - mx) * (b - my) for a, b in zip(x, y))
        n = sxy / sxx
        K = math.exp(my - n * mx)
        err = sum(((hb_stress(g, ty, K, n) - t) / t) ** 2 for g, t in zip(gd, tau))
        if best is None or err < best[0]:
            best = (err, ty, K, n)
        ty += step
    return best


# ---------- 2. Yield point from an amplitude sweep ----------
def crossover(strain, Gp, Gpp):
    """Log-log interpolation of the G' = G'' crossover (strain in %)."""
    for i in range(len(strain) - 1):
        d0 = math.log(Gp[i] / Gpp[i])
        d1 = math.log(Gp[i + 1] / Gpp[i + 1])
        if d0 > 0 >= d1:
            f = d0 / (d0 - d1)
            ls = math.log(strain[i]) + f * (math.log(strain[i + 1]) - math.log(strain[i]))
            lg = math.log(Gp[i]) + f * (math.log(Gp[i + 1]) - math.log(Gp[i]))
            return math.exp(ls), math.exp(lg)
    return None


def limit_of_linearity(strain, Gp, drop=0.05):
    """First strain (%) at which G' has fallen by `drop` below the plateau G'_0."""
    G0 = Gp[0]
    for i in range(1, len(strain)):
        if Gp[i] < (1 - drop) * G0:
            f = (Gp[i - 1] - (1 - drop) * G0) / (Gp[i - 1] - Gp[i])
            ls = math.log(strain[i - 1]) + f * (math.log(strain[i]) - math.log(strain[i - 1]))
            return math.exp(ls)
    return None


# ---------- 3. Thixotropic structure-parameter model ----------
def lam_step(lam0, gd, kb, kd, t):
    """Analytic solution of dlam/dt = kb(1-lam) - kd*gd*lam over time t."""
    k = kb + kd * gd
    lam_ss = kb / k
    return lam_ss + (lam0 - lam_ss) * math.exp(-k * t)


def recovery_time(lam0, target, kb):
    """Time at rest to reach structure level `target` starting from lam0."""
    return -math.log((1 - target) / (1 - lam0)) / kb


if __name__ == "__main__":
    # synthetic flow curve: ty = 150 Pa, K = 40 Pa s^n, n = 0.4, with +/-2 % scatter
    gd = [0.1, 0.3, 1, 3, 10, 30, 100, 300, 1000]
    scat = [1.02, 0.985, 1.01, 0.98, 1.015, 0.99, 1.01, 0.985, 1.005]
    tau = [hb_stress(g, 150, 40, 0.4) * s for g, s in zip(gd, scat)]
    err, ty, K, n = fit_hb(gd, tau)
    print("-- Herschel-Bulkley fit --")
    print("true     : ty=150.0 Pa, K=40.00, n=0.400")
    print("fitted   : ty=%.1f Pa, K=%.2f, n=%.3f" % (ty, K, n))
    for g in (0.1, 100):
        print("eta_app(%.1f 1/s) = %.1f Pa s" % (g, ty / g + K * g ** (n - 1)))

    # amplitude sweep (illustrative data)
    strain = [0.01, 0.03, 0.1, 0.3, 1, 3, 10, 30, 100]          # %
    Gp = [20000, 19900, 19600, 18500, 14000, 5200, 900, 120, 25]  # Pa
    Gpp = [1800, 1800, 1850, 2100, 2800, 3300, 1900, 500, 100]    # Pa
    sc, Gc = crossover(strain, Gp, Gpp)
    Gstar = math.sqrt(2) * Gc
    print("\n-- Amplitude sweep --")
    print("plateau G'_0           : %.0f Pa" % Gp[0])
    print("limit of linearity (5%%): %.2f %% strain" % limit_of_linearity(strain, Gp))
    print("crossover strain       : %.2f %%" % sc)
    print("G' = G'' at crossover  : %.0f Pa" % Gc)
    print("crossover stress       : %.0f Pa" % (Gstar * sc / 100))
    print("tan(delta) at rest     : %.3f" % (Gpp[0] / Gp[0]))

    # thixotropy: rest -> shear -> rest
    kb, kd, ty0 = 0.05, 0.002, 180.0
    lam = 1.0
    lam = lam_step(lam, 100.0, kb, kd, 60.0)
    print("\n-- Structure-parameter model --")
    print("rest time constant 1/kb : %.1f s" % (1 / kb))
    print("lambda after 60 s at 100 1/s: %.3f  (yield stress %.0f Pa)" % (lam, ty0 * lam))
    for target in (0.8, 0.95):
        print("time to reach %.0f%% structure at rest: %.1f s" % (target * 100, recovery_time(lam, target, kb)))
    for t in (5, 10, 20, 40, 60):
        l = lam_step(lam, 0.0, kb, kd, t)
        print("  t=%2d s  lambda=%.3f  yield stress=%.0f Pa" % (t, l, ty0 * l))

    # Krieger-Dougherty relative viscosity
    for phi in (0.30, 0.45, 0.55):
        eta_r = (1 - phi / 0.64) ** (-2.5 * 0.64)
        print("phi=%.2f  eta_r=%.1f" % (phi, eta_r))
```

**Output**

```text
-- Herschel-Bulkley fit --
true     : ty=150.0 Pa, K=40.00, n=0.400
fitted   : ty=152.3 Pa, K=38.01, n=0.407
eta_app(0.1 1/s) = 1672.0 Pa s
eta_app(100.0 1/s) = 4.0 Pa s

-- Amplitude sweep --
plateau G'_0           : 20000 Pa
limit of linearity (5%): 0.18 % strain
crossover strain       : 4.73 %
G' = G'' at crossover  : 2678 Pa
crossover stress       : 179 Pa
tan(delta) at rest     : 0.090

-- Structure-parameter model --
rest time constant 1/kb : 20.0 s
lambda after 60 s at 100 1/s: 0.200  (yield stress 36 Pa)
time to reach 80% structure at rest: 27.7 s
time to reach 95% structure at rest: 55.5 s
  t= 5 s  lambda=0.377  yield stress=68 Pa
  t=10 s  lambda=0.515  yield stress=93 Pa
  t=20 s  lambda=0.706  yield stress=127 Pa
  t=40 s  lambda=0.892  yield stress=161 Pa
  t=60 s  lambda=0.960  yield stress=173 Pa
phi=0.30  eta_r=2.8
phi=0.45  eta_r=7.0
phi=0.55  eta_r=23.1
```

**Interpretation**

- The fit recovers the true parameters within a few percent despite the added scatter. The apparent viscosity falls from about 1670 Pa·s at 0.1 s$^{-1}$ to about 4 Pa·s at 100 s$^{-1}$, a drop of more than two orders of magnitude, which is the shear-thinning behavior that makes extrusion possible.
- The two yield definitions disagree. The HB flow-curve value is about 152 Pa and the amplitude-sweep crossover stress is about 179 Pa. This is expected, because each method probes a different state of the structure. The linear limit (0.18% strain) occurs far below the crossover (4.7%), so structural damage starts long before the material flows.
- At rest, $\tan\delta\approx0.09$ and $G'_0=20$ kPa indicate a strongly solid-like gel.
- Under 100 s$^{-1}$ the structure parameter drops to about 0.2 within a minute. After shear stops, recovery to 80% takes about 28 s and to 95% about 56 s. If this ink were deposited in layers faster than this, the lower layers would still be partly broken when loaded and could slump. Reformulating for a shorter recovery time or adding a fast solidification step would address this.
- The Krieger–Dougherty values show how steeply viscosity rises with solids loading: moving from $\phi=0.30$ to $0.55$ raises the relative viscosity roughly eightfold.
- All data are synthetic or illustrative. Real inks need measurement on the actual batch, and the structure-parameter model is a simplified description.

### Troubleshooting Rheological Data and Formulations

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Yield stress scatters between runs | Different loading history, evaporation, aging | Standardize pre-shear and rest, use a solvent trap, record sample age |
| Stress plateau at low rates, gap-dependent results | Wall slip | Use rough surfaces or a vane, test several gaps |
| Stress drops suddenly at high rates | Edge fracture, sample ejection, inertia | Limit the rate range, use a cup-and-bob or capillary instead |
| $G'$ keeps rising during a test | Aging, drying, gelation or curing | Time sweep first, control solvent loss and temperature |
| Steady state not reached | Thixotropy | Hold each point for several relaxation times, or report time-dependent values |
| Rheometer data disagree with extrusion behavior | Slip, higher shear rates, pressure-dependent flow, liquid migration | Add capillary or ram-extrusion tests |
| Low $G'$ and noisy data | Poor dispersion, agglomerates | Improve mixing and deagglomeration, filter |
| Viscosity too high at needed solids loading | Poor dispersant selection or dose | Optimize dispersant, broaden particle size distribution |
| Yield stress too low for shape retention | Insufficient network | Increase solids, add a modifier, adjust pH or ionic strength |

### Heuristic Starting Ranges

[Unverified] These are generic starting points for self-supporting extrusion inks. Validate them for each material and process.

| Parameter | Starting heuristic |
| --- | --- |
| Yield stress | $10^{2}$–$10^{4}$ Pa, higher for taller or larger-span structures |
| Plateau modulus $G'_0$ | $10^{3}$–$10^{6}$ Pa |
| $\tan\delta$ at rest | below about 0.1–0.3 |
| Limit of linearity | roughly 0.01–1% strain |
| Flow index $n$ | about 0.2–0.5 for strongly shear-thinning pastes |
| Recovery after shear | most of the structure rebuilt within seconds to tens of seconds |
| Shear-rate range to measure | $10^{-3}$–$10^{3}$ s$^{-1}$, higher for fine nozzles |
| Measurement gap | at least about 10 times the largest particle |

### Pre-Flight Checklist

- Ink degassed, homogeneous and logged with batch and age.
- Geometry chosen for the particle size and slip tendency, with roughened surfaces or a vane when needed.
- Solvent trap or humidity control in place.
- Pre-shear and rest protocol fixed and applied identically to every sample.
- Amplitude sweep, frequency sweep, thixotropy test and descending flow curve completed.
- Static and dynamic yield stress both reported, with the method named.
- Slip checked with a rough surface or multiple gaps.
- Capillary or ram data collected where pressure-driven phase separation is a risk.
- Rheological targets linked to a print or process test.
- Powders, solvents and uncured resins handled per the safety data sheet, and the rheometer cleaned before reuse.

**Conclusion**

Rheology of pastes, gels and inks is the discipline of connecting microstructure to flow and shape retention. Yield stress, shear thinning, viscoelasticity and thixotropy each govern a different stage of an extrusion process. Reliable characterization depends on a standardized protocol, awareness of slip and other artifacts, and an explicit statement of which yield-stress definition was used. Combining oscillatory, steady-shear and time-dependent tests with capillary measurements gives a model of the ink that can be correlated with print behavior and used to guide formulation.

**Related Topics**

- Direct ink writing process parameters and nozzle hydraulics
- Colloidal stability, DLVO theory and dispersant selection
- Hydrogel and bioink rheology
- Ceramic and metal paste formulation, debinding and sintering
- Large-amplitude oscillatory shear analysis
- Capillary and ram extrusion rheometry
- Support-bath and granular microgel rheology
- Cementitious and food printing rheology
- Rheology of curing and gelling systems
- Computational modeling of yield-stress fluid flow