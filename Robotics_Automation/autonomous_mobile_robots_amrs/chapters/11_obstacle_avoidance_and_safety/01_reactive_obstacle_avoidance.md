## Reactive Obstacle Avoidance


### Overview

**Reactive obstacle avoidance** is a class of methods in which an Autonomous Mobile Robot (AMR) computes its motion command directly from the *current* sensor data, with little or no internal world model, no long-horizon planning, and minimal memory. The mapping from perception to action is fast and typically stateless (or has only a short memory), which makes these methods the natural implementation of the lowest layer of the navigation stack that protects the robot and its surroundings when higher-level plans are stale, incomplete, or wrong.

The term "reactive" comes from the *reactive/behavior-based* paradigm in robotics (Brooks' subsumption architecture, Arkin's motor schemas): behaviors are tight sensor-to-actuator loops running at high rate. The alternative is **deliberative** planning, which builds and searches a model of the world. Real AMRs combine both in a hybrid architecture.

```mermaid
flowchart TD
    A[Mission / Task planner] --> B[Global path planner]
    B -->|"global path (seconds to minutes)"| C[Local planner / trajectory tracker]
    C -->|"nominal cmd_vel (10-50 Hz)"| D[Reactive avoidance layer]
    S[Range sensors: LiDAR, depth, ultrasonic, bumpers] --> D
    D -->|"modified cmd_vel (50-200 Hz)"| E[Velocity limiter / safety supervisor]
    E --> F[Motor controllers]
    F --> G[Robot]
    G --> S
    S --> C
    H[Certified safety scanner] -->|"hardware stop"| F
```

**Key Points**

- Reactive methods trade optimality and completeness for speed, simplicity, and robustness to a changing environment.
- They act on the most recent scan or sensor frame, so they respond to unmapped and moving obstacles within one control cycle.
- They are **local**: they cannot reason about dead ends or distant goals, so they suffer from local minima (traps) unless supervised by a global planner.
- They are **not a substitute for certified functional safety** (safety-rated scanners, safety PLCs): reactive avoidance is a *performance* layer that reduces the frequency of protective stops, while the safety layer guarantees stopping.

### Problem Formulation

At each cycle the layer receives:

- A nominal (desired) command $\mathbf{u}_{nom}=(v_{nom},\omega_{nom})$ from a path tracker or teleoperator, or a goal direction.
- Sensor data: for a 2D LiDAR, ranges $r_k$ at bearings $\phi_k$ (in the robot frame), $k=1,\dots,K$; equivalently obstacle points $\mathbf{o}_k=r_k[\cos\phi_k,\sin\phi_k]^T$.
- The robot's state and limits (footprint, $v_{max}$, $\omega_{max}$, accelerations).

It outputs a safe command $\mathbf{u}=(v,\omega)$ that follows $\mathbf{u}_{nom}$ as closely as possible while keeping the robot out of collision. In optimization terms:

$$\mathbf{u}^*=\arg\min_{\mathbf{u}\in\mathcal{U}_{safe}}\ \|\mathbf{u}-\mathbf{u}_{nom}\|_W^2$$

where $\mathcal{U}_{safe}$ is the set of commands that are collision-free (or from which the robot can still stop) given the current sensor data. Most reactive methods are different ways of approximating this problem cheaply.

### Sensing Inputs and Preprocessing

| Sensor | Data | Reactive-layer considerations |
| --- | --- | --- |
| 2D LiDAR | Polar ranges in a plane (10–40 Hz, 180°–360°) | Standard input; blind to obstacles above/below the scan plane |
| 3D LiDAR / depth camera | Point cloud / depth image | Project into a 2D obstacle map or range-scan-like polar histogram; handle ground removal |
| Ultrasonic / IR rangers | Sparse cone-shaped ranges | Wide beam, specular reflections, cross-talk; fill gaps around the robot |
| Bumpers / contact sensors | Binary contact | Last resort; triggers stop-and-back-up behavior |
| Cliff sensors | Downward range | Detect drop-offs as "obstacles" |
| Radar | Range and Doppler | Provides obstacle radial velocity for dynamic avoidance |

**Preprocessing steps**

1. **Filtering:** discard invalid returns ($r<r_{min}$ or $r>r_{max}$), median-filter isolated spikes, and remove the robot's own body (self-hits).
2. **Frame transformation and time alignment:** transform points to the robot frame using the pose at the scan timestamp, correcting for motion during a rotating-LiDAR sweep (motion de-skew).
3. **Ground and ceiling rejection** for 3D sensors: keep points within the vertical band the robot occupies (between floor clearance height and robot height).
4. **Obstacle inflation:** enlarge each obstacle by the robot's radius (or use the true footprint) so the robot can be treated as a point:



   $$d_{eff}(\mathbf{o})=\|\mathbf{o}\|-r_{robot}-d_{margin}$$
5. **Sensor-to-actuation latency compensation:** account for delay $T_d$ by predicting obstacle positions in the robot frame after the robot moves during the latency, or by adding a stopping-distance margin $v\,T_d$.

### Classical Reactive Methods

#### 1. Bug algorithms

Bug algorithms (Lumelsky and Stepanov) use only local contact sensing and a known goal direction, and are provably complete in a static planar world under idealized assumptions.

