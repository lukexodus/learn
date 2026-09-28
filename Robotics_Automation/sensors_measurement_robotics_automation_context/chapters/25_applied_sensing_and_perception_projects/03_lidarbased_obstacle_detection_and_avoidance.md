## LiDAR-Based Obstacle Detection and Avoidance

### Overview

LiDAR-based obstacle detection and avoidance is the applied pipeline by which raw LiDAR range measurements are processed into actionable obstacle information used to prevent robot-obstacle collisions, spanning point cloud acquisition, filtering, obstacle segmentation, and integration with motion planning and safety logic. This item provides an implementation-focused treatment of this pipeline, building on LiDAR's role as discussed in earlier fusion, environmental robustness, and safety-rated sensing items throughout this curriculum.

### LiDAR Fundamentals for Obstacle Detection

#### Ranging Principle

$$d = \frac{c \cdot t}{2}$$

As introduced under Safety Light Curtains and Area Scanners, time-of-flight LiDAR measures range by timing a laser pulse's round trip to a reflecting surface and back, where $c$ is the speed of light and $t$ is the measured round-trip time. For obstacle detection and avoidance, this fundamental measurement is applied across a 2D angular sweep (planar LiDAR) or a full 3D scanning pattern (3D LiDAR) to build a spatial map of surrounding obstacles.

#### 2D vs. 3D LiDAR for Obstacle Avoidance

| Characteristic | 2D (Planar) LiDAR | 3D LiDAR |
| --- | --- | --- |
| Scan geometry | Single horizontal plane | Multiple vertical layers or full 3D point cloud |
| Obstacle coverage | Only obstacles intersecting the scan plane | Full 3D obstacle geometry, including overhangs and ground-level hazards |
| Computational load | Lower — simpler downstream processing | Higher — full 3D point cloud processing |
| Typical robotics use | Simple mobile robot perimeter obstacle detection, safety-rated area scanning | Complex 3D environments, outdoor autonomous vehicles, drones |
| Cost | Generally lower | Generally higher (see Cost, Power, and Integration Tradeoffs) |

**Key limitation of 2D LiDAR**: A planar scan detects only obstacles that intersect the specific scan plane height, meaning an obstacle above or below that plane (a low curb, an overhanging shelf, a tabletop edge) may go entirely undetected — a limitation directly relevant to the sensor placement and field-of-view planning discussed under Sensor Mounting and Mechanical Integration.

### Obstacle Detection Pipeline

```mermaid
flowchart TD
    A[Raw LiDAR point cloud/scan] --> B[Preprocessing: range/intensity filtering]
    B --> C[Ground plane removal - 3D LiDAR]
    C --> D[Noise/outlier filtering]
    D --> E[Clustering/segmentation into discrete obstacles]
    E --> F[Obstacle tracking across frames]
    F --> G[Obstacle representation: point cloud, occupancy grid, or bounding geometry]
    G --> H[Motion planning / obstacle avoidance logic]
```

### Preprocessing and Filtering

- **Range and intensity filtering**: Discard returns below a minimum valid range (often affected by near-field optical/mechanical limitations of the specific LiDAR unit) or with intensity/reflectivity values indicating a low-confidence or spurious return.
- **Statistical outlier removal**: Point cloud processing commonly applies a statistical filter that removes points whose distance to their nearest neighbors significantly exceeds the average for the local point cloud region, removing sparse noise points inconsistent with genuine surface returns — directly related to the noise fault mode characterization discussed under Sensor Fault Modes.
- **Ground plane segmentation and removal (3D LiDAR)**: For ground-based mobile robots, a critical preprocessing step identifies and removes points belonging to the traversable ground/floor plane, since these points do not represent obstacles and would otherwise overwhelm and confuse obstacle clustering. Common approaches include RANSAC-based plane fitting or height-thresholding relative to a known or estimated ground plane.

$$ax + by + cz + d = 0$$

A common ground plane model, with RANSAC (Random Sample Consensus) iteratively fitting this plane equation to the point cloud while being robust to the obstacle points that do not belong to the ground plane (treated as outliers relative to the fitted plane model).

### Obstacle Clustering and Segmentation

Once ground/background points are removed, remaining points must be grouped into discrete, actionable obstacle clusters.

