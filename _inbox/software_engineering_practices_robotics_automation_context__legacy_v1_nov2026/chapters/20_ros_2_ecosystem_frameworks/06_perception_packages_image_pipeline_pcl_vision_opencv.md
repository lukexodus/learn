## Perception Packages (image_pipeline, PCL, vision_opencv)


### Overview

ROS 2 does not ship a single "perception library". Instead, perception is built from a set of cooperating packages that standardize how camera and 3D sensor data is transported, calibrated, converted, rectified, and processed:

| Package family | Primary role | Key artifacts |
| --- | --- | --- |
| `vision_opencv` | Bridge between ROS image messages and OpenCV; camera geometry helpers | `cv_bridge`, `image_geometry` |
| `image_transport` | Publish/subscribe images with pluggable compression transports | `raw`, `compressed`, `theora`, `compressed_depth`, `republish` |
| `image_pipeline` | Calibration and image processing nodes (debayer, rectify, stereo, depth to cloud) | `camera_calibration`, `image_proc`, `stereo_image_proc`, `depth_image_proc`, `image_view`, `image_publisher`, `image_rotate` |
| `perception_pcl` | Bridge between ROS point cloud messages and the Point Cloud Library (PCL) | `pcl_conversions`, `pcl_ros`, (with `pcl_msgs`) |

Together they form the common substrate on which higher-level components (object detection, SLAM, visual servoing, grasp planners, navigation costmaps) are built. In a software engineering context, these packages provide stable message contracts (`sensor_msgs/Image`, `sensor_msgs/CameraInfo`, `sensor_msgs/PointCloud2`), conventional topic names, and composable nodes that can be reused instead of reimplemented.

**Key Points**

- `sensor_msgs/Image` + `sensor_msgs/CameraInfo` is the canonical camera contract; `CameraInfo` carries calibration (intrinsics, distortion, rectification, projection).
- `image_proc` converts raw sensor output into usable images (mono, color, rectified); `stereo_image_proc` and `depth_image_proc` produce disparity and point clouds.
- `cv_bridge` converts between ROS messages and `cv::Mat`/NumPy arrays; `image_geometry` projects between pixels and 3D rays.
- `pcl_conversions` converts `sensor_msgs/PointCloud2` to `pcl::PointCloud<T>` and back.
- Package contents, node names, parameter names, and launch files differ between ROS 2 distributions (Foxy, Humble, Iron, Jazzy, Rolling). Verify against the documentation of the distribution in use.

### Architecture and Data Flow

(svg_diagram) Perception package data flow:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Perception Package Data Flow (svg_diagram)</title>
<text x="450" y="22" text-anchor="middle" font-size="16" font-weight="bold">Perception Data Flow (svg_diagram)</text>
<rect x="20" y="60" width="140" height="60" rx="8" fill="#e8f0fe" stroke="#1a56db" />
<text x="90" y="86" text-anchor="middle">Camera Driver</text>
<text x="90" y="104" text-anchor="middle" font-size="11">image_raw + camera_info</text>
<rect x="200" y="60" width="140" height="60" rx="8" fill="#fff4e5" stroke="#c2410c" />
<text x="270" y="86" text-anchor="middle">image_transport</text>
<text x="270" y="104" text-anchor="middle" font-size="11">raw / compressed</text>
<rect x="380" y="60" width="150" height="60" rx="8" fill="#e6f7ec" stroke="#15803d" />
<text x="455" y="86" text-anchor="middle">image_proc</text>
<text x="455" y="104" text-anchor="middle" font-size="11">debayer, rectify, resize</text>
<rect x="570" y="60" width="150" height="60" rx="8" fill="#f3e8ff" stroke="#7e22ce" />
<text x="645" y="86" text-anchor="middle">cv_bridge</text>
<text x="645" y="104" text-anchor="middle" font-size="11">Image msg to cv::Mat</text>
<rect x="750" y="60" width="130" height="60" rx="8" fill="#f3e8ff" stroke="#7e22ce" />
<text x="815" y="86" text-anchor="middle">OpenCV / DNN</text>
<text x="815" y="104" text-anchor="middle" font-size="11">user algorithms</text>
<rect x="20" y="230" width="140" height="60" rx="8" fill="#e8f0fe" stroke="#1a56db" />
<text x="90" y="256" text-anchor="middle">Depth / Stereo Rig</text>
<text x="90" y="274" text-anchor="middle" font-size="11">depth image or L/R pair</text>
<rect x="200" y="230" width="150" height="60" rx="8" fill="#e6f7ec" stroke="#15803d" />
<text x="275" y="256" text-anchor="middle">depth_image_proc /</text>
<text x="275" y="274" text-anchor="middle">stereo_image_proc</text>
<rect x="390" y="230" width="140" height="60" rx="8" fill="#fff4e5" stroke="#c2410c" />
<text x="460" y="256" text-anchor="middle">PointCloud2</text>
<text x="460" y="274" text-anchor="middle" font-size="11">sensor_msgs</text>
<rect x="570" y="230" width="150" height="60" rx="8" fill="#fde8e8" stroke="#b91c1c" />
<text x="645" y="256" text-anchor="middle">pcl_conversions</text>
<text x="645" y="274" text-anchor="middle" font-size="11">fromROSMsg / toROSMsg</text>
<rect x="750" y="230" width="130" height="60" rx="8" fill="#fde8e8" stroke="#b91c1c" />
<text x="815" y="256" text-anchor="middle">PCL algorithms</text>
<text x="815" y="274" text-anchor="middle" font-size="11">filter, segment, ICP</text>
<rect x="200" y="350" width="330" height="50" rx="8" fill="#f1f5f9" stroke="#475569" />
<text x="365" y="372" text-anchor="middle">camera_calibration + camera_info_manager</text>
<text x="365" y="389" text-anchor="middle" font-size="11">produces intrinsics / distortion YAML consumed by the processing nodes</text>
<line x1="160" y1="90" x2="198" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="340" y1="90" x2="378" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="530" y1="90" x2="568" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="720" y1="90" x2="748" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="160" y1="260" x2="198" y2="260" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="350" y1="260" x2="388" y2="260" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="530" y1="260" x2="568" y2="260" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="720" y1="260" x2="748" y2="260" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="365" y1="350" x2="455" y2="122" stroke="#64748b" stroke-width="1.2" stroke-dasharray="5,4" marker-end="url(#arr)" />
<line x1="300" y1="350" x2="275" y2="292" stroke="#64748b" stroke-width="1.2" stroke-dasharray="5,4" marker-end="url(#arr)" />
</svg>

