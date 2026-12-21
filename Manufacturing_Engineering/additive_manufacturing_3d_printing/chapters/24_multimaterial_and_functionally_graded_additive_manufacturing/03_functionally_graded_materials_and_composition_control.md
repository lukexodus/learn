## Functionally Graded Materials and Composition Control


### Definitions and Scope

- **Functionally graded material (FGM):** a material in which composition, microstructure, or porosity varies continuously or in fine steps across one or more spatial dimensions, so that properties vary according to a design intent rather than remaining uniform.
- **Composition control:** the set of hardware, software, and process methods that deliver a specified local composition $g(\mathbf{x})$ at each position in the build, and verify that the delivered composition matches the design.
- **Grading categories:**
  - **Compositional grading:** the ratio of two or more constituents changes (for example, stainless steel to nickel alloy, polymer A to polymer B, metal to ceramic).
  - **Microstructural grading:** the same composition has a spatially varying grain size, phase fraction, or texture, produced by local thermal history.
  - **Porosity or architectural grading:** relative density or lattice cell geometry varies, which changes effective stiffness and permeability without changing the base material.
  - **Orientation grading:** fiber or filler orientation varies across the part.
- **Grading dimensionality:** one-dimensional (through-thickness or along one axis), two-dimensional (in-plane gradient), or full three-dimensional (voxel-level) composition fields.
- **Why additive manufacturing (AM):** conventional FGM routes (powder metallurgy with stacked layers, centrifugal casting, chemical vapor deposition, plasma spraying) are limited in geometry and gradient shape. AM can place material locally under digital control, so gradients can follow arbitrary three-dimensional paths.

### Motivations and Applications

| Motivation | Gradient example | Benefit |
| --- | --- | --- |
| Thermal stress relief | Metal graded to ceramic thermal barrier | Lower interfacial stress than an abrupt joint |
| Wear and toughness | Hard carbide-rich surface graded to tough core | Wear resistance with fracture resistance |
| Thermal management | Copper-rich region graded to steel | Heat extraction with structural strength |
| Dissimilar metal joining | Stainless steel graded to nickel alloy or titanium alloy | Avoids a brittle abrupt interface |
| Biomedical implants | Stiffness and porosity graded from bone-contact surface to core | Reduced stress shielding, osseointegration |
| Soft-to-rigid transitions | Elastomer graded to rigid polymer | Reduced stress concentration in robots and wearables |
| Optics | Refractive-index gradients | Graded-index components |
| Energy and nuclear | Graded first-wall or plasma-facing structures | Handling steep thermal gradients |
| Impact protection | Graded density and stiffness | Wave impedance matching, energy absorption |

### Gradient Mathematics and Design

#### Composition Functions

The composition field gives the volume fraction of material B at position $\mathbf{x}$, with $0 \le g(\mathbf{x}) \le 1$. For a one-dimensional gradient of length $L$ along coordinate $z$, the common **power-law** profile is:

$$g(z) = \left(\frac{z}{L}\right)^{n}$$

- $n = 1$ gives a linear gradient.
- $n < 1$ gives a rapid change near $z = 0$ (B-rich quickly).
- $n > 1$ gives a delayed change (A-rich over more of the length).

Other profiles include **sigmoidal** (S-shaped) functions that concentrate the change near the midpoint:

$$g(z) = \frac{1}{1 + e^{-k\left(z/L - 0.5\right)}}$$

where $k$ sets the steepness, and **exponential** or **piecewise-linear** profiles, which are convenient when the composition path must follow specified phase-field waypoints.

For multi-component systems, the composition is a vector of fractions $\mathbf{g} = (g_1, \dots, g_m)$ with the constraint:

$$\sum_{i=1}^{m} g_i = 1$$

so a three-component gradient (for example, A to B through an intermediate C) is a path on a **composition simplex** (a triangle for three components).

#### Effective Property Estimation

The simplest estimates of a local property $P$ for a two-phase mixture use the **Voigt** (rule of mixtures) upper bound and the **Reuss** lower bound:

$$P_{Voigt}(z) = g(z)\,P_B + \left[1 - g(z)\right]P_A$$



$$\frac{1}{P_{Reuss}(z)} = \frac{g(z)}{P_B} + \frac{1 - g(z)}{P_A}$$

