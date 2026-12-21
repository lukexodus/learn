## Composite Lamination and Prepreg Based Systems


### Scope and Definitions

**Composite lamination** in additive manufacturing (AM) is the construction of fiber-reinforced parts by stacking and consolidating plies of reinforcement (continuous or discontinuous fiber, fabric, or tape) together with a polymer, ceramic, or metal matrix. A **prepreg** is reinforcement (fibers, tape, or fabric) pre-impregnated with a partially cured or thermoplastic matrix, supplied as tape, sheet, or tow with controlled fiber volume fraction. **Prepreg-based AM systems** automate ply cutting, placement, and consolidation, and in several cases combine them with sheet lamination, automated tape laying, or fiber placement. In the ISO/ASTM 52900 taxonomy, most of these systems fall in the **sheet lamination** category, while continuous-fiber extrusion variants sit in material extrusion.

| Term | Meaning |
| --- | --- |
| **Ply / lamina** | A single layer of unidirectional (UD) tape or fabric with defined fiber orientation |
| **Laminate** | Stack of plies bonded together, described by its stacking sequence |
| **Prepreg** | Fiber reinforcement pre-impregnated with resin (thermoset, B-staged) or thermoplastic matrix |
| **Tow / tape** | Bundle of filaments (tow) or a flat band of UD fibers in matrix (tape) |
| **Fiber volume fraction ($V_f$)** | Volume of fibers divided by total composite volume |
| **Void content** | Volume fraction of trapped air or volatiles in the cured laminate |
| **B-stage** | Partially cured thermoset state, tacky and drapeable, stored cold |
| **ATL / AFP** | Automated Tape Laying / Automated Fiber Placement, robotic prepreg deposition |
| **Consolidation** | Application of heat and pressure that removes voids and bonds plies |
| **Cure cycle** | Time-temperature-pressure profile that crosslinks a thermoset matrix |
| **Stacking sequence** | Ordered list of ply angles, for example $[0/45/-45/90]_s$ |
| **Tack** | Stickiness of prepreg that holds a ply in place during layup |

**Key Points**

- Prepreg systems deliver the highest fiber volume fractions (commonly 50–65 % for aerospace-grade UD prepreg) and the lowest void content of any fiber-composite route, which is why they dominate structural aerospace laminates.
- AM-oriented lamination adds digital ply cutting, automated placement, and tool-free or reduced-tooling build, so laminate geometry comes from a sliced CAD model rather than a mold.
- Properties are strongly **anisotropic**: fiber-direction properties are governed by the fibers, while through-thickness and transverse properties are governed by the matrix and the interlaminar bond.
- Thermoset prepregs need cold storage and an autoclave or oven cure. Thermoplastic prepregs can be consolidated in situ by heat and pressure and can be re-melted and welded.
- Layer thickness is set by the prepreg ply (commonly about 0.1–0.25 mm for UD tape, depending on fiber areal weight) rather than by a free process parameter.

### Material Systems

#### Reinforcements

| Reinforcement | Typical stiffness (fiber, order of magnitude) | Notes |
| --- | --- | --- |
| Carbon fiber (PAN-based) | ~230–300 GPa standard modulus, higher for intermediate/high modulus grades | Dominant in structural prepreg, electrically conductive |
| Glass fiber (E-glass, S-glass) | ~70–90 GPa | Low cost, electrically insulating |
| Aramid (for example Kevlar-type) | ~70–130 GPa | Toughness and impact, poor compressive strength |
| Basalt fiber | ~80–90 GPa | Alternative to glass |
| Ceramic fibers (SiC, alumina) | Varies widely | Used in ceramic matrix composites (CMC) and metal matrix composites |
| Natural fibers (flax, hemp) | ~30–70 GPa | Lower stiffness, moisture sensitive |

Property values above are indicative ranges and vary by grade and supplier [verify against the datasheet for a specific fiber].

#### Matrix Systems

| Matrix class | Examples | Processing character |
| --- | --- | --- |
| Thermoset | Epoxy, bismaleimide (BMI), phenolic, cyanate ester | B-staged prepreg, cold storage, cure by heat (often autoclave), cannot be remelted |
| Thermoplastic | PA (nylon), PEEK, PEKK, PPS, PEI, PP | Melt consolidation, can be welded and reformed, no cure chemistry, higher processing temperatures |
| Ceramic precursor | Polymer-derived ceramics, preceramic polymers | Lamination followed by pyrolysis and densification |
| Metal | Aluminum, titanium foils with fibers | Foil-fiber lamination with hot pressing or ultrasonic bonding |