- **Euclidean clustering**: Groups points based on spatial proximity (points within a defined distance threshold of each other are assigned to the same cluster), a computationally straightforward approach well suited to well-separated obstacles but potentially prone to under-segmentation (merging distinct nearby objects) or over-segmentation (splitting a single object into multiple clusters due to sparse returns) depending on threshold tuning and LiDAR point density.
- **Voxel grid-based clustering**: Divides 3D space into a regular grid of voxels, treating occupied voxels as the basic unit for clustering and downstream processing, offering computational efficiency advantages for large point clouds at the cost of quantized spatial resolution.
- **Deep-learning-based segmentation**: Modern approaches increasingly use learned point cloud segmentation networks (e.g., PointNet-family architectures or voxel-based 3D convolutional networks) to jointly perform semantic classification (distinguishing object types) and instance segmentation (separating individual object instances) directly from raw or lightly-processed point cloud data, generally offering improved robustness over purely geometric clustering methods at higher computational cost. [Inference] The specific architecture and computational requirements vary significantly by implementation and should be evaluated against the target platform's available compute budget.

### Obstacle Representation for Motion Planning

| Representation | Description | Common Use |
| --- | --- | --- |
| Raw/filtered point cloud | Direct 3D points passed to planning | High-fidelity but computationally heavy for real-time planning |
| Occupancy grid | Discretized 2D or 3D grid marking occupied/free/unknown cells | Common for 2D navigation, efficient for path planning algorithms |
| Bounding box/geometric primitive | Simplified geometric approximation (box, cylinder) per detected obstacle cluster | Lower computational cost, common for dynamic obstacle tracking |
| Costmap (inflated occupancy grid) | Occupancy grid with obstacle regions "inflated" by a safety margin accounting for robot footprint | Widely used in mobile robot navigation stacks (e.g., ROS/ROS 2 navigation) |

```mermaid
flowchart LR
    A[Filtered point cloud] --> B[Occupancy grid generation]
    B --> C[Obstacle inflation by robot footprint + safety margin]
    C --> D[Costmap]
    D --> E[Path planner: avoid high-cost cells]
```

### Obstacle Tracking Across Frames

For dynamic obstacles (moving people, other vehicles), single-frame detection is generally insufficient for safe avoidance planning, since predicting an obstacle's future position requires estimating its velocity, which in turn requires associating detections across multiple consecutive LiDAR frames.

- **Data association**: Determining which detected obstacle cluster in the current frame corresponds to which tracked obstacle from previous frames, commonly using nearest-neighbor association, Hungarian algorithm-based optimal assignment, or more sophisticated multi-hypothesis tracking for cluttered scenes with many nearby obstacles.
- **State estimation per tracked obstacle**: Once associated, each tracked obstacle's position and velocity are typically estimated using a Kalman filter (directly applying the fusion framework discussed under Multi-Modal Fusion Architectures for Autonomous Systems) to smooth noisy per-frame position estimates and predict future position for avoidance planning.
- **Track management**: New tracks are initiated for previously unseen obstacle clusters, and tracks are terminated after a defined number of consecutive frames without a successful association, following logic analogous to the dropout/staleness handling discussed under Sensor Fault Modes.

### Reactive vs. Deliberative Obstacle Avoidance

| Approach | Description | Response Latency | Typical Application |
| --- | --- | --- | --- |
| Reactive (e.g., Vector Field Histogram, Dynamic Window Approach) | Directly maps current sensor readings to an immediate motion command, minimal internal world model | Low latency, fast response | Fast-reacting local obstacle avoidance, dynamic/unpredictable environments |
| Deliberative (global path planning with obstacle-aware costmap) | Plans a path through a maintained map/costmap, replanning as new obstacles are detected | Higher latency, but globally coherent | Structured environments where an efficient overall path matters, less rapidly changing obstacle fields |
| Hybrid (local + global planning) | Global planner computes an overall route; local reactive planner handles immediate, fine-grained obstacle avoidance within that route | Combines strengths of both | Most modern mobile robot navigation stacks |

[Inference] Most production mobile robot navigation systems use a hybrid architecture combining a global planner (operating on a maintained map/costmap) with a faster local planner or reactive obstacle avoidance layer, since this combination generally provides both globally sensible routing and fast local response to newly detected or dynamic obstacles; the specific algorithms and architecture vary by platform and application requirements.

### Integration with Safety-Rated Systems

As established under Safety-Rated Sensors for Industrial Robotics and Safety Light Curtains and Area Scanners, a distinction exists between general-purpose LiDAR-based obstacle avoidance (used for navigation efficiency and general collision avoidance) and safety-rated LiDAR/laser scanner functions (certified to a specific PL/SIL for hazard prevention).

