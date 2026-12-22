## Physical System Modeling: Mechanical, Electrical, Thermal, and Hydraulic


### Overview

**Physical system modeling** builds mathematical descriptions of real equipment (motors, drives, tanks, heat exchangers, circuits, hydraulic actuators) from the laws of physics. The resulting models are the **plant models** used in simulation, controller design, virtual commissioning, digital twins, and co-simulation. A CPS or Industry 4.0 asset usually spans several **physical domains** at once: an electric drive (electrical) turns a gearbox and load (mechanical), generates heat (thermal), and may drive a pump or cylinder (hydraulic).

Domains share a common structure. Each has an **effort** variable and a **flow** variable whose product is **power**, and each has elements that **store energy**, **dissipate energy**, or **transform energy** between domains. This analogy allows unified modeling frameworks (bond graphs, Modelica, Simscape, Simulink physical networks) and cross-domain coupling.

**Key Points**

- Physical models arise from **conservation laws** (mass, energy, momentum, charge) plus **constitutive relations** (material and component laws).
- Choose the model by purpose: **lumped-parameter** (ODE/DAE) models for control and system-level simulation; **distributed-parameter** (PDE) models for spatial detail (finite element, finite volume), often reduced to lumped form for real-time use.
- Different domains have very different **time scales** (electrical microseconds to milliseconds, mechanical milliseconds to seconds, thermal seconds to hours), producing **stiff** systems that need suitable solvers.
- Model fidelity must match the question; excess detail costs simulation time without improving decisions.
- Parameters must be **identified and validated** against measurements; a structurally correct model with wrong parameters is misleading.

---

### Unified Framework: Effort, Flow, and Energy

#### Power Variables and Analogies

| Domain | Effort $e$ | Flow $f$ | Generalized displacement $q$ | Generalized momentum $p$ |
| --- | --- | --- | --- | --- |
| **Electrical** | Voltage $v$ (V) | Current $i$ (A) | Charge $q$ (C) | Flux linkage $\lambda$ (Wb) |
| **Translational mechanical** | Force $F$ (N) | Velocity $v$ (m/s) | Position $x$ (m) | Momentum $p$ (kg·m/s) |
| **Rotational mechanical** | Torque $\tau$ (N·m) | Angular velocity $\omega$ (rad/s) | Angle $\theta$ (rad) | Angular momentum $L$ |
| **Hydraulic** | Pressure $P$ (Pa) | Volumetric flow $Q$ (m³/s) | Volume $V$ (m³) | Pressure momentum |
| **Thermal** | Temperature $T$ (K) | Heat flow rate $\dot Q$ (W)* | Entropy $S$ or heat $Q$ | (none in the simple model) |

*In the classic thermal analogy, temperature and heat flow are not a true effort/flow pair (their product is not power). The **pseudo-bond-graph** form is convenient but not energy-consistent; a **true bond graph** uses temperature as effort and **entropy flow rate** $\dot S=\dot Q/T$ as flow, which makes the product $T\dot S=\dot Q$ a proper power.

Power in each domain:

$$P=e\cdot f\qquad(\text{W})$$

and the generalized relations are

$$f=\dot q,\qquad e=\dot p$$

#### Generalized Elements

| Element | Constitutive relation | Role | Electrical | Mechanical (translational) | Hydraulic | Thermal |
| --- | --- | --- | --- | --- | --- | --- |
| **Resistor (R)** | $e=Rf$ | Dissipates energy | Resistor | Damper (friction) | Orifice, pipe friction | Thermal resistance |
| **Capacitor (C)** | $e=q/C$ | Stores effort-type energy | Capacitor | Spring (compliance) | Accumulator, tank | Thermal capacitance (mass × specific heat) |
| **Inertance (I)** | $f=p/I$ | Stores flow-type energy | Inductor | Mass | Fluid inertance (line) | (none) |
| **Transformer (TF)** | $e_2=n\,e_1,\ f_1=n\,f_2$ | Converts effort and flow, conserving power | Electrical transformer | Lever, gear (rotational) | Piston/area ratio | Heat exchanger? (not usually) |
| **Gyrator (GY)** | $e_2=r\,f_1,\ e_1=r\,f_2$ | Couples effort to flow across domains | DC motor (voltage→torque) | Pump/motor (pressure/torque to flow/speed) | Hydraulic pump | Peltier element (approximate) |
| **Effort source (Se)** | $e=\text{given}$ | Imposes effort | Voltage source | Force source | Pressure source | Fixed-temperature boundary |
| **Flow source (Sf)** | $f=\text{given}$ | Imposes flow | Current source | Velocity source | Flow source (pump) | Heat source |

**Junctions** in bond graphs: a **0-junction** (common effort, flows sum to zero, analogous to Kirchhoff's current law or a node) and a **1-junction** (common flow, efforts sum to zero, analogous to Kirchhoff's voltage law or a series loop).

