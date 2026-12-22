## Language Selection Criteria and Polyglot Systems


Robotics and automation systems rarely fit a single programming language. A typical product spans microcontroller firmware, real-time control loops, perception and planning, simulation, cloud fleet services, operator interfaces, and build and deployment tooling, each with different constraints on timing, memory, safety, productivity, and ecosystem. **Language selection** is the practice of choosing a language per component using explicit, weighted criteria. A **polyglot system** is one whose components are written in multiple languages and communicate through well-defined interfaces. Ratings, performance characteristics, library availability, and tool maturity change over time and vary by platform, so treat the comparisons below as general guidance and verify them against your target hardware, toolchain versions, and project requirements.

### Why Language Choice Matters in Robotics

**Key Points**

- **Timing behavior:** Garbage collection pauses, dynamic allocation, and interpreter overhead affect whether a component can meet deadlines.
- **Resource limits:** A microcontroller with 64 KB of RAM constrains language and runtime choices very differently from a Jetson-class computer.
- **Safety and certification:** Regulated domains (industrial machinery, medical, automotive) may require coding standards, qualified toolchains, or specific process evidence.
- **Ecosystem fit:** Robotics middleware, vendor SDKs, drivers, and algorithm libraries often exist in only some languages.
- **Team and lifecycle:** Hiring, onboarding, maintainability, and long-term support often outweigh raw performance for non-critical components.
- **Cost of mistakes:** Memory-safety defects in a motion controller can cause physical harm, which raises the value of languages and practices that prevent them.

### The Layered Structure of a Robotic System

```mermaid
flowchart TD
    subgraph Cloud["Cloud / Fleet Layer"]
        A1[Fleet services: Go / Java / Python / TypeScript]
        A2[Data pipelines and ML training: Python]
    end
    subgraph Ops["Operator Layer"]
        B1[Web UI: TypeScript]
        B2[Desktop tools: C++ / Qt / Python]
    end
    subgraph Onboard["Onboard Compute Layer"]
        C1[Perception, planning, SLAM: C++ / Python]
        C2[Behavior logic: Python / C++ / behavior trees]
        C3[Middleware: ROS 2 / DDS / Zenoh]
    end
    subgraph Rt["Real-Time Control Layer"]
        D1[Motion control loops: C / C++ / Rust / Ada]
        D2[RTOS tasks]
    end
    subgraph Fw["Firmware Layer"]
        E1[MCU drivers, motor drives, safety I/O: C / Rust]
    end
    A1 --> C3
    B1 --> A1
    C3 --> D1
    D1 --> E1
```

**Key Points**

- Requirements tighten toward the bottom of the stack (determinism, footprint, safety) and relax toward the top (productivity, iteration speed).
- The right language at one layer is frequently the wrong language at another.
- Component boundaries (process, network, or bus) are where polyglot integration decisions are made.

### Language Selection Criteria

#### Core Evaluation Dimensions

| Criterion | Questions to ask |
| --- | --- |
| Timing determinism | Is there a hard or soft deadline? Is a garbage collector or JIT acceptable? |
| Resource footprint | What are the Flash, RAM, and CPU limits? Is a runtime or interpreter affordable? |
| Hardware access | Are register-level access, DMA, or interrupt handling required? |
| Safety and correctness | Does the component affect physical safety? Are memory safety and static analysis needed? |
| Certification and standards | Do MISRA C/C++, IEC 61508, ISO 26262, IEC 62304, or similar apply? |
| Ecosystem and libraries | Do mature drivers, math, vision, or middleware bindings exist? |
| Toolchain and platform support | Is there a compiler or interpreter for the target architecture, with debugging and profiling? |
| Concurrency model | Does the language support the required threading, async, or actor model? |
| Developer productivity | How fast can the team prototype, test, and refactor? |
| Team expertise and hiring | Can the team maintain it for the product's lifetime? |
| Interoperability | How easily does it call or expose C ABIs, gRPC, ROS 2 interfaces? |
| Longevity and governance | Is the language stable, standardized, and widely supported? |
| Licensing | Do compiler, runtime, and library licenses fit the product model? |

