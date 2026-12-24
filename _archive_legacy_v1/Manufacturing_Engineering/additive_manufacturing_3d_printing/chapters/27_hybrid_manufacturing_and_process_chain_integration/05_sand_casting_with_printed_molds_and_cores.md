## Sand Casting with Printed Molds and Cores


### Overview

**Sand casting** forms metal parts by pouring molten alloy into a cavity made of bonded sand. The cavity is usually formed by two mold halves (the **cope** on top and the **drag** on the bottom), with **cores** (separate sand bodies) forming internal passages and undercuts. After solidification, the sand is broken away (**shakeout**) and the casting is cut from its gating, then heat treated, machined, and inspected.

In the conventional route, mold cavities are formed by packing sand around a physical **pattern**, and cores are made in a **core box**. Both are tooling that must be designed, machined, and maintained. In the **printed** route, the mold halves, the cores, or both are manufactured directly from CAD by additive manufacturing (AM), mainly **binder jetting** of foundry sand (an inkjet head selectively deposits liquid binder onto a sand layer, layer by layer, as defined in ISO/ASTM 52900). No pattern or core box is needed.

This is a hybrid process chain. AM supplies the mold and core geometry without tooling, casting supplies a production alloy and production-like microstructure, and machining supplies precision on functional faces.

Typical applications include:

- Prototype castings in production alloys (engine heads, housings, manifolds)
- Low-volume or one-off castings (large pump casings, valve bodies, spare parts for legacy equipment)
- Castings with complex internal passages (water jackets, hydraulic galleries, impeller passages) that need many assembled cores conventionally
- Large architectural, marine, and artistic castings
- Design iteration before committing to pattern tooling

### Conventional Process Refresher

| Term | Meaning |
| --- | --- |
| Cope / drag | Upper and lower mold halves, separated at the **parting line** |
| Pattern | Replica of the part (plus allowances) used to form the cavity in packed sand |
| Core | Separate sand body that forms an internal cavity or undercut, held in place by **core prints** (recesses in the mold that locate it) |
| Gating system | Pouring basin, sprue, runners, and ingates that deliver metal to the cavity |
| Riser (feeder) | Reservoir of molten metal that feeds shrinkage as the casting solidifies |
| Machining allowance | Extra stock on surfaces to be machined, which absorbs surface roughness, distortion, and setup error |
| Near net shape | Casting produced close to final geometry, so only selected surfaces need finishing |
| Shakeout | Removal of the casting from the sand after solidification |

### Why Print Molds and Cores

| Driver | Explanation |
| --- | --- |
| No pattern or core box tooling | Eliminates tooling cost and the lead time to make it |
| Geometry freedom | Undercuts, internal passages, thin features, and no draft requirement; geometry that cannot be withdrawn from a pattern is still printable |
| Core consolidation | Many conventionally assembled cores can be merged into one printed core package, which reduces core-to-core assembly error and parting-line flash |
| Optimized gating and feeding | Complex runner shapes, filter seats, pouring basins, and riser necks can be printed freely and tuned by simulation |
| Rapid iteration | A design change is a new print, not a reworked pattern |
| Alloy flexibility | Any castable alloy suited to sand molds is available, including alloys that are hard to print |

**Limits:**

- Per-mold cost is higher than conventional molding at volume, so there is a break-even quantity (see the economics section).
- Printed sand has finite strength, so very large or heavy molds need careful design and handling.
- Surface step lines from layering can transfer to the casting.
- Binder chemistry interacts with the alloy and can cause defects if mismatched.

### Hybrid Configurations

| Configuration | Description | Typical use |
| --- | --- | --- |
| Fully printed mold and cores | Cope, drag, and cores are all printed | One-offs, prototypes, very complex or very large castings |
| Conventional mold with printed cores | Mold made from patterns; cores printed | Production castings with complex internal passages, medium volumes |
| Printed mold with conventional cores | Mold printed; simple cores from core boxes | Complex external shapes with simple bores |
| Printed insert in conventional mold | Local printed sand insert placed in a conventionally made mold | Local complex features, chills or gating features |

