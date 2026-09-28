## image_transport and Camera Pipelines

### Overview

`image_transport` is the ROS2 package that decouples image *publishing/subscribing* from image *encoding*, allowing camera images to be transmitted in different formats (raw, JPEG-compressed, PNG-compressed, `theora`-streamed) without changing application code. Rather than every node hardcoding whether to publish raw or compressed images, `image_transport::Publisher` and `image_transport::Subscriber` negotiate the transport, and plugins (loaded at runtime as pluginlib plugins) implement each concrete encoding scheme. This is the standard foundation for camera pipelines in ROS2, from a single driver publisher through rectification, feature extraction, and visualization.

### Why Not Publish `sensor_msgs/msg/Image` Directly?

A raw `sensor_msgs/msg/Image` at typical resolutions is large (e.g., a 1280×720 RGB8 image is roughly 2.7 MB uncompressed), and publishing it directly over DDS at 30 Hz across a network link (rather than within a single machine) can saturate bandwidth quickly. `image_transport` solves this by publishing to a base topic (e.g., `/camera/image_raw`) while transport plugins simultaneously publish companion topics under a `/<transport_name>` sub-namespace (e.g., `/camera/image_raw/compressed`), and subscribers request whichever transport they prefer without the publishing node needing prior knowledge of that preference.

```mermaid
flowchart TD
    subgraph Publisher["image_transport::Publisher"]
        Raw[Raw Image Data]
        PlugRaw[raw plugin]
        PlugComp[compressed plugin - JPEG/PNG]
        PlugTheora[theora plugin - video stream]
    end
    Raw --> PlugRaw --> T1["/camera/image_raw"]
    Raw --> PlugComp --> T2["/camera/image_raw/compressed"]
    Raw --> PlugTheora --> T3["/camera/image_raw/theora"]

    subgraph Subscribers
        SubA[Subscriber requesting 'raw']
        SubB[Subscriber requesting 'compressed']
    end
    T1 --> SubA
    T2 --> SubB
```

**Key Points**

- Only transports that have at least one active subscriber typically perform their encoding work — a compressed-image plugin with no subscribers does not spend CPU cycles encoding to JPEG unnecessarily, which keeps publishing a single raw topic cheap by default.
- The base topic name is what's specified by the user/consumer; the transport type is a separate, independently-configurable parameter, meaning a launch file can switch a whole pipeline between raw and compressed transport without renaming any topics in application code.

### Publishing with `image_transport` (C++)

```cpp
#include "image_transport/image_transport.hpp"

class CameraPublisher : public rclcpp::Node {
public:
  CameraPublisher() : Node("camera_publisher") {
    // Note: image_transport wraps the node, not rclcpp::Node::create_publisher directly
    image_transport::ImageTransport it(shared_from_this());
    publisher_ = it.advertise("camera/image_raw", 1);
  }

  void publishFrame(const cv::Mat &frame) {
    auto msg = cv_bridge::CvImage(std_msgs::msg::Header(), "bgr8", frame).toImageMsg();
    msg->header.stamp = this->now();
    msg->header.frame_id = "camera_optical_frame";
    publisher_.publish(msg);
  }

private:
  image_transport::Publisher publisher_;
};
```

**Key Points**

- `cv_bridge` is the standard companion library converting between OpenCV's `cv::Mat` and `sensor_msgs/msg/Image`, and is used almost universally alongside `image_transport` in camera driver and processing nodes.
- Calling `it.advertise("camera/image_raw", 1)` transparently creates publishers for every available and configured transport plugin under that base topic name — the calling code does not need to enumerate transports itself.

### Subscribing with a Requested Transport

```cpp
image_transport::ImageTransport it(shared_from_this());
auto sub = it.subscribe(
    "camera/image_raw", 1,
    [](const sensor_msgs::msg::Image::ConstSharedPtr &msg) {
      cv_bridge::CvImagePtr cv_ptr = cv_bridge::toCvCopy(msg, "bgr8");
      // process cv_ptr->image
    },
    "raw"  // or "compressed", "theora"
);
```

Command-line inspection of available transports and remapping which one a node uses at launch time:

```bash
ros2 run image_transport list_transports
ros2 run image_view image_view --ros-args -r image:=/camera/image_raw -p image_transport:=compressed
```

