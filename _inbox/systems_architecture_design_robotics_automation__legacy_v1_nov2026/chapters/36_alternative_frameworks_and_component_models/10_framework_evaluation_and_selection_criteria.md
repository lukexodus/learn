## Framework Evaluation and Selection Criteria


### Scope and Definitions

A **framework** is a reusable software structure that supplies infrastructure (communication, lifecycle, scheduling, configuration, tooling) and calls application code through defined extension points. A **component model** specifies what a software component is: how its interfaces are described, how its lifecycle is managed, how components are composed and connected, which execution semantics apply, and what the unit of deployment is. A **middleware** is the communication layer that moves data between components. A **platform** is the combination of framework, middleware, operating system, hardware, and tooling on which a system runs.

**Evaluation** is the gathering of evidence about candidate technologies against explicit criteria. **Selection** is the decision that combines that evidence with weights, constraints, risks, and organizational context. In Systems Architecture & Design for Robotics & Automation, this decision shapes build systems, interface definitions, threading models, deployment, assurance evidence, and team skills, so it is treated as an architectural decision rather than a tooling preference.

> Version numbers, support windows, license terms, and performance characteristics change over time. Behavior described here may vary with release, configuration, and hardware. Verify against current documentation for the exact versions under evaluation.

**Key Points**

- Evaluation produces evidence. Selection applies weights, constraints, and judgment to that evidence. Keep the two steps separate.
- Hard constraints (license, platform, deadline, safety) act as pass/fail gates. Weighted scoring is only meaningful among candidates that pass.
- Weights are fixed before scores are collected, and scores are tied to recorded evidence.
- The decision is usually made per architectural layer, not once for the whole system.
- Every selection carries an exit plan and a list of triggers for re-evaluation.

---

### 1. Why Selection Is an Architectural Decision

#### 1.1 Cost of Change and Depth of Coupling

A framework spreads through a codebase. Message types, the build system, the threading model, launch and configuration files, recording formats, and the safety case all become dependent on it. The cost of replacing it can be modeled as:

$$C_{switch} = C_{port} + C_{retest} + C_{revalidate} + C_{retrain} + C_{downtime}$$

The expected lock-in exposure over a planning horizon is the probability that a switching trigger occurs, multiplied by that cost:

$$R_{lock} = P_{trigger} \cdot C_{switch}$$

| Coupling layer | Examples | Relative cost to change [Inference] |
| --- | --- | --- |
| Build and packaging | CMake and colcon, Bazel, conda, apt packages | Low to medium |
| Interface definitions | Message and service types, IDL, schemas | Medium |
| Lifecycle and configuration | Launch files, parameters, managed lifecycle states | Medium |
| Tooling and data | Recording formats, visualization, diagnostics | Medium |
| Execution model | Executors, callback groups, task priorities, thread affinity | Medium to high |
| Assurance evidence | Test suites, safety case, certification artifacts | High |
| Team knowledge | Idioms, debugging skills, operational practice | High |

#### 1.2 Decisions Per Layer

A robotics system rarely fits one framework. Typical layers have different dominant criteria:

| Layer | Dominant criteria |
| --- | --- |
| Deadline-critical control (servo loops, interlocks) | Determinism, certified behavior, fieldbus support |
| Cell or machine coordination | Safety integration, cycle-time determinism, PLC interoperability |
| Perception, planning, navigation | Ecosystem breadth, tooling, accelerator support |
| Fleet and cloud services | Scalability, network resilience, security, observability |
| Operator interfaces | Web and UI tooling, authentication, latency tolerance |

**Key Points**

- Selecting per layer and defining explicit boundaries (network protocols, OPC UA, gRPC, fieldbus) is normal practice.
- The boundary between layers is itself a selection decision and often the most durable one.

---

### 2. The Evaluation Process

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" role="img" aria-labelledby="funnel-title">
<title id="funnel-title">Framework Evaluation Funnel (svg_diagram)</title>
<rect x="0" y="0" width="800" height="440" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Framework Evaluation Funnel (svg_diagram)</text>
<rect x="80" y="50" width="640" height="62" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="400" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">1. Long list: 10 to 20 candidates</text>
<text x="400" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Frameworks, middleware, component models, vendor stacks</text>
<rect x="140" y="122" width="520" height="62" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="400" y="148" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">2. Knockout gates: 3 to 5 remain</text>
<text x="400" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">License, platform, real-time, safety, and security must-haves</text>
<rect x="200" y="194" width="400" height="62" rx="8" fill="#fff8e1" stroke="#f9a825" stroke-width="1.5" />
<text x="400" y="220" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">3. Weighted scoring: top 2 or 3</text>
<text x="400" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Evidence-backed scores and sensitivity analysis</text>
<rect x="260" y="266" width="280" height="62" rx="8" fill="#fce4ec" stroke="#c2185b" stroke-width="1.5" />
<text x="400" y="292" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">4. Prototype spike: 1 or 2</text>
<text x="400" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Vertical slice on target hardware</text>
<rect x="320" y="338" width="160" height="62" rx="8" fill="#ede7f6" stroke="#5e35b1" stroke-width="1.5" />
<text x="400" y="364" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">5. Decision</text>
<text x="400" y="384" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Selected + fallback</text>
<path d="M480,369 L760,369 L760,81 L722,81" fill="none" stroke="#37474f" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#fa)" />
<text transform="translate(782,225) rotate(-90)" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">re-evaluate on triggers</text>
<text x="400" y="424" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#37474f">Weights are fixed before scoring. Exclusion reasons are recorded at every stage.</text>
</svg>

```mermaid
flowchart TD
    A["Frame decision scope and stakeholders"] --> B["Capture ASRs and quality attribute scenarios"]
    B --> C["Build long list of candidates"]
    C --> D{"Knockout gates pass?"}
    D -->|No| X["Record exclusion reason"]
    D -->|Yes| E["Fix criteria and weights before scoring"]
    E --> F["Gather evidence: docs, code review, benchmarks, references"]
    F --> G["Score and run sensitivity analysis"]
    G --> H{"Ranking robust and evidence sufficient?"}
    H -->|No| F
    H -->|Yes| I["Prototype spike on riskiest requirements"]
    I --> J{"Spike meets acceptance criteria?"}
    J -->|No| K["Eliminate candidate or revisit shortlist"]
    K --> G
    J -->|Yes| L["Record decision, consequences, and exit plan"]
    L --> M["Monitor triggers and re-evaluate"]
    M -->|trigger fires| B
```

| Step | Activity | Output artifact |
| --- | --- | --- |
| 1 | Frame the decision scope, layer, stakeholders, and time horizon | Decision scope statement |
| 2 | Capture architecturally significant requirements (ASRs) and constraints | Requirements register, quality attribute scenarios |
| 3 | Build the long list across categories, including "do nothing" and "build in-house" | Candidate list |
| 4 | Apply knockout gates | Pass/fail table with reasons |
| 5 | Define criteria and weights, and get stakeholder sign-off | Weighted criteria tree |
| 6 | Gather evidence (documentation, code review, benchmarks, references) | Evidence log with grades |
| 7 | Score, then analyze sensitivity | Scorecard, robustness analysis |
| 8 | Build a prototype spike on the riskiest requirements | Measured results against acceptance criteria |
| 9 | Decide and record, including an exit plan | Architecture decision record |
| 10 | Monitor triggers and review on a cadence | Re-evaluation schedule |

An **architecturally significant requirement (ASR)** is a requirement that strongly constrains the architecture, for example a hard deadline, a safety integrity target, or a multi-vendor interoperability need.