- **Bug1:** move toward the goal; on hitting an obstacle, circumnavigate its entire boundary, record the closest point to the goal, return to it, and leave toward the goal. Guaranteed to reach the goal if it is reachable; path length is bounded by $D+\tfrac{3}{2}\sum_iP_i$ ($D$ = straight-line distance, $P_i$ = obstacle perimeters).
- **Bug2:** follow the straight "m-line" from start to goal; on hitting an obstacle, follow its boundary until the m-line is met again at a point closer to the goal than the hit point, then leave. Often shorter than Bug1 but its worst case is worse.
- **Tangent Bug:** uses range data to compute the locally shortest tangent-based route; switches between motion-to-goal and boundary following using a distance-based criterion (leave when the heuristic distance $d_{reach}<d_{followed}$).

Bug methods are useful pedagogically and for very low-cost robots, but assume perfect localization of the goal direction, point robots, and zero-noise contact/range sensing [Inference: these assumptions are rarely met; practical implementations add tolerance margins].

#### 2. Potential field methods

The robot is treated as a particle moving under an artificial potential $U(\mathbf{q})=U_{att}(\mathbf{q})+U_{rep}(\mathbf{q})$ (Khatib, 1986), and the command follows the negative gradient.

**Attractive potential** (quadratic near the goal, conic far away to bound the force):

$$U_{att}(\mathbf{q})=\begin{cases}\tfrac12k_a\|\mathbf{q}-\mathbf{q}_g\|^2 & \|\mathbf{q}-\mathbf{q}_g\|\le d^*\\ d^*k_a\|\mathbf{q}-\mathbf{q}_g\|-\tfrac12k_a(d^*)^2 & \text{otherwise}\end{cases}$$



$$\mathbf{F}_{att}=-\nabla U_{att}=\begin{cases}-k_a(\mathbf{q}-\mathbf{q}_g) & \|\mathbf{q}-\mathbf{q}_g\|\le d^*\\ -\dfrac{d^*k_a(\mathbf{q}-\mathbf{q}_g)}{\|\mathbf{q}-\mathbf{q}_g\|} & \text{otherwise}\end{cases}$$

**Repulsive potential** from each obstacle with distance $\rho$ and influence radius $\rho_0$:

$$U_{rep}(\mathbf{q})=\begin{cases}\tfrac12k_r\left(\dfrac{1}{\rho(\mathbf{q})}-\dfrac{1}{\rho_0}\right)^2 & \rho(\mathbf{q})\le\rho_0\\ 0 & \rho(\mathbf{q})>\rho_0\end{cases}$$



$$\mathbf{F}_{rep}=k_r\left(\frac{1}{\rho}-\frac{1}{\rho_0}\right)\frac{1}{\rho^2}\,\nabla\rho\quad(\rho\le\rho_0)$$

The total force is $\mathbf{F}=\mathbf{F}_{att}+\sum_j\mathbf{F}_{rep,j}$. For a **unicycle** AMR, the force is converted to commands by aligning heading with the force direction:

$$\omega=k_\theta\,\text{wrap}(\text{atan2}(F_y,F_x)-\theta),\qquad v=\text{clip}\big(k_v\|\mathbf{F}\|\cos(\text{heading error}),\,0,\,v_{max}\big)$$

**Known weaknesses of classical potential fields** (Koren and Borenstein, 1991):

1. **Local minima** where attractive and repulsive forces cancel (U-shaped obstacles, symmetric configurations).
2. **Oscillation** in narrow corridors, where repulsion from both walls alternates.
3. **No passage between closely spaced obstacles** because their repulsive fields add up in the gap.
4. **Instability at high speed** near obstacles (high gain, discontinuous scan data).
5. **Goal non-reachability with nearby obstacles** (GNRON): when the goal lies within an obstacle's influence, the repulsion prevents reaching it. Fixed by scaling repulsion by distance-to-goal, $U_{rep}\leftarrow U_{rep}\cdot\|\mathbf{q}-\mathbf{q}_g\|^n$.

Mitigations include navigation functions (local-minimum-free by construction on sphere-worlds), harmonic potential fields, random-walk escapes, and virtual-goal or wall-following fallbacks.

**Example** (Python, potential-field command generator from a 2D scan):

```python
import numpy as np

def wrap(a):
    return np.arctan2(np.sin(a), np.cos(a))

def potential_field_cmd(goal_xy_robot, scan_ranges, scan_angles,
                        k_att=1.0, k_rep=0.5, rho0=1.2, r_robot=0.3,
                        v_max=0.8, w_max=1.5, k_theta=2.0):
    """goal_xy_robot: goal in the robot frame. Returns (v, omega)."""
    goal = np.asarray(goal_xy_robot, float)
    d_goal = np.linalg.norm(goal)

    # Attractive force (saturated linear)
    d_star = 1.0
    f_att = k_att * goal if d_goal <= d_star else k_att * d_star * goal / d_goal

    # Repulsive force from every valid return
    f_rep = np.zeros(2)
    for r, a in zip(scan_ranges, scan_angles):
        if not np.isfinite(r):
            continue
        rho = r - r_robot
        if rho <= 0.02:
            rho = 0.02
        if rho < rho0:
            n = -np.array([np.cos(a), np.sin(a)])              # unit vector away from obstacle
            f_rep += k_rep * (1.0/rho - 1.0/rho0) / rho**2 * n

    f = f_att + f_rep
    heading_err = wrap(np.arctan2(f[1], f[0]))                 # in the robot frame, heading = 0
    w = np.clip(k_theta * heading_err, -w_max, w_max)
    v = np.clip(np.linalg.norm(f) * np.cos(heading_err), 0.0, v_max)
    if abs(heading_err) > np.pi/2:                             # force points behind: rotate first
        v = 0.0
    return v, w
```

