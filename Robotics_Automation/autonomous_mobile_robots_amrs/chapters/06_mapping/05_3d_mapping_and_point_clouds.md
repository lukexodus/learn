## 3D Mapping and Point Clouds

### Overview

3D mapping extends the mapping paradigms covered elsewhere in this chapter — occupancy grids, feature-based maps, topological graphs, and semantic maps — into full three-dimensional space, most commonly represented through point clouds: unordered sets of 3D points, each typically defined by $(x, y, z)$ coordinates and often augmented with additional attributes such as color, intensity, or surface normal information. For Autonomous Mobile Robots (AMRs), 3D mapping is essential wherever the environment cannot be adequately approximated by a single horizontal 2D slice — multi-level structures, uneven or sloped terrain, aerial platforms, or applications requiring detailed 3D scene understanding for manipulation or precise obstacle avoidance.

### The Point Cloud Data Structure

A point cloud is fundamentally a set of points $P = \{p_1, p_2, \ldots, p_n\}$, where each point $p_i$ minimally contains 3D spatial coordinates $(x_i, y_i, z_i)$, and commonly additional per-point attributes:

| Attribute | Description |
| --- | --- |
| Position $(x, y, z)$ | 3D spatial coordinates, typically in meters relative to the sensor or a global reference frame |
| Color (RGB) | Visual color information, when derived from an RGB-D camera or color-registered LiDAR |
| Intensity/reflectivity | Returned signal strength, common in LiDAR point clouds, often correlated with surface material properties |
| Normal vector | The local surface orientation at that point, typically computed from neighboring points rather than measured directly |
| Timestamp | The time at which that specific point was captured, relevant for motion-compensated processing of scanning sensors |

**Key Points**

- Unlike an occupancy grid, a point cloud has no inherent regular structure — points are not arranged in a fixed grid, making certain operations (nearest-neighbor search, spatial queries) require dedicated spatial data structures rather than simple array indexing.
- Point clouds can be extremely dense (millions of points from a high-resolution 3D LiDAR or dense stereo reconstruction) or comparatively sparse, depending on the sensor and scene.
- A single point cloud is typically a snapshot from one sensor viewpoint at one moment in time; building a complete 3D map requires registering (aligning) and merging many such point clouds captured from different robot poses over time.

### Sources of 3D Point Cloud Data

- **3D LiDAR**: mechanically spinning or solid-state LiDAR sensors directly produce dense, accurate 3D point clouds via time-of-flight ranging across multiple vertical scan channels.
- **Stereo vision systems**: as covered previously, stereo camera pairs can generate dense point clouds by triangulating disparity across the full image, producing a colorized point cloud since RGB information is naturally available from the camera images.
- **RGB-D (depth) cameras**: structured-light or time-of-flight depth cameras directly output per-pixel depth values, which combined with the camera's intrinsic calibration can be reprojected into a 3D point cloud, typically with associated color from a paired RGB sensor.
- **Photogrammetry / Structure from Motion (SfM)**: reconstructing 3D structure from a sequence of overlapping 2D images captured from different viewpoints, commonly used for offline, high-detail 3D reconstruction rather than real-time onboard mapping.

### Point Cloud Registration

Before individual point cloud scans (each captured from a different robot pose) can be merged into a unified 3D map, they must be registered — aligned into a common coordinate frame by estimating the relative transformation (rotation and translation) between successive scans.

#### Iterative Closest Point (ICP)

The most widely used point cloud registration algorithm, ICP estimates the rigid transformation that best aligns two point clouds by iteratively:

```mermaid
flowchart TD
    A["Two point clouds:<br/>Source and Target"] --> B["Find nearest-neighbor<br/>correspondences between<br/>source and target points"]
    B --> C["Estimate rigid transform<br/>(rotation + translation)<br/>minimizing correspondence<br/>distance"]
    C --> D["Apply transform to<br/>source point cloud"]
    D --> E{"Converged?<br/>(transform change<br/>below threshold)"}
    E -->|No| B
    E -->|Yes| F["Final aligned<br/>transformation"]
```

1. For each point in the source cloud, finding its nearest-neighbor point in the target cloud (an initial correspondence guess).
2. Computing the rigid transformation that minimizes the sum of squared distances between corresponding point pairs.
3. Applying this transformation to the source cloud and repeating the process until the estimated transformation converges (stops changing significantly between iterations).

**Key Points**

- ICP requires a reasonably good initial alignment guess (e.g., from wheel odometry or IMU-based motion estimation) to converge correctly, since the nearest-neighbor correspondence step can converge to an incorrect local minimum if the two clouds start too far misaligned.
- Variants of ICP (point-to-point, point-to-plane) differ in how the alignment error is measured — point-to-plane ICP, which minimizes the distance from source points to the target surface's local tangent plane rather than to the nearest raw point, generally converges faster and more robustly for structured environments with well-defined surfaces.
- ICP is computationally sensitive to point cloud density and requires efficient nearest-neighbor search structures (commonly k-d trees) to remain tractable for large, dense point clouds.

### Voxel-Based 3D Representations

Because raw point clouds accumulate rapidly and lack inherent spatial structure, many 3D mapping systems convert accumulated point cloud data into a voxel-based representation for more efficient storage and querying.

#### Voxel Grids

A voxel grid discretizes 3D space into a regular array of cubic cells (voxels), analogous to how a 2D occupancy grid discretizes a plane into square cells, with each voxel typically storing an occupancy probability (following the same binary Bayes filter update principles used in 2D occupancy grid mapping, extended to three dimensions) or simply a binary occupied/free/unknown state.

#### OctoMap and Octree-Based Representations