**Key Points**

- Include "build a thin in-house layer" and "do nothing" as candidates. They anchor the comparison.
- Record why each candidate was excluded. This prevents re-litigating the same options later.

---

### 3. Candidate Landscape

#### 3.1 Framework and Component Model Families

The following table lists representative families. Examples are illustrative and not exhaustive. Maintenance status and capabilities vary by project and release.

| Family | Examples | Communication model | Component model | Typical strengths | Typical limitations |
| --- | --- | --- | --- | --- | --- |
| ROS 2 ecosystem | ROS 2 with ros2_control, Nav2, MoveIt 2 | Publish/subscribe, services, actions over a pluggable middleware layer (RMW) | Nodes, managed lifecycle nodes, composable nodes, launch files, parameters | Largest open robotics ecosystem, drivers, simulation and visualization tooling | Real-time behavior needs deliberate design. Core distribution is not safety-certified. Discovery and tuning at scale need attention |
| Real-time component frameworks | Orocos Toolchain (RTT) | Data and event ports, operations, properties | Components with state machines, supervised by a deployer | Designed around deterministic component execution | Smaller community. Integration effort with newer ecosystems. Maintenance activity varies [Unverified] |
| Standardized robot component models | OpenRTM-AIST (OMG RTC specification) | Data ports and service ports | RT-Components with execution contexts | Standardized component model, graphical composition tooling | Smaller global community. Bridging effort to other ecosystems |
| Model-driven component frameworks | SmartSoft with SmartMDSD, RobMoSys-derived approaches | Predefined communication patterns | Components with explicit service interfaces, model-driven toolchain | Separation of roles, composability by construction | Smaller adoption. Toolchain learning curve |
| Lightweight messaging frameworks | LCM, eCAL, ZeroMQ-based, MOOS-IvP | Pub/sub over UDP multicast, TCP, or shared memory (MOOS uses a central database) | Minimal. The application defines structure | Low overhead, simple mental model | Lifecycle, tooling, and conventions are self-built |
| Dataflow frameworks | dora-rs, Apollo Cyber RT | Typed dataflow graphs | Nodes or operators declared in graph descriptions | Explicit dataflow, performance focus | Younger or platform-tied. Evaluate ecosystem maturity |
| Automation-centric runtimes | IEC 61131-3 PLC runtimes (for example CODESYS, TwinCAT), IEC 61499 (Eclipse 4diac) | Cyclic tasks with process images, fieldbuses, OPC UA | Program organization units, function blocks, event-driven function blocks | Determinism, fieldbus integration, familiarity to automation engineers, safety PLC options | Limited high-level perception and planning libraries. Vendor licensing. Portability varies |
| Microcontroller frameworks | micro-ROS, RTOS-native application frameworks (Zephyr, FreeRTOS) | Client-to-agent protocols, custom protocols | Tasks and threads | Low footprint, close to hardware | Agent dependency, feature subsets, constrained debugging |
| Automotive service-oriented platforms | AUTOSAR Adaptive Platform | Service-oriented communication (for example SOME/IP or DDS bindings) | Adaptive applications under execution management | Alignment with automotive safety processes | Membership and licensing, heavy process, narrower robotics ecosystem |
| Model-based design toolchains | Drake systems framework, Simulink with code generation | Block-diagram dataflow | Systems or blocks with explicit state | Verification-friendly modeling, simulation | Different paradigm from message-passing frameworks. Commercial licensing for some tools |
| Hardware-vendor accelerated stacks | GPU-accelerated ROS 2 packages (for example Isaac ROS), vendor robot SDKs | Usually layered on ROS 2 or vendor protocols | Inherited from the base framework | Optimized for specific accelerators | Tied to hardware and driver stacks |

ROS 1 Noetic reached end of life in 2025, so new projects typically do not evaluate it as a forward-looking candidate. Existing ROS 1 systems are a migration question rather than a selection question.

#### 3.2 Communication Middleware Options

Middleware can be selected independently of the framework when the framework allows it. A middleware abstraction layer such as the ROS 2 RMW interface makes the middleware a separate evaluation target.

| Option | Model | Strengths | Considerations |
| --- | --- | --- | --- |
| DDS (Data Distribution Service) with the RTPS wire protocol | Brokerless, typed data-centric pub/sub with rich QoS (reliability, durability, deadline, liveliness, history) | Mature QoS model, multiple implementations (for example Fast DDS, Cyclone DDS, Connext) | Multicast discovery can misbehave on Wi-Fi and across subnets. Tuning required at scale. Implementation differences matter |
| Zenoh | Pub/sub plus query, with routers and brokerless peers | Designed for constrained and wide-area networks, reduced discovery traffic | Check the tier and maturity of the RMW integration for your distribution [Unverified] |
| MQTT | Broker-based pub/sub with three QoS levels | Lightweight, ubiquitous in IoT and cloud telemetry | No native schema or rich QoS. Broker is a dependency |
| gRPC | HTTP/2 request/response and streaming RPC with Protobuf | Strong typing, language support, service tooling | Not designed for hard real-time loops |
| OPC UA (client/server and PubSub) | Information-model-based industrial communication | Vendor-neutral industrial interoperability, companion specifications including robotics | Heavier stack, model design effort |
| Shared-memory transports (for example iceoryx) | Zero-copy intra-host IPC | Very low latency for large payloads on one host | Same-host only. Integration with the framework required |
| ZeroMQ | Socket library with brokerless patterns | Flexible and simple | No schema, discovery, or lifecycle by itself |
| Fieldbus (EtherCAT, PROFINET, EtherNet/IP) | Cyclic process data | Hard real-time determinism | Needs controller or PLC-class master. Not general messaging |

**Key Points**

- Evaluate the framework, the middleware, and the OS configuration as separate variables. Mixing them in one benchmark makes it impossible to attribute a result.
- The middleware choice often has a larger effect on field problems (discovery, loss on wireless links) than the framework choice.

---

### 4. Criteria Taxonomy

```mermaid
mindmap
  root((Selection criteria))
    Fit
      Functional coverage
      Component model
      Language and platform
    Runtime
      Latency and jitter
      Throughput
      Footprint
      Determinism
    Dependability
      Safety and assurance
      Security
      Reliability
      Observability
    Ecosystem
      Community and governance
      Tooling
      Drivers and libraries
    Business
      Licensing
      Total cost of ownership
      Support
      Lock-in
    People
      Skills
      Documentation
      Hiring and training
```

#### 4.1 Functional Fit and Component Model

| Criterion | What to assess | Typical evidence |
| --- | --- | --- |
| Domain coverage | Availability of drivers, perception, planning, navigation, manipulation, simulation | Gap analysis against a bill of required capabilities |
| Interface description | Typed messages or IDL, schema evolution rules, code generation | Sample interface defined and evolved |
| Lifecycle management | Managed states (for example unconfigured, inactive, active), deterministic start and stop order, error states | Lifecycle demo with failure injection |
| Composition | Static or dynamic composition, in-process composition, multi-language mixing | Prototype with mixed components |
| Execution model | Threading, callback groups, periodic tasks, priorities, control over thread affinity | Documentation review plus tracing |
| Configuration | Parameters, runtime reconfiguration, validation, environment overlays | Configuration drill |
| Deployment | Process and container mapping, multi-host, over-the-air update | Deployment to target hardware |
| Language bindings | C++, Python, Rust, Java, IEC 61131-3 languages | Binding maturity review |
| Extensibility | Plugin mechanisms, custom types and transports | Write one extension |

#### 4.2 Real-time, Performance, and Resources

