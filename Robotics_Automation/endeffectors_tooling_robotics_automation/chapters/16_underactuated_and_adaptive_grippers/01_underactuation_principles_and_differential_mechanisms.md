## Underactuation Principles and Differential Mechanisms


### Overview

An underactuated gripper has fewer actuators than degrees of freedom (DoF). A single motor can close a multi-jointed finger, or several fingers, and the mechanism distributes motion and force among the joints according to mechanical rules rather than software commands. The finger wraps around an object because each joint moves until it meets a constraint (contact with the object) and the remaining joints keep moving.

The key enabling elements are **differential mechanisms**: devices that split one input among several outputs so that the outputs adapt to external constraints. Examples include whiffletrees (balance bars), differential gears, pulley-tendon networks, and elastic elements such as springs.

This reference covers the theory of underactuation, the mathematical description of force and motion distribution, the main differential mechanism families, design methods, stability and grasp-quality considerations, and practical engineering guidance. Numerical values are illustrative, and real behavior varies with friction, compliance, and manufacturing tolerances.

**Key Points**

- Underactuation means the number of actuators $m$ is smaller than the number of DoF $n$. The $n-m$ unactuated DoF are passively resolved by the mechanism and by contact.
- Adaptation is achieved by mechanical intelligence: the gripper conforms to object geometry without sensing or planning.
- Differential mechanisms enforce a fixed relation between actuator force and joint torques (or contact forces), while leaving motion free to adapt.
- Force distribution is typically set by a transmission matrix, so design of that matrix determines grasp behavior.
- Trade-offs include reduced controllability, sensitivity to friction, less predictable final grasp configuration, and a potential for ejection or instability of objects during closing.

---

### Fundamental Concepts

#### Degrees of Freedom and Actuation

For a gripper with $n$ DoF (finger joints) and $m$ actuators:

| Type | Condition | Characteristics |
| --- | --- | --- |
| Fully actuated | $m = n$ | Full control of every joint, high cost and complexity, needs sensing and planning |
| Underactuated | $m < n$ | Passive adaptation, simple control, lighter and cheaper |
| Overactuated (redundant) | $m > n$ | Internal force control possible, uncommon in grippers |

#### Kinematic and Static Relations

Let $\mathbf{q}\in\mathbb{R}^n$ be joint positions and $\mathbf{a}\in\mathbb{R}^m$ the actuator positions. In an ideal, rigid, frictionless transmission, joint velocities relate to actuator velocities by the transmission (coupling) matrix $\mathbf{T}$:

$$\dot{\mathbf{q}} = \mathbf{T}\,\dot{\mathbf{a}} + \dot{\mathbf{q}}_{free}$$

For underactuated mechanisms with a differential, the free (adaptive) motion is not fully determined by $\dot{\mathbf{a}}$. Instead, the actuator input and the contact constraints jointly determine the motion. The static relation follows from the principle of virtual work:

$$\boldsymbol{\tau} = \mathbf{T}^{T}\,\mathbf{f}_a$$

where $\boldsymbol{\tau}\in\mathbb{R}^n$ is the vector of joint torques and $\mathbf{f}_a\in\mathbb{R}^m$ is the vector of actuator forces or torques. Because $\mathbf{T}^T$ is an $n\times m$ matrix with $m<n$, the achievable joint-torque set is only an $m$-dimensional subspace of $\mathbb{R}^n$. The mechanism therefore fixes the **torque ratios** between joints.

For a single-actuator finger with $n$ joints, $\mathbf{T}^T$ becomes a column vector, and the joint torques are proportional to one another:

$$\tau_i = t_i\,f_a, \qquad i = 1,\dots,n$$

The quantities $t_i$ (for example pulley radii in a tendon system) are the design parameters.

#### Contact Forces and the Grasp Equation

Given a contact force vector $\mathbf{f}_c$ and the finger Jacobian $\mathbf{J}_c(\mathbf{q})$ that maps joint velocities to contact-point velocities, the joint torques produced by contacts are:

$$\boldsymbol{\tau}_c = \mathbf{J}_c^{T}(\mathbf{q})\,\mathbf{f}_c$$