**Key Points**

- The repulsive force grows as $1/\rho^3$ near an obstacle, so clip or saturate it to avoid huge commands from a single noisy return.
- Sum over a *subsampled* set of scan points, or normalize by the number of returns, so denser sensors do not inflate the repulsion.
- Add a stuck-detection routine (little progress toward the goal over a time window) that triggers an escape behavior.

#### 3. Vector Field Histogram (VFH, VFH+, VFH*)

VFH (Borenstein and Koren, 1991) replaces the raw force-summation of potential fields with a **polar histogram** that summarizes obstacle density by direction and picks a free steering direction.

**Procedure**

1. Maintain a local **certainty grid** (a small occupancy grid) centered on the robot.
2. For each active cell $c_{ij}$ with certainty $C_{ij}$, distance $d_{ij}$, and bearing $\beta_{ij}$, compute an obstacle vector magnitude:



   $$m_{ij}=C_{ij}^2\,(a-b\,d_{ij})$$

   with constants $a,b$ chosen so the magnitude falls to zero at the window edge.
3. Accumulate magnitudes into angular sectors $k$ of width $\alpha$ (e.g., $5^\circ$) to obtain the **polar obstacle density** $h_k=\sum_{ij\in\text{sector }k}m_{ij}$.
4. **Smooth** the histogram (moving average).
5. **Threshold**: sectors with $h_k<\tau$ are *free* (candidate directions); adjacent free sectors form **valleys**.
6. **Select** the valley whose direction is closest to the goal direction; wide valleys ($\ge s_{max}$ sectors) are steered through near the goal-side edge, and narrow valleys are steered through their center.
7. **Speed reduction** as a function of the obstacle density in the chosen direction.

**VFH+** adds (a) inflation of obstacles by the robot radius plus a safety distance to remove the need for a size assumption, (b) a **binary** and **masked** polar histogram that accounts for the robot's minimum turning radius (blocking directions unreachable due to kinematic limits), and (c) a cost function for valley-candidate direction selection:

$$g(c)=\mu_1\,\Delta(c,k_t)+\mu_2\,\Delta(c,\theta)+\mu_3\,\Delta(c,k_{prev})$$

where $\Delta(\cdot,\cdot)$ is the angular difference between the candidate direction $c$ and, respectively, the goal direction $k_t$, the current heading $\theta$, and the previously chosen direction $k_{prev}$, with $\mu_1>\mu_2+\mu_3$ for goal-directed behavior.

**VFH*** adds a look-ahead search (A* on a tree of VFH+ steps) to escape trap situations that VFH+ cannot resolve.

**Key Points**

- Histogram representation handles noisy and sparse data gracefully, and it can pass through narrow openings that defeat potential fields.
- Requires tuning of the threshold $\tau$, sector width, smoothing, and the valley-width constant.
- Steering is a *direction*, so a separate rule sets speed (typically decreasing with obstacle proximity and with turn magnitude).

**Example** (Python, simplified polar-histogram direction selector from a range scan):

```python
import numpy as np

def vfh_direction(ranges, angles, goal_bearing, r_robot=0.3, d_safe=0.2,
                  sector_deg=5.0, r_max=3.0, thresh=0.8, wide_valley=12):
    """Returns (best_bearing, min_range_in_direction) or (None, None) if blocked."""
    n_sec = int(round(360.0 / sector_deg))
    hist = np.zeros(n_sec)
    for r, a in zip(ranges, angles):
        if not np.isfinite(r) or r > r_max:
            continue
        m = (r_max - r) / r_max                                   # linear magnitude weighting
        # Enlargement angle: obstacle occupies +-gamma to account for the robot radius
        gamma = np.arcsin(np.clip((r_robot + d_safe) / max(r, r_robot + d_safe + 1e-3), 0, 1))
        lo, hi = a - gamma, a + gamma
        for ang in np.arange(lo, hi + 1e-9, np.radians(sector_deg)):
            k = int(((np.degrees(ang) % 360.0) // sector_deg)) % n_sec
            hist[k] = max(hist[k], m)                             # binary-style occupancy by max
    free = hist < thresh

    # Find valleys (contiguous free sectors, circular)
    if free.all():
        valleys = [(0, n_sec - 1)]
    elif not free.any():
        return None, None
    else:
        start = int(np.argmin(free))                              # first blocked sector
        rot = np.roll(free, -start)
        valleys, i = [], 0
        while i < n_sec:
            if rot[i]:
                j = i
                while j + 1 < n_sec and rot[j + 1]:
                    j += 1
                valleys.append(((i + start) % n_sec, (j + start) % n_sec))
                i = j + 1
            else:
                i += 1

    def sector_to_bearing(k):                                      # sector index -> radians in (-pi, pi]
        b = np.radians((k + 0.5) * sector_deg)
        return np.arctan2(np.sin(b), np.cos(b))

    best, best_cost = None, np.inf
    for (s, e) in valleys:
        width = ((e - s) % n_sec) + 1
        if width >= wide_valley:                                   # wide: two candidates near the edges + goal
            cands = [(s + wide_valley // 2) % n_sec, (e - wide_valley // 2) % n_sec]
        else:                                                      # narrow: the center
            cands = [(s + width // 2) % n_sec]
        for k in cands:
            b = sector_to_bearing(k)
            cost = abs(np.arctan2(np.sin(b - goal_bearing), np.cos(b - goal_bearing)))
            if cost < best_cost:
                best, best_cost = b, cost
    return best, best_cost
```

