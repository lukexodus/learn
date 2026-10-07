## Pure Pursuit Controllers


### Overview

**Pure pursuit** is a geometric path-tracking controller. At every control cycle it selects a **lookahead point** on the reference path at a fixed (or speed-dependent) distance $L_d$ from the robot, then commands the constant-curvature arc that would carry the robot from its current pose to that point. The name comes from the analogy of a pursuer that always steers directly toward a moving target ahead of it on the path.

The algorithm originated in the early 1990s in autonomous ground vehicle research (Coulter, CMU Robotics Institute, 1992) and remains one of the most widely deployed tracking controllers in mobile robotics because it is:

- **Simple**: one main parameter (the lookahead distance) and a closed-form solution.
- **Cheap**: microsecond-scale computation per cycle.
- **Robust**: tolerant of noisy or piecewise-linear paths, since it targets a point rather than differentiating the path.
- **Intuitive**: behavior is easy to predict and debug.

**Key Points**

- Pure pursuit is a **path-following** law (geometric, not time-parameterized). It does not by itself enforce the timing of a trajectory; a separate speed controller sets the forward velocity.
- It requires only the robot pose $(x, y, \theta)$ and a sequence of waypoints or a parametric path.
- It applies directly to differential-drive, Ackermann/bicycle, and tricycle AMRs; holonomic robots can use it for translation while heading is controlled separately.
- The controller is essentially a proportional heading controller on the angle to the lookahead point, with a gain that scales with $1/L_d$.

### Geometric Derivation

#### Setup

Let the robot have rear-axle position $(x, y)$ and heading $\theta$ in the world frame. Let the lookahead point be $(x_g, y_g)$ at Euclidean distance $L_d$ from the robot. Express the goal point in the robot frame:

$$\begin{bmatrix} x_g^r \\ y_g^r \end{bmatrix} =
\begin{bmatrix} \cos\theta & \sin\theta \\ -\sin\theta & \cos\theta \end{bmatrix}
\begin{bmatrix} x_g - x \\ y_g - y \end{bmatrix}$$

where $x_g^r$ is the forward component and $y_g^r$ the lateral component (positive to the left).

#### Circular arc through the goal point

The robot must travel along a circle of radius $R$ that is **tangent to the robot's heading** at the robot position and passes through the goal point. Because the circle is tangent to the heading direction, its center lies on the robot's lateral axis at distance $R$. The center is at $(0, R)$ in the robot frame (positive $R$ for a left turn).

The goal point lies on the circle, so:

$$(x_g^r)^2 + (y_g^r - R)^2 = R^2$$

Expanding:

$$(x_g^r)^2 + (y_g^r)^2 - 2 R y_g^r = 0$$

Since $L_d^2 = (x_g^r)^2 + (y_g^r)^2$:

$$R = \frac{L_d^2}{2\,y_g^r}$$

The **curvature** is therefore:

$$\kappa = \frac{1}{R} = \frac{2\,y_g^r}{L_d^2}$$

Equivalently, letting $\alpha$ be the angle between the robot heading and the line to the goal point, so that $y_g^r = L_d\sin\alpha$:

$$\boxed{\kappa = \frac{2\sin\alpha}{L_d}}$$

#### Steering commands

**Differential drive / unicycle.** With forward speed $v$:

$$\omega = v\,\kappa = \frac{2v\sin\alpha}{L_d}$$

Wheel speeds for wheel radius $r$ and track width $b$:

$$\omega_R = \frac{v + \omega b/2}{r}, \qquad \omega_L = \frac{v - \omega b/2}{r}$$

**Ackermann (bicycle) model.** With wheelbase $\ell$, referenced to the rear axle:

$$\delta = \arctan(\ell\kappa) = \arctan\!\left(\frac{2\ell\sin\alpha}{L_d}\right)$$

The steering angle is then clipped to $|\delta|\le\delta_{max}$, equivalent to a minimum turning radius $R_{min} = \ell/\tan\delta_{max}$.

**Key Points**

- The arc is always tangent to the current heading, so the robot never commands an instantaneous lateral jump.
- If the goal point is directly ahead ($\alpha=0$), $\kappa=0$ and the robot drives straight.
- If the goal point is behind the robot ($|\alpha|>90^\circ$), the geometry is degenerate for a forward-only vehicle; implementations handle this with a rotate-in-place phase or by selecting a different lookahead point.

