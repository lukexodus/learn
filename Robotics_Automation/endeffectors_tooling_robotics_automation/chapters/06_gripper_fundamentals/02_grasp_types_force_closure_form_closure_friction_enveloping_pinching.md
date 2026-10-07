## Grasp Types (Force Closure, Form Closure, Friction, Enveloping, Pinching)


### Overview

A **grasp** is a configuration of contacts between an end-effector (fingers, jaws, pads, or a palm) and a workpiece that lets the robot constrain and move the part. Grasp analysis answers a practical question: given a set of contact points, contact friction, and available contact forces, can the gripper resist the loads the part will experience (gravity, inertia, and process forces) without the part slipping or escaping?

The terms in this reference describe different aspects of a grasp, and they are not mutually exclusive categories:

- **Form closure**: the part is immobilized by the **geometry** of the contacts alone, regardless of friction.
- **Force closure**: the part is immobilized because the contacts can apply **forces (including friction forces)** that balance any external load, provided the contact forces are large enough.
- **Friction grasp**: holding relies on **Coulomb friction** at the contacts, so capacity scales with the normal force and the friction coefficient.
- **Enveloping (power) grasp**: fingers and palm wrap around the part, using many contacts distributed over the surface.
- **Pinching (precision) grasp**: the part is held by the fingertips or small pads, with few contacts, favoring dexterity and accuracy.

Form closure and force closure describe the **mathematical condition for immobilization**. Friction, enveloping, and pinching describe **how the contacts are produced or arranged**. A real grasp is usually described by several of these terms at once, for example a friction-based pinching grasp that achieves force closure. Friction coefficients, contact stiffness, and achievable contact forces vary with materials, surface condition, and gripper design, so the numerical values here are representative planning values. Confirm them by test on the actual parts and gripper.

**Key Points**

- Form closure needs no friction but needs enough contacts and a suitable part shape. Force closure needs friction (or actuation) and enough contact force.
- Every form-closure grasp is also a force-closure grasp, but the reverse is not true.
- Enveloping and pinching describe contact arrangement and dexterity. They trade holding robustness against manipulation precision.
- Grasp success depends on contact geometry, friction, contact force, and the loads applied, all with a safety factor.

### Contact Models

Grasp analysis begins with a model of what a single contact can transmit.

| Contact model | Transmits | Typical use |
| --- | --- | --- |
| Frictionless point contact | Normal force only (unilateral, push but not pull) | Form-closure analysis, worst case for friction |
| Point contact with friction (PCWF) | Normal force plus tangential friction force within the friction cone | Hard fingertips on rigid parts |
| Soft-finger contact | Normal force, tangential force, and a torsional (spin) moment about the normal | Compliant fingertips with a finite contact patch |
| Rigid-body surface (area) contact | Distributed pressure, can resist moments | Flat pads, large palm contacts |

**Coulomb friction cone**: at a point contact with friction coefficient $\mu$, the tangential force $f_t$ must satisfy:

$$\|f_t\| \le \mu f_n$$

where $f_n \ge 0$ is the normal force. Geometrically the allowable contact force lies inside a cone about the inward surface normal with half-angle:

$$\alpha = \arctan(\mu)$$

**Example**

For rubber-coated fingertips on a dry steel part with $\mu = 0.6$ (hypothetical):

$$\alpha = \arctan(0.6) \approx 31^\circ$$

For a smooth, oily steel-on-steel contact with $\mu = 0.1$:

$$\alpha = \arctan(0.1) \approx 5.7^\circ$$

**Output**

| Case | $\mu$ | Friction cone half-angle |
| --- | --- | --- |
| Rubber on dry steel | 0.6 | approx. 31° |
| Steel on oily steel | 0.1 | approx. 5.7° |

A narrow friction cone means the contact can resist almost no sideways force, so the grasp depends strongly on geometry. This is why oil, coolant, and dust change which grasp types are viable.

**Soft-finger torsional limit**: a compliant contact patch of effective radius $r$ can resist a spin moment about the normal up to roughly:

$$M_z \le \gamma f_n, \qquad \gamma \approx \tfrac{2}{3}\, \mu\, r \ \text{(uniform pressure, circular patch)}$$

[Inference] This is an idealized estimate. The real torsional capacity depends on pressure distribution and material, so verify experimentally.

### Wrenches and the Grasp Map

External loads on a part are represented as a **wrench** $\mathbf{w}$ combining force and torque:

$$\mathbf{w} = \begin{bmatrix} \mathbf{f} \\ \boldsymbol{\tau} \end{bmatrix} \in \mathbb{R}^6 \quad (\text{spatial}), \qquad \mathbf{w} \in \mathbb{R}^3 \quad (\text{planar})$$

A contact at position $\mathbf{r}_i$ (relative to a reference point on the part) exerting force $\mathbf{f}_i$ produces the wrench:

$$\mathbf{w}_i = \begin{bmatrix} \mathbf{f}_i \\ \mathbf{r}_i \times \mathbf{f}_i \end{bmatrix}$$

For $n$ contacts, the **grasp map** $G$ relates the vector of contact forces $\mathbf{f}_c$ to the total wrench applied to the part:

$$\mathbf{w} = G\,\mathbf{f}_c$$

Each column of $G$ corresponds to one contact force component (a normal force, or a friction-cone edge). The set of wrenches the grasp can generate is the cone spanned by these columns, subject to the constraint $f_n \ge 0$ and the friction cone limits.

**Grasp equilibrium** requires the contact wrenches to balance the external wrench $\mathbf{w}_{ext}$:

$$G\,\mathbf{f}_c + \mathbf{w}_{ext} = \mathbf{0}$$

### Form Closure

**Definition**: a grasp achieves form closure when the contacts, treated as **frictionless unilateral constraints**, prevent every possible rigid-body motion of the part, so the part cannot move even infinitesimally, no matter what external load is applied.

**Necessary number of contacts**: to immobilize a rigid body with frictionless point contacts requires at least:

| Space | Degrees of freedom | Minimum contacts | Notes |
| --- | --- | --- | --- |
| Planar | 3 | 4 | For a general polygonal part |
| Spatial | 6 | 7 | For a general 3D part |

In general, form closure needs at least $n + 1$ contacts, where $n$ is the number of degrees of freedom of the part. Exceptions exist for special curved shapes in which fewer contacts can constrain motion. For instance, [Inference] some smooth (curved) planar shapes can theoretically be immobilized by three contacts under certain geometry, but the constraints are second-order and fragile, and they are rarely relied on in practice.

**Algebraic test**: form closure holds when the columns of the grasp matrix $G_n$ built from **normal-force directions only** positively span the wrench space:

$$G_n\,\mathbf{f}_n = -\mathbf{w}_{ext} \ \text{ has a solution } \mathbf{f}_n \ge \mathbf{0} \ \text{ for every } \mathbf{w}_{ext}$$

Equivalently, there exists a strictly positive vector $\mathbf{f}_n > \mathbf{0}$ with $G_n \mathbf{f}_n = \mathbf{0}$ (internal equilibrium) and $G_n$ has full row rank.

**Example (planar)**

A rectangular block is held between two parallel jaws (contacts 1 and 2 on opposite faces) and supported from below by two point contacts on the bottom face (contacts 3 and 4).

- Contacts 1 and 2 constrain translation along the jaw axis in both directions.
- Contacts 3 and 4 constrain upward-facing translation (a downward support only prevents downward motion) and, through their separation, rotation in one direction.

Checking directions, this arrangement does **not** provide form closure because a frictionless grasp cannot prevent upward motion or sliding along the jaw faces. Adding a top contact would constrain upward motion, but the part could still slide along the jaw axis perpendicular direction unless side contacts are added. A proper planar form closure of a rectangle needs contacts arranged so their normals positively span the plane wrenches, which typically means engaging from enough distinct directions (for example a cradle plus a retaining clamp).

**Practical form-closure examples**

- A hook or lip that captures a flange from two sides.
- A V-block cradle with a clamp closing from above.
- Fingers with shaped inserts that fit the part contour (form-fit fingers).
- An expanding mandrel inside a bore with a shoulder stop.

**Properties**

| Property | Comment |
| --- | --- |
| Independent of friction | Holds even with oil, coolant, or polished surfaces |
| Robust to load direction | Resists loads in all directions, within contact strength |
| Requires shape knowledge | Part geometry and pose must be known accurately |
| Sensitive to tolerances | Part variation or pose error can break contact or jam |
| Typically needs custom fingers | Reduces flexibility across part variants |
| Internal (preload) forces | Contacts can push against each other, so the part experiences internal stress |

**Frictionless form closure is a worst-case analysis**: since friction only adds capability, a grasp with form closure remains secure even if friction is lost.

