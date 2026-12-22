## Statics and Free Body Analysis of Tooling Loads


### Purpose and Scope

An end-effector (gripper, welding gun, spindle, vacuum tool, deburring head, screwdriver, and so on) is a rigid or semi-rigid assembly that transmits forces between a robot flange and a workpiece. Before stresses, deflections, fatigue life, actuator sizing, or payload ratings can be assessed, the loads on every member, joint, fastener, and interface must be known. **Statics** supplies those loads when the system is at rest or when accelerations are small or can be converted to equivalent static loads. The **free body diagram (FBD)** is the tool that organizes the problem.

This reference covers:

- Equilibrium fundamentals in 2D and 3D
- FBD construction rules and reaction types
- The catalog of load sources on tooling
- The wrench at the robot flange and how to transform it between reference points
- Friction, grasp statics, vacuum, and lever mechanisms
- Method of sections for internal member loads
- Bolted-interface load distribution
- Static determinacy
- Equivalent static treatment of dynamic loads
- Load-case definition, pitfalls, and a Python implementation

Terms used throughout:

- **Flange**: the robot's mechanical interface plate. ISO 9409-1 standardizes common flange patterns, for example ISO 9409-1-50-4-M6, a 50 mm pitch circle with four M6 bolts.
- **TCP (Tool Center Point)**: the reference point at the working tip of the tool, defined relative to the flange frame.
- **COG (center of gravity)**: the point through which the resultant weight of a body acts.
- **Wrench**: the combination of a force vector and a moment vector, together describing a load system at a reference point.

---

### Foundational Concepts

#### Equilibrium

A rigid body at rest (or moving with constant velocity) satisfies, for all external loads:

$$\sum \vec{F}=\vec{0},\qquad \sum \vec{M}_O=\vec{0}$$

In scalar form, a 3D body has six independent equations ($\sum F_x=\sum F_y=\sum F_z=0$ and $\sum M_x=\sum M_y=\sum M_z=0$). A planar body has three ($\sum F_x=0$, $\sum F_y=0$, $\sum M_z=0$).

#### Moment of a Force

The moment about point $Q$ of a force $\vec F$ applied at point $P$ is:

$$\vec M_Q=\vec r_{P/Q}\times\vec F$$

where $\vec r_{P/Q}$ is the vector from $Q$ to $P$. In components, $\vec r\times\vec F=(r_yF_z-r_zF_y,\;r_zF_x-r_xF_z,\;r_xF_y-r_yF_x)$. The magnitude is $|\vec r||\vec F|\sin\theta$, which is force times perpendicular distance (the moment arm).

#### Couples and Force-Couple Equivalence

A **couple** is a pair of equal, opposite, non-collinear forces. Its moment is the same about every point. Any force system reduces to a single resultant force at a chosen point plus a resultant moment:

$$\vec F_R=\sum\vec F_i,\qquad \vec M_{R,O}=\sum\left(\vec r_i\times\vec F_i\right)+\sum\vec C_j$$

Moving a force to another point adds a moment equal to the force times the offset. This is the root of most surprises in tooling analysis: an off-axis payload produces a large flange moment even when its weight is small.

#### Distributed Loads and Centers of Gravity

A distributed load $w(x)$ (for example, pressure under a vacuum pad) is replaced by a resultant acting at the centroid of the load diagram:

$$F_R=\int w(x)\,dx,\qquad \bar{x}=\frac{\int x\,w(x)\,dx}{\int w(x)\,dx}$$

For an assembly of components, the combined COG is the mass-weighted average:

$$\vec r_{CG}=\frac{\sum m_i\vec r_i}{\sum m_i}$$

#### Special Members

- **Two-force member**: a link loaded only at two points (for example, a pneumatic cylinder with pinned ends and negligible weight). The force acts along the line joining the two points.
- **Three-force member**: in equilibrium, its three force lines must be concurrent or parallel.

---

### Reference Frames and Sign Conventions

Tooling problems typically involve these frames:

| Frame | Typical Origin | Use |
| --- | --- | --- |
| World / base | Cell or robot base | Gravity direction, workpiece location |
| Flange | Center of mounting face | Reporting loads to robot payload charts |
| TCP | Working point of tool | Process force definition |
| Component | COG of each part | Mass properties |

Conventions that prevent sign errors:

1. Use right-handed axes and the right-hand rule for moments.
2. Define gravity once, for example $\vec g=(0,0,-9.81)\ \text{m/s}^2$ in a Z-up world frame.
3. Express every vector in the same frame before summing.
4. Define the wrench direction. In this reference, the **load on the flange** is the wrench the tool exerts on the robot. It is the negative of the wrench the robot exerts on the tool.
5. Keep SI units throughout: N, m, N·m, kg.

---

### Free Body Diagram Methodology

An FBD is a sketch of one isolated body (or subsystem) showing every external force and moment acting on it, and nothing else.

**Procedure**

1. **Select the body or system** whose loads are unknown. The choice of system boundary decides which forces are external.
2. **Isolate it** by drawing it free of its surroundings.
3. **Choose a coordinate frame** and sign convention.
4. **Add applied loads**: weights at the COG, process forces at their point of application, inertial loads, actuator forces.
5. **Add reactions** at every point where the boundary cuts a support, joint, or contact, according to the connection type.
6. **Add dimensions**: distances and angles needed to compute moments.
7. **Count unknowns against equations**, then write and solve the equilibrium equations.
8. **Check** signs, units, and plausibility, and verify with a second moment center.

```mermaid
flowchart TD
    A["Define task and body to isolate"] --> B["Choose frames and sign convention"]
    B --> C["Sketch isolated body and boundary"]
    C --> D["Add applied loads: weight, process, inertial"]
    D --> E["Add reactions at every cut or support"]
    E --> F{"Unknowns at most equal to equations?"}
    F -->|Yes| G["Write equilibrium equations"]
    F -->|No| H["Add compliance or kinematic relations"]
    H --> G
    G --> I["Solve and check signs and units"]
    I --> J["Compare with rated capacity and safety factor"]
    J --> K{"Margin adequate?"}
    K -->|No| L["Redesign: reduce offset, mass, or load"]
    L --> C
    K -->|Yes| M["Document the load case"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="100%" role="img" font-family="sans-serif" font-size="13" fill="currentColor">
<title>Free Body Diagrams of a Gripper and Payload (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Free Body Diagrams: Gripper and Payload (svg_diagram)</text>
<line x1="380" y1="40" x2="380" y2="350" stroke="currentColor" stroke-dasharray="4 4" stroke-opacity="0.4" />
<rect x="96" y="76" width="168" height="224" fill="none" stroke="currentColor" stroke-dasharray="6 4" stroke-opacity="0.7" />
<rect x="130" y="90" width="100" height="26" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="180" y="108" text-anchor="middle" font-size="11">Flange</text>
<rect x="110" y="116" width="140" height="44" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="180" y="143" text-anchor="middle" font-size="11">Gripper body</text>
<rect x="110" y="160" width="24" height="100" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<rect x="226" y="160" width="24" height="100" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<rect x="134" y="200" width="92" height="60" fill="currentColor" fill-opacity="0.22" stroke="currentColor" />
<text x="180" y="248" text-anchor="middle" font-size="11">Payload</text>
<line x1="180" y1="90" x2="180" y2="48" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="172" y="66" text-anchor="end">F_f</text>
<path d="M 205 50 C 240 55 240 80 206 85" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="242" y="72">M_f</text>
<circle cx="158" cy="138" r="3" />
<line x1="158" y1="140" x2="158" y2="196" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="150" y="180" text-anchor="end">W_t</text>
<circle cx="195" cy="230" r="3" />
<line x1="195" y1="232" x2="195" y2="292" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="203" y="290">W_p</text>
<text x="180" y="322" text-anchor="middle">Isolate: tool plus payload</text>
<text x="180" y="340" text-anchor="middle" font-size="11">Grip forces are internal and cancel</text>
<rect x="520" y="130" width="120" height="100" fill="currentColor" fill-opacity="0.22" stroke="currentColor" />
<text x="580" y="215" text-anchor="middle" font-size="11">Payload</text>
<line x1="450" y1="160" x2="518" y2="160" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="484" y="150" text-anchor="middle">N</text>
<line x1="710" y1="160" x2="642" y2="160" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="676" y="150" text-anchor="middle">N</text>
<line x1="514" y1="228" x2="514" y2="184" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="506" y="208" text-anchor="end">f</text>
<line x1="646" y1="228" x2="646" y2="184" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="654" y="208">f</text>
<circle cx="580" cy="180" r="3" />
<line x1="580" y1="182" x2="580" y2="292" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="590" y="288">W_p</text>
<text x="580" y="322" text-anchor="middle">Isolate: payload only</text>
<text x="580" y="340" text-anchor="middle" font-size="11">2f = W_p (plus inertial term), f at most mu times N</text>
</svg>

#### Reaction Types at Common Connections

| Connection | Reactions (2D) | Reactions (3D) |
| --- | --- | --- |
| Smooth (frictionless) contact | 1 force, normal to surface | 1 force, normal to surface |
| Frictional contact | Normal force plus tangential force within friction limit | Normal force plus 2 tangential components within friction cone |
| Link or cable (two-force member) | 1 force along the member | 1 force along the member |
| Pin (revolute joint) | 2 force components | 3 force components plus 2 moments (about axes normal to the pin axis) |
| Ball-and-socket | 2 force components | 3 force components |
| Frictionless slider (prismatic) | 1 force normal to the guide plus 1 moment | 2 forces plus 3 moments |
| Rigid bolted flange (fixed support) | 2 forces plus 1 moment | 3 forces plus 3 moments |

**Key Points**

- Draw only forces acting **on** the isolated body, never forces it exerts on others.
- A support that prevents translation in a direction supplies a force in that direction. A support that prevents rotation supplies a moment.
- Internal forces between parts inside the chosen boundary never appear on the FBD.

---

### System Boundary Selection

Where the boundary is drawn decides whether a load reaches the robot.

- **Gripper squeeze force**: if the boundary encloses the gripper and the payload, the finger forces are internal and produce no net wrench at the flange. They still load the fingers, jaws, and guides, which a separate FBD of each finger or the payload reveals.
- **Spot welding gun squeeze force**: the electrode force pair is internal to the gun (the C-frame or X-frame carries it). The robot sees only weight and inertial loads, while the frame must resist an internal bending moment equal to the electrode force times the throat depth (for example, 3000 N × 0.30 m = 900 N·m at the throat section, using illustrative values).
- **Deburring or sanding against a fixed workpiece**: the contact force is external to the tool-plus-robot system, so it appears in full at the flange.
- **Screwdriving**: the reaction torque from the fastener passes through the tool to the flange unless a reaction arm or fixture reacts it.

---

### Taxonomy of Tooling Loads

| Load Source | Nature | Notes |
| --- | --- | --- |
| Tool weight | Static, at the tool COG | Include adapters, cabling, and sensors |
| Payload weight | Static, at the payload COG | COG location often varies with part geometry |
| Inertial loads | Proportional to $m\vec a$ and $I\vec\alpha$ | Convert to equivalent static loads via d'Alembert's principle |
| Gripping (clamping) force | Internal pair, or friction-resisted | Sets the transmissible friction load |
| Process forces | Cutting, drilling thrust, polishing normal force, riveting or clinching, press-fit, welding squeeze | Defined at the TCP, with direction and magnitude from process data |
| Reaction torque | Screwdriving, drilling, nut running | Acts about the tool axis |
| Actuator forces | Pneumatic $F=pA$, hydraulic, spring $F=kx$, motor torque through a mechanism | Rod-side area is smaller than cap-side area |
| Vacuum holding | $F=\Delta p\,A$ | Depends on seal quality and surface condition |
| Unbalance | Rotating tools: $F_u=m_ue\omega^2$ | Rotating force vector rather than a constant load |
| Hose and cable drag | Dress-pack forces | Varies with robot pose |
| Guide friction | Opposes sliding motion | Direction reverses with motion |
| Collision, jam, or drop | Impact | Treated by dynamic factor or energy method |

---

### The Wrench at the Robot Flange

The complete effect of the tool on the robot is a six-component wrench at the flange origin, $\vec w=[F_x,F_y,F_z,M_x,M_y,M_z]$. It is compared against the manufacturer's rated payload, allowable moments, and load diagram.

#### Static Wrench from Weights

For each component $i$ with mass $m_i$ at position $\vec r_i$ (flange frame) the weight in flange coordinates is $\vec W_i=m_iR_{fw}\vec g$, where $R_{fw}$ rotates world vectors into the flange frame. The total load on the flange is:

$$\vec F=\sum\vec W_i,\qquad \vec M=\sum\vec r_i\times\vec W_i$$

#### Transforming a Wrench to a New Point and Frame

If $\vec F$ and $\vec M_P$ are known at point $P$ in frame A, the wrench at point $Q$ in frame B is:

$$\vec F_B=R_{BA}\vec F_A,\qquad \vec M_{Q,B}=R_{BA}\vec M_{P,A}+\vec r_{P/Q,B}\times\vec F_B$$

where $\vec r_{P/Q,B}$ is the vector from $Q$ to $P$ expressed in frame B. Use this to move a process force from the TCP to the flange.

#### Dynamic Wrench (Newton-Euler)

For a tool body with COG acceleration $\vec a_G$, angular velocity $\vec\omega$, angular acceleration $\vec\alpha$, and inertia tensor $I_G$ about its COG, the wrench the robot must apply at the flange point $f$ is:

$$\vec F_f=m(\vec a_G-\vec g)-\vec F_p$$



$$\vec M_f=I_G\vec\alpha+\vec\omega\times(I_G\vec\omega)-\vec r_{f/G}\times\vec F_f-\vec r_{p/G}\times\vec F_p-\vec M_p$$

where $(\vec F_p,\vec M_p)$ is the external process wrench applied at point $p$, and $\vec r_{f/G}$, $\vec r_{p/G}$ are position vectors from the COG to the flange point and the process point. All vectors must be in the same frame. The load on the flange is the negative of this wrench.

In the static limit ($\vec a_G=\vec\alpha=\vec\omega=\vec 0$), the expressions reduce to pure weight and process terms.

---

### Worked Example: Friction Grip Force

**Example**

A two-finger parallel gripper lifts a 5 kg part by friction between flat jaws. Parameters:

- Friction coefficient $\mu=0.3$ (assumed)
- Two contact surfaces ($n=2$)
- Peak vertical acceleration $a=5\ \text{m/s}^2$ upward
- Safety factor $S=2$

Isolate the payload. Vertical equilibrium with the inertial term (d'Alembert) requires the total friction force $2f$ to carry $m(g+a)$. Friction is limited by $f\le\mu N$. The required clamping force per finger is:

$$N=\frac{S\,m\,(g+a)}{n\,\mu}=\frac{2\times5\times(9.81+5)}{2\times0.3}\approx 247\ \text{N}$$

The weight is $W=5\times9.81=49.05$ N, so the grip force is roughly five times the weight. The friction cone half-angle is $\arctan\mu=\arctan0.3\approx16.7^\circ$.

**V-jaw variant.** For a cylindrical part held in a pair of V-jaws with included angle $\alpha_V$, with the load acting along the groove (for example, a vertical shaft gripped by jaws whose grooves run vertically), each face carries $N_f=F_c/(2\sin(\alpha_V/2))$ for a jaw clamp force $F_c$. The friction capacity per jaw becomes $\mu F_c/\sin(\alpha_V/2)$. For $\alpha_V=90^\circ$, the required clamp force per jaw drops to $247\times\sin45^\circ\approx175$ N. The wedging action multiplies the effective friction coefficient by $1/\sin(\alpha_V/2)\approx1.41$.

**Indicative friction coefficients** (static, order of magnitude only; measure for the real material pair, surface finish, and contamination because behavior varies widely):

| Pair | Indicative $\mu$ |
| --- | --- |
| Clean dry steel on steel | 0.4 – 0.8 |
| Oily steel on steel | 0.1 – 0.2 |
| Polyurethane or rubber pad on clean dry metal | 0.5 – 1.0 |
| Polyurethane or rubber pad on oily metal | 0.2 – 0.4 |

[Inference] These ranges are general design-guideline magnitudes, not measured values for any specific product.

---

### Worked Example: Offset COG and Flange Wrench

**Example**

A gripper (2.5 kg, COG at 0.08 m along the tool axis) holds a 6 kg payload whose COG is 0.20 m along the axis and 0.03 m off-axis in $x_f$. Frame definition: $z_f$ is the tool axis pointing away from the flange, and $x_f$ is the lateral offset direction.

**Case A, tool axis vertical (pointing down).** Gravity acts along $+z_f$ with weight $W=8.5\times9.81=83.39$ N. Only the lateral offset of the payload creates a moment:

$$M_y=-x\,W_p=-0.03\times58.86\approx-1.77\ \text{N·m}$$

**Case B, tool axis horizontal, $x_f$ pointing up.** Gravity acts along $-x_f$, giving $\vec F=(-83.39,0,0)$ N. The moments are:

$$M_y=-(0.20\times58.86+0.08\times24.53)=-(11.77+1.96)\approx-13.73\ \text{N·m}$$

The lateral offset in $x_f$ contributes nothing here because it is parallel to the force. The moment arm that matters is the distance along the tool axis. The combined COG is at $z_{CG}=(6\times0.20+2.5\times0.08)/8.5\approx0.165$ m from the flange, so the moment equals total weight times this distance: $83.39\times0.1647\approx13.73$ N·m.

**Case B with transverse acceleration.** If the tool also accelerates at 6 m/s² along $y_f$, the additional inertial force is $8.5\times6=51$ N. The robot-on-tool force becomes $(83.39,\,51,\,0)$ N. With the COG at $(0.0212,\,0,\,0.1647)$ m, the moments are:

- $M_x=-0.1647\times51\approx-8.40$ N·m
- $M_y=0.1647\times83.39\approx13.73$ N·m
- $M_z=0.0212\times51\approx1.08$ N·m

The resultant moment magnitude is $\sqrt{13.73^2+8.40^2+1.08^2}\approx16.1$ N·m. (Angular-acceleration terms are neglected here.)

These values are then compared with the manufacturer's allowable payload mass, COG distance, and moment limits. Robots publish these as load diagrams or tables, and the comparison must use the manufacturer's data for the specific model.

**Key Points**

- Orientation matters: the worst case is usually the one where the COG lever arm is perpendicular to gravity.
- Reducing the COG distance from the flange (shorter adapters, compact design) lowers the moment almost linearly.

---

### Python Implementation

**Example**

```python
import numpy as np

