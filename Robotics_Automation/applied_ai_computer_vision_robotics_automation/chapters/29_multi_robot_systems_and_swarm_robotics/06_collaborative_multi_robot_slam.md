## Collaborative Multi-Robot SLAM


### Overview

Collaborative multi-robot Simultaneous Localization and Mapping (SLAM) extends single-robot SLAM — the joint estimation of a robot's trajectory and a map of its environment from onboard sensor data — to a team of robots that build a shared, unified map while simultaneously localizing themselves within it, leveraging observations from every team member rather than each robot mapping independently. This is a distinct and substantially more complex problem than single-robot SLAM, requiring the team to solve not only individual trajectory/map estimation but also **inter-robot data association** (recognizing when different robots have observed the same place) and **map merging/fusion** across robots that may have limited or intermittent communication, directly connecting to the communication-constrained multi-robot systems challenges discussed earlier in this chapter.

### Single-Robot SLAM Recap

**Key Points**

- Single-robot SLAM estimates a robot's trajectory $X = \{x_1, ..., x_t\}$ and a map $M$ jointly, given a sequence of sensor observations $Z$ and control inputs $U$, typically formulated as a maximum-a-posteriori (MAP) estimation problem:

$$X^*, M^* = \arg\max_{X,M} \, P(X, M \mid Z, U)$$

- Modern SLAM implementations predominantly use **graph-based (pose-graph) formulations**, where nodes represent robot poses (and sometimes landmarks) and edges represent relative measurement constraints (odometry between consecutive poses, or loop-closure constraints when the robot revisits a previously-mapped location), with the overall trajectory/map solved via nonlinear least-squares optimization over this graph.
- **Loop closure** — recognizing that the robot has returned to a previously visited location and using this recognition to correct accumulated drift in the estimated trajectory — is a critical single-robot SLAM capability that extends directly, in a more complex form, to the multi-robot setting.

### The Multi-Robot SLAM Problem Extension

**Key Points**

- Collaborative SLAM extends the single-robot pose graph to a team-wide pose graph spanning multiple robots' individual trajectories, connected by **inter-robot loop closures** — constraints arising when one robot's sensor observations match a location previously (or concurrently) observed by a different robot, rather than only by itself.

```mermaid
flowchart TD
    A[Robot 1: Local SLAM - Own Pose Graph] --> D[Inter-Robot Place Recognition]
    B[Robot 2: Local SLAM - Own Pose Graph] --> D
    C[Robot N: Local SLAM - Own Pose Graph] --> D
    D --> E{Shared Location Detected Between Robots?}
    E -->|Yes| F[Compute Inter-Robot Loop Closure Constraint]
    E -->|No| A
    F --> G[Merge into Joint Multi-Robot Pose Graph]
    G --> H[Joint Pose Graph Optimization]
    H --> I[Unified Team Map and Corrected Trajectories]
```

**Key additional challenges relative to single-robot SLAM:**

- **Unknown initial relative poses:** Unlike a single robot's continuous trajectory, different robots typically start from unknown relative positions to one another, meaning the multi-robot pose graph initially consists of several disconnected sub-graphs that must be linked via inter-robot loop closures before any joint optimization benefit can be realized.
- **Inter-robot data association at scale:** Recognizing that two different robots have observed the same place is a substantially harder place-recognition problem than single-robot loop closure, since it must be evaluated across every pair of robots' observation histories, and the observations may come from different viewpoints, sensor modalities, or even different sensor calibrations.
- **Communication-constrained map sharing:** Sharing sufficient map/observation data between robots to detect inter-robot loop closures and perform joint optimization must operate within the same communication constraints discussed earlier in this chapter, motivating architectures specifically designed to minimize inter-robot data exchange.

### Centralized vs. Decentralized Multi-Robot SLAM Architectures

**Key Points**

- As with the general centralized/distributed architecture trade-off introduced for coordination algorithms, collaborative SLAM systems can be architected with varying degrees of centralization, trading joint-optimization quality against communication burden and single-point-of-failure risk.

| Architecture | Description | Trade-off |
| --- | --- | --- |
| Centralized | All robots transmit raw or processed sensor data to a central server, which performs joint pose graph optimization and map building | Highest map quality/consistency; high communication burden; single point of failure |
| Distributed (with communication) | Each robot performs local SLAM and periodically exchanges compressed map/pose-graph information with others, jointly refining a shared map without a central server | Reduced communication and no single point of failure; more complex algorithm design |
| Fully decentralized (map merging) | Each robot builds an independent map; maps are merged only opportunistically (e.g., upon physical rendezvous or brief communication windows) | Minimal ongoing communication requirement; map consistency only achieved intermittently |

