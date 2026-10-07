## Handling Deformable and Fragile Objects


### Overview

Rigid-object grasp planning assumes the object keeps its shape under contact, so a grasp can be scored from fixed geometry. **Deformable objects** (rope, cable, cloth, film, sponge, dough, food, tissue) violate this assumption, and **fragile objects** (eggs, glass, ripe produce, wafers, lab consumables) have a very small allowable load before damage. Many real objects are both, such as a ripe peach or a filled pouch. For these objects, the quality of a grasp depends on the contact force, the contact area, the transport dynamics, and the way the object changes shape during handling.

**Key Points**

- A deformable object has a (theoretically) infinite-dimensional state, so grasp success depends on shape *history*, not only initial geometry.
- A fragile object has a **damage bound** (maximum force, pressure, acceleration, or impact energy). A grasp must keep every contact below this bound.
- Every grasp must also stay above a **slip bound**. The feasible grip force is the *window* between the two bounds.
- Handling strategy is a system decision that couples end-effector design, sensing, control, motion planning, and validation.

### Object Taxonomy

| Class | Examples | Dominant difficulty | Typical strategy |
| --- | --- | --- | --- |
| 1D deformable (DLO) | Rope, cable, wire harness, tubing | Underactuated shape, self-occlusion, knots | Multi-point support, tracking, slow dynamics |
| 2D deformable | Cloth, paper, film, foil, bags | Crumpling, edge identification, flexibility | Edge or corner grasp, flattening, gravity-assisted unfolding |
| 3D deformable | Sponge, dough, soft food, soft tissue | Volume change, large strain, contact-dependent shape | Enveloping or compliant grasps, pressure distribution |
| Brittle fragile | Glass, ceramics, wafers, lenses | Fracture from point loads and impact | Distributed or non-contact support, edge-only contact |
| Delicate fragile | Eggs, berries, tomatoes, pastries | Bruising, rupture, cumulative damage | Soft pads, low pressure, jerk-limited motion |
| Compliant-fragile | Filled pouches, medical vials, pipette tips | Content sloshing, shell crush | Support from below, cradle grasps |

### Why the Problem Is Hard

1. **High-dimensional state.** A rigid body has 6 degrees of freedom (DoF), while a deformable body is described by a field of displacements (hundreds to thousands of mesh nodes or particles in practice).
2. **Nonlinear, history-dependent mechanics.** Large strains, viscoelasticity, plasticity (dough, clay), and friction hysteresis make force-displacement behavior path-dependent.
3. **Partial observability.** Cameras see only the surface, self-occlusion hides folds, and internal state (ripeness, fill level, stiffness) is invisible.
4. **Contact uncertainty.** Contact area and pressure distribution change as the object deforms, so a force that is safe at one instant can be damaging at the next.
5. **Item-to-item variability.** Natural objects (fruit, food, textiles) vary in size, stiffness, and surface friction, so a single fixed set of grasp parameters rarely works for every item.

### Mechanical Foundations

#### Stress, Strain, and Stiffness

For small deformations of an isotropic linear-elastic material, stress and strain are related by Young's modulus $E$ and Poisson's ratio $\nu$:

$$\sigma = E\,\varepsilon$$

Contact **pressure** is the central quantity for fragile handling:

$$p = \frac{F_n}{A_c}$$

where $F_n$ is the normal contact force and $A_c$ is the real contact area. Doubling contact area at constant force halves mean pressure, so soft pads and enveloping grasps lower damage risk. Peak pressure matters more than mean pressure for bruising and cracking, so uniform pressure distribution is a design goal.

#### Hertzian Contact (Elastic Estimate)

For a sphere pressed on a flat surface (or an equivalent pair of curved surfaces), the contact radius $a$ and peak pressure $p_0$ are:

$$\frac{1}{E^*} = \frac{1-\nu_1^2}{E_1} + \frac{1-\nu_2^2}{E_2}$$



$$a = \left(\frac{3FR}{4E^*}\right)^{1/3}, \qquad p_0 = \frac{3F}{2\pi a^2}$$

with $1/R = 1/R_1 + 1/R_2$. This model assumes small, elastic, frictionless deformation. For soft pads, large strain, or viscoelastic materials it is only a first-order estimate, so treat results as approximate and validate experimentally.

#### Friction and the Slip Bound

