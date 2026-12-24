## Passive Compliance and Shape Adaptation


### Overview

Passive compliance is the ability of a gripper structure to deform elastically in response to contact forces without any actuator command, sensor, or controller intervention. Shape adaptation is the resulting conformity of the gripper's contact surfaces to the geometry of the grasped object. Together they let a gripper tolerate positioning error, absorb object-shape variation, distribute contact pressure, and reduce peak impact forces.

Compliance can be located at several levels: in the fingertip pad (surface compliance), inside the finger body (distributed or lumped joint compliance), at the wrist or mounting interface (remote-center compliance), or in the actuation path (series elastic elements). Underactuated linkages and differentials provide *kinematic* adaptation, in which motion is redistributed among joints. Passive compliance provides *elastic* adaptation, in which stored strain energy and structural deflection accommodate the mismatch between gripper and object. Practical adaptive grippers usually combine both.

This reference covers the mechanics of compliance, the main implementation families, modeling and design equations, the trade-off between compliance and stability, grasp-quality effects, testing, and engineering guidance. Numerical values are illustrative, and real behavior varies with material batch, temperature, loading rate, and manufacturing tolerances.

**Key Points**

- Compliance is the inverse of stiffness. In a multi-DoF system it is described by a compliance matrix $\mathbf{C} = \mathbf{K}^{-1}$, whose off-diagonal terms couple force in one direction to deflection in another.
- Passive compliance widens the tolerance to position and shape error without added sensing, but reduces positioning accuracy and disturbance rejection.
- Surface compliance (soft pads) governs contact area, friction, and pressure distribution. Structural compliance (flexures, Fin Ray-type fingers) governs conformity to overall shape.
- Compliance and stability trade off: an over-compliant grasp can shift, rotate, or drop an object. Variable-stiffness or locking mechanisms address this.
- Series elasticity (an elastic element between actuator and finger) converts force control into position control of a spring and provides shock tolerance.
- Adaptation range is limited by the deflection the structure can accommodate before stiffening, yielding, or reaching a stop.

---

### Fundamentals of Compliance

#### Stiffness and Compliance

For a linear elastic element, the force–deflection relation is:

$$F = k\,x \qquad\Longleftrightarrow\qquad x = c\,F, \qquad c = \frac{1}{k}$$

For a gripper contact with generalized force (wrench) $\mathbf{w}$ and generalized displacement $\delta\mathbf{x}$:

$$\mathbf{w} = \mathbf{K}\,\delta\mathbf{x}, \qquad \delta\mathbf{x} = \mathbf{C}\,\mathbf{w}$$

A compliance matrix with strong off-diagonal terms means that a pure force in one direction produces motion in other directions (coupling). In *remote-center compliance* (RCC) devices, the coupling is designed so that the center of compliance lies at the gripper tip, giving lateral error correction without rotation.

#### Series and Parallel Combination

Elastic elements combine like electrical resistors and conductors:

- **Series** (same force, deflections add): $\dfrac{1}{k_{eq}} = \sum_i \dfrac{1}{k_i}$. The softest element dominates.
- **Parallel** (same deflection, forces add): $k_{eq} = \sum_i k_i$. The stiffest element dominates.

A soft fingertip pad in series with a stiff finger body yields an overall compliance dominated by the pad. A pad mounted on a spring-loaded finger behaves as two springs in series, giving a two-stage response.

#### Energy Storage and Passive Adaptation

The elastic energy stored during adaptation is:

$$E = \tfrac{1}{2}\,\delta\mathbf{x}^{T}\mathbf{K}\,\delta\mathbf{x}$$

This energy is returned when the gripper releases, so compliant grippers regain their nominal shape. It also acts as a **preload source**: the grip force in a spring-loaded finger arises from stored strain energy, which is why compliant grippers can hold an object with little or no continuing actuator effort in some designs.

#### Compliance Versus Kinematic Adaptation

| Property | Elastic (Compliance) | Kinematic (Underactuation) |
| --- | --- | --- |
| Mechanism | Structural or material deformation | Motion redistributed among joints |
| Force–displacement | Force rises with deflection | Force set by transmission ratio |
| Energy | Stored and returned | Mostly transmitted, some in return springs |
| Adaptation range | Limited by deflection limit | Limited by joint range and stroke |
| Typical implementation | Flexures, soft pads, foams, elastomers | Linkages, tendons, whiffletrees |
| Failure mode | Yield, fatigue, creep | Jamming, backlash, friction |