```mermaid
flowchart TD
    A["Casting requirement"] --> Q1{"Complex internal passages or undercuts?"}
    Q1 -->|Yes| Q2{"Quantity high enough that pattern tooling pays off?"}
    Q1 -->|No| Q3{"Quantity below break-even or tooling lead time critical?"}
    Q2 -->|Yes| R1["Conventional mold with printed cores"]
    Q2 -->|No| R2["Fully printed mold and cores"]
    Q3 -->|Yes| R3["Fully printed mold, simple cores optional"]
    Q3 -->|No| R4["Conventional pattern tooling and core boxes"]
```

### Additive Process Families

| Process | Principle | Typical materials | Strengths | Limits |
| --- | --- | --- | --- | --- |
| Binder jetting, furan | Inkjet deposits liquid furan resin onto sand premixed with an acid catalyst (activator); the resin cures chemically | Silica, chromite, zircon, or ceramic sand | Large build volumes, no supports, high productivity; unbonded sand supports the part and is reusable | Step lines on surfaces; strength limited by binder content; acid catalyst chemistry affects some alloys |
| Binder jetting, phenolic | Phenolic resin binder is jetted; part is heat cured after printing | Silica and other sands | Good thermal stability; used where higher thermal resistance is wanted | Needs a thermal cure step; phenol and formaldehyde emissions |
| Binder jetting, inorganic | Silicate-based binder is jetted and cured by heat or dehydration | Silica and other sands | Very low gas and smoke; favorable for casting environment and for light alloys | Moisture sensitivity, hot-strength and collapsibility behavior varies [Unverified: system-specific] |
| Selective laser sintering of coated sand | Laser fuses the resin coating on sand grains | Phenolic-coated silica or ceramic sand | High strength and fine detail | Slower, smaller builds, rougher surface, higher gas evolution from coating [Unverified: grade-specific] |

Print orientation, layer thickness (commonly a few hundred micrometers for binder jetting [Unverified: system-specific]), sand grain size, binder saturation, and cure conditions all influence strength, surface finish, and dimensional accuracy.

### Materials

#### Sands

| Sand | Characteristics | Typical use |
| --- | --- | --- |
| Silica (quartz) | Lowest cost; undergoes the alpha-to-beta quartz inversion near 573 °C with sudden expansion, which can cause cracking and veining; respirable crystalline silica hazard | General purpose, aluminum, iron, many steels with coatings |
| Chromite | High density, high thermal conductivity (strong chilling effect), low expansion, resists metal penetration | Steel castings, heavy sections, hot spots |
| Zircon | Very high density and refractoriness, low expansion, strong chilling effect, high cost | Premium face sand, steel and heavy section castings |
| Olivine | Low expansion; basic character raises acid demand with acid-catalyzed binders [Unverified] | Manganese steel and specialty uses |
| Ceramic (synthetic, near-spherical) | Low expansion, excellent flowability, good reclaimability, premium cost | Demanding castings, high reclaim programs |

Sand grain size (often expressed as the AFS grain fineness number) affects surface finish, permeability, and strength. Finer sand improves surface finish and resolution but reduces permeability.

#### Binders

| Binder | Cure | Gas evolution | Considerations |
| --- | --- | --- | --- |
| Furan (furfuryl-alcohol based, acid catalyzed) | Chemical, acid-triggered | Moderate | Sulfonic-acid catalysts can add sulfur, which can degrade graphite in ductile iron; nitrogen from urea-modified grades can cause nitrogen pinholes in steel |
| Phenolic (heat cured) | Thermal | Generally higher than inorganic | Suited to higher-temperature alloys; emissions require ventilation |
| Inorganic (silicate-based) | Heat or dehydration | Very low | Low smoke and gas; moisture sensitivity; hot strength and collapsibility vary with alloy [Unverified] |

### Process Chain

```mermaid
flowchart TD
    A["Casting CAD with datums and machining allowance"] --> B["Casting simulation: fill and solidification"]
    B --> C["Design mold package: cope, drag, cores, gating, vents, riser"]
    C --> D["Scale for metal contraction and measured print shrinkage"]
    D --> E["Nest and orient in build box"]
    E --> F["Print sand layers with binder"]
    F --> G["Cure in job box"]
    G --> H["Unpack and depowder, return unbonded sand to reuse loop"]
    H --> I["Inspect and verify mold and core dimensions"]
    I --> J["Apply refractory coating and dry or flame off"]
    J --> K["Set cores, close mold, seal joints, clamp or weight cope"]
    K --> L["Pour metal"]
    L --> M["Cool, shakeout, reclaim sand"]
    M --> N["Cut off gating, heat treat, machine, inspect"]
```

