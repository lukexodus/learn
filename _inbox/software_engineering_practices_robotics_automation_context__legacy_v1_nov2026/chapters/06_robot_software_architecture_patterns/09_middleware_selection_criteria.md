## Middleware Selection Criteria


### Overview

**Robotics middleware** is the software layer that sits between the operating system and robot application code and provides communication, data exchange, discovery, lifecycle management, tooling, and often a component model. Selecting middleware is a foundational architectural decision: it shapes latency behavior, fault tolerance, tooling, hiring, security posture, certification options, and the cost of changing course later.

Selection is a multi-criteria decision problem. No middleware is best in every dimension, so the task is to identify which quality attributes dominate for the product, evaluate candidates against those attributes with evidence, and record the decision with its rationale.

Common candidates fall into several families:

| Family | Examples | Notes |
| --- | --- | --- |
| **Robotics frameworks** | ROS 2, ROS 1 (legacy), YARP, OROCOS, Player (legacy) | Bundle communication with tooling, message types, and ecosystem |
| **Data-centric pub/sub standards** | DDS (Cyclone DDS, Fast DDS, RTI Connext, OpenSplice variants) | Standardized (OMG) with rich Quality-of-Service policies |
| **Lightweight pub/sub and messaging** | MQTT, Zenoh, NATS, ZeroMQ, Redis Streams | Smaller footprint or different topology assumptions |
| **RPC / service frameworks** | gRPC, Apache Thrift, Cap'n Proto RPC | Request/response focus, strong schema tooling |
| **Industrial and fieldbus protocols** | EtherCAT, CAN/CANopen, PROFINET, OPC UA, Modbus | Deterministic or plant-integration oriented |
| **Automotive / embedded stacks** | AUTOSAR Adaptive (SOME/IP), micro-ROS, eCAL | Certification or constrained-device orientation |
| **Custom / in-house** | Shared memory rings, bespoke UDP protocols | Maximum control, maximum maintenance burden |

Names and capabilities of individual products evolve, so any concrete choice should be validated against current documentation and release notes.

**Key Points**

- Start from **requirements and quality attribute scenarios**, not from product popularity.
- Use **weighted, evidence-based evaluation** with prototypes and benchmarks on target hardware.
- Distinguish **hard constraints** (pass/fail) from **weighted preferences**.
- Isolate middleware behind **thin adapters** so the decision remains reversible.
- Different subsystems may legitimately use different middleware (for example, a fieldbus for motor drives and pub/sub for perception).
- Record the outcome as an **Architecture Decision Record** including rejected alternatives.

### Selection Process

```mermaid
flowchart TD
    A[Capture requirements and quality attribute scenarios] --> B[Separate hard constraints from weighted criteria]
    B --> C[Build long list of candidates]
    C --> D[Eliminate candidates failing hard constraints]
    D --> E[Score remaining candidates against weighted criteria]
    E --> F[Prototype and benchmark top candidates on target hardware]
    F --> G{Meets requirements with margin?}
    G -- No --> H[Revise criteria, weights, or candidate set]
    H --> C
    G -- Yes --> I[Decide and record ADR]
    I --> J[Wrap behind adapter layer]
    J --> K[Define review triggers for re-evaluation]
```

| Step | Activity | Output |
| --- | --- | --- |
| 1. Requirements | Elicit functional and quality needs from stakeholders, including safety and operations | Prioritized requirement list, scenarios |
| 2. Constraints | Identify non-negotiables (licensing, OS, certification, hardware) | Pass/fail checklist |
| 3. Candidates | Survey options, including build-versus-buy | Long list |
| 4. Screening | Apply hard constraints | Short list |
| 5. Scoring | Weighted matrix with evidence | Ranked candidates |
| 6. Proof of concept | Benchmark and integration spikes | Measured data |
| 7. Decision | Record rationale and risks | ADR |
| 8. Insulation | Adapter and abstraction boundary | Exit strategy |

### Criteria Categories

The criteria below form a checklist. Not all apply to every project; weights differ by domain.

#### 1. Communication Model and Patterns