### Installation and Dependency Management

On Debian/Ubuntu-based ROS 2 installations, the packages are available as binary releases. Replace `<distro>` with the distribution name (for example `humble` or `jazzy`).

```bash
sudo apt install \
  ros-<distro>-image-pipeline \
  ros-<distro>-image-transport \
  ros-<distro>-image-transport-plugins \
  ros-<distro>-vision-opencv \
  ros-<distro>-perception-pcl \
  ros-<distro>-pcl-conversions \
  ros-<distro>-camera-calibration-parsers \
  ros-<distro>-camera-info-manager
```

Declaring dependencies in `package.xml` (use rosdep keys so that `rosdep install --from-paths src -y --ignore-src` resolves them):

```xml
<depend>rclcpp</depend>
<depend>sensor_msgs</depend>
<depend>cv_bridge</depend>
<depend>image_transport</depend>
<depend>image_geometry</depend>
<depend>pcl_conversions</depend>
<depend>libpcl-all-dev</depend>
<exec_depend>image_proc</exec_depend>
<exec_depend>depth_image_proc</exec_depend>
<exec_depend>stereo_image_proc</exec_depend>
<exec_depend>image_transport_plugins</exec_depend>
```

For Python nodes, use `<exec_depend>python3-opencv</exec_depend>` and `<exec_depend>python3-numpy</exec_depend>` as needed.

**Key Points**

- Use `exec_depend` for runtime-only nodes (for example `image_proc` launched from a launch file) and `depend` for build-time linking.
- The OpenCV version used by `cv_bridge` must match the OpenCV version your node links against; mixing a pip-installed OpenCV and the system OpenCV in Python is a frequent source of ABI problems.
- [Unverified] Some `cv_bridge` binaries compiled against NumPy 1.x have failed to import under NumPy 2.x; check the release notes of the target distribution before upgrading NumPy in the same environment.

### Camera Conventions

#### Coordinate Frames (REP 103)

- Robot body frames: x forward, y left, z up.
- Camera optical frames: x right, y down, z forward (along the optical axis). The `header.frame_id` of images and `CameraInfo` should reference the optical frame (conventionally suffixed `_optical_frame`).
- A static transform typically links `camera_link` (body convention) to `camera_optical_frame` through a fixed rotation.

#### Topic Naming (REP 104 and image_pipeline conventions)

| Topic suffix | Content | Produced by |
| --- | --- | --- |
| `image_raw` | Unprocessed (possibly Bayer) image from the driver | Camera driver |
| `camera_info` | `sensor_msgs/CameraInfo` calibration | Driver (via `camera_info_manager`) |
| `image_mono` | Monochrome, unrectified | `image_proc` debayer |
| `image_color` | Color, unrectified | `image_proc` debayer |
| `image_rect` | Monochrome, rectified | `image_proc` rectify |
| `image_rect_color` | Color, rectified | `image_proc` rectify |

Keeping each camera inside its own namespace (for example `/front_camera/image_raw`, `/front_camera/camera_info`) lets the same launch files be reused for multiple cameras.

#### Camera Info Message

`sensor_msgs/CameraInfo` fields:

- `height`, `width`: image size at which calibration was performed.
- `distortion_model`: for example `plumb_bob` (also called `radtan`), `rational_polynomial`, or `equidistant` (fisheye).
- `d`: distortion coefficients (for `plumb_bob`: $k_1, k_2, p_1, p_2, k_3$).
- `k`: 3x3 intrinsic matrix (row-major, 9 values).
- `r`: 3x3 rectification matrix (identity for monocular; rotation aligning image planes for stereo).
- `p`: 3x4 projection matrix of the rectified image.
- `binning_x`, `binning_y`, `roi`: sub-sampling and region of interest.

### Mathematical Foundations

#### Pinhole Projection

A 3D point $(X, Y, Z)$ in the camera optical frame projects to pixel $(u, v)$:

$$\begin{bmatrix} u \\ v \\ 1 \end{bmatrix} = \frac{1}{Z}
\begin{bmatrix} f_x & 0 & c_x \\ 0 & f_y & c_y \\ 0 & 0 & 1 \end{bmatrix}
\begin{bmatrix} X \\ Y \\ Z \end{bmatrix}$$

where $f_x, f_y$ are focal lengths in pixels and $(c_x, c_y)$ is the principal point. The matrix is the `k` field of `CameraInfo`.

#### Radial-Tangential Distortion

For normalized coordinates $x = X/Z$, $y = Y/Z$ and $r^2 = x^2 + y^2$:

$$x_d = x(1 + k_1 r^2 + k_2 r^4 + k_3 r^6) + 2 p_1 x y + p_2 (r^2 + 2x^2)$$



$$y_d = y(1 + k_1 r^2 + k_2 r^4 + k_3 r^6) + p_1 (r^2 + 2y^2) + 2 p_2 x y$$

Rectification (`image_proc` rectify node) applies the inverse mapping so that straight lines in the world remain straight in the image.