**Key sequencing rules:**

- **Simulate before printing.** Printed molds make late gating changes expensive in time and sand, so verify filling and feeding virtually first.
- **Cure fully before handling.** Underexposed regions are weak and can crumble during depowdering.
- **Verify before coating.** Dimensional checks are easier on an uncoated surface.
- **Dry coatings completely.** Residual solvent or water increases gas evolution at pouring.

### Properties of Printed Molds and Cores

The following are indicative ranges for binder-jetted sand. All are [Unverified: system-, binder-, and sand-specific], so qualify them on your own equipment with printed test bars.

| Property | Indicative value | Notes |
| --- | --- | --- |
| Binder content | About 1 to 2 % of sand mass | Higher binder raises strength and gas |
| Layer thickness | About 200 to 400 µm | Thicker layers print faster and leave coarser step lines |
| Bulk density (silica) | About 1.3 to 1.6 g/cm³ | Lower than solid quartz because of packing voids |
| Flexural strength after cure | About 1.5 to 3.5 MPa | Anisotropic; depends on orientation relative to layers and recoater direction |
| Dimensional accuracy | About ±0.3 to ±0.5 mm on small features, growing with size | Calibrate scale factors from measurement |
| Minimum core section | Several millimeters | Limited by depowdering and handling |
| As-cast surface roughness | Roughly 6 to 25 µm Ra | Depends on sand grain size, coating, and alloy |

**Permeability** governs how easily gas leaves the mold. The standard AFS permeability number is:

$$P=\frac{V\,h}{p\,A\,t}$$

where $V$ is the volume of air passed (2000 cm³ in the standard test), $h$ is the specimen height (5.08 cm), $p$ is the air pressure in cm of water, $A$ is the specimen cross-section (about 20.27 cm²), and $t$ is the time in minutes. Printed material can be anisotropic, so measure permeability both along and across the build direction.

### Design Rules

| Item | Guidance |
| --- | --- |
| Draft | Not required for pattern withdrawal, since there is no pattern |
| Parting line | Can be chosen freely, or avoided, to place seams away from critical surfaces; fewer seams means less flash |
| Mold wall thickness | Thick enough for metallostatic load, thermal load, and handling; increase with metal weight |
| Core consolidation | Merge multiple cores into one printed package where it can still be depowdered, handled, and set |
| Core prints | Large enough to carry buoyancy and flow forces; include locating keys, lead-in tapers, and clearance gaps of a few tenths of a millimeter [Unverified] |
| Hollow cores | Hollow thick cores with ribs or a lattice to reduce gas and improve collapsibility, with depowder ports and a continuous vent path |
| Venting | Print vent channels through core prints to the mold exterior; never enclose a gas pocket |
| Depowdering access | Provide generous openings (commonly about 10 mm or more [Unverified]); avoid long, narrow, or tortuous dead-end channels |
| Gating | Print tangential or offset sprue wells, ramped runners, filter seats, and basin shapes that reduce turbulence |
| Feeding | Free-form riser necks, plus printed pockets for chills or insulating sleeves |
| Build orientation | Orient so critical surfaces are vertical or near-vertical to reduce step lines, and so strength direction suits the loads |
| Handling | Add lifting and clamping features for heavy mold segments |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 480" width="700" height="480" role="img" aria-label="Section of a printed sand mold with printed core, gating, vent, and riser">
<rect width="700" height="480" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Printed Sand Mold Section with Core, Gating, Vent, and Riser (svg_diagram)</text>
<rect x="120" y="70" width="460" height="260" fill="#d7ccc8" stroke="#5d4037" stroke-width="2" />
<line x1="120" y1="200" x2="580" y2="200" stroke="#5d4037" stroke-width="1.5" stroke-dasharray="8,5" />
<rect x="145" y="70" width="50" height="30" fill="#ffffff" />
<rect x="160" y="100" width="20" height="100" fill="#ffffff" />
<rect x="160" y="193" width="100" height="14" fill="#ffffff" />
<rect x="260" y="150" width="200" height="100" fill="#ffffff" stroke="#5d4037" stroke-width="1.5" />
<rect x="410" y="90" width="40" height="60" fill="#ffffff" />
<rect x="222" y="190" width="6" height="20" fill="#fff9c4" stroke="#f9a825" stroke-width="2" />
<rect x="310" y="175" width="100" height="50" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<rect x="345" y="100" width="30" height="75" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<rect x="345" y="225" width="30" height="75" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<rect x="356" y="70" width="4" height="105" fill="#ffffff" />
<circle cx="170" cy="50" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="170" y="54" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">A</text>
<circle cx="210" cy="236" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="210" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">B</text>
<circle cx="435" cy="232" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="435" y="236" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">C</text>
<circle cx="330" cy="200" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="330" y="204" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">D</text>
<circle cx="358" cy="50" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="358" y="54" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">E</text>
<circle cx="480" cy="120" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="480" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">F</text>
<circle cx="545" cy="200" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="545" y="204" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">G</text>
<text x="130" y="360" font-family="sans-serif" font-size="12" fill="#222222">A: Pouring basin and sprue (printed as part of the mold)</text>
<text x="130" y="378" font-family="sans-serif" font-size="12" fill="#222222">B: Runner with printed filter seat</text>
<text x="130" y="396" font-family="sans-serif" font-size="12" fill="#222222">C: Casting cavity, oversized for metal contraction</text>
<text x="130" y="414" font-family="sans-serif" font-size="12" fill="#222222">D: Printed core; top and bottom core prints locate it and resist buoyancy</text>
<text x="130" y="432" font-family="sans-serif" font-size="12" fill="#222222">E: Vent channel through the core print to the mold exterior</text>
<text x="130" y="450" font-family="sans-serif" font-size="12" fill="#222222">F: Riser (feeder) with free-form neck</text>
<text x="130" y="468" font-family="sans-serif" font-size="12" fill="#222222">G: Parting line between cope and drag; locating keys are printed in</text>
</svg>

