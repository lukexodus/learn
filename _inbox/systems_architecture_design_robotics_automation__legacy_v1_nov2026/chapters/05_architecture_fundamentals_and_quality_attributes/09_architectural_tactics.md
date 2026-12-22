## Architectural Tactics


### Overview

An architectural tactic is a design decision that influences the achievement of a quality attribute response. Where an architectural pattern (layered, publish-subscribe, blackboard) packages many decisions into a reusable structure that affects several attributes at once, a tactic is a smaller, more focused design move aimed at a single attribute concern. Patterns are typically composed from tactics, and a pattern that improves one attribute usually does so by applying tactics that cost something in another.

Tactics connect quality attribute scenarios to structure. A scenario states a stimulus and a required response measure. The tactic categories tell the architect which stage of the response to influence: preventing, detecting, reacting to, or recovering from the stimulus, or reducing the demand it places on the system. The catalog most widely used comes from the Software Engineering Institute (Bass, Clements, and Kazman), which organizes tactics per attribute. This entry extends that organization to robotics and automation, where physical consequences, hard timing, and hardware-software integration change how each tactic is applied. Catalog contents and category names vary between editions and authors, so teams should define the vocabulary they use.

**Key Points**

- A tactic addresses **one attribute concern**; a pattern bundles many tactics.
- Every tactic has a **cost and side effects** on other attributes. Tactic selection is a tradeoff exercise, not a checklist.
- Tactics are chosen against **prioritized quality attribute scenarios**, not applied by habit.
- Tactic categories map to the **stages of a scenario response**: for example, detect faults, recover from faults, prevent faults.
- Tactics often **combine**. A safety design might use fault detection, independence, and safe-state entry together.
- The effectiveness of a tactic must be **verified** by analysis, measurement, or fault injection, since a tactic that is present but unverified provides only assumed benefit.
- Numerical values in examples are illustrative and must be derived from the actual project.

### Tactics, Patterns, and Scenarios

```mermaid
flowchart LR
    SC[Quality Attribute Scenario] --> TC[Tactic Categories]
    TC --> T[Selected Tactics]
    T --> PT[Architectural Patterns and Structures]
    PT --> IMP[Implementation]
    T -. side effects .-> OTH[Other Quality Attributes]
    OTH -. new scenarios and tradeoffs .-> SC
```

| Concept | Scope | Example |
| --- | --- | --- |
| **Scenario** | A requirement on system response | Stop within 125 ms of a protective field violation |
| **Tactic** | A single design decision influencing the response | Independent safety controller with direct drive shutoff |
| **Pattern** | A packaged structure combining tactics | Monitor-actuator (checker) pattern with watchdog and safe torque off |
| **Implementation** | Concrete components, code, and hardware | Certified safety PLC wired to drive safe-torque-off inputs |

A useful way to select tactics is to read the scenario as a chain (stimulus arrives, system responds, response is measured) and ask which tactic category acts on each link.

### How to Select and Apply Tactics

1. **Take the architecturally significant scenarios** ranked by importance and difficulty.
2. **Identify the response stage** that determines whether the measure is met (for example, detection time versus recovery time).
3. **List candidate tactics** for that stage from the relevant attribute catalog.
4. **Estimate the effect** of each candidate on the response measure through analysis, budgets, or a prototype.
5. **Identify side effects** on other attributes (latency, cost, complexity, security, verifiability).
6. **Choose a combination** and record the decision and alternatives rejected in an architectural decision record.
7. **Verify** with tests, fault injection, or analysis, and monitor in operation.

A simple, heuristic way to compare candidates is a weighted score across attributes:

$$\text{Score}(t) = \sum_{k} w_k \cdot e_k(t)$$

where $w_k$ is the weight of attribute $k$ (from scenario priority) and $e_k(t)$ is the estimated effect of tactic $t$ on that attribute, positive for benefit and negative for harm. [Inference] This is a discussion aid; ordinal estimates do not support rigorous arithmetic, and the weighted score should not replace engineering judgment or evidence.

### Availability Tactics