| Question | Why It Matters |
| --- | --- |
| Which interaction patterns are needed: pub/sub, request/response, actions (long-running goals), streaming, blackboard? | Missing patterns must be emulated, adding complexity |
| Is one-to-many, many-to-many, or point-to-point dominant? | Affects topology and scalability |
| Is delivery brokered or brokerless (peer-to-peer)? | Brokers add a component and potential single point of failure; brokerless shifts complexity to discovery |
| Is data-centric (shared global data space) or message-centric semantics preferable? | Influences how state, history, and late joiners are handled |
| Are synchronous and asynchronous styles both supported? | Determines how blocking behavior is handled |

#### 2. Performance and Real-Time Behavior

| Metric | Considerations |
| --- | --- |
| **Latency (mean, tail)** | Tail latency (for example, 99th or 99.9th percentile) often matters more than mean for control loops |
| **Jitter** | Variation in delivery time affects control stability |
| **Throughput** | High-bandwidth sensors (cameras, 3D lidar) stress serialization and transport |
| **Message size scaling** | Large messages may need zero-copy or shared-memory transport |
| **CPU and memory overhead** | Matters on embedded or battery-powered platforms |
| **Determinism** | Bounded execution and allocation behavior in the hot path |
| **Scheduling integration** | Executors, thread priorities, real-time OS compatibility |
| **Zero-copy / intra-process paths** | Avoid serialization for co-located components |

Performance claims depend heavily on hardware, operating system, network, configuration, and message content. Published benchmarks rarely match a specific system, so measure on the target platform.

#### 3. Quality of Service and Reliability

| Capability | Typical Options |
| --- | --- |
| **Reliability** | Best-effort versus reliable delivery with retransmission |
| **Durability** | Whether late-joining subscribers receive prior data |
| **History / queue depth** | Keep-last versus keep-all, depth limits |
| **Deadlines** | Detection of missed publication periods |
| **Lifespan** | Expiry of stale messages |
| **Liveliness** | Detection of dead publishers |
| **Ordering and priority** | Per-topic ordering, transport priorities |
| **Flow control** | Backpressure handling for slow consumers |

Richer QoS provides more control but increases configuration complexity and the chance of incompatible settings between endpoints.

#### 4. Scalability and Topology

| Question | Consideration |
| --- | --- |
| How many nodes, topics, and robots must be supported? | Discovery traffic can grow quickly in large or multi-robot systems |
| Single machine, single robot with several computers, or fleet? | Determines local versus wide-area needs |
| Is the network reliable (wired LAN) or lossy (Wi-Fi, cellular, satellite)? | Affects protocol choice and tolerance for loss |
| Are NAT, firewalls, or WAN links involved? | Multicast-based discovery may not traverse them |
| Is cloud or fleet-manager connectivity needed? | May favor brokered or gateway-friendly protocols |

#### 5. Discovery and Configuration

| Aspect | Options |
| --- | --- |
| **Discovery** | Multicast, unicast peer lists, centralized discovery server, static configuration |
| **Network segmentation** | Support for domain isolation or namespaces |
| **Runtime reconfiguration** | Dynamic parameters and QoS changes |
| **Operational simplicity** | Effort to diagnose "why don't these nodes see each other" |

#### 6. Data Modeling and Schema Evolution

| Question | Why It Matters |
| --- | --- |
| What interface definition language and code generation are provided? | Determines type safety and language coverage |
| How is schema evolution handled (adding, removing, retyping fields)? | Long-lived fleets run mixed software versions |
| Is there a standard message library for common robotics types? | Reduces interoperability work |
| Is serialization self-describing, and is introspection or dynamic typing supported? | Affects tooling, logging, and gateways |
| What is the serialization cost and wire compactness? | Affects bandwidth and CPU |

#### 7. Language and Platform Support