### Force Closure

**Definition**: a grasp achieves force closure when the contacts (with friction) can apply forces, within their friction cones and with nonnegative normal components, that balance **any** external wrench.

$$\forall\, \mathbf{w}_{ext}\ \exists\, \mathbf{f}_c \in FC:\ G\,\mathbf{f}_c = -\mathbf{w}_{ext}$$

where $FC$ is the product of the individual friction cones. Equivalent condition: the grasp map applied to the friction cones **positively spans** the wrench space, and there exists an interior point (a strictly inward internal force with $f_n > 0$ at every contact) that produces zero net wrench.

**Practical test**: linearize each friction cone as a pyramid with $m$ edges. Each contact then contributes $m$ edge vectors to $G$. Force closure holds if the wrench cone generated by these vectors is the entire wrench space (equivalently, the convex hull of the edge wrenches contains the origin in its interior).

**Minimum contacts**: with friction, fewer contacts are needed than for form closure.

| Space | Contact model | Minimum contacts for force closure |
| --- | --- | --- |
| Planar | Frictionless point | 4 |
| Planar | Point with friction | 2 (for suitable geometry) |
| Spatial | Frictionless point | 7 |
| Spatial | Point with friction | 3 |
| Spatial | Soft-finger contact | 2 |

[Inference] These counts apply to suitable part geometries and sufficiently large friction, and specific shapes (for example spheres and other rotation-symmetric parts) can need more contacts because of unconstrained rotational directions.

**Two-contact planar condition**: two opposing fingers achieve planar force closure if the line connecting the two contact points lies inside **both** friction cones. Let the contact normal directions make angles $\theta_1$ and $\theta_2$ with the line joining the contacts:

$$|\theta_1| < \arctan(\mu_1), \qquad |\theta_2| < \arctan(\mu_2)$$

**Example**

A two-finger gripper pinches a part whose contact normals are misaligned with the line connecting the contacts by $\theta_1 = 20^\circ$ and $\theta_2 = 15^\circ$ (hypothetical). With rubber-tipped fingers ($\mu = 0.6$, so $\arctan\mu \approx 31^\circ$):

- $20^\circ < 31^\circ$ and $15^\circ < 31^\circ$, so force closure is achievable.

If the surfaces become oily with $\mu = 0.25$ ($\arctan\mu \approx 14^\circ$):

- $20^\circ > 14^\circ$ and $15^\circ > 14^\circ$, so force closure is lost and the part can squeeze out.

**Output**

| Condition | $\mu$ | Cone half-angle | Misalignment | Force closure |
| --- | --- | --- | --- | --- |
| Dry rubber | 0.6 | approx. 31° | 20°, 15° | Yes |
| Oily | 0.25 | approx. 14° | 20°, 15° | No |

**Force-closure quality**: existence is a binary property. Engineers also want to know how **strong** the grasp is. A common quality measure is the size of the largest wrench ball that the grasp can resist with bounded contact forces:

$$Q = \max \ \epsilon \ \ \text{such that}\ \ \forall\, \|\mathbf{w}\| \le \epsilon\ \exists\, \mathbf{f}_c\in FC,\ \|\mathbf{f}_c\|_\infty \le f_{max}:\ G\mathbf{f}_c = \mathbf{w}$$

The **Ferrari–Canny** metric is this largest-ball radius, and larger $Q$ means more resistance to disturbance in the worst direction. [Inference] Wrench-space scaling between force and torque units affects this metric, so results depend on the chosen characteristic length.

**Relationship to form closure**

$$\text{Form closure} \Rightarrow \text{Force closure}, \qquad \text{Force closure} \not\Rightarrow \text{Form closure}$$

Form closure guarantees force closure because if the frictionless normals already span the wrench space, adding friction only enlarges the set of achievable wrenches. Force closure can require friction, and it can also require active preload.

### Friction Grasps

A **friction grasp** holds the part primarily through frictional resistance produced by normal (clamping) forces. This is the typical mode for parallel-jaw grippers with flat or padded fingers.

**Required clamping force** for a two-finger grasp lifting mass $m$ against gravity with peak acceleration $a$ and safety factor $SF$, with friction coefficient $\mu$ at each contact, and $n_c$ contacts carrying load (two for opposing fingers):

$$n_c\,\mu\,F_c \ge SF \cdot m\,(g + a) \quad\Longrightarrow\quad F_c \ge \frac{SF\, m\,(g + a)}{n_c\,\mu}$$

