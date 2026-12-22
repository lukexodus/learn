## Multi Axis Synchronization


Multi axis synchronization is the set of techniques that make two or more servo axes move in a precisely defined relationship to each other in time and position. Examples include electronic gearing, electronic camming, coordinated (interpolated) path motion, gantry (master/slave) drives, and tension or register control in web handling. Synchronization has two independent layers that must both be correct:

- **Time synchronization**: all controllers, drives, and encoders act on a common time base, so that a setpoint computed for time $t$ is applied at time $t$ on every axis.
- **Kinematic synchronization**: the mathematical relationship (ratio, cam profile, path interpolation, kinematic transform) that links the axes' positions, velocities, and accelerations.

> Disclaimer: Numeric values (cycle times, jitter, accuracies, gains) are typical or illustrative. Behavior varies by controller, drive firmware, network, and mechanical system. Instruction names and parameters follow PLCopen conventions and common vendor implementations; verify against the vendor manual for the platform in use.

---

### Fundamentals

#### Terminology

| Term | Definition |
| --- | --- |
| **Master axis** | Axis (real or virtual) whose position is the reference input to other axes |
| **Slave (follower) axis** | Axis whose motion is derived from the master by a defined relationship |
| **Virtual (ghost) axis** | Software-only axis used as a master; it has no drive or encoder, so it is not affected by mechanical disturbances |
| **Electronic gearing** | Linear relationship between slave and master: constant ratio |
| **Electronic camming** | Nonlinear, tabulated or analytic relationship: slave position is a function of master position |
| **Coordinated motion** | Several axes interpolated along one path, usually a Cartesian trajectory transformed to axis coordinates |
| **Gantry** | Two or more motors mechanically coupled to one load and driven in parallel, one logical axis |
| **Phasing / offset** | Shift in the slave position relative to the master without disturbing the relationship |
| **Following error** | Difference between commanded and actual position of an axis |
| **Synchronization (tracking) error** | Difference between actual slave position and the position the relationship says it should have |

#### Why Synchronization Error Matters

Timing error converts directly into position error at speed $v$:

$$\epsilon_x = v \cdot \Delta t$$

For two axes at $v = 2\,\text{m/s}$ with a relative timing offset of $10\,\mu\text{s}$, the relative position error is $20\,\mu\text{m}$. In a contouring system the contour error is the component of the position error perpendicular to the path, so timing offsets between axes matter most at high speed and at sharp curvature.

#### Sources of Synchronization Error

| Source | Effect | Mitigation |
| --- | --- | --- |
| Clock offset between nodes | Constant relative delay | Distributed clock or PTP offset compensation |
| Clock drift | Growing offset | Periodic drift compensation |
| Network jitter | Random sample-time variation | Deterministic network, hardware time stamping |
| Different loop tuning per axis | Different closed-loop lags | Match bandwidths, use feedforward |
| Different delay in feedback paths | Phase lag between axes | Latch encoders on a common sync event |
| Mechanical compliance, backlash | Position difference at the load | Load-side feedback, dual-loop control |
| Quantization | Velocity noise at low speed | Filtering, high-resolution encoders |
| Interpolation method | Contour deviation between updates | Higher-order interpolation, shorter updates |

---

### Time Synchronization Layers

#### Cycle and Time Base

Synchronized motion systems use a **sync event** (a hardware pulse or timer interrupt) derived from a common clock. At each event:

1. Every drive latches its feedback (position, velocity, current) at the same instant.
2. The controller computes new setpoints for the next event using the latched feedback.
3. New setpoints are applied by every drive on the following event.