G_WORLD = np.array([0.0, 0.0, -9.81])  # m/s^2, world frame, Z up

def gravity_wrench(mass, r_com, R_fw):
    """Load wrench (tool on robot) from a body's weight, in the flange frame.

    mass  : kg
    r_com : COG position in the flange frame (m)
    R_fw  : 3x3 matrix whose rows are the flange axes expressed in the world frame
            (maps world vectors into flange coordinates)
    Returns [Fx, Fy, Fz, Mx, My, Mz] about the flange origin.
    """
    F = mass * (R_fw @ G_WORLD)
    M = np.cross(r_com, F)
    return np.hstack((F, M))

def inertial_wrench(mass, r_com, a_flange):
    """d'Alembert load from translational acceleration of the COG (angular terms neglected).
    The load on the flange is m*(g - a), so the inertial part is -m*a."""
    F = -mass * np.asarray(a_flange, dtype=float)
    M = np.cross(r_com, F)
    return np.hstack((F, M))

def shift_wrench(w, r_p_wrt_q):
    """Re-reference a wrench from point P to point Q.
    r_p_wrt_q : vector from Q to P, same frame as w."""
    F, M = w[:3], w[3:]
    return np.hstack((F, M + np.cross(r_p_wrt_q, F)))

# Tool axis horizontal (world +X); flange x_f points up (world +Z)
R_fw = np.array([[0, 0, 1],
                 [0, -1, 0],
                 [1, 0, 0]], dtype=float)

