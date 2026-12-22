## Tendon and cable driven transmissions


Tendon and cable driven transmissions move power from a remote actuator to a joint or end-effector through a flexible, tension-only element (a cable, wire rope, synthetic rope, tape or polymer tendon). Because the actuator sits away from the moving link, the distal mass and inertia of a gripper, finger or wrist can be very low. The transmission also gives smooth, backlash-free motion when it is preloaded correctly. These properties make tendon drives the standard choice for dexterous robot hands, underactuated grippers, surgical instruments, lightweight manipulators and cable-driven parallel robots.

### Definition and Scope

A tendon (cable) transmission is a mechanism in which force and motion are carried by a flexible element that can only pull. Key terms:

- **Tendon / cable**: the flexible tension element (steel wire rope, Dyneema/UHMWPE, Kevlar/aramid, nylon, PTFE-coated or tungsten wire).
- **Routing**: the path the tendon follows, defined by pulleys, guides, sheaths or pins.
- **Sheath (Bowden cable)**: a flexible, incompressible conduit that guides the tendon along an arbitrary path, so actuator and joint can be placed independently.
- **Capstan**: a drum on which the cable wraps, producing a friction-based or fixed no-slip drive.
- **Pretension**: a deliberate initial tension that prevents slack and removes backlash.
- **Antagonistic / agonist-antagonist**: two tendons pulling a joint in opposite directions.

### Historical Development

| Period | Milestone |
| --- | --- |
| Early 20th century | Bowden cable patented for bicycle brakes and later aircraft controls. |
| 1970s to 1980s | Salisbury's Stanford/JPL hand and the Utah/MIT dexterous hand establish tendon-driven finger design. |
| 1980s to 1990s | Morecki, Jacobsen and Ohnishi study tendon-driven joint architectures and tension distribution. |
| 1990s to 2000s | Cable-driven parallel robots (e.g., NIST RoboCrane, Fastkit, Skycam) and the WAM arm (Barrett) with capstan drives. |
| 2000s to present | Minimally invasive surgical robots, soft and continuum robots, exosuits and underactuated adaptive hands using synthetic tendons. |

### Core Architectures

#### Tendon Routing Types

| Type | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Open-loop (single-ended, antagonistic) | Two tendons per joint, each anchored to the joint and pulled by its own actuator | Simple, flexible | Needs pretension, 2 actuators per DOF |
| Closed-loop (endless) | One continuous loop around the joint pulley and the actuator pulley | One actuator per DOF, no backlash if tensioned | Pulley slip, loop tension management |
| Single-tendon with return spring | One tendon pulls, a spring returns the joint | Fewest actuators, simple | Spring continuously loads the tendon, limited force in the return direction |
| Bowden-cable (sheathed) | Tendon inside a flexible conduit | Free routing, remote actuation | Friction, hysteresis, backlash, compression of sheath |
| Capstan drive | Cable wrapped on a small drum drives a large drum | High reduction, zero backlash, low friction | Limited travel, cable fatigue |
| Cable-driven parallel (CDPR) | Multiple cables connect a platform to fixed winches | Huge workspace, low moving mass | Cables only pull, requires tension-feasible workspace |

#### Number of Tendons for a Joint

For a system with $n$ degrees of freedom, a tendon-driven mechanism needs at least $n+1$ tendons to control all joints with tensions that are always positive (Morecki, Ozawa). This is the classical $n+1$ result:

- Minimum configuration: $n+1$ tendons (one more than the DOF).
- Antagonistic configuration: $2n$ tendons.
- Intermediate configurations: between $n+1$ and $2n$.

Extra tendons give actuator redundancy, which allows internal tension (and therefore stiffness) to be adjusted independently of joint torque.

```mermaid
flowchart LR
    A["Actuator: motor, pneumatic muscle or linear actuator"] --> B["Drive pulley / spool / capstan"]
    B --> C["Tendon: steel, UHMWPE, aramid"]
    C --> D["Guides, idler pulleys, or Bowden sheath"]
    D --> E["Joint pulley or anchor point"]
    E --> F["Link / finger / end-effector"]
    T["Tension sensor or motor current"] --> G["Controller: tension + position loop"]
    G --> A
    F --> P["Joint angle sensor"]
    P --> G
    C --> T
```

