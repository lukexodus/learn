## Adaptive Finger Linkage Design


### Overview

An adaptive finger is a multi-phalanx finger driven by one actuator through a linkage that lets the phalanges conform to the shape of a grasped object. The linkage is a passive differential. While the finger moves in free space, it follows a predictable closing trajectory. When a phalanx meets the object and stops, the linkage reconfigures so that the remaining phalanges keep closing, and the actuator force is shared among the contacts according to the geometry of the linkage.

Linkage-based adaptive fingers are widely used in industrial adaptive grippers, prosthetic hands, and research hands. Compared with tendon-driven fingers, they have lower friction losses, higher stiffness, greater durability, and force transmission that can be analyzed in closed form. The costs are greater mechanical complexity, more parts, and limited flexibility once the link lengths are fixed.

This reference covers the kinematic and static foundations, the standard linkage topologies, the synthesis of link dimensions, spring and stop design, grasp-quality evaluation, and practical engineering guidance. Numerical values are illustrative, and real behavior varies with friction, clearances, compliance, and manufacturing tolerances.

**Key Points**

- One actuator drives a finger with $n$ phalanges, so the degree of underactuation is $n-1$ (for a single-input finger). The passive DoF are resolved by contact and by springs or stops.
- The finger's behavior is set by the **transmission ratios** $t_i$ (joint torque per unit input force), which follow from the link lengths and pivot locations.
- The transmission ratios vary with finger configuration, so they must be checked across the whole closing trajectory rather than at a single pose.
- The contact-maintenance condition bounds the ratio of proximal to distal torque needed to keep all phalanges in contact with the object.
- Return springs and mechanical stops give a repeatable free-space posture and control the closing sequence (pinch versus enveloping behavior).

---

### Design Objectives and Requirements

| Requirement | Typical Consideration | Design Lever |
| --- | --- | --- |
| Object size range | Smallest and largest enveloped object | Phalanx lengths, joint limits, actuator stroke |
| Grasp type | Power (enveloping), pinch (fingertip), or both | Torque ratios, spring preload, stops |
| Contact-force distribution | Even distribution along phalanges | Transmission ratios $t_i$ |
| Maximum grip force | Payload and safety factor | Actuator force, mechanical advantage |
| Closing speed | Cycle time | Actuator speed, transmission ratio |
| Robustness | Impact tolerance, dust, wear | Bushings, joint clearances, materials |
| Size and mass | Envelope of the gripper | Number of links, link cross sections |
| Manufacturing | Machined, sheet-metal, 3D-printed, molded | Link geometry, joint type |

---

### Kinematic and Static Foundations

#### Mobility of the Linkage

For a planar linkage, the Gruebler–Kutzbach mobility is:

$$M = 3(N-1) - 2J_1 - J_2$$

where $N$ is the number of links including the frame, $J_1$ is the number of one-DoF joints, and $J_2$ is the number of two-DoF joints.

**Example**

A two-phalanx adaptive finger built from a palm (frame), a proximal phalanx, a distal phalanx, a coupling link between the proximal phalanx and the distal phalanx, and a driving link (crank or slider) has $N = 5$ links. With six revolute joints, $J_1 = 6$:

$$M = 3(5-1) - 2(6) = 0$$

A result of zero indicates a structure, so this particular arrangement would be locked. A finger with the same links but five revolute joints and one prismatic drive gives $M = 12 - 12 = 0$ as well, so the topology must be chosen to yield $M = 2$ (two DoF: one driven and one passive). For example, a five-link chain with five revolute joints and no closed loop other than the driven input gives $M = 3(4) - 2(5) = 2$. The mobility count therefore guides the choice of joints and loops, and must produce $M = n$, where $n$ is the number of phalanges, so that $M-m$ passive DoF remain for adaptation.

#### Free-Space Motion

With an actuator input $a$ (for example the linear position of a slider or the angle of a crank), joint angles in free space are:

$$\mathbf{q} = \mathbf{q}(a, \mathbf{s})$$

where $\mathbf{s}$ represents the influence of the return springs and stops that resolve the passive DoF. Without springs or stops, the free-space posture is indeterminate.

#### Static Force Transmission

The principle of virtual work gives the joint torques from the actuator force $F$:

$$\tau_i = t_i(\mathbf{q})\,F, \qquad t_i(\mathbf{q}) = \frac{\partial a}{\partial q_i}$$

