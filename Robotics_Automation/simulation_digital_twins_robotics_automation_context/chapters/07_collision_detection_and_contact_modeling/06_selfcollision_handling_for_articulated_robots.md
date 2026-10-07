## Self-Collision Handling for Articulated Robots

### Overview

Articulated robots — manipulator arms, humanoids, legged robots — consist of multiple rigid links connected by joints, and their own links can collide with each other during motion (an elbow striking a torso, two arms crossing, a leg intersecting the pelvis). Self-collision detection is a specialized subset of general collision detection distinguished by one defining constraint: **adjacent links connected by a joint are almost always in a state of permanent, intentional geometric contact or near-contact at the joint itself**, which must be explicitly excluded from collision reporting to avoid the system perpetually flagging every joint as "colliding."

### Key Points

- The central problem is **distinguishing intentional joint-adjacency contact from unintended self-collision** — naive pairwise collision checking across all link pairs would report false positives at every joint, every frame.
- Standard solution: an **adjacency/exclusion matrix** (sometimes called a self-collision matrix or ACM — Allowed Collision Matrix) precomputed from the kinematic tree, disabling collision checks between links that are structurally adjacent or otherwise known-safe.
- Self-collision geometry is typically **simplified** relative to visual/rendering geometry — using convex hulls, capsules, or a handful of primitive shapes per link — since exact mesh-mesh self-collision at every joint configuration is computationally prohibitive at planning/control rates.
- Self-collision checking is a first-class concern in motion planning (OMPL, MoveIt) and reinforcement learning for robotics (as a hard constraint or penalty term), not just physics simulation — an infeasible or unsafe trajectory that self-collides must be rejected before ever reaching the real robot.

### The Adjacency Problem

Consider a robot arm's kinematic chain: link $L_i$ is connected to $L_{i+1}$ by a revolute or prismatic joint. At the joint, the two links' collision geometries necessarily overlap or nearly touch across the joint's entire range of motion — this is by design, not a fault condition. If a general-purpose broad-phase/narrow-phase pipeline is run naively across all link pairs, every joint would register as a permanent, expected collision, drowning out genuinely unsafe collisions (e.g., link 1 hitting link 5) in noise.

```mermaid
flowchart TD
    A["Robot kinematic tree: links L0...Ln connected by joints"] --> B["For each pair (Li, Lj), i != j"]
    B --> C{"Are Li, Lj adjacent in kinematic tree?"}
    C -- Yes --> D["Excluded by default: joint-adjacent contact is expected"]
    C -- No --> E{"Pair marked disabled in Allowed Collision Matrix?"}
    E -- Yes --> F["Skip: known-safe or permanently non-colliding pair"]
    E -- No --> G["Run narrow-phase collision check (candidate self-collision)"]
    G --> H{"Geometric overlap detected?"}
    H -- Yes --> I["Report self-collision: reject configuration/trajectory"]
    H -- No --> J["No collision at this configuration"]
```

### Allowed Collision Matrix (ACM)

The ACM is a symmetric boolean matrix over all link pairs, precomputed once per robot model (not per configuration), specifying which pairs are exempted from active collision checking. Standard construction methods, as implemented in MoveIt's `srdf` (Semantic Robot Description Format) self-collision configuration:

1. **Adjacency exclusion**: any two links directly connected by a joint are disabled by default (the "always in contact by design" case above).
2. **Default/never-colliding pair detection**: sample the robot's joint space (commonly via **Sampling-based ACM generation**, e.g., MoveIt's `moveit_setup_assistant` self-collision matrix generator) — if two non-adjacent links *never* collide across a large random sample of valid joint configurations, they're marked "default" disabled, since checking them wastes cycles for no safety benefit.
3. **Always-colliding pair detection**: conversely, if two links collide at *every* sampled configuration (e.g., due to overly conservative or overlapping collision geometry authored in the URDF), they're marked "always" disabled — a collision check here would be a constant false positive rather than useful signal, so it's typically flagged for the model author to review the collision geometry rather than silently accepted.
4. **Remaining active pairs**: all pairs not excluded by the above are checked live during planning/simulation — this is the actual candidate set for real self-collision detection.

This precomputation is a one-time offline cost (run when a robot's URDF/collision model changes, not per-frame), collapsing what could be $O(n^2)$ live pairwise checks into a much smaller active set — for a typical 7-DOF arm, this often reduces dozens of possible link pairs to a handful of genuinely relevant ones (e.g., "wrist vs. base," "end-effector vs. torso").

### Collision Geometry Simplification for Self-Collision

Running self-collision checks against full visual meshes (which may have tens of thousands of triangles per link for a photorealistic digital twin) at planning or control rates is generally too expensive. Standard practice separates **visual geometry** from **collision geometry**:

| Geometry Type | Typical Representation | Purpose |
| --- | --- | --- |
| Visual mesh | Detailed triangle mesh, textures | Rendering, digital twin visualization |
| Collision mesh | Simplified convex hull or decomposed convex pieces | General environment collision |
| Self-collision proxy | Capsules, cylinders, spheres, or coarse convex hulls | Fast, frequent self-collision queries |

- **Capsule approximation** is especially common for limb-like links (arm segments, legs) since a capsule-capsule distance query is a closed-form, extremely cheap computation (reduces to a segment-segment closest-point problem plus radius offset), making it well suited to the high query rates needed in sampling-based motion planners or per-timestep RL rollouts.
- **Convex decomposition** (e.g., V-HACD) is used when a link's true shape is non-convex and a single convex hull would be too loose an approximation (e.g., a robot's torso with a concave cutout); the link is split into several convex pieces, each cheap to test individually.
- This is directly analogous to, and typically implemented on top of, the same bounding volume hierarchy and narrow-phase machinery used for general collision detection — self-collision is a specialized *query pattern* (excluding known-adjacent pairs) over the same underlying geometric infrastructure, not a fundamentally different algorithm.

