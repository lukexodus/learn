## Multicup Arrays and Zoned Vacuum Plates


### Overview

When a single suction cup cannot carry the load, resist the torque, or cover the footprint of a workpiece, the gripper uses many cups or a plate with many openings. Two architectures dominate:

- **Multicup arrays**: several discrete cups (bellows, flat, oval, or foam) mounted on a frame, bar, or manifold, each with its own fitting and optionally its own valve, plunger, or sensor.
- **Zoned vacuum plates**: a plate or foam-faced gripper with an internal vacuum chamber or channel network, divided into independently switchable **zones** so that only the zones covered by the workpiece are activated.

Both aim to distribute holding force, tolerate size and position variation, limit leakage, and give the control system a way to confirm part presence per region.

**Key Points**

- Total holding force is the sum of the force at each sealed cup or zone, but only covered, sealed elements contribute. Uncovered elements are leaks.
- Leakage management (valves, zoning, flow-limiting fittings) is generally more important than adding more cups.
- Layout must resist both lift loads and torque. The geometric arrangement of cups sets moment capacity.
- A single common vacuum supply shares flow among all active elements, so vacuum level, flow capacity, and generator size must be considered as a system.
- Published values for flow, valve behavior, and zone performance are typical. Always confirm against manufacturer datasheets and validate with real parts.

### Architecture Comparison

| Aspect | Multicup array | Zoned vacuum plate (foam or sealed) |
| --- | --- | --- |
| Contact elements | Discrete cups | Foam gasket, grid of openings, or sealing lips on a plate |
| Surface suitability | Smooth, sealed, rigid or semi-rigid surfaces | Porous, rough, uneven, or cartons (foam), flat sheets and panels |
| Leak tolerance | Low per cup, improved with valves | Higher for foam, depends on zone design |
| Size adaptability | Needs cup repositioning or valve groups | Zone switching adapts to different footprints |
| Compliance | Bellows, plungers, swivels | Foam compression, floating plate |
| Positional accuracy | High with rigid fittings | Lower with soft foam |
| Mass | Often lower | Often higher (plate, chamber, valves) |
| Flow requirement | Moderate | Frequently high for leaky surfaces |
| Typical uses | Sheet metal, panels, glass, plastic parts | Cartons, trays, bags on layers, mixed-SKU palletizing |

### Layout Geometry and Load Resistance

#### Holding Force and Cup Count

For $n$ active, sealed cups of equal effective area at vacuum differential $\Delta P$:

$$F_{total} = n \cdot \Delta P \cdot A_{eff}$$

The required force, including a safety factor $S$, mass $m$, gravity $g$, and peak acceleration $a$ along the load direction, is:

$$F_{req} = S \cdot m \cdot (g + a)$$

The cup count must satisfy $F_{total} \ge F_{req}$. [Inference] Designers commonly size the array so that the load is still held if one cup fails or leaks, which is a form of redundancy. The appropriate level of redundancy depends on risk and applicable safety requirements.

#### Torque and Moment Resistance

When the center of mass is offset from the cup centroid, or when the part rotates during acceleration, a moment acts on the array. Cups farther from the rotation axis resist more moment. For cups at distances $r_i$ from the centroid, each carrying a force $F_i = \Delta P \cdot A_{eff}$, an approximate peel-moment capacity about a given axis is:

$$M_{cap} \approx \sum_i F_i \cdot r_{i,\perp}$$

where $r_{i,\perp}$ is the perpendicular distance from the axis. This is a simplification, since it assumes the cups on the "tension" side of the axis share the load. A more conservative approach uses only the cups on the side that is being pulled away from the part, or treats the cups as springs and solves for their load distribution.

The required moment capacity is:

$$M_{req} = S \cdot m \cdot (g + a) \cdot e$$

where $e$ is the offset between the center of mass and the cup centroid (or lever arm of the relevant force).

**Shear (side) loading** is limited by friction:

$$F_{shear,cap} \approx \mu \cdot F_{total}$$

and should satisfy $F_{shear,cap} \ge S \cdot m \cdot a_\parallel$. The friction coefficient $\mu$ depends strongly on the cup material, the surface, and contamination, so use vendor data or testing.

[Inference] On flexible or thin workpieces, the load is not distributed equally among cups, since the part sags and cups near the edges can peel first. Spacing and stiffness of the part matter as much as total capacity.

#### Layout Rules of Thumb

| Guideline | Rationale |
| --- | --- |
| Place cups symmetrically about the center of mass | Minimizes moment loading |
| Spread cups as far apart as the part allows | Increases moment arm and torque capacity |
| Keep cups away from edges by at least a few mm to one cup radius [Inference] | Avoids edge leakage and peel; the margin depends on the part |
| Keep spacing small enough to prevent part sagging | Prevents unsupported spans that lift away at the edges |
| Avoid placing cups over holes, slots, seams, or embossed zones | Prevents leaks |
| Place at least three cups (non-collinear) for rigid planar parts | Gives a stable plane |
| Use two cups minimum for narrow or elongated parts (with oval cups) | Provides torque resistance in two directions |
| Use cups of equal height and compliance | Equal load sharing |
| For flexible sheets, add intermediate cups or a support plate | Limits sagging and sliding |

