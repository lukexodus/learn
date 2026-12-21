## Ceramic Cores and Molds for Casting


### Overview and Scope

Casting forms metal parts by pouring molten alloy into a cavity. Two ceramic elements define that cavity:

- **Mold (shell):** the outer cavity that gives the part its external geometry.
- **Core:** a ceramic body placed inside the cavity that forms internal features such as hollow passages, cooling channels, and undercuts. It must be removed after solidification, usually by chemical leaching or mechanical knock-out.

Additive manufacturing (AM) can produce cores, molds, or the sacrificial patterns used to make molds. The three industrially relevant families are:

| Route | Printed element | Typical casting process | Typical alloys |
| --- | --- | --- | --- |
| Ceramic core printing | Fine, high-temperature ceramic core | Investment casting | Nickel superalloys, Co alloys, Ti alloys |
| Sand mold and core printing | Bonded sand mold or core | Sand casting | Aluminum, iron, steel, copper alloys |
| Printed pattern or direct shell | Burnout pattern, or ceramic shell itself | Investment casting | Wide range |

The strongest driver is the aerospace and power-generation turbine blade. Its internal cooling passages are too intricate for conventional core tooling, which makes ceramic core AM a high-value application.

### Casting Fundamentals Relevant to Printed Ceramics

**Investment (lost-wax) casting.** A wax or polymer pattern, with any ceramic core inside it, is dipped repeatedly in ceramic slurry and stuccoed with coarse particles to build a shell. The pattern is melted out (dewax), the shell is fired, and metal is poured into the hot shell. After solidification the shell is knocked off and the core is leached out.

**Sand casting.** A pattern, or a directly printed mold, forms a cavity in bonded sand. Cores are separate sand bodies located by core prints. Binder jetting can print the entire mold package with no pattern at all.

**Plaster and gypsum casting.** Plaster-type molds are used for low-melting alloys, and printed pattern or mold variants exist. This route is niche compared with the other two.

**Functional demands on cores and molds**

- Dimensional accuracy and surface finish matched to the casting tolerance.
- Adequate room-temperature strength for handling and for wax injection pressure.
- Hot strength and creep resistance during preheat and pouring.
- Low reactivity with the molten alloy.
- Thermal shock resistance.
- Enough permeability for gas escape.
- Removability after casting.

### Why Use Additive Manufacturing

- **No hard tooling.** Conventional ceramic cores are injection or transfer molded into steel dies, and die manufacture and iteration take weeks to months.
- **Geometric freedom.** Serpentine channels, pin-fin arrays, thin trailing-edge slots, and lattice or turbulator features become feasible.
- **Fast design iteration.** Several core variants can be cast for testing.
- **Integration.** Core features, locating prints, and tie-bars can be consolidated into a single printed body.
- **Economics.** Low-volume and complex parts benefit most. High-volume simple cores often remain cheaper by molding.

### Material Systems

Typical (approximate, vendor- and formulation-dependent) properties:

| Material | CTE (approx.) | Strengths | Limitations | Typical use |
| --- | --- | --- | --- | --- |
| Fused silica (SiO₂) | ~0.5×10⁻⁶ /K | Very low thermal expansion, excellent thermal shock resistance, easy leaching in caustic | Devitrifies to cristobalite at high temperature, creep and sag, reacts with reactive alloys | Equiaxed and many directionally solidified blade cores |
| Silica with zircon or cristobalite additions | ~1–4×10⁻⁶ /K | Tuned creep resistance and shrinkage | Slightly harder to leach | Production core formulations |
| Alumina (Al₂O₃) | ~8×10⁻⁶ /K | High-temperature stability, good for long solidification times, less creep | Harder leaching, higher sintering temperature (about 1500–1650 °C), larger shrinkage | Single-crystal and demanding directional solidification |
| Yttria (Y₂O₃) | ~8–9×10⁻⁶ /K | Chemical inertness toward reactive alloys | Expensive, difficult to process and leach | Reactive alloys such as Ti-Al |
| Zirconia | ~10×10⁻⁶ /K | Low reactivity, high toughness | High expansion, thermal shock sensitivity | Specialty molds |
| Quartz or silica sand | Quartz has an α–β inversion near 573 °C | Cheap, widely available | Phase-inversion expansion causes cracking and veining | Sand molds and cores |
| Zircon, chromite, ceramic beads | Lower and more uniform | Low expansion, high refractoriness | Cost, density | Premium sand molds, steel casting |