This gives a deterministic, constant one-cycle delay between sampling and actuation, equal for all axes. The delay equals one period of the sync event $T_c$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="780" height="320" font-family="Arial, Helvetica, sans-serif">
<title>Synchronized sample and apply timing across three axes (svg_diagram)</title>
<rect x="0" y="0" width="780" height="320" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Synchronized sample and apply timing across three axes (svg_diagram)</text>
<line x1="60" y1="60" x2="740" y2="60" stroke="#333333" stroke-width="1.5" />
<text x="20" y="64" font-size="12" fill="#111111">Time</text>
<line x1="140" y1="52" x2="140" y2="68" stroke="#c55a11" stroke-width="2" />
<line x1="340" y1="52" x2="340" y2="68" stroke="#c55a11" stroke-width="2" />
<line x1="540" y1="52" x2="540" y2="68" stroke="#c55a11" stroke-width="2" />
<line x1="740" y1="52" x2="740" y2="68" stroke="#c55a11" stroke-width="2" />
<text x="140" y="44" text-anchor="middle" font-size="11" fill="#c55a11">SYNC k</text>
<text x="340" y="44" text-anchor="middle" font-size="11" fill="#c55a11">SYNC k+1</text>
<text x="540" y="44" text-anchor="middle" font-size="11" fill="#c55a11">SYNC k+2</text>
<text x="740" y="44" text-anchor="end" font-size="11" fill="#c55a11">SYNC k+3</text>
<text x="20" y="108" font-size="12" font-weight="bold" fill="#111111">Axis 1</text>
<rect x="140" y="90" width="40" height="28" fill="#cfe2f3" stroke="#555555" />
<text x="160" y="109" text-anchor="middle" font-size="10" fill="#111111">latch</text>
<rect x="340" y="90" width="40" height="28" fill="#d9ead3" stroke="#555555" />
<text x="360" y="109" text-anchor="middle" font-size="10" fill="#111111">apply</text>
<rect x="340" y="120" width="40" height="0" fill="none" />
<text x="20" y="168" font-size="12" font-weight="bold" fill="#111111">Axis 2</text>
<rect x="140" y="150" width="40" height="28" fill="#cfe2f3" stroke="#555555" />
<text x="160" y="169" text-anchor="middle" font-size="10" fill="#111111">latch</text>
<rect x="340" y="150" width="40" height="28" fill="#d9ead3" stroke="#555555" />
<text x="360" y="169" text-anchor="middle" font-size="10" fill="#111111">apply</text>
<text x="20" y="228" font-size="12" font-weight="bold" fill="#111111">Axis 3</text>
<rect x="140" y="210" width="40" height="28" fill="#cfe2f3" stroke="#555555" />
<text x="160" y="229" text-anchor="middle" font-size="10" fill="#111111">latch</text>
<rect x="340" y="210" width="40" height="28" fill="#d9ead3" stroke="#555555" />
<text x="360" y="229" text-anchor="middle" font-size="10" fill="#111111">apply</text>
<rect x="190" y="262" width="140" height="30" fill="#fff2cc" stroke="#555555" />
<text x="260" y="281" text-anchor="middle" font-size="11" fill="#111111">Controller computes</text>
<line x1="180" y1="277" x2="188" y2="277" stroke="#1f4e79" stroke-width="2" marker-end="url(#a1)" />
<text x="560" y="281" text-anchor="middle" font-size="11" fill="#333333">Same latch and apply instants on all axes; delay = 1 cycle</text>
</svg>

#### Mechanisms by Network

| Network | Time sync mechanism | Typical use for sync events |
| --- | --- | --- |
| EtherCAT | Distributed Clocks (SYNC0/SYNC1) | Drives latch feedback and apply setpoints on SYNC0 |
| SERCOS III | Master Synchronization Telegram (MST) | Cycle start defines sampling and apply points |
| PROFINET IRT | PTCP, planned send clock | Isochronous mode (IRT) aligns application and bus cycle |
| CIP Motion / EtherNet/IP | CIP Sync (IEEE 1588), time-stamped commands | Drives interpolate time-stamped updates |
| Analog / pulse-train | None (hardwired reference) | Skew defined by wiring and drive response |

#### Clock Offset and Drift Model

A slave clock $c_k(t)$ relative to a reference clock $c_{ref}(t)$ can be modeled as:

$$c_k(t) = (1 + \rho_k)\,t + o_k$$

where $o_k$ is the offset and $\rho_k$ the fractional rate error (for example $\rho_k = 100\times10^{-6}$ for a 100 ppm crystal). Without correction, the offset grows as $\rho_k t$: 100 ppm gives 100 ns per millisecond. Synchronization protocols estimate $o_k$ using measured propagation delays, then correct $\rho_k$ with periodic updates, typically keeping the residual error in the sub-microsecond range for hardware-assisted implementations [Inference: depends on hardware and topology].

#### Interpolation When Loops Run Faster Than the Network

If the controller or network updates every $T_c$ but the drive's position loop runs every $T_d$ (with $T_d < T_c$), the drive must interpolate the setpoints. With linear interpolation of position between updates $k$ and $k+1$:

$$x(t) = x_k + \frac{x_{k+1}-x_k}{T_c}\,(t-t_k)$$

Linear interpolation produces velocity steps at update boundaries. With position and velocity supplied, cubic Hermite interpolation gives continuous velocity:

$$x(\tau) = h_{00}(\tau)x_k + h_{10}(\tau)T_c v_k + h_{01}(\tau)x_{k+1} + h_{11}(\tau)T_c v_{k+1}, \quad \tau = \frac{t-t_k}{T_c}$$

with $h_{00} = 2\tau^3-3\tau^2+1$, $h_{10} = \tau^3-2\tau^2+\tau$, $h_{01} = -2\tau^3+3\tau^2$, $h_{11} = \tau^3-\tau^2$.

---

### Master-Slave Relationships

#### Master Source Options

```mermaid
flowchart TD
    M["Master source"] --> R["Real axis: encoder on a line shaft or conveyor"]
    M --> V["Virtual axis: software-generated motion"]
    M --> C["Commanded position of another axis"]
    M --> A["Actual position of another axis"]
    R --> N1["Pro: follows real material. Con: disturbance and quantization pass to slaves"]
    V --> N2["Pro: smooth reference, decoupled from disturbances. Con: no real-world tracking"]
    C --> N3["Pro: no feedback noise, zero tracking lag from master loop. Con: slave ignores master actual error"]
    A --> N4["Pro: slave follows what master actually does. Con: adds noise and lag"]
```

