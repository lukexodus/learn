## Parcel and E-Commerce Order Picking End-Effectors


### Overview

E-commerce fulfillment robots must pick items from a mixed, unpredictable stream. A single cell may handle hard cartons, polybags, padded mailers, shrink-wrapped multipacks, bottles, and loose apparel in the same shift. The **end-effector** (end-of-arm tool, EOAT) is the hardware that makes contact with each item. It determines which items can be picked, how fast the robot can move, and how often a pick fails or two items come out together.

Most parcel and order-picking end-effectors are **vacuum-based**, because suction needs only access to one surface of the item. This suits items that sit in totes, bins, or piles. Suction is often combined with soft fingers, scoops, or clamps for items it handles poorly.

**Key Points**

- Three tasks use similar hardware but different requirements: **piece picking** (individual items from a storage tote to an order tote), **parcel induction/singulation** (separating bulk parcels onto a sorter), and **parcel unloading/sortation** (larger, heavier boxes and bags).
- The grip decision depends on surface geometry, porosity, mass, and deformability. It is not driven by SKU name alone.
- Leak flow, not only vacuum level, decides whether suction works on bags, mailers, and porous packaging.
- Throughput is limited by the combined effect of robot motion time, vacuum build/release time, and grasp success rate.
- Numeric values in this reference are representative. Actual performance varies by cup compound, surface condition, vacuum source, and robot, so validate against supplier data and trials with the real item mix.

### Order-Picking Context

```mermaid
flowchart LR
    A["Source Tote or Bulk Parcel Pile"] --> B["3D Vision and Item Detection"]
    B --> C["Grasp Planning: point, normal, zone, force"]
    C --> D["Robot Motion to Pre-Grasp"]
    D --> E["End-Effector Contact and Vacuum Build"]
    E --> F{"Grasp Verified?"}
    F -- "Yes" --> G["Lift, Weigh, Scan, Check Double Pick"]
    F -- "No" --> C
    G --> H["Transfer to Destination: order tote, sorter, or bag"]
    H --> I["Release: vacuum off, blow-off pulse"]
    I --> A
```

Common cell types:

| Cell Type | Typical Robot | Typical Items | Notes |
| --- | --- | --- | --- |
| Tote-to-tote piece picking | 6-axis arm, sometimes gantry | Small to medium items, up to a few kg | High SKU variety; frequent suction/finger trade-offs |
| Parcel induction/singulation | 6-axis arm, delta, or gantry | Cartons, polybags, mailers | Pile of mixed parcels; large cup arrays or foam pads |
| Parcel unloading/sortation | Heavy-payload arm | Larger boxes and bags | Higher payload; many cups with high flow |
| Goods-to-person station picking | Arm at a station fed by shuttles | Mixed SKUs | Compact; fast cycle time requirement |

### Item Characteristics That Drive Gripper Choice

| Property | Why It Matters | Effect on End-Effector |
| --- | --- | --- |
| Surface smoothness | Seal quality | Smooth surfaces seal with flat/bellows cups; rough surfaces need soft lips or foam |
| Porosity/perforations | Leakage flow | Needs high-flow generator and foam or large cups |
| Deformability | Seal conformity and shape change | Bellows cups conform; polybags need big pads or multiple small cups |
| Mass and mass distribution | Required force and moment | Number and placement of cups, center-of-mass coverage |
| Footprint size | Flat area available for contact | Zoned arrays avoid leaking cups outside the item |
| Fragility | Contact pressure limit | Soft cups, controlled vacuum level, soft fingers |
| Surface contamination (dust, oil, labels, tape) | Seal and cup life | Filters, cup compound choice, cleaning schedules |
| Shape (cylindrical, spherical, protruding) | Contact curvature | Small bellows cups, finger grasp, or hybrid |

