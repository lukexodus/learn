## Multi-Function and Multi-Part Tool Design


### Scope and Definitions

An **end-effector** is the device mounted at a robot's mechanical interface (the flange, commonly standardized by ISO 9409-1) that interacts with a workpiece or the environment. The **Tool Center Point (TCP)** is the coordinate frame at the tool's working point, defined relative to the flange. The robot controller uses it to position and orient the tool.

Two related design problems are covered here:

- **Multi-function tool design:** one tool body performs more than one distinct function. Examples are gripping plus deburring, gripping plus screwdriving, vacuum plus finger gripping, or gripping plus inspection with a camera or probe.
- **Multi-part tool design:** one tool handles more than one workpiece per cycle (double grippers, gang grippers, multi-zone vacuum plates), or one tool is built from several interchangeable modules (modular tooling, quick-change fingers, tool-changer systems).

**Key Points**

- Multi-function and multi-part tools trade **mass, complexity and cost** for **cycle time, floor space and fewer tool changes**.
- Every extra function or station adds mass, a moment arm, a utility line and a calibration burden. Budget these from the start.
- Each function needs its own **TCP**, **mass properties**, **I/O map** and **interlock rules**.
- Interference between functions (swept volumes, contamination, heat, EMI) is the dominant source of late design failures.
- The tool's total payload and center-of-mass offset must stay within the robot's published load diagram. Limits vary by vendor and robot model.
- Modularity (standard flanges, dowel-located interfaces, quick-change jaws) shortens changeover and maintenance but adds interface stack-up error.

### Architecture Taxonomy

| Architecture | Description | Typical applications | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Double (dual) gripper | Two independent grip stations on one flange, often on a swivel or fixed side by side | Machine tending, press loading, injection-molding take-out | Removes the "empty-hand" swap trip; very short machine idle time | Higher mass; both stations must clear the machine envelope |
| Gang (multi-pick) gripper | Three or more identical stations at a fixed pitch | Tray loading, packaging, palletizing of small parts | Throughput scales with part count per move | Fixed pitch must match source and destination; tolerance accumulates |
| Variable-pitch gripper | Gang gripper whose station spacing changes through a lead screw, rack and pinion, or scissor (pantograph) linkage | Bottle or part transfer between conveyors and trays with different pitches | One tool serves several layouts | More moving parts; pitch repeatability and wear matter |
| Combination (grip plus process) tool | Gripper and a process unit (spindle, dispenser, nutrunner, welding torch, laser) in one body | Pick-and-deburr, pick-and-dispense, load-and-fasten | Fewer transfers and re-fixturing; part stays held during processing | Contamination, heat and vibration reach the gripper; complex utilities |
| Hybrid grip (vacuum plus fingers) | Suction zones and mechanical fingers on one frame | Mixed-SKU logistics, sheet-metal handling with edge support | Handles varied geometries and surfaces | Two pneumatic circuits; sequencing needed |
| Turret (revolver) tool | Indexing head carrying several tools, rotated to the active position | Screwdriving with several bit sizes, multi-tool dispensing | Fast function change without a changer | Fixed set of tools; bearing and indexing accuracy limit the TCP |
| Tool-changer modular system | Master plate on the robot, tool plates carrying separate end-effectors | Flexible cells with many dissimilar tasks | Unlimited function set; each tool optimized separately | Changer mass and compliance; changeover time; storage rack needed |
| Universal or adaptive gripper | Soft, granular-jamming or underactuated gripper | Highly variable part shapes | Few mechanical changes | Lower precision and holding force; limited to certain part classes |