**Binder systems**

- Photopolymer resin (acrylates) for vat photopolymerization.
- Furan, phenolic, or inorganic (silicate) binders for jetted sand.
- Colloidal silica for printed shells and shell-slurry systems.
- Polymer-coated sand for laser sintering.

### AM Process Routes

#### Vat Photopolymerization (SLA, DLP, Lithography-Based Ceramic Manufacturing)

This is the leading route for fine ceramic cores.

1. A slurry of ceramic powder (typically 40–60 vol% solids) in a photocurable monomer or oligomer with dispersant and photoinitiator is spread in thin layers.
2. UV or visible light cures each layer by a pattern projection or laser scan.
3. The resulting green body is a ceramic–polymer composite.

Resolution can reach tens of micrometers in-plane, with layer thicknesses commonly 25–100 µm. This captures thin trailing-edge slots and fine lattices, and it is the route associated with the established DLP turbine-core programs. Details vary by vendor and machine.

#### Binder Jetting

A print head deposits liquid binder onto a powder bed, layer by layer.

- **Sand molds and cores:** layer thickness roughly 0.2–0.4 mm, large build boxes, and no supports. Binder content is low (on the order of 1–2 wt%).
- **Fine ceramic powders:** possible, but powder packing, green strength, and resolution are limiting. Printed shells and cores of alumina or silica are studied and used in niche cases.
- **Direct Shell Production Casting** is a historic implementation in which the ceramic shell itself was printed by binder jetting of alumina with a colloidal silica binder.

#### Material Extrusion and Robocasting

Pastes or highly loaded inks are extruded through a nozzle. The equipment is low-cost and suits larger or coarser cores, but surface finish and resolution are poorer than vat photopolymerization.

#### Powder Bed Fusion

Laser sintering of resin-coated sand creates molds and cores without a separate jetted binder. The mold has lower resolution and rougher surfaces than jetted equivalents, but it tolerates thicker sections.

#### Printed Patterns for Shell Building

A sacrificial pattern is printed (burnout resin or printed wax) and then shelled conventionally.

- **Hollow lattice-style burnout patterns** collapse inward during burnout, because a solid polymer pattern would expand and crack the shell.
- **Low-ash resins** matter because residue left after burnout can cause inclusions.
- **Printed wax** integrates directly into existing wax-pattern workflows.

#### Integrated Core-and-Shell Concepts

Research and early industrial work print the core and the surrounding shell as one body. This removes core placement error and the need for assembly in a wax die. It is reported in the literature but is less mature than separate cores. [Inference: broad industrial adoption has not been established.]

