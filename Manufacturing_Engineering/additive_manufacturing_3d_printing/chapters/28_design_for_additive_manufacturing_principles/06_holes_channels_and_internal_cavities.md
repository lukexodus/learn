## Holes, Channels and Internal Cavities


### Definition and Scope

In additive manufacturing (AM), **holes**, **channels**, and **internal cavities** are voids in a part, distinguished by shape, accessibility, and function:

- **Hole:** a generally cylindrical void, either **through** (open at both ends) or **blind** (open at one end), often serving as a fastener, pin, bearing, port, or fluid-connection feature.
- **Channel:** an elongated internal passage with a defined centerline, which may be straight, curved, branched, or helical. Channels carry fluid, gas, wire, or light, for example conformal cooling passages or integrated manifolds.
- **Internal cavity:** an enclosed or partially enclosed volume used for mass reduction, fluid reservoirs, damping, or embedded components.

Three families of constraints govern every such feature, and a feature must satisfy all three:

1. **Formation:** the process must build the void shape without collapse, sag, or closure. This involves overhang limits, boundary bias, and minimum feature size.
2. **Removal:** loose powder, uncured resin, or support material must be extracted from the void, and the void must remain clear through post-processing.
3. **Function and verification:** the as-built void must deliver its dimensions, surface condition, and flow or sealing performance, and it must be inspectable.

Two refreshers are needed for what follows. The **overhang angle** $\alpha$ is the inclination of a surface from the horizontal build plane, and a surface is self-supporting when $\alpha\ge\alpha_{min}$, commonly about 45° in metal powder bed fusion (PBF) though dependent on machine, material, and parameters. **Boundary bias** is the systematic dimensional offset caused by partially fused, cured, or adhered material at feature boundaries, which makes positive features (walls, pins) oversized and negative features (holes, slots) undersized.

**Key Points**

- Internal voids are where AM geometric freedom is most valuable, for example conformal cooling and part consolidation, and where process limits are least forgiving, because internal surfaces cannot be reached by tools.
- Circular horizontal voids contain a near-horizontal crown that violates the overhang limit once the span is large enough, so teardrop, diamond, or other pointed cross-sections are standard.
- Removal feasibility often limits a design before formation does. A channel that can be printed but cannot be cleaned is not a valid design.
- Boundary bias and roughness matter more for small voids, and flow capacity scales steeply with diameter.
- All numeric values in this reference are typical or illustrative and must be calibrated with test artifacts on the target machine, material, and parameter set.

### Feature Taxonomy

| Feature | Subtypes | Primary Concern |
| --- | --- | --- |
| **Hole** | Vertical, horizontal, inclined; through, blind; plain, threaded, countersunk | Bias, roundness, crown sag, tolerance, finishing |
| **Straight channel** | Single-axis passage | Orientation-dependent crown quality, cleaning access |
| **Curved or helical channel** | Variable axis inclination | Local overhang along the path, bend radius, drainage |
| **Branched manifold** | Junctions, plenums | Powder retention at junctions, flow distribution |
| **Open cavity** | Connected to the outside by one or more ports | Escape-port size and placement, support removal |
| **Sealed cavity** | Fully enclosed | Trapped powder or resin, unverifiable interior, heat-treatment behavior |
| **Lattice-filled cavity** | Cavity with internal struts or sheets | Cleaning through the lattice, strut inclination |

### Process-Specific Behavior

| Process | Behavior of Internal Voids | Typical Design Response |
| --- | --- | --- |
| **Metal laser PBF** | Loose powder fills every void, so removal is critical. Roofs of horizontal voids droop and form dross, and holes close from partial fusion. | Teardrop or diamond sections, escape ports, oversize small holes, ream critical holes |
| **Electron beam melting** | Powder is semi-sintered into a cake that is harder to remove. Surfaces are rougher. | Larger channels and ports, access for blasting |
| **Polymer PBF** | Surrounding powder supports roofs, so overhang is not a limit. Powder removal and thermal bleed into small voids are the concerns. | Escape holes, avoid sealed voids, oversize small holes |
| **Vat photopolymerization** | Overcure shrinks holes. Cup-shaped voids create suction during peel, and uncured resin is trapped in sealed voids. | Drain and vent ports, orientation to avoid cups, solvent flushing |
| **Material extrusion** | Roofs of horizontal holes bridge and sag, and holes print undersized. Internal supports may be impossible to remove. | Teardrop sections, sacrificial bridge layers, ream critical holes |
| **Material jetting** | Soluble or breakaway support fills the void and must be flushed or extracted. | Flush-friendly channels, ports for water-jet or dissolution |
| **Binder jetting** | Loose powder supports the green part and is easy to clear, while sintering distortion affects long spans. | Air-blow access, setters or supports for sintering |
| **Directed energy deposition** | Internal channels are generally impractical to deposit directly. | Machine a groove and cap it by deposition (hybrid approach) |

