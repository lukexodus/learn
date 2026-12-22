## Flat Suction Cups


A **flat suction cup** is a vacuum gripping element with a shallow, disc-like lip that is nearly planar before contact. It seals against a flat or gently curved surface and generates holding force from the pressure differential between the atmosphere and the reduced pressure inside the cup. Flat cups are the most widely used cup geometry in robotic end-effectors because they deliver high holding force, strong lateral (shear) capacity, and a stiff, position-accurate grip. This reference covers geometry, materials, holding-force physics, sizing, selection, mounting, surface interaction, failure modes, and integration for flat suction cups.

---

### Role and Characteristics

A flat cup differs from a bellows cup (convoluted, compliant in height) and from specialized cups (oval, deep-draw, foam-seal, and others). The flat geometry gives a short stroke and a stiff stack-up.

| Characteristic | Flat cup behavior | Implication |
| --- | --- | --- |
| Height compliance | Very small stroke, typically a few millimetres or less [Inference: product-dependent] | Needs accurate robot Z positioning or a spring-loaded plunger |
| Lateral stiffness | High; lip is supported by the body | Good resistance to shear and acceleration loads |
| Internal volume | Small | Fast evacuation, short pick response, low air use |
| Seal on flat surfaces | Excellent | Preferred for sheet metal, glass, plastic panels, boards, and smooth cartons |
| Seal on curved or uneven surfaces | Limited | Bellows or soft lip cups are better choices |
| Part positioning accuracy | High, since lip deflection is small | Suited to precise pick and place |
| Tolerance to tilt | Low to moderate | Large tilt opens a leak path at one edge |
| Wear surface | Sealing lip | Lip wear reduces seal quality before the cup fails visibly |

**Key Points**

- Flat cups favor stiffness, speed, and force over compliance.
- Their performance depends on the surface being flat, clean, and non-porous, or on the part's leakage being within the generator's capacity.
- A flat cup requires accurate approach geometry, because its lip cannot absorb much height or angle error.

---

### Terminology and Units

| Term | Meaning |
| --- | --- |
| Nominal diameter $D$ | Outer diameter of the sealing lip, usually the catalog size |
| Effective diameter $D_{eff}$ | Diameter of the area over which vacuum acts; varies with lip deflection and design |
| Effective area $A_{eff}$ | $\pi D_{eff}^2/4$ |
| Lip (sealing lip) | Outer ring that contacts the workpiece |
| Support structure | Ribs, rings, or webs inside the cup that prevent collapse under vacuum |
| Shore hardness | Elastomer hardness scale (Shore A for most cup materials) |
| Stroke | Axial deflection available before the cup bottoms out |
| Vacuum port | Fitting connecting the cup to the vacuum line |
| Safety factor $SF$ | Ratio of theoretical to required holding force |

All gas-law and flow work uses **absolute** pressure:

$$p_{abs} = p_{atm} + p_{gauge}$$

with $p_{atm} \approx 101.3$ kPa. Vacuum levels are expressed as negative gauge pressure (for example, −60 kPa gauge ≈ 41.3 kPa abs).

---

### Geometry and Anatomy

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" font-family="Arial, Helvetica, sans-serif" font-size="13">

<title>Flat Suction Cup Anatomy, Cross-Section (svg_diagram)</title>

<rect width="900" height="360" fill="`#ffffff`" />

<text x="450" y="24" text-anchor="middle" font-weight="bold" font-size="16" fill="`#111111`">Flat Suction Cup Anatomy, Cross-Section (svg_diagram)</text>

<rect x="160" y="270" width="480" height="24" fill="`#d9d9d9`" stroke="`#222222`" stroke-width="2" />

<text x="400" y="312" text-anchor="middle" fill="`#111111`">Workpiece surface</text>

<path d="M 200 270 L 230 200 L 570 200 L 600 270 Z" fill="`#e8f0fe`" stroke="`#222222`" stroke-width="2" />

<path d="M 230 200 L 570 200 L 540 150 L 260 150 Z" fill="`#fff4e0`" stroke="`#222222`" stroke-width="2" />

<rect x="370" y="90" width="60" height="60" fill="`#eeeeee`" stroke="`#222222`" stroke-width="2" />

<line x1="400" y1="60" x2="400" y2="90" stroke="`#222222`" stroke-width="3" />

<line x1="270" y1="270" x2="290" y2="215" stroke="`#888888`" stroke-width="2" />

<line x1="330" y1="270" x2="340" y2="215" stroke="`#888888`" stroke-width="2" />

<line x1="470" y1="270" x2="460" y2="215" stroke="`#888888`" stroke-width="2" />

<line x1="530" y1="270" x2="510" y2="215" stroke="`#888888`" stroke-width="2" />