**Example**

A parallel-jaw gripper lifts a 3.0 kg machined block, $\mu = 0.4$ (hypothetical), $a = 6\ \text{m/s}^2$, $SF = 2$, $n_c = 2$:

$$F_c \ge \frac{2 \times 3.0 \times (9.81 + 6)}{2 \times 0.4} = \frac{94.86}{0.8} \approx 118.6\ \text{N per finger}$$

**Output**

| Quantity | Value |
| --- | --- |
| Part mass | 3.0 kg |
| Friction coefficient | 0.4 |
| Safety factor | 2 |
| Required clamping force per finger | approx. 119 N |

**Torque about the pinch axis**: when the center of gravity is offset from the line joining the contacts, gravity creates a moment that the contact patches must resist. For an offset $e$ between the CoG and the pinch axis:

$$M = m\,g\,e$$

A soft-finger contact patch resists this through its torsional friction capacity $M_z \le \gamma f_n$. If the moment exceeds this, the part rotates (pivots) about the pinch axis even while the linear friction holds. To reduce it, grip closer to the CoG, use wider or multiple contact patches, or add geometric features.

**Example**

The same 3.0 kg block is gripped with the CoG offset $e = 0.04\ \text{m}$ from the pinch axis. The moment is:

$$M = 3.0 \times 9.81 \times 0.04 \approx 1.18\ \text{N·m}$$

With $F_c = 119\ \text{N}$ per finger, and a circular contact patch of radius $r = 8\ \text{mm}$ with $\mu = 0.4$:

$$\gamma \approx \tfrac{2}{3}(0.4)(0.008) = 2.13 \times 10^{-3}\ \text{m}$$



$$M_{z,\max} \approx 2 \times \gamma\, F_c = 2 \times 2.13 \times 10^{-3} \times 119 \approx 0.51\ \text{N·m}$$

Since $0.51\ \text{N·m} < 1.18\ \text{N·m}$, the part would rotate about the pinch axis. The grasp must be moved toward the CoG, use larger contact patches, add form features, or increase force (with attention to part strength).

**Output**

| Quantity | Value |
| --- | --- |
| Gravity moment | approx. 1.18 N·m |
| Torsional capacity (2 patches) | approx. 0.51 N·m |
| Result | Rotates about pinch axis, redesign grasp |

**Factors affecting friction grasps**

| Factor | Effect |
| --- | --- |
| Surface contamination (oil, coolant, dust) | Reduces $\mu$ substantially |
| Finger material | Rubber and urethane raise $\mu$; hardened steel with serrations bites into the surface |
| Serrations or textured pads | Increase effective friction, can mark parts |
| Speed and loading rate | Dynamic friction can be lower than static |
| Temperature | Elastomer friction and stiffness change |
| Contact compliance | Larger patch increases torsional capacity |
| Wear | Pads lose grip as they wear |

**Strengths and limitations**

| Strengths | Limitations |
| --- | --- |
| Handles varied parts with simple fingers | Capacity depends on uncertain $\mu$ |
| No custom shapes needed | Needs clamping force, risk of crushing fragile parts |
| Simple actuation and control | Sensitive to contamination and wear |
| Force can be adjusted to the part | Weak against torque about the pinch axis |

### Enveloping (Power) Grasps

An **enveloping grasp** wraps multiple fingers and often the palm around the part so that many contacts are distributed over its surface. It is the natural strategy for heavy, large, or awkward parts, and for bulk handling of items such as bottles, tools, and cylindrical stock.

**Characteristics**

| Characteristic | Description |
| --- | --- |
| Many contacts | Multiple finger links plus palm contact |
| Distributed load | Contact pressure per patch is lower, safer for fragile surfaces |
| High stability | Large friction capacity and often near-form-closure geometry |
| Lower dexterity | Limited ability to re-orient the part in hand |
| Kinematics | Fingers curl around the object, adapting to shape |
| Shape tolerance | Underactuated and adaptive fingers conform without precise pose knowledge |

**Underactuation and adaptivity**

Many enveloping hands use fewer actuators than joints. A mechanical differential (tendon over pulleys, linkages, or springs) lets the fingers close until they contact the part, then each segment continues to wrap independently. This yields conformal contact with simple control.

For a two-link tendon-driven finger with tendon tension $T$, moment arms $r_1$ and $r_2$ at the two joints, and joint torques:

$$\tau_1 = T\,r_1, \qquad \tau_2 = T\,r_2$$

the contact force distribution depends on joint stiffness, geometry, and when each link contacts the object. [Inference] Fingertip force is generally lower than for a rigid-jaw gripper with the same actuator because tension is shared across links, so consult the manufacturer's data for holding force.

**Load sharing**

If $k$ contacts each have friction coefficient $\mu$ and normal force $f_{n,i}$, the total tangential holding capacity (lifting direction) is:

$$F_{hold} = \mu \sum_{i=1}^{k} f_{n,i}$$

A palm contact can add capacity and stability, and it reduces the required fingertip forces.

**Example**

An enveloping hand grips a 5.0 kg cylindrical drum through six finger-link contacts and one palm contact. Assume each finger-link normal force is 12 N and the palm normal force is 20 N, with $\mu = 0.5$ (hypothetical):

$$\sum f_n = 6 \times 12 + 20 = 92\ \text{N}, \qquad F_{hold} = 0.5 \times 92 = 46\ \text{N}$$

The weight is $5.0 \times 9.81 = 49.05\ \text{N}$, so friction alone is below the load. Geometry supplies additional holding: fingers curling beneath the drum provide a supporting normal component (a partial form-closure effect) that carries most of the weight, and friction adds security. This example shows why enveloping grasps often rely on geometry as much as friction, and why the friction-only estimate should be used as a conservative lower bound.

**Output**

| Quantity | Value |
| --- | --- |
| Sum of normal forces | 92 N |
| Friction holding force | 46 N |
| Weight | approx. 49.05 N |
| Result | Friction alone is insufficient, geometric support carries the balance |

**Strengths and limitations**

| Strengths | Limitations |
| --- | --- |
| High stability and holding capacity | Bulky, needs clearance around the part |
| Tolerant of shape and pose variation | Poor fine positioning and in-hand manipulation |
| Lower contact pressure | Less suited to small or thin parts |
| Often near form closure by geometry | More complex mechanism and often lower fingertip force |

### Pinching (Precision) Grasps

A **pinching grasp** holds the part between fingertips or small pads with few contacts (commonly two or three). It favors **precision, dexterity, and access**, and it is used for small parts, thin parts, fine assembly, and tasks where the fingertips must control part pose.

**Characteristics**

| Characteristic | Description |
| --- | --- |
| Few contacts | Typically 2 (two-finger pinch) or 3 (tripod) |
| Fingertip contact | Small contact patches or points |
| High precision | Direct fingertip control of part position and orientation |
| Lower stability | Small friction capacity, limited torque resistance |
| In-hand manipulation | Enables rolling, sliding, and re-grasping |
| Access | Works in confined spaces where a large hand cannot fit |

**Two-finger pinch**: force closure requires the contact line to lie within both friction cones, as described above, and the grasp resists torque about the pinch axis only through torsional friction (soft-finger contact) or geometry.

**Three-finger pinch (tripod)**: three contacts arranged around the part, in a plane or spatially, can achieve force closure in 3D with friction (see the contact-count table). The triangular arrangement resists forces and torques in more directions, which improves stability relative to a two-finger pinch.

**Force balance for a symmetric tripod**: with three fingers at $120^\circ$ spacing pressing radially with equal force $F$ on a round part, the net radial force is zero, and the tangential friction capacity for lifting is:

$$F_{lift} = 3\,\mu\,F$$

so the required radial force per finger for lifting mass $m$ with safety factor $SF$ is:

$$F \ge \frac{SF\, m\,(g + a)}{3\,\mu}$$

**Example**

A three-finger pinch lifts a 0.4 kg round component, $\mu = 0.5$, $a = 4\ \text{m/s}^2$, $SF = 2.5$ (hypothetical):

$$F \ge \frac{2.5 \times 0.4 \times (9.81 + 4)}{3 \times 0.5} = \frac{13.81}{1.5} \approx 9.2\ \text{N per finger}$$

**Output**

| Quantity | Value |
| --- | --- |
| Part mass | 0.4 kg |
| Safety factor | 2.5 |
| Required radial force per finger | approx. 9.2 N |

**Pinch precision and compliance**

Small contacts create high local pressure. For a fingertip contact of area $A_c$ carrying normal force $F_n$:

$$p_{contact} = \frac{F_n}{A_c}$$

