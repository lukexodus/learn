## 4D Printing and Shape Memory Structures


### Scope and Definitions

**4D printing** is additive manufacturing (AM) of structures whose shape, property or function changes with time in a pre-programmed way when exposed to a stimulus. The "fourth dimension" is time. The term was popularized by Skylar Tibbits and the MIT Self-Assembly Lab in 2013. Early academic work (Ge, Qi, Dunn) showed that printed multimaterial structures with shape memory polymers could self-fold under heating.

The following terms are used throughout:

- **Shape memory effect (SME):** a material is deformed into a temporary shape, held there by a switching mechanism, and later returns to a permanent shape on exposure to a stimulus. The cycle is called thermomechanical programming followed by recovery.
- **Shape memory polymer (SMP):** a polymer network with (a) *net points* (chemical crosslinks or physical domains) that define the permanent shape, and (b) a *switching segment* whose mobility changes at a transition temperature (a glass transition $T_g$ or a melting temperature $T_m$).
- **Shape memory alloy (SMA):** a metal (most commonly nickel–titanium, NiTi) that recovers shape through a reversible solid-state phase transformation between a high-temperature austenite phase and a low-temperature martensite phase.
- **Stimulus-responsive actuation:** shape change without a programming step, driven by an internal mismatch strain (for example differential swelling in a bilayer, or order loss in a liquid crystal elastomer).
- **Programming in AM:** the printing process encodes the response by setting geometry (hinges, thickness), material distribution (multimaterial, grayscale, crosslink density), molecular or filler orientation (print path, field) and stored pre-strain.

**Key Points**

- A 4D printed part is a 3D printed part plus a material that has a defined, repeatable response, plus a design that converts that response into the desired shape change.
- Shape memory materials need an explicit programming step (thermomechanical cycle) and can usually be recovered once per programming. Other mechanisms (swelling, liquid crystal elastomers, magnetic torque) can be reversible without reprogramming.
- Response speed is governed by transport: heat conduction, solvent diffusion or field penetration. Thin features respond far faster than thick ones.
- Reliability, repeatability and standardized testing are less mature than for static printed parts.

### Taxonomy of 4D Printing Mechanisms

| Mechanism | Stimulus | Material examples | Reversible without reprogramming? | Typical AM processes |
| --- | --- | --- | --- | --- |
| Thermally triggered SME (polymers) | Heat, Joule heating, light-to-heat, induction heating | Acrylate, epoxy, polyurethane, polycaprolactone and polylactic acid based SMPs | No (one-way); two-way variants exist | Fused filament fabrication (FFF), material jetting, digital light processing (DLP) / stereolithography (SLA), direct ink writing (DIW) |
| Shape memory and superelasticity (alloys) | Heat, stress, electric current | NiTi, NiTiHf, Cu-based and Fe-based alloys | Superelastic: yes under load cycling; SME: reprogrammed | Laser powder bed fusion (LPBF), directed energy deposition (DED) |
| Differential swelling and shrinking | Water, humidity, solvent, ions, pH | Hydrogels, hygroscopic composites, cellulose-fibril inks | Yes | DIW, DLP, inkjet |
| Bilayer thermal expansion mismatch | Temperature | Multimaterial bilayers, pre-strained layers | Yes | Material jetting, FFF multimaterial |
| Liquid crystal elastomer (LCE) order change | Heat through the nematic–isotropic transition, light | Acrylate or thiol-based LCE networks | Yes | DIW, DLP, inkjet |
| Magnetic actuation | Magnetic field | Elastomers loaded with NdFeB or iron oxide particles | Yes (while the field is applied) | DIW with nozzle field, DLP with field |
| Electroactive | Voltage | Dielectric elastomers, ionic polymer composites | Yes | DIW, inkjet |
| Residual-stress or pre-strain release | Heat, solvent | Stretched layers locked by a rigid printed layer | No | FFF, material jetting |

The three families that dominate research on polymers are SMPs, hydrogels and LCEs. SMAs dominate metallic 4D printing.

### Shape Memory Fundamentals

#### Thermomechanical Cycle

A thermally triggered one-way SMP is programmed in four steps:

1. **Heat and deform:** heat above the transition temperature $T_{trans}$ (the polymer is rubbery, so chains are mobile) and deform to the desired temporary shape, reaching a strain $\varepsilon_m$.
2. **Cool under constraint:** cool below $T_{trans}$ while holding the deformation, so the switching segment vitrifies or crystallizes and stores the strain.
3. **Unload:** remove the load. The material keeps most of the strain, giving the temporary shape (strain $\varepsilon_u$).
4. **Recover:** reheat above $T_{trans}$. Entropy elasticity of the network drives the return to the permanent shape (residual strain $\varepsilon_p$).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" role="img">
<title>Thermomechanical programming cycle of a shape memory polymer (svg_diagram)</title>
<text x="10" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="#888888">SMP thermomechanical cycle (svg_diagram)</text>
<rect x="60" y="60" width="200" height="60" rx="6" fill="#5aa469" fill-opacity="0.25" stroke="#888888" />
<text x="160" y="85" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#888888">Permanent shape</text>
<text x="160" y="103" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">T above transition</text>
<rect x="440" y="60" width="200" height="60" rx="6" fill="#d9822b" fill-opacity="0.25" stroke="#888888" />
<text x="540" y="85" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#888888">1. Deform while hot</text>
<text x="540" y="103" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">strain imposed, chains mobile</text>
<rect x="440" y="200" width="200" height="60" rx="6" fill="#4a90d9" fill-opacity="0.25" stroke="#888888" />
<text x="540" y="225" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#888888">2. Cool under constraint</text>
<text x="540" y="243" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">switching segment fixes strain</text>
<rect x="60" y="200" width="200" height="60" rx="6" fill="#9b6bb5" fill-opacity="0.25" stroke="#888888" />
<text x="160" y="225" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#888888">3. Unload</text>
<text x="160" y="243" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">temporary shape, T below transition</text>
<line x1="260" y1="90" x2="432" y2="90" stroke="#888888" stroke-width="2" />
<polygon points="440,90 430,85 430,95" fill="#888888" />
<line x1="540" y1="120" x2="540" y2="192" stroke="#888888" stroke-width="2" />
<polygon points="540,200 535,190 545,190" fill="#888888" />
<line x1="440" y1="230" x2="268" y2="230" stroke="#888888" stroke-width="2" />
<polygon points="260,230 270,225 270,235" fill="#888888" />
<line x1="160" y1="200" x2="160" y2="128" stroke="#d9822b" stroke-width="2" />
<polygon points="160,120 155,130 165,130" fill="#d9822b" />
<text x="172" y="165" font-family="sans-serif" font-size="11" fill="#888888">4. Reheat: recovery</text>
</svg>

#### Quantifying Performance

For cycle $N$, with $\varepsilon_m$ the maximum programmed strain, $\varepsilon_u(N)$ the strain after unloading and $\varepsilon_p(N)$ the strain after recovery:

$$R_f(N)=\frac{\varepsilon_u(N)}{\varepsilon_m},\qquad
R_r(N)=\frac{\varepsilon_u(N)-\varepsilon_p(N)}{\varepsilon_u(N)-\varepsilon_p(N-1)}$$

The shape fixity ratio $R_f$ measures how well the temporary shape is held. The shape recovery ratio $R_r$ measures how completely the permanent shape returns. Constrained recovery tests additionally give the recovery stress and the work output $W=\int\sigma\,d\varepsilon$.

**Example:** $\varepsilon_m=0.50$, $\varepsilon_u=0.48$, $\varepsilon_p=0.01$, $\varepsilon_p(N-1)=0$ gives $R_f=0.96$ and $R_r\approx0.98$.

#### Molecular and Network Design

- **Rubbery modulus and crosslink density:** by rubber elasticity, the rubbery plateau modulus is $E'_r\approx3\nu RT$, where $\nu$ is crosslink density in mol/m³ and $R=8.314\ \text{J mol}^{-1}\text{K}^{-1}$. Example: $E'_r=10$ MPa at 343 K gives $\nu\approx1170\ \text{mol/m}^3$. Higher $\nu$ increases recovery stress and recovery ratio but limits the achievable programming strain.
- **Modulus contrast:** the ratio of glassy to rubbery modulus, $E_g/E_r$, controls fixity. Ratios of two to three orders of magnitude are typical for good fixity.
- **Transition selection:** $T_g$ is tuned by monomer chemistry, crosslinker content and plasticizers. For biomedical devices, a transition near body temperature allows deployment on warming.
- **Time–temperature dependence:** recovery speed depends on temperature relative to $T_g$. The Williams–Landel–Ferry (WLF) shift factor is:

$$\log_{10}a_T=\frac{-C_1\,(T-T_{ref})}{C_2+(T-T_{ref})}$$

With the commonly quoted "universal" constants $C_1=17.44$ and $C_2=51.6$ K referenced to $T_g$, a temperature 20 K above $T_g$ shortens relaxation times by a factor of about $7\times10^4$. Real materials deviate, so measured shift factors should be used for design.

#### Variants of the Shape Memory Effect

- **Semicrystalline SMPs:** crystallization of the switching segment (melting temperature $T_m$) fixes the shape, giving sharper transitions than glass transitions.
- **Triple- and multi-shape SMPs:** two separated transitions, or a broad one, allow sequential recovery in a defined order.
- **Two-way (reversible) SME:** semicrystalline networks under constant load can lengthen on cooling (crystallization-induced elongation) and contract on heating, and LCEs reverse without external load.
- **Non-thermal triggering:** light (photothermal fillers or photoreactive groups), water or solvent (plasticization lowers $T_g$), electric current (Joule heating in conductive composites) and alternating magnetic fields (induction heating of embedded particles).
- **SMP composites:** fibres, nanoparticles and conductive fillers raise stiffness and recovery stress, or add heating and sensing functions.

#### Heating Budget (Illustrative)

For a 1 g polymer part with specific heat $c\approx1.8\ \text{J/(g·K)}$ heated by $\Delta T=40$ K, the minimum energy is $Q=mc\Delta T\approx72$ J. At 5 W of Joule heating the lower bound is about 14 s, before losses to the surroundings. Thin geometries equilibrate sooner because the thermal diffusion time scales as $t_{th}\approx h^2/\alpha$. With thermal diffusivity $\alpha\approx10^{-7}\ \text{m}^2/\text{s}$ and thickness $h=1$ mm, $t_{th}\approx10$ s.

### Shape Memory Alloys and AM of NiTi

#### Physics

NiTi transforms between a cubic B2 austenite and a monoclinic B19' martensite (an intermediate R-phase can appear). Characteristic temperatures are martensite start and finish ($M_s$, $M_f$) and austenite start and finish ($A_s$, $A_f$). Two behaviours are exploited:

- **Shape memory effect:** deform in the martensitic state, then heat above $A_f$ to recover. Recoverable strain is typically up to about 6–8 %, with recovery stresses in the hundreds of MPa (typical ranges, composition and processing dependent).
- **Superelasticity:** above $A_f$, stress induces martensite, which reverts on unloading. This gives large recoverable strain and hysteretic energy dissipation, useful for damping and energy-absorbing lattices.

Stress and temperature are coupled through the Clausius–Clapeyron relation for stress-induced martensite:

$$\frac{d\sigma}{dT}=-\frac{\rho\,\Delta H}{T_0\,\varepsilon_{tr}}$$

Using $\rho\approx6450\ \text{kg/m}^3$, latent heat $\Delta H\approx20\ \text{kJ/kg}$, $T_0=300$ K and transformation strain $\varepsilon_{tr}=0.06$, the magnitude is about 7 MPa/K, which is consistent with commonly reported values. Raising the operating temperature by 10 K above $A_f$ therefore raises the stress required for transformation by about 70 MPa.

#### Laser Powder Bed Fusion of NiTi

Key process considerations:

- **Volumetric energy density:** $E_v=\dfrac{P}{v\,h\,t}$ with laser power $P$, scan speed $v$, hatch spacing $h$ and layer thickness $t$. For $P=200$ W, $v=1000$ mm/s, $h=0.1$ mm and $t=0.03$ mm, $E_v\approx67\ \text{J/mm}^3$. Optimal windows are machine-, powder- and alloy-specific.
- **Composition control:** nickel evaporates preferentially from the melt pool. Because transformation temperatures are very sensitive to nickel content (changes of the order of 0.1 at.% Ni can shift them by roughly 10 K or more), process parameters effectively set the actuation temperature.
- **Microstructure and heat treatment:** texture, grain size, dislocation density and Ni$_4$Ti$_3$ precipitates (formed on ageing nickel-rich material) shift transformation temperatures, widen hysteresis and can induce the R-phase. Post-build heat treatment is commonly used to tune them.
- **Defects:** lack of fusion, keyholing porosity and residual stress degrade fatigue life and functional stability.
- **Applications of lattices:** printed NiTi lattices combine superelastic recovery with tailored stiffness for implants and energy absorbers.