### Solidification and Feeding

#### Chvorinov's rule

Solidification time of a casting section depends on its **modulus** $M=V/A$ (volume divided by cooling surface area):

$$t_s=B\left(\frac{V}{A}\right)^2$$

The mold constant $B$ depends on the mold's thermal properties and the metal:

$$B=\frac{\pi}{4\,k_s\rho_s c_s}\left(\frac{\rho_m H_m}{T_m-T_0}\right)^2,\qquad H_m=L_m+c_m\Delta T_{sh}$$

where $k_s$, $\rho_s$, and $c_s$ are the mold's conductivity, density, and specific heat, $\rho_m$ is the metal density, $L_m$ is its latent heat, $c_m$ is its specific heat, $\Delta T_{sh}$ is the superheat, $T_m$ is the melting temperature, and $T_0$ is the initial mold temperature. The product $k_s\rho_s c_s$ (thermal effusivity squared) is why chromite or zircon sand, with higher conductivity and density than silica, chills the metal faster.

A **riser** must solidify after the section it feeds. A common rule of thumb is $M_r\ge1.2\,M_c$, which gives a riser solidification time about 1.44 times the casting's.

```python
import math

B = 3.0  # Chvorinov constant, min/cm^2 (illustrative)

# Cylindrical casting, D = H = 10 cm
d, h = 10.0, 10.0
v_cyl = math.pi * d**2 / 4.0 * h
a_cyl = math.pi * d * h + 2.0 * math.pi * d**2 / 4.0
m_cyl = v_cyl / a_cyl
t_cyl = B * m_cyl**2

# Plate casting, 30 x 30 x 2 cm
v_pl = 30.0 * 30.0 * 2.0
a_pl = 2.0 * 30.0 * 30.0 + 4.0 * 30.0 * 2.0
m_pl = v_pl / a_pl
t_pl = B * m_pl**2

# Cylindrical riser with H = 1.5 D; the face in contact with the casting
# is excluded from the cooling area.
# M_r = 0.375*pi*D^3 / (1.75*pi*D^2) = (0.375/1.75) * D
m_r = 1.2 * m_cyl
d_r = m_r * 1.75 / 0.375
h_r = 1.5 * d_r
t_r = B * m_r**2

print(f"Cylinder casting: M = {m_cyl:.3f} cm, t = {t_cyl:.2f} min")
print(f"Plate casting:    M = {m_pl:.3f} cm, t = {t_pl:.2f} min")
print(f"Riser (M_r = 1.2 M_c): D = {d_r:.2f} cm, H = {h_r:.2f} cm")
print(f"Solidification-time ratio, riser/casting: {t_r / t_cyl:.2f}")
```

