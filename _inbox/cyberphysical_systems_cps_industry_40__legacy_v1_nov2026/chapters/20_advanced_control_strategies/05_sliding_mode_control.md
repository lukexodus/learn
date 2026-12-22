## Sliding Mode Control

Sliding Mode Control (SMC) is a robust nonlinear control technique from the family of Variable Structure Control (VSC). A discontinuous (switching) control law drives the system state onto a user-designed manifold called the **sliding surface** and keeps it there. On that surface the closed-loop dynamics have reduced order and are insensitive to matched disturbances and bounded parametric uncertainty. This makes SMC attractive for cyber-physical systems (CPS) whose plant models are imprecise, such as servo drives, robot joints, power converters, and AGV/UAV actuators.

### Motivation and Context

In Industry 4.0 deployments the physical plant changes over its lifetime. Friction drifts, payloads vary, wear changes inertia, and supply voltages sag. Controllers on edge devices, drives, and PLCs must stay predictable under these changes with a small computational footprint.

**Key Points**

- SMC gives **invariance** to matched uncertainty once the state is on the sliding surface.
- The closed-loop behaviour on the surface is **order-reduced** and designed by the engineer, for example an exponential decay with rate $\lambda$.
- The control law is computationally cheap (a sign or saturation function and a few multiplications), so it fits real-time embedded targets.
- The main drawback is **chattering**: high-frequency switching that excites unmodeled dynamics and wears actuators.
- Practical designs therefore use boundary layers, higher-order sliding modes (for example super-twisting), or disturbance observers.
- Typical CPS use cases:
  - PMSM/BLDC speed and position loops
  - Robot manipulators
  - DC-DC and inverter control
  - Active suspension
  - Sensorless drives via sliding mode observers
  - Fault-tolerant control

### Core Theory

#### System Class and Matching Condition

A general control-affine plant with a disturbance entering through the input channel is

$$\dot{\mathbf{x}} = f(\mathbf{x},t) + g(\mathbf{x},t)\,\big(u + d(\mathbf{x},t)\big)$$

A disturbance that enters through the same channel as $u$ is called **matched**. SMC rejects matched disturbances completely in the ideal sliding regime. **Unmatched** disturbances are not rejected by the basic scheme and need extra design (surface design, backstepping, or observers).

A common canonical form for design is the $n$-th order single-input system:

$$x^{(n)} = f(\mathbf{x}) + b(\mathbf{x})\,u + d(t)$$

where $f$ is known only approximately, $b$ is known within bounds $0 < b_{min} \le b \le b_{max}$, and $|d(t)|$ is bounded.

#### Sliding Variable and Sliding Surface

With tracking error $e = x - x_d$, the sliding variable is

$$s(\mathbf{e}) = \left(\frac{d}{dt} + \lambda\right)^{n-1} e, \qquad \lambda > 0$$

For a second-order plant ($n = 2$) this is $s = \dot e + \lambda e$. The sliding surface is the set $\{\mathbf{e} : s = 0\}$. On this surface the error obeys $\dot e = -\lambda e$, so

$$e(t) = e(t_r)\,e^{-\lambda (t - t_r)}$$

where $t_r$ is the instant the surface is reached. This decay does not depend on $f$, $b$, or $d$. The $n$-dimensional tracking problem has become a first-order stable one.

#### Two Phases of Motion