#### Stereo Depth

For a rectified stereo pair with focal length $f$ (pixels), baseline $B$ (meters), and disparity $d = u_l - u_r$ (pixels):

$$Z = \frac{f B}{d}, \qquad X = \frac{(u - c_x) Z}{f}, \qquad Y = \frac{(v - c_y) Z}{f}$$

In the right camera's `P` matrix, the term $T_x = -f B$ encodes the baseline. Depth uncertainty grows quadratically with range:

$$\delta Z \approx \frac{Z^2}{f B} \, \delta d$$

#### Depth Image to Point Cloud

For a depth image with value $Z = D(u, v)$ in meters and rectified intrinsics, the back-projection is:

$$X = \frac{(u - c_x) Z}{f_x}, \qquad Y = \frac{(v - c_y) Z}{f_y}$$

This is what `depth_image_proc` computes for each valid pixel when generating `PointCloud2` messages.

### vision_opencv

The `vision_opencv` metapackage contains `cv_bridge` and `image_geometry`.

#### cv_bridge

`cv_bridge` converts between `sensor_msgs/msg/Image` (and `CompressedImage`) and OpenCV data structures.

**Common encodings** (`sensor_msgs::image_encodings`): `mono8`, `mono16`, `bgr8`, `rgb8`, `bgra8`, `rgba8`, `16UC1` (typically depth in millimeters), `32FC1` (typically depth in meters), and Bayer formats such as `bayer_rggb8`.

**Copy vs share semantics**

- `toCvCopy(msg, encoding)`: returns a deep copy; safe to modify.
- `toCvShare(msg, encoding)`: returns a read-only view that shares the message buffer when the encoding already matches (the message pointer must be kept alive via the returned `CvImageConstPtr`); falls back to a copy if conversion is required.

**Example: C++ node (edge detection on rectified color images)**

```cpp
#include <memory>
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/image.hpp>
#include <sensor_msgs/image_encodings.hpp>
#include <cv_bridge/cv_bridge.h>          // newer distributions may prefer cv_bridge/cv_bridge.hpp
#include <opencv2/imgproc.hpp>

class EdgeNode : public rclcpp::Node
{
public:
  EdgeNode() : Node("edge_node")
  {
    low_  = declare_parameter<double>("canny_low", 50.0);
    high_ = declare_parameter<double>("canny_high", 150.0);

    pub_ = create_publisher<sensor_msgs::msg::Image>("edges", rclcpp::SensorDataQoS());
    sub_ = create_subscription<sensor_msgs::msg::Image>(
      "image_rect_color", rclcpp::SensorDataQoS(),
      std::bind(&EdgeNode::onImage, this, std::placeholders::_1));
  }

private:
  void onImage(const sensor_msgs::msg::Image::ConstSharedPtr msg)
  {
    cv_bridge::CvImageConstPtr cv_ptr;
    try {
      cv_ptr = cv_bridge::toCvShare(msg, sensor_msgs::image_encodings::BGR8);
    } catch (const cv_bridge::Exception & e) {
      RCLCPP_ERROR_THROTTLE(get_logger(), *get_clock(), 2000, "cv_bridge: %s", e.what());
      return;
    }

    cv::Mat gray, edges;
    cv::cvtColor(cv_ptr->image, gray, cv::COLOR_BGR2GRAY);
    cv::Canny(gray, edges, low_, high_);

    // Preserve the original header (stamp and frame_id) for downstream synchronization.
    auto out = cv_bridge::CvImage(msg->header, sensor_msgs::image_encodings::MONO8, edges)
                 .toImageMsg();
    pub_->publish(*out);
  }

  double low_, high_;
  rclcpp::Publisher<sensor_msgs::msg::Image>::SharedPtr pub_;
  rclcpp::Subscription<sensor_msgs::msg::Image>::SharedPtr sub_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<EdgeNode>());
  rclcpp::shutdown();
  return 0;
}
```

**Example: Python node (depth probe using cv_bridge and image_geometry)**

```python
import numpy as np
import rclpy
import message_filters
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from sensor_msgs.msg import Image, CameraInfo
from geometry_msgs.msg import PointStamped
from cv_bridge import CvBridge
from image_geometry import PinholeCameraModel


class DepthProbe(Node):
    """Publishes the 3D point under the image center of a rectified depth image."""

    def __init__(self):
        super().__init__('depth_probe')
        self.bridge = CvBridge()
        self.model = PinholeCameraModel()

        depth_sub = message_filters.Subscriber(
            self, Image, 'depth/image_rect', qos_profile=qos_profile_sensor_data)
        info_sub = message_filters.Subscriber(
            self, CameraInfo, 'depth/camera_info', qos_profile=qos_profile_sensor_data)
        self.sync = message_filters.ApproximateTimeSynchronizer(
            [depth_sub, info_sub], queue_size=10, slop=0.05)
        self.sync.registerCallback(self.on_data)

        self.pub = self.create_publisher(PointStamped, 'probe_point', 10)

    def on_data(self, depth_msg: Image, info_msg: CameraInfo):
        self.model.fromCameraInfo(info_msg)
        depth = self.bridge.imgmsg_to_cv2(depth_msg, desired_encoding='passthrough')

        h, w = depth.shape[:2]
        u, v = w // 2, h // 2
        z = float(depth[v, u])
        if depth_msg.encoding == '16UC1':   # millimeters to meters
            z *= 0.001
        if not np.isfinite(z) or z <= 0.0:
            return

        # projectPixelTo3dRay returns a unit-norm ray; rescale so that its z component equals depth.
        ray = self.model.projectPixelTo3dRay((u, v))
        scale = z / ray[2]

        out = PointStamped()
        out.header = depth_msg.header
        out.point.x, out.point.y, out.point.z = (ray[0] * scale, ray[1] * scale, z)
        self.pub.publish(out)


def main():
    rclpy.init()
    rclpy.spin(DepthProbe())
    rclpy.shutdown()


if __name__ == '__main__':
    main()
```