### Cross-Section Shapes for Horizontal Voids

A horizontal circular void has a crown where the local surface angle approaches horizontal. For small diameters the span is short enough to build acceptably, but beyond a size that depends on process and material, the crown sags or collects dross. Typical metal PBF design guides place that transition at roughly 6 to 8 mm for round horizontal holes, and the value is machine dependent.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" role="img" aria-label="Cross-sections for horizontal channels">
<title>Self-Supporting Cross-Sections for Horizontal Channels (svg_diagram)</title>
<rect x="5" y="5" width="630" height="310" fill="none" stroke="#555" stroke-width="1.5" rx="8" />
<text x="320" y="26" text-anchor="middle" font-size="14" font-family="sans-serif" font-weight="bold">Self-Supporting Cross-Sections for Horizontal Channels (svg_diagram)</text>
<line x1="40" y1="250" x2="40" y2="195" stroke="#333" stroke-width="2" marker-end="url(#arw)" />
<text x="22" y="272" font-size="11" font-family="sans-serif">Build (+Z)</text>
<circle cx="150" cy="150" r="40" fill="#e8eef7" stroke="#1f4e79" stroke-width="2" />
<path d="M121.72 121.72 A40 40 0 0 1 178.28 121.72" fill="none" stroke="#c62828" stroke-width="4" stroke-dasharray="5,3" />
<text x="150" y="215" text-anchor="middle" font-size="12" font-family="sans-serif" font-weight="bold">Circle</text>
<text x="150" y="232" text-anchor="middle" font-size="11" font-family="sans-serif">crown is a near-horizontal</text>
<text x="150" y="247" text-anchor="middle" font-size="11" font-family="sans-serif">overhang (small d only)</text>
<path d="M311.72 121.72 L340 93.43 L368.28 121.72 A40 40 0 1 1 311.72 121.72 Z" fill="#e6f2e6" stroke="#2e7d32" stroke-width="2" />
<text x="340" y="215" text-anchor="middle" font-size="12" font-family="sans-serif" font-weight="bold">Teardrop</text>
<text x="340" y="232" text-anchor="middle" font-size="11" font-family="sans-serif">apex at r / sin(alpha) above</text>
<text x="340" y="247" text-anchor="middle" font-size="11" font-family="sans-serif">the center (45 deg shown)</text>
<polygon points="530,93.43 586.57,150 530,206.57 473.43,150" fill="#e6f2e6" stroke="#2e7d32" stroke-width="2" />
<text x="530" y="230" text-anchor="middle" font-size="12" font-family="sans-serif" font-weight="bold">Diamond</text>
<text x="530" y="247" text-anchor="middle" font-size="11" font-family="sans-serif">all roof faces at 45 deg</text>
<text x="320" y="296" text-anchor="middle" font-size="11" font-family="sans-serif">Apex or crown faces +Z; sloped sides at or above the self-supporting angle</text>
</svg>

#### Teardrop Geometry

Consider a circle of radius $r$ with two straight sides that are tangent to the circle and meet at an apex. Each side is inclined at angle $\alpha$ from the horizontal. The apex height above the circle center is:

$$h_{apex}=\frac{r}{\sin\alpha}$$

The tangent length from apex to tangent point is $r\cot\alpha$, and the tangent points sit at an angle $\varphi=\tfrac{\pi}{2}-\alpha$ from the vertical axis on either side. The teardrop adds a kite region (area $r^{2}\cot\alpha$) and removes the circular sector between the tangent points (area $r^{2}\varphi$), so the added area relative to the circle is:

$$A_{extra}=r^{2}\left(\cot\alpha-\left(\frac{\pi}{2}-\alpha\right)\right)$$

