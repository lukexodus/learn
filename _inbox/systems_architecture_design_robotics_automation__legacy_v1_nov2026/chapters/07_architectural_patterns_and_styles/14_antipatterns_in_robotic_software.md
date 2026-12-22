## Antipatterns in Robotic Software


### Scope and Definitions

An **antipattern** is a commonly recurring solution to a problem that appears reasonable at first but produces predominantly negative consequences: fragility, unpredictable timing, unsafe behavior, or unmaintainable code. In robotic software (perception, planning, control, actuation, and the middleware that connects them), antipatterns are more costly than in typical enterprise software because faults become **physical**: collisions, damaged hardware, injured people, and lost mission time.

Robotic systems are especially prone to antipatterns for structural reasons:

- **Multi-disciplinary teams**: Controls engineers, ML researchers, mechanical engineers, and software engineers apply different norms to the same codebase.
- **Research-to-product drift**: Prototype code written for a demo is promoted to production without redesign.
- **Hardware coupling and scarcity**: Real robots are expensive and shared, so code is often tested only on hardware, or not tested at all.
- **Mixed timing regimes**: Hard real-time control loops coexist with soft real-time perception and non-real-time planning or UI.
- **Distributed middleware**: Publish-subscribe frameworks (for example ROS 2 over DDS) make it easy to wire components together without design discipline.

**Terminology refresher:**

- **Jitter**: Variation of a periodic event's actual timing around its nominal period.
- **QoS (Quality of Service)**: Middleware policies (reliability, durability, history depth, deadline) that govern message delivery between publishers and subscribers.
- **TF (transform tree)**: A tree of coordinate frame transforms with timestamps, used to relate sensor, body, and world frames.
- **Safe state**: A defined system condition in which the robot poses minimal hazard (for example, drives disabled with brakes engaged).

---

### 1. Antipattern Taxonomy

```mermaid
flowchart TD
    A[Antipatterns in Robotic Software] --> B[Architectural]
    A --> C[Timing and Real-Time]
    A --> D[Data, Frames, and Units]
    A --> E[Safety and Fault Handling]
    A --> F[Behavior and State Management]
    A --> G[Configuration and Deployment]
    A --> H[Testing and Process]

    B --> B1[God Node]
    B --> B2[Topic Soup / Spaghetti Graph]
    B --> B3[Distributed Monolith]
    B --> B4[Hardware Coupling]
    B --> B5[Not-Invented-Here / Wheel Reinvention]

    C --> C1[Blocking in Callbacks]
    C --> C2[Sleep-Based Loops]
    C --> C3[Dynamic Allocation in Hot Path]
    C --> C4[Unbounded Queues]
    C --> C5[Wall-Clock Misuse]

    D --> D1[Magic Numbers and Unit Mismatch]
    D --> D2[Frame Convention Ambiguity]
    D --> D3[Latest-Transform Lookup]
    D --> D4[Euler Angle Abuse]

    E --> E1[Software-Only E-Stop]
    E --> E2[No Command Timeout]
    E --> E3[Trusting Raw Sensors]
    E --> E4[Silent Failure]
    E --> E5[Watchdog Kicked from Timer]

    F --> F1[Flag Soup]
    F --> F2[Implicit Modes]
    F --> F3[Non-Preemptible Actions]

    G --> G1[Parameter Sprawl]
    G --> G2[Works On My Robot]
    G --> G3[Update Without Rollback]

    H --> H1[Hardware-Only Testing]
    H --> H2[No Recording / Observability]
    H --> H3[Tuning in Production]
```

---

### 2. Architectural Antipatterns

#### 2.1 God Node

A single process or node performs perception, state estimation, planning, control, logging, and UI. It grows organically because adding one more feature to an existing node is easier than creating an interface.

**Symptoms**

- One executable with thousands of lines and dozens of parameters.
- A crash in a non-critical feature (for example, visualization) takes down control.
- Impossible to unit test without launching the whole robot stack.
- Any change requires re-validating everything.

**Consequences**: Fault propagation, coupled release cycles, inability to assign different real-time priorities or process isolation to different functions.

