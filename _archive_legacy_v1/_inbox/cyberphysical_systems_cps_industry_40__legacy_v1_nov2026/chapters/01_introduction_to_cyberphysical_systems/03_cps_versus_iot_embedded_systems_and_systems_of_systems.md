## CPS versus IoT, Embedded Systems, and Systems of Systems


### Overview

Four terms recur constantly in Industry 4.0 literature and are frequently confused: **Cyber-Physical Systems (CPS)**, the **Internet of Things (IoT)**, **embedded systems**, and **Systems of Systems (SoS)**. They are not mutually exclusive categories. They describe *different aspects* of a system, and a single real-world installation can legitimately be all four at once.

- A **Cyber-Physical System (CPS)** is an engineered system in which computation, communication, and physical processes are tightly integrated through feedback, so that the physical process and the computation continuously influence each other. The defining feature is the *closed loop between computation and physics*.
- The **Internet of Things (IoT)** is a network of uniquely identifiable physical objects ("things") equipped with sensing, computing, and communication capability, exchanging data over the Internet or other networks. The defining feature is *connectivity and data exchange*.
- An **embedded system** is a computing system dedicated to a specific function within a larger device or machine, typically under constraints on power, memory, cost, size, and timing. The defining feature is *dedicated computing inside a product*.
- A **System of Systems (SoS)** is an assembly of independently operable, independently managed constituent systems that collaborate to achieve capabilities none could provide alone. The defining feature is *organizational and operational independence of the parts*.

The unifying insight is that these terms answer different questions:

| Question | Concept That Answers It |
| --- | --- |
| Does computation close a feedback loop with physical processes? | CPS |
| Are physical objects networked and exchanging data? | IoT |
| Is the computer dedicated to and packaged within a specific device? | Embedded system |
| Are the parts independently owned, operated, and evolving? | SoS |

**Key Points**

- CPS, IoT, embedded systems, and SoS are **orthogonal lenses**, not competing technologies.
- Embedded systems are typically the *building blocks*, IoT is often the *connectivity fabric*, CPS is the *closed-loop integration paradigm*, and SoS is the *organizational architecture at scale*.
- Precise boundaries are contested in the literature; the distinctions below reflect common usage and may vary between authors and standards bodies.

### Concept Definitions in Depth

#### Embedded Systems

An embedded system combines a processor (microcontroller, microprocessor, DSP, FPGA, or SoC), memory, peripherals, and dedicated software, packaged inside a larger product to perform a specific function. Typical properties:

- **Dedicated function:** designed for a narrow task, unlike a general-purpose computer.
- **Real-time behavior:** many embedded systems must meet deadlines. For $n$ periodic tasks with worst-case execution time $C_i$ and period $T_i$, utilization is $U = \sum_{i=1}^{n} C_i/T_i$, and under rate-monotonic scheduling a sufficient schedulability test is the Liu-Layland bound:

$$U \le n\left(2^{1/n}-1\right)$$

- **Resource constraints:** limited energy, memory, compute, and cost.
- **Direct hardware interaction:** ADC/DAC converters, GPIO, timers, interrupts, and communication peripherals (SPI, I2C, UART, CAN).

An embedded system need *not* be networked and need *not* interact with physics through feedback. A digital wristwatch is embedded but not a CPS in the strict sense.

#### Internet of Things

IoT emphasizes ubiquitous identification, sensing, and connectivity. A typical IoT architecture has layers:

```mermaid
flowchart TB
    subgraph Perception["Perception Layer"]
        S["Sensors, RFID tags, actuators"]
    end
    subgraph Network["Network Layer"]
        G["Gateways and protocols: MQTT, CoAP, BLE, LoRaWAN, Zigbee, 5G"]
    end
    subgraph Platform["Platform / Middleware Layer"]
        P["Device management, data ingestion, storage"]
    end
    subgraph Application["Application Layer"]
        A["Analytics, dashboards, business services"]
    end
    S --> G --> P --> A
```

IoT is frequently **data-centric and monitoring-oriented**: devices collect data and send it to a cloud or edge platform. Many IoT deployments (asset tracking, environmental monitoring, smart meters used only for billing) contain *no* closed physical control loop, so they are IoT but not CPS in the strict sense.

