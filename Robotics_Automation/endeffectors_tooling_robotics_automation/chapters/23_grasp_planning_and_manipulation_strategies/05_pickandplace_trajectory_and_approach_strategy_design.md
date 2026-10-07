## Pick-and-Place Trajectory and Approach Strategy Design


### Introduction and Scope

A **pick-and-place cycle** moves an item from a source location to a target location using an end-effector (parallel-jaw gripper, suction cup, or hybrid tool). The **tool center point (TCP)** is the reference frame at the working tip of the end-effector. The **grasp pose** is the TCP pose at which the item is held, normally produced by a grasp planner. A **path** is the geometric curve the TCP follows, with no timing. A **trajectory** is a path plus timing, meaning position, velocity, and acceleration as functions of time. **Approach strategy design** decides from which direction, along which path, and at what speed the tool enters the contact region, and how it leaves.

The design problem is to choose waypoints, motion types, and timing that minimize cycle time subject to physical and task constraints:

$$\min_{\xi,\,\{T_i\}} \; T_{\text{cycle}} = \sum_i T_i + T_{\text{dwell}} \quad \text{s.t.} \quad q(t)\in\mathcal{Q}_{\text{free}},\;\; |\dot q|\le\dot q_{\max},\;\; |\ddot q|\le\ddot q_{\max},\;\; |\dddot q|\le j_{\max},\;\; \tau(t)\le\tau_{\max},\;\; \text{hold}(t)\ \text{satisfied}$$

where $q(t)$ is the joint trajectory, $\mathcal{Q}_{\text{free}}$ is the collision-free configuration set, $\tau$ is joint torque, $T_{\text{dwell}}$ is gripper or vacuum actuation time, and $\text{hold}(t)$ means the grasp can resist the inertial and gravity loads at every instant.

**Key Points**

- A pick-and-place motion is not one trajectory. It is a sequence of segments with different goals: fast free-space transit, slow constrained approach, and guarded contact.
- Approach and retreat segments are short, straight, and validated along the tool's approach axis. Transit segments are long and optimized for speed.
- Timing is constrained by the robot's limits and also by the grasp's holding capacity and the contact uncertainty of the cell.
- Reported cycle times and success rates depend on the robot, tool, payload, and cell layout. Behavior may vary across installations.

### Cycle Anatomy and Phase Decomposition

#### Phases

| Phase | Motion type | Speed regime | Typical checks |
| --- | --- | --- | --- |
| 1. Transit to pre-grasp | Joint-space (PTP) or planner-generated | Fast | Collision-free, IK branch continuity |
| 2. Approach | Linear (Cartesian) along approach axis | Slow | Corridor clear, guarded stop conditions |
| 3. Grasp actuation | Stationary | None | Close time, vacuum build-up, verification |
| 4. Retreat (lift) | Linear, reverse of approach axis | Slow to moderate | Item extraction clear, payload updated |
| 5. Carry transit | Joint-space or planner-generated | Moderate (load-limited) | Attached item collision, holding limits |
| 6. Pre-place and place approach | Linear along place axis | Slow | Guarded contact or known height |
| 7. Release | Stationary | None | Release confirmed |
| 8. Depart | Linear, away from placed item | Slow to moderate | No drag of placed item |
| 9. Return or next pre-grasp | Joint-space | Fast | Next target known, scene changed |

