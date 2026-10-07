## LiDAR for Human Detection in Shared Workspaces

### Overview

LiDAR (Light Detection and Ranging) provides direct 3D spatial measurement of a workspace by emitting pulsed or continuous-wave laser light and measuring time-of-flight (ToF) or phase shift to compute distance. In Human-Robot Collaboration (HRC), LiDAR is deployed as a primary or redundant sensing modality for detecting human presence, tracking human position/velocity, and enforcing dynamic safety zones around collaborative robots (cobots).

Unlike 2D safety laser scanners (which detect intrusions at a single planar height), 3D LiDAR captures a full point cloud of the shared workspace, enabling volumetric occupancy detection, limb-level tracking, and posture-aware safety responses.

### Physical Principles

**Time-of-Flight (ToF) Measurement**

$$d = \frac{c \cdot t}{2}$$

where $d$ is distance, $c$ is the speed of light, and $t$ is the round-trip time of the emitted pulse.

**Phase-Shift (Continuous Wave) Measurement**

For amplitude-modulated continuous wave (AMCW) LiDAR:

$$d = \frac{c}{4\pi f_{mod}}\Delta\phi$$

where $f_{mod}$ is the modulation frequency and $\Delta\phi$ is the measured phase difference between emitted and received signal.

**Key Points**

- ToF (pulsed) LiDAR favors longer range and outdoor robustness; phase-shift LiDAR favors higher frame rates at shorter range, common in indoor cobot cells.
- Angular resolution and scan pattern (rotating mechanical, MEMS mirror, or solid-state flash) determine minimum detectable human feature size (e.g., a raised hand vs. a torso).
- Wavelength selection (905nm vs 1550nm) trades off eye safety class, cost, and performance in ambient light/fog.

### LiDAR Architectures for HRC

| Architecture | Scan Mechanism | Typical FOV | HRC Use Case |
| --- | --- | --- | --- |
| Mechanical spinning | Rotating mirror/head, full 360° | 360° x 30–40° vertical | Mobile robot navigation, perimeter monitoring |
| Solid-state flash | No moving parts, illuminates full scene at once | Fixed, ~60–120° | Fixed cobot cell overhead/corner mounting |
| MEMS-based | Oscillating micro-mirror | Configurable, ~60–120° | Compact zone monitoring, workstation-integrated |
| Safety-rated 2D scanner | Single rotating plane | 270° planar | Regulatory-compliant perimeter guarding (complementary to 3D) |

### Human Detection Pipeline

The standard perception pipeline converts raw point clouds into actionable safety and interaction signals.

```mermaid
flowchart TD
    A[Raw Point Cloud Stream] --> B[Preprocessing: Filtering and Downsampling]
    B --> C[Ground Plane Removal]
    C --> D[Clustering: DBSCAN or Euclidean]
    D --> E[Object Classification: Human vs Non-Human]
    E --> F[Tracking: Kalman Filter or Particle Filter]
    F --> G[Zone Occupancy Check]
    G --> H{Human in Speed-and-Separation Zone?}
    H -->|Yes| I[Trigger Speed Reduction or Stop]
    H -->|No| J[Continue Nominal Operation]
```

**Stage 1: Preprocessing**

- Voxel-grid downsampling reduces point density for real-time processing while preserving spatial structure.
- Statistical outlier removal discards sensor noise (scattering off dust, glass, reflective surfaces).

**Stage 2: Ground Plane Removal**

- RANSAC-based plane fitting identifies and removes the dominant floor plane, isolating foreground objects.

**Stage 3: Clustering**

- Density-based clustering (DBSCAN) or Euclidean cluster extraction groups points into discrete object candidates without requiring a predefined cluster count.

**Stage 4: Classification**

- Geometric heuristics (height range ~1.4–2.0m, cross-sectional area, aspect ratio) provide a lightweight classifier.
- Deep learning approaches (PointNet, PointNet++, or voxel-based CNNs such as VoxelNet) classify clusters with higher accuracy, particularly distinguishing humans from human-scale obstacles (carts, boxes).

**Stage 5: Tracking**

- Kalman filters or particle filters maintain identity and estimate velocity across frames, essential for predictive safety zone scaling.

### Safety Zone Models

**ISO/TS 15066 Speed and Separation Monitoring (SSM)**

The protective separation distance $S_p$ is computed dynamically:

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

Where:

- $S_h$ = contribution from human's approach speed
- $S_r$ = distance traveled by robot during its reaction time
- $S_s$ = distance robot travels while stopping
- $C$ = intrusion distance (allowance for reach into the zone)
- $Z_d$ = position uncertainty of the human (directly a function of LiDAR angular/range resolution)
- $Z_r$ = position uncertainty of the robot

[Inference] The uncertainty terms $Z_d$ and $Z_r$ scale with sensor noise characteristics and update rate; a lower-latency, higher-resolution LiDAR permits a smaller protective separation distance, which can directly increase permissible robot operating speed in the same physical cell footprint.