[Inference] The choice among these architectures generally mirrors the broader centralized/distributed trade-off pattern established throughout this chapter — centralized collaborative SLAM can, in principle, achieve the highest-quality unified map (since it has access to all robots' data jointly at all times), but distributed and fully decentralized architectures are generally preferred for larger teams or communication-constrained deployments where continuous, high-bandwidth data transmission to a central point is impractical.

### Inter-Robot Loop Closure Detection

**Key Points**

- Detecting that two robots have observed the same place — without prior knowledge of their relative starting positions — is the core technical challenge distinguishing multi-robot SLAM from single-robot SLAM's loop closure problem.
- **Appearance-based place recognition:** Using visual or LIDAR-derived place descriptors (compact representations of a location's sensor appearance) that can be compared across robots' observation histories to identify candidate matching locations, without requiring an initial pose estimate — a bag-of-words or learned embedding-based image/point-cloud descriptor comparison is a common underlying technique.
- **Descriptor exchange rather than raw data exchange:** To respect communication constraints, robots typically exchange compact place descriptors (rather than raw images or point clouds) for candidate matching, only exchanging denser data (for precise relative pose computation) once a candidate match has been identified, substantially reducing routine communication bandwidth requirements.
- **Geometric verification:** Once a candidate inter-robot match is identified via appearance-based recognition, a geometric verification step (e.g., computing a relative transform between the two robots' observations and checking consistency with sufficient matched features) confirms the match is genuine before it is incorporated as a pose-graph constraint, guarding against appearance-based false positives (perceptually similar but actually distinct locations).

### Joint Pose Graph Optimization

**Key Points**

- Once sufficient inter-robot loop closure constraints have been established, the team's combined pose graph — spanning all robots' individual trajectories plus the inter-robot constraints linking them — is jointly optimized, extending the single-robot nonlinear least-squares pose graph optimization to the larger multi-robot graph.
- **Distributed pose graph optimization algorithms:** Rather than requiring all pose graph data to be centralized for optimization, distributed optimization algorithms (e.g., distributed gradient descent or distributed Gauss-Newton variants) allow each robot to iteratively refine its own portion of the pose graph using only locally available and neighbor-communicated information, directly extending the consensus-based distributed computation patterns introduced under distributed coordination algorithms to this considerably higher-dimensional (full trajectory and map) estimation problem.
- **Outlier rejection for inter-robot constraints:** Because inter-robot loop closures are more prone to false-positive matches than single-robot loop closures (given the more challenging cross-robot, cross-viewpoint matching problem), robust pose graph optimization techniques that can tolerate and reject a fraction of incorrect constraints (rather than assuming all constraints are correct) are particularly important in the multi-robot setting.

### Map Representation and Fusion

**Key Points**

- Beyond the pose-graph/trajectory estimation problem, collaborative SLAM must also merge the actual environment map representations built by different robots into a single, consistent shared map.
- **Occupancy grid map merging:** For robots using occupancy grid maps (a common 2D or 3D discretized representation of free/occupied space), merging requires aligning each robot's local grid to the shared reference frame established by the joint pose graph optimization, then combining overlapping cells (typically via probabilistic fusion of each robot's occupancy estimates for the same physical location).
- **Landmark/feature map merging:** For sparse, landmark-based map representations, merging requires associating landmarks observed by different robots as the same physical feature (a data association problem analogous to, but distinct from, the loop-closure place-recognition problem) before combining their position estimates.
- **Semantic map fusion:** More advanced collaborative SLAM systems additionally fuse semantic information (object labels, scene categories) across robots' maps, requiring consistent semantic labeling conventions across the team and additional data-association logic to merge semantically-labeled entities observed by different robots.

### Practical Deployment Considerations

- **Bandwidth-quality trade-off:** As with the communication-constrained coordination strategies discussed earlier, collaborative SLAM systems must balance the map/localization quality benefit of frequent, data-rich inter-robot communication against the practical bandwidth and latency constraints of the deployment environment — motivating the descriptor-exchange-first strategies noted above as a standard mitigation.
- **Drift and consistency without frequent inter-robot contact:** In fully decentralized, opportunistic-merge architectures, individual robots' local maps can accumulate significant independent drift between rendezvous events; the eventual map-merging step must then correct for potentially substantial accumulated relative pose error, a more demanding correction problem than the smaller, more frequent corrections possible in continuously-communicating architectures.
- **Scalability with team size:** [Inference] The computational cost of inter-robot loop closure detection generally scales with the number of robot pairs (and thus quadratically with team size in the naive case), motivating scalable place-recognition indexing structures (e.g., approximate nearest-neighbor search over place descriptors) for larger teams rather than naive pairwise comparison across all robots' full observation histories.
- **Heterogeneous sensor modalities across the team:** Real multi-robot teams may combine robots with different sensor suites (some vision-based, some LIDAR-based); cross-modal place recognition and map fusion (matching a visual observation to a LIDAR-derived map, for instance) is a more difficult and less mature capability than same-modality matching, and [Unverified] remains an active research area without a single dominant, broadly validated solution as of this writing.

### Related Topics

- Distributed coordination algorithms (consensus and distributed optimization foundations shared with distributed pose graph SLAM)
- Communication-constrained multi-robot systems (descriptor-exchange and bandwidth-aware design directly applicable to collaborative SLAM)
- Multi-robot task allocation (coordinated exploration allocation feeding into collaborative mapping coverage)
- Terrain perception and traversability estimation for legged platforms (single-robot perception foundations extended here to team-wide mapping)
- Loop closure detection and place recognition techniques
- Distributed sensor fusion and state estimation