**Design rule**: use the master's commanded position when the slave should follow the plan, and the master's actual position when the slave must follow physical reality (for example a conveyor with unpredictable speed, with filtering and a latency estimate).

#### Master Position Latency and Prediction

When the master's actual position is sampled at cycle $k$ and used by the slave in cycle $k+1$, the slave runs one cycle behind the master. A first-order predictor compensates this:

$$\hat{x}_m(k+1) = x_m(k) + v_m(k)\,T_c$$

where $v_m$ is estimated from consecutive samples and typically low-pass filtered. Many controllers offer a configurable "master delay compensation" for this purpose.

---

### Electronic Gearing

#### Basic Relationship

A gear ratio $r = N_s/N_m$ (slave numerator over master denominator) links positions:

$$x_s(t) = r\,x_m(t) + x_{off}$$

Taking derivatives, velocity and acceleration scale by the same ratio:

$$v_s = r\,v_m, \qquad a_s = r\,a_m$$

#### Integer Ratio Implementation

Real controllers represent the ratio as an integer pair to avoid cumulative rounding error. For a ratio of $1.0\overline{3}$ (31/30), an integer pair $(31, 30)$ preserves exactness; a floating-point ratio of 1.0333 would accumulate a position error of

$$\delta x = (r_{exact}-r_{approx})\,x_m = 0.000033\,x_m$$

which is $0.33\,\text{units}$ after $10^4$ units of master travel. Integer ratios (or a numerator/denominator remainder accumulator) eliminate this drift.

#### Engagement Methods

| Method | Behavior | Result |
| --- | --- | --- |
| **Immediate** | Gearing starts at once | Velocity step on slave; use only if slave is at rest or ramps are not needed |
| **Ramped (velocity-synchronized)** | Slave accelerates to $r\,v_m$ with an acceleration limit | Position offset to master remains (position not locked) |
| **Position-locked** | Slave catches up to the exact position relationship, then locks | Requires a catch-up profile; position phase is controlled |
| **Master-position-triggered** | Engagement starts when master reaches a specified position | Used for registration and cut-to-length |

**Catch-up profile**: if the slave must be at position $x_s^* = r\,x_m + x_{off}$ at the lock instant, and the master is moving at $v_m$, the slave's catch-up move is planned in the master's moving frame. For a fixed time $T_{sync}$ and a constant relative velocity, the required average slave velocity is:

$$\bar{v}_s = r\,v_m + \frac{\Delta x_0}{T_{sync}}$$

where $\Delta x_0$ is the initial position error to be removed. Smooth (jerk-limited) profiles are preferred.

#### Example: Cut-to-Length (Flying Shear) Gear Engagement

A flying shear must match the material speed during a cut window. If the material speed is $v_m = 1.5\,\text{m/s}$ and the cut stroke requires $0.4\,\text{m}$ of synchronous travel:

- Synchronous time: $T_{sync} = 0.4/1.5 = 0.267\,\text{s}$.
- The cutter must reach $v_m$ and position alignment before the window opens, then continue at $v_m$ during $T_{sync}$, then decelerate and return.

#### PLCopen Example (Structured Text)

The block names follow PLCopen Motion Control Part 1; parameter names can differ slightly across vendors.

```pascal
// Master: Axis_M (real or virtual); Slave: Axis_S
FB_Power_M(Axis := Axis_M, Enable := TRUE, bRegulatorOn := TRUE, bDriveStart := TRUE);
FB_Power_S(Axis := Axis_S, Enable := TRUE, bRegulatorOn := TRUE, bDriveStart := TRUE);

// Gear ratio 3:2 (slave moves 3 units for every 2 units of master)
FB_Gear(Master        := Axis_M,
        Slave         := Axis_S,
        Execute       := bEngage,
        RatioNumerator   := 3,
        RatioDenominator := 2,
        Acceleration  := 2000.0,
        Deceleration  := 2000.0,
        Jerk          := 20000.0);

// Disengage
FB_GearOut(Slave := Axis_S, Execute := bDisengage);
```

Typical outputs: `InGear` (slave locked to ratio), `Busy`, `Active`, `CommandAborted`, `Error`, `ErrorID`. Behavior at engagement (position lock or velocity-only) depends on the vendor's implementation and the specific function block (for example `MC_GearIn` versus `MC_GearInPos`).

---

### Electronic Camming

#### Concept

A cam defines the slave position as a function of the master position:

$$x_s = f(x_m), \qquad x_m \in [0, L_m)$$

where $L_m$ is the master period (one cam cycle). The slave velocity and acceleration follow from the chain rule:

$$v_s = f'(x_m)\,v_m$$



$$a_s = f''(x_m)\,v_m^2 + f'(x_m)\,a_m$$

With constant master velocity ($a_m=0$), $a_s = f''(x_m)\,v_m^2$: **slave acceleration scales with the square of master speed**. Doubling the line speed quadruples the slave acceleration, which is why a cam that works at one speed may overload the drive at another. This is the main design check for any cam.