#### Weighted Decision Matrix

A weighted scoring model makes trade-offs explicit and auditable. For candidate language $j$ with criterion weights $w_i$ (where $\sum_i w_i = 1$) and scores $s_{ij}$:

$$S_j = \sum_{i=1}^{n} w_i \, s_{ij}$$

**Example:** choosing a language for a mobile-robot perception node (illustrative weights and scores, not benchmark data).

| Criterion | Weight | C++ | Python | Rust |
| --- | --- | --- | --- | --- |
| Runtime performance | 0.30 | 5 | 2 | 5 |
| Library ecosystem (vision, ROS 2) | 0.30 | 5 | 5 | 3 |
| Productivity | 0.20 | 3 | 5 | 3 |
| Memory safety | 0.10 | 2 | 4 | 5 |
| Team expertise | 0.10 | 4 | 5 | 2 |

Computing $S_{\text{C++}} = 0.30(5) + 0.30(5) + 0.20(3) + 0.10(2) + 0.10(4) = 4.2$, $S_{\text{Python}} = 0.30(2) + 0.30(5) + 0.20(5) + 0.10(4) + 0.10(5) = 4.0$, and $S_{\text{Rust}} = 0.30(5) + 0.30(3) + 0.20(3) + 0.10(5) + 0.10(2) = 3.7$.

```python
WEIGHTS = {"performance": 0.30, "ecosystem": 0.30, "productivity": 0.20,
           "safety": 0.10, "team": 0.10}

SCORES = {
    "C++":    {"performance": 5, "ecosystem": 5, "productivity": 3, "safety": 2, "team": 4},
    "Python": {"performance": 2, "ecosystem": 5, "productivity": 5, "safety": 4, "team": 5},
    "Rust":   {"performance": 5, "ecosystem": 3, "productivity": 3, "safety": 5, "team": 2},
}

def weighted_score(scores: dict[str, int]) -> float:
    assert abs(sum(WEIGHTS.values()) - 1.0) < 1e-9
    return sum(WEIGHTS[k] * scores[k] for k in WEIGHTS)

for lang, s in sorted(SCORES.items(), key=lambda kv: -weighted_score(kv[1])):
    print(f"{lang:8s} {weighted_score(s):.2f}")
```

**Key Points**

- The matrix is a discussion tool, not an oracle; the result is sensitive to weights, so run a sensitivity analysis by varying them.
- Treat hard constraints as **gates** (pass/fail) before scoring: if a language cannot target the MCU or meet a certification requirement, it is eliminated regardless of score.
- Record the decision, weights, and rationale in an architecture decision record (ADR).

```mermaid
flowchart TD
    A[New component] --> B{Hard real-time or safety-critical?}
    B -->|Yes| C{Constrained MCU / no OS?}
    C -->|Yes| D[C, Rust, or Ada/SPARK; static allocation]
    C -->|No| E[C++, Rust, or Ada on RTOS / PREEMPT_RT]
    B -->|No| F{Performance-sensitive?}
    F -->|Yes| G[C++ or Rust; Python only with native extensions]
    F -->|No| H{Cloud, UI, or scripting?}
    H -->|Cloud service| I[Go, Java/Kotlin, Python, TypeScript]
    H -->|Operator UI| J[TypeScript / web]
    H -->|Prototyping, analysis, glue| K[Python, MATLAB, shell]
```

### Comparative Profile of Common Languages