Availability tactics keep faults from becoming failures, or bound the impact of failures. They fall into three groups.

| Group | Tactic | Description | Robotics Example |
| --- | --- | --- | --- |
| **Detect faults** | Heartbeat | Component periodically signals liveness | Navigation node publishes a status message at a fixed rate |
|  | Ping/echo | Monitor sends a request and expects a timely response | Fleet server probes the robot connection |
|  | Monitor / watchdog | Independent timer or process detects stalls | Hardware watchdog resets the controller on missed kick |
|  | Timestamp and sequencing | Detect stale, lost, or reordered data | Discard pose messages older than a staleness limit |
|  | Sanity and plausibility checking | Check that values are reasonable | Reject joint positions outside physical range |
|  | Voting | Compare redundant outputs | 2-out-of-3 comparison of position estimates |
|  | Self-test | Component tests itself on start or periodically | Encoder self-diagnostics at power-up |
|  | Exception detection | Detect deviations from expected execution | Trap on unexpected controller state |
| **Recover from faults (preparation and repair)** | Active redundancy | Redundant units all process inputs; one output is used | Dual localization pipelines running in parallel |
|  | Passive redundancy | Standby receives state updates and takes over on failure | Warm standby planner |
|  | Spare | Cold standby brought into service | Spare robot or controller swapped in |
|  | Rollback | Revert to a previous known good state | Restore last valid configuration or software version |
|  | Retry | Repeat an operation assuming a transient fault | Re-request a dropped sensor frame |
|  | Ignore faulty behavior | Discard input from a suspect source | Ignore an outlier sensor reading |
|  | Degradation | Continue with reduced function | Reduced speed with a single working sensor |
|  | Reconfiguration | Reassign responsibilities to healthy resources | Redistribute tasks after a robot fault |
| **Recover from faults (reintroduction)** | Shadow operation | Run a repaired unit in parallel before reinstating | Restarted node observes before taking over |
|  | State resynchronization | Bring restored unit up to date | Sync map and pose to a restarted localizer |
|  | Escalating restart | Restart at increasing scope | Process restart, then module reboot, then full reboot |
| **Prevent faults** | Removal from service | Take a component out before failure | Predictive maintenance on wearing drives |
|  | Transactions | Make operations atomic | Atomic configuration updates |
|  | Predictive model | Estimate component health from data | Bearing vibration trend analysis |
|  | Increase competence set | Widen the range of conditions handled | Handle sensor saturation explicitly |

For a set of components in parallel where the system works if at least one works, and each is independent with availability $A_c$:

$$A_{sys} = 1 - (1 - A_c)^n$$

This assumes independent failures and perfect, instantaneous failover. Common-cause failures and imperfect switchover reduce real availability, and the voters and switches that redundancy adds are themselves failure points.

For a repairable system:

$$A = \frac{MTBF}{MTBF + MTTR}$$

which shows that reducing recovery time (fast restart, hot-swappable modules, automatic recovery) can be more cost-effective than extending time between failures.

**Example**

Scenario: primary localization stops publishing pose; the robot must continue at reduced speed with takeover in 1 s (illustrative).

- Detect: heartbeat with a 100 ms period, declaring loss after two misses.
- Recover: passive redundancy with a warm standby localizer receiving sensor data.
- Degrade: speed limit reduced while only one estimator is trusted.
- Reintroduce: shadow operation and state resynchronization before restoring the primary.

### Performance and Latency Tactics

Performance tactics reduce the time or resources needed to respond, control demand, or manage how contention is resolved.