```mermaid
flowchart TD
    A["Home or ready pose"] --> B["Transit to pre-grasp"]
    B --> C["Guarded linear approach"]
    C --> D{"Contact or target depth reached?"}
    D -- "No, timeout" --> R["Recovery: retreat and re-plan"]
    D -- Yes --> E["Actuate gripper or vacuum"]
    E --> F{"Grasp verified?"}
    F -- No --> R
    F -- Yes --> G["Update payload, linear lift"]
    G --> H["Carry transit to pre-place"]
    H --> I["Guarded linear place descent"]
    I --> J["Release and confirm"]
    J --> K["Linear depart"]
    K --> L{"Next item ready?"}
    L -- Yes --> B
    L -- No --> A
    R --> A
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" font-family="sans-serif" font-size="11">
<title>Pick-and-Place Path Waypoints, Side View (svg_diagram)</title>
<text x="390" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Pick-and-Place Path Waypoints (svg_diagram)</text>
<line x1="20" y1="300" x2="760" y2="300" stroke="currentColor" />
<rect x="150" y="270" width="60" height="30" rx="3" fill="none" stroke="currentColor" />
<rect x="550" y="270" width="60" height="30" rx="3" fill="none" stroke="currentColor" stroke-dasharray="4,3" />
<text x="180" y="318" text-anchor="middle" fill="currentColor">pick location</text>
<text x="580" y="318" text-anchor="middle" fill="currentColor">place location</text>
<circle cx="390" cy="70" r="5" fill="currentColor" />
<text x="400" y="66" fill="currentColor">home</text>
<circle cx="180" cy="190" r="5" fill="currentColor" />
<text x="168" y="186" text-anchor="end" fill="currentColor">pre-grasp</text>
<circle cx="180" cy="270" r="5" fill="currentColor" />
<text x="168" y="274" text-anchor="end" fill="currentColor">grasp</text>
<circle cx="180" cy="150" r="5" fill="currentColor" />
<text x="168" y="146" text-anchor="end" fill="currentColor">lift</text>
<circle cx="580" cy="190" r="5" fill="currentColor" />
<text x="568" y="186" text-anchor="end" fill="currentColor">pre-place</text>
<circle cx="580" cy="270" r="5" fill="currentColor" />
<text x="568" y="274" text-anchor="end" fill="currentColor">place</text>
<circle cx="580" cy="150" r="5" fill="currentColor" />
<text x="568" y="146" text-anchor="end" fill="currentColor">depart</text>
<path d="M385,72 C320,90 200,120 180,186" fill="none" stroke="currentColor" stroke-dasharray="6,4" marker-end="url(#arr4)" />
<path d="M186,150 C270,90 500,90 574,186" fill="none" stroke="currentColor" stroke-dasharray="6,4" marker-end="url(#arr4)" />
<path d="M586,150 C570,100 470,80 395,72" fill="none" stroke="currentColor" stroke-dasharray="6,4" marker-end="url(#arr4)" />
<line x1="174" y1="192" x2="174" y2="266" stroke="currentColor" stroke-width="2" marker-end="url(#arr4)" />
<line x1="186" y1="266" x2="186" y2="154" stroke="currentColor" stroke-width="2" marker-end="url(#arr4)" />
<line x1="574" y1="192" x2="574" y2="266" stroke="currentColor" stroke-width="2" marker-end="url(#arr4)" />
<line x1="586" y1="266" x2="586" y2="154" stroke="currentColor" stroke-width="2" marker-end="url(#arr4)" />
<text x="164" y="234" text-anchor="end" fill="currentColor">d_app</text>
<text x="196" y="214" fill="currentColor">d_ret</text>
<text x="564" y="234" text-anchor="end" fill="currentColor">d_place</text>
<text x="596" y="214" fill="currentColor">d_dep</text>
<line x1="60" y1="345" x2="100" y2="345" stroke="currentColor" stroke-dasharray="6,4" />
<text x="108" y="349" fill="currentColor">free-space transit (collision-aware planner)</text>
<line x1="380" y1="345" x2="420" y2="345" stroke="currentColor" stroke-width="2" />
<text x="428" y="349" fill="currentColor">linear guarded segment along the approach axis (offset sideways for legibility)</text>
<text x="390" y="370" text-anchor="middle" fill="currentColor">Approach and retreat share one axis in practice. Standoffs are d_app, d_ret, d_place, and d_dep.</text>
</svg>

**Key Points**

- Every contact event (grasp, place) is bracketed by a straight, slow, pre-validated segment. Only the segments between contact events use a general planner.
- Keeping the approach axis identical between pre-grasp and grasp makes the corridor verification exact and repeatable.

### Frames, Waypoints, and Standoff Design

#### Transform Chain

A grasp detected or stored in one frame must be expressed in the robot base frame $\{B\}$. With a camera frame $\{C\}$, an object frame $\{O\}$, and the gripper (TCP) frame $\{G\}$:

$$T_{B,G}^{\text{grasp}} = T_{B,C}\; T_{C,O}\; T_{O,G}$$

where $T_{B,C}$ comes from hand-eye calibration (the fixed transform between camera and robot), $T_{C,O}$ is the estimated object pose, and $T_{O,G}$ is the grasp pose stored in the object frame.

For placing, the object must arrive at a desired pose $T_{B,O}^{\text{place}}$. Because the object is held at an in-hand offset $T_{G,O}$ (object pose in the TCP frame), the required TCP pose is:

$$T_{B,G}^{\text{place}} = T_{B,O}^{\text{place}}\,\big(T_{G,O}\big)^{-1}$$

If the item shifted in the grasp, $T_{G,O}$ differs from its nominal value and the placement error equals the in-hand error. Systems reduce this with in-hand measurement (a camera or laser scan during transit), with mechanical registration (pushing the item against a fixture), or with a compliant place strategy.

#### Standoff Poses

The **standoff** (or offset) poses lie along the tool's approach axis. With the gripper's $z$-axis as the approach direction:

$$T_{\text{pre}} = T_{\text{grasp}}\,\mathrm{Trans}(0,0,-d_{\text{app}}), \qquad T_{\text{lift}} = T_{\text{grasp}}\,\mathrm{Trans}(0,0,-d_{\text{ret}})$$

The same construction gives pre-place and depart poses from the place pose, with distances $d_{\text{place}}$ and $d_{\text{dep}}$.

#### Choosing the Standoff Distance

$$d_{\text{app}} \ge \max\big(h_{\text{clear}},\; \delta_z + \delta_{\text{margin}},\; d_{\text{align}}\big)$$

- $h_{\text{clear}}$: distance needed for the tool (including cables and sensors) to clear the tallest neighboring obstacle or container rim at the pre-grasp pose.
- $\delta_z$: depth uncertainty along the approach axis (perception and calibration), so a pose that is too deep is not reached blindly at speed.
- $\delta_{\text{margin}}$: extra allowance for the approach speed ramp.
- $d_{\text{align}}$: distance needed for the arm to settle onto the approach axis after the transit segment, including any blend.

A standoff that is too short risks collisions and overshoot. One that is too long wastes slow-speed travel, because the approach segment is usually the slowest part of the cycle.

#### Lateral Tolerance

For a parallel-jaw gripper the lateral alignment error at the grasp must fit in the finger clearance:

$$e_{\text{lat}} \le \frac{w_{\text{open}} - w_{\text{obj}}}{2} - \delta_{\text{margin}}$$

For example, with a jaw opening of 80 mm and an object width of 60 mm, the half-gap is 10 mm, and the usable tolerance is what remains after subtracting the margin. The error sources that consume it are perception error, calibration error, robot repeatability, and path-tracking error.

**Key Points**

- Standoff poses are derived from the grasp pose rather than chosen independently, so a change in the grasp pose moves the whole corridor.
- Compliant tools (spring-loaded or flexible suction cups, soft fingers) relax the lateral and depth tolerances, but they do not remove the need for a clear corridor.

### Approach Strategy Design

#### Strategy Catalog

| Strategy | Approach axis | Use when | Main constraint |
| --- | --- | --- | --- |
| Vertical (top-down) | World $-z$ | Items on an open surface with top access | Finger clearance, item height variation |
| Tilted | Direction within a cone around the preferred axis | Vertical corridor blocked, item near a wall | Tool tilt limit (suction normal tolerance), wrist reach |
| Lateral (side) | Near-horizontal | Shelves, totes with open sides, low overhead clearance | Side clearance, wrist orientation at reach |
| Slide-under or scoop | Shallow angle, then lift | Flat thin items lying on a surface | Needs thin or compliant fingers and surface contact |
| Push-then-grasp | Planar push, then a standard approach | Singulating items or freeing items against walls | Contact-model uncertainty, push may disturb neighbors |
| Visual-servoed | Closed-loop along the approach | Pose uncertainty larger than tolerance | Sensor latency, tool occluding the view |
| Guarded (contact-terminated) | Any, with force or vacuum sensing | Height uncertainty | Sensor quality, stopping distance |

```mermaid
flowchart TD
    S["Grasp pose and scene"] --> A{"Vertical corridor clear?"}
    A -- Yes --> V["Top-down approach"]
    A -- No --> B{"Tilted corridor within tool tilt limit?"}
    B -- Yes --> T["Tilted approach from approach-cone sample"]
    B -- No --> C{"Side access available?"}
    C -- Yes --> L["Lateral approach along free side"]
    C -- No --> D{"Item movable without damage?"}
    D -- Yes --> P["Push or slide to expose a graspable pose"]
    D -- No --> X["Reject candidate or request re-perception"]
