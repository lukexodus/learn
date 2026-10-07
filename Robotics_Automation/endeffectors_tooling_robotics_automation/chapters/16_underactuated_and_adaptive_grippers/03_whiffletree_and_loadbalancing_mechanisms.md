## Whiffletree and Load-Balancing Mechanisms


### Overview

A whiffletree (also called a balance bar, equalizer bar, or evener) is a lever-based mechanism that splits one input force into two or more output forces with a fixed ratio, while allowing the outputs to move independently. The name comes from the horse-drawn-plow harness, where a pivoting bar equalizes the pull of several animals. In grippers, the same principle lets one actuator drive several fingers, phalanges, or contact pads so that each conforms to the object and carries a predetermined share of the load.

Load-balancing mechanisms in the broader sense include whiffletrees, differential gears, movable-pulley tendon networks, hydraulic or pneumatic manifolds, floating (self-centering) jaws, and elastic equalizers. They are all **force-splitting differentials**: they impose a force relation between outputs and leave the motion relation free. This makes them a core building block for underactuated and adaptive grippers, since they deliver conformal, gentle grasps without sensing or per-finger control.

This reference covers the operating principle, statics and kinematics of single and cascaded whiffletrees, the main variants, related load-balancing mechanisms, design rules, limitations, and practical engineering guidance. Numerical values are illustrative, and real behavior varies with friction, clearances, compliance, and manufacturing tolerances.

**Key Points**

- A whiffletree enforces a **force ratio** set by lever-arm geometry and leaves the **motion split** free, so blocked outputs stop while free outputs continue to advance.
- With a centered pivot the outputs carry equal force. Offsetting the pivot gives a fixed unequal split.
- Cascading bars produces $2^k$ outputs from one input at depth $k$ (for binary trees), or arbitrary output counts with mixed branching.
- The mechanism is only balanced while the bar can rotate. At the travel limit the bar behaves as a rigid link and force equality is lost.
- Friction in the pivots, the bar's rotation angle, and geometric nonlinearity cause deviations from the ideal ratio.
- A whiffletree cannot exert force on an output that has lost contact if the other output is still loaded past the balance limit, so stroke and travel limits are central design parameters.

---

### Operating Principle

#### Free Body of a Balance Bar

Consider a rigid bar of negligible mass with a central pivot point $P$ connected to the input force $F$. Two outputs attach at distances $a$ (output 1) and $b$ (output 2) from $P$ on opposite sides. Moment equilibrium about $P$ (for a bar in static equilibrium) requires:

$$F_1\,a = F_2\,b$$

and force equilibrium along the input axis gives:

$$F = F_1 + F_2$$

Solving:

$$F_1 = \frac{b}{a+b}F, \qquad F_2 = \frac{a}{a+b}F$$

For equal arms ($a=b$), $F_1=F_2=F/2$. The output with the **shorter** arm carries the **larger** force.

#### Kinematics

If the input point moves by $\delta x$ and the outputs move by $\delta x_1$ and $\delta x_2$ (small rotations, bar nearly perpendicular to the motion direction), then:

$$\delta x = \frac{b\,\delta x_1 + a\,\delta x_2}{a+b}$$

This is the weighted average of the output displacements. The virtual-work check confirms consistency:

$$F\,\delta x = F_1\,\delta x_1 + F_2\,\delta x_2$$

Two consequences follow:

1. Only the **weighted average** of the output displacements is constrained by the input. The difference $\delta x_1 - \delta x_2$ is free, and is taken up by the bar rotation.
2. If one output is blocked ($\delta x_1 = 0$), the other output absorbs the full input displacement scaled by $(a+b)/a$, while the force ratio stays fixed.

#### Rotation Limit and Loss of Balance

The bar can rotate through a finite angle $\phi_{max}$ before it contacts a stop or a link limit. The maximum displacement difference that the bar can absorb is approximately:

$$\Delta x_{max} \approx (a+b)\,\sin\phi_{max}$$

When the required difference between output strokes exceeds $\Delta x_{max}$, the bar reaches its stop and behaves as a rigid link. From that point on, force equalization is lost, and any further input effort loads the outputs in whatever ratio the stiffness of the rest of the system dictates. Choosing $\phi_{max}$ and the arm lengths to cover the largest expected object-size variation is a primary design step.

