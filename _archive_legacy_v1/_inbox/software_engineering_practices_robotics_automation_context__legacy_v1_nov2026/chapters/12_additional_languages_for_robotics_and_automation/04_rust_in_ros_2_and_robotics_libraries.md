## Rust in ROS 2 and Robotics Libraries


### Overview

ROS 2 (Robot Operating System 2) is a middleware framework that structures robot software as a graph of processes (nodes) exchanging typed messages over topics, services, and actions. Its official client libraries are `rclcpp` (C++) and `rclpy` (Python), both layered on the C library `rcl`, which sits on the ROS Middleware Interface (`rmw`) and a transport such as DDS or Zenoh. Rust is not an officially tiered ROS 2 client language, but a growing set of community projects lets Rust code participate in the ROS 2 graph. Rust also has a strong native robotics ecosystem (linear algebra, kinematics, physics, serialization, logging, and inference) that works with or without ROS.

Rust is attractive in this domain for three reasons:

- **Memory and thread safety** for drivers, protocol parsers, and perception glue, with no garbage collector pauses.
- **Predictable performance** close to C++ for comparable code [depends on code, compiler version, and optimization settings].
- **Strong tooling**: Cargo, rustfmt, clippy, first-class testing, and reproducible builds through lockfiles.

**Key Points**

- There are several distinct integration strategies: bindings to `rcl` (`rclrs`, `r2r`), a pure-Rust DDS stack (`ros2-client`), bridging (rosbridge with `roslibrust`, Zenoh bridges), and wrapping Rust as a library called from C++ or Python nodes.
- The ROS 2 Rust client ecosystem is community-maintained and evolves quickly; APIs, build workflows, and supported distributions change between releases. Verify against the repository documentation for the exact version and ROS distribution you use.
- A robust architecture keeps algorithms in pure Rust crates that know nothing about ROS, and puts a thin adapter around them that does the ROS wiring.
- Rust's guarantees cover memory safety and data races in safe code. They do not provide real-time determinism, functional safety, or protection against logic errors, so timing, watchdogs, and independent safety layers remain necessary.

### The Ecosystem Landscape

| Project | Kind | Approach | Notes |
| --- | --- | --- | --- |
| `rclrs` (`ros2_rust` repository) | ROS 2 client library | Bindings to `rcl` via generated FFI, generated Rust message crates | The most "official-feeling" client; community-driven; API has been evolving |
| `r2r` | ROS 2 client library | Bindings to `rcl`, messages generated at build time in `build.rs`, async-friendly (Tokio/futures streams) | Popular for async applications |
| `ros2-client` | ROS 2 client library | Pure Rust on top of the `RustDDS` stack, no `rcl` dependency | Useful where a C ROS installation is unwanted; interoperability depends on DDS compatibility |
| `roslibrust` | Client for rosbridge / ROS 1 / Zenoh-based transports | Talks to a bridge over WebSocket, or natively for some transports | Good for tooling and remote clients |
| Zenoh (`zenoh` crate) | Pub/sub/query protocol implemented in Rust | Native Rust; `zenoh-bridge-ros2dds` connects to ROS 2 DDS graphs; `rmw_zenoh` is a Zenoh-based RMW | Zenoh core is Rust, but ROS integration layers may be C++ |
| `dora-rs` | Dataflow robotics framework | Rust core with Python/C++/Rust node APIs | Alternative to ROS, not a ROS client |
| `copper-rs` | Deterministic robotics runtime | Rust, compile-time task graph, focus on determinism and logging | Alternative runtime for embedded and real-time [maturity varies] |
| `nalgebra`, `glam`, `nalgebra-glm` | Linear algebra / geometry | Statically or dynamically sized vectors, matrices, quaternions, isometries | Foundation for kinematics and estimation |
| `k`, `urdf-rs`, `openrr` family | Kinematics / URDF / robot toolkit | URDF parsing, forward and inverse kinematics, robot abstraction | `k` is a kinematics library; `openrr` bundles higher-level pieces |
| `rapier` | Physics engine | 2D/3D rigid-body physics | Simulation, collision, learning environments |
| `bevy` | Game engine (ECS) | Rendering and simulation front end | Used for custom visualization and simulators |
| `ndarray`, `faer`, `sprs` | Numerics | N-dimensional arrays, linear algebra, sparse matrices | Numerical work |
| `opencv` (opencv-rs), `image`, `imageproc` | Vision | Bindings to OpenCV and pure-Rust image processing | Camera pipelines |
| `ort`, `candle`, `burn`, `tract` | ML inference | ONNX Runtime bindings and Rust-native tensor libraries | Perception models on the robot |
| `mcap`, `rerun` | Data logging and visualization | MCAP file read/write, Rerun SDK for visualization | Log analysis, debugging |
| `serde`, `postcard`, `prost`, `tonic` | Serialization / RPC | Config, binary wire formats, protobuf, gRPC | Non-ROS interfaces |
| `tokio`, `tracing`, `clap`, `thiserror`, `anyhow` | Application infrastructure | Async runtime, structured logging, CLI, errors | Node and tool scaffolding |
| `uom` | Units of measure | Compile-time dimensional analysis | Prevents unit-mixing bugs |
| `pyo3`, `maturin` | Python interop | Build Python extensions from Rust | Speed up Python nodes |
| `cxx`, `bindgen`, `cbindgen` | C/C++ interop | Safe-ish C++ bridges, generated bindings | Wrap Rust for `rclcpp` or `ros2_control` |

Availability and maintenance status of these projects change over time; check each repository before depending on it.

### Integration Strategies

