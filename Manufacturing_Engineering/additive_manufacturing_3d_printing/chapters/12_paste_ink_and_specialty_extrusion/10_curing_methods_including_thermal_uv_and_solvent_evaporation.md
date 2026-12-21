## Curing Methods Including Thermal, UV and Solvent Evaporation


### Introduction and Scope

Paste and ink extrusion (also called Direct Ink Writing, DIW, robocasting, or syringe-based extrusion) deposits a **viscoelastic ink** through a nozzle. The ink must flow under shear and then recover quickly into a shape-holding state. This behavior comes from a **yield stress**, the minimum stress needed to make the ink flow. Even with a high yield stress, the as-printed "green" structure is soft, so it needs a secondary **solidification (curing)** mechanism to become a durable part.

Curing in extrusion-based additive manufacturing falls into three main families:

- **Solvent evaporation:** physical hardening by removing a volatile liquid. No covalent network forms.
- **Thermal curing:** heat drives crosslinking, gelation, or consolidation (sintering).
- **UV (photo) curing:** light generates reactive species that polymerize monomers or oligomers within seconds.

**Key Points**

- Curing must be **timed against the print process**: too early causes nozzle clogging and weak interlayer bonds, too late causes slumping and sagging.
- The curing mechanism determines shrinkage, residual stress, mechanical properties, and which fillers are usable.
- Many production workflows combine mechanisms, such as UV for shape fixation followed by thermal post-cure, or solvent drying followed by debinding and sintering.
- All numerical values in this reference are typical starting points. Real behavior varies with formulation, geometry, and equipment.

### Classification of Solidification Mechanisms

| Mechanism | Driving Force | Reversible? | Typical Ink Systems | Timescale |
| --- | --- | --- | --- | --- |
| Solvent evaporation | Vapor pressure gradient | Yes (re-dissolvable) | Polymer solutions (PLA in dichloromethane), ceramic or metal pastes with binders, conductive inks | Seconds to hours |
| Thermal crosslinking | Heat, thermal initiator or catalyst | No | Epoxy, silicone (platinum-catalyzed), polyurethane, phenolic | Minutes to hours |
| Thermal gelation | Temperature change | Yes | Pluronic F127, gelatin, agarose, methylcellulose | Seconds to minutes |
| UV photopolymerization | Photon absorption by photoinitiator | No | Acrylates, thiol-ene, cationic epoxides, GelMA, PEGDA | Milliseconds to minutes |
| Ionic crosslinking | Ion diffusion (e.g., Ca²⁺) | Often | Alginate | Seconds to minutes |
| Moisture cure | Atmospheric water | No | RTV silicone, polyurethane | Hours to days |
| Sintering | Diffusion at high temperature | No | Ceramic, metal, glass pastes | Hours |

This reference focuses on the first three physical and chemical routes in detail, and touches on the others where they interact with them.

### Solvent Evaporation

#### Mechanism and Physics

Solvent evaporation hardens an ink by removing a volatile carrier liquid. The remaining solids (polymer chains, ceramic particles, metal particles) pack together and form a rigid network. No chemical reaction is required, although the final part may later be crosslinked or sintered.

Drying has two coupled steps: **transport of solvent to the surface** (diffusion through the ink) and **removal from the surface** (convective mass transfer into the surrounding gas).

Diffusion inside the filament follows Fick's second law:

$$\frac{\partial c}{\partial t} = D\,\frac{\partial^2 c}{\partial x^2}$$

where $c$ is solvent concentration and $D$ is the solvent diffusion coefficient. A scaling estimate for diffusion-limited drying time over a characteristic length $L$ is:

$$t_{dry} \sim \frac{L^2}{D}$$

Surface removal is commonly modeled as:

$$J = k_m\,(\rho_s - \rho_\infty)$$

where $J$ is mass flux, $k_m$ is the gas-phase mass transfer coefficient, $\rho_s$ is solvent vapor density at the surface (set by vapor pressure), and $\rho_\infty$ is vapor density in the bulk gas. The fundamental kinetic limit is given by the Hertz-Knudsen relation:

$$J = \alpha_e\,\frac{P_{sat} - P_\infty}{\sqrt{2\pi M R T}}$$

where $\alpha_e$ is the evaporation coefficient, $P_{sat}$ and $P_\infty$ are the saturation and ambient partial pressures, $M$ is molar mass, $R$ is the gas constant, and $T$ is temperature.

#### Drying Stages

1. **Constant-rate period:** the surface stays wet and the evaporation rate is limited by the gas side (airflow, humidity, temperature).
2. **Falling-rate period:** the surface dries or skins over and the rate is limited by internal diffusion, which is much slower.
3. **Residual solvent period:** trace solvent remains trapped, especially with high-boiling solvents or dense polymer skins. It is removed by extended or heated vacuum drying.

#### Capillary Stress and Shrinkage

As liquid menisci retreat between particles, capillary pressure pulls particles together:

$$P_c = \frac{2\gamma\cos\theta}{r}$$

