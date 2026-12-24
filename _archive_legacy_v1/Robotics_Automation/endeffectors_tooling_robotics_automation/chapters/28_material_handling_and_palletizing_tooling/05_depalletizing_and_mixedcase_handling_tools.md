## Depalletizing and Mixed-Case Handling Tools


Depalletizing and mixed-case handling tools are end-effectors that remove cases from pallets, or assemble cases of different sizes, weights, and SKUs onto pallets, with little or no fixed layout information. A palletizing tool for a single known SKU can be designed around one footprint. A mixed-case tool must adapt its gripping footprint, support method, and approach to each case. It must also verify what it picked and avoid disturbing the stack around it. Typical applications include distribution-center order building, store-ready ("rainbow") pallets, inbound pallet breakdown to conveyors, mixed-SKU layer unstacking, and trailer or container unloading.

### Scope and Definitions

| Term | Definition |
| --- | --- |
| **Depalletizing** | Removing cases, bags, trays, or layers from a pallet load and transferring them to a conveyor, cart, or another pallet. |
| **Mixed-case (mixed-SKU) pallet** | A pallet holding cases of more than one SKU, size, or weight. Also called a "rainbow" or "mixed" pallet. |
| **Mixed-case palletizing** | Building a mixed pallet from cases arriving in a planned or random sequence. |
| **Layer depalletizing** | Removing an entire layer in one motion. This is used for homogeneous pallets, where a layer gripper is typically used. |
| **Single-case depalletizing** | Picking one case (or a small group) at a time, normally guided by 3D vision. |
| **Tier sheet / slip sheet** | A thin sheet of paper, plastic, or cardboard between layers that provides friction, separation, or hygiene. |
| **Pick zone** | An independently valved vacuum region of a gripper, enabled or disabled per pick. |
| **Double pick** | Unintentionally lifting two or more cases at once, for example because adjacent cases are lifted by overhanging zones. |
| **Support ratio** | The fraction of a case's bottom footprint that rests on cases or pallet surface below it. |
| **Tool Center Point (TCP)** | The reference frame at the working point of the end-effector, used for programming picks and places. |
| **ISO 9409-1** | The standardized mechanical interface (flange) between a robot wrist and an end-effector. |
| **Hand-eye calibration** | The process of finding the rigid transform between a camera and the robot base or tool frame. |

### Problem Characteristics

#### Scenario Classification

| Scenario | What is known in advance | Typical tooling | Perception need |
| --- | --- | --- | --- |
| Single-SKU pallet, known pattern | Case size, pattern, layer count | Layer gripper or fixed-footprint case gripper | Minimal (pallet pose, layer presence) |
| Mixed-SKU pallet with a manifest | SKU list, case dimensions in a database | Zoned vacuum gripper with SKU-driven zone mask | Case pose and identity confirmation |
| Mixed pallet without a manifest | Almost nothing | Vision-driven zoned vacuum, hybrid support | Full segmentation and dimension estimation |
| Floor-loaded trailer or container | Case wall only | Scoop or conveyor tools on a mobile or gantry manipulator | Wall-scale 3D scanning |
| Mixed-case order building | Order list and case database | Zoned vacuum or hybrid placement tool | Placement verification, sequencing |

#### Variables That Cause Handling Failures

- **Size and weight spread:** A single tool may face cases from small cartons to heavy, double-wall boxes. A footprint sized for the smallest case may have too little capacity for the heaviest, and a large fixed footprint covers neighboring cases when picking small ones.
- **Tight or interlocked stacking:** Cases with little or no visible gap hide edges from vision and tempt overhanging zones to seal on neighbors.
- **Surface condition:** Dust, shrink film, printed varnish, tape, and labels change sealing quality. Porous liners leak air.
- **Case deformation:** Bulging, crushed, tilted, or open-flap cases prevent flat-face sealing and can shift the pick pose.
- **Pallet condition:** Leaning stacks, overhang, pallet warp, and loose film all move cases away from their expected positions.
- **Sheets, film, and strapping:** Tier sheets, stretch film, corner boards, and top frames must be removed or handled before or between case picks.
- **Unknown mass and COG:** In unmanifested loads, mass and center of gravity (COG) are unknown until the case is lifted.
- **Cycle-time pressure:** Vision, planning, and verification must overlap robot motion to avoid becoming the throughput bottleneck.

### Tooling Families

#### Zoned Foam Vacuum Gripper

A flat plate carries a foam sealing layer divided into independently controlled zones. The controller enables only the zones that lie within the case top face, so one tool can serve many case sizes.

- **Zone pitch:** Smaller pitch gives a closer fit to the case footprint but needs more valves and hose runs. Pitches on the order of tens of millimeters to roughly 150 mm are common [Inference: depends on vendor and application].
- **Zone valving:** Active zones use solenoid valves driven from the pick plan. Passive zones use flow-limiting or self-closing valves that throttle when a zone is uncovered.
- **Vacuum source:** Side-channel blowers and dry pumps supply the high flow that porous corrugated needs. Ejectors suit small or non-porous loads, and their compressed-air consumption can be significant.
- **Strengths:** Fast pick, no lateral clearance needed, and good performance on porous or rough faces.
- **Limitations:** Partially covered zones leak. Zones over neighboring cases can cause double picks. Shear capacity is limited by friction on side-loaded or high-acceleration moves.

