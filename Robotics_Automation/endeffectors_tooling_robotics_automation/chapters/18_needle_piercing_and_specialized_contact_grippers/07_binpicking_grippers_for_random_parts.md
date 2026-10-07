## Bin-Picking Grippers for Random Parts


### Overview

**Bin picking** is the robotic task of removing individual parts from a container in which they lie in unknown, unordered positions and orientations. The gripper is the physical interface that must succeed under uncertainty in part pose, occlusion by neighbouring parts, and tight clearances between the tool and the bin walls.

A bin-picking gripper differs from a fixed-station gripper in that it must:

- Tolerate **pose uncertainty** from the vision system (typically several millimetres and several degrees).
- Fit into **clutter**, with a slim approach envelope that avoids neighbouring parts and bin walls.
- Grasp from **many approach directions**, since parts are seldom presented in a canonical orientation.
- Provide **feedback** (vacuum level, finger position, force) so the controller can confirm a successful pick before transfer.
- Support a **re-grasp or singulation** strategy when the first grasp yields the wrong part pose or more than one part.

**Key Points**

- Gripper selection is driven by part geometry, surface, mass, and the bin's clutter density, not by payload alone.
- Slim geometry, compliance, and sensing matter more here than raw grip force.
- The gripper, the 3D vision system, and the grasp planner must be designed as one system.

### Bin-Picking Cell Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" role="img" aria-label="Bin-picking cell layout (svg_diagram)">
<rect x="0" y="0" width="640" height="340" fill="#ffffff" stroke="#999999" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Bin-Picking Cell Layout (svg_diagram)</text>

<rect x="80" y="40" width="90" height="26" fill="#dddddd" stroke="#333333" />
<text x="125" y="58" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">3D Sensor</text>
<line x1="125" y1="66" x2="70" y2="250" stroke="#888888" stroke-dasharray="4 3" />
<line x1="125" y1="66" x2="230" y2="250" stroke="#888888" stroke-dasharray="4 3" />

<path d="M60 210 L60 300 L250 300 L250 210" fill="none" stroke="#333333" stroke-width="3" />

<rect x="75" y="270" width="40" height="14" fill="#c9d6ea" stroke="#333333" transform="rotate(-20 95 277)" />
<rect x="120" y="278" width="36" height="14" fill="#c9d6ea" stroke="#333333" transform="rotate(35 138 285)" />
<rect x="165" y="268" width="42" height="14" fill="#c9d6ea" stroke="#333333" transform="rotate(-70 186 275)" />
<rect x="100" y="250" width="38" height="14" fill="#c9d6ea" stroke="#333333" transform="rotate(60 119 257)" />
<rect x="150" y="248" width="40" height="14" fill="#f4c7a1" stroke="#333333" transform="rotate(10 170 255)" />
<rect x="200" y="280" width="34" height="14" fill="#c9d6ea" stroke="#333333" transform="rotate(-40 217 287)" />

<rect x="330" y="60" width="30" height="120" fill="#bbbbbb" stroke="#333333" />
<text x="345" y="50" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Robot flange</text>
<rect x="320" y="180" width="50" height="20" fill="#999999" stroke="#333333" />
<text x="345" y="194" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Gripper</text>
<rect x="322" y="200" width="6" height="60" fill="#666666" />
<rect x="362" y="200" width="6" height="60" fill="#666666" />
<text x="440" y="235" font-family="sans-serif" font-size="11" fill="#111111">Slim fingers</text>
<line x1="435" y1="232" x2="372" y2="235" stroke="#333333" />

<text x="400" y="290" font-family="sans-serif" font-size="11" fill="#111111">Orange part: selected pick target</text>
<text x="400" y="306" font-family="sans-serif" font-size="11" fill="#111111">Dashed lines: sensor field of view</text>
</svg>

### Gripper Technology Families

| Gripper type | Best suited for | Strengths | Limitations |
| --- | --- | --- | --- |
| Single vacuum cup (bellows or flat) | Flat or gently curved, non-porous faces | Very slim, fast, low cost, simple | Needs a sealable face, sensitive to oil and dust |
| Multi-cup vacuum array | Larger or irregular parts, boxes, sheet items | Redundant grip, tolerates partial leaks | Larger envelope, harder to fit in clutter |
| Foam-pad vacuum | Rough, porous, or uneven surfaces | Conforms to surface, tolerates leakage | Requires high-flow generator, lower holding pressure |
| Parallel two-finger | Prismatic, cylindrical parts with accessible sides | Precise, positive location, high force | Needs side clearance, limited approach directions |
| Angular or three-finger | Round and irregular parts | Self-centering, robust to pose error | Bulkier, more collision risk in a bin |
| Internal (expanding) grip | Parts with bores or hollow cavities | Approaches from above, small footprint | Requires accessible bore, limited retention torque |
| Magnetic | Ferrous parts (screws, stampings) | Simple, no clearance for fingers | Multiple pick-up risk, residual magnetism, ferrous parts only |
| Needle gripper | Textiles, foam, composites | Non-suction grip on porous material | Leaves small penetrations, unsuitable for hard materials |
| Soft or fin-ray fingers | Fragile or variable parts | Passive adaptation to shape | Lower stiffness, lower positional accuracy |
| Hybrid (vacuum plus fingers) | Mixed-SKU bins | Broad part range without tool change | Complex, heavier, more control logic |

**Key Points**

- Vacuum grippers dominate random bin picking of parts with any flat or sealable face because they need only single-side access.
- Finger grippers dominate when parts are machined metal with oily or porous surfaces, or when the pose after picking must be precisely known.
- Hybrid tools reduce the need for tool changes when the bin holds mixed part families.

### Design Requirements

#### Approach Envelope and Clearance

The gripper must reach the target part without touching bin walls or neighbouring parts. The relevant dimensions are:

- **Finger thickness** $t_f$ and **finger width** $w_f$.
- **Opening stroke** $s_{open}$, which must exceed the part's grasp width plus a pose-error allowance.
- **Insertion clearance** $c$ between the closed tool and the nearest obstacle.

A common rule for parallel fingers is that the open stroke satisfies

$$s_{open} \geq w_{part} + 2\,\epsilon_{pose} + 2\,c_{margin}$$

where $w_{part}$ is the part width across the grasp axis, $\epsilon_{pose}$ is the expected vision position error along that axis, and $c_{margin}$ is a safety margin per side.

Design practices include:

- Use **thin, tapered fingertips** (for example, 1 to 3 mm at the tip) that can wedge between adjacent parts.
- Keep the **wrist and tool body narrow**, with a tapered or conical profile so that tilted approaches do not collide with bin rims.
- Offset the tool so that the **tool centre point (TCP)** is near the tip, which limits the lever effect of pose errors.
- Choose **bin geometry** (open sides, chamfered or sloped walls, low rims) together with the gripper, since bin design has a large effect on reachable grasps.

#### Compliance and Error Tolerance

Vision and calibration errors mean the tool rarely lands exactly on the planned pose. Compliance can be added at three levels:

- **Passive**: spring-loaded vacuum cups, bellows, floating fingers, or a remote-centre-compliance (RCC) wrist.
- **Active**: force-controlled or impedance-controlled approach on the robot.
- **Sensing-based**: closing fingers until contact, or lowering a cup until the vacuum level rises.

Bellows cups tolerate angular misalignment (often in the range of 15° to 30° depending on the cup, vendor-dependent) and are preferred for tilted surfaces.

#### Multi-Pick Prevention

Random parts entangle, nest, or stick together. Countermeasures include:

- Sizing the vacuum cup smaller than the part face so only one part is engaged.
- Using vacuum-pressure and flow signatures to detect a double pick.
- Weighing the payload through the robot's force-torque sensor or a load cell after lift-off.
- Applying a short shake or tilt after lift so loosely held extra parts fall back into the bin.

### Grasp Mechanics

#### Vacuum Holding Force

The theoretical holding force of one cup is

$$F_{vac} = \Delta P \cdot A_{eff}, \qquad A_{eff} = \frac{\pi d^2}{4}$$

where $\Delta P$ is the vacuum differential relative to ambient pressure (in Pa) and $d$ is the effective sealing diameter. For $n$ cups, multiply by $n$, provided all cups seal.

The required force must exceed the inertial and gravitational load with a safety factor $SF$:

$$F_{req} = SF \cdot m\,(g + a)$$

Here $m$ is the part mass, $g$ is gravitational acceleration, and $a$ is the peak acceleration of the motion. Where the part is loaded in shear (a cup gripping a vertical face, or fast horizontal moves), the friction limit governs:

$$\mu \, F_{vac} \geq SF \cdot m \sqrt{g^2 + a_h^2}$$

with $\mu$ the friction coefficient between cup and part, and $a_h$ the horizontal acceleration. Vendors commonly recommend safety factors of roughly 1.5 to 2 for vertical lifting and around 2 to 4 for horizontal or shear-dominated loads, but the exact values depend on the supplier and application [Unverified].

**Example**

A cup with $d = 20\ \text{mm}$ operating at $\Delta P = 60\ \text{kPa}$ lifts a $0.5\ \text{kg}$ part at $a = 5\ \text{m/s}^2$ with $SF = 2$.

$$A_{eff} = \frac{\pi (0.02)^2}{4} \approx 3.14 \times 10^{-4}\ \text{m}^2$$



$$F_{vac} = 60000 \times 3.14 \times 10^{-4} \approx 18.8\ \text{N}$$



$$F_{req} = 2 \times 0.5 \times (9.81 + 5) \approx 14.8\ \text{N}$$

**Output**

$F_{vac} = 18.8\ \text{N} > F_{req} = 14.8\ \text{N}$, so the cup is adequate for vertical lift. Real holding force is lower when the seal is imperfect, when the surface is rough, or when the cup is tilted, so validating with physical tests is standard practice.

#### Friction Grip Force for Fingers

For a two-finger friction grip, the required normal force per finger is

$$F_g \geq \frac{SF \cdot m\,(g + a)}{n_f\,\mu}$$

where $n_f$ is the number of contact surfaces (two for a parallel gripper).

**Example**

For $m = 0.3\ \text{kg}$, $\mu = 0.3$, $a = 10\ \text{m/s}^2$, $SF = 2$, $n_f = 2$:

$$F_g \geq \frac{2 \times 0.3 \times 19.81}{2 \times 0.3} \approx 19.8\ \text{N}$$

**Output**

Each finger must apply at least about $19.8\ \text{N}$. Form-fit fingertips (V-grooves or part-specific jaws) reduce the needed force because the geometry contributes to holding.

#### Force Closure

A finger grasp resists arbitrary external wrenches when it achieves **force closure**. For a contact with friction coefficient $\mu$, the contact force must lie within a friction cone of half-angle

$$\alpha = \arctan(\mu)$$

Grasp planners check that the grasp matrix $G$ (which maps contact forces to object wrenches) has full rank and that the contact normals allow positive combinations spanning the wrench space. For two-finger antipodal grasps, a sufficient condition is that the line connecting the two contacts lies inside both friction cones.

### Perception and Grasp Planning Integration

A bin-picking system chains sensing, planning, and motion. The gripper's geometry enters the planner as a **collision model** and a **set of grasp templates**.

```mermaid
flowchart TD
    A[Capture 3D point cloud] --> B[Segment and detect parts]
    B --> C[Estimate 6D pose per part]
    C --> D[Generate grasp candidates from gripper templates]
    D --> E[Collision check: gripper vs bin and neighbours]
    E --> F{Reachable and collision-free?}
    F -- No --> D
    F -- Yes --> G[Rank by grasp quality score]
    G --> H[Plan motion and execute pick]
    H --> I{Grasp verified? vacuum, finger width, weight}
    I -- No --> J[Retry or select next candidate]
    J --> D
    I -- Yes --> K[Transfer, place or regrasp]
    K --> L{Bin nearly empty or stuck?}
    L -- Yes --> M[Agitate or reposition bin]
    L -- No --> A
    M --> A
```

#### Grasp Candidate Scoring

A typical scoring function combines several normalised terms:

$$S = w_1 S_{quality} + w_2 S_{clearance} + w_3 S_{reach} + w_4 S_{visibility} - w_5 S_{risk}$$

- $S_{quality}$: contact area, seal likelihood, or antipodal quality.
- $S_{clearance}$: distance from the gripper model to point-cloud obstacles.
- $S_{reach}$: robot joint margin and manipulability at the grasp pose.
- $S_{visibility}$: how confidently the pose was estimated (high for un-occluded parts).
- $S_{risk}$: entanglement or neighbour-disturbance risk.

The weights are tuned per application, and there is no universally optimal set [Inference].

#### Example Code: Sizing and Scoring

The following Python sketch illustrates vacuum-cup sizing and a simple clearance-based candidate filter. Behaviour depends on the point-cloud library and coordinate conventions used, so treat it as a template.

```python
import math
import numpy as np

G = 9.81  # m/s^2

def vacuum_cup_check(d_m, delta_p_pa, mass_kg, accel, safety_factor=2.0, n_cups=1):
    """Return (F_available, F_required, ok) for a vertical lift."""
    area = math.pi * d_m**2 / 4.0
    f_avail = delta_p_pa * area * n_cups
    f_req = safety_factor * mass_kg * (G + accel)
    return f_avail, f_req, f_avail >= f_req

def min_clearance(gripper_pts, cloud_kdtree):
    """Smallest distance between gripper collision samples and scene points."""
    dists, _ = cloud_kdtree.query(gripper_pts)
    return float(np.min(dists))

def score_candidate(cand, cloud_kdtree, w=(0.4, 0.3, 0.2, 0.1),
                    clearance_min=0.004, clearance_ref=0.02):
    """Return a score in [0, 1], or None if the candidate is rejected."""
    # cand.gripper_pts: gripper collision samples already transformed to the grasp pose
    c = min_clearance(cand.gripper_pts, cloud_kdtree)
    if c < clearance_min:                       # collision or near-collision
        return None
    s_clear = min(c / clearance_ref, 1.0)
    return (w[0] * cand.quality
            + w[1] * s_clear
            + w[2] * cand.reach_margin
            + w[3] * cand.pose_confidence)

def select_grasp(candidates, cloud_kdtree):
    scored = [(score_candidate(c, cloud_kdtree), c) for c in candidates]
    scored = [(s, c) for s, c in scored if s is not None]
    return max(scored, key=lambda t: t[0])[1] if scored else None

# Example usage
f_avail, f_req, ok = vacuum_cup_check(d_m=0.020, delta_p_pa=60_000,
                                      mass_kg=0.5, accel=5.0)
print(f"Available {f_avail:.1f} N, required {f_req:.1f} N, OK={ok}")
```

**Output**

```plaintext
Available 18.8 N, required 14.8 N, OK=True
```

### Grasp Verification and Sensing

Reliable bin picking depends on detecting failed or partial grasps immediately after closing:

- **Vacuum pressure sensing**: a pressure rise (loss of vacuum) after contact indicates a missed seal, while a stable low pressure indicates a good grasp.
- **Flow sensing**: differentiates a leaking cup from a sealed one when parts are porous.
- **Finger position feedback**: a final finger gap equal to the fully closed value means the gripper missed the part, while a gap near the expected part width confirms a grasp.
- **Force and weight check**: comparing measured payload with the expected mass detects a missed part or a double pick.
- **Post-lift vision check**: a second camera or the same sensor confirms the held part's pose before placement.

### Performance Metrics

**Pick success rate** is a compound probability:

$$P_{success} = P_{detect} \cdot P_{plan} \cdot P_{grasp} \cdot P_{transfer}$$

For example, values of $0.98$, $0.97$, $0.95$, and $0.99$ give $P_{success} \approx 0.894$. Small losses at each stage compound quickly.

**Cycle time** is the sum of the stage durations:

$$t_{cycle} = t_{percept} + t_{plan} + t_{approach} + t_{grasp} + t_{transfer} + t_{release} + t_{return}$$

and throughput in picks per minute is

$$R = \frac{60}{t_{cycle}}$$

Perception and planning for the next pick are often overlapped with the current pick's transfer, which reduces the effective $t_{cycle}$. The effective rate including failures is $R \cdot P_{success}$.

Published integrator claims of pick rates and success rates are typically vendor-reported and depend heavily on the part and bin, so independent validation on the target part is advisable [Unverified].

### Common Failure Modes and Remedies

| Failure mode | Typical cause | Remedy |
| --- | --- | --- |
| Cup does not seal | Tilted or rough surface, oil, dust | Bellows or foam cups, larger cups, approach along the surface normal |
| Part drops in transfer | Insufficient safety factor, shear load | Higher vacuum, more cups, lower acceleration, form-fit fingers |
| Finger collision with neighbours | Fat fingertips, wide opening | Thinner tips, smaller opening stroke, planner clearance margin |
| Double pick | Nested or magnetised parts | Smaller contact patch, weight check, shake-off routine |
| Bin wall collision | Steep approach, wide tool body | Tapered tool, sloped bin walls, restricted approach cone |
| Vision pose error causes miss | Reflective or dark parts, occlusion | Compliance, contact-based closing, better lighting or sensor |
| Parts wedged in corners | Unreachable grasps near walls | Bin agitation, sloped-bottom bins, shaking or tilting |
| Wear of fingertips or cups | High cycle counts, abrasive parts | Replaceable pads, scheduled maintenance |

### Selection Workflow

1. **Characterise the part**: mass, dimensions, material, surface finish, porosity, magnetic properties, fragility, and presence of accessible flats or bores.
2. **Characterise the bin**: size, wall height, material, expected fill level, and part clutter density.
3. **Choose candidate technologies** from the gripper families (vacuum, fingers, magnetic, hybrid) that fit the surface and geometry.
4. **Size the tool**: compute holding force with safety factors, and verify the tool envelope against bin and part clearances.
5. **Prototype and test**: run trials with actual random-loaded bins and record success rate, failure categories, and cycle time.
6. **Integrate sensing**: add vacuum, position, or weight verification before committing to transfer.
7. **Iterate**: refine fingertip geometry, cup type, and planner parameters according to the measured failure modes.

**Conclusion**

Effective bin-picking grippers are compact, compliant, and instrumented. Grasp mechanics such as vacuum force and friction-limited grip set the minimum strength, but clearance, pose-error tolerance, and grasp verification usually determine real-world reliability. The best results come from designing the gripper, the vision system, the grasp planner, and the bin together and validating them on representative random loads.

**Related Topics**

- Vacuum generator selection (ejectors versus blowers) and flow sizing
- Foam and bellows cup materials and wear characteristics
- 6D pose estimation for bin picking (point-pair features, deep learning)
- Grasp quality metrics and learned grasp planners (analytic versus data-driven)
- Collision-aware motion planning in cluttered bins
- Singulation and regrasping strategies
- Tool changers and multi-mode grippers for mixed-SKU picking
- Force-torque sensing and payload verification
- Bin design and agitation mechanisms
- Electroadhesion and granular-jamming grippers for irregular parts