with $\alpha$ in radians. For $\alpha=45^\circ$ this gives $A_{extra}=r^{2}\left(1-\tfrac{\pi}{4}\right)\approx0.215\,r^{2}$, about 6.8% of the circle area. Because the area change is a fixed fraction of $r^2$, it does not depend on scale.

The sharp apex is a stress concentrator and tends to round off in the build. Many designs **truncate the apex** with a small flat or radius whose width stays within the process's bridging limit.

#### Hydraulic Diameter of Tangential Shapes

The hydraulic diameter of a flow passage is:

$$D_h=\frac{4A}{P}$$

where $A$ is the cross-sectional area and $P$ the wetted perimeter. A cross-section whose entire boundary is tangent to an inscribed circle of radius $r$ (the circle itself, a teardrop built around it, or a diamond circumscribing it) satisfies $A=\tfrac{1}{2}rP$, so:

$$D_h=2r$$

The teardrop and diamond therefore keep the same hydraulic diameter as the circle they replace, while providing a larger flow area. At a given flow rate the mean velocity is lower, and the friction constants of non-circular sections differ from the circular case, so $D_h$-based estimates for these shapes are approximations. [Inference] The approximation is usually adequate for design screening and should be confirmed by flow testing or CFD.

**Example**

```python
import math

def teardrop(r, alpha_deg):
    a = math.radians(alpha_deg)
    h_apex = r / math.sin(a)                  # apex height above the center
    phi = math.pi / 2 - a                     # half-angle of the replaced arc
    extra = r**2 * (1 / math.tan(a) - phi)    # kite area minus sector area
    area = math.pi * r**2 + extra
    perim = r * (2 * math.pi - 2 * phi) + 2 * r / math.tan(a)
    d_h = 4 * area / perim
    return h_apex, area, 100 * extra / (math.pi * r**2), d_h

r = 3.0   # mm
print(f"{'alpha':>6}{'apex h (mm)':>13}{'area (mm2)':>12}{'extra %':>9}{'D_h (mm)':>10}")
for alpha in (30, 45, 60):
    h, area, extra, dh = teardrop(r, alpha)
    print(f"{alpha:>6}{h:>13.3f}{area:>12.2f}{extra:>9.1f}{dh:>10.2f}")
```

**Output**

```text
 alpha  apex h (mm)  area (mm2)  extra %  D_h (mm)
    30        6.000       34.44     21.8      6.00
    45        4.243       30.21      6.8      6.00
    60        3.464       28.76      1.7      6.00
```

A shallower side angle gives a taller apex and a larger area penalty, so the steepest side angle that the process can reliably build minimizes both apex height and added area. The hydraulic diameter stays equal to $2r$ in every case.

### Holes

#### Vertical Holes

Vertical holes (axis parallel to the build direction) have the best roundness because each layer is a full circle on top of the previous one. They are undersized by boundary bias, and the loss is proportionally larger for small holes. For a hole of nominal diameter $d$ with one-sided bias $b$:

$$d_{as\text{-}built}\approx d-2b$$

A hole with $d=0.6$ mm and $b=0.08$ mm becomes about 0.44 mm, a 27% error, while a 6 mm hole has about 2.7% error from the same bias. Minimum open vertical hole diameters are commonly cited as roughly 0.5 to 1 mm for metal PBF and around 1.5 mm for polymer PBF, but the relevant limit is the diameter that remains open and cleanable after post-processing.

#### Horizontal and Inclined Holes

A horizontal hole is built with its axis in the layer plane, so every layer cross-section is a chord of the hole, and the crown is the unsupported region. Consequences include a flattened or drooping crown, dross on the roof, and a reduced effective diameter in the vertical direction. Design responses:

- Use circles for small diameters, and a **teardrop** or **diamond** above the size at which the crown degrades.
- Where only a short unsupported span exists, truncate the apex to a flat whose width is within the bridging limit.
- For polymer PBF, no teardrop is needed, since powder supports the roof.
- For material extrusion, a teardrop, or a **sacrificial bridge layer** (a thin membrane across the hole that is drilled out afterward), controls sag.

For an inclined circular hole, the upper generator line of the bore lies in the vertical plane through the axis, and its surface is inclined at the axis angle $\beta$ from the horizontal. The bore is therefore self-supporting when:

$$\beta\ge\alpha_{min}$$

Each horizontal layer cuts an inclined circular bore in an ellipse with semi-axes $r$ and $r/\sin\beta$. For $\beta=45^\circ$ the long semi-axis is $\sqrt{2}\,r$.