```mermaid
flowchart TD
    A[Input force F] --> B[Balance bar with pivot P]
    B --> C[Output 1: F1 = F * b/(a+b)]
    B --> D[Output 2: F2 = F * a/(a+b)]
    C --> E{Output 1 blocked?}
    D --> G{Output 2 blocked?}
    E -- Yes --> H[Bar rotates; output 2 keeps advancing]
    G -- Yes --> I[Bar rotates; output 1 keeps advancing]
    E -- No --> J[Both move together]
    G -- No --> J
    H --> K{Bar at rotation limit?}
    I --> K
    K -- Yes --> L[Balance lost: rigid-link behavior]
    K -- No --> M[Force ratio preserved]
```

---

### Cascaded Whiffletrees

#### Binary Trees

Connecting the outputs of one bar to the pivots of two further bars produces a tree. For a symmetric binary tree of depth $k$ with centered pivots, there are $N = 2^k$ outputs, each carrying:

$$F_{out} = \frac{F}{2^{k}}$$

**Example**

A four-finger gripper uses a two-level tree (depth $k=2$). The input force is $F = 80$ N.

- Level 1: one bar splits 80 N into two branches of 40 N each.
- Level 2: each of the two bars splits 40 N into 20 N per output.

Each finger receives 20 N, regardless of which fingers contact the object first, as long as none of the bars has reached its rotation limit.

**Output**

Four outputs of 20 N each. If one finger is blocked early, the remaining three keep advancing. The force on the blocked finger stays at 20 N until every finger has made contact, at which point the input force is shared equally among all four. Values are ideal and neglect pivot friction.

#### Unequal or Mixed Trees

For arbitrary branching, define for each bar the split fractions $s_j$ (the fraction of the incoming force sent to output $j$, with $\sum_j s_j = 1$). The force at a leaf is the product of the split fractions along its path from the root:

$$F_{leaf} = F\prod_{p\in\text{path}} s_p$$

A three-output split can be built with a two-level tree using arms chosen to give fractions of $1/3$ and $2/3$ at the first bar, and $1/2$ and $1/2$ at the second: the first bar's arm ratio is $a:b = 2:1$ (so the branch with the shorter arm carries the larger share, $2/3$, and feeds the second bar).

#### Motion in a Tree

The input displacement equals a weighted average of the leaf displacements, with weights equal to the force fractions:

$$\delta x = \sum_j s_j\,\delta x_j$$

where $s_j$ is the path product of split fractions for leaf $j$. This is the same virtual-work relation as for a single bar, extended to a tree.

#### Sizing the Travel of a Tree

Each bar in the tree needs its own rotation limit. The required stroke at a leaf grows with depth, because rotation at upper levels adds to lower levels. The total stroke difference the tree can absorb between any two leaves is the sum of contributions from the bars along the path connecting them. [Inference] For compact designs, upper-level bars usually need more travel than lower-level bars, since they see the differences between groups of fingers.

---

### Variants of the Whiffletree Concept

#### 1. Rigid Balance Bar

A metal or polymer bar with pin pivots and pin connections to the outputs. It is simple, stiff, and predictable. Friction at the pivot and at the output pins reduces balance accuracy.

#### 2. Floating (Self-Centering) Jaw Plate

A gripper jaw carrying two pads is mounted on a pivot so that it rocks to equalize the pad forces on an irregular object. This is a whiffletree in which the bar is the jaw itself. It is common in parallel grippers for cast parts and tubing.

#### 3. Rocker-Bogie Style Equalizer

A rocker with two contact points and a central pivot, used on the palm of adaptive hands to spread load over multiple fingertip pads or phalanges.

#### 4. Compliant Whiffletree

A monolithic flexure replaces the pin pivot and the pin joints. Benefits include no backlash, no lubrication, and single-piece manufacture (3D printing, wire EDM, injection molding). Limitations include restricted rotation, elastic restoring torque, and fatigue. The flexure's rotational stiffness $k_\phi$ adds an error to the ideal force ratio:

$$F_1 a - F_2 b = k_\phi\,\phi$$

where $\phi$ is the bar rotation. The imbalance grows with rotation, so the flexure should be soft relative to the loads.

#### 5. Cable or Tendon Whiffletree

