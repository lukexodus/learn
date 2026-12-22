## High Bandwidth Data Transport


Modern robots stream tens of megabytes to several gigabytes per second of sensor data: multi-camera video, LiDAR sweeps, depth maps, radar cubes, and high-rate inertial streams. High bandwidth data transport is the engineering discipline of moving that data from the sensor to the algorithms that consume it, within a bounded latency, with predictable loss behavior and without starving the CPU, memory, or network. It spans physical interfaces, network configuration, middleware, memory management, compression, time synchronization, and the software patterns that keep the whole path observable and testable.

### Scope and Role in Robotic Perception

**Key Points**

- Perception quality is bounded by transport quality: a dropped, late, or mis-timestamped frame can degrade detection, tracking, and sensor fusion regardless of algorithm sophistication.
- Four properties characterize any sensor data path: **throughput** (sustained bytes per second), **latency** (time from exposure to availability in the consumer), **jitter** (variation of latency), and **loss** (frames or packets that never arrive).
- The slowest stage of the path sets the sustainable rate. Candidates include the sensor link, NIC, kernel socket buffers, CPU copies, serialization, DRAM bandwidth, PCIe, and disk (when recording).
- Most high-rate bugs are not algorithmic; they are queue overflows, undersized socket buffers, fragmented large messages, mismatched QoS, thermal throttling, shared USB controllers, or time-base mistakes.
- Design in this order: budget the bandwidth, choose the interface, tune the network and OS, choose the middleware path (copy versus zero-copy), decide on compression, define the queueing and drop policy, then instrument everything.

### Bandwidth Budgeting

The raw data rate of an image stream with width $W$, height $H$, $b$ bits per pixel, and frame rate $f$ is:

$$B_{img} = W \cdot H \cdot b \cdot f \quad \text{(bits per second)}$$

For a LiDAR, $B_{lidar} = R_{pts} \cdot s_{pt}$, where $R_{pts}$ is points per second and $s_{pt}$ is bytes per point (including intensity, ring, and timestamp fields if present).

| Stream | Format | Computed rate |
| --- | --- | --- |
| 1280×720 depth, 30 fps | 16 bits per pixel | $1280 \cdot 720 \cdot 16 \cdot 30 \approx 0.44$ Gb/s |
| 1920×1080 camera, 30 fps | Bayer raw, 8 bits per pixel | $\approx 0.50$ Gb/s (497.7 Mb/s) |
| 1920×1080 camera, 30 fps | RGB, 24 bits per pixel | $\approx 1.49$ Gb/s |
| 3840×2160 camera, 30 fps | Bayer raw, 8 bits per pixel | $\approx 1.99$ Gb/s |
| 3840×2160 camera, 30 fps | RGB, 24 bits per pixel | $\approx 5.97$ Gb/s |
| LiDAR, 2,000,000 points/s (hypothetical) | 16 bytes per point | $32$ MB/s $= 256$ Mb/s |

**Example**: aggregate for a robot with four 1080p30 Bayer-raw cameras and one LiDAR (hypothetical rates from the table):

$$4 \times 497.7 + 256 \approx 2247 \text{ Mb/s} \approx 2.25 \text{ Gb/s}$$

This exceeds a single 1 Gb/s Ethernet link, so the design needs a faster uplink (2.5/5/10 GbE), multiple links, on-sensor reduction (ROI, binning, lower frame rate), or compression.

#### Protocol Overhead

On Ethernet, each frame carries 38 bytes of wire overhead (preamble 8, header 14, FCS 4, inter-frame gap 12), plus 20 bytes of IPv4 header and 8 bytes of UDP header inside the MTU:

| MTU | UDP payload per packet | Wire bytes per packet | Payload efficiency |
| --- | --- | --- | --- |
| 1500 | 1472 | 1538 | $1472/1538 \approx 95.7\%$ |
| 9000 (jumbo) | 8972 | 9038 | $8972/9038 \approx 99.3\%$ |

At 1 Gb/s line rate (125 MB/s on the wire), a 1500-byte MTU implies roughly $125\times10^6 / 1538 \approx 81{,}000$ packets per second, versus roughly $13{,}800$ with a 9000-byte MTU. Fewer packets per second means fewer interrupts and per-packet CPU cost, which is the main benefit of jumbo frames.

**Example**: the transfer-time bound for one 1080p RGB frame ($1920\cdot1080\cdot3 = 6{,}220{,}800$ bytes) over 1 GbE with a 1500-byte MTU. The UDP payload ceiling is about $957$ Mb/s ($\approx 119.6$ MB/s), so:

$$t_{transfer} \approx \frac{6.22\ \text{MB}}{119.6\ \text{MB/s}} \approx 52\ \text{ms}$$

This is longer than the 33.3 ms period at 30 fps, so the link supports only about 19 fps of raw RGB. Choosing a lighter pixel format (Bayer or YUV 4:2:2) or compressing resolves this.

#### Interface Rates

Nominal rates are signaling rates; usable payload is lower because of line encoding and protocol overhead. Confirm exact figures and cable-length limits in vendor datasheets.

| Interface | Nominal rate | Notes |
| --- | --- | --- |
| Gigabit Ethernet (GigE Vision) | 1 Gb/s | Up to 100 m over copper; PoE common |
| 2.5 / 5 / 10 GbE | 2.5 / 5 / 10 Gb/s | Common for multi-camera and LiDAR aggregation |
| USB 3.0 (USB 3.2 Gen 1) | 5 Gb/s signaling | 8b/10b encoding limits payload to at most 4 Gb/s; passive cable lengths are short |
| USB 3.2 Gen 2 | 10 Gb/s signaling | 128b/132b encoding; real throughput depends on host controller and device |
| CoaXPress | 6.25 Gb/s (CXP-6) and 12.5 Gb/s (CXP-12) per connection | Needs a frame grabber; multiple connections can be aggregated; long coax runs |
| MIPI CSI-2 | Gb/s-class per lane, multiple lanes | On-board SoC interface; short traces or flex cables |
| GMSL / FPD-Link (serializer-deserializer) | Several Gb/s per link, generation-dependent | Automotive-style cameras over coax or twisted pair |
| PCIe Gen3 ×4 | $8\ \text{GT/s} \times 4 \times 128/130 \approx 3.94$ GB/s | Frame grabbers, NICs, NVMe, accelerators |

