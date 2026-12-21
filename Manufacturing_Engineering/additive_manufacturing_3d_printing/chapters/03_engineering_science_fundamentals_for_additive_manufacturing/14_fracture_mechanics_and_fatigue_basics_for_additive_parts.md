## Fracture Mechanics and Fatigue Basics for Additive Parts


### Overview

Fracture mechanics and fatigue analysis describe how cracks nucleate, grow, and cause failure in structures under static and cyclic loading. For Additive Manufacturing (AM) parts, these disciplines are central because AM introduces defect populations (lack-of-fusion voids, gas pores, unmelted powder, spatter inclusions), rough as-built surfaces, residual stress, anisotropic microstructure, and layer-wise interfaces. These features often dominate fatigue life more than the nominal strength of the alloy. **Fracture mechanics** quantifies the driving force for crack extension and compares it to material resistance. **Fatigue** describes progressive damage under cyclic loads, typically separated into crack initiation and crack propagation stages.

**Key Points**

- Fatigue performance of as-built AM metals is usually **lower and more scattered** than wrought equivalents, mainly because of surface roughness, near-surface defects, and tensile residual stress. Machined, polished, and HIP-treated parts can approach wrought behavior, though results vary by alloy and process [Unverified].
- Fatigue life is commonly governed by the **largest critical defect** near the surface or in a high-stress region, so extreme-value statistics and defect size metrics (for example $\sqrt{\text{area}}$) are more predictive than average porosity.
- Crack growth is described by Linear Elastic Fracture Mechanics (LEFM) through the stress intensity factor $K$ and the Paris-type law. Small and short cracks from defects require caution because LEFM assumptions can break down.
- Orientation, scan strategy, heat treatment, HIP, and surface finishing all materially change fatigue response.
- Numerical values in this document are typical orders of magnitude [Unverified] and depend on alloy, machine, parameters, and test method.

```mermaid
flowchart TD
    A["AM part fatigue and fracture"] --> B["Defects<br/>LOF, gas pores, inclusions"]
    A --> C["Surface condition<br/>roughness, sub-surface pores"]
    A --> D["Residual stress"]
    A --> E["Microstructure<br/>anisotropy, texture, phases"]
    B --> F["Crack initiation site"]
    C --> F
    D --> G["Mean stress effect"]
    E --> H["Crack path and threshold"]
    F --> I["Fatigue life"]
    G --> I
    H --> I
    I --> J["Mitigation:<br/>HIP, machining, heat treatment, design"]
```

---

### Fundamentals of Fracture Mechanics

#### Stress Concentration and the Inglis Solution

For an elliptical hole of semi-axes $a$ (perpendicular to load) and $b$ in a plate under remote tensile stress $\sigma$, the maximum stress at the tip is:

$$\sigma_{max}=\sigma\left(1+\frac{2a}{b}\right)=\sigma\left(1+2\sqrt{\frac{a}{\rho_t}}\right)$$

where $\rho_t=b^2/a$ is the tip radius. As $\rho_t\to0$ (a sharp crack), the elastic stress becomes singular, which motivates the stress intensity approach.

#### Griffith Energy Balance

Fracture occurs when the elastic energy release rate $G$ equals the energy needed to create new surface, $G_c$. For a through-thickness crack of length $2a$ in an infinite plate under plane stress:

$$\sigma_f=\sqrt{\frac{2E\gamma_s}{\pi a}}$$

with surface energy $\gamma_s$. For ductile metals, plastic work dominates, and $\gamma_s$ is replaced by an effective $\gamma_s+\gamma_p$.

#### Stress Intensity Factor

In LEFM, the stress field near a crack tip scales as:

$$\sigma_{ij}=\frac{K}{\sqrt{2\pi r}}f_{ij}(\theta)$$

where $r$ is the distance from the tip. The stress intensity factor has the general form:

$$K=Y\,\sigma\sqrt{\pi a}$$

with geometry factor $Y$ (equal to 1 for a central through-crack in an infinite plate; about 1.12 for an edge crack in a semi-infinite plate).

| Mode | Loading | Crack face displacement |
| --- | --- | --- |
| Mode I | Tension normal to crack plane | Opening |
| Mode II | In-plane shear | Sliding |
| Mode III | Out-of-plane shear | Tearing |

Mode I is the most common design concern, and $K_I$ is the typical parameter used for AM defect assessment.

#### Energy Release Rate and Fracture Toughness

The relationship between $G$ and $K$:

$$G=\frac{K^2}{E'},\qquad E'=\begin{cases}E & \text{plane stress}\\ \dfrac{E}{1-\nu^2} & \text{plane strain}\end{cases}$$

Fracture occurs when $K_I\ge K_{Ic}$ (plane-strain fracture toughness), a material property measured under constrained conditions (ASTM E399, or ASTM E1820 for elastic-plastic toughness $J_{Ic}$).

**Example: Critical Flaw Size**

A Ti-6Al-4V part with $K_{Ic}=60\ \mathrm{MPa\sqrt{m}}$ carries a remote stress $\sigma=400$ MPa and contains an internal penny-shaped defect approximated by $Y=0.64\cdot2=1.28$ for an embedded circular flaw of radius $a$ (using $K=\dfrac{2}{\pi}\sigma\sqrt{\pi a}$, so $Y_{eff}\approx1.13\cdot\dfrac{2}{\pi}\sqrt{\pi}\approx0.64$ for the form $K=Y\sigma\sqrt{\pi a}$):

$$a_c=\frac{1}{\pi}\left(\frac{K_{Ic}}{Y\sigma}\right)^2=\frac{1}{\pi}\left(\frac{60}{0.64\times400}\right)^2=\frac{1}{\pi}(0.234)^2\approx0.0175\ \mathrm{m}$$

**Output:** a critical defect radius of roughly 17 mm, far larger than typical AM pores (tens to hundreds of micrometers). Static fracture is therefore rarely controlled by pores under quasi-static loads in tough alloys; **fatigue**, where sub-critical growth occurs, is the dominant concern. [Inference] In brittle materials (ceramics, some hardened steels, high-strength Al alloys with low toughness), critical flaws are much smaller.

#### Plasticity at the Crack Tip

The plastic zone size (Irwin) under plane stress:

$$r_p\approx\frac{1}{2\pi}\left(\frac{K}{\sigma_y}\right)^2$$

and approximately one third of this under plane strain. LEFM is valid if the plastic zone is small compared to crack length, ligament, and thickness. ASTM E399 requires specimen dimensions satisfying:

$$a,\;B,\;(W-a)\ge2.5\left(\frac{K_{Ic}}{\sigma_y}\right)^2$$

For ductile materials and larger plastic zones, the J-integral and CTOD parameters are used:

$$J=\int_\Gamma\left(W\,dy-T_i\frac{\partial u_i}{\partial x}ds\right)$$

with $W$ the strain energy density and $T_i$ the traction vector. In small-scale yielding, $J=G$.

---

### Fracture Toughness of AM Materials

Toughness in AM parts depends on defects, phases, texture, and build orientation.

| Factor | Effect on toughness |
| --- | --- |
| Lack-of-fusion porosity | Reduces effective ligament and acts as pre-crack; strongly reduces toughness |
| Orientation (crack plane relative to layers) | Cracks running along layer or melt-pool boundaries can show lower toughness |
| Microstructure (e.g., $\alpha'$ martensite in as-built Ti-6Al-4V) | High strength, lower ductility and toughness than annealed lamellar $\alpha+\beta$ |
| HIP and heat treatment | Close porosity, coarsen microstructure, raise ductility and often toughness |
| Interstitials (O, N) | Raise strength but lower toughness (important in Ti) |
| Residual stress | Adds to applied $K$; can influence crack path |

Reported $K_{Ic}$ ranges (illustrative, widely varying) [Unverified]: Ti-6Al-4V roughly 40 to 90 $\mathrm{MPa\sqrt{m}}$; 316L and other austenitic steels very high (often measured with $J$-based methods); IN718 roughly 80 to 100+ $\mathrm{MPa\sqrt{m}}$; AlSi10Mg much lower (around 20 to 40 $\mathrm{MPa\sqrt{m}}$ depending on heat treatment and porosity).

---

### Fatigue Fundamentals

#### Cyclic Loading Parameters

For constant-amplitude loading:

$$\Delta\sigma=\sigma_{max}-\sigma_{min},\quad\sigma_a=\frac{\Delta\sigma}{2},\quad\sigma_m=\frac{\sigma_{max}+\sigma_{min}}{2},\quad R=\frac{\sigma_{min}}{\sigma_{max}}$$

| $R$ | Loading |
| --- | --- |
| $-1$ | Fully reversed |
| $0$ | Zero-to-tension |
| $0.1$ | Common tension-tension test ratio |

#### Three Stages of Fatigue

1. **Crack initiation:** localized cyclic plasticity forms slip bands (persistent slip bands), and in AM parts initiation is dominated by defects, which shorten or eliminate this stage.
2. **Stable crack propagation:** growth governed by $\Delta K$ (Paris regime).
3. **Final fracture:** unstable growth when $K_{max}\to K_c$ or net-section yielding.

```mermaid
flowchart LR
    I["Stage 1: Initiation<br/>slip bands, defects, notches"] --> S["Stage 2: Short crack growth<br/>microstructure-sensitive"]
    S --> P["Stage 3: Long crack (Paris regime)<br/>LEFM applies"]
    P --> F["Final fracture<br/>K_max reaches K_c"]
    D["AM defect near surface"] -.-> S
    D -.-> P
```

---

### Stress-Life (S-N) Approach

The S-N (Wöhler) curve relates stress amplitude to cycles to failure $N_f$. The **Basquin relation** for the high-cycle regime:

$$\sigma_a=\sigma_f'(2N_f)^b$$

where $\sigma_f'$ is the fatigue strength coefficient and $b$ is the Basquin exponent (typically $-0.05$ to $-0.12$ for metals [Unverified]).

**Endurance limit and fatigue strength:**

- Ferrous alloys often display a knee (endurance limit) near $10^6$ to $10^7$ cycles.
- Ti, Al, and Ni alloys generally show continuing decline, so a **fatigue strength at $N$ cycles** (for example at $10^7$) is reported instead. AM parts with critical defects, especially under very high cycle fatigue (VHCF, $>10^7$ cycles), may fail beyond nominal endurance limits. [Inference]

#### Mean Stress Corrections

| Model | Expression | Notes |
| --- | --- | --- |
| Goodman | $\dfrac{\sigma_a}{\sigma_{ar}}+\dfrac{\sigma_m}{\sigma_{u}}=1$ | Conservative for ductile metals |
| Gerber | $\dfrac{\sigma_a}{\sigma_{ar}}+\left(\dfrac{\sigma_m}{\sigma_{u}}\right)^2=1$ | Fits ductile data better under tension |
| Morrow | $\sigma_a=(\sigma_f'-\sigma_m)(2N_f)^b$ | Common in strain-life form |
| Smith-Watson-Topper (SWT) | $\sigma_{max}\,\varepsilon_a E=(\sigma_f')^2(2N_f)^{2b}$ | Often used when mean stress is tensile; accounts for $\sigma_{max}$ |

where $\sigma_{ar}$ is the fully reversed fatigue strength and $\sigma_u$ is the ultimate tensile strength. **Residual tensile stress** in AM parts acts as a mean stress and lowers fatigue strength, while compressive residual stress (from peening) raises it.

**Example: Goodman Correction**

An AM 17-4PH part has fully reversed fatigue strength $\sigma_{ar}=450$ MPa at $10^7$ cycles and $\sigma_u=1100$ MPa. It sees a mean stress of 200 MPa (including residual stress). The allowable amplitude:

$$\sigma_a=\sigma_{ar}\left(1-\frac{\sigma_m}{\sigma_u}\right)=450\left(1-\frac{200}{1100}\right)=450(0.818)\approx368\ \mathrm{MPa}$$

**Output:** The allowable stress amplitude drops from 450 MPa to about 368 MPa, a reduction of roughly 18%, because of the tensile mean stress.

#### Python Example: Basquin Fit and Life Prediction

```python
import numpy as np

# Illustrative S-N data (stress amplitude MPa, cycles to failure)
S = np.array([520, 470, 430, 400, 380])
N = np.array([5e4, 1.5e5, 5e5, 1.8e6, 6e6])

# Linear regression in log-log space: log(S) = log(A) + b*log(N)
b, logA = np.polyfit(np.log10(N), np.log10(S), 1)
A = 10**logA

def life(stress_amp):
    """Cycles to failure from fitted Basquin-type law S = A * N^b."""
    return (stress_amp / A) ** (1.0 / b)

print(f"b = {b:.4f}, A = {A:.1f} MPa")
print(f"Predicted life at 450 MPa: {life(450):.3e} cycles")
```

[Unverified] The data are synthetic and for demonstration. Real AM fatigue data show substantial scatter, and fits must include statistical treatment (for example, ASTM E739, probabilistic S-N curves, and run-out handling).

---

### Strain-Life Approach

For low-cycle fatigue (LCF), where plastic strain matters, the **Coffin-Manson-Basquin** relation:

$$\varepsilon_a=\frac{\sigma_f'}{E}(2N_f)^b+\varepsilon_f'(2N_f)^c$$

where $\varepsilon_f'$ is the fatigue ductility coefficient and $c$ is the fatigue ductility exponent (typically $-0.5$ to $-0.7$). The first term is elastic (dominates at long lives) and the second is plastic (dominates at short lives). The transition life $2N_t$ occurs where elastic and plastic strain amplitudes are equal.

AM considerations: Low ductility in as-built materials (for example martensitic Ti-6Al-4V) reduces $\varepsilon_f'$ and therefore LCF life.

---

### Fatigue Crack Growth and LEFM

#### The Paris-Erdogan Law

In the stable propagation regime:

$$\frac{da}{dN}=C(\Delta K)^m,\qquad\Delta K=Y\,\Delta\sigma\sqrt{\pi a}$$

where $C$ and $m$ are material constants ($m$ is typically 2 to 4 for metals, [Unverified]).

```mermaid
flowchart TD
    R1["Region I<br/>Near-threshold: ΔK_th<br/>microstructure and R-ratio sensitive"] --> R2["Region II<br/>Paris regime: log-log linear<br/>da/dN = C (ΔK)^m"]
    R2 --> R3["Region III<br/>K_max → K_c<br/>rapid acceleration, fracture"]
```

**Crack growth thresholds:** Below the threshold $\Delta K_{th}$, long cracks do not grow. Typical $\Delta K_{th}$ values for structural metals fall in the range of a few $\mathrm{MPa\sqrt{m}}$ (about 2 to 8 [Unverified]), depending on $R$, microstructure, and environment.

**Forman/NASGRO-type extensions** incorporate the $R$-ratio and the approach to fracture:

$$\frac{da}{dN}=\frac{C(\Delta K)^m}{(1-R)K_c-\Delta K}$$

#### Integration to Estimate Propagation Life

The number of cycles to grow a crack from initial size $a_0$ to final size $a_f$:

$$N_p=\int_{a_0}^{a_f}\frac{da}{C\left(Y\Delta\sigma\sqrt{\pi a}\right)^m}$$

For constant $Y$ and $m\ne2$:

$$N_p=\frac{a_f^{\,1-m/2}-a_0^{\,1-m/2}}{C\,(Y\Delta\sigma\sqrt{\pi})^m\,(1-m/2)}$$

**Example: Life from an Initial Pore-Like Flaw**

Take $C=1\times10^{-11}$ (units such that $da/dN$ is in m/cycle for $\Delta K$ in $\mathrm{MPa\sqrt{m}}$), $m=3$, $Y=1.12$ (surface flaw), $\Delta\sigma=300$ MPa, $a_0=100\ \mu\mathrm{m}=1\times10^{-4}$ m, $a_f=2\ \mathrm{mm}=2\times10^{-3}$ m.

With $m=3$, $1-m/2=-0.5$:

$$N_p=\frac{a_f^{-0.5}-a_0^{-0.5}}{C\,(Y\Delta\sigma\sqrt{\pi})^3(-0.5)}$$

Compute: $a_f^{-0.5}=22.36$, $a_0^{-0.5}=100$, so the numerator is $22.36-100=-77.64$. The factor $(Y\Delta\sigma\sqrt{\pi})=1.12\times300\times1.7725\approx595.6$, cubed $\approx2.113\times10^{8}$. Denominator: $(1\times10^{-11})(2.113\times10^{8})(-0.5)=-1.057\times10^{-3}$.

$$N_p=\frac{-77.64}{-1.057\times10^{-3}}\approx7.3\times10^{4}\ \text{cycles}$$

**Output:** about 73,000 cycles of propagation from a 100 µm surface flaw to 2 mm at $\Delta\sigma=300$ MPa. Because $\Delta K$ at $a_0$ is $595.6\times\sqrt{10^{-4}}\times$ (unit scaling) $\approx 5.96\ \mathrm{MPa\sqrt{m}}$, the flaw is above a typical threshold and grows. [Inference] Halving $\Delta\sigma$ increases $N_p$ by $2^{3}=8$, which illustrates the steep stress sensitivity.

#### Crack Closure and $R$-Ratio Effects

Crack closure (plasticity-, roughness-, oxide-induced) reduces the effective driving force:

$$\Delta K_{eff}=K_{max}-K_{op}$$

where $K_{op}$ is the opening stress intensity. Tensile residual stress in AM parts raises the effective $R$ at the crack tip (reducing closure), which **increases** crack growth rates and lowers thresholds in as-built parts relative to stress-relieved parts. [Inference] Effects are most significant for small cracks.

#### Short Crack Behavior

Cracks that are small relative to microstructural features (grain size, melt-pool width, lamellar colony size) or to the plastic zone exhibit anomalous behavior:

- They grow at $\Delta K$ below the long-crack threshold.
- Growth rates show strong variation and retardation at microstructural barriers.
- Crack closure has not yet developed fully.

The **El Haddad-Topper-Smith** characteristic length $a_0^*$ bridges the endurance limit and threshold regimes:

$$a_0^*=\frac{1}{\pi}\left(\frac{\Delta K_{th}}{Y\,\Delta\sigma_{e}}\right)^2$$

and the effective threshold for short cracks:

$$\Delta K_{th,eff}=\Delta K_{th}\sqrt{\frac{a}{a+a_0^*}}$$

where $\Delta\sigma_e$ is the smooth-specimen endurance range. Defects smaller than roughly $a_0^*$ are not strongly damaging, while larger defects follow LEFM. This framework underlies the **Kitagawa-Takahashi diagram**.

```mermaid
flowchart LR
    KT["Kitagawa-Takahashi diagram"] --> A["Small defects:<br/>threshold set by endurance limit<br/>(Δσ_e, flat)"]
    KT --> B["Transition size a0*"]
    KT --> C["Large defects:<br/>threshold set by ΔK_th<br/>(slope -1/2 in log-log)"]
    A --> D["Defect tolerant region"]
    C --> E["Defect controlled region"]
```

---

### The Defect-Based Approach: Murakami $\sqrt{\text{area}}$ Model

For small defects and inclusions, Murakami proposed that the defect behaves as a crack with size characterized by $\sqrt{\text{area}}$, the square root of the area of the defect projected perpendicular to the loading direction. The fatigue limit (fully reversed, $R=-1$) estimate:

$$\sigma_w=\frac{C_M\,(HV+120)}{\left(\sqrt{\text{area}}\right)^{1/6}}\quad[\mathrm{MPa}]$$

with Vickers hardness $HV$ in $\mathrm{kgf/mm^2}$ and $\sqrt{\text{area}}$ in micrometers. The constant $C_M$ depends on defect location:

| Defect location | $C_M$ |
| --- | --- |
| Surface | 1.43 |
| Near-surface (sub-surface touching) | 1.41 |
| Internal | 1.56 |

This illustrates that **surface and near-surface defects are more damaging than internal ones**, with lower predicted fatigue limits at equal size. A mean stress correction is often included:

$$\sigma_w=\frac{C_M\,(HV+120)}{\left(\sqrt{\text{area}}\right)^{1/6}}\left[\frac{1-R}{2}\right]^{\alpha},\quad\alpha=0.226+HV\times10^{-4}$$

[Inference] The Murakami model was developed for steels with small defects; its use for AM alloys (Ti, Al, Ni) and for large lack-of-fusion defects is an extension that has shown useful but variable correlation.

**Example: Fatigue Limit Estimate for a Near-Surface Pore**

A 316L AM part with $HV=200$ and a near-surface pore of $\sqrt{\text{area}}=80\ \mu\mathrm{m}$:

$$\sigma_w=\frac{1.41(200+120)}{80^{1/6}}=\frac{451.2}{1.675}\approx269\ \mathrm{MPa}$$

**Output:** Predicted fully reversed fatigue limit of about 270 MPa for that defect size. Increasing the defect to $\sqrt{\text{area}}=300\ \mu\mathrm{m}$ gives $300^{1/6}=2.59$, so $\sigma_w\approx174$ MPa, a drop of about 35%. [Unverified] These values are illustrative; calibrate the model against test data for the specific alloy and condition.

#### Extreme Value Statistics

Because fatigue failure initiates at the **largest** defect in the highly stressed volume, the maximum defect size follows an extreme value distribution, typically the Gumbel (Type I) distribution:

$$F(x)=\exp\left[-\exp\left(-\frac{x-\lambda}{\delta}\right)\right]$$

where $\lambda$ is the location parameter and $\delta$ the scale parameter. The **return period** $T$ gives the expected maximum defect size in a component of volume $V$ from an inspection volume $V_0$:

$$T=\frac{V}{V_0},\qquad x_{max}=\lambda-\delta\ln\left[-\ln\left(1-\frac{1}{T}\right)\right]$$

This allows estimating the worst defect in a real component from measured defects in a small sample (for example, from metallographic sections or CT data). [Inference] The approach assumes that defects are independent and that sampling is representative, and CT resolution limits can bias small-defect detection.

---

### AM-Specific Factors Affecting Fatigue and Fracture

#### Defect Types

| Defect | Origin | Shape and effect |
| --- | --- | --- |
| Lack of fusion (LOF) | Insufficient energy or hatch overlap | Planar, irregular voids, often with unmelted powder; sharp tips; most damaging |
| Gas porosity | Trapped gas from powder or keyhole collapse | Spherical, less severe stress concentration; keyhole pores can be larger |
| Keyhole pores | Excess energy and vapor depression | Deep, round voids at scan track bottoms |
| Inclusions, spatter, oxides | Contamination, spatter redeposition | Brittle second-phase initiation sites |
| Microcracks | Hot cracking or strain-age cracking (susceptible Ni and Al alloys) | Sharp cracks along grain boundaries |
| Delamination | Weak interlayer bond | Planar flaws perpendicular to build direction |

**Shape matters:** Sharp, flat LOF defects oriented perpendicular to the load are far more detrimental than spherical pores of equal volume, because the stress concentration and effective crack size are larger. The defect's size in the loading-normal projection matters more than its volume.

#### Surface Roughness

As-built surfaces of PBF-LB/M parts show arithmetic roughness $R_a$ from a few micrometers to 20 µm or more, with partially fused powder particles and sub-surface notches. Roughness behaves like an array of micro-notches and is a dominant initiation source in as-built parts. A fatigue notch factor approach:

$$K_f=1+q\,(K_t-1),\qquad q=\frac{1}{1+a_N/\rho_n}$$

where $K_t$ is the theoretical stress concentration factor, $q$ is the notch sensitivity, $a_N$ is a material length (Peterson) and $\rho_n$ is notch radius. Machining or polishing the surface typically yields the largest single improvement in fatigue strength. [Inference] Surface condition effects are largest in high-strength alloys that are notch-sensitive.

Internal channels and lattice struts produced by AM cannot be machined, so roughness of as-built internal surfaces must be accounted for in design, often using knock-down factors or experimental fatigue data for the as-built condition.

#### Residual Stress

Tensile near-surface residual stress increases effective mean stress and reduces fatigue strength, and it alters crack growth. Stress-relief heat treatment, HIP, and surface compressive treatments (shot peening, laser shock peening) mitigate this effect. [Inference] Stress relief in as-built high-strength alloys can significantly increase fatigue life, and is typically done before support removal and machining.

#### Microstructure and Anisotropy

- **Columnar grains** aligned with the build direction, strong crystallographic texture, and melt-pool boundaries introduce anisotropic strength, ductility, and crack growth rates.
- Loading direction relative to layers affects how defects present to the load. Specimens loaded parallel to layers may see planar LOF defects oriented perpendicular to the loading direction (more damaging) than those loaded perpendicular to layers, in some scan strategies. [Inference] The direction of worst performance depends on process, defect morphology, and geometry and should be verified for each case.
- Fine martensitic microstructures (as-built Ti-6Al-4V, 17-4PH, maraging steel) have high strength but limited crack growth resistance and reduced toughness relative to annealed microstructures. Post-process heat treatments tailor the trade-off.

#### Orientation and Geometry

Build orientation determines layer interface alignment, support location, surface quality (downskin roughness is typically worse), and the orientation of defects relative to principal stress. Downward-facing surfaces and overhangs have higher roughness and dross, lowering fatigue performance locally.

#### Porosity-Dependent Fatigue Trends

Fatigue strength generally decreases with porosity, with critical dependence on maximum pore size and proximity to the surface. A widely reported empirical relation of yield and ultimate strength to porosity fraction $P$ is of the form:

$$\sigma=\sigma_0\exp(-bP)$$

[Unverified] where $b$ is a fitting parameter; such relations describe quasi-static behavior and underestimate the sensitivity of fatigue, which is governed by the extreme defect rather than average porosity.

---

### Post-Processing for Fatigue and Fracture Performance

| Treatment | Effect | Limitations |
| --- | --- | --- |
| Stress-relief anneal | Reduces residual stress and distortion | Does not close pores; modest microstructure change |
| Hot Isostatic Pressing (HIP) | Closes internal pores and LOF voids (not surface-connected); improves fatigue and ductility | Does not heal surface-connected defects; may coarsen grains; cost; argon-filled pores can re-open on later heating |
| Machining / polishing | Removes rough surface and sub-surface defects; large fatigue benefit | Not possible for internal channels; requires machining allowance |
| Shot peening / laser shock peening | Introduces compressive residual stress and work-hardens surface | Roughness may increase with peening; depth of compression limited |
| Chemical or electropolishing / abrasive flow | Smooths internal and complex surfaces | Geometry limits; removes material unevenly |
| Heat treatment (solution, aging) | Tailors microstructure and strength | Must balance strength, ductility, and crack growth resistance |

**Combined treatments** (HIP plus machining) often give the best performance, approaching wrought-like fatigue behavior in many alloys [Unverified].

```mermaid
flowchart TD
    P["As-built AM part"] --> SR["Stress relief<br/>(on baseplate)"]
    SR --> RM["Removal from baseplate"]
    RM --> H["HIP<br/>(close internal porosity)"]
    H --> HT["Heat treatment<br/>(tailor microstructure)"]
    HT --> MC["Machining / polishing<br/>(remove surface defects)"]
    MC --> SP["Surface treatment<br/>(shot peening if required)"]
    SP --> IN["Inspection<br/>(CT, dye penetrant, NDT)"]
    IN --> FP["Fatigue-critical part"]
```

---

### Damage Tolerance and Design Philosophy

| Approach | Principle | AM relevance |
| --- | --- | --- |
| Safe-life | Part is retired after a calculated service life with a large scatter factor | Used with conservative scatter factors for AM due to variability |
| Fail-safe | Redundant load paths contain failure | Redundant topologies, multiple load paths |
| Damage tolerance | Assume initial flaws (at NDT detection limit) and show they do not grow to failure within inspection intervals | Requires reliable NDT; AM defects and complex geometry complicate inspection |
| Probabilistic | Use distributions of defect size, loading, and material properties | Well-suited to AM variability and extreme-value defect statistics |

#### Damage Tolerance Workflow

1. Identify fatigue-critical locations using FEA of the stress state (including residual stress where known).
2. Define initial flaw size from the NDT detection threshold (probability of detection curve, e.g., $a_{90/95}$) or from process-qualification defect data.
3. Compute $K(a)$ using geometry-specific solutions or finite element crack-growth tools.
4. Integrate crack growth (Paris, NASGRO-type) under the load spectrum to obtain $N_p$.
5. Set the inspection interval (commonly a fraction of the computed life, for example half, [Unverified]) and apply scatter factors.

#### Linear Damage Accumulation

For variable-amplitude loading, the Palmgren-Miner rule:

$$D=\sum_i\frac{n_i}{N_{f,i}}\qquad(\text{failure when }D\ge1)$$

where $n_i$ is the applied number of cycles at stress level $i$ and $N_{f,i}$ is the life at that level. The rule ignores load sequence effects and is commonly applied with a conservative design value of $D<1$ (often 0.3 to 1.0 depending on the code and material [Unverified]). Sequence effects like overload retardation in crack growth require more advanced models (Wheeler, Willenborg, or strip-yield models).

---

### Testing and Characterization

| Test | Standard | Purpose |
| --- | --- | --- |
| Axial fatigue (S-N) | ASTM E466, ISO 1099 | Stress-life curves |
| Strain-controlled fatigue | ASTM E606 | Strain-life (LCF) behavior |
| Fatigue crack growth rate | ASTM E647 | $da/dN$ vs $\Delta K$, $\Delta K_{th}$ |
| Plane-strain fracture toughness | ASTM E399 | $K_{Ic}$ |
| Elastic-plastic toughness | ASTM E1820 | $J_{Ic}$, J-R curve, CTOD |
| Statistical analysis of fatigue data | ASTM E739 | Regression and scatter handling |
| Rotating-beam and ultrasonic fatigue | ISO 1143, research methods | Very high cycle fatigue screening |
| AM-specific guidance | ASTM F3122, ISO/ASTM 52900-series and ASTM WK/ISO 52904-type documents | Evaluation of AM metal specimens and process qualification |

[Unverified] Standards listed are commonly cited; verify current editions and their applicability to AM-specific specimens before use.

**Key test design considerations for AM:**

- Specify **build orientation**, position on plate, and surface condition (as-built, machined, polished) for every specimen.
- Use enough specimens to capture scatter; AM fatigue data often require more replicates than wrought data.
- Include defect characterization (CT, fractography) to link failures to initiation sites.
- For crack growth testing, note that residual stress can bias $da/dN$ results (especially near threshold), so stress-relieved specimens or residual stress measurements and compensation are needed.

#### Fractography

Post-failure examination (SEM) identifies:

- **Initiation site:** surface notch, near-surface pore, or internal LOF defect, often with a "fish-eye" pattern for internal initiation in VHCF.
- **Beach marks and striations:** crack advance markings under variable or constant amplitude loading.
- **Final fracture zone:** dimples (ductile) or cleavage and intergranular features (brittle).

---

### Fatigue of AM Lattice Structures and Thin Features

- Struts in lattice structures are small relative to defect and roughness scales, so surface roughness and partially attached powder dominate behavior; the strut's effective cross-section may be lower than nominal.
- Stress concentrations at nodes (strut junctions) control initiation; fillets and node design strongly affect fatigue life.
- Fatigue performance is commonly normalized by **strut-level stress** computed by beam or solid FE models, with relative fatigue strength of lattices often reported at about 10 to 40% of yield for as-built conditions [Unverified], varying widely with topology, alloy, and surface finish.
- Post-processing (chemical etching, HIP) can substantially improve lattice fatigue life but alters strut dimensions, which must be measured and included in design.

---

### Environmental and Thermal Effects

- **Corrosion fatigue:** combined cyclic loading and aggressive environment reduce life and eliminate the endurance limit; surface porosity and roughness trap corrosive media.
- **Elevated temperature:** creep-fatigue interaction and oxidation matter for Ni superalloys and Ti; microstructure (grain size, $\gamma'$ distribution) from AM and post-heat treatment control performance.
- **Hydrogen and interstitial uptake:** can embrittle some alloys and reduce fracture toughness and crack growth resistance.

---

### Worked Example: Combined Assessment of a Bracket

**Problem:** An AM Ti-6Al-4V bracket is machined on critical surfaces and HIPed. The most critical location sees a cyclic stress $\Delta\sigma=400$ MPa at $R=0.1$. NDT can reliably detect only internal defects of $2a=300\ \mu\mathrm{m}$. Using $C=3\times10^{-12}$ (m/cycle, $\mathrm{MPa\sqrt{m}}$), $m=3$, $K_{Ic}=60\ \mathrm{MPa\sqrt{m}}$, $Y=1.12$, and $\Delta K_{th}=3\ \mathrm{MPa\sqrt{m}}$, estimate whether a detection-limit surface flaw of depth $a_0=150\ \mu\mathrm{m}$ is growing and estimate the propagation life to $a_f=1$ mm.

**Step 1: Driving force at the initial flaw**

$$\Delta K_0=Y\Delta\sigma\sqrt{\pi a_0}=1.12\times400\times\sqrt{\pi\times1.5\times10^{-4}}=448\times0.02171\approx9.73\ \mathrm{MPa\sqrt{m}}$$

Since $\Delta K_0=9.7>\Delta K_{th}=3$, the flaw grows.

**Step 2: Check maximum stress intensity against toughness**

$$\sigma_{max}=\frac{\Delta\sigma}{1-R}=\frac{400}{0.9}=444\ \mathrm{MPa},\quad K_{max,0}=1.12\times444\times0.02171\approx10.8\ \mathrm{MPa\sqrt{m}}\ll K_{Ic}$$

No unstable fracture initially.

**Step 3: Integrate crack growth** ($m=3$, $a_f^{-0.5}=31.62$, $a_0^{-0.5}=81.65$)

$$N_p=\frac{a_f^{-0.5}-a_0^{-0.5}}{C\,(Y\Delta\sigma\sqrt\pi)^3(-0.5)}=\frac{31.62-81.65}{(3\times10^{-12})(1.12\times400\times1.7725)^3(-0.5)}$$

The term $1.12\times400\times1.7725=794.1$, cubed $\approx5.007\times10^{8}$. Denominator: $(3\times10^{-12})(5.007\times10^{8})(-0.5)=-7.51\times10^{-4}$.

$$N_p=\frac{-50.03}{-7.51\times10^{-4}}\approx6.7\times10^{4}\ \text{cycles}$$

**Output:** about 67,000 cycles of propagation from the detection limit to 1 mm. With a scatter factor of 4 and inspection at half-life, the inspection interval is roughly $6.7\times10^4/(4\times2)\approx8\times10^3$ cycles. [Inference] This demonstrates that at 400 MPa amplitude the part is highly sensitive to undetected defects; design stress must be lowered, or inspection capability improved, to reach long service intervals.

**Conclusion of example:** Because $N_p\propto\Delta\sigma^{-m}$, reducing $\Delta\sigma$ by 25% (to 300 MPa) increases $N_p$ by $(4/3)^3\approx2.4\times$, and improves the margin further by reducing $\Delta K$ toward the threshold.

---

### Common Failure Modes and Diagnosis

| Observation | Likely cause | Corrective action |
| --- | --- | --- |
| Fatigue initiation at surface roughness in as-built part | Surface notches, partially fused powder | Machine, polish, or chemically treat; apply knock-down factor |
| Initiation at subsurface planar voids | LOF defects | Adjust parameters; HIP; improve hatch overlap; CT screening |
| Initiation at internal pore after HIP | Argon-filled pores re-opened, or surface-connected pores not closed | Verify HIP cycle; avoid post-HIP high-temperature exposure; machine subsurface layer |
| Low fatigue strength despite good density | Tensile residual stress, martensitic microstructure | Stress relief, heat treatment, shot peening |
| Large scatter between specimens | Variable defect population, plate position effects | Improve process control, increase specimen count, statistical qualification |
| Anisotropic fatigue behavior | Defect orientation, texture, layer interfaces | Orient parts to load, test per orientation, adjust scan strategy |
| Early crack growth in near-threshold regime | High effective $R$ from residual stress | Stress relieve, measure and compensate residual stress in tests |
| Premature failure at lattice nodes | Stress concentration and roughness | Add fillets, optimize node design, surface finish |
| Environmental crack acceleration | Corrosion fatigue, hydrogen | Protective coatings, material selection, environmental testing |

---

### Design Guidelines

- Treat **surface finish and defect size** as primary design variables; use fatigue data representative of the actual condition (as-built, machined, HIPed).
- Orient fatigue-critical surfaces to be **machinable** and avoid unsupported downskin surfaces at high-stress locations.
- Design **generous fillets** and smooth transitions to reduce $K_t$; avoid sharp internal corners and abrupt section changes.
- Keep **critical regions away from support contact points** and known defect-prone zones (thin walls, overhangs).
- Apply **HIP plus machining** for safety-critical, fatigue-loaded components where permitted, and verify with CT or other NDT.
- Use **damage tolerance** or **probabilistic** methods with conservative scatter factors and validated defect distributions.
- Qualify the **process**, not only the material: lock machine, parameters, powder lot controls, and post-processing, and verify with witness coupons built alongside production parts.
- Account for **residual stress** in fatigue assessment and in crack growth calculations, particularly for unrelieved parts.

---

### Conclusion

Fracture mechanics supplies the framework for predicting when and how cracks grow, through the stress intensity factor $K$, toughness $K_{Ic}$, and Paris-type crack growth laws, while fatigue analysis uses stress-life, strain-life, and defect-based approaches to predict life under cyclic loading. For additive parts, these tools must be adapted to the defect populations, surface roughness, residual stress, and anisotropic microstructures specific to AM processes. The critical defect, not average density, typically controls fatigue life, which motivates extreme-value statistics, the Murakami $\sqrt{\text{area}}$ model, and short-crack treatments such as the Kitagawa-Takahashi diagram. Post-processing (stress relief, HIP, machining, peening) and damage-tolerant design with process-specific qualification data are the principal routes to reliable fatigue performance in AM components.

### Related Topics

- Defect formation mechanisms: lack of fusion, keyhole porosity, and spatter
- Hot Isostatic Pressing and its effect on fatigue and fracture of AM alloys
- Residual stress measurement and its influence on crack growth
- Non-destructive evaluation: X-ray CT, ultrasonic, and eddy current inspection of AM parts
- Extreme value statistics and probabilistic fatigue design
- Fatigue of lattice and architected structures
- Surface finishing methods for AM, including internal channels
- Qualification and certification standards for fatigue-critical AM parts
- Corrosion fatigue and environmental effects in AM alloys
- Elastic-plastic fracture mechanics: J-integral and CTOD testing for AM materials