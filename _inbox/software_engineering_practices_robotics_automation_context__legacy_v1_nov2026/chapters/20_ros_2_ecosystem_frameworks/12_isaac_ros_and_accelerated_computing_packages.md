## Isaac ROS and Accelerated Computing Packages


### Overview

Robotics workloads such as camera preprocessing, stereo depth, neural-network inference, SLAM, 3D reconstruction, and motion planning are dominated by large, regular, data-parallel computation. A CPU-only ROS 2 graph often cannot run these workloads at sensor rate on an embedded board. **NVIDIA Isaac ROS** is a collection of GPU-accelerated ROS 2 packages and AI models. Its packages run on NVIDIA CUDA and give ROS 2 developers accelerated libraries and models without leaving the open-source ROS 2 ecosystem. [github](https://nvidia-isaac-ros.github.io/v/release-5.0/getting_started/index.html)

Isaac ROS packages use standard ROS interfaces such as `sensor_msgs/Image` and `vision_msgs/Detection2DArray` on their public topics. Many are designed as drop-in replacements for familiar CPU-based ROS implementations. The value comes from three things: [github](https://nvidia-isaac-ros.github.io/v/release-5.0/faq/index.html)

1. **Accelerated algorithms.** GPU and dedicated-engine implementations of image processing, DNN inference, SLAM, mapping, and planning.
2. **Efficient data movement.** A way for accelerated nodes to hand large buffers to each other without copying them through host memory.
3. **A development environment.** A CLI, containers, simulation integration, benchmarking, and reference workflows.

Isaac ROS has recently changed in one fundamental way. Isaac ROS 5.0 moves to ROS Lyrical and Ubuntu 24.04, and is free and open source. It also rebuilds the accelerated data path on the `rosidl::Buffer` mechanism of ROS 2 Lyrical with a CUDA buffer backend, and removes the NITROS packages that earlier releases used for this purpose. Material written for Isaac ROS 3.x or 4.x, including many tutorials and forum posts, may reference NITROS types that no longer exist in 5.0. This reference covers both models so that you can read older code and migrate it. [unite](https://www.unite.ai/?p=472669)[github](https://nvidia-isaac-ros.github.io/v/release-5.0/releases/index.html)

**Key Points**

- Isaac ROS is a set of ROS 2 packages, not a separate middleware. Applications interact with it through topics, services, actions, parameters, and launch files.
- Accelerated nodes are most efficient when data stays in GPU memory between consecutive nodes. That is the problem NITROS solved in earlier releases and that `rosidl::Buffer` with the CUDA buffer backend solves in 5.0.
- All nodes in Isaac ROS 5.0 use the CUDA buffer backend. [nvidia](https://developer.nvidia.com/blog/?p=122571)
- Most application code needs no knowledge of buffer backends. Only custom CUDA code that touches device pointers or streams needs the backend API directly.
- Isaac ROS packages are organized by problem area: image processing, DNN inference, detection, segmentation, stereo depth, pose estimation, SLAM, mapping, manipulation, teleoperation, policy deployment, and cloud control.
- Pick the Isaac ROS release that matches your ROS 2 distribution, JetPack or CUDA version, and the age of your custom NITROS code before starting a project.

---

### Release Lineage and Version Selection

Isaac ROS releases frequently. The table below summarizes the sequence of recent releases, drawn from the project's release notes. Dates and contents are as published at the time of writing.

| Release | Date | Notable content |
| --- | --- | --- |
| 4.0 Update 1 | Dec 10, 2025 | Start of the 4.x line |
| 4.1 | Feb 2, 2026 | nvblox LiDAR motion compensation, cuVSLAM RGBD input, CUDA point-cloud support in NITROS |
| 4.2 | Feb 19, 2026 | Jetson Thor T4000 support |
| 4.3 | Mar 23, 2026 | Incremental updates |
| 4.4 | Apr 30, 2026 | Manipulation packages renamed to `isaac_ros_manipulation`, cuMotion backend updated, new `isaac_ros_teleop`, `isaac_ros_physical_ai`, and `isaac_ros_robots` repositories |
| 4.5 | Jul 6, 2026 | Reduced NITROS build and runtime complexity by sunsetting the GXF implementation, plus CUDA streaming support for NITROS messaging |
| 4.6 | Aug 2026 | Compatibility and integration updates; Jazzy-based |
| 5.0 | Autumn 2026 | Lyrical, `rosidl::Buffer` with CUDA backend, NITROS removed, Isaac ROS Buildfarm apt repository, new agent skills [github](https://nvidia-isaac-ros.github.io/v/release-4.5/releases/index.html)[github](https://nvidia-isaac-ros.github.io/v/release-4.5/releases/index.html) |

ROS 2 Lyrical Luth is a long-term-support release that arrived on May 23, 2026. It is scheduled to be supported through May 2031. [unite](https://www.unite.ai/?p=472669)[remio](https://www.remio.ai/post/nvidia-isaac-ros-5-0-opens-robot-development-while-tightening-the-cuda-link)

**Choosing a release**

| Situation | Recommendation |
| --- | --- |
| New project | Use 5.0 on Lyrical |
| Existing 4.x system on Jazzy with no custom NITROS code | Plan an upgrade; expected migration effort is mostly environment related |
| Existing system with custom NITROS nodes | Treat 5.0 as a source-level migration and budget for it (see the migration section) |
| Fleet pinned to JetPack 6 or Humble/Jazzy | Stay on the matching 3.x or 4.x line and pin the apt repository to that release |

---

### Architecture

The diagram below shows the Isaac ROS 5.0 stack from hardware up to the application.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="820" height="470" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Isaac ROS 5.0 Software Stack (svg_diagram)</title>
<rect width="820" height="470" fill="#ffffff" />
<text x="410" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Isaac ROS 5.0 Stack (svg_diagram)</text>
<rect x="20" y="40" width="580" height="50" rx="6" fill="#fef9c3" stroke="#ca8a04" />
<text x="310" y="62" text-anchor="middle" font-weight="bold" fill="#0f172a">Application layer</text>
<text x="310" y="79" text-anchor="middle" fill="#0f172a">Nav2 · MoveIt 2 · ros2_control · custom ROS 2 nodes</text>
<rect x="20" y="110" width="580" height="115" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="310" y="128" text-anchor="middle" font-weight="bold" fill="#0f172a">Isaac ROS packages</text>
<rect x="30" y="138" width="130" height="78" rx="5" fill="#ffffff" stroke="#16a34a" />
<text x="95" y="156" text-anchor="middle" font-weight="bold" fill="#0f172a">Perception</text>
<text x="95" y="172" text-anchor="middle" fill="#0f172a">image pipeline</text>
<text x="95" y="187" text-anchor="middle" fill="#0f172a">DNN inference</text>
<text x="95" y="202" text-anchor="middle" fill="#0f172a">detection · depth</text>
<rect x="175" y="138" width="130" height="78" rx="5" fill="#ffffff" stroke="#16a34a" />
<text x="240" y="156" text-anchor="middle" font-weight="bold" fill="#0f172a">Localization</text>
<text x="240" y="172" text-anchor="middle" fill="#0f172a">cuVSLAM</text>
<text x="240" y="187" text-anchor="middle" fill="#0f172a">nvblox · cuVGL</text>
<text x="240" y="202" text-anchor="middle" fill="#0f172a">occupancy grid</text>
<rect x="320" y="138" width="130" height="78" rx="5" fill="#ffffff" stroke="#16a34a" />
<text x="385" y="156" text-anchor="middle" font-weight="bold" fill="#0f172a">Manipulation</text>
<text x="385" y="172" text-anchor="middle" fill="#0f172a">cuMotion</text>
<text x="385" y="187" text-anchor="middle" fill="#0f172a">MoveIt plugin</text>
<text x="385" y="202" text-anchor="middle" fill="#0f172a">pose estimation</text>
<rect x="465" y="138" width="130" height="78" rx="5" fill="#ffffff" stroke="#16a34a" />
<text x="530" y="156" text-anchor="middle" font-weight="bold" fill="#0f172a">Deploy and ops</text>
<text x="530" y="172" text-anchor="middle" fill="#0f172a">policy deploy</text>
<text x="530" y="187" text-anchor="middle" fill="#0f172a">teleop · cloud ctrl</text>
<text x="530" y="202" text-anchor="middle" fill="#0f172a">benchmark</text>
<rect x="20" y="245" width="580" height="55" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="310" y="266" text-anchor="middle" font-weight="bold" fill="#0f172a">ROS 2 Lyrical transport</text>
<text x="310" y="283" text-anchor="middle" fill="#0f172a">rosidl::Buffer fields + CUDA buffer backend (zero-copy GPU memory, CPU fallback)</text>
<rect x="20" y="320" width="580" height="55" rx="6" fill="#ede9fe" stroke="#7c3aed" />
<text x="310" y="341" text-anchor="middle" font-weight="bold" fill="#0f172a">NVIDIA libraries</text>
<text x="310" y="358" text-anchor="middle" fill="#0f172a">CUDA · TensorRT · Triton · domain libraries (SLAM, mapping, motion planning)</text>
<rect x="20" y="395" width="580" height="55" rx="6" fill="#fee2e2" stroke="#dc2626" />
<text x="310" y="416" text-anchor="middle" font-weight="bold" fill="#0f172a">Compute platforms</text>
<text x="310" y="433" text-anchor="middle" fill="#0f172a">Jetson Thor / Orin · x86_64 + NVIDIA GPU · DGX Spark</text>
<line x1="310" y1="90" x2="310" y2="110" stroke="#334155" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="310" y1="225" x2="310" y2="245" stroke="#334155" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="310" y1="300" x2="310" y2="320" stroke="#334155" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="310" y1="375" x2="310" y2="395" stroke="#334155" stroke-width="1.5" marker-end="url(#a1)" />
<rect x="620" y="110" width="180" height="265" rx="6" fill="#f1f5f9" stroke="#64748b" />
<text x="710" y="130" text-anchor="middle" font-weight="bold" fill="#0f172a">Developer tooling</text>
<text x="710" y="160" text-anchor="middle" fill="#0f172a">Isaac ROS CLI</text>
<text x="710" y="185" text-anchor="middle" fill="#0f172a">Docker / venv / bare metal</text>
<text x="710" y="210" text-anchor="middle" fill="#0f172a">Isaac ROS apt + Buildfarm</text>
<text x="710" y="235" text-anchor="middle" fill="#0f172a">Isaac Sim (SIL / HIL)</text>
<text x="710" y="260" text-anchor="middle" fill="#0f172a">Foxglove · RViz2</text>
<text x="710" y="285" text-anchor="middle" fill="#0f172a">isaac_ros_benchmark</text>
<text x="710" y="310" text-anchor="middle" fill="#0f172a">jetson_stats</text>
<text x="710" y="335" text-anchor="middle" fill="#0f172a">Agent skills</text>
</svg>

A typical accelerated perception graph keeps data on the GPU through the middle of the pipeline and returns to CPU-side ROS messages only at the edges:

```mermaid
flowchart LR
    CAM[Camera driver] --> RECT[Rectify]
    RECT --> RESIZE[Resize]
    RESIZE --> ENC[DNN image encoder]
    ENC --> TRT[TensorRT node]
    TRT --> DEC[Detection decoder]
    DEC --> OUT[Detection2DArray consumer on CPU]
    subgraph GPU[GPU memory domain: large buffers stay on device]
        RECT
        RESIZE
        ENC
        TRT
    end
```

---

### Platforms and Requirements

Isaac ROS tests and supports only the combinations listed in its supported-platform table: Jetson Thor (T5000 and T4000) and Jetson Orin with JetPack 7.2 and a 128 GB or larger NVMe SSD; x86_64 systems with an Ampere-or-newer NVIDIA GPU, 8 GB of RAM or more, Ubuntu 24.04, CUDA 13.2 or later and driver 595 or later; and DGX Spark with DGX OS 7.2.3. All Isaac ROS packages are designed and tested for ROS 2 Lyrical. [github](https://nvidia-isaac-ros.github.io/v/release-5.0/getting_started/index.html)[github](https://nvidia-isaac-ros.github.io/v/release-5.0/getting_started/index.html)

The release also pins several third-party components. The documented tested versions include CUDA 13.2 on Jetson and x86 (13.0 on DGX Spark), OpenCV 4.6.0, and TensorRT 10.16. Mixing different versions of these on a host is a common source of build and runtime failures, which is why containerized environments are the recommended default. [github](https://nvidia-isaac-ros.github.io/v/release-5.0/getting_started/index.html)

---

### Installation and Development Environment

#### Environment Isolation Modes

| Mode | Where packages install | Isolation | Use when |
| --- | --- | --- | --- |
| **Docker** (recommended) | Inside the container | High | Most development and many deployments |
| Virtual environment | Host `apt`; Python packages in an isolated environment | Medium | You need host-level integration but want Python isolation |
| Bare metal | Host `apt` and system Python | None | Advanced users who accept the risk of conflicting with the host |

Docker is the recommended option for most users because it gives the highest isolation from the host system. [github](https://nvidia-isaac-ros.github.io/v/release-5.0/getting_started/index.html)

#### Setup Sequence

The steps below summarize the documented flow for an x86_64 Ubuntu 24.04 host. Jetson and DGX Spark use different repository suffixes and prerequisite steps (see the official getting-started guide for your platform).

```bash
# 1. Verify the driver and GPU (x86)
nvidia-smi

# 2. Create a workspace and remember its location
mkdir -p ~/workspaces/isaac_ros-dev/src
echo 'export ISAAC_ROS_WS="${ISAAC_ROS_WS:-${HOME}/workspaces/isaac_ros-dev/}"' >> ~/.bashrc
source ~/.bashrc

# 3. Add the Isaac ROS apt repository (pin to a minor release)
k="/usr/share/keyrings/nvidia-isaac-ros.gpg"
curl -fsSL https://isaac.download.nvidia.com/isaac-ros/repos.key | sudo gpg --dearmor \
| sudo tee -a $k > /dev/null
f="/etc/apt/sources.list.d/nvidia-isaac-ros.list"
sudo touch $f
s="deb [signed-by=$k] https://isaac.download.nvidia.com/isaac-ros/release-5.0 noble main"
grep -qxF "$s" $f || echo "$s" | sudo tee -a $f
sudo apt-get update

# 4. Install the CLI and initialize the Docker mode
sudo apt-get install isaac-ros-cli
sudo isaac-ros init docker
```

Repository suffixes differ by platform. Use `noble` for x86, `noble-jetpack` for Jetson, and `noble-fastos` for DGX Spark. To receive newer minor releases automatically, use the `release-5` path instead of `release-5.0`.

Then enter the development environment and install packages for the area you are working on. The apt package naming follows the standard ROS pattern (`ros-<distro>-<package-with-dashes>`). Confirm exact names for your release with `apt-cache search isaac-ros`.

```bash
# Enter the CLI-managed environment (subcommand names may vary; check the CLI help)
isaac-ros activate

# Inside the environment: install a package, then run its quickstart
sudo apt-get update
sudo apt-get install -y ros-lyrical-isaac-ros-image-proc
```

Isaac ROS quickstarts, tutorials, and examples assume the CLI-managed environment as a prerequisite. [github](https://nvidia-isaac-ros.github.io/v/release-5.0/getting_started/index.html)

#### Platform Tuning for Jetson

Before measuring performance on Jetson, set the power mode and clocks to their maximums as documented for your module. For Thor and Orin, this means selecting the `MAXN` mode and locking clocks. Results taken at default power modes can be a fraction of achievable throughput. Also consider NVMe storage and a PREEMPT_RT kernel for deterministic control loops, both covered in the platform setup guides.

---

### Zero-Copy Transport: From NITROS to `rosidl::Buffer`

#### Why Transport Matters

A standard ROS 2 publisher serializes a message into host memory, and a subscriber deserializes it. If a GPU node produces an image, a CPU-based transport forces a device-to-host copy on the publisher side and a host-to-device copy on the subscriber side, for every hop. For a pipeline of $h$ hops where each hop crosses the CPU boundary, the extra memory traffic is approximately:

$$T = 2 \cdot S \cdot f \cdot h$$

where $S$ is the payload size in bytes, $f$ is the message rate, and $h$ is the number of hops. For a 1920×1080 RGB8 frame ($S = 6{,}220{,}800$ bytes) at 30 Hz through 5 hops:

$$T = 2 \cdot 6{,}220{,}800 \cdot 30 \cdot 5 = 1{,}866{,}240{,}000 \text{ bytes/s} \approx 1.87 \text{ GB/s}$$

This traffic competes with the accelerator and the CPU for memory bandwidth, and it adds latency at each hop. The formula is a first-order estimate that ignores serialization overhead and any middleware-specific optimizations. Real systems also differ in how much of this cost is a true copy on unified-memory platforms such as Jetson.

#### NITROS (Isaac ROS 4.x and Earlier)

NITROS (NVIDIA Isaac Transport for ROS) was NVIDIA's implementation of type adaptation and negotiation in ROS 2. Nodes exchanged hardware-friendly representations of messages (for example, GPU-resident images) when both endpoints supported them, and fell back to standard messages otherwise. It depended on NVIDIA's GXF framework in its internals. Release 4.5 sunsetted the GXF implementation to reduce build and runtime complexity. [github](https://github.com/NVIDIA-ISAAC-ROS/isaac_ros_nitros)[github](https://nvidia-isaac-ros.github.io/v/release-4.5/releases/index.html)

#### `rosidl::Buffer` (Isaac ROS 5.0 and Later)

ROS 2 Lyrical adds **`rosidl::Buffer`** as a native feature. A message field such as `uint8[] data` stays unchanged in the `.msg` file, but its generated C++ type becomes `rosidl::Buffer<uint8_t>` instead of `std::vector<uint8_t>`. By default the buffer uses CPU storage and behaves like the vector that existing code expects. A **buffer backend** is a plugin that supplies storage in a different memory domain, such as GPU memory. The middleware can then transport a small descriptor between compatible endpoints and reconstruct access to the original storage on the subscriber side. [github](https://nvidia-isaac-ros.github.io/concepts/rosidl_buffer/index.html)[github](https://nvidia-isaac-ros.github.io/concepts/rosidl_buffer/index.html)

NVIDIA contributed the CUDA buffer backend, which implements `rosidl::Buffer<uint8_t>` storage using CUDA Virtual Memory Management. It provides zero-copy transport when endpoints are on the same host, use the same GPU and user, and support the required VMM features; for other connections it falls back to CPU transport. Applications must therefore be correct on both paths, even if production is expected to use the accelerated one. [nvidia](https://developer.nvidia.com/blog/?p=122571)[github](https://nvidia-isaac-ros.github.io/v/release-5.0/concepts/rosidl_buffer/cuda_buffer_backend.html)

```mermaid
sequenceDiagram
    participant Pub as Publisher Node
    participant BE as CUDA Buffer Backend
    participant MW as ROS Middleware
    participant Sub as Subscriber Node
    Pub->>BE: allocate_buffer (CUDA-backed Buffer)
    Pub->>BE: from_output_buffer (write handle on a CUDA stream)
    Pub->>Pub: launch kernel that writes device memory
    Pub->>MW: publish ordinary ROS message with Buffer field
    MW->>MW: same host, same GPU, same user, VMM supported?
    alt zero-copy path
        MW->>Sub: small descriptor
        Sub->>BE: from_input_buffer (waits for publisher write event)
    else fallback path
        MW->>Sub: bytes over CPU transport
    end
    Sub->>Sub: launch kernel on read-only device pointer
```

#### Comparison

| Aspect | NITROS (≤ 4.x) | `rosidl::Buffer` + CUDA backend (5.0) |
| --- | --- | --- |
| ROS distribution | Humble, Jazzy | Lyrical |
| Where the abstraction lives | Isaac ROS-specific packages | Native ROS 2 feature with backend plugins; removes the need for an Isaac ROS-specific transport API |
| Message types | NITROS-specific types negotiated alongside standard ones | Standard ROS messages with `Buffer` fields |
| Negotiation | NITROS type negotiation | Buffer-backend selection and fallback in the middleware, which is a different abstraction rather than a direct API equivalent |
| Custom node integration | `isaac_ros_managed_nitros`, CUDA with NITROS, PyNITROS | Conversion packages, or direct CUDA backend handles for advanced code |
| Other accelerators | Not a design goal | Other backends can be written for different accelerators or ML libraries [github](https://nvidia-isaac-ros.github.io/concepts/rosidl_buffer/nitros_migration.html)[github](https://nvidia-isaac-ros.github.io/concepts/rosidl_buffer/nitros_migration.html) |

Isaac ROS 5.0 removes the NITROS packages, including `isaac_ros_nitros`, `isaac_ros_managed_nitros`, `isaac_ros_pynitros`, and the NITROS type packages. Code that calls NITROS APIs or types directly requires a source-level migration. `isaac_ros_nitros_bridge_ros2` is retained but deprecated. [github](https://nvidia-isaac-ros.github.io/v/release-5.0/releases/index.html)

#### Backend Operations

The CUDA backend exposes four main operations, according to the Isaac ROS documentation:

| Operation | Purpose |
| --- | --- |
| `allocate_buffer` | Allocates a `rosidl::Buffer<uint8_t>` backed by CUDA memory |
| `from_output_buffer` | Acquires exclusive write access and returns a write handle that records completion on a CUDA stream |
| `from_input_buffer` | Returns a read handle for a received buffer; waits for the publisher's write event before exposing a read-only device pointer |
| `to_buffer` | Copies bytes from a host or device pointer into an already allocated output buffer |

The handles are part of the synchronization and lifetime contract, not just pointer wrappers. Direct users must keep each handle alive until work on its stream is recorded, avoid retaining raw pointers beyond the handle or message lifetime, treat subscriber pointers as read-only, and handle fallback buffers that are not CUDA-backed.

The sketch below illustrates the usage pattern for a custom CUDA node. It is **illustrative pseudocode** based on the documented operations. Namespaces, template parameters, and signatures must be taken from the upstream `rosidl_buffer_backends` headers for your release.

```cpp
// ILLUSTRATIVE SKETCH ONLY: not compilable as written.
void on_image(const sensor_msgs::msg::Image & in)
{
  // 1. Obtain a read handle for the received buffer (may be a fallback CPU buffer).
  auto read = cuda_backend::from_input_buffer(in.data);      // waits on publisher's write event
  const uint8_t * d_in = read.device_ptr();                  // read-only pointer

  // 2. Allocate an output message field and acquire a write handle.
  sensor_msgs::msg::Image out;
  out.header = in.header;
  out.height = in.height; out.width = in.width;
  out.encoding = "mono8"; out.step = in.width;
  out.data = cuda_backend::allocate_buffer(in.width * in.height);
  auto write = cuda_backend::from_output_buffer(out.data);   // exclusive write access
  uint8_t * d_out = write.device_ptr();

  // 3. Launch work on the stream associated with the handle.
  launch_rgb_to_gray_kernel(d_in, d_out, in.width, in.height, write.stream());

  // 4. Publish an ordinary ROS message; handles go out of scope after the work is recorded.
  pub_->publish(std::move(out));
}
```

#### Migration Guide

Isaac ROS recommends choosing a migration interface: use standard ROS messages with `rosidl::Buffer` fields and separate domain conversion APIs where possible, and use the CUDA buffer backend directly only when custom CUDA code must access device pointers or explicitly control streams, synchronization, allocation, and lifetime. [github](https://nvidia-isaac-ros.github.io/concepts/rosidl_buffer/nitros_migration.html)

```mermaid
flowchart TD
    A[Does the node use NITROS APIs or types?] -->|No| B[Use standard ROS messages; no transport change needed]
    A -->|Yes| C{Does custom CUDA code touch device pointers or streams?}
    C -->|No| D[Use conversion packages with standard messages]
    C -->|Yes| E[Use CUDA buffer backend read and write handles]
    D --> F[Validate semantics, mutability, ownership, buffer lifetime]
    E --> F
    F --> G[Test both zero-copy and CPU-fallback paths]
```

The Isaac ROS CLI includes an early-access `migrate-node-to-rosidl-buffer` skill intended to help an AI coding agent move a CUDA/NITROS node to the buffer interface. Treat agent-generated changes like any other contribution: review ownership and stream synchronization carefully, because those are the failure modes that tests rarely catch on the first run. [aicybr](https://aicybr.com/blog/nvidia-isaac-ros-5-agentic-robotics-ros-lyrical)

---

### Package Catalog

Isaac ROS packages are grouped into repositories by problem area. The table lists the major groups in the 5.0 documentation. Package availability varies by release.

| Area | Repository / packages | Purpose |
| --- | --- | --- |
| Image processing | `isaac_ros_image_pipeline` (`isaac_ros_image_proc`, `isaac_ros_stereo_image_proc`, `isaac_ros_depth_image_proc`) | GPU and hardware-engine-accelerated cropping, resizing, rectification, color conversion, and stereo disparity and point cloud generation, replacing the CPU `image_pipeline` metapackage |
| Fiducials | `isaac_ros_apriltag` | AprilTag detection |
| DNN inference | `isaac_ros_dnn_inference` (`isaac_ros_tensor_rt`, `isaac_ros_triton`, `isaac_ros_dnn_image_encoder`, `isaac_ros_tensor_proc`) | TensorRT and Triton are two separate ROS nodes for DNN inference |
| Object detection | `isaac_ros_detectnet`, `isaac_ros_rtdetr`, `isaac_ros_yolov8`, `isaac_ros_grounding_dino` | 2D detection from closed-set and open-vocabulary models |
| Segmentation | `isaac_ros_segformer`, `isaac_ros_unet`, `isaac_ros_segment_anything`, `isaac_ros_segment_anything2` | Semantic and promptable segmentation |
| Stereo depth | `isaac_ros_ess`, `isaac_ros_foundationstereo`, SGM in the image pipeline | Classical and DNN stereo disparity |
| Pose estimation | `isaac_ros_foundationpose`, `isaac_ros_dope`, `isaac_ros_centerpose` | 6-DoF object pose |
| Visual SLAM | `isaac_ros_cuvslam`, `isaac_ros_visual_slam_interfaces` | GPU-accelerated visual(-inertial) odometry and SLAM |
| Mapping and localization | `isaac_ros_mapping_and_localization` (visual mapping, visual global localization, occupancy grid localizer, point cloud utilities) | Map building and relocalization |
| Scene reconstruction | `isaac_ros_nvblox` | Processes depth and pose to reconstruct a 3D scene in real time and outputs a 2D costmap for Nav2 |
| Manipulation | `isaac_ros_cumotion` (plus MoveIt plugin), `isaac_ros_manipulation` | GPU-accelerated motion planning and manipulation workflows |
| Policy deployment | `isaac_ros_deploy` | Deploys neural-network policies (for example from reinforcement learning in Isaac Lab or exported VLA policies) as LEAPP bundles, running ONNX inference through Triton and mapping policy terms onto ROS topics or `ros2_control` interfaces, with an optional safety controller |
| Teleoperation | `isaac_ros_teleop` | XR-headset teleoperation |
| Cloud control | `isaac_ros_cloud_control` (mission client, VDA5050 action handler, humanoid task server, scene recorder) | Fleet and mission integration |
| Compression | `isaac_ros_compression` (H.264 encoder and decoder) | Hardware video encode and decode |
| Cameras | `isaac_ros_sipl_camera` | ROS 2 driver nodes for NVIDIA SIPL cameras that publish images to the GPU with zero-copy `rosidl::Buffer`-backed messages |
| System tooling | `isaac_ros_jetson_stats`, `isaac_ros_benchmark`, `isaac_ros_common`, `isaac_ros_data_tools` | Telemetry, benchmarking, shared infrastructure, data tools |
| Robots | `isaac_ros_robots` | Robot support packages (for example a Franka FR3 `ros2_control` integration) [isaac ros image pipeline +4](https://github.com/NVIDIA-ISAAC-ROS/isaac_ros_image_pipeline) |

---

### Building an Accelerated Image and Inference Graph

#### Composable Nodes in a Single Container

Accelerated nodes are normally launched as **composable nodes** in one multi-threaded container. A composable node is a ROS 2 component loaded into a shared process; this lets nodes exchange messages in-process and avoids the overhead of inter-process transport. The example below follows the pattern used by Isaac ROS launch files: rectify, resize, encode to a tensor, and run TensorRT.

Plugin names, package names, parameter names, and topic names follow the pattern of recent releases and can change between versions. Verify them against the package API documentation and with `ros2 component types | grep isaac` before use.

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode


def generate_launch_description():
    rectify = ComposableNode(
        name="rectify",
        package="isaac_ros_image_proc",
        plugin="nvidia::isaac_ros::image_proc::RectifyNode",
        parameters=[{"output_width": 1920, "output_height": 1080}],
        remappings=[
            ("image_raw", "/camera/image_raw"),
            ("camera_info", "/camera/camera_info"),
            ("image_rect", "/camera/image_rect"),
            ("camera_info_rect", "/camera/camera_info_rect"),
        ],
    )

    resize = ComposableNode(
        name="resize",
        package="isaac_ros_image_proc",
        plugin="nvidia::isaac_ros::image_proc::ResizeNode",
        parameters=[{"output_width": 640, "output_height": 640}],
        remappings=[
            ("image", "/camera/image_rect"),
            ("camera_info", "/camera/camera_info_rect"),
            ("resize/image", "/perception/image_640"),
            ("resize/camera_info", "/perception/camera_info_640"),
        ],
    )

    encoder = ComposableNode(
        name="dnn_image_encoder",
        package="isaac_ros_dnn_image_encoder",
        plugin="nvidia::isaac_ros::dnn_inference::DnnImageEncoderNode",
        parameters=[{
            "input_image_width": 640,
            "input_image_height": 640,
            "network_image_width": 640,
            "network_image_height": 640,
            "image_mean": [0.0, 0.0, 0.0],
            "image_stddev": [1.0, 1.0, 1.0],
        }],
        remappings=[("image", "/perception/image_640"),
                    ("encoded_tensor", "tensor_pub")],
    )

    tensor_rt = ComposableNode(
        name="tensor_rt",
        package="isaac_ros_tensor_rt",
        plugin="nvidia::isaac_ros::dnn_inference::TensorRTNode",
        parameters=[{
            "model_file_path": "/workspaces/isaac_ros-dev/models/detector.onnx",
            "engine_file_path": "/workspaces/isaac_ros-dev/models/detector.plan",
            "input_tensor_names": ["input_tensor"],
            "input_binding_names": ["images"],
            "output_tensor_names": ["output_tensor"],
            "output_binding_names": ["output0"],
            "force_engine_update": False,
        }],
    )

    container = ComposableNodeContainer(
        name="perception_container",
        namespace="",
        package="rclcpp_components",
        executable="component_container_mt",
        composable_node_descriptions=[rectify, resize, encoder, tensor_rt],
        output="screen",
    )

    return LaunchDescription([container])
```

A model-specific decoder node (for example for RT-DETR or DetectNet) then converts the output tensors into `vision_msgs/Detection2DArray`. The decoder, its parameters, and the exact tensor names depend on the model. Follow the package's quickstart for the model you deploy.

#### Preparing Models

Isaac ROS does not train models; it deploys them. The common route is:

1. Obtain or train a model and export it to **ONNX**.
2. Build a **TensorRT engine** (`.plan`) for the exact GPU, TensorRT version, and precision you will deploy.
3. Point the TensorRT node at the ONNX file and engine path. If the engine does not exist, the node can build it on the first run, which can take minutes.

```bash
# Build an FP16 engine ahead of time (run on the target hardware)
trtexec --onnx=detector.onnx --saveEngine=detector.plan --fp16
```

TensorRT engines are tied to the GPU architecture and TensorRT version that built them. Rebuild them whenever either changes. Stale engine caches have caused failures in past releases (for example on Thor), so include the engine rebuild in your deployment procedure.

For lower precision, INT8 quantization maps floating-point values to integers using a scale $s$ and zero point $z$:

$$q = \text{clip}\left(\text{round}\left(\frac{x}{s}\right) + z,\; q_{min},\; q_{max}\right)$$

Calibration data determines $s$ and $z$. INT8 can raise throughput substantially but can reduce accuracy, so validate on your own data. [Unverified: speedups and accuracy changes depend on the model and platform.]

#### Consuming Detections

Downstream application code receives ordinary ROS messages. This node gates behavior on a detection class and demonstrates that no Isaac-specific API is required on the consumer side:

```python
import rclpy
from rclpy.node import Node
from vision_msgs.msg import Detection2DArray


class DetectionGate(Node):
    def __init__(self):
        super().__init__("detection_gate")
        self.declare_parameter("target_class", "person")
        self.declare_parameter("min_score", 0.6)
        self.create_subscription(
            Detection2DArray, "/detections_output", self.on_detections, 10)

    def on_detections(self, msg: Detection2DArray) -> None:
        target = self.get_parameter("target_class").value
        min_score = self.get_parameter("min_score").value
        for det in msg.detections:
            for res in det.results:
                if res.hypothesis.class_id == target and res.hypothesis.score >= min_score:
                    self.get_logger().warn(
                        f"{target} detected at ({det.bbox.center.position.x:.0f}, "
                        f"{det.bbox.center.position.y:.0f}), score {res.hypothesis.score:.2f}")
                    return


def main():
    rclpy.init()
    rclpy.spin(DetectionGate())


if __name__ == "__main__":
    main()
```

Field names in `vision_msgs` have changed across versions (for example, where the hypothesis and pose fields live). Check the installed message definition with `ros2 interface show vision_msgs/msg/Detection2D`.

---

### Localization, Mapping, and Navigation

#### cuVSLAM

`isaac_ros_cuvslam` is a GPU-accelerated visual SLAM package. It consumes synchronized camera images with calibration (stereo, multi-camera, or RGB-D depending on release) and optionally IMU data. It publishes odometry, poses, and a trajectory, and it contributes a transform to the TF tree. Release notes show RGB-D input support added in 4.1 and multi-camera tutorials with RealSense cameras. Topic names and parameters are version dependent. Always run the package's validation tutorial for your camera and confirm that frame IDs, extrinsics, and time synchronization are correct before trusting the pose output.

#### nvblox

`isaac_ros_nvblox` reconstructs a local 3D scene from depth and pose in real time and outputs a 2D costmap that Nav2 uses during planning as a vision-based obstacle-avoidance input. This replaces or supplements LiDAR-based costmaps when the robot has depth cameras. The `nvblox_nav2` package provides the Nav2 integration. Release 4.1 added dynamics support and motion compensation for LiDAR input. [github](https://nvidia-isaac-ros.github.io/v/release-4.6/repositories_and_packages/isaac_ros_nvblox/index.html)

#### Reference Architecture for a Mobile Robot

```mermaid
flowchart LR
    CAMS[Stereo or RGB-D cameras] --> IMG[Image pipeline: rectify, resize]
    IMG --> VSLAM[cuVSLAM]
    IMG --> DEPTH[Stereo depth: ESS or FoundationStereo]
    VSLAM -->|odom to base TF and pose| NVB[nvblox]
    DEPTH --> NVB
    NVB -->|2D costmap| NAV2[Nav2]
    IMG --> DET[Detection and segmentation]
    DET -->|semantic labels| NVB
    VSLAM --> NAV2
    NAV2 --> CTRL[Base controller cmd_vel]
```

The relocalization components in the mapping repository (visual mapping and visual global localization) let a robot load a prebuilt map and recover its pose after a restart. The occupancy-grid localizer supports LiDAR-based localization against a 2D map.

---

### Manipulation, Policies, and Teleoperation

- **cuMotion.** The `isaac_ros_cumotion` package's planner backend was updated to use cuMotion as part of the manipulation refactor in release 4.4. It integrates with MoveIt 2 through a plugin so that existing MoveIt-based applications can use a GPU-accelerated planner. Robot kinematics and collision spheres are described in an extended robot description format (XRDF) alongside the URDF. [github](https://nvidia-isaac-ros.github.io/v/release-4.5/releases/index.html)
- **Isaac ROS Deploy.** This repository bridges a Python training stack and a robot control system: it loads policy bundles, runs inference through Triton, maps policy inputs and outputs to ROS topics or `ros2_control` interfaces, and can gate outputs through a safety controller. Treat the safety controller as mandatory for hardware: learned policies can output unsafe commands under distribution shift. [github](https://nvidia-isaac-ros.github.io/v/release-5.0/repositories_and_packages/isaac_ros_deploy/index.html)
- **Teleop.** `isaac_ros_teleop` supports XR-headset teleoperation, commonly used to collect demonstration data for learning-based manipulation.
- **Cloud control.** Mission client and VDA5050 action-handler packages connect robots to fleet management and mission-dispatch systems.

---

### Simulation, Testing, and Benchmarking

#### Isaac Sim

Isaac Sim, NVIDIA's simulation platform, supplies synthetic sensor data and a ROS 2 bridge. Isaac ROS distinguishes software-in-the-loop (software under test is not on the target hardware, for example Isaac ROS on x86 before deployment) from hardware-in-the-loop (software runs on the target device), and in both cases Isaac Sim runs on an x86_64 machine supplying sensor data and world information. Tutorials were last validated with Isaac Sim 6.0, which is recommended, and are also reported compatible with 5.0 and 5.1. Environment setup between Isaac Sim's bundled ROS libraries and a system-level ROS installation is a frequent source of confusion. Follow the documented environment-variable steps and use a separate terminal for Isaac Sim when mixing ROS distributions. [github](https://nvidia-isaac-ros.github.io/v/release-5.0/getting_started/index.html)

#### Benchmarking

Measure before optimizing. A minimal benchmark loop is:

1. Record representative sensor data to a bag (MCAP or SQLite) and replay it in a loop.
2. Run the graph under test with the target power mode and clocks fixed.
3. Measure throughput and latency at the graph output.
4. Monitor GPU, CPU, memory, and engine utilization.

```bash
# Replay data in a loop
ros2 bag play run_001 --loop

# Throughput and (header-stamp-based) delay at the output
ros2 topic hz /detections_output
ros2 topic delay /detections_output

# Jetson utilization
sudo tegrastats
```

The `isaac_ros_benchmark` package automates graph benchmarking, and `isaac_ros_jetson_stats` publishes Jetson telemetry as ROS topics and services.

For a pipeline of stages with per-stage latencies $t_i$, the end-to-end latency and the maximum sustainable rate are:

$$L = \sum_{i} t_i \qquad f_{max} = \frac{1}{\max_i t_i}$$

where the maximum-rate formula applies when stages are pipelined. The slowest stage sets the throughput, and the sum of all stages (plus queueing) sets latency. Optimize the slowest stage first.

---

### Performance Engineering

| Technique | Effect | Notes |
| --- | --- | --- |
| Fix power mode and clocks | Removes DVFS variability | Set `MAXN` and locked clocks on Jetson before benchmarking |
| Compose nodes in one container | Avoids inter-process transport | Use `component_container_mt` for parallel callbacks |
| Keep data on GPU between nodes | Removes copies | Requires compatible endpoints; check fallback behavior |
| Pre-build TensorRT engines | Avoids first-run delay | Rebuild after changing GPU, TensorRT, or precision |
| Use FP16 or INT8 | Raises inference throughput | Validate accuracy on your data |
| Size inputs to the network | Reduces preprocessing and bandwidth | Resize once, near the camera |
| Use hardware video encode and decode | Reduces CPU load for remote links | See the compression package |
| Partition the GPU | Isolates workloads | The documentation includes MPS GPU partitioning guidance |
| Use sensor QoS | Avoids backpressure on best-effort streams | Sensor topics are commonly best-effort; static data uses transient-local durability |
| Time-synchronize inputs | Prevents SLAM drift and mismatched stereo pairs | Use hardware sync where available |

The CUDA backend's zero-copy path requires endpoints on the same host, GPU, and user. [Inference: in containerized deployments, nodes in different containers may need compatible shared-memory and user settings to qualify for the accelerated path; confirm with the upstream backend documentation.] Verify that the accelerated path is actually active by measuring copy traffic and latency, because a silent fallback produces correct but slower behavior. [github](https://nvidia-isaac-ros.github.io/v/release-5.0/concepts/rosidl_buffer/cuda_buffer_backend.html)

---

### Visualization and Observability

Debug accelerated graphs with standard ROS tools. RViz2 shows TF, point clouds, and costmaps on a machine with ROS. Foxglove, a visualization platform that connects to a robot through a WebSocket bridge (`foxglove_bridge`) and can open recorded MCAP files, is used throughout the Isaac ROS tutorials. NVIDIA lists Foxglove as an Isaac ROS partner whose tools are used to visualize and debug live ROS applications throughout the Isaac ROS tutorials. Use compressed or hardware-encoded video for remote viewing rather than raw images, and expose only the topics you need. [unite](https://www.unite.ai/?p=472669)

Telemetry for the compute platform (clocks, temperatures, utilization) is available through the Jetson stats package and should be recorded alongside sensor data. Many "perception bugs" turn out to be thermal throttling or a power-mode mismatch.

---

### Agent-Assisted Development

Isaac ROS ships a catalog of agent skills that extend AI coding assistants with workflows such as activating the Isaac ROS development container and bringing up the Mission Control cloud stack, using the open Agent Skills format. Skills are installed with a package-manager command documented in the getting-started guide. Agent assistance is best treated as a productivity aid for environment setup and mechanical migration. Keep human review for threading, CUDA stream, and safety-related changes. [github](https://nvidia-isaac-ros.github.io/v/release-5.0/getting_started/index.html)

---

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Build or import errors referencing NITROS after upgrading | Code still uses NITROS packages removed in 5.0 | Inventory direct NITROS imports and follow the migration guide |
| Package not found by apt | Wrong repository suffix, release path, or distro | Check the platform suffix (`noble`, `noble-jetpack`, `noble-fastos`) and release path |
| `rosdep install` fails with a downgrade error on DGX Spark | System packages are newer than the versions Isaac ROS pins | Use the documented resolution options in the developer-environment troubleshooting page |
| Conflicts between host OpenCV, CUDA, or TensorRT and Isaac ROS | Mixed versions in virtual-environment or bare-metal modes | Prefer Docker mode, or remove conflicting host packages as documented |
| TensorRT engine fails to build | Unsupported layers or wrong TensorRT version | Check model operators against the installed TensorRT; consult package known issues |
| Detector works once, then fails after an upgrade | Stale cached engine | Delete the `.plan` and rebuild |
| Throughput is far below published numbers | Power mode, clocks, or storage limits | Set `MAXN`, lock clocks, use NVMe, and re-measure |
| Accelerated path not used | Different GPU, user, or host between endpoints; unsupported features | Confirm same-host, same-GPU, same-user conditions; check logs for fallback |
| Frozen or empty topics in a CPU subscriber | QoS mismatch with sensor drivers | Compare publisher and subscriber QoS with `ros2 topic info -v` |
| Isaac Sim bridge fails to load ROS libraries | Missing environment variables or wrong ROS distribution in the terminal | Use Isaac Sim's documented environment setup helper in a fresh terminal |
| SLAM drifts or loses tracking | Bad calibration, time sync, or exposure | Re-run camera calibration and the SLAM validation tutorial |

Behavior varies by Isaac ROS release, hardware, JetPack, and driver versions. The release notes list known limitations and workarounds for each version.

---

### Engineering Guidance

1. **Select the release first.** The ROS distribution, JetPack or driver stack, and NITROS dependence determine everything else. Pin the apt repository to a minor release for reproducible fleets.
2. **Prefer Docker for development and CI,** and decide deliberately whether production uses containers or native packages.
3. **Keep custom code on standard ROS messages.** Use direct CUDA buffer handles only for code that truly needs device pointers or stream control, and test both zero-copy and fallback paths.
4. **Fix power and clocks before any benchmark,** and record platform telemetry with your data.
5. **Pre-build and version TensorRT engines** as deployment artifacts tied to hardware and library versions.
6. **Validate calibration and time synchronization** before debugging algorithms.
7. **Gate learned policies with a safety layer** and test in simulation (SIL, then HIL) before hardware.
8. **Plan migrations as projects.** Inventory NITROS usage, estimate the work, and keep a rollback path.

**Conclusion**

Isaac ROS brings GPU-accelerated image processing, DNN inference, SLAM, reconstruction, planning, and policy deployment to ROS 2 behind standard interfaces. Its central engineering idea is keeping large payloads in accelerator memory between nodes. Earlier releases did this with NITROS, and Isaac ROS 5.0 does it with the ROS 2 Lyrical `rosidl::Buffer` mechanism and the CUDA buffer backend. For most applications this means ordinary ROS messages and launch files. Teams with custom NITROS nodes face a source-level migration. Success depends on matching the release to your platform, building and versioning TensorRT engines carefully, tuning power and clocks, verifying the accelerated transport path, and measuring performance with a repeatable benchmark.

**Related Topics**

- ROS 2 Lyrical features: `rosidl::Buffer`, buffer backend plugins, and middleware support
- Writing a custom `rosidl::BufferBackend` for another accelerator
- CUDA fundamentals for robotics: streams, events, unified memory, and VMM
- TensorRT optimization: precision calibration, dynamic shapes, and engine caching
- Triton Inference Server integration in ROS 2
- Nav2 integration with nvblox costmaps and cuVSLAM odometry
- MoveIt 2 and cuMotion plugin development; XRDF robot descriptions
- Isaac Sim and Isaac Lab: synthetic data, sim-to-real, and policy training
- LEAPP policy export and `ros2_control` deployment of learned controllers
- Camera calibration, hardware time synchronization, and multi-camera rigs
- Composable nodes, executors, and real-time considerations on PREEMPT_RT kernels
- MPS GPU partitioning and multi-tenant robot compute
- Foxglove and MCAP workflows for recording and inspecting Isaac ROS graphs
- Fleet integration: VDA5050 and mission dispatch