At static equilibrium, actuator-generated torques balance contact-generated torques:

$$\mathbf{T}^{T}\mathbf{f}_a = \mathbf{J}_c^{T}(\mathbf{q})\,\mathbf{f}_c \; (+ \text{spring and gravity terms})$$

Here the underactuation constraint restricts which contact-force combinations are possible. If the number of unknown contact-force components exceeds $m$, the contact forces are determined jointly by the geometry (through $\mathbf{J}_c$) and the transmission. Consequently, the final contact-force distribution depends on where the finger lands on the object.

#### Passive Adaptation via Constraint Release

A useful way to view the closing sequence is as a series of phases:

1. **Free closing**: No contact. Joints move according to the transmission and any return springs or stops.
2. **First contact**: One phalanx touches the object and stops (or slows). The mechanism redistributes actuator motion to the remaining joints.
3. **Progressive wrapping**: More phalanges contact the object in turn until all reachable phalanges are in contact or joint limits are reached.
4. **Force build-up**: With all contact constraints active, further actuator effort increases grip force according to the transmission.

```mermaid
flowchart TD
    A[Actuator input] --> B[Differential / transmission]
    B --> C1[Proximal joint torque]
    B --> C2[Middle joint torque]
    B --> C3[Distal joint torque]
    C1 --> D{Contact reached?}
    C2 --> D
    C3 --> D
    D -- No --> E[Joint keeps moving]
    D -- Yes --> F[Joint blocked; energy redirected to free joints]
    E --> G[Object wrapped]
    F --> G
    G --> H[Grip force builds via T-transpose]
```

---

### Degree of Underactuation and Mobility Analysis

The **degree of underactuation** is $n-m$. Gruebler-Kutzbach-type mobility analysis gives the total DoF of a linkage mechanism:

$$M = 3(N-1) - 2J_1 - J_2 \quad\text{(planar)}$$

where $N$ is the number of links (including ground), $J_1$ is the number of one-DoF joints, and $J_2$ is the number of two-DoF (higher-pair) joints. Subtracting the number of actuators yields the number of passive DoF that must be resolved by contact or elastic elements.

**Example**

A planar three-phalanx finger with revolute joints has $N = 4$ links (ground plus three phalanges) and $J_1 = 3$. Then:

$$M = 3(4-1) - 2(3) = 3$$

With a single actuator, the degree of underactuation is $3 - 1 = 2$. The two passive DoF are absorbed by contact with the object (adaptation) and, when no contact exists, by return springs that give the finger a repeatable default configuration.

Without springs or stops, an underactuated finger in free space has an undefined configuration for the unconstrained DoF. Practical designs therefore add compliance or geometric limits.

---

### Differential Mechanism Families

```mermaid
flowchart LR
    A[Differential Mechanisms] --> B[Linkage-based]
    A --> C[Tendon / Pulley-based]
    A --> D[Gear-based]
    A --> E[Fluidic / Hydraulic]
    A --> F[Elastic / Compliant]
    B --> B1[Four-bar underactuated finger]
    B --> B2[Whiffletree / balance bar]
    B --> B3[Push-pull linkages]
    C --> C1[Single tendon with pulleys]
    C --> C2[Movable pulley differential]
    C --> C3[Tendon-and-spring finger]
    D --> D1[Bevel-gear differential]
    D --> D2[Planetary / epicyclic differential]
    D --> D3[Rack-and-pinion adaptive]
    E --> E1[Fluid-shared chambers]
    E --> E2[Hydraulic pistons in parallel]
    F --> F1[Flexure hinges]
    F --> F2[Soft continuum bodies]
```

#### 1. Linkage-Based Differentials

**Underactuated linkage finger**: A four-bar or multi-bar linkage connects the actuator to the phalanges. When the proximal phalanx is blocked, the linkage reconfigures so that the distal phalanx continues to close. Force distribution is dictated by link lengths and joint locations.

For a two-phalanx finger driven by a single linkage input, the joint torques satisfy:

$$\tau_1 = t_1\,F, \qquad \tau_2 = t_2\,F$$

with $t_1$ and $t_2$ determined by the geometry of the linkage (the transmission ratios). The ratio $t_2/t_1$ largely determines how much force the distal phalanx contributes relative to the proximal one.