```mermaid
flowchart TD
    A[Rust robotics code] --> B{How does it join the ROS 2 graph?}
    B -->|Native Rust client| C[rclrs or r2r via rcl bindings]
    B -->|Pure Rust DDS| D[ros2-client with RustDDS]
    B -->|Bridge| E[Zenoh bridge or rosbridge with roslibrust]
    B -->|Library called by another node| F[Rust static or shared library]
    F --> G[C++ node via cxx or cbindgen]
    F --> H[Python node via PyO3 and maturin]
    C --> I[ROS 2 graph]
    D --> I
    E --> I
    G --> I
    H --> I
```

| Strategy | Strengths | Weaknesses | Choose when |
| --- | --- | --- | --- |
| Native client (`rclrs`, `r2r`) | Full ROS 2 features (topics, services, actions, parameters), same process model as C++/Python nodes | Requires a ROS installation at build time; build tooling is more involved than plain Cargo; API churn | The whole node should be Rust |
| Pure Rust DDS (`ros2-client`) | Fewer native dependencies, easy cross-compilation | Feature coverage and interoperability must be verified; smaller community | Constrained deployment environments |
| Bridge (Zenoh, rosbridge) | Loose coupling, works across networks and languages, no ROS build dependency on the Rust side | Extra hop, added latency, translation cost | Remote tooling, dashboards, cloud links |
| Library called from C++/Python nodes | Reuse mature ROS C++/Python ecosystem (Nav2, MoveIt 2, `ros2_control`) while writing hot or safety-sensitive kernels in Rust | FFI boundary must be designed carefully | Incremental adoption in an existing stack |

### How the Native Bindings Work

A Rust ROS 2 client has to solve two problems: calling `rcl`, and using ROS message types.

1. **Calling `rcl`**: `bindgen` generates Rust declarations from the C headers of `rcl`, `rmw`, and `rcutils`. The client crate wraps them in safe types (`Context`, `Node`, `Publisher<T>`, `Subscription<T>`, and so on) whose `Drop` implementations call the matching `fini` functions, giving RAII cleanup.
2. **Messages**: every `.msg`, `.srv`, and `.action` file is translated into a Rust struct (and a corresponding C-compatible representation used at the `rcl` boundary). Two designs exist:
   - **Generated message crates** (used by `rclrs`): a `rosidl` generator produces one Rust crate per interface package (for example `std_msgs`, `geometry_msgs`), built as part of the workspace.
   - **Build-time generation** (used by `r2r`): a `build.rs` script reads the sourced ROS environment and generates bindings for the packages found there, optionally filtered through an environment variable so that only needed packages are generated.

```plaintext
+--------------------------------------------------------------+
| Your Rust node: async or callback-based logic                |
+--------------------------------------------------------------+
| rclrs / r2r: safe wrappers (Node, Publisher<T>, Subscription)|
+--------------------------------------------------------------+
| Generated message types: std_msgs::msg::String, ...          |
+--------------------------------------------------------------+
| Generated FFI bindings (bindgen) to rcl, rmw, rcutils        |
+--------------------------------------------------------------+
| rcl -> rmw -> RMW implementation (DDS, Zenoh, ...)           |
+--------------------------------------------------------------+
```

Because the message types are generated from the same interface definitions used by C++ and Python, a Rust node interoperates with them on the wire, including custom messages defined in your own interface packages.

### Environment and Build Setup

The steps below describe the general workflow. Tool names, repository layout, and supported ROS distributions vary by release [verify against the current ros2_rust or r2r documentation].

```bash
# 1. Install ROS 2 for your distribution and source it
source /opt/ros/<distro>/setup.bash

# 2. Install a Rust toolchain
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# 3. System dependencies commonly required for bindings generation
sudo apt install libclang-dev python3-pip

# 4. Build tooling that lets colcon build Cargo packages
pip install --break-system-packages colcon-cargo colcon-ros-cargo
```

Typical `ros2_rust` workspace flow:

```bash
mkdir -p ~/rust_ws/src && cd ~/rust_ws
# Clone ros2_rust and import its dependency list (repository URLs and file names may change)
git clone https://github.com/ros2-rust/ros2_rust.git src/ros2_rust
vcs import src < src/ros2_rust/ros2_rust_<distro>.repos

# Build message crates and rclrs, then your packages
colcon build
source install/setup.bash
```

A Rust package inside the workspace declares ROS dependencies in `package.xml` (so `rosdep` and `colcon` understand build order) and Rust dependencies in `Cargo.toml`:

```xml
<!-- package.xml (excerpt) -->
<package format="3">
  <name>rust_nav_node</name>
  <version>0.1.0</version>
  <description>Rust ROS 2 node</description>
  <maintainer email="dev@example.com">Developer</maintainer>
  <license>Apache-2.0</license>

  <depend>rclrs</depend>
  <depend>std_msgs</depend>
  <depend>geometry_msgs</depend>
  <depend>sensor_msgs</depend>

  <export>
    <build_type>ament_cargo</build_type>
  </export>
</package>
```

```toml
# Cargo.toml (excerpt; versions illustrative)
[package]
name = "rust_nav_node"
version = "0.1.0"
edition = "2021"

[dependencies]
rclrs = "*"
std_msgs = "*"
geometry_msgs = "*"
sensor_msgs = "*"
nalgebra = "0.33"
```

The wildcard versions reflect how workspace-generated message crates are resolved by the ROS build tooling; use whatever convention the current `ros2_rust` documentation prescribes for your version.

For `r2r`, the flow is simpler because it needs only a sourced ROS environment at build time:

```bash
source /opt/ros/<distro>/setup.bash
cargo new r2r_demo && cd r2r_demo
cargo add r2r tokio futures --features tokio/full
cargo run
```

