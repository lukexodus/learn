## Architectural Drivers and Quality Attribute Scenarios


### Overview

Software architecture is shaped by a small set of forces that carry disproportionate influence over structural decisions. These forces are called **architectural drivers** (also called *architecturally significant requirements*, or ASRs). In robotics and automation systems, where software controls physical actuators, ingests high-rate sensor streams, and operates under safety and real-time constraints, identifying these drivers early is the difference between an architecture that fits its mission and one that must be rewritten after the first field deployment.

A **Quality Attribute Scenario (QAS)** is a structured, testable, six-part statement that turns a vague quality wish ("the robot should be fast and safe") into a concrete, measurable requirement that architects can design against and evaluate.

**Key Points**

- Architectural drivers are the requirements, constraints, and business goals that most strongly influence architecture; not all requirements are drivers.
- Functional requirements say *what* the system does; quality attributes describe *how well* it does it. Architecture is determined primarily by quality attributes and constraints.
- A quality attribute scenario has six parts: source, stimulus, artifact, environment, response, and response measure.
- Scenarios are prioritized (commonly by business importance and technical difficulty) so that effort concentrates on the few that truly shape the design.
- Utility trees organize scenarios hierarchically and support tradeoff analysis methods such as ATAM.

---

### Part 1: Architectural Drivers

#### 1.1 Definition

An architectural driver is any requirement, constraint, or goal that, if changed, would likely force a significant change in the architecture. Most systems have between roughly 5 and 15 genuine drivers, although the exact count varies by project.

#### 1.2 Categories of Drivers

| Category | Description | Robotics/Automation Example |
| --- | --- | --- |
| **Functional requirements** (architecturally significant subset) | Behaviors that demand specific structures or interactions | Closed-loop visual servoing requires camera-to-controller data path |
| **Quality attribute requirements** | Measurable qualities such as latency, availability, safety | Emergency stop must halt motion within a fixed time bound |
| **Technical constraints** | Mandated technologies, hardware, or standards | Must run on an ARM-based embedded controller under a real-time OS |
| **Business constraints** | Cost, schedule, team skills, licensing, market timing | Product must ship on existing PLC hardware to hit a cost target |
| **Regulatory/compliance constraints** | Legal and safety standards | Conformance to functional-safety standards such as ISO 13849 or IEC 61508 |

#### 1.3 Why Not Every Requirement Is a Driver

Consider two requirements for a warehouse robot:

1. "The operator UI shall display battery percentage." This is functional, easily localized to one component, and changing it rarely reshapes the system.
2. "The robot shall detect a human in its safety zone and stop within 100 ms." This constrains sensor selection, scheduling, communication paths, redundancy, and process isolation. It is a driver.

**Key Points**

- Test for significance: *Would relaxing or changing this requirement allow a substantially simpler or different architecture?* If yes, it is likely a driver.
- Drivers often conflict (for example, performance versus safety redundancy), which is why explicit prioritization is required.

#### 1.4 Sources for Eliciting Drivers

- **Stakeholder interviews**: operators, safety officers, maintenance engineers, product owners.
- **Business case and mission documents**: fleet size, uptime targets, time-to-market.
- **Regulatory and standards documents**: safety integrity levels, electromagnetic compatibility, cybersecurity baselines.
- **Existing systems**: legacy PLC logic, existing fieldbus (EtherCAT, CAN, PROFINET), reused perception stacks.
- **Operational context**: factory floor conditions, network reliability, human-robot interaction zones.
- **Workshops**: quality attribute workshops (QAW) and architecture-focused elicitation sessions.

---

### Part 2: Quality Attributes in Robotics and Automation

Common quality attributes and how they typically manifest in this domain:

| Quality Attribute | Typical Concern in Robotics & Automation |
| --- | --- |
| **Performance / Real-time** | Control loop period, sensor-to-actuator latency, jitter, throughput of point cloud processing |
| **Availability** | Uptime of a production line; graceful behavior on sensor or node failure |
| **Safety** | Preventing harm to people and equipment; safe-state entry on faults |
| **Reliability** | Mean time between failures; correctness of repeated task execution |
| **Modifiability** | Ease of adding a new gripper, sensor, or task type |
| **Interoperability** | Integration with MES/ERP, fleet managers, third-party hardware |
| **Testability** | Ability to test with simulation and hardware-in-the-loop |
| **Security** | Protection of robot commands, OTA updates, and telemetry |
| **Deployability** | Safe rollout of updates to a fleet; rollback |
| **Energy efficiency** | Battery life for mobile robots |
| **Observability** | Logging, tracing, and diagnostics for field debugging |
| **Portability** | Running across hardware variants and OS/middleware versions |

Note that safety is often treated as a distinct, higher-priority attribute in robotics rather than a sub-case of reliability, because its failure consequences are physical.

---

### Part 3: The Quality Attribute Scenario

#### 3.1 The Six Parts

A scenario is expressed with six elements:

1. **Source of stimulus**: the entity (human, system, environment) that generates the stimulus.
2. **Stimulus**: the condition or event that the system must respond to.
3. **Artifact**: the part of the system that is stimulated (a component, subsystem, or the whole system).
4. **Environment**: the conditions under which the stimulus occurs (normal operation, degraded mode, startup, overload).
5. **Response**: the activity that occurs as a result of the stimulus.
6. **Response measure**: the quantifiable criterion by which the response is judged.

The response measure is what makes the scenario testable. Without it, the scenario is merely a wish.

#### 3.2 Structure Diagram

```mermaid
flowchart LR
    S[Source of Stimulus] --> ST[Stimulus]
    ST --> A[Artifact]
    E[Environment] -.context.-> A
    A --> R[Response]
    R --> M[Response Measure]
```

#### 3.3 General Scenario vs Concrete Scenario

- A **general scenario** is a template for a quality attribute, independent of any system (for example, "an external event arrives at a component during normal operation and is processed within a time bound").
- A **concrete scenario** binds the template to a specific system with real numbers and named components.

Architects typically begin from general scenarios (a catalog per quality attribute) and specialize them.

#### 3.4 Writing Guidelines

- Use **one stimulus and one response** per scenario. Split compound statements.
- Make the response measure **numeric** wherever possible (time, percentage, count, probability).
- Name the artifact precisely (for example, "motion controller node", not "the system").
- State the environment explicitly, since a 50 ms deadline in normal mode may be a 200 ms deadline in degraded mode.
- Avoid solution words ("using a watchdog") inside the scenario; describe the outcome, not the mechanism.

**Key Points**

- Bad: "The system should respond quickly to obstacles."
- Good: Fully specified with all six parts, as demonstrated below.

---

### Part 4: Worked Scenarios for Robotics and Automation

#### 4.1 Performance Scenario

| Part | Value |
| --- | --- |
| Source | LiDAR sensor driver |
| Stimulus | Publishes a 3D scan at 20 Hz |
| Artifact | Obstacle detection pipeline |
| Environment | Normal operation, robot moving at up to 1.5 m/s |
| Response | Pipeline produces an obstacle map and publishes it to the planner |
| Response Measure | End-to-end latency from scan timestamp to map publication ≤ 40 ms at the 99th percentile |

#### 4.2 Safety Scenario

| Part | Value |
| --- | --- |
| Source | Human operator entering the safety zone |
| Stimulus | Breaks the light curtain beam |
| Artifact | Safety controller and motor drive stack |
| Environment | Robot arm executing a task at full speed |
| Response | Arm decelerates and enters a safe torque-off state |
| Response Measure | Motion stops within 100 ms of the beam interruption; no unsafe motion command is accepted afterward until a manual reset |

#### 4.3 Availability Scenario

