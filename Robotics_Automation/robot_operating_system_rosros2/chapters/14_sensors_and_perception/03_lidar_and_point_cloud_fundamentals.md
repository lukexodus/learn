## LIDAR and Point Cloud Fundamentals


### Overview

LIDAR (Light Detection and Ranging) sensors measure distance to surrounding surfaces by timing reflected laser pulses, producing either a 2D planar scan (`sensor_msgs/msg/LaserScan`) or a 3D point cloud (`sensor_msgs/msg/PointCloud2`). This section covers the underlying measurement principle, the two standard ROS2 message representations, and the fundamental point cloud operations — filtering, downsampling, transformation — that nearly every lidar-consuming pipeline performs before higher-level processing such as SLAM or obstacle detection.

### Time-of-Flight Measurement Principle

Most lidar sensors compute range from the time delay between an emitted laser pulse and its reflection:

$$d = \frac{c \cdot \Delta t}{2}$$

where $c$ is the speed of light and $\Delta t$ is the round-trip time. Some lidar sensors instead use phase-shift measurement against a continuously modulated beam rather than discrete pulse timing, but the output is functionally equivalent: a range value per beam direction.

**Key Points**

- A 2D lidar sweeps a single beam (or beam array) across a horizontal plane, producing one range value per angular increment. A 3D lidar adds either mechanical rotation of multiple beams at different vertical angles, or solid-state beam steering, producing a full spatial point cloud per scan.
- Lidar range accuracy is fundamentally limited by target surface reflectivity and angle of incidence; highly absorptive, transparent, or glancing-angle surfaces commonly produce dropped or erroneous returns regardless of the sensor's nominal accuracy specification.

### `LaserScan`: The 2D Representation



```
Header header
float32 angle_min          # start angle of the scan [rad]
float32 angle_max          # end angle of the scan [rad]
float32 angle_increment    # angular distance between measurements [rad]
float32 time_increment     # time between measurements [s]
float32 scan_time          # time between scans [s]
float32 range_min          # minimum range value [m]
float32 range_max          # maximum range value [m]
float32[] ranges           # range data [m] (values < range_min or > range_max should be discarded)
float32[] intensities      # intensity data (device-specific units)
```

**Key Points**

- `ranges[i]` corresponds to angle `angle_min + i * angle_increment`, in the sensor's own frame (`header.frame_id`); reconstructing Cartesian coordinates from a `LaserScan` requires this angle-to-index mapping.
- A range value outside `[range_min, range_max]` conventionally represents an invalid or out-of-range reading (e.g., `inf` for no return, or `NaN`), and consuming code must explicitly filter these before further processing rather than treating every array entry as a valid measurement.
- `LaserScan` is strictly planar; it has no notion of vertical structure, which is why 3D lidar sensors use `PointCloud2` instead.

### `PointCloud2`: The 3D Representation

`PointCloud2` is a binary-packed, self-describing message format supporting arbitrary per-point fields (not just x/y/z), which is what makes it suitable for 3D lidar, RGBD cameras, and any other sensor producing spatial point data:



```
Header header
uint32 height
uint32 width
PointField[] fields    # describes the binary layout of each point
bool is_bigendian
uint32 point_step      # length of a point in bytes
uint32 row_step        # length of a row in bytes
uint8[] data           # actual point data, size = row_step * height
bool is_dense          # true if there are no invalid points
```

Each `PointField` entry names an offset, datatype, and count within the per-point byte layout — commonly `x`, `y`, `z` (each `FLOAT32`), and often additional fields like `intensity`, `ring` (which physical beam/laser produced the point, for multi-beam 3D lidar), or `rgb` for colorized point clouds from RGBD sensors.

```mermaid
flowchart TD
    A["PointCloud2.data<br/>(raw byte buffer)"] --> B["PointField: x<br/>offset=0, FLOAT32"]
    A --> C["PointField: y<br/>offset=4, FLOAT32"]
    A --> D["PointField: z<br/>offset=8, FLOAT32"]
    A --> E["PointField: intensity<br/>offset=12, FLOAT32"]
    B --> F[point_step = 16 bytes per point]
    C --> F
    D --> F
    E --> F
```

**Key Points**