With Coulomb friction, tangential force is limited by $F_t \le \mu F_n$. For an object of mass $m$ held by two opposing contacts and transported with vertical acceleration $a$, the minimum normal force per contact is:

$$F_{n,\min} = \frac{m\,(g + a)}{2\mu}$$

Real systems add a safety factor $S > 1$:

$$F_{n,\min}^{S} = S\,\frac{m\,(g + a)}{2\mu}$$

Elastomer pads do not follow ideal Coulomb friction. Their effective friction depends on contact area, pressure, humidity, and surface contamination, so $\mu$ should be measured for the actual pad-object pair.

#### The Feasible Force Window

The damage bound can be expressed per contact as a maximum force $F_{n,\max}$, either measured empirically or derived from a pressure limit $p_{\max}$ and contact area:

$$F_{n,\max} = p_{\max}\,A_c$$

A grasp is feasible only if:

$$F_{n,\min}^{S} \le F_n \le F_{n,\max}$$

When the interval is empty, no force setting can work. The remedy is to change the **strategy** (higher-friction pads, larger contact area, supporting the object from below, lower transport acceleration) rather than tune force further.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img">
<title>Grasp Force Window (svg_diagram)</title>
<rect x="0" y="0" width="640" height="360" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Grasp Force Window (svg_diagram)</text>
<line x1="80" y1="300" x2="580" y2="300" stroke="#111111" stroke-width="2" />
<line x1="80" y1="300" x2="80" y2="40" stroke="#111111" stroke-width="2" />
<text x="330" y="338" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Transport acceleration a</text>
<text x="22" y="170" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111" transform="rotate(-90 22 170)">Normal grip force F_n</text>
<polygon points="80,260 466,90 80,90" fill="#4caf50" fill-opacity="0.35" />
<line x1="80" y1="90" x2="580" y2="90" stroke="#c62828" stroke-width="3" />
<text x="585" y="94" font-family="sans-serif" font-size="12" fill="#c62828">damage bound</text>
<line x1="80" y1="260" x2="580" y2="40" stroke="#1565c0" stroke-width="3" />
<text x="440" y="188" font-family="sans-serif" font-size="12" fill="#1565c0">slip bound (with safety factor)</text>
<circle cx="466" cy="90" r="5" fill="#111111" />
<text x="466" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">window closes</text>
<text x="180" y="150" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1b5e20">Feasible window</text>
<text x="520" y="250" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">Infeasible:</text>
<text x="520" y="266" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">change strategy</text>
</svg>

### Deformable Object Modeling

Models are used for state estimation, grasp scoring, simulation-based planning, and policy training. Choose the lightest model that captures the behavior you need.

| Model | Idea | Strengths | Limitations |
| --- | --- | --- | --- |
| Mass-spring | Particles connected by springs | Fast, simple, easy to tune | Parameters do not map cleanly to material constants |
| Finite Element Method (FEM) | Continuum discretized into elements | Physically grounded, stress and strain output | Costly, mesh quality matters, contact is hard |
| Position-Based / XPBD | Constraint projection on positions | Stable, real-time, good for cloth and rope | Less physically exact, iteration-count dependent |
| Reduced-order / learned | Neural or low-dimensional dynamics | Fast inference, can fit real data | Needs data, generalization is uncertain |
| Particle / graph-network | Particles or graph nodes with learned interactions | Handles topology changes (dough, liquids) | Data-hungry, sim-to-real gap |

The general semi-discrete equation of motion used by FEM-style models is:

$$M\ddot{\mathbf{x}} + D\dot{\mathbf{x}} + \mathbf{f}_{int}(\mathbf{x}) = \mathbf{f}_{ext}$$

where $M$ is the mass matrix, $D$ is damping, $\mathbf{f}_{int}$ is the internal elastic force, and $\mathbf{f}_{ext}$ includes contact and gravity.

In position-based dynamics, constraints $C(\mathbf{x}) = 0$ are enforced by projection. Extended PBD (XPBD) adds a compliance $\alpha$ so stiffness becomes independent of iteration count:

$$\Delta\lambda = \frac{-C - \tilde{\alpha}\lambda}{\sum_i w_i \lVert \nabla_i C \rVert^2 + \tilde{\alpha}}, \qquad \tilde{\alpha} = \frac{\alpha}{\Delta t^2}$$