**Output** (illustrative)

```text
$ ros2 topic echo /probe_point --once
header:
  stamp: {sec: 1727800000, nanosec: 123456789}
  frame_id: camera_depth_optical_frame
point:
  x: 0.012
  y: -0.004
  z: 1.482
```

#### image_geometry

`image_geometry` implements the pinhole camera model on top of `CameraInfo`.

**`PinholeCameraModel` (C++ and Python)**

| Method | Purpose |
| --- | --- |
| `fromCameraInfo(msg)` | Load calibration from a `CameraInfo` message |
| `rectifyImage(raw, rect)` | Undistort an image (OpenCV remap, cached maps) |
| `unrectifyImage(rect, raw)` | Apply the distortion model to a rectified image |
| `rectifyPoint(uv_raw)` / `unrectifyPoint(uv_rect)` | Point-wise distortion handling |
| `projectPixelTo3dRay(uv_rect)` | Rectified pixel to a 3D unit ray in the camera frame |
| `project3dToPixel(xyz)` | 3D point in the camera frame to a rectified pixel |
| `fx()`, `fy()`, `cx()`, `cy()` | Accessors for rectified intrinsics (from `P`) |
| `fullResolution()`, `tfFrame()` | Image size and associated frame id |

Pixel arguments to `projectPixelTo3dRay` and results of `project3dToPixel` are in rectified image coordinates; raw pixel coordinates must first pass through `rectifyPoint`.

**`StereoCameraModel`**: initialized with `fromCameraInfo(left_info, right_info)`; provides `projectDisparityTo3d(left_uv, disparity)`, `getZ(disparity)`, and `getDisparity(Z)`, which implement the stereo relations above.

### image_transport

`image_transport` wraps publishers and subscribers so that the same logical topic can be offered through multiple transports. For a base topic `camera/image`, the plugins publish additional topics such as `camera/image/compressed` (JPEG/PNG), `camera/image/compressedDepth`, and `camera/image/theora`.

**Example: C++ publisher/subscriber**

```cpp
#include <image_transport/image_transport.hpp>   // header path may differ by distribution

// Inside a node (after construction, so shared_from_this() is valid):
auto it = std::make_shared<image_transport::ImageTransport>(shared_from_this());
image_transport::Publisher pub = it->advertise("camera/image", 1);
image_transport::Subscriber sub = it->subscribe(
  "camera/image", 1,
  [this](const sensor_msgs::msg::Image::ConstSharedPtr & msg) { /* process */ });
```

[Unverified] Newer distributions (for example Jazzy and later) introduce free functions such as `image_transport::create_publisher` and `create_subscription`, which accept QoS arguments directly and can be called from the constructor. Confirm against the installed headers.

**Example: transcoding with `republish`**

```bash
# Decode a compressed stream back to raw (argument syntax can vary between distributions)
ros2 run image_transport republish compressed raw \
  --ros-args \
  -r in/compressed:=/camera/image_raw/compressed \
  -r out:=/camera/image_raw/decompressed
```

**Key Points**

- Subscribers select the transport using the `image_transport` parameter (for example `compressed`) or via the constructor transport hint.
- Compression trades CPU and latency for bandwidth; use it across wireless links, not between co-located nodes.
- `compressedDepth` preserves 16-bit depth losslessly (PNG-based) and is the appropriate transport for depth images; JPEG-compressed depth is not.
- Co-located nodes should prefer composable nodes with intra-process communication over any transport plugin.

### image_pipeline

#### camera_calibration

Estimates intrinsic (monocular) and extrinsic (stereo) parameters from images of a known calibration target (chessboard, circles grid, asymmetric circles grid, or ChArUco, depending on version).

**Example: monocular calibration**

```bash
ros2 run camera_calibration cameracalibrator \
  --size 8x6 --square 0.025 \
  --ros-args -r image:=/front_camera/image_raw -r camera:=/front_camera
```

- `--size 8x6` is the number of **interior corners** (columns x rows), not squares.
- `--square` is the square edge length in meters.
- Useful options include `--pattern`, `--approximate` (for approximate time synchronization in stereo), `--fix-principal-point`, `--fix-aspect-ratio`, `--zero-tangent-dist`, `-k` (number of radial coefficients), and `--camera_name`.

**Example: stereo calibration**

```bash
ros2 run camera_calibration cameracalibrator \
  --size 8x6 --square 0.025 --approximate 0.1 \
  --ros-args \
  -r left:=/stereo/left/image_raw   -r left_camera:=/stereo/left \
  -r right:=/stereo/right/image_raw -r right_camera:=/stereo/right
```

Workflow: the GUI collects samples while the target is moved to cover the image area, tilt range, and distance range (the X, Y, Size, and Skew indicators fill in). After pressing CALIBRATE, SAVE writes an archive (commonly `/tmp/calibrationdata.tar.gz`) and COMMIT calls the camera driver's `set_camera_info` service, when implemented.

**Calibration file (YAML) layout**

```yaml
image_width: 1280
image_height: 720
camera_name: front_camera
camera_matrix:
  rows: 3
  cols: 3
  data: [912.4, 0.0, 641.2, 0.0, 911.8, 358.9, 0.0, 0.0, 1.0]
distortion_model: plumb_bob
distortion_coefficients:
  rows: 1
  cols: 5
  data: [-0.312, 0.104, 0.0006, -0.0002, 0.0]
rectification_matrix:
  rows: 3
  cols: 3
  data: [1.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 1.0]
projection_matrix:
  rows: 3
  cols: 4
  data: [905.1, 0.0, 641.0, 0.0, 0.0, 906.7, 359.1, 0.0, 0.0, 0.0, 1.0, 0.0]
```