**Refactoring**: Split along **rate and criticality boundaries**. Control and safety functions run in a separate high-priority process (or a real-time thread group) from perception and planning. Define narrow, typed interfaces between them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="12">
<title>God Node vs Decomposed Pipeline (svg_diagram)</title>
<text x="360" y="20" text-anchor="middle" font-weight="bold">God Node vs Decomposed Pipeline (svg_diagram)</text>
<text x="130" y="48" text-anchor="middle" font-weight="bold">Antipattern</text>
<rect x="30" y="60" width="200" height="180" rx="8" fill="#fde2e2" stroke="#c0392b" />
<text x="130" y="85" text-anchor="middle" font-weight="bold">robot_node</text>
<text x="130" y="115" text-anchor="middle">camera drivers</text>
<text x="130" y="135" text-anchor="middle">SLAM + planning</text>
<text x="130" y="155" text-anchor="middle">motor control loop</text>
<text x="130" y="175" text-anchor="middle">safety checks</text>
<text x="130" y="195" text-anchor="middle">logging + UI</text>
<text x="130" y="220" text-anchor="middle" fill="#c0392b">one failure = total failure</text>
<text x="510" y="48" text-anchor="middle" font-weight="bold">Decomposed by rate and criticality</text>
<rect x="300" y="60" width="130" height="50" rx="6" fill="#e8f4fd" stroke="#2c7fb8" />
<text x="365" y="90" text-anchor="middle">Perception (30 Hz)</text>
<rect x="300" y="130" width="130" height="50" rx="6" fill="#e8f4fd" stroke="#2c7fb8" />
<text x="365" y="160" text-anchor="middle">Planner (10 Hz)</text>
<rect x="470" y="60" width="130" height="50" rx="6" fill="#e6f7e6" stroke="#2e8b57" />
<text x="535" y="90" text-anchor="middle">Controller (1 kHz)</text>
<rect x="470" y="130" width="130" height="50" rx="6" fill="#fff4d6" stroke="#d68910" />
<text x="535" y="160" text-anchor="middle">Safety Monitor</text>
<rect x="470" y="200" width="130" height="40" rx="6" fill="#f0f0f0" stroke="#777" />
<text x="535" y="225" text-anchor="middle">Logging / UI</text>
<line x1="365" y1="110" x2="365" y2="130" stroke="#333" stroke-width="1.5" />
<line x1="430" y1="155" x2="470" y2="90" stroke="#333" stroke-width="1.5" />
<line x1="535" y1="110" x2="535" y2="130" stroke="#333" stroke-width="1.5" />
<line x1="535" y1="180" x2="535" y2="200" stroke="#333" stroke-width="1.5" stroke-dasharray="4" />
<text x="600" y="270" text-anchor="end" fill="#2e8b57">isolated failure domains</text>
</svg>

#### 2.2 Topic Soup (Spaghetti Graph)

Nodes communicate through dozens of loosely named topics with implicit contracts, circular dependencies, and undocumented message semantics (for example, a generic `/cmd` or `/data` topic, or several publishers writing to the same command topic).

**Symptoms**

- The computation graph visualization is a dense hairball.
- Multiple publishers on a single actuation topic with no arbitration.
- Topic names encode robot-specific assumptions (`/robot1_left_arm_v2_final`).
- Message types reused for unrelated purposes (for example, `Float64MultiArray` for everything).

**Consequences**: Race conditions between publishers, unclear ownership, fragile wiring, and difficulty replacing components.

**Refactoring**

- Define **ownership**: each command channel has exactly one authoritative publisher, with an explicit **command multiplexer** (arbitration by priority, for example teleoperation over autonomy over idle) in front of the actuator.
- Use semantic, typed messages and standard message packages where they exist.
- Use namespaces and remapping rather than embedding robot identity in topic names.

#### 2.3 Distributed Monolith

Components are split into separate processes or machines, but are so tightly coupled (shared assumptions, lockstep startup order, synchronous dependencies) that they must be deployed and versioned together and fail together. The system pays the complexity of distribution without gaining isolation.

**Indicators** [Inference]: Restarting one node requires restarting several others; startup succeeds only in a specific order; a message schema change requires simultaneous edits in many repositories.

**Remedy**: Version interfaces, make nodes tolerant of late or restarting peers (lifecycle-managed nodes, durable/latched configuration topics), and design for graceful degradation.

#### 2.4 Hardware Coupling

Application logic calls vendor SDK functions, register addresses, or device paths directly, so algorithms cannot be run in simulation or on a different platform.

```cpp
// Antipattern: planner directly touches the vendor driver
void Planner::execute(const Path& p) {
    for (auto& wp : p.points) {
        vendor_arm_set_joint(0, wp.q[0]);   // vendor SDK call inside algorithm
        vendor_arm_set_joint(1, wp.q[1]);
        usleep(20000);                      // hidden timing assumption
    }
}
```

```cpp
// Better: depend on an abstract interface; bind implementation at composition time
class JointCommandInterface {
public:
    virtual ~JointCommandInterface() = default;
    virtual bool send(const JointVector& q, rclcpp::Time stamp) = 0;
};

class Planner {
public:
    explicit Planner(std::shared_ptr<JointCommandInterface> out) : out_(std::move(out)) {}
    // algorithm is testable with a fake JointCommandInterface
private:
    std::shared_ptr<JointCommandInterface> out_;
};
```