**(svg_diagram) Reference architecture for a modular multi-function end-effector**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Multi-Function End-Effector Architecture (svg_diagram)</title>
<rect width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Multi-Function End-Effector Architecture (svg_diagram)</text>
<rect x="250" y="45" width="260" height="40" rx="4" fill="#e8f0fe" stroke="#333333" />
<text x="380" y="70" text-anchor="middle" fill="#111111">Robot flange (ISO 9409-1)</text>
<rect x="250" y="105" width="260" height="40" rx="4" fill="#e8f0fe" stroke="#333333" />
<text x="380" y="130" text-anchor="middle" fill="#111111">Tool changer / utility pass-through</text>
<rect x="220" y="165" width="320" height="50" rx="4" fill="#fff4e5" stroke="#333333" />
<text x="380" y="187" text-anchor="middle" fill="#111111">Tool body: valve manifold, IO-Link hub,</text>
<text x="380" y="204" text-anchor="middle" fill="#111111">cable and hose management, collision sensor</text>
<rect x="580" y="105" width="160" height="110" rx="4" fill="#f3f3f3" stroke="#333333" stroke-dasharray="5,4" />
<text x="660" y="130" text-anchor="middle" fill="#111111">Utilities</text>
<text x="660" y="152" text-anchor="middle" fill="#111111">Compressed air</text>
<text x="660" y="170" text-anchor="middle" fill="#111111">24 V DC power</text>
<text x="660" y="188" text-anchor="middle" fill="#111111">Fieldbus / IO-Link</text>
<line x1="380" y1="85" x2="380" y2="105" stroke="#333333" marker-end="url(#arr)" />
<line x1="380" y1="145" x2="380" y2="165" stroke="#333333" marker-end="url(#arr)" />
<line x1="580" y1="190" x2="540" y2="190" stroke="#333333" marker-end="url(#arr)" />
<line x1="260" y1="215" x2="130" y2="270" stroke="#333333" marker-end="url(#arr)" />
<line x1="380" y1="215" x2="380" y2="270" stroke="#333333" marker-end="url(#arr)" />
<line x1="500" y1="215" x2="630" y2="270" stroke="#333333" marker-end="url(#arr)" />
<rect x="40" y="270" width="180" height="80" rx="4" fill="#e6f4ea" stroke="#333333" />
<text x="130" y="295" text-anchor="middle" font-weight="bold" fill="#111111">Gripper module</text>
<text x="130" y="315" text-anchor="middle" fill="#111111">TCP-A: grip point</text>
<text x="130" y="333" text-anchor="middle" fill="#111111">part-present sensor</text>
<rect x="290" y="270" width="180" height="80" rx="4" fill="#e6f4ea" stroke="#333333" />
<text x="380" y="295" text-anchor="middle" font-weight="bold" fill="#111111">Process module</text>
<text x="380" y="315" text-anchor="middle" fill="#111111">TCP-B: spindle / dispenser tip</text>
<text x="380" y="333" text-anchor="middle" fill="#111111">compliance mount</text>
<rect x="540" y="270" width="180" height="80" rx="4" fill="#e6f4ea" stroke="#333333" />
<text x="630" y="295" text-anchor="middle" font-weight="bold" fill="#111111">Sensing module</text>
<text x="630" y="315" text-anchor="middle" fill="#111111">TCP-C: camera / probe frame</text>
<text x="630" y="333" text-anchor="middle" fill="#111111">force-torque or proximity</text>
<text x="380" y="385" text-anchor="middle" font-style="italic" fill="#333333">Each module carries its own TCP frame, mass data, I/O map and interlock rules</text>
</svg>

### Requirements Engineering and Concept Selection

Start from the process and the part family, not from the hardware.

1. **Part family definition:** mass range, dimensions, material, surface finish, tolerances, fragility, and orientation at pickup and release.
2. **Process definition:** sequence of grip, process and release events; allowable process forces; dwell times.
3. **Cell constraints:** robot model and payload, reach, machine door or opening size, fixture clearances, available utilities, and cycle-time target.
4. **Environment:** chips, coolant, spatter, dust, washdown, explosion-protection zones, and temperature.
5. **Lifecycle:** target cycle life, maintenance interval, changeover frequency, and operator skill.

Concept selection typically uses a weighted decision matrix. For weights $w_i$ with $\sum_i w_i = 1$ and a score $s_{ij}$ of concept $j$ against criterion $i$:

$$S_j = \sum_{i} w_i \, s_{ij}$$

Criteria usually include cycle-time gain, tool mass, reliability, changeover time, cost, and risk of function interference. Score each concept on all criteria, then perform a sensitivity check by varying the weights to see whether the ranking changes.

**Multi-function versus tool changer** is the most common architectural decision.

| Factor | Favors integrated multi-function tool | Favors tool changer |
| --- | --- | --- |
| Function sequence | Functions alternate within one part cycle | Functions are used in separate phases |
| Cycle-time sensitivity | Very high; every swap second counts | Moderate; swap time is amortized |
| Payload margin | Little spare payload | Ample payload for changer plus tool |
| Function count | Two or three | Many, or growing over time |
| Utility complexity | Shared utilities possible | Each tool has distinct utilities |

### Mass, Inertia, and Wrist Loading

Robot manufacturers publish a **load diagram** that limits permissible payload as a function of center-of-gravity (COG) offset from the flange. The permitted moment and inertia values vary by robot model and axis. Always use the manufacturer's data for the specific model.

**Total mass** includes the tool and the maximum workpieces carried in the worst case:

$$m_{tot} = m_{tool} + \sum_{k} m_{part,k}$$

**Combined center of gravity** (position vectors measured from the flange origin):

$$\mathbf{r}_{cg} = \frac{\sum_i m_i \mathbf{r}_i}{\sum_i m_i}$$

**Mass moment of inertia about the flange axis** using the parallel-axis theorem, where $I_{i}$ is the body's own inertia about its center of mass and $d_i$ is the perpendicular distance from the axis:

$$I_{tot} = \sum_i \left( I_i + m_i d_i^2 \right)$$

**Conservative wrist moment estimate** for peak acceleration $a_{max}$ and peak angular acceleration $\alpha_{max}$, with $d_{cg}$ the COG distance from the wrist axis:

$$M_{max} \approx m_{tot}\,(g + a_{max})\,d_{cg} + I_{tot}\,\alpha_{max}$$

