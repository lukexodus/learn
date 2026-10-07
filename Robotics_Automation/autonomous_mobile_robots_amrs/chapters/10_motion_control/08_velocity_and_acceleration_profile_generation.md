## Velocity and Acceleration Profile Generation


### Overview

**Velocity and acceleration profile generation** is the process of assigning a *time law* to a geometric path (or to a point-to-point move) so that an Autonomous Mobile Robot (AMR) moves along it with bounded speed, acceleration, and jerk, arriving at the right time and stopping (or continuing) smoothly. It sits between the geometric planner, which decides *where* to go, and the trajectory tracking controller, which decides *how to actuate* to follow the reference in time.

A path $\mathcal{P}$ is a purely geometric curve; a **trajectory** adds time: $\mathbf{q}(t)$ with velocity $\dot{\mathbf{q}}(t)$ and acceleration $\ddot{\mathbf{q}}(t)$. Profile generation converts the former to the latter:

$$\text{path } \mathbf{p}(s),\; s\in[0,S] \quad\longrightarrow\quad s(t),\;\dot s(t),\;\ddot s(t)\quad\Rightarrow\quad \text{trajectory } \mathbf{p}(s(t))$$

where $s$ is the arc length (or any path parameter) and $s(t)$ is the **time-scaling function**.

**Why it matters for AMRs**

- **Feasibility**: motor torque, current, battery, and wheel-friction limits bound achievable acceleration; an infeasible reference cannot be tracked by any controller.
- **Smoothness and comfort**: abrupt acceleration changes cause jerk, load shifting (payload tipping or sliding on the cart), wheel slip, and mechanical wear.
- **Safety**: speed limits near people, in narrow aisles, and around corners; stopping distances must fit within the sensing range.
- **Throughput**: time-optimal or near-time-optimal profiles increase fleet productivity.
- **Coordination**: time-stamped profiles let multi-robot traffic managers schedule intersections and reservations.

**Key Points**

- The problem decomposes into *geometry* (path) and *timing* (profile); many planners exploit this separation.
- Constraint types: kinematic (velocity, acceleration, jerk limits), dynamic (traction, torque, lateral acceleration), and boundary (initial/final velocities, stop points).
- Profiles are usually generated **offline/at planning time** for a global path, and re-generated or modulated **online** by the local planner and safety layer.

### Terminology and Notation

| Symbol | Meaning |
| --- | --- |
| $s$ | Distance traveled along the path (arc length) |
| $v=\dot s$ | Path (tangential) speed |
| $a=\dot v$ | Tangential acceleration |
| $j=\dot a$ | Jerk |
| $\kappa(s)$ | Path curvature (signed) |
| $v_{max},\,a_{max},\,d_{max},\,j_{max}$ | Speed, acceleration, deceleration, jerk limits |
| $a_{lat}$ | Lateral (centripetal) acceleration, $a_{lat}=v^2\kappa$ |
| $T$ | Total motion time |
| $\omega=\dot\theta$ | Yaw rate; for a path, $\omega=v\kappa$ |

For a differential-drive AMR, the reference $(v,\omega)$ derived from a path is $v=\dot s$ and $\omega=\kappa\dot s$, so limits on wheel speeds couple $v$ and $\kappa$ (see the constraint section).

### Profile Families

```mermaid
flowchart TD
    A[Profile generation] --> B[1D point-to-point / along-path]
    A --> C[Multi-axis coordinated]
    A --> D[Path-constrained time-optimal]
    B --> B1[Constant velocity]
    B --> B2[Trapezoidal velocity]
    B --> B3[S-curve / jerk-limited]
    B --> B4[Polynomial: cubic, quintic, septic]
    B --> B5[Exponential / smoothing filters]
    C --> C1[Synchronized time scaling]
    C --> C2[Per-axis independent limits]
    D --> D1[Forward-backward pass over discretized path]
    D --> D2[Phase-plane TOPP]
    D --> D3[Convex optimization TOPP-RA / QP / SOCP]
    D --> D4[MPC / NLP with time as variable]
```

### Trapezoidal Velocity Profile

The **trapezoidal (bang-coast-bang) profile** has three phases: constant acceleration, constant cruise speed, and constant deceleration. Acceleration is piecewise constant, so **jerk is impulsive** at the transitions (infinite in the ideal case).

#### Definitions

Given distance $D$, start/end velocities $v_0=v_f=0$ (rest-to-rest case), and limits $v_{max}$, $a_{max}$ (acceleration) and $d_{max}$ (deceleration; often $d_{max}=a_{max}$):

- Acceleration time: $t_a=\dfrac{v_{peak}}{a_{max}}$, deceleration time: $t_d=\dfrac{v_{peak}}{d_{max}}$
- Distance in acceleration: $s_a=\dfrac{v_{peak}^2}{2a_{max}}$, in deceleration: $s_d=\dfrac{v_{peak}^2}{2d_{max}}$

#### Case 1: cruise phase exists

If $s_a+s_d\le D$ at $v_{peak}=v_{max}$, the profile is a true trapezoid:

$$t_c=\frac{D-s_a-s_d}{v_{max}},\qquad T=t_a+t_c+t_d$$



$$v(t)=\begin{cases}
a_{max}\,t, & 0\le t<t_a\\[2pt]
v_{max}, & t_a\le t<t_a+t_c\\[2pt]
v_{max}-d_{max}\,(t-t_a-t_c), & t_a+t_c\le t\le T
\end{cases}$$

#### Case 2: triangular profile (no cruise)

If the distance is too short to reach $v_{max}$, the peak speed is found by requiring $s_a+s_d=D$:

$$\frac{v_{peak}^2}{2a_{max}}+\frac{v_{peak}^2}{2d_{max}}=D\;\;\Rightarrow\;\; v_{peak}=\sqrt{\frac{2D\,a_{max}d_{max}}{a_{max}+d_{max}}}$$

For $d_{max}=a_{max}$: $v_{peak}=\sqrt{a_{max}D}$ and $T=2\sqrt{D/a_{max}}$.

