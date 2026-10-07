## Feedback Linearization


### Overview

**Feedback linearization** is a nonlinear control technique that uses a change of coordinates and a state-feedback law to *algebraically cancel* the nonlinearities of a system, so that the closed-loop dynamics from a new (virtual) input to the (transformed) states or outputs are exactly linear. Linear design tools (pole placement, LQR, PID) can then be applied to the resulting linear system.

For Autonomous Mobile Robots (AMRs), feedback linearization is important because the standard kinematic models are nonholonomic and nonlinear (the unicycle, bicycle, and tricycle models). The technique gives a systematic route to trajectory tracking with explicit, tunable error dynamics such as $\dot{e} = -Ke$ or $\ddot{e} + k_d\dot{e} + k_p e = 0$.

**Key Points**

- The nonlinearity is cancelled by the control law, not approximated (unlike Jacobian linearization about an operating point).
- Two main flavors: **input-state** (full-state) linearization and **input-output** linearization; nonholonomic AMRs use input-output and dynamic extensions because pure static full-state linearization is not possible for them.
- The method requires an accurate model and full state measurement; it is sensitive to model error and does not by itself handle input constraints.

### Mathematical Foundations

#### Control-affine systems

Most mechanical systems, including AMRs, can be written in **control-affine form**:

$$\dot{\mathbf{x}} = f(\mathbf{x}) + \sum_{i=1}^{m} g_i(\mathbf{x})\,u_i, \qquad \mathbf{y} = h(\mathbf{x})$$

with state $\mathbf{x}\in\mathbb{R}^n$, input $\mathbf{u}\in\mathbb{R}^m$, output $\mathbf{y}\in\mathbb{R}^p$, and smooth vector fields $f, g_i$.

#### Lie derivatives

The **Lie derivative** of a scalar function $h$ along a vector field $f$ is:

$$L_f h(\mathbf{x}) = \frac{\partial h}{\partial \mathbf{x}}\,f(\mathbf{x})$$

Repeated derivatives: $L_f^k h = L_f(L_f^{k-1}h)$. The **Lie bracket** of two vector fields is:

$$[f,g] = \frac{\partial g}{\partial \mathbf{x}}f - \frac{\partial f}{\partial \mathbf{x}}g = \text{ad}_f g$$

with iterated brackets $\text{ad}_f^k g = [f,\text{ad}_f^{k-1}g]$.

#### Relative degree

For a single-input single-output (SISO) system, the **relative degree** $\rho$ is the smallest integer such that the input appears explicitly in the $\rho$-th time derivative of the output:

$$L_g L_f^{k}h(\mathbf{x}) = 0 \;\; \text{for } k=0,\dots,\rho-2, \qquad L_g L_f^{\rho-1}h(\mathbf{x}) \neq 0$$

Differentiating the output $\rho$ times gives:

$$y^{(\rho)} = L_f^{\rho}h(\mathbf{x}) + L_gL_f^{\rho-1}h(\mathbf{x})\,u$$

Choosing the control:

$$u = \frac{1}{L_gL_f^{\rho-1}h(\mathbf{x})}\left(-L_f^{\rho}h(\mathbf{x}) + v\right)$$

yields the linear chain of integrators $y^{(\rho)} = v$.

For **multi-input multi-output (MIMO)** square systems ($m=p$) with vector relative degree $(\rho_1,\dots,\rho_m)$:

$$\begin{bmatrix} y_1^{(\rho_1)} \\ \vdots \\ y_m^{(\rho_m)} \end{bmatrix} = \underbrace{\begin{bmatrix} L_f^{\rho_1}h_1 \\ \vdots \\ L_f^{\rho_m}h_m \end{bmatrix}}_{\mathbf{b}(\mathbf{x})} + \underbrace{\begin{bmatrix} L_{g_1}L_f^{\rho_1-1}h_1 & \cdots & L_{g_m}L_f^{\rho_1-1}h_1 \\ \vdots & & \vdots \\ L_{g_1}L_f^{\rho_m-1}h_m & \cdots & L_{g_m}L_f^{\rho_m-1}h_m \end{bmatrix}}_{\mathbf{A}(\mathbf{x})}\mathbf{u}$$

The matrix $\mathbf{A}(\mathbf{x})$ is called the **decoupling matrix**. If it is nonsingular, the control:

$$\mathbf{u} = \mathbf{A}^{-1}(\mathbf{x})\left(\mathbf{v} - \mathbf{b}(\mathbf{x})\right)$$