```mermaid
flowchart TD
    S["Item Class"] --> Q1{"Rigid, flat, non-porous top surface?"}
    Q1 -- "Yes" --> R1["Flat or bellows cups; zone size matched to footprint"]
    Q1 -- "No" --> Q2{"Deformable bag or porous surface?"}
    Q2 -- "Yes" --> R2["Foam pad or large bellows cups; high-flow, low-vacuum source"]
    Q2 -- "No" --> Q3{"Small, cylindrical, or irregular?"}
    Q3 -- "Yes" --> R3["Small bellows cup or soft fingers; consider hybrid suction + clamp"]
    Q3 -- "No" --> Q4{"Heavy or bulky?"}
    Q4 -- "Yes" --> R4["Multi-cup large array; add scoop or edge support if needed"]
    Q4 -- "No" --> R5["Test candidates on real items; measure grasp success"]
```

### End-Effector Families

| Family | Principle | Best For | Limitations |
| --- | --- | --- | --- |
| Single suction cup | One cup on a compliant mount | Small, light, flat items | Poor moment resistance; tipping risk |
| Multi-cup array (fixed) | Several cups on one manifold | Cartons, medium boxes | Cups beyond the footprint leak; wasted flow |
| Zoned vacuum array | Valves enable groups of cups | Mixed-size parcels | More valves, tubing, and control logic |
| Foam pad gripper | Porous foam against the surface | Polybags, mailers, uneven or porous packaging | Needs high flow; foam wear and contamination |
| Soft finger / jaw gripper | Mechanical enclosing or pinching | Bottles, cylindrical items, items with no flat face | Needs side access; bin walls restrict use |
| Hybrid (suction + fingers) | Suction for lift, fingers for security | Awkward or heavy items | More mass, more complexity |
| Scoop/shovel + suction | Support under the item plus suction on top | Heavy or sagging polybags | Needs gap access under the item |
| Electroadhesion | Electrostatic attraction | Light flat items, some porous surfaces | Surface-dependent; load capacity is limited. [Unverified] Adoption in production lines is limited |
| Bernoulli/non-contact | Airflow lifts the item | Delicate flat items (e.g., wafers) | Rarely used for parcels |
| Needle grippers | Needles penetrate fabric or foam | Textiles, porous fabrics | Can damage packaging; rarely used for sealed parcels |

#### Suction Cup Types

| Cup Type | Geometry | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Flat cup | Wide, shallow lip | Large holding force on flat rigid surfaces; stable, minimal lateral deflection | Poor on curved or uneven surfaces |
| Bellows cup (1.5 to 3.5 folds) | Accordion sidewall | Conforms to curvature; absorbs height variation; tolerates tilt | Less lateral stiffness; higher internal volume (slower evacuation); can deflect under shear |
| Oval/elongated cup | Elongated seal | Narrow items, long edges | Lower force per cup than a round cup of the same width |
| Soft lip/thin lip cup | Very flexible lip | Textured or lightly porous surfaces | Lower stiffness; lip can fold or tear |
| Foam seal cup | Closed-cell or open-cell foam ring | Rough or lightly porous surfaces | Foam wear; may absorb contamination |

Cup compounds include nitrile (NBR), silicone, polyurethane (PU), and fluoroelastomers. Wear resistance, marking on the item, temperature tolerance, and grip on oily or dusty surfaces differ between compounds, so confirm with supplier data and test on the actual packaging.

#### Foam Pad Grippers

A foam gripper presses a porous elastomer pad against the item. A manifold behind the foam lets air flow through it. The pad tolerates small leaks because the generator supplies **flow** to hold the vacuum level. Foam grippers pick polybags, padded mailers, and slightly irregular surfaces well. Typical vacuum sources are high-flow ejectors and regenerative blowers.

#### Zoned Vacuum Arrays