### Data Path Architecture

The path from photons to algorithm crosses many boundaries, and each boundary can add a copy, a queue, or a context switch.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="900" height="260" role="img">
<title>Sensor Data Path (svg_diagram)</title>
<rect x="0" y="0" width="900" height="260" fill="#f8fafc" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Sensor Data Path (svg_diagram)</text>
<rect x="15" y="50" width="120" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="75" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Sensor</text>
<text x="75" y="98" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">exposure / readout</text>
<rect x="165" y="50" width="120" height="70" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="225" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Link</text>
<text x="225" y="98" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">GigE / USB3 / CSI-2</text>
<rect x="315" y="50" width="120" height="70" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="375" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">NIC / DMA</text>
<text x="375" y="98" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">RX ring buffer</text>
<rect x="465" y="50" width="120" height="70" rx="8" fill="#fae8ff" stroke="#a21caf" />
<text x="525" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Kernel</text>
<text x="525" y="98" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">socket buffer</text>
<rect x="615" y="50" width="120" height="70" rx="8" fill="#ffedd5" stroke="#c2410c" />
<text x="675" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Middleware</text>
<text x="675" y="98" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">DDS / shared mem</text>
<rect x="765" y="50" width="120" height="70" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="825" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Application</text>
<text x="825" y="98" text-anchor="middle" font-family="monospace" font-size="10" fill="#0f172a">CPU / GPU consumer</text>
<line x1="135" y1="85" x2="163" y2="85" stroke="#475569" stroke-width="2" marker-end="url(#dtarrow)" />
<line x1="285" y1="85" x2="313" y2="85" stroke="#475569" stroke-width="2" marker-end="url(#dtarrow)" />
<line x1="435" y1="85" x2="463" y2="85" stroke="#475569" stroke-width="2" marker-end="url(#dtarrow)" />
<line x1="585" y1="85" x2="613" y2="85" stroke="#475569" stroke-width="2" marker-end="url(#dtarrow)" />
<line x1="735" y1="85" x2="763" y2="85" stroke="#475569" stroke-width="2" marker-end="url(#dtarrow)" />

<text x="75" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#0f172a`">timestamp source</text>

<text x="225" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#0f172a`">bandwidth limit</text>

<text x="375" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#0f172a`">DMA write to RAM</text>

<text x="525" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#0f172a`">copy to user space</text>

<text x="675" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#0f172a`">serialize or loan</text>

<text x="825" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#0f172a`">queue and process</text>

<rect x="15" y="170" width="870" height="70" rx="8" fill="#f1f5f9" stroke="#64748b" stroke-dasharray="6 4" />
<text x="450" y="195" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Tuning knobs</text>
<text x="450" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">pixel format • MTU • ring size • socket buffer • IRQ affinity • QoS • compression • queue depth</text>
</svg>

```mermaid
flowchart TD
    A["New sensor stream to transport"] --> B{"Consumer on the same host?"}
    B -- "Yes" --> C{"Fixed-size messages and shared memory transport available?"}
    C -- "Yes" --> D["Zero-copy: loaned messages or shared memory"]
    C -- "No" --> E["Intra-process composition in one container process"]
    B -- "No" --> F{"Raw stream fits link with headroom?"}
    F -- "Yes" --> G["UDP-based best-effort transport, jumbo frames if supported"]
    F -- "No" --> H{"Latency critical?"}
    H -- "Yes" --> I["Hardware video encode or on-sensor reduction"]
    H -- "No" --> J["Per-frame or per-cloud compression plugins"]
    G --> K["Tune socket buffers, IRQ affinity, QoS"]
    I --> K
    J --> K
    D --> L["Instrument: rate, drops, latency, jitter"]
    E --> L
    K --> L
```

### Sensor Interfaces and Camera Standards

**GenICam refresher**: GenICam is the EMVA standard family that gives machine-vision cameras a uniform software interface. **GenApi** describes camera features in an XML file (exposure, gain, pixel format, trigger), **GenTL** defines the transport-layer API that vendor "producers" (`.cti` files) implement, and **SFNC** standardizes feature names.

| Interface | Strengths | Limitations |
| --- | --- | --- |
| GigE Vision | Long cables, PoE, standard NICs, multi-camera over switches | 1 Gb/s ceiling per link; CPU load from packet handling |
| 10GigE Vision | High bandwidth over standard cabling | Needs capable NIC, cooling, and CPU/interrupt tuning |
| USB3 Vision | Simple plug-and-play, low cost | Short cables, host-controller bandwidth is shared across devices on the same controller |
| CoaXPress | Very high bandwidth, long cables, power over coax | Requires a frame grabber (PCIe) |
| MIPI CSI-2 | Low power, direct to SoC ISP | Short distance; tied to SoC and driver support |
| GMSL / FPD-Link | Long cable runs over coax or twisted pair, power and control on the same link | Requires matching deserializer and SoC driver support |

**GigE Vision streaming** uses two protocols over UDP: GVCP (control, device port 3956) and GVSP (stream data). Frames are split into numbered packets with leader and trailer markers; the receiver can request resends of missing packets. Important camera features (names follow the standard feature naming, but exact support varies by device):

- `GevSCPSPacketSize`: stream packet size, typically set to the path MTU.
- `GevSCPD`: inter-packet delay, used to pace multiple cameras that share a link.
- Heartbeat timeout: if the application stops sending control-channel heartbeats (for example while paused in a debugger), the camera may drop the connection.

**Example**: acquiring frames through a GenTL producer with the Harvesters Python library (API details vary between Harvesters versions):