(The numeric values above are placeholders for illustration.) Drivers load this file through `camera_info_manager` (`camera_info_url` parameter, typically `file:///path/to/calib.yaml`) and publish it on `camera_info`.

**Calibration quality practices**

- Capture a diverse set of poses (near/far, tilted, corner coverage) and keep reprojection RMS error low (sub-pixel is a common target; [Inference] values around 0.1–0.5 px are typical for good calibrations).
- Calibrate at the operating resolution; calibration does not transfer across resolutions without scaling `K` and `P`.
- Store calibration files in version control alongside the robot's hardware configuration, keyed by camera serial number.
- Re-calibrate after lens refocus, mechanical shocks, or lens replacement.

#### image_proc

Provides composable nodes that turn driver output into standard derived images:

| Component (plugin) | Function | Typical I/O |
| --- | --- | --- |
| `image_proc::DebayerNode` | Bayer to mono and color | in: `image_raw`; out: `image_mono`, `image_color` |
| `image_proc::RectifyNode` | Undistort using `camera_info` | in: `image`, `camera_info`; out: `image_rect` |
| `image_proc::CropDecimateNode` | Crop region and decimate (subsample) | in: `in/image_raw`, `in/camera_info`; out: `out/image_raw`, `out/camera_info` |
| `image_proc::ResizeNode` | Scale image and update `camera_info` | in: `image/image_raw`, `image/camera_info`; out: `resize/image_raw`, `resize/camera_info` |
| `image_proc::CropNonZeroNode` | Crop to the non-zero region (for example after rectification) | version-dependent |

Parameter names, topic names, and the exact set of components vary by distribution; list them with `ros2 component types`, `ros2 interface`, and `ros2 param list`.

**Example: launch file composing `image_proc` components with intra-process communication**

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode


def generate_launch_description():
    ns = 'front_camera'
    container = ComposableNodeContainer(
        name='image_proc_container',
        namespace=ns,
        package='rclcpp_components',
        executable='component_container_mt',
        composable_node_descriptions=[
            ComposableNode(
                package='image_proc',
                plugin='image_proc::DebayerNode',
                name='debayer',
                remappings=[('image_raw', 'image_raw'),
                            ('image_color', 'image_color')],
                extra_arguments=[{'use_intra_process_comms': True}],
            ),
            ComposableNode(
                package='image_proc',
                plugin='image_proc::RectifyNode',
                name='rectify_color',
                remappings=[('image', 'image_color'),
                            ('image_rect', 'image_rect_color')],
                extra_arguments=[{'use_intra_process_comms': True}],
            ),
        ],
        output='screen',
    )
    return LaunchDescription([container])
```

[Unverified] Some distributions also provide a ready-made `image_proc.launch.py` in the `image_proc` package; check `ros2 launch image_proc <TAB>` for availability.

#### stereo_image_proc

Consumes a calibrated left/right pair and produces disparity and point clouds.

Inputs: `left/image_raw`, `left/camera_info`, `right/image_raw`, `right/camera_info` (with per-camera `image_proc` processing for rectification).

Outputs: `disparity` (`stereo_msgs/DisparityImage`) and `points2` (`sensor_msgs/PointCloud2`).

```bash
ros2 launch stereo_image_proc stereo_image_proc.launch.py \
  left_namespace:=/stereo/left right_namespace:=/stereo/right
```

Frequently exposed parameters (names may vary by version):

- `stereo_algorithm`: block matching (BM) or semi-global block matching (SGBM).
- `correlation_window_size`, `min_disparity`, `disparity_range`, `uniqueness_ratio`, `texture_threshold`, `speckle_size`, `speckle_range`, `prefilter_size`, `prefilter_cap`.
- `approximate_sync`: use an approximate time policy instead of exact timestamps.
- `use_color`: color the point cloud using the left image.

Tuning guidance: increase `disparity_range` for close objects (at the cost of compute), raise `uniqueness_ratio` and `texture_threshold` to reduce false matches on textureless regions, and use hardware-synchronized triggering where possible so exact synchronization holds.

#### depth_image_proc

Operates on depth images from RGB-D sensors or stereo disparity.

| Component | Function |
| --- | --- |
| `depth_image_proc::ConvertMetricNode` | `16UC1` millimeters to `32FC1` meters |
| `depth_image_proc::PointCloudXyzNode` | Depth to `PointCloud2` (XYZ) |
| `depth_image_proc::PointCloudXyzrgbNode` | Depth + registered RGB to colored cloud |
| `depth_image_proc::PointCloudXyziNode` | Depth + intensity image to XYZI cloud |
| `depth_image_proc::RegisterNode` | Reproject depth into the RGB camera frame using extrinsics |
| `depth_image_proc::DisparityNode` | Depth to `DisparityImage` |
| `depth_image_proc::CropForemostNode` | Keep the closest depth band |

**Example: depth to point cloud**

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode


def generate_launch_description():
    return LaunchDescription([
        ComposableNodeContainer(
            name='depth_container', namespace='', package='rclcpp_components',
            executable='component_container',
            composable_node_descriptions=[
                ComposableNode(
                    package='depth_image_proc',
                    plugin='depth_image_proc::PointCloudXyzrgbNode',
                    name='point_cloud_xyzrgb',
                    remappings=[
                        ('rgb/image_rect_color', '/camera/color/image_rect'),
                        ('rgb/camera_info', '/camera/color/camera_info'),
                        ('depth_registered/image_rect', '/camera/aligned_depth/image_rect'),
                        ('points', '/camera/points'),
                    ],
                ),
            ],
        )
    ])
```

The depth image and the color image must be registered (aligned to the same viewpoint) for the colored cloud to be meaningful; many RGB-D drivers can provide aligned depth directly.

