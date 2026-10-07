## Regrasping and Handover Strategies

<syllabot_broad_topic/>

### Introduction and Scope

A **grasp** $g$ fixes the pose of the end-effector frame relative to an object, $T_{O,G}\in SE(3)$, together with the gripper configuration (for a parallel-jaw gripper, the opening width). A grasp has **force closure** if its contacts can resist any external wrench, such as gravity or inertial loads, given the friction at the contacts.

**Regrasping** changes the grasp on an object during a task, because the grasp acquired at pick time is not the one the rest of the task needs. **Handover** transfers an object from one holder to another. The holders can be two robot arms, a robot and a human, or two tools on one arm. A handover is a regrasp in which the grasp change is carried out by a second end-effector rather than by the same one.

The planning problem is: given an initial object pose $T_{\text{init}}$, a goal pose $T_{\text{goal}}$, and a set of grasps $\mathcal{G}_{\text{goal}}(T_{\text{goal}})$ that are acceptable at the goal, find a sequence of grasps and intermediate object states

$$g_0 \;\rightarrow\; s_1 \;\rightarrow\; g_1 \;\rightarrow\; \dots \;\rightarrow\; s_k \;\rightarrow\; g_k, \qquad g_0 \in \mathcal{G}_{\text{init}}(T_{\text{init}}),\;\; g_k \in \mathcal{G}_{\text{goal}}(T_{\text{goal}})$$

where each $s_i$ is a transfer state (a stable placement, a handover pose, or an in-hand configuration) that both adjacent grasps can reach. The plan minimizes a cost such as the number of regrasps, cycle time, or accumulated pose uncertainty, subject to kinematic reachability, collision avoidance, grasp stability, and task constraints.

**Key Points**

- A regrasp is needed only when the set of grasps available at pick time does not intersect the set required at the goal. Checking this intersection first avoids unnecessary regrasps.
- Every regrasp adds cycle time, a chance of failure, and pose uncertainty, so the minimum-regrasp plan is usually preferred.
- The transfer state determines the method: a support surface, a second end-effector, the hand itself (in-hand), or the environment (extrinsic).
- Reported success rates and cycle times depend on the gripper, object set, sensing, and calibration. Behavior may vary across installations.

### Why Regrasps Are Needed

| Trigger | Description | Typical example |
| --- | --- | --- |
| Kinematic reachability | The pick grasp leaves the arm near a joint limit or singularity at the goal pose | A wrist-rotation limit prevents turning a part $180^\circ$ while holding it |
| Collision at the goal | Fingers collide with a fixture, wall, or neighboring item when placing | Placing into a slot whose walls block the finger closing axis |
| Covered contact surface | The fingers hide the surface that must mate or be inspected | Inserting a part whose held face is the insertion face |
| Task-imposed grasp | The task needs a functional grasp, such as a handle | Using a screwdriver or spray bottle |
| End-effector change | The item is moved between tools or between two robots | Suction pick, then a gripper for assembly |
| Pose refinement | In-hand pose error exceeds the placement tolerance | Re-registering a part in a nest before insertion |
| Failure recovery | A slip or partial grasp is detected | Re-grasping after a drop onto the work surface |
| Orientation flip | The object must end up upside down relative to the pick pose | Turning a part over between machining operations |

### Taxonomy of Regrasping and Handover Strategies

| Family | Transfer state | Needs | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Placement-based regrasp | Object rests on a stable support | Stable placements, free workspace surface | Works with any single arm and gripper, simple mechanics | Extra cycle time, pose uncertainty after release |
| Fixture-assisted regrasp | Object rests in a nest, V-block, or against stops | Fixture design per object family | Mechanically registers the pose | Fixture cost, less flexible |
| Dual-arm handover | Object held jointly for a short interval | Two arms or two grippers with a shared workspace | No need to release the object, fast | Closed-chain internal forces, two-arm planning |
| Robot-to-human handover | Object shared between robot and person | Human-aware planning, force sensing | Enables collaboration | Human variability, safety requirements |
| Human-to-robot handover | Person offers the object | Hand and object perception, hand-aware grasp choice | Flexible item feeding | Occlusion by the hand, timing uncertainty |
| In-hand regrasp (finger gaiting, rolling, sliding) | Object stays in the hand | Multi-fingered or reconfigurable hand, contact sensing | No placement needed | Complex contact modeling, scarce reliable hardware |
| Pivoting with a parallel-jaw gripper | Object rotates about the grasp axis | Controlled grip force, friction knowledge | Simple hardware | Limited to rotation about one axis, friction-sensitive |
| Extrinsic (environment-assisted) regrasp | Object pushed against the environment | Contact model of the environment | Extends simple grippers | Uncertain contacts |
| Dynamic regrasp (toss, swing, catch) | Brief free flight or swing | Accurate dynamics, fast control | Very fast | High risk, limited to robust objects |

```mermaid
flowchart TD
    A["Object pose and pick-feasible grasp set G_init"] --> B{"G_init intersects G_goal?"}
    B -- Yes --> C["Pick with a goal-compatible grasp and place directly"]
    B -- No --> D{"Second arm or second gripper available?"}
    D -- Yes --> E["Plan handover: meeting pose plus compatible grasp pair"]
    D -- No --> F{"Stable placements or fixtures available?"}
    F -- Yes --> G["Search regrasp graph: placements linking grasps"]
    F -- No --> H{"Hand supports in-hand or extrinsic regrasp?"}
    H -- Yes --> I["Plan pivoting, finger gaiting, or environment-assisted regrasp"]
    H -- No --> J["Reject: choose another pick, change fixture, or escalate"]
    C --> K["Execute with verification"]
    E --> K
    G --> K
    I --> K
    K --> L{"Grasp and pose verified?"}
    L -- No --> M["Re-perceive and replan"]
    L -- Yes --> N["Continue task"]
```