---

### Levels of Passive Compliance

```mermaid
flowchart TD
    A[Passive Compliance in Grippers] --> B[Surface / Pad level]
    A --> C[Finger structure level]
    A --> D[Joint level]
    A --> E[Actuation level]
    A --> F[Wrist / Mount level]
    B --> B1[Elastomer pads]
    B --> B2[Foam and gel pads]
    B --> B3[Fluid-filled pads]
    C --> C1[Fin Ray effect fingers]
    C --> C2[Monolithic flexure fingers]
    C --> C3[Soft continuum fingers]
    D --> D1[Elastic hinges]
    D --> D2[Torsion springs]
    E --> E1[Series elastic actuation]
    E --> E2[Elastic tendons]
    F --> F1[Remote center compliance]
    F --> F2[Floating / breakaway mounts]
```

#### 1. Surface and Pad Compliance

Soft fingertip pads increase the contact area, raise the effective friction, and spread the normal force to reduce peak pressure.

**Contact mechanics.** For a rigid sphere of radius $R$ pressed into an elastic half-space with a normal force $N$, the Hertz solution gives the contact radius $a$ and the peak pressure $p_0$:

$$a = \left(\frac{3\,N\,R}{4\,E^{*}}\right)^{1/3}, \qquad p_0 = \frac{3N}{2\pi a^{2}}$$

with the reduced modulus $E^{*}$ (for a rigid indenter and pad with Young's modulus $E$ and Poisson's ratio $\nu$):

$$E^{*} = \frac{E}{1-\nu^{2}}$$

A softer pad (lower $E$) gives a larger contact radius and lower peak pressure. Hertz theory is valid for small deformations and thick, homogeneous pads, so thin pads on rigid backing and large indentations deviate from it.

**Friction of soft pads.** Soft elastomer contacts often show a friction coefficient that depends on normal load, with an approximate power law:

$$F_t = c\,N^{\,n}, \qquad \tfrac{2}{3}\le n \le 1$$

Here $F_t$ is the friction force, and $c$ and $n$ are empirical constants. The exponent $n<1$ means the apparent friction coefficient $\mu = F_t/N$ decreases as load increases. [Inference] The exponent depends strongly on pad material, surface texture, and contamination.

**Pad types.**

| Pad Type | Behavior | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Solid silicone or polyurethane | Nearly incompressible, bulk elastic | Durable, simple | Nonlinear stiffening under confinement |
| Open-cell foam | Compressible, plateau stress | Large stroke, light | Low durability, contamination |
| Gel pads | Very soft, high conformity | High contact area | Creep, tackiness, wear |
| Fluid-filled bladder | Pressure-equalizing, near-uniform contact pressure | Excellent shape adaptation | Leakage risk, puncture, pressure-dependent stiffness |
| Textured or microstructured pads | Controlled friction and drainage | Wet or dusty operation | Wear of features |
| Layered pads (soft over stiff) | Combined softness and support | Tuned stiffness profile | Delamination |

Pad thickness matters. For thin pads on a rigid substrate, effective stiffness increases sharply as the thickness-to-contact-size ratio drops, because the elastomer is confined and nearly incompressible.

#### 2. Finger-Structure Compliance

**Fin Ray-type fingers.** The structure has two outer ribbons joined by transverse ribs that are inclined relative to the ribbons. When a force presses on one ribbon, the geometry causes the finger to bend *toward* the load, wrapping around the object instead of being pushed away. Key design parameters are rib angle, rib spacing and thickness, ribbon thickness, and material modulus.

**Monolithic flexure fingers.** A finger is a compliant mechanism with thin sections that act as hinges. The rotational stiffness of a simple flexure hinge of thickness $t$, width $w$, and length $\ell$ is approximately:

$$k_\theta \approx \frac{E\,w\,t^{3}}{12\,\ell}$$

Deflection can be tuned by changing $t$, since stiffness scales with $t^3$. Maximum bending strain at the hinge for a rotation $\theta$ is approximately:

$$\varepsilon_{max} \approx \frac{t\,\theta}{2\,\ell}$$

so the design must keep $\varepsilon_{max}$ below the material's fatigue-safe strain. This is a small-deflection, uniform-beam approximation, and notch or corner-filleted flexures require more detailed formulas or finite element analysis.

**Soft continuum fingers.** Elastomeric bodies (with or without embedded actuation) conform continuously. Without internal actuation, they act as passive compliant pads; with pneumatic or tendon actuation, they combine active closing and passive adaptation.