| Group | Tactic | Description | Robotics Example |
| --- | --- | --- | --- |
| **Control resource demand** | Manage sampling rate | Sample or publish only as often as needed | Lower camera rate when robot is stationary |
|  | Limit event response | Queue or drop events beyond a rate | Bound the message rate from a chatty sensor |
|  | Prioritize events | Serve critical events first | Safety messages outrank telemetry |
|  | Reduce computational overhead | Simplify processing on critical paths | Fixed-size buffers, downsampled point clouds |
|  | Bound execution times | Limit iterations and data-dependent work | Cap planner iterations per cycle |
|  | Increase resource efficiency | Improve algorithms | More efficient collision checking |
| **Manage resources** | Increase resources | Faster hardware, accelerators | GPU or NPU for inference |
|  | Introduce concurrency | Parallelize independent work | Pipeline perception stages |
|  | Maintain multiple copies of computations | Replicate work to reduce contention | Parallel planners for different goals |
|  | Maintain multiple copies of data | Cache or replicate data | Local map cache on each robot |
|  | Bound queue sizes | Prevent unbounded waiting | Fixed-depth message queues |
|  | Schedule resources | Deliberate allocation and ordering | CPU core isolation for control loops |
| **Arbitrate resources** | Fixed-priority scheduling | Static priorities such as rate-monotonic | Higher priority for faster control loops |
|  | Dynamic-priority scheduling | Priorities from deadlines | Earliest deadline first |
|  | Priority inheritance / ceiling | Limit priority inversion | Real-time mutex protocols |
|  | Static scheduling | Time-triggered fixed schedule | Cyclic executive for servo loops |

A useful end-to-end budget check is

$$T_{e2e} = T_{sample} + T_{transport} + T_{process} + T_{queue} + T_{actuate} \le T_{req}$$

and for fixed-priority preemptive scheduling, the worst-case response time of task $i$ can be computed iteratively:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

where $C_i$ is the worst-case execution time, $B_i$ the blocking time, and $hp(i)$ the set of higher-priority tasks. The result is valid only if the execution-time bounds and scheduling model reflect real behavior on the target platform.

**Example: rate decoupling tactic**

A planner with variable 20 to 80 ms compute time feeds a 1 kHz servo loop. A trajectory interpolator with a bounded buffer sits between them, so the controller always has a valid setpoint even when planning is late. This tactic trades added latency and a staleness policy for timing determinism.

```mermaid
flowchart LR
    PLN[Planner: variable timing] -- waypoints --> BUF[(Bounded Buffer)]
    BUF --> INT[Trajectory Interpolator: fixed period]
    INT --> CTL[Servo Control Loop: 1 kHz]
    CTL --> ACT[Actuators]
    INT -. staleness exceeded .-> FS[Hold or safe stop]
```

### Safety Tactics

Safety tactics are not part of a single universally agreed catalog, and the groupings below synthesize practice from functional safety standards and dependability literature. They follow the hazard chain: avoid hazards where possible, detect them, contain their effects, and reach a safe state.

| Group | Tactic | Description | Robotics Example |
| --- | --- | --- | --- |
| **Hazard avoidance and reduction** | Inherent safe design | Remove or reduce the hazard by design | Limit force, speed, and payload by mechanical design |
|  | Operational limits | Restrict speed, force, and workspace | Speed and separation monitoring, force limiting |
|  | Simplicity | Keep safety functions small and verifiable | Safety logic in a small certified controller |
| **Hazard detection** | Sensing for hazard conditions | Detect human presence or unsafe states | Safety laser scanner, light curtain |
|  | Diagnostics and monitoring | Detect faults in safety functions | Encoder plausibility checks, test pulses |
|  | Redundant channels with comparison | Detect disagreement | Dual-channel input with cross-check |
| **Containment and independence** | Separation of safety and non-safety | Prevent non-safety faults from affecting safety functions | Separate safety controller and processor |
|  | Diverse redundancy | Independent implementations to reduce common cause | Different sensing principles or software teams |
|  | Monitor-actuator (checker) | Simple monitor constrains a complex controller | Safety monitor limits planner outputs |
|  | Runtime assurance (simplex) | Complex controller inside a verified envelope with a simple backup | Certified fallback controller takes over outside the envelope |
|  | Isolation and partitioning | Contain faults in memory, time, and resources | Hypervisor or memory-protected partitions |
| **Reaction and safe state** | Safe state entry | Move to a state with no unacceptable risk | Safe torque off with brakes applied |
|  | Fail-safe design | Loss of power or signal leads to safe state | Spring-applied, power-released brakes |
|  | Graceful degradation | Reduce capability instead of failing unsafely | Reduced speed with limited sensing |
|  | Controlled restart rules | Prevent hazardous automatic restart | Operator acknowledgement and verified clear zone |
| **Verification support** | Proof testing | Periodically verify protective functions | Scheduled stop-function tests |
|  | Logging for incident analysis | Record safety-relevant events | Black-box recorder |