### Kinematics and Statics

#### Joint Pulley Relationship

For a tendon wrapped around a pulley of radius $r$ at a joint, tendon displacement $\Delta l$ and joint rotation $\Delta\theta$ relate by

$$\Delta l = r\,\Delta\theta$$

and joint torque $\tau$ from tendon tension $T$ is

$$\tau = r\,T$$

#### Tendon-Joint Mapping (Structure Matrix)

For a multi-joint finger with $n$ joints and $m$ tendons, define the tendon-space and joint-space vectors:

$$\boldsymbol{\tau} = -\mathbf{R}\,\mathbf{T}, \qquad \Delta\mathbf{l} = \mathbf{R}^{T}\Delta\boldsymbol{\theta}$$

where $\mathbf{R} \in \mathbb{R}^{n \times m}$ is the structure (moment-arm) matrix. Its entries are $R_{ij}$, the signed moment arm of tendon $j$ about joint $i$ (zero if the tendon does not cross that joint). Sign conventions vary between texts; the one above uses a negative sign so that positive tension produces flexion. Equivalent conventions place the minus sign elsewhere, and the physics is unchanged.

**Key Points**

- Tendon tensions must satisfy $T_j \ge T_{min} > 0$ for all $j$ to avoid slack.
- Given a desired joint torque $\boldsymbol{\tau}_d$, the tension solution is $\mathbf{T} = \mathbf{T}_p + \mathbf{T}_h$, where $\mathbf{T}_p$ is a particular solution (e.g., via the pseudoinverse) and $\mathbf{T}_h \in \text{null}(\mathbf{R})$ is a homogeneous term that raises internal tension without changing joint torque.
- For $m = n+1$, the null space is one-dimensional, so a single scalar controls the pretension.
- Tendon feasibility requires that the null space contains a strictly positive vector, which is a property of the routing design.

#### Tension Distribution Example

**Example**: a 2-joint finger with 3 tendons (the $n+1$ configuration). Take pulley radii $r_1 = 8$ mm (joint 1) and $r_2 = 6$ mm (joint 2). Tendon A (flexor) crosses both joints, tendon B (extensor, joint 2 only), and tendon C (extensor, joint 1 only) with the following illustrative structure matrix (units: mm):

$$\mathbf{R} = \begin{bmatrix} 8 & 0 & -8 \\ 6 & -6 & 0 \end{bmatrix}$$

Desired joint torques: $\tau_1 = 0.20$ N·m and $\tau_2 = 0.06$ N·m. The tension solution is found with the pseudoinverse plus a null-space term that enforces a minimum tension of 5 N.

```python
import numpy as np

# Moment-arm matrix in meters (rows: joints, columns: tendons)
R = np.array([[ 0.008,  0.000, -0.008],
              [ 0.006, -0.006,  0.000]])

tau_d = np.array([0.20, 0.06])          # desired joint torques (N*m)
T_min = 5.0                             # minimum tendon tension (N)

# Particular solution (least-norm)
T_p = np.linalg.pinv(R) @ tau_d

# Null-space direction (one-dimensional for n+1 tendons)
_, _, Vt = np.linalg.svd(R)
n_vec = Vt[-1]
if n_vec.sum() < 0:
    n_vec = -n_vec                      # orient so the dominant direction is positive

# Choose the smallest scalar k such that every tension >= T_min
k = np.max((T_min - T_p) / n_vec)       # valid when n_vec has all positive entries
T = T_p + k * n_vec

print("T_p       =", np.round(T_p, 2))
print("null vec  =", np.round(n_vec, 3))
print("Tensions  =", np.round(T, 2), "N")
print("Check tau =", np.round(R @ T, 4), "N*m")
```

**Output**: the printed tensions depend on the null-space orientation and on whether it is strictly positive for the chosen sign pattern. For the matrix above, the null space contains a vector with mixed signs, so the single-scalar rule `k = max((T_min - T_p)/n_vec)` is valid only when all null-vector entries are positive. In practice the sign pattern of $\mathbf{R}$ must be chosen so that a strictly positive null vector exists, otherwise a linear program (see below) is used. This is a design check, not an implementation detail to skip.

