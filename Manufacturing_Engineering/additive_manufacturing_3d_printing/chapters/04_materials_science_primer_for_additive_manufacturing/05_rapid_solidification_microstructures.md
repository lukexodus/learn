## Rapid Solidification Microstructures


### Scope and Motivation

Metal additive manufacturing (AM) processes such as laser powder bed fusion (LPBF), electron beam powder bed fusion (EBM), directed energy deposition (DED), and wire-arc additive manufacturing (WAAM) melt a small volume of material and let it freeze within microseconds to milliseconds. This regime is called **rapid solidification**. It produces microstructures that differ markedly from those of castings or wrought products: extremely fine cells or dendrites, supersaturated solid solutions, non-equilibrium phases, dense dislocation networks, and steep compositional gradients at the micrometer and nanometer scale.

These features govern strength, ductility, corrosion resistance, response to heat treatment, and susceptibility to cracking. Understanding them is necessary for alloy selection, parameter development, and post-processing design.

**Key Points**

- Cooling rates in LPBF are typically on the order of $10^5$ to $10^7$ K/s, and lower in DED (about $10^3$ to $10^5$ K/s) and EBM (about $10^3$ to $10^5$ K/s). These are order-of-magnitude ranges that vary with alloy, geometry, and parameters.
- Higher cooling rates give finer cell and dendrite spacing, reduced microsegregation, and extended solid solubility.
- At sufficiently high interface velocity, solute trapping and kinetic effects make the partition coefficient velocity-dependent.
- Typical AM results include cellular substructures, metastable phases (for example martensite, supersaturated solutions), and oxide or nitride nanoparticles.
- The thermal cycling of subsequent layers (intrinsic heat treatment) modifies the as-solidified structure.
- This topic concerns metals; polymer and ceramic AM involve different solidification or sintering physics.

### Fundamentals Refresher

**Solidification variables.** Two local quantities at the solid/liquid interface control the microstructure: the thermal gradient $G$ (K/m) and the interface velocity $R$ (m/s). Their product is the cooling rate $\dot{T} = G R$, and their ratio $G/R$ selects the interface morphology.

**Partition coefficient.** The equilibrium partition coefficient $k_e = C_S / C_L$ is the ratio of solid to liquid composition at the interface. When $k_e < 1$, solute is rejected into the liquid; when $k_e > 1$, solute is depleted from the liquid.

**Constitutional undercooling.** Solute rejected ahead of the interface lowers the local liquidus temperature. If the actual liquid temperature falls below the local liquidus, the planar interface becomes unstable. The Tiller criterion for planar stability is

$$\frac{G}{R} \geq \frac{\Delta T_0}{D_L}$$

where $\Delta T_0 = \dfrac{m_L C_0 (k_e - 1)}{k_e}$ is the equilibrium freezing range and $D_L$ is the solute diffusivity in the liquid.

**Undercooling components.** The total undercooling at a dendrite or cell tip combines several contributions:

$$\Delta T = \Delta T_T + \Delta T_C + \Delta T_R + \Delta T_K$$

where $\Delta T_T$ is thermal, $\Delta T_C$ is solutal (constitutional), $\Delta T_R$ is curvature (Gibbs-Thomson), and $\Delta T_K$ is kinetic undercooling. At AM velocities, the solutal and curvature terms dominate, and the kinetic term grows toward the high-velocity end.

### Solidification Conditions in AM

**Melt pool thermal field.** A moving heat source creates an elliptical or teardrop-shaped pool. At the trailing edge, the interface normal velocity is

$$R = V_s \cos\theta$$

where $V_s$ is scan speed and $\theta$ is the angle between the scan direction and the interface normal. Velocity is lowest at the pool bottom (where $\theta \to 90°$) and approaches $V_s$ at the pool tail near the surface.

**Typical ranges** (order of magnitude, vary with alloy and parameters):