[Inference: this is a compact didactic version; full VFH+ uses a certainty grid, primary/masked polar histograms with hysteresis thresholds, and kinematic masking.]

#### 4. Nearness Diagram (ND) and Smooth Nearness Diagram (SND)

The **Nearness Diagram** navigation (Minguez and Montano) classifies the local situation into one of five **situations** based on the presence of free walking areas (gaps), the goal's position relative to the gap, and the presence of obstacles within a security distance, then applies a situation-specific control law:

| Situation | Condition (summary) | Action |
| --- | --- | --- |
| High safety, goal in region (HSGR) | Free path toward the goal | Move directly to the goal |
| High safety, goal not in region (HSWR) | Gap exists but is not toward the goal | Steer toward the gap edge nearest the goal |
| High safety, wide region (HSWR-wide) | Wide free gap | Steer along the side of the gap |
| Low safety 1 (LS1) | Obstacles within the security distance on one side | Steer away from the closer side, into the gap |
| Low safety 2 (LS2) | Obstacles within the security distance on both sides | Center between the two sides |

ND handles dense, cluttered, and narrow environments well. **SND** replaces the discrete situations with a *smooth* blend of two navigation laws (a "solution" gap-following law and an obstacle-avoiding law), reducing the oscillations caused by switching.

#### 5. Velocity Obstacle family (VO, RVO, ORCA)

For **dynamic obstacles**, avoidance in the *velocity space* handles time explicitly. A **velocity obstacle** $VO_{A|B}^{\tau}$ is the set of relative velocities that would lead to a collision between agent $A$ and obstacle $B$ within time horizon $\tau$:

$$VO_{A|B}^{\tau}=\{\mathbf{v}\mid\exists t\in[0,\tau]:\ \mathbf{p}_A+t\,(\mathbf{v}-\mathbf{v}_B)\in D(\mathbf{p}_B,\,r_A+r_B)\}$$

where $D(\mathbf{p},r)$ is the disc of radius $r$ centered at $\mathbf{p}$. The agent chooses a velocity outside the union of all VOs, as close as possible to its preferred velocity $\mathbf{v}_{pref}$.

- **RVO (Reciprocal VO):** assumes both agents share the avoidance effort, eliminating the oscillations of the basic VO when two agents avoid each other.
- **ORCA (Optimal Reciprocal Collision Avoidance):** each agent's constraint is a *half-plane* in velocity space, so the velocity selection is a **linear program** (solved in $O(n)$ for $n$ neighbors), enabling large-scale multi-agent navigation:

$$\mathbf{v}^{new}=\arg\min_{\mathbf{v}\in ORCA_A^{\tau}}\|\mathbf{v}-\mathbf{v}_{pref}\|,\quad ORCA_{A|B}^{\tau}=\{\mathbf{v}\mid(\mathbf{v}-(\mathbf{v}^{opt}_A+\tfrac12\mathbf{u}))\cdot\mathbf{n}\ge0\}$$

with $\mathbf{u}$ the smallest change in relative velocity that avoids the VO boundary, and $\mathbf{n}$ its outward normal. Non-holonomic variants (NH-ORCA) track a holonomic ORCA velocity through a bounded-error differential-drive model.

**Key Points**

- VO methods need estimates of *obstacle velocity* (from tracking, radar, or communication in fleets) and assume the obstacle continues at constant velocity.
- ORCA is decentralized and scales to hundreds of agents, but assumes all agents follow the same reciprocal rule; with non-cooperative agents (humans), the reciprocal share is set to the full responsibility of the robot.

#### 6. Dynamic Window Approach (as a reactive layer)

DWA (search in the feasible velocity window, scored for goal progress, clearance, and speed) is often deployed as a reactive local planner; it adds an *admissibility* condition (the robot can stop before the nearest obstacle along a candidate arc), which makes it a natural reactive collision-avoider that respects acceleration limits. See the dedicated treatment of DWA for details.

#### 7. Curvature Velocity Method and Lane-Curvature Method

The **Curvature Velocity Method** (Simmons) formulates avoidance as a constrained optimization in the $(v,\omega)$ space: obstacles impose constraints on the admissible curvatures ($\kappa=\omega/v$) as a function of speed, and the method maximizes a weighted objective of speed, goal heading, and distance traveled. The **Lane-Curvature Method** adds a lane-selection layer to improve performance in corridors.

### Safety-Envelope Approaches

Many production AMRs implement reactive avoidance as a **velocity limiter** driven by geometric fields around the robot, rather than steering.

#### Speed-and-separation monitoring (SSM)