parts = [("payload", 6.0, np.array([0.03, 0.0, 0.20])),
         ("gripper", 2.5, np.array([0.00, 0.0, 0.08]))]

total = np.zeros(6)
for name, m, r in parts:
    w = gravity_wrench(m, r, R_fw)
    print(f"{name:8s} F={w[:3]}  M={w[3:]}")
    total += w
print("total   ", total)
```

**Output** (representative values, numpy print formatting abbreviated)



```
payload  F=[-58.86 0. 0.]  M=[0. -11.772 0.]
gripper  F=[-24.525 0. 0.]  M=[0. -1.962 0.]
total    [-83.385 0. 0. 0. -13.734 0.]
```

These values match the hand calculation for Case B above.

---

### Worked Example: Lever-Type Pneumatic Finger and Pin Reaction

**Example**

A simplified finger is a rigid lever pinned at point $O$. A pneumatic cylinder pushes the short arm at distance $a=15$ mm from $O$, and the finger tip contacts the part at distance $b=40$ mm on the other side of the pivot. Cylinder bore 20 mm, supply pressure 0.6 MPa, mechanism efficiency $\eta=0.85$ (assumed).

Cylinder force:

$$F_p=pA=0.6\times10^6\times\frac{\pi(0.020)^2}{4}\approx188.5\ \text{N}$$

Moment equilibrium about $O$ (lever idealized as frictionless):

$$F_p\,a=F_g\,b\;\Rightarrow\;F_g=\frac{188.5\times15}{40}\approx70.7\ \text{N}$$

Including efficiency, $F_g\approx0.85\times70.7\approx60.1$ N.

Force equilibrium on the lever (both loads act in the same direction on opposite sides of the pivot) gives the pin reaction:

$$R_O=F_p+F_g\approx188.5+70.7\approx259\ \text{N (ideal)}$$

This pin reaction is the design load for the pivot pin, its bushing, and the housing bore. The result shows a general point: leverage that multiplies grip force at the tip pushes the pin load above the actuator force.

---

### Friction, Contact, and Grasp Statics

#### Coulomb Friction and the Friction Cone

At a contact with normal force $f_n\ge0$ and tangential force $\vec f_t$, sliding is prevented while:

$$\|\vec f_t\|\le\mu f_n$$

The set of admissible contact forces forms a cone about the surface normal with half-angle $\arctan\mu$.

#### Form Closure and Force Closure

- **Form closure**: the part is immobilized by geometry alone (for example, a shaped pocket or enveloping jaws). It requires no friction and is the safest basis for a design.
- **Force closure**: the part is held by friction and squeeze force, as in the flat-jaw example above.

#### Grasp Map

For $k$ point contacts the contact forces, stacked in a vector $\vec f_c$, must balance the external wrench $\vec w_{ext}$ on the part:

$$G\vec f_c=-\vec w_{ext}$$

where $G$ is the $6\times3k$ grasp map for 3D point contacts with friction. The solution consists of a particular part (which carries the external load) plus an arbitrary combination of null-space solutions (**internal squeeze forces**). The squeeze magnitude is not determined by equilibrium alone. It is set by the actuator force and must be large enough to keep every contact inside its friction cone.

#### Vacuum Holding

Theoretical holding force of $n$ cups of area $A$ at gauge vacuum $\Delta p$:

$$F=n\,\Delta p\,A$$

Example: a 50 mm cup at $\Delta p=60$ kPa gives $A=1.96\times10^{-3}\ \text{m}^2$ and $F\approx118$ N per cup.

- **Lifting a part by its horizontal face** (load normal to the cups): require $n\Delta pA\ge S\,m(g+a)$.
- **Holding a part on a vertical face** (load in shear): require $n\Delta pA\,\mu\ge S\,m(g+a)$.

For a 5 kg part with $a=5\ \text{m/s}^2$: with $S=2$ in the normal-lift case, $S\,m(g+a)=148$ N, so two cups (236 N) suffice. With $S=4$ and $\mu=0.5$ in the shear case, $n\Delta pA\ge4\times5\times14.81/0.5\approx592$ N, requiring six cups of this size (6 × 118 = 707 N; five cups give 589 N, just short).

[Inference] A larger safety factor for the shear orientation, commonly about 2 for horizontal lifts and about 4 for vertical holds, is a widely used rule of thumb. Confirm against the cup supplier's guidance. Real capacity depends on seal quality, surface roughness, porosity, and cup deformation, and it can be below the theoretical value.

---

### Method of Sections: Internal Loads in Tool Members

To find the loads that govern stress in a member, cut the member at the section of interest and draw an FBD of one side. The cut exposes five or six internal resultants: axial force $N$, two shear forces $V_y,V_z$, torque $T$, and two bending moments $M_y,M_z$.

**Example**

A deburring tool (12 mm shank) is gripped in a chuck and extends 0.10 m beyond the chuck face. The process delivers a 40 N lateral contact force at the tip, a 15 N axial feed force, and a 0.3 N·m tool torque. Cut the shank at the chuck face and isolate the tip side:

- Shear: $V=40$ N
- Bending moment: $M=40\times0.10=4$ N·m
- Axial force: $N=15$ N
- Torque: $T=0.3$ N·m

The section properties are $I=\pi d^4/64=1.018\times10^{-9}\ \text{m}^4$ and $J=\pi d^4/32=2.036\times10^{-9}\ \text{m}^4$, with $c=0.006$ m. Stresses at the extreme fiber:

$$\sigma_b=\frac{Mc}{I}=\frac{4\times0.006}{1.018\times10^{-9}}\approx23.6\ \text{MPa}$$



$$\tau=\frac{Tc}{J}=\frac{0.3\times0.006}{2.036\times10^{-9}}\approx0.88\ \text{MPa},\qquad\sigma_a=\frac{N}{A}\approx0.13\ \text{MPa}$$

The tip is 0.25 m from the flange in this setup, so the same 40 N contact force produces a flange moment of $40\times0.25=10$ N·m. This is a transverse load applied through a long lever arm, and it is likely to govern the robot's wrist moment check.

Statics supplies the load resultants. Combined-stress criteria, deflection, and fatigue are then evaluated from them.

---

### Bolted Interface Load Distribution

An end-effector is commonly attached to the flange by a bolt pattern. Under a rigid-plate assumption, a moment and shear distribute over the bolts as follows.

**Bending moment (bolt axial loads).** For a moment $M$ about an axis, the axial force on bolt $i$ at perpendicular distance $x_i$ from that axis is:

$$F_i=\frac{M\,x_i}{\sum x_j^2}$$

**Torsion in the plane of the pattern.** For torque $T$ about the pattern center, the tangential shear on bolt $i$ at radius $r_i$ is:

$$F_{t,i}=\frac{T\,r_i}{\sum r_j^2}$$

**Direct shear.** A force in the plane of the interface divides equally among $n$ bolts if the load acts through the pattern centroid: $F_s/n$.

**Example**

Take a four-bolt pattern on a 50 mm pitch circle (as in ISO 9409-1-50-4-M6), with bolts at ±17.68 mm in both $x_f$ and $y_f$ (bolts 45° from the axes, an assumed layout), loaded by Case B from above. The moment about $y_f$ is 13.73 N·m, the in-plane shear is 83.39 N along $x_f$, and a process torque of 2.5 N·m acts about $z_f$.

- **Axial load from moment:** $\sum x_j^2=4\times(0.01768)^2=1.25\times10^{-3}\ \text{m}^2$, so $F_{max}=13.73\times0.01768/1.25\times10^{-3}\approx194$ N. Bolts on one side gain tension and bolts on the other side lose clamp load.
- **Torsion:** $T/(4\times0.025)=25$ N tangential on each bolt.
- **Direct shear:** $83.39/4\approx20.8$ N per bolt.
- **Combined shear on the worst bolt:** with the assumed directions, about 42 N (the vector sum of direct and tangential components). The direction of the torque relative to the direct shear decides which bolts are worst, so signs must be tracked.

In preloaded joints, the simple rigid-plate model holds only until the joint begins to open. Preload is typically several kN for an M6 bolt of class 8.8, so these external loads are small fractions of preload, but actual load sharing depends on joint stiffness, surface flatness, and tightening procedure and may vary. In practice, shear is carried by friction at the clamped interface or by dowel pins, and the bolts are designed mainly for the axial load variation.

---

### Static Determinacy

For a single rigid body, a problem is **statically determinate** when the number of independent unknown reactions equals the number of equilibrium equations (3 in 2D, 6 in 3D). Redundant or overconstraining supports make it **statically indeterminate**.

Tooling examples:

- A three-finger gripper has contact forces whose internal squeeze component cannot be found from equilibrium alone (see Grasp Map).
- A tool plate on four bolts plus two dowel pins is redundantly supported, so the share carried by each fastener depends on stiffness.
- Two parallel guide rails supporting a slide have load sharing that depends on rail alignment and preload.

Resolution requires supplementary **compatibility** equations, such as force-displacement relations ($F=k\delta$) or an actuator model. The load distribution then follows relative stiffness, and the result is only as reliable as the stiffness data.

---

### Dynamic Loads as Equivalent Static Loads

**d'Alembert's principle**: adding a fictitious inertial force $-m\vec a_G$ at the COG and an inertial moment $-(I_G\vec\alpha+\vec\omega\times I_G\vec\omega)$ converts a dynamic problem into a static equilibrium problem on the same FBD. For translation only, the load on the flange scales with $m(\vec g-\vec a)$.

- **Emergency stop**: peak deceleration during a protective stop may be much larger than normal programmed acceleration. Use the robot manufacturer's stopping data rather than assuming the programmed limit.
- **Rotating tools**: unbalance gives a rotating force $F_u=m_ue\omega^2$, where $m_u e$ is the unbalance. The force vector rotates with the tool, so it is a fatigue consideration as well as a peak load.
- **Sudden or impact loads**: for a linearly elastic system, a load $W$ applied suddenly (no drop height) produces up to twice the static deflection. For a drop height $h$ and static deflection $\delta_{st}=W/k$, the equivalent static force is:

$$F_{max}=W\left(1+\sqrt{1+\frac{2h}{\delta_{st}}}\right)$$

This energy-method estimate neglects damping and the mass of the elastic element, so it is conservative for many real cases and should be treated as an upper-bound approximation.

---

### Load Case Matrix and Safety Factors

Define a small set of load cases that bracket real operation, evaluate each by statics, and design to the envelope.

| Load Case | Description | Terms Included |
| --- | --- | --- |
| LC1 | Static hold in worst orientation | Weights only |
| LC2 | Peak programmed acceleration | Weights plus inertial |
| LC3 | Emergency stop | Weights plus peak deceleration |
| LC4 | Process engagement | Weights plus maximum process force and torque |
| LC5 | Pick and release transient | Weights plus contact and impact |
| LC6 | Jam or collision | Equivalent static load from the impact estimate |
| LC7 | Utility loss (air or vacuum) | Gripper must retain the part, for example with a spring-loaded fail-safe |

Safety factors depend on the applicable standard, risk assessment, material uncertainty, and consequence of failure, so they should be selected by the designer from the governing requirements rather than taken from a fixed table.

---

### Common Pitfalls

- Omitting the weight of adapters, cables, hoses, sensors, and fasteners.
- Taking the payload COG on the tool axis when it is offset.
- Mixing coordinate frames when summing vectors, or using the wrong frame for gravity.
- Treating the gripper squeeze as an external flange load when it is internal to the system boundary, or forgetting that the finger and pin still carry it.
- Using friction coefficients from tables without allowing for oil, dust, or coatings.
- Applying the transformation $\vec M_Q=\vec M_P+\vec r_{P/Q}\times\vec F$ with the vector direction reversed ($Q$ to $P$ versus $P$ to $Q$).
- Checking only the orientation in which the part is first programmed rather than the worst orientation reached during the cycle.
- Ignoring that process forces act at the TCP, not at the flange.
- Confusing the load on the flange (tool on robot) with the wrench the robot applies to the tool, which have opposite sign.

---

### Verification Checklist

1. Is every force on the FBD an external action on the isolated body, with no internal forces drawn?
2. Do the equilibrium equations close (the sum of forces and the sum of moments about two different points both equal zero)?
3. Are units consistent (N, m, N·m, kg) and frames identical across all terms?
4. Does the flange wrench stay inside the manufacturer's payload, COG-distance, and moment limits for every load case?
5. Does each friction contact remain inside its friction cone with margin?
6. Have the internal loads (pins, fasteners, fingers, shanks) been found with separate FBDs or sections?
7. Do the results change sensibly when mass, offset, or acceleration are varied?

---

### Conclusion

Statics and free body analysis give a repeatable process for turning a tool's geometry, masses, and process requirements into the force and moment values that govern every downstream design check. The essential steps are choosing the system boundary deliberately, building an FBD with the correct reaction types, writing the equilibrium equations in a single frame, and evaluating the load cases that bracket real operation. Moment arms (COG offset and tool length) dominate flange loading, friction and squeeze force dominate gripping, and section cuts expose the internal loads that drive member stress.

**Related Topics**

- Stress, strain, and failure criteria for tooling members
- Beam bending and deflection of cantilevered tooling
- Dynamics of end-effectors: inertia tensors and Newton-Euler formulation
- Payload and load-diagram verification for robot wrists
- Gripper force-closure analysis and grasp quality metrics
- Fastener preload and bolted-joint design for tool interfaces
- Fatigue analysis under cyclic process and inertial loads
- Compliance devices and remote center compliance statics
- Counterbalance and spring-assist design for tooling