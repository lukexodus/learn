## Gantry and Pick and Place Applications


Gantry and pick and place (P&P) systems are the most common multi-axis motion applications in packaging, assembly, electronics manufacturing, machine tending, and material handling. A **gantry** is a Cartesian robot: linear axes arranged orthogonally (X, Y, Z, plus optional rotary θ) and driven by servo motors through belts, ball screws, rack and pinion, or linear motors. **Pick and place** is a task: move a part from a source location (pick point) to a destination (place point), using a gripper or vacuum tool, repeatedly and at high throughput. Gantries are one common mechanism used to execute pick and place, but the task also uses SCARA, delta (parallel), and articulated robots.

This reference covers mechanical architectures, motion profiles, sizing, control strategies in a PLC environment, vision and conveyor tracking, I/O timing, safety, and commissioning.

> Disclaimer: Numeric values (speeds, accelerations, efficiencies, gains, cycle times) are typical or illustrative. Actual results vary with the mechanics, motors, drives, controller, and payload. Function block names follow PLCopen conventions; verify parameters and enumerations against the vendor's manual.

---

### Application Overview

#### Typical Use Cases

| Application | Typical characteristics |
| --- | --- |
| Packaging (cartoning, case packing) | High cycle rates, conveyor tracking, light payloads, vision-guided |
| Electronics assembly (SMT placement) | Very high accuracy (tens of µm), small payloads, vision alignment |
| Machine tending (CNC load/unload) | Heavier payloads, long strokes, moderate cycle times |
| Palletizing and depalletizing | Heavy payloads, large work envelope, pattern-based placement |
| Laboratory automation | Precise, gentle handling, many positions, liquid or tube handling |
| Warehouse and storage retrieval | Very long strokes, multiple gantries on shared rails, load handling |
| Inspection and dispensing | Continuous path moves, constant speed, process I/O synchronized to position |

#### Gantry Versus Other Pick and Place Mechanisms

| Mechanism | Strengths | Limitations |
| --- | --- | --- |
| **Cartesian gantry** | Large rectangular envelope, high stiffness, high payload, simple kinematics, easy programming | Larger footprint, moving mass of stacked axes, typically lower speed than delta |
| **SCARA** | Fast, compact, good for planar assembly | Limited reach and payload, Z stroke limited |
| **Delta (parallel)** | Highest cycle rates for light parts, lightweight moving mass | Small, dome-shaped workspace, complex kinematics, light payload |
| **6-axis articulated** | Flexible orientation, large reach | Lower repeatability than Cartesian for the same cost, complex kinematics |
| **Linear pick unit** (single X, single Z) | Lowest cost, simplest | Limited to a line of positions |

---

### Gantry Mechanical Architectures

#### Axis Configurations

| Configuration | Description | Typical use |
| --- | --- | --- |
| **XZ (2-axis)** | One horizontal and one vertical axis | Simple transfer between two stations |
| **XYZ (3-axis)** | Full Cartesian volume | General pick and place, assembly |
| **XYZθ (4-axis)** | Adds a rotary axis for part orientation | Oriented placement, screw driving, labeling |
| **Dual-gantry (H-bot, CoreXY)** | Fixed motors drive moving axes through belts | Light, fast 2D motion, such as 3D printers or light inspection |
| **Moving-bridge gantry** | Bridge spans the work area, driven on two sides | Large work areas, high stiffness |
| **Overhead (H-frame) gantry** | Runway beams carry a bridge | Machine tending, palletizing |
| **Multi-carriage on one rail** | Several independent carriages on a common linear track | High-throughput transfer, linear motor transport |

#### Drive Trains

| Drive element | Typical speed | Accuracy and stiffness | Notes |
| --- | --- | --- | --- |
| **Toothed belt** | High (to 5 m/s or more) | Moderate; belt elasticity and backlash | Long strokes at low cost; stretch and tooth engagement affect accuracy |
| **Ball screw** | Moderate (critical speed limits long screws) | High accuracy, high stiffness | Limited by screw whip at long lengths; efficient (about 90%) |
| **Rack and pinion** | High | Moderate to high with preloaded dual pinions | Suited for very long strokes; backlash must be managed |
| **Linear motor (direct drive)** | Very high | Highest dynamic stiffness, no mechanical transmission | Higher cost, requires cooling and cable management; no gearing to reflect inertia |
| **Roller or friction drive** | High | Lower | Conveying and light transport |
| **Lead screw / ACME** | Low | Moderate; self-locking depends on lead | Light loads and vertical holding |

#### Guidance and Supports

- **Linear guides** (profiled rails with recirculating ball or roller carriages) give high load capacity and stiffness.
- **Air bearings** give extremely smooth motion for precision work.
- **Cable carriers** (energy chains) route power, signals, and air to moving axes; the cable mass and friction add to the load.
- **Counterbalance** on vertical axes (spring, pneumatic, or counterweight) reduces motor torque and brake demand and shortens the effect of power loss.

#### Vertical (Z) Axis Considerations

Gravity loads a vertical axis continuously. Key design items:

- **Holding brake** on the motor or axis, released only after the drive enables torque.
- **Brake engage/release timing** in the PLC to avoid sag at enable and drop at disable.
- **Counterbalance** to cut continuous torque.
- **Hard stop or safety strut** for service access (prevent falling load).
- **Safe Brake Control (SBC)** and **Safe Torque Off (STO)** where risk assessment requires it.

---

### Kinematics and Coordinates

#### Cartesian Gantry Kinematics

For a pure Cartesian XYZ gantry, the mapping between axis positions and tool position is direct:

$$\mathbf{p} = \begin{bmatrix} x \\ y \\ z \end{bmatrix} = \begin{bmatrix} q_1 \\ q_2 \\ q_3 \end{bmatrix}$$

No kinematic transformation is needed, which is a major simplification compared with SCARA or delta robots, where nonlinear forward and inverse kinematics must run in the controller each cycle.

#### H-Bot and CoreXY Kinematics

In an H-bot, two fixed motors A and B drive a single belt to move a carriage in X and Y. With motor positions $q_A$ and $q_B$:

$$x = \frac{q_A + q_B}{2}, \qquad y = \frac{q_A - q_B}{2}$$

and the inverse:

$$q_A = x + y, \qquad q_B = x - y$$

Equal motor motion yields X motion; opposite motion yields Y motion. Sign conventions and scaling depend on belt routing and pulley size. The controller applies this transform before sending commands to the drives. Belt racking (twisting of the carriage) is a known weakness of H-bot, and CoreXY layouts reduce it.

#### Tool Offset and Rotation

With a tool offset $\mathbf{d}$ (in the tool frame) and a rotary axis angle $\theta$, the tool-center-point position in the world frame is:

$$\mathbf{p}_{TCP} = \mathbf{p}_{axes} + R(\theta)\,\mathbf{d}$$

where $R(\theta)$ is the 2D (or 3D) rotation matrix. For pick and place, the tool's pick point often lies off the rotary axis centerline; the position compensation must be applied whenever $\theta$ changes, or the part will be placed at an offset position.

#### Coordinate Frames

| Frame | Description |
| --- | --- |
| **Machine (axis) frame** | Raw axis encoder coordinates; home position defines the origin |
| **Work (user) frame** | Frame defined relative to a fixture, pallet, or tray; offset and rotation from the machine frame |
| **Tool frame** | Frame at the tool's pick point |
| **Camera frame** | Image pixel coordinates, calibrated into the work frame |
| **Conveyor frame** | Frame that moves with the conveyor; position along belt tracked by an encoder |

Transformations among frames use homogeneous matrices:

$${}^{W}T_{P} = {}^{W}T_{M}\;{}^{M}T_{P}$$



---

### Motion Profiles for Pick and Place

#### Point-to-Point Motion