#### Other Utility Packages

- `image_view`: lightweight viewers and tools (`image_view`, `stereo_view`, `disparity_view`, video recorder) for debugging.
- `image_publisher`: publishes an image file, video file, or camera device as an `Image` + `CameraInfo` stream; useful for testing pipelines without hardware.
- `image_rotate`: rotates images relative to a TF frame (for example to keep a horizon level).
- `tracetools_image_pipeline`: tracing instrumentation for `ros2_tracing`-based latency analysis.

### PCL (perception_pcl)

The Point Cloud Library is a C++ library for 2D/3D point cloud processing. ROS 2 integration is provided by:

- `pcl_conversions`: conversions between `sensor_msgs/msg/PointCloud2` and `pcl::PointCloud<PointT>`/`pcl::PCLPointCloud2`.
- `pcl_ros`: transform helpers (`pcl_ros::transformPointCloud` using TF2) and, in distributions where they have been ported, composable filter nodes and PCD tooling.
- `pcl_msgs`: message definitions (for example `PointIndices`, `ModelCoefficients`, `PolygonMesh`).

Component availability in `pcl_ros` differs between distributions; check the package's installed plugins and executables.

#### PointCloud2 Structure

`sensor_msgs/msg/PointCloud2` fields:

- `header`: stamp and `frame_id` (the sensor or optical frame).
- `height`, `width`: organized clouds have `height > 1` (image-like grid); unorganized clouds have `height = 1`.
- `fields[]`: list of `PointField` (`name`, `offset`, `datatype`, `count`), for example `x`, `y`, `z` as `FLOAT32` and `rgb` or `intensity`.
- `point_step`, `row_step`: bytes per point and per row.
- `is_dense`: `true` if all points are finite (no NaN/Inf).
- `data[]`: the packed binary buffer.

Organized clouds from depth cameras contain NaN for invalid pixels; many PCL algorithms require removing them first.

**Example: reading points in Python**

```python
from sensor_msgs_py import point_cloud2

for x, y, z in point_cloud2.read_points(msg, field_names=('x', 'y', 'z'), skip_nans=True):
    pass
```

#### Example: Obstacle Extraction Node (C++)

Pipeline: convert, remove NaN, voxel downsample, remove the dominant plane (ground/table) using RANSAC, then Euclidean clustering.

```cpp
#include <memory>
#include <vector>
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/point_cloud2.hpp>
#include <pcl_conversions/pcl_conversions.h>
#include <pcl/point_types.h>
#include <pcl/point_cloud.h>
#include <pcl/filters/voxel_grid.h>
#include <pcl/filters/filter.h>
#include <pcl/filters/extract_indices.h>
#include <pcl/segmentation/sac_segmentation.h>
#include <pcl/segmentation/extract_clusters.h>
#include <pcl/search/kdtree.h>

using PointT = pcl::PointXYZ;
using Cloud = pcl::PointCloud<PointT>;
using PointCloud2 = sensor_msgs::msg::PointCloud2;

class ObstacleExtractor : public rclcpp::Node
{
public:
  ObstacleExtractor() : Node("obstacle_extractor")
  {
    leaf_size_     = declare_parameter<double>("leaf_size", 0.02);
    plane_thresh_  = declare_parameter<double>("plane_distance_threshold", 0.015);
    cluster_tol_   = declare_parameter<double>("cluster_tolerance", 0.05);
    min_cluster_   = declare_parameter<int>("min_cluster_size", 50);
    max_cluster_   = declare_parameter<int>("max_cluster_size", 25000);

    pub_ = create_publisher<PointCloud2>("obstacles", rclcpp::SensorDataQoS());
    sub_ = create_subscription<PointCloud2>(
      "points", rclcpp::SensorDataQoS(),
      std::bind(&ObstacleExtractor::onCloud, this, std::placeholders::_1));
  }

private:
  void onCloud(const PointCloud2::ConstSharedPtr msg)
  {
    auto raw = std::make_shared<Cloud>();
    pcl::fromROSMsg(*msg, *raw);

    std::vector<int> valid;
    pcl::removeNaNFromPointCloud(*raw, *raw, valid);
    if (raw->empty()) { return; }

    // 1. Voxel downsampling
    auto down = std::make_shared<Cloud>();
    pcl::VoxelGrid<PointT> vg;
    vg.setInputCloud(raw);
    vg.setLeafSize(leaf_size_, leaf_size_, leaf_size_);
    vg.filter(*down);

    // 2. Dominant plane removal (RANSAC)
    pcl::SACSegmentation<PointT> seg;
    seg.setOptimizeCoefficients(true);
    seg.setModelType(pcl::SACMODEL_PLANE);
    seg.setMethodType(pcl::SAC_RANSAC);
    seg.setMaxIterations(200);
    seg.setDistanceThreshold(plane_thresh_);
    seg.setInputCloud(down);

    pcl::PointIndices::Ptr plane_inliers(new pcl::PointIndices);
    pcl::ModelCoefficients coeffs;
    seg.segment(*plane_inliers, coeffs);
    if (plane_inliers->indices.empty()) {
      RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 2000, "No plane found");
      return;
    }

    auto objects = std::make_shared<Cloud>();
    pcl::ExtractIndices<PointT> extract;
    extract.setInputCloud(down);
    extract.setIndices(plane_inliers);
    extract.setNegative(true);
    extract.filter(*objects);
    if (objects->empty()) { return; }

    // 3. Euclidean clustering
    auto tree = std::make_shared<pcl::search::KdTree<PointT>>();
    tree->setInputCloud(objects);

    std::vector<pcl::PointIndices> clusters;
    pcl::EuclideanClusterExtraction<PointT> ec;
    ec.setClusterTolerance(cluster_tol_);
    ec.setMinClusterSize(min_cluster_);
    ec.setMaxClusterSize(max_cluster_);
    ec.setSearchMethod(tree);
    ec.setInputCloud(objects);
    ec.extract(clusters);

    RCLCPP_INFO_THROTTLE(get_logger(), *get_clock(), 1000,
                         "points in=%zu down=%zu objects=%zu clusters=%zu",
                         raw->size(), down->size(), objects->size(), clusters.size());

    PointCloud2 out;
    pcl::toROSMsg(*objects, out);
    out.header = msg->header;   // preserve stamp and frame for downstream TF lookups
    pub_->publish(out);
  }

  double leaf_size_, plane_thresh_, cluster_tol_;
  int min_cluster_, max_cluster_;
  rclcpp::Subscription<PointCloud2>::SharedPtr sub_;
  rclcpp::Publisher<PointCloud2>::SharedPtr pub_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<ObstacleExtractor>());
  rclcpp::shutdown();
  return 0;
}
```