A floating pulley or a slider carries the cable and equalizes tension between branches. It is the tendon analogue of the balance bar. Tensions in the two branches are equal (for a frictionless pulley), so the force split is 50/50. The capstan relation limits the accuracy when friction is present:

$$\frac{T_{high}}{T_{low}} = e^{\mu\phi_w}$$

where $\mu$ is the friction coefficient and $\phi_w$ is the wrap angle.

#### 6. Lever-Ratio (Unequal) Bars

Pivot offset provides fixed unequal splits, useful when fingers have different lengths, when the thumb needs more force than the fingers, or when the distal phalanx should receive a smaller share than the proximal one.

| Variant | Balance Accuracy | Friction | Stroke | Typical Use |
| --- | --- | --- | --- | --- |
| Rigid pinned bar | High (ideal), reduced by pin friction | Moderate | Set by rotation limit | Industrial multi-finger grippers |
| Floating jaw plate | High for two contacts | Low to moderate | Small | Parallel grippers for irregular parts |
| Compliant flexure bar | Moderate (stiffness error) | Very low | Small | Miniature, cleanroom, food |
| Cable with floating pulley | Moderate (capstan effect) | Depends on routing | Large | Tendon-driven hands, prosthetics |
| Hydraulic manifold (fluidic) | Very high in principle | Leakage, compressibility | Large | Soft and fluid-driven fingers |

---

### Related Load-Balancing Mechanisms

```mermaid
flowchart LR
    A[Force-Splitting Differentials] --> B[Lever-based]
    A --> C[Gear-based]
    A --> D[Tendon / Pulley-based]
    A --> E[Fluidic]
    A --> F[Elastic]
    B --> B1[Whiffletree / balance bar]
    B --> B2[Floating jaw]
    C --> C1[Bevel differential]
    C --> C2[Planetary differential]
    D --> D1[Movable pulley]
    D --> D2[Tendon whiffletree]
    E --> E1[Shared-pressure chambers]
    E --> E2[Hydraulic equalizer]
    F --> F1[Series elastic elements]
    F --> F2[Equal-stiffness springs]
```

#### Gear Differentials

A bevel-gear differential splits torque equally between two output shafts and lets their speeds differ. With carrier (input) speed $\omega_c$:

$$\omega_c = \frac{\omega_1 + \omega_2}{2}, \qquad \tau_1 = \tau_2 = \frac{\tau_{in}}{2}$$

The gear differential is the rotary analogue of the whiffletree. An open differential shares the weakness of a bar at its limit: if one output loses its load, torque delivered to the other output is limited by the unloaded side. Limited-slip variants or worm-gear differentials (torque-sensing) address this at the cost of complexity.

#### Movable-Pulley Differentials

A pulley carried by a slider or link redistributes cable length between two branches so that both carry equal tension. Motion is free, and the mechanism is compact, but the slider stroke limits the absorbable length difference.

#### Fluidic Equalization

Pistons or bellows connected to a common fluid volume equalize **pressure**, so each actuator generates a force equal to pressure times area:

$$F_i = P\,A_i$$

With equal areas, forces are equal. Unequal areas give a fixed ratio $F_1/F_2 = A_1/A_2$. Compressibility (gas) and leakage limit precision, but the mechanism supports many outputs with no mechanical linkage.

#### Series Elastic Equalization

Placing an elastic element in series with each output and driving them from a common displacement gives forces proportional to each spring's compression:

$$F_i = k_i\,(x_{in} - x_i)$$

Forces equalize approximately when the springs are matched and deflections are large relative to the geometric variation between contacts. This is the basis of many simple compliant grippers. It does not give exact equalization but is cheap and robust.

#### Comparison

| Mechanism | Equalizes | Motion Absorbed By | Main Limit |
| --- | --- | --- | --- |
| Whiffletree | Force (exact ratio) | Bar rotation | Rotation limit, pivot friction |
| Gear differential | Torque | Gear speed difference | Open-differential loss of drive |
| Movable pulley | Tension | Slider stroke | Slider limit, cable friction |
| Fluidic manifold | Pressure | Fluid volume shift | Leakage, compressibility |
| Series springs | Approximate force | Spring deflection | Force error, energy storage |

---

### Design of a Whiffletree Gripper

#### Step-by-Step Procedure

