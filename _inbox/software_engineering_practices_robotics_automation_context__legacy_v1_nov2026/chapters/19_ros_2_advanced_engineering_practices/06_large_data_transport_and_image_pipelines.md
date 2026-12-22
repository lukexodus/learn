## Large Data Transport and Image Pipelines


### Overview

Cameras, depth sensors, LiDARs, and occupancy maps produce messages measured in megabytes at tens of hertz. A ROS 2 system that handles 100-byte pose messages without trouble can fail with these payloads. Symptoms include frame drops, growing latency, saturated Wi-Fi, CPU pinned by serialization, and subscribers that "see" a topic but never receive a complete frame.

This reference covers the full path of a large payload:

- Bandwidth budgeting and message encodings
- How DDS fragments and repairs large samples
- QoS choices for sensor streams
- `image_transport` and `point_cloud_transport` compression plugins
- Video codecs and GPU pipelines
- Composable image-processing pipelines
- Backpressure and freshness control
- Recording with rosbag2
- Kernel and middleware tuning
- Measurement and troubleshooting

> Behavior, defaults, package names, and API signatures vary by ROS 2 distribution, RMW implementation, and DDS vendor version. Claims tagged [Unverified] are version-dependent or unbenchmarked. Check them against the documentation of the exact versions you deploy.

**Key Points**

- Budget bandwidth first. Raw 1080p RGB8 at 30 Hz is about 1.5 Gbit/s, which exceeds what most wireless links deliver.
- Large messages are fragmented. With best-effort delivery, one lost fragment destroys the whole sample, and the frame survival probability collapses as the fragment count grows.
- Compress before the bottleneck link and decompress after it. Keep raw data only inside a single process or host.
- Use sensor-data QoS (best effort, keep last, shallow depth) for streams where freshness matters more than completeness.
- Use lazy processing: skip encoding, resizing, or conversion when no subscriber exists, and drop stale frames instead of queueing them.
- Kernel UDP buffers, IP reassembly limits, and MTU often matter more than DDS discovery settings for large payloads.
- Verify with measurement (bandwidth, end-to-end latency, drop rate, CPU), because monitoring tools are themselves subscribers and perturb the system.

---

### Data Volume Budgeting

#### Bandwidth Model

For an image stream with width $W$, height $H$, bytes per pixel $b$, and frame rate $f$, the payload bandwidth is:

$$B = W \cdot H \cdot b \cdot f$$

For unicast delivery to $N$ subscribers on different hosts, a publisher's outgoing link carries the stream once per remote subscriber:

$$B_{\text{link}} \approx N \cdot B$$

DDS may use multicast for data on some configurations, but multicast over Wi-Fi is commonly sent at low basic rates and is therefore usually avoided for large data [Inference].

#### Reference Payloads

| Stream | Size per message | Rate | Bandwidth |
| --- | --- | --- | --- |
| 1920x1080 `rgb8` / `bgr8` (3 B/px) | 6,220,800 B | 30 Hz | 186.6 MB/s (about 1.49 Gbit/s) |
| 1920x1080 `bayer_rggb8` (1 B/px) | 2,073,600 B | 30 Hz | 62.2 MB/s (about 498 Mbit/s) |
| 1280x720 `mono8` | 921,600 B | 30 Hz | 27.6 MB/s (about 221 Mbit/s) |
| 640x480 `16UC1` depth | 614,400 B | 30 Hz | 18.4 MB/s (about 148 Mbit/s) |
| LiDAR scan, 131,072 points at 16 B/point | 2,097,152 B | 10 Hz | 21.0 MB/s (about 168 Mbit/s) |
| 1080p JPEG (assumed 250 KB per frame, content-dependent) | 250,000 B | 30 Hz | 7.5 MB/s (60 Mbit/s) |
| 1080p H.264 at an assumed 8 Mbit/s | about 33,300 B average | 30 Hz | 1.0 MB/s (8 Mbit/s) |

The JPEG and H.264 rows are illustrative assumptions. Actual sizes depend on scene content, quality settings, and encoder.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 250" width="800" height="250" role="img" aria-labelledby="bw-title">
<title id="bw-title">Per-frame payload by representation, 1080p, log scale (svg_diagram)</title>
<text x="10" y="22" font-size="14" font-weight="bold" fill="currentColor">Per-frame payload, 1920x1080, log scale (svg_diagram)</text>
<text x="10" y="57" font-size="13" fill="currentColor">Raw RGB8</text>
<rect x="200" y="40" width="419" height="24" rx="3" fill="none" stroke="currentColor" />
<text x="627" y="57" font-size="12" fill="currentColor">6.22 MB</text>
<text x="10" y="102" font-size="13" fill="currentColor">Raw Bayer 8-bit</text>
<rect x="200" y="85" width="348" height="24" rx="3" fill="none" stroke="currentColor" />
<text x="556" y="102" font-size="12" fill="currentColor">2.07 MB</text>
<text x="10" y="147" font-size="13" fill="currentColor">JPEG (assumed)</text>
<rect x="200" y="130" width="210" height="24" rx="3" fill="none" stroke="currentColor" />
<text x="418" y="147" font-size="12" fill="currentColor">about 250 KB</text>
<text x="10" y="192" font-size="13" fill="currentColor">H.264 at 8 Mbit/s (assumed)</text>
<rect x="200" y="175" width="79" height="24" rx="3" fill="none" stroke="currentColor" />
<text x="287" y="192" font-size="12" fill="currentColor">about 33 KB</text>
<text x="10" y="232" font-size="12" fill="currentColor">Bar length is proportional to log10(bytes) between 10^4 and 10^7. Each step down is roughly an order of magnitude less data.</text>
</svg>

#### Where Budgeting Decisions Land

| Link | Practical guidance |
| --- | --- |
| Same process | Raw data is acceptable if messages are handed over without copies. |
| Same host, different processes | Raw is acceptable on shared-memory transports. Otherwise expect several copies per hop. |
| Wired gigabit LAN | One raw 1080p RGB stream already saturates it. Compress or reduce resolution. |
| Wi-Fi or cellular | Always compress. Measure real throughput with `iperf3` rather than trusting nominal link rates. |

---

### Message Types and Encodings

#### `sensor_msgs/Image`

