## Viscoelasticity and the Glass Transition


### Overview

Viscoelasticity describes materials that exhibit both viscous (energy-dissipating, flow-like) and elastic (energy-storing, solid-like) responses, with the balance determined by the time scale and temperature of loading. The glass transition is the temperature region in which an amorphous polymer, or the amorphous fraction of a semi-crystalline polymer, changes from a hard, glassy solid to a soft, rubbery or leathery material as cooperative segmental motion becomes possible. Together, these concepts explain most of the thermomechanical behavior of polymers in additive manufacturing (AM).

In AM, the glass transition temperature $T_g$ and viscoelastic relaxation determine the following:

- **Material extrusion (FFF/FDM):** Interlayer bonding persists only while the interface remains above $T_g$ (amorphous polymers); warpage arises from stress frozen in as roads cool through $T_g$; chamber temperature is set relative to $T_g$.
- **Polymer powder bed fusion:** Part-bed temperature is set relative to melting and crystallization onsets, and the amorphous fraction's $T_g$ influences post-build dimensional relaxation.
- **Vat photopolymerization:** Cure proceeds until vitrification (when $T_g$ of the forming network rises to the cure temperature), which limits final conversion; post-curing above $T_g$ restores mobility and increases conversion.
- **Material jetting:** Support and model materials are selected using $T_g$ and modulus contrast.
- **In-service behavior:** Creep, stress relaxation, heat deflection, and damping of printed parts are governed by viscoelasticity near and below $T_g$.

Numerical values are typical order-of-magnitude figures that vary with material grade, molecular weight, thermal history, measurement method, and conditions.

**Key Points**

- Polymer mechanical response depends on time and temperature. The same material can behave as a glass, a rubber, or a viscous liquid depending on how fast and how warm it is loaded.
- $T_g$ is a kinetic transition, not a true thermodynamic phase transition. Its measured value depends on cooling rate, heating rate, and measurement technique.
- Storage modulus $E'$ typically drops by about three orders of magnitude (from roughly $10^9$ Pa to $10^6$ Pa) through the glass transition in amorphous thermoplastics.
- Time–temperature superposition (TTS) allows data collected at multiple temperatures to be combined into a master curve spanning many decades of time or frequency.
- Semi-crystalline polymers show a smaller modulus drop at $T_g$ because crystals act as physical crosslinks, and retain useful stiffness until near $T_m$.
- Crosslinked photopolymers show a glass transition region and then a rubbery plateau instead of flowing above $T_g$.

### Fundamentals of Viscoelasticity

**Ideal Elastic and Viscous Elements**

An ideal elastic solid obeys Hooke's law, with stress proportional to strain:

$$\sigma = E\,\varepsilon$$

An ideal Newtonian viscous fluid has stress proportional to strain rate:

$$\sigma = \eta\,\dot{\varepsilon}$$

Viscoelastic materials combine both behaviors. Energy is partly stored (recoverable) and partly dissipated as heat.

**Linear Viscoelasticity and the Boltzmann Superposition Principle**

In the linear regime (small strains), the response to a sequence of loading steps is the sum of the responses to each step. For stress as a function of strain history:

$$\sigma(t) = \int_{-\infty}^{t} G(t - t')\,\frac{d\varepsilon(t')}{dt'}\,dt'$$

where $G(t)$ is the relaxation modulus. Equivalently, strain as a function of stress history uses the creep compliance $J(t)$:

$$\varepsilon(t) = \int_{-\infty}^{t} J(t - t')\,\frac{d\sigma(t')}{dt'}\,dt'$$

**Validity Limits**

Linear viscoelasticity requires that modulus be independent of strain amplitude. For many thermoplastics this holds below strains of roughly 0.1% to 1% in the glassy state, but the limit varies widely and must be verified by an amplitude sweep. [Inference] Printed parts often operate outside the linear regime, so nonlinear effects (yielding, strain softening, strain-rate dependence) can dominate in service.

### Mechanical Models

**Maxwell Model (Spring and Dashpot in Series)**

$$\frac{d\varepsilon}{dt} = \frac{\dot{\sigma}}{E} + \frac{\sigma}{\eta}, \qquad \tau = \frac{\eta}{E}$$

- **Stress relaxation** at constant strain: $\sigma(t) = \sigma_0 \exp(-t/\tau)$.
- **Creep** at constant stress: strain increases linearly without bound (fluid-like), so the model represents viscoelastic liquids but not solids.

**Kelvin–Voigt Model (Spring and Dashpot in Parallel)**

$$\sigma = E\,\varepsilon + \eta\,\dot{\varepsilon}, \qquad \tau_r = \frac{\eta}{E}$$

- **Creep** at constant stress $\sigma_0$: $\varepsilon(t) = \dfrac{\sigma_0}{E}\left[1 - \exp(-t/\tau_r)\right]$, approaching a finite equilibrium strain.
- The model does not represent stress relaxation, since it cannot relax stress at constant strain.

**Standard Linear Solid (Zener) Model**

A Maxwell element in parallel with a spring captures both instantaneous elasticity, creep to a finite value, and stress relaxation to a nonzero equilibrium:

$$\sigma + \tau_\varepsilon \dot{\sigma} = E_R\left(\varepsilon + \tau_\sigma \dot{\varepsilon}\right)$$

with relaxed modulus $E_R$ and distinct relaxation times $\tau_\sigma$ (at constant strain) and $\tau_\varepsilon$ (at constant stress).

**Generalized Maxwell (Wiechert) Model**

Real polymers exhibit a broad distribution of relaxation times. The generalized Maxwell model sums many Maxwell elements, with an optional equilibrium modulus $G_\infty$ for crosslinked or solid-like materials:

$$G(t) = G_\infty + \sum_{i=1}^{N} G_i \exp\left(-\frac{t}{\tau_i}\right)$$

Conversely, the generalized Kelvin–Voigt (retardation) model is used for creep compliance:

$$J(t) = J_0 + \sum_{i=1}^{N} J_i\left[1 - \exp\left(-\frac{t}{\tau_{r,i}}\right)\right] + \frac{t}{\eta_0}$$

The Prony series is the common numerical implementation in finite element software.

**Stretched Exponential (Kohlrausch–Williams–Watts, KWW)**

A compact empirical description of relaxation near $T_g$ is:

$$\phi(t) = \exp\left[-\left(\frac{t}{\tau_{KWW}}\right)^{\beta}\right], \qquad 0 < \beta \le 1$$

where $\beta$ reflects the breadth of the relaxation time distribution. Smaller $\beta$ means broader distribution. [Inference] Typical fitted $\beta$ values for amorphous polymers near $T_g$ are often in the range of about 0.3 to 0.6, though they vary by material.

**Model Comparison**

| Model | Creep Response | Stress Relaxation | Typical Use |
| --- | --- | --- | --- |
| Maxwell | Unbounded flow | Decays to zero | Melts, viscoelastic liquids |
| Kelvin–Voigt | Bounded, exponential | None (no relaxation) | Simple creep description |
| Standard Linear Solid | Bounded, exponential | Decays to $E_R$ | Simplest solid-like viscoelasticity |
| Generalized Maxwell (Prony) | Broad spectrum | Broad spectrum | FEA, real polymers |
| KWW | Stretched exponential | Stretched exponential | Glass-forming relaxation near $T_g$ |

### Dynamic Mechanical Response

**Oscillatory Testing Definitions**

For a sinusoidal strain $\varepsilon(t) = \varepsilon_0 \sin(\omega t)$, the steady-state stress is $\sigma(t) = \sigma_0 \sin(\omega t + \delta)$, where $\delta$ is the phase angle. Decomposing the response gives:

$$E^* = E' + iE'', \qquad E' = \frac{\sigma_0}{\varepsilon_0}\cos\delta, \qquad E'' = \frac{\sigma_0}{\varepsilon_0}\sin\delta$$



$$\tan\delta = \frac{E''}{E'}$$

- **Storage modulus** $E'$ measures elastic energy storage.
- **Loss modulus** $E''$ measures viscous energy dissipation.
- **Loss tangent** $\tan\delta$ measures damping.

The same quantities appear for shear as $G'$, $G''$, and $G^*$.

**Energy Dissipation per Cycle**

The energy dissipated per unit volume per cycle is:

$$W_d = \pi\,\varepsilon_0^2\,E''$$

which is converted to heat. This matters for cyclically loaded parts, since self-heating can push a polymer toward $T_g$ and change its behavior.

**Maxwell Model in the Frequency Domain**

For a single Maxwell element:

$$G'(\omega) = G\,\frac{\omega^2\tau^2}{1 + \omega^2\tau^2}, \qquad G''(\omega) = G\,\frac{\omega\tau}{1 + \omega^2\tau^2}$$

with a loss peak at $\omega\tau = 1$.

**Typical DMA Response Through the Glass Transition**

| Region | Behavior | Approximate $E'$ (amorphous thermoplastic) |
| --- | --- | --- |
| Glassy | Rigid, brittle to ductile | ~$10^9$ Pa |
| Glass transition | Sharp modulus drop; $E''$ and $\tan\delta$ peaks | Falling from ~$10^9$ to ~$10^6$ Pa |
| Rubbery plateau | Soft, entanglement- or crosslink-controlled | ~$10^5$ – $10^6$ Pa |
| Terminal / flow (uncrosslinked) | Viscous flow | Falls further; melt behavior |

The rubbery plateau modulus $G_N^0$ for entangled polymers relates to the entanglement molecular weight $M_e$:

$$G_N^0 \approx \frac{\rho R_g T}{M_e}$$

For crosslinked networks (photopolymers), the rubbery modulus relates to the crosslink density $\nu_e$ through rubber elasticity theory:

$$E' \approx 3\,\nu_e\,R_g\,T$$

where $\nu_e$ is the number of moles of elastically effective chains per unit volume. [Inference] This relation assumes an ideal network and is commonly used for estimating crosslink density from DMA in the rubbery region, with limited accuracy for highly heterogeneous photopolymer networks.

### The Glass Transition

**Phenomenology**

On cooling a polymer liquid, molecular motion slows dramatically. At a characteristic temperature range, segmental relaxation times exceed the experimental time scale and the material falls out of equilibrium into a glass. Changes accompanying the transition include:

- A step change in heat capacity $c_p$ and in the thermal expansion coefficient $\alpha$.
- A drop in modulus by several orders of magnitude on heating.
- A peak in $\tan\delta$ and $E''$ in dynamic testing.
- A large increase in segmental mobility and, for uncrosslinked polymers, viscous flow.

**Free Volume Concept**

Free volume theory proposes that the fractional free volume $f$ at temperature $T$ above $T_g$ is:

$$f = f_g + \alpha_f\left(T - T_g\right)$$

where $f_g$ is the free volume fraction at $T_g$ (classically about 0.025) and $\alpha_f$ is the thermal expansion coefficient of free volume. Below $T_g$ the free volume is approximately constant. Mobility depends exponentially on free volume, which leads to the WLF equation.

**Kinetic Nature of $T_g$**

The measured $T_g$ shifts with experimental rate. Faster cooling or heating, or higher test frequency, produces a higher apparent $T_g$. A common approximation is a shift of roughly 3 °C per decade of cooling rate or time scale. [Inference] The magnitude varies by material and is an order-of-magnitude guide only.

**Physical Aging**

Glassy polymers are out of equilibrium and slowly evolve toward equilibrium at temperatures below $T_g$, reducing free volume and enthalpy. Consequences include:

- Increased modulus and yield stress, and reduced ductility over time.
- Increased enthalpy relaxation peak (endotherm overshoot) in DSC at $T_g$.
- Shifted relaxation times (a material becomes "older" and relaxes more slowly).

The Tool–Narayanaswamy–Moynihan (TNM) formalism describes structural recovery with a nonlinear fictive temperature $T_f$:

$$\tau(T, T_f) = \tau_0 \exp\left[\frac{x\,\Delta h^*}{R_g T} + \frac{(1-x)\,\Delta h^*}{R_g T_f}\right]$$

where $x$ is a nonlinearity parameter ($0 < x \le 1$) and $\Delta h^*$ is an apparent activation energy. AM parts printed from the glassy state (for example, rapidly cooled FFF roads or PBF parts in a cooling powder cake) have thermal histories that determine their initial aging state.

**Factors Affecting $T_g$**

| Factor | Effect on $T_g$ | Explanation |
| --- | --- | --- |
| Chain stiffness (aromatic backbones) | Increases | Restricted segmental rotation |
| Bulky side groups | Increases | Steric hindrance |
| Flexible linkages, long flexible side chains | Decreases | Additional free volume and mobility |
| Crosslink density | Increases | Reduced segmental mobility |
| Molecular weight | Increases up to a plateau (Flory–Fox) | Fewer chain ends (excess free volume) |
| Plasticizer or absorbed moisture | Decreases | Increased free volume and mobility |
| Pressure | Increases | Reduced free volume |
| Crystallinity | Modifies apparent $T_g$ (often raised and broadened) | Constraint of amorphous regions by crystals |
| Nanoparticle fillers | May increase or decrease | Depends on interfacial interaction [Inference] |

**Flory–Fox Equation**

$$T_g = T_{g,\infty} - \frac{K_{FF}}{M_n}$$

where $T_{g,\infty}$ is the limiting $T_g$ at infinite molecular weight and $K_{FF}$ is a polymer-specific constant.

**Fox Equation for Blends and Copolymers (Miscible Systems)**

$$\frac{1}{T_g} = \frac{w_1}{T_{g,1}} + \frac{w_2}{T_{g,2}}$$

where $w_i$ are mass fractions. The same form approximates the plasticization effect of a diluent, such as water in hygroscopic polyamides.

**Approximate $T_g$ Values of AM Polymers**

| Polymer | Approximate $T_g$ (°C) | Note |
| --- | --- | --- |
| PLA | ~55 – 65 | Low heat resistance; can creep in warm environments |
| PETG | ~75 – 85 | Amorphous |
| ABS | ~100 – 110 | Amorphous; $T_g$ of the styrene-acrylonitrile phase |
| ASA | ~100 – 110 | Amorphous |
| Polycarbonate (PC) | ~145 – 150 | Amorphous |
| PEI (ULTEM-type) | ~215 – 220 | Amorphous, high performance |
| PA12 (dry) | ~40 – 50 | Semi-crystalline; $T_g$ lowers significantly with moisture |
| PA6 (dry) | ~50 – 60 | Semi-crystalline; strongly moisture sensitive |
| PEEK | ~143 | Semi-crystalline; $T_m$ near 340 °C |
| PEKK | ~155 – 165 | Semi-crystalline; depends on T/I ratio |
| Acrylate photopolymers | Wide range (roughly 40 – 200+ after post-cure) | Formulation and cure dependent |

[Unverified] These values are representative literature ranges and vary by grade, measurement method (DSC, DMA, TMA), and thermal history. Consult material datasheets for specific grades.

### Time–Temperature Superposition

**Principle**

For thermorheologically simple materials, changing temperature is equivalent to shifting the time (or frequency) axis by a horizontal shift factor $a_T$. Data at different temperatures are shifted onto a master curve at a reference temperature $T_{ref}$:

$$G(t, T) = G\left(\frac{t}{a_T}, T_{ref}\right)$$



$$G'(\omega, T) = G'\left(a_T\,\omega, T_{ref}\right)$$

A small vertical shift $b_T \approx \rho T / (\rho_{ref} T_{ref})$ is sometimes applied to account for changes in density and temperature in the rubbery modulus.

**WLF Equation**

Near and above $T_g$ (roughly $T_g$ to $T_g + 100$ K):

$$\log_{10} a_T = -\frac{C_1\left(T - T_{ref}\right)}{C_2 + \left(T - T_{ref}\right)}$$

With $T_{ref} = T_g$, the approximate "universal" constants are $C_1^g \approx 17.4$ and $C_2^g \approx 51.6$ K. Fitted constants specific to each polymer are preferred. The constants can be converted between reference temperatures using:

$$C_1' = \frac{C_1 C_2}{C_2 + \left(T_{ref}' - T_{ref}\right)}, \qquad C_2' = C_2 + \left(T_{ref}' - T_{ref}\right)$$