The choice between redundant safety architectures illustrates the safety-availability tension:

| Architecture | Behavior | Tradeoff |
| --- | --- | --- |
| 1oo2 | Either channel can trigger the safe action | Safer against dangerous failure, more spurious trips |
| 2oo2 | Both channels must agree to act | Fewer spurious trips, less safe against dangerous failure |
| 2oo3 | Majority vote among three channels | Balances safety and availability, higher cost and complexity |

For 2oo3 with identical, independent channels of reliability $R$:

$$R_{2oo3} = 3R^2 - 2R^3$$

assuming a reliable voter and independent failures.

Stopping distance for a mobile platform is often estimated as

$$d_{stop} = v \cdot t_{react} + \frac{v^2}{2a}$$

where $v$ is speed, $t_{react}$ is total reaction time, and $a$ is the guaranteed deceleration. The formula assumes constant deceleration on a known surface. Required protective distances and constants for real designs come from applicable standards (for example ISO 13855, ISO 10218, ISO/TS 15066), whose current editions and applicability should be confirmed for the product and jurisdiction.

**Example**

Scenario: robot stops within 125 ms of a protective field violation, independent of the planner (illustrative).

- Independence: safety scanner wired to a dedicated safety controller.
- Safe state: the safety controller commands safe torque off directly at the drive.
- Containment: the planner is treated as untrusted with respect to the stop function.
- Verification: timing measurement across the detection-to-halt chain and fault injection on the main computer.

### Modifiability Tactics

| Group | Tactic | Description | Robotics Example |
| --- | --- | --- | --- |
| **Increase cohesion** | Split module | Separate responsibilities that change for different reasons | Split trajectory generation from servo control |
|  | Redistribute responsibilities | Move behavior to where it belongs | Unit conversion inside the hardware abstraction layer |
| **Reduce coupling** | Encapsulation | Explicit interface hiding internals | Expose `move_to(pose)` rather than joint commands |
|  | Use an intermediary | Mediator between modules | Adapter between planner and vendor drivers |
|  | Restrict dependencies | Limit which modules may use which | Planning may not call drivers directly |
|  | Abstract common services | Factor shared functions | Shared coordinate transform library |
|  | Refactor | Restructure without behavior change | Remove duplicated kinematics |
| **Defer binding** | Configuration and parameters | Bind at startup or runtime | Controller gains, speed limits |
|  | Plug-ins and dependency injection | Choose implementations at deployment | Select grasp planner by configuration |
|  | Publish-subscribe | Bind producers and consumers at runtime | Topic-based sensor distribution |
|  | Runtime registration | Components announce capabilities | Recognize a hot-swapped tool |
|  | Polymorphism | Substitute implementations behind an interface | Multiple planner backends |

The main cost driver is the number of elements affected by a change. A planning heuristic for change cost is

$$C_{change} = \sum_{m \in M_{affected}} \left(c_{modify}(m) + c_{test}(m) + c_{integrate}(m)\right) + c_{verify}$$

Later binding increases flexibility but usually reduces verifiability and performance, so hard real-time and safety code typically binds early while mission logic and perception plug-ins bind later.

### Portability and Interoperability Tactics

| Tactic | Description | Robotics Example |
| --- | --- | --- |
| Platform abstraction layer | Wrap OS, threading, timing, and I/O | Thin portability layer over real-time OS calls |
| Hardware abstraction layer | Standardize device access | Common `Camera` and `Arm` interfaces |
| Isolate platform-specific code | Confine to identified modules | Vendor SDK use limited to driver classes |
| Standard interfaces and formats | Prefer open standards | ROS 2 message definitions, OPC UA, ONNX |
| Containerization and reproducible builds | Capture dependencies and environment | Pinned toolchain images |
| Multi-target continuous integration | Build and test on each supported platform | x86 and ARM pipelines |
| Discovery and adapters | Connect to heterogeneous systems | VDA 5050 adapter for fleet interoperability |
| Interface versioning | Evolve interfaces compatibly | Semantic versioning of message schemas |