The `r2r` build reads the ROS environment to generate message types. Limiting which packages are generated (via the `IDL_PACKAGE_FILTER` environment variable described in the project documentation) can cut build times substantially.

### Worked Example: Publisher and Subscriber with rclrs

The API of `rclrs` changed significantly across versions, so this sketch uses the executor-and-node style found in recent releases; older releases used `rclrs::create_node` and `rclrs::spin`. Consult the documentation for your installed version.

```rust
use rclrs::*;
use std::time::Duration;

fn main() -> Result<(), RclrsError> {
    let context = Context::default_from_env()?;
    let mut executor = context.create_basic_executor();
    let node = executor.create_node("rust_talker")?;

    let publisher = node.create_publisher::<std_msgs::msg::String>("chatter")?;

    // Subscriber: callback receives the message by value
    let _subscription = node.create_subscription::<std_msgs::msg::String, _>(
        "chatter",
        move |msg: std_msgs::msg::String| {
            println!("heard: {}", msg.data);
        },
    )?;

    // Publish from a background thread on a fixed period
    let mut count = 0u32;
    std::thread::spawn(move || loop {
        let msg = std_msgs::msg::String {
            data: format!("hello {count}"),
        };
        let _ = publisher.publish(msg);
        count += 1;
        std::thread::sleep(Duration::from_millis(500));
    });

    // Blocks, running callbacks until shutdown
    executor.spin(SpinOptions::default()).first_error()
}
```

Points to notice:

- The subscription handle must stay alive (`_subscription` is bound to a variable, not `_`); dropping it unsubscribes.
- Message structs are plain Rust structs with public fields; strings and sequences are converted to and from the underlying C representation at the boundary, which involves a copy.
- Errors are `Result`-based, not exceptions, which makes failure paths visible in the type system.

### Worked Example: Async Node with r2r and Tokio

`r2r` exposes subscriptions as `Stream`s and integrates with async runtimes, which suits programs that also do network I/O.

```rust
use futures::StreamExt;
use r2r::{QosProfile, std_msgs::msg::String as RosString};
use std::time::Duration;

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let ctx = r2r::Context::create()?;
    let mut node = r2r::Node::create(ctx, "r2r_demo", "")?;

    let mut sub = node.subscribe::<RosString>("/chatter", QosProfile::default())?;
    let publisher = node.create_publisher::<RosString>("/echo", QosProfile::default())?;

    // Async task: consume the stream and republish
    tokio::spawn(async move {
        while let Some(msg) = sub.next().await {
            let out = RosString { data: format!("echo: {}", msg.data) };
            let _ = publisher.publish(&out);
        }
    });

    // The node must be spun to drive rcl; do it on a blocking thread
    let spinner = tokio::task::spawn_blocking(move || loop {
        node.spin_once(Duration::from_millis(50));
    });

    spinner.await?;
    Ok(())
}
```

`spin_once` on a blocking thread keeps the async executor free. Any synchronous, long-running call inside an async task would stall other tasks on that worker thread, so use `spawn_blocking` or a dedicated thread for blocking or CPU-heavy work.

### Services, Actions, and Parameters

The concepts are the same as in other client libraries; only the API surface differs.

| ROS 2 concept | Purpose | Rust pattern |
| --- | --- | --- |
| Service | Short request/response | Server registers a handler closure or async function; client returns a future or awaitable |
| Action | Long-running goal with feedback and cancellation | Server handles goal, cancel, and execute; client sends a goal and receives a feedback stream and result |
| Parameter | Runtime configuration | Declare with a default, a type, and optionally a range; read with typed accessors |
| Timer | Periodic callback | Node-level timer callback or an async `interval` |
| Lifecycle node | Managed state machine | Availability and completeness vary by client and version [verify] |

Parameter handling is where Rust's type system pays off; a typed parameter cannot silently be read as the wrong type:

```rust
// Sketch: typed parameter declaration (API details differ across rclrs versions)
let max_speed = node
    .declare_parameter("max_speed_mps")
    .default(0.5_f64)
    .mandatory()?;                // handle to a typed, always-present parameter

let current: f64 = max_speed.get();
```

Feature parity with `rclcpp` and `rclpy` is incomplete and varies by project and version. Before choosing a client, check that it supports every ROS feature your node needs (actions, lifecycle, QoS overrides, intra-process communication, loaned messages).

### Design Pattern: Pure Core, Thin ROS Adapter

The most valuable structure for Rust robotics code is to separate algorithms from middleware. The core crate has no ROS dependency, so it is unit-testable on a laptop, reusable in firmware and simulation, and immune to ROS API churn. The adapter converts messages to domain types and back.

```plaintext
robot_workspace/
├── Cargo.toml                    # cargo workspace for pure crates
├── crates/
│   ├── odometry/                 # pure Rust: math and state, no ROS
│   ├── planner/                  # pure Rust: algorithms
│   └── safety/                   # pure Rust: limits and fault logic
└── src/
    └── robot_ros/                # ROS package: thin rclrs/r2r adapter
        ├── package.xml
        ├── Cargo.toml
        └── src/main.rs
```

#### Core Crate: Differential-Drive Odometry

Given the linear velocity $v$ and angular velocity $\omega$ over a step $\Delta t$, a common midpoint update is:

$$x_{k+1} = x_k + v\,\Delta t\,\cos\!\left(\theta_k + \tfrac{\omega\,\Delta t}{2}\right)$$



$$y_{k+1} = y_k + v\,\Delta t\,\sin\!\left(\theta_k + \tfrac{\omega\,\Delta t}{2}\right)$$



$$\theta_{k+1} = \theta_k + \omega\,\Delta t$$