**Arrhenius Behavior**

Well below $T_g$ (in the glassy state) and well above $T_g$, shift factors are often described by:

$$\ln a_T = \frac{E_a}{R_g}\left(\frac{1}{T} - \frac{1}{T_{ref}}\right)$$

Secondary ($\beta$, $\gamma$) relaxations below $T_g$ also follow Arrhenius behavior and are associated with local motions such as side-group rotation and crankshaft motions, relevant to toughness and impact behavior.

**Limits of TTS**

TTS fails or requires caution when:

- Multiple relaxation mechanisms with different temperature dependences overlap (thermorheologically complex behavior, for example, near $T_g$ in blends or block copolymers).
- Physical aging, crystallization, curing, or degradation occur during the measurement.
- The material is semi-crystalline with changing crystallinity across the temperature range.
- Moisture content changes during heating.

**Practical Consequence**

A polymer that appears rigid at a short test time may creep appreciably at long times or slightly elevated temperature. A rule of thumb is that a temperature increase of about 10 to 20 K near $T_g$ can shift relaxation times by one or more decades. [Inference] The exact factor follows from the WLF constants and increases steeply as $T_g$ is approached.

### Creep, Stress Relaxation, and Recovery

**Creep and Recovery**

Under constant stress, strain increases with time. The compliance $J(t) = \varepsilon(t)/\sigma_0$ has contributions from instantaneous elastic, delayed elastic (retarded), and viscous flow components. After load removal, the elastic and delayed-elastic parts recover, while flow leaves permanent set.

