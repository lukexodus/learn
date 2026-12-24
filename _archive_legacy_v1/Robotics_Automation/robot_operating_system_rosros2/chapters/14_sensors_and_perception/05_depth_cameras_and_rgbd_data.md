## Depth Cameras and RGBD Data


### Overview

RGBD (RGB + Depth) cameras combine a standard color image with a per-pixel depth measurement, producing dense 3D spatial information at camera frame rate without the mechanical scanning of a lidar. This section covers the two dominant depth-sensing principles, the standard ROS2 message representations for depth data, and the pipeline for converting a depth image into a usable point cloud.

### Depth Sensing Principles

| Technology | Principle | Characteristics |
| --- | --- | --- |
| **Structured light** | Projects a known infrared pattern onto the scene; deformation of the pattern as seen by an IR camera encodes depth | Effective at short-to-medium range indoors; degrades in bright sunlight (IR pattern washed out) |
| **Time-of-flight (ToF)** | Measures phase shift or time delay of modulated/pulsed IR light reflected per pixel, directly analogous to lidar's ranging principle but across a full 2D sensor array at once | Generally more robust to ambient light than structured light; typically lower spatial resolution |
| **Stereo (active or passive)** | Computes depth via disparity between two synchronized camera views, using either passive ambient texture or an active IR pattern to aid matching on textureless surfaces | Works outdoors; depth accuracy and density depend heavily on scene texture (passive) or projected pattern strength (active) |

**Key Points**

- `[Inference]` Structured-light sensors are widely deployed for indoor robotics (e.g., early-generation consumer RGBD cameras) but are generally unsuitable for outdoor use because strong ambient infrared from sunlight overwhelms the projected pattern, whereas time-of-flight and stereo-based depth sensors tend to be more viable choices for outdoor or mixed-lighting deployments, though technology-specific datasheets should be checked for a given sensor's actual operating envelope.
- Depth accuracy for nearly all consumer-grade RGBD technologies degrades with distance (commonly following a roughly quadratic error growth with range for structured light and ToF), meaning RGBD data is generally most reliable at short-to-medium range and progressively less trustworthy for far-field measurements, distinct from the higher long-range accuracy of most dedicated lidar sensors.

### Message Representations

An RGBD camera driver conventionally publishes a color image, a depth image, and a paired `CameraInfo`, following the same driver conventions covered for general camera pipelines:

```mermaid
flowchart TD
    A[RGBD Sensor] --> B["/camera/color/image_raw<br/>sensor_msgs/msg/Image (rgb8)"]
    A --> C["/camera/depth/image_raw<br/>sensor_msgs/msg/Image (16UC1 or 32FC1)"]
    A --> D["/camera/color/camera_info"]
    A --> E["/camera/depth/camera_info"]
    B --> F[depth_image_proc: register_node]
    C --> F
    D --> F
    E --> F
    F --> G["/camera/depth_registered/image_rect"]
    F --> H["/camera/depth_registered/points<br/>PointCloud2"]
```

**Key Points**

- Depth images are conventionally encoded as either `16UC1` (16-bit unsigned integer, in millimeters, with `0` typically representing an invalid/no-return pixel) or `32FC1` (32-bit float, in meters, with `NaN` representing an invalid pixel) — consuming code must handle whichever encoding a given driver actually publishes, since the two require different invalid-pixel checks.
- Color and depth sensors on an RGBD camera are physically offset from each other (different optical centers), so their raw images are not pixel-aligned by default; a **registration** step is required to warp depth data into the color camera's frame before the two can be combined per-pixel.

### Depth-to-Color Registration

```cpp
// depth_image_proc::RegisterNode conceptually performs:
// for each depth pixel (u, v, depth):
//   1. unproject to 3D point in depth camera's optical frame using depth CameraInfo
//   2. transform 3D point into color camera's optical frame (extrinsic offset)
//   3. project 3D point into color camera's pixel space using color CameraInfo
//   4. write depth value into resulting color-aligned depth image
```

**Key Points**

