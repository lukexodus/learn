## Toolpath Planning for Large Parts


### Overview and Scope

Toolpath planning for large parts converts a 3D model into an ordered, machine-executable set of deposition moves. The moves must satisfy geometry, material flow, thermal history and machine kinematics at the same time. In large-format additive manufacturing, a bead is typically millimeters to centimeters wide and a layer can take minutes to deposit. That makes the planning problem different from desktop filament printing.

This topic covers the full planning chain for gantry and robotic pellet or screw extrusion systems:

- orientation and segmentation
- slicing strategies (planar, adaptive, conical, multi-axis)
- in-layer path patterns
- extruder-lag-aware start/stop handling
- thermal scheduling
- kinematic feasibility
- controller output
- verification and closed-loop correction

**Key Points**

- A large-format bead is modeled as a rounded-rectangle ("stadium") cross-section. Spacing, flow and speed all derive from the bead width $w$ and layer height $h$.
- Screw-driven pellet extruders cannot retract. Their melt pressure responds with a lag, so good plans minimize start/stop events and use continuous or spiral paths.
- Layer time is a first-class planning variable. Too short means overheating and slumping, too long means cold interlayer interfaces and weak bonds.
- Robotic systems add reachability, singularities, joint limits, hose routing and corner-blending constraints that pure gantry systems largely avoid.
- Large parts accumulate thermal shrinkage, height error and bed non-flatness, so planning must include compensation, machining allowance and often closed-loop correction.
- Numeric ranges in this reference are starting heuristics. Calibrate for each machine, nozzle, material and environment.

### Why Large-Format Planning Differs

| Aspect | Desktop filament printing | Large-format pellet / robotic extrusion |
| --- | --- | --- |
| Nozzle diameter | ~0.4 mm typical | ~3–50 mm |
| Bead width | ~0.4–0.6 mm | ~5–60 mm |
| Layer height | ~0.1–0.3 mm | ~1–15+ mm |
| Throughput | grams per hour | kilograms per hour |
| Layer time | seconds | tens of seconds to many minutes |
| Flow control | filament retraction possible | screw-driven melt pressure with response lag |
| Motion system | light carriage, high acceleration | heavy gantry or robot, lower acceleration, kinematic limits |
| Thermal behavior | small thermal mass, enclosure | large thermal mass, non-uniform cooling, long cooling gradients |
| Typical post-processing | optional | often trimming, machining or coating |

(Values are typical orders of magnitude, and they vary by machine.)

### Planning Pipeline

```mermaid
flowchart TD
    A["CAD / Mesh Model"] --> B["Orientation and Segmentation"]
    B --> C["Slicing: planar, conical or surface-following"]
    C --> D["Per-layer Path Generation: perimeters, infill, skins"]
    D --> E["Process Parameters: width, height, speed, flow"]
    E --> F["Thermal Scheduling: layer time, island order"]
    F --> G["Seam and Start-Stop Planning"]
    G --> H["Kinematic Planning: IK, reachability, collision"]
    H --> I["Simulation and Cycle-Time Check"]
    I --> J{"Pass?"}
    J -- "No" --> B
    J -- "Yes" --> K["Post-process: G-code or robot program"]
    K --> L["Print with In-process Monitoring"]
    L --> M["Calibration Feedback"]
    M --> E
```

The loop matters because a failure in a late stage (a robot collision, an unreachable pose, an overheated layer) usually forces changes to an early stage such as orientation or layer height.

### Bead Geometry and Flow Model