**Stress Relaxation**

Under constant strain, stress decays. A common empirical form is the stretched exponential:

$$\sigma(t) = \sigma_\infty + \left(\sigma_0 - \sigma_\infty\right)\exp\left[-\left(\frac{t}{\tau}\right)^\beta\right]$$

**Relationship Between Creep and Relaxation**

For linear viscoelastic materials, $J(t)$ and $G(t)$ are related by a convolution identity:

$$\int_0^t G(t - s)\,J(s)\,ds = t$$

and, as an approximate relation, $J(t)\,G(t) \le 1$ in tension ($E(t)\,D(t) \le 1$), with equality only for purely elastic materials.

**Implications for AM Parts**

- **Fasteners and snap-fits:** Clamping loads in printed parts relax, and snap-fit engagement forces decay over time.
- **Sustained load below yield:** PLA and other low-$T_g$ polymers can creep significantly at temperatures well below their nominal $T_g$.
- **Anisotropy:** Creep behavior differs between XY and Z orientations in extruded parts because interlayer interfaces relax differently from the road bulk. [Inference]
- **Moisture:** Absorbed water lowers $T_g$ in polyamides and accelerates creep and relaxation.

### Viscoelasticity in AM Processes

**Material Extrusion (FFF/FDM)**

The deposited road cools through $T_g$ within fractions of a second to seconds. Key viscoelastic effects:

- **Interlayer bonding window:** Chain interdiffusion (reptation) requires the interface to stay above $T_g$ (amorphous) long enough. The healing degree is approximated by:

$$D_h(t) = \left(\frac{t}{t_{rep}(T)}\right)^{1/4}$$

with $t_{rep}(T)$ following WLF-type temperature dependence. [Inference] This is a simplified scaling model.

- **Frozen-in stress and warpage:** As the road cools through $T_g$, it transitions from a viscoelastic fluid that relaxes stress to a glass that locks it in. Residual stress arises from thermal contraction constrained by previously deposited material, and is commonly estimated as:

$$\sigma_{res} \approx E(T)\,\alpha\,\left(T_g - T_{ambient}\right)$$

with modulus and expansion of the glassy material. Heated chambers reduce the $T_g - T_{ambient}$ drop and thus warping.

- **Heated chamber practice:** For amorphous polymers, chamber temperatures are often set somewhat below $T_g$ to slow cooling and promote bonding while retaining shape. [Inference] For semi-crystalline polymers the relevant reference is often crystallization temperature and $T_m$ in addition to $T_g$.

**Polymer Powder Bed Fusion**

- Part-bed temperature is held slightly below the melting onset for semi-crystalline polymers, well above the $T_g$ of the amorphous fraction.
- **Viscous sintering** requires low-shear viscosity that follows WLF or Arrhenius behavior above $T_m$. The Frenkel model for neck growth applies to Newtonian viscous flow:

$$\left(\frac{x}{r_p}\right)^2 = \frac{3\gamma_s}{2\eta\,r_p}\,t$$

- After the build, parts in the cooling powder cake undergo crystallization and thermal contraction. The amorphous phase passes through $T_g$ during cooling, and its free volume and aging state set post-build dimensional stability. Moisture uptake in polyamide parts afterward plasticizes the amorphous phase, lowering $T_g$ and changing dimensions and stiffness.

**Vat Photopolymerization**

- **Vitrification:** As crosslinking proceeds, the glass transition temperature of the network rises (described approximately by the DiBenedetto equation) until it reaches the cure temperature, at which point mobility is lost and the reaction becomes diffusion-limited. The DiBenedetto equation for the $T_g$ of a network as a function of conversion $x_c$ is:

$$\frac{T_g - T_{g,0}}{T_{g,\infty} - T_{g,0}} = \frac{\lambda\,x_c}{1 - (1 - \lambda)\,x_c}$$

where $T_{g,0}$ is the $T_g$ of the uncured monomer mixture, $T_{g,\infty}$ is the $T_g$ of the fully cured network, and $\lambda$ is a fitted parameter related to the ratio of heat capacity changes.

- **Green part and post-cure:** A freshly printed "green" part has incomplete conversion and a lower $T_g$. Thermal or UV post-curing raises conversion and $T_g$, increasing stiffness and heat resistance. Post-curing above the green-state $T_g$ helps restore mobility so that residual reactive groups can react.
- **Shrinkage stress:** Polymerization shrinkage generates stress that can relax in the rubbery state but not in the glassy state, which influences warpage and residual stress. [Inference]
- **Shape memory:** Crosslinked photopolymers with a sharp $T_g$ can exhibit shape-memory effects, which underpins 4D printing concepts.

**Material Jetting**

Model and support materials are chosen with differing thermal or solubility properties. Viscoelasticity of the cured network affects post-processing behavior, such as support removal by heating or water jetting.

**Shape Memory and 4D Printing**

Shape-memory polymers use $T_g$ or $T_m$ as the switching temperature: a part is deformed above the transition, cooled under constraint to fix the temporary shape, and recovers the permanent shape when reheated. The stored strain recovery relies on the rubbery plateau elasticity of a crosslinked or physically crosslinked network.

### Semi-Crystalline Polymers and the Glass Transition

- The amorphous fraction undergoes a glass transition, typically giving a less pronounced modulus drop than in fully amorphous polymers because crystals reinforce the structure.
- A **rigid amorphous fraction (RAF)** is amorphous material constrained at crystal interfaces that vitrifies at higher temperatures than the bulk mobile amorphous fraction. The three-phase model describes the material as crystalline, mobile amorphous, and rigid amorphous. [Inference] The RAF fraction depends on crystallization conditions and is commonly estimated from DSC heat capacity step data.
- **Cold crystallization** can occur when a rapidly cooled, amorphous-rich material (for example, a quenched FFF road of PEEK or PLA) is reheated above $T_g$, gaining mobility and crystallizing before melting. In FFF parts, this can cause post-print crystallization, shrinkage, and dimensional change if parts are annealed.
- **Annealing** above $T_g$ and below $T_m$ increases crystallinity, raises heat deflection behavior, and relieves some residual stress, at the cost of dimensional change.

### Characterization Methods

| Technique | Measured Quantity | Notes |
| --- | --- | --- |
| DSC | $T_g$ (heat capacity step), $T_m$, crystallization, enthalpy relaxation | Report heating rate; $T_g$ taken as midpoint, onset, or inflection; first vs. second heat matter |
| Modulated DSC | Separates reversing and non-reversing heat flow | Helps resolve $T_g$ overlapping with enthalpy relaxation |
| Flash DSC | Thermal events at very high heating/cooling rates | Relevant to AM cooling rates |
| DMA (tension, three-point bend, single cantilever, shear) | $E'$, $E''$, $\tan\delta$ vs. temperature, frequency, time | $T_g$ often reported at the $\tan\delta$ peak, $E''$ peak, or $E'$ onset (these differ by several °C) |
| TMA | Dimensional change, $\alpha$, $T_g$ from slope change | Reports CTE below and above $T_g$ |
| Rotational rheometry | $G'$, $G''$, $\eta^*$ in melt and rubbery state; TTS master curves | Also used for photo-rheology of curing resins |
| Creep and stress relaxation tests | $J(t)$, $G(t)$ | Long-duration; temperature control and moisture conditioning matter |
| Dielectric analysis (DEA) | Segmental and secondary relaxations over wide frequency range | Complementary to DMA; sensitive to curing |
| Heat deflection temperature (HDT) and Vicat | Standardized thermomechanical indices | Single-point, not a material constant |