```

#### Approach-Cone Sampling

Instead of a single axis, sample directions $\hat a$ within a half-angle $\alpha_{\max}$ of the preferred axis $\hat a_0$:

$$\angle(\hat a,\hat a_0)\le\alpha_{\max}$$

and keep the ones whose swept corridor is collision-free and whose IK solution exists at both the pre-grasp and the grasp pose. For suction tools, $\alpha_{\max}$ is bounded by the cup's tilt tolerance for forming a seal. For parallel-jaw tools it is bounded by finger geometry and by the direction in which the fingers can still straddle the item. A parallel-jaw grasp is symmetric under a $180^\circ$ rotation about the approach axis, so both orientations should be tried to find an IK solution without a wrist flip.

#### Approach Speed Design

Speed along the approach is limited by the stopping distance on contact. Under a guarded stop with controller latency $t_{\text{lat}}$ and stopping deceleration $a_{\text{stop}}$, the overtravel after a contact is detected is:

$$x_{\text{over}} = v\,t_{\text{lat}} + \frac{v^{2}}{2a_{\text{stop}}}$$

For example, $v = 0.05\,\text{m/s}$, $t_{\text{lat}} = 0.02\,\text{s}$, and $a_{\text{stop}} = 2\,\text{m/s}^2$ give $x_{\text{over}} = 1.0 + 0.625 = 1.625\,\text{mm}$. The approach speed is chosen so that $x_{\text{over}}$ stays below the compliance stroke of the tool or the depth the item can tolerate.

**Key Points**

- Prefer the simplest direction that clears the corridor. Tilted and lateral approaches cost reachability and IK robustness.
- Approach speed and standoff length trade off: a faster approach allows a shorter slow segment only if the stopping distance and depth uncertainty permit it.
- Re-perception from a closer viewpoint during the approach (visual servoing) can tighten tolerances, but the tool must not occlude the view.

### Place Strategy Design

#### Placement Types

| Type | Description | Key design choice |
| --- | --- | --- |
| Open placement | Lower onto a flat surface | Height known or contact-detected |
| Stack or palletize | Place on top of previously placed items | Stack height from item dimensions or measurement, pattern offsets |
| Pocketed placement | Tray, slot, or fixture | Lateral tolerance, funnel or chamfer features |
| Insertion | Peg-in-hole or snap fit | Compliance, search strategy, force limits |
| Drop or toss | Release from height | Item robustness, landing tolerance |
| Conveyor or moving target | Place onto a moving belt | Velocity matching (see the conveyor section) |

#### Height Handling

- **Open-loop height**: compute the place height from the known surface and item dimensions, plus a small clearance $\epsilon$:

$$z_{\text{place}} = z_{\text{surface}} + h_{\text{item,below TCP}} + \epsilon$$

This is fast but assumes accurate calibration and item height.

- **Guarded placement**: descend at a contact speed $v_c$ until a force or vacuum-change threshold triggers, then release. This absorbs height uncertainty at the cost of a slower final approach.
- **Stacking**: measure or track the stack height, since accumulated errors compound layer by layer.

#### Compliance and Search for Insertion

- Mechanical compliance (remote-center-compliance devices, floating tool mounts) or active compliance (impedance or admittance control) absorbs lateral and angular errors of a few millimeters or degrees.
- When the position error exceeds the clearance, a **search pattern** (spiral or raster in the plane perpendicular to insertion) under a small axial force is used. The search radius should cover the expected error distribution, for example two to three standard deviations [Inference: depends on the error distribution].
- Chamfers and funnel features on the fixture enlarge the capture region at almost no cost.

#### Release Strategy

- Release only after the item is supported or at a known safe height.
- For suction, release with a vacuum-off plus a short blow-off pulse, and wait for the pressure to equalize before retreating, so the item is not lifted off by residual adhesion.
- Begin the depart with a slow initial lift to avoid dragging the placed item or neighbors (sticky surfaces, liners, labels).

**Key Points**

- Placement error is the sum of in-hand offset error, robot and calibration error, and (for guarded placement) the contact-detection latency.
- The place pose should be designed with an offset standoff just like the grasp, so the last segment is a verified straight descent.

### Motion Primitives and Path Types

| Primitive | TCP path | Joint-space behavior | Risks | Typical use |
| --- | --- | --- | --- | --- |
| Joint move (PTP) | Not straight, depends on joint interpolation | Linear in joint space, all joints arrive together | Sweeps an unpredictable Cartesian path | Long transit in free space |
| Linear move (LIN) | Straight line, constant or controlled orientation | IK at every sample | Singularities, joint limits, IK branch change | Approach, retreat, insertion |
| Circular move (CIRC) | Arc through three points | IK at every sample | Same as LIN | Rounded corners, arc paths |
| Spline or via-point | Smooth curve through waypoints | IK at every sample | Overshoot between waypoints | Smooth transit through several waypoints |
| Blended sequence | Corner-rounded lines or joint moves | Mixed | Corner cutting | Reduced cycle time in free space |
| Planner-generated | Collision-free curve | Planner's choice | Variable planning time, needs smoothing | Cluttered transit |

For linear moves, the robot must have a valid, continuous IK solution along the whole line. Two individually valid IK solutions can lie on different branches (elbow up versus down, wrist flipped), and a straight Cartesian path between them is infeasible. Checking the path at sampled points for branch continuity, joint-limit margin, and distance to singularities is essential. A common dexterity indicator is the **manipulability measure**, where $J(q)$ is the manipulator Jacobian (the matrix relating joint velocity to end-effector velocity):

$$w(q) = \sqrt{\det\big(J(q)\,J(q)^{\top}\big)}$$

This measure tends to zero at singularities, and candidates whose approach passes near small $w$ are penalized or rejected.

### Trajectory Generation and Time Parameterization

#### Path and Time Scaling

A geometric path $\gamma(s)$ with $s\in[0,1]$ becomes a trajectory through a time-scaling function $s(t)$:

$$q(t)=\gamma\big(s(t)\big), \qquad \dot q = \gamma'(s)\,\dot s, \qquad \ddot q = \gamma'(s)\,\ddot s + \gamma''(s)\,\dot s^{2}$$

The limits on $\dot q$, $\ddot q$, and torque turn into bounds on $\dot s$ and $\ddot s$ at each point of the path. Algorithms for time-optimal path parameterization (for example TOPP-RA) find the fastest $s(t)$ that satisfies them.

#### Rest-to-Rest Profiles

For a rest-to-rest move over a scalar distance $D$ (joint angle, Cartesian length, or rotation angle) in time $T$, write $\tau=t/T$ and $x(t)=D\,s(\tau)$.

| Profile | $s(\tau)$ | Peak velocity | Peak acceleration | Continuity notes |
| --- | --- | --- | --- | --- |
| Cubic | $3\tau^{2}-2\tau^{3}$ | $1.5\,D/T$ | $6\,D/T^{2}$ | Acceleration jumps at the ends |
| Quintic (minimum jerk) | $10\tau^{3}-15\tau^{4}+6\tau^{5}$ | $\tfrac{15}{8}D/T\approx1.875\,D/T$ | $\tfrac{10}{\sqrt3}D/T^{2}\approx5.77\,D/T^{2}$ | Zero velocity and acceleration at the ends |
| Trapezoidal velocity | Piecewise quadratic and linear | Set by $v_{\max}$ | Set by $a_{\max}$ | Acceleration steps, jerk is unbounded at switching |
| Double-S (jerk-limited) | Seven-phase piecewise | Set by $v_{\max}$ | Set by $a_{\max}$ | Bounded jerk, smoother, slightly slower |

The double-S profile has seven phases: jerk up, constant acceleration, jerk down, cruise, jerk down, constant deceleration, and jerk up. Bounded jerk reduces excitation of structural and tool vibration, which matters for long or flexible tools and for loosely held items.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 330" width="620" height="330" font-family="sans-serif" font-size="11">
<title>Velocity Profiles for Equal Distance and Time (svg_diagram)</title>
<text x="310" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Velocity Profiles (svg_diagram)</text>
<line x1="60" y1="260" x2="480" y2="260" stroke="currentColor" />
<line x1="60" y1="260" x2="60" y2="50" stroke="currentColor" />
<text x="66" y="56" fill="currentColor">speed</text>
<text x="470" y="278" fill="currentColor">time</text>
<text x="56" y="276" text-anchor="end" fill="currentColor">0</text>
<text x="460" y="276" text-anchor="middle" fill="currentColor">T</text>
<polyline points="60,260 160,153.33 360,153.33 460,260" fill="none" stroke="currentColor" stroke-dasharray="6,4" />
<polyline points="60,260 100,240.56 140,198.56 180,154.16 220,121.76 260,110 300,121.76 340,154.16 380,198.56 420,240.56 460,260" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="146" fill="currentColor">trapezoid peak = 1.33 D/T</text>
<text x="275" y="104" fill="currentColor">minimum-jerk peak = 1.875 D/T</text>
<line x1="500" y1="90" x2="530" y2="90" stroke="currentColor" stroke-dasharray="6,4" />
<text x="536" y="94" fill="currentColor">trapezoid</text>
<line x1="500" y1="110" x2="530" y2="110" stroke="currentColor" stroke-width="2" />
<text x="536" y="114" fill="currentColor">min-jerk</text>
<text x="310" y="312" text-anchor="middle" fill="currentColor">Both curves cover the same distance D in the same time T. The trapezoid uses an acceleration phase of T/4.</text>
</svg>

#### Minimum Durations Under Limits

For a trapezoidal profile with limits $v_{\max}$ and $a_{\max}$:

$$T=\frac{D}{v_{\max}}+\frac{v_{\max}}{a_{\max}}\quad\text{if } D\ge\frac{v_{\max}^{2}}{a_{\max}},\qquad T=2\sqrt{\frac{D}{a_{\max}}}\quad\text{otherwise (triangular profile)}$$

For a minimum-jerk profile, the smallest duration that respects both limits is:

$$T_{\min}=\max\!\Big(\frac{15}{8}\,\frac{D}{v_{\max}},\;\sqrt{\frac{10}{\sqrt3}\,\frac{D}{a_{\max}}}\Big)$$

For long, velocity-limited moves, the trapezoid approaches $D/v_{\max}$ while minimum jerk needs about $1.875\,D/v_{\max}$. The minimum-jerk formula is therefore a conservative duration estimate relative to a trapezoidal or double-S profile with the same limits.

#### Multi-Axis Synchronization

For joint-space moves, each joint $i$ has its own minimum time $T_i$ from its distance and limits. All joints then share the slowest duration and the same scalar $s(\tau)$:

$$T=\max_i T_i, \qquad q_i(t)=q_{i,0}+s(t/T)\,\Delta q_i$$

Every joint starts and stops together and follows a straight line in joint space. For Cartesian moves, the limiting quantity is the maximum of the translation time and the rotation time, each computed from its own limits, with the same $s(\tau)$ applied to position and orientation.

#### Orientation Interpolation

Orientation between two unit quaternions $q_0,q_1$ is interpolated by spherical linear interpolation (SLERP), which follows the shortest rotation at constant angular speed in $s$:

$$q(s)=\frac{\sin\big((1-s)\Omega\big)}{\sin\Omega}\,q_0+\frac{\sin(s\Omega)}{\sin\Omega}\,q_1,\qquad \Omega=\arccos(q_0\cdot q_1)$$

If $q_0\cdot q_1<0$, one quaternion is negated first so the shorter of the two possible rotations is used. The rotation angle between the two poses is $2\Omega$.

#### Multi-Waypoint Smoothing

When a sequence of via-points must be passed without stopping, cubic splines (continuous velocity and acceleration at each via-point) or B-splines are common. Splines can overshoot between waypoints, so the smoothed path must be re-checked for collisions. Approach and retreat segments are kept as straight lines and are not spline-smoothed.

**Key Points**

- Time scaling is separable from the path: the geometric path is validated once for collisions, then timed under the limits.
- Use the tighter of the robot limits and the holding limits (see the next sections) when choosing $a_{\max}$ for loaded segments.
- Jerk limits cost some time but reduce vibration and wear. The value depends on tool flexibility and item security [Inference: determine by measurement on the actual cell].

### Blending and Corner Rounding

Stopping at every waypoint wastes time. **Blending** (also called zone, approximation, or fly-by) lets the TCP round a corner between two segments without stopping, at the price of departing from the exact corner point.

For two straight segments meeting at a corner with turn angle $\varphi$ (zero for straight-through), a circular fillet that starts and ends at tangent length $d$ from the corner has:

$$R=\frac{d}{\tan(\varphi/2)},\qquad \delta=d\,\tan\!\Big(\frac{\varphi}{4}\Big),\qquad v_{\max}=\sqrt{a_c\,R}$$

where $R$ is the fillet radius, $\delta$ is the distance from the corner point to the rounded path (the corner-cutting deviation), and $v_{\max}$ is the speed limit from a centripetal acceleration bound $a_c$. These formulas assume an ideal circular blend. Real controllers use vendor-specific blend shapes and zone definitions, so behavior may vary.

Design rules for blends:

- **Do not blend through contact poses.** The grasp and place poses are stop points. Blends are for free-space corners such as the lift-to-transit and transit-to-pre-place corners.
- **Keep the deviation inside the clearance**: $\delta\le c_{\text{clear}}$ at every blended corner, where $c_{\text{clear}}$ is the free distance to obstacles at that corner.
- **Keep the tangent length inside the segments**: $d\le \tfrac12 L_{\text{shorter}}$ for the two adjacent segments, so blends do not overlap.
- **Preserve the corridor**: do not let a blend at the pre-grasp pose enter the approach corridor off-axis. Either stop at the pre-grasp or ensure the robot is aligned with the approach axis before it passes the standoff.

### Payload, Holding Limits, and Dynamics

#### Dynamics and Payload

Joint torques follow the rigid-body model:

$$\tau = M(q)\,\ddot q + C(q,\dot q)\,\dot q + g(q) + J^{\top}F_{\text{ext}}$$

where $M$ is the inertia matrix, $C\dot q$ the Coriolis and centrifugal terms, $g$ the gravity torque, and $F_{\text{ext}}$ the external wrench at the tool. Picking an item changes the mass, center of mass, and inertia at the tool. The robot controller's payload parameters should be updated after the grasp is verified and restored after release. A controller with an out-of-date payload model underestimates required torques, which can cause tracking error, protective stops, or degraded collision-detection sensitivity. The planner's collision model must also attach the item to the tool so the carried geometry is kept clear of obstacles.

#### Holding Limits

The grasp must be able to supply the force the item needs to follow the TCP. With gravity $\mathbf g=(0,0,-9.81)\,\text{m/s}^2$ and TCP acceleration $\mathbf a$, the required force is:

$$\mathbf f_{\text{req}} = m(\mathbf a-\mathbf g)$$

**Parallel-jaw friction grasp.** Acceleration components in the plane of the finger pads are resisted by friction, and the component along the closing axis is resisted by the finger normal force. With friction coefficient $\mu$, per-finger normal force $F_n$, and a safety factor $\text{SF}$:

$$\big\|\mathbf f_{\text{req},t}\big\| \le \frac{2\,\mu\,F_n}{\text{SF}}$$

**Suction grasp.** With vacuum differential $\Delta P$, cup area $A=\pi d^{2}/4$, and a derating factor $\eta\le1$ for leaks and surface conditions:

$$\mathbf f_{\text{req}}\cdot\hat n\;\le\;\frac{\eta\,\Delta P\,A}{\text{SF}}$$

where $\hat n$ points along the cup axis away from the item. Suction resists pull-off much better than shear, and an item whose center of mass is offset from the cup axis by a vector $\mathbf r$ loads the cup with a moment $\|\mathbf r\times\mathbf f_{\text{req}}\|$, which cups tolerate poorly. Shear and moment capacities must be established by testing on the actual item and surface [Inference].

The resulting acceleration limits feed back into the $a_{\max}$ of loaded segments. In the worked example below, a gripper with these parameters can accelerate a 0.5 kg item upward at only $2.19\,\text{m/s}^2$ with the stated safety factor, so the lift segment's acceleration limit must be below that.

**Orientation constraints.** Some items (open liquid containers, cups of loose material, items that must stay upright) restrict tool tilt during the carry. Options are holding the orientation constant along a Cartesian path, limiting tilt with a path constraint in the planner, or lowering accelerations enough to limit slosh.

**Key Points**

- Holding capacity, not robot torque, is often the real acceleration limit for carry segments.
- Update the payload after the grasp is verified, and restore it after the release is confirmed.
- Safety factors should cover friction variability, surface contamination, and unmodeled impulses from blend transitions.

### Collision-Free Planning Across Segments

The pick is decomposed so each segment gets the cheapest adequate method:

- **Approach and retreat** are straight lines along the approach axis. They are validated by sweeping the open gripper geometry along the line in steps small enough not to tunnel through thin obstacles. If $\Delta s$ is the translation between samples, $\Delta\theta$ the rotation between samples, and $r_{\max}$ the largest distance from the TCP to any point on the tool, the conservative displacement bound is:

$$\Delta s + r_{\max}\,\Delta\theta \;\le\; \delta_{\text{margin}}$$

- **Transit** segments use a collision-aware planner. Sampling-based planners (RRT-Connect, PRM variants) are flexible. Optimization-based planners (CHOMP, STOMP, TrajOpt-style) give smooth paths but can get stuck in local minima without a good initial guess. GPU-parallel trajectory optimizers can reduce planning latency [Inference: depends on hardware and scene]. For fixed cells, precomputed or cached transit paths between fixed waypoints are often the most reliable choice.
- **Collision geometry** must include the tool at its commanded opening, cables, cup bellows, sensors, and the carried item once it is attached. The target item is excluded from collision checks only for the final closing motion.
- **Unknown space** from occluded or missing depth must not be treated as free. Conservative treatment, extra clearance, or a second viewpoint reduces risk.
- **Margin budget**: a practical clearance combines independent error sources, for example $\delta_{\text{margin}}\gtrsim k\sqrt{\sigma_{\text{calib}}^{2}+\sigma_{\text{sense}}^{2}+\sigma_{\text{repeat}}^{2}}$ with $k$ often 2 to 3 [Inference: assumes roughly independent Gaussian errors].

Checks are ordered cheapest first: IK at pre-grasp and grasp, joint-limit margins, the linear approach sweep, the retreat sweep, and only then the free-space plan. If no candidate yields a plan, a recovery action (re-scan, alternate grasp, nudge) replaces repeating the same failing query.

### Guarded Execution, Verification, and Release

#### Guarded Motion

- **Slow zones**: reduce speed near clutter and inside containers, where perception uncertainty and contact risk are highest, and restore speed after the retreat clears the rim.
- **Contact detection**: joint torque or current monitoring, a wrist force-torque sensor, or tool-integrated sensing stops the motion when a threshold is exceeded.
- **Stop-at-depth**: for suction or guarded placement, descend until a vacuum change or force threshold is reached rather than to a fixed depth from perception alone.
- **Timeouts and travel limits**: every guarded move has a maximum travel and a maximum duration, so a missing contact cannot drive the tool through the surface.

#### Grasp Verification

| Signal | Applies to | Indicates |
| --- | --- | --- |
| Finger position | Parallel-jaw | Object present (width greater than fully closed) and plausible size |
| Motor current or grip force | Parallel-jaw | Sufficient grip force reached |
| Vacuum pressure or flow | Suction | Seal formed and acceptable leak rate |
| Wrist force/torque (weight) | Both | Item of plausible mass held, no second item dragged along |
| Vision after lift | Both | Item visible in tool, or container inspected for a dropped item |

Verify after a short lift and again early in the carry, because a marginal grasp can pass static checks and fail under acceleration.

#### Release Verification

Confirm release before departing: the gripper reaches its open position, vacuum is lost, or the wrist force-torque sensor shows the weight transferred. A failed release followed by a fast depart can drag the item off its target or damage it.

### Cycle-Time Engineering

The cycle time is the sum of motion and dwell components:

$$T_{\text{cycle}} = \sum_i T_i + T_{\text{close}} + T_{\text{open}} + T_{\text{settle}}$$

and the effective throughput, with success probability $p_s$ per attempt, is:

$$\text{PPH}_{\text{eff}}=\frac{3600}{T_{\text{cycle}}}\,p_s$$

Main levers:

1. **Skip the home pose.** Go from the depart pose directly to the next pre-grasp pose when the next pick is known. In the worked example below, this replaces two transits totaling about 1.70 s with one of about 1.01 s under the same limits, saving roughly 0.69 s per cycle.
2. **Blend free-space corners**, subject to the deviation and overlap rules above.
3. **Overlap actuation with motion.** Start opening the gripper or building vacuum during the last part of the approach, and begin the release actuation as the tool reaches the place standoff, if that is safe for the item.
4. **Overlap perception and planning with motion.** Scan and plan the next pick while the arm is carrying or placing, as soon as it is out of the camera's field of view.
5. **Shorten the slow segments** by reducing standoff distances to what the uncertainty budget allows, and by raising approach speed where stopping distance permits.
6. **Choose IK solutions for continuity**, so wrist flips and large joint swings do not dominate the transit time.
7. **Sequence multiple targets** to reduce total travel when a cell has several items to pick or several places to fill, which is a traveling-salesman-like ordering problem solved by heuristics.
8. **Precompute fixed transit paths** and replay them, which removes planning time from the critical path.

Raising $p_s$ is as valuable as speeding up. Failed attempts consume full cycles, so moving from $p_s=0.90$ to $0.98$ raises effective throughput by about 9% with no speed change.

### Moving Targets and Conveyor Picking

When items move on a conveyor with velocity $\mathbf v_c$ (measured by an encoder), the object position in the robot frame at time $t$ is predicted from the detection time $t_{\text{det}}$:

$$\mathbf p_{\text{obj}}(t)=\mathbf p_{\text{det}}+\mathbf v_c\,(t-t_{\text{det}})$$

The intercept time $t^{*}$ must satisfy $t^{*}\ge t_{\text{now}}+T_{\text{reach}}\big(\mathbf p_{\text{obj}}(t^{*})\big)$, which is solved iteratively, because the reach time depends on where the item will be. The approach is most simply planned in the conveyor frame, so the relative motion is the same as for a stationary item. At the grasp instant, the TCP velocity in the base frame must match $\mathbf v_c$ to avoid a relative-velocity impact. The vision, network, and controller latencies enter the prediction directly, so timestamps and encoder synchronization need to be precise. Picks that would occur outside the robot's workspace window on the belt are skipped or passed to a downstream robot.

### Worked Example 1: Segment Timing for a Full Pick-and-Place Cycle

This example builds the waypoint set from a grasp pose and a place pose using standoffs, assigns motion modes with different limits, and computes minimum-jerk durations (translation and rotation), then verifies peak speed and acceleration on the approach. Library behavior (NumPy) may vary by version, and the outputs below are the expected results for these parameters.

```python
import numpy as np