**Industrial IoT (IIoT)** applies IoT to industrial settings, adding requirements for reliability, determinism, safety, and integration with operational technology (OT).

#### Cyber-Physical Systems

CPS emphasizes the *coupling* of computation and physical dynamics. The canonical model is a hybrid system with feedback. A plant with state $x(t)$, input $u(t)$, disturbance $w(t)$, and measurement $y(t)$ evolves as:

$$\dot{x}(t) = f\big(x(t), u(t), w(t)\big), \qquad y(t) = g\big(x(t)\big) + v(t)$$

with a computational controller producing:

$$u[k] = \pi\big(y[k], y[k-1], \dots\big)$$

Correctness depends on both *what* is computed and *when*, because timing, latency, and jitter alter closed-loop behavior. CPS is therefore control- and timing-centric, with safety and dependability as first-class concerns.

#### Systems of Systems

An SoS consists of constituent systems (CS) that are, per Maier's widely cited criteria, characterized by:

1. **Operational independence:** each CS can operate usefully on its own.
2. **Managerial independence:** each CS is separately owned and managed, and continues to evolve for its own purposes.
3. **Geographic distribution:** constituents are typically spread over space.
4. **Emergent behavior:** the SoS exhibits capabilities not present in any single CS.
5. **Evolutionary development:** the SoS evolves over time as constituents join, leave, or change.

Examples include a national air traffic system, a smart city, a regional power grid interconnecting multiple utilities, and a supply network linking many independent factories. Note that a single monolithic product, however complex, is generally *not* an SoS because its parts lack independent ownership and operation.

### Comparative Analysis

#### Side-by-Side Comparison

| Dimension | Embedded System | IoT | CPS | System of Systems |
| --- | --- | --- | --- | --- |
| Central idea | Dedicated computing in a device | Networked, identifiable things exchanging data | Computation-physics closed-loop integration | Collaboration among independent systems |
| Primary emphasis | Efficiency, real-time function, resource limits | Connectivity, data collection, interoperability | Feedback control, timing, dependability | Emergence, interoperability, governance |
| Networking | Optional | Essential | Common, often essential | Essential |
| Physical interaction | Often (sensing/actuation) | Sensing common, actuation optional | Essential, via feedback | Depends on constituents |
| Feedback control loop | Possible but not required | Not required | Defining characteristic | Depends on constituents |
| Timing criticality | Often high | Often relaxed (soft) | High, correctness-critical | Varies by constituent |
| Typical scale | Single device | Many devices | Device to plant to infrastructure | Multiple independent systems |
| Ownership and management | Single vendor or owner | Frequently single platform | Often a single organization, may be distributed | Multiple independent organizations |
| Safety criticality | Varies | Usually lower | Frequently high | Varies, can be high |
| Typical data flow | Local | Device to cloud and analytics | Bidirectional sensing and actuation | Peer and hierarchical exchange |

#### Set-Theoretic View

