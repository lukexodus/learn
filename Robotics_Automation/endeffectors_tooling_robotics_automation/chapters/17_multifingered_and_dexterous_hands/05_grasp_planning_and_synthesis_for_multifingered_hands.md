## Grasp Planning and Synthesis for Multi-Fingered Hands


### Overview

**Grasp planning** is the process of deciding how a multi-fingered hand should approach and contact an object so that the resulting grasp is stable, reachable, collision-free, and suited to the task. **Grasp synthesis** is the generation of candidate grasps (hand pose, finger joint configuration, and contact set) that satisfy geometric and mechanical constraints. Planning adds the selection, ranking, and motion-execution layers on top of synthesis.

A multi-fingered hand makes the problem high-dimensional. A hand with $n$ joints and a 6-DoF wrist pose has a configuration space of dimension $n + 6$ (for example, 22 for a 16-joint hand), and the grasp must also satisfy contact-mechanics constraints. This reference covers the problem formulation, contact and grasp models, quality metrics, analytical, sampling-based, optimization-based, and learning-based synthesis, planning pipelines, and execution.

**Problem inputs and outputs**

| Item | Description |
| --- | --- |
| Input: object model | Mesh, point cloud, primitive fit, implicit surface, or learned latent representation, with pose estimate and uncertainty |
| Input: hand model | Kinematics, joint limits, link geometry, contact surfaces, actuation and coupling constraints |
| Input: task and environment | Task wrench requirements, obstacles, support surface, approach direction limits |
| Output | Wrist pose, pre-grasp and final joint configuration, contact points, target grasp forces, approach trajectory |

### Contact and Grasp Mechanics

#### Contact Models

| Model | Transmitted components | Typical use |
| --- | --- | --- |
| Point contact without friction (PCWOF) | Normal force only | Form-closure analysis |
| Point contact with friction (PCWF) | Normal + 2 tangential | Rigid fingertips |
| Soft-finger contact | Normal + 2 tangential + torsional moment | Compliant fingertip pads |

The Coulomb friction cone for PCWF, with friction coefficient $\mu$:

$$\sqrt{f_{t1}^2 + f_{t2}^2} \le \mu\,f_n, \qquad f_n \ge 0$$

The half-angle of the cone is $\alpha = \arctan\mu$. For soft-finger contacts, a limit-surface approximation adds the torsion constraint, for example:

$$\left(\frac{f_{t}}{\mu f_n}\right)^2 + \left(\frac{m_n}{\gamma f_n}\right)^2 \le 1$$

where $m_n$ is the torsional moment and $\gamma$ is a torsional friction coefficient (a length scale related to the contact patch). The exact form depends on the pad model.

#### Grasp Map and Hand Jacobian

For $k$ contacts, the **grasp map** $\mathbf{G}$ maps contact wrenches to the net object wrench, and the **hand Jacobian** $\mathbf{J}_h$ maps joint torques to contact forces:

$$\mathbf{w} = \mathbf{G}\,\mathbf{f}_c, \qquad \boldsymbol{\tau} = \mathbf{J}_h^{T}\,\mathbf{f}_c$$

For contact $i$ at position $\mathbf{p}_i$ (relative to the object frame) with contact-frame rotation $\mathbf{R}_i$, the per-contact grasp map block for a frictional point contact is:

$$\mathbf{G}_i = \begin{bmatrix} \mathbf{R}_i \\ \hat{\mathbf{p}}_i\,\mathbf{R}_i \end{bmatrix}$$

where $\hat{\mathbf{p}}_i$ is the skew-symmetric matrix of $\mathbf{p}_i$. Stacking gives $\mathbf{G} = [\mathbf{G}_1, \dots, \mathbf{G}_k]$.

#### Form Closure and Force Closure

- **Form closure:** the object is immobilized by contact geometry alone. For frictionless contacts, at least $n+1$ contacts are needed for an object with $n$ DoF (4 in the plane, 7 in 3D).
- **Force closure:** the contacts, with friction, can resist any external wrench by applying forces inside the friction cones. A common result is that 3 frictional contacts (planar) or 3 soft-finger or 4 hard-finger contacts (3D, generic objects) are sufficient in many cases. Exact minima depend on object geometry and contact type.