#### Cam Profile Types

| Profile | Continuity | Typical use |
| --- | --- | --- |
| Constant velocity (linear) | Position, velocity discontinuous at ends | Synchronous segments (e.g. glue, cutting) |
| Modified sine | Position, velocity, finite acceleration | General motion between dwell points |
| Modified trapezoid | Smooth, low peak acceleration | Moderate-speed indexing |
| Cycloidal | Position, velocity, acceleration continuous | Smooth, low-vibration moves |
| Polynomial (e.g. 5th order, 3-4-5) | Position, velocity, acceleration continuous | Dwell-rise-dwell with zero end velocity and acceleration |
| Spline (cubic or higher) | Position, velocity continuous; acceleration depends on order | Arbitrary tabulated profiles |

Cycloidal rise of height $h$ over master distance $\beta$:

$$f(\xi) = h\left(\xi - \frac{\sin 2\pi\xi}{2\pi}\right), \qquad \xi = \frac{x_m}{\beta}$$

Its peak acceleration is $a_{max} = \dfrac{2\pi\,h\,v_m^2}{\beta^2}$, which is a quick feasibility check.

**Example**: rise $h = 100\,\text{mm}$ over $\beta = 200\,\text{mm}$ of master travel at $v_m = 1000\,\text{mm/s}$:

$$a_{max} = \frac{2\pi \cdot 100 \cdot 1000^2}{200^2} = 15{,}708\,\text{mm/s}^2 \approx 15.7\,\text{m/s}^2$$

If the drive and mechanics can deliver only $10\,\text{m/s}^2$, the cam is infeasible at this speed; options are a longer $\beta$, lower speed, or a profile with lower peak acceleration.

#### Cam Table Representation

| Field | Description |
| --- | --- |
| Master points $x_{m,i}$ | Monotonically increasing master positions |
| Slave points $x_{s,i}$ | Corresponding slave positions |
| Interpolation | Linear, cubic spline, or Hermite with velocity points |
| Cam type | Periodic (repeating) or non-periodic (one-shot) |
| Scaling | Master and slave scale factors applied at run time |
| Master and slave offsets | Phase and position shifts |

**Cam table example** (non-periodic, cycloidal rise then return, master period 360):

```text
i   master    slave
0     0.0      0.0
1    45.0      2.9
2    90.0     18.2
3   135.0     50.0   (midpoint)
4   180.0    100.0   (end of rise)
5   270.0    100.0   (dwell)
6   360.0      0.0   (return)
```

The values above are illustrative. Real tables use many more points for smooth interpolation; exact values come from the cam design tool.

#### Cam Engagement Modes

| Mode | Behavior |
| --- | --- |
| **Immediate** | Cam starts at the current master position with the current slave position as the cam origin (relative cam) |
| **Absolute** | Slave position is forced to the cam value; if it is away from the cam, a catch-up move is required |
| **Master-position-triggered** | Engagement when the master reaches a start position |
| **With blending** | Slave blends from its current motion onto the cam over a transition distance |

#### PLCopen Example (Structured Text)

```pascal
// Cam table defined in the engineering tool and referenced by ID
FB_Cam(Master             := Axis_M,
       Slave              := Axis_S,
       CamTableID         := CAM_TABLE_FILL,
       Execute            := bStartCam,
       Periodic           := TRUE,
       MasterAbsolute     := FALSE,   // relative master position
       SlaveAbsolute      := FALSE,   // relative slave position
       MasterOffset       := 0.0,
       SlaveOffset        := 0.0,
       MasterScaling      := 1.0,
       SlaveScaling       := 1.0,
       StartMode          := 0);      // vendor-specific: absolute, relative, or ramp-in

// Disengage after the current cycle completes
FB_CamOut(Slave := Axis_S, Execute := bStopCam);
```

Outputs: `InSync` (slave locked to cam), `EndOfProfile`, `Busy`, `Error`, `ErrorID`. Naming and the set of start modes differ between vendors and function block versions (for example `MC_CamIn`).

#### Cam Design Workflow

1. Define motion requirements: dwell positions, travel distances, timing windows, and required synchronous zones.
2. Choose the master variable (position of a line shaft, virtual master, or product index).
3. Select profile segments and boundary conditions (position, velocity, acceleration continuity).
4. Compute velocity and acceleration profiles at the maximum operating speed.
5. Check against drive and mechanical limits: peak velocity, peak acceleration, peak torque, RMS torque, jerk.
6. Verify with the motor-load inertia and thermal model.
7. Commission at reduced speed, then scale up while monitoring tracking error.

---

### Coordinated and Interpolated Motion

#### Path Interpolation

For linear interpolation from point $\mathbf{P}_0$ to $\mathbf{P}_1$ in $n$ dimensions with path length $L = \lVert \mathbf{P}_1-\mathbf{P}_0\rVert$ and scalar path parameter $s(t)\in[0,L]$:

$$\mathbf{P}(t) = \mathbf{P}_0 + \frac{s(t)}{L}(\mathbf{P}_1-\mathbf{P}_0)$$