where $t_i$ is the change in actuator displacement per unit change of joint angle $q_i$, in the sense of the virtual-work relation $F\,\delta a = \sum_i \tau_i\,\delta q_i$ for a lossless transmission. Since $t_i$ depends on configuration $\mathbf{q}$, the torque distribution changes as the finger closes. A finger that gives a good distribution at the initial contact pose may give a poor one at a fully wrapped pose.

#### Equilibrium with Contact

With contact forces $\mathbf{f}_c$ and the contact Jacobian $\mathbf{J}_c(\mathbf{q})$, static equilibrium requires:

$$\mathbf{t}(\mathbf{q})\,F = \mathbf{J}_c^T(\mathbf{q})\,\mathbf{f}_c + \boldsymbol{\tau}_{spring}(\mathbf{q})$$

Including the return-spring torques $\boldsymbol{\tau}_{spring}$ shows that part of the actuator effort is spent stretching springs, which lowers the net grip force. Spring stiffness must therefore be minimized while still returning the finger to its open posture.

---

### Standard Linkage Topologies

```mermaid
flowchart TD
    A[Adaptive Finger Linkages] --> B[Serial phalanges with coupling links]
    A --> C[Parallel four-bar based]
    A --> D[Multi-loop / eight-bar]
    A --> E[Slider-driven]
    A --> F[Compliant / flexure linkage]
    B --> B1[Two-phalanx with one coupler]
    B --> B2[Three-phalanx with two couplers]
    C --> C1[Parallel-motion pinch finger]
    C --> C2[Self-adaptive four-bar]
    D --> D1[Multi-DoF adaptive with pinch and envelope]
    E --> E1[Linear actuator with push link]
    F --> F1[Monolithic flexure finger]
```

#### 1. Two-Phalanx Coupled Finger (Four-Bar Coupling)

The simplest adaptive linkage contains a proximal phalanx pivoted at the palm, a distal phalanx pivoted at the end of the proximal phalanx, a coupling link that connects the distal phalanx to a crank or slider, and a driving element. The four-bar formed by the palm, proximal phalanx, distal phalanx, and coupling link determines how distal rotation depends on proximal rotation.

If the proximal phalanx is blocked by contact, the driving element continues to move, and the coupling link rotates the distal phalanx about its joint. If the distal phalanx is blocked first, the proximal phalanx is pushed to close instead. The behavior depends on the torque each joint sees relative to its return spring.

#### 2. Three-Phalanx Finger with Two Couplers

Adds a second coupling link and a middle phalanx. It gives more surface for enveloping, and the torque ratios $t_1:t_2:t_3$ can be tuned separately. Nested four-bars keep the mechanism compact but raise the friction and clearance sensitivity.

#### 3. Parallel-Motion (Pinch) Linkage

A parallelogram linkage keeps the distal phalanx orientation constant (parallel to the palm) while the proximal link rotates, so the fingertip pads stay opposed and can close on thin or small objects for a precision pinch. When the proximal phalanx makes contact with a larger object, a release feature (a spring-loaded stop or a slotted joint) lets the mechanism transition to the enveloping mode. This two-mode behavior is often called **self-adaptive**, since the mode selection depends only on the object.

#### 4. Slider-Driven Linkage

A linear actuator (lead screw, linear motor, or pneumatic cylinder) pushes a slider connected to the finger through a linkage. Benefits are a simple actuation stage and a straightforward relation between actuator force and finger torque. Screw actuators may be self-locking, which holds grip without power but reduces back-drivability.

#### 5. Multi-Loop Linkages

Eight-bar and other multi-loop mechanisms combine several four-bars to shape the torque distribution across configurations, or to create a defined transition between pinch and enveloping motion. Synthesis becomes more difficult, and manufacturing tolerances have a larger effect on repeatability.

#### 6. Compliant and Flexure Linkages

Flexure hinges replace pin joints, which removes friction, backlash, and lubrication, and allows monolithic manufacturing (3D printing, injection molding, wire EDM). The elastic hinge also provides the return-spring function. Limits are lower fatigue life, a fixed and nonlinear stiffness, and reduced stroke. [Inference] Compliant designs generally trade tunability and load capacity for simplicity and cleanliness.

| Topology | Strengths | Weaknesses |
| --- | --- | --- |
| Two-phalanx four-bar | Simple, robust, few parts | Limited envelope on large objects |
| Three-phalanx coupled | Better wrapping, tunable ratios | More joints and friction |
| Parallel pinch | Precision pinch, then adapt | Added complexity, mode transition design |
| Slider-driven | Easy actuation, self-locking option | Reduced back-drivability |
| Multi-loop | Rich behavior shaping | Hard to synthesize and tolerance |
| Compliant flexure | Monolithic, frictionless | Fatigue, low force, limited stroke |