#### Finishing Critical Holes

Where a hole must meet a bearing, press-fit, or sealing tolerance, print it undersized and finish it by drilling, reaming, boring, or honing. The printed hole must leave enough stock to clean up roughness peaks, position error, and out-of-roundness, and the nominal data can be opened by the amount that bias closes it:

$$d_{print}=d_{final}+2b-2\left(R_z+\delta_{pos}+\delta_{round}\right)$$

where $R_z$ is the peak-to-valley roughness, $\delta_{pos}$ the position error of the as-built axis, and $\delta_{round}$ the out-of-roundness allowance. With $d_{final}=6.0$ mm, $b=0.08$ mm, $R_z=0.06$ mm, $\delta_{pos}=0.10$ mm, and $\delta_{round}=0.08$ mm, the print diameter is $6.0+0.16-0.48=5.68$ mm. All terms come from calibration coupons and are valid only for the machine, material lot, and parameter set on which they were measured.

#### Threads

Printed threads are rough and dimensionally imprecise, particularly at fine pitch. Guidance in the metal PBF literature varies, and a common approach is to print a tap-drill-size hole and cut the thread. Coarse, large threads can sometimes be printed as formed, at the cost of reduced fit quality and fatigue life. [Inference] The choice depends on thread class and loading, and it should be settled by test builds.

#### Spacing and Edge Distances

The material between adjacent holes, and between a hole and an external surface, acts as a wall and must satisfy the minimum wall thickness for the process, with additional allowance for post-processing removal and roughness. A hole close to a thin wall also changes the local heat flow and can distort the wall.

### Channels

#### Axis Inclination and Self-Support

For channels with a varying axis (curved, helical, or branched), the local axis inclination $\beta(s)$ along the centerline parameter $s$ decides whether a round cross-section is self-supporting. Where $\beta<\alpha_{min}$, the cross-section is changed to a teardrop or diamond. The apex direction for an axis with unit vector $\mathbf{a}$ and build direction $\mathbf{b}$ is:

$$\mathbf{u}=\frac{\mathbf{b}-(\mathbf{b}\cdot\mathbf{a})\,\mathbf{a}}{\left\lVert\mathbf{b}-(\mathbf{b}\cdot\mathbf{a})\,\mathbf{a}\right\rVert}$$

This is the component of the build direction perpendicular to the axis. It is undefined for a vertical channel ($\mathbf{a}\parallel\mathbf{b}$), where a circular section is self-supporting everywhere.

#### Bends, Junctions, and Drainage

- **Bend radius:** larger bend radii lower the minor-loss coefficient and ease powder and resin movement. The pressure loss at a bend is $\Delta p=K\,\tfrac{1}{2}\rho v^{2}$, with $K$ decreasing as $R_b/d$ increases.
- **Junctions:** blend branches smoothly. Sharp internal corners retain powder and concentrate flow.
- **Drainage:** slope channels so that powder drains by gravity toward an exit, avoid flat-bottomed horizontal runs and dead ends, and provide ports at local low points.
- **Line of sight:** where possible, keep channels straight enough for a borescope to inspect them.
- **Spacing:** keep the wall between a channel and the surface, or between neighboring channels, above the minimum wall thickness.

#### Flow Capacity and Boundary Bias

For fully developed laminar flow in a circular channel, the Hagen-Poiseuille relation gives:

$$\Delta p=\frac{128\,\mu\,L\,Q}{\pi D^{4}}\quad\Longleftrightarrow\quad Q\propto D^{4}\ \text{at fixed }\Delta p$$

A 3.0 mm channel closed by bias to 2.8 mm retains $(2.8/3.0)^{4}\approx0.759$ of its laminar flow capacity at a given pressure difference, a 24% loss. Turbulent flow is less sensitive, with a flow-capacity exponent of roughly 2.5 to 2.7 in $D$ at fixed $\Delta p$. [Inference] Both illustrate why small channels are oversized in the data by the measured bias, and why they are flow-tested.

#### Internal Roughness and Pressure Drop

As-built internal surfaces are rough, particularly on down-skin roofs, and cannot be machined. For turbulent pipe flow the Darcy-Weisbach equation gives:

$$\Delta p=f\,\frac{L}{D}\,\frac{\rho v^{2}}{2}$$

and the Haaland approximation for the friction factor $f$ is:

$$\frac{1}{\sqrt{f}}=-1.8\,\log_{10}\!\left[\left(\frac{\varepsilon/D}{3.7}\right)^{1.11}+\frac{6.9}{Re}\right]$$

where $\varepsilon$ is the equivalent sand-grain roughness and $Re$ the Reynolds number. The mapping from measured roughness parameters such as $R_a$ to an equivalent sand-grain roughness is not universal. [Inference] A fitted value from pressure-drop tests on printed channels of the same orientation and surface state is more reliable than a handbook conversion.

**Example**

Pressure drop of water at 2 m/s in a 100 mm straight channel, smooth versus an assumed equivalent roughness of 20 µm.

```python
import math

RHO, MU, V, L = 997.0, 0.00089, 2.0, 0.100   # water near 25 C; m/s; m

def haaland_f(re, eps_over_d):
    inv_sqrt_f = -1.8 * math.log10((eps_over_d / 3.7) ** 1.11 + 6.9 / re)
    return 1.0 / inv_sqrt_f**2

def dp(d, eps):
    re = RHO * V * d / MU
    f = haaland_f(re, eps / d)
    return re, f * (L / d) * 0.5 * RHO * V**2

print(f"{'d (mm)':>7}{'Re':>8}{'smooth (kPa)':>14}{'20 um rough (kPa)':>19}{'penalty':>9}")
for d in (0.003, 0.006):
    re, p_smooth = dp(d, 0.0)
    _, p_rough = dp(d, 20e-6)
    pen = (p_rough / p_smooth - 1) * 100
    print(f"{d*1000:>7.1f}{re:>8.0f}{p_smooth/1000:>14.2f}{p_rough/1000:>19.2f}{pen:>+8.0f}%")
```

**Output**

```text
 d (mm)      Re  smooth (kPa)  20 um rough (kPa)  penalty
    3.0    6721          2.30               2.78     +21%
    6.0   13443          0.95               1.12     +18%
```

At a fixed velocity the smaller channel has both a higher baseline pressure drop and a larger relative roughness penalty. The values are illustrative and apply to straight channels at the stated conditions.

#### Heat Transfer in Conformal Cooling

For turbulent flow in a smooth circular tube, the Dittus-Boelter correlation estimates the Nusselt number:

$$Nu=0.023\,Re^{0.8}\,Pr^{n},\qquad h=\frac{Nu\,k}{D_h}$$

with $n=0.4$ for a heated fluid and $n=0.3$ for a cooled fluid, $Pr$ the Prandtl number, $k$ the fluid conductivity, and $h$ the convection coefficient. Surface roughness usually raises $h$ while raising pressure drop by a larger relative amount, so the design question is whether the added heat transfer justifies the pumping power. Conformal channels follow the surface contour at a controlled distance, and the wall between the channel and the cooled surface must remain above the minimum wall thickness.

#### Internal Finishing

Internal surfaces can be improved with abrasive flow machining, chemical or electrochemical polishing, or electropolishing. These processes remove material from channel walls, typically tens of micrometers, and act unevenly where flow velocity or access varies. The diameter and wall allowance must include that removal.

### Internal Cavities

#### Open versus Sealed Cavities

An **open cavity** has at least one port to the outside that allows powder, resin, or support material to leave. A **sealed cavity** holds whatever surrounded it during the build. In powder processes, sealed cavities contain loose powder, which adds mass, cannot be verified without CT, and may be unacceptable for the application. Sealed cavities that are designed to contain powder (for example particle damping) require the powder mass and its behavior to be treated as part of the design.

The mass of powder held in a cavity of volume $V_c$ is:

$$m_{trap}=\phi_p\,\rho_s\,V_c$$

with $\phi_p$ the powder bulk packing fraction (commonly about 0.5 to 0.6 for spherical metal powders) and $\rho_s$ the solid density of the alloy.

**Example**

```python
PHI_P = 0.55   # powder bulk packing fraction (illustrative)
alloys = {"AlSi10Mg": 2.67, "Ti-6Al-4V": 4.43, "316L": 8.00}   # g/cm3
volumes = (10.0, 64.0)                                         # cavity volume, cm3

print(f"{'alloy':<11}{'V (cm3)':>9}{'trapped powder (g)':>20}")
for name, rho in alloys.items():
    for v in volumes:
        print(f"{name:<11}{v:>9.1f}{PHI_P*rho*v:>20.1f}")
```