V_COEF = 15.0 / 8.0             # peak |s'|  of the minimum-jerk profile
A_COEF = 10.0 / np.sqrt(3.0)    # peak |s''| of the minimum-jerk profile

def min_jerk(tau):
    tau = np.clip(tau, 0.0, 1.0)
    return 10 * tau**3 - 15 * tau**4 + 6 * tau**5

def duration(dist, v_max, a_max):
    """Shortest rest-to-rest minimum-jerk duration for a scalar displacement."""
    if dist <= 1e-12:
        return 0.0
    return max(V_COEF * dist / v_max, np.sqrt(A_COEF * dist / a_max))

def rot_angle(R0, R1):
    c = (np.trace(R0.T @ R1) - 1.0) / 2.0
    return float(np.arccos(np.clip(c, -1.0, 1.0)))

def segment_time(T0, T1, lim):
    L = float(np.linalg.norm(T1[:3, 3] - T0[:3, 3]))
    th = rot_angle(T0[:3, :3], T1[:3, :3])
    t = max(duration(L, lim["v"], lim["a"]),
            duration(th, lim["w"], lim["alpha"]))
    return L, th, t

def pose(xyz, yaw_deg):
    """Tool z-axis points down (approach = world -z); yaw rotates about world z."""
    y = np.radians(yaw_deg)
    Rz = np.array([[np.cos(y), -np.sin(y), 0.0],
                   [np.sin(y),  np.cos(y), 0.0],
                   [0.0,        0.0,       1.0]])
    T = np.eye(4)
    T[:3, :3] = Rz @ np.diag([1.0, -1.0, -1.0])
    T[:3, 3] = xyz
    return T