---

### Analysis of a Two-Phalanx Linkage Finger

#### Geometry and Variables

Consider a planar finger with proximal phalanx length $l_1$ and distal phalanx length $l_2$, joint angles $\theta_1$ (proximal, measured from the palm) and $\theta_2$ (distal, relative to the proximal phalanx). The input is a slider displacement $x$ that drives the linkage. Let the torque distribution be:

$$\tau_1 = t_1(\theta_1,\theta_2)\,F, \qquad \tau_2 = t_2(\theta_1,\theta_2)\,F$$

#### Contact Forces

With normal contact forces $f_1$ and $f_2$ acting at distances $d_1$ and $d_2$ along phalanges 1 and 2 (measured from their proximal joints), and ignoring friction, moment equilibrium of the distal phalanx about the distal joint gives:

$$\tau_2 = f_2\,d_2 + \tau_{s2}$$

and of the whole finger about the proximal joint:

$$\tau_1 = f_1\,d_1 + f_2\,\left(l_1\cos\theta_2 + d_2\right) + \tau_{s1}$$

where $\tau_{s1}$ and $\tau_{s2}$ are the spring torques opposing closing. The lever arm $l_1\cos\theta_2 + d_2$ applies to forces normal to each phalanx, and should be re-derived for the sign conventions and contact orientation of a particular finger.

Solving:

$$f_2 = \frac{t_2 F - \tau_{s2}}{d_2}, \qquad f_1 = \frac{t_1 F - \tau_{s1} - f_2\left(l_1\cos\theta_2 + d_2\right)}{d_1}$$

#### Contact-Maintenance Condition

The proximal phalanx keeps contact only if $f_1 \ge 0$. Neglecting the springs:

$$\frac{t_1}{t_2} \ge \frac{l_1\cos\theta_2 + d_2}{d_2}$$

This is a lower bound on the proximal-to-distal ratio. Because the right side changes with $\theta_2$ and $d_2$, the linkage must be designed so that $t_1/t_2$ exceeds the bound over the full range of intended grasps.

**Example**

Let $l_1 = 60$ mm, $d_1 = 35$ mm, $d_2 = 25$ mm, and evaluate $\theta_2 = 40^\circ$, with the input force $F = 30$ N and negligible springs. The threshold is:

$$\frac{60\cos 40^\circ + 25}{25} = \frac{45.96 + 25}{25} \approx 2.84$$

Design A has $t_1 = 10$ mm and $t_2 = 4$ mm (ratio 2.5, below the threshold). Design B has $t_1 = 14$ mm and $t_2 = 4$ mm (ratio 3.5, above the threshold).

Design A: $f_2 = 4\times30/25 = 4.8$ N and $f_1 = (10\times30 - 4.8\times70.96)/35 = (300 - 340.6)/35 \approx -1.16$ N, so the proximal phalanx loses contact.

Design B: $f_2 = 4.8$ N and $f_1 = (14\times30 - 340.6)/35 = (420 - 340.6)/35 \approx 2.27$ N, so contact is maintained.

**Output**

Design A fails the contact-maintenance condition at this pose. Design B keeps both contacts, with the proximal force at about half the distal force. The values are illustrative, and a real design should evaluate the condition over the full closing trajectory and include friction.

---

### Synthesis of Link Dimensions

#### Problem Statement

Given the desired torque ratio profile $t_1/t_2$ over a configuration range, the object range, and the packaging limits, find link lengths and pivot positions that satisfy the constraints. This is a nonlinear optimization problem.

#### Typical Workflow

1. **Select a topology** (for example, two-phalanx four-bar).
2. **Parameterize** link lengths $\mathbf{p} = [l_1, l_2, a, b, c, \dots]$ and pivot coordinates.
3. **Define a set of grasp scenarios**: object diameters and positions, e.g., cylinders with diameters from 20 to 100 mm at several offsets.
4. **Compute contact forces** for each scenario using the static equations, and check $f_i \ge 0$ and friction-cone conditions.
5. **Define an objective**, such as maximizing the minimum contact force, minimizing the variance of contact forces, or maximizing a grasp-quality metric.
6. **Apply constraints** on link length ratios, transmission angles (to avoid singularities), joint limits, and packaging.
7. **Solve** with gradient-based optimization, genetic algorithms, or particle swarm optimization, and verify the result with a multibody simulation.