All axes share one profile $s(t)$ (the **vector profile**) so that all arrive simultaneously. The limits are applied along the path: the vector velocity and acceleration are bounded such that no axis exceeds its own limit:

$$v_{path} \le \min_i \frac{v_{i,max}\,L}{|P_{1,i}-P_{0,i}|}$$

**Example**: a two-axis move with $\Delta x = 300\,\text{mm}$, $\Delta y = 400\,\text{mm}$ ($L = 500\,\text{mm}$), axis limits $v_{x,max} = 600\,\text{mm/s}$, $v_{y,max} = 500\,\text{mm/s}$:

- X-limited: $v_{path} \le 600 \cdot 500/300 = 1000\,\text{mm/s}$
- Y-limited: $v_{path} \le 500 \cdot 500/400 = 625\,\text{mm/s}$

The path velocity is capped at $625\,\text{mm/s}$ (Y-limited); the X axis runs at $625\cdot 0.6 = 375\,\text{mm/s}$.

#### Circular Interpolation

For a circular arc with radius $R$, center $(c_x,c_y)$, and angle $\theta(t)$:

$$x(t) = c_x + R\cos\theta(t), \qquad y(t) = c_y + R\sin\theta(t)$$

At constant path speed $v$, the centripetal acceleration is $a_c = v^2/R$, which bounds the feasible speed on tight arcs:

$$v \le \sqrt{a_{max}\,R}$$

#### Blending (Corner Rounding)

Stopping at every segment boundary wastes time; blending joins segments with a transition. Common strategies: maximum corner speed from deviation tolerance, parabolic blends, or spline smoothing. The deviation $\delta$ at a corner of interior angle change $\phi$ with a speed $v_c$ and acceleration limit $a$ is approximately

$$\delta \approx \frac{v_c^2}{2\,a}\cdot\frac{(1-\cos\phi)}{\sin(\phi/2)}\cdot\frac{1}{2} \quad \text{[Inference: simplified geometric approximation]}$$

In practice controllers expose blending as a tolerance or radius parameter rather than requiring this computation.

#### Look-Ahead

Look-ahead planning examines a buffer of upcoming segments, so that deceleration for an upcoming sharp corner starts early enough, and the controller does not rely on instantaneous stops. Buffer depth, segment length, and update rate determine how well high-speed small-segment paths (for example CAD-generated toolpaths) are executed.

#### Contour Error

Contour error $\epsilon_c$ is the distance from the actual position to the nearest point on the desired path. For small errors on a straight line at angle $\alpha$ from the X axis with axis tracking errors $e_x, e_y$:

$$\epsilon_c = -e_x\sin\alpha + e_y\cos\alpha$$

If the two axes have **mismatched** closed-loop dynamics, even small following errors produce a large contour error, because the two terms no longer cancel proportionally. Matching bandwidths (same $K_v$ in simplified loops) reduces contour error without reducing tracking error itself.

#### Following Error and Velocity Feedforward

For a position loop with velocity gain $K_v$ and no feedforward, the steady-state following error at constant velocity is:

$$e_{ss} = \frac{v}{K_v}$$

For $v = 500\,\text{mm/s}$ and $K_v = 50\,\text{s}^{-1}$, $e_{ss} = 10\,\text{mm}$. Velocity feedforward cancels most of this, with the residual set by the accuracy of the feedforward model. In multi-axis systems, following errors are only a problem if they differ between axes; matching $K_v$ across axes gives **equal following error ratios** and keeps the interpolated shape correct, while the whole path simply lags in time by $1/K_v$.

#### PLCopen Example (Coordinated Move, Part 4)

```pascal
// Group axes into a coordinate system (PLCopen Part 4 / vendor group object)
FB_GroupEnable(AxisGroup := Group1, Execute := bEnable);

// Linear move in Cartesian space
FB_MoveLinearAbs(AxisGroup    := Group1,
                 Execute      := bMove1,
                 Position     := [300.0, 400.0, 0.0],
                 Velocity     := 625.0,
                 Acceleration := 5000.0,
                 Deceleration := 5000.0,
                 Jerk         := 50000.0,
                 BufferMode   := 3);   // blending mode, vendor specific enumeration

// Circular move through a target with a circle center
FB_MoveCircularAbs(AxisGroup    := Group1,
                   Execute      := bMove2,
                   CircMode     := 1,           // 1 = border point, 2 = center
                   AuxPoint     := [150.0, 450.0, 0.0],
                   EndPoint     := [0.0, 400.0, 0.0],
                   PathChoice   := 0,
                   Velocity     := 400.0,
                   Acceleration := 4000.0,
                   Deceleration := 4000.0,
                   Jerk         := 40000.0);
```

Group block names (`MC_GroupEnable`, `MC_MoveLinearAbsolute`, `MC_MoveCircularAbsolute`) and `BufferMode` semantics are defined by PLCopen; availability depends on the controller.

---

### Gantry (Parallel) Axis Synchronization