def standoff(T, d):
    """Offset a pose backward along its own approach (z) axis by d."""
    Tn = T.copy()
    Tn[:3, 3] = T[:3, 3] - d * T[:3, 2]
    return Tn

D_APP, D_RET, D_PLACE, D_DEP = 0.10, 0.12, 0.08, 0.08

T_home  = pose([0.30,  0.00, 0.45],  0)
T_grasp = pose([0.40,  0.10, 0.02],  0)
T_place = pose([0.10, -0.35, 0.05], 90)

wp = [("home",      T_home),
      ("pre_grasp", standoff(T_grasp, D_APP)),
      ("grasp",     T_grasp),
      ("lift",      standoff(T_grasp, D_RET)),
      ("pre_place", standoff(T_place, D_PLACE)),
      ("place",     T_place),
      ("depart",    standoff(T_place, D_DEP)),
      ("home",      T_home)]

LIMITS = {   # v [m/s], a [m/s^2], w [rad/s], alpha [rad/s^2]
    "transit":  dict(v=1.00, a=4.0, w=3.0, alpha=10.0),
    "carry":    dict(v=0.80, a=3.0, w=3.0, alpha=10.0),
    "approach": dict(v=0.15, a=0.5, w=1.0, alpha=5.0),
    "retreat":  dict(v=0.25, a=1.0, w=1.0, alpha=5.0),
}
modes = ["transit", "approach", "retreat", "carry", "approach", "retreat", "transit"]