Recent reviews cover 4D-printed NiTi, including composite designs, structural optimization and applications in morphing aerospace structures and biomedical implants.

### Actuation Mechanisms Beyond the Shape Memory Effect

#### Bilayer Bending (Timoshenko Model)

A bilayer in which layer 1 develops a mismatch strain $\Delta\varepsilon$ relative to layer 2 (by thermal expansion, swelling or pre-strain release) bends to a uniform curvature:

$$\kappa=\frac{6\,\Delta\varepsilon\,(1+m)^2}{h\left[3(1+m)^2+(1+mn)\left(m^2+\dfrac{1}{mn}\right)\right]},\quad m=\frac{h_1}{h_2},\ n=\frac{E_1}{E_2},\ h=h_1+h_2$$

The layer that strains more ends up on the convex side. For equal thicknesses and moduli the expression reduces to $\kappa=3\Delta\varepsilon/(2h)$. A hinge of length $L_h$ turns through $\theta=\kappa L_h$, so the required hinge length for a target fold angle is $L_h=\theta/\kappa$.

For isotropic free swelling with volumetric swelling ratio $Q=V/V_0$, the linear strain is $\varepsilon_s=Q^{1/3}-1$. Example: $Q=1.5$ gives $\varepsilon_s\approx14.5\%$.

**Example:** two 0.5 mm layers of equal modulus with $\Delta\varepsilon=0.10$ give $\kappa=150\ \text{m}^{-1}$ (radius about 6.7 mm). A 2 mm hinge folds by about 17°, and a 90° fold needs a hinge about 10.5 mm long.

Diffusion-driven swelling responds on a timescale $t_{sw}\approx h^2/D$ where $D$ is the effective (poroelastic) diffusion coefficient. With $D\approx10^{-10}\ \text{m}^2/\text{s}$ [order-of-magnitude, material dependent], a 0.5 mm layer needs about 2500 s while a 50 µm layer needs about 25 s. Thickness is therefore the primary tool for setting response speed in hydrogels.

#### Anisotropic Swelling by Printed Alignment

Direct ink writing of hydrogel inks containing stiff anisotropic fillers (for example cellulose fibrils) aligns the filler along the print path through shear flow. The aligned direction swells less than the transverse direction, so the printed raster pattern encodes the bending direction and curvature. Orthogonal layer pairs form bilayers, and different print angles give twisting, folding and doubly curved shapes (as demonstrated by Gladman et al.).

#### Liquid Crystal Elastomers

Liquid crystal elastomers (LCEs) combine a lightly crosslinked network with mesogens that carry nematic order. On heating through the nematic–isotropic transition temperature $T_{NI}$ (or on light-induced order loss), order drops and the network contracts along its director. In the ideal neo-classical model the spontaneous contraction ratio along the director is:

$$\lambda_m=\left(\frac{\ell_\parallel}{\ell_\perp}\right)^{1/3}$$

where $\ell_\parallel/\ell_\perp$ is the backbone anisotropy of the ordered state relative to the isotropic state. Reversible actuation strains of tens of percent are reported. The key AM advantage is that the director is set by the process:

- **Direct ink writing:** extrusion in the nematic state aligns mesogens along the nozzle path, and the network is then photo-crosslinked to lock the order. Extrusion above $T_{NI}$ gives isotropic or polydomain material that needs an additional alignment step. Printed paths therefore define both the actuation direction and, through patterns, shapes such as bending or conical (doubly curved) deformation.
- **Vat photopolymerization and inkjet:** alignment by surface layers, fields or flow, with spatially varying director patterns (voxelated LCEs).

#### Magnetic Soft Composites