A zoned gripper divides a cup/foam array into independently valved zones. The controller turns on only the zones that sit fully on the item. This avoids leaking cups hanging outside the item footprint, which would degrade vacuum for the whole manifold.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 420" width="820" height="420" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Zoned Vacuum End-Effector Architecture (svg_diagram)</title>
<rect x="0" y="0" width="820" height="420" fill="#ffffff" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#111111">Zoned Vacuum End-Effector Architecture (svg_diagram)</text>
<rect x="340" y="50" width="140" height="30" fill="#cfd8dc" stroke="#455a64" />
<text x="410" y="70" text-anchor="middle" font-size="12" fill="#111111">Robot flange / tool changer</text>
<rect x="355" y="80" width="110" height="26" fill="#eceff1" stroke="#455a64" />
<text x="410" y="97" text-anchor="middle" font-size="11" fill="#111111">F/T sensor (optional)</text>
<rect x="365" y="106" width="90" height="34" fill="#eceff1" stroke="#455a64" />
<text x="410" y="127" text-anchor="middle" font-size="12" fill="#111111">Z-compliance</text>
<line x1="410" y1="140" x2="410" y2="160" stroke="#333333" stroke-width="2" />
<rect x="180" y="160" width="460" height="30" fill="#b0bec5" stroke="#37474f" />
<text x="410" y="180" text-anchor="middle" font-size="12" fill="#111111">Manifold plate with zone ports</text>
<line x1="260" y1="190" x2="260" y2="200" stroke="#333333" stroke-width="2" />
<line x1="410" y1="190" x2="410" y2="200" stroke="#333333" stroke-width="2" />
<line x1="560" y1="190" x2="560" y2="200" stroke="#333333" stroke-width="2" />
<rect x="225" y="200" width="70" height="26" fill="#fff9c4" stroke="#827717" />
<text x="260" y="218" text-anchor="middle" font-size="12" fill="#111111">V1 (open)</text>
<rect x="375" y="200" width="70" height="26" fill="#fff9c4" stroke="#827717" />
<text x="410" y="218" text-anchor="middle" font-size="12" fill="#111111">V2 (open)</text>
<rect x="525" y="200" width="70" height="26" fill="#eeeeee" stroke="#9e9e9e" stroke-dasharray="4 3" />
<text x="560" y="218" text-anchor="middle" font-size="12" fill="#555555">V3 (closed)</text>
<line x1="260" y1="226" x2="260" y2="232" stroke="#333333" stroke-width="2" />
<line x1="235" y1="232" x2="285" y2="232" stroke="#333333" stroke-width="2" />
<line x1="235" y1="232" x2="235" y2="242" stroke="#333333" stroke-width="2" />
<line x1="285" y1="232" x2="285" y2="242" stroke="#333333" stroke-width="2" />
<line x1="410" y1="226" x2="410" y2="232" stroke="#333333" stroke-width="2" />
<line x1="385" y1="232" x2="435" y2="232" stroke="#333333" stroke-width="2" />
<line x1="385" y1="232" x2="385" y2="242" stroke="#333333" stroke-width="2" />
<line x1="435" y1="232" x2="435" y2="242" stroke="#333333" stroke-width="2" />
<line x1="560" y1="226" x2="560" y2="232" stroke="#9e9e9e" stroke-width="2" stroke-dasharray="4 3" />
<line x1="535" y1="232" x2="585" y2="232" stroke="#9e9e9e" stroke-width="2" stroke-dasharray="4 3" />
<line x1="535" y1="232" x2="535" y2="242" stroke="#9e9e9e" stroke-width="2" stroke-dasharray="4 3" />
<line x1="585" y1="232" x2="585" y2="242" stroke="#9e9e9e" stroke-width="2" stroke-dasharray="4 3" />
<polygon points="227,242 243,242 253,272 217,272" fill="#90caf9" stroke="#1f4e79" />
<polygon points="277,242 293,242 303,272 267,272" fill="#90caf9" stroke="#1f4e79" />
<polygon points="377,242 393,242 403,272 367,272" fill="#90caf9" stroke="#1f4e79" />
<polygon points="427,242 443,242 453,272 417,272" fill="#90caf9" stroke="#1f4e79" />
<polygon points="527,242 543,242 553,272 517,272" fill="none" stroke="#9e9e9e" stroke-dasharray="4 3" />
<polygon points="577,242 593,242 603,272 567,272" fill="none" stroke="#9e9e9e" stroke-dasharray="4 3" />
<rect x="190" y="274" width="300" height="50" fill="#d7b98e" stroke="#8d6e63" />
<text x="340" y="304" text-anchor="middle" font-size="12" fill="#111111">Parcel (carton or polybag)</text>

<text x="260" y="350" text-anchor="middle" font-size="12" fill="`#111111`">Zone A: ON</text>

<text x="410" y="350" text-anchor="middle" font-size="12" fill="`#111111`">Zone B: ON</text>

<text x="560" y="350" text-anchor="middle" font-size="12" fill="`#555555`">Zone C: OFF (no contact)</text>