| Language | Typical roles | Strengths | Limitations |
| --- | --- | --- | --- |
| C | MCU firmware, drivers, RTOS code | Minimal runtime, universal toolchain support, direct hardware access | Manual memory management, undefined behavior risks |
| C++ | Real-time control, perception, ROS 2 nodes, planners | Zero-overhead abstractions, huge robotics ecosystem, RAII | Complexity, unsafe memory operations, long build times |
| Rust | Firmware, safety-conscious systems, networking | Memory safety without GC, strong concurrency guarantees | Steeper learning curve, smaller vendor and ROS ecosystem, certification tooling still maturing |
| Ada / SPARK | Safety-critical control, aerospace | Strong typing, contracts, formal verification (SPARK) | Small community, fewer robotics libraries |
| Python | Prototyping, ML, ROS 2 scripting, tooling, tests | Productivity, scientific and ML ecosystem | Slower execution, GIL constraints, unsuitable for hard real-time |
| Java / Kotlin | Enterprise backends, Android apps, FRC-style robotics | Mature ecosystem, tooling | GC pauses, heavier runtime |
| Go | Fleet services, gateways, agents, CLIs | Simple concurrency, static binaries, cloud ecosystem | GC, limited fit for hard real-time |
| TypeScript | Operator UIs, dashboards, Node.js gateways | Type-safe web development, rich UI ecosystem | No real-time guarantees, runtime type erasure |
| MATLAB / Simulink | Control design, simulation, code generation | Integrated toolboxes, model-based design | Commercial licensing, needs a deployment path |
| IEC 61131-3 (ST, LD, FBD) | PLC programming | Industry standard for factory automation, technician familiarity | Vendor-specific extensions, limited general-purpose capability |
| Shell / Make / CMake | Build, deployment, orchestration | Glue and automation | Weak data handling and portability |
| Lua / embedded scripting | Behavior scripting, configurable logic | Small footprint, easy embedding | Limited tooling and typing |
| C# | Unity simulation, Windows tooling, some industrial software | Productivity, .NET ecosystem | GC, platform considerations for embedded use |
| Julia | Numerical research, optimization | High-performance numerics | Smaller robotics ecosystem, startup latency |

Language positioning shifts as ecosystems evolve; for example, Rust adoption in embedded and robotics has grown, but library breadth and vendor SDK support vary by target, and [Inference] its role in certified safety systems will depend on toolchain qualification progress.

### Recommended Language by Component

| Component | Common choices | Rationale |
| --- | --- | --- |
| MCU firmware (motor drivers, sensor front-ends) | C, Rust, C++ (restricted subset) | Determinism, small footprint, vendor SDK support |
| Hard real-time control loop | C, C++, Ada, Rust | No unpredictable pauses, bounded execution time |
| Safety functions (safe torque off logic, interlocks) | Certified PLC/safety controllers, C with MISRA, Ada/SPARK | Standards compliance, verifiability |
| Perception and SLAM | C++, Python with native extensions, CUDA | Throughput, library availability |
| Motion planning | C++ (with Python bindings) | Performance plus scriptability |
| Behavior and task logic | Python, C++, behavior trees, state machines | Iteration speed, readability |
| Simulation and analysis | Python, MATLAB, C++, C# (Unity) | Tooling and visualization |
| Fleet and cloud services | Go, Java/Kotlin, Python, TypeScript, Rust | Concurrency, deployment ecosystems |
| Operator interfaces | TypeScript, Qt (C++/QML), Python | Cross-platform UI, rapid iteration |
| Build and deployment | Shell, Python, CMake, Make | Ubiquity and glue capability |
| Factory PLC logic | IEC 61131-3 | Industry practice, maintainability by controls engineers |

### Polyglot System Architecture

A polyglot system is workable when components communicate through **language-neutral contracts** rather than language-specific internals.

```mermaid
flowchart LR
    subgraph MCU["MCU (C / Rust)"]
        F1[Motor control]
    end
    subgraph SBC["Onboard computer"]
        P1[Perception node: C++]
        P2[Planner node: C++]
        P3[Behavior node: Python]
        BUS[(ROS 2 / DDS)]
    end
    subgraph Cloud["Cloud"]
        G1[Fleet API: Go]
        G2[Analytics: Python]
    end
    subgraph Web["Browser"]
        W1[Operator UI: TypeScript]
    end
    F1 <-->|CAN / UART / micro-ROS + framing| BUS
    P1 --> BUS
    P2 --> BUS
    P3 --> BUS
    BUS <-->|MQTT / gRPC| G1
    G1 --> G2
    W1 <-->|WebSocket / HTTPS| G1
```