| Part | Value |
| --- | --- |
| Source | Internal fault |
| Stimulus | Localization node crashes |
| Artifact | Navigation subsystem |
| Environment | Normal operation, mission in progress |
| Response | Supervisor detects the failure, restarts the node, and the robot holds position safely in the interim |
| Response Measure | Failure detected within 500 ms; localization restored within 5 s; mission continues without operator intervention in ≥ 99% of occurrences |

#### 4.3.1 Availability Recovery Flow

```mermaid
sequenceDiagram
    participant N as Localization Node
    participant S as Supervisor
    participant P as Planner
    N--xS: Heartbeat lost
    S->>P: Command hold position
    S->>N: Restart node
    N->>S: Ready signal
    S->>P: Resume mission
```

#### 4.4 Modifiability Scenario

| Part | Value |
| --- | --- |
| Source | Integration engineer |
| Stimulus | Requests support for a new gripper model with a different command protocol |
| Artifact | End-effector abstraction layer |
| Environment | Design time, using the existing codebase |
| Response | Engineer adds a new driver implementing the gripper interface; no changes to task planning code |
| Response Measure | Change completed in ≤ 3 person-days, with modifications confined to a single module and all existing regression tests passing |

#### 4.5 Security Scenario

| Part | Value |
| --- | --- |
| Source | Unauthenticated network actor |
| Stimulus | Sends a velocity command to the robot's control interface |
| Artifact | Command gateway |
| Environment | Robot connected to the plant network |
| Response | Command is rejected, the event is logged, and an alert is raised |
| Response Measure | 100% of unauthenticated commands rejected; alert delivered within 2 s |

#### 4.6 Testability Scenario

| Part | Value |
| --- | --- |
| Source | QA engineer |
| Stimulus | Runs a regression suite on a new build |
| Artifact | Navigation stack |
| Environment | Continuous integration with a simulator, no physical hardware |
| Response | Test executes deterministically with recorded sensor data |
| Response Measure | Full suite completes in ≤ 20 minutes; flaky-test rate ≤ 1% |

#### 4.7 Deployability Scenario

| Part | Value |
| --- | --- |
| Source | Fleet operator |
| Stimulus | Pushes a software update to 200 robots |
| Artifact | OTA update subsystem |
| Environment | Robots operating in production; some have intermittent connectivity |
| Response | Update installs during an idle window; a failed update rolls back automatically |
| Response Measure | ≥ 98% of reachable robots updated within 24 h; rollback completes within 60 s of failed health check |

---

### Part 5: The Utility Tree

A **utility tree** is a top-down decomposition that starts at "Utility" (overall system value), branches into quality attributes, then into attribute refinements, and finally into concrete scenarios. Each leaf scenario is annotated with a priority pair.

#### 5.1 Priority Notation

Each scenario is rated as (Business Importance, Technical Difficulty), each on a scale such as High (H), Medium (M), Low (L). Scenarios rated (H, H) are the strongest architectural drivers and receive the most design attention.

#### 5.2 Example Utility Tree

```mermaid
flowchart TD
    U[Utility] --> P[Performance]
    U --> SF[Safety]
    U --> AV[Availability]
    U --> MD[Modifiability]
    P --> P1[Sensing latency]
    P1 --> P1a["Scan to map <= 40 ms p99 (H,H)"]
    SF --> S1[Human protection]
    S1 --> S1a["Stop within 100 ms of zone breach (H,H)"]
    AV --> A1[Fault recovery]
    A1 --> A1a["Localization restored in 5 s (H,M)"]
    MD --> M1[Hardware variation]
    M1 --> M1a["New gripper in 3 person-days (M,M)"]
```

#### 5.3 Using the Tree

- Sort leaves by priority; the (H,H) leaves form the short list of architectural drivers.
- Look for **conflicts**: a scenario demanding minimal latency may conflict with one demanding heavy security checking on every message.
- Feed the prioritized scenarios into architecture evaluation activities.

---