<rect x="680" y="150" width="120" height="50" fill="#eceff1" stroke="#455a64" />
<text x="740" y="170" text-anchor="middle" font-size="12" fill="#111111">Vacuum source</text>
<text x="740" y="186" text-anchor="middle" font-size="11" fill="#111111">ejector / blower</text>
<line x1="680" y1="175" x2="640" y2="175" stroke="#1f4e79" stroke-width="3" />
<circle cx="660" cy="175" r="10" fill="#ffffff" stroke="#333333" />
<text x="660" y="179" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">P</text>
<text x="740" y="225" text-anchor="middle" font-size="11" fill="#111111">P = vacuum pressure sensor</text>
<text x="740" y="245" text-anchor="middle" font-size="11" fill="#111111">Blow-off port aids release</text>

<text x="20" y="395" font-size="12" fill="`#111111`">Only zones fully on the item are opened. Cups outside the footprint stay valved off, so they do not leak.</text>

</svg>

#### Soft Fingers and Hybrid Grippers

Items with no accessible flat face, such as bottles, tubes, and some cosmetics, are often better handled by soft fingers or small parallel-jaw grippers. These need side clearance, which bin walls and neighboring items limit. Hybrid end-effectors add suction for fast contact and lift, and clamping fingers for security during high acceleration. The cost is added mass, wiring, and control complexity.

### Vacuum Generation and Pneumatics

| Source | Typical Behavior | Strengths | Limitations |
| --- | --- | --- | --- |
| Single-stage ejector | Compressed air creates vacuum via the Venturi effect | Compact, light, can mount at the tool, fast response | Air consumption; moderate flow |
| Multi-stage ejector | Staged nozzles | Higher flow at low-to-medium vacuum, better efficiency | Larger, more costly |
| Regenerative blower | Electric blower creating low vacuum, high flow | Excellent for leaky surfaces; no compressed air needed | Low maximum vacuum; heavier; usually not on the arm |
| Vacuum pump (rotary vane, diaphragm) | Mechanical pump with a reservoir | High vacuum, steady supply | Higher cost and maintenance; tubing volume affects response |

**Vacuum level versus flow.** A sealed grip on a smooth carton needs a high vacuum level at low flow. A grip on a polybag or perforated mailer needs sustained high flow at a low vacuum level. Choosing the wrong generator is a common cause of failure on porous items.

#### Evacuation Time Estimate