The concepts overlap heavily. A useful mental model treats them as partially overlapping sets rather than a hierarchy.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="sans-serif" font-size="13">
<title>Overlap of CPS, IoT, Embedded, and SoS (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold">Conceptual Overlap of CPS, IoT, Embedded Systems, and SoS (svg_diagram)</text>
<ellipse cx="250" cy="220" rx="190" ry="140" fill="#e3f2fd" fill-opacity="0.55" stroke="#1565c0" stroke-width="2" />
<text x="130" y="140" font-weight="bold" fill="#1565c0">Embedded Systems</text>
<ellipse cx="510" cy="220" rx="190" ry="140" fill="#fff3e0" fill-opacity="0.55" stroke="#e65100" stroke-width="2" />
<text x="560" y="140" font-weight="bold" fill="#e65100">IoT</text>
<ellipse cx="380" cy="235" rx="120" ry="90" fill="#e8f5e9" fill-opacity="0.75" stroke="#2e7d32" stroke-width="2" />
<text x="380" y="225" text-anchor="middle" font-weight="bold" fill="#2e7d32">CPS</text>
<text x="380" y="245" text-anchor="middle" font-size="11">Closed-loop</text>
<text x="380" y="261" text-anchor="middle" font-size="11">computation + physics</text>
<rect x="200" y="365" width="360" height="40" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="380" y="382" text-anchor="middle" font-weight="bold" fill="#6a1b9a">System of Systems (organizational lens)</text>
<text x="380" y="398" text-anchor="middle" font-size="11">May contain any of the above as constituents</text>
<text x="130" y="230" font-size="11">Standalone</text>
<text x="130" y="246" font-size="11">devices, e.g.</text>
<text x="130" y="262" font-size="11">digital watch</text>
<text x="560" y="230" font-size="11">Monitoring-only</text>
<text x="560" y="246" font-size="11">deployments, e.g.</text>
<text x="560" y="262" font-size="11">asset tracking</text>
</svg>

Key regions of the diagram:

- **Embedded only:** an offline microwave timer or a digital watch.
- **IoT only:** a cloud-connected weather station that only reports data, with no closed-loop control.
- **Embedded and IoT, not CPS:** a connected smart plug used solely for remote logging.
- **CPS (center):** a networked control system with sensing, computation, and actuation in a feedback loop, typically built from embedded nodes and often connected through IoT technology.
- **SoS (spanning lens):** independent constituents, each of which may itself be embedded, IoT, or CPS.

### Relationship Model

The concepts commonly stack in a compositional relationship, from component to enterprise scale:

```mermaid
flowchart BT
    E["Embedded System: node-level computing (MCU, PLC, ECU)"]
    C["CPS: closed-loop integration of computation, network, and physics"]
    I["IoT / IIoT: connectivity, cloud, edge, data services"]
    S["System of Systems: independently managed CPS and IoT constituents"]
    E -->|"embedded as node"| C
    I -->|"connectivity enabler"| C
    C -->|"constituent of"| S
    I -->|"constituent of"| S
    E -->|"constituent of, less commonly"| S
```

Interpretation:

- **Embedded systems build CPS.** The sensing nodes, controllers, and actuators of a CPS are usually embedded systems.
- **IoT connects CPS.** IoT technologies (protocols, gateways, cloud platforms) frequently provide the communication and data infrastructure for CPS, which is why the two are often combined as "IIoT-enabled CPS."
- **CPS and IoT deployments become SoS constituents.** When independently owned CPS interoperate (for example, several factories, utilities, and logistics providers), the result is an SoS.

### Detailed Discriminating Criteria

#### Test 1: Is There a Closed Physical Feedback Loop?

Ask whether the computation's output changes the physical process, and whether that changed process is then sensed and fed back into computation.

- **Yes:** the system is a CPS (e.g., a temperature-regulated furnace controller).
- **No:** the system is at most IoT or embedded (e.g., a logger that only records temperature).

A compact illustration in pseudocode distinguishes the two patterns:

**Example**

```python
# --- IoT-style monitoring: data flows one way, no physical feedback ---
def iot_monitor(sensor, cloud):
    while True:
        reading = sensor.read()              # sense
        cloud.publish("plant/temp", reading) # transmit for analytics
        # No actuation. The physical process is unaffected by this code.

# --- CPS-style closed loop: computation changes physics, physics returns ---
def cps_control(sensor, actuator, setpoint, Kp, Ki, Ts):
    integral = 0.0
    while True:
        y = sensor.read()                    # sense
        e = setpoint - y
        integral += e * Ts
        u = Kp * e + Ki * integral           # compute
        actuator.write(clamp(u, 0.0, 100.0)) # actuate -> alters the physical state
        sleep_until_next_period(Ts)          # timing is part of correctness
```

**Key Points**

- `iot_monitor` never alters the environment; its correctness does not depend on tight timing.
- `cps_control` closes the loop, so its correctness depends on $T_s$, computation delay, and actuator limits.
- A real deployment frequently *combines both*: the control loop runs locally on an embedded controller while telemetry is simultaneously published to an IoT platform.

#### Test 2: Is Timing Part of Correctness?

- Hard or firm real-time constraints tied to physical dynamics indicate CPS or real-time embedded design.
- Best-effort delivery with tolerance for seconds or minutes of latency indicates typical IoT telemetry.

#### Test 3: Are the Components Independently Owned and Operated?

- **Yes, with emergent joint behavior:** SoS.
- **No, single owner and single design authority:** a single (possibly very complex) system, not an SoS.

#### Test 4: Is the Computer Packaged Inside a Dedicated Product?

- **Yes:** it is an embedded system, regardless of whether it is networked or controls anything.

#### Decision Flow

```mermaid
flowchart TD
    Start["Given a system"] --> Q1{"Computer dedicated to and packaged in a device?"}
    Q1 -->|"Yes"| EMB["Contains embedded system(s)"]
    Q1 -->|"No"| Q2
    EMB --> Q2{"Closed feedback loop between computation and physical process?"}
    Q2 -->|"Yes"| CPSN["It is a CPS"]
    Q2 -->|"No"| Q3{"Networked things exchanging data over a network?"}
    CPSN --> Q3
    Q3 -->|"Yes"| IOTN["It has IoT characteristics"]
    Q3 -->|"No"| Q4
    IOTN --> Q4{"Constituents independently owned, operated, and evolving?"}
    Q4 -->|"Yes"| SOSN["It is also a System of Systems"]
    Q4 -->|"No"| End["Classification complete, labels can combine"]
    SOSN --> End
```

The flow is intentionally *non-exclusive*: a system can accumulate several labels.

### Worked Classification Examples

**Example**

| System | Embedded | IoT | CPS | SoS | Reasoning |
| --- | --- | --- | --- | --- | --- |
| Digital wristwatch | Yes | No | No | No | Dedicated computer, no network, no physical feedback loop |
| Cloud-connected soil moisture logger | Yes | Yes | No | No | Networked sensing only, no actuation or closed loop |
| Networked smart irrigation with valve control by moisture feedback | Yes | Yes | Yes | No | Sensing, cloud connectivity, and closed-loop actuation |
| Anti-lock braking system (ABS) in one car | Yes | No (typically) | Yes | No | Real-time closed-loop control, usually not Internet-connected |
| Modern connected vehicle with OTA updates and V2X | Yes | Yes | Yes | Often yes (fleet, traffic infrastructure) | Multiple ECUs, connectivity, control loops, and interaction with independent systems |
| Single robotic welding cell | Yes | Optional | Yes | No | Coordinated control of physical process, single owner |
| Smart factory network spanning several independent suppliers | Yes | Yes | Yes | Yes | Independent organizations, connected CPS, emergent supply-chain behavior |
| National smart grid | Yes | Yes | Yes | Yes | Independent utilities and prosumers, distributed control, emergent stability behavior |

### Distinguishing Concerns and Engineering Implications

#### Design Priorities

| Concept | Dominant Design Concerns |
| --- | --- |
| Embedded systems | Memory footprint, energy budget, deterministic execution, hardware-software co-design |
| IoT | Scalability, interoperability, device management, protocol efficiency, data volume |
| CPS | Stability and robustness of closed loops, timing analysis, safety certification, fault tolerance, hybrid modeling |
| SoS | Interface agreements, governance, emergent behavior, evolutionary architecture, trust between organizations |

#### Communication Timing

CPS control traffic and IoT telemetry traffic differ in requirements, which affects protocol and network choice:

| Traffic Type | Typical Latency Need | Typical Technologies |
| --- | --- | --- |
| Hard real-time control | Sub-millisecond to a few milliseconds, low jitter | EtherCAT, PROFINET IRT, CAN, TSN |
| Supervisory and coordination | Tens of milliseconds to seconds | OPC UA, Modbus TCP, DDS |
| Telemetry and analytics | Seconds to minutes, best effort | MQTT, CoAP, HTTP, LoRaWAN |

The values above are representative orders of magnitude, and actual requirements vary by application and standard.

#### Security and Safety Implications

- **IoT security** traditionally prioritizes confidentiality and device authentication in data flows.
- **CPS security** prioritizes integrity and availability of control, because compromised actuation can cause physical harm. Safety (IEC 61508, ISO 26262) and security (IEC 62443) must be co-engineered.
- **SoS security** adds trust and governance challenges across organizational boundaries, since no single party controls the whole system.

#### Verification Challenges

- Embedded systems: verification of code, timing (worst-case execution time analysis), and hardware interfaces.
- CPS: verification of hybrid behavior, closed-loop stability under delay and jitter, and safety properties.
- SoS: verification is inherently harder because constituents evolve independently and full system testing is often infeasible. [Inference] Practical SoS assurance therefore relies heavily on interface contracts, simulation, and runtime monitoring rather than exhaustive testing.

### SoS-Specific Concepts

SoS are commonly classified by the degree of central authority (following Maier and Dahmann-Baldwin):

| SoS Type | Central Authority | Example |
| --- | --- | --- |
| Directed | Strong central management purposefully built for the SoS | A military integrated command system |
| Acknowledged | Recognized objectives and a manager, but constituents retain independence | A national air traffic system |
| Collaborative | Voluntary cooperation toward shared goals, no enforced authority | Internet infrastructure coordination |
| Virtual | No central authority or explicit shared purpose, emergent behavior | Global financial or web ecosystems |

```mermaid
flowchart LR
    D["Directed SoS: strong central control"]
    A["Acknowledged SoS: manager with constituent independence"]
    C["Collaborative SoS: voluntary cooperation"]
    V["Virtual SoS: emergent, no central authority"]
    D -->|"decreasing central authority"| A --> C --> V
```

In Industry 4.0, the vision of **cross-company smart factories and value networks** is typically an *acknowledged or collaborative SoS* of CPS, connected through standardized interfaces such as OPC UA, the Asset Administration Shell (AAS), and reference architectures such as RAMI 4.0.

### Common Misconceptions

- **"IoT and CPS are the same thing."** They overlap but differ in emphasis. IoT is connectivity- and data-centric; CPS is control- and physics-centric. Many IoT systems have no closed loop, and many CPS (such as a standalone ABS) are not Internet-connected.
- **"Every embedded system is a CPS."** An embedded system becomes a CPS component only when it participates in a closed loop with a physical process within an integrated, engineered system.
- **"A large CPS is automatically an SoS."** Scale alone does not create an SoS. Independent ownership, operational independence, and evolution of constituents are the defining criteria.
- **"CPS requires the Internet."** Many CPS operate on isolated deterministic networks; Internet connectivity is optional and, for safety-critical systems, sometimes deliberately restricted.
- **"IIoT is just IoT with a different name."** IIoT adds requirements for determinism, reliability, safety, longevity of equipment, and integration with legacy OT, which materially change architecture and protocol choices.

### Terminology Notes

Usage varies across communities:

- The term **"Internet of Things"** originated in supply-chain and RFID contexts in the late 1990s, whereas **"Cyber-Physical Systems"** emerged from the control and embedded systems research community, notably promoted by the U.S. National Science Foundation around 2006.
- The German **"Industrie 4.0"** initiative and the term CPS are closely tied, while **"Industrial Internet"** (associated with the Industrial Internet Consortium) uses IIoT terminology for similar goals. [Inference] The differing vocabulary largely reflects different origin communities rather than fundamentally different technologies.
- Some authors treat CPS as a superset that *includes* IoT devices with actuation, while others treat IoT as the broader connectivity paradigm that *includes* CPS. Either framing is defensible depending on which criterion (closed-loop control versus connectivity) is taken as primary.

### Conclusion

Embedded systems, IoT, CPS, and SoS describe different, non-exclusive properties of engineered systems: dedicated computing inside a device (embedded), networked data-exchanging objects (IoT), tightly coupled closed-loop computation and physics (CPS), and cooperating independently managed systems (SoS). Real Industry 4.0 installations usually combine all four: embedded controllers act as nodes, IoT technologies carry data, closed-loop control makes the plant a CPS, and multi-organization value networks form an SoS. The practical skill is to classify a system by asking the four discriminating questions (dedicated packaged computer, closed physical feedback loop, networked data exchange, independent constituents) and then to apply the design, verification, security, and governance practices appropriate to each label that applies.

**Related Topics**

- Definition, Scope, and Characteristics of CPS
- Evolution from Embedded Systems, Mechatronics, and Control Theory to CPS
- Industrial IoT (IIoT) Architectures and Protocols (MQTT, CoAP, OPC UA)
- Real-Time Scheduling and Worst-Case Execution Time Analysis
- Networked Control Systems and Time-Sensitive Networking (TSN)
- SoS Engineering: Maier's Criteria, Emergence, and Architecture Frameworks
- Reference Architectures: RAMI 4.0, IIRA, and NIST CPS Framework
- Asset Administration Shell and Interoperability Standards
- Safety and Security Co-Engineering (IEC 61508, ISO 26262, IEC 62443)
- Edge, Fog, and Cloud Computing Continuum for CPS