```python
from harvesters.core import Harvester

h = Harvester()
h.add_file("/opt/vendor/lib/producer_gige.cti")     # vendor GenTL producer
h.update()

with h.create(0) as ia:                               # first discovered device
    nm = ia.remote_device.node_map
    nm.PixelFormat.value = "BayerRG8"
    nm.Width.value, nm.Height.value = 1920, 1080
    nm.AcquisitionFrameRate.value = 30.0

    ia.start()
    for _ in range(100):
        with ia.fetch(timeout=2.0) as buffer:         # returns a buffer that must be released
            comp = buffer.payload.components[0]
            frame = comp.data.reshape(comp.height, comp.width).copy()   # copy before the buffer is requeued
    ia.stop()
h.reset()
```

Copying before leaving the `with` block matters: the buffer memory is requeued to the driver afterward.

**Embedded cameras (V4L2)**: measure what the driver actually delivers before building any pipeline.

```bash
v4l2-ctl -d /dev/video0 --set-fmt-video=width=1920,height=1080,pixelformat=UYVY \
         --stream-mmap --stream-count=300           # prints achieved frame rate
lsusb -t                                            # shows which USB cameras share a root hub or controller
```

### Network Transport for Sensor Streams

#### UDP, TCP, and Multicast

| Option | Strengths | Weaknesses | Typical use |
| --- | --- | --- | --- |
| UDP unicast | Low latency, no head-of-line blocking | No reliability or congestion control | Camera and LiDAR streams, DDS best-effort |
| UDP multicast | One transmission to many receivers | Needs IGMP snooping on switches; flooding if misconfigured; Wi-Fi performs poorly | Multiple consumers of the same stream |
| TCP | Reliable, ordered, congestion-controlled | Retransmission stalls add latency spikes for real-time data | Configuration, bulk transfer, recording upload |
| RTP over UDP | Standard video framing, timestamps, jitter buffers | Needs payloader and depayloader | Compressed video to remote stations |

**IP fragmentation hazard**: a UDP datagram larger than the MTU is split into IP fragments, and if any fragment is lost the whole datagram is discarded. Large middleware messages (such as raw images) are particularly exposed, so middleware-level fragmentation or application-level chunking is preferred, and the kernel's reassembly limits must be adequate.

#### Host and NIC Tuning

Values below are examples; appropriate settings depend on the NIC, kernel, and middleware, so consult the documentation of each component.

```bash
# Socket buffers and backlog
sudo sysctl -w net.core.rmem_max=268435456
sudo sysctl -w net.core.rmem_default=67108864
sudo sysctl -w net.core.netdev_max_backlog=5000

# IP reassembly (relevant when large UDP datagrams are fragmented)
sudo sysctl -w net.ipv4.ipfrag_high_thresh=134217728
sudo sysctl -w net.ipv4.ipfrag_time=3

# NIC: jumbo frames (every device on the path must support the MTU), ring size, coalescing
sudo ip link set dev eth1 mtu 9000
sudo ethtool -G eth1 rx 4096
sudo ethtool -C eth1 rx-usecs 50          # interrupt coalescing: larger values reduce CPU load but add latency
ethtool -k eth1                           # inspect offload features
ethtool -S eth1 | grep -i -E "drop|miss|err"
```

- **Interrupt affinity and RSS**: pin NIC interrupts (`/proc/irq/<n>/smp_affinity_list`) and receive threads to specific cores, away from latency-sensitive control threads. Receive-side scaling spreads flows across queues by hashing, so a single high-rate flow may still land on one queue.
- **CPU governor**: a performance governor avoids frequency-transition latency on busy cores.
- **Kernel bypass** (DPDK, AF_XDP) and batched receive syscalls (`recvmmsg`) reduce per-packet overhead for extreme rates; they add complexity and are usually justified only when the standard stack is measurably the bottleneck.

**Example**: a UDP receiver that enlarges its socket buffer and verifies what the kernel granted:

```python
import socket

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
sock.setsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF, 8 * 1024 * 1024)
granted = sock.getsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF)
# On Linux the reported value is doubled for bookkeeping and capped by net.core.rmem_max
print("SO_RCVBUF reports", granted, "bytes")
sock.bind(("0.0.0.0", 5000))
```

Check for kernel-level receive drops with:

```bash
nstat -az UdpRcvbufErrors UdpInErrors      # increasing counters indicate the socket buffer overflowed
```

#### Video Streaming with GStreamer

Hardware or low-latency software encoders turn raw video into a few megabits per second. Element names and caps vary by platform and installed plugins.

```bash
# Sender (software encoder, low-latency tuning)
gst-launch-1.0 v4l2src device=/dev/video0 ! video/x-raw,width=1920,height=1080,framerate=30/1 ! \
  videoconvert ! x264enc tune=zerolatency speed-preset=ultrafast bitrate=4000 key-int-max=30 ! \
  h264parse ! rtph264pay config-interval=1 pt=96 ! udpsink host=192.168.10.20 port=5000

# Receiver
gst-launch-1.0 udpsrc port=5000 caps="application/x-rtp,media=video,encoding-name=H264,payload=96" ! \
  rtpjitterbuffer latency=20 ! rtph264depay ! h264parse ! avdec_h264 ! videoconvert ! fakesink sync=false

# Jetson-style hardware encode (platform-specific elements)
# ... ! nvvidconv ! 'video/x-raw(memory:NVMM),format=NV12' ! nvv4l2h264enc bitrate=4000000 insert-sps-pps=true ! \
#   h264parse ! rtph264pay config-interval=1 pt=96 ! udpsink host=192.168.10.20 port=5000
```

`rtpjitterbuffer latency` trades reordering tolerance for added delay. Inter-frame codecs (H.264/H.265) can propagate artifacts after packet loss until the next keyframe, so `key-int-max` and error-resilience settings matter.

### Time Synchronization and Timestamping

Sensor fusion needs timestamps that reflect when data was **captured**, not when it arrived. Arrival-time stamps include variable transport and scheduling delay.