<line x1="200" y1="340" x2="600" y2="340" stroke="`#222222`" stroke-width="1.5" />

<line x1="200" y1="334" x2="200" y2="346" stroke="`#222222`" stroke-width="1.5" />

<line x1="600" y1="334" x2="600" y2="346" stroke="`#222222`" stroke-width="1.5" />

<text x="400" y="334" text-anchor="middle" fill="`#111111`">Nominal diameter D</text>

<text x="700" y="100" fill="`#111111`">Vacuum port and fitting</text>

<line x1="695" y1="96" x2="432" y2="115" stroke="`#555555`" stroke-width="1" />

<text x="700" y="170" fill="`#111111`">Cup body (upper section)</text>

<line x1="695" y1="166" x2="545" y2="175" stroke="`#555555`" stroke-width="1" />

<text x="700" y="225" fill="`#111111`">Sealing lip (contact ring)</text>

<line x1="695" y1="221" x2="590" y2="262" stroke="`#555555`" stroke-width="1" />

<text x="100" y="225" text-anchor="end" fill="`#111111`">Internal support ribs</text>

<line x1="104" y1="221" x2="272" y2="240" stroke="`#555555`" stroke-width="1" />

<text x="400" y="250" text-anchor="middle" fill="`#111111`">Vacuum chamber</text>

</svg>

#### Key Geometric Features

| Feature | Function | Design effect |
| --- | --- | --- |
| Lip width | Contact band that makes the seal | A wide lip spreads load and resists leakage on slightly rough surfaces; a narrow lip concentrates sealing pressure |
| Lip angle and profile | Sets how the lip deflects on contact | Shallow angle gives a stiffer, flatter seal; steeper angle gives more compliance |
| Internal ribs or support rings | Prevent the lip from collapsing inward under vacuum | Maintain $A_{eff}$ and prevent seal lift; also add dead volume |
| Wall thickness | Sets stiffness and wear life | Thick walls resist deformation but need more contact force to seal |
| Port position | Central or offset | Central is standard; offset ports allow compact layouts |
| Mounting thread | Fixed to a fitting, plunger, or manifold | Must match the gripper structure |

#### Variants of the Flat Cup Family

| Variant | Description | Typical use |
| --- | --- | --- |
| Standard flat cup (round) | Shallow disc, plain lip | General sheet and panel handling |
| Flat cup with ribbed (support) interior | Radial ribs inside the cup | Stronger grip on smooth parts; prevents deformation |
| Flat cup with textured or grooved lip | Pattern on the contact face | Reduced slip on oily or wet surfaces; may leak more on very smooth parts |
| Oval or rectangular flat cup | Elongated footprint | Long narrow parts; extrusions; boards |
| Flat cup with double lip | Two concentric sealing rings | Redundant sealing; improved leak tolerance |
| Low-profile flat cup with plunger mount | Cup on a spring-loaded stem | Compensates for height variation |
| Flat cup with swivel or ball joint | Cup pivots on a mount | Accommodates small tilt angles |
| Flat cup with integrated filter or flow limiter | Fitting holds a screen or valve | Contamination protection; open-cup tolerance |

---

### Materials

Cup material selects hardness, wear, grip, temperature range, chemical resistance, and marking behavior.

| Material | Typical hardness (Shore A) [Inference: typical, vendor-dependent] | Strengths | Limitations |
| --- | --- | --- | --- |
| Nitrile rubber (NBR) | ~50 to 70 | Good wear resistance; oil resistance; general-purpose; economical | Limited ozone, UV, and weather resistance; may leave marks |
| Natural rubber | ~40 to 60 | High grip, soft lip | Poor oil and ozone resistance |
| Silicone (VMQ) | ~40 to 60 | Wide temperature range; soft; non-marking variants; food-grade grades available | Lower wear and tear resistance; can attract dust |
| Polyurethane (PU) | ~60 to 95 | Excellent abrasion resistance and cut resistance; high stiffness; long life | Less compliant; can harden with age or heat; hydrolysis in hot humid conditions [Inference: grade-dependent] |
| Fluoroelastomer (FKM, Viton) | ~60 to 80 | High-temperature and chemical resistance | Higher cost; less grip |
| Ethylene propylene (EPDM) | ~50 to 70 | Weather, ozone, and steam resistance | Poor oil resistance |
| Chloroprene (CR) | ~50 to 70 | Balanced oil, weather, and ozone resistance | Moderate compared with specialized materials |
| Conductive or antistatic rubber (NBR, silicone, or PU grades) | Varies | Dissipates electrostatic charge; protects electronics | Often marks or stains; confirm resistivity range |
| Non-marking (light-colored) grades | Varies | Leaves no visible marks on glossy, painted, or clean parts | May be less wear-resistant |

