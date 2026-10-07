## Multi-Sensor RTX Rendering for Cameras and LiDAR


### Overview

Isaac Sim's RTX-based sensor simulation renders camera and LiDAR data using the same underlying hardware ray/path-tracing pipeline (RTX GPU cores) that drives Isaac Sim's photorealistic viewport rendering, rather than treating cameras and range sensors as separate, independently implemented subsystems. RTX Lidar sensors are simulated at render time on the GPU with RTX hardware, with their results copied to a dedicated output buffer for downstream use — meaning LiDAR simulation is fundamentally a rendering operation (ray casting through the scene) rather than a purely geometric or analytical range calculation, allowing it to naturally account for occlusion, materials, and complex scene geometry the same way camera rendering does.

### Key Points

- **Shared RTX rendering substrate**: both camera sensors and RTX LiDAR/Radar sensors are built on Isaac Sim's RTX render pipeline; before an RTX LiDAR can render, there must be a camera asset with attributes set appropriately, since the render product infrastructure that drives LiDAR output is the same infrastructure driving camera image output.
- **Render products as the data pipeline backbone**: sensor output flows through a "render product" (a Replicator-managed render target) attached to the sensor prim, from which annotators extract specific data channels (RGB, depth, point cloud, generic model output).
- **Multi-tick rendering for rate-decoupled sensors**: sensors can render at a configured rate independent of the overall simulation frame rate via a `tick_rate` parameter, replacing an older `frameSkipCount`-based approach, allowing e.g. a spinning LiDAR to accumulate a full scan across multiple render ticks at its own physically accurate scan rate.
- **Vendor-modeled LiDAR configuration library**: Isaac Sim ships a library of pre-made LiDAR configuration files modeling specific commercial sensors (Hesai, Ouster, and others), designed as a best-guess approximation of the sensors from publicly available manuals and web pages, unless otherwise noted.
- **API evolution toward an experimental namespace**: RTX sensor APIs have moved from the original `isaacsim.sensors.rtx` extension (deprecated as of Isaac Sim 6.0.0) to `isaacsim.sensors.experimental.rtx`, with accompanying changes to command-based creation patterns, object lifecycle, and multi-tick rendering behavior.
- **Multi-GPU caveats exist**: on systems with multiple GPUs, some RTX LiDAR assets can sometimes cause a fatal application crash accompanied by CUDA error 700 messages, with single-GPU rendering as the documented workaround.

### RTX Sensor Rendering Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" font-family="Helvetica, Arial, sans-serif">
<text x="450" y="28" font-size="18" text-anchor="middle" font-weight="bold">RTX Multi-Sensor Rendering Pipeline (svg_diagram)</text>
<rect x="330" y="55" width="240" height="60" rx="6" fill="#e2e8f0" stroke="#4a5568" />
<text x="450" y="80" font-size="13" text-anchor="middle" font-weight="bold">USD Stage / Scene Geometry</text>
<text x="450" y="98" font-size="10" text-anchor="middle">Materials, meshes, transforms</text>
<rect x="60" y="150" width="220" height="90" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="170" y="175" font-size="12" text-anchor="middle" font-weight="bold">Camera Sensor</text>
<text x="170" y="195" font-size="10" text-anchor="middle">RtxCamera object,</text>
<text x="170" y="210" font-size="10" text-anchor="middle">RGB/depth/segmentation</text>
<text x="170" y="225" font-size="10" text-anchor="middle">annotators</text>
<rect x="340" y="150" width="220" height="90" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="450" y="175" font-size="12" text-anchor="middle" font-weight="bold">RTX Lidar Sensor</text>
<text x="450" y="195" font-size="10" text-anchor="middle">OmniLidar prim,</text>
<text x="450" y="210" font-size="10" text-anchor="middle">GenericModelOutput AOV</text>
<text x="450" y="225" font-size="10" text-anchor="middle">via ray tracing</text>
<rect x="620" y="150" width="220" height="90" rx="6" fill="#fed7d7" stroke="#c53030" />
<text x="730" y="175" font-size="12" text-anchor="middle" font-weight="bold">RTX Radar Sensor</text>
<text x="730" y="195" font-size="10" text-anchor="middle">OmniRadar prim,</text>
<text x="730" y="210" font-size="10" text-anchor="middle">material-aware returns</text>
<rect x="230" y="280" width="440" height="70" rx="6" fill="#dbe9f7" stroke="#2b6cb0" />
<text x="450" y="305" font-size="12" text-anchor="middle" font-weight="bold">Render Product (Replicator)</text>
<text x="450" y="325" font-size="10" text-anchor="middle">Attached per sensor; carries requested AOVs/channels</text>
<text x="450" y="340" font-size="10" text-anchor="middle">at configured tick_rate</text>
<rect x="230" y="390" width="440" height="60" rx="6" fill="#e9d8fd" stroke="#6b46c1" />
<text x="450" y="415" font-size="12" text-anchor="middle" font-weight="bold">Annotators / ROS 2 Helper Nodes</text>
<text x="450" y="433" font-size="10" text-anchor="middle">Extract data → publish as sensor_msgs (Image, LaserScan, PointCloud2)</text>
<line x1="400" y1="115" x2="170" y2="150" stroke="#333" stroke-width="1.2" />
<line x1="450" y1="115" x2="450" y2="150" stroke="#333" stroke-width="1.2" />
<line x1="500" y1="115" x2="730" y2="150" stroke="#333" stroke-width="1.2" />
<line x1="170" y1="240" x2="350" y2="280" stroke="#333" stroke-width="1.2" />
<line x1="450" y1="240" x2="450" y2="280" stroke="#333" stroke-width="1.2" />
<line x1="730" y1="240" x2="550" y2="280" stroke="#333" stroke-width="1.2" />
<line x1="450" y1="350" x2="450" y2="390" stroke="#333" stroke-width="1.2" />
</svg>

