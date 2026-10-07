## Multibody Dynamics Simulation of Grippers


### Scope and Definitions

**Multibody dynamics (MBD)** is the simulation of motion and force in a system of interconnected bodies. The bodies are usually rigid, sometimes flexible, and they are linked by joints, constraints, contacts, springs, and actuators. For a **gripper**, an MBD model predicts how the mechanism moves, how input force turns into grip force, how the fingers meet the part, and whether the part stays in hand while the robot moves.

Terms used throughout:

- **Generalized coordinates $\mathbf{q}$:** the variables that describe the configuration of the system.
- **Degrees of freedom (DOF):** the number of independent motions the system can perform.
- **Joint:** a constraint between two bodies that removes some relative motions (revolute, prismatic, and so on).
- **Contact:** a force interaction that exists only while bodies touch, with a normal component and a friction component.
- **Force closure:** a grasp state in which the contact forces, within their friction limits, can resist any external wrench on the part.
- **Equivalent mass and inertia:** the mass and rotational inertia properties of each body, taken from CAD, that drive the dynamics.
- **End-effector payload:** the combined mass of the tool and the part carried by the robot flange.

**Key Points**

- MBD fills the gap between static calculations (which ignore motion) and structural FEA (which usually needs loads as inputs). It produces the **time histories of force** that those other analyses need.
- Contact and friction dominate gripper behavior, and they are the least certain parts of the model. Their parameters should be measured or calibrated, not assumed.
- Software architectures, solver defaults, and contact formulations differ between packages and versions. Treat tool-specific behavior in this reference as a pattern and confirm it in the documentation of the tool you use.

---

### What MBD Answers for Grippers

| Engineering Question | MBD Output | Typical Decision |
| --- | --- | --- |
| How does actuator force turn into grip force? | Force transmission ratio versus finger position | Wedge angle, lever ratio, actuator size |
| How long does closing take, and how hard do the fingers hit? | Closing time, impact velocity, peak contact force | Speed regulation, pad stiffness, flow control |
| Will the part slip when the robot accelerates? | Slip distance versus acceleration profile | Grip force, pad material, robot motion limits |
| Does the part swing, rotate, or tilt in the grip? | Part pose history in the hand | Finger geometry, number of contacts |
| What loads act in the joints and guides? | Reaction forces and moments over time | Bearing selection, input to structural FEA |
| Does a flexible finger change the grip? | Grip force and displacement with finger compliance | Finger stiffness, flexible-body modeling |
| What happens on loss of air or power? | Part retention and release behavior | Fail-safe mechanism selection |
| How does the controller interact with the mechanism? | Closed-loop response with sensors and valves | Control tuning, sensor placement |
| Which design variants are robust to uncertainty? | Statistical or sensitivity results | Parameter ranges to test physically |

---

### Workflow Overview

