## Multi Domain Physical Modeling


### Scope and Role in Robotic Systems

A robot is an interconnection of physical subsystems from different energy domains: electrical (batteries, power stages, windings), magnetic (motor flux paths, solenoids), mechanical (rigid bodies, gears, compliance, friction, contact), hydraulic or pneumatic (actuators, valves), and thermal (winding and semiconductor heating, cooling). Multi-domain physical modeling builds one coherent mathematical model of these subsystems and the energy exchanged between them. It is used to:

- size actuators, gearboxes, batteries and cooling before hardware exists;
- predict cross-domain effects that single-domain models miss (back-EMF limiting speed, winding temperature raising resistance, gearbox compliance limiting servo bandwidth);
- generate plant models for controller design, simulation and hardware-in-the-loop (HIL) testing;
- support fault injection, virtual commissioning and digital-twin workflows.

**Key Points**

- All physical domains can be described with paired **effort** and **flow** variables whose product is power. This is what makes cross-domain interconnection systematic.
- Two modeling styles dominate. *Causal* (signal-flow) models fix input/output direction by hand. *Acausal* (equation-based, network) models state physical laws and let the tool derive the computation order.
- Rigid or algebraic couplings between energy-storing elements produce **differential-algebraic equations (DAEs)**, not plain ODEs. Solving them requires structural analysis and index reduction.
- Physical time scales in one robot span many orders of magnitude (electrical ~ms, mechanical ~10 ms, thermal ~minutes), which makes multi-domain models **stiff**.
- Model fidelity must match purpose. A controller-design model, an actuator-sizing model and a HIL model differ in order, nonlinearity and computational cost.

### Energy, Power Variables and Analogies

#### Effort and Flow

Each energy port carries an **effort** $e$ and a **flow** $f$ with instantaneous power

$$P = e\,f$$

Integrating the flow gives the **generalized displacement** $q$ (with $\dot q = f$). Integrating the effort gives the **generalized momentum** $p$ (with $\dot p = e$). Stored energy is $E = \int e\,dq$ or $E = \int f\,dp$.

| Domain | Effort $e$ | Flow $f$ | Displacement $q$ | Momentum $p$ | Capacitive (C) | Inertial (I) | Resistive (R) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Electrical | Voltage $v$ | Current $i$ | Charge | Flux linkage $\lambda$ | Capacitor | Inductor | Resistor |
| Translational mechanical | Force $F$ | Velocity $v$ | Position $x$ | Linear momentum | Spring (compliance $1/k$) | Mass $m$ | Damper $b$ |
| Rotational mechanical | Torque $\tau$ | Angular velocity $\omega$ | Angle $\theta$ | Angular momentum | Torsion spring | Inertia $J$ | Rotational damper |
| Hydraulic | Pressure $P$ | Volumetric flow $Q$ | Volume | Pressure momentum | Accumulator, fluid compressibility | Fluid inertance | Orifice, laminar line |
| Thermal (pseudo) | Temperature $T$ | Heat flow rate $\dot Q$ | Heat | (none) | Thermal mass $C_{th}=mc_p$ | (none) | Thermal resistance |

**Thermal domain caveat.** In a *true* bond graph the thermal flow variable is entropy rate $\dot S = \dot Q/T$, so power $T\dot S$ equals heat flow rate and energy is conserved. In the common *pseudo* form ($T$, $\dot Q$) the product $T\dot Q$ is not power. It is convenient for network modeling but does not carry energy conservation across the port.

#### Generic Element Laws

| Element | Constitutive relation | Linear case | Behavior |
| --- | --- | --- | --- |
| R (resistor) | $e = \Phi_R(f)$ | $e = R f$ | Dissipates energy |
| C (capacitor) | $e = \Phi_C(q)$, $\dot q = f$ | $e = q/C$ | Stores potential-type energy |
| I (inertia) | $f = \Phi_I(p)$, $\dot p = e$ | $f = p/I$ | Stores kinetic-type energy |
| Se / Sf | Ideal effort / flow source |  | Supplies power |
| TF (transformer) | $e_1 = m\,e_2$, $f_2 = m\,f_1$ |  | Ratio changer (gear, lever, ideal electrical transformer, piston area) |
| GY (gyrator) | $e_1 = r\,f_2$, $e_2 = r\,f_1$ |  | Effort-to-flow converter (DC motor, generator) |

Both TF and GY are power-conserving: $e_1 f_1 = e_2 f_2$.

#### Analogies

The **force-voltage** (impedance) analogy maps force to voltage and velocity to current: mass to inductor, spring to capacitor ($C = 1/k$), damper to resistor. The **force-current** (mobility) analogy maps force to current and velocity to voltage, and swaps series and parallel. Bond graphs and most network tools use effort = force = voltage. Analogies are bookkeeping devices. They are exact only for the linear lumped elements above.

### Modeling Paradigms

| Paradigm | Principle | Causality | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Signal-flow block diagram (Simulink-style) | Explicit input/output blocks | Fixed by modeler | Ideal for controllers, discrete logic, code generation | Physical plants require manual derivation and rearrangement; algebraic loops are a common problem |
| Acausal network / equation-based (Modelica, Simscape) | Components with connectors; connection equations generated automatically | Derived by the tool | Reusable libraries, hierarchical, physical structure preserved | Requires DAE machinery; initialization and index issues |
| Bond graph | Energy-based graph of ports, junctions, storage, dissipation | Assigned by a systematic procedure | Exposes energy structure, dependent storage and causal conflicts | Less common in tooling; graph can be large |
| Lagrangian / Hamiltonian / port-Hamiltonian | Energy functions and generalized coordinates | Explicit or implicit | Compact for mechanics; port-Hamiltonian composes passively | Non-mechanical domains need extension |