#### Material Selection Considerations

- **Softer lip** conforms to roughness and gives a better seal, but wears faster and has lower lateral stiffness.
- **Harder lip** resists wear and deflection, and suits high-acceleration moves on smooth parts, but needs a flatter, cleaner surface to seal.
- **Temperature** limits vary with grade. Silicone and FKM tolerate higher temperatures than NBR and natural rubber. Confirm the rated range with the manufacturer.
- **Chemical exposure** (oils, coolants, cleaning agents) must be matched to elastomer compatibility.
- **Marking** is a function of both material and compound. If cosmetic damage is a concern, test on sample parts.
- **Food and pharmaceutical use** requires materials with the relevant compliance declarations (for example, FDA or EU food-contact statements where applicable). Verify per product.

---

### Holding Force Physics

#### Theoretical Holding Force

The vertical force a single flat cup generates, to first order, is the pressure differential times the effective area:

$$F_{th} = \Delta p \cdot A_{eff}, \qquad \Delta p = p_{atm} - p_{cup}, \qquad A_{eff} = \frac{\pi D_{eff}^2}{4}$$

For $n$ cups sharing the load:

$$F_{th,total} = n\,\Delta p\,A_{eff}$$

**Example**

A 50 mm effective diameter cup at −60 kPa gauge ($\Delta p = 60$ kPa):

$$A_{eff} = \frac{\pi (0.050)^2}{4} \approx 1.963\times10^{-3}\ \text{m}^2, \qquad F_{th} = 60{,}000 \cdot 1.963\times10^{-3} \approx 117.8\ \text{N}$$

This is the force available in perfectly sealed, ideal conditions. Real holding force is lower, since the effective diameter is smaller than the nominal diameter and seal quality varies.

#### Effective Diameter

[Inference] The effective diameter of a flat cup is typically smaller than its nominal diameter because the lip deflects, and part of the lip width does not contribute to the vacuum area. Catalog values of holding force or $D_{eff}$, where published, should take precedence over the nominal diameter.

#### Required Holding Force

For a vertical lift in which suction force alone resists the load:

$$F_{req} = SF \cdot m\,(g + a)$$

where $m$ is the part mass, $g = 9.81$ m/s², and $a$ the peak vertical acceleration. The required number of cups follows from:

$$n \ge \frac{SF\cdot m\,(g+a)}{\Delta p\,A_{eff}}$$

**Example**

A 6 kg panel is lifted with peak acceleration 4 m/s², $SF = 2$ (vertical lift, smooth clean surface), cup $D_{eff} = 50$ mm, working vacuum −60 kPa gauge:

$$F_{req} = 2\cdot 6\cdot(9.81+4) = 165.7\ \text{N}$$



$$n \ge \frac{165.7}{117.8} = 1.41 \quad\Rightarrow\quad n = 2\ \text{cups (minimum)}$$

Two cups satisfy the force requirement, but stability against rotation and moments typically calls for a larger cup count or a better layout (see the stability section).

#### Safety Factors

| Condition | Typical guidance [Inference: application and standard dependent] |
| --- | --- |
| Vertical lift, smooth, clean, rigid, non-porous part | 1.5 to 2 |
| Horizontal or transport with significant acceleration | 2 |
| Rough, oily, wet, or slightly porous surfaces | 2.5 to 4 |
| Hazardous part drop, human exposure | Higher, plus mechanical retention |

Standards and company practice may specify minimum factors. A safety factor does not substitute for a risk assessment.

#### Shear (Lateral) Load

Horizontal motion generates shear force resisted by friction between the lip and the part:

$$F_{shear,cap} = \mu\,F_{n}$$

where $F_n$ is the normal force on the cup (suction force minus any part weight carried in compression) and $\mu$ the friction coefficient between lip and surface. Friction coefficients vary widely with material and surface condition. Typical values for rubber on dry clean surfaces are around 0.5 to 1.0; oil or moisture can cut them substantially [Inference: values are indicative and should be measured].

For combined loads, the required normal force is determined by both weight and shear. For a horizontal pick with the cups on top of the part (suction acts against gravity), the suction must resist the weight, and friction must resist the acceleration:

$$\mu\,(F_{suction} - m\,g) \ge SF\cdot m\,a_{h}$$

**Example**

A 5 kg part is carried horizontally, $a_h = 5$ m/s², $\mu = 0.5$, $SF = 2$. The required net normal force from friction is:

$$F_{n,req} = \frac{2\cdot 5\cdot 5}{0.5} = 100\ \text{N}$$

The suction must therefore supply at least $100 + 5\cdot 9.81 = 149$ N if the part hangs below the cups. The shear requirement may be larger than the vertical holding requirement, which is why flat cups are often paired with a lateral stop or a textured lip for high-acceleration moves.