produces the decoupled linear system $y_i^{(\rho_i)} = v_i$.

#### Input-state (full-state) linearization conditions

A system $\dot{\mathbf{x}}=f(\mathbf{x})+g(\mathbf{x})u$ is exactly linearizable by static state feedback and coordinate change if and only if (in a neighborhood of a point):

1. The distribution $\mathcal{G}=\text{span}\{g,\text{ad}_fg,\dots,\text{ad}_f^{n-1}g\}$ has rank $n$ (**strong accessibility**).
2. The distribution $\mathcal{G}_{n-2}=\text{span}\{g,\text{ad}_fg,\dots,\text{ad}_f^{n-2}g\}$ is **involutive** (closed under Lie brackets).

#### Zero dynamics and internal dynamics

If $\rho<n$, input-output linearization renders only $\rho$ states linear. The remaining $n-\rho$ states evolve as **internal dynamics** $\dot{\boldsymbol{\eta}}=\mathbf{q}(\boldsymbol{\eta},\boldsymbol{\xi})$. Setting the output and its derivatives to zero defines the **zero dynamics**:

$$\dot{\boldsymbol{\eta}}=\mathbf{q}(\boldsymbol{\eta},\mathbf{0})$$

The system is **minimum phase** if the zero dynamics are asymptotically stable. Input-output linearization only guarantees bounded tracking if the internal dynamics are bounded, so verifying the zero dynamics is a required step.

### Design Procedure

```mermaid
flowchart TD
    A[Write model in control-affine form] --> B[Choose output y = h of x]
    B --> C[Differentiate y until input appears - find relative degree]
    C --> D{Total relative degree = n?}
    D -->|Yes| E[Full-state linearization: no internal dynamics]
    D -->|No| F[Analyze zero / internal dynamics for stability]
    F -->|Unstable| G[Change output or use dynamic extension]
    F -->|Stable| H[Proceed]
    G --> B
    E --> I[Compute decoupling matrix A and drift b]
    H --> I
    I --> J{A invertible on operating domain?}
    J -->|No| K[Handle singularities: switching / regularization / redesign]
    J -->|Yes| L["Apply u = A^-1 (v - b)"]
    L --> M["Design linear outer loop for v (pole placement / LQR / PID)"]
    M --> N[Validate with noise, delay, saturation, model error]
```

### The Nonholonomic Challenge

The **unicycle** kinematic model:

$$\dot{x}=v\cos\theta,\qquad \dot{y}=v\sin\theta,\qquad \dot{\theta}=\omega$$

is control-affine with $f=\mathbf{0}$, $g_1=[\cos\theta,\sin\theta,0]^T$, and $g_2=[0,0,1]^T$. Three facts constrain the design:

1. **Brockett's necessary condition** shows that no smooth, time-invariant static state feedback can asymptotically stabilize the unicycle to a *point*. Full-state static feedback linearization to the origin is therefore impossible (the system has more states, $n=3$, than inputs, $m=2$, and violates the condition).
2. Choosing outputs that are the robot's **center** $(x,y)$ makes the decoupling matrix singular, since the input $\omega$ does not appear in $\ddot{x}$ or $\ddot{y}$ through $\dot{x},\dot{y}$ alone (the $v$ input appears, but $\omega$ enters only after a further derivative).
3. Therefore, AMRs use either an **offset output point** (shifting the controlled point away from the axle center) or **dynamic extension** (adding a velocity state).

### Method 1: Input-Output Linearization with an Offset Point

Select as output a point $\mathbf{p}$ located at a distance $d>0$ ahead of the axle center along the heading (or offset by any fixed nonzero distance):

$$\mathbf{y}=\mathbf{p}=\begin{bmatrix}x+d\cos\theta\\ y+d\sin\theta\end{bmatrix}$$

Differentiating once:

$$\dot{\mathbf{p}}=\underbrace{\begin{bmatrix}\cos\theta & -d\sin\theta\\ \sin\theta & d\cos\theta\end{bmatrix}}_{\mathbf{A}(\theta)}\begin{bmatrix}v\\ \omega\end{bmatrix}$$

Both inputs appear after one derivative, so the vector relative degree is $(1,1)$, with total relative degree $2 < n=3$. The determinant is $\det\mathbf{A}=d\ne0$, so the decoupling matrix is invertible everywhere.

Setting $\dot{\mathbf{p}}=\mathbf{w}$ (virtual control) and inverting:

$$\begin{bmatrix}v\\ \omega\end{bmatrix}=\begin{bmatrix}\cos\theta & \sin\theta\\ -\dfrac{\sin\theta}{d} & \dfrac{\cos\theta}{d}\end{bmatrix}\mathbf{w}$$

**Trajectory tracking law.** For a reference $\mathbf{p}_r(t)$ with velocity $\dot{\mathbf{p}}_r(t)$:

$$\mathbf{w}=\dot{\mathbf{p}}_r+K\,(\mathbf{p}_r-\mathbf{p}),\qquad K=\text{diag}(k_1,k_2)\succ0$$

Then $\dot{\mathbf{e}}_p=-K\mathbf{e}_p$ with $\mathbf{e}_p=\mathbf{p}_r-\mathbf{p}$, giving exponential convergence with time constants $1/k_i$.

#### Internal (zero) dynamics

The unobserved coordinate is the heading. With $\mathbf{p}$ held on a trajectory of velocity $\mathbf{w}$, the heading evolves as:

$$\dot{\theta}=\omega=\frac{1}{d}\left(-w_1\sin\theta+w_2\cos\theta\right)$$

Let $\|\mathbf{w}\|$ and the direction of $\mathbf{w}$ be $\phi_w=\text{atan2}(w_2,w_1)$. Then $\dot\theta=\dfrac{\|\mathbf{w}\|}{d}\sin(\phi_w-\theta)$. For $\|\mathbf{w}\|>0$ moving forward, $\theta=\phi_w$ is a stable equilibrium (the robot aligns with the direction of travel of the point), so the internal dynamics are stable for forward motion. For a reference with $v_r<0$ (reversing) the sign of the effective gain flips: the heading equilibrium becomes unstable, so this scheme is intended for forward motion or a rear-offset point.

**Key Points**

- The invertibility of $\mathbf{A}$ holds for any $d\neq0$, so there are no singularities at $v=0$, unlike dynamic feedback linearization.
- The tracked point is $\mathbf{p}$, not the axle center; the axle center's tracking error is at most on the order of $d$ (it equals zero only if the robot's heading aligns with the reference heading at the tracking point).
- Noise in $\theta$ and $\mathbf{p}$ is amplified into $\omega$ by the $1/d$ factor.
- A small $d$ (e.g., 0.05–0.2 m, compared with the robot size) reduces the offset error but increases noise sensitivity [Inference: typical ranges; tune per platform].

**Example** (Python, differential-drive tracking simulation):

```python
import numpy as np

def wrap(a):
    return np.arctan2(np.sin(a), np.cos(a))

def io_linearization_control(q, p_ref, dp_ref, d=0.15, k=(2.0, 2.0),
                             v_lim=1.0, w_lim=1.5):
    x, y, th = q
    p = np.array([x + d*np.cos(th), y + d*np.sin(th)])

    # Virtual control: feedforward + proportional error feedback
    w_virt = dp_ref + np.array(k) * (p_ref - p)

    # Inverse of the decoupling matrix
    Ainv = np.array([[ np.cos(th),      np.sin(th)],
                     [-np.sin(th)/d,    np.cos(th)/d]])
    v, w = Ainv @ w_virt
    return np.clip(v, -v_lim, v_lim), np.clip(w, -w_lim, w_lim)

def simulate(T=30.0, dt=0.02, R=2.0, vr=0.5, d=0.15):
    wr = vr / R
    q = np.array([0.5, -0.8, 0.5])
    log = []
    for i in range(int(T/dt)):
        t = i*dt
        # Reference point trajectory: circle traced by the offset point
        p_ref  = np.array([R*np.sin(wr*t) + d*np.cos(wr*t),
                           R*(1-np.cos(wr*t)) + d*np.sin(wr*t)])
        dp_ref = np.array([R*wr*np.cos(wr*t) - d*wr*np.sin(wr*t),
                           R*wr*np.sin(wr*t) + d*wr*np.cos(wr*t)])
        v, w = io_linearization_control(q, p_ref, dp_ref, d)
        q = q + dt*np.array([v*np.cos(q[2]), v*np.sin(q[2]), w])
        q[2] = wrap(q[2])
        p = np.array([q[0] + d*np.cos(q[2]), q[1] + d*np.sin(q[2])])
        log.append((t, *q, *(p_ref - p)))
    return np.array(log)

log = simulate()
print("Final offset-point error [m]:", np.abs(log[-1, 4:6]))
```

**Output** (representative; exact values depend on gains, step size, and initial conditions):

```plaintext
Final offset-point error [m]: [~0.000 ~0.000]
```

### Method 2: Dynamic Feedback Linearization