**Key Points**

- Each boundary should have a versioned, documented interface: message schema, timing expectations, error semantics, and authentication.
- Place language boundaries where responsibilities already separate (across processes or hardware), not inside tight inner loops.
- Fewer languages reduce cognitive load and toolchain maintenance; add a language only when it removes a concrete constraint or delivers clear value.

### Integration Mechanisms

| Mechanism | Boundary type | Typical use | Considerations |
| --- | --- | --- | --- |
| Process + IPC (pipes, Unix sockets, shared memory) | Inter-process | Isolate components, mix languages on one host | Serialization cost, lifecycle management |
| Message middleware (ROS 2, DDS, Zenoh, MQTT, NATS) | Inter-process / network | Robot software graphs, telemetry | QoS configuration, schema evolution |
| RPC (gRPC, Thrift) | Network | Typed service-to-service calls, streaming | Code generation, versioning |
| REST / WebSocket + JSON | Network | Web clients, simple integrations | Weak typing without schemas, verbosity |
| Fieldbus / serial (CAN, EtherCAT, Modbus, UART) | Hardware | MCU and drive communication | Framing, CRC, timing |
| Foreign Function Interface (C ABI) | In-process | Calling native libraries from Python, Rust, Go, Java, etc. | Ownership, lifetimes, threading, error handling |
| Language bindings (pybind11, nanobind, PyO3, cgo, JNI, N-API) | In-process | Wrapping native code for scripting languages | Build complexity, ABI stability |
| WebAssembly | In-process sandbox | Portable plugins, browser-side compute | Runtime support, host interface design |
| Code generation from models | Build time | Simulink, Protobuf, IDL to multiple languages | Toolchain versioning, generated-code review |

#### Schema-First Interface Definition

Defining messages once and generating code for each language keeps components consistent.

```plaintext
syntax = "proto3";
package robot.v1;

message JointCommand {
  uint32 seq          = 1;
  int64  stamp_ns     = 2;
  repeated double position_rad = 3;
  double max_velocity_rad_s    = 4;
}

message JointState {
  int64  stamp_ns     = 1;
  repeated double position_rad = 2;
  repeated double velocity_rad_s = 3;
  repeated double effort_nm    = 4;
}
```

```plaintext
# Generate bindings for several languages from one schema (tool names vary by setup)
protoc --cpp_out=gen/cpp --python_out=gen/py --go_out=gen/go robot.proto
```

ROS 2 offers an analogous mechanism: `.msg`, `.srv`, and `.action` interface files are compiled into C++, Python, and other client-library types by the build system.

```plaintext
# robot_interfaces/msg/JointCommand.msg
uint32 seq
builtin_interfaces/Time stamp
float64[] position_rad
float64 max_velocity_rad_s
```

**Key Points**

- Use explicit units in field names (`position_rad`, `velocity_rad_s`) and document coordinate frames.
- Evolve schemas additively (new fields, never reused numbers) and keep a compatibility policy.
- Include sequence numbers and timestamps so consumers can detect loss, reordering, and staleness.

### Mixing Languages in ROS 2

ROS 2 supports multiple client libraries; `rclcpp` (C++) and `rclpy` (Python) are the primary ones, with others (such as `rclrs` for Rust) maintained by the community or as separate projects, and their maturity varies by distribution.

```python
# Python behavior node subscribing to output of a C++ perception node
import rclpy
from rclpy.node import Node
from geometry_msgs.msg import PoseStamped

class Behavior(Node):
    def __init__(self):
        super().__init__("behavior")
        self.create_subscription(PoseStamped, "/target_pose", self.on_target, 10)

    def on_target(self, msg: PoseStamped) -> None:
        self.get_logger().info(f"target x={msg.pose.position.x:.2f}")

def main():
    rclpy.init()
    rclpy.spin(Behavior())

if __name__ == "__main__":
    main()
```