### Algorithm

```mermaid
flowchart TD
    A[Get pose x, y, theta and reference path] --> B[Find closest point on path to robot]
    B --> C[Compute lookahead distance L_d]
    C --> D[Search forward along path for the point at distance L_d]
    D --> E[Transform lookahead point into robot frame]
    E --> F["Compute curvature kappa = 2 y_r / L_d^2"]
    F --> G[Choose linear speed v, possibly curvature-regulated]
    G --> H["Compute omega = v * kappa or delta = atan(l * kappa)"]
    H --> I[Apply velocity and steering limits]
    I --> J[Publish command]
    J --> A
```

#### Step-by-step

1. **Localize on the path.** Find the path index (or parameter value) closest to the robot. To avoid jumping backward or to a distant loop in self-approaching paths, search only from the previously found index forward within a bounded window.
2. **Determine $L_d$.** Use a constant value or a speed-dependent one (below).
3. **Find the lookahead point.** Walk forward along the polyline (or solve for the intersection of a circle of radius $L_d$ centered on the robot with each path segment), and take the first intersection ahead of the closest point.
4. **Transform to the robot frame** and compute $y_g^r$.
5. **Compute curvature** $\kappa = 2y_g^r/L_d^2$.
6. **Set commands** ($v$, $\omega$ or $\delta$), applying velocity, acceleration, and steering limits.

#### Circle-segment intersection for the lookahead point

For a path segment from $\mathbf{p}_1$ to $\mathbf{p}_2$ with direction $\mathbf{d}=\mathbf{p}_2-\mathbf{p}_1$ and robot position $\mathbf{c}$, define $\mathbf{f}=\mathbf{p}_1-\mathbf{c}$. Solve $\|\mathbf{f}+t\mathbf{d}\|=L_d$ for $t\in[0,1]$:

$$a=\mathbf{d}\cdot\mathbf{d},\quad b=2\,\mathbf{f}\cdot\mathbf{d},\quad c_0=\mathbf{f}\cdot\mathbf{f}-L_d^2$$



$$t=\frac{-b\pm\sqrt{b^2-4ac_0}}{2a}$$

Choose the larger valid $t$ (the intersection farther along the segment). If the discriminant is negative or $t\notin[0,1]$, move to the next segment.

### Implementation

**Example** (Python, differential drive with linear-interpolated lookahead):

```python
import numpy as np

def wrap(a):
    return np.arctan2(np.sin(a), np.cos(a))

class PurePursuit:
    def __init__(self, path, lookahead_gain=0.5, l0=0.3,
                 l_min=0.3, l_max=1.5, v_max=0.8, w_max=1.5):
        self.path = np.asarray(path)          # (N, 2) waypoints
        self.k, self.l0 = lookahead_gain, l0
        self.l_min, self.l_max = l_min, l_max
        self.v_max, self.w_max = v_max, w_max
        self.idx = 0                          # progress index (monotone)

    def _closest_index(self, pos, window=30):
        hi = min(self.idx + window, len(self.path))
        d = np.linalg.norm(self.path[self.idx:hi] - pos, axis=1)
        self.idx += int(np.argmin(d))
        return self.idx

    def _lookahead_point(self, pos, Ld):
        for i in range(self.idx, len(self.path) - 1):
            p1, p2 = self.path[i], self.path[i + 1]
            d = p2 - p1
            f = p1 - pos
            a = d @ d
            if a < 1e-12:
                continue
            b = 2 * f @ d
            c = f @ f - Ld**2
            disc = b * b - 4 * a * c
            if disc < 0:
                continue
            sq = np.sqrt(disc)
            for t in ((-b + sq) / (2 * a), (-b - sq) / (2 * a)):
                if 0.0 <= t <= 1.0:
                    return p1 + t * d
        return self.path[-1]                  # fallback: final waypoint

    def compute(self, pose, v):
        x, y, th = pose
        pos = np.array([x, y])
        self._closest_index(pos)

        Ld = np.clip(self.k * abs(v) + self.l0, self.l_min, self.l_max)
        goal = self._lookahead_point(pos, Ld)

        # Goal in robot frame
        dx, dy = goal - pos
        xr =  np.cos(th) * dx + np.sin(th) * dy
        yr = -np.sin(th) * dx + np.cos(th) * dy
        L2 = xr * xr + yr * yr

        kappa = 2.0 * yr / max(L2, 1e-6)
        v_cmd = min(self.v_max, v if v > 0 else self.v_max)
        w_cmd = np.clip(v_cmd * kappa, -self.w_max, self.w_max)
        return v_cmd, w_cmd, goal, kappa
```