#### Individually Valved Cup Array

Instead of foam, a grid of suction cups, each with its own check valve or valve cartridge, forms the footprint. Cups over empty space close, so vacuum is preserved for covered cups.

- Better than foam on smooth, non-porous faces and uneven surfaces, because bellows cups tolerate height differences.
- Higher dead volume and slower response than foam on very light cartons.
- Cup marking and leakage on dusty corrugated are common concerns.

#### Hybrid Vacuum and Retractable Support

Vacuum provides fast pickup and alignment. A mechanical element adds a second hold:

- **Retractable bottom support (flaps, fingers, or forks):** These slide or swing under the case after it is lifted or while it is gripped. They carry weight for heavy, soft, or open-flap cases.
- **Side clamp plates:** These add lateral restraint during acceleration and can also square the case.

Hybrids are common where acceleration, mass, or case condition leave little margin for vacuum alone.

#### Vacuum with Side Clamp

Opposing plates squeeze the sides of the case while vacuum assists. This needs lateral clearance at the pick point, so it fits depalletizing of outer layer edges and placement on open conveyors better than extraction of interior cases from tight layers.

#### Layer Gripper

For homogeneous pallets, an entire layer is moved at once. A layer gripper uses side clamps or comb-like forks with a sweep or sheet underneath. Layer tools are covered only briefly here because they depend on a regular pattern.

#### Scoop and Conveyor-Equipped Tools

For floor-loaded trailers and containers, a wide tool with a conveyor surface or scoop plate slides under a row of cartons, with vacuum or a push plate for stability. They are typically mounted on mobile or gantry-style manipulators.

#### Sheet-Handling Functions

Tier sheets need their own gripping function, usually a vacuum plate for smooth sheets or a needle or edge-grip function for porous ones. A tool changer or dual-function tool can integrate this with the case gripper.

#### Comparison of Zone Valve Strategies

| Strategy | Advantages | Disadvantages |
| --- | --- | --- |
| Active (solenoid per zone) | Zone mask set by the plan; can exclude neighbors | More valves, wiring, and control logic |
| Passive (flow-limiting or check valve) | Simple; self-adapting to coverage | Cannot prevent sealing onto neighbors |
| Active with passive backup | Plan-driven plus leak protection | Highest hardware cost |

### Perception and Pose Estimation

#### Typical Pipeline

```mermaid
flowchart LR
    A["Pallet arrives"] --> B["3D camera scan"]
    B --> C["Segmentation and case pose estimation"]
    C --> D["Grasp planner: pick order and zone mask"]
    D --> E["Robot motion planner"]
    E --> F["Touch-down and vacuum on"]
    F --> G{"Grip and mass verified?"}
    G -- Yes --> H["Transit and place on conveyor"]
    G -- No --> I["Return, retry or reject"]
    H --> J["Re-scan or update layer model"]
    I --> J
    J --> D
```

#### Sensor Options

| Sensor | Strengths | Limitations |
| --- | --- | --- |
| Structured-light 3D camera | Dense depth, good edge detail at close range | Sensitive to ambient light and dark or shiny surfaces |
| Time-of-flight (ToF) camera | Fast, robust at moderate range | Lower resolution; multipath artifacts near shiny surfaces |
| Stereo (active or passive) | Good color and depth fusion | Needs texture; weaker on plain cartons |
| Laser line or 2D lidar scanner | Precise profiles; good for dimensioning | Needs motion or sweep; sparse for pose |
| RGB camera plus learned segmentation | Distinguishes cases with no visible depth gap | Requires training data and validation |

Behavior varies with lighting, camera placement, and surface properties, so validate on worst-case packaging such as black cartons and shrink-wrapped, glossy, or printed surfaces.

#### Processing Steps

1. **Pallet and layer localization:** Find the pallet pose and top-layer height from the point cloud.
2. **Plane and edge extraction:** Fit top-face planes and detect case edges in depth and intensity.
3. **Instance segmentation:** Separate individual cases. Learned (deep) segmentation is increasingly used where cases touch with no visible gap [Inference: effectiveness varies by data and deployment].
4. **Pose and dimension estimation:** Compute center, orientation, and length, width, and height of each top face.
5. **Identity and database lookup:** Match against SKU dimensions or read labels and barcodes when a manifest exists, to retrieve mass and handling limits.
6. **Confidence scoring:** Reject low-confidence detections rather than guessing.

A pose measured in the camera frame is converted to the robot base frame by

$$p_{base} = {}^{base}T_{cam}\,p_{cam}$$

where ${}^{base}T_{cam}$ is the homogeneous transform from hand-eye calibration. For a camera mounted on the tool, ${}^{base}T_{cam} = {}^{base}T_{tcp}\,{}^{tcp}T_{cam}$, with ${}^{base}T_{tcp}$ read from the robot at the moment of capture.

Independent position errors are often combined by root-sum-square as a first estimate:

$$\epsilon_{total} = \sqrt{\epsilon_{cal}^2 + \epsilon_{sensor}^2 + \epsilon_{robot}^2}$$