### Part 6: From Drivers to Architectural Decisions

Quality attribute scenarios are linked to **architectural tactics**, which are design decisions that influence a quality attribute response. Tactics are catalogued per attribute.

| Quality Attribute | Example Tactics | Robotics Application |
| --- | --- | --- |
| Performance | Prioritize scheduling, reduce copies, increase concurrency, bound queue sizes | Zero-copy shared-memory transport for point clouds; real-time thread priorities |
| Availability | Heartbeat, redundancy, rollback, graceful degradation | Watchdog supervisor; dual redundant safety channels |
| Safety | Safe-state design, independent monitoring, interlocks | Hardware safe-torque-off independent of application software |
| Modifiability | Encapsulate, use intermediary, restrict dependencies | Hardware abstraction layer; plugin-based drivers |
| Security | Authenticate, authorize, encrypt, detect intrusion | Mutually authenticated middleware transport; signed firmware |
| Testability | Record/playback, dependency injection, sandboxing | Bag-file replay; simulator-backed integration tests |
| Deployability | Staged rollout, rollback, feature flags | A/B partitions for firmware; canary robots |

#### 6.1 Tactic Selection Example

For the safety scenario in 4.2 (stop within 100 ms), a plausible tactic set is:

1. **Independent safety channel**: the light curtain wires to a certified safety relay/controller separate from the application processor.
2. **Safe-state design**: default power-off state for the drive brakes.
3. **Bounded latency path**: no dynamic memory allocation or unbounded blocking on the stop path.
4. **Monitoring**: periodic self-test of the safety channel.

Actual timing achievable depends on hardware, drive characteristics, and payload, so any specific figure requires verification through measurement on the target platform.

---

### Part 7: Code Example: Encoding Scenarios as Testable Artifacts

Scenarios become far more valuable when they are captured in a machine-readable form and tied to automated checks. Below is a Python example that represents a scenario as a data class and validates a measured latency against its response measure.

**Example**

```python
from dataclasses import dataclass
from statistics import quantiles
from typing import List


@dataclass(frozen=True)
class QualityAttributeScenario:
    scenario_id: str
    quality_attribute: str
    source: str
    stimulus: str
    artifact: str
    environment: str
    response: str
    measure_name: str
    measure_threshold_ms: float
    percentile: int  # e.g., 99
    business_importance: str  # "H", "M", "L"
    technical_difficulty: str  # "H", "M", "L"

    def is_driver(self) -> bool:
        return self.business_importance == "H" and self.technical_difficulty == "H"


def percentile_value(samples: List[float], pct: int) -> float:
    if len(samples) < 2:
        raise ValueError("Need at least two samples")
    cuts = quantiles(samples, n=100, method="inclusive")
    return cuts[pct - 1]


def evaluate_latency_scenario(scenario: QualityAttributeScenario,
                              samples_ms: List[float]) -> bool:
    observed = percentile_value(samples_ms, scenario.percentile)
    passed = observed <= scenario.measure_threshold_ms
    print(f"[{scenario.scenario_id}] p{scenario.percentile}="
          f"{observed:.2f} ms, threshold={scenario.measure_threshold_ms} ms "
          f"-> {'PASS' if passed else 'FAIL'}")
    return passed


qas_perf_01 = QualityAttributeScenario(
    scenario_id="QAS-PERF-01",
    quality_attribute="Performance",
    source="LiDAR driver",
    stimulus="Publishes 3D scan at 20 Hz",
    artifact="Obstacle detection pipeline",
    environment="Normal operation, up to 1.5 m/s",
    response="Publish obstacle map to planner",
    measure_name="scan-to-map latency",
    measure_threshold_ms=40.0,
    percentile=99,
    business_importance="H",
    technical_difficulty="H",
)

measured = [28.1, 30.4, 29.7, 33.0, 35.2, 31.8, 27.9, 38.6, 30.1, 32.4] * 20
print("Is architectural driver:", qas_perf_01.is_driver())
evaluate_latency_scenario(qas_perf_01, measured)
```