**Whiffletree (balance bar)**: A pivoting bar transmits one input force to two or more outputs. If the pivot is at the centre, the output forces are equal. Offsetting the pivot changes the split. Whiffletrees can be cascaded to create a tree of outputs (one bar driving two fingers, each of which is driven by a second bar driving two phalanges).

For a balance bar with output arm lengths $l_1$ and $l_2$ from the pivot and total input force $F$:

$$F_1 = \frac{l_2}{l_1 + l_2}F, \qquad F_2 = \frac{l_1}{l_1 + l_2}F$$

Motion is free: if output 1 is blocked, the bar rotates and output 2 advances until it also meets resistance. Balance is maintained as long as the bar can rotate; once the bar reaches its travel limit, forces can become unequal.

#### 2. Tendon and Pulley-Based Differentials

A tendon is routed over pulleys or through guides at each joint. Tension in the tendon produces joint torque equal to tension times the moment arm (pulley radius).

For a single-tendon finger with pulley radii $r_i$ at each joint and tendon tension $F_t$:

$$\tau_i = r_i\,F_t$$

so the torque ratio between joints is set by the ratio of pulley radii. Larger proximal radii cause the proximal joint to receive more torque and typically close first (or resist longer against contact), depending on spring preload. Return springs at each joint with stiffness $k_i$ and preload $\tau_{i,0}$ produce the opposing torque, and the closing order can be described by which joint first satisfies:

$$r_i\,F_t > k_i\,\theta_i + \tau_{i,0}$$

Joints with lower opposing stiffness (or higher $r_i$) begin to move earlier, giving a controllable closing sequence.

**Movable pulley differential**: A pulley carried on a sliding or rotating element shares one tendon between two branches. Any imbalance in tension or motion between branches is absorbed by the pulley moving, so both branches maintain equal tension while lengths adapt. This is the tendon analogue of the whiffletree.

**Tendon friction and the capstan effect**: When a tendon wraps a guide or pulley through a total angle $\phi$ with friction coefficient $\mu$, tensions on the two sides are related by:

$$\frac{F_{high}}{F_{low}} = e^{\mu\phi}$$

Friction therefore causes loss of tension along the routing path and can dominate the torque distribution. Low-friction routing (rolling pulleys, PTFE-lined sheaths) and short paths reduce this effect. Tendon routing through sheaths in flexible arms adds further losses.

#### 3. Gear-Based Differentials

**Bevel-gear differential**: The classical automotive differential splits torque equally between two outputs while allowing their speeds to differ, subject to:

$$\omega_{in} = \frac{\omega_1 + \omega_2}{2}$$

(for a symmetric differential with the carrier speed as the input) and torque split:

$$\tau_1 = \tau_2 = \frac{\tau_{in}}{2}$$

In a gripper, this allows two fingers to close against an object with equal force, even if one finger contacts first. The finger that meets resistance stops, and the other continues to advance.

**Planetary or epicyclic differential**: Provides compact packaging and can produce unequal torque splits by choosing different sun and ring gear sizes. Torque split for a simple planetary differential depends on the gear ratio between sun and ring.

**Limitation of open differentials**: An open differential transmits limited torque to the finger with less resistance. If one finger loses contact (for example, the object slips out), the other finger may stop applying force, as with a wheel spinning on ice. Locking or limited-slip variants (with friction clutches or worm gears) can be used to avoid this.

**Worm-gear or self-locking stages**: These can hold grip force without continuous motor effort but reduce back-drivability and impact tolerance.

#### 4. Fluidic and Hydraulic Differentials

Fluid-shared chambers naturally act as differentials. If several pistons or bellows are connected to the same pressurized reservoir, pressure equalizes, so each actuator experiences the same pressure and the forces are set by their areas:

$$F_i = P\,A_i$$

Motion is free: a blocked piston stops while the others continue to move. Fluidic differentials are compact and can distribute force to many fingers or phalanges, as in soft pneumatic fingers where all chambers share one pressure supply. Leakage, compressibility (for gases), and the fluid volume required limit precision.

#### 5. Elastic and Compliant Differentials