which must stay below the part's allowable surface pressure. Pinching fragile or soft parts needs compliant pads to enlarge $A_c$.

**Strengths and limitations**

| Strengths | Limitations |
| --- | --- |
| High precision and dexterity | Low load capacity |
| Compact, works in tight spaces | High contact pressure |
| Supports in-hand manipulation | Weak against torque and disturbance |
| Fine control of part pose | Highly sensitive to friction and pose error |

### Comparison of Grasp Types

| Attribute | Form closure | Force closure | Friction grasp | Enveloping | Pinching |
| --- | --- | --- | --- | --- | --- |
| Nature | Geometric condition | Force-balance condition | Friction mechanism | Contact arrangement (many contacts) | Contact arrangement (few contacts) |
| Needs friction | No | Usually yes | Yes | Helps, not always required | Yes |
| Typical contacts | At least $n+1$ (frictionless) | 2 to 3 with friction | 2 or more | Many (fingers plus palm) | 2 to 3 |
| Stability | Very high | High, load-dependent | Moderate | High | Low to moderate |
| Dexterity | Low | Varies | Low to moderate | Low | High |
| Shape knowledge | High | Moderate | Low to moderate | Low | Moderate |
| Sensitive to $\mu$ | No | Yes | Very | Moderately | Very |
| Typical use | Dedicated tooling, high-volume parts | General analysis criterion | Parallel-jaw grippers | Heavy or awkward parts, bulk handling | Small parts, fine assembly |

### Grasp Analysis Workflow

```mermaid
flowchart TD
    A[Define part geometry, mass, CoG, surface] --> B[Choose candidate contact points and contact model]
    B --> C[Build grasp map G and friction cones]
    C --> D{Form closure with frictionless normals?}
    D -- Yes --> E[Robust grasp: check contact strength and tolerance]
    D -- No --> F{Force closure with friction cones?}
    F -- No --> G[Change contacts, add contacts, or add geometry]
    G --> B
    F -- Yes --> H[Compute quality metric and required contact forces]
    H --> I[Apply safety factor for dynamics and uncertainty in mu]
    I --> J{Contact pressure, torque, and part strength OK?}
    J -- No --> G
    J -- Yes --> K[Verify by test on real parts and conditions]
    E --> K
```

**Steps**

1. **Define the part**: geometry, mass, center of gravity, tolerances, surface finish, fragility.
2. **Define the load case**: gravity, peak acceleration, process forces, and external torques, each expressed as a wrench about a reference point.
3. **Choose contacts**: select finger placement, considering access, part features, and CoG proximity.
4. **Model contacts**: choose frictionless, friction, or soft-finger models and estimate $\mu$ conservatively.
5. **Test closure**: check form closure first (friction-independent); if not achieved, test force closure with the friction cones.
6. **Compute required forces**: solve for minimum contact forces that balance the design wrench, and apply the safety factor.
7. **Check limits**: contact pressure against part strength, torsional capacity, gripper force capability, and actuator limits.
8. **Verify experimentally**: measure friction on real surfaces, test under worst-case conditions, and iterate.

**Numerical approach (force closure via linear programming)**

For a given wrench $\mathbf{w}$, feasibility of force closure with bounded forces is a linear program when the friction cones are linearized:

$$\text{find } \boldsymbol{\lambda} \ge \mathbf{0}:\quad G_{lin}\,\boldsymbol{\lambda} = -\mathbf{w}, \quad \sum_j \lambda_j \le f_{max}\ \text{(per contact bound)}$$

where each column of $G_{lin}$ is the wrench produced by one friction-cone edge vector. Solving for a set of representative wrenches (or the boundary of the required wrench set) gives the achievable quality and the minimum required normal force.

### Grasp Stability and Real-World Effects

The idealized analysis assumes rigid bodies, exact contact locations, and known friction. Real grasps depart from this.

- **Pose and tolerance error**: contact points shift, changing the wrench directions and possibly leaving the friction cones. Form-closure grasps can jam or lose contact if the part is out of tolerance. Compliance (RCC devices, floating fingers, soft pads) widens the tolerance to pose error.
- **Contact compliance**: elastic contacts share force among contacts and allow force adjustment during closing, while also allowing the part to shift under load.
- **Friction uncertainty**: $\mu$ varies with surface condition, temperature, speed, and wear. Use a conservative lower bound, and test contaminated conditions for the actual environment.
- **Dynamic loading**: acceleration and impact raise the applied wrench. Include peak accelerations in the load case, and consider the shift of the CoG during motion.
- **Slip detection and control**: tactile sensors, motor current monitoring, or vibration sensing can detect incipient slip and increase force to recover. A force-control loop trades response time against squeezing force.
- **Part damage**: crushing, marking, and deformation limit maximum contact force and pressure.
- **Stability of equilibrium**: even when equilibrium exists, small disturbances may push the part away if the grasp is unstable. Form closure and well-conditioned force closure with preload give stable grasps.

