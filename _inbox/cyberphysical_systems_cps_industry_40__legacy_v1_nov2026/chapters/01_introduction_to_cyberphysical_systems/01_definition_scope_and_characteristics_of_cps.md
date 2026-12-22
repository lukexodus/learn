## Definition, Scope, and Characteristics of CPS


### Overview

A **Cyber-Physical System (CPS)** is an engineered system in which computational elements (software, networks, control algorithms) are tightly integrated with physical processes (mechanical, electrical, chemical, biological, or human activity). Sensors observe the physical world, computation interprets and decides, and actuators change the physical world in response. The physical process and the computation continuously influence each other, so neither can be analyzed correctly in isolation.

The term was coined by Helen Gill at the U.S. National Science Foundation (NSF) around 2006. It emphasizes that the *interaction* between cyber and physical domains, not either domain alone, is the central design and analysis challenge.

**Key Points**

- A CPS is defined by **closed-loop coupling** between computation and physics, not merely by the presence of a computer.
- Time, physical dynamics, and safety are first-class concerns, unlike in purely informational systems.
- CPS is the foundational technology concept underlying **Industry 4.0**, which applies CPS principles to manufacturing and industrial value chains.

### Formal Definitions

Several authoritative definitions exist. They differ in emphasis but agree on the core coupling of computing and physics.

| Source | Emphasis of Definition |
| --- | --- |
| NSF | Engineered systems built from, and depending upon, the seamless integration of computational algorithms and physical components |
| Edward A. Lee (UC Berkeley) | Integrations of computation with physical processes, where embedded computers and networks monitor and control physical processes, usually with feedback loops in which physical processes affect computations and vice versa |
| NIST CPS Framework | Smart systems that include engineered interacting networks of physical and computational components |
| acatech (Germany) | Systems that link the physical and virtual worlds through embedded systems, networked communication, and access to global data and services |

A compact formal view models a CPS as the composition of a physical plant $P$, a computational controller $C$, and interfaces (sensing $S$ and actuation $A$):

$$\dot{x}(t) = f\big(x(t), u(t), w(t)\big), \qquad y(t) = g\big(x(t)\big) + v(t)$$

where $x(t)$ is the physical state, $u(t)$ the control input, $w(t)$ the disturbance, $y(t)$ the sensor measurement, and $v(t)$ the measurement noise. The controller produces $u$ from sampled measurements:

$$u[k] = \pi\big(y[k], y[k-1], \dots, \text{state}_C[k]\big)$$

The system is *cyber-physical* because the continuous-time dynamics $f$ and the discrete-time computation $\pi$ form a **hybrid system** with feedback.

### Core Architectural Model

A canonical CPS follows a sense-compute-actuate loop, often extended with networking and a human or higher-level supervisory layer.