Springs and flexure hinges can implement the differential behavior through their stiffness ratios instead of rigid kinematics. In a spring-coupled finger, the stiffness of each joint spring sets the order of closing and the distribution of torque. Compliant flexure mechanisms remove hinges and friction, which suits miniature, high-cycle, or cleanroom gripper designs.

Torsional spring at joint $i$:

$$\tau_{spring,i} = k_i\,(\theta_i - \theta_{i,0})$$

Using springs with progressively increasing stiffness from proximal to distal (or the reverse) programs which phalanx closes first.

---

### Design of the Transmission for a Multi-Phalanx Finger

#### Torque Ratio Selection

For a finger with $n$ phalanges driven by one actuator, define the normalized torque distribution vector:

$$\mathbf{t} = [t_1,\, t_2,\, \dots,\, t_n]^T$$

Design choices:

- **Equal torque** ($t_i = t_j$): The distal joints receive as much torque as the proximal joints. The distal contact force is larger because of the shorter moment arm from the joint to the contact point, which can cause the fingertip to press hard and push the object out.
- **Decreasing torque toward the tip** (typical): Proximal joint has a higher ratio, so contact forces along phalanges are more evenly distributed. Common ratios are around $1:0.5:0.25$ or $1:0.7:0.5$ in various designs, though these are examples and depend on the target objects.
- **Increasing torque toward the tip**: Promotes fingertip pinch grasps and a stronger distal force. It can help for small objects.

#### Contact Force Estimation for a Planar Two-Phalanx Finger

Consider a finger with phalanx lengths $l_1$, $l_2$, joint angles $\theta_1$ and $\theta_2$, and contact forces $f_1$ and $f_2$ acting perpendicular to phalanges 1 and 2 at distances $d_1\le l_1$ and $d_2\le l_2$ from the respective joints. Then, with joint torques from a single actuator ($\tau_1 = t_1 F$ and $\tau_2 = t_2 F$), moment balance gives:

$$\tau_2 = f_2\,d_2$$



$$\tau_1 = f_1\,d_1 + f_2\,\left(l_1\cos\theta_2 + d_2\right)$$

(for forces normal to each phalanx, ignoring friction, in an appropriate planar convention; the geometry factor $l_1\cos\theta_2 + d_2$ is the lever arm of $f_2$ about joint 1 for normal contact, and should be verified for the specific sign convention and configuration).

Solving:

$$f_2 = \frac{t_2 F}{d_2}, \qquad f_1 = \frac{t_1 F - f_2\left(l_1\cos\theta_2 + d_2\right)}{d_1}$$

**Implication**: If $t_1$ is too small relative to $t_2$, then $f_1$ becomes negative, meaning the proximal phalanx would lose contact with the object. This is the **contact-maintenance condition** and defines the allowable transmission ratios:

$$f_1 \ge 0 \;\Longleftrightarrow\; \frac{t_1}{t_2} \ge \frac{l_1\cos\theta_2 + d_2}{d_2}$$

This inequality shows that the proximal-to-distal torque ratio must exceed a geometry-dependent threshold for a stable enveloping (power) grasp. It also shows why a single fixed ratio cannot satisfy all object sizes, so designs target a range.

**Example**

Take $l_1 = 50$ mm, $d_1 = 30$ mm, $d_2 = 20$ mm, and $\theta_2 = 30^\circ$. The threshold is:

$$\frac{l_1\cos\theta_2 + d_2}{d_2} = \frac{50\cos 30^\circ + 20}{20} = \frac{43.3 + 20}{20} \approx 3.17$$

A transmission with $t_1/t_2 = 3.5$ satisfies the condition for this configuration, while $t_1/t_2 = 2$ does not. With $F = 20$ N, $t_2 = 4$ mm, and $t_1 = 14$ mm (so the ratio is 3.5), the contact forces are:

$$f_2 = \frac{4 \times 20}{20} = 4 \text{ N}, \qquad f_1 = \frac{14 \times 20 - 4\,(43.3 + 20)}{30} = \frac{280 - 253.2}{30} \approx 0.89 \text{ N}$$

**Output**

