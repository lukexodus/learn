## Adaptive Grippers for Unstructured Picking


### Introduction

Unstructured picking is the task of grasping objects whose pose, shape, mass, and surroundings are only partly known at the moment of contact. Examples include bin picking of mixed goods in e-commerce fulfillment, harvesting produce, sorting waste, kitting loose parts, and handling returned items. A conventional rigid gripper needs an accurate object pose and a model of the part. An **adaptive gripper** shifts some of that burden into mechanical design. Its fingers, cups, or membranes conform to the object through passive compliance, underactuated transmissions, or deformable materials, so a grasp can succeed despite errors in perception, calibration, and planning.

This topic covers why adaptivity helps, the main gripper families, the statics of underactuated fingers (with a worked example and a design check), robustness to pose error, suction adaptation, sensing and control, a grasp pipeline, selection guidance, a Python implementation, and benchmarking.

**Key Points**

- **Underactuation** means fewer actuators than joints. The remaining degrees of freedom are resolved by springs, mechanical limits, and **contact with the object itself**, so the finger shape adapts without sensing.
- In a tendon-driven finger, the distribution of contact forces is set by **pulley radii, joint spring stiffnesses, contact locations, and configuration**. It is not commanded directly.
- A transmission design check is essential. With poor ratios, raising tendon tension can **unload** the proximal contact while the distal contact grows.
- Adaptivity widens the **capture region**, the set of object pose errors from which closing still yields a stable grasp. It does not remove the need for perception.
- Adaptive suction (bellows, foam, multi-cup arrays) and **hybrid suction-plus-finger** end-effectors are widely used in logistics picking [Inference: dominance varies by application].
- The trade-off for adaptivity is lower in-hand **positioning accuracy**, lower stiffness, and force limits set by the compliant structure.
- Validation requires many trials. A success rate measured on 100 picks has a wide confidence interval.

---

### Foundational Concepts

**Underactuation and adaptivity.** A finger with $n$ joints driven by $m<n$ actuators is underactuated. The $n-m$ unactuated degrees of freedom are constrained by passive elements such as springs and hard stops, or by contact. A gripper is **adaptive** when its configuration changes to conform to an object it touches, using only passive mechanics.

**Contact force transmission.** For a finger with joint torques $\tau$, contact forces $f_c$, and contact Jacobian $J_c$ (mapping joint rates to contact-point velocity), static equilibrium requires:

$$\tau=J_c^{T}f_c$$

With an underactuated transmission, $\tau$ is not independent. It comes from one actuator through the transmission, minus spring torques, so the force distribution is a property of the design.

**Friction cone and force closure (refresher).** Under Coulomb friction with coefficient $\mu$, a contact transmits tangential force up to $\mu$ times the normal force. A grasp has *force closure* when its friction-cone-limited contact forces can resist any external wrench. Enveloping grasps achieve closure through many distributed contacts instead of two precise ones.

**Grasp types.**

| Type | Contacts | Strength | Typical adaptive gripper behavior |
| --- | --- | --- | --- |
| Pinch (precision) | Fingertips | Fine acquisition, small items | Fingertips converge; compliance tolerates small offsets |
| Enveloping (power) | Phalanges and palm | Stability, high holding force | Phalanges wrap around the object in sequence |
| Suction | Sealed patch | Single-sided access, no clearance for fingers | Bellows or foam conforms to tilt and roughness |
| Scoop or pinch from surface | Fingertip plus support surface | Thin or flat items on a table | Fingers slide under or against a surface |

**Passive compliance.** The Cartesian stiffness at a contact is, to first order and ignoring configuration-dependent geometric terms, $K_x\approx J^{-T}K_qJ^{-1}$ for a square, non-singular Jacobian $J$ and joint stiffness matrix $K_q$. Low stiffness is what makes contact forces change gently with position error. It also limits positioning accuracy.

---

### The Unstructured Picking Problem

#### Sources of uncertainty

| Source | Effect on grasping |
| --- | --- |
| Perception pose error | Fingers or cups arrive offset from the intended contact |
| Calibration error (camera to robot) | Systematic offset added to every pick |
| Unknown or varied shape | Pre-computed grasps do not exist for the item |
| Clutter and occlusion | Neighbors and walls block finger paths, and partial views reduce pose accuracy |
| Deformable or fragile items | Contact changes shape, and force must stay bounded |
| Surface properties (slippery, porous, perforated, wrapped in film) | Friction and seal quality vary item to item |
| Object motion on contact | Light items shift or topple when touched during approach |
| Mass and center of mass | Unknown load and torsion at the contact |