**Force-closure test:** a grasp with friction cones linearized into $m$ edge vectors is force closure if $\mathbf{G}$ has full row rank and the origin lies strictly inside the convex hull of the primitive contact wrenches:

$$\mathbf{0} \in \operatorname{int}\,\operatorname{conv}\{\mathbf{w}_1, \dots, \mathbf{w}_{km}\}, \qquad \mathbf{w}_j \in \mathbb{R}^6$$

This test is typically implemented as a convex hull computation or as a linear program that searches for strictly positive coefficients whose weighted wrench sum is zero.

#### Grasp Wrench Space

The **grasp wrench space (GWS)** is the set of wrenches the grasp can resist under bounded contact forces. With linearized friction cones and a unit bound on the sum of normal forces (an $L_1$ bound) or on each normal force (an $L_\infty$ bound), the GWS is the convex hull of the primitive wrenches:

$$\mathcal{W}_{L_1} = \operatorname{conv}\{\mathbf{w}_1, \dots, \mathbf{w}_{km}\}, \qquad \mathcal{W}_{L_\infty} = \operatorname{Minkowski\ sum\ of\ per\text{-}contact\ hulls}$$

### Grasp Quality Measures

| Measure | Definition | Notes |
| --- | --- | --- |
| Ferrari–Canny $\epsilon$ | Radius of the largest origin-centered ball inscribed in the GWS | Worst-case resistance to unit-magnitude disturbance wrenches in any direction; scale-dependent between force and torque units |
| Volume of GWS | Volume of $\mathcal{W}$ | Average-case measure; less conservative |
| Task wrench space (TWS) metric | Scaling factor by which the GWS covers a specified set of task wrenches | Task-oriented; requires a task wrench model |
| Force-closure margin | Distance of the origin to the boundary of the hull | Related to $\epsilon$ |
| Grasp isotropy / manipulability | Conditioning of $\mathbf{G}$ or $\mathbf{J}_h$ | Indicates uniform capability |
| Contact-point spread | Area of the contact polygon or distance of contacts from the center of mass | Heuristic for stability against torques |
| Distance from friction-cone boundary | $\min_i (1 - \|\mathbf{f}_{t,i}\| / (\mu f_{n,i}))$ | Slip margin for the computed force distribution |
| Robustness under uncertainty | Expected quality under pose and friction noise | Estimated through Monte Carlo sampling |

**Ferrari–Canny metric:**

$$\epsilon = \min_{\mathbf{u}\in\partial\mathcal{W}} \|\mathbf{u}\|$$

which for a convex hull with facet normals $\mathbf{n}_j$ and offsets $d_j$ (facets written as $\mathbf{n}_j^{T}\mathbf{w} \le d_j$) equals $\min_j d_j$ when the origin is inside the hull.

The wrench units are mixed (N and N·m), so a **characteristic length** $L$ is commonly used to scale torques (for example, torque divided by $L$ with $L$ set to the object radius) before computing the metric. Rankings can change with the choice of $L$.

### Grasp Taxonomies and Prehensile Postures

Human grasp taxonomies (Cutkosky, Feix) supply discrete grasp types that seed planners and constrain the search.

| Class | Description | Typical contacts |
| --- | --- | --- |
| Power (cylindrical, spherical, disk) | Palm and fingers envelop the object | Many contacts, including the palm |
| Precision (pinch, tripod, prismatic) | Fingertip contacts | 2–5 fingertip contacts |
| Lateral (key) | Thumb pad against the side of the index finger | 2 contacts |
| Hook | Flexed fingers only | Finger surfaces, no thumb |
| Intermediate | Mixed features | Fingertips and proximal segments |

Hands with fewer actuators or coupled joints support a subset. Taxonomy-based planners map each grasp type to a **pre-shape** (an initial joint posture) and an approach direction, then refine by closing the fingers.

### Synthesis Approaches

```mermaid
flowchart TD
    A[Grasp Synthesis Methods] --> B[Analytical]
    A --> C[Sampling and Heuristic]
    A --> D[Optimization-Based]
    A --> E[Data-Driven and Learning-Based]
    B --> B1[Form and force closure tests]
    B --> B2[Independent contact regions]
    C --> C1[Pre-shape plus approach sampling]
    C --> C2[Eigengrasp subspace search]
    C --> C3[Primitive shape decomposition]
    D --> D1[Contact-level optimization]
    D --> D2[Joint-space grasp optimization]
    D --> D3[Trajectory and contact-implicit methods]
    E --> E1[Grasp quality networks]
    E --> E2[Generative grasp models]
    E --> E3[Reinforcement learning]
```

