## Grasp Analysis and Grasp Quality Metrics


### Overview

Grasp analysis is the study of whether and how well a given contact configuration between a robotic end-effector and an object can resist external disturbances (gravity, inertial forces during motion, task-imposed forces) while maintaining a stable hold. Grasp quality metrics are quantitative scores derived from contact geometry, friction properties, and force/torque capability that allow candidate grasps — whether generated analytically or by a learned model — to be ranked and filtered before execution. These metrics form the evaluation backbone for both classical model-based grasp planners and modern data-driven grasp synthesis pipelines.

### Foundational Concepts

**Key Points**

- A grasp is formally defined by a set of contact points on an object's surface, each contact point's location, surface normal, and an associated friction model.
- Grasp analysis asks two related but distinct questions: (1) **form closure** — can the grasp resist arbitrary external wrenches using contact geometry alone, without relying on friction? and (2) **force closure** — can the grasp resist arbitrary external wrenches given the contacts' frictional properties?
- A **wrench** is the combined force-torque vector $w = (f_x, f_y, f_z, \tau_x, \tau_y, \tau_z) \in \mathbb{R}^6$ (for 3D grasping) that a set of contact forces can generate on the object.

**Contact Models**

Each contact point contributes a constrained set of forces to the overall grasp wrench, depending on the assumed contact type:

| Contact Model | Force DOF | Torque DOF | Typical Use |
| --- | --- | --- | --- |
| Point contact without friction (PCWF) | 1 (normal only) | 0 | Conservative lower-bound analysis |
| Point contact with friction (PCWF) | 3 (friction cone) | 0 | Standard for fingertip grasping |
| Soft finger contact | 3 | 1 (torsional) | Compliant fingertips, soft grippers |

The **Coulomb friction cone** at a point contact constrains the tangential force $f_t$ relative to the normal force $f_n$ by the friction coefficient $\mu$:

$$\|f_t\| \leq \mu f_n$$

This cone is commonly discretized into a polyhedral approximation with $k$ facets for tractable computation in optimization-based grasp analysis, trading some accuracy for computational efficiency.

### Grasp Wrench Space and the Grasp Matrix

Each contact's admissible force set (its friction cone) is mapped into the object's wrench space via the **grasp matrix** $G$, which encodes each contact's position and orientation relative to the object's center of mass:

$$w = G \, f_c$$

where $f_c$ is the stacked vector of contact forces across all contact points, and $G \in \mathbb{R}^{6 \times 3n}$ for $n$ point contacts with friction in 3D.

The **Grasp Wrench Space (GWS)** is the set of all wrenches achievable by combining unit contact forces within their respective friction cones. A grasp achieves **force closure** if and only if the origin of wrench space lies strictly inside the convex hull of the GWS — meaning the grasp can generate a wrench in any direction, resisting any disturbance, given sufficient force magnitude at the contacts.

```mermaid
flowchart TD
    A[Candidate Contact Points on Object Surface] --> B[Assign Friction Cone per Contact]
    B --> C[Construct Grasp Matrix G]
    C --> D[Compute Grasp Wrench Space - GWS]
    D --> E{Origin Inside Convex Hull of GWS?}
    E -->|Yes| F[Force Closure Achieved]
    E -->|No| G[Grasp Cannot Resist Arbitrary Disturbance]
    F --> H[Compute Quality Metrics on GWS]
    H --> I[Rank / Filter Candidate Grasps]
```

### Grasp Quality Metrics

**Key Points**

- Quality metrics quantify *how well* a force-closure grasp performs, not merely whether force closure is achieved, since many grasps satisfy force closure with widely varying robustness margins.
- Metrics generally fall into two families: those based on the geometry of the Grasp Wrench Space, and those based on task-specific wrench resistance requirements.

**1. Largest-Minimum-Resisted-Wrench (Ferrari-Canny Metric)**

The most widely used metric, introduced by Ferrari and Canny, measures the radius of the largest ball centered at the origin that fits entirely inside the convex hull of the GWS:

$$Q_{FC} = \min_{\|w\|=1} \max_{f_c \in \mathcal{F}} \left( w \cdot G f_c \right)$$

Practically, $Q_{FC}$ represents the magnitude of the smallest-magnitude worst-case disturbance wrench the grasp can just barely resist in its weakest direction. A larger $Q_{FC}$ indicates a more robust grasp — able to resist larger disturbances uniformly across all wrench directions.

[Inference] Because $Q_{FC}$ is computed as a minimum over all wrench directions, it is a conservative, worst-case metric and does not reflect that many real manipulation tasks only require resisting disturbances in a specific subset of directions (e.g., gravity-aligned forces), which motivates task-oriented metrics below.

**2. Volume of the Grasp Wrench Space**

An alternative metric computes the volume of the convex hull of the GWS:

$$Q_{V} = \text{Volume}(\text{conv}(\text{GWS}))$$