where $\gamma$ is surface tension, $\theta$ is contact angle, and $r$ is pore radius. For water ($\gamma \approx 0.072\ \text{N/m}$) in a pore of radius $0.1\ \mu\text{m}$ with $\theta \approx 0$, $P_c \approx 1.4\ \text{MPa}$. This stress is large enough to crack weakly bonded green bodies.

If solid volume is conserved and shrinkage is isotropic, the linear shrinkage from solids volume fraction $\phi_0$ to $\phi_f$ is:

$$\epsilon_L = 1 - \left(\frac{\phi_0}{\phi_f}\right)^{1/3}$$

In printed parts, shrinkage is constrained by the substrate and by previously dried layers, so it is rarely isotropic. The constraint produces stress gradients, warping, and cracking.

#### Solvent Selection

| Solvent | Approx. Boiling Point (°C) | Approx. Vapor Pressure at 20–25 °C | Typical Use |
| --- | --- | --- | --- |
| Dichloromethane | 40 | ~47 kPa | Fast-flashing polymer solutions (PLA, PLGA) |
| Acetone | 56 | ~25 kPa | Polymer solutions, binary solvent systems |
| Ethanol | 78 | ~6 kPa | Ceramic pastes, cosolvent |
| Water | 100 | ~2.3 kPa | Hydrogels, aqueous ceramic pastes |
| N,N-Dimethylformamide | 153 | ~0.4 kPa | Slow-drying polymer and nanocomposite inks |
| Ethylene glycol | 197 | very low | Humectant, slows drying |
| N-Methyl-2-pyrrolidone | 202 | ~0.04 kPa | Low-volatility solvent for polymer inks |
| Terpineol | ~219 | very low | Vehicle for screen-printing-style ceramic and metal pastes |
| Glycerol | 290 | negligible | Humectant for aqueous inks |

Values are approximate and temperature dependent. Check a current safety data sheet before use.

Selection principles:

- **Fast-flashing solvents** (dichloromethane, acetone) give rapid shape fixation, but they increase the risk of nozzle drying and weak interlayer fusion.
- **Binary solvent systems** blend a volatile solvent for rapid setting with a less volatile cosolvent that keeps the surface tacky long enough for layers to fuse.
- **High-boiling vehicles** suit pastes that must stay workable for long print times, but they require a dedicated drying or burnout step.

#### Defects and Mitigation

| Defect | Cause | Mitigation |
| --- | --- | --- |
| Nozzle tip clogging | Solvent evaporates at the orifice | Use a cosolvent or humectant, purge between segments, humidify the tip region, avoid long idle moves |
| Skin formation, trapped solvent | Surface dries faster than interior | Slow the drying rate, use a staged humidity schedule |
| Cracking | Capillary stress exceeds green strength | Raise binder content, slow drying, dry at high humidity first |
| Warping or curling | Differential shrinkage between layers | Use a lower and more uniform drying rate, add a sacrificial base layer, print with a heated bed set below the boiling point |
| Poor interlayer adhesion | Previous layer too dry before the next is deposited | Match print speed to drying kinetics, use less volatile cosolvent |
| Bubbles or voids | Solvent boils inside the filament | Keep temperature well below the solvent boiling point, degas the ink |

#### Process Control Options

- Enclosed build chamber with controlled temperature and relative humidity.
- Directed airflow across the print region (fans, air knives) to accelerate surface drying.
- Printing into an immiscible oil bath or support gel to suppress evaporation during printing, followed by controlled drying.
- Stepwise drying schedules for ceramics, for example a high-humidity hold followed by progressive reduction of humidity.
- Vacuum or desiccator drying for final residual solvent removal.

#### Metal and Ceramic Pastes

For particle-laden pastes, solvent evaporation produces a **green body** held together by a polymeric binder (such as polyvinyl alcohol, methylcellulose, or polyvinyl butyral). After drying, the sequence continues with:

1. **Binder burnout (debinding)**, typically a slow thermal ramp through roughly 300–600 °C.
2. **Sintering** at high temperature (often 1200–1600 °C for oxide ceramics).

Conductive silver nanoparticle inks follow a similar logic at lower temperature: solvent evaporation at roughly 60–120 °C, then thermal sintering at roughly 150–250 °C. Photonic or laser sintering is an alternative for heat-sensitive substrates.

**Example**

A filament of effective half-thickness $L = 200\ \mu\text{m}$ drying from all surfaces, with a solvent diffusion coefficient in the polymer matrix of $D = 10^{-10}\ \text{m}^2/\text{s}$ (illustrative):

$$t_{dry} \sim \frac{L^2}{D} = \frac{(2\times10^{-4})^2}{10^{-10}} = 400\ \text{s}$$

**Output**

Roughly 400 s (about 7 minutes) is the order-of-magnitude diffusion time. This shows why thin filaments can set within seconds while thicker sections or low-diffusivity matrices need far longer. It is an order-of-magnitude estimate only, and real drying depends on the changing diffusivity as the ink dries.

### Thermal Curing

#### Chemistries

Thermal curing uses heat to initiate or accelerate irreversible crosslinking:

- **Epoxy-amine and epoxy-anhydride:** step-growth polymerization. Staged cures (low-temperature gelation followed by high-temperature post-cure) are common.
- **Addition-cure silicones:** platinum-catalyzed hydrosilylation between vinyl-functional and hydride-functional siloxanes. Widely used in DIW with fumed silica as a rheology modifier. Cure temperatures are typically 80–150 °C, depending on the product. Consult the manufacturer's datasheet for exact schedules.
- **Free-radical thermosets:** acrylates, methacrylates, and unsaturated polyesters initiated by peroxides or azo initiators such as AIBN.
- **Polyurethanes:** isocyanate-polyol reactions, with latent or blocked isocyanates for pot-life control.
- **High-performance thermosets:** phenolics, cyanate esters, benzoxazines, and bismaleimides, which are used for high-temperature composites.
- **Thermal gelation of physical gels:** Pluronic F127 (aqueous solutions of roughly 20–30 wt% gel on warming and re-liquefy on cooling), and gelatin or agarose (gel on cooling). These are commonly used as fugitive or support inks.
- **Frontal polymerization:** a self-propagating exothermic reaction front, for example in dicyclopentadiene (DCPD) systems. A brief local thermal trigger starts the front, which then sweeps through the printed material using its own reaction heat.

#### Cure Kinetics

The reaction rate constant follows the Arrhenius law:

$$k = A\,e^{-E_a/(RT)}$$

where $A$ is the pre-exponential factor, $E_a$ is activation energy, $R$ is the gas constant, and $T$ is absolute temperature.

The degree of cure $\alpha$ (from 0 to 1) is measured by differential scanning calorimetry (DSC):

$$\alpha = \frac{\Delta H_t}{\Delta H_{total}}$$

where $\Delta H_t$ is heat released up to time $t$ and $\Delta H_{total}$ is the total reaction enthalpy.

Simple models are:

$$\frac{d\alpha}{dt} = k\,(1-\alpha)^n \quad \text{(n-th order)}$$



$$\frac{d\alpha}{dt} = (k_1 + k_2\,\alpha^m)(1-\alpha)^n \quad \text{(autocatalytic, Kamal-Sourour)}$$

**Temperature sensitivity example:** for $E_a = 60\ \text{kJ/mol}$, raising the cure temperature from 80 °C (353.15 K) to 120 °C (393.15 K) increases $k$ by:

$$\frac{k_{120}}{k_{80}} = \exp\!\left[\frac{E_a}{R}\left(\frac{1}{353.15}-\frac{1}{393.15}\right)\right] \approx 8$$

A 10 °C step from 80 °C to 90 °C gives roughly a 1.8-fold increase, consistent with the common rule of thumb of "rate roughly doubles per 10 °C."

#### Gelation and Vitrification

**Gel point.** For a stoichiometric $A_f + B_g$ step-growth system, the Flory-Stockmayer critical conversion is:

$$p_c = \frac{1}{\sqrt{(f-1)(g-1)}}$$

For a difunctional epoxy ($f=2$) cured with a tetrafunctional amine hardener ($g=4$), $p_c = 1/\sqrt{1 \times 3} \approx 0.577$. Real systems deviate because of cyclization and unequal reactivity.

**Glass transition.** The DiBenedetto equation relates the glass transition temperature $T_g$ to conversion:

$$\frac{T_g - T_{g0}}{T_{g\infty} - T_{g0}} = \frac{\lambda\,\alpha}{1-(1-\lambda)\,\alpha}$$

where $T_{g0}$ is the uncured $T_g$, $T_{g\infty}$ is the fully cured $T_g$, and $\lambda$ is a fitting parameter.

**Vitrification.** When $T_g$ rises to the cure temperature, the network turns glassy and the reaction becomes diffusion-controlled and effectively stalls. The conversion at which this occurs follows from inverting the equation. With $x = (T - T_{g0})/(T_{g\infty} - T_{g0})$:

$$\alpha_v = \frac{x}{\lambda + (1-\lambda)\,x}$$

**Example** (illustrative parameters): $T_{g0} = 250\ \text{K}$, $T_{g\infty} = 400\ \text{K}$, $\lambda = 0.5$, isothermal cure at 80 °C (353.15 K). Then $x \approx 0.688$ and $\alpha_v \approx 0.815$. Curing at 80 °C will stall near 82% conversion, leaving the part under-cured. A post-cure above the target service temperature is required to reach higher conversion and $T_g$.

The TTT (time-temperature-transformation) diagram plots gelation and vitrification times against cure temperature. It is the standard tool for designing multi-stage cure schedules.

#### Heating Strategies for Extrusion Printing