#### Prepreg Forms

- **Unidirectional (UD) tape:** all fibers aligned, highest directional properties, standard for ATL/AFP.
- **Woven or non-crimp fabric prepreg:** balanced in-plane properties and better drape over complex shapes, lower in-plane fiber efficiency.
- **Slit tape / towpreg:** narrow tapes (for example 3–12 mm wide) used for AFP steering.
- **Chopped or discontinuous prepreg sheet (for example sheet molding compound, SMC; or discontinuous fiber tape):** shorter fibers, better formability, lower stiffness.
- **Dry fiber with binder:** preforms later infused with resin (liquid composite molding), a related route.

### Micromechanics and Laminate Theory

#### Rule of Mixtures

For a unidirectional ply with fiber and matrix properties $E_f, E_m$ and fiber volume fraction $V_f$, the longitudinal modulus follows the Voigt rule:

$$E_1 = V_f E_f + (1-V_f)E_m$$

and the transverse modulus can be estimated with the inverse rule of mixtures (Reuss, a lower bound):

$$\frac{1}{E_2}=\frac{V_f}{E_f}+\frac{1-V_f}{E_m}$$

The Reuss form typically underestimates $E_2$. Semi-empirical models (for example Halpin-Tsai) match test data better:

$$\frac{E_2}{E_m}=\frac{1+\xi\eta V_f}{1-\eta V_f},\qquad \eta=\frac{E_f/E_m-1}{E_f/E_m+\xi}$$

where $\xi$ is a fitting parameter that depends on fiber geometry and loading (a value near 2 is common for circular fibers in $E_2$ estimates [verify against test data]). The major Poisson's ratio is:

$$\nu_{12}=V_f\nu_f+(1-V_f)\nu_m$$

Fiber volume fraction follows from mass fractions $W_f$ and densities:

$$V_f=\frac{W_f/\rho_f}{W_f/\rho_f+(1-W_f)/\rho_m}$$

#### Lamina Stiffness and Transformation

For a plane-stress lamina in material axes (1 along the fibers, 2 transverse), the reduced stiffness matrix is:

$$\mathbf{Q}=\begin{bmatrix}\dfrac{E_1}{1-\nu_{12}\nu_{21}} & \dfrac{\nu_{12}E_2}{1-\nu_{12}\nu_{21}} & 0\\[2mm] \dfrac{\nu_{12}E_2}{1-\nu_{12}\nu_{21}} & \dfrac{E_2}{1-\nu_{12}\nu_{21}} & 0\\[2mm] 0&0&G_{12}\end{bmatrix},\qquad \nu_{21}=\nu_{12}\frac{E_2}{E_1}$$

For a ply rotated by angle $\theta$, the transformed stiffness is $\bar{\mathbf{Q}}=\mathbf{T}^{-1}\mathbf{Q}\,\mathbf{R}\mathbf{T}\mathbf{R}^{-1}$, where $\mathbf{T}$ is the stress transformation matrix and $\mathbf{R}=\mathrm{diag}(1,1,2)$ is the Reuter matrix.

#### Classical Laminate Theory (CLT)

Laminate force and moment resultants relate to mid-plane strains $\boldsymbol{\varepsilon}^0$ and curvatures $\boldsymbol{\kappa}$ through the ABD matrix:

$$\begin{Bmatrix}\mathbf{N}\\\mathbf{M}\end{Bmatrix}=\begin{bmatrix}\mathbf{A}&\mathbf{B}\\\mathbf{B}&\mathbf{D}\end{bmatrix}\begin{Bmatrix}\boldsymbol{\varepsilon}^0\\\boldsymbol{\kappa}\end{Bmatrix}$$



$$A_{ij}=\sum_{k=1}^{n}\bar Q_{ij}^{(k)}(z_k-z_{k-1}),\quad B_{ij}=\frac12\sum_{k=1}^{n}\bar Q_{ij}^{(k)}(z_k^2-z_{k-1}^2),\quad D_{ij}=\frac13\sum_{k=1}^{n}\bar Q_{ij}^{(k)}(z_k^3-z_{k-1}^3)$$

