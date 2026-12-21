## Grain Growth, Texture and Columnar to Equiaxed Transition


### Scope and Motivation

Most metal additive manufacturing (AM) processes (laser powder bed fusion, electron beam powder bed fusion, directed energy deposition, wire-arc deposition) build parts by repeated local melting and rapid resolidification. The resulting grain structure (size, shape, crystallographic orientation) differs sharply from that of cast or wrought material. It controls strength, ductility, fatigue, creep, corrosion, magnetic behavior, and susceptibility to solidification cracking.

Three linked phenomena determine that structure:

- **Grain growth:** how grains nucleate, propagate during solidification, and coarsen or recrystallize afterward.
- **Crystallographic texture:** the non-random distribution of grain orientations that produces anisotropic properties.
- **Columnar to equiaxed transition (CET):** the switch from long, directional grains to fine, roughly spherical grains with near-random orientation.

**Key Points**

- AM grain structure is set by the local thermal gradient $G$ (K/m) and solidification velocity $R$ (m/s) in each melt pool.
- Columnar grains grow epitaxially across layers and typically develop a strong $\langle 100 \rangle$ fiber texture in cubic metals.
- CET is promoted by low $G$, high $R$, abundant nucleants, and wide freezing ranges.
- Post-solidification processes (intrinsic heat treatment, hot isostatic pressing, sintering) can coarsen or recrystallize the as-built structure.
- Polymer AM has no grain structure in this sense (crystalline polymers form spherulites), so this topic concerns metals and, by analogy, ceramics.

### Fundamentals Refresher

**Solidification basics.** Solidification proceeds by nucleation of solid in the liquid and growth of the solid/liquid interface. Nucleation needs undercooling $\Delta T$ (the temperature below equilibrium liquidus). Heterogeneous nucleation on foreign particles or surfaces requires far less undercooling than homogeneous nucleation.

**Epitaxial growth.** In AM, the melt pool wets partially melted grains at its boundary, which act as ready-made solid surfaces. Growth continues from these grains with the same crystallographic orientation and no nucleation barrier. This is why grains commonly traverse many deposited layers.

**Preferred growth direction.** Dendrites and cells in cubic metals (FCC, BCC) grow fastest along $\langle 100 \rangle$. Among grains at the pool boundary, the ones whose $\langle 100 \rangle$ direction is best aligned with the local heat-flow direction (the direction of maximum $G$) outgrow their neighbors. This is **competitive growth**, and it is the origin of texture.

**Solute partitioning.** The partition coefficient $k = C_S / C_L$ and liquidus slope $m_L$ govern solute rejection ahead of the interface. The equilibrium freezing range is

$$\Delta T_0 = \frac{m_L C_0 (k - 1)}{k}$$

where $C_0$ is the nominal composition. A larger $\Delta T_0$ means more constitutional undercooling and an easier path to equiaxed grains.

### Thermal Parameters and Growth Morphology

**Definitions**

- $G = |\nabla T|$ at the solidification front (K/m). Typical LPBF values are on the order of $10^6$ to $10^7$ K/m, and lower for EBM and DED (order-of-magnitude ranges that vary with parameters and alloy).
- $R$ is the normal velocity of the solid/liquid interface. For a moving heat source with scan speed $V_s$:



  $$R = V_s \cos\theta$$

  where $\theta$ is the angle between the scan direction and the interface normal.
- Cooling rate: $\dot{T} = G R$. LPBF cooling rates typically span $10^5$ to $10^7$ K/s, while EBM is often lower (around $10^3$ to $10^5$ K/s).

**Morphology selection.** The ratio $G/R$ selects the interface morphology, and the product $GR$ sets the scale of the structure.

$$\frac{G}{R} \geq \frac{\Delta T_0}{D_L} \quad \Rightarrow \quad \text{planar front stable}$$

where $D_L$ is the solute diffusivity in the liquid. As $G/R$ decreases, morphology progresses: planar, cellular, columnar dendritic, equiaxed dendritic.

**Absolute stability.** At very high velocity the interface restabilizes to a planar front:

$$V_a = \frac{D_L \Delta T_0}{k \Gamma}$$