**Key Points**

- Using the *actual* distance $\sqrt{(x_g^r)^2+(y_g^r)^2}$ in the curvature formula (`L2` above), rather than the nominal $L_d$, is more accurate when the lookahead point is clamped to the path end or falls short of $L_d$.
- The progress index is kept monotone to prevent the controller from snapping to an earlier part of a path that passes near itself.
- Clip $\omega$ after computing it; if clipping is active, consider reducing $v$ in proportion to preserve the intended arc.

### Lookahead Distance Selection

The lookahead distance $L_d$ is the single most important tuning parameter.

| Small $L_d$ | Large $L_d$ |
| --- | --- |
| Tight tracking of the path | Smooth, stable motion |
| Fast recovery from lateral offset | Tends to **cut corners** |
| Oscillation / weaving around the path | Slow convergence to the path |
| High sensitivity to noise and path jitter | Overshoot of sharp turns |
| Can become unstable at high speed | Robust to localization noise |

#### Speed-adaptive lookahead

A widely used scheme scales the lookahead with speed to keep the loop's time-based behavior consistent:

$$L_d = \text{clip}\big(k_v\,|v| + L_0,\; L_{min},\; L_{max}\big)$$

Typical starting points [Inference: heuristics, tune per platform]: $k_v \approx 0.5$–$2.0$ s (a lookahead of 0.5–2 seconds of travel), and $L_0$ of one-third to one robot length.

#### Curvature- and error-adaptive lookahead

- **Curvature-based:** shrink $L_d$ on high-curvature sections so the robot does not cut the corner, and grow it on straights for smoothness.
- **Cross-track-error-based:** enlarge $L_d$ when the robot is far from the path so the approach angle is gentle; reduce it as the robot converges.
- **Time-based lookahead:** $L_d = v\cdot t_{la}$ with a lookahead *time* $t_{la}$ (e.g., 1.0–1.5 s), bounded by a minimum distance.

### Closed-Loop Dynamics and Stability

#### Linearized cross-track model

Consider straight-line tracking with cross-track error $e_y$ and heading error $e_\theta$ relative to the path. With the lookahead point on the straight line ahead, for small angles:

$$\sin\alpha \approx \frac{e_{y,\,goal}}{L_d}$$

and, taking $\alpha \approx -\left(e_\theta + \frac{e_y}{L_d}\right)$ (sign convention: positive $e_y$ means the robot is left of the path), the curvature command is:

$$\kappa \approx -\frac{2}{L_d}\left(e_\theta + \frac{e_y}{L_d}\right)$$

The kinematics for small angles are $\dot{e}_y = v\,e_\theta$ and $\dot{e}_\theta = v\kappa$. Substituting:

$$\dot{e}_y = v\,e_\theta, \qquad \dot{e}_\theta = -\frac{2v}{L_d}\,e_\theta - \frac{2v}{L_d^2}\,e_y$$

Combining gives a second-order system:

$$\ddot{e}_y + \frac{2v}{L_d}\,\dot{e}_y + \frac{2v^2}{L_d^2}\,e_y = 0$$

with natural frequency and damping ratio:

$$\omega_n = \frac{\sqrt{2}\,v}{L_d}, \qquad \zeta = \frac{1}{\sqrt{2}} \approx 0.707$$

**Key Points**

- For an ideal (instant-response) vehicle, the linearized pure pursuit is **always stable**, with a fixed damping ratio of about 0.707 regardless of $L_d$ and $v$.
- The convergence rate scales as $v/L_d$: a longer lookahead means slower convergence, a higher speed means faster convergence.
- Real vehicles add **steering/actuator lag, latency, and dynamics**, which lower the effective phase margin. If $L_d$ is too small relative to $v$ (i.e., $v/L_d$ too large compared with the actuator bandwidth), the loop oscillates or goes unstable. This is the origin of the speed-scaled lookahead rule.