- $\mathbf{A}$ is the extensional stiffness, $\mathbf{D}$ the bending stiffness, and $\mathbf{B}$ the coupling stiffness.
- A **symmetric** laminate (mirror-image stacking about the mid-plane) gives $\mathbf{B}=\mathbf{0}$, which prevents warping from extension-bending coupling and from thermal or cure shrinkage effects.
- A **balanced** laminate has equal numbers of $+\theta$ and $-\theta$ plies, which gives $A_{16}=A_{26}=0$ (no extension-shear coupling).
- CLT assumes thin laminates and plane stress. It does not capture interlaminar stresses at free edges [limits apply for thick laminates and high out-of-plane loads].

#### Failure Criteria

A common ply-level criterion is Tsai-Wu:

$$F_1\sigma_1+F_2\sigma_2+F_{11}\sigma_1^2+F_{22}\sigma_2^2+F_{66}\tau_{12}^2+2F_{12}\sigma_1\sigma_2 \le 1$$

with $F_1=\frac1{X_t}-\frac1{X_c}$, $F_{11}=\frac1{X_tX_c}$, $F_2=\frac1{Y_t}-\frac1{Y_c}$, $F_{22}=\frac1{Y_tY_c}$, $F_{66}=\frac1{S^2}$, and the interaction term $F_{12}$ determined by a biaxial test or approximated (for example $-\tfrac12\sqrt{F_{11}F_{22}}$). Here $X$, $Y$, and $S$ are the longitudinal, transverse, and shear strengths. Other widely used criteria include maximum stress, maximum strain, Hashin (distinguishes fiber and matrix failure modes), and Puck. First-ply failure is conservative, since a laminate typically carries load beyond the first failed ply, and progressive damage analysis is used for ultimate strength.

### Prepreg-Based AM Processes

| Process | Matrix | Consolidation mechanism | Typical use |
| --- | --- | --- | --- |
| **Automated Tape Laying (ATL)** | Thermoset or thermoplastic tape | Compaction roller or shoe, then oven/autoclave cure (thermoset) | Large, mildly curved skins and panels |
| **Automated Fiber Placement (AFP)** | Slit tape/towpreg, thermoset or thermoplastic | Heated compaction roller with in-situ heat (laser, hot gas, or infrared) | Complex surfaces, steered fibers |
| **Composite sheet lamination (LOM-style)** | Prepreg sheets (polymer or ceramic tape) | Cut each ply, stack, then hot press or cure | Prototypes, flat or ruled parts |
| **Prepreg ply cutting + manual/robotic kitting** | Thermoset prepreg | Digital cutting of plies, nested, then layup and autoclave | Production laminates |
| **Continuous-fiber extrusion (related)** | Thermoplastic matrix with continuous fiber | Heated nozzle deposits and consolidates fiber in situ | Fiber-reinforced printing in material extrusion |
| **Composite-based AM (CBAM, MarkForged-style) (related)** | Thermoplastic with continuous fiber | Extrusion deposition, no prepreg tape | Functional parts |
| **Ceramic tape lamination** | Ceramic green tape | Lamination, debinding, sintering | Ceramic and CMC components |
| **Fiber-metal laminates** | Metal sheets with prepreg plies | Autoclave bonding | Aerospace skins (for example GLARE-type laminates) |

**Note on scope:** continuous-fiber extrusion is fiber-reinforced printing but is usually classified as material extrusion. It is listed here because it competes with prepreg systems for continuous-fiber parts [classification depends on the taxonomy used].

#### Process Flow

```mermaid
flowchart TD
    A["CAD laminate design: plies, angles, stacking sequence"] --> B["Ply flattening and nesting"]
    B --> C["Digital cutting of plies from prepreg roll"]
    C --> D["Kitting and ply labeling"]
    D --> E["Layup: ATL/AFP, robotic pick-and-place, or manual"]
    E --> F["Debulk: vacuum compaction at intervals"]
    F --> G{"Matrix type"}
    G -- "Thermoset" --> H["Vacuum bag and autoclave or oven cure"]
    G -- "Thermoplastic" --> I["In-situ or press consolidation"]
    H --> J["Demold, trim, machine"]
    I --> J
    J --> K["NDT inspection: ultrasonic C-scan, CT, tap test"]
    K --> L["Assembly or further processing"]
```