1. **Reaching phase**: the state moves from its initial condition toward $s = 0$. Robustness is *not* guaranteed here, because the system is not yet constrained to the surface.
2. **Sliding phase**: the state stays on $s = 0$ and slides toward the origin with the designed reduced-order dynamics.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 380" width="520" height="380" role="img">
<title>Phase-plane portrait of reaching and sliding phases (svg_diagram)</title>
<text x="260" y="18" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Phase-Plane Portrait: Reaching and Sliding (svg_diagram)</text>
<line x1="40" y1="205" x2="490" y2="205" stroke="currentColor" stroke-opacity="0.5" stroke-width="1" />
<line x1="260" y1="365" x2="260" y2="32" stroke="currentColor" stroke-opacity="0.5" stroke-width="1" />
<text x="496" y="209" font-size="13" fill="currentColor">e</text>
<text x="265" y="42" font-size="13" fill="currentColor">ė</text>
<line x1="115" y1="60" x2="405" y2="350" stroke="#2a7ae2" stroke-width="2.5" />
<text x="412" y="354" font-size="12" fill="#2a7ae2">s = 0</text>
<path d="M120,265 Q135,165 200,145" fill="none" stroke="#d9534f" stroke-width="2" marker-end="url(#smcarr)" />
<path d="M200,145 L252,197" fill="none" stroke="#d9534f" stroke-width="3" marker-end="url(#smcarr)" />
<path d="M400,145 Q385,245 320,265" fill="none" stroke="#d9534f" stroke-width="2" marker-end="url(#smcarr)" />
<path d="M320,265 L268,213" fill="none" stroke="#d9534f" stroke-width="3" marker-end="url(#smcarr)" />
<circle cx="120" cy="265" r="4" fill="#d9534f" />
<circle cx="400" cy="145" r="4" fill="#d9534f" />
<circle cx="260" cy="205" r="3" fill="currentColor" />
<text x="30" y="235" font-size="11" fill="currentColor">reaching phase</text>
<text transform="translate(190,125) rotate(45)" font-size="11" fill="currentColor">sliding phase</text>
<text x="420" y="80" font-size="12" fill="currentColor">s &gt; 0</text>
<text x="60" y="350" font-size="12" fill="currentColor">s &lt; 0</text>
</svg>

#### Reaching Condition

A sufficient condition that guarantees finite-time reaching is the **$\eta$-reachability condition**:

$$s\,\dot s \le -\eta\,|s|, \qquad \eta > 0$$

Take the Lyapunov candidate $V = \tfrac{1}{2}s^2$. Then $\dot V = s\dot s \le -\eta|s| = -\eta\sqrt{2V}$, so $V$ reaches zero in finite time, bounded by

$$t_{reach} \le \frac{|s(0)|}{\eta}$$

Common **reaching laws** shape the approach rate:

| Reaching law | Form | Behaviour |
| --- | --- | --- |
| Constant rate | $\dot s = -\eta\,\mathrm{sgn}(s)$ | Finite-time reaching, strong chattering |
| Constant + proportional | $\dot s = -\eta\,\mathrm{sgn}(s) - k s$ | Fast when far, gentler near surface |
| Power rate | $\dot s = -k|s|^{\alpha}\mathrm{sgn}(s),\ 0<\alpha<1$ | Finite-time reaching with reduced chattering |

#### Equivalent Control and Filippov Solutions

Because the control is discontinuous, solutions are understood in the sense of **Filippov** (differential inclusions). The **equivalent control** $u_{eq}$ (Utkin) is the continuous control that would keep $\dot s = 0$ on the surface. For $\dot{\mathbf{x}} = f + g\,u$ with $s = s(\mathbf{x})$:

$$u_{eq} = -\left(\frac{\partial s}{\partial \mathbf{x}}\, g\right)^{-1} \frac{\partial s}{\partial \mathbf{x}}\, f$$

This requires the **transversality condition** $\frac{\partial s}{\partial \mathbf{x}} g \neq 0$. The sliding dynamics are

$$\dot{\mathbf{x}} = \left[I - g\left(\frac{\partial s}{\partial \mathbf{x}} g\right)^{-1}\frac{\partial s}{\partial \mathbf{x}}\right] f$$

The average of the real, rapidly switching control is approximately $u_{eq}$. Passing $u$ through a low-pass filter recovers it, and this is why the equivalent control can serve as a disturbance estimate (see Industry 4.0 Patterns below).

### Design Procedure

```mermaid
flowchart TD
    A["Plant model + uncertainty bounds: F, b_min, b_max"] --> B["Select sliding variable s(e), choose lambda"]
    B --> C["Compute nominal / equivalent control u_hat"]
    C --> D["Compute switching gain K to satisfy reachability"]
    D --> E["Choose chattering mitigation: boundary layer, super-twisting, observer"]
    E --> F["Discretize for target sample time Ts and actuator limits"]
    F --> G["Simulate with actuator lag, noise, delay"]
    G --> H{"Chattering or error acceptable?"}
    H -- "No" --> E
    H -- "Yes" --> I["Deploy to drive / PLC / edge controller"]
```

