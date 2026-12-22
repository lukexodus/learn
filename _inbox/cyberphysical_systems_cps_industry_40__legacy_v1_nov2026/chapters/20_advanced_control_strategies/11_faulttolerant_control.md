## Fault-Tolerant Control


### Introduction and Scope

Fault-Tolerant Control (FTC) is the branch of control engineering that keeps a closed-loop system stable, and as close to its performance targets as possible, when sensors, actuators, plant components, or computing and communication elements degrade or fail. Classical control design assumes every component works as modeled for the whole life of the plant. In Cyber-Physical Systems (CPS) and Industry 4.0 plants this assumption fails routinely. Plants contain hundreds of sensors and drives, run continuously in harsh environments, depend on networks and software, and carry high downtime and safety costs.

An FTC system has three jobs:

1. **Know** that something is wrong (fault detection).
2. **Decide** what is wrong and how severe it is (fault isolation and estimation).
3. **Act** so the plant remains safe and productive (accommodation, reconfiguration, or a controlled shutdown).

**Key Points**

- FTC is organized around two philosophies. **Passive FTC** designs one fixed robust controller for a predefined set of faults. **Active FTC (AFTC)** detects the fault online and changes the controller parameters or structure.
- Fault tolerance is limited by physics. If a fault removes controllability or observability of an unstable mode, no control law can recover it. This is why reconfigurability analysis and hardware redundancy remain necessary.
- Detection and isolation delay is a first-order design parameter, because an unstable plant keeps diverging while the diagnosis is pending.
- Wrong isolation can be worse than no reaction (a worked example below shows this).
- In industry, FTC is almost always layered. Functional safety (independent, certified, simple) sits underneath, and model-based or data-driven FTC (flexible, adaptive) provides availability on top.

### Terminology

| Term | Meaning |
| --- | --- |
| Fault | An unpermitted deviation of at least one characteristic property of the system from its acceptable or nominal condition |
| Failure | A permanent interruption of the ability to perform a required function (a fault may or may not lead to a failure) |
| Disturbance | An unknown input that is part of normal operation (load changes, noise) and must not be confused with a fault |
| Residual | A signal that is near zero in the fault-free case and deviates when a fault occurs, usually the difference between measured and model-predicted behavior |
| Fault detection | Deciding that a fault is present |
| Fault isolation | Determining which component is faulty |
| Fault identification (estimation) | Estimating the fault size, type, or time profile |
| FDI / FDD | Fault Detection and Isolation / Fault Detection and Diagnosis, the combined diagnosis function |
| Fault hiding | Reconfiguring so that the nominal controller sees an unchanged plant |
| Accommodation | Adjusting controller parameters while the structure stays the same |
| Reconfiguration | Changing the control structure (using other actuators, other sensors, or another algorithm) |
| Graceful degradation | Deliberately lowering performance objectives (speed, accuracy, throughput) to keep stability and safety |
| Fail-operational | The function continues after a fault, possibly degraded |
| Fail-safe | After a fault the system moves to a safe state |
| Fail-silent | A faulty component stops producing outputs (it does not emit wrong ones) |
| Hardware redundancy | Duplicate or triplicate physical components |
| Analytical redundancy | Using a model and other signals to replace or cross-check a component |

### Taxonomy of FTC Approaches

```mermaid
flowchart TD
    A["Fault-Tolerant Control"] --> B["Passive FTC"]
    A --> C["Active FTC"]
    A --> H["Redundancy architectures"]
    B --> B1["Robust and reliable control"]
    B --> B2["Simultaneous stabilization over a fault set"]
    C --> D["Fault diagnosis"]
    C --> E["Reconfiguration mechanism"]
    D --> D1["Observer and parity residuals"]
    D --> D2["Kalman innovation tests"]
    D --> D3["Bank of models"]
    D --> D4["Data-driven diagnosis"]
    E --> E1["Controller switching"]
    E --> E2["Control allocation"]
    E --> E3["Virtual actuator or sensor"]
    E --> E4["Adaptive and sliding mode"]
    E --> E5["Fault-tolerant MPC"]
    H --> H1["Voting 2oo3"]
    H --> H2["Hot and cold standby"]
    H --> H3["Diverse redundancy"]
```

| Aspect | Passive FTC | Active FTC |
| --- | --- | --- |
| Needs FDI | No | Yes |
| Controller changes online | No | Yes |
| Fault coverage | Predefined, limited set | Wider, if diagnosis is reliable |
| Performance in healthy mode | Conservative (a price paid permanently) | Nominal |
| Reaction delay | None | Detection plus isolation plus reconfiguration time |
| Main risk | Over-conservatism, uncovered faults | False alarms, wrong isolation, switching transients |
| Certification effort | Lower (fixed behavior) | Higher (state-dependent behavior) [Inference] |

### Fault Classification

By **location**: sensor, actuator, plant or process component, controller hardware or software, and communication (packet loss, delay, node outage).

By **time behavior**:

- **Abrupt**: a step-like change (a broken cable, a blown fuse).
- **Incipient**: slow drift (sensor aging, fouling, wear).
- **Intermittent**: appears and disappears (loose connector, electromagnetic interference).

By **effect on the model**:

- **Additive**: adds an unknown signal (sensor bias, leakage flow).
- **Multiplicative**: changes a parameter or gain (loss of actuator effectiveness, changed stiffness).

By **severity**: partial (loss of effectiveness) or total (outage, lock-in-place, hard-over or runaway).

| Location | Typical Industrial Examples | Common Signature |
| --- | --- | --- |
| Sensor | Bias, drift, freeze (stuck-at), increased noise, scaling error | Measured value inconsistent with model or redundant sensors |
| Actuator | Valve stiction or stuck valve, motor winding fault, drive trip, pump efficiency loss | Delivered effort differs from commanded effort |
| Process component | Heat-exchanger fouling, leakage, bearing wear, increased friction | Changed dynamic parameters |
| Controller or software | Task overrun, memory corruption, wrong parameter set | Missed deadlines, implausible commands |
| Network | Packet loss, jitter, excessive delay, node failure | Stale or missing data |

### Fault Models

A nominal linear time-invariant (LTI) plant is

$$\dot x = Ax + Bu + E d,\qquad y = Cx$$

where $x$ is the state, $u$ the input, $y$ the measured output, and $d$ a bounded disturbance.

**Actuator faults** are commonly modeled per channel $i$ as

$$u_i^{f} = \lambda_i\,u_i + \bar u_i,\qquad 0\le\lambda_i\le 1$$