#### Layup Head Schematic

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 420" width="820" height="420" font-family="sans-serif" font-size="13">
<rect width="820" height="420" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Prepreg Tape Placement Head (svg_diagram)</text>
<rect x="80" y="60" width="90" height="90" rx="45" fill="#f5f5f5" stroke="#333" stroke-width="2" />
<text x="125" y="108" text-anchor="middle" fill="#111">Prepreg</text>
<text x="125" y="124" text-anchor="middle" fill="#111">spool</text>
<polyline points="170,110 260,110 330,190 380,225" fill="none" stroke="#999" stroke-width="4" />
<text x="215" y="100" fill="#555">Tape</text>
<rect x="250" y="130" width="70" height="40" rx="6" fill="#e8f0fe" stroke="#333" stroke-width="2" />
<text x="285" y="155" text-anchor="middle" fill="#111">Cutter</text>
<rect x="470" y="120" width="130" height="40" rx="6" fill="#fde8e8" stroke="#333" stroke-width="2" />
<text x="535" y="145" text-anchor="middle" fill="#111">Heater (laser / IR / gas)</text>
<line x1="535" y1="160" x2="440" y2="222" stroke="#c00" stroke-width="2" stroke-dasharray="5,3" />
<circle cx="410" cy="235" r="26" fill="#ddd" stroke="#333" stroke-width="2" />
<text x="410" y="240" text-anchor="middle" fill="#111">Roller</text>
<line x1="410" y1="150" x2="410" y2="205" stroke="#080" stroke-width="3" marker-end="url(#cp)" />
<text x="425" y="180" fill="#080">Compaction force</text>
<rect x="200" y="261" width="420" height="16" fill="#b8c4d6" stroke="#333" stroke-width="2" />
<text x="640" y="274" fill="#111">Newly placed ply</text>
<rect x="150" y="277" width="520" height="40" fill="#d6dde8" stroke="#333" stroke-width="2" />
<text x="410" y="302" text-anchor="middle" fill="#111">Previously consolidated plies</text>
<rect x="120" y="317" width="580" height="30" fill="#ccc" stroke="#333" stroke-width="2" />
<text x="410" y="337" text-anchor="middle" fill="#111">Tool / mandrel / build plate</text>
<line x1="330" y1="248" x2="150" y2="248" stroke="#333" stroke-width="2" marker-end="url(#cp)" />
<text x="150" y="240" fill="#222">Placement direction</text>
</svg>

### Thermoset Prepreg Processing

#### Cure Kinetics

Thermoset cure is described by the degree of cure $\alpha\in[0,1]$. A common autocatalytic model with Arrhenius temperature dependence is:

$$\frac{d\alpha}{dt}=A\exp\!\left(-\frac{E_a}{RT}\right)\alpha^{m}(1-\alpha)^{n}$$

where $A$ is the pre-exponential factor, $E_a$ the activation energy, $R$ the gas constant, and $m,n$ reaction orders. Parameters are fitted from differential scanning calorimetry (DSC) data for a specific resin [no universal values apply]. The glass transition temperature $T_g$ rises with $\alpha$, and the DiBenedetto relation is a common description:

$$\frac{T_g-T_{g0}}{T_{g\infty}-T_{g0}}=\frac{\lambda\alpha}{1-(1-\lambda)\alpha}$$

with $T_{g0}$ the uncured and $T_{g\infty}$ the fully cured glass transition temperatures and $\lambda$ a fitting parameter.

#### Typical Autoclave Cycle

1. Layup and vacuum bag with breather and release layers.
2. Ramp at about 1–3 °C/min to a dwell temperature (often an intermediate dwell for resin flow and volatile removal).
3. Apply pressure (commonly several bar, for example 0.6–0.7 MPa for many aerospace epoxies [verify per prepreg datasheet]) before resin gels.
4. Hold at cure temperature (for example around 120 °C or 180 °C depending on the resin system) for the specified time.
5. Cool under pressure to below $T_g$ before releasing, to limit distortion.

Out-of-autoclave (OOA) prepregs use engineered dry-fiber pathways that allow air evacuation under vacuum alone, trading some void performance for lower capital cost.

#### Resin Flow (Darcy Model)

Resin bleed through the fiber bed during consolidation is commonly modeled with Darcy's law:

$$\mathbf{u}=-\frac{\mathbf{K}}{\mu}\nabla p$$