The proximal contact force is small but positive, so contact is maintained, though the distribution is uneven and close to the limit. Increasing the ratio (for example to 5) raises the proximal force. Values are illustrative, and real designs must consider friction, compliance, and varying geometry over the closing trajectory.

The following Python snippet evaluates contact forces and the contact-maintenance margin over a set of configurations.

```python
import numpy as np

def two_phalanx_contact_forces(F, t1, t2, l1, d1, d2, theta2):
    """Contact forces for a planar 2-phalanx underactuated finger.
    Assumes frictionless contacts normal to each phalanx.
    Lengths in the same unit as t1/t2 (moment arms); F in N.
    Verify the sign convention against the actual finger geometry."""
    lever = l1 * np.cos(theta2) + d2
    f2 = t2 * F / d2
    f1 = (t1 * F - f2 * lever) / d1
    ratio_min = lever / d2          # minimum t1/t2 to keep f1 >= 0
    return f1, f2, ratio_min

F = 20.0
t1, t2 = 14.0, 4.0
l1, d1, d2 = 50.0, 30.0, 20.0

for deg in (0, 15, 30, 45, 60):
    th2 = np.radians(deg)
    f1, f2, rmin = two_phalanx_contact_forces(F, t1, t2, l1, d1, d2, th2)
    status = "OK" if f1 >= 0 else "LOSS OF CONTACT"
    print(f"theta2={deg:2d} deg  f1={f1:6.2f} N  f2={f2:5.2f} N  "
          f"min t1/t2={rmin:4.2f}  {status}")
```

Expected behavior: as $\theta_2$ increases, the lever arm $l_1\cos\theta_2 + d_2$ decreases, so the minimum required ratio drops and the proximal contact becomes easier to maintain. At small $\theta_2$ (nearly straight distal phalanx) the required ratio is highest.

---

### Whiffletree Networks for Multi-Finger and Multi-Contact Grippers

Cascading balance bars gives an $N$-output differential from one input. For a symmetric binary tree of depth $k$, there are $2^k$ outputs and each carries $F/2^k$ under equal arms.

```mermaid
flowchart TD
    A[Single input force F] --> B[Bar 1: pivot at centre]
    B --> C[Bar 2a: F/2]
    B --> D[Bar 2b: F/2]
    C --> E[Output 1: F/4]
    C --> F[Output 2: F/4]
    D --> G[Output 3: F/4]
    D --> H[Output 4: F/4]
```

For arbitrary arm-length ratios, output forces follow from repeated application of the lever equations. Whiffletree designs give equal-force contacts on irregular objects, making them well suited to conformal grasping of fragile or variable items (for example produce handling), though they need adequate stroke to cover object size variation and can be bulky.

---

### Adaptive Behavior Metrics

| Metric | Definition | Design Implication |
| --- | --- | --- |
| Adaptation range | Object size or shape range that can be enveloped | Set by link lengths, joint limits, and stroke |
| Contact-force uniformity | Variation among contact forces at grasp | Set by torque ratio and number of differentials |
| Grasp stability | Ability to resist disturbance wrenches without losing contact | Depends on friction cone, contact distribution, and stiffness |
| Sequence of closing | Order in which phalanges touch | Set by spring preloads and pulley ratios |
| Efficiency | Output force per input effort | Reduced by friction and elastic energy storage |
| Force isotropy | Uniformity of achievable force directions | Influenced by contact configuration |

---

### Stability and Grasp Quality

**Object ejection.** During closing, the first phalanx to contact can push the object away before the others make contact. This tends to occur with large distal-torque ratios, low friction, and light objects. Mitigations include a high proximal-torque ratio, compliant or high-friction fingertip pads, and slower closing speed.

**Stable grasp.** An enveloping grasp reaches equilibrium when contact forces stay inside the friction cones and the net wrench on the object is zero. Because underactuated fingers cannot independently regulate contact forces, stability is assessed for the final configuration. A finger is considered *statically stable* at an equilibrium if perturbations of the joint positions lead to restoring torques, which is described by the stiffness matrix:

$$\mathbf{K}_q = \frac{\partial\,(\boldsymbol{\tau}_{act} - \mathbf{J}_c^T\mathbf{f}_c)}{\partial \mathbf{q}}$$