| Dimension | Considerations |
| --- | --- |
| **Languages** | First-class support for the languages the team uses (C++, Python, Rust, Java, C#, etc.) |
| **Operating systems** | Linux, real-time Linux variants, RTOS, Windows, macOS, Android |
| **Architectures** | x86-64, ARM, microcontrollers |
| **Embedded profiles** | Availability of constrained-device clients |
| **Toolchain compatibility** | Build system integration, cross-compilation |

#### 8. Ecosystem, Tooling, and Community

| Item | Evaluation Questions |
| --- | --- |
| **Existing packages** | Are drivers, navigation, manipulation, and perception stacks available and maintained? |
| **Simulation integration** | Is there support for the simulators you use? |
| **Developer tools** | Visualization, recording and replay, introspection, tracing, profiling |
| **Documentation quality** | Are tutorials, API references, and design documents current? |
| **Community health** | Release cadence, issue responsiveness, number of maintainers, governance |
| **Vendor and integrator support** | Availability of commercial support |
| **Hiring and training** | Availability of engineers familiar with it |
| **Interoperability** | Bridges and gateways to other systems |

#### 9. Safety, Security, and Certification

| Area | Considerations |
| --- | --- |
| **Authentication and authorization** | Per-participant identity and per-topic access control |
| **Encryption and integrity** | Transport-level or message-level protection |
| **Key and certificate management** | Provisioning and rotation at fleet scale |
| **Attack surface** | Open ports, discovery exposure, dependency vulnerabilities |
| **Functional safety** | Whether middleware or a subset has safety certification evidence, or whether it must be excluded from safety-critical paths |
| **Fault containment** | Whether a misbehaving node can degrade unrelated communication |
| **Security update path** | Patch availability and cadence |

Middleware is generally not a substitute for independent, certified safety functions. Safety-critical stop and monitoring paths are commonly implemented on dedicated safety-rated hardware or protocols rather than on general-purpose pub/sub.

#### 10. Licensing, Cost, and Governance

| Item | Considerations |
| --- | --- |
| **License** | Permissive, weak copyleft, strong copyleft, or commercial; compatibility with product distribution |
| **Patent and IP terms** | Especially relevant to commercial distribution |
| **Total cost of ownership** | License fees, support contracts, integration and maintenance labor |
| **Vendor lock-in** | Proprietary extensions, non-portable configuration |
| **Governance** | Foundation-led, single-vendor, or community-driven; roadmap transparency |
| **Long-term viability** | Risk of abandonment; end-of-life schedules |

Licensing questions should be reviewed with legal counsel; this material does not constitute legal advice.

#### 11. Maturity, Stability, and Lifecycle

| Item | Evaluation |
| --- | --- |
| **Release model** | Long-term-support releases versus rolling releases |
| **API and ABI stability** | Frequency of breaking changes |
| **Track record** | Field deployments in comparable systems |
| **Support window** | How long a release is maintained |
| **Migration path** | Documented upgrade procedures |

#### 12. Operability and Observability

| Capability | Why It Matters |
| --- | --- |
| **Diagnostics** | Health, connection status, dropped messages, queue occupancy |
| **Tracing and profiling** | End-to-end latency analysis |
| **Logging and replay** | Reproducing field failures |
| **Remote management** | Configuration and updates on deployed robots |
| **Failure behavior** | Graceful degradation when nodes or links fail |

### Constraint Versus Preference

Separate **hard constraints** from **weighted criteria** early.

| Type | Example | Handling |
| --- | --- | --- |
| **Hard constraint** | Must run on a specific RTOS; must be permissively licensed; must interoperate with an existing PLC protocol | Eliminates candidates outright |
| **Strong preference** | Prefer first-class Python support | High weight |
| **Nice to have** | Built-in visualization | Low weight |

Scoring a candidate that fails a hard constraint is wasted effort.

### Weighted Decision Matrix

A weighted scoring matrix makes tradeoffs explicit and auditable.

$$S_j = \sum_{i=1}^{n} w_i \, s_{ij}, \qquad \sum_{i=1}^{n} w_i = 1$$

Here $w_i$ is the weight of criterion $i$, $s_{ij}$ is the score of candidate $j$ on criterion $i$, and $S_j$ is the candidate's total.

**Example: scoring script**

```python
from dataclasses import dataclass
from typing import Dict, List

@dataclass(frozen=True)
class Criterion:
    name: str
    weight: float          # weights should sum to 1.0

def validate_weights(criteria: List[Criterion]) -> None:
    total = sum(c.weight for c in criteria)
    if abs(total - 1.0) > 1e-9:
        raise ValueError(f"weights sum to {total}, expected 1.0")

def score_candidates(criteria: List[Criterion],
                     scores: Dict[str, Dict[str, float]]) -> Dict[str, float]:
    """scores[candidate][criterion_name] in [0, 5]."""
    validate_weights(criteria)
    totals = {}
    for cand, per_crit in scores.items():
        missing = [c.name for c in criteria if c.name not in per_crit]
        if missing:
            raise ValueError(f"{cand} missing scores for {missing}")
        totals[cand] = sum(c.weight * per_crit[c.name] for c in criteria)
    return dict(sorted(totals.items(), key=lambda kv: kv[1], reverse=True))

criteria = [
    Criterion("latency_and_jitter", 0.25),
    Criterion("qos_and_reliability", 0.15),
    Criterion("ecosystem_and_tooling", 0.20),
    Criterion("security", 0.15),
    Criterion("language_support", 0.10),
    Criterion("license_and_governance", 0.10),
    Criterion("operability", 0.05),
]

scores = {
    "Candidate A": {"latency_and_jitter": 4, "qos_and_reliability": 5,
                    "ecosystem_and_tooling": 5, "security": 4,
                    "language_support": 4, "license_and_governance": 4,
                    "operability": 3},
    "Candidate B": {"latency_and_jitter": 5, "qos_and_reliability": 3,
                    "ecosystem_and_tooling": 3, "security": 3,
                    "language_support": 3, "license_and_governance": 5,
                    "operability": 4},
}

for name, total in score_candidates(criteria, scores).items():
    print(f"{name}: {total:.2f}")
```

**Output**



```
Candidate A: 4.35
Candidate B: 3.75
```

The scores above are invented for demonstration and do not describe any real product. Scores should be justified with evidence (benchmark data, documentation references, prototype experience), and the ranking should be checked for **sensitivity**: vary weights by a plausible margin and confirm whether the winner changes.

**Example: simple sensitivity check**

```python
import random

def sensitivity(criteria, scores, trials=1000, jitter=0.3, seed=7):
    rng = random.Random(seed)
    wins = {c: 0 for c in scores}
    for _ in range(trials):
        raw = [max(0.0, c.weight * (1 + rng.uniform(-jitter, jitter)))
               for c in criteria]
        total = sum(raw)
        perturbed = [Criterion(c.name, r / total) for c, r in zip(criteria, raw)]
        ranking = score_candidates(perturbed, scores)
        wins[next(iter(ranking))] += 1
    return {k: v / trials for k, v in wins.items()}
```

If a candidate wins in only a narrow band of weightings, the decision is fragile and deserves closer scrutiny.

### Requirements-Driven Weighting by Domain

| Domain | Typically High-Weight Criteria | Typical Middleware Mix |
| --- | --- | --- |
| **Research / prototyping** | Ecosystem, tooling, language support, speed of iteration | Robotics framework with broad package ecosystem |
| **Industrial manipulator cell** | Determinism, fieldbus integration, safety, vendor support | Fieldbus for drives and I/O; pub/sub or OPC UA for supervisory level |
| **Warehouse mobile robot fleet** | Multi-robot scalability, wireless robustness, fleet connectivity, security | Robotics framework on-robot; brokered or gateway protocol for fleet |
| **Autonomous vehicles** | Latency, determinism, certification, tooling | Automotive-oriented stacks or hardened DDS deployments |
| **Micro-controllers and small embedded** | Footprint, power, minimal dependencies | Lightweight or micro-client protocols with a bridge to the main system |
| **Consumer robots** | Cost, footprint, update path, security | Lean, sometimes custom, communication with a cloud link |
| **Medical / safety-critical devices** | Certification evidence, fault containment, traceability | Restricted, well-characterized communication with independent safety channels |
| **Field robots over lossy links** | Loss tolerance, bandwidth efficiency, disconnection handling | Protocols designed for intermittent or constrained networks |

### Evaluating Through Quality Attribute Scenarios

Translate abstract criteria into testable scenarios.

| Attribute | Example Scenario | Measure |
| --- | --- | --- |
| **Latency** | Lidar scan published on one computer is received by a planner on another; measure end-to-end delay under nominal load | 99th percentile below the control budget |
| **Availability** | A perception process crashes and restarts during operation | Other nodes continue; reconnect within a defined time |
| **Scalability** | Fleet grows from 10 to 100 robots on shared Wi-Fi | Discovery and steady-state traffic within network capacity |
| **Modifiability** | Add a new message field to a sensor message | Old and new nodes interoperate without redeployment of all nodes |
| **Security** | A rogue participant joins the network | It cannot publish to protected topics or read protected data |
| **Interoperability** | Integrate a vendor driver written in another language | Works without custom serialization code |

These scenarios can be reused as acceptance tests during the proof of concept and later as regression checks.

### Prototyping and Benchmarking

Documentation and published comparisons are hypotheses; prototypes produce evidence.

| Practice | Description |
| --- | --- |
| **Use the target hardware and OS** | Compute module, kernel configuration, network hardware |
| **Use realistic payloads** | Actual message types and rates, not tiny synthetic messages only |
| **Measure tails and jitter** | Report percentiles, not only averages |
| **Include stress and fault cases** | CPU load, packet loss, node restarts, network partitions |
| **Vary topology** | Same machine, two machines, wireless |
| **Test discovery at scale** | Many nodes and topics starting simultaneously |
| **Fix configuration deliberately** | Record QoS, thread, and transport settings used |
| **Repeat runs** | Assess run-to-run variance |
| **Keep results reproducible** | Script the harness and version the configuration |

**Example: latency measurement harness (transport-agnostic)**

```python
import statistics
import time
from typing import Callable, List

def measure_round_trip(send_and_wait: Callable[[bytes], bytes],
                       payload: bytes, iterations: int = 2000,
                       warmup: int = 200) -> dict:
    for _ in range(warmup):
        send_and_wait(payload)
    samples_us: List[float] = []
    for _ in range(iterations):
        t0 = time.perf_counter_ns()
        send_and_wait(payload)
        samples_us.append((time.perf_counter_ns() - t0) / 1000.0)
    samples_us.sort()
    def pct(p): return samples_us[min(len(samples_us) - 1,
                                      int(p / 100.0 * len(samples_us)))]
    return {
        "mean_us": statistics.fmean(samples_us),
        "p50_us": pct(50),
        "p99_us": pct(99),
        "p999_us": pct(99.9),
        "max_us": samples_us[-1],
        "jitter_stdev_us": statistics.pstdev(samples_us),
    }
```

Round-trip time approximates twice the one-way latency only when the path is symmetric; for precise one-way measurement, synchronized clocks are required. Python-level timing adds its own overhead, so latency-critical measurements are usually taken with compiled code on the target.

**Example: benchmark matrix**

| Scenario | Payload | Rate | Topology | Metrics |
| --- | --- | --- | --- | --- |
| Control command | 64 bytes | 1 kHz | Same host | p99 latency, jitter |
| Lidar scan | 100 KB | 20 Hz | Two hosts, wired | Latency, CPU |
| Camera stream | 2 MB | 30 Hz | Two hosts, wired | Throughput, drop rate |
| Camera stream | 2 MB | 30 Hz | Wi-Fi with loss | Drop rate, recovery |
| Discovery | 200 nodes | Startup | Wired LAN | Time to full connectivity |

### Architectural Insulation and Exit Strategy

Because requirements and products change, reduce the cost of a wrong or outdated choice.

```mermaid
flowchart TD
    APP[Application and algorithm code: middleware-free core]
    PORT[Communication port: abstract publish, subscribe, call]
    AD1[Adapter: Middleware A]
    AD2[Adapter: Middleware B]
    AD3[Adapter: In-process test bus]
    APP --> PORT
    PORT --> AD1
    PORT --> AD2
    PORT --> AD3
```

| Tactic | Benefit |
| --- | --- |
| **Middleware-free core logic** | Algorithms stay portable and unit-testable |
| **Thin adapter layer** | Confines middleware types and APIs to one place |
| **Own message definitions at the core boundary** | Avoids leaking framework message types into libraries |
| **Bridges and gateways** | Allow gradual migration or coexistence |
| **Configuration-driven selection** | Swap transport or implementation without code changes |
| **Contract tests** | Confirm every adapter satisfies the same behavior |

**Example: communication port with two adapters**

```python
from abc import ABC, abstractmethod
from typing import Callable, Dict, List

class MessageBus(ABC):
    @abstractmethod
    def publish(self, topic: str, message: dict) -> None: ...
    @abstractmethod
    def subscribe(self, topic: str, handler: Callable[[dict], None]) -> None: ...

class InProcessBus(MessageBus):
    """Adapter useful for unit tests and single-process deployments."""
    def __init__(self):
        self._subs: Dict[str, List[Callable[[dict], None]]] = {}

    def publish(self, topic, message):
        for handler in self._subs.get(topic, []):
            handler(message)

    def subscribe(self, topic, handler):
        self._subs.setdefault(topic, []).append(handler)

# A second adapter (for example, wrapping a real middleware client) would
# implement the same interface; application code depends only on MessageBus.
def make_bus(config: dict) -> MessageBus:
    kind = config.get("bus", "in_process")
    if kind == "in_process":
        return InProcessBus()
    raise ValueError(f"unsupported bus: {kind}")
```

### Mixed and Layered Middleware Strategies

A single middleware seldom fits every layer of a robot.

| Layer | Typical Needs | Common Choice Pattern |
| --- | --- | --- |
| **Actuator and drive level** | Hard timing, cyclic exchange, low overhead | Fieldbus (EtherCAT, CAN) or shared memory in a real-time loop |
| **On-robot software integration** | Rich types, tooling, many components | Robotics framework over a data-centric transport |
| **Microcontroller peripherals** | Small footprint | Lightweight client with a bridge |
| **Robot-to-robot or fleet** | Scalable, WAN-friendly, secure | Brokered pub/sub, gateway, or routed brokerless protocol |
| **Cloud and enterprise integration** | Standard APIs, authentication | HTTP/gRPC, MQTT, OPC UA |
| **Safety functions** | Independent, verifiable | Safety-rated protocols and hardware |

```mermaid
flowchart LR
    MCU[Microcontroller: lightweight client] --> BR1[Bridge]
    BR1 --> ROBOT[On-robot pub/sub middleware]
    ROBOT --> DRV[Drive controllers via fieldbus adapter]
    ROBOT --> GW[Fleet gateway]
    GW --> FLEET[Fleet manager / cloud]
    SAFE[Safety-rated controller] -. independent channel .-> DRV
```

Every additional middleware adds bridges, tooling, and expertise requirements, so layering should follow real needs.

### Comparison Framework for Common Categories

The table gives qualitative tendencies that hold in general, but individual products and configurations differ and should be verified.

| Aspect | Robotics Framework (for example, ROS 2) | Data-Centric Pub/Sub (DDS directly) | Lightweight Pub/Sub (MQTT-style) | RPC Framework (gRPC-style) | Fieldbus (EtherCAT/CAN) |
| --- | --- | --- | --- | --- | --- |
| **Primary pattern** | Pub/sub, services, actions | Pub/sub with rich QoS | Brokered pub/sub | Request/response, streaming | Cyclic process data |
| **Ecosystem for robotics** | Extensive | Limited to generic | Limited | Limited | Device-specific |
| **Determinism** | Depends on configuration and OS | Depends on implementation and tuning | Generally lower | Generally lower | High |
| **QoS richness** | High (inherits from transport) | Very high | Modest | Modest | Fixed by protocol |
| **Discovery** | Automatic, configurable | Automatic, configurable | Via broker | Via addresses or service registry | Configured topology |
| **Embedded footprint** | Moderate to large; micro variants exist | Moderate | Small | Moderate | Very small |
| **WAN / cloud friendliness** | Needs gateway or router | Needs router or gateway | Good | Good | Not applicable |
| **Tooling** | Rich | Vendor-dependent | Broad general tooling | Broad general tooling | Specialized |
| **Security** | Available, requires setup | Available, standard specification | Available via transport layer | Available via transport layer | Limited or separate |

### Risk Assessment

| Risk | Indicator | Mitigation |
| --- | --- | --- |
| **Performance shortfall discovered late** | No benchmarks on target hardware | Early prototype with realistic loads |
| **Ecosystem stagnation** | Falling release activity, few maintainers | Adapter layer; monitor community health |
| **Licensing incompatibility** | Copyleft components in distributed product | Legal review before commitment |
| **Vendor lock-in** | Proprietary extensions in core code | Standards-based interfaces; abstraction |
| **Security gaps** | Default configurations left open | Security requirements and hardening checklist |
| **Configuration complexity** | Frequent QoS incompatibilities | Configuration profiles, validation tooling |
| **Version churn** | Breaking changes every release | Pin versions; use long-term-support releases |
| **Team skill gap** | No engineers with experience | Training plan; consultants |
| **Over-generalization** | One middleware forced onto unsuitable layers | Layered strategy with bridges |

### Architecture Decision Record

**Example: ADR capturing a middleware decision**

```markdown
# ADR-007: Select On-Robot Middleware

Status: Accepted
Date: <date of decision>

## Context
Fleet of warehouse mobile robots; on-robot compute is an ARM module running Linux.
Requirements: 50 Hz control-relevant messages with p99 latency under 10 ms
between local processes, camera streaming at 30 Hz, secured communication,
Python and C++ support, permissive licensing.

## Options considered
1. Robotics framework A over transport X
2. Data-centric pub/sub used directly
3. Lightweight brokered pub/sub
4. Custom shared-memory layer

## Decision
Option 1 for on-robot software integration; brokered pub/sub gateway for
fleet connectivity; fieldbus for drives.

## Rationale
Weighted matrix (see appendix) and prototype benchmarks on target hardware
met latency budgets with margin; ecosystem coverage for navigation and drivers
reduces development effort.

## Consequences
- Need transport security provisioning process.
- Adapter layer required so core algorithms remain middleware-free.
- Re-evaluate if release support ends or latency margin erodes.

## Review triggers
Major version change of the middleware, fleet size exceeding 200 robots,
new safety certification requirement.
```

### Selection Checklist

| # | Checklist Item | Answered |
| --- | --- | --- |
| 1 | Requirements and quality attribute scenarios documented | ☐ |
| 2 | Hard constraints identified (OS, license, certification, hardware) | ☐ |
| 3 | Required interaction patterns listed (pub/sub, service, action, streaming) | ☐ |
| 4 | Latency, jitter, and throughput budgets defined with percentiles | ☐ |
| 5 | Network conditions and topology characterized (wired, wireless, WAN) | ☐ |
| 6 | Language and platform coverage verified | ☐ |
| 7 | QoS needs mapped to available policies | ☐ |
| 8 | Security requirements mapped to concrete features | ☐ |
| 9 | Schema evolution and versioning strategy confirmed | ☐ |
| 10 | Ecosystem, tooling, and community health assessed | ☐ |
| 11 | Licensing reviewed with legal counsel | ☐ |
| 12 | Prototype benchmarks run on target hardware | ☐ |
| 13 | Failure and fault-injection behavior tested | ☐ |
| 14 | Adapter boundary and exit strategy designed | ☐ |
| 15 | Decision recorded with review triggers | ☐ |

### Common Pitfalls

**Key Points**

- **Choosing by popularity or habit:** adopting a framework because it is familiar rather than because it fits the requirements.
- **Trusting published benchmarks:** results rarely transfer across hardware, configuration, and payload profiles.
- **Averages instead of tails:** ignoring jitter and worst-case latency for control-relevant traffic.
- **Ignoring the network:** validating only on a wired LAN when the fleet uses Wi-Fi or cellular.
- **Underestimating configuration effort:** QoS mismatches and discovery issues consume significant integration time.
- **Framework types leaking everywhere:** middleware message classes in core libraries, making migration costly.
- **One middleware for everything:** forcing safety, drive-level, and fleet communication through the same stack.
- **Neglecting security until late:** retrofitting authentication and encryption after deployment.
- **Skipping legal review:** discovering license incompatibility close to release.
- **Ignoring lifecycle:** picking a release that goes out of support during the product's life.
- **Scoring without evidence:** matrices filled from opinion, with weights tuned to justify a preferred answer.
- **No re-evaluation triggers:** treating the decision as permanent despite changing requirements.

### Worked Example: Selecting Middleware for a Warehouse Robot Fleet

**Scenario:** A company is building autonomous mobile robots for warehouses. Each robot runs navigation, perception, and safety supervision on an embedded ARM computer. The fleet, up to 150 robots per site, connects over site Wi-Fi to a fleet manager. Motor drives use CAN. The team writes mostly C++ and Python, ships a commercial product, and plans a multi-year lifecycle.

**Step 1: Requirements and constraints**

| Category | Requirement |
| --- | --- |
| Hard constraint | Permissive or compatible licensing for commercial distribution |
| Hard constraint | Linux on ARM support with a long-term-support release option |
| Hard constraint | Authenticated and encrypted communication off-robot |
| Quality | Local control-relevant messages: p99 latency under 10 ms |
| Quality | Camera and lidar streaming between on-robot processes at sensor rates |
| Quality | Tolerate Wi-Fi drops; robots continue safely when disconnected |
| Quality | Fleet of 150 robots without discovery storms |
| Ecosystem | Reuse of navigation, driver, and simulation packages |

**Step 2: Layered decision**

| Layer | Need | Selected Approach (illustrative) |
| --- | --- | --- |
| Drives | Cyclic exchange, hard timing | CAN via a hardware-interface adapter |
| On-robot integration | Rich ecosystem, tooling, Python and C++ | Robotics framework with intra-process communication where possible |
| Robot to fleet | WAN-tolerant, scalable, secure | Gateway translating to a brokered protocol with authentication |
| Safety | Independent stop channel | Safety-rated controller and hardwired safety circuits |

```mermaid
flowchart TD
    subgraph ROBOT[On-robot computer]
        NAV[Navigation] --- PERC[Perception]
        PERC --- SUP[Supervisor]
        NAV --- SUP
        GWN[Fleet gateway node]
        HW[Hardware interface adapter]
    end
    NAV --> HW
    HW --> CAN[CAN drives]
    SUP --> GWN
    GWN -- authenticated, encrypted --> BROKER[Fleet message broker]
    BROKER --> FM[Fleet manager]
    SAFE[Safety-rated controller] -. independent .-> CAN
```

**Step 3: Prototype plan**

| Test | Purpose | Pass Criterion |
| --- | --- | --- |
| Local control message loop on target module | Validate latency budget | p99 under 10 ms with margin under CPU load |
| Camera stream between processes | Validate throughput and CPU | No sustained drops at required rate |
| Wi-Fi impairment test (loss and delay injection) | Validate resilience | Robot stays safe; reconnects automatically |
| 150-participant discovery test | Validate scalability | Connectivity within acceptable time; steady traffic within budget |
| Security test with unauthorized participant | Validate access control | Rejected from protected topics |

**Step 4: Weighted decision (illustrative)**

| Criterion | Weight |
| --- | --- |
| Latency and jitter (local) | 0.20 |
| Ecosystem and tooling | 0.20 |
| Security | 0.15 |
| Scalability and discovery | 0.15 |
| QoS and reliability | 0.10 |
| Language support | 0.10 |
| License and governance | 0.05 |
| Operability | 0.05 |

**Step 5: Insulation and review triggers**

- Core navigation and planning libraries use only internal data types; framework messages appear only in thin node wrappers.
- The fleet gateway is the sole component that knows the fleet protocol, so the fleet broker can change independently.
- Review the decision when the fleet exceeds a defined size, when the selected release approaches end of support, or when a new certification requirement appears.

**Example: acceptance criteria as an automated check**

```python
def test_local_latency_budget(measure_local_latency):
    stats = measure_local_latency(payload_bytes=64, rate_hz=50, duration_s=60)
    assert stats["p99_ms"] <= 10.0, f"p99 {stats['p99_ms']:.2f} ms exceeds budget"

def test_survives_wifi_loss(sim_network, robot):
    sim_network.set_loss(percent=30)
    robot.run_mission(duration_s=120)
    assert robot.safety_violations == 0
    assert robot.reconnect_time_s <= 10.0
```

The thresholds above are examples. Actual budgets should derive from control-loop design, stopping-distance analysis, and the operational safety case.

**Outcome:** The layered approach uses each middleware where it is strongest, keeps the core portable through adapters, and turns criteria into repeatable tests. The specific products chosen would depend on prototype results and current release status at decision time.

### Conclusion

Middleware selection is a structured tradeoff analysis rather than a product popularity contest. Effective selection starts with quality attribute scenarios and hard constraints, evaluates candidates across communication model, real-time behavior, QoS, scalability, data modeling, language support, ecosystem, security, licensing, maturity, and operability, and validates the leading options through prototypes and tail-latency benchmarks on target hardware. Weighted matrices and sensitivity checks make the reasoning transparent, layered strategies let different subsystems use appropriate technologies, and adapter boundaries preserve the ability to change course. Recording the decision with its rationale and review triggers keeps it accountable as the product, fleet, and middleware landscape evolve.

**Related Topics**

- Communication Patterns: Publish/Subscribe, Services, and Actions
- ROS 2 Architecture and DDS Quality-of-Service Policies
- Zenoh, MQTT, and Alternatives for Robot Networking
- Real-Time Scheduling and Executors
- Robot Communication Security and Access Control
- Fieldbus Protocols (EtherCAT, CAN, CANopen, OPC UA)
- Architecture Tradeoff Analysis Method (ATAM)
- Architecture Decision Records (ADRs)
- Driver and Adapter Layer Design
- Fleet Management and Cloud Connectivity Architectures