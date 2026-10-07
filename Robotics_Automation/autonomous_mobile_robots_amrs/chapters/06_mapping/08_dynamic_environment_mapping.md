## Dynamic Environment Mapping

### Overview

Dynamic environment mapping addresses a limitation shared by the mapping approaches covered elsewhere in this chapter: occupancy grid mapping, feature-based mapping, topological mapping, semantic mapping, and 3D point cloud mapping all fundamentally assume a largely static world, where mapped structure remains fixed over the timescale of the mapping process. Real environments in which Autonomous Mobile Robots (AMRs) operate routinely violate this assumption — people walking through a warehouse, other vehicles sharing a facility, doors opening and closing, furniture being rearranged — and dynamic environment mapping encompasses the techniques used to detect, model, and appropriately handle this class of change so that moving or changing content does not permanently corrupt an otherwise static map.

### Why Static-World Assumptions Break Down

**Key Points**

- A standard occupancy grid's binary Bayes filter update accumulates evidence over time under the implicit assumption that a cell's true occupancy state does not change; a genuinely moving object violates this assumption, and without additional handling, its transient presence can leave a persistent "ghost" trace in the map long after the object has moved on.
- Feature-based and topological maps built on landmark or place stability assumptions can become stale or inconsistent if the underlying physical landmarks move or the environment's connectivity changes (a previously open doorway becomes blocked, a piece of furniture used as a mapped landmark is relocated).
- Dynamic content also complicates real-time obstacle avoidance and localization: a moving obstacle must be distinguished from the static map structure both for safe navigation (it needs to be avoided differently than a permanent wall) and for accurate localization (matching current sensor readings against a static map should not be confused by transient dynamic content).

### Categories of Environmental Change

| Category | Timescale | Example | Typical Handling Approach |
| --- | --- | --- | --- |
| Highly dynamic (moving in real time) | Seconds | People walking, other vehicles moving | Separate real-time object tracking, excluded from the persistent static map |
| Semi-static / low-dynamic | Minutes to hours | A door opened or closed, a cart temporarily parked | Map update mechanisms that can revise previously mapped occupancy over moderate timescales |
| Quasi-static (long-term change) | Days to months | Furniture rearrangement, seasonal changes, facility layout changes | Periodic re-mapping, long-term map maintenance strategies |

Different categories of change generally require different mitigation strategies, since a technique well suited to filtering out a person walking past (a highly dynamic, short-duration event) is generally not the same mechanism used to update a map after a facility's furniture has been permanently rearranged (a quasi-static, long-duration change).

### Detecting Dynamic Content

#### Motion-Based Detection

Comparing successive sensor scans (LiDAR or depth data) captured from known robot poses allows apparent inconsistencies — points that appear in one scan but not in a subsequent scan from a similar or overlapping viewpoint — to be flagged as likely dynamic content, since static structure should produce consistent readings across scans while moving objects will not.

```mermaid
flowchart TD
    A["Sensor Scan at time t"] --> C["Compare against<br/>existing static map /<br/>previous scan"]
    B["Sensor Scan at time t+1"] --> C
    C --> D{"Consistent with<br/>expected static structure?"}
    D -->|Yes| E["Classify as<br/>static / map content"]
    D -->|No| F["Classify as<br/>candidate dynamic content"]
    F --> G["Track as dynamic object<br/>(separate from static map)"]
    E --> H["Update persistent<br/>static map"]
```

#### Object Tracking-Based Detection

Rather than relying purely on scan-to-scan or scan-to-map inconsistency, many systems run a dedicated object detection and tracking pipeline (conceptually related to the object-level perception discussed under semantic mapping) to explicitly identify and track known dynamic object categories — people, vehicles, other robots — separately from the static mapping pipeline entirely, using the tracked object positions to actively exclude those regions from static map accumulation while they are occupied by a tracked dynamic entity.

#### Semantic Priors for Dynamics

Semantic classification can inform expectations about which categories of detected content are likely to be dynamic versus static — a detected "person" or "vehicle" object class carries a strong prior expectation of movement, while a "wall" or "structural" class carries a strong prior expectation of permanence, allowing a semantic mapping layer to inform how aggressively different map regions or object instances should be treated as candidates for exclusion or rapid map revision.

### Filtering Dynamic Content from Static Maps

**Key Points**

- **Temporal filtering / evidence decay**: rather than treating accumulated occupancy evidence as permanent, some mapping systems apply a decay mechanism, gradually reducing confidence in a cell's occupancy state if it is not repeatedly re-confirmed by subsequent observations, allowing transient dynamic content to naturally fade from the map over time rather than persisting indefinitely.
- **Short-term vs. long-term map layers**: maintaining two separate map layers — a short-term (recent) layer that reflects the most current sensor observations and can change rapidly, and a long-term (stable) layer that only incorporates content confirmed as persistent across many observations over a longer time window — allows a system to distinguish between transient dynamic content and genuinely static structure without conflating the two in a single representation.
- **Explicit dynamic object masking**: when a dedicated object tracking pipeline identifies a region as currently occupied by a tracked dynamic entity, that region can be explicitly excluded from static map accumulation for the duration the tracked object occupies it, preventing the dynamic object from ever being incorporated into the persistent static map at all.