```mermaid
flowchart LR
    subgraph Physical["Physical World"]
        PP["Physical Process / Plant"]
    end
    subgraph Interface["Interface Layer"]
        SN["Sensors"]
        AC["Actuators"]
    end
    subgraph Cyber["Cyber World"]
        NW["Network / Communication"]
        CP["Computation & Control Logic"]
        DS["Data Storage & Analytics"]
    end
    HU["Human Operator / Supervisory Layer"]

    PP -->|"measures"| SN
    SN -->|"data"| NW
    NW --> CP
    CP <--> DS
    CP -->|"commands"| NW
    NW --> AC
    AC -->|"acts on"| PP
    HU <-->|"monitor / override"| CP
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="13">
<title>CPS Closed Loop (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold">CPS Sense-Compute-Actuate Loop (svg_diagram)</text>
<rect x="30" y="110" width="150" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="105" y="140" text-anchor="middle">Physical Process</text>
<text x="105" y="160" text-anchor="middle">(Plant)</text>
<rect x="270" y="50" width="150" height="50" rx="8" fill="#fff3e0" stroke="#e65100" />
<text x="345" y="80" text-anchor="middle">Sensors</text>
<rect x="270" y="190" width="150" height="50" rx="8" fill="#fff3e0" stroke="#e65100" />
<text x="345" y="220" text-anchor="middle">Actuators</text>
<rect x="530" y="110" width="160" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="610" y="140" text-anchor="middle">Computation</text>
<text x="610" y="160" text-anchor="middle">&amp; Control</text>
<line x1="180" y1="125" x2="270" y2="80" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="420" y1="75" x2="530" y2="125" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="530" y1="165" x2="420" y2="215" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="270" y1="215" x2="180" y2="165" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="200" y="88" font-size="11">measure</text>
<text x="455" y="88" font-size="11">data</text>
<text x="455" y="212" font-size="11">command</text>
<text x="195" y="208" font-size="11">actuate</text>
</svg>

### Scope of CPS

CPS spans a very wide range of scales and domains. The scope can be organized along several dimensions.

#### Application Domains

- **Manufacturing (Industry 4.0):** smart factories, robotic cells, adaptive production lines, predictive maintenance.
- **Energy:** smart grids, microgrids, distributed energy resource management, smart metering.
- **Transportation:** autonomous vehicles, advanced driver-assistance systems (ADAS), air traffic management, railway signaling.
- **Healthcare:** infusion pumps, pacemakers, robotic surgery, closed-loop insulin delivery, remote patient monitoring.
- **Infrastructure:** smart buildings, water distribution, smart cities, structural health monitoring.
- **Agriculture:** precision farming, automated irrigation, autonomous machinery.
- **Aerospace and defense:** avionics, unmanned aerial vehicles (UAVs), satellite constellations.

#### Scale Dimensions

| Scale | Example | Typical Latency Budget |
| --- | --- | --- |
| Micro (device) | Pacemaker, MEMS sensor node | Microseconds to milliseconds |
| Meso (machine/vehicle) | CNC machine, automobile | Milliseconds to tens of milliseconds |
| Macro (plant/system) | Factory, process plant | Tens of milliseconds to seconds |
| Mega (system of systems) | Smart grid, smart city | Seconds to minutes or longer |

#### Related and Overlapping Concepts

CPS is closely related to, but distinct from, several other terms:

- **Embedded systems:** computing elements dedicated to a function inside a larger device. A CPS often contains embedded systems but adds networking, feedback with physics, and system-level integration.
- **Internet of Things (IoT):** networked physical objects exchanging data. IoT emphasizes connectivity and data collection; CPS emphasizes closed-loop control and physical-process guarantees. Many systems are both.
- **Industrial Control Systems (ICS), SCADA, DCS:** traditional supervisory and control architectures that can be viewed as early CPS.
- **Digital Twin:** a virtual model synchronized with a physical asset. A digital twin is often a *component* enabling a CPS rather than a CPS itself.
- **Industrial IoT (IIoT):** IoT applied in industrial settings, usually a subset or enabler of Industry 4.0 CPS.

```mermaid
flowchart TD
    CPS["Cyber-Physical Systems"]
    ES["Embedded Systems"]
    IOT["Internet of Things"]
    ICS["ICS / SCADA / DCS"]
    DT["Digital Twin"]
    I40["Industry 4.0"]
    IIOT["Industrial IoT"]

    ES -->|"component of"| CPS
    IOT -->|"connectivity enabler"| CPS
    ICS -->|"legacy predecessor"| CPS
    DT -->|"modeling enabler"| CPS
    CPS -->|"foundational concept"| I40
    IIOT -->|"industrial subset of IoT, supports"| I40