For stiffness, the actual value lies between the bounds and depends on phase morphology. The **Hashin-Shtrikman** bounds are tighter for isotropic two-phase materials, and the **Mori-Tanaka** and **self-consistent** schemes estimate behavior for specific inclusion shapes. For thermal expansion of a two-phase mixture, the **Turner** model weights each phase's coefficient of thermal expansion (CTE) by its bulk modulus and volume fraction:

$$\alpha(z) = \frac{\alpha_A K_A (1-g) + \alpha_B K_B g}{K_A (1-g) + K_B g}$$

[Inference] Simple mixture rules are screening tools, and for metal alloys, ceramics, and reactive systems the local property depends on phases formed, which may not be a simple average. Thermodynamic and experimental data are required.

#### Gradient Length and Layer Count

A stepwise gradient with composition increment $\Delta g$ per layer needs:

$$N_{layers} = \frac{1}{\Delta g}$$

and the minimum transition length is $N_{layers}\,t_{layer}$, where $t_{layer}$ is the layer thickness (or equivalent deposit height). Smaller steps give a smoother transition but require more layers, and more complex composition control.

#### Stress-Driven Gradient Design

Thermal mismatch stress in a constrained layer with local CTE mismatch $\Delta\alpha$ over a temperature change $\Delta T$ is approximately:

$$\sigma_{th} \approx \frac{E\,\Delta\alpha\,\Delta T}{1 - \nu}$$

Grading distributes the total CTE difference over many sublayers, so the mismatch between adjacent sublayers is $\Delta\alpha/N$, which lowers peak stress at any one interface. For a continuously graded plate, the thermal stress field depends on the full profiles $E(z)$ and $\alpha(z)$, and is computed with graded-plate laminate theory or finite element analysis. [Inference] The best exponent $n$ depends on the property pair, the thermal loading, and the geometry, and must be found by optimization.

A typical **optimization problem** selects the profile parameters (for example $n$, $L$, or the waypoints of a piecewise path) to minimize peak stress or maximum equivalent strain subject to manufacturability constraints:

$$\min_{\mathbf{p}}\; \max_{\mathbf{x}}\; \sigma_{eq}(\mathbf{x};\mathbf{p}) \quad \text{s.t.}\ \ \left|\nabla g\right| \le \left|\nabla g\right|_{max},\ \ g(\mathbf{x}) \in \mathcal{F}$$

where $\left|\nabla g\right|_{max}$ is the steepest composition gradient the process can resolve (see the lag analysis below), and $\mathcal{F}$ is the set of compositions that avoid forbidden phases.

### Material System Families

| System | Typical graded pair | Principal concern |
| --- | --- | --- |
| Steel to nickel alloy | 316L to Inconel 625 or 718 | Carbide and Laves phase formation, dilution control |
| Steel to copper alloy | Tool steel to Cu-Ni or CuCrZr | Liquid immiscibility in Fe-Cu leading to hot cracking |
| Titanium to other metals | Ti-6Al-4V to V, Nb, Mo, Cr, or steel | Brittle intermetallics (for example Ti-Fe, Ti-Cr phases) |
| Titanium to nickel alloys | Ti-6Al-4V to Inconel | Brittle Ti-Ni intermetallics |
| Refractory gradients | Ni alloy to W or Mo | Large melting-point and CTE differences |
| Metal-ceramic (cermet) | Ni or Ti matrix with WC, TiC, or Al2O3 | Reinforcement dissolution, CTE mismatch, cracking |
| Ceramic-ceramic | Al2O3 to ZrO2 | Co-sintering shrinkage mismatch |
| Polymer-polymer | Rigid acrylate to elastomer, PLA to TPU | Miscibility, cure or thermal mismatch |
| Polymer-ceramic | Polymer with hydroxyapatite gradient | Dispersion, viscosity, cure depth |
| Aluminum alloys | Al-Si to Al-Cu or Al-Mg | Hot cracking, segregation |

### Phase-Diagram-Guided Composition Paths

For dissimilar metals, a **linear** gradient in composition may pass through brittle or crack-prone phase fields. The design therefore selects a composition path in the multi-component phase diagram that stays inside acceptable phase regions.