**State-space refresher.** A *state-space model* is a first-order description $\dot x = f(x,u)$, $y = h(x,u)$, where the state vector $x$ holds the minimal memory of the system. For linear time-invariant systems, $\dot x = Ax + Bu$, $y = Cx + Du$. Physical models with independent energy-storing elements map naturally to this form.

### Bond Graph Method

#### Junctions

- **0-junction** (common effort): all attached bonds share the same effort, and the signed flows sum to zero. It is the analog of a Kirchhoff current node or a force-summing point in the mobility view.
- **1-junction** (common flow): all attached bonds share the same flow, and the signed efforts sum to zero. It is the analog of a series loop or a rigid body with a single velocity.

#### Causality

Each bond determines which end imposes the effort and which imposes the flow. The **sequential causality assignment procedure** is:

1. Assign causality to all sources (Se imposes effort, Sf imposes flow) and propagate through junction and TF/GY constraints. A 0-junction has exactly one bond that imposes effort onto it. A 1-junction has exactly one bond that imposes flow onto it.
2. Assign **integral causality** to C and I elements: C receives flow and outputs effort, I receives effort and outputs flow. This gives $\dot q = f$ and $\dot p = e$, so the energy variables become the state variables.
3. Assign causality to R elements arbitrarily where free.
4. Remaining conflicts reveal **derivative causality** (a dependent energy-storing element, so fewer states than storage elements) or **algebraic loops** (implicit equations).

The number of independent states equals the number of storage elements that can receive integral causality. Derivative causality signals rigid couplings and leads to DAEs when the model is handled acausally.