```cpp
// C++ node publishing the same topic
#include <rclcpp/rclcpp.hpp>
#include <geometry_msgs/msg/pose_stamped.hpp>

class Perception : public rclcpp::Node {
public:
  Perception() : Node("perception") {
    pub_ = create_publisher<geometry_msgs::msg::PoseStamped>("/target_pose", 10);
    timer_ = create_wall_timer(std::chrono::milliseconds(100), [this] {
      geometry_msgs::msg::PoseStamped m;
      m.header.stamp = now();
      m.pose.position.x = 1.0;
      pub_->publish(m);
    });
  }
private:
  rclcpp::Publisher<geometry_msgs::msg::PoseStamped>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
};
```

**Key Points**

- Performance-critical paths (image processing, point-cloud filtering, control) are typically C++ nodes; orchestration and experimentation are typically Python nodes.
- Cross-language messages are serialized (unless intra-process C++ zero-copy paths apply), so avoid streaming large data through Python nodes needlessly.
- Behavior differs by ROS 2 distribution, RMW implementation, and QoS settings; verify in your environment.

### Native Extensions and FFI

A common polyglot pattern is a **C or C++ core** with bindings for scripting languages.

#### Exposing C++ to Python with pybind11

```cpp
#include <pybind11/pybind11.h>
#include <pybind11/numpy.h>
namespace py = pybind11;

double path_length(py::array_t<double, py::array::c_style | py::array::forcecast> pts) {
    auto r = pts.unchecked<2>();          // shape (N, 2)
    double total = 0.0;
    for (py::ssize_t i = 1; i < r.shape(0); ++i) {
        double dx = r(i, 0) - r(i - 1, 0);
        double dy = r(i, 1) - r(i - 1, 1);
        total += std::sqrt(dx * dx + dy * dy);
    }
    return total;
}

PYBIND11_MODULE(fastpath, m) {
    m.def("path_length", &path_length, "Length of a 2-D polyline");
}
```

```python
import numpy as np
import fastpath
print(fastpath.path_length(np.array([[0, 0], [3, 4], [6, 8]], dtype=float)))  # 10.0
```

#### C ABI as the Lowest Common Denominator

```c
/* motor_api.h - stable C interface usable from C++, Python (ctypes/cffi),
   Rust (extern "C"), Go (cgo), Java (JNI/Panama), and others */
#ifdef __cplusplus
extern "C" {
#endif

typedef struct motor_handle motor_handle_t;

motor_handle_t *motor_open(const char *device);
int  motor_set_velocity(motor_handle_t *h, double rad_s);   /* 0 on success */
void motor_close(motor_handle_t *h);

#ifdef __cplusplus
}
#endif
```

```python
import ctypes
lib = ctypes.CDLL("libmotor.so")
lib.motor_open.restype = ctypes.c_void_p
lib.motor_open.argtypes = [ctypes.c_char_p]
lib.motor_set_velocity.argtypes = [ctypes.c_void_p, ctypes.c_double]
h = lib.motor_open(b"/dev/ttyUSB0")
lib.motor_set_velocity(h, 1.5)
```

```rust
// Rust binding to the same C API
use std::ffi::CString;
use std::os::raw::{c_char, c_double, c_int};

#[repr(C)] pub struct MotorHandle { _private: [u8; 0] }

extern "C" {
    fn motor_open(device: *const c_char) -> *mut MotorHandle;
    fn motor_set_velocity(h: *mut MotorHandle, rad_s: c_double) -> c_int;
    fn motor_close(h: *mut MotorHandle);
}

fn main() {
    let dev = CString::new("/dev/ttyUSB0").unwrap();
    unsafe {
        let h = motor_open(dev.as_ptr());
        if !h.is_null() {
            motor_set_velocity(h, 1.5);
            motor_close(h);
        }
    }
}
```

**Key Points**