### Grasp Selection Guidance

| Situation | Suitable approach |
| --- | --- |
| High-volume identical parts, known pose, oily environment | Form-closure fingers (shaped inserts, cradle plus clamp) |
| Mixed parts, moderate loads, clean surfaces | Friction grasp with padded parallel jaws |
| Heavy, large, or awkward parts | Enveloping grasp, possibly with palm contact |
| Small, thin, or delicate parts, fine positioning | Pinching grasp with compliant pads |
| Need to re-orient the part in hand | Pinching with multi-finger hand |
| Uncertain part pose or shape | Adaptive or underactuated enveloping hand, or compliant fingers |
| Unknown or variable friction | Prefer geometric constraint (form closure or partial), and add sensing |
| Fragile part with a load-bearing need | Enveloping or soft grasp to spread contact pressure |

### Safety and Reliability Considerations

- **Loss of energy**: for pneumatic or electric grippers, define behavior on loss of power. Spring-closed or self-locking mechanisms can maintain a friction or force-closure grasp.
- **Grasp verification**: confirm contact and force before moving (jaw position, motor current, force sensor, or tactile sensing), and monitor continuously.
- **Safety factor on friction**: because $\mu$ is uncertain, apply a larger factor for oily or dusty environments, and for hazardous or overhead loads.
- **Dropped part consequence**: choose the grasp type and safety margin from the consequence of a drop, including retention features or form-closure backups.
- **Pinch and crush hazards**: closing fingers can trap operators' hands, so limit force and speed in collaborative work (ISO/TS 15066).
- **Part protection**: limit contact force to avoid damage, and account for creep of compliant parts under sustained load.

Relevant frameworks include **ISO 10218-1/-2**, **ISO/TS 15066**, and **ISO 12100**. Applicability depends on the machine and region.

### Common Mistakes

- Treating form closure and force closure as equivalent, or assuming friction is always available.
- Using a handbook friction coefficient without testing contaminated or worn surfaces.
- Ignoring torque about the pinch axis when the CoG is offset from the contact line.
- Assuming two point contacts always give force closure, without checking that the contact line lies inside both friction cones.
- Designing a form-closure grasp without tolerance or pose-error allowance, causing jamming.
- Relying on friction alone for an enveloping grasp, then underestimating its actual capacity, or ignoring geometric support.
- Using pinch grasps for heavy loads.
- Applying high clamping force to fragile parts without checking contact pressure.
- Neglecting dynamic loads and peak accelerations in the wrench.
- Ignoring the reduction in grip when finger pads wear.
- Skipping grasp verification sensing and slip monitoring.
- Analyzing only the nominal case and not the worst-case pose, friction, and speed.

**Key Points**

- Form closure is a friction-independent geometric condition that needs at least $n+1$ frictionless contacts for $n$ degrees of freedom; force closure includes friction and needs fewer contacts.
- Form closure implies force closure, but force closure does not imply form closure.
- Friction grasps rely on $\mu$ and clamping force, with required force $F_c \ge SF\,m\,(g+a)/(n_c\,\mu)$, and must be checked for torsion about the pinch axis.
- Enveloping grasps use many distributed contacts for stability and tolerance to shape error, at the cost of dexterity.
- Pinching grasps use few fingertip contacts for precision and dexterity, at the cost of load capacity and stability.
- Analyze grasps with contact models, the grasp map, friction cones, and a quality metric, and always apply a safety factor and verify by test.

### Related Topics

- Grasp synthesis and planning algorithms (contact selection, quality metrics)
- Friction measurement and modeling for gripper contacts
- Underactuated and adaptive finger mechanisms
- Tactile sensing and slip detection
- In-hand manipulation and regrasping
- Compliance devices (remote center compliance, floating fingers) for pose tolerance
- Finger and pad design (materials, serrations, form-fit inserts)
- Gripper force control and safety in collaborative applications