#### Second-Order Tracking Design

Consider $\ddot x = f(\mathbf{x}) + b\,u + d(t)$ with the following definitions.

- Sliding variable: $s = \dot e + \lambda e$
- Estimate $\hat f$ with $|f - \hat f + d| \le F$
- Gain bounds $0 < b_{min} \le b \le b_{max}$
- Gain estimate $\hat b = \sqrt{b_{min}b_{max}}$
- Gain margin $\beta = \sqrt{b_{max}/b_{min}}$, so that $\beta^{-1} \le \hat b / b \le \beta$

The control law is

$$u = \hat b^{-1}\big(\hat u - K\,\mathrm{sgn}(s)\big), \qquad \hat u = -\hat f + \ddot x_d - \lambda \dot e$$

Differentiating $s$ and substituting gives

$$\dot s = (f - \hat f + d) + \left(\frac{b}{\hat b} - 1\right)\hat u - \frac{b}{\hat b}K\,\mathrm{sgn}(s)$$

Enforcing $s\dot s \le -\eta|s|$ for all admissible $b$ yields the switching gain condition

$$K \ge \beta\,(F + \eta) + (\beta - 1)\,|\hat u|$$

This gain may be state-dependent, since $F$ and $\hat u$ can vary with the state and reference.

**Design parameters**

| Parameter | Role | Trade-off |
| --- | --- | --- |
| $\lambda$ | Bandwidth of sliding dynamics | Larger gives faster tracking but excites unmodeled dynamics and amplifies noise |
| $\eta$ | Reaching rate margin | Larger gives faster reaching but more control effort |
| $K$ | Robustness margin | Larger tolerates more uncertainty but increases chattering |
| $\phi$ | Boundary-layer thickness | Larger gives smoother control but lower accuracy |
| $F$ | Uncertainty/disturbance bound | Conservative bounds inflate $K$ |

A rule of thumb in the literature is to keep $\lambda$ below roughly one-third to one-fifth of the lowest unmodeled resonance or the sampling/actuator bandwidth. Treat this as a starting heuristic, not a guarantee.

### Chattering and Its Mitigation

**Causes**

- Switching delays and finite sampling rate
- Actuator and sensor dynamics ignored in the model (the plant has relative degree greater than one with respect to $s$)
- Noise in the measurements used to compute $s$
- An overly large gain $K$

**Consequences in CPS**: torque ripple, actuator wear, acoustic noise, excitation of structural resonances, electromagnetic interference, and thermal stress in power electronics.

**Mitigation techniques**

| Technique | Idea | Cost |
| --- | --- | --- |
| Boundary layer | Replace $\mathrm{sgn}(s)$ by $\mathrm{sat}(s/\phi)$ | Loses ideal invariance; error bounded by $\phi$ |
| Smooth approximations | $\tanh(s/\phi)$ or $s/(|s|+\epsilon)$ | Same trade-off as the boundary layer |
| Higher-order SMC | Discontinuity moved to a derivative of $u$ (super-twisting, twisting) | Needs bounds on perturbation derivative |
| Adaptive gain | Adapt $K$ online to the minimum needed | More design complexity |
| Disturbance observer + SMC | Compensate estimated disturbance, so $K$ only covers residual | Observer tuning and bandwidth |
| Reaching-law shaping | Reduce effort near $s = 0$ | Slower final convergence |

#### Boundary Layer

$$u = \hat b^{-1}\left(\hat u - K\,\mathrm{sat}\!\left(\frac{s}{\phi}\right)\right)$$

Inside $|s| \le \phi$ the controller behaves as a high-gain *linear* feedback with gain $K/\phi$. For an $n$-th order plant, the tracking precision guaranteed by this approach is

$$\varepsilon = \frac{\phi}{\lambda^{n-1}}, \qquad |e^{(i)}| \le (2\lambda)^i\,\varepsilon$$

For $n = 2$ this gives $|e| \le \phi/\lambda$.