### Self-Collision in Motion Planning

Sampling-based planners (RRT, RRT*, PRM, as implemented in OMPL) treat self-collision as a **hard feasibility constraint** evaluated at each sampled or interpolated configuration along a candidate path:

1. For each candidate configuration $q$ in the robot's configuration space, compute forward kinematics to place every link's collision geometry in world space.
2. Run collision queries only across the ACM's active pairs.
3. If any active pair reports overlap, $q$ is marked invalid and rejected by the planner (the state is not added to the search tree/roadmap, or the local path segment is discarded).
4. Continuous validity checking along an edge (not just at sampled waypoints) typically uses **motion interpolation with a resolution parameter** — checking a discretized sequence of intermediate configurations along an edge — or, more rigorously, continuous collision detection between consecutive configurations to catch self-collision that might occur strictly between two sampled states.

Self-collision checking is frequently the dominant computational cost in sampling-based planning for high-DOF robots (humanoids, dual-arm systems), since it must be evaluated for every sampled state — this motivates the aggressive use of simplified proxy geometry and precomputed ACMs described above rather than full-fidelity mesh checks per sample.

### Self-Collision in Reinforcement Learning and Control

For RL-based robot control (e.g., policies trained in MuJoCo, Isaac Gym/Isaac Lab), self-collision is typically incorporated as:

- **Hard termination condition**: an episode terminates (with a large negative reward or simply as a failure signal) if self-collision is detected, discouraging the policy from ever entering such states.
- **Penalty term** in the reward function: a continuous penalty proportional to proximity to self-collision (e.g., inverse or negative-exponential in minimum inter-link distance) rather than a binary flag, providing a smoother learning signal that discourages near-self-collision configurations even before contact occurs.
- **Action-space or IK-level filtering**: some systems reject/clip proposed joint targets that would result in self-collision *before* they're ever executed or added to the training batch, rather than relying purely on the reward signal to eventually learn to avoid them.

[Inference] The choice between hard termination and continuous penalty is workload-dependent — hard termination gives unambiguous safety guarantees but can produce sparse, harder-to-learn-from signals, while continuous penalties are easier to optimize against but require careful tuning to avoid the policy learning to tolerate near-collision states; specific defaults vary by RL framework and task and should be validated empirically rather than assumed.

### Dynamic Self-Collision Considerations

Beyond static configuration checking, articulated robots executing fast motions (e.g., a humanoid's swinging arm, a legged robot's leg during a stride) can experience self-collision **between** discretely sampled/simulated states — the same tunneling problem discussed in continuous collision detection, but between the robot's own links rather than robot-vs-environment. High angular velocity joints combined with thin link geometry (e.g., a fast-swinging forearm passing close to the torso) are the primary risk case, addressed by the same continuous collision detection techniques (conservative advancement, sub-stepping) applied specifically to the active self-collision pair set rather than the whole scene.

### Comparison: General Collision vs. Self-Collision Handling

| Aspect | General Environment Collision | Self-Collision |
| --- | --- | --- |
| Pair set | All robot links vs. all environment objects | Robot links vs. robot links, filtered by ACM |
| Default state | No collision expected anywhere | Joint-adjacent pairs expected to be "in contact" |
| Precomputation | Environment-dependent, often dynamic | Robot-model-dependent, precomputed once (ACM) |
| Geometry fidelity | Often full collision mesh (environment is usually simpler/static) | Aggressively simplified (capsules, convex hulls) due to query frequency |
| Failure consequence | Robot damages environment/itself via impact | Robot damages itself (self-impact) or produces a kinematically invalid/unsafe pose |

### Example: ACM Lookup and Query Loop

```python
class SelfCollisionChecker:
    def __init__(self, links, allowed_collision_matrix):
        self.links = links                      # list of Link objects with collision proxies
        self.acm = allowed_collision_matrix      # dict[(i,j)] -> bool (True = ignore pair)

    def active_pairs(self):
        n = len(self.links)
        return [(i, j) for i in range(n) for j in range(i + 1, n)
                if not self.acm.get((i, j), False)]

    def check(self, joint_config):
        self.forward_kinematics(joint_config)   # updates world-space transforms of link proxies
        for (i, j) in self.active_pairs():
            if narrow_phase_overlap(self.links[i].proxy, self.links[j].proxy):
                return False, (i, j)             # self-collision detected
        return True, None
```

### Related Topics

- Bounding volume hierarchies and spatial partitioning (underlying acceleration structure)
- Continuous collision detection and conservative advancement (dynamic self-collision case)
- Sampling-based motion planning (RRT, PRM) and configuration space validity checking
- Convex decomposition techniques (V-HACD) for non-convex collision proxies
- Reward shaping for safety constraints in robot reinforcement learning
- URDF/SRDF collision model authoring and Allowed Collision Matrix generation tools