This sums the worst-case contributions and is deliberately conservative.

**Design rules for mass control**

- Place heavy components (valve manifolds, rotary actuators, spindle motors) close to the flange.
- Use symmetric station layouts so the COG stays near the flange axis when stations carry similar loads.
- Remove material from non-critical brackets (pockets, ribs) and verify stiffness with FEA.
- Treat cable and hose dress packs as moving mass and as a stiffness disturbance.
- Re-run the load check whenever a function or module is added.

### Multi-Part Handling Design

#### Double (dual) grippers

A double gripper has two independent grip stations. It removes the "empty-hand swap" in load/unload operations: one station removes the finished part while the other, already holding a raw part, inserts it. Two common layouts:

- **Swivel type:** a rotary actuator turns the stations about an axis through the midpoint (often parallel to the approach direction), exchanging positions in a half-turn.
- **Side-by-side (shuttle) type:** stations at a fixed pitch. The robot shifts laterally by one pitch to exchange them.

**(svg_diagram) Swivel double gripper station swap, top view**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 320" width="560" height="320" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Swivel Double Gripper Station Swap (svg_diagram)</title>
<rect width="560" height="320" fill="#ffffff" />
<text x="280" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Swivel Double Gripper Station Swap (svg_diagram)</text>
<circle cx="280" cy="170" r="100" fill="none" stroke="#999999" stroke-dasharray="4,4" />
<path d="M 180 170 A 100 100 0 0 1 380 170" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<path d="M 380 170 A 100 100 0 0 1 180 170" fill="none" stroke="#999999" stroke-width="2" marker-end="url(#arr2)" />
<circle cx="280" cy="170" r="6" fill="#333333" />
<text x="280" y="196" text-anchor="middle" fill="#111111">swivel axis</text>
<circle cx="180" cy="170" r="30" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="180" y="175" text-anchor="middle" font-weight="bold" fill="#111111">A</text>
<circle cx="380" cy="170" r="30" fill="#fff4e5" stroke="#333333" stroke-width="2" />
<text x="380" y="175" text-anchor="middle" font-weight="bold" fill="#111111">B</text>
<text x="180" y="225" text-anchor="middle" fill="#111111">Station A: empty,</text>
<text x="180" y="242" text-anchor="middle" fill="#111111">picks finished part</text>
<text x="380" y="225" text-anchor="middle" fill="#111111">Station B: holds</text>
<text x="380" y="242" text-anchor="middle" fill="#111111">raw part</text>
<line x1="180" y1="285" x2="380" y2="285" stroke="#333333" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<text x="280" y="304" text-anchor="middle" fill="#111111">station pitch = 2r</text>
<text x="280" y="62" text-anchor="middle" fill="#111111">180 degree swivel after retract</text>
</svg>

The swivel axis is at the midpoint of the two stations, so a 180° rotation places Station B exactly where Station A was. Retract along the approach axis before swiveling to clear the machine envelope.

#### Gang and variable-pitch grippers

For $n$ stations at pitch $p$, the effective per-part transfer time falls roughly as $t_{part} \approx t_{transfer}/n$, but only if every station can grip and release reliably. Design considerations:

- **Pitch matching:** tool pitch must equal source and destination pitch, or variable-pitch mechanisms must bridge the difference.
- **Pitch tolerance accumulation:** the position error at the $n$-th station accumulates. With per-station position tolerance $\delta_i$:

$$\epsilon_{wc} = \sum_{i=1}^{n} \delta_i \qquad \epsilon_{rss} = \sqrt{\sum_{i=1}^{n} \delta_i^2}$$

Use the worst-case sum for safety-critical fits and the root-sum-square value for statistical estimates. The compliance range of each station must cover the stack-up plus the part-location tolerance.

- **Independent versus common actuation:** a common actuator is lighter and cheaper but cannot detect a missing part on a single station. Independent actuators with per-station part-present sensing allow partial picks and fault isolation.
- **Pitch change mechanisms:** lead screw (accurate, slower), rack and pinion (fast, backlash), scissor linkage (compact, accumulated joint play), and servo-driven carriages (programmable, heaviest).

#### Multi-zone vacuum tools

For suction-based multi-part pickup, split the cup array into zones with individual valves or ejectors. A zone that fails to seal can then be isolated without losing the vacuum on the remaining zones. For a horizontal lift with $n$ cups of effective area $A_{cup}$, vacuum differential $\Delta p$, and safety factor $S$, the holding force is:

$$F_h = \frac{\Delta p \, A_{cup} \, n}{S}$$

For vertical (shear-loaded) holds, the usable force depends on the friction coefficient $\mu$ between cup and workpiece. Use the vendor's recommended safety factors, which are typically higher for shear loads.

#### Grip force for friction-held parts

For a part of mass $m$ held by friction through $n$ contact surfaces with friction coefficient $\mu$, under peak acceleration $a$ and safety factor $S$, the required force per contact surface is:

$$F_g = \frac{m \,(g + a)\, S}{\mu \, n}$$

This assumes flat jaws and a worst-case acceleration direction. V-shaped or form-fitting jaws change the effective friction. Gripper force ratings also derate with finger length and overhang, so consult the gripper manufacturer's data.

#### Cycle-time model for load/unload swaps

Define the machine-idle window as the time from the finished part leaving the chuck until the raw part is clamped. With a single gripper:

$$t_{idle}^{single} = t_{exit} + t_{place} + t_{pick} + t_{enter} + t_{clamp}$$

With a swivel double gripper:

$$t_{idle}^{double} = t_{retract} + t_{swivel} + t_{insert} + t_{clamp}$$

The place and pick operations for the double gripper happen while the machine is cutting, which removes them from the idle window.

### Multi-Function Integration Design

#### Integration patterns

| Pattern | Description | Advantages | Risks |
| --- | --- | --- | --- |
| Side by side | Functions mounted in parallel on a common plate, each with its own TCP | Simple; independent modules; easy service | Wide envelope; tilting the tool to use one function may bring another into collision |
| Coaxial or nested | One function inside another (for example a screwdriver bit inside a vacuum nose) | Compact; single approach vector | Tight tolerances; contamination between functions |
| Deployable | A function extends or pivots into position (cylinder, pivot arm, linear slide) | Stowed function stays out of the way | More actuators and sensors; stowed-state verification needed |
| Turret | Indexing head selects the active function | Fast function change; one approach direction | Indexing repeatability sets TCP accuracy; limited function count |
| Hot-swap modules | Quick-change interface for sub-modules on a common frame | Flexible; service friendly | Interface stack-up; extra mass for interface hardware |

#### Interference and clearance analysis

- Compute the **swept volume** of every function, including stroke, rotation and cable motion.
- Define **keep-out zones** per function: where the tool must not enter while another function is active.
- Check clearance along the actual **approach vectors** with CAD collision checking or a simulation package (RoboDK, Process Simulate and Visual Components are examples).
- Verify clearances in the **worst-case tolerance condition** and with worn or extended components.

#### Function isolation

- **Contamination:** chips, coolant, adhesive and dust can foul gripper sliding surfaces and sensor optics. Use covers, wipers, positive-pressure air purge, and separate sealed compartments for sensors.
- **Thermal:** welding spatter and hot workpieces damage seals, pads and plastic parts. Use heat shields, thermal breaks, and high-temperature jaw materials.
- **Vibration:** spindles and nutrunners transmit vibration into sensors and the gripper. Use compliant or damped mounts and verify gripper retention under process vibration.
- **Electromagnetic:** servo drives, welding currents and magnetic grippers can disturb sensors and signal lines. Use shielded cables and keep signal and power routing separated.

#### Utility routing

- **Pneumatics:** mount valves and manifolds on the tool to shorten tube volume and speed response. Provide separate regulated supplies where functions need different pressures.
- **Electrical and data:** use a fieldbus or IO-Link hub on the tool to cut the wire count between the tool and the robot. A tool changer should include enough pass-through contacts for all signals plus spares.
- **Rotating parts:** if a function rotates continuously, use rotary unions or slip rings rated for the media and speed. Otherwise plan limited-rotation cable service loops.
- **Dress pack:** route cables and hoses with controlled bend radii. Allow slack for every wrist rotation and test through the full robot motion range.

#### Compliance and collision protection

- A **remote center compliance (RCC)** or floating mount helps insertion and deburring tasks tolerate positional error.
- A **breakaway or collision-protection device** between the flange and the tool limits damage during crashes. It adds length and compliance, which shifts the TCP and must be included in calibration.
- Compliance on a process module (for example a deburring spindle) should have a defined, repeatable home position so the TCP remains well defined when no contact force is applied.

### Mechanical Design Details

**Stiffness.** For a cantilevered finger or arm of length $L$ under tip load $F$, elastic modulus $E$ and area moment of inertia $I$, the tip deflection is:

$$\delta = \frac{F L^3}{3 E I}$$

Keep deflection well below the positioning tolerance. Also keep the tool's lowest natural frequency, $f_n = \frac{1}{2\pi}\sqrt{k/m}$ (with $k$ the effective stiffness and $m$ the effective mass), well above the frequencies excited by robot motion and process forces. A margin of several times is a common rule of thumb [Inference: the exact ratio depends on the robot's motion profile and the process].

**Material choices**

| Material | Approx. elastic modulus | Approx. density | Notes |
| --- | --- | --- | --- |
| Aluminum 6061-T6 | 69 GPa | 2700 kg/m³ | Common for plates and brackets; good machinability |
| Aluminum 7075-T6 | 72 GPa | 2810 kg/m³ | Higher strength; used for highly loaded parts |
| Stainless steel | about 193 to 200 GPa | about 7800 to 8000 kg/m³ | Washdown and food environments; heavier |
| Titanium Ti-6Al-4V | about 114 GPa | 4430 kg/m³ | High strength-to-weight; costly |
| Carbon-fiber composite | layup-dependent, often 70 to 150 GPa along fibers | 1500 to 1600 kg/m³ | High stiffness-to-weight for long booms; anisotropic; joint design matters |
| PA12 (laser sintered) | about 1.6 to 1.8 GPa | about 1000 kg/m³ | Low-cost custom fingers and covers; limited stiffness and temperature |