#### 3. Joint Compliance

Elastic hinges or torsion springs at the phalanx joints define a *default posture* and a restoring torque:

$$\tau_i = k_i\,(\theta_i - \theta_{i,0})$$

Joint compliance provides shape adaptation in two ways: the finger yields under lateral load, and the stiffness ratio across joints sets the sequence of closing. In tendon- and linkage-driven fingers, these springs are the passive elements that resolve the unactuated degrees of freedom.

#### 4. Actuation-Level Compliance (Series Elasticity)

A spring placed between an actuator and the load gives a **series elastic actuator** (SEA). The output force is proportional to the spring deflection:

$$F_{out} = k_s\,(x_{act} - x_{load})$$

Benefits:

- **Force from position**: Force is regulated by controlling actuator position relative to the load, with sensor resolution set by the spring deflection.
- **Shock tolerance**: The spring decouples actuator inertia from the load during impact.
- **Energy storage**: Useful for repeated grasps.

Costs: reduced bandwidth (the spring lowers the closed-loop force bandwidth), added mass and length, and a trade-off between force resolution (soft spring, large deflection) and bandwidth (stiff spring).

#### 5. Wrist and Mount Compliance

A **remote center compliance (RCC)** device is a passive wrist that lets a part rotate or translate about a point near the gripper tip, correcting small lateral and angular misalignments during insertion (peg-in-hole). **Floating** or **breakaway** mounts allow the gripper to yield on collision and reset. They protect the gripper and the workpiece but add compliance in the chain to the robot, degrading positional accuracy.

---

### Modeling Compliant Grasps

#### Contact Stiffness and Grasp Stiffness

For a grasp with $m$ contacts, the object's stiffness against a small wrench perturbation combines the contact stiffness (pad) and the finger stiffness (structure and joints) in series at each contact, then sums the contributions of all contacts through the grasp map. The grasp stiffness matrix is often written:

$$\mathbf{K}_{grasp} = \mathbf{G}\left(\mathbf{K}_{c}^{-1} + \mathbf{J}\,\mathbf{K}_{q}^{-1}\mathbf{J}^{T}\right)^{-1}\mathbf{G}^{T} \;(+\text{ geometric terms})$$

where $\mathbf{G}$ is the grasp map (contact forces to object wrench), $\mathbf{K}_c$ is the contact stiffness, $\mathbf{J}$ is the hand Jacobian, and $\mathbf{K}_q$ is the joint stiffness matrix. The structure of this expression shows that contact compliance $\mathbf{K}_c^{-1}$ and joint compliance $\mathbf{J}\mathbf{K}_q^{-1}\mathbf{J}^T$ add (series), and the sum is inverted to give the stiffness seen at each contact. Additional geometric-stiffness terms arise from changes in contact geometry and preload, and their form depends on the modeling convention. [Inference] For preloaded grasps with large internal forces, these geometric terms can be significant and may even reduce net stiffness.

#### Grasp Stability

A compliant grasp is locally stable if the net stiffness matrix at equilibrium is positive definite, so any small object displacement produces a restoring wrench. Passive compliance can help by adding positive stiffness, but preloaded, soft contacts also produce negative-stiffness terms from geometry. The stability of an object held by soft fingers therefore depends on contact locations, friction, preload, and stiffness distribution.

#### Simple Two-Finger Model

Consider two opposed fingers, each modeled as a spring of stiffness $k_f$ in series with a pad of stiffness $k_p$, grasping a rigid object of width $w_o$ with a nominal finger gap $g$ (with $g > w_o$ when fully open, closing to preload). The contact stiffness at each finger is:

$$k_c = \frac{k_f\,k_p}{k_f + k_p}$$

If each finger is preloaded by a displacement $\delta_0$, each applies $N_0 = k_c\,\delta_0$. For an object displaced laterally by $y$ (between the fingers, along the squeeze axis), the restoring force is:

$$F_r = N_{1} - N_{2} = 2\,k_c\,y$$

so the **squeeze-axis stiffness** is $2k_c$, and the **grip force** is $N_0 = k_c\delta_0$.

**Example**

Take a finger stiffness $k_f = 2.0$ N/mm and a pad stiffness $k_p = 3.0$ N/mm. The series stiffness is:

$$k_c = \frac{2.0 \times 3.0}{2.0 + 3.0} = 1.2 \text{ N/mm}$$

