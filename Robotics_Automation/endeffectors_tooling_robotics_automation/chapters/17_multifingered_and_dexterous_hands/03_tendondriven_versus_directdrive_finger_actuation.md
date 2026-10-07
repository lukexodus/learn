## Tendon-Driven versus Direct-Drive Finger Actuation


### Overview

Finger actuation in a multi-fingered robotic hand determines mass distribution, achievable fingertip force, bandwidth, backdrivability, controllability, and maintainability. Two architectural families dominate:

- **Direct-drive (in-finger or in-joint) actuation:** The actuator, often with a compact gearhead, is located at or adjacent to the joint it moves. Power reaches the joint through a short, rigid transmission (gears, linkages, belts, or a direct shaft).
- **Tendon-driven (cable-driven) actuation:** Actuators are placed remotely (in the palm, wrist, or forearm), and force is transmitted to joints through flexible tendons (cables, ropes, belts) routed over pulleys or through low-friction sheaths (Bowden cables).

The terminology "direct-drive" in robotics strictly means no speed reduction between motor and joint. In robotic hand literature it is commonly used more loosely for any hand where each joint has a dedicated local actuator, including geared micro-motors. This reference uses the loose sense and flags where the strict sense matters.

Hybrid architectures (for example, tendon transmission over the distal phalanges with a palm-mounted motor, or linkage-driven fingers with remote motors) are also common, and are covered in the comparison sections.

### Fundamental Transmission Models

#### Direct-Drive Joint Model

For a joint driven by a motor with gear ratio $N$ and efficiency $\eta$:

$$\tau_j = N\,\eta\,\tau_m, \qquad \dot{\theta}_j = \frac{\dot{\theta}_m}{N}$$

The joint sees a **reflected rotor inertia**:

$$J_{refl} = N^{2}\,J_m$$

which raises apparent inertia and reduces backdrivability as $N$ grows. Fingertip force follows from the Jacobian:

$$\boldsymbol{\tau} = \mathbf{J}^{T}(\mathbf{q})\,\mathbf{F}_{tip}$$

Because each joint has one actuator, the actuation is **fully decoupled** at the joint level: $m = n$ (actuators equal joints).

#### Tendon-Driven Joint Model

For a tendon wrapped on a pulley of radius $r_j$ at joint $j$ with tension $f$:

$$\tau_j = r_j\,f, \qquad \Delta\ell = r_j\,\Delta\theta_j$$

For a finger with $n$ joints and $m$ tendons, the **structure matrix** relation is:

$$\boldsymbol{\tau} = \mathbf{R}\,\mathbf{f}, \qquad \mathbf{R} \in \mathbb{R}^{n \times m}, \quad f_i \ge f_{min} > 0$$

and the kinematic relation between tendon displacement and joint motion is:

$$\Delta\boldsymbol{\ell} = \mathbf{R}^{T}\,\Delta\boldsymbol{\theta}$$

The structure matrix $\mathbf{R}$ encodes the routing: entries are the signed moment arms of each tendon at each joint (zero where the tendon does not cross the joint).

**Tension distribution** (with pretension null-space term):

$$\mathbf{f} = \mathbf{R}^{+}\boldsymbol{\tau} + \left(\mathbf{I} - \mathbf{R}^{+}\mathbf{R}\right)\mathbf{f}_0$$

where $\mathbf{R}^{+}$ is the Moore–Penrose pseudo-inverse and $\mathbf{f}_0$ is chosen so that every component of $\mathbf{f}$ stays above $f_{min}$. This requires $m \ge n+1$ for arbitrary torque generation with all tendons taut.

#### Tendon Count Configurations

| Configuration | Tendons $m$ for $n$ joints | Extension mechanism | Characteristics |
| --- | --- | --- | --- |
| Antagonistic pairs | $2n$ | Active | Independent joint control, high actuator count |
| Minimal antagonistic ($n+1$) | $n+1$ | Active | Fewest actuators for full active control, coupled routing |
| Single-acting with return spring | $n$ | Passive spring | Simple, extension torque limited, spring load reduces net flexion force |
| Single-tendon underactuated | 1 | Springs | One input, adaptive finger, no independent joints |
| Coupled/redundant ($m > n+1$) | $> n+1$ | Active | Adds redundancy for pretension and stiffness control |

### Tendon Routing Architectures

#### Routing Types