### Process Chain

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 300" role="img">
<title>Printed Ceramic Core Process Chain (svg_diagram)</title>
<text x="460" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Printed Ceramic Core Process Chain (svg_diagram)</text>
<rect x="20" y="50" width="190" height="70" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="115" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">1. CAD + shrinkage</text>
<text x="115" y="100" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">compensation</text>
<rect x="250" y="50" width="190" height="70" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="345" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">2. Slurry / powder</text>
<text x="345" y="100" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">preparation</text>
<rect x="480" y="50" width="190" height="70" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="575" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">3. Layer-wise</text>
<text x="575" y="100" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">printing (green body)</text>
<rect x="710" y="50" width="190" height="70" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="805" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">4. Cleaning /</text>
<text x="805" y="100" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">depowdering</text>
<rect x="710" y="180" width="190" height="70" rx="8" fill="#fdf2e0" stroke="#b7791f" />
<text x="805" y="210" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">5. Debinding</text>
<text x="805" y="230" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">(slow thermal ramp)</text>
<rect x="480" y="180" width="190" height="70" rx="8" fill="#fdf2e0" stroke="#b7791f" />
<text x="575" y="210" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">6. Sintering +</text>
<text x="575" y="230" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">strengthening</text>
<rect x="250" y="180" width="190" height="70" rx="8" fill="#e9f7ec" stroke="#2f855a" />
<text x="345" y="210" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">7. Inspection (CT,</text>
<text x="345" y="230" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">dimensions, strength)</text>
<rect x="20" y="180" width="190" height="70" rx="8" fill="#e9f7ec" stroke="#2f855a" />
<text x="115" y="210" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">8. Assembly in wax die,</text>
<text x="115" y="230" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">shelling, casting, leach</text>
<line x1="210" y1="85" x2="248" y2="85" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="440" y1="85" x2="478" y2="85" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="670" y1="85" x2="708" y2="85" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="805" y1="120" x2="805" y2="178" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="710" y1="215" x2="672" y2="215" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="480" y1="215" x2="442" y2="215" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="250" y1="215" x2="212" y2="215" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
</svg>

### Slurry Design and Photopolymerization Physics

Ceramic slurries are strongly light-scattering suspensions, so cure behavior differs from that of unfilled resins.

**Jacobs working curve** (unfilled or weakly filled resin): cure depth $C_d$ grows logarithmically with exposure $E$:

$$C_d = D_p \ln\left(\frac{E}{E_c}\right)$$

Here $D_p$ is the penetration depth and $E_c$ is the critical exposure for gelation.

**Griffith–Halloran scattering model** for ceramic suspensions:

$$C_d = \frac{2d}{3Q}\cdot\frac{\bar{n}_0^2}{\Delta n^2}\cdot\frac{1}{\phi}\ln\left(\frac{E_0}{E_c}\right)$$

- $d$ is the mean particle diameter.
- $Q$ is the scattering efficiency factor.
- $\bar{n}_0$ is the refractive index of the monomer medium.
- $\Delta n$ is the refractive index difference between ceramic and medium.
- $\phi$ is the solids volume fraction.

**Design implications**

- A large refractive index contrast (for example alumina in acrylate) lowers the cure depth. Silica, with a refractive index close to that of many resins, cures more deeply, which allows thicker layers or higher solids loading.
- Raising $\phi$ improves sintered density but raises viscosity and shortens cure depth.
- Viscosity is typically kept in a range the recoater or vat can process, often with shear-thinning behavior. Dispersants, particle size distribution (bimodal packing), and diluents are tuned for this.
- Layer thickness must be smaller than cure depth so interlayer bonding occurs, which commonly requires some overcure.

### Debinding and Sintering

**Debinding** removes the polymer binder. This is the most failure-prone step. Gas generated inside a thick or low-permeability section can cause cracks, blisters, and delamination.

- Thermal debinding uses a slow ramp with hold stages around the polymer decomposition range.
- Diffusion-limited removal time scales roughly with the square of the section thickness, $t \propto L^2$, so thick cross-sections need very long cycles.
- Some processes use solvent or catalytic pre-debinding, or a powder bed support (setter) to prevent slumping.

**Sintering** densifies and strengthens the core.

- **Silica cores** are typically partially sintered. Retaining controlled porosity (often a few tens of percent, approximate) preserves leachability and thermal shock resistance, while partial devitrification to cristobalite can raise creep resistance. Cristobalite undergoes a large volume change on cooling through its α–β transformation (roughly 200–270 °C), which can crack a core when overdeveloped.
- **Alumina cores** sinter at higher temperatures (roughly 1500–1650 °C) with greater shrinkage, and require careful control of setters and heating rate.
- **Post-sinter strengthening** by infiltration (for example colloidal silica or ceramic precursors) can raise green and fired strength but alters leaching and dimensions. Effects are formulation-dependent.