| Strategy | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Oven post-cure | Print cold, cure the whole part in an oven | Uniform, simple, no printer modification | Ink must hold shape unaided until cured; slump risk during ramp |
| Heated build plate | Substrate heated during printing | Anchors first layers, partial cure | Gradient through height, slow for tall parts |
| Heated enclosure | Chamber at elevated temperature | Uniform thermal environment | Reduces pot life in the cartridge if heat transfers back |
| Infrared lamp or hot air | Localized heating at the deposition zone | Layer-by-layer partial cure | Opaque or reflective fillers cause uneven heating |
| Heated nozzle | Triggers cure at or near the nozzle exit | Immediate shape fixation | Clogging if cure initiates inside the nozzle |
| Joule or induction heating | Electrically conductive composites heated directly | Fast, volumetric | Requires conductive filler network |
| Laser or microwave | Focused or volumetric energy | Fast, local | Specialized equipment, safety |
| Frontal polymerization | Local trigger launches a self-propagating front | Very low energy, rapid | Needs a suitable chemistry, front stability depends on geometry and formulation |

#### Rheology and Pot Life

Thermal cure systems begin reacting once mixed, so viscosity drifts upward throughout a print. Key controls:

- **Latent catalysts or inhibitors** that are inactive at room temperature and activated by heat.
- **Two-component inks mixed in-line** with static mixers to avoid pot-life limits.
- **Cooled cartridges** to slow the reaction while the nozzle region is heated.
- **Rheological fillers** (fumed silica, nanoclay) to provide yield stress, so the ink holds shape during the interval before gelation.

Monitor rheology with time sweeps to find the storage modulus $G'$ and loss modulus $G''$ crossover, which is a practical estimate of the gel time.

#### Heat Transfer and Exotherm

For a feature of thickness $L$ and thermal diffusivity $\alpha_{th}$ (about $10^{-7}\ \text{m}^2/\text{s}$ for typical polymers), the thermal equilibration time scales as:

$$\tau \sim \frac{L^2}{\alpha_{th}}$$

A 1 mm feature equilibrates in about 10 s, much faster than most cure reactions, so thin filaments are usually reaction-limited. A 10 mm section needs about 1000 s, so internal temperature lags become significant.

The adiabatic temperature rise from the reaction exotherm is an upper bound:

$$\Delta T_{ad} = \frac{\Delta H_{rxn}\,w_{resin}}{c_p}$$

where $w_{resin}$ is the resin mass fraction and $c_p$ is specific heat. For a neat epoxy-amine with $\Delta H \approx 450\ \text{J/g}$ and $c_p \approx 1.8\ \text{J/(g·K)}$, $\Delta T_{ad} \approx 250\ \text{K}$. Thin filaments dissipate heat quickly, but thick printed sections can overheat, so lower initiator levels, filler loading, or a staged cure reduce the risk.

#### Cure Shrinkage and Residual Stress

Typical volumetric cure shrinkage is roughly 2–6% for epoxies and generally low for addition-cure silicones (verify with the datasheet). If shrinkage after the gel point is constrained, stress can be estimated as:

$$\sigma \approx \frac{E\,\epsilon_{shr}}{1-\nu}$$

With $E = 2\ \text{GPa}$, $\epsilon_{shr} = 1\%$, and $\nu = 0.35$, $\sigma \approx 31\ \text{MPa}$. This ignores stress relaxation and is an upper-bound estimate. Fillers reduce net shrinkage by displacing resin.

#### Thermal Consolidation of Ceramic and Metal Pastes

Thermal debinding and sintering are consolidation steps rather than cures. They matter because they dominate dimensional change: sintering shrinkage of ceramics is often in the range of 15–25% linear, and it must be compensated in the printed design. Heating rates during debinding are kept slow (often a few °C/min) to avoid cracking from gas release.

#### Typical Staged Schedule

A representative two- or three-stage epoxy cure:

1. Gelation stage at moderate temperature (for example 80 °C for 1 h) to fix the shape.
2. Intermediate cure (for example 120 °C for 2 h).
3. Post-cure above the target $T_g$ (for example 150 °C for 2 h) to maximize conversion.

The exact schedule depends on the resin and hardener and must be determined by DSC and DMA.

#### Cure Kinetics Simulation

```python
import numpy as np
from scipy.integrate import solve_ivp

R = 8.314  # J/(mol*K)

# Illustrative parameters (not measured for any specific resin)
p = {
    "A1": 7.5e4, "E1": 60e3,   # n-th order term
    "A2": 2.5e4, "E2": 50e3,   # autocatalytic term
    "m": 1.0, "n": 2.0,
    "Tg0": 250.0, "Tginf": 400.0, "lam": 0.5,
    "C": 40.0,                 # diffusion-control sharpness
}

def tg_dibenedetto(alpha, p):
    num = p["lam"] * alpha
    den = 1.0 - (1.0 - p["lam"]) * alpha
    return p["Tg0"] + (p["Tginf"] - p["Tg0"]) * num / den

def alpha_vitrification(T, p):
    x = (T - p["Tg0"]) / (p["Tginf"] - p["Tg0"])
    x = np.clip(x, 0.0, 1.0)
    return x / (p["lam"] + (1.0 - p["lam"]) * x)

def rhs(t, y, T, p):
    alpha = np.clip(y[0], 0.0, 1.0)
    k1 = p["A1"] * np.exp(-p["E1"] / (R * T))
    k2 = p["A2"] * np.exp(-p["E2"] / (R * T))
    rate = (k1 + k2 * alpha**p["m"]) * (1.0 - alpha)**p["n"]
    alpha_c = alpha_vitrification(T, p)
    # Diffusion-control factor slows the reaction near vitrification
    f_d = 1.0 / (1.0 + np.exp(p["C"] * (alpha - alpha_c)))
    return [rate * f_d]

def isothermal_cure(T_celsius, hours, p):
    T = T_celsius + 273.15
    sol = solve_ivp(rhs, [0, hours * 3600], [0.0], args=(T, p),
                    dense_output=True, rtol=1e-8, atol=1e-10)
    t = np.linspace(0, hours * 3600, 400)
    return t, sol.sol(t)[0]

for T_c in (80, 120, 150):
    t, a = isothermal_cure(T_c, 4, p)
    print(f"{T_c} C: alpha after 4 h = {a[-1]:.3f}, "
          f"Tg = {tg_dibenedetto(a[-1], p) - 273.15:.1f} C")
```