Because a dense voxel grid's memory requirement scales with the *volume* of the mapped space (rather than surface area, as in a 2D grid), naive dense 3D voxel grids quickly become memory-prohibitive for large environments. OctoMap, a widely used framework for 3D robotic mapping, addresses this using an octree data structure, in which large uniform regions (either entirely free or entirely unmapped/unknown) are represented compactly by large tree nodes, while regions containing meaningful detail (near obstacle surfaces) are recursively subdivided into progressively finer voxels — providing substantial memory savings while preserving the same underlying probabilistic occupancy semantics as a dense voxel grid.

### Point Cloud Downsampling and Filtering

Raw point clouds, particularly from high-resolution sensors, often contain far more points than are practically necessary or computationally manageable for real-time processing, motivating several standard preprocessing operations:

| Operation | Purpose |
| --- | --- |
| Voxel grid downsampling | Reduces point density by replacing all points within each voxel with a single representative point (e.g., the centroid), directly trading spatial resolution for reduced point count |
| Statistical outlier removal | Removes isolated, sparse points that are likely sensor noise, based on the local point density around each candidate point |
| Pass-through filtering | Removes points outside a specified spatial range of interest (e.g., discarding points beyond a maximum relevant sensing distance) |
| Ground plane segmentation | Separates points belonging to the traversable ground surface from points representing obstacles, often as a preprocessing step before obstacle-focused processing |

### 3D SLAM

3D SLAM extends the general Simultaneous Localization and Mapping problem to jointly estimate robot pose and a 3D map representation (typically point-cloud- or voxel-based) from 3D sensor data (LiDAR, depth cameras, or stereo vision), following the same general estimation principles (filtering or factor-graph optimization) discussed under feature-based mapping and sensor fusion architectures, but operating over 3D geometric data rather than 2D range scans or sparse 2D features.

**Key Points**

- LiDAR-based 3D SLAM commonly uses scan-to-scan or scan-to-map registration (via ICP or related point cloud alignment techniques) as the primary source of relative pose estimates between consecutive LiDAR scans, often fused with IMU data for improved robustness (LiDAR-inertial odometry).
- Loop closure in 3D SLAM follows the same conceptual pattern established for feature-based 2D SLAM: recognizing a previously visited 3D location (via point cloud or descriptor-based place recognition) allows accumulated drift to be corrected across the trajectory since that location was last visited.
- 3D SLAM is generally more computationally demanding than 2D SLAM, both due to the larger data volumes involved (3D point clouds versus 2D scans) and the higher-dimensional pose space being estimated (6 degrees of freedom — position and orientation in 3D — versus 3 degrees of freedom for planar 2D robot motion).

### 2D vs. 3D Mapping Tradeoffs

| Property | 2D Mapping (Occupancy Grid) | 3D Mapping (Point Cloud / Voxel) |
| --- | --- | --- |
| Suitable terrain | Flat or gently sloped, single-level environments | Multi-level, uneven, or complex 3D structures |
| Data volume | Lower | Substantially higher |
| Computational cost | Lower | Higher, particularly for registration (ICP) and dense voxel storage |
| Sensor requirements | 2D LiDAR sufficient | Requires 3D LiDAR, depth camera, or stereo vision |
| Common AMR applications | Indoor/outdoor ground robots on flat terrain | Aerial robots, legged robots on uneven terrain, detailed obstacle/manipulation-focused perception |

### Applications for AMRs

- **Aerial robot navigation**: drones and other aerial AMRs require full 3D spatial awareness for navigation and obstacle avoidance, since they operate throughout a 3D volume rather than being constrained to a ground plane.
- **Uneven and complex terrain navigation**: ground robots operating on stairs, ramps, or highly irregular outdoor terrain benefit from 3D terrain representation to properly assess traversability, which a purely 2D horizontal-slice representation cannot adequately capture.
- **Manipulation and grasping**: robots with manipulation capabilities require detailed 3D scene understanding (object shapes, precise surface geometry) to plan grasps and manipulation trajectories, which point cloud representations directly support.
- **Overhead/multi-level obstacle detection**: even for otherwise ground-plane-constrained robots, 3D sensing can detect overhanging obstacles (low ceilings, protruding shelving) that a purely 2D horizontal-slice sensor would miss entirely.

### Common Failure Modes

- **Poor ICP initial alignment**: attempting point cloud registration without a sufficiently accurate initial pose guess (e.g., from odometry) can cause ICP to converge to an incorrect local minimum, producing a plausible-looking but geometrically wrong alignment.
- **Memory exhaustion from naive dense voxel storage**: attempting to maintain a dense, uncompressed 3D voxel grid over a large mapped area without octree-based or other compression techniques can quickly exceed practical memory limits.
- **Motion distortion in scanning sensors**: for mechanically scanning 3D LiDAR sensors, robot motion during the scan period (rather than an instantaneous snapshot) can introduce geometric distortion into the resulting point cloud if not properly motion-compensated using synchronized pose/IMU data.
- **Insufficient downsampling causing real-time performance failure**: processing raw, full-density point clouds without appropriate downsampling can exceed available onboard computational budget, particularly for high-resolution 3D LiDAR sensors producing very dense output.
- **Dynamic objects corrupting accumulated 3D maps**: similar to the 2D occupancy grid case, moving objects captured during 3D map accumulation can leave persistent "ghost" geometry in the map if the mapping system lacks a mechanism to identify and remove transient, non-static content.

**Related Topics**

- Occupancy grid mapping
- Stereo vision systems
- Feature-based mapping and SLAM
- Iterative Closest Point (ICP) registration algorithms
- OctoMap and octree-based spatial data structures
- LiDAR-inertial odometry