**State estimation** for deformable objects typically uses depth or point-cloud sensing, with non-rigid registration (for example, non-rigid ICP or Coherent Point Drift), keypoint or dense-descriptor learning, or particle-based tracking. Occlusion handling and temporal filtering are usually needed for rope and cloth.

**Common simulators** (capabilities vary by version, so check current documentation): SOFA (FEM and soft robotics), MuJoCo (flex bodies), PyBullet (soft bodies), NVIDIA Isaac Sim, Drake (hydroelastic contact), and differentiable physics frameworks built on Taichi.

### End-Effector Selection

The end-effector is the first line of defense. A well-chosen gripper can remove the need for complex control.

#### Soft and Compliant Fingers

- **Fin Ray-style fingers:** The finger structure bends *toward* the applied load, wrapping around the object and distributing pressure. They are widely used in food and produce handling.
- **Pneumatic soft actuators (for example, PneuNet-style):** Inflatable elastomer chambers curl around the object. Force is controlled by air pressure, and the pad is inherently compliant.
- **Silicone and foam pads:** Pad hardness (commonly specified on the Shore A scale), thickness, and surface texture tune both friction and pressure spreading.
- **Underactuated fingers:** Linkages or tendons with passive compliance let the finger self-adapt to the shape with fewer actuators.

#### Granular Jamming Grippers

A membrane filled with granular material conforms to the object when soft and stiffens when vacuum is applied (jamming). It tolerates positioning error and irregular shapes, though the gripping force on the smallest or flattest objects can be limited.

#### Vacuum and Suction

Holding force is approximately:

$$F_{hold} = \Delta P \cdot A_{eff}$$

where $\Delta P$ is the vacuum differential and $A_{eff}$ is the effective sealed area.

- **Bellows cups** conform to curved or uneven surfaces and absorb impact on approach.
- **Foam-sealed grippers** work on porous or irregular items (for example, boxes, produce with texture), relying on high flow rather than deep vacuum.
- **Lower vacuum with larger cups** reduces the local pressure that can leave marks or dents on soft surfaces.
- Vendors generally recommend a safety factor of at least 2 on theoretical holding force, higher for side loads or non-ideal surfaces. Consult supplier data for specific values.

#### Non-Contact and Low-Contact Grippers

| Technology | Principle | Typical use | Notes |
| --- | --- | --- | --- |
| Bernoulli | High-velocity airflow creates a low-pressure region | Wafers, thin sheets, solar cells | Object floats, lateral restraint (stops or edge pins) is usually needed |
| Near-field acoustic levitation | Ultrasonic squeeze film | Very delicate flat or small parts | Limited payload, specialized |
| Electroadhesion | Electrostatic attraction through a dielectric | Films, fabrics, paper, thin sheets | Performance depends on surface properties and humidity |
| Gecko-inspired dry adhesion | van der Waals forces from microstructures | Smooth, flat, delicate surfaces | Release mechanism and contamination sensitivity are key design issues |

#### Special-Purpose Gripping

- **Needle grippers** penetrate fibrous materials (textiles, foam, insulation). They are unsuitable where puncture is unacceptable.
- **Edge-grip end-effectors** for wafers and glass contact only a non-critical rim zone.
- **Scoop, cradle, and tray tools** support from below and avoid pinch force entirely for items like filled pouches or pastries.
- **Passive compliance devices** (remote-center compliance, spring-loaded or series-elastic mounts) limit impact forces when positioning error exists.

### Sensing Strategy

| Sensor | What it provides | Use in fragile and deformable handling |
| --- | --- | --- |
| Fingertip force/torque or load cell | Normal and tangential force | Closed-loop grip force, contact detection |
| Tactile arrays (capacitive, piezoresistive, barometric) | Pressure map | Peak-pressure monitoring, contact area |
| Vision-based tactile (for example, GelSight, DIGIT-class) | High-resolution contact geometry and shear | Slip and shape sensing, texture, incipient slip |
| Multimodal fluid-filled fingertips (for example, BioTac) | Force, vibration, temperature | Slip detection via vibration |
| Motor current / joint torque | Indirect force estimate | Low-cost contact detection, limited accuracy |
| Pressure and flow sensors (vacuum) | Seal quality | Detect leaks, partial seal, drop risk |
| RGB-D / point cloud | Object shape and pose | Grasp point selection, deformation tracking |
| Proprioception (gripper aperture) | Object size and compression | Estimate stiffness: aperture change per unit force |