### Higher-Order Sliding Modes and Super-Twisting

The **super-twisting algorithm (STA)** is a second-order sliding mode law for systems with relative degree one with respect to $s$. It produces a *continuous* control signal while still driving both $s$ and $\dot s$ to zero in finite time:

$$u_{st} = -k_1\,|s|^{1/2}\,\mathrm{sgn}(s) + v, \qquad \dot v = -k_2\,\mathrm{sgn}(s)$$

For $\dot s = u_{st} + \delta(t)$ with $|\dot\delta| \le C$, Levant's sufficient conditions are

$$k_2 > C, \qquad k_1^2 \ge 4C\,\frac{k_2 + C}{k_2 - C}$$

Frequently cited tuning choices are $k_2 = 1.1\,C$ and $k_1 = 1.5\sqrt{C}$, which should always be verified by simulation on the specific plant. The discontinuity is hidden in the integrator $v$, so the actuator sees a continuous signal. This is why STA is often the preferred SMC variant for electromechanical actuators.

### Other SMC Variants

| Variant | Sliding variable / idea | Property |
| --- | --- | --- |
| Integral SMC | $s = \left(\frac{d}{dt} + \lambda\right)^{n-1}\int_0^t e\,d\tau$ | Removes steady-state error, can eliminate the reaching phase when initial $s(0)=0$ is arranged |
| Terminal SMC | $s = \dot e + \gamma\,|e|^{p/q}\mathrm{sgn}(e),\ 0<p/q<1$ | Finite-time convergence on the surface; singularity issues near $e = 0$ |
| Nonsingular terminal SMC | $s = e + \frac{1}{\gamma}|\dot e|^{p/q}\mathrm{sgn}(\dot e),\ 1<p/q<2$ | Avoids terminal-SMC singularity |
| Adaptive SMC | Gain $K$ adapted online | No need for known uncertainty bound |
| Discrete-time SMC | Reaching laws in difference form | Quasi-sliding mode, matched to digital hardware |
| Event-triggered SMC | Update control only upon trigger | Reduces network and compute load in networked CPS |
| Sliding mode observer | Switching output injection | State and disturbance estimation, sensorless control |

### Multi-Input Systems

For $\dot{\mathbf{s}} = \mathbf{\Gamma}(\mathbf{x},t) + G(\mathbf{x})\mathbf{u}$ with $\mathbf{s} \in \mathbb{R}^m$ and invertible $G$, two common switching structures are used.

$$\mathbf{u} = -G^{-1}\,\mathbf{K}\,\mathrm{sgn}(\mathbf{s}) \quad \text{(component-wise)}, \qquad \mathbf{u} = -G^{-1}\rho\,\frac{\mathbf{s}}{\|\mathbf{s}\|} \quad \text{(unit-vector)}$$

The unit-vector form has a single scalar gain $\rho$ and one switching direction. This can be preferable for coupled actuators such as robot joints. Both forms need the matrix $G$ (or a bounded estimate) and the coupling structure to be handled carefully.

### Discrete-Time Implementation in CPS

An ideal sliding mode requires infinitely fast switching. A digital controller with sample time $T_s$ and zero-order hold can only produce a **quasi-sliding mode**, where the state stays within a band around $s = 0$. One widely used discrete reaching law is Gao's:

$$s_{k+1} = (1 - qT_s)\,s_k - \varepsilon T_s\,\mathrm{sgn}(s_k), \qquad q > 0,\ \varepsilon > 0,\ 1 - qT_s > 0$$

The band around the surface scales with $\varepsilon T_s$, so a smaller $T_s$ shrinks it. Direct Euler discretization of a sign-based law typically yields accuracy of order $O(T_s)$. Designs that include a disturbance estimate from the previous sample can improve this to higher order, depending on the design and the smoothness of the disturbance (see the discrete-time SMC literature for exact conditions).

**Implementation considerations**