Stopping-distance-based speed limit: given the free distance $d_{free}$ along the direction of motion, allow speed such that the robot can stop with margin:

$$v\le v_{max}^{(safe)}(d_{free})=\sqrt{2\,a_{dec}\,\max(0,\;d_{free}-d_{margin}-v\,t_{lat})}\;\;\Longrightarrow\;\;v\le-a_{dec}t_{lat}+\sqrt{(a_{dec}t_{lat})^2+2a_{dec}(d_{free}-d_{margin})}$$

where $a_{dec}$ is the (conservative) braking deceleration, $t_{lat}$ the total sensing-to-braking latency, and $d_{margin}$ a fixed safety buffer. The second form is the closed-form solution of $v\,t_{lat}+v^2/(2a_{dec})=d_{free}-d_{margin}$.

#### Speed-dependent protective fields

Protective and warning fields (rectangles or polygons ahead of the robot) whose length increases with speed:

$$L_{field}(v)=v\,t_{lat}+\frac{v^2}{2a_{dec}}+d_{margin}$$

with field sets switched by speed and steering direction (for example, a left-biased field when turning left). Object detection inside the **warning** field reduces speed; inside the **protective** field it commands a stop. In certified systems, switching between field sets must satisfy the safety-integrity requirements of the sensor and controller [Inference: consult the applicable standard (e.g., ISO 3691-4, IEC 61496, ISO 13849) for requirements].

#### Reactive steering with a "collision cone" or "safe corridor"

Compute the free angular corridor and constrain the steering command to remain inside it, then scale speed by the minimum clearance:

$$\omega\in[\omega_{min}(\text{scan}),\ \omega_{max}(\text{scan})],\qquad v=v_{nom}\cdot\text{sat}\!\left(\frac{d_{front}-d_{stop}}{d_{slow}-d_{stop}}\right)$$

where $d_{front}$ is the clearance in the direction of motion, $d_{stop}$ the stop threshold, and $d_{slow}$ the distance at which slowdown begins.

**Example** (Python, velocity limiter and steering repair on top of a nominal command):

```python
import numpy as np

def reactive_filter(v_nom, w_nom, scan_ranges, scan_angles,
                    r_robot=0.3, d_margin=0.15, a_dec=0.8, t_lat=0.15,
                    look_arc=np.radians(35), v_max=1.0, w_max=1.5):
    """Scale speed by clearance in the motion direction; bias steering away from the nearest side."""
    ranges = np.asarray(scan_ranges, float)
    angles = np.asarray(scan_angles, float)
    valid = np.isfinite(ranges)
    ranges, angles = ranges[valid], angles[valid]

    # Predicted heading over the latency: steer direction
    dir_angle = 0.0 if v_nom >= 0 else np.pi
    dtheta = np.arctan2(np.sin(angles - dir_angle), np.cos(angles - dir_angle))

    # Clearance in the frontal cone (swept width = robot diameter approximated via lateral distance)
    lateral = np.abs(ranges * np.sin(dtheta))
    forward = ranges * np.cos(dtheta)
    in_path = (np.abs(dtheta) < look_arc) & (forward > 0) & (lateral < r_robot + d_margin)
    d_free = forward[in_path].min() - r_robot if in_path.any() else np.inf

    # Stopping-distance-based speed limit
    if np.isfinite(d_free):
        d_avail = max(d_free - d_margin, 0.0)
        c = a_dec * t_lat
        v_lim = -c + np.sqrt(c*c + 2*a_dec*d_avail)
    else:
        v_lim = v_max
    v = np.sign(v_nom) * min(abs(v_nom), v_lim, v_max)

    # Lateral repair: push steering away from the closer side within a side window
    left  = ranges[(dtheta > 0.2) & (dtheta < 1.4)]
    right = ranges[(dtheta < -0.2) & (dtheta > -1.4)]
    dl = left.min() if left.size else 3.0
    dr = right.min() if right.size else 3.0
    push = 0.0
    for d, sgn in ((dl, -1.0), (dr, +1.0)):                       # near left -> steer right (negative)
        if d < 1.0:
            push += sgn * (1.0 - d) * 1.2
    w = np.clip(w_nom + push, -w_max, w_max)
    return v, w
```

### Handling Dynamic Obstacles Reactively

Dynamic obstacles (people, forklifts, other AMRs) require anticipation because their positions change during the avoidance maneuver.

1. **Obstacle tracking.** Cluster range returns into objects, associate across frames (nearest neighbor, Hungarian assignment), and estimate velocity with a Kalman filter under a constant-velocity model:



   $$\mathbf{x}_{k+1}=\begin{bmatrix}I&\Delta t\,I\\0&I\end{bmatrix}\mathbf{x}_k+\mathbf{w}_k,\qquad \mathbf{x}=[\mathbf{p}^T,\mathbf{v}^T]^T$$