### Placement-Based Regrasp Planning

#### Stable Placements

An object resting on a flat support is in a stable placement when the vertical projection of its center of mass (CoM) lies strictly inside the **support polygon**, the convex hull of its contact points with the plane. For a rigid object, candidate placements are the facets of the object's convex hull. For a facet $f$ with outward unit normal $n_f$, the placement is valid if the CoM projection $c_\perp$ lies inside the facet polygon $S_f$.

The **stability margin** is the distance from $c_\perp$ to the nearest edge of $S_f$:

$$m_f = \min_{e\in \partial S_f} \operatorname{dist}(c_\perp, e)$$

The energy barrier to tip over an edge $e$ depends on the CoM height $h_f$ above the support and the horizontal distance $d_e$ from the CoM projection to that edge:

$$\Delta E_e = m\,g\left(\sqrt{h_f^{2} + d_e^{2}} - h_f\right)$$

Placements with a small margin or a low barrier are easy to knock over during release. Planners typically require $m_f \ge m_{\min}$. This model assumes a rigid object, a flat rigid support, and quasi-static placement.

A placement fixes the object pose up to three free variables, the planar position and the rotation about the support normal:

$$T_{W,O}(f;x,y,\theta) = \mathrm{Trans}(x,y,z_s)\;\mathrm{Rot}_z(\theta)\;T_f$$

where $T_f$ orients facet $f$ downward and $z_s$ is set so the facet lies on the support plane.

#### Grasp-Placement Feasibility

A grasp $g$ is **feasible at placement parameters** $(f,x,y,\theta)$ when the gripper can reach it without collision and the resulting pose has an inverse kinematics (IK) solution. IK maps a desired end-effector pose to joint angles $q$:

$$F(g;f,x,y,\theta)=\mathbb{1}\Big\{\exists\, q\in\mathcal{Q}_{\text{free}}:\; \mathrm{FK}(q)=T_{W,O}(f;x,y,\theta)\,T_{O,G}(g)\Big\}$$

where $\mathrm{FK}$ is forward kinematics and $\mathcal{Q}_{\text{free}}$ is the set of joint configurations free of collision with the support, fixtures, and the object's own surface apart from the contacts. Typical infeasibility reasons are:

- The finger pads would sit on the supporting face, or the approach would pass through the support.
- The fingertips would go below the support plane (for a top-down approach, the object's half-height along the approach axis must exceed the finger reach beyond the grasp center).
- The object is wider than the maximum gripper opening along the closing axis.
- The wrist cannot reach the required orientation.

#### Regrasp Graph

Two grasps $g$ and $g'$ are linked by a placement when the object can be put down with $g$ and picked up with $g'$ **at the same object pose**, because the object does not move between release and re-pick. The parameter sets must therefore overlap:

$$\Theta_f(g)\cap\Theta_f(g')\neq\emptyset,\qquad \Theta_f(g)=\{(x,y,\theta): F(g;f,x,y,\theta)=1\}$$

The search graph is bipartite, with grasp nodes and placement nodes. An edge $(g,f)$ exists if $\Theta_f(g)\neq\emptyset$. A regrasp plan is a path

$$g_0 \;-\; f_1 \;-\; g_1 \;-\; f_2 \;-\; \dots \;-\; f_k \;-\; g_k,\qquad g_0\in\mathcal{G}_{\text{init}},\; g_k\in\mathcal{G}_{\text{goal}}$$

with $k$ regrasps. Breadth-first search gives the minimum $k$. For weighted costs, Dijkstra or A* is used with a per-regrasp cost

$$C(\pi)=\sum_{i=1}^{k}\big(w_r + w_t\,t_i + w_u\,\sigma_i\big)$$

where $w_r$ is a fixed penalty per regrasp, $t_i$ is the transfer time, $\sigma_i$ is the pose uncertainty added by release and re-pick, and $w_\bullet$ are tuned weights.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 390" width="720" height="390" font-family="sans-serif" font-size="12">
<title>Regrasp Graph for the Box Example (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Regrasp Graph (svg_diagram)</text>
<text x="150" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">Grasps (closing axis)</text>
<text x="540" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">Placements (supporting face)</text>
<line x1="176" y1="110" x2="490" y2="120" stroke="currentColor" />
<line x1="176" y1="190" x2="490" y2="120" stroke="currentColor" />
<line x1="176" y1="190" x2="490" y2="240" stroke="currentColor" stroke-width="3" />
<line x1="176" y1="270" x2="490" y2="240" stroke="currentColor" stroke-width="3" />
<circle cx="150" cy="110" r="26" fill="none" stroke="currentColor" />
<text x="150" y="115" text-anchor="middle" fill="currentColor">c = y</text>
<circle cx="150" cy="190" r="26" fill="none" stroke="currentColor" />
<text x="150" y="195" text-anchor="middle" fill="currentColor">c = x</text>
<circle cx="150" cy="270" r="26" fill="none" stroke="currentColor" />
<text x="150" y="275" text-anchor="middle" fill="currentColor">c = z</text>
<text x="20" y="114" fill="currentColor">start ►</text>
<text x="20" y="194" fill="currentColor">start ►</text>
<text x="20" y="274" fill="currentColor">goal ►</text>
<rect x="490" y="98" width="100" height="44" rx="6" fill="none" stroke="currentColor" />
<text x="540" y="125" text-anchor="middle" fill="currentColor">±z face down</text>
<rect x="490" y="218" width="100" height="44" rx="6" fill="none" stroke="currentColor" />
<text x="540" y="245" text-anchor="middle" fill="currentColor">±y face down</text>
<rect x="490" y="308" width="100" height="44" rx="6" fill="none" stroke="currentColor" stroke-dasharray="5,4" />
<text x="540" y="335" text-anchor="middle" fill="currentColor">±x face down</text>
<text x="600" y="334" fill="currentColor">no grasp: fingertips</text>
<text x="600" y="348" fill="currentColor">would reach the support</text>
<text x="360" y="376" text-anchor="middle" fill="currentColor">Thick path: hold with c = x, set down on a y-face, re-grasp with c = z (the only goal-compatible grasp).</text>
</svg>

#### Practical Issues

- **Pose uncertainty after release.** A released object can slide, rock, or rotate. The re-pick must tolerate the residual error. With $\sigma_{\text{rel}}$ the standard deviation of lateral pose error after release, $w_{\text{open}}$ the gripper opening, and $w_{\text{obj}}$ the object width along the closing axis, an open-loop re-pick requires

$$k\,\sigma_{\text{rel}} \;\le\; \frac{w_{\text{open}}-w_{\text{obj}}}{2}-\delta_{\text{margin}}$$

with $k$ a coverage factor (often 2 to 3) and $\delta_{\text{margin}}$ a safety allowance. When this fails, re-perceive the object after release (a short look with a camera or a touch probe), or use a fixture.

- **Regrasp stations.** A nest, V-block, pin-and-stop fixture, or chamfered pocket mechanically registers the object, which reduces $\sigma_{\text{rel}}$ to the fixture tolerance and allows an open-loop re-pick.
- **Gentle release.** Lower the object at low speed, release only once it is supported, and for suction use a short blow-off pulse so residual adhesion does not lift or rotate the object.
- **Shared-pose consistency.** The two grasps in a regrasp must be feasible at the same pose $(x,y,\theta)$. A planner that checks each grasp in isolation can report a link that does not exist.
- **Dynamic disturbance.** Fast placements can make objects bounce or tip. Limit the contact speed and use compliant pads or a soft placement surface.
- **Success probability.** Each step is a chance of failure. With pick success $p_0$, regrasp success $p_i$, and place success $p_{\text{pl}}$, the overall success is $p_{\text{total}}=p_0\prod_i p_i\,p_{\text{pl}}$. For example, $0.98 \times 0.96 \times 0.99 \approx 0.93$.

**Example**

The following Python code computes stable placements of a box from its convex hull, builds a per-placement feasibility rule for a top-down parallel-jaw gripper, and searches the regrasp graph from the initial grasp set to a goal set that excludes the pick grasp. Library behavior (SciPy and Qhull) may vary by version.

```python
import numpy as np
from itertools import product
from collections import deque
from scipy.spatial import ConvexHull

EXT = np.array([0.04, 0.06, 0.10])                         # box extents along x, y, z (m)
V = np.array(list(product([-0.5, 0.5], repeat=3))) * EXT   # 8 vertices, CoM at the origin
COM = np.zeros(3)
AX = "xyz"

def tangent_basis(n):
    a = np.array([1.0, 0, 0]) if abs(n[0]) < 0.9 else np.array([0, 1.0, 0])
    t1 = np.cross(n, a); t1 /= np.linalg.norm(t1)
    return t1, np.cross(n, t1)

def stable_placements(V, com, tol=1e-9):
    """Return (down-normal, CoM height, stability margin) for every hull facet."""
    hull = ConvexHull(V)
    seen, out = set(), []
    for eq in hull.equations:
        n, off = eq[:3], eq[3]
        key = tuple(float(v) + 0.0 for v in np.round(n, 3))
        if key in seen:
            continue
        seen.add(key)
        face = V[np.abs(V @ n + off) < tol]              # vertices on this facet
        o = face.mean(axis=0)
        B = np.column_stack(tangent_basis(n))            # 3x2 in-plane basis
        h2 = ConvexHull((face - o) @ B)                  # support polygon in 2D
        c2 = (com - o) @ B                               # CoM projected into the plane
        margin = float(np.min(-(h2.equations[:, :2] @ c2 + h2.equations[:, 2])))
        height = float(-(n @ com + off))                 # CoM height when this facet is down
        if margin > 0:
            out.append((key, height, margin))
    return sorted(out)

placements = stable_placements(V, COM)
for key, h, m in placements:
    print(f"down-normal {key}  CoM height {h:.3f} m  margin {m:.3f} m")

# ---- Grasp feasibility: top-down parallel-jaw gripper ----
OPEN, PAD = 0.11, 0.025      # max opening (m); fingertips reach PAD below the grasp center
WIDTH = dict(zip(AX, EXT))   # object width along each candidate closing axis

def feasible_grasps(axis, height, blocked=()):
    """Closing axes usable when the face with normal along `axis` rests on the support."""
    return [c for c in AX
            if c != axis                 # pads must not sit on the supporting or top faces
            and WIDTH[c] <= OPEN         # object fits inside the open gripper
            and height >= PAD            # fingertips stay above the support plane
            and c not in blocked]        # e.g., fixture walls in the way

def name_axis(key):
    i = int(np.argmax(np.abs(key)))
    return ("+" if key[i] > 0 else "-") + AX[i], AX[i]

P = {}
for key, h, m in placements:
    nm, ax = name_axis(key)
    P[nm] = (ax, h)

F_all = {p: feasible_grasps(ax, h) for p, (ax, h) in P.items()}
for p, g in F_all.items():
    print(f"placement {p}: feasible closing axes {g}")

def regrasp_search(P, g_init, g_goal):
    """BFS over grasps. Two grasps are linked if some placement supports both."""
    F = {p: feasible_grasps(ax, h) for p, (ax, h) in P.items()}
    parent = {g: None for g in g_init}
    queue = deque(sorted(g_init))
    while queue:
        g = queue.popleft()
        if g in g_goal:
            path = []
            while parent[g] is not None:
                prev, p = parent[g]
                path.insert(0, (prev, p, g))
                g = prev
            return g, path
        for p in P:
            if g in F[p]:
                for g2 in F[p]:
                    if g2 not in parent:
                        parent[g2] = (g, p)
                        queue.append(g2)
    return None

g_init = feasible_grasps("z", P["+z"][1])                   # object starts on its +z face
g_goal = feasible_grasps("y", P["+y"][1], blocked=("x",))   # goal slot walls block closing along x
print("initial grasps:", g_init)
print("goal grasps   :", g_goal)
print("direct pick-and-place possible:", bool(set(g_init) & set(g_goal)))

result = regrasp_search(P, g_init, g_goal)
if result is None:
    print("no regrasp sequence found")
else:
    root, path = result
    seq = f"grasp {root}" + "".join(f" -> place on {p} -> grasp {b}" for a, p, b in path)
    print("regrasp sequence:", seq)
    print("number of regrasps:", len(path))
```

**Output**

```text
down-normal (-1.0, 0.0, 0.0)  CoM height 0.020 m  margin 0.030 m
down-normal (0.0, -1.0, 0.0)  CoM height 0.030 m  margin 0.020 m
down-normal (0.0, 0.0, -1.0)  CoM height 0.050 m  margin 0.020 m
down-normal (0.0, 0.0, 1.0)  CoM height 0.050 m  margin 0.020 m
down-normal (0.0, 1.0, 0.0)  CoM height 0.030 m  margin 0.020 m
down-normal (1.0, 0.0, 0.0)  CoM height 0.020 m  margin 0.030 m
placement -x: feasible closing axes []
placement -y: feasible closing axes ['x', 'z']
placement -z: feasible closing axes ['x', 'y']
placement +z: feasible closing axes ['x', 'y']
placement +y: feasible closing axes ['x', 'z']
placement +x: feasible closing axes []
initial grasps: ['x', 'y']
goal grasps   : ['z']
direct pick-and-place possible: False
regrasp sequence: grasp x -> place on -y -> grasp z
number of regrasps: 1
```

The x-face placements have no feasible grasp because the half-height (0.02 m) is smaller than the fingertip reach (0.025 m). The goal slot blocks closing along $x$, and the pick grasps $x$ and $y$ are not usable at the goal, so the search finds a one-regrasp plan through a $y$-face placement. The placement $+y$ is an equally valid intermediate. The search reports $-y$ only because of enumeration order. The example ignores shared-pose overlap and motion planning, which a real planner must add.

**Key Points**

- The regrasp graph turns a continuous planning problem into a discrete search. Feasibility checks dominate the cost, since each edge requires IK and collision tests over a set of poses.
- The shared-pose condition is what makes a regrasp real: both grasps must work at the same resting pose.
- Fixtures trade flexibility for lower post-release uncertainty.

### Grasp Selection to Avoid or Enable Regrasps

#### Forward-Looking Grasp Choice

The cheapest regrasp is the one that is never needed. Planning backward from the goal, choose a pick grasp from $\mathcal{G}_{\text{init}}\cap\mathcal{G}_{\text{goal}}$ when this set is non-empty. Humans show the same tendency, known as the end-state comfort effect: they pick with an awkward grasp when it leaves a comfortable posture at the end of the task.

When several pick grasps are admissible, rank them by a composite score that includes downstream feasibility:

$$S(g)=w_q\,Q(g)+w_r\,R(g,T_{\text{goal}})+w_c\,\min\!\Big(\frac{d_{\text{clear}}(g)}{d_{\text{ref}}},1\Big)-w_m\,C_{\text{motion}}(g)$$

where $Q$ is grasp quality, $R$ is a reachability score at the goal pose, $d_{\text{clear}}$ is clearance to obstacles and fixtures, $d_{\text{ref}}$ is a reference clearance, and $C_{\text{motion}}$ is a normalized motion cost.

#### Reachability and Capability Maps

A **reachability map** discretizes the workspace into cells and stores, for each cell, the fraction of sampled end-effector orientations for which an IK solution exists. A cell with a high fraction is a region where the arm is dexterous. Precomputing such maps allows fast rejection of candidate grasps and meeting poses whose required orientation falls in low-dexterity regions. The **manipulability measure** provides a local indicator, with $J(q)$ the manipulator Jacobian (the matrix relating joint velocities to end-effector velocity):

$$w(q)=\sqrt{\det\big(J(q)J(q)^{\top}\big)}$$

It tends to zero near singularities, so poses with small $w$ are penalized.

#### Task-Oriented Constraints

Some grasps are excluded by the task itself, not by geometry:

- **Functional regions**: a tool's handle must be held, and the working end must stay free.
- **Contact exposure**: surfaces to be inspected, glued, or mated must remain uncovered.
- **Orientation constraints**: containers holding loose material or liquid must stay upright along the carry.
- **Downstream handover**: the grasp must leave a region free for the receiver.

### Dual-Arm and Tool-to-Tool Handover

#### Meeting Pose and Grasp Pair

A robot-to-robot handover seeks an object pose $T_h$ in the shared workspace together with a grasp $g_A$ for the giver and $g_B$ for the receiver:

$$\mathcal{H}=\Big\{(T_h,g_A,g_B):\; F_A(g_A,T_h)=1,\; F_B(g_B,T_h)=1,\; \mathrm{compat}(g_A,g_B)=1\Big\}$$

The compatibility predicate requires that the two grippers do not collide and do not compete for the same surface:

$$\mathrm{compat}(g_A,g_B)=1\;\Longleftrightarrow\;\mathcal{V}_A(T_hT_{O,g_A})\cap\mathcal{V}_B(T_hT_{O,g_B})=\emptyset\;\;\wedge\;\;\operatorname{dist}(\mathcal{C}_A,\mathcal{C}_B)\ge d_{\min}$$

where $\mathcal{V}_\bullet$ is the swept collision volume of each gripper (with margin) and $\mathcal{C}_\bullet$ are the contact regions on the object. Candidate handovers are ranked by a score such as

$$S_h=w_1\min\big(w(q_A),\,w(q_B)\big)+w_2\,\mathrm{margin}_{\text{joint}}+w_3\,Q(g_B)-w_4\,(C_A+C_B)$$

where $w(q_\bullet)$ is the manipulability of each arm at the handover, $\mathrm{margin}_{\text{joint}}$ is the smaller joint-limit margin, $Q(g_B)$ is the receiver's grasp quality, and $C_A,C_B$ are motion costs. The receiver's grasp $g_B$ should also belong to the set the next task step accepts, which is what makes the handover a regrasp and not just a move.

The feasible meeting region is approximately the intersection of the two arms' reachable workspaces. A cell that places both arms near mid-range, away from singularities and joint limits, is usually better than one at the edge of either arm's reach.

#### Handover Sequence

| Step | Giver A | Receiver B |
| --- | --- | --- |
| 1 | Carry object to $T_h$ and hold in compliance | Move to pre-handover pose offset along its approach axis |
| 2 | Hold | Linear, guarded approach to the grasp pose |
| 3 | Hold | Close gently (limited force), confirm contact and width or vacuum |
| 4 | Begin lowering stiffness or releasing | Confirm load share on the force/torque sensor |
| 5 | Open after B's verification | Support the load, update payload parameters |
| 6 | Retreat along a verified clear path | Hold or continue the task |

The giver opens only after the receiver's hold is verified. Verification combines finger width or vacuum level with the wrist force/torque reading, because a grasp can close on a wrong surface and still report a plausible width.

#### Internal Forces in the Overlap

While both arms hold the object, the system is a closed kinematic chain. Static equilibrium of a rigid object fixes only the sum of the two applied wrenches:

$$w_A+w_B+w_{\text{ext}}=0$$

The difference, a squeeze or twist called the **internal wrench**, is not determined by equilibrium. It is set by any relative position error $\Delta$ between the two arms' commanded object poses and their stiffnesses. In a one-axis simplification with Cartesian stiffnesses $K_A$ and $K_B$, the two arms act like springs in series:

$$F_{\text{int}}\approx\Big(K_A^{-1}+K_B^{-1}\Big)^{-1}\Delta$$

For example, $K_A=K_B=2000\,\text{N/m}$ and $\Delta=3\,\text{mm}$ give $1000\times0.003=3\,\text{N}$ of squeeze. Lowering the giver's stiffness to $200\,\text{N/m}$ gives $K_{\text{eq}}\approx182\,\text{N/m}$ and about $0.55\,\text{N}$. This is why the releasing arm is switched to a compliant mode (impedance or admittance control, in which the arm behaves as a programmable spring-damper) before both grippers are closed on the object. Real arms are multi-axis and the model is a simplification.

#### Tool-to-Tool Handover on One Arm

A single arm with a tool changer or a second tool can hand an object between its own end-effectors, for example a suction tool to a parallel-jaw gripper using a pedestal or a holding fixture. The object rests on or against the fixture while the tool change happens, which is a placement-based regrasp with a fixed transfer pose.

#### Dual-Arm Handover versus Placement Regrasp

| Criterion | Placement-based | Dual-arm handover |
| --- | --- | --- |
| Hardware | One arm and a surface | Two arms or grippers sharing a workspace |
| Pose uncertainty | Added by release and re-pick | Small, the object stays held |
| Cycle time | Adds place, release, re-perceive, pick | Overlapped, usually faster |
| Planning complexity | Discrete graph search | Joint two-arm planning with compatibility checks |
| Fragile or unstable objects | Risky to set down | Preferred |

### Human-Robot Handover

#### Phases

1. **Pre-handover**: detect intent, pick the time and place, and move the object to a presentation pose.
2. **Physical transfer**: the load shifts from one holder to the other while both are in contact.
3. **Post-handover**: the giver confirms release, retreats, and restores its own payload and state.

#### Robot-to-Human Handover

- **Presentation pose.** Choose $T_h$ so the part intended for the human (a handle, the graspable end) faces the person and is unobstructed, and the robot's gripper covers a different region. With a robot-held region $\mathcal{R}_r$ and an offered region $\mathcal{R}_h$ on the object surface, the regions must be separated by at least the human hand's width, $d_h$, with a margin [Inference: typical adult hand breadth is on the order of 0.1 m, which varies between people].
- **Reach comfort.** Place the object within the person's comfortable reach, typically in front of the torso at a height between waist and chest, and offset so the person need not lean [Inference: individual comfort varies].
- **Approach motion.** Smooth, predictable motion helps the person anticipate the handover. A minimum-jerk profile, which for normalized time $\tau=t/T$ is

$$x(t)=x_0+(x_f-x_0)\big(10\tau^{3}-15\tau^{4}+6\tau^{5}\big)$$

produces zero velocity and acceleration at both ends and a bell-shaped speed profile, similar to human reaching.

- **Release trigger.** Release is triggered by load transfer, not by a timer. A robot whose wrist force/torque sensor measures the supporting force $F_z(t)$ for an object of weight $W=mg$ can define the **load-transfer ratio**

$$\lambda(t)=1-\frac{F_z(t)}{W}\in[0,1]$$

which is about $0$ when the robot carries the whole weight and approaches $1$ when the human has taken it. The gripper opens when $\lambda\ge\lambda_{\text{th}}$ for $n_{\text{hold}}$ consecutive samples. The persistence requirement rejects transients such as a bump or a tug. The threshold and hold count are tuned per object and sensor [Inference], and the tool's own weight must be compensated in the force reading.

- **Timeout.** If no transfer occurs within a limit, the robot retracts or re-offers, so it never waits indefinitely with the object extended.

#### Human-to-Robot Handover

- **Perception with a hand in the scene.** The hand occludes the object and can be mistaken for object geometry. Segment the hand and estimate its pose, then plan the grasp from the remaining visible surface.
- **Hand-aware grasp selection.** Treat the hand (plus a margin) as an obstacle in the collision check, and prefer grasps on regions the person is not touching. The object's weight and center of mass influence which region is safe to hold.
- **Closing rule.** Close when the gripper is at the grasp pose and the hand is still, with limited speed and force so a finger caught between pads is not crushed. Soft or compliant pads add margin.
- **Transfer detection.** After closing, the robot confirms that the person has let go by watching its own supporting force rise toward $W$, meaning $F_z/W\ge\lambda_{\text{th}}$, before it retreats.

#### Safety

Handovers involve intended contact with a person, so speed, force, and pressure limits come from a risk assessment of the specific cell, tool, and object. The robot-safety standards ISO 10218 and ISO/TS 15066 are commonly cited [Unverified: check current editions and regional requirements, as these documents have been revised]. Motion planning and force thresholds do not replace safety-rated functions.

```mermaid
flowchart TD
    A["Carry object to presentation pose"] --> B["Hold pose and signal readiness"]
    B --> C{"Human hand inside reach zone?"}
    C -- No --> B
    C -- Yes --> D["Switch to compliant hold"]
    D --> E{"Load-transfer ratio above threshold for n samples?"}
    E -- Not yet --> D
    E -- Timeout --> X["Abort: retract or re-offer"]
    E -- Yes --> F["Open gripper"]
    F --> G{"Release confirmed?"}
    G -- No --> X
    G -- Yes --> H["Retreat and restore payload"]
```

**Key Points**

- Handover timing is event-driven (load transfer), not time-driven.
- The robot must never retreat with the object still partially held by a person, and must never release before the human hold is established.
- Human variability (hand speed, grasp choice, hesitation) means the robot needs timeouts, recovery behaviors, and conservative force limits.

### In-Hand and Extrinsic Regrasping

#### Finger Gaiting, Rolling, and Sliding

With a multi-fingered hand, the grasp can change without releasing the object:

- **Finger gaiting**: some fingers hold the object while others lift and reposition. The holding subset must maintain stability by itself (by force closure, or supplemented by palm support or gravity), otherwise the object drops when a finger lifts.
- **Rolling**: a contact point moves across the object surface without slipping, and the object rotates as the finger moves.
- **Sliding**: a contact slips deliberately under controlled normal force and friction.

These methods need accurate contact-location estimates and reliable friction models, and tactile sensing is commonly used to detect slip and contact change. Real-hand reliability is lower than in simulation because of friction uncertainty and unmodeled compliance [Inference].

#### Pivoting with a Parallel-Jaw Gripper

A parallel-jaw gripper can rotate an object about the line joining its two pads by modulating the grip force. Two pads with circular contact patches of radius $r$, friction coefficient $\mu$, and normal force $F_n$ each can resist a torque about the grasp axis of up to $\tfrac{2}{3}\mu F_n r$ per pad (uniform pressure assumption), or $\tfrac{4}{3}\mu F_n r$ in total. If the CoM is at distance $d$ from the grasp axis and its offset makes an angle $\phi$ with the downward vertical, gravity produces a torque $m g d\sin\phi$ about the axis. Slip starts when

$$m g d\,|\sin\phi| > \tfrac{4}{3}\mu F_n r \quad\Longleftrightarrow\quad F_n < \frac{3\,m g d\,|\sin\phi|}{4\,\mu\,r}$$

The object can therefore be rotated toward its gravitational equilibrium ($\phi\to0$) by reducing $F_n$ below this threshold and then re-tightening once the orientation is reached. The friction model is an idealization, and real patches deform and vary with pressure, so the threshold must be calibrated on the real object [Inference].

#### Extrinsic Dexterity

A gripper with few degrees of freedom can change the grasp by using the environment. Examples include pushing the object against a wall or table edge so it rotates between the fingers, letting gravity swing the object about a pinch point, or using a fixed peg as a pivot. Planning these actions requires a contact model of object-environment and object-finger interaction, often based on limit surfaces, which describe the set of wrenches an object can resist before sliding on a support. Outcomes are sensitive to friction and contact geometry.

#### Dynamic Regrasping

Tossing the object briefly and catching it with a new grasp, or swinging it about the grasp, can change the grasp quickly. These methods need precise dynamic models and fast control, are sensitive to object and surface properties, and suit only robust objects [Speculation: their reliability in unstructured cells is limited].

**Example**

This Python code evaluates the pivoting slip threshold for several angles and implements a load-transfer release detector for a robot-to-human handover. The signals are synthetic, and the outputs are the expected results for these parameters.

```python
import numpy as np

G = 9.81

def pivot_slip_force(m, d, mu, r, phi_deg):
    """Two-finger normal force (N) below which gravity rotates the object about the grasp axis."""
    return 3.0 * m * G * d * abs(np.sin(np.radians(phi_deg))) / (4.0 * mu * r)

for phi in (10, 30, 60, 90):
    f = pivot_slip_force(m=0.4, d=0.03, mu=0.5, r=0.008, phi_deg=phi)
    print(f"phi = {phi:2d} deg: slip below F_n = {f:5.2f} N")

def release_time(fz, weight, dt=0.1, lam_th=0.7, n_hold=2):
    """Return the time at which the gripper should open, or None if no transfer is confirmed.
    fz: sequence of measured vertical supporting forces (N), already tared for the tool."""
    count = 0
    for k, f in enumerate(fz):
        lam = 1.0 - f / weight              # load-transfer ratio
        count = count + 1 if lam >= lam_th else 0
        if count >= n_hold:
            return round(k * dt, 1)
    return None

W = 0.6 * G                                  # 5.886 N object weight
fz_true = [W] * 10 + [5.0, 4.0, 3.0, 2.0, 1.0, 0.5, 0.4]   # human takes the load from t = 1.0 s
fz_bump = [W] * 5 + [1.0] + [W] * 5                        # single-sample dip, then full load again
print("human takes the object  ->", release_time(fz_true, W))
print("single-sample force dip ->", release_time(fz_bump, W))
```

**Output**

```text
phi = 10 deg: slip below F_n =  3.83 N
phi = 30 deg: slip below F_n = 11.04 N
phi = 60 deg: slip below F_n = 19.12 N
phi = 90 deg: slip below F_n = 22.07 N
human takes the object  -> 1.5
single-sample force dip -> None
```

The pivot threshold grows with the CoM angle, since gravity torque is largest when the CoM offset is horizontal. The detector releases at $t=1.5\,\text{s}$, after two consecutive samples with $\lambda\ge0.7$, and ignores the one-sample dip, which would have triggered a premature release without the persistence requirement.

### Learning-Based and Task-and-Motion Planning Approaches

- **Task and motion planning (TAMP)** treats regrasp and handover as symbolic actions (pick, place, handover) whose geometric feasibility is resolved by motion planning. Frameworks that sample continuous parameters (grasps, placements, meeting poses) and call a motion planner inside a discrete search are commonly used. MoveIt Task Constructor composes pick, place, and connect stages in a related way. Available features change between versions, so consult current documentation.
- **Manipulation planning with modes** models the configuration space as a set of modes (object free, object grasped by A, resting on support) connected by transition configurations. Regrasp and handover are mode transitions.
- **Learned placement and regrasp selection** predicts stable or grasp-friendly placements from point clouds, so regrasping can be planned for objects with no CAD model [Speculation: a fast-moving research area, verify methods against current literature].
- **Reinforcement and imitation learning** trains policies for in-hand reorientation and reactive regrasping. Results in simulation often exceed those on hardware, because of contact-model mismatch, and domain randomization and tactile feedback are used to narrow the gap.
- **Failure-triggered regrasp** uses slip or drop detection from force, tactile, or vision signals to trigger re-perception and a new grasp plan.
- **Learned handover policies** for human interaction are trained from demonstrations or human-subject data. They require careful safety constraints, since learned policies give no per-sample guarantees.

### Sensing, Verification, and Recovery

| Stage | Signals | Purpose |
| --- | --- | --- |
| Before release | Gripper width, vacuum, wrist force/torque | Confirm the object is supported and stable before opening |
| After release | Camera or touch probe | Re-estimate object pose to cancel release error |
| Re-pick | Finger width, motor current, vacuum, weight | Confirm the new grasp is acquired on the intended surface |
| Handover | Receiver's grip signals, force/torque load share | Confirm transfer before the giver opens |
| In-hand manipulation | Tactile arrays, joint torque | Detect slip, contact position change |
| Human handover | Hand tracking, force/torque | Detect intent, hand position, load transfer |

Recovery actions, in increasing order of effort: re-perceive and retry the same grasp, choose another grasp from the ranked list, use a different transfer state (a fixture instead of a free surface), nudge the object to a better pose, and finally escalate to an operator.

### Failure Modes and Mitigation

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Object tips or rolls on release | Small stability margin, fast release, sloped support | Require a minimum margin, slow placement, use a nest or soft surface |
| Re-pick misses the object | Pose error after release | Re-perceive, mechanical registration, wider finger opening |
| Fingertips hit the support during re-pick | Insufficient half-height or finger reach | Choose another placement or grasp, use thin fingers or a side approach |
| Squeeze or twist during overlap | Internal forces from position error between two arms | Compliant giver, gradual force ramp, brief overlap |
| Object dropped in handover | Giver opens before the receiver's hold is verified | Require verification of receiver's grip and load share |
| Premature release to a human | Noise or bump read as load transfer | Persistence requirement, filtered force, tool-weight compensation |
| Robot retreats with object still held by person | No confirmation of transfer | Require transfer detection or a hold timeout and re-offer |
| Finger pinch on a human hand | Closing too fast or too hard near the hand | Hand keep-out margin, limited closing speed and force, soft pads |
| Regrasp plan unreachable at run time | Shared-pose overlap not checked | Check feasibility at a common pose, including IK branch continuity |
| In-hand slip during gaiting | Friction overestimated, insufficient holding contacts | Conservative friction, keep a force-closure subset, tactile slip detection |
| Pivot overshoot | Delayed force modulation, unmodeled damping | Slower pivoting, calibrate thresholds, damped force ramp |
| Extra cycle time from repeated regrasps | Poor initial grasp choice | Forward-looking grasp selection, check $\mathcal{G}_{\text{init}}\cap\mathcal{G}_{\text{goal}}$ first |

### Evaluation Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| Regrasp count | Number of intermediate transfer states $k$ | Lower is usually better |
| Overall success rate | $p_{\text{total}}=p_0\prod_i p_i\,p_{\text{pl}}$ | Depends on the object set and gripper |
| Cycle time | Sum of pick, regrasp, transport, and place times | Compare overlapped and sequential plans |
| Pose error after release | Difference between commanded and measured resting pose | Sizes the re-pick tolerance |
| Internal force peak | Maximum squeeze during a dual-arm overlap | Should stay below object and gripper limits |
| Handover success and drop rate | Fraction of transfers completed without a drop | Report object set and human participants |
| Transfer duration | Time from contact to confirmed release | Include timeouts and retries |
| Human-comfort and fluency measures | Idle time, concurrent motion, subjective ratings | Human-subject studies vary widely |
| Planning time | Time to find a regrasp or handover plan | Includes feasibility checks |

Comparisons across papers should be made carefully because object sets, grippers, sensors, and protocols differ.

### Design Guidelines and Method Selection

| Situation | Suitable strategy | Reasoning |
| --- | --- | --- |
| Pick and goal grasp sets overlap | No regrasp, pick with a goal-compatible grasp | Fastest and most reliable |
| Single arm, rigid robust parts, flat workspace | Placement-based regrasp with re-perception | Simple hardware |
| High-volume single part type | Fixture-assisted regrasp | Mechanical registration removes uncertainty |
| Two arms available, fragile or unstable object | Dual-arm handover | Object never set down |
| Parts that must be mated in an exact orientation | Regrasp into a nest, then pick with a goal grasp | Pose is registered before insertion |
| Item handed to or from a person | Force-triggered handover with hand-aware grasp | Safe and adaptive |
| Multi-fingered hand with reliable tactile sensing | In-hand regrasp | No placement needed |
| Simple gripper, need a small rotation | Pivoting or extrinsic regrasp | Extends the gripper's capability |
| High uncertainty in friction or pose | Conservative plans, sensing, and closed-loop verification | Avoids relying on precise models |

Additional practical points:

- Precompute reachability maps and grasp sets offline, and check intersections online.
- Keep regrasp transfer poses near mid-workspace, away from joint limits and singularities.
- Log scans, candidates, selected plans, and outcomes for every transfer, because failure analysis depends on recorded release poses, forces, and verification signals.
- Validate force thresholds, release triggers, and stiffness settings on real objects before increasing speed.

**Conclusion**

Regrasping and handover solve the same underlying problem: the grasp that acquires an object is often not the grasp the task needs, so the plan must include a controlled grasp change. Placement-based regrasp searches a bipartite graph of grasps and stable placements, where two grasps are linked only if both are feasible at a shared resting pose. Dual-arm handover avoids the release but introduces a closed kinematic chain, whose internal forces are controlled by compliance, staged release, and verified load transfer. Human-robot handover adds perception of the human hand, event-driven release based on load-transfer detection, and safety limits. In-hand and extrinsic methods extend simple grippers by using finger motion, friction modulation, or the environment. Across all of these, the main levers are choosing the initial grasp with the goal in mind, limiting uncertainty added at each transfer, verifying every grasp change with sensing, and preferring the plan with the fewest and most reliable transfers.

**Related Topics**

- Force closure, grasp wrench space, and grasp quality metrics
- Stable placement analysis and support polygon computation
- Reachability maps, capability maps, and manipulability
- Inverse kinematics branches, singularities, and redundancy resolution
- Impedance and admittance control for contact tasks
- Closed-chain dual-arm control and internal force regulation
- Tactile sensing and slip detection
- In-hand manipulation and finger gaiting
- Task and motion planning for manipulation
- Hand tracking and human intent recognition
- Collaborative robot safety standards and risk assessment
- Fixture and nest design for part registration

**Next Steps**

- Extend the placement-based example to check shared-pose overlap $\Theta_f(g)\cap\Theta_f(g')$ with sampled positions and rotations, and compare the number of regrasp links with and without the overlap test.
- Add IK and gripper-collision checks to the feasibility rule, using a real arm model, and measure how many candidate links survive.
- Implement a dual-arm overlap simulation with two Cartesian stiffness values and verify the series-stiffness estimate of the internal force.
- Replace the synthetic force signal in the handover detector with logged wrist force/torque data, and tune $\lambda_{\text{th}}$ and $n_{\text{hold}}$ against false triggers.
- Measure pivoting slip thresholds for a real object and compare them with the friction-model prediction.