Frameworks such as `ros2_control` formalize this via hardware interfaces and controllers, so the same controller runs against real hardware, simulation, or mocks.

#### 2.5 Not-Invented-Here and Its Inverse

- **Wheel reinvention**: Custom TF libraries, custom PID, custom message serialization, custom motion planners when mature, tested implementations exist.
- **Uncritical adoption** (the inverse): Pulling in a large framework component for a trivial need, or adopting a package with no maintenance, no tests, and unclear licensing.

**Guideline**: Prefer maintained, widely used components for solved problems (kinematics, transforms, serialization, state estimation infrastructure), and invest custom effort where the system's differentiation lies. Evaluate dependencies for maintenance activity, license compatibility, real-time suitability, and build reproducibility.

---

### 3. Timing and Real-Time Antipatterns

#### 3.1 Blocking Inside Callbacks

Callbacks executed by a single-threaded executor share one thread. Blocking calls (synchronous service requests, file I/O, `sleep`, waiting on a future) stall **every** other callback in that executor, including timers and safety-relevant subscriptions.

```cpp
// Antipattern: synchronous service call inside a callback on a single-threaded executor
void on_trigger(const Trigger::SharedPtr) {
    auto fut = client_->async_send_request(req_);
    auto resp = fut.get();          // blocks the executor thread
                                    // response callback can never run -> deadlock
}
```

```cpp
// Better: asynchronous continuation, or separate callback groups + multi-threaded executor
void on_trigger(const Trigger::SharedPtr) {
    client_->async_send_request(
        req_, [this](rclcpp::Client<Srv>::SharedFuture f) {
            handle_response(f.get());   // runs when the response arrives
        });
}
```

**Key Points**

- Placing client and subscription callbacks in separate callback groups and using a multi-threaded executor can avoid deadlock, but introduces concurrency requiring synchronization of shared state.
- Executor behavior, scheduling semantics, and available real-time-oriented executors vary by ROS 2 distribution [Unverified for any specific version]; consult release documentation.

```python
# Antipattern (rclpy): sleeping in a timer callback
def control_cb(self):
    self.read_sensors()
    time.sleep(0.05)      # blocks the executor; other callbacks starve
    self.write_actuators()
```

#### 3.2 Sleep-Based Loops and Cumulative Drift

Using relative delays to pace a control loop makes the period equal to the delay **plus** execution time, and jitter accumulates.

```cpp
// Antipattern
while (running) {
    do_control_step();
    std::this_thread::sleep_for(std::chrono::milliseconds(10));  // period = 10 ms + exec time
}
```

```cpp
// Better: absolute deadline scheduling on a monotonic clock
auto next = std::chrono::steady_clock::now();
const auto period = std::chrono::milliseconds(10);
while (running) {
    do_control_step();
    next += period;
    std::this_thread::sleep_until(next);   // no cumulative drift
}
```

For hard real-time loops, additional measures are typically required: a real-time kernel (for example PREEMPT_RT on Linux), real-time scheduling policy and priority, CPU affinity, memory locking (`mlockall`), and pre-faulted stacks. Achievable jitter depends on the hardware and kernel configuration and must be measured.

#### 3.3 Assuming a Fixed Time Step

Controllers that hardcode $\Delta t$ ignore actual timing variation. The discrete PID law

$$u[k] = K_p e[k] + K_i \sum_{j=0}^{k} e[j]\,\Delta t_j + K_d \frac{e[k]-e[k-1]}{\Delta t_k}$$

becomes wrong when $\Delta t_k$ deviates from the assumed value; the derivative term is especially sensitive, since a small $\Delta t_k$ inflates it. Measure the actual step using a monotonic clock, guard against $\Delta t_k \le 0$ or unreasonably large values, and filter the derivative term.

```cpp
float PID::step(float ref, float meas, float dt) {
    if (dt <= 1e-6f || dt > max_dt_) { return last_u_; }   // reject invalid timing
    float e = ref - meas;
    integral_ = std::clamp(integral_ + e * dt, -i_max_, i_max_); // anti-windup clamp
    float d_raw = (e - prev_e_) / dt;
    d_filt_ += alpha_ * (d_raw - d_filt_);                       // derivative low-pass
    prev_e_ = e;
    last_u_ = std::clamp(kp_*e + ki_*integral_ + kd_*d_filt_, u_min_, u_max_);
    return last_u_;
}
```

#### 3.4 Latency Blindness