This assumes independent, zero-mean errors and understates systematic offsets such as calibration drift, so validate by measuring actual pick offsets.

#### Common Perception Failure Modes

- Dark or specular surfaces return poor depth data.
- Shrink or stretch film causes reflections and false edges.
- Cases with no gap and similar printing merge into one segment.
- Tilted or crushed top faces give inconsistent plane fits.
- Calibration drift after tool or camera bumps shifts all picks.
- Latency between capture and pick matters if the stack moves, for example when a neighbor is removed.

### Grasp Planning and Zone Selection

#### Zone Selection Rule

For a gripper with a regular zone grid, the coverage of zone $k$ is the fraction of its area lying inside the case top face:

$$c_k = \frac{A_{k \cap case}}{A_k}$$

A zone is enabled if $c_k \ge c_{min}$. The threshold $c_{min}$ trades holding area against leakage. A high threshold gives a tight seal but less area, and a low threshold gives more area but exposes foam to ambient air. A zone enabled at partial coverage leaves foam area uncovered, which acts as a leak path.

As a worst-case bound, an unobstructed leak opening of area $A_{leak}$ passes an air flow of roughly

$$Q \approx C_d\,A_{leak}\sqrt{\frac{2\,\Delta P}{\rho_{air}}}$$

with $C_d \approx 0.6$ assumed [Inference] and $\rho_{air} \approx 1.2$ kg/m³. For a 10 cm² opening at $\Delta P = 15$ kPa this gives about 0.095 m³/s (roughly 340 m³/h). Real foam resists flow, so the actual leak is lower. The figure shows why small exposed areas still demand generator flow capacity.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-label="Zoned foam gripper over a mixed-case layer, top view (svg_diagram)">
<title>Zoned Foam Gripper Over a Mixed-Case Layer, Top View (svg_diagram)</title>
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Zoned Foam Gripper Over a Mixed-Case Layer, Top View (svg_diagram)</text>
<text x="320" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Tool footprint 600 x 400 mm, 24 zones at 100 mm pitch</text>
<rect x="20" y="115" width="189" height="150" fill="#d5dbdb" stroke="#7f8c8d" stroke-width="2" />
<rect x="431" y="115" width="189" height="150" fill="#d5dbdb" stroke="#7f8c8d" stroke-width="2" />
<rect x="215" y="115" width="210" height="150" fill="#e8c99b" stroke="#7a5c2e" stroke-width="2" />
<rect x="140" y="70" width="360" height="240" fill="url(#zgrid)" stroke="#2c3e50" stroke-width="2" />
<rect x="200" y="130" width="240" height="120" fill="#3498db" fill-opacity="0.4" stroke="#1b4f72" stroke-width="2" />
<text x="75" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Neighbor case</text>
<text x="565" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Neighbor case</text>
<text x="320" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Target case</text>
<text x="320" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">350 x 250 mm</text>
<text x="320" y="340" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Blue: enabled zones (8 of 24) | Outer zones disabled over gaps and neighbors</text>
<text x="320" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Edge zones at partial coverage leave exposed foam, which acts as a leak path</text>
<text x="320" y="380" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Zone mask is chosen per pick from the vision-reported case pose and size</text>
</svg>

#### Picking Order

Pick order affects stack stability and reachability. Common rules include:

- Work from the top layer down, so lower cases are never undercut.
- Prefer cases with clear edges and no overhanging neighbors.
- Do not remove a case that supports a case above it when that case has not yet been picked.
- In an interlocked layer, start at an exposed corner or edge and work inward.
- Pick cases that keep the remaining stack's COG inside its support footprint.
- Prefer picks that keep the tool and arm clear of the camera view for the next scan.

An illustrative scoring function (weights are tuned per site) is

$$J = w_1\,\text{coverage} + w_2\,\text{flatness} + w_3\,\text{confidence} - w_4\,\text{collision risk} - w_5\,\text{instability}$$

#### Clearance and Approach

- A vacuum plate larger than the case rests on neighbors if they are at similar height. Check overhang geometry for every pick.
- Tools with side plates or fingers need lateral clearance. Gaps between cases may be too small, so fingers may need to slide down at the pallet edge or work only on edge cases.
- Pallet walls, top frames, and conveyors limit tool tilt and approach angles.
- Approach speed near the case should be reduced, or force-limited, to avoid crushing the top face.
- Compliance (a spring-loaded or floating plate) helps the foam conform to tilted faces and absorb height errors.

#### Double-Pick Avoidance

- Disable zones that fall over neighboring cases.
- Verify mass after lift against the expected value.
- Use per-zone vacuum sensors to detect abnormal zone patterns.
- Use a short lift followed by a stripper action or a brief sideways motion that lets a stuck neighbor fall back.
- Use vision to confirm that only one case left the layer.

### Force, Payload, and Throughput Calculations

#### Holding Force

For a top-face vacuum pick, the required holding force is

$$F_{req} = S\,m\,(g + a)$$

where $S$ is the safety factor, $m$ is the case mass (kg), $g = 9.81$ m/s², and $a$ is the peak acceleration of the motion (m/s²). The available force is

$$F_{hold} = \Delta P\,\eta\,A_{cov}$$