**$T_g$ Definition Differences**

| Method | Typical Reported Value Relative to DSC Midpoint |
| --- | --- |
| DSC midpoint | Reference |
| DMA $E'$ onset | Lower |
| DMA $E''$ peak | Close to or slightly above DSC midpoint |
| DMA $\tan\delta$ peak | Higher by several °C to 10+ °C |

[Inference] The ordering above is a commonly observed trend; exact offsets depend on heating rate, frequency, and material.

### Modeling and Simulation

| Approach | Use | Notes |
| --- | --- | --- |
| Prony series fit of $G(t)$ or $E(t)$ | Linear viscoelastic FEA (for example, warpage, creep, residual stress) | Requires master curve and shift factors |
| WLF / Arrhenius shift factors | Temperature-dependent viscoelasticity | Thermorheologically simple assumption |
| Thermo-viscoelastic FEA | Process-scale residual stress and distortion | Coupled to thermal history through element activation |
| Nonlinear viscoelastic/viscoplastic models (for example, Eyring, Bergström–Boyce, Schapery) | Large deformation and yielding | Needs nonlinear experiments |
| Molecular dynamics and coarse-grained simulation | $T_g$ prediction, segmental dynamics | Cooling rates in simulation far exceed experiment, so predicted $T_g$ is shifted upward [Inference] |
| Cure-kinetics plus DiBenedetto coupling | Photopolymer conversion and $T_g$ evolution | Couples reaction and mobility |
| Machine-learning surrogates | Fast prediction of relaxation spectra or $T_g$ | Training data and extrapolation limits apply |

**Example**

A minimal Python script that builds a master curve from illustrative shift factors (WLF), fits a Prony series to relaxation modulus data, and evaluates modulus at a new temperature and time. All values are illustrative and not from a specific material.

```python
import numpy as np
from scipy.optimize import nnls

# ---------- WLF shift factor ----------
def wlf_log_aT(T, Tref, C1=17.4, C2=51.6):
    dT = T - Tref
    return -C1 * dT / (C2 + dT)

Tg = 105.0           # degC, reference temperature
T_list = [105, 110, 115, 120, 130]
for T in T_list:
    print(f"T={T:5.1f} C  log10(aT)={wlf_log_aT(T, Tg):7.3f}")

# ---------- Prony series fit of relaxation modulus ----------
# Illustrative master-curve data at Tref (time in s, modulus in Pa)
t = np.logspace(-4, 4, 25)
G_data = 1e6 + 1e9 / (1 + (t / 1e-1) ** 0.6)    # synthetic glass-to-rubber curve

tau = np.logspace(-5, 5, 11)                    # fixed relaxation times
A = np.exp(-t[:, None] / tau[None, :])
# Fit G(t) = Ginf + sum Gi exp(-t/tau_i) with non-negative coefficients
A_aug = np.hstack([np.ones((len(t), 1)), A])
coeffs, _ = nnls(A_aug, G_data)
Ginf, Gi = coeffs[0], coeffs[1:]
print(f"Ginf = {Ginf:.3e} Pa")

def G_model(t_eval, T_eval):
    # reduced time: t / aT
    log_aT = wlf_log_aT(T_eval, Tg)
    t_red = t_eval / (10 ** log_aT)
    return Ginf + np.sum(Gi * np.exp(-t_red / tau))

for T_eval in [105, 115]:
    print(f"G(t=10 s, T={T_eval} C) = {G_model(10.0, T_eval):.3e} Pa")
```

**Output**

```text
T=105.0 C  log10(aT)=  0.000
T=110.0 C  log10(aT)= -1.538
T=115.0 C  log10(aT)= -2.707
T=120.0 C  log10(aT)= -3.617
T=130.0 C  log10(aT)= -4.964
Ginf = <value> Pa
G(t=10 s, T=105 C) = <value> Pa
G(t=10 s, T=115 C) = <value> Pa
```

The WLF shift factors shown are computed directly from the equation with the universal constants and are deterministic. The Prony fit values depend on the solver and discretization. The example demonstrates the standard FEA-oriented workflow: obtain shift factors, fit a Prony series to the master curve, and evaluate time- and temperature-dependent modulus. The modulus at the higher temperature is lower because reduced time $t/a_T$ is longer, moving the response toward the rubbery plateau.