For a preload $\delta_0 = 5$ mm per finger, the grip force is $N_0 = 1.2 \times 5 = 6$ N. The squeeze-axis stiffness is $2k_c = 2.4$ N/mm, so a 1 mm object shift changes the contact force difference by 2.4 N.

**Output**

Grip force of 6 N per contact, and a restoring stiffness of 2.4 N/mm. If the object weighs 0.4 kg (about 3.9 N) and the friction coefficient is $\mu = 0.5$, the friction capacity from two contacts is $2\mu N_0 = 6$ N, which gives a safety factor of about $6/3.9 \approx 1.5$ against slip under gravity. The values are illustrative. Dynamic loads during transport require a larger margin.

#### Python Sketch: Compliance Combination and Slip Margin

```python
import numpy as np

def series_stiffness(*k):
    """Equivalent stiffness of elements in series."""
    k = np.asarray(k, dtype=float)
    return 1.0 / np.sum(1.0 / k)

def parallel_stiffness(*k):
    """Equivalent stiffness of elements in parallel."""
    return float(np.sum(k))

def two_finger_grasp(k_finger, k_pad, preload_mm, mu, mass_kg, g=9.81, n_contacts=2):
    """Grip force, squeeze-axis stiffness, and slip safety factor for a
    symmetric two-finger compliant grasp. Units: N, mm, kg.
    Frictional support assumed from all contacts, with gravity acting
    tangentially to the pads."""
    k_c = series_stiffness(k_finger, k_pad)          # N/mm at each contact
    N0 = k_c * preload_mm                            # N per contact
    k_squeeze = 2.0 * k_c                            # N/mm
    capacity = n_contacts * mu * N0                  # N
    load = mass_kg * g                               # N
    sf = capacity / load
    return N0, k_squeeze, sf

N0, ks, sf = two_finger_grasp(k_finger=2.0, k_pad=3.0, preload_mm=5.0,
                              mu=0.5, mass_kg=0.4)
print(f"Grip force per contact : {N0:.2f} N")
print(f"Squeeze-axis stiffness : {ks:.2f} N/mm")
print(f"Slip safety factor     : {sf:.2f}")
```

Expected output: about 6.00 N, 2.40 N/mm, and a safety factor near 1.5. The model ignores viscoelastic creep, contact-geometry changes, and dynamic loads.

---

### Shape Adaptation Mechanics

#### Adaptation Range

Passive shape adaptation is limited by the maximum deflection $\delta_{max}$ that the compliant structure can accommodate. The gripper can adapt to a geometric error $e$ (position or shape mismatch) only if:

$$e \le \delta_{max}$$

and the resulting contact forces stay within the permissible range:

$$N = k_c\,e_{eff} \le N_{max}$$

The second condition matters for fragile objects. The stiffer the gripper, the greater the force error produced by a given geometric error. A low-stiffness gripper keeps force variation small but needs more travel.

#### Force Variation Under Geometric Error

For a compliant contact with stiffness $k_c$ and a preload displacement $\delta_0$, a geometric error $e$ changes the normal force by:

$$\Delta N = k_c\,e$$

The relative force error is:

$$\frac{\Delta N}{N_0} = \frac{e}{\delta_0}$$

This shows a design rule: **the force is insensitive to geometric error when the preload displacement is large compared with the error**. Soft, long-stroke compliance combined with a large preload deflection gives a force that varies little across an object size range. This is the principle behind constant-force mechanisms, in which nonlinear (for example, buckled or negative-stiffness) elements give near-zero stiffness over a working range.

#### Constant-Force and Quasi-Zero-Stiffness Elements

Bistable beams, pre-buckled flexures, and combined positive/negative stiffness elements can produce a flat force–displacement region:

$$k_{net}(x) = k_{pos} + k_{neg}(x) \approx 0 \quad\text{over } x\in[x_1, x_2]$$

Applying a nearly constant grip force over an object-size range is useful for delicate items. Drawbacks include design sensitivity to manufacturing tolerance, hysteresis, and limited range. [Inference] Manufactured quasi-zero-stiffness elements often show a narrower flat region than the ideal design.

#### Fin Ray Adaptation Behavior

In a Fin Ray finger, the inclined ribs convert lateral compression of the contact-side ribbon into a rotation of the opposite ribbon, so the tip deflects toward the object. Contact force distribution is broad, and objects of varied cross-section are enveloped. Behavior varies with rib angle: smaller inclinations from the perpendicular give stronger wrap-around but lower stiffness, and the ideal effect is reduced by large rib thickness, large friction between the ribs and the ribbons (in assembled designs), and hard pads.