Portability of function does not guarantee portability of behavior. Timing, floating-point results, accelerator operator support, and safety certification can all change on a new platform, so validation must be repeated on the target.

### Testability Tactics

| Group | Tactic | Description | Robotics Example |
| --- | --- | --- | --- |
| **Control and observe state** | Specialized test interfaces | Set or inspect state through test access | Diagnostic service to read controller state |
|  | Record and playback | Capture and replay inputs | Replay recorded sensor streams into perception |
|  | Localize state storage | Keep state in identifiable places | Single owner of the world model |
|  | Abstract data sources | Swap real inputs for test inputs | Camera interface backed by files or simulator |
|  | Sandbox | Isolate from real effects | Planner with simulated arm |
|  | Executable assertions | Runtime invariant checks | Assert joint commands within limits |
| **Limit complexity** | Limit structural complexity | Reduce dependencies and cycles | Enforced layering |
|  | Limit nondeterminism | Reduce unpredictable behavior | Seeded random generators, deterministic executors in test mode |
|  | Control the clock | Inject a time source | Simulated clock in tests |

**Example: dependency injection and clock control**

```python
from abc import ABC, abstractmethod

class RangeSensor(ABC):
    @abstractmethod
    def read(self) -> float: ...

class ObstacleMonitor:
    def __init__(self, sensor: RangeSensor, stop_distance_m: float):
        self._sensor = sensor
        self._stop_distance_m = stop_distance_m

    def should_stop(self) -> bool:
        return self._sensor.read() < self._stop_distance_m

class FakeSensor(RangeSensor):
    def __init__(self, value: float):
        self.value = value
    def read(self) -> float:
        return self.value

def test_stops_when_obstacle_close():
    assert ObstacleMonitor(FakeSensor(0.3), 0.5).should_stop()
```

The monitor depends on an abstraction, so tests control its input without hardware. Test hooks and fault injection must be removed or strongly protected in production builds.

### Observability and Maintainability Tactics

| Tactic | Description | Robotics Example |
| --- | --- | --- |
| Structured logging | Machine-parseable fields and stable event codes | JSON events with component and mission ID |
| Common timebase | Synchronized clocks, hardware timestamps | PTP-synchronized sensors and compute |
| Correlation identifiers | Link related events | Mission ID across all components |
| Health monitoring | Heartbeats and diagnostic aggregation | Per-component status levels |
| Event-triggered recording | Ring buffer saved on a trigger | Save the last 60 seconds on emergency stop |
| Black-box recorder | Protected record of critical data | Retained inputs and decisions around incidents |
| Runtime introspection | Query live state and parameters | Read configuration from a running robot |
| Model observability | Log model version, inputs, confidence | Record low-confidence detections |
| Line-replaceable units | Swappable modules with standard interfaces | Drive module replaced with common tools |
| Self-identifying modules | Modules carry serial and calibration data | Automatic parameter load after replacement |
| Safe over-the-air updates | Signed artifacts, staged rollout, rollback | Canary deployment with automatic revert |
| Predictive maintenance | Condition-based service scheduling | Motor current and vibration trending |

Instrumentation has costs in timing, bandwidth, storage, security, and privacy, so logging in real-time loops is typically handed to lower-priority threads through bounded queues, and overhead is measured against a defined budget. Repair time decomposes as

$$MTTR = T_{detect} + T_{diagnose} + T_{access} + T_{repair} + T_{verify}$$

and observability tactics shorten detection and diagnosis, serviceable design shortens access and repair, and testability shortens verification.

### Security Tactics

