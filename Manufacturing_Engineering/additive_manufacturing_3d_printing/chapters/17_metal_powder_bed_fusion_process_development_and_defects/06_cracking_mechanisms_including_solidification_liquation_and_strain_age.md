## Cracking Mechanisms Including Solidification, Liquation and Strain Age


### Overview

In Laser Powder Bed Fusion of metals (PBF-LB/M, also called Selective Laser Melting), cracking is a defect class in which the material separates along grain boundaries or interdendritic regions during or after the build. Cracks are planar, sharp, and often oriented along the build direction, so they are among the most damaging defects for tensile strength, ductility, and fatigue life. In some alloys, cracking is severe enough that the alloy is described as "unprocessable" or "non-weldable" by conventional PBF-LB/M.

PBF-LB/M creates conditions that favour cracking:

- **Very high cooling rates**, commonly cited on the order of $10^5$ to $10^7$ K/s, which produce steep thermal gradients and large solidification shrinkage strains within very small melt pools.
- **Large thermal gradients and repeated thermal cycling**, since each new layer reheats several previous layers.
- **Constrained shrinkage**, because each track solidifies against already solid material and the build plate.
- **Columnar grain growth** across layers by epitaxy, which produces long, continuous, crack-susceptible grain boundaries aligned with the build direction.

Four cracking families are discussed in the PBF-LB/M literature and are treated here:

1. **Solidification cracking** (hot tearing), occurring in the mushy zone during the last stages of solidification.
2. **Liquation cracking**, occurring in the partially melted zone and in reheated, previously solidified material, where grain-boundary or interdendritic films re-melt.
3. **Strain-age cracking** (also called reheat or post-weld heat-treatment cracking), occurring in precipitation-hardening alloys during post-build heat treatment.
4. **Ductility-dip cracking** and **cold (residual stress) cracking**, treated more briefly as related mechanisms.

Two refreshers are used throughout:

- **Mushy zone:** The region between the liquidus and solidus temperatures in which solid dendrites and interdendritic liquid coexist. Its width in temperature is the **freezing range** $\Delta T_f = T_L - T_S$.
- **Residual stress:** Self-equilibrating stress that remains after non-uniform thermal strain and plastic deformation, produced by the steep thermal gradients of the process.

### Cracking Families at a Glance

| Feature | Solidification cracking | Liquation cracking | Strain-age cracking | Ductility-dip cracking |
| --- | --- | --- | --- | --- |
| Timing | During solidification of the pool | During reheating of earlier tracks and layers | During post-build heat treatment (ageing or stress relief) | In the solid state at intermediate temperature, during build or heat treatment |
| Location | Interdendritic and grain boundary regions within or at the edge of the melt pool; often along the build direction | Heat-affected zone, partially melted zone, and remelted layer boundaries | Grain boundaries in the heat-affected or as-built material | High-angle grain boundaries |
| Driving mechanism | Thermal contraction strain exceeds the capacity of residual liquid films to accommodate it | Grain-boundary films re-melt while tensile strain is present | Precipitation hardening reduces intragranular ductility, so relaxation strain concentrates at grain boundaries | Grain-boundary sliding and carbide or segregation effects; low grain-boundary ductility |
| Typical alloys | High-strength Al alloys (for example 6xxx, 7xxx, 2xxx series), some Ni superalloys (for example CM247LC, IN738LC), some Ni-Al, Ni-Ti, and refractory alloys | Ni superalloys (for example IN718 variants, IN939), some steels | $\gamma'$-strengthened Ni superalloys (for example Rene 80, IN738LC, CM247LC) | Some Ni-Cr-Fe alloys and austenitic alloys [Inference] |
| Key sensitivity | Freezing range, solute segregation, liquid film wetting, grain structure | Low-melting phases or segregates at grain boundaries | $\gamma'$ fraction and kinetics, heating rate, residual stress level | Temperature range, grain boundary character, strain rate |
| Dominant remedies | Composition modification, grain refinement, process and thermal control | Reduce segregation or minor-element content, lower heat input | Aging schedule, residual stress relief before ageing, HIP, composition | Alloy and microstructure control |

### Fundamentals: Why Thermal History Drives Cracking

#### Solidification interval and shrinkage

As a pool solidifies, solid dendrites form and the remaining liquid becomes enriched in solute. Volumetric solidification shrinkage and thermal contraction of the solid generate tensile strains. Near the end of solidification, liquid is confined to thin films between grains. If the strain cannot be accommodated by feeding of liquid or by deformation of the solid skeleton, a crack nucleates in the film.

The **solidification strain rate** is approximately the product of the thermal contraction coefficient $\beta$ and the cooling rate $\dot T$:

$$\dot\varepsilon \approx \beta\,\dot T$$

For $\beta \approx 1.5\times10^{-5}\ \text{K}^{-1}$ (a typical linear coefficient for metals) and $\dot T \approx 10^{6}\ \text{K/s}$, $\dot\varepsilon \approx 15\ \text{s}^{-1}$, which is very large compared with conventional casting or welding strain rates [Inference: order-of-magnitude estimate with approximate property values, and the effective rate on the constrained mushy zone depends on constraint and geometry].