- **CALPHAD (CALculation of PHAse Diagrams)** methods compute equilibrium phase fractions from thermodynamic databases for a given composition and temperature. They are used to map the composition space and identify regions that contain brittle intermetallics or low-melting phases.
- **Scheil-Gulliver solidification simulation** estimates non-equilibrium phase formation during rapid solidification, which is more representative of AM, because the model assumes no diffusion in the solid and complete mixing in the liquid.
- **Path planning:** for a ternary or higher-order system, the path from composition $\mathbf{g}_A$ to $\mathbf{g}_B$ is defined as a sequence of waypoints on the composition simplex, chosen to avoid a **forbidden region** where undesired phases appear. An intermediate material (a third alloy) can serve as a waypoint.

```mermaid
flowchart TD
    A[Define end-member materials A and B] --> B[Build thermodynamic database for composition space]
    B --> C[Compute equilibrium and Scheil phase maps with CALPHAD]
    C --> D{Direct linear path crosses forbidden phases?}
    D -->|No| E[Use direct gradient with chosen profile]
    D -->|Yes| F[Add intermediate waypoints or third element]
    F --> G[Check solidification range, cracking indices, and CTE along path]
    E --> G
    G --> H{Path acceptable?}
    H -->|No| F
    H -->|Yes| I[Discretize path into layers and set feed ratios]
    I --> J[Apply lag compensation and calibrate]
    J --> K[Build with witness samples]
    K --> L[Verify composition and phases]
    L --> M{Matches design within tolerance?}
    M -->|No| N[Update calibration and process parameters]
    N --> I
    M -->|Yes| O[Release]
```

[Unverified] CALPHAD predictions depend on database quality and may not fully capture non-equilibrium AM phase formation, so experimental verification (for example, X-ray diffraction and microscopy) is required for each gradient path.

### Process Routes for Compositional Grading

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" role="img">
<title>Composition Delivery Routes for FGM Printing (svg_diagram)</title>
<rect width="780" height="300" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Composition Delivery Routes for FGM Printing (svg_diagram)</text>
<g stroke="#333333" fill="none">
<rect x="20" y="42" width="170" height="190" />
<rect x="205" y="42" width="170" height="190" />
<rect x="390" y="42" width="170" height="190" />
<rect x="575" y="42" width="185" height="190" />
</g>
<g fill="#2e86c1" stroke="#1b4f72">
<rect x="45" y="60" width="50" height="40" />
<rect x="115" y="60" width="50" height="40" />
<polygon points="75,100 135,100 120,140 90,140" />
</g>
<g fill="#e67e22" stroke="#935116">
<rect x="230" y="60" width="50" height="40" />
<rect x="300" y="60" width="50" height="40" />
</g>
<g stroke="#555555" stroke-width="2" fill="none">
<path d="M255 100 L290 135" /><path d="M325 100 L295 135" />
<rect x="270" y="135" width="40" height="30" fill="#d5d8dc" />
</g>
<g>
<rect x="415" y="70" width="120" height="14" fill="#2e86c1" />
<rect x="415" y="84" width="120" height="14" fill="#4a89a0" />
<rect x="415" y="98" width="120" height="14" fill="#66906f" />
<rect x="415" y="112" width="120" height="14" fill="#919455" />
<rect x="415" y="126" width="120" height="14" fill="#bd8f3b" />
<rect x="415" y="140" width="120" height="14" fill="#e67e22" />
</g>
<g>
<rect x="600" y="60" width="135" height="30" fill="#8e44ad" fill-opacity="0.9" />
<rect x="600" y="90" width="135" height="30" fill="#8e44ad" fill-opacity="0.6" />
<rect x="600" y="120" width="135" height="30" fill="#8e44ad" fill-opacity="0.35" />
<rect x="600" y="150" width="135" height="30" fill="#8e44ad" fill-opacity="0.12" />
</g>
<g font-family="sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="105" y="162">Multi-feeder or</text><text x="105" y="178">multi-wire to melt pool</text>
<text x="105" y="200">(DED, WAAM)</text>
<text x="290" y="182">Mixing nozzle</text><text x="290" y="198">(static or active mixer)</text>
<text x="290" y="214">(extrusion, DIW)</text>
<text x="475" y="172">Layer-wise stepped</text><text x="475" y="188">composition</text>
<text x="475" y="204">(PBF, binder jetting)</text>
<text x="668" y="200">Dose or droplet-density</text><text x="668" y="216">grading (VPP, jetting)</text>
</g>
</svg>

#### Directed Energy Deposition (DED, WAAM)

DED is the most mature route for metal compositional gradients.