**Output**

```text
Is architectural driver: True
[QAS-PERF-01] p99=38.60 ms, threshold=40.0 ms -> PASS
```

The exact percentile value depends on the sample data and the interpolation method used by the statistics library; values may differ slightly across Python versions or methods.

#### 7.1 ROS 2 Latency Probe Sketch

The following sketch measures the difference between a message header timestamp and the receive time, which can serve as evidence for a latency scenario. This is a simplified illustration, and clock synchronization between nodes is required for meaningful cross-machine measurements.

```python
import rclpy
from rclpy.node import Node
from nav_msgs.msg import OccupancyGrid


class LatencyProbe(Node):
    def __init__(self):
        super().__init__("latency_probe")
        self.samples_ms = []
        self.create_subscription(OccupancyGrid, "/obstacle_map", self.cb, 10)

    def cb(self, msg: OccupancyGrid):
        now = self.get_clock().now()
        stamp = rclpy.time.Time.from_msg(msg.header.stamp)
        latency_ms = (now - stamp).nanoseconds / 1e6
        self.samples_ms.append(latency_ms)


def main():
    rclpy.init()
    node = LatencyProbe()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

---

### Part 8: Process for Deriving Drivers and Scenarios

#### 8.1 Step-by-Step Procedure

1. **Collect inputs**: business goals, functional requirements, constraints, regulations.
2. **Extract candidate drivers**: mark any item likely to affect structure.
3. **Identify quality attributes** implied by each candidate.
4. **Write general scenarios**, then specialize into concrete scenarios with measures.
5. **Build the utility tree** and rate each scenario.
6. **Resolve conflicts** through stakeholder negotiation; record the resolution.
7. **Select the top drivers** (commonly a handful) to drive the initial architecture.
8. **Trace scenarios to design decisions** and later to tests and evaluation.

#### 8.2 Process Diagram

```mermaid
flowchart TD
    A[Business goals, constraints, functional needs] --> B[Identify candidate drivers]
    B --> C[Write concrete quality attribute scenarios]
    C --> D[Build and prioritize utility tree]
    D --> E[Resolve conflicts with stakeholders]
    E --> F[Select architectural drivers]
    F --> G[Choose tactics and patterns]
    G --> H[Validate via analysis, prototypes, tests]
    H -->|New information| B