where $\Gamma$ is the Gibbs-Thomson coefficient. Near this limit, solute trapping occurs (Aziz model):

$$k(V) = \frac{k_e + V/V_D}{1 + V/V_D}$$

where $k_e$ is the equilibrium partition coefficient and $V_D$ is the diffusive speed.

**Scale of the structure.** For dendrites, the primary arm spacing follows the Kurz-Fisher scaling:

$$\lambda_1 \propto G^{-1/2} R^{-1/4}$$

Empirically, cell or dendrite spacing is often fitted as $\lambda = A \dot{T}^{-n}$ with $n \approx 1/3$. Finer structures result from higher cooling rates.

### Solidification Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 430" font-family="Arial, sans-serif" font-size="11">
<title>(svg_diagram) G-R Solidification Map (schematic)</title>
<text x="330" y="25" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">(svg_diagram) G–R Solidification Map (schematic)</text>
<polygon points="70,50 345,50 70,248" fill="#cfe2f3" />
<polygon points="70,248 345,50 620,50 620,149 70,347" fill="#d9ead3" />
<polygon points="70,347 620,149 620,380 70,380" fill="#fce5cd" />
<rect x="70" y="50" width="550" height="330" fill="none" stroke="currentColor" />
<line x1="70" y1="248" x2="345" y2="50" stroke="#1f4e79" stroke-width="2" stroke-dasharray="6,3" />
<line x1="70" y1="347" x2="620" y2="149" stroke="#b45f06" stroke-width="2" stroke-dasharray="6,3" />
<rect x="437" y="116" width="91" height="66" fill="none" stroke="#333" stroke-width="1.5" />
<rect x="253" y="182" width="92" height="66" fill="none" stroke="#333" stroke-width="1.5" />
<text x="482" y="152" text-anchor="middle" fill="#222" font-weight="bold">LPBF</text>
<text x="299" y="218" text-anchor="middle" fill="#222" font-weight="bold">DED</text>
<text x="125" y="95" fill="#222" font-weight="bold">Planar front</text>
<text x="400" y="80" fill="#222" font-weight="bold">Columnar (cellular / dendritic)</text>
<text x="470" y="335" fill="#222" font-weight="bold">Equiaxed dendritic</text>
<text x="150" y="182" fill="#1f4e79" transform="rotate(-36 150 182)">G/R = ΔT0/DL</text>
<text x="440" y="252" fill="#b45f06" transform="rotate(-20 440 252)">G^n/R = const (Hunt CET)</text>
<g stroke="currentColor">
<line x1="70" y1="380" x2="70" y2="386" /><line x1="161.7" y1="380" x2="161.7" y2="386" /><line x1="253.3" y1="380" x2="253.3" y2="386" /><line x1="345" y1="380" x2="345" y2="386" /><line x1="436.7" y1="380" x2="436.7" y2="386" /><line x1="528.3" y1="380" x2="528.3" y2="386" /><line x1="620" y1="380" x2="620" y2="386" />
<line x1="64" y1="380" x2="70" y2="380" /><line x1="64" y1="314" x2="70" y2="314" /><line x1="64" y1="248" x2="70" y2="248" /><line x1="64" y1="182" x2="70" y2="182" /><line x1="64" y1="116" x2="70" y2="116" /><line x1="64" y1="50" x2="70" y2="50" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="70" y="400">1e-5</text><text x="161.7" y="400">1e-4</text><text x="253.3" y="400">1e-3</text><text x="345" y="400">1e-2</text><text x="436.7" y="400">1e-1</text><text x="528.3" y="400">1</text><text x="620" y="400">10</text>
<text x="330" y="420">Solidification velocity R (m/s)</text>
</g>
<g fill="currentColor" text-anchor="end">
<text x="60" y="384">1e3</text><text x="60" y="318">1e4</text><text x="60" y="252">1e5</text><text x="60" y="186">1e6</text><text x="60" y="120">1e7</text><text x="60" y="54">1e8</text>
</g>
<text x="18" y="215" fill="currentColor" text-anchor="middle" transform="rotate(-90 18 215)">Thermal gradient G (K/m)</text>
</svg>