**PTP refresher**: the Precision Time Protocol (IEEE 1588) synchronizes clocks across a network using timestamped message exchanges. With master send time $t_1$, slave receive time $t_2$, slave delay-request send time $t_3$, and master receive time $t_4$:

$$\text{offset} = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}, \qquad \text{delay} = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

This assumes a symmetric path. Hardware timestamping in the NIC or switch removes most software jitter, which is why PTP accuracy depends heavily on hardware support.

```bash
ethtool -T eth1                                   # lists hardware timestamping capabilities
sudo ptp4l -i eth1 -m -H                          # run PTP on the NIC's hardware clock (linuxptp)
sudo phc2sys -s eth1 -c CLOCK_REALTIME -O 0 -m    # discipline the system clock from the NIC clock
```

- **Hardware triggering** (a shared GPIO or pulse-per-second line) aligns exposures across cameras and with LiDAR rotation phase, and is the strongest option when sub-millisecond alignment matters.
- **Exposure midpoint**: a device timestamp usually marks the start or end of exposure or readout; compute the midpoint when the sensor model is known.
- **Time-Sensitive Networking (TSN)** adds IEEE 802.1AS (gPTP) time synchronization and scheduling mechanisms such as 802.1Qbv time-aware shaping, giving deterministic latency for mixed traffic on supporting switches and NICs.
- **Clock domains**: keep the device clock, PTP clock, system clock, and ROS time distinctions explicit in code and documentation, and log offset estimates.

### ROS 2 Transport

#### Middleware Layers and QoS

ROS 2 applications talk to a middleware through the RMW (ROS Middleware) interface. Common implementations include Fast DDS, Cyclone DDS, and Connext; a Zenoh-based RMW is also available in recent distributions (maturity and defaults vary by release). DDS-based layers use RTPS over UDP for discovery and data, with optional shared-memory paths.

**QoS refresher**: Quality of Service profiles define delivery behavior per publisher and subscriber: reliability (reliable retransmission versus best effort), history (keep last N versus keep all), depth, and durability.

| Publisher reliability | Subscriber reliability | Result |
| --- | --- | --- |
| RELIABLE | RELIABLE | Compatible |
| RELIABLE | BEST_EFFORT | Compatible |
| BEST_EFFORT | BEST_EFFORT | Compatible |
| BEST_EFFORT | RELIABLE | **Incompatible** (no connection) |

High-rate sensor topics normally use best-effort delivery with a shallow queue so a slow consumer sees the newest data rather than a growing backlog; reliable delivery can stall a publisher when a receiver cannot keep up.

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy, DurabilityPolicy

SENSOR_QOS = QoSProfile(
    reliability=ReliabilityPolicy.BEST_EFFORT,
    history=HistoryPolicy.KEEP_LAST,
    depth=2,
    durability=DurabilityPolicy.VOLATILE,
)
```

`rclpy.qos.qos_profile_sensor_data` provides a similar preset.

**Cyclone DDS tuning example** (element names vary by release; consult the documentation of the installed version):

```bash
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
export CYCLONEDDS_URI=file:///etc/ros/cyclonedds.xml
```

```xml
<CycloneDDS>
  <Domain id="any">
    <General>
      <Interfaces><NetworkInterface name="eth1"/></Interfaces>
      <AllowMulticast>spdp</AllowMulticast>
    </General>
    <Internal>
      <SocketReceiveBufferSize min="10MB"/>
    </Internal>
  </Domain>
</CycloneDDS>
```

Binding DDS to the sensor-facing interface, restricting multicast to discovery, and enlarging the receive buffer are the usual first steps; the kernel's `net.core.rmem_max` must permit the requested size.

#### Intra-Process Communication and Composition

Running producer and consumer as components in one process avoids serialization and network traversal. In C++, publishing a `std::unique_ptr` message lets the middleware move ownership to a single intra-process subscriber instead of copying; additional subscribers that also need ownership can still trigger copies.

```cpp
auto msg = std::make_unique<sensor_msgs::msg::Image>();
msg->header.stamp = capture_stamp;
msg->header.frame_id = "camera_optical_frame";
msg->height = 1080; msg->width = 1920;
msg->encoding = "bgr8";
msg->step = 1920 * 3;
msg->data.assign(frame_ptr, frame_ptr + 1920 * 1080 * 3);
pub_->publish(std::move(msg));          // ownership moves; no deep copy for a single intra-process subscriber
```

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode


def generate_launch_description():
    container = ComposableNodeContainer(
        name="perception_container",
        namespace="",
        package="rclcpp_components",
        executable="component_container_mt",
        composable_node_descriptions=[
            ComposableNode(package="my_camera", plugin="my_camera::CameraDriver", name="camera",
                           extra_arguments=[{"use_intra_process_comms": True}]),
            ComposableNode(package="my_vision", plugin="my_vision::Detector", name="detector",
                           extra_arguments=[{"use_intra_process_comms": True}]),
        ],
        output="screen",
    )
    return LaunchDescription([container])
```

#### Loaned Messages and Shared-Memory Transports

When the RMW supports it, a publisher can **borrow** a message buffer from the middleware (potentially shared memory) and fill it in place, so the consumer reads the same memory without serialization. This generally requires fixed-size message types (no unbounded dynamic arrays), so standard `sensor_msgs/Image` and `PointCloud2` do not qualify directly; teams define bounded or fixed-size custom messages for zero-copy paths. Support depends on the RMW and configuration (for example, Cyclone DDS with iceoryx, or Fast DDS data sharing).

```cpp
if (pub_->can_loan_messages()) {
    auto loaned = pub_->borrow_loaned_message();
    fill_in_place(loaned.get());            // write directly into middleware-owned memory
    pub_->publish(std::move(loaned));
} else {
    auto msg = std::make_unique<MyFixedMsg>();
    fill_in_place(*msg);
    pub_->publish(std::move(msg));          // fall back to the normal path
}
```

#### Python Client Considerations