Most pick and place moves are point-to-point (PTP): the tool travels from one position to another, and the path between the points is not critical except for clearance. Axes can be moved **independently** (each axis with its own profile, finishing at different times) or **synchronously** (all axes share one time base, finishing together, with a straight-line path).

| Mode | Path | Time | Typical use |
| --- | --- | --- | --- |
| Independent axes | Not straight; depends on each axis's profile | Minimum for the slowest axis | Fast moves where the path does not matter and clearance is ensured |
| Synchronized (linear interpolation) | Straight line in Cartesian space | Set by the most limiting axis | Moves near obstacles, constant orientation needed |
| Joint-interpolated (coordinated PTP) | All axes start and finish together | Set by the slowest axis | Reduces mechanical stress by matching timing |

#### Trapezoidal Profile

With maximum velocity $v_{max}$, acceleration $a$ (equal to deceleration), and distance $D$:

- Acceleration time: $t_a = v_{max}/a$
- Distance during acceleration: $d_a = \tfrac{1}{2}\,a\,t_a^2 = v_{max}^2/(2a)$

If $D \ge 2 d_a$, the profile reaches $v_{max}$, and the move time is:

$$T = \frac{D}{v_{max}} + \frac{v_{max}}{a}$$

If $D < 2 d_a$, the profile is **triangular** (peak velocity not reached), with:

$$T = 2\sqrt{\frac{D}{a}}, \qquad v_{peak} = \sqrt{a\,D}$$

For short moves (typical in pick and place), most of the time is in acceleration, so **acceleration, not top speed, controls cycle time**.

**Example**: $D = 0.3\,\text{m}$, $v_{max} = 2\,\text{m/s}$, $a = 20\,\text{m/s}^2$:

- $d_a = 4/(40) = 0.1\,\text{m}$, so $2 d_a = 0.2,\text{m} < 0.3,\text{m}$ (trapezoidal).
- $T = 0.3/2 + 2/20 = 0.15 + 0.10 = 0.25\,\text{s}$.

For $D = 0.1\,\text{m}$ with the same limits: $2 d_a = 0.2,\text{m} > 0.1$, so triangular, $T = 2\sqrt{0.1/20} = 0.141\,\text{s}$, $v_{peak} = \sqrt{20 \cdot 0.1} = 1.41\,\text{m/s}$ (below $v_{max}$).

#### S-Curve (Jerk-Limited) Profile

Jerk $j$ (rate of change of acceleration) limited profiles reduce vibration and settle faster at the target. Seven phases (jerk up, constant acceleration, jerk down, constant velocity, jerk up in the opposite sense, constant deceleration, jerk down) describe a full S-curve. A simplified time for a profile where max acceleration is reached:

$$T \approx \frac{D}{v_{max}} + \frac{v_{max}}{a} + \frac{a}{j}$$

The extra $a/j$ term is the price of smoothness. With $a = 20\,\text{m/s}^2$ and $j = 400\,\text{m/s}^3$, $a/j = 50\,\text{ms}$. In many pick and place systems, a small amount of jerk limiting shortens the effective cycle time because residual vibration at the destination dies out sooner, reducing the settle wait.

#### Residual Vibration and Input Shaping

Flexible structures (long Z axes, belt-driven gantries, cantilevered tools) ring after fast moves. If the structure's first mode has natural frequency $f_n$ and damping ratio $\zeta$, a **zero-vibration (ZV) input shaper** splits the command into two impulses:

$$A_1 = \frac{1}{1+K}, \quad A_2 = \frac{K}{1+K}, \quad K = e^{-\zeta\pi/\sqrt{1-\zeta^2}}, \quad \Delta t = \frac{1}{2 f_n \sqrt{1-\zeta^2}}$$

The second impulse is delayed by half the damped period. The shaper adds a delay of $\Delta t$ but cancels the vibration at $f_n$. Notch filters in the drive offer a related remedy. Both must be matched to the actual resonance, which changes with payload and position.

#### The Standard Pick and Place Cycle

A common structure for the Z (vertical) and X (horizontal) motion is the **gate (rectangular) or rounded-corner path**:

```mermaid
stateDiagram-v2
    [*] --> Home
    Home --> MoveToPickAbove: Start cycle
    MoveToPickAbove --> LowerToPick: In position
    LowerToPick --> Grip: At pick height
    Grip --> VerifyPart: Vacuum or gripper close command
    VerifyPart --> LiftFromPick: Part present
    VerifyPart --> Retry: Part absent
    Retry --> LowerToPick: Retry count not exceeded
    Retry --> Fault: Retry count exceeded
    LiftFromPick --> MoveToPlaceAbove: Clear height reached
    MoveToPlaceAbove --> LowerToPlace: In position
    LowerToPlace --> Release: At place height
    Release --> RetractFromPlace: Part released
    RetractFromPlace --> MoveToPickAbove: Next part
    RetractFromPlace --> Home: Batch complete
    Fault --> Home: Reset and recover
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="780" height="320" font-family="Arial, Helvetica, sans-serif">
<title>Pick and place path with rounded corners and clearance (svg_diagram)</title>
<rect x="0" y="0" width="780" height="320" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Pick and place path with rounded corners and clearance (svg_diagram)</text>
<line x1="60" y1="270" x2="740" y2="270" stroke="#555555" stroke-width="2" />
<text x="400" y="296" text-anchor="middle" font-size="11" fill="#333333">X (horizontal travel)</text>
<line x1="60" y1="270" x2="60" y2="60" stroke="#555555" stroke-width="2" />
<text x="30" y="170" font-size="11" fill="#333333" transform="rotate(-90 30,170)">Z (height)</text>
<rect x="130" y="240" width="90" height="30" fill="#d9ead3" stroke="#38761d" />
<text x="175" y="260" text-anchor="middle" font-size="11" fill="#111111">Pick station</text>
<rect x="560" y="250" width="110" height="20" fill="#cfe2f3" stroke="#1f4e79" />
<text x="615" y="265" text-anchor="middle" font-size="11" fill="#111111">Place station</text>
<line x1="60" y1="110" x2="740" y2="110" stroke="#c55a11" stroke-width="1" stroke-dasharray="6,4" />
<text x="740" y="104" text-anchor="end" font-size="11" fill="#c55a11">Clearance height</text>
<path d="M175,235 L175,150 Q175,110 215,110 L520,110 Q615,110 615,150 L615,242" fill="none" stroke="#1f4e79" stroke-width="2.5" marker-end="url(#pp1)" />
<circle cx="175" cy="235" r="5" fill="#c55a11" />
<circle cx="615" cy="242" r="5" fill="#c55a11" />
<text x="175" y="222" text-anchor="middle" font-size="11" fill="#111111">1 Pick</text>
<text x="215" y="145" font-size="11" fill="#111111">2 Lift and blend</text>
<text x="330" y="100" text-anchor="middle" font-size="11" fill="#111111">3 Traverse at clearance height</text>
<text x="615" y="222" text-anchor="middle" font-size="11" fill="#111111">4 Descend and place</text>
<text x="390" y="52" text-anchor="middle" font-size="11" fill="#555555">Corner rounding (blending) shortens cycle time by not stopping at the clearance corners.</text>
</svg>

**Blending** (also called continuous path or move merging): instead of stopping at the top of the lift and then starting the horizontal move, the controller overlaps the end of the lift with the start of the traverse, producing the rounded path. This can cut cycle time substantially. The blending radius or zone is limited by obstacle clearance at the pick and place sides.

---

### Sizing: Loads, Torque, and Cycle Time

#### Linear Axis Equations

For a linear axis with moving mass $m$ (carriage plus payload plus tool, and the effective mass of any axes it carries), the force during acceleration is:

$$F = m\,a + F_{fric} + F_{ext} + m g\sin\varphi$$

where $F_{fric}$ is friction (rolling friction in linear guides is $\mu m g\cos\varphi$ with $\mu$ roughly 0.003–0.01 for ball guides [Inference: typical range]), $F_{ext}$ is process force, and $\varphi$ is the inclination angle ($\varphi = 90^\circ$ for a vertical axis, giving $m g$ continuously).

#### Moving Mass of a Stacked Gantry

The X axis of an XYZ gantry carries the Y axis, the Z axis, the tool, and the payload. In the common arrangement (X lower axis, Y carried on X, Z carried on Y):

$$m_X = m_{X,carriage} + m_Y + m_Z + m_{tool} + m_{payload}, \qquad m_Y = m_{Y,carriage} + m_Z + m_{tool} + m_{payload}$$

(where $m_Y$ in the first expression includes the Y axis's own moving parts). This **stacking** means lower axes need substantially more torque than upper ones, and reducing the mass of the top axis has leveraged benefit.

#### Rotary Conversion: Ball Screw

For a ball screw with lead $p$ (m/rev), efficiency $\eta$, the motor torque to produce axial force $F$:

$$\tau = \frac{F\,p}{2\pi\,\eta}$$

The reflected inertia of the load at the motor:

$$J_{load,refl} = m\left(\frac{p}{2\pi}\right)^2 + J_{screw} + J_{coupling}$$

#### Rotary Conversion: Belt or Rack Drive

For a pulley or pinion with radius $r$ and gearbox ratio $N$ (motor turns per output turn):

$$\tau_{motor} = \frac{F\,r}{N\,\eta}, \qquad J_{load,refl} = \frac{m r^2}{N^2} + \frac{J_{pulley}}{N^2}$$

#### Inertia Ratio

The ratio of reflected load inertia to motor rotor inertia $J_m$ governs how easily the loop can be tuned and how well the load follows:

$$\text{ratio} = \frac{J_{load,refl}}{J_m}$$

Typical guidance (a rule of thumb) is to keep it below about 5:1 for dynamic pick and place, with higher ratios tolerated for gentle or slow motion [Inference: application and drive dependent]. A gearbox with ratio $N$ reduces the reflected load inertia by $N^2$, and the optimal ratio (for minimum acceleration torque) satisfies:

$$N_{opt} = \sqrt{\frac{J_{load}}{J_m}}$$

#### Worked Example: Z Axis on a Ball Screw

Given: payload plus tool plus Z carriage $m = 6\,\text{kg}$, lead $p = 10\,\text{mm}$, efficiency $\eta = 0.9$, screw inertia $J_{screw} = 2.0\times10^{-5}\,\text{kg·m}^2$, peak acceleration $a = 15\,\text{m/s}^2$, vertical axis (no counterbalance), motor rotor inertia $J_m = 1.2\times10^{-5}\,\text{kg·m}^2$.

1. Gravity force: $m g = 6 \times 9.81 = 58.9\,\text{N}$.
2. Acceleration upward: $F_{up} = m(a+g) = 6 \times 24.81 = 148.9\,\text{N}$ (ignoring friction).
3. Motor torque, upward acceleration: $\tau_{up} = \dfrac{148.9 \times 0.010}{2\pi \times 0.9} = 0.263\,\text{N·m}$.
4. Holding torque against gravity: $\tau_{hold} = \dfrac{58.9 \times 0.010}{2\pi \times 0.9} = 0.104\,\text{N·m}$ (the back-driving efficiency of a ball screw is slightly different; this is a simplification).
5. Reflected payload inertia: $m(p/2\pi)^2 = 6 \times (0.010/6.283)^2 = 1.52\times10^{-5}\,\text{kg·m}^2$.
6. Total load inertia: $1.52\times10^{-5} + 2.0\times10^{-5} = 3.52\times10^{-5}\,\text{kg·m}^2$, ratio to $J_m$ is $2.9{:}1$.
7. Also add motor rotor acceleration torque, $\tau_{rotor} = J_m \alpha$, where $\alpha = 2\pi a / p = 2\pi \times 15/0.010 = 9425\,\text{rad/s}^2$, giving $1.2\times10^{-5} \times 9425 = 0.113\,\text{N·m}$.

Total peak torque upward: roughly $\tau_{up} + \tau_{rotor} \approx 0.263 + 0.113 = 0.376\,\text{N·m}$, plus the load and screw inertia torque terms if they were not already included in the force-based calculation (the force-based figure already covers the payload mass; screw inertia adds $J_{screw}\alpha = 0.19\,\text{N·m}$). The corrected total is therefore about $0.263 + 0.113 + 0.188 \approx 0.564\,\text{N·m}$. A motor with at least 25–30% margin on peak torque is typical, with RMS torque checked against the continuous rating.

The key point is that torque must be computed for every segment of the motion profile, then RMS and peak values compared against the motor's torque-speed curve, not a single figure.

#### RMS Torque and Thermal Check

For a cycle with segments $i$ of torque $\tau_i$ and duration $t_i$ (including dwell $t_{dwell}$ where holding torque may still be present):

$$\tau_{RMS} = \sqrt{\frac{\sum_i \tau_i^2\,t_i}{T_{cycle}}}$$

The RMS value must lie below the motor's continuous torque (derated for ambient temperature and duty), and the peak torque must lie within the motor and drive limits at the corresponding speeds.

#### Speed Check

Motor speed at maximum linear velocity, ball screw: $n = v_{max}\,60/p$. For $v_{max} = 1\,\text{m/s}$ and $p = 10\,\text{mm}$: $n = 1 \times 60/0.010 = 6000\,\text{rpm}$, which must be below the motor's rated speed and below the screw's critical speed.

#### Ball Screw Critical Speed

The critical (whip) speed of a screw of length $L$ and root diameter $d_r$ scales as:

$$n_{crit} \propto \frac{d_r}{L^2}$$

so doubling the unsupported length divides the critical speed by about four. For long strokes at high speed, switch to belt, rack, or linear motor, or use a rotating-nut design.

#### Cycle Time Budget

$$T_{cycle} = \sum_{moves} T_{move,i} + T_{grip} + T_{release} + T_{settle} + T_{vision} + T_{wait}$$

| Contribution | Typical magnitude | Ways to reduce |
| --- | --- | --- |
| Move time (lift, traverse, descend) | Largest share | Higher acceleration, blending, shorter clearance |
| Gripper/vacuum actuation | 20–100 ms for vacuum pickup and release [Inference: depends on valve and cup] | Faster valves, shorter hoses, pre-vacuum, blow-off timing |
| Settling | 5–50 ms | Jerk limiting, input shaping, stiffer structure |
| Vision processing | 10–200 ms | Pipeline during moves, trigger on the fly |
| Waiting for part or handshake | Variable | Buffering, look-ahead, queueing |

---

### Motion Control Architecture

#### System Block Diagram

```mermaid
flowchart LR
    HMI["HMI / Recipe"] --> PLC["PLC / Motion controller"]
    VIS["Vision system"] --> PLC
    PLC -- "Motion network (EtherCAT, PROFINET IRT, SERCOS, CIP Motion)" --> DX["Servo drive X"]
    PLC -- "Motion network" --> DY["Servo drive Y"]
    PLC -- "Motion network" --> DZ["Servo drive Z (with brake)"]
    PLC -- "Motion network" --> DT["Servo drive theta"]
    PLC -- "Fieldbus I/O" --> IO["Vacuum valve, gripper, sensors"]
    DX --> MX["Motor and encoder X"]
    DY --> MY["Motor and encoder Y"]
    DZ --> MZ["Motor and encoder Z"]
    DT --> MT["Motor and encoder theta"]
    SAFE["Safety controller"] --> DX
    SAFE --> DY
    SAFE --> DZ
    SAFE --> DT