**Note:** Boundary positions and process regions are schematic, and real maps depend on alloy, nucleant density, and model constants. [Inference: the placement of the LPBF and DED boxes is illustrative, not quantitative.]

### Grain Structure Evolution in a Melt Pool

**Melt pool geometry and local conditions.** The pool is roughly elliptical (or teardrop-shaped at high speed). The solidification front follows the trailing boundary, and the local heat-flow direction is normal to it.

- **Pool bottom and sides:** $G$ is highest and $R$ is lowest (because $\cos\theta \to 0$ near the bottom). Conditions favor columnar growth from the remelted substrate.
- **Pool centerline and tail near the top surface:** $R \to V_s$ and $G$ is lowest. Conditions favor the highest $G/R$ drop, so this is where equiaxed grains are most likely to appear.

**Layer-to-layer epitaxy.** Each new layer remelts part of the previous one (typically one to a few layers deep), so the new grains inherit the orientation of the grains below. Columnar grains commonly extend hundreds of micrometers to millimeters along the build direction, crossing many layers.

**Grain morphology signatures**

- **Unidirectional scanning:** columnar grains tilt toward the scan direction.
- **Bidirectional scanning:** zigzag (chevron) grain patterns.
- **Rotated scan vectors between layers (for example 67° or 90°):** disrupt long-range alignment and weaken texture.
- **Island and checkerboard strategies:** produce periodic grain structure at island boundaries.

**Coarsening during build.** Material already deposited is reheated by subsequent layers (intrinsic heat treatment). In high-temperature processes such as EBM with a hot powder bed, this can coarsen grains, precipitate phases in situ, and partially relieve stored energy.

### Crystallographic Texture

**Definition.** Texture is a non-uniform distribution of crystal orientations within a polycrystal. A random distribution has a texture index of 1. Orientation density is expressed in multiples of a random distribution (MRD).

**Representations**

- **Pole figure:** stereographic projection of a chosen $\{hkl\}$ family's poles relative to sample axes.
- **Inverse pole figure (IPF):** shows which crystal direction aligns with a chosen sample direction (for example, the build direction).
- **Orientation distribution function (ODF):** full three-dimensional description in Euler-angle space (Bunge angles $\varphi_1, \Phi, \varphi_2$).
- **Texture index:** $J = \int f(g)^2 \, dg$, where $f(g)$ is the orientation density.

**Fiber texture in AM.** Columnar growth parallel to the build direction typically yields a fiber texture (one crystal direction, commonly $\langle 100 \rangle$, aligned with the build direction, with rotational freedom about it). The strength and preferred direction depend on scan strategy, energy input, and alloy; $\langle 110 \rangle$ components along the build direction have also been reported, for example in austenitic stainless steel.

**Why texture matters: anisotropic elasticity.** For cubic crystals, the directional Young's modulus is

$$\frac{1}{E_{hkl}} = S_{11} - 2\left(S_{11} - S_{12} - \frac{S_{44}}{2}\right)\left(l^2 m^2 + m^2 n^2 + n^2 l^2\right)$$

where $S_{ij}$ are compliances and $l, m, n$ are direction cosines. For pure nickel, $E_{\langle 100 \rangle}$ is roughly 125 GPa and $E_{\langle 111 \rangle}$ roughly 290 GPa (approximate values), so a strong $\langle 100 \rangle$ fiber texture makes the build direction compliant.

**Why texture matters: anisotropic plasticity.** The resolved shear stress is

$$\tau = \sigma \cos\phi \cos\lambda$$

where $\cos\phi\cos\lambda$ is the Schmid factor (maximum 0.5). Texture changes the average Schmid factor and therefore the yield strength in each loading direction.

**Hexagonal and phase-transforming alloys.** In Ti-6Al-4V, the high-temperature $\beta$ phase (BCC) solidifies as columnar prior-$\beta$ grains with $\langle 100 \rangle_\beta$ along the build direction. On cooling, $\beta$ transforms to $\alpha$ or $\alpha'$ (HCP) following the Burgers orientation relationship:

$$\{110\}_\beta \parallel (0001)_\alpha, \quad \langle 111 \rangle_\beta \parallel \langle 11\bar{2}0 \rangle_\alpha$$