- **General-purpose obstacle avoidance** typically uses a standard-grade LiDAR feeding a software navigation stack, optimized for smooth, efficient navigation and general collision avoidance, but without formal functional safety certification.
- **Safety-rated area scanning** uses a certified safety laser scanner with dedicated OSSD outputs feeding directly into a certified safety logic solver, providing the certified baseline hazard-prevention guarantee independent of the navigation stack's correctness.
- **Architectural separation**: As discussed under Safety-Rated Sensors for Industrial Robotics, best practice separates these two functions architecturally — the general-purpose LiDAR obstacle avoidance pipeline optimizes for smooth, efficient operation, while a separate, certified safety function provides the baseline guarantee that the robot stops before contact with a person or critical obstacle, independent of any bug or edge case in the general-purpose perception/planning software.

### Common Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Missed thin/small obstacles | Below LiDAR angular resolution or point density at range | Sensor selection for required minimum obstacle size at operational range; multi-sensor redundancy |
| False positives from reflective/transparent surfaces | Specular reflection, glass, highly polished surfaces cause spurious or missing returns | Intensity-based filtering, cross-validation with alternate sensing modality (see Multi-Modal Fusion Architectures) |
| Ground plane misclassification | Uneven terrain, ramps, or debris confusing ground-plane fitting | Adaptive/local ground plane estimation rather than a single global plane assumption |
| Dynamic obstacle mispredicton | Poor track association or insufficient prediction horizon | Improved tracking/association algorithms, conservative safety margins accounting for prediction uncertainty |
| Environmental degradation (fog, rain, dust) | Scattering/absorption reduces effective range and increases noise | Multi-modal fusion with radar (per Multi-Modal Fusion Architectures), reduced-speed operating mode per graceful degradation |

### Worked Example: Mobile Robot Obstacle Avoidance Pipeline

**Scenario**: An indoor mobile robot uses a 3D LiDAR for navigation-grade obstacle detection, combined with a separate safety-rated 2D laser scanner for certified hazard prevention.

**Pipeline implementation**:

1. The 3D LiDAR's raw point cloud is filtered for range/intensity validity, ground plane points are removed via RANSAC-based plane fitting, and remaining points are clustered via Euclidean clustering into discrete obstacle candidates.
2. Detected clusters are tracked across frames using nearest-neighbor data association and a per-obstacle Kalman filter, estimating each obstacle's position and velocity.
3. Tracked obstacles are projected into a 2D costmap, inflated by the robot's footprint plus a safety margin accounting for velocity-dependent stopping distance.
4. A hybrid global/local planner uses this costmap to compute an efficient path while reactively adjusting local trajectory around newly detected or moving obstacles.
5. Independently, the safety-rated 2D laser scanner's certified protective field, sized per the minimum safe distance calculation discussed under Safety Light Curtains and Area Scanners, provides a certified emergency-stop function that operates regardless of the navigation stack's behavior, serving as the baseline hazard-prevention guarantee.

**Outcome**: [Inference] This layered architecture — general-purpose LiDAR-based navigation and obstacle avoidance for smooth, efficient operation, combined with an architecturally independent certified safety function for guaranteed hazard prevention — reflects widely adopted practice in industrial and commercial mobile robotics, though specific implementation details, algorithms, and safety margins require validation against the platform's specific dynamics, environment, and applicable safety standards.

### Key Points

- LiDAR-based obstacle detection pipelines proceed from raw point cloud filtering through ground plane removal, clustering/segmentation, and obstacle tracking, before obstacle information is passed to motion planning as an occupancy grid, costmap, or geometric representation.
- 2D LiDAR detects only obstacles intersecting its scan plane, while 3D LiDAR captures full obstacle geometry at higher computational and cost overhead, directly connecting to the sensor placement and cost/integration tradeoffs discussed earlier in this curriculum.
- Obstacle tracking across frames, using data association and per-obstacle Kalman filtering, is necessary for predicting dynamic obstacle motion and enabling safe avoidance planning rather than relying on single-frame detection alone.
- Hybrid reactive-plus-deliberative planning architectures are common in production mobile robot navigation, combining efficient global routing with fast local obstacle response.
- General-purpose LiDAR-based obstacle avoidance should be architecturally separated from certified safety-rated area scanning functions, since the former optimizes for navigation efficiency while the latter provides an independently certified hazard-prevention guarantee.

**Next Steps**

- RANSAC and Alternative Ground Plane Segmentation Algorithms
- Multi-Object Tracking and Data Association Methods (Hungarian Algorithm, Multi-Hypothesis Tracking)
- Costmap Configuration and Robot Footprint Inflation in ROS/ROS 2 Navigation
- Deep Learning Point Cloud Segmentation Architectures (PointNet, Voxel-Based Networks)
- Reactive Local Planning Algorithms (Dynamic Window Approach, Vector Field Histogram)
- Sensor Fusion Between General-Purpose LiDAR and Safety-Rated Laser Scanners