#### Thermal gradient $G$ and solidification rate $R$

The combination of gradient $G$ and solidification front velocity $R$ governs the grain morphology and cooling rate:

$$\dot T = G\,R$$

The ratio $G/R$ controls the solid–liquid interface morphology (planar, cellular, columnar dendritic, equiaxed dendritic), while the product $G\,R$ sets the scale of the microstructure. In PBF-LB/M the ratio $G/R$ is high at the pool bottom and decreases toward the top and centre of the pool, where the front accelerates and equiaxed grains can nucleate under suitable conditions [Inference: pool-position dependence follows standard solidification theory and varies with alloy and parameters].

#### Epitaxial growth and columnar grains

New grains nucleate epitaxially on grains of the previous layer, leading to long columnar grains parallel to the build direction. Long, continuous, high-angle grain boundaries aligned with the build direction provide easy paths for liquid film spreading and crack propagation. A scan strategy that rotates between layers redistributes grain orientations but does not by itself remove columnar grains.

### Solidification Cracking

#### Mechanism

Solidification cracking occurs in the last stages of solidification, when the liquid fraction is low and continuous thin films of liquid separate grains. The sequence can be summarized in stages (Rappaz, Drezet, and Gremaud, 1999):

1. **Stage 1:** Dendrites grow freely in a liquid. Strain is easily accommodated by liquid flow.
2. **Stage 2:** Dendrites impinge and form a skeleton, but liquid still permeates freely. Strain is accommodated by liquid feeding.
3. **Stage 3:** Liquid flow is restricted in narrow interdendritic channels. Feeding becomes difficult, and a pressure drop forms.
4. **Stage 4:** Isolated liquid films remain between nearly coalesced grains. Tensile strain here can pull the films apart, nucleating a crack. Cracking can also be driven by cavitation or pore formation from insufficient feeding.

The **Rappaz–Drezet–Gremaud (RDG) criterion** expresses the competition between strain-rate-driven liquid demand and the available pressure drop for feeding. The maximum pressure drop across the mushy zone is

$$\Delta p_{\max} = \frac{180\,\mu\,(1+\beta_s)}{\lambda_2^{2}\,G}\left[\frac{\dot\varepsilon_{\perp}\,A(t)}{1+\beta_s}\,\!+\,v_T\,B(t)\right]$$

with $\mu$ the liquid viscosity, $\beta_s$ the solidification shrinkage factor, $\lambda_2$ the secondary dendrite arm spacing, $G$ the thermal gradient, $\dot\varepsilon_\perp$ the strain rate perpendicular to the dendrite growth direction, $v_T$ the isotherm velocity, and $A(t)$ and $B(t)$ functions of the solid-fraction evolution along the mushy zone. A crack nucleates if $\Delta p_{\max}$ exceeds a cavitation pressure $\Delta p_c$. Because the exact functional forms of $A(t)$ and $B(t)$ and the choice of $\Delta p_c$ depend on the source, the equation is shown here to indicate scaling only [Unverified: confirm the exact form and definitions in the original paper before applying quantitatively].

The scaling in the RDG criterion implies that susceptibility **increases** with:

- Higher strain rate $\dot\varepsilon$.
- Wider freezing range (longer time in stage 3 and 4).
- Higher viscosity and shrinkage factor.
- Coarser dendrite arm spacing $\lambda_2$ (smaller $\lambda_2^{-2}$ pre-factor means lower permeability resistance is not the issue here, rather a coarse structure reduces feeding resistance. The net dependence is $\propto \lambda_2^{-2}$ in the pressure drop, which means that **finer** microstructure from rapid cooling increases the pressure drop for a given strain rate) [Inference: PBF-LB/M's very fine microstructure increases the feeding resistance, so the high cooling rate acts in both directions].

#### Susceptibility indices

Several simpler indices are used to rank alloys for solidification cracking:

- **Freezing range:** $\Delta T_f = T_L - T_S$. A wide range is generally unfavourable.
- **Kou's crack susceptibility index (CSI):** the maximum absolute slope of the temperature–$\sqrt{f_s}$ curve near the end of solidification:

$$\text{CSI} = \max\left|\frac{dT}{d\sqrt{f_s}}\right| \quad (f_s \to 1)$$

where $f_s$ is the solid fraction. A steeper slope near $f_s \to 1$ means that the last liquid persists for a longer temperature interval, and the alloy is more susceptible (Kou, 2015) [Unverified: confirm the exact definition and range of $f_s$ used in the source].

- **Scheil solidification curves** are used to compute $T(f_s)$ and, from that, CSI. Scheil assumes no diffusion in the solid and complete mixing in the liquid, so it overestimates segregation for the very high cooling rates of PBF-LB/M, where solute trapping and partial back-diffusion modify the real behaviour [Inference].
- **Crack-susceptibility versus composition curves ("lambda curves")** for binary alloys show maximum susceptibility at intermediate solute content (for Al-Cu and Al-Si, the maxima lie at low solute levels, while eutectic compositions with much liquid to heal cracks show low susceptibility). This is why Al-Si alloys such as AlSi10Mg are readily printable while 6061 and 7075 crack.

#### Alloy-specific behaviour

- **Aluminium alloys:** High-strength alloys (6061, 7075, 2024) have wide freezing ranges and little eutectic liquid to backfill, and they crack along columnar grain boundaries in PBF-LB/M. Near-eutectic Al-Si (AlSi10Mg, AlSi12) has a narrow freezing range and abundant eutectic liquid, which heals cracks. Printable high-strength variants are produced by adding grain-refining nucleants, such as Zr, Sc, or Ti-B-type additions or ceramic nanoparticles (Martin et al., 2017), which promote fine equiaxed grains and reduce susceptibility. A well-known example is the use of Zr-functionalized 7075 powder, where Al3Zr nucleates equiaxed grains [Unverified: confirm details and alloy composition in the cited work].
- **Nickel superalloys:** Alloys with high Al+Ti contents and high $\gamma'$ fractions (IN738LC, CM247LC, Rene 80) are crack-prone, while IN718 and IN625 with lower $\gamma'$ content and slower precipitation kinetics are more processable. In many Ni alloys, solidification cracking is linked to low-melting eutectic films ($\gamma/\text{Laves}$, $\gamma/\text{carbide}$) and to grain-boundary character (Carter et al., 2014; Tomus et al., 2013; Cloots et al., 2016) [Unverified: confirm which phases and mechanisms each study reports].
- **Steels and other alloys:** Impurities such as sulphur and phosphorus promote solidification cracking in steels through low-melting films [Inference: consistent with welding literature; relevance depends on powder composition]. High-carbon tool steels and some stainless grades can crack through a combination of solidification and residual stress [Inference].
- **Refractory and intermetallic alloys:** Tungsten and some Ti–Al intermetallics crack mainly through brittleness and residual stress rather than liquid films [Inference].

#### Morphology and identification

- Cracks appear along **interdendritic or grain boundary paths**, often jagged and following the columnar boundaries parallel to the build direction.
- Fracture surfaces from solidification cracks show a **dendritic, "rounded" morphology** with the shape of dendrite tips, because the crack opened in the presence of liquid. Re-solidified liquid may smooth the surface.
- Often located at melt pool boundaries and at the centre of the pool track.
- Observed in cross-section by metallography and scanning electron microscopy (SEM) and by CT for larger crack networks. Electron backscatter diffraction (EBSD) is used to identify high-angle grain boundary involvement.

#### Mitigation

**Composition and powder:**

- Modify the alloy to narrow the freezing range or add eutectic-forming elements that can backfill cracks (for example Si in Al alloys).
- Add **grain refiners and nucleants** (Zr, Sc, Ti, TiB2, Ta, or nanoparticles) to promote equiaxed grains and break up columnar grains. Nucleant selection depends on lattice-mismatch compatibility with the matrix [Inference].
- Control impurities: sulphur, phosphorus, boron, silicon, and zirconium in Ni alloys affect liquid films, and minor-element limits are tight in processable variants [Unverified: element limits depend on the alloy and source].
- Use **optimized chemistry versions** of conventional alloys (for example "AM-modified" 6xxx or Ni compositions).

**Process and thermal control:**

- Increase **preheat** (build plate or bed temperature) to reduce thermal gradients and cooling rates, subject to powder sintering and oxidation limits.
- Reduce **laser energy per unit length** or modify beam shape to reduce pool depth and gradient.
- Use **scan strategies** that decrease thermal contraction strain, such as island scanning with distributed exposure order, shorter vectors, and interlayer rotation.
- **Remelt strategies** can refine grains or heal cracks in some alloys but may also add heat and cause further cracking [Inference: results are alloy-specific].
- **Beam shaping and dual-beam strategies** (for example ring beams, or a second laser providing preheating or post-heating) modify the thermal field and reduce cracking in research reports [Unverified: confirm in specific studies].

**Post-process:**

- **Hot isostatic pressing (HIP)** closes internal cracks that are not connected to the surface. Surface-connected cracks do not close, and the cracked grain boundaries may retain oxide films that prevent bonding [Inference: effectiveness depends on crack connectivity and oxide].

### Liquation Cracking

#### Mechanism

Liquation cracking occurs in the solid-state heat-affected zone (HAZ), including the **partially melted zone (PMZ)** adjacent to the fusion line, and in previously deposited layers that are reheated by later passes. Grain boundaries contain low-melting constituents, such as solute-enriched segregation, eutectic microconstituents, carbides, borides, and Laves phase. When the local temperature exceeds the melting temperature of these constituents (while the bulk remains solid), a thin liquid film forms along grain boundaries. Tensile strain from thermal contraction during cooling then opens the film.

The sequence is:

1. A new track reheats the previously solidified material.
2. Low-melting boundary constituents or segregated regions **constitutionally liquate**. Constitutional liquation occurs when a solute-rich particle (for example a carbide or $\gamma'$) dissolves during rapid heating and its dissolution front creates a local composition that lies in the liquid range at the existing temperature (Pepe and Savage, 1967) [Unverified: confirm in source].
3. The liquid wets and spreads along the grain boundary, which has low cohesion.
4. Cooling-induced contraction applies tensile strain across the film, and the boundary separates.

**Key differences from solidification cracking:**

| Aspect | Solidification cracking | Liquation cracking |
| --- | --- | --- |
| Origin of liquid | Remaining liquid from the pool | Re-melting of boundary constituents in solid material |
| Location | Within the melt pool and fusion boundary | HAZ, PMZ, and reheated earlier layers |
| Strain source | Solidification and contraction of the same pool | Contraction of the reheated zone and constraint by cold surroundings |
| Alloy factors | Freezing range, last-liquid composition | Low-melting segregates and phases, grain-boundary chemistry |

In multilayer PBF-LB/M, the **repeated reheating** means that every layer's material is a "HAZ" for several subsequent layers. Liquation cracks can therefore appear far below the top surface, at the same grain boundaries repeatedly stressed by thermal cycling [Inference].

#### Contributing factors

- **Grain boundary segregation** of solutes (B, Zr, C, Si, S, P, Nb in Ni alloys) lowers the local melting temperature.
- **Low-melting phases:** Laves phase in IN718, borides, carbides, and eutectic $\gamma/\gamma'$ in Ni superalloys, or Al-Cu-based eutectics in Al alloys (Cloots et al., 2016; Carter et al., 2014) [Unverified: confirm the phases implicated in each study].
- **High-angle grain boundaries** are more susceptible than low-angle boundaries, which are more cohesive and have less segregation (Carter et al., 2014) [Unverified: confirm in source].
- **Heat input and time above the liquation temperature:** higher heat input increases the PMZ width and the duration of liquid existence.
- **Constraint and strain:** high restraint and residual stresses increase the opening force on the liquid film.
- **Boron, zirconium, and hafnium additions** used for creep strength in cast superalloys are often the cause of liquation susceptibility in AM [Inference].

#### Morphology and identification

- Cracks follow high-angle grain boundaries, often with thin, continuous films or surface evidence of re-solidified liquid.
- Cracks may originate at the fusion boundary or at melt pool edges and extend into the previous layer.
- Fractography shows smooth, rounded surfaces with a liquid-film signature, and chemical mapping (energy-dispersive X-ray spectroscopy) shows enrichment in the segregated element along the crack path.

#### Mitigation

- Reduce the content of minor elements that depress local melting, with a modified alloy specification [Inference: effectiveness depends on alloy].
- Lower the energy input and use high speeds to limit the PMZ width and time above liquation temperature.
- Use preheating to reduce thermal gradients and contraction stress.
- Reduce segregation through finer cell structures (faster cooling), or by adjusting chemistry.
- Optimize scan strategy and part orientation to reduce stress accumulation in critical regions.
- Apply HIP where cracks are internal and not oxidized.

### Strain-Age Cracking

#### Mechanism

Strain-age cracking is a **solid-state** mechanism observed in precipitation-hardened alloys, particularly $\gamma'$-strengthened nickel superalloys (high Al + Ti content). It occurs during post-build **heat treatment** (stress relief, solution, or ageing), not during the build itself, although the as-built residual stress and microstructure set the stage.

The sequence is:

1. The as-built part has high residual stress and a supersaturated matrix with little or no coarse $\gamma'$.
2. During heating through the ageing range (about 650 to 900 °C for many Ni superalloys [Unverified: exact range depends on alloy and $\gamma'$ solvus]), $\gamma'$ precipitates rapidly within the grains, hardening and strengthening the grain interiors.
3. At the same time, the residual stresses relax by creep or plastic flow. The relaxation strain must be accommodated by deformation, but the hardened grain interior is now **stiff and less ductile**, so the strain concentrates in the softer or precipitate-free **grain boundary regions**.
4. Grain-boundary ductility is exhausted, and intergranular cracks form (Chen and Chaturvedi, 2007; Cloots et al., 2016) [Unverified: confirm in source].

**Competing kinetics:** Cracking depends on a race between stress relaxation and precipitation hardening. If precipitation is **slow** (for example IN718, where the $\gamma''$ phase is sluggish) the stress can relax before the matrix hardens, and cracking is avoided. If precipitation is **fast** (high Al + Ti alloys), the matrix hardens before stress relaxes, and cracking occurs. A schematic susceptibility indicator uses the combined Al and Ti content, and a boundary is often drawn on a diagram of Al versus Ti (weight or atomic percent) separating weldable alloys from non-weldable ones (Prager and Shira, 1968; Henderson et al., 2004) [Unverified: confirm the coordinates of the boundary line and whether the plot uses weight or atomic percent].

#### Contributing factors

- **High $\gamma'$-forming content** (Al + Ti, and also Nb and Ta for $\gamma''$ and $\delta$) and fast precipitation kinetics.
- **High residual stress** at the start of heat treatment.
- **Slow heating rate** through the ageing range, which gives time for $\gamma'$ to precipitate before stress relaxation (a faster ramp through the critical range is used in conventional welding practice) [Unverified: effectiveness for AM parts depends on geometry and alloy].
- **Grain boundary condition:** carbide films and a precipitate-free zone along the boundary reduce local ductility.
- **Part geometry:** thick sections and sharp corners retain stress and constrain relaxation.
- **Pre-existing micro-cracks** (from solidification or liquation) that propagate during heat treatment. The distinction between as-built cracks that grow and new strain-age cracks is hard to establish without examination before and after heat treatment [Inference].

#### Morphology and identification

- Intergranular cracks that appear **after** heat treatment, in parts that were free of the crack in the as-built condition (confirmed by pre- and post-heat-treatment CT or metallography).
- Cracks follow grain boundaries and the fracture surface typically shows an intergranular, relatively brittle appearance without a liquid-film signature.
- Often associated with grain boundary carbides and a locally depleted zone.

#### Mitigation

- **Stress relief before ageing** at a temperature below the rapid $\gamma'$ precipitation range or with a controlled ramp so that residual stress is reduced before the matrix hardens. Where $\gamma'$ precipitates in the stress-relief range, a heat treatment ramp that avoids dwell in that range is used [Inference: the effective schedule depends on the alloy and must be determined by trial].
- **Rapid heating** through the critical precipitation temperature range to a higher temperature at which stress relaxation is fast, as in conventional practice [Unverified: not universally effective in AM parts].
- **Overaged or solution heat treatments first** (dissolving as-built features and relaxing stress), followed by ageing.
- **HIP** as a combined stress relief and densification step, performed above the $\gamma'$ solvus or within a controlled schedule. HIP applies pressure that can suppress crack opening.
- **Alloy modification:** lower the Al + Ti content, or use alloys with sluggish precipitation kinetics.
- **Build-stage stress reduction:** preheating, scan strategy changes, and support design that reduce residual stress.
- Keep the part attached to the build plate during the stress-relief heat treatment, to limit distortion while stresses relax [Inference: standard industrial practice for several alloys].

### Related Mechanisms

#### Ductility-dip cracking (DDC)

DDC occurs in the solid state at intermediate temperatures (for example about 0.5 to 0.8 of the melting temperature on an absolute scale [Unverified: range varies by source]) where the ductility of some fcc alloys drops sharply. The mechanism is linked to **grain-boundary sliding** and strain localization at high-angle boundaries, with precipitates and segregation affecting the susceptibility. Cracks are intergranular and relatively smooth, occurring in the reheated, previously solidified material [Inference: relevance to PBF-LB/M is reported mainly by analogy with welding of Ni–Cr–Fe alloys].

#### Residual stress (cold) cracking

When residual stress exceeds the material strength at low temperature, cracking can occur on cooling or after removal from the plate. This is typical for **brittle** materials (tungsten, some tool steels, intermetallics, and high-hardness alloys) and for geometries with large cross-sectional changes. The failure may be transgranular or intergranular. Preheating, stress-relief heat treatments before removal, and support strategies reduce the risk.

#### Delamination and layer separation

Residual stress can separate layers or lift the part from the supports or build plate. It is related to cracking but occurs at layer interfaces, and is controlled by residual stress management and fusion quality.

### Process Influence on Cracking

| Parameter or factor | Effect on cracking susceptibility | Comment |
| --- | --- | --- |
| Laser power and speed | Higher energy input increases pool size and PMZ, and affects thermal gradient | Cracking often minimized within a narrow process window, with density and cracking optima that do not coincide [Inference] |
| Hatch spacing and layer thickness | Affect overlap, remelting, and thermal cycling | Larger remelt depth can repeatedly stress boundaries |
| Scan strategy | Vector length and rotation affect residual stress and grain structure | Island strategies and rotation commonly reduce stress; effect on cracking is alloy-dependent |
| Preheat temperature | Reduces gradient and cooling rate | Typical systems can preheat to a few hundred °C; specialized systems higher [Unverified: capability varies by machine] |
| Spot size and beam shape | Alters gradient and pool shape | Ring or shaped beams used in research to reduce gradients [Unverified] |
| Powder chemistry | Controls freezing range, segregation, and liquid films | Minor elements and impurities have large effects |
| Part geometry | Thick sections, sharp corners, and large overhangs concentrate stress | Design changes (fillets, ribs) reduce cracking |
| Build orientation | Alters stress state relative to columnar grains | Cracks propagate along the build direction, so loading and orientation matter for properties |
| Atmosphere | Oxygen increases oxide films at grain boundaries | Oxide films hinder healing during HIP |

### Solidification-Cracking Susceptibility Map (SVG)

The schematic below shows the typical dependence of binary-alloy crack susceptibility on solute content. Susceptibility rises with solute content to a maximum at a low solute fraction and falls as the eutectic liquid fraction becomes sufficient to heal cracks.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-label="(svg_diagram) Crack susceptibility versus solute content, schematic">
<title>(svg_diagram) Crack Susceptibility vs Solute Content (schematic)</title>
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">(svg_diagram) Crack Susceptibility vs Solute Content (schematic)</text>
<line x1="70" y1="320" x2="600" y2="320" stroke="#222222" stroke-width="1.5" />
<line x1="70" y1="50" x2="70" y2="320" stroke="#222222" stroke-width="1.5" />
<path d="M70,310 C120,300 150,150 190,80 C230,62 270,100 330,190 C400,270 470,298 560,306" fill="none" stroke="#a63a3a" stroke-width="2.5" />
<line x1="190" y1="80" x2="190" y2="320" stroke="#555555" stroke-width="1.2" stroke-dasharray="4,3" />
<line x1="560" y1="50" x2="560" y2="320" stroke="#555555" stroke-width="1.2" stroke-dasharray="4,3" />
<g font-family="sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="190" y="340">Peak susceptibility</text>
<text x="560" y="340">Eutectic composition</text>
<text x="120" y="296" font-size="11">Pure metal</text>
<text x="330" y="150" font-size="11">Wide freezing range, little liquid to heal</text>
<text x="470" y="290" font-size="11">Abundant eutectic liquid heals cracks</text>
</g>
<text x="335" y="372" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Solute content (increasing to the right)</text>
<text x="24" y="185" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111" transform="rotate(-90 24 185)">Solidification crack susceptibility</text>
<text x="335" y="392" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Qualitative; peak position and magnitude depend on the alloy system and cooling rate.</text>
</svg>

### Cracking Stages in the Mushy Zone (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" role="img" aria-label="(svg_diagram) Mushy zone and crack nucleation, schematic">
<title>(svg_diagram) Mushy Zone and Crack Nucleation (schematic)</title>
<rect width="700" height="300" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">(svg_diagram) Mushy Zone and Crack Nucleation (schematic)</text>
<rect x="30" y="50" width="130" height="190" fill="#f6d5d5" />
<rect x="160" y="50" width="200" height="190" fill="#f7e3b8" />
<rect x="360" y="50" width="130" height="190" fill="#d9e4f2" />
<rect x="490" y="50" width="180" height="190" fill="#c9ced6" />
<g font-family="sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="95" y="72" font-weight="bold">Liquid</text>
<text x="260" y="72" font-weight="bold">Mushy zone: dendrites and liquid</text>
<text x="425" y="72" font-weight="bold">Last liquid films</text>
<text x="580" y="72" font-weight="bold">Solid</text>
</g>
<g stroke="#1f4e9c" stroke-width="2" fill="none">
<path d="M170,230 L190,150 L215,120 M190,150 L225,160 M215,230 L235,140 L262,108 M235,140 L275,150 M262,230 L282,150 L310,118 M282,150 L322,160" />
<path d="M370,230 L388,170 M400,230 L415,165 M430,230 L446,172 M460,230 L474,168" stroke-width="1.6" />
</g>
<g stroke="#a63a3a" stroke-width="2.5" fill="none">
<path d="M395,170 L395,120 L405,100 L400,82" />
</g>
<text x="440" y="108" font-family="sans-serif" font-size="11" fill="#a63a3a">crack opens in liquid film</text>
<line x1="95" y1="262" x2="580" y2="262" stroke="#111111" stroke-width="1.5" />
<polygon points="580,262 570,257 570,267" fill="#111111" />
<text x="338" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Solidification direction; tensile strain acts across the last liquid films</text>
</svg>

### Mechanism Decision Flow (Mermaid)

```mermaid
flowchart TD
    OBS["Crack observed"] --> WHEN{"When did the crack appear?"}
    WHEN -->|"during build, within or at edge of pool"| FS["Check fracture surface and path"]
    WHEN -->|"during build, in reheated lower layers or HAZ"| LQ["Liquation cracking candidate"]
    WHEN -->|"after post-build heat treatment only"| SA["Strain-age cracking candidate"]
    WHEN -->|"on cooling or after plate removal"| CC["Residual stress or cold cracking candidate"]
    FS --> DEN{"Dendritic, rounded surface along interdendritic paths?"}
    DEN -->|"yes"| SC["Solidification cracking"]
    DEN -->|"no, intergranular and smooth"| DDC["Check ductility-dip or liquation"]
    LQ --> SEG{"Segregation or low-melting phase on boundary?"}
    SEG -->|"yes"| LQC["Liquation cracking confirmed by EDS and EBSD"]
    SA --> GP{"Alloy has high gamma-prime fraction and as-built part was crack-free?"}
    GP -->|"yes"| SAC["Strain-age cracking: review stress relief and ageing ramp"]
    GP -->|"no"| PRE["Pre-existing cracks may have grown"]
```

### Process–Mechanism Interaction Diagram (Mermaid)

```mermaid
flowchart LR
    PROC["Process: P, v, h, t, scan strategy, preheat"] --> TH["Thermal history: G, R, cooling rate, cycling"]
    ALLOY["Alloy: freezing range, segregation, gamma-prime fraction"] --> MICRO["Microstructure: columnar grains, boundaries, segregation"]
    TH --> MICRO
    TH --> RS["Residual stress and strain"]
    MICRO --> SOL["Solidification cracking"]
    RS --> SOL
    MICRO --> LIQ["Liquation cracking"]
    RS --> LIQ
    MICRO --> HT["Post-build heat treatment"]
    RS --> HT
    HT --> SAC["Strain-age cracking"]
    SOL --> PROP["Reduced strength, ductility, fatigue life"]
    LIQ --> PROP
    SAC --> PROP
```

### Quantitative Screening Example

Two simple screening tools are used for first-pass assessment: a Kou-type susceptibility index from a Scheil-type solidification curve, and the Al + Ti content for $\gamma'$-strengthened alloys. The script below implements a simplified Scheil calculation for a binary alloy with a linear liquidus and a constant partition coefficient.

For a binary alloy of nominal solute content $C_0$, Scheil solidification gives

$$f_s = 1 - \left(\frac{T_m - T}{T_m - T_L}\right)^{\frac{1}{k-1}} \quad\text{(linear liquidus form)}$$

with $T_m$ the melting point of the pure solvent, $T_L$ the liquidus temperature at $C_0$, and $k$ the equilibrium partition coefficient. For the linear liquidus $T_L = T_m - |m_L|\,C_0$ with slope $m_L$, the liquid composition at temperature $T$ is $C_L = (T_m - T)/|m_L|$. The solid fraction then follows the Scheil relation $C_L = C_0\,(1-f_s)^{k-1}$. The script implements this directly. It stops at the eutectic temperature.

**Example:**

```python
import numpy as np

def scheil_curve(C0, Tm, mL, k, C_eut, n=4000):
    """Scheil solidification for a binary alloy with a linear liquidus.
    C0, C_eut in wt%; Tm in K; mL = |liquidus slope| in K/wt%.
    Returns arrays (fs, T) up to the eutectic composition."""
    fs = np.linspace(0.0, 0.999, n)
    CL = C0 * (1.0 - fs) ** (k - 1.0)      # liquid composition (wt%)
    T = Tm - mL * CL                        # liquidus temperature at that composition
    mask = CL <= C_eut                      # stop at the eutectic composition
    return fs[mask], T[mask]

def kou_csi(fs, T, lo=0.90, hi=0.99):
    """Maximum |dT/d(sqrt(fs))| over a late-stage solid-fraction window."""
    s = np.sqrt(fs)
    dTds = np.gradient(T, s)
    sel = (fs >= lo) & (fs <= hi)
    return float(np.max(np.abs(dTds[sel])))

def freezing_range(fs, T):
    return float(T[0] - T[-1])

# Illustrative binary Al-solute system (hypothetical numbers for demonstration)
Tm, mL, k, C_eut = 933.0, 6.0, 0.15, 30.0
print("C0(wt%)  freezing range (K)  CSI (K)")
for C0 in (0.5, 1.0, 2.0, 4.0, 8.0):
    fs, T = scheil_curve(C0, Tm, mL, k, C_eut)
    print(f"{C0:6.1f}  {freezing_range(fs, T):17.1f}  {kou_csi(fs, T):8.1f}")

# Strain-age screening: Al + Ti content (wt%) for gamma-prime strengthened alloys
alloys = {"Alloy A": (0.5, 0.9), "Alloy B": (3.4, 3.4), "Alloy C": (6.0, 1.0)}
print()
for name, (al, ti) in alloys.items():
    print(f"{name}: Al + Ti = {al + ti:.1f} wt% -> "
          f"{'higher strain-age risk' if al + ti > 4.0 else 'lower strain-age risk'}")
```

The Scheil model assumes no solid diffusion, complete liquid mixing, and a linear liquidus. The numbers above are hypothetical, so the printed values depend on the inputs. The screening line using Al + Ti > 4 wt% is only a coarse heuristic for weldability and is not a validated PBF-LB/M cut-off [Inference]. The Scheil model also does not capture the solute trapping and non-equilibrium partitioning that occur at very high solidification velocities.

### Diagnosis Workflow

1. **Establish when cracks form:** compare CT or metallography of as-built parts, parts after stress relief, and parts after full heat treatment. A crack that appears only after heat treatment points to strain-age cracking (or growth of pre-existing cracks).
2. **Characterize crack location and orientation:** note position relative to the melt pool boundary, the build direction, the plate, and scan-vector ends.
3. **Examine the fracture surface:** dendritic or liquid-film morphology indicates solidification or liquation cracking, whereas smooth intergranular surfaces without liquid features suggest solid-state mechanisms.
4. **Map grain structure and boundaries:** EBSD identifies columnar grain boundaries, their misorientation, and the share of high-angle boundaries along cracks.
5. **Map chemistry:** EDS or atom probe tomography identifies segregation and low-melting phases on boundaries.
6. **Check composition against the alloy specification:** minor elements and impurities in the powder lot.
7. **Compute screening indices:** freezing range and CSI from Scheil or CALPHAD calculations, and Al + Ti content, to rank alloy susceptibility.
8. **Test process variants:** vary energy density, scan strategy, preheat, and geometry, and quantify crack density by CT or metallographic crack-length per unit area.
9. **Test post-process variants:** stress relief temperature and ramp, HIP, and ageing schedule, with pre- and post-treatment inspection.
10. **Confirm with mechanical testing:** tension and fatigue tests in several orientations, because cracks aligned with the build direction have orientation-dependent effects.

### Summary of Mitigation Strategies by Mechanism

| Strategy | Solidification | Liquation | Strain-age |
| --- | --- | --- | --- |
| Alloy modification (narrower freezing range, nucleants, lower minor elements, lower Al + Ti) | Strong | Strong | Strong |
| Grain refinement toward equiaxed structure | Strong | Moderate [Inference] | Moderate [Inference] |
| Preheating | Strong | Strong | Moderate (reduces residual stress) |
| Lower energy input and heat accumulation | Moderate | Strong | Moderate |
| Scan strategy for stress reduction | Moderate | Moderate | Strong (reduces residual stress) |
| Stress relief before ageing | Not relevant | Not relevant | Strong |
| Controlled heating ramp | Not relevant | Not relevant | Strong [Inference: alloy-dependent] |
| HIP | Closes internal cracks | Closes internal cracks | Closes internal cracks; combined with schedule |
| Geometry design (fillets, thickness control) | Moderate | Moderate | Moderate |

**Key Points:**

- Cracking in PBF-LB/M results from high cooling rates, steep gradients, constrained shrinkage, repeated reheating, and long columnar grains along the build direction.
- **Solidification cracking** occurs in the last stages of solidification when thin liquid films between grains cannot accommodate tensile strain. Susceptibility rises with a wide freezing range, strong solute segregation, and columnar grains, and it is assessed with the freezing range, Kou's CSI, and the RDG criterion.
- **Liquation cracking** occurs in the HAZ and in reheated layers, where low-melting grain-boundary constituents re-melt and are pulled apart by contraction strain. It is linked to minor-element segregation, Laves and carbide phases, and high-angle boundaries.
- **Strain-age cracking** occurs during post-build heat treatment of $\gamma'$-strengthened alloys, when fast precipitation hardens the grain interiors before residual stress relaxes, forcing strain onto grain boundaries.
- Printable alloys are distinguished by narrow freezing ranges, abundant healing liquid (Al-Si), slow precipitation kinetics (IN718), or deliberate nucleant additions that produce equiaxed grains.
- Mitigation combines alloy modification, grain refinement, preheating, energy and scan-strategy control, geometry design, correct heat-treatment sequencing (stress relief before ageing), and HIP for internal cracks.
- Diagnosis relies on timing (as-built versus post-heat-treatment), fractography, EBSD, chemical mapping, CT, and thermodynamic screening.
- Screening indices are first-pass guides, and process windows and alloy suitability must be validated experimentally for each machine and powder lot.

**Conclusion:**

Cracking sets the boundary of which alloys can be processed by PBF-LB/M and under what conditions. Solidification and liquation cracking arise during the build from liquid films at grain boundaries under tensile strain, while strain-age cracking arises afterwards from the competition between precipitation hardening and stress relaxation in $\gamma'$-strengthened alloys. Because each mechanism has a distinct timing, location, fracture surface, and metallurgical cause, systematic diagnosis can identify which one is active and which remedy applies. Effective prevention combines composition control, grain structure control, thermal and strategy management, and carefully sequenced post-processing, verified by crack inspection before and after each stage.

**References (compiled from recall; confirm bibliographic details before citing) [Unverified]:**

- Pepe, J. J., & Savage, W. F. (1967). Effects of constitutional liquation in 18-Ni maraging steel weldments. *Welding Journal*.
- Prager, M., & Shira, C. S. (1968). Welding of precipitation-hardening nickel-base alloys. *Welding Research Council Bulletin*.
- Rappaz, M., Drezet, J.-M., & Gremaud, M. (1999). A new hot-tearing criterion. *Metallurgical and Materials Transactions A*.
- Henderson, M. B., Arrell, D., Larsson, R., Heobel, M., & Marchant, G. (2004). Nickel based superalloy welding practices for industrial gas turbine applications. *Science and Technology of Welding and Joining*.
- Chen, Y., & Chaturvedi, M. C. (2007). Strain-age cracking in nickel-base superalloys [confirm exact title and source].
- Tomus, D., Rometsch, P. A., Heilmaier, M., & Wu, X. (2013). Effect of minor alloying elements on crack-formation characteristics of Hastelloy-X manufactured by selective laser melting. *Additive Manufacturing*.
- Carter, L. N., Martin, C., Withers, P. J., & Attallah, M. M. (2014). The influence of the laser scan strategy on grain structure and cracking behaviour in SLM powder-bed fabricated nickel superalloy. *Journal of Alloys and Compounds*.
- Kou, S. (2015). A criterion for cracking during solidification. *Acta Materialia*.
- Cloots, M., Uggowitzer, P. J., & Wegener, K. (2016). Investigations on the microstructure and crack formation of IN738LC samples processed by selective laser melting using Gaussian and doughnut profiles. *Materials & Design*.
- Martin, J. H., Yahata, B. D., Hundley, J. M., Mayer, J. A., Schaedler, T. A., & Pollock, T. M. (2017). 3D printing of high-strength aluminium alloys. *Nature*.
- Mercelis, P., & Kruth, J.-P. (2006). Residual stresses in selective laser sintering and selective laser melting. *Rapid Prototyping Journal*.

**Related Topics:**

- Residual stress, distortion, and preheating in powder bed fusion
- Hot isostatic pressing and post-build heat treatment design
- Grain structure control: columnar-to-equiaxed transition and nucleant additions
- Printable high-strength aluminium alloy design
- Processability of $\gamma'$-strengthened nickel superalloys
- Scheil and CALPHAD-based susceptibility screening
- Crack characterization: CT, EBSD, fractography, and chemical mapping
- Scan strategies and beam shaping for thermal gradient control
- Ductility-dip cracking and high-temperature grain boundary behaviour
- Defect-tolerant design and fatigue implications of cracks
- In-situ monitoring for crack detection