`rclpy` handles large messages less efficiently than `rclcpp` because of conversion overhead and the interpreter lock. A common architecture runs capture, transport, and heavy per-pixel stages in C++, and uses Python for orchestration, analysis, and lower-rate logic.

#### Image and Point Cloud Transport Plugins

`image_transport` publishes a topic through interchangeable plugins (raw, compressed JPEG/PNG, theora, and others depending on what is installed), and `point_cloud_transport` offers an equivalent mechanism for clouds with plugins such as zlib and Draco-based compression, depending on the installation. Subscribers choose the plugin, so a robot can publish compressed streams for a remote operator while local consumers use raw.

### Compression and Data Reduction

Reduce data at the earliest sensible point:

1. **Choose a lean format at the sensor**: Bayer raw (8 bits per pixel) is one third of RGB24; YUV 4:2:2 uses 16 bits per pixel; 16-bit depth can be reduced if range allows.
2. **Region of interest, binning, decimation, and frame-rate limiting** reduce data without any codec latency.
3. **Lossless compression** (PNG, zstd, LZ4) preserves exact values, which matters for depth and calibration data.
4. **Lossy compression** (JPEG, H.264/H.265, point cloud quantization) gives larger savings but can degrade downstream algorithms; validate detector and depth-estimation accuracy on compressed data.

The compression ratio is $R = B_{raw} / B_{comp}$. Compression is worthwhile for latency when compress time plus compressed transfer plus decompress time is less than raw transfer time over a link of throughput $C$:

$$T_{c} + \frac{B}{R\,C} + T_{d} < \frac{B}{C}$$

Hardware encoders (NVENC, VAAPI, SoC video blocks) make $T_c$ small for video; for point clouds, quantization plus a general-purpose compressor is a practical baseline.

**Example**: quantize and compress a point cloud (resolution and clip range chosen for the application):

```python
import numpy as np
import zstandard as zstd


def pack_cloud(xyz: np.ndarray, resolution: float = 0.005, level: int = 3) -> bytes:
    """Quantize to int16 at `resolution` metres (range about +/-163 m at 5 mm) and compress with zstd."""
    q = np.clip(np.round(xyz / resolution), -32768, 32767).astype(np.int16)
    return zstd.ZstdCompressor(level=level).compress(q.tobytes())


def unpack_cloud(blob: bytes, resolution: float = 0.005) -> np.ndarray:
    raw = zstd.ZstdDecompressor().decompress(blob)
    return np.frombuffer(raw, dtype=np.int16).reshape(-1, 3).astype(np.float32) * resolution


xyz = np.random.default_rng(0).uniform(-20, 20, (100_000, 3)).astype(np.float32)
blob = pack_cloud(xyz)
back = unpack_cloud(blob)
print("raw bytes:", xyz.nbytes, "packed bytes:", len(blob))
print("max abs error (m):", float(np.abs(back - xyz).max()))      # bounded by resolution / 2
```

**Output** (illustrative; compression ratio depends on the data, and uniform random points compress poorly compared with real scans)

```text
raw bytes: 1200000 packed bytes: 593000
max abs error (m): 0.0025
```

### Memory Copies, Shared Memory, and GPU Paths

Each full-frame copy consumes memory bandwidth and CPU time. A 1080p RGB frame is 6.22 MB, so one extra copy at 30 fps per consumer costs about $6.22 \times 30 \approx 187$ MB/s of read plus 187 MB/s of write traffic, and it also evicts useful data from caches. Counting copies along the path (kernel to user, user to serialized message, message to consumer, host to GPU) is a productive way to find latency.

Techniques:

- **Memory-mapped and DMA-buf buffers** (V4L2 `MMAP` and `DMABUF`) let the camera driver, ISP, and consumer share frames without CPU copies.
- **Pinned (page-locked) host memory** speeds host-to-GPU transfers and enables asynchronous copies.
- **Unified-memory SoCs** (for example, Jetson-class devices) share physical DRAM between CPU and GPU, and platform-specific buffer types (such as NVMM in GStreamer) keep frames in GPU-accessible memory through decode, conversion, and inference.
- **GPU-direct paths** (network or frame-grabber DMA directly into GPU memory) exist on supporting hardware and drivers and can remove the host-memory bounce entirely.
- **Buffer pools** avoid per-frame allocation, which otherwise causes page faults, fragmentation, and garbage-collection pauses.

**Example**: a single-producer, multi-consumer shared-memory frame ring with a sequence-number validity check (a seqlock-style pattern). Python provides no memory-ordering guarantees, and weakly ordered CPUs (for example, many ARM cores) can reorder stores, so production implementations should use C++ atomics, Boost.Interprocess, or iceoryx.

```python
import numpy as np
from multiprocessing import shared_memory


class FrameRing:
    """Fixed-size frame slots in shared memory. Header: [latest_index, slot_seq_0 .. slot_seq_{n-1}] (int64)."""

    def __init__(self, name, shape, dtype=np.uint8, slots=4, create=False):
        self.shape, self.dtype, self.slots = tuple(shape), np.dtype(dtype), slots
        frame_bytes = int(np.prod(self.shape)) * self.dtype.itemsize
        self._hdr_bytes = 8 * (1 + slots)
        size = self._hdr_bytes + slots * frame_bytes
        self.shm = shared_memory.SharedMemory(name=name, create=create, size=size if create else 0)
        self.hdr = np.ndarray((1 + slots,), dtype=np.int64, buffer=self.shm.buf)
        self.data = np.ndarray((slots,) + self.shape, dtype=self.dtype,
                               buffer=self.shm.buf, offset=self._hdr_bytes)
        self._next = 0
        if create:
            self.hdr[:] = 0
            self.hdr[0] = -1                       # no frame published yet

    def publish(self, frame):
        k = self._next
        s = k % self.slots
        self.hdr[1 + s] = 2 * k + 1                # odd: slot is being written
        self.data[s][...] = frame
        self.hdr[1 + s] = 2 * k + 2                # even: slot complete
        self.hdr[0] = k                            # announce newest frame
        self._next += 1

    def latest(self):
        """Return (frame_index, frame_copy) or None if nothing valid is available."""
        k = int(self.hdr[0])
        if k < 0:
            return None
        s = k % self.slots
        before = int(self.hdr[1 + s])
        if before != 2 * k + 2:                    # overwritten or still being written
            return None
        out = self.data[s].copy()
        after = int(self.hdr[1 + s])
        return (k, out) if after == before else None   # discard if the producer overwrote during the copy

    def close(self, unlink=False):
        self.hdr = None                            # release buffer views before closing
        self.data = None
        self.shm.close()
        if unlink:
            self.shm.unlink()
```