| Quantity | LPBF | DED | EBM |
| --- | --- | --- | --- |
| Thermal gradient $G$ (K/m) | $10^6$ to $10^7$ | $10^5$ to $10^6$ | $10^5$ to $10^6$ |
| Interface velocity $R$ (m/s) | $10^{-2}$ to $1$ | $10^{-3}$ to $10^{-1}$ | $10^{-2}$ to $10^{-1}$ |
| Cooling rate (K/s) | $10^5$ to $10^7$ | $10^3$ to $10^5$ | $10^3$ to $10^5$ |
| Melt pool depth | 50 to 200 µm | 0.3 to 2 mm | 100 to 500 µm |

[Inference: these ranges are synthesized from typical published values and simulations; direct measurement at the interface is difficult.]

**Comparison with conventional processing**

| Process | Typical cooling rate (K/s) |
| --- | --- |
| Sand casting | $10^{-2}$ to $10^{0}$ |
| Die casting | $10^{1}$ to $10^{3}$ |
| Laser welding | $10^{3}$ to $10^{5}$ |
| Melt spinning, splat quenching | $10^{5}$ to $10^{7}$ |
| Gas atomized powder | $10^{3}$ to $10^{6}$ (size-dependent) |

### Morphology Selection and Microstructure Scale

**Morphology sequence.** As $G/R$ falls at fixed $G R$ levels, the interface transitions from planar to cellular to columnar dendritic to equiaxed dendritic growth. At very high velocity, the interface restabilizes to a planar front (absolute stability).

**Absolute stability velocity.** The Mullins-Sekerka analysis gives the limit

$$V_a = \frac{D_L \Delta T_0}{k_e \Gamma}$$

where $\Gamma = \gamma / \Delta S_f$ is the Gibbs-Thomson coefficient (K·m). Above $V_a$, a planar front is stable regardless of $G$.

**Cell and dendrite spacing.** The primary spacing follows approximately (Kurz-Fisher, Hunt-Trivedi type scaling):

$$\lambda_1 \propto G^{-1/2} R^{-1/4}$$

Experimentally, AM cell spacing is commonly fitted to a cooling-rate relation:

$$\lambda = A \, \dot{T}^{-n}$$

with $n$ usually near $1/3$ and $A$ an alloy-specific constant that must be calibrated. Typical as-built cell spacings in LPBF of stainless steel and nickel alloys are several hundred nanometers to about 1 µm, versus tens of micrometers in castings.

**Secondary dendrite arm spacing.** Secondary arms coarsen by ripening, and the spacing follows

$$\lambda_2 = B \, t_f^{1/3}$$

where $t_f$ is local solidification time. Because $t_f$ is microseconds in LPBF, secondary arms are often absent and the structure appears cellular rather than fully dendritic.

**Interface response under rapid conditions.** The KGT (Kurz-Giovanola-Trivedi) model extends dendrite tip theory to high Péclet numbers and predicts tip radius and undercooling versus velocity. It forms the basis of most solidification-map calculations used for AM. Its predictions depend on alloy properties that are often uncertain at high temperature.

### Solute Trapping and Non-Equilibrium Partitioning

**Mechanism.** When the interface moves faster than solute atoms can diffuse away, the solid captures solute at concentrations above its equilibrium solubility. The effective partition coefficient approaches unity.

**Aziz continuous growth model**

$$k(V) = \frac{k_e + V/V_D}{1 + V/V_D}$$

where $V_D$ is the diffusive speed (speed of atomic diffusion across the interface). As $V \ll V_D$, $k \to k_e$; as $V \gg V_D$, $k \to 1$. Typical $V_D$ values are on the order of a few m/s, so partial trapping occurs at AM velocities approaching 1 m/s, and full trapping occurs only at the highest rates (for example pulsed laser melting of thin films). [Inference: exact $V_D$ values are alloy-dependent and uncertain.]

**Consequences for AM**

- Extended solid solubility, for example supersaturated Cu in Al or Si in Al-Si alloys.
- Reduced interdendritic segregation compared with castings, though not eliminated.
- Suppression of equilibrium second phases that would otherwise form from segregated liquid.
- Increased driving force for subsequent precipitation during aging.

