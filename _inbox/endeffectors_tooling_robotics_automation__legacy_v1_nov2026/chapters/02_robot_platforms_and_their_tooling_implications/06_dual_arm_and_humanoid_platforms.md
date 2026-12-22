## Dual Arm and Humanoid Platforms


### Definition and Scope

A **dual-arm robot** has two manipulators on a common base or torso, normally controlled in a coordinated way. A **humanoid robot** has a human-like body plan: torso, head, two arms with hands, and usually two legs. For end-effector and tooling engineers, both platform classes share one defining property. The robot has **two tool channels operating in one workspace**, often on the same workpiece, and the tools must be designed, calibrated, and sequenced together.

Key terms used throughout this reference:

- **Bimanual**: the capability to use two arms or hands on a task.
- **Tool Center Point (TCP)**: the reference frame at the working point of a tool, used for motion planning and force control.
- **Closed kinematic chain**: a loop formed when both arms rigidly hold one object, so the arms constrain each other through it.
- **Whole-body control**: a control approach that treats legs, torso, arms, and hands as one dynamic system, which is typical for humanoids.

#### Coupling Regimes

| Regime | Description | Example | Tooling Consequence |
| --- | --- | --- | --- |
| **Independent** | Two arms do separate tasks in a shared space | Two pick stations served by one torso | Collision avoidance only. Tools are selected independently. |
| **Coordinated (loosely coupled)** | Arms act on the same workpiece through separate contacts, linked only through the workpiece | One arm holds a housing while the other inserts a screw | Roles are asymmetric (holder and processor). Reaction loads pass through the holder's grip. |
| **Cooperative (tightly coupled)** | Both arms rigidly grasp one object, forming a closed chain | Two-handed lift of a tray or panel | Internal forces exist. Calibration, synchronization, and compliance dominate the design. |

**Key Points**

- Tooling decisions depend on the coupling regime more than on the platform type.
- Payload ratings on these platforms are usually per arm and include the end-effector.
- Humanoids add whole-body balance, so tool mass and reaction forces affect stability, not only joint torque.

### Historical Background

- **1973**: WABOT-1 (Waseda University) is commonly cited as an early full-scale humanoid with two arms and hands.
- **1996–2000**: Honda P2 and ASIMO matured bipedal walking. Their hands remained limited in dexterity.
- **2000s**: Japanese vendors introduced dual-arm industrial robots intended to substitute for people at human-designed workstations (for example the Yaskawa Motoman SDA series and Kawada Nextage).
- **2010**: The PR2 (Willow Garage) became a widely used mobile dual-arm research platform.
- **2012**: Baxter (Rethink Robotics) introduced compliant dual-arm manipulation with series elastic actuators.
- **2013**: Atlas (hydraulic) was developed for the DARPA Robotics Challenge.
- **2015**: ABB YuMi (IRB 14000) introduced a collaborative dual-arm robot for small-parts assembly.
- **2019 onward**: Commercial bipedal platforms for logistics appeared (for example Agility Robotics Digit).
- **2022–2024**: Tesla Optimus prototypes, ALOHA and Mobile ALOHA (low-cost learned bimanual manipulation), and an electric Atlas were announced.
- **2025–2026**: Multiple vendors (Figure, Apptronik, Unitree, 1X, UBTech, and others) pursued pilots and early deployments, with learned foundation-model controllers. [Unverified: pilot scope, volumes, and deployment status change quickly and vary by vendor.]

### Platform Taxonomy

| Category | Examples | Typical Payload per Arm | Tooling Interface | Notes |
| --- | --- | --- | --- | --- |
| Integrated fixed dual-arm, collaborative | ABB YuMi IRB 14000 | ~0.5 kg | Integrated servo and vacuum gripper options, with air and signals routed through the arm | Small-parts assembly, very mass-limited tools |
| Integrated fixed dual-arm, industrial | Yaskawa Motoman SDA series, Kawada Nextage | Up to ~10 kg (SDA10F) | Standard or vendor hands, wrist and head cameras | Humanoid-like torso, shared controller |
| Two single arms on a shared frame | Two UR, FANUC CRX, Franka, or Kinova arms | 3–30 kg depending on model | Standard ISO 9409-1 flanges | Calibration and synchronization are the integrator's burden |
| Low-cost research bimanual | ALOHA (two follower and two leader arms) | Under ~1 kg [approximate] | Parallel grippers with custom fingers | Teleoperation and imitation-learning data collection |
| Mobile dual-arm | PR2, TIAGo++, Mobile ALOHA | ~1–2 kg class | Parallel grippers | Base motion adds disturbance and calibration drift |
| Wheeled upper-body humanoid | Rollin' Justin (DLR) and several commercial platforms | Varies | Anthropomorphic hands | Avoids bipedal balance, retains human-scale reach |
| Legged humanoid | Atlas (electric), Digit, Optimus, Figure, Apollo, Unitree G1 and H1, NEO | Vendor claims of roughly 2–25 kg total carry [Unverified] | Proprietary hand and wrist interfaces | Balance-limited, whole-body control |

**Key Points**

- Specifications of legged humanoids change with each hardware generation. Treat any published figure as a snapshot and check the vendor's current documentation.
- Most humanoid wrists use vendor-specific interfaces rather than the ISO 9409-1 flange common on industrial arms.

### Mechanical and Kinematic Architecture

#### Degrees of Freedom

- **Arms**: 6-DOF arms reach any pose within the workspace. 7-DOF arms add one redundant DOF, used for elbow placement, joint-limit avoidance, and self-collision avoidance.
- **Torso/waist**: 0–3 DOF. It extends the shared workspace and lets both arms orient toward the task.
- **Head/neck**: 0–3 DOF for cameras, which matters for eye-to-hand perception.
- **Hands**: from 1 DOF (parallel gripper) to roughly 20 or more (anthropomorphic).
- **Legs** (legged humanoids): typically 6 DOF each.

For two 7-DOF arms rigidly holding one object, the closed chain imposes 6 constraints on the relative pose of the two TCPs. Ignoring torso DOF, the remaining mobility is:

$$14 - 6 = 8$$

That is 6 DOF of object motion plus 2 DOF of internal self-motion (one redundant DOF per arm).