#### Requirements that follow

- A **wide capture region** relative to the pose error budget.
- **Bounded contact force** and soft contact, to avoid damage and ejecting nearby items.
- **Graceful degradation**: a grasp that is slightly wrong still holds.
- **Model-light operation**: success should not depend on an exact object model.
- **Cycle time** compatible with the throughput target.
- **Durability, cleanability, and material compatibility** for the environment (for example food-contact material requirements).
- **Failure observability**: sensors that tell the controller whether the pick worked.

---

### Adaptive Gripper Families

| Family | Mechanism | Strengths | Limitations | Typical uses |
| --- | --- | --- | --- | --- |
| Linkage-driven underactuated fingers | One actuator drives rigid phalanges through linkages with springs and stops | Robust, repeatable, long life | Force distribution fixed by geometry, mechanical complexity | Industrial adaptive parallel and encompassing grippers |
| Tendon-driven underactuated fingers | One tendon over pulleys with joint springs or flexures | Light, compact, remote actuation | Tendon friction, stretch, and wear | Multi-finger and research hands |
| Differential (whiffletree) coupling | Seesaw or pulley-balancing elements split one input among branches | Equalizes forces among fingers or phalanges | Added mechanism volume | Multi-finger envelope grasping |
| Monolithic compliant-joint fingers | Molded or printed elastomer flexure joints with embedded tendons | Few parts, impact tolerant, low cost | Joint stiffness fixed, material creep and fatigue | Open-source and low-cost hands |
| Structural compliance fingers (Fin Ray type) | Elastic triangular frame with cross-ribs deflects toward the load | Passive wrapping, very simple | Modest force, limited stiffness | Produce, packaged goods, mixed items |
| Soft pneumatic fingers | Pressurized chambers bend an elastomer body | Gentle contact, conforms to delicate items | Lower force and stiffness, air supply, wear | Food, fragile objects |
| Granular or layer jamming | Membrane filled with grains or layers stiffens under vacuum | Universal conforming, holds irregular shapes | Slow cycle, bulky, membrane wear | Irregular rigid objects |
| Adaptive suction | Bellows, foam, or multi-cup arrays seal on a surface | Single-sided access, fast cycle | Needs sealable surface, vacuum flow demand | Boxes, bagged items, bottles |
| Hybrid suction plus fingers | Cups with fingers or a scoop in one tool | Broad item coverage | Heavier, more complex control | Mixed-SKU piece picking |
| Dry adhesion and electroadhesion | Surface adhesion without vacuum | No air supply, thin or flat items | Narrow material and cleanliness range | Niche, emerging [Inference] |

#### Differential and force-equalizing mechanisms

A **seesaw** (single-level whiffletree) splits one input force $F$ between two branches. At equilibrium, $F_a\,l_a=F_b\,l_b$. With equal arms, $F_a=F_b$, so if one branch stops against an object, the other continues to move until it also makes contact, and both end with equal force. A binary tree of seesaws extends this to $2^k$ branches. The mechanical cost is added volume and joints, and the force equality holds only while the mechanism can move freely (friction and travel limits reduce it).

#### Structural compliance (Fin Ray type)

Two flexible outer ribs joined by a series of cross-ribs form a triangular frame. When a load pushes on one side, the frame deflects *toward* the load, so the fingertip wraps around the object. The wrapping is passive and needs no sensing. The contact stiffness, achievable force, and fatigue life depend on material, rib geometry, and rib count, so these are design variables to validate by test.

#### Soft pneumatic fingers

An elastomer body with internal chambers bends when pressurized, and fiber or fabric reinforcement directs the deformation. Bending torque scales with pressure and chamber geometry, and operating pressures and forces are vendor- and design-specific. Soft fingers offer gentle contact and conformity, while holding force is limited and stiffness is low, so heavy or high-acceleration payloads need many contacts or a different family.

#### Granular jamming

A flexible membrane filled with granular material molds around an object at low internal pressure, then stiffens when air is evacuated. The grasp is held by a mix of friction, geometric interlocking around the object, and suction where the membrane seals. Holding strength rises with vacuum level, and evacuation and release add time to the cycle.

#### Adaptive suction

Suction needs a surface patch that the cup lip can seal against. Bellows cups (with several convolutions) accommodate tilt and height variation, and foam pads accommodate rough or slightly porous surfaces at the cost of higher air flow. The theoretical holding force of one cup with effective area $A$ at vacuum $\Delta p$ is:

$$F_{pull}=\Delta p\,A,\qquad F_{shear}\approx\mu\,\Delta p\,A$$

**Example**

A 0.8 kg box is lifted with upward acceleration $5\ \mathrm{m/s^2}$, safety factor 2, using one 30 mm cup ($A=7.07\times10^{-4}\ \mathrm{m^2}$) at $\Delta p=60$ kPa:

- Theoretical pull-off: $F_{pull}=60{,}000\cdot7.07\times10^{-4}\approx42.4$ N.
- Factored load: $2\cdot0.8\cdot(9.81+5)\approx23.7$ N.
- **Cup on the top face** (pull-off direction carries the load): $42.4>23.7$, which passes on paper.
- **Cup on a vertical side face** (shear carries the load, $\mu=0.5$): $F_{shear}\approx21.2<23.7$, which fails. Use two cups, a higher vacuum, or a higher-friction lip.

Real capacity is lower than the theoretical value because of leakage, surface texture, and cup deformation, so confirm with measurements on actual items.

#### Hybrid end-effectors

A hybrid tool combines a suction cup (to acquire items quickly) with fingers, a paddle, or a scoop (to support, stabilize, or capture items that cannot be sealed). Control selects the mode per item. The extra mass and the larger sweep volume complicate collision checking inside bins.

---

### Mechanics of Underactuated Fingers

#### Free motion

Consider a two-phalanx finger driven by one tendon with tension $T$ passing over pulleys of radius $r_1$ and $r_2$ at the joints. Each joint has a linear torsion spring $k_i$, unloaded at $\theta_i=0$. Before any contact (quasi-static, frictionless):

$$r_iT=k_i\theta_i\quad\Rightarrow\quad\frac{\theta_1}{\theta_2}=\frac{r_1\,k_2}{r_2\,k_1}$$

So the **spring and pulley ratios decide which phalanx moves first**, which sets the closing shape (proximal-first closing wraps from the base, distal-first closing curls the tip).

#### Contact and equilibrium

After the finger touches a rigid object, the object blocks joint motion at angles $\theta_1,\theta_2$. Let frictionless contact 1 be on the proximal phalanx at distance $a_1$ from joint 1, and contact 2 on the distal phalanx at distance $a_2$ from joint 2, both normal to their links. The proximal link has length $l_1$. Contact force $f_2$ acts on the distal link, and its moment arm about joint 1 is $a_2+l_1\cos\theta_2$. The joint torque balances are:

$$r_1T=k_1\theta_1+f_1a_1+f_2\,(a_2+l_1\cos\theta_2)$$



$$r_2T=k_2\theta_2+f_2a_2$$

Define $c=\dfrac{a_2+l_1\cos\theta_2}{a_2}$. Solving:

$$f_2=\frac{r_2T-k_2\theta_2}{a_2},\qquad f_1=\frac{(r_1-r_2c)\,T-k_1\theta_1+k_2\theta_2\,c}{a_1}$$

**Design check.** Both contact forces must be non-negative (contacts are unilateral), and ideally $f_1$ should not decrease as tension rises. The slope of $f_1$ with respect to $T$ is $(r_1-r_2c)/a_1$, so a monotonic proximal force requires:

$$r_1\ge r_2\,c$$