2. **Time to collision (TTC).** For an obstacle at relative position $\mathbf{p}_{rel}$ with relative velocity $\mathbf{v}_{rel}$ and combined radius $R$, the earliest collision time solves $\|\mathbf{p}_{rel}+t\,\mathbf{v}_{rel}\|=R$:



   $$t_c=\frac{-\mathbf{p}_{rel}\cdot\mathbf{v}_{rel}-\sqrt{(\mathbf{p}_{rel}\cdot\mathbf{v}_{rel})^2-\|\mathbf{v}_{rel}\|^2(\|\mathbf{p}_{rel}\|^2-R^2)}}{\|\mathbf{v}_{rel}\|^2}$$

   (valid when the discriminant is non-negative and $t_c>0$). Slow down or steer when $t_c<t_{thresh}$ (e.g., 2–4 s [Inference: application dependent]).
3. **Velocity-obstacle avoidance** in the velocity space (see above), with a time horizon $\tau$ matched to the robot's braking time.
4. **Conservative prediction**: inflate the predicted region by an uncertainty envelope that grows with time (covariance-based or a fixed growth rate), and give priority to yielding in ambiguous encounters.
5. **Social conventions**: for pedestrian environments, pass on a consistent side (for example, keep-right), maintain a personal-space buffer (larger toward the front), and reduce speed near humans [Inference: these conventions vary by culture and site rules].

### Behavior Coordination and Arbitration

Reactive avoidance is rarely a single algorithm; it is integrated with the nominal navigation behavior via **arbitration** or **fusion**:

| Scheme | Mechanism | Notes |
| --- | --- | --- |
| **Subsumption / priority** | Higher-priority behavior (avoid) overrides the lower (go-to-goal) when triggered | Simple, but abrupt switching |
| **Motor schema / vector summation** | Weighted sum of behavior outputs (potential-field style) | Smooth blending; local minima |
| **Command filtering (safety filter)** | Nominal command modified minimally to satisfy safety constraints | Preserves the nominal behavior when safe |
| **Voting / command fusion** | Each behavior votes over candidate commands; the top-scoring candidate wins (DAMN architecture) | Handles conflicts explicitly |
| **Finite-state machine** | States: cruise, slow, avoid, backup, escape, wait | Transparent and testable |

#### Control Barrier Function (CBF) safety filter

A principled "minimal modification" filter is a **Control Barrier Function** quadratic program. Define a safe set $\mathcal{C}=\{\mathbf{x}\mid h(\mathbf{x})\ge0\}$, where $h$ is, for instance, the signed distance to the nearest obstacle minus a margin. The safe command is:

$$\mathbf{u}^*=\arg\min_{\mathbf{u}}\ \|\mathbf{u}-\mathbf{u}_{nom}\|^2\quad\text{s.t.}\quad L_fh(\mathbf{x})+L_gh(\mathbf{x})\,\mathbf{u}\ge-\alpha\,h(\mathbf{x})$$

with a class-$\mathcal{K}$ function (here linear, gain $\alpha>0$). For a single-integrator or unicycle-with-offset-point model, the constraint is linear in $\mathbf{u}$, so the QP is tiny and solvable in microseconds. For unicycle kinematics, using the offset point (a point at distance $d$ ahead of the axle) avoids the relative-degree problem [Inference: exact handling depends on the model and the barrier definition; higher-relative-degree barriers need extensions (exponential/high-order CBFs)]. The CBF filter provides a formal forward-invariance guarantee of the safe set *under model assumptions*, which is attractive compared with heuristic potential fields.

**Key Points**

- Filtering (rather than replacing) the nominal command keeps the robot on task when there is no hazard.
- QP infeasibility (no safe command exists) must trigger a hard fallback (stop or brake at the maximum deceleration).

### Handling Local Minima and Deadlocks

| Failure | Detection | Recovery |
| --- | --- | --- |
| **Local minimum / trap** (potential field, VFH, DWA) | Little net progress toward the goal over a time window; oscillating commands | Escape behavior: random perturbation, wall-following, virtual goal, or request replanning from the global planner |
| **Oscillation in corridors** | Sign changes in $\omega$ at high frequency | Low-pass filter commands; hysteresis on side selection; a "commit" timer holding the chosen direction |
| **Narrow-passage refusal** | No admissible command with the inflated footprint | Shrink the inflation temporarily; use the true footprint; rotate to align with the gap |
| **Blocked path (dynamic)** | Persistent obstacle in the path beyond a time threshold | Wait, then replan around; report the blockage to fleet management |
| **Dead end** | All directions blocked but the way back is open | Back-up behavior (rear sensing needed) and replan |
| **Symmetric standoff (head-on)** | Zero lateral velocity while both agents yield | Symmetry breaking: a consistent side preference or ID-based priority |

### Safety, Functional Safety, and Fallbacks

- **Layering.** Reactive avoidance (performance) sits beneath the mission and path layers and *above* the certified safety layer. A safety-rated LiDAR with configurable protective fields triggers a category-rated stop independent of software, so a fault in the reactive layer cannot cause an unsafe motion.
- **Fail-safe defaults.** On sensor timeout, stale data, or self-diagnosed inconsistency, command zero velocity (or a controlled deceleration) rather than continuing.
- **Blind-spot management.** Limit speed where sensor coverage is incomplete (e.g., when reversing without rear sensing, at corners with limited visibility), or add extra sensors and mirrors/lights.
- **Sensor limitations.** Transparent/reflective surfaces (glass, mirrors), black absorbing materials, thin obstacles (chains, cables), overhanging or protruding loads, and low obstacles below the scan plane can be missed by a 2D LiDAR; use 3D sensing, multiple scan heights, or depth cameras to cover them.
- **Latency budget.** Include sensor acquisition, processing, communication, and actuation delay in the stopping-distance calculation.
- **Verification.** Test with standardized obstacle test pieces at the required detection sizes and speeds; measure the actual stopping distances loaded and unloaded on representative floor conditions.