#### Bimanual Workspace Overlap

For two arms with shoulder separation $d$ and reach $R$, the farthest point on the centerline that both can reach at shoulder height is:

$$x_{max} = \sqrt{R^2 - \left(\frac{d}{2}\right)^2}$$

**Example**: $R = 0.6$ m, $d = 0.4$ m gives $x_{max} = \sqrt{0.36 - 0.04} \approx 0.566$ m. Tool length extends each arm's reach but reduces dexterity near the body, so bimanual tasks are usually placed in the central overlap zone at a comfortable height.

#### Actuation Approaches

| Approach | Used On | Tooling Relevance |
| --- | --- | --- |
| Harmonic drive with brakes | Fixed dual-arm robots, many cobots | Precise, brake-held poses, limited backdrivability |
| Series elastic actuators | Baxter-class robots | Intrinsic compliance and force sensing, lower bandwidth and accuracy |
| Quasi-direct-drive or low-ratio proprioceptive actuators | Many legged humanoids and research arms | Backdrivable, good contact transparency, higher thermal load when holding torque |
| Linear actuators (ball or roller screw) | Some humanoid limbs and hands | High force density, packaging constraints |
| Hydraulic | Earlier Atlas generations | Very high power density, plumbing and maintenance burden |

#### Collision Modeling

Self-collision checking must include the **tool and any held object**:

- Each tool contributes its own collision geometry (fingers, housings, cables).
- When an object is grasped, it must be attached to the gripper's link in the collision model, with the finger links allowed to touch it.
- Tool-to-tool, tool-to-arm, and tool-to-torso distances should be checked at the planning level and enforced by a safety layer where applicable.

### Cooperative Manipulation Theory

#### Absolute and Relative Task Coordinates

A common formulation describes the pair of TCP positions $p_1$ and $p_2$ with two derived quantities:

$$p_a = \frac{1}{2}(p_1 + p_2), \qquad p_r = p_2 - p_1$$

Here $p_a$ is the absolute (object-centered) position and $p_r$ is the relative position. Orientation has analogous absolute and relative definitions. Commanding $p_a$ moves the object. Commanding or holding $p_r$ controls how the hands relate to each other, which for a rigid grasp should remain constant.

#### Grasp Map and Internal Forces

Each arm applies a wrench $f_i = [F_i;\, M_i]$ at contact $i$, located at $r_i$ relative to the object frame. The net wrench on the object is $w = G f$, where $G = [G_1\; G_2]$ and:

$$G_i = \begin{bmatrix} I_3 & 0 \\ [r_i]_\times & I_3 \end{bmatrix}$$

The matrix $[r_i]_\times$ is the skew-symmetric cross-product matrix. The general solution splits into a part that produces the object wrench and a part that produces only internal force:

$$f = G^{+}w + (I - G^{+}G)\,\lambda$$

The second term lies in the null space of $G$. It produces squeezing and other **internal forces** that do no net work on the object. Internal force is needed to hold an object by friction, but uncontrolled internal force (from calibration or timing errors) loads the arms, the tools, and the object.

**Example**: Load Sharing Between Two Arms

```python
import numpy as np

def skew(r):
    return np.array([[0, -r[2], r[1]],
                     [r[2], 0, -r[0]],
                     [-r[1], r[0], 0]])

def grasp_block(r):
    G = np.eye(6)
    G[3:, :3] = skew(r)
    return G

r1 = np.array([-0.15, 0.0, 0.0])   # contact 1 relative to object frame (m)
r2 = np.array([ 0.15, 0.0, 0.0])   # contact 2
G = np.hstack([grasp_block(r1), grasp_block(r2)])   # 6 x 12

m, g = 4.0, 9.81
r_com = np.array([0.05, 0.0, 0.0])                  # CoM offset from the object frame
F = np.array([0.0, 0.0, m * g])                     # force the arms must supply (up)
w = np.hstack([F, np.cross(r_com, F)])              # wrench in the object frame

f = np.linalg.pinv(G) @ w                           # minimum-norm distribution
f1, f2 = f[:6], f[6:]
print(f"Min-norm  : arm 1 Fz = {f1[2]:.2f} N, My = {f1[4]:.2f} N*m | "
      f"arm 2 Fz = {f2[2]:.2f} N, My = {f2[4]:.2f} N*m")

fz2 = m * g * (r_com[0] - r1[0]) / (r2[0] - r1[0])  # lever-arm solution (no contact moments)
fz1 = m * g - fz2
print(f"Lever-only: arm 1 Fz = {fz1:.2f} N | arm 2 Fz = {fz2:.2f} N")
```

**Output**



```
Min-norm  : arm 1 Fz = 19.48 N, My = -0.96 N*m | arm 2 Fz = 19.76 N, My = -0.96 N*m
Lever-only: arm 1 Fz = 13.08 N | arm 2 Fz = 26.16 N
```

**Key Points**

- The same object wrench can be split in many ways. The real split depends on the contact model. A pinch or point contact cannot transmit moment, so the lever-only split applies. A wrapped or multi-finger grasp can transmit moment, so the load shares more evenly.
- Tool design therefore decides how load is shared. Fingers that cannot carry moment load one arm far more than the other.

#### Payload Budget for a Two-Arm Lift

If each arm has rated payload $P$ (including its tool of mass $m_{tool}$) and the worst-case fraction of the object load carried by any single arm is $\rho$:

$$m_{obj,max} = \frac{P - m_{tool}}{\rho}$$

**Example**: $P = 5$ kg, $m_{tool} = 1.2$ kg.

- Perfect sharing ($\rho = 0.5$): $m_{obj,max} = 3.8 / 0.5 = 7.6$ kg.
- 70/30 sharing in the worst case ($\rho = 0.7$): $m_{obj,max} = 3.8 / 0.7 \approx 5.43$ kg.

This ignores dynamic loads and offset-CoM derating, which vendors typically apply in addition.

#### Friction Squeeze for a Two-Hand Hold

For an object squeezed between two flat pads (one per arm) with friction coefficient $\mu_f$, safety factor $S$, and acceleration $a$:

$$F_n \ge \frac{m\,(g + a)\,S}{2\,\mu_f}$$

