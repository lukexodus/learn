## Soft Robotics Kinematics and Actuation


### Overview

Soft robotics kinematics and actuation address the modeling and driving of continuum structures made from compliant, often hyperelastic materials rather than rigid links connected by discrete joints. Unlike rigid-body robotics, where kinematics reduces to a finite set of joint angles and Denavit-Hartenberg parameters, soft robots exhibit theoretically infinite degrees of freedom (DOF) because deformation is distributed continuously along the body. This section covers the mathematical frameworks used to describe soft robot shape and motion, the actuation technologies that generate the underlying deformation, and the coupling between material behavior and motion output.

### Fundamental Distinctions from Rigid-Body Kinematics

**Key Points**

- Rigid robots: finite DOF, motion described by discrete joint variables $\theta_i$, kinematics via homogeneous transformation matrices.
- Soft robots: infinite (or very high-dimensional) DOF, motion described by continuous curvature or strain fields along the body's arc length.
- The compliant structure itself stores and transmits deformation energy, meaning the "joint" is smeared across the material rather than localized.
- Because the mapping from actuation input to shape is governed by continuum mechanics (elasticity, viscoelasticity), soft robot kinematics is inherently coupled to statics and dynamics — you generally cannot solve kinematics without at least a quasi-static force balance.

A rigid manipulator's forward kinematics is a pure geometric mapping:

$$T_{0}^{n} = \prod_{i=1}^{n} A_i(\theta_i)$$

For a soft continuum segment, the analogous mapping requires a continuous curve $g(s) \in SE(3)$ parameterized by arc length $s \in [0, L]$, and $g(s)$ depends on strain fields that are themselves solutions to equilibrium equations, not free parameters.

### Piecewise Constant Curvature (PCC) Model

The most widely used simplified kinematic model for continuum soft manipulators (soft arms, tentacle-like manipulators, concentric tube-like soft actuators) is Piecewise Constant Curvature.

**Assumptions**

- Each segment of the soft body bends with constant curvature $\kappa$ along its length.
- Segment cross-sections remain undeformed (no local buckling or ovalization).
- Torsion within a segment is negligible or handled separately.
- Total length of each segment is either preserved (inextensible) or tracked as an independent variable (extensible PCC).

**Configuration Space Parameters**

Each constant-curvature segment is described by three configuration-space variables:

- $\kappa$ — curvature (1/m)
- $\phi$ — orientation angle of the bending plane
- $L$ — arc length of the segment (constant for inextensible case)

**Mapping to Task Space**

The homogeneous transformation for a single PCC segment from base to tip is:

$$T(\kappa, \phi, L) = \begin{bmatrix} \cos^2\phi(\cos(\kappa L)-1)+1 & -\sin\phi\cos\phi(\cos(\kappa L)-1) & \cos\phi\sin(\kappa L) & \frac{\cos\phi(1-\cos(\kappa L))}{\kappa} \\ -\sin\phi\cos\phi(\cos(\kappa L)-1) & \cos^2\phi(1-\cos(\kappa L))+\cos(\kappa L) & \sin\phi\sin(\kappa L) & \frac{\sin\phi(1-\cos(\kappa L))}{\kappa} \\ -\cos\phi\sin(\kappa L) & -\sin\phi\sin(\kappa L) & \cos(\kappa L) & \frac{\sin(\kappa L)}{\kappa} \\ 0 & 0 & 0 & 1 \end{bmatrix}$$

When $\kappa \to 0$, this reduces via L'Hôpital-type limits to a straight translation of length $L$ along the local z-axis, avoiding the singularity in the $1/\kappa$ terms.

For a multi-segment manipulator, the total forward kinematics is the product of successive segment transformations:

$$T_{tip} = \prod_{i=1}^{n} T_i(\kappa_i, \phi_i, L_i)$$

**Mapping Configuration Space to Actuator Space**

A second mapping layer converts $(\kappa, \phi, L)$ into actuator-specific commands — e.g., for a three-cable-driven segment with cables at radius $r$ spaced 120° apart, cable length changes $\Delta l_1, \Delta l_2, \Delta l_3$ relate to curvature and bending plane through:

$$\Delta l_i = \kappa \, r \cos\left(\phi - \frac{2\pi(i-1)}{3}\right) L$$

This decomposition — task space to configuration space to actuator space — is the standard three-layer kinematic architecture for continuum soft robots.

**[Inference]** PCC accuracy degrades under external loading, non-uniform actuation, or gravity-dominated large deflections, since the constant-curvature assumption is a modeling simplification rather than an exact physical law; actual curvature distributions are frequently non-uniform in these regimes.

### Cosserat Rod Theory

For higher-fidelity modeling, especially where PCC's constant-curvature assumption breaks down (variable curvature under distributed loads, torsion-bending coupling, gravity sag), Cosserat rod theory is the dominant continuum mechanics framework.