#### Delay-induced instability (qualitative)

With a pure delay $T_d$ in the steering path, the phase lag at the crossover frequency is approximately $\omega_n T_d$. Keeping $\omega_n T_d \lesssim 0.3$–$0.5$ rad preserves adequate margin, implying:

$$L_d \gtrsim \frac{\sqrt{2}\,v\,T_d}{0.4}\;[\text{approximate}]$$

[Inference: an engineering rule of thumb, not a formal bound; verify with frequency-domain analysis of the actual plant.]

### Steady-State and Corner-Cutting Behavior

**Constant-curvature paths.** On a circular path of radius $R_p$, pure pursuit exhibits a steady-state lateral offset toward the inside of the curve. Because the controller aims at a point on the path ahead, the chord to that point lies inside the arc. For a lookahead distance $L_d\ll R_p$, the steady-state cross-track error is approximately:

$$e_{ss} \approx \frac{L_d^2}{2R_p}$$

This **inward bias** grows with $L_d^2$ and with curvature. There is no integral action, so the offset does not vanish by itself.

**Sharp turns.** At a corner in a polyline path, the lookahead point jumps onto the next segment before the robot reaches the corner, so the robot cuts the inside of the turn. Mitigations:

- Reduce $L_d$ near high-curvature sections (curvature-adaptive lookahead).
- Slow down before corners (curvature-regulated velocity).
- Smooth the path (e.g., splines, clothoids) before tracking.
- Add corner waypoints or "path-blending" constraints.

### Velocity Regulation

Pure pursuit is only a *steering* law; the speed is set independently. Good practice:

**Curvature-based speed limit** (keeps lateral acceleration $a_y = v^2\kappa$ bounded):

$$v \le \sqrt{\frac{a_{y,max}}{|\kappa|}}$$

**Regulated pure pursuit (RPP)** scales speed down for high curvature and near obstacles:

$$v = v_{des}\cdot \min\!\left(1,\; \frac{R_{path}}{R_{min,reg}}\right)$$

where $R_{path}=1/|\kappa|$ and $R_{min,reg}$ is the radius below which slowdown begins.

**Approach-to-goal scaling** for a smooth stop:

$$v = \min\big(v_{des},\; \sqrt{2\,a_{dec}\,d_{goal}}\big)$$

where $d_{goal}$ is the remaining distance to the goal and $a_{dec}$ is the allowed deceleration.

**Key Points**

- Regulating speed by curvature both improves accuracy in turns and limits lateral acceleration, which reduces slip and cargo disturbance.
- Apply a minimum speed floor (e.g., 0.05–0.1 m/s) to avoid stalling the controller at low speeds where the wheels' friction and stiction dominate.
- For true *trajectory* tracking, add a longitudinal loop on the along-track error so the robot meets the timestamps.

### Variants and Extensions

#### 1. Regulated Pure Pursuit (RPP)

Adds curvature-based and proximity-based velocity scaling, dynamic lookahead, rotation-to-heading at the start, and collision checking along the arc. It is the default choice in many ROS 2 Nav2 deployments for structured environments.

#### 2. Adaptive Pure Pursuit

The lookahead is computed online from speed, path curvature, and cross-track error, for example:

$$L_d = \text{clip}\!\left(k_v v + L_0 - k_\kappa|\kappa_{path}| + k_e|e_y|,\; L_{min},\; L_{max}\right)$$

#### 3. Pure Pursuit with Reversing

For reverse motion, the lookahead point is chosen *behind* the robot on the path, and the geometry is mirrored: use the rear direction as "forward," compute the curvature in that frame, and negate the linear velocity. Reversing on a vehicle with a front-referenced model needs care because the front steers the motion in the opposite sense (the zero-dynamics issue).

#### 4. Front-Axle or Center-Referenced Pure Pursuit

Classic pure pursuit references the **rear axle** (the point that moves along the tangent). Referencing a different point (for example the vehicle center or front axle) changes the geometry and the effective $L_d$; corrections to the curvature formula are needed. [Inference: the difference is negligible for small wheelbase-to-lookahead ratios but matters for long vehicles.]

#### 5. Three-Dimensional and Holonomic Versions