#### Peel and Tilt Effects

Flat cups resist normal and shear loads well but tolerate peeling poorly. A moment on the part (for example, an off-center center of gravity) loads one side of the cup more heavily and can start a leak at the opposite edge.

The tilt angle $\theta$ at which the lip loses contact on one side depends on lip geometry and stroke. [Inference] For flat cups with small stroke, even a few degrees of tilt can open a leak path. Use swivel mounts, spring-plunger mounts, or bellows cups when tilt is expected.

#### Dynamic Effects

- **Acceleration** increases effective weight: use $m(g+a)$ for vertical motion, $m\sqrt{g^2 + a_h^2}$ for combined analysis.
- **Impact on contact** adds a transient. Soft approach speed reduces rebound and seal disruption.
- **Vibration** modulates the seal and can open intermittent leaks.
- **Vacuum fluctuation** from generator cycling reduces $\Delta p$ over time.

---

### Leakage and Surface Interaction

A flat cup's performance on a given surface depends on how well the lip conforms and how much gas leaks through or around the seal.

| Surface | Behavior with flat cups | Mitigation |
| --- | --- | --- |
| Smooth, clean, flat (glass, polished metal, laminated board) | Excellent seal; high holding force | Standard cup |
| Painted or coated metal | Good seal if flat | Non-marking material if cosmetic |
| Oily or wet | Seal may be good, friction lower; film may cause slip | Textured lip; higher $SF$; stripping |
| Rough (cast, sandblasted, rough wood) | Leakage along lip grooves | Softer lip or foam seal; larger generator capacity |
| Slightly curved | Small gaps at the lip | Soft lip; bellows or oval cups; reduce cup diameter |
| Porous (cardboard, uncoated board, foam, fabric) | Gas flows through the part | High-flow generator; low-vacuum, large-area gripper; foam seal |
| Perforated or with holes | Direct leak path | Position cups on solid areas; use smaller cups |
| Thin, flexible films | Film deforms into the cup | Use smaller cups, ribs or rings; consider bellows or special cups |
| Dusty | Dust prevents sealing; abrades the lip | Filters; cleaning cycles; harder lip |

#### Roughness and Seal Leak Rate

[Inference] The leak rate through a lip against a rough surface grows with roughness depth and falls with contact pressure and lip width. A quantitative formula is application-specific and best determined by measurement. In practice, the system must satisfy:

$$S_{eff} \gg Q_{leak,total}$$

where $S_{eff}$ is the effective pumping speed at the cup and $Q_{leak,total}$ the total leakage flow. If leakage approaches the generator's flow capacity at the working vacuum, the achievable vacuum falls sharply.

#### Required Vacuum Considering Leakage

For a leaky or porous surface, the vacuum depth reached is determined by the generator's flow-versus-vacuum curve at the leak flow. Manufacturer data (vacuum versus free-air flow) should be used to find the operating point. The operating point must be above the vacuum level needed for holding force.

---

### Sizing and Selection

#### Cup Sizing Procedure

```mermaid
flowchart TD
    A["Define part: mass, size, surface, porosity, temperature"] --> B["Define motion: acceleration, orientation, moments"]
    B --> C["Select safety factor"]
    C --> D["Compute required holding force"]
    D --> E["Choose working vacuum level"]
    E --> F["Choose trial cup diameter and count"]
    F --> G["Compute holding force with effective area"]
    G --> H{"Force and shear margin OK?"}
    H -- No --> I["Increase diameter, count, or vacuum; change material or texture"]
    I --> F
    H -- Yes --> J["Check layout for stability and moments"]
    J --> K{"Stable and no peel risk?"}
    K -- No --> L["Rearrange cups, add support, or switch cup type"]
    L --> F
    K -- Yes --> M["Check generator flow vs leakage"]
    M --> N["Validate on hardware"]
```

#### Diameter versus Count

For a given total area, many small cups and a few large cups behave differently.

| Aspect | Few large cups | Many small cups |
| --- | --- | --- |
| Force per cup | High | Low |
| Evacuation volume | Larger per cup | Smaller per cup |
| Leak sensitivity | One failed cup loses a large share of force | Redundancy; one failed cup loses less |
| Footprint | Compact | Distributed; supports large parts better |
| Moment resistance | Limited spread | Better with wide spread |
| Cost and complexity | Fewer parts | More fittings and flow limiters |
| Surface requirement | Needs a larger flat zone | Fits small flat zones |

#### Cup Layout and Stability

For a stable pick, the cup group should enclose the center of gravity (CoG) of the part. Cups placed in a pattern around the CoG distribute moments.

For a horizontal panel suspended from $n$ cups, the force on cup $i$ under a moment load can be approximated by treating the cups as a rigid group. For a load $F$ at an offset $e$ from the cup centroid in the x-direction, with cups at positions $x_i$ relative to the centroid:

$$F_i = \frac{F}{n} + \frac{F\,e\,x_i}{\sum_j x_j^2}$$

This relation treats the cups as equally stiff and the part as rigid, and is an idealization. The cup with the largest $F_i$ governs. Each cup's holding capacity must exceed its share, with margin.

**Example**

Four cups in a row at $x = \pm 100$ mm and $\pm 300$ mm from the centroid carry a 100 N load offset by $e = 50$ mm. Then $\sum x_j^2 = 2\cdot(0.1^2 + 0.3^2) = 0.20\ \text{m}^2$. The outer cup at $x = 0.3$ m:

$$F_i = \frac{100}{4} + \frac{100\cdot 0.05\cdot 0.3}{0.20} = 25 + 7.5 = 32.5\ \text{N}$$

The outermost cup carries 30 % more than the average, so its capacity governs the design. The sign convention means the cup on the opposite side carries less (here 17.5 N).

#### Rules of Thumb

[Inference: guidelines, not specifications]

- Place cups symmetrically about the CoG.
- Keep cups away from part edges by at least the lip width, so the seal does not hang over an edge.
- Use at least three cups (non-collinear) for stable pick of a flat rigid part that can rotate, unless a single large cup with a stop provides stability.
- Choose the largest cup diameter that fits the available flat area without crowding.
- Select cups with a lip hardness appropriate for the surface roughness and the expected acceleration.

---

### Mounting and Integration

#### Mounting Options

| Mounting | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Fixed threaded fitting | Cup screws directly onto a rigid post | Stiff; simple; lowest cost | No height compensation |
| Spring-loaded plunger (stroke mount) | Cup on a spring-loaded stem | Compensates height variation; reduces impact | Added mass and length; sealing and wear of the plunger |
| Swivel or ball joint | Cup pivots on a joint | Accommodates small tilt | Less stiff; may not hold angle under shear |
| Rigid manifold or gripper plate | Cups mounted on a plate with internal channels | Compact; low dead volume | Fixed geometry |
| Flexible hose connection | Cup on a short flexible tube | Easy adjustment and layout | Adds dead volume; slower response |
| Quick-change mount | Tool-less cup replacement | Reduces downtime | Added interface and leak points |

#### Vacuum Connection

- Use fittings with port sizes at least as large as the cup's outlet, to avoid flow bottlenecks.
- Keep tube length short and diameter generous. The evacuation time constant is $\tau = V/C$, where $V$ is the cup plus tube volume and $C$ the line conductance.
- Add a flow limiter or small filter in the cup fitting if open cups or contamination are expected.
- Seal threads with an appropriate method, and avoid over-tightening plastic or elastomer threads.

#### Evacuation Time

For a cup circuit of volume $V$ and effective pumping speed $S_{eff}$ at the cup:

$$t \approx \frac{V}{S_{eff}}\ln\frac{p_i}{p_f}$$

This assumes constant pumping speed, which overestimates speed at deeper vacuum. Manufacturer evacuation-time data take precedence.

**Example**

A cup circuit of 0.04 L with $S_{eff} = 24$ L/min (0.4 L/s), evacuated from 101.3 kPa abs to 41.3 kPa abs (−60 kPa gauge):

$$t \approx \frac{0.04}{0.4}\ln\frac{101.3}{41.3} = 0.1\cdot 0.897 \approx 0.090\ \text{s}$$

Flat cups have small internal volume, so evacuation is fast. The generator, tubing, and valves usually set the response.

#### Approach and Contact

- **Approach speed.** Slow the robot near contact to avoid bouncing the lip off the part. [Inference: the optimum speed depends on cup stiffness and part mass.]
- **Compression.** Allow a small compression of the lip, within the cup's stroke, so that the seal forms before vacuum is applied or as it builds.
- **Vacuum timing.** Start the vacuum slightly before contact on rough or porous parts, so the cup seals with pressure assist. Start at contact for clean smooth parts to reduce air use.
- **Perpendicularity.** Keep the cup axis within a few degrees of the surface normal.

---

### Wear, Life, and Maintenance

| Wear mechanism | Cause | Effect |
| --- | --- | --- |
| Lip abrasion | Repeated contact with rough or dusty parts | Lip edge rounds off, seal degrades |
| Compression set | Long periods under compression or high temperature | Lip no longer springs back to flat shape |
| Chemical attack | Oils, solvents, cleaning agents | Swelling, hardening, or softening |
| Ozone and UV | Outdoor or high-ozone environments | Surface cracking (especially in NBR and natural rubber) |
| Tearing | Contact with sharp edges or burrs | Cuts in lip, leaks |
| Contamination | Dust, oil film, adhesive residue | Poor seal, slip, part marking |
| Heat | Hot parts | Hardening, sticking, premature aging |