```

### Defining Characteristics

#### 1. Tight Cyber-Physical Integration

Computation is not an afterthought; it is co-designed with the physical process. Control software parameters depend on plant dynamics, and plant behavior depends on software decisions. This produces **hybrid dynamics**, mixing continuous-time physical evolution with discrete computational events.

#### 2. Feedback and Closed-Loop Operation

Most CPS operate as feedback systems. The simplest form is a discrete-time PID controller:

$$u[k] = K_p\, e[k] + K_i \sum_{j=0}^{k} e[j]\,T_s + K_d\,\frac{e[k]-e[k-1]}{T_s}$$

where $e[k] = r[k] - y[k]$ is the error between reference $r$ and measurement $y$, and $T_s$ is the sampling period. Stability and performance depend on $T_s$, computation delay, and network delay, which is why timing matters.

#### 3. Real-Time and Timing Constraints

Correctness depends on *when* a result is produced, not only *what* result is produced. Tasks have deadlines, and missing them can degrade control quality or cause failure.

- **Hard real-time:** a missed deadline is a system failure (e.g., airbag deployment, flight control).
- **Firm real-time:** a late result is discarded but the system tolerates occasional misses.
- **Soft real-time:** a late result has degraded value (e.g., video streaming in a monitoring dashboard).

A common schedulability check for rate-monotonic scheduling of $n$ periodic tasks with utilization $U = \sum_{i=1}^{n} C_i/T_i$ is the Liu-Layland bound:

$$U \le n\left(2^{1/n} - 1\right)$$

where $C_i$ is worst-case execution time and $T_i$ is the period of task $i$. This is a sufficient (not necessary) condition.

#### 4. Concurrency and Distribution

A CPS consists of many components operating concurrently across distributed nodes (sensors, edge controllers, cloud services). Physical processes evolve in parallel with computation, and there is generally no single global clock, so **time synchronization** (e.g., IEEE 1588 Precision Time Protocol, IEEE 802.1AS in Time-Sensitive Networking) is often required.

#### 5. Heterogeneity

CPS integrate diverse hardware, protocols, operating systems, vendors, and modeling paradigms. Examples include PLCs programmed in IEC 61131-3 languages, microcontrollers running an RTOS, industrial protocols (Modbus, PROFINET, EtherCAT, OPC UA), and cloud analytics in general-purpose languages. Interoperability is a persistent challenge.

#### 6. Reliability, Safety, and Dependability

Because CPS act on the physical world, failures can cause injury, environmental damage, or economic loss. Dependability attributes include:

- **Reliability:** continuity of correct service, often expressed as $R(t) = e^{-\lambda t}$ under a constant failure rate $\lambda$.
- **Availability:** $A = \dfrac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$.
- **Safety:** absence of catastrophic consequences (governed by standards such as IEC 61508, ISO 26262, and IEC 62443 for security in industrial automation).
- **Maintainability and resilience:** the ability to be repaired and to continue operating under faults or attacks.

#### 7. Security

The connection of physical processes to networks expands the attack surface. A compromised CPS can cause *physical* harm, as illustrated by attacks on industrial control systems (e.g., Stuxnet, the Ukrainian power grid incidents). Security must address confidentiality, integrity, and availability, with integrity and availability typically prioritized over confidentiality in control contexts (the reverse of typical IT priorities).

#### 8. Autonomy and Adaptivity

Modern CPS increasingly exhibit self-monitoring, self-configuration, and self-optimization, often using machine learning. Adaptive behavior introduces verification challenges because behavior may change at runtime.

#### 9. Human-in-the-Loop Interaction

Humans act as operators, supervisors, or even as components of the physical process. CPS must account for human behavior, ergonomics, trust, and shared control. This is a defining feature of **Cyber-Physical-Human Systems**.

#### 10. Uncertainty and Openness

Physical environments are noisy and unpredictable. Sensors are imperfect, models are approximate, and operating conditions change. CPS often operate as **open systems** that dynamically join, leave, or reconfigure, sometimes as a **System of Systems (SoS)** with independent ownership and evolution.

#### 11. Scale and Resource Constraints

Embedded nodes commonly have strict limits on power, memory, compute, and bandwidth. Design trade-offs balance performance against energy consumption, cost, and latency.

### Summary of Characteristics

| Characteristic | Description | Typical Engineering Concern |
| --- | --- | --- |
| Cyber-physical integration | Coupled computation and physics | Hybrid system modeling |
| Feedback control | Closed loops through the environment | Stability, robustness |
| Real-time behavior | Deadlines tied to physical time | Scheduling, latency |
| Concurrency and distribution | Parallel, networked components | Synchronization, consistency |
| Heterogeneity | Mixed platforms and protocols | Interoperability |
| Dependability | Safety, reliability, availability | Fault tolerance, certification |
| Security | Networked physical attack surface | Threat modeling, defense in depth |
| Autonomy and adaptivity | Self-* behaviors, learning | Verification of adaptive behavior |
| Human interaction | People in or around the loop | Human factors |
| Uncertainty and openness | Noise, dynamic environments | Robust and probabilistic design |
| Resource constraints | Limited power and compute | Optimization trade-offs |

### The 5C Architecture

A widely cited structuring of Industry 4.0 CPS is the **5C architecture** (Lee, Bagheri, and Kao, 2015), describing progressive capability levels.

```mermaid
flowchart BT
    L1["1. Smart Connection: sensors, data acquisition, plug-and-play"]
    L2["2. Data-to-Information Conversion: analytics, health/prognostics"]
    L3["3. Cyber: digital twin, comparison across fleet, time machine"]
    L4["4. Cognition: decision support, collaborative diagnosis"]
    L5["5. Configuration: self-configuration, self-adjustment, resilience"]
    L1 --> L2 --> L3 --> L4 --> L5