total = 0.0
for (n0, T0), (n1, T1), m in zip(wp[:-1], wp[1:], modes):
    L, th, t = segment_time(T0, T1, LIMITS[m])
    total += t
    print(f"{n0 + '->' + n1:<18s}{m:<9s}L={L:.3f} m  rot={np.degrees(th):5.1f} deg  T={t:.3f} s")
print(f"total motion time: {total:.3f} s")

# Check the approach segment: mid-time position, peak speed, and peak acceleration
T0, T1 = wp[1][1], wp[2][1]
L, _, t = segment_time(T0, T1, LIMITS["approach"])
p_mid = T0[:3, 3] + min_jerk(0.5) * (T1[:3, 3] - T0[:3, 3])
print(f"mid-time position: {p_mid[0]:.3f} {p_mid[1]:.3f} {p_mid[2]:.3f}")
print(f"peak speed {V_COEF * L / t:.3f} m/s, peak accel {A_COEF * L / t**2:.3f} m/s^2")
```

**Output**

```text
home->pre_grasp   transit  L=0.359 m  rot=  0.0 deg  T=0.720 s
pre_grasp->grasp  approach L=0.100 m  rot=  0.0 deg  T=1.250 s
grasp->lift       retreat  L=0.120 m  rot=  0.0 deg  T=0.900 s
lift->pre_place   carry    L=0.541 m  rot= 90.0 deg  T=1.268 s
pre_place->place  approach L=0.080 m  rot=  0.0 deg  T=1.000 s
place->depart     retreat  L=0.080 m  rot=  0.0 deg  T=0.680 s
depart->home      transit  L=0.515 m  rot= 90.0 deg  T=0.982 s
total motion time: 6.799 s
mid-time position: 0.400 0.100 0.070
peak speed 0.150 m/s, peak accel 0.370 m/s^2
```

The approach segment is limited by its speed cap (peak speed equals 0.150 m/s), while the carry transit is limited by speed and the return transit is limited by the $90^\circ$ wrist rotation rather than by translation. If the home pose is skipped and the robot goes straight from the depart pose to the next pre-grasp pose (same limits, $L\approx0.541\,\text{m}$, $90^\circ$ rotation), the combined two transits of about 1.70 s become one transit of about 1.01 s. Adding gripper open and close dwell times gives the full cycle time.

### Worked Example 2: Holding-Limited Acceleration and Blend Geometry

This example computes the vertical and horizontal acceleration limits implied by the grasp, then the fillet radius, corner-cutting deviation, and speed limit for blends of different turn angles. Both are simplified models for design estimates.

```python
import numpy as np