| Routing | Description | Coupling behavior |
| --- | --- | --- |
| Pulley-guided (open-path) | Tendon rides on idler pulleys at each joint | Predictable, low friction, moment arm equals pulley radius |
| Fixed-path (sliding contact) | Tendon slides over a curved surface or through eyelets | Simpler and smaller, friction and variable moment arm |
| Bowden (sheath) transmission | Tendon runs inside a flexible sheath from remote actuator | Flexible routing, friction dependent on sheath curvature |
| Antagonistic loop (closed-loop) | One tendon loop runs around a joint pulley, driven at both ends | Bidirectional drive, fixed total length, reduces slack |
| Differential/whiffletree | Pulleys or bars equalize tension between branches | Adaptive force distribution across phalanges or fingers |

#### Coupled Versus Decoupled Routing

A tendon passing over $k$ joints produces coupled torques $\tau_j = r_j f$ for all crossed joints. A **decoupled** routing arranges idler pulleys so that an actuator's tendon affects only its target joint, at the cost of extra pulleys and path length. For coupled routing, the structure matrix is triangular for a serial chain (tendon for joint $j$ crosses joints $1..j$), which is a common feature in designs that route distal-joint tendons across proximal joints.

#### Extensor Mechanism Analogy

The human extensor mechanism (extensor hood) distributes force from extrinsic and intrinsic muscles across the PIP and DIP joints through a network of bands. Biomimetic robotic hands (for example, the ACT Hand) reproduce this network, whereas most engineered designs use simpler routing.

### Tendon Sheath Friction Model

For a Bowden transmission with total wrap angle $\phi$ (sum of absolute bend angles along the sheath) and Coulomb friction coefficient $\mu$, the **capstan (Euler–Eytelwein) equation** relates input and output tension:

$$T_{out} = T_{in}\,e^{-\mu\,\phi} \quad \text{(load-bearing direction)}$$



$$T_{out} = T_{in}\,e^{+\mu\,\phi} \quad \text{(direction reversal, tendon being pulled the other way)}$$

The **tension loss** and the resulting **hysteresis** in the force transmitted at the joint are therefore path-dependent. Design implications:

- Minimize the cumulative bend angle $\phi$.
- Use low-friction liners (for example, PTFE) with polymer fibers (UHMWPE) to reduce $\mu$.
- Expect the transmitted force to differ by direction of motion, complicating force control from motor current alone.
- Expect a **dead zone** at direction reversal because of friction and tendon elasticity.

Tendon **elasticity** adds a compliance element. For a tendon of length $L$, cross-sectional area $A$, and effective modulus $E$:

$$k_t = \frac{E\,A}{L}, \qquad \Delta L_{stretch} = \frac{f}{k_t}$$

This stretch appears as position error between motor and joint, and as a series elasticity that can be exploited for force estimation but that limits stiffness and bandwidth. Effective modulus values depend strongly on fiber type, braiding, pretension history, and creep, so they must be characterized experimentally.

### Direct-Drive Architecture Details

#### Actuator Placement Options

| Placement | Description | Notes |
| --- | --- | --- |
| Motor at joint axis (coaxial) | Motor and gearhead aligned with the joint | Compact transmission, but joint and motor envelope conflict for small fingers |
| Motor in the proximal link driving distal joints via linkage | Motor in the phalanx, link to next joint | Distributes mass, adds linkage complexity |
| Motor in the palm with rigid linkage or lead screw to finger | Actuator in palm, rigid mechanical linkage | Common for linkage-driven fingers (for example, several commercial prosthetic-derived hands) |
| Motor in the finger with belt or gear train | Motor along the finger axis, right-angle drive at the joint | Worm or bevel gear trains, non-backdrivable options |

#### Gearing Choices

| Gear type | Advantages | Drawbacks |
| --- | --- | --- |
| Planetary gearhead | High torque density, coaxial, moderate efficiency | Backlash and noise at small sizes, moderate backdrivability |
| Harmonic drive | Zero-backlash, high reduction in small space | Cost, flex-spline torsional compliance, limited backdrivability |
| Worm gear | Self-locking (holds load unpowered), right-angle output | Low efficiency, non-backdrivable, heat |
| Spur gear train | Simple and inexpensive | Larger footprint per reduction ratio |
| Lead screw or ball screw | Compact linear actuation for linkage fingers | Speed limited by lead, typically non-backdrivable for small leads |
| True direct drive (no gearing) | Highest backdrivability and bandwidth, minimal friction | Requires high-torque-density motors (for example, frameless torque motors), heavy for small fingers |

