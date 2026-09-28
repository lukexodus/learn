## Analytical Grasp-Quality Metrics


### Overview

Analytical grasp-quality metrics provide quantitative scores for ranking candidate grasps beyond the binary force-closure/form-closure test. While closure conditions answer "can this grasp resist disturbance at all," quality metrics answer "how well, how robustly, and how efficiently" a grasp resists disturbance—enabling grasp planners to select the best among many force-closure-satisfying candidates. These metrics are built directly on the grasp wrench space (GWS) formalism and are computed purely from contact geometry, friction assumptions, and (in some formulations) object geometry, without requiring physical trial or simulation.

### Foundational Requirement: The Grasp Wrench Space

All analytical quality metrics operate on the grasp wrench space—the set of all wrenches achievable by the grasp given its contact configuration and friction model, as established by the grasp map $G$ mapping contact forces to object-frame wrenches.

**Key Points:**

- Metrics differ primarily in *how* they summarize this (generally high-dimensional, convex) wrench space into a single scalar quality score
- Most metrics normalize contact forces before constructing the wrench space (e.g., bounding each contact's normal force to a unit maximum), since otherwise a "quality" score could be trivially increased by simply commanding larger and larger grip forces rather than reflecting genuine geometric/configurational grasp quality

### Ferrari-Canny Metric (Largest Minimum-Resisted Wrench)

The most widely used analytical grasp-quality metric, introduced by Ferrari and Canny, quantifies grasp quality as the radius of the largest ball centered at the origin of wrench space that fits entirely within the grasp wrench space's convex hull.

$$Q = \max \left\{ r : B_r(0) \subseteq \text{ConvexHull}(GWS) \right\}$$

where $B_r(0)$ is a ball of radius $r$ centered at the wrench-space origin.

**Key Points:**

- Geometrically interpreted: $Q$ represents the magnitude of the worst-case (smallest, in any direction) disturbance wrench the grasp can just barely resist, since a ball of radius $Q$ fitting inside the wrench space means every wrench direction can be resisted up to at least magnitude $Q$ before the grasp's force limits are exceeded
- Larger $Q$ indicates a more robust grasp — capable of resisting larger disturbances uniformly across *all* directions, not just some favorable directions
- Requires normalizing force units and torque units into commensurate scales before computing the ball radius, since force (Newtons) and torque (Newton-meters) have different physical units — a normalization choice (e.g., dividing torque components by a characteristic object length scale) that introduces a degree of metric-design freedom not present in the underlying wrench space itself
- Computationally requires constructing the convex hull of the (typically discretized, since friction cones are continuous) grasp wrench space and solving a linear/convex optimization problem to find the largest inscribed ball — tractable but non-trivial for real-time grasp planning with many candidate grasps

```mermaid
flowchart TD
    A[Contact Points and Friction Cones] --> B[Discretize Friction Cones]
    B --> C[Grasp Map G]
    C --> D[Grasp Wrench Space - GWS]
    D --> E[Convex Hull of GWS]
    E --> F[Largest Inscribed Ball at Origin]
    F --> G[Ferrari-Canny Quality Score Q]
```

### Volume Metric

An alternative metric uses the volume (or a related measure, such as the volume of the convex hull) of the grasp wrench space as the quality indicator, rather than the largest-inscribed-ball radius.

**Key Points:**

- Favors grasps whose wrench-resistance capability is large *and well distributed* across many directions, since volume rewards overall coverage of wrench space rather than only the single worst-case direction that Ferrari-Canny emphasizes
- Can be misleading in isolation: a grasp with large wrench-space volume concentrated in a few directions but with a near-zero minimum in some other direction would score well on volume despite being fragile against disturbances in that weak direction — this is a key distinction from Ferrari-Canny, which specifically penalizes any weak direction
- Often reported alongside Ferrari-Canny rather than as a sole metric, since the two capture different aspects (worst-case resistance vs. overall coverage) of grasp robustness

### Task-Oriented (Task-Wrench) Metrics

Rather than treating all disturbance directions in wrench space as equally important (as both Ferrari-Canny and volume metrics implicitly do), task-oriented metrics weight the evaluation toward the specific disturbance directions expected for a given manipulation task.

**Key Points:**

- Constructed by defining a **task wrench space** or task ellipsoid — a region of wrench space representing the disturbances the object is actually expected to experience during the specific task (e.g., primarily gravity-aligned force during a vertical lift, or specific torque directions during a pouring motion)
- Quality is then evaluated as the degree to which the grasp wrench space contains/dominates this task-specific region, rather than the full isotropic (direction-agnostic) unit ball used in Ferrari-Canny
- More representative of real task success for a known, specific manipulation action, but requires an explicit task model to define the relevant disturbance directions — less general-purpose than isotropic metrics when the downstream task is unknown or highly variable

### Geometric and Kinematic Quality Indicators

Beyond wrench-space-based metrics, several purely geometric properties of the contact configuration are used as quality indicators, either standalone or as pre-filtering criteria before more expensive wrench-space computation.

**Key Points:**

- **Contact distance/spread**: greater spatial separation between contact points generally improves moment-resisting capability (larger moment arms), and is used as a fast, wrench-space-computation-free heuristic
- **Normal alignment (antipodality)**: the degree to which contact surface normals are collinear and opposing (perfect antipodal alignment) directly affects force-closure margin for two-finger grasps and is used as a cheap pre-filter before full quality evaluation
- **Contact area / soft-finger torsional capacity**: for compliant fingertip contacts, the estimated contact patch area affects the torsional friction limit and thus the wrench space in the soft-finger contact model; larger, well-distributed contact area generally improves moment-resistance quality beyond what a pure point-contact model would predict

### Friction Coefficient Sensitivity Analysis

Because analytical metrics depend on an assumed friction coefficient $\mu$, and $\mu$ is often uncertain in practice, robustness-oriented grasp evaluation extends beyond a single-$\mu$ quality score.

**Key Points:**

- **Minimum-$\mu$ evaluation**: computing the quality metric under a conservative, lower-bound friction estimate rather than a nominal/optimistic value, to avoid over-relying on friction the physical contact may not actually provide
- **Sensitivity/margin analysis**: some formulations report the range or margin of $\mu$ over which force closure and a minimum acceptable quality score remain satisfied, rather than only a point estimate quality — grasps with a wide acceptable $\mu$ range are more robust to surface contamination, wear, or material variation than grasps that barely satisfy force closure at the assumed nominal $\mu$
- [Inference: the appropriate conservatism level (how far below nominal $\mu$ to evaluate) is application- and risk-tolerance-specific and is not a fixed standard value across the field]

### Computational Considerations in Grasp Planning

**Key Points:**

- Analytical metrics are typically computed for many candidate grasps generated by a sampling-based grasp synthesis algorithm, then ranked to select the best candidate(s) for execution — making per-grasp computational cost a practical concern at scale
- Friction cone discretization (approximating the continuous cone with a polyhedral cone of $m$ facets) is a standard simplification enabling the wrench space to be represented as a finite convex polytope rather than requiring continuous convex geometry, trading a small, controllable approximation error for substantial computational tractability
- Modern grasp planning pipelines increasingly combine analytical metrics (used as an efficient filter or as one term in a composite scoring function) with learned grasp-success predictors trained on real or simulated grasp outcome data, since analytical metrics — being based on idealized rigid-body contact models — do not capture all real-world failure modes (e.g., unmodeled object compliance, perception/pose estimation error) [Inference: the relative weighting or combination strategy between analytical and learned scoring components varies substantially across specific research and production systems and is not standardized]

### Comparative Summary

| Metric | What It Measures | Strength | Limitation |
| --- | --- | --- | --- |
| Ferrari-Canny | Worst-case direction resistance | Penalizes any weak direction | Requires force/torque unit normalization choice |
| Volume | Overall wrench-space coverage | Rewards broad resistance capability | Can mask a single weak direction |
| Task-oriented | Resistance in task-relevant directions | Directly relevant to known task | Requires explicit task/disturbance model |
| Geometric heuristics (spread, antipodality) | Fast pre-filter indicators | Very low computational cost | Approximate; not a full wrench-space evaluation |

### Conclusion

Analytical grasp-quality metrics translate the grasp wrench space into actionable scalar or vector scores for ranking and selecting among force-closure-satisfying grasp candidates. The Ferrari-Canny largest-inscribed-ball metric remains the most widely referenced general-purpose measure, emphasizing worst-case directional robustness, while volume-based and task-oriented metrics offer complementary perspectives suited to different planning objectives. Because all such metrics depend on idealized contact and friction models, robust grasp planning typically combines analytical scoring with friction-sensitivity analysis and, increasingly, learned success predictors to bridge the gap between idealized rigid-body analysis and real-world grasp outcomes.

**Related Topics:**

- Grasp representation: contact points, wrenches, and grasp maps
- Force-closure and form-closure stability conditions
- Friction coefficient estimation and uncertainty-robust grasp planning
- Sampling-based grasp synthesis algorithms
- Learned grasp-success prediction models
- Antipodal grasp detection for parallel-jaw grippers
- Task-oriented grasp planning and disturbance modeling