**Temperature-dependent effects.** The Scheil-Gulliver model, which assumes no diffusion in the solid and complete mixing in the liquid, predicts the solidification path for slow and moderate rates. Modified Scheil models incorporate a velocity-dependent $k(V)$ for rapid solidification.

### Cellular Substructure

**Definition.** Many AM alloys (316L, IN718, IN625, CoCr, some aluminum and titanium alloys) show sub-micrometer cells within each grain. Cell interiors are nearly dislocation-poor relative to cell walls, and cell walls are enriched in segregating elements and dislocations.

**Cell wall features**

- **Segregation:** In 316L, cell walls are enriched in Cr and Mo and cell cores in Fe and Ni. The enrichment is modest compared with cast structure. [Unverified: the degree of segregation varies widely between studies and scan conditions.]
- **Dislocation networks:** Thermal contraction and constraint during cooling produce dislocation densities of order $10^{14}$ to $10^{15}$ m$^{-2}$ in the walls. Wall misorientation is small (typically below a few degrees).
- **Nanoparticles:** Oxide particles (for example Si-, Mn-, or Cr-rich oxides in 316L) often decorate cell walls, pinning dislocations and boundaries.

**Strengthening contribution.** A simplified yield strength sum for as-built LPBF 316L is

$$\sigma_y = \sigma_0 + \sigma_{HP} + \sigma_{\rho} + \sigma_{ss} + \sigma_{p}$$

where $\sigma_0$ is lattice friction, $\sigma_{HP} = k_y d^{-1/2}$ is grain boundary strengthening, $\sigma_\rho = M \alpha G_s b \sqrt{\rho}$ is dislocation strengthening (with Taylor factor $M$, constant $\alpha \approx 0.2$ to $0.3$, shear modulus $G_s$, Burgers vector $b$, and dislocation density $\rho$), $\sigma_{ss}$ is solid solution strengthening, and $\sigma_p$ is particle strengthening. Simple linear addition overestimates strength in some cases, and quadratic or mixed sums are also used.

**Stability.** Cell walls can persist after stress relief at moderate temperature and dissolve at higher temperature. In 316L, dislocation cells typically begin to recover above roughly 800 °C and largely disappear near or above 1000 to 1100 °C. [Inference: thresholds depend on scan strategy, prior stored energy, and oxide pinning.]

### Metastable and Non-Equilibrium Phases

**Martensitic transformation.** Rapid cooling and high carbon or alloy supersaturation can produce martensite in steels and titanium alloys.

- **Ti-6Al-4V:** The $\beta$ phase transforms diffusionlessly to hexagonal martensite $\alpha'$ when cooling exceeds roughly $410$ K/s. [Unverified: the exact critical rate depends on oxygen content and source.] Needle-like $\alpha'$ appears inside columnar prior-$\beta$ grains. The Burgers orientation relationship applies:



  $$\{110\}_\beta \parallel (0001)_{\alpha'}, \quad \langle 111 \rangle_\beta \parallel \langle 11\bar{2}0 \rangle_{\alpha'}$$
- **Tool steels and maraging steels:** Martensite forms directly, and retained austenite may coexist. The retained austenite fraction is sensitive to carbon content and thermal history.
- **Stainless steel:** 316L remains austenitic because of high nickel content. Precipitation-hardened grades (17-4 PH) may be martensitic or retain austenite depending on atmosphere and powder chemistry. Nitrogen atomization gas favors austenite retention in 17-4 PH.

**Supersaturated solid solutions.** Aluminum alloys (AlSi10Mg, Al-Mg-Sc-Zr) retain Si, Mg, Sc, and Zr in solution. The AlSi10Mg as-built structure includes a fine eutectic Si network surrounding Al cells. Direct aging (without solution treatment) can harden the material by precipitating Mg$_2$Si.

**Non-equilibrium eutectics and intermetallics**