**Output** (formatting may vary slightly by platform):

```plaintext
Cylinder casting: M = 1.667 cm, t = 8.33 min
Plate casting:    M = 0.882 cm, t = 2.34 min
Riser (M_r = 1.2 M_c): D = 9.33 cm, H = 14.00 cm
Solidification-time ratio, riser/casting: 1.44
```

The mold constant $B$ and the 1.2 factor are illustrative. Real values depend on the sand, binder, coating, and alloy, and the rule ignores riser-neck freezing and feeding distance. Use casting simulation to confirm feeding.

#### Printed-mold thermal behavior

[Inference] Printed bonded sand packs differently from rammed sand and carries less binder than a hand-packed no-bake mold, so its conductivity and effusivity can differ from a conventional mold of the same sand type, shifting $B$. Calibrate against trial castings or measured thermocouple data instead of reusing values from conventional molds.

### Core Mechanics

#### Metallostatic pressure and buoyancy

Molten metal presses on mold walls with metallostatic pressure from the metal head $h$:

$$p=\rho_m g h$$

For gray iron ($\rho_m\approx6900$ kg/m³) and a 0.4 m head, $p\approx27$ kPa, which is small compared with printed-sand strength of the order of MPa. The larger risk is the **buoyant force** on a core submerged in metal, which pushes it upward against its core prints:

$$F_b=(\rho_m-\rho_c)\,g\,V_c$$

where $\rho_c$ is the core bulk density and $V_c$ is the core volume submerged. The cope must also be restrained against lift from the pressure on its projected area:

$$F_{lift}=\rho_m g h\,A_{proj}$$

```python
rho_metal = 6900.0   # kg/m^3 (illustrative, gray iron)
rho_core = 1500.0    # kg/m^3 (illustrative printed sand bulk density)
g = 9.81             # m/s^2
v_core = 0.002       # m^3 (2.0 L)
a_print = 0.0020     # m^2 (20 cm^2 total core-print bearing area)
allow = 0.5e6        # Pa (assumed allowable bearing stress of the printed mold)

f_b = (rho_metal - rho_core) * g * v_core
sigma = f_b / a_print
sf = allow / sigma

print(f"Net buoyant force on core: {f_b:.1f} N")
print(f"Core-print bearing stress: {sigma / 1000:.1f} kPa")
print(f"Safety factor vs 0.5 MPa allowable: {sf:.1f}")
```

**Output** (formatting may vary slightly by platform):

```plaintext
Net buoyant force on core: 105.9 N
Core-print bearing stress: 53.0 kPa
Safety factor vs 0.5 MPa allowable: 9.4
```

This is a static screen. It ignores dynamic metal momentum during filling, gas pressure from blocked vents (which adds lift), and local weak spots from incomplete cure. Treat the safety factor as a minimum and design core prints generously, with locking features where flow forces are high.

### Gas Evolution and Venting

When molten metal heats the binder, it decomposes and releases gas that must escape through core prints and mold sand. If it cannot, the gas can enter the metal as **blowholes** or push back through the gating as a **blowback**. The gas volume scales with core mass and the binder's gas evolution (volume per mass of bonded sand), and expands with temperature by the ideal gas relationship:

$$V_{gas}(T)=V_{ref}\,\frac{T}{T_{ref}}$$

```python
core_mass_g = 3000.0        # printed core mass, g (2.0 L at 1.5 g/cm^3)
gas_ml_per_g = 12.0         # gas evolution, mL per g of bonded sand (illustrative)
t_ref = 20.0 + 273.15       # K
t_gas = 600.0 + 273.15      # K (assumed mean gas temperature)
release_s = 60.0            # s, assumed release window

v_ref_l = core_mass_g * gas_ml_per_g / 1000.0
v_hot_l = v_ref_l * t_gas / t_ref
flow_l_s = v_hot_l / release_s

print(f"Gas generated at reference conditions: {v_ref_l:.1f} L")
print(f"Gas volume at 600 C: {v_hot_l:.1f} L")
print(f"Mean flow over 60 s: {flow_l_s:.2f} L/s")
```

**Output** (formatting may vary slightly by platform):

```plaintext
Gas generated at reference conditions: 36.0 L
Gas volume at 600 C: 107.2 L
Mean flow over 60 s: 1.79 L/s
```