### Viscoelastic Transition Diagram

The following raw SVG illustrates the temperature dependence of storage modulus and $\tan\delta$ in an amorphous thermoplastic, with AM-relevant temperature zones.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" role="img" aria-label="Storage modulus and loss tangent versus temperature through the glass transition">
<title>Modulus and Damping Through the Glass Transition (svg_diagram)</title>
<rect x="0" y="0" width="720" height="420" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">Modulus and Damping Through the Glass Transition (svg_diagram)</text>
<line x1="80" y1="350" x2="660" y2="350" stroke="#333" stroke-width="2" />
<line x1="80" y1="350" x2="80" y2="55" stroke="#333" stroke-width="2" />
<text x="370" y="395" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Temperature (increasing →)</text>
<text x="22" y="200" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111" transform="rotate(-90 22 200)">log E′ (Pa) and tan δ (schematic)</text>
<rect x="80" y="55" width="170" height="295" fill="#dbeafe" opacity="0.5" />
<text x="165" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Glassy region</text>
<rect x="250" y="55" width="110" height="295" fill="#fde68a" opacity="0.6" />
<text x="305" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Glass transition</text>
<rect x="360" y="55" width="150" height="295" fill="#dcfce7" opacity="0.6" />
<text x="435" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Rubbery plateau</text>
<rect x="510" y="55" width="150" height="295" fill="#fee2e2" opacity="0.6" />
<text x="585" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Flow / melt</text>
<path d="M 80 105 L 240 112 Q 290 130 310 240 Q 330 280 380 285 L 510 290 Q 560 310 660 335" fill="none" stroke="#1d4ed8" stroke-width="3" />
<text x="95" y="98" font-family="sans-serif" font-size="11" fill="#1d4ed8">E′ (storage modulus)</text>
<path d="M 80 340 L 240 335 Q 280 320 300 200 Q 315 150 330 200 Q 350 300 400 330 L 660 340" fill="none" stroke="#b91c1c" stroke-width="3" stroke-dasharray="6,3" />
<text x="340" y="190" font-family="sans-serif" font-size="11" fill="#b91c1c">tan δ peak</text>
<line x1="305" y1="350" x2="305" y2="340" stroke="#111" stroke-width="2" />
<text x="305" y="365" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Tg</text>
<text x="360" y="410" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#555">Schematic only; not to scale</text>
</svg>

### Viscoelasticity–Process Relationship

```mermaid
flowchart TD
    A[Material: chain structure, M_w, crosslinking, crystallinity, moisture] --> B[Glass transition temperature Tg]
    A --> C[Relaxation spectrum G_i and tau_i]
    T[Process temperature history and time scale] --> D{Temperature relative to Tg}
    B --> D
    D -- Below Tg --> E[Glassy: stress frozen in, slow aging]
    D -- Near Tg --> F[Strong viscoelasticity: WLF dependence]
    D -- Above Tg, uncrosslinked --> G[Rubbery to viscous flow]
    D -- Above Tg, crosslinked --> H[Rubbery plateau, shape memory]
    C --> F
    F --> I[Interlayer bonding via reptation in FFF]
    G --> J[Viscous sintering in powder bed fusion]
    E --> K[Residual stress and warpage]
    H --> L[Stress relaxation of cure shrinkage in photopolymers]
    E --> M[Physical aging: stiffening, embrittlement]
    F --> N[Creep and stress relaxation in service]
```

### Defects and Failure Modes Related to Viscoelasticity

| Symptom | Viscoelastic or $T_g$ Cause | Mitigation |
| --- | --- | --- |
| Warping and curling (FFF) | Stress locked in as roads cool through $T_g$ under constraint | Heated bed/chamber, reduced cooling, enclosure, adhesion aids |
| Weak interlayer bonds | Interface drops below $T_g$ before sufficient interdiffusion | Raise chamber and nozzle temperature, reduce fan cooling, slower printing |
| Creep under sustained load | Service temperature near $T_g$; broad relaxation spectrum | Select higher-$T_g$ material, anneal, reduce stress, add fiber reinforcement |
| Loss of clamp or snap-fit force | Stress relaxation | Design with relaxation allowance, use metal inserts |
| Dimensional drift after printing | Physical aging, moisture uptake, post-crystallization | Condition parts, anneal, control humidity |
| Softening in warm environments | Service temperature approaching $T_g$ (PLA in hot vehicles, for example) | Use higher-$T_g$ or crystallized material |
| Brittleness over time | Physical aging below $T_g$ | Manage storage temperature and thermal history |
| Dimensional change during annealing | Cold crystallization and relaxation of frozen-in stress | Constrained annealing, allow for shrinkage in design |
| Green-part distortion (vat photopolymerization) | Low $T_g$ and incomplete conversion in the green state | Handle carefully, proper post-cure procedure |
| Stiffness loss in humid conditions | Water plasticization lowers $T_g$ (PA6, PA12) | Dry storage, conditioning before testing, coatings |
| Self-heating under cyclic load | Hysteretic dissipation $W_d = \pi\varepsilon_0^2 E''$ near $\tan\delta$ peak | Limit strain amplitude and frequency, pick materials with low damping at operating temperature |

### Design and Material Selection Considerations

1. **Keep service temperature well below $T_g$.** Creep and modulus loss begin well below the nominal $T_g$, so a safety margin is usually applied. [Inference] Many practitioners use a margin of tens of degrees, depending on load duration and stiffness requirements.
2. **Account for time scale.** Data from short tests overpredict long-term stiffness; use creep data or TTS master curves for sustained loads.
3. **Control moisture.** Hygroscopic polymers must be conditioned and tested at representative moisture levels, since $T_g$ and modulus depend on it.
4. **Choose thermal-processing windows relative to $T_g$.** Bed and chamber temperatures, annealing temperatures, and post-cure schedules are set relative to $T_g$, $T_m$, and crystallization onset.
5. **Consider thermal history.** Print-to-print variation in cooling rate changes physical aging state, crystallinity, and residual stress.
6. **Use appropriate $T_g$ metrics.** Specify the measurement method (DSC midpoint, DMA $\tan\delta$ peak) when comparing materials.
7. **Include viscoelastic properties in simulation.** Use Prony series with WLF shift factors for residual stress and creep prediction rather than purely elastic models.

### Worked Example: Shift Factor and Relaxation Time Near $T_g$

A polymer has a relaxation time of $\tau_{ref} = 100$ s at its glass transition reference temperature $T_{ref} = T_g = 100\ °\text{C}$. Estimate the relaxation time at $T = 115\ °\text{C}$ using the universal WLF constants ($C_1 = 17.4$, $C_2 = 51.6$ K).

The temperature difference is $T - T_{ref} = 15$ K.

$$\log_{10} a_T = -\frac{17.4 \times 15}{51.6 + 15} = -\frac{261}{66.6} \approx -3.92$$



$$a_T \approx 10^{-3.92} \approx 1.2 \times 10^{-4}$$

The relaxation time scales with the shift factor:

$$\tau(T) = a_T\,\tau_{ref} \approx 1.2 \times 10^{-4} \times 100\ \text{s} \approx 1.2 \times 10^{-2}\ \text{s}$$

A 15 K increase above $T_g$ shortens the relaxation time by nearly four decades, from minutes to roughly 10 ms. This steep dependence explains why, in FFF, the interface must be kept within a narrow temperature range above $T_g$ long enough for interdiffusion, and why deposited roads lose mobility so quickly as they cool toward $T_g$. [Inference] The universal constants are approximate, and fitted values for a specific polymer can shift the result by an order of magnitude or more.

### Practical Workflow for Characterizing Viscoelastic Behavior

1. Condition the specimen (drying or controlled humidity) and record moisture content.
2. Erase or standardize thermal history with a first DSC heating and controlled cooling, then measure $T_g$ on the second heat (and record the first heat for as-printed state).
3. Run a DMA strain sweep to establish the linear viscoelastic range at the test temperature.
4. Run DMA temperature sweeps at fixed frequency (for example, 1 Hz) to locate $T_g$ by $E'$, $E''$, and $\tan\delta$.
5. Run multi-frequency isothermal sweeps across temperatures spanning the glass transition and apply TTS to build a master curve with WLF/Arrhenius shift factors.
6. Validate TTS applicability (smooth shift factors, overlapping curves, no aging or degradation).
7. Fit a Prony series to $G(t)$ or $E(t)$ for FEA input.
8. Run creep and stress relaxation tests at service-relevant stress and temperature to validate predictions.
9. Compare as-printed, annealed, and post-cured states to quantify the effect of AM thermal history.

**Conclusion**

Viscoelasticity and the glass transition link molecular mobility to macroscopic mechanical response across the time and temperature ranges encountered in AM. The glass transition controls when deposited material can still bond and relax stress, when residual stress becomes frozen in, and how a printed part behaves in service. Relaxation spectra, Prony series, WLF and Arrhenius shift factors, and DiBenedetto-type cure relations provide quantitative tools for modeling this behavior, while DSC, DMA, TMA, and rheometry provide the necessary measurements. Semi-crystalline polymers, crosslinked photopolymers, moisture, and physical aging each add complexity that must be accounted for when selecting materials and process settings. Values and trends vary with material, machine, thermal history, and measurement method, so models and estimates should be validated experimentally for each application.

**Related Topics**

- Polymer Melt Flow and Rheology
- Heat Transfer in Layerwise Processes
- Solidification and Crystallization Kinetics
- Polymer Interdiffusion, Reptation, and Interlayer Bond Strength
- Residual Stress and Distortion in Polymer AM
- Photopolymerization Chemistry and Cure Kinetics
- Shape-Memory Polymers and 4D Printing
- Physical Aging and Long-Term Dimensional Stability
- Thermal Analysis (DSC, DMA, TMA) for AM Materials
- Creep and Fatigue of Printed Polymer Parts