```rust
// crates/odometry/src/lib.rs  (no ROS dependency)
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct Pose2 {
    pub x: f64,
    pub y: f64,
    pub theta: f64,
}

impl Pose2 {
    pub const ZERO: Pose2 = Pose2 { x: 0.0, y: 0.0, theta: 0.0 };

    /// Midpoint integration of body-frame velocities over `dt` seconds.
    pub fn integrate(self, v: f64, omega: f64, dt: f64) -> Pose2 {
        let mid = self.theta + 0.5 * omega * dt;
        Pose2 {
            x: self.x + v * dt * mid.cos(),
            y: self.y + v * dt * mid.sin(),
            theta: wrap_angle(self.theta + omega * dt),
        }
    }
}

pub fn wrap_angle(a: f64) -> f64 {
    let two_pi = std::f64::consts::TAU;
    (a + std::f64::consts::PI).rem_euclid(two_pi) - std::f64::consts::PI
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn straight_line() {
        let p = Pose2::ZERO.integrate(1.0, 0.0, 2.0);
        assert!((p.x - 2.0).abs() < 1e-12 && p.y.abs() < 1e-12);
    }

    #[test]
    fn full_turn_returns_to_start_heading() {
        let mut p = Pose2::ZERO;
        for _ in 0..1000 {
            p = p.integrate(0.0, std::f64::consts::TAU, 0.001);
        }
        assert!(p.theta.abs() < 1e-9);
    }
}
```

#### Adapter: Subscribing to `cmd_vel` and Publishing Odometry

```rust
// src/robot_ros/src/main.rs  (sketch; ROS API details vary by version)
use odometry::Pose2;
use rclrs::*;
use std::sync::{Arc, Mutex};
use std::time::Instant;

fn main() -> Result<(), RclrsError> {
    let context = Context::default_from_env()?;
    let mut executor = context.create_basic_executor();
    let node = executor.create_node("robot_odometry")?;

    let odom_pub = node.create_publisher::<nav_msgs::msg::Odometry>("odom")?;

    let state = Arc::new(Mutex::new((Pose2::ZERO, Instant::now())));
    let state_cb = Arc::clone(&state);

    let _sub = node.create_subscription::<geometry_msgs::msg::Twist, _>(
        "cmd_vel",
        move |cmd: geometry_msgs::msg::Twist| {
            let mut guard = state_cb.lock().unwrap();
            let (pose, last) = &mut *guard;
            let now = Instant::now();
            let dt = now.duration_since(*last).as_secs_f64();
            *last = now;

            *pose = pose.integrate(cmd.linear.x, cmd.angular.z, dt);

            let mut msg = nav_msgs::msg::Odometry::default();
            msg.header.frame_id = "odom".into();
            msg.child_frame_id = "base_link".into();
            msg.pose.pose.position.x = pose.x;
            msg.pose.pose.position.y = pose.y;
            msg.pose.pose.orientation.z = (pose.theta / 2.0).sin();
            msg.pose.pose.orientation.w = (pose.theta / 2.0).cos();
            let _ = odom_pub.publish(msg);
        },
    )?;

    executor.spin(SpinOptions::default()).first_error()
}
```

This sketch integrates commanded velocity, which is only a placeholder for real measured wheel odometry. It also uses `Instant` for `dt`; a production node should use the ROS clock so that `use_sim_time` and bag replay work correctly, and should stamp the header from that clock. The point of the example is the boundary: everything ROS-specific sits in `main.rs`, and the algorithm is testable with `cargo test` and no ROS installation.

### Geometry, Kinematics, and Estimation Libraries

#### nalgebra for Poses and Transforms

```rust
use nalgebra::{Isometry3, Point3, Translation3, UnitQuaternion, Vector3};

fn main() {
    // base_link pose in the world frame
    let world_T_base = Isometry3::from_parts(
        Translation3::new(1.0, 2.0, 0.0),
        UnitQuaternion::from_euler_angles(0.0, 0.0, std::f64::consts::FRAC_PI_2),
    );

    // lidar mounted 0.2 m ahead of and 0.3 m above base_link
    let base_T_lidar = Isometry3::translation(0.2, 0.0, 0.3);

    let world_T_lidar = world_T_base * base_T_lidar;      // frame composition

    let p_lidar = Point3::new(3.0, 0.0, 0.0);              // a detection in the lidar frame
    let p_world = world_T_lidar * p_lidar;                 // transform into the world frame
    println!("{p_world}");

    let v = Vector3::new(1.0, 0.0, 0.0);
    println!("{}", world_T_base.rotation * v);             // rotate a direction vector
}
```

Frame composition follows matrix multiplication order. Naming variables `a_T_b` (pose of frame b expressed in frame a) makes the composition order checkable by eye, since adjacent frame names must match.

#### Encoding Units and Frames in Types

A newtype per quantity or frame turns mix-ups into compile errors:

```rust
use std::marker::PhantomData;

#[derive(Debug, Clone, Copy)]
pub struct Meters(pub f64);
#[derive(Debug, Clone, Copy)]
pub struct Radians(pub f64);

pub struct World;
pub struct Base;

#[derive(Debug, Clone, Copy)]
pub struct Point<F> {
    pub x: f64,
    pub y: f64,
    _frame: PhantomData<F>,
}

impl<F> Point<F> {
    pub fn new(x: f64, y: f64) -> Self { Point { x, y, _frame: PhantomData } }
}

fn distance(a: Point<World>, b: Point<World>) -> Meters {
    Meters(((a.x - b.x).powi(2) + (a.y - b.y).powi(2)).sqrt())
}

// distance(Point::<World>::new(0.0, 0.0), Point::<Base>::new(1.0, 1.0));   // compile error
```