where $\Delta P$ is the gauge vacuum at the foam (Pa) under real leakage, $A_{cov}$ is the covered area of enabled zones (m²), and $\eta$ is the sealing-area efficiency (the effective fraction of the covered area, to allow for channels and foam geometry). The margin is $M_f = F_{hold}/F_{req}$, and a design target is $M_f \ge 1$. Safety factors are commonly cited around 1.5–2 for top picks, but they are application- and vendor-specific, so confirm with the gripper manufacturer's sizing method.

For side-face handling, the same load becomes a shear load that friction must resist:

$$F_{req} = \frac{S\,m\,(g + a)}{\mu}$$

where $\mu$ is the friction coefficient between foam or cup and case. Measure $\mu$ on real packaging, because it varies strongly with surface, dust, and moisture.

#### Payload Budget

The wrist payload includes the tool:

$$m_{case,max} = m_{rated} - m_{tool}$$

Add the manufacturer's limits on tool COG offset and inertia. For a robot rated at 60 kg with a 15 kg zoned tool, 45 kg remains for the case, and the real limit may be lower once COG offset and inertia are included.

An offset COG creates a static wrist moment:

$$M = m\,g\,d_{cog}$$

#### Throughput

$$T = \frac{3600\,n}{t_c}$$

where $T$ is cases per hour, $n$ is cases per pick, and $t_c$ is the cycle time in seconds. The cycle time is roughly

$$t_c \approx t_{motion} + t_{grip} + t_{release} + \max(0,\,t_{vision} - t_{overlap})$$

where $t_{overlap}$ is the portion of the vision and planning time that runs in parallel with robot motion. When vision overlaps motion, $t_c$ is set mainly by motion and gripper timing.

**Example**

The following calculator selects zones for two cases, computes the covered and exposed foam areas, and checks the holding-force margin. Assumed values: 6 × 4 zone grid at 100 mm pitch, minimum coverage 0.7, peak acceleration 5 m/s², safety factor 2, gauge vacuum 15 kPa at the foam, and $\eta = 0.8$.

```python
G = 9.81  # m/s^2
PITCH = 100.0  # mm

def build_zone_grid(n_cols, n_rows, pitch_mm):
    """Zones as (col, row, x0, x1, y0, y1) in the tool frame (mm), origin at tool center."""
    zones = []
    x_start = -n_cols * pitch_mm / 2.0
    y_start = -n_rows * pitch_mm / 2.0
    for r in range(n_rows):
        for c in range(n_cols):
            zones.append((c, r,
                          x_start + c * pitch_mm, x_start + (c + 1) * pitch_mm,
                          y_start + r * pitch_mm, y_start + (r + 1) * pitch_mm))
    return zones

def overlap(a0, a1, b0, b1):
    return max(0.0, min(a1, b1) - max(a0, b0))

def select_zones(zones, box_l, box_w, dx, dy, pitch_mm, min_cover):
    bx0, bx1 = dx - box_l / 2.0, dx + box_l / 2.0
    by0, by1 = dy - box_w / 2.0, dy + box_w / 2.0
    enabled, covered_mm2 = [], 0.0
    for c, r, x0, x1, y0, y1 in zones:
        frac = overlap(x0, x1, bx0, bx1) * overlap(y0, y1, by0, by1) / (pitch_mm ** 2)
        if frac >= min_cover:
            enabled.append((c, r))
            covered_mm2 += frac * pitch_mm ** 2
    return enabled, covered_mm2

ZONES = build_zone_grid(6, 4, PITCH)

def report(name, box_l, box_w, dx, dy, mass_kg, accel=5.0, safety=2.0,
           dp_kpa=15.0, eta=0.8, min_cover=0.7):
    enabled, covered_mm2 = select_zones(ZONES, box_l, box_w, dx, dy, PITCH, min_cover)
    zone_area_mm2 = len(enabled) * PITCH ** 2
    exposed_mm2 = zone_area_mm2 - covered_mm2
    a_eff_m2 = covered_mm2 * 1e-6 * eta
    f_hold = dp_kpa * 1000.0 * a_eff_m2
    f_req = safety * mass_kg * (G + accel)
    margin = f_hold / f_req
    top_mm2 = box_l * box_w
    print(f"{name}: {box_l:.0f} x {box_w:.0f} mm, {mass_kg:.1f} kg")
    print(f"  Enabled zones  : {len(enabled)} of {len(ZONES)}")
    print(f"  Covered area   : {covered_mm2 / 100:.1f} cm^2 ({100 * covered_mm2 / top_mm2:.1f}% of top face)")
    print(f"  Exposed foam   : {exposed_mm2 / 100:.1f} cm^2 (leak path)")
    print(f"  Hold force     : {f_hold:.1f} N")
    print(f"  Required force : {f_req:.1f} N")
    print(f"  Margin         : {margin:.2f} ({'PASS' if margin >= 1.0 else 'FAIL'})")

report("Case A", 350, 250, 0, 0, 15.0)
report("Case B", 200, 150, -100, 0, 6.0)
```

**Output**