**CMakeLists.txt (relevant portion)**

```cmake
find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(sensor_msgs REQUIRED)
find_package(pcl_conversions REQUIRED)
find_package(PCL REQUIRED COMPONENTS common filters segmentation search)

add_executable(obstacle_extractor src/obstacle_extractor.cpp)
target_include_directories(obstacle_extractor PRIVATE ${PCL_INCLUDE_DIRS})
target_link_libraries(obstacle_extractor ${PCL_LIBRARIES})
ament_target_dependencies(obstacle_extractor rclcpp sensor_msgs pcl_conversions)

install(TARGETS obstacle_extractor DESTINATION lib/${PROJECT_NAME})
```

`ament_target_dependencies` is deprecated in recent distributions in favor of linking imported targets directly; either style may be encountered depending on the distribution.

#### Transforming Clouds with TF2

```cpp
#include <pcl_ros/transforms.hpp>   // header extension varies by distribution
#include <tf2_ros/buffer.h>

sensor_msgs::msg::PointCloud2 cloud_base;
if (pcl_ros::transformPointCloud("base_link", *msg, cloud_base, *tf_buffer_)) {
  // cloud_base is now expressed in base_link
}
```

Transforming only the reduced (downsampled, cropped) cloud is far cheaper than transforming the full-resolution cloud.

#### Common PCL Algorithm Families

| Family | Typical classes | Use in robotics |
| --- | --- | --- |
| Filtering | `VoxelGrid`, `PassThrough`, `CropBox`, `StatisticalOutlierRemoval`, `RadiusOutlierRemoval` | Downsampling, workspace limiting, noise removal |
| Segmentation | `SACSegmentation`, `EuclideanClusterExtraction`, `RegionGrowing` | Ground/table removal, object proposals |
| Features | `NormalEstimation`, `FPFHEstimation`, `VFHEstimation` | Object recognition, registration |
| Registration | `IterativeClosestPoint`, `NormalDistributionsTransform`, `SampleConsensusInitialAlignment` | Localization, scan matching, pose refinement |
| Search | `KdTreeFLANN`, `octree::OctreePointCloudSearch` | Nearest-neighbor queries |
| Surface | `MovingLeastSquares`, `GreedyProjectionTriangulation` | Smoothing, meshing |

### End-to-End Pipeline Layout

```mermaid
flowchart LR
    CAM[Camera driver] -->|image_raw + camera_info| DEB[image_proc Debayer]
    DEB -->|image_color| REC[image_proc Rectify]
    REC -->|image_rect_color| CVB[cv_bridge node]
    CVB --> DET[Detector / tracker]
    DEPTH[RGB-D driver] -->|depth + camera_info| D2P[depth_image_proc PointCloudXyzrgb]
    D2P -->|PointCloud2| PCLN[PCL node]
    PCLN -->|clusters / obstacles| PLAN[Planner or grasp pipeline]
    DET -->|2D detections| PLAN
    CAL[camera_calibration YAML] -.->|camera_info_manager| CAM
```

### Quality of Service, Synchronization, and Performance

**QoS**

- Sensor streams are typically published with `SensorDataQoS` (best effort, small depth, volatile). Subscribers using the default reliable QoS may fail to match with best-effort publishers; use `rclcpp::SensorDataQoS()` or `qos_profile_sensor_data` on subscribers (or `ros2 topic info -v` to diagnose incompatibilities).
- `camera_info` publishers may use different QoS profiles than the image topic; check both when synchronizing.

**Synchronization**

- `message_filters::TimeSynchronizer` (exact) requires identical timestamps (hardware-triggered stereo or an RGB-D sensor with a shared clock).
- `message_filters::sync_policies::ApproximateTime` tolerates small timestamp offsets (the `slop` parameter in Python); use it when exact matching causes dropped frames.
- Always propagate the input `header` (stamp and `frame_id`) to derived outputs so downstream synchronization and TF lookups remain valid.

**Performance practices**

- Run `image_proc`, `depth_image_proc`, and custom nodes as composable nodes in one container with intra-process communication enabled to avoid serialization and copies. Behavior depends on the RMW and publisher/subscriber QoS (intra-process requires compatible QoS settings).
- Prefer `toCvShare` for read-only access; copy only when mutating pixels.
- Downsample early: resize images with `ResizeNode` and voxel-filter point clouds before expensive operations (normals, registration).
- Use `component_container_mt` where components are independent; use a single-threaded container when deterministic ordering matters.
- Avoid `image_transport` compressed transports on the same machine; use them for network links.
- [Inference] GPU-accelerated implementations of `image_proc`-like operations (for example NVIDIA Isaac ROS packages) are commonly used when CPU load from rectification and debayering dominates; measure before adopting.
- Measure latency end to end with `ros2_tracing` (`tracetools_image_pipeline`) or timestamp comparison between `header.stamp` and receive time; behavior varies with hardware, RMW implementation, and message sizes.