Ignoring end-to-end latency (sensor exposure, driver buffering, serialization, network hop, queue wait, actuator response) degrades stability. A pure time delay $\tau$ in a feedback loop adds phase lag at frequency $\omega$:

$$\phi_{\text{delay}}(\omega) = -\omega\,\tau \quad \text{(radians)}$$

This reduces phase margin at the gain crossover frequency $\omega_c$ by $\omega_c \tau$. A loop that is stable in simulation with zero delay may oscillate on hardware.

**Example**: A velocity loop with crossover $\omega_c = 2\pi \cdot 20\ \text{rad/s} \approx 125.7\ \text{rad/s}$ and an unaccounted 10 ms pipeline delay loses $125.7 \times 0.010 \approx 1.257$ rad, roughly $72^\circ$, of phase margin.

#### 3.5 Unbounded Queues and Backlog Growth

Large or unlimited subscription queues turn a temporary overload into growing latency: the robot acts on stale data, while the system appears healthy because no messages are dropped. **Little's Law** relates the quantities:

$$L = \lambda W$$

where $L$ is the average number of items in the queue, $\lambda$ the arrival rate, and $W$ the average wait time. If a consumer processes slower than the arrival rate, $L$ and $W$ grow without bound.

**Example**: A 30 Hz camera stream feeding a detector that processes 20 frames per second with an unbounded queue accumulates 10 frames per second of backlog. After one minute, the detector operates on images roughly 600 frames (20 seconds) old.

**Remedy**: Use small, bounded history depth, "keep last" semantics for sensor streams, explicit drop policies, staleness checks based on message timestamps, and deadline QoS where supported.

#### 3.6 Dynamic Allocation and Non-Deterministic Calls in the Hot Path

Calling `new`/`malloc`, growing containers, taking non-real-time locks, logging with formatted I/O, or throwing exceptions inside a control loop introduces unbounded latency. Preallocate messages and buffers, reserve container capacity during initialization, use fixed-size structures, use real-time-safe logging (deferred to a low-priority thread), and use priority-inheritance mutexes for unavoidable sharing.

#### 3.7 Wall-Clock Misuse

Using the system (wall) clock for measuring intervals breaks when NTP or an operator adjusts the time.

| Purpose | Appropriate clock |
| --- | --- |
| Measuring durations, loop periods, timeouts | Monotonic clock (`std::chrono::steady_clock`) |
| Correlating data across nodes, sensors, and recordings | ROS/middleware time source, ideally hardware-synchronized (PTP, hardware timestamps) |
| Simulation and log playback | Simulated time (`use_sim_time`), consistently for **all** nodes |
| Human-readable logs and audit | Wall clock (UTC) |

Mixing sim time and wall time in one graph is a common source of "works on the robot, not in simulation" defects.

---

### 4. Data, Frames, and Units Antipatterns

#### 4.1 Magic Numbers and Unit Mismatch

Undocumented constants and implicit units (degrees vs radians, mm vs m, counts vs SI) are among the most damaging defects. Two frequently cited historical cases illustrate the class: the Mars Climate Orbiter loss (1999) is widely attributed to a mismatch between imperial and metric impulse units exchanged between software components, and the Ariane 5 Flight 501 failure (1996) involved reused inertial reference software encountering a numeric conversion overflow under a new flight profile.

```cpp
// Antipattern
double v = raw * 0.0254 * 3.6 / 17.3;   // what units? what gear ratio?
```

```cpp
// Better: named constants with units in the type or name
constexpr double kEncoderCountsPerRev = 4096.0;
constexpr double kGearRatio           = 17.3;
constexpr double kWheelRadiusM        = 0.0762;

double wheel_speed_mps(int32_t counts_per_s) {
    const double motor_rev_s = counts_per_s / kEncoderCountsPerRev;
    const double wheel_rev_s = motor_rev_s / kGearRatio;
    return wheel_rev_s * 2.0 * M_PI * kWheelRadiusM;
}
```

**Remedies**: SI units at all interfaces (a convention that standard robotics message definitions adopt), strong unit types (for example `units`/`Boost.Units`-style libraries), parameter names with unit suffixes, and unit tests on conversions.

#### 4.2 Frame Convention Ambiguity

Confusion about which frame a quantity is expressed in (sensor, body, odom, map, world), axis conventions (for example, x-forward vs z-forward camera optical frames), and handedness produces subtle bugs such as mirrored maps or arms moving in the wrong direction.

**Remedies**

- Name frames and transforms explicitly, for example `T_map_base` (pose of `base` expressed in `map`).
- Adopt and document one convention set for the whole project.
- Validate with a **frame-consistency test**: move the robot by a known amount and check that expected coordinates change in the expected direction.