| Condition | Interpretation |
| --- | --- |
| $\lambda_i=1,\ \bar u_i=0$ | Healthy |
| $0<\lambda_i<1,\ \bar u_i=0$ | Loss of effectiveness (partial) |
| $\lambda_i=0,\ \bar u_i=0$ | Outage (float) |
| $\lambda_i=0,\ \bar u_i=\text{const}$ | Lock-in-place (stuck) |
| $\lambda_i=0,\ \bar u_i$ at a bound | Hard-over or runaway |

With $\Lambda=\operatorname{diag}(\lambda_1,\dots,\lambda_m)$ the faulty plant is $\dot x = Ax + B(\Lambda u+\bar u)+Ed$.

**Sensor faults**:

$$y^{f}=\Gamma y + f_s,\qquad \Gamma=\operatorname{diag}(\gamma_1,\dots,\gamma_p)$$

Here $\gamma_j=1$ and $f_s=0$ is healthy, $f_s$ constant is a bias, $f_s$ ramping is a drift, and $\gamma_j=0$ with a held value is a frozen sensor.

**Component (process) faults** change the dynamics, for example $A_f=A+\Delta A$.

For diagnosis design, faults are often collected in the additive form

$$\dot x = Ax+Bu+Ed+E_f f,\qquad y=Cx+F_f f$$

where $f$ is the fault vector and $E_f$, $F_f$ are its distribution matrices. Multiplicative actuator faults can be written this way with $f=-(I-\Lambda)u$ and $E_f=B$.

### Fault Detection and Isolation

#### Redundancy as the Basis of Diagnosis

A fault can only be detected if the same quantity is represented twice in some way. **Hardware redundancy** uses duplicated sensors or actuators. **Analytical redundancy** uses a model, so that a sensor is cross-checked against predictions from the other signals. Analytical redundancy is cheaper and is usually combined with hardware redundancy on critical signals.

#### Observer-Based Residual Generation

A Luenberger observer for the nominal model is

$$\dot{\hat x}=A\hat x+Bu+L(y-C\hat x),\qquad r=y-C\hat x$$

With estimation error $e=x-\hat x$, the dynamics are

$$\dot e=(A-LC)e+Ed+E_f f,\qquad r=Ce+F_f f$$

In the transfer-function sense, $r(s)=G_{rd}(s)d(s)+G_{rf}(s)f(s)$. The design goal is to make $G_{rd}$ small (robust to disturbances) and $G_{rf}$ large (sensitive to faults). Two common formulations are unknown-input decoupling and $H_\infty/H_-$ optimization.

A **norm-based residual evaluation** over a window $\tau$ uses

$$J(r)=\lVert r\rVert_{2,\tau},\qquad J_{th}\ge\lVert G_{rd}\rVert_\infty\,\sup\lVert d\rVert_{2,\tau}$$

An alarm is raised when $J(r)>J_{th}$. If the disturbance bound is valid, there are no false alarms by construction, and the price is that small faults may be missed.

#### Parity-Space Residuals

For a discrete-time model over a window of length $s$, the stacked equations are

$$\mathbf y_s(k)=H_o\,x(k-s)+H_u\,\mathbf u_s(k)+H_d\,\mathbf d_s(k)+H_f\,\mathbf f_s(k)$$

Choosing a row vector $v^\top$ with $v^\top H_o=0$ eliminates the unknown state:

$$r(k)=v^\top\big(\mathbf y_s(k)-H_u\mathbf u_s(k)\big)$$

Parity relations are cheap to compute (a finite impulse response, no observer states), which suits PLC implementations.

#### Statistical Tests on Kalman Filter Innovations

For a Kalman filter, the innovation is $\nu_k=y_k-C\hat x_{k|k-1}$ with covariance $S_k=CP_{k|k-1}C^\top+R$. In the fault-free case the normalized statistic

$$g_k=\nu_k^\top S_k^{-1}\nu_k\sim\chi^2_m$$

follows a chi-square distribution with $m$ degrees of freedom, where $m$ is the number of outputs. An alarm is raised when $g_k$ exceeds the quantile $\chi^2_{m,1-\alpha}$.

For small persistent shifts a **CUSUM** statistic is more sensitive:

$$s_k=\max\big(0,\;s_{k-1}+z_k-\kappa\big),\qquad \text{alarm if } s_k>h$$

where $z_k$ is a normalized residual and $\kappa$ is a drift allowance that sets the smallest shift worth detecting.

#### Thresholds, Persistence, and False Alarms

Assume independent Gaussian residual samples with standard deviation $\sigma$.

- A threshold at $3\sigma$ is exceeded with probability about $0.0027$ per sample. At a 1 kHz sampling rate that is a false alarm roughly every 0.4 s, which is unusable.
- Requiring $M=3$ consecutive exceedances gives about $0.0027^3\approx2\times10^{-8}$ per sample, roughly one false alarm per 14 hours at 1 kHz.
- The cost of persistence is a detection delay of at least $M$ samples.

Real residuals are rarely white or Gaussian (model error and disturbances correlate them), so thresholds must be tuned on healthy plant data.

#### Fault Isolation

| Method | Idea |
| --- | --- |
| Structured residuals | Each residual is designed to react to a subset of faults. The pattern of triggered residuals identifies the fault. |
| Directional residuals | Each fault produces a residual vector in a fixed direction. The measured direction is matched. |
| Observer banks (DOS/GOS) | Several observers, each driven by a different subset of sensors. |
| Multiple-model methods | Run a bank of models, one per fault hypothesis, and select the best match (or compute posterior probabilities). |
| Data-driven (PCA contribution plots, classifiers) | Learn fault signatures from historical or simulated data. |

**Example: Generalized Observer Scheme (GOS) for three sensors.** Observer $i$ uses all sensors except sensor $i$, and residual set $r_i$ is evaluated on the sensors it used. Under a single-fault assumption, residual set $r_i$ stays near zero only when sensor $i$ is the faulty one, because the observer never saw the faulty sensor.

| Faulty sensor | $r_1$ | $r_2$ | $r_3$ |
| --- | --- | --- | --- |
| none | 0 | 0 | 0 |
| sensor 1 | 0 | 1 | 1 |
| sensor 2 | 1 | 0 | 1 |
| sensor 3 | 1 | 1 | 0 |

This needs the pair $(A,C_{\neg i})$ to be observable for each reduced sensor set, and it assumes one fault at a time.

#### Fault Estimation

Treat the fault as an extra state with $\dot f\approx0$ (constant or slowly varying) and estimate the augmented state $z=[x;\,f]$:

$$\dot z=\begin{bmatrix}A&E_f\\0&0\end{bmatrix}z+\begin{bmatrix}B\\0\end{bmatrix}u,\qquad y=\begin{bmatrix}C&F_f\end{bmatrix}z$$

A constant fault is observable in this augmented model if $(A,C)$ is observable and $\operatorname{rank}\begin{bmatrix}A&E_f\\C&F_f\end{bmatrix}=n+q$, where $q$ is the number of fault channels [standard result]. Alternatives are adaptive observers, sliding-mode observers, and recursive least squares for multiplicative faults.

**Identifiability warning.** If two redundant actuators receive identical commands, their individual effectiveness values cannot be separated from a single acceleration measurement. Only their combined effect is visible. Isolation then needs actuator-level feedback (drive current, position), deliberate small probing (dither) signals, or sequential testing.

#### Why Diagnosis Delay Matters

Consider a scalar unstable plant $\dot x=px+bu$ with $p>0$ and bounded input $\lvert u\rvert\le u_{max}$. It can be held only for $\lvert x\rvert<b\,u_{max}/p$. If the effective control authority after a fault is ineffective for a time $T_d$, the state grows roughly as $x(t_f)e^{pT_d}$. This gives a rough requirement on the diagnosis delay:

$$\lvert x(t_f)\rvert\,e^{pT_d}<\frac{b\,u^{f}_{max}}{p}$$

Here $u^{f}_{max}$ is the post-fault authority. The relation is approximate and assumes the pre-reconfiguration control is ineffective. It shows that faster unstable dynamics, tighter actuator limits, and larger initial deviations all shrink the allowed diagnosis time.

### Reconfigurability Analysis

Before designing any FTC law, check that the faulty system is still controllable and observable:

$$\operatorname{rank}\begin{bmatrix}B_f&AB_f&\cdots&A^{n-1}B_f\end{bmatrix}=n$$

and, for sensor faults, that $(A,C_f)$ remains detectable. Structural analysis (graph-based) does this without exact numbers. Quantitative indicators include the smallest singular value of the controllability Gramian, the attainable set of generalized forces after the fault, and the null-controllable region with saturated actuators.

If a fault makes an unstable mode uncontrollable, the only options are redundancy, a structural change (another actuator), or a safe shutdown. For example, losing one rotor of a four-rotor aircraft is reported in the literature to remove independent control of one of the rotational degrees of freedom (commonly yaw), so the controller must sacrifice that axis [commonly reported in the UAV literature].

### Passive Fault-Tolerant Control

Passive FTC designs a single controller that is stable (and meets a performance bound) for every plant in a finite fault set $\{\Lambda_1,\dots,\Lambda_M\}$, including the healthy case.

For state feedback $u=Kx$ and a common quadratic Lyapunov function $V=x^\top Px$, stability for all members requires

$$(A+B\Lambda_iK)^\top P+P(A+B\Lambda_iK)\prec0,\qquad i=1,\dots,M$$

With the change of variables $X=P^{-1}$ and $Y=KX$ this becomes a set of linear matrix inequalities (LMIs):

$$AX+XA^\top+B\Lambda_iY+Y^\top\Lambda_iB^\top\prec0,\qquad X\succ0,\qquad K=YX^{-1}$$

The common Lyapunov function is conservative. A solution may fail to exist even if each plant is individually stabilizable.

| Strength | Limitation |
| --- | --- |
| No FDI, no switching, no detection delay | Covers only the faults in the design set |
| Simple to analyze and certify [Inference] | Permanent performance cost in healthy mode (higher gains, more noise amplification) |
| Naturally combined with hardware redundancy | May be infeasible when faults remove too much authority |

### Active Fault-Tolerant Control

#### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 350" width="780" height="350" font-family="Arial, Helvetica, sans-serif">
<text x="390" y="18" text-anchor="middle" font-size="14" font-weight="bold" fill="#222">Active Fault-Tolerant Control Architecture (svg_diagram)</text>
<text x="520" y="40" text-anchor="middle" font-size="10" fill="#c62828">faults: f_a actuator, f_c component, f_s sensor</text>
<line x1="470" y1="68" x2="470" y2="118" stroke="#c62828" stroke-width="1.5" marker-end="url(#ftcred)" />
<line x1="520" y1="68" x2="520" y2="118" stroke="#c62828" stroke-width="1.5" marker-end="url(#ftcred)" />
<line x1="570" y1="68" x2="570" y2="118" stroke="#c62828" stroke-width="1.5" marker-end="url(#ftcred)" />
<text x="470" y="62" text-anchor="middle" font-size="11" fill="#c62828">f_a</text>
<text x="520" y="62" text-anchor="middle" font-size="11" fill="#c62828">f_c</text>
<text x="570" y="62" text-anchor="middle" font-size="11" fill="#c62828">f_s</text>
<rect x="190" y="120" width="150" height="60" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="265" y="146" text-anchor="middle" font-size="12" fill="#222">Reconfigurable</text>
<text x="265" y="163" text-anchor="middle" font-size="12" fill="#222">controller</text>
<rect x="420" y="120" width="170" height="60" rx="6" fill="#fce4ec" stroke="#ad1457" />
<text x="505" y="146" text-anchor="middle" font-size="12" fill="#222">Plant</text>
<text x="505" y="163" text-anchor="middle" font-size="10" fill="#222">actuators, process, sensors</text>
<line x1="30" y1="150" x2="190" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#ftcarr)" />
<text x="38" y="142" font-size="12" fill="#222">r</text>
<line x1="340" y1="150" x2="420" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#ftcarr)" />
<text x="358" y="142" font-size="12" fill="#222">u</text>
<circle cx="380" cy="150" r="3" fill="#333" />
<line x1="590" y1="150" x2="750" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#ftcarr)" />
<circle cx="650" cy="150" r="3" fill="#333" />
<text x="738" y="142" font-size="12" fill="#222">y</text>
<polyline points="380,150 380,215 450,215 450,240" fill="none" stroke="#555" stroke-width="1.3" stroke-dasharray="4,3" marker-end="url(#ftcarr)" />
<polyline points="650,150 650,215 560,215 560,240" fill="none" stroke="#555" stroke-width="1.3" stroke-dasharray="4,3" marker-end="url(#ftcarr)" />
<rect x="420" y="240" width="170" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="505" y="258" text-anchor="middle" font-size="12" font-weight="bold" fill="#222">FDI</text>
<text x="505" y="273" text-anchor="middle" font-size="10" fill="#222">residual generation,</text>
<text x="505" y="287" text-anchor="middle" font-size="10" fill="#222">isolation, estimation</text>
<line x1="420" y1="268" x2="340" y2="268" stroke="#555" stroke-width="1.3" stroke-dasharray="4,3" marker-end="url(#ftcarr)" />
<text x="380" y="260" text-anchor="middle" font-size="9" fill="#222">fault estimate</text>
<rect x="190" y="240" width="150" height="56" rx="6" fill="#fff8e1" stroke="#b58900" />
<text x="265" y="264" text-anchor="middle" font-size="12" fill="#222">Reconfiguration</text>
<text x="265" y="281" text-anchor="middle" font-size="12" fill="#222">mechanism</text>
<line x1="265" y1="240" x2="265" y2="182" stroke="#333" stroke-width="1.5" marker-end="url(#ftcarr)" />
<text x="275" y="215" font-size="9" fill="#222">new gains or structure</text>
<rect x="20" y="240" width="120" height="56" rx="6" fill="#eeeeee" stroke="#555" />
<text x="80" y="258" text-anchor="middle" font-size="11" fill="#222">Supervisor</text>
<text x="80" y="273" text-anchor="middle" font-size="10" fill="#222">degrade or</text>
<text x="80" y="287" text-anchor="middle" font-size="10" fill="#222">safe stop</text>
<line x1="190" y1="268" x2="140" y2="268" stroke="#333" stroke-width="1.5" marker-end="url(#ftcarr)" />
<text x="165" y="260" text-anchor="middle" font-size="9" fill="#222">escalate</text>