#### Transmission Angle and Singularities

In a four-bar coupling, the **transmission angle** $\mu$ is the angle between the coupler and the output link. Force transmission is best near $\mu = 90^\circ$, and degrades as $\mu$ approaches $0^\circ$ or $180^\circ$, where the mechanism approaches a toggle (dead-center) configuration. A common design guideline is to keep $\mu$ within roughly $40^\circ$ to $140^\circ$ over the working range, though the allowable range depends on the application. Toggle positions can be exploited for self-locking but cause force amplification that stresses the parts.

#### Optimization Sketch

```python
import numpy as np
from scipy.optimize import minimize

def contact_forces(p, F, theta2, d1, d2):
    """Two-phalanx contact forces for parameter vector p = [l1, t1, t2].
    Frictionless, normal contacts; springs neglected.
    t1, t2 are transmission moment arms (same length unit as l1)."""
    l1, t1, t2 = p
    lever = l1 * np.cos(theta2) + d2
    f2 = t2 * F / d2
    f1 = (t1 * F - f2 * lever) / d1
    return f1, f2

def objective(p, F, scenarios):
    """Minimize spread of contact forces; heavily penalize loss of contact."""
    cost = 0.0
    for theta2, d1, d2 in scenarios:
        f1, f2 = contact_forces(p, F, theta2, d1, d2)
        if f1 < 0.0 or f2 < 0.0:
            cost += 1e3 * (abs(min(f1, 0.0)) + abs(min(f2, 0.0)))
        cost += (f1 - f2) ** 2
    return cost

scenarios = [
    (np.radians(a), d1, d2)
    for a in (10, 25, 40, 55)
    for (d1, d2) in ((30.0, 20.0), (35.0, 25.0), (40.0, 30.0))
]

p0 = np.array([60.0, 12.0, 5.0])                 # l1, t1, t2 (mm)
bounds = [(40.0, 80.0), (4.0, 25.0), (2.0, 15.0)]

res = minimize(objective, p0, args=(30.0, scenarios),
               bounds=bounds, method="L-BFGS-B")
print("Optimized [l1, t1, t2] (mm):", res.x.round(2))
```

Here $t_1$ and $t_2$ are treated as constants for simplicity. In a real linkage they are functions of the link dimensions and joint angles, so the optimization would compute them from kinematics at each configuration. The sketch illustrates the structure of the search, and it should be extended with the actual transmission functions, friction, and the spring model.

---

### Spring and Stop Design

Return springs (torsion or extension springs) and mechanical stops serve four functions:

- **Open-posture definition**: They return the finger to a repeatable open pose when the actuator releases.
- **Closing-sequence control**: The relative spring stiffness and preload determine which phalanx moves first.
- **Pinch–power mode selection**: A preloaded distal spring can keep the distal phalanx aligned until the proximal phalanx is blocked.
- **Impact and overload protection**: Stops limit joint range.

#### Closing Sequence

For a joint $i$ with tendon-equivalent torque $\tau_i = t_i F$, spring stiffness $k_i$, and preload $\tau_{0,i}$, the joint begins to move when:

$$t_i F > k_i\,\theta_i + \tau_{0,i}$$

At a given force $F$, joints with a larger ratio $t_i/\tau_{0,i}$ start earlier. Setting the proximal joint's threshold lower than the distal one gives a proximal-first sequence that produces enveloping grasps. Reversing the thresholds gives a distal-first sequence, which promotes fingertip pinch on small objects.

#### Energy Cost of Springs

The actuator supplies energy to stretch the springs. For a torsional spring, the stored energy at angle $\theta$ is:

$$E_s = \tfrac{1}{2}k\theta^2 + \tau_0\theta$$

This energy is unavailable for the grip force. Practical guidance is to size the springs so that the spring torque is a small fraction (commonly on the order of 10–20%) of the torque available at full grip force, subject to reliable return against friction. This figure is a rule of thumb rather than a standard.

#### Design Checks

- **Return reliability**: Spring torque at the fully closed pose must exceed joint friction and gravity torques so the finger fully opens.
- **No parasitic motion**: Preloads must hold the free-space posture against vibration and inertial loads.
- **Fatigue**: Springs should be sized for the required cycle life with adequate stress margin.

---

### Grasp Quality Evaluation

#### Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Contact-force uniformity | Ratio of minimum to maximum contact force | Avoid concentrated loads on fragile objects |
| Friction-cone margin | Smallest angle between contact force and cone boundary | Robustness against slip |
| Grasp wrench space (GWS) radius | Largest wrench-ball inscribed in the GWS | Resistance to arbitrary disturbance wrenches |
| Force-closure test | Whether contacts can resist any wrench | Grasp feasibility |
| Adaptation range | Set of objects successfully enveloped | Versatility |
| Efficiency | Grip force divided by actuator force | Actuator sizing |

#### Friction-Cone Condition

For a contact with friction coefficient $\mu_f$, the contact force must satisfy:

$$\|\mathbf{f}_t\| \le \mu_f\,f_n$$

where $\mathbf{f}_t$ is the tangential component and $f_n$ is the normal component. The linkage design sets $f_n$ at each contact, and pad friction determines the margin against slip.

#### Ejection Check

While closing, the first-contact phalanx can push the object away before the rest of the finger arrives. Estimating the net force direction at first contact (including friction) and comparing it with the object's support geometry indicates the ejection risk. Countermeasures include a proximal-first sequence, high-friction pads, slower closing, and a finger trajectory that sweeps toward the palm.

---

### Friction, Clearance, and Efficiency

Real linkages lose part of the input force to joint friction. A simple model uses a friction torque at joint $j$ proportional to the joint reaction force $R_j$ and the pin radius $r_p$:

$$\tau_{f,j} = \mu_j\,R_j\,r_p\,\text{sgn}(\dot{q}_j)$$

Consequences:

- Friction is direction-dependent, so the closing and opening forces differ (hysteresis).
- Higher friction changes the effective torque ratios, which can violate the contact-maintenance condition designed for the frictionless case.
- Toggle-like configurations amplify reaction forces and therefore friction losses.

Mitigation: use bushings or bearings at high-load joints, short and stiff links to reduce bending, low-friction materials (for example, bronze or polymer bushings), and clearances as small as manufacturing allows. Larger clearances cause backlash and rattle, and smaller clearances raise friction and jamming risk. [Inference] Bearing-supported joints generally improve efficiency and repeatability but add cost and size.

---

### Structural and Materials Considerations

- **Link loads**: Links carry bending and axial loads. Check yield and buckling of slender links and stress concentrations near pin holes.
- **Pins and joints**: Check pin shear and bearing stress. Use hardened pins in high-cycle applications.
- **Materials**: Aluminum alloys for machined links, steel for high-load joints, engineering polymers (nylon, POM, PEEK) or fiber-reinforced printed parts for light and low-cost fingers. 3D-printed links show anisotropy, so the layer orientation should be aligned with the main loads.
- **Fingertip pads**: Elastomer or textured pads provide friction and compliance. Pad stiffness affects the effective contact model and stability.
- **Sealing and cleanliness**: Fine-pitch linkages collect dust, so covers or sealed joints may be needed in food, cleanroom, or outdoor environments.

---

### Design Procedure

```mermaid
flowchart TD
    A[Define objects, grasp types, forces, envelope] --> B[Select linkage topology]
    B --> C[Check mobility: M equals n phalanges]
    C --> D[Parameterize link lengths and pivots]
    D --> E[Compute t_i over closing trajectory]
    E --> F{Contact-maintenance and transmission-angle checks pass?}
    F -- No --> D
    F -- Yes --> G[Select springs and stops]
    G --> H[Simulate closing on object set]
    H --> I{Ejection, jamming, or slip?}
    I -- Yes --> G
    I -- No --> J[Structural and fatigue checks]
    J --> K[Prototype and measure force, hysteresis, repeatability]
    K --> L{Meets specification?}
    L -- No --> D
    L -- Yes --> M[Release design]
```

**Detailed steps**

1. **Requirements**: Define the object set (sizes, masses, surface friction), grasp modes, required grip force, cycle life, and environment.
2. **Topology selection**: Choose from the standard topologies, favoring the simplest one that meets the adaptation requirement.
3. **Mobility check**: Confirm that the linkage has the intended number of DoF using the mobility equation.
4. **Kinematic synthesis**: Choose link dimensions, and evaluate the transmission functions $t_i(\mathbf{q})$ over the closing range.
5. **Contact-maintenance and transmission-angle checks**: Verify positive contact forces and acceptable force transmission across scenarios.
6. **Springs and stops**: Set the closing sequence, return function, and end-of-travel limits.
7. **Simulation**: Use multibody dynamics or quasi-static solvers with contact and friction to check the closing on representative objects.
8. **Structural design**: Size links, pins, and bearings for the peak loads, including shock.
9. **Prototype and test**: Measure joint torque ratios, contact forces (with load cells or pressure-sensitive film), hysteresis, and grasp success.
10. **Iterate**: Adjust link lengths, spring preloads, and pad materials.