Elastomers loaded with hard-magnetic particles carry a magnetization $\mathbf M$ per unit volume and respond to a magnetic field $\mathbf B$ with a torque density $\mathbf M\times\mathbf B$. Programming the magnetization direction voxel by voxel during printing (nozzle field or post-print magnetization) turns a flat printed sheet into a three-dimensional shape under an applied field. Actuation is fast and untethered but needs the field to be present and gives modest forces.

### Comparison of Active Material Classes

Values are typical orders of magnitude and vary strongly with formulation and test conditions.

| Class | Recoverable or actuation strain | Stress or force capability | Response time | Reversibility | Notable limits |
| --- | --- | --- | --- | --- | --- |
| SMP (thermal) | Tens to several hundred % | About 0.1–10 MPa recovery stress | Seconds to minutes (heat transfer limited) | One-way (two-way variants) | Low stress, creep, transition temperature set by chemistry |
| SMA (NiTi) | Up to about 6–8 % | About 200–800 MPa recovery stress | Seconds (heating limited), fast cooling is slow | Yes with biasing load | Processing sensitivity, cost, fatigue |
| LCE | Tens of % | About 0.1–1 MPa | Seconds to minutes | Yes | Limited stress, alignment control, resin availability |
| Hydrogel | Large swelling strain | kPa to low MPa | Minutes to hours (diffusion limited) | Yes | Slow, weak, environment dependent |
| Magnetic soft composite | Large deflection | Torque-based, modest forces | Milliseconds to seconds | Yes while field applied | Needs field source, particle loading |

### Printing Processes and Programming Strategies

| Process | Materials | Programming strategy | Specific issues |
| --- | --- | --- | --- |
| FFF | Thermoplastic SMPs (polyurethane, polycaprolactone, polylactic acid blends), filled filaments | Print-induced molecular orientation and frozen-in stress; multimaterial hinges; printing in the temporary shape | Layer bonding, anisotropic recovery, orientation-driven shrinkage, porosity |
| DIW | Hydrogel, LCE, composite and silicone inks | Shear-aligned fillers and mesogens, multimaterial rasters, field alignment | Rheology (shear thinning and yield stress), nozzle clogging, cure after deposition |
| DLP / SLA | Photocurable acrylates, hydrogels, LCE resins | Grayscale exposure for crosslink and modulus gradients, multimaterial vats, field alignment | Oxygen inhibition, resin viscosity, cure shrinkage, limited multimaterial switching |
| Material jetting | Photopolymer digital materials | Voxel-level mixing for graded $T_g$ and modulus, bilayers | Narrow material set, limited maximum strain |
| LPBF / DED | NiTi and other SMAs | Composition control, scan strategy, heat treatment, lattice design | Ni loss, residual stress, porosity, transformation temperature drift |
| Two-photon polymerization | Micro-scale responsive polymers and hydrogels | Sub-micron structures with fast response due to thickness | Small volumes, material choice |

Two printing philosophies are common:

- **Print the permanent shape, then program:** printing produces the final geometry, which is then deformed through the thermomechanical cycle. This is typical for SMP and SMA devices (stents, deployable structures).
- **Print the temporary or flat shape and let the structure transform:** self-folding sheets, bilayer actuators and LCE sheets are printed flat and morph on exposure to the stimulus, so that the programming is built into the print.

### Design and Modelling

#### Design Encoding Parameters

- **Geometry:** hinge length, thickness ratio, slit and cut patterns, lattice unit cells.
- **Material distribution:** stiff and soft regions, graded crosslink density, multimaterial patterns.
- **Orientation:** raster angle, director field, fibre or magnetization direction.
- **Stored energy:** pre-strain, constrained shrinkage, residual stress.
- **Timing:** thickness (diffusion), transition temperature sequence, heating geometry.

#### Constitutive Modelling

Finite element simulation of 4D printed structures uses models that split strain additively:

$$\boldsymbol\varepsilon=\boldsymbol\varepsilon_e+\boldsymbol\varepsilon_{th}+\boldsymbol\varepsilon_{sw}+\boldsymbol\varepsilon_{s}$$

with elastic, thermal, swelling and stored (shape memory or viscoelastic) parts. Typical model families:

- **Thermo-viscoelastic multi-branch models and frozen-fraction models** for SMPs, where a phase fraction frozen at low temperature stores strain and releases it on heating.
- **Phase-transformation models** for SMAs (for example Boyd–Lagoudas, Auricchio types, usually implemented as user material subroutines).
- **Network and nematic models** for LCEs, with the director field as an input.
- **Poroelastic and Flory–Rehner type models** for hydrogels.
- **Reduced-order models:** bilayer and hinge formulae (above) for quick design, followed by full simulation.

Inverse design chooses the printed pattern that produces a target shape, using optimization, topology methods and increasingly machine learning surrogates trained on simulations.

#### Working Example: Design Calculator

```python
import numpy as np

R = 8.314

def bilayer_curvature(d_eps, h1, h2, E1, E2):
    """Timoshenko bilayer; layer 1 strains more by d_eps and ends up convex."""
    m, n = h1 / h2, E1 / E2
    h = h1 + h2
    return 6 * d_eps * (1 + m)**2 / (h * (3 * (1 + m)**2 + (1 + m * n) * (m**2 + 1 / (m * n))))

def swelling_strain(Q):
    return Q ** (1 / 3) - 1

def fixity_recovery(eps_m, eps_u, eps_p, eps_p_prev=0.0):
    return eps_u / eps_m, (eps_u - eps_p) / (eps_u - eps_p_prev)

def wlf_log_aT(T, Tref, C1=17.44, C2=51.6):
    return -C1 * (T - Tref) / (C2 + T - Tref)

def crosslink_density(E_rubbery, T):
    return E_rubbery / (3 * R * T)

def clausius_clapeyron_slope(rho, dH, T0, eps_tr):
    return rho * dH / (T0 * eps_tr)

k = bilayer_curvature(0.10, 0.5e-3, 0.5e-3, 1.0, 1.0)
print("bilayer curvature = %.0f 1/m (radius %.1f mm)" % (k, 1e3 / k))
print("fold angle, 2 mm hinge = %.1f deg" % np.degrees(k * 2e-3))
print("hinge length for 90 deg = %.1f mm" % (np.radians(90) / k * 1e3))
print("swelling strain, Q=1.5: %.3f" % swelling_strain(1.5))
print("Rf, Rr =", [round(x, 3) for x in fixity_recovery(0.50, 0.48, 0.01)])
print("WLF factor at Tg+20 K: %.1e" % 10**(-wlf_log_aT(20, 0)))
print("crosslink density = %.0f mol/m^3" % crosslink_density(10e6, 343))
print("NiTi CC slope = %.1f MPa/K" % (clausius_clapeyron_slope(6450, 2e4, 300, 0.06) / 1e6))
print("thermal time (1 mm, 1e-7 m^2/s) = %.0f s" % (1e-3**2 / 1e-7))
print("swelling time (0.5 mm / 50 um, D=1e-10) = %.0f s / %.0f s" % (0.5e-3**2 / 1e-10, 50e-6**2 / 1e-10))
```

**Output**

```plaintext
bilayer curvature = 150 1/m (radius 6.7 mm)
fold angle, 2 mm hinge = 17.2 deg
hinge length for 90 deg = 10.5 mm
swelling strain, Q=1.5: 0.145
Rf, Rr = [0.96, 0.979]
WLF factor at Tg+20 K: 7.4e+04
crosslink density = 1169 mol/m^3
NiTi CC slope = 7.2 MPa/K
thermal time (1 mm, 1e-7 m^2/s) = 10 s
swelling time (0.5 mm / 50 um, D=1e-10) = 2500 s / 25 s
```

These are first-order estimates from idealized formulas. Large deformations, finite hinge width, viscoelasticity and non-uniform stimulus penetration require full simulation and experimental calibration.

### Design and Production Workflow

```mermaid
flowchart TD
    A["Define target: shapes, forces, trigger, timing, environment"] --> B{"Mechanism choice"}
    B -- "Large strain, low cost, moderate force" --> C["SMP: select Tg or Tm and network"]
    B -- "High force, compact, biocompatible" --> D["SMA: NiTi composition and heat treatment"]
    B -- "Reversible, repeated actuation" --> E["LCE, hydrogel or magnetic composite"]
    C --> F["Encode response: hinges, bilayers, crosslink gradients, pre-strain"]
    D --> F
    E --> F
    F --> G["Simulate: reduced-order model, then finite element"]
    G --> H{"Meets target shape and timing?"}
    H -- "No" --> I["Adjust thickness, hinge, material map, orientation"]
    I --> F
    H -- "Yes" --> J["Print: select process and parameters"]
    J --> K["Post-process: cure, clean, heat treat"]
    K --> L{"Programming needed?"}
    L -- "Yes (SME)" --> M["Thermomechanical programming: heat, deform, cool, unload"]
    L -- "No (bilayer, LCE, magnetic)" --> N["Apply stimulus"]
    M --> N
    N --> O["Characterize: fixity, recovery, stress, cycling, fatigue"]
```

