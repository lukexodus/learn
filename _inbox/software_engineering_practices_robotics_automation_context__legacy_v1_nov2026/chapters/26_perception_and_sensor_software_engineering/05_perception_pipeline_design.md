## Perception Pipeline Design


### Scope and Purpose

A **perception pipeline** is the chain of software stages that turns raw sensor measurements into a representation a robot can act on: obstacles with velocities, free-space maps, object poses for grasping, semantic labels, or a localized pose. It sits between sensor drivers (which deliver timestamped raw data) and planning and control (which consume a world model and need it to be timely, uncertain in a quantified way, and safe to rely on).

Pipeline design is largely a systems-engineering problem. The algorithms inside each stage are important, but most failures in deployed robots come from interface mismatches, unbounded queues, stale data, silent degradation, or latency that nobody budgeted. A well-designed pipeline:

1. Decomposes the problem into stages with explicit, versioned data contracts.
2. Meets a **latency and throughput budget** derived from the robot's dynamics and task.
3. Preserves **measurement time** and **uncertainty** through every stage.
4. Handles overload, sensor loss, and low-confidence conditions through defined degradation modes.
5. Can be replayed, tested, profiled, and monitored.

This reference covers requirements and budgeting, stage anatomy, architectural patterns, the main stage families (preprocessing, detection, tracking, fusion, world modeling), execution and middleware design (ROS 2 oriented), performance engineering, robustness and safety, testing and evaluation, and deployment.

> Latency numbers, accuracy thresholds, and framework behavior below are representative. Confirm them by measurement on the target hardware, software versions, and workload.

---

### Pipeline Anatomy

#### Canonical Stages

| Stage | Purpose | Typical operations | Typical output |
| --- | --- | --- | --- |
| **Acquisition** | Obtain timestamped raw data | Sensor drivers, hardware triggering, buffering | Images, point clouds, IMU, odometry |
| **Preprocessing** | Make data consistent and cheaper to process | Undistortion, rectification, deskew, cropping, downsampling, ground removal, normalization | Cleaned, calibrated data in a known frame |
| **Detection / segmentation** | Find structure in single frames | Classical clustering, learned detectors, semantic segmentation, keypoints | Detections with class, geometry, confidence |
| **Tracking / association** | Link detections across time | State estimation, data association, track lifecycle | Tracks with identity, velocity, covariance |
| **Fusion** | Combine sensors or modalities | Early, feature-level, or late fusion; state estimation | A single consistent estimate with uncertainty |
| **World model** | Maintain a persistent representation | Occupancy grids, voxel maps, object lists, semantic maps, costmaps | Queryable scene state |
| **Interface / publication** | Serve downstream consumers | Message conversion, frame transforms, freshness and health tagging | Messages for planners and controllers |