1. **Define outputs and force split.** Decide the number of contact points and the desired share of force for each.
2. **Choose the tree layout.** Use a binary tree for $2^k$ outputs, or a mixed tree for other counts and unequal splits.
3. **Set the arm lengths** from the split fractions: for a bar with desired fractions $s_1$ and $s_2 = 1-s_1$, choose $a:b = s_2:s_1$.
4. **Determine required travel.** From the object-size range and finger geometry, compute the maximum stroke difference between any two outputs, $\Delta x_{req}$.
5. **Size the rotation limit.** Choose the bar length and $\phi_{max}$ so that $(a+b)\sin\phi_{max} \ge \Delta x_{req}$ with margin.
6. **Check geometry at rotation.** Verify that the effective lever arms at the maximum rotation angle still give the desired force ratio (see the nonlinearity section).
7. **Select pivot and joint types.** Bearings, bushings, or flexures depending on load, friction, and cleanliness needs.
8. **Structural sizing.** Check bending, pin shear, and bearing stress, including shock loads from impact on the object.
9. **Prototype and measure** the actual force split with load cells over the full range of rotation.

#### Worked Example: Arm Lengths and Travel

**Example**

A three-finger gripper picks objects with diameters between 40 and 100 mm. Each finger is driven by a slider whose stroke equals the radial closing travel. In the worst case, one finger meets the object and stops while the others must travel an additional $\Delta x_{req} = 12$ mm to make contact.

A single balance bar with arms $a = b = 30$ mm can absorb:

$$\Delta x_{max} = (a+b)\sin\phi_{max} = 60\sin\phi_{max}$$

For $\phi_{max} = 15^\circ$:

$$\Delta x_{max} = 60 \times 0.2588 \approx 15.5 \text{ mm}$$

This exceeds the required 12 mm with a margin of about 29%. If the required difference were 20 mm, the bar would need either longer arms (for $\phi_{max}=15^\circ$, $a+b \ge 20/0.2588 \approx 77$ mm) or a larger rotation limit.

**Output**

The 60 mm bar with a 15° limit is adequate for a 12 mm difference. For three fingers, two levels are used: one bar splits the input 1/3 : 2/3 (arm ratio $a:b=2:1$ so that the shorter-arm branch carries the larger share), and the 2/3 branch feeds a second bar with equal arms, giving 1/3 to each finger. Each bar must be checked separately against the travel it has to absorb.

#### Force-Ratio Error from Bar Rotation

When the bar rotates by $\phi$, and the force lines of the outputs stay parallel to the input axis, the effective lever arms become:

$$a_{eff} = a\cos\phi, \qquad b_{eff} = b\cos\phi$$

Because both arms are scaled by the same factor, the **force ratio is unchanged** for parallel force lines. The situation differs when the output links are angled, for example when they are connected by rods that tilt as the bar rotates. In that case, the output forces have components off the axis, and the effective arm lengths differ:

$$F_1\,a\cos(\phi+\beta_1)\,\text{-type terms}$$

The specific expression depends on the connection geometry and should be derived for each design. [Inference] Long output rods and small rotation angles keep the deviation small (typically a few percent for angles under about 10–15°, but this depends on geometry and should be verified by kinematic analysis).

#### Friction Effects

Pivot friction creates a **dead band** in the force balance: the bar will not rotate until the moment imbalance exceeds the friction torque. For a pivot with radius $r_p$, friction coefficient $\mu_p$, and pivot reaction $R \approx F$:

$$\tau_{f} \approx \mu_p\,r_p\,F$$

The resulting force imbalance at the outputs is approximately:

$$\Delta F \approx \frac{\tau_f}{(a+b)/2} = \frac{2\mu_p r_p F}{a+b}$$

**Example**

With $\mu_p = 0.15$, $r_p = 3$ mm, $F = 60$ N, and $a+b = 60$ mm:

$$\Delta F \approx \frac{2 \times 0.15 \times 3 \times 60}{60} = 0.9 \text{ N}$$

**Output**

The force imbalance is about 0.9 N on outputs that average 30 N, so around 3%. Cascaded trees accumulate the errors from each level, so a depth-3 tree can show several times this deviation at the leaves. Bearings or flexure pivots reduce the dead band.

#### Python Sketch: Force Distribution in a Cascaded Whiffletree