Otherwise the distal contact pushes the proximal phalanx away from the object as tension increases, and the finger reconfigures [Inference: in practice the finger changes shape rather than holding the assumed configuration].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 320" width="660" height="320" role="img" font-family="sans-serif" font-size="12">
<title>(svg_diagram) Two-Phalanx Tendon-Driven Underactuated Finger</title>
<text x="330" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">(svg_diagram) Two-Phalanx Tendon-Driven Underactuated Finger</text>
<rect x="30" y="130" width="60" height="70" fill="currentColor" fill-opacity="0.2" stroke="currentColor" stroke-width="2" />
<text x="60" y="168" text-anchor="middle" fill="currentColor">Palm</text>
<rect x="100" y="150" width="160" height="28" rx="6" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="2" />
<rect x="260" y="150" width="130" height="28" rx="6" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="2" />
<circle cx="100" cy="164" r="12" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="260" cy="164" r="8" fill="none" stroke="currentColor" stroke-width="2" />
<polyline points="30,152 100,152 260,156 380,156" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="5,3" />
<circle cx="380" cy="156" r="3" fill="currentColor" />
<line x1="30" y1="152" x2="8" y2="152" stroke="currentColor" stroke-width="2" marker-end="url(#ad-arr)" />
<text x="14" y="142" fill="currentColor">T</text>
<rect x="150" y="60" width="250" height="88" rx="14" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="2" />
<text x="275" y="84" text-anchor="middle" fill="currentColor">Object (rigid, unknown shape)</text>
<line x1="190" y1="104" x2="190" y2="147" stroke="currentColor" stroke-width="2.5" marker-end="url(#ad-arr)" />
<text x="198" y="122" fill="currentColor">f1</text>
<line x1="330" y1="104" x2="330" y2="147" stroke="currentColor" stroke-width="2.5" marker-end="url(#ad-arr)" />
<text x="338" y="122" fill="currentColor">f2</text>
<text x="100" y="196" text-anchor="middle" fill="currentColor">J1</text>
<text x="260" y="196" text-anchor="middle" fill="currentColor">J2</text>
<line x1="100" y1="212" x2="190" y2="212" stroke="currentColor" stroke-width="1.5" marker-start="url(#ad-arr)" marker-end="url(#ad-arr)" />
<text x="145" y="228" text-anchor="middle" fill="currentColor">a1</text>
<line x1="260" y1="242" x2="330" y2="242" stroke="currentColor" stroke-width="1.5" marker-start="url(#ad-arr)" marker-end="url(#ad-arr)" />
<text x="295" y="258" text-anchor="middle" fill="currentColor">a2</text>
<line x1="100" y1="272" x2="260" y2="272" stroke="currentColor" stroke-width="1.5" marker-start="url(#ad-arr)" marker-end="url(#ad-arr)" />
<text x="180" y="288" text-anchor="middle" fill="currentColor">l1</text>
<text x="415" y="80" font-weight="bold" fill="currentColor">Legend</text>
<text x="415" y="100" fill="currentColor">T: tendon tension</text>
<text x="415" y="118" fill="currentColor">r1, r2: pulley radii</text>
<text x="415" y="136" fill="currentColor">k1, k2: joint spring stiffness</text>
<text x="415" y="154" fill="currentColor">f1, f2: contact normal forces</text>
<text x="415" y="172" fill="currentColor">a1, a2: contact distance on link</text>
<text x="415" y="190" fill="currentColor">l1: proximal link length</text>
<text x="350" y="236" fill="currentColor">r1·T = k1·θ1 + f1·a1 + f2·(a2 + l1·cos θ2)</text>
<text x="350" y="256" fill="currentColor">r2·T = k2·θ2 + f2·a2</text>
<text x="350" y="292" font-size="11" fill="currentColor">(schematic, not to scale; frictionless contacts)</text>
</svg>

**Example**

Finger parameters: $l_1=50$ mm, $a_1=a_2=30$ mm, $r_1=20$ mm, $r_2=8$ mm, $k_1=0.20$ N·m/rad, $k_2=0.10$ N·m/rad. The object blocks the joints at $\theta_1=0.5$ rad and $\theta_2=0.6$ rad. Free motion first moves the proximal phalanx faster, since $\theta_1/\theta_2=(20\cdot0.10)/(8\cdot0.20)=1.25$, which is consistent with the proximal link touching first.

- $c=(0.030+0.050\cos0.6)/0.030\approx2.376$, and $r_2c=19.0$ mm, so $r_1\ge r_2c$ holds and the design check passes.
- $f_2=0.2667\,T-2.00$ N, so the distal contact engages at $T=7.5$ N.
- $f_1=1.418+0.0332\,T$ N.
- At $T=20$ N: $f_1\approx2.08$ N and $f_2\approx3.33$ N. The distal contact takes the larger share.
- **Contrast design:** with $r_1=10$ mm, the slope of $f_1$ is $(0.010-0.0190)/0.030\approx-0.300$ N per N of tension, and $f_1<0$ for every $T\ge7.5$ N, so the proximal contact does not carry load.

#### Tendon losses

A tendon bending around a guide with wrap angle $\varphi$ and tendon-guide friction coefficient $\mu_t$ delivers (capstan relation):

$$T_{out}=T_{in}\,e^{-\mu_t\varphi}$$

With $\mu_t=0.15$ and two quarter-turn bends ($\varphi=\pi$), the delivered fraction is $e^{-0.471}\approx0.62$, so the actuator must pull about 1.6 times the tension needed at the finger. Friction also causes hysteresis and complicates force estimation from motor current.