**Example**: $m = 4$ kg, $a = 2$ m/s², $S = 2$, $\mu_f = 0.4$ gives $F_n \ge 4 \times 11.81 \times 2 / 0.8 \approx 118$ N per pad. A shape-matched cradle or lip carries part of the load by form closure and lowers the required squeeze.

### Control and Synchronization

#### Control Architectures

| Architecture | Description | Strength | Weakness |
| --- | --- | --- | --- |
| Centralized | One controller computes both arms' commands | Tight sync, a single time base | Single point of failure, vendor-specific |
| Decentralized (leader–follower) | One arm leads, the other follows through the measured motion or a shared object trajectory | Simple to retrofit onto two cobots | Follower lag creates internal force |
| Object-centered | Plan the object trajectory, then derive both arm targets | Natural for cooperative tasks | Depends on accurate grasp and base calibration |
| Hybrid position/force | Position control along some directions, force control along others | Suits hold-and-process tasks | Needs force sensing at the wrists or joints |
| Impedance at the object level | Desired compliance between object and environment, with internal force regulated separately | Robust to small errors | More tuning, requires a reliable dynamic model |

#### Object-Centered Target Generation

Targets for each arm follow from the object pose and the fixed grasp transforms, expressed in each arm's base frame:

$$^{B_i}T_{TCP_i} = \left(^{W}T_{B_i}\right)^{-1}\;{}^{W}T_{obj}\;{}^{obj}T_{g_i}$$

```python
# Cooperative motion from an object-frame trajectory (pseudocode-level Python)
for t, T_w_obj in object_trajectory:                     # 4x4 object poses in the world frame
    T1 = np.linalg.inv(T_w_B1) @ T_w_obj @ T_obj_g1      # arm 1 TCP target in its base frame
    T2 = np.linalg.inv(T_w_B2) @ T_w_obj @ T_obj_g2      # arm 2 TCP target in its base frame
    q1 = ik_arm1(T1, seed=q1_prev)
    q2 = ik_arm2(T2, seed=q2_prev)
    send_joint_targets(t, q1 + q2)                       # ONE timestamped command for both arms
    q1_prev, q2_prev = q1, q2
```

Any error in the base transforms $^{W}T_{B_1}$ or $^{W}T_{B_2}$ appears directly as relative pose error between the two hands.

#### Synchronization Error and Internal Force

If the two arms are out of step by $\Delta t$ while moving at speed $v$, the relative position error is $\Delta x = v\,\Delta t$. With an effective stiffness $k$ of the loop (object, grasp, tools, arm compliance):

$$F_{int} \approx k\,\Delta x$$

```python
def internal_force(k_n_per_mm, v_mps, dt_s):
    dx_mm = v_mps * dt_s * 1000.0
    return dx_mm, k_n_per_mm * dx_mm

for dt in (0.004, 0.001):
    dx, f = internal_force(20.0, 0.25, dt)
    print(f"dt = {dt*1000:.0f} ms: dx = {dx:.2f} mm, F_int = {f:.1f} N")
```

**Output**



```
dt = 4 ms: dx = 1.00 mm, F_int = 20.0 N
dt = 1 ms: dx = 0.25 mm, F_int = 5.0 N
```

**Example**: Calibration Error

A base-to-base calibration error of 0.5 mm in position and 0.2° in rotation, evaluated at a 0.3 m lever arm, gives about $0.5 + 0.3 \times 0.00349 \times 1000 \approx 1.55$ mm of relative error. With $k = 20$ N/mm, that produces about 31 N of internal force.

Adding compliant pads in series reduces the effective stiffness:

$$\frac{1}{k_{eff}} = \frac{1}{k_{rigid}} + \frac{1}{k_{pad,1}} + \frac{1}{k_{pad,2}}$$

With $k_{rigid} = 20$ N/mm and two 5 N/mm pads, $k_{eff} \approx 2.22$ N/mm, and the same 1.55 mm error produces about 3.4 N. The cost is lower positional accuracy of the held object.

**Key Points**

- Command both arms in one timestamped message or controller cycle, with a common time base (for example EtherCAT distributed clocks or IEEE 1588 time synchronization between controllers).
- Use compliance in the tooling (compliant pads, floating wrists) as a passive complement to force control.
- Re-calibrate base-to-base transforms after any relocation or collision.

### Tooling for Dual-Arm Platforms

#### Tool Pairing Patterns

| Pattern | Description | Example Tooling |
| --- | --- | --- |
| **Symmetric pair** | Identical tools on both arms for bulk or large-object handling | Two vacuum pads or two parallel grippers on a large panel |
| **Holder and processor** | One arm positions the workpiece, the other performs the process | Parallel gripper (holder) with screwdriver, dispenser, or inserter (processor) |
| **Holder and sensor** | One arm holds the part, the other carries an inspection camera or probe | Gripper plus wrist camera or contact probe |
| **Assist and manipulate** | One tool steadies or opens, the other places | Fingers that spread a bag or flex a cable while the other inserts a connector |
| **Hand and tool** | Anthropomorphic hand grasps a handheld tool | Humanoid hand holding a driver, scanner, or gun-type tool |

#### Example: Reaction Torque in a Vial-Capping Task

When one gripper holds a vial and the other twists a cap, the twisting torque $T$ must be reacted by friction at the holding gripper. For two pads on a cylinder of radius $r$:

$$T_{max} = 2\,\mu_f\,F_n\,r$$

so the required pad force with safety factor $S$ is:

$$F_n \ge \frac{T\,S}{2\,\mu_f\,r}$$

With $T = 0.3$ N·m, $S = 2$, $\mu_f = 0.5$, $r = 12$ mm: $F_n \ge 0.6 / 0.012 = 50$ N.

Options to reduce this squeeze force include anti-rotation features in the holder, form-closed vial cradles, and V-shaped finger geometry. A wrist force/torque sensor on the holder arm can measure the actual reaction torque and detect slip.

#### Per-Arm Tool Budgeting

1. Assign each arm its own payload, CoG, and TCP definition.
2. Budget tool mass against the **per-arm** rated payload. On a 0.5 kg-per-arm platform, a gripper can consume a large part of the payload.
3. Count I/O, air, and communication lines per arm and check the routing capacity of each wrist and forearm.
4. Define the handover and exclusion zones where both tools may enter the same volume.
5. Re-enter payload and CoG when a grasp changes the load significantly.

