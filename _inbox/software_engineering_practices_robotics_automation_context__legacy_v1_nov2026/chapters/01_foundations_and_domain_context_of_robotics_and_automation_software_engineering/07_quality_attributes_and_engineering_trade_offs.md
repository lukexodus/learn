## Quality Attributes and Engineering Trade Offs


### Overview

A **quality attribute** (also called a non-functional requirement or "-ility") is a measurable property describing *how well* a system performs its functions, as opposed to *what* functions it performs. In robotics and automation, quality attributes frequently dominate architecture: a manipulator that computes the correct trajectory but misses its control deadline, or a mobile robot that navigates correctly but cannot be updated safely in the field, is a failed product regardless of functional correctness.

Quality attributes conflict. Improving one usually costs another, so engineering is largely the disciplined management of **trade-offs** under constraints of cost, schedule, hardware, safety obligations, and operating environment.

**Key Points**

- Functional requirements say what the system does; quality attributes constrain how well, how fast, how safely, and at what cost.
- Quality attributes must be made **measurable** (a scenario, a metric, a threshold, a measurement method) to be engineerable and testable.
- Attributes interact: safety vs. availability, determinism vs. flexibility, security vs. usability, performance vs. energy, and cost vs. nearly everything.
- In robotics the physical world adds attributes rarely central in pure software: real-time behavior, safety, energy, thermal limits, mechanical wear, and environmental robustness.
- Trade-off decisions should be explicit, recorded (for example as architecture decision records), and revisited as field data replaces assumptions.

### Taxonomy of Quality Attributes

Common reference models include ISO/IEC 25010 (product quality model) and the scenario-based approach popularized by the Software Engineering Institute (SEI). The grouping below adapts these to robotics.

```mermaid
mindmap
  root((Quality Attributes))
    Runtime
      Performance and Latency
      Real-Time Determinism
      Reliability
      Availability
      Safety
      Security
      Robustness and Resilience
      Energy Efficiency
    Development-Time
      Modifiability
      Testability
      Portability
      Reusability
      Interoperability
      Buildability and Reproducibility
    Operational
      Observability
      Maintainability
      Updatability
      Diagnosability
      Scalability of Fleet Operations
    Business and Human
      Cost
      Time to Market
      Usability and Operator Experience
      Compliance and Certifiability
```

### Core Runtime Attributes

#### Performance and Latency

Performance concerns throughput, response time, and resource use. In robotics, **end-to-end latency** from sensing to actuation is often the critical measure.