**Example (sizing a three-finger grasp)**

A 0.5 kg item is held with acceleration $5\ \mathrm{m/s^2}$, pad friction $\mu=0.8$, and safety factor 2, using the finger model above on three identical fingers sharing the load.

- Required total normal force: $\sum f_n\ge\dfrac{2\cdot0.5\cdot(9.81+5)}{0.8}\approx18.5$ N, or $6.17$ N per finger.
- Total normal force per finger in the both-contact regime: $f_1+f_2\approx0.2999\,T-0.582$ N.
- Required finger tension: $T\approx22.5$ N, and actuator-side tension $\approx36.1$ N per finger with the tendon losses above.

This assumes symmetric, frictional contact sharing and ignores palm contact and gravity direction, so treat it as a first estimate to be verified by pull tests.

---

### Robustness and Capture Region

#### Pose error budget

Independent error sources combine approximately as a root-sum-square (RSS):

$$\sigma_{tot}=\sqrt{\sigma_{percep}^2+\sigma_{calib}^2+\sigma_{robot}^2}$$

A pick is *captured* along one axis when the error is below the gripper's tolerance $\delta$. For a zero-mean Gaussian error, the single-axis probability is:

$$P_{capture}=\operatorname{erf}\!\left(\frac{\delta}{\sigma_{tot}\sqrt2}\right)$$

For a symmetric parallel-jaw gripper with opening $W$ and object width $w$, the lateral tolerance along the closing axis is $\delta=(W-w)/2$.

**Example**

Perception error 3 mm, calibration error 2 mm, robot repeatability 0.1 mm gives $\sigma_{tot}\approx3.61$ mm per axis. A common design target is $\delta\ge3\sigma_{tot}\approx10.8$ mm.

- Parallel jaws with 40 mm opening on a 30 mm part: $\delta=5$ mm, so $P_{capture}\approx83\%$ along the closing axis.
- An adaptive gripper with effective tolerance $\delta=12$ mm: $P_{capture}\approx99.9\%$.

This is a single-axis, Gaussian approximation. Angular error, approach direction, and clutter reduce real capture rates.

#### Ways adaptive designs widen capture

- **Funnel geometry.** Converging fingers, tapered pads, and large cup lips guide the object or seal toward the center.
- **Sequential wrapping.** Phalanges contact one after another, so early contact does not end the grasp.
- **Passive stiffness choice.** Compliance lets fingers yield instead of pushing the object away from the target.
- **Pre-shape.** Opening only as wide as needed reduces finger sweep volume in clutter, while still covering the pose uncertainty.
- **Palm contact.** A palm or backstop stops the object from being pushed through the hand during closing.

#### Closing dynamics and object disturbance

Light items can be pushed or tipped when fingers close. Common mitigations are a slow final approach, closing from the sides while the support surface holds the item, closing only until first contact is detected, and approach paths that avoid sweeping neighbors.

#### Stability limits of compliant grasps

Compliance lets the grasp equilibrium settle when disturbed, but it also reduces the stiffness against external wrenches. Large payloads, high accelerations, or off-center loads produce grasp deflection and slip. Torsion about a pinch axis is resisted only by the contact patch (limited by torsional friction), so enveloping contacts or additional contacts along the object are preferable for off-center loads.

---

### Sensing and Control

| Sensing | What it measures | Use in unstructured picking |
| --- | --- | --- |
| Motor current or actuator effort | Approximate tendon tension or grip force | Stop closing at a force threshold, detect contact |
| Encoders on active or passive joints | Finger shape and aperture | Detect object size, missed grasps (fully closed with nothing held) |
| Vacuum pressure | Seal quality | Detect attachment, leaks, double picks (pressure level versus expected) |
| Tactile sensors | Contact location, pressure, shear, slip | Slip detection and force regulation [Inference: benefit depends on item and sensor] |
| Force-torque sensor at the wrist | Weight and load shifts | Weight check, slip and drop detection |
| Vision or depth after lift | Held-object pose | Verify grasp, estimate pose in hand for placement |

**Control strategies**

1. **Two-phase closing.** Close quickly to near the object, then slow down before contact so impact forces and object disturbance stay low.
2. **Current-limited squeeze.** Stop or hold at a motor current threshold chosen per item class, accounting for tendon friction hysteresis.
3. **Lift test.** Lift a short distance, check weight and aperture, and retry on a failed check before moving into the transport path.
4. **Vacuum monitoring.** Verify that pressure reaches a threshold within a time window. A slow rise suggests a leaky seal, and an unexpected drop in transit signals loss.
5. **Slip response.** On a detected slip, raise grip force within the allowed limit or set the item down.
6. **Fault handling.** Release safely and log the failure when force, aperture, or seal checks disagree.