Values are typical figures. Check the supplier's datasheet for your specific grade or process.

**Location and repeatability**

- Use **dowel pins** and precision-ground reference surfaces for module interfaces. Avoid relying on bolt clearance for location.
- Use **kinematic or semi-kinematic location** (for example a 3-2-1 constraint scheme) when a module must be removed and reinstalled repeatably.
- Provide **quick-change jaws** with positive location for part-family changeover, and mark or key them to prevent installation errors.

**Manufacturing and cost**

- Machine plates from stress-relieved stock for stability.
- Use additive manufacturing for custom fingers and covers where stiffness permits, with metal inserts at wear points.
- Standardize fasteners and interface patterns across modules to reduce spare-part variety.

### TCP Management, Kinematics and Calibration

A multi-function tool has one TCP per function, each defined as a homogeneous transform from the flange frame. The pose of function $k$'s TCP in the robot base frame is:

$${}^{B}T_{TCP_k} = {}^{B}T_{F}(\mathbf{q}) \; {}^{F}T_{TCP_k}$$

where ${}^{B}T_{F}(\mathbf{q})$ is the flange pose from the robot's forward kinematics at joint configuration $\mathbf{q}$, and ${}^{F}T_{TCP_k}$ is the fixed transform from flange to TCP $k$. For a swivel double gripper, ${}^{F}T_{TCP}$ also depends on the swivel angle $\theta$.

**Calibration methods**

- **Multi-point TCP calibration:** touch the same fixed point from several orientations (typically four to six) so the controller can solve for the offset.
- **Touch probe or reference sphere:** measure the tool tip against a known fixture.
- **Vision-based calibration:** locate the tool tip in a camera image and solve the transform from known robot motions.
- **Laser tracker or external metrology:** highest accuracy; used when sub-millimeter TCP accuracy matters.

Re-calibrate after a collision, a module replacement, or a finger change.

**Error stack-up.** The TCP position uncertainty combines robot repeatability, changer or module repeatability, component tolerances, thermal growth, and wear. For independent random contributions $\sigma_i$:

$$\sigma_{TCP} = \sqrt{\sum_i \sigma_i^2}$$

Use worst-case summation where fits are critical. Repeatability figures for robots (often measured per ISO 9283) and for tool changers are vendor-specific.

**Example: TCP and interlock abstraction in Python**

The following sketch models station TCPs for a swivel double gripper and a multi-function tool with interlock rules. It is an illustrative design model, not production controller code. Real implementations run in the robot controller or PLC, and behavior and APIs vary by vendor.

```python
import numpy as np
from dataclasses import dataclass, field


def rot_z(theta: float) -> np.ndarray:
    c, s = np.cos(theta), np.sin(theta)
    T = np.eye(4)
    T[:2, :2] = [[c, -s], [s, c]]
    return T


def trans(x: float, y: float, z: float) -> np.ndarray:
    T = np.eye(4)
    T[:3, 3] = [x, y, z]
    return T


class SwivelDoubleGripper:
    """Station TCPs for a double gripper whose swivel axis is the flange Z axis.
    r: station radius from the swivel axis [m]; z: TCP distance from the flange [m]."""

    def __init__(self, r: float = 0.07, z: float = 0.25):
        self.r, self.z = r, z

    def tcp(self, station: str, swivel_angle: float) -> np.ndarray:
        sign = 1.0 if station == "A" else -1.0
        return rot_z(swivel_angle) @ trans(sign * self.r, 0.0, self.z)


tool = SwivelDoubleGripper()
print(np.round(tool.tcp("A", 0.0)[:3, 3], 4))      # approx. [0.07, 0.0, 0.25]
print(np.round(tool.tcp("B", np.pi)[:3, 3], 4))    # B lands where A was (approx. [0.07, 0.0, 0.25])


@dataclass
class ToolFunction:
    name: str
    T_flange_tcp: np.ndarray
    requires: set = field(default_factory=set)   # states that must be true
    forbids: set = field(default_factory=set)    # states that must be false


class MultiFunctionTool:
    def __init__(self, functions):
        self.functions = {f.name: f for f in functions}
        self.state: set[str] = set()   # e.g. {"gripper.closed", "part.present"}
        self.active: str | None = None

    def can_activate(self, name: str) -> bool:
        f = self.functions[name]
        return f.requires <= self.state and not (f.forbids & self.state)

    def activate(self, name: str) -> None:
        if not self.can_activate(name):
            raise RuntimeError(
                f"Interlock: cannot activate '{name}' with state {sorted(self.state)}"
            )
        self.active = name

    def tcp_in_base(self, T_base_flange: np.ndarray) -> np.ndarray:
        if self.active is None:
            raise RuntimeError("No active function")
        return T_base_flange @ self.functions[self.active].T_flange_tcp


pick_deburr = MultiFunctionTool([
    ToolFunction("grip", trans(0.0, 0.0, 0.210)),
    ToolFunction(
        "deburr", trans(0.095, 0.0, 0.265),
        requires={"gripper.closed", "part.present"},
        forbids={"spindle.fault"},
    ),
])

pick_deburr.state |= {"gripper.closed", "part.present"}
pick_deburr.activate("deburr")   # allowed: part is held and no fault is present
```

