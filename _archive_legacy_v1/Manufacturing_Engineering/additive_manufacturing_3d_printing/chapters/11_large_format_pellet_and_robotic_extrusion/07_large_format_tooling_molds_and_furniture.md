## Large Format Tooling, Molds and Furniture


### Overview

Large-format additive manufacturing (LFAM) with screw-driven pellet extruders deposits fiber-reinforced or unfilled thermoplastic at several kg/h or more, in beads typically several millimeters to a few centimeters wide. Two product families dominate its use:

1. **Tooling and molds.** Layup molds, trim and drill fixtures, thermoforming tools, foundry patterns, and concrete formwork. LFAM prints a near-net-shape, oversize tool, and a CNC router or mill then finishes the working surface.
2. **Furniture and large design objects.** Benches, seats, tables, planters, lighting, and installations. Here the printed surface, including its layer texture, is often the final product.

The two share a process chain: material selection, process-aware design, controlled deposition, and finishing. Their requirements differ:

| Aspect | Tooling and molds | Furniture |
| --- | --- | --- |
| Primary driver | Dimensional accuracy, vacuum tightness, thermal stability, lead time | Aesthetics, ergonomics, structural safety, durability, cost per piece |
| Typical reinforcement | Carbon fiber (low CTE, high stiffness) | Glass fiber, mineral fill, wood fiber, or unfilled, often recycled |
| Surface | Machined, sealed, coated | Left as printed, sanded, or painted |
| Life | Tens to hundreds of cycles, depending on process | Years of outdoor or indoor service |
| Governing standards | Customer and process specifications | Furniture strength, durability, and flammability standards |

Reinforced pellets are the usual choice for tooling because they lower shrinkage, thermal expansion, and warp, and raise stiffness and heat resistance. Reinforcement aligns partially along the print path, so printed parts are **anisotropic**. Properties along the bead differ from those across the bead and through the layers. Unless stated otherwise, numeric values below are indicative, and actual behavior varies by compound, machine, and process settings.

### Value Proposition and Limits

**Where LFAM tooling is attractive**

- **Lead time.** A near-net-shape print followed by a thin machining pass can replace weeks of billet machining or tooling-board layup.
- **Material efficiency.** Hollow, ribbed construction uses far less material than a solid machined block, and machined-off stock can be shredded and reused.
- **Geometry.** Integrated ribs, vacuum channels, lifting pockets, and conformal features can be printed in place.
- **Cost at large size.** Cost scales with deposited mass and print time rather than with the machining of a large billet.

**Limits to design around**

- **Porosity.** Inter-bead voids and weak layer interfaces create vacuum leak paths unless the surface is sealed.
- **Thermal expansion.** Printed reinforced polymers expand more than invar or carbon-fiber tooling, so tool and part shrink differently when cooled from cure (see the compensation section).
- **Temperature ceiling.** Amorphous polymers soften near their glass transition, so cure temperature must stay below the tool's usable limit.
- **Z-direction weakness.** Fibers rarely cross layer interfaces, so strength through the layers is weld-dominated.
- **Durability.** Surface wear, creep, and thermal cycling limit tool life compared with metal tooling.

### Tooling Types and Requirements

| Application | Typical conditions | Key tool requirements | Typical LFAM materials |
| --- | --- | --- | --- |
| Wet layup, spray-up molds | Ambient to about 40 °C, styrene or epoxy resins | Barrier coat against resin attack, smooth sealed surface | ABS-CF (with barrier coat), PETG-CF, PC-CF |
| Vacuum infusion molds | Ambient to about 80 °C cure, about 0.1 MPa vacuum | Vacuum tightness, flange for sealant tape, stiffness | ABS-CF, PC-CF |
| Oven-cure prepreg and out-of-autoclave | About 60–180 °C depending on resin | Thermal stability, matched CTE, bake-out of moisture | PC-CF, PEI-CF, PPS-CF, PEEK-CF |
| Autoclave tooling | About 120–180 °C or higher, 0.3–0.7 MPa [Unverified: varies by resin system] | High temperature rating, vented construction, creep resistance | PEI-CF, PPS-CF, PEEK/PEKK-CF |
| Thermoforming and vacuum forming | Tool temperature roughly 40–100 °C | Vent holes or porosity, wear, cooling | PETG-CF, ABS-CF |
| Trim, drill, check, and assembly fixtures | Ambient | Stiffness, machinable datums, locating features | ABS-CF, PC-CF |
| Sand-casting patterns and core boxes | Ambient | Abrasion resistance, draft, shrinkage allowance | ABS-CF, PETG-CF, PC-CF |
| Concrete formwork | Ambient, alkaline concrete, hydrostatic pressure | Pressure capacity, release, reuse count | PETG-GF, PP-GF, recycled ABS or PETG |
| Low-volume injection, blow, or rotational mold inserts | High pressure or temperature | Rarely a good fit for LFAM, treat as exploratory [Speculation] | n/a |

### Material Selection for Tooling

The governing rule is that the maximum tool temperature in service must stay below the polymer's temperature limit under load, with a margin:

$$T_{use,max} \le T_{HDT} - \Delta T_{margin}$$

where $T_{HDT}$ is the heat deflection temperature (or, for amorphous polymers, the glass transition temperature $T_g$ as a conservative proxy) and $\Delta T_{margin}$ is a safety margin. A margin of 20–30 K is a common starting point [Inference: set from supplier data and qualification tests]. Modulus falls as the tool approaches its limit, so a tool carrying vacuum or autoclave loads needs a larger margin than an unloaded fixture.