The gas evolution, gas temperature, and release window are illustrative inputs. Measure gas evolution for the specific sand and binder. The point of the calculation is that a few kilograms of core can release on the order of a hundred liters of hot gas in about a minute, which is why vent channels, hollow cores, low-gas binders, and complete drying matter.

### Dimensional Scaling and Allowances

The cavity must be larger than the final part by the metal's net linear contraction $s_m$. Printed sand also shrinks slightly and anisotropically relative to CAD during cure; call this $s_{ax}$ per axis. The CAD dimension to print is:

$$L_{cad}=\frac{L_f}{(1-s_m)(1-s_{ax})}$$

```python
s_metal = 0.010   # net linear contraction of cast metal (illustrative)
axes = {"X": (400.0, 0.002), "Y": (250.0, 0.003), "Z": (120.0, 0.005)}

for name, (l_final, s_ax) in axes.items():
    k = 1.0 / ((1.0 - s_metal) * (1.0 - s_ax))
    print(f"{name}: k = {k:.5f}, L_cad = {l_final * k:.3f} mm")
```

**Output** (formatting may vary slightly by platform):

```plaintext
X: k = 1.01213, L_cad = 404.850 mm
Y: k = 1.01314, L_cad = 253.285 mm
Z: k = 1.01518, L_cad = 121.821 mm
```

The contraction and print-shrinkage values are illustrative. Foundries calibrate scale factors from measured trial castings. Different features (thick versus thin, free versus constrained) contract by different amounts, so a global factor often needs local correction. Cores constrained by the casting resist contraction, which is one reason hollow or collapsible cores help.

**Machining allowance and datums.** Surfaces that will be machined need extra stock to absorb surface roughness, shift, and distortion, commonly in the range of about 2 to 5 mm per machined face for sand castings depending on size, alloy, and tolerance grade [Unverified]. Add **cast-in datum features** (pads and bosses on stable surfaces) so machining can locate from them, because as-cast sand surfaces are poor locating references. Casting tolerances are commonly specified with ISO 8062 tolerance grades, and printed sand castings often land in the middle of the range [Unverified: process-specific].

### Coatings and Surface Quality

A **refractory coating** is a thin layer of fine refractory flour (zircon, graphite, magnesite, or similar) in a carrier liquid that is applied to the mold or core surface.

Purposes:

- Prevents metal penetration and burn-on into the sand
- Seals the surface and covers step lines, improving finish
- Reduces veining and sand expansion defects by shielding the sand from direct heat
- Provides a barrier between binder chemistry and metal

Application and drying:

| Carrier | Drying | Considerations |
| --- | --- | --- |
| Alcohol-based | Ignited to burn off the carrier, or air dried | Fire and fume hazards; fast drying; generally gentler on organic-bonded printed sand |
| Water-based | Oven dried | Can weaken some binders or thin cores during wetting; must be fully dried to avoid gas defects |

Typical coating thickness is a fraction of a millimeter [Unverified: system-specific]. Dip, flow, brush, or spray applications all work, but thin or fragile printed cores may need flow or spray application instead of full immersion to avoid damage.

Printed step lines are most visible on shallow-angle surfaces, so orient critical faces near vertical, use thinner layers if the printer allows it, or plan machining or finishing on those surfaces.

### Assembly, Pouring, and Shakeout

- **Core setting:** use locating keys and gauges, and confirm fit before closing the mold. Clearance gaps must be small enough to prevent shift and large enough to seat the core.
- **Joint sealing:** seal mold and core joints with compatible paste or sealant to prevent metal run-out ("flash" or "run-out") through seams.
- **Closing and restraint:** clamp or weight the cope to resist lift ($F_{lift}$ above).
- **Pouring:** control pour temperature, pour rate, and filter use. A hotter pour improves fluidity but raises penetration, veining, and gas risk.
- **Cooling and shakeout:** the binder degrades with heat, which breaks the sand down. Hollowed cores collapse more easily and relieve contraction restraint.
- **Moisture control:** keep molds dry. Moisture on or in a mold can cause steam and violent gas release on contact with metal.

### Sand Reclamation

Printed molds produce two sand streams:

- **Unbonded sand** from the job box, which can be sieved and reused with contamination control.
- **Bonded sand** from shakeout, which must be reclaimed by mechanical attrition, thermal calcination, or both before reuse.