#### Tool Interfaces

- Fixed dual-arm robots often provide integrated signal and air routing through the arm and a standard or vendor flange at each wrist. Check the datasheet for tool I/O power limits.
- Two cobots on a shared frame use standard flanges (commonly ISO 9409-1) and standard tool changers, which allows conventional automatic tool exchange per arm.
- Humanoid wrists typically use proprietary mechanical, power, and communication interfaces. Interchangeable end-effectors, where offered, are vendor-specific. [Unverified: availability varies by platform and generation.]
- Common hand and gripper buses include CAN or CAN-FD, EtherCAT, RS-485, and USB. Choose a bus with enough bandwidth for tactile data.

#### Tool Changing

- Fixed dual-arm robots often keep tools permanently mounted because of payload limits, and use multi-function tools (for example a gripper with integrated vacuum) instead of changers.
- Dual-cobot cells can use per-arm automatic tool changers with docking stations placed so the two arms do not collide during an exchange.
- Humanoids generally rely on hand dexterity or whole-hand swaps, and keep tool docks sized and positioned for human-like reach.

### Humanoid-Specific Considerations

#### Whole-Body Dynamics

The floating-base dynamics of a humanoid are:

$$M(q)\ddot{q} + h(q,\dot{q}) = S^{T}\tau + \sum_i J_{c,i}^{T} f_{c,i}$$

Here $M(q)$ is the inertia matrix, $h$ contains Coriolis, centrifugal, and gravity terms, $S$ selects actuated joints, and $f_{c,i}$ are contact forces at feet and hands. A tool, carried object, or hand contact is an external wrench that must be balanced through the feet.

**Zero Moment Point (ZMP)**: the point on the ground where the net moment of contact forces has no horizontal component. Under the linear inverted pendulum approximation (constant CoM height $z_c$, negligible angular momentum):

$$p_x = x_c - \frac{z_c}{g}\ddot{x}_c$$

Stability requires the ZMP to remain inside the support polygon.

**Capture point** (a related quantity used to plan steps):

$$\xi = x_c + \dot{x}_c\sqrt{\frac{z_c}{g}}$$

#### Payload Shifts the Center of Mass

A load of mass $m_L$ held at horizontal distance $x_L$ from the robot's CoM moves the combined CoM by:

$$\Delta x_c = \frac{m_L\,x_L}{M + m_L}$$

#### Static Tool-Force Limits

For a humanoid of mass $m$ pushing or pulling with its hands at height $h$, with friction coefficient $\mu$ at the feet and distance $d$ from the CoM ground projection to the support-polygon edge in the tipping direction (simplified static model):

$$F_{slip} = \mu\,m\,g, \qquad F_{tip} = \frac{m\,g\,d}{h}$$

```python
def com_shift(m_robot, m_load, x_load):
    return m_load * x_load / (m_robot + m_load)

def push_limits(m_total, mu, h_hand, d_edge, g=9.81):
    w = m_total * g
    return mu * w, w * d_edge / h_hand      # slip limit, tip limit (N)

shift = com_shift(60.0, 10.0, 0.5)          # 60 kg robot, 10 kg load held 0.5 m ahead
half_foot = 0.11                            # CoM initially at mid-foot of a 0.22 m foot
print(f"CoM shift = {shift*1000:.1f} mm")
print(f"Remaining sagittal margin = {(half_foot - shift)*1000:.1f} mm")

slip, tip = push_limits(60.0, 0.6, 1.0, 0.11)
print(f"Slip limit = {slip:.1f} N, tip limit = {tip:.1f} N")
```

**Output**



```
CoM shift = 71.4 mm
Remaining sagittal margin = 38.6 mm
Slip limit = 353.2 N, tip limit = 64.7 N
```

**Key Points**