### Testing, Debugging, and CI

**Inspecting streams**

```bash
ros2 topic hz /front_camera/image_rect_color
ros2 topic bw /front_camera/image_raw
ros2 topic info -v /front_camera/image_raw
ros2 run image_view image_view --ros-args -r image:=/front_camera/image_rect_color
ros2 run rqt_image_view rqt_image_view
ros2 run tf2_tools view_frames
```

**Hardware-free testing**

- `image_publisher` publishes a still image or video file together with `camera_info`, enabling pipeline tests without a camera.
- Record representative sequences with `ros2 bag record` (include `camera_info` and TF) and replay with `ros2 bag play --clock` and `use_sim_time:=true` for deterministic regression tests.
- Keep a small set of golden bag files in the repository (or in artifact storage) and assert on output rates, message counts, cluster counts, and calibration-derived geometry.

**Unit-testing conversions**

```python
def test_roundtrip_bgr8():
    import numpy as np
    from cv_bridge import CvBridge
    bridge = CvBridge()
    img = np.random.randint(0, 255, (48, 64, 3), dtype=np.uint8)
    msg = bridge.cv2_to_imgmsg(img, encoding='bgr8')
    out = bridge.imgmsg_to_cv2(msg, desired_encoding='bgr8')
    assert (img == out).all()
```

**CI considerations**

- Use a ROS 2 Docker image matching the target distribution and run `rosdep install` followed by `colcon build` and `colcon test`.
- Pin OpenCV/PCL via system packages (`libpcl-all-dev`, `libopencv-dev`) rather than mixing pip wheels, to avoid ABI mismatches.
- Add linters (`ament_lint_auto`, `ament_clang_format`, `ament_cpplint`) and a launch test that starts the pipeline with `image_publisher` and checks the output topics.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Subscriber receives no images | QoS mismatch (reliable subscriber vs best-effort publisher) | Use `SensorDataQoS` on the subscriber; check `ros2 topic info -v` |
| `cv_bridge` exception on encoding conversion | Requested conversion not supported (for example depth `16UC1` to `bgr8`) | Use `passthrough` for depth, or convert explicitly with OpenCV |
| Rectified image is black or cropped heavily | Poor calibration or wrong `alpha` in projection matrix | Re-calibrate; verify `CameraInfo` resolution matches the image |
| Depth point cloud has wrong scale | Mixed `16UC1` (mm) and `32FC1` (m) | Insert `ConvertMetricNode` or scale explicitly |
| Colored cloud misaligned | Depth not registered to the color frame | Use driver-aligned depth or `RegisterNode` with correct extrinsics/TF |
| Stereo disparity noisy or empty | Unrectified inputs, weak texture, wrong `disparity_range` | Verify rectification, tune matcher parameters, improve lighting/texture |
| PCL crashes or returns NaN-based failures | NaN points in organized cloud | Call `removeNaNFromPointCloud` before algorithms that require finite points |
| TF extrapolation errors on transform | Cloud stamp not in TF buffer window | Propagate original header; use `tf_buffer->transform` with a timeout |
| Import errors for `cv_bridge` in Python | Version mismatch between NumPy/OpenCV and `cv_bridge` build | Use matching system packages in a consistent environment |
| High CPU with raw streams | Serialization/copies between processes | Use composable nodes with intra-process communication; downsample early |

### Design Guidance for Maintainable Perception Code

1. **Respect the message contract.** Consume `Image` + `CameraInfo` pairs and keep headers intact; avoid private image formats.
2. **Stay in the conventional topic namespace.** Use `image_rect_color`-style names so existing tools (`image_view`, `rqt_image_view`, `depth_image_proc`) work without remapping logic.
3. **Separate concerns into components.** Keep conversion (`cv_bridge`/`pcl_conversions`) at node boundaries and implement algorithms as pure functions on `cv::Mat` or `pcl::PointCloud`, which can be unit-tested without ROS.
4. **Parameterize everything tunable.** Declare ROS parameters with descriptors (ranges, descriptions) and support dynamic reconfiguration via parameter callbacks.
5. **Fail visibly but throttled.** Use throttled logging for per-frame failures to avoid flooding logs at camera frame rates.
6. **Version calibration data.** Treat intrinsic/extrinsic YAML as configuration artifacts with provenance (date, target, RMS error).
7. **Document distribution assumptions.** Record the ROS 2 distribution and library versions a node was verified against, since APIs and package contents shift between releases.

**Conclusion**

`image_pipeline`, `vision_opencv`, `image_transport`, and `perception_pcl` provide the standard building blocks for camera and 3D perception in ROS 2: calibrated camera models, conventional image products, depth and stereo to point cloud conversion, and bridges to OpenCV and PCL. Used together with composable nodes, correct QoS, preserved headers, and well-managed calibration data, they let teams build reproducible, testable perception stacks rather than bespoke sensor-handling code.

**Related Topics**

- `message_filters` and time synchronization policies for multi-sensor fusion
- `camera_info_manager` and `camera_calibration_parsers` internals
- `tf2` and extrinsic calibration (hand-eye calibration, camera-to-robot transforms)
- `ros2_tracing` for perception latency profiling
- Composable nodes, component containers, and intra-process communication
- ROS 2 QoS profiles for sensor data
- Point cloud registration and localization (ICP, NDT) and `octomap` for occupancy mapping
- Deep learning inference nodes (TensorRT/ONNX Runtime) consuming `Image` streams
- Visual-inertial odometry and visual SLAM packages
- Lidar drivers and `PointCloud2` handling for non-camera sensors
- AprilTag/ArUco marker detection for fiducial-based localization
- Isaac ROS and other GPU-accelerated perception stacks