Transform composition follows

$$T_{A}^{C} = T_{A}^{B}\, T_{B}^{C}$$

and must be applied in the correct order: matrix multiplication is not commutative.

#### 4.3 Latest-Transform Lookup

Querying the most recent available transform (time zero) instead of the transform at the **timestamp of the data** misplaces fast-moving observations. For sensor fusion or point-cloud deskewing, look up the transform at the measurement's acquisition time, with a bounded wait and explicit handling of extrapolation failure.

```cpp
// Antipattern: ignores data timestamp
auto tf = tf_buffer_->lookupTransform("map", cloud.header.frame_id, tf2::TimePointZero);

// Better: transform at acquisition time, with timeout and error handling
try {
    auto tf = tf_buffer_->lookupTransform(
        "map", cloud.header.frame_id, cloud.header.stamp, rclcpp::Duration::from_seconds(0.05));
    // use tf
} catch (const tf2::TransformException& ex) {
    // drop or defer this measurement; do not fabricate a pose
}
```

#### 4.4 Euler Angle Abuse and Angle Wrapping Errors

- Euler representations suffer from gimbal lock and discontinuities; interpolation and averaging are incorrect. Use quaternions (normalized) or rotation matrices for computation, and convert to Euler only for display.
- Angular errors must be wrapped. Naively computing $\theta_r - \theta$ near $\pm\pi$ produces a large spurious error and violent actuation.

$$e_\theta = \operatorname{atan2}\big(\sin(\theta_r - \theta),\ \cos(\theta_r - \theta)\big)$$

- Quaternions accumulate numerical drift; renormalize after integration.

#### 4.5 Trusting Raw Sensor Data

Using measurements without validation: no NaN/Inf checks, no range or rate-of-change limits, no timestamp sanity, no cross-sensor plausibility test, and no handling of frozen or stale values. A stuck sensor that keeps publishing the last value is often indistinguishable from a healthy one unless staleness is explicitly monitored.

---

### 5. Safety and Fault-Handling Antipatterns

#### 5.1 Software-Only Emergency Stop

The emergency stop is implemented solely as a software message or a GPIO read handled by non-real-time code. If that software hangs, the E-stop fails with it. Hazard-relevant stop paths should include hardware-level power or torque removal independent of the main software, designed against applicable functional safety standards (for example ISO 13850 for emergency stop function, ISO 13849-1 and IEC 62061 for safety-related control systems, IEC 61508 as the general framework). Software E-stop signals can complement, but not replace, the hardware chain.

#### 5.2 No Command Timeout (Missing Deadman Behavior)

If the command source (teleoperation link, planner, or network) disappears, the last velocity command remains active and the robot continues moving.

```cpp
// Antipattern: latch last command indefinitely
void on_cmd(const Twist::SharedPtr m) { last_cmd_ = *m; }
void control_step() { apply(last_cmd_); }
```

```cpp
// Better: stale commands decay to a safe output
void on_cmd(const Twist::SharedPtr m) { last_cmd_ = *m; last_cmd_time_ = now_steady(); }
void control_step() {
    if (now_steady() - last_cmd_time_ > cmd_timeout_) {
        apply(Twist{});             // zero velocity / controlled stop
        report_fault(FAULT_CMD_TIMEOUT);
    } else {
        apply(last_cmd_);
    }
}
```

Command timeout is a standard feature of well-designed base controllers; the timeout value must be chosen from the system's stopping distance and worst-case latency.

#### 5.3 Silent Failure and Error Swallowing

Catch-all exception handlers that log and continue, return codes ignored, and drivers that retry forever without reporting. The robot continues in a degraded, unknown condition. Failures should propagate to a supervisor that maps them to defined **degradation policies** (continue, reduce speed, hold position, controlled stop, power removal).

#### 5.4 Watchdog Antipatterns

- **Kicking the hardware watchdog from a periodic timer interrupt**: Keeps kicking even when application tasks are starved or deadlocked.
- **Kicking from one task only**: Does not prove that other critical tasks are alive.
- **Watchdog disabled during development and never re-enabled**.

**Better**: Task-supervised, ideally windowed watchdog. Each critical task reports a checkpoint; a supervisor services the hardware watchdog only when all expected checkpoints arrived within their deadlines.

#### 5.5 Complex Controller Without Independent Monitor

A learned or highly complex planner directly drives actuators with no independent bound checking. The **monitor-actuator (safety bag)** pattern places a simple, verifiable component between the complex controller and the actuators, enforcing limits (velocity, acceleration, workspace, force) and forcing a safe action on violation.