| Group | Tactic | Description | Robotics Example |
| --- | --- | --- | --- |
| **Detect attacks** | Intrusion detection | Monitor traffic and behavior for anomalies | Anomaly detection on the robot network |
|  | Message and service verification | Check integrity and origin | Signed commands and updates |
| **Resist attacks** | Authenticate and authorize actors | Establish identity and permissions | Role-based access for operators and service |
|  | Limit access | Restrict interfaces and exposure | Network segmentation, closed unused ports |
|  | Encrypt data | Protect confidentiality and integrity in transit and at rest | TLS between robot and fleet server |
|  | Limit exposure | Reduce attack surface | Disable debug interfaces in production |
|  | Change default settings | Remove known credentials | Force credential change at commissioning |
|  | Secure boot and code signing | Ensure only trusted software runs | Signed firmware images |
| **React to attacks** | Revoke access | Remove compromised credentials | Certificate revocation |
|  | Lock computer | Limit function after suspicious events | Degrade to safe mode |
|  | Inform actors | Notify operators and responders | Alert to security operations |
| **Recover from attacks** | Restore and audit | Return to a trusted state and keep an audit trail | Reflash to signed image, retain logs |

Security tactics interact with safety and performance. Authentication and encryption add processing and latency, and a compromised non-safety component must not be able to defeat safety functions.

### Tactics for Learned Components

Learned perception and planning components add data-dependent behavior that conventional tactics do not bound. The following tactics apply across attributes.

| Attribute Concern | Tactic | Description |
| --- | --- | --- |
| Safety | Bound consequence, not model | Place a simple, verifiable safety layer between learned output and actuators |
| Safety | Operational design domain enforcement | Detect when inputs leave the validated domain and degrade |
| Availability | Diverse redundancy | Cross-check learned output with a conventional or different-modality estimator |
| Performance | Fixed input shapes and preloaded models | Reduce inference latency variation |
| Modifiability | Model as versioned artifact | Fixed input/output contract with a validation gate before release |
| Testability | Frozen evaluation sets and slice testing | Regression comparison across conditions and model versions |
| Observability | Log model version, inputs, and calibrated confidence | Enable offline reproduction of decisions |
| Maintainability | Drift monitoring and retraining triggers | Detect degradation and plan updates |

[Inference] Confidence and drift estimators can themselves be unreliable under distribution shift, so they should be treated as prompts for investigation and independent safeguards, not as guarantees of correct behavior.

### Interaction and Conflicts Among Tactics

Tactics rarely act alone, and each one shifts other attributes.

| Tactic | Benefit | Typical Side Effect |
| --- | --- | --- |
| Redundancy | Availability, fault tolerance | Cost, complexity, new failure points (voters, sync links) |
| Encapsulation and abstraction layers | Modifiability, portability | Latency, hidden low-level features |
| Encryption and authentication | Security | Latency, compute load, key management effort |
| Logging and tracing | Observability, maintainability | Jitter, bandwidth, storage, privacy exposure |
| Diagnostics and self-tests | Safety, reliability | Nuisance faults, reduced availability |
| Plug-in architectures | Extensibility | Attack surface, timing unpredictability, verification burden |
| Time-triggered scheduling | Determinism | Reduced flexibility |
| Dynamic reconfiguration | Availability, adaptability | Harder verification and timing analysis |
| Fail-safe stop behavior | Safety | Lower availability and throughput |
| Batching | Throughput | Increased per-item latency |
| Test hooks and fault injection | Testability | Security and safety risk if left in production |
| Frequent updates | Maintainability, security patching | Certification and regression evidence burden |

```mermaid
flowchart TD
    R[Redundancy] -->|improves| A[Availability]
    R -->|raises| C[Cost and Complexity]
    L[Abstraction Layers] -->|improves| M[Modifiability and Portability]
    L -->|adds| LAT[Latency]
    E[Encryption] -->|improves| S[Security]
    E -->|adds| LAT
    D[Diagnostics] -->|improves| SF[Safety]
    D -->|may reduce| A
    LOG[Logging] -->|improves| O[Observability]
    LOG -->|adds| JIT[Jitter and Bandwidth Load]
```