### Applications

- **Biomedical devices:** SMP and NiTi stents and occluders that are compressed for delivery and deploy in the body, patient-specific implants and scaffolds, and drug-delivery devices that open on warming.
- **Aerospace and deployable structures:** hinges, booms and antennas that stow compactly and deploy once heated, and morphing components made from NiTi.
- **Soft robotics:** LCE and magnetic actuators for grippers, crawlers and artificial muscles, and hydrogel actuators for humidity or water sensing.
- **Adaptive architecture and packaging:** flat-pack self-assembling or folding forms and humidity-responsive surfaces.
- **Mechanical metamaterials and energy absorption:** lattices with switchable stiffness, and superelastic NiTi lattices that absorb impact and recover.
- **Electronics:** printed conductive heaters and traces that integrate triggering and sensing into the structure.
- **Anti-counterfeiting and information storage:** shape-encoded or temperature-triggered markings.

### Defects, Failure Modes and Troubleshooting

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Low shape fixity | Programming temperature too low or cooling too fast under no constraint, low modulus contrast, transition too broad | Program above transition, cool under constraint, increase glassy modulus or sharpen the transition |
| Incomplete recovery | Permanent plastic deformation, excessive programming strain, creep, low crosslink density, anisotropic printed defects | Reduce strain, raise crosslink density, optimize the print for isotropy |
| Uncontrolled warping on heating | Frozen-in orientation and residual stress from printing (particularly FFF) | Anneal before programming, adjust print temperature and speed, or design for it |
| Slow or uneven response | Thick sections, poor heat or solvent transport, uneven stimulus | Thin features, internal heaters, conductive fillers, perforated geometries |
| Cracking at hinges | Strain concentration, brittle layer, poor interlayer adhesion | Fillets, tougher resin, optimize layer bonding |
| Drifting transformation temperature (SMA) | Ni loss, process variation, heat treatment variation | Control powder composition and parameters, calibrate with calorimetry, heat treat |
| Functional fatigue | Accumulated defects, dislocations and residual martensite on cycling | Training cycles, stress limits, microstructure control |
| Heating damages the part or surroundings | Transition temperature too high for the environment | Lower $T_{trans}$, localized heating, thermal insulation |
| Hydrogel swells unevenly or delaminates | Mismatched swelling of layers, weak interfaces | Interpenetrating or covalent interfaces, graded composition |

### Characterization and Standards

- **Thermal analysis:** differential scanning calorimetry (DSC) for $T_g$, $T_m$ and SMA transformation temperatures, and dynamic mechanical analysis (DMA) for storage modulus, tan δ and transition breadth.
- **Shape memory tests:** cyclic thermomechanical tests in a tensile or bending frame with a temperature chamber (free strain recovery and constrained stress recovery), plus digital image correlation for full-field strain.
- **Actuation tests:** curvature or fold angle versus time and temperature (or humidity, field), blocking force and work output, cycle life.
- **Microstructure:** X-ray diffraction for NiTi phases, electron microscopy for grain structure and precipitates, polarized optical microscopy and X-ray scattering for LCE order, and tomography for porosity.
- **Standards:** ISO/ASTM 52900 for AM terminology. For nickel–titanium alloys, ASTM F2004 (transformation temperatures by DSC), ASTM F2082 (bend and free recovery) and ASTM F2516 (tension testing) are commonly used. Test standards specific to 4D printed polymers are not established, so test protocols must be reported in full (programming temperature, rates, strains, cooling method, hold times) [Unverified for newly issued standards; check current ASTM and ISO catalogues].

### Challenges and Outlook