To track the true center $(x,y)$ (no offset), **dynamically extend** the system by treating the linear velocity as a state $v$ with acceleration $a$ as the new input (a *compensator* or *prolongation*):

$$\dot{x}=v\cos\theta,\quad \dot{y}=v\sin\theta,\quad \dot{\theta}=\omega,\quad \dot{v}=a$$

With outputs $\mathbf{y}=[x,y]^T$, differentiate twice:

$$\begin{bmatrix}\ddot{x}\\ \ddot{y}\end{bmatrix}=\underbrace{\begin{bmatrix}\cos\theta & -v\sin\theta\\ \sin\theta & v\cos\theta\end{bmatrix}}_{\mathbf{A}_d(\theta,v)}\begin{bmatrix}a\\ \omega\end{bmatrix}$$

The determinant is $\det\mathbf{A}_d=v$: the decoupling matrix is singular at $v=0$. The extended system has state dimension $n=4$ and total relative degree $2+2=4=n$, so it is **fully linearizable** (no internal dynamics) away from $v=0$. The linear system is two decoupled double integrators:

$$\ddot{x}=u_x,\qquad \ddot{y}=u_y$$

with the tracking law:

$$u_x=\ddot{x}_r+k_{d1}(\dot{x}_r-\dot{x})+k_{p1}(x_r-x),\qquad
u_y=\ddot{y}_r+k_{d2}(\dot{y}_r-\dot{y})+k_{p2}(y_r-y)$$

and the physical inputs recovered by:

$$\begin{bmatrix}a\\ \omega\end{bmatrix}=\begin{bmatrix}\cos\theta&\sin\theta\\ -\dfrac{\sin\theta}{v}&\dfrac{\cos\theta}{v}\end{bmatrix}\begin{bmatrix}u_x\\ u_y\end{bmatrix},\qquad v\leftarrow\int a\,dt$$

Choosing $k_{p}=\omega_n^2$ and $k_d=2\zeta\omega_n$ places the error poles at the roots of $s^2+2\zeta\omega_ns+\omega_n^2$.

**Key Points**

- Eliminates the offset-point error, providing exact center tracking and exact tracking of the full pose when combined with the reference's heading (heading is recovered as the direction of $(\dot{x},\dot{y})$).
- The **singularity at $v=0$** makes it unsuitable for start/stop maneuvers unless combined with special handling (see below).
- The state $v$ is the integral of the commanded acceleration, so it must be *initialized* consistently (typically from measured speed) and can drift; a common safeguard is to bound $|v|\ge v_{min}$ or re-anchor it to odometry.
- The heading must satisfy the velocity direction condition: $\theta$ is determined by $\arctan(\dot y/\dot x)$ in the linearized system, so the reference must be a curve with well-defined tangent (nonzero speed).

#### Handling the $v=0$ singularity

| Approach | Description | Trade-off |
| --- | --- | --- |
| Minimum reference speed | Design the trajectory to never stop; enforce $v_r\ge v_{min}>0$ | Simple; restricts maneuvers |
| Mode switching | Use dynamic linearization while moving, switch to point-stabilization controller near stops | Requires a well-designed switching/hysteresis logic |
| Regularized inverse | Replace $1/v$ with $v/(v^2+\epsilon^2)$ | Smooth; degrades exact cancellation near zero speed |
| Offset-point fallback | Blend into offset-point linearization at low speed | More parameters; smooth handoff needed |

### Method 3: Chained Form and Flat Outputs

#### Differential flatness

A system is **differentially flat** if there exist flat outputs $\mathbf{z}$ such that all states and inputs can be expressed as functions of $\mathbf{z}$ and a finite number of its derivatives. The unicycle is flat with flat outputs $\mathbf{z}=[x,y]^T$:

$$\theta=\text{atan2}(\dot{y},\dot{x}),\qquad v=\pm\sqrt{\dot{x}^2+\dot{y}^2},\qquad \omega=\frac{\dot{x}\ddot{y}-\dot{y}\ddot{x}}{\dot{x}^2+\dot{y}^2}$$

Flatness gives two capabilities:

1. **Feedforward trajectory generation**: plan a smooth curve $(x_r(t),y_r(t))$ (e.g., polynomial or B-spline), then compute $(\theta_r, v_r, \omega_r)$ analytically. Feasibility is automatic given the smoothness and the speed floor $\dot{x}^2+\dot{y}^2>0$.
2. **Exact linearization** through dynamic feedback (Method 2), since flat systems are linearizable by endogenous dynamic feedback.