#### 1. Analytical Synthesis

Analytical methods compute contact placements from object geometry and mechanics without a hand model, then map contacts to hand poses.

**Independent contact regions (ICRs):** For each finger, compute a region on the object surface such that placing the contact anywhere inside its region preserves force closure. This provides tolerance to positioning error. Computation is tractable for polygons and simple 3D shapes, and increasingly expensive for general meshes.

**Contact-level planning steps:**

1. Sample candidate contact sets on the object surface (points and normals).
2. Test the friction-cone condition: the line between two contact points should lie within both friction cones. For a two-contact planar antipodal grasp, this is:

$$\left|\angle(\mathbf{n}_1, \mathbf{p}_2 - \mathbf{p}_1)\right| \le \alpha, \qquad \left|\angle(\mathbf{n}_2, \mathbf{p}_1 - \mathbf{p}_2)\right| \le \alpha$$

(with normals oriented into the object and $\alpha = \arctan\mu$).

3. Score with $\epsilon$ or another quality measure.

4. Solve inverse kinematics to place the hand at the contacts, rejecting collision and joint-limit violations.

Analytical approaches assume accurate models and rigid bodies, and they separate contact selection from hand reachability, so many candidate contact sets can prove infeasible for the actual hand.

#### 2. Sampling and Heuristic Synthesis

Sampling planners generate many candidate hand poses and joint configurations, then evaluate and rank them.

**Pre-shape and approach sampling:**

1. Choose a pre-shape from a taxonomy or a low-dimensional subspace.
2. Sample approach directions and wrist poses around the object (for example, on a sphere around the object center, with roll variations).
3. Move the hand along the approach direction to a pre-contact position.
4. Close the fingers until contact is made (contact detection in simulation or with tactile sensing).
5. Compute the grasp quality from the resulting contacts.
6. Retain grasps above a quality threshold.

**Eigengrasp (postural synergy) subspace search:** Restrict the joint search to a low-dimensional subspace derived from principal components of human grasp postures:

$$\mathbf{q} = \mathbf{q}_0 + \sum_{i=1}^{k} a_i\,\mathbf{e}_i, \qquad k \ll n$$

where $\mathbf{e}_i$ are eigengrasps and $a_i$ their amplitudes. Searching in this space (often with $k = 2$ to $4$) cuts the search dimension sharply, at the cost of excluding postures outside the subspace. GraspIt!-style simulated annealing over the wrist pose and eigengrasp amplitudes is a well-known implementation of this idea.

**Shape primitive decomposition:** Fit boxes, cylinders, spheres, or superquadrics to the object (or its parts), then apply hand-specific rules per primitive (for example, cylinder gets a power wrap around the axis, and a box gets a pinch across opposite faces). This suits partial observations and real-time operation, but the quality depends on the fit.

#### 3. Optimization-Based Synthesis

Optimization formulations search continuously for grasp parameters.

**Joint-space formulation** (decision variables: wrist pose $\mathbf{T}\in SE(3)$, joint angles $\mathbf{q}$, contact forces $\mathbf{f}_c$):

$$\begin{aligned}
\max_{\mathbf{T},\,\mathbf{q},\,\mathbf{f}_c}\quad & Q(\mathbf{T},\mathbf{q},\mathbf{f}_c) \\
\text{s.t.}\quad & \mathbf{G}\,\mathbf{f}_c = -\mathbf{w}_{ext} \\
& \mathbf{f}_{c,i} \in \mathcal{FC}_i \quad \forall i \\
& d(\text{hand}(\mathbf{T},\mathbf{q}),\ \text{object}) = 0 \ \text{at contacts},\ \ge 0 \ \text{elsewhere} \\
& \mathbf{q}_{min} \le \mathbf{q} \le \mathbf{q}_{max} \\
& \text{no collision with environment}
\end{aligned}$$

where $\mathcal{FC}_i$ is the (linearized or second-order) friction cone at contact $i$ and $d(\cdot)$ is a signed distance function. The problem is nonconvex because of contact geometry and hand kinematics. Practical solvers use gradient-based methods with multiple restarts, sequential convex programming, or sampling-based initialization followed by local refinement.