- **Repeatability and lifetime:** cyclic stability, creep and functional fatigue are not well characterized for printed parts, and mechanical datasets are sparse.
- **Speed and force:** thermally driven systems are slow to cool, and hydrogels are slow and weak. Increasing power density without damaging the material is an open problem.
- **Multi-stimulus and sequencing:** reliably ordering multiple recovery steps, and avoiding crosstalk between triggers.
- **Design tools:** inverse design and simulation that capture print-induced anisotropy, defects and viscoelasticity.
- **Scale and qualification:** certification for medical and aerospace use requires validated process windows and long-term data.
- **Sustainability:** recyclable and degradable SMPs and reprocessable dynamic networks, since permanent crosslinks hinder recycling.
- **Integration:** embedded sensing, control and energy delivery so that structures can sense and adapt autonomously.

### Safety Considerations

- Photopolymer resins, photoinitiators and uncured acrylates are skin sensitizers. Use gloves, ventilation and appropriate waste handling.
- Joule-heated devices and heated programming equipment pose burn and electrical hazards.
- Metal powders (including nickel-containing powders for NiTi) require explosion, inhalation and skin-contact controls. Nickel is a sensitizer, so biomedical devices need validated surface treatment and biocompatibility testing.
- Magnetic composites near strong fields present projectile and pinch hazards.
- Stored-energy structures can release suddenly during recovery, so use guards in testing.

**Conclusion**

4D printing combines the geometric freedom of AM with materials whose response is time- and stimulus-dependent. Shape memory structures store a programmed deformation and release it on demand, with SMPs offering large strains at low stress and SMAs offering small strains at high stress. Swelling, thermal-mismatch, LCE and magnetic mechanisms provide reversible alternatives, and the printing process itself (hinge geometry, material gradients, alignment and pre-strain) encodes the response. Practical design rests on simple, testable relationships (bilayer curvature, fixity and recovery ratios, transport timescales, Clausius–Clapeyron coupling for alloys) followed by simulation and calibrated experiments. The main barriers to wider use are reliability, response speed and force, and the lack of standardized qualification.

**Key Literature**

- Tibbits, "The emergence of 4D printing" (TED talk, 2013) and "4D printing: multi-material shape change," *Architectural Design* 84, 116 (2014).
- Ge, Qi and Dunn, "Active materials by four-dimension printing," *Applied Physics Letters* 103, 131901 (2013).
- Ge et al., "Multimaterial 4D printing with tailorable shape memory polymers," *Scientific Reports* 6, 31110 (2016).
- Gladman et al., "Biomimetic 4D printing," *Nature Materials* 15, 413 (2016).
- Ware et al., "Voxelated liquid crystal elastomers," *Science* 347, 982 (2015).
- Kotikian et al., "3D printing of liquid crystal elastomeric actuators with spatially programed nematic order," *Advanced Materials* 30, 1706164 (2018).
- Kim et al., "Printing ferromagnetic domains for untethered fast-transforming soft materials," *Nature* 558, 274 (2018).
- Elahinia et al., "Fabrication of NiTi through additive manufacturing: A review," *Progress in Materials Science* 83, 630 (2016).
- Kuang et al., "Advances in 4D printing: materials and applications," *Advanced Functional Materials* 29, 1805290 (2019).
- Timoshenko, "Analysis of bi-metal thermostats," *Journal of the Optical Society of America* 11, 233 (1925).
- Recent reviews of 4D-printed shape memory polymers, 4D printing of liquid crystal elastomers and 4D printing of NiTi (published in 2025–2026) for current developments.

**Related Topics**

- Thermo-viscoelastic and multi-branch constitutive models for shape memory polymers
- Phase transformation models and user material subroutines for shape memory alloys
- Liquid crystal elastomer chemistry, alignment methods and voxelated director patterns
- Hydrogel actuators: poroelasticity, anisotropic swelling and humidity-responsive composites
- Magnetic soft materials and programmable magnetization (see field-assisted assembly)
- Origami and kirigami design for self-folding structures
- Inverse design and machine learning for programmable matter
- Mechanical metamaterials with tunable stiffness and mechanical memory
- Superelastic NiTi lattices for energy absorption and implants
- Functional fatigue and cyclic stability of shape memory alloys and polymers
- Embedded sensing, heating and control for self-actuating structures
- Recyclable and dynamic-network shape memory polymers
- Qualification and standards for medical and aerospace shape memory devices