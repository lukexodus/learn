## Trajectory Generation and Planning

### Overview

Trajectory generation is the process of computing a time-parameterized path — position, velocity, acceleration, and sometimes jerk profiles — that a robotic system's actuators or end-effector must follow to move from an initial state to a goal state. It differs from path planning in that a path is a purely geometric sequence of configurations, while a trajectory adds the time dimension, specifying *when* the system should be at each point along that path.

**Key Points**

- Trajectory generation sits downstream of path planning: path planning answers "where," trajectory generation answers "when and how fast."
- Constraints from actuator limits (maximum velocity, acceleration, jerk, and torque) must be respected to avoid mechanical stress, tracking error, or instability.
- Trajectories can be generated in **joint space** (each joint's angle as a function of time) or **Cartesian/task space** (end-effector pose as a function of time), each with different tradeoffs.
- Smoothness of the trajectory (continuity in velocity and acceleration) directly affects vibration, wear, and tracking accuracy.

### Joint Space vs. Task Space Trajectories

**Joint Space Trajectories**

Each joint is assigned an independent time function $\theta_i(t)$. Computation is straightforward because inverse kinematics only needs to be solved at the boundary points (start and goal), not continuously along the path.

- Advantages: computationally cheap, guarantees no singularities mid-trajectory, no risk of unreachable intermediate poses.
- Disadvantages: the resulting end-effector path in Cartesian space is generally not a straight line or any easily predictable shape, which can be problematic near obstacles.

**Task Space Trajectories**

The trajectory is defined directly in Cartesian space (e.g., a straight line or arc for the end-effector), and inverse kinematics is solved at every time step to obtain corresponding joint values.

- Advantages: predictable, controllable end-effector motion (important for tasks like welding or drawing).
- Disadvantages: computationally expensive (real-time IK at every sample), and can encounter singularities or joint limits mid-path that were not apparent from the boundary conditions alone.

### Polynomial Trajectory Generation

The most common approach for point-to-point motion is fitting a polynomial to position, subject to boundary conditions on velocity and acceleration.

**Cubic Polynomial (3rd order)**

For a single joint moving from $\theta_0$ to $\theta_f$ over time $[0, t_f]$ with specified boundary velocities $\dot\theta_0, \dot\theta_f$ (typically zero at rest-to-rest motion):

$$\theta(t) = a_0 + a_1 t + a_2 t^2 + a_3 t^3$$

The four boundary conditions ($\theta_0, \theta_f, \dot\theta_0, \dot\theta_f$) yield a linear system for the four coefficients:

$$a_0 = \theta_0, \quad a_1 = \dot\theta_0$$



$$a_2 = \frac{3(\theta_f - \theta_0)}{t_f^2} - \frac{2\dot\theta_0 + \dot\theta_f}{t_f}$$



$$a_3 = \frac{-2(\theta_f - \theta_0)}{t_f^3} + \frac{\dot\theta_0 + \dot\theta_f}{t_f^2}$$

A cubic guarantees continuous position and velocity, but acceleration is discontinuous at the endpoints, which can excite mechanical resonances.

**Quintic Polynomial (5th order)**

When acceleration boundary conditions must also be matched (e.g., zero acceleration at start and end for smooth starts/stops), a 5th-order polynomial is used:

$$\theta(t) = a_0 + a_1 t + a_2 t^2 + a_3 t^3 + a_4 t^4 + a_5 t^5$$

This requires six boundary conditions: $\theta_0, \theta_f, \dot\theta_0, \dot\theta_f, \ddot\theta_0, \ddot\theta_f$. Quintics are standard in industrial robot controllers because they produce continuous jerk-free-ish motion at the boundaries and are computationally cheap to evaluate.

**Example**

```python
import numpy as np

def quintic_coeffs(theta0, thetaf, v0, vf, a0, af, tf):
    A = np.array([
        [1, 0, 0, 0, 0, 0],
        [0, 1, 0, 0, 0, 0],
        [0, 0, 2, 0, 0, 0],
        [1, tf, tf**2, tf**3, tf**4, tf**5],
        [0, 1, 2*tf, 3*tf**2, 4*tf**3, 5*tf**4],
        [0, 0, 2, 6*tf, 12*tf**2, 20*tf**3]
    ])
    b = np.array([theta0, v0, a0, thetaf, vf, af])
    return np.linalg.solve(A, b)

# Move joint from 0 to 90 deg (in rad) in 2s, starting/ending at rest
coeffs = quintic_coeffs(0, np.radians(90), 0, 0, 0, 0, 2.0)
```

### Trapezoidal Velocity Profile (Linear Segments with Parabolic Blends, LSPB)

A widely used alternative to polynomials, particularly in industrial motion controllers, is the trapezoidal velocity profile. Motion is divided into three phases:

1. **Acceleration phase**: constant acceleration ramps velocity from 0 to $v_{max}$.
2. **Cruise phase**: constant velocity at $v_{max}$.
3. **Deceleration phase**: constant deceleration ramps velocity back to 0.

If the distance to travel is too short to reach $v_{max}$ before needing to decelerate, the profile becomes triangular (no cruise phase).

**Key Points**

- Simple to implement in real time and computationally cheap — well suited to embedded motion controllers.
- Acceleration is discontinuous at phase transitions (a "jerk spike"), which can cause vibration in higher-performance systems.
- Widely used because velocity is bounded by design, directly respecting actuator speed limits.

```mermaid
graph LR
    A[Start: v=0] --> B[Accel Phase<br/>constant a]
    B --> C[Cruise Phase<br/>constant v_max]
    C --> D[Decel Phase<br/>constant -a]
    D --> E[End: v=0]
```

### S-Curve (Jerk-Limited) Trajectories

To eliminate the acceleration discontinuities of the trapezoidal profile, S-curve trajectories add a bounded jerk (rate of change of acceleration) constraint, producing up to seven phases:

1. Jerk up (increasing acceleration)
2. Constant acceleration
3. Jerk down (acceleration decreasing to zero, reaching $v_{max}$)
4. Constant velocity (cruise)
5. Jerk down (acceleration becomes negative)
6. Constant deceleration
7. Jerk up (deceleration reduces to zero at goal)

**Key Points**

- Produces smoother motion, reducing mechanical stress, resonance excitation, and payload slosh/swing — important in high-precision robotics (e.g., pick-and-place, CNC-adjacent robotic arms) and human-safe collaborative robots.
- Requires more computation and more tuning parameters ($v_{max}, a_{max}, j_{max}$) than trapezoidal profiles.
- [Unverified] Exact real-time computational overhead versus trapezoidal profiles is implementation- and hardware-dependent, and can vary significantly between embedded microcontrollers and full PC-based controllers.

$$v(t) = \begin{cases}
\frac{1}{2} j_{max} t^2 & \text{jerk phase} \\
v_1 + a_{max}(t - t_1) & \text{constant accel phase} \\
\vdots
\end{cases}$$

### Multi-Point Trajectories: Splines

When a trajectory must pass through several intermediate waypoints (not just start and goal), piecewise polynomials — splines — are used so that position, velocity, and acceleration remain continuous across segment boundaries.

**Cubic Splines**

A separate cubic polynomial is fit for each segment between consecutive waypoints, with continuity constraints on velocity and acceleration enforced at the shared boundary (knot) points. This avoids the high-order oscillation (Runge's phenomenon) that a single high-degree polynomial fit through many points would exhibit.

**B-Splines**

B-splines use a set of control points and basis functions to define a smooth curve that does not necessarily pass exactly through every control point, offering local control — moving one control point only affects a local region of the curve rather than the entire trajectory. This property is valuable for interactive trajectory editing and local obstacle avoidance corrections.

### Time-Optimal Trajectory Generation

For applications prioritizing cycle time (e.g., high-throughput pick-and-place), the trajectory generation problem is posed as an optimization: find the minimum-time trajectory along a given geometric path subject to actuator velocity, acceleration, and torque limits.

A standard technique is **Time-Optimal Path Parameterization (TOPP)**, which reparametrizes a fixed geometric path $q(s)$, $s \in [0,1]$, by a scalar path parameter $s(t)$, then solves for the fastest $s(t)$ profile such that all joint velocity/acceleration/torque constraints are satisfied at every point along the path. This is typically solved via:

- **Dynamic programming** over a discretized $(s, \dot{s})$ grid.
- **Convex optimization** formulations when constraints can be convexified.

**Key Points**

- Time-optimal trajectories generally saturate at least one constraint (velocity, acceleration, or torque) at almost every instant — the trajectory is "bang-bang" or constraint-following in nature.
- Because the geometric path is fixed, this differs from full trajectory optimization, which can also vary the path itself.

### Kinodynamic Trajectory Planning

For mobile robots and robotic arms operating in cluttered or dynamic environments, path planning and trajectory generation are increasingly integrated so that dynamic feasibility (velocity/acceleration limits, non-holonomic constraints) is respected *during* the search, not just applied afterward as a smoothing step.

- **Kinodynamic RRT / RRT*** — sampling-based planners that expand the search tree using dynamically feasible motion primitives (respecting the robot's equations of motion) rather than straight-line connections.
- **Optimization-based methods** (e.g., CHOMP, TrajOpt, STOMP) — formulate trajectory generation as minimizing a cost functional (combining smoothness and obstacle-clearance terms) over the trajectory, solved via gradient-based or stochastic optimization.
- **Model Predictive Control (MPC)** — re-generates a short-horizon trajectory at each control cycle based on the current state and predicted dynamics, naturally handling moving obstacles and disturbances, at the cost of requiring real-time optimization solvers.

```mermaid
flowchart TD
    A[Global Path Planner<br/>e.g. A*, RRT*] --> B[Geometric Path]
    B --> C[Trajectory Generator<br/>time parameterization]
    C --> D{Dynamically<br/>Feasible?}
    D -- No --> E[Adjust velocity/accel<br/>limits, resample]
    E --> C
    D -- Yes --> F[Executable Trajectory<br/>to controller]
```

### Trajectory Representation in Task Space with Orientation

When generating Cartesian trajectories, orientation interpolation must be handled separately from position, since orientations (typically represented as rotation matrices or quaternions) do not interpolate linearly in a naive sense.

- **SLERP (Spherical Linear Interpolation)** is the standard method for interpolating between two quaternion orientations $q_0$ and $q_1$:

$$\text{Slerp}(q_0, q_1, t) = \frac{\sin((1-t)\Omega)}{\sin\Omega} q_0 + \frac{\sin(t\Omega)}{\sin\Omega} q_1$$

where $\Omega$ is the angle between $q_0$ and $q_1$ (from $\cos\Omega = q_0 \cdot q_1$).

- Position is typically interpolated independently (e.g., linear or spline-based) and then combined with the SLERP-interpolated orientation at each time step to form the full pose trajectory.

### Practical Considerations for Robotics Systems

**Key Points**

- **Sampling rate**: trajectories are typically discretized into a sequence of setpoints sent to the low-level controller (e.g., at 100 Hz–1 kHz), so the trajectory generator must run fast enough (or precompute far enough ahead) to meet the control loop's timing requirements.
- **Replanning**: in dynamic environments, trajectories are often regenerated online (receding horizon), which requires the trajectory generation algorithm to be efficient enough for the required replanning frequency.
- **Actuator saturation**: even mathematically valid trajectories can be physically infeasible if computed limits do not account for combined effects (e.g., gravity-loading torque added to acceleration torque), so dynamic models (see robot dynamics / inverse dynamics) are often consulted, not just kinematic limits.
- [Inference] In practice, many industrial controllers default to trapezoidal or S-curve profiles rather than full time-optimal TOPP solutions, because the added implementation and tuning complexity of optimal approaches is often not justified for standard pick-and-place or assembly tasks — though this varies by vendor and application.

### Example: Trapezoidal Profile Computation

```python
def trapezoidal_profile(q0, qf, v_max, a_max):
    d = qf - q0
    sign = 1 if d >= 0 else -1
    d = abs(d)

    t_acc = v_max / a_max
    d_acc = 0.5 * a_max * t_acc**2

    if 2 * d_acc > d:
        # Triangular profile: never reaches v_max
        t_acc = (d / a_max) ** 0.5
        v_peak = a_max * t_acc
        t_cruise = 0
    else:
        v_peak = v_max
        d_cruise = d - 2 * d_acc
        t_cruise = d_cruise / v_max

    t_total = 2 * t_acc + t_cruise
    return {
        "t_acc": t_acc,
        "t_cruise": t_cruise,
        "t_total": t_total,
        "v_peak": sign * v_peak
    }
```

**Output**

For `q0=0, qf=1.0 (m), v_max=0.5 (m/s), a_max=1.0 (m/s^2)`, this yields `t_acc = 0.5s`, a triangular profile (since $2 d_{acc} = 0.5 > d/2$ boundary check applies), giving a total move time slightly above 1.4s with peak velocity below `v_max`.

**Next Steps / Related Topics**

- Inverse kinematics and inverse dynamics (required for task-space trajectory execution and torque-feasibility checks)
- Path planning algorithms (A*, RRT, RRT*, PRM) as the upstream geometric input to trajectory generation
- Robot dynamics and the equations of motion (Euler-Lagrange, Newton-Euler formulations)
- Model Predictive Control (MPC) for real-time trajectory regeneration
- Motion controller architectures (PID, computed-torque control) that consume generated trajectories
- Trajectory optimization frameworks: CHOMP, STOMP, TrajOpt
- Non-holonomic constraints in mobile robot trajectory planning (Dubins paths, Reeds-Shepp curves)