This rewards grasps that can generate a wide diversity of wrenches, but [Inference] can be misleading as a standalone metric since a GWS can have large volume while still being very thin (and thus weak) in a particular critical direction — a property the Ferrari-Canny metric specifically guards against.

**3. Task-Oriented Wrench Resistance**

Rather than requiring uniform resistance in all directions, task-oriented metrics evaluate whether the grasp can resist a specific, application-relevant set of expected disturbance wrenches $\mathcal{T}$ (e.g., gravity load plus expected acceleration during a pick-and-place motion):

$$Q_{task} = \min_{w \in \mathcal{T}} \left( \text{margin of } w \text{ within GWS} \right)$$

This is generally preferred in applied robotics settings where the disturbance distribution is known or can be estimated (e.g., a bin-picking robot moving objects at bounded acceleration), since it avoids over-penalizing grasps that are directionally specialized but well-suited to the actual task.

**4. Geometric and Heuristic Metrics**

Used particularly in learned grasp synthesis pipelines where full GWS computation is computationally expensive to evaluate at scale (e.g., ranking thousands of candidate grasps per second):

- **Antipodal grasp quality:** Measures alignment between the approach vector of two opposing contact points and the surface normals at those points; a purely antipodal (directly opposing, normal-aligned) grasp approximates a strong force-closure configuration for parallel-jaw grippers without requiring full friction-cone analysis.
- **Contact patch area / compliance-weighted quality:** For soft or compliant grippers, larger contact patch area generally correlates with higher effective friction capacity and grasp stability, used as a lightweight proxy metric.
- **Grasp stability under simulated perturbation:** In simulation-based grasp evaluation (e.g., within physics engines used for learned grasp synthesis datasets), a candidate grasp is scored by applying randomized perturbation forces/torques and measuring whether the object remains held, effectively a Monte Carlo approximation of the analytical metrics above.

### Practical Grasp Analysis Pipeline

1. **Candidate grasp generation:** Sample candidate contact configurations from object geometry (analytically, e.g., via antipodal point sampling on a mesh) or from a learned grasp proposal network operating on point cloud/depth input.
2. **Contact and friction modeling:** Estimate or assume friction coefficients per contact (often a fixed conservative estimate, e.g., $\mu = 0.5$, when material-specific friction data is unavailable).
3. **Grasp matrix construction:** Build $G$ from contact positions/normals relative to the object's estimated center of mass.
4. **Quality metric computation:** Compute one or more of the metrics above per candidate grasp.
5. **Filtering and ranking:** Discard candidates failing force closure; rank remaining candidates by quality score, optionally combined with kinematic reachability and collision-feasibility checks for the specific manipulator.
6. **Execution with margin:** Select the highest-ranked feasible grasp, typically retaining a safety margin below the maximum quality score to account for perception noise in the estimated object pose and contact locations.

**Example: Comparing Two Parallel-Jaw Grasps**

| Grasp Candidate | Contact Alignment | $\mu$ (assumed) | $Q_{FC}$ (normalized) | Force Closure? |
| --- | --- | --- | --- | --- |
| A: Antipodal, mid-object | Well-aligned normals | 0.5 | 0.42 | Yes |
| B: Off-center, near edge | Poorly aligned normals | 0.5 | 0.08 | Yes (marginal) |

Both candidates achieve force closure, but Candidate A would be strongly preferred under a Ferrari-Canny-based ranking due to its substantially larger resistance margin, illustrating why force closure alone is an insufficient filter — [Inference] a marginal force-closure grasp like Candidate B is far more susceptible to failure under real-world perception error or unmodeled disturbance than the raw force-closure boolean result would suggest.

### Limitations and Practical Caveats

- **Friction coefficient uncertainty:** Real friction coefficients vary with surface contamination, wear, and material pairing, and are rarely known precisely at execution time; grasp quality metrics computed with an assumed $\mu$ are only as reliable as that assumption.
- **Rigid-body assumption:** Classical GWS-based analysis assumes rigid contact and rigid objects; deformable or articulated objects require extended models (e.g., contact patch deformation models) not captured by the standard formulation.
- **Perception-dependent inputs:** Contact point and surface normal estimates derived from noisy depth sensors or reconstructed meshes propagate directly into quality metric accuracy — a geometrically "high-quality" grasp computed on an inaccurate object model may not be genuinely high-quality on the real object.
- **Computational cost at scale:** Full GWS convex hull computation is comparatively expensive; learned grasp synthesis systems processing many candidates per second often substitute the heuristic/geometric metrics described above, trading analytical rigor for throughput.

### Related Topics

- Antipodal grasp sampling and candidate generation algorithms
- Learned grasp synthesis networks (e.g., point-cloud-based grasp proposal models)
- Compliant and underactuated gripper mechanics
- Tactile sensing for real-time grasp stability feedback
- Object pose estimation and its impact on grasp planning accuracy
- Dexterous multi-finger grasp planning beyond parallel-jaw grippers