### Array Layout Examples

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 270" width="720" height="270" role="img" aria-labelledby="layoutTitle">
<title id="layoutTitle">Multicup Array Layouts (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-family="sans-serif" fill="currentColor">Multicup Array Layouts (svg_diagram)</text>

<rect x="40" y="60" width="180" height="120" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="2" />
<circle cx="80" cy="90" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="180" cy="90" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="80" cy="150" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="180" cy="150" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="130" cy="120" r="3" fill="currentColor" />
<text x="130" y="205" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Symmetric 2 x 2</text>
<text x="130" y="223" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Flat panel, centered mass (dot)</text>

<rect x="270" y="85" width="190" height="70" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="2" />
<ellipse cx="320" cy="120" rx="22" ry="12" fill="none" stroke="currentColor" stroke-width="2" />
<ellipse cx="410" cy="120" rx="22" ry="12" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="365" cy="120" r="3" fill="currentColor" />
<text x="365" y="205" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Oval cups on elongated part</text>
<text x="365" y="223" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Long axis aligned with the part</text>

<rect x="510" y="60" width="180" height="120" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="2" />
<line x1="570" y1="60" x2="570" y2="180" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="630" y1="60" x2="630" y2="180" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="510" y1="120" x2="690" y2="120" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" />
<rect x="510" y="60" width="120" height="60" fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="2" />
<text x="570" y="95" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Active zones</text>
<text x="660" y="155" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Off</text>
<text x="600" y="205" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Zoned plate</text>
<text x="600" y="223" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Only covered zones are switched on</text>
<text x="360" y="255" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Schematic only. Real layouts depend on the part geometry and load.</text>
</svg>

### Vacuum Supply for Multiple Cups

#### Flow Sharing and Leakage

All cups on one supply compete for the same flow. For an ejector or pump with free-flow capacity $Q_{free}$ and maximum vacuum $\Delta P_{max}$, a first approximation of working vacuum is:

$$\Delta P \approx \Delta P_{max}\left(1 - \frac{Q_{leak}}{Q_{free}}\right)$$

where $Q_{leak}$ is the total leakage flow from all active elements. [Inference] This linear form is a simplification, since real generator curves are nonlinear. Use the manufacturer's flow-versus-vacuum curve for design.

Leakage is the sum of seal leakage of covered cups plus the open-orifice leakage of uncovered cups:

$$Q_{leak} = \sum_{i \in covered} Q_{seal,i} + \sum_{j \in uncovered} Q_{open,j}$$

For an uncovered cup, $Q_{open,j}$ can be much larger than $Q_{seal,i}$, so a single missed cup can collapse the vacuum for the entire array. This is why valve strategies matter.

#### Dead Volume and Evacuation Time

Larger arrays have larger total volume $V_{total}$ (cups, fittings, tubes, and manifold). The approximate time to reach a target vacuum with effective pumping speed $S_{eff}$ is:

$$t \approx \frac{V_{total}}{S_{eff}} \ln\!\left(\frac{P_{atm}}{P_{atm}-\Delta P}\right)$$

[Inference] This assumes constant effective speed, so it is optimistic. The same volume also lengthens the blow-off and release time.

#### Centralized vs. Distributed Generation

| Approach | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| **Central generator** | One pump or ejector supplies all cups through a manifold | Simple, shared maintenance | Long lines, large volume, one leak affects all |
| **Distributed ejectors** | A small ejector per cup or per zone, on the gripper | Fast response, fault isolation, low dead volume | More compressed-air connections, noise, air consumption |
| **Hybrid** | Central pump for the base vacuum plus local valves or ejectors | Balanced | Higher complexity |
| **Blower-based (side-channel, regenerative)** | High-flow, low-vacuum supply | Good for porous and cartons | Lower maximum vacuum, needs flow-sized plumbing |

### Valve Strategies

#### Per-Cup Valve Options

| Valve type | Mechanism | Best for | Notes |
| --- | --- | --- | --- |
| **Flow-limiting (vacuum-saver) fitting** | Floating ball or poppet restricts flow if the cup is open | Variable coverage, mixed-size parts | Restricts but may not fully block flow |
| **Self-closing mechanical valve** | Closes when the cup is not pressed onto a surface, opens on contact | Cups that must remain isolated until touched | Contact-actuated, check mechanism |
| **Check valve** | Blocks backflow | Retention during supply interruption | Does not isolate leakage on its own |
| **Solenoid valve per cup or zone** | Electrically switched | Programmable zones, mixed-SKU | Cost, wiring, response time |
| **Pneumatic-pilot valve** | Compressed-air actuated | Remote switching | Needs a pilot air line |

#### Zone Switching Concepts

```mermaid
flowchart TD
    A["Compressed air or vacuum source"] --> B["Main vacuum manifold"]
    B --> C["Zone valve 1"]
    B --> D["Zone valve 2"]
    B --> E["Zone valve 3"]
    C --> F["Zone 1: cups or plate segment"]
    D --> G["Zone 2: cups or plate segment"]
    E --> H["Zone 3: cups or plate segment"]
    F --> I["Zone vacuum sensor 1"]
    G --> J["Zone vacuum sensor 2"]
    H --> K["Zone vacuum sensor 3"]
    I --> L["Controller"]
    J --> L
    K --> L
    L --> C
    L --> D
    L --> E
```

#### Pressure-Based Zone Detection

Some systems avoid explicit selection and instead use passive valves that open only when a surface is present. Others use a recipe-based approach, where the controller knows the part size (from the product recipe or a vision system) and opens the matching zones before the pick. [Inference] Recipe-based zoning is more predictable, while passive valving is more tolerant of unexpected part positions, but their behavior varies between products and applications.

### Zoned Vacuum Plates

#### Construction

A zoned plate commonly contains:

- **Base plate or housing** (aluminum, plastic, or composite) with internal chambers or a channel network.
- **Zone dividers** that separate chambers.
- **Contact layer**: closed-cell or open-cell foam, a sealing rubber, or a perforated surface with a sealing gasket.
- **Zone ports** with fittings or valves connecting each chamber to the vacuum supply.
- **Valves** (solenoid, pneumatic, or passive) per zone, sometimes integrated.
- **Sensors**: vacuum switches or pressure sensors per zone, or on the common line.
- **Mounting interface** to a robot flange, often with compliance for crash protection.

#### Foam Contact Layers

| Foam type | Characteristics | Typical uses |
| --- | --- | --- |
| **Closed-cell foam (EPDM, NBR, PE, silicone)** | Seals at the surface, limited air passes through the foam itself | Smooth and moderately rough surfaces, cartons, panels |
| **Open-cell foam** | Air can pass through the foam body | Porous or irregular surfaces, cartons with gaps |
| **Foam with a perforated membrane or cap** | Controlled openings with a sealing surface | Targeted vacuum distribution |
| **Foam with a vacuum-distribution grid** | Channels pull vacuum evenly | Large flat panels |

Foam compresses, which provides tolerance to roughness and height variation, but it can also absorb contaminants, wear, and take a compression set. [Inference] Foam life depends strongly on dust, moisture, and surface abrasiveness, so replacement intervals are best set from field experience.

#### Vacuum Distribution in a Zone

For a zone with area $A_z$ and a porous contact layer, the resulting force is:

$$F_z = \Delta P_z \cdot A_z \cdot \eta_z$$

where $\Delta P_z$ is the vacuum differential in the zone and $\eta_z$ is an effective-area factor (the fraction of the zone area that is sealed and under vacuum, which is typically below 1 for foam with perforations or edge losses).

When a workpiece covers a zone only partially, the force contribution scales approximately with the covered fraction, but the uncovered portion leaks. For zone $z$ with coverage fraction $c_z$ (0 to 1), a first-order approximation is:

$$F_z \approx c_z \cdot \Delta P_z \cdot A_z \cdot \eta_z$$

[Inference] The actual vacuum level $\Delta P_z$ falls as $c_z$ drops because leakage grows, so force falls faster than linearly. Zone activation therefore typically requires a minimum coverage threshold.

#### Zone Sizing

| Consideration | Guideline |
| --- | --- |
| Zone size relative to the smallest part | At least one full zone should be fully covered by the smallest workpiece [Inference] |
| Zone granularity | Smaller zones give finer adaptation but more valves, ports, and wiring |
| Zone shape | Rectangular grids are common. Concentric or strip shapes suit special part geometries |
| Edge zones | Often kept separate to enable partial-pallet or layer-edge picks |
| Zone flow capacity | Each zone must have enough flow to hold vacuum against the leakage of its foam and workpiece |

### Zone Activation Logic

#### Selecting Active Zones

Given part dimensions $(L_p, W_p)$ and position, the controller selects zones whose coverage fraction is above a threshold $c_{min}$:

$$\text{active}(z) = \begin{cases} 1 & c_z \ge c_{min} \\ 0 & c_z < c_{min} \end{cases}$$

Setting $c_{min}$ too low activates zones that leak. Setting it too high leaves capacity unused. [Inference] Typical thresholds are chosen between about 0.7 and 1.0 for foam-based plates and are tuned during commissioning.

#### Multi-Package Picking

For layer picking of multiple cartons or bags, the plate may need to pick several parts at once. In this case, zones are grouped to match the footprint of each carton, and the controller verifies each group independently.

#### Sequencing

1. Determine part dimensions and position from the recipe or vision.
2. Compute coverage for each zone and activate the covered zones.
3. Approach and make contact, optionally with compliance or force limit.
4. Apply vacuum and monitor each active zone.
5. Verify vacuum thresholds before lifting.
6. Lift and transfer with an acceleration profile matched to the holding margin.
7. Release by switching off vacuum and applying blow-off in the active zones only.
8. Confirm release by sensor before retraction.

### Worked Examples

**Example: Sizing a 2 × 2 array for a steel panel**

A 4 kg steel panel is lifted horizontally (cups on top) with a peak acceleration of 4 m/s² and a safety factor of 2. Cups are 40 mm bellows with an effective-area factor of 0.8 and a working vacuum of 50 kPa.

$$F_{req} = 2 \times 4 \times (9.81 + 4) = 110.5\ \text{N}$$



$$F_{cup} = 50000 \times \frac{\pi (0.04)^2}{4} \times 0.8 \approx 50.3\ \text{N}$$



$$n \ge \frac{110.5}{50.3} = 2.2 \;\Rightarrow\; n = 3$$

A 2 × 2 array provides four cups, which gives redundancy: with one cup lost, three cups provide 150.9 N, which still exceeds the required 110.5 N.

**Example: Moment check for an offset load**

A 6 kg part has its center of mass offset by $e = 60$ mm from the centroid of a symmetric array with cups at $\pm 100$ mm along the offset axis. Assume a safety factor of 2 and a peak acceleration of 3 m/s². Cup holding force is 60 N at the working vacuum.

$$M_{req} = 2 \times 6 \times (9.81 + 3) \times 0.06 = 9.2\ \text{N·m}$$

The array has two cups on each side. Using the conservative approach, the cups on the pulled-away side (two cups at 0.1 m) carry the moment:

$$M_{cap} \approx 2 \times 60 \times 0.1 = 12\ \text{N·m}$$

The result $12 \ge 9.2$ is satisfied, with a margin of about 30%. [Inference] This simplified calculation neglects the interaction of the vertical load with the moment, since the cups on the pulled side already carry part of the lift load. A more complete analysis divides the force among cups by solving the equilibrium of forces and moments with a given stiffness model.

**Example: Zone selection for variable carton sizes**

A plate has a 4 × 6 grid of zones, each 100 mm × 100 mm. A carton of 300 mm × 400 mm is placed with its corner aligned to the grid origin. Coverage by zone is 1.0 for the 3 × 4 block, so 12 zones are activated. A second carton of 250 mm × 350 mm covers some zones only partially, namely 2 × 3 full zones at 1.0, plus partial edge zones at 0.5 and 0.25 coverage.

With $c_{min} = 0.7$, only the full zones (6 zones, 0.6 m² × ... ) are activated. For each active zone at 20 kPa and $\eta_z = 0.8$:

$$F_z = 20000 \times (0.1 \times 0.1) \times 0.8 = 160\ \text{N}$$

Six zones give $F_{total} = 960$ N. This corresponds to a maximum lifted mass at a safety factor of 2 and acceleration of 3 m/s² of:

$$m_{max} = \frac{960}{2 \times (9.81 + 3)} \approx 37.5\ \text{kg}$$

The result is only valid if the generator can maintain 20 kPa against the leakage of the foam, edges, and carton surface, which must be verified against the generator's flow curve. [Inference] Edge zones with partial coverage might still contribute some holding force, but they add leakage, and a higher $c_{min}$ is a conservative choice.

**Example: Python helper for array sizing and zone selection**

```python
import math


def required_force_n(mass_kg, accel_ms2, safety, g=9.81):
    return safety * mass_kg * (g + accel_ms2)


def cup_force_n(dp_pa, dia_m, eff=0.8):
    return dp_pa * math.pi * dia_m**2 / 4 * eff


def cups_needed(f_req, f_cup, redundancy=1):
    """Minimum cups to meet f_req, plus a number of spare cups for redundancy."""
    return math.ceil(f_req / f_cup) + redundancy


def moment_capacity_nm(cup_force, distances_m):
    """Conservative moment capacity using only cups on the pulled-away side."""
    return sum(cup_force * d for d in distances_m)


def zone_coverage(part_x0, part_x1, part_y0, part_y1, zx0, zx1, zy0, zy1):
    """Fraction of a rectangular zone covered by a rectangular part."""
    dx = max(0.0, min(part_x1, zx1) - max(part_x0, zx0))
    dy = max(0.0, min(part_y1, zy1) - max(part_y0, zy0))
    return (dx * dy) / ((zx1 - zx0) * (zy1 - zy0))


def active_zones(part, nx, ny, zone_w, zone_h, c_min):
    """Return (ix, iy, coverage) for zones with coverage at or above c_min."""
    x0, x1, y0, y1 = part
    result = []
    for ix in range(nx):
        for iy in range(ny):
            c = zone_coverage(x0, x1, y0, y1,
                              ix * zone_w, (ix + 1) * zone_w,
                              iy * zone_h, (iy + 1) * zone_h)
            if c >= c_min:
                result.append((ix, iy, round(c, 2)))
    return result


# Array sizing
f_req = required_force_n(4.0, 4.0, 2.0)
f_cup = cup_force_n(50_000, 0.040)
n = cups_needed(f_req, f_cup, redundancy=1)
print(f"Required force: {f_req:.1f} N")
print(f"Force per cup:  {f_cup:.1f} N")
print(f"Cups (with 1 spare): {n}")

# Moment
m_cap = moment_capacity_nm(60.0, [0.1, 0.1])
print(f"Moment capacity (conservative): {m_cap:.1f} N·m")

# Zone selection: 250 x 350 mm carton on a 4 x 6 grid of 100 mm zones
zones = active_zones((0.0, 0.25, 0.0, 0.35), nx=4, ny=6,
                     zone_w=0.1, zone_h=0.1, c_min=0.7)
print(f"Active zones: {len(zones)}")
for z in zones:
    print(z)
```

**Output**



```
Required force: 110.5 N
Force per cup:  50.3 N
Cups (with 1 spare): 4
Moment capacity (conservative): 12.0 N·m
Active zones: 6
(0, 0, 1.0)
(0, 1, 1.0)
(0, 2, 1.0)
(1, 0, 1.0)
(1, 1, 1.0)
(1, 2, 1.0)
```

The helper illustrates basic checks only. Real designs should account for leakage, vacuum-level dependence on coverage, flexible-part load sharing, and dynamic effects.

### Sensing and Verification

| Approach | Description | Notes |
| --- | --- | --- |
| **Common-line vacuum switch** | One sensor on the main manifold | Cheap, but cannot detect a single failed cup or zone |
| **Per-zone vacuum sensor** | One sensor per zone | Detects partial pick, allows zone-level decisions |
| **Per-cup sensing** | Sensor integrated in cup or fitting | Maximum diagnostic detail, higher cost |
| **Flow sensing** | Measures air flow into the generator | Detects leaks and blockages |
| **Part-presence sensors** | Proximity or optical sensors on the gripper | Independent confirmation of part position |
| **Vision or weight verification** | Camera or load-cell check | Confirms correct item and count, especially in multi-pick |
| **Plunger position sensors** | Detect compression state | Indicates contact per cup |

Sensor thresholds should include hysteresis to avoid chatter, and different thresholds may be needed for pick confirmation (lift permitted) and for release confirmation (vacuum decayed).

#### Failure Handling

- **Vacuum below threshold before lift**: retry the pick, reposition, or abort.
- **Vacuum drops during transport**: reduce acceleration or stop, depending on the risk. A safe stop may require an auxiliary mechanical retention.
- **Zone mismatch** (zone expected covered but reads high leakage): flag, as it may signal a position error or part damage.
- **Supply failure**: use a vacuum reservoir and check valves to give the robot time to place the part safely. [Inference] The hold-up time depends on reservoir volume, leakage, and load, so it should be calculated and tested for the specific system.

### Release and Blow-Off in Arrays

Release timing matters more in arrays because many cups must detach evenly. Uneven release can tip, rotate, or throw the part.

- Use **zone-wise blow-off** so only active zones receive air.
- Keep blow-off pulse length and pressure **just sufficient**, and tune for light parts.
- Sequence the release: some systems release edge cups first, then central cups, to avoid peel jerks. [Inference] The best order depends on the part stiffness and the placement tolerance.
- Add **ejection or stripper features** (such as compliant fingers or push-off pads) for sticky or conforming workpieces.
- Verify release with a vacuum threshold before retracting the gripper.

### Mechanical Design of the Array

#### Frame and Mounting

- **Rigid frame** to hold cup positions under acceleration. Deflection of the frame changes the cup height and the contact distribution.
- **Modular bars or rails** with slotted mounting for repositioning cups between product recipes.
- **Tool-less adjustment** (quick-release clamps or indexed positions) for mixed-SKU lines.
- **Manifold integrated into the frame** to reduce tubing, mass, and dead volume.
- **Cable and hose routing** that avoids snagging and flexing at the tool flange.
- **Light materials** (aluminum extrusions, carbon-fiber tubes, 3D-printed manifolds) to keep tool mass low. [Inference] Weight affects robot payload, acceleration limits, and cycle time, so tooling mass is typically minimized.

#### Compliance Per Cup and Per Array

| Level | Mechanism | Purpose |
| --- | --- | --- |
| **Cup-level** | Bellows, spring plunger, swivel | Absorb height and angle variation per cup |
| **Array-level** | Floating plate, compliant flange, spring-loaded gripper body | Align the whole array to the workpiece |
| **Robot-level** | Collision protection, force control | Protect tool and workpiece |

For large flat parts, array-level compliance is often more effective than many individual plungers. For uneven stacks or mixed heights, cup-level compliance is typically needed.

#### Variable-Pitch and Adjustable Arrays

Adjustable arrays (such as servo-driven or pneumatically spaced cup rows) can match different part sizes. They trade mechanical complexity and mass for flexibility. [Inference] They are most justified when part variety is high and zoned plates would not meet accuracy or surface requirements.

### Selection Flow

```mermaid
flowchart TD
    A["Start: define part, surface, and variety"] --> B{"Surface porous, rough, or carton-like?"}
    B -- "Yes" --> C{"Part size varies widely?"}
    B -- "No" --> D{"Part size varies widely?"}
    C -- "Yes" --> E["Zoned foam plate, high-flow generator"]
    C -- "No" --> F["Fixed foam plate or large-cup array"]
    D -- "Yes" --> G{"Need high positional accuracy?"}
    D -- "No" --> H["Fixed multicup array with rigid fittings"]
    G -- "Yes" --> I["Adjustable cup array with per-cup valves"]
    G -- "No" --> J["Zoned plate or valved multicup array"]
    E --> K["Add per-zone sensing and zone-wise blow-off"]
    F --> K
    H --> L["Size cup count, moment capacity, and redundancy"]
    I --> L
    J --> K
    K --> L
    L --> M["Validate with real parts and worst-case leakage"]
```

### Design Checklist

| Item | Question |
| --- | --- |
| Load | Is $F_{total}$ sufficient with safety factor and redundancy? |
| Moment | Does the layout resist torque from offset mass and rotation? |
| Shear | Is friction capacity sufficient for the acceleration profile? |
| Coverage | Which cups or zones are covered for each product variant? |
| Leakage | What happens to the vacuum if one cup misses, or one zone is partly covered? |
| Generator | Does the flow curve hold the working vacuum at worst-case leakage? |
| Valves | Are flow-limiting, self-closing, or solenoid valves needed? |
| Dead volume | Is the evacuation and release time within the cycle budget? |
| Sensing | Is grip confirmed per zone or per cup? |
| Release | Is zone-wise blow-off tuned for the lightest and heaviest parts? |
| Compliance | Is cup-level or array-level compliance sufficient for height and angle variation? |
| Maintenance | Are filters, foams, seals, and cups accessible and replaceable? |
| Safety | Is there a reservoir or check valves for supply loss, and does the design meet applicable machinery standards? |
| Documentation | Are layouts, recipes, and thresholds recorded for each product? |

### Maintenance and Reliability

- **Foam inspection**: look for compression set, tearing, contamination, and loss of sealing. Replace foam on a schedule or when vacuum-time performance degrades.
- **Filter service**: dusty cartons and bags quickly clog filters, so use a cleaning interval based on observed pressure drop.
- **Valve checks**: test self-closing and flow-limiting valves for sticking or contamination.
- **Leak checks**: perform periodic vacuum-decay tests of the manifold and fittings.
- **Cup wear tracking**: record cycles and watch for drift in vacuum-time curves per zone or cup.
- **Sensor calibration**: verify vacuum sensors and thresholds periodically.
- **Mechanical inspection**: check frame deflection, loose fittings, and cracked plates.
- **Spare strategy**: keep spare cups, foam sheets, and valves for fast changeover.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Vacuum never reaches the threshold | Uncovered cups or zones leaking, undersized generator | Close or valve off uncovered elements, use a higher-flow generator, check recipe |
| One missed cup collapses the whole array | No per-cup isolation | Add flow-limiting or self-closing fittings, or use zone valves |
| Part tilts or rotates during motion | Off-center mass, insufficient moment capacity | Re-center the pick, widen cup spread, add oval cups, reduce acceleration |
| Edge of a flexible part peels | Cups too near the edge, unsupported span | Move cups inward, add intermediate cups, use a support plate |
| Foam zone leaks at the edge | Part not fully covering the zone, worn foam | Raise coverage threshold, replace foam, add edge-zone control |
| Slow pick cycle | Large dead volume, small bores | Shorten tubes, distribute ejectors, use larger fittings |
| Slow or uneven release | Large dead volume, uneven blow-off | Zone-wise blow-off, shorter lines, tune the sequence |
| Part is thrown away on release | Excessive blow-off pressure or time | Reduce pressure and pulse length, sequence the release |
| Multi-pick picks the wrong count | Poor zone grouping, no verification | Add per-group sensors and a weight or vision check |
| Vacuum intermittently drops | Clogged filter, sticking valve, worn cup | Clean or replace filters, test valves, inspect cups |
| Zone activates at wrong place | Recipe or vision offset | Recalibrate, check part position tolerance |
| Cups stand at different heights | Frame deflection, uneven plunger preload | Stiffen the frame, adjust or replace plungers |
| Plate flexes under load | Insufficient plate stiffness | Increase thickness, add ribs, use a stiffer material |
| Cups wear unevenly | Uneven load sharing | Balance layout, check compliance, replace as a set |

### Alternatives and Complementary Approaches

- **Single large cup or large foam pad** where the part size is fixed and the surface is uniform.
- **Bernoulli or non-contact grippers** for thin, delicate parts that cannot tolerate suction marks.
- **Mechanical clamping** (fingers, forks, or layer grippers) to supplement or replace vacuum for heavy or porous loads, or for secure holding of layers.
- **Hybrid grippers** that combine vacuum with side clamps or tines for safety and stability.
- **Electroadhesion or needle grippers** for special materials where suction is unsuitable.
- **Vision-guided pick-point selection** to place a small number of cups on the best locations.

**Conclusion**

Multicup arrays and zoned vacuum plates scale suction gripping from a single cup to large, heavy, variable, or irregular workpieces. Arrays give flexible placement and high positional accuracy for rigid parts, while zoned plates give robust sealing and rapid reconfiguration for cartons, bags, and mixed layers. In both cases, the central design challenge is managing leakage and load distribution: valving, zone selection, generator flow capacity, torque-resistant layout, and per-zone sensing determine reliability more than the raw number of cups. Final designs should be validated with real parts and worst-case coverage scenarios, since behavior varies with surface condition, foam and cup wear, supply capacity, and motion profile.

**Related Topics**

- Vacuum generators: ejectors, pumps, and blowers
- Flow-limiting valves and self-closing fittings
- Foam gripper pads and cellular materials
- Vacuum sensing, grip verification, and error handling
- Layer pickers and palletizing end-effectors
- Spring plungers and compliance devices
- Vacuum reservoirs and safety circuits
- Blow-off design and release control
- Vision-guided pick-point selection and recipe management