#### General boundary velocities

For non-zero $v_0,v_f$ (e.g., a waypoint the robot passes through), the peak velocity is:

$$v_{peak}^2=\frac{2D\,a_{max}d_{max}+d_{max}v_0^2+a_{max}v_f^2}{a_{max}+d_{max}}$$

capped by $v_{max}$. Feasibility requires $|v_f^2-v_0^2|\le 2\,a_{limit}D$ (the distance must suffice to change speed).

**Example** (Python, trapezoidal profile evaluator):

```python
import numpy as np

class TrapezoidProfile:
    """Rest-to-rest or general (v0, vf) trapezoidal velocity profile along a distance D."""
    def __init__(self, D, v_max, a_max, d_max=None, v0=0.0, vf=0.0):
        d_max = a_max if d_max is None else d_max
        self.D, self.v0, self.vf = D, v0, vf
        self.a, self.d = a_max, d_max

        # Peak velocity assuming a triangle
        vp2 = (2*D*a_max*d_max + d_max*v0**2 + a_max*vf**2) / (a_max + d_max)
        vp = np.sqrt(max(vp2, 0.0))
        self.vp = min(vp, v_max)
        self.vp = max(self.vp, v0, vf)                # never below boundary speeds

        self.ta = (self.vp - v0) / a_max
        self.td = (self.vp - vf) / d_max
        sa = (self.vp**2 - v0**2) / (2*a_max)
        sd = (self.vp**2 - vf**2) / (2*d_max)
        self.tc = max((D - sa - sd) / self.vp, 0.0) if self.vp > 1e-9 else 0.0
        self.T = self.ta + self.tc + self.td

    def sample(self, t):
        """Return (s, v, a) at time t."""
        t = np.clip(t, 0.0, self.T)
        if t < self.ta:                                   # accelerate
            a = self.a
            v = self.v0 + a*t
            s = self.v0*t + 0.5*a*t*t
        elif t < self.ta + self.tc:                       # cruise
            a = 0.0
            v = self.vp
            s = (self.vp**2 - self.v0**2)/(2*self.a) + self.vp*(t - self.ta)
        else:                                             # decelerate
            tau = t - self.ta - self.tc
            a = -self.d
            v = self.vp - self.d*tau
            s = self.D - (self.vf*(self.td - tau) + 0.5*self.d*(self.td - tau)**2)
        return s, v, a

prof = TrapezoidProfile(D=10.0, v_max=1.0, a_max=0.5)
print(f"Peak v={prof.vp:.2f} m/s, T={prof.T:.2f} s (ta={prof.ta:.2f}, tc={prof.tc:.2f}, td={prof.td:.2f})")
```

**Output** (analytic for $D=10$ m, $v_{max}=1$ m/s, $a_{max}=0.5$ m/s²):

```plaintext
Peak v=1.00 m/s, T=12.00 s (ta=2.00, tc=8.00, td=2.00)
```

**Key Points**

- Simple, near-time-optimal for a single axis with symmetric, constant acceleration limits.
- Discontinuous acceleration excites structural or payload dynamics and produces motor-current steps; a downstream smoother or a jerk-limited profile is often preferred.

### S-Curve (Jerk-Limited) Profile

The **S-curve profile** adds a jerk limit $j_{max}$ so acceleration ramps linearly instead of stepping. A full rest-to-rest S-curve has up to **seven phases**:

| Phase | Jerk | Acceleration | Description |
| --- | --- | --- | --- |
| 1 | $+j_{max}$ | rises $0\to a_{max}$ | Jerk-up (increasing acceleration) |
| 2 | $0$ | $a_{max}$ | Constant acceleration |
| 3 | $-j_{max}$ | falls $a_{max}\to0$ | Jerk-down (approach cruise) |
| 4 | $0$ | $0$ | Constant velocity (cruise) |
| 5 | $-j_{max}$ | falls $0\to-d_{max}$ | Jerk-down (begin deceleration) |
| 6 | $0$ | $-d_{max}$ | Constant deceleration |
| 7 | $+j_{max}$ | rises $-d_{max}\to0$ | Jerk-up (settle to stop) |

#### Phase durations

- Jerk phase duration: $t_j=\dfrac{a_{max}}{j_{max}}$
- If the velocity change is large enough to reach $a_{max}$, acceleration has a constant segment:



  $$t_a^{const}=\frac{v_{peak}}{a_{max}}-t_j\quad(\text{requires } v_{peak}\ge a_{max}t_j = a_{max}^2/j_{max})$$
- Otherwise the acceleration never reaches $a_{max}$; the peak acceleration is $a_{pk}=\sqrt{v_{peak}\,j_{max}}$ and the acceleration phase is two jerk segments of length $t_j'=\sqrt{v_{peak}/j_{max}}$.

The total acceleration-phase time and distance for reaching $v_{peak}$ from rest (when $a_{max}$ is reached):

$$T_{acc}=\frac{v_{peak}}{a_{max}}+t_j,\qquad
s_{acc}=\frac{v_{peak}}{2}\,T_{acc}$$

The deceleration side is symmetric with $d_{max}$. The cruise duration is then $t_c=(D-s_{acc}-s_{dec})/v_{peak}$; if negative, the profile has no cruise and $v_{peak}$ must be lowered (solved numerically or by cases).

**Example** (Python, S-curve via time-domain integration of a piecewise-constant jerk schedule):