**Practices**

- Inspect lips for wear, nicks, and flat spots at defined intervals.
- Clean lips with a compatible cleaner (often isopropyl alcohol for common elastomers; confirm per material).
- Replace cups on condition or on a schedule based on cycle counts. [Inference: cup life depends heavily on the application; trend evacuation time and plateau vacuum to schedule replacement.]
- Keep spares for critical stations, and replace all cups on a gripper together when feasible to keep behavior uniform.
- Record baseline evacuation time and plateau vacuum when new, and compare over time.

#### Condition Signals

| Signal | Interpretation |
| --- | --- |
| Rising evacuation time | Lip wear, leakage, filter loading |
| Lower plateau vacuum | Increased leakage |
| More frequent generator cycling | Rising leak rate |
| Intermittent presence faults | Marginal seal; threshold too close to plateau |
| Part marking | Contaminated or incompatible cup |

---

### Comparison with Other Cup Types

| Property | Flat cup | Bellows cup | Oval or elongated cup | Foam-seal pad |
| --- | --- | --- | --- | --- |
| Stiffness | High | Low to moderate | High | Low |
| Height compensation | Minimal | Good | Minimal | Good (foam compression) |
| Curved or uneven surface | Poor | Good | Moderate | Very good |
| Porous or rough surface | Poor | Poor | Poor | Very good |
| Shear capacity | High | Lower | High | Moderate |
| Internal volume | Small | Larger | Moderate | Large (open pad) |
| Positional accuracy | High | Lower | High | Lower |
| Typical application | Sheet metal, glass, panels, smooth packaging | Tilted or curved parts, height variation | Long narrow parts | Cartons, boxes, rough or porous parts |

---

### Application Examples

| Application | Cup choice | Notes |
| --- | --- | --- |
| Sheet-metal press loading | Flat PU or NBR cups, ribbed or textured | Oil on blanks; texture and safety factor of 2.5 or more |
| Glass or display panel handling | Flat silicone, non-marking cups | Antistatic and non-marking compounds; careful edge placement |
| Packaging of smooth cartons or trays | Flat or small bellows cups | Check board porosity and coating |
| Injection-molded part removal | Flat or small flat-oval cups | Heat-resistant material for warm parts |
| PCB and electronic handling | Small flat antistatic cups | Antistatic compound; low vacuum to avoid flexing |
| Wafer or substrate handling | Specialized flat cups or pads | Cleanroom grades; low-marking compounds; confirm contamination requirements |
| Label or film application | Small flat cups with filters | Light parts; careful release control |

---

### Code Examples

#### Python Cup Sizing Calculator

```python
import math

P_ATM_KPA = 101.3


def to_abs(p_gauge_kpa):
    return P_ATM_KPA + p_gauge_kpa


def effective_area_m2(d_eff_m):
    return math.pi * (d_eff_m / 2.0) ** 2


def holding_force_n(vacuum_kpa, d_eff_m, n_cups=1):
    return abs(vacuum_kpa) * 1000.0 * effective_area_m2(d_eff_m) * n_cups


def required_force_n(mass_kg, accel_m_s2, safety, g=9.81):
    return safety * mass_kg * (g + accel_m_s2)


def cups_needed(mass_kg, accel_m_s2, safety, vacuum_kpa, d_eff_m):
    f_req = required_force_n(mass_kg, accel_m_s2, safety)
    f_one = holding_force_n(vacuum_kpa, d_eff_m)
    return math.ceil(f_req / f_one), f_req, f_one


def shear_normal_force_n(mass_kg, accel_h, safety, mu):
    return safety * mass_kg * accel_h / mu


def moment_load_per_cup(total_force_n, offset_m, x_positions_m):
    n = len(x_positions_m)
    sum_x2 = sum(x * x for x in x_positions_m)
    return [total_force_n / n + total_force_n * offset_m * x / sum_x2
            for x in x_positions_m]


def evacuation_time_s(v_l, s_eff_l_s, p_start_abs, p_end_abs):
    return (v_l / s_eff_l_s) * math.log(p_start_abs / p_end_abs)


if __name__ == "__main__":
    n, f_req, f_one = cups_needed(6.0, 4.0, 2.0, -60.0, 0.050)
    print(f"Required force: {f_req:.1f} N")
    print(f"Force per cup: {f_one:.1f} N")
    print(f"Cups needed (force only): {n}")

    f_n = shear_normal_force_n(5.0, 5.0, 2.0, 0.5)
    print(f"Required normal force for shear: {f_n:.0f} N")

    loads = moment_load_per_cup(100.0, 0.05, [-0.3, -0.1, 0.1, 0.3])
    print("Per-cup loads (N):", [round(v, 1) for v in loads])

    t = evacuation_time_s(0.04, 0.4, P_ATM_KPA, to_abs(-60.0))
    print(f"Evacuation time: {t:.3f} s")
```