### Creating an RTX LiDAR Sensor

```python
# Current API (isaacsim.sensors.experimental.rtx)
from isaacsim.sensors.experimental.rtx import Lidar

# Render at 10 Hz regardless of overall simulation frame rate
lidar = Lidar.create(
    "/World/Lidar",
    config="Example_Rotary",
    tick_rate=10.0,
)
```

For `OmniLidar` prims, `tick_rate` (i.e., `omni:sensor:tickRate`) must equal `omni:sensor:Core:scanRateBaseHz` for scan accumulation and multi-tick rendering to behave correctly — mismatched values cause the LiDAR to emit partial scans every frame instead of accumulating to a full scan, which silently breaks LaserScan publishing and any pipeline expecting a full scan per tick.

### Legacy Command-Based Creation (Deprecated, Pre-6.0)

```python
# Deprecated pattern — isaacsim.sensors.rtx (pre-6.0.0)
import omni.kit.commands

lidar_config = "Example_Rotary"
_, sensor = omni.kit.commands.execute(
    "IsaacSensorCreateRtxLidar",
    path="/sensor",
    parent=None,
    config=lidar_config,
)
```

### API Migration Reference (5.x → 6.0+)

| Legacy (`isaacsim.sensors.rtx`, deprecated) | Current (`isaacsim.sensors.experimental.rtx`) |
| --- | --- |
| `IsaacSensorCreateRtxLidar` Kit command | `Lidar.create(path, config=...)` |
| `IsaacSensorCreateRtxRadar` Kit command | `Radar(path, ...)` |
| `LidarRtx` runtime class | `LidarSensor` wrapping a `Lidar` authoring object |
| `omni:sensor:Core:auxOutputType` (Lidar) | `_replicator:rendervar:GenericModelOutput:channels = ["FULL"]`, or `aux_output_level="FULL"` |
| `frameSkipCount` parameter | `tick_rate` parameter |

Migration for `IsaacSensorCreateRtxIDS` (Idealized Depth Sensor) currently has no equivalent in the experimental namespace; existing code should continue using the deprecated command or author the IDS occupancy prim directly in USD until support lands.

### Runtime Sensor Classes

| Class | Wraps | Data Type |
| --- | --- | --- |
| `CameraSensor` | `RtxCamera` object (requires `(height, width)` resolution) | RGB, depth, normals, segmentation, bounding boxes via standard rendering annotators |
| `TiledCameraSensor` | Multiple cameras batched | Batched rendering into a single tiled texture, or per-camera batched output |
| `LidarSensor` | `Lidar` authoring object | Point cloud / laser scan via `GenericModelOutput` |
| `RadarSensor` | `Radar` authoring object | Radar returns via `GenericModelOutput` |
| `AcousticSensor` | `Acoustic` authoring object | Acoustic sensor returns |