```python
import numpy as np

def scurve_rest_to_rest(D, v_max, a_max, j_max, dt=0.01):
    """Symmetric 7-phase S-curve. Reduces v_peak/a_peak when the distance is short."""
    def acc_phase(vp):
        # Return (a_peak, t_j, t_const, T, s) for accelerating 0 -> vp
        if vp >= a_max**2 / j_max:                  # acceleration plateau exists
            a_pk, tj = a_max, a_max / j_max
            tc = vp / a_max - tj
        else:                                       # no plateau
            a_pk = np.sqrt(vp * j_max)
            tj, tc = a_pk / j_max, 0.0
        T = 2*tj + tc
        return a_pk, tj, tc, T, 0.5 * vp * T        # s = vp*T/2 (symmetric ramp)

    # Find the largest feasible v_peak by bisection on distance
    lo, hi = 0.0, v_max
    for _ in range(60):
        vp = 0.5*(lo + hi)
        s_total = 2 * acc_phase(vp)[4]
        lo, hi = (vp, hi) if s_total <= D else (lo, vp)
    vp = lo
    a_pk, tj, tc_acc, T_acc, s_acc = acc_phase(vp)
    t_cruise = max((D - 2*s_acc) / vp, 0.0) if vp > 1e-9 else 0.0

    # Piecewise jerk schedule: [+j, 0, -j, 0 (cruise), -j, 0, +j]
    durs  = [tj, tc_acc, tj, t_cruise, tj, tc_acc, tj]
    jerks = [ j_max, 0.0, -j_max, 0.0, -j_max, 0.0,  j_max]
    ts, ss, vs, as_, js = [0.0], [0.0], [0.0], [0.0], [0.0]
    s = v = a = 0.0
    for d_, jk in zip(durs, jerks):
        n = max(int(round(d_ / dt)), 1) if d_ > 1e-9 else 0
        h = d_ / n if n else 0.0
        for _ in range(n):
            s += v*h + 0.5*a*h*h + jk*h**3/6.0
            v += a*h + 0.5*jk*h*h
            a += jk*h
            ts.append(ts[-1] + h); ss.append(s); vs.append(v); as_.append(a); js.append(jk)
    return np.array(ts), np.array(ss), np.array(vs), np.array(as_), np.array(js), vp

t, s, v, a, j, vp = scurve_rest_to_rest(D=10.0, v_max=1.0, a_max=0.5, j_max=1.0)
print(f"T={t[-1]:.2f} s, v_peak={vp:.2f} m/s, max|a|={np.abs(a).max():.2f}, max|j|={np.abs(j).max():.2f}")
```

**Output** (approximate; depends on the discretization step):

```plaintext
T=12.50 s, v_peak=1.00 m/s, max|a|=0.50, max|j|=1.00
```

**Key Points**

- The jerk limit adds $t_j=a_{max}/j_{max}$ of extra time per transition relative to a trapezoid (12.5 s versus 12.0 s in the example).
- Smoother acceleration reduces payload disturbance, tracking-error excitation, and current spikes; the cost is slightly longer motion time.
- Asymmetric or non-zero boundary-velocity cases give up to 7 distinct cases in closed-form implementations; libraries (for example, Ruckig) handle these robustly [Inference: consult the library documentation for supported constraint types].

### Polynomial Profiles

Polynomial time laws provide smooth interpolation between boundary conditions; they are common for point-to-point motions, docking maneuvers, and per-segment trajectories.

#### Cubic (position and velocity boundaries)

For a scalar $s(t)$ on $t\in[0,T]$ with $s(0)=s_0$, $s(T)=s_f$, $\dot s(0)=v_0$, $\dot s(T)=v_f$:

$$s(t)=a_0+a_1t+a_2t^2+a_3t^3$$



$$a_0=s_0,\; a_1=v_0,\; a_2=\frac{3(s_f-s_0)}{T^2}-\frac{2v_0+v_f}{T},\; a_3=-\frac{2(s_f-s_0)}{T^3}+\frac{v_0+v_f}{T^2}$$

Cubic profiles are $C^1$ (continuous velocity) but have **discontinuous acceleration** at the ends.

#### Quintic (position, velocity, acceleration boundaries)

$$s(t)=\sum_{k=0}^{5}c_kt^k$$

with six boundary conditions ($s,\dot s,\ddot s$ at $t=0$ and $t=T$), giving $C^2$ continuity. The rest-to-rest quintic in normalized time $\tau=t/T$ is the well-known "minimum-jerk" polynomial:

$$s(t)=s_0+(s_f-s_0)\left(10\tau^3-15\tau^4+6\tau^5\right)$$

Its velocity and acceleration peaks:

$$v_{peak}=\frac{15}{8}\frac{D}{T},\qquad a_{peak}=\frac{10}{\sqrt3}\frac{D}{T^2}\approx5.77\,\frac{D}{T^2},\qquad j_{peak}=60\frac{D}{T^3}$$

These formulas give the minimum time $T$ that satisfies the limits (choose the largest of the three):

$$T\ge\max\left\{\frac{15D}{8v_{max}},\;\sqrt{\frac{5.77D}{a_{max}}},\;\sqrt[3]{\frac{60D}{j_{max}}}\right\}$$

#### Septic (jerk boundary conditions)

A degree-7 polynomial adds jerk boundary conditions (zero jerk at start/end), giving $C^3$ continuity; useful when the actuator or payload is jerk-sensitive.

#### Piecewise polynomials and splines

For multi-waypoint motion, chain polynomial segments with continuity of position, velocity, and acceleration at the knots. Formulations: cubic splines (natural/clamped), quintic splines, B-splines, and Bézier curves. A **minimum-snap** formulation (common for aerial robots but applicable elsewhere) minimizes the integral of squared higher derivatives via a quadratic program.

$$\min_{\mathbf{c}}\int_0^T \left(\frac{d^k s}{dt^k}\right)^2 dt\quad\text{s.t. waypoint and continuity constraints}$$

**Example** (quintic profile with time selection):

```python
import numpy as np

def quintic_min_time(D, v_max, a_max, j_max):
    """Rest-to-rest quintic (minimum-jerk) over distance D; returns T and a sampler."""
    T = max(15*D/(8*v_max),
            np.sqrt((10/np.sqrt(3))*D/a_max),
            np.cbrt(60*D/j_max))
    def sample(t):
        tau = np.clip(t/T, 0.0, 1.0)
        s = D*(10*tau**3 - 15*tau**4 + 6*tau**5)
        v = (D/T)*(30*tau**2 - 60*tau**3 + 30*tau**4)
        a = (D/T**2)*(60*tau - 180*tau**2 + 120*tau**3)
        j = (D/T**3)*(60 - 360*tau + 360*tau**2)
        return s, v, a, j
    return T, sample

T, f = quintic_min_time(D=10.0, v_max=1.0, a_max=0.5, j_max=1.0)
print(f"T = {T:.2f} s")
```