**Example: tool configuration file (YAML)**

```yaml
tool:
  name: pick_deburr_v1
  flange: ISO_9409-1-50-4-M6
  functions:
    grip:
      tcp_xyz_m: [0.000, 0.000, 0.210]
      tcp_rpy_rad: [0.0, 0.0, 0.0]
      mass_kg: 1.6
      io:
        close: DO1
        open: DO2
        closed_feedback: DI1
        open_feedback: DI2
        part_present: DI3
    deburr:
      tcp_xyz_m: [0.095, 0.000, 0.265]
      tcp_rpy_rad: [0.0, 0.0, 0.0]
      mass_kg: 2.4
      requires: [gripper.closed, part.present]
      forbids: [spindle.fault]
      io:
        spindle_enable: DO5
        spindle_fault: DI6
```

### Control, Sensing and Safety

#### Sequencing

Treat the tool as a state machine with explicit states, transition conditions, timeouts and fault exits. The following flow shows a swivel double gripper cycle for machine loading and unloading.

```mermaid
flowchart TD
    A["Start: Station B holds raw part, Station A empty"] --> B["Move to pre-approach pose at machine"]
    B --> C{"Machine cycle complete and door interlock released?"}
    C -- "No" --> W["Wait, raise timeout alarm if exceeded"]
    W --> C
    C -- "Yes" --> D["Insert Station A to chuck TCP"]
    D --> E["Close Station A and unclamp chuck"]
    E --> F{"Part-present sensor on A true?"}
    F -- "No" --> X["Fault: regrip or abort cycle"]
    F -- "Yes" --> G["Retract along tool Z to swivel clearance"]
    G --> H["Swivel 180 degrees"]
    H --> I["Insert Station B with raw part to chuck TCP"]
    I --> J["Clamp chuck and open Station B"]
    J --> K["Retract and release machine start"]
    K --> L["Place finished part at outfeed and pick next raw part"]
    L --> A
```

#### Sensing

- **Gripper position or open/closed feedback** per station (magnetic reed, inductive, or analog position).
- **Part-present sensing** per station, so a missed pick on one station is detected independently.
- **Vacuum pressure switches or analog sensors** per suction zone.
- **Function-active and fault signals** from process modules (spindle fault, dispenser empty, nutrunner torque result).
- **Collision or overload detection** on the tool mount.
- **Optional force-torque or vision sensing** for compliant insertion and quality checks.

#### Interlock logic examples

| Condition | Action |
| --- | --- |
| Process function requested but part-present sensor false | Inhibit process start; raise fault |
| Gripper not confirmed closed | Inhibit robot motion above a reduced speed or inhibit process start |
| Swivel requested while the tool is inside the machine envelope | Inhibit swivel until retract position is confirmed |
| Air pressure below threshold | Hold position, alarm, and stop the process function |
| Tool changer lock not confirmed | Inhibit robot motion and any tool-actuated function |

#### Safety considerations

- Choose gripper types and circuits that **retain the workpiece on loss of pressure or power** (spring-assisted, mechanical locking, or check valves on pneumatic lines). Verify by test.
- Apply the machinery and robot safety standards relevant to the installation, for example ISO 10218-1 and ISO 10218-2 for industrial robots and cells, ISO 13849-1 for safety-related control system performance, and ISO 4414 for pneumatic systems. ISO 14539 covers vocabulary and characteristics for grasp-type grippers, and ISO 11593 covers automatic end-effector exchange systems.
- For collaborative applications, tool geometry (sharp edges, protruding modules, pinch points between stations) and mass matter in the risk assessment. ISO/TS 15066 has historically covered collaborative operation, and the revised ISO 10218 editions published in 2025 incorporate collaborative requirements [Unverified: confirm the edition and clause applicable in your jurisdiction].
- Include **protective covers** over pinch points between moving stations and modules, and guard sharp process tools when they are not active.
- For explosive atmospheres or food and pharmaceutical settings, additional standards (such as ATEX or hygienic-design requirements) apply.

### Applied Design Cases

**Example: Double Gripper for CNC Machine Tending**

*Given (illustrative values):*