For general cases, tension distribution is solved as a linear or quadratic program:

$$\min_{\mathbf{T}} \; \|\mathbf{T}\|^2 \quad \text{s.t.} \quad \mathbf{R}\mathbf{T} = -\boldsymbol{\tau}_d,\;\; T_{min} \le T_j \le T_{max}$$

### Friction in Cable Transmissions

#### Capstan (Euler-Eytelwein) Equation

When a flexible cable wraps around a fixed cylinder through angle $\phi$ with friction coefficient $\mu$, the tensions on the two sides at the point of impending slip are related by

$$T_{high} = T_{low}\,e^{\mu\phi}$$

This explains two design behaviors:

- A few wraps on a capstan can hold a large load with a small holding tension.
- Friction in a routed path (around fixed guides) causes tension loss that grows exponentially with total wrap angle.

**Example**: a cable passes over three fixed guides, each wrapping 90° ($\pi/2$ rad), with $\mu = 0.15$. Total wrap $\phi = 3\pi/2 = 4.712$ rad.

$$\frac{T_{in}}{T_{out}} = e^{0.15 \times 4.712} = e^{0.707} \approx 2.03$$

The input tension must be about twice the output tension (the exponential is a model; real values vary with materials, lubrication and speed). Replacing fixed guides with rolling pulleys reduces the effective $\mu$ dramatically.

#### Bowden Cable Friction and Backlash

For a sheathed tendon with total bend angle $\phi_{tot}$ (sum of absolute curvature along the path), the same exponential relation applies:

$$T_{out} = T_{in}\,e^{-\mu\phi_{tot}}$$

for a pulling tendon. Practical consequences:

- **Efficiency drops with total bend angle**, independent of path length at first approximation.
- **Hysteresis**: the force/position loop between pulling and releasing is wide, because the tendon rests against opposite sides of the sheath.
- **Backlash and slack**: reversing direction first removes sheath-tendon slack before force transfers, producing dead zone.
- **Sheath compression and tendon creep** change the effective length under load.
- **Pretension** and a coiled-steel or liner-reinforced sheath reduce but do not eliminate these effects.

Friction between cable and sheath is highly dependent on material pairing (e.g., PTFE-lined sheaths with polished steel or UHMWPE tendons give lower $\mu$), lubrication and contamination. Values should be measured for the specific assembly.

### Cable Mechanics: Stiffness, Elasticity, and Fatigue

#### Axial Stiffness

The axial stiffness of a cable of effective modulus $E_c$, cross-sectional metallic area $A$ and length $L$ is

$$k = \frac{E_c A}{L}$$

Stiffness drops with length, so long tendons behave as springs in series with the joint. Wire ropes have an effective modulus lower than solid wire (a structural effect from lay and construction), and it changes with load history, with "construction stretch" occurring in the first loading cycles.

#### Transmission Compliance and Resonance

A tendon of stiffness $k$ connecting a motor of reflected inertia $J_m$ to a load of inertia $J_l$ creates a two-mass system with a resonance near

$$\omega_n = \sqrt{k_\theta\left(\frac{1}{J_m} + \frac{1}{J_l}\right)}$$

where $k_\theta = k\,r^2$ is the rotational stiffness at the joint. Low resonance limits control bandwidth, which is why long tendons need pretension, high-modulus fibers and careful control design.

#### Bend Radius and Fatigue

Cable life depends strongly on the ratio of pulley diameter $D$ to cable diameter $d$:

- Steel wire ropes: higher $D/d$ gives longer life. Guideline values for repeated bending are often in the range of 20 to 40 or more, with fine-strand ropes (e.g., 7x19) used for small pulleys. Manufacturers publish minimum ratios; use them.
- Synthetic fibers (UHMWPE, aramid): sensitive to sharp bends, abrasion and, for aramid, to bend-fatigue and UV. Use larger radii and protective sleeves.
- Fretting and wear at termination points and on pulleys are typical failure initiators.

### Tendon Materials