**Output** (analytic; the velocity-limit term dominates here):

```plaintext
T = 18.75 s
```

**Key Points**

- The polynomial fixes the *shape*, so it does not use the speed limit efficiently (peak speed is 1.875 times the mean speed); it is smooth but not time-optimal.
- Excellent for short maneuvers (docking, precise positioning) where smoothness matters more than time.
- Polynomials may overshoot between waypoints for badly chosen timings; verify limits over the interval, not only at the knots.

### Path-Constrained Time-Optimal Parameterization (TOPP)

Given a *fixed* path $\mathbf{p}(s)$, the **time-optimal path parameterization** problem finds the fastest $s(t)$ satisfying velocity, acceleration, and dynamic constraints along the path. The trajectory is $\mathbf{q}(t)=\mathbf{p}(s(t))$, so

$$\dot{\mathbf{q}}=\mathbf{p}'(s)\,\dot s,\qquad \ddot{\mathbf{q}}=\mathbf{p}'(s)\,\ddot s+\mathbf{p}''(s)\,\dot s^2$$

Define $b(s)=\dot s^2$; then $\ddot s=\tfrac12 b'(s)$ and all constraints become *linear in $(b,\,b')$* for many constraint types.

#### Constraint forms

| Constraint | Form in $(s,\dot s,\ddot s)$ |
| --- | --- |
| Speed limit | $\dot s\le v_{lim}(s)$, i.e., $b(s)\le v_{lim}(s)^2$ |
| Curvature-based speed | $v\le\sqrt{a_{lat,max}/|\kappa(s)|}$ |
| Tangential acceleration | $-d_{max}\le\ddot s\le a_{max}$ |
| Combined (friction ellipse) | $\left(\dfrac{\ddot s}{a_{max}}\right)^2+\left(\dfrac{\kappa\dot s^2}{a_{lat,max}}\right)^2\le1$ |
| Wheel speed limits (diff-drive) | $|v\pm\tfrac{L}{2}\omega|\le v_{wheel,max}\;\Rightarrow\; \dot s\,(1+\tfrac{L}{2}|\kappa|)\le v_{wheel,max}$ |
| Joint/wheel acceleration | Linear in $\ddot s$ and $\dot s^2$ through $\mathbf{p}',\mathbf{p}''$ |

#### Numerical integration method (forward–backward)

The most common practical algorithm for AMRs discretizes the path into $N$ points with spacing $\Delta s$ and applies:

1. **Speed limit array** $v_{lim}[i]$ from curvature, wheel limits, zone limits, and sensor/safety constraints.
2. **Boundary conditions** $v[0]=v_{start}$, $v[N]=v_{end}$ (often 0).
3. **Forward pass** (acceleration limit):



   $$v[i+1]=\min\!\left(v_{lim}[i+1],\;\sqrt{v[i]^2+2a_{max}\Delta s}\right)$$
4. **Backward pass** (deceleration limit):



   $$v[i]=\min\!\left(v[i],\;\sqrt{v[i+1]^2+2d_{max}\Delta s}\right)$$
5. **Time integration**: $\Delta t_i=\dfrac{2\,\Delta s}{v[i]+v[i+1]}$ (trapezoidal rule for constant acceleration over the segment), and $t_{i+1}=t_i+\Delta t_i$.

```mermaid
flowchart LR
    A[Path samples p_i, spacing ds] --> B[Compute curvature k_i]
    B --> C[Speed limit array v_lim_i: curvature, wheel, zone, safety]
    C --> D[Forward pass: accel-limited]
    D --> E[Backward pass: decel-limited]
    E --> F[Integrate time: dt = 2 ds / vi + vi+1]
    F --> G[Time-stamped trajectory s t, v t, a t]
    G --> H[Optional: jerk smoothing / resampling]
```

**Example** (Python, forward–backward velocity profile over a path with curvature and zone limits):

```python
import numpy as np

def path_curvature(xy):
    """Discrete curvature via the circumscribed-circle (Menger) formula."""
    kappa = np.zeros(len(xy))
    for i in range(1, len(xy) - 1):
        a, b, c = xy[i-1], xy[i], xy[i+1]
        ab, bc, ca = np.linalg.norm(b-a), np.linalg.norm(c-b), np.linalg.norm(a-c)
        area2 = abs((b[0]-a[0])*(c[1]-a[1]) - (b[1]-a[1])*(c[0]-a[0]))   # 2*triangle area
        kappa[i] = 2.0*area2 / (ab*bc*ca + 1e-12)
    kappa[0], kappa[-1] = kappa[1], kappa[-2]
    return kappa

def time_parameterize(xy, v_max=1.0, a_max=0.6, d_max=0.8,
                      a_lat_max=0.5, track_width=0.5, v_wheel_max=1.2,
                      v_start=0.0, v_end=0.0, zone_limit=None):
    xy = np.asarray(xy)
    ds = np.linalg.norm(np.diff(xy, axis=0), axis=1)
    kappa = path_curvature(xy)

    # 1. Pointwise speed limits
    v_lim = np.full(len(xy), v_max)
    v_lim = np.minimum(v_lim, np.sqrt(a_lat_max / np.maximum(np.abs(kappa), 1e-6)))
    v_lim = np.minimum(v_lim, v_wheel_max / (1.0 + 0.5*track_width*np.abs(kappa)))
    if zone_limit is not None:                       # e.g., slow zone near people
        v_lim = np.minimum(v_lim, zone_limit)
    v_lim[0]  = min(v_lim[0], v_start)               # boundary conditions
    v_lim[-1] = min(v_lim[-1], v_end)

    # 2. Forward pass (acceleration limit)
    v = v_lim.copy()
    for i in range(len(xy) - 1):
        v[i+1] = min(v[i+1], np.sqrt(v[i]**2 + 2*a_max*ds[i]))
    # 3. Backward pass (deceleration limit)
    for i in range(len(xy) - 2, -1, -1):
        v[i] = min(v[i], np.sqrt(v[i+1]**2 + 2*d_max*ds[i]))

    # 4. Time stamps
    v_mid = np.maximum(0.5*(v[:-1] + v[1:]), 1e-3)   # avoid division by zero at endpoints
    dt = ds / v_mid
    t = np.concatenate([[0.0], np.cumsum(dt)])
    a = np.gradient(v, t)                            # tangential acceleration estimate
    return t, v, a, kappa

# Path: straight, 90-degree arc (R = 1.5 m), straight
s = np.linspace(0, 5, 100)
arc_th = np.linspace(0, np.pi/2, 60)
xy = np.vstack([
    np.column_stack([s, np.zeros_like(s)]),
    np.column_stack([5 + 1.5*np.sin(arc_th), 1.5 - 1.5*np.cos(arc_th)])[1:],
    np.column_stack([np.full(100, 6.5), 1.5 + np.linspace(0, 5, 100)])[1:],
])
t, v, a, k = time_parameterize(xy)
print(f"Total time: {t[-1]:.1f} s, max v: {v.max():.2f} m/s, "
      f"min v in the arc: {v[(np.abs(k)>0.5)].min():.2f} m/s")
```