### Dimensional Control and Compensation

Linear shrinkage $\varepsilon_L$ is defined relative to the green dimension:

$$L_{final} = L_{green}(1 - \varepsilon_L)$$

The required CAD scale factor per axis is therefore:

$$s = \frac{1}{1 - \varepsilon_L}$$

Printed ceramics usually shrink anisotropically, with different values in the build direction ($\varepsilon_z$) and in-plane ($\varepsilon_{xy}$). Compensation is applied per axis, often supplemented by empirical correction of specific features (thin slots close more or less than bulk). Sag during firing is addressed by support geometry or setter design rather than scaling.

### Design Rules for Printed Cores and Molds

Values below are typical starting points and depend on machine, material, and vendor. [Unverified: treat as indicative, not specification.]

| Feature | Guidance |
| --- | --- |
| Minimum wall or web | Often a few tenths of a millimeter for high-resolution vat processes; larger for jetted sand |
| Trailing-edge slot | Sized by a balance of printability, debinding, and metal fill; minimum is process-dependent |
| Thick sections | Hollow or lattice interiors with drain holes reduce debinding stress |
| Aspect ratio | Long slender cores sag or break; add temporary tie-bars or supports |
| Core prints and locators | Provide generous bearing area to hold the core against metal pressure and buoyancy |
| Escape paths | Ensure leachant can reach and exit all internal volume; avoid dead-end pockets |
| Build orientation | Choose to minimize staircase effect on critical surfaces and to orient layer planes relative to loads |
| Fillets | Avoid sharp internal corners that concentrate stress |

For printed sand molds, additional rules cover wall thickness for strength, venting, and minimum feature size set by grain size and layer thickness. Binder-jetted sand features are limited to millimeter scale.

### Casting Operation Considerations

**Core buoyancy.** An immersed core experiences an upward force equal to the weight of the displaced metal minus the core's own weight:

$$F_b = (\rho_m - \rho_c)\, g\, V_c$$

For a 15 cm³ porous silica core ($\rho_c \approx 1600\ \text{kg/m}^3$) in a nickel alloy ($\rho_m \approx 8000\ \text{kg/m}^3$):

$$F_b = (8000 - 1600)(9.81)(15\times10^{-6}) \approx 0.94\ \text{N}$$

Dynamic metal flow forces can add to this. Core prints, chaplets, and tie-bars must resist the combined load to prevent core shift.

**Solidification time.** Chvorinov's rule relates solidification time to the casting modulus:

$$t_s = B\left(\frac{V}{A}\right)^n,\quad n \approx 2$$

Here $B$ depends on mold and metal properties. Long solidification (for example directional or single-crystal growth) exposes the core to prolonged high temperature, which is why alumina or modified silica is chosen for those processes.

**Thermal shock resistance.** A common figure of merit for resistance to crack initiation is:

$$R = \frac{\sigma_f(1 - \nu)}{E\,\alpha}$$

with fracture strength $\sigma_f$, Poisson's ratio $\nu$, Young's modulus $E$, and thermal expansion coefficient $\alpha$. Low $\alpha$ is why fused silica performs well.

**Strength statistics.** Ceramic strength is flaw-controlled and follows Weibull statistics:

$$P_f = 1 - \exp\left[-\left(\frac{\sigma}{\sigma_0}\right)^m\right]$$

A higher Weibull modulus $m$ means more consistent strength. Printed cores should be qualified on batches, not single samples, because layer interfaces and print defects can control failure.

**Sand-mold specifics**

- Quartz sand undergoes an α–β inversion near 573 °C with abrupt expansion, which can crack the mold and cause veining defects. Alternative sands (zircon, chromite, ceramic beads) or coatings address this.
- Binder gas evolution during pouring must vent through the mold's permeability or defects such as gas porosity occur.
- Mold coatings improve surface finish and limit metal penetration.