A gantry has two or more motors driving one rigid or semi-rigid structure. Even small position difference between motors skews the structure.

#### Control Architectures

| Architecture | Description | Notes |
| --- | --- | --- |
| **Master/slave** | Slave follows master's command or actual position | Simple; slave must match master dynamics |
| **Parallel with common setpoint** | Both axes receive the same command and run independent loops | Mismatch in tuning causes skew |
| **Cross-coupled** | Skew (position difference) is fed back as a correction to both axes | Best at rejecting disturbances between axes |
| **Torque-coupled / dual-loop** | Shared position loop on a combined position estimate; torque split between motors | Used when motors are tightly coupled |

#### Skew Control

Define the skew $\delta = x_1 - x_2$ (possibly with a calibrated offset). A cross-coupled compensator adds a correction term to each axis:

$$u_1 = u_{1,ref} - K_c\,\delta, \qquad u_2 = u_{2,ref} + K_c\,\delta$$

with coupling gain $K_c$. A larger $K_c$ tightens the axes together but too large a value can excite the structure's torsional mode, so $K_c$ must be set below the first mechanical resonance of the gantry in torsion.

Set an **excessive skew limit**: if $|\delta|$ exceeds a mechanically safe threshold, the controller stops both axes. This protects the guides and bearings from binding.

#### Homing and Squaring

On startup, each motor is homed independently (or against hardstops), and a **squaring** procedure determines the offset between the two sides so that the beam is perpendicular. The measured offset is stored and applied as a constant in skew calculations.

---

### Registration and Phase Correction

In web and packaging machines, product position varies (print marks, film slip). A **registration sensor** detects a mark, and the slave axis shifts its phase to align the process to the mark.

#### Latch-Based Measurement

1. A touch probe or high-speed digital input on the drive latches the axis position at the instant the mark passes the sensor. The latched time stamp is $t_{latch}$, which is accurate to the sensor and input filter delay (commonly in the low microseconds).
2. The controller computes the position error $\Delta x_{reg} = x_{measured} - x_{expected}$.
3. A phase correction (offset) is applied to the slave relationship.

If the sensor has a fixed delay $t_d$, the true position at the event is corrected using the master velocity:

$$x_{true} = x_{latched} - v_m\,t_d$$

#### Phase Shift Application

| Method | Description |
| --- | --- |
| **Offset in gearing** | Slave position offset added with a velocity-limited ramp |
| **Cam shift (master offset)** | Master-side offset changes the phase of the cam |
| **Cam slave offset** | Slave-side offset shifts the slave profile |
| **Correction spread over multiple cycles** | Limits correction per cycle to avoid abrupt acceleration |

To avoid exciting the mechanics, limit the correction rate $\dot{x}_{corr}$ and apply a filter such as a first-order low-pass or a rate limiter. A simple proportional correction with gain $K_{reg}$ per detected mark:

$$\Delta x_{corr,k} = K_{reg}\,\Delta x_{reg,k}, \qquad 0 < K_{reg} \le 1$$

Values of $K_{reg}$ below 1 average out sensor noise, with a lag of about $1/K_{reg}$ marks to remove a persistent error.

---

### Tension and Winder Synchronization

Winders and unwinders couple a **line speed** with a **roll diameter** that changes during the process.

Roll angular velocity:

$$\omega_{roll} = \frac{v_{line}}{r(t)}$$

where $r(t)$ is the instantaneous radius. The effective gear ratio between the line master and the roll motor therefore changes continuously, and the controller must estimate or measure $r(t)$.

Diameter estimation from material thickness $t_h$ and revolutions (build-up):

$$r(t) = r_0 + \frac{t_h\,\theta(t)}{2\pi} \quad \text{(winding)}$$

Alternative: $r = v_{line}/\omega_{roll}$ computed directly when both are measured, with filtering and speed thresholds to avoid division by small values.

Tension $T$ relates to motor torque $\tau$ (ignoring friction and inertia effects):

$$T = \frac{\tau}{r}$$

Common tension control modes: **direct** (torque control with taper), **indirect** (speed trim with dancer or load cell feedback), and **speed with line-speed feedforward plus tension trim**. Inertia compensation (accounting for the changing roll inertia $J(r)$) is needed during acceleration:

$$\tau_{acc} = J(r)\,\dot{\omega}$$

with $J$ proportional to $r^4$ for a solid roll of constant material density and width (derived from $J = \tfrac{1}{2} m r^2$ and $m \propto r^2$) [Inference: idealized solid cylinder, ignores core].

---

### Synchronization Under Fault and Mode Change Conditions

#### Fault Behavior

| Fault | Typical required response |
| --- | --- |
| Slave axis fault while master running | Stop master in a coordinated fashion, or run to a safe state; avoid mechanical damage in coupled loads |
| Master fault | Stop slaves using a defined deceleration or switch to a different master |
| Loss of communication or sync | Drives fall back to a safe stop (e.g. quick stop, torque off with brake) |
| Excessive synchronization error | Raise fault and stop axes per configured category |
| Master encoder signal loss | Switch to virtual master or controlled stop |