```python
import numpy as np

class Bar:
    """Balance bar with two outputs. Outputs may be leaves (None) or child bars."""
    def __init__(self, a, b, left=None, right=None, mu_p=0.0, r_p=0.0):
        self.a, self.b = a, b            # arm lengths (same unit)
        self.left, self.right = left, right
        self.mu_p, self.r_p = mu_p, r_p  # optional pivot friction model

    def split(self, F):
        """Return (F_left, F_right) for input F.
        Ideal split; optional friction removes dead-band worst-case bias."""
        F_left = self.b / (self.a + self.b) * F
        F_right = self.a / (self.a + self.b) * F
        # Worst-case friction imbalance (illustrative): shifts force toward
        # the output that is lagging behind. Sign depends on motion history.
        dF = 2.0 * self.mu_p * self.r_p * F / (self.a + self.b)
        return F_left, F_right, dF

def leaf_forces(node, F, path_forces=None):
    """Recursively compute leaf forces of a whiffletree."""
    if path_forces is None:
        path_forces = []
    if node is None:
        path_forces.append(F)
        return path_forces
    F_l, F_r, _ = node.split(F)
    leaf_forces(node.left, F_l, path_forces)
    leaf_forces(node.right, F_r, path_forces)
    return path_forces

# Three-output tree: root splits 1/3 : 2/3, the 2/3 branch splits equally.
sub = Bar(a=30, b=30)                       # equal split
root = Bar(a=40, b=20, left=None, right=sub)
# a=40, b=20: F_left = b/(a+b) F = 1/3 F ; F_right = a/(a+b) F = 2/3 F

forces = leaf_forces(root, F=90.0)
print("Leaf forces (N):", np.round(forces, 2))   # expect [30, 30, 30]
```

Expected output: three leaf forces of 30 N each for an input of 90 N. The sketch assumes ideal statics, so it ignores rotation limits, geometric nonlinearity, and friction.

---

### Rotation-Limit Behavior and Stroke Budgeting

A key property is that a whiffletree's ideal behavior is valid **only inside its travel range**. Once a bar hits its stop:

- The two outputs become rigidly coupled.
- Additional input force goes to the output with the greater stiffness (or to the one still in contact).
- The load on the blocked output can rise sharply, or the other output can lose contact if the fingers are not otherwise constrained.

Stroke budget for a multi-level tree:

| Level | Role | Typical Required Travel |
| --- | --- | --- |
| Root bar | Equalizes between finger groups | Largest, absorbs group-to-group differences |
| Intermediate bars | Equalizes within groups | Medium |
| Leaf bars | Equalizes between adjacent contacts | Smallest, fine geometry adaptation |

Design practice is to allocate rotation range to each level according to the expected size and shape variation, and to add compliant pads at the fingertips to take up residual differences. Adding **stops with soft bumpers** avoids shock at the limits.

---

### Combining Whiffletrees with Other Mechanisms

- **Whiffletree plus adaptive linkage fingers**: The tree distributes force among fingers, and each finger uses a linkage differential to distribute force among phalanges. Force at the fingertip is the product of the tree fraction and the finger's transmission ratio.
- **Whiffletree plus compliant pads**: Pad compliance smooths out residual imbalance and prevents concentrated loads.
- **Whiffletree plus locking**: A clutch or brake locks the bars after all contacts are made, holding the grasp without continuous actuator power and stiffening the grasp for manipulation or transport. This is useful because a free bar makes the grasp compliant in the balance direction, which can limit resistance to disturbances.
- **Whiffletree plus sensing**: Bar rotation encoders or strain gauges on the bar reveal contact sequence and force distribution without individual finger sensors. [Inference] This can serve as low-cost contact detection in otherwise purely mechanical grippers.

---

### Stability and Limitations

**Grasp stiffness in the balance direction.** Because the bar rotates freely, the grasp offers little resistance to disturbances that move contacts differentially. Equalized forces are gentle, but they also mean the object can shift until a bar reaches its stop. Locking or added stiffness restores stability when required.

**Object pose sensitivity.** For a two-pad floating jaw, the object can rotate between the pads if the friction and moment balance allow. Increasing pad friction and width improves stability.

**Force limited by the weakest branch.** The equalizing property means the overall grip force is bounded by the contact that can sustain the least force before slipping or damaging the object. A single low-friction contact may cap the total effective grip.