- C++ ABIs (name mangling, standard-library layouts, exceptions) are not stable across compilers; expose a **C ABI** at long-lived boundaries.
- Define **ownership** clearly: who allocates and frees each buffer, and which thread may call which function.
- Never let exceptions or panics cross an FFI boundary; catch and convert them to error codes.
- `unsafe` blocks in Rust and `ctypes` calls in Python bypass language safety guarantees, so keep them thin and well tested.
- Python's Global Interpreter Lock (GIL) limits multithreaded parallelism for pure-Python code; native extensions can release it. Free-threaded Python builds exist in recent releases, but ecosystem compatibility varies.

### Real-Time Boundaries and Latency Budgets

Language boundaries add latency and jitter. A control pipeline's end-to-end latency is the sum of stage latencies:

$$L_{\text{total}} = \sum_{k=1}^{n} \left( t_{\text{compute},k} + t_{\text{serialize},k} + t_{\text{transport},k} \right)$$

Budget each stage against the loop period $T = 1/f$; for a 1 kHz control loop, $T = 1$ ms, which is generally beyond what a garbage-collected or interpreted component on a general-purpose OS can guarantee.

| Loop | Typical rate | Common placement |
| --- | --- | --- |
| Current/torque control | 10–50 kHz | Motor-driver MCU or FPGA (C, Rust, HDL) |
| Joint position/velocity control | 1 kHz and up | RTOS or PREEMPT_RT Linux (C/C++/Rust/Ada) |
| Whole-body or Cartesian control | 100 Hz–1 kHz | C++ on real-time-configured Linux |
| Local planning / obstacle avoidance | 10–50 Hz | C++ (possibly Python bindings) |
| Global planning, behavior | 0.1–10 Hz | Python or C++ |
| Fleet coordination | Seconds to minutes | Go, Python, Java, TypeScript |

Rates are illustrative and vary by robot type and application.

**Key Points**

- Keep the innermost real-time loop within **one language and one execution context**; cross boundaries at slower rates.
- The robot must remain safe if any higher-level, non-real-time, or cloud component stalls, crashes, or disconnects (watchdogs, command timeouts, safe-state defaults).
- Measure latency and jitter on target hardware with tracing tools rather than relying on language reputation.

### Build, Dependency, and Toolchain Management in Polyglot Repositories

```plaintext
robot-platform/
├── firmware/            (C / Rust; arm-none-eabi toolchain, CMake or Cargo)
├── ros_ws/src/          (C++ and Python packages; colcon + ament)
├── services/fleet-api/  (Go modules)
├── web/operator-ui/     (TypeScript; pnpm workspaces)
├── proto/               (shared .proto schemas)
├── tools/               (shell, Python scripts)
├── docker/              (per-component build images)
└── .github/workflows/   (CI matrix by component)
```

| Concern | Practice |
| --- | --- |
| Build orchestration | Per-language native builders wrapped by Make/Just, or a unified system such as Bazel, Buck2, or Pants for larger monorepos |
| Dependency pinning | `Cargo.lock`, `go.sum`, `package-lock.json`/`pnpm-lock.yaml`, `requirements` with hashes, vcpkg/Conan manifests |
| Reproducible environments | Container images, dev containers, Nix |
| Shared schemas | Single source of truth in `proto/` or `interfaces/`, code generated in CI |
| CI | Matrix jobs per component, cached toolchains, cross-compilation, hardware-in-the-loop stages |
| Versioning | Interface versions tracked separately from component versions; compatibility tests across versions |
| Supply chain | Vulnerability scanning per ecosystem, SBOM generation, artifact signing |

**Key Points**

- Every added language multiplies toolchains, linters, security scanners, and onboarding effort.
- Contract tests (verifying that producers and consumers agree on schemas and behavior) catch cross-language drift early.
- Prefer a single formatter and linter per language, enforced in CI.

### Testing Across Language Boundaries