Define the **stop category** per axis (for example safe torque off versus controlled stop) and the **stop coordination** (group stop, individual stop, or cascade), so that a failure does not leave one axis running against the other.

#### State Transitions

```mermaid
stateDiagram-v2
    [*] --> Standstill
    Standstill --> Synchronizing: Gear or cam engage
    Synchronizing --> Synchronized: Position locked within tolerance
    Synchronized --> Synchronizing: Phase shift or ratio change
    Synchronized --> Stopping: Disengage or stop request
    Synchronizing --> Stopping: Stop request
    Stopping --> Standstill: Axis at rest
    Synchronizing --> ErrorStop: Fault
    Synchronized --> ErrorStop: Fault or excessive sync error
    ErrorStop --> Standstill: Reset after fault cleared
```

#### Ratio and Cam Changes On the Fly

Changing a gear ratio abruptly causes a velocity step on the slave. Controllers handle this with either a ramped transition (limited acceleration) or by switching at a defined master position. For cams, switching between tables is typically done at a point where both tables have identical position and velocity (and ideally acceleration) at the master position of the switch. Otherwise a catch-up (blend) segment is required.

---

### Performance Analysis and Tuning

#### Matching Axis Dynamics

For axes to track a common reference with minimal relative error, their closed-loop transfer functions should be as similar as possible:

$$G_{cl,i}(s) \approx G_{cl,j}(s)$$

Approaches:

- Tune all axes to the same closed-loop bandwidth (detune the faster axes rather than speed up the slower ones where possible).
- Use model-based feedforward (velocity, acceleration, and, if known, friction) per axis so the feedback loop has little to do.
- Apply identical command filtering (for example notch or low-pass) to all axes, or compensate the phase difference.

#### Delay Alignment

If feedback devices or drive types differ (for example a drive with a 125 µs loop and one with a 250 µs loop), a delay of $\Delta T$ between axes causes a relative position error of $v\,\Delta T$ at speed. Compensate by advancing the faster-path axis command, or delaying it, by the estimated difference. This only works if the delay is stable and known.

#### Evaluating Synchronization Quality

| Metric | Computation | Notes |
| --- | --- | --- |
| **Max sync error** | $\max_t \lvert x_{s}(t) - f(x_m(t))\rvert$ | Reported in position units |
| **RMS sync error** | $\sqrt{\tfrac{1}{N}\sum_k e_k^2}$ | Characterizes steady noise |
| **Settling time after engage** | Time until error stays within tolerance | Depends on catch-up profile |
| **Contour error** | See contour error formula | Used for multi-axis path accuracy |
| **Torque ripple and peak** | Drive trace | Detects mechanical excitation by the sync action |

#### Trace-Based Tuning Workflow

1. Record master and slave commanded and actual positions at the cycle rate, with time stamps from the same clock.
2. Compute the synchronization error and plot against master position (for cams) or time.
3. Look for periodic error components that repeat at the master period (cam or mechanical eccentricity), versus random noise (feedback or network).
4. If error is proportional to $v_m$, suspect time delay or mismatched dynamics; if proportional to $a_m$ or $v_m^2$, suspect insufficient acceleration feedforward or mechanical limits.
5. Adjust feedforward gains, then loop gains, then filters, repeating at several line speeds.

---

### Implementation Example: Master-Slave Gearing with Phase Correction

The following portable Structured Text program implements a gear with a registration-based phase correction. It is a logic pattern, not tied to a specific vendor library. Variable names are illustrative.

```pascal
PROGRAM SyncGearWithRegistration
VAR
    // Inputs from the system
    bEnable          : BOOL;
    bMarkDetected    : BOOL;      // Rising edge when mark is seen
    rLatchedPosS     : LREAL;     // Slave position latched at the mark [units]
    rExpectedPosS    : LREAL;     // Expected slave position at the mark [units]

    // Configuration
    rKReg            : LREAL := 0.5;     // Correction gain 0..1
    rMaxCorrPerMark  : LREAL := 2.0;     // Max correction applied per mark [units]
    rSensorDelay     : LREAL := 0.0004;  // Sensor delay [s]
    rMasterVelocity  : LREAL;            // Filtered master velocity [units/s]

    // Working variables
    rError           : LREAL;
    rCorr            : LREAL;
    rPhaseOffset     : LREAL := 0.0;     // Accumulated phase offset [units]
    fbMarkTrig       : R_TRIG;
    bPhaseShiftBusy  : BOOL;

    // Motion function block instances (library specific)
    fbGear           : MC_GearIn;
    fbPhasing        : MC_Phasing;
END_VAR

fbMarkTrig(CLK := bMarkDetected);

IF bEnable THEN
    // Engage gearing (ratio 1:1 as example)
    fbGear(Master := Axis_M, Slave := Axis_S, Execute := TRUE,
           RatioNumerator := 1, RatioDenominator := 1,
           Acceleration := 3000.0, Deceleration := 3000.0, Jerk := 30000.0);

    IF fbMarkTrig.Q AND fbGear.InGear AND NOT bPhaseShiftBusy THEN
        // Compensate for known sensor delay using master velocity
        // (latched slave position already corresponds to the master-based relationship)
        rError := (rLatchedPosS - rExpectedPosS) - rMasterVelocity * rSensorDelay;

        // Proportional correction with saturation
        rCorr := rKReg * rError;
        IF rCorr >  rMaxCorrPerMark THEN rCorr :=  rMaxCorrPerMark; END_IF
        IF rCorr < -rMaxCorrPerMark THEN rCorr := -rMaxCorrPerMark; END_IF

        // Command a phase shift opposite to the measured error
        fbPhasing(Master := Axis_M, Slave := Axis_S, Execute := TRUE,
                  PhaseShift := -rCorr, Velocity := 50.0,
                  Acceleration := 500.0, Deceleration := 500.0, Jerk := 5000.0);
        rPhaseOffset := rPhaseOffset - rCorr;
        bPhaseShiftBusy := TRUE;
    END_IF

    IF bPhaseShiftBusy AND fbPhasing.Done THEN
        fbPhasing(Master := Axis_M, Slave := Axis_S, Execute := FALSE);
        bPhaseShiftBusy := FALSE;
    END_IF
ELSE
    fbGear(Master := Axis_M, Slave := Axis_S, Execute := FALSE);
END_IF
```