---

### Grasp Pipeline for Unstructured Picking

```mermaid
flowchart TD
    A["Scene capture: RGB-D or point cloud"] --> B["Segmentation and detection of objects or surface patches"]
    B --> C["Candidate generation: suction points, pinch poses, enveloping poses"]
    C --> D["Gripper-aware filtering: finger sweep volume, bin walls, approach cone"]
    D --> E["Ranking: success estimate, reachability, cycle time"]
    E --> F["Approach with speed limit and compliance"]
    F --> G["Close or apply vacuum, monitor current, pressure, joint angles"]
    G --> H{"Grasp verified?"}
    H -- Yes --> I["Lift test, transport with force margin, place or release"]
    H -- No --> J["Next candidate or re-perceive; log failure"]
    J --> C
    I --> K["Update statistics and training data"]
```

#### Candidate generation notes

- **Suction candidates** are local surface patches that are flat enough over the cup diameter, with a normal close to the approach direction (within the cup tilt tolerance), away from edges, holes, and seams, and near the center of mass.
- **Finger candidates** are poses where the finger sweep volume is collision-free in the bin, with the object between the fingers and the palm able to reach or touch the object.
- **Learning-based planners** (for example Dex-Net, GG-CNN, and Contact-GraspNet style approaches) predict grasp success from depth data. They are commonly trained for a gripper model, so retrain or recalibrate them for a different adaptive gripper, and treat reported success rates as dependent on the object set.
- **Gripper-aware filtering** is where the adaptive gripper's geometry enters. The sweep volume and the palm clearance should be modeled even if the finger shapes after closing are not.

---

### Selection Guide by Object Class

| Object class | Recommended gripper approach | Notes |
| --- | --- | --- |
| Rigid boxes and cartons | Suction, multi-cup | Check surface sealing and shear loads |
| Polybags and wrapped items | Large bellows or multi-cup suction | Film folds and loose contents cause leaks |
| Bottles and cylinders | Adaptive fingers or soft fingers | Enveloping grasp resists torsion better than a pinch |
| Fragile or soft produce | Soft pneumatic or Fin Ray fingers | Limit force, consider bruising on repeated contact |
| Irregular rigid parts | Underactuated enveloping fingers or jamming | Palm contact improves stability |
| Thin flat items (cards, envelopes) | Suction or scoop and pinch from a surface | Fingers need a surface to slide on |
| Porous or perforated items | High-flow vacuum or fingers | Standard cups may not seal |
| Small items | Small cups, soft fingertips, or fine fingertip pinch | Pose accuracy requirements rise |
| Heavy items | Enveloping fingers with high force or large suction | Check torsion and pad pressure |
| Mixed unknown SKUs | Hybrid suction plus fingers | Mode selection logic needed |

This guide is qualitative, and the right choice depends on item mix, throughput, and environment.

---

### Implementation in Python

The following code implements the two-phalanx finger force model, the transmission design check, a tendon-loss correction, a grip-force sizing helper, the pose-capture probability, and a Wilson confidence interval for success rates. SI units are used. The finger model assumes the object enforces the stated joint angles with frictionless rigid contacts.

