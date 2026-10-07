## Actuator Modeling: Electric Motors, Hydraulics, Pneumatics


### Overview

Actuator modeling bridges the gap between the idealized joint torque $\tau$ used in a manipulator's equations of motion and the physical mechanism that actually produces that torque. A rigid-body dynamics model treats $\tau$ as a directly commandable input, but no real actuator behaves this way: electric motors have current-limited torque response and electrical dynamics, hydraulic actuators have compressible-fluid and valve dynamics, and pneumatic actuators have highly nonlinear, compressible-gas behavior. Including actuator-level dynamics in simulation is often what separates a kinematically/dynamically correct digital twin from one that also reproduces realistic response lag, saturation, and disturbance rejection behavior — frequently the deciding factor in whether a controller tuned in simulation transfers successfully to real hardware.

---

### Electric Motor Actuators

Electric motors (brushed DC, brushless DC/BLDC, and increasingly common frameless/direct-drive motors in modern robotics) are the dominant actuator type in most articulated robots, mobile robot drivetrains, and humanoid joints.

#### DC Motor Electrical and Mechanical Model

The standard simplified DC motor model couples an electrical circuit equation with a mechanical torque-speed equation:

$$V = I R + L\frac{dI}{dt} + K_e \omega$$



$$\tau_{\text{motor}} = K_t I$$

where $V$ is applied voltage, $I$ is armature current, $R$ is winding resistance, $L$ is winding inductance, $K_e$ is the back-EMF constant, $\omega$ is motor angular velocity, $K_t$ is the torque constant, and $\tau_{\text{motor}}$ is the resulting output torque before any gear reduction. For a well-designed motor in SI units, $K_t$ and $K_e$ are numerically equal, a standard result of energy conservation in the ideal electromechanical model.

In many robotics simulation contexts, the electrical time constant $L/R$ is significantly faster than the mechanical dynamics of interest, and the inductance term is often neglected for simplicity, reducing the model to a simpler algebraic torque-speed relationship — though whether this simplification is acceptable for a given control bandwidth is implementation- and application-specific and should be checked rather than assumed. [Unverified: applicability of the reduced-order approximation depends on the specific motor's electrical time constant relative to the simulation's control bandwidth.]

#### Torque-Speed Curve and Saturation

Real motors exhibit a torque-speed limit: maximum torque decreases as speed increases (for a given supply voltage), and simulations aiming for actuator realism impose this constraint rather than allowing unlimited torque at any speed:

$$\tau_{\max}(\omega) = \tau_{\text{stall}} \left(1 - \frac{\omega}{\omega_{\text{no-load}}}\right)$$

This linear approximation is standard for permanent-magnet DC motors operating within their linear region; BLDC motors under field-oriented control can exhibit a flatter torque-speed profile up to a corner speed before rolling off, and the specific shape should be taken from the motor's datasheet or manufacturer characterization rather than assumed universal. [Unverified: exact torque-speed profile shape is motor-type and controller-dependent.]

#### Gear Reduction and Reflected Inertia

Nearly all robotic joints use gear reduction (or a similar transmission) between motor and joint, which affects both torque and effective inertia as seen at the joint:

$$\tau_{\text{joint}} = N \, \eta \, \tau_{\text{motor}}, \qquad J_{\text{reflected}} = N^2 J_{\text{motor}}$$

where $N$ is the gear ratio and $\eta$ is transmission efficiency (typically $0.7$–$0.95$ depending on gear type; [Unverified: exact efficiency is gearbox-model-specific and load-dependent]). The $N^2$ scaling of reflected inertia is a critical and frequently underestimated effect in simulation: even a small motor rotor inertia becomes significant at the joint once multiplied by $N^2$ for a high-reduction gearbox (e.g., harmonic drives with $N \sim 100$–$160$), often dominating the total effective joint inertia for lightweight links — a common source of simulation-to-reality mismatch when reflected inertia is neglected or approximated inaccurately.

#### Motor Model in Simulation Pipeline

```mermaid
flowchart TD
    A[Commanded voltage or current from controller] --> B[Electrical dynamics: R, L, back-EMF]
    B --> C[Compute motor torque via torque constant Kt]
    C --> D[Apply torque-speed saturation limit]
    D --> E[Apply gear ratio N and efficiency eta]
    E --> F[Add reflected inertia N-squared times motor inertia to joint dynamics]
    F --> G[Feed resulting joint torque into rigid-body equations of motion]
    G --> H[Integrate to get joint motion]
    H --> I[Feedback: joint velocity affects back-EMF, closing the loop]
    I --> B
```

#### Friction Modeling

Real joints exhibit friction not captured by the ideal rigid-body equations of motion, typically modeled as an additive torque term:

$$\tau_{\text{friction}} = F_v \dot\theta + F_c \, \text{sgn}(\dot\theta) + \tau_{\text{stribeck}}(\dot\theta)$$

combining **viscous friction** ($F_v \dot\theta$, proportional to velocity), **Coulomb (dry) friction** ($F_c \, \text{sgn}(\dot\theta)$, constant magnitude opposing motion), and optionally a **Stribeck effect** term capturing the reduction in friction just above zero velocity (the "stick-slip" transition region). The discontinuity at $\dot\theta = 0$ in the Coulomb term is a well-known numerical challenge for simulation, commonly handled via a smoothed approximation (e.g., $\tanh$ or similar) near zero velocity rather than the exact sign function, to avoid integrator instability. [Unverified: the specific smoothing approach and its parameters are implementation-specific and affect simulated low-speed behavior.]

---

### Hydraulic Actuators

Hydraulic actuators (common in heavy industrial robots, legged robots requiring high power density such as some quadrupeds, and construction/mining automation) use pressurized fluid to generate force, typically through a **servo valve** controlling flow into a piston/cylinder.

#### Basic Hydraulic Cylinder Model

The force output of a hydraulic cylinder is a function of the pressure differential across the piston:

$$F = (P_1 A_1 - P_2 A_2) - F_{\text{friction}}$$

where $P_1, P_2$ are pressures on each side of the piston and $A_1, A_2$ are the corresponding piston areas (differing for a single-rod cylinder due to the rod's cross-section). Pressure dynamics are governed by fluid compressibility and flow continuity:

$$\dot{P}_1 = \frac{\beta}{V_1(x)}\left(Q_1 - A_1\dot{x}\right)$$

where $\beta$ is the fluid's effective bulk modulus (including entrained air effects, which significantly reduce effective stiffness from the nominal fluid bulk modulus), $V_1(x)$ is the (position-dependent) chamber volume, and $Q_1$ is volumetric flow rate into that chamber, itself a nonlinear function of servo-valve spool position and the pressure differential (commonly modeled via an orifice equation, $Q \propto \text{sign}(\Delta P)\sqrt{|\Delta P|}$).

#### Servo Valve Dynamics

The valve itself has its own dynamics (often modeled as a second-order or first-order lag from command signal to spool position) that materially affects overall actuator bandwidth — in high-fidelity hydraulic actuator simulation, valve dynamics are frequently the dominant bandwidth-limiting factor rather than the mechanical load itself, though the specific relative contribution depends on valve model, cylinder sizing, and load characteristics for the system in question. [Unverified: relative bandwidth contribution is system-specific.]

#### Key Modeling Characteristics vs. Electric Motors

| Aspect | Electric motor | Hydraulic actuator |
| --- | --- | --- |
| Force/torque source | Current through windings | Pressure differential across piston |
| Bandwidth-limiting factor | Electrical time constant, controller | Valve dynamics, fluid compressibility |
| Compliance source | Generally low (unless intentionally series-elastic) | Fluid compressibility gives inherent, often significant, compliance |
| Power density | Moderate | High (favorable for heavy-load/high-force applications) |
| Simulation complexity | Moderate (well-established models) | Higher (nonlinear orifice flow, compressibility, temperature sensitivity) |
| Common simulation shortcuts | Reduced-order (skip electrical dynamics) | Reduced-order (linearized valve, constant bulk modulus) |

Because full nonlinear hydraulic simulation is computationally expensive and requires many parameters that are difficult to identify precisely (bulk modulus with entrained air, valve nonlinearities, temperature-dependent viscosity), digital twins of hydraulic robots frequently use a **linearized or reduced-order actuator model** for real-time simulation, reserving the full nonlinear model for offline, high-fidelity validation studies. [Unverified: the specific level of model reduction acceptable for a given control-validation task is application-dependent.]

---

### Pneumatic Actuators

Pneumatic actuators (common in soft robotics, low-cost automation, and applications requiring inherent compliance) use compressed air, and are characterized by strongly nonlinear, highly compressible-gas dynamics that make them the most complex of the three actuator types to model accurately.

#### Thermodynamic Chamber Model

Unlike (relatively) incompressible hydraulic fluid, air's compressibility must be modeled thermodynamically. A common simplified model treats each chamber as an open thermodynamic system with mass flow in/out:

$$\dot{P} = \frac{\kappa R_{\text{gas}} T}{V}\dot{m} - \frac{\kappa P}{V}\dot{V}$$

where $\kappa$ is the specific heat ratio, $R_{\text{gas}}$ is the specific gas constant, $T$ is temperature (often assumed constant or modeled with its own thermodynamic equation for higher fidelity), $V$ is chamber volume, and $\dot{m}$ is mass flow rate through the supply/exhaust valve — itself governed by compressible orifice flow equations distinguishing **choked** (sonic) and **unchoked** (subsonic) flow regimes depending on the pressure ratio across the orifice.

#### Key Characteristics

- **High compliance**: air's compressibility gives pneumatic actuators inherent spring-like behavior, useful for compliant/safe interaction (a deliberate design feature in some soft-robotics and human-collaborative applications) but complicating precise position control.
- **Nonlinear force-position-pressure relationship**: unlike a hydraulic cylinder's near-linear force-pressure relationship, pneumatic cylinder dynamics couple pressure, volume, and temperature nonlinearly, generally requiring either a full thermodynamic simulation or a carefully validated reduced-order/lookup-table model for real-time use.
- **Hysteresis and dead-band**: pneumatic valves commonly exhibit hysteresis and a dead-band near the zero-flow command, effects frequently included as empirical correction terms in practical models rather than derived from first principles, since first-principles friction and seal-related hysteresis modeling is difficult to characterize precisely. [Unverified: hysteresis magnitude and shape are highly component- and manufacturing-specific.]
- **Soft robotics variants**: pneumatic artificial muscles (PAMs, e.g., McKibben actuators) and soft continuum actuators use pneumatics in fundamentally different geometric configurations than a rigid piston-cylinder, requiring their own specialized force models (often relating internal pressure to a geometric contraction ratio) rather than the standard cylinder equations above.

---

### Comparative Actuator Modeling Summary

| Property | Electric motor | Hydraulic | Pneumatic |
| --- | --- | --- | --- |
| Governing physics | Electromagnetic | Fluid mechanics (incompressible-ish) | Thermodynamics (compressible gas) |
| Typical bandwidth | High | Moderate-high | Lower, valve/compressibility limited |
| Inherent compliance | Low (unless SEA) | Low-moderate | High |
| Precision positioning | Excellent | Good with high-quality servo valves | Challenging without added sensing/control |
| Simulation cost | Lowest (well-established, often linear/near-linear) | Moderate-high (nonlinear flow, compressibility) | Highest (full nonlinear thermodynamics for high fidelity) |
| Common robotics use cases | Most articulated arms, mobile bases, humanoids | Heavy industrial arms, some legged robots, construction equipment | Soft robotics, grippers, low-cost automation |

---

### Actuator Model Fidelity Levels in Simulation

A practical hierarchy of actuator modeling fidelity, chosen based on what the simulation needs to validate:

1. **Ideal torque source**: $\tau$ applied directly with no dynamics, saturation, or delay — appropriate for pure kinematic/high-level motion planning validation, not for control-loop tuning.
2. **First-order lag + saturation**: approximates actuator bandwidth limits and torque/force limits without full electrical, hydraulic, or thermodynamic detail — a common middle-ground choice for many digital twins used in trajectory and controller validation.
3. **Full physical model**: complete electrical/hydraulic/thermodynamic dynamics as described above, including friction, backlash, and nonlinear valve/flow behavior — used when the specific goal is validating low-level actuator control, actuator sizing, or diagnosing hardware-specific behavior.

The appropriate fidelity level is a modeling decision driven by what phenomenon the simulation is meant to validate, not a fixed standard — using full-fidelity hydraulic/pneumatic models for high-level motion planning validation adds substantial computational cost for little benefit, while using an ideal torque source to validate a control loop's disturbance rejection is likely to produce a controller that fails on real hardware.

---

### Actuator Dynamics Comparison Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" font-family="Helvetica, Arial, sans-serif">
<title>Signal Path Comparison: Electric, Hydraulic, and Pneumatic Actuation (svg_diagram)</title>
<rect x="0" y="0" width="720" height="380" fill="#ffffff" />
<text x="20" y="28" font-size="15" font-weight="bold" fill="#1a1a1a">Actuator Signal Paths: Electric vs. Hydraulic vs. Pneumatic (svg_diagram)</text>


<text x="20" y="70" font-size="12" font-weight="bold" fill="`#2980b9`">Electric Motor</text>

<rect x="140" y="50" width="90" height="35" rx="5" fill="`#eaf2f8`" stroke="`#2980b9`" />

<text x="150" y="72" font-size="10" fill="#333">Voltage/Current</text>

<line x1="230" y1="67" x2="280" y2="67" stroke="`#2980b9`" marker-end="url(#ar1)" />

<rect x="280" y="50" width="90" height="35" rx="5" fill="`#eaf2f8`" stroke="`#2980b9`" />

<text x="292" y="72" font-size="10" fill="#333">Back-EMF loop</text>

<line x1="370" y1="67" x2="420" y2="67" stroke="`#2980b9`" marker-end="url(#ar1)" />

<rect x="420" y="50" width="90" height="35" rx="5" fill="`#eaf2f8`" stroke="`#2980b9`" />

<text x="435" y="72" font-size="10" fill="#333">Gear + inertia</text>

<line x1="510" y1="67" x2="560" y2="67" stroke="`#2980b9`" marker-end="url(#ar1)" />

<rect x="560" y="50" width="90" height="35" rx="5" fill="`#d5f5e3`" stroke="`#27ae60`" />

<text x="580" y="72" font-size="10" fill="#333">Joint torque</text>



<text x="20" y="150" font-size="12" font-weight="bold" fill="`#e67e22`">Hydraulic</text>

<rect x="140" y="130" width="90" height="35" rx="5" fill="`#fdf2e9`" stroke="`#e67e22`" />

<text x="150" y="152" font-size="10" fill="#333">Valve command</text>

<line x1="230" y1="147" x2="280" y2="147" stroke="`#e67e22`" marker-end="url(#ar2)" />

<rect x="280" y="130" width="90" height="35" rx="5" fill="`#fdf2e9`" stroke="`#e67e22`" />

<text x="292" y="152" font-size="10" fill="#333">Orifice flow</text>

<line x1="370" y1="147" x2="420" y2="147" stroke="`#e67e22`" marker-end="url(#ar2)" />

<rect x="420" y="130" width="90" height="35" rx="5" fill="`#fdf2e9`" stroke="`#e67e22`" />

<text x="425" y="152" font-size="10" fill="#333">Pressure dynamics</text>

<line x1="510" y1="147" x2="560" y2="147" stroke="`#e67e22`" marker-end="url(#ar2)" />

<rect x="560" y="130" width="90" height="35" rx="5" fill="`#d5f5e3`" stroke="`#27ae60`" />

<text x="580" y="152" font-size="10" fill="#333">Piston force</text>



<text x="20" y="230" font-size="12" font-weight="bold" fill="`#8e44ad`">Pneumatic</text>

<rect x="140" y="210" width="90" height="35" rx="5" fill="`#f4ecf7`" stroke="`#8e44ad`" />

<text x="150" y="232" font-size="10" fill="#333">Valve command</text>

<line x1="230" y1="227" x2="280" y2="227" stroke="`#8e44ad`" marker-end="url(#ar3)" />

<rect x="280" y="210" width="90" height="35" rx="5" fill="`#f4ecf7`" stroke="`#8e44ad`" />

<text x="290" y="232" font-size="10" fill="#333">Mass flow</text>

<line x1="370" y1="227" x2="420" y2="227" stroke="`#8e44ad`" marker-end="url(#ar3)" />

<rect x="420" y="210" width="90" height="35" rx="5" fill="`#f4ecf7`" stroke="`#8e44ad`" />

<text x="425" y="232" font-size="10" fill="#333">Thermodynamics</text>

<line x1="510" y1="227" x2="560" y2="227" stroke="`#8e44ad`" marker-end="url(#ar3)" />

<rect x="560" y="210" width="90" height="35" rx="5" fill="`#d5f5e3`" stroke="`#27ae60`" />

<text x="580" y="232" font-size="10" fill="#333">Piston force</text>

<text x="20" y="290" font-size="10" fill="#777">All three ultimately produce joint torque/force, but differ substantially in dynamics, bandwidth, and nonlinearity along the way.</text>

<text x="20" y="308" font-size="10" fill="#777">Simulation fidelity should be matched to the phenomenon being validated (control tuning vs. high-level motion).</text>

</svg>

---

**Related Topics**

- Series elastic and variable-impedance actuator modeling
- Motor controller architectures: field-oriented control, commutation, current loops
- Friction identification and compensation techniques
- Reflected inertia and its impact on control bandwidth and stability
- Soft robotics and pneumatic artificial muscle (McKibben actuator) modeling
- Actuator sizing and selection for robot design
- Sim-to-real transfer challenges arising from actuator model mismatch