An `Image` carries `header`, `height`, `width`, `encoding` (string), `is_bigendian`, `step` (bytes per row), and `data` (`uint8[]`). The size is:

$$S = \text{step} \cdot H$$

`step` can exceed $W \cdot b$ when rows are padded (as some camera SDKs do), so compute sizes from `step`, not from width alone.

| Encoding | Bytes per pixel | Notes |
| --- | --- | --- |
| `mono8` | 1 | Grayscale for feature tracking and many CV tasks |
| `mono16`, `16UC1` | 2 | Depth in millimeters (`16UC1`), thermal |
| `32FC1` | 4 | Depth in meters |
| `rgb8`, `bgr8` | 3 | OpenCV defaults to BGR |
| `rgba8`, `bgra8` | 4 | Avoid unless alpha is required |
| `bayer_rggb8` and variants | 1 | Raw sensor mosaic, debayer at the consumer |
| `yuv422_yuy2` (older name `yuv422`) | 2 | Common USB camera output |

**Bandwidth-saving encoding choices**

- If consumers need grayscale, publish `mono8` instead of converting at every subscriber.
- If the sensor supports it, transmit Bayer data and debayer after the bottleneck link. This cuts the bytes by 3x relative to RGB8.
- Reduce resolution or region of interest at the source when the application does not need full resolution.

#### `sensor_msgs/CompressedImage`

`CompressedImage` carries `header`, `format` (string), and `data`, a codec bitstream such as a JPEG or PNG file. For the `image_transport` compressed plugin, the `format` string typically describes both the source encoding and the codec, for example `bgr8; jpeg compressed bgr8` [Unverified exact string; inspect a live message].

#### `sensor_msgs/PointCloud2`

A `PointCloud2` carries `height`, `width`, `fields[]` (`PointField` descriptors), `is_bigendian`, `point_step`, `row_step`, `data`, and `is_dense`. Its size is:

$$S = \text{row\_step} \cdot H = \text{point\_step} \cdot W \cdot H$$

- An **organized** cloud has `height > 1` (a 2D grid from a range image). An **unorganized** cloud has `height = 1`.
- A cloud with fields `x,y,z,intensity` as `float32` has `point_step = 16`. Extra fields (ring, timestamp, color) raise `point_step`, and so the bandwidth, for every point.
- Publish only the fields downstream nodes use. A custom compact message with quantized `int16` coordinates can be 2x to 4x smaller than a `float32` cloud, at the cost of range and precision limits.

#### Avoiding Large Data in Services

Services and actions are poorly suited to large payloads. A service call blocks the client, and its request and reply travel through the same fragmentation path as topics. Preferred alternatives:

| Pattern | Use when |
| --- | --- |
| Topic with transient-local durability and reliable QoS | One-shot or rarely changing large data (maps), so late joiners get the last sample |
| Metadata message plus URI or file path | Data lives on shared storage or an object store |
| Chunked messages with sequence index and total count | Data must be sent in bounded pieces over lossy links |
| Action with chunked feedback | A long transfer needs progress reporting and cancellation |

```text
# my_msgs/msg/BlobChunk.msg
string blob_id
uint32 chunk_index
uint32 chunk_count
uint32 total_size
uint8[] data
```

---

### How DDS Moves Large Samples

#### Fragmentation Layers

A large sample passes through two fragmentation layers on a UDP transport:

1. **RTPS fragmentation (`DATA_FRAG`).** The DDS splits a sample into fragments sized to fit a maximum message size (commonly configured near 65,500 bytes for UDP).
2. **IP fragmentation.** A UDP datagram larger than the link MTU is split by the IP layer (about 1,480 payload bytes per fragment at MTU 1500).

With reliable QoS, RTPS repairs missing fragments through heartbeat and negative-acknowledgment exchanges. With best-effort QoS, there is no repair. IP-level fragments are never repaired, and the loss of any single IP fragment discards its whole UDP datagram.

```mermaid
sequenceDiagram
    participant W as DataWriter
    participant N as Network
    participant R as DataReader
    W->>N: DATA_FRAG 1 (65500 B datagram, about 45 IP fragments)
    W->>N: DATA_FRAG 2
    W->>N: DATA_FRAG 3
    N--xR: DATA_FRAG 2 lost (one IP fragment missing)
    N->>R: DATA_FRAG 1 and 3 delivered
    W->>R: HEARTBEAT (reliable only)
    R->>W: ACKNACK requests fragment 2
    W->>R: DATA_FRAG 2 resent
    Note over W,R: Best effort sends no HEARTBEAT, so the sample is discarded
```

#### Loss Amplification

Let $p$ be the independent loss probability of one IP fragment, and $n$ the number of IP fragments in a sample. With no repair, the sample survives with probability:

$$P_{\text{frame}} = (1-p)^{n}, \qquad n \approx \left\lceil \frac{S}{\text{MTU} - 20} \right\rceil$$

**Example**

For a raw 1080p RGB8 frame, $S = 6{,}220{,}800$ bytes.

| MTU | Payload per IP fragment | $n$ | $P_{\text{frame}}$ at $p = 10^{-3}$ | $P_{\text{frame}}$ at $p = 10^{-5}$ |
| --- | --- | --- | --- | --- |
| 1500 | 1480 B | about 4,204 | about 1.5 % | about 95.9 % |
| 9000 (jumbo frames) | 8980 B | about 693 | about 50 % | about 99.3 % |

These figures ignore headers, bursty (non-independent) loss, and RTPS repair, and they are illustrative only. They show why a 0.1 % packet loss rate that is invisible to small messages makes best-effort delivery of megabyte frames nearly impossible, and why jumbo frames, compression, and wired links help dramatically. Compressing a frame to 250 KB reduces $n$ by roughly 25x.

#### Reliable Versus Best Effort for Large Data

| Setting | Behavior for large samples | Typical use |
| --- | --- | --- |
| Reliable | Repairs lost fragments. Delivery stalls or queues when the link is congested, which can cause latency growth and publisher blocking. | Maps, calibration, one-shot data |
| Best effort | No repair. Whole samples are lost on any fragment loss, but latency stays bounded. | Live camera and LiDAR streams |