```python
import math


def finger_contact_forces(T, r1, r2, k1, k2, th1, th2, l1, a1, a2):
    """Normal forces (N) on the proximal and distal phalanges of a two-phalanx
    tendon-driven finger held at (th1, th2) by a rigid object.
    Joint springs are unloaded at theta = 0. Contacts are frictionless."""
    lever = a2 + l1 * math.cos(th2)             # moment arm of f2 about joint 1
    f2 = max(0.0, (r2 * T - k2 * th2) / a2)     # joint 2 torque balance
    f1 = (r1 * T - k1 * th1 - f2 * lever) / a1  # joint 1 torque balance
    return f1, f2


def tendon_input_tension(t_out, mu_t, wrap_rad):
    """Capstan relation: tension needed at the actuator for t_out at the finger."""
    return t_out * math.exp(mu_t * wrap_rad)


def required_normal_force(mass, accel, mu, safety=2.0, g=9.81):
    """Sum of normal forces over all friction contacts (shear-only estimate)."""
    return safety * mass * (g + accel) / mu


def pose_capture_probability(tol, *sigmas):
    """Single-axis capture probability for zero-mean Gaussian errors (RSS combined)."""
    sigma = math.sqrt(sum(s * s for s in sigmas))
    return math.erf(tol / (sigma * math.sqrt(2.0))), sigma


def wilson_interval(successes, n, z=1.96):
    """Wilson score interval for a success rate."""
    p = successes / n
    denom = 1.0 + z * z / n
    center = (p + z * z / (2.0 * n)) / denom
    half = z * math.sqrt(p * (1.0 - p) / n + z * z / (4.0 * n * n)) / denom
    return center - half, center + half


if __name__ == "__main__":
    base = dict(k1=0.20, k2=0.10, th1=0.5, th2=0.6, l1=0.050, a1=0.030, a2=0.030)
    design_a = dict(r1=0.020, r2=0.008, **base)
    design_b = dict(r1=0.010, r2=0.008, **base)

    for name, d in (("A (r1 = 20 mm)", design_a), ("B (r1 = 10 mm)", design_b)):
        print(f"Design {name}")
        for T in (7.5, 20.0, 40.0):
            f1, f2 = finger_contact_forces(T, **d)
            status = "ok" if f1 >= 0 and f2 >= 0 else "proximal contact lost"
            print(f"  T = {T:5.1f} N  f1 = {f1:6.2f} N  f2 = {f2:5.2f} N  {status}")

    # Sizing for design A: 0.5 kg item, 5 m/s^2, mu = 0.8, three identical fingers
    fn_req = required_normal_force(0.5, 5.0, 0.8)
    per_finger = fn_req / 3.0

    def fn_total(T):
        f1, f2 = finger_contact_forces(T, **design_a)
        return f1 + f2

    t_distal = design_a["k2"] * design_a["th2"] / design_a["r2"]   # distal contact engages
    ta, tb = t_distal + 10.0, t_distal + 20.0                      # both contacts active
    slope = (fn_total(tb) - fn_total(ta)) / (tb - ta)
    t_finger = ta + (per_finger - fn_total(ta)) / slope
    t_actuator = tendon_input_tension(t_finger, 0.15, math.pi)

    print(f"Required total normal force: {fn_req:.2f} N ({per_finger:.2f} N per finger)")
    print(f"Tendon tension at the finger: {t_finger:.2f} N")
    print(f"Actuator-side tension (mu_t = 0.15, 180 deg of bends): {t_actuator:.2f} N")

    p_pj, sigma = pose_capture_probability(0.005, 0.003, 0.002, 0.0001)
    p_ad, _ = pose_capture_probability(0.012, 0.003, 0.002, 0.0001)
    print(f"Pose error sigma: {sigma * 1000:.2f} mm per axis")
    print(f"Parallel jaw (tol +/-5 mm):  {p_pj * 100:.1f}% single-axis capture")
    print(f"Adaptive (tol +/-12 mm):     {p_ad * 100:.1f}% single-axis capture")

    lo, hi = wilson_interval(98, 100)
    print(f"98/100 picks: 95% Wilson interval {lo:.3f} to {hi:.3f}")
```

**Output**

```text
Design A (r1 = 20 mm)
  T =   7.5 N  f1 =   1.67 N  f2 =  0.00 N  ok
  T =  20.0 N  f1 =   2.08 N  f2 =  3.33 N  ok
  T =  40.0 N  f1 =   2.75 N  f2 =  8.67 N  ok
Design B (r1 = 10 mm)
  T =   7.5 N  f1 =  -0.83 N  f2 =  0.00 N  proximal contact lost
  T =  20.0 N  f1 =  -4.59 N  f2 =  3.33 N  proximal contact lost
  T =  40.0 N  f1 = -10.59 N  f2 =  8.67 N  proximal contact lost
Required total normal force: 18.51 N (6.17 N per finger)
Tendon tension at the finger: 22.52 N
Actuator-side tension (mu_t = 0.15, 180 deg of bends): 36.08 N
Pose error sigma: 3.61 mm per axis
Parallel jaw (tol +/-5 mm):  83.4% single-axis capture
Adaptive (tol +/-12 mm):     99.9% single-axis capture
98/100 picks: 95% Wilson interval 0.930 to 0.994
```

Real fingers differ from this model through contact friction, tendon stretch and hysteresis, joint spring nonlinearity, and configuration changes under load. Numerical output may vary slightly with floating-point details, so use the model for design trends and verify with measurements.

---

### Testing and Benchmarking

**Test protocols**

- **Object sets.** Use a standard object set such as the YCB object and model set, plus the application's own items, including the worst cases (slippery, heavy, flexible, perforated).
- **Pose perturbation.** Offset and rotate the target by the expected perception error, and by two to three times that, to map the capture region.
- **Clutter trials.** Test in bins and on tables with realistic density, since neighbors and walls reduce finger access.
- **Payload and dynamics.** Run the real transport trajectory at maximum speed and acceleration with worst-case mass, checking slip and drop.
- **Durability.** Cycle the gripper through tens of thousands of grasps while monitoring seal wear, tendon stretch, spring fatigue, and pad friction.
- **Contamination.** Repeat with oil, dust, moisture, and film debris, since friction and seal quality change.

**Metrics**

| Metric | Definition |
| --- | --- |
| Pick success rate | Successful picks divided by attempts |
| Picks per hour (PPH) | Throughput including retries |
| Mean picks between failures (MPBF) | Average successful picks before a failure requiring intervention |
| Damage rate | Fraction of items damaged |
| Double-pick rate | Picks that acquire more than one item (important for suction) |
| Drop rate in transit | Items lost after a verified grasp |
| In-hand pose error | Difference between estimated and actual pose after grasp, which affects placement |

**Statistical confidence.** A measured success rate has uncertainty that depends on the number of trials. For 98 successes in 100 attempts, the 95% Wilson interval is about 93.0% to 99.4%. If no failures occur in $n$ trials, the 95% upper bound on the failure rate is approximately $3/n$ (the rule of three), so 1000 failure-free trials bound the failure rate near 0.3%. Distinguishing a 99.5% gripper from a 99% gripper therefore takes thousands of trials.

**Standards and safety.** Consult the applicable standards for gripper and robot safety (for example the ISO 10218 series for industrial robots, ISO/TS 15066 for collaborative operation, and ISO 14539 on object handling by grasp-type grippers), and confirm current editions. Assess pinch hazards at fingers and cups, and the behavior on loss of power or air.

---

### Common Pitfalls

- **Assuming adaptivity removes perception needs.** A wider capture region reduces, but does not eliminate, the need for accurate pose estimates.
- **Ignoring force distribution.** Underactuated fingers do not give independent control of each contact. Check pulley ratios, spring stiffnesses, and contact locations with the design check $r_1\ge r_2c$ for the intended object sizes.
- **Neglecting tendon friction.** Losses and hysteresis make motor-current force estimates unreliable, especially after direction changes.
- **Sizing from static weight only.** Acceleration, offset center of mass, and torsion raise the required force.
- **Poor in-hand localization.** Compliant grasps leave the object pose uncertain by centimeters, which hurts precise placement unless it is re-measured.
- **Suction on unsealable surfaces.** Porous, perforated, dusty, or wrinkled surfaces leak, and shear loads on vertical faces demand more cups or pressure.
- **Overlooking finger sweep volume in clutter.** Collision checking must include the open-finger envelope, not only the closed shape.
- **Testing on too few objects or trials.** Small samples hide failure modes and give wide confidence intervals.
- **Using catalog friction values.** Pad friction varies with contamination and wear, so derate and measure.
- **Ignoring wear in compliant materials.** Elastomers creep and fatigue, so stiffness and shape drift over service life [Inference: rates depend on material and duty cycle].

---

### Conclusion

Adaptive grippers make unstructured picking tractable by letting mechanics absorb uncertainty that planning and perception cannot remove. Underactuated and compliant fingers wrap around objects in sequence, soft and structural-compliance fingers deform gently around items, and adaptive suction seals on tilted or rough surfaces. The cost is that contact forces follow from transmission geometry (as the two-phalanx statics show), stiffness is low, and in-hand pose is uncertain. Good designs verify the force distribution against the intended objects, match the capture region to the pose error budget, and pair the hardware with sensing for grasp verification and a planner that knows the gripper's sweep volume. Results should be validated across diverse objects and a large number of trials.

---

**Related Topics**

- Underactuated finger kinematics and adaptive transmission synthesis
- Differential mechanisms and whiffletree design
- Soft pneumatic actuator modeling and fabrication
- Granular and layer jamming grippers
- Vacuum gripper sizing, cup selection, and ejector flow
- Tactile sensing and slip detection
- Grasp planning for bin picking (analytic and learned)
- Grasp quality metrics under pose uncertainty
- Hybrid suction-and-finger end-effector design
- In-hand pose estimation and regrasping for precise placement