The `uom` crate provides a fuller dimensional-analysis system if hand-written newtypes become too numerous.

#### Kinematics with the `k` Crate

```rust
// Sketch: load a URDF and compute forward kinematics (API details vary by version)
use k::prelude::*;

fn main() {
    let chain = k::Chain::<f64>::from_urdf_file("robot.urdf").expect("valid URDF");
    let arm = k::SerialChain::from_end(chain.find("tool0").expect("link exists"));

    arm.set_joint_positions(&[0.0, -0.5, 0.8, 0.0, 0.3, 0.0]).unwrap();
    arm.update_transforms();
    let end_pose = arm.end_transform();
    println!("{end_pose}");
}
```

For motion planning with collision checking, established stacks (MoveIt 2 in C++, with Python bindings) remain the mainstream choice; Rust planners exist but have smaller communities, so evaluate maturity against your needs.

#### State Estimation Sketch

A linear Kalman filter with `nalgebra` illustrates static-size types catching dimension mismatches at compile time:

$$\hat{x}_{k|k-1} = F\,\hat{x}_{k-1}, \qquad P_{k|k-1} = F P_{k-1} F^{\top} + Q$$



$$K_k = P_{k|k-1} H^{\top}\left(H P_{k|k-1} H^{\top} + R\right)^{-1}$$



$$\hat{x}_k = \hat{x}_{k|k-1} + K_k\left(z_k - H\hat{x}_{k|k-1}\right), \qquad P_k = (I - K_k H) P_{k|k-1}$$

```rust
use nalgebra::{SMatrix, SVector};

pub struct Kalman<const N: usize, const M: usize> {
    pub x: SVector<f64, N>,
    pub p: SMatrix<f64, N, N>,
    pub f: SMatrix<f64, N, N>,
    pub q: SMatrix<f64, N, N>,
    pub h: SMatrix<f64, M, N>,
    pub r: SMatrix<f64, M, M>,
}

impl<const N: usize, const M: usize> Kalman<N, M> {
    pub fn predict(&mut self) {
        self.x = self.f * self.x;
        self.p = self.f * self.p * self.f.transpose() + self.q;
    }

    /// Returns None if the innovation covariance is singular.
    pub fn update(&mut self, z: SVector<f64, M>) -> Option<()> {
        let s = self.h * self.p * self.h.transpose() + self.r;
        let k = self.p * self.h.transpose() * s.try_inverse()?;
        self.x += k * (z - self.h * self.x);
        self.p = (SMatrix::<f64, N, N>::identity() - k * self.h) * self.p;
        Some(())
    }
}
```

Because `N` and `M` are const generics, multiplying a state of the wrong dimension is a compile error rather than a runtime shape mismatch. The `Option` return makes a failed inversion an explicit case the caller must handle. Numerical robustness (Joseph-form covariance update, symmetrization, square-root filters) matters for long-running estimators [application-specific].

### Perception, Data, and Inference

- **Images**: the `image` crate handles decoding and pixel manipulation in pure Rust; `opencv` (bindings) gives access to the full OpenCV library at the cost of a native dependency.
- **Point clouds**: represent as `Vec<[f32; 3]>` or `nalgebra::Point3<f32>`, and parallelize with `rayon` for filtering and transforms. Spatial queries use crates such as `kiddo` (k-d trees) [check current alternatives].
- **Inference**: `ort` wraps ONNX Runtime (with CPU and accelerator execution providers), while `candle`, `burn`, and `tract` are Rust-native options. Model loading and pre/post-processing can be written in Rust while the trained model comes from a Python workflow exported to ONNX.
- **Logging and replay**: the `mcap` crate reads and writes MCAP files (the default `ros2 bag` storage in recent distributions [verify per distribution]), enabling offline analysis tools in Rust. The `rerun` SDK visualizes time-series, images, and 3D data during development.

```rust
use rayon::prelude::*;

/// Keep points within `max_range` of the sensor origin and above the ground plane.
fn filter_points(points: &[[f32; 3]], max_range: f32, min_z: f32) -> Vec<[f32; 3]> {
    points
        .par_iter()
        .copied()
        .filter(|p| {
            let r2 = p[0] * p[0] + p[1] * p[1] + p[2] * p[2];
            r2 <= max_range * max_range && p[2] >= min_z
        })
        .collect()
}
```

Parallel iterators raise throughput but do not bound the latency of an individual cycle, so keep them out of hard deadline loops.

### Messages, Copies, and Performance

- Converting between the generated Rust message structs and the C-compatible structs `rcl` uses involves copying. For small messages this is negligible; for large images and point clouds it can dominate CPU cost.
- Loaned messages and zero-copy transport (for example shared memory in some DDS implementations) reduce copies, but support in Rust clients is limited or version-dependent [Unverified for your specific version; check client and RMW documentation].
- Reuse buffers where the API allows, avoid allocating inside high-rate callbacks, and use `sensor_msgs::msg::Image` data as byte slices without unnecessary conversion.
- Measure with realistic payloads on the target hardware (end-to-end latency histograms, CPU profiles from `perf` or `cargo flamegraph`) instead of assuming a speedup from language choice alone. A well-written C++ node and a well-written Rust node are usually in the same performance class; large differences typically come from copies, allocation, and algorithm choice.
- Intra-process communication (multiple nodes sharing one process to avoid serialization) is a mature `rclcpp` feature; equivalent support in Rust clients is limited, so a Rust-only pipeline may instead group logic into one node with in-process channels.

### Concurrency Inside a ROS Node

Rust's ownership rules apply to node code exactly as they do elsewhere. Callbacks may run on different threads depending on the executor, so shared state must satisfy `Send` and `Sync`.