**Output** (representative; the curvature limit $\sqrt{0.5/(1/1.5)}\approx0.87$ m/s applies in the arc):

```plaintext
Total time: ~14-16 s, max v: 1.00 m/s, min v in the arc: ~0.86 m/s
```

**Key Points**

- The forward–backward method is exact for a *scalar* accel limit under the "maximum velocity curve" abstraction, and is cheap ($O(N)$).
- The discretization must be fine enough to capture curvature changes; use path resampling at uniform arc-length spacing.
- Noise in path curvature (from noisy waypoints) produces velocity chatter, so smooth the path or filter curvature before computing limits.
- Because it uses constant acceleration between samples, jerk is not limited; apply a smoother or jerk-aware pass afterward.

#### Phase-plane (Bobrow / Shin–McKay) TOPP

The classic TOPP algorithm works in the $(s,\dot s)$ phase plane. Constraints define, at each $s$, a feasible interval for $\ddot s$:

$$\ddot s\in[\alpha(s,\dot s),\;\beta(s,\dot s)]$$

The time-optimal solution rides the **maximum velocity curve (MVC)** where possible, using $\ddot s=\beta$ (maximum acceleration) when below it and $\ddot s=\alpha$ (maximum deceleration) when approaching a limiting point, switching at *switch points* where the curves intersect. Handling of dynamic singularities and zero-inertia points is required in the general robotic-manipulator case [Inference: for AMRs with kinematic/velocity/acceleration limits, the simpler forward–backward pass suffices for most implementations].

#### Convexification (TOPP-RA and QP/SOCP formulations)

With $x=\dot s^2$ (state) and $u=\ddot s$ (control), the dynamics on a grid are linear: $x_{i+1}=x_i+2u_i\Delta s$. Many constraints are linear in $(x,u)$, so the time-optimal problem is a **convex** program. Minimizing time $\int \frac{ds}{\sqrt{x}}$ is convex in $x$, so it can be solved as an LP/SOCP/QP. **TOPP-RA** solves it by reachability analysis in a backward-forward recursion, handling general linear constraints robustly [Inference: consult the library documentation for the exact supported constraint types].

$$\min_{x,u}\;\sum_i \frac{2\Delta s}{\sqrt{x_i}+\sqrt{x_{i+1}}}\quad\text{s.t. } x_{i+1}=x_i+2u_i\Delta s,\;\; x_i\le x^{max}_i,\;\; u^{min}_i\le u_i\le u^{max}_i$$

### Kinematic Constraints for AMR Platforms

#### Differential drive

With $v=\dot s$ and $\omega=\kappa\dot s$, the wheel speeds are $v_{R,L}=\dot s\,(1\pm\tfrac{L}{2}\kappa)$. Limiting both wheels by $v_w$:

$$\dot s\le\frac{v_w}{1+\tfrac{L}{2}|\kappa|}$$

The yaw-rate limit adds $\dot s\le\omega_{max}/|\kappa|$. The corresponding acceleration bounds use $\dot v_R=\ddot s(1+\tfrac L2\kappa)+\tfrac L2\kappa'\dot s^2$ (the second term matters when curvature changes quickly, for example along clothoid transitions).

#### Car-like (Ackermann)

Steering angle and steering-rate limits couple with speed. The curvature limit $|\kappa|\le\tan\delta_{max}/\ell$ constrains the *path* geometry; the profile handles the curvature-rate limit:

$$\left|\frac{d\kappa}{dt}\right|=|\kappa'(s)|\,\dot s\le\dot\kappa_{max}\;\;\Rightarrow\;\;\dot s\le\frac{\dot\kappa_{max}}{|\kappa'(s)|}$$

#### Omnidirectional (holonomic)

Limits apply to the body-frame velocity vector and wheel/module speeds; a common approach applies speed and acceleration limits as an ellipse or polygon in $(v_x,v_y)$, with the profile scaling the vector uniformly to preserve direction.

#### Load-dependent and friction limits

For payload-sensitive AMRs (e.g., transporting liquids or tall stacks), limit lateral and longitudinal acceleration from stability considerations:

$$a_{tip}=g\,\frac{w_{track}}{2\,h_{cg}},\qquad a_{slip}=\mu g,\qquad a_{lim}=\eta\min\{a_{tip},a_{slip},a_{motor}\}$$

with safety factor $\eta<1$, track width $w_{track}$, center-of-gravity height $h_{cg}$, and friction coefficient $\mu$ (lower on wet or dusty floors).

### Jerk-Limited Online Trajectory Generation