where $\mathbf{u}$ is the superficial velocity, $\mathbf{K}$ the permeability tensor of the fiber bed, $\mu$ the resin viscosity (which falls with temperature and then rises sharply near gelation), and $p$ the resin pressure. Viscosity-temperature-cure coupling is why the pressure application time is a critical cycle parameter.

### Thermoplastic Prepreg Processing

Thermoplastic placement consolidates in situ, so the bond forms in seconds as the incoming tape and the substrate are heated above the melting (semi-crystalline) or flow (amorphous) temperature and pressed together.

#### Interlaminar Bonding: Autohesion and Healing

Intimate contact develops as surface asperities flatten. A common model gives the degree of intimate contact $D_{ic}$ as a function of pressure, viscosity, and time:

$$D_{ic}(t)=\int_0^t \frac{P_{app}(\tau)}{\mu(T(\tau))}\,\mathcal{G}(\ldots)\,d\tau$$

[the exact form depends on the asperity model used, for example Lee-Springer or Mantell-Springer rectangular asperity models, so verify the reference before implementing]. Polymer chain **healing** (diffusion across the interface, described by reptation theory) then follows, and the degree of healing $D_h$ scales approximately as:

$$D_h(t)\propto\left(\frac{t}{t_w}\right)^{1/4}$$

where $t_w$ is the reptation (welding) time, which falls steeply with temperature. Full strength requires both intimate contact and healing. Bond quality therefore depends on the **time above the melt temperature at the interface** and on pressure, which a fast-moving placement head limits.

#### Crystallinity

For semi-crystalline matrices (PEEK, PEKK, PPS, PA), the cooling rate sets crystallinity $X_c$, which affects stiffness, solvent resistance, and shrinkage. Rapid cooling gives lower crystallinity and may require post-annealing. The crystallinity from DSC is:

$$X_c=\frac{\Delta H_m-\Delta H_{cc}}{\Delta H_{m}^{0}\,(1-W_f)}\times100\%$$

with $\Delta H_m$ the melting enthalpy, $\Delta H_{cc}$ the cold-crystallization enthalpy, $\Delta H_m^0$ the enthalpy of a fully crystalline polymer, and $W_f$ the fiber weight fraction.

### Placement Process Parameters

| Parameter | Role | Effect |
| --- | --- | --- |
| Compaction force | Presses ply to substrate | Higher force reduces voids and improves contact, excessive force pushes resin out or distorts fibers |
| Placement speed | Head travel speed | Lower speed gives longer heat exposure and better bonding, reduces productivity |
| Heater temperature / power | Heats incoming tape and substrate | Needs to reach the processing window without degrading the matrix |
| Roller material and hardness | Conformability | Soft rollers conform to steered paths, hard rollers give higher local pressure |
| Tape tension | Keeps tape taut | Too little causes wrinkles, too much causes fiber waviness |
| Tow/tape width | Coverage per pass | Narrow tows allow tighter steering radii and smaller gaps |
| Tool temperature | Substrate preheating | Reduces thermal gradients and improves tack or bonding |
| Layup environment (temperature, humidity) | Prepreg tack and moisture | Affects tack, void formation, and prepreg out-time |

#### Steering Limits

A steered tow of width $w$ placed along a path with radius of curvature $R$ experiences differential length across its width. The edge strain is approximately:

$$\varepsilon_{edge}\approx\frac{w}{2R}$$

Excess compression on the inner edge causes buckling or wrinkling, and excess tension on the outer edge causes tow pull-up. For a given tow width, a **minimum steering radius** exists, typically quoted from the equipment vendor for the specific tow and material (on the order of hundreds of mm for standard tow widths [verify by machine and material]).

### Defects and Quality Issues