- **Delay**: communication or computation delay widens the chattering amplitude. In networked CPS the switching gain must account for it.
- **Actuator limits**: saturation can break the reachability condition, so reaching is no longer guaranteed when $|u|$ is clipped.
- **Velocity estimates**: $s$ needs $\dot e$. Raw numerical differentiation amplifies noise, so use an observer, a filtered differentiator, or the Levant robust exact differentiator.
- **Fixed-point/MCU targets**: avoid divisions in the loop by precomputing $1/\hat b$ and $1/\phi$.

A compact embedded-style implementation of the boundary-layer law:

```c
#include <math.h>

typedef struct {
    float lambda;   /* sliding slope */
    float phi;      /* boundary layer thickness */
    float eta;      /* reaching margin */
    float b_hat;    /* geometric-mean input gain */
    float beta;     /* gain margin sqrt(b_max / b_min) */
} smc_cfg_t;

static inline float sat1(float z) { return z > 1.f ? 1.f : (z < -1.f ? -1.f : z); }

/* e, ed: tracking error and its derivative; uhat: nominal term; F: uncertainty bound */
float smc_step(const smc_cfg_t *c, float e, float ed, float uhat, float F,
               float u_min, float u_max)
{
    float s = ed + c->lambda * e;
    float K = c->beta * (F + c->eta) + (c->beta - 1.f) * fabsf(uhat);
    float u = (uhat - K * sat1(s / c->phi)) / c->b_hat;
    return fminf(fmaxf(u, u_min), u_max);
}
```

### Sliding Mode Observers and Disturbance Estimation

For $\dot{\mathbf{x}} = A\mathbf{x} + B\mathbf{u}$, $\mathbf{y} = C\mathbf{x}$, a classic sliding mode observer uses switching output injection:

$$\dot{\hat{\mathbf{x}}} = A\hat{\mathbf{x}} + B\mathbf{u} + L\,\mathrm{sgn}(\mathbf{y} - C\hat{\mathbf{x}})$$

The equivalent (low-pass filtered) output injection reconstructs unknown inputs or disturbances. In PMSM sensorless control the same idea estimates back-EMF, from which rotor position and speed are derived. In CPS monitoring, the same estimate can serve as a residual for fault detection.

### Industry 4.0 Patterns

- **Cascaded servo drive**: position loop (outer), speed loop (SMC or STA), and current loop (field-oriented PI). Current loops commonly run at multi-kHz rates and speed loops at roughly 1 to 4 kHz, though this varies by vendor and hardware.
- **Power converters**: the switching nature of converters matches SMC directly. Fixed switching frequency is obtained via hysteresis bands or PWM-based SMC.
- **Digital twin integration**: the filtered equivalent control $u_{eq}$ approximates the lumped disturbance the controller is compensating. Logging this signal gives a condition-monitoring feature for friction growth, load changes, or wear.
- **Networked/wireless control**: event-triggered or self-triggered SMC lowers bandwidth use. The gain must cover the maximum delay or dropout interval.
- **Security**: spoofed sensor data corrupts $s$ directly. Plausibility checks on $s$ and $u_{eq}$ are inexpensive anomaly detectors. [Inference] This is a design practice rather than a standardized method.

### Worked Example: Servo Position Tracking

**Example**

Plant (position servo with actuator lag, friction, and load disturbance):

$$\ddot\theta = -a\dot\theta + b\,u_a + d(t,\dot\theta), \qquad \tau_a \dot u_a = u - u_a$$

- True parameters: $a = 2$, $b = 100$ (the controller assumes $\hat a = 1.5$, $b \in [60, 140]$)
- Disturbance: $d = 20\sin(3t) + 3\tanh(20\dot\theta)$ (load torque plus smoothed Coulomb friction)
- Actuator time constant: $\tau_a = 5$ ms
- Reference: $\theta_d = 0.5\sin(2t)$ rad
- Controller sample time: $T_s = 1$ ms (zero-order hold, plant integrated at 0.1 ms)
- Design values: $\lambda = 20$, $\eta = 5$, $F = 0.5|\dot\theta| + 25$