- **Laves phase:** In IN718 and related alloys, Nb segregates to interdendritic liquid and can form Laves phase, which embrittles the material. Faster cooling reduces Laves fraction but rarely eliminates it.
- **Carbides and borides:** Cell boundaries in nickel and cobalt alloys may contain fine carbides (MC, M$_{23}$C$_6$).
- **Metallic glass (amorphous structure):** Bulk metallic glasses form if the cooling rate exceeds the critical cooling rate $R_c$ for the composition. LPBF of Zr-, Fe-, and Cu-based glass formers has produced partially or fully amorphous parts in limited sections, but thermal cycling from later layers can crystallize earlier regions. [Inference: the practical size limit is small because of heat accumulation.]

**Epitaxial versus non-epitaxial structure.** Melt pools grow epitaxially from partially melted grains below, but rapid solidification can also produce fine equiaxed zones at the pool boundary, particularly when nucleants are present. The grain morphology is addressed by the relationships among $G$, $R$, and nucleant density, but the substructure inside each grain follows the rapid solidification relations described here.

### Solidification Microstructure Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 430" font-family="Arial, sans-serif" font-size="11">
<title>(svg_diagram) Interface Morphology vs Velocity (schematic)</title>
<text x="330" y="25" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">(svg_diagram) Interface Morphology vs Velocity (schematic)</text>
<rect x="70" y="50" width="120" height="300" fill="#cfe2f3" />
<rect x="190" y="50" width="200" height="300" fill="#d9ead3" />
<rect x="390" y="50" width="130" height="300" fill="#fff2cc" />
<rect x="520" y="50" width="100" height="300" fill="#f4cccc" />
<rect x="70" y="50" width="550" height="300" fill="none" stroke="currentColor" />
<g fill="#222" font-weight="bold" text-anchor="middle">
<text x="130" y="80">Planar</text>
<text x="130" y="95">(low R)</text>
<text x="290" y="80">Cellular to</text>
<text x="290" y="95">dendritic</text>
<text x="455" y="80">Cellular</text>
<text x="455" y="95">(refined)</text>
<text x="570" y="80">Planar</text>
<text x="570" y="95">(abs. stab.)</text>
</g>
<path d="M 130 300 C 200 280, 280 210, 350 170 C 420 130, 480 150, 520 200 C 545 235, 560 290, 570 320" fill="none" stroke="#1f4e79" stroke-width="2.5" />
<text x="250" y="262" fill="#1f4e79" transform="rotate(-28 250 262)">Tip undercooling</text>
<line x1="520" y1="50" x2="520" y2="350" stroke="#990000" stroke-width="2" stroke-dasharray="6,3" />
<text x="514" y="340" fill="#990000" text-anchor="end">V_a</text>
<line x1="190" y1="350" x2="190" y2="50" stroke="#555" stroke-width="1" stroke-dasharray="4,3" />
<text x="196" y="340" fill="#333">G/R = ΔT0/DL</text>
<g fill="currentColor" text-anchor="middle">
<text x="130" y="370">1e-4</text><text x="250" y="370">1e-3</text><text x="370" y="370">1e-2</text><text x="470" y="370">1e-1</text><text x="570" y="370">1</text>
<text x="345" y="395">Interface velocity R (m/s, log scale)</text>
</g>
<text x="25" y="200" fill="currentColor" text-anchor="middle" transform="rotate(-90 25 200)">Relative tip undercooling (schematic)</text>
</svg>

**Note:** Boundaries and curve shape are schematic. Real transitions depend on $G$, alloy, and diffusivity. [Inference: the placement of regions is illustrative, not quantitative.]

### Thermal History Effects After Solidification

**Intrinsic heat treatment.** Each new layer reheats material below it to temperatures that decay with depth. Regions near the top of the build experience only a few reheats, while regions near the bottom may see hundreds of cycles, particularly in EBM or hot-bed processes.

**Consequences**