| Filled matrix | Approx. transition | Indicative tool ceiling with margin [Inference] | Notes |
| --- | --- | --- | --- |
| PETG-CF | $T_g$ about 80 °C | About 50–60 °C | Easy to print, low-temperature layup and forming |
| ABS-CF | $T_g$ about 105 °C | About 75–85 °C | Common prototype and trim-fixture material, attacked by styrene |
| PC-CF, PC/ABS-CF | $T_g$ about 147 °C | About 110–125 °C | Higher heat resistance, must be dried |
| PSU, PPSU, PES-CF | $T_g$ about 185–225 °C | About 150–190 °C [Unverified: pellet availability varies] | Candidate high-temperature tooling polymers |
| PEI-CF | $T_g$ about 217 °C | Up to about 180 °C | Widely cited for autoclave-adjacent tooling, needs thorough drying |
| PPS-CF | $T_m$ about 280 °C, $T_g$ about 90 °C | About 150–180 °C [Unverified: crystallinity-dependent] | Chemical resistance, semi-crystalline shrinkage |
| PEEK-CF, PEKK-CF | $T_m$ about 305–343 °C | Above 180 °C | Highest performance and cost, needs heated build environment |

**Selection checklist**

1. Highest temperature in the cure or forming cycle, including resin exotherm in thick laminates.
2. Pressure or vacuum load, and the tool's required stiffness at that temperature.
3. Resin and release-agent compatibility (see the sealing section).
4. Required CTE match to the part, and acceptable compensation effort.
5. Print feasibility: melt temperature, bed or chamber heating, and drying needs.
6. Tool life target and number of cycles.

### Tool Design Rules