### Core Removal

- **Silica cores:** leached in hot caustic solutions (potassium or sodium hydroxide), commonly in an autoclave to speed attack. Silica dissolves relatively readily.
- **Alumina and yttria cores:** more resistant, requiring more aggressive conditions and longer cycles. Removal of fine channels is slower because leachant transport is diffusion-limited.
- **Sand cores:** mechanical shake-out, with thermal or chemical binder breakdown for stubborn sections.
- Leach conditions must avoid attacking the casting. Alloy compatibility with the leachant is part of process design.

### Defects and Troubleshooting

| Defect | Probable causes | Mitigation |
| --- | --- | --- |
| Core cracks after debinding | Gas buildup, rapid ramp, thick sections | Slower ramp with holds, hollow or vented design, lower binder content |
| Warpage or sag during sintering | Gravity creep, uneven support | Setters, support geometry, controlled orientation |
| Dimensional error | Wrong shrinkage factor, batch variation | Calibrate per axis and per batch, measure by CT |
| Core shift in casting | Inadequate locating, buoyancy and flow forces | Larger core prints, chaplets, tie-bars, controlled pour |
| Core fracture during wax injection | Low green or fired strength | Strengthening infiltration, redesign thin sections |
| Metal–core reaction | Reactive alloy with silica or alumina | Yttria or other inert cores, protective coatings |
| Incomplete leaching | Closed or tortuous passages, high density | Redesign leach paths, higher temperature or pressure, longer time |
| Rough cast surface | Layer steps, large grain size | Finer slurry or sand, orientation change, coating |
| Shell cracking on burnout | Expansion of solid pattern | Hollow lattice patterns, vents |
| Inclusions | Pattern ash or core spall | Low-ash resin, clean handling |
| Veining (sand molds) | Quartz inversion cracking | Alternative sand, coating |

### Quality Assurance

- **Dimensional metrology:** coordinate measuring and optical scanning of green and sintered cores.
- **X-ray computed tomography:** detects internal voids, cracks, and wall thickness in cores and verifies cast internal passages.
- **Mechanical testing:** three-point or four-point flexural strength at room and elevated temperature, with Weibull analysis.
- **Porosity and density:** Archimedes method and mercury porosimetry.
- **Thermal behavior:** dilatometry for expansion and shrinkage, and high-temperature sag or creep tests.
- **Leachability testing:** mass loss versus time in the leach bath.
- **Chemical and phase analysis:** X-ray diffraction to quantify cristobalite content, and chemical analysis for impurities that affect alloy cleanliness.
- **Process monitoring:** slurry viscosity, solids loading, and exposure logs per batch.

Qualification typically ends with trial casting, sectioning, and inspection of the cast part.

### Process Route Selection

```mermaid
flowchart TD
    A["Casting requirement"] --> B{"Fine internal passages in a high-temperature alloy?"}
    B -- "Yes" --> C["Vat photopolymerization ceramic core"]
    C --> D["Place core in wax die or printed pattern, build investment shell, dewax, fire, pour, leach"]
    B -- "No" --> E{"Large part in aluminum, iron, steel or copper alloy?"}
    E -- "Yes" --> F["Binder-jetted sand mold and cores"]
    F --> G["Assemble mold package, pour, shake out"]
    E -- "No" --> H{"Need fine detail without a ceramic core?"}
    H -- "Yes" --> I["Printed burnout or wax pattern with conventional investment shell"]
    H -- "No" --> J["Consider conventional tooling or other process"]
```

### Example

**Scenario:** compensation and exposure planning for a small alumina core test coupon.

Given a measured linear shrinkage of 17% in-plane and 19% in the build direction, the green model is scaled per axis. For the slurry, a penetration depth $D_p = 60\ \mu\text{m}$ and critical exposure $E_c = 25\ \text{mJ/cm}^2$ are assumed (illustrative values) to estimate the exposure needed for a target cure depth.