- **In situ tempering:** Martensite decomposes to $\alpha + \beta$ in titanium or tempered martensite in steel, with gradients in hardness along the build height.
- **Precipitation:** Strengthening phases such as $\gamma'$ and $\gamma''$ can form in nickel alloys, and Mg$_2$Si or Al$_3$(Sc,Zr) in aluminum alloys.
- **Recovery:** Dislocation density decreases in hotter regions.
- **Residual stress development:** Thermal contraction produces stresses that scale with yield strength at the temperature of constraint.

**Thermal stress estimate**

$$\sigma_{res} \approx E \, \alpha_{th} \, \Delta T$$

where $E$ is Young's modulus, $\alpha_{th}$ is the coefficient of thermal expansion, and $\Delta T$ is the constrained temperature drop. This gives an upper bound that is capped by the local yield strength.

### Process-Structure Relationships

| Parameter change | Effect on cooling rate | Typical microstructural consequence |
| --- | --- | --- |
| Increased scan speed (same power) | Higher | Finer cells, reduced segregation |
| Increased power (same speed) | Lower | Coarser cells, deeper pool |
| Bed or substrate preheat | Lower | Coarser structure, more in situ decomposition |
| Thinner layers | Higher | Finer structure, more remelting |
| Part geometry (thin walls versus bulk) | Varies | Heat accumulation in thin or overhanging regions gives coarser structure |
| Inert gas (He versus Ar) | Small increase with He (more convective cooling) | Minor structural refinement |

These are general trends, and alloy-specific behavior can differ. [Inference: the magnitudes are process-dependent and often not monotonic.]

**Volumetric energy density** is frequently used as a coarse comparison metric:

$$E_v = \frac{P}{V_s \, h \, t}$$

where $P$ is power, $V_s$ scan speed, $h$ hatch spacing, and $t$ layer thickness. It does not capture melt pool dynamics, so the same $E_v$ can produce different microstructures.

```mermaid
flowchart TD
    A["Process inputs: P, Vs, h, t, preheat"] --> B["Melt pool thermal field"]
    B --> C["Local G, R, cooling rate"]
    C --> D["Interface morphology: planar, cellular, dendritic"]
    C --> E["Velocity-dependent partitioning k(V)"]
    D --> F["Cell and dendrite spacing"]
    E --> G["Extended solubility, reduced segregation"]
    F --> H["As-solidified microstructure"]
    G --> H
    H --> I["Metastable phases, dislocation cells, nanoparticles"]
    I --> J["Intrinsic heat treatment from later layers"]
    J --> K["As-built properties"]
    K --> L["Post-process heat treatment or HIP"]
    L --> M["Final microstructure and properties"]
```

### Alloy-Specific Behavior

| Alloy | Typical rapidly solidified features | Notes |
| --- | --- | --- |
| 316L stainless steel | Austenitic cells of about 0.3 to 1 µm, dislocation walls, Cr/Mo enrichment, oxide nanoparticles | High yield strength with retained ductility, cells help strength and corrosion behavior depending on conditions |
| IN718 | Columnar dendrites with fine cells, Nb-rich Laves and carbides in interdendritic regions | Laves phase is limited by fast cooling, homogenization treatment dissolves it |
| IN625 | Cellular or dendritic structure, Nb and Mo segregation, carbides | Good printability, as-built strength is high relative to wrought |
| Ti-6Al-4V | Columnar prior-$\beta$ grains with acicular $\alpha'$ martensite | Strong but low ductility as built, stress relief or HIP decomposes $\alpha'$ |
| AlSi10Mg | Fine Al cells surrounded by eutectic Si network, supersaturated Si | Cell spacing of a few hundred nm, direct aging is possible |
| Al-Mg-Sc-Zr | Fine equiaxed zones at pool boundaries plus columnar core, Al$_3$(Sc,Zr) | Sc and Zr retained in solution then precipitate on aging |
| Maraging steel (18Ni-300) | Fine martensitic lath with retained austenite, cellular segregation | Direct aging produces high strength |
| CoCr | Fine cells, possible $\epsilon$ (hcp) martensite, carbides | Phase fractions depend on thermal history |
| Cu and Cu alloys | Columnar grains with fine cells, strong texture | Reflectivity and conductivity challenge processing |
| Bulk metallic glass (Zr-based) | Amorphous matrix with possible crystalline inclusions | Limited section thickness, reheating crystallizes earlier layers |