For a continuous live stream, reliable delivery on a lossy or congested link tends to build latency (old frames are retransmitted while newer ones wait). Best effort with compression and a shallow history usually gives fresher images [Inference, workload-dependent].

#### Middleware Flow Control

Large writers can burst traffic faster than the link or the receiver's socket buffer can absorb, causing drops at the NIC or kernel. Mitigations:

- **Fast DDS:** asynchronous publication mode with a *flow controller* limits bytes per period. Synchronous mode sends from the application thread. Which mode `rmw_fastrtps_cpp` selects by default, and the environment variable to override it, differ across versions [Unverified]. Setting it in XML is the reliable route.
- **Cyclone DDS:** `FragmentSize` and `MaxMessageSize` control fragmentation, and the writer history cache watermarks (`WhcHigh`) affect how much unacknowledged data can accumulate before the writer blocks [Unverified exact names per version].
- **Kernel:** socket buffers (`SO_RCVBUF`, `SO_SNDBUF`) must be large enough to absorb bursts. See the tuning recipes below.

---

### QoS for Image and Point Cloud Streams

`rclcpp::SensorDataQoS()` (C++) and `rclpy.qos.qos_profile_sensor_data` (Python) provide the standard sensor profile: best effort, volatile durability, keep last with a small depth.

```cpp
auto qos = rclcpp::SensorDataQoS().keep_last(2);
auto pub = create_publisher<sensor_msgs::msg::Image>("image_raw", qos);
auto sub = create_subscription<sensor_msgs::msg::Image>("image_raw", qos, callback);
```

| Policy | Recommended for live streams | Reason |
| --- | --- | --- |
| Reliability | `BEST_EFFORT` | Avoids retransmission-induced latency |
| Durability | `VOLATILE` | Late joiners should not receive a stale multi-megabyte frame |
| History | `KEEP_LAST`, depth 1 to 5 | Bounds memory and queue-induced latency |
| Lifespan | Optional, about 2 to 3 frame periods | Drops samples older than the bound, where the RMW enforces it [Unverified per RMW] |
| Deadline | Optional | Detects a stalled stream |

**Memory cost.** History depth multiplies the payload size. A depth of 10 with 6.2 MB frames can preallocate or hold about 62 MB per endpoint in the middleware's history, and each subscriber adds its own queue. Keep depth small.

**Compatibility rules.** A reliable subscriber cannot receive from a best-effort publisher. A transient-local subscriber cannot receive from a volatile publisher. The reverse combinations are compatible. When a stream "connects" but no data flows, check for an incompatible QoS event:

```cpp
rclcpp::SubscriptionOptions sub_opts;
sub_opts.event_callbacks.incompatible_qos_callback =
  [this](rclcpp::QOSRequestedIncompatibleQoSInfo & info) {
    RCLCPP_WARN(get_logger(), "Incompatible QoS, last policy kind: %d", info.last_policy_kind);
  };
```

Also inspect the endpoints directly:

```bash
ros2 topic info /camera/image_raw --verbose
```

---

### image_transport

#### Architecture

`image_transport` is a plugin framework that publishes one logical "base topic" through several transports. A publisher on base topic `image` creates the raw topic `image` and one subtopic per available plugin:

| Transport | Subtopic | Characteristics |
| --- | --- | --- |
| `raw` | `image` | Uncompressed `sensor_msgs/Image` |
| `compressed` | `image/compressed` | JPEG or PNG in `CompressedImage` |
| `compressedDepth` | `image/compressedDepth` | PNG-based encoding for depth images |
| `theora` | `image/theora` | Theora video, a legacy codec with inter-frame compression |
| `zstd` | `image/zstd` | Lossless Zstandard, provided by a separate package [Unverified availability] |
| `ffmpeg` and similar | `image/ffmpeg` | Third-party plugins for H.264/H.265 [Unverified; project-specific] |

Available plugins depend on which packages (for example `compressed_image_transport`, `theora_image_transport`, `compressed_depth_image_transport`) are installed.

Plugin publishers generally compress only when they have subscribers on their own subtopic, so an installed-but-unused transport costs little CPU [Unverified; verify by profiling].

```mermaid
flowchart LR
    CAM[Camera driver] -->|image raw| IT{image_transport publisher}
    IT -->|image| L[Local consumers on same host]
    IT -->|image/compressed| JPG[JPEG plugin]
    IT -->|image/theora| TH[Theora plugin]
    JPG -->|Wi-Fi link| RS[Remote subscriber: hint compressed]
    RS -->|decode to Image| VIS[Visualization or operator UI]
```

#### API Usage

The raw-image API names and signatures changed between distributions. The following reflects the common pattern. Confirm constructors against your distro's headers [Unverified across Humble, Jazzy, and later].

```cpp
#include <image_transport/image_transport.hpp>

// Publisher
image_transport::ImageTransport it(node);                // node: rclcpp::Node::SharedPtr
image_transport::Publisher pub = it.advertise("image", 1);

if (pub.getNumSubscribers() > 0) {
  pub.publish(*image_msg);                               // sensor_msgs::msg::Image
}

// Subscriber, with a transport hint
image_transport::TransportHints hints(node.get(), "compressed");
image_transport::Subscriber sub =
  it.subscribe("image", 1, [](const sensor_msgs::msg::Image::ConstSharedPtr & msg) {
    // msg is decoded to a raw Image regardless of transport
  }, nullptr, &hints);
```

**Pitfalls**

- `ImageTransport` historically needs a `shared_ptr` to a fully constructed node, so it cannot be initialized inside the node's constructor with `shared_from_this()`. A common workaround is deferring initialization to a one-shot timer or an `init()` method. Newer distros provide overloads that accept a raw node pointer to ease this [Unverified; check your distro].
- Every subscriber callback sees a decoded raw `Image`, even when the transport is compressed. Decoding runs on the subscriber side and consumes CPU there.
- The transport is selected on the subscriber side with the `image_transport` parameter or hints (for example `compressed`). In tools such as `rqt_image_view` and RViz2, select the transport in the display settings.

#### Transport Parameters

Compression plugins expose ROS parameters, typically namespaced by the base topic and transport name. Discover their exact names on your system:

```bash
ros2 param list | grep -i compressed
ros2 param set /camera_node image_raw.compressed.jpeg_quality 70   # name pattern is illustrative [Unverified]
```