The bicycle (car-like) model is also flat with outputs at the rear axle $(x,y)$:

$$\theta=\text{atan2}(\dot y,\dot x),\quad \kappa=\frac{\dot{x}\ddot{y}-\dot{y}\ddot{x}}{(\dot{x}^2+\dot{y}^2)^{3/2}},\quad \delta=\arctan(\ell\kappa)$$

with curvature $\kappa$ and steering angle $\delta$.

#### Chained form

Many nonholonomic systems (unicycle, car-like, tractor-trailer) can be converted by state and input transformations to the **chained form** (for two inputs, $n$ states):

$$\dot{z}_1=u_1,\quad \dot{z}_2=u_2,\quad \dot{z}_3=z_2u_1,\quad \dots,\quad \dot{z}_n=z_{n-1}u_1$$

For the unicycle, the transformation is: $z_1=\theta$, $z_2=x\cos\theta+y\sin\theta$... in a common convention: $z_1=x$, $z_2=\tan\theta$, $z_3=y$, with $u_1=v\cos\theta$ and $u_2=\omega/\cos^2\theta$ (valid for $|\theta|<\pi/2$). When $u_1\neq0$ the system behaves as a **time-varying linear system** in a reparameterization by $z_1$, which enables exponentially stabilizing control laws for path following.

### Method 4: Feedback Linearization for Dynamic Models

When high speed, heavy payload, or accurate torque control is required, the dynamic model is used. The **robot dynamics** with generalized coordinates $\mathbf{q}$:

$$M(\mathbf{q})\ddot{\mathbf{q}}+C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}}+G(\mathbf{q})+F(\dot{\mathbf{q}})=B(\mathbf{q})\boldsymbol{\tau}$$

#### Computed-torque (inverse dynamics) control for holonomic robots

For a fully actuated system (for example, omnidirectional platforms or manipulator arms on an AMR), choose:

$$\boldsymbol{\tau}=M(\mathbf{q})\mathbf{v}+C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}}+G(\mathbf{q})+F(\dot{\mathbf{q}}),\qquad \mathbf{v}=\ddot{\mathbf{q}}_r+K_d\dot{\mathbf{e}}+K_p\mathbf{e}$$

The closed loop becomes $\ddot{\mathbf{e}}+K_d\dot{\mathbf{e}}+K_p\mathbf{e}=\mathbf{0}$, a decoupled linear error system.

#### Nonholonomic dynamics with constraints

For a wheeled robot with constraint $A(\mathbf{q})\dot{\mathbf{q}}=0$, express the motion via $\dot{\mathbf{q}}=S(\mathbf{q})\boldsymbol{\eta}$ where $S$ spans the null space of $A$ and $\boldsymbol{\eta}=[v,\omega]^T$. The reduced dynamics are:

$$\bar{M}(\mathbf{q})\dot{\boldsymbol{\eta}}+\bar{C}(\mathbf{q},\dot{\mathbf{q}})\boldsymbol{\eta}+\bar{F}=\bar{B}\boldsymbol{\tau}$$

with $\bar{M}=S^TMS$. A **two-level (cascade) design** is standard:

1. **Kinematic level**: feedback linearization or other law produces the desired velocity $\boldsymbol{\eta}_d=[v_d,\omega_d]^T$.
2. **Dynamic level**: computed-torque law drives the actual velocity to $\boldsymbol{\eta}_d$:

$$\boldsymbol{\tau}=\bar{B}^{-1}\left(\bar{M}\left(\dot{\boldsymbol{\eta}}_d+K_\eta(\boldsymbol{\eta}_d-\boldsymbol{\eta})\right)+\bar{C}\boldsymbol{\eta}+\bar{F}\right)$$

Stability of cascades requires the inner loop to be sufficiently fast; the cascade is analyzed via input-to-state stability (ISS) arguments [Inference: formal guarantees depend on bounds on the inner-loop tracking error].

### Method 5: Full-State Exact Linearization Example (Chained/Flat Coordinates)

Using the flat outputs $(x,y)$ of the extended unicycle, the coordinate transformation is:

$$\boldsymbol{\xi}=\begin{bmatrix}x\\ \dot{x}\\ y\\ \dot{y}\end{bmatrix}=\begin{bmatrix}x\\ v\cos\theta\\ y\\ v\sin\theta\end{bmatrix}$$

giving the **Brunovsky canonical form**:

$$\dot{\boldsymbol{\xi}}=\begin{bmatrix}0&1&0&0\\0&0&0&0\\0&0&0&1\\0&0&0&0\end{bmatrix}\boldsymbol{\xi}+\begin{bmatrix}0&0\\1&0\\0&0\\0&1\end{bmatrix}\mathbf{u}$$

The transformation is a local diffeomorphism when $v\neq0$. An LQR or pole-placement design for the double integrators then gives the linear feedback $\mathbf{u}=\ddot{\mathbf{p}}_r-K(\boldsymbol{\xi}-\boldsymbol{\xi}_r)$ with $K=\begin{bmatrix}k_p&k_d&0&0\\0&0&k_p&k_d\end{bmatrix}$.

### Stability Analysis

#### Offset-point controller (Method 1)

With $\mathbf{e}_p=\mathbf{p}_r-\mathbf{p}$ and $\dot{\mathbf{e}}_p=-K\mathbf{e}_p$, use $V=\tfrac{1}{2}\mathbf{e}_p^T\mathbf{e}_p$:

$$\dot V=-\mathbf{e}_p^TK\mathbf{e}_p\le-2\lambda_{min}(K)\,V$$

so $\|\mathbf{e}_p(t)\|\le\|\mathbf{e}_p(0)\|e^{-\lambda_{min}(K)t}$. The overall stability additionally requires that the internal heading dynamics stay bounded (they are, for forward motion with $\|\mathbf{w}\|>0$, as shown above).

#### Dynamic linearization (Method 2)

With $\mathbf{e}=\mathbf{p}_r-\mathbf{p}$ obeying $\ddot{\mathbf{e}}+K_d\dot{\mathbf{e}}+K_p\mathbf{e}=\mathbf{0}$, the error is exponentially stable for positive definite $K_p,K_d$. Global validity is limited by $v\ne0$ (transformation domain), and the velocity state must remain bounded.

#### Robustness to model error

Since cancellation is only exact for a perfect model, uncertainty enters as a perturbation $\boldsymbol{\Delta}$:

$$\ddot{\mathbf{e}}+K_d\dot{\mathbf{e}}+K_p\mathbf{e}=\boldsymbol{\Delta}(\mathbf{x},\mathbf{u},t)$$

If $\|\boldsymbol{\Delta}\|\le\bar\Delta$, the error is ultimately bounded with a radius proportional to $\bar\Delta/\lambda_{min}(K_p)$ (using ISS reasoning). Robustification methods:

- **Robust/sliding-mode outer loop:** add a term $-\rho\,\text{sat}(\mathbf{s}/\phi)$ to $\mathbf{v}$ to dominate the bounded uncertainty.
- **Adaptive feedback linearization:** estimate uncertain parameters $\hat{\boldsymbol{\theta}}$ and update by a gradient/Lyapunov law.
- **Disturbance observer (DOB) or extended-state observer (ESO / ADRC):** estimate the lumped disturbance $\hat{\Delta}$ and subtract it from $\mathbf{v}$; this is closely related to Active Disturbance Rejection Control.
- **Integral action** in the linear outer loop: add $k_i\int\mathbf{e}\,dt$ to reject constant offsets.

### Practical Implementation Considerations

#### Sensing and estimation

- The law requires the full state $(x,y,\theta)$ (and $v$ for dynamic extension). Use an EKF/particle-filter pose estimate with fused odometry, IMU, and LiDAR/visual localization.
- Compensate **latency** by predicting the pose forward by the known delay before evaluating the control law.
- Filter the derivative of the reference, $\dot{\mathbf{p}}_r$ and $\ddot{\mathbf{p}}_r$, analytically from the trajectory rather than by numerical differentiation.

#### Actuation limits (not handled natively)

Feedback linearization does not consider constraints; the cancelling control can request infeasible $(v,\omega)$ or accelerations. Mitigations:

1. **Saturation with anti-windup** on the outer linear loop (integral clamp).
2. **Desaturation by scaling:** if a wheel speed exceeds its limit, scale $(v,\omega)$ jointly to preserve the turning radius.
3. **Reference governor:** slow the reference clock ($\dot{t}_r<1$) when errors or saturation grow.
4. **Rate limiting** on the output commands to respect acceleration limits.
5. Use MPC on the resulting linearized (integrator) system if constraint handling is essential [Inference: combining a linearizing inner loop with a linear constrained MPC outer loop is common, but constraint mapping through the nonlinear transformation is non-trivial].

#### Discretization

Implement the control law at a fixed sampling period $T_s$ with the continuous-time analysis as guidance. Poles of the linear error system should satisfy $|\lambda_i|T_s\ll1$, e.g., a closed-loop bandwidth well below $\pi/(5T_s)$. Verify with a discrete simulation including quantization and delay.