```python
# Integration test: launch C++ node, verify Python client sees expected messages
import subprocess, time, pytest, rclpy
from geometry_msgs.msg import PoseStamped

@pytest.fixture
def perception_proc():
    p = subprocess.Popen(["ros2", "run", "perception_pkg", "perception_node"])
    time.sleep(2.0)                     # simplistic; prefer readiness checks in real suites
    yield p
    p.terminate(); p.wait(timeout=5)

def test_pose_published(perception_proc):
    rclpy.init()
    node = rclpy.create_node("test_listener")
    received = []
    node.create_subscription(PoseStamped, "/target_pose", received.append, 10)
    end = time.time() + 5.0
    while time.time() < end and not received:
        rclpy.spin_once(node, timeout_sec=0.1)
    rclpy.shutdown()
    assert received, "no pose received"
```

**Key Points**

- Test each component in isolation with fakes for its neighbors, then test integrated behavior.
- Use **golden files** or recorded message logs (for example MCAP or rosbag) for replay-based regression tests across languages.
- Property-based and fuzz testing are especially valuable at parsing boundaries (serial frames, network messages).
- Run sanitizers (ASan, UBSan, TSan) on native code exercised by higher-level language tests.

### Safety, Certification, and Language Subsets

Safety-related development commonly restricts a language to a well-defined subset and enforces it with tools.

| Language | Common guidance / standards | Notes |
| --- | --- | --- |
| C | MISRA C, CERT C | Widely used in automotive and industrial firmware |
| C++ | MISRA C++, AUTOSAR C++14 guidelines (superseded by the MISRA C++:2023 direction), C++ Core Guidelines | Guideline editions and applicability change; confirm current versions |
| Ada / SPARK | Language-level contracts, formal proof | Used in high-assurance domains |
| Rust | Emerging safety-critical guidance and qualified toolchain efforts | [Unverified] Certification-readiness varies by standard, integrity level, and toolchain vendor; check current availability |
| IEC 61131-3 | Vendor PLC safety runtimes | Safety-rated controllers use certified runtimes and function blocks |
| Python / TypeScript / Go | Generally not used for safety-rated functions | Use for supervisory, non-safety-rated layers |

**Key Points**

- Functional safety standards (for example IEC 61508, ISO 13849, ISO 10218, ISO 26262, IEC 62304) constrain **processes and evidence**, not only languages.
- A safety architecture typically separates a small, verified safety kernel or certified hardware from a larger, non-certified application layer, with clear freedom-from-interference arguments.
- Do not place certified safety functions in a component that shares fate with an uncertified polyglot stack.

### Organizational and Team Factors

**Key Points**

- **Skills coverage:** Each language in production needs at least two engineers able to maintain it (bus-factor mitigation).
- **Onboarding cost:** Estimate time for a new hire to become productive in each stack.
- **Standardization:** Define an approved-language list per layer and require an ADR for exceptions.
- **Ownership:** Assign clear component owners, with interface owners responsible for schemas and compatibility policy.
- **Hiring market and community:** A larger community usually means better libraries, answers, and tools; weigh against fit for purpose.
- **Vendor lock-in:** Vendor SDKs and proprietary toolchains (some PLC and MCU ecosystems, MATLAB-generated code) constrain migration.
- **Cost of rewriting:** Prototype languages that become production languages (a common Python-prototype-to-production path) should be planned for; decide early which components will be rewritten or hardened.

### Architecture Decision Record Template

```plaintext
# ADR-014: Language for Grasp Planner

Status: Accepted
Date: <date>

## Context
Planner must produce trajectories at ≥20 Hz on a Jetson-class device,
integrate with ROS 2, and use the Eigen and OMPL libraries.

## Options Considered
1. C++17
2. Python + NumPy
3. Rust

## Decision Drivers
Latency budget, library availability, team expertise, maintainability

## Decision
C++17 core with Python bindings (pybind11) for experiment scripting.

## Consequences
+ Meets latency budget; direct library access
+ Scripting flexibility for researchers
- Longer build times; memory-safety diligence required (sanitizers in CI)
- Two-language maintenance for the planner package

## Review Trigger
Revisit if Rust bindings for OMPL-equivalent planners mature, or the latency
budget changes.
```