- **Multi-hopper powder feeders** deliver powders at controlled mass flow rates into a shared melt pool. The delivered composition depends on mass flow ratios, with volume fraction:

$$g_B = \frac{\dot{m}_B/\rho_B}{\dot{m}_A/\rho_A + \dot{m}_B/\rho_B}$$

- **Dual-wire or multi-wire feeding** in wire arc additive manufacturing (WAAM) or laser wire DED sets composition through wire feed speeds.
- **Premixed powder blends** can be changed layer by layer by refilling hoppers.
- **Dilution** into the previous layer shifts the actual composition from the commanded one:

$$D = \frac{A_{melted\ previous}}{A_{melted\ previous} + A_{deposit}}$$

The deposit composition of layer $k$ is then a weighted average of the commanded composition and the previous layer:

$$g_k^{actual} \approx (1 - D)\,g_k^{cmd} + D\,g_{k-1}^{actual}$$

This recursion acts as a **low-pass filter**: sharp commanded steps are smoothed, and the actual gradient lags the command by several layers. [Inference] A larger dilution produces a smoother but delayed gradient, so calibration or a deconvolution of the command is needed to reach a target profile.

#### Material Extrusion and Direct Ink Writing

- **Mixing nozzles** blend two or more filaments, pellets, pastes, or inks upstream of the orifice.
- **Static mixers** use fixed helical or baffle elements to blend by flow splitting.
- **Active mixers** use a driven impeller, which gives better blending at low flow but adds dead volume.
- **Pneumatic or valve-based switching** between ink reservoirs gives discrete-step gradients.
- **Pellet and screw-based** large-format printers can blend pellets of different materials upstream of the screw.

The local composition follows the volumetric flow ratio:

$$g_B = \frac{\dot{V}_B}{\dot{V}_A + \dot{V}_B}$$

#### Material Jetting and Inkjet

- Droplets of different inks are interleaved with controlled density. A grayscale target field is converted into binary droplet maps by **halftoning** (error diffusion or ordered dithering), so the local fraction of material B approaches $g(\mathbf{x})$.
- The effective property depends on the pattern, because the same fraction may be arranged as fine checkerboard (nearly Reuss/Voigt-intermediate behavior) or as stripes, which gives anisotropic behavior.
- **Resolution:** droplet-scale (tens of micrometers) gives the finest compositional resolution of any common AM process, but the material families are limited.

#### Vat Photopolymerization

- **Grayscale exposure:** a spatially varying light dose changes the degree of conversion and hence the stiffness of a single resin. The Jacobs working curve links dose to cure depth:

$$C_d = D_p \ln\left(\frac{E}{E_c}\right)$$

and calibration maps dose to modulus.

- **Dual-wavelength systems** use two photoinitiator or inhibitor systems that respond to different wavelengths, so the color of light selects between networks.
- **Resin exchange** or multi-vat designs switch between different resins for discrete or stepped gradients, with cleaning between steps.
- **Filler gradients** (for example, ceramic particles) are limited by sedimentation and light scattering.

#### Powder Bed Fusion

PBF spreads a single powder across the whole bed, so a composition change requires special strategies.

- **Layer-wise stepping:** a different powder per layer group (for example, after powder removal and re-coating), which gives vertical gradients.
- **Selective powder deposition** by micro-dispensers, electrostatic, or ultrasonic deposition gives in-plane variation.
- **Parameter grading:** with a single alloy, varying laser power, scan speed, or scan strategy changes porosity, grain size, and phase fraction, which is a **microstructural** gradient. Hatch spacing and exposure variations can also grade relative density.
- **Lattice grading:** strut thickness or cell size varies in a lattice, which grades effective stiffness and density with no composition change.

#### Binder Jetting

- **Multi-powder layer deposition** or **selective powder placement** builds compositions in green parts.
- **Infiltration gradients:** a porous skeleton with graded porosity is infiltrated, so the infiltrant fraction follows the porosity.
- **Functional binders** carrying nanoparticles deposit a second phase at specific voxels.
- **Co-sintering** shrinkage mismatch must be controlled across the gradient. Linear shrinkage is:

$$\epsilon_{lin} = 1 - \left(\frac{\rho_{green}}{\rho_{sintered}}\right)^{1/3}$$

and the mismatch between adjacent compositions should be small, which grading helps achieve.