#### Example: Bond Graph of Motor, Gear and Load

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif" font-size="13">
<title>Bond Graph of Motor, Gear and Load (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Bond Graph of Motor, Gear and Load (svg_diagram)</text>
<text x="40" y="135" text-anchor="middle" fill="currentColor">Se:v</text>
<line x1="62" y1="130" x2="138" y2="130" stroke="currentColor" marker-end="url(#bgArrow)" />
<text x="150" y="135" text-anchor="middle" font-weight="bold" fill="currentColor">1</text>
<line x1="162" y1="130" x2="243" y2="130" stroke="currentColor" marker-end="url(#bgArrow)" />
<text x="270" y="135" text-anchor="middle" fill="currentColor">GY:k</text>
<line x1="296" y1="130" x2="358" y2="130" stroke="currentColor" marker-end="url(#bgArrow)" />
<text x="370" y="135" text-anchor="middle" font-weight="bold" fill="currentColor">1</text>
<line x1="382" y1="130" x2="443" y2="130" stroke="currentColor" marker-end="url(#bgArrow)" />
<text x="468" y="135" text-anchor="middle" fill="currentColor">TF:N</text>
<line x1="494" y1="130" x2="558" y2="130" stroke="currentColor" marker-end="url(#bgArrow)" />
<text x="570" y="135" text-anchor="middle" font-weight="bold" fill="currentColor">1</text>
<line x1="672" y1="130" x2="582" y2="130" stroke="currentColor" marker-end="url(#bgArrow)" />
<text x="700" y="135" text-anchor="middle" fill="currentColor">Se:τL</text>
<line x1="150" y1="118" x2="150" y2="72" stroke="currentColor" marker-end="url(#bgArrow)" />
<text x="150" y="60" text-anchor="middle" fill="currentColor">R:Ra</text>
<line x1="150" y1="142" x2="150" y2="188" stroke="currentColor" marker-end="url(#bgArrow)" />
<text x="150" y="206" text-anchor="middle" fill="currentColor">I:La</text>
<line x1="370" y1="142" x2="370" y2="188" stroke="currentColor" marker-end="url(#bgArrow)" />
<text x="370" y="206" text-anchor="middle" fill="currentColor">I:Jm</text>
<line x1="570" y1="118" x2="570" y2="72" stroke="currentColor" marker-end="url(#bgArrow)" />
<text x="570" y="60" text-anchor="middle" fill="currentColor">I:JL</text>
<line x1="570" y1="142" x2="570" y2="188" stroke="currentColor" marker-end="url(#bgArrow)" />
<text x="570" y="206" text-anchor="middle" fill="currentColor">R:d</text>
<text x="150" y="250" text-anchor="middle" fill="currentColor">Electrical loop</text>
<text x="370" y="250" text-anchor="middle" fill="currentColor">Motor shaft</text>
<text x="570" y="250" text-anchor="middle" fill="currentColor">Load shaft</text>
<text x="380" y="285" text-anchor="middle" fill="currentColor">Effort × flow = power on every bond; GY couples domains, TF changes ratio</text>
</svg>

Reading the graph left to right:

- The electrical 1-junction has a common current $i$. Its efforts satisfy $v - R_a i - L_a\,di/dt - e_{GY} = 0$.
- The gyrator relates the domains: $e_{elec} = k\,\omega$ (back-EMF) and $\tau_m = k\,i$ (motor torque).
- The motor-shaft 1-junction carries the common angular velocity $\omega$ of the rotor inertia $J_m$.
- The transformer with ratio $N$ maps motor shaft to load shaft: $\omega_m = N\omega_L$ and $\tau_L' = \tau_L/N$ reflected to the motor.

With integral causality, the states are the flux linkage $p_L = L_a i$ and the reflected angular momentum. Reflecting the load to the motor shaft gives

$$J_{eq} = J_m + \frac{J_L}{N^2},\qquad b_{eq} = \frac{d}{N^2},\qquad \tau_{L,eq} = \frac{\tau_L}{N}$$

and the state-space model for $x = [i,\ \omega]^T$ (motor-shaft speed) and input $u = [v,\ \tau_L]^T$:

$$\dot x = \begin{bmatrix} -\dfrac{R_a}{L_a} & -\dfrac{k}{L_a} \\[2mm] \dfrac{k}{J_{eq}} & -\dfrac{b_{eq}}{J_{eq}} \end{bmatrix}x + \begin{bmatrix} \dfrac{1}{L_a} & 0 \\[2mm] 0 & -\dfrac{1}{N J_{eq}} \end{bmatrix}u$$

**Key Points**

- A gear reflects inertia by $1/N^2$ and torque by $1/N$. In this example, high-ratio gearing makes the load inertia small at the motor shaft.
- In SI units the torque constant and back-EMF constant of an ideal DC machine are numerically equal (both $k$), a direct consequence of power conservation through the gyrator.
- An **energy audit** verifies any such model. Supplied electrical power $v\,i$ must equal winding loss $R_a i^2$, plus the rate of change of magnetic energy $\tfrac{d}{dt}\big(\tfrac12 L_a i^2\big)$, plus mechanical power $k i\,\omega$. Mechanical power in turn equals $J_{eq}\omega\dot\omega + b_{eq}\omega^2 + \tau_{L,eq}\,\omega$.

### Acausal Equation-Based Modeling

#### Connectors and Connection Semantics

In equation-based languages such as Modelica, each connector carries a **potential (across) variable** and a **flow (through) variable**. Connecting connectors generates two kinds of equations: potentials are set equal, and flows sum to zero (with the sign convention "positive into the component").

| Domain | Potential (across) | Flow (through) | Modelica library connector |
| --- | --- | --- | --- |
| Electrical analog | Voltage `v` | Current `i` | `Electrical.Analog.Interfaces.Pin` |
| Rotational mechanics | Angle `phi` | Cut-torque `tau` | `Mechanics.Rotational.Interfaces.Flange_a` |
| Translational mechanics | Position `s` | Cut-force `f` | `Mechanics.Translational.Interfaces.Flange_a` |
| Thermal | Temperature `T` | Heat flow rate `Q_flow` | `Thermal.HeatTransfer.Interfaces.HeatPort` |
| Fluid | Pressure `p` | Mass flow `m_flow` (plus stream variables for enthalpy, composition) | `Fluid.Interfaces.FluidPort` |
| Magnetic (flux tubes) | Magnetic potential difference | Magnetic flux | `Magnetic.FluxTubes.Interfaces.MagneticPort` |
| 3D multibody | Frame position/orientation | Cut-force and cut-torque | `Mechanics.MultiBody.Interfaces.Frame` |

Note that the mechanical connector potential is *position* (not velocity), so mechanical components use derivatives internally. The flow and potential do not always form a power-conjugate pair (thermal is the clear case).

#### Compilation Pipeline

Equation-based tools transform a hierarchical model into an executable simulation as follows:

1. **Flattening**: instantiate components, expand connections into equations.
2. **Alias elimination**: merge variables made equal by connections.
3. **Balance check**: number of equations equals number of unknowns.
4. **Structural analysis and index reduction**: detect which equations must be differentiated (Pantelides algorithm) and select states (dummy-derivative method).
5. **BLT sorting and tearing**: sort equations into block lower triangular form via a bipartite matching of equations to variables, then break remaining algebraic loops by tearing (choosing tearing variables to reduce the size of the nonlinear system).
6. **Code generation and solver selection**.

```mermaid
flowchart LR
    A["Hierarchical model (components, connectors)"] --> B["Flatten and expand connect() equations"]
    B --> C["Alias elimination"]
    C --> D["Structural analysis: matching, Pantelides index reduction"]
    D --> E["State selection (dummy derivatives)"]
    E --> F["BLT sorting and tearing"]
    F --> G["Code generation (C / FMU)"]
    G --> H["Solver: implicit DAE / ODE with event handling"]
```

#### DAEs and Index

A general DAE is $F(\dot x, x, y, u, t) = 0$ with differential variables $x$ and algebraic variables $y$. A semi-explicit form is

$$\dot x = f(x,z,u),\qquad 0 = g(x,z,u)$$

- **Index 1**: $\partial g/\partial z$ is nonsingular, so $z$ can be solved from $g$ and the system behaves like an ODE. Standard implicit DAE solvers handle it directly.
- **Higher index** (2 or more): constraints involve only differential variables, so the model must be differentiated (analytically) one or more times before numerical solution. The **differentiation index** is the minimum number of differentiations needed to obtain an ODE for all variables.

Typical causes of high index: rigid connections between inertias, capacitors in parallel or inductors in series with imposed voltages or currents (electrical), kinematic loops and rigid joints (mechanics), incompressible fluid volumes between two flow-imposing elements.

**Example (rigidly coupled inertias)**

Two inertias $J_1$ and $J_2$ joined by an ideal rigid shaft carry an internal torque $\tau_c$:

$$J_1\dot\omega_1 = \tau - \tau_c,\qquad J_2\dot\omega_2 = \tau_c - \tau_L,\qquad 0 = \omega_1 - \omega_2$$

Unknowns: $\omega_1,\omega_2,\tau_c$. The constraint involves only differential variables. One differentiation gives $\dot\omega_1 = \dot\omega_2$, which fixes $\tau_c$ algebraically. Obtaining $\dot\tau_c$ needs a second differentiation, so this is an **index-2** system. Index reduction with dummy derivatives makes one velocity a state and the other algebraic ($\omega_2 = \omega_1$), and eliminates $\tau_c$ by summing the two equations:

$$(J_1 + J_2)\,\dot\omega_1 = \tau - \tau_L$$

Every ideal gear between two inertias does the same, which is why tools reduce the state count automatically. The internal torque $\tau_c$ remains available as an algebraic output.

**Initialization.** DAEs require *consistent* initial conditions: the algebraic constraints and their hidden (differentiated) forms must hold at $t = 0$. Fixing the initial velocity of both inertias above would over-determine the problem. Tools report or resolve this through `fixed` and `start` attributes, initial equations and nonlinear initialization solves.

#### Example: Modelica Motor, Gear, Load and Thermal Model

```modelica
model MotorGearLoad
  // Electrical supply and winding
  Modelica.Electrical.Analog.Sources.ConstantVoltage supply(V = 24);
  Modelica.Electrical.Analog.Basic.Ground gnd;
  Modelica.Electrical.Analog.Basic.Resistor Ra(
    R = 1.2, T_ref = 293.15, alpha = 0.0039, useHeatPort = true);
  Modelica.Electrical.Analog.Basic.Inductor La(L = 2e-3, i(start = 0, fixed = true));
  Modelica.Electrical.Analog.Basic.EMF emf(k = 0.05);

  // Mechanics: rotor, ideal gear (ratio 20), load with viscous friction and torque
  Modelica.Mechanics.Rotational.Components.Inertia rotor(
    J = 1e-5, phi(start = 0, fixed = true), w(start = 0, fixed = true));
  Modelica.Mechanics.Rotational.Components.IdealGear gear(ratio = 20);
  Modelica.Mechanics.Rotational.Components.Inertia load(J = 5e-3);
  Modelica.Mechanics.Rotational.Components.Damper friction(d = 1e-3);
  Modelica.Mechanics.Rotational.Components.Fixed fixedRef;
  Modelica.Mechanics.Rotational.Sources.ConstantTorque loadTorque(tau_constant = -2.0);

  // Thermal: winding heat capacity to ambient
  Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cth(
    C = 50, T(start = 293.15, fixed = true));
  Modelica.Thermal.HeatTransfer.Components.ThermalConductor Gth(G = 0.5);
  Modelica.Thermal.HeatTransfer.Sources.FixedTemperature ambient(T = 293.15);
equation
  // Electrical loop
  connect(supply.p, Ra.p);
  connect(Ra.n, La.p);
  connect(La.n, emf.p);
  connect(emf.n, supply.n);
  connect(supply.n, gnd.p);
  // Mechanical chain
  connect(emf.flange, rotor.flange_a);
  connect(rotor.flange_b, gear.flange_a);
  connect(gear.flange_b, load.flange_a);
  connect(load.flange_b, friction.flange_a);
  connect(friction.flange_b, fixedRef.flange);
  connect(loadTorque.flange, load.flange_b);  // torques sum at this connection set
  // Thermal network
  connect(Ra.heatPort, Cth.port);
  connect(Cth.port, Gth.port_a);
  connect(Gth.port_b, ambient.port);
  annotation(experiment(StopTime = 600, Interval = 0.1));
end MotorGearLoad;
```

Notes on the model:

- The negative `tau_constant` makes the source act as a resisting load. Verify the sign convention against the installed library documentation.
- The ideal gear rigidly couples `rotor` and `load`, so the tool performs index reduction and selects one angular velocity as a state. The initial conditions are therefore fixed on the rotor only.
- The resistor's heat port couples electrical loss to the thermal network, and `alpha` feeds temperature back into resistance, a two-way cross-domain coupling.
- Component names and parameters follow the Modelica Standard Library. Verify them against the version installed in your tool.

**Example (analytic check of the operating point and time scales)**

```python
import numpy as np

V, R0, L, k = 24.0, 1.2, 2e-3, 0.05
N, Jm, JL, d, tauL = 20.0, 1e-5, 5e-3, 1e-3, 2.0
Rth, Cth, alpha = 2.0, 50.0, 0.0039

# Steady state (cold winding): i = (tauL + d*wm/N)/(N*k),  wm = (V - R0*i)/k
Mx = np.array([[1.0, -d / (N**2 * k)],
               [R0,   k]])
rhs = np.array([tauL / (N * k), V])
i, wm = np.linalg.solve(Mx, rhs)
print(f"i = {i:.3f} A, wm = {wm:.1f} rad/s, wL = {wm/N:.2f} rad/s")

# Time scales
Jeq = Jm + JL / N**2
tau_e  = L / R0                 # electrical
tau_em = Jeq * R0 / k**2        # electromechanical (ignores viscous friction)
tau_th = Rth * Cth              # thermal (cold)
print(f"tau_e = {tau_e*1e3:.2f} ms, tau_em = {tau_em*1e3:.1f} ms, tau_th = {tau_th:.0f} s")

# Thermal steady state with resistance feedback R(T) = R0*(1 + alpha*dT)
P0 = i**2 * R0
dT_cold = Rth * P0
dT_ss = dT_cold / (1.0 - Rth * i**2 * R0 * alpha)
tau_th_eff = tau_th / (1.0 - Rth * i**2 * R0 * alpha)
print(f"dT_cold = {dT_cold:.2f} K, dT_ss = {dT_ss:.2f} K, tau_th_eff = {tau_th_eff:.0f} s")
```

**Output**

```text
i = 2.022 A, wm = 431.5 rad/s, wL = 21.57 rad/s
tau_e = 1.67 ms, tau_em = 10.8 ms, tau_th = 100 s
dT_cold = 9.81 K, dT_ss = 10.20 K, tau_th_eff = 104 s
```

Simulating the Modelica model should reproduce these values within solver tolerance [Inference: exact agreement depends on library version and how friction and sign conventions are set]. The time-scale ratio $\tau_{th}/\tau_e \approx 6\times10^4$ illustrates why the model is stiff.

### Domain Modeling Reference

#### Mechanical

**Rigid-body dynamics** in generalized coordinates $q$ with Lagrangian $\mathcal L = T - V$:

$$\frac{d}{dt}\frac{\partial \mathcal L}{\partial \dot q} - \frac{\partial \mathcal L}{\partial q} = Q$$

which yields $M(q)\ddot q + C(q,\dot q)\dot q + g(q) = \tau$. With kinematic constraints $\varphi(q) = 0$ and Lagrange multipliers $\lambda$:

$$M(q)\ddot q + h(q,\dot q) = \tau + \Phi_q(q)^T\lambda,\qquad \varphi(q) = 0$$

This is an **index-3 DAE**. Practical treatments: use minimal (joint) coordinates with cut-joint loop constraints, reduce the index by differentiating the constraint, stabilize drift (Baumgarte: $\ddot\varphi + 2\alpha\dot\varphi + \beta^2\varphi = 0$), or project onto the constraint manifold.

**Transmission elements.** Ideal gear: $\omega_m = N\omega_L$, $\tau_L = N\eta\,\tau_m$ (with efficiency $\eta$ on the driving direction). Flexible transmission: a spring-damper between reflected coordinates, $\tau_j = k_s\Delta\theta + b_s\Delta\dot\theta$. Backlash: dead-zone in the spring, or a two-body contact model.

**Friction.** Coulomb friction is discontinuous at zero velocity and causes stick-slip. Common models:

- *Stribeck*: $F = \big[F_c + (F_s - F_c)e^{-(v/v_s)^\delta}\big]\operatorname{sgn}(v) + \sigma_2 v$.
- *Regularized* Coulomb: replace $\operatorname{sgn}(v)$ by $\tanh(v/\varepsilon)$, which is smooth but stiff for small $\varepsilon$.
- *LuGre* (dynamic bristle model): $F = \sigma_0 z + \sigma_1\dot z + \sigma_2 v$ with $\dot z = v - \dfrac{\lvert v\rvert}{g(v)}z$ and $g(v) = \dfrac{F_c + (F_s - F_c)e^{-(v/v_s)^2}}{\sigma_0}$.

**Contact.** Penalty (spring-damper) contact is simple but stiff and needs small steps. Complementarity or time-stepping formulations handle rigid contact but are hybrid systems with events and impulses.

#### Electrical and Power Electronics

**Permanent-magnet synchronous motor (PMSM)**, in the rotor-fixed $dq$ frame with electrical speed $\omega_e = p\,\omega_m$ ($p$ pole pairs):

$$v_d = R i_d + L_d\frac{di_d}{dt} - \omega_e L_q i_q$$



$$v_q = R i_q + L_q\frac{di_q}{dt} + \omega_e\big(L_d i_d + \lambda_{pm}\big)$$



$$\tau = \frac{3}{2}\,p\,\big[\lambda_{pm} i_q + (L_d - L_q)\,i_d i_q\big]$$

The $\tfrac32$ factor corresponds to the amplitude-invariant Clarke transform. Power-invariant conventions change the constant.

**Inverter modeling levels:**

- *Switched* model: transistors, diodes, dead time. Accurate but needs microsecond steps.
- *Averaged* model: PWM replaced by the duty-cycle-scaled DC-link voltage, valid for dynamics well below the switching frequency.
- *Ideal voltage source* limited by the DC-link (maximum linear-range phase voltage amplitude $V_{dc}/\sqrt3$ with space-vector modulation).

**Battery (first-order Thevenin equivalent circuit):**

$$V_t = V_{oc}(\text{SoC}) - R_0 I - V_1,\qquad \dot V_1 = -\frac{V_1}{R_1 C_1} + \frac{I}{C_1},\qquad \dot{\text{SoC}} = -\frac{I}{3600\,Q_{Ah}}$$

with $I > 0$ on discharge. Parameters vary with temperature and aging, and the heat generation $R_0 I^2 + R_1 I_1^2$ couples to the thermal network.

#### Thermal

Lumped network elements:

| Mechanism | Relation |
| --- | --- |
| Storage | $C_{th}\,\dot T = \sum \dot Q$, $C_{th} = m c_p$ |
| Conduction | $\dot Q = \dfrac{kA}{\ell}\,\Delta T$ |
| Convection | $\dot Q = h A\,\Delta T$ |
| Radiation | $\dot Q = \varepsilon\sigma A\,(T_1^4 - T_2^4)$ |
| Advection (coolant) | $\dot Q = \dot m\,c_p\,\Delta T$ |

Copper winding resistance: $R(T) = R_{ref}\big[1 + \alpha(T - T_{ref})\big]$ with $\alpha\approx 0.0039\ \text{K}^{-1}$ near room temperature. For thermal protection and derating, winding, stator iron and housing are typically modeled as a multi-node network. Transient thermal impedance of power semiconductors is commonly represented by Foster or Cauer RC ladders.

#### Hydraulic and Pneumatic

**Orifice (turbulent):**

$$Q = C_d A_o\sqrt{\frac{2\lvert\Delta P\rvert}{\rho}}\;\operatorname{sgn}(\Delta P)$$

The square-root law has infinite slope at zero, so numerical implementations use a smooth transition (laminar linearization near $\Delta P = 0$).

**Double-acting cylinder** with piston area $A$, bulk modulus $\beta$, chamber volumes $V_1 = V_{01} + A x$ and $V_2 = V_{02} - A x$:

$$\dot P_1 = \frac{\beta}{V_1}\big(Q_1 - A\dot x\big),\qquad \dot P_2 = \frac{\beta}{V_2}\big(-Q_2 + A\dot x\big),\qquad m\ddot x = A(P_1 - P_2) - b\dot x - F_L$$

The hydraulic stiffness of both chambers acting on the piston gives the **hydraulic natural frequency** (piston centered, total fluid volume $V_t$, both chambers $V_t/2$):

$$\omega_h = \sqrt{\frac{4\beta A^2}{V_t\,m}}$$

**Pneumatics** adds the ideal-gas law, polytropic compression ($P V^n = \text{const}$), and choked flow through orifices when the pressure ratio falls below the critical ratio.

#### Electromechanical Transducers from Energy Functions

For a magnetic actuator with flux linkage $\lambda(i,x)$, the magnetic co-energy is $W_c(i,x) = \int_0^i \lambda\,di'$ and the force is

$$F = \frac{\partial W_c(i,x)}{\partial x}$$

For $\lambda = L(x)\,i$ (linear magnetics) this becomes $F = \tfrac12 i^2\,dL/dx$. The electrical equation is $v = R i + \dfrac{d\lambda}{dt}$ with $\dfrac{d\lambda}{dt} = L\dfrac{di}{dt} + i\dfrac{dL}{dx}\dot x$. Saturation makes $L$ depend on $i$ as well and requires a nonlinear flux map.

### Worked System: Flexible Robot Joint

A robot joint with motor, gearbox compliance and link inertia illustrates domain coupling and its effect on control. Let $\theta_m$ be motor angle, $\theta_l$ link angle, $N$ the gear ratio, $k_t$ the torque constant, and $k_s$, $b_s$ the joint stiffness and damping at the output. The joint torque is

$$\tau_j = k_s\Big(\frac{\theta_m}{N} - \theta_l\Big) + b_s\Big(\frac{\dot\theta_m}{N} - \dot\theta_l\Big)$$



$$J_m\ddot\theta_m = k_t i - b_m\dot\theta_m - \frac{\tau_j}{N},\qquad J_l\ddot\theta_l = \tau_j - b_l\dot\theta_l - \tau_{ext} - m g\,\ell\sin\theta_l$$

together with the electrical equation $L\,di/dt = v - R i - k_e\dot\theta_m$. Neglecting damping and gravity, reflecting the motor inertia to the output shaft ($N^2 J_m$) gives a two-mass resonance and an anti-resonance:

$$\omega_r = \sqrt{k_s\Big(\frac{1}{J_l} + \frac{1}{N^2 J_m}\Big)},\qquad \omega_{ar} = \sqrt{\frac{k_s}{J_l}}$$

The anti-resonance appears in the transfer function from motor torque to motor velocity (collocated sensing), and the resonance is a lightly damped peak that limits closed-loop bandwidth unless compensated (for example by a notch filter, a narrowband band-stop filter, or by feeding back link-side measurements).

```python
import numpy as np

Jm, N, Jl, ks = 1e-5, 100.0, 0.05, 5e3
w_r  = np.sqrt(ks * (1/Jl + 1/(N**2 * Jm)))
w_ar = np.sqrt(ks / Jl)
print(f"resonance {w_r:.1f} rad/s = {w_r/2/np.pi:.1f} Hz, "
      f"anti-resonance {w_ar:.1f} rad/s = {w_ar/2/np.pi:.1f} Hz")
```

**Output**

```text
resonance 387.3 rad/s = 61.6 Hz, anti-resonance 316.2 rad/s = 50.3 Hz
```

**Key Points**

- The reflected motor inertia $N^2 J_m$ (here 0.1 kg·m²) can exceed the link inertia (0.05 kg·m²), so a high gear ratio makes the joint behave as two comparable masses even for a light rotor.
- A rigid-joint model ($k_s\to\infty$) drops the resonance entirely and can be dangerously optimistic for control design.
- Frequency estimates from lumped formulas assume linear, undamped, constant-inertia dynamics. Configuration-dependent link inertia in a multi-link arm moves $\omega_r$ with the posture.

### Numerical Aspects

**Stiffness.** Electrical, mechanical and thermal dynamics in one model differ in time constant by orders of magnitude (the example above spans from 1.67 ms to 104 s). Explicit solvers are forced to step at the fastest time scale, so stiff problems use implicit integrators (BDF families, Radau IIA; for DAEs, solvers such as DASSL or IDA).

**Events and discontinuities.** Switching devices, saturation, friction stick-slip, contact and controller mode changes are hybrid behavior. Robust simulators locate zero crossings and restart the integrator at discontinuities. Replacing discontinuities with steep smooth approximations avoids events but makes the model stiff.

**Algebraic loops.** In block-diagram models, a loop of direct-feedthrough blocks creates an implicit equation solved iteratively each step. Remedies: restructure so a state sits in the loop, insert a physically justified small lag, or use tearing.

| Simulation purpose | Typical solver setup |
| --- | --- |
| Offline analysis | Variable-step implicit solver, tight tolerances, event detection |
| Optimization or Monte Carlo | Fixed or variable step, simplified model, code-generated for speed |
| Hardware-in-the-loop | Fixed-step, deterministic execution time, reduced-order or averaged models |

### Linearization and Model Reduction for Control

Controller design needs a low-order model. Linearizing $\dot x = f(x,u)$ around an equilibrium $(x_0,u_0)$ with $f(x_0,u_0)=0$ gives

$$A = \left.\frac{\partial f}{\partial x}\right|_{(x_0,u_0)},\quad B = \left.\frac{\partial f}{\partial u}\right|_{(x_0,u_0)},\quad C = \frac{\partial h}{\partial x},\quad D = \frac{\partial h}{\partial u}$$

Many equation-based tools compute the linearization numerically or symbolically from the flattened model. Reduction options:

- **Residualization or singular perturbation**: treat the fastest states (for example winding current) as algebraic when their time constant is far below the control bandwidth ($\tau_e \ll$ closed-loop time scale).
- **Balanced truncation**: truncate states with small Hankel singular values, preserving stability and bounding the error by $2\sum_{i>r}\sigma_i$.
- **Modal truncation**: keep the modes within the bandwidth of interest, typical for flexible structures.

Validate reduced models against the full nonlinear model with frequency-response comparisons and time-domain step tests.

### Co-Simulation and the Functional Mock-up Interface

Different teams and tools often model different subsystems. The **Functional Mock-up Interface (FMI)** standard packages a model as a **Functional Mock-up Unit (FMU)**: a zip archive with `modelDescription.xml`, compiled binaries (and optionally source) and resources. FMI 2.0 and FMI 3.0 are the major versions [tool support differs between versions]. Two FMU types exist:

- **Model Exchange**: the FMU exposes derivatives and event functions, and the importing tool supplies the solver.
- **Co-Simulation**: the FMU contains its own solver, and a **master algorithm** advances all FMUs in communication steps $h$ and exchanges data between them.

**Master algorithms.** *Jacobi* (parallel): every FMU is stepped using inputs from the previous communication point. *Gauss-Seidel* (sequential): FMUs step in a defined order, each using the freshest outputs of those already stepped. Coupling inputs are typically held constant (zero-order hold) or extrapolated over the step.

```mermaid
flowchart TD
    M["Master algorithm: time t, step h"] --> A["FMU A (electrical + controller)"]
    M --> B["FMU B (mechanics)"]
    M --> C["FMU C (thermal)"]
    A -- "outputs: torque, losses" --> M
    B -- "outputs: speed, angle" --> M
    C -- "outputs: winding temperature" --> M
    M --> D["Coupling: extrapolate inputs, evaluate loops, adapt h"]
    D --> M
```

**Key Points**

- Loose coupling introduces a **coupling error** and can destabilize an otherwise stable interconnection, particularly with stiff coupling (large stiffness or impedance ratios) and large $h$. Stability depends on the coupling causality and cannot be inferred from the stability of the individual subsystems.
- Splitting a physical connection into two causal signals breaks exact energy conservation, so the master effectively injects or removes energy at each communication step (sometimes called a power residual).
- Algebraic loops across FMU boundaries need either iteration (rollback-capable FMUs) or a redesigned interface.
- Prefer Model Exchange when a single solver can handle the whole system, and use co-simulation when tools, IP protection or different time scales require it.

**Example (minimal Gauss-Seidel co-simulation vs. monolithic reference)**

```python
import numpy as np
from scipy.integrate import solve_ivp

V, R, L, k = 24.0, 1.2, 2e-3, 0.05
J, b = 2.25e-5, 2.5e-4          # reflected inertia, viscous friction

def monolithic(t_end):
    f = lambda t, x: [(V - R*x[0] - k*x[1]) / L,
                      (k*x[0] - b*x[1]) / J]
    return solve_ivp(f, (0.0, t_end), [0.0, 0.0], method="Radau",
                     rtol=1e-8, atol=1e-10, dense_output=True)

def cosim(t_end, h):
    """Subsystem A: electrical (input: speed). Subsystem B: mechanical (input: current).
       Gauss-Seidel order A then B, zero-order-hold coupling over each macro step."""
    t, i, w = 0.0, 0.0, 0.0
    T, W = [0.0], [0.0]
    while t < t_end - 1e-12:
        solA = solve_ivp(lambda _, x: [(V - R*x[0] - k*w) / L],
                         (t, t + h), [i], method="Radau", rtol=1e-8, atol=1e-10)
        i = solA.y[0, -1]
        solB = solve_ivp(lambda _, x: [(k*i - b*x[0]) / J],
                         (t, t + h), [w], method="Radau", rtol=1e-8, atol=1e-10)
        w = solB.y[0, -1]
        t += h
        T.append(t); W.append(w)
    return np.array(T), np.array(W)

ref = monolithic(0.2)
for h in (1e-3, 2.5e-4, 6.25e-5):
    T, W = cosim(0.2, h)
    err = np.max(np.abs(W - ref.sol(T)[1]))
    print(f"h = {h:.2e} s  max speed error = {err:.3e} rad/s")
```

**Output**

The maximum speed error shrinks as the communication step $h$ is reduced, approximately in proportion to $h$ (first-order coupling error) [Inference: expected behavior for zero-order-hold coupling, exact values depend on parameters and tolerances]. Very large $h$ relative to the electrical time constant $L/R \approx 1.7$ ms gives visibly wrong transients.

**Example (importing an FMU in Python with FMPy)**

```python
from fmpy import simulate_fmu

result = simulate_fmu(
    "MotorGearLoad.fmu",
    stop_time=600.0,
    output_interval=0.1,
    start_values={"loadTorque.tau_constant": -2.0},
    output=["La.i", "rotor.w", "Cth.T"],
)
print(result["time"][-1], result["Cth.T"][-1])
```

Variable names, default solver and arguments depend on the FMU and the installed FMPy version.

### Parameterization, Identification and Validation

**Parameter sources.** Datasheets (motor constants, resistance and inductance at a stated temperature), CAD (inertia, mass), and measurement (blocked-rotor and no-load tests, step or chirp response, thermal step tests). Datasheet parameters carry tolerance and are temperature- and operating-point-dependent.

**Identification.** Estimate uncertain parameters from experiment data by minimizing output error, with persistently exciting inputs (chirp, multisine, PRBS) covering the frequencies of interest. Domain-specific procedures are more reliable than fitting all parameters at once: identify electrical parameters first, then friction and inertia, then thermal parameters from long-duration heating runs.

**Verification checklist:**

1. **Unit consistency**: enforce physical units (Modelica unit checks, dimensional analysis).
2. **Limiting cases**: zero input gives zero motion; locked rotor gives $i = V/R$; rigid limit recovers the rigid-body model.
3. **Energy audit**: supplied energy equals stored plus dissipated energy over any interval, and each stored energy is nonnegative for passive elements.
4. **Operating-point check**: steady-state values against hand calculations (as in the motor example).
5. **Validation against measurements** on data not used for parameter fitting, across the operating range (speed, torque, temperature).
6. **Sensitivity and uncertainty analysis**: perturb parameters (for example ±20%) and run Monte Carlo sweeps to see which parameters dominate.

### Passivity and Port-Hamiltonian Structure

A **port-Hamiltonian** system is

$$\dot x = \big(J(x) - R(x)\big)\nabla H(x) + G(x)\,u,\qquad y = G(x)^T\nabla H(x)$$

with $J = -J^T$ (lossless energy routing), $R = R^T \succeq 0$ (dissipation) and Hamiltonian (stored energy) $H(x)$. The energy balance is

$$\dot H = -\nabla H^T R\,\nabla H + y^Tu \;\le\; y^Tu$$

so the system is passive with supply rate $y^Tu$. Two passive systems interconnected through power-conjugate ports form another passive system, which is the formal reason energy-based multi-domain modeling composes safely. Most electromechanical, hydraulic and multibody models fit this structure when written with energy-consistent elements. Non-passive behavior arises from active sources, sampling, delays and (as noted above) loose co-simulation coupling.

### Model Development Workflow

```mermaid
flowchart TD
    A["Define purpose and required outputs (sizing, control, HIL, diagnosis)"] --> B["Choose domains, boundaries, fidelity level"]
    B --> C["Build component models with physical connectors and units"]
    C --> D["Assemble system; check equation balance"]
    D --> E{"Index, initialization, algebraic loops OK?"}
    E -- No --> F["Reformulate: add compliance, states, initial equations"]
    F --> D
    E -- Yes --> G["Parameterize from datasheets, CAD, tests"]
    G --> H["Verify: units, limits, energy audit"]
    H --> I["Validate against measurements"]
    I --> J{"Accuracy sufficient for purpose?"}
    J -- No --> K["Refine fidelity or identify parameters"]
    K --> C
    J -- Yes --> L["Derive reduced or linearized model for control design"]
    L --> M["Export: FMU or generated C for MIL, SIL, HIL"]
```

**Fidelity ladder** (add a level only if it changes decisions):

1. Ideal elements with rigid transmission and constant parameters.
2. Add actuator dynamics (current loop, voltage limits) and viscous friction.
3. Add compliance, backlash, Stribeck friction and saturation.
4. Add thermal coupling, temperature-dependent parameters and supply dynamics.
5. Add parasitics, switching, distributed effects (FEM, CFD reduced-order models) only when required.

### Real-Time and Hardware-in-the-Loop Considerations

- Use fixed-step solvers with bounded execution time. Choose the step so that the fastest retained dynamics are resolved. A common rule of thumb is a step of about one tenth of the fastest time constant for explicit methods [Inference: application-dependent].
- Replace stiff fast dynamics by averaged or algebraic models where the control bandwidth allows (for example inverter averaging, or residualized current dynamics).
- Budget latency: I/O delay and model step size add phase lag that the real controller would not see in the physical plant. Account for it when comparing HIL to reality.
- Generate code from the compiled model (C code, FMU) and verify numerical equivalence against the offline reference.
- Split simulation across cores or boards by domain only where the coupling delay stays small relative to the coupled dynamics.

### Tooling Landscape

| Tool family | Examples | Notes |
| --- | --- | --- |
| Modelica environments | OpenModelica, Dymola, Wolfram SystemModeler | Standard Modelica Library covers electrical, mechanical, thermal, fluid, multibody |
| MATLAB/Simulink ecosystem | Simscape and domain add-ons | Physical networks inside a block-diagram environment |
| System-level multi-domain | Amesim, 20-sim (bond graphs), MapleSim | Different emphasis on hydraulics, bond graphs, symbolic derivation |
| Robotics dynamics | Drake, MuJoCo, Pinocchio, RBDL | Focused on multibody dynamics and contact, with actuators modeled at varying detail |
| Julia and Python | ModelingToolkit.jl (acausal, symbolic), python-control, CasADi, FMPy | Programmatic modeling, optimization, FMU handling |

Tool capabilities and library contents change between releases, so consult the installed documentation.

### Common Pitfalls

- Modeling only one domain and inferring performance, for example ignoring back-EMF (voltage-limited speed), winding heating (torque derating) or gearbox compliance (bandwidth limit).
- Assuming the thermal and electrical parameters are constants: resistance rises with temperature, magnet flux falls, battery resistance depends on temperature and state of charge.
- Forgetting reflected inertia ($J/N^2$) and reflected friction, or mixing motor-side and load-side quantities.
- Over-constraining initial conditions (fixing states that are algebraically dependent) or leaving DAE initialization under-determined.
- Using an ideal rigid coupling where compliance dominates the controller-relevant dynamics.
- Inconsistent sign conventions for torque, current direction and flow orientation between components or tools.
- Regularizing discontinuities with very steep functions, which turns a hybrid problem into an extremely stiff one.
- Using a fixed-step solver that is too large for the fastest retained dynamics, or an explicit solver on a stiff system.
- Co-simulating with a large communication step and stiff coupling, then attributing the resulting instability to the physical system.
- Validating only at the nominal operating point, missing nonlinear effects (saturation, friction, contact) and thermal drift.
- Treating pseudo-thermal effort/flow products as power in energy accounting.
- Skipping unit checking and energy audits, which catch most modeling errors cheaply.

**Conclusion**

Multi-domain physical modeling rests on a shared energy-based vocabulary: effort and flow variables, storage elements, dissipation, and power-conserving transducers such as gyrators and transformers. Bond graphs expose the causal and energetic structure, while equation-based languages let engineers connect reusable components and delegate causality, index reduction and sorting to the tool. The resulting models are DAEs with widely separated time scales, so sound practice combines careful state and constraint handling, stiff-capable solvers, event handling and energy-consistency checks. The same model then serves several purposes: sizing, controller design through linearization and reduction, HIL simulation, and multi-tool co-simulation through FMI. Model fidelity should be chosen against the decision the model supports and validated against measurement across the operating range.

**Related Topics**

- Bond graph analysis: causality conflicts, junction structures, and automatic state-equation generation
- Index reduction algorithms: Pantelides algorithm, dummy derivatives, structural versus differentiation index
- Multibody dynamics: recursive Newton-Euler and articulated-body algorithms, constrained dynamics
- Contact and hybrid system simulation: complementarity problems, event-driven and time-stepping methods
- Motor control models: field-oriented control, saturation and thermal derating
- Thermal modeling of power electronics and batteries: Foster/Cauer networks, cooling system design
- Hydraulic and pneumatic servo system modeling and control
- Co-simulation theory: master algorithm stability, coupling error estimation, energy-preserving coupling
- Model order reduction: balanced truncation, Krylov methods, modal reduction of flexible structures
- Parameter identification and uncertainty quantification for physical models
- Digital twins and virtual commissioning workflows