```mermaid
flowchart TD
    A["Define questions, scenarios, and metrics"] --> B["Import CAD, simplify, extract mass properties"]
    B --> C["Define bodies, joints, and kinematic constraints"]
    C --> D["Check degrees of freedom and kinematic range"]
    D --> E["Add actuator and transmission models"]
    E --> F["Add contacts, friction, and pad compliance"]
    F --> G["Set integrator, step size, and tolerances"]
    G --> H["Run scenarios: close, hold, move, release, fault"]
    H --> I["Post-process: forces, slip, timing, reactions"]
    I --> J{"Verification checks pass?"}
    J -- "No" --> C
    J -- "Yes" --> K["Calibrate against measurements"]
    K --> L{"Metrics meet criteria?"}
    L -- "No" --> M["Modify design or parameters"]
    M --> B
    L -- "Yes" --> N["Export loads to FEA, release model to digital twin"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" role="img" aria-labelledby="mbd-title">
<title id="mbd-title">Gripper Multibody Model Topology (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#f8f9fa" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#212529">Gripper Multibody Model Topology (svg_diagram)</text>
<rect x="280" y="50" width="200" height="40" fill="#868e96" stroke="#343a40" stroke-width="2" />
<text x="300" y="75" font-family="sans-serif" font-size="13" fill="#ffffff">Ground (fixed to flange)</text>
<rect x="330" y="140" width="100" height="40" fill="#74c0fc" stroke="#1971c2" stroke-width="2" />
<text x="342" y="165" font-family="sans-serif" font-size="13" fill="#212529">Piston + wedge</text>
<rect x="120" y="140" width="110" height="40" fill="#b2f2bb" stroke="#2b8a3e" stroke-width="2" />
<text x="147" y="165" font-family="sans-serif" font-size="13" fill="#212529">Finger L</text>
<rect x="530" y="140" width="110" height="40" fill="#b2f2bb" stroke="#2b8a3e" stroke-width="2" />
<text x="557" y="165" font-family="sans-serif" font-size="13" fill="#212529">Finger R</text>
<rect x="310" y="280" width="140" height="50" fill="#ffd43b" stroke="#e67700" stroke-width="2" />
<text x="318" y="303" font-family="sans-serif" font-size="13" fill="#212529">Workpiece</text>
<text x="318" y="320" font-family="sans-serif" font-size="11" fill="#212529">free joint, 6 DOF</text>
<line x1="350" y1="90" x2="350" y2="140" stroke="#1971c2" stroke-width="3" />
<text x="228" y="120" font-family="sans-serif" font-size="12" fill="#1971c2">prismatic (guide)</text>
<polyline points="280,70 175,70 175,140" fill="none" stroke="#2b8a3e" stroke-width="3" />
<text x="60" y="108" font-family="sans-serif" font-size="12" fill="#2b8a3e">prismatic (jaw guide)</text>
<polyline points="480,70 585,70 585,140" fill="none" stroke="#2b8a3e" stroke-width="3" />
<text x="595" y="108" font-family="sans-serif" font-size="12" fill="#2b8a3e">prismatic (jaw guide)</text>
<line x1="230" y1="160" x2="330" y2="160" stroke="#7048e8" stroke-width="3" stroke-dasharray="6 3" />
<text x="236" y="152" font-family="sans-serif" font-size="11" fill="#7048e8">wedge contact</text>
<line x1="430" y1="160" x2="530" y2="160" stroke="#7048e8" stroke-width="3" stroke-dasharray="6 3" />
<text x="440" y="152" font-family="sans-serif" font-size="11" fill="#7048e8">wedge contact</text>
<line x1="175" y1="180" x2="315" y2="290" stroke="#e03131" stroke-width="2" stroke-dasharray="3 3" />
<line x1="585" y1="180" x2="445" y2="290" stroke="#e03131" stroke-width="2" stroke-dasharray="3 3" />
<text x="130" y="248" font-family="sans-serif" font-size="12" fill="#e03131">pad contact: normal + friction</text>
<text x="470" y="248" font-family="sans-serif" font-size="12" fill="#e03131">pad contact: normal + friction</text>
<line x1="410" y1="95" x2="410" y2="136" stroke="#c92a2a" stroke-width="4" />
<polygon points="410,140 402,126 418,126" fill="#c92a2a" />
<text x="422" y="116" font-family="sans-serif" font-size="12" fill="#c92a2a">F_in (pneumatic)</text>
<line x1="40" y1="372" x2="80" y2="372" stroke="#212529" stroke-width="3" />
<text x="88" y="376" font-family="sans-serif" font-size="12" fill="#212529">joint (kinematic constraint)</text>
<line x1="280" y1="372" x2="320" y2="372" stroke="#e03131" stroke-width="2" stroke-dasharray="3 3" />
<text x="328" y="376" font-family="sans-serif" font-size="12" fill="#212529">contact (unilateral force)</text>
<text x="540" y="376" font-family="sans-serif" font-size="11" fill="#495057">Schematic, not to scale</text>
</svg>

---

### Modeling the Mechanism

#### Bodies and Mass Properties

- Represent each moving part (piston, wedge, fingers, levers, links, pads, and the held workpiece) as a body with mass, center of mass, and inertia tensor taken from CAD.
- Lump small or fixed-together parts (screws, brackets, sensors) into the body they attach to, so the model stays small and fast.
- Verify the total mass and center of mass against CAD before simulating, because errors here propagate into every force result.

#### Joints and Degrees of Freedom

| Joint | DOF | Gripper Use |
| --- | --- | --- |
| Revolute | 1 | Lever and scissor pivots, angular jaws |
| Prismatic | 1 | Pistons, parallel jaw guides |
| Cylindrical | 2 | Rotating and sliding shafts |
| Spherical | 3 | Ball joints in adaptive fingers |
| Planar | 3 | Constrained motion on a plane |
| Fixed (weld) | 0 | Rigidly attached bodies |
| Free | 6 | The workpiece before and after grasp |
| Higher pair (cam, wedge, gear contact) | 1 or 2 constraints, depending on type | Wedge-driven and cam-driven jaws |

The **Grübler–Kutzbach count** estimates the mobility $M$ of the mechanism. For a planar mechanism with $n$ bodies (including ground), $j_1$ one-DOF joints, and $j_2$ two-DOF joints:

$$M = 3\,(n-1) - 2\,j_1 - j_2$$

For a spatial mechanism with $j$ joints, where joint $i$ allows $f_i$ DOF:

$$M = 6\,(n-1) - \sum_{i=1}^{j}\left(6 - f_i\right)$$

**Example.** A wedge-driven parallel gripper has four bodies (ground, piston, left finger, right finger), three prismatic joints, and two wedge contacts that act as higher pairs. The planar count is $M = 3(4-1) - 2(3) - 2 = 1$. One DOF means one actuator fully determines the motion, which is the intended behavior. The count does not detect redundant constraints that cancel out, so also inspect the solver's constraint diagnostics.

#### Coordinates and Constraints

MBD formulations use either **minimal (joint) coordinates**, where each joint's DOFs are the variables and constraints are built in, or **maximal (Cartesian) coordinates**, where every body has six coordinates and constraint equations are added. Maximal coordinates are simple to set up for arbitrary topologies, and minimal coordinates give smaller systems for tree-like structures.

---

### Equations of Motion

With constraints $\boldsymbol{\Phi}(\mathbf{q},t) = \mathbf{0}$, generalized forces $\mathbf{Q}$, mass matrix $\mathbf{M}(\mathbf{q})$, constraint Jacobian $\boldsymbol{\Phi}_{\mathbf{q}}$, and Lagrange multipliers $\boldsymbol{\lambda}$ (the constraint forces):

$$\mathbf{M}(\mathbf{q})\,\ddot{\mathbf{q}} + \boldsymbol{\Phi}_{\mathbf{q}}^{\top}\boldsymbol{\lambda} = \mathbf{Q}(\mathbf{q},\dot{\mathbf{q}},t)$$

Differentiating the constraints twice gives the acceleration-level constraint, with $\boldsymbol{\gamma}$ collecting the velocity-dependent terms:

$$\boldsymbol{\Phi}_{\mathbf{q}}\,\ddot{\mathbf{q}} = \boldsymbol{\gamma}$$

Together these form a linear system solved at each time step:

$$\begin{bmatrix}\mathbf{M} & \boldsymbol{\Phi}_{\mathbf{q}}^{\top}\\ \boldsymbol{\Phi}_{\mathbf{q}} & \mathbf{0}\end{bmatrix}\begin{bmatrix}\ddot{\mathbf{q}}\\ \boldsymbol{\lambda}\end{bmatrix} = \begin{bmatrix}\mathbf{Q}\\ \boldsymbol{\gamma}\end{bmatrix}$$

This is a differential-algebraic equation (DAE) system. Integrating only the acceleration-level constraint lets position and velocity constraint errors drift. Common remedies are **Baumgarte stabilization**, which replaces the acceleration constraint with a damped version

$$\ddot{\boldsymbol{\Phi}} + 2\alpha\,\dot{\boldsymbol{\Phi}} + \beta^{2}\boldsymbol{\Phi} = \mathbf{0},$$

**coordinate projection** (re-projecting positions and velocities onto the constraint manifold), and **index reduction** formulations. The stabilization parameters $\alpha$ and $\beta$ are problem dependent. Too large a value makes the system stiff, and too small a value leaves drift.

---

### Contact and Friction

#### Normal Contact

**Penalty (compliant) contact** represents the contact as a spring-damper that acts while the penetration $\delta$ is positive. The Hunt–Crossley form is widely used because it has a damping that scales with penetration and avoids a force jump at first touch:

$$F_n = k\,\delta^{\,n_e} + \chi\,\delta^{\,n_e}\,\dot{\delta}, \qquad \chi = \frac{3\,(1-e)\,k}{2\,\dot{\delta}^{(-)}} \;\;\text{for } n_e = \tfrac{3}{2}$$

where $e$ is the coefficient of restitution and $\dot{\delta}^{(-)}$ is the approach speed at first contact. Other formulations (for example Lankarani–Nikravesh) use different damping expressions.

For a sphere pressed on a plane, Hertz theory suggests the stiffness for $n_e = 3/2$:

$$F = \tfrac{4}{3}\,E^{*}\sqrt{R}\;\delta^{3/2}, \qquad \frac{1}{E^{*}} = \frac{1-\nu_1^{2}}{E_1} + \frac{1-\nu_2^{2}}{E_2}$$

with effective radius $R$. Pads are rarely ideal Hertzian contacts, so use this as a starting estimate and calibrate against a measured force-displacement curve.

**Energy check for an undamped impact.** A mass $m$ approaching at speed $v_0$ and compressing a Hertz spring reaches a maximum penetration and force of:

$$\tfrac{1}{2}\,m\,v_0^{2} = \tfrac{2}{5}\,k\,\delta_{max}^{5/2} \;\;\Rightarrow\;\; \delta_{max} = \left(\frac{5\,m\,v_0^{2}}{4\,k}\right)^{2/5}, \qquad F_{max} = k\,\delta_{max}^{3/2}$$

This closed form is a useful verification test for any contact implementation.

**Rigid (complementarity) contact** uses an unknown contact impulse or force $\lambda_n$ that is non-negative and acts only when the gap $g(\mathbf{q})$ is zero:

$$0 \le \lambda_n \;\perp\; g(\mathbf{q}) \ge 0$$

Time-stepping schemes solve a complementarity problem at each step, so no artificial stiff spring is needed and larger steps are possible. The costs are a more complex solver and approximations (such as a polyhedral friction cone).

#### Tangential Friction

The Coulomb friction cone restricts the tangential force $\boldsymbol{\lambda}_t$ by the normal force:

$$\left\lVert \boldsymbol{\lambda}_t \right\rVert \le \mu\,\lambda_n$$

with the force opposing the sliding direction when slipping. Practical models include the following.

| Model | Behavior | Caution |
| --- | --- | --- |
| Regularized Coulomb, $F_t = -\mu F_n\tanh(v_s/v_{\epsilon})$ | Smooth, simple | Allows creep at any tangential load, because a held part always moves slightly. Smaller $v_{\epsilon}$ reduces creep and makes the equations stiffer |
| Spring-slider (elasto-plastic) | Tangential spring until the Coulomb limit, then slip | Captures stiction as small pre-sliding displacement. Needs a tangential stiffness estimate |
| Stribeck, $\mu(v) = \mu_k + (\mu_s-\mu_k)e^{-(\lvert v\rvert/v_{St})^{\delta_S}}$ | Friction falls from static to kinetic value with speed | Needs identified parameters and can cause stick-slip chatter |
| Complementarity Coulomb | Exact stick and slip within the cone | Solver-dependent approximations of the cone |

**Pad-specific effects.** Soft pads create a finite contact patch that grows with force, which adds **torsional friction** (resistance to twisting about the contact normal) and affects how a cylinder or a tilted part rotates in the grip. Many engines model only point contacts with sliding friction unless a patch or torsional model is enabled. [Unverified: support for patch friction and rolling resistance differs between simulation packages.]

#### Parameter Identification

| Parameter | Measurement | Notes |
| --- | --- | --- |
| Static friction coefficient | Tilt test: $\mu_s = \tan\theta_{slip}$ for the angle at which a part starts to slide on the pad | Repeat on clean and contaminated surfaces, and across the real pressure range |
| Kinetic friction coefficient | Constant-velocity pull test with a force sensor | Speed dependence matters for stick-slip |
| Contact stiffness | Force-displacement curve from compressing the pad on the part | Use a power law fit for $k$ and $n_e$ |
| Restitution and damping | Drop or pendulum test, measuring rebound speed | Calibrate $e$ or $\chi$ directly |
| Mass properties | Scale and pendulum or bifilar tests | Compare with CAD |
| Actuator behavior | Pressure traces, force sensor, position sensor | Calibrate flow, friction, and delay |

[Unverified: published friction coefficients for pad materials vary widely with surface, contamination, and pressure, so avoid generic values for design decisions.]

---

### Actuators and Transmissions

#### Kinematic Force Transmission

For a lossless mechanism, **virtual work** gives the ratio between input and output force. If an input force $F_{in}$ moves through a virtual displacement $\delta x_{in}$ while the grip force $F_g$ acts through the finger displacement $\delta s$:

$$F_{in}\,\delta x_{in} = 2\,F_g\,\delta s \;\;\Rightarrow\;\; F_g = \frac{F_{in}}{2}\,\frac{\delta x_{in}}{\delta s}$$

For a symmetric wedge with half-angle $\alpha$ (between the wedge face and the piston axis), the finger moves $\tan\alpha$ per unit of piston travel. The ideal grip force per finger and the effective force with a mechanical efficiency $\eta$ are:

$$F_g = \frac{F_{in}}{2\tan\alpha}, \qquad F_{g,eff} = \eta\,\frac{F_{in}}{2\tan\alpha}$$

A smaller wedge angle increases force and reduces finger stroke. Friction in the guides and on the wedge faces sets $\eta$, and an MBD model computes it from the friction coefficients instead of assuming it.

**Example**

```python
import math