#### Loop separation

The linearizing law assumes commanded velocities are realized instantly. Wheel velocity loops (PI) have their own bandwidth; keep the outer bandwidth roughly 3–5 times slower than the inner velocity loop.

### Extension to Other AMR Geometries

| Platform | Suggested outputs | Decoupling matrix | Notes |
| --- | --- | --- | --- |
| **Differential drive** | Offset point at distance $d$ | $\begin{bmatrix}\cos\theta&-d\sin\theta\\ \sin\theta&d\cos\theta\end{bmatrix}$, $\det=d$ | Simple; Method 1 |
| **Car-like (bicycle)** | Point at distance $d$ ahead of rear axle, or front-axle point | Includes $\tan\delta/\ell$ terms; singular for a rear-axle output | Front-axle output avoids the rear-axle singularity; steering-rate limits matter |
| **Tricycle / front-steered** | Front-wheel point | Similar to bicycle | Steering angle limits |
| **Omnidirectional (mecanum/swerve)** | $(x,y,\theta)$ directly | $R(\theta)$ (rotation, always invertible) | Holonomic: exact full-state linearization, no nonholonomic issue |
| **Tractor-trailer** | Trailer axle point, or flat output at the trailer | Depends on hitch geometry; flat outputs exist | Jackknife constraints; reversing is stabilized by tracking the trailer |
| **Skid-steer** | Effective-kinematics offset point using an *effective track width* | Same as differential drive with a calibrated $L_{eff}$ | Slip is significant; robustify (DOB, adaptation) |

For the **omnidirectional** case with $\dot{\mathbf{q}}=R(\theta)\mathbf{u}_b$ (with $\mathbf{u}_b=[v_x,v_y,\omega]^T$ in the body frame), the linearizing law is:

$$\mathbf{u}_b=R^{-1}(\theta)\left(\dot{\mathbf{q}}_r+K(\mathbf{q}_r-\mathbf{q})\right)$$

which is a full-state, singularity-free, exactly linearizing controller.

### Comparison with Related Methods

| Aspect | Feedback linearization | Lyapunov/Kanayama tracker | PID | LQR (Jacobian linearization) | MPC |
| --- | --- | --- | --- | --- | --- |
| Nonlinearity handling | Exact cancellation | Lyapunov-based shaping | None | Local approximation | Explicit prediction model |
| Model needed | Accurate | Kinematic error model | No | Linearized | Yes |
| Error dynamics | Exactly specifiable (linear) | Nonlinear, shaped | Depends on plant | Locally linear | Optimized |
| Constraint handling | None | Saturation | Saturation | None | Native |
| Singularities | Offset point: none; dynamic: $v=0$ | Vanishing $v_r$ | None | Operating-point dependent | Model dependent |
| Computation | Very low | Very low | Very low | Low | Medium–high |
| Robustness to model error | Limited (needs augmentation) | Moderate | Moderate | Local | Moderate |

### Common Failure Modes and Remedies

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Very large $\omega$ commands at low speed | $1/v$ or $1/d$ amplification (singularity/noise) | Regularize; use offset point; limit $\omega$; filter |
| Robot spins away from the reference at start | Large initial error with high gain | Rate-limit; scale gains; initial alignment phase |
| Oscillation | Gains too high relative to the wheel-loop bandwidth or delay | Lower $K$; compensate latency; separate bandwidths |
| Steady offset | Model error (wheel radius, track width), slip | Calibrate; integral action; disturbance observer |
| Heading diverges in reverse | Unstable zero dynamics for $v<0$ with a forward offset | Use a rear-offset point, or switch controller for reversing |
| Drift of the integrated velocity state | Open-loop integration of $a$ (dynamic extension) | Re-anchor $v$ to odometry; bound $v$ |
| Instability after saturation | Windup, nonlinear cancellation broken by limits | Anti-windup; reference governor; desaturation scaling |
| Good in simulation, poor on hardware | Latency, sensor noise, unmodeled actuator lag | Add the lag to the model; latency prediction; filter |
| Jerky output | Noisy $\theta$ or $\mathbf{p}$ used in $\mathbf{A}^{-1}$ | Smooth the state estimate; low-pass filter commands |

### Validation Workflow