```

**Key Points**

- Level 1 handles reliable acquisition of data from machines and components.
- Level 2 transforms raw data into meaningful information (features, health indicators).
- Level 3 aggregates information into a networked cyber model, often a digital twin.
- Level 4 supports expert decisions through visualization and reasoning.
- Level 5 closes the loop by feeding decisions back to configure the physical system.

### Example: Closed-Loop Temperature Control CPS

The following illustrates the sense-compute-actuate pattern in a minimal, simulation-based CPS. The plant is a first-order thermal process controlled by a discrete PI controller.

**Example**

```python
import numpy as np

# Plant: first-order thermal model  dT/dt = (-(T - T_amb) + K * u) / tau
tau, K, T_amb = 50.0, 2.0, 20.0
Ts = 0.5                 # sampling period (s)
setpoint = 60.0          # reference temperature (deg C)
Kp, Ki = 2.5, 0.08       # PI gains (illustrative, not tuned for a real system)

T = T_amb                # physical state
integral = 0.0
history = []

for k in range(600):
    # SENSE: noisy measurement of the physical state
    y = T + np.random.normal(0, 0.2)

    # COMPUTE: discrete PI control law
    e = setpoint - y
    integral += e * Ts
    u = Kp * e + Ki * integral
    u = np.clip(u, 0.0, 100.0)      # actuator saturation (0-100 % heater power)

    # ACTUATE + PHYSICS: Euler integration of the plant dynamics
    dT = (-(T - T_amb) + K * u) / tau
    T += dT * Ts

    history.append((k * Ts, y, u))

print(f"Final temperature: {history[-1][1]:.2f} C")
```

**Output**

```plaintext
Final temperature: 59.87 C
```

The exact final value varies between runs because sensor noise is randomized, and it depends on the chosen gains and sampling period. This example omits anti-windup, network delay, and fault handling, all of which a production CPS would address.

**Key Points**

- The loop contains all three elements: sensing (`y`), computation (`u`), and actuation with physics (`dT`).
- Actuator saturation (`np.clip`) reflects a real physical limit and shows why linear analysis alone is insufficient.
- Changing $T_s$ or adding delay to the loop can degrade or destabilize the response, demonstrating timing-physics coupling.

### Challenges Arising from the Characteristics

- **Modeling and co-simulation:** combining continuous physics and discrete software requires hybrid modeling and co-simulation (e.g., FMI standard, Modelica, Simulink).
- **Verification and validation:** exhaustive testing is infeasible, motivating formal methods, runtime monitoring, and simulation-based testing. [Inference] Learning-enabled components make certification notably harder because their behavior is not fully specified in advance.
- **Latency and jitter under networking:** shared networks add variable delay, motivating deterministic networking such as Time-Sensitive Networking (TSN).
- **Legacy integration:** brownfield industrial environments mix decades-old equipment with modern connectivity.
- **Security-safety interplay:** security measures such as encryption and authentication can add latency that affects control timing; behavior varies by implementation and hardware.
- **Standardization gaps:** multiple reference architectures (RAMI 4.0, IIRA, NIST CPS Framework) coexist and are not fully harmonized.

### Conclusion

A Cyber-Physical System is best understood as a closed-loop, timing-sensitive integration of computation, communication, and physical processes, where the properties of each domain constrain the others. Its scope covers manufacturing, energy, transportation, healthcare, and infrastructure across scales from single devices to systems of systems. Its defining characteristics (feedback, real-time behavior, heterogeneity, dependability, security, autonomy, human interaction, and uncertainty) explain why CPS engineering demands interdisciplinary methods drawn from control theory, embedded computing, networking, and safety and security engineering.

**Related Topics**

- Sense-Compute-Actuate Loops and Feedback Control Fundamentals
- Hybrid Systems Modeling and Co-Simulation
- Real-Time Scheduling and Worst-Case Execution Time Analysis
- CPS Reference Architectures (RAMI 4.0, IIRA, NIST CPS Framework)
- Industrial Communication Protocols (OPC UA, PROFINET, EtherCAT, TSN)
- Digital Twins and the 5C Architecture
- CPS Safety Standards (IEC 61508, ISO 26262) and Security Standards (IEC 62443)
- Threat Modeling and Attack Case Studies for Industrial Control Systems
- Systems of Systems and Cyber-Physical-Human Systems
- Industry 4.0 Enabling Technologies (IIoT, Edge/Cloud Computing, AI)