### Property Consequences

**Strength and ductility.** The combination of fine cells, high dislocation density, and solid solution strengthening gives as-built LPBF stainless steels and nickel alloys yield strengths that frequently exceed wrought values while retaining useful ductility. Titanium alloys with $\alpha'$ martensite have high strength but reduced ductility.

**Hall-Petch relation for cells.** Cell boundaries are low-angle and less effective than grain boundaries, but they still contribute. A cell-size Hall-Petch form is sometimes used:

$$\sigma_y = \sigma_0 + k_c \lambda^{-1/2}$$

where $\lambda$ is cell spacing and $k_c$ is a fitted constant. [Unverified: the validity of a single $k_c$ across alloys is debated.]

**Corrosion and oxidation.** Fine, homogeneous microstructure can improve pitting resistance in 316L, but Mo and Cr segregation at cell walls and oxide inclusions can also affect passive film behavior. Reported results depend on the electrolyte and surface condition.

**Fatigue.** Fatigue life is dominated by defects (lack-of-fusion pores, surface roughness) rather than fine microstructure. Where defects are controlled, the fine structure can improve resistance to crack initiation.

**Solidification cracking.** Rapid solidification shortens solidification time, but steep thermal gradients and large freezing ranges cause cracking in alloys such as 7075, 2024, and some nickel superalloys. Kou's criterion identifies crack-prone alloys by the steepness of

$$\left|\frac{dT}{d\sqrt{f_s}}\right| \quad \text{as } \sqrt{f_s} \to 1$$

where $f_s$ is solid fraction.

### Modeling and Prediction

**Analytical thermal models.** The Rosenthal solution gives a first estimate of temperature field and cooling rate for a moving point source:

$$T - T_0 = \frac{\eta P}{2\pi k r} \exp\left[-\frac{V_s (r + \xi)}{2\alpha}\right]$$

where $\eta$ is absorptivity, $k$ thermal conductivity, $\alpha$ thermal diffusivity, $r$ distance from the source, and $\xi = x - V_s t$. It ignores latent heat, fluid flow, and variable properties, so it gives trends rather than accurate values.

**Numerical thermal-fluid simulation.** Finite element, finite volume, and lattice Boltzmann methods capture melt pool shape, Marangoni convection, and keyhole dynamics. They provide $G$ and $R$ histories for microstructure prediction.

**Microstructure models**

- **CALPHAD and Scheil:** Predict solidification paths, phase fractions, freezing ranges, and microsegregation. They can include back-diffusion and velocity-dependent partitioning.
- **Phase-field:** Resolves cell and dendrite morphology, solute trapping, and segregation at micrometer scale, but is computationally expensive.
- **Cellular automata:** Predict grain structure at part scale, using thermal histories from coupled models.
- **Molecular dynamics:** Provides kinetic coefficients for interface velocity and trapping at atomistic scale.

### Characterization

| Technique | Information |
| --- | --- |
| Scanning electron microscopy (SEM) after etching | Cell and melt pool morphology, cell spacing |
| Transmission electron microscopy (TEM, STEM-EDS) | Dislocation walls, nanoparticles, solute segregation at nanometer scale |
| Atom probe tomography (APT) | Three-dimensional solute distribution, cluster and precipitate composition |
| Electron backscatter diffraction (EBSD) | Grain structure, misorientation, kernel average misorientation as a proxy for stored strain |
| X-ray diffraction (XRD) | Phase identification, lattice parameter shifts from supersaturation, peak broadening from dislocation density |
| Synchrotron high-speed X-ray imaging and diffraction | In situ melt pool dynamics, phase transformation timing |
| Differential scanning calorimetry (DSC) | Precipitation and recrystallization onset temperatures |