**Output**

```text
alloy        V (cm3)  trapped powder (g)
AlSi10Mg        10.0                14.7
AlSi10Mg        64.0                94.0
Ti-6Al-4V       10.0                24.4
Ti-6Al-4V       64.0               155.9
316L            10.0                44.0
316L            64.0               281.6
```

A 64 cm³ cavity (for example a 40 mm cube) in a dense alloy holds hundreds of grams of powder, which would cancel the mass saving that motivated the cavity.

[Inference] Sealed cavities containing trapped powder can behave unpredictably in heat treatment and hot isostatic pressing, because the trapped gas and powder respond to temperature and pressure cycles differently from solid material. If post-build thermal or pressure processing is planned, treat a sealed void as a risk to be justified and validated, not as a default design.

#### Escape Ports

| Design Parameter | Guidance (illustrative) |
| --- | --- |
| **Number of ports** | At least two, one to drain and one to vent, so that material and air or solvent can flow in opposite directions |
| **Placement** | At the lowest point for draining and at the highest point for venting. Place them away from cosmetic or sealing faces. |
| **Diameter** | Metal PBF commonly at least 2 to 3 mm for small cavities and larger for big volumes. Polymer PBF commonly a few millimeters or more. Resin processes need drain and vent ports sized for the resin viscosity. |
| **Geometry** | Self-supporting shapes (teardrop or diamond) and smooth transitions into the cavity |
| **Plugging** | Plan how ports will be closed (threaded plug, weld, braze, cap, or sealant) and leave stock for it |

Powder discharge through an opening of diameter $D_o$ follows an empirical scaling, the Beverloo relation for granular flow from an orifice:

$$W=C\,\rho_b\,\sqrt{g}\,\left(D_o-k\,d_p\right)^{5/2}$$

where $W$ is the mass flow rate, $\rho_b$ the bulk density, $g$ gravity, $d_p$ the particle diameter, and $C$ and $k$ empirical constants. Flow rate rises steeply with orifice size, and flow stops (arching) when $D_o$ falls to a few particle diameters. The relation was developed for free-flowing coarse granular material, so it gives a trend, not a prediction, for fine, cohesive AM powders. [Inference] Practical port sizes are set by cleaning trials.

#### Cavity Roofs and Supports

A flat roof in a cavity is a large overhang and sags or fills with dross. Self-supporting alternatives include:

- **Pitched or pyramidal roofs** at or above $\alpha_{min}$.
- **Domed or ogive roofs** whose tangent angle stays above the limit, with a pointed or truncated crown.
- **Chamfered edges** instead of fillets on down-facing transitions.
- **Internal ribs** that shorten spans and are built as vertical walls.

When supports inside a cavity are unavoidable, they must be removable through the ports. Metal PBF supports are removed by cutting, machining, or breaking, which requires tool access, and supports in closed or narrow cavities usually cannot be removed. Soluble supports (material jetting) and breakaway supports can sometimes be flushed from channels.

### Powder, Resin, and Support Removal

| Method | Typical Use | Limitations |
| --- | --- | --- |
| **Compressed-air blowing** | Dry powder from open channels and cavities | Dust control, inert handling for reactive powders, limited reach in long blind passages |
| **Vacuum extraction** | Bulk powder removal | Needs adequate port diameter |
| **Vibration or tapping** | Loosening compacted powder | Risk to thin walls |
| **Ultrasonic cleaning** | Fine-feature cleaning in solvent or water | Can fracture fragile features and needs thorough drying |
| **Fluid flushing** | Resin, soluble support, cleaning fluid | Needs inlet and outlet ports and flow paths |
| **Gravity drainage** | Powder and liquids in sloped channels | Requires drainage slope |
| **Chemical or electrochemical processes** | Sintered cake or roughness removal | Material removal must be allowed for |

Reactive metal powders (for example aluminum, titanium, and magnesium alloys) require safe handling during removal, including control of ignition sources and dust. Follow the powder supplier's safety documentation and local regulations.

A practical **cleanability** screen for a passage uses its diameter $d$, length $L$, and number of open ends, and rejects passages that exceed limits established by cleaning trials, such as a minimum diameter, a maximum blind length-to-diameter ratio $L/d$, and a larger allowed $L/d$ for passages open at both ends.

**Example**