---

### Worked Example: Two-Mode Adaptive Finger

**Example**

Design goal: a two-phalanx finger that pinches small objects (10–25 mm) with the fingertips and envelopes large objects (40–90 mm), driven by one linear actuator of 60 N output.

1. **Topology**: A parallelogram proximal linkage that keeps the distal phalanx orientation until the proximal phalanx contacts an object, with a preloaded torsion spring on the distal joint.
2. **Pinch mode**: For small objects, the distal phalanx is held aligned by its spring preload. The finger closes as a rigid parallel-motion finger until the fingertips contact the object. The grip force is set by the actuator force and the parallelogram geometry.
3. **Enveloping mode**: For large objects, the proximal phalanx contacts the object first and stops. Continued actuator motion increases the torque on the distal joint. When it exceeds the spring preload $\tau_{0,2}$, the distal phalanx rotates and wraps the object.
4. **Preload selection**: The preload must be higher than the torque generated at the distal joint during the pinch closing (so the distal phalanx does not fold before the tips touch), and lower than the torque available at the distal joint at the rated force (so it folds during enveloping). With $t_2 = 6$ mm at the rated $F = 60$ N, the available distal torque is $6 \times 60 = 360$ N·mm. Choosing $\tau_{0,2} = 120$ N·mm leaves a margin against unintended folding at the lighter loads of pinching (where a small force of about 10 N gives $60$ N·mm, below the preload), while allowing folding under enveloping loads.

**Output**

Expected behavior (subject to friction and geometry): at low actuator force during pinch closing, the distal spring holds the distal phalanx aligned. When the proximal phalanx is blocked and the actuator force rises above about $\tau_{0,2}/t_2 = 120/6 = 20$ N, the distal phalanx begins to fold and wrap. The 20 N threshold is a design parameter that can be tuned by changing the preload or $t_2$. A prototype would need testing to verify the transition and to check that pinch grasps of the smallest objects do not accidentally trigger the transition.

---

### Testing and Validation

| Test | Purpose | Measurement |
| --- | --- | --- |
| Free-space kinematics | Verify closing trajectory and stops | Motion capture or encoders |
| Transmission ratio identification | Compare measured and modeled $t_i$ | Torque sensors or force-displacement tests |
| Grip-force mapping | Contact force versus actuator force | Load cells or tactile film |
| Hysteresis test | Opening versus closing force difference | Slow force cycling |
| Grasp benchmark | Success rate on an object set | Pick-and-place trials |
| Ejection and stability tests | First-contact object motion, disturbance resistance | High-speed video, pull tests |
| Cycle-life test | Wear and fatigue | Periodic force and clearance checks |

---

### Common Design Pitfalls

- Optimizing at a single pose and ignoring the change of $t_i$ with configuration.
- Ignoring friction, so contact forces predicted by the ideal model are not achieved.
- Springs that are too stiff, wasting actuator force, or too soft, leaving the finger unable to open reliably.
- Approaching toggle configurations where transmission angle collapses.
- Insufficient clearance control, giving backlash or jamming.
- Insufficient stroke to cover the largest and smallest objects.
- Neglecting pad compliance, which changes the contact stiffness and stability.

**Conclusion**

Adaptive finger linkages achieve conformal grasping through geometry: link lengths and pivot locations define transmission ratios that distribute one actuator's force among phalanges, while springs and stops define the free-space posture and closing sequence. A sound design starts from a mobility check, evaluates the torque ratios over the full closing trajectory, enforces the contact-maintenance and transmission-angle conditions, and tunes springs to avoid object ejection and to select between pinch and enveloping modes. Friction, clearances, and compliance shift real behavior from the ideal model, so analytical synthesis and simulation should be followed by measurement on a prototype.

**Related Topics**

- Underactuation principles and differential mechanisms (whiffletrees, gear and tendon differentials)
- Four-bar and multi-bar linkage synthesis methods
- Grasp mechanics: friction cones, force closure, and grasp wrench space
- Tendon-driven adaptive fingers and sheath friction
- Compliant mechanisms and flexure-hinge finger design
- Pinch-to-power transition and lockable joint mechanisms
- Multibody simulation of grasping with contact and friction
- Tactile and proprioceptive sensing in adaptive fingers
- Fingertip pad materials and friction engineering
- Benchmarking and standardized testing of adaptive grippers