When targets change online (for example, a moving goal, or interruption by the safety layer), the profile must be recomputed *instantaneously* from the current state $(s,v,a)$ to the new target, respecting all limits. **Online Trajectory Generation (OTG)** algorithms (Kröger's Reflexxes; Berscheid and Kröger's **Ruckig**) provide time-optimal jerk-limited solutions in closed form for arbitrary initial and target states, in microseconds per call.

For a scalar target position $s_f$ with target velocity $v_f$ and acceleration $a_f$, starting from $(s_0,v_0,a_0)$:

$$\text{find } j(t)\text{ minimizing }T\quad\text{s.t.}\;|j|\le j_{max},\;|a|\le a_{max},\;|v|\le v_{max}$$

The solution is a piecewise-constant jerk profile with at most seven segments (bang–zero–bang structure for the velocity/acceleration-limited case) [Inference: exact segment structure and multi-DoF synchronization options depend on the library and its version].

**Typical uses in AMRs**

- Smooth velocity command shaping from a joystick or high-level planner ($v_{cmd}(t)$ changes abruptly; the OTG produces a jerk-limited velocity reference).
- Docking approach where the target distance is updated by perception.
- Emergency stop profile: brake at maximum allowed deceleration and jerk from the current state.
- Synchronization of multiple axes (for example, translation and rotation of a holonomic base) so all reach their targets simultaneously.

**Velocity-mode example** (jerk-limited velocity smoother, one-dimensional):

```python
import numpy as np

class JerkLimitedVelocitySmoother:
    """Tracks a target velocity with bounded acceleration and jerk (discrete time)."""
    def __init__(self, a_max, d_max, j_max, dt):
        self.a_max, self.d_max, self.j_max, self.dt = a_max, d_max, j_max, dt
        self.v, self.a = 0.0, 0.0

    def step(self, v_target):
        dt = self.dt
        dv = v_target - self.v
        # Desired acceleration to close the gap (braking-distance-aware):
        # to end at zero acceleration when v reaches v_target, a_des = sign * sqrt(2 j |dv|)
        a_des = np.sign(dv) * min(np.sqrt(2.0 * self.j_max * abs(dv)),
                                  self.a_max if dv > 0 else self.d_max)
        # Limit the rate of change of acceleration (jerk)
        da = np.clip(a_des - self.a, -self.j_max*dt, self.j_max*dt)
        self.a += da
        self.v += self.a * dt
        return self.v, self.a

sm = JerkLimitedVelocitySmoother(a_max=0.8, d_max=1.0, j_max=2.0, dt=0.02)
log = [sm.step(1.0) for _ in range(300)]                     # step command to 1.0 m/s
v_arr = np.array([l[0] for l in log]); a_arr = np.array([l[1] for l in log])
print(f"Final v={v_arr[-1]:.3f}, peak a={np.abs(a_arr).max():.2f} m/s^2")
```

**Output** (representative):

```plaintext
Final v=~1.000, peak a=~0.63 m/s^2   (the jerk-limited ramp gives a peak acceleration below the 0.8 limit here)
```

[Inference: this is a simple heuristic smoother, not a provably time-optimal OTG; production systems should use a validated library.]

### Combining Path Geometry with Time Scaling

For a path given as a spline or a sequence of poses, the complete reference is:

1. Resample the path uniformly in arc length.
2. Compute heading $\theta(s)$ and curvature $\kappa(s)$ (from the spline or by finite differences with smoothing).
3. Compute the speed limit profile $v_{lim}(s)$ from all constraints.
4. Run the forward–backward (or convex) time-optimal pass to obtain $v(s)$.
5. Integrate to get $t(s)$ and invert to get $s(t)$.
6. Compute reference commands:



   $$v_r(t)=\dot s,\qquad \omega_r(t)=\kappa(s(t))\,\dot s,\qquad a_r(t)=\ddot s$$
7. Output the time-stamped reference $(x_r,y_r,\theta_r,v_r,\omega_r,a_r)$ for the trajectory tracker.

The reference **yaw acceleration** follows from the product rule:

$$\dot\omega_r=\kappa\,\ddot s+\kappa'(s)\,\dot s^2$$

which is large when curvature changes rapidly at speed, so this should be checked against the yaw-acceleration limit (and, for curvature-discontinuous paths such as line–arc junctions, is *impulsive* unless the path uses continuous-curvature transitions such as clothoids).

### Handling Stops, Waypoints, and Zones

| Scenario | Handling |
| --- | --- |
| **Stop at the goal** | Boundary $v_{end}=0$; the backward pass generates the braking ramp |
| **Pass-through waypoint** | Set $v$ at the waypoint to the achievable speed limited by curvature or a specified value |
| **Cusp / direction reversal** | Split the path at the cusp; $v=0$ at the cusp; profile each segment independently |
| **Speed zones** (pedestrian areas, narrow aisles) | Lower $v_{lim}(s)$ on those intervals, with the backward pass ramping the speed down *before* the zone |
| **Dynamic obstacle ahead** | Online modulation: reduce $v_{lim}$ to the value allowing a stop within the free distance $d_{free}$: $v\le\sqrt{2\,d_{max}\,(d_{free}-d_{margin})}$ |
| **Safety-field-dependent speed** | Map the laser-scanner protective/warning field level to a speed cap (for example, full, reduced, stop) |
| **Docking/approach** | Low terminal speed profile; final approach at constant slow speed with a stop condition |
| **Elevator/door interaction** | Hold and resume with zero-velocity waypoints and time-out logic |

**Stopping distance formula** (including reaction latency $t_r$, jerk-limited braking neglected):

$$d_{stop}=v\,t_r+\frac{v^2}{2\,d_{max}}$$

For a jerk-limited stop from speed $v$ with acceleration $a_0$, add the ramp-up time $t_j=d_{max}/j_{max}$ during which deceleration is still building; the stopping distance increases by approximately $v\,t_j-\tfrac{1}{6}\,j_{max}\,t_j^3$ [Inference: approximate, valid when the peak deceleration $d_{max}$ is reached].