**Slip detection** relies on (a) the tangential-to-normal force ratio approaching the friction limit, or (b) high-frequency vibration signatures at the fingertip when micro-slip begins. Detecting *incipient* slip (before gross sliding) lets the controller add only the force needed.

**Stiffness probing.** A brief, gentle squeeze that records force versus aperture gives an estimate of the effective stiffness $k_{obj} = \Delta F / \Delta x$. This can adapt the force limit per item (for example, ripe versus unripe fruit).

### Control Strategies

#### Gentle Contact Acquisition

1. Approach at reduced speed in the final centimeters.
2. Close the fingers with velocity limits until a small **contact threshold** force $F_{th}$ is detected.
3. Switch from position control to force control or impedance control.
4. Ramp force to the target with a rate limit, avoiding step commands that overshoot.

#### Impedance and Admittance Control

Impedance control makes the end-effector behave like a programmable spring-damper:

$$F = K\,(x_d - x) + B\,(\dot{x}_d - \dot{x})$$

A low stiffness $K$ makes contact forgiving to positioning error. Admittance control instead measures force and commands motion, which suits position-controlled industrial arms with force sensing.

#### Slip-Reactive Grip Adjustment

A common structure sets the commanded grip force from the measured tangential load, then clamps it to the window:

$$F_n^{cmd} = \mathrm{clip}\!\left(S\,\frac{\lVert F_t \rVert}{\hat{\mu}},\; F_{n,\min}^{S},\; F_{n,\max}\right)$$

with $\hat{\mu}$ an estimate of the friction coefficient. If slip is detected, increase the force by a small step; if no slip is detected for a number of cycles, decay slowly toward the lower bound. If the force reaches $F_{n,\max}$ and slip persists, abort and switch strategy rather than crush the object.

#### Motion Shaping for Transport

Acceleration directly raises the required grip force (see the slip bound). Use:

- **Jerk-limited or S-curve trajectories** to avoid force spikes.
- **Reduced acceleration** for fragile or liquid-filled items (sloshing adds disturbance).
- **Soft landing** on placement: slow the final approach and release when contact force is detected, to avoid impact damage.

### Grasp Planning for Deformable Objects

| Approach | Description | Trade-offs |
| --- | --- | --- |
| Model-based | Simulate the grasp with FEM or PBD and score stress, stability, and deformation | Accurate if the model is calibrated, computationally heavy |
| Heuristic / geometric | Choose edges, corners, or centers of mass using rules | Fast, brittle for new objects |
| Learning-based (supervised, imitation, RL) | Learn grasp points or policies from data or simulation | Flexible, needs data, sim-to-real gap remains |
| Hybrid | Learned proposals filtered by physics checks or force limits | Often the most practical approach |

**Grasp-quality considerations specific to deformable objects**

- **Contact area and pressure spread** are scored alongside classical force-closure criteria.
- **Predicted deformation** at the grasp point should not exceed the object's elastic range.
- **Support under gravity**: choose grasp points that avoid excessive sagging, for example, grasp cloth at two corners or one edge so it hangs in a predictable shape.
- **Pre-grasp manipulation** (pushing, flattening, using the table as support) can create graspable configurations.

#### Class-Specific Tactics

**Cloth and flat flexible materials**

- Detect edges or corners through segmentation or keypoints, then grasp with a pinch or a thin-edge gripper.
- Use gravity-assisted unfolding (lift and let the object hang), dual-arm stretching, or dynamic flinging to flatten.
- Use electroadhesion or suction for thin, smooth sheets; needle grippers for thick fibrous fabric.

**Ropes and cables (deformable linear objects)**

- Track the centerline as a sequence of points; plan grasps at stable points (ends, clamps) and keep a slack-aware motion plan.
- Use multiple support points when moving long cables to prevent whip and snagging.
- Maintain tension within limits to avoid overstretch or connector damage.

**Food and produce**

- Use compliant fingers or soft grippers with food-safe materials, and wash-down compatible designs where hygiene rules require.
- Adapt force to individual item stiffness through probing or vision.
- Handle by the sturdiest axis or feature when known (for example, a stem or a firm region).
- Consider that bruising may only become visible hours later, so check damage after a delay.