```python
import math

# Shrinkage compensation (L_green = L_final / (1 - eps))
eps_xy, eps_z = 0.17, 0.19
final = {"x": 40.0, "y": 12.0, "z": 25.0}
scale = {
    "x": 1 / (1 - eps_xy),
    "y": 1 / (1 - eps_xy),
    "z": 1 / (1 - eps_z),
}

for ax, length in final.items():
    print(f"{ax}: final {length:.2f} mm -> green {length * scale[ax]:.2f} mm (scale {scale[ax]:.4f})")

# Jacobs working curve: E = Ec * exp(Cd / Dp)
Dp, Ec = 60.0, 25.0  # um, mJ/cm^2 (illustrative)
for Cd in (100, 150, 200):
    E = Ec * math.exp(Cd / Dp)
    print(f"Cd={Cd} um -> E={E:.1f} mJ/cm^2")
```

**Output**

```plaintext
x: final 40.00 mm -> green 48.19 mm (scale 1.2048)
y: final 12.00 mm -> green 14.46 mm (scale 1.2048)
z: final 25.00 mm -> green 30.86 mm (scale 1.2346)
Cd=100 um -> E=132.4 mJ/cm^2
Cd=150 um -> E=304.6 mJ/cm^2
Cd=200 um -> E=700.8 mJ/cm^2
```

The exponential dependence of exposure on cure depth shows why overcure for interlayer bonding quickly raises energy demand and can degrade feature resolution through lateral light spread. Real values must be measured by working-curve experiments for each slurry.

### Limitations and Challenges

- Debinding and sintering of thick or large cores remain the primary yield limiters.
- Core materials that survive extreme conditions (single-crystal casting) are costly and difficult to print and leach.
- Printed surface finish and resolution may still need qualification against conventional cores for critical flow surfaces.
- Batch-to-batch slurry variation affects shrinkage and strength.
- Qualification for flight-critical parts is demanding and requires statistical evidence and process control.
- Sand-printing resolution limits fine features, so it suits large, less intricate castings.
- Behavior varies with vendor, material, and machine, so the guidance above should be validated per process.

**Key Points**

- Ceramic cores form internal geometry and molds form external geometry. AM replaces tooling with direct digital fabrication of either.
- Vat photopolymerization of ceramic slurries is the leading route for fine, high-temperature investment casting cores. Binder jetting dominates printed sand molds and cores.
- Material choice (silica, alumina, yttria, sand types) is governed by alloy reactivity, solidification time, thermal expansion, and leachability.
- Cure depth in ceramic slurries depends on refractive index contrast, particle size, and solids loading, as described by the Griffith–Halloran model.
- Debinding and sintering control cracking, shrinkage, and final porosity, and shrinkage must be compensated per axis using $s = 1/(1-\varepsilon_L)$.
- Core support against buoyancy and flow forces, thermal shock resistance, and leach access are design requirements, not afterthoughts.
- Quality assurance combines CT, dimensional metrology, Weibull-based strength testing, and trial casting.

**Conclusion**

Printed ceramic cores and molds remove the tooling bottleneck from casting and enable internal geometries that conventional methods cannot produce. Success depends on treating the whole chain as one system: feedstock rheology and optics, printing parameters, debinding and sintering schedules, shrinkage compensation, core support design, casting conditions, and leaching. Process selection should follow alloy, feature size, part size, and volume.

**Related Topics**

- Photopolymerization of ceramic slurries and working-curve calibration
- Debinding kinetics and sintering models for ceramics
- Binder jetting parameters for sand and ceramic powders
- Investment casting shell systems and dewax or burnout practice
- Directional solidification and single-crystal casting of superalloys
- Design for casting with internal cooling channels
- Non-destructive evaluation of cores and castings by computed tomography
- Printed burnout patterns and wax printing