- Raw blank: aluminum cylinder, 80 mm diameter, 1.2 kg. Finished part: 1.0 kg.
- Components: two parallel grippers at 0.9 kg each, base plate 0.8 kg, rotary swivel unit 1.1 kg.
- Station radius $r = 0.07$ m (pitch 0.14 m). Peak acceleration $a = 5$ m/s², $g = 9.81$ m/s².
- Friction coefficient $\mu = 0.3$ (jaw pads on aluminum), two contact surfaces, safety factor $S = 2$.
- Component positions along the flange Z axis: swivel unit 0.06 m, base plate 0.12 m, grippers 0.19 m, parts 0.25 m.

*Step 1: Total mass (worst case, both stations carry blanks).*

$$m_{tool} = 0.9 \times 2 + 0.8 + 1.1 = 3.7 \text{ kg}$$



$$m_{tot} = 3.7 + 2 \times 1.2 = 6.1 \text{ kg}$$

*Step 2: Center of gravity along the flange Z axis.*

$$z_{cg} = \frac{1.1(0.06) + 0.8(0.12) + 1.8(0.19) + 2.4(0.25)}{6.1} = \frac{1.104}{6.1} \approx 0.181 \text{ m}$$

With one raw blank (1.2 kg) and one finished part (1.0 kg), the lateral COG offset is $(1.2 - 1.0)(0.07)/5.9 \approx 2.4$ mm, which is small enough to neglect for this check.

*Step 3: Wrist moment.* With the flange axis horizontal (worst case for gravity):

$$M_{static} = m_{tot}\, g\, z_{cg} = 6.1 \times 9.81 \times 0.181 \approx 10.8 \text{ N·m}$$

With dynamic loading:

$$M_{dyn} = m_{tot}\,(g + a)\, z_{cg} = 6.1 \times 14.81 \times 0.181 \approx 16.4 \text{ N·m}$$

The inertia about the flange Z axis is estimated at $I_z \approx 0.03$ kg·m² (from CAD in practice). For $\alpha_{max} = 20$ rad/s², the inertial term is $I_z \alpha_{max} \approx 0.6$ N·m. The conservative total is therefore about 17.0 N·m. Compare this against the manufacturer's permissible wrist moment for the chosen robot. For illustration, if that limit is 25 N·m, utilization is about 68%.

*Step 4: Grip force per jaw.*

$$F_g = \frac{m (g + a) S}{\mu n} = \frac{1.2 \times 14.81 \times 2}{0.3 \times 2} \approx 59.2 \text{ N}$$

Select a gripper whose rated force at the available pressure and actual finger length exceeds this value, using the vendor's derating curves.

*Step 5: Swivel actuator sizing.* For a 180° swap ($\theta = \pi$ rad) in $t = 0.5$ s with a symmetric triangular velocity profile:

$$\alpha = \frac{4\theta}{t^2} = \frac{4\pi}{0.25} \approx 50.3 \text{ rad/s}^2$$



$$T = I \alpha \approx 0.027 \times 50.3 \approx 1.36 \text{ N·m}$$

Apply a margin of about 2 for friction and uncertainty, giving a required torque of roughly 2.7 N·m. Peak angular velocity is $\omega = \alpha t / 2 \approx 12.6$ rad/s, so the kinetic energy to absorb at end of travel is:

$$E = \tfrac{1}{2} I \omega^2 \approx 2.1 \text{ J}$$

Check this against the rotary actuator's permissible kinetic energy and cushioning capacity.

*Step 6: Cycle-time effect (illustrative timings).*

| Timing element | Single gripper | Double gripper |
| --- | --- | --- |
| Exit or retract | 1.2 s | 0.3 s |
| Place finished part | 1.5 s | outside idle window |
| Pick raw part | 1.5 s | outside idle window |
| Enter or insert | 1.2 s | 0.3 s |
| Swivel | not applicable | 0.5 s |
| Clamp | 0.4 s | 0.4 s |
| **Machine-idle window** | **5.8 s** | **1.5 s** |

With a 45 s machining time, the cycle becomes 50.8 s for the single gripper and 46.5 s for the double gripper.

**Output**

- Tool mass: 3.7 kg; loaded mass up to 6.1 kg.
- Conservative wrist moment: about 17 N·m.
- Grip force: about 59 N per jaw (before gripper derating).
- Swivel torque: about 2.7 N·m with margin.
- Throughput: about 70.9 parts/h (single) versus 77.4 parts/h (double), an increase of roughly 9%.

These numbers use assumed values. Validate against the actual robot load diagram, gripper data sheets and measured cycle times.

**Example: Multi-Function Pick-and-Deburr Tool**

*Concept:* a robot picks a cast part from a tray, holds it against a compliant deburring spindle, runs a cleaning path, then places the part in a gauge station.

*Design decisions:*