### Queueing, Backpressure, and Drop Policy

**Little's law** relates the average number of items in a system $L$, the arrival rate $\lambda$, and the average time an item spends in the system $W$:

$$L = \lambda W$$

If the arrival rate exceeds a stage's service rate $\mu$ (utilization $\rho = \lambda/\mu > 1$), any unbounded queue grows without limit and latency grows with it. Even at $\rho$ close to 1, bursts create long queues, so stages need headroom.

The end-to-end latency of a frame is the sum of its stage times:

$$L_{e2e} = t_{exposure} + t_{readout} + t_{transfer} + t_{queue} + t_{processing} + t_{publish}$$

| Policy | Behavior | Use when |
| --- | --- | --- |
| Drop oldest (latest wins) | Bounded queue; newest data always processed | Control and navigation perception where stale data is harmful |
| Drop newest | Keeps the backlog, rejects arrivals | Rarely preferable for perception |
| Block (backpressure) | Producer waits for the consumer | Offline processing and recording where completeness matters |
| Decimate | Process every $n$th frame | Heavy models that cannot keep up |

**Example**: a bounded latest-wins queue that counts drops:

```python
import threading
from collections import deque


class LatestQueue:
    def __init__(self, maxlen=2):
        self._q = deque(maxlen=maxlen)             # a full deque discards its oldest element on append
        self._cv = threading.Condition()
        self.dropped = 0

    def put(self, item):
        with self._cv:
            if len(self._q) == self._q.maxlen:
                self.dropped += 1
            self._q.append(item)
            self._cv.notify()

    def get(self, timeout=None):
        with self._cv:
            if not self._cv.wait_for(lambda: len(self._q) > 0, timeout):
                return None
            return self._q.popleft()
```

**Example**: a preallocated buffer pool that avoids per-frame allocation and signals exhaustion instead of blocking:

```python
import queue
import numpy as np


class BufferPool:
    def __init__(self, shape, dtype=np.uint8, count=8):
        self._free = queue.SimpleQueue()
        for _ in range(count):
            self._free.put(np.empty(shape, dtype))

    def acquire(self):
        try:
            return self._free.get_nowait()
        except queue.Empty:
            return None                            # pool exhausted: caller applies its drop policy

    def release(self, buf):
        self._free.put(buf)
```

### Measurement and Diagnostics

Metrics worth exporting for every high-rate stream: sustained rate, bytes per second, drops (by sequence-number gaps), reorderings, latency (capture to consumption), jitter, queue depth, and per-stage processing time.

**Inter-arrival jitter** follows the RTP-style running estimator (RFC 3550). With transit time $T_i = R_i - S_i$ (receive time minus send time) and $D = |T_i - T_{i-1}|$:

$$J_i = J_{i-1} + \frac{D - J_{i-1}}{16}$$

The estimator uses differences of transit times, so a constant offset between sender and receiver clocks cancels out, but clock drift between them does not.

```python
# stream_monitor.py
class StreamMonitor:
    """Tracks loss, reordering, and jitter from sequence numbers and send/receive timestamps."""

    def __init__(self):
        self.expected = None
        self.received = 0
        self.lost = 0
        self.reordered = 0
        self.jitter = 0.0
        self._prev_transit = None

    def update(self, seq, send_t, recv_t):
        self.received += 1
        if self.expected is None or seq == self.expected:
            self.expected = seq + 1
        elif seq > self.expected:
            self.lost += seq - self.expected       # gap: presume the missing packets are lost
            self.expected = seq + 1
        else:
            self.reordered += 1                    # late arrival of a packet previously counted lost
            self.lost = max(0, self.lost - 1)

        transit = recv_t - send_t
        if self._prev_transit is not None:
            d = abs(transit - self._prev_transit)
            self.jitter += (d - self.jitter) / 16.0
        self._prev_transit = transit
```

```python
# test_stream_monitor.py
from stream_monitor import StreamMonitor


def test_gap_then_late_arrival():
    m = StreamMonitor()
    for seq in (0, 1, 3):
        m.update(seq, send_t=seq * 0.01, recv_t=seq * 0.01 + 0.001)
    assert (m.received, m.lost, m.reordered) == (3, 1, 0)
    m.update(2, send_t=0.02, recv_t=0.035)
    assert (m.received, m.lost, m.reordered) == (4, 0, 1)


def test_constant_delay_gives_zero_jitter():
    m = StreamMonitor()
    for seq in range(50):
        m.update(seq, send_t=seq * 0.01, recv_t=seq * 0.01 + 0.002)
    assert m.jitter < 1e-9
```

**Command-line tools**

```bash
iperf3 -s                                          # on the receiver
iperf3 -c 192.168.10.20 -u -b 900M -l 1472 -t 30   # UDP throughput and loss test against the link
ip -s link show eth1                               # interface counters
ros2 topic hz /camera/image_raw                    # observed publish rate
ros2 topic bw /camera/image_raw                    # observed bandwidth
sudo tc qdisc add dev eth1 root netem loss 0.5% delay 2ms 1ms   # inject impairment (egress)
sudo tc qdisc del dev eth1 root                    # remove it
```