```mermaid
flowchart LR
    S[Sensors] --> C[Complex Planner / Learned Policy]
    S --> M[Simple Verified Safety Monitor]
    C -->|proposed command| M
    M -->|limited and validated command| A[Actuators]
    M -->|violation| SS[Safe State]
```

#### 5.6 Single Point of Failure Without Degradation Path

One localization source, one network link, or one compute node whose loss immobilizes or endangers the robot, with no fallback (for example, dead-reckoning with reduced speed, or a minimal-risk stop). Identify single points of failure with a systematic method such as FMEA or fault tree analysis.

#### 5.7 Actions That Cannot Be Preempted

Long-running behaviors (navigation, grasping) implemented as blocking calls with no cancellation path. When an obstacle appears or an operator intervenes, the system cannot stop the behavior promptly. Every long-running action needs cancellation, feedback, and a timeout, and cancellation itself must be bounded in time.

---

### 6. Behavior and State-Management Antipatterns

#### 6.1 Flag Soup

Robot modes are represented by combinations of independent boolean flags (`is_homed`, `is_running`, `has_fault`, `is_paused`), producing an exponential number of combinations, many of which are unintended.

```cpp
// Antipattern
if (is_running && !has_fault && !is_paused && is_homed) { move(); }
// What if is_running && is_paused && has_fault? Undefined by design.
```

```cpp
// Better: explicit finite state machine with a closed set of states and transitions
enum class Mode { Init, Idle, Homing, Running, Paused, Fault, EStop };

void Supervisor::handle(Event e) {
    switch (mode_) {
        case Mode::Idle:    if (e == Event::Start)  { begin_homing(); mode_ = Mode::Homing; } break;
        case Mode::Homing:  if (e == Event::Homed)  { enable_drive(); mode_ = Mode::Running; }
                            if (e == Event::Fault)  { safe_stop();    mode_ = Mode::Fault;   } break;
        case Mode::Running: if (e == Event::Fault)  { safe_stop();    mode_ = Mode::Fault;   } break;
        // every (state, event) pair has a deliberate policy, including "ignore"
        default: break;
    }
    if (e == Event::EStop) { hard_stop(); mode_ = Mode::EStop; }  // global transition
}
```

Hierarchical state machines and behavior trees reduce duplication when many states share transitions (for example, every operational state reacts identically to E-stop).

#### 6.2 Implicit Modes and Mode Confusion

The robot's behavior depends on hidden state (which controller is active, which map is loaded, which calibration is applied) that is not visible to operators or logs. Expose the current mode, active controllers, and fault status explicitly through a status interface and record transitions with timestamps and causes.

#### 6.3 Behavior Tree Misuse

- Leaf nodes that block instead of returning `RUNNING`.
- Conditions with side effects.
- Blackboard used as unrestricted global state, with unclear key ownership and no schema.
- Tree ticked at a rate inconsistent with the responsiveness required of its reactive branches.

#### 6.4 Multiple Writers to One Actuator

Two or more components (for example a navigation stack and a teleoperation node) both publish commands to the same actuator interface, and the robot alternates between them. Use an explicit arbitration layer with priorities and a defined lockout policy.

---

### 7. Configuration and Deployment Antipatterns

#### 7.1 Parameter Sprawl and Configuration in Code

Hundreds of parameters scattered across launch files, source code constants, and environment variables, with no schema, defaults, ranges, or documentation. Robot-specific values are embedded in code, so each new robot requires forking.

**Remedies**

- Declare parameters with types, ranges, descriptions, and defaults; validate on load and reject invalid configuration at startup (fail fast).
- Separate **platform description** (geometry, kinematics, limits, calibration) from **behavioral tuning**.
- Version configuration together with software, and record the effective configuration in every log or recording.

#### 7.2 Works On My Robot

Software depends on undeclared local state: manually installed libraries, machine-specific device names, udev rules not in version control, calibration files stored only on one computer.

**Remedies**: Reproducible builds (pinned dependencies, containerization or system image tooling), declared hardware setup scripts, and a clean-machine build in continuous integration.

#### 7.3 Uncontrolled Launch Composition

Monolithic launch files with hardcoded startup delays (`sleep 5`) used to enforce ordering. Use lifecycle nodes or readiness checks so components start when their dependencies are ready, and design components to tolerate late or restarted peers.

#### 7.4 QoS Mismatch and Defaults Left Unexamined

Publisher and subscriber QoS policies must be **compatible**. For instance, a subscriber requesting reliable delivery does not connect to a publisher offering only best-effort, and the failure can be silent unless incompatible-QoS events are monitored. Sensor streams typically use best-effort, small-depth profiles; configuration and latched-style data use reliable, transient-local (durable) profiles. Choose QoS deliberately per topic and verify with introspection tools.