### Discretization, Sampling, and Implementation Issues

- **Sampling period.** Resample the continuous profile at the controller rate (e.g., 20–100 Hz). Check that the discrete acceleration $(v_{k+1}-v_k)/\Delta t$ does not exceed limits due to sampling quantization; interpolate using the closed-form expressions rather than differencing coarse samples.
- **Numerical robustness.** Guard against division by zero when $v\to0$ (use a minimum speed for time integration in the discretized method), against negative arguments inside square roots, and against curvature spikes from duplicate or collinear waypoints.
- **Path resampling.** Use uniform arc-length resampling ($\Delta s\approx 0.02$–$0.1$ m [Inference: typical range]) so the forward–backward pass is well conditioned.
- **Curvature filtering.** Apply a low-pass filter or fit a spline to noisy waypoints before computing curvature.
- **Determinism and repeatability.** Use fixed-step integration and deterministic algorithms for planning; for fleet-level scheduling, deterministic profiles enable accurate arrival-time prediction.
- **Feasibility check.** After generating the profile, verify $|v|\le v_{max}$, $|a|\le a_{max}$, $|j|\le j_{max}$, wheel-speed and yaw-rate limits at all samples, and report or repair violations.
- **Time reversal and symmetry.** Deceleration profiles are time-reversed acceleration profiles; exploit this for the backward pass and for symmetric S-curves.

### Interaction with Control and Tracking

The profile is the *feedforward* reference; tracking error feedback corrects deviations.

- **Reference leakage.** The tracking controller should track a reference whose accelerations lie well inside the actuator capability (a margin of 10–30% [Inference: rule of thumb]) so feedback has headroom for correction; if the reference saturates the actuators, tracking error grows and integrators wind up.
- **Time-scaling feedback.** If the robot lags because of an obstacle or slip, slow the reference clock rather than accumulating along-track error:



  $$\dot\tau=\frac{1}{1+\beta\,|e_s|}\quad(\text{or a saturated version})$$

  so the profile is re-timed along the same path.
- **Velocity-loop bandwidth.** Choose jerk limits so the reference bandwidth (roughly $\sqrt{j_{max}/v_{step}}$ for a velocity step, in rad/s) is comfortably below the closed-loop bandwidth of the wheel velocity loops.
- **Feedforward terms.** Feed the reference acceleration into the wheel-loop feedforward ($\tau_{ff}=J_{eq}\,a_r/r+b\,v_r/r$ for equivalent inertia $J_{eq}$ and friction $b$) for better tracking.

### Comparison of Profile Types

| Profile | Continuity | Jerk | Time-optimality (single axis, limits $v,a$) | Complexity | Typical use |
| --- | --- | --- | --- | --- | --- |
| Constant velocity | $C^0$ | Impulsive | No | Trivial | Rare; only for tiny moves |
| Trapezoidal | $C^0$ in $a$ ($C^1$ in $v$) | Impulsive | Yes (for $v,a$ limits) | Very low | Default AMR point-to-point |
| S-curve (7-segment) | $C^1$ in $a$ | Bounded | Yes (for $v,a,j$ limits) | Low–moderate | Payload-sensitive motion, comfort |
| Cubic polynomial | $C^1$ in $v$ | Impulsive at ends | No | Very low | Waypoint interpolation |
| Quintic polynomial | $C^2$ | Nonzero at ends | No | Low | Docking, smooth short moves |
| Septic polynomial | $C^3$ | Zero at ends | No | Low | Very jerk-sensitive tasks |
| Forward–backward (path-based) | $C^0$ in $a$ | Impulsive | Yes for scalar accel limit on a fixed path | Low | Global-path speed profiling |
| TOPP / TOPP-RA (convex) | Depends | Optional | Yes (general constraints) | Moderate | Complex constraints, research/high-performance |
| OTG (Ruckig, Reflexxes) | $C^2$ or better | Bounded | Yes (jerk-limited, online) | Low per call | Online target changes, velocity shaping |

### Tuning Guidelines

1. **Measure the actual limits.** Determine maximum wheel/motor acceleration under worst-case payload and floor conditions; set $a_{max}$ at a conservative fraction (for example, 70–80%) of what the platform achieves without slip.
2. **Set asymmetric limits.** Braking capability is often greater than acceleration capability, but safety cases usually take the *lower* of the measured and certified deceleration.
3. **Choose the jerk limit** from comfort/payload or actuator bandwidth needs; a common starting point is $j_{max}\approx 2$–$5\,a_{max}$ per second [Inference: heuristic] (that is, reaching maximum acceleration in 0.2–0.5 s).
4. **Set the lateral acceleration limit** from stability and comfort ($a_{lat,max}\approx 0.3$–$1.0$ m/s² for cart-carrying AMRs [Inference: highly payload dependent]).
5. **Include latency and stopping margins** in speed limits near obstacles and blind corners.
6. **Validate with the tracker in the loop.** Confirm that tracking errors and actuator effort remain acceptable at the highest-speed, tightest-curve segments.
7. **Iterate on smoothness versus time.** Quantify the time penalty of jerk limits against payload/comfort benefits and pick the smallest jerk limit that meets the requirements.

### Common Problems and Remedies

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Robot lurches at start/stop | Trapezoidal profile with impulsive jerk | Use S-curve or add a jerk-limited smoother |
| Wheel slip or payload shifts in turns | Lateral acceleration limit not enforced | Add the curvature-based speed limit $\sqrt{a_{lat}/|\kappa|}$ |
| Speed chatter on curved sections | Noisy curvature from jittery waypoints | Smooth the path; filter curvature; increase resampling spacing |
| Overshoots stop point | Latency not included; deceleration limit too optimistic | Add reaction distance; reduce $d_{max}$; verify with braking tests |
| Tracking error grows at high speed | Reference exceeds actuator capability | Lower limits; check the motor torque/current envelope |
| Long, sluggish motions | Overly conservative limits or heavy jerk limit | Re-measure capabilities; relax limits selectively (by zone) |
| Discontinuity in $\omega_r$ at line–arc junctions | Curvature step in the path | Use clothoid/continuous-curvature paths or limit yaw acceleration by slowing |
| Profile infeasible for boundary velocities | $|v_f^2-v_0^2|>2aD$ | Lower the boundary speed or extend the distance; propagate constraints backward |
| Robot creeps or stalls at low speed | Minimum-speed floor absent; stiction | Impose a minimum creep speed; add friction compensation in the low-level loop |
| Velocity overshoot after an online target change | Naive re-planning ignoring current acceleration | Use an OTG that starts from the full state $(v,a)$ |