Reclaimed sand is monitored for:

- **Loss on ignition (LOI):** residual binder and organics
- **Fines content and grain size distribution** (AFS grain fineness number)
- **Acid demand value and pH,** which matter for acid-catalyzed binders
- **Contaminants,** such as metal particles and previous binder residues

Ceramic and chromite sands are often chosen when reclamation economics matter, because their grain shape and thermal stability survive repeated cycles. Reclaim rates and acceptable LOI limits depend on the binder system and alloy [Unverified: foundry-specific].

### Alloy Considerations

| Alloy family | Main concerns | Typical mitigation |
| --- | --- | --- |
| Aluminum alloys | Hydrogen and binder gas porosity; oxide films; low pour temperature | Low-gas or inorganic binder, thorough drying, coating, good venting, filters |
| Gray and ductile iron | Graphite expansion needs rigid mold walls; sulfur pickup in ductile iron; lustrous carbon defects | Rigid printed mold, coating, low-sulfur catalyst systems, careful binder selection |
| Steel | High pour temperature; metal penetration, veining, and burn-on; nitrogen pinholes with nitrogenous binders | Chromite, zircon, or ceramic face sand, refractory coatings, nitrogen-free binder |
| Copper alloys (bronze, brass) | Gas pickup; penetration at higher temperatures | Coating, good venting, controlled pour temperature |
| Magnesium alloys | Reaction with moisture and some binder components | Inhibitor practice and binder compatibility verified with the supplier [Unverified: specifics] |

### Economics and Break-Even

Printed molds are cheaper in total below the quantity at which conventional tooling is paid off. Let $F_{tool}$ be the conventional pattern and core box cost, $c_{pr}$ the cost per printed mold set, and $c_{conv}$ the cost per conventionally molded set:

$$n^{*}=\frac{F_{tool}}{c_{pr}-c_{conv}}$$

If tooling lead time has a cost (delayed revenue, expedite fees), add it to the numerator as $C_{delay}$, which raises the effective break-even.

```python
import math

tool_cost = 12000.0      # pattern and core box, USD (illustrative)
printed_cost = 380.0     # per printed mold set, USD (illustrative)
conv_cost = 45.0         # per conventionally molded set, USD (illustrative)

n_star = tool_cost / (printed_cost - conv_cost)
print(f"Break-even quantity: {n_star:.1f} sets")
print(f"Round up to: {math.ceil(n_star)} sets")
```

**Output** (formatting may vary slightly by platform):

```plaintext
Break-even quantity: 35.8 sets
Round up to: 36 sets
```

The inputs are illustrative and vary widely with casting size, number of cores, printer, and foundry labor. Cost drivers specific to printing include sand volume (bulk of the build box), binder, machine time, depowdering labor, and coating. The simple formula ignores design iteration, which favors printing during development, and it ignores scrap and rework risk, which differ between routes.

### Quality Control and Inspection

- **Print job records:** log sand lot, binder lot, layer thickness, saturation, cure time and temperature, and build location for traceability.
- **Test coupons:** print standard bars in every build to measure flexural strength, permeability, loss on ignition, and gas evolution.
- **Dimensional verification:** scan or measure printed cores and mold halves against scaled CAD before coating and assembly.
- **Depowdering check:** confirm no trapped sand in passages by weighing, borescope inspection, or X-ray or computed tomography (CT) of critical cores.
- **Pre-pour inspection:** check core fit, joint sealing, dryness, coating coverage, and vents.
- **Casting inspection:** radiographic or CT inspection for internal porosity, penetrant or magnetic particle inspection for surface cracks, pressure testing for passages, and dimensional inspection against the functional datum reference frame.

### Common Defects and Mitigation