**Filled pouches, bags, and containers**

- Support from below with a scoop or tray, or use wide, flat pads to avoid concentrated pressure.
- Limit acceleration to reduce internal sloshing loads.

**Thin brittle parts (wafers, glass, lenses)**

- Use Bernoulli, edge-grip, or soft-pad support, and avoid point contacts.
- Control approach speed and alignment to avoid edge chipping.
- Consider electrostatic discharge and particle generation where cleanliness is a requirement.

**Soft biological tissue and medical devices**

- Use atraumatic grasper geometry (rounded, wide, textured to lower pressure peaks) and enforce conservative force limits.
- Specific tissue limits are application-specific and must come from clinical or experimental data, not generic values.

### Strategy Selection Flow

```mermaid
flowchart TD
    A["Identify object and task"] --> B{"Fragile?"}
    B -- "No" --> C{"Deformable?"}
    B -- "Yes" --> D["Define damage bound: force, pressure, acceleration"]
    D --> C
    C -- "No" --> E["Rigid grasp planning with force limit"]
    C -- "Yes" --> F{"Shape class"}
    F -- "1D rope or cable" --> G["Multi-point support and tracking"]
    F -- "2D cloth or film" --> H["Edge or corner grasp, flatten, adhesive or suction tool"]
    F -- "3D soft body" --> I["Enveloping or compliant grasp, spread pressure"]
    E --> J["Select end-effector"]
    G --> J
    H --> J
    I --> J
    J --> K["Compute force window: slip bound vs damage bound"]
    K --> L{"Window non-empty?"}
    L -- "No" --> M["Change strategy: pads, area, support, lower acceleration"]
    M --> J
    L -- "Yes" --> N["Gentle contact, force or impedance control, slip monitoring"]
    N --> O["Jerk-limited transport and soft placement"]
    O --> P["Validate: damage check and statistics"]
```

### Practical Example: Force Window Check

The following Python snippet computes the force window for several objects and reports whether a pinch grasp is feasible. The per-contact maximum forces are **illustrative placeholder values** and must be replaced with measured damage limits for real items.

```python
from dataclasses import dataclass

G = 9.81  # m/s^2


@dataclass
class ObjectProfile:
    name: str
    mass_kg: float
    mu: float            # measured pad-object friction coefficient
    f_max_n: float       # per-contact damage bound (illustrative values)


def force_window(obj: ObjectProfile, accel: float, contacts: int = 2, safety: float = 1.5):
    """Return (F_min, F_max) normal force per contact."""
    f_min = safety * obj.mass_kg * (G + accel) / (contacts * obj.mu)
    return f_min, obj.f_max_n


objects = [
    ObjectProfile("Egg",        mass_kg=0.058, mu=0.6, f_max_n=10.0),
    ObjectProfile("Strawberry", mass_kg=0.025, mu=0.5, f_max_n=1.5),
    ObjectProfile("Tomato",     mass_kg=0.200, mu=0.3, f_max_n=4.0),
]

for obj in objects:
    f_min, f_max = force_window(obj, accel=2.0)
    margin = f_max - f_min
    status = "FEASIBLE" if margin >= 0 else "INFEASIBLE: change strategy"
    print(f"{obj.name:<11}F_min={f_min:6.3f} N | F_max={f_max:6.3f} N | margin={margin:+7.3f} N | {status}")
```

**Output**



```
Egg        F_min= 0.856 N | F_max=10.000 N | margin= +9.144 N | FEASIBLE
Strawberry F_min= 0.443 N | F_max= 1.500 N | margin= +1.057 N | FEASIBLE
Tomato     F_min= 5.905 N | F_max= 4.000 N | margin= -1.905 N | INFEASIBLE: change strategy
```

In this example the tomato is infeasible even before transport dynamics are reduced. The slip bound alone (about 4.9 N at zero acceleration) exceeds the assumed damage bound, so adjusting force cannot fix it. Practical remedies are a higher-friction pad, a larger contact area (raising $F_{n,\max}$ through $p_{\max}A_c$), or a cradle that carries the weight from below.

#### Slip-Reactive Controller Sketch