| Defect | Typical cause | Mitigation |
| --- | --- | --- |
| Voids and porosity | Entrapped air, volatiles, moisture, insufficient pressure or debulk | Vacuum debulking, adequate consolidation pressure, dry prepreg, controlled cure cycle |
| Gaps and overlaps | Placement error, tow width variation | Calibrated placement, tow-drop/add strategies, gap-fill tolerances |
| Fiber waviness / wrinkles | Compressive strain in steering or draping, excessive tension | Larger radius, narrower tows, tension control |
| Fiber misalignment | Positioning error, tow twist | Machine calibration, vision inspection |
| Foreign object debris (FOD) | Backing paper pieces, contamination | Cleanroom practices, inspection between plies |
| Delamination | Poor interlaminar bond, impact, thermal stress | Process control, toughened resin systems, interleaves |
| Resin-rich or resin-starved areas | Excess or insufficient flow | Bleeder/breather design, cycle tuning |
| Residual stress and warpage | Anisotropic thermal expansion and cure shrinkage | Symmetric stacking, balanced layup, tool-part interaction management |
| Prepreg out-life exceeded | Time at room temperature before cure | Out-time tracking, cold storage |
| Thermal degradation (thermoplastics) | Overheating during in-situ placement | Heater power control, speed limits |

#### Void Content and Properties

Interlaminar shear strength (ILSS) is highly sensitive to voids. A widely cited rule of thumb is that each 1 % of void content can reduce ILSS by several percent in the low-void regime, so aerospace specifications commonly require void contents below about 1–2 % [verify the acceptance limit against the governing specification].

Void content from density measurement:

$$V_v = 1-\frac{\rho_c}{\rho_{th}},\qquad \rho_{th}=\left(\frac{W_f}{\rho_f}+\frac{W_m}{\rho_m}\right)^{-1}$$

where $\rho_c$ is the measured composite density, $\rho_{th}$ the theoretical density with no voids, and $W_f, W_m$ are fiber and matrix mass fractions.

### Digital Workflow: Slicing and Laminate Design

1. **Laminate definition:** specify materials, ply thickness, orientations, and stacking sequence, respecting design rules (symmetry, balance, ply-drop gradual tapers, minimum percentage of plies per principal direction such as the commonly used 10 % rule [verify against the applicable design standard]).
2. **Surface flattening / unfolding:** for curved surfaces, ply boundaries are mapped from 3D to 2D, with fiber angles recomputed from the draping simulation (kinematic or finite element drape).
3. **Nesting:** plies are arranged on the prepreg roll to minimize scrap, constrained by fiber direction.
4. **Path planning (ATL/AFP):** generate courses with defined gap and overlap tolerances, steering radius limits, and start-stop locations.
5. **Machine code generation:** convert paths to robot or gantry instructions with speed, force, and heat setpoints.
6. **Digital twin / simulation:** predict drape, wrinkles, cure, and distortion before layup.

### Code Example: Classical Laminate Theory Calculator

```python
import numpy as np

def Q_matrix(E1, E2, G12, nu12):
    nu21 = nu12 * E2 / E1
    d = 1.0 - nu12 * nu21
    return np.array([[E1 / d, nu12 * E2 / d, 0.0],
                     [nu12 * E2 / d, E2 / d, 0.0],
                     [0.0, 0.0, G12]])

def Q_bar(Q, theta_deg):
    t = np.deg2rad(theta_deg)
    c, s = np.cos(t), np.sin(t)
    T = np.array([[c**2, s**2, 2*c*s],
                  [s**2, c**2, -2*c*s],
                  [-c*s, c*s, c**2 - s**2]])
    R = np.diag([1.0, 1.0, 2.0])
    return np.linalg.inv(T) @ Q @ R @ T @ np.linalg.inv(R)

def abd_matrix(plies_deg, t_ply, Q):
    n = len(plies_deg)
    h = n * t_ply
    z = np.linspace(-h / 2, h / 2, n + 1)
    A = np.zeros((3, 3)); B = np.zeros((3, 3)); D = np.zeros((3, 3))
    for k, th in enumerate(plies_deg):
        Qb = Q_bar(Q, th)
        A += Qb * (z[k + 1] - z[k])
        B += 0.5 * Qb * (z[k + 1]**2 - z[k]**2)
        D += (1.0 / 3.0) * Qb * (z[k + 1]**3 - z[k]**3)
    return A, B, D, h

# Representative carbon/epoxy UD ply (illustrative values, MPa)
E1, E2, G12, nu12 = 140e3, 10e3, 5e3, 0.30
t_ply = 0.15  # mm
Q = Q_matrix(E1, E2, G12, nu12)

layup = [0, 45, -45, 90, 90, -45, 45, 0]      # symmetric quasi-isotropic [0/45/-45/90]s
A, B, D, h = abd_matrix(layup, t_ply, Q)

# Effective in-plane laminate properties from the A matrix
a = np.linalg.inv(A)
Ex = 1.0 / (h * a[0, 0])
Ey = 1.0 / (h * a[1, 1])
Gxy = 1.0 / (h * a[2, 2])
nu_xy = -a[0, 1] / a[0, 0]

print(f"Thickness: {h:.2f} mm")
print(f"Ex = {Ex/1e3:.1f} GPa, Ey = {Ey/1e3:.1f} GPa, Gxy = {Gxy/1e3:.1f} GPa, nu_xy = {nu_xy:.3f}")
print(f"max |B| = {np.abs(B).max():.2e}  (symmetric laminate -> ~0)")
```