```python
D_MIN = 1.5        # mm, minimum cleanable diameter (illustrative)
BLIND_LD = 10      # max L/d for blind passages (illustrative)
OPEN_LD = 40       # max L/d for passages open at both ends (illustrative)

channels = [
    # name, diameter mm, length mm, open ends
    ("coolant A",       6.0, 120.0, 2),
    ("sensor port B",   1.2,  15.0, 1),
    ("blind gallery C", 4.0,  60.0, 1),
    ("vent D",          3.0,  25.0, 2),
]

for name, d, length, ends in channels:
    msgs = []
    ld = length / d
    if d < D_MIN:
        msgs.append(f"min diameter ({d} < {D_MIN} mm)")
    if ends == 1 and ld > BLIND_LD:
        msgs.append(f"blind L/d {ld:.1f} > {BLIND_LD}")
    if ends == 2 and ld > OPEN_LD:
        msgs.append(f"open L/d {ld:.1f} > {OPEN_LD}")
    status = "FAIL" if msgs else "PASS"
    line = f"{name:<16}{status}"
    if msgs:
        line += "  " + "; ".join(msgs)
    print(line)
```

**Output**

```text
coolant A       PASS
sensor port B   FAIL  min diameter (1.2 < 1.5 mm); blind L/d 12.5 > 10
blind gallery C FAIL  blind L/d 15.0 > 10
vent D          PASS
```

The thresholds are placeholders. Real limits depend on powder type, particle size distribution, humidity, cleaning method, and geometry such as bends, and must be set by cleaning trials on representative parts.

### Design Workflow

```mermaid
flowchart TD
    A["Define function: fluid path, fit, sealing, mass reduction, inspection need"] --> B["Choose void type: hole, channel, open cavity, sealed cavity"]
    B --> C["Set size: functional minimum plus bias, roughness, and finishing allowances"]
    C --> D["Check formation: axis inclination vs self-supporting angle"]
    D --> E{"Local overhang below limit?"}
    E -- "Yes" --> F["Use teardrop or diamond section, pitched roof, or reorient the part"]
    F --> D
    E -- "No" --> G["Check removal: ports, drainage slope, L/d, bends, dead ends"]
    G --> H{"Cleanable and inspectable?"}
    H -- "No" --> I["Add ports, enlarge or straighten the passage, remove dead ends"]
    I --> G
    H -- "Yes" --> J["Plan finishing: ream, thread, flow-finish, plug ports"]
    J --> K["Build coupons: hole ladder, channel sections, cleaning trial, flow test"]
    K --> L["Measure bias, roughness, pressure drop, cleanliness"]
    L --> M["Freeze rules and compensation data for the machine, material, and parameter set"]
```

#### Practical Guidelines

1. **Start from function.** Derive the diameter from flow, strength, or fit requirements, then add allowances for bias, roughness, post-processing removal, and finishing stock.
2. **Check the axis inclination.** Round bores are self-supporting only when the axis inclination is at least the self-supporting angle, so switch to teardrop or diamond sections where it is not.
3. **Point the apex up.** The pointed side of a teardrop faces the build direction, and the direction must be recomputed along curved channels.
4. **Avoid sealed voids.** Include at least two ports, a drain and a vent, unless the sealed volume is a validated part of the design.
5. **Design for removal first.** Slope channels, avoid dead ends and sharp internal corners, and keep blind passages short.
6. **Oversize small voids by measured bias.** Use coupon data, and note that relative error grows as diameter shrinks.
7. **Print critical holes undersized and finish them.** Use reaming, boring, or honing for bearing, press-fit, and sealing holes.
8. **Account for finishing removal in channels.** Flow-finishing and chemical polishing change the diameter and wall thickness.
9. **Keep inspection in mind.** If an internal feature cannot be measured by CT, borescope, or flow test, the design cannot be verified.
10. **Recalibrate after change.** New powder lots, parameter sets, layer thicknesses, or machine maintenance shift bias, roughness, and cleanability.

### Inspection and Verification