(A printed layup tool in cross-section is shown in the SVG below.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 450" width="800" height="450" font-family="Arial, sans-serif" font-size="13">
<rect width="800" height="450" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Printed Layup Tool Cross-Section (svg_diagram)</text>
<rect x="80" y="320" width="640" height="18" fill="#9aa5b1" stroke="#444444" stroke-width="2" />
<rect x="50" y="190" width="50" height="16" fill="#f3f0e8" stroke="#444444" stroke-width="2" />
<rect x="700" y="190" width="50" height="16" fill="#f3f0e8" stroke="#444444" stroke-width="2" />
<path d="M100,320 L100,170 Q400,90 700,170 L700,320 Z" fill="#f3f0e8" stroke="#444444" stroke-width="3" />
<path d="M100,170 Q400,90 700,170 L700,190 Q400,110 100,190 Z" fill="#f6c6a8" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" />
<path d="M100,204 Q400,124 700,204" fill="none" stroke="#8a7a5a" stroke-width="2" stroke-dasharray="3,3" />
<g stroke="#8a7a5a" stroke-width="6">
<line x1="180" y1="320" x2="180" y2="186" />
<line x1="260" y1="320" x2="260" y2="173" />
<line x1="340" y1="320" x2="340" y2="166" />
<line x1="460" y1="320" x2="460" y2="166" />
<line x1="540" y1="320" x2="540" y2="173" />
<line x1="620" y1="320" x2="620" y2="186" />
</g>
<rect x="355" y="290" width="90" height="30" fill="#ffffff" stroke="#444444" stroke-width="2" />
<path d="M100,190 Q400,110 700,190" fill="none" stroke="#1b5e20" stroke-width="3" />
<g fill="#ffffff" stroke="#333333" stroke-width="1.5">
<circle cx="400" cy="140" r="10" />
<circle cx="560" cy="161" r="10" />
<circle cx="260" cy="240" r="10" />
<circle cx="100" cy="250" r="10" />
<circle cx="400" cy="305" r="10" />
<circle cx="660" cy="329" r="10" />
<circle cx="75" cy="198" r="10" />
</g>
<g fill="#222222" font-size="12" font-weight="bold" text-anchor="middle">
<text x="400" y="144">1</text>
<text x="560" y="165">2</text>
<text x="260" y="244">3</text>
<text x="100" y="254">4</text>
<text x="400" y="309">5</text>
<text x="660" y="333">6</text>
<text x="75" y="202">7</text>
</g>
<g fill="#222222">
<text x="60" y="372">1 Machining stock (removed by CNC)</text>
<text x="60" y="390">2 Final tool surface (machined, sealed, coated)</text>
<text x="60" y="408">3 Internal ribs aligned to the load path</text>
<text x="60" y="426">4 Printed outer skin</text>
<text x="430" y="372">5 Fork or crane pocket</text>
<text x="430" y="390">6 Steel base frame or trolley</text>
<text x="430" y="408">7 Flange with vacuum seal land</text>
</g>
</svg>

| Design parameter | Guidance [Inference: starting values, validate per material and machine] |
| --- | --- |
| Face skin thickness | Several bead widths after stock removal, commonly 10–25 mm total, so machining never exposes internal voids |
| Internal structure | Cross-ribs or a grid under the face, spacing set by the face stiffness and load, with ribs printed along the bead direction |
| Rib and wall thickness | An integer multiple of bead width, at least 1–2 bead widths |
| Machining stock | Stair-step cusp height plus dimensional and warp allowance, typically a few millimeters up to about 10 mm |
| Overhang | About 30–45° from vertical without support, steeper with tilted or robotic deposition or removable support |
| Corner radii | At least about one bead width on inside corners, avoid sharp convex corners that create seams and stress concentrations |
| Flange | Wide enough for sealant tape, vacuum ports, and bag pleats, commonly 75–150 mm |
| Base interface | Steel frame or trolley, fork pockets, rated lifting points, slotted holes that permit thermal expansion |
| Datums and locators | Machined after printing, never rely on as-printed surfaces for dowel or locating features |
| Inserts and ports | Metal inserts for thermocouples, vacuum ports, and fasteners, mechanically retained rather than relying only on bonding in the weak Z direction |
| Segmentation | Split tools larger than the build volume at low-stress locations, with keyed, bonded, and bolted joints |

### Dimensional Compensation and Thermal Expansion Mismatch

A part cured on a tool at elevated temperature is locked to the tool's size at that temperature, then shrinks on cooling according to its own CTE. The final part dimension is therefore not the tool's room-temperature dimension. For a tool with CTE $\alpha_{tool}$ and a part with CTE $\alpha_{part}$, cured at temperature $T_{cure}$ and measured at $T_{room}$, with $\Delta T = T_{cure} - T_{room}$, the tool scale factor that yields the nominal part dimension is:

$$s = \frac{1}{(1+\alpha_{tool}\Delta T)(1-\alpha_{part}\Delta T)} \approx 1 - (\alpha_{tool}-\alpha_{part})\Delta T$$

The differential expansion over a tool length $L$ is:

$$\Delta L \approx (\alpha_{tool}-\alpha_{part})\,L\,\Delta T$$

Because a printed tool is anisotropic, $\alpha_{tool}$ takes different values along the bead, across the bead, and through the layers, so the scale factor is applied **per axis**. Measure the tool CTE from coupons cut at 0°, 90°, and Z with thermomechanical analysis (for example ASTM E831 or ISO 11359-2) or push-rod dilatometry (ASTM E228).

The simple model ignores resin cure shrinkage, tool-part interaction, spring-in of the laminate, partial cure at the moment of locking, and temperature gradients. Treat the scale factor as a first correction, then refine it using measured first-article parts.

**Example:** A 3000 mm carbon-fiber laminate with $\alpha_{part} = 3\times10^{-6}$ /K is cured at 80 °C and measured at 20 °C. Compute the tool scale factors for an isotropic tool CTE and for an anisotropic printed tool. All inputs are assumed values.

```python
L0 = 3000.0                      # mm, nominal part dimension
a_part = 3e-6                    # 1/K, assumed laminate CTE
T_room, T_cure = 20.0, 80.0
dT = T_cure - T_room

def tool_scale(a_tool):
    return 1.0 / ((1 + a_tool * dT) * (1 - a_part * dT))

a_iso = 20e-6
s = tool_scale(a_iso)
L_tool = L0 * s
L_cure = L_tool * (1 + a_iso * dT)
L_part = L_cure * (1 - a_part * dT)

print(f"{'Linear estimate (a_tool - a_part)*dT':<38}: {(a_iso - a_part) * dT * 1e6:.0f} ppm")
print(f"{'Tool scale factor':<38}: {s:.6f}")
print(f"{'Tool length at 20 C':<38}: {L_tool:.3f} mm (reduction {L0 - L_tool:.3f} mm)")
print(f"{'Tool length at cure temperature':<38}: {L_cure:.3f} mm")
print(f"{'Part length after cooling to 20 C':<38}: {L_part:.3f} mm")

for axis, a in (("along bead (x)", 15e-6),
                ("across bead (y)", 40e-6),
                ("through layers (z)", 70e-6)):
    sa = tool_scale(a)
    print(f"{axis:<20}: scale = {sa:.6f}, tool length = {L0 * sa:.3f} mm")
```

**Output**

```text
Linear estimate (a_tool - a_part)*dT  : 1020 ppm
Tool scale factor                     : 0.998981
Tool length at 20 C                   : 2996.944 mm (reduction 3.056 mm)
Tool length at cure temperature       : 3000.540 mm
Part length after cooling to 20 C     : 3000.000 mm
along bead (x)      : scale = 0.999281, tool length = 2997.842 mm
across bead (y)     : scale = 0.997785, tool length = 2993.356 mm
through layers (z)  : scale = 0.995997, tool length = 2987.991 mm
```

The tool is built about 3 mm short over 3 m so that it reaches the nominal size at cure temperature. The anisotropic case shows why an isotropic scale factor misrepresents a printed tool, since the compensation differs by several millimeters between the bead direction and the layer direction. Other tool materials for comparison (indicative CTE in ppm/K): aluminum about 22–24, steel about 11–13, invar about 1–2, carbon-fiber/epoxy tooling about 2–5, and printed carbon-filled polymers about 10–30 or more along the bead.

### Printing Strategy: Stair-Stepping, Stock Allowance, and Segmentation

Layer-by-layer deposition leaves a **stair-step** on sloped surfaces. For flat-sided layers of height $h$ on a surface inclined at angle $\theta$ from horizontal, the worst-case cusp height normal to the surface is approximately:

$$c \approx h\cos\theta$$

Real beads have rounded edges, so the actual cusp is smaller. Shallow surfaces (small $\theta$) are the worst case. The required machining stock must cover the cusp plus dimensional error and warp:

$$t_{stock} \ge c_{max} + \delta_{dim} + \delta_{warp}$$

Tool mass and print time follow from the effective solid fraction $\phi$ of the envelope (shell, ribs, and infill):

$$m_{tool} = \phi\,V_{env}\,\rho_c \qquad t_{print} = \frac{m_{tool}+m_{stock}}{\dot{m}}$$

where $\rho_c$ is composite density and $\dot{m}$ is deposition rate. The face of a tool supported by ribs and walls carries vacuum or pressure load, so the compressive stress on the supporting structure is:

$$\sigma_c = \frac{p}{\phi_s}$$

where $p$ is the differential pressure on the face and $\phi_s$ is the fraction of the plan area occupied by load-bearing walls and ribs.

**Example:** A 3.0 m × 1.5 m × 0.6 m layup tool with 15% effective solid fraction is printed in 20 wt% CF-ABS ($\rho_c \approx 1150$ kg/m³) at 18 kg/h, with 5 mm layers and a 20° surface slope. Assumed allowances are 1.5 mm dimensional error and 2.0 mm warp. Prices and rates are illustrative.

```python
import math

env = (3.0, 1.5, 0.6)              # m
solid_frac = 0.15
rho = 1150.0                       # kg/m^3
face_area = 3.0 * 1.5              # m^2
h_layer, theta = 5.0, 20.0         # mm, deg from horizontal
dim_err, warp = 1.5, 2.0           # mm (assumed)
rate = 18.0                        # kg/h
mat_cost, mach_cost = 6.0, 80.0    # USD/kg, USD/h (assumed)
p, support = 0.1, 0.10             # MPa vacuum, fraction of plan area carried by ribs
allow = 15.0                       # MPa, assumed derated compressive allowable

cusp = h_layer * math.cos(math.radians(theta))
stock = cusp + dim_err + warp
m_body = env[0] * env[1] * env[2] * solid_frac * rho
m_stock = face_area * stock / 1000 * rho
m_tot = m_body + m_stock
t_print = m_tot / rate
sigma = p / support

print(f"{'Cusp height at 20 deg':<34}: {cusp:.2f} mm")
print(f"{'Machining stock thickness':<34}: {stock:.2f} mm")
print(f"{'Body mass':<34}: {m_body:.1f} kg")
print(f"{'Stock mass removed':<34}: {m_stock:.1f} kg ({m_stock / m_tot * 100:.1f}% of printed mass)")
print(f"{'Total printed mass':<34}: {m_tot:.1f} kg")
print(f"{'Print time at 18 kg/h':<34}: {t_print:.1f} h")
print(f"{'Material cost':<34}: {m_tot * mat_cost:,.0f} USD")
print(f"{'Machine cost':<34}: {t_print * mach_cost:,.0f} USD")
print(f"{'Printed cost before machining':<34}: {m_tot * mat_cost + t_print * mach_cost:,.0f} USD")
print(f"{'Rib compressive stress (vacuum)':<34}: {sigma:.2f} MPa")
print(f"{'Safety factor vs 15 MPa (assumed)':<34}: {allow / sigma:.1f}")
```

**Output**

```text
Cusp height at 20 deg             : 4.70 mm
Machining stock thickness         : 8.20 mm
Body mass                         : 465.8 kg
Stock mass removed                : 42.4 kg (8.3% of printed mass)
Total printed mass                : 508.2 kg
Print time at 18 kg/h             : 28.2 h
Material cost                     : 3,049 USD
Machine cost                      : 2,259 USD
Printed cost before machining     : 5,308 USD
Rib compressive stress (vacuum)   : 1.00 MPa
Safety factor vs 15 MPa (assumed) : 15.0
```

These figures show how stock allowance drives wasted material and how little load plain vacuum puts on a well-ribbed tool. They do not include machining, sealing, labor, or the frame. Pressurized processes, elevated temperature (which cuts modulus and compressive allowable), and creep reduce the margin, so verify against temperature-dependent test data. In an autoclave, pressure acts on all external surfaces, so the loading is largely hydrostatic. The face-load check applies mainly to vacuum-bag, pressed, and sealed-cavity cases.

### Print-and-Trim Workflow

Many gantry and robotic LFAM systems combine a pellet extruder and a spindle or router, so the tool is printed oversize and trimmed on the same machine without re-fixturing. This preserves a single coordinate frame, which improves surface-to-datum accuracy. Capabilities vary by machine vendor and software version.

```mermaid
flowchart TD
    A["Part geometry and cure or process cycle"] --> B["Select tool material: temperature, CTE, cost"]
    B --> C["Tool CAD: surface, flange, ribs, ports, stock"]
    C --> D["Apply per-axis thermal compensation scale factors"]
    D --> E{"Fits build volume?"}
    E -- "No" --> F["Segment tool and plan bonded joints"]
    E -- "Yes" --> G["Slice and print oversize near-net shape"]
    F --> G
    G --> H["Cool, stress relieve, bake-out if required"]
    H --> I["CNC machine surface and datum features"]
    I --> J["Seal and coat, then cure"]
    J --> K["Vacuum leak test and dimensional scan"]
    K --> L{"Pass?"}
    L -- "No" --> M["Reseal, rework, or reprint segment"]
    M --> K
    L -- "Yes" --> N["Release to production with tool log"]
    N --> O["Periodic re-inspection, end-of-life shred and recycle"]
```

**Machining notes for filled polymers**

- Reinforced printed material is abrasive. Use sharp carbide or diamond-coated or polycrystalline diamond tooling, and replace it on a schedule.
- Control heat. Polymer smears or melts if feed rate is too low or tooling is dull, so use air blast or vacuum extraction rather than flood coolant unless the material and coating tolerate it.
- Use climb milling and light finishing passes to limit fiber pull-out and edge chipping.
- Machining dust from carbon or glass fiber is a respiratory and electrical hazard. Use local exhaust, filtered collection, and appropriate protective equipment.

### Sealing, Vacuum Integrity, and Surface Finishing

A printed surface has inter-bead porosity and interlayer leak paths. A machined face exposes the internal bead boundaries, so sealing is mandatory for vacuum processes.

| Sealing or finishing approach | Purpose | Notes |
| --- | --- | --- |
| Epoxy or vinyl ester sealing coat | Fill porosity and give a sandable, vacuum-tight surface | Compatible with many resins, apply thin coats and sand between coats |
| Tooling gelcoat | Durable, polishable working surface | Match to the tool's maximum temperature |
| Sprayed polyurethane or polyurea | Fast, flexible sealing for large areas | Check heat resistance and release behavior |
| Tooling prepreg skin or laminated skin | Structural, vacuum-tight surface on a machined core | Needs its own cure cycle, improves CTE near the surface |
| Semi-permanent release system | Allows repeated demolding | Must be compatible with the sealer and resin |
| Sanding and polishing | Surface smoothness for cosmetic parts | Progress through grits, set the target roughness by part class |

**Chemical compatibility.** ABS is attacked by styrene, so a styrene-containing polyester or vinyl ester resin can soften or craze an unprotected ABS tool surface. A cured barrier coat is required. Other amorphous polymers have their own solvent sensitivities, so check the resin and cleaning solvents against the tool polymer.

**Moisture and volatiles.** Hygroscopic polymers (PA, PC, PEI, PETG) release absorbed water on heating, which can blister coatings or create porosity in the part. Bake out the tool before sealing and before first use, and store it dry.

**Leak testing.** Seal a bag over the tool surface, pull vacuum, isolate the pump, and watch the pressure rise. For an enclosed volume $V$, the leak flow is:

$$Q_L = V\,\frac{\Delta p}{\Delta t}$$

Acceptance thresholds are set by the process specification, for example a small pressure rise over five minutes [Unverified: thresholds vary by customer and process]. Repeat the test after thermal cycling, since heating and cooling can open leak paths.

### Thermal Behavior and Mechanical Loads on Tools

**Heat-up lag.** A tool's thermal response is governed by its thermal diffusivity $\alpha_{th}$ and section thickness $L$:

$$t_{th} \approx \frac{L^2}{\alpha_{th}}, \qquad \alpha_{th} = \frac{k}{\rho c_p}$$

For an ABS-class polymer with $k \approx 0.17$ W/m·K, $\rho \approx 1050$ kg/m³, and $c_p \approx 1400$ J/kg·K, $\alpha_{th} \approx 1.2\times10^{-7}$ m²/s, or about 0.12 mm²/s. A 12 mm skin heated from one side has a time scale of roughly $144/0.12 \approx 1200$ s, about 20 minutes [Inference: order-of-magnitude estimate, carbon fiber raises conductivity along the fibers]. Polymer tools respond slowly, so oven cure cycles and ramp rates may need adjustment to keep the part and tool close in temperature.

**Heated tools.** Printed or embedded heating and cooling channels, embedded heating elements, or heated base plates can control tool temperature. Sealing printed internal channels against leakage through the weak Z direction is a design challenge [Inference].

**Resin exotherm.** Thick laminates can overshoot the nominal cure temperature. Check the peak temperature against the tool's ceiling.

**Creep.** Sustained load at elevated temperature produces creep. Design with a reduced modulus and allowable stress at the highest service temperature, and check tool flatness periodically.

**Bake-out and first-use.** Run the first thermal cycle without a part when possible, so any distortion, outgassing, or sealer failure appears before it damages a laminate.

### Process-Specific Notes

#### Composite Layup, Infusion, and Prepreg Molds

Match the tool's usable temperature to the full cure schedule, compensate CTE mismatch per axis, and seal and bake out the surface. For infusion, verify vacuum integrity over the full flange perimeter, and design the flange with a clear seal land and room for resin inlets and vents. For autoclave use, avoid trapped air in sealed cavities of the tool, since expanding gas can damage it, and provide vents. Printed PEI, PPS, and PEEK-based tools are the usual candidates for elevated-temperature cures [Unverified: qualification depends on the cure cycle].

#### Thermoforming and Vacuum Forming

Printed tools suit short runs and prototypes. Drill or print vent holes of roughly 0.5–1 mm at low points and corners of the tool [Inference]. Tool temperature affects sheet cooling and surface finish, and a sealed surface may be needed if the tool is also used as a vacuum chamber.

#### Trim, Drill, and Check Fixtures

These are the most mature LFAM tooling application. They run at ambient temperature, do not need vacuum tightness, and value stiffness, machinable datums, and quick turnaround. Machine datums and locating features after printing. A well-known demonstration is the Oak Ridge National Laboratory and Boeing trim-and-drill tool for the 777X wing, printed in carbon-fiber-filled ABS on a Big Area Additive Manufacturing system [Unverified: reported dimensions and print time vary by source].

#### Sand-Casting Patterns and Core Boxes

Printed polymer patterns replace wood or machined patterns for short runs. Scale the pattern by the metal's solidification shrinkage so that the cast dimension meets nominal:

$$L_{pattern} = L_{cast}(1+\varepsilon_{shrink})$$

Typical shrinkage allowances are on the order of 1% for gray iron, about 1.3% for aluminum alloys, and about 2% for steels, though they depend on alloy and casting geometry [Unverified: confirm with foundry practice]. Add machining allowance and draft (often 1–3°), seal the surface against moisture and sand, and expect abrasion wear on high-contact surfaces.

#### Concrete Formwork

Fresh concrete exerts approximately hydrostatic pressure at the base of a fast pour:

$$p = \rho_c\,g\,h$$

With $\rho_c \approx 2400$ kg/m³, the pressure is about 23.5 kPa per meter of head, so a 1.2 m pour gives about 28 kPa. Pressure design standards (for example ACI 347 or DIN 18218) account for rate of rise, temperature, and concrete type, so use them for real designs. A face wall spanning between supports at spacing $s$ with thickness $t$ sees bending stress per unit width:

$$\sigma = \frac{3\,p\,s^2}{4\,t^2}$$

For $p = 0.028$ MPa, $s = 300$ mm, and $t = 12$ mm, $\sigma \approx 13$ MPa. Reducing spacing to $s = 200$ mm cuts this to about 5.9 MPa. In a vertical printed wall, beads run horizontally, so the bending of a face wall spanning vertically between horizontal ribs produces stress **across layer interfaces**. This is the weak, weld-limited direction, so orient ribs and spans so that bending stress runs along the beads where possible, or derate the allowable stress. Alkaline concrete (pH around 12–13) and release agents must be compatible with the polymer, and a seal coat improves release and reuse count.

### Inspection, Qualification, and Tool Life

| Method | Purpose |
| --- | --- |
| Laser tracker, structured-light, or CMM scan against CAD | Verify surface profile and datum positions at room temperature |
| Scan or measurement at elevated temperature | Confirm thermal compensation, since room-temperature accuracy does not guarantee cure-temperature accuracy |
| Vacuum decay test | Confirm vacuum integrity before use and after thermal cycling |
| TMA or dilatometry on coupons | Measure CTE at 0°, 90°, and Z for compensation |
| Surface roughness measurement | Confirm the sealed surface meets the part class |
| Moisture check or bake-out record | Prevent outgassing and blistering |
| Mechanical tests on specimens cut from a printed block | Check stiffness and strength at multiple orientations and temperatures |
| Tool log | Record cure cycles, peak temperature, repairs, and re-inspection dates |

Define an end-of-life criterion before first use, such as loss of vacuum integrity that cannot be repaired, surface wear beyond tolerance, or measured distortion beyond the part's allowable profile.

### Tooling Failure Modes

| Symptom | Likely cause | Typical remedy |
| --- | --- | --- |
| Leaking under vacuum | Inter-bead porosity, weak layer welds, joint leaks | Thicker seal coat or skin, higher compression during print, reseal joints |
| Tool distorts after cure cycle | Operating too close to $T_g$ or HDT, creep, uneven heating | Higher-temperature polymer, more margin, thicker ribs |
| Part dimensions off after cooling | Uncompensated CTE mismatch | Per-axis scale factors, first-article correction |
| Surface blisters | Moisture or volatiles in the printed polymer | Bake-out before sealing, store dry |
| Surface softening or crazing | Resin or solvent attack (for example styrene on ABS) | Barrier coat, compatible resin |
| Layer lines print through to part | Insufficient machining or sealing | More stock, finer finishing, filler primer |
| Delamination between layers | Weak Z welds under vacuum, pressure, or thermal stress | Better thermal management during print, redesign load path, thicker skin |
| Warping during print | Anisotropic shrinkage, thermal gradient | Heated bed or enclosure, adjust toolpath orientation and layer time |
| Release failure | Incompatible or worn release system | Reapply a compatible semi-permanent release, polish surface |
| Cracking at corners or inserts | Stress concentration at sharp corners or rigid inserts | Add radii, retain inserts mechanically with compliance |

### Tooling Economics

| Tool material | CTE (ppm/K, indicative) | Cost and lead time | Typical limitation |
| --- | --- | --- | --- |
| Machined tooling board or foam | Tens of ppm/K | Low cost, short lead time | Low temperature, limited life |
| Printed reinforced polymer (LFAM) | About 10–30 or more, direction-dependent | Moderate cost, short lead time | Sealing, temperature ceiling, creep, wear |
| Aluminum | About 22–24 | Higher cost, medium lead time | Mismatch with low-CTE composites |
| Steel | About 11–13 | High cost, long lead time | Mass, cost |
| Carbon-fiber/epoxy tooling | About 2–5 | High cost, long lead time | Needs a master, lifetime tied to cycling |
| Invar | About 1–2 | Highest cost, long lead time | Cost, mass, material availability |

All entries are order-of-magnitude comparisons [Unverified: vary with supplier, size, and region]. A simple decision metric is tool cost per part:

$$c_{tool/part} = \frac{C_{tool}}{N_{life}}$$

where $C_{tool}$ is total tool cost (print, machining, sealing, labor, frame) and $N_{life}$ is the number of parts the tool delivers before replacement. LFAM tooling wins when volume is low, geometry is large or complex, lead time is critical, or the cure temperature fits the polymer. Conventional tooling wins when volume is high or tolerances and temperature demand exceed what printed polymer holds.

### Furniture: Design Principles

#### Process-Driven Aesthetics

In large-format furniture, the bead width and layer height set a visible rhythm, often with bead widths of roughly 6–20 mm [Inference: machine and nozzle dependent]. Designers usually treat this texture as a feature. Parametric and generative design tools produce continuous, flowing shapes that suit continuous toolpaths.

Pellet extruders usually have a lag in starting and stopping flow, because pressure in the melt must build and bleed off. Toolpaths therefore favor continuous deposition with few starts, stops, and travel moves. Spiral (vase-style) shells avoid seams entirely, and multi-bead walls or ribbed infill add stiffness where needed. Robotic six-axis and gantry heads can tilt the nozzle to print steeper overhangs and curved layers, which expands what is printable without supports.

#### Overhangs and Layer Time

An unsupported overhang is limited by how far each layer can step outward. If each layer may shift laterally by $\Delta$, the maximum overhang angle from vertical is:

$$\theta_{max} = \arctan\left(\frac{\Delta}{h}\right)$$

where $h$ is layer height. Practical limits are lower than a purely geometric estimate because the melt must support itself while cooling, so 30–45° is a common working range [Inference: material and cooling dependent]. Slender furniture features have small cross-sections and short layer times, so the previous layer may not cool before the next is deposited, which leads to slumping. The layer time is:

$$t_{layer} = \frac{P}{v}$$

where $P$ is path length per layer and $v$ is print speed. If $t_{layer}$ is below the minimum needed for cooling, reduce speed, add dwell, use cooling air, or print several parts at once.

#### Load Paths and Orientation

Furniture fails where stress crosses layer welds. A vertically printed leg has beads wrapping around it horizontally, so bending of the leg puts tension across the layers on its tension side. This is the weak direction, so favor compressive loading in vertical members, increase section size, or choose print orientations that place bead direction along the principal tensile stress. Seats and benches printed as horizontal hollow beams carry bending along the beads, which uses the stronger direction.

### Furniture: Materials

| Material | Typical furniture use | Considerations |
| --- | --- | --- |
| Recycled PETG, rPETG-GF | Indoor and outdoor seating, planters | Good surface, moderate heat resistance, dry before use |
| PP, PP-GF, recycled PP | Outdoor furniture, planters | Low cost, high shrinkage and warp, low surface energy for coatings |
| rHDPE | Street furniture, benches | High shrinkage, low melt strength, durable outdoors with UV stabilization |
| ASA, ASA-CF | Outdoor furniture, seating | UV-stable, good surface, cost higher than commodity grades |
| ABS, rABS | Indoor furniture, prototypes | Check UV exposure and legacy additives in recycled streams |
| PLA and bio-based blends | Indoor design pieces | Limited heat resistance and hydrolysis in humid or hot environments |
| PA, PA-GF | Structural elements, fittings | Hygroscopic, dimensional change with humidity |
| Wood-fiber or natural-fiber filled grades | Aesthetic, lower density | Limited processing temperature, moisture sensitivity |

For outdoor use, specify UV stabilization (carbon black or HALS-type stabilizers), and consider colorfastness. For public furniture, consider vandal resistance, cleanability, and flammability requirements.

### Furniture: Structural Checks and Environmental Movement

**Example:** A bench seat beam spans 1500 mm as a hollow rectangular section of 400 mm width and 80 mm height with 12 mm walls, under a uniformly distributed load of 2.4 kN (three seated occupants). A derated effective flexural modulus of 6000 MPa and a derated allowable bending stress of 15 MPa are assumed. The script also checks minimum layer time and outdoor thermal movement.

```python
# Bench beam check (simply supported, uniform load)
b, h, t = 400.0, 80.0, 12.0           # mm
bi, hi = b - 2 * t, h - 2 * t
I = (b * h**3 - bi * hi**3) / 12      # mm^4
L, W = 1500.0, 2400.0                 # mm, N
w = W / L                             # N/mm
E, allow = 6000.0, 15.0               # MPa (assumed, derated)
delta = 5 * w * L**4 / (384 * E * I)
M = w * L**2 / 8
sigma = M * (h / 2) / I

# Layer time
P, v, t_min = 2400.0, 60.0, 60.0      # mm, mm/s, s
t_layer = P / v

print(f"{'Section second moment I':<30}: {I:.3e} mm^4")
print(f"{'Midspan deflection':<30}: {delta:.2f} mm (L/{L / delta:.0f})")
print(f"{'Peak bending stress':<30}: {sigma:.2f} MPa")
print(f"{'Safety factor vs 15 MPa':<30}: {allow / sigma:.1f}")
print(f"{'Layer time at 60 mm/s':<30}: {t_layer:.1f} s")
print(f"{'Extra dwell for 60 s minimum':<30}: {max(0, t_min - t_layer):.1f} s")

# Outdoor thermal movement over a 2.0 m length and 60 K range (assumed CTE values)
print("Thermal expansion over 2.0 m and 60 K:")
for name, a in (("ASA, unfilled", 90e-6),
                ("CF-ASA along bead (est.)", 25e-6),
                ("PP, unfilled", 120e-6)):
    print(f"  {name:<28}: {2000.0 * a * 60.0:.2f} mm")
```

**Output**

```text
Section second moment I       : 1.156e+07 mm^4
Midspan deflection            : 1.52 mm (L/987)
Peak bending stress           : 1.56 MPa
Safety factor vs 15 MPa       : 9.6
Layer time at 60 mm/s         : 40.0 s
Extra dwell for 60 s minimum  : 20.0 s
Thermal expansion over 2.0 m and 60 K:
  ASA, unfilled               : 10.80 mm
  CF-ASA along bead (est.)    : 3.00 mm
  PP, unfilled                : 14.40 mm
```

The static check is comfortable, but real furniture sees dynamic loads (sitting down hard, standing, climbing), long-term creep, impact, and point loads, so test-based verification is required. Thermal movement of 10 mm or more over a 2 m run is large enough to require slotted fasteners, expansion gaps, or compliant joints for outdoor installations. The CTE values here are assumed illustrations.

### Furniture: Finishing, Joining, and Outdoor Performance

- **Surface options.** Leave the bead texture as printed, lightly sand it, apply filler primer and paint, or CNC-skim visible faces. Dark pigments and speckled recycled colors hide lot-to-lot variation.
- **Seams.** Spiral toolpaths and hidden seam placement reduce visible start-stop marks.
- **Joining and anchoring.** Use mechanical fasteners, threaded inserts, or embedded metal plates retained by geometry rather than adhesive alone, and keep them removable at end of life.
- **Drainage and freeze-thaw.** Outdoor furniture needs drain holes and shapes that avoid pooling water, since trapped water can crack hollow printed sections when frozen.
- **UV and weathering.** Use UV-stable grades and test colorfastness for the intended exposure.
- **Edges and safety.** Round exposed edges and avoid pinch and entrapment points as required by the applicable furniture standards.
- **Emissions.** For indoor use, consider volatile organic compound and odor behavior of the polymer, recycled content, and coatings.

### Furniture: Standards and Compliance

| Standard family | Scope |
| --- | --- |
| EN 1728, EN 12520, EN 16139 | Seating strength and durability test methods and requirements (domestic and non-domestic) |
| EN 12521, EN 15372 | Domestic and non-domestic table requirements |
| EN 581 series | Outdoor furniture (general safety, seating, tables) |
| ANSI/BIFMA X5.1, X5.4, X5.5 | Office chairs, lounge seating, and desk and table products |
| EN 1021, BS 5852 | Ignitability tests for upholstered furniture |
| ISO 14021 | Self-declared environmental claims such as recycled content |

Verify current editions and regional requirements, because they change and vary by jurisdiction and use setting (home, office, public space, outdoor). In-house reclaimed scrap may not count as recycled content under common claim definitions, so confirm the claim rules before marketing. Furniture printed in recycled material generally should not be used for contact with food unless the material is authorized for that use.

### Circularity for Tools and Furniture

- **Mono-material design.** Use one polymer family per object, and avoid permanently bonded foam, mixed polymers, and non-removable inserts.
- **Mechanical fastening.** Use removable fasteners so metal inserts and hardware can be separated at end of life.
- **Coatings.** Choose seal coats, gelcoats, and paints with end-of-life recovery in mind, because cured thermoset coatings contaminate regrind.
- **Marking.** Mark parts with polymer and filler identification, and record lot and heat-history data.
- **Recovery loop.** Machining stock, failed prints, and end-of-life tooling can be shredded, dried, and blended back into feedstock, subject to contamination and fiber-length limits.

### Safety and Handling

- **Lifting.** Tools weigh hundreds of kilograms or more, so use rated lifting points, fork pockets, and certified rigging.
- **Hot surfaces and ovens.** Tools and fresh prints are hot, and cure ovens and autoclaves carry pressure, thermal, and fire hazards.
- **Dust.** Machining and sanding filled polymers produces fine fiber and polymer dust that is a respiratory hazard and, for carbon fiber, an electrical-conductivity hazard. It can also form combustible dust mixtures in shredding and collection systems.
- **Chemicals.** Resins, solvents, release agents, and sealers need ventilation, protective equipment, and compatible storage.
- **Fumes.** Follow the safety data sheet for the polymer's emissions at melt temperature, especially for high-temperature polymers.

### Applications

- **Aerospace and automotive tooling:** trim and drill fixtures, check fixtures, assembly jigs, and layup molds for non-flight or prototype use. Flight hardware needs qualification beyond general datasheet properties.
- **Marine and wind energy:** hull and component molds, plugs, and sub-scale tooling.
- **Construction and architecture:** formwork for precast and cast-in-place concrete, decorative panels, and architectural elements.
- **Foundry:** patterns and core boxes for short runs.
- **Furniture and public space:** benches, seating, planters, tables, lighting, and installations in recycled or bio-based polymers. The robotic extrusion "Endless Chair" by Dirk Vander Kooij, printed from recycled refrigerator plastic, is an often-cited early example [Unverified: details approximate].
- **Vehicles and demonstrators:** large prototype bodies and structures, such as the carbon-fiber-filled ABS Strati car shown in 2014 [Unverified: details approximate].

### Emerging Directions

- **Integrated thermal management.** Printed or embedded heating and cooling channels in tools for uniform cure and shorter cycles [Speculation: leak-tight sealing of printed channels is a challenge].
- **Hybrid skins.** Printed polymer cores with laminated carbon-fiber skins for CTE and surface performance.
- **In-process measurement and digital twins.** Thermal and distortion prediction and closed-loop correction of tool dimensions [Speculation].
- **Continuous-fiber co-extrusion.** Placing continuous fiber in selected ribs or skins to improve stiffness and CTE [Speculation: maturity in large format is limited].
- **Recycled and bio-based tooling feedstocks** for short-run, low-temperature tools [Speculation].
- **Mass-customized furniture** driven by scanning, parametric design, and local on-demand printing.

**Key Points**

- LFAM tooling prints an oversize near-net-shape tool, then CNC machines, seals, and coats the working surface. Furniture often uses the printed surface directly.
- Tool temperature must stay below the polymer's usable limit with a margin, for example $T_{use,max} \le T_{HDT} - \Delta T_{margin}$.
- Printed tools are anisotropic, so thermal compensation uses per-axis scale factors derived from measured CTE rather than a single value.
- Stair-step cusp height $c \approx h\cos\theta$ plus dimensional and warp allowance sets machining stock.
- Printed surfaces are porous. Sealing, bake-out, and a vacuum decay test are required for vacuum processes, and resin compatibility (for example styrene on ABS) matters.
- Z-direction strength is weld-dominated, so orient ribs, spans, and load paths so that stress runs along the beads where possible.
- Furniture design is constrained by overhang limits, layer time, continuous toolpaths, and layer-weld load paths.
- Outdoor furniture needs UV-stable grades, drainage, and allowance for thermal movement of centimeters over meter-scale lengths.
- Verification against applicable furniture standards and process specifications is required, since datasheet values and the estimates here do not replace test data.
- All numeric values here are indicative and vary by material, machine, and process, so validate with printed specimens and first-article parts.

**Conclusion**

Large-format printing for tooling, molds, and furniture combines pellet extrusion's high deposition rate with a design discipline built around anisotropy, thermal behavior, and finishing. For tooling, success depends on matching polymer temperature capability to the process cycle, compensating thermal expansion by direction, leaving enough machining stock, and sealing the surface against both vacuum leakage and resin attack. For furniture, success depends on designing for continuous toolpaths, controlling layer time and overhangs, placing stress along the beads, and verifying strength and durability against the applicable standards. In both cases, measurement and first-article validation turn estimates into reliable practice, and planning for material recovery closes the loop at end of life.

**Related Topics**

- Reinforced pellet materials and fiber alignment
- Recycled feedstock and circular extrusion
- Thermal management and interlayer bonding in large-format printing
- Non-planar and robotic toolpath generation
- Hybrid additive and subtractive machining for tool finishing
- Vacuum infusion, prepreg, and autoclave processing fundamentals
- Thermal expansion measurement and tool compensation methods
- High-temperature thermoplastics (PEI, PPS, PEEK) for tooling
- Sealing, gelcoat, and release systems for printed tools
- Continuous-fiber co-extrusion in large format
- Furniture strength testing standards and structural verification
- Design for disassembly and end-of-life recovery of printed objects