There are 12 possible $\alpha$ variants per $\beta$ grain. The room-temperature texture therefore reflects the parent $\beta$ texture filtered by variant selection.

### Columnar to Equiaxed Transition

**Physical picture.** Columnar dendrites advance into undercooled liquid. If enough equiaxed grains nucleate ahead of the front and grow large enough, they block the columnar advance, and the structure switches to equiaxed.

**Hunt criterion (classical).** Hunt's model defines blocking by the equiaxed volume fraction $\phi$. Fully equiaxed structure requires $\phi \gtrsim 0.49$, and fully columnar structure corresponds to $\phi \lesssim 0.0066$. For steady-state growth, columnar growth is blocked when

$$G < 0.617 \, N_0^{1/3} \left(1 - \frac{\Delta T_N^3}{\Delta T_c^3}\right) \Delta T_c$$

where:

- $N_0$ is the nucleant particle density (m$^{-3}$).
- $\Delta T_N$ is the nucleation undercooling.
- $\Delta T_c$ is the undercooling at the columnar dendrite tip, related to velocity by $\Delta T_c = (R/a)^{1/n}$ with alloy constants $a$ and $n$.

**Laser-adapted form.** Gäumann and coworkers recast the criterion for laser deposition so that the critical condition takes the form

$$\frac{G^n}{R} < C(N_0, \Delta T_N, \phi, a, n)$$

Microstructure maps built from this form plot $G$ against $R$ with the CET boundary at $G^n/R = C$ (the exact prefactor depends on the derivation and on alloy constants).

**Factors favoring CET**

| Factor | Effect | Mechanism |
| --- | --- | --- |
| Lower $G$ | Promotes equiaxed | Larger constitutionally undercooled zone ahead of the front |
| Higher $R$ | Promotes equiaxed | Larger dendrite tip undercooling, more nucleation |
| Higher $N_0$ | Promotes equiaxed | More heterogeneous nucleation sites (inoculants) |
| Lower $\Delta T_N$ | Promotes equiaxed | Nucleation occurs earlier |
| Wider freezing range $\Delta T_0$ | Promotes equiaxed | Larger constitutional undercooling |
| Higher growth restriction factor $Q = m_L C_0 (k - 1)$ | Promotes equiaxed | Solute slows growth, leaving time for nucleation |
| Preheating (EBM, heated bed) | Promotes equiaxed | Reduces $G$ |
| Convection or vibration in melt | Promotes equiaxed | Fragmentation of dendrites (secondary nucleation) [Unverified: magnitude in AM is debated] |

### Post-Solidification Grain Growth and Recrystallization

**Driving force.** Grain boundaries carry energy $\gamma$ per unit area. The boundary migration pressure is approximately

$$P \approx \frac{2\gamma}{r}$$

where $r$ is the local radius of curvature. Stored energy from dislocations adds a second driving force for recrystallization.

**Normal grain growth kinetics.** The Burke-Turnbull law is

$$D^2 - D_0^2 = k t, \qquad k = k_0 \exp\left(-\frac{Q}{R_g T}\right)$$

where $D$ is mean grain size, $D_0$ the initial size, $Q$ the activation energy, and $R_g$ the gas constant. A general form $D^n - D_0^n = kt$ with $n \geq 2$ accounts for impurity drag and pinning.

**Zener pinning.** Second-phase particles of radius $r$ and volume fraction $f$ exert a retarding pressure

$$P_Z = \frac{3 f \gamma}{2 r}$$

which limits grain radius to about

$$R_{lim} = \frac{4r}{3f}$$

In AM this matters for oxide dispersions, carbides, and coherent precipitates such as Al$_3$(Sc,Zr) in aluminum alloys, which can make the as-built fine-grained structure thermally stable.

**Recrystallization of as-built material.** AM parts contain high dislocation densities and cellular substructure. During stress relief or solution treatment, the structure may recover, recrystallize, and then coarsen. The onset depends strongly on stored energy, precipitates, and texture. In nickel superalloys such as IN718, recrystallization of as-built LPBF material is commonly reported above roughly 1000 to 1100 °C. [Inference: the onset varies with scan strategy, prior stored energy, and precipitate pinning by carbides and $\delta$ phase.]

