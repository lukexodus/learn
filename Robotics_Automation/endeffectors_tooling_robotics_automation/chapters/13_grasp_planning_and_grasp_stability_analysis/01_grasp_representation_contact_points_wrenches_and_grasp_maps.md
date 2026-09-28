## Grasp Representation: Contact Points, Wrenches, and Grasp Maps

### Overview

Grasp representation formalizes the mechanical relationship between a gripper's contacts on an object and the forces/torques that can be transmitted through those contacts to resist external disturbances. This mathematical foundation—built on contact point models, contact wrenches, and the grasp map—underlies grasp stability analysis, grasp quality metrics, and grasp planning algorithms throughout robotic manipulation.

### Contact Point Models

A grasp is fundamentally described as a set of discrete contact points between the gripper (fingers, palm) and the object surface. Each contact point is characterized by a contact model that determines which forces and moments it can transmit.

#### Point Contact Without Friction (PCWF)

The simplest model: the contact can only transmit a force along the surface normal direction at the contact point, with zero tangential (frictional) force and zero moment.

**Key Points:**

- Force is constrained to a single direction (the inward surface normal): $f = f_n \hat{n}$, with $f_n \geq 0$ (contacts can only push, not pull)
- Provides only 1 degree of freedom of force transmission per contact
- Represents idealized frictionless contact; rarely realistic but useful as a conservative lower bound in analysis

#### Point Contact with Friction (PCWF, also "Hard Finger")

Adds tangential (frictional) force capability bounded by the Coulomb friction cone, but still transmits no moment about the contact normal.

**Key Points:**

- Transmissible force lies anywhere within a friction cone: $\sqrt{f_x^2 + f_y^2} \leq \mu f_n$, where $\mu$ is the coefficient of static friction
- Provides 3 degrees of freedom of force transmission (3D force vector within the cone) but zero moment transmission
- The most commonly used contact model in grasp analysis due to its reasonable realism and tractable mathematical formulation

#### Soft Finger Contact

Extends the hard-finger model by adding the ability to transmit a limited torsional moment about the contact normal, approximating a finite-area soft contact patch (as opposed to an idealized point).

**Key Points:**

- Adds a torsional friction limit: $|\tau_n| \leq \mu_t f_n$, where $\mu_t$ is a torsional friction coefficient distinct from the linear friction coefficient $\mu$
- Provides 4 degrees of freedom of force/moment transmission (3D force plus normal-axis torque)
- More realistic for compliant fingertip materials (silicone pads, tactile sensor gel skins) that have finite contact area rather than a true point contact

#### Full/Rigid Contact

Transmits arbitrary force and moment (6 DOF), representing a rigidly fixed/bolted connection rather than a frictional contact—rarely used for fingertip-object contacts but occasionally relevant for palm or fixture-style contacts.

### Contact Wrench Representation

A **wrench** is the combined force-and-moment vector describing mechanical loading at a point, generalizing the familiar "force" concept to include rotational effects.

$$w = \begin{bmatrix} f \\ \tau \end{bmatrix} \in \mathbb{R}^6$$