### CameraInfo and Calibration Pairing

Every camera driver conventionally publishes a paired `sensor_msgs/msg/CameraInfo` message alongside the image stream, containing the intrinsic calibration matrix, distortion coefficients, and rectification/projection matrices needed by downstream geometric processing (stereo matching, 3D reconstruction, AR overlay):

```python
camera_info_msg.header.stamp = image_msg.header.stamp  # must match exactly
camera_info_msg.header.frame_id = image_msg.header.frame_id
camera_info_msg.k = [fx, 0, cx, 0, fy, cy, 0, 0, 1]
camera_info_msg.d = [k1, k2, p1, p2, k3]
```

**Key Points**

- `CameraInfo.header.stamp` must exactly match the corresponding `Image.header.stamp` for the pair to be usable by `message_filters`-based synchronization in downstream rectification and stereo nodes; a driver publishing these with independently-generated timestamps silently breaks that synchronization.
- The `image_pipeline` metapackage's `camera_calibration` tool is the standard tool for producing the intrinsic parameters that populate a `CameraInfo` message, typically run once per physical camera using a checkerboard or ArUco calibration target.

### The `image_pipeline` Processing Chain

`image_pipeline` provides a set of standard composable nodes chaining from raw camera output to rectified, ready-to-consume image and disparity data:

```mermaid
flowchart LR
    A["/camera/image_raw<br/>+ /camera/camera_info"] --> B[image_proc:<br/>rectify]
    B --> C["/camera/image_rect"]
    A --> D[image_proc:<br/>debayer, if raw Bayer format]
    D --> E["/camera/image_color"]
    F["Stereo Pair:<br/>left + right image_rect"] --> G[stereo_image_proc]
    G --> H["/stereo/disparity"]
    G --> I["/stereo/points2 - PointCloud2"]
```

**Key Points**

- `image_proc`'s rectification node undistorts and rectifies raw camera images using the `CameraInfo` calibration data, a prerequisite step before most geometric vision algorithms (feature matching, visual odometry, AprilTag/ArUco detection) can be reliably applied.
- `stereo_image_proc` requires both left and right camera streams to be correctly time-synchronized (again via matching `header.stamp` values) before disparity computation is meaningful; a stereo rig with drifting or unsynchronized camera clocks produces degraded or invalid disparity output regardless of how well each camera is individually calibrated.

### Composability and Performance

Because `image_transport` nodes and `image_pipeline` processing nodes are commonly implemented as composable nodes (`rclcpp_components`), a full raw-to-rectified-to-disparity pipeline can be loaded into a single component container process, allowing intra-process zero-copy transport for the (often large) image and point cloud messages passing between pipeline stages — the same underlying performance rationale as composable sensor drivers generally.

```xml
<node_container pkg="rclcpp_components" exec="component_container" name="image_pipeline_container">
  <composable_node pkg="image_proc" plugin="image_proc::RectifyNode" name="rectify_left"/>
  <composable_node pkg="image_proc" plugin="image_proc::RectifyNode" name="rectify_right"/>
  <composable_node pkg="stereo_image_proc" plugin="stereo_image_proc::DisparityNode" name="disparity"/>
</node_container>
```

### Bridging Compressed Transport from Simulation

When bridging a Gazebo Sim camera to ROS2, `ros_gz_bridge` pairs `sensor_msgs/msg/Image` with `gz.msgs.Image` at the raw level; `image_transport`'s compressed transport plugins then operate downstream of the bridge on the ROS2 side exactly as they would for a real camera driver's raw output, since `image_transport` has no awareness of whether the underlying raw image originated from simulation or physical hardware.

**Key Points**

- This is a direct instance of the shared-interface principle discussed for sim-to-real transfer generally: because `image_transport` and `image_pipeline` operate identically regardless of image source, a perception pipeline built and tuned against simulated camera output requires no `image_transport`-layer changes when switched to a real camera driver.

**Related Topics**

- Sensor Driver Integration Patterns
- Simulating Cameras, Lidar, and IMU
- Camera Calibration and the `image_pipeline` Metapackage
- Composable Nodes and Intra-Process Communication
- Simulation to Real World Transfer