1. **Symbolic verification:** compute Lie derivatives and confirm the relative degree and decoupling-matrix invertibility (SymPy, MATLAB Symbolic Toolbox).
2. **Nominal simulation:** verify exact linear error decay $\ddot{e}+k_d\dot e+k_pe=0$ with a perfect model and no saturation.
3. **Realism injection:** add velocity limits, actuator lag, sensor noise, latency, and parameter errors (±10–20% in geometry) and evaluate the tracking degradation.
4. **Zero-dynamics check:** simulate long trajectories including curves and direction changes, watching the heading behavior.
5. **Singularity sweep:** test start/stop and low-speed conditions for the dynamic-extension variant.
6. **Hardware trials:** circles of varying radii, figure-eights, S-curves, and stop-and-go sequences; log tracking error, commanded vs achieved velocities, and saturation counts.

**Metrics:** RMS position error of the tracked point and of the axle center, heading error, control effort and smoothness (peak jerk), fraction of time saturated, and sensitivity to a ±% perturbation in wheel radius/track width.

**Example** (symbolic derivation of the offset-point decoupling matrix with SymPy):

```python
import sympy as sp

x, y, th, v, w, d = sp.symbols('x y theta v omega d', real=True)
q = sp.Matrix([x, y, th])
f = sp.zeros(3, 1)
g = sp.Matrix([[sp.cos(th), 0],
               [sp.sin(th), 0],
               [0,          1]])
h = sp.Matrix([x + d*sp.cos(th), y + d*sp.sin(th)])

# First-order Lie derivatives: L_f h and L_g h (decoupling matrix)
Lfh = h.jacobian(q) * f
Lgh = sp.simplify(h.jacobian(q) * g)
print("Decoupling matrix A(theta):")
sp.pprint(Lgh)
print("det(A) =", sp.simplify(Lgh.det()))
```

**Output** (expected symbolic result):

```plaintext
Decoupling matrix A(theta):
⎡cos(θ)  -d⋅sin(θ)⎤
⎢                  ⎥
⎣sin(θ)   d⋅cos(θ) ⎦
det(A) = d
```

### Implementation in ROS 2

- A feedback-linearization tracker is typically implemented as a **custom Nav2 controller plugin** (`nav2_core::Controller`) or as a standalone node subscribing to odometry/`tf` and the reference trajectory (`nav_msgs/Path` with timestamps or a custom trajectory message) and publishing `geometry_msgs/TwistStamped` to a velocity smoother.
- Parameters to expose: offset distance `d`, gains `k_x`, `k_y` (or $\omega_n$, $\zeta$), velocity/acceleration limits, minimum-speed threshold for dynamic extension, and latency compensation time.
- `ros2_control` can host the wheel-velocity loops, while the linearizing controller supplies the reference velocities; keep bandwidth separation as noted.
- For validation, replay logged reference trajectories and compare with `rosbag2` and PlotJuggler.

Illustrative parameter fragment:

```yaml
fbl_tracker:
  ros__parameters:
    control_frequency: 50.0
    offset_distance: 0.15         # d, metres
    gains: [2.0, 2.0]             # k1, k2 for offset-point law
    max_linear_vel: 1.0
    max_angular_vel: 1.5
    max_linear_accel: 0.8
    latency_compensation: 0.06    # seconds of forward prediction
    allow_reversing: false
```

**Conclusion**

Feedback linearization turns a nonlinear AMR tracking problem into a linear one by cancelling the kinematic nonlinearities with an exactly invertible feedback law. For nonholonomic platforms the practical options are the **offset-point input-output linearization** (simple, singularity-free, tracks a displaced point with stable forward-motion internal dynamics) and the **dynamic extension** (exact center tracking, differentially flat, but singular at zero speed). The technique yields transparent, tunable error dynamics and very low computational cost, but it inherits three limits: dependence on an accurate model, no native constraint handling, and noise amplification through the inverse decoupling matrix. Robust deployments therefore combine it with careful state estimation, latency compensation, anti-windup and desaturation logic, and, where needed, disturbance observers or an MPC outer loop.

**Related Topics**

- Lie derivatives, relative degree, and zero dynamics
- Differential flatness and flatness-based trajectory generation
- Chained form and nonholonomic path following
- Brockett's condition and point stabilization of nonholonomic systems
- Computed-torque control and dynamic model-based control
- Adaptive and robust feedback linearization
- Active Disturbance Rejection Control (ADRC) and extended-state observers
- Sliding mode control for AMRs
- Trajectory tracking control (Lyapunov-based laws)
- Model Predictive Control on linearized systems
- Control Lyapunov Functions and Control Barrier Functions
- Velocity/acceleration profile generation and reference governors