Such conflicts should be resolved through stakeholder priorities and evidence, and recorded in architectural decision records with the alternatives considered.

### Combining Tactics into Patterns

Common robotic architectural patterns are compositions of tactics.

| Pattern | Constituent Tactics |
| --- | --- |
| Layered with hardware abstraction | Encapsulation, restrict dependencies, abstract data sources, isolate platform-specific code |
| Monitor-actuator (checker) | Separation of safety and non-safety, monitoring, safe state entry, simplicity |
| Simplex / runtime assurance | Monitor, verified envelope, fallback controller, safe state entry |
| Hot/warm standby | Active or passive redundancy, heartbeat, state resynchronization, shadow operation |
| Publish-subscribe with QoS | Intermediary, defer binding, bound queue sizes, prioritize events, timestamp and sequencing |
| Plug-in architecture | Defer binding, encapsulation, polymorphism, conformance testing |
| Time-triggered architecture | Static scheduling, bound execution times, limit nondeterminism |
| Record-and-replay pipeline | Record and playback, common timebase, limit nondeterminism, abstract data sources |
| Staged OTA update | Transactions, rollback, health monitoring, escalating restart, signed artifacts |

```mermaid
flowchart LR
    subgraph Non-Safety Domain
        PLN[Planner and Perception]
        CTL[Main Motion Controller]
    end
    subgraph Safety Domain
        MON[Safety Monitor]
        STO[Safe Torque Off]
    end
    SCAN[Safety Scanner] --> MON
    ENC[Encoders] --> CTL
    ENC --> MON
    PLN --> CTL
    CTL --> DRV[Drives]
    MON -- limits --> CTL
    MON --> STO
    STO --> DRV
```

This diagram shows a monitor-actuator pattern assembled from separation, monitoring, independent sensing, and safe-state entry tactics.

### Worked Example: From Scenarios to Tactics for a Collaborative Pick-and-Place Cell

**Example**

**Context (illustrative):** A collaborative cell uses a vision-guided arm to pick parts from a moving conveyor and place them into trays, with an operator working nearby.

**Prioritized scenarios**

| ID | Scenario Summary | Attribute | Importance | Difficulty |
| --- | --- | --- | --- | --- |
| S-1 | Person enters zone: protective stop within 125 ms | Safety | H | H |
| S-2 | Servo loop latency 250 µs, jitter 20 µs | Performance | H | H |
| S-3 | Camera dropout: continue at reduced speed, detect within 200 ms | Availability | H | M |
| S-4 | Swap camera vendor in 2 person-weeks | Modifiability | M | M |
| S-5 | Diagnose unexplained stop remotely within 1 hour | Observability | M | H |
| S-6 | Reject unauthenticated motion commands | Security | H | M |

**Tactic selection**

| Scenario | Tactics Selected | Side Effects and Costs |
| --- | --- | --- |
| S-1 | Independent safety controller, safety scanner on safety domain, direct safe torque off, planner treated as untrusted, proof testing | Added hardware cost, interface to maintain, spurious stops |
| S-2 | Real-time control on dedicated controller, static scheduling, bounded execution time, no allocation or logging in loop, rate decoupling buffer | Reduced flexibility, added setpoint latency |
| S-3 | Heartbeat and plausibility monitoring, diverse fallback to depth-only perception, degradation with speed policy, event logging | Lower throughput in degraded mode |
| S-4 | Hardware abstraction layer with `Camera` interface, driver plug-ins, conformance test suite | Indirection, effort to design the interface |
| S-5 | Event-triggered ring-buffer recording, structured logs with mission IDs, synchronized timestamps, version stamping | Storage and bandwidth budget, privacy controls |
| S-6 | Authentication and authorization, signed commands, network segmentation, disabled debug interfaces | Commissioning effort, minor latency |

**Conflicts identified and resolutions**

- S-1 and availability: 1oo2 stop logic increases spurious trips; the team accepts this for the protective function and mitigates nuisance stops through better zone configuration.
- S-2 and S-5: logging must not disturb the control loop, so recording runs on a lower-priority thread with a bounded queue and overhead is measured on target.
- S-4 and S-2: the abstraction layer stays out of the control loop path; it applies to perception and higher layers only.
- S-6 and S-5: remote diagnostic access uses the same authentication mechanisms and cannot alter safety limits.