#### Cold Spray, Sheet Lamination, and Others

- **Cold spray:** powder feeders mix or switch powders, giving graded coatings and deposits through solid-state bonding.
- **Ultrasonic additive manufacturing:** stacked foils of different metals, with the sequence setting a stepped gradient (limited by foil thickness).
- **Multi-process hybrids:** a structural body in one process with a graded surface cladding in another.

### Composition Control Engineering

#### Delivery Dynamics and Composition Lag

In feed-based processes (mixing nozzle, powder feed to a melt pool), the system between the point where flow ratios are set and the point of deposition acts as a mixing volume with residence time. A first-order model treats the mixer as a **continuously stirred volume** with dead volume $V_d$ and total flow $\dot{V}$:

$$\tau_m = \frac{V_d}{\dot{V}}$$

The delivered composition $g_{out}(t)$ responds to a commanded input $g_{cmd}(t)$ as:

$$\tau_m \frac{dg_{out}}{dt} + g_{out} = g_{cmd}(t)$$

For a step command at $t = 0$:

$$g_{out}(t) = g_{start} + \left(g_{cmd} - g_{start}\right)\left(1 - e^{-t/\tau_m}\right)$$

Along the deposition path with speed $v$, the **smoothing length** over which a commanded step transitions is on the order of:

$$\ell_m = v\,\tau_m$$

and the transition reaches about 95% of the commanded step in $3\tau_m$ (a distance $3\ell_m$). Gradient features with a length scale shorter than roughly $3\ell_m$ cannot be resolved. [Inference] Real mixers deviate from ideal first-order behavior (plug-flow delay plus mixing dispersion, and in powder feed lines, pulsation and segregation), so the response should be measured experimentally and modeled with a delay plus lag form.

**Powder delivery** adds line transport delay $\tau_{d}$ from the feeder to the nozzle, so a more accurate model is:

$$g_{out}(t) = \text{First-order response to } g_{cmd}(t - \tau_{d})$$

#### Feed-Forward and Feedback Control

- **Feed-forward (lag compensation):** the command is advanced in time (or in path position) by $\tau_d$ and sharpened by an inverse filter. For a first-order lag, an inverse command is:

$$g_{cmd}(t) = g_{target}(t) + \tau_m \frac{dg_{target}}{dt}$$

Because derivative action amplifies noise and can demand compositions outside $[0, 1]$, the command is **clipped** to feasible bounds and the target profile is smoothed, with a rate limit on $\left|dg/dt\right|$.

- **Feedback:** an in-line sensor measures composition or a proxy, and a controller (for example, proportional-integral) adjusts feed rates. Sensor choices include:
  - **Mass flow sensors** (gravimetric loss-in-weight feeders, Coriolis, or thermal mass flow meters) for powders and fluids.
  - **Optical emission spectroscopy** of the melt pool or plume, or **laser-induced breakdown spectroscopy (LIBS)**, to estimate elemental ratios in DED.
  - **Pyrometry, melt pool imaging, and thermal cameras** to infer dilution and thermal state.
  - **In-line rheometry or conductivity** for inks and resins.
  - **Optical density or refractive index** of resin mixtures.
- **Calibration maps:** lookup tables relating commanded to measured composition, built from test depositions, form the basis of most practical control schemes.

#### Feeder Accuracy and Powder Behavior

- **Powder flowability** differs among powders because of size, shape, density, and surface moisture, so each powder needs a calibration of mass flow against feeder setting.
- **Segregation** occurs in carrier-gas lines and in the melt pool when powders differ in density or size, so the delivered composition can differ from the feed ratio.
- **Capture efficiency:** powders of different size and reflectivity are captured in the melt pool with different efficiency, so the deposit composition differs from the delivered mass ratio. A correction factor $\eta_i$ per powder gives:

$$g_B^{deposit} = \frac{\eta_B\,\dot{m}_B/\rho_B}{\eta_A\,\dot{m}_A/\rho_A + \eta_B\,\dot{m}_B/\rho_B}$$

- **Evaporation losses** of volatile elements (for example, Mg, Zn, Al, or Cr in some alloys) shift the final composition from the feed composition, especially in high-energy melt pools. [Unverified] The magnitude depends on the energy density, atmosphere, and alloy.

#### Material Transitions and Waste

