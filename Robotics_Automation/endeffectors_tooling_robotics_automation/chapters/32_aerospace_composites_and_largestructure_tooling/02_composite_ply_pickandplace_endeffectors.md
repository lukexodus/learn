## Composite Ply Pick-and-Place End-Effectors


### Overview

A **ply pick-and-place end-effector** is a gripper that lifts pre-cut composite plies (prepreg, dry fabric, non-crimp fabric, thermoplastic organosheet, or adhesive film) from a cutting table or kit, transfers them, and lays them onto a tool or preform with controlled position and orientation. Plies are typically cut flat on a CNC cutting table (ultrasonic knife, laser, or drag knife). They are then handled one at a time by a robot or gantry.

The handling problem is unusual. The payload is light (grams to a few kilograms), but the material is limp, tacky or porous, easily distorted, and sensitive to contamination. The end-effector must therefore control four things at once:

- **Holding**: enough force to survive acceleration and peel, with minimal surface marking or fiber disturbance.
- **Release**: a clean, reliable release that leaves the ply flat and registered on the tool.
- **Shape**: the ply must be held, and progressively laid down, in a way that avoids wrinkles, fiber distortion, and trapped air.
- **Cleanliness**: no resin transfer, silicone, oil, or particulates that could compromise bonding or laminate quality.

**Key Points**

- Ply pick-and-place complements Automated Fiber Placement (AFP, which lays slit prepreg tows directly onto the tool) and Automated Tape Laying (ATL, which lays wide unidirectional tape). It suits small, complex ply shapes, woven or multi-axial fabrics, and high-rate kitting.
- Zoned vacuum grippers are the most common technology, with needle, freeze, electroadhesive, Bernoulli, and mechanical clamp grippers used where vacuum alone is unsuitable.
- Numerical values in this document are typical or illustrative. Actual behavior varies by material system, supplier, and process specification.

### Where Ply Pick-and-Place Fits

| Attribute | Ply pick-and-place | AFP / ATL |
| --- | --- | --- |
| Material form | Pre-cut plies of any shape, including woven and multi-axial fabrics | Slit tows or wide unidirectional tape |
| Ply shape freedom | Any nested outline | Constrained by course geometry and tow drops |
| Fiber steering | None (ply is flat-cut, then draped) | Supported by AFP |
| Surface suitability | Flat to moderately curved tools, with drape limits | Contoured surfaces (AFP) |
| Typical parts | Ribs, spars, frames, preforms, small structural details, blade root plies | Skins, barrels, ducts, large panels |
| Typical bottleneck | Pick reliability, drape, registration | Head cut/restart overhead, steering limits |

Hybrid lines also exist. An AFP or ATL cell lays large plies, while pick-and-place places small detail plies, patches, and doublers in the same layup.

### Material Handling Challenges

| Material | Handling difficulty | Consequence for the gripper |
| --- | --- | --- |
| Thermoset prepreg | Tacky on both faces, backing films, limited out-time | Pad surface must not adhere, and film removal must be planned |
| Dry woven fabric | Open weave, high air permeability, easy shear and edge fraying | Vacuum leaks, so needle, freeze, or high-flow methods are needed |
| Non-crimp fabric (NCF) | Stitched, fibers can slide, porous | Distributed support to avoid stitch and fiber distortion |
| Binder-bearing dry fabric | Binder gives some tack, activated by heat | Heat can be used for tacking, but pads must not stick |
| Thermoplastic organosheet | Stiff when cold, soft and limp when hot, rapid heat loss | Fast transfer, edge clamping or needle frames, thermal management |
| Film adhesive | Very tacky, thin, easy to wrinkle | Low-force handling and clean pads |
| Large plies (multi-metre) | Sag, wrinkling, inertial loading | Many support points, stiff lightweight frame, controlled acceleration |

**Fabric Shear and Drapability**

Woven fabric deforms by trellis shear (in-plane rotation of the yarns at their crossover points). If the angle between warp and weft yarns is $\theta$ and the shear angle is $\gamma = 90^\circ - \theta$, a unit cell of side $a$ has area:

$$A_{cell} = a^2\cos\gamma$$

Shear lets a flat ply conform to double curvature, but only up to a material-specific **locking angle** $\gamma_{lock}$ (often quoted in the range of roughly 40° to 60° for common weaves [Unverified: weave and material specific]). Beyond that angle the yarns jam and the fabric wrinkles. The end-effector must therefore avoid imposing shear during pick-up and must place the ply so that the tool geometry, not the gripper, drives the draping.

### Gripping Technologies

| Technology | Holding mechanism | Suited to | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Zoned vacuum pads | Pressure differential across the ply | Non-porous plies (prepreg with backing, films, organosheet at low temperature) | Gentle, distributed, programmable zones | Leaks through porous fabric, pad marking, resin transfer |
| High-flow vacuum plates | Vacuum with large pump capacity | Porous or open fabrics | Handles leakage | Higher energy, noise, filter clogging by fibers |
| Needle grippers | Inclined needles penetrate the textile | Dry fabrics, NCF, felts | Strong, independent of porosity | Fiber disturbance, not suitable for surfaces that must not be pierced |
| Freeze (cryogenic) grippers | Ice bond between cooled pad and moist textile | Dry textiles | No fiber piercing, flat hold | Adds moisture, needs cooling and heating cycle |
| Electroadhesion | Electrostatic attraction | Dielectric plies, thin films | No airflow, flat, low profile | Material-dependent, high voltage, conductive carbon fiber behaves differently |
| Bernoulli / Coandă grippers | Airflow creates low pressure, nearly non-contact | Delicate or contamination-sensitive plies | Minimal contact | Airflow can lift or distort limp plies, limited lateral hold |
| Mechanical edge clamps and frames | Mechanical clamping at edges | Heated thermoplastic organosheet, large stiff plies | Positive hold at temperature | Edge scrap, tensioning needed to avoid sag |
| Tacky or adhesive pads | Pressure-sensitive adhesion | Light, thin plies | Simple | Contamination, wear, inconsistent release |

#### Vacuum Grippers

Vacuum is the default for prepreg and non-porous plies. Design choices include:

- **Pad type**: individual suction cups (bellows or flat), perforated plates, or foam and porous-surface plates. Plates distribute load and reduce marking. Cups give higher local force and allow height compliance.
- **Zoning**: each zone has its own valve and pressure sensor, so only the zones under the ply are activated and the ply can be released zone by zone.
- **Pad surface**: low-adhesion surfaces, such as fluoropolymer coatings, textured or perforated plates, or a replaceable interleaf film, prevent tacky prepreg from sticking.
- **Vacuum generation**: ejectors (Venturi devices driven by compressed air) are compact and fast, so they are common on-tool. Electric vacuum pumps suit high flow and continuous operation.
- **Fail-safe hold**: check valves or a vacuum reservoir keep the ply held if supply pressure is briefly lost.

#### Needle Grippers

Needle grippers use small hollow or solid needles, inclined from the surface normal, that are extended into the textile to hook it mechanically. They suit dry fabrics and NCF because holding does not depend on air tightness. Typical needle diameters are sub-millimetre to about 1 mm, with a protrusion of a few millimetres [Unverified: vendor and material specific]. Needle penetration can disturb fibers and leave local fiber displacement, so needles are usually avoided on plies where fiber continuity at the surface is critical, and on tacky prepreg, where resin can foul the needles [Inference].

#### Freeze (Cryogenic) Grippers

A freeze gripper cools a pad until moisture in or on the textile freezes, forming a temporary ice bond between pad and ply. Release is by warming the pad. The method avoids piercing and works on porous dry textiles, but it adds a thermal cycle and moisture, which must be compatible with the downstream process. It is mainly seen in research and niche industrial use [Unverified].

#### Electroadhesive Grippers

Electroadhesion applies a high voltage (kilovolt range) across electrodes beneath a dielectric surface. The resulting electric field induces attraction in the workpiece. Performance depends on ply conductivity and dielectric properties. Carbon fiber is electrically conductive, so it couples into the field differently from glass or aramid, and qualification per material is required [Unverified].