**Output**

```text
Required force: 165.7 N
Force per cup: 117.8 N
Cups needed (force only): 2
Required normal force for shear: 100 N
Per-cup loads (N): [17.5, 22.5, 27.5, 32.5]
Evacuation time: 0.090 s
```

#### IEC 61131-3 Structured Text: Cup Seal Check and Wear Trend

```text
VAR_INPUT
    pick_cmd       : BOOL;
    vac_kpa        : REAL;   (* gauge, negative = vacuum *)
END_VAR
VAR_OUTPUT
    seal_ok        : BOOL;
    wear_warning   : BOOL;
    seal_fault     : BOOL;
END_VAR
VAR CONSTANT
    P_SEAL_KPA     : REAL := -55.0;   (* seal threshold: deeper than this = sealed *)
    T_BASE_MS      : REAL := 120.0;   (* baseline evacuation time, recorded when cups are new *)
    WEAR_RATIO     : REAL := 1.5;     (* warn when evacuation time exceeds baseline x ratio *)
END_VAR
VAR
    tSeal          : TON;
    tTimeout       : TON;
    tEvac          : TON;
    evac_ms        : REAL;
    rtrig          : R_TRIG;
END_VAR

rtrig(CLK := pick_cmd);

(* Seal confirmed when vacuum is deeper than threshold for 50 ms *)
tSeal(IN := pick_cmd AND (vac_kpa <= P_SEAL_KPA), PT := T#50MS);
seal_ok := tSeal.Q;

(* Fault if seal not reached within 1 s *)
tTimeout(IN := pick_cmd AND NOT seal_ok, PT := T#1S);
seal_fault := tTimeout.Q;

(* Measure time from pick command to first reaching the seal threshold *)
tEvac(IN := pick_cmd AND (vac_kpa > P_SEAL_KPA), PT := T#10S);
IF pick_cmd AND (vac_kpa <= P_SEAL_KPA) THEN
    evac_ms := TIME_TO_REAL(tEvac.ET);
END_IF;

IF NOT pick_cmd THEN
    wear_warning := wear_warning OR (evac_ms > T_BASE_MS * WEAR_RATIO);
END_IF;
```

The evacuation-time ratio provides an early wear indicator, and the timeout catches a missing part or failed seal. Threshold values are placeholders and must be calibrated per gripper. The conversion of elapsed time to a real number is runtime-dependent, so adapt it to the target PLC.

---

### Safety and Standards Considerations

- **Vacuum is not fail-safe.** Loss of supply, power, or a cup seal releases the part. Where a dropped part is hazardous, add mechanical retention, restrict access beneath the load path, and assess the design under ISO 13849-1 or IEC 62061.
- **Vacuum handling and lifting.** Where vacuum devices are used for lifting loads, specific lifting-device standards and local regulations may apply (for example, vacuum lifting device standards such as EN 13155 for non-fixed load lifting attachments, or ISO 14118 for unexpected start-up considerations). Applicability depends on the application and jurisdiction. Verify against the relevant requirements.
- **Pneumatic systems.** General rules are in ISO 4414, and graphical symbols are in ISO 1219-1.
- **Robot safety.** Industrial robot requirements are in ISO 10218-1 and -2, and collaborative applications are further treated in ISO/TS 15066. Include part drop, unexpected release, and stored vacuum energy in the application risk assessment.
- **Residual vacuum.** Tanks and lines hold vacuum after power or air is removed. Vent and isolate before maintenance.
- **Material safety.** Verify compliance statements for food, pharmaceutical, or cleanroom use before specifying a cup compound.
- **Static discharge.** Insulating cups can build charge on electronic parts. Use antistatic compounds where electrostatic discharge could cause damage.

---

### Troubleshooting