| Criterion | What to assess | Metric |
| --- | --- | --- |
| Latency | One-way and round-trip, by payload size and topology | p50, p99, max |
| Jitter | Variation in latency and periodic task timing | Standard deviation, p99 minus p50, period error |
| Throughput | Sustained message and byte rate | Messages per second, MB per second |
| Determinism | Allocation in hot paths, lock usage, priority inheritance, executor ordering | Code review, tracing, cyclic test |
| Footprint | Memory, binary size, idle CPU, per-component overhead | Measured on target |
| Scalability | Number of components, topics, hosts, and robots | Discovery traffic and latency versus scale |
| Start-up time | Time to a fully connected, active system | Seconds on target |
| Network behavior | Behavior under loss, delay, and reconnection on wireless links | Fault injection with traffic shaping |
| Power | Energy draw for battery-powered platforms | Measured watts under workload |

PREEMPT_RT (merged into the mainline Linux kernel for supported architectures as of 6.12) and RTOS options affect what is achievable. The framework determines how much of that determinism the application can use.

#### 4.3 Interoperability and Data

| Criterion | What to assess |
| --- | --- |
| Schema evolution | Rules for adding and removing fields without breaking old nodes |
| QoS and delivery semantics | Reliability, durability, ordering, liveliness |
| Discovery | Multicast, discovery server, router-based, static configuration |
| Bridging | Gateways to other frameworks, OPC UA, MQTT, gRPC, web clients (for example rosbridge) |
| Standard data formats | Recording formats (for example rosbag2 with SQLite3 or MCAP storage), robot description formats (URDF, SDF), point cloud and image formats |
| Time | Clock abstraction, simulated time, synchronization (PTP per IEEE 1588, NTP) |
| Industrial standards | OPC UA robotics companion specifications (OPC 40010 family), IEC 61499, PLCopen motion |

#### 4.4 Safety and Assurance

| Criterion | What to assess |
| --- | --- |
| Certification status | Whether the runtime, OS, or toolchain carries certification evidence for the target standard |
| Isolation of non-safety software | Partitioning, separate safety controller, hypervisor, hardwired interlocks |
| Documentation | Requirements, design documents, and traceability available for assessment |
| Static analysis and coding standards | Compatibility with the coding rules required by the safety process |
| Toolchain qualification | Compiler, generator, and test tool qualification needs |
| Defensive features | Heartbeats, liveliness, watchdogs, health monitoring |
| Pre-existing software argument | Feasibility of a proven-in-use or software-of-unknown-provenance argument |