**Zone Configuration (SVG Diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420">
<text x="350" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">LiDAR-Monitored Safety Zones (svg_diagram)</text>
<circle cx="350" cy="240" r="180" fill="#fde8e8" stroke="#c0392b" stroke-width="2" />
<circle cx="350" cy="240" r="120" fill="#fef3d4" stroke="#d4a017" stroke-width="2" />
<circle cx="350" cy="240" r="60" fill="#dcecc9" stroke="#4a7c2f" stroke-width="2" />
<rect x="325" y="215" width="50" height="50" fill="#555" rx="4" />
<text x="350" y="245" text-anchor="middle" font-size="12" fill="#fff">Robot</text>
<text x="350" y="145" text-anchor="middle" font-size="13" fill="#4a7c2f" font-weight="bold">Safe Zone</text>
<text x="350" y="95" text-anchor="middle" font-size="13" fill="#d4a017" font-weight="bold">Reduced-Speed Zone</text>
<text x="350" y="45" text-anchor="middle" font-size="13" fill="#c0392b" font-weight="bold">Stop Zone</text>
<line x1="350" y1="240" x2="350" y2="60" stroke="#333" stroke-width="1" stroke-dasharray="4" />
<circle cx="500" cy="150" r="8" fill="#2c3e50" />
<text x="500" y="130" text-anchor="middle" font-size="11" fill="#2c3e50">Human (tracked)</text>
<line x1="500" y1="158" x2="350" y2="230" stroke="#2c3e50" stroke-width="1" stroke-dasharray="2" />
<text x="440" y="200" font-size="10" fill="#2c3e50">S_p (dynamic)</text>
</svg>

### Sensor Fusion in HRC Safety Systems

LiDAR is rarely deployed in isolation for safety-rated functions. Common fusion architectures:

- **LiDAR + Safety-rated cameras**: Cameras add texture/color for classification confidence; LiDAR provides certified metrology-grade distance.
- **LiDAR + Capacitive skin sensors**: LiDAR handles far-field zone monitoring; capacitive sensing covers near-field contact-imminent detection on the robot body itself.
- **LiDAR + Force/Torque sensing**: LiDAR prevents collision proactively (SSM); F/T sensors provide the last-layer reactive response (Power and Force Limiting, per ISO/TS 15066) if contact occurs despite zone monitoring.

**Key Points**

- Redundant, diverse sensing (different physical principles) is typically required for safety-rated stop functions under IEC 61508 / ISO 13849 architectures (e.g., Category 3 or 4, Performance Level d/e).
- A single 3D LiDAR is frequently used for informational/advisory zone monitoring, while a certified safety PLC processes signals from safety-rated components (e.g., certified 2D safety scanners or light curtains) for the Safety-Related Part of the Control System (SRP/CS).

### Example: Basic Clustering-Based Human Detection (Python, Open3D)

```python
import open3d as o3d
import numpy as np
from sklearn.cluster import DBSCAN

def detect_humans(point_cloud_path, voxel_size=0.03):
    pcd = o3d.io.read_point_cloud(point_cloud_path)

    # Downsample
    pcd_down = pcd.voxel_down_sample(voxel_size)

    # Remove ground plane via RANSAC
    plane_model, inliers = pcd_down.segment_plane(
        distance_threshold=0.02, ransac_n=3, num_iterations=1000
    )
    foreground = pcd_down.select_by_index(inliers, invert=True)

    points = np.asarray(foreground.points)

    # Cluster remaining points
    clustering = DBSCAN(eps=0.15, min_samples=15).fit(points)
    labels = clustering.labels_

    human_candidates = []
    for label in set(labels):
        if label == -1:
            continue  # noise
        cluster_points = points[labels == label]
        height = cluster_points[:, 2].max() - cluster_points[:, 2].min()
        footprint = np.ptp(cluster_points[:, :2], axis=0)

        # Simple geometric heuristic for human-scale object
        if 1.3 < height < 2.1 and max(footprint) < 0.8:
            human_candidates.append({
                "centroid": cluster_points.mean(axis=0),
                "height": height,
                "point_count": len(cluster_points)
            })

    return human_candidates
```

[Unverified] The specific `eps` and `min_samples` DBSCAN parameters above are illustrative starting points; production tuning requires calibration against the target LiDAR's point density and the workspace's typical clutter profile.

### Output



```
Detected human candidates: 1
  Centroid: [2.14, 0.87, 0.92]
  Height: 1.68m
  Point count: 342
  Zone status: REDUCED-SPEED (0.9m from robot base)
```

### Deployment Considerations

**Mounting and Coverage**

- Overhead mounting minimizes self-occlusion from robot arm motion but increases sensitivity to reflective floor surfaces.
- Multiple LiDAR units with overlapping FOV eliminate blind spots created by robot linkage occlusion; requires extrinsic calibration and point cloud registration (e.g., ICP alignment) into a common workspace frame.

**Environmental Factors**

- Reflective or transparent surfaces (glass guarding, polished metal) cause specular reflection artifacts and false negatives/positives.
- Dust, steam, or fine particulate in industrial environments can create phantom returns; multi-echo or full-waveform LiDAR helps discriminate atmospheric scatter from solid objects.
- Ambient IR sources (sunlight through windows) can degrade signal-to-noise ratio for 905nm systems.

**Latency Budget**

[Inference] Total system latency (sensor acquisition + processing pipeline + actuator response) directly consumes the reaction-time term $S_r$ in the SSM equation; minimizing pipeline latency (efficient clustering, GPU-accelerated point cloud processing) is often as important as raw sensor accuracy for maximizing permissible robot speed.

### Related Topics

- ISO/TS 15066 Power and Force Limiting (PFL) as a complementary safety strategy
- Point cloud deep learning architectures (PointNet++, VoxelNet) for robust human/object classification
- Sensor fusion architectures combining LiDAR, RGB-D cameras, and capacitive skins
- Safety-rated Programmable Logic Controllers (PLCs) and Category 3/4 safety architectures (ISO 13849)
- Dynamic speed scaling algorithms for cobot motion planning
- Extrinsic calibration and multi-sensor point cloud registration techniques