#### Bernoulli and Coandă Grippers

These grippers blow air radially across the pad surface, creating a low-pressure region that holds the ply a small distance (fractions of a millimetre to a few millimetres) from the pad. They suit contamination-sensitive handling because contact is minimal, but limp plies may flutter, and lateral restraint relies on guides or friction elements.

#### Mechanical Clamps and Edge Frames

Heated thermoplastic organosheets are soft and hot, so vacuum pads and needles may mark them or lose grip as the sheet sags. Edge clamps or tensioned frames hold the sheet at its perimeter while it is transferred from an infrared oven to a forming press. Heat loss during transfer limits the available time, so transfer must be fast and repeatable. The press forming window is process-specific [Unverified].

### End-Effector Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 385" width="100%" role="img" font-family="sans-serif" font-size="13">
<title>Ply pick-and-place end-effector side view (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">Ply Pick-and-Place End-Effector, Side View (svg_diagram)</text>
<rect x="320" y="40" width="120" height="28" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="380" y="58" text-anchor="middle" font-size="11" fill="currentColor">Tool changer</text>
<circle cx="462" cy="54" r="9" fill="none" stroke="currentColor" /><text x="462" y="58" text-anchor="middle" font-size="11" fill="currentColor">1</text>
<rect x="360" y="68" width="40" height="27" fill="none" stroke="currentColor" />
<rect x="120" y="95" width="520" height="22" rx="3" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5" />
<circle cx="662" cy="106" r="9" fill="none" stroke="currentColor" /><text x="662" y="110" text-anchor="middle" font-size="11" fill="currentColor">2</text>
<rect x="167" y="76" width="40" height="18" rx="3" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="292" y="76" width="40" height="18" rx="3" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="417" y="76" width="40" height="18" rx="3" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="542" y="76" width="40" height="18" rx="3" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="148" cy="85" r="9" fill="none" stroke="currentColor" /><text x="148" y="89" text-anchor="middle" font-size="11" fill="currentColor">3</text>
<polyline points="187,117 181,122 193,127 181,131 187,135" fill="none" stroke="currentColor" />
<polyline points="312,117 306,122 318,127 306,131 312,135" fill="none" stroke="currentColor" />
<polyline points="437,117 431,122 443,127 431,131 437,135" fill="none" stroke="currentColor" />
<polyline points="562,117 556,122 568,127 556,131 562,135" fill="none" stroke="currentColor" />
<circle cx="250" cy="126" r="9" fill="none" stroke="currentColor" /><text x="250" y="130" text-anchor="middle" font-size="11" fill="currentColor">5</text>
<rect x="130" y="135" width="115" height="14" rx="3" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="255" y="135" width="115" height="14" rx="3" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="380" y="135" width="115" height="14" rx="3" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="505" y="135" width="115" height="14" rx="3" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="642" cy="142" r="9" fill="none" stroke="currentColor" /><text x="642" y="146" text-anchor="middle" font-size="11" fill="currentColor">4</text>
<rect x="140" y="149" width="470" height="5" fill="currentColor" fill-opacity="0.45" stroke="currentColor" />
<line x1="610" y1="152" x2="624" y2="168" stroke="currentColor" />
<circle cx="630" cy="175" r="9" fill="none" stroke="currentColor" /><text x="630" y="179" text-anchor="middle" font-size="11" fill="currentColor">6</text>
<rect x="40" y="95" width="50" height="30" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<line x1="90" y1="108" x2="120" y2="106" stroke="currentColor" />
<polygon points="65,125 30,250 100,250" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-dasharray="4 3" />
<circle cx="65" cy="82" r="9" fill="none" stroke="currentColor" /><text x="65" y="86" text-anchor="middle" font-size="11" fill="currentColor">7</text>
<rect x="20" y="250" width="720" height="24" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<text x="260" y="267" font-size="12" fill="currentColor">Cutting table or layup tool</text>
<circle cx="715" cy="262" r="9" fill="none" stroke="currentColor" /><text x="715" y="266" text-anchor="middle" font-size="11" fill="currentColor">8</text>
<line x1="690" y1="235" x2="690" y2="185" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="700" y="215" font-size="11" fill="currentColor">Lift</text>
<text x="40" y="308" font-size="12" fill="currentColor">1 Tool changer and robot flange</text>
<text x="40" y="327" font-size="12" fill="currentColor">2 Lightweight carbon or aluminum frame</text>
<text x="40" y="346" font-size="12" fill="currentColor">3 Zone valves with per-zone vacuum sensors</text>
<text x="40" y="365" font-size="12" fill="currentColor">4 Zoned vacuum pads with low-adhesion surface</text>
<text x="400" y="308" font-size="12" fill="currentColor">5 Compliance elements (springs or bellows)</text>
<text x="400" y="327" font-size="12" fill="currentColor">6 Cut ply (with backing film if present)</text>
<text x="400" y="346" font-size="12" fill="currentColor">7 Vision camera and distance sensors</text>
<text x="400" y="365" font-size="12" fill="currentColor">8 Cutting table or layup tool</text>
</svg>

#### Subsystems

- **Frame**: carries the pads and sensors. It must be stiff to hold flatness, yet light to keep robot payload low. Carbon-fiber sandwich or aluminum extrusion frames are common.
- **Tool changer**: a quick-change interface allows swapping between ply-specific and universal grippers, and carries air, vacuum, power, and signal lines.
- **Pad array**: fixed pattern, reconfigurable (pads on sliding rails or a pad matrix), or dedicated per ply family.
- **Vacuum generation and valves**: ejectors or a pump plus a manifold, with a valve and pressure transducer per zone.
- **Compliance**: springs, bellows, or floating mounts let pads follow small surface height differences, and tolerate small pose errors at pick and place.
- **Release assist**: a short positive-pressure pulse (blow-off) at the pad speeds release and helps lift the pad off tacky resin.
- **Sensors**: per-zone vacuum pressure or flow, ply presence, distance, force/torque at the flange (for ply weight and double-pick detection), and cameras for localization and verification.
- **Compaction accessory**: some end-effectors carry a roller, brush, or soft pad that presses the ply onto the tool after release.
- **Thermal accessories**: heating elements or infrared panels for binder activation or thermoplastic handling, and cooling circuits for freeze grippers.

**Gripper Selection Heuristic**

```mermaid
flowchart TD
    A["Ply material and condition"] --> B{"Porous or open weave?"}
    B -- "Yes" --> C{"Fiber disturbance acceptable?"}
    C -- "Yes" --> D["Needle gripper"]
    C -- "No" --> E["High-flow vacuum, Bernoulli, or freeze gripper"]
    B -- "No" --> F{"Hot thermoplastic sheet?"}
    F -- "Yes" --> G["Edge clamps or tensioned frame"]
    F -- "No" --> H{"Tacky prepreg?"}
    H -- "Yes" --> I["Zoned vacuum with low-adhesion pad surface"]
    H -- "No" --> J["Zoned vacuum, or electroadhesion for dielectric plies"]
```

This flowchart is a starting heuristic [Inference]. Final selection depends on trials with the actual material, backing, and process conditions.

### Pick-and-Place Cycle

```mermaid
flowchart TD
    A["Cutting: nested plies cut and labelled"] --> B["Vision: locate ply and verify ID"]
    B --> C["Move gripper to pick pose with zone pattern selected"]
    C --> D["Apply vacuum to selected zones"]
    D --> E{"Pressure and force check OK?"}
    E -- "No" --> F["Retry with adjusted pose or flag fault"]
    F --> C
    E -- "Yes" --> G["Lift with peel assist from an edge"]
    G --> H{"Backing film still on tool face?"}
    H -- "Yes" --> I["Backing removal at peel station"]
    H -- "No" --> J["Transfer to tool"]
    I --> J
    J --> K["Vision registration to tool fiducials"]
    K --> L["Lower and begin placement from reference zone"]
    L --> M["Sequential zone release with blow-off and compaction sweep"]
    M --> N["Post-placement inspection"]
    N --> O{"Within tolerance?"}
    O -- "Yes" --> P["Return for next ply"]
    O -- "No" --> Q["Correct or flag for disposition"]
    Q --> P
```

**Backing Film Strategies**

Prepreg plies usually carry protective film on one or both faces. Which film is removed, and where, is a line design decision. Common strategies:

1. **Peel from the film on the table**: the ply is lifted off its backing, which stays on the cutting table. This needs peel assist (an edge-first lift) because tack holds the ply to the film.
2. **Pick with backing, strip at a station**: the gripper lifts ply and film together, and a dedicated peel station (peel finger, roller, or vacuum plate on the film) strips the tool-side film before placement.
3. **Place with film on top, remove after tacking**: the gripper holds the film side, and the film is peeled after the ply is tacked to the tool.

**Throughput**

The throughput in plies per hour is:

$$N_{h} = \frac{3600\,\eta_u}{T_{cycle}}$$

where $T_{cycle}$ is the total cycle time (pick, transfer, optional backing removal, placement, return) and $\eta_u$ is utilization (accounting for faults, material changes, and inspection). Cycle time is dominated by careful placement and release rather than robot speed.

### Design Calculations

#### Required Holding Force

For a vacuum gripper lifting a ply of mass $m$ with a vertical acceleration $a$, safety factor $SF$, and a peel resistance $G_{peel}$ (force per unit width) acting over a peel front of width $w_{front}$:

$$F_{req} = SF\,m(g + a) + G_{peel}\,w_{front}$$

For lateral acceleration $a_h$ with a friction coefficient $\mu$ between pad and ply (the vacuum force is the normal force), the vacuum force must also satisfy:

$$F_{vac} \ge \frac{SF\,m\,a_h}{\mu}$$

The vacuum force actually delivered by a pad of effective area $A_{eff}$ at differential pressure $\Delta P$, with a seal efficiency $\eta_{seal}$ (accounting for leakage and partial coverage), is:

$$F_{hold} = \eta_{seal}\,\Delta P\,A_{eff}$$

#### Evacuation Time

For a vacuum volume $V$ evacuated by an effective pumping speed $S$ from atmospheric pressure $P_0$ to a target pressure $P$ (ideal, no leakage):

$$t = \frac{V}{S}\ln\frac{P_0}{P}$$

Leakage through porous plies increases the effective load on the pump and lengthens $t$, so porous-ply designs are sized by required flow rate rather than by volume. The flow needed can be estimated from the fabric's air permeability (measured with a textile test method such as ISO 9237) multiplied by the area under suction, plus seal leakage.

#### Frame Deflection

For a frame mounted at its center, each half acts approximately as a cantilever of length $L$ under uniform load $q$ (self-weight and pad load per unit length), with elastic modulus $E$ and second moment of area $I$:

$$\delta_{max} = \frac{qL^4}{8EI}$$

Deflection at the tips translates into pad height error across the ply, so stiffness-to-weight is a primary frame design driver.

**Example**

A prepreg ply measures 800 mm by 400 mm, with an areal weight of 300 g/m². The gripper uses 30 mm diameter pads at a differential pressure of 15 kPa and a seal efficiency of 0.6. The peak vertical acceleration is 8 m/s², the lateral acceleration is 5 m/s², the friction coefficient is 0.3, and the safety factor is 3. The peel resistance from the backing film is taken as 30 N/m over the 0.4 m peel front (illustrative values, not material data). Pads are laid out on a 150 mm support grid to limit sag. Ejector volume is 0.5 L, with an effective pumping speed of 2 L/s.

```python
import math

# Ply and motion inputs (illustrative)
length, width, areal_kg_m2 = 0.8, 0.4, 0.300
g, a_v, a_h, mu, SF = 9.81, 8.0, 5.0, 0.3, 3.0
G_peel, w_front = 30.0, 0.4          # N/m, m

m = length * width * areal_kg_m2
F_vertical = SF * m * (g + a_v) + G_peel * w_front
F_lateral = SF * m * a_h / mu
F_req = max(F_vertical, F_lateral)

# Pad capacity
dP, d_pad, eta_seal = 15000.0, 0.030, 0.6
F_pad = eta_seal * dP * math.pi * (d_pad / 2) ** 2

n_force = math.ceil(F_req / F_pad)
pitch = 0.150
n_grid = math.ceil(length / pitch) * math.ceil(width / pitch)
n_pads = max(n_force, n_grid)
F_total = n_pads * F_pad

# Evacuation time (ideal, no leakage)
P0, P = 101325.0, 101325.0 - dP
V, S = 0.5e-3, 2.0e-3                # m^3, m^3/s
t_evac = (V / S) * math.log(P0 / P)

print(f"mass_kg {m:.3f}")
print(f"F_vertical_N {F_vertical:.2f}")
print(f"F_lateral_N {F_lateral:.2f}")
print(f"F_req_N {F_req:.2f}")
print(f"F_pad_N {F_pad:.2f}")
print(f"pads_from_force {n_force}")
print(f"pads_from_grid {n_grid}")
print(f"pads_used {n_pads}")
print(f"capacity_N {F_total:.1f}")
print(f"margin {F_total / F_req:.2f}")
print(f"t_evac_s {t_evac:.3f}")
```

**Output**

```text
mass_kg 0.096
F_vertical_N 17.13
F_lateral_N 4.80
F_req_N 17.13
F_pad_N 6.36
pads_from_force 3
pads_from_grid 18
pads_used 18
capacity_N 114.5
margin 6.69
t_evac_s 0.040
```

The required force is governed by the vertical lift and peel case (17.13 N), not the lateral case (4.80 N). Only 3 pads are needed to supply that force, but the support grid requires 18 pads to keep the large, limp ply flat. The result is a holding margin of about 6.7, so for light plies, pad count is set by ply support and release behavior rather than by holding force. In practice, a porous ply would also need a flow-based check, and the ideal 40 ms evacuation time would be longer with leakage.

### Zone Selection and Release Strategy

#### Zone Selection

A zoned gripper must activate only the pads that lie fully on the ply, with a margin from the edge to avoid leakage and edge curl. A simple geometric approach shrinks the ply outline by an edge margin and selects pads whose centers fall inside it.

```python
from shapely.geometry import Polygon, Point

def select_zones(ply_polygon, pad_centers, edge_margin_mm=8.0):
    """Return indices of pads whose centers lie inside the shrunken ply outline."""
    inner = ply_polygon.buffer(-edge_margin_mm)
    if inner.is_empty:
        raise ValueError("Ply too small for the requested edge margin")
    return [i for i, (x, y) in enumerate(pad_centers)
            if inner.contains(Point(x, y))]

# 6 x 3 pad grid on a 150 mm pitch, indexed row by row
pads = [(150.0 * col, 150.0 * row) for row in range(3) for col in range(6)]
ply = Polygon([(-20, -20), (780, -20), (520, 320), (-20, 320)])  # trapezoid

selected = select_zones(ply, pads)
print(len(selected), selected)
```

**Output**

```text
15 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 15]
```

Fifteen of the eighteen pads are activated. The three pads that fall outside the tapered edge stay off.

#### Release Sequence

Releasing all zones simultaneously traps air and can wrinkle the ply. Progressive release lets the ply settle onto the tool from a reference region outward.

| Step | Action | Purpose |
| --- | --- | --- |
| 1 | Lower the gripper until the reference zone contacts the tool | Define the datum position of the ply |
| 2 | Release the reference zone with a short blow-off pulse | Tack the ply at its reference location |
| 3 | Release adjacent zones in order, moving outward from the reference | Drive air out, let the tool surface set the draping |
| 4 | Sweep a compaction pad or roller across the released region | Improve tack and remove trapped air |
| 5 | Lift away and verify | Confirm no ply lift-off or drag |

Starting from the center of the ply works for symmetric shapes, while starting from one edge suits plies that must be tensioned or aligned to an edge feature [Inference].

### Draping, Registration, and Accuracy

**Draping Strategies**

- **Let the tool drive the shape**: the gripper holds the ply nearly flat, and the tool contour forms it as zones release progressively.
- **Conformable gripper surfaces**: segmented or articulated pad arrays, or flexible frames, can bend to approximate the tool curvature before placement.
- **Pre-shaped dedicated grippers**: a gripper machined to the nominal part curvature gives a repeatable hold for a specific part family.
- **Avoid locking**: keep local shear below the locking angle of the fabric, since exceeding it produces wrinkles that no release sequence can fix.

**Registration Methods**

| Method | How it works | Notes |
| --- | --- | --- |
| Vision on tool fiducials | Cameras locate tool features, robot corrects the placement pose | Flexible, depends on lighting and fiducial visibility |
| Vision on ply features | Camera measures ply outline or edge before placement | Corrects for pick-up offset |
| Pin or edge registration | Ply edges or holes mate with pins or stops | Positive and repeatable, but contact can distort plies |
| Laser projection verification | Projected outline checked against placed ply | Common in manual layup, adaptable to inspection |
| Pre-pick measurement | Gripper measures ply pose in hand | Reduces cumulative error |

Placement accuracy is typically specified at the sub-millimetre to a few millimetres level, depending on the part [Unverified: specification dependent]. Error sources include pick-up offset, ply shifting during transfer, robot calibration, tool registration, and drape.

### Sensing and Control

| Loop or check | Sensor | Action |
| --- | --- | --- |
| Ply presence and pick success | Per-zone vacuum pressure or flow | Retry, flag a fault, or continue |
| Double-pick detection | Force/torque (weight check), or thickness sensing | Reject and return the plies |
| Leak or lost-ply detection | Pressure drop during transfer | Stop, alarm |
| Pad height and tilt | Distance sensors | Level the gripper to the surface |
| Ply pose | Camera | Offset the placement pose |
| Release verification | Pressure return to ambient, vision | Proceed or retry |
| Post-placement inspection | Camera or laser line scanner | Detect wrinkles, gaps, foreign objects, misregistration |

Vacuum zone logic is simple but safety-relevant. The valve sequencing, pressure thresholds, and timeouts are usually implemented in the robot or cell PLC, and a ply-drop condition should lead to a defined safe state.

### Contamination, Electrostatics, and Materials of Construction

- **Silicone**: many aerospace bonding and painting processes restrict silicone-containing materials because of surface contamination risk. Pads are then made from polyurethane, nitrile, or fluoroelastomer, subject to the applicable contamination-control specification.
- **Resin transfer**: tacky prepreg leaves residue on pads. Low-adhesion coatings, sacrificial interleaf films, and scheduled cleaning control buildup.
- **Compressed air quality**: ejectors and blow-off use compressed air, which should be filtered and oil-free so oil aerosol does not reach the plies.
- **Fiber fuzz and dust**: loose fibers clog filters and sensors, so vacuum lines carry filters that are inspected and replaced on schedule.
- **Electrostatics**: dry textiles and films can cling through static charge. Ionizers or conductive pad materials can mitigate this. Carbon fiber dust is electrically conductive and can harm unprotected electronics.
- **Frame materials**: carbon fiber, aluminum, and engineering plastics are used. Parts that contact plies are chosen to avoid shedding particles.

### Defects and Troubleshooting

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Ply drops during transfer | Vacuum leakage, zone not fully covered, supply loss | Edge margin, per-zone pressure monitoring, check valves or reservoir |
| Ply stays stuck to the pad | Tacky resin, insufficient blow-off | Low-adhesion surface, tune blow-off, clean pads |
| Wrinkles after release | Simultaneous release, excess shear, trapped air | Progressive release, compaction sweep, check locking angle |
| Fiber distortion at edges | Edge curl, needle disturbance, uneven support | Edge margin, tighter pad grid, gentler pick |
| Pad marking | High vacuum, hard pad surface | Lower differential pressure, plates or foam pads |
| Double pick | Static, tack between plies | Weight or thickness check, ionizers, interleaf |
| Backing remnant left on ply | Incomplete film removal | Tune peel station, vision check |
| Misregistration | Pick offset, ply shift, calibration drift | Pose correction by vision, recalibration |
| Sag of large plies | Insufficient support points, frame deflection | Denser pads, stiffer frame, slower acceleration |
| Porous ply will not hold | Leakage exceeds flow capacity | High-flow vacuum, needle or freeze gripper |
| Thermoplastic sheet cools before forming | Transfer time too long | Faster transfer, thermal shielding, heated frame |

**Maintenance**

- Inspect and replace cups or pad coatings on wear and contamination.
- Clean pad surfaces and replace filters on schedule.
- Verify pressure transducers and force sensors periodically.
- Check ejector and valve response times, since slow valves lengthen release.
- Recalibrate cameras and tool center point after collisions or tool changes.

### Safety and Standards

- **Industrial robot safety**: robot cells are designed according to ISO 10218-1 and ISO 10218-2 and the machine safety principles of ISO 12100. Safety-related control functions follow ISO 13849-1 where applicable.
- **Gripper characteristics**: ISO 14539 covers vocabulary and presentation of characteristics for grasp-type grippers, and ISO 11593 covers automatic end effector exchange systems. Refer to the current editions.
- **Pneumatics**: compressed air systems follow general pneumatic safety requirements (for example ISO 4414).
- **Needle hazards**: needle grippers should be guarded and have defined retraction states to prevent puncture injury.
- **Vacuum loss**: a ply or end-effector component dropping under loss of vacuum is a hazard to people and product, so fail-safe holding and exclusion zones apply.
- **Material hazards**: prepreg handling requires attention to skin contact, dust, and chemical exposure, and frozen storage requires out-time tracking.

### Applications

- Aerospace detail parts such as ribs, spar and frame charges, doublers, fairings, and helicopter or small-structure laminates
- Automotive carbon-fiber and glass-fiber preforming, with stacks of cut plies placed into preform tools or molds
- Wind energy, where large glass-fabric plies are placed into blade molds
- Thermoplastic organosheet stamping and press-forming lines
- Kitting cells that sort and stack cut plies into ordered kits for manual or automated layup
- Hybrid cells that combine ply pick-and-place with AFP or ATL

### Emerging Developments

- **Adaptive and soft grippers**: conformable pads, granular-jamming surfaces, and shape-morphing frames aim to hold varied ply shapes with fewer dedicated tools. [Inference: maturity varies by application.]
- **Vision- and learning-based pick planning**: automatic pick-point and zone selection, defect detection, and pose correction from camera data. [Inference]
- **Drape simulation integration**: simulation of ply forming used to plan release sequences and gripper trajectories before commissioning. [Inference]
- **Multi-robot handling of very large plies**: coordinated grippers that share the load and keep large plies flat. [Inference]
- **Additively manufactured pads and manifolds**: custom pad patterns and internal vacuum channels printed for specific parts. [Inference]
- **Integrated heating and consolidation**: end-effectors that tack or weld thermoplastic plies (for example by ultrasonic spot welding) during placement. [Unverified: production adoption varies]

**Conclusion**

Composite ply pick-and-place end-effectors solve a handling problem defined by the material: limp, tacky or porous plies that must be held gently, released cleanly, and registered accurately. Zoned vacuum grippers handle most non-porous and prepreg plies, needle, freeze, and Bernoulli grippers extend the range to porous textiles, and mechanical frames suit hot thermoplastic sheets. For light plies, holding force is rarely the limiting factor. Pad layout, leakage, backing film strategy, release sequence, draping, and contamination control largely determine whether a gripper performs reliably in production.

**Related Topics**

- Ply cutting systems, nesting, and kitting for composites
- Vacuum generation: ejectors, pumps, and flow sizing for porous materials
- Needle gripper design for dry textiles and non-crimp fabric
- Forming and draping simulation for woven fabrics
- Backing film removal and peel station design
- Thermoplastic organosheet transfer and press forming
- Vision systems for ply localization and layup inspection
- Contamination control and silicone-free tooling in aerospace manufacturing
- Tool changers and modular gripper systems
- Robot and gantry cell safety standards