**Verification**

- Measure the full detection-to-halt chain and inject faults into the main computer while exercising the stop path.
- Measure control loop jitter with recording enabled and disabled on the target hardware.
- Inject camera dropout and confirm detection time, fallback behavior, and speed policy.
- Swap the camera driver behind the interface and run the unchanged regression suite.
- Run an incident drill in which an emergency stop is reproduced from recorded data.
- Perform penetration tests against the command interface.

All values in this example are illustrative and must be derived from the hazard analysis, applicable standards, and operating conditions of the actual product.

### Evaluating Tactic Effectiveness

| Question | Method |
| --- | --- |
| Does the tactic actually improve the response measure? | Measurement on target hardware, timing analysis, fault injection |
| Is it independent of the failure it should guard against? | Common-cause analysis, diversity assessment |
| What does it cost other attributes? | Budgets, overhead measurement, tradeoff review |
| Does it hold under realistic conditions? | Stress, soak, and hardware-in-the-loop tests |
| Does it continue to hold after change? | Regression tests and architecture fitness checks in continuous integration |
| Are its assumptions still valid in operation? | Monitoring, field data, incident review |

Architecture evaluation methods such as ATAM use scenarios to expose sensitivity points, tradeoff points, and risks. A sensitivity point is an element or decision to which a response measure is highly sensitive; a tradeoff point is a decision that affects more than one attribute in opposite ways. Tactic decisions frequently appear as tradeoff points.

### Common Pitfalls

- Choosing tactics without a driving scenario, resulting in complexity with no demonstrated benefit.
- Applying a tactic and assuming its effect without measurement or fault injection.
- Assuming redundancy yields independence while ignoring shared power, software, and environment.
- Replicating identical software in redundant channels and expecting protection against design defects.
- Adding monitors, voters, or switches that become single points of failure.
- Ignoring the side effects of a tactic on latency, cost, security, or verifiability.
- Placing abstraction layers or logging inside hard real-time paths without measuring overhead.
- Leaving test hooks, fault injection, or debug interfaces enabled in production.
- Deferring binding for safety-critical decisions where verifiability matters more than flexibility.
- Relying on a learned component's confidence output as the only safeguard.
- Treating a pattern name as proof that the underlying tactics were applied and verified.
- Failing to record tradeoff decisions and rejected alternatives.
- Letting tactics erode over time as changes bypass layers, checks, and isolation.
- Optimizing one attribute's tactics in isolation and discovering conflicts late.

### Conclusion

Architectural tactics are the design decisions through which an architect makes a quality attribute scenario achievable. Each attribute has a family of tactics organized around the stages of a response: for availability, detect, recover, and prevent; for performance, control demand, manage resources, and arbitrate; for modifiability, increase cohesion, reduce coupling, and defer binding; for safety, avoid, detect, contain, and reach a safe state; and analogous groupings for testability, observability, maintainability, portability, and security. Learned components require additional tactics that bound consequences and monitor behavior, since their internal logic cannot be exhaustively specified. Because every tactic carries costs and side effects, selection is a tradeoff activity grounded in prioritized scenarios, quantified with budgets and analysis, recorded in decision records, and verified through measurement, fault injection, and operational monitoring. Patterns are compositions of tactics, and credible architectures show both which tactics were chosen and the evidence that they work.

**Related Topics**

- Quality attribute scenarios and utility trees
- Architectural patterns and styles as compositions of tactics
- Architecture Tradeoff Analysis Method (ATAM) and sensitivity and tradeoff points
- Attribute-driven design (ADD)
- Fault tolerance patterns: redundancy, voting, and diverse design
- Real-time scheduling and timing analysis
- Runtime assurance and safety monitor architectures
- Security architecture and threat modeling for robotic systems
- Architectural decision records and tradeoff documentation
- Fault injection and verification of tactic effectiveness