**Fixed contacts, optimal forces:** With contacts fixed, force distribution is a convex problem (linear or second-order cone program):

$$\begin{aligned}
\min_{\mathbf{f}_c}\quad & \|\mathbf{f}_c\|_{2} \ \ \text{(or } \max_i f_{n,i}\text{)} \\
\text{s.t.}\quad & \mathbf{G}\,\mathbf{f}_c = -\mathbf{w}_{ext}, \quad \mathbf{f}_c \in \prod_i \mathcal{FC}_i,\quad f_{n,i} \ge f_{min}
\end{aligned}$$

For hands where joint torque limits matter, add $\left|\mathbf{J}_h^{T}\mathbf{f}_c\right| \le \boldsymbol{\tau}_{max}$ (with tendon-driven hands using tension limits through the structure matrix).

**Internal force optimization:** The contact force vector splits into a particular solution and a null-space term:

$$\mathbf{f}_c = \mathbf{G}^{+}(-\mathbf{w}_{ext}) + \mathbf{N}_G\,\boldsymbol{\lambda}$$

where $\mathbf{N}_G$ spans $\ker\mathbf{G}$. The internal forces $\boldsymbol{\lambda}$ (squeezing) are chosen to keep all contacts within friction cones with margin.

**Contact-implicit and trajectory optimization:** For in-hand manipulation and regrasping, contact modes (sticking, sliding, rolling, separation) are handled through complementarity constraints or smoothed contact models. These methods are computationally heavy and sensitive to model error, and they are an active research area.

#### 4. Data-Driven and Learning-Based Synthesis

| Approach | Description | Typical strengths | Typical limitations |
| --- | --- | --- | --- |
| Grasp quality prediction (discriminative) | Network scores candidate grasps from depth images, point clouds, or voxels | Fast evaluation of sampled candidates | Depends on the sampler and training data |
| Generative grasp models (VAE, diffusion, normalizing flows) | Sample grasps conditioned on object shape | Diverse grasps, fast inference | Requires post-filtering for collisions and feasibility |
| Dense per-point prediction | Predict grasp parameters at each object or scene point | Works on clutter and partial views | Hand-specific output parameterization |
| Reinforcement learning | Policy maps observations to finger and wrist commands | Handles dynamics, reactive behavior | Sample-inefficient, sim-to-real gap |
| Imitation from human demonstrations | Retarget human hand motion or grasps to the robot hand | Natural, task-relevant grasps | Retargeting error, embodiment gap |
| Large-scale synthetic datasets | Grasps generated via analytical or simulation-based labeling, then used for training | Scalable labels | Label quality limited by simulator fidelity |

Learning-based pipelines commonly use analytical or simulation metrics to label training data, then apply the trained model for fast candidate generation and ranking. Reported success rates vary widely with objects, hands, sensing, and evaluation protocol, so comparisons across papers should be made cautiously.

**Hand retargeting from a human hand model:** A common technique maps human fingertip positions $\mathbf{p}^{h}_i$ to robot joint angles by minimizing

$$\min_{\mathbf{q}} \sum_{i} w_i \left\| \mathbf{p}^{r}_i(\mathbf{q}) - s\,\mathbf{p}^{h}_i \right\|^2 + \lambda\,\|\mathbf{q} - \mathbf{q}_{prev}\|^2$$

with scale factor $s$, weights $w_i$, and a temporal smoothing term, subject to joint limits and collision constraints.

### Planning Pipeline

```mermaid
flowchart TD
    A[Perception: Object Segmentation and Pose Estimation] --> B[Object Representation: Mesh, Point Cloud, Primitives]
    B --> C[Grasp Candidate Generation]
    C --> D[Feasibility Filtering: IK, Joint Limits, Collision]
    D --> E[Quality Evaluation: Force Closure, Epsilon, Task Metric]
    E --> F[Ranking and Selection]
    F --> G[Approach Motion Planning]
    G --> H[Pre-Shape Execution]
    H --> I[Closing with Contact Detection]
    I --> J{Contact and Force Verified?}
    J -- No --> K[Adjust: Regrasp or Replan]
    K --> C
    J -- Yes --> L[Lift and Task Execution]
    L --> M{Slip or Disturbance?}
    M -- Yes --> N[Reactive Grip Adjustment]
    N --> L
    M -- No --> O[Task Complete]
```

