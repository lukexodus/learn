## Palletizing, Welding, Painting, and Machine Tending Applications


### Overview

These four applications are the most common production uses of industrial robots. They share the same cell skeleton (robot, end effector, PLC, safeguarding, material flow), but each has a different dominant engineering problem:

| Aspect | Palletizing | Welding | Painting | Machine tending |
| --- | --- | --- | --- | --- |
| **Dominant problem** | Pattern, stack stability, throughput | Process control and seam accuracy | Hazardous-area protection and film uniformity | Interlocking with a machine and cycle synchronization |
| **Typical positioning need** [Inference] | Millimeter level | Sub-millimeter to about 1 mm | A few millimeters | About 0.1 to 1 mm for chucks and fixtures |
| **Process data** | Counts, weights, labels | Current, voltage, wire feed, gas flow | Flow, atomizer speed, high voltage, shaping air | Cycle times, gauge results, door/chuck states |
| **Main integration partner** | Conveyors, WMS/ERP, wrappers | Power source, positioner, seam sensor | Paint controller, booth, conveyor | CNC, press, molding machine, gauge |
| **Characteristic hazard** | Heavy loads, pallet exit zones | Arc flash, fume, spatter | Fire/explosion, static charge | Reaching into a machine envelope |

**Key Points**

- Each application is best treated as an **interface contract** between robot, process equipment and PLC: signals, units, handshakes, timeouts, fault behavior.
- A command is not an outcome. Every action (grip, arc start, spray, clamp) needs a confirmation signal and a timeout.
- Process parameters (patterns, weld schedules, paint parameter sets, machine programs) belong in **versioned, range-checked recipes**, not in hard-coded robot logic.
- Protective functions (area guarding, door interlocks, hazardous-area protection, laser safety) run on certified channels, separate from the functional handshake.
- Process quality must be measured on real parts across the full tolerance range. Simulation does not replace validation.

### Shared Integration Foundations

#### Cell Architecture

A typical cell uses a PLC as the cell master and the robot controller as the motion and process executor, with process equipment (power source, paint controller, CNC) connected to one or both.

```mermaid
flowchart LR
    MES["MES / WMS / ERP"] --> PLC["Cell PLC"]
    PLC <--> ROB["Robot controller"]
    PLC <--> PROC["Process equipment: conveyors, power source, paint controller, CNC"]
    ROB <--> PROC
    SAFE["Safety system: guards, scanners, E-stop, door locks"] --> ROB
    SAFE --> PLC
    SAFE --> PROC
```

#### Command and Result Handshake

A robust PLC-to-robot transaction uses a **sequence-counter echo handshake**. The PLC writes the command data (recipe id, parameters), then increments a sequence number. The robot echoes that number in an acknowledgment field when it accepts the command and in a done field when it completes. The PLC knows exactly which command finished, and stale bits cannot be misread. The robot also returns a structured result code, not a single generic fault bit.

| Direction | Typical fields |
| --- | --- |
| PLC → Robot | `CmdSeq`, `RecipeId`, `Enable`, `Reset`, heartbeat, application parameters |
| Robot → PLC | `AckSeq`, `DoneSeq`, `State`, `ResultCode`, `ErrorCode`, heartbeat, process data |

Use a single writer per signal, and a heartbeat with a watchdog on both sides. For anything with a defined safe reaction (arc lost, airflow lost, door not open), define the reaction explicitly for each failure.

#### Safety Context

- Integrate and validate the cell per the applicable robot standards (for example ISO 10218-1/-2 or regional equivalents) and the machinery standards for the process, using a documented risk assessment [verify the editions in force for your region and project].
- Electrical equipment of machines is commonly covered by IEC 60204-1.
- Standard (non-safety) PLC or robot signals must never implement protective functions.
- Safety distances for guards and sensing devices are calculated per ISO 13855 [verify edition].

This reference is not a substitute for a documented risk assessment and competent validation.

### Palletizing

#### Cell Types

| Type | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Robot palletizer** (articulated or 4-axis) | Robot picks single cases or groups, places by pattern | Flexible patterns, multiple SKUs, multiple lines | Slower than dedicated layer machines for single-SKU high rates |
| **Collaborative palletizer** | Cobot with area scanner or speed limits, often on a mobile base | Small footprint, no full fence in some risk assessments | Lower payload and speed, risk assessment needs care |
| **Layer palletizer / gantry** | Forms a full layer, then moves it | Very high throughput | Less flexible, fewer patterns |
| **Depalletizer** | Removes cases from a pallet, often with vision | Feeds lines from inbound pallets | Needs detection of case positions and pallet condition |

Ratings, speeds and payloads vary by vendor and model. Representative cycle rates for case palletizing are on the order of 10 to 25 picks per minute [Inference: depends on payload, reach, pattern and gripper].

#### Cell Layout

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" role="img">
<title>Palletizing Cell Layout (svg_diagram)</title>
<rect x="0" y="0" width="780" height="400" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Palletizing Cell Layout (svg_diagram)</text>
<rect x="260" y="44" width="430" height="336" fill="none" stroke="#888888" stroke-width="2" stroke-dasharray="8,5" />
<text x="270" y="62" font-family="sans-serif" font-size="11" fill="#111111">Guarded area (illustrative)</text>
<rect x="20" y="170" width="260" height="50" fill="#f3f3f3" stroke="#888888" stroke-width="2" />
<text x="150" y="200" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Infeed conveyor</text>
<rect x="236" y="180" width="30" height="30" fill="#fff4e0" stroke="#e8710a" stroke-width="2" />
<text x="251" y="232" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Pick point</text>
<line x1="20" y1="150" x2="120" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#pl)" />
<text x="70" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Cases in</text>
<circle cx="380" cy="195" r="30" fill="#e8f0fe" stroke="#1a56db" stroke-width="2" />
<text x="380" y="199" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Robot</text>
<rect x="470" y="70" width="130" height="100" fill="#e6f6ec" stroke="#1e8e3e" stroke-width="2" />
<text x="535" y="124" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Pallet A</text>
<rect x="470" y="240" width="130" height="100" fill="#e6f6ec" stroke="#1e8e3e" stroke-width="2" />
<text x="535" y="294" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Pallet B</text>
<line x1="625" y1="70" x2="625" y2="170" stroke="#c5221f" stroke-width="4" />
<line x1="625" y1="240" x2="625" y2="340" stroke="#c5221f" stroke-width="4" />
<text x="635" y="200" font-family="sans-serif" font-size="11" fill="#c5221f">Light curtains</text>
<text x="635" y="215" font-family="sans-serif" font-size="11" fill="#c5221f">(muted for</text>
<text x="635" y="230" font-family="sans-serif" font-size="11" fill="#c5221f">pallet exit)</text>
<line x1="600" y1="120" x2="750" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#pl)" />
<line x1="600" y1="290" x2="750" y2="290" stroke="#333333" stroke-width="2" marker-end="url(#pl)" />
<text x="690" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Full pallet out</text>
<text x="690" y="278" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Full pallet out</text>
</svg>