**Output**

The simulation shows conversion plateauing near the vitrification conversion at each temperature, with higher cure temperatures reaching higher final conversion and $T_g$. Exact numbers depend on the illustrative parameters. Real parameters must be fitted from DSC data.

### UV (Photo) Curing

#### Chemistry

UV curing converts liquid monomers or oligomers to a crosslinked solid when a **photoinitiator (PI)** absorbs light and generates reactive species.

| Chemistry | Reactive Species | Advantages | Limitations |
| --- | --- | --- | --- |
| Free-radical (acrylates, methacrylates) | Radicals | Very fast, wide material choice | Oxygen inhibition, relatively high volumetric shrinkage (roughly 5–20% for neat acrylates) |
| Thiol-ene | Radicals (step-growth character) | Low oxygen inhibition, lower shrinkage stress, uniform networks | Odor, limited shelf life without stabilizers |
| Cationic (epoxides, vinyl ethers) | Photoacid | No oxygen inhibition, low shrinkage, dark cure continues after exposure | Moisture sensitive, slower, basic fillers inhibit |
| Photo-crosslinkable hydrogels (GelMA, PEGDA, methacrylated alginate) | Radicals | Cell-compatible with visible-light initiators | Weak mechanics without reinforcement |
| Photo-curable silicones (methacrylate-functional or thiol-ene PDMS) | Radicals | Elastomeric parts with fast fixation | Formulation-specific, often needs dual-cure |

**Photoinitiator types:**

- **Type I (cleavage):** TPO, BAPO (Irgacure 819), Irgacure 184, Irgacure 2959, LAP. They split directly into radicals on photon absorption.
- **Type II (hydrogen abstraction):** benzophenone or camphorquinone, paired with a co-initiator such as an amine.

Typical PI loadings are 0.1–5 wt%. Too much PI absorbs light at the surface and prevents deep cure (the inner-filter effect).

[Unverified] Regulatory status of TPO has been changing in some jurisdictions (reproductive toxicity classification in the EU). Check current regulations before using it in consumer, cosmetic, or biomedical applications.

#### Light Attenuation and Cure Depth

Light intensity decays exponentially with depth (Beer-Lambert):

$$I(z) = I_0\,e^{-z/D_p}$$

with penetration depth:

$$D_p = \frac{1}{\ln(10)\,\varepsilon\,c_{PI}}$$

where $\varepsilon$ is molar absorptivity (base-10, L·mol⁻¹·cm⁻¹) and $c_{PI}$ is photoinitiator concentration (mol/L).

The **Jacobs working curve** gives the cured depth from surface dose $E_0$:

$$C_d = D_p\,\ln\!\left(\frac{E_0}{E_c}\right)$$

where $E_c$ is the critical energy dose needed to reach the gel point. Plotting $C_d$ against $\ln(E_0)$ gives a straight line with slope $D_p$ and x-intercept $\ln(E_c)$.

For ceramic or filled inks, particle scattering shortens the effective penetration depth. The Griffith-Halloran model relates it to particle size and refractive index contrast:

$$D_p \approx \frac{2\,d_{50}}{3\,Q\,\phi}\,\frac{n_0^2}{\Delta n^2}$$

where $d_{50}$ is median particle diameter, $Q$ is a scattering efficiency factor, $\phi$ is solids volume fraction, $n_0$ is monomer refractive index, and $\Delta n$ is the particle-monomer refractive index difference. Matching refractive indices (reducing $\Delta n$) increases cure depth.

**Example:** for 1 wt% TPO ($M \approx 348\ \text{g/mol}$) in a resin of density $1.1\ \text{g/cm}^3$ with $\varepsilon \approx 500\ \text{L·mol}^{-1}\text{·cm}^{-1}$ at the exposure wavelength (illustrative value):

$$c_{PI} = \frac{11\ \text{g/L}}{348\ \text{g/mol}} \approx 0.0316\ \text{mol/L}, \qquad D_p = \frac{1}{2.3026 \times 500 \times 0.0316} \approx 275\ \mu\text{m}$$

#### Dose for Moving Sources

In extrusion printing the light source typically travels with the nozzle, so the dose depends on print speed. For an irradiated length $w$ along the travel direction, irradiance $I$, and print speed $v$:

$$E = \frac{I\,w}{v}$$

For in-nozzle curing in a transparent section, the residence time under illumination is:

$$t_{res} = \frac{\pi r^2 L}{Q_{flow}}$$

where $r$ is channel radius, $L$ is illuminated length, and $Q_{flow}$ is volumetric flow rate.

**Example**

LED irradiance $I = 50\ \text{mW/cm}^2$, irradiated zone length $w = 10\ \text{mm}$, print speed $v = 10\ \text{mm/s}$. Exposure time is 1 s, so $E = 50\ \text{mJ/cm}^2$. With $E_c = 10\ \text{mJ/cm}^2$ and $D_p = 150\ \mu\text{m}$:

$$C_d = 150\ln(5) \approx 241\ \mu\text{m}$$

**Output**

Only about 241 µm of a 400 µm filament cures through during the pass. Options are to reduce filament diameter or layer height, slow the print, increase irradiance, or add a post-cure step.

#### Light Sources

| Source | Wavelength | Notes |
| --- | --- | --- |
| Mercury lamp | Broadband (about 250–450 nm) | High power, generates heat, ozone with short-wave output, requires warm-up and shutters |
| UV LED | 365, 385, 395, 405 nm (narrow band) | Instant on/off, compact, easily mounted on the print head, tunable by PWM |
| Laser (e.g., 355 nm) | Single line | Precise, local, higher cost and safety requirements |
| Visible LED (405–470 nm) | Visible | Compatible with LAP, camphorquinone, and cell-friendly systems |

The source wavelength must overlap the photoinitiator absorption band. Typical in-line extrusion irradiances range from tens to hundreds of mW/cm². Bioinks use much lower doses to protect cells.

#### Integration Architectures for Extrusion

1. **Trailing source:** an LED array mounted behind the nozzle cures each line shortly after deposition. This is the simplest option.
2. **Ring-mounted source:** LEDs surround the nozzle and illuminate the filament immediately after exit, for fast shape fixation.
3. **In-nozzle curing:** a transparent capillary section (quartz or glass) lets the ink be cured as it flows, giving continuous solid filaments. Risks are clogging from cure on the wall and fouling of the transparent window.
4. **Per-layer flood exposure:** the print pauses and a source exposes the whole layer.
5. **Bulk post-cure chamber:** a UV chamber completes conversion after printing and can rotate parts to reach shadowed regions.

#### Oxygen Inhibition

Oxygen quenches free-radical chain growth, leaving tacky, under-cured surfaces. Mitigations:

- Higher irradiance or PI concentration.
- Inert gas (nitrogen) blanket around the print.
- Amine synergists, which consume oxygen.
- Thiol-ene or cationic chemistries.
- Barrier films or immersion in an oxygen-free bath.

#### Shadowing and Opaque Fillers

Carbon black, metals, and strongly absorbing or scattering fillers block light. UV-only cure becomes shallow or uneven. Remedies include lower filler loading, refractive index matching, longer wavelengths with deeper penetration, thinner layers, or a **dual-cure** design.

#### Dual-Cure Systems

A dual-cure ink combines a UV-curable fraction for immediate shape fixation with a thermally curable fraction (such as an epoxy-amine) that completes the network in a post-print oven step. This yields shape fidelity from UV, full mechanical properties from the thermal stage, and cure in shadowed regions. The two networks can be interpenetrating or covalently linked, depending on formulation.

#### Photocurable Hydrogels and Bioinks

GelMA and PEGDA with Irgacure 2959 (UV) or LAP (near-UV and visible) are common. Considerations:

- Low irradiance and short exposure to protect cell viability.
- Longer wavelengths (about 405 nm) reduce DNA damage compared with short UV.
- Thorough PI and byproduct consideration for cytotoxicity.
- Dual crosslinking, such as ionic plus photo for alginate-methacrylate, improves both immediate stability and final strength.

#### Working Curve Fitting

```python
import numpy as np

# Illustrative working-curve data (dose in mJ/cm^2, cured depth in micrometers)
E  = np.array([10, 20, 50, 100, 200], dtype=float)
Cd = np.array([27, 110, 220, 303, 386], dtype=float)

slope, intercept = np.polyfit(np.log(E), Cd, 1)
Dp = slope
Ec = np.exp(-intercept / slope)

print(f"Penetration depth Dp ~ {Dp:.0f} um")
print(f"Critical dose    Ec ~ {Ec:.1f} mJ/cm^2")

def required_dose(target_depth_um, Dp, Ec):
    return Ec * np.exp(target_depth_um / Dp)

print(f"Dose for 250 um cure: {required_dose(250, Dp, Ec):.0f} mJ/cm^2")
```

**Output**

The fit returns approximately $D_p \approx 120\ \mu\text{m}$ and $E_c \approx 8\ \text{mJ/cm}^2$. The required dose for a 250 µm cure is then roughly 520–650 mJ/cm² range-limited by the fit. This demonstrates the exponential cost of depth: each additional $D_p$ of depth requires about 2.7 times more dose.