- In this simplified static model, tipping limits tool force far more than slip does. Real controllers widen the stance, lean, step, or brace to recover margin. The numbers are illustrative and not a substitute for a platform's dynamic model.
- Tools that need high reaction force (drilling, torque tightening, prying) are a poor match for a freestanding biped unless the task is braced or the stance is planned for it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Humanoid Load Shifts Center of Mass (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Humanoid Load Shifts Center of Mass (svg_diagram)</text>
<line x1="60" y1="244" x2="700" y2="244" stroke="#555555" stroke-width="2" />
<rect x="325" y="236" width="110" height="8" fill="#9bb7d4" stroke="#2a5d8f" stroke-width="1.5" />
<circle cx="380" cy="58" r="12" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<rect x="360" y="72" width="40" height="108" rx="8" fill="#e6f2dc" stroke="#4a7a2a" stroke-width="2" />
<line x1="370" y1="180" x2="370" y2="236" stroke="#4a7a2a" stroke-width="5" />
<line x1="390" y1="180" x2="390" y2="236" stroke="#4a7a2a" stroke-width="5" />
<line x1="400" y1="110" x2="606" y2="110" stroke="#4a7a2a" stroke-width="6" />
<rect x="606" y="94" width="48" height="32" rx="3" fill="#f3dede" stroke="#9a3a3a" stroke-width="2" />
<text x="630" y="114" text-anchor="middle" font-size="11" fill="#111111">10 kg</text>
<text x="515" y="94" text-anchor="middle" font-size="11" fill="#111111">load 0.5 m ahead of CoM</text>
<line x1="380" y1="125" x2="380" y2="236" stroke="#2a5d8f" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="416" y1="125" x2="416" y2="236" stroke="#9a3a3a" stroke-width="1.5" stroke-dasharray="5,4" />
<circle cx="380" cy="125" r="7" fill="#ffffff" stroke="#2a5d8f" stroke-width="2" />
<circle cx="416" cy="125" r="7" fill="#9a3a3a" stroke="#9a3a3a" stroke-width="2" />
<circle cx="70" cy="80" r="7" fill="#ffffff" stroke="#2a5d8f" stroke-width="2" />
<text x="86" y="84" font-size="12" fill="#111111">CoM, unloaded</text>
<circle cx="70" cy="104" r="7" fill="#9a3a3a" stroke="#9a3a3a" stroke-width="2" />
<text x="86" y="108" font-size="12" fill="#111111">CoM, with 10 kg load</text>
<rect x="62" y="122" width="16" height="8" fill="#9bb7d4" stroke="#2a5d8f" stroke-width="1.5" />
<text x="86" y="130" font-size="12" fill="#111111">Support polygon (foot)</text>
<line x1="416" y1="222" x2="435" y2="222" stroke="#333333" stroke-width="2" />
<line x1="416" y1="217" x2="416" y2="227" stroke="#333333" stroke-width="2" />
<line x1="435" y1="217" x2="435" y2="227" stroke="#333333" stroke-width="2" />
<text x="445" y="226" font-size="12" fill="#111111">remaining margin ≈ 39 mm to toe edge</text>
<line x1="380" y1="262" x2="416" y2="262" stroke="#333333" stroke-width="2" />
<line x1="380" y1="256" x2="380" y2="268" stroke="#333333" stroke-width="2" />
<line x1="416" y1="256" x2="416" y2="268" stroke="#333333" stroke-width="2" />
<text x="398" y="284" text-anchor="middle" font-size="12" fill="#111111">shift ≈ 71 mm</text>
<line x1="325" y1="302" x2="435" y2="302" stroke="#333333" stroke-width="2" />
<line x1="325" y1="296" x2="325" y2="308" stroke="#333333" stroke-width="2" />
<line x1="435" y1="296" x2="435" y2="308" stroke="#333333" stroke-width="2" />
<text x="380" y="324" text-anchor="middle" font-size="12" fill="#111111">Support polygon length 220 mm (scale 1 px = 2 mm)</text>
</svg>

#### Arm Torque Dominated by Distal Mass

For an arm held horizontally, the static shoulder torque is the sum of $m_i\,g\,r_i$ over each link, the hand, and the payload.

```python
G = 9.81
# (name, mass kg, distance from shoulder axis m), arm held horizontal
items = [("Upper arm", 1.5, 0.15), ("Forearm", 1.2, 0.44),
         ("Hand and wrist", 0.8, 0.66), ("Payload", 2.0, 0.68)]

total = 0.0
for name, m, r in items:
    t = m * G * r
    total += t
    print(f"{name}: {t:.2f} N*m")
print(f"Total: {total:.2f} N*m")
share = (items[2][1]*items[2][2] + items[3][1]*items[3][2]) * G / total
print(f"Hand + payload share: {share:.0%}")
```

**Output**



```
Upper arm: 2.21 N*m
Forearm: 5.18 N*m
Hand and wrist: 5.18 N*m
Payload: 13.34 N*m
Total: 25.91 N*m
Hand + payload share: 71%
```

**Key Points**

- The hand and payload account for about 71% of the shoulder torque in this illustration, although they are a small fraction of arm mass. Hand mass is therefore a primary design driver, and many humanoid designs move finger actuators into the forearm and drive the fingers through tendons or linkages.
- Moving mass proximally lowers shoulder torque and inertia but adds transmission complexity, friction, and wear.

#### Hand Design Strategies

| Strategy | Typical DOF | Actuation | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| Task-specific gripper or pad end-effector | 1–2 | Single actuator | Simple, robust, light, strong for totes, boxes, and bins | Not general-purpose |
| Underactuated multi-finger hand | ~6 active DOF with more joints | Linear actuators with linkages | Lower cost and weight, adaptive grasps | Limited in-hand manipulation |
| Fully actuated dexterous hand | ~16–24 DOF | Motors per joint or tendons | Highest dexterity, in-hand reorientation | Mass, cost, fragility, control complexity |
| Forearm-actuated tendon or linkage hand | ~11–22 DOF (claims vary by vendor) | Remote motors | Lighter hand, anthropomorphic form | Tendon wear, slack, calibration drift |

Notable hand platforms include the Shadow Dexterous Hand (roughly 20 actuated DOF), the Allegro Hand (16 DOF), LEAP Hand (16 DOF, low cost), Inspire-type hands (about 6 active DOF), and the Unitree Dex3-1 (three fingers, 7 DOF). Humanoid vendors have published widely varying hand DOF counts for their own hands. [Unverified: manufacturer figures and claims change between generations.]

**Hand Selection Metrics**

- Active DOF and total joint count
- Mass (hand and forearm actuators)
- Fingertip force and total grip force
- Open/close speed
- Backdrivability (affects both safety and holding behavior)
- Tactile and proprioceptive sensing
- Durability (cycle life, replaceable fingertip pads)
- Ingress protection and cleanability for the target environment

#### Backdrivable vs. Self-Locking Fingers

- **Backdrivable** fingers yield to contact and are safer to bump, but release a load if power is lost.
- **Self-locking** (non-backdrivable) fingers hold a grasp without power but cannot yield, so they transmit impact loads and can pinch.
- Choose per task, and add a mechanical or electrical hold if power-loss dropping would be hazardous.

#### Humanoid Hands Using Human Tools

Using handheld tools introduces a pose uncertainty that does not exist for a tool bolted to a flange. The tool-tip position is:

$$p_{tip} = p_{hand} + R_{hand}\,{}^{h}p_{tip}$$

where $^{h}p_{tip}$ (tool tip in the hand frame) changes with every grasp.

**Example**: A 5° angular error in how a 0.25 m tool sits in the hand moves the tip by about $0.25 \times \sin(5°) \approx 21.8$ mm. Practical remedies:

- Estimate the tool-tip pose after each grasp with a camera, or by touching a reference.
- Add robot-friendly features to handles (stops, flats, fiducials) so the grasp is repeatable.
- Prefer tool-docking positions that always present the tool in the same orientation.
- Use wrist or fingertip force sensing to detect slip and shift during use.

### Sensing and Perception

- **Head or torso cameras** (eye-to-hand) give a global view. **Wrist cameras** (eye-in-hand) give close-range alignment views for each tool.
- **Wrist force/torque sensors** on each arm measure reaction loads and internal force.
- **Tactile sensing** types include vision-based gel sensors, magnetic (Hall-effect) skins, and capacitive or piezoresistive arrays. These improve slip detection and contact localization but add data bandwidth and wiring.
- **Joint torque or motor-current estimates** support collision detection and compliance, and depend on correct payload and CoG settings.
- **Calibration** tasks include camera-to-arm transforms, base-to-base transforms, and tool-center-point calibration for each tool. A practical dual-arm method has one gripper hold a calibration target that the other arm's wrist camera observes, which provides a closed-loop measurement of the relative transform.

### Programming, Teleoperation, and Learning

#### Teleoperation

- **Leader–follower** arms (as in ALOHA) map joint-to-joint with a human-held leader.
- **VR or hand-tracking** teleoperation maps a human hand pose to the robot hand through retargeting.
- **Exoskeleton gloves** give finger-level input and, in some systems, force feedback.

Hand retargeting is commonly posed as an optimization over robot joint angles $q$:

$$\min_{q}\ \sum_i \left\| \alpha\,v_i^{human} - v_i^{robot}(q) \right\|^2 + \beta\,\|q - q_{prev}\|^2$$

subject to joint limits, where $v_i$ are vectors between fingertips and palm (or between fingertips), $\alpha$ is a scale factor, and $\beta$ penalizes jumps.

#### Learned Policies

Imitation learning methods (action chunking with transformers, diffusion policies) and vision-language-action models are used to train bimanual and humanoid behaviors from teleoperated demonstrations. Examples include ALOHA with ACT, Diffusion Policy, OpenVLA, π0, NVIDIA GR00T, and Figure's Helix. [Unverified: capability claims evolve quickly, and results depend on the task, data volume, and hardware.]

**Tooling impact on the action space**:

| Configuration | Arm DOF | Hand or Gripper DOF | Action Dimension |
| --- | --- | --- | --- |
| ALOHA-style (2 × 6-DOF arms, 2 parallel grippers) | 12 | 2 | 14 |
| Two 7-DOF arms with parallel grippers | 14 | 2 | 16 |
| Upper-body humanoid, 2 × 7-DOF arms, 2 × 6-DOF hands | 14 | 12 | 26 |
| Same with 2 × 16-DOF hands | 14 | 32 | 46 |
| 2 × 7-DOF arms, 3-DOF torso, 2-DOF neck, 2 × 22-DOF hands | 19 | 44 | 63 |

Hand DOF dominate the action dimension. Larger action spaces need more data, so choosing the simplest hand that the task allows reduces learning cost.

### Software Integration

#### MoveIt 2 Planning Groups (SRDF)

```xml
<group name="left_arm">
  <chain base_link="torso_link" tip_link="left_tool0"/>
</group>
<group name="right_arm">
  <chain base_link="torso_link" tip_link="right_tool0"/>
</group>
<group name="both_arms">
  <group name="left_arm"/>
  <group name="right_arm"/>
</group>
<group name="left_gripper">
  <joint name="left_finger_joint"/>
</group>
<group name="right_gripper">
  <joint name="right_finger_joint"/>
</group>
<end_effector name="left_hand" parent_link="left_tool0" group="left_gripper" parent_group="left_arm"/>
<end_effector name="right_hand" parent_link="right_tool0" group="right_gripper" parent_group="right_arm"/>
```

#### Single Trajectory Controller for Both Arms

Placing both arms' joints in one controller makes them follow one time base:

```yaml
controller_manager:
  ros__parameters:
    update_rate: 500
    both_arms_controller:
      type: joint_trajectory_controller/JointTrajectoryController

both_arms_controller:
  ros__parameters:
    joints: [left_joint_1, left_joint_2, left_joint_3, left_joint_4,
             left_joint_5, left_joint_6, left_joint_7,
             right_joint_1, right_joint_2, right_joint_3, right_joint_4,
             right_joint_5, right_joint_6, right_joint_7]
    command_interfaces: [position]
    state_interfaces: [position, velocity]
    allow_partial_joints_goal: false
```

Grippers and hands are normally commanded through separate gripper-action or hand controllers. The controller plugin name for a gripper action server differs between ROS 2 distributions, so check the documentation for the distribution in use.

**Key Points**

- Standard planners plan in joint space for the combined group. Closed-chain constraints between two moving arms are often not directly expressible as standard planning constraints. [Inference] A common workaround is the object-frame method shown earlier, in which the object path is planned first and both arms follow through IK.
- Attach grasped objects to the gripper link in the planning scene and list the fingertip links as allowed-touch links.
- Safety-rated speed, force, and zone limits belong in the safety controller. Software scaling in the planner does not replace them.

### Safety and Standards

#### Hazards Specific to Two-Arm and Humanoid Platforms

| Hazard | Cause | Mitigation |
| --- | --- | --- |
| Pinch or clamp between arms | Two arms close on a body part, with relative speeds adding | Rounded geometry, minimum gaps, speed limits near each other, force-limited tools |
| Tool-to-tool collision | Overlapping workspace | Collision model including tools and held objects, safety zones, tool-vs-tool exclusion |
| Dropped part on power or air loss | Normally-open gripper, backdrivable fingers | Self-locking or spring-closed holding, vacuum reservoirs |
| Uncontrolled internal force | Calibration or timing error | Compliance in tooling, internal-force monitoring |
| Falling robot (legged) | Loss of balance, power loss, or stop command | Fall zone, controlled-stop design, safe-fall or crouch strategies, exclusion zones |
| Hazardous handheld tool | Blade, torch, spindle held by a hand | Treat the tool as a non-collaborative hazard, apply guarding and tool-state interlocks |
| Stored energy in a heavy humanoid | Mass, limb speed, battery | Risk assessment based on mass and speed, safe stop and isolation procedures |

#### Stopping a Humanoid

For a fixed dual-arm robot, a safety stop such as Safe Torque Off (STO) with brakes is straightforward. For a legged humanoid, cutting actuator power can cause the robot to collapse. Safe-stop behavior therefore needs to be designed so the robot reaches a stable posture (for example a controlled crouch or sit) or reduces the hazard of a fall. [Inference: current practice and standardization are still developing, and approaches differ by vendor.]

#### Relevant Standards

| Standard | Relevance |
| --- | --- |
| ISO 10218-1 and ISO 10218-2 | Safety of industrial robots and robot systems, including multi-arm cells. Revised editions were published in 2025. [Unverified: national adoption status varies.] |
| ISO/TS 15066 | Collaborative operation and biomechanical limits for Power and Force Limiting (PFL) |
| ISO 12100 | Risk assessment and risk reduction |
| ISO 13849-1 and IEC 62061 | Functional safety of control systems |
| ISO 13482 | Safety of personal care robots (mobile servant, physical assistant, person carrier) |
| ISO/TR 20218-1 | Safety of end-effectors for industrial robots |
| ISO 9409-1 | Robot mechanical interface (flange) |
| ISO 25785-1 | Safety for industrial mobile robots with actively controlled stability, including legged robots. [Unverified: published status, scope, and edition should be confirmed.] |
| Regulation (EU) 2023/1230 | EU Machinery Regulation, applicable from 20 January 2027 |

Requirements and acceptance of these standards depend on jurisdiction and application, so confirm applicability with a qualified safety professional.

### Platform Selection Workflow

```mermaid
flowchart TD
    A["Define task, workpiece, environment"] --> B{"Both hands must act on one workpiece?"}
    B -- No --> C["Single-arm or two independent cells"]
    B -- Yes --> D{"Mobility or human-built environment required?"}
    D -- No --> E{"Payload per arm above about 5 kg?"}
    E -- No --> F["Integrated fixed dual-arm robot"]
    E -- Yes --> G["Two industrial or collaborative arms on a shared frame"]
    D -- Yes --> H{"Stairs or uneven floors to traverse?"}
    H -- No --> I["Wheeled mobile dual-arm manipulator"]
    H -- Yes --> J["Legged humanoid platform"]
    F --> K["Select tools per arm: roles, payload, fail-safe holding"]
    G --> K
    I --> K
    J --> K
    K --> L["Calibrate, validate force, balance, and stopping behavior"]
```

The 5 kg threshold in the diagram is an illustrative heuristic, and the real boundary depends on the specific products.

#### Architecture Trade-Offs

| Criterion | Integrated Dual-Arm | Two Cobots on a Shared Frame | Mobile Dual-Arm | Legged Humanoid |
| --- | --- | --- | --- | --- |
| Payload per arm | Low to medium | Medium to high | Low to medium | Low to medium |
| Calibration burden | Low (factory-calibrated) | High (integrator-calibrated) | Medium (base motion) | High (whole body) |
| Synchronization | Built in | Needs external coordination | Built in or add-on | Built in |
| Safety integration | Single system | Two safety controllers to integrate | Base plus arms | Balance plus arms |
| Environment flexibility | Fixed workstation | Fixed cell | Floors and aisles | Stairs and human-scale spaces |
| Tooling flexibility | Moderate | High (standard flanges, changers) | Moderate | Hand-dependent, proprietary |

The next diagram shows the roles and the required checks for a hold-and-process task.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Bimanual Hold-and-Process Tooling Roles (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Bimanual Hold-and-Process Tooling Roles (svg_diagram)</text>
<rect x="30" y="50" width="200" height="90" rx="6" fill="#dbe9f6" stroke="#2a5d8f" stroke-width="2" />
<text x="130" y="82" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Holder Arm</text>
<text x="130" y="102" text-anchor="middle" font-size="11" fill="#111111">Gripper + wrist F/T sensor</text>
<text x="130" y="120" text-anchor="middle" font-size="11" fill="#111111">Reacts process torque</text>
<rect x="300" y="60" width="160" height="70" rx="6" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<text x="380" y="88" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Workpiece</text>
<text x="380" y="108" text-anchor="middle" font-size="11" fill="#111111">Shared object frame</text>
<rect x="530" y="50" width="200" height="90" rx="6" fill="#e6f2dc" stroke="#4a7a2a" stroke-width="2" />
<text x="630" y="82" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Processor Arm</text>
<text x="630" y="102" text-anchor="middle" font-size="11" fill="#111111">Process tool (driver, dispenser)</text>
<text x="630" y="120" text-anchor="middle" font-size="11" fill="#111111">Applies process load</text>
<line x1="230" y1="95" x2="299" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arrA)" />
<line x1="530" y1="95" x2="461" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arrA)" />
<rect x="30" y="165" width="700" height="50" rx="6" fill="#fdf0d5" stroke="#b07a10" stroke-width="2" />
<text x="380" y="186" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Reaction path</text>
<text x="380" y="204" text-anchor="middle" font-size="11" fill="#111111">process tool torque → workpiece → holder grip (friction or form closure) → holder wrist → holder arm joints</text>
<rect x="32" y="240" width="224" height="70" rx="6" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="144" y="266" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">1. Relative calibration</text>
<text x="144" y="288" text-anchor="middle" font-size="11" fill="#111111">Base-to-base transform</text>
<rect x="268" y="240" width="224" height="70" rx="6" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="380" y="266" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">2. Shared time base</text>
<text x="380" y="288" text-anchor="middle" font-size="11" fill="#111111">Synchronized trajectories</text>
<rect x="504" y="240" width="224" height="70" rx="6" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="616" y="266" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">3. Hold force sizing</text>
<text x="616" y="288" text-anchor="middle" font-size="11" fill="#111111">F_n = T*S / (2*mu*r)</text>
</svg>