```
Case A: 350 x 250 mm, 15.0 kg
  Enabled zones  : 8 of 24
  Covered area   : 700.0 cm^2 (80.0% of top face)
  Exposed foam   : 100.0 cm^2 (leak path)
  Hold force     : 840.0 N
  Required force : 444.3 N
  Margin         : 1.89 (PASS)
Case B: 200 x 150 mm, 6.0 kg
  Enabled zones  : 4 of 24
  Covered area   : 300.0 cm^2 (100.0% of top face)
  Exposed foam   : 100.0 cm^2 (leak path)
  Hold force     : 840.0 N
  Required force : 177.7 N
  Margin         : 2.03 (PASS)
```

Wait — the Case B hold force is 360.0 N, not 840.0 N, so the correct output block is:



```
Case B: 200 x 150 mm, 6.0 kg
  Enabled zones  : 4 of 24
  Covered area   : 300.0 cm^2 (100.0% of top face)
  Exposed foam   : 100.0 cm^2 (leak path)
  Hold force     : 360.0 N
  Required force : 177.7 N
  Margin         : 2.03 (PASS)
```

The calculation assumes a constant gauge vacuum of 15 kPa. In practice, $\Delta P$ falls as exposed foam area grows, so the exposed-foam figure matters even when the margin passes. The model also ignores load shift, tilted faces, and dust. Validate the vacuum level at the foam on real cases with the exposed zones included.

### Mixed-Case Palletizing and Placement

#### Build Constraints

Mixed pallet planning is a 3D packing problem with physical constraints. Common constraints include:

- **Weight order:** Heavy cases low, light cases high.
- **Crush limit:** The load above any case should stay below its box compression capability. Box Compression Test (BCT) is the peak top-to-bottom load a finished case withstands before collapse. A planner may require



  $$\sum_{j \in above(i)} m_j\,g \le \frac{BCT_i}{SF}$$

  where $SF$ is a stacking safety factor, since stacking strength falls with time, humidity, and damage.
- **Fragility and orientation:** "This side up" and fragile flags restrict rotations and stacking positions.
- **Support ratio:** For each case,



  $$\rho = \frac{A_{supported}}{A_{footprint}}$$

  Planners commonly require a minimum support ratio, often somewhere between 70% and full support depending on case rigidity [Inference: threshold is application-specific].
- **Pallet COG:**



  $$\bar{x} = \frac{\sum m_i x_i}{\sum m_i}$$

  with the same form for $y$ and $z$. The COG should stay near the pallet center and well inside the base.
- **Volume utilization:**



  $$U = \frac{\sum_i V_i}{L_p\,W_p\,H_{load}}$$

  where $L_p$ and $W_p$ are pallet length and width and $H_{load}$ is the load height.
- **Group rules:** Cases for the same store, aisle, or product family are kept together to speed downstream unpacking.
- **Wrapping and transport limits:** Overhang, maximum height, and maximum weight follow site and carrier rules.

#### Planning Approaches

- **Layer-based heuristics:** Group cases of similar height into layers, then fill each layer.
- **Wall-building and extreme-point heuristics:** Place each case at a corner or edge point that maximizes support and utilization.
- **Optimization or search:** Mixed-integer or metaheuristic methods improve utilization at higher computational cost.
- **Online versus offline planning:** When cases arrive in random order, the planner must decide placement without future knowledge. When a sequencing buffer exists, the planner can arrange cases before building the pallet.

#### Sequencing Buffers

Mixed-case palletizing usually relies on equipment that puts cases in the right order: shuttle or ASRS buffers, sortation loops, or multiple pallet positions. This reduces tool complexity, because the gripper can pick cases in the planned order from a known presentation.

#### Placement Tool Features

- Compliant plates or force-controlled touch-down to set cases gently on the layer below.
- Optional squaring plates or compression pushes to close gaps, with limited force so contents are not damaged.
- Retractable supports or stripper plates that keep the case in place while the tool lifts away.
- Placement verification by vision, laser, or contact sensing before releasing.
- Fine-pitch zone control, so the tool places small cases next to existing ones without touching them.

#### Release Strategies

| Strategy | Use | Notes |
| --- | --- | --- |
| Blow-off pulse | Light to medium cases | Break the seal cleanly; keep pulse short |
| Lower-and-release | Placement on a layer | Release at a defined contact height or force |
| Stripper plate | Heavy or tall cases | Holds the case while the tool lifts |
| Slide-and-release | Tight gaps | Push the case against neighbors before releasing |

### Special Handling Cases

#### Tier Sheets and Slip Sheets

- Detect the sheet with vision and a vacuum check, because a sheet seals differently from a case.
- Use a smooth-face vacuum plate for non-porous sheets, or a needle or edge-grip function for porous sheets.
- Consider static, curling, and wind from air blow-off, which can move the sheet.
- Provide a sheet stack or disposal bin within reach.

#### Stretch Film, Strapping, and Corner Boards

- Remove or cut film before depalletizing. A film cutter or stripper station or a manual step is typical.
- Pick through film only if it is flat and unbroken. Loose film wrinkles can create leak paths.
- Corner boards, top frames, and strapping must be removed before the tool can reach covered cases.

#### Damaged, Tilted, or Open Cases

- Use hybrid support for bulged or sagging cases.
- Route low-confidence or damaged cases to a manual or reject station rather than forcing a pick.
- For open flaps, use bottom support or side clamp, because top-face vacuum is unreliable.