- Registration requires accurate extrinsic calibration between the depth and color sensors (the fixed spatial offset between their two optical centers), which is typically provided by the camera vendor's factory calibration and exposed via each stream's `CameraInfo`, rather than something a user typically computes independently for a given hardware unit.
- After registration, the "depth_registered" image and the color image are pixel-aligned, meaning pixel `(u, v)` in both refers to the same physical scene point — this alignment is a prerequisite for any per-pixel RGB+depth fusion (e.g., colorized point clouds, or depth-aware object segmentation).

### Depth Image to Point Cloud Conversion

Unprojecting a depth pixel into a 3D point uses the pinhole camera model with the camera's intrinsic matrix:

$$X = \frac{(u - c_x) \cdot Z}{f_x}, \quad Y = \frac{(v - c_y) \cdot Z}{f_y}, \quad Z = \text{depth}(u, v)$$

where $f_x, f_y$ are focal lengths and $c_x, c_y$ are the principal point, all taken directly from the corresponding `CameraInfo.k` matrix.

```mermaid
flowchart LR
    A["Depth Image<br/>(u, v) -> depth value"] --> B[Pinhole Unprojection<br/>using CameraInfo intrinsics]
    C["Registered Color Image<br/>(u, v) -> RGB"] --> D[Per-point Color Assignment]
    B --> E["3D Point (X, Y, Z)"]
    E --> D
    D --> F["Colorized PointCloud2<br/>organized: height > 1"]
```

`depth_image_proc`'s `point_cloud_xyzrgb` node performs exactly this unprojection-plus-colorization automatically, producing a `PointCloud2` where `height > 1` (an **organized** cloud, matching the depth image's own pixel grid), since every pixel in the source depth image maps deterministically to one point in the output cloud, following the same organized/unorganized distinction covered for general point cloud fundamentals.

**Key Points**

- Because an RGBD-derived point cloud is organized, algorithms that exploit 2D pixel-grid neighbor relationships (fast normal estimation, certain segmentation approaches) can run more efficiently on it than on an unorganized cloud from a rotating mechanical lidar, where no such implicit grid structure exists.
- Invalid depth pixels (zero or NaN) propagate as invalid (NaN-coordinate) points in the resulting cloud; an organized cloud is typically `is_dense = false` for exactly this reason, since real depth sensors reliably produce some fraction of invalid pixels per frame (reflective surfaces, out-of-range regions, depth shadow near object edges).

### Depth Shadows and Occlusion Artifacts

Because color and depth sensors observe the scene from slightly different viewpoints, registration can produce **depth shadow** regions — areas visible to the color camera but occluded from the depth sensor's viewpoint (or vice versa) — which appear as bands of invalid depth data along object edges, particularly pronounced for objects close to the camera or with large depth discontinuities relative to background.

**Key Points**

- `[Inference]` Depth shadow artifacts are a geometric consequence of the baseline offset between the two sensors and cannot be fully eliminated through calibration alone; downstream consumers of registered RGBD data should generally expect and tolerate a band of missing depth around sharp depth edges rather than treating its presence as a calibration defect.

### Simulating RGBD Sensors

As covered in sensor simulation, Gazebo Sim's `type="rgbd_camera"` SDF sensor produces the same conceptual output — correlated color image, depth image, and derived point cloud topics — allowing perception pipelines built against `depth_image_proc` and standard RGBD message conventions to be developed and tested in simulation before deployment on real RGBD hardware, consistent with the shared-interface principle discussed for sim-to-real transfer generally.

### Common Integration Pitfalls

| Symptom | Likely Cause |
| --- | --- |
| Colorized point cloud has misaligned RGB and geometry | Registration step skipped, or depth/color extrinsic calibration inaccurate |
| Point cloud has systematic bands of invalid points | Depth shadow at object edges (often expected, not a bug) |
| Depth values appear wildly incorrect at some pixels | Wrong depth encoding assumed (16UC1 millimeters vs. 32FC1 meters) by consuming code |
| Point cloud density drops sharply with distance | Expected structured-light/ToF accuracy falloff at range, not a processing bug |

**Related Topics**

- image_transport and Camera Pipelines
- LIDAR and Point Cloud Fundamentals
- Simulating Cameras, Lidar, and IMU
- Sensor Driver Integration Patterns
- Simulation to Real World Transfer