Backdrivability decreases as $N$ increases, since the reflected inertia scales as $N^2$ and gear friction increases. High-ratio gearing is usually a practical necessity for small fingers because small motors produce low torque at high speed.

#### Direct-Drive Torque Sizing

The required motor torque at the joint for a fingertip force $F$ at moment arm $L$ (simplified planar estimate):

$$\tau_j \approx F\,L, \qquad \tau_m = \frac{\tau_j}{N\,\eta}$$

Example: $F = 10\ \text{N}$, $L = 0.08\ \text{m}$ gives $\tau_j \approx 0.8\ \text{N·m}$. With $N = 100$ and $\eta = 0.7$:

$$\tau_m = \frac{0.8}{100 \times 0.7} \approx 0.0114\ \text{N·m} \approx 11.4\ \text{mN·m}$$

This is within the continuous torque range of small brushed or brushless motors of roughly 10–16 mm diameter, although thermal limits under sustained load must be verified. This is an idealized estimate: actual required torque depends on the posture, force direction, and Jacobian.

### Comparison of Architectures

| Criterion | Tendon-driven | Direct-drive (in-finger, geared) |
| --- | --- | --- |
| Finger mass and inertia | Very low (actuators remote) | Higher (motors in finger or palm) |
| Hand slimness | Excellent, human-scale feasible | Constrained by motor and gearbox envelope |
| Transmission friction | Significant (sheath, pulleys) | Low to moderate (gear friction) |
| Backlash | Low mechanical backlash, but slack and stretch produce effective backlash | Gear backlash (planetary, spur), low for harmonic |
| Compliance | Inherent tendon elasticity (series compliance) | Stiff unless SEA added |
| Force estimation | Motor current is a poor proxy (friction, hysteresis), so tension sensors are needed | Motor current is a moderate proxy for torque (depends on gear efficiency and friction) |
| Position accuracy | Requires joint sensors, since tendon stretch decouples motor and joint | Motor encoders are accurate when backlash is small, joint sensors improve accuracy |
| Control bandwidth | Limited by tendon elasticity and friction | Higher, limited by gear and motor dynamics |
| Backdrivability | Depends on sheath friction and gearing at the remote actuator | Depends on gear ratio, and lower with high ratios |
| Robustness to impact | Tendon elasticity absorbs shock, though tendons can fray or break | Gear trains vulnerable to shock loading unless a clutch or compliance is added |
| Wiring | Fewer wires in hand (motors in forearm), but a large mechanical bundle passes through the wrist | Many wires through the palm and wrist to in-finger motors |
| Thermal management | Heat generated remotely, easier to dissipate | Heat generated inside the hand, harder to dissipate |
| Manufacturing and assembly | Tendon routing, termination, and tensioning is labor-intensive | Modular finger units, easier assembly |
| Maintenance | Tendon re-tensioning and periodic replacement needed | Modular replacement, lower routine maintenance |
| Cost | Cost of actuators and drive units in forearm, plus manufacturing labor | Cost per finger module, fewer moving transmission parts |
| Scalability to many DoF | High actuator count sits in a forearm package | Actuator count limited by hand volume |

These characterizations are general tendencies. Specific implementations may differ, and performance depends strongly on design quality.

### Performance Analysis

#### Force Transmission Efficiency

For a tendon system with $B$ Bowden segments and $P$ idler pulleys, overall efficiency can be approximated as the product of per-element efficiencies:

$$\eta_{tendon} \approx \prod_{b=1}^{B} e^{-\mu_b\,\phi_b} \cdot \prod_{p=1}^{P} \eta_p$$

For a direct-drive geared joint:

$$\eta_{direct} \approx \eta_{gear}\,\eta_{bearing}$$

Values of $\mu$ and per-pulley efficiency are implementation-specific and must be measured. Typical published ranges are wide, so treat any single number as illustrative.

#### Stiffness

Joint stiffness in tendon systems is limited by tendon stiffness. For a tendon of stiffness $k_t$ acting at moment arm $r$:

$$k_{joint} = r^{2}\,k_t$$

when the actuator is treated as an ideal position source. Since $r$ is small in fingers (of the order of a few millimeters), joint stiffness from tendon elasticity can be low unless high-modulus fibers and short free lengths are used. Adding the remote actuator's own compliance (gearhead, drive belt) reduces the effective stiffness further through series combination:

$$\frac{1}{k_{eff}} = \frac{1}{k_{actuator}} + \frac{1}{k_{tendon}} + \frac{1}{k_{other}}$$

#### Bandwidth

The tendon-actuator system can be modeled as a two-mass system linked by a spring $k_t$ and damper $c$: a motor inertia $J_m$ reflected to the tendon, and a joint inertia $J_j$ reflected through the moment arm. The first resonance (approximate) is:

$$\omega_n \approx \sqrt{k_t \left(\frac{1}{m_{m,eq}} + \frac{1}{m_{j,eq}}\right)}$$

where the equivalent masses are those reflected to the tendon coordinate. Control bandwidth is typically kept well below $\omega_n$ to avoid exciting the resonance. Direct-drive systems have a stiffer path and generally a higher first resonance, although gearbox torsional compliance can play a similar role.

#### Reflected Inertia and Backdrivability Comparison

- Tendon-driven with a remote geared motor: the remote actuator inertia is reflected through the spool radius $r_s$ and gear ratio $N$, giving reflected inertia at the tendon of roughly $N^2 J_m / r_s^2$.
- Direct-drive geared at the joint: $N^2 J_m$ at the joint.

Both are affected by high $N$. The tendon system places the heavy inertia away from the finger, so the finger structure itself is light (beneficial for impact and for the arm's payload), while the reflected inertia remains in the control loop.

### Sensing and Control Implications

#### Sensor Requirements

| Architecture | Recommended sensors | Reason |
| --- | --- | --- |
| Tendon-driven | Joint angle sensors (Hall, magnetic encoder), tendon tension sensors (strain gauge, load cell, spring deflection), motor encoders | Tendon stretch and friction decouple motor position from joint angle |
| Direct-drive | Motor encoders, joint angle sensors (output-side), optional joint torque sensors or current sensing | Output-side sensing compensates gear backlash and compliance |

#### Control Schemes

**Tendon tension control (inner loop) with joint impedance (outer loop):**

$$f_{cmd} = \mathbf{R}^{+}\boldsymbol{\tau}_{cmd} + \mathbf{N}\,\boldsymbol{\lambda}$$



$$\boldsymbol{\tau}_{cmd} = \mathbf{K}_p(\mathbf{q}_d - \mathbf{q}) + \mathbf{K}_d(\dot{\mathbf{q}}_d - \dot{\mathbf{q}}) + \mathbf{g}(\mathbf{q})$$

where the pretension term $\mathbf{N}\boldsymbol{\lambda}$ lies in the null space of $\mathbf{R}$ and does not change joint torques.

**Direct-drive joint control:**

$$\tau_{m,cmd} = \frac{1}{N\eta}\left[\mathbf{K}_p(\mathbf{q}_d - \mathbf{q}) + \mathbf{K}_d(\dot{\mathbf{q}}_d - \dot{\mathbf{q}}) + \mathbf{g}(\mathbf{q})\right]$$

with optional friction compensation and disturbance observers.

**Friction compensation for tendon transmissions:** Model-based compensation (Coulomb plus viscous plus Stribeck) or observer-based approaches are used. Sheath friction depends on the tendon path geometry, which changes as the wrist and arm move, so fixed compensation parameters may drift. [Inference] Adaptive or online-estimated friction parameters generally improve force accuracy in such cases.

#### Python Example: Tension Distribution with Minimum Pretension

```python
import numpy as np
from scipy.optimize import linprog

def tension_distribution(R, tau, f_min=0.5, f_max=50.0):
    """
    Solve for tendon tensions f satisfying R f = tau, f_min <= f <= f_max,
    minimizing the sum of tensions (L1 norm, a common choice).
    R: (n, m) structure matrix, tau: (n,) joint torques.
    """
    n, m = R.shape
    res = linprog(
        c=np.ones(m),
        A_eq=R,
        b_eq=tau,
        bounds=[(f_min, f_max)] * m,
        method="highs",
    )
    if not res.success:
        raise RuntimeError(f"No feasible tension distribution: {res.message}")
    return res.x

# 3-joint finger, n+1 = 4 tendons. Moment arms in metres (illustrative values).
# Rows: joints (MCP, PIP, DIP); columns: tendons.
R = np.array([
    [ 0.008, -0.008,  0.008, -0.008],
    [ 0.000,  0.000,  0.006, -0.006],
    [ 0.000,  0.000,  0.000,  0.005],
])

tau = np.array([0.30, 0.15, 0.05])  # N·m
f = tension_distribution(R, tau)
print("Tendon tensions [N]:", np.round(f, 2))
print("Residual:", np.round(R @ f - tau, 6))
```

**Output** (values depend on the chosen matrix and torques; the routine raises an error if the demanded torques are infeasible within the tension bounds):

```plaintext
Tendon tensions [N]: [ ... ]
Residual: [ ... ]
```

Note that the illustrative matrix above is chosen to show the structure and is not derived from a specific hand. Feasibility depends on the chosen moment arms, torques, and tension limits.

### Design Workflow and Decision Logic

```mermaid
flowchart TD
    A[Define Fingertip Force, Speed, Size, Mass Targets] --> B{Can Actuators Fit Inside Hand Envelope?}
    B -- Yes --> C{Need High Bandwidth and Simple Control?}
    B -- No --> D[Tendon-Driven with Remote Actuators]
    C -- Yes --> E[Direct-Drive In-Finger Actuation]
    C -- No --> F{Need Human-Scale Slim Fingers and Low Distal Mass?}
    F -- Yes --> D
    F -- No --> E
    D --> G[Select Routing: Pulley, Bowden, or Hybrid]
    E --> H[Select Gearing and Motor Placement]
    G --> I[Design Tensioning and Tension Sensing]
    H --> J[Add Joint Sensing and Compliance Elements]
    I --> K[Model Friction, Stretch, Coupling]
    J --> K
    K --> L[Prototype and Characterize]
    L --> M{Meets Force, Bandwidth, Durability Targets?}
    M -- No --> A
    M -- Yes --> N[Design Freeze]
```

### Hybrid and Alternative Architectures

| Architecture | Description | Rationale |
| --- | --- | --- |
| Palm-mounted motors with tendons to fingers | Actuators in the palm, short tendons to fingers | Shortens the tendon path, reducing friction and stretch, and avoids a forearm actuator pack |
| Linkage-driven from palm actuators | Rigid four-bar or multi-bar linkage from a palm motor | Robust, stiff, no tendon slack |
| Tendon plus series elastic element | Discrete spring in tendon or at actuator | Deliberate compliance, force sensing by deflection |
| Direct-drive proximal joints with tendon-driven distal joints | Heavy proximal actuator, light distal tendons | Balances mass and dexterity |
| Hydraulic or pneumatic tendon | Fluid-driven artificial muscles (for example, McKibben) pull tendons | Muscle-like compliance, requires fluid infrastructure |
| Variable stiffness actuation (antagonistic tendons) | Two motors per joint, cross-coupled | Independent control of position and stiffness (analogous to human co-contraction) |

### Representative Systems

Descriptions are based on public sources and are approximate. Verify specifications against current manufacturer documentation, since versions and variants differ.

| Hand | Actuation approach (summary) | Notes |
| --- | --- | --- |
| Shadow Dexterous Hand (motor version) | Tendon-driven, motors in forearm | Near-human kinematics, requires tendon maintenance |
| Shadow Dexterous Hand (Air Muscle version) | Pneumatic muscles with tendons | Compliant, needs pneumatic supply |
| Allegro Hand | Direct-drive style, one geared motor per joint in the finger | 16 actuators, modular, robust research platform |
| DLR Hand II | In-finger motors with harmonic drives | Fully integrated actuation and electronics |
| UB Hand (University of Bologna) | Tendon-driven, biomimetic | Research on anthropomorphic routing |
| ACT Hand (University of Washington) | Tendon-driven, biomimetic musculoskeletal | Reproduces the extensor mechanism |
| Barrett Hand | Palm-mounted motors with coupled finger transmission | Underactuated, few actuators |
| Prosthetic-derived hands (for example, Ability Hand, Inspire RH56) | Linkage-driven from small motors or linear actuators in the finger or palm | Compact, low actuator count |
| Humanoid hands using tendon (for example, several recent humanoid research hands) | Tendon-driven with motors in the palm or forearm | [Unverified] Specific configurations vary with product generation |

### Failure Modes and Mitigations

| Failure mode | Applies to | Cause | Mitigation |
| --- | --- | --- | --- |
| Tendon slack | Tendon | Creep, thermal cycling, stretch, insufficient pretension | Tensioning mechanism, low-creep fibers, pretension null-space control, periodic recalibration |
| Tendon fraying or rupture | Tendon | Small pulley radii, sharp edges, fatigue | Larger bend radii, polished guides, protective coatings, and scheduled replacement |
| Sheath friction drift | Tendon (Bowden) | Wear, contamination, path changes | Path-independent design (short sheaths), lubrication, adaptive friction estimation |
| Tendon coupling error | Tendon | Unmodeled coupled routing | Full structure-matrix modeling and joint-angle feedback |
| Gear backlash | Direct-drive | Gear clearance, wear | Preloaded gearing, harmonic drives, output-side sensing |
| Gear tooth damage on impact | Direct-drive | Shock loads through non-backdrivable gearing | Clutches, series elastic elements, current limits |
| Overheating | Direct-drive | Enclosed motors, stall loads | Duty-cycle limits, thermal models, current limiting, heat spreaders |
| Wiring fatigue | Direct-drive | Repeated cable flexing through wrist and finger | Flexible PCBs, strain relief, service loops |
| Actuator stall damage | Both | Blocked motion at high current | Current limits, thermal protection |
| Lost calibration after reassembly | Both | Changed tendon tension or sensor offsets | Calibration routine after maintenance |

### Selection Guidelines

| Requirement | Favors |
| --- | --- |
| Human-scale slim hand with many DoF | Tendon-driven |
| Minimum distal mass and inertia | Tendon-driven |
| Highest control bandwidth and simplest force control | Direct-drive |
| Modular fingers, easy maintenance | Direct-drive |
| Impact tolerance and inherent compliance | Tendon-driven (with elastic tendons) or direct-drive with SEA |
| Low cost with few actuators | Linkage-driven direct-drive or underactuated designs |
| Large payload and continuous high force | Direct-drive with high-ratio gearing (subject to thermal limits) |
| Research on biomimetic mechanics | Tendon-driven (biomimetic routing) |
| Field deployment and low maintenance | Linkage-driven direct-drive |

The table summarizes general tendencies, and the final choice depends on the specific task set, the available packaging, budget, and required reliability.

### Key Points

- Direct-drive (in-finger) actuation places one actuator at each joint, giving decoupled control, a stiffer transmission, and modular construction, at the cost of finger mass and packaging volume.
- Tendon-driven actuation moves actuators away from the fingers, enabling slim, light, human-scale hands, at the cost of friction, elasticity, slack, coupling, and maintenance.
- A tendon-driven finger with $n$ joints needs at least $n+1$ tendons for arbitrary torques with all tendons taut; the tension distribution $\mathbf{f} = \mathbf{R}^{+}\boldsymbol{\tau} + \mathbf{N}\boldsymbol{\lambda}$ handles pretension.
- Sheath friction follows the capstan relation $T_{out} = T_{in}e^{-\mu\phi}$ and produces path-dependent hysteresis and dead zones.
- Tendon elasticity limits joint stiffness $k_{joint} = r^{2}k_t$ and control bandwidth, but provides shock absorption and enables force estimation via deflection.
- Motor current is a moderate torque proxy for geared direct-drive joints, but a poor one for tendon transmissions, which need tension sensing.
- Hybrid designs (palm-mounted motors with short tendons, linkage-driven fingers, and series elastic elements) capture parts of both architectures' advantages.
- Comparative statements are tendencies, and real performance depends strongly on component selection, manufacturing quality, and control design.

### Conclusion

Tendon-driven and direct-drive finger actuation are complementary answers to the same packaging problem: how to deliver joint torque within the volume and mass limits of a hand. Tendon drive minimizes finger mass and allows a human-like form, but requires careful management of friction, elasticity, tension, and routing coupling, usually with dedicated tension and joint sensing. Direct drive offers a stiffer, more modular, and more directly controllable transmission, but is constrained by the size, heat, and wiring of actuators located in or near the finger. Modern designs increasingly blend the two, and the right choice follows from quantified requirements on force, bandwidth, size, maintainability, and cost.

### Related Topics

- Tendon Routing, Pulley Design, and Tension Control
- Bowden Cable Transmission Modeling and Friction Compensation
- Series Elastic and Variable Stiffness Finger Actuators
- Linkage-Driven and Underactuated Finger Mechanisms
- Micro-Motor and Gearhead Selection for Fingers
- Fingertip Force and Joint Torque Sensing
- Thermal Modeling of Enclosed Hand Actuators
- Hydraulic and Pneumatic Artificial Muscles for Hands
- Tendon Materials, Termination, and Fatigue Life
- Impedance and Force Control of Dexterous Hands