#### Mixed Heights and Weights

- A compliant tool plate accommodates small height differences.
- Weigh each pick to adapt speed and acceleration. Heavy cases need lower acceleration to protect the grip margin and the robot's payload limits.
- Mixed-height layers cause the plate to touch the tallest case first. Verify tool geometry against height steps.

#### Polybags, Shrink-Wrapped Trays, and Totes

- Smooth film suits cup or foam vacuum.
- Returnable crates and trays may need hook, lip, or hand-hole grippers.
- Soft packaging may need bottom support or finger grippers.

#### Floor-Loaded Trailers and Containers

- Wall scanning with 3D sensors guides picks.
- Scoop or conveyor tools extract cartons from a wall.
- Falling cartons from an unstable wall are a hazard, so many systems limit picking height or manage the wall face.
- Mobile bases and telescoping or gantry reach are typical.

### Sensing and Verification

| Sensor | Purpose | Notes |
| --- | --- | --- |
| Per-zone vacuum sensor | Confirms each enabled zone is sealed | Detects unexpected seals on neighbors or loss of seal |
| Touch-down or proximity sensor | Detects contact at the case face | Allows a controlled approach |
| Force/torque sensor or load cell | Measures mass and COG after lift | Detects double picks and mass mismatch |
| Tool-mounted ToF or laser sensors | Measures case height or edge position | Confirms vision data at close range |
| Eye-in-hand camera | Verifies pick or place | Useful for layer state after each pick |
| Barcode or RFID reader | Identifies SKU | Links to the dimension and mass database |
| Light curtain or area scanner | Guards the cell | Protects people near moving loads |

The mass check compares the measured mass with the expected value:

$$|m_{meas} - m_{exp}| \le \epsilon_m$$

where $\epsilon_m$ is a tolerance that includes sensor noise, tool tare error, and SKU mass variation. A reading above the expected value suggests a double pick. A reading below it suggests missing contents or a partial grip.

### Control Sequence

A depalletizing pick cycle commonly follows: request pose, receive pose, approach and touch down, set zone mask, build vacuum, lift and weigh, transit, release, and retract. The following IEC 61131-3 Structured Text example illustrates the logic. It is illustrative and non-safety-rated, and behavior varies by controller platform and hardware.

```iecst
VAR
    State        : INT := 0;
    PickReq      : BOOL;
    PoseValid    : BOOL;      (* vision pose received and reachable *)
    ZoneMask     : DWORD;     (* zones enabled for this case *)
    ZoneCmd      : DWORD;     (* output to zone valves *)
    BlowOff      : BOOL;
    VacOK        : BOOL;      (* all enabled zones above threshold *)
    TouchDown    : BOOL;      (* contact detected at case face *)
    MassValid    : BOOL;      (* stable weight reading after lift *)
    MeasMass     : REAL;      (* kg, tool tare already subtracted *)
    ExpMass      : REAL;      (* kg from SKU database; 0.0 = unknown *)
    MassTol      : REAL := 0.5;
    Reject       : BOOL;      (* robot program routes load to reject point *)
    AtPlace      : BOOL;      (* at destination or reject point *)
    ResetCmd     : BOOL;
    MotionHold   : BOOL;
    Fault        : INT := 0;
    tPose        : TON;
    tVac         : TON;
    tRelease     : TON;
END_VAR

tPose(IN := (State = 10), PT := T#3000MS);
tVac(IN := (State = 30), PT := T#1500MS);
tRelease(IN := (State = 70), PT := T#150MS);

CASE State OF
    0:  (* Idle *)
        IF PickReq THEN
            State := 10;
        END_IF;

    10: (* Wait for vision pose *)
        IF PoseValid THEN
            State := 20;
        ELSIF tPose.Q THEN
            Fault := 1;          (* no valid pose *)
            State := 99;
        END_IF;

    20: (* Approach; enable zones on contact *)
        IF TouchDown THEN
            ZoneCmd := ZoneMask;
            State := 30;
        END_IF;

    30: (* Wait for vacuum on all enabled zones *)
        IF VacOK THEN
            State := 40;
        ELSIF tVac.Q THEN
            ZoneCmd := 0;
            Fault := 2;          (* seal not achieved *)
            State := 99;
        END_IF;

    40: (* Lift and weigh *)
        IF MassValid THEN
            IF (ExpMass > 0.0) AND (ABS(MeasMass - ExpMass) > MassTol) THEN
                Reject := TRUE;  (* possible double pick or wrong SKU *)
            END_IF;
            State := 50;
        END_IF;

    50: (* Transit: monitor vacuum continuously *)
        IF NOT VacOK THEN
            MotionHold := TRUE;
            Fault := 4;          (* grip lost during transit *)
            State := 99;
        ELSIF AtPlace THEN
            State := 60;
        END_IF;

    60: (* Release *)
        ZoneCmd := 0;
        BlowOff := TRUE;
        State := 70;

    70: (* Hold blow-off briefly *)
        IF tRelease.Q THEN
            BlowOff := FALSE;
            IF Reject THEN
                Reject := FALSE;
                Fault := 3;      (* load rejected: mass mismatch *)
                State := 99;
            ELSE
                State := 0;
            END_IF;
        END_IF;

    99: (* Latched fault until reset; reset only after the tool is confirmed clear *)
        IF ResetCmd THEN
            Fault := 0;
            MotionHold := FALSE;
            ZoneCmd := 0;
            BlowOff := FALSE;
            State := 0;
        END_IF;
END_CASE;
```