| Material | Typical traits | Typical use in end-effectors |
| --- | --- | --- |
| Stainless steel wire rope (7x7, 7x19) | High stiffness, good fatigue life if bend radius is respected, moderate friction | Surgical tools, industrial grippers, WAM-style arms |
| Tungsten wire | Very high stiffness, small diameter | Micro-instruments |
| UHMWPE (Dyneema/Spectra) | Very high strength-to-weight, low friction, low density; susceptible to creep and low melting temperature | Hand tendons, exosuits, CDPRs |
| Aramid (Kevlar) | High stiffness, heat resistant, low creep; abrades and fatigues at tight bends | High-temperature or low-creep requirements |
| Nylon / polyester | Low cost, elastic, inexpensive | Educational and low-load grippers |
| PTFE-coated or PTFE-sheathed lines | Very low friction | Bowden tendons |
| Textile or woven tapes | Flat profile, distributed loading | Wearable actuation |

Always check the manufacturer's datasheet for strength, modulus, creep and temperature limits because published properties vary by construction.

### Actuation Pairings

- **Rotary motors with spools or capstans**: the standard choice for precision and torque control. Compact, with backdrivability depending on the reduction.
- **Linear actuators or ball-screw/pulley drives**: for long strokes with a tensioning carriage.
- **Series elastic elements**: a spring placed in series with the tendon gives force sensing (by measuring spring deflection) and shock tolerance.
- **Pneumatic or hydraulic cylinders and artificial muscles**: tendons convert short stroke into the required joint motion. Tendon length scaling is by the pulley radius ratio.
- **Shape memory alloy and electroactive polymer wires**: act as the tendon and actuator in miniature grippers.
- **Differential (whiffletree/ balance) mechanisms**: one actuator drives several tendons so that load distributes automatically, the basis of many underactuated hands.

### Applications in End-Effectors and Tooling

- **Dexterous robotic hands**: forearm-mounted actuators pull finger tendons, which keeps finger mass low. Hands such as the Shadow Dexterous Hand and the DLR/HIT hands use tendon routing variations (specific current configurations should be verified in manufacturer documentation).
- **Underactuated adaptive grippers**: a single tendon drives multiple phalanges. A series of springs and pulley geometry decide the closing sequence, giving a self-adapting grasp on irregular objects.
- **Soft and continuum grippers**: tendons embedded along an elastomeric or segmented backbone bend the structure when pulled, and enable large, compliant grasps.
- **Surgical and micro-manipulation end-effectors**: wrist and jaw articulation of laparoscopic instruments via tendons in a thin shaft, where electric motors cannot fit distally.
- **Lightweight arms with remote actuators**: low-inertia end-effector carriers.
- **Cable-driven parallel robots**: large-area pick and place, painting, inspection, and camera platforms. End-effector pose is controlled by cable lengths.
- **Wearable and exosuit end-effectors**: Bowden-driven assistive gloves and soft exosuits.
- **Hazardous-environment tooling**: remote actuators sit outside radiation, heat or explosive zones, and the tendon passes through the barrier.

### Underactuated Finger Example

A three-phalanx finger driven by one tendon with joint torsion springs:

- The tendon runs on the palm side, anchored at the fingertip, and passes over pulleys at each joint with radii $r_1, r_2, r_3$.
- Torsion springs with stiffness $k_1, k_2, k_3$ resist flexion at each joint.
- Joint $i$ begins to flex when $r_i T > k_i \theta_i + \tau_{preload,i}$. Joints with the smaller spring-to-radius ratio flex first.
- Contact with the object blocks a phalanx, so tension redistributes to the remaining joints. The finger conforms to the object without sensing or additional actuators.

The static equilibrium of each joint is

$$r_i T = k_i(\theta_i - \theta_{i,0}) + \tau_{contact,i}$$

so the closing sequence is set by choosing $r_i$ and $k_i$ mechanically.

### Cable-Driven Parallel Robots (CDPR) Basics

For a platform with pose $\mathbf{x}$ connected by $m$ cables, the structure (wrench) matrix $\mathbf{A}^T(\mathbf{x})$ maps cable tensions to the platform wrench:

$$\mathbf{A}^T(\mathbf{x})\,\mathbf{T} + \mathbf{w}_{ext} = \mathbf{0}, \qquad T_i \ge 0$$

Categories by redundancy, with $n$ the platform DOF:

| Class | Condition | Notes |
| --- | --- | --- |
| Incompletely restrained | $m \le n$ | Gravity (or an external wrench) keeps cables taut, limited to certain poses |
| Completely restrained | $m = n+1$ | Fully constrained with positive tension |
| Redundantly restrained | $m > n+1$ | Higher stiffness and a larger workspace in which tensions are feasible |

Pose-dependent feasibility (the wrench-feasible workspace) is the set of poses where a positive tension solution exists within $[T_{min}, T_{max}]$.

### Control Strategies

1. **Position control with feedforward**: spool position commands from joint kinematics; accuracy depends on cable stretch compensation.
2. **Tension (force) control**: current control on a motor, strain gauge, or series elastic element deflection used as feedback.
3. **Hybrid control**: tension control for pretension, position control in the null space of tendon forces.
4. **Impedance control**: stiffness and damping set by internal tension and controller gains.
5. **Friction and hysteresis compensation**: model-based (e.g., LuGre, Coulomb-viscous) or learned feedforward, especially for Bowden systems.
6. **Slack detection and recovery**: monitor sudden tension drop, back-EMF or encoder discrepancy, and re-tension.

```cpp
// Tension control loop for one tendon actuator (pseudocode)
float Kp = 0.8f, Ki = 5.0f;            // gains found experimentally
float integ = 0.0f;
const float T_min = 5.0f;              // N, anti-slack floor

float tensionStep(float T_ref, float T_meas, float dt) {
    float T_cmd = fmaxf(T_ref, T_min); // never command below the floor
    float err = T_cmd - T_meas;
    integ += err * dt;
    integ = constrain(integ, -I_LIM, I_LIM);   // anti-windup
    float motor_current = Kp * err + Ki * integ;
    return constrain(motor_current, -I_MAX, I_MAX);
}
```

### Design Guidelines and Sizing Procedure