Standards that may apply depend on the application and the risk assessment. Examples include IEC 61508 (functional safety), ISO 13849-1 and IEC 62061 (machinery control systems), ISO 10218 (industrial robots), ISO 13482 (personal care robots), ISO 3691-4 (driverless industrial trucks), ISO 26262 (road vehicles), and IEC 62304 (medical device software). The EU Machinery Regulation (EU) 2023/1230 is scheduled to apply from January 2027 [Unverified for your product's applicability].

#### 4.5 Security and Supply Chain

| Criterion | What to assess |
| --- | --- |
| Authentication, authorization, encryption | Support for secured communication (for example SROS2 using DDS-Security in ROS 2) and its operational burden |
| Default exposure | Whether defaults are open or unauthenticated, and what network exposure results |
| Vulnerability handling | Disclosure policy, patch cadence, backporting to LTS releases |
| Software bill of materials | SBOM generation (SPDX or CycloneDX), dependency count, transitive risk |
| Release integrity | Signed releases and reproducible builds |
| Project security practices | Indicators such as OpenSSF Scorecard results |
| Secure development lifecycle | Alignment with IEC 62443-4-1 and component requirements in IEC 62443-4-2 |
| Regulatory | EU Cyber Resilience Act obligations apply in phases between 2026 and 2027 [Unverified for your product's applicability] |

#### 4.6 Reliability, Operations, and Observability

| Criterion | What to assess |
| --- | --- |
| Fault containment | Effect of a component crash on the rest of the system |
| Supervision | Restart policies, systemd or container supervision, lifecycle recovery |
| Tracing | Support for low-overhead tracing (for example ros2_tracing based on LTTng) |
| Logging and metrics | Structured logs, diagnostics aggregation |
| Record and replay | Deterministic replay of recorded data through the full graph |
| Visualization | Tools for live inspection and post-hoc analysis |
| Long-run stability | Soak-test behavior (memory growth, handle leaks) |
| Upgrade path | API and ABI stability policy, deprecation windows, rollback procedure |
| Fleet operations | Remote update, configuration management, health reporting |

#### 4.7 Ecosystem, Maturity, and Governance

| Criterion | What to assess |
| --- | --- |
| Release cadence and support windows | LTS length, end-of-support dates (for ROS 2, release and platform policy is described in REP 2000) |
| Governance | Foundation or single-vendor control, decision process, roadmap transparency |
| Maintainer depth | Number of active maintainers and organizations ("bus factor") |
| Responsiveness | Median time to first response and fix for issues and pull requests |
| Adoption | Use in comparable products and independent references |
| Commercial support | Availability, service levels, integrator network |
| Documentation | Completeness, accuracy, and example quality |
| Stability policy | Backward compatibility guarantees and deprecation practice |

Star counts and download counts are weak maturity indicators. Release history, maintainer diversity, and issue responsiveness are stronger.

#### 4.8 Licensing and Legal

| License type | Examples | Implication |
| --- | --- | --- |
| Permissive | Apache-2.0, BSD-3-Clause, MIT | Few obligations, generally compatible with proprietary products. Apache-2.0 includes an explicit patent grant |
| Weak copyleft | LGPL, MPL-2.0, EPL-2.0 | Obligations on modified files or library relinking. Linking mode matters |
| Strong copyleft | GPL | Distribution of a combined work can require releasing source under the same license |
| Network copyleft | AGPL | Obligations can extend to network use |
| Commercial | Proprietary runtimes and tools | Per-seat, per-robot, or per-runtime fees, possible hardware lock, export control |

Check the licenses of the framework, its transitive dependencies, model weights, datasets, and tools. Use license scanning during the long-list stage. This is not legal advice, and a qualified specialist should review the final shortlist.

#### 4.9 Cost

Total cost of ownership over horizon $T$ with discount rate $r$:

$$TCO = \sum_{t=0}^{T} \frac{C_t}{(1+r)^t}, \qquad C_t = C^{lic}_t + C^{eng}_t + C^{infra}_t + C^{train}_t + C^{support}_t + C^{risk}_t$$

The risk term is the expected cost of identified risks $k$ with probability $P_k$ and impact $I_k$:

$$C^{risk}_t = \sum_k P_k \, I_k$$

Engineering cost usually dominates license cost. Include integration, migration, certification, and skill-gap costs, not only purchase price.

#### 4.10 People and Organization

| Criterion | What to assess |
| --- | --- |
| Existing skills | Team experience with the language, tools, and debugging practice |
| Hiring market | Availability of engineers and integrators |
| Training cost | Time to productivity for new team members |
| Organizational fit | Alignment with existing PLC, IT, and cloud practices |
| Supplier relationships | Existing contracts and support channels |

**Key Points**

- Organize criteria in a tree, with 6 to 12 top-level criteria. More than that dilutes weights and invites double counting.
- Avoid correlated criteria that measure the same thing twice (for example "community size" and "number of packages").

---

### 5. Requirements as Quality Attribute Scenarios

A **quality attribute scenario (QAS)** makes a non-functional requirement testable. It has six parts: source, stimulus, artifact, environment, response, and response measure. The ISO/IEC 25010 product quality model is a useful checklist of attributes. The 2011 edition lists functional suitability, performance efficiency, compatibility, usability, reliability, security, maintainability, and portability. The 2023 revision renames and extends some of them (interaction capability, flexibility, and safety). Verify against the edition your organization uses.

| Attribute | Stimulus and environment | Required response | Response measure |
| --- | --- | --- | --- |
| Performance | Camera driver publishes 1920x1080 frames at 30 Hz to a perception component on the same host with eight other components active | Frame delivered to subscriber | p99 latency at most 5 ms and under 10 percent of one CPU core |
| Recoverability | Perception process crashes during operation | Supervisor restarts it and it rejoins the graph without restarting motion components | Recovery within 2 s, zero spurious motion commands |
| Modifiability | A different motion planner must replace the current one | Replacement performed without changes to other components | At most 2 person-weeks, zero changes outside the adapter |
| Security | An unauthorized host on the robot network attempts to publish to a command topic | Message rejected and event logged | 100 percent of unauthorized publications rejected in test |
| Safety integration | Supervisory software stops sending heartbeats | Controller enters a safe stopped state independent of the framework | Stop within the configured time, verified by test |
| Scalability | Fleet grows from 5 to 50 robots on one wireless network | Discovery and data flows remain stable | Message loss below the stated bound, discovery time below stated limit |

An **ATAM-style utility tree** (from the SEI Architecture Tradeoff Analysis Method) refines each attribute into concrete scenarios and ranks each by business importance and technical difficulty (high, medium, low). Scenarios that are high on both axes are the ones the evaluation and the prototype must address first. ATAM also names **sensitivity points** (decisions where a small change strongly affects an attribute), **tradeoff points** (decisions that affect two attributes in opposite directions), and **risks**.

**Key Points**

- Every scoring criterion should trace to at least one scenario or constraint. Criteria without traceability invite opinion-driven scoring.
- Unmeasurable scenarios ("fast", "robust") are rewritten with a measure before evaluation starts.

---

### 6. Measuring: Benchmarking Methodology

#### 6.1 Metric Definitions

One-way latency requires a common clock:

$$L_i = t_i^{recv} - t_i^{send}$$

Round-trip time is measured on a single clock, and the estimate $L \approx R/2$ assumes symmetric paths and processing:

$$R_i = t_i^{reply} - t_i^{send}$$

Period error for a periodic task with nominal period $T$:

$$\delta_k = (t_k - t_{k-1}) - T$$

Jitter may be reported as $\sigma_L$ or as $L_{p99} - L_{p50}$. State which definition is used.

$$\mathrm{DMR} = \frac{N_{miss}}{N_{total}}, \qquad \Theta = \frac{N\,S}{T_{obs}}, \qquad c = \frac{U_{cpu}\,T_{obs}}{N}$$

Here DMR is the deadline miss ratio, $\Theta$ the throughput for $N$ messages of $S$ bytes over observation time $T_{obs}$, and $c$ the CPU-seconds consumed per message at average utilization $U_{cpu}$ (in cores).

To observe, with confidence $1-\alpha$, at least one event of probability $p$, the required sample count is:

$$n \ge \frac{\ln\alpha}{\ln(1-p)} \approx \frac{3}{p} \quad (\alpha = 0.05)$$

Observing a 1-in-1000 outlier with 95 percent confidence therefore needs about 3000 samples, and a 1-in-100000 outlier needs about 300000. Short runs cannot characterize tail latency.

A processing stage with arrival rate $\lambda$ and service time $t_{service}$ has utilization $\rho = \lambda\,t_{service}$ and requires $\rho < 1$, otherwise queues grow without bound.

#### 6.2 Schedulability Reasoning

For $n$ periodic tasks with execution time $C_i$ and period $T_i$ under fixed-priority rate-monotonic scheduling on one core, a sufficient utilization test is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

For $n = 3$ the bound is about 0.78, and it tends to $\ln 2 \approx 0.693$ as $n$ grows. Earliest-deadline-first scheduling of implicit-deadline tasks on one core is feasible when $U \le 1$. Exact response-time analysis for task $i$ iterates:

$$R_i = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

These analyses assume preemptive priority scheduling with known execution times. Framework executors do not always provide those semantics, so validate the assumption for the specific executor and threading configuration before relying on the result [Inference].

#### 6.3 Test Matrix

| Dimension | Values to cover |
| --- | --- |
| Payload size | 64 B, 1 KB, 64 KB, 1 MB, 8 MB (images, point clouds) |
| Rate | 10 Hz, 100 Hz, 1 kHz |
| Topology | Same process, same host different process, two hosts over wired link, two hosts over wireless |
| Delivery settings | Reliable and best-effort, history depth, durability |
| Load | Idle, CPU stress, memory stress, network stress |
| Fan-out | 1, 4, and 16 subscribers |
| Scale | 10, 100, and 1000 topics or components as relevant |
| Impairment | Packet loss and delay injected with traffic shaping (for example `tc netem`) |

#### 6.4 Environment Control

- Run on the target hardware class, with the target OS image, kernel, and power mode.
- Set the CPU frequency governor to performance, isolate cores for the system under test, and pin threads (`taskset`, `chrt`).
- Measure a baseline for the platform itself (for example with `cyclictest`) so OS jitter is not attributed to the framework.
- Record versions, commit hashes, configuration files, and kernel parameters with every result.
- Use available tooling for the framework (for example ros2_tracing, and the performance_test tool for ROS 2 middleware comparisons) and publish the scripts.

**Example**

A framework-agnostic closed-loop latency harness and summarizer. The `send_and_wait` callable wraps whichever transport is under test.

```python
import time
import numpy as np

def run_roundtrip(send_and_wait, n=20000, warmup=1000):
    """send_and_wait() sends one request and blocks until the reply arrives."""
    for _ in range(warmup):
        send_and_wait()
    lat_us = np.empty(n)
    for i in range(n):
        t0 = time.perf_counter_ns()
        send_and_wait()
        lat_us[i] = (time.perf_counter_ns() - t0) / 1e3
    return lat_us

def summarize(lat_us):
    p50, p95, p99, p999 = np.percentile(lat_us, [50, 95, 99, 99.9])
    return {
        "mean_us": float(lat_us.mean()),
        "stdev_us": float(lat_us.std(ddof=1)),
        "p50_us": float(p50), "p95_us": float(p95),
        "p99_us": float(p99), "p99.9_us": float(p999),
        "max_us": float(lat_us.max()),
    }

def bootstrap_ci(lat_us, q=99, reps=1000, seed=0):
    """95 percent bootstrap interval for a percentile."""
    rng = np.random.default_rng(seed)
    stats = [np.percentile(rng.choice(lat_us, size=lat_us.size, replace=True), q)
             for _ in range(reps)]
    return float(np.percentile(stats, 2.5)), float(np.percentile(stats, 97.5))
```

Results depend on hardware, OS, and transport. Run each configuration several times and report the interval, not a single value.

#### 6.5 Benchmark Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Measuring on a development laptop | Results do not transfer | Use target hardware |
| Reporting means only | Hides tail behavior | Report p50, p99, p99.9, max, and a histogram |
| Closed-loop ping-pong only | Hides queueing delay when the system falls behind ("coordinated omission") | Add an open-loop generator that sends on a fixed schedule and timestamps from the scheduled time |
| No warm-up | Initialization and caches inflate early samples | Discard warm-up, wait for endpoint matching |
| Discovery incomplete at start | Early message loss | Wait until all endpoints are matched |
| Unequal delivery settings between candidates | Unfair comparison | Align reliability, history, and durability |
| Different payload handling (copies, serialization) | Confounded results | Use identical payload types and document copy behavior |
| Single run | No variance estimate | Repeat and report intervals |
| Ignoring the OS | Kernel jitter blamed on the framework | Measure a platform baseline |

**Key Points**

- Evidence from the vendor or from a blog post is a hypothesis. Evidence from your own measurement on target hardware under representative load is a result.
- Tail latency and maximum latency matter more than the mean for control and safety-adjacent behavior.

---

### 7. Scoring and Decision Methods

#### 7.1 Knockout Gates

A **knockout gate** is a pass/fail criterion derived from a hard constraint. Weighted sums are compensatory (a high score on one criterion offsets a low score on another), which is unacceptable for must-haves. Typical gates:

- License compatible with the distribution model.
- Supported on the target OS, architecture, and hardware.
- Meets the hard deadline in a feasibility test or architectural argument.
- Does not violate a mandatory safety or regulatory requirement.
- Security baseline achievable (authentication, update mechanism).
- Supported for the required product lifetime, or a credible maintenance plan exists.

#### 7.2 Deriving Weights

| Method | Description | Use when |
| --- | --- | --- |
| Direct allocation | Stakeholders distribute 100 points | Small criteria set, aligned stakeholders |
| Rank ordering | Rank criteria, convert ranks to weights | Quick first pass |
| Swing weighting | Rate the importance of moving each criterion from its worst to best level, assign 100 to the largest swing, normalize | Reduces the tendency to call everything important |
| AHP pairwise comparison | Compare criteria in pairs on a ratio scale and compute the principal eigenvector | Larger groups, need for consistency checks |

Swing weights are normalized as $w_i = v_i / \sum_k v_k$.

#### 7.3 Scoring Scale

| Score | Meaning |
| --- | --- |
| 0 | Requirement not met or unsupported (normally triggers a knockout) |
| 1 | Major gaps, workaround is high-risk |
| 2 | Partially meets, significant effort needed |
| 3 | Meets requirement with moderate effort |
| 4 | Meets with margin, mature, used in comparable systems |
| 5 | Exceeds requirement, proven in comparable deployments |

Anchor each criterion with a measurable description for scores 1, 3, and 5, so different assessors score consistently.

#### 7.4 Utility Functions for Measured Criteria

For a lower-is-better metric $x$ with target $x_{t}$ and limit $x_{l}$:

$$u(x) = \begin{cases} 1 & x \le x_t \\ \dfrac{x_l - x}{x_l - x_t} & x_t < x < x_l \\ 0 & x \ge x_l \end{cases}$$

**Example**

```python
def utility(x, target, limit):
    """Lower-is-better metric: 1.0 at or below target, 0.0 at or above limit."""
    if x <= target:
        return 1.0
    if x >= limit:
        return 0.0
    return (limit - x) / (limit - target)

for p99 in (3.0, 12.5, 25.0):
    print(f"p99 = {p99:.1f} ms -> {utility(p99, 5.0, 20.0):.2f}")
```

**Output**



```
p99 = 3.0 ms -> 1.00
p99 = 12.5 ms -> 0.50
p99 = 25.0 ms -> 0.00
```

#### 7.5 Weighted Sum

For option $j$, criterion weights $w_i$ with $\sum_i w_i = 1$, and scores $s_{ij}$:

$$S_j = \sum_i w_i\, s_{ij}$$

**Example**

The options below are illustrative and carry no benchmark authority. Option A represents a ROS 2-based stack, B a PLC-centric runtime, C a real-time component framework, and D a candidate whose license is incompatible with the distribution model. The code applies knockout gates, ranks the survivors, tests sensitivity to the safety weight (rescaling the other weights proportionally), and finds the weight at which the top two options swap.

```python
WEIGHTS = {"realtime": 0.25, "ecosystem": 0.20, "safety": 0.20,
           "tooling": 0.15, "portability": 0.10, "cost": 0.10}

OPTIONS = {
    "A": {"realtime": 3, "ecosystem": 5, "safety": 2, "tooling": 5,
          "portability": 4, "cost": 5, "license_ok": True},
    "B": {"realtime": 5, "ecosystem": 3, "safety": 5, "tooling": 3,
          "portability": 2, "cost": 2, "license_ok": True},
    "C": {"realtime": 5, "ecosystem": 2, "safety": 3, "tooling": 2,
          "portability": 3, "cost": 4, "license_ok": True},
    "D": {"realtime": 4, "ecosystem": 4, "safety": 4, "tooling": 4,
          "portability": 4, "cost": 4, "license_ok": False},
}

KNOCKOUTS = {"realtime": 3, "safety": 2}   # minimum acceptable score per criterion

def knockout(opt):
    reasons = []
    if not opt["license_ok"]:
        reasons.append("license_ok is False")
    for crit, minimum in KNOCKOUTS.items():
        if opt[crit] < minimum:
            reasons.append(f"{crit} below minimum {minimum}")
    return reasons

def score(opt, weights):
    return sum(weights[c] * opt[c] for c in weights)

def rescale(weights, crit, new_w):
    """Set one weight and scale the others proportionally so the sum stays 1."""
    k = (1.0 - new_w) / (1.0 - weights[crit])
    out = {c: w * k for c, w in weights.items()}
    out[crit] = new_w
    return out

survivors = {}
for name, opt in OPTIONS.items():
    why = knockout(opt)
    if why:
        print(f"Excluded {name}: {'; '.join(why)}")
    else:
        survivors[name] = opt

print("Ranking at base weights:")
ranked = sorted(survivors, key=lambda n: score(survivors[n], WEIGHTS), reverse=True)
for i, n in enumerate(ranked, 1):
    print(f"  {i}. {n}  {score(survivors[n], WEIGHTS):.2f}")

print("Sensitivity to the safety weight:")
for ws in (0.20, 0.25, 0.35):
    w = rescale(WEIGHTS, "safety", ws)
    cells = " | ".join(f"{n} {score(survivors[n], w):.2f}" for n in survivors)
    best = max(survivors, key=lambda n: score(survivors[n], w))
    print(f"  w_safety={ws:.2f}: {cells}  -> best {best}")

def at(n, ws):
    return score(survivors[n], rescale(WEIGHTS, "safety", ws))

# Scores are linear in the safety weight, so two evaluations per option give the crossover.
a0, a1 = at("A", 0.0), at("A", 1.0)
b0, b1 = at("B", 0.0), at("B", 1.0)
crossover = (a0 - b0) / ((b1 - b0) - (a1 - a0))
print(f"Rank flip between A and B at w_safety = {crossover:.3f}")
```

**Output**



```
Excluded D: license_ok is False
Ranking at base weights:
  1. A  3.80
  2. B  3.70
  3. C  3.25
Sensitivity to the safety weight:
  w_safety=0.20: A 3.80 | B 3.70 | C 3.25  -> best A
  w_safety=0.25: A 3.69 | B 3.78 | C 3.23  -> best B
  w_safety=0.35: A 3.46 | B 3.94 | C 3.20  -> best B
Rank flip between A and B at w_safety = 0.226
```

The ranking changes when the safety weight rises only slightly above its base value. A decision this sensitive should not rest on the weighted sum alone. It needs better evidence on the safety criterion, a stakeholder decision on the weight, or a layered architecture that uses different options for different layers.

#### 7.6 Pairwise Comparison (AHP)

In the Analytic Hierarchy Process, a reciprocal matrix $M$ of pairwise importance ratios yields weights as the normalized principal eigenvector. The consistency index and ratio are:

$$CI = \frac{\lambda_{max} - n}{n - 1}, \qquad CR = \frac{CI}{RI_n}$$

where $RI_n$ is Saaty's random index for matrix size $n$. A ratio $CR < 0.10$ is the conventional acceptability threshold.

**Example**

```python
import numpy as np

RI = {1: 0.0, 2: 0.0, 3: 0.58, 4: 0.90, 5: 1.12,
      6: 1.24, 7: 1.32, 8: 1.41, 9: 1.45, 10: 1.49}

def ahp(M):
    M = np.asarray(M, dtype=float)
    n = M.shape[0]
    vals, vecs = np.linalg.eig(M)
    k = int(np.argmax(vals.real))
    w = np.abs(vecs[:, k].real)
    w = w / w.sum()
    lam = float(vals[k].real)
    ci = max(0.0, (lam - n) / (n - 1))
    cr = ci / RI[n] if RI[n] > 0 else 0.0
    return w, lam, cr

# Perfectly consistent matrix built from weights 0.6, 0.3, 0.1
M = [[1,   2,   6],
     [1/2, 1,   3],
     [1/6, 1/3, 1]]
w, lam, cr = ahp(M)
print("weights:", np.round(w, 3))
print(f"lambda_max: {lam:.3f}")
print(f"CR: {cr:.3f}")
```

**Output**



```
weights: [0.6 0.3 0.1]
lambda_max: 3.000
CR: 0.000
```

This matrix is perfectly consistent, which real stakeholder judgments rarely are. Array formatting varies with NumPy version. A real evaluation expects small nonzero values of $CR$ and inspects the largest inconsistencies when $CR$ exceeds the threshold.

#### 7.7 Uncertainty: Score Intervals and Rank Acceptability

When evidence is weak, score each criterion as an interval $[s^{lo}_{ij}, s^{hi}_{ij}]$ and compute bounds:

$$S^{lo}_j = \sum_i w_i\, s^{lo}_{ij}, \qquad S^{hi}_j = \sum_i w_i\, s^{hi}_{ij}$$

If the intervals of the leading options overlap, collect more evidence before deciding. Alternatively, sample weights from a Dirichlet distribution centered on the base weights, and compute the **rank acceptability index** (the fraction of samples in which each option ranks first).

```python
import numpy as np

def rank_acceptability(scores, base_w, concentration=50, n=20000, seed=42):
    """scores: {option: {criterion: score}}, base_w: {criterion: weight}."""
    rng = np.random.default_rng(seed)
    names = list(scores)
    crit = list(base_w)
    S = np.array([[scores[nm][c] for c in crit] for nm in names], dtype=float)
    alpha = concentration * np.array([base_w[c] for c in crit])
    W = rng.dirichlet(alpha, size=n)            # n x criteria
    totals = W @ S.T                            # n x options
    winners = totals.argmax(axis=1)
    return {nm: float((winners == i).mean()) for i, nm in enumerate(names)}
```

Results depend on the seed and the concentration parameter, so report both. A higher concentration means the sampled weights stay closer to the base weights.

#### 7.8 Other Methods

| Method | Idea | Use |
| --- | --- | --- |
| Pugh matrix | Compare each candidate to a baseline as better, same, or worse per criterion | Early screening with little data |
| TOPSIS | Rank by closeness to an ideal solution: $C_j = d_j^- / (d_j^+ + d_j^-)$ | Many quantitative criteria |
| Outranking (for example PROMETHEE) | Pairwise preference flows | Non-compensatory comparison |
| Pareto analysis | Keep non-dominated options | Showing tradeoffs without weights |
| Minimax regret | Choose the option with the smallest worst-case regret over scenarios | Deep uncertainty about requirements |

**Key Points**

- Freeze weights before scoring. Record any later change and the reason in the decision record.
- Do not average away disagreement. Large score spreads between assessors mean the criterion anchor is unclear.
- A close result is information: it often means the decision is cheap to reverse, so favor the option with the lower switching cost.

---

### 8. Prototype Spike

A **spike** is a time-boxed experiment that tests the riskiest requirements on realistic hardware. A common shape is a **vertical slice** that exercises the full path from sensor input to actuator command, with simulated or real hardware, through the real deployment mechanism.

#### 8.1 Design

- Choose the 3 to 5 scenarios from the quality attribute list that are high in both importance and difficulty.
- Build the same slice on each finalist, using the same hardware, data, and test procedure.
- Decide up front whether the prototype is throwaway or evolutionary. Mixing the two leads to accidental production adoption.
- Time-box the spike (2 to 6 weeks is a common range [Inference]) and define the exit criteria before starting.

#### 8.2 What to Include

| Area | Activity |
| --- | --- |
| Performance | Benchmarks from the test matrix on target hardware under representative load |
| Fault tolerance | Kill processes, drop messages, disconnect networks, corrupt inputs |
| Integration | Connect a real device driver and one external system (PLC, cloud service, vendor controller) |
| Deployment | Install on the target image, configure, update, and roll back |
| Upgrade drill | Move to a newer release of the framework and measure the porting effort |
| Observability | Trace a request through the system, replay a recording |
| Security | Enable authentication and encryption, measure overhead, verify rejection of an unauthorized participant |
| Developer experience | Time for a new engineer to add a component, build, and test |

#### 8.3 Acceptance Criteria

| Criterion | Target | Limit | Result |
| --- | --- | --- | --- |
| p99 end-to-end latency (perception to command) | 20 ms | 40 ms | measured |
| Recovery time after perception crash | 2 s | 5 s | measured |
| CPU use at full load | 50 percent | 80 percent | measured |
| Porting effort for upgrade drill | 1 day | 3 days | measured |
| Unauthorized publication rejected | 100 percent | 100 percent | measured |

Targets and limits come from the requirements and are fixed before the spike. The result column is filled only with measured values.

---

### 9. Lock-in, Risk, and Exit Strategy

#### 9.1 Ports and Adapters

A **ports and adapters** (hexagonal) architecture keeps domain logic free of framework types. The domain defines abstract ports. Adapters implement them for one framework. This reduces $C_{port}$ in the switching cost, enables tests without the framework, and allows several frameworks to coexist.

```mermaid
flowchart LR
    subgraph CORE["Application core - framework independent"]
        D["Domain logic: skills, state machines, planners"]
        P1["Port: sensor input"]
        P2["Port: motion command"]
        P3["Port: diagnostics and health"]
        D --> P1
        D --> P2
        D --> P3
    end
    subgraph ADAPTERS["Adapters - one set per framework"]
        A1["ROS 2 adapter"]
        A2["gRPC or Zenoh adapter"]
        A3["OPC UA adapter"]
        A4["Fake adapter for tests and replay"]
    end
    P1 --> A1
    P1 --> A4
    P2 --> A1
    P2 --> A3
    P3 --> A2
    P3 --> A4
    A1 --> F1["ROS 2 runtime"]
    A2 --> F2["Zenoh or gRPC runtime"]
    A3 --> F3["PLC or controller via OPC UA"]
```

**Example**

```python
import math
from typing import Callable, Protocol

class MotionPort(Protocol):
    def command_velocity(self, vx: float, wz: float) -> None: ...

class ScanPort(Protocol):
    def on_scan(self, callback: Callable[[list[float]], None]) -> None: ...

class Navigator:
    """Framework-independent application logic."""
    def __init__(self, motion: MotionPort, scans: ScanPort, stop_range_m: float = 0.5):
        self.motion = motion
        self.stop_range_m = stop_range_m
        scans.on_scan(self._handle_scan)

    def _handle_scan(self, ranges: list[float]) -> None:
        valid = [r for r in ranges if math.isfinite(r)]
        blocked = (not valid) or min(valid) < self.stop_range_m
        self.motion.command_velocity(0.0 if blocked else 0.3, 0.0)

# Adapter for one framework (ROS 2)
import rclpy
from rclpy.node import Node
from geometry_msgs.msg import Twist
from sensor_msgs.msg import LaserScan

class Ros2Adapter(Node):
    def __init__(self):
        super().__init__("navigator_adapter")
        self._pub = self.create_publisher(Twist, "cmd_vel", 10)
        self._callback = None
        self.create_subscription(LaserScan, "scan", self._scan, 10)

    def command_velocity(self, vx, wz):
        msg = Twist()
        msg.linear.x = vx
        msg.angular.z = wz
        self._pub.publish(msg)

    def on_scan(self, callback):
        self._callback = callback

    def _scan(self, msg):
        if self._callback:
            self._callback(list(msg.ranges))

# Fake adapter: tests run without any framework installed
class FakeRobot:
    def __init__(self):
        self.commands, self._cb = [], None
    def command_velocity(self, vx, wz):
        self.commands.append((vx, wz))
    def on_scan(self, cb):
        self._cb = cb
    def feed(self, ranges):
        self._cb(ranges)

def test_stops_when_blocked():
    robot = FakeRobot()
    Navigator(robot, robot)
    robot.feed([2.0, 0.3, 1.5])
    assert robot.commands[-1] == (0.0, 0.0)
```

The velocity command here is a stand-in for a real motion interface. A production system adds limits, watchdogs, and a safety layer outside this logic.

#### 9.2 Exit Plan Elements

| Element | Practice |
| --- | --- |
| Interface definitions | Keep schemas in a neutral, versioned form and generate code from them |
| Data portability | Record data in open formats (for example MCAP) and keep conversion scripts |
| Configuration | Keep tool, frame, and parameter definitions as versioned data, not code |
| Bridges | Document gateways (for example to OPC UA, MQTT, gRPC, web clients) and their maintenance status |
| Abstractions | Wrap clock, logging, parameters, and transport behind ports |
| Evidence | Keep tests and replay data that can validate a replacement |
| Cost estimate | Maintain a current estimate of $C_{switch}$ and review it at each release |

#### 9.3 Risk Register

| Risk | Probability | Impact | Mitigation | Trigger |
| --- | --- | --- | --- | --- |
| Release reaches end of support before product end of life | Medium | High | Plan migration, budget upgrades | Support date within 18 months [Inference] |
| Key maintainer or sponsor withdraws | Low to medium | High | Adapter layer, commercial support option | Release cadence drops |
| License change | Low | High | Pin versions, track announcements | Announcement |
| Latency regression after upgrade | Medium | Medium | Automated benchmarks in CI | Benchmark failure |
| Security vulnerability without timely patch | Medium | High | Network segmentation, patch process | Advisory |

**Key Points**

- Isolating the framework behind ports does not remove the need to choose well. It limits the damage when a choice becomes wrong.
- Keep adapters thin. An adapter that contains business logic recreates the lock-in it was meant to prevent.

---

### 10. Selection Guide

```mermaid
flowchart TD
    Q1{"Hard deadlines a general-purpose OS cannot meet?"}
    Q1 -->|Yes| R1["Place deadline-critical loops on RTOS, PLC runtime, or controller firmware. Framework sits above this boundary"]
    Q1 -->|No| Q2{"Must the software itself carry safety-rated functions?"}
    Q2 -->|Yes| R2["Prefer certified runtimes and tooling, or isolate the framework from safety functions"]
    Q2 -->|No| Q3{"Microcontroller target or tight memory budget?"}
    Q3 -->|Yes| R3["Evaluate micro-ROS, RTOS-native frameworks, or vendor firmware libraries"]
    Q3 -->|No| Q4{"Need a large ecosystem of drivers, planners, and simulators?"}
    Q4 -->|Yes| R4["Shortlist ROS 2 distributions and middleware options, verify support windows"]
    Q4 -->|No| Q5{"Is an IEC 61131 or IEC 61499 environment the main engineering context?"}
    Q5 -->|Yes| R5["Shortlist PLC-centric runtimes and IEC 61499 tooling, bridge to robot software via OPC UA"]
    Q5 -->|No| R6["Shortlist lightweight pub/sub or dataflow frameworks and run a spike"]
```

The tree is a screening aid, not a decision. Several branches can apply to different layers of one system.

| Scenario | Dominant criteria | Typical shortlist families | Watch-outs |
| --- | --- | --- | --- |
| Research prototype with fast iteration | Ecosystem, tooling, time to first result | ROS 2 ecosystem, Drake for control research | Weak assurance, ad hoc configuration |
| Industrial robot cell with vendor controller | Controller determinism, safety, PLC integration | PLC-centric runtime with OPC UA or fieldbus, vendor SDK boundary, ROS 2 for perception | Two toolchains, unclear ownership of interlocks |
| Autonomous mobile robot fleet | Scalability, wireless resilience, fleet management | ROS 2 with router- or discovery-server-based middleware, standard fleet interfaces | Discovery storms on Wi-Fi, map management |
| Microcontroller joint or sensor nodes | Footprint, determinism | micro-ROS, RTOS-native firmware | Agent dependency, limited debugging |
| Safety-critical (medical, automotive) | Assurance evidence, process alignment | Qualified RTOS, domain platforms (for example AUTOSAR Adaptive for automotive), framework outside the safety partition | Certification cost, tool qualification |
| Edge-AI-heavy perception | GPU data paths, zero-copy, accelerator support | ROS 2 with hardware-accelerated packages, dataflow frameworks | Accelerator vendor lock-in |
| Multi-vendor cell interoperability | Standard interfaces | OPC UA robotics companion specifications, IEC 61499, adapters | Differing version support between vendors |

---

### 11. Documenting the Decision

#### 11.1 Architecture Decision Record

An **architecture decision record (ADR)** is a short, versioned document capturing one decision. A MADR-style template:

```markdown
### ADR-014: Framework for perception and navigation layer

Status: Accepted (2026-10-06)

### Context and problem statement
(Layer scope, constraints, and the quality attribute scenarios that drive the choice.)

### Decision drivers
- p99 perception-to-command latency at most 40 ms
- Support window covers product lifetime or has a funded migration plan
- License compatible with proprietary distribution

### Considered options
- Option A, Option B, Option C, build thin in-house layer

### Decision outcome
Chosen option: "Option A", because (summary of evidence and scores).

### Consequences
- Good: ...
- Bad: ...
- Risks and mitigations: ...

### Confirmation
(Tests, benchmarks, and review dates that confirm the decision remains valid.)

### Exit plan
(Adapters, data formats, estimated switching cost, triggers.)

### Links
(Evidence log, scorecard, spike report, license review.)
```

#### 11.2 Evidence-Linked Scorecard

```yaml
criterion: realtime
weight: 0.25
metric: "p99 end-to-end latency, 1 MB payload, same host, CPU stress"
target: "5 ms"
limit: "20 ms"
candidates:
  A:
    score: 3
    evidence: [E3-bench-014, E1-docs-qos]
    confidence: medium
    notes: "Meets target only with in-process composition"
  B:
    score: 5
    evidence: [E3-bench-021]
    confidence: high
    notes: "Cyclic task, deterministic by construction"
```

| Evidence grade | Meaning |
| --- | --- |
| E0 | Vendor or marketing claim |
| E1 | Official documentation or specification |
| E2 | Independent report or community experience |
| E3 | Own measurement on target hardware under representative load |
| E4 | Field data from a comparable deployment |

A score supported only by E0 evidence is flagged as low confidence and receives a wider score interval.

#### 11.3 Evaluation Report Outline

1. Decision scope, stakeholders, and horizon.
2. Requirements, constraints, and quality attribute scenarios.
3. Candidate list and exclusion reasons.
4. Criteria, weights, and weighting method.
5. Evidence log and scorecard.
6. Sensitivity and uncertainty analysis.
7. Spike results versus acceptance criteria.
8. Risks, exit plan, and re-evaluation triggers.
9. Recommendation and ADR reference.

---

### 12. Governance and Re-evaluation

#### 12.1 Triggers

| Trigger | Typical response |
| --- | --- |
| Approaching end of support for the chosen release | Plan and budget migration or upgrade |
| License change or new dependency with restrictive license | Legal review, evaluate alternatives |
| New safety, security, or regulatory requirement | Re-run knockout gates |
| Significant requirement change (scale, payload, deadlines) | Re-run affected scenarios |
| Security incident or unpatched vulnerability | Risk review, mitigation or replacement |
| Performance regression across releases | Investigate, pin version, or change candidate |
| Loss of maintainers or sponsor | Update risk register, consider exit |
| Better alternative appears | Time-boxed reassessment against the current baseline |

#### 12.2 Technology Radar

A **technology radar** classifies technologies into rings (Adopt, Trial, Assess, Hold) so teams share a consistent view of approved choices. Place each evaluated framework in a ring, with an owner and a review date. Reviewing at a regular cadence (for example annually [Inference]) prevents stale decisions without constant churn.

**Key Points**

- Keep governance lightweight: a small architecture review group, a template, and a review cadence.
- A reviewed and refreshed decision is stronger than a perfect one made once.

---

### 13. Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Selection driven by familiarity or popularity | Resume-driven or hype-driven choice | Require weights and an evidence log before scoring |
| Weights adjusted after seeing scores | Confirmation bias | Freeze weights, record any change with justification |
| Winner changes with small weight changes | Scores too close, evidence too weak | Sensitivity analysis, gather more evidence, favor the lower switching cost |
| Benchmark favors one candidate suspiciously | Unequal configuration | Align delivery settings, payloads, hardware, and publish scripts |
| Knockout criteria discovered late | Incomplete requirements | Derive knockouts from an ASR review before building the long list |
| Stars and downloads treated as maturity | Vanity metrics | Review release history, maintainers, issue response, adoption references |
| Framework types leak into domain code | Missing abstraction | Ports and adapters, dependency lint rules |
| Real-time claims accepted from marketing | Unverified assumption | Measure on target with load and tail metrics |
| One framework forced onto every layer | Convenience bias | Select per layer with explicit boundaries |
| License reviewed at the end | Late discovery | Scan licenses during long-list stage |
| Upgrade path never tested | Stranded on an unsupported release | Include an upgrade drill in the spike |
| Safety treated as a framework feature | Misplaced assurance | Keep safety functions independent and certified separately |
| No exit plan | Lock-in surprise | Include exit plan and switching cost in the ADR |
| Team skills ignored | Underestimated ramp-up | Include skill gap in TCO and schedule |
| Evaluation in simulation only | Hardware and network effects missed | Add hardware-in-the-loop tests to the spike |

---

### 14. Worked Example: Layered Selection for a Mobile Manipulation Cell

**Scenario.** A factory cell uses a mobile base, a manipulator with a vendor controller, ML-based perception, and a PLC that owns safety interlocks and cycle coordination. The decision covers two layers: (1) perception and navigation, and (2) cell coordination and interlocks.

**Candidates (illustrative).** Option A is a ROS 2-based stack. Option B is a PLC-centric IEC 61131-3 runtime with OPC UA. Option C is a real-time component framework. Option D is excluded at the knockout stage because its license is incompatible with the distribution model.

**Step 1: Requirements.** Key scenarios include perception-to-command latency within a stated bound, recovery from a perception crash within 2 s without spurious motion, a safe stop independent of the framework on loss of supervision, and a support window covering the product lifetime or a funded migration plan.

**Step 2: Knockout.** Option D fails on license. Options A, B, and C pass the minimum real-time and safety scores.

**Step 3: Weights per layer.** Because the layers have different dominant criteria, each uses its own weights, fixed before scoring:

| Criterion | Perception and navigation | Cell coordination and interlocks |
| --- | --- | --- |
| Real-time | 0.10 | 0.30 |
| Ecosystem | 0.35 | 0.05 |
| Safety | 0.05 | 0.35 |
| Tooling | 0.25 | 0.10 |
| Portability | 0.10 | 0.10 |
| Cost | 0.15 | 0.10 |

**Step 4: Weighted scores** using the scores from the illustrative option set:

| Layer | Option A | Option B | Option C |
| --- | --- | --- | --- |
| Perception and navigation | 4.55 | 3.05 | 2.75 |
| Cell coordination and interlocks | 3.25 | 4.10 | 3.55 |

**Step 5: Spike.** Both finalists are prototyped on target hardware. The ROS 2 vertical slice (camera, inference, planner, OPC UA client) is tested for latency, crash recovery, and upgrade effort. The PLC slice is tested for interlock timing and handshake behavior with the robot controller. Acceptance values come from the requirements, and measured results replace any assumed numbers.

**Step 6: Decision.** Option A is selected for perception and navigation, and Option B for cell coordination and interlocks. The boundary between layers is an OPC UA interface with a versioned information model and a heartbeat. The certified safety functions stay in the PLC and robot safety controller, independent of the ROS 2 software.

**Step 7: Exit plan and triggers.** Perception code uses ports and adapters, recordings are stored in an open format, and the OPC UA information model is the durable contract. Triggers include the end of the chosen distribution's support window, a license change, and any new safety requirement.

**Conclusion**

Framework evaluation is an architectural decision made under uncertainty. A sound process captures requirements as measurable scenarios, applies hard constraints as knockout gates, fixes weights before scoring, links every score to graded evidence, and tests the result with sensitivity analysis and a prototype on target hardware. The decision is usually layered, with different technologies for deadline-critical control, coordination, and perception, joined by explicit and durable interfaces. Ports and adapters, open data formats, an exit plan, and defined re-evaluation triggers keep the decision reversible at an acceptable cost.

---

**Related Topics**

- ROS 2 middleware configuration, QoS tuning, and discovery strategies
- Real-time Linux (PREEMPT_RT), executors, and scheduling analysis
- OPC UA information models and the robotics companion specifications
- IEC 61499 and PLCopen motion control
- Functional safety standards and software assurance arguments
- Software supply chain security, SBOMs, and IEC 62443
- Architecture decision records and the ATAM method
- Hexagonal architecture and anti-corruption layers
- Technology radar practice and open-source governance
- Open-source license compliance and total cost of ownership analysis

**Next Steps**

- Write five quality attribute scenarios with measurable response measures for the system under design.
- Define knockout gates and freeze criteria weights with stakeholders before collecting scores.
- Build the benchmark harness and run it on target hardware with a platform baseline.
- Create a scorecard with evidence grades, and run sensitivity and rank acceptability analysis.
- Plan a time-boxed spike on the riskiest scenarios, including an upgrade drill and a failure-injection test.
- Record the decision as an ADR with an exit plan and a list of re-evaluation triggers.