#### 7.5 Updates Without Rollback

Over-the-air or manual updates that overwrite the running image without verification, health confirmation, or a fallback. Use dual-bank (A/B) images, signature and integrity verification, post-update health checks, and automatic rollback.

---

### 8. Testing and Process Antipatterns

#### 8.1 Hardware-Only Testing

Every test requires the physical robot, so testing is slow, scarce, and risky. Build a **test pyramid**:

| Level | Scope | Typical tooling |
| --- | --- | --- |
| Unit | Pure algorithms, conversions, state machines | Host-based unit tests with mocked hardware interfaces |
| Component | Single node with simulated inputs | Launch-based tests, recorded data playback |
| Integration | Multi-node pipelines | Simulation (physics engines), software-in-the-loop |
| System | Full robot in controlled environment | Hardware-in-the-loop, staged field tests |

#### 8.2 No Recording or Observability

Failures in the field cannot be diagnosed because no data was recorded. Record sensor inputs, commands, state transitions, faults, configuration, and software version to enable **replay**. Provide health metrics (loop timing, queue depths, dropped messages, CPU load, temperatures) and structured logs.

#### 8.3 Tuning in Production and Parameter Drift

Changing gains and thresholds on the live robot without recording the change, so behavior cannot be reproduced. Treat parameter changes as versioned, reviewed configuration changes.

#### 8.4 Simulation Fidelity Blindness (Reality Gap Neglect)

Two opposing failures: (a) trusting simulation results as proof of real behavior, ignoring unmodeled friction, latency, sensor noise, and contact dynamics; (b) refusing to simulate at all. Use simulation for regression and coverage of hazardous scenarios, and validate its assumptions against measured hardware data. Inject realistic noise, delay, and dropouts into simulation.

#### 8.5 Demo-Driven Development

Features are hardcoded to pass a specific demo (fixed map, fixed object positions, scripted timing). This yields a system that works only in the demonstrated conditions. Maintain a scenario suite covering variations and failure cases, and treat demo code paths as disposable.

#### 8.6 Ignoring Overload and Degraded Behavior

Only the nominal path is tested. Deliberately test: message loss, delayed sensors, CPU saturation, full queues, network partitions, power brownouts, and sensor failure.

---

### 9. Catalog Summary

| Antipattern | Primary risk | Key remedy |
| --- | --- | --- |
| God Node | Fault propagation, untestable | Split by rate and criticality |
| Topic Soup | Race conditions, unclear ownership | Single-owner channels, command arbitration |
| Distributed Monolith | Coupled failures and releases | Versioned interfaces, lifecycle management |
| Hardware Coupling | No simulation, poor portability | Abstract hardware interfaces |
| Blocking in Callbacks | Starvation, deadlock | Async patterns, callback groups |
| Sleep-Based Loops | Drift, jitter | Absolute-deadline scheduling on monotonic clock |
| Fixed $\Delta t$ Assumption | Wrong derivative and integral terms | Measure and validate step time |
| Unbounded Queues | Stale data, hidden latency | Bounded depth, staleness checks |
| Hot-Path Allocation | Unbounded latency | Preallocation, deferred logging |
| Unit and Frame Confusion | Wrong motion, mission loss | SI units, strong types, frame naming |
| Latest-Transform Lookup | Misregistered sensor data | Timestamped lookup |
| Software-Only E-Stop | Hazardous when software hangs | Independent hardware safety chain |
| No Command Timeout | Runaway motion on link loss | Deadman timeout to safe output |
| Watchdog from Timer ISR | Masks task starvation | Task-supervised windowed watchdog |
| Flag Soup | Undefined mode combinations | Explicit finite state machines |
| Parameter Sprawl | Irreproducible behavior | Typed, validated, versioned configuration |
| Hardware-Only Testing | Slow, risky validation | Test pyramid with simulation and replay |
| No Recording | Undiagnosable failures | Continuous recording with configuration and version |

---

### 10. Worked Example: Diagnosing a Mobile Manipulator

**Scenario**: A mobile manipulator's arm occasionally jerks during base motion, and the base sometimes continues driving for a second after the operator link drops.

**Investigation and findings**