Stability requires that the appropriate net stiffness matrix be positive definite (or that the equilibrium be a local minimum of potential energy). [Inference] In practice, adding passive compliance at joints and fingertips tends to widen the region of stable grasps, but the effect depends on the specific design.

**Friction and hysteresis.** Joint friction and tendon friction give different behavior in closing and opening. Real fingers may hold a posture after actuator release, or fail to open fully. Dry friction can also cause "stick-slip" transitions in the closing sequence.

**Pinch versus power grasp.** Underactuated fingers naturally perform power (enveloping) grasps. Precision fingertip pinch grasps are harder because the proximal phalanges tend to close first and can block the distal one. Solutions include:

- **Pinch-favoring geometry**: A tendon ratio and spring preload that lets the distal joint close first for small objects.
- **Adaptive parallel motion**: Linkages that keep the distal phalanx parallel to the palm until contact, then switch to enveloping.
- **Sliding mechanisms and stops**: Mechanical stops that lock proximal joints under certain conditions.
- **Locking mechanisms**: Latches that fix the configuration once contact is made.

---

### Notable Underactuated Gripper Architectures

| Architecture | Differential Type | Typical Use |
| --- | --- | --- |
| SARAH-type hand (multi-finger, linkage-based) | Linkage and whiffletree-like differentials | Research and prosthetic-inspired adaptive grasping |
| Robotiq 2-Finger and 3-Finger adaptive grippers | Linkage-based underactuated fingers | Industrial general-purpose gripping |
| Yale OpenHand family (Model T, Model O) | Tendon-and-spring flexure fingers | Low-cost research grasping, open-source builds |
| Fin Ray-style compliant fingers | Compliant structure, geometric deformation | Conformal, food, and packaging handling |
| Prosthetic hands (e.g., tendon-driven, single-motor) | Tendon and gear differentials | Assistive and rehabilitation use |
| Soft pneumatic fingers with shared supply | Fluidic differential | Delicate object handling |

Product and design details change over time, so manufacturer documentation should be consulted for current specifications.

---

### Designing an Underactuated Finger: Step-by-Step

1. **Define requirements**: Object size and mass range, target grasp types (power, pinch), maximum force, speed, and environment.
2. **Choose architecture**: Linkage, tendon, gear, fluidic, or compliant, guided by cost, robustness, and available actuators.
3. **Pick phalanx count and lengths**: Match the finger to the object range. Longer distal phalanges suit power grasps, shorter ones favor precision.
4. **Select transmission ratios**: Use the contact-maintenance inequality to bound $t_1/t_2$ across the intended range of $\theta_2$ and contact positions.
5. **Add return springs and stops**: Choose spring stiffness and preload so the finger has a defined free-space closing sequence and returns to open.
6. **Model the closing trajectory**: Simulate quasi-static closing on representative objects, checking for ejection, loss of contact, and joint-limit saturation.
7. **Evaluate grasp quality**: Compute contact-force distribution and friction-cone margins over the object set.
8. **Prototype and characterize**: Measure actual joint torque ratios, friction losses, and force output, and compare with the model.
9. **Refine**: Adjust spring stiffness, pad friction, and pulley radii, and repeat.

```mermaid
flowchart TD
    A[Requirements: objects, forces, grasp types] --> B[Select differential architecture]
    B --> C[Choose phalanx count and lengths]
    C --> D[Set transmission ratios t_i]
    D --> E[Add springs, stops, preloads]
    E --> F[Simulate closing on object set]
    F --> G{Ejection or loss of contact?}
    G -- Yes --> D
    G -- No --> H[Grasp quality evaluation]
    H --> I[Prototype and measure friction, torque ratios]
    I --> J{Meets specification?}
    J -- No --> D
    J -- Yes --> K[Release design]
```

---

### Quasi-Static Closing Simulation

The following sketch simulates a single-actuator, three-joint tendon finger closing against a return-spring stack. It is simplified: no contact model, no friction, and joint angles are advanced by which joint's spring torque threshold is exceeded first. It illustrates how spring stiffness sets the closing sequence.