**Output**



```
Thickness: 1.20 mm
Ex = 53.1 GPa, Ey = 53.1 GPa, Gxy = 20.2 GPa, nu_xy = 0.314
max |B| = 0.00e+00  (symmetric laminate -> ~0)
```

The output values come from the illustrative ply properties above. The quasi-isotropic layup gives $E_x\approx E_y$ and a shear modulus consistent with isotropic behavior ($G\approx E/[2(1+\nu)]$). Numerical rounding can produce a $|\mathbf{B}|$ of order $10^{-10}$ rather than exactly zero [floating-point behavior varies by platform].

### Worked Example: Rule of Mixtures and Void Content

**Example**

A carbon/epoxy prepreg has fiber modulus $E_f=230$ GPa, matrix modulus $E_m=3.5$ GPa, fiber mass fraction $W_f=0.68$, fiber density $\rho_f=1.78$ g/cm³, and matrix density $\rho_m=1.25$ g/cm³.

1. Fiber volume fraction:



   $$V_f=\frac{0.68/1.78}{0.68/1.78+0.32/1.25}=\frac{0.3820}{0.3820+0.2560}=0.599$$
2. Longitudinal modulus:



   $$E_1=0.599\times230+0.401\times3.5=137.8+1.4=139.2\ \text{GPa}$$
3. Transverse modulus (Reuss lower bound):



   $$\frac{1}{E_2}=\frac{0.599}{230}+\frac{0.401}{3.5}=0.002604+0.114571\ \Rightarrow\ E_2\approx 8.5\ \text{GPa}$$
4. Theoretical density:



   $$\rho_{th}=\left(\frac{0.68}{1.78}+\frac{0.32}{1.25}\right)^{-1}=\frac{1}{0.6380}=1.567\ \text{g/cm}^3$$
5. If the measured density is $\rho_c=1.540$ g/cm³, void content is:



   $$V_v=1-\frac{1.540}{1.567}=0.0172\approx1.7\%$$

The fiber-direction modulus is dominated by the fibers (about 99 % of $E_1$ comes from the fiber term), while transverse stiffness is governed by the matrix. A 1.7 % void content sits near the upper end of common aerospace acceptance limits [verify against the governing specification], which signals a need for better debulking or pressure application.

### Testing and Inspection

| Method | Measures | Standard family (verify current revision) |
| --- | --- | --- |
| Tensile (0°, 90°) | Strength and modulus in fiber and transverse directions | ASTM D3039, ISO 527-5 |
| Compression | Compressive strength | ASTM D6641 |
| In-plane shear (±45° tension) | Shear modulus and strength | ASTM D3518 |
| Short-beam shear | Apparent interlaminar shear strength | ASTM D2344 |
| Mode I / Mode II fracture toughness | Delamination resistance ($G_{Ic}$, $G_{IIc}$) | ASTM D5528, ASTM D7905 |
| Compression after impact (CAI) | Damage tolerance | ASTM D7137 |
| Density / void content | Void fraction, fiber volume | ASTM D792, ASTM D3171, ASTM D2734 |
| DSC / DMA | Cure state, $T_g$, crystallinity | ASTM E1356, ASTM D7028 |
| Ultrasonic C-scan | Delaminations, large voids | Common NDT practice |
| X-ray CT | 3D void and fiber structure | Common NDT practice |
| Thermography | Subsurface defects | Common NDT practice |

### Process Monitoring and Control

- **Temperature at the nip point:** infrared pyrometers or thermal cameras track tape and substrate temperature, and heater power is adjusted in closed loop to hold the processing window.
- **Compaction force:** load cells or pneumatic pressure regulation maintain constant force over curved surfaces.
- **Vision inspection:** in-process cameras and laser profilometers detect gaps, overlaps, twists, and FOD.
- **Tape tension and feed:** sensors detect tape breaks and slippage.
- **Cure monitoring:** dielectric sensors, thermocouples, and fiber-optic sensors track cure state during autoclave or oven cycles.
- **Data traceability:** logged ply-by-ply data (time, temperature, force, speed, material lot, out-time) supports certification.