### Auxiliary Output Levels

RTX LiDAR exposes auxiliary data through the `aux_output_level` constructor parameter, with valid values `"NONE"` (default), `"BASIC"`, `"EXTRA"`, and `"FULL"`, controlling how much additional per-return metadata (beyond basic range/angle) is included in the sensor's output stream — higher levels provide richer data (e.g., intensity, object ID, material properties) at correspondingly higher bandwidth/processing cost.

### ROS 2 Publishing Pipeline (OmniGraph)

```mermaid
flowchart TD
    A[On Playback Tick node] --> B[Isaac Create Render Product<br/>input: RTX Lidar prim]
    B --> C[ROS2 RTX Lidar Helper<br/>input type: laser_scan]
    B --> D[ROS2 RTX Lidar Helper<br/>input type: point_cloud]
    C --> E[Publish sensor_msgs/LaserScan<br/>on configured topic]
    D --> F[Publish sensor_msgs/PointCloud2<br/>on configured topic e.g. point_cloud]
    E --> G[RViz2 visualization]
    F --> G
```

### Vendor LiDAR Configuration Library (Illustrative)

| Manufacturer | Model | Config Name |
| --- | --- | --- |
| HESAI | PandarXT-32 | `Hesai_XT32_SD10` |
| Ouster | OS0-128 (10 Hz, 1024 res) | `OS0_128ch10hz1024res` |
| Ouster | OS0-128 (20 Hz, 512 res) | `OS0_128ch20hz512res` |
| Ouster | OS1-32 (10 Hz, 1024 res) | (analogous naming pattern) |

Configuration files live under a `lidar_configs` data directory, organized in sub-folders named for each sensor manufacturer, and set the scanning principle (rotary, solid-state) along with the sensor's physical scan parameters.

### Standalone Script Example: Camera + LiDAR Together

```python
from isaacsim.sensors.experimental.rtx import Lidar, CameraSensor
import omni.replicator.core as rep

# LiDAR sensor
lidar = Lidar.create("/World/Lidar", config="Example_Rotary", tick_rate=10.0)

# Camera sensor sharing the same rendering infrastructure
camera = CameraSensor("/World/Camera", resolution=(1280, 720))

# Both sensors' render products can be attached to Replicator writers
# for synthetic data generation (RGB + point cloud pairs) or bridged
# to ROS 2 for perception stack testing
```

### Design Considerations

- **RTX Lidar's ray-traced nature is a double-edged design trade-off**: because RTX LiDAR is rendered via ray tracing, it naturally handles occlusion, transparent/reflective materials, and complex geometry more physically than a simplified raycast-only range model — but this also means LiDAR simulation cost scales with rendering complexity (scene geometry density, material shader cost), not just point count.
- **Tick rate/scan rate consistency is a common integration pitfall**: since the `tick_rate` must exactly match the sensor's `scanRateBaseHz` for correct multi-tick scan accumulation, and a mismatch fails silently (producing partial scans rather than an error), pipelines relying on full-scan LiDAR output should explicitly verify this configuration rather than assume default settings are consistent.
- **Multi-GPU instability requires a documented workaround**: teams deploying RTX LiDAR on multi-GPU workstations or servers should be aware of the CUDA error 700 crash risk and plan for single-GPU rendering mode (`--/renderer/multiGpu/enabled=false` or `multi_gpu=False` in standalone Python) as a fallback, rather than discovering the instability during a production run.
- **Vendor config accuracy is a best-effort approximation**: [Unverified] shipped LiDAR configuration files are explicitly described as best-guess approximations from public manuals and web pages, so simulated sensor characteristics (noise, range accuracy, beam pattern) should not be assumed to exactly match a specific physical unit without independent validation against real sensor data.
- **API surface is actively migrating**: given the deprecation of `isaacsim.sensors.rtx` in favor of the experimental namespace, and the still-evolving IDS migration path, code should target the currently recommended extension and be revisited against release notes when upgrading Isaac Sim versions.

### Related Topics

- Automatic ground-truth labeling via Replicator annotators
- Camera intrinsics/extrinsics configuration for synthetic data generation
- RTX Radar sensor simulation and material-aware returns
- Domain randomization for sensor noise and scene variation
- ROS 2 OmniGraph action graphs for sensor data publishing
- Multi-GPU rendering configuration and troubleshooting