#### Stage Details

| Stage | Key considerations |
| --- | --- |
| Perception | Partial views, occlusion, and pose error dominate failures; fuse multi-view data if possible |
| Candidate generation | Diversity matters, so combine multiple generators (analytical, sampled, learned) |
| Feasibility filtering | Inverse kinematics for the arm and wrist, hand self-collision, environment collision, reachability |
| Quality evaluation | Use both a mechanical metric and learned or heuristic robustness estimates |
| Ranking | Combine grasp quality, approach clearance, arm manipulability, distance from the current pose, and task suitability |
| Approach planning | Collision-free path to the pre-grasp pose, and a final guarded approach direction aligned with the finger closing motion |
| Closing | Coordinated finger closing with force or contact thresholds, often per-finger with tactile or current-based contact detection |
| Verification | Check contact set, force balance, and object motion during a lift test |

### Task-Oriented Grasping

The best grasp depends on the task (pouring, handover, tool use, insertion), not only on stability.

- **Task wrench space:** Define the set of wrenches the task requires resisting (for example, gravity plus expected inertial and contact wrenches). Evaluate coverage of the task wrench space by the GWS.
- **Semantic constraints:** Prefer grasping the handle of a tool, avoiding the functional end of a knife, and keeping the opening of a cup free.
- **Affordance and part-based models:** Segment the object into functional parts and assign grasp regions.
- **Language and vision-conditioned grasping:** Grasp selection using text or image prompts to encode the task. [Inference] Robustness varies considerably with object category and prompt.
- **Post-grasp requirements:** Consider the following manipulation step (for example, placing requires a grasp that leaves the base free, and handover requires exposing the handle).

### Uncertainty and Robustness

| Uncertainty source | Effect | Approaches |
| --- | --- | --- |
| Object pose error | Contacts land in wrong locations | ICR-based planning, robust quality metrics, closed-loop tactile refinement |
| Shape error and partial observation | Unmodeled surface | Shape completion, conservative pre-grasps, compliant fingers |
| Friction coefficient error | Overestimated stability | Use conservative $\mu$, estimate $\mu$ online |
| Mass and center of mass error | Torque imbalance | Adjust grasp location, use slip feedback |
| Hand model error | Inaccurate contact prediction | Calibration, compliance |
| Actuator and sensor noise | Force and position errors | Feedback control, margin in force closure |

**Robust quality by sampling:**

$$\bar{Q} = \mathbb{E}_{\boldsymbol{\xi}\sim p(\boldsymbol{\xi})}\left[Q(\text{grasp};\ \boldsymbol{\xi})\right] \approx \frac{1}{M}\sum_{m=1}^{M} Q(\text{grasp};\ \boldsymbol{\xi}_m)$$

where $\boldsymbol{\xi}$ collects perturbed pose, friction, and shape parameters. Robust variants use a lower percentile in place of the mean. This is the basis of robust grasp-quality-based datasets and planners.

**Compliance:** Underactuated and soft hands convert positioning errors into adaptive wrapping and reduce planning precision requirements, at the cost of reduced control over the final contact configuration.

### Hand-Specific Constraints

| Hand type | Planning implication |
| --- | --- |
| Fully actuated (for example, 16-DoF direct-drive) | Full joint-space synthesis and in-hand manipulation planning are possible |
| Underactuated adaptive | Plan the wrist pose and pre-shape, and rely on mechanical adaptation for finger closure; simulate adaptive closure explicitly |
| Coupled-joint (linkage or tendon coupling) | Restrict search to the coupled subspace $\mathbf{q}=\mathbf{q}_0+\mathbf{S}\mathbf{u}$ |
| Tendon-driven | Include tendon tension limits in force distribution, expect friction and compliance |
| Hands with tactile sensors | Enable closed-loop contact refinement and reactive control |
| Reconfigurable palm hands | Add grasp mode selection (for example, spread angle) as a discrete planning variable |

For a coupled hand, the joint torque limit constraint becomes an input limit through the coupling matrix: $\mathbf{S}^{T}\mathbf{J}_h^{T}\mathbf{f}_c \le \mathbf{u}_{max}$.