**Output** (illustrative trace for the first three marks with a constant 1.6-unit initial misregistration, $K_{reg}=0.5$):

```text
mark 1: error = +1.60 -> corr = -0.80 (phase shift applied)
mark 2: error = +0.80 -> corr = -0.40
mark 3: error = +0.40 -> corr = -0.20
mark 4: error = +0.20 -> corr = -0.10   (converging geometrically, ratio 0.5)
```

---

### Verification and Commissioning Checklist

| Step | Check |
| --- | --- |
| 1 | Confirm all devices share one time base and sync status is healthy |
| 2 | Verify identical cycle time and that the controller task is not overrunning |
| 3 | Check unit scaling, direction (sign), and ratio on each axis at low speed |
| 4 | Test virtual master first, then real master |
| 5 | Verify engage, disengage, stop, and fault behavior at standstill and at speed |
| 6 | Confirm peak velocity, acceleration, and torque for the cam or path at maximum line speed |
| 7 | Set synchronization error and following error limits with margin above observed values |
| 8 | Test loss of master, loss of communication, and emergency stop |
| 9 | Record baseline traces for later comparison |

---

### Common Pitfalls

- Choosing a floating-point gear ratio and allowing positional drift over long runs.
- Using the actual master position as a reference without filtering or latency compensation.
- Ignoring that cam slave acceleration scales with $v_m^2$ and commissioning only at low speed.
- Mismatched loop bandwidths between axes in a contouring or gantry system.
- Missing sync of latch events (touch probe or registration) with the time base, so measured position carries a timing error proportional to speed.
- Applying large phase corrections in one cycle, exciting machine resonance.
- No defined stop coordination, so one axis keeps running when its partner faults.
- Position rollover or modulo handling errors on endless axes (master and slave modulo lengths must be consistent with the ratio).

**Key Points**

- Synchronization requires both a common time base (sync event, latched feedback) and a correct kinematic relationship (gear, cam, interpolated path).
- Timing error turns into position error proportional to speed: $\epsilon_x = v\,\Delta t$.
- Integer gear ratios avoid cumulative drift; cams must be checked for acceleration at maximum master speed since $a_s \propto v_m^2$.
- Matching closed-loop dynamics across axes minimizes contour and synchronization error more effectively than minimizing each axis' own following error.
- Gantry axes need skew monitoring and cross-coupling, limited by the structure's torsional resonance.
- Registration and phase correction should be rate-limited and filtered.
- Define explicit engage, disengage, fault, and stop behavior for every synchronized group.

**Conclusion**

Multi axis synchronization combines deterministic timing, careful master-slave relationship design, matched servo dynamics, and defined fault handling. Gearing handles linear relationships, camming handles nonlinear ones, and coordinated motion handles geometric paths, while registration and tension control close the loop to the physical process. Success depends on checking the numbers (speed, acceleration, torque, timing budget) before commissioning and verifying with recorded traces afterward.

**Related Topics**

- PLCopen Motion Control function blocks (Parts 1, 2, 4, 5)
- Electronic cam design and polynomial profile synthesis
- Servo loop tuning: cascaded P/PI loops, feedforward, notch filters
- Industrial motion networks and Distributed Clocks / IEEE 1588
- Kinematic transformations (SCARA, delta, Cartesian, hexapod)
- Trajectory planning: S-curve, jerk limiting, look-ahead
- Cross-coupled control and contour error compensation
- Web handling, tension control, and diameter estimation
- Flying shear, rotary knife, and cut-to-length applications
- Safety functions for coupled axes (STO, SS1, SLS, SDI)
- Dual-loop (load-side) feedback and resonance suppression
- Motion diagnostics and high-speed trace analysis