[Inference: exact obligations (detection capability, stopping performance, performance level) depend on the applicable standards and the risk assessment; consult them (e.g., ISO 3691-4, ISO 13849-1, IEC 61508) for a real deployment.]

### Comparison of Reactive Methods

| Method | Handles dynamic obstacles | Uses robot kinematics | Local-minimum risk | Narrow gaps | Computation | Typical use |
| --- | --- | --- | --- | --- | --- | --- |
| Bug algorithms | No | No | None (idealized) | Limited | Very low | Education, minimal robots |
| Potential fields | Weakly | Weak | High | Poor | Very low | Simple avoidance layers |
| VFH / VFH+ | Weakly | VFH+: yes | Moderate | Good | Low | Cluttered indoor navigation |
| Nearness Diagram / SND | Weakly | Some | Low–moderate | Very good | Low | Dense, narrow environments |
| Velocity obstacles / ORCA | Yes (explicit) | Holonomic (NH-ORCA extends) | Low | Moderate | Low (LP) | Multi-agent, crowds |
| DWA | Weakly | Yes (accel limits) | Moderate | Moderate | Low–moderate | Standard ROS local planner |
| Speed-and-separation limiter | Yes (by speed) | Yes | N/A (no steering) | N/A | Very low | Safety envelope on AMRs |
| CBF safety filter | Yes (with prediction) | Yes (via model) | Low (min. modification) | Moderate | Low (small QP) | Formal safety filtering |

### Tuning and Parameter Guidance

| Parameter | Effect | Guidance |
| --- | --- | --- |
| Influence radius $\rho_0$ / safety distance | Larger: earlier, gentler avoidance; smaller: risk near obstacles | At least the stopping distance at the current speed plus margin |
| Repulsive gain $k_r$ / histogram threshold $\tau$ | Higher: more conservative | Raise until the robot keeps a comfortable margin without refusing gaps |
| Sector width / angular resolution | Finer: more precise gap detection; costlier | Match the sensor angular resolution (e.g., 1–5°) |
| Speed-reduction profile | Steeper: safer; gentler: faster progress | Base on the stopping-distance formula, not arbitrary constants |
| Smoothing / hysteresis | Reduces dithering; increases reaction lag | Tune with the highest expected speed and densest clutter |
| Latency margin $t_{lat}$ | Larger: safer; slower | Measure end-to-end (scan timestamp to motor response) |
| Inflation radius | Larger: safer; may block narrow passages | Use the real footprint where possible, with a modest margin |
| Prediction horizon $\tau$ (VO) | Longer: earlier avoidance; more conservative in crowds | Set to a small multiple of the braking time |

**Tuning workflow**

1. Establish the **stopping distance** (loaded, worst-case floor) experimentally, then set the speed-limit curve from it.
2. Tune avoidance in **static** scenarios: single obstacle, wall approach at varying angles, corridor, doorway, and U-shaped trap.
3. Introduce **noise and dropout** (simulated or real) to ensure filters and thresholds are robust.
4. Test **dynamic** scenarios: crossing, head-on, overtaking, and sudden appearance from behind an occlusion.
5. Add **escape/recovery** behaviors and verify they trigger neither too early nor too late.
6. Validate the **fallback chain** (reactive layer failure leads to the safety scanner stop) through fault injection.

### Common Problems and Remedies

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Robot oscillates left-right near obstacles | Repulsion alternates; overly high gains; sensor noise | Low-pass filter; hysteresis/commit timer; lower gains |
| Robot stops for phantom obstacles | Noisy returns, dust/rain, reflective floors | Median/temporal filtering (require persistence over $n$ scans); min-cluster-size filter |
| Fails to enter doorways | Inflation too large; repulsion from both sides | Use the true footprint; VFH/ND-style gap methods; align to the gap |
| Robot skims walls | Weak repulsion; low margin | Increase the safety distance or gain; add a lateral-clearance term |
| Collides with low or thin obstacles | Sensor blind spot | 3D sensing; extra low-mounted rangers; cliff/bumper sensors |
| Too slow overall | Overly conservative speed limits | Base limits on the actual stopping distance; use speed-dependent fields |
| Trapped in U-shaped obstacles | Local minima | Global replanning, escape behaviors, look-ahead (VFH*) |
| Late reaction at high speed | Latency underestimated | Measure the latency; add its distance to the margin; scale fields by speed |
| Deadlock with another AMR | Symmetric yielding | Priority rules, asymmetric side preference, fleet-level traffic management |
| Erratic behavior at scan discontinuities | Rotating-LiDAR motion distortion | Motion-compensate (de-skew) the scans |

### Validation Workflow