```python
import numpy as np

def closing_sequence(radii, k, preload, F_max, steps=200, theta_max=np.pi/2):
    """Quasi-static closing of a tendon-driven finger with spring-loaded joints.
    radii   : pulley radii r_i (m)
    k       : joint spring stiffness (N*m/rad)
    preload : joint spring preload (N*m)
    Each joint moves only when r_i * F exceeds its spring torque.
    Illustrative model: no friction, no contact, no tendon elasticity."""
    radii, k, preload = map(np.asarray, (radii, k, preload))
    n = len(radii)
    theta = np.zeros(n)
    history = []

    for F in np.linspace(0.0, F_max, steps):
        for _ in range(50):  # relax joints to equilibrium at this tension
            resist = k * theta + preload
            drive = radii * F
            for i in range(n):
                if drive[i] > resist[i] and theta[i] < theta_max:
                    theta[i] = min(theta_max, (drive[i] - preload[i]) / k[i])
        history.append(theta.copy())
    return np.array(history)

hist = closing_sequence(
    radii=[0.012, 0.009, 0.007],
    k=[0.10, 0.06, 0.04],
    preload=[0.02, 0.01, 0.005],
    F_max=40.0,
)
print("Final joint angles (deg):", np.degrees(hist[-1]).round(1))
```

This model shows that the closing order and final posture depend on the ratios $r_i/k_i$ and the preloads. In a real finger, contact would block individual joints and tension would redistribute to the others.

---

### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Passive shape adaptation without sensing or planning | Final grasp configuration not directly controllable |
| Few actuators, lower cost, lower mass, simpler wiring | Contact-force distribution set by mechanism, not adjustable online |
| Robustness to object position and shape uncertainty | Sensitive to friction, tendon stretch, and wear |
| Inherent compliance and impact tolerance | Difficulty in performing precision or in-hand manipulation |
| Energy-efficient holding (especially with self-locking) | Possible object ejection or instability during closing |
| Simple control (position or current control of one motor) | Force feedback often indirect (motor current, strain gauges) |

---

### Extensions

- **Variable-stiffness and adjustable-transmission differentials**: Adding a second actuator or a clutch to tune spring preload or transmission ratio online, which increases capability at the cost of complexity.
- **Lockable joints and clutches**: Brakes or ratchets fix joints after contact so that the gripper can transition from adaptive to rigid behavior.
- **Synergy-based hands**: Underactuation implemented through a low-dimensional coupling of joints derived from human hand postural synergies, often built with adaptive synergy mechanisms that add elastic elements so the hand can adapt around the synergy.
- **Jamming and layer-jamming skeletons**: Mechanically adaptive hands that stiffen after conforming.
- **Sensing for underactuated hands**: Motor current, tendon tension, joint angle (encoders or Hall sensors), and tactile pads provide contact information without changing the mechanical simplicity.

**Conclusion**

Underactuation replaces controlled joint motion with mechanical adaptation. Differential mechanisms (linkages, whiffletrees, pulley-tendon networks, gear differentials, fluidic manifolds, and elastic elements) fix the distribution of force among joints or fingers while leaving motion free, so a single actuator can produce enveloping grasps over a range of object shapes. The transmission matrix $\mathbf{T}$, spring preloads, and geometry determine closing sequence, contact-force distribution, and stability. Successful designs bound the transmission ratios with contact-maintenance conditions, manage friction and ejection risks, and validate performance on physical prototypes. Real behavior varies with friction, compliance, wear, and tolerances, so analytical models are best used for initial synthesis and comparison, followed by experimental characterization.

**Related Topics**

- Grasp mechanics: friction cones, form and force closure, and grasp wrench spaces
- Tendon-driven finger design: routing, sheath friction, and tendon elasticity
- Adaptive synergies and soft synergies in robotic hands
- Fin Ray and other compliant-structure fingers
- Variable-stiffness actuation and lockable underactuated joints
- Jamming-based and granular grippers
- Kinetostatic synthesis and optimization of underactuated linkage fingers
- Tactile and proprioceptive sensing for underactuated hands
- In-hand manipulation with underactuated fingers
- Benchmarking of adaptive grippers (object sets, grasp success rates, and robustness metrics)