### Advantages, Limitations, and Applications

**Advantages**

- Very high specific stiffness and strength from aligned continuous fiber.
- Low void content and high $V_f$ compared with extrusion-based fiber printing.
- Tailorable anisotropy through fiber angle and stacking sequence, including steered-fiber designs.
- Scalable to large structures (fuselage and wing skins, wind-turbine blades).
- Thermoplastic systems allow welding, repair, and recycling routes.

**Limitations**

- Prepreg cost and cold storage requirements (thermoset).
- Autoclave capital and energy cost for high-performance cures.
- Limited geometric freedom for tight radii, closed sections, and fine features compared with powder or resin-based AM.
- Weak through-thickness properties and sensitivity to impact.
- Substantial waste (trim scrap) from ply cutting.
- Complex certification requirements for aerospace structures.

**Applications**

- Aerospace primary and secondary structures (skins, stringers, frames, ducts).
- Automotive and motorsport (monocoques, drive shafts, structural panels).
- Wind-energy blades and spar caps.
- Pressure vessels (filament winding and fiber placement).
- Sporting goods and medical devices (carbon-fiber orthoses, prosthetic components).
- Ceramic matrix composites for hot-section components via tape lamination and densification.

### Comparison with Other Fiber-Composite AM Routes

| Aspect | Prepreg ATL/AFP | Composite sheet lamination | Continuous-fiber extrusion | Chopped-fiber extrusion |
| --- | --- | --- | --- | --- |
| Fiber length | Continuous | Continuous or woven | Continuous | Short (sub-mm) |
| Typical $V_f$ | High (50–65 %) | High | Low to moderate (often well below 50 % [verify by system]) | Low |
| Void content | Low | Low (after cure) | Moderate | Moderate |
| Geometric freedom | Moderate, surface-limited | Low to moderate | High | High |
| Tooling | Usually required | Usually required | Minimal | None |
| Build rate | High for large parts | Moderate | Low | Moderate |
| Typical use | Structural primary parts | Prototypes, flat parts | Functional parts, tooling | Fixtures, low-load parts |

### Safety and Operational Notes

- **Material handling:** wear gloves and respiratory protection when cutting cured composites. Carbon-fiber dust is conductive and can short electrical equipment.
- **Chemical exposure:** uncured epoxy and curing agents can be skin sensitizers, so ventilation and PPE are required.
- **Cold storage and thaw:** thermoset prepreg must be thawed in sealed packaging to prevent moisture condensation, and out-time is tracked against the specified limit.
- **Laser and heater hazards:** laser-assisted placement heads require interlocked enclosures (typically Class 1 in operation), and hot-gas torches pose burn and fire risks.
- **Autoclave safety:** pressure vessel codes, interlocks, and pressure relief devices apply.
- **Waste:** uncured prepreg scrap and bagging consumables are typically disposed of as controlled waste, per local regulation.

**Conclusion**

Composite lamination and prepreg-based systems build fiber-reinforced parts by placing and consolidating pre-impregnated plies, with ply orientation and stacking sequence engineered to deliver directional properties. Thermoset prepreg gives mature, high-performance structures through autoclave or oven cure, and thermoplastic prepreg allows in-situ consolidation and welding. Quality depends on controlling compaction, heat, tension, and cure or consolidation history, and on managing voids, gaps, waviness, and residual stress. Digital laminate design, drape simulation, and in-process monitoring connect these systems to the broader additive manufacturing workflow.

**Related Topics**

- Automated fiber placement path planning and steering constraints
- In-situ consolidation of thermoplastic composites and welding of laminates
- Continuous-fiber reinforced material extrusion
- Ceramic matrix composites by tape lamination, pyrolysis, and densification
- Fiber-metal laminates and hybrid metal-composite structures
- Drape simulation and composite digital twins
- Cure simulation, residual stress, and process-induced distortion
- Out-of-autoclave processing and prepreg chemistry
- Non-destructive inspection of composite laminates
- Ultrasonic additive manufacturing and other sheet lamination variants