| Need | Pattern |
| --- | --- |
| Share the latest sensor reading with a control loop | `Arc<Mutex<T>>`, or an `ArcSwap`/`watch`-style single-value cell for latest-wins semantics |
| Send commands to a hardware owner | Bounded `mpsc` channel to a task or thread that owns the device |
| Run CPU-heavy work without blocking callbacks | Dedicated thread or `tokio::task::spawn_blocking`, results returned by channel |
| Count or flag with no lock | `AtomicBool` and `AtomicU64` with appropriate memory ordering |
| Coordinated shutdown | Cancellation token or channel closed on shutdown, joined at exit |

Safe Rust rules out data races but not deadlocks, stale data, or logic races. Keep lock scopes small, avoid holding a `std::sync::MutexGuard` across `.await`, and timestamp sensor data so consumers can detect staleness.

### Calling Rust from C++ and Python ROS Nodes

Incremental adoption often works better than a full rewrite. Mature ROS stacks (Nav2, MoveIt 2, `ros2_control`, `image_pipeline`) are C++; keep them and put performance-critical or safety-sensitive kernels in Rust.

#### From Python with PyO3 and maturin

```rust
// src/lib.rs  (built with maturin as a Python extension module)
use pyo3::prelude::*;

#[pyfunction]
fn filter_ranges(ranges: Vec<f32>, min: f32, max: f32) -> Vec<f32> {
    ranges.into_iter().filter(|r| r.is_finite() && *r > min && *r < max).collect()
}

#[pymodule]
fn fast_scan(m: &Bound<'_, PyModule>) -> PyResult<()> {
    m.add_function(wrap_pyfunction!(filter_ranges, m)?)?;
    Ok(())
}
```

```bash
pip install maturin
maturin develop --release        # installs the module into the active environment
```

```python
# In an rclpy node
import fast_scan
valid = fast_scan.filter_ranges(list(msg.ranges), msg.range_min, msg.range_max)
```

For large arrays, use the `numpy` crate integration to pass NumPy arrays without copying, since converting a Python list to `Vec` copies element by element (PyO3 API details differ across versions).

#### From C++ with `cbindgen` or `cxx`

```rust
// Rust side: expose a C ABI
#[no_mangle]
pub extern "C" fn pid_step(
    state: *mut PidState,
    setpoint: f64,
    measurement: f64,
    dt: f64,
) -> f64 {
    // SAFETY: caller guarantees `state` is non-null, aligned, and uniquely accessed.
    let state = unsafe { state.as_mut() }.expect("null PidState");
    state.update(setpoint, measurement, dt)
}
```

```bash
cbindgen --lang c --output pid.h      # generate the C header from Rust definitions
```

The header and the compiled static or shared library are then consumed from a CMake-based ROS package (for example through `corrosion` to build Cargo crates as CMake targets). The `cxx` crate offers a safer bridge with shared types and automatic checking of both sides of the interface. A typical use is a `ros2_control` hardware interface written in C++ that delegates protocol handling and safety logic to a Rust library.

Rules for a reliable FFI boundary:

- Keep the interface small and use plain data types (`#[repr(C)]` structs, integers, floats, pointers with lengths).
- Never let a panic unwind across the FFI boundary; catch it with `std::panic::catch_unwind` or compile with `panic = "abort"`.
- Document ownership: who allocates and who frees each buffer, and expose matching `create`/`destroy` functions.
- Wrap `unsafe` code in a small module with `// SAFETY:` comments and test it.

### Bridging Instead of Binding: Zenoh and rosbridge

When a Rust program does not need to be a first-class ROS 2 node, bridging avoids the ROS build dependency entirely.

- **Zenoh**: a protocol implemented in Rust with publish/subscribe and query primitives. The `zenoh-bridge-ros2dds` process connects a ROS 2 DDS graph to a Zenoh network, and a Rust program using the `zenoh` crate can then exchange data with ROS 2 nodes (payloads are CDR-serialized ROS messages, so the Rust side needs a CDR-compatible serializer). Separately, `rmw_zenoh` allows ROS 2 itself to run over Zenoh instead of DDS. Availability by distribution and support tier varies [verify for your distribution].
- **rosbridge**: exposes ROS topics and services as JSON over WebSocket. `roslibrust` is a Rust client for it. This is convenient for tools, dashboards, and cross-language scripting, but JSON encoding and an extra hop add overhead unsuitable for high-rate sensor streams.

```rust
// Sketch: Zenoh publisher and subscriber (API varies between zenoh versions)
use zenoh::prelude::*;

#[tokio::main]
async fn main() {
    let session = zenoh::open(zenoh::Config::default()).await.unwrap();

    let subscriber = session.declare_subscriber("robot/telemetry").await.unwrap();
    tokio::spawn(async move {
        while let Ok(sample) = subscriber.recv_async().await {
            println!("got {} bytes", sample.payload().len());
        }
    });

    session.put("robot/command", "stop").await.unwrap();
}
```

### Testing

A layered test strategy plays to Rust's strengths.

| Layer | Tooling | What it verifies |
| --- | --- | --- |
| Unit tests on pure crates | `cargo test`, `proptest`, `approx` for floating-point comparison | Math, state machines, parsers, safety logic, with no ROS involved |
| Adapter tests | Construct message structs directly, call conversion functions | Message-to-domain mapping and edge cases (NaN, empty arrays) |
| Node integration tests | Launch the node with `launch_testing` (Python), publish test messages, assert on outputs | End-to-end topic behavior, QoS compatibility, parameter handling |
| Property and fuzz tests | `proptest`, `cargo-fuzz` | Robustness of parsers and estimators to unusual inputs |
| Replay tests | Feed recorded MCAP or bag data through the core crate | Regression detection on real sensor data |
| Simulation and hardware-in-the-loop | Gazebo, custom `rapier`/`bevy` simulators, rigs | Closed-loop behavior and timing |