Production systems add signal debounce, per-zone fault diagnostics, leak-rate trending, retry counters, layer-model updates after each pick, and a safety-rated response to loss of grip over a hazardous area.

### Mechanical and Structural Design

- **Mass budget:** Tool mass reduces usable payload and increases inertia. Use aluminum extrusion or plate, carbon-fiber tube, or additively manufactured polymer where loads permit.
- **COG alignment:** Keep the combined tool-plus-case COG close to the flange axis.
- **Compliance:** A floating or spring-loaded plate absorbs tilt and height error and limits crush force.
- **Stiffness:** A flexible frame oscillates at the end of fast moves. [Inference] Aim for a structure whose natural frequency is well above the dominant motion excitation, and verify by test.
- **Low profile:** Thin tools clear pallet walls, conveyors, and top frames.
- **Hose and valve routing:** Short, large-bore lines and valves close to the zones minimize vacuum build and release time.
- **Filtration:** Corrugated dust clogs generators and valves, so use serviceable filters sized for the dust load.
- **Quick-change interface:** A tool changer on an ISO 9409-1 flange lets one robot switch between case, sheet, and layer tools.
- **Dress pack:** Cables and hoses must tolerate wrist rotation without snagging on stacks or tools.
- **Sensor protection:** Cameras and sensors need shields and mounting that survive collisions and dust.

### Safety Considerations

- **Loss of vacuum or power:** A supply failure can drop the load. Mitigations include check valves, vacuum reservoirs, valves that hold the circuit, and mechanical secondary retention such as supports or clamps.
- **Dropped or toppling loads:** Keep personnel out of drop zones with guarding, light curtains, or area scanners. Unstable stacks and trailer walls can collapse while cases are removed.
- **Standards:** Robot cells are typically assessed under ISO 10218-1 and ISO 10218-2 (in North America, ANSI/A3 R15.06), with safety-related control functions evaluated under ISO 13849-1. Safety distances for guarding fall under ISO 13855. EN 415-4 addresses palletizers and depalletizers. ISO 14539 gives vocabulary and characteristics for grasp-type grippers. Collaborative applications use contact-force and pressure limits from ISO/TS 15066 or from the revised ISO 10218 editions that are reported to incorporate that content [Unverified: confirm which editions apply to the project]. Check current editions and local regulations.
- **Collaborative palletizing:** The load, tool edges, and clamp or support elements all contribute to contact hazards, and heavy cases limit practical collaborative use.
- **Clamp and support pinch points:** Guard or force-limit them and design stroke ends to avoid trapping fingers.
- **Camera and laser safety:** Check laser class and exposure limits for 3D sensors and dimensioners.
- **Pallet and operator interface:** Provide safe pallet exchange with presence sensing and interlocks.

### Maintenance and Troubleshooting

| Symptom | Likely causes | Typical remedies |
| --- | --- | --- |
| Double picks | Zones over neighbors, tight gaps, static, film | Tighten zone mask, add mass check, add stripper motion |
| Weak or slow grip | Clogged filter, worn foam, leaking fittings, low generator flow | Replace filters and foam, leak-test, check flow capacity |
| Drops in transit | Marginal vacuum threshold, dust, high acceleration | Raise margin, add secondary support, reduce acceleration, clean faces |
| Missed picks | Pose error, calibration drift, edge misdetection | Recalibrate, check lighting, tune segmentation |
| Wrong zone mask | Wrong case dimensions or rotation | Verify SKU data and pose orientation |
| Cases crushed at touch-down | Approach too fast, no compliance | Add force limit, slow approach, add floating plate |
| Skewed placement | Slow release, uneven vacuum, case drag | Tune release timing, check zones, use stripper plate |
| Pallet leans or collapses | Planner support ratio too low, uneven cases | Raise support threshold, rebalance heavy and light cases |
| Failed sheet removal | Porous sheet, static, curl | Switch to needle or edge grip, tune vacuum |
| Camera false detections | Glare, film, dark cartons, ambient light | Adjust filters or shields, change viewpoint, retrain models |

### Selection Guide

```mermaid
flowchart TD
    A["Pallet content"] --> B{"Single SKU, known pattern?"}
    B -- Yes --> C["Layer gripper or fixed-footprint case gripper"]
    B -- No --> D{"Case size known from manifest?"}
    D -- Yes --> E["Zoned foam vacuum with SKU-driven zone mask"]
    D -- No --> F["Vision-driven zoned vacuum with dimension estimation"]
    E --> G{"Heavy, soft or high acceleration?"}
    F --> G
    G -- Yes --> H["Hybrid: vacuum plus retractable support or clamp"]
    G -- No --> I["Vacuum only"]
    C --> J{"Tier sheets present?"}
    H --> J
    I --> J
    J -- Yes --> K["Add sheet-handling function: vacuum plate or tool changer"]
    J -- No --> L["Tool configuration complete"]
```