| Plugin | Common parameters | Effect |
| --- | --- | --- |
| `compressed` | `format` (`jpeg` or `png`), `jpeg_quality`, `png_level` | JPEG quality trades size against artifacts. PNG is lossless but larger and slower. |
| `theora` | `quality`, `keyframe_frequency`, `optimize_for` | Keyframe interval trades recovery time after loss against bitrate. |
| `compressedDepth` | `png_level`, `depth_max`, `depth_quantization` | Lossless for `16UC1`. Quantized for `32FC1`. |

#### Compression Cost Model

Compression moves cost from the network to the CPU and adds latency. With encode time $t_{\text{enc}}$, decode time $t_{\text{dec}}$, compressed size $S_c$, and link goodput $\beta_{\text{net}}$:

$$L_{\text{compressed}} \approx t_{\text{enc}} + \frac{S_c}{\beta_{\text{net}}} + t_{\text{dec}}
\qquad \text{versus} \qquad
L_{\text{raw}} \approx \frac{S}{\beta_{\text{net}}}$$

Compression wins when $t_{\text{enc}} + t_{\text{dec}} + S_c/\beta_{\text{net}} < S/\beta_{\text{net}}$, which on constrained links is nearly always true. The sustained frame rate is additionally limited by the encoder: if $t_{\text{enc}} > 1/f$, frames back up and are dropped.

**Example**

Assume a 40 MB/s effective Wi-Fi goodput (an illustrative figure), a 6.22 MB raw frame, a 250 KB JPEG, and 8 ms to encode plus 6 ms to decode:

- Raw: $L \approx 6.22/40 = 155$ ms per frame, so only about 6 frames per second can be sustained.
- JPEG: $L \approx 8 + 6.25 + 6 \approx 20$ ms, which sustains 30 Hz with large headroom.

#### Republishing Across Transports

The `republish` executable converts between transports, for example to compress on the robot and decompress on the base station. Its command-line arguments changed between releases, with positional transport arguments in older versions and parameters in newer ones [Unverified; run it with `--help`].

```bash
# Robot side: raw in, compressed out
ros2 run image_transport republish raw compressed \
  --ros-args -r in:=/camera/image_raw -r out/compressed:=/camera/image_raw/compressed

# Base station: compressed in, raw out
ros2 run image_transport republish compressed raw \
  --ros-args -r in/compressed:=/camera/image_raw/compressed -r out:=/camera/image_decoded
```

Prefer compressing inside the camera pipeline (as a transport plugin on the original publisher) over a separate `republish` process, because a separate process must first receive the raw frame, which costs a transfer and a deserialization.

#### cv_bridge Copy Semantics

`cv_bridge` converts between ROS images and `cv::Mat`:

| Call | Behavior |
| --- | --- |
| `toCvShare(msg, encoding)` | Wraps the message buffer without copying when the encoding already matches. The result is read-only and keeps the message alive. If the encoding differs, it converts into a new buffer. |
| `toCvCopy(msg, encoding)` | Always produces an independent, mutable copy. |

```cpp
#include <cv_bridge/cv_bridge.hpp>   // older distros: <cv_bridge/cv_bridge.h>

void on_image(const sensor_msgs::msg::Image::ConstSharedPtr & msg)
{
  cv_bridge::CvImageConstPtr cv_ptr = cv_bridge::toCvShare(msg, "bgr8");
  const cv::Mat & frame = cv_ptr->image;      // zero-copy if msg->encoding == "bgr8"
  // read-only processing on frame
}
```

Request the encoding the algorithm needs. A mismatch (for example requesting `bgr8` from an `rgb8` stream) silently inserts a full conversion pass per frame.

---

### Point Cloud Transport and Cloud Reduction

#### point_cloud_transport

`point_cloud_transport` mirrors `image_transport` for `sensor_msgs/PointCloud2`, with plugin-provided subtopics such as a Draco-based lossy geometry codec and zlib or Zstandard lossless compression [Unverified; package availability and API stability depend on distro and release].

```cpp
#include <point_cloud_transport/point_cloud_transport.hpp>

point_cloud_transport::PointCloudTransport pct(node);
auto pub = pct.advertise("points", 1);
pub.publish(cloud_msg);
```

Lossless codecs (zlib, Zstandard) reduce redundant structure, but float coordinates compress poorly. Lossy geometry codecs reach much higher ratios by quantizing positions, and the quantization step bounds the positional error. Choose it from the perception requirement, not the bandwidth target alone.

#### Reducing Data Before Transport

| Technique | Effect | Notes |
| --- | --- | --- |
| Voxel-grid downsampling (PCL `VoxelGrid` or an equivalent filter) | Reduces point count roughly in proportion to the leaf size | Requires CPU on the sensor host, and the leaf size loses fine detail |
| Range or region cropping | Removes points outside the area of interest | Cheap with pass-through filters |
| Field trimming | Removes unused fields | Reduces `point_step` |
| Organized-cloud range image encoding | Transmits a 2D `16UC1` range image, reconstructing XYZ at the consumer | Compresses well with PNG, requires known sensor intrinsics |

---

### Video Codecs and GPU Pipelines

#### Inter-Frame Video Codecs

H.264 and H.265 exploit temporal redundancy and can deliver 1080p video at a few Mbit/s. Costs and constraints:

- **Latency.** Encoders using B-frames or large lookahead add delay. For teleoperation, configure low-latency presets (no B-frames, small GOP).
- **Loss sensitivity.** A lost frame can corrupt following frames until the next keyframe. Choose a keyframe interval that balances recovery time against bitrate.
- **Hardware encoders.** NVENC, VAAPI, and platform encoders on embedded modules offload the CPU. API and package availability are platform-specific [Unverified].
- **Transport.** Bitstreams travel as byte arrays in a message such as `CompressedImage` with a codec-specific `format`, or in a dedicated compressed-video message type provided by an ecosystem package (for example from the Foxglove message schemas) [Unverified; check the consuming tool's supported types].

If the camera already outputs MJPEG or H.264, forwarding the camera's bitstream without re-encoding saves encode CPU and a generation of quality loss. Whether a given driver can publish camera-native bitstreams directly depends on the driver [Unverified].

#### GPU-Resident Pipelines

When processing stages run on a GPU (resize, debayer, rectification, inference), copying frames to host memory between stages can dominate latency. Two ROS 2 mechanisms address this:

- **Type adaptation (REP-2007):** publishers and subscribers exchange an application-native C++ type (such as a handle to GPU memory) within one process, with conversion to a ROS message only for non-intra-process subscribers.
- **Type negotiation (REP-2009):** endpoints agree on the best representation. Its implementation status varies by ecosystem [Unverified].

Vendor frameworks such as NVIDIA's Isaac ROS (NITROS) build on these ideas to keep buffers on the GPU across nodes in a container [Unverified details; consult the vendor documentation]. These pipelines generally require co-located nodes in one composable-node container and vendor-specific hardware.

---

### Composable Image-Processing Pipelines

Placing a camera driver and its first processing stages in one component container removes serialization and middleware hops between them. Intra-process communication (IPC) is the `rclcpp` mechanism that passes message pointers between nodes in the same process, bypassing the RMW. It is zero-copy when messages are published as `std::unique_ptr` and consumed with `const` shared-pointer signatures.

```mermaid
flowchart TD
    subgraph C1[Container on robot: intra-process enabled]
        CAM[Camera driver: publishes Bayer raw] --> DEB[Debayer]
        DEB --> RECT[Rectify]
        RECT --> DET[Detector]
        RECT --> RES[Resize for streaming]
    end
    RES -->|image_transport compressed| NET[Wi-Fi link]
    NET --> DEC[Decode on base station]
    DEC --> UI[Operator UI]
    CAM -.->|raw or compressed| REC[rosbag2 recorder]
    DET --> OUT[Detections: small messages]
```

#### Launch File

Plugin names and topic names below are illustrative of the `image_proc` component set. Confirm them with `ros2 component types` and `ros2 node info` on your distro [Unverified].

```python
# launch/image_pipeline.launch.py
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode

IPC = [{"use_intra_process_comms": True}]


def generate_launch_description():
    container = ComposableNodeContainer(
        name="image_container",
        namespace="camera",
        package="rclcpp_components",
        executable="component_container_mt",   # multi-threaded: parallel callbacks
        composable_node_descriptions=[
            ComposableNode(
                package="my_camera_pkg",
                plugin="my_camera_pkg::CameraNode",
                name="driver",
                parameters=[{"pixel_format": "bayer_rggb8", "fps": 30.0}],
                remappings=[("image_raw", "image_raw")],
                extra_arguments=IPC,
            ),
            ComposableNode(
                package="image_proc",
                plugin="image_proc::DebayerNode",
                name="debayer",
                remappings=[("image_raw", "image_raw"), ("image_color", "image_color")],
                extra_arguments=IPC,
            ),
            ComposableNode(
                package="image_proc",
                plugin="image_proc::RectifyNode",
                name="rectify",
                remappings=[
                    ("image", "image_color"),
                    ("camera_info", "camera_info"),
                    ("image_rect", "image_rect_color"),
                ],
                extra_arguments=IPC,
            ),
        ],
        output="screen",
    )
    return LaunchDescription([container])
```

**Design rules**

- Put the high-bandwidth chain (driver, debayer, rectify, inference) in one container, and enable IPC for each node.
- Place slow consumers in separate callback groups or a multi-threaded container so they cannot block the camera callback.
- Any inter-process subscriber on a topic (including `ros2 topic hz`, `rqt`, or a recorder) forces the publisher to also serialize and publish through the RMW for that subscriber, even when IPC serves the others.
- `image_transport` compressed publishers use the plugin's own publishers, so the compressed path does not benefit from IPC [Unverified; verify with `get_intra_process_subscription_count()`].

#### Synchronizing Images with Metadata

Rectification and stereo or RGB-D fusion need an image and its `CameraInfo` (or a second image) with matching timestamps. Use `message_filters`:

| Policy | Behavior |
| --- | --- |
| `ExactTime` | Requires identical stamps. Works for hardware-synchronized sensors. |
| `ApproximateTime` | Matches within a tolerance, with a queue size and slop parameter. A large queue holds many full frames in memory. |

`image_transport::CameraSubscriber` bundles an image subscription with its `camera_info` and delivers them together.

---

### Backpressure, Drops, and Latency Control

#### Queue-Induced Latency

If a consumer takes $t_p$ per frame while frames arrive at period $1/f$, and $t_p > 1/f$, the consumer is saturated. With a keep-last queue of depth $d$, the worst-case age of the frame being processed is approximately:

$$A_{\max} \approx d \cdot t_p$$

Frames are silently overwritten when the queue is full. A deep queue increases completeness and age together. For control and perception loops, depth 1 with a "process the newest frame" policy keeps age near $t_p$.

**Example**

A detector takes 80 ms on a 30 Hz stream. With depth 10, a frame can be about 800 ms old when processed. With depth 1, it is about 80 ms old, and roughly 60 % of frames are dropped (about 12.5 of 30 frames per second are processed).

#### Lazy Processing

Skip work when nobody listens. `get_subscription_count()` returns the number of subscribers matched to a publisher.

```cpp
#include <opencv2/imgproc.hpp>
#include <cv_bridge/cv_bridge.hpp>
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/image.hpp>

class ImageDownscaler : public rclcpp::Node
{
public:
  explicit ImageDownscaler(const rclcpp::NodeOptions & options)
  : Node("image_downscaler", options)
  {
    max_age_ = declare_parameter("max_age_s", 0.2);
    scale_ = declare_parameter("scale", 0.5);
    auto qos = rclcpp::SensorDataQoS().keep_last(1);
    pub_ = create_publisher<sensor_msgs::msg::Image>("image_small", qos);
    sub_ = create_subscription<sensor_msgs::msg::Image>(
      "image_raw", qos,
      [this](sensor_msgs::msg::Image::ConstSharedPtr msg) { on_image(msg); });
  }

private:
  void on_image(const sensor_msgs::msg::Image::ConstSharedPtr & msg)
  {
    // 1. Lazy: nothing to do if nobody wants the output.
    if (pub_->get_subscription_count() + pub_->get_intra_process_subscription_count() == 0) {
      return;
    }

    // 2. Freshness: drop frames that are already stale.
    //    Valid only if the stamp and this node's clock share a time base.
    const double age = (now() - rclcpp::Time(msg->header.stamp, now().get_clock_type())).seconds();
    if (age > max_age_) {
      RCLCPP_DEBUG(get_logger(), "dropping stale frame, age %.3f s", age);
      return;
    }

    // 3. Zero-copy read when the encoding already matches.
    auto src = cv_bridge::toCvShare(msg, "bgr8");

    // 4. Resize straight into the outgoing message buffer (no extra copy).
    const int w = static_cast<int>(src->image.cols * scale_);
    const int h = static_cast<int>(src->image.rows * scale_);
    auto out = std::make_unique<sensor_msgs::msg::Image>();
    out->header = msg->header;
    out->height = h;
    out->width = w;
    out->encoding = "bgr8";
    out->is_bigendian = false;
    out->step = static_cast<uint32_t>(w * 3);
    out->data.resize(static_cast<size_t>(out->step) * h);
    cv::Mat dst(h, w, CV_8UC3, out->data.data());
    cv::resize(src->image, dst, dst.size(), 0, 0, cv::INTER_AREA);

    pub_->publish(std::move(out));   // out must not be used after this line
  }

  double max_age_{0.2};
  double scale_{0.5};
  rclcpp::Publisher<sensor_msgs::msg::Image>::SharedPtr pub_;
  rclcpp::Subscription<sensor_msgs::msg::Image>::SharedPtr sub_;
};
```

The subscription itself still receives (and the middleware still delivers) every frame. For full laziness, create the input subscription only while the output has subscribers, using a periodic check or a lifecycle-style connect and disconnect pattern.

#### Throttling

```bash
# Republish at a reduced rate (messages per second)
ros2 run topic_tools throttle messages /camera/image_raw 5.0 /camera/image_5hz
```

A throttle node still receives and deserializes every full-rate message, so for large data, reduce the rate at the source (camera driver parameters) when possible.

#### Executor and Threading

- Run decode, resize, and inference in callback groups separate from the camera or timer callbacks.
- A mutually exclusive callback group serializes its callbacks. A reentrant group with a multi-threaded executor allows parallel processing but requires thread-safe handling of shared state.
- Avoid copying frames into unbounded user-level queues. A bounded single-slot "latest frame" mailbox consumed by a worker thread keeps age bounded.

---

### Recording and Replay

Recording large streams is disk-bound as well as CPU-bound.

```bash
ros2 bag record -o run_001 \
  --storage mcap --storage-preset-profile zstd_fast \
  --max-cache-size 1073741824 \
  --qos-profile-overrides-path qos_overrides.yaml \
  /camera/image_raw/compressed /lidar/points /tf /tf_static
```

```yaml
# qos_overrides.yaml
/camera/image_raw/compressed:
  history: keep_last
  depth: 5
  reliability: best_effort
  durability: volatile
```

| Practice | Reason |
| --- | --- |
| Record compressed image topics rather than raw | Disk throughput and storage scale with payload size |
| Use a high-throughput storage plugin and a large write cache | Avoids message drops when the disk stalls briefly |
| Set QoS overrides to match the publisher | A recorder defaulting to reliable cannot subscribe to a best-effort publisher |
| Monitor recorder CPU and drops | The recorder is an inter-process subscriber and forces serialization |

Storage plugin names, preset profiles, and cache options vary by distro [Unverified]. Check `ros2 bag record --help`. Replay of large bags also benefits from compressed topics, and the replay QoS must match what consumers request.

---

### Configuration Recipes

#### Kernel Network Tuning

```bash
# /etc/sysctl.d/10-ros2-large-data.conf  (illustrative starting values)
net.core.rmem_max=268435456
net.core.rmem_default=268435456
net.core.wmem_max=268435456
net.ipv4.ipfrag_time=3
net.ipv4.ipfrag_high_thresh=134217728
```

```bash
sudo sysctl --system
```

- `rmem_max` caps the receive buffer an application can request. If the DDS asks for more than this, the kernel silently clamps it.
- `ipfrag_high_thresh` is the memory limit for IP reassembly, and `ipfrag_time` is how long incomplete fragment sets are held.
- Start from these values and adjust from measurements. Appropriate numbers depend on message sizes, rates, and available RAM [Inference].

#### Link Verification

```bash
# UDP throughput and loss at a representative datagram size
iperf3 -s                                       # on the receiver
iperf3 -c <receiver_ip> -u -b 200M -l 1400 -t 30   # on the sender; read the loss and jitter columns

# Drops and reassembly failures
netstat -su | grep -i -E "receive errors|buffer errors|reassembly"
nstat -az IpReasmFails UdpRcvbufErrors
ip -s link show eth0
```

Rising `UdpRcvbufErrors` indicates the socket buffer overflowed (raise buffers or reduce burstiness). Rising `IpReasmFails` indicates incomplete IP fragment sets (loss, or reassembly limits too low).

#### Fast DDS Profile for Large Streams

Element names and placement vary across Fast DDS versions, and the RMW applies profiles to endpoints under conditions that depend on the `rmw_fastrtps_cpp` version [Unverified]. Validate against the Fast DDS documentation for your release.

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<profiles xmlns="http://www.eprosima.com/XMLSchemas/fastRTPS_Profiles">

  <transport_descriptors>
    <transport_descriptor>
      <transport_id>udp_large</transport_id>
      <type>UDPv4</type>
      <sendBufferSize>8388608</sendBufferSize>
      <receiveBufferSize>16777216</receiveBufferSize>
      <maxMessageSize>65500</maxMessageSize>
    </transport_descriptor>
  </transport_descriptors>

  <participant profile_name="large_data_participant" is_default_profile="true">
    <rtps>
      <useBuiltinTransports>false</useBuiltinTransports>
      <userTransports>
        <transport_id>udp_large</transport_id>
      </userTransports>
      <flow_controller_descriptor_list>
        <flow_controller_descriptor>
          <name>video_limiter</name>
          <scheduler>FIFO</scheduler>
          <max_bytes_per_period>200000</max_bytes_per_period>
          <period_ms>10</period_ms>
        </flow_controller_descriptor>
      </flow_controller_descriptor_list>
    </rtps>
  </participant>

  <data_writer profile_name="/camera/image_raw/compressed">
    <qos>
      <publishMode>
        <kind>ASYNCHRONOUS</kind>
        <flow_controller_name>video_limiter</flow_controller_name>
      </publishMode>
    </qos>
    <historyMemoryPolicy>PREALLOCATED_WITH_REALLOC</historyMemoryPolicy>
  </data_writer>

</profiles>
```

```bash
export RMW_IMPLEMENTATION=rmw_fastrtps_cpp
export FASTRTPS_DEFAULT_PROFILES_FILE=/etc/robot/fastdds_large_data.xml
export RMW_FASTRTPS_USE_QOS_FROM_XML=1
```

**Notes**

- The flow controller above allows 200,000 bytes per 10 ms, which is about 20 MB/s (160 Mbit/s). Pick the cap from the measured goodput of the link, leaving headroom for other traffic.
- Setting `useBuiltinTransports` to `false` with a UDP-only descriptor disables the builtin shared-memory transport, which gives up same-host shared-memory performance. Omit those two elements if same-host shared memory is wanted, and add the UDP buffer sizes through a descriptor that coexists with it.
- Writer profiles are matched by topic name when the QoS-from-XML option is enabled [Unverified for all versions].

#### Cyclone DDS Configuration for Large Samples

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<CycloneDDS xmlns="https://cdds.io/config"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="https://cdds.io/config https://raw.githubusercontent.com/eclipse-cyclonedds/cyclonedds/master/etc/cyclonedds.xsd">
  <Domain id="any">
    <General>
      <MaxMessageSize>65500B</MaxMessageSize>
      <FragmentSize>4000B</FragmentSize>
    </General>
    <Internal>
      <SocketReceiveBufferSize min="10MB"/>
      <Watermarks>
        <WhcHigh>8MB</WhcHigh>
      </Watermarks>
    </Internal>
  </Domain>
</CycloneDDS>
```

```bash
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
export CYCLONEDDS_URI=file:///etc/robot/cyclonedds_large.xml
```

Element names, defaults, and placement differ across Cyclone DDS releases (some are under different sections in newer versions) [Unverified]. Validate against the XSD for your installed version. Larger `FragmentSize` values reduce per-fragment overhead but require that the network path supports the resulting IP fragmentation, or an MTU large enough to carry them.

#### Wi-Fi and Remote Access Guidelines

| Guideline | Rationale |
| --- | --- |
| Use 5 GHz or 6 GHz channels with a clean spectrum | Reduces retransmissions and contention |
| Disable DDS multicast data, use unicast peers or a discovery server | Wi-Fi multicast is often sent at low basic rates and may be filtered |
| Compress before the radio link | Cuts airtime and fragment count |
| Use best-effort QoS for live video, reliable only for control and maps | Prevents retransmission-induced latency |
| Send one stream to a gateway node and fan out locally | Avoids multiplying the load on the radio by the number of viewers |
| Consider a dedicated bridge for browser or remote UI (a WebSocket-based bridge or MJPEG HTTP server) | Browser clients cannot speak RTPS, and bridges can serve compressed frames |

Bridge packages (for example `foxglove_bridge`, `rosbridge_suite`, `web_video_server`) differ greatly in efficiency. JSON-based bridges that encode binary data as text are far more CPU- and bandwidth-intensive than binary-protocol bridges [Inference]. Benchmark the candidates on your hardware.

---

### Verification and Benchmarking

#### Metrics to Collect

| Metric | Tool or method |
| --- | --- |
| Throughput | `ros2 topic bw`, `iperf3`, interface counters |
| Frame rate | `ros2 topic hz` or timestamp deltas in-process |
| End-to-end latency | Capture timestamp compared with display time, with synchronized clocks |
| Drops | Timestamp gaps compared with the expected period |
| CPU and memory per process | `top`, `pidstat`, `perf` |
| Network health | `netstat -su`, `nstat`, `tcpdump`, Wireshark RTPS dissector |

`ros2 topic hz` and `ros2 topic bw` subscribe to the topic, receive full messages, and join as inter-process subscribers. They can themselves change behavior (forcing serialization, adding load). Prefer in-process measurement for precise results.

For cross-host latency, synchronize clocks (PTP or chrony) first. Without synchronization, latency measured from a remote header stamp is meaningless.

#### Latency and Drop Probe

```python
import statistics

import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from sensor_msgs.msg import Image


class ImageProbe(Node):
    def __init__(self):
        super().__init__("image_probe")
        self.declare_parameter("topic", "/camera/image_raw")
        self.declare_parameter("expected_hz", 30.0)
        self.declare_parameter("frames", 300)
        self.period = 1.0 / self.get_parameter("expected_hz").value
        self.target = self.get_parameter("frames").value
        self.lat_ms = []
        self.missed = 0
        self.last_stamp = None
        self.done = False
        self.create_subscription(
            Image, self.get_parameter("topic").value, self.on_image, qos_profile_sensor_data
        )

    def on_image(self, msg):
        if self.done:
            return
        stamp = msg.header.stamp.sec + msg.header.stamp.nanosec * 1e-9
        now = self.get_clock().now().nanoseconds * 1e-9
        self.lat_ms.append((now - stamp) * 1e3)
        if self.last_stamp is not None:
            gap = stamp - self.last_stamp
            self.missed += max(0, round(gap / self.period) - 1)
        self.last_stamp = stamp
        if len(self.lat_ms) >= self.target:
            self.report()
            self.done = True

    def report(self):
        s = sorted(self.lat_ms)
        p95 = s[int(0.95 * (len(s) - 1))]
        total = len(s) + self.missed
        self.get_logger().info(
            f"frames={len(s)} missed={self.missed} ({100.0 * self.missed / total:.1f} %) "
            f"latency ms: median={statistics.median(s):.1f} p95={p95:.1f} max={s[-1]:.1f}"
        )


def main():
    rclpy.init()
    node = ImageProbe()
    while rclpy.ok() and not node.done:
        rclpy.spin_once(node, timeout_sec=0.1)
    node.destroy_node()
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

The probe runs in `rclpy`, which deserializes the full `Image` in Python. At high resolutions it can itself become the bottleneck, so treat its numbers as an upper bound on latency and use a lightweight C++ probe or tracing for precise work. The header stamp must come from the same clock domain as the node's clock, so the latency is valid only when the driver stamps frames with ROS time and the hosts are synchronized.

**Output**

Illustrative result (values depend on hardware, network, and configuration):

```text
[INFO] [image_probe]: frames=300 missed=14 (4.5 %) latency ms: median=38.2 p95=61.7 max=112.4
```

#### Tuning Workflow

1. **Budget.** Compute payload size and bandwidth per stream and per link.
2. **Reduce at source.** Choose the lowest resolution, rate, and encoding the application needs.
3. **Co-locate.** Put the processing chain in a single container with IPC enabled.
4. **Compress.** Add a transport plugin or codec before the bandwidth-limited link. Pick its parameters from measured CPU and quality.
5. **QoS.** Use best effort with shallow depth for live streams, and verify matching with `ros2 topic info --verbose`.
6. **Kernel and middleware.** Raise UDP buffers, check fragment settings, and add flow control if bursts overflow buffers.
7. **Measure.** Collect throughput, latency percentiles, drop rate, and CPU on target hardware under realistic load, including recording and visualization.
8. **Failure test.** Degrade the link (loss, jitter, rate limit with `tc netem`), and confirm that frames drop gracefully instead of building latency.
9. **Codify.** Store launch files, XML, sysctl values, and codec parameters in version control.

```bash
# Emulate a lossy link for failure testing (requires root; remove afterwards)
sudo tc qdisc add dev eth0 root netem loss 1% delay 20ms 5ms rate 50mbit
sudo tc qdisc del dev eth0 root
```

---

### Pitfalls and Design Guidelines

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Streaming raw 1080p over Wi-Fi | Saturated link, near-zero frame survival under loss | Compress at the source, use best effort |
| Reliable QoS on a live stream over a lossy link | Retransmission queues, latency grows without bound | Best effort, shallow depth |
| Deep history for large messages | Large memory use and stale frames | Depth 1 to 5 |
| Requesting a different encoding than the stream provides | Hidden per-frame conversion | Match encodings, convert once |
| Publishing `const &` instead of `std::unique_ptr` in a composable pipeline | Hidden full copy at every publish | Publish `std::unique_ptr`, consume `ConstSharedPtr` |
| Monitoring or recording tools attached during benchmarks | Forced serialization and extra load | Use in-process counters or tracing |
| Processing every frame at a rate higher than the algorithm can sustain | Growing queue age | Process newest frame only, drop stale frames |
| Multiple remote viewers each subscribing to raw or compressed streams | Link load multiplies by viewer count | Use a gateway or relay, or a single bridge |
| Undersized UDP buffers | Kernel drops (`UdpRcvbufErrors`), fragmented loss | Raise `rmem_max` and the DDS socket buffer request |
| Assuming a transport plugin exists on every machine | Silent fallback to raw or no data | Install the same plugin packages on both ends, set the transport hint explicitly |
| Lossy compression in a perception path | Reduced detector accuracy | Evaluate the algorithm on compressed input before deploying |
| Comparing timestamps across unsynchronized hosts | Meaningless latency numbers | PTP or chrony before measuring |

---

### Troubleshooting Matrix

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Topic listed, no images received | Incompatible QoS, missing transport plugin, firewall blocks UDP ranges | `ros2 topic info -v`, incompatible-QoS events, installed plugin packages |
| Frames arrive at a fraction of the publish rate over Wi-Fi | Fragment loss with best effort, insufficient goodput | `iperf3` loss, `nstat`, compress, lower resolution |
| Latency grows steadily during a run | Reliable QoS or deep queue under saturation | Switch to best effort, reduce depth, process newest frame |
| High CPU on the publisher with no obvious consumers | Another subscriber (tool, recorder, bridge) is forcing serialization, or encoding without lazy gating | `get_subscription_count()`, `ros2 node info`, stop monitoring tools |
| High CPU on the subscriber | Decoding compressed streams, full-resolution conversions | Profile with `perf`, reduce resolution or rate, hardware decode |
| `UdpRcvbufErrors` rising | Socket buffer overflow | Raise `rmem_max` and DDS buffer settings, add flow control |
| `IpReasmFails` rising | Lost IP fragments or reassembly limits | Check link loss, raise `ipfrag_high_thresh`, consider jumbo frames |
| Recorder drops messages | Disk or CPU saturation, QoS mismatch | Record compressed topics, increase cache, apply QoS overrides |
| Compressed stream shows artifacts or freezes after a loss | Inter-frame codec waiting for a keyframe | Shorten keyframe interval, use intra-only JPEG for loss-prone links |
| `ros2 topic list` shows subtopics but a viewer shows nothing | Viewer set to a transport that is not published | Select the transport explicitly, run `ros2 topic list` and check the plugin packages |

---

**Conclusion**

Large data transport is a budgeting and topology problem before it is a tuning problem. Decide where raw data may live (inside one process or host, ideally on zero-copy paths) and where it must be reduced (before any bandwidth-limited link). On the wire, fragmentation turns small packet loss into frequent frame loss, so best-effort delivery needs compressed, small samples, and reliable delivery needs flow control and bounded queues. `image_transport` and `point_cloud_transport` provide compression through plugins, composable containers eliminate hops inside the robot, and lazy processing with stale-frame dropping keeps latency bounded under overload. Defaults, plugin names, and configuration elements differ across ROS 2 distributions and DDS versions, so confirm each setting with measurements of throughput, latency percentiles, drop rate, and CPU on the target hardware.

**Related Topics**

- Intra-process communication, loaned messages, and shared-memory zero-copy transport
- DDS discovery and network configuration tuning
- Fast DDS flow controllers, data sharing, and history memory policies
- Cyclone DDS and iceoryx shared-memory configuration
- REP-2007 type adaptation and REP-2009 type negotiation
- Hardware video encoding and decoding (NVENC, VAAPI, V4L2) in robotics pipelines
- `rmw_zenoh_cpp` and Zenoh bridges for wide-area and constrained links
- Camera calibration, `camera_info`, and stereo or RGB-D synchronization
- `ros2_tracing` for latency analysis across pipelines
- Network emulation (`tc netem`) and fault-injection testing for robot fleets