The next diagram shows a typical humanoid control stack and where tooling feedback enters it.

```mermaid
flowchart LR
    A["Task planner or learned policy"] --> B["Whole-body controller"]
    B --> C["Balance and locomotion"]
    B --> D["Left arm controller"]
    B --> E["Right arm controller"]
    D --> F["Left hand controller"]
    E --> G["Right hand controller"]
    F --> H["Tactile, joint, and current feedback"]
    G --> H
    D --> I["Wrist force torque feedback"]
    E --> I
    H --> B
    I --> B
    C --> J["Estimated CoM and contact state"]
    J --> B
```

### Application-to-Tooling Matrix

| Application | Typical Platform | Typical End-Effectors | Key Hazards or Challenges | Common Mitigations |
| --- | --- | --- | --- | --- |
| Small-parts and electronics assembly | Fixed collaborative dual-arm | Light servo grippers, vacuum, screwdriving | Tiny payload budget, fine alignment | Compliant fingers, wrist or head cameras, per-part fixtures |
| Laboratory automation | Fixed dual-arm or mobile dual-arm | Vial and tube grippers, pipettes | Capping torque, contamination | Anti-rotation holders, force limits, containment |
| Kitting and packing | Dual-arm or mobile dual-arm | Soft grippers, vacuum, pads | Variable objects and orientations | Vision-guided grasping, soft pads |
| Garment, cable, and flexible-object handling | Dual-arm | Pinch grippers, spreading fingers | Deformable objects, two-hand tensioning | Tactile feedback, learned policies |
| Machine tending | Dual-arm on a mobile or fixed base | Dual grippers | Pinch at machine door | Force-limited grippers, machine interlocks |
| Warehouse tote handling | Legged or wheeled humanoid | Pad, paddle, or gripper effectors | Balance, payload at reach | Task-specific effectors, stance planning |
| Automotive final assembly | Humanoid or mobile dual-arm pilots | Task-specific hands, power tools | Reach into vehicles, tool reaction force | Bracing, torque-limited tools, tool docks |
| Hazardous-environment work | Teleoperated dual-arm or humanoid | Heavy-duty grippers, tool interfaces | Latency, reliability | Local autonomy, redundant holds |
| Research and data collection | Low-cost bimanual or humanoid | Parallel grippers, dexterous hands | Data quality, repeatability | Consistent calibration, logging |