#### Printer Control Example

A Klipper-style configuration for a PWM-controlled UV LED, with macros to switch it during a print (pin names and syntax depend on the specific controller and firmware):



```
[output_pin uv_led]
pin: PA1
pwm: True
cycle_time: 0.001
value: 0
shutdown_value: 0

[gcode_macro UV_ON]
gcode:
    SET_PIN PIN=uv_led VALUE={params.POWER|default(0.5)|float}

[gcode_macro UV_OFF]
gcode:
    SET_PIN PIN=uv_led VALUE=0
```

Example G-code usage during a print:



```
UV_ON POWER=0.8   ; set LED to 80 percent
G1 X50 Y0 F600    ; print move under illumination
UV_OFF
G4 P2000          ; dwell 2 s
```

Behavior depends on firmware and hardware. Always interlock UV sources so they cannot stay on if the print stops or the enclosure opens.

### Selecting and Combining Methods

#### Decision Flow

```mermaid
flowchart TD
    A["Ink formulation"] --> B{"Solidification chemistry"}
    B -->|"Polymer dissolved in volatile solvent"| C["Solvent evaporation"]
    B -->|"Photocurable monomer or oligomer"| D{"Filler opaque or section thick?"}
    B -->|"Thermoset resin or thermal initiator"| E{"Yield stress holds shape until cure?"}
    D -->|"No"| F["In-situ UV cure plus post-cure"]
    D -->|"Yes"| G["Dual-cure: UV fixation then thermal post-cure"]
    E -->|"Yes"| H["Print cold then oven cure"]
    E -->|"No"| I["Heated bed or IR, or frontal polymerization"]
    C --> J["Control humidity, airflow, nozzle drying"]
    F --> K["Verify conversion by FTIR or photo-DSC"]
    G --> K
    H --> L["Verify cure by DSC and DMA"]
    I --> L
    J --> M["Verify residual solvent by TGA or GC"]
```

#### Integrated Curing Zones

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img">
<title>Integrated Curing Zones on an Extrusion Printer (svg_diagram)</title>
<rect width="640" height="360" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222222">Integrated Curing Zones on an Extrusion Printer (svg_diagram)</text>
<rect x="285" y="40" width="70" height="80" fill="#dfe8f5" stroke="#334455" stroke-width="2" />
<text x="320" y="84" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Ink cartridge</text>
<polygon points="300,120 340,120 326,195 314,195" fill="#c5d3ea" stroke="#334455" stroke-width="2" />
<text x="372" y="165" font-family="sans-serif" font-size="11" fill="#222222">Nozzle</text>
<rect x="255" y="150" width="30" height="14" fill="#7a3fd1" />
<rect x="355" y="150" width="30" height="14" fill="#7a3fd1" />
<line x1="270" y1="164" x2="225" y2="200" stroke="#7a3fd1" stroke-width="2" stroke-dasharray="4,3" />
<line x1="270" y1="164" x2="255" y2="200" stroke="#7a3fd1" stroke-width="2" stroke-dasharray="4,3" />
<line x1="270" y1="164" x2="285" y2="200" stroke="#7a3fd1" stroke-width="2" stroke-dasharray="4,3" />
<line x1="180" y1="140" x2="255" y2="154" stroke="#7a3fd1" stroke-width="1" />
<text x="130" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#7a3fd1">UV LED ring (photopolymerization)</text>
<rect x="170" y="199" width="150" height="18" rx="8" fill="#e8c88a" stroke="#8a6d2f" />
<rect x="170" y="217" width="250" height="18" rx="8" fill="#d9b673" stroke="#8a6d2f" />
<rect x="170" y="235" width="300" height="18" rx="8" fill="#cba45f" stroke="#8a6d2f" />
<text x="100" y="228" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Printed filaments</text>
<rect x="120" y="253" width="400" height="22" fill="#f0b27a" stroke="#a5651f" stroke-width="2" />
<text x="320" y="269" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Heated bed</text>
<path d="M170,285 q10,-10 20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0" fill="none" stroke="#c0392b" stroke-width="2" />
<text x="320" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c0392b">Heat (thermal cure)</text>
<line x1="440" y1="205" x2="590" y2="205" stroke="#2a7f62" stroke-width="2" marker-end="url(#arrow)" />
<line x1="440" y1="225" x2="590" y2="225" stroke="#2a7f62" stroke-width="2" marker-end="url(#arrow)" />
<text x="515" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#2a7f62">Airflow carries solvent vapor</text>
<text x="515" y="246" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#2a7f62">(solvent evaporation)</text>
</svg>

#### Comparative Summary