```

Typical interface level is cyclic synchronous position (CSP) with a cycle of 250 µs to 2 ms, or controller-side interpolation using velocity feedforward. A drive-based positioner (indexer) can also execute simple PTP moves with the PLC only issuing targets.

#### Task Structure in the PLC

| Task | Period | Content |
| --- | --- | --- |
| **Motion/fast task** | Equal to bus cycle (e.g. 250 µs–1 ms) | Motion kernel, interpolation, cam, gantry sync, latch handling |
| **Machine/sequence task** | 2–10 ms | Cycle state machine, handshakes, I/O logic |
| **Background task** | 20–100 ms | HMI, recipe handling, diagnostics, communications |

Keep the machine sequence in a state machine (enumerated step variable), not in free-running parallel logic, so each cycle step is traceable and recoverable.

#### Gantry Axis Pairing (Dual-Drive Axis)

A wide gantry bridge driven by two motors (one per side) must keep both ends together, or the bridge skews and binds. Two approaches:

| Approach | Description | Comments |
| --- | --- | --- |
| **Master/slave (gear 1:1)** | Slave follows master's commanded position with a 1:1 gear and an offset for squaring | Simple; slave has no direct knowledge of skew unless monitored |
| **Gantry group (controller-native)** | Controller treats both motors as one logical axis and adds cross-coupling and skew limit | Better disturbance rejection; vendor-specific |

The skew is $\delta = x_1 - x_2 - \delta_0$, where $\delta_0$ is the calibrated offset from squaring. A cross-coupled correction (see below) and a **skew limit** that trips a controlled stop protect the mechanics:

$$u_1 = u_{ref} - K_c\,\delta, \qquad u_2 = u_{ref} + K_c\,\delta$$

The coupling gain $K_c$ must stay below the value that excites the bridge's torsional resonance. In a belt-driven design, motors may be mechanically coupled by a synchronous shaft, which removes the need for electronic skew control but adds mass and a failure point.

**Homing and squaring sequence**: (1) home both motors to their own references or hard stops at low torque, (2) measure the position difference when the bridge is squared against a reference (a mechanical stop or dual sensors), (3) store $\delta_0$, and (4) enable the gantry relationship with the skew limit active.

---

### PLCopen Programming Patterns

#### Axis Setup and Enable

```pascal
// Power all axes; brake released by the drive when torque is enabled
FB_PowerX(Axis := AxisX, Enable := bEnablePower, bRegulatorOn := TRUE, bDriveStart := TRUE);
FB_PowerY(Axis := AxisY, Enable := bEnablePower, bRegulatorOn := TRUE, bDriveStart := TRUE);
FB_PowerZ(Axis := AxisZ, Enable := bEnablePower, bRegulatorOn := TRUE, bDriveStart := TRUE);
```

Typical function block names are `MC_Power`, `MC_Reset`, `MC_Home`, `MC_MoveAbsolute`, `MC_MoveRelative`, `MC_Stop`, `MC_Halt`.

#### Sequence State Machine (Structured Text)

The example below implements a two-axis (X and Z) pick and place cycle with a vacuum gripper, part verification, retry handling, and fault state. The block `MC_MoveAbsolute` uses the PLCopen buffer mode parameter to blend moves; support and semantics differ by vendor.

```pascal
TYPE E_PnPState :
(
    ST_IDLE := 0,
    ST_MOVE_PICK_ABOVE,
    ST_LOWER_PICK,
    ST_VACUUM_ON,
    ST_VERIFY_PART,
    ST_LIFT_PICK,
    ST_MOVE_PLACE_ABOVE,
    ST_LOWER_PLACE,
    ST_VACUUM_OFF,
    ST_RETRACT_PLACE,
    ST_RETRY,
    ST_FAULT
);
END_TYPE

PROGRAM PickAndPlace
VAR
    eState        : E_PnPState := ST_IDLE;
    bStart        : BOOL;
    bReset        : BOOL;
    bFault        : BOOL;

    // Positions (units: mm)
    rPickX        : LREAL := 100.0;
    rPlaceX       : LREAL := 450.0;
    rClearZ       : LREAL := 0.0;      // Up position
    rPickZ        : LREAL := 120.0;    // Down at pick
    rPlaceZ       : LREAL := 100.0;    // Down at place

    // Motion parameters
    rVelX         : LREAL := 1500.0;
    rAccX         : LREAL := 15000.0;
    rJerkX        : LREAL := 150000.0;
    rVelZ         : LREAL := 800.0;
    rAccZ         : LREAL := 12000.0;
    rJerkZ        : LREAL := 120000.0;

    // I/O
    bVacuumValve  AT %Q* : BOOL;       // Output: vacuum on
    bVacuumOK     AT %I* : BOOL;       // Input: vacuum pressure switch

    // Timers and counters
    tVacBuild     : TON;
    tVacRelease   : TON;
    nRetry        : INT;
    nRetryMax     : INT := 2;
    tStepTimeout  : TON;

    // Motion blocks
    fbMoveXPickAbove  : MC_MoveAbsolute;
    fbMoveZDownPick   : MC_MoveAbsolute;
    fbMoveZUpPick     : MC_MoveAbsolute;
    fbMoveXPlaceAbove : MC_MoveAbsolute;
    fbMoveZDownPlace  : MC_MoveAbsolute;
    fbMoveZUpPlace    : MC_MoveAbsolute;
END_VAR