### Dynamic Occupancy Grids

An extension of the standard occupancy grid formulation explicitly models per-cell dynamics, rather than treating occupancy as a single static probability, using approaches such as:

- **Particle-based dynamic occupancy grids**: representing each cell's state using particles that carry both an occupancy hypothesis and an estimated velocity, allowing the grid to represent not just whether a cell is currently occupied but also whether that occupancy is likely moving, and if so, in what direction — enabling short-term prediction of how currently observed dynamic occupancy is likely to evolve in the immediate future.
- **Multi-hypothesis occupancy states**: extending the binary (occupied/free) or ternary (occupied/free/unknown) occupancy grid state to explicitly include a "dynamic" classification alongside static occupied/free states, allowing downstream consumers (path planners, in particular) to apply different handling logic to dynamic versus static occupied cells.

### Simultaneous Localization, Mapping, and Moving Object Tracking (SLAMMOT)

A more tightly integrated approach, sometimes referred to as SLAMMOT (Simultaneous Localization, Mapping, and Moving Object Tracking), jointly addresses static map building, robot localization, and dynamic object tracking within a unified estimation framework, rather than treating dynamic object filtering as a separate preprocessing step applied before an otherwise conventional static SLAM pipeline. This tighter integration can, in principle, allow information about detected dynamic objects to inform the static mapping and localization process (and vice versa) more coherently than a strictly sequential filter-then-map pipeline, though it introduces additional estimation complexity by jointly reasoning about both a persistent static structure and a variable number of independently moving tracked entities within the same framework.

### Long-Term Map Maintenance

Beyond real-time filtering of moving objects, dynamic environment mapping also encompasses the longer-timescale problem of keeping a persistent map accurate as an environment undergoes gradual, quasi-static change over days, weeks, or months of operation.

**Key Points**

- **Periodic re-verification**: revisiting previously mapped areas over the course of normal operation and comparing current observations against the existing map allows a system to detect regions that have changed since they were last mapped, flagging them for update.
- **Confidence decay for infrequently revisited areas**: map regions that have not been recently re-observed can be assigned progressively lower confidence over time, reflecting the increasing likelihood that unobserved changes may have occurred, without requiring an explicit re-mapping trigger.
- **Selective re-mapping**: rather than requiring a full re-mapping pass across the entire environment whenever change is suspected, some systems support incremental, localized re-mapping of only the specific regions where change has been detected or is suspected, reducing the operational cost of long-term map maintenance compared to periodic full re-mapping.
- [Inference] The appropriate re-verification frequency and confidence decay rate for a given deployment generally depend on how quickly the specific environment is expected to change, and are typically tuned based on observed or anticipated environmental change patterns for that deployment rather than fixed by a universal standard.

### Implications for Localization

**Key Points**

- Attempting to localize against a static map using sensor data that includes significant dynamic content (people, moving objects) can degrade localization accuracy if those dynamic readings are naively included in the scan-matching or feature-matching process used for pose estimation.
- Many practical localization pipelines explicitly filter out detected dynamic content (using the same detection techniques described above) before performing scan matching or feature-based localization against the static map, so that only genuinely static structure contributes to the pose estimate.
- In highly dynamic environments (crowded spaces, busy warehouse aisles), a sufficiently large fraction of sensor readings being dynamic content can, in principle, reduce the amount of usable static structure available for reliable localization, particularly in already feature-sparse environments where every additional lost static observation matters more.

### Common Failure Modes

- **Persistent ghost artifacts from unfiltered dynamic content**: a mapping pipeline lacking any dynamic content detection or evidence decay mechanism can accumulate long-lived, incorrect obstacle representations from objects that have long since moved away.
- **Over-aggressive evidence decay eroding genuinely static structure**: a decay mechanism tuned too aggressively can cause legitimately static, but infrequently re-observed, map regions to lose confidence and effectively "disappear" from the map even though no actual environmental change occurred.
- **Misclassifying static content as dynamic (or vice versa)**: an unreliable dynamic-detection mechanism can incorrectly exclude genuinely static structure from the map (if a static object is misclassified as dynamic) or fail to exclude genuinely dynamic content (if a moving object is misclassified as static), each producing a different failure mode in the resulting map quality.
- **Localization degradation from unfiltered dynamic content**: attempting to localize against a static map using raw sensor data that has not been filtered for dynamic content can introduce spurious matching errors, particularly problematic in already feature-sparse or highly dynamic environments.
- **Stale long-term maps in the absence of periodic re-verification**: relying indefinitely on a map built at a single point in time, without any mechanism to detect or incorporate subsequent quasi-static environmental change, causes gradual, uncorrected degradation of map accuracy over extended deployment periods.

**Related Topics**

- Occupancy grid mapping
- Semantic mapping
- Sensor fusion principles
- SLAM (Simultaneous Localization and Mapping)
- Object detection and tracking (Kalman filter-based)
- Map merging and multi-robot mapping