| Method | What It Verifies | Limitation |
| --- | --- | --- |
| **Computed tomography (CT)** | Internal geometry, wall thickness, trapped material | Voxel size sets the smallest resolvable feature, and large dense parts limit penetration |
| **Borescope or endoscope** | Surface condition and cleanliness of accessible channels | Needs line of sight and adequate diameter |
| **Pin or plug gauges** | Minimum open diameter of holes | Contact method, only for straight accessible holes |
| **Flow and pressure-drop testing** | Functional flow capacity and effective roughness | Measures the system response, not the location of a defect |
| **Leak and pressure testing** | Sealing and wall integrity | Does not reveal partial blockage |
| **Cleanliness checks** | Residual powder, such as weighing before and after, or rinse and filter particle counts | Method depends on the allowed contamination level |
| **Ultrasonic or radiographic NDE** | Wall defects and porosity | Surface roughness and geometry affect sensitivity |

**Example**

A manifold channel design for laser PBF of a metal alloy is developed as follows.

| Step | Decision | Rationale |
| --- | --- | --- |
| Channel section | 45° teardrop on horizontal runs, circles where the axis inclination is at least 45° | Roof self-support |
| Diameter | Nominal 6 mm in the data, increased by the coupon-measured bias | Hit the as-built target |
| Bends | Radius of at least 1.5 times the diameter | Lower pressure loss and easier cleaning |
| Ports | Drain at the lowest point and vent at the highest | Powder discharge |
| Sealing bores | Printed 0.5 mm undersized, then reamed | Tolerance and surface finish |
| Threaded ports | Tap-drill-size holes, tapped after build | Thread quality |
| Verification | CT of internal channels, flow test, rinse particle count | Dimensional, hydraulic, and cleanliness checks |

### Applications

- **Conformal cooling in tooling and heat sinks:** channels follow the cooled surface and carry coolant.
- **Integrated manifolds and valve bodies:** branching fluid paths replace drilled and plugged passages.
- **Fuel and combustion components:** internal passages for fuel and cooling air.
- **Heat exchangers:** dense arrays of channels, often with thin walls.
- **Lightweight structures:** open cavities and lattice-filled cavities reduce mass.
- **Medical devices and implants:** internal channels, porous regions, and instrument lumens.
- **Embedded components:** cavities that hold sensors or inserts, with the build paused for insertion.
- **Particle-damping structures:** sealed or semi-sealed cavities that contain powder by design.

### Common Pitfalls

- **Round horizontal holes at large diameter.** The crown sags or accumulates dross, so use a teardrop or diamond.
- **Sealed cavities with trapped powder.** They add mass, cannot be verified, and may behave unpredictably in heat treatment.
- **Channels that print but cannot be cleaned.** Long, narrow, blind, or tortuous passages retain powder or resin.
- **Ignoring bias on small holes and channels.** A fixed bias is a large fraction of a small diameter, and flow capacity falls steeply with diameter.
- **Assuming a printed bore is a finished bore.** Roughness, out-of-roundness, and position error require finishing for any tight tolerance.
- **Fillets on down-facing transitions.** The tangent angle at the start of the fillet is nearly horizontal, so use a chamfer.
- **Supports in unreachable cavities.** If supports cannot be removed, the design must be self-supporting.
- **Neglecting finishing removal.** Flow-finishing and chemical polishing reduce wall thickness and enlarge the channel.
- **Applying one machine's limits to another.** Minimum diameters, crown limits, and bias depend on machine, material, and parameters.
- **Teardrop apex orientation errors.** A teardrop rotated away from the build direction loses its self-supporting benefit.

**Conclusion**

Holes, channels, and internal cavities are the features that most clearly exploit AM's freedom from tool access, and also the features most constrained by formation, removal, and verification limits. Round sections are acceptable at small diameters, and larger horizontal voids need teardrop, diamond, or other pointed sections whose apex follows the build direction. Boundary bias closes small voids, so diameters are compensated from measured data and critical holes are printed undersized and finished. Powder, resin, or support removal is a design requirement that governs port size, drainage, bend geometry, and the allowable length-to-diameter ratio of blind passages. Roughness, finishing removal, and inspectability decide whether the as-built channel performs its function. A reliable design therefore treats each void as a process-specific system, validated with coupons, cleaning trials, and flow tests, and recorded with the machine, material lot, and parameter set for which it was proven.

**Related Topics**

- Overhang angles and self-supporting geometry
- Wall thickness, feature size, and resolution limits
- Powder removal strategies and trapped-volume avoidance
- Conformal cooling design and thermal-hydraulic analysis
- Internal surface finishing (abrasive flow, chemical, and electrochemical polishing)
- Support structure design and removal
- Compensatory design and calibration of geometric bias
- CT inspection of internal features and cleanliness verification