1. **Component tests:** unit-test the geometric primitives (stopping-distance formula, TTC, gap detection, VO/ORCA constraints) against analytic cases.
2. **Static scenario suite:** repeated runs over a standard set (wall approach at angles, pole, corridor, doorway, U-trap, cluttered room) measuring success rate, minimum clearance, and time-to-goal.
3. **Dynamic scenario suite:** pedestrian crossing at varied speeds, head-on encounters, sudden obstacle appearance, and multi-robot encounters; measure the minimum separation and the number of stops.
4. **Robustness tests:** sensor noise, dropouts, latency injection, and partial occlusion of the sensor.
5. **Stopping-performance tests:** measured braking distances from several speeds and loads on typical floor conditions, compared with the model.
6. **Long-duration field trials:** logs of near-miss events, protective-stop counts, and unnecessary slowdowns; refine parameters accordingly.
7. **Regression via simulation/replay:** replay recorded scans (rosbag) through the reactive layer to confirm the same or better behavior after code or parameter changes.

**Metrics:** collision count, minimum obstacle distance, protective-stop frequency, mean speed loss due to avoidance, command smoothness (jerk, $\omega$ sign-change rate), time-to-goal, escape/recovery invocations, computation time per cycle, and end-to-end latency.

### Implementation in ROS 2 / Nav2

- **Collision Monitor (`nav2_collision_monitor`).** Sits between the controller and the base driver, subscribing to sensors (LaserScan, PointCloud2, Range, Polygon) and evaluating configurable **polygons** (stop, slowdown, limit, and approach zones). Actions include **stop**, **slowdown** (scale speed), **limit** (cap speed), and **approach** (time-to-collision-based deceleration) [Inference: exact action names and parameters follow recent Nav2 releases; verify against the installed version's documentation]. It functions as a software safety envelope independent of the local planner.
- **Local planners as reactive layers.** DWB (a DWA implementation), Regulated Pure Pursuit (curvature/proximity regulation and collision checking along the arc), and MPPI (sampling-based, with an obstacle-cost critic) provide avoidance integrated with tracking.
- **Costmap-based safety.** The local costmap (obstacle and inflation layers) supplies the obstacle representation; keeping the local costmap small and high-rate improves reactivity.
- **Velocity smoother.** Downstream of the avoidance modules to limit acceleration and jerk.
- **Standalone reactive nodes.** A custom node can subscribe to `sensor_msgs/LaserScan` and `cmd_vel_nav`, apply the filters above, and publish `cmd_vel`, typically at 30–100 Hz.

Illustrative Collision Monitor configuration:

```yaml
collision_monitor:
  ros__parameters:
    base_frame_id: "base_footprint"
    odom_frame_id: "odom"
    cmd_vel_in_topic: "cmd_vel_smoothed"
    cmd_vel_out_topic: "cmd_vel"
    transform_tolerance: 0.2
    source_timeout: 1.0
    base_shift_correction: true
    stop_pub_timeout: 2.0
    polygons: ["PolygonStop", "PolygonSlow"]
    PolygonStop:
      type: "circle"
      radius: 0.35
      action_type: "stop"
      min_points: 4
      visualize: true
      polygon_pub_topic: "polygon_stop"
    PolygonSlow:
      type: "polygon"
      points: "[[1.0, 0.5], [1.0, -0.5], [-0.4, -0.5], [-0.4, 0.5]]"
      action_type: "slowdown"
      min_points: 4
      slowdown_ratio: 0.3
      visualize: true
      polygon_pub_topic: "polygon_slowdown"
    observation_sources: ["scan"]
    scan:
      type: "scan"
      topic: "scan"
```

**Debugging tips**

- Visualize the protective and warning polygons, the obstacle points that triggered them, and the resulting velocity scaling in RViz.
- Log the raw versus filtered `cmd_vel` and the identity of the triggering rule to understand slowdowns.
- Confirm sensor timestamps, frames, and TF availability; stale or mismatched transforms are a frequent cause of phantom stops.

**Conclusion**

Reactive obstacle avoidance closes a fast loop between sensing and motion so that an AMR can respond to obstacles that no plan anticipated. The methods form a spectrum: geometric and heuristic laws (Bug, potential fields), direction-selection methods (VFH family, Nearness Diagram), velocity-space methods that account for dynamics and moving agents (DWA, velocity obstacles, ORCA), and speed-and-separation envelopes and control-barrier-function filters that minimally modify a nominal command while preserving a safety guarantee under model assumptions. Their common weaknesses (local minima, oscillation, sensor blind spots, and dependence on latency and stopping distance) are addressed by pairing them with a global planner, filtering and hysteresis, escape behaviors, and conservative, measurement-based speed limits. Above all, reactive avoidance is a performance layer: it should sit on top of, not replace, an independent certified safety system that guarantees stopping when everything else fails.

**Related Topics**

- Dynamic Window Approach and local planners in Nav2
- Vector Field Histogram variants and Nearness Diagram navigation
- Velocity Obstacles, RVO, and ORCA for multi-agent avoidance
- Control Barrier Functions and safety filters
- Speed-and-separation monitoring and protective-field design
- Safety-rated LiDAR scanners and functional safety standards (ISO 3691-4, ISO 13849)
- Nav2 Collision Monitor and costmap layers
- Obstacle tracking and motion prediction (Kalman filtering, TTC)
- Social navigation and human-aware motion planning
- Local minima escape, recovery behaviors, and stuck detection
- Sensor fusion for obstacle detection (2D/3D LiDAR, depth cameras, ultrasonic)
- Emergency stopping, braking models, and stopping-distance validation