Real systems do not follow this order strictly. Some stages are skipped (a LiDAR-only obstacle pipeline may have no learned detector), some are merged (a learned bird's-eye-view model may combine fusion and detection), and some run in loops (tracking feeds back predictions that narrow detector regions of interest).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Perception Pipeline Stages and Latency Budget (svg_diagram)</title>
<text x="20" y="24" font-size="15" font-weight="bold" fill="#111111">Perception Pipeline Stages and Latency Budget (svg_diagram)</text>
<rect x="20" y="50" width="90" height="70" rx="6" fill="#e8f0fe" stroke="#1a73e8" />
<text x="65" y="82" text-anchor="middle" fill="#111111" font-weight="bold">Acquire</text>
<text x="65" y="100" text-anchor="middle" fill="#111111">drivers</text>
<rect x="126" y="50" width="90" height="70" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="171" y="82" text-anchor="middle" fill="#111111" font-weight="bold">Preprocess</text>
<text x="171" y="100" text-anchor="middle" fill="#111111">calibrate</text>
<rect x="232" y="50" width="90" height="70" rx="6" fill="#fef7e0" stroke="#f9ab00" />
<text x="277" y="82" text-anchor="middle" fill="#111111" font-weight="bold">Detect</text>
<text x="277" y="100" text-anchor="middle" fill="#111111">segment</text>
<rect x="338" y="50" width="90" height="70" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="383" y="82" text-anchor="middle" fill="#111111" font-weight="bold">Track</text>
<text x="383" y="100" text-anchor="middle" fill="#111111">associate</text>
<rect x="444" y="50" width="90" height="70" rx="6" fill="#f3e8fd" stroke="#9334e6" />
<text x="489" y="82" text-anchor="middle" fill="#111111" font-weight="bold">Fuse</text>
<text x="489" y="100" text-anchor="middle" fill="#111111">estimate</text>
<rect x="550" y="50" width="90" height="70" rx="6" fill="#e0f7fa" stroke="#00838f" />
<text x="595" y="82" text-anchor="middle" fill="#111111" font-weight="bold">World model</text>
<text x="595" y="100" text-anchor="middle" fill="#111111">map, objects</text>
<rect x="656" y="50" width="90" height="70" rx="6" fill="#eeeeee" stroke="#5f6368" />
<text x="701" y="82" text-anchor="middle" fill="#111111" font-weight="bold">Publish</text>
<text x="701" y="100" text-anchor="middle" fill="#111111">health, age</text>
<line x1="110" y1="85" x2="124" y2="85" stroke="#5f6368" stroke-width="2" marker-end="url(#arrow)" />
<line x1="216" y1="85" x2="230" y2="85" stroke="#5f6368" stroke-width="2" marker-end="url(#arrow)" />
<line x1="322" y1="85" x2="336" y2="85" stroke="#5f6368" stroke-width="2" marker-end="url(#arrow)" />
<line x1="428" y1="85" x2="442" y2="85" stroke="#5f6368" stroke-width="2" marker-end="url(#arrow)" />
<line x1="534" y1="85" x2="548" y2="85" stroke="#5f6368" stroke-width="2" marker-end="url(#arrow)" />
<line x1="640" y1="85" x2="654" y2="85" stroke="#5f6368" stroke-width="2" marker-end="url(#arrow)" />
<text x="20" y="175" font-weight="bold" fill="#111111">Illustrative end-to-end budget for a 100 ms deadline (milliseconds per stage)</text>
<rect x="20" y="190" width="108" height="40" fill="#e8f0fe" stroke="#1a73e8" />
<text x="74" y="215" text-anchor="middle" fill="#111111">15</text>
<rect x="128" y="190" width="57.6" height="40" fill="#e6f4ea" stroke="#188038" />
<text x="156.8" y="215" text-anchor="middle" fill="#111111">8</text>
<rect x="185.6" y="190" width="252" height="40" fill="#fef7e0" stroke="#f9ab00" />
<text x="311.6" y="215" text-anchor="middle" fill="#111111">35</text>
<rect x="437.6" y="190" width="36" height="40" fill="#fce8e6" stroke="#d93025" />
<text x="455.6" y="215" text-anchor="middle" fill="#111111">5</text>
<rect x="473.6" y="190" width="50.4" height="40" fill="#f3e8fd" stroke="#9334e6" />
<text x="498.8" y="215" text-anchor="middle" fill="#111111">7</text>
<rect x="524" y="190" width="72" height="40" fill="#e0f7fa" stroke="#00838f" />
<text x="560" y="215" text-anchor="middle" fill="#111111">10</text>
<rect x="596" y="190" width="36" height="40" fill="#eeeeee" stroke="#5f6368" />
<text x="614" y="215" text-anchor="middle" fill="#111111">5</text>
<rect x="632" y="190" width="108" height="40" fill="#ffffff" stroke="#5f6368" stroke-dasharray="5,3" />
<text x="686" y="215" text-anchor="middle" fill="#111111">margin 15</text>
<text x="20" y="250" fill="#111111">0 ms</text>
<text x="740" y="250" text-anchor="end" fill="#111111">100 ms</text>
<text x="380" y="250" text-anchor="middle" fill="#111111">stage colors match the boxes above; total of stages = 85 ms</text>
<rect x="20" y="280" width="720" height="60" rx="6" fill="#ffffff" stroke="#5f6368" stroke-dasharray="6,4" />
<text x="380" y="304" text-anchor="middle" fill="#111111" font-weight="bold">Cross-cutting concerns</text>
<text x="380" y="324" text-anchor="middle" fill="#111111">measurement timestamps, frame IDs, covariance, diagnostics, configuration, calibration, logging</text>
</svg>

---

### Requirements First: Deriving the Budget

Design from the consumer backward. The consumer (a planner, a safety monitor, a grasp controller) imposes the requirements, and the pipeline's job is to meet them with margin.

#### Latency Requirements from Dynamics

For a mobile robot that must stop before an obstacle, the perception latency $L$ adds to the reaction distance. With speed $v$, perception latency $L$, planner and actuation latency $L_a$, and deceleration $a$, the stopping distance is approximately:

$$d_{\text{stop}} = v\,(L + L_a) + \frac{v^2}{2a}$$

For $v = 2\ \text{m/s}$ and a combined $L + L_a = 0.3\ \text{s}$, the latency term alone contributes $0.6\ \text{m}$ before braking starts. This quantifies how much latency the application can tolerate, and it yields the **end-to-end deadline** for the pipeline.

For manipulation, the requirement is usually accuracy and settling time instead of pure latency: a pose estimate that arrives 200 ms late is acceptable for a static scene and unacceptable for a moving conveyor.

#### Requirement Checklist

| Requirement | Questions to answer |
| --- | --- |
| **Outputs** | What must the pipeline produce (objects, free space, poses), in which frame, at what rate? |
| **Deadline** | What is the maximum acceptable age of an output, measured from the sensor's measurement time? |
| **Rate** | What minimum update rate does the consumer need? |
| **Range and field of view** | What detection range and coverage are required, and for which object classes and sizes? |
| **Accuracy** | What position, velocity, and classification error is tolerable, and with what confidence? |
| **Availability** | What fraction of time must the output be valid, and what happens otherwise? |
| **Compute** | What CPU, GPU, memory, and power budget does the platform allow? |
| **Environment** | Lighting, weather, dust, reflective surfaces, dynamic crowds? |
| **Safety** | Is any output used in a safety function, and what integrity is required? |

#### The Latency Equation

End-to-end latency decomposes into sensing, transport, per-stage queueing and processing, and output delay:

$$L_{\text{e2e}} = L_{\text{sense}} + L_{\text{xport}} + \sum_{i=1}^{N}\left(w_i + s_i\right) + L_{\text{out}}$$

where $w_i$ is the queue wait before stage $i$ and $s_i$ its service (processing) time. The **age** of an output at the moment a consumer uses it is:

$$A = t_{\text{now}} - t_{\text{stamp}}$$

where $t_{\text{stamp}}$ is the *measurement time* (the instant the physical event was sampled), not the time the data was received or published.

**Asynchronous sampling penalty.** When a stage runs at its own period $T$ rather than being triggered by the data, it adds on average $T/2$ and at worst $T$ of extra age, because the freshest input may have arrived just after the stage last ran. A 10 Hz fusion node reading a 30 Hz camera adds up to 100 ms of worst-case staleness even if its processing time is 1 ms. Event-driven stages (triggered by the arrival of their primary input) avoid this penalty.

#### Throughput and Pipelining

If stages execute concurrently on separate resources (different threads, or CPU and GPU), steady-state throughput is limited by the slowest stage, while latency is not reduced:

$$f_{\max} = \frac{1}{\max_i s_i},\qquad L_{\min} = \sum_i s_i$$

If everything runs sequentially in one thread, then $f_{\max} = 1/\sum_i s_i$. Pipelining raises throughput at the cost of in-flight buffering. **Little's law** relates the average number of items in the system $N$ to the arrival rate $\lambda$ and the average time in the system $W$:

$$N = \lambda W$$

A 30 Hz camera stream with 100 ms of pipeline latency has about 3 frames in flight at all times, and each in-flight frame needs a buffer.

**Queue stability.** If the arrival rate exceeds a stage's service rate ($\lambda > 1/s_i$), an unbounded queue grows without limit and latency grows with it. Real-time perception uses **bounded queues with an explicit drop policy** (see the execution section) instead of letting latency grow silently.

---

### Architectural Patterns

#### Dataflow Graph (Pipes and Filters)

The dominant architecture is a directed acyclic graph of nodes connected by typed message streams. Each node has one responsibility, owns its state, and communicates only through messages. Benefits are testability, replaceability (swap a detector without touching the tracker), and independent scaling.

```mermaid
flowchart LR
    CAM["Camera driver"] --> RECT["Rectify and undistort"]
    LID["LiDAR driver"] --> DESK["Deskew and filter"]
    IMU["IMU driver"] --> DESK
    RECT --> DET2D["2D detector"]
    DESK --> GND["Ground removal"]
    GND --> CLU["Clustering"]
    DET2D --> ASSOC["Camera-LiDAR association"]
    CLU --> ASSOC
    ASSOC --> TRK["Multi-object tracker"]
    DESK --> OCC["Occupancy grid"]
    TRK --> WM["World model"]
    OCC --> WM
    WM --> PUB["Publish objects, costmap, health"]
    TF["Transforms and calibration"] -.-> RECT
    TF -.-> DESK
    TF -.-> ASSOC
    DIAG["Diagnostics monitor"] -.-> PUB
```

#### Modular versus End-to-End Learned

| Aspect | Modular (classical or hybrid) | Learned end-to-end or large multi-task models |
| --- | --- | --- |
| Interpretability | Intermediate outputs inspectable at each stage | Harder to inspect internals |
| Failure isolation | A failing stage can be bypassed or degraded | A failure may affect all outputs together |
| Data needs | Per-stage data, some stages need none | Large, diverse training sets |
| Latency | Sum of stages, but each can be tuned | One forward pass, often GPU-bound |
| Safety argumentation | Easier to argue per component, with monitors | Harder, needs extensive validation and runtime monitoring |
| Upgrade path | Replace stages independently | Retrain and revalidate the whole model |

A common compromise is **hybrid**: learned components for detection or segmentation inside a modular pipeline with classical tracking, geometric consistency checks, and rule-based safety monitors around them.

#### Fusion Architecture

| Level | What is fused | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **Early (raw or data level)** | Raw measurements (for example LiDAR points projected onto image pixels, point painting) | Preserves information, enables joint inference | Needs tight time sync and calibration, high bandwidth, hard to degrade gracefully |
| **Mid (feature level)** | Intermediate feature maps (for example bird's-eye-view fusion) | Strong accuracy in learned systems | Model-specific, harder to debug, sensor dropout needs special training |
| **Late (object or track level)** | Per-sensor detections or tracks | Modular, tolerant of sensor loss and different rates, easy to monitor | Discards information, needs a consistent uncertainty model and association |

For robotics systems that must degrade gracefully when a sensor fails, late fusion with per-sensor health gating is the most common starting point, with early or feature-level fusion added where accuracy requires it [Inference: this is a widely used design heuristic, not a rule].

#### Centralized versus Distributed

- **Centralized:** one compute node runs the whole pipeline. Simplest to synchronize and debug, with a single point of compute failure.
- **Distributed:** sensor-near edge nodes run early stages (for example detection on a smart camera) and a central node fuses. This reduces bandwidth and isolates faults, but it adds network latency, clock synchronization requirements, and partial-failure handling.

---

### Data Contracts and Interfaces

An interface between stages should carry everything the next stage needs to interpret the data correctly **without out-of-band knowledge**.

#### Required Fields

| Field | Why it is needed |
| --- | --- |
| **Measurement timestamp** | Associates data with the physical instant, enables alignment and age computation |
| **Frame identifier** | Defines the coordinate frame, so transforms can be applied correctly |
| **Units and conventions** | SI units, axis conventions, rotation representation |
| **Uncertainty** | Covariance or confidence, so fusion and consumers can weight data |
| **Validity / quality flag** | Marks degraded, extrapolated, or low-confidence outputs |
| **Identity and sequence** | Track IDs, sequence counters for gap detection |
| **Provenance** | Which sensors, model version, and calibration version produced it |

#### Example Contract

```cpp
#include <array>
#include <cstdint>
#include <string>
#include <vector>

enum class Quality : uint8_t { kNominal, kDegraded, kExtrapolated, kInvalid };

struct TrackedObject {
  uint64_t id;
  std::string class_label;
  float class_confidence;                  // calibrated probability, 0..1
  std::array<double, 3> position;          // meters, in header frame
  std::array<double, 3> velocity;          // m/s, in header frame
  std::array<double, 3> size;              // bounding box extents, meters
  std::array<double, 36> state_cov;        // 6x6 covariance of [position, velocity], row-major
  uint32_t hits;                           // associated measurements so far
  uint32_t age_frames;
  Quality quality;
};

struct ObjectList {
  int64_t stamp_ns;                        // measurement time of the reference sensor
  std::string frame_id;                    // for example "odom" or "base_link"
  uint64_t sequence;
  std::string model_version;               // detector identity
  std::string calibration_version;
  std::vector<TrackedObject> objects;
};
```

**Stamp propagation rule.** Each stage copies the measurement timestamp (and frame, where it applies) of its primary input to its output. Never overwrite it with the current time at publish. For fused outputs, stamp with the reference time of the estimate (typically the time of the latest measurement or the requested query time) and carry per-contributor stamps in metadata so consumers can see how stale each source is.

#### Frame and Transform Handling

- Do transform lookups **at the measurement time**, not the latest time. For `tf2`, query `lookupTransform(target, source, stamp)`, which interpolates between buffered transforms.
- Cache static transforms (sensor mounting, extrinsics) instead of looking them up per message.
- Choose a **working frame** for the pipeline interior (a gravity-aligned body or odometry frame is common) and convert at the boundary. Mixing sensor frames inside tracking logic multiplies bugs.
- When the robot moves during a stage's processing, express outputs in a **fixed** frame (for example an odometry frame) so that age compensation is a time shift of the object state, not also a robot-motion correction.

---

### Preprocessing Stage

Preprocessing makes data consistent, lowers compute for later stages, and applies calibration. Keep it deterministic and cheap.

| Operation | Purpose | Notes |
| --- | --- | --- |
| **Undistortion / rectification** | Remove lens distortion, align stereo | Precompute remap tables, apply with the calibration matching resolution and serial number |
| **Motion compensation (deskew)** | Remove motion distortion during a LiDAR sweep or rolling-shutter readout | Needs per-point or per-row time and a pose source (IMU, odometry) |
| **Cropping / ROI** | Discard irrelevant data | Robot body self-filter, range limits, regions outside the drivable area |
| **Downsampling** | Reduce point count | Voxel grid filter; the resolution trades detail for speed |
| **Outlier removal** | Reject noise and spurious returns | Statistical or radius filters, intensity thresholds, multi-echo handling |
| **Ground / plane segmentation** | Separate drivable surface from obstacles | RANSAC plane, height maps, learned segmentation |
| **Normalization** | Prepare network inputs | Resize, color space, mean/std normalization, letterboxing |
| **Self-filtering** | Remove returns from the robot's own body, arms, and tools | Use the kinematic model so moving parts are masked correctly |

**Example: voxel downsampling and RANSAC ground removal**

```python
import numpy as np

def voxel_downsample(points: np.ndarray, voxel: float) -> np.ndarray:
    """Keep the first point per voxel. points: (N, >=3)."""
    keys = np.floor(points[:, :3] / voxel).astype(np.int64)
    _, idx = np.unique(keys, axis=0, return_index=True)
    return points[np.sort(idx)]

def ransac_ground(points: np.ndarray, iters=100, thresh=0.10, rng=None):
    """Return a boolean mask of ground inliers, assuming a z-up, roughly level sensor frame."""
    rng = rng or np.random.default_rng(0)
    xyz = points[:, :3]
    best_mask, best_count = np.zeros(len(xyz), bool), 0
    for _ in range(iters):
        s = xyz[rng.choice(len(xyz), 3, replace=False)]
        n = np.cross(s[1] - s[0], s[2] - s[0])
        norm = np.linalg.norm(n)
        if norm < 1e-9:
            continue
        n /= norm
        if abs(n[2]) < 0.9:                  # reject planes that are not near-horizontal
            continue
        mask = np.abs((xyz - s[0]) @ n) < thresh
        if mask.sum() > best_count:
            best_mask, best_count = mask, int(mask.sum())
    return best_mask

# obstacles = cloud[~ransac_ground(cloud)]
```

The centroid-based voxel filter used by libraries such as PCL and Open3D gives smoother results than keeping the first point, but costs more. A single global plane fits poorly on slopes and curbs, so outdoor robots usually use piecewise or grid-based ground estimation instead.

**Design guidance**

- Apply calibration through a checked loader (serial number, resolution, and version matched to the live stream), and refuse to run on mismatches.
- Keep **raw-faithful** topics available alongside processed ones, so recorded data can be reprocessed with improved calibration or algorithms.
- Fix numerical parameters in configuration files, not code, and log the active values at startup.

---

### Detection and Segmentation Stage

#### Approaches

| Approach | Examples | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Geometric / classical** | Euclidean clustering, region growing, background subtraction, template matching, plane fitting, fiducial detection | Predictable, cheap, no training data, explainable | Limited semantics, fragile in clutter |
| **Learned 2D vision** | Object detectors, instance and semantic segmentation, keypoint and pose networks | Rich semantics, robust to appearance | Needs data, sensitive to domain shift, GPU or accelerator |
| **Learned 3D / point cloud** | Voxel, pillar, or point-based detectors, BEV models | Direct 3D boxes | Compute heavy, sensitive to sensor model and density |
| **Depth-based geometry** | Stereo or RGB-D depth segmentation, height maps | Dense depth cues, lighter than 3D networks | Depth noise, reflective or textureless surfaces |

#### Inference Deployment

Running a learned model on a robot is an engineering task in its own right:

- **Export and optimize.** Convert the trained model to an inference format (for example ONNX), then to an accelerator-specific engine (for example TensorRT on NVIDIA platforms, or the vendor runtime on other SoCs). Reduced precision (FP16, INT8) lowers latency and memory, but accuracy must be re-validated, and INT8 needs a representative calibration dataset.
- **Fix input shapes** where possible. Dynamic shapes complicate optimization and may add latency variability.
- **Warm up** the model at startup, since the first inference often includes lazy initialization, and measure latency only after warm-up.
- **Overlap transfers and compute.** Use pinned host memory, asynchronous copies, and separate streams so preprocessing, inference, and postprocessing of consecutive frames overlap.
- **Move preprocessing to the accelerator** (resize, color conversion, normalization) when copies dominate.
- **Postprocess carefully.** Non-maximum suppression, score thresholds, and box decoding can be a surprising fraction of latency when implemented on the CPU in a high-level language.
- **Batching.** Batch multiple cameras into one inference call when they share a model, which improves utilization at the cost of waiting for the slowest camera. Do not batch across time for latency-critical streams.
- **Version everything.** The model file hash, input preprocessing, class map, and score calibration form one deployable artifact.

#### Confidence Calibration

A detector's raw score is not a probability. Fusion and tracking use confidence for weighting, gating, and track confirmation, so scores should be **calibrated** (for example with temperature scaling or isotonic regression on held-out data) so that a score of 0.8 corresponds to roughly 80 percent precision on that score bin. Recalibrate when the model, sensor, or deployment domain changes [Inference: the need depends on how downstream logic uses scores].

#### Associating Camera Semantics with LiDAR Geometry

A common late-fusion step labels geometric clusters with the class of the image detection that contains their projection:

```python
import numpy as np

def label_clusters(centroids_cam: np.ndarray, boxes: np.ndarray, K: np.ndarray):
    """
    centroids_cam: (N,3) cluster centroids already transformed into the camera
                   optical frame (z forward) at the image time.
    boxes: (M,4) detections as x1, y1, x2, y2 in undistorted pixel coordinates.
    K: 3x3 intrinsic matrix for the undistorted image.
    Returns a list of box indices (or -1) per cluster.
    """
    labels = []
    for c in centroids_cam:
        if c[2] <= 0.1:
            labels.append(-1)
            continue
        u = K[0, 0] * c[0] / c[2] + K[0, 2]
        v = K[1, 1] * c[1] / c[2] + K[1, 2]
        hits = [j for j, (x1, y1, x2, y2) in enumerate(boxes)
                if x1 <= u <= x2 and y1 <= v <= y2]
        if hits:   # prefer the smallest enclosing box when detections nest
            hits.sort(key=lambda j: (boxes[j][2] - boxes[j][0]) * (boxes[j][3] - boxes[j][1]))
            labels.append(hits[0])
        else:
            labels.append(-1)
    return labels
```

This depends on accurate extrinsics and time alignment. A timing error of $\delta t$ moves a point by roughly $v\,\delta t$, and at long range, small angular calibration errors can push a centroid out of its box, so the matching tolerance should scale with range and calibration uncertainty.

---

### Tracking and Data Association Stage

Single-frame detections are noisy, flicker, and lack velocity. A tracker links detections over time to produce stable identities, velocities, and uncertainties.

#### Components

1. **Motion model:** how a track state evolves (constant velocity, constant acceleration, coordinated turn, or a learned model).
2. **Measurement model:** how detections relate to the state (position only, position plus size, range and bearing).
3. **State estimator:** typically a Kalman filter family member.
4. **Association:** matching detections to tracks.
5. **Track management:** initiation, confirmation, coasting, and deletion.

#### Kalman Filter Equations

For state $\mathbf{x}$ with transition $\mathbf{F}$, process noise $\mathbf{Q}$, measurement matrix $\mathbf{H}$, and measurement noise $\mathbf{R}$:

$$\hat{\mathbf{x}}_{k|k-1} = \mathbf{F}\,\hat{\mathbf{x}}_{k-1|k-1},\qquad \mathbf{P}_{k|k-1} = \mathbf{F}\,\mathbf{P}_{k-1|k-1}\,\mathbf{F}^\top + \mathbf{Q}$$



$$\boldsymbol{\nu} = \mathbf{z} - \mathbf{H}\hat{\mathbf{x}}_{k|k-1},\quad \mathbf{S} = \mathbf{H}\mathbf{P}_{k|k-1}\mathbf{H}^\top + \mathbf{R},\quad \mathbf{K} = \mathbf{P}_{k|k-1}\mathbf{H}^\top\mathbf{S}^{-1}$$



$$\hat{\mathbf{x}}_{k|k} = \hat{\mathbf{x}}_{k|k-1} + \mathbf{K}\boldsymbol{\nu},\qquad \mathbf{P}_{k|k} = (\mathbf{I} - \mathbf{K}\mathbf{H})\,\mathbf{P}_{k|k-1}$$

For a 2D constant-velocity model with state $[x, y, v_x, v_y]^\top$, a time step $\Delta t$, and white-noise acceleration of spectral density $q$ per axis:

$$\mathbf{F} = \begin{bmatrix}1&0&\Delta t&0\\0&1&0&\Delta t\\0&0&1&0\\0&0&0&1\end{bmatrix},\qquad
\mathbf{Q} = q\begin{bmatrix}\tfrac{\Delta t^4}{4}&0&\tfrac{\Delta t^3}{2}&0\\0&\tfrac{\Delta t^4}{4}&0&\tfrac{\Delta t^3}{2}\\\tfrac{\Delta t^3}{2}&0&\Delta t^2&0\\0&\tfrac{\Delta t^3}{2}&0&\Delta t^2\end{bmatrix}$$

Because $\Delta t$ is the actual time between measurement stamps, the filter handles variable rates correctly only if stamps are measurement times.

#### Gating and Assignment

**Gating** limits which detection-track pairs are plausible. The squared Mahalanobis distance of the innovation is:

$$d^2 = \boldsymbol{\nu}^\top \mathbf{S}^{-1}\boldsymbol{\nu}$$

If the filter model is correct, $d^2$ follows a chi-square distribution with degrees of freedom equal to the measurement dimension, so a gate threshold $\gamma$ is chosen from a quantile (for example 0.99) of that distribution.

**Assignment** finds the minimum-cost one-to-one matching between tracks and detections:

$$\min_{x_{ij}}\sum_{i,j} C_{ij}\,x_{ij}\quad\text{s.t.}\quad \sum_j x_{ij}\le 1,\ \sum_i x_{ij}\le 1,\ x_{ij}\in\{0,1\}$$

solved by the Hungarian algorithm (or Jonker-Volgenant variants). Alternatives for dense, cluttered scenes are global nearest neighbor with richer costs (IoU, appearance embeddings), joint probabilistic data association, multiple hypothesis tracking, and random-finite-set filters.

#### Example: Minimal Multi-Object Tracker

```python
import numpy as np
from scipy.optimize import linear_sum_assignment
from scipy.stats import chi2

class Track:
    _next_id = 0

    def __init__(self, z, t, R):
        self.id = Track._next_id
        Track._next_id += 1
        self.x = np.array([z[0], z[1], 0.0, 0.0])
        self.P = np.diag([R[0, 0], R[1, 1], 4.0, 4.0])   # large initial velocity uncertainty
        self.t = t
        self.hits, self.misses = 1, 0
        self.confirmed = False

    def predict(self, t, q):
        dt = max(t - self.t, 0.0)                         # never predict backward
        F = np.eye(4); F[0, 2] = F[1, 3] = dt
        G = np.array([[dt**4/4, 0, dt**3/2, 0],
                      [0, dt**4/4, 0, dt**3/2],
                      [dt**3/2, 0, dt**2, 0],
                      [0, dt**3/2, 0, dt**2]])
        self.x = F @ self.x
        self.P = F @ self.P @ F.T + q * G
        self.t = max(t, self.t)

    def innovation(self, z, R):
        H = np.array([[1, 0, 0, 0], [0, 1, 0, 0]], float)
        S = H @ self.P @ H.T + R
        return z - H @ self.x, S, H

    def update(self, z, R):
        nu, S, H = self.innovation(z, R)
        K = self.P @ H.T @ np.linalg.inv(S)
        self.x = self.x + K @ nu
        self.P = (np.eye(4) - K @ H) @ self.P
        self.hits += 1
        self.misses = 0
        if self.hits >= 3:
            self.confirmed = True

class Tracker:
    def __init__(self, q=1.0, gate_p=0.99, max_misses=5):
        self.tracks, self.q = [], q
        self.gamma = chi2.ppf(gate_p, df=2)
        self.max_misses = max_misses

    def step(self, dets, t, R):
        """dets: (M,2) positions in a fixed frame, all measured at time t."""
        for tr in self.tracks:
            tr.predict(t, self.q)
        big = 1e6
        C = np.full((len(self.tracks), len(dets)), big)
        for i, tr in enumerate(self.tracks):
            for j, z in enumerate(dets):
                nu, S, _ = tr.innovation(z, R)
                d2 = float(nu @ np.linalg.solve(S, nu))
                if d2 <= self.gamma:
                    C[i, j] = d2
        matched_t, matched_d = set(), set()
        if C.size:
            rows, cols = linear_sum_assignment(C)
            for i, j in zip(rows, cols):
                if C[i, j] < big:
                    self.tracks[i].update(dets[j], R)
                    matched_t.add(i); matched_d.add(j)
        for i, tr in enumerate(self.tracks):
            if i not in matched_t:
                tr.misses += 1
        for j, z in enumerate(dets):
            if j not in matched_d:
                self.tracks.append(Track(z, t, R))
        self.tracks = [tr for tr in self.tracks if tr.misses <= self.max_misses]
        return [tr for tr in self.tracks if tr.confirmed]
```

This sketch omits several production concerns: tuning $q$ and $\mathbf{R}$ from data, per-class motion models, size and orientation states, Joseph-form covariance updates for numerical stability, handling of out-of-order measurements, and track merging and splitting.

#### Track Lifecycle

| State | Entry condition | Behavior |
| --- | --- | --- |
| **Tentative** | New unmatched detection | Not published, or published with low confidence |
| **Confirmed** | Enough hits in a window (for example M of N) | Published to consumers |
| **Coasting** | Confirmed track with missed detections | Predicted forward with growing covariance, flagged as extrapolated |
| **Deleted** | Too many misses, or covariance exceeds a limit | Removed |

Lifecycle thresholds trade false alarms (spurious objects) against missed detections (delayed confirmation), and the right balance depends on the cost of each in the application.

#### Compensating Pipeline Latency

When a track is published at time $t_{\text{now}}$ but the state corresponds to $t_{\text{stamp}}$, the consumer sees an object that is $A = t_{\text{now}} - t_{\text{stamp}}$ old. Predict the state forward and inflate the covariance:

$$\hat{\mathbf{x}}(t_{\text{now}}) = \mathbf{F}(A)\,\hat{\mathbf{x}}(t_{\text{stamp}}),\qquad \mathbf{P}(t_{\text{now}}) = \mathbf{F}(A)\,\mathbf{P}\,\mathbf{F}(A)^\top + \mathbf{Q}(A)$$

Mark the result as extrapolated so downstream logic knows the extra uncertainty.

---

### Sensor Fusion Stage

#### Temporal Alignment

Sensors sample at different rates and instants. Fusion requires a policy for combining them:

| Strategy | Mechanism | Use |
| --- | --- | --- |
| **Hardware-synchronized** | Shared trigger or synchronized clocks, exact stamp matching | Camera arrays, camera-LiDAR rigs |
| **Approximate matching** | Pair nearest stamps within a tolerance | Loosely synchronized sensors |
| **Interpolation** | Evaluate a high-rate signal (odometry, IMU-derived pose) at another sensor's time | Pose lookup, deskew |
| **Sequential filtering** | Process each measurement in time order with a filter that predicts to the measurement's time | Multi-rate fusion |
| **Delay window with reordering** | Hold data until all sources pass a time $t$, then process in order | Out-of-order arrival, at the cost of added latency |

Sequential filtering handles asynchronous sensors without needing exact pairing, and it needs an estimator that can accept an **out-of-order** (late) measurement, either by retaining a short state history and re-applying updates, or by using a smoother or factor graph.

#### Uncertainty-Weighted Combination

For two independent, unbiased estimates $(\mathbf{x}_1, \mathbf{P}_1)$ and $(\mathbf{x}_2, \mathbf{P}_2)$ of the same quantity, the minimum-variance combination is:

$$\mathbf{P}_f = \left(\mathbf{P}_1^{-1} + \mathbf{P}_2^{-1}\right)^{-1},\qquad \mathbf{x}_f = \mathbf{P}_f\left(\mathbf{P}_1^{-1}\mathbf{x}_1 + \mathbf{P}_2^{-1}\mathbf{x}_2\right)$$

This assumes the errors are **independent**. When tracks come from sources that share information (two trackers fed by the same sensor, or tracks that already incorporated each other's data), independence fails, and the formula becomes overconfident. **Covariance intersection** gives a consistent result without knowing the correlation, for a weight $\omega\in[0,1]$:

$$\mathbf{P}_{ci}^{-1} = \omega\,\mathbf{P}_1^{-1} + (1-\omega)\,\mathbf{P}_2^{-1},\qquad
\mathbf{P}_{ci}^{-1}\mathbf{x}_{ci} = \omega\,\mathbf{P}_1^{-1}\mathbf{x}_1 + (1-\omega)\,\mathbf{P}_2^{-1}\mathbf{x}_2$$

with $\omega$ chosen to minimize the trace or determinant of $\mathbf{P}_{ci}$. It is more conservative, and the cost is wider uncertainty.

#### Handling Sensor Disagreement

- **Gate before fusing.** If two sensors' estimates differ by more than their combined uncertainty allows (a large normalized innovation), do not average them. Flag a conflict, and use per-sensor health, redundancy, or a conservative union (treat the space as occupied if either sensor reports an obstacle) depending on the cost of each error type.
- **Complementary strengths.** Cameras give classification and fine angular resolution; LiDAR gives precise range; radar gives direct velocity and works in poor visibility. Fusion logic can reflect this through per-sensor measurement noise models that vary with range, angle, and conditions.
- **Per-sensor health gating.** Down-weight or exclude a sensor whose diagnostics report degraded data (see the monitoring section).

---

### World Model Stage

The world model is the persistent state that downstream modules query. Choose representations by what consumers ask.

| Representation | Content | Typical consumer |
| --- | --- | --- |
| **Object list** | Tracked objects with state, class, size, uncertainty | Behavior planning, prediction, safety monitors |
| **2D occupancy grid / costmap** | Per-cell occupancy probability or traversal cost | Navigation, local planning |
| **3D voxel map / TSDF / OctoMap-style tree** | Volumetric occupancy or distance field | 3D planning, manipulation, aerial robots |
| **Semantic map** | Labeled regions or landmarks | Task-level planning, human interaction |
| **Elevation / height map** | Terrain height and traversability | Legged and off-road robots |
| **Scene graph** | Objects and relations | High-level reasoning |

#### Probabilistic Occupancy Update

Occupancy grids commonly use log-odds so that updates are additions. For a cell $m_i$ and measurement $z_t$:

$$l_t(m_i) = l_{t-1}(m_i) + \log\frac{p(m_i\mid z_t)}{1 - p(m_i\mid z_t)} - l_0$$

where $l_0$ is the prior log-odds, and the occupancy probability is recovered as $p = 1/(1+e^{-l})$. Clamping log-odds to a range (for example $[-4, 4]$) keeps cells responsive to change, since a cell with a very high count would need many contradicting observations to flip.

```python
import numpy as np

def update_grid(L, occ_cells, free_cells,
                l_occ=0.85, l_free=-0.40, l_min=-4.0, l_max=4.0):
    """
    L: 2D log-odds array (modified in place).
    occ_cells, free_cells: (K,2) integer cell indices touched by this scan.
    Free cells come from ray casting (for example Bresenham) from sensor to hit.
    """
    for cells, delta in ((free_cells, l_free), (occ_cells, l_occ)):
        if len(cells):
            cells = np.unique(cells, axis=0)          # one update per cell per scan
            L[cells[:, 0], cells[:, 1]] += delta
    np.clip(L, l_min, l_max, out=L)

def probability(L):
    return 1.0 / (1.0 + np.exp(-L))
```

**Dynamic objects in grids.** Static-map updates smear moving objects into trails of occupied cells. Mitigations: separate dynamic objects (handled by the tracker) from static structure before updating the grid, use shorter memory (stronger decay) in the local map, and clear free space with ray casting when a previously occupied cell is observed empty.

**Design guidance for world models**

- Keep the model **time-stamped** and answer queries "as of time $t$", extrapolating objects when asked.
- Bound memory (rolling local maps, tiled storage) and update cost.
- Separate the local, short-horizon map (robot-centric, fast) from the global map (slow, persistent, produced by mapping or SLAM).
- Distinguish **unknown** from **free**. Treating unobserved space as free is a common safety bug, so represent unknown explicitly and let the planner choose how to treat it.

---

### Execution Architecture (ROS 2 Oriented)

#### Composition and Process Layout

Separate processes isolate faults but add serialization and copy overhead. For high-bandwidth perception streams (images, point clouds), run the stages that exchange large messages in **one container process as composable nodes** with **intra-process communication**, which can pass messages without serialization. Components can still be split across processes when fault isolation matters more than latency.

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode

def generate_launch_description():
    intra = {"use_intra_process_comms": True}
    container = ComposableNodeContainer(
        name="perception_container",
        namespace="",
        package="rclcpp_components",
        executable="component_container_mt",     # multi-threaded executor
        composable_node_descriptions=[
            ComposableNode(package="my_perception", plugin="my_perception::RectifyNode",
                           name="rectify", extra_arguments=[intra],
                           parameters=[{"calibration_file": "/etc/robot/cam_front.yaml"}]),
            ComposableNode(package="my_perception", plugin="my_perception::DetectorNode",
                           name="detector", extra_arguments=[intra],
                           parameters=[{"engine_path": "/opt/models/detector_v3.engine"}]),
            ComposableNode(package="my_perception", plugin="my_perception::TrackerNode",
                           name="tracker", extra_arguments=[intra]),
        ],
        output="screen",
    )
    return LaunchDescription([container])
```

Intra-process behavior depends on the ROS 2 distribution, message type, QoS, and number of subscribers. Some configurations still copy. Verify with profiling instead of assuming zero copy.

#### A Stage Node That Propagates Stamps and Measures Latency

```cpp
#include <chrono>
#include <memory>
#include <rclcpp/rclcpp.hpp>
#include <rclcpp_components/register_node_macro.hpp>
#include <sensor_msgs/msg/image.hpp>
#include <vision_msgs/msg/detection2_d_array.hpp>

namespace my_perception {

class DetectorNode : public rclcpp::Node {
 public:
  explicit DetectorNode(const rclcpp::NodeOptions& opts) : Node("detector", opts) {
    max_age_s_ = declare_parameter<double>("max_input_age_s", 0.10);
    pub_ = create_publisher<vision_msgs::msg::Detection2DArray>(
        "detections", rclcpp::SensorDataQoS());
    sub_ = create_subscription<sensor_msgs::msg::Image>(
        "image_rect", rclcpp::SensorDataQoS().keep_last(1),
        [this](sensor_msgs::msg::Image::ConstSharedPtr img) { on_image(img); });
  }

 private:
  void on_image(sensor_msgs::msg::Image::ConstSharedPtr img) {
    const rclcpp::Time stamp(img->header.stamp, get_clock()->get_clock_type());
    const double age_in = (now() - stamp).seconds();
    if (age_in > max_age_s_) {                 // drop stale input instead of processing it
      ++dropped_stale_;
      return;
    }
    const auto t0 = std::chrono::steady_clock::now();
    auto out = std::make_unique<vision_msgs::msg::Detection2DArray>();
    run_inference(*img, *out);                 // model-specific
    out->header = img->header;                 // propagate measurement stamp and frame
    const double service_s =
        std::chrono::duration<double>(std::chrono::steady_clock::now() - t0).count();
    record_latency(service_s, age_in + service_s);
    pub_->publish(std::move(out));
  }

  void run_inference(const sensor_msgs::msg::Image&, vision_msgs::msg::Detection2DArray&);
  void record_latency(double service_s, double age_out_s);

  double max_age_s_{0.10};
  uint64_t dropped_stale_{0};
  rclcpp::Publisher<vision_msgs::msg::Detection2DArray>::SharedPtr pub_;
  rclcpp::Subscription<sensor_msgs::msg::Image>::SharedPtr sub_;
};

}  // namespace my_perception

RCLCPP_COMPONENTS_REGISTER_NODE(my_perception::DetectorNode)
```

The node drops inputs that are already too old, copies the header (measurement stamp and frame) to the output, and records both service time and age at output for diagnostics.

#### Queues, Backpressure, and Drop Policy

Every inter-stage connection needs a **bounded** buffer and a policy for overload:

| Policy | Behavior | Suited for |
| --- | --- | --- |
| **Latest-only (drop oldest)** | Keep the newest item, overwrite stale ones | Live perception where freshness matters (most detectors, trackers) |
| **Bounded FIFO, drop newest** | Preserve order, discard new arrivals when full | Streams where continuity matters more than freshness |
| **Blocking** | Producer waits | Offline processing and lossless logging only |
| **Decimate** | Process every $n$-th item | Reduce load on non-critical branches |

```python
import threading

class LatestOnly:
    """Single-slot mailbox: the producer overwrites, the consumer takes the newest item."""

    def __init__(self):
        self._cv = threading.Condition()
        self._item = None
        self._closed = False
        self.dropped = 0

    def put(self, item):
        with self._cv:
            if self._item is not None:
                self.dropped += 1          # an unconsumed item was replaced
            self._item = item
            self._cv.notify()

    def get(self, timeout=None):
        with self._cv:
            self._cv.wait_for(lambda: self._item is not None or self._closed, timeout)
            item, self._item = self._item, None
            return item                    # None on timeout or close

    def close(self):
        with self._cv:
            self._closed = True
            self._cv.notify_all()
```

A subscription callback should hand heavy work to a worker through a mailbox like this one instead of blocking the executor, because a blocked callback delays every other callback sharing that executor thread.

**Counters are mandatory.** Report drops (stale, overwritten, decimated) in diagnostics. Silent loss makes a degraded pipeline look healthy.

#### Executors and Threading

- Use a multi-threaded executor and **callback groups** so that independent callbacks run concurrently and a slow one does not starve a time-critical one.
- Dedicate threads to accelerator inference and I/O, and keep control-adjacent callbacks lightweight.
- For deterministic latency, use real-time scheduling (`SCHED_FIFO`) for critical threads, CPU pinning and isolation, and a real-time kernel configuration where required. Results vary with kernel configuration and hardware.
- Avoid dynamic allocation, locks shared with slow threads, and logging in per-message hot paths. Preallocate buffers and use message pools.

#### QoS Guidance

| Stream | Typical QoS | Rationale |
| --- | --- | --- |
| Raw high-rate sensor data | Best-effort, keep-last small depth | A lost frame is replaced by the next, so retransmission only adds latency |
| Tracked objects / costmaps to planners | Reliable or best-effort with small depth depending on consumer tolerance | Match to how the consumer reacts to a gap |
| Calibration and static configuration | Reliable, transient-local | Late joiners must receive the last value |
| Diagnostics | Reliable, modest depth | Should not be lost, low volume |

Mismatched QoS between publisher and subscriber can silently prevent connection, so verify compatibility during integration testing.

---

### Performance Engineering

#### Measure Before Optimizing

1. **Instrument every stage** for service time, queue wait, input age, output age, and drop counts.
2. **Trace end to end.** Tracing frameworks (for example LTTng-based `ros2_tracing`) and system profilers (`perf`, Nsight Systems on NVIDIA platforms) reveal scheduling gaps, copies, and accelerator idle time that per-node timers miss.
3. **Use percentiles, not means.** The mean hides the tail that causes missed deadlines. Report p50, p95, p99, and maximum over long, loaded runs.

```python
import numpy as np

def summarize_latency(samples_s):
    a = np.asarray(samples_s, dtype=float) * 1e3
    return {
        "n": int(a.size),
        "p50_ms": float(np.percentile(a, 50)),
        "p95_ms": float(np.percentile(a, 95)),
        "p99_ms": float(np.percentile(a, 99)),
        "max_ms": float(a.max()),
    }
```

#### Common Optimizations

| Technique | Effect | Caution |
| --- | --- | --- |
| Reduce input resolution or crop to ROI | Cuts inference and preprocessing cost roughly in proportion to pixel count | Small objects become harder to detect |
| Downsample point clouds | Reduces clustering and registration cost | Thin obstacles can vanish |
| Reduced-precision inference (FP16, INT8) | Lower latency and memory | Re-validate accuracy, INT8 needs calibration data |
| Zero-copy and shared memory | Removes serialization and copies | Depends on middleware, message type, and hardware support |
| Event-driven triggering | Removes asynchronous sampling delay | Needs a defined primary input |
| Pipelining across threads or devices | Raises throughput | Increases in-flight buffers, does not cut latency |
| Skipping frames (decimation) | Reduces load | Increases effective latency to the next update |
| Tracker-guided ROI for detection | Detect only where objects are expected | Needs periodic full-frame scans to find new objects |
| Asynchronous heavy branches | Slow semantic branch runs at a lower rate while fast geometric safety branch runs at full rate | Fusion must tolerate different rates |
| Memory pools and preallocation | Removes allocation jitter | Needs sizing for the worst case |

#### Tiered Pipelines

Safety-relevant perception benefits from a **fast path and a rich path**:

- **Fast path:** simple geometric obstacle detection from LiDAR or depth at high rate and low latency, with conservative behavior and minimal dependencies.
- **Rich path:** learned detection, classification, and prediction at a lower rate with higher latency.

The planner consumes both, relying on the fast path for immediate collision avoidance and on the rich path for semantics-aware decisions. A failure in the rich path degrades behavior but does not remove the basic safety function.

#### Load Shedding

When compute is insufficient, shed load deliberately and visibly: lower the rate of non-critical branches first, reduce resolution or model size, shrink the region of interest, and report the degraded mode. Do not let queues grow and let latency absorb the overload.

---

### Robustness, Degradation, and Safety

#### Failure Modes to Design For

| Failure | Example | Mitigation |
| --- | --- | --- |
| **Sensor loss or stall** | Cable fault, driver crash | Freshness monitor, watchdog, fallback to remaining sensors |
| **Sensor degradation** | Dirty lens, rain on LiDAR window, glare, low light | Quality metrics (blur, contrast, point density, return ratio), reduced confidence |
| **Calibration drift** | Loosened mount | Cross-sensor consistency checks, scheduled recalibration |
| **Timing faults** | Clock step, large jitter, out-of-order data | Monotonicity checks, age limits, resynchronization handling |
| **Compute overload** | GPU contention, thermal throttling | Load shedding, rate monitoring, thermal monitoring |
| **Out-of-distribution input** | Unfamiliar environment or object class | Confidence monitoring, input statistics checks, conservative fallbacks |
| **Software faults** | Crash, deadlock, memory leak | Process supervision, lifecycle management, watchdogs, resource monitoring |
| **Adversarial or spoofed input** | Reflective interference, sensor spoofing | Cross-sensor consistency, plausibility checks [Inference: effectiveness depends on the threat model] |

#### Health Monitoring

Each stage publishes a health summary: input rate versus expected, output rate, age at output, drops, internal quality metrics (detection count trends, tracker covariance size), and an overall state. A supervisor aggregates these into a pipeline-level state and publishes it with the outputs.

```mermaid
stateDiagram-v2
    [*] --> Initializing
    Initializing --> Nominal: all required stages healthy
    Nominal --> Degraded: one sensor or branch lost, or confidence low
    Degraded --> Nominal: recovered and stable for a hold time
    Degraded --> Limited: coverage or accuracy below minimum
    Limited --> Degraded: partial recovery
    Limited --> Failed: no valid output or deadline repeatedly missed
    Nominal --> Failed: critical stage fault
    Failed --> Initializing: restart or operator reset
    Failed --> [*]
```

The consumer needs rules tied to these states: for example, in **Degraded** reduce speed and increase margins, in **Limited** allow only a minimal safe stop or very slow motion, and in **Failed** execute a safe stop. Use **hysteresis and hold times** when returning to better states to avoid oscillation.

#### Freshness Contract

Every output carries enough information for the consumer to check:

$$\text{age} = t_{\text{now}} - t_{\text{stamp}} < \tau_{\max}$$

A consumer treats data older than $\tau_{\max}$ as invalid. The same rule applies *inside* the pipeline: a stage that receives input older than its limit drops it and counts the event.

#### Unknown Space and Conservative Defaults

- Represent **unknown** explicitly (not as free).
- When a stage cannot produce a trustworthy result, publish an explicit **invalid** or **degraded** output, not stale data or an empty list that reads as "nothing here".
- An empty object list is ambiguous (clear scene, or detector failure?), so pair it with a coverage and health indicator.

#### Safety Considerations

- Perception used for a safety function typically needs an engineering safety argument, redundancy, diagnostic coverage, and certified components where a standard requires them. Relevant standards depend on the domain (for example ISO 10218 for industrial robots, ISO 3691-4 for driverless industrial trucks, ISO 13482 for personal care robots, ISO 26262 and ISO 21448 for road vehicles). Applicable requirements vary, so consult the standards and a safety engineer for the actual system.
- A learned component inside a safety function generally needs independent runtime monitors (geometric plausibility checks, a redundant simple detector, bounds on outputs) in addition to offline validation.
- Separate safety-rated sensing and logic from the best-effort perception stack. A general-purpose perception pipeline should not be the sole mechanism for a safety function.

---

### Configuration, Versioning, and Deployment

- **Parameters in files, not code.** Load YAML parameter files, validate them at startup (ranges, consistency such as matching resolutions), and log the effective configuration.
- **Immutable, versioned artifacts.** Package model weights or engines, preprocessing definitions, class maps, calibration files, and parameter sets with explicit versions and hashes. Record the versions in every output's provenance field.
- **Hardware-specific builds.** Optimized inference engines are typically specific to GPU architecture and library versions, so rebuild or cache per target and detect mismatches at startup.
- **Containerization.** Pin library and driver versions in container images so that a pipeline behaves the same in CI, simulation, and on the robot.
- **Lifecycle management.** Use managed (lifecycle) nodes so a supervisor can configure, activate, deactivate, and restart stages in a defined order, and so a stage that fails to configure does not publish garbage.
- **Staged rollout.** Deploy new models or parameters first in shadow mode (running in parallel, outputs logged but not used), then on a small subset of robots, then broadly, with rollback available.
- **Security.** Treat network and file inputs as untrusted, verify model and calibration artifact integrity (for example signatures or hashes), and restrict network exposure of sensor and diagnostic interfaces.

---

### Testing and Evaluation

#### Test Pyramid for Perception

| Level | Scope | Examples |
| --- | --- | --- |
| **Unit tests** | Single functions and stage logic | Voxel filter on a known cloud, tracker on synthetic trajectories, transform handling |
| **Component tests** | One stage with recorded inputs | Detector on a labeled image set, tracker on recorded detections |
| **Integration tests** | Multiple stages and middleware | End-to-end replay of recorded sensor data with timing checks |
| **Simulation tests** | Full pipeline against a simulator | Scenario libraries, sensor noise models, fault injection |
| **Hardware-in-the-loop** | Real compute and sensors on a bench | Timing, thermal, throughput under load |
| **Field tests** | Real environment | Long-duration soak, edge cases, data collection |

#### Deterministic Replay

Record raw sensor topics (with transforms and calibration) in a bag format (for example rosbag2 with the MCAP storage plugin), and replay with simulated time so stages see the original timing:

```bash
# Record raw inputs plus transforms
ros2 bag record -s mcap /camera/image_raw /lidar/points /imu/data /tf /tf_static

# Replay with the recorded clock, nodes run with use_sim_time
ros2 bag play my_run --clock
ros2 launch my_perception pipeline.launch.py use_sim_time:=true
```

Replay is repeatable only to the extent the pipeline is deterministic. Multi-threading, GPU kernels with non-deterministic reductions, and wall-clock-dependent logic can change results between runs, so regression tests should compare metrics within tolerances rather than demanding bit-identical output.

#### Metrics

| Aspect | Metrics |
| --- | --- |
| **Detection** | Precision, recall, average precision at IoU thresholds, per-class and per-range breakdowns |
| **Tracking** | MOTA, MOTP, IDF1, HOTA, ID switches, track fragmentation, false and missed tracks |
| **State accuracy** | Position and velocity error, normalized estimation error squared (NEES) for consistency |
| **Mapping / free space** | Occupancy IoU, free-space precision on safety-critical regions |
| **Calibration of confidence** | Reliability diagrams, expected calibration error |
| **Timing** | Latency p50/p95/p99/max, jitter, output rate, drop rate, deadline-miss count |
| **Resources** | CPU, GPU, memory, power, temperature |
| **Availability** | Fraction of time in Nominal, mean time between failures, recovery time |

**Estimator consistency.** A tracker reporting covariance $\mathbf{P}$ should produce errors consistent with it. The normalized estimation error squared:

$$\text{NEES} = (\mathbf{x} - \hat{\mathbf{x}})^\top \mathbf{P}^{-1}(\mathbf{x} - \hat{\mathbf{x}})$$

averaged over many trials should be close to the state dimension if the filter is consistent. Persistently larger values indicate overconfidence, which is dangerous for downstream consumers.

#### Evaluation Practice

- Evaluate on **held-out data** that represents the deployment domain, and stratify by conditions (lighting, weather, range, occlusion, object size).
- Weight metrics by **operational risk**: missing a pedestrian at 5 m matters more than missing a distant cone.
- Track metrics over time in CI, and gate merges on regressions in both accuracy and latency.
- Test **failure injection**: drop a sensor, delay messages, corrupt calibration, flood a queue, kill a node, and verify that the health state, fallback behavior, and recovery match the design.
- Keep a curated library of **hard cases** found in the field, and add each new failure to the regression set.

---

### Worked Example: Obstacle Perception for a Mobile Robot

#### Specification

| Item | Value (illustrative) |
| --- | --- |
| Platform | Differential-drive indoor/outdoor mobile robot, maximum speed 2 m/s |
| Sensors | Two cameras at 30 Hz, one 3D LiDAR at 10 Hz, IMU at 200 Hz, wheel odometry at 50 Hz |
| Outputs | Tracked obstacle list and local costmap at 10 Hz |
| Deadline | Output age of at most 100 ms measured from the LiDAR sweep reference time |
| Fast path | LiDAR ground removal, clustering, occupancy grid; no learned components |
| Rich path | 2D detector on both cameras, camera-LiDAR association to label clusters |
| Degraded behavior | Camera loss: continue with geometric obstacles, mark all as unclassified, reduce speed limit. LiDAR loss: stop |

#### Design Decisions

1. **Event-driven on LiDAR.** The fast path triggers on each LiDAR sweep (deskewed with IMU and odometry), so there is no asynchronous sampling penalty at the primary sensor.
2. **Working frame.** Everything inside the pipeline is expressed in a gravity-aligned odometry frame, so tracks do not need robot-motion correction for age compensation.
3. **Camera semantics are asynchronous.** The detector runs at camera rate on a separate thread with a latest-only mailbox. Its detections are held for a short window and associated with the nearest LiDAR sweep by time, tolerating a few tens of milliseconds of difference, and the association gate accounts for the resulting displacement ($v\,\delta t$).
4. **Late fusion at track level.** Geometric clusters form tracks. Class labels from the camera path are attached to tracks as attributes with confidence, and decay if not refreshed.
5. **Bounded everything.** Single-slot mailboxes for camera frames, a depth-2 queue for LiDAR sweeps with drop-oldest, a limit on cluster count, a cap on track count.
6. **Published output.** The object list carries the sweep stamp, the odometry frame ID, per-object covariance, a quality flag, and the pipeline health state. The costmap is published with the same stamp.

#### Budget Check (illustrative)

| Stage | Budget (ms) |
| --- | --- |
| Sweep acquisition and transport | 15 |
| Deskew, filter, ground removal | 8 |
| Clustering and (parallel) camera association | 35 |
| Tracking | 5 |
| Fusion and attribute update | 7 |
| World model (grid, costmap) | 10 |
| Publication | 5 |
| **Total** | **85** |
| Margin to 100 ms deadline | 15 |

The budget is validated by tracing under load at the 99th percentile, not the mean. If p99 exceeds the deadline, the first levers are downsampling resolution, limiting clustering range, and decimating the rich path, in that order, because they leave the fast path's guarantees intact.

---

### Design Process

1. **Capture requirements** from the consumer: outputs, rates, deadlines, accuracy, availability, safety.
2. **Choose sensors and placement** to meet coverage and redundancy needs, considering blind spots, self-occlusion, and environmental conditions.
3. **Decompose into stages** with explicit contracts (timestamp semantics, frames, uncertainty, quality flags).
4. **Allocate the latency and compute budget** per stage, with margin.
5. **Prototype with recorded data** (replay) so algorithmic choices are made on real sensor behavior.
6. **Instrument from the start** with latency, drops, and quality metrics.
7. **Add degradation and health logic** alongside the nominal path.
8. **Evaluate against metrics** stratified by conditions and range, plus failure-injection tests.
9. **Profile and optimize** the measured bottlenecks.
10. **Deploy incrementally** with shadow mode, versioned artifacts, and monitoring, then feed field failures back into the test library.

---

### Application Variants

| Application | Emphasis | Typical pipeline traits |
| --- | --- | --- |
| **Mobile navigation** | Latency, free space, dynamic obstacles | LiDAR or depth fast path, occupancy and costmaps, tracking of moving objects |
| **Manipulation / bin picking** | Pose accuracy, calibration, clutter | RGB-D segmentation, instance pose estimation, hand-eye calibration, grasp candidate scoring, lower rate and higher accuracy |
| **Visual inspection** | Repeatability, image quality, throughput | Controlled lighting, hardware triggering, defect detection, traceability of every image and decision |
| **Human-robot collaboration** | Safety, human detection and tracking, speed and separation | Redundant sensing, safety-rated components, conservative uncertainty handling |
| **Outdoor and field robotics** | Environmental robustness, terrain | Multi-modal fusion (radar, thermal), terrain traversability, weather-adaptive confidence |
| **Aerial robots** | Tight SWaP (size, weight, power), low latency | Lightweight visual-inertial pipelines, onboard 3D mapping, strict compute limits |

---

### Common Pitfalls

1. Stamping outputs with the publish time instead of the measurement time, which hides latency and corrupts fusion.
2. Unbounded queues that convert overload into ever-growing latency.
3. Running a stage on a fixed timer when an event-driven trigger would remove sampling delay.
4. Reporting mean latency, then missing deadlines at the 99th percentile.
5. Looking up transforms at "latest" time instead of the measurement time.
6. Treating unknown space as free, or an empty object list as proof that the scene is clear.
7. Overconfident covariance from fusing correlated estimates as if they were independent.
8. Uncalibrated detector scores used as probabilities in gating and track confirmation.
9. No health or degradation logic, so a failed sensor silently produces plausible but wrong output.
10. Tuning on a single dataset and discovering domain shift (new lighting, surfaces, sensor mounting) in the field.
11. Tight coupling between stages through undocumented assumptions (frame, units, ordering) instead of explicit contracts.
12. Optimizing a stage by intuition without tracing, while the real bottleneck is a copy, a lock, or a scheduling gap.
13. Allowing online parameter or model updates to change behavior without versioning and rollback.
14. Treating a general-purpose perception stack as a safety function without independent monitoring and a safety argument.
15. Test data that never exercises failure conditions (sensor dropout, clock jumps, overload).

---

**Key Points**

- Design a perception pipeline backward from the consumer: derive the deadline, rate, accuracy, and availability from the robot's dynamics and task, then allocate a latency and compute budget across stages.
- End-to-end latency is the sum of sensing, transport, queueing, and processing times. Asynchronous stages add up to a full period of extra staleness, event-driven stages avoid it, and pipelining raises throughput without reducing latency.
- Stages communicate through explicit contracts carrying measurement timestamps, frame IDs, units, uncertainty, quality flags, and provenance. Every stage propagates the measurement stamp and never replaces it with the publish time.
- Detection can be classical, learned, or hybrid. Learned components need optimized, versioned inference artifacts, calibrated confidences, and runtime monitors.
- Tracking uses state estimation, gating (Mahalanobis distance against a chi-square threshold), assignment (Hungarian algorithm), and a defined track lifecycle. Pipeline latency is compensated by predicting state forward and inflating covariance.
- Fusion level (early, feature, late) trades information preservation against modularity and graceful degradation. Fuse with uncertainty, use covariance intersection when correlations are unknown, and gate before combining.
- World models should be time-stamped, bounded in memory, and explicit about unknown space. Occupancy grids update in log-odds with clamping.
- Execution design needs bounded queues with explicit drop policies, composable nodes with intra-process communication where appropriate, appropriate QoS, careful threading, and preallocation, all verified with tracing and percentile latency metrics.
- Robust pipelines publish health, define degradation modes with hysteresis, enforce freshness limits, and are validated with failure injection. Safety functions need independent monitors and a proper safety argument.
- Reproducible replay, stratified metrics, versioned artifacts, staged rollout, and a growing library of field failures make the pipeline maintainable over its lifetime.

**Conclusion**

A perception pipeline succeeds when its interfaces, timing, and failure behavior are engineered with the same care as its algorithms. The approach is to derive the budget from the consumer's needs, decompose the system into stages with explicit contracts that preserve measurement time and uncertainty, choose fusion and world-model representations that match how outputs are used, execute with bounded buffering and measured performance, and expose health so that consumers can react to degradation. Verification through deterministic replay, stratified metrics, and failure injection, together with versioned deployment and monitoring, keeps the pipeline trustworthy as hardware, environments, and models change. Latency figures, thresholds, and framework behavior vary by platform and workload, so confirm all of them by measurement on the target system.

**Related Topics**

- Multi-object tracking algorithms (JPDA, MHT, random finite sets, learned trackers)
- BEV (bird's-eye-view) fusion architectures and sparse 3D detection
- Visual-inertial and LiDAR-inertial odometry as inputs to perception
- SLAM and map management for the global world model
- Uncertainty estimation for learned models (ensembles, evidential methods, calibration)
- Real-time scheduling, `PREEMPT_RT`, and CPU/GPU resource isolation
- ROS 2 executors, callback groups, loaned messages, and type adaptation
- Accelerator deployment (TensorRT, ONNX Runtime, quantization, model compression)
- Functional safety and SOTIF for perception systems
- Simulation, synthetic data, and scenario-based validation
- Dataset management, labeling workflows, and active learning from field failures
- Observability: tracing, metrics, and fleet-level monitoring of perception health