**Hot isostatic pressing (HIP).** HIP temperatures (commonly 1100 to 1200 °C for nickel alloys) can produce recrystallization and substantial grain growth, removing columnar morphology and often weakening texture but also coarsening the structure.

**Sintering-based AM (binder jetting, material extrusion with sintering).** Grain growth is coupled to densification. Pores pin grain boundaries (pore drag). When pores close, grain growth accelerates, so sintering schedules must balance final density against grain size. [Inference: for typical stainless steel parts, final grain sizes land in the tens of micrometers, depending on powder size and schedule.]

### Process-Structure Relationships

Energy density, often used as a rough screening metric, is

$$E_v = \frac{P}{V_s \, h \, t}$$

where $P$ is laser power, $V_s$ scan speed, $h$ hatch spacing, and $t$ layer thickness. It does not capture melt pool dynamics and is not sufficient to predict grain structure alone.

| Parameter change | Typical effect on $G$ / $R$ | Typical structural trend |
| --- | --- | --- |
| Higher scan speed (same power) | Higher $R$, higher $G$, smaller pool | Finer structure, usually still columnar in LPBF |
| Higher power (same speed) | Larger pool, lower $G$ | Coarser grains, more chance of CET near pool top |
| Substrate or bed preheat | Lower $G$ | Coarser grains, increased equiaxed fraction |
| Scan rotation between layers | Changes local heat-flow direction | Weaker, more random texture |
| Smaller hatch spacing | More remelting | Stronger epitaxial continuity |
| Spot melting (point-wise strategies) | Controlled $G$, $R$ distribution | Tailored equiaxed or single-crystal-like regions |

These are general trends; the actual response depends on alloy, geometry, and machine. Different alloys can respond in opposite ways.

```mermaid
flowchart TD
    A["Process inputs: P, Vs, h, t, preheat, scan strategy"] --> B["Melt pool geometry and thermal field"]
    B --> C["Local G and R at solidification front"]
    C --> D{"Compare G/R and G x R"}
    D -->|"High G/R"| E["Planar or cellular growth"]
    D -->|"Moderate G/R, high G"| F["Columnar dendritic grains"]
    D -->|"Low G/R with nucleants"| G["Equiaxed grains"]
    F --> H["Epitaxial growth across layers"]
    H --> I["Fiber texture along build direction"]
    G --> J["Near-random texture"]
    I --> K["Anisotropic properties"]
    J --> L["More isotropic properties, lower cracking risk"]
    E --> M["Fine cellular substructure"]
```

### Material-Specific Behavior

| Alloy family | Typical as-built structure | Notes |
| --- | --- | --- |
| Austenitic stainless steel (316L) | Columnar grains with cellular substructure, texture varies with scan strategy | Cellular walls enriched in Cr and Mo; $\langle 100 \rangle$ and $\langle 110 \rangle$ build-direction textures both reported |
| Nickel superalloys (IN718, IN625) | Strong columnar, $\langle 100 \rangle$ fiber texture | Carbides and Laves phase form in interdendritic regions; CET possible with controlled beam strategies |
| Ti-6Al-4V | Columnar prior-$\beta$ grains up to millimeters long, martensitic $\alpha'$ inside | High $G$ in LPBF suppresses CET; additions such as boron have been shown to refine grains |
| Aluminum (AlSi10Mg) | Fine, mostly columnar grains with fine Si network | Eutectic composition, narrow freezing range |
| High-strength aluminum (7075, 6061) | Columnar with severe solidification cracking | Zr-based nanoparticle nucleants (forming Al$_3$Zr) produced equiaxed, crack-free structures |
| Al-Mg-Sc-Zr (Scalmalloy type) | Bimodal: fine equiaxed zones at pool boundary, columnar core | Al$_3$(Sc,Zr) acts as nucleant and pinning phase |
| Cobalt-chromium | Columnar with $\langle 100 \rangle$ fiber or mixed texture | Hexagonal phase fraction affects texture interpretation |
| Copper | Columnar with strong texture | High thermal conductivity gives high $G$ |

### Property Consequences