p, bore, stroke, eta = 0.5e6, 0.020, 0.020, 0.8     # Pa, m, m, efficiency
A = math.pi * bore**2 / 4
F_in = p * A
print(f"piston force = {F_in:.2f} N")
for alpha in (10, 20, 30):
    t = math.tan(math.radians(alpha))
    F_ideal = F_in / (2 * t)
    print(f"alpha={alpha:2d} deg: finger force ideal={F_ideal:7.2f} N, "
          f"with eta={eta}: {eta * F_ideal:7.2f} N, finger travel={stroke * t * 1e3:5.2f} mm")
```

**Output**

```text
piston force = 157.08 N
alpha=10 deg: finger force ideal= 445.42 N, with eta=0.8:  356.34 N, finger travel= 3.53 mm
alpha=20 deg: finger force ideal= 215.79 N, with eta=0.8:  172.63 N, finger travel= 7.28 mm
alpha=30 deg: finger force ideal= 136.03 N, with eta=0.8:  108.83 N, finger travel=11.55 mm
```

**Interpretation**

- The ideal numbers conserve energy: for 20°, two fingers at 215.79 N moving 7.28 mm each absorb the same 3.14 J that the piston delivers over its 20 mm stroke at 157.08 N.
- Halving the wedge angle roughly doubles the force and halves the finger stroke, so the angle trades force against opening range.
- The efficiency of 0.8 is an assumption. An MBD model with guide and wedge friction predicts it as a function of position, speed, and load.

#### Pneumatic Actuators

A pneumatic cylinder is modeled by the piston dynamics and by the pressures in its two chambers. With chamber areas $A_A$ and $A_B$, friction force $F_{fr}$, and external load $F_{ext}$:

$$m\,\ddot{x} = p_A A_A - p_B A_B - F_{fr} - F_{ext}$$

For a chamber of volume $V$ with a perfect gas, adiabatic behavior (heat ratio $\kappa$, gas constant $R$, temperature $T$), and net mass flow $\dot{m}$, the pressure follows:

$$\dot{p} = \frac{\kappa}{V}\left(R\,T\,\dot{m} - p\,\dot{V}\right)$$

Valve and tubing flow is commonly described by the **ISO 6358** model with sonic conductance $C$, critical pressure ratio $b$, upstream and downstream absolute pressures $p_1$ and $p_2$, and reference density $\rho_0$ and temperature $T_0$:

$$\dot{m} = C\rho_0 p_1\sqrt{\tfrac{T_0}{T_1}}\;\;\text{for } \tfrac{p_2}{p_1}\le b, \qquad \dot{m} = C\rho_0 p_1\sqrt{\tfrac{T_0}{T_1}}\sqrt{1-\left(\tfrac{p_2/p_1 - b}{1-b}\right)^{2}}\;\;\text{for } \tfrac{p_2}{p_1}> b$$

The values of $C$ and $b$ come from the manufacturer's data or a flow test. Tubing volume between valve and cylinder adds delay and affects closing time.

#### Electric Actuators

For a motor driving a lead screw with lead $\ell$, efficiency $\eta$, and motor torque $\tau$, the axial force and the equivalent translating mass (including rotating inertia $J_{rot}$ at the screw) are:

$$F = \frac{2\pi\,\eta\,\tau}{\ell}, \qquad m_{eq} = m_{load} + J_{rot}\left(\frac{2\pi}{\ell}\right)^{2}$$

With a gearbox of speed ratio $N$ (motor speed over output speed), the motor rotor inertia $J_m$ appears at the output as $N^2 J_m$. Model the motor torque limit, current limit, and control loop, because electric grippers often saturate during fast closing.

---

### Grasp Mechanics and Slip

A set of contact forces $\mathbf{f}$ exerts a wrench $\mathbf{w}$ on the part through the grasp matrix $\mathbf{G}$:

$$\mathbf{w} = \mathbf{G}\,\mathbf{f}$$

Each contact force must lie inside its friction cone, whose half-angle is $\theta_c = \arctan\mu$. For $\mu = 0.4$, the half-angle is about 21.8°. A grasp has force closure if contact forces inside the cones can balance any external wrench.

For a two-pad antipodal friction grip, the minimum normal force per pad that prevents slip against gravity and a robot acceleration $a$ (applied in the worst direction) is:

$$N_{min} = \frac{m\,(g + a)}{2\mu}$$

This is a static criterion. MBD adds the dynamics: pad compliance, impact transients, time-varying acceleration, part rotation, and the load shifts when robot motion changes direction.

**Example: Slip under a Robot Acceleration Pulse**

The model below represents a 0.8 kg part held between two pads with friction coefficient 0.4. It uses a tangential spring-slider contact and semi-implicit time stepping. The robot accelerates upward at 5 m/s² (a 10 ms ramp, a 100 ms hold, and a 10 ms ramp down). The simulation runs in the finger frame, so the acceleration appears as an added downward inertial force on the part.

```python
import math