where $f \in \mathbb{R}^3$ is the linear force component and $\tau \in \mathbb{R}^3$ is the moment (torque) component, both typically expressed about a common reference frame (often the object's center of mass).

**Key Points:**

- Each contact point generates a wrench at the object's reference frame by combining the locally transmissible contact force with the moment arm from the contact location to the reference point: $\tau = r \times f$, where $r$ is the position vector from the reference frame to the contact point
- The **wrench space** for a single contact is the set of all wrenches achievable given that contact's force model (PCWF, soft finger, etc.) and friction limits—geometrically, a cone (for frictional point contacts) or a more complex convex region (for soft-finger contacts including torsion)
- Multiple simultaneous contacts combine additively: the total wrench available to resist disturbance is the Minkowski sum of the individual per-contact wrench cones

### The Grasp Map

The **grasp map** $G$ is the linear operator that maps the vector of individual contact forces (in each contact's local frame) to the resultant wrench applied to the object (in the object's reference frame).

$$w_{object} = G \, f_c$$

where $f_c \in \mathbb{R}^{k}$ stacks the contact-frame force/moment components across all $n$ contacts (with $k$ depending on the contact model—3 per contact for hard-finger, 4 for soft-finger), and $G \in \mathbb{R}^{6 \times k}$ is the grasp map assembled from each contact's position and orientation relative to the object frame.

**Key Points:**

- Each contact contributes a block-column to $G$ built from the contact's rotation matrix (aligning contact-local force axes to the object frame) and the skew-symmetric cross-product matrix of its position vector, encoding how a local contact force translates to force+moment at the object's reference point
- For a single hard-finger contact at position $r_i$ with contact-local force $f_i$ (in the world/object frame after rotation), the corresponding wrench contribution is:

$$w_i = \begin{bmatrix} f_i \\ r_i \times f_i \end{bmatrix}$$

and the full grasp map stacks these contributions column-wise across all contacts.

```mermaid
flowchart TD
    A[Contact 1 - Local Force f1] --> D[Grasp Map G]
    B[Contact 2 - Local Force f2] --> D
    C[Contact N - Local Force fN] --> D
    D --> E[Resultant Object Wrench w = G * fc]
    F[Contact Positions r_i] --> D
    G[Contact Frame Orientations] --> D
```

### Grasp Wrench Space and Force Closure

The **grasp wrench space** (GWS) is the set of all wrenches achievable by the grasp, constructed as the union/combination of the individual per-contact wrench cones mapped through $G$, typically intersected with friction-cone constraints and normal-force sign constraints (contacts can only push).

**Key Points:**

- A grasp is said to achieve **force closure** if the grasp wrench space spans all of $\mathbb{R}^6$—meaning the grasp can resist an arbitrary external disturbance wrench in any direction, given sufficient (but not unbounded) contact force magnitudes
- A necessary condition for force closure with point contacts is a minimum of 4 contacts (for hard-finger, frictional point contacts) due to the dimensionality of the wrench space and the one-sided (pushing-only) nature of normal forces; fewer contacts cannot span all 6 wrench dimensions with one-sided force constraints [Inference: exact minimum contact counts depend on the specific contact model and any additional geometric assumptions, and this figure is the commonly cited baseline for point-contact-with-friction models specifically]
- **Form closure**, a related but stricter concept, requires that the grasp geometrically constrains the object against any motion using contact geometry alone, without relying on friction—typically requiring more contacts than force closure since it cannot exploit the friction cone's force-direction flexibility

### Common Grasp Quality Metrics Built on This Representation

**Key Points:**

- **Largest-ball metric (Ferrari-Canny)**: quantifies grasp quality as the radius of the largest ball, centered at the origin of wrench space, that fits entirely within the grasp wrench space—larger radius indicates the grasp can resist larger disturbances uniformly in all directions before losing force closure
- **Volume metric**: uses the volume of the grasp wrench space (or its convex hull) as a quality indicator, favoring grasps whose wrench-resistance capability is both large and well-distributed across directions
- **Task-oriented metrics**: rather than treating all disturbance directions as equally important, task-specific metrics weight the grasp wrench space evaluation toward the particular disturbance directions expected for a given manipulation task (e.g., emphasizing resistance to gravity-aligned disturbances for a pick-and-place task)

### Example: Two-Finger Parallel Grasp Analysis

**Example:**

Consider a parallel-jaw gripper grasping a cylindrical object at two diametrically opposed points, each modeled as a hard-finger (frictional point) contact with friction coefficient $\mu = 0.5$.

- Each contact's local wrench cone spans a 3D force cone (2D lateral + 1D normal, no moment) constrained by $\sqrt{f_x^2+f_y^2} \leq 0.5 f_n$
- The grasp map $G$ combines both contacts' position vectors (diametrically opposite, so $r_1 = -r_2$) and orientations (normals pointing toward each other)
- This configuration achieves force closure against forces along the grasp axis and moments about axes perpendicular to it, but is notably vulnerable to torques *about* the grasp axis (twisting the object between the jaws), since neither hard-finger contact transmits a normal-axis moment — illustrating why soft-finger contact models (adding torsional friction) are often necessary to correctly analyze real parallel-jaw grasps with compliant fingertip pads

### Practical Considerations in Applying the Representation

- **Model selection tradeoff**: hard-finger models are simpler and more conservative (underestimate true grasp capability when fingertips are actually compliant/soft), while soft-finger models better reflect real silicone/elastomer fingertip behavior but require an additional, often harder-to-measure, torsional friction coefficient
- **Friction coefficient uncertainty**: $\mu$ is rarely known precisely for a given gripper-object material pair in practice; grasp planning algorithms often incorporate a safety margin or explicitly optimize for robustness to friction coefficient uncertainty rather than assuming a fixed known value
- **Contact position/normal estimation**: applying this framework in practice for planning (rather than post-hoc analysis) requires accurate estimation of where contacts will occur and their surface normal directions, typically derived from object CAD models or vision-based surface reconstruction, introducing an additional source of model uncertainty into the resulting grasp quality assessment

### Conclusion

The contact point, wrench, and grasp map formalism provides the mathematical foundation connecting individual finger contacts to the object-level forces and moments a grasp can resist, enabling rigorous force closure analysis and grasp quality metrics. Contact model selection (point-without-friction, hard-finger, soft-finger, or full rigid) determines the fidelity versus complexity tradeoff, while the grasp map's linear structure enables efficient computational evaluation of grasp wrench space properties central to both grasp planning and post-hoc stability verification.

**Related Topics:**

- Force closure and form closure conditions
- Ferrari-Canny and other grasp quality metrics
- Friction cone modeling and coefficient estimation
- Grasp synthesis algorithms and sampling-based grasp planning
- Multi-finger grasp force optimization
- Soft-finger contact modeling for compliant fingertip pads
- Task-oriented grasp quality evaluation