A deposited bead is not a rectangle. Surface tension and nozzle compression give it rounded sides. A common planning model is the **stadium cross-section**: a rectangle of width $w-h$ and height $h$ with semicircular ends of diameter $h$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-labelledby="bead-title">
<title id="bead-title">Bead Cross-Section and Center Spacing (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Bead Cross-Section and Center Spacing (svg_diagram)</text>
<rect x="40" y="190" width="560" height="60" fill="#9aa0a6" fill-opacity="0.35" stroke="#7a7f85" />
<text x="320" y="226" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Previous layer (substrate)</text>
<rect x="70" y="110" width="200" height="80" rx="40" ry="40" fill="#4C9BE8" fill-opacity="0.45" stroke="#1F5FA8" stroke-width="2" />
<rect x="253" y="110" width="200" height="80" rx="40" ry="40" fill="#4C9BE8" fill-opacity="0.45" stroke="#1F5FA8" stroke-width="2" />
<line x1="170" y1="58" x2="170" y2="190" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="353" y1="58" x2="353" y2="190" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="170" y1="62" x2="353" y2="62" stroke="currentColor" />
<text x="261" y="54" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">s = w − h(1 − π/4)</text>
<line x1="253" y1="96" x2="453" y2="96" stroke="currentColor" />
<text x="428" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">w</text>
<line x1="56" y1="110" x2="56" y2="190" stroke="currentColor" />
<text x="48" y="155" text-anchor="end" font-family="sans-serif" font-size="13" fill="currentColor">h</text>
<text x="320" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Stadium model: A = h(w − h) + πh²/4</text>
</svg>

**Cross-sectional area**

$$A = h(w-h) + \frac{\pi h^{2}}{4}$$

**Area-conserving center-to-center spacing**

Adjacent beads are spaced so that the material area per unit of lateral distance equals $h$, which avoids both voids and over-fill:

$$s = \frac{A}{h} = w - h\left(1-\frac{\pi}{4}\right)$$

**Volumetric and mass flow** at path speed $v$ and material density $\rho$:

$$Q = A\,v, \qquad \dot{m} = \rho\,Q$$

**Screw speed** for a pellet extruder with calibrated displacement per revolution $V_{rev}$ (in $\text{mm}^3$ per revolution):

$$N = \frac{60\,Q}{V_{rev}}$$

The linear relation between screw speed and flow is an approximation. Real extruders show back-pressure dependence, material-dependent slip and temperature sensitivity, so $V_{rev}$ should be calibrated by weighing extruded material.

**Planning implications**

- Flow must scale with path speed. When the machine slows for a corner, flow must drop proportionally or the corner over-deposits.
- Changing $h$ changes $A$, so a layer-height correction requires a matching speed or flow correction.
- Bead width is controlled by a combination of nozzle diameter, flow, speed and nozzle-to-layer standoff. Slicers that support variable bead width (for example, the Arachne framework for adaptive-width contour-parallel paths introduced for Cura, Kuipers et al., 2020) exploit this to fill thin features without gaps.

### Build Orientation, Segmentation and Machine Envelope

**Orientation criteria for large parts**

- **Height versus footprint:** Lower height means fewer layers and shorter total build time, but a larger footprint raises bed-flatness and thermal-distortion exposure.
- **Overhang exposure:** Orient so that most surfaces stay within the stable overhang limit (see the planar overhang rule in the next section) to avoid supports.
- **Bead direction and anisotropy:** Fiber-filled pellet materials tend to align fibers along the bead direction. Strength and stiffness are generally highest along beads and lowest across interlayer bonds. Orient load paths along beads where possible.
- **Wall slenderness:** Tall, thin, unsupported walls can wobble or buckle while still soft. Add ribs, thicken the wall, or reduce the print height.
- **Reachability (robots):** Choose an orientation whose entire surface is reachable with acceptable wrist angles.

**Segmentation**

Parts larger than the machine envelope are split into segments that are printed separately and joined. Plan the split with joint features such as keyed or dovetail interfaces, bonding surfaces, and machined mating faces. Segment boundaries should avoid highly loaded regions and should keep each segment's thermal mass and footprint balanced.

### Slicing Strategies

**Planar slicing**

Layers lie in horizontal planes at constant $h$. It is the simplest and most robust approach and the default for gantry systems.

**Adaptive layer height**

Large layers print fast but stair-step on shallow slopes. Adaptive slicing varies $h$ with local geometry: thick layers on vertical walls, thinner layers on sloped faces. Because $A$ depends on $h$, speed or flow must be adjusted per layer so that bead area and volumetric flow stay consistent.

**Stair-step and overhang offset**

For a wall inclined at angle $\theta$ from vertical, each layer shifts laterally by:

$$\delta = h\tan\theta$$

The same quantity is the stair-step error on the surface and the stability limit for overhangs. A common heuristic is to keep $\delta$ below roughly 25–40% of the bead width $w$ [Unverified, calibrate empirically]. For $h = 4$ mm and $w = 10$ mm with a 35% limit, $\delta \le 3.5$ mm gives $\tan\theta \le 0.875$, or $\theta \lesssim 41^\circ$ from vertical.

**Spiral (vase) mode**

The nozzle height rises continuously by $h$ per revolution, producing a single wall with no layer seam and no start/stop events. It suits hollow vessels, formwork and shells, and it sidesteps pressure-lag problems entirely.

**Conical and non-planar slicing**

For robotic or multi-axis systems, layers can be conical or follow the surface. A conical layer surface of half-angle $\alpha$ can be generated by slicing in a deformed space and mapping back, with the vertical coordinate shift:

$$z' = z - r\tan\alpha, \qquad r=\sqrt{x^{2}+y^{2}}$$

If the bead height normal to the layer surface is $h$, the vertical spacing between conical layers must be:

$$h_z = \frac{h}{\cos\alpha}$$

Conical layers let a planar-style nozzle orientation reach steeper overhangs because each layer is shifted inward on a slant. Related research includes CurviSlicer (Etienne et al., 2019, slightly curved slicing for 3-axis printers) and the S3-Slicer framework for multi-axis printing (Zhang et al., 2022).

**Multi-axis (tilted nozzle) printing**

The nozzle axis follows the layer normal or a chosen tilt, so beads stack perpendicular to the local surface. This reduces stair-stepping and permits steep overhangs, but it requires collision checking between the extruder body, hoses and the part, and it requires kinematic planning (see the kinematic section below).

### In-Layer Path Patterns

**Perimeters (contour-parallel walls)**

Walls are generated by offsetting the layer boundary inward by $w/2$ for the outer bead centerline and by $s$ for each additional bead. Wall thickness is therefore quantized in multiples of $s$, so design wall thickness in beads, not in millimeters. For vacuum-tight tooling, use three or more concentric beads and a solid fill.

**Infill and internal structure**

- **Solid concentric offset fill** (continuous contour-parallel): gives dense, vacuum-tight parts and few start/stops, but wastes material and adds thermal mass.
- **Zigzag / rectilinear:** simple and fast, but the frequent direction reversals force low corner speeds.
- **Ribs and cellular cores** (honeycomb, grid, orthogonal ribs): save material and time while stiffening shells. Rib spacing must keep the span under the top skin small enough that beads do not sag. The allowable span is process-dependent and should be measured.
- **Connected Fermat spirals** (Zhao et al., 2016): a single continuous path that fills an arbitrary region with no start/stop and nearly uniform spacing, a good match for pressure-lag-limited extruders.

**Skins**

Top and bottom skins should use continuous fill with a direction that alternates between layers or follows the surface for non-planar skins.

**Gap handling**

Where the remaining width is less than one bead, use variable-width beads or accept a controlled underfill. Do not rely on overlapping paths to close gaps, because large beads over-deposit visibly.

**Path direction**

Alternate the travel direction between layers or between loops where possible. This distributes heat and shrinkage, avoids systematic lean, and reduces seam alignment.

### Start/Stop, Seams and Extruder Response Lag

A **pellet extruder** melts and conveys pellets with a screw. It generates melt pressure over time, and, unlike a filament drive, it cannot quickly retract material. Typical consequences are:

- **Delayed start:** Material does not flow at full rate when the screw starts.
- **Dribble at stop:** Residual pressure keeps material flowing after the screw stops.
- **Corner errors:** Flow does not track rapid speed changes.

A first-order approximation of the flow response with time constant $\tau_e$ [Inference: real response also depends on pressure, temperature and material, and may not be strictly first-order] implies a lead distance:

$$d_{lead} \approx v\,\tau_e$$

For example, with $v = 60$ mm/s and $\tau_e = 0.8$ s, the screw should start about 48 mm of travel before the bead must begin at full width, or the motion should pause for the pressure to build.

**Planning countermeasures**

- **Minimize start/stop events.** Chain concentric loops with short link moves, use spirals or Fermat paths, and order islands so the extruder runs continuously.
- **Pre-start and coast.** Start the screw ahead of motion (pressure build dwell) and stop it before the path ends, so residual flow completes the bead.
- **Ramp at seams.** Taper flow over about one to three bead widths when closing a loop and overlap the end slightly onto the start. Stagger seam positions layer to layer so seams do not stack into a visible ridge.
- **Place seams deliberately.** Put them in concealed or later-machined regions, at sharp convex corners, or on faces that will be trimmed.
- **Use hardware assists where available.** Some systems add a melt (gear) pump or shut-off valve for faster response. Availability varies by machine.
- **Plan travel moves carefully.** Travel across printed areas risks dragging a hot nozzle through beads. Lift the nozzle before travel, and avoid crossing open surfaces when possible.

### Thermal Management Through Path Planning

**Interlayer bonding**

A new bead bonds to the layer below by polymer chain interdiffusion while the interface is hot. For amorphous polymers, bond strength is strongly influenced by how far the interface temperature sits above the glass transition temperature $T_g$ (the temperature above which the polymer softens significantly). For semi-crystalline polymers, crystallization kinetics also matter. A layer that is too cold forms weak interlayer bonds, and one that is too hot slumps and loses shape.

**Layer time**

$$t_L = \sum_i \frac{L_i}{v_i} + t_{travel} + t_{dwell}$$

where $L_i$ and $v_i$ are the length and speed of each segment. Plan for a window $t_{min} \le t_L \le t_{max}$ determined by thermal calibration for the specific material and geometry.

```mermaid
flowchart TD
    A["Compute layer path length L and nominal speed v"] --> B["t = L / v"]
    B --> C{"t below t_min?"}
    C -- "Yes" --> D["Reduce speed down to v_floor"]
    D --> E{"Still below t_min?"}
    E -- "Yes" --> F["Interleave another island or insert dwell"]
    E -- "No" --> H["Accept layer plan"]
    C -- "No" --> G{"t above t_max?"}
    G -- "Yes" --> I["Increase speed, split path, or add local heating"]
    G -- "No" --> H
    F --> H
    I --> H
```

**Lumped cooling estimate**

A rough estimate of how a bead cools toward ambient temperature $T_\infty$:

$$T(t) = T_\infty + (T_0 - T_\infty)\,e^{-t/\tau}, \qquad \tau = \frac{\rho\,c_p\,L_c}{h_c}$$

where $c_p$ is specific heat, $L_c$ a characteristic thickness and $h_c$ the convective heat-transfer coefficient. With illustrative ABS-like values $\rho = 1050\ \text{kg/m}^3$, $c_p = 1800\ \text{J/(kg·K)}$, $L_c = 2$ mm and $h_c = 15\ \text{W/(m}^2\text{K)}$, $\tau \approx 252$ s. This model ignores conduction into the substrate and radiation, and the Biot number for thick beads is borderline for the lumped assumption, so treat it as an order-of-magnitude guide [Inference]. Measure actual interface temperatures with an infrared camera or pyrometer.

**Scheduling techniques**

- **Island interleaving:** When a layer has several separate regions (islands), alternate between them so each has time to cool.
- **Multi-part nesting:** Print several parts in one build and cycle between them.
- **Speed modulation:** Slow down short layers, within the minimum stable extrusion speed $v_{floor}$.
- **Local heating or cooling:** An infrared heater or hot-air knife ahead of the nozzle raises substrate temperature, and a fan or air knife behind it stabilizes the bead. These devices make the tool orientation matter, because the heater must stay aligned with the travel tangent. That adds a rotational constraint to the planner.
- **Heated chamber or bed:** Reduces the temperature gradient and warp.

**Shrinkage and warp**

Unconstrained thermal strain is:

$$\varepsilon = \alpha_{CTE}\,\Delta T$$

With illustrative values $\alpha_{CTE} = 3\times10^{-5}\ \text{K}^{-1}$ and $\Delta T = 100$ K, $\varepsilon = 0.3\%$, which is about 9 mm of free contraction over a 3 m part. Constraint by the bed or earlier layers turns this strain into residual stress and warp. Planning responses include:

- scaling geometry by a calibrated shrink factor per axis
- alternating path direction
- avoiding long unbroken straight beads in large flat infill
- sequencing islands to balance heat input
- adding adhesion features such as a wide first layer or brim

### Kinematic Planning

**Gantry (Cartesian) systems**

Gantries map toolpath coordinates directly to axis motion. Planning concerns are mostly acceleration and jerk limits, frame deflection and thermal expansion of the large frame, and vibration at the nozzle on tall or long-reach axes.

**Robotic systems**

An articulated robot with a **tool center point (TCP)**, the reference point at the nozzle tip, adds several planning layers:

- **Inverse kinematics (IK):** Joint rates follow $\dot{\mathbf{q}} = J^{-1}(\mathbf{q})\,\dot{\mathbf{x}}$, with the pseudoinverse $J^{\dagger}$ for redundant systems.
- **Singularities:** Common configurations include the wrist singularity (axis 5 near $0^\circ$ on a typical 6-axis arm with spherical wrist), the shoulder singularity (TCP near the axis 1 centerline) and the elbow singularity (arm fully extended). Near a singularity, joint rates required to maintain TCP speed grow without bound, so TCP speed collapses or the program faults.
- **Joint limits and reach:** Generate a reachability map before slicing to confirm that all layers are reachable with comfortable margins.
- **Redundancy:** A symmetric nozzle needs 5 degrees of freedom, but a 6-axis robot has 6. Spin about the nozzle axis can be used to avoid joint limits, subject to hose and cable twist constraints.
- **External axes:** A rotary positioner, linear track or gantry-mounted robot extends reach and keeps the nozzle near a favorable pose. Coordinated motion planning of part and tool is then required.
- **Collision checking:** Include the extruder body, heater, hoses, previously printed geometry (growing every layer) and the cell.

**Speed and corner behavior**

Corner speed is limited by lateral acceleration $a_{\perp}$ and path curvature $\kappa$:

$$v \le \sqrt{\frac{a_{\perp}}{\kappa}}$$

Because bead size depends on speed, the planner must either maintain constant TCP speed through corners (using smooth blends) or slow down and scale flow accordingly. Robot controllers offer blending parameters (zone or approximation distances) that round corners to avoid stopping, but a blend radius that is large relative to the bead width visibly cuts corners. Keep the blend radius a small fraction of the feature size, and verify the resulting geometry by test prints.

**Hoses and cables**

Heated pellet hoses and cables limit wrist rotation and add drag. Plan wrist unwinding between layers or within linking moves when the cumulative rotation approaches the limit.

### Machine Code and Controller Interfaces

- **Gantry:** G-code, often with arc fitting (G2/G3) or spline interpolation to reduce segment count and smooth motion. Dialects and units (for example feed units and dwell units) vary by controller.
- **Robots:** Native languages such as ABB RAPID, KUKA KRL, Fanuc TP/Karel, Yaskawa INFORM and Universal Robots URScript, or streaming interfaces such as ABB EGM, KUKA RSI and Fanuc stream motion. Option availability and licensing vary.
- **Flow coupling:** Extruder flow is typically linked to TCP speed through a speed-proportional analog output or trigger instruction. Mechanisms differ by controller, so verify synchronization.
- **Tolerance:** Discretize curves with a chord tolerance that is a small fraction of the bead width (a heuristic is 1–5% of $w$ [Unverified]). Too fine a tolerance creates huge files and jerky motion, and too coarse a tolerance leaves visible facets.
- **Post-processing:** The post-processor handles tool offsets, shrink compensation, extruder commands, pre-start dwells, travel lifts and controller-specific syntax.

Examples of tools in this space include ORNL Slicer 2 (open source), Ai Build, Siemens NX, COMPAS Slicer and Rhino/Grasshopper plug-ins. Capabilities change, so verify current features.

### Hybrid Machining and Near-Net-Shape Planning

Large printed parts often serve as near-net-shape blanks that are trimmed or machined to final dimensions. Planning decisions follow from that:

- **Machining allowance:** Offset the printed surface outward by a stock allowance that exceeds the combined bead waviness, shrinkage uncertainty and positioning error (commonly a few millimeters per face [Unverified]).
- **Wall thickness:** Ensure enough solid wall remains after machining, accounting for the allowance and for the stair-step valleys.
- **Fixturing datums:** Print datum features or locating pads that the machining setup can reference.
- **Combined machines:** Some systems (for example, Thermwood LSAM-class machines) print and trim on the same platform, and sharing a coordinate frame simplifies datum handling.

### Process Monitoring and Closed-Loop Correction

Open-loop planning accumulates error over hundreds of layers. Common feedback mechanisms:

- **Layer-height scanning:** A laser line scanner measures the top surface after each layer or every few layers.
- **Height correction:** The next layer height is set to reach the target absolute height:

$$h_{k+1} = z^{target}_{k+1} - z^{meas}_{k}$$

clamped to $[h_{min}, h_{max}]$ and followed by a speed or flow adjustment to keep $A$ consistent.

- **Thermal imaging:** Interface temperature at deposition triggers speed changes or dwell insertion.
- **Melt pressure and temperature logging:** Detects flow instability from moisture, material changes or clogging.

### Calibration Procedures

1. **Extruder displacement:** Weigh extrudate at several screw speeds to determine $V_{rev}$.
2. **Bead geometry:** Print single-bead walls at several speeds and flows. Measure width and height and build a $w$/$h$ lookup.
3. **Flow-to-speed synchronization:** Print a corner and arc test to verify that flow tracks speed changes, and tune lead and coast times.
4. **Nozzle standoff:** Tune nozzle-to-layer distance so beads are slightly compressed.
5. **Bed or part frame mapping:** Probe the bed or mount surface to create a Z compensation map, because large beds are rarely flat.
6. **Robot calibration:** Calibrate TCP and base or work-object frames, and verify with test paths.
7. **Shrink factor:** Print a reference artifact (for example a large rectangle with fiducial features), measure it after cooling and compute per-axis scaling.

### Worked Example

**Example**

Plan a hollow rectangular tooling shell: outer footprint $1000 \times 600$ mm, height 500 mm, two-bead walls, bead width $w = 10$ mm, layer height $h = 4$ mm, speed $v = 60$ mm/s, density $\rho = 1.05\ \text{g/cm}^3$ (illustrative), displacement $V_{rev} = 1500\ \text{mm}^3$/rev (illustrative), minimum layer time $t_{min} = 60$ s.

Hand calculation:

- $A = 4(10-4) + \pi\cdot 4^{2}/4 = 36.566\ \text{mm}^2$
- $s = A/h = 9.142$ mm
- $Q = 36.566 \times 60 = 2194\ \text{mm}^3/\text{s}$, so $N = 60 \times 2194 / 1500 \approx 87.8$ rpm
- Outer bead centerline is inset 5 mm, giving a $990 \times 590$ mm loop of length 3160 mm. The second bead is inset $5 + s = 14.142$ mm, giving a loop of length 3086.9 mm. Wall length is 6246.9 mm per layer.
- Layer time $= 6246.9 / 60 \approx 104.1$ s, which is above $t_{min}$, so no slowdown is needed.
- Layers $= \lceil 500/4 \rceil = 125$.

**Reference implementation (Python with Shapely)**

```python
import math
from shapely.geometry import Polygon, LineString


def bead_area(w, h):
    """Stadium cross-section area (mm^2) for bead width w and layer height h."""
    return h * (w - h) + math.pi * h ** 2 / 4.0


def center_spacing(w, h):
    """Area-conserving centre-to-centre spacing between neighbouring beads."""
    return bead_area(w, h) / h


def wall_loops(region, w, h, n_beads):
    """Concentric wall centrelines, outermost first (holes are offset outward)."""
    s = center_spacing(w, h)
    loops = []
    for i in range(n_beads):
        ring = region.buffer(-(w / 2.0 + i * s))
        if ring.is_empty:
            break
        parts = ring.geoms if ring.geom_type.startswith("Multi") else [ring]
        for poly in parts:
            loops.append(list(poly.exterior.coords))
            loops.extend(list(r.coords) for r in poly.interiors)
    return loops


def nearest_index(loop, pt):
    pts = loop[:-1]
    return min(range(len(pts)),
               key=lambda i: (pts[i][0] - pt[0]) ** 2 + (pts[i][1] - pt[1]) ** 2)


def rotate_loop(loop, start_idx):
    pts = loop[:-1]
    pts = pts[start_idx:] + pts[:start_idx]
    return pts + [pts[0]]


def screw_rpm(q_mm3_s, disp_mm3_per_rev):
    """Calibrated linear flow-to-screw-speed map (approximation)."""
    return 60.0 * q_mm3_s / disp_mm3_per_rev


def plan_layer_time(length_mm, v_nom, t_min, v_floor):
    """Slow down short layers to t_min, then request a dwell if still too fast."""
    t_nom = length_mm / v_nom
    if t_nom >= t_min:
        return v_nom, t_nom, 0.0
    v = max(length_mm / t_min, v_floor)
    t = length_mm / v
    return v, t, max(0.0, t_min - t)


def emit_layer(loops, z, v, rpm, layer_idx=0, stagger=1, lead_ms=800):
    """One extrusion run per layer: loops are chained, not started and stopped individually.
    M3/M5/G4 usage and units are placeholders; adapt to the target controller."""
    out, pos = [], None
    for loop in loops:
        n = len(loop) - 1
        start = (layer_idx * stagger) % n if pos is None else nearest_index(loop, pos)
        loop = rotate_loop(loop, start)
        x0, y0 = loop[0]
        if pos is None:
            out.append(f"G0 X{x0:.3f} Y{y0:.3f} Z{z:.3f}")
            out.append(f"M3 S{rpm:.1f}")
            out.append(f"G4 P{lead_ms}")
        else:
            out.append(f"G1 X{x0:.3f} Y{y0:.3f} F{v * 60:.0f}")
        for x, y in loop[1:]:
            out.append(f"G1 X{x:.3f} Y{y:.3f} F{v * 60:.0f}")
        pos = loop[-1]
    out.append("M5")
    return out


if __name__ == "__main__":
    w, h, v = 10.0, 4.0, 60.0
    height, rho, disp = 500.0, 1.05, 1500.0
    part = Polygon([(0, 0), (1000, 0), (1000, 600), (0, 600)])

    loops = wall_loops(part, w, h, n_beads=2)
    length = sum(LineString(l).length for l in loops)
    area = bead_area(w, h)
    q = area * v
    rpm = screw_rpm(q, disp)
    v_used, t_move, dwell = plan_layer_time(length, v, t_min=60.0, v_floor=20.0)
    n_layers = math.ceil(height / h)
    total_h = n_layers * (t_move + dwell) / 3600.0
    mass_kg = length * area * n_layers / 1000.0 * rho / 1000.0

    print(f"bead area      : {area:.3f} mm^2")
    print(f"spacing        : {center_spacing(w, h):.3f} mm")
    print(f"flow           : {q:.1f} mm^3/s")
    print(f"screw speed    : {rpm:.1f} rpm")
    print(f"wall length    : {length:.1f} mm per layer")
    print(f"layer time     : {t_move:.1f} s (speed {v_used:.1f} mm/s, dwell {dwell:.1f} s)")
    print(f"layers         : {n_layers}")
    print(f"est. print time: {total_h:.2f} h")
    print(f"est. mass      : {mass_kg:.1f} kg")
```

**Output**

```text
bead area      : 36.566 mm^2
spacing        : 9.142 mm
flow           : 2194.0 mm^3/s
screw speed    : 87.8 rpm
wall length    : 6246.9 mm per layer
layer time     : 104.1 s (speed 60.0 mm/s, dwell 0.0 s)
layers         : 125
est. print time: 3.62 h
est. mass      : 30.0 kg
```

The estimates exclude acceleration losses, travel, pre-start dwells and any ribs, skins or fill. Actual time and mass will be higher.

A representative start of the G-code for one layer (vertex order depends on the geometry library):

```text
G0 X995.000 Y5.000 Z4.000
M3 S87.8
G4 P800
G1 X995.000 Y595.000 F3600
G1 X5.000 Y595.000 F3600
...
M5
```

### Common Failure Modes and Countermeasures

| Failure mode | Typical cause | Planning countermeasure |
| --- | --- | --- |
| Warp or lifted corners | Thermal contraction against a constrained base | Shrink compensation, wide first layer or brim, heated bed or chamber, island balancing |
| Weak interlayer bonds | Layer time too long, cold interface | Lower $t_{max}$, local heating, speed increase, path splitting |
| Slump or bead sag | Layer time too short, hot layer | Raise $t_{min}$, interleave islands, add cooling |
| Seam bulge or gap | Pressure lag at start/stop | Lead and coast timing, ramped flow, staggered seams, continuous paths |
| Corner over-deposition | Flow not tracking speed | Flow synchronization, corner slowdown, calibrated blending |
| Overhang collapse | Layer offset above stability limit | Reduce $\delta = h\tan\theta$, reorient, use conical or multi-axis slicing |
| Height drift | Bead compression and flow variation | Layer scanning and height correction |
| Robot faults or speed dips | Singularity or joint limit | Reachability map, redundancy use, external axes, reorientation |
| Collision with part | Growing part geometry and hose routing | Per-layer simulation including extruder body and hoses |
| Tall-wall wobble | High slenderness | Ribs, thicker walls, reduced build height, wall-stabilizing paths |
| Nozzle drag on travel | Low or no lift on non-extruding moves | Z-lift, travel routing away from printed material |

### Heuristic Starting Ranges

[Unverified] The following are generic starting points and should be validated for each machine and material:

| Parameter | Starting heuristic |
| --- | --- |
| Bead width $w$ | ~1.2–2.5 × nozzle diameter |
| Layer height $h$ | ~0.25–0.6 × nozzle diameter |
| Width-to-height ratio $w/h$ | ~2–4 |
| Per-layer overhang offset $\delta$ | ≲ 25–40% of $w$ |
| Chord tolerance | ~1–5% of $w$ |
| Seam taper length | ~1–3 × $w$ |
| Machining allowance | a few mm per face |
| Layer time window | tens of seconds to a few minutes, set by thermal calibration |

### Pre-Flight Checklist

- Material dried and conditioned according to its specification, since moisture causes flow instability.
- Extruder displacement, bead geometry and flow synchronization calibrated.
- Bed or work-object frame mapped and Z compensation loaded.
- Reachability, collision and singularity simulation passed for every layer.
- Layer-time distribution reviewed and island ordering checked.
- Seam locations and start/stop count reviewed.
- Shrink compensation and machining allowance applied.
- Monitoring (thermal camera, layer scanner, melt pressure logging) armed.
- Controller dialect, units and extruder commands verified with a dry run.

**Conclusion**

Toolpath planning for large parts balances four coupled models: bead geometry and flow, extruder lag, thermal history and machine kinematics. Planning decisions such as slicing strategy, path pattern, seam placement and layer scheduling directly determine whether a part holds dimension, bonds well between layers and completes without machine faults. Calibrated parameters, simulation and closed-loop correction convert the plan into a reliable build.

**Related Topics**

- Pellet extruder design and melt-pressure control
- Bead width and layer height calibration methods
- Non-planar and multi-axis slicing algorithms
- Robot kinematics, singularity avoidance and redundancy resolution
- Thermal modeling of interlayer bonding and residual stress
- Fiber orientation and anisotropy in filled pellet materials
- In-process monitoring and closed-loop height control
- Hybrid additive-subtractive workflows and machining allowances
- Large-scale tooling, mold and formwork applications
- Part segmentation, joint design and bonding strategies