### Python Example: Antipodal Force-Closure Test and Epsilon Metric

The following example builds a planar force-closure test with linearized friction cones and computes the Ferrari–Canny metric via a convex hull. The wrench torque component is scaled by a characteristic length.

```python
import numpy as np
from scipy.spatial import ConvexHull

def friction_cone_edges(normal, mu):
    """Planar friction cone: two edge force directions for a unit normal (into the object)."""
    n = normal / np.linalg.norm(normal)
    t = np.array([-n[1], n[0]])
    return [n + mu * t, n - mu * t]

def contact_wrenches(point, normal, mu, L=1.0):
    """Planar primitive wrenches [fx, fy, tau/L] for each friction-cone edge."""
    wrenches = []
    for f in friction_cone_edges(normal, mu):
        f = f / np.linalg.norm(f)
        tau = point[0] * f[1] - point[1] * f[0]
        wrenches.append([f[0], f[1], tau / L])
    return wrenches

def epsilon_metric(contacts, mu=0.5, L=1.0):
    """
    contacts: list of (point (2,), inward normal (2,)).
    Returns epsilon (> 0 means force closure; 0 means not force closure).
    """
    W = []
    for p, n in contacts:
        W.extend(contact_wrenches(np.asarray(p, float), np.asarray(n, float), mu, L))
    W = np.array(W)
    try:
        hull = ConvexHull(W)
    except Exception:
        return 0.0  # degenerate: the wrenches do not span the 3D wrench space
    # hull.equations rows: [n_x, n_y, n_z, offset] with n.x + offset <= 0 inside
    offsets = -hull.equations[:, -1]  # distance from the origin to each facet
    if np.any(offsets <= 0):          # origin outside or on the boundary
        return 0.0
    return float(offsets.min())

# Two antipodal contacts on a unit-radius disk (normals point inward): only 2 contacts,
# so the system can fail to resist torque; a third contact makes the grasp robust.
two = [([1.0, 0.0], [-1.0, 0.0]), ([-1.0, 0.0], [1.0, 0.0])]
three = [([1.0, 0.0], [-1.0, 0.0]),
         ([-0.5,  0.866], [0.5, -0.866]),
         ([-0.5, -0.866], [0.5,  0.866])]

print("Two contacts   epsilon:", round(epsilon_metric(two,   mu=0.5), 4))
print("Three contacts epsilon:", round(epsilon_metric(three, mu=0.5), 4))
```

**Output** (the two-contact result is degenerate for a circle because the wrench set is coplanar in the 3D wrench space, so its hull cannot enclose the origin; the three-contact value depends on the friction coefficient and the chosen length scale):

```plaintext
Two contacts   epsilon: 0.0
Three contacts epsilon: <positive value>
```

The example uses a planar model, a linearized cone, and a normalized characteristic length. A 3D implementation uses 6D wrenches, more cone edges (commonly 8 or more per contact), and a hull library that scales to higher dimensions.

### Grasp Execution and Closed-Loop Refinement

| Layer | Function |
| --- | --- |
| Pre-grasp alignment | Move to a pre-shape at a standoff distance, refine the object pose from close-range sensing if available |
| Guarded closing | Close fingers with per-finger force or contact thresholds (tactile, motor current, or tendon tension) |
| Force regulation | Apply squeezing forces with a margin over the friction requirement: $f_n \ge \dfrac{\|\mathbf{f}_t\|}{\mu}\,S$ with a safety factor $S > 1$ |
| Slip reaction | Increase grip force on slip detection (see tactile feedback) |
| Regrasp | Re-plan on grasp failure, using the observed object pose and contacts |
| Verification | Lift and shake tests, and object pose estimation through tactile and vision fusion |

A widely used strategy separates a **planning loop** (slow, model-based, choosing the grasp) from a **reflex loop** (fast, sensor-based, adjusting forces), since model error precludes perfect open-loop execution.

### Evaluation and Benchmarking

| Metric | Description |
| --- | --- |
| Grasp success rate | Fraction of trials in which the object is lifted and held |
| Robustness to perturbation | Success under object pose offsets or shake tests |
| Planning time | Time to generate and rank candidates |
| Coverage | Fraction of objects or poses for which at least one feasible grasp is found |
| Grasp quality distribution | Ferrari–Canny $\epsilon$ or learned scores across candidates |
| Task success | Completion of the downstream task (for example, pouring) |
| Benchmark object sets | YCB, ACRONYM-style large synthetic sets, household object sets |
| Simulation-to-real correlation | Agreement between simulated and physical outcomes |