---

### Compliance Versus Stability and Precision

| Aspect | Higher Compliance | Lower Compliance |
| --- | --- | --- |
| Position error tolerance | Large | Small |
| Peak contact force | Lower and more uniform | Higher and concentrated |
| Impact tolerance | High | Low |
| Positioning accuracy of held object | Lower | Higher |
| Disturbance rejection | Weak (object can shift) | Strong |
| Vibration | Lower natural frequency, may resonate | Higher natural frequency |
| Fine manipulation | Difficult | Possible |
| Energy storage | Higher | Lower |

The natural frequency of a held object on a compliant grasp is approximately:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k_{eq}}{m}}$$

where $k_{eq}$ is the effective stiffness along the motion direction and $m$ is the object mass. Soft grasps lower $f_n$, so robot accelerations near this frequency can cause oscillation or slip.

**Example**

For $k_{eq} = 2.4$ N/mm ($2400$ N/m) and an object mass of 0.4 kg:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{2400}{0.4}} = \frac{1}{2\pi}\sqrt{6000} \approx \frac{77.5}{6.283} \approx 12.3 \text{ Hz}$$

**Output**

The object's resonance on the compliant grasp is about 12 Hz. Motion profiles with significant content near this frequency (for example, abrupt stops) would excite object oscillation, so smoother acceleration profiles or added damping would be needed. Real values depend on pad viscoelasticity, which adds damping.

#### Variable Stiffness to Resolve the Trade-off

- **Jamming**: Granular or layer jamming under vacuum turns a soft body into a rigid one after conforming to the object.
- **Antagonistic actuation or pressurization**: Adjusts stiffness through internal pressure or opposing tendons.
- **Low-melting-point alloys or thermoplastics**: Heated to soften, cooled to stiffen. Switching time is slow.
- **Electro- or magneto-rheological materials**: Fast, but limited stiffness range and added complexity.
- **Mechanical locks and clutches**: Lock joints after contact.
- **Adjustable preload**: Motor-driven spring preload changes effective stiffness.

The common strategy is **"comply, then stiffen"**: conform while soft, then lock to a rigid hold.

```mermaid
flowchart LR
    A[Approach: gripper soft] --> B[Contact: passive conformity]
    B --> C[Closure: preload builds via stored strain energy]
    C --> D{Need high stiffness or precision?}
    D -- Yes --> E[Stiffen: jam, lock, or raise preload]
    D -- No --> F[Hold compliantly]
    E --> G[Transport / manipulate]
    F --> G
    G --> H[Release: unlock, restore shape from elastic energy]
```

---

### Damping and Viscoelastic Effects

Pad and structure materials are viscoelastic, so the force response depends on time and rate:

- **Stress relaxation**: Grip force decays under sustained deflection.
- **Creep**: Deflection drifts under sustained force.
- **Hysteresis**: Loading and unloading paths differ, dissipating energy.
- **Rate dependence**: Stiffness rises with loading rate, so impact contacts feel stiffer than slow closure.

A Kelvin–Voigt element models a damped compliant contact:

$$F = k\,x + b\,\dot{x}$$

with damping coefficient $b$. The damping ratio of a held object on the contact is:

$$\zeta = \frac{b}{2\sqrt{k\,m}}$$

A moderate damping ratio (often in the range of roughly 0.3 to 1 in practical designs) suppresses oscillation without excessive sluggishness. Elastomers with high loss factors give useful damping but also dissipate energy as heat and can lose grip force through relaxation, so periodic preload checks or re-tightening may be needed.

---

### Design Procedure

1. **Define the adaptation requirement.** Object size range, shape variation, positioning error, mass, fragility, and surface properties.
2. **Choose the compliance location(s).** Pad, finger structure, joints, actuation, or wrist, guided by which errors dominate.
3. **Set target stiffness.** Select the stiffness that gives acceptable force variation over the geometric error range using $\Delta N/N_0 = e/\delta_0$, and check that squeeze-axis stiffness and natural frequency support the task's accelerations.
4. **Select materials and geometry.** Match modulus, hardness, and thickness to the target stiffness, and check fatigue strain limits.
5. **Set travel limits.** Add stops that prevent over-deflection and yielding.
6. **Model contact and grasp stability.** Evaluate slip margin, friction cone conditions, and the stiffness matrix.
7. **Add stiffening or locking if needed** for precision or high-disturbance tasks.
8. **Prototype and characterize.** Measure force–deflection curves (loading and unloading), creep, and friction on real objects.
9. **Iterate.**