**Mechanical anisotropy.** Elastic modulus, yield strength, ductility, and fatigue crack growth differ between build and transverse directions.

**Hall-Petch strengthening.**

$$\sigma_y = \sigma_0 + k_y d^{-1/2}$$

where $d$ is grain size. For AM, dislocation cell walls and precipitates contribute strength in addition to grain boundaries.

**Creep.** Columnar grains aligned with the load direction (few transverse boundaries) can be beneficial, as in directionally solidified superalloys. Loading across long columnar boundaries can be detrimental.

**Solidification cracking.** Long columnar grains with continuous liquid films at the grain boundaries are vulnerable to cracking. Kou's criterion identifies susceptibility by the steepness of

$$\left|\frac{dT}{d\sqrt{f_s}}\right| \quad \text{as } \sqrt{f_s} \to 1$$

where $f_s$ is solid fraction. A steep slope near the end of solidification marks crack-prone alloys. Promoting CET shortens grain boundaries, improves liquid feeding, and is the basis of several crack-free high-strength aluminum and nickel alloy designs.

**Other properties.** Corrosion resistance, magnetic permeability (for example, favorable $\langle 100 \rangle$ texture in Fe-Si soft magnets), and thermal or electrical conductivity can also be direction-dependent.

### Control Strategies

**Process-based**

- Rotate scan vectors between layers to weaken texture.
- Use island, checkerboard, or spot-melting strategies to seed controlled grain patterns.
- Preheat the bed or substrate to reduce $G$.
- Shape the beam (ring, multi-spot, dual-beam) to flatten thermal gradients.
- Modulate power to tailor $R$.

**Material-based**

- Inoculate with nanoparticles or grain refiners (for example, TiB$_2$, TiC, Zr-based particles).
- Alloy with elements that form coherent nucleants (Sc, Zr in aluminum).
- Add growth-restricting solutes to increase $Q$.
- Design alloys with lower cracking susceptibility.

**Post-process**

- Stress relief below the recrystallization threshold to retain grain structure.
- Solution treatment plus HIP to recrystallize and homogenize.
- Interpass cold rolling in wire-arc deposition to induce recrystallization and refine grains.

**External fields**

- Ultrasonic or electromagnetic agitation of the melt to promote fragmentation and nucleation. [Unverified: effectiveness depends on equipment and geometry.]

### Modeling Approaches

**Thermal field.** The Rosenthal solution for a moving point source on a semi-infinite body gives an analytical estimate of temperature:

$$T - T_0 = \frac{\eta P}{2\pi k r} \exp\left[-\frac{V_s (r + \xi)}{2\alpha}\right]$$

where $\eta$ is absorptivity, $k$ thermal conductivity, $\alpha$ thermal diffusivity, $r$ distance from the source, and $\xi = x - V_s t$ the moving coordinate. Differentiating gives $G$ and $R$ along the pool boundary. It ignores latent heat, convection, and temperature-dependent properties, so it is best used for trends.

**Numerical thermal-fluid models.** Finite element, finite volume, and lattice Boltzmann methods resolve melt pool shape, Marangoni flow, and the thermal history at the solidification front.

**Grain structure models**

- **Cellular automata (CA):** fast prediction of grain morphology and texture at part scale, driven by thermal history from a coupled thermal model. Open-source examples include ExaCA.
- **Phase-field:** resolves dendrite and cell morphology, solute trapping, and competition at micrometer scale.
- **Kinetic Monte Carlo (Potts model):** simulates grain growth and coarsening during heat treatment.
- **CALPHAD and Scheil simulations:** supply solidification paths, freezing ranges, and partition coefficients.

### Characterization

| Technique | Information |
| --- | --- |
| Electron backscatter diffraction (EBSD) | IPF maps, grain size and aspect ratio, pole figures, misorientation, kernel average misorientation |
| X-ray or neutron diffraction | Bulk texture, phase fractions, residual strain |
| Optical or SEM microscopy after etching | Melt pool boundaries, grain morphology |
| Synchrotron high-speed X-ray imaging | In situ melt pool and solidification dynamics |
| Transmission electron microscopy | Cell walls, precipitates, dislocation structure |

