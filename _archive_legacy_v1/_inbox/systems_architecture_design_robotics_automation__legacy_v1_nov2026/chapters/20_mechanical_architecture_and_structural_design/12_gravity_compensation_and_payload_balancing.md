## Gravity Compensation and Payload Balancing


### Overview

**Gravity compensation** is any mechanical or control-based method that supplies the torque or force an actuator would otherwise spend holding the robot's own weight and its payload against gravity. **Payload balancing** is the related task of arranging masses so that the combined center of mass (COM) of the arm and its load stays at, or near, the axis it rotates about. This also covers keeping the COM inside the support region of a mobile platform.

For a robot arm, gravity is a position-dependent, mostly static load. It is often the largest continuous torque on the shoulder and elbow joints. Compensating it affects:

| Design driver | Effect of gravity compensation |
| --- | --- |
| Actuator and gearbox size | Peak and continuous torque requirements fall, so a smaller motor and gearbox may suffice |
| Energy and heat | Holding current in the windings drops, so copper losses and thermal load fall |
| Payload-to-mass ratio | Heavier payloads become feasible for the same actuator |
| Safety on power loss | A well-balanced arm does not fall when brakes or drives de-energize, but it is in neutral equilibrium and can drift |
| Backdrivability and hand guiding | Operators can push a balanced arm with little force |
| Positioning accuracy | Gravity-induced deflection and gear windup vary less across the workspace |
| Control effort | A smaller disturbance remains for the feedback loop to reject |

**Approaches at a glance**

| Approach | Mechanism | Strength | Weakness |
| --- | --- | --- | --- |
| Counterweight | Mass opposite the load | Simple, exact for one payload, no stored spring energy | Adds mass and inertia |
| Zero-free-length spring balancer | Spring plus anchor geometry | Exact for one payload in an ideal model, adds little inertia | Needs careful geometry, tuned for one payload |
| Cam-and-spring or linkage-and-spring | Shaped lever arm | Works with ordinary springs | Cam or linkage design and manufacture |
| Gas spring or pneumatic balancer | Compressed gas | Compact, high force | Force varies with stroke and temperature, seal friction |
| Constant-force spring or cable counterweight | Linear force element | Good for vertical linear axes | Not directly suited to rotary axes |
| Active (control-based) compensation | Feed-forward torque from a model | Adapts to payload, no added mass | Depends on software, sensing, and drive health |
| Hybrid | Passive for nominal mass, active for the remainder | Smaller passive element, small residual to the drive | Higher system complexity |

**Key Points**

- Gravity torque depends on configuration. Perfect compensation requires the total potential energy to be constant across all configurations.
- Passive compensation is tuned for one payload. Any payload deviation leaves a residual torque proportional to the deviation.
- A counterweight removes gravity torque but adds inertia, which raises the torque needed for acceleration.
- Springs store energy, so a spring failure or a sudden payload release can cause rapid, hazardous motion.
- Active compensation does not remove the need for brakes, because it relies on drive power and software.

### Gravity Torque Fundamentals

#### Single Link

For a link rotating about a horizontal axis, with $\varphi$ the link angle above horizontal, $m$ the link mass, $l_c$ the distance from the axis to the link's COM along the link, and $m_p$ a payload at distance $L$:

$$\tau_g(\varphi) = \left( m\,l_c + m_p L \right) g \cos\varphi$$

The quantity $m\,l_c + m_p L$ is the **first moment of mass** about the axis (units kg·m). The torque is maximal when the link is horizontal and zero when it is vertical. If the COM is offset from the link axis by a perpendicular distance $y$ while its along-link coordinate is $x$, the torque becomes

$$\tau_g(\varphi) = m g \left( x\cos\varphi - y\sin\varphi \right)$$

#### Multi-Joint Arms

Gravity enters the manipulator equations of motion as a vector $\mathbf{g}(\mathbf{q})$:

$$\mathbf{M}(\mathbf{q})\ddot{\mathbf{q}} + \mathbf{C}(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + \mathbf{g}(\mathbf{q}) = \boldsymbol{\tau}$$

where $\mathbf{M}$ is the joint-space inertia matrix, $\mathbf{C}\dot{\mathbf{q}}$ collects Coriolis and centrifugal terms, and $\boldsymbol\tau$ is the vector of joint torques. The gravity vector is the gradient of the gravitational potential energy:

$$U(\mathbf{q}) = -\sum_i m_i\,\mathbf{g}_0^T \mathbf{p}_{c,i}(\mathbf{q}), \qquad \mathbf{g}(\mathbf{q}) = \frac{\partial U}{\partial \mathbf{q}} = -\sum_i m_i\,\mathbf{J}_{v,i}(\mathbf{q})^T \mathbf{g}_0$$

Here $\mathbf{g}_0$ is the gravitational acceleration vector (pointing down), $\mathbf{p}_{c,i}$ is the position of the COM of link $i$ (including any payload as part of the last link), and $\mathbf{J}_{v,i}$ is the **linear-velocity Jacobian** of that COM, the matrix that maps joint velocities to the COM's linear velocity.

For a planar two-link arm with joint angles $q_1$ (from horizontal) and $q_2$ (relative to link 1), link lengths $l_1$ and $l_2$, masses $m_1$ and $m_2$, and COM distances $l_{c1}$ and $l_{c2}$:

$$g_1 = \left( m_1 l_{c1} + m_2 l_1 \right) g\cos q_1 + m_2 l_{c2}\, g\cos(q_1+q_2)$$



$$g_2 = m_2 l_{c2}\, g\cos(q_1+q_2)$$

The proximal joint carries the weight of everything distal to it. Compensating the elbow alone does not relieve the shoulder, and a payload at the tip increases the torque on every joint.

#### Condition for Perfect Static Balance

A compensator with potential energy $U_c(\mathbf{q})$ gives perfect balance when the total potential energy is constant:

$$U(\mathbf{q}) + U_c(\mathbf{q}) = \text{const} \quad \Longleftrightarrow \quad \mathbf{g}(\mathbf{q}) + \frac{\partial U_c}{\partial \mathbf{q}} = \mathbf{0}$$

There are two routes to this condition:

1. **Mass balancing:** add masses so the combined COM stays fixed in space, which makes $U$ constant by itself.
2. **Elastic balancing:** store energy in springs (or gas) so that the spring energy rises exactly as gravitational energy falls.

A practical measure of quality is the **residual ratio**

$$\eta = \frac{\max_{\mathbf{q}} \left\| \mathbf{g}(\mathbf{q}) - \mathbf{g}_c(\mathbf{q}) \right\|}{\max_{\mathbf{q}} \left\| \mathbf{g}(\mathbf{q}) \right\|}$$

where $\mathbf{g}_c$ is the compensating torque vector. Many designs target a small $\eta$ over the full workspace and payload range, but the acceptable value depends on the application [Inference].

### Counterweight Balancing

#### Sizing

A counterweight of mass $m_{cw}$ at distance $r_{cw}$ on the opposite side of the axis balances a link when its first moment equals the first moment of the load:

$$m_{cw}\,r_{cw} = m\,l_c + m_p L$$

Placing the counterweight farther from the axis reduces its mass but increases the overall size of the arm.

#### Cost: Mass and Inertia

The counterweight adds mass and rotational inertia about the axis. For a point-mass idealization,

$$I = \sum_i m_i r_i^2$$

Reducing gravity torque to zero does not reduce the torque needed to accelerate the link. The acceleration torque is $I\alpha$, and $I$ rises when a counterweight is added. Counterweights therefore favor slow, heavy-duty arms and disfavor fast, light ones.

#### Remote Counterweights and Parallelograms

A parallelogram or pantograph linkage can carry a counterweight to a location away from the work area, for example near the base, while still balancing the distal arm. The parallelogram constrains the distal link to remain parallel to a reference as the arm moves. This is the same family of mechanism used in balanced-arm lamps and in many manually guided lifting arms.

#### Payload Sensitivity

Any change $\Delta m_p$ in payload at distance $L$ leaves a residual torque:

$$\Delta\tau = \Delta m_p\, L\, g \cos\varphi$$

### Spring Balancing

#### Zero-Free-Length Spring Balancer

A **zero-free-length (ZFL) spring** is an idealized spring whose force is proportional to its full length, $F = k s$, rather than to its extension beyond a nonzero free length. A ZFL spring can balance a rotating link exactly.

Consider a link pivoted at point O. A spring is anchored to the frame at distance $a$ directly above O and attached to the link at distance $b$ from O along the link. With $\varphi$ the link angle above horizontal, the spring length satisfies

$$s^2 = a^2 + b^2 - 2ab\sin\varphi$$

The spring potential energy is

$$U_s = \tfrac{1}{2} k s^2 = \tfrac{1}{2}k\left(a^2+b^2\right) - k\,a\,b\,\sin\varphi$$

The gravitational potential energy of the link plus payload is $U_g = M g \sin\varphi$, where $M = m\,l_c + m_p L$ is the first moment. The total energy is

$$U_g + U_s = \left( M g - k\,a\,b \right)\sin\varphi + \text{const}$$

This is constant for all $\varphi$ when

$$\boxed{\,k\,a\,b = M\,g\,}$$

The torque the actuator must still supply is $\left( M g - k a b \right)\cos\varphi$, which vanishes at the balance condition.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 340" width="560" height="340" role="img">
<title>Zero-Free-Length Spring Balancer Geometry (svg_diagram)</title>
<rect x="0" y="0" width="560" height="340" fill="#ffffff" stroke="#cccccc" />
<text x="280" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Zero-Free-Length Spring Balancer Geometry (svg_diagram)</text>
<rect x="170" y="250" width="60" height="24" fill="#d9d9d9" stroke="#333333" />
<line x1="200" y1="250" x2="330" y2="250" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<line x1="200" y1="130" x2="200" y2="250" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="188" y="195" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">a</text>
<line x1="200" y1="250" x2="416.5" y2="125" stroke="#1f4e79" stroke-width="8" stroke-linecap="round" />
<polyline points="200,130 221.3,144.8 240.1,136.5 249.7,154.6 268.4,146.3 278.0,164.4 296.8,156.1 306.4,174.3 329.9,175" fill="none" stroke="#c0392b" stroke-width="2" />
<text x="210" y="112" font-family="sans-serif" font-size="12" fill="#c0392b">spring, F = k s</text>
<circle cx="200" cy="130" r="5" fill="#333333" />
<text x="212" y="130" font-family="sans-serif" font-size="12" fill="#222222">anchor</text>
<circle cx="329.9" cy="175" r="5" fill="#c0392b" />
<text x="292" y="221" font-family="sans-serif" font-size="13" fill="#222222">b</text>
<circle cx="200" cy="250" r="7" fill="#ffffff" stroke="#333333" stroke-width="2" />
<text x="178" y="292" font-family="sans-serif" font-size="12" fill="#222222">pivot O</text>
<path d="M 260 250 A 60 60 0 0 0 251.96 220" fill="none" stroke="#333333" stroke-width="1.5" />
<text x="268" y="240" font-family="sans-serif" font-size="13" fill="#222222">φ</text>
<circle cx="364.5" cy="155" r="5" fill="#27ae60" />
<text x="378" y="174" font-family="sans-serif" font-size="12" fill="#222222">COM</text>
<line x1="364.5" y1="160" x2="364.5" y2="215" stroke="#27ae60" stroke-width="2.5" />
<polygon points="364.5,222 359,212 370,212" fill="#27ae60" />
<text x="336" y="207" font-family="sans-serif" font-size="12" fill="#222222">m g</text>
<rect x="403" y="125" width="28" height="28" fill="#f7d9c4" stroke="#333333" />
<line x1="417" y1="153" x2="417" y2="205" stroke="#27ae60" stroke-width="2.5" />
<polygon points="417,212 411.5,202 422.5,202" fill="#27ae60" />
<text x="426" y="200" font-family="sans-serif" font-size="12" fill="#222222">m_p g</text>
<text x="280" y="305" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Anchor at height a above the pivot, attachment at radius b on the link, angle φ above horizontal.</text>
<text x="280" y="324" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Balanced for every φ when k·a·b = m g l_c + m_p g L.</text>
</svg>

#### Real Springs Have a Nonzero Free Length

A coil extension spring with free length $L_0$ produces force $F = k\,(s - L_0)$. The torque it delivers about the pivot becomes

$$\tau_s = k\,a\,b\cos\varphi\left( 1 - \frac{L_0}{s} \right)$$

The factor $1 - L_0/s$ varies with the link angle because $s$ varies. The torque therefore no longer follows the $\cos\varphi$ shape of gravity. Two common remedies are:

- **Make the spring behave as zero-free-length** by routing a cable or lever so the spring is installed with an extension offset equal to its free length, so that the force is proportional to the geometric distance $s$ (implementation details depend on the layout).
- **Accept and bound the residual** by choosing $a$, $b$, $k$, and the preload to minimize $\eta$ over the working range.

#### Adjustable Anchor for Variable Payload

Because the balance condition is $k\,a\,b = M g$, the anchor height can track the payload:

$$a = \frac{M g}{k\,b}$$

A small actuator that moves the anchor point therefore retunes the balance for a different payload, while the spring does the heavy work. For an ideal ZFL spring, balance holds for any $a$ satisfying the condition, because the equation does not depend on the configuration.

**Example**

With $k = 1000$ N/m and $b = 0.15$ m, the anchor height needed for a first moment of $M = 0.75$ kg·m (no payload) and $M = 1.75$ kg·m (with payload) is

$$a_{min} = \frac{0.75 \times 9.81}{1000 \times 0.15} \approx 0.049\ \text{m}, \qquad a_{max} = \frac{1.75 \times 9.81}{1000 \times 0.15} \approx 0.114\ \text{m}$$

The anchor travels about 65 mm to cover the full payload range in this idealized case. Real friction, spring tolerance, and non-ideal free length reduce accuracy [Inference].

#### Cam-and-Spring Balancing with an Ordinary Spring

A spring with a nonzero free length can still balance a link if the cable that loads it wraps around a **cam** (a non-circular pulley). Let $x$ be the spring extension and $\rho(\varphi) = dx/d\varphi$ the effective lever arm of the cam. The torque supplied is $F_s(x)\,\rho(\varphi)$. Perfect balance requires the spring energy to cancel the gravitational energy:

$$U_s\left( x(\varphi) \right) = C - M g \sin\varphi$$

For a linear spring, $U_s = \tfrac{1}{2}k x^2$, so

$$x(\varphi) = \sqrt{\frac{2\left( C - M g \sin\varphi \right)}{k}}, \qquad \rho(\varphi) = \frac{dx}{d\varphi} = -\frac{M g \cos\varphi}{k\,x(\varphi)}$$

The constant $C$ is a free design parameter. It must satisfy $C \ge M g$ so the expression under the root stays real. A larger $C$ means more spring preload and a larger required cam radius. The cam profile follows from integrating the lever arm along the angle.

### Gas Springs and Pneumatic Balancers

#### Gas Springs

A sealed gas spring stores energy by compressing a gas. Its force is approximately the internal pressure times the piston rod area. For a polytropic compression with exponent $n$ (between about 1 for slow, isothermal behavior and about 1.4 for rapid, adiabatic behavior in air or nitrogen):

$$p(x) = p_0\left( \frac{V_0}{V_0 - A x} \right)^{n}$$

where $p_0$ and $V_0$ are the initial pressure and volume, $A$ is the cross-sectional area, and $x$ is the stroke. Force therefore rises as the spring compresses, and datasheets often list a progression of roughly 1.2 to 1.4 between extended and compressed force [Unverified for any specific product].

When a gas spring is mounted between a frame point and a link point using the same geometry as the coil spring above, its torque is

$$\tau = F(s)\,\frac{a\,b\cos\varphi}{s}$$

The ratio $F(s)/s$ is not constant for a gas spring, so the match to a $\cos\varphi$ gravity curve is approximate. Choosing the mounting points $a$ and $b$ and the preload to minimize the residual over the working range is the usual design step.

**Temperature sensitivity.** In an ideal gas at fixed volume, pressure is roughly proportional to absolute temperature. A gas spring balanced at 20 °C (293 K) therefore delivers about 7% less force at 0 °C (273 K) and about 10% more at 50 °C (323 K) [Inference: real units include seal friction and are not ideal gases].

#### Pneumatic Balancers on Vertical Axes

A pneumatic cylinder fed through a pressure regulator can hold a vertical payload. Balance requires the net pressure force to equal the weight:

$$p_g\,A = m g$$

where $p_g$ is the gauge pressure and $A$ is the effective piston area.

**Example**

A 15 kg load on a cylinder with 40 mm bore:

$$A = \pi (0.020)^2 \approx 1.257\times 10^{-3}\ \text{m}^2, \qquad p_g = \frac{15 \times 9.81}{1.257\times 10^{-3}} \approx 117\ \text{kPa}$$

This is about 1.17 bar gauge. Rod-side area, seal friction, and the pressure on the vented side change the real value.

To keep pressure nearly constant as the piston moves, connect an accumulator. For small changes, $\Delta p / p \approx n\,\Delta V / V$. With a 0.30 m stroke, the swept volume is $1.257\times 10^{-3} \times 0.30 \approx 0.377$ L. To hold the pressure change below 5% with $n = 1.4$:

$$V \ge \frac{n\,\Delta V}{0.05} = \frac{1.4 \times 0.377}{0.05} \approx 10.6\ \text{L}$$

[Inference: this treats the pressure change relative to the working pressure, and absolute versus gauge pressure changes the result slightly.]

### Linear Vertical Axes

For a vertical linear axis, such as a Z-axis or gantry lift, gravity force is constant, so the compensation can be simple:

- **Constant-force spring:** a coiled strip that delivers nearly constant force over its travel, sized to $F = m g$.
- **Cable-and-pulley counterweight:** a mass equal to the moving load hanging over a pulley.
- **Gas or pneumatic balancer:** as described above.

#### Counterweight Dynamics: When It Helps

With a counterweight of mass $m_{cw} = m$ on a frictionless pulley, the actuator accelerates $m + m_{cw} = 2m$ and no longer holds weight. The peak force during acceleration $a$ is

$$F_{balanced} = 2 m a \qquad \text{versus} \qquad F_{unbalanced} = m\,(g + a)$$

The balanced axis needs less peak force when $2 m a < m(g + a)$, which simplifies to $a < g$.

**Example**

A 10 kg load accelerating at 5 m/s²:

$$F_{unbalanced} = 10 \times (9.81 + 5) \approx 148\ \text{N}, \qquad F_{balanced} = 2 \times 10 \times 5 = 100\ \text{N}$$

The counterweight cuts the peak force by about one third and removes the continuous holding force of 98.1 N. For accelerations above $g$, the added inertia makes it a net penalty on peak force.

### Active Gravity Compensation

#### Model-Based Feed-Forward

Active compensation computes $\hat{\mathbf{g}}(\mathbf{q})$ from a model and commands it as a feed-forward torque. The standard regulation law adds proportional-derivative (PD) feedback:

$$\boldsymbol{\tau} = \hat{\mathbf{g}}(\mathbf{q}) + \mathbf{K}_p\left( \mathbf{q}_d - \mathbf{q} \right) - \mathbf{K}_d\,\dot{\mathbf{q}}$$

where $\mathbf{q}_d$ is the target joint vector and $\mathbf{K}_p$, $\mathbf{K}_d$ are positive-definite gain matrices. With exact $\hat{\mathbf{g}} = \mathbf{g}$, this law gives global asymptotic stability for set-point regulation of rigid-link manipulators (Takegaki and Arimoto, 1981). Without the feed-forward term, a PD controller alone leaves a steady-state error.

If the model is imperfect by $\Delta\mathbf{g} = \mathbf{g} - \hat{\mathbf{g}}$, the equilibrium shifts. To first order,

$$\mathbf{e} \approx \mathbf{K}_p^{-1}\,\Delta\mathbf{g}$$

**Example**

A payload error of 0.5 kg at 0.5 m reach leaves $\Delta g \approx 2.45$ N·m at the horizontal pose. With $K_p = 200$ N·m/rad,

$$e \approx \frac{2.45}{200} \approx 0.0123\ \text{rad} \approx 0.70^\circ$$

At 0.5 m reach this is about 6 mm of tip error. Integral action removes the steady-state error but can wind up if friction or a payload step is large.

#### Linear-in-Parameters Model

The gravity vector can be written as a product of a known regressor and an unknown parameter vector:

$$\mathbf{g}(\mathbf{q}) = \mathbf{Y}_g(\mathbf{q})\,\boldsymbol{\theta}_g$$

where $\boldsymbol\theta_g$ collects the first moments of each link, $m_i\,\mathbf{r}_{c,i}$ (mass times COM position in the link frame). Because the model is linear in $\boldsymbol\theta_g$, least squares identifies it from static torque measurements at several poses.

#### Payload Estimation with a Wrist Force-Torque Sensor

A 6-axis force-torque sensor at the wrist measures the payload's gravity wrench in the sensor frame. With $\mathbf{R}$ the rotation from the sensor frame to the world frame, $\mathbf{r}$ the payload COM in the sensor frame, and the sensor biases removed:

$$\mathbf{f} = m\,\mathbf{R}^T \mathbf{g}_0, \qquad \boldsymbol{\tau}_s = \mathbf{r} \times \mathbf{f}$$

The mass follows from $m = \|\mathbf{f}\| / g$, independent of orientation. The cross-product matrix $[\mathbf{f}]_\times$ has rank 2, so a single pose cannot fix $\mathbf{r}$. At least two poses with non-parallel force directions are needed, and more poses improve robustness to noise. Sensor bias, which drifts with temperature, is often estimated jointly or removed by differencing measurements between poses.

#### Python: Static Payload First-Moment Identification

The following script fits the static holding torque of a single joint to $\tau = A\cos\varphi + B\sin\varphi + C$. The constant $C$ absorbs a torque offset (for example sensor bias). In practice, averaging a measurement approached from above with one approached from below cancels most Coulomb friction. The data here are simulated and noise-free, so the fit recovers the true values.

```python
import numpy as np

G = 9.81


def fit_gravity_model(phi, tau):
    """Least-squares fit of tau = A*cos(phi) + B*sin(phi) + C."""
    X = np.column_stack([np.cos(phi), np.sin(phi), np.ones_like(phi)])
    coef = np.linalg.lstsq(X, tau, rcond=None)[0]
    return coef  # A, B, C


if __name__ == "__main__":
    # Nominal arm without payload: 3 kg link, COM 0.25 m along the link
    A0, B0 = 3.0 * 0.25 * G, 0.0

    # Simulated measurement: unknown payload plus a torque offset
    m_true, x_true, y_true, bias = 2.0, 0.50, 0.04, 0.30
    phi = np.radians(np.array([-60.0, -30.0, 0.0, 30.0, 60.0, 90.0]))
    A_true = A0 + m_true * G * x_true
    B_true = B0 - m_true * G * y_true
    tau = A_true * np.cos(phi) + B_true * np.sin(phi) + bias

    A, B, C = fit_gravity_model(phi, tau)
    mx = (A - A0) / G
    my = -(B - B0) / G

    print(f"Fitted bias torque         : {C:.3f} N*m")
    print(f"Payload first moment m*x   : {mx:.3f} kg*m")
    print(f"Payload first moment m*y   : {my:.3f} kg*m")
    print(f"Payload mass (x = 0.50 m)  : {mx / 0.50:.3f} kg")
```

**Output**



```
Fitted bias torque         : 0.300 N*m
Payload first moment m*x   : 1.000 kg*m
Payload first moment m*y   : 0.080 kg*m
Payload mass (x = 0.50 m)  : 2.000 kg
```

A single joint yields the payload's first moments, not its mass and position separately. Separating them needs a known lever arm (as in the last line), measurements at other joints, or a force-torque sensor.

#### Practical Limits of Active Compensation

- **Torque accuracy:** the compensation is only as good as the mapping from motor current to joint torque. Gear efficiency differs between driving and backdriving, and torque constants shift with temperature.
- **Friction:** static friction hides small residuals, while overcompensating can make the arm creep.
- **Dependence on power and software:** a drive fault, a software crash, or a power loss removes all compensation at once. Brakes remain necessary.
- **Continuous heat:** the motor still carries the full holding current. Active compensation does not reduce thermal load the way a passive balancer does.

### Hybrid Strategy

A common architecture balances the nominal arm and a typical payload passively, then compensates the deviation actively:

1. Size a passive balancer (spring, gas, or counterweight) for the arm mass and a representative payload.
2. Command active feed-forward for the residual $\mathbf{g}(\mathbf{q}) - \mathbf{g}_c(\mathbf{q})$ plus any payload deviation.
3. Size the actuators for dynamic torque with margin for the residual instead of the full gravity torque.

This keeps the passive element small, limits the added inertia, preserves a safe failure mode (the arm settles near neutral instead of falling), and still adapts to payload changes.

### Energy and Thermal Benefit

Holding a static torque requires continuous current even though no mechanical work is done. For a joint with gear ratio $N$ and motor torque constant $K_t$, the copper loss in a winding of resistance $R$ is

$$P = R\left( \frac{\tau_g}{N\,K_t} \right)^2$$

**Example**

For a gravity torque of 17.17 N·m, $N = 100$, $K_t = 0.1$ N·m/A, and $R = 1\ \Omega$:

$$I = \frac{17.17}{100 \times 0.1} \approx 1.72\ \text{A}, \qquad P \approx 1 \times 1.72^2 \approx 2.9\ \text{W}$$

This is per joint, continuous, and ignores gearbox efficiency. Because loss scales with the square of the current, halving the residual gravity torque reduces this loss to a quarter.

### Worked Example: Counterweight and Spring Balancer Sizing

The script sizes a counterweight, finds the ZFL spring rate, evaluates the error from a real spring with nonzero free length, and quantifies the payload mismatch residual.

```python
import math

G = 9.81


def first_moment(m_link, l_c, m_pay, l_pay):
    """Mass first moment about the joint axis, kg*m."""
    return m_link * l_c + m_pay * l_pay


def spring_fraction(phi_deg, a, b, free_len):
    """Fraction of the ideal (zero-free-length) spring torque that a real
    spring of free length free_len delivers at link angle phi above horizontal."""
    s = math.sqrt(a * a + b * b - 2.0 * a * b * math.sin(math.radians(phi_deg)))
    return 1.0 - free_len / s


if __name__ == "__main__":
    m_link, l_c = 3.0, 0.25      # kg, m
    m_pay, l_pay = 2.0, 0.50     # kg, m
    r_cw = 0.15                  # counterweight arm length, m
    a, b, L0 = 0.10, 0.15, 0.05  # anchor height, attachment radius, free length, m

    M = first_moment(m_link, l_c, m_pay, l_pay)
    tau_h = M * G
    m_cw = M / r_cw
    I_before = m_link * l_c ** 2 + m_pay * l_pay ** 2
    I_after = I_before + m_cw * r_cw ** 2
    k_zfl = tau_h / (a * b)

    print(f"First moment (link + payload) : {M:.3f} kg*m")
    print(f"Gravity torque at horizontal  : {tau_h:.2f} N*m")
    print(f"Counterweight mass at {r_cw:.2f} m  : {m_cw:.2f} kg")
    print(f"Inertia before -> after       : {I_before:.4f} -> {I_after:.4f} kg*m^2 "
          f"(+{(I_after / I_before - 1) * 100:.1f} %)")
    print(f"Zero-free-length spring rate  : {k_zfl:.1f} N/m")
    print()
    print("phi_deg  spring_fraction  residual_pct")
    f0 = spring_fraction(0.0, a, b, L0)
    for phi in (-60, -30, 0, 30, 60):
        f = spring_fraction(phi, a, b, L0)
        print(f"{phi:>7}  {f:>15.3f}  {(1.0 - f / f0) * 100.0:>12.1f}")
    print()
    m_actual = 1.5
    d_tau = (m_actual - m_pay) * l_pay * G
    print(f"Residual, {m_actual:.1f} kg payload      : {d_tau:.2f} N*m "
          f"({d_tau / tau_h * 100:.1f} % of design torque)")
```

**Output**



```
First moment (link + payload) : 1.750 kg*m
Gravity torque at horizontal  : 17.17 N*m
Counterweight mass at 0.15 m  : 11.67 kg
Inertia before -> after       : 0.6875 -> 0.9500 kg*m^2 (+38.2 %)
Zero-free-length spring rate  : 1144.5 N/m

phi_deg  spring_fraction  residual_pct
    -60            0.793          -9.8
    -30            0.771          -6.6
      0            0.723           0.0
     30            0.622          13.9
     60            0.381          47.3

Residual, 1.5 kg payload      : -2.45 N*m (-14.3 % of design torque)
```

Interpretation:

- Balancing a 17.17 N·m gravity torque with a counterweight needs an 11.67 kg mass at 0.15 m and raises the joint's inertia by about 38%. The balanced arm no longer needs holding torque, but it is slower to accelerate.
- A spring with a free length of 0.05 m, scaled to balance exactly at the horizontal pose, leaves a residual ranging from 9.8% over-compensation at −60° to 47.3% under-compensation at +60° in this geometry. This is why a true or emulated zero-free-length spring matters.
- A payload 0.5 kg lighter than the design value leaves 2.45 N·m of residual torque at the horizontal pose. Negative means the balancer overpowers gravity, so the arm tends to rise. Both counterweights and springs share this sensitivity, because both are tuned to one first moment.

### Payload Balancing for Mobile and Floating-Base Robots

For a mobile base, balancing concerns the **static stability margin**, the requirement that the combined COM stays within the support region and does not produce a tip-over moment about the edge of the support polygon.

#### Tip-Over About a Support Edge

Take a base of mass $M_b$ whose COM lies a distance $d_b$ behind the front support edge, and an arm plus payload of equivalent mass $m$ whose COM extends a distance $x$ beyond that edge. Static equilibrium about the edge requires

$$M_b\,g\,d_b \ge m\,g\,x \quad \Longrightarrow \quad x_{max} = \frac{M_b\,d_b}{m}$$

**Example**

A 40 kg base with its COM 0.25 m behind the front axle, carrying an arm plus payload of 8 kg equivalent mass:

$$x_{max} = \frac{40 \times 0.25}{8} = 1.25\ \text{m}$$

A safety factor of 2 reduces the allowed reach to about 0.63 m. Acceleration, braking, slopes, and arm motion add dynamic moments, so real limits are lower [Inference: the margin depends on the dynamic scenario]. A counterbalance mass on the opposite end of the base, as on forklifts, increases $M_b d_b$ at the cost of added mass and payload capacity.

#### Aerial Platforms

For a multirotor, the COM should sit on the thrust axis. A payload offset by a distance $d$ produces a moment $m_p g d$ that the rotors must cancel through differential thrust, which uses control authority. A 0.5 kg payload offset by 20 mm creates $0.5 \times 9.81 \times 0.02 \approx 0.098$ N·m of constant moment. Repositioning the payload, or a battery, to restore the COM is usually cheaper than trimming it with thrust.

#### Legged Robots

For a legged robot, the projection of the COM onto the ground should remain within the support polygon during static walking. A payload shifts the COM, so controllers either re-plan foot placements around the new COM or estimate the payload and compensate in the balance controller. Dynamic gaits rely on more general criteria such as the zero-moment point, which require a full dynamic model.

### Decision Flow

```mermaid
flowchart TD
    A[Gravity load on a joint or axis] --> B{Axis type}
    B -- Linear vertical axis --> C[Constant-force spring, gas or pneumatic balancer, or cable counterweight]
    B -- Rotary axis --> D{Payload range}
    D -- Fixed or narrow --> E{Inertia budget}
    E -- Inertia tolerant --> F[Counterweight or remote pantograph counterweight]
    E -- Mass or speed critical --> G[Zero-free-length spring, cam-spring, or gas spring with tuned geometry]
    D -- Wide or unknown --> H{Hand guiding or low power needed}
    H -- Yes --> I[Passive balance for nominal arm plus active payload compensation]
    H -- No --> J[Adjustable passive balancer with a small anchor actuator]
    C --> K[Verify residual torque map across poses, payloads, and temperature]
    F --> K
    G --> K
    I --> K
    J --> K
    K --> L[Hazard analysis for stored energy, payload release, and failure modes]
```

### Hazards and Failure Modes

| Hazard | Cause | Mitigation |
| --- | --- | --- |
| Arm rises or falls on payload release | Balancer tuned for a payload that is suddenly removed | Mechanical stops, damping, force-limited motion, payload-presence sensing |
| Spring or cable failure | Fatigue, overload, corrosion | Safety factors, redundant elements, fail-safe cable retention, inspection intervals |
| Gas spring leak or temperature drift | Seal wear, ambient change | Periodic force check, temperature compensation in control |
| Drift of a balanced arm | Neutral equilibrium with small residual | Brakes engaged at rest, stiction margin, residual below friction threshold |
| Pinch and crush hazards | Stored energy released during service | Lock-out and pinning procedures before maintenance |
| Software-dependent fall | Active compensation lost on fault | Brakes that engage on power loss, hybrid passive base balance |

**Example: payload release**

If the arm in the worked example loses its 2 kg payload while a spring balancer tuned for 1.75 kg·m remains, the net upward torque at the horizontal pose is $17.17 - 7.36 \approx 9.81$ N·m. Using the link inertia of $3 \times 0.25^2 = 0.1875$ kg·m² (point-mass idealization), the initial angular acceleration is

$$\alpha = \frac{9.81}{0.1875} \approx 52\ \text{rad/s}^2$$

Such an acceleration can bring the arm to hazardous speed quickly. The risk assessment should consider this case and address it with stops, damping, or control.

Stored-energy hazards belong in the machine risk assessment. Robot and machinery safety standards such as ISO 12100 (risk assessment) and the ISO 10218 series (industrial robots) apply, and collaborative-operation requirements follow ISO/TS 15066 or its successor material. Check the current editions and the requirements that apply to the product.

### Design Workflow

1. **Define the load envelope:** minimum and maximum payload, payload COM location, mounting orientation, and the full workspace.
2. **Compute the gravity vector** $\mathbf{g}(\mathbf{q})$ over the workspace for the nominal and extreme payloads.
3. **Choose the compensation strategy** using the decision flow, based on payload variability, inertia budget, speed, power, and safety requirements.
4. **Size the compensator:** counterweight from the first moment, spring rate and geometry from the balance condition, or cylinder bore and pressure from the force balance.
5. **Evaluate the residual** $\eta$ over the workspace and payload range, including real-spring free length, gas-spring progression, friction, and temperature.
6. **Check dynamics:** recompute inertia, natural frequencies, and acceleration torques with the compensator included.
7. **Resolve interfaces:** mounting loads, spring preload procedure, adjustment range, and service access.
8. **Test and calibrate:** measure the residual torque map on a prototype and tune geometry or feed-forward parameters.

### Verification and Testing

- **Residual torque map:** with the arm at several poses, measure the holding torque (from motor current or a joint torque sensor) with the balancer active. Plot residual against pose to find the worst case.
- **Brake-release drift test:** release the brakes at several poses and observe whether the arm moves. Record the direction, which shows over- or under-compensation.
- **Payload sweep:** repeat with the minimum, nominal, and maximum payloads.
- **Temperature sweep:** for gas springs, repeat across the specified temperature range.
- **Cycle test:** run the arm through its working cycle for a defined number of cycles, then re-measure the residual to detect spring fatigue, cable stretch, and friction changes.
- **Acceptance criterion:** state the allowed residual as a percentage of maximum gravity torque, and document the measurement method.

### Common Pitfalls

- **Balancing only one joint:** a distal balancer does not relieve the proximal joints, which still carry the weight of the whole distal chain.
- **Ignoring the inertia increase from counterweights:** acceleration torque and natural frequency suffer.
- **Using a real spring as if it were zero-free-length:** the residual can be large at the ends of the range.
- **Tuning for the nominal payload only:** any deviation leaves residual torque, so the payload range needs explicit treatment.
- **Forgetting temperature in gas springs:** balance shifts with ambient conditions.
- **Relying on active compensation as a safety function:** drive or software faults remove it entirely.
- **Ignoring friction in the identification:** unmodeled Coulomb friction biases static torque measurements, so average opposite approach directions.
- **Underestimating payload-release behavior:** a well-balanced arm becomes strongly unbalanced when the payload leaves.
- **Neglecting service procedures:** spring-loaded balancers can release stored energy during disassembly.

### Design Review Checklist

| Area | Question |
| --- | --- |
| Load envelope | Are payload range, COM location, and mounting orientation defined? |
| Gravity model | Has the gravity vector been computed across the workspace for the extreme payloads? |
| Strategy | Was the method chosen using payload variability, inertia, power, and safety needs? |
| Balance condition | Is the counterweight moment, spring condition $k a b = M g$, or cylinder force balance documented? |
| Real-spring effects | Are free length, preload, and fatigue life accounted for? |
| Residual | Is the residual ratio computed over the workspace and payload range, with an acceptance limit? |
| Dynamics | Were inertia, natural frequency, and acceleration torque rechecked with the compensator? |
| Temperature | Is gas-spring force variation across the temperature range acceptable? |
| Payload release | Is the arm's behavior on sudden payload loss analyzed and mitigated? |
| Failure modes | Do spring, cable, or gas failures leave a safe state? |
| Brakes | Do brakes engage on power loss regardless of the compensation method? |
| Service | Are lock-out and preload release procedures defined for maintenance? |
| Verification | Are residual map, drift test, payload sweep, and cycle test planned? |

### Standards and References

- ISO 12100: general principles for risk assessment and risk reduction.
- ISO 10218 series: safety requirements for industrial robots and robot systems.
- ISO/TS 15066: collaborative robot safety (check for its current status and successor documents).
- Takegaki, M. and Arimoto, S., 1981: PD control with gravity compensation for manipulators.
- Herder, J. L., *Energy-free Systems: Theory, Conception and Design of Statically Balanced Spring Mechanisms* (Delft University of Technology, 2001).
- Arakelian, V., "Gravity compensation in robotics", *Advanced Robotics* (2016): a survey of balancing methods.
- Siciliano, Sciavicco, Villani, and Oriolo, *Robotics: Modelling, Planning and Control*: manipulator dynamics and gravity-compensated control.

Behavior of specific springs, gas units, drives, and sensors varies with manufacturer, temperature, and wear. Verify numerical values against datasheets and current standards, and confirm balance performance by test.

**Conclusion**

Gravity compensation reduces the actuator burden of holding weight, and the right method follows from payload variability, inertia limits, speed, power, and safety. Counterweights are simple and exact for one payload but add inertia. Zero-free-length springs and cam-based balancers add little inertia, but need precise geometry and are tuned for one payload. Gas and pneumatic balancers suit linear axes and compact packaging, with sensitivity to stroke and temperature. Active compensation adapts to payload, but depends on software and drive health. A hybrid of passive nominal balance plus active residual compensation often gives the best compromise. Whatever the method, the residual torque map, payload-release behavior, and failure modes must be analyzed and tested, since a balanced arm sits in neutral equilibrium and stores energy that can be released suddenly.

**Related Topics**

- Static Balancing of Linkages and Principal Vector Methods
- Spring Mechanism Design and Zero-Free-Length Spring Implementation
- Cam Profile Synthesis for Torque Compensation
- Gas Spring and Pneumatic Balancer Selection
- Manipulator Dynamics and Gravity Vector Derivation
- Dynamic Parameter Identification and Payload Estimation
- Force-Torque Sensor Calibration and Gravity Compensation
- Series Elastic and Variable Stiffness Actuators
- Hand Guiding and Kinesthetic Teaching Control
- Brake Selection and Fail-Safe Joint Design
- Counterbalance Design for Mobile Manipulators
- Center of Mass and Stability Margins in Legged and Aerial Robots
- Risk Assessment for Stored-Energy Hazards in Robot Mechanisms