G = 9.81

def gripper_limits(m, mu, fn, sf, n_contacts=2):
    cap = n_contacts * mu * fn / sf                      # usable friction force (N)
    a_up = cap / m - G                                   # vertical: load = m (g + a)
    a_h = np.sqrt(max((cap / m) ** 2 - G ** 2, 0.0))     # horizontal: load = m sqrt(g^2 + a^2)
    return a_up, a_h

def suction_limit(m, dp, d_cup, eta, sf):
    area = np.pi * d_cup ** 2 / 4.0
    cap = eta * dp * area / sf                           # usable axial (pull-off) force (N)
    return cap / m - G

def blend(phi_deg, d, a_c):
    """Circular fillet between two lines: turn angle phi, tangent length d."""
    phi = np.radians(phi_deg)
    r = d / np.tan(phi / 2.0)
    dev = d * np.tan(phi / 4.0)
    v = np.sqrt(a_c * r)
    return r, dev, v

au, ah = gripper_limits(m=0.5, mu=0.4, fn=15.0, sf=2.0)
print(f"gripper: a_up_max = {au:.2f} m/s^2, a_horizontal_max = {ah:.2f} m/s^2")
print(f"suction: a_up_max = {suction_limit(0.5, 40e3, 0.030, 0.5, 2.0):.2f} m/s^2")

for phi in (45, 90, 120):
    r, dev, v = blend(phi, d=0.030, a_c=2.0)
    print(f"turn {phi:3d} deg: R = {r * 1000:5.1f} mm, deviation = {dev * 1000:5.2f} mm, v_max = {v:.3f} m/s")