$$L_{e2e} = L_{sense} + L_{transport} + L_{compute} + L_{transport'} + L_{actuate}$$

Each stage contributes; a fast planner does not help if sensor transport adds unpredictable delay.

**Example scenario (SEI-style)**

| Element | Value |
| --- | --- |
| Source | Obstacle enters the robot's path |
| Stimulus | Lidar detects object at 1.5 m |
| Environment | Robot moving at 1.5 m/s, nominal load |
| Response | Robot initiates braking |
| Response measure | Braking command issued within 50 ms of detection at the 99.9th percentile |

Expressing requirements as **percentiles** rather than averages matters: control and safety failures are driven by tail latency.

#### Real-Time Determinism

Determinism means bounded, predictable timing rather than merely fast average timing.

- **Hard real-time:** missing a deadline is a failure (e.g., motor current loop, safety stop).
- **Firm real-time:** late results are useless but not catastrophic.
- **Soft real-time:** late results degrade quality (e.g., visualization, some perception pipelines).

Sources of jitter include garbage collection, dynamic memory allocation, page faults, lock contention, priority inversion, interrupt load, and non-real-time network paths. Mitigations include real-time kernels or RTOS, pre-allocated memory, lock-free or priority-inheriting synchronization, CPU isolation and affinity, and separating deadline-critical loops from best-effort processing.

**Utilization test example (single processor, periodic tasks)**

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

where $C_i$ is worst-case execution time and $T_i$ is period. For rate-monotonic scheduling, a sufficient (not necessary) bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

For earliest-deadline-first scheduling on a single processor with implicit deadlines, $U \le 1$ is the schedulability condition. Applicability depends on task model assumptions (independent tasks, no blocking).

#### Reliability

Reliability is the probability of failure-free operation over a specified time under stated conditions.

$$R(t) = e^{-\lambda t}$$

for a constant failure rate $\lambda$ (exponential model, an idealization), with mean time between failures:

$$\text{MTBF} = \frac{1}{\lambda}$$

[Inference] Real robot failure rates are rarely constant across the product life (early-life defects, useful life, wear-out), so the bathtub-curve view is often more realistic than a single $\lambda$.

For systems with redundant components, series and parallel reliability compose differently:

$$R_{series} = \prod_{i} R_i \qquad R_{parallel} = 1 - \prod_{i}(1 - R_i)$$

This shows why long chains of components (sensor → driver → perception → planner → controller → actuator) degrade end-to-end reliability, and why redundancy at critical points helps.

#### Availability

$$A = \frac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$$

Availability improves by **increasing MTBF** or **decreasing MTTR**. In fleet robotics, reducing MTTR (remote diagnosis, hot-swappable modules, automatic recovery, fast rollback) is frequently cheaper than pushing MTBF higher.

| Target Availability | Approx. Downtime per Year |
| --- | --- |
| 99% | ~3.65 days |
| 99.9% | ~8.76 hours |
| 99.99% | ~52.6 minutes |

#### Safety

Safety is freedom from unacceptable risk of harm. It differs from reliability: a system can be highly reliable yet unsafe (reliably performing a hazardous action), or safe yet unreliable (stopping frequently).

Key concepts:

- **Hazard analysis and risk assessment** (e.g., HARA, FMEA, FTA, STPA) identify hazards and derive safety requirements.
- **Safe state:** a condition into which the system transitions on fault (stop, hold, retract, brake). The safe state can depend on context: stopping is safe for a ground robot on flat terrain but not necessarily for a drone in flight or a robot holding a load over a person.
- **Safety integrity levels** (SIL in IEC 61508; PL in ISO 13849) grade the required risk reduction of safety functions.
- **Defense in depth:** independent layers such as hardware e-stop, safety-rated controller, monitored speed and separation, and software limits.

Relevant standards depend on product class and jurisdiction, for example ISO 10218 (industrial robots), ISO/TS 15066 (collaborative robots), ISO 13849 (safety-related control systems), IEC 61508 (functional safety), ISO 3691-4 (driverless industrial trucks), and ISO 13482 (personal care robots). Verify applicability for a specific product.

#### Security

Security protects confidentiality, integrity, and availability against malicious action. Robotics-specific concerns include:

- Remote access and teleoperation channels.
- Unauthenticated internal buses and middleware (many robotics stacks historically assumed a trusted network).
- Firmware and OTA update integrity (signed images, secure boot).
- Physical access to devices deployed in public or semi-public spaces.
- Consequences that extend to physical harm, making integrity and availability especially critical.

Security and safety are related but distinct: a security compromise can defeat a safety function, so their analyses should be coordinated.

#### Robustness and Resilience

- **Robustness:** correct or acceptable behavior under out-of-nominal inputs (noisy sensors, occlusion, slippery floors).
- **Resilience:** ability to absorb faults and recover (graceful degradation, failover, restart, re-localization).

Patterns: watchdogs, heartbeats, timeouts, circuit breakers, redundancy, sensor fusion with health monitoring, degraded-mode behaviors (reduced speed, restricted zone), and safe restart procedures.

#### Energy Efficiency

Especially critical for battery-powered mobile robots, drones, and wearables. Compute, sensing, communication, and actuation all draw power.

$$E = \int_{0}^{T} P(t)\, dt$$

Trade-offs: higher-resolution perception and heavier models consume more compute power and reduce endurance; aggressive motion profiles reduce cycle time but increase actuator energy and wear.

### Core Development-Time Attributes

#### Modifiability

Ease of changing the system for new requirements. Supported by modular decomposition, stable interfaces, low coupling and high cohesion, hardware abstraction, plugin architectures, and configuration over code. The cost of change is often driven by **coupling to hardware and to timing assumptions**.

#### Testability

Ease of demonstrating correctness through testing. Enablers include dependency injection, hardware abstraction layers, deterministic replay of recorded data, simulation interfaces, observable internal state, and separation of pure logic from I/O.

Robotics testing pyramid (typical):

```mermaid
flowchart TB
    A[Field Tests - fewest, slowest, most realistic]
    B[Hardware-in-the-Loop Tests]
    C[Simulation and Scenario Tests - software-in-the-loop]
    D[Component and Integration Tests with Mocked Hardware]
    E[Unit Tests - most numerous, fastest]
    E --> D --> C --> B --> A
```

Lower layers are cheap and fast; higher layers are realistic but slow and costly. A healthy strategy pushes as much verification as possible downward while reserving upper layers for behaviors that cannot be checked otherwise (timing, physical interaction, sensor realism).

#### Portability and Interoperability

- **Portability:** running across hardware platforms, operating systems, and compute architectures.
- **Interoperability:** exchanging information with other systems (other robots, warehouse management systems, PLCs, MES/ERP). Standards and protocols include OPC UA, MQTT, DDS, VDA 5050 (AGV fleet interface), and vendor-specific fieldbuses.

#### Buildability and Reproducibility

Deterministic builds, pinned dependencies, containerized toolchains, and reproducible environments. Poor reproducibility silently undermines every other attribute because behavior cannot be reliably re-created.

### Core Operational Attributes

#### Observability and Diagnosability

Ability to infer internal state from external outputs, and to determine the cause of failures. Requires structured logs, metrics, event recording, triggered data capture, time synchronization across components, and correlation identifiers.

#### Maintainability and Updatability

Ease of correcting defects and delivering improvements to deployed units. Depends on modular design, OTA capability, rollback, backward-compatible interfaces, and configuration migration paths.

#### Fleet Scalability

Operational effort should grow **sublinearly** with fleet size. Manual provisioning, hand-edited configs, and per-site special cases break this property.

### Business and Human Attributes

- **Cost:** bill of materials, compute cost per unit, development and support cost, cost of failure.
- **Time to market:** schedule pressure influences reuse of existing components and acceptance of technical debt.
- **Usability and operator experience:** clarity of status, controls, error messages, and recovery procedures; poor usability produces operator error, which is a safety and reliability issue.
- **Certifiability and compliance:** ability to produce evidence (traceability, test records, safety case) demanded by regulators or customers.

### Making Quality Attributes Measurable

A vague statement ("the system should be fast and reliable") cannot be designed against or tested. Use **quality attribute scenarios** or explicit measurable requirements.

**Template**

| Field | Description |
| --- | --- |
| Source | Who or what generates the stimulus |
| Stimulus | The event or condition |
| Artifact | The part of the system stimulated |
| Environment | Operating conditions when the stimulus occurs |
| Response | What the system does |
| Response measure | Quantified threshold and measurement method |

**Example: availability scenario**

| Field | Value |
| --- | --- |
| Source | Navigation process |
| Stimulus | Process crashes |
| Artifact | Navigation service |
| Environment | Normal operation, robot carrying payload |
| Response | Supervisor detects failure, robot performs controlled stop, service restarts |
| Response measure | Controlled stop within 200 ms; service restored within 5 s; no more than 1 unplanned stop per 100 operating hours |

**Example: machine-readable requirement (YAML)**

```yaml
requirements:
  - id: QA-PERF-001
    attribute: performance
    statement: "Sensor-to-brake-command latency"
    metric: latency_ms
    percentile: 99.9
    threshold: 50
    condition: "speed <= 1.5 m/s, nominal CPU load"
    verification: [hil_test, field_measurement]
    priority: safety_critical
  - id: QA-AVAIL-002
    attribute: availability
    statement: "Recovery from navigation process crash"
    metric: recovery_time_s
    threshold: 5
    verification: [fault_injection_test]
```

Attaching a verification method to each requirement prevents untestable aspirations.

### Trade-Offs Between Quality Attributes

Attributes are not independent. The table below summarizes common tensions; the direction and strength depend on the specific design.

| Attribute A | Attribute B | Typical Tension |
| --- | --- | --- |
| Safety | Availability | Conservative stop conditions increase safety but cause more nuisance stops and downtime |
| Safety | Performance | Speed-and-separation limits, monitored margins, and redundancy checks reduce throughput |
| Determinism | Flexibility / Modifiability | Static allocation and fixed schedules aid predictability but resist dynamic reconfiguration |
| Performance | Portability | Hardware-specific optimization (SIMD, GPU kernels, vendor SDKs) reduces portability |
| Performance | Energy | Higher compute rates and sensor frame rates cost battery life |
| Security | Usability | Strong authentication, access control, and update signing add friction for operators |
| Security | Performance / Latency | Encryption and authentication add processing and message overhead |
| Observability | Performance / Bandwidth | Detailed logging and telemetry consume CPU, storage, and network |
| Modifiability | Performance | Abstraction layers and indirection can add overhead |
| Redundancy (reliability) | Cost / Weight / Energy | Duplicate sensors or compute raise BOM, mass, and power |
| Accuracy | Latency | Heavier perception models improve accuracy but lengthen inference time |
| Time to market | Maintainability, Testability | Shortcuts accelerate release but accumulate technical debt |
| Generality | Efficiency | General-purpose middleware and frameworks trade efficiency for reuse |
| Update frequency | Stability / Certification | Frequent updates deliver improvements but may invalidate certified configurations |

#### Worked Trade-Off: Perception Model Selection

Suppose a mobile robot must choose between two object-detection models.

| Criterion | Model A (large) | Model B (small) |
| --- | --- | --- |
| Accuracy (mAP on internal dataset) | 0.82 | 0.74 |
| Inference latency (target compute) | 60 ms | 15 ms |
| Power draw | 25 W | 8 W |
| Memory | 2.1 GB | 0.4 GB |

Numbers here are illustrative, not measurements of specific models.

A **weighted decision matrix** can make the reasoning explicit:

$$S_j = \sum_{i} w_i \cdot s_{ij}$$

where $w_i$ is the weight of criterion $i$ and $s_{ij}$ is the normalized score of option $j$.

```python
weights = {"accuracy": 0.35, "latency": 0.35, "power": 0.20, "memory": 0.10}

# normalized 0..1 scores (higher is better)
scores = {
    "model_A": {"accuracy": 1.00, "latency": 0.25, "power": 0.32, "memory": 0.19},
    "model_B": {"accuracy": 0.90, "latency": 1.00, "power": 1.00, "memory": 1.00},
}

def total(option):
    return sum(weights[k] * scores[option][k] for k in weights)

for name in scores:
    print(name, round(total(name), 3))
```

A matrix is a communication tool, not an oracle: weights encode judgment, and **hard constraints** (for example, a latency budget derived from stopping distance) should be applied as filters *before* scoring so that a high total cannot compensate for violating a safety-critical threshold.

Stopping-distance-derived latency budget example:

$$d_{stop} = v \cdot t_{latency} + \frac{v^2}{2a}$$

At $v = 1.5\ \text{m/s}$ and deceleration $a = 1.0\ \text{m/s}^2$, the braking distance term is $\frac{1.5^2}{2 \cdot 1.0} = 1.125\ \text{m}$; each additional 10 ms of latency adds $0.015\ \text{m}$ of travel. This links a software latency figure directly to a physical safety margin.

#### Worked Trade-Off: Centralized vs. Distributed Architecture

| Criterion | Centralized Compute | Distributed (Edge Nodes) |
| --- | --- | --- |
| Latency between subsystems | Low (shared memory) | Higher (network hops) |
| Fault isolation | Weaker (single failure domain) | Stronger (independent nodes) |
| Modifiability | Tighter coupling | Cleaner boundaries, more integration effort |
| Cost and wiring | Fewer processors | More hardware, cabling, synchronization |
| Determinism | Easier to control on one scheduler | Requires time synchronization and bounded network behavior |
| Certifiability | Safety and non-safety code share hardware unless partitioned | Physical separation of safety functions is simpler to argue |

Neither is universally better; the decision follows from the dominant attributes for the product.

### Tactics: Design Techniques That Promote Attributes

**Tactics** are design decisions that influence a specific attribute.

| Attribute | Representative Tactics |
| --- | --- |
| Latency / Performance | Prioritize critical paths; reduce copies (zero-copy transport); pre-allocate memory; batch or skip non-critical work; hardware acceleration |
| Determinism | RTOS or real-time kernel; CPU pinning; bounded queues; avoid dynamic allocation in loops; separate real-time and non-real-time processes |
| Availability | Redundancy; watchdogs and heartbeats; supervised restart; graceful degradation; state checkpointing |
| Safety | Safe-state design; independent safety controller; input plausibility checks; diverse redundancy; monitored limits; separation of safety and non-safety software |
| Security | Secure boot; signed updates; mutual authentication; least privilege; network segmentation; audit logging |
| Modifiability | Layered architecture; hardware abstraction; dependency injection; plugin interfaces; configuration-driven behavior |
| Testability | Simulation interfaces; record and replay; fault injection hooks; deterministic seeds; observable state |
| Observability | Structured logging; metrics; distributed tracing or correlation IDs; triggered high-bandwidth recording |
| Energy | Duty cycling; adaptive frame rates; sleep states; motion profile optimization; model quantization |
| Updatability | A/B partitions; staged rollout; compatibility checks; migration scripts; rollback |

**Example: watchdog with safe-state transition (C++)**

```cpp
#include <chrono>
#include <atomic>
#include <thread>

using Clock = std::chrono::steady_clock;

class Watchdog {
public:
    explicit Watchdog(std::chrono::milliseconds timeout) : timeout_(timeout) {
        last_kick_.store(Clock::now().time_since_epoch().count());
    }

    void kick() {  // called by the monitored task each cycle
        last_kick_.store(Clock::now().time_since_epoch().count());
    }

    bool expired() const {
        auto last = Clock::time_point(Clock::duration(last_kick_.load()));
        return (Clock::now() - last) > timeout_;
    }

private:
    std::chrono::milliseconds timeout_;
    std::atomic<Clock::rep> last_kick_;
};

void monitor_loop(Watchdog& wd, void (*enter_safe_state)()) {
    while (true) {
        if (wd.expired()) {
            enter_safe_state();   // e.g., cut drive enable, apply brake
            return;
        }
        std::this_thread::sleep_for(std::chrono::milliseconds(5));
    }
}
```

This illustrates a tactic that improves safety and availability awareness, while introducing its own trade-offs: the timeout must be long enough to avoid nuisance trips (availability) and short enough to bound hazard exposure (safety). In real safety systems, such monitoring is typically implemented on independent, safety-rated hardware rather than in the same process being monitored.

### Prioritization and Decision Methods

#### Utility Trees

A utility tree decomposes "quality" into attributes, refines each into concrete scenarios, and rates each scenario by **business importance** and **technical difficulty/risk**. High-importance, high-difficulty scenarios drive architecture.

```mermaid
flowchart LR
    Q[Overall Quality] --> S[Safety]
    Q --> P[Performance]
    Q --> M[Modifiability]
    Q --> O[Operability]
    S --> S1["Stop within 200 ms on comms loss (High, High)"]
    P --> P1["99.9p sensor-to-command latency under 50 ms (High, Medium)"]
    M --> M1["Swap lidar vendor within 2 engineer-weeks (Medium, Medium)"]
    O --> O1["Roll back a failed update in under 10 min per site (High, Low)"]
```

Each leaf is annotated (importance, difficulty). The high-high leaves receive the earliest and deepest architectural attention.

#### Architecture Tradeoff Analysis

Methods such as the SEI Architecture Tradeoff Analysis Method (ATAM) identify **sensitivity points** (decisions that strongly affect one attribute), **trade-off points** (decisions that affect several attributes in opposite directions), and **risks/non-risks**. Even a lightweight, workshop-style variant is valuable before committing to a hardware or middleware platform.

#### Architecture Decision Records

Record each significant trade-off so future engineers understand the reasoning and can revisit it when assumptions change.

```markdown
### ADR-014: Run safety monitor on dedicated microcontroller

**Status:** Accepted
**Context:** Required stop latency of 200 ms; main compute runs a non-real-time OS.
**Decision:** Implement speed and separation monitoring on a safety-rated MCU.
**Consequences:**
- (+) Independent failure domain, easier safety argument
- (+) Deterministic timing
- (-) Additional BOM cost and firmware to maintain
- (-) Interface between main compute and MCU must be versioned and tested
**Revisit if:** compute platform gains certified real-time partitioning.
```

### Quantifying and Verifying Attributes

| Attribute | Common Measurement / Verification |
| --- | --- |
| Latency | Timestamped tracing across stages; percentile histograms; HIL measurement |
| Determinism | Worst-case execution time analysis; jitter histograms under load; cyclictest-style scheduler latency measurement |
| Reliability | Accelerated life tests, burn-in, field failure tracking, MTBF estimation with confidence intervals |
| Availability | Uptime accounting from fleet telemetry; MTTR from incident records |
| Safety | Hazard analysis, fault injection, safety function verification, independent assessment where required |
| Security | Threat modeling, penetration testing, dependency scanning, fuzzing of network-facing interfaces |
| Modifiability | Change impact analysis, coupling metrics, effort to implement representative change scenarios |
| Testability | Coverage, mutation testing, proportion of behavior verifiable in simulation |
| Energy | Power measurement per operating mode; endurance tests |
| Observability | Ability to diagnose seeded faults using only available telemetry (a "diagnosis drill") |

[Inference] Coverage percentages alone are weak evidence of quality; targeted scenario tests derived from hazards and field incidents generally provide more informative evidence than aggregate coverage numbers.

### Common Pitfalls

- **Unstated attributes:** implicit expectations (e.g., "obviously it must restart automatically") discovered only in the field.
- **Averages instead of tails:** designing for mean latency while failures occur in the 99.9th percentile.
- **Optimizing one attribute in isolation:** e.g., maximizing throughput until safety margins vanish.
- **Late consideration of safety and security:** retrofitting these attributes is far costlier than designing them in.
- **Gold-plating:** over-investing in attributes the product does not need (extreme portability for a single-hardware product).
- **Ignoring lifecycle attributes:** strong runtime performance but no way to update, diagnose, or provision at scale.
- **Assuming lab conditions:** attribute targets validated only in benign environments.
- **Treating trade-offs as permanent:** hardware costs, regulations, and field data change; decisions should have review triggers.
- **Conflating safety with reliability:** high uptime is not evidence of safe behavior.

### Conclusion

Quality attributes determine whether a robotic system is fit for its purpose in the real world. Because attributes conflict, engineering quality comes from **identifying which attributes matter most for the product and operating environment, expressing them as measurable scenarios, applying tactics that target them, and recording and revisiting the trade-offs consciously**. Safety-critical and hard real-time constraints should act as non-negotiable filters, while the remaining attributes are balanced through explicit, evidence-based decisions.

**Related Topics**

- Quality Attribute Scenarios and Utility Trees
- Architecture Tradeoff Analysis Method (ATAM) and Architecture Decision Records
- Real-Time Scheduling Analysis and Worst-Case Execution Time
- Hazard Analysis Techniques: HARA, FMEA, FTA, and STPA
- Functional Safety Standards and Safety Integrity Levels
- Fault Tolerance Patterns: Redundancy, Watchdogs, and Graceful Degradation
- Robotics Cybersecurity: Secure Boot, Signed Updates, and Middleware Security
- Observability, Telemetry, and Diagnosability Design
- Reliability Engineering: MTBF, MTTR, and Life Testing
- Energy-Aware Software Design for Mobile Robots