The two-station layout lets the operator or forklift exchange one pallet while the robot keeps working on the other. The safety system must ensure that the pallet exit opening is guarded (for example by a light curtain with a validated muting arrangement) and that the robot cannot enter the exchange side while it is open.

#### End Effectors

| Gripper | Use | Integration notes |
| --- | --- | --- |
| **Vacuum (foam or cup array)** | Closed cartons, trays | Zoned valves for variable case sizes, vacuum level sensing, filter maintenance |
| **Clamp / side grip** | Open or heavy boxes, crates | Force limit, jaw position feedback, fail-safe for loss of air |
| **Fork / bag gripper** | Sacks, bags | Part-specific fingers, sack shape variation |
| **Layer gripper** | Whole layers | Higher payload, more stability checking, often with slip sheet handling |
| **Combination tools** | Cases plus slip sheets or pallets | Multiple pick types need explicit tool-state tracking |

A friction grip with $n$ contact surfaces must hold the case at peak acceleration. With friction coefficient $\mu$, mass $m$, peak acceleration $a$ and safety factor $S$:

$$F \ge \frac{S\,m\,(g+a)}{\mu\,n}$$

For vacuum, the hold force is approximately $F_{hold} = N\,\Delta p\,A\,\eta$ for $N$ cups of effective area $A$ at gauge vacuum $\Delta p$ with an effectiveness factor $\eta \le 1$. Shear loading is limited to about $\mu F_{hold}$, which is much smaller than the normal hold force, so check lateral acceleration separately. As a rough sizing example [Inference: use supplier data and tests]: $m = 8\ \text{kg}$, $a = 6\ \text{m/s}^2$, $S = 2$ requires about $8 \times 2 \times 15.8 \approx 253\ \text{N}$ of normal hold force in a pure lifting scenario.

#### Pattern Families

| Pattern | Description | Notes |
| --- | --- | --- |
| **Column (stacked)** | Same footprint every layer | Simple, highest compression strength, lowest stability |
| **Brick / interlocked** | Alternate layers shifted or rotated | Better stability, common default |
| **Pinwheel** | Blocks rotated about the pallet center | Good for near-square footprints, may leave a center void |
| **Split row** | Rows with different orientations | Fills awkward pallet/case ratios |
| **Mixed-SKU (mixed-case)** | Different case sizes per pallet | Needs a build-order planner and a stability model |

Pattern selection trades off cases per pallet, interlock, overhang (usually limited), and compression strength. For corrugated cartons, the **box compression test (BCT)** strength sets the vertical load the bottom boxes can carry. A simple static check for a column stack is:

$$F_{bottom} = (n_L - 1)\,m\,g \le \frac{BCT}{S_{stack}}$$

where $n_L$ is the number of layers, $m$ the box mass and $S_{stack}$ a stacking safety factor (a factor of 3 or more is commonly used for long storage [Inference]). Interlocked patterns redistribute load unevenly, so use supplier data.

#### Pattern Generation and Validation (Example)

The code below finds the best single-orientation grid for a box on a pallet, validates a layer for bounds and overlap, and computes how many layers fit under a height and mass limit. Real pattern software also handles interlock, overhang rules, slip sheets and gripper clearance.

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Box:
    length: float   # mm, along the box x axis at yaw = 0
    width: float    # mm
    height: float   # mm
    mass: float     # kg


@dataclass(frozen=True)
class Pallet:
    length: float       # mm (x)
    width: float        # mm (y)
    deck_height: float  # mm, pallet height above the floor
    max_height: float   # mm, maximum loaded height including the pallet
    max_mass: float     # kg, maximum payload