```python
import numpy as np

# ---------------- Plant: theta'' = -a*theta' + b*u_a + d(t, theta') ----------------
a_true, b_true = 2.0, 100.0          # true parameters (unknown to controller)
a_hat = 1.5                           # nominal (uncertain) friction coefficient
b_min, b_max = 60.0, 140.0            # known bounds on input gain
b_hat = np.sqrt(b_min * b_max)        # geometric-mean gain estimate
beta = np.sqrt(b_max / b_min)         # gain margin
tau_a = 0.005                         # actuator time constant [s]
Ts, sub = 1e-3, 10                    # controller period, plant substeps
dt = Ts / sub
T_end = 6.0
lam, eta = 20.0, 5.0

def ref(t):
    return 0.5*np.sin(2*t), 1.0*np.cos(2*t), -2.0*np.sin(2*t)

def dist(t, x2):
    return 20.0*np.sin(3*t) + 3.0*np.tanh(20*x2)   # load + smoothed Coulomb friction

def run(ctrl):
    n = int(T_end/Ts)
    x = np.array([0.1, 0.0]); ua = 0.0; v = 0.0
    log = np.zeros((n, 5))   # t, e, s, u, x1
    for k in range(n):
        t = k*Ts
        xd, xdd, xddd = ref(t)
        e, ed = x[0]-xd, x[1]-xdd
        s = ed + lam*e
        uhat = a_hat*x[1] + xddd - lam*ed          # nominal / equivalent-control part
        u, v = ctrl(s, uhat, x, v, Ts)
        for i in range(sub):
            tt = t + i*dt
            ua += dt/tau_a*(u - ua)                 # actuator lag
            acc = -a_true*x[1] + b_true*ua + dist(tt, x[1])
            x = x + dt*np.array([x[1], acc])
        log[k] = [t, e, s, u, x[0]]
    return log

def sat(z): return np.clip(z, -1, 1)

def make_pd(kp=5.0, kd=0.4):
    st = {'k': 0}
    def f(s, uhat, x, v, Ts):
        t = st['k']*Ts; st['k'] += 1
        xd, xdd, _ = ref(t)
        return -(kp*(x[0]-xd) + kd*(x[1]-xdd)), v
    return f

def smc_sign(s, uhat, x, v, Ts):
    F = 0.5*abs(x[1]) + 25.0
    K = beta*(F + eta) + (beta-1)*abs(uhat)
    return (uhat - K*np.sign(s))/b_hat, v

def make_smc_bl(phi=0.5):
    def f(s, uhat, x, v, Ts):
        F = 0.5*abs(x[1]) + 25.0
        K = beta*(F + eta) + (beta-1)*abs(uhat)
        return (uhat - K*sat(s/phi))/b_hat, v
    return f

def make_sta(k1=30.0, k2=150.0):
    def f(s, uhat, x, v, Ts):
        v = v - k2*np.sign(s)*Ts
        ust = -k1*np.sqrt(abs(s))*np.sign(s) + v
        return (uhat + ust)/b_hat, v
    return f

def metrics(log, name):
    m = log[:,0] >= 1.0
    e = log[m,1]; s = log[m,2]; u = log[m,3]
    du = np.mean(np.abs(np.diff(u)))
    print(f"{name:34s} RMS e = {np.sqrt(np.mean(e**2))*1e3:8.3f} mrad | "
          f"max|s| = {np.max(np.abs(s)):7.3f} | mean|du| = {du:7.4f} | max|u| = {np.max(np.abs(u)):6.3f}")

metrics(run(make_pd()), "PD (kp=5, kd=0.4)")
metrics(run(smc_sign), "SMC sign(s)")
metrics(run(make_smc_bl(0.5)), "SMC boundary layer (phi=0.5)")
metrics(run(make_smc_bl(2.0)), "SMC boundary layer (phi=2.0)")
metrics(run(make_sta()), "Super-twisting (k1=30,k2=150)")
```

**Output**

Metrics are computed over $t \ge 1$ s. `mean|du|` is the mean absolute change of the command between consecutive samples, a proxy for chattering.

| Controller | RMS error (mrad) | max $|s|$ | mean $|\Delta u|$ | max $|u|$ |

|---|---|---|---|---|

| PD ($k_p = 5$, $k_d = 0.4$) | 27.463 | 0.840 | 0.0004 | 0.213 |