def simulate(N, mu=0.4, m=0.8, g=9.81, a_pk=5.0, kt=5e4, ct=150.0, dt=1e-5, t_end=0.8):
    Fc = 2 * mu * N                  # friction capacity of two pads
    y, v = 0.0, 0.0                  # part position and velocity relative to the fingers
    ya = m * g / kt                  # spring anchor: spring force balances gravity at t=0
    ya0, y_min, t = ya, 0.0, 0.0

    def a_r(t):                      # robot acceleration profile
        t_on, t_ramp, t_hold = 0.10, 0.01, 0.10
        if t < t_on: return 0.0
        if t < t_on + t_ramp: return a_pk * (t - t_on) / t_ramp
        if t < t_on + t_ramp + t_hold: return a_pk
        if t < t_on + 2 * t_ramp + t_hold:
            return a_pk * (1 - (t - t_on - t_ramp - t_hold) / t_ramp)
        return 0.0

    for _ in range(int(t_end / dt)):
        z = y - ya
        F = -kt * z - ct * v         # tangential spring-damper force on the part
        if abs(F) > Fc:              # Coulomb limit reached: anchor slips
            F = math.copysign(Fc, F)
            ya = y + F / kt
        acc = (F - m * g - m * a_r(t)) / m
        v += acc * dt
        y += v * dt
        y_min = min(y_min, y)
        t += dt
    return (ya0 - ya) * 1e3, y_min * 1e3