`netem` fault injection turns "what happens if the network misbehaves" from speculation into a repeatable test. Wireshark or `tcpdump` captures can reveal fragmentation, retransmission storms, and multicast flooding (GVSP dissectors exist for GigE Vision).

### Network Design for Multi-Sensor Robots

- **Dedicated segments**: place sensor traffic on its own NIC, switch, or VLAN, separate from control and Internet-facing traffic, to prevent interference and to contain unauthenticated sensor protocols.
- **Oversubscription**: sum the worst-case stream rates (see the budgeting section) and compare against each uplink with at least 20–30% headroom as a conservative engineering margin.
- **Multicast hygiene**: enable IGMP snooping on managed switches; otherwise multicast streams flood every port.
- **Static addressing and documentation**: many LiDARs and cameras ship with default IP addresses; plan subnets so devices do not collide.
- **Cabling and connectors**: use cable categories rated for the speed (for example, Cat6A for 10GbE), industrial M12 connectors on vibrating platforms, and shielding appropriate to motor-driver noise.
- **USB topology**: cameras attached to the same USB controller share its bandwidth; check `lsusb -t` and distribute devices across controllers or use PCIe USB cards.
- **PCIe budgeting**: the sum of NIC, frame grabber, GPU, and NVMe lane usage must fit the platform's lane and root-complex layout.
- **Thermal and power**: sustained 10GbE, encoders, and ISP workloads heat the host; throttling shows up as periodic rate drops, so log temperatures alongside rates.
- **Link aggregation** usually hashes per flow, so a single high-rate flow does not exceed one member link's speed.

### Reliability and Fault Handling

| Failure | Detection | Typical response |
| --- | --- | --- |
| Packet loss | Sequence-number gaps; incomplete frame trailer | Request resend if the protocol supports it; otherwise drop the frame |
| Reordering | Late sequence numbers; jitter buffer statistics | Reorder within a bounded window |
| Partial frame | Missing packets between leader and trailer | Discard rather than process corrupt pixels, unless a concealment strategy is validated |
| Stream stall | Watchdog timer on last-frame age | Raise a diagnostic, restart acquisition, and publish a "sensor stale" status |
| Link flap or device reset | Driver disconnect events | Reconnect with exponential backoff; resynchronize timestamps |
| Heartbeat loss | Camera drops the control channel | Keep heartbeats running; lengthen the heartbeat timeout during debugging |
| Payload corruption (custom protocols) | CRC mismatch | Drop and count |
| Clock jump | Sudden timestamp discontinuity | Reject out-of-range stamps; log offset changes |

Treat the freshness of sensor data as a first-class safety input: downstream controllers should be able to see "last valid frame age" and degrade gracefully when it grows.

### Software Engineering Practices

1. **Separate transport from processing.** Define a minimal source interface (`start`, `stop`, `read_latest`) with implementations for a GenICam camera, a GStreamer pipeline, a ROS 2 subscription, and a file replay. Algorithms depend on the interface, so they can run against recorded data in CI.
2. **Make QoS, MTU, buffer sizes, queue depths, and drop policies configuration, not constants**, and keep them in one reviewed place per robot.
3. **Preallocate and pool buffers** in hot paths; avoid per-frame allocation, logging of large objects, and unbounded containers.
4. **Pin threads and set priorities deliberately**: dedicate cores to capture and transport, and keep non-real-time work off them.
5. **Expose health**: frame rate, drops, latency percentiles, queue depth, and temperatures through a diagnostics channel (for example ROS 2 `diagnostic_updater`) so operators and supervisors can react.
6. **Test faults, not just the happy path**: inject loss and delay with `netem`, saturate links, unplug and replug sensors, run multi-hour soak tests, and replay recorded bags at original and accelerated rates.
7. **Version wire formats** for any custom protocol (magic number, version field, length, checksum) and keep decoders backward compatible.
8. **Treat sensor networks as an attack surface.** Many sensor protocols (GVCP, LiDAR UDP ports) are unauthenticated; isolate them physically or with VLANs. DDS-level security adds CPU and latency cost on high-rate topics, so measure it before enabling it on the heaviest streams.
9. **Document the clock domains and frames** used by every timestamp.

**Example**: pinning the capture thread and raising its priority on Linux (requires appropriate privileges; priorities must be chosen carefully to avoid starving the system):

```python
import os

os.sched_setaffinity(0, {2, 3})                               # run this process on cores 2 and 3
try:
    os.sched_setscheduler(0, os.SCHED_FIFO, os.sched_param(50))
except PermissionError:
    print("real-time priority not granted; continuing with default scheduling")
```

### Recording and Replay

Recording adds disk bandwidth to the budget: the aggregate sustained write rate must be below what the storage can absorb, including the effect of filesystem and compression overhead. Use fast NVMe storage and verify with a benchmark such as `fio`, and record in a separate process so recording stalls do not block perception.

```bash
ros2 bag record -o run_001 --storage mcap \
  --compression-mode file --compression-format zstd \
  --max-cache-size 1073741824 \
  /camera/image_raw/compressed /lidar/points /tf /tf_static
```

- The default storage plugin and available options vary by ROS 2 distribution.
- Compression reduces disk use at the cost of CPU; already-compressed image streams gain little.
- Record the streams in the form the algorithms consume, plus calibration and transform topics, so replay reproduces the real pipeline. Recording raw and compressed variants of the same stream wastes bandwidth.
- Replay should preserve original timestamps and honor simulated time so stamped data aligns correctly.

### Complete Example: UDP Stream Ingest with Loss, Jitter, and Backpressure Metrics

This script simulates a sensor sending numbered packets at 200 Hz with 2% random loss, a receiver measuring loss and jitter, and a slow consumer behind a latest-wins queue. It requires `stream_monitor.py` (from the Measurement section) and `latest_queue.py` (the `LatestQueue` class from the Queueing section) on the import path.

**Example**