<text x="390" y="330" text-anchor="middle" font-size="10" fill="#555">Dashed paths carry diagnostic information; solid paths carry control signals.</text>

</svg>

#### Supervisor Logic

```mermaid
flowchart TD
    N["Nominal operation"] -->|"residual above threshold, persistent"| S["Fault suspected"]
    S -->|"residual returns below threshold"| N
    S -->|"isolation and estimation confirm fault"| C["Fault confirmed"]
    C --> R{"Reconfiguration feasible?"}
    R -->|"yes, full performance"| F["Fault accommodated"]
    R -->|"yes, reduced performance"| D["Degraded operation"]
    R -->|"no"| X["Safe state or controlled stop"]
    F --> M["Maintenance request, restore after repair"]
    D --> M
    D -->|"further fault or margin exhausted"| X
    X --> M
```

Practical supervisor rules:

- Use hysteresis and debounce timers so the system does not chatter between modes.
- Latch confirmed faults until a human acknowledges them.
- Define a time limit in the "suspected" state. If diagnosis does not conclude, take a conservative action.
- Apply bumpless transfer when switching controllers, for example by initializing integrator states from the last applied command.

#### Controller Switching (Multiple-Model)

Design one controller per anticipated fault configuration offline. The diagnosis selects the matching one online. This is fast and simple. Stability under switching requires a common Lyapunov function or a sufficiently long dwell time between switches, and the method covers only the anticipated faults.

#### Control Allocation for Over-Actuated Systems

If the plant has more actuators than controlled degrees of freedom, a high-level controller commands a **virtual control** $v$ (a generalized force or torque), and an allocator distributes it over the actuators:

$$v=B\Lambda u$$

With the fault estimate $\hat\Lambda$ and a weighting matrix $W_u\succ0$ (penalizing use of preferred actuators less), the minimum-weighted-norm solution without limits is

$$u=W_u^{-1}M^\top\big(MW_u^{-1}M^\top\big)^{-1}v,\qquad M=B\hat\Lambda$$