| Defect | Likely cause | Mitigation |
| --- | --- | --- |
| Gas porosity and blowholes | Binder gas trapped; wet coating or mold; blocked vents | Low-gas binder, hollow cores, vent channels, complete drying, coating dry-out |
| Veining and fins | Sand expansion cracks (silica inversion) filled with metal | Chromite, zircon, or ceramic face sand; coatings; lower thermal shock |
| Metal penetration and burn-on | Sand surface permeable to metal; high pour temperature | Finer or more refractory sand, coating, lower pour temperature |
| Erosion and sand inclusions | Turbulent flow; weak mold areas; poor depowdering | Redesigned gating, filters, stronger mold regions, thorough depowdering |
| Core shift or float | Buoyancy; flow forces; insufficient core prints | Larger prints, locking features, chaplets where appropriate |
| Mold run-out at joints | Poor joint fit; no sealing | Tighter fit, sealant, clamping |
| Dimensional error | Wrong scale factor; anisotropic shrink; mold distortion | Calibrate per-axis factors; verify printed parts before pouring |
| Weak or crumbling regions | Underexposed or undercured binder; handling damage | Verify cure schedule, handle gently, inspect before coating |
| Sulfur or nitrogen defects | Binder catalyst or nitrogen content incompatible with alloy | Choose alloy-compatible binder chemistry, coatings |
| Lustrous carbon defects in iron | Organic binder decomposition products | Coatings, controlled binder content, venting |
| Hot tearing | Rigid core resists contraction | Hollow or collapsible cores, relief features |

### Safety and Environmental Notes

- **Silica dust:** respirable crystalline silica is a serious health hazard. Use enclosure, extraction, and respiratory protection according to local exposure regulations.
- **Binder chemistry:** furan, phenolic, and silicate binders and their catalysts can be corrosive, sensitizing, or release vapors (formaldehyde, phenol, furfuryl alcohol, sulfur compounds). Use gloves, ventilation, and the safety data sheet.
- **Coating carriers:** alcohol-based coatings are flammable, and flaming-off requires controlled procedures.
- **Molten metal:** wet or damp molds can cause steam explosions. Ensure dry molds, protective equipment, and controlled pouring.
- **Heavy loads:** printed mold segments can be heavy and brittle until cured. Use rated lifting equipment.
- **Waste:** dispose of spent sand, filters, and binder residues per regulation.

Procedures and hazards vary by binder, sand, alloy, and equipment, so follow the supplier and foundry documentation for your setup.

### Workflow Checklist

1. Define the casting, functional datums, machined faces, and allowances.
2. Select the configuration (fully printed, printed cores only, or other) based on geometry, quantity, and lead time.
3. Choose sand and binder compatible with the alloy and section size.
4. Simulate filling and solidification, and refine gating, risers, and venting.
5. Design cores, core prints, vents, depowder ports, and locating features.
6. Apply contraction and per-axis print-shrinkage scaling.
7. Print with test coupons, cure fully, depowder, and inspect.
8. Coat and dry completely.
9. Assemble, seal, restrain, and pour under controlled conditions.
10. Shake out, reclaim sand, finish, inspect, and update scale factors and process parameters from measured results.

**Key Points**

- Printed sand molds and cores remove pattern and core box tooling, so geometry and design changes cost a new print instead of new tooling.
- Binder jetting of sand is the dominant process. Binder choice (furan, phenolic, inorganic) and sand choice (silica, chromite, zircon, ceramic) must match the alloy to avoid gas, veining, penetration, and chemistry-related defects.
- Solidification and feeding follow $t_s=B(V/A)^2$, and the mold's thermal properties change $B$. Verify with simulation and trial castings.
- Cores must resist buoyancy $F_b=(\rho_m-\rho_c)gV_c$ and flow forces, and must vent: a few kilograms of core can release on the order of a hundred liters of hot gas in about a minute.
- Scale the cavity with $L_{cad}=L_f/((1-s_m)(1-s_{ax}))$ per axis and calibrate from measured castings.
- Printed core consolidation, free-form gating, and hollow cores are the main design advantages. Depowder access and venting are the main design constraints.
- Coatings seal the surface, hide step lines, and protect against penetration and veining. They must be fully dried.
- Printed molds win on cost below the break-even quantity $n^{*}=F_{tool}/(c_{pr}-c_{conv})$ and often on lead time well above it.
- Silica dust, binder fumes, and moisture at pouring are the principal safety hazards.

**Related Topics**

- Near net shape strategy and machining allowance sizing
- Datum transfer and fixturing for cast and additive parts
- Investment casting with printed patterns
- Printed ceramic cores and shells for hollow castings
- Casting simulation: fill, solidification, and shrinkage porosity prediction
- Binder jetting process physics and parameter optimization
- Sand reclamation technology and binder lifecycle management
- Hot isostatic pressing and heat treatment of castings
- Direct metal additive manufacturing versus casting: cost, properties, and surface finish trade-offs