**Causality.** Each bond has a causal stroke indicating which side computes effort and which computes flow. **Integral causality** (storage elements output effort/flow by integrating their input) yields state equations; **derivative causality** signals algebraic loops or redundant states and generally requires restructuring. Causality assignment (SCAP) determines whether the system is an ODE or a DAE.

---

### Modeling Methods and Formalisms

| Method | Description | Typical use |
| --- | --- | --- |
| **First-principles lumped ODEs** | Energy/mass/momentum balances | Control design, system simulation |
| **Bond graphs** | Domain-independent energy topology | Multi-domain systems, structural analysis |
| **Lagrangian / Hamiltonian mechanics** | Energy-based equations of motion | Multibody, robotics, port-Hamiltonian systems |
| **Circuit/network (acausal) modeling** | Equations from connected components (Modelica, Simscape) | Plants with many components |
| **Signal-flow (causal) block diagrams** | Explicit input/output blocks (Simulink) | Controllers, simple plants |
| **Finite element / finite volume** | PDEs discretized in space | Stress, heat conduction, CFD |
| **Reduced-order models (ROM)** | Modal truncation, POD, balanced truncation | Real-time and digital-twin use |
| **Data-driven / grey-box** | System identification, neural surrogates, physics-informed models | When physics are partly unknown |

**Causal vs acausal modeling.** In **causal** block diagrams the user fixes inputs and outputs; in **acausal** (equation-based) languages such as **Modelica**, components declare equations and connectors (effort/flow pairs), and the tool performs symbolic manipulation (index reduction, BLT sorting, tearing) to generate efficient simulation code. Acausal modeling suits multi-domain plants; causal modeling suits controllers and signal processing.

**Model-order and DAE index.** Physical networks with constraints (rigid links, ideal sources, closed loops) produce **differential-algebraic equations**

$$F(\dot x, x, z, u, t)=0$$

whose **differentiation index** determines solver difficulty. Index-1 DAEs are handled directly by implicit solvers (for example, BDF, Radau); higher-index problems need **index reduction** (Pantelides algorithm and dummy derivatives) before numerical solution.

---

### Mechanical Systems

#### Translational and Rotational Elements

| Element | Translational | Rotational |
| --- | --- | --- |
| **Inertia** | $F=m\dot v$ | $\tau=J\dot\omega$ |
| **Spring** | $F=k\,\Delta x$ | $\tau=k_t\,\Delta\theta$ |
| **Damper** | $F=b\,\Delta v$ | $\tau=b_t\,\Delta\omega$ |
| **Coulomb friction** | $F=F_c\,\text{sgn}(v)$ | $\tau=\tau_c\,\text{sgn}(\omega)$ |
| **Stribeck/Dahl/LuGre friction** | Velocity- and state-dependent | Same, in rotation |

**Gear / lever (transformer).** For an ideal gear ratio $N=\omega_1/\omega_2$: $\tau_2=N\tau_1$ and $\omega_2=\omega_1/N$. A load inertia $J_L$ reflected to the motor shaft is $J_L/N^2$.

#### Mass–Spring–Damper

$$m\ddot x+b\dot x+kx=F(t)$$

Natural frequency and damping ratio:

$$\omega_n=\sqrt{\frac{k}{m}},\qquad\zeta=\frac{b}{2\sqrt{km}}$$

State-space form with $x_1=x$, $x_2=\dot x$:

$$\dot{\mathbf x}=\begin{bmatrix}0&1\\-k/m&-b/m\end{bmatrix}\mathbf x+\begin{bmatrix}0\\1/m\end{bmatrix}F$$

#### Two-Mass Drive Train (Elastic Coupling)

Drive inertia $J_1$, load inertia $J_2$, shaft stiffness $k$ and damping $b$:

$$J_1\dot\omega_1=\tau_m-k(\theta_1-\theta_2)-b(\omega_1-\omega_2)$$



$$J_2\dot\omega_2=k(\theta_1-\theta_2)+b(\omega_1-\omega_2)-\tau_L$$

The first torsional (anti-resonance/resonance) frequencies are

$$\omega_{ar}=\sqrt{\frac{k}{J_2}},\qquad\omega_{r}=\sqrt{k\left(\frac{1}{J_1}+\frac{1}{J_2}\right)}$$

This explains why a rigid-body drive model fails when the control bandwidth approaches the torsional resonance, a common issue in servo drives and rolling mills.

#### Multibody and Robot Dynamics

For generalized coordinates $\mathbf q$ the **Euler–Lagrange equations** give

$$M(\mathbf q)\ddot{\mathbf q}+C(\mathbf q,\dot{\mathbf q})\dot{\mathbf q}+g(\mathbf q)=\boldsymbol\tau$$

where $M$ is the symmetric positive-definite inertia matrix, $C$ collects Coriolis and centrifugal terms, and $g$ gravity. Closed kinematic chains add constraints $\Phi(\mathbf q)=0$ with Lagrange multipliers (DAE form). Contact and impact introduce **hybrid/switching** behavior (with possible Zeno behavior in rigid models).

#### Practical Mechanical Phenomena