```python
# stream_demo.py
import random
import socket
import struct
import threading
import time

from latest_queue import LatestQueue
from stream_monitor import StreamMonitor

HDR = struct.Struct("<Qd")            # sequence number, send time (seconds)
PORT = 5000


def sender(stop, rate_hz=200, payload=1400, drop_prob=0.02):
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    pad = bytes(payload)
    seq, period = 0, 1.0 / rate_hz
    next_t = time.perf_counter()
    while not stop.is_set():
        if random.random() >= drop_prob:                   # emulate loss by skipping the send
            s.sendto(HDR.pack(seq, time.time()) + pad, ("127.0.0.1", PORT))
        seq += 1
        next_t += period
        delay = next_t - time.perf_counter()
        if delay > 0:
            time.sleep(delay)


def receiver(stop, monitor, q):
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.setsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF, 4 * 1024 * 1024)
    s.bind(("127.0.0.1", PORT))
    s.settimeout(0.2)
    while not stop.is_set():
        try:
            data, _ = s.recvfrom(65535)
        except socket.timeout:
            continue
        recv_t = time.time()
        seq, send_t = HDR.unpack_from(data)
        monitor.update(seq, send_t, recv_t)
        q.put((seq, recv_t))


def consumer(stop, q, service_s, stats):
    while not stop.is_set():
        item = q.get(timeout=0.2)
        if item is None:
            continue
        time.sleep(service_s)                              # simulate slow processing
        stats["consumed"] += 1
        stats["max_age_ms"] = max(stats["max_age_ms"], (time.time() - item[1]) * 1000.0)


def main(duration_s=5.0):
    stop = threading.Event()
    monitor, q = StreamMonitor(), LatestQueue(maxlen=2)
    stats = {"consumed": 0, "max_age_ms": 0.0}
    threads = [
        threading.Thread(target=receiver, args=(stop, monitor, q)),
        threading.Thread(target=consumer, args=(stop, q, 0.008, stats)),   # about 125 Hz capacity
        threading.Thread(target=sender, args=(stop,)),
    ]
    for t in threads:
        t.start()
    time.sleep(duration_s)
    stop.set()
    for t in threads:
        t.join()

    print(f"received={monitor.received} lost={monitor.lost} reordered={monitor.reordered} "
          f"jitter_ms={monitor.jitter * 1000:.3f}")
    print(f"consumed={stats['consumed']} queue_dropped={q.dropped} max_age_ms={stats['max_age_ms']:.1f}")


if __name__ == "__main__":
    main()
```

**Output** (illustrative; exact numbers vary with scheduling, timer resolution, and random loss)

```text
received=981 lost=19 reordered=0 jitter_ms=0.062
consumed=612 queue_dropped=368 max_age_ms=17.4
```

**Conclusion**: the receiver observes the injected 2% packet loss through sequence gaps, and because the consumer's capacity (about 125 Hz) is lower than the arrival rate (about 196 Hz after loss), the bounded latest-wins queue discards the surplus and keeps the maximum data age small instead of letting latency grow without bound.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Budgeting only the average rate | Bursts overflow buffers | Budget peak rates plus headroom; test under load |
| Raw RGB where Bayer or YUV would do | 2–3× unnecessary bandwidth | Choose the leanest pixel format the algorithms accept |
| Jumbo MTU set on the host but not on every switch and device | Silent drops of large packets | Verify the end-to-end path MTU |
| Default socket buffers | Kernel receive drops under bursts | Raise `rmem_max` and the application's buffer; monitor `UdpRcvbufErrors` |
| Large UDP datagrams relying on IP fragmentation | One lost fragment loses the whole message | Use middleware fragmentation or chunking; tune reassembly limits |
| RELIABLE QoS on high-rate sensor topics | Publisher stalls, latency growth | Best-effort with shallow history |
| Best-effort publisher with reliable subscriber | No connection is made | Match QoS; check with `ros2 topic info -v` |
| Unbounded queues | Latency grows until memory is exhausted | Bounded queues with explicit drop policy |
| Several USB cameras on one controller | Dropped frames, timeouts | Distribute across controllers; inspect `lsusb -t` |
| Arrival-time stamps used for fusion | Misaligned sensors | Use device or PTP-disciplined capture time |
| Debugger breakpoints with GigE cameras | Heartbeat timeout disconnects the device | Extend or disable the heartbeat timeout while debugging |
| Python hot path with per-frame allocation | Latency spikes and CPU load | Preallocated pools; move heavy stages to C++ |
| Assuming loaned messages work with any type | Falls back to copying silently or fails | Check `can_loan_messages()`; use fixed-size types |
| Lossy compression without validation | Degraded detection and depth accuracy | Evaluate algorithms on decompressed data |
| Ignoring thermal throttling | Periodic rate dips | Log temperatures and frequencies with stream metrics |
| No fault-injection testing | Failures first appear in the field | `netem`, unplug tests, soak tests |

**Related Topics**

- Camera Drivers and GenICam Integration (GenTL producers, feature maps, trigger modes)
- Time Synchronization and Sensor Timestamping (PTP, hardware triggers, clock-domain management)
- Middleware Selection and Tuning (Fast DDS, Cyclone DDS, Zenoh, iceoryx configuration)
- Zero-Copy Messaging and Shared Memory IPC (loaned messages, memory pools, lock-free queues)
- Video Encoding and Streaming for Teleoperation (H.264/H.265, WebRTC, RTP, adaptive bitrate)
- LiDAR Driver Integration and Packet Handling (UDP packet decoding, scan assembly, motion compensation)
- Time-Sensitive Networking for Robotics (802.1AS, 802.1Qbv, traffic shaping)
- Real-Time Linux for Perception (PREEMPT_RT, CPU isolation, scheduling policies)
- Data Recording, Replay, and Dataset Management (rosbag2, MCAP, indexing, retention)
- Sensor Health Monitoring and Diagnostics (watchdogs, staleness detection, degradation handling)
- Edge-to-Cloud Sensor Data Offload (bandwidth-aware uploading, store-and-forward)
- Network Security for Sensor Networks (segmentation, authentication, SROS2 overhead)