```

**Output**

```text
gripper: a_up_max = 2.19 m/s^2, a_horizontal_max = 6.91 m/s^2
suction: a_up_max = 4.33 m/s^2
turn  45 deg: R =  72.4 mm, deviation =  5.97 mm, v_max = 0.381 m/s
turn  90 deg: R =  30.0 mm, deviation = 12.43 mm, v_max = 0.245 m/s
turn 120 deg: R =  17.3 mm, deviation = 17.32 mm, v_max = 0.186 m/s
```

For the 0.5 kg item, the lift segment's acceleration limit in Example 1 ($1.0\,\text{m/s}^2$) is below both vertical limits, and the carry limit ($3.0\,\text{m/s}^2$) is below the gripper's horizontal limit. Sharper corners have a smaller fillet radius and a lower speed limit, so a blend saves time mainly on gentle turns. The suction numbers cover only the axial direction. Shear and eccentric loads need separate testing.

### Failure Modes and Mitigation

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Tool strikes item or container during approach | Standoff too short, corridor not swept, calibration offset | Sweep the open tool along the axis, larger margin, guarded descent |
| Overshoot on contact | Approach speed too high for stopping distance | Reduce speed or increase compliance, verify $x_{\text{over}}$ |
| Item slips or drops during carry | Acceleration exceeds holding limit, payload mismatch | Limit accelerations from holding capacity, update payload, verify grasp early in the carry |
| Item swings or sloshes | High jerk, flexible tool, loose item | Jerk-limited profile, lower acceleration, orientation constraint |
| Linear move aborts mid-path | IK branch change, joint limit, singularity | Validate IK along the path, choose a different approach direction or wrist orientation |
| Placed item offset or tilted | In-hand shift, calibration error | In-hand measurement, mechanical registration, compliant placement |
| Item dragged on depart | Adhesion, late release, fast depart | Confirm release, slow first lift, vacuum blow-off |
| Blend cuts into obstacle | Deviation larger than clearance | Reduce zone size or stop at that waypoint |
| Protective stop or tracking error on loaded moves | Payload parameters wrong | Set and restore payload with the grasp state |
| Cycle time above target | Sequential perception and planning, slow standoffs, unnecessary homing | Overlap perception, tune standoffs, skip home, precompute transits |
| Repeated failure at the same location | Systematic calibration or geometry error | Recalibrate, re-measure place pose, log failures by location |

### Commissioning and Validation

1. **Verify calibration and tool geometry**: check TCP definition, hand-eye calibration, and place-location calibration with a known target, and record the residual errors to size the margins.
2. **Jog-validate the waypoints** at low speed with no item, checking that the approach axis is what the model assumes.
3. **Dry-run the full cycle** with reduced speed and then full speed, logging tracking error, joint torque, and peak accelerations.
4. **Characterize the grasp**: measure holding failure thresholds by increasing acceleration with real items, then set the acceleration limits with a safety factor.
5. **Tune approach and place strategies**: adjust standoffs, approach speeds, contact thresholds, and release dwell on real items.
6. **Stress test**: run long sequences with item and position variation, and record success rate, cycle-time distribution, and failure categories.
7. **Regression-test**: store representative scenes and waypoint sets, and replay them when limits, blends, or tool geometry change.
8. **Safety review**: collaborative or shared-space operation requires a risk assessment and appropriate guarding or monitoring under applicable robot safety standards (for example the ISO 10218 and ISO/TS 15066 documents) [Unverified: check current editions and regional requirements]. Trajectory design does not replace safety-rated functions.

### Tooling Notes

- **Motion frameworks**: MoveIt 2 provides Cartesian-path computation for linear segments and OMPL-based planners for free-space motion. The Pilz industrial motion planner provides PTP, LIN, and CIRC primitives with blend sequences. Available planners and options change between versions, so consult current documentation.
- **Online trajectory generation**: jerk-limited generators such as Ruckig produce time-optimal, jerk-limited trajectories from arbitrary states, which is useful for replanning and reactive motion. Time-optimal path parameterization libraries (TOPP-RA) apply velocity and acceleration limits to a fixed geometric path.
- **Industrial controllers**: most expose joint and linear moves with a blend or zone parameter, plus payload and TCP configuration. Zone semantics differ by vendor, so blending behavior should be measured, not assumed.
- **Collision checking and geometry**: FCL, octree and signed-distance-field maps, and Open3D or trimesh for geometry processing.
- **Logging**: record waypoints, segment times, stop reasons, contact thresholds, and outcomes for every cycle. These logs are the main input for tuning standoffs, speeds, and limits.

**Conclusion**

Pick-and-place trajectory design is the decomposition of one cycle into segments with different goals: fast collision-aware transit between slow, straight, pre-validated approach and retreat segments along the tool's approach axis. The standoff poses, derived from the grasp and place poses, define the corridors that are verified and the points where the robot stops or transitions. Timing comes from the robot's velocity, acceleration, and jerk limits, and equally from the grasp's holding capacity, the stopping distance on contact, and the allowed corner deviation of blends. Payload updates, guarded contact, and verification of grasp and release make the cycle robust to imperfect calibration and perception, while overlapping perception with motion, skipping unnecessary homing, blending free-space corners, and raising the success rate reduce the effective cycle time. The right strategy depends on the tool, the item, the tolerance budget, and the cost of a failed pick.

**Related Topics**

- Grasp planning and candidate ranking for parallel-jaw and suction tools
- Inverse kinematics branches, singularities, and redundancy resolution
- Time-optimal path parameterization and jerk-limited trajectory generation
- Collision checking with signed distance fields and swept volumes
- Hand-eye calibration and TCP calibration
- Force-torque sensing, impedance and admittance control for guarded contact
- Peg-in-hole insertion, compliance devices, and search strategies
- Vibration suppression and input shaping
- Conveyor tracking and moving-target interception
- Palletizing patterns and stack-height tracking
- In-hand pose estimation and regrasp strategies
- Robot cell safety and collaborative operation standards

**Next Steps**

- Extend the timing code to use a trapezoidal or double-S profile and compare the predicted segment times against the minimum-jerk estimates for the same limits.
- Add an IK-continuity and joint-limit check along each linear segment, and log which segments fail most often.
- Measure holding failure thresholds for a real item set, then derive segment acceleration limits from the measurements.
- Add a blend at the lift-to-carry corner and verify that the corner-cutting deviation stays within the measured clearance.
- Implement an overlap schedule that starts gripper actuation before the tool arrives, and quantify the cycle-time saving and any change in success rate.