Simulation-based evaluation depends on the accuracy of the contact model and friction parameters, so physical validation is required before drawing conclusions.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Ignoring hand reachability during contact selection | Analytically optimal contacts cannot be realized | Combine contact planning with IK and collision checks |
| Using rigid-contact force closure with soft or compliant hands | Mismatch between predicted and actual stability | Use soft-finger models or simulation of compliant closure |
| Mixed wrench units in $\epsilon$ | Ranking depends on the arbitrary length scale | State the characteristic length, and compare grasps using the same scale |
| Overfitting to simulator friction | Sim-to-real failures | Randomize friction, mass, and pose in evaluation |
| Underestimating pose error | Failed approach or collision | Robust metrics, tactile refinement |
| Ignoring the post-grasp task | Stable but unusable grasp | Use task wrench space and semantic constraints |
| Nonconvex optimization stuck in local optima | Poor grasps | Multi-start, sampling-based initialization |
| Assuming all joints are independent on coupled or underactuated hands | Infeasible joint plans | Plan in the actuated subspace or model closure explicitly |
| Excessive squeezing force | Damage to fragile objects | Force limits and minimum-force strategies |
| Dropping the object during lift due to a poor center-of-mass estimate | Torque overload | Include the center-of-mass uncertainty in the quality metric, and add a slip reflex |

### Key Points

- Grasp synthesis chooses the wrist pose, finger configuration, and contact set; planning adds feasibility filtering, ranking, motion planning, and execution.
- Contact models (PCWF, soft-finger) and the grasp map $\mathbf{w}=\mathbf{G}\mathbf{f}_c$ with $\boldsymbol{\tau}=\mathbf{J}_h^{T}\mathbf{f}_c$ underlie force-closure analysis and force distribution.
- Force closure is a necessary property of stable grasps, and the Ferrari–Canny $\epsilon$ measures worst-case wrench resistance, with dependence on a chosen length scale.
- Synthesis methods span analytical (ICRs, antipodal tests), sampling (pre-shapes, eigengrasps, primitives), optimization (joint-space and contact-implicit), and learning-based (quality networks, generative models, reinforcement learning, retargeting).
- Low-dimensional subspaces (eigengrasps, coupling matrices) make search tractable for high-DoF hands, at the cost of expressiveness.
- Robustness needs explicit treatment of pose, shape, and friction uncertainty, through robust metrics, compliant hardware, and tactile feedback.
- Task-oriented grasping adds task wrench spaces, semantic constraints, and post-grasp requirements.
- Effective systems pair a slow model-based planning loop with a fast sensor-based reflex loop.
- Success rates and timing values vary widely with hand, sensing, objects, and protocol, so they should be verified under the target conditions.

### Conclusion

Multi-fingered grasp planning is a search-and-verification problem that combines contact mechanics, hand kinematics, perception, and increasingly learned priors. Analytical quality measures such as force closure and the Ferrari–Canny metric give principled, interpretable scores, while sampling, optimization, and learning make the search tractable in the high-dimensional configuration space of a dexterous hand. Practical systems generate diverse candidates, filter them for kinematic and collision feasibility, rank them with mechanical and task-aware metrics, and execute with guarded closing and reactive force control. The selection of methods follows from the hand architecture (fully actuated, coupled, or underactuated), the quality of perception, the required speed, and the task demands.

### Related Topics

- Force Closure, Form Closure, and Grasp Wrench Space Analysis
- Eigengrasps and Postural Synergy-Based Grasp Search
- Independent Contact Regions and Robust Contact Planning
- Soft-Finger Contact Models and Limit Surfaces
- Learning-Based Dexterous Grasp Generation
- Task-Oriented and Semantic Grasping
- Human-to-Robot Hand Motion Retargeting
- In-Hand Manipulation and Regrasp Planning
- Contact-Implicit Trajectory Optimization
- Tactile-Feedback Grasp Adaptation and Slip Reflexes
- Grasp Benchmarking, Datasets, and Sim-to-Real Evaluation