### Common Failure Modes

| Failure Mode | Cause | Consequence | Prevention |
| --- | --- | --- | --- |
| Large internal forces during a two-hand carry | Base-to-base calibration error or timing offset | Arm faults, object damage, tool wear | Calibration routine, single time base, compliant pads |
| Dropped object on power loss | Backdrivable hand or normally-open gripper | Falling part or tool | Self-locking or spring-closed holding, vacuum reservoir |
| Wrong payload or CoG settings | Missing update after a grasp | False collision stops or missed contact detection | Update payload per grasp, verify with hand-guiding |
| Tool pose error after grasp | In-hand tool shift or angular error | Process errors at the tool tip | Tool-tip estimation, repeatable handles |
| Humanoid tips under tool reaction | Hand force beyond the stability margin | Fall, damage | Stance planning, bracing, force limits |
| Tendon slack or drift | Wear in tendon-driven hands | Reduced grip force and position error | Scheduled tensioning and re-zeroing |
| Overheating of hand motors | Sustained holding force in compact packages | Thermal derating or shutdown | Self-locking mechanisms, duty-cycle planning |
| Tool collision between arms | Collision model omits the tool or held object | Damage and fault | Attach objects in the planning scene, include tool geometry |
| Pinch between arms | Insufficient clearance and speed | Injury | Speed limits near each other, rounded geometry, clearance checks |