// Step watchdog: any step longer than 5 s is a fault
tStepTimeout(IN := (eState <> ST_IDLE) AND (eState <> ST_FAULT), PT := T#5S);
IF tStepTimeout.Q THEN
    bFault := TRUE;
    eState := ST_FAULT;
END_IF

CASE eState OF

ST_IDLE:
    bVacuumValve := FALSE;
    nRetry := 0;
    IF bStart THEN
        eState := ST_MOVE_PICK_ABOVE;
    END_IF

ST_MOVE_PICK_ABOVE:
    fbMoveXPickAbove(Axis := AxisX, Execute := TRUE, Position := rPickX,
                     Velocity := rVelX, Acceleration := rAccX,
                     Deceleration := rAccX, Jerk := rJerkX);
    IF fbMoveXPickAbove.Done THEN
        fbMoveXPickAbove(Axis := AxisX, Execute := FALSE);
        eState := ST_LOWER_PICK;
    ELSIF fbMoveXPickAbove.Error THEN
        eState := ST_FAULT;
    END_IF

ST_LOWER_PICK:
    fbMoveZDownPick(Axis := AxisZ, Execute := TRUE, Position := rPickZ,
                    Velocity := rVelZ, Acceleration := rAccZ,
                    Deceleration := rAccZ, Jerk := rJerkZ);
    IF fbMoveZDownPick.Done THEN
        fbMoveZDownPick(Axis := AxisZ, Execute := FALSE);
        eState := ST_VACUUM_ON;
    ELSIF fbMoveZDownPick.Error THEN
        eState := ST_FAULT;
    END_IF

ST_VACUUM_ON:
    bVacuumValve := TRUE;
    tVacBuild(IN := TRUE, PT := T#80MS);
    IF tVacBuild.Q THEN
        tVacBuild(IN := FALSE);
        eState := ST_VERIFY_PART;
    END_IF

ST_VERIFY_PART:
    IF bVacuumOK THEN
        eState := ST_LIFT_PICK;
    ELSE
        eState := ST_RETRY;
    END_IF

ST_RETRY:
    bVacuumValve := FALSE;
    nRetry := nRetry + 1;
    IF nRetry > nRetryMax THEN
        bFault := TRUE;
        eState := ST_FAULT;
    ELSE
        eState := ST_LIFT_PICK;   // Lift, then re-approach (logic simplified)
    END_IF

ST_LIFT_PICK:
    fbMoveZUpPick(Axis := AxisZ, Execute := TRUE, Position := rClearZ,
                  Velocity := rVelZ, Acceleration := rAccZ,
                  Deceleration := rAccZ, Jerk := rJerkZ);
    IF fbMoveZUpPick.Done THEN
        fbMoveZUpPick(Axis := AxisZ, Execute := FALSE);
        IF bVacuumOK THEN
            eState := ST_MOVE_PLACE_ABOVE;
        ELSE
            // Part lost during lift: do not carry on
            eState := ST_RETRY;
        END_IF
    ELSIF fbMoveZUpPick.Error THEN
        eState := ST_FAULT;
    END_IF

ST_MOVE_PLACE_ABOVE:
    // Part-loss monitoring during traverse is also required (see Safety and Fault Handling)
    fbMoveXPlaceAbove(Axis := AxisX, Execute := TRUE, Position := rPlaceX,
                      Velocity := rVelX, Acceleration := rAccX,
                      Deceleration := rAccX, Jerk := rJerkX);
    IF fbMoveXPlaceAbove.Done THEN
        fbMoveXPlaceAbove(Axis := AxisX, Execute := FALSE);
        eState := ST_LOWER_PLACE;
    ELSIF fbMoveXPlaceAbove.Error OR NOT bVacuumOK THEN
        eState := ST_FAULT;
    END_IF

ST_LOWER_PLACE:
    fbMoveZDownPlace(Axis := AxisZ, Execute := TRUE, Position := rPlaceZ,
                     Velocity := rVelZ, Acceleration := rAccZ,
                     Deceleration := rAccZ, Jerk := rJerkZ);
    IF fbMoveZDownPlace.Done THEN
        fbMoveZDownPlace(Axis := AxisZ, Execute := FALSE);
        eState := ST_VACUUM_OFF;
    ELSIF fbMoveZDownPlace.Error THEN
        eState := ST_FAULT;
    END_IF

ST_VACUUM_OFF:
    bVacuumValve := FALSE;
    tVacRelease(IN := TRUE, PT := T#60MS);
    IF tVacRelease.Q THEN
        tVacRelease(IN := FALSE);
        eState := ST_RETRACT_PLACE;
    END_IF

ST_RETRACT_PLACE:
    fbMoveZUpPlace(Axis := AxisZ, Execute := TRUE, Position := rClearZ,
                   Velocity := rVelZ, Acceleration := rAccZ,
                   Deceleration := rAccZ, Jerk := rJerkZ);
    IF fbMoveZUpPlace.Done THEN
        fbMoveZUpPlace(Axis := AxisZ, Execute := FALSE);
        eState := ST_MOVE_PICK_ABOVE;     // Next part (or ST_IDLE if batch complete)
    ELSIF fbMoveZUpPlace.Error THEN
        eState := ST_FAULT;
    END_IF

ST_FAULT:
    bVacuumValve := FALSE;
    IF bReset THEN
        bFault := FALSE;
        nRetry := 0;
        eState := ST_IDLE;     // Real systems verify position and recover to a known state
    END_IF

END_CASE
```

This pattern sequences moves strictly one after another with an explicit `Done` handshake. It is correct but does not blend moves. Cycle-time optimization uses buffered or blended motion, as shown next.

#### Blended Moves with Buffer Mode

With `BufferMode := Blending...` (PLCopen enumerations such as `mcBlendingNext`, `mcBlendingLow`, `mcBlendingHigh`, `mcBlendingPrevious`), a second move command is issued while the first is still active, and the controller merges the two at a blend velocity determined by the chosen mode:

| BufferMode | Blend velocity |
| --- | --- |
| `mcAborting` | New command replaces current command immediately |
| `mcBuffered` | New command starts after the current one completes (no blend) |
| `mcBlendingLow` | Blend at the lower of the two velocities |
| `mcBlendingPrevious` | Blend at the velocity of the first (previous) command |
| `mcBlendingNext` | Blend at the velocity of the second (next) command |
| `mcBlendingHigh` | Blend at the higher of the two velocities |

```pascal
// Lift Z, then start X traverse before Z has stopped (blend)
fbLiftZ(Axis := AxisZ, Execute := bTrigLift, Position := rClearZ,
        Velocity := rVelZ, Acceleration := rAccZ, Deceleration := rAccZ,
        Jerk := rJerkZ, BufferMode := mcAborting);

// Trigger the traverse when Z is above the safe-clear height, not when it is done
IF AxisZ_ActPos <= rSafeClearZ AND bLiftActive THEN
    fbTraverseX(Axis := AxisX, Execute := TRUE, Position := rPlaceX,
                Velocity := rVelX, Acceleration := rAccX, Deceleration := rAccX,
                Jerk := rJerkX, BufferMode := mcAborting);
END_IF
```

Note that in a Cartesian gantry where X and Z are separate axes, a cheaper and often more robust way to produce rounded corners is **position-triggered overlap**: start the X move when Z passes a safe height. This relies on mechanical clearance analysis, not on controller blending. Many controllers also offer true Cartesian path blending in a coordinated group (PLCopen Part 4).

#### Coordinated Group Version

```pascal
// Three-axis group: linear move with blending via a transition zone
FB_GroupMove1(AxisGroup := GantryGroup, Execute := bTrig1,
              Position := [rPickX, rPickY, rClearZ],
              Velocity := 1000.0, Acceleration := 8000.0, Deceleration := 8000.0,
              Jerk := 80000.0, BufferMode := mcBlendingNext,
              TransitionMode := mcTMCornerDistance, TransitionParameter := [5.0]);
```

Group function blocks (`MC_MoveLinearAbsolute`) and transition modes depend on controller support (PLCopen Part 4 or vendor-specific group objects).

---

### Vision-Guided Pick and Place

#### Calibration

The camera measures part locations in pixels; the controller needs coordinates in the work frame. A planar **hand-eye calibration** maps pixel coordinates $(u,v)$ to work-frame coordinates $(x,y)$ with an affine or homography transform:

$$\begin{bmatrix} x \\ y \\ 1 \end{bmatrix} = H \begin{bmatrix} u \\ v \\ 1 \end{bmatrix}$$

For a fixed overhead camera looking straight down at a flat plane, a 2D affine transform (6 parameters) is often enough:

$$\begin{bmatrix} x \\ y \end{bmatrix} = \begin{bmatrix} a & b \\ c & d \end{bmatrix}\begin{bmatrix} u \\ v \end{bmatrix} + \begin{bmatrix} t_x \\ t_y \end{bmatrix}$$

Calibration uses known reference points (a grid or target) at several positions, solving for the parameters by least squares. The residual error across the field of view indicates calibration quality and lens distortion.

#### Mounting Configurations

| Configuration | Description | Notes |
| --- | --- | --- |
| **Fixed camera over the work area** | Camera sees pickup area; coordinates transformed to work frame | Simple; field of view must cover all part positions |
| **Camera on the gantry (eye-in-hand)** | Camera moves with the gantry; positions refined as the tool approaches | Higher accuracy; adds mass and requires a pose-dependent transform |
| **Up-looking camera** | Camera under the path looks at the held part | Measures part offset and rotation in the gripper before placing |

#### Latency and Triggering

Vision timing error converts to position error on a moving target. If the image is captured at time $t_{img}$ with part position $x_{img}$ on a conveyor moving at $v_c$, and the pick is executed at $t_{pick}$:

$$x_{pick} = x_{img} + v_c\,(t_{pick} - t_{img})$$

An accurate time stamp (or a hardware trigger linked to the conveyor encoder position) for each image is essential; a 10 ms uncertainty at $v_c = 0.5\,\text{m/s}$ gives a 5 mm error.

**Encoder-based triggering** captures the image when the conveyor encoder reaches a count, and associates the encoder count (not wall-clock time) with the detection result. Then:

$$x_{pick} = x_{img} + (E_{pick} - E_{img})\,k_E$$

where $E$ are encoder counts and $k_E$ is the scale (mm per count).

#### Handling Part Rotation

The vision system returns an angle $\theta_{part}$. The rotary axis aligns the tool to the part with a minimal rotation, normalized into the allowed range:

$$\theta_{cmd} = \theta_{part} \bmod \theta_{sym}$$

where $\theta_{sym}$ is the part's rotational symmetry (for example 180° for a rectangular part). This halves the maximum rotation and saves cycle time. Rotation range, cable wrap, and end stops limit the total rotation allowed.

---

### Conveyor Tracking

#### Tracking Concept

In a tracking application, parts move on a conveyor and the gantry picks them on the fly. The conveyor position, from an encoder, becomes a **master axis**; a **tracking frame** moves with it. The gantry moves in the conveyor frame so a part stays stationary relative to the tool during the pick.

```mermaid
flowchart TD
    ENC["Conveyor encoder (master)"] --> CF["Conveyor frame / tracking position"]
    CAM["Vision or photo-eye detection"] -- "Part detected at encoder count E_det" --> Q["Part queue (ID, position, angle)"]
    CF --> Q
    Q --> SEL["Pick selection: choose next reachable part"]
    SEL --> PLAN["Plan intercept: gantry position at intercept time"]
    PLAN --> MOVE["Move to intercept in conveyor frame"]
    MOVE --> PICK["Synchronize to part, descend, grip"]
    PICK --> PLACE["Travel to placement, place"]
    PLACE --> SEL
```

#### Part Queue and Tracking Window

Each detected part is stored in a **queue** with an ID, its position along the conveyor at detection (encoder count or position), cross-belt position, and orientation. The part's current position along the belt at any time:

$$x_{part}(t) = x_{det} + \bigl(E(t) - E_{det}\bigr)\,k_E$$

A **pick window** (also called a tracking or working range) bounds the region of the belt in which the gantry can reach. A part enters the window at the upstream limit $x_{up}$ and leaves at the downstream limit $x_{down}$. The time available is:

$$T_{win} = \frac{x_{down} - x_{up}}{v_c}$$

The pick throughput is bounded by how many parts can be picked in $T_{win}$ and by the gantry's cycle time. With conveyor speed $v_c$ and part pitch $\Delta$ (distance between parts), the arrival rate is $f_{arr} = v_c/\Delta$, and the gantry must satisfy:

$$T_{cycle} \le \frac{1}{f_{arr}} = \frac{\Delta}{v_c}$$

for a single robot to keep up. If not, use multiple robots in series; upstream robots take the parts they can reach, and downstream robots take the remainder (load balancing).

#### Intercept and Synchronization

For a gantry moving laterally to a belt-moving part, the relative velocity in the tracking axis during the pick is zero. In practice, a gear or master-following relationship is applied (see the synchronization techniques below), with a catch-up move to align position and speed. For a catch-up move of duration $T_{c}$ over a position error $\Delta x_0$, the average gantry velocity is:

$$\bar{v}_g = v_c + \frac{\Delta x_0}{T_c}$$

For cross-belt axes, the move is a normal PTP move to the part's cross-belt coordinate. The Z axis descends once the X axis is locked to the conveyor, grips, and lifts, with the synchronization released after lift clearance.

#### Tracking Implementation Options

| Option | Description | Comments |
| --- | --- | --- |
| **Electronic gearing on the tracking axis** | Gantry X axis gears to the conveyor master with a ratio of 1 and a phase offset | Simple; requires a position lock before descent |
| **Master-referenced cam** | A cam relates gantry position to conveyor position for a standard pick-place profile | Good for fixed pitch; periodic operation |
| **Coordinated tracking frame (kinematic)** | Controller adds the conveyor offset to all Cartesian targets | Native in robot controllers, available in some PLC motion libraries |
| **Dynamic target update** | Target position is recomputed every cycle from the part position | Flexible; relies on a stable, high-rate update |

**Key design issues**: encoder resolution and filtering, the time between detection and pick (the longer, the larger the error from conveyor speed variation), mechanical play between belt and part, and what to do with missed parts (they continue downstream and need a reject or recirculation).

---

### Palletizing Patterns

For palletizing and depalletizing, the controller computes place positions from a **pattern** (rows, columns, layers) with offsets and layer rotation.

For a rectangular grid with $n_x$ by $n_y$ items per layer, item pitch $(p_x, p_y)$, layer height $h$, and index $k$ (0-based):

$$i = k \bmod n_x, \quad j = \left\lfloor \frac{k}{n_x} \right\rfloor \bmod n_y, \quad \ell = \left\lfloor \frac{k}{n_x n_y} \right\rfloor$$



$$x_k = x_0 + i\,p_x, \qquad y_k = y_0 + j\,p_y, \qquad z_k = z_0 + \ell\,h$$

```pascal
FUNCTION CalcPalletPos : BOOL
VAR_INPUT
    nIndex   : DINT;     // Item index 0..(NX*NY*NL - 1)
    NX, NY   : DINT;     // Items per row and per column
    rPitchX  : LREAL;
    rPitchY  : LREAL;
    rLayerH  : LREAL;
    rX0, rY0, rZ0 : LREAL;
END_VAR
VAR_OUTPUT
    rX, rY, rZ : LREAL;
END_VAR
VAR
    i, j, l : DINT;
END_VAR

i := nIndex MOD NX;
j := (nIndex / NX) MOD NY;
l := nIndex / (NX * NY);

rX := rX0 + i * rPitchX;
rY := rY0 + j * rPitchY;
rZ := rZ0 + l * rLayerH;
CalcPalletPos := TRUE;
```

Practical points: (1) approach and retreat heights are computed per layer; (2) interlocking layer patterns alternate by rotating the pattern 90° or mirroring; (3) the pick height of depalletizing changes as layers are removed; (4) a stack-height sensor or a **touch-down** detection (motor current or load cell) handles height variation; (5) pallet position uncertainty needs a pallet-presence check and often a position reference (vision or sensor).

---

### Grippers and End Effectors

| Type | Principle | Considerations |
| --- | --- | --- |
| **Vacuum cup** | Suction through venturi or pump | Seal quality, surface porosity, vacuum build and release times, cup compliance |
| **Parallel finger gripper** | Pneumatic, electric, or servo-driven fingers | Grip force control, finger stroke, part centering |
| **Electric servo gripper** | Programmable stroke, force, speed | Allows part verification by measuring width, but higher cost |
| **Magnetic** | Electromagnet or permanent magnet with release | Only ferromagnetic parts |
| **Soft robotic or bellows** | Compliant pneumatic fingers | Fragile or irregular items |
| **Needle or Bernoulli** | Non-contact or minimal-contact | Textiles, wafers |

#### Vacuum Timing

Vacuum buildup time scales with the volume to evacuate $V$ and the flow capacity $Q$ of the generator. For an ideal estimate of evacuating a volume to a fraction of the target pressure:

$$t_{vac} \approx \frac{V}{Q}\,\ln\!\left(\frac{p_0}{p_{target}}\right) \quad \text{[Inference: first-order isothermal model; real systems vary]}$$

Minimizing hose length and internal volume reduces both pickup and release times, and a **blow-off pulse** (a short burst of positive pressure) speeds release. In the PLC, a pickup is validated by a vacuum switch or analog sensor, and the PLC debounces the signal and applies a minimum hold time before lift.

**Force sizing for vacuum**: required holding force must exceed $m(g + a)\cdot S$ for a safety factor $S$ (commonly 2 or more) in the worst-case direction. For horizontal acceleration with a friction-held part, the vertical component also supports the lateral inertial load through friction, so cup friction becomes relevant.

$$F_{vac} = \Delta p \, A_{cup}, \qquad F_{vac} \ge S\, m\,\sqrt{(g+a_z)^2 + a_x^2} \ \ \text{(for a non-friction-based conservative check)}$$

#### Payload Effects on Motion

Heavier or longer parts change moving mass and inertia. For a rotary tool axis (θ), the part's moment of inertia about the rotation axis (with the part offset from the axis) must be included:

$$J = J_{tool} + J_{part,cg} + m_{part}\,d^2$$

where $d$ is the offset of the part's center of gravity from the rotation axis (parallel-axis theorem). Many controllers allow **payload-dependent parameter sets** (gain and profile limits per recipe), so lighter parts run faster.

---

### I/O Timing and Synchronization with Motion

#### Position-Based Output Triggering

Triggering a vacuum valve, a dispenser, or a camera at a specific position (not a specific time) avoids timing error at variable speeds. Options include:

| Option | Description |
| --- | --- |
| **Drive-based position compare** | Drive outputs a pulse when the encoder reaches a set position; jitter in microseconds |
| **Controller output cam / time-based trigger** | Controller sets an output at a master position, with compensation for output delay |
| **Software check in the motion task** | PLC compares actual position each cycle; resolution limited by cycle time (error up to $v\,T_{cycle}$) |

The delay between the command and the physical event (valve response, vacuum rise) can be compensated by advancing the trigger position:

$$x_{trig} = x_{target} - v\,t_{delay}$$

At $v = 1\,\text{m/s}$ and a valve delay of $t_{delay} = 8\,\text{ms}$, the trigger must be advanced by $8\,\text{mm}$. This is only valid if velocity at the trigger is stable.

#### Touch Probe (Latch) for Measurement

A **touch probe** input on the drive latches the position when a sensor edge occurs, with typical accuracy limited by input filtering (low microseconds) rather than the cycle time. Applications: finding part height (Z touch), edge detection, registration, and measuring part length while passing a sensor. The latched position is read in the next cycle, so the control logic must treat it as a past value.

---

### Safety and Fault Handling

#### Hazards

| Hazard | Cause | Typical mitigation |
| --- | --- | --- |
| Crushing or impact by moving axes | High acceleration, large moving mass, loss of control | Guarding, light curtains, area scanners, safe speed limits |
| Falling Z axis | Brake or power failure, vertical load | Mechanical brake, counterbalance, mechanical lock for maintenance |
| Entanglement in belts and chains | Exposed moving parts | Fixed guards |
| Dropped payload | Loss of vacuum or grip | Part-presence monitoring, vacuum reservoir, interlock on travel |
| Stored energy (pneumatic, springs) | Residual pressure or spring force | Lockout, dump valves |
| Runaway or unexpected motion | Drive fault, encoder fault, wiring error | Safe limited speed, safe stop functions, safe feedback |

A risk assessment per ISO 12100 and the applicable machinery standards (for example ISO 13849-1 or IEC 62061 for functional safety, ISO 10218 for industrial robots, EN 415 for packaging machines, ANSI/RIA standards in North America [Unverified: check applicable current editions]) defines the required performance level. This reference does not replace that assessment.

#### Drive-Integrated Safety Functions (IEC 61800-5-2)

| Function | Description | Typical use |
| --- | --- | --- |
| **STO** (Safe Torque Off) | Removes torque-producing energy | Emergency stop category 0, restart prevention |
| **SS1** (Safe Stop 1) | Controlled deceleration, then STO | Controlled emergency stop |
| **SS2** (Safe Stop 2) | Controlled stop, then safe operating stop | Stop with position holding |
| **SLS** (Safely Limited Speed) | Monitors speed below a limit | Operator access in reduced-speed mode |
| **SOS** (Safe Operating Stop) | Monitors that the axis stays at standstill | Holding while operator is near |
| **SBC** (Safe Brake Control) | Safely controls the brake | Vertical axes |
| **SLP / SLI** (Safely Limited Position / Increment) | Monitors position limits or step size | Fencing the work envelope in software |

These functions typically need safety-rated drives or safety modules and a safety controller or safety fieldbus (such as FSoE, CIP Safety, or PROFIsafe). Use the vendor's safety manual and validation procedure.

#### Software Fault Handling Practices

- **Soft limits and hard limits**: software limits inside hardware end switches inside mechanical stops. Software limits do not replace hardware limit switches or safety functions.
- **Following error limits**: stop on excessive following error, which indicates collision, jam, or lost control.
- **Part-loss monitoring**: during the traverse, a lost vacuum signal triggers a controlled stop or a part-drop handling routine, not an unaware continuation.
- **Recovery sequences**: after a stop, the machine must know where each axis is relative to the cycle, whether a part is in the gripper, and which safe path returns to home. Retrace paths (moving back along the last safe route) or a Z-first retract prevent collisions on recovery.
- **Collision detection**: monitor drive torque or current against a model; a spike beyond threshold at a known free-motion segment signals a collision.
- **Brake test**: periodic holding-brake torque test on vertical axes where required.
- **Power loss behavior**: define behavior on power or communication loss (brake engages, controlled stop where energy is available).

---

### Commissioning and Tuning Workflow

| Step | Action | Check |
| --- | --- | --- |
| 1 | Verify wiring, motor direction, encoder direction, and unit scaling | Jog at low speed; positive command = positive direction |
| 2 | Confirm brake operation and Z holding | Brake releases only after torque is established; Z holds at enable |
| 3 | Home each axis; verify repeatability | Repeat homing ten times; spread within tolerance |
| 4 | Set software limits, following error limits, and max speeds | Limits triggered intentionally at low speed |
| 5 | Tune each axis (current, velocity, then position loop) | Step response without overshoot or instability; matched bandwidth across axes |
| 6 | Add feedforward (velocity, acceleration, friction as needed) | Following error during moves reduced; check at maximum acceleration |
| 7 | Identify mechanical resonances; set notch or input shaper | Settling time and vibration at the destination |
| 8 | Test gantry pair: squaring, skew limit, and disturbance rejection | Push test at low torque; skew stays inside limit |
| 9 | Teach or calculate positions; check work frames | Check each pick and place position with a gauge or dial indicator |
| 10 | Run the cycle at reduced speed, then increase | Monitor torque, following error, settling, temperature |
| 11 | Validate vision calibration and tracking | Test across the whole field of view; confirm latency handling |
| 12 | Safety validation | Test every safety function and stopping distance per the risk assessment |
| 13 | Record baseline traces and parameters | Archive for later diagnostics and recovery |

#### Settling and Dwell

A move is not complete when the commanded profile ends; the axis must **settle** within the position tolerance $\epsilon$ before the Z descent or the gripper action. The controller's `InPosition` or `InTargetPosition` tolerance window and a **settling (in-position) time** hold the next step until the axis is within $\pm\epsilon$ for a stable window. Too tight a window wastes time; too loose causes misplacement. Typical practice is to define a tolerance a fraction of the placement accuracy requirement.

#### Accuracy Budget

Placement error combines independent contributions; a root-sum-square combination is a common estimate for uncorrelated sources:

$$\epsilon_{total} = \sqrt{\epsilon_{mech}^2 + \epsilon_{enc}^2 + \epsilon_{thermal}^2 + \epsilon_{vision}^2 + \epsilon_{settle}^2 + \epsilon_{part}^2}$$

For example, with $\epsilon_{mech}=20\,\mu\text{m}$, $\epsilon_{enc}=5$, $\epsilon_{thermal}=15$, $\epsilon_{vision}=30$, $\epsilon_{settle}=10$, $\epsilon_{part}=20$ (all in µm):

$$\epsilon_{total} = \sqrt{400 + 25 + 225 + 900 + 100 + 400} = \sqrt{2050} \approx 45\,\mu\text{m}$$

Systematic (correlated) errors add linearly and should be calibrated out where possible. Vision and part tolerances often dominate; improving the encoder resolution alone does little once other terms are larger.

---

### Cycle Time Optimization Techniques

| Technique | Effect | Caveat |
| --- | --- | --- |
| Increase acceleration (within motor, drive, and mechanical limits) | Biggest effect on short moves | Higher RMS torque; vibration; wear |
| Reduce moving mass (lighter Z, tool, belt; lightweight materials) | Higher acceleration for the same torque | Stiffness and cost trade-off |
| Blend or overlap moves (position-triggered or controller blending) | Eliminates stops at corners | Needs verified clearance |
| Minimize clearance height and travel | Shorter distances | Collision risk with taller parts |
| Optimize path ordering (for multiple parts, shortest total travel) | Fewer long moves | Computational cost; may conflict with process order |
| Pipeline vision and motion | Vision for the next part runs while the gantry moves | Needs queue buffering |
| Reduce settle time with input shaping and jerk limiting | Less waiting | Needs resonance identification |
| Start grip action before the move ends (vacuum on at near-contact) | Saves vacuum build time | Needs reliable contact height |
| Use dual or multi-tool heads | Pick several parts per trip | Added mass; pitch constraints |
| Use counterbalance on Z | Lower continuous torque, allows more acceleration | Added mass; spring or pressure tuning |

**Multi-pick example**: if a trip (traverse and return) takes $T_{trip}=0.40\,\text{s}$ and a single-part pick plus place overhead takes $T_{pp}=0.20\,\text{s}$, one-part cycles take $0.60\,\text{s}$ per part. Four-part heads take $0.40 + 4\times 0.20 = 1.20\,\text{s}$ per 4 parts, or $0.30\,\text{s}$ per part, a 2× throughput gain (assuming gripper pitch matches the layout).

---

### Diagnostics and Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Part dropped during move | Insufficient vacuum or grip force, excessive acceleration, leaky cup | Vacuum level at lift, acceleration at the traverse, cup condition, hold-time before lift |
| Missed picks | Vision calibration error, latency error, conveyor encoder slip, in-position tolerance too loose | Calibration residuals, time stamps or encoder counts, belt slip, settle window |
| Placement offset that varies with speed | Timing error (latency), following error mismatch, belt stretch | Compare commanded versus actual at placement, tune feedforward, check latency compensation |
| Vibration at the end of a move | Structural resonance, tuning too stiff, jerk too high | Frequency analysis of drive traces, notch or shaper, reduce acceleration |
| Gantry bridge skews or binds | Axis tuning mismatch, squaring offset lost, mechanical wear | Skew trace, re-square, check bearings, drive parameters |
| Z axis sags at enable | Brake released before torque established | Brake release timing, drive enable order |
| Cycle time creeping up | Wait states, increased settling, retries, thermal derating | Step-time trace per state machine step, retry counters, motor temperature |
| Drive overload faults at high cycle rate | RMS torque too high, thermal or supply limits | Recompute RMS torque with real profile, check regenerative energy and braking resistor |
| Intermittent following error faults | Cable or encoder noise, payload variation, belt slip | Encoder signal quality, shielding, recorded traces |

**Regenerative energy**: during rapid deceleration, particularly of a vertical axis being lowered, the motor returns energy to the drive's DC bus. If this exceeds the bus capacitor and braking resistor capability, an overvoltage fault occurs. Check kinetic energy $E = \tfrac{1}{2} m v^2$ at the highest speed deceleration plus lowered potential energy $m g h$ against the drive's capacity.

**Trace-based diagnosis**: record command position, actual position, following error, torque, and key I/O at the cycle rate, tagged with the sequence step. Plot against step to see where time is lost and where torque or error peaks occur.

---

### Maintenance and Reliability Considerations

- **Belt tension and wear**: tension affects stiffness and accuracy; periodic checks and replacement intervals depend on duty.
- **Lubrication**: rails and screws need scheduled lubrication, as lubricant starvation raises friction and shortens life.
- **Cable carrier life**: flex cycles drive cable failure; use rated high-flex cable.
- **Encoder and brake checks**: periodic brake holding tests, encoder signal quality checks.
- **Condition monitoring**: track trends of peak and RMS torque, following error, and settling time per axis; gradual increase signals wear or contamination (feedforward friction terms creeping up are a clue).
- **Mechanical life**: linear guide and ball screw life are computed from dynamic load ratings and travel distance, with the equivalent load including acceleration forces:

$$L_{10} = \left(\frac{C}{P_{eq}}\right)^{3}\times 10^{5}\,\text{m} \quad \text{(ball bearings; roller bearings use an exponent of } 10/3\text{)}$$

where $C$ is the dynamic load rating and $P_{eq}$ the equivalent dynamic load; the distance constant (50 km or 100 km) depends on the manufacturer's convention [Unverified: verify against the supplier's catalog method].

---

### Design Checklist

| Area | Questions |
| --- | --- |
| Requirements | Throughput, payload range, stroke, accuracy, environment, part variety |
| Mechanics | Drive train selected per stroke and speed; moving mass minimized; Z counterbalance; guidance stiffness |
| Sizing | Peak and RMS torque with margin; inertia ratio; speed limits; regen energy |
| Control | Network cycle, interface mode, interpolation, gantry sync method |
| Motion | Profile type, blending, settling strategy, input shaping |
| Vision and tracking | Calibration, latency compensation, queue management, reject handling |
| I/O | Vacuum timing, trigger compensation, part-presence verification |
| Safety | Risk assessment, safety functions, guarding, brake and vertical load protection |
| Software | State machine, fault recovery, recipe handling, diagnostics, trace capture |
| Commissioning | Homing, tuning, validation, baseline records |

**Key Points**

- Gantries provide simple Cartesian kinematics and high payload capability; pick and place performance is governed mainly by acceleration, moving mass, and settling, not top speed.
- Short moves are acceleration-limited (triangular profiles); a few percent of extra acceleration usually beats higher maximum velocity.
- Stacked axes mean the lowest axis carries the mass of all axes above it; reducing top-axis mass has leveraged benefit.
- Size motors with a full torque profile: peak torque, RMS torque, speed, thermal, and regenerative energy, not a single worst-case figure.
- Vertical axes require brake coordination, counterbalance, and safe design for loss of power.
- Dual-drive gantry axes need squaring, skew monitoring, and cross-coupling set below the bridge's torsional resonance.
- Vision-guided and conveyor-tracked picks depend on accurate time stamps or encoder-based triggering; latency converts directly into position error.
- Blending, overlapped motion, jerk limiting, input shaping, and pipelined vision are the main levers for cycle time.
- Safety design follows a risk assessment, with drive-integrated safety functions, guarding, and part-loss handling.

**Conclusion**

Gantry and pick and place applications combine mechanical design, servo sizing, motion profiling, and sequence control around a simple repeating task. The best results come from treating the full cycle as a system: choose a drive train and moving mass appropriate to the acceleration target, size motors from the actual torque profile, structure the PLC program as a recoverable state machine with blended motion, compensate for vision, conveyor, and I/O delays, and validate settling, accuracy, and safety functions before raising throughput.

**Related Topics**

- Multi axis synchronization, electronic gearing and camming
- PLCopen Motion Control, Part 1 (single axis) and Part 4 (coordinated motion)
- Servo motor and drive sizing, inertia matching, and thermal modeling
- Trajectory planning: S-curve, jerk limiting, and look-ahead
- Input shaping and vibration suppression
- Delta, SCARA, and articulated robot kinematics
- Machine vision calibration and robot guidance
- Conveyor tracking and flying applications (flying shear, rotary knife)
- Palletizing pattern generation and layer optimization
- Vacuum and pneumatic system design for end effectors
- Functional safety for motion (STO, SS1, SLS, SBC) and robot safety standards
- Condition monitoring and predictive maintenance for linear axes
- Linear motor and direct-drive gantry design
- Motion diagnostics, high-speed trace analysis, and cycle time profiling