```mermaid
flowchart TD
    A[Define objects, errors, forces] --> B[Select compliance level and topology]
    B --> C[Compute target stiffness from error and force limits]
    C --> D[Select materials and geometry]
    D --> E[Check fatigue strain and travel limits]
    E --> F[Grasp stability and slip analysis]
    F --> G{Stable and within force limits?}
    G -- No --> C
    G -- Yes --> H[Prototype and measure force-deflection, creep, friction]
    H --> I{Meets spec?}
    I -- No --> C
    I -- Yes --> J[Add locking or variable stiffness if required]
    J --> K[Release design]
```

---

### Materials and Fabrication

| Material | Typical Use | Notes |
| --- | --- | --- |
| Silicone elastomers (Shore 00-30 to A-60) | Pads, soft fingers | Wide stiffness range, moderate tear strength |
| Polyurethane (Shore A 60-95) | Pads, flexures | Abrasion-resistant, higher hysteresis |
| TPU (3D printed) | Fin Ray fingers, flexures | Printed anisotropy, layer-adhesion limits |
| Spring steel, titanium, PEEK | Flexure hinges | High fatigue life, limited strain |
| Nylon and POM | Living hinges, flexures | Good fatigue for thin hinges, creep |
| Foams (PU, silicone) | Large-stroke pads | Compression set, contamination |
| Gels | High-conformity pads | Tack, creep, fragile |

Fabrication methods include casting and molding, multi-material 3D printing, wire EDM or laser cutting of flexures, overmolding of pads onto rigid substrates, and embedding of fabric or mesh for reinforcement. Interface adhesion between soft pads and rigid backing is a frequent failure point, so surface preparation, mechanical interlocks, or overmolding are recommended.

---

### Testing and Characterization

| Test | Purpose | Measurement |
| --- | --- | --- |
| Indentation test | Pad stiffness, contact area | Force vs. displacement, imprint or pressure film |
| Finger force–deflection | Structural stiffness and hysteresis | Load cell with displacement, cyclic loading |
| Creep and relaxation | Long-hold behavior | Force or deflection vs. time under constant deflection or force |
| Friction test | Pad friction vs. normal load | Sled or pull-out test with load cell |
| Adaptation-range test | Objects covered, force variation | Graded object set, grip force per size |
| Slip and disturbance test | Grasp stability | Pull, twist, and vibration on held objects |
| Impact test | Shock tolerance | Drop or collision with force sensing |
| Cycle-life test | Fatigue of flexures and pads | Periodic recheck of stiffness and geometry |

---

### Applications

- **Food and produce handling** with Fin Ray or soft pads, which conform to irregular, delicate items.
- **Logistics and bin picking**, where mixed shapes and imprecise localization require tolerance to position error.
- **Assembly and insertion** using RCC wrists to accommodate misalignment.
- **Prosthetic and assistive hands**, where compliance improves safety and grasp robustness.
- **Collaborative robots**, where compliant fingers and mounts reduce injury risk at collision.
- **Underactuated hands**, where joint springs and pads complement linkage or tendon differentials.

**Conclusion**

Passive compliance provides shape adaptation and force limiting by deforming elastically at the pad, finger, joint, actuator, or wrist level. Its main design quantities are stiffness (and its distribution), preload displacement, travel limit, and viscoelastic behavior. Soft, long-stroke, preloaded designs keep grip force nearly constant across geometric variation, but they reduce positioning precision and disturbance rejection, which is why comply-then-stiffen strategies, locking, and variable-stiffness elements are common. Practical designs combine kinematic adaptation with elastic compliance and are validated by measuring force–deflection behavior, creep, friction, and grasp stability on real objects, since material and manufacturing variation shift real behavior from the idealized models.

**Related Topics**

- Underactuation principles and differential mechanisms
- Whiffletree and load-balancing mechanisms
- Fin Ray effect and compliant-structure finger design
- Flexure hinge and compliant mechanism design
- Variable stiffness actuation, jamming, and lockable joints
- Series elastic actuators and force control
- Remote center compliance and peg-in-hole insertion
- Contact mechanics, tactile pad design, and friction of elastomers
- Grasp stability analysis with compliant contacts and stiffness matrices
- Viscoelastic modeling and creep in soft gripper materials