def grid_layer(p: Pallet, b: Box, gap: float = 0.0):
    """Best single-orientation grid (both orientations tried).
    Returns [(x, y, yaw_deg)] with x, y = box CENTER, origin at a pallet corner."""
    best = None
    for l, w, yaw in ((b.length, b.width, 0.0), (b.width, b.length, 90.0)):
        nx = int((p.length + gap) // (l + gap))
        ny = int((p.width + gap) // (w + gap))
        if best is None or nx * ny > best[0] * best[1]:
            best = (nx, ny, l, w, yaw)
    nx, ny, l, w, yaw = best
    if nx * ny == 0:
        raise ValueError("box does not fit on the pallet")
    x0 = (p.length - (nx * l + (nx - 1) * gap)) / 2 + l / 2
    y0 = (p.width - (ny * w + (ny - 1) * gap)) / 2 + w / 2
    return [(x0 + i * (l + gap), y0 + j * (w + gap), yaw)
            for i in range(nx) for j in range(ny)]


def footprint(x, y, yaw_deg, b: Box):
    yaw = round(yaw_deg) % 180
    if yaw not in (0, 90):
        raise ValueError("only 0/90/180/270 degree yaw is supported in this sketch")
    l, w = (b.length, b.width) if yaw == 0 else (b.width, b.length)
    return (x - l / 2, y - w / 2, x + l / 2, y + w / 2)


def validate_layer(layer, p: Pallet, b: Box, overhang=0.0, eps=1e-6):
    rects = [footprint(x, y, yaw, b) for x, y, yaw in layer]
    problems = []
    for i, (x0, y0, x1, y1) in enumerate(rects):
        if (x0 < -overhang - eps or y0 < -overhang - eps
                or x1 > p.length + overhang + eps or y1 > p.width + overhang + eps):
            problems.append(f"box {i} outside the pallet limits")
    for i in range(len(rects)):
        for j in range(i + 1, len(rects)):
            a, c = rects[i], rects[j]
            if a[0] < c[2] - eps and c[0] < a[2] - eps and a[1] < c[3] - eps and c[1] < a[3] - eps:
                problems.append(f"boxes {i} and {j} overlap")
    return problems


def plan_stack(p: Pallet, b: Box, layer):
    per_layer = len(layer)
    n_height = int((p.max_height - p.deck_height) // b.height)
    n_mass = int(p.max_mass // (per_layer * b.mass))
    n = max(0, min(n_height, n_mass))
    return {
        "layers": n,
        "boxes": n * per_layer,
        "mass_kg": n * per_layer * b.mass,
        "height_mm": p.deck_height + n * b.height,
    }


if __name__ == "__main__":
    pallet = Pallet(1200, 800, 144, 1600, 1000)
    box = Box(400, 300, 250, 12.0)
    layer = grid_layer(pallet, box)
    print(len(layer), "boxes per layer, problems:", validate_layer(layer, pallet, box))
    print(plan_stack(pallet, box, layer))
```

**Output** (for the values above):

```plaintext
8 boxes per layer, problems: []
{'layers': 5, 'boxes': 40, 'mass_kg': 480.0, 'height_mm': 1394.0}
```

The 400 x 300 mm case is placed at 90 degrees (4 x 2 grid) because that orientation yields 8 boxes per layer versus 6 in the other. Five layers fit under the 1600 mm limit (the next layer would reach 1644 mm).

**Place pose.** The robot target for the box in layer $k$ (counting from 0) is the pallet frame transformed to the robot base, with the vertical position of the box bottom:

$$z_k = z_{deck} + k\,h_b$$

plus an approach offset. The tool yaw is the pattern yaw plus the gripper's mounting offset. Because pallet position error adds directly to every placement, locate the pallet with a pallet-presence sensor, a probe or a vision check where accuracy matters.

#### Mixed-SKU and Build Order

For mixed-case pallets, the planner decides the sequence of placements. Common rules:

- Place heavy, strong, large-footprint cases at the bottom and fragile or light cases on top.
- Complete a flat layer where possible before starting the next, to keep a level surface.
- Respect stacking limits per SKU (maximum load on top).
- Group by delivery destination or store aisle if the pallet is built for picking.
- Check the center of mass stays within the footprint with margin, and add edge protection or wrapping as the stability model requires.

Heuristic 3D bin-packing methods (layer building, wall building, extreme-point heuristics) are common starting points. Stability and transportation performance must be checked by test, not by the packing algorithm alone [verify against your transport and customer requirements].

#### Depalletizing

Depalletizing reverses the problem and adds uncertainty about where cases actually are. A 3D camera or laser scanner detects the top layer's case positions and orientations, the planner picks from the top layer first, and slip sheets or tier sheets need their own removal step. Pick order should avoid knocking neighbors, and damaged or collapsed stacks must trigger a stop-and-notify result, not a blind pick.

#### Cycle Logic

```mermaid
flowchart TD
    A["Case arrives at pick point"] --> B{"Case present and ID valid?"}
    B -- "No" --> X["Reject or divert, alarm if blocked"]
    B -- "Yes" --> C["Look up recipe: pattern, layer, slot"]
    C --> D{"Pallet station ready and area clear?"}
    D -- "No" --> W["Wait or switch to the other station"]
    W --> D
    D -- "Yes" --> E["Pick: vacuum on, verify level"]
    E --> F{"Grip verified?"}
    F -- "No" --> R["Release, retry or alarm"]
    F -- "Yes" --> G["Move to approach pose above slot"]
    G --> H["Descend, place, release"]
    H --> I{"Layer complete?"}
    I -- "No" --> A
    I -- "Yes" --> J{"Pallet complete?"}
    J -- "No" --> K["Advance to next layer pattern and height"]
    K --> A
    J -- "Yes" --> L["Signal pallet complete, request exit, new pallet"]
    L --> A
```

#### Throughput

For $n_{pick}$ cases per pick and a cycle time $t_{cycle}$ in seconds:

$$R = \frac{60\,n_{pick}}{t_{cycle}} \quad \text{[cases/min]}, \qquad t_{pallet} = \frac{N_{cases}\,t_{cycle}}{n_{pick}} + t_{change}$$

Example: $t_{cycle} = 6\ \text{s}$ with 2 cases per pick gives $R = 20$ cases/min. A 72-case pallet takes $72 \times 6/2 = 216\ \text{s}$ plus the changeover, so a second station keeps the robot busy during pallet exchange. Throughput is usually limited by the infeed rate, the gripper's pick/place time, or acceleration limits for heavy loads, not only robot speed.

Techniques to improve cycle time: pick multiple cases per cycle, overlap the next pick approach with the place motion, reduce acceleration only while carrying poorly gripped loads, and use path-synchronized vacuum and release.

#### Peripheral and Data Integration

- **Infeed:** a photoeye sets the pick stop position, with case length or orientation measured where needed. The robot or PLC rotates the case to match the pattern.
- **Pallet and slip sheet dispensers:** the PLC sequences empty pallets and sheets and reports "pallet ready".
- **Wrapper and labeling:** pallet complete triggers exit, wrapping and label application. A pallet label (for example a GS1 SSCC barcode) ties the physical pallet to the order [verify the labeling standard required by the customer].
- **WMS/ERP:** orders define SKU sequence and quantities. The PLC reports pallet completion with the actual case counts and weights.
- **Recipe data:** keep patterns, layer counts and gripper settings in versioned recipes validated on load (pallet limits, pattern overlap, height).

#### Palletizing Faults

| Fault | Detection | Reaction |
| --- | --- | --- |
| Case dropped | Vacuum or clamp feedback loss in motion | Stop, alarm, require operator clearing |
| Case not at pick point | Photoeye timeout | Wait up to a timeout, then alarm |
| Wrong case size or ID | Measurement or barcode mismatch | Divert, do not place |
| Pallet missing or misplaced | Presence sensors, optional probing | Do not start placing, alarm |
| Pallet exit while robot inside | Safety system | Safety stop per validated concept |
| Stack out of limits | Height or weight check | Mark pallet complete early, alarm |

### Welding

#### Process Overview

| Process | Typical robot use | Integration notes |
| --- | --- | --- |
| **GMAW / MIG/MAG** | Most common robot arc process | Wire feeder on the arm or beside it, shielding gas, torch collision sensor |
| **GTAW / TIG** | Thin material, high quality | Cold or hot wire feeders, higher precision demands |
| **Resistance spot welding** | Automotive sheet metal | Weld gun (servo or pneumatic), weld timer or inverter, water cooling, tip dressing |
| **Laser welding / remote laser** | High speed, low distortion | Scanner optics, laser safety enclosure, seam tracking |
| **Others** (plasma, friction stir, ultrasonic) | Specialized | Process-specific interfaces |

#### Arc Welding Cell Components

- **Power source with robot interface:** commands (arc on, wire inch/retract, gas on, touch sensing), setpoints (welding schedule or job number, or analog voltage and wire speed) and feedback (arc established, current flow, errors).
- **Wire feeder and torch:** a feeder mounted on the arm reduces drag in the cable, and a dress pack or through-arm conduit protects hoses and cables.
- **Torch collision sensor:** a breakaway mount that signals a collision and stops motion.
- **Positioner:** rotates or tilts the workpiece so the seam stays in a good welding position. Coordinated motion maintains a constant relative speed between torch and seam.
- **Fixtures and clamps:** locate and hold parts. Fixture repeatability and part fit-up decide how much seam tracking is needed.
- **Torch service station:** nozzle cleaning, reaming, wire cutting and tool center point (TCP) check.
- **Fume extraction and enclosure:** local extraction, UV shielding.

#### Power Source Interface Options

| Interface | Strengths | Limitations |
| --- | --- | --- |
| Analog and discrete I/O | Simple, universal | Calibration of scaling, limited diagnostics |
| Fieldbus (PROFINET, EtherNet/IP, EtherCAT and others) | Job number selection, rich status, data logging | Needs device description files and configuration |
| Vendor integrated interface | Fast setup, teach pendant weld instructions | Vendor lock-in |

Most vendors provide teach-pendant weld instructions that set arc start, weld schedule and arc end per seam, plus built-in weave and seam tracking functions. Names and capabilities differ by manufacturer and version, so check the current documentation.

#### Process Parameters and Calculations

**Heat input** per unit length for arc welding with arc voltage $U$, current $I$, travel speed $v$ and thermal efficiency $\eta$:

$$Q = \frac{\eta\,U\,I}{v}$$

Thermal efficiency depends on the process (values around 0.8 for GMAW and around 0.6 for GTAW are commonly used [verify against EN 1011-1 or your WPS standard]). Heat input influences penetration, distortion and heat-affected-zone properties, and WPS limits apply.

**Example:** $U = 24\ \text{V}$, $I = 220\ \text{A}$, $v = 8\ \text{mm/s}$, $\eta = 0.8$:

$$Q = \frac{0.8 \times 24 \times 220}{8} = 528\ \text{J/mm} = 0.53\ \text{kJ/mm}$$

**Wire deposition.** For wire area $A_w$ and wire feed speed $v_w$, the volume flow is $A_w\,v_w$, and the deposited cross-section along the seam is approximately (ignoring spatter loss):

$$A_{weld} \approx \frac{A_w\,v_w}{v}$$

For a 1.2 mm steel wire fed at 8 m/min ($133\ \text{mm/s}$) and a travel speed of 8 mm/s, $A_w \approx 1.13\ \text{mm}^2$ and $A_{weld} \approx 18.9\ \text{mm}^2$, roughly a 6 mm fillet leg. The corresponding deposition rate is about 4.3 kg/h with a density of 7850 kg/m³.

```python
import math


def heat_input_kj_per_mm(volts, amps, travel_mm_s, efficiency=0.8):
    return efficiency * volts * amps / travel_mm_s / 1000.0


def deposit_rate_kg_h(wire_dia_mm, wire_feed_m_min, density_kg_m3=7850.0):
    area_m2 = math.pi * (wire_dia_mm / 1000.0) ** 2 / 4.0
    return density_kg_m3 * area_m2 * (wire_feed_m_min / 60.0) * 3600.0


def deposit_area_mm2(wire_dia_mm, wire_feed_m_min, travel_mm_s):
    a_w = math.pi * wire_dia_mm ** 2 / 4.0
    return a_w * (wire_feed_m_min * 1000.0 / 60.0) / travel_mm_s


print(round(heat_input_kj_per_mm(24, 220, 8), 3))   # 0.528
print(round(deposit_rate_kg_h(1.2, 8.0), 2))        # 4.26
print(round(deposit_area_mm2(1.2, 8.0, 8.0), 1))    # 18.8
```

Real settings come from a qualified welding procedure (for example under ISO 15609-1 / ISO 15614-1 or ASME Section IX, [verify which applies]), not from these formulas.

#### Weaving

Weaving oscillates the torch across the seam to bridge gaps and control bead width. A sinusoidal weave with peak-to-peak width $A$ and pitch $p$ (distance along the seam per oscillation, $p = v/f$) gives a lateral offset:

$$y(s) = \frac{A}{2}\sin\left(\frac{2\pi s}{p}\right)$$

```python
import math


def weave_offset(s_mm, pitch_mm, width_mm, shape="sine"):
    """Lateral torch offset (mm) at distance s along the seam.
    width_mm is the peak-to-peak weave width."""
    phase = (s_mm / pitch_mm) % 1.0
    if shape == "sine":
        return 0.5 * width_mm * math.sin(2.0 * math.pi * phase)
    if shape == "triangle":
        u = (phase + 0.25) % 1.0
        return 0.5 * width_mm * (1.0 - 2.0 * abs(2.0 * u - 1.0))
    raise ValueError("unknown weave shape")
```

Many controllers also offer dwell at the weave extremes, and an angle of the weave plane relative to the seam. The weave frequency must stay within what the robot can follow at the programmed speed.

#### Seam Finding and Tracking

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| **Touch sensing** | Low voltage on the wire or nozzle detects contact with the workpiece, the robot searches along 1 to 3 directions | No extra hardware, locates part before welding | Adds time, requires a clean wire tip and suitable geometry |
| **Through-arc tracking** | Welding current varies with torch-to-work distance. Comparing the left and right weave extremes gives lateral and height corrections | No extra sensor, tracks during welding | Needs a weave, depends on the process mode and joint geometry |
| **Laser seam tracker** | A look-ahead laser profile sensor measures the groove | High accuracy, handles complex joints | Cost, sensor protection from spatter and arc light, look-ahead latency |
| **Vision pre-scan** | A camera or scanner measures the joint before welding | Fast, no sensor on the torch | Cannot correct for thermal distortion during welding |

For a look-ahead laser sensor at distance $L$ ahead of the torch and travel speed $v$, a measured point is used after the delay $L/v$. Store the measured correction in a buffer indexed by path position (or encoder or time) and apply it when the torch reaches that point.

For through-arc tracking in constant-voltage GMAW, a shorter contact-tip-to-work distance gives higher current. Typical corrections are:

$$\Delta y \propto K_y\,(I_L - I_R), \qquad \Delta z \propto K_z\,(\bar I - I_{ref})$$

where $I_L$ and $I_R$ are the average currents at the left and right extremes, and $\bar I$ their mean. Sign conventions depend on the setup.

```python
class ThroughArcTracker:
    """Lateral correction by integrating the left/right current difference per weave cycle.
    Sign and gains must be validated on the real joint and process mode."""

    def __init__(self, k_lat, max_corr_mm, max_rate_mm_per_cycle):
        self.k_lat = k_lat
        self.max_corr = max_corr_mm
        self.max_rate = max_rate_mm_per_cycle
        self.y_c = 0.0

    def update(self, i_left, i_right):
        step = self.k_lat * (i_left - i_right)
        step = max(-self.max_rate, min(self.max_rate, step))
        self.y_c = max(-self.max_corr, min(self.max_corr, self.y_c + step))
        return self.y_c
```

Always clamp the total correction and its rate. An unbounded tracker can steer the torch away from the joint if a signal is lost.

#### Arc Weld Sequence

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Preflow: Weld start at seam start point
    Preflow --> ArcStart: Gas flow established
    ArcStart --> Welding: Arc detected within timeout
    ArcStart --> Retry: No arc or wire stick
    Retry --> ArcStart: Retries left
    Retry --> Fault: Retries exhausted
    Welding --> CraterFill: End of seam
    Welding --> Fault: Arc lost or limits exceeded
    CraterFill --> Burnback: Ramp-down complete
    Burnback --> Postflow: Wire free of puddle
    Postflow --> Idle: Gas off and torch retract
    Fault --> Idle: Safe stop and reset
```

```plaintext
// Illustrative pseudocode; map to the controller's weld instructions.
FUNCTION weld_seam(seam)
    move_to(seam.approach_pose)
    IF seam.touch_search THEN
        offset = touch_sense(seam.search_dirs, timeout = T_TOUCH)
        IF offset.invalid THEN RETURN SEAM_NOT_FOUND
        apply_path_offset(offset)
    END IF

    set_weld_schedule(seam.schedule_id)
    gas_on(); WAIT UNTIL gas_ok OR timeout(T_PREFLOW)
    move_to(seam.start_pose)

    arc_on(); WAIT UNTIL arc_established OR timeout(T_ARC)
    IF NOT arc_established THEN
        wire_cut_or_retract(); RETURN ARC_START_FAIL

    start_weave(seam.weave)
    start_tracking(seam.tracking)              // optional
    move_along(seam.path, speed = seam.speed)  // weld_ok monitored continuously
    stop_tracking(); stop_weave()

    crater_fill(seam.crater_time)
    arc_off(); burnback(seam.burnback_time)
    gas_post_flow(seam.postflow_time)

    RETURN weld_data_ok(seam.limits) ? OK : OUT_OF_WINDOW
```

During welding, supervise "arc OK" (or current flow) with a short debounce. An arc loss mid-seam must stop the path advance and report a distinct result, so the cell can restart or reject the part.

#### Resistance Spot Welding

A spot weld is produced by passing a high current through two or more sheets clamped by electrodes. Heat generation follows Joule heating:

$$Q = \int_0^{t_w} I^2(t)\,R(t)\,dt$$

where $R(t)$ is the dynamic resistance of the stack, including contact resistances. Welding schedules specify a **squeeze time** (build electrode force), a **weld time** (often counted in mains cycles for AC systems), a **hold time** (cool under force) and an **off time**. Typical values for steel sheets are a few kN of electrode force and several to a few tens of kA [Inference: depends on material, thickness and coating]. Mid-frequency DC inverter timers are common in automotive lines [Inference].

| Element | Integration notes |
| --- | --- |
| **Weld gun** | Pneumatic or servo gun. Servo guns allow programmable force and soft touch, and electrode wear compensation |
| **Weld timer** | Controlled via program number plus start, with "weld complete" and fault feedback |
| **Tip dressing** | Dress electrodes every N welds or after a wear measurement |
| **Stepper function** | Raise current or time as the electrodes wear to maintain nugget size, with a count limit that triggers dressing or replacement |
| **Water cooling** | Flow switches interlock welding |
| **Quality monitoring** | Record current, voltage, force and time, compare with envelopes, and flag expulsion or low heat |

Weld spot position accuracy is typically a fraction of the electrode tip diameter. Gun deflection, part fit-up and TCP accuracy all contribute. Gun force can cause measurable deflection of the robot arm and the part, so weld guns often use equalizing or servo compensation [verify per gun design].

#### Laser Welding

Laser welding cells need a laser-safe enclosure, interlocks and optical safeguards. Laser safety is governed by standards such as IEC 60825-1 and ISO 11553-1 [verify editions]. Remote scanner welding synchronizes scanner mirrors with robot motion, so the interface includes position-based triggers, programmed laser power ramps, and a seam-tracking or pre-scan step. The laser source and scanner have their own safety circuits that must tie into the cell safety design.

#### Welding Safety and Quality

- **Arc and spatter hazards:** UV and IR radiation shielding, screening around the cell, fume extraction, hot spatter protection for cables and hoses.
- **Electrical safety:** welding power sources are covered by IEC 60974-1 [verify edition]. Keep welding return paths short and defined so stray currents do not damage robot bearings or encoders.
- **Operator access:** loading stations use a positioner with a light curtain or door interlocks that stop the weld before the operator can reach in.
- **Process monitoring:** log current, voltage, wire feed speed, gas flow and arc time per seam and per part serial. Compare against limits from the WPS. Out-of-window welds are quarantined.
- **Collision handling:** torch collision sensors trigger a stop and require a recovery sequence that rechecks TCP before restart.

#### Welding Faults

| Fault | Detection | Reaction |
| --- | --- | --- |
| No arc start | No current within timeout | Cut wire, retry limited times, then alarm |
| Wire stick | Current with no motion, short circuit | Burn-back or cut, retry or alarm |
| Arc loss mid-seam | Arc OK drops | Stop motion, record position, restart policy or reject |
| Gas loss | Flow monitor | Stop weld, alarm |
| Seam not found | Touch sensing fails or tracker out of range | Skip or alarm, do not weld blind |
| Torch collision | Collision sensor | Stop, require inspection, check TCP |
| Weld data out of window | Monitoring limits | Flag the part, store data |
| Electrode wear limit (spot) | Weld counter or force/current drift | Dress or replace electrodes |

### Painting

#### Painting Robots and Equipment

Painting robots are built for hazardous (explosive) atmospheres. Typical features are a pressurized and purged housing, an intrinsically safe or isolated tool interface, a hollow wrist for hoses, and a controller located outside the hazardous area. Cell equipment includes:

- **Atomizer:** high-speed rotary bell (electrostatic or not), or pneumatic air spray gun. Typical bell speeds are tens of thousands of rpm [Inference: varies by atomizer].
- **Fluid delivery:** dosing pump or flow regulator, color changer, 2K mixing system where required.
- **Electrostatics:** a high-voltage generator that charges the paint, commonly in the tens of kilovolts [Inference]. Parts must be grounded.
- **Shaping air:** controls the spray pattern width.
- **Booth and ventilation:** controlled airflow, filters, temperature and humidity, fire suppression.
- **Conveyor:** continuous or indexed, with encoder tracking.
- **Door/hood opener robots:** open and hold car body doors so interior surfaces are accessible.

#### Hazardous-Area Requirements

Spray booths with flammable solvents are classified hazardous areas. Typical requirements include:

- Explosion-protected robots and equipment. In the EU this involves the ATEX directive (2014/34/EU for equipment) and the IEC/EN 60079 series. In North America, classification follows NFPA 33 and NEC rules [verify the codes and equipment classification applicable to your site].
- Spray booth safety requirements in Europe: EN 16985 [verify edition].
- Purge cycle before the robot is energized, and continuous pressurization monitoring, with a shutdown if pressure is lost.
- Ventilation airflow proven (flow switch or monitoring) before spraying or high voltage are enabled.
- Grounding of the conveyor, hangers and parts, with a defined maximum resistance [verify the value required by the applicable code].
- Fire detection and suppression interlocked to stop fluid, high voltage and conveyors.

```mermaid
flowchart TD
    A["Booth airflow proven"] --> B["Robot pressurization and purge complete"]
    B --> C["Part grounded and present"]
    C --> D["Conveyor in motion and tracked"]
    D --> E["Paint job selected and parameters validated"]
    E --> F["Enable high voltage and fluid"]
    F --> G["Spray path with position triggers"]
    G --> H["Trigger off and high voltage off"]
    H --> I["Bell cleaning or color change"]
    A -. "Loss of airflow or fire alarm" .-> X["Fluid off, high voltage off, safe stop"]
    B -. "Pressurization lost" .-> X
    D -. "Conveyor stop" .-> X
```

#### Process Parameters

| Parameter | Effect |
| --- | --- |
| **Fluid flow rate** | Film build, directly proportional |
| **Bell speed (or atomizing air)** | Droplet size, finish quality, transfer efficiency |
| **Shaping air** | Spray pattern width and shape |
| **High voltage** | Electrostatic wrap, transfer efficiency, risk of back-ionization at close range |
| **Bell-to-part distance** | Pattern width, field strength, risk of sparking if too close |
| **Path speed** | Film build inversely proportional |
| **Stripe spacing (pitch)** | Overlap and uniformity |
| **Viscosity and temperature** | Atomization behavior, flow stability |

Parameters are grouped into **paint parameter sets** (also called brush or paint programs) selected per path segment, often switched on the fly by position triggers.

#### Film Thickness Model

A mass-balance estimate of the average dry film thickness for a stripe pass at traverse speed $v$ and stripe pitch $s$ is:

$$h_{dry} \approx \frac{Q\,\phi_s\,\eta_T}{v\,s}$$

where $Q$ is the volumetric fluid flow, $\phi_s$ the volume solids fraction, and $\eta_T$ the transfer efficiency. Transfer efficiency for rotary electrostatic application is often in the range of roughly 60 to 90 percent [Inference: depends heavily on geometry and settings].

**Example:** $Q = 300\ \text{mL/min}$ ($5000\ \text{mm}^3/\text{s}$), $\phi_s = 0.5$, $\eta_T = 0.7$, $v = 500\ \text{mm/s}$, $s = 200\ \text{mm}$:

$$h_{dry} = \frac{5000 \times 0.5 \times 0.7}{500 \times 200} = 0.0175\ \text{mm} = 17.5\ \mu\text{m}$$

**Uniformity from overlap.** If a single stripe deposits an approximately Gaussian profile $h(y) = h_0 e^{-y^2/(2\sigma^2)}$, the sum of stripes at pitch $s$ has a relative ripple (first harmonic amplitude over mean) of about:

$$\varepsilon \approx 2\,e^{-2\pi^2\sigma^2/s^2}$$

For $s = 2\sigma$ the ripple is about 1.4 percent, for $s = 2.5\sigma$ about 8.5 percent, so tighter pitches improve uniformity at the cost of more passes. Real spray profiles are not exactly Gaussian, and curvature, edges and electrostatic effects change the deposit, so use this only for first estimates.

```python
import math


def dry_film_um(flow_ml_min, solids_vol_frac, transfer_eff, speed_mm_s, pitch_mm):
    q_mm3_s = flow_ml_min * 1000.0 / 60.0          # 1 mL = 1000 mm^3
    h_mm = q_mm3_s * solids_vol_frac * transfer_eff / (speed_mm_s * pitch_mm)
    return h_mm * 1000.0


def film_ripple(sigma_mm, pitch_mm):
    """Relative first-harmonic ripple of overlapping Gaussian stripes."""
    return 2.0 * math.exp(-2.0 * (math.pi * sigma_mm / pitch_mm) ** 2)


print(round(dry_film_um(300, 0.5, 0.7, 500, 200), 1))   # 17.5
print(round(film_ripple(100, 200), 4))                  # about 0.014
```

#### Path Planning and Triggering

| Topic | Practice |
| --- | --- |
| **Stripe layout** | Parallel passes with constant bell-to-surface distance and orientation normal to the surface, with pitch chosen for uniform build |
| **Edges and corners** | Reduce flow or speed, add dedicated passes, account for the Faraday cage effect that starves recessed areas under electrostatic spray |
| **Trigger timing** | Fluid and high-voltage valves lag. Compensate with a lead distance $d = v\,t_{lag}$ so the spray starts and stops at the intended position |
| **Conveyor tracking** | Track the part position by encoder. Programs are written relative to the moving part frame |
| **Color change** | Flush cycle and cleaning with a defined sequence, volume and verification, which affect cycle time |
| **Programming** | Offline programming with a spray simulation (film build prediction) reduces trial time, and results must be verified on real parts |

#### Paint Cell Integration

The PLC typically manages the booth, conveyor, paint kitchen (mix room), color selection and safety interlocks, while a dedicated paint controller (or the robot controller) executes the process.

| PLC → Paint robot | Paint robot → PLC |
| --- | --- |
| Color and job (recipe) id | Ready, in cycle, done |
| Body or part type and style | Fluid on/off status, high voltage status |
| Conveyor position or encoder | Error codes and alarms |
| Enable (when airflow and interlocks are valid) | Paint consumption, cycle time |

Part presence and type identification (barcode, RFID or PLC data) selects the program. Unknown part types must reject, not default.

#### Painting Faults

| Fault | Detection | Reaction |
| --- | --- | --- |
| Airflow loss or fire alarm | Booth monitoring | Immediate fluid and high voltage off, safe stop |
| Loss of robot pressurization | Pressure switch | Remove power per the protection concept |
| Atomizer fault | Speed or high-voltage feedback | Stop spray, alarm |
| Flow deviation | Flow meter vs. setpoint | Alarm, mark part, check pump or filter |
| Color change failure | Flush verification | Block next job |
| Conveyor stop | Encoder, fault | Stop spray, hold path |
| Part not grounded or wrong type | Ground check, ID mismatch | Do not spray |

### Machine Tending

#### Applications and Tool Interfaces

Machine tending robots load raw parts into and unload finished parts from CNC lathes and machining centers, injection molding machines, presses, press brakes, grinders, EDM machines and test equipment. Typical cell elements are:

- **Part presentation:** trays, drawer systems, conveyors, pallet stackers, bins with vision.
- **Gripper:** often a double gripper, so the robot can unload and load in a single machine entry.
- **Machine automation interface:** automatic door, chuck or vise clamping, part-presence checks, coolant and chip blow-off.
- **Post-process stations:** gauging, deburring, washing, marking, flip or regrip station.

#### Machine Interface Options

| Interface | Notes |
| --- | --- |
| **Discrete I/O** | Simple handshakes. Many CNC controls offer dedicated interface signals or M-code driven outputs |
| **Fieldbus** (PROFINET, EtherNet/IP and others) | Rich status, easier diagnostics, more configuration |
| **Vendor integrated robot–CNC interfaces** | Fast setup, program sharing, teach UI. Brand-specific [verify]. |
| **Monitoring and job data** (MTConnect, OPC UA machine tool companion specifications) | Good for status and job management, not typically used for hard-real-time interlocking [Inference] |

Typical signals:

| CNC → Robot/PLC | Robot/PLC → CNC |
| --- | --- |
| Program end or cycle complete | Cycle start permit |
| Door open confirmed, door closed confirmed | Door open and close commands |
| Chuck or vise open and clamped feedback | Chuck open and clamp commands |
| Spindle stopped (zero speed) | Program or job select |
| Alarm, automatic mode | Robot clear (outside the envelope) |

#### Mutual Exclusion

The central safety and reliability problem is that the robot and the machine must never occupy the machine envelope at the same time. A zone interlock expresses this as functional logic:

- The robot may enter only when the machine is in cycle stop, the spindle is stopped, the door is open and confirmed, and there is no alarm.
- The machine may start only when the robot is confirmed clear and the door is closed.
- If the machine condition changes while the robot is inside, the grant is revoked and the robot must retreat by a defined path.

```iecst
FUNCTION_BLOCK FB_MachineZone
VAR_INPUT
    xEntryRequest   : BOOL;  // robot asks to enter the machine envelope (level)
    xRobotClear     : BOOL;  // robot confirms it is outside the envelope (from a monitored zone)
    xCycleActive    : BOOL;  // CNC executing a program
    xSpindleStopped : BOOL;  // zero-speed confirmation
    xDoorOpen       : BOOL;  // door open, confirmed by position sensors
    xDoorClosed     : BOOL;  // door closed, confirmed by position sensors
    xCncAlarm       : BOOL;
END_VAR
VAR_OUTPUT
    xEntryGranted   : BOOL;
    xStartPermit    : BOOL;
    xRevoke         : BOOL;  // robot inside and machine state became unsafe, retreat
END_VAR
VAR
    xGrantLatch : BOOL;
END_VAR

IF NOT xGrantLatch THEN
    IF xEntryRequest AND xDoorOpen AND xSpindleStopped
       AND NOT xCycleActive AND NOT xCncAlarm THEN
        xGrantLatch := TRUE;
    END_IF;
ELSE
    // release only after the request is withdrawn AND the robot is confirmed clear
    IF NOT xEntryRequest AND xRobotClear THEN
        xGrantLatch := FALSE;
    END_IF;
END_IF;

xRevoke       := xGrantLatch AND (xCycleActive OR NOT xSpindleStopped OR xCncAlarm);
xEntryGranted := xGrantLatch AND NOT xRevoke;
xStartPermit  := xRobotClear AND NOT xGrantLatch AND xDoorClosed AND NOT xCncAlarm;
```

This block is **functional** logic. Where a collision or entrapment could injure a person, the corresponding protection (door interlocks, safe zones, monitored speed) must be implemented and validated on safety-rated channels. Relevant machine tool safety standards include ISO 23125 for turning machines and ISO 16090-1 for machining centers [verify the editions and applicability], together with the robot cell requirements.

#### Load/Unload Cycle

```mermaid
sequenceDiagram
    participant CNC as CNC Machine
    participant Z as Zone Interlock
    participant R as Robot
    CNC-->>Z: Program end and spindle stopped
    CNC->>CNC: Open door
    CNC-->>Z: Door open confirmed
    R->>Z: Entry request
    Z-->>R: Entry granted
    R->>CNC: Enter and request chuck open
    R->>R: Swap finished part for raw part
    R->>CNC: Request chuck clamp
    CNC-->>R: Clamped and part seated
    R->>Z: Withdraw then drop entry request
    R-->>Z: Robot clear
    Z-->>CNC: Start permit
    CNC->>CNC: Close door and cycle start
    R->>R: Gauge, deburr and place finished part
```

```plaintext
// Illustrative pseudocode for a double-gripper swap; map to the robot language in use.
FUNCTION tend_machine(machine, job)
    pick_raw_part(job.infeed_slot, gripper = A)          // outside the machine, during machine cycle
    WAIT UNTIL machine.cycle_complete AND machine.door_open OR timeout(T_CYCLE_MAX)
    IF timeout THEN RETURN MACHINE_TIMEOUT

    request_entry(machine); WAIT UNTIL entry_granted OR timeout(T_ENTRY)
    IF NOT entry_granted THEN RETURN ENTRY_DENIED

    move_to(machine.approach_pose)
    move_to(machine.chuck_pose_B)
    chuck_open(machine); WAIT UNTIL chuck_open_fb OR timeout(T_CHUCK)
    grip_finished_part(gripper = B)                      // verify grip
    IF NOT grip_ok(B) THEN RETURN UNLOAD_FAIL
    retract_slightly(); flip_to(gripper = A)
    move_to(machine.chuck_pose_A)
    insert_raw_part(); chuck_clamp(machine)
    WAIT UNTIL chuck_clamped_fb AND part_seated_fb OR timeout(T_CHUCK)
    IF NOT (chuck_clamped_fb AND part_seated_fb) THEN RETURN LOAD_FAIL

    release_raw_part(gripper = A)
    move_to(machine.approach_pose); move_out_of_envelope()
    drop_entry_request(machine); signal_robot_clear(machine)

    post_process(finished_part)                          // gauge, blow-off, deburr, place
    RETURN gauge_result_ok ? OK : OUT_OF_TOLERANCE
```

#### Workholding and Part Seating

- Chuck jaws and fixtures need clean seating surfaces. Chips and coolant cause the majority of load faults [Inference]. Use air blow-off, a wipe or a dedicated cleaning motion before insertion.
- Verify seating with a pneumatic seating sensor, jaw position feedback or a contact check, and require this before releasing the part.
- Avoid forcing a part into a chuck. Use compliance or a controlled approach speed, and limit insertion force. Insertion strategies that use a force sensor or compliance device follow the same principles as other contact tasks.
- For chuck clamping pressure and part deformation, follow the machine and workholding supplier's recommendations.

#### Throughput and Utilization

When one robot serves several machines, a simple ideal count is:

$$n \approx \frac{t_{load} + t_{auto}}{t_{load} + t_{move}}$$

where $t_{load}$ is the robot service time per machine (unload plus load), $t_{auto}$ is the machine's automatic cycle time per part, and $t_{move}$ is the transfer time between machines. With $t_{load} = 20\ \text{s}$, $t_{auto} = 100\ \text{s}$, $t_{move} = 10\ \text{s}$: $n = 120/30 = 4$ machines without waiting, in the ideal case. Real cells lose capacity to waiting, tool changes, gauging and operator interventions.

Machine utilization depends on how long the machine waits for the robot, and overall equipment effectiveness is:

$$OEE = A \times P \times Q$$

with availability $A$, performance $P$ and quality $Q$. Typical improvements come from pre-staging raw parts, using double grippers, performing post-processing in parallel with the machine cycle, and avoiding robot idle time through scheduling.

#### Part Tracking and Recovery

After a stop, power loss or fault, the controller must know where each part is: infeed slot, gripper A, gripper B, in the machine, at the gauge, or on the outfeed. Keep this state in retained memory, reconcile it with sensors at restart, and require operator confirmation where the state is ambiguous. A part left in the chuck after an interrupted cycle may be machined, unmachined or partly machined, so the recovery routine must not assume which.

#### Machine Tending Faults

| Fault | Detection | Reaction |
| --- | --- | --- |
| Door fails to open or close | Door position sensors, timeout | Do not enter or start, alarm |
| Chuck not clamped or part not seated | Clamp feedback, seating sensor | Do not start cycle, retry once, alarm |
| Part missing at unload | Grip feedback | Report and re-check machine state before loading |
| Gauge out of tolerance | Gauge result | Segregate part, notify process control |
| CNC alarm during robot entry | Alarm and zone interlock | Revoke grant, retreat, hold |
| Broken tool or process error | CNC alarm or monitoring data | Stop cell, request operator |
| Robot collision with machine | Collision detection, monitored zones | Stop, inspect, recover by a defined path |

### Cross-Application Comparison of Integration Patterns

| Pattern | Palletizing | Welding | Painting | Machine tending |
| --- | --- | --- | --- | --- |
| **Recipe selection** | Pattern and layer recipe | Weld schedule per seam | Paint parameter set per part type and color | Machine program and part setup |
| **Position triggers** | Release at place point | Arc on/off at seam points | Spray on/off along path | Chuck/door steps tied to robot poses |
| **Process feedback** | Vacuum, case counts | Arc OK, current, voltage | Flow, high voltage, speed | Chuck, door, spindle states |
| **External motion** | Conveyors, pallets | Positioner | Conveyor tracking | Rarely, sometimes external linear axes |
| **Sensor correction** | Optional vision (depalletizing) | Touch sensing, seam tracking | Rarely | Optional vision for part location |
| **Primary safety measure** | Pallet area guarding | Arc/UV enclosure, operator station interlocks | Hazardous-area protection | Door and zone interlocks |

### Commissioning and Validation

1. **Configuration check.** Verify I/O maps, fieldbus device descriptions, units, and the interface specification on both sides.
2. **Loop-back tests.** Exercise every signal in both directions with the process disabled, including interlocks and watchdogs.
3. **Frame and tool verification.** Check TCP, user frames, pallet frames and positioner frames. For welding, check the torch TCP after every collision or tip change.
4. **Dry runs.** Run the full cycle with the process off (no arc, no paint, no vacuum) at reduced speed, then at full speed.
5. **Process trials.** Palletizing: run real cases with worst-case weight and surface finish. Welding: cut and test sample welds against the WPS (macro-sections, destructive tests where required). Painting: measure film thickness at defined points. Machine tending: run first-article inspection and verify clamping.
6. **Fault injection.** Remove air, trip the door, lose the arc, lose airflow, drop a part, disconnect communication and verify the documented reactions.
7. **Timing measurement.** Measure real cycle times, handshake latency and worst-case waits.
8. **Soak test.** Run many cycles to find intermittent faults, wear effects (electrode tips, nozzles, bells, cups) and drift.
9. **Safety validation.** Verify protective functions with the actual hardware, per the risk assessment and applicable standards.
10. **Handover.** Provide backups of programs, recipes, calibrations and safety configurations, with a revision record.

### Design Guidelines and Anti-Patterns

**Guidelines**

- Define one interface specification per cell: signals, units, handshakes, timeouts and result codes.
- Keep process parameters in versioned recipes, validate them on load, and reject unknown recipe ids.
- Use event-based confirmation plus timeouts rather than fixed delays.
- Design a safe state for each loss scenario: air, power, communication, airflow, gas, coolant.
- Log process data with part serial numbers for traceability.
- Separate "no part", "wrong part", "process out of window" and "equipment fault" as different results with different reactions.
- Treat maintenance items (nozzles, contact tips, electrodes, bells, filters, grippers) as scheduled assets with counters.

**Anti-patterns**

- Trusting a commanded state (valve, arc, spray) without feedback.
- Mixing safety and functional signals in one group, or using functional interlocks as protective functions.
- Hard-coding patterns, schedules or paint settings in the motion program.
- Welding blind after a failed touch search or lost tracker signal.
- Spraying or enabling high voltage without proven airflow and purge status.
- Letting the machine start while the robot position is only assumed clear.
- Ignoring tool wear (tips, nozzles, cups) until quality fails.
- Assuming a restart state without reconciling part positions.
- Skipping stack stability or film thickness verification on real parts.

**Conclusion**

Palletizing, welding, painting and machine tending share the same architecture (PLC-coordinated cell, robot executing process steps, confirmed handshakes, recipe-driven parameters) but differ in the engineering core. Palletizing is a pattern, stability and throughput problem. Welding depends on process control, seam accuracy and quality monitoring. Painting is governed by hazardous-area protection and film uniformity. Machine tending is an interlocking and synchronization problem around a machine envelope. Reliable cells confirm every action with feedback, keep parameters in validated recipes, define safe reactions to each loss condition, keep protective functions on certified safety channels, and verify the quality outcome on real parts across the full tolerance range.

**Related Topics**

- Pallet pattern optimization and 3D bin packing for mixed-SKU orders
- Depalletizing with 3D vision and case detection
- Welding procedure specification and qualification (ISO 15609, ISO 15614, ASME Section IX)
- Laser seam tracking, adaptive welding and weld data analytics
- Resistance spot welding control: stepper, adaptive and servo gun force control
- Offline programming and spray simulation for painting
- Explosion protection concepts for robots (ATEX/IECEx, NFPA 33)
- CNC interfaces: M-code handshakes, MTConnect and OPC UA for machine tools
- Safeguarding concepts: safety distances, muting, area scanners, collaborative operation
- Overall equipment effectiveness and cell scheduling for multi-machine tending