- **Pattern:** side-by-side modules. The gripper sits on the tool's main axis, and the deburring spindle sits offset on a floating (compliant) mount so contact force is limited.
- **Part hold:** the part is held by the gripper during deburring, so the part itself, not the tool, is moved along the spindle. This keeps the spindle stationary relative to the tool body and simplifies the force path.
- **Contamination control:** a cover and wiper protect the gripper guides from chips. The part-present sensor is mounted with a shielded optical path and a purge-air nozzle.
- **Utilities:** pneumatic valves for the gripper and compliant mount on a tool-mounted manifold; spindle power and fault signal through a dedicated connector; all signals through an IO-Link hub.
- **TCPs:** TCP-A (part center in the gripper) is used for pick and place. TCP-B (spindle tool tip) is used for the deburring path. The robot controller stores both, and the program selects the active tool frame before each motion.
- **Interlocks:** spindle enable requires gripper closed, part present and no spindle fault. Gripper release is inhibited while the spindle is rotating.
- **Validation:** measure TCP-B repeatability after changing the deburring cutter, and verify that the compliant mount returns to its home position within tolerance when unloaded.

### Failure Modes and Mitigations

| Failure mode | Likely cause | Mitigation |
| --- | --- | --- |
| Part drop during transport | Loss of air or power, insufficient grip force, finger wear | Spring-assisted or locking grippers; grip force margin; part-present monitoring; scheduled pad inspection |
| Cross-contamination between functions | Chips, coolant, adhesive reaching gripper or sensors | Covers, wipers, purge air, sealed sensor compartments |
| Function interference or collision | Insufficient clearance when a function is tilted or extended | Swept-volume analysis; deployable functions with stowed-state sensors; simulation with tolerances |
| TCP drift or error | Module loosened, finger wear, thermal growth, collision | Dowel-located interfaces; torque-marked fasteners; recalibration after crashes and changes; thermal compensation if needed |
| Cable or hose snag or fatigue | Insufficient slack, tight bend radius | Dress pack routing; test through full motion range; use rated flexible cables |
| Wrist overload | Added mass or COG offset after modification | Re-run load check on any change; mass budget tracking |
| Tool changer coupling fault | Debris, worn locking elements, loss of lock pressure | Lock confirmation sensors; cleaning routine; fail-safe lock design; inspection schedule |
| Signal errors or nuisance trips | EMI, loose connectors | Shielded cables; connector retention; diagnostic logging |
| Pitch mismatch on gang gripper | Tolerance accumulation, wear in pitch mechanism | Compliance in each station; pitch verification; wear monitoring |

### Validation, Testing and Maintenance

**Design verification**

- **Static and modal FEA** on frames and fingers to check stress, deflection and natural frequency.
- **Kinematic and collision simulation** with the real robot model, cell geometry and tolerance extremes.
- **Load diagram check** with the final CAD mass properties, including worst-case workpieces and utilities.

**Prototype testing**

- **Payload and drop tests:** hold the part under peak accelerations and with induced pressure loss.
- **Repeatability tests:** measure TCP repeatability for each function and after module removal and reinstallation.
- **Cycle life tests:** run representative cycles to the target cycle count while logging faults and wear.
- **Environmental tests:** exposure to coolant, chips, heat or washdown as appropriate.
- **Safety function tests:** verify interlocks, loss-of-power behavior and emergency-stop response.

**Maintenance planning**

- Define inspection intervals for jaw pads, seals, suction cups, locking elements and cables.
- Provide spare modules and wear parts, and label them with the same identifiers as in the drawings.
- Keep a calibration record (TCP values, date, method) with the tool's serial number.
- Document changeover procedures with torque values and verification steps.

### Design Checklist

1. Part family, process and cell constraints documented.
2. Concept comparison done (integrated tool, multi-station tool, tool changer) with weighted criteria.
3. Mass, COG and moment checked against the robot's load diagram for worst-case loading.
4. Grip or hold forces calculated with safety factors and vendor derating.
5. Swept volumes and keep-out zones verified, including tolerance extremes.
6. Utilities routed with bend radii, service loops, and sufficient spare signals and ports.
7. Each function has a defined TCP, mass data, I/O map and interlock rules.
8. Calibration method and re-calibration triggers defined.
9. Fail-safe behavior verified for loss of air, power and communication.
10. Maintenance, changeover and spares plan written.

**Conclusion**

Multi-function and multi-part tools give strong gains in cycle time and cell utilization when they are designed around the process and the robot's real load limits. The main design disciplines are mass and moment budgeting, function isolation, per-function TCP management, interlocked control, and verification of the full tolerance stack. Integrated tools reward careful interference analysis and sensing, while modular or changer-based tools reward careful interface standardization. In both cases the quality of the TCP definition and calibration determines how well the tool performs in production.

**Related Topics**

- Tool changer selection and interface standards (ISO 9409-1, ISO 11593)
- Gripper force and finger design for form-fit and friction-fit grasps
- Vacuum gripper design and multi-zone suction control
- Compliance devices (RCC, floating mounts) and collision protection
- TCP calibration methods and robot accuracy compensation
- Utility routing and dress pack design for robot end-effectors
- IO-Link and fieldbus integration for end-of-arm tooling
- Safety design for collaborative end-effectors
- Additive manufacturing for custom fingers and tool bodies
- Simulation and digital-twin validation of tool and cell designs