| Symptom | Likely cause | Check or remedy |
| --- | --- | --- |
| Cup does not seal | Surface rough, dirty, or porous; cup worn; part tilted | Clean surface and lip; check perpendicularity; replace cup; use softer lip or foam seal |
| Seal forms but part slips sideways | Low friction (oil, film); shear exceeds capacity | Textured lip; higher vacuum; larger or more cups; lateral stop |
| Part tilts or rotates on lift | Cups do not enclose the CoG; insufficient moment capacity | Re-layout around the CoG; add cups; widen spread |
| Part drops during acceleration | Safety factor too low; vacuum dips; leakage | Recompute with $m(g+a)$; check plateau vacuum; reduce acceleration |
| Pick response slow | Long or narrow tubing; undersized valve; large dead volume | Shorten lines; enlarge fittings; move valves near cups |
| Leakage increases over weeks | Lip wear; contamination; loaded filter | Inspect and clean lip; replace cup; check filter pressure drop |
| Part marked or stained | Material incompatible; contamination; excessive vacuum | Non-marking compound; clean lip; reduce vacuum or increase cup count |
| Lip folds or collapses | Cup too soft; vacuum too deep; no support ribs | Use ribbed or harder cup; reduce vacuum; smaller diameter |
| Part sticks on release | Adhesion; electrostatic charge; residual vacuum | Add blow-off; antistatic compound; mechanical stripper |
| Seal breaks on curved part | Flat geometry unsuited | Bellows or soft lip cup; smaller diameter |
| Vacuum unstable on porous parts | Leak flow comparable to generator capacity | Higher-flow generator; foam seal; low-vacuum large-area gripper |
| Cup damage from impact | Approach too fast; no compliance | Slow approach; spring plunger mount |

**Disclaimer.** The formulas and numeric examples assume idealized conditions: uniform pressure over the effective area, a rigid part, linear distribution of moment loads, constant friction, isothermal gas, and constant pumping speed. Actual behavior varies with lip geometry and material, surface condition, temperature, wear, vacuum level, and dynamic loads. Typical values, hardness ranges, and safety factors are approximate and application- or vendor-dependent. Validate holding force with measurements and pick tests on the real hardware, using worst-case parts and surfaces, and confirm safety-related functions against the applicable standards.

---

### Design Checklist

- [ ] Part mass, size, flatness, surface finish, porosity, and temperature characterized
- [ ] Motion profile defined: orientation, peak accelerations, moments
- [ ] Safety factor chosen for the surface condition and hazard level
- [ ] Working vacuum level chosen within the generator's range
- [ ] Effective diameter taken from catalog data where available
- [ ] Holding force and shear capacity verified, not just vertical force
- [ ] Cup count and layout enclose the CoG and resist moments
- [ ] Cup material selected for wear, chemical, temperature, marking, and ESD needs
- [ ] Lip hardness and texture matched to surface roughness
- [ ] Mounting selected for height and tilt compensation
- [ ] Tubing, fittings, and valves sized for evacuation and release time
- [ ] Flow limiter and filter considered for open cups and contamination
- [ ] Generator flow capacity exceeds expected leakage at working vacuum
- [ ] Approach speed and vacuum timing defined
- [ ] Release method defined (vent, blow-off, stripper)
- [ ] Baseline evacuation time and plateau vacuum recorded
- [ ] Inspection and replacement schedule defined
- [ ] Mechanical retention and risk assessment completed where part drop is hazardous

---

**Key Points**

- Flat cups give high stiffness, strong shear capacity, fast response, and accurate positioning on flat, clean, non-porous surfaces.
- Holding force is approximately $\Delta p\cdot A_{eff}$ per cup, where the effective area is smaller than the nominal area, so catalog data should be preferred.
- Shear load and moment loading often govern the design more than vertical force, and the outermost cup under moment carries the largest share.
- Flat cups tolerate tilt, height variation, curvature, roughness, and porosity poorly. Bellows cups, soft lips, or foam seals suit those cases.
- Material choice trades grip, wear, temperature, chemical resistance, and marking behavior.
- Wear shows up first as rising evacuation time and falling plateau vacuum, which supports condition-based replacement.

**Conclusion**

Flat suction cups remain the default choice for gripping flat, smooth parts because they combine a stiff, accurate grip with fast evacuation and strong lateral capacity. Reliable use depends on sizing from the full load case (weight, acceleration, shear, and moments) with a suitable safety factor, laying cups out around the center of gravity, selecting an elastomer and lip texture for the surface and environment, and keeping the vacuum circuit short and well-sized. Their limited compliance means surface condition, approach geometry, and mounting must be controlled, or another cup type should be selected. Monitoring evacuation time and plateau vacuum against baselines turns cup wear into a predictable maintenance event, and where a dropped part is hazardous, vacuum gripping must be backed by risk assessment and mechanical retention.

**Related Topics**

- Bellows suction cups: compliance, stroke, and tilt tolerance
- Oval and elongated suction cups for long narrow parts
- Foam-seal and sponge vacuum pads for porous and rough surfaces
- Vacuum holding force calculation and safety factors
- Suction cup materials: elastomer properties, marking, and chemical resistance
- Cup mounting systems: spring plungers, swivel joints, and manifolds
- Multi-cup and multi-zone gripper layout
- Vacuum generators: ejector and pump selection for leak tolerance
- Blow-off and part release techniques
- Vacuum sensors and monitoring for cup wear detection
- Antistatic and cleanroom suction cups
- Friction and shear capacity of suction cups