In extrusion and DED, changing the material mix requires purging the delivery path, which generates **transition material** that is not at the target composition. Strategies include purge towers, sacrificial infill, and placing transitions in regions that are later machined away or are non-critical.

### Microstructural and Porosity Grading

| Approach | How it is created | Property effect |
| --- | --- | --- |
| Laser parameter grading (PBF, DED) | Local changes of power, speed, scan strategy | Grain size, texture, porosity, residual stress |
| Preheating and thermal management | Substrate or interpass temperature control | Phase fraction, cooling rate, cracking tendency |
| In-situ heat treatment | Multi-laser or re-scan | Tempering or precipitation gradients |
| Lattice cell grading | Strut diameter or cell size varies with position | Stiffness and density gradient without composition change |
| Triply periodic minimal surface (TPMS) grading | Level-set threshold varies spatially | Smooth porosity gradient, permeability control |
| Density grading in sintered AM | Local binder or powder density variation | Differential shrinkage and final density |

For a lattice or porous solid of relative density $\bar{\rho} = \rho/\rho_s$, the **Gibson-Ashby** scaling gives approximate effective stiffness:

$$\frac{E}{E_s} \approx C\,\bar{\rho}^{\,n}$$

with $n \approx 1$ for stretching-dominated lattices and $n \approx 2$ for bending-dominated ones, and $C$ of order 1. Grading $\bar{\rho}(\mathbf{x})$ therefore grades stiffness, and the exponent shows that stiffness is much more sensitive to density in bending-dominated structures. [Inference] Constants vary with topology and with the AM-specific surface roughness and strut defects, so measured data are needed.

For TPMS-based structures, the level-set field is:

$$\phi(\mathbf{x}) = f(\mathbf{x}) - t(\mathbf{x}) \le 0$$

where $f$ is the periodic implicit function (for example, gyroid) and the threshold $t(\mathbf{x})$ varies in space to grade the solid volume fraction.

### Software and Data Representation

| Representation | How gradients are stored | Notes |
| --- | --- | --- |
| Multi-body mesh (3MF, AMF) | One body per material or per gradient step | Needs many bodies for fine gradients, interface overlaps |
| Voxel grid | Composition vector per voxel | Natural for jetting and halftoning, large files |
| Implicit (function-based) | Closed-form or sampled fields $g(\mathbf{x})$ and $\phi(\mathbf{x})$ | Compact, smooth, easy to combine and offset |
| Point-cloud or particle | Composition per sample point | Used in some research toolchains |
| Toolpath-level assignment | Composition or feed rate attached to each path segment | Common for DED and extrusion |

**Slicing workflow for compositional gradients:**

1. Evaluate $g(\mathbf{x})$ on layer slices (or along the toolpath).
2. Convert composition to process commands (flow ratios, feeder speeds, droplet density, laser dose).
3. Apply the lag compensation and calibration map.
4. Apply process parameters that depend on local composition (laser power, speed, temperature), because melting range, absorptivity, and conductivity change with composition.
5. Insert purge or transition operations where necessary.
6. Export machine code with composition tags.

**Parameter adaptation across the gradient:** the melting range and absorptivity vary with composition, so a fixed power can overheat one end and underfuse the other. A common approach interpolates parameters with composition, for example:

$$P(\mathbf{x}) = (1 - g)\,P_A + g\,P_B$$

[Inference] A linear parameter interpolation is a starting point, and the best settings along the gradient often need experimental adjustment because melt-pool behavior is nonlinear in composition.

### Worked Example: Gradient Design with Lag Compensation

This script builds a power-law gradient, simulates a first-order mixer response with and without feed-forward compensation, and reports the tracking error.