This needs $M$ to have full row rank, meaning the surviving actuators still span the required virtual control directions. With actuator limits (which the fault modifies, for example a stuck actuator's bounds collapse to $\bar u_i$), the allocation is posed as a quadratic program:

$$\min_u\;\lVert W_v(M u-v)\rVert^2+\epsilon\,\lVert W_u(u-u_p)\rVert^2\quad\text{s.t.}\quad \underline u^{f}\le u\le\overline u^{f}$$

where $u_p$ is a preferred input. The strength of allocation is that the baseline controller is unchanged. Only the mapping from virtual to physical commands is updated.

#### Pseudo-Inverse Method

For state feedback $u=-Kx$ on a nominal plant, find $K_f$ for the faulty plant $(A_f,B_f)$ so that the faulty closed loop approximates the nominal one:

$$\min_{K_f}\lVert(A-BK)-(A_f-B_fK_f)\rVert_F\;\Rightarrow\;K_f=B_f^{\dagger}\big(A_f-A+BK\big)$$

where $B_f^{\dagger}$ is the Moore-Penrose pseudo-inverse. It is a one-line computation, but it does not guarantee closed-loop stability, so the result must be checked (for example via eigenvalues).

#### Virtual Actuator

A virtual actuator is a block inserted between the nominal controller and the faulty plant so that the controller still sees a plant behaving like the nominal one. Let $(A,B,C)$ be the nominal plant, $B_f$ the faulty input matrix, and $u_c$ the nominal controller output. Define

$$\dot x_\Delta=(A+B_fM)\,x_\Delta+(B_fN-B)\,u_c,\qquad u_f=Mx_\Delta+Nu_c,\qquad y_c=y-Cx_\Delta$$

Setting $x_c=x-x_\Delta$ and substituting the faulty plant $\dot x=Ax+B_fu_f$ gives

$$\dot x_c=Ax_c+Bu_c,\qquad y_c=Cx_c$$

so the controller operates on the nominal dynamics. The design choices are:

- $M$ so that $A+B_fM$ is Hurwitz (needs the unstable modes of $A$ to be controllable through $B_f$).
- $N$ so that $B_fN\approx B$, for example $N=B_f^{\dagger}B$.

The state $x_\Delta$ stays bounded because it is driven through a stable system. The nominal controller and its state estimator remain unchanged, which is attractive for certified baseline software.

#### Virtual Sensor

When a sensor fails, an observer driven by the remaining healthy sensors $y_f=C_fx$ reconstructs the missing measurement:

$$\dot{\hat x}=A\hat x+Bu+L_f\big(y_f-C_f\hat x\big),\qquad y_c=C\hat x$$

The nominal controller receives $y_c$ in place of the failed measurement. This requires $(A,C_f)$ to be detectable. Accuracy depends on model quality, so virtual sensors typically degrade in accuracy as the model error grows.

#### Adaptive Fault-Tolerant Control

Adaptive control can compensate unknown effectiveness changes without explicit isolation. For a single-input plant $\dot x=Ax+b\lambda u$ with unknown $\lambda\neq0$ of known sign, a reference model $\dot x_m=A_mx_m+b_mr$, and control $u=\hat\Theta^\top x+k_rr$, the tracking error $e=x-x_m$ obeys $\dot e=A_me+b\lambda\tilde\Theta^\top x$ (with the matching conditions satisfied). Choosing $P\succ0$ with $A_m^\top P+PA_m=-Q$ and the adaptation law

$$\dot{\hat\Theta}=-\Gamma\,x\,e^\top Pb\,\operatorname{sgn}(\lambda)$$

gives $\dot V\le0$ for $V=e^\top Pe+\lvert\lambda\rvert\tilde\Theta^\top\Gamma^{-1}\tilde\Theta$. Boundedness and error convergence follow. Limitations:

- Large transients can occur right after the fault.
- Parameter convergence needs persistent excitation.
- A stuck actuator does not fit a pure gain-change model.
- Saturation must be handled separately.

#### Integral Sliding Mode Compensation

For $\dot x=Ax+B(u+f)$ with a matched fault $f$ (acting through the input channels), split $u=u_0+u_1$, where $u_0$ is the nominal control. Define the sliding variable with $G=B^{\dagger}$ so that $GB=I$:

$$s=G\Big[x(t)-x(t_0)-\int_{t_0}^{t}\big(Ax+Bu_0\big)\,d\tau\Big],\qquad \dot s=u_1+f,\qquad u_1=-\rho\,\frac{s}{\lVert s\rVert}$$

Since $s(t_0)=0$, there is no reaching phase. If $\rho>\sup\lVert f\rVert$, then $s\equiv0$ and the equivalent control $u_{1,eq}=-f$ cancels the matched fault, leaving the nominal dynamics. Caveats: chattering (usually reduced with a boundary-layer saturation function), required actuator headroom of $\rho$ on top of $u_0$, and a bound on $f$ that must account for its dependence on $u$ in effectiveness-loss faults.

#### Fault-Tolerant Model Predictive Control

Model Predictive Control (MPC) repeatedly solves a finite-horizon optimal control problem using a model and applies the first input. Fault tolerance enters by updating the model and constraints from the diagnosis $\hat\theta$:

$$\min_{u_{0:N-1}}\sum_{k=0}^{N-1}\Big(\lVert x_k-x_k^{ref}\rVert_Q^2+\lVert u_k\rVert_R^2\Big)+\lVert x_N\rVert_P^2$$

subject to

$$x_{k+1}=A_{\hat\theta}x_k+B_{\hat\theta}u_k,\qquad u_k\in\mathcal U(\hat\theta),\qquad x_k\in\mathcal X$$

Here $\mathcal U(\hat\theta)$ encodes reduced limits, a stuck actuator ($u_i=\bar u_i$), or an outage. Practical points:

- **Feasibility after a fault.** At the switching instant the current state may lie outside the new feasible region. Use soft constraints on performance-related limits, keep safety constraints hard, and keep a backup safe controller.
- **Terminal ingredients** (terminal cost and set) must be recomputed for each fault configuration, or computed offline for a finite fault library.
- **Constraint tightening** for diagnosis uncertainty (tube or scenario approaches) trades performance for robustness to isolation errors.
- MPC is attractive because constraint handling and reallocation across redundant actuators come naturally.

### Sensor Fault Tolerance

| Technique | Description | Notes |
| --- | --- | --- |
| Range and rate checks | Reject values outside physical bounds or changing faster than physically possible | Cheap, catches gross faults |
| Frozen-signal check | Flag variance exactly zero over a window | Catches stuck-at, including stale network data |
| 2oo3 voting / median select | The middle value of three redundant sensors | Tolerates one arbitrary fault; hides the fault unless deviations are also monitored |
| Model-based cross-check | Compare each sensor with an observer prediction | Isolates drift and bias |
| Sensor masking with fusion | Exclude flagged sensors and average or filter the rest | Needs persistence logic to avoid flapping |
| Virtual sensor | Reconstruct the output from other measurements | Accuracy limited by model quality |

A frequent weakness is that median voting hides a developing fault, so redundancy is silently consumed. Always report the deviation of each channel from the voted value so maintenance is triggered before the second fault.

### Fault Tolerance in Networked CPS

Communication faults (packet loss, delay, node outage) are handled by modeling the health state as a random process. A **Markov jump linear system** is

$$x_{k+1}=A_{\theta_k}x_k,\qquad \Pr(\theta_{k+1}=j\mid\theta_k=i)=\pi_{ij}$$

where $\theta_k$ is the mode (for example link up or down, actuator healthy or lost) and $A_i$ the closed-loop matrix in mode $i$. Mean-square stability holds if there exist $P_i\succ0$ such that

$$A_i^\top\Big(\sum_j\pi_{ij}P_j\Big)A_i-P_i\prec0\qquad\text{for all }i$$

**Faults versus cyber attacks.** Faults are non-adversarial and typically random, whereas attacks are intentional and can be designed to evade residual detectors. Examples are replay attacks, covert attacks, and zero-dynamics attacks. Mitigations include physical watermarking (injecting a small known random signal and checking its response), diverse sensing, authenticated communication, and independent monitoring. Reconfiguration logic can itself become an attack target (forcing a plant into a degraded mode), so authenticate fault-handling commands and bound the actions a diagnosis result can trigger.

### Redundancy Architectures and Functional Safety

A **MooN** configuration means $M$ out of $N$ channels are needed to perform the function (the convention differs slightly between availability and safety-trip contexts, so check the definition used in the applicable standard). **Hardware fault tolerance (HFT)** is the number of faults the architecture can survive while still performing its function.

| Architecture | HFT | Behavior |
| --- | --- | --- |
| 1oo1 | 0 | Any dangerous fault defeats the function |
| 1oo2 | 1 | Either channel can trigger the action: strong on safety, more spurious trips |
| 2oo2 | 0 | Both must agree: avoids spurious trips, but one fault disables the function |
| 2oo3 (TMR) | 1 | Majority vote: tolerates one fault in both safety and availability |

For three independent identical channels with reliability $R$ and a perfect voter,

$$R_{2oo3}=3R^2-2R^3$$

For $R=0.9$ this gives $0.972$. The formula exceeds $R$ only when $R>0.5$. The voter, the common supply, and common-cause failures (shared software, shared environment, shared design flaw) can dominate real systems. **Diverse redundancy** (different hardware, algorithms, or suppliers) reduces common-cause risk. System availability is

$$A=\frac{\text{MTBF}}{\text{MTBF}+\text{MTTR}}$$

where MTBF is the mean time between failures and MTTR the mean time to repair.

**Relevant standards** (apply the edition and scope that matches the sector):

| Standard | Domain |
| --- | --- |
| IEC 61508 | Generic functional safety of electrical/electronic/programmable systems (SIL 1 to 4) |
| IEC 61511 | Process industry safety instrumented systems |
| ISO 13849-1, IEC 62061 | Machinery safety (performance levels, SIL) |
| ISO 26262 | Road vehicles (ASIL A to D) |
| DO-178C, DO-254, ARP4754A | Airborne software, hardware, and system development |

Adaptive and learning-based reconfiguration is difficult to certify, because its behavior depends on internal state. A common approach is to keep a simple, independently verifiable safety layer (monitor, limiter, safe-state logic) that does not depend on the adaptive part [Inference].

### Health Monitoring and Prognostics Link

Prognostics and Health Management (PHM) estimates the **remaining useful life (RUL)**:

$$\text{RUL}(t)=\inf\{\ell\ge0:\;h(t+\ell)\ge h_{fail}\}$$

where $h$ is a health indicator (wear, crack length, insulation degradation) and $h_{fail}$ its failure threshold. PHM-informed control reduces the load or changes the operating point to slow degradation until a maintenance window, trading performance against $\dot h=\phi(h,u,x)$. The idea is increasingly studied for drives, bearings, and batteries, but its closed-loop guarantees depend strongly on the validity of the degradation model [Inference].

### Industry 4.0 Deployment

| Layer | Typical Time Scale | FTC Role |
| --- | --- | --- |
| Field device and drive | microseconds to ms | Local protection, current limits, plausibility checks, safe torque off |
| PLC / controller | ms to 100 ms | Voting, parity residuals, switching, allocation, reconfiguration |
| Edge computer | 10 ms to seconds | Observer banks, Kalman filter tests, fault-tolerant MPC, event correlation |
| Plant / cloud | seconds and above | Data-driven diagnosis, fleet analytics, model refits, spare-parts planning |

Time scales are order-of-magnitude guidance and depend on hardware and network configuration.

**Practical patterns**

- Keep the **fast safety reaction local** and deterministic. The edge and cloud layers supply diagnosis detail and long-term trends but are not in the critical path of the safety function.
- Publish diagnostic events with timestamps, severity, and confidence through standard interfaces such as OPC UA Alarms and Conditions, and apply alarm-management practice (for example ISA-18.2) to avoid alarm floods.
- Use the **digital twin** for fault injection: simulate sensor, actuator, and network faults, then replay them in hardware-in-the-loop (HIL) tests. Maintain a fault-injection test matrix (fault type × severity × operating point × timing).
- Version-control and sign diagnosis parameters and reconfiguration tables. They are safety-relevant configuration.
- Log the pre-fault window, residual traces, and decisions for later forensic analysis and model improvement.
- Separate the monitor from the monitored function (independent execution path) to avoid a single point of failure.

### Industrial Application Examples

| Domain | Typical Fault | FTC Measure |
| --- | --- | --- |
| Process plant, temperature or pressure loops | Transmitter drift or freeze | 2oo3 transmitters, model-based cross-check, virtual sensor |
| Control valves | Stiction, stuck valve | Valve-position diagnostics, bypass or parallel valve reallocation |
| Electric drives | Open phase, inverter switch fault | Multi-phase machines with reconfigured current references, fault-tolerant inverter topology |
| Wind turbines | Pitch actuator or sensor faults | Observer-based diagnosis, reconfigured pitch control, derating |
| Industrial robots, AGVs | Joint or wheel degradation | Dynamics-based residuals, reduced speed and acceleration limits, redistribution of effort |
| Aircraft and UAVs | Control-surface or rotor loss | Control allocation, adaptive laws, fault-tolerant MPC |
| Building HVAC | Sensor bias, damper stuck | Residual-based detection, setpoint relaxation |
| Additive manufacturing | Heater or sensor fault | Redundant sensing, thermal model-based cross-check, pause-and-retry logic |

### Worked Example 1: Sensor Fault Tolerance with Voting, Residuals, and a Model-Based Observer

A first-order thermal process (time constant 50 s, 1 s sampling) is controlled by a PI regulator. Three redundant temperature sensors are installed. At step 300, sensor 2 starts to drift at a rate of 0.002 per step, up to a bias of 0.5. The "naive" loop is wired to sensor 2 alone. The FTC loop computes a residual for every sensor against a model prediction, latches a fault after five consecutive threshold violations, and fuses the remaining sensors (median while all three are healthy, mean afterwards) through an observer with correction gain 0.3.

**Example**

```python
import numpy as np

# ---------------- Plant and scenario ----------------
Ts, tau = 1.0, 50.0
a = np.exp(-Ts / tau)
b = 1.0 - a                      # unit DC gain
r_set = 1.0                      # setpoint (normalized)
N_STEPS, K_FAULT = 800, 300
DRIFT, BIAS_MAX = 0.002, 0.5     # drift per step on sensor 2, and its limit
SIGMA = 0.01                     # sensor noise standard deviation

# ---------------- Controller and FDI tuning ----------------
Kp, Ki = 2.0, 0.05
U_MIN, U_MAX = 0.0, 5.0
L_OBS = 0.3                      # observer correction gain
THR, PERSIST = 0.06, 5           # residual threshold and persistence (samples)

def run(mode, seed=7):
    rng = np.random.default_rng(seed)
    x, x_pred, integ = 0.0, 0.0, 0.0
    flags = np.zeros(3, dtype=bool)
    counters = np.zeros(3, dtype=int)
    first_flag = None
    err = []
    for k in range(N_STEPS):
        bias = np.zeros(3)
        if k >= K_FAULT:
            bias[1] = min(DRIFT * (k - K_FAULT), BIAS_MAX)
        y = x + bias + SIGMA * rng.standard_normal(3)

        if mode == "naive":
            x_est = y[1]                          # loop wired to the drifting sensor 2
        else:
            res = y - x_pred                      # residuals against the model prediction
            for i in range(3):
                if flags[i]:
                    continue
                counters[i] = counters[i] + 1 if abs(res[i]) > THR else 0
                if counters[i] >= PERSIST:
                    flags[i] = True
                    if first_flag is None:
                        first_flag = (k, i + 1)
            valid = ~flags
            if valid.all():
                y_val = np.median(y)              # 2oo3 style mid-value select
            elif valid.any():
                y_val = y[valid].mean()           # fuse the unflagged sensors
            else:
                y_val = None                      # no sensor left: model only
            x_est = x_pred if y_val is None else x_pred + L_OBS * (y_val - x_pred)

        e = r_set - x_est
        integ_new = integ + e * Ts
        u_raw = Kp * e + Ki * integ_new
        u = float(np.clip(u_raw, U_MIN, U_MAX))
        if u == u_raw:                            # conditional integration (anti-windup)
            integ = integ_new

        err.append(r_set - x)                     # true tracking error (not measured)
        x = a * x + b * u
        x_pred = a * x_est + b * u                # model prediction for the next step

    post = np.array(err)[K_FAULT:]
    return dict(rms=float(np.sqrt(np.mean(post**2))),
                peak=float(np.max(np.abs(post))),
                flags=flags.astype(int).tolist(),
                first_flag=first_flag)

for mode in ("naive", "ftc"):
    out = run(mode)
    print(f"{mode:6s} post-fault true error: RMS = {out['rms']:.3f}, peak = {out['peak']:.3f}, "
          f"flags = {out['flags']}, first flag (step, sensor) = {out['first_flag']}")
```

**Output**

The script prints one line per mode. Exact numbers depend on the noise seed and library versions, but the expected qualitative behavior is:

- **Naive loop:** no sensor is ever flagged. The PI controller regulates the *measured* value to the setpoint, so the true temperature error grows to roughly the bias value (peak near 0.5) and the post-fault RMS error is on the order of 0.4.
- **FTC loop:** sensor 2 is flagged roughly 30 to 40 steps after onset (the drift must first exceed the threshold, then persist for five samples). Even before the flag, the median keeps the control signal insensitive to the single faulty channel. The true error RMS stays at or below the order of the sensor noise level (about 0.01 or less).

**Design notes**

- Median selection alone already protects against one faulty sensor. The residual logic provides **isolation**, so that the degraded redundancy is reported (flag and maintenance request) and the system fuses only healthy channels afterwards.
- If a second sensor fails after the first is masked, voting among two channels cannot decide which is wrong. The model-based residual (observer prediction) is then the tie-breaker, and the system should lower its confidence and possibly move to a degraded or safe mode.
- The threshold (0.06, about 6 times the noise standard deviation) and persistence (5) set the false-alarm versus detection-delay trade-off. Tune them on healthy plant data, because real residuals are correlated and are not exactly Gaussian.

### Worked Example 2: Passive Robust, Nominal, and Active Reconfigured Control with Redundant Actuators

An unstable second-order plant (open-loop poles at $+2$ and $-2$) is driven by two redundant actuators acting on the same input channel:

$$A=\begin{bmatrix}0&1\\4&0\end{bmatrix},\qquad B=\begin{bmatrix}0&0\\1&1\end{bmatrix}$$

The controller computes a generalized force $F=-g^\top x$ and splits it over the actuators with weights $w$ (so $u_i=w_iF$). The delivered input is $B\Lambda u$. Three designs are compared:

- **Nominal:** gains $g=[6,3]$ (poles at $-1,-2$ when healthy), equal split $w=[0.5,0.5]$.
- **Passive robust:** gains $g=[20,10]$, equal split, chosen so the loop is stable even with half the actuator authority.
- **Active:** nominal gains, with the pseudo-inverse allocation $w=\hat\lambda/(\hat\lambda^\top\hat\lambda)$ using the diagnosed effectiveness $\hat\lambda$. The last scenario deliberately uses a **wrong isolation**.

**Example**

```python
import numpy as np

A = np.array([[0.0, 1.0],
              [4.0, 0.0]])            # unstable: open-loop poles at +2 and -2
B = np.array([[0.0, 0.0],
              [1.0, 1.0]])            # two redundant actuators on the same channel

def allocation(lam_hat):
    """Minimum-norm split of the generalized force over the two actuators."""
    lam_hat = np.asarray(lam_hat, dtype=float)
    den = float(lam_hat @ lam_hat)
    return lam_hat / den if den > 1e-12 else np.zeros(2)

def closed_loop(g, lam, w):
    """F = -g.x ; u_i = w_i * F ; delivered input = B diag(lam) u."""
    return A - B @ np.diag(lam) @ np.outer(w, np.asarray(g, dtype=float))

def fmt(M):
    p = np.sort(np.linalg.eigvals(M).real)      # all poles are real in this example
    tag = "stable  " if p.max() < 0 else "UNSTABLE"
    return f"{tag} [{p[0]:+.2f} {p[1]:+.2f}]"

G_NOM = [6.0, 3.0]        # poles at -1, -2 when both actuators are healthy
G_PAS = [20.0, 10.0]      # robust gains: poles at -2, -3 with half the authority
W_EQ = np.array([0.5, 0.5])

# (name, true effectiveness, diagnosed effectiveness)
scenarios = [
    ("healthy",                    [1.0, 1.0], [1.0, 1.0]),
    ("actuator 1 lost",            [0.0, 1.0], [0.0, 1.0]),
    ("actuator 1 at 50 percent",   [0.5, 1.0], [0.5, 1.0]),
    ("actuator 2 lost",            [1.0, 0.0], [1.0, 0.0]),
    ("actuator 1 lost, diagnosed as actuator 2", [0.0, 1.0], [1.0, 0.0]),
]

print(f"{'scenario':44s} {'nominal':26s} {'passive':26s} {'active (allocation)':26s}")
for name, lam, lam_hat in scenarios:
    lam = np.array(lam)
    row = [fmt(closed_loop(G_NOM, lam, W_EQ)),
           fmt(closed_loop(G_PAS, lam, W_EQ)),
           fmt(closed_loop(G_NOM, lam, allocation(lam_hat)))]
    print(f"{name:44s} {row[0]:26s} {row[1]:26s} {row[2]:26s}")

def demand(g, w):
    """Bound on one actuator's command per unit state magnitude."""
    return float(np.max(np.abs(w)) * np.sum(np.abs(g)))

base = demand(G_NOM, W_EQ)
print("\nPeak per-actuator command gain relative to the healthy nominal design:")
print(f"  passive robust design             : {demand(G_PAS, W_EQ) / base:.2f}x")
for name, lam, lam_hat in scenarios[1:4]:
    print(f"  active, {name:26s}: {demand(G_NOM, allocation(lam_hat)) / base:.2f}x")
```

**Output**

Because the closed-loop matrices are small, the pole values can be derived by hand and the printed table should match them:

| Scenario | Nominal | Passive robust | Active (allocation) |
| --- | --- | --- | --- |
| healthy | stable, poles -2.00, -1.00 | stable, poles -8.00, -2.00 | stable, poles -2.00, -1.00 |
| actuator 1 lost | UNSTABLE, poles -2.00, +0.50 | stable, poles -3.00, -2.00 | stable, poles -2.00, -1.00 |
| actuator 1 at 50 percent | stable, poles -2.00, -0.25 | stable, poles -5.50, -2.00 | stable, poles -2.00, -1.00 |
| actuator 2 lost | UNSTABLE, poles -2.00, +0.50 | stable, poles -3.00, -2.00 | stable, poles -2.00, -1.00 |
| actuator 1 lost, diagnosed as actuator 2 | UNSTABLE, poles -2.00, +0.50 | stable, poles -3.00, -2.00 | UNSTABLE, poles -2.00, +2.00 |

The command-demand lines should read approximately 3.33x for the passive design, and 2.00x, 1.60x, 2.00x for the three active cases.

**Design notes**

- The nominal design fails as soon as half of the authority is lost, because the unstable pole at $+2$ needs a minimum effective gain ($\eta g_1>4$ with $\eta=(\lambda_1+\lambda_2)/2$).
- The passive design survives every listed fault, but its healthy-mode poles move to $-8$ and the command gain is 3.3 times larger. That means more noise amplification and more actuator wear all the time.
- The active design restores the nominal poles in every correctly diagnosed case, but the surviving actuator must supply up to twice its normal command. In a real system this must be checked against saturation and rate limits, typically through the constrained allocation QP.
- The last row shows the danger of wrong isolation. The allocator commands the dead actuator and silences the healthy one, which removes all control authority. Pair FDI with a confirmation step (a short, bounded test pulse or an actuator-level health signal) before irreversible reconfiguration, and keep a fallback.

### Evaluation Metrics

| Metric | Meaning |
| --- | --- |
| Detection delay $T_d$ | Time from fault onset to alarm |
| Isolation delay and accuracy | Time to correct isolation and fraction of correct classifications |
| False alarm rate | Alarms per unit time without a fault |
| Missed detection probability | Fraction of faults not detected within a deadline |
| Minimum detectable fault | Smallest fault size detected with given reliability |
| Recovery time | Time until performance returns within a tolerance band |
| Performance degradation index | Ratio of post-fault to nominal IAE, settling time, or throughput |
| Stability margins after reconfiguration | Gain, phase, and disk margins of the reconfigured loop |
| Constraint violations and saturation time | Safety and actuator headroom indicators |
| Availability and MTTR | Share of operating time and repair duration |
| Residual margin to the unrecoverable region | How close the state came to the limit of recoverability |

### Common Pitfalls

- **Overlooking fault masking by feedback.** High gain or integral action can keep the output near the setpoint and hide an incipient actuator or plant fault. Include the control effort in the residual logic, and monitor the actuator-level signals.
- **Wrong isolation.** Reconfiguring around the wrong component can remove all authority (see the worked example). Add confirmation tests and bounded reactions.
- **Ignoring identifiability.** Redundant actuators receiving identical commands cannot be told apart without extra information.
- **Ignoring saturation after redistribution.** The remaining actuators carry more load and may saturate or overheat.
- **No switching analysis.** Controller switching can destabilize even if each controller is stable. Use dwell time, common Lyapunov functions, and bumpless transfer.
- **Thresholds tuned on simulated noise only.** Real residuals include model error, quantization, and non-Gaussian effects.
- **Treating unrecoverable faults as recoverable.** Check controllability and the null-controllable region with actual actuator limits.
- **Single point of failure in the voter, the diagnosis task, or the power supply.**
- **Common-cause failures** in nominally redundant channels (identical software, shared environment).
- **Confusing attacks with faults.** An adversary can craft signals that keep residuals small.
- **No test of the fault path itself.** FDI and reconfiguration code is rarely exercised in normal operation, so schedule fault-injection tests and proof tests.
- **Data-driven classifiers without drift handling.** Operating conditions shift, and a classifier trained on old data can silently lose accuracy.

### Recommended Design Workflow

1. Perform a hazard analysis and Failure Mode and Effects Analysis (FMEA). Rank failure modes by severity ($S$), occurrence ($O$), and detectability ($D$), for example with the risk priority number $\mathrm{RPN}=S\times O\times D$.
2. Define the required behavior per fault class: fail-operational, degraded, or fail-safe, with time limits.
3. Perform reconfigurability analysis for each fault (controllability, observability, authority, saturation limits).
4. Decide the redundancy architecture (hardware voting, standby, diverse channels) for the critical signals.
5. Design the diagnosis with a delay budget derived from the plant's divergence rate and actuator authority, and tune thresholds and persistence on healthy data.
6. Choose the reconfiguration strategy (switching, allocation, virtual actuator/sensor, adaptive, MPC), and define the supervisor with hysteresis, latching, and a safe state.
7. Verify with simulation and the digital twin, including multi-fault, wrong-diagnosis, and delayed-diagnosis cases, and then with HIL fault injection.
8. Commission in a monitored mode (diagnosis running, reconfiguration advisory only), then enable the actions in stages.
9. Operate with logging, drift monitoring, scheduled proof tests, and a controlled process for updating parameters.

**Conclusion**

Fault-Tolerant Control combines diagnosis, reconfiguration, and supervision so that a CPS can keep operating safely when components degrade. Passive designs are simple and immediate but conservative. Active designs recover nominal behavior, at the price of depending on the correctness and speed of the diagnosis. The most dependable industrial solutions layer both: hardware redundancy and a simple certified safety function at the bottom, model-based diagnosis and reconfiguration above it, and data-driven analytics for long-term health management. In every case the limits are set by physics (what remains controllable after the fault), timing (how fast the diagnosis can be trusted), and verification (how thoroughly the fault paths have been tested).

**Related Topics**

- Model-based and data-driven fault diagnosis (observers, parity space, PCA, deep learning)
- Robust control and $H_\infty$ synthesis
- Model Predictive Control and constraint handling
- Control allocation and over-actuated system design
- Adaptive control and sliding mode control
- Markov jump systems and networked control
- Functional safety (IEC 61508, ISO 13849) and safety instrumented systems
- Reliability engineering: fault trees, FMEA, common-cause analysis
- Prognostics and Health Management, remaining useful life estimation
- Resilient control and cyber-attack detection in CPS
- Digital twins and fault-injection testing

**Next Steps**

- Extend the sensor example with a second fault and compare voting, observer-based tie-breaking, and a Kalman filter innovation test with CUSUM.
- Add actuator saturation and a quadratic-program allocator to the actuator example, and measure the largest recoverable initial deviation versus diagnosis delay.
- Implement a virtual actuator for a multi-state plant where $B_fN\neq B$, and verify numerically that the controller-side state follows the nominal dynamics.
- Formulate the passive FTC LMI with a convex optimization toolbox and compare its gains with the active design.
- Build a fault-injection test matrix for a simulated plant and run it against the supervisor logic in a digital twin.