For an ideal constant volumetric pumping speed $S$ (referenced at the tool's operating pressure), the time to reduce the pressure in a closed volume $V$ from absolute pressure $p_0$ to $p_1$ is:

$$t = \frac{V}{S}\ln\frac{p_0}{p_1}$$

Real ejectors lose capacity as vacuum rises, so the real time is longer. Treat this as a lower-bound estimate.

#### Leak Flow Estimate

A leak through an effective area $A_{leak}$ at pressure difference $\Delta P$ can be approximated by orifice flow:

$$Q \approx C_d\,A_{leak}\sqrt{\frac{2\Delta P}{\rho}}$$

where $C_d$ is a discharge coefficient and $\rho$ is air density. This is an incompressible approximation, and error grows at larger pressure ratios.

**Example**

Evacuation time:

- Tubing plus cup volume $V = 0.05$ L
- Effective pumping speed $S = 0.5$ L/s
- Target: from 101.3 kPa absolute to about 40 kPa absolute (roughly 61 kPa gauge)

$$t = \frac{0.05}{0.5}\ln\frac{101.3}{40} \approx 0.1 \times 0.929 \approx 0.093\ \text{s}$$

Leak flow on a porous item:

- Effective leak area $A_{leak} = 5\ \text{mm}^2 = 5\times10^{-6}$ m²
- $\Delta P = 30$ kPa, $\rho = 1.2$ kg/m³, $C_d = 0.6$

$$Q \approx 0.6 \times 5\times10^{-6} \times \sqrt{\frac{2 \times 30000}{1.2}} \approx 6.7\times10^{-4}\ \text{m}^3/\text{s} \approx 40\ \text{L/min}$$

**Conclusion**

A leak area of only a few square millimeters demands tens of liters per minute at moderate vacuum. A small ejector sized only for sealed cartons would fail to hold this item. This is why porous packaging needs a high-flow source and foam or large-area contact.

### Holding Force Sizing

The theoretical force from one cup of diameter $d$ at gauge vacuum $\Delta P$, with an efficiency factor $\eta$ for seal losses and surface condition, is:

$$F_{cup} = \eta\,\Delta P\,\frac{\pi d^2}{4}$$

For a top-down pick moved with peak accelerations $a_z$ (vertical) and $a_x$ (horizontal), two separate checks apply, with $N$ active cups, safety factor $SF$, and friction coefficient $\mu$:

$$N\,F_{cup} \ge SF \cdot m(g + a_z) \qquad \text{(normal check)}$$



$$\mu\,N\,F_{cup} \ge SF \cdot m\,a_x \qquad \text{(shear check)}$$

#### Center-of-Mass Coverage

Cups must surround the item's center of mass. For two cups spaced $s$ apart, with the center of mass offset $e$ from their midpoint, the worst-case static load on the more heavily loaded cup is:

$$R_{max} = W\left(\frac{1}{2} + \frac{|e|}{s}\right)$$

where $W = m(g + a_z)$. The cup must satisfy $R_{max} \le F_{cup}/SF$, and $|e| < s/2$ is needed to keep the center of mass between the cups.

**Example**

A 1.5 kg carton, 40 mm bellows cups, $\Delta P = 60$ kPa, $\eta = 0.7$, $SF = 2$, $\mu = 0.4$, $a_z = 4$ m/s², $a_x = 8$ m/s²:

- Cup area: $A = \pi(0.04)^2/4 = 1.257\times10^{-3}$ m²
- Cup force: $F_{cup} = 0.7 \times 60000 \times 1.257\times10^{-3} \approx 52.8$ N
- Normal check: required $2 \times 1.5 \times 13.81 \approx 41.4$ N, so $N = 1$ passes
- Shear check: required $2 \times 1.5 \times 8 = 24$ N, so $N \ge 24/(0.4 \times 52.8) \approx 1.14$, giving $N = 2$
- Center-of-mass check with 2 cups: $s = 100$ mm, $e = 30$ mm, $W = 1.5 \times 13.81 \approx 20.7$ N gives $R_{max} \approx 20.7 \times (0.5 + 0.3) \approx 16.6$ N, which is below $52.8/2 = 26.4$ N

**Conclusion**

Shear, not lift, sets the cup count. Two cups placed around the center of mass satisfy all three checks. Real surfaces vary, so use supplier cup data and validate by drop and shake tests with the actual packaging.

### Zone Selection Logic

The controller picks the set of zones that sit fully on the item's top surface. A simple rule activates a zone when its coverage ratio meets a threshold.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Zone:
    name: str
    x_min: float
    x_max: float
    y_min: float
    y_max: float

def overlap(a_min, a_max, b_min, b_max):
    return max(0.0, min(a_max, b_max) - max(a_min, b_min))

def select_zones(zones, item_w, item_d, cx=0.0, cy=0.0, threshold=0.9):
    ix_min, ix_max = cx - item_w / 2, cx + item_w / 2
    iy_min, iy_max = cy - item_d / 2, cy + item_d / 2
    active, report = [], {}
    for z in zones:
        ox = overlap(z.x_min, z.x_max, ix_min, ix_max)
        oy = overlap(z.y_min, z.y_max, iy_min, iy_max)
        area = (z.x_max - z.x_min) * (z.y_max - z.y_min)
        cov = (ox * oy) / area
        report[z.name] = cov
        if cov >= threshold:
            active.append(z.name)
    return active, report

xs = [(-75, -25), (-25, 25), (25, 75)]
ys = [(-50, 0), (0, 50)]
zones = [Zone(f"r{r}c{c}", x0, x1, y0, y1)
         for r, (y0, y1) in enumerate(ys)
         for c, (x0, x1) in enumerate(xs)]

active, report = select_zones(zones, item_w=120, item_d=100)
for name, cov in report.items():
    print(f"{name}: coverage {cov:.2f}")
print("Active:", active)
```

**Output**



```
r0c0: coverage 0.70
r0c1: coverage 1.00
r0c2: coverage 0.70
r1c0: coverage 0.70
r1c1: coverage 1.00
r1c2: coverage 0.70
Active: ['r0c1', 'r1c1']
```

**Conclusion**

Only the two center zones are fully on the 120 × 100 mm footprint, so the four edge zones stay closed. In production, add the item's pose uncertainty to the threshold, and fall back to a smaller cup set or a different grasp point when no zone reaches the threshold.

### Sensing and Grasp Verification

| Sensor | What It Measures | Use |
| --- | --- | --- |
| Vacuum pressure transducer (per manifold or zone) | Vacuum level over time | Seal detection, leak detection, drop detection |
| Vacuum flow sensor | Air flow through the circuit | Distinguishes a leaky grip from a sealed grip |
| Force-torque sensor | Contact force and payload weight | Item weight check, contact detection, double-pick detection |
| Proximity/optical sensor | Item presence in the gripper | Presence confirmation |
| Cup deflection or compliance-stroke sensor | Z-compliance travel | Contact detection and over-travel protection |
| Camera on the arm or in the cell | Picked item identity and count | Double-pick detection, barcode scan |

#### Vacuum Signature Classification

A grasp can be classified from the pressure-versus-time curve after the valve opens:

- **Good seal:** pressure drops rapidly and settles at a plateau near the source's capability.
- **Partial seal (leak):** pressure drops but plateaus at a lower vacuum than expected, so the flow sensor shows significant flow.
- **No seal:** pressure barely changes.
- **Seal loss during transfer:** pressure rises mid-motion, indicating a drop in progress.

#### Double-Pick Detection

A force-torque sensor or scale weighs the held item and compares it to the expected SKU weight:

$$\left|m_{meas} - m_{exp}\right| \le \max(k\,\sigma_m,\ \epsilon)$$

where $\sigma_m$ is measurement and SKU weight variability, $k$ is a tolerance multiplier, and $\epsilon$ is a minimum absolute tolerance. Items with highly variable weight (such as liquids with different fill levels) need wider tolerances, which reduces detection sensitivity. Combine weight checks with vision or a barcode scan for stronger confirmation.

### Grasp Planning and Execution

```mermaid
flowchart TD
    P["Perception: depth image and segmentation"] --> G["Generate suction grasp candidates"]
    G --> S["Score candidates: flatness, area, seal likelihood, distance to center of mass"]
    S --> Z["Select zones or cups for best candidate"]
    Z --> M["Plan collision-free approach along surface normal"]
    M --> C["Contact: compliance absorbs over-travel"]
    C --> V["Open valve and monitor vacuum"]
    V --> D{"Seal OK?"}
    D -- "Yes" --> L["Lift and run weight check"]
    D -- "No" --> R["Retract and replan with next candidate"]
    R --> S
    L --> W{"Weight matches SKU?"}
    W -- "Yes" --> T["Transfer to destination"]
    W -- "No" --> X["Return item or route to exception"]
```

Grasp scoring uses features such as local surface flatness, available contact area, estimated surface normal, distance from the item's center of mass, and cup tilt relative to the surface. Learned models, such as suction grasp-quality networks trained on simulated and real data, are widely used. The Dex-Net 3.0 research system is a well-known example that models seal formation and wrench resistance.

Execution details:

- **Approach along the surface normal.** Cups seal best when nearly perpendicular to the surface. Tilt tolerance depends on cup type and varies between products.
- **Z-compliance.** A spring plunger or compliant mount absorbs position error and over-travel. The required stroke is typically tens of millimeters, depending on depth error and approach speed.
- **Contact speed.** Slow the final approach to limit impact and to avoid pushing items out of the bin.
- **Vacuum timing.** Start vacuum shortly before contact so that the seal forms as the lip touches, rather than waiting until the robot has stopped.
- **Release.** Close the vacuum valve, then apply a short blow-off pulse to break the seal and clear dust. Excessive blow-off can disturb neighboring items or shift the placed item.

### Throughput and Payload Budget

#### Cycle Time

A trapezoidal move of distance $d$ with limits $v_{max}$ and $a$ takes

$$t = \frac{d}{v_{max}} + \frac{v_{max}}{a} \quad \text{if } d \ge \frac{v_{max}^2}{a}, \qquad t = 2\sqrt{\frac{d}{a}} \quad \text{otherwise.}$$

The acceleration limit is often set by grip security and payload rather than by the robot's capability. Effective picks per hour account for failed attempts:

$$PPH_{eff} = \frac{3600}{t_{cycle}} \cdot p_{success}$$

```python
import math

def move_time(d, v_max, a):
    d_ramp = v_max**2 / a
    if d >= d_ramp:
        return d / v_max + v_max / a
    return 2.0 * math.sqrt(d / a)

v_max, a = 2.0, 8.0

t_approach = move_time(0.4, v_max, a)
t_grasp = 0.15
t_lift = move_time(0.3, v_max, a)
t_transfer = move_time(1.0, v_max, a)
t_release = 0.10
t_return = move_time(1.0, v_max, a)
t_overhead = 0.30

t_cycle = (t_approach + t_grasp + t_lift + t_transfer
           + t_release + t_return + t_overhead)
p_success = 0.96

pph_gross = 3600.0 / t_cycle
pph_eff = pph_gross * p_success

print(f"Cycle time      : {t_cycle:.3f} s")
print(f"Gross rate      : {pph_gross:.1f} picks/h")
print(f"Effective rate  : {pph_eff:.1f} picks/h")
```

**Output**



```
Cycle time      : 2.885 s
Gross rate      : 1248.0 picks/h
Effective rate  : 1198.1 picks/h
```

**Conclusion**

At the stated limits, a 96% first-attempt success rate costs about 50 picks per hour. Raising grasp reliability can matter as much as raising robot speed. Real cells overlap perception with motion and vary distances by pick location, so measure rates on the real item mix.

#### Payload Budget

The robot's rated payload must cover the heaviest item and all tool mass, with margin for center-of-gravity offset and dynamics:

$$m_{required} = (m_{item,max} + m_{EOAT}) \cdot (1 + \text{margin})$$

**Example**

- Cups and manifold: 0.9 kg
- Valves and ejector: 0.5 kg
- Force-torque sensor: 0.3 kg
- Compliance unit: 0.2 kg
- Tool changer pair: 0.4 kg
- EOAT total: 2.3 kg
- Heaviest item: 3.0 kg
- With a 25% margin: $(3.0 + 2.3) \times 1.25 \approx 6.6$ kg

**Conclusion**

Select a robot whose rated payload exceeds about 6.6 kg at the actual tool center-of-gravity offset. Check the manufacturer's load chart for the offset and inertia limits, because a rated payload applies only within those limits.

### Mechanical and Pneumatic Integration

- **Tool changer:** Quick-change couplers carry air, vacuum, and electrical signals. They support swapping between a suction array and a finger gripper for different item classes. Consider adding the tool changer's mass and cycle time.
- **Tube routing:** Short, large-bore vacuum lines reduce evacuation volume and flow resistance. Minimize bends and avoid thin tubes on high-flow circuits.
- **Valve placement:** Mount zone valves close to the cups to cut the dead volume that must be evacuated and vented.
- **Filtration:** Place a filter between the cups and the generator. Cardboard dust and fibers clog ejectors and blowers.
- **Cable management:** Dress cables and tubes along the arm to avoid snagging in the bin. Include strain relief.
- **Rigid frame:** Use a stiff, light frame (aluminum or composite) so that tool vibration does not slow settling after motion.
- **Fieldbus:** IO-Link-enabled ejectors and valve manifolds allow remote parameter setting, sensor readout, and diagnostics through a single connection.

### Reliability and Maintenance

| Issue | Cause | Mitigation |
| --- | --- | --- |
| Cup wear and tears | Abrasion, cardboard edges, repeated flexing | Inspection schedule; replace by cycle count or by seal-quality trend |
| Dust and adhesive buildup | Cardboard, tape, labels | Cleaning routines; filters; cup compounds that resist contamination |
| Filter clogging | Debris in the vacuum path | Differential pressure monitoring; scheduled replacement |
| Compressed air quality | Moisture, oil, particulates | Dryers, filters, and regulators at the supply |
| Foam degradation | Contamination, compression set | Replace on condition; keep spares |
| Static buildup | Plastic films, fast motion | Ionization or ESD-safe parts for sensitive goods |

Track **mean picks between failures**, first-attempt grasp success, and vacuum signature trends per cup set. A gradual drop in plateau vacuum or a rise in time-to-seal is an early warning for cup or filter wear.

### Safety and Standards

- Robot systems follow ISO 10218 (industrial robots and robot systems) and the risk assessment principles of ISO 12100. Collaborative operation is governed by the collaborative-robot requirements associated with ISO 10218 and ISO/TS 15066. Standards are revised periodically, so confirm the current editions.
- Safety-related control functions, such as safe torque off and safely limited speed, are normally designed to ISO 13849-1.
- **Loss of vacuum or air:** Vacuum retention (check) valves, reservoirs, and mechanical supports can limit item drops. Do not rely on them as the only safeguard when personnel or sensitive goods are below the transfer path.
- **Sharp or heavy items:** Edges, protruding parts, and heavy items can cause injuries if dropped or ejected by blow-off. Restrict access to the cell, and use guarding or protective measures consistent with the risk assessment.
- **Pinch points:** Fingers and clamps create pinch hazards. Limit force and speed in collaborative settings, and verify against the applicable limits.
- **Noise:** Ejectors and blow-off valves can be loud. Include silencers and measure exposure.
- **Lockout:** Isolate and depressurize pneumatic and vacuum lines before maintenance.

### Troubleshooting

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| Item drops during transfer | Insufficient shear capacity, low vacuum, or seal loss | Add cups or lower acceleration; check leak flow; replace worn cups |
| Seal never forms on polybag | Cup type or generator mismatch, wrinkled surface | Switch to foam or larger bellows; use high-flow source; choose a smoother grasp point |
| Vacuum builds slowly | Large dead volume, small tubing, clogged filter, low supply pressure | Shorten lines, use larger bore, replace the filter, check air supply |
| Item swings or rotates | Grasp point off the center of mass, single cup | Add a second cup or shift the grasp point; slow the first acceleration phase |
| Two items picked together | Adhesion, static, nested items, or tolerance too wide | Tighten weight tolerance, add a vision check, change grasp point |
| Cups leak at the edges of small items | Active cups extend beyond the footprint | Use zoned control; choose a smaller cup set |
| Item pushed away during approach | Contact speed too high, blow-off residual flow | Slow the final approach; start vacuum earlier; check for blow-off leakage |
| Items stuck to cups after release | Static or sticky surface, weak blow-off | Increase blow-off pulse; use anti-static parts; clean the cups |
| Frequent cup replacement | Abrasion, wrong compound, high contact speed | Test alternative compounds; reduce contact speed; inspect the pick surface |
| Inconsistent weight readings | Residual vibration, cable drag on the sensor | Wait for settling; improve cable routing; filter the signal |

### Design Checklist

1. Characterize the SKU mix: mass range, dimensions, packaging type, surface condition, and porosity.
2. Classify the items and pick a gripper family for each class. Decide whether a tool changer is needed.
3. Size cups or pads with the normal, shear, and center-of-mass checks.
4. Choose the vacuum source based on required vacuum level and leak flow, not only on sealed-cup behavior.
5. Define zones that match the common footprints, and confirm that zone selection logic handles pose uncertainty.
6. Add sensing: vacuum pressure, flow where leakage matters, weight checks, and a presence check.
7. Set motion limits from verified grip security, then compute the cycle time.
8. Complete the payload budget, including the tool changer and sensors, and verify against the robot's load chart.
9. Plan for maintenance: filters, cup inspection, and spare parts.
10. Complete the risk assessment, and validate with trials on the real item mix before commissioning.

**Related Topics**

- Suction cup materials, geometries, and wear modeling
- High-flow vacuum generation: ejector and regenerative blower selection
- Grasp planning with deep learning for suction and multi-modal grasping
- Parcel singulation and induction cell design
- Mixed-case and truck-unloading end-effectors
- Soft robotic fingers and underactuated grippers for item variety
- Tool changers and multi-gripper cell strategies
- Double-pick detection and exception handling workflows
- Safety design for robotic piece-picking cells