```

#### 8.3 Traceability Table Example

| Scenario ID | Driver Priority | Tactic(s) | Component(s) | Verification |
| --- | --- | --- | --- | --- |
| QAS-SAFE-01 | (H,H) | Independent safety channel, safe-state design | Safety controller, drive stack | Hardware fault injection, timing measurement |
| QAS-PERF-01 | (H,H) | Zero-copy transport, priority scheduling | Perception pipeline | Latency benchmark in CI and on target |
| QAS-AVAIL-01 | (H,M) | Heartbeat, supervisor restart | Supervisor, localization node | Chaos test (kill process) in simulation |
| QAS-MOD-01 | (M,M) | Abstraction layer, plugin drivers | End-effector layer | Integration test with mock gripper |

---

### Part 9: Common Pitfalls and Antipatterns

- **Unmeasurable scenarios**: "fast", "robust", "user-friendly" without numbers. Remedy: add a response measure.
- **Too many drivers**: treating every requirement as critical dilutes focus. Remedy: prioritize with the (importance, difficulty) rating.
- **Ignoring constraints**: selecting an ideal design that violates a mandated platform or standard.
- **Solution-biased scenarios**: embedding a mechanism ("using DDS") rather than the desired outcome.
- **Missing environment**: not distinguishing normal, degraded, and startup modes, which have different limits.
- **Conflict blindness**: not recognizing that safety redundancy adds latency and cost, or that security checks add overhead.
- **One-time exercise**: drivers change over time as the product evolves; the scenario set should be reviewed periodically.
- **No verification path**: scenarios that cannot be tested in simulation, on hardware, or through analysis are not useful drivers.

---

### Part 10: Tradeoffs and Sensitivity in Robotics

Quality attributes frequently pull against one another. Some typical tensions:

| Tension | Description | Typical Resolution Approach |
| --- | --- | --- |
| Performance vs. Security | Encrypting high-rate sensor streams adds latency | Encrypt control/command channels, protect sensor streams at network boundaries, or use hardware acceleration [Inference: suitability depends on threat model] |
| Safety vs. Availability | Conservative safe-state entry reduces uptime | Graceful degradation modes with reduced speed instead of full stop where the hazard analysis allows |
| Modifiability vs. Performance | Abstraction layers add indirection | Compile-time polymorphism or restricted abstractions on hot paths |
| Testability vs. Determinism | Simulation may not capture real timing | Combine simulation with hardware-in-the-loop timing tests |
| Deployability vs. Safety | Frequent updates risk regressions in certified code | Separate safety-certified partition from frequently updated application partition |

A **sensitivity point** is an architectural decision that strongly affects a single quality attribute response. A **tradeoff point** is a decision that affects multiple attributes in opposing directions. Identifying these points is a key output of architecture evaluation.

---

### Part 11: Relation to Evaluation Methods

Quality attribute scenarios are the input to structured architecture evaluation:

- **ATAM (Architecture Tradeoff Analysis Method)**: uses the utility tree and scenarios to identify risks, sensitivity points, and tradeoff points.
- **Scenario-based walkthroughs**: stakeholders trace each high-priority scenario through the proposed architecture to see whether it can be satisfied.
- **Prototyping and spike solutions**: for (H,H) scenarios with uncertain feasibility, build a minimal prototype to gather evidence before committing.
- **Continuous verification**: encode response measures as automated benchmarks or tests (see Part 7) so architecture conformance is checked on every build.

---

### Part 12: Practice Exercise

**Task**: A mobile manipulator in a hospital delivers supplies. Write one concrete scenario for each of: safety, availability, and modifiability.

**Sample Solution (Safety)**

| Part | Value |
| --- | --- |
| Source | Pedestrian (patient or staff) |
| Stimulus | Steps into the robot's path within 1 m |
| Artifact | Navigation and motor control stack |
| Environment | Robot traveling at 0.8 m/s in a corridor |
| Response | Robot decelerates to a full stop and does not resume until the path is clear |
| Response Measure | Stopping distance ≤ 0.3 m; stop commanded within 150 ms of detection |

Numbers in this sample are illustrative; real values must come from hazard analysis and platform measurements.

---

### Conclusion

Architectural drivers focus design effort on the small set of requirements that genuinely shape a system's structure. Quality attribute scenarios make those drivers concrete, measurable, and verifiable through their six-part format. Utility trees prioritize the scenarios, tactics translate them into design decisions, and automated checks keep the architecture honest over time. In robotics and automation, where failures can have physical consequences and timing constraints are strict, disciplined use of these techniques is a foundational engineering practice.

**Related Topics**

- Architectural tactics catalogs (performance, availability, security, modifiability, safety)
- Architecture Tradeoff Analysis Method (ATAM) and Lightweight Architecture Evaluation
- Utility tree construction workshops and Quality Attribute Workshops (QAW)
- Architectural patterns for robotics (layered, publish-subscribe, blackboard, behavior trees, sense-plan-act)
- Functional safety standards and safety-oriented architecture (ISO 13849, IEC 61508, ISO 10218)
- Real-time scheduling and latency budgeting
- Architecture decision records (ADRs) for documenting driver-based decisions
- Fitness functions and continuous architecture verification
- Hazard analysis techniques (FMEA, FTA, STPA) as sources of safety scenarios
- Software-in-the-loop and hardware-in-the-loop testing strategies