### Migration and Evolution Strategies

- **Strangler pattern:** Replace a component behind a stable interface incrementally rather than rewriting everything.
- **Wrap before rewriting:** Expose the legacy component through a C ABI or message interface, then substitute the implementation.
- **Shadow mode:** Run the new implementation alongside the old and compare outputs before switching.
- **Feature flags and staged rollout:** Enable the new component for a subset of robots first.
- **Keep golden test data:** Recorded inputs and expected outputs make rewrites verifiable.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Choosing by fashion or familiarity alone | Mismatch with constraints | Use explicit criteria and gates |
| Too many languages | Toolchain sprawl, fragmented expertise | Approved-language list, ADRs |
| Language boundary inside a tight loop | Latency, jitter, ownership bugs | Keep loops within one language and process |
| Unversioned interfaces | Silent incompatibility between components | Schema-first design, compatibility tests |
| Assuming Python performance is enough for hot paths | Missed deadlines | Profile; move hot spots to native code |
| Unmanaged memory ownership across FFI | Leaks, use-after-free | Documented ownership, thin FFI layers, sanitizers |
| Real-time work on a non-real-time OS configuration | Unbounded latency | RTOS or tuned real-time Linux, measure jitter |
| Prototype code shipped as production | Fragility and technical debt | Plan hardening or rewrite milestones |
| Ignoring long-term support | Abandoned dependencies | Evaluate governance, release history, and bus factor |
| Uncoordinated dependency updates across languages | Broken builds | Pinned lockfiles, CI matrix, automated update review |

### Best Practices Checklist

- Define hard constraints (timing, memory, certification, platform) first and use them as gates.
- Score remaining candidates with a weighted matrix and record the rationale in an ADR.
- Choose languages per layer; keep the real-time control path in as few languages as possible.
- Connect components through language-neutral, versioned contracts (ROS 2 interfaces, Protobuf, C ABI).
- Keep FFI layers thin, with explicit ownership and error conversion; never propagate exceptions across boundaries.
- Budget latency per stage and measure on target hardware.
- Keep safety functions in certified hardware or verified components isolated from general-purpose software.
- Limit the approved language set and ensure team coverage for each.
- Automate multi-language builds, linting, contract tests, and security scans in CI.
- Plan the path from prototype to production, and revisit decisions when requirements change.

**Conclusion**

Language selection in robotics and automation is an engineering trade-off analysis, not a preference contest. Hard constraints such as determinism, footprint, hardware access, and certification narrow the field; ecosystem, productivity, and team factors then guide the choice among the remaining candidates. Because different layers of a robotic system impose different constraints, most real systems are polyglot: C, C++, Rust, or Ada near the hardware; C++ and Python in onboard perception, planning, and behavior; Go, Java, Python, or TypeScript in fleet and operator layers; and shell, CMake, and CI tooling holding the whole thing together. Polyglot systems succeed when boundaries follow natural separations, interfaces are explicit and versioned, real-time loops stay within a single execution context, safety functions remain isolated and verified, and the number of languages is kept as small as the requirements allow. Language capabilities, ecosystem maturity, and standards guidance evolve continuously and should be re-verified against current documentation when making project decisions.

**Related Topics**

- Architecture Decision Records and Technology Radar Practices
- Protocol Buffers, IDL Design, and Schema Evolution
- ROS 2 Client Libraries (rclcpp, rclpy, rclrs) and Interface Generation
- FFI Design: pybind11, PyO3, cgo, JNI, and the C ABI
- Real-Time Linux (PREEMPT_RT) and Latency Measurement
- Functional Safety Standards (IEC 61508, ISO 13849, ISO 10218) and Language Subsets
- Monorepo Build Systems (Bazel, Buck2, Pants)
- WebAssembly as a Portable Plugin Runtime
- Contract Testing and Cross-Language Integration Testing
- Migration Patterns: Strangler Fig, Shadow Mode, and Staged Rollouts