```rust
use approx::assert_relative_eq;
use proptest::prelude::*;

proptest! {
    #[test]
    fn wrapped_angle_stays_in_range(a in -1000.0_f64..1000.0) {
        let w = odometry::wrap_angle(a);
        prop_assert!(w >= -std::f64::consts::PI && w <= std::f64::consts::PI);
    }
}

#[test]
fn integrates_quarter_turn() {
    let p = odometry::Pose2::ZERO.integrate(0.0, std::f64::consts::FRAC_PI_2, 1.0);
    assert_relative_eq!(p.theta, std::f64::consts::FRAC_PI_2, epsilon = 1e-12);
}
```

Use `cargo clippy -- -D warnings` and `cargo fmt --check` in CI, and run `cargo audit` or `cargo deny` to vet dependencies. For `unsafe` FFI code, Miri (host-only) and sanitizers (nightly) can detect certain undefined behavior.

### Build, Deployment, and Cross-Compilation

- **Workspace layout**: keep pure crates in a Cargo workspace independent of ROS, so they build with plain `cargo` on any machine, and place ROS adapter packages in the colcon workspace.
- **Toolchain pinning**: use `rust-toolchain.toml` and `Cargo.lock` so every developer and CI job compiles with the same compiler and dependencies.
- **Containers**: build inside a Docker image derived from the target ROS distribution's image, adding the Rust toolchain; this reproduces the environment on developer machines and CI.
- **Cross-compiling for ARM robots** (for example a Jetson or Raspberry Pi): pure crates cross-compile easily (`cargo build --target aarch64-unknown-linux-gnu`, with `cross` or `cargo-zigbuild` helping with linkers). Nodes linked against `rcl` need target-architecture ROS libraries, which is most simply solved by building inside an emulated or native target-architecture container.
- **Binary size and startup**: `--release`, LTO, and `strip` reduce the footprint. Rust nodes are single native executables, which simplifies deployment relative to interpreter-plus-dependencies for Python nodes.
- **Launch integration**: a Rust executable installed by `colcon` is launched like any other node (`ros2 run <package> <executable>` or a launch file `Node` action).

```toml
# rust-toolchain.toml
[toolchain]
channel = "1.80.0"        # illustrative; pin the version you have validated
components = ["clippy", "rustfmt"]
```

### Observability

```rust
use tracing::{info, instrument, warn};

#[instrument(skip(scan))]
fn process_scan(frame_id: &str, scan: &[f32]) -> Option<f32> {
    let nearest = scan.iter().copied().filter(|r| r.is_finite()).reduce(f32::min);
    match nearest {
        Some(d) => info!(frame_id, nearest = d, "scan processed"),
        None => warn!(frame_id, "scan contained no finite ranges"),
    }
    nearest
}
```

Use the ROS logger (through the client library) for messages that should appear in ROS tooling and `rosout`, and `tracing` for internal spans, structured fields, and performance analysis. A common approach is a `tracing` subscriber that forwards events to the ROS logging system so both views agree.

### Safety and Reliability Practices for Rust Robot Software

**Key Points**

- **Fail closed.** Treat missing, stale, or invalid data (NaN, out-of-range, timed out) as a fault, and drive actuators to a safe state.
- **Model states and faults as enums** and match exhaustively so that adding a new case forces every handler to be updated.
- **Validate at trust boundaries** (message ingress, parameters, files) and convert to validated domain types once, so the core never re-checks.
- **Prefer `checked_*` and `saturating_*` arithmetic** for values that reach actuators, and clamp commands to configured limits in a single, well-tested place.
- **Choose a panic strategy deliberately.** A panic in a callback should not leave the robot moving; either configure `panic = "abort"` with an external supervisor or catch panics at task boundaries and trigger a safe stop.
- **Add independent layers.** Hardware watchdogs, emergency-stop circuits, and safety-rated controllers protect against process crashes and deadlocks that software written in any language cannot handle on its own.
- **Isolate `unsafe`** in small, documented modules; application crates can use `#![forbid(unsafe_code)]`.
- **Do not equate memory safety with functional safety.** For certified domains (IEC 61508, ISO 26262, and others), check the current status of qualified toolchains and applicable guidelines [evolving; verify].

```rust
#[derive(Debug, Clone, Copy)]
pub struct SpeedLimit(f64);

impl SpeedLimit {
    pub fn new(mps: f64) -> Result<Self, &'static str> {
        if mps.is_finite() && mps >= 0.0 { Ok(Self(mps)) } else { Err("invalid speed limit") }
    }
    pub fn clamp(&self, v: f64) -> f64 {
        if !v.is_finite() { 0.0 } else { v.clamp(-self.0, self.0) }   // NaN becomes stop
    }
}
```

### Decision Guide

```mermaid
flowchart TD
    A[Need Rust in a ROS 2 system] --> B{Must it be a full ROS 2 node?}
    B -->|no, only exchange data| C[Zenoh or rosbridge bridge]
    B -->|yes| D{Existing C++ or Python nodes to reuse?}
    D -->|yes, need speed or safety in one kernel| E[Rust library via PyO3 or cxx/cbindgen]
    D -->|no, new Rust node| F{Async I/O heavy?}
    F -->|yes| G[r2r with Tokio]
    F -->|no| H[rclrs]
    G --> I[Keep algorithms in pure crates]
    H --> I
    E --> I
    C --> I
    I --> J[Unit tests on host, launch tests on target]
```