### Commissioning Checklist

1. Verify tool mass, CoG, and inertia on each arm and enter them in the controller. Re-check after every tool change.
2. Calibrate base-to-base, camera-to-arm, and per-tool TCP transforms.
3. Confirm the shared time base and measure the arm-to-arm command latency.
4. Measure internal force in a rigid two-hand hold and compare against the tooling's limit.
5. Verify grip force, speed, and the fail-safe behavior on power or air loss for every hand or gripper.
6. Size the holder's grip for the process torque with a margin, and verify under load.
7. Test inter-arm and tool-to-body clearances and collision-model completeness.
8. For legged platforms, verify balance margins, safe-stop behavior, and the fall zone with the real tools and loads.
9. Validate safety functions (zones, speed limits, force limits, e-stops) and measure stopping time and distance with real loads.
10. Document everything and define when re-validation is required (tool change, speed change, layout change, software update).

### Limitations

- **Payload and reach**: per-arm payload is low on many integrated dual-arm and humanoid platforms, and the tool consumes part of it.
- **Calibration and synchronization**: two-arm accuracy is only as good as the relative calibration, and drifts with collisions, thermal changes, and wear.
- **Dexterity vs. robustness**: anthropomorphic hands add capability but are heavier, more fragile, and harder to control than task-specific grippers.
- **Balance-limited forces** (legged humanoids): tool reaction force and load at reach are constrained by stability.
- **Standards maturity**: standards and test methods for legged and general-purpose humanoids are still developing, so safety cases require careful, application-specific work.
- **Fast-changing specifications**: vendor figures for payload, hand DOF, and runtime change with each generation and should be verified against current documentation.

### Conclusion

Dual-arm and humanoid platforms give tooling engineers a second tool channel, and with it a set of problems that single-arm cells do not have. Cooperative holds create internal forces that depend on calibration, timing, and tool compliance. Hold-and-process tasks put the process reaction load on the holding gripper. Per-arm payload budgets leave little mass for tools, especially on collaborative dual-arm robots. Humanoids add whole-body balance, so a tool's mass, reach, and reaction force act on stability as well as on joint torque. The most reliable designs choose the simplest hand that the task allows, make the tooling compliant where the loop is stiff, size grips from the actual process loads, and validate force, stopping behavior, and balance with the real tools and workpieces in place.

**Related Topics**

- Anthropomorphic and dexterous hand design (tendon-driven, linkage-driven, underactuated)
- Tactile sensing technologies for fingertips and palms
- Force/torque sensing and compliance control at the end-effector
- Cooperative manipulation control and internal-force regulation
- Whole-body control and balance for legged manipulators
- Mobile manipulators and tooling implications of moving bases
- Teleoperation interfaces and hand retargeting
- Learned bimanual policies and data collection for dexterous hands
- Tool changers and end-effector interfaces for multi-arm cells
- Safety of end-effectors (ISO/TR 20218-1) and risk assessment for humanoids

**Next Steps**

- Work a full payload, CoG, and inertia budget for a candidate tool on each arm of a specific dual-arm robot.
- Measure the internal force of a rigid two-hand hold on a real system as a function of speed and calibration error.
- Compare hand strategies (task-specific gripper vs. multi-finger hand) for a defined task, including mass, force, and action-space size.
- Prepare a risk assessment for a legged humanoid carrying a tool, including the stop behavior and the fall zone.
- Review the current editions of ISO 10218, ISO 13482, and any published standard for dynamically stable legged robots.