1. **Define requirements**: joint torque, speed, range of motion, accuracy and available space.
2. **Choose architecture**: antagonistic ($2n$), $n+1$, single-tendon plus spring, or Bowden, depending on stiffness needs and actuator count.
3. **Select pulley radii**: $r = \tau_{max}/T_{max}$, then check the stroke $\Delta l = r\,\Delta\theta_{range}$ against the actuator.
4. **Select cable**: required breaking strength with a safety factor (commonly 3 to 5 or more for cyclic loads, from the cable manufacturer's guidance), then verify the $D/d$ ratio at every pulley.
5. **Compute compliance**: $k = E_c A / L$, then check resonance and positioning error under load.
6. **Plan pretension**: enough to keep all tendons taut under worst-case load, but low enough to limit friction and bearing load.
7. **Choose termination**: crimped ferrules, swaged balls, knots with adhesive or tensioning screws. Terminations should reach near-full rated strength and allow tension adjustment.
8. **Add a tension adjuster**: turnbuckle, spring tensioner or motor re-tensioning.

**Example**: a gripper finger joint needs 0.5 N·m with an allowable tendon tension of 250 N.

- Pulley radius: $r = 0.5/250 = 2$ mm (very small; the pulley diameter 4 mm would violate the $D/d$ guideline for most cables).
- Increase the radius to 10 mm: tension $T = 0.5/0.01 = 50$ N.
- With a pulley diameter of 20 mm and a $D/d$ target of 25, the cable diameter should be at most 0.8 mm. A 0.8 mm 7x19 stainless rope typically has a breaking strength on the order of hundreds of newtons (confirm with a datasheet), so a safety factor of 4 on 50 N is achievable.
- Stroke for 90° rotation: $\Delta l = 0.01 \times \pi/2 = 15.7$ mm.

### Common Failure Modes and Maintenance

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Cable slack and backlash | Creep, stretch, loosening terminations | Pretension, re-tensioning mechanism, low-creep fibers |
| Cable fatigue and fraying | Small bend radius, high cycles | Larger pulleys, fine-strand rope, scheduled replacement |
| Pulley derailment | Cable leaves the groove | Pulley flanges and guards, correct fleet angle |
| Capstan slip | Insufficient wraps or tension | Add wraps, anchor the cable on the drum |
| Friction growth in Bowden sheaths | Contamination, sheath kinking | Cleaning, liners, avoid sharp bends |
| Termination pull-out | Poor crimp, overload | Use rated terminations and inspect |
| Thermal drift | Differential expansion, creep of polymer lines | Choose materials suited to the temperature range |
| Uncontrolled snap-back | Stored elastic energy released on break | Guards, enclosures, limit tension and use safe release |

**Safety notes**

- Tensioned cables store energy; a fracture can whip. Shield cable runs near operators.
- Inspect regularly and replace on schedule, because wear is often invisible until failure.
- In cable-driven parallel robots, include tension monitoring and emergency braking on winches.
- For collaborative tools, evaluate pinch and entanglement hazards at pulleys and spools against the applicable robot safety standards (for example ISO 10218 and ISO/TS 15066) [verify current editions for your jurisdiction].

### Comparison with Other Transmissions

| Property | Tendon/cable | Gear train | Harmonic drive | Linkage | Hydraulic line |
| --- | --- | --- | --- | --- | --- |
| Remote actuation | Excellent | Poor | Poor | Moderate | Excellent |
| Distal mass | Very low | High | Moderate | Moderate | Low |
| Backlash | Low if preloaded; Bowden can be high | Moderate | Very low | Low | Very low |
| Stiffness | Moderate to low (length dependent) | High | High | High | High |
| Friction | Low (pulleys), high (sheathed) | Moderate | Moderate | Low | Low |
| Force direction | Pull only | Bidirectional | Bidirectional | Bidirectional | Bidirectional |
| Maintenance | Re-tension, replace | Lubrication | Lubrication | Bearings | Seals, fluid |
| Routing flexibility | Excellent | Poor | Poor | Poor | Excellent |

### Testing and Characterization

- **Stiffness test**: apply known load to the end-effector, measure deflection, and compute the lumped stiffness including cable and structure.
- **Friction and hysteresis test**: cycle the actuator through a range of tension and record the input/output force loop for sheathed tendons.
- **Backlash and dead-zone test**: command small reversing motions and measure the lost motion.
- **Creep test**: hold constant tension and record elongation over time, especially for synthetic fibers.
- **Fatigue test**: cycle over the actual pulley arrangement until visible fraying or loss of strength.
- **Frequency response**: sine-sweep to find resonance and bandwidth.
- **Instrumentation**: load cells or strain-gauge tension sensors, encoders on both motor and joint (dual-encoder method detects slack and stretch), and current sensing.

### Current Research Trends

- **Self-sensing and tension-sensing tendons**: optical fiber, strain-sensitive coatings or conductive polymers to measure tension and length.
- **Variable stiffness via tendons**: antagonistic arrangements with nonlinear springs, jamming, or variable-length elements.
- **Twisted string actuators**: motors twist strings to shorten them, giving large reductions in a compact package.
- **Continuum and soft robots**: multi-tendon backbones for compliant manipulation and surgical tools.
- **Friction modeling and compensation** for long, curved Bowden paths in wearable robots.
- **Cable-driven parallel robots** with reconfigurable anchors and online tension optimization.
- **Hybrid tendon-hydraulic or tendon-pneumatic drives**: combining remote actuation with high force density.

**Conclusion**

Tendon and cable driven transmissions give end-effectors low distal mass, remote actuation, flexible routing and backlash-free motion when properly preloaded. The price is compliance, friction (especially with sheaths), creep and fatigue, which must be handled by correct tendon-number selection ($n+1$ minimum), tension distribution, material choice, sizing against the $D/d$ ratio, and a control strategy that includes tension feedback and slack handling. In grippers and hands, these transmissions allow dexterous and adaptive behavior in a compact distal package.

**Related Topics**

- Series elastic and variable stiffness actuators
- Underactuated and adaptive gripper design
- Differential and whiffletree load-sharing mechanisms
- Twisted string actuators
- Bowden cable friction modeling and compensation
- Cable-driven parallel robots: workspace analysis and tension distribution
- Continuum and tendon-driven soft manipulators
- Capstan and harmonic drive reduction
- Pneumatic artificial muscles as tendon actuators
- Tendon-driven exosuits and wearable gloves