**Grain boundary descriptors.** Boundaries with misorientation above about 15° are high-angle (HAGB) and below are low-angle (LAGB). Coincidence site lattice boundaries such as $\Sigma 3$ (60° about $\langle 111 \rangle$) identify twins.

**Grain size measurement.** ASTM E112 defines size via the grain size number $G_{ASTM}$, where $N = 2^{G_{ASTM} - 1}$ is the number of grains per square inch at 100x. For EBSD-based measurement, ASTM E2627 applies to fully recrystallized structures. For columnar AM structures, report size and aspect ratio separately on planes parallel and perpendicular to the build direction, because a single average hides the anisotropy.

### Worked Example

**Example**

Assume illustrative LPBF conditions (assumed values, not measured data): $G = 5 \times 10^6$ K/m and $R = 0.5$ m/s.

**Step 1: cooling rate and ratio**

$$\dot{T} = G R = 2.5 \times 10^6 \text{ K/s}, \qquad \frac{G}{R} = 1 \times 10^7 \text{ K·s/m}^2$$

**Step 2: planar front check.** Assume $\Delta T_0 = 50$ K and $D_L = 3 \times 10^{-9}$ m²/s:

$$\frac{\Delta T_0}{D_L} = \frac{50}{3 \times 10^{-9}} \approx 1.7 \times 10^{10} \text{ K·s/m}^2$$

Since $G/R = 10^7 \ll 1.7 \times 10^{10}$, the planar front is unstable and growth is cellular or dendritic.

**Step 3: absolute stability check.** With $\Gamma = 10^{-7}$ K·m and $k = 0.5$:

$$V_a = \frac{D_L \Delta T_0}{k \Gamma} = \frac{3 \times 10^{-9} \times 50}{0.5 \times 10^{-7}} = 3 \text{ m/s}$$

Since $R = 0.5$ m/s is below $V_a$, the interface does not restabilize to a planar front.

**Step 4: spacing estimate.** If calibrated data give $\lambda = A \dot{T}^{-1/3}$ with $A \approx 50$ µm·(K/s)$^{1/3}$ (assumed):

$$\lambda \approx 50 \times (2.5 \times 10^6)^{-1/3} \approx 0.37 \text{ µm}$$

[Inference: the constant $A$ is alloy-specific and must be calibrated experimentally.]

**Step 5: Hunt CET check.** Take $n$ from $\Delta T_c = 20$ K, $\Delta T_N / \Delta T_c = 0.5$, and two nucleant densities.

For $N_0 = 10^{15}$ m$^{-3}$ (no inoculant):

$$G_{crit} = 0.617 \times (10^{15})^{1/3} \times (1 - 0.5^3) \times 20 = 0.617 \times 10^5 \times 0.875 \times 20 \approx 1.1 \times 10^6 \text{ K/m}$$

For $N_0 = 10^{18}$ m$^{-3}$ (inoculated):

$$G_{crit} \approx 1.1 \times 10^7 \text{ K/m}$$

**Output**

- Without inoculants, $G = 5 \times 10^6$ K/m exceeds $G_{crit} \approx 1.1 \times 10^6$ K/m, so the structure remains columnar.
- With a high nucleant density, $G$ falls below $G_{crit} \approx 1.1 \times 10^7$ K/m, so CET is predicted.

**Conclusion**

Grain structure in AM follows from local solidification conditions. Steep gradients and epitaxial growth yield long columnar grains with fiber texture, while low gradients, high velocity, and abundant nucleants give fine equiaxed grains with weak texture. Post-solidification heat treatment and sintering can then recrystallize or coarsen the structure. Controlling CET, through process strategy or inoculation, is the main route to isotropic, crack-resistant AM microstructures.

**Related Topics**

- Solidification cracking and liquation cracking mechanisms
- Dislocation cell structures and solute segregation in rapidly solidified metals
- Residual stress and thermal history in AM parts
- Heat treatment and HIP schedules for AM alloys
- Alloy design for AM (crack-resistant compositions, nanoparticle inoculation)
- EBSD data processing and texture analysis workflows
- Cellular automata and phase-field simulation of AM microstructure
- Texture-controlled and single-crystal AM (spot melting, repair of turbine components)