### Validation Workflow

1. **Unit tests of profile math**: verify closed-form phase durations, the total distance integrates to $D$, boundary conditions match, and the limits are respected (assert on max $|v|,|a|,|j|$).
2. **Property tests**: randomize $D$, limits, and boundary velocities; confirm feasibility and monotone time behavior (for instance, $T$ decreases when a limit increases).
3. **Path-based tests**: run on paths with sharp turns, S-curves, and near-cusp geometry; confirm speed dips at curvature peaks and that ramps start early enough (backward pass).
4. **Closed-loop simulation** with the tracking controller and actuator lag; measure tracking error, control saturation, and constraint satisfaction.
5. **Hardware trials**: step stops from various speeds, loaded and unloaded, on different floor surfaces; measure the actual stopping distance versus predicted and refine $d_{max}$ and latency margins.
6. **Payload tests**: verify no slippage or tipping at limit accelerations; confirm comfort with subjective or accelerometer-based jerk metrics.

**Metrics:** total motion time versus theoretical minimum, peak and RMS acceleration and jerk, constraint violation counts, stopping-distance error, tracking error, energy per meter [Inference: energy depends on the profile and drivetrain], and payload disturbance (accelerometer on the cargo bed).

### Implementation in ROS 2 / Nav2

- **Velocity smoother.** Nav2's `nav2_velocity_smoother` node sits between the controller and the base driver, limiting commanded velocity, acceleration, and deceleration per axis (with feedback from odometry) and optionally applying deadbands; it is effectively an online, acceleration-limited profile generator for `cmd_vel` [Inference: it applies acceleration limits and does not implement full jerk limiting; verify with the installed version's documentation].
- **Controller-integrated speed profiling.** Regulated Pure Pursuit scales speed by curvature and proximity; MPPI/MPC and TEB embed velocity/acceleration constraints in the optimization.
- **Speed-limit zones.** The Nav2 **Speed Filter** (costmap filter) applies speed limits by region using a mask, reducing the controller's maximum speed dynamically, which functions as a path-dependent $v_{lim}(s)$.
- **Trajectory messages.** For offline-generated time-stamped trajectories, use messages with time-from-start fields (for example, `nav_msgs/Path` plus timing arrays, or `trajectory_msgs/MultiDOFJointTrajectory`), and let the tracker interpolate.
- **Libraries.** Ruckig (jerk-limited online trajectory generation), TOPP-RA (path-constrained time optimal), and Ruckig-based or custom smoothers can be wrapped as ROS 2 nodes or controller plug-ins.

Illustrative velocity smoother configuration:

```yaml
velocity_smoother:
  ros__parameters:
    smoothing_frequency: 20.0
    scale_velocities: false
    feedback: "OPEN_LOOP"               # or "CLOSED_LOOP" using odometry
    max_velocity: [0.8, 0.0, 1.2]       # [vx, vy, wz]
    min_velocity: [-0.3, 0.0, -1.2]
    max_accel: [0.8, 0.0, 2.0]
    max_decel: [-1.2, 0.0, -2.5]
    odom_topic: "odom"
    odom_duration: 0.1
    deadband_velocity: [0.0, 0.0, 0.0]
    velocity_timeout: 1.0
```

Illustrative Speed Filter configuration:

```yaml
costmap_filter_info_server:
  ros__parameters:
    type: 1                              # speed limit filter (percent of max speed)
    filter_info_topic: "costmap_filter_info"
    mask_topic: "speed_mask"
    base: 0.0
    multiplier: 1.0
```

### Related Design Patterns

- **Two-layer scheme:** an offline global profile (respecting map-based limits) plus an online smoother/limiter that handles dynamic conditions and guarantees output continuity regardless of upstream discontinuities.
- **Safety-rated speed monitoring:** an independent safety controller enforces hard speed limits by zone (for example, per safety-standard requirements), with the profile generator designed so that nominal operation stays well inside the monitored envelope.
- **Fleet scheduling integration:** predicted arrival times derived from the profile feed the traffic manager; conservative and optimistic time estimates (using different limit sets) bound schedule uncertainty.

**Conclusion**

Velocity and acceleration profile generation turns geometric paths into executable, time-parameterized references that the platform and its payload can actually follow. The building blocks form a progression: trapezoidal profiles for simple, near-time-optimal motion; S-curves and polynomials when jerk and smoothness matter; forward–backward and convex time-optimal parameterization for whole paths with curvature, wheel-speed, and zone limits; and online jerk-limited generators for real-time target changes and safety stops. Robust AMR deployments combine an offline path-level profile with an online smoother, choose limits from measured actuator, friction, and payload-stability data, keep reference accelerations inside actuator capability to preserve feedback headroom, include latency in stopping-distance calculations, and validate the results with the tracking controller in the loop.

**Related Topics**

- Trajectory tracking control and time-scaling feedback
- Time-optimal path parameterization (TOPP, TOPP-RA)
- Ruckig and Reflexxes online trajectory generation
- Clothoid and continuous-curvature path planning
- Spline and minimum-snap trajectory optimization
- Nav2 velocity smoother and speed-limit costmap filters
- Stopping distance, braking models, and safety-rated speed monitoring
- Payload stability, tip-over, and slip limits
- Wheel-level velocity control and feedforward
- Multi-robot time-parameterized traffic management
- Model Predictive Control with time-varying references
- Energy-aware velocity profiling