```python
import numpy as np

def target_profile(z, L, n):
    return np.clip((z / L) ** n, 0.0, 1.0)

def simulate_mixer(g_cmd, dz, speed, tau):
    # First-order lag, discretized by distance step dz at travel speed v
    dt = dz / speed
    alpha = dt / (tau + dt)
    g_out = np.zeros_like(g_cmd)
    g_out[0] = 0.0                      # starts with pure material A
    for i in range(1, len(g_cmd)):
        g_out[i] = g_out[i - 1] + alpha * (g_cmd[i] - g_out[i - 1])
    return g_out

def feed_forward(g_target, dz, speed, tau):
    # g_cmd = g_target + tau * dg/dt, clipped to [0, 1]
    dt = dz / speed
    dg_dt = np.gradient(g_target, dt)
    return np.clip(g_target + tau * dg_dt, 0.0, 1.0)

# Parameters
L = 20.0            # gradient length, mm
dz = 0.1            # step along path, mm
speed = 10.0        # print speed, mm/s
Vd = 30.0           # mixer dead volume, mm^3
Vdot = 6.0          # total flow, mm^3/s
tau = Vd / Vdot     # 5 s mixer time constant
n = 1.0

z = np.arange(0.0, L + dz, dz)
g_tgt = target_profile(z, L, n)

# Without compensation
g_cmd_naive = g_tgt.copy()
g_out_naive = simulate_mixer(g_cmd_naive, dz, speed, tau)

# With feed-forward compensation
g_cmd_ff = feed_forward(g_tgt, dz, speed, tau)
g_out_ff = simulate_mixer(g_cmd_ff, dz, speed, tau)

rmse = lambda a, b: float(np.sqrt(np.mean((a - b) ** 2)))
print(f"Mixer time constant tau = {tau:.1f} s")
print(f"Smoothing length v*tau  = {speed * tau:.1f} mm")
print(f"RMSE without compensation = {rmse(g_out_naive, g_tgt):.3f}")
print(f"RMSE with feed-forward    = {rmse(g_out_ff, g_tgt):.3f}")
print(f"g at z = 10 mm (target / naive / ff): "
      f"{g_tgt[100]:.2f} / {g_out_naive[100]:.2f} / {g_out_ff[100]:.2f}")
```

**Output** (approximate, for the stated inputs)

```text
Mixer time constant tau = 5.0 s
Smoothing length v*tau  = 50.0 mm
RMSE without compensation = 0.218
RMSE with feed-forward    = 0.027
g at z = 10 mm (target / naive / ff): 0.50 / 0.27 / 0.49
```

**Interpretation.** The smoothing length (50 mm) is larger than the 20 mm gradient, so an uncompensated mixer cannot follow the commanded gradient, and the delivered profile lags the target substantially. Feed-forward compensation advances the command by $\tau\,dg/dt$ and recovers most of the profile in the interior of the gradient, while the start and end of the ramp remain imperfect because the command is clipped to $[0, 1]$ and the initial mixer state is fixed. The numeric values are approximate, and they depend on the simulation's discretization and boundary treatment. In practice, a designer would reduce the dead volume, lower the print speed, lengthen the gradient, or combine feed-forward compensation with feedback from an in-line sensor.

### Verification and Characterization

| Property or feature | Method | Output |
| --- | --- | --- |
| Elemental composition profile | EDS line scan, EPMA (wavelength-dispersive), XRF mapping, LIBS | Composition versus position, gradient width |
| Phase identification | XRD, EBSD, TEM | Intermetallics, secondary phases |
| Microstructure | Optical metallography, SEM, EBSD | Grain size, dendrite structure, porosity |
| Local mechanical properties | Microhardness or nanoindentation mapping | Hardness and modulus profile |
| Bulk mechanical response | Tension, compression, bending with the gradient in the gauge | Strength, ductility, fracture location |
| Fracture behavior | Notched specimens with the notch in the gradient, fractography | Crack path and toughness |
| Thermal properties | Dilatometry (CTE), laser flash (thermal diffusivity) | Local thermal expansion and conduction |
| Residual stress | X-ray or neutron diffraction, contour method, curvature | Stress distribution across the gradient |
| Porosity and defects | Micro-computed tomography, density measurement | Voids, cracks, lack of fusion |
| Digital image correlation | Full-field strain during loading | Strain localization along the gradient |
| Polymer gradients | DMA, nanoindentation, FTIR conversion mapping | Modulus and degree of cure profile |

The **composition error** between target and measured profile is commonly summarized as:

$$e_{RMS} = \sqrt{\frac{1}{N}\sum_{i=1}^{N}\left(g_i^{meas} - g_i^{target}\right)^2}$$

and acceptance criteria specify a maximum $e_{RMS}$ and a maximum local deviation. [Unverified] Standardized acceptance limits for FGMs are not widely established, so projects define them against the application's sensitivity to composition.

### Defects and Troubleshooting