**Dislocation density from XRD.** The modified Williamson-Hall relation links peak broadening $\beta$ to microstrain and crystallite size, and dislocation density can be estimated from the microstrain $\varepsilon$:

$$\rho \approx \frac{2\sqrt{3}\,\varepsilon}{D_c\, b}$$

where $D_c$ is crystallite size and $b$ is the Burgers vector. This is a rough estimate that depends on the fitting assumptions.

**Cell spacing measurement.** Use the linear intercept method on SEM images taken on planes parallel and perpendicular to the build direction. Report mean and standard deviation, and note the location within the melt pool, because spacing varies between pool center and pool boundary.

### Worked Example

**Example**

Estimate the cell spacing and a supersaturation check for LPBF of an Al-Si alloy under assumed conditions (illustrative values, not measured data).

Assume $G = 4 \times 10^6$ K/m and $R = 0.4$ m/s.

**Step 1: cooling rate**

$$\dot{T} = G R = 1.6 \times 10^6 \text{ K/s}$$

**Step 2: cell spacing.** Assume a calibrated fit $\lambda = A \dot{T}^{-1/3}$ with $A = 60$ µm·(K/s)$^{1/3}$ (assumed):

$$\lambda = 60 \times (1.6 \times 10^6)^{-1/3} = \frac{60}{117} \approx 0.51 \text{ µm}$$

[Inference: $A$ is alloy-specific and must be calibrated against measured spacing.]

**Step 3: velocity-dependent partitioning.** Take $k_e = 0.13$ (Si in Al, illustrative) and $V_D = 5$ m/s (assumed):

$$k(V) = \frac{0.13 + 0.4/5}{1 + 0.4/5} = \frac{0.13 + 0.08}{1.08} \approx 0.19$$

Partitioning rises from 0.13 toward unity but remains far from complete trapping.

**Step 4: planar stability check.** Assume $\Delta T_0 = 30$ K and $D_L = 3 \times 10^{-9}$ m²/s:

$$\frac{\Delta T_0}{D_L} = 1 \times 10^{10} \text{ K·s/m}^2, \qquad \frac{G}{R} = 1 \times 10^7 \text{ K·s/m}^2$$

Since $G/R$ is well below the threshold, the front is not planar and growth is cellular.

**Step 5: absolute stability.** With $\Gamma = 10^{-7}$ K·m and $k_e = 0.13$:

$$V_a = \frac{D_L \Delta T_0}{k_e \Gamma} = \frac{3 \times 10^{-9} \times 30}{0.13 \times 10^{-7}} \approx 6.9 \text{ m/s}$$

Since $R = 0.4$ m/s is below $V_a$, the interface does not restabilize to a planar front.

**Output**

- Cooling rate: about $1.6 \times 10^6$ K/s.
- Cell spacing: about 0.5 µm (assumed calibration).
- Effective partition coefficient: about 0.19, meaning partial solute trapping.
- Morphology: cellular, with a fine Si-rich network between Al cells.

**Conclusion**

Rapid solidification in AM pushes metals far from equilibrium. Cooling rates of $10^5$ to $10^7$ K/s refine cells and dendrites by one to two orders of magnitude relative to casting, extend solid solubility through velocity-dependent partitioning, and stabilize metastable phases such as martensite and supersaturated solid solutions. Cyclic reheating from later layers then modifies this starting structure through tempering, precipitation, and recovery. Linking process parameters to local $G$ and $R$, and then to cell spacing, segregation, and phase content, is the basis for predicting as-built properties and for designing heat treatments that exploit the supersaturated state.

**Related Topics**

- Grain growth, texture, and columnar-to-equiaxed transition
- Solidification cracking and liquation cracking mechanisms
- Residual stress and distortion in AM parts
- Heat treatment and hot isostatic pressing of AM alloys
- Alloy design for AM (crack-resistant and nanoparticle-inoculated compositions)
- CALPHAD and Scheil modeling of solidification paths
- Phase-field simulation of dendrite and cell growth
- In situ synchrotron characterization of melt pool solidification
- Additively manufactured metallic glasses and high-entropy alloys