| Situation | Suggested approach | Reason |
| --- | --- | --- |
| New algorithm library shared by firmware, ROS, and tools | Pure Rust crate with a thin ROS adapter | Middleware independence and easy testing |
| Existing C++ Nav2/MoveIt system needing a faster or safer component | Rust library through `cxx` or `cbindgen` | Keeps the ecosystem, changes only the hot spot |
| Existing Python pipeline with a slow inner loop | PyO3 module built with maturin | Minimal integration effort |
| New service that talks to ROS and web APIs | `r2r` with Tokio | Async streams fit network-heavy programs |
| Remote dashboard or cloud connector | Zenoh or `roslibrust` | Avoids ROS build dependencies |
| Hard real-time control loop | Microcontroller firmware or a dedicated real-time thread, not a general callback | Determinism must be designed and measured |
| Team without Rust experience under deadline | Stay with `rclcpp` or `rclpy`, adopt Rust only in isolated libraries | Reduces schedule risk |

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Forgetting to source the ROS environment before `cargo build` | Message or `rcl` crates not found; bindgen failures | Source `setup.bash` first, and in CI and containers |
| Missing `libclang` | `bindgen` build error | Install `libclang-dev` |
| Regenerating all messages on every build | Very long compile times | Filter generated packages (`r2r`), use incremental colcon builds, cache `target/` |
| Dropping a subscription, publisher, or timer handle | Callback silently stops | Keep handles in variables or struct fields |
| Blocking calls inside async tasks | Other tasks starve | `spawn_blocking` or a dedicated thread |
| Mismatched QoS between Rust node and drivers | No messages received | Inspect with `ros2 topic info --verbose`; use sensor-data QoS for high-rate sensors |
| Using `Instant` instead of the ROS clock | Breaks simulation time and bag replay | Use the node clock and `use_sim_time` |
| Assuming feature parity with `rclcpp` | Missing lifecycle, actions, or intra-process support at a critical moment | Check client capabilities early; prototype the hard feature first |
| Pinning to an old client while upgrading ROS distribution | Build or runtime breakage | Track client releases and distribution support; pin versions |
| Panic unwinding across FFI | Undefined behavior | `catch_unwind` at the boundary or `panic = "abort"` |
| Large messages copied repeatedly | High CPU and latency | Minimize conversions, reuse buffers, evaluate zero-copy options |
| Unbounded channels between a fast sensor and a slow consumer | Memory growth | Bounded channels or latest-value cells |
| Treating Rust as a safety certificate | Logic faults reach hardware | Watchdogs, plausibility checks, independent safety hardware |
| Adopting an unmaintained crate | Security and compatibility risk | Check recent commits and issue activity; vet with `cargo-audit` and `cargo-deny` |

### Best Practices

**Key Points**

- Structure code as **pure Rust core crates plus a thin ROS adapter**, so the majority of logic is testable with `cargo test` and reusable outside ROS.
- **Choose the integration strategy by need**: native client for full nodes, bridges for remote tools, FFI for incremental adoption.
- **Pin toolchain and dependency versions** (`rust-toolchain.toml`, `Cargo.lock`, ROS distribution) because the Rust-ROS ecosystem changes quickly.
- **Check feature coverage** of the chosen client (services, actions, lifecycle, QoS, parameters) before committing.
- **Use types to encode units and frames** (newtypes, `uom`, phantom-typed frames) to prevent classes of bugs common in robotics.
- **Use the ROS clock for timestamps** so simulation and replay behave correctly.
- **Keep callbacks short**; hand heavy work to worker threads and communicate through bounded channels.
- **Design for failure**: timeouts, stale-data detection, safe-state transitions on every exit path.
- **Measure performance on target hardware** with realistic message sizes, and report tail latency.
- **Automate quality gates**: `cargo fmt`, `cargo clippy`, `cargo test`, `cargo audit`, launch tests, and replay tests in CI.
- **Start small**: introduce Rust in one well-bounded component, learn from it, then expand.

### Conclusion

Rust can participate in ROS 2 as a native client (`rclrs`, `r2r`), as a pure-Rust DDS participant (`ros2-client`), as a bridged peer (Zenoh, rosbridge), or as a library embedded in C++ and Python nodes through `cxx`, `cbindgen`, and PyO3. Around ROS, a rich native ecosystem covers geometry (`nalgebra`), kinematics (`k`), physics (`rapier`), inference (`ort`, `candle`, `burn`), logging (`mcap`, `rerun`), and infrastructure (`tokio`, `tracing`, `serde`). The most durable design keeps algorithms in middleware-independent crates with a thin adapter at the edge, uses the type system to encode units, frames, states, and faults, and treats timing, staleness, and shutdown as explicit design concerns. Rust removes whole classes of memory and concurrency bugs, but it does not provide real-time guarantees or functional safety on its own, and the Rust-ROS client ecosystem is still community-driven and changing. Verify client capabilities, API details, and supported distributions against current documentation before committing a project to them.

**Related Topics**

- Rust ownership, borrowing, and lifetimes as the basis for safe hardware and message handling
- Async Rust and safe concurrency with Tokio and structured shutdown
- Rust for embedded firmware (`embedded-hal`, Embassy, RTIC) and micro-ROS interplay
- Zenoh architecture, `rmw_zenoh`, and ROS 2 middleware selection
- `ros2_control` hardware interfaces with Rust backends
- MCAP and Rerun workflows for logging, replay, and debugging
- ONNX model deployment with `ort` and Rust-native inference frameworks
- Real-time Linux (PREEMPT_RT) tuning for Rust control loops
- Cross-compilation and containerized CI for ROS 2 plus Cargo workspaces
- Formal verification and analysis tools for Rust (Kani, Miri, Prusti, Creusot)