| Criterion | Solvent Evaporation | Thermal Cure | UV Cure |
| --- | --- | --- | --- |
| Typical set time | Seconds to hours | Minutes to hours | Milliseconds to minutes |
| Depth limitation | Diffusion limited, skin formation | Heat transfer, usually minor for thin parts | Light attenuation, strong limit |
| Shrinkage | High (loss of solvent volume) | Moderate (2–6% typical for epoxy) | Often high for acrylates |
| Equipment | Airflow, humidity control | Ovens, heated beds, IR | LEDs or lamps, shielding |
| Works with opaque fillers | Yes | Yes | Poorly |
| Resulting network | Physical (reversible in solvent) | Covalent | Covalent |
| Main risk | Cracking, residual solvent, nozzle drying | Pot life, exotherm, slumping | Shallow cure, oxygen inhibition, UV hazards |
| Typical applications | Ceramic and metal green bodies, polymer solution printing, conductive inks | Epoxy and silicone structures, composites, high-temperature parts | Fast shape fixation, hydrogels, transparent or lightly filled inks |

### Characterization and Quality Control

| Technique | Measures | Used For |
| --- | --- | --- |
| Differential scanning calorimetry (DSC) | Residual exotherm, $T_g$, degree of cure | Thermal cure schedules, post-cure verification |
| Photo-DSC | Heat release under illumination | Photopolymerization kinetics |
| Rheometry (time sweep, photo-rheology) | $G'$ and $G''$ evolution, gel time | Pot life, gelation, UV gel dose |
| FTIR | Functional group conversion | Degree of conversion |
| Dynamic mechanical analysis (DMA) | $T_g$, modulus, crosslink density | Final thermomechanical performance |
| Thermogravimetric analysis (TGA) | Mass loss vs temperature | Residual solvent, binder burnout windows |
| Gas chromatography (headspace) | Residual solvent identity and amount | Biomedical and food-contact compliance |
| Solvent extraction (gel fraction) | Fraction of insoluble network | Crosslink completeness |
| Mass-loss drying curves | Solvent loss vs time | Drying kinetics |

For FTIR, the degree of conversion is commonly computed from a reacting band relative to an internal reference band:

$$X = 1 - \frac{A_t / A_{ref,t}}{A_0 / A_{ref,0}}$$

Common reacting bands are the acrylate C=C near 810 cm⁻¹ (and 1635 cm⁻¹) and the epoxide ring near 915 cm⁻¹. Exact positions depend on the system.

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Filament slumps before it sets | Yield stress too low, cure too slow | Add rheological filler, move cure closer to the nozzle, raise UV dose or temperature |
| Nozzle clogs mid-print | Solvent drying at tip, premature thermal or photo cure | Add less volatile cosolvent, shield the nozzle from light, cool the cartridge |
| Surface remains tacky after UV | Oxygen inhibition | Nitrogen purge, higher irradiance, thiol-ene or cationic chemistry |
| Only the top of a filament cures | Shallow cure depth | Use thinner filaments, longer wavelength, lower filler, post-cure |
| Cracks after drying | Capillary stress | Slower, higher-humidity drying, more binder |
| Weak layer bonding | Previous layer already hardened | Delay cure, use a cosolvent, reduce exposure between layers |
| Parts warp or curl | Differential shrinkage | Lower cure gradient, staged cure, anchor to the substrate |
| Part is brittle or soft after cure | Under-cure (vitrification or insufficient dose) | Post-cure above target $T_g$, verify with DSC or FTIR |
| Discoloration or bubbles | Overheating or exotherm | Lower initiator, staged heating, degas the ink |

### Safety Considerations

- **Solvents:** dichloromethane is a suspected carcinogen, and N-methyl-2-pyrrolidone is reproductive-toxic and restricted in some jurisdictions. Acetone and ethanol are highly flammable. Use fume extraction, appropriate gloves, and ignition-source control.
- **UV radiation:** UV exposure harms eyes and skin. Use enclosures, interlocks, and rated eyewear. Short-wave sources can generate ozone.
- **Monomers and photoinitiators:** acrylates are skin sensitizers. Uncured resin must be handled with gloves, and waste must be fully cured before disposal where permitted.
- **Heat and exotherm:** hot surfaces and runaway exotherms in bulk resin can cause burns or fires. Keep cartridge volumes of reactive resin small.
- **Thermal sintering and debinding:** burnout releases organic vapors, so vent the furnace and follow the binder supplier's guidance.

**Conclusion**

Curing is what converts a shape-retaining paste into a functional part. **Solvent evaporation** is simple and universal but limited by diffusion and prone to shrinkage-driven defects. **Thermal curing** is the most general route and tolerates opaque fillers, but it has to be reconciled with pot life, slumping, and exotherm. **UV curing** gives very fast shape fixation, but it is limited by light penetration, oxygen inhibition, and filler shadowing. Most robust workflows combine mechanisms and verify them quantitatively with calorimetry, spectroscopy, and rheology.

**Related Topics**

- Rheology design for yield-stress inks (storage modulus, yield stress, thixotropic recovery)
- Binder systems and debinding schedules for ceramic and metal pastes
- Sintering mechanisms and shrinkage compensation
- Dual-cure and photo-thermal hybrid resin design
- Frontal polymerization for energy-efficient thermoset printing
- Ionic and chemical crosslinking for hydrogel bioinks
- Support baths and embedded printing (FRESH-style gel baths)
- Conductive ink post-processing (thermal, photonic, laser sintering)
- Photorheology and photo-DSC methodologies
- Process monitoring and in-situ cure sensing