**Formulation**

A Cosserat rod represents the soft body as a one-dimensional curve $r(s) \in \mathbb{R}^3$ with an attached orthonormal frame $R(s) \in SO(3)$ at each arc-length position $s$, capturing both position and orientation (including twist) of the cross-section.

The strain variables are:

- Linear strain $v(s) = R^T(s) r'(s)$ (shear and extension)
- Angular strain $u(s)$, related to $R'(s) = R(s)\hat{u}(s)$ (curvature and torsion, where $\hat{u}$ is the skew-symmetric matrix form)

**Governing Equations (Static Cosserat Rod)**

Force and moment balance along the rod give a system of first-order ODEs:

$$n'(s) + f(s) = 0$$



$$m'(s) + r'(s) \times n(s) + l(s) = 0$$

where $n(s)$ and $m(s)$ are internal force and moment resultants, and $f(s)$, $l(s)$ are distributed external force and moment (e.g., gravity, contact, tendon loads). Constitutive relations link strains to internal loads via the rod's stiffness matrices $K_{se}$ (shear/extension) and $K_{bt}$ (bending/torsion):

$$n(s) = R(s) K_{se}(v(s) - v^*(s))$$



$$m(s) = R(s) K_{bt}(u(s) - u^*(s))$$

with $v^*, u^*$ representing intrinsic (unstressed reference) strains.

**Numerical Solution**

This boundary value problem is typically solved via shooting methods or finite differences, integrating the ODEs along arc length while satisfying boundary conditions at the base (fixed) and tip (free or loaded). Cosserat rod models are standard for tendon-driven continuum manipulators, catheter/endoscope robotics, and soft fingers with embedded reinforcement.

**[Inference]** Cosserat models offer substantially higher physical fidelity than PCC at the cost of significantly greater computational expense, which is why PCC remains preferred for real-time control while Cosserat formulations are more common in offline design and higher-accuracy simulation.

### Finite Element Method (FEM) Approaches

For soft robots with complex 3D geometry, anisotropic material distributions, or large deformations that exceed rod-like assumptions (e.g., pneumatic soft grippers with chambers, soft bodies with embedded stiffening fibers), full continuum FEM is used.

**Key Points**

- The body is discretized into elements (tetrahedra, hexahedra) with nodal displacement DOF.
- Hyperelastic constitutive models (Neo-Hookean, Mooney-Rivlin, Ogden) capture the large-strain, nonlinear stress-strain behavior typical of silicone elastomers.
- Actuation is modeled as boundary conditions or body forces (e.g., internal pressure on cavity walls, cable tension along embedded paths).
- Real-time FEM for control (as opposed to offline design analysis) commonly uses model order reduction techniques, since full FEM is generally too slow to run within a feedback control loop.

**SOFA Framework**

The SOFA (Simulation Open Framework Architecture) is a widely used open-source real-time FEM platform specifically applied to soft robotics research, supporting co-rotational FEM formulations for computational efficiency alongside inverse kinematics solvers for soft actuator control.

### Actuation Technologies

Soft robot actuation methods are categorized by their physical transduction mechanism. Each imposes distinct constraints on achievable force, speed, bandwidth, and integration complexity.

#### Pneumatic Actuation

**Pneumatic Networks (PneuNets)**

PneuNets consist of a series of internal air chambers embedded in an elastomeric body, typically bonded to an inextensible constraining layer (e.g., fiber mesh or a stiffer polymer strip) on one face. Pressurizing the chambers causes asymmetric expansion, producing bending toward the constrained side.

- Actuation input: pressure $P$ (typically 0-100 kPa for elastomer-based actuators, though ranges vary by design and material)
- Output: bending curvature approximately monotonic with $P$ in the low-pressure regime, becoming nonlinear at higher pressures due to material strain-stiffening
- Advantages: simple fabrication (soft lithography, molding), inherent compliance, safe human interaction
- Disadvantages: requires external pressure source (pump, compressor, valves), relatively low bandwidth, pressure-curvature relationship is hysteretic due to viscoelastic material response

**Fiber-Reinforced Actuators**

Embedding helically or axially wound inextensible fibers within the elastomer matrix constrains the expansion direction, enabling programmable motion primitives (pure elongation, pure bending, or twisting) from a single pressurized chamber depending on fiber winding angle relative to the actuator axis.

**McKibben Actuators (Pneumatic Artificial Muscles)**

A McKibben actuator consists of an inflatable rubber bladder surrounded by a braided mesh sleeve. Pressurization causes radial expansion, which the braid converts into axial contraction due to the fixed braid geometry.

The force-length-pressure relationship (ideal, frictionless, massless braid) is derived from the principle of virtual work:

$$F = \frac{\pi D_0^2 P}{4}\left(\frac{3\cos^2\theta - 1}{\sin^2\theta_0}\right)$$

approximated more commonly in engineering practice as:

$$F(P, \epsilon) = P \cdot \frac{\pi D_0^2}{4}\left(3(1-\epsilon)^2 \cos^2\theta_0 - 1\right)$$

where $\theta_0$ is the initial braid angle, $D_0$ is the initial diameter, and $\epsilon$ is the axial contraction strain. Maximum contraction occurs near $\theta_0 = 54.7°$ (the "magic angle"), where the actuator transitions between contraction-dominant and diameter-dominant behavior.

**[Unverified]** Exact force output coefficients vary meaningfully across commercial and custom-built McKibben actuator implementations due to braid friction, bladder wall thickness, and end-fitting losses not captured in the idealized model, so the equation above should be treated as a first-order design estimate rather than a precise predictor for any specific hardware unit.

#### Tendon/Cable-Driven Actuation

Tendons (cables, wires) routed through channels or eyelets along the soft body transmit tension from remotely located motors to the compliant structure, inducing bending or shape change.

- Kinematic coupling: tendon displacement $\Delta l$ maps to curvature via geometric relations dependent on tendon routing radius and path (as shown in the PCC actuator-space mapping above)
- Advantages: motors can be located remotely (reducing distal mass), fast response, precise force control possible
- Disadvantages: friction in routing channels causes hysteresis, tendons can only pull (not push), requiring antagonistic pairs or elastic restoring elements for bidirectional motion

#### Shape Memory Alloy (SMA) Actuation

SMA wires (typically NiTi/nitinol) exploit a temperature-dependent solid-state phase transformation between martensite (low-temperature, easily deformed) and austenite (high-temperature, original "trained" shape) phases.

- Actuation input: Joule heating via electrical current
- Strain recovery: up to approximately 8% for typical NiTi compositions, though practical cyclic actuation strain is usually limited to a smaller range (roughly 2-5%) to preserve fatigue life
- Advantages: high force-to-weight ratio, silent operation, can be embedded directly within elastomer matrices
- Disadvantages: slow cooling-limited actuation cycle (heating is fast via current, but cooling relies on passive heat dissipation to ambient), significant hysteresis between heating and cooling transformation curves, relatively low energy efficiency

#### Dielectric Elastomer Actuators (DEAs)

A DEA consists of a thin elastomeric dielectric film sandwiched between compliant electrodes. Applying a high voltage generates an electrostatic (Maxwell) pressure that compresses the film thickness-wise and expands it in-plane:

$$p = \varepsilon_0 \varepsilon_r \left(\frac{V}{t}\right)^2$$

where $\varepsilon_r$ is the relative permittivity, $t$ is the film thickness, and $V$ is applied voltage.

- Advantages: high bandwidth (fast response, suitable for oscillatory/vibrational actuation), muscle-like energy density
- Disadvantages: requires high voltage (often kilovolts), risk of electromechanical breakdown/pull-in instability at high strains, degradation over cyclic loading

#### Twisted and Coiled Actuators (TCAs)

Fabricated from twisted polymer fibers (commonly nylon or polyethylene fishing line) that are further coiled, TCAs contract axially when heated (thermally, via embedded resistive wire, or via Joule heating of a conductive coating), driven by the coupling between the polymer's thermal expansion and the helical fiber geometry.

- Advantages: extremely low-cost raw materials, very high specific work output relative to mass
- Disadvantages: thermal actuation shares the same slow-cooling bandwidth limitation as SMA, efficiency is generally low

#### Hydraulic Actuation

Similar in principle to pneumatic actuation but using incompressible fluid, hydraulic soft actuation provides higher force density and reduced compressibility-related compliance (useful when precise position control is prioritized over inherent softness), at the cost of added system mass (fluid, reservoir) and potential leakage concerns.

### Actuation Comparison Summary

| Actuation Type | Typical Bandwidth | Force Density | Key Limitation |
| --- | --- | --- | --- |
| Pneumatic (PneuNet) | Low-moderate | Moderate | External pump/valve dependency |
| Tendon-driven | Moderate-high | Moderate-high | Friction, unidirectional pull force |
| SMA | Low (cooling-limited) | High | Slow cycle time, hysteresis |
| DEA | High | Moderate | High voltage requirement |
| TCA | Low (cooling-limited) | High (specific) | Low efficiency |
| Hydraulic | Moderate | High | System mass, leakage risk |

**[Inference]** These bandwidth and force-density rankings represent general trends observed across the literature rather than fixed values, since actual performance depends strongly on specific geometry, material selection, and scale of a given implementation.

### Actuation-Kinematics Coupling Diagram