| Observation | Root-cause antipattern | Fix |
| --- | --- | --- |
| Jerks correlate with camera-based grasp updates | Blocking image-processing call inside the same executor thread as the arm control timer (blocking in callbacks) | Move perception to a separate process; put the control timer in its own callback group and thread |
| Grasp targets appear offset when the base moves | Latest-transform lookup applied to images with 80 ms acquisition-to-processing delay | Look up transform at image timestamp; bound extrapolation |
| Base drives after link loss | Last `cmd_vel` latched, no timeout | Add command timeout with controlled stop and fault report |
| Stop command occasionally ignored | Two publishers (teleop and navigation) to one command topic | Insert a command multiplexer with priority and lockout |
| Latency grows during long runs | Unbounded image queue with slower detector | Depth-1 keep-last queue and staleness rejection |

**Output**: After refactoring, the control loop runs in an isolated real-time thread group, all command sources pass through a single arbiter and safety monitor, and each fix is covered by a regression test using recorded data and injected faults.

---

### 11. Detection and Refactoring Practices

**Detection techniques**

- **Computation graph review**: Inspect node and topic graphs for hubs (god nodes), cycles, and multiple publishers on actuation topics.
- **Static analysis**: Coding-standard checkers (MISRA-style rule sets for safety-oriented C/C++, `clang-tidy`, `cppcheck`), sanitizers (ASan, UBSan, TSan) in testing, and lint rules that flag blocking calls and `sleep` in callbacks.
- **Timing instrumentation**: Measure period, jitter, execution time, and end-to-end latency; track worst case rather than average. Tools include tracing frameworks (LTTng-based tracing for ROS 2, `cyclictest` for kernel latency), logic analyzer GPIO markers, and cycle counters.
- **Queue and drop monitoring**: Track queue depth, dropped-message counters, and incompatible-QoS events.
- **Fault injection and chaos testing**: Kill nodes, delay or drop messages, corrupt data, and confirm the system reaches a safe state.
- **Code review checklists** covering units, frames, timeouts, ownership of command channels, and failure paths.

**Refactoring recipes**

1. Establish characterization tests (recorded data replay) before changing behavior.
2. Introduce interfaces at hardware and middleware boundaries, then move logic behind them.
3. Extract a component per responsibility, starting with the highest-criticality functions (safety, control).
4. Replace flag combinations with an explicit state machine.
5. Add timeouts, staleness checks, and supervision **before** optimizing performance.
6. Convert magic numbers to documented, validated parameters.

---

### 12. Design Heuristics That Prevent Antipatterns

- **Design for failure first**: Define the safe state and degradation policy before features.
- **One owner per resource**: Each actuator, command channel, and piece of state has one authoritative writer.
- **Bound everything**: Queues, waits, retries, execution time, and memory.
- **Make time explicit**: Timestamp data at acquisition, propagate timestamps, and reason about latency budgets.
- **Separate concerns by rate and criticality**: Isolate real-time control and safety from perception, planning, and UI.
- **Prefer explicit over implicit**: Explicit states, units, frames, QoS, and configuration.
- **Measure, do not assume**: Worst-case timing, jitter, and latency on the target hardware; behavior varies with hardware, kernel, middleware version, and configuration.
- **Keep the safety path simple**: Small, independent, verifiable components guard complex ones.

**Key Points**

- Antipatterns in robotic software are amplified by physical consequences, mixed timing regimes, and interdisciplinary development.
- The most damaging categories are timing (blocking, drift, unbounded latency), safety (missing timeouts, software-only stops, unsupervised complexity), and data semantics (units, frames, timestamps).
- Structural antipatterns (god nodes, topic soup, hardware coupling) make every other defect harder to detect and fix.
- Remedies are largely architectural: explicit ownership, bounded resources, independent safety monitors, explicit state machines, reproducible configuration, and testable interfaces.
- Detection relies on tracing, static analysis, fault injection, and recording; correct behavior must be verified under fault and overload conditions, not only nominal ones.

**Conclusion**

Robotic software fails less from exotic bugs than from ordinary shortcuts (a blocking call, an unchecked unit, a latched command, a shared topic) that interact badly with real time and physical dynamics. Treating timing, ownership, units, frames, and fault handling as first-class architectural concerns, and validating them with measurement and fault injection on target hardware, removes most of these failure modes before they reach the field.

**Related Topics**

- Real-Time Scheduling and Response-Time Analysis
- ROS 2 Executors, Callback Groups, and Real-Time Design
- DDS Quality of Service Configuration
- Functional Safety Standards: IEC 61508, ISO 13849, ISO 10218, ISO 26262
- Fault Tree Analysis and FMEA for Robotic Systems
- Behavior Trees and Hierarchical State Machines
- `ros2_control` and Hardware Abstraction Design
- Simulation, Hardware-in-the-Loop, and Reality Gap Mitigation
- Observability, Tracing, and Data Recording for Robots
- Reproducible Builds, Containerization, and OTA Update Architectures