For holonomic platforms (mecanum/swerve), compute the translational velocity vector toward the lookahead point, $\mathbf{v}=v\,\hat{\mathbf{u}}_{goal}$, and control heading separately (e.g., keep a heading aligned with the path tangent or a commanded orientation).

#### 6. Vector Pursuit and Pure Pursuit with Heading Error

Standard pure pursuit ignores the heading of the path at the goal point. **Vector pursuit** uses screw theory to incorporate both position and orientation at the lookahead, improving tracking on curved paths. **Pure pursuit with heading correction** adds a term on the path heading error:

$$\omega = \frac{2v\sin\alpha}{L_d} + k_\theta\,(\theta_{path}-\theta)$$

[Inference: performance gains depend on the tuning and path quality; the added term departs from the pure geometric derivation.]

#### 7. Lookahead-Point Smoothing and Interpolation

Interpolate along the path continuously (rather than snapping to discrete waypoints) to avoid discontinuities in the commanded curvature when the lookahead point crosses a waypoint boundary.

### Comparison with Other Path/Trajectory Trackers

| Aspect | Pure Pursuit | Stanley | Kanayama (Lyapunov) | Feedback Linearization | MPC |
| --- | --- | --- | --- | --- | --- |
| Type | Geometric, lookahead-based | Geometric, front-axle-based | Nonlinear error feedback | Model-based cancellation | Optimization-based |
| Main parameter | $L_d$ | Gain $k$, softening $k_s$ | $k_x,k_y,k_\theta$ | Offset $d$, gains | Weights, horizon |
| Uses path heading | No | Yes | Yes | Indirectly | Yes |
| Uses reference velocity | No | No | Yes | Yes | Yes |
| Handles constraints | Clipping only | Clipping only | Clipping only | Clipping only | Native |
| Corner behavior | Cuts corners | Tighter | Depends on gains | Tight | Anticipates |
| Noise sensitivity | Low | Moderate | Moderate | Higher | Moderate |
| Computation | Very low | Very low | Very low | Very low | Higher |
| Time-parameterized tracking | No (needs extra loop) | No | Yes | Yes | Yes |

### Practical Considerations

#### Path preprocessing

- **Densify and smooth** sparse waypoints (spline fitting, resampling at uniform spacing, e.g., 0.05–0.1 m).
- **Remove cusps** and duplicated points; segment paths at direction reversals (a forward-only controller cannot handle a cusp within a single path).
- **Compute curvature along the path** for speed regulation and adaptive lookahead.

#### Goal handling

- Near the end of the path, the lookahead point degenerates to the final waypoint. As the robot approaches, $L_d$ shrinks toward the actual distance and the commanded curvature grows unbounded. Handle with: (1) a switch to a dedicated **goal-approach/point-stabilization** controller within a radius, (2) clamping the curvature, and (3) an explicit rotate-to-goal-heading phase.
- Define **goal tolerances** on position and yaw and avoid re-triggering once reached (latching).

#### Sensing and latency

- Noisy pose estimates translate into noisy $\alpha$; low-pass filter $\omega$ or the pose.
- Compensate the delay by predicting the pose forward by the latency $T_d$ before searching for the lookahead point.

#### Safety

- **Collision checking**: sample the arc defined by $(v,\omega)$ over a short horizon (e.g., 1–2 s) against the local costmap and reduce speed or stop if it intersects an obstacle. This is standard in RPP.
- **Path deviation limit**: abort/replan if $|e_y|$ exceeds a threshold (e.g., 1 m) to avoid following a path when significantly lost.
- **Limits**: enforce maximum velocities, accelerations, and steering rates with rate limiters downstream of the controller.

#### Initial approach

When the robot starts far from the path or with a large heading error, a lookahead point ahead of the closest point may lie behind or to the side of the robot. Best practice: **rotate in place** (or use a rotation-shim) until the heading error to the lookahead point is below a threshold (e.g., $<45^\circ$), then engage pure pursuit.

### Tuning Procedure