```mermaid
flowchart LR
    A[Actuator Command<br/>pressure, tension, voltage, current] --> B[Actuator Space]
    B -->|geometric mapping<br/>e.g. cable length to curvature| C[Configuration Space<br/>kappa, phi, L or strain field]
    C -->|forward kinematics<br/>PCC / Cosserat / FEM| D[Task Space<br/>SE3 pose of end effector]
    D -->|external load, contact, gravity| E[Statics / Force Balance]
    E -->|feedback into equilibrium| C
```

### Differential Kinematics and Jacobians

For velocity-level control and force mapping, a soft continuum Jacobian relates configuration-space velocities to task-space velocities, analogous to rigid-body Jacobians:

$$\dot{x} = J(q) \dot{q}$$

where $q = [\kappa, \phi, L]$ for a PCC segment (or the discretized strain field for Cosserat/FEM models). This Jacobian is obtained by differentiating the forward kinematics transformation $T(\kappa,\phi,L)$ with respect to each configuration variable. A second Jacobian layer, $\partial q/\partial a$ (configuration space to actuator space), completes the chain rule needed to map actuator velocities to end-effector velocities:

$$\dot{x} = J_x(q) \, J_q(a) \, \dot{a}$$

This composite Jacobian is used in resolved-rate control and for computing actuation forces from desired end-effector wrenches via $\tau = J^T F$.

### Example: Three-Segment Pneumatic Soft Arm

**Example**

Consider a soft manipulator arm built from three PCC segments in series, each independently actuated by three circumferentially arranged pneumatic chambers (a "trunk-like" design).

1. **Configuration space**: 9 total variables ($\kappa_i, \phi_i, L_i$ for $i=1,2,3$), though $L_i$ is often held approximately constant if chamber wall extensibility is small.
2. **Actuator-to-configuration mapping**: differential pressure across the three chambers in each segment determines $\kappa_i$ and $\phi_i$ for that segment, following a relation structurally similar to the cable-driven equation shown earlier, substituting pressure-induced moment for cable tension.
3. **Forward kinematics**: $T_{tip} = T_1(\kappa_1,\phi_1,L_1) \, T_2(\kappa_2,\phi_2,L_2) \, T_3(\kappa_3,\phi_3,L_3)$.
4. **Inverse kinematics**: given a desired tip pose, numerically solve for the 9 configuration variables (commonly underdetermined, requiring an optimization-based approach with a secondary objective such as minimum actuation energy or curvature smoothness).

**[Inference]** In practice, achieving decoupled independent control of $\kappa_i$ and $\phi_i$ per segment requires careful pressure-to-chamber calibration, since chamber cross-coupling (one chamber's pressure slightly affecting neighboring chamber wall stiffness) is common in soft multi-chamber designs.

### Soft Robot Micro-Scale Considerations (Bridging to Compliant Mechanisms)

At the micro scale, soft robotic kinematics increasingly merges with compliant mechanism design: flexure-based micro-actuators use localized elastic hinges (small compliant sections in an otherwise stiffer body) rather than fully distributed soft material compliance, trading the infinite-DOF continuum description for a finite, pseudo-rigid-body model (PRBM) representation. This hybrid is common in micro-grippers and MEMS-scale compliant soft-actuated devices, where a PRBM approximates each flexure hinge as an equivalent torsional spring at a discrete pivot point, allowing rigid-body kinematic tools to be reapplied to an otherwise compliant structure.

### Conclusion

Soft robotics kinematics fundamentally departs from rigid-body formulations by treating shape as a continuous field coupled to material mechanics rather than a discrete joint-angle vector. Piecewise Constant Curvature provides a computationally tractable approximation suitable for real-time control of continuum manipulators, Cosserat rod theory offers higher-fidelity modeling for slender bodies under complex loading, and full FEM addresses arbitrary 3D geometries at higher computational cost. Actuation technology selection — pneumatic, tendon-driven, SMA, dielectric elastomer, twisted-coiled, or hydraulic — directly shapes which kinematic model is appropriate, since the actuator-to-configuration-space mapping is technology-specific while the configuration-to-task-space mapping (PCC, Cosserat, FEM) remains actuator-agnostic.

**Next Steps**

- Inverse kinematics and redundancy resolution for continuum manipulators
- Model order reduction techniques for real-time soft robot control (e.g., data-driven / neural network surrogate models)
- Pseudo-Rigid-Body Modeling (PRBM) for compliant mechanism synthesis
- Hyperelastic material characterization (Neo-Hookean, Ogden, Mooney-Rivlin parameter fitting)
- Closed-loop feedback control for soft robots using embedded soft sensors (strain gauges, optical waveguide sensors)
- Soft robot grasping and locomotion gait design
- Fatigue and durability analysis of elastomeric and SMA-based actuators