**Loss of contact.** An output that loses contact (for example, because the object shifts) does not stay loaded, since the force ratio requires the same input on both sides. The remaining contact then carries the entire branch force until the bar reaches its limit. This can drop or eject the object.

**Accumulated friction and tolerance error.** In deep trees, errors compound. Clearances at pins add backlash that appears as an initial dead zone before force builds up.

**Space and mass.** Trees need room for bar rotation, and mass at the ends of the bars adds inertia, which can cause oscillation under rapid actuation.

| Limitation | Effect | Mitigation |
| --- | --- | --- |
| Rotation limit | Loss of equalization at large size variation | Longer bars, larger angle, compliant pads |
| Pivot friction | Dead band, force imbalance | Bearings, flexures, shorter pivot radius |
| Low disturbance stiffness | Object can shift | Locking, added pad friction |
| Accumulated tolerance | Uneven leaf forces | Tolerance control, calibration, preload |
| Bulk | Larger palm envelope | Compliant or folded layouts, cable variants |
| Inertia | Oscillation in fast motion | Lightweight bars, damping |

---

### Testing and Validation

| Test | Purpose | Measurement |
| --- | --- | --- |
| Static force-split test | Verify ratio and dead band | Load cells at each output while cycling input |
| Rotation-range test | Confirm travel and stop behavior | Encoder on the bar, blocked-output trials |
| Object-variation test | Confirm adaptation over size range | Grasp trials with graded objects |
| Cycle-life test | Wear at pivots, fatigue of flexures | Periodic measurement of dead band and clearance |
| Dynamic test | Oscillation and impact behavior | High-speed video, accelerometers |
| Stability test | Resistance to disturbance | Pull and twist tests on held objects |

```mermaid
flowchart TD
    A[Define outputs and force split] --> B[Select tree layout and arm lengths]
    B --> C[Compute required stroke difference per bar]
    C --> D[Size rotation limits]
    D --> E[Check ratio error over rotation range]
    E --> F{Within tolerance?}
    F -- No --> B
    F -- Yes --> G[Choose pivots: bearing, bushing, flexure]
    G --> H[Structural and fatigue checks]
    H --> I[Prototype and measure force split]
    I --> J{Dead band and travel meet spec?}
    J -- No --> G
    J -- Yes --> K[Add locking or sensing if needed]
    K --> L[Release design]
```

---

### Applications

- **Multi-finger industrial grippers** handling irregular castings, tubes, and produce, where each finger must carry equal load.
- **Prosthetic and assistive hands** where one motor drives several fingers.
- **Parallel grippers with floating jaws** for out-of-tolerance parts.
- **Vacuum and suction arrays**, where mechanical equalizers or pressure manifolds distribute load among multiple suction cups on uneven surfaces.
- **Large-payload handling** such as spreader bars and lifting beams, which use the same principle to share load among lift points.
- **Exoskeleton and wearable supports** that balance load among contact pads on the body.
- **Fixtures and clamps** that use equalizing pads for uniform clamping pressure.

**Conclusion**

Whiffletrees and related load-balancing mechanisms distribute a single input force among several outputs in a fixed ratio while leaving the motion of each output free, so grippers can conform to irregular objects without sensing or per-finger control. The design revolves around a small set of quantities: the arm-length ratios that set the force split, the rotation limits that set the stroke the mechanism can absorb, and the pivot friction and geometry that set the accuracy of the balance. Cascaded trees extend the principle to many contacts, while gear, pulley, fluidic, and elastic equivalents offer alternatives with different trade-offs in compactness, precision, and stroke. Designs should be validated experimentally, since friction, clearances, and compliance shift real behavior from the ideal lever relations.

**Related Topics**

- Underactuation principles and differential mechanisms
- Adaptive finger linkage design and transmission-ratio synthesis
- Tendon-driven fingers, movable pulleys, and sheath friction
- Gear differentials, limited-slip and torque-sensing variants
- Compliant mechanisms and flexure-hinge design for equalizers
- Fluidic and pneumatic force equalization in soft and vacuum grippers
- Locking and clutch mechanisms for adaptive grasp stiffening
- Grasp mechanics: friction cones, force closure, and stability
- Multi-cup vacuum gripper load distribution
- Testing and benchmarking of adaptive grippers