| Criterion | Zoned foam vacuum | Valved cup array | Hybrid vacuum + support | Vacuum + side clamp | Layer gripper | Scoop / conveyor tool |
| --- | --- | --- | --- | --- | --- | --- |
| Mixed case sizes | Excellent | Good | Excellent | Fair | Poor | Good |
| Tight layers, no gaps | Excellent | Excellent | Good | Poor | Depends on design | Poor |
| Heavy or soft cases | Limited | Limited | Excellent | Good | Good | Good |
| Porous or dusty faces | Good (high flow) | Fair | Good | Excellent | Good | Good |
| Damaged or open-flap cases | Poor | Poor | Good | Fair | Poor | Fair |
| Cycle speed | Fast | Fast | Moderate to fast | Moderate | Very fast per layer | Moderate |
| Mechanical complexity | Medium | Medium | Higher | Medium | Medium | High |
| Needs vision | Yes (mixed) | Yes (mixed) | Yes (mixed) | Yes | Rarely | Yes |

### Application Walkthroughs

**Example: Mixed-Case Palletizing for Store-Ready Pallets**

A palletizing robot builds mixed pallets from cases of 3–20 kg released by a sequencing buffer in planned order. The tool uses a zoned foam plate with a side-channel blower and a pair of retractable supports for the heaviest cases. Zone masks come from a SKU database. A stripper plate holds each case while the tool lifts away. After each layer, a camera or laser scan checks placement against the plan. If a case is misplaced beyond tolerance, the cell flags the pallet for review rather than building further on an unstable layer.

**Example: Mixed Depalletizing to a Conveyor with Unknown Cases**

A robot unloads inbound mixed pallets that arrive without a manifest. A 3D camera scans the top layer, segmentation separates the cases, and the planner picks edge cases first and works inward. The tool is a hybrid of zoned vacuum and retractable supports. After each lift, a force/torque sensor measures mass, and a large deviation from the vision-based volume estimate triggers a controlled put-down. A tier-sheet function uses a separate vacuum plate on a tool changer. Because cases are unknown, the cell targets a conservative acceleration profile until mass is measured.

**Example: Trailer Unloading**

A mobile manipulator with a scoop-and-conveyor tool faces a floor-loaded wall of cartons. A wide 3D scan finds the top rows, the tool slides under or against a row, and the conveyor draws cartons onto a transfer belt. The control system limits wall height and removal sequence to reduce collapse risk, and guarding and area scanners protect personnel around the trailer mouth.

**Example: Cycle-Time Estimate**

A depalletizing cell picks one case per cycle at $t_c = 4.0$ s, giving $T = 3600 \times 1 / 4.0 = 900$ cases/hour. With a tool that takes two cases per pick at the same cycle time, $T = 3600 \times 2 / 4.0 = 1800$ cases/hour. Two-case picks need vision and planning that can find adjacent compatible cases, which makes them harder on mixed layers.

### Practical Best Practices

**Key Points**

- Choose tooling by what is known about the pallet: layer tools for homogeneous loads, zoned vacuum or hybrids for mixed loads.
- Disable zones that fall over neighboring cases to prevent double picks, and weigh each pick to catch the ones that still occur.
- Size the generator for flow on porous corrugated, and account for leakage through partially covered zones.
- Use hybrid support (retractable fingers, forks, or side clamps) when mass, acceleration, or case condition leaves little vacuum margin.
- Calibrate hand-eye transforms carefully and re-verify after any collision or tool change.
- Plan pick order to keep the remaining stack stable and to avoid undercutting unpicked cases.
- Use support ratio, crush limits, and COG checks in the mixed-pallet planner.
- Handle tier sheets, film, strapping, and corner boards explicitly, with their own sensing and tooling.
- Add compliance and force limits to the tool so touch-down does not crush cases.
- Verify grip with per-zone vacuum sensing, and monitor it through transit.
- Include fail-safe retention for loss of vacuum or power, and guard drop zones.
- Test with worst-case packaging, including dark, glossy, dusty, damp, bulged, and damaged cases.

**Conclusion**

Depalletizing and mixed-case handling tools succeed by matching the gripping footprint and support method to each case, using accurate perception to choose the pick, and verifying every grip and mass before transit. Zoned vacuum plates, valved cup arrays, and hybrid vacuum-plus-support tools each cover different combinations of case variability, weight, and condition. Reliable cells pair these tools with calibrated 3D vision, pick planning that protects stack stability, force sizing with realistic safety factors, controlled release, and sensing that catches double picks and lost grips. Mixed-pallet building adds planning constraints for support, crush, and balance. Compliance with applicable robot, control, and palletizer safety standards completes the design.

**Related Topics**

- Case, carton, and tray handling tooling
- Bag and sack palletizing grippers
- Layer gripper and pallet layer handling tooling
- Slip sheet and tier sheet handling end-effectors
- Vacuum generator selection for porous packaging
- 3D vision calibration and hand-eye calibration for pick-and-place
- Mixed-case pallet planning and 3D bin packing heuristics
- Force/torque sensing for mass verification and double-pick detection
- Truck and container unloading end-effectors
- Tool changers and multi-function end-effector design