N_min = 0.8 * (9.81 + 5.0) / (2 * 0.4)
print(f"analytic minimum pad force N_min = {N_min:.2f} N")
for N in (20.0, 14.0, 12.0):
    slip, ymin = simulate(N)
    print(f"N={N:5.1f} N: net slip={slip:8.3f} mm, peak downward displacement={-ymin:8.3f} mm")
```

**Output**

```text
analytic minimum pad force N_min = 14.81 N
N= 20.0 N: net slip=   0.000 mm, peak downward displacement=   0.097 mm
N= 14.0 N: net slip=   6.449 mm, peak downward displacement=   6.516 mm
N= 12.0 N: net slip=  38.450 mm, peak downward displacement=  38.485 mm
```

**Interpretation**

- At 20 N per pad (above the 14.81 N threshold), the part does not slip. It deflects 0.097 mm because of the tangential contact compliance and then returns, which is the pre-sliding behavior of the spring-slider model.
- At 14 N, only 5% below the static threshold, the part slips 6.4 mm. At 12 N, it slips 38 mm, which would be a drop in most grippers. The slip distance rises steeply as the force falls below the threshold, so a static margin matters.
- The model is illustrative. The tangential stiffness ($5\times10^4$ N/m) and damping are assumed values, and they must be calibrated on the real pad and part.

---

### Closing Dynamics and Impact

The fingers do not meet the part at the actuator's steady-state force. They accelerate across the approach gap and hit the part at a speed that depends on actuator force, finger mass, and gap, then rebound or settle. The impact sets the peak contact force, which can damage delicate parts and cause the part to shift before the grip is established.

**Example: Contact Model Verification and Actuator Overshoot**

The model treats a 0.2 kg effective finger mass approaching a fixed part at 0.1 m/s, with a pad stiffness of $2\times10^{6}$ N/m$^{3/2}$ and Hunt–Crossley contact.

```python
import numpy as np
from scipy.integrate import solve_ivp