- `height == 1` indicates an unorganized point cloud (a flat list of points with no 2D pixel-grid structure, typical of a rotating mechanical lidar sweep); `height > 1` indicates an organized cloud (points arranged in a 2D grid matching a sensor's native scan pattern, typical of RGBD cameras), which certain algorithms (e.g., organized-cloud-aware normal estimation) can exploit for efficiency that unorganized-cloud algorithms cannot.
- `is_dense = false` signals that the cloud may contain invalid points (commonly represented as NaN coordinates) that consuming code must filter, rather than every entry in `data` necessarily being a valid 3D point.
- Directly manipulating the packed binary `data` field is error-prone; libraries such as `sensor_msgs::PointCloud2Iterator` (C++) or `sensor_msgs_py.point_cloud2` (Python) provide field-aware iteration that respects the `PointField` offsets and datatypes automatically.

### Reading Point Clouds (Python)

```python
import sensor_msgs_py.point_cloud2 as pc2

def cloud_callback(msg):
    for point in pc2.read_points(msg, field_names=("x", "y", "z"), skip_nans=True):
        x, y, z = point
        # process point
```

**Key Points**

- `skip_nans=True` is the standard way to respect an `is_dense=false` cloud's invalid-point markers without manually checking each coordinate for NaN.
- Iterating points one at a time in Python is convenient but computationally expensive for large clouds; performance-sensitive processing typically converts to a NumPy structured array (via `ros2_numpy` or manual buffer reinterpretation) to vectorize downstream operations instead.

### Common Point Cloud Filtering Operations

| Operation | Purpose |
| --- | --- |
| **Voxel grid downsampling** | Reduces point count by averaging points within fixed-size 3D grid cells, trading spatial resolution for reduced computational load in downstream processing |
| **Pass-through filtering** | Discards points outside a specified range along one axis (e.g., removing points beyond a robot's operational height range or beyond a maximum useful sensor range) |
| **Statistical outlier removal** | Removes points whose distance to their nearest neighbors deviates significantly from the local average, targeting sparse noise points rather than the main surface structure |
| **Radius outlier removal** | Removes points with fewer than a threshold number of neighbors within a fixed radius, a simpler and computationally cheaper alternative to statistical outlier removal |

$$\text{voxel grid: } (x, y, z) \mapsto \left(\left\lfloor \frac{x}{s} \right\rfloor, \left\lfloor \frac{y}{s} \right\rfloor, \left\lfloor \frac{z}{s} \right\rfloor\right)$$

where $s$ is the voxel edge length; all points mapping to the same voxel index are typically replaced by their centroid.

**Key Points**

- Voxel grid downsampling is very commonly applied as a first processing step before computationally expensive downstream algorithms (registration, segmentation) specifically because raw 3D lidar output at full resolution and high scan rate can easily exceed real-time processing budgets otherwise.
- `[Inference]` The choice of voxel size represents a direct tradeoff between processing speed and geometric fidelity; a voxel size much larger than the smallest obstacle a robot must detect risks losing that obstacle's representation entirely, so voxel size selection should generally be informed by the smallest feature size relevant to the downstream task, not chosen purely for performance.

### Transforming Point Clouds Between Frames

Because a raw point cloud is expressed in the sensor's own frame (`header.frame_id`), transforming it into a robot-centric or world frame (e.g., `base_link` or `map`) for fusion with other sensors or for mapping is a standard early pipeline step, using the same `tf2` lookup and transform-application mechanics as any other spatially-referenced data:

```cpp
#include "tf2_sensor_msgs/tf2_sensor_msgs.hpp"

sensor_msgs::msg::PointCloud2 cloud_out;
geometry_msgs::msg::TransformStamped transform =
    tf_buffer->lookupTransform("base_link", cloud_in.header.frame_id, cloud_in.header.stamp);
tf2::doTransform(cloud_in, cloud_out, transform);
```

**Key Points**

- The lookup timestamp should use the cloud's own capture time (`cloud_in.header.stamp`), following the same time-synchronization principle covered for general transform lookups — using the wrong timestamp here silently applies a transform valid for a different instant than when the points were actually captured, especially problematic for a robot in motion during the scan.

### From Points to Occupancy: Why This Matters Downstream

Point cloud fundamentals underpin nearly every higher-level 3D perception task: obstacle detection thresholds points by height/region, SLAM front-ends extract features or perform scan registration directly on filtered clouds, and costmap generation (in navigation stacks) projects filtered, transformed point clouds into 2D or 3D occupancy representations. Correctly handling frame transformation, invalid-point filtering, and appropriate downsampling at this foundational stage is what makes those downstream algorithms tractable and correct.

**Related Topics**

- Sensor Driver Integration Patterns
- Simulating Cameras, Lidar, and IMU
- Broadcasting and Listening to Transforms
- Costmap Generation and Obstacle Layers in Navigation
- Point Cloud Registration and 3D SLAM Front-Ends