- **Backlash** (dead zone in gears), **stick–slip friction**, **elasticity** (shafts, belts, structures), **saturation** (torque and speed limits)
- **Flexible bodies**: modal superposition of a finite element model, $\ddot\eta_i+2\zeta_i\omega_i\dot\eta_i+\omega_i^2\eta_i=\phi_i^\top F$
- **Vibration**: rotating imbalance and bearing faults, important for condition monitoring models

---

### Electrical Systems

#### Circuit Elements and Laws

| Element | Relation |
| --- | --- |
| Resistor | $v=Ri$ |
| Capacitor | $i=C\,\dot v$ |
| Inductor | $v=L\,\dot i$ |
| Kirchhoff's current law (KCL) | $\sum i=0$ at a node |
| Kirchhoff's voltage law (KVL) | $\sum v=0$ around a loop |

Modeling methods: **modified nodal analysis (MNA)** (used by SPICE-type solvers and Simscape Electrical), state-space from independent capacitor voltages and inductor currents, and **averaged models** of switching converters.

#### Series RLC Circuit

$$L\frac{di}{dt}+Ri+\frac1C\int i\,dt=v_s(t)$$

with $\omega_0=1/\sqrt{LC}$ and $\zeta=\dfrac R2\sqrt{\dfrac CL}$.

#### DC Motor (Electromechanical Gyrator)

Armature circuit and mechanical equation:

$$L_a\frac{di_a}{dt}=v_a-R_ai_a-K_e\omega$$



$$J\frac{d\omega}{dt}=K_ti_a-b\,\omega-\tau_L$$

with back-EMF constant $K_e$ and torque constant $K_t$ (equal in SI units, $K_e=K_t=K$). The coupling is a **gyrator**: voltage–current on one side maps to speed–torque on the other. State-space form with $\mathbf x=[i_a,\ \omega]^\top$:

$$\dot{\mathbf x}=\begin{bmatrix}-R_a/L_a&-K/L_a\\K/J&-b/J\end{bmatrix}\mathbf x+\begin{bmatrix}1/L_a&0\\0&-1/J\end{bmatrix}\begin{bmatrix}v_a\\\tau_L\end{bmatrix}$$

The electrical time constant $\tau_e=L_a/R_a$ is usually much smaller than the mechanical time constant $\tau_m\approx JR_a/K^2$, so a **reduced model** often neglects armature inductance (singular perturbation).

#### AC Machines and Power Electronics

- **Induction and synchronous machines** are modeled in the **$dq$ rotating reference frame** after the **Clarke and Park transforms**, turning three-phase sinusoidal quantities into DC-like quantities for control (field-oriented control). Permanent magnet synchronous machine (PMSM) $dq$ equations:

$$v_d=R_si_d+L_d\frac{di_d}{dt}-\omega_eL_qi_q$$



$$v_q=R_si_q+L_q\frac{di_q}{dt}+\omega_e(L_di_d+\psi_{pm})$$



$$\tau_e=\tfrac32p\big[\psi_{pm}i_q+(L_d-L_q)i_di_q\big]$$

where $p$ is the number of pole pairs and $\omega_e=p\,\omega_m$.

- **Switching converters** (buck, boost, inverter): **switched models** (detailed, small time steps, hybrid system with events), **averaged models** (state-space averaging; continuous, suitable for control design), and **average-value models** for system-level simulation. Buck converter averaged model: $L\dot i_L=dV_{in}-v_o$, $C\dot v_o=i_L-v_o/R$ with duty cycle $d$.
- **Power-grid and microgrid models** use phasor (RMS) simulation for slow dynamics and electromagnetic transient (EMT) simulation for fast switching dynamics, with the choice driven by the time scale of interest.

---

### Thermal Systems

#### Heat Transfer Modes

| Mode | Law | Parameter |
| --- | --- | --- |
| **Conduction** | $\dot Q=-kA\,\dfrac{dT}{dx}$ (Fourier) | Thermal conductivity $k$ |
| **Convection** | $\dot Q=hA\,(T_s-T_\infty)$ (Newton) | Heat transfer coefficient $h$ |
| **Radiation** | $\dot Q=\varepsilon\sigma A\,(T_s^4-T_{sur}^4)$ (Stefan–Boltzmann) | Emissivity $\varepsilon$ |

Thermal resistance for a plane wall: $R_{th}=L/(kA)$; for convection: $R_{th}=1/(hA)$. Thermal capacitance: $C_{th}=mc_p$ (mass times specific heat).

#### Lumped Thermal Model

For a body at uniform temperature $T$ with heating power $P$ and ambient $T_a$:

$$C_{th}\frac{dT}{dt}=P-\frac{T-T_a}{R_{th}}$$

The thermal time constant is $\tau_{th}=R_{th}C_{th}$, and the step response is $T(t)=T_a+PR_{th}(1-e^{-t/\tau_{th}})$. The **lumped assumption** (uniform temperature) is valid when the **Biot number** is small:

$$\text{Bi}=\frac{hL_c}{k}\lesssim0.1$$

with $L_c=V/A_s$ the characteristic length. For larger Bi, use multi-node (Foster/Cauer network) or PDE models.

#### Thermal Networks and Distributed Models

- **Multi-node networks**: each node has a capacitance, linked by resistances; the state equation is

$$\mathbf C_{th}\dot{\mathbf T}=-\mathbf G\mathbf T+\mathbf B\mathbf u$$

with conductance matrix $\mathbf G$ (symmetric, positive semi-definite).

- **1D transient conduction**: $\rho c_p\,\partial_tT=\partial_x(k\,\partial_xT)+q'''$, discretized by finite volume or finite difference into a thermal network.
- **Heat exchangers**: effectiveness–NTU or log-mean temperature difference (LMTD) methods; dynamic models use lumped segments with fluid transport delay.
- **Fluid thermal transport**: $\rho c_pA\left(\partial_tT+v\,\partial_xT\right)=\ldots$ (advection introduces transport delay).

#### Thermal Coupling in Industry 4.0 Assets

- **Electric motors and drives**: copper (I²R), iron, and switching losses heat windings and power modules; the **Foster network** of a semiconductor datasheet ($Z_{th}(t)=\sum R_i(1-e^{-t/\tau_i})$) feeds junction temperature estimation and lifetime models.
- **Machine tools**: thermal drift of spindle and frame causes positioning error; thermal models support compensation.
- **Batteries**: heat generation $I^2R_{int}$ plus entropic terms; thermal runaway risk requires validated models and independent protection.
- **Furnaces, reactors, ovens**: large time constants and transport delays dominate control design.
- **Data-center and enclosure cooling**: airflow and heat-sink networks.

Because thermal time scales (seconds to hours) are far slower than electrical or mechanical dynamics, thermal states are often simulated in a **slow subsystem** and coupled through averaged loss power (see co-simulation below).

---

### Hydraulic and Pneumatic Systems

#### Fluid Elements

| Element | Relation |
| --- | --- |
| **Fluid capacitance (compressibility)** | $\dfrac{dP}{dt}=\dfrac{\beta}{V}\left(Q_{in}-Q_{out}-\dot V\right)$, bulk modulus $\beta$ |
| **Fluid inertance (line)** | $\Delta P=I_f\dfrac{dQ}{dt}$, $I_f=\dfrac{\rho\ell}{A}$ |
| **Laminar resistance** | $\Delta P=R_fQ$, $R_f=\dfrac{128\mu\ell}{\pi d^4}$ (Hagen–Poiseuille) |
| **Orifice (turbulent)** | $Q=C_dA_o\sqrt{\dfrac{2|\Delta P|}{\rho}}\,\text{sgn}(\Delta P)$ |
| **Tank (open)** | $A_t\dfrac{dh}{dt}=Q_{in}-Q_{out}$, $P=\rho gh$ |

The square-root orifice law has **infinite slope at $\Delta P=0$**, which can cause numerical difficulties; models often **regularize** it near zero (laminar–turbulent transition smoothing, for example with a critical Reynolds number).

#### Tank Level (Torricelli Outflow)

$$A\frac{dh}{dt}=Q_{in}-C_dA_o\sqrt{2gh}$$

A nonlinear first-order system with equilibrium $h^*=\dfrac{Q_{in}^2}{2g\,C_d^2A_o^2}$. Linearizing about $h^*$ gives $\delta\dot h=-\dfrac{1}{\tau}\delta h+\dfrac1A\delta Q_{in}$ with $\tau=\dfrac{2Ah^*}{Q_{in}}$. Coupled tanks form interacting multi-tank systems typical in process-control teaching and plants.

#### Hydraulic Cylinder with Servo Valve

Piston of area $A_p$, load mass $m$, chamber pressures $P_1$, $P_2$:

$$m\ddot x=A_p(P_1-P_2)-b\dot x-F_L$$



$$\frac{V_1}{\beta}\dot P_1=Q_1-A_p\dot x,\qquad\frac{V_2}{\beta}\dot P_2=A_p\dot x-Q_2$$

with valve flow $Q_i$ from orifice equations driven by spool position $x_v$. The load pressure $P_L=P_1-P_2$ and the **hydraulic natural frequency**

$$\omega_h=\sqrt{\frac{4\beta A_p^2}{V_tm}}$$

(where $V_t$ is total fluid volume) dominate the achievable bandwidth. Hydraulic actuators exhibit strong nonlinearity (valve flow-pressure coupling, friction, leakage, temperature-dependent viscosity and bulk modulus, air entrainment lowering effective $\beta$).

#### Pumps, Motors, and Efficiency

Ideal pump/motor is a gyrator: $Q=D\,\omega$ and $\tau=D\,\Delta P$ (displacement $D$ in m³/rad). Real machines include volumetric efficiency $\eta_v$ (leakage) and mechanical efficiency $\eta_m$ (friction); overall efficiency $\eta=\eta_v\eta_m$. The pump power $P_{hyd}=\Delta P\cdot Q$ equals shaft power times efficiency.

#### Pipe Dynamics and Water Hammer

For long lines, the **lumped RLC** line model suffices at low frequency; wave effects (water hammer, acoustic resonance) require distributed models via the **method of characteristics** or transmission-line elements. The wave speed is

$$a=\sqrt{\frac{\beta_{eff}}{\rho}}$$

with $\beta_{eff}$ accounting for pipe elasticity and entrained air.

#### Pneumatic Systems

Gas compressibility makes the **ideal gas law** $PV=mR_gT$ central. Chamber pressure dynamics (adiabatic or polytropic):

$$\dot P=\frac{\gamma R_gT}{V}\dot m-\frac{\gamma P}{V}\dot V$$

Valve mass flow uses compressible orifice (choked-flow) equations with a critical pressure ratio $\approx0.528$ for air. Pneumatic actuators are lower-stiffness, more compliant, and more nonlinear than hydraulic ones; they are common in pick-and-place, grippers, and packaging.

---

### Cross-Domain Coupling Examples

| System | Domains | Coupling element |
| --- | --- | --- |
| **DC/AC motor drive** | Electrical ↔ mechanical | Gyrator (torque constant, back-EMF) |
| **Motor with heat** | Electrical → thermal | Loss power $I^2R$, temperature-dependent resistance $R(T)=R_0[1+\alpha(T-T_0)]$ |
| **Electro-hydraulic servo** | Electrical → hydraulic → mechanical | Valve solenoid force, pump/motor gyrator, cylinder transformer |
| **Pump station** | Electrical → mechanical → hydraulic | Motor, shaft inertia, pump head curve |
| **Heat exchanger loop** | Hydraulic ↔ thermal | Mass flow transports enthalpy |
| **Battery pack** | Electrical ↔ thermal | Joule heating and temperature-dependent internal resistance |
| **Machine tool** | Mechanical ↔ thermal | Friction heat, thermal expansion changing geometry |
| **Piezo/solenoid actuators** | Electrical ↔ mechanical | Magnetic/electrostatic coupling |

Temperature dependence is a frequent source of strong coupling: resistance, viscosity, bulk modulus, friction, and magnetic properties all vary with temperature, so isolated single-domain models can be systematically wrong at operating extremes.

---

### Numerical Aspects

#### Stiffness and Solver Choice

Multi-domain plants combine very fast and very slow modes. The **stiffness ratio** $\max|\text{Re}(\lambda_i)|/\min|\text{Re}(\lambda_i)|$ of the Jacobian indicates difficulty. Explicit solvers (RK4, Dormand–Prince) require steps limited by the fastest mode; **implicit solvers** (BDF/Gear, Radau, Rosenbrock) are preferable for stiff problems.

| Problem | Typical solver |
| --- | --- |
| Non-stiff ODE | Dormand–Prince (RK45), Adams |
| Stiff ODE/DAE | BDF (CVODE, DASSL, IDA), Radau, Rosenbrock |
| Real-time hardware-in-the-loop | Fixed-step (explicit low-order or fixed-step implicit) with small step |
| Hybrid with discontinuities | Variable-step with **zero-crossing (event) detection** |

#### Discontinuities and Events

Friction, valves, switching converters, saturation, and contact create **state events**; solvers must locate events accurately and restart integration. Excessive chattering can produce **numerical Zeno behavior**, mitigated by smoothing (for example, replacing $\text{sgn}$ with $\tanh(v/\epsilon)$), hysteresis, or dedicated stick–slip logic.

#### Algebraic Loops and Initialization

Unintended algebraic loops in causal models cause errors or slowdowns; break them with explicit dynamics (a small lag or a fixed-point solver) only where physically justified. **Consistent initialization** of DAEs (pressures, currents, constraints) is essential; poor initial values cause solver failure.

#### Discretization for Control and Real-Time

Convert a linear plant to discrete time with sample time $T_s$ by zero-order hold:

$$A_d=e^{AT_s},\qquad B_d=\int_0^{T_s}e^{A\tau}B\,d\tau$$

Sampled implementations must respect the Nyquist criterion for the fastest relevant mode; hydraulic and electrical modes may force very small $T_s$ for hardware-in-the-loop.

---

### Worked Example: Motor–Gearbox–Load with Thermal Coupling

**Description.** A DC motor drives an inertial load through an elastic shaft. Winding resistance rises with temperature, and winding heat follows a lumped thermal model.

State vector: $[i_a,\ \omega_m,\ \omega_L,\ \Delta\theta,\ T]$.

$$L_a\dot i_a=v_a-R(T)\,i_a-K\omega_m$$



$$J_m\dot\omega_m=Ki_a-b_m\omega_m-k\,\Delta\theta-c\,(\omega_m-\omega_L)$$



$$J_L\dot\omega_L=k\,\Delta\theta+c\,(\omega_m-\omega_L)-b_L\omega_L-\tau_L$$



$$\dot{\Delta\theta}=\omega_m-\omega_L$$



$$C_{th}\dot T=R(T)\,i_a^2-\frac{T-T_a}{R_{th}},\qquad R(T)=R_0\big[1+\alpha(T-T_0)\big]$$

```python
import numpy as np
from scipy.integrate import solve_ivp

# Parameters (illustrative values, SI units)
La, R0, K = 2e-3, 0.8, 0.12
Jm, JL = 2e-4, 6e-4
bm, bL = 1e-4, 2e-4
k, c = 15.0, 0.02                    # shaft stiffness, shaft damping
Cth, Rth, Ta, T0, alpha = 25.0, 3.0, 25.0, 25.0, 0.0039

def vapp(t):   # voltage step at t=0.1 s
    return 24.0 if t >= 0.1 else 0.0

def tauL(t):   # load torque step at t=2.0 s
    return 0.05 if t >= 2.0 else 0.0

def rhs(t, x):
    ia, wm, wL, dth, T = x
    R = R0 * (1 + alpha * (T - T0))
    dia = (vapp(t) - R * ia - K * wm) / La
    dwm = (K * ia - bm * wm - k * dth - c * (wm - wL)) / Jm
    dwL = (k * dth + c * (wm - wL) - bL * wL - tauL(t)) / JL
    ddth = wm - wL
    dT = (R * ia**2 - (T - Ta) / Rth) / Cth
    return [dia, dwm, dwL, ddth, dT]

x0 = [0, 0, 0, 0, Ta]
sol = solve_ivp(rhs, (0, 60), x0, method="BDF", rtol=1e-6, atol=1e-9,
                max_step=0.01)          # max_step so input steps are not skipped

ia, wm, wL, dth, T = sol.y
print(f"Steady speed   : {wL[-1]:.2f} rad/s")
print(f"Winding temp   : {T[-1]:.1f} degC")
print(f"Peak current   : {ia.max():.1f} A")
print(f"Solver steps   : {len(sol.t)}")
```

**Output**

Qualitative expectation (the numbers depend on the illustrative parameters; behavior may vary with solver settings and parameter values): the current peaks right after the voltage step and then settles as back-EMF builds; the load speed shows a damped torsional oscillation near $\sqrt{k(1/J_m+1/J_L)}$ before settling; the load-torque step increases current and heating; and temperature rises slowly with time constant near $R_{th}C_{th}=75$ s, so within 60 s the winding has not reached steady state. The BDF solver handles the stiffness between the millisecond electrical mode and the tens-of-seconds thermal mode.

---

### Parameter Identification and Validation

| Domain | Typical identification approach |
| --- | --- |
| **Electrical** | Impedance measurement, DC resistance, locked-rotor and no-load tests, inductance from step response |
| **Mechanical** | Run-down (coast-down) tests for inertia and friction, frequency response (chirp/sine sweep) for resonance and stiffness |
| **Thermal** | Step-power heating and cooling curves, fit $R_{th}$ and $C_{th}$ (or multi-exponential Foster fit) |
| **Hydraulic** | Pressure–flow orifice characterization, bulk modulus from compressibility tests, leakage tests |
| **Combined** | **Grey-box estimation**: fix known structure, estimate parameters by nonlinear least squares, Kalman filtering, or Bayesian methods |

**Workflow notes.**

- Perform **sensitivity analysis** to find which parameters dominate outputs and deserve accurate measurement.
- Check **structural and practical identifiability**: some parameter combinations (for example, $R_{th}$ and $C_{th}$ from low-excitation data) cannot be separated from limited data.
- Validate with data **not used for fitting** (cross-validation) and quantify uncertainty; report error metrics (RMSE, normalized error, coverage of uncertainty bands).
- Track **operating-point dependence**: parameters such as friction, viscosity, and bulk modulus change with temperature, load, and wear, so a single parameter set may not hold across the envelope.

---

### Model Fidelity, Reduction, and Selection

```mermaid
flowchart TD
    A[Define purpose: control design, sizing, fault study, digital twin, HIL] --> B[Identify relevant physical domains and time scales]
    B --> C{Spatial detail needed?}
    C -- Yes --> D[PDE: FEM/FVM/CFD, later reduce via modal or POD]
    C -- No --> E[Lumped-parameter model: ODE/DAE]
    D --> F[Reduced-order model]
    E --> F
    F --> G[Choose formalism: bond graph, Modelica, Simscape, block diagram]
    G --> H[Select solver and step: stiff vs non-stiff, fixed vs variable, events]
    H --> I[Identify parameters from measurements]
    I --> J[Validate on independent data, quantify uncertainty]
    J --> K{Fit for purpose?}
    K -- No --> L[Refine structure or parameters, or simplify]
    L --> F
    K -- Yes --> M[Deploy: simulation, co-simulation, HIL, digital twin]
```

**Fidelity guidelines.**

| Question | Suggested fidelity |
| --- | --- |
| Controller tuning for slow process | Low-order lumped linear model |
| Servo drive with resonance | Two-mass model plus friction and delay |
| Converter efficiency study | Switched model with loss models |
| Thermal protection and derating | Multi-node thermal network coupled to loss maps |
| Hydraulic actuator control | Nonlinear pressure dynamics, valve flow, friction |
| Real-time digital twin | Reduced-order or surrogate model, periodically recalibrated |
| Safety analysis | Conservative bounding models with explicit uncertainty |

**Model reduction techniques:** time-scale separation and singular perturbation, balanced truncation for linear systems, modal truncation, proper orthogonal decomposition (POD) for PDE data, and lookup-table surrogates of expensive sub-models.

---

### Tools and Standards

| Tool / standard | Role |
| --- | --- |
| **Modelica** (language) with **OpenModelica, Dymola, SimulationX, Wolfram SystemModeler, OpenModelica-based libraries** | Acausal multi-domain modeling; Modelica Standard Library covers electrical, mechanical, thermal, fluid |
| **MATLAB/Simulink with Simscape (Electrical, Driveline, Fluids, Multibody)** | Physical networks with causal controllers |
| **Bond-graph tools (20-sim, BondLab, Modelica bond-graph libraries)** | Energy-based multi-domain modeling |
| **SPICE-family (LTspice, ngspice, PLECS, PSIM)** | Circuit and power-electronics simulation |
| **FEM/CFD (Ansys, COMSOL, OpenFOAM, Abaqus)** | Distributed thermal, structural, and flow modeling |
| **AMESim, Hopsan** | Hydraulic, pneumatic, and thermal-hydraulic systems |
| **Multibody (Adams, MuJoCo, Drake, RecurDyn, Simpack)** | Rigid and flexible multibody dynamics |
| **Python (SciPy, CasADi, Pyomo-DAE, PyBaMM, SimPy for discrete layers)** | Scripted models, optimization, identification |
| **FMI / FMU** (Functional Mock-up Interface) | Standard for exchanging and co-simulating models as black-box units |
| **SSP** (System Structure and Parameterization) | Standard describing how FMUs connect |
| **DCP** (Distributed Co-simulation Protocol) | Real-time distributed co-simulation |

[Unverified] Tool names, library coverage, and feature support differ across versions and licenses; consult current documentation.

---

### Connection to Co-Simulation and Digital Twins

Physical subsystems from different domains and different tools are commonly packaged as **Functional Mock-up Units (FMUs)** and coupled by a **master algorithm**. The physical modeling choices made here determine co-simulation behavior:

- **Time-scale separation**: fast electrical models and slow thermal models can run with different step sizes (**multi-rate** co-simulation), exchanging averaged or sampled variables at communication points.
- **Coupling variable choice**: exchanging effort and flow variables across an interface in the wrong causality can create algebraic loops; **explicit coupling** (Jacobi or Gauss–Seidel) introduces delay-induced errors and may destabilize stiff or strongly coupled systems.
- **Power-consistent coupling**: because effort times flow is power, interface errors correspond to spurious energy creation or loss; **energy-conserving** or **power-bond** coupling schemes and interface correction (for example, extrapolation of inputs, adaptive step size) improve stability.
- **Capacitive vs inductive coupling**: coupling through a stiff capacitor-like (compliant) interface is typically more robust under explicit schemes than coupling through a stiff algebraic constraint; the **coupling type** guides the choice of which side to model as "effort-in/flow-out."
- **Digital-twin synchronization**: physical models are continuously **calibrated** against plant data (parameter estimation, state estimation by Kalman or moving-horizon filters), with thermal and wear parameters updated at slower rates than electrical and mechanical parameters.

---

### Industry 4.0 Application Contexts

- **Servo and motion control**: Two-mass, friction, and thermal models support tuning, notch-filter design, and torque derating.
- **Electric drives and e-mobility**: Coupled electrical, thermal, and mechanical models size inverters, cooling, and battery packs; efficiency maps feed energy-consumption analysis.
- **Hydraulic and pneumatic automation**: Presses, injection molding, mobile machinery, and gripper systems modeled for response, energy loss, and pressure-spike analysis.
- **Process plants**: Tank networks, heat exchangers, reactors, and piping modeled for control and operator training simulators.
- **Virtual commissioning**: Plant models connected to PLC code (software-in-the-loop) to test sequences and interlocks before hardware exists.
- **Predictive maintenance and condition monitoring**: Physics-based models generate expected behavior; residuals between model and measurement indicate faults (bearing wear, leakage, fouling), often combined with data-driven classifiers.
- **Energy management**: Models of motors, compressors, pumps, and thermal storage support optimization of plant energy use and demand response.
- **Hardware-in-the-loop (HIL)**: Real-time reduced plant models drive controller hardware through I/O at fixed steps.
- **Design space exploration**: Parametric multi-domain models run in batch for sizing and robustness studies.

---

### Common Pitfalls

- **Wrong time scale assumptions**: Neglecting fast dynamics may hide resonance and instability; keeping all fast dynamics makes the simulation needlessly slow. Perform time-scale analysis first.
- **Ignoring temperature dependence**: Resistance, viscosity, friction, and bulk modulus change with temperature; models validated at one temperature may fail elsewhere.
- **Lumped model outside its validity**: Applying a single-node thermal model when the Biot number is large, or ignoring fluid transport delay in long pipes.
- **Unit and sign errors**: Mixed units (rpm vs rad/s, bar vs Pa, °C vs K), inconsistent sign conventions at ports, and wrong torque-constant units are frequent defects; check by energy and dimensional analysis.
- **Violating energy consistency**: Models with spurious energy sources (for example, interface errors in co-simulation, non-passive friction implementations) can show unphysical gain.
- **Stiffness mishandled**: Using explicit solvers on stiff models produces tiny steps or divergence; using too-loose tolerances hides errors.
- **Discontinuity chatter**: Sharp friction or valve switching without regularization or event handling causes solver stalls.
- **Inconsistent initial conditions** for DAEs and hydraulic/pneumatic chambers (pressure at zero volume, unrealistic pre-charge).
- **Orifice law singularity** at zero pressure drop without smoothing.
- **Unmodeled actuator and sensor dynamics**: Saturation, rate limits, sensor filtering, and delays often dominate loop behavior but are omitted.
- **Overfitting parameters** to a single test and extrapolating outside the identified range.
- **Confusing validation with verification**: Correct implementation of equations (verification) does not prove the equations represent the plant (validation).
- **Treating a digital twin as static**: Wear, fouling, and aging shift parameters; models need re-identification.
- **Relying on simulation for safety certification** without documented validity bounds and conservative margins.

---

### Design Checklist

1. State the purpose (control design, sizing, fault analysis, real-time use) and the questions the model must answer.
2. List the energy domains involved and their characteristic time scales; decide which dynamics to resolve and which to treat as quasi-static.
3. Select the formalism (bond graph, Modelica acausal, Simscape network, block diagram) and the fidelity level; use PDE/FEM only where spatial effects matter, then reduce.
4. Write balance laws and constitutive relations per domain; check units, sign conventions, and energy consistency.
5. Identify cross-domain couplings (gyrators, temperature-dependent parameters) and include those that matter at the operating range.
6. Determine causality, check for algebraic loops and DAE index, and plan consistent initialization.
7. Choose solver type and settings (stiff vs non-stiff, fixed vs variable step, event handling); regularize discontinuities.
8. Collect or design experiments for parameter identification; assess identifiability and sensitivity.
9. Validate against independent data across the operating envelope; document accuracy, validity range, and uncertainty.
10. Package the model for reuse (FMU, library component) with documented interfaces, units, and assumptions; version and re-calibrate as the plant ages or changes.

---

**Conclusion**

Physical system modeling translates conservation laws and component characteristics into mathematical models for mechanical, electrical, thermal, and hydraulic (and pneumatic) subsystems. A unifying effort–flow–energy viewpoint, expressed in bond graphs, Modelica, or Simscape, exposes the same building blocks (resistance, capacitance, inertance, transformers, gyrators, sources) across domains and makes multi-domain coupling systematic. Lumped ODE/DAE models serve control and system-level simulation, while distributed models and model reduction extend fidelity where spatial effects matter. Successful practice depends on choosing fidelity by purpose, handling stiffness, events, and DAE initialization numerically, identifying and validating parameters against data, and respecting validity ranges. These models underpin virtual commissioning, hardware-in-the-loop testing, predictive maintenance, and digital twins, and they become the units exchanged in FMI-based co-simulation. Model accuracy, solver performance, and parameter values vary with the system, tool, and operating conditions, so validation against measurements remains essential.

**Next Steps**

- Implement the motor–elastic-shaft–thermal example in Modelica or Simscape and compare the results with the SciPy simulation.
- Fit $R_{th}$ and $C_{th}$ of a motor winding from a measured heating curve and test the model on an independent duty cycle.
- Build a hydraulic cylinder model with a servo valve, linearize it at an operating point, and compare its frequency response with $\omega_h$.
- Export two subsystems (electrical drive, thermal network) as FMUs and test explicit co-simulation with different step sizes and coupling schemes.
- Reduce a finite-element thermal model to a low-order network using balanced truncation and quantify the approximation error.

**Related Topics**

- Bond Graph Modeling and Causality
- Modelica and Acausal Equation-Based Modeling
- Differential-Algebraic Equations and Index Reduction
- Numerical Integration of Stiff and Hybrid Systems
- Functional Mock-up Interface (FMI) and FMUs
- Co-Simulation Master Algorithms and Coupling Stability
- Parameter Identification and Grey-Box Modeling
- Model Order Reduction
- Electric Drive and Power Electronics Modeling
- Thermal Management and Heat Transfer Modeling
- Fluid Power Modeling (Hydraulics and Pneumatics)
- Multibody Dynamics and Robotics Modeling
- Hardware-in-the-Loop and Software-in-the-Loop Simulation
- Digital Twin Calibration and State Estimation