| SMC, $\mathrm{sgn}(s)$ | 0.695 | 0.089 | 0.1916 | 0.566 |

| SMC, boundary layer $\phi = 0.5$ | 6.840 | 0.222 | 0.0004 | 0.211 |

| SMC, boundary layer $\phi = 2.0$ | 27.141 | 0.884 | 0.0004 | 0.213 |

| Super-twisting ($k_1 = 30$, $k_2 = 150$) | 0.043 | 0.007 | 0.0043 | 0.229 |

**Interpretation**

- The pure $\mathrm{sgn}(s)$ law tracks far better than the PD baseline, but its command activity is several hundred times larger. With the 5 ms actuator lag in the loop, the command toggles at the sample rate.
- Boundary-layer errors stay inside the $\phi/\lambda$ bound: $0.5/20 = 25$ mrad for $\phi = 0.5$ and $2.0/20 = 100$ mrad for $\phi = 2.0$ (observed RMS values are 6.8 and 27.1 mrad).
- With the wide layer ($\phi = 2.0$) the controller is almost always inside the linear region, so it behaves like a high-gain linear feedback. Its accuracy is close to the PD baseline, as the table shows.
- The super-twisting law gives the smallest error with a continuous, low-activity command. This is the usual motivation for higher-order sliding modes. [Inference] The gains $k_1$ and $k_2$ here were tuned empirically on this plant and not certified against the bound $C$ on the perturbation derivative.
- Results depend on the integration scheme, sample time, actuator lag, and tuning, and will differ on real hardware.

### Tuning Guidelines

1. Identify uncertainty bounds ($F$, $b_{min}$, $b_{max}$) from datasheets, identification experiments, or worst-case payloads.
2. Choose $\lambda$ from the required closed-loop bandwidth, keeping it well below actuator, sensor, and sampling bandwidth.
3. Choose $\eta$ so the reaching time $|s(0)|/\eta$ meets the start-up requirement.
4. Compute $K$ from the gain condition. Avoid blanket over-sizing, since every extra unit of $K$ increases chattering.
5. Start with a boundary layer $\phi$ sized to the noise level on $s$, then reduce until chattering becomes unacceptable.
6. Compare against a super-twisting variant if the actuator is sensitive to switching.
7. Validate with actuator dynamics, delay, quantization, and sensor noise in the simulation.

### Common Pitfalls

- Using $\mathrm{sgn}(s)$ on a plant with significant actuator dynamics produces sustained oscillation rather than ideal sliding.
- Computing $\dot e$ by raw differencing of encoder data injects noise into $s$ and the switching term.
- Forgetting that unmatched disturbances are *not* rejected.
- Ignoring input saturation, which can invalidate the reachability proof.
- Using a constant, worst-case $K$ for the entire operating range, which keeps chattering high in benign conditions.
- Assuming the sign of $b$ is known when it is not. SMC needs the sign of the input gain.
- Applying relative-degree-one laws such as the STA to a surface of higher relative degree without an extended design.

**Conclusion**

Sliding Mode Control gives CPS engineers a compact, analyzable route to robust tracking under bounded uncertainty. The design rests on choosing a sliding variable, guaranteeing reachability with a bounded switching gain, and managing chattering through boundary layers, super-twisting, or observer-based compensation. For industrial drives and edge controllers, the practical emphasis is on discrete-time behaviour, actuator dynamics, noise in the velocity estimate, and using the equivalent control as a disturbance signal for monitoring.

**Related Topics**

- Higher-Order Sliding Mode Control (twisting, quasi-continuous, arbitrary-order controllers)
- Sliding Mode Observers and Robust Exact Differentiators
- Adaptive and Gain-Adaptive Sliding Mode Control
- Terminal and Fixed-Time Sliding Mode Control
- Integral Sliding Mode Control and Unmatched Disturbance Handling
- Discrete-Time and Event-Triggered Sliding Mode Control
- Disturbance Observer Based Control (DOBC) and Active Disturbance Rejection Control (ADRC)
- Model Predictive Control Versus Sliding Mode Control
- Sensorless Sliding Mode Control of PMSM Drives
- Sliding Mode Control for Networked Control Systems with Delays and Attacks