k, nexp, m, v0 = 2e6, 1.5, 0.2, 0.10

def run(e, Fa):
    chi = 0.0 if e >= 1 else 3 * (1 - e) * k / (2 * v0)
    def force(d, dv):
        if d <= 0: return 0.0
        return max(k * d**nexp + chi * d**nexp * dv, 0.0)
    def rhs(t, s):
        d, dv = s
        return [dv, (Fa - force(d, dv)) / m]
    def liftoff(t, s): return s[0]
    liftoff.terminal = True
    liftoff.direction = -1
    sol = solve_ivp(rhs, [0, 0.05], [-0.001, v0], max_step=2e-5, rtol=1e-9, atol=1e-12,
                    events=liftoff if Fa == 0 else None)
    d, dv = sol.y
    Fs = np.array([force(di, vi) for di, vi in zip(d, dv)])
    return Fs.max(), d.max(), dv[-1], Fs[-1]

d_an = (5 * m * v0**2 / (4 * k))**0.4
print(f"analytic undamped: d_max={d_an*1e3:.4f} mm, F_max={k*d_an**1.5:.3f} N")
Fp, dm, vend, _ = run(1.0, 0.0)
print(f"sim e=1.0: F_peak={Fp:.3f} N, d_max={dm*1e3:.4f} mm, rebound v={-vend:.4f} m/s")
Fp, dm, vend, _ = run(0.5, 0.0)
print(f"sim e=0.5: F_peak={Fp:.3f} N, d_max={dm*1e3:.4f} mm, rebound v={-vend:.4f} m/s")
Fp, dm, vend, Fend = run(0.5, 30.0)
print(f"sim e=0.5 with 30 N actuator: F_peak={Fp:.2f} N, final F={Fend:.2f} N, "
      f"steady pen analytic={(30/k)**(2/3)*1e3:.4f} mm")