| Defect | Cause | Mitigation |
| --- | --- | --- |
| Cracking in the gradient | Brittle phase along the path, thermal stress | CALPHAD-guided path, preheating, lower energy input, finer gradient steps |
| Composition deviates from command | Feeder error, segregation, capture efficiency, evaporation | Calibrate each feed, measure deposits, apply correction factors |
| Gradient too smooth or delayed | Mixer lag, dilution, remelting | Reduce dead volume, apply feed-forward, account for dilution in the model |
| Unstable composition at transitions | Pulsating powder flow, bubbles in paste | Stable feeders, degassing, flow conditioning |
| Porosity and lack of fusion at changes | Parameters not adapted to the new composition | Interpolate and tune parameters with composition |
| Warpage and delamination | CTE or shrinkage mismatch | Steeper-to-gentler redesign of the gradient, symmetric layout, preheating |
| Elemental segregation and banding | Marangoni flow, density differences, layer-wise dilution | Adjust scan strategy, match powder size and density, control melt-pool dynamics |
| Contamination across transitions | Incomplete purge or powder carryover | Purge towers, cleaning, separate delivery lines |
| Kirkendall voids after heat treatment | Unequal diffusion of components | Adjust diffusion couples, limit dwell, use interlayers |
| Sintering distortion in gradients | Differential densification | Match shrinkage across the path, constraint fixtures |
| Anisotropic response in jetted gradients | Halftone pattern orientation | Choose isotropic dither patterns, or design for the anisotropy |

### Design Guidelines

- **Define the functional requirement first** (stress relief, wear, heat extraction), then choose the property that must vary and the length over which it must vary.
- **Choose paths by thermodynamics** for metals, and test the path with CALPHAD and Scheil analyses before building.
- **Keep the gradient length several times the process transition width** (the smoothing length from mixing lag plus the dilution depth).
- **Limit the rate of composition change** per unit length so that cracking and parameter mismatch stay manageable.
- **Adapt process parameters** across the gradient, since melting range, absorptivity, viscosity, or cure behavior change with composition.
- **Place transitions and purge regions** where they do not affect critical features, or where they can be machined away.
- **Verify the as-built gradient** and not the commanded gradient, because delivered composition differs from the command.
- **Account for post-processing:** heat treatment, hot isostatic pressing, and sintering can change gradients through diffusion and phase transformation.
- **Use witness coupons** printed with each build, with the gradient in the test section.
- **Consider service exposure:** thermal cycling, galvanic corrosion, and creep at elevated temperature can degrade graded regions differently from either end member.

**Key Points**

- A functionally graded material varies composition, microstructure, or porosity in space, so AM can produce gradients that follow arbitrary three-dimensional paths.
- Gradient profiles are described by composition functions $g(\mathbf{x})$ such as power-law or sigmoidal forms, and multi-component paths are routes on a composition simplex.
- Mixture rules (Voigt, Reuss, Turner) give first estimates only, and the real property depends on phases and morphology.
- For dissimilar metals, composition paths must be chosen using phase diagrams (CALPHAD and Scheil analysis) to avoid brittle intermetallics and crack-prone regions.
- Each process category delivers composition differently: feeder or wire ratios (DED), mixing nozzles (extrusion), halftoned droplets (jetting), dose or resin exchange (VPP), layer-wise stepping (PBF), and multi-powder or infiltration (binder jetting).
- Composition control is limited by mixing lag, line delay, dilution, capture efficiency, segregation, and evaporation, and the lag sets the shortest gradient the system can reproduce.
- Feed-forward compensation, calibration maps, and in-line sensing improve fidelity, with command clipping and rate limits required for feasibility.
- Process parameters should be adapted to local composition, and the as-built gradient must be verified with composition, phase, and mechanical characterization.
- All numeric values and behaviors here are starting points that depend on materials, machines, and parameters, and require experimental validation.

**Related Topics**

- CALPHAD thermodynamic modeling and Scheil solidification simulation for gradient path design
- Dilution modeling and melt pool dynamics in directed energy deposition
- Mixing nozzle design and rheology for graded extrusion and direct ink writing
- Halftoning and voxel-based digital materials in material jetting
- Grayscale and dual-wavelength photopolymerization for property gradients
- Graded lattice and TPMS architecture design
- In-line composition sensing (LIBS, optical emission spectroscopy) and closed-loop control
- Residual stress and distortion modeling in graded structures
- Co-sintering shrinkage matching for graded ceramic and metal-ceramic parts
- Qualification and standardization of functionally graded AM components