1. **Verify the path** is smooth and dynamically feasible for the platform (curvature $\le 1/R_{min}$).
2. **Choose the speed profile** first (nominal $v_{des}$, curvature-based limit, and accelerations).
3. **Set $L_0$ and $k_v$**: begin with $L_d \approx 1$ s of travel at nominal speed (bounded below by roughly the robot's length).
4. **Test on a straight line with an initial offset** (e.g., 0.3–0.5 m). If there is weaving, increase $L_d$; if convergence is sluggish, decrease $L_d$.
5. **Test on constant-radius arcs** of different radii; note the inward bias $\approx L_d^2/(2R_p)$ and shrink $L_d$ if it is unacceptable.
6. **Test corners** (90° polyline turns); enable curvature-adaptive lookahead and speed regulation as needed.
7. **Add latency compensation** and re-tune at the highest operating speed.
8. **Validate under disturbances**: payload changes, floor friction changes, and localization noise.

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Weaving/oscillation around the path | $L_d$ too small for speed/latency | Increase $L_d$ or $k_v$; compensate latency |
| Cuts corners | $L_d$ too large; sharp polyline | Curvature-adaptive $L_d$; smooth path; slow down |
| Slow convergence from offset | $L_d$ too large | Reduce $L_d$ or make it error-adaptive |
| Steady inside offset on arcs | Geometric bias $\propto L_d^2/R_p$ | Reduce $L_d$ on curves; add offset compensation |
| Spins at the start | Heading error large, lookahead point beside/behind | Rotate-to-heading shim before engaging |
| Sudden steering jumps | Discrete waypoint crossings; noisy pose | Interpolate; filter; densify the path |
| Overshoots at the goal | Curvature blow-up as $L_d\to0$ | Goal-approach mode; clamp curvature; decelerate |
| Instability at high speed | $\omega_n$ too high relative to actuator bandwidth | Increase $L_d$ with speed; reduce $v$ |

### Performance Metrics

- RMS and maximum **cross-track error** $e_y$
- **Heading error** RMS
- **Steady-state offset** on arcs and straights
- **Overshoot** after corners
- **Lateral acceleration** and **jerk** (ride comfort, load stability)
- **Path completion time** and average speed
- Number of **collision-avoidance interventions**
- **Goal reaching accuracy** (position and yaw)

### Example: Simulation with Latency Compensation

```python
import numpy as np

def simulate(path, pose0, T=60.0, dt=0.02, latency=0.08, v_des=0.6):
    pp = PurePursuit(path, lookahead_gain=1.2, l0=0.3,
                     l_min=0.3, l_max=1.5, v_max=v_des)
    pose = np.array(pose0, dtype=float)
    v = 0.0
    buf = [(0.0, 0.0)] * int(latency / dt)    # command delay buffer
    log = []
    for i in range(int(T / dt)):
        # Predict pose forward by the latency using the last commands
        x, y, th = pose
        pred = pose.copy()
        for vc, wc in buf:
            pred += dt * np.array([vc*np.cos(pred[2]), vc*np.sin(pred[2]), wc])
        v_cmd, w_cmd, goal, kappa = pp.compute(pred, v_des)

        # Curvature-based speed regulation
        if abs(kappa) > 1e-3:
            v_cmd = min(v_cmd, np.sqrt(0.5 / abs(kappa)))   # a_y,max = 0.5 m/s^2
        w_cmd = np.clip(v_cmd * kappa, -1.5, 1.5)

        buf.append((v_cmd, w_cmd))
        v_a, w_a = buf.pop(0)                  # delayed command actually applied
        pose += dt * np.array([v_a*np.cos(pose[2]), v_a*np.sin(pose[2]), w_a])
        pose[2] = np.arctan2(np.sin(pose[2]), np.cos(pose[2]))

        # Cross-track error to the closest path point (approximate)
        ey = np.min(np.linalg.norm(pp.path - pose[:2], axis=1))
        log.append((i*dt, *pose, ey))
        if np.linalg.norm(pose[:2] - pp.path[-1]) < 0.1:
            break
    return np.array(log)

# Sinusoidal test path
s = np.linspace(0, 20, 400)
path = np.column_stack([s, 2.0*np.sin(0.5*s)])
log = simulate(path, pose0=[0.0, -0.5, 0.0])
print(f"RMS cross-track error: {np.sqrt(np.mean(log[:,4]**2)):.3f} m")
print(f"Max cross-track error: {np.max(log[:,4]):.3f} m")
```

**Output** (representative; exact values depend on gains, delay, and path):

```plaintext
RMS cross-track error: ~0.05-0.15 m
Max cross-track error: ~0.4-0.6 m   (dominated by the initial 0.5 m offset)
```

### Implementation in ROS 2 / Nav2

- **Regulated Pure Pursuit** is provided as `nav2_regulated_pure_pursuit_controller::RegulatedPurePursuitController`, a `nav2_core::Controller` plugin that receives the global plan and current pose and returns a `TwistStamped`.
- Key features [Inference: exact feature set depends on the Nav2 release; verify against the installed version's documentation]: velocity-scaled lookahead, curvature-based and proximity-based speed regulation, approach-velocity scaling near the goal, collision detection along the projected arc, optional rotate-to-heading, and reversing support.

Illustrative configuration:

```yaml
controller_server:
  ros__parameters:
    controller_frequency: 20.0
    controller_plugins: ["FollowPath"]
    FollowPath:
      plugin: "nav2_regulated_pure_pursuit_controller::RegulatedPurePursuitController"
      desired_linear_vel: 0.6
      lookahead_dist: 0.6
      min_lookahead_dist: 0.3
      max_lookahead_dist: 0.9
      lookahead_time: 1.5
      use_velocity_scaled_lookahead_dist: true
      transform_tolerance: 0.1
      use_regulated_linear_velocity_scaling: true
      regulated_linear_scaling_min_radius: 0.9
      regulated_linear_scaling_min_speed: 0.25
      use_cost_regulated_linear_velocity_scaling: true
      use_collision_detection: true
      max_allowed_time_to_collision_up_to_carrot: 1.0
      use_rotate_to_heading: true
      rotate_to_heading_min_angle: 0.785
      rotate_to_heading_angular_vel: 1.8
      allow_reversing: false
      approach_velocity_scaling_dist: 0.6
```

- Pair the controller with a **velocity smoother** and the wheel-level velocity loops (e.g., via `ros2_control`'s `diff_drive_controller`).
- Visualize the lookahead point ("carrot") and the projected arc in RViz to debug tracking behavior.

### Limitations

- **No use of reference velocity or timing**: it is a path follower; time-parameterized tracking needs an added longitudinal controller.
- **Corner cutting and inward bias** on curves, growing with $L_d$.
- **No native constraint handling** (only clipping and heuristic regulation).
- **Speed/lookahead coupling**: fixed $L_d$ works only over a narrow speed range.
- **Ignores vehicle dynamics** (slip, lag, load transfer); relies on the kinematic model, which degrades at high speed or on low-friction surfaces.
- **Goal-approach degeneracy** as $L_d\to0$.
- **Nonholonomic reverse motion** needs special treatment.
- No formal global stability guarantee beyond the linearized analysis for an ideal vehicle [Inference: guarantees for the full nonlinear closed loop with actuator dynamics require additional assumptions].

**Conclusion**

Pure pursuit reduces path tracking to a single geometric idea: aim a constant-curvature arc at a point $L_d$ ahead on the path, $\kappa = 2y_g^r/L_d^2$. Its appeal is simplicity, low computation, and tolerance to noisy or piecewise paths; its behavior is governed almost entirely by the lookahead distance, which trades tracking tightness against smoothness and stability. Production-quality deployments enhance the basic law with speed-scaled or curvature-adaptive lookahead, curvature-based velocity regulation, latency compensation, rotate-to-heading start-up, careful goal-approach handling, and collision checking, as exemplified by Regulated Pure Pursuit in Nav2. Where precise timing, aggressive maneuvers, or explicit constraints are required, it is usually replaced or supplemented by model-based trackers such as Lyapunov controllers, feedback linearization, or MPC.

**Related Topics**

- Regulated Pure Pursuit and Nav2 controller plugins
- Stanley controller and front-axle path tracking
- Vector pursuit and screw-theory-based tracking
- Path smoothing and curvature-continuous path generation (splines, clothoids)
- Curvature-based velocity profiling and lateral acceleration limits
- Trajectory tracking control (Lyapunov-based laws)
- Model Predictive Control for path following (MPCC)
- Goal approach, docking, and point stabilization controllers
- Latency compensation and delay-aware control
- Collision checking along arcs and local costmaps
- Rotation shim and start-up alignment strategies
- Ackermann steering geometry and minimum turning radius