```

**Output**

```text
analytic undamped: d_max=0.2746 mm, F_max=9.103 N
sim e=1.0: F_peak=9.103 N, d_max=0.2746 mm, rebound v=0.1000 m/s
sim e=0.5: F_peak=8.223 N, d_max=0.2350 mm, rebound v=0.0663 m/s
sim e=0.5 with 30 N actuator: F_peak=115.82 N, final F=30.00 N, steady pen analytic=0.6082 mm
```

**Interpretation**

- With no damping ($e = 1$), the simulation reproduces the closed-form peak force (9.103 N) and penetration (0.2746 mm), and the finger rebounds at its approach speed. This is a verification test of the contact implementation.
- With the damping coefficient set for $e = 0.5$, the finger rebounds at 0.0663 m/s, a ratio of about 0.66 and not 0.5. The Hunt–Crossley damping expression approximates the target restitution reasonably only for high restitution, so calibrate $\chi$ against a measured rebound for soft or lossy pads.
- With a constant 30 N actuator force across a 1 mm gap, the finger gains speed before impact. The peak force is 115.82 N, about 3.9 times the 30 N steady grip force, and the force then settles at 30.00 N. Peak contact force is therefore a dynamic quantity that a static grip calculation does not capture. In this simplified run, the damping coefficient still uses the nominal 0.1 m/s approach speed and not the actual (higher) impact speed.

---

### Flexible Bodies and Compliance

Rigid-body models miss the elastic deflection of fingers, thin links, and printed parts. Options include the following.

- **Lumped compliance:** split a finger into rigid segments joined by torsional spring-dampers. It is cheap and captures the first bending mode.
- **Modal flexible bodies:** import an FEA model reduced by a method such as Craig–Bampton, which expresses displacement through constraint modes (static response to interface motion, $\boldsymbol{\Psi}_c$) and fixed-interface normal modes ($\boldsymbol{\Phi}_k$):

$$\mathbf{u} = \begin{bmatrix}\boldsymbol{\Psi}_c & \boldsymbol{\Phi}_k\end{bmatrix}\begin{bmatrix}\mathbf{u}_b\\ \boldsymbol{\eta}\end{bmatrix}$$

- **Full nonlinear FEA coupling:** needed for soft fingers with large deformations, usually run as a separate FEA or reduced-order model because rigid-body MBD does not represent hyperelastic soft pads and soft pneumatic actuators well.

Use flexibility when the finger's first natural frequency is not far above the frequencies in the motion and impact, or when deflection matters to the grip force. [Inference: if the first mode is many times higher than the dominant excitation, a rigid model is often adequate. The ratio that counts as adequate depends on the accuracy required.]

---

### Gripper Types and Modeling Approach

| Gripper Type | Mechanism Modeling | Contact and Other Modeling Notes |
| --- | --- | --- |
| Parallel jaw (wedge, rack-and-pinion, lever) | Prismatic guides, wedge or gear contacts, one actuator | Pad contacts with friction, guide friction sets efficiency |
| Angular or scissor | Revolute pivots with linkage | Grip force varies with jaw angle and offset |
| Three-finger centric | Symmetric fingers with a shared drive | Check force balance and part centering |
| Underactuated adaptive finger | Link chain with springs and mechanical stops | Contact sequence determines the final shape, so run many initial conditions |
| Tendon-driven | Pulleys, tendon tension, friction on routing | Stiction and tendon stretch are important |
| Vacuum cup | Cup as compliant spring and seal, flow model | Pressure-area force, leak, and cup deformation; often co-simulated with a flow model |
| Soft pneumatic | Reduced-order or FEA-based | Rigid MBD is usually not sufficient |
| Magnetic | Force as a function of gap and part thickness | Use a measured or computed force map as a field force |

---

### Integration and Solver Settings

| Setting or Method | Use | Notes |
| --- | --- | --- |
| Explicit Runge–Kutta (variable step) | Smooth, non-stiff motion | Stiff contact needs very small steps |
| Implicit or stiff solvers (BDF, Radau, generalized-α) | Stiff contact, flexible bodies | Slower per step, with larger stable steps |
| Semi-implicit (symplectic) Euler with small fixed step | Real-time physics engines | Simple and robust, with step-size-dependent accuracy |
| Event detection | Impact and stick-slip transitions | Locate contact onset and liftoff accurately |
| Time-stepping with complementarity | Rigid contact with many contacts | Step size sets how well impacts are resolved |

**Step size guidance.** Choose the step well below the shortest relevant period. For a contact with tangent stiffness $k_t$ and moving mass $m$, the natural period is $T = 2\pi\sqrt{m/k_t}$, and the step should resolve it with many steps per period. Check by halving the step and confirming that the peak force and slip distance change little. Contact stiffness set unrealistically high to prevent penetration forces the step to shrink, so use a physically motivated stiffness.

---

### Co-simulation and Data Exchange

```mermaid
flowchart LR
    CTRL["Gripper controller or PLC logic"] -->|"valve or motor command"| ACT["Actuator model: pneumatic circuit or motor and drive"]
    ACT -->|"force or torque"| MBD["Multibody model: bodies, joints, contacts"]
    MBD -->|"position, velocity, load"| ACT
    MBD -->|"sensor signals"| CTRL
    ROB["Robot motion profile"] -->|"base acceleration"| MBD
    MBD -->|"joint reactions, contact forces"| FEA["Structural FEA load cases"]
    MEAS["Measured data"] -->|"parameter updates"| MBD
```

- **Actuator and circuit models** (pneumatic networks, motor drives) are often built in a system-simulation tool and coupled with the MBD model by co-simulation. The Functional Mock-up Interface (FMI) standard supports exchange of models as functional mock-up units, and support differs between tools.
- **Robot motion** enters as a prescribed base acceleration or as the output of a robot simulation. Use the actual program's acceleration profile, not only the robot's rated maximum.
- **Loads to FEA:** joint reaction forces and contact forces versus time become load cases for structural analysis of fingers, brackets, and the interface plate. Use peak and fatigue-relevant load histories.
- **Controllers and sensors:** include sensor delay, noise, and valve switching behavior when closed-loop behavior matters.
- **Reinforcement learning and grasp planning in simulation** use fast physics engines with domain randomization over friction, mass, and sensor noise to prepare for the gap between simulation and the real cell. Results depend strongly on contact modeling, so validate on hardware.

---

### Verification and Validation

| Check | Type | Method |
| --- | --- | --- |
| Degrees of freedom | Verification | Compare the solver's DOF count with the Grübler–Kutzbach estimate |
| Constraint drift | Verification | Monitor constraint residuals during a long run |
| Energy balance | Verification | In a conservative run (no friction or damping), total energy stays constant within integration error |
| Impact test | Verification | Compare with the closed-form undamped impact result |
| Static equilibrium | Verification | Hold with no motion: forces balance, and no spurious drift appears |
| Step size and tolerance sensitivity | Verification | Halve the step, tighten tolerances, and compare outputs |
| Closing time and position | Validation | Compare with position sensor or high-speed video traces |
| Grip force | Validation | Compare with a force sensor between the fingers |
| Slip threshold | Validation | Move the real gripper on a robot or test rig and find the acceleration at which slip begins |
| Pressure and flow | Validation | Compare chamber pressure traces for pneumatic grippers |

**Key Points**

- Validate on **time histories** (position, force, pressure), not only on end values, because dynamic effects are the point of the simulation.
- Test sensitivity to the uncertain parameters (friction, contact stiffness, restitution, actuator efficiency). If the conclusion changes within the plausible parameter range, measure that parameter more carefully or design with a larger margin.
- Keep the model scope matched to the question. A fully detailed model is not more accurate if its parameters are not known.

---

### Metrics and Acceptance Criteria

| Metric | Why It Matters | How It Is Evaluated |
| --- | --- | --- |
| Closing and opening time | Cycle time | Time between command and reaching the target position |
| Steady grip force | Hold capacity | Force at the pads once settled |
| Peak contact force and overshoot | Part damage, shift on contact | Maximum force during closing |
| Slip distance | Placement accuracy, loss of part | Net part movement relative to fingers in the motion profile |
| Part orientation change in the grip | Placement accuracy | Rotation of the part relative to the hand |
| Joint and guide reactions | Bearing life, structural loads | Peak and fatigue-relevant loads |
| Fail-safe response | Safety | Part retention and release after loss of air or power |
| Sensitivity to parameters | Robustness | Spread of metrics across the parameter range |

Acceptance values come from the process requirement, the part's tolerance to contact force, the safety assessment, and the organization's design standards.

---

### Software Landscape

Tools used for gripper MBD include commercial multibody packages (for example Adams, RecurDyn, Simpack, Simcenter 3D Motion, SOLIDWORKS Motion), system-level tools with multibody libraries (for example Simscape Multibody and Modelica-based environments), and robotics-oriented physics engines and frameworks (for example MuJoCo, Drake, Project Chrono, PyBullet, Gazebo, and NVIDIA Isaac Sim with PhysX). Contact formulations, friction models, flexible body support, and co-simulation options differ and change between versions. Check each tool's current documentation before choosing it for a particular contact or flexibility requirement.

---

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Using generic friction and stiffness values | Slip and force predictions are unreliable | Measure on the real pad and part |
| Contact stiffness set very high | Tiny time steps, noisy forces | Use a physically motivated stiffness and check step sensitivity |
| Regularized friction with a large velocity tolerance | Artificial creep of a held part | Reduce the tolerance or use a stick-slip model, and check creep |
| Ignoring the approach gap and actuator acceleration | Underestimated impact force | Simulate the actual closing motion, not only the steady state |
| Rigid bodies where compliance matters | Wrong force and frequency | Add lumped or modal flexibility to fingers and links |
| Mass properties not checked against CAD | Wrong inertial loads | Compare mass, center of mass, and inertia |
| Single scenario or single parameter set | Overconfident conclusions | Run a set of scenarios and a sensitivity study |
| Over-constrained joints | Singular system or spurious forces | Inspect redundant constraints and use compliant or slotted joints where real parts have clearance |
| Neglecting joint clearance and backlash | Underestimated chatter and positioning error | Include clearance where the real joint has it |
| Skipping validation | Model used outside its basis | Compare with at least one measured time history |

---

### Standards and References

- **ISO 14539:** manipulating industrial robots, object handling with grasp-type grippers, vocabulary and presentation of characteristics.
- **ISO 10218-1 and ISO 10218-2:** safety requirements for industrial robots and robot systems.
- **ISO/TS 15066:** guidance for collaborative robot operation, relevant when contact forces and pressures from the gripper must be limited.
- **ISO 6358-1:** pneumatic fluid power, determination of flow-rate characteristics of components, the source of the sonic conductance and critical pressure ratio parameters.
- **ISO 4414:** pneumatic fluid power, general rules and safety requirements.
- **ISO 9409-1:** mechanical interface flange for industrial robots.
- **FMI (Functional Mock-up Interface):** a tool-independent standard for model exchange and co-simulation maintained by the Modelica Association.

Applicable editions and regional requirements vary, so confirm the current versions for the specific application.

---

### Conclusion

Multibody dynamics simulation of grippers connects the mechanism design, the actuator behavior, and the contact physics into one time-domain model. Its main outputs are the force transmission ratio, the closing and impact behavior, the slip margin under robot motion, and the load histories that feed structural analysis. A reliable model keeps a mobility check and a contact verification test, uses measured friction and stiffness values, and is validated against time-history measurements before its predictions are trusted for design decisions.

**Related Topics**

- Grasp quality metrics, force closure analysis, and grasp planning
- Contact mechanics and friction identification for gripper pads
- Pneumatic circuit modeling and valve flow characterization
- Finite element analysis of tooling structures and load transfer from MBD
- Flexible multibody dynamics and model reduction methods
- Soft robotic gripper modeling with hyperelastic finite elements
- Co-simulation with FMI for controller, actuator, and mechanism models
- Domain randomization and sim-to-real transfer for robotic grasping
- Digital twin calibration and parameter estimation for end-effectors
- Impact and collision force estimation for collaborative cell safety