```python
def update_grip(f_cmd, slip_detected, quiet_cycles, f_min, f_max,
                step_up=0.2, step_down=0.02, quiet_needed=20):
    """One control-cycle update of the commanded normal force (N)."""
    if slip_detected:
        f_cmd = min(f_cmd + step_up, f_max)
        quiet_cycles = 0
        abort = (f_cmd >= f_max)          # slip persists at the damage bound
    else:
        quiet_cycles += 1
        abort = False
        if quiet_cycles >= quiet_needed:  # relax slowly toward the slip bound
            f_cmd = max(f_cmd - step_down, f_min)
    return f_cmd, quiet_cycles, abort
```

The `abort` flag signals the higher-level planner to re-grasp or switch strategy. Step sizes, thresholds, and cycle counts are tuning parameters that depend on sensor noise, control rate, and object properties.

### Failure Modes and Mitigations

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Crushing or rupture | Force overshoot, stiff pads, high pressure | Compliant pads, force rate limits, lower $F_{n,\max}$ setpoint |
| Slip or drop | Low friction, wet surface, acceleration spike | Higher-friction pads, slip sensing, jerk-limited motion |
| Bruising (delayed) | Cumulative or repeated contact pressure | Pressure-spreading pads, reduced regrasp count, delayed inspection |
| Cloth stuck or wrinkled grasp | Wrong edge detected, self-occlusion | Reorient and flatten, multi-view perception, regrasp policy |
| Rope tangling or snagging | Slack, unmodeled self-contact | Tension control, multi-point support, tracking |
| Vacuum seal loss | Porous or curved surface, undersized cup | Foam or bellows cups, flow-rated vacuum source, seal monitoring |
| Impact damage on placement | Late contact detection, high approach speed | Soft landing, force-triggered release, compliant mount |
| Sensor miscalibration | Drift, temperature, wear of elastomer | Periodic calibration, redundant sensing |

### Validation and Testing

- **Pressure-indicating film** placed between pad and object records peak contact pressure distribution.
- **Instrumented surrogates** (for example, objects with embedded accelerometers or force sensors) measure impact and handling loads without destroying real items.
- **Drop and handling-cycle tests** quantify damage rates under realistic accelerations.
- **Delayed inspection** is important for produce and other items where damage appears after hours.
- **Statistical confidence.** When zero failures are observed in $n$ independent trials, the 95% upper confidence bound on the true failure rate is approximately $3/n$ (the "rule of three"). A claim of very low damage rates therefore requires a large number of trials.
- **Variation coverage.** Test across the range of object sizes, ripeness levels, humidity, and pad wear conditions expected in operation.

### Design Checklist

1. Define the damage bound (force, pressure, acceleration, impact energy) from measurements.
2. Measure friction for the actual pad-object pair, including wet or contaminated conditions if relevant.
3. Choose an end-effector that matches shape class and fragility (compliant, enveloping, vacuum, or non-contact).
4. Confirm that the force window $F_{n,\min}^{S} \le F_{n,\max}$ is non-empty at the worst-case transport acceleration.
5. Specify sensing for contact detection, force, and slip.
6. Implement gentle contact acquisition, rate-limited force ramps, and jerk-limited motion.
7. Define abort and regrasp behavior for persistent slip or force saturation.
8. Validate with realistic variability, delayed damage checks, and enough trials for the target confidence.

**Conclusion**

Handling deformable and fragile objects reduces to keeping every contact inside a feasible window bounded below by the slip requirement and above by the damage limit, while the object's shape changes under load. The most robust solutions combine compliant or non-contact end-effectors, sensing that detects contact and incipient slip, force and impedance control with rate limits, and motion planning that limits acceleration and impact. When the force window collapses, the right response is a change of strategy (support, area, friction, or tooling), not finer force tuning. Physics-based and learned models help planning, but their parameters and damage limits should be grounded in measurements on the actual objects and validated statistically.

**Related Topics**

- Soft robotic gripper design and fabrication (pneumatic, tendon-driven, Fin Ray)
- Tactile sensing and incipient slip detection
- Impedance and admittance control for contact-rich manipulation
- Soft-finger contact models and limit surfaces
- Deformable object state estimation and non-rigid registration
- Cloth, rope, and bag manipulation primitives
- Differentiable and learned simulators for deformable bodies
- Vacuum gripper sizing and flow design
- Food-grade and cleanroom end-effector materials and hygiene design
- Dual-arm and multi-finger enveloping manipulation
- Sim-to-real transfer for deformable manipulation policies