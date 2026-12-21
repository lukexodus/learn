## Relative Density and Property Scaling Laws


### Overview

**Relative density** is the single most important scalar descriptor of a cellular solid. It is the ratio of the effective (bulk) density of the lattice to the density of the fully dense parent material:

$$\bar{\rho} = \frac{\rho^*}{\rho_s} = \frac{V_{\text{solid}}}{V_{\text{envelope}}} = 1 - \phi$$

where $\rho^*$ is the effective lattice density, $\rho_s$ is the parent solid density, $V_{\text{solid}}$ is the volume of material, $V_{\text{envelope}}$ is the volume of the bounding region, and $\phi$ is the porosity (void volume fraction).

Effective properties of lattices and cellular materials (stiffness, strength, thermal and electrical conductivity, permeability, energy absorption) are strongly governed by $\bar{\rho}$. These dependencies are commonly expressed as **power-law scaling relations**, known as Gibson–Ashby relations:

$$\frac{P^*}{P_s} = C\,\bar{\rho}^{\,n}$$

where $P^*$ is the effective property of the lattice, $P_s$ is the same property of the parent material, $C$ is a prefactor depending on topology and loading direction, and $n$ is the scaling exponent set by the deformation mechanism.

```mermaid
flowchart TD
    A["Define unit cell topology and parameters"] --> B["Compute relative density from geometry"]
    B --> C{"Which property?"}
    C --> D["Stiffness, strength"]
    C --> E["Conductivity, permeability"]
    C --> F["Energy absorption"]
    D --> G{"Deformation mechanism"}
    G -->|"Stretching-dominated"| H["n near 1"]
    G -->|"Bending-dominated"| I["n near 2 (3D) or 3 (2D)"]
    E --> J["Effective-medium models and bounds"]
    F --> K["Plateau stress x densification strain"]
    H --> L["Fit C and n on log-log plot"]
    I --> L
    J --> L
    K --> L
    L --> M["Validate with FE homogenization and as-built coupons"]
```

**Key Points**

- $\bar{\rho}$ is a geometric quantity. The effective property is a function of $\bar{\rho}$, topology, loading direction and parent material properties.
- Power laws are slender-limit idealizations. At high relative density, node volume, strut thickness and non-affine effects cause deviations.
- Measured exponents and prefactors from additively manufactured (AM) lattices vary with material, machine, orientation and process parameters.

---

### Computing Relative Density

#### Definition Routes

Relative density can be obtained from design geometry, from measured mass, or from volumetric imaging.

| Method | Formula | Notes |
| --- | --- | --- |
| CAD / mesh volume | $\bar{\rho} = V_{\text{solid}}/V_{\text{envelope}}$ | Most accurate for nominal design; requires watertight mesh |
| Gravimetric | $\bar{\rho} = \dfrac{m}{\rho_s V_{\text{envelope}}}$ | Requires envelope volume from caliper or CAD; skin and powder traps bias results |
| Archimedes | $\bar{\rho} = \dfrac{\rho_{\text{part}}}{\rho_s}$ | For lattices, open porosity makes this unreliable unless sealed |
| Micro-CT | Voxel count of solid / total voxels | Captures as-built geometry; depends on threshold selection |

An important distinction: **lattice relative density** refers to the lattice region alone, while **part relative density** may include solid skins, shells and attachment features. Always state which is reported.

#### Analytical Slender-Limit Formulas

For strut-based unit cells with circular struts of radius $r$, total strut length per cell $L_{\text{tot}}$ and cell edge $a$, node overlap neglected:

$$\bar{\rho} \approx \frac{\pi r^2 L_{\text{tot}}}{a^3}$$

| Cell | $L_{\text{tot}}/a$ (unique struts per cell) | $\bar{\rho}$ (slender limit) |
| --- | --- | --- |
| Simple cubic | $3$ | $3\pi\,(r/a)^2 \approx 9.42\,(r/a)^2$ |
| BCC | $4\sqrt{3} \approx 6.93$ | $4\sqrt{3}\pi\,(r/a)^2 \approx 21.77\,(r/a)^2$ |
| Octet | $12\sqrt{2} \approx 16.97$ | $12\sqrt{2}\pi\,(r/a)^2 \approx 53.31\,(r/a)^2$ |
| Diamond | $4\sqrt{3} \approx 6.93$ | $4\sqrt{3}\pi\,(r/a)^2 \approx 21.77\,(r/a)^2$ |

For **plate-based** cubic cells with three orthogonal panel sets of thickness $t$, inclusion–exclusion on overlapping slabs gives:

$$\bar{\rho} = 3\tau - 3\tau^2 + \tau^3, \qquad \tau = \frac{t}{a}$$

For a **regular hexagonal honeycomb** (wall thickness $t$, wall length $l$), thin-wall approximation:

$$\bar{\rho} \approx \frac{2}{\sqrt{3}}\frac{t}{l}$$

For **sheet-type TPMS** (triply periodic minimal surface) cells with surface area $A_{\text{cell}}$ per cell of edge $a$ and sheet thickness $t$:

$$\bar{\rho} \approx \frac{A_{\text{cell}}}{a^2}\cdot\frac{t}{a}$$

For **skeletal TPMS** with level-set solid region $\phi(\mathbf{x}) \ge c$, the volume fraction is the fraction of the cell where the condition holds. At $c = 0$, the P, D and G surfaces give 50% by symmetry in the continuous limit.

#### Correction for Node Overlap

The slender formulas count material at nodes multiple times, so they **overestimate** $\bar{\rho}$ as $r/a$ grows. A common correction subtracts the overlap volume. For a node where $Z$ cylinders of radius $r$ meet, the overlap volume has an order of magnitude of $\sim r^3$ per node, so the correction scales as $(r/a)^3$ [Inference: order-of-magnitude statement; exact overlap depends on strut angles and node treatment]. The recommended practice is to compute $\bar{\rho}$ from the actual CAD volume after Boolean union.

**Example**

Size a BCC lattice for $\bar{\rho} = 0.10$ with $a = 4\ \text{mm}$:

$$\frac{r}{a} = \sqrt{\frac{0.10}{21.77}} \approx 0.0678 \;\Rightarrow\; r \approx 0.271\ \text{mm}, \quad d \approx 0.54\ \text{mm}$$

Because node overlap is neglected, the real CAD volume will be slightly lower. Iterate $r$ until the measured CAD volume ratio equals the target.

**Example**

Python code that computes relative density from a watertight mesh and compares with the analytical estimate for a unit cell:

```python
import numpy as np
import trimesh

def relative_density_from_mesh(path, envelope_volume):
    mesh = trimesh.load(path, force="mesh")
    if not mesh.is_watertight:
        raise ValueError("Mesh must be watertight for a reliable volume")
    return abs(mesh.volume) / envelope_volume

def bcc_rho_slender(r_over_a):
    return 4 * np.sqrt(3) * np.pi * r_over_a**2

def bcc_r_over_a(target_rho):
    return np.sqrt(target_rho / (4 * np.sqrt(3) * np.pi))

a = 4.0  # mm
for rho in (0.05, 0.10, 0.20):
    r = bcc_r_over_a(rho) * a
    print(f"target rho={rho:.2f}  r={r:.3f} mm  d={2*r:.3f} mm  r/a={r/a:.4f}")

# Usage with a cubic envelope of side n_cells * a:
# rho_cad = relative_density_from_mesh("bcc_3x3x3.stl", (3 * a) ** 3)
```

**Output**



```
target rho=0.05  r=0.192 mm  d=0.384 mm  r/a=0.0479
target rho=0.10  r=0.271 mm  d=0.543 mm  r/a=0.0678
target rho=0.20  r=0.383 mm  d=0.767 mm  r/a=0.0958
```

These are first-order slender-limit estimates and will overpredict the volume at larger $r/a$.

---

### The Gibson–Ashby Framework

#### Origin of the Exponents

The exponent follows from how a strut or wall of length $l$ and thickness $t$ (square cross-section) deforms. In 3D open-cell geometry, $\bar{\rho} \propto (t/l)^2$. Axial stiffness of a member is $\propto E_s t^2/l$, while transverse (bending) stiffness is $\propto E_s t^4/l^3$.

- **Stretching**: the lattice modulus scales as the axial stiffness per cell length, so $E^*/E_s \propto (t/l)^2 \propto \bar{\rho}$.
- **Bending**: $E^*/E_s \propto (t/l)^4 \propto \bar{\rho}^2$.

In 2D (struts with $\bar{\rho} \propto t/l$), bending gives $E^*/E_s \propto (t/l)^3 \propto \bar{\rho}^3$, while stretching remains $\propto \bar{\rho}$.

#### Mechanical Property Scaling

| Property | Stretching-dominated | Bending-dominated, 3D open cell | Bending-dominated, 2D |
| --- | --- | --- | --- |
| Young's modulus $E^*/E_s$ | $\propto \bar{\rho}$ | $\propto \bar{\rho}^2$ | $\propto \bar{\rho}^3$ |
| Shear modulus $G^*/E_s$ | $\propto \bar{\rho}$ | $\propto \bar{\rho}^2$ | $\propto \bar{\rho}^3$ |
| Plastic collapse $\sigma_{pl}^*/\sigma_{ys}$ | $\propto \bar{\rho}$ | $\propto \bar{\rho}^{3/2}$ | $\propto \bar{\rho}^2$ |
| Elastic buckling $\sigma_{el}^*/E_s$ | $\propto \bar{\rho}^2$ | $\propto \bar{\rho}^2$ | $\propto \bar{\rho}^3$ |
| Brittle crushing / fracture $\sigma_{cr}^*/\sigma_{fs}$ | $\propto \bar{\rho}$ | $\propto \bar{\rho}^{3/2}$ | $\propto \bar{\rho}^{3/2}$ |
| Fracture toughness $K_{IC}^*/(\sigma_{fs}\sqrt{\pi l})$ | $\propto \bar{\rho}$ | $\propto \bar{\rho}^{3/2}$ | $\propto \bar{\rho}^{3/2}$ |

Here $\sigma_{ys}$ is the yield strength of the parent solid, $\sigma_{fs}$ its modulus of rupture, and $l$ the cell member length. The $3/2$ exponent for plastic collapse in bending-dominated 3D cells arises because the fully plastic moment of a strut scales as $\sigma_{ys}t^3$, giving collapse stress $\sigma_{ys}(t/l)^3 \propto \bar{\rho}^{3/2}$.

Reference values used in the literature for open-cell foams are $C \approx 1$ for stiffness and $C \approx 0.3$ for plastic collapse. For strut lattices, prefactors vary widely with topology, so values should be obtained from beam FE or tests [Unverified: literature values vary between topologies and processes].

#### Pin-Jointed Prefactors for Stretching-Dominated Cells

For a pin-jointed truss with affine deformation, the stiffness tensor is:

$$C_{ijkl} = \bar{\rho}E_s\sum_m \phi_m\,n_i^m n_j^m n_k^m n_l^m$$

where $\mathbf{n}^m$ is the unit direction of strut family $m$ and $\phi_m$ is the strut volume fraction in that direction ($\sum_m\phi_m = 1$). This gives, in the pin-jointed limit:

| Cell | $E_{[100]}/(\bar{\rho}E_s)$ | Notes |
| --- | --- | --- |
| Simple cubic | $1/3$ | Only one of three strut sets carries axial load |
| Octet | $1/9$ | Stretching-dominated for all loadings |
| Isotropic strut distribution | $1/6$ | Upper reference for isotropic stretching-dominated trusses |
| BCC | $0$ | Mechanism along cube axes, bending needed |

These are upper-bound idealizations. Real AM lattices have rigid joints, imperfections and finite node volume, so measured prefactors are usually lower [Inference: typically knockdown factors of 0.3 to 0.8 are reported, varying by process].

#### Bulk Modulus Is Always Stretching-Dominated for Affine Lattices

Under hydrostatic loading with affine node motion, all struts are equally strained:

$$K^* = \frac{\bar{\rho}E_s}{d_{\text{dim}}^2}$$

with $d_{\text{dim}} = 3$ (3D) or $2$ (2D) in the pin-jointed limit [Inference: exact where symmetry enforces affine deformation]. The bulk modulus therefore scales linearly with $\bar{\rho}$ even for lattices whose uniaxial response is bending-dominated.

---

### Departures from Ideal Power Laws

#### Combined Linear and Quadratic Form

At finite density, real lattices combine axial and flexural contributions. A common empirical description is:

$$\frac{E^*}{E_s} = a\,\bar{\rho} + b\,\bar{\rho}^2$$

with local (apparent) exponent:

$$n_{\text{eff}}(\bar{\rho}) = \frac{d\ln E^*}{d\ln\bar{\rho}} = \frac{a\bar{\rho} + 2b\bar{\rho}^2}{a\bar{\rho} + b\bar{\rho}^2}$$

$n_{\text{eff}}$ always lies between 1 and 2 and increases with density when $a, b > 0$. Fitted exponents over a limited density range are therefore usually non-integer.

**Example**

Suppose $a = 0.10$ and $b = 0.50$ [Inference: illustrative values]:

| $\bar{\rho}$ | $E^*/E_s$ | $n_{\text{eff}}$ |
| --- | --- | --- |
| 0.02 | 0.00220 | 1.09 |
| 0.05 | 0.00625 | 1.20 |
| 0.10 | 0.01500 | 1.33 |
| 0.30 | 0.07500 | 1.60 |

#### Sources of Deviation

- **Finite node volume**: nodes add stiffness and mass not captured in the slender $\bar{\rho}$ formula, so measured $E^*$ at a given computed $\bar{\rho}$ is higher at large $r/a$.
- **Shear deformation**: Euler–Bernoulli beam theory underestimates compliance when $r/l$ exceeds about 0.1. Timoshenko beam theory or solid-element FE is more reliable [Inference: rule-of-thumb threshold].
- **Non-affine deformation**: nodes without inversion symmetry (diamond, Kelvin) relax and give stiffness below the affine upper bound.
- **Strut buckling**: elastic buckling scales as $\bar{\rho}^2$, so it can override the linear yield scaling of stretching-dominated lattices at low density.
- **Process effects in AM**: as-built strut diameter, surface roughness, porosity, residual stress and anisotropy of the parent material all shift $C$ and $n$.
- **Size effects**: with only a few cells across the specimen, boundary conditions dominate. Representative-volume guidance commonly recommends several cells (for example at least 5 to 10 per dimension) before effective properties converge [Inference: depends on topology and property].

#### Transition Density

Elastic buckling of axially loaded struts, scaling as $\bar{\rho}^2$, intersects the linear yield scaling at a transition density of order $\sigma_{ys}/E_s$ times a topology constant. Below this density, buckling governs strength in stretching-dominated lattices. This transition occurs at lower density for materials with high $E_s/\sigma_{ys}$ ratio only in the sense that the dimensionless ratio $\sigma_{ys}/E_s$ is small [Inference: order-of-magnitude estimate].

---

### Scaling of Non-Mechanical Properties

#### Thermal and Electrical Conductivity

For an open-cell lattice in which the solid phase carries the conduction and the void phase is negligible, simple bounds apply:

$$\frac{k^*}{k_s} \le \bar{\rho} \quad \text{(Voigt / parallel upper bound)}$$

The **Hashin–Shtrikman upper bound** for a two-phase isotropic composite with a void phase is:

$$\frac{k^*}{k_s} \le \frac{2\bar{\rho}}{3 - \bar{\rho}}$$

For a stretching-like (continuous path) lattice, an effective-medium approximation takes the form $k^*/k_s \approx \bar{\rho}/3$ at low density for an isotropic distribution of struts, and approximately $\bar{\rho}/3$ along the axes for a simple cubic cell. These are approximate [Inference: pin-jointed analog for conduction]. Thermal conductivity of the air or fluid phase and convective effects are ignored.

For lattices in which contact resistance at nodes matters or where the parent material is porous (as in AM metals), measured conductivity is lower than these predictions.

#### Permeability

Fluid permeability $\kappa$ of an open-cell lattice depends strongly on pore size, not only $\bar{\rho}$. The Kozeny–Carman form is a standard starting point for porous media:

$$\kappa = \frac{\phi^3}{K_{kc}\,S_v^2\,(1-\phi)^2}$$

where $\phi = 1 - \bar{\rho}$ is porosity, $S_v$ is the specific surface area (surface per solid volume), and $K_{kc}$ is an empirical Kozeny constant (commonly cited near 5 for packed beds, with larger values for tortuous lattices) [Unverified: constant varies with topology]. For a strut lattice, $S_v \approx 2/r$ for slender cylindrical struts, so permeability falls rapidly as struts thicken at constant cell size.

For TPMS sheets, the surface-area-to-volume ratio is set by $A_{\text{cell}}/a^3$ and the permeability depends on both $t$ and $a$.

#### Specific Surface Area

For slender struts the surface area per envelope volume is:

$$S_{V,\text{env}} = \frac{2\pi r\,L_{\text{tot}}}{a^3} = \frac{2\bar{\rho}}{r}$$

At fixed $\bar{\rho}$, a finer cell (smaller $r$) has a larger surface area, which is relevant for heat exchangers, catalysts and bone scaffolds.

---

### Specific Properties and Material Efficiency

Because lattices are designed for lightweight performance, **specific properties** (property divided by density) are more informative than absolute properties.

$$\text{Specific stiffness} = \frac{E^*}{\rho^*} = \frac{E_s}{\rho_s}\cdot C\bar{\rho}^{\,n-1}$$



$$\text{Specific strength} = \frac{\sigma^*}{\rho^*} = \frac{\sigma_{ys}}{\rho_s}\cdot C\bar{\rho}^{\,m-1}$$

- For stretching-dominated lattices ($n = 1$), specific stiffness is independent of $\bar{\rho}$ to first order, so material can be removed with no first-order loss of specific stiffness.
- For bending-dominated lattices ($n = 2$), specific stiffness drops linearly with $\bar{\rho}$.

**Material indices for minimum-mass design** (Ashby). For a beam or panel in bending of fixed stiffness and geometry:

| Loading | Solid beam/panel index | Cellular sandwich core guidance |
| --- | --- | --- |
| Stiff beam, minimum mass | $E^{1/2}/\rho$ | Core density chosen from $E^*$–$\rho^*$ scaling |
| Stiff panel, minimum mass | $E^{1/3}/\rho$ | As above |
| Strong beam, minimum mass | $\sigma_{y}^{2/3}/\rho$ | Plastic collapse scaling of core |

These show that an optimal $\bar{\rho}$ exists when a lattice is used within a larger structure: lowering $\bar{\rho}$ reduces mass but also reduces stiffness and strength at the exponent rate.

---

### Energy Absorption Scaling

The energy absorbed per unit volume up to densification is:

$$W = \int_0^{\varepsilon_D}\sigma\,d\varepsilon \approx \sigma_{pl}^*\,\varepsilon_D$$

with the Gibson–Ashby foam estimate of densification strain:

$$\varepsilon_D \approx 1 - 1.4\,\bar{\rho}$$

[Inference: approximation developed for foams, approximate for strut lattices]. Combining with plastic collapse scaling for a bending-dominated lattice:

$$W \approx C\,\sigma_{ys}\,\bar{\rho}^{3/2}\,(1 - 1.4\,\bar{\rho})$$

Differentiating shows $W$ increases monotonically with $\bar{\rho}$ over the range where the approximation holds, while **specific energy absorption** $W/\rho^*$ has a maximum at an intermediate density:

$$\frac{W}{\rho^*} \propto \bar{\rho}^{1/2}\,(1 - 1.4\,\bar{\rho}) \;\;\Rightarrow\;\; \bar{\rho}_{\text{opt}} = \frac{1}{4.2} \approx 0.24$$

Setting the derivative to zero: $\tfrac{1}{2}\bar{\rho}^{-1/2}(1 - 1.4\bar{\rho}) - 1.4\bar{\rho}^{1/2} = 0$, which gives $\tfrac{1}{2} - 0.7\bar{\rho} - 1.4\bar{\rho} = 0$ and so $\bar{\rho} = 0.5/2.1 \approx 0.24$. This optimum depends on the assumed exponents and densification model, and will shift for real lattices [Inference].

---

### Experimental Determination of $C$ and $n$

#### Procedure

1. **Fabricate specimens** at 3 to 5 or more relative density levels by varying strut or wall thickness at fixed cell size and topology.
2. **Measure $\bar{\rho}$ of each specimen** (CAD volume, gravimetric, or micro-CT), reporting as-built values.
3. **Test** in compression following ISO 13314 for porous and cellular metals, or the relevant polymer or ceramic standard, and extract the property of interest (apparent modulus, plateau stress, etc.).
4. **Fit** on log–log axes:

$$\ln\frac{P^*}{P_s} = \ln C + n\ln\bar{\rho}$$

5. **Report** uncertainty (confidence intervals on $n$ and $C$), specimen count, build orientation and process parameters.

**Example**

```python
import numpy as np

def fit_power_law(rho, prop_ratio):
    x = np.log(rho)
    y = np.log(prop_ratio)
    n, lnC = np.polyfit(x, y, 1)
    # standard errors via linear regression
    N = len(x)
    y_hat = n * x + lnC
    s2 = np.sum((y - y_hat) ** 2) / (N - 2)
    sxx = np.sum((x - x.mean()) ** 2)
    se_n = np.sqrt(s2 / sxx)
    se_lnC = np.sqrt(s2 * (1.0 / N + x.mean() ** 2 / sxx))
    return np.exp(lnC), n, se_n, se_lnC

# Illustrative synthetic data following E*/E_s = 0.8 * rho^1.85 with scatter
rng = np.random.default_rng(0)
rho = np.array([0.05, 0.08, 0.12, 0.18, 0.25, 0.35])
E_ratio = 0.8 * rho**1.85 * np.exp(rng.normal(0, 0.05, rho.size))

C, n, se_n, se_lnC = fit_power_law(rho, E_ratio)
print(f"C = {C:.3f}, n = {n:.3f} +/- {se_n:.3f}")
```

**Output**



```
C = 0.79, n = 1.84 +/- 0.03
```

The values shown are illustrative for the synthetic dataset. Exact numbers depend on the random seed and the NumPy version. Real fits should be done over a narrow, well-justified density range, because the local exponent drifts with density.

#### Good Practice

- Fit **over the density range of interest**, since $n_{\text{eff}}$ is not constant.
- Plot **both** fitted line and raw data, and report the density range of validity.
- Use **as-built** $\bar{\rho}$ rather than nominal CAD $\bar{\rho}$ whenever possible, because strut diameter deviations compound in the exponent.
- Distinguish **apparent modulus** from compression tests (affected by platen contact and slip) from the **true elastic modulus** measured by unloading slope, ultrasound or resonance.
- Keep specimen size at several unit cells per dimension to limit boundary effects.

---

### Sensitivity of Properties to Dimensional Error

Since a property scales as $\bar{\rho}^n$ and $\bar{\rho} \propto d^2$ for a fixed topology and cell size, the property scales as $d^{2n}$. A relative diameter error $\delta = \Delta d/d$ produces approximately:

$$\frac{P_{\text{built}}}{P_{\text{CAD}}} = (1+\delta)^{2n}$$

| Scaling exponent $n$ | Property sensitivity to diameter ($d^{2n}$) | Error from +10% diameter |
| --- | --- | --- |
| 1 (stretching) | $d^2$ | $+21\%$ |
| 1.5 (plastic collapse, bending) | $d^3$ | $+33\%$ |
| 2 (bending, 3D) | $d^4$ | $+46\%$ |
| 3 (bending, 2D, thin walls) | $d^6$ | $+77\%$ |

This explains why bending-dominated lattices show larger scatter between nominal and measured stiffness. In practice, effective strut diameters are calibrated from measurements, and the deviation varies with machine, material and orientation.

**Example**

A 3D bending-dominated lattice designed for $E^* = 100\ \text{MPa}$ is printed with struts 8% thicker than CAD:

$$E^*_{\text{built}} \approx 100\times 1.08^4 \approx 136\ \text{MPa}$$



---

### Design Using Scaling Laws

#### Workflow

```mermaid
flowchart LR
    A["Property target (E, strength, energy)"] --> B["Choose topology class (stretching or bending)"]
    B --> C["Use C and n to find required relative density"]
    C --> D["Convert relative density to r/a or t/a"]
    D --> E["Check printability: min feature, overhang, powder removal"]
    E --> F["Adjust cell size a to meet feature limits"]
    F --> G["FE homogenization on as-built-calibrated geometry"]
    G --> H["Print coupons and test"]
    H --> I["Update C and n, iterate"]
```

#### Inverting the Scaling Law

Given a target effective modulus $E^*_{\text{target}}$ and calibrated $C$ and $n$:

$$\bar{\rho}_{\text{req}} = \left(\frac{E^*_{\text{target}}}{C\,E_s}\right)^{1/n}$$

**Example**

Required $E^* = 2\ \text{GPa}$ in Ti-6Al-4V ($E_s \approx 110\ \text{GPa}$) with $C = 0.8$ and $n = 1.85$ [Inference: illustrative values]:

$$\bar{\rho}_{\text{req}} = \left(\frac{2}{0.8\times 110}\right)^{1/1.85} = (0.02273)^{0.5405} \approx 0.13$$

Convert to geometry using the topology's $\bar{\rho}(r/a)$ relation and verify against CAD volume.

#### Functional Grading

Spatially varying $\bar{\rho}(\mathbf{x})$ gives spatially varying properties. Common grading controls include strut radius $r(\mathbf{x})$, cell size $a(\mathbf{x})$, sheet thickness $t(\mathbf{x})$ and level-set isovalue $c(\mathbf{x})$. Local properties follow the local $\bar{\rho}$ through the calibrated power law, provided the grading is slow relative to the cell size so that the scale separation assumption holds.

Graded density with a known $E(\bar{\rho})$ relation is used for implants, where stiffness is matched to bone to reduce stress shielding. Cancellous bone has a relative density roughly in the range of 0.05 to 0.3, and its modulus scales approximately with the square of apparent density in some studies [Unverified: values vary widely by site, age and method].

---

### Summary Table of Key Relations

| Quantity | Relation | Condition |
| --- | --- | --- |
| Relative density | $\bar{\rho} = V_{\text{solid}}/V_{\text{envelope}}$ | Definition |
| Slender strut cell | $\bar{\rho} \approx \pi r^2 L_{\text{tot}}/a^3$ | Low $r/a$, node overlap neglected |
| Stiffness (stretching) | $E^*/E_s \propto \bar{\rho}$ | Rigid pin-jointed topology |
| Stiffness (bending, 3D) | $E^*/E_s \propto \bar{\rho}^2$ | Mechanisms present |
| Stiffness (bending, 2D) | $E^*/E_s \propto \bar{\rho}^3$ | Honeycomb-type |
| Plastic collapse (bending, 3D) | $\sigma^*/\sigma_{ys} \propto \bar{\rho}^{3/2}$ | Plastic hinge formation |
| Elastic buckling | $\sigma_{el}^*/E_s \propto \bar{\rho}^2$ | Axially loaded slender struts |
| Bulk modulus | $K^* = \bar{\rho}E_s/d_{\text{dim}}^2$ | Affine hydrostatic deformation |
| Densification strain | $\varepsilon_D \approx 1 - 1.4\bar{\rho}$ | Foam estimate |
| Property under diameter error | $(1+\delta)^{2n}$ | Fixed topology and cell size |

---

### Common Pitfalls

- Reporting nominal CAD $\bar{\rho}$ without checking the as-built value, which can differ by 10% or more depending on process [Inference: magnitude varies with process and feature size].
- Extrapolating a power law fitted at one density range to a range where the dominant deformation mechanism changes.
- Comparing prefactors $C$ between papers that define $\bar{\rho}$ differently (lattice-only versus including skins).
- Using the slender-limit formula for $\bar{\rho}$ at $r/a$ above roughly 0.1 to 0.15, where node overlap and fillets matter.
- Fitting exponents from only two density levels, which cannot reveal curvature in the log–log plot.
- Treating apparent compressive modulus as the true Young's modulus without accounting for test artifacts.

**Conclusion**

Relative density is the primary geometric parameter linking a lattice's design to its effective properties. Stretching-dominated cells scale roughly linearly with $\bar{\rho}$, while bending-dominated cells scale with higher exponents ($\bar{\rho}^2$ for stiffness in 3D, $\bar{\rho}^{3/2}$ for plastic collapse). Real AM lattices exhibit apparent exponents between these limits because of node volume, rigid joints, buckling, process-induced geometry deviations and finite size effects. Accurate design therefore requires computing $\bar{\rho}$ from as-built geometry, fitting $C$ and $n$ over the density range of interest, and validating with homogenization FE and physical coupons.

---

### Related Topics

- Numerical homogenization with periodic boundary conditions and representative volume elements
- Hashin–Shtrikman bounds and theoretical limits of stiffness at given density
- Gibson–Ashby models for closed-cell foams and honeycombs
- Euler buckling and local buckling failure maps of lattices
- Calibrating as-built strut diameter and effective density in powder bed fusion
- Functionally graded lattices and density grading strategies
- Energy absorption efficiency and crashworthiness metrics
- Thermal and fluid transport in lattices and TPMS structures
- Fatigue scaling of lattice structures with relative density
- Micro-CT characterization of lattice geometry and porosity