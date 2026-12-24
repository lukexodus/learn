## System Identification for Robotic Systems


### Overview

System identification is the process of determining unknown physical parameters of a robotic system — link masses, centers of mass, inertia tensors, friction coefficients, actuator characteristics — from measured input-output data, rather than relying solely on CAD-derived nominal values. This is necessary because CAD models frequently omit or approximate cabling, fasteners, paint, and manufacturing tolerances, while friction and actuator dynamics are generally not well-characterized by design specifications alone and must be empirically measured.

### Why System Identification Is Necessary

**Key Points**

- Model-based control techniques (computed-torque control, feedforward dynamic compensation) require an accurate dynamic model; parameter errors translate directly into torque-tracking errors, degrading control performance
- CAD-derived inertial parameters are typically only approximate: they capture the nominal designed geometry and material properties but commonly omit or approximate wiring harnesses, connectors, paint/coatings, and as-manufactured deviations from nominal dimensions
- Friction parameters (Coulomb, viscous, Stribeck coefficients) and actuator characteristics (motor torque constants, gear efficiency, backlash) generally cannot be derived from CAD at all and must be identified empirically from the physical system

### Inertial Parameter Identification

#### Linear-in-Parameters Formulation

**Key Points**

- A key mathematical property exploited in dynamics identification: the manipulator equation of motion $\tau = M(q)\ddot{q} + C(q,\dot{q})\dot{q} + G(q)$ is **linear in the inertial parameters** (link masses, first mass moments, inertia tensor components), even though it is highly nonlinear in the kinematic variables $q, \dot{q}, \ddot{q}$
- This allows the dynamics to be rewritten in **regressor form**:

$$\tau = Y(q,\dot{q},\ddot{q}) \, \phi$$

where $\phi$ is a vector of unknown inertial parameters and $Y(q,\dot{q},\ddot{q})$ is a known "regressor" matrix computed purely from measured/commanded kinematic quantities

- Given multiple measurements of $(q, \dot{q}, \ddot{q}, \tau)$ collected while the robot executes a suitably varied trajectory, $\phi$ can be estimated via standard linear least-squares regression: $\hat{\phi} = (Y^TY)^{-1}Y^T\tau$

#### Base Parameters and Identifiability

**Key Points**

- Not all individual inertial parameters are independently identifiable from external torque/motion measurements alone — certain linear combinations of parameters (called **base parameters**) are all that can be uniquely determined, since some individual parameters (e.g., certain inertia tensor components of a link with limited motion range) have negligible or fully-coupled effect on measurable joint torques
- Practical identification procedures first determine the identifiable base parameter set for a given manipulator (via numerical or symbolic rank analysis of the regressor matrix) before attempting estimation, since attempting to identify non-identifiable individual parameters directly produces an ill-conditioned (singular or near-singular) regression problem

#### Exciting Trajectories

**Key Points**

- The quality of parameter estimates depends critically on the trajectory used during data collection — a trajectory that only lightly exercises certain joints or motion directions provides little information about the parameters that primarily affect those joints/directions, leading to poorly-conditioned (high-variance) estimates
- **Exciting trajectories** are specifically designed (often via optimization, maximizing a measure such as the condition number of the resulting regressor matrix) to produce rich, well-conditioned data across the full range of joint motions and velocities relevant to the robot's intended operation, rather than using arbitrary or simple motions (e.g., pure sinusoids on a single joint at a time) which tend to under-excite cross-coupling terms

### Friction Parameter Identification

**Key Points**

- Typically performed via constant-velocity experiments: commanding the manipulator (or individual joint) to move at a series of fixed velocities and measuring the steady-state torque required, isolating friction effects from inertial/gravity effects since acceleration is zero and gravity contribution can be independently characterized or held constant
- The measured torque-vs-velocity data is then fit to the chosen friction model (Coulomb-viscous, or extended with a Stribeck term), typically via nonlinear least-squares given the friction model's parametric structure
- **Practical complication**: friction can vary with temperature, load, and wear over a robot's operational lifetime, meaning identified friction parameters may drift from their initially-measured values; [Inference] periodic re-identification or adaptive friction compensation schemes are sometimes employed in applications where this drift is operationally significant, though the practical necessity varies substantially by application and duty cycle

### System Identification Pipeline

```mermaid
flowchart TD
    A[Define candidate parameter set: masses, COMs, inertias, friction coeffs] --> B[Determine identifiable base parameters via regressor rank analysis]
    B --> C[Design exciting trajectory optimizing regressor conditioning]
    C --> D[Execute trajectory on physical robot, log q, qdot, qddot, tau]
    D --> E[Filter/differentiate raw sensor data for qddot estimate]
    E --> F[Construct regressor matrix Y from logged kinematic data]
    F --> G[Solve least-squares regression: phi_hat = pinv Y * tau]
    G --> H[Validate: predict torque on held-out trajectory, compare to measured]
    H --> I{Prediction error acceptable?}
    I -->|No| J[Revisit trajectory design or parameter set, refit]
    J --> C
    I -->|Yes| K[Deploy identified parameters in dynamic model]
```

### Regressor-Based Identification Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260">
\<style\>
.node { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 1.5; }
.op { fill: #fdeecd; stroke: #b8860b; stroke-width: 1.5; }
.out { fill: #e6f4ea; stroke: #2e7d32; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
\</style\>
<rect class="node" x="20" y="30" width="200" height="50" />
<text class="label" x="120" y="60" text-anchor="middle">Measured q, q̇, q̈, τ</text>
<rect class="op" x="280" y="30" width="200" height="50" />
<text class="label" x="380" y="60" text-anchor="middle">Regressor Y(q,q̇,q̈)</text>
<rect class="node" x="280" y="120" width="200" height="50" />
<text class="label" x="380" y="150" text-anchor="middle">Measured τ vector</text>
<rect class="out" x="540" y="75" width="180" height="50" />
<text class="label" x="630" y="100" text-anchor="middle">φ̂ = (YᵀY)⁻¹Yᵀτ</text>
<line x1="220" y1="55" x2="280" y2="55" stroke="#555" stroke-width="1.5" marker-end="url(#ai2)" />
<line x1="480" y1="55" x2="540" y2="90" stroke="#555" stroke-width="1.5" marker-end="url(#ai2)" />
<line x1="480" y1="145" x2="540" y2="110" stroke="#555" stroke-width="1.5" marker-end="url(#ai2)" />
</svg>

### Actuator and Transmission Identification

**Key Points**

- Beyond rigid-body inertial and friction parameters, accurate torque control also depends on accurate actuator characterization: motor torque constant $K_t$ (relating commanded current to output torque), gear ratio and transmission efficiency, and — for systems with non-negligible compliance — joint/transmission stiffness
- **Backlash and compliance**: geared transmissions commonly exhibit backlash (a small dead-zone of motion with no torque transmission) and finite stiffness (torsional compliance under load); [Inference] these effects are generally more significant for precision positioning tasks and for systems with lightweight, high-ratio transmissions (e.g., harmonic drives can exhibit measurable compliance under load) than for heavy-duty, low-ratio industrial drivetrains, though exact significance is design-specific
- Where significant, these effects are typically identified through separate, targeted experiments (e.g., applying known static loads and measuring resulting deflection for stiffness identification) rather than being folded into the same regressor-based rigid-body parameter estimation

### Practical Considerations

- **Acceleration estimation from encoder data**: joint acceleration $\ddot{q}$ is rarely measured directly and must typically be estimated via numerical differentiation of encoder-derived position or velocity signals, which amplifies measurement noise; appropriate filtering (e.g., low-pass filtering before differentiation, or model-based state estimation) is standard practice to avoid corrupting the regressor with excessive acceleration noise
- **Cross-validation**: identified parameters should be validated on trajectory data not used during the identification fit itself, since fitting error on the same data used for estimation can mask overfitting or poorly-conditioned identification, particularly when the excitation trajectory was not sufficiently rich
- **Iterative refinement in practice**: system identification is commonly an iterative process — an initial identification often reveals which parameters are poorly conditioned or which regions of motion were under-excited, informing a refined trajectory design for a follow-up data collection and re-fit

### Example

For a 3-DOF robotic arm requiring gravity-compensation identification (a common simplified identification task focusing only on $G(q)$ rather than full dynamic parameters):

1. The arm is commanded to hold a series of static poses spanning its workspace, with joint torques recorded at each pose (zero velocity and acceleration eliminates $M(q)\ddot{q}$ and $C(q,\dot{q})\dot{q}$ terms, isolating $\tau = G(q)$)
2. The gravity regressor (linear in each link's mass and center-of-mass parameters) is constructed from the known joint configuration at each pose
3. Least-squares regression across the collected static poses yields the identified mass/center-of-mass parameters, which are then validated by commanding a held-out set of static poses and comparing predicted versus measured holding torque

### Conclusion

System identification bridges the gap between nominal CAD-derived robot models and the actual physical system's dynamic behavior, exploiting the linear-in-parameters structure of manipulator dynamics to enable efficient least-squares estimation of inertial parameters from measured motion and torque data. Combined with dedicated friction and actuator characterization, accurate system identification is a prerequisite for high-performance model-based control, with exciting trajectory design and base-parameter identifiability analysis being the key practical considerations separating well-conditioned from poorly-conditioned identification results.

### Related Topics

- Rigid body dynamics fundamentals and the manipulator equation of motion
- Recursive Newton-Euler algorithm (used to construct the regressor matrix)
- Contact and friction modeling
- Computed-torque control and model-based feedforward compensation
- Exciting trajectory optimization for parameter identification
- Adaptive control for time-varying or uncertain dynamic parameters
- Sim-to-real transfer and parameter calibration for simulation