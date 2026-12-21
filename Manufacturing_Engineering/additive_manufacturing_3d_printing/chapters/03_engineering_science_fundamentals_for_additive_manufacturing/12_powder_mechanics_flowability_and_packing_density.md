## Powder Mechanics, Flowability and Packing Density


### Overview

Powder mechanics is the study of how assemblies of discrete particles behave under gravity, applied stress, shear, vibration, and aeration. In Additive Manufacturing (AM), it governs every powder-handling step: hopper discharge, dosing, recoating (spreading), layer formation, in-bed compaction, recycling, and depowdering. **Flowability** is the ability of a powder to move and spread uniformly; **packing density** is the fraction of a given volume occupied by particles. Together they determine layer uniformity, part density, surface finish, defect rates (lack of fusion, porosity), and, in binder jetting, green density and sintering shrinkage.

**Key Points**

- Powder behavior is not a single property: it depends on particle size distribution (PSD), shape, surface roughness, surface chemistry, moisture, electrostatics, temperature, consolidation stress, and the test method used.
- Flowability is **system-dependent**: a powder that flows well in a hopper test may spread poorly under a recoater blade, because the recoater imposes a low-stress, dynamic, and unconfined condition.
- Packing density of the spread layer (powder bed density) is typically lower than tap density and much lower than the theoretical density of the solid.
- Cohesion from van der Waals, capillary, and electrostatic forces rises rapidly as particle size falls below roughly 20 to 30 µm, which constrains the use of fine powders in dry powder-bed processes.
- Numerical values quoted in this document are typical orders of magnitude [Unverified] and depend on material, machine, and measurement protocol.

```mermaid
flowchart TD
    A["Particle properties<br/>size, shape, density, roughness, chemistry"] --> B["Interparticle forces<br/>van der Waals, capillary, electrostatic, friction"]
    B --> C["Bulk powder behavior<br/>cohesion, friction angle, compressibility"]
    C --> D["Flowability<br/>hopper flow, recoating"]
    C --> E["Packing density<br/>bed density, tap density"]
    D --> F["Layer uniformity"]
    E --> F
    F --> G["Part quality<br/>density, defects, accuracy, surface finish"]
```

---

### Particle Characterization

#### Particle Size Distribution (PSD)

PSD is reported using cumulative percentiles. The most common descriptors are $D_{10}$, $D_{50}$ (median), and $D_{90}$, the diameters below which 10%, 50%, and 90% of the sample (by volume, unless stated) lie. The distribution breadth is often summarized by the **span**:

$$\text{Span}=\frac{D_{90}-D_{10}}{D_{50}}$$

Representative AM powder ranges (illustrative) [Unverified]:

| Process | Typical PSD window | Notes |
| --- | --- | --- |
| PBF-LB/M (metals) | ~15 to 45 µm | Finer cut for thin layers and fine detail |
| PBF-EB/M (metals) | ~45 to 105 µm | Coarser powder reduces charging ("smoke") |
| DED (powder-fed) | ~45 to 150 µm | Fed through nozzle by carrier gas |
| Binder jetting (metals) | ~5 to 30 µm (often finer) | Fine powders give higher sinter activity |
| PBF-LB/P (polymer) | ~40 to 70 µm ($D_{50}$ often around 50 to 60 µm) | Semi-crystalline polymers such as PA12 |

PSD measurement techniques include laser diffraction (ISO 13320), dynamic image analysis (ISO 13322), sieve analysis (ASTM B214), and, for coarse powders, sedimentation. Laser diffraction reports an equivalent-sphere volume distribution; image analysis also provides shape data.

**Mean diameters** for different averaging conventions:

$$D[3,2]=\frac{\sum n_i d_i^{3}}{\sum n_i d_i^{2}}\quad(\text{Sauter}),\qquad D[4,3]=\frac{\sum n_i d_i^{4}}{\sum n_i d_i^{3}}\quad(\text{volume-weighted})$$

where $n_i$ is the number of particles of diameter $d_i$. The Sauter mean is inversely proportional to specific surface area, which controls the magnitude of surface-driven interparticle forces.

**Specific surface area** for monodisperse spheres:

$$S_v=\frac{6}{d},\qquad S_m=\frac{6}{\rho_s d}$$

#### Particle Shape

Shape strongly affects flow and packing. Common descriptors:

| Descriptor | Definition | Interpretation |
| --- | --- | --- |
| Sphericity $\Psi$ | $\dfrac{\pi^{1/3}(6V_p)^{2/3}}{A_p}$ | 1 for a sphere; lower for irregular shapes |
| Circularity (2D) | $\dfrac{4\pi A}{P^{2}}$ | 1 for a circle; sensitive to edge roughness |
| Aspect ratio | Minor axis / major axis | Elongated particles interlock |
| Convexity | Area / convex-hull area | Low values indicate satellites, concavities |

Typical shape by production route:

- **Gas atomization:** near-spherical, with satellites (small particles fused to larger ones) and occasional hollow particles or internal pores from trapped gas.
- **Plasma atomization / plasma spheroidization (PREP, rotating electrode):** highly spherical, few satellites; higher cost.
- **Water atomization:** irregular, rougher, oxide-rich; poorer flow but higher green strength in press-and-sinter routes.
- **Cryogenic milling / precipitation (polymers):** potato-shaped or irregular; spherical polymer powder requires special processes.

**Satellites and surface roughness** increase interparticle mechanical interlocking and friction, reducing flow but occasionally increasing spreading stability at the expense of density.

#### Particle Density

Three densities are distinguished:

| Density | Definition | Measurement |
| --- | --- | --- |
| True (skeletal) density | Mass per volume of solid including closed pores excluded | Helium pycnometry |
| Apparent density (of particle) | Includes closed internal pores | Pycnometry, image analysis |
| Bulk density | Mass of powder per total occupied volume, including voids | Hall/Carney funnel, ASTM B212/B417 |
| Tap density | Bulk density after mechanical tapping | ASTM B527, ISO 3953 |

Hollow particles and internal gas porosity lower apparent density and can transfer to printed parts as gas porosity.

---

### Interparticle Forces

Particle-scale forces determine whether a powder flows freely or forms cohesive arches.

#### Force Comparison

For a sphere of diameter $d$ and density $\rho_p$, the gravitational force is:

$$F_g=\frac{\pi}{6}\,d^{3}\rho_p\,g$$

Gravity scales with $d^{3}$, while surface forces scale roughly with $d^{1}$ (van der Waals, capillary) or $d^{2}$ (electrostatic), so the **granular Bond number** quantifies cohesion:

$$Bo_g=\frac{F_{coh}}{F_g}$$

When $Bo_g \gg 1$, cohesion dominates and the powder behaves as cohesive; when $Bo_g \ll 1$, the powder is free-flowing.

#### Van der Waals Force

For two smooth spheres of radii $R_1, R_2$ separated by a small gap $z$ (Hamaker approximation):

$$F_{vdW}=\frac{A_H}{6z^{2}}\,\frac{R_1R_2}{R_1+R_2}$$

where $A_H$ is the Hamaker constant (of order $10^{-19}$ to $10^{-18}$ J for metals and many materials [Unverified; material- and medium-dependent]). For equal spheres of diameter $d$, $R_1R_2/(R_1+R_2)=d/4$, so the force scales linearly with $d$. Surface roughness at the nanometer scale increases the effective separation and substantially reduces the actual van der Waals force relative to the smooth-sphere prediction. This explains why slightly rough powders can flow better than perfectly smooth ones in some cases. [Inference]

**Example:** Two smooth 20 µm diameter metal spheres at $z=0.4$ nm, $A_H=4\times10^{-19}$ J:

$$F_{vdW}=\frac{(4\times10^{-19})}{6(0.4\times10^{-9})^{2}}\cdot\frac{d}{4}=\frac{4\times10^{-19}}{9.6\times10^{-19}}\cdot\frac{20\times10^{-6}}{4}\approx 0.4167\times 5\times10^{-6}\approx2.1\times10^{-6}\ \mathrm{N}$$

The gravitational force on the same sphere (density 8000 kg/m$^3$):

$$F_g=\frac{\pi}{6}(20\times10^{-6})^{3}(8000)(9.81)\approx 3.3\times10^{-10}\ \mathrm{N}$$

**Output:** $Bo_g\approx 6\times10^{3}$ for ideal smooth contact, showing that cohesion would vastly exceed weight. Real powders show far lower effective cohesion because of asperity-limited contact, adsorbed layers, and oxide films, so this figure is an upper bound rather than a prediction. [Inference]

#### Capillary (Liquid Bridge) Force

Adsorbed moisture forms liquid bridges at contacts. For a sphere contacting a plane with small bridge volume and contact angle $\theta$ (low-humidity limit):

$$F_{cap}\approx 4\pi\gamma R\cos\theta$$

where $\gamma$ is liquid surface tension and $R$ the sphere radius. Capillary force increases with relative humidity until bridges saturate, which is why moisture uptake degrades flowability, particularly for hygroscopic polymers (PA12, PA11) and fine metal powders with hydrophilic oxide films.

#### Electrostatic Force

Triboelectric charging occurs during flow and spreading. The force between charged particles of charge $q_1, q_2$ at separation $r$:

$$F_{es}=\frac{q_1q_2}{4\pi\varepsilon_0 r^{2}}$$

Electrostatic effects are most relevant for insulating powders (polymers, ceramics) and in dry, low-humidity environments. In electron beam melting, powder charging under the electron beam leads to "smoke" events, where electrostatic repulsion ejects particles, which is mitigated by preheating to sinter the powder lightly and establish electrical conduction paths.

#### Solid Bridges and Sintering Contacts

At elevated temperature (preheated beds, recycled powder in PBF-LB/P, PBF-EB/M), necks form between particles, producing caking and a large jump in cohesion. Polymer powders held near melt onset for extended periods undergo aging and partial fusion, reducing flowability.

#### Friction

Sliding and rolling friction between particles matters in dense flow. Coulomb friction limits tangential contact force:

$$F_t\le\mu_s F_n$$

Interparticle friction coefficient $\mu_s$ for metals typically falls in the range of 0.2 to 0.5 [Unverified; varies with surface condition].

---

### Bulk Powder Mechanics

#### Mohr-Coulomb Failure and the Yield Locus

For a cohesive powder, the shear strength at failure depends on normal stress:

$$\tau=c+\sigma\tan\phi_i$$

where $c$ is cohesion, $\sigma$ is normal stress, and $\phi_i$ is the angle of internal friction. The locus of ($\sigma$, $\tau$) points at failure for a given state of consolidation is the **yield locus** (YL). Shear cell testers (Jenike, Schulze ring shear, FT4 shear cell) measure YLs at different pre-consolidation stresses.

```mermaid
flowchart LR
    PC["Pre-consolidation<br/>normal stress σ_pre"] --> SH["Pre-shear to steady state<br/>critical state"]
    SH --> TS["Test shear at lower normal stress<br/>failure point (σ, τ)"]
    TS --> YL["Yield locus<br/>τ = c + σ tanφ"]
    YL --> MC["Mohr circles:<br/>major consolidation stress σ1<br/>unconfined yield strength σc"]
    MC --> FF["Flow function<br/>σc vs σ1"]
```

#### Jenike Flow Function

From Mohr circles tangent to the yield locus, two key stresses are extracted:

- **Major principal consolidating stress** $\sigma_1$ (from the Mohr circle through the steady-state point).
- **Unconfined yield strength** $\sigma_c$ (from the Mohr circle through the origin tangent to the yield locus).

The **flow function coefficient** (flowability index) is:

$$ff_c=\frac{\sigma_1}{\sigma_c}$$

| $ff_c$ | Classification |
| --- | --- |
| $ff_c<1$ | Not flowing (hardened) |
| $1<ff_c<2$ | Very cohesive |
| $2<ff_c<4$ | Cohesive |
| $4<ff_c<10$ | Easy-flowing |
| $ff_c>10$ | Free-flowing |

**Example:** A powder consolidated at $\sigma_1=6.0$ kPa exhibits an unconfined yield strength $\sigma_c=1.2$ kPa:

$$ff_c=\frac{6.0}{1.2}=5.0$$

**Output:** $ff_c=5.0$ falls in the "easy-flowing" band at that consolidation level. Flowability changes with consolidation stress, so a single number should not be generalized to other stress states. Recoating involves very low stresses (on the order of hundreds of Pa or less), often lower than standard shear-cell ranges, which is a known limitation when using $ff_c$ to predict spreading. [Inference]

#### Wall Friction and Hopper Design

Flow along hopper walls is characterized by the wall friction angle $\phi_w$. For mass flow (all material moves), the hopper half-angle must be steeper than a critical value that depends on $\phi_w$ and $\phi_i$. The minimum outlet diameter to prevent cohesive arching is:

$$B_{min}=\frac{H(\theta)\,\sigma_{c,crit}}{\rho_b\,g}$$

where $H(\theta)$ is a geometry factor depending on hopper half-angle, $\sigma_{c,crit}$ is the unconfined yield strength at the intersection of the flow function and the hopper flow factor line, and $\rho_b$ is bulk density. Fine, cohesive AM powders often require large outlets, vibration, or mechanical dosing (screws, rotary valves) to avoid arching and ratholing.

#### Angle of Repose

The angle of repose (AOR) is the slope angle of a pile formed under specified conditions (fixed-funnel, rotating drum, or draining crater methods).

| AOR | Typical flow description |
| --- | --- |
| < 30° | Excellent |
| 30° to 40° | Good to fair |
| 40° to 50° | Passable to poor |
| > 50° | Very poor |

[Unverified] These bands follow common pharmaceutical-style classification and are a rough guide only for AM; AOR is a poor predictor of spreading performance because it depends on the test geometry and measures a dynamic-avalanching condition rather than the recoating stress state.

#### Hall and Carney Flowmeters

- **Hall flowmeter (ASTM B213 / ISO 4490):** time for 50 g of powder to pass through a standardized 2.54 mm orifice. Lower time means better flow. Applies to free-flowing metal powders; fine, cohesive powders often will not flow at all.
- **Carney flowmeter (ASTM B964):** uses a larger orifice (5 mm) and is used when Hall fails to flow.
- **Gustavsson flowmeter (ASTM B964-style variants)** and similar devices extend the method to smaller orifices.

Flow rates are expressed in s/50 g; values of roughly 12 to 20 s/50 g for 316L in the 15 to 45 µm range are commonly quoted as acceptable for PBF-LB/M [Unverified; depends on specification and supplier].

#### Hausner Ratio and Carr Index

Compressibility indices derived from bulk density $\rho_b$ (freely settled) and tap density $\rho_t$:

$$HR=\frac{\rho_t}{\rho_b},\qquad CI=100\left(1-\frac{\rho_b}{\rho_t}\right)=100\left(1-\frac{1}{HR}\right)$$

| Hausner ratio | Carr index (%) | Flow character |
| --- | --- | --- |
| 1.00 to 1.11 | ≤ 10 | Excellent |
| 1.12 to 1.18 | 11 to 15 | Good |
| 1.19 to 1.25 | 16 to 20 | Fair |
| 1.26 to 1.34 | 21 to 25 | Passable |
| 1.35 to 1.45 | 26 to 31 | Poor |
| 1.46 to 1.59 | 32 to 37 | Very poor |
| > 1.60 | > 38 | Very, very poor |

**Example:** A Ti-6Al-4V powder with $\rho_b=2.45$ g/cm$^3$ and $\rho_t=2.75$ g/cm$^3$:

$$HR=\frac{2.75}{2.45}=1.122,\qquad CI=100\left(1-\frac{2.45}{2.75}\right)=10.9\%$$

**Output:** $HR\approx1.12$ and $CI\approx11\%$, placing the powder at the boundary between "excellent" and "good" flow by these indices. These indices correlate with cohesion but do not directly measure flow under recoating conditions.

#### Dynamic Flow Testing

Powder rheometers (e.g., FT4-type) measure the energy required to move a helical blade through a conditioned powder column:

- **Basic Flowability Energy (BFE):** energy for downward blade traverse, reflecting flow resistance.
- **Specific Energy (SE):** energy normalized by mass during an upward traverse, reflecting cohesion in a low-stress, unconfined state, which is considered closer to recoating conditions.
- **Aeration ratio, compressibility, permeability:** sensitivity to air and consolidation.

[Inference] Specific energy has been reported to correlate more reliably with spreading quality than AOR or Hausner ratio, but correlations vary between studies and machines.

#### Rotating Drum Analysis

A drum partially filled with powder rotates at controlled speeds; image analysis quantifies avalanche angle, avalanche frequency, and surface fractal dimension. Cohesive powders show larger avalanche angles and irregular avalanche behavior.

---

### Packing Density

#### Definitions

- **Packing fraction** (solid volume fraction) $\phi$ or relative density of the powder bed:

$$\phi=\frac{V_{solid}}{V_{bulk}}=\frac{\rho_b}{\rho_s}$$

- **Porosity (void fraction):** $\varepsilon=1-\phi$.
- **Void ratio:** $e=\dfrac{V_{void}}{V_{solid}}=\dfrac{\varepsilon}{\phi}$.
- **Coordination number** $Z$: average number of contacts per particle, which correlates with packing density.

#### Reference Packings for Monodisperse Spheres

| Packing state | Solid fraction $\phi$ | Coordination number |
| --- | --- | --- |
| Simple cubic | 0.524 | 6 |
| Loose random packing (very loose) | ~0.55 to 0.60 | ~4 to 6 |
| Random loose packing | ~0.55 | ~4 to 6 |
| Random close packing (RCP) | ~0.64 | ~6 |
| Body-centered cubic | 0.680 | 8 |
| Face-centered cubic / hexagonal close packed | 0.7405 | 12 |

Random loose and random close packing limits depend on friction and preparation history. Frictional, cohesive particles pack more loosely than frictionless ones; **increasing cohesion lowers $\phi$ below RCP**, sometimes to 0.30 to 0.50 for very fine powders under gravity deposition. [Inference]

#### Powder Bed Density in AM

The spread layer typically reaches:

| Process / material | Typical powder bed relative density |
| --- | --- |
| PBF-LB/M metals (spherical 15 to 45 µm) | ~0.45 to 0.60 |
| PBF-LB/P polymers (PA12) | ~0.40 to 0.55 (of solid density) |
| Binder jetting (metals, 5 to 30 µm, dry spread) | ~0.45 to 0.55 |
| Binder jetting with roller compaction or slurry-based deposition | Higher, potentially >0.60 |

[Unverified] Values vary widely with machine, recoater type, layer thickness, and powder.

Because the bed is not perfectly dense, the laser-melted material loses volume on consolidation. In PBF-LB/M, melting a layer of powder bed at relative density $\phi_b$ and layer thickness $t_l$ yields a solid layer of effective thickness $\phi_b t_l$, so the recoater must compensate by adding further powder to fill the depression and requires melt-pool penetration into the previous layer to bond:

$$t_{solid}\approx\phi_b\,t_l$$

**Example:** With $t_l=40$ µm and $\phi_b=0.50$, the consolidated thickness is about 20 µm per layer, so each new layer depends on remelting of prior material and fresh powder supplied from the dosing system (a dose factor greater than 1 is used, often 1.5 to 2.5 times the layer volume [Unverified]).

#### Effect of Particle Size Distribution on Packing

A **monodisperse** powder is limited to about $\phi\approx0.64$ (RCP). Broadening the PSD allows small particles to fill interstices between large ones. The classical binary packing model predicts that two sufficiently separated sizes (size ratio $d_s/d_l\lesssim0.15$ for efficient interstitial filling, commonly taken as $\le 1/7$ for strong effects [Unverified]) can reach

$$\phi_{max}\approx\phi_l+(1-\phi_l)\phi_s$$

where $\phi_l$ and $\phi_s$ are the packing fractions of the large and small components alone. For $\phi_l=\phi_s=0.64$:

$$\phi_{max}\approx0.64+0.36\times0.64=0.870$$

**Output:** The ideal binary limit is about 0.87 at an optimum fine fraction near $\phi_l$-fill composition (fine mass fraction approximately 25 to 30%). Real AM powders cannot reach this because cohesion of the fines disrupts packing and flow, so practical gains are smaller. [Inference]

**Andreasen-Andersen (Furnas-type) continuous distribution** for maximum packing with a finite minimum size $d_{min}$ and maximum size $d_{max}$:

$$CPFT(d)=\frac{d^{q}-d_{min}^{q}}{d_{max}^{q}-d_{min}^{q}}\times100\%$$

where CPFT is the cumulative percent finer than $d$, and the distribution modulus $q$ in the range of roughly 0.21 to 0.37 is associated with dense packing for continuous distributions. [Unverified] Ranges are taken from ceramic-processing practice and are not specific to AM powders.

#### Wall Effect and Layer-Thickness Constraint

Near a wall or a recoater blade, particles cannot pack as efficiently because the wall breaks the packing symmetry, forming an ordered low-density layer. When layer thickness is only a few particle diameters, the bed is dominated by such boundary effects. A widely used rule of thumb is that layer thickness should be at least about 2 to 3 times $D_{90}$ to avoid jamming and streaking by oversize particles:

$$t_l\gtrsim(2\text{ to }3)\,D_{90}$$

[Inference] This is a heuristic drawn from recoating experience and discrete element simulation; the precise threshold depends on recoater geometry and powder cohesion.

**Example:** For $D_{90}=45$ µm, the heuristic suggests $t_l\gtrsim 90$ to $135$ µm, which is well above typical PBF-LB/M layers of 30 to 60 µm. In practice, thinner layers are used successfully because blade motion, rounded blade edges, and size-segregation dynamics differ from the heuristic. Streaking and short-feed defects reveal the failure threshold. This illustrates that the rule is conservative and geometry-specific.

---

### Powder Spreading and Recoating Mechanics

#### Recoating Mechanisms

| Recoater type | Mechanism | Notes |
| --- | --- | --- |
| Rigid blade (steel, ceramic) | Scrapes and pushes powder pile; fixed gap | Sensitive to particle jamming and damage from warped parts |
| Soft blade (silicone, rubber, brush) | Compliant contact, tolerates part protrusions | Wear and contamination, variable effective layer thickness |
| Counter-rotating roller | Rolling contact, compaction | Higher bed density, suited to binder jetting and fine powders |
| Hopper-based dosing recoater | Directly deposits metered powder | Reduces powder loss, speed-dependent |

```mermaid
flowchart TD
    A["Dose powder from reservoir"] --> B["Recoater pushes powder pile across bed"]
    B --> C["Particles: rolling, sliding, arching, jamming"]
    C --> D["Layer deposited<br/>thickness t_l, density φ_b"]
    D --> E{"Defect check"}
    E -->|"Streaks, voids, waves"| F["Poor layer uniformity"]
    E -->|"Uniform"| G["Laser or binder step"]
    F --> H["Lack of fusion, porosity, roughness"]
```

#### Factors Controlling Spreading Quality

| Factor | Effect |
| --- | --- |
| Recoater speed | Higher speed creates inertial forces, lowers bed density, and induces waves or voids; very low speed can cause stick-slip |
| Layer thickness relative to $D_{90}$ | Thin layers amplify jamming and streaking |
| Blade gap and geometry | Edge radius and angle alter the shear and compaction state |
| Particle shape | Spherical particles spread better; satellites and irregularities increase friction |
| Cohesion (size, humidity) | Raised cohesion produces agglomerates, clumps, and poor density |
| Surface of previous layer | Part protrusions and spatter disrupt spread |
| Size segregation | Fines may accumulate preferentially in certain regions, changing local packing |

**Dimensionless numbers used in spreading analysis:**

- **Froude number** $Fr=\dfrac{v^{2}}{g\,d}$ (ratio of inertial to gravitational force at recoater velocity $v$).
- **Granular Bond number** $Bo_g$ (as defined above).

[Inference] Combined analysis with discrete element method (DEM) simulations shows a transition from smooth spreading at low $Fr$ and low $Bo_g$ to defective layers as either number increases, but the boundaries depend on recoater geometry.

#### Size Segregation

Particle segregation arises from:

- **Percolation (sieving):** fines sift through voids between larger particles under shear.
- **Trajectory segregation:** coarse particles travel farther when ejected or rolled.
- **Rise of large particles under vibration** (Brazil-nut effect).

In AM, segregation appears as spatial PSD variation across the build plate, changes during powder recycling, and varying layer density. Mitigations include blending recycled powder with virgin lots, sieving between builds, controlling fill heights, and limiting vibration and free-fall distances in handling.

---

### Discrete Element Method (DEM) for Powder Mechanics

DEM tracks each particle as a rigid or soft sphere with contact forces. For the normal contact of two spheres, the Hertz-Mindlin model with cohesion (for example the Johnson-Kendall-Roberts, JKR, extension) is common:

$$F_n=\frac{4}{3}E^{*}\sqrt{R^{*}}\,\delta_n^{3/2}-\text{(adhesion term)},\qquad \frac{1}{E^{*}}=\frac{1-\nu_1^{2}}{E_1}+\frac{1-\nu_2^{2}}{E_2},\quad \frac{1}{R^{*}}=\frac{1}{R_1}+\frac{1}{R_2}$$

where $\delta_n$ is the normal overlap. The equation of motion for each particle is integrated explicitly:

$$m_i\ddot{\mathbf{x}}_i=\sum_j\mathbf{F}_{ij}+m_i\mathbf{g},\qquad I_i\dot{\boldsymbol{\omega}}_i=\sum_j\mathbf{r}_{ij}\times\mathbf{F}_{t,ij}+\mathbf{M}_{roll}$$

**Example: Minimal DEM Sketch in Python (spreading in 2D)**

```python
import numpy as np

# Illustrative 2D soft-sphere DEM with linear spring-dashpot normal contact.
# Not production code: no neighbor lists, no tangential friction history, no cohesion.
rng = np.random.default_rng(0)

N = 400
d_mean = 30e-6                          # particle diameter (m)
r = 0.5 * rng.normal(d_mean, 0.15 * d_mean, N).clip(min=10e-6)
rho = 4430.0                            # kg/m^3 (Ti-6Al-4V illustrative)
m = rho * np.pi * r**2 * 1e-4           # mass per unit depth thickness 1e-4 m (2D approx.)
k_n, gamma_n = 1e3, 1e-3                # stiffness (N/m), damping (N s/m) - illustrative
g = np.array([0.0, -9.81])
dt = 1e-8

x = np.column_stack([rng.uniform(0, 2e-3, N), rng.uniform(1e-4, 3e-4, N)])
v = np.zeros((N, 2))

def step(x, v):
    f = m[:, None] * g
    # pairwise contacts (O(N^2) for clarity)
    for i in range(N):
        d = x[i + 1:] - x[i]
        dist = np.linalg.norm(d, axis=1)
        overlap = r[i] + r[i + 1:] - dist
        idx = np.where(overlap > 0)[0]
        for k in idx:
            j = i + 1 + k
            n_hat = d[k] / dist[k]
            vrel = np.dot(v[j] - v[i], n_hat)
            fn = (k_n * overlap[k] - gamma_n * vrel) * n_hat
            f[i] -= fn
            f[j] += fn
    # floor contact at y = 0
    below = x[:, 1] - r < 0
    f[below, 1] += k_n * (r[below] - x[below, 1]) - gamma_n * v[below, 1]
    v_new = v + dt * f / m[:, None]
    x_new = x + dt * v_new
    return x_new, v_new

for _ in range(1000):
    x, v = step(x, v)
```

[Unverified] Parameter values, time step stability, and 2D mass scaling are placeholders. Production DEM uses validated contact models, tangential friction and rolling resistance, neighbor-list acceleration, and stiffness reduction with careful time-step control (time step typically below a fraction of the Rayleigh time).

**Limitations of DEM:** particle counts are limited, stiffness is usually scaled down for computational feasibility, and calibration against experimental tests (AOR, rotating drum, shear cell) is required because particle-scale parameters (friction, adhesion) are not directly measurable.

---

### Effects of Moisture, Environment and Handling

| Variable | Effect on powder mechanics | Mitigation |
| --- | --- | --- |
| Relative humidity | Capillary bridges increase cohesion; oxide hydration on metals; hygroscopic polymers absorb water, leading to hydrolysis and porosity | Dry storage, desiccant, inert-gas or dehumidified handling, pre-drying |
| Temperature | Elevated temperature promotes sintering contacts and caking; very low temperature alters charging | Control bed temperature and storage |
| Oxygen exposure | Surface oxide growth modifies friction and wetting; reactive alloys (Ti, Al) are sensitive | Inert handling (argon), glove boxes |
| Mechanical handling | Attrition, deformation, satellite detachment, flake formation | Minimize transfers, avoid high-energy conveying |
| Powder reuse | Fines loss, oxygen and nitrogen pickup, spatter contamination, PSD shift | Sieving, blending ratios, lot tracking, periodic testing |

#### Powder Recycling and Aging

- **Metals (PBF-LB/M):** spatter particles (oxidized, larger, or irregular) accumulate in recycled powder; sieving removes oversize. Oxygen content increases with reuse cycles, especially for Ti and Al alloys.
- **Polymers (PBF-LB/P):** thermo-oxidative aging and solid-state post-condensation increase molecular weight and viscosity, hurting coalescence and causing surface defects such as "orange peel". A refresh rate (fraction of virgin powder added per build) stabilizes properties.
- Standards such as ASTM F3049 (characterizing properties of metal powders for AM) and ISO/ASTM 52907 (feedstock materials: metal powders) provide guidance for characterization [Unverified for current revision specifics; verify the latest edition].

---

### Packing and Flow in Specific Processes

#### PBF-LB/M and PBF-EB/M

- Spherical gas-atomized powders with controlled PSD and low satellite content.
- Bed density typically 50% to 60% of solid; thermal conductivity of the bed is far below that of solid metal, which affects melt pool and heat flow.
- EB process preheats the bed to sinter powder into a weakly bonded cake, resisting electrostatic ejection; the cake is later removed by powder recovery systems (grit blasting).

**Effective thermal conductivity of a powder bed** depends on packing fraction and gas conduction; a simple estimate uses a mixing or porosity-corrected form such as

$$k_{eff}\approx k_{gas}\left(\frac{k_s}{k_{gas}}\right)^{n_k}\quad\text{with small exponent } n_k\text{ (bed-dependent)}$$

[Inference] The exponent and functional form vary among published models (Zehner-Schlunder, Maxwell-Eucken variants); the point is that the bed conducts heat one to two orders of magnitude worse than solid, affecting melt-pool size and heat accumulation.

#### PBF-LB/P (Polymers)

- Semi-crystalline polymer powders (PA12, PA11, PP, TPU) with $D_{50}$ often near 50 to 60 µm.
- Flowability is sensitive to moisture and to flow additives (nanosilica, typically small weight percent) that coat particle surfaces, lowering cohesion by acting as spacers.
- Bed density is lower than metals because of roughness and irregular shape; layer thickness is commonly 80 to 120 µm.

#### Binder Jetting

- Fine powders (sub-20 µm) are desirable for sintering, but dry spreading of cohesive fines is difficult.
- **Countermeasures:** counter-rotating roller spreading (compaction), slurry or suspension deposition, granulated (agglomerated) feedstock for flow with friable granules, bimodal blends, and vibration-assisted spreading.
- **Green density** (relative) is typically around 0.50 to 0.60 [Unverified] and governs sintering shrinkage:

$$\frac{\Delta L}{L_0}=1-\left(\frac{\rho_g}{\rho_f}\right)^{1/3}$$

#### Directed Energy Deposition (Powder-Fed)

- Powder is conveyed pneumatically to a nozzle; flow consistency (mass flow rate stability) matters more than layer density.
- Coarser spherical powders (45 to 150 µm) flow well and produce stable powder streams, while fines cause clogging and variable feed rates.
- Mass flow is commonly calibrated by weighing the powder delivered over a fixed time at a set feeder speed and carrier gas flow.

#### Ceramic and Composite Powders

- Ceramic powders (alumina, zirconia, SiC) are commonly irregular and finer; flow is typically improved by spray-drying into spherical granules, which fracture or sinter away in subsequent processing.
- Composite and blended powders may segregate during handling and spreading if components differ in density or size.

---

### Powder Characterization Workflow for AM Qualification

```mermaid
flowchart TD
    L["Incoming lot"] --> CH["Chemistry<br/>ICP, LECO O/N/H"]
    L --> PS["PSD<br/>laser diffraction, sieve"]
    L --> SH["Morphology<br/>SEM, image analysis"]
    L --> DN["Densities<br/>apparent, tap, skeletal"]
    L --> FL["Flow<br/>Hall, Carney, rheometer, shear cell"]
    L --> MO["Moisture<br/>Karl Fischer, LOD"]
    CH --> Q{"Within specification?"}
    PS --> Q
    SH --> Q
    DN --> Q
    FL --> Q
    MO --> Q
    Q -->|"Yes"| ACC["Accept and log lot"]
    Q -->|"No"| REJ["Reject, reblend, or re-sieve"]
    ACC --> TB["Test build and recoat check"]
```

| Property | Method | Standard / note |
| --- | --- | --- |
| PSD | Laser diffraction | ISO 13320 |
| Particle shape | Dynamic image analysis, SEM | ISO 13322 |
| Sieve analysis | Mechanical sieving | ASTM B214 |
| Apparent density | Hall/Scott volumeter | ASTM B212, B329 |
| Tap density | Tapped cylinder | ASTM B527 |
| Flow rate | Hall/Carney funnel | ASTM B213, B964 |
| Skeletal density | Helium pycnometry | ASTM B923 |
| Shear properties | Ring shear / FT4 shear cell | ASTM D6773 / D7891 (Schulze / Jenike) |
| Moisture | Karl Fischer titration, loss on drying | Polymers and ceramics |
| Interstitial chemistry | Inert gas fusion (O, N, H) | Critical for Ti, Ni, Al alloys |

[Unverified] Standard numbers are cited from common practice; check the current revision and applicability before use in qualification documents.

---

### Worked Example: Hausner Ratio, Bed Density, and Layer Dosing

**Problem:** A 316L powder ($\rho_s=7.95$ g/cm$^3$) has bulk density $\rho_b=4.10$ g/cm$^3$ and tap density $\rho_t=4.65$ g/cm$^3$. The spread bed density in the machine is measured at $4.35$ g/cm$^3$. Layer thickness is 40 µm. Find (a) the Hausner ratio, (b) the relative bed density, and (c) the dose factor needed to fill a region of layer volume if delivering only the solid volume needed.

**Solution**

(a) Hausner ratio:

$$HR=\frac{4.65}{4.10}=1.134$$

(b) Relative spread bed density:

$$\phi_b=\frac{4.35}{7.95}=0.547$$

(c) To create a fully dense layer of thickness $t_l$ from a bed of density $\phi_b$, the required powder height per layer is $t_l/\phi_b$ if all powder were converted and only fresh powder were added. The ratio of powder height to layer height is:

$$\frac{1}{\phi_b}=\frac{1}{0.547}=1.83$$

**Output:** $HR\approx1.13$ (good flow), $\phi_b\approx0.55$ (55% of solid density), and a minimum dose factor of about 1.8 based on volume compaction alone. Practical dose factors are usually set higher to ensure complete coverage and compensate for losses. [Inference]

**Conclusion of example:** The bed holds roughly 45% void space even for good-flowing powder, which explains why consolidated thickness is about half of the spread thickness and why gas porosity and lack of fusion risks rise when layer density is inconsistent.

---

### Defects Linked to Powder Mechanics

| Defect | Powder-related cause | Mitigation |
| --- | --- | --- |
| Streaking, short feed | Oversize particles or agglomerates jam the blade; cohesive clumping | Sieve powder, reduce humidity, adjust blade and layer thickness |
| Low bed density and voids | Cohesion, high recoater speed, poor PSD | Lower speed, optimized PSD, flow-aid additives (polymers) |
| Lack-of-fusion porosity | Local low-density zones, insufficient melt overlap | Consistent spreading, parameter window optimization |
| Gas porosity | Hollow or gas-entrapped powder, moisture | Screen powder with CT, dry powder, inert storage |
| Layer waviness or ridging | Dynamic spreading instability, blade damage | Control speed, inspect blade, maintain flat platform |
| Part-to-part variation | Segregation, recycling drift | Blend lots, track reuse count, periodic PSD checks |
| Powder caking | Elevated bed temperature, moisture | Control chamber temperature, dry powder |
| Electrostatic clumping (polymers, ceramics) | Triboelectric charging in dry environments | Humidity control, grounding, anti-static additives |

---

### Design Rules and Practical Guidelines

- Select a PSD matched to layer thickness and process: fines improve resolution and sintering activity but degrade flow; coarse powder flows well but limits detail.
- Prefer **spherical** particles with low satellite content for dry spreading.
- Keep moisture controlled and log humidity exposure; dry hygroscopic powders before use.
- Use **flow-aid additives** (nanosilica for polymers) only if acceptable for part properties.
- Track **powder reuse history** (cycles, thermal exposure, oxygen content) and maintain a defined refresh or blending policy.
- Characterize with **multiple tests**: no single index (Hall time, AOR, Hausner ratio) predicts spreading; combine shear, dynamic, and spreading trials (e.g., printed single-layer density or powder bed X-ray/optical inspection).
- Validate new powder lots with a **test build** including recoating and density coupons before production use.
- For binder jetting, combine mechanical densification (roller), bimodal blends, or agglomerated feedstocks to reach higher green density.

---

### Conclusion

Powder mechanics in additive manufacturing links particle-scale properties (size distribution, shape, surface chemistry) and interparticle forces (van der Waals, capillary, electrostatic, friction) to bulk behaviors such as cohesion, yield strength, and flowability, and ultimately to the packing density of the spread layer. Flowability should be assessed with complementary methods (Hall/Carney flow, Hausner ratio, shear cell, dynamic rheometry, rotating drum) because no single metric captures the low-stress, dynamic state of recoating. Packing density is bounded by random close packing for monodisperse spheres and is reduced by cohesion; it can be increased by broadening or bimodal PSD and by compaction, at the cost of flow. Controlling these quantities, together with moisture, handling, recycling, and segregation, is essential to achieve uniform layers and reproducible part quality across powder-bed, directed-energy, and binder jetting processes.

### Related Topics

- Powder production: gas atomization, plasma atomization, PREP, and plasma spheroidization
- Particle size distribution design and bimodal blending
- Discrete element method modeling of recoating and powder spreading
- Powder recycling, aging, and lot qualification (ASTM F3049, ISO/ASTM 52907)
- Binder jetting powder deposition, green density, and sintering response
- Flow additives, surface coatings, and granulation of cohesive powders
- Electrostatics and tribocharging in polymer and ceramic powder beds
- Powder bed thermal conductivity and its effect on melt pool dynamics
- In-situ powder bed monitoring: optical tomography and layer-wise imaging
- Hopper and dosing system design for cohesive AM powders