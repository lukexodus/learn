## AUTOSAR Classic and Adaptive Platform


### Overview

AUTOSAR (AUTomotive Open System ARchitecture) is a partnership-governed standard that defines software architectures, interfaces, and a development methodology for embedded control software. It was created for automotive ECUs, but its concepts apply to any distributed, safety-relevant, real-time system, including mobile robots, off-highway machinery, and industrial automation.

AUTOSAR currently defines two runtime platforms plus shared specifications:

- **Classic Platform (CP):** statically configured, MCU-class, hard-real-time software with an OSEK-derived operating system and a generated Runtime Environment (RTE).
- **Adaptive Platform (AP):** a service-oriented, POSIX-based, C++ platform for high-performance computers (HPCs), supporting dynamic deployment and over-the-air (OTA) updates.
- **Foundation (FO):** shared protocol and methodology specifications used by both platforms (for example SOME/IP, End-to-End protection, Secure Onboard Communication, and the ARXML meta-model).

**Key Points**

- Classic optimizes for determinism, small footprints, and certifiability. Adaptive optimizes for compute performance, flexibility, and updatability.
- Both platforms are described in ARXML, an XML serialization of the AUTOSAR meta-model, so tool chains can exchange models.
- A real system usually combines the two: Classic ECUs for actuation and safety, Adaptive HPCs for perception, planning, and connectivity.
- Releases are identified in the form `RYY-MM` (for example R22-11, R23-11, R24-11). Specific APIs and cluster features vary by release, so verify against the release your toolchain implements.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 430" width="800" height="430" font-family="Helvetica, Arial, sans-serif">
<rect x="0" y="0" width="800" height="430" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">AUTOSAR Classic vs Adaptive Layering (svg_diagram)</text>
<text x="200" y="58" text-anchor="middle" font-size="15" font-weight="bold" fill="#1f3a5f">Classic Platform (MCU)</text>
<rect x="40" y="70" width="320" height="56" rx="6" fill="#dbe9f8" stroke="#1f3a5f" />
<text x="200" y="104" text-anchor="middle" font-size="13" fill="#111111">Application Layer: Software Components (SWCs)</text>
<rect x="40" y="136" width="320" height="56" rx="6" fill="#c3dbf3" stroke="#1f3a5f" />
<text x="200" y="170" text-anchor="middle" font-size="13" fill="#111111">Runtime Environment (RTE, generated)</text>
<rect x="40" y="202" width="320" height="76" rx="6" fill="#a9cbee" stroke="#1f3a5f" />
<text x="200" y="226" text-anchor="middle" font-size="13" fill="#111111">Basic Software (BSW)</text>
<text x="200" y="246" text-anchor="middle" font-size="11" fill="#111111">Services | ECU Abstraction | Complex Drivers</text>
<text x="200" y="264" text-anchor="middle" font-size="11" fill="#111111">OS (OSEK-based) | MCAL</text>
<rect x="40" y="288" width="320" height="56" rx="6" fill="#8fb8e6" stroke="#1f3a5f" />
<text x="200" y="322" text-anchor="middle" font-size="13" fill="#111111">Microcontroller (ASIL-capable MCU)</text>
<text x="600" y="58" text-anchor="middle" font-size="15" font-weight="bold" fill="#5f3a1f">Adaptive Platform (HPC)</text>
<rect x="440" y="70" width="320" height="56" rx="6" fill="#fbe5d0" stroke="#5f3a1f" />
<text x="600" y="104" text-anchor="middle" font-size="13" fill="#111111">Adaptive Applications (C++ processes)</text>
<rect x="440" y="136" width="320" height="56" rx="6" fill="#f7d3b0" stroke="#5f3a1f" />
<text x="600" y="170" text-anchor="middle" font-size="13" fill="#111111">ARA: ara::core, ara::com, ara::exec, ...</text>
<rect x="440" y="202" width="320" height="76" rx="6" fill="#f2c093" stroke="#5f3a1f" />
<text x="600" y="226" text-anchor="middle" font-size="13" fill="#111111">Functional Clusters (Platform Services)</text>
<text x="600" y="246" text-anchor="middle" font-size="11" fill="#111111">EM | CM | PHM | UCM | Diag | Crypto | IAM</text>
<text x="600" y="264" text-anchor="middle" font-size="11" fill="#111111">POSIX OS (PSE51 interface), optional hypervisor</text>
<rect x="440" y="288" width="320" height="56" rx="6" fill="#eeaf76" stroke="#5f3a1f" />
<text x="600" y="322" text-anchor="middle" font-size="13" fill="#111111">Multicore SoC / HPC hardware</text>
<line x1="200" y1="344" x2="200" y2="378" stroke="#333333" stroke-width="2" />
<line x1="600" y1="344" x2="600" y2="378" stroke="#333333" stroke-width="2" />
<rect x="40" y="378" width="720" height="34" rx="6" fill="#eeeeee" stroke="#333333" />
<text x="400" y="400" text-anchor="middle" font-size="13" fill="#111111">Vehicle/robot networks: CAN, LIN, FlexRay, Ethernet (SOME/IP, DDS binding)</text>
</svg>

### Origins and Standards Structure

| Element | Purpose |
| --- | --- |
| Classic Platform (CP) | Layered BSW, RTE, and OS for deeply embedded ECUs |
| Adaptive Platform (AP) | Service-oriented runtime on POSIX OS for HPCs |
| Foundation (FO) | Cross-platform protocols (SOME/IP, E2E, SecOC, time sync) and shared requirements |
| Acceptance Tests | Standardized conformance tests for BSW and platform implementations |
| Methodology and Templates | Meta-model, ARXML schema, and workflow descriptions |
| Application Interfaces | Standardized semantic interfaces for common vehicle functions |

AUTOSAR is automotive in origin. No official robotics profile exists, so applying it to robots means reusing its architectural patterns and, where possible, its toolchains.

### Classic Platform

#### Layered Architecture

The Classic Platform separates application software from hardware via three layers:

1. **Application Layer:** hardware-independent software components (SWCs) containing *runnable entities* (C functions).
2. **Runtime Environment (RTE):** a per-ECU, tool-generated middleware layer. It implements the virtual function bus, so SWCs communicate identically whether the peer is on the same ECU or a remote one.
3. **Basic Software (BSW):** standardized modules grouped as:
   - **Services Layer:** OS, diagnostics (Dcm, Dem), memory services (NvM), mode management (EcuM, BswM, ComM), watchdog management (WdgM), and crypto services (Csm).
   - **ECU Abstraction Layer:** hardware-independent access to peripherals (for example CanIf, EthIf, IoHwAb).
   - **Microcontroller Abstraction Layer (MCAL):** drivers for MCU peripherals (Can, Spi, Adc, Pwm, Gpt, and so on).
   - **Complex Drivers:** non-standardized drivers for timing-critical or legacy hardware, such as motor commutation and resolver decoding.

#### Software Components and Interfaces

SWC types include application SWC, sensor/actuator SWC, ECU-abstraction SWC, service SWC, composition SWC, and complex device driver.

Ports (P-ports provide, R-ports require) are typed by interfaces:

| Interface | Semantics | Typical use |
| --- | --- | --- |
| Sender-Receiver | Data distribution (queued or last-is-best) | Wheel speed, setpoints |
| Client-Server | Operation invocation (sync or async) | Calibration or service calls |
| Mode-Switch | Mode change notification | Operating mode (Drive, Standby) |
| Parameter | Calibration data | Controller gains |
| Non-Volatile Data | NV-backed data | Odometer, learned offsets |
| Trigger | Event triggering without data | Sync pulses |

**Example: ARXML sender-receiver interface and SWC (simplified)**

```xml
<AR-PACKAGE>
  <SHORT-NAME>Interfaces</SHORT-NAME>
  <ELEMENTS>
    <SENDER-RECEIVER-INTERFACE>
      <SHORT-NAME>If_WheelSpeed</SHORT-NAME>
      <DATA-ELEMENTS>
        <VARIABLE-DATA-PROTOTYPE>
          <SHORT-NAME>Speed</SHORT-NAME>
          <TYPE-TREF DEST="IMPLEMENTATION-DATA-TYPE">/DataTypes/uint16</TYPE-TREF>
        </VARIABLE-DATA-PROTOTYPE>
      </DATA-ELEMENTS>
    </SENDER-RECEIVER-INTERFACE>
  </ELEMENTS>
</AR-PACKAGE>

<APPLICATION-SW-COMPONENT-TYPE>
  <SHORT-NAME>WheelSpeedFusion</SHORT-NAME>
  <PORTS>
    <R-PORT-PROTOTYPE>
      <SHORT-NAME>LeftIn</SHORT-NAME>
      <REQUIRED-COM-SPECS>
        <NONQUEUED-RECEIVER-COM-SPEC>
          <DATA-ELEMENT-REF DEST="VARIABLE-DATA-PROTOTYPE">/Interfaces/If_WheelSpeed/Speed</DATA-ELEMENT-REF>
        </NONQUEUED-RECEIVER-COM-SPEC>
      </REQUIRED-COM-SPECS>
      <REQUIRED-INTERFACE-TREF DEST="SENDER-RECEIVER-INTERFACE">/Interfaces/If_WheelSpeed</REQUIRED-INTERFACE-TREF>
    </R-PORT-PROTOTYPE>
  </PORTS>
</APPLICATION-SW-COMPONENT-TYPE>
```

**Example: runnable using the generated RTE API**

```c
#include "Rte_WheelSpeedFusion.h"

/* Mapped by configuration to a 10 ms TimingEvent */
FUNC(void, WheelSpeedFusion_CODE) WheelSpeedFusion_Run10ms(void)
{
    uint16 left  = 0u;
    uint16 right = 0u;

    if ((Rte_Read_LeftIn_Speed(&left)   == RTE_E_OK) &&
        (Rte_Read_RightIn_Speed(&right) == RTE_E_OK))
    {
        uint16 fused = (uint16)(((uint32)left + (uint32)right) / 2u);
        (void)Rte_Write_FusedOut_Speed(fused);
    }
}
```

Generated RTE API names follow the pattern `Rte_Read_<port>_<element>` and `Rte_Write_<port>_<element>`. Exact signatures and memory-class macros depend on the generator and configuration.

#### RTE Events and Task Mapping

Runnables are triggered by RTE events: `TimingEvent`, `DataReceivedEvent`, `OperationInvokedEvent`, `InitEvent`, `BackgroundEvent`, and `SwcModeSwitchEvent`. The integrator maps runnables to OS tasks, sets their order within a task, and chooses between implicit and explicit communication semantics.

#### Operating System

The AUTOSAR OS is derived from OSEK/VDX OS:

- Fixed-priority preemptive scheduling with basic tasks (run to completion) and extended tasks (can wait on events).
- ISR category 1 (no OS service calls) and category 2 (OS-managed).
- Resources use the priority ceiling protocol, bounding priority inversion.
- Counters, alarms, and schedule tables (including time-synchronized schedule tables).
- Scalability classes: SC1 (OSEK-like), SC2 (adds timing protection), SC3 (adds memory protection), SC4 (both).
- OS-Applications group tasks, ISRs, and resources into protection domains using the MPU.
- Multicore support with spinlocks and inter-OS-application communication (IOC).

#### Startup and Mode Management

A typical sequence is: reset, startup code, `main()`, `EcuM_Init()` (pre-OS driver initialization, then `StartOS()`), and `EcuM_StartupTwo()` (post-OS initialization, with the RTE started via the BSW initialization sequence). `BswM` applies rule-based mode arbitration, and `ComM` manages communication channel states.

```c
int main(void)
{
    /* Does not return: EcuM runs pre-OS initialization and starts the OS */
    EcuM_Init();
    return 0;
}
```

#### Communication Stack



```
SWC -> RTE -> Com -> PduR -> CanIf -> Can (driver) -> CAN transceiver
                         \-> LinIf / FrIf / EthIf -> SoAd -> TcpIp (SOME/IP, DoIP)
```

- **Signal-based:** CAN, CAN FD, LIN, FlexRay, with PDU routing (PduR) and signal packing (Com).
- **Service-based (Ethernet):** SoAd, TcpIp, Sd (Service Discovery), and SOME/IP support for Classic ECUs.
- **Network management:** CanNm, UdpNm, and the generic Nm for coordinated sleep and wake-up.
- **Diagnostics:** Dcm (UDS), Dem (event memory), and DoIP for diagnostics over Ethernet.

#### Safety and Security Mechanisms

- **Memory/timing protection:** OS-Applications with MPU (SC3/SC4) and timing protection (SC2/SC4).
- **Watchdog Manager (WdgM):** alive, deadline, and logical supervision.
- **E2E protection library:** profiles using CRC, counters, and data IDs to detect corruption, repetition, loss, and masquerade of safety-relevant data.
- **Secure Onboard Communication (SecOC):** MAC-based authentication of PDUs with freshness values.
- **Crypto stack:** Csm, CryIf, and crypto drivers (software or HSM-backed); KeyM for key and certificate management; IdsM for security event reporting.

#### Schedulability Analysis

For fixed-priority preemptive scheduling, the worst-case response time of task $i$ is the fixed point of:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $C$ is worst-case execution time, $T$ is period, $B_i$ is blocking time from lower-priority tasks holding shared resources, and $hp(i)$ is the set of higher-priority tasks. Iterate from $R_i^{(0)} = C_i + B_i$ until convergence.

**Example**

| Task | $C$ (ms) | $T$ (ms) | $B$ (ms) |
| --- | --- | --- | --- |
| T1 (highest) | 1 | 5 | 0.5 |
| T2 | 2 | 10 | 0.5 |
| T3 (lowest) | 4 | 20 | 0 |

- $R_1 = 1 + 0.5 = 1.5$ ms.
- $R_2 = 2 + 0.5 + \lceil 3.5/5 \rceil \cdot 1 = 3.5$ ms (converges after one iteration).
- $R_3$: start at 4, then $4 + 1 + 2 = 7$, then $4 + 2\cdot1 + 1\cdot2 = 8$, then $8$. So $R_3 = 8$ ms.

All response times are within their periods. Utilization is $1/5 + 2/10 + 4/20 = 0.6$. Interrupt load and OS overhead must be added to a real analysis.

For cause-effect chains with sampled communication, a commonly used conservative bound on worst-case data age is:

$$L_{e2e} \le \sum_{k} \left( T_k + R_k \right)$$

summed over each task $k$ in the chain. Tighter analyses exist, and the exact bound depends on the communication semantics.

### Adaptive Platform

#### Motivation

Modern systems need to run compute-intensive workloads (machine-learning perception, sensor fusion, path planning). Classic's build-time static configuration and flash-based update model do not scale to this. Adaptive therefore provides:

- Multi-process execution on a POSIX OS with MMU-based isolation.
- Service-oriented communication with runtime service discovery.
- Dynamic installation, update, and removal of applications without reflashing the whole machine.
- Modern C++ APIs (the platform was defined against C++11/14, with later releases and coding guidelines evolving).

#### Architecture

- **Adaptive Applications (AA):** user executables that use the ARA (AUTOSAR Runtime for Adaptive Applications) APIs.
- **Functional Clusters:** platform services, some with application-facing APIs under the `ara::` namespace.
- **Operating System Interface:** a POSIX profile (the specification targets the PSE51 realtime minimal profile). Typical implementations use QNX or real-time-patched Linux, which differ in real-time guarantees.
- **Machine:** the HPC hardware, optionally virtualized with a hypervisor.

#### Functional Clusters

| Cluster | Namespace | Responsibility |
| --- | --- | --- |
| Core | `ara::core` | Basic types: `Result`, `ErrorCode`, `Optional`, `Span`, `Future`/`Promise` |
| Execution Management (EM) | `ara::exec` | Process startup, shutdown, function-group states, execution-state reporting |
| Communication Management (CM) | `ara::com` | Service-oriented communication (SOME/IP, DDS binding, signal-based) |
| State Management (SM) | (platform-internal) | Machine and function-group state arbitration |
| Platform Health Management (PHM) | `ara::phm` | Supervision (alive, deadline, logical), recovery actions |
| Persistency | `ara::per` | Key-value and file storage |
| Diagnostics | `ara::diag` | UDS and DoIP-based diagnostics, event handling |
| Log and Trace | `ara::log` | Logging and tracing |
| Cryptography | `ara::crypto` | Crypto operations, key storage |
| Identity and Access Management (IAM) | (platform-internal) | Access control for service use |
| Time Synchronization | `ara::tsync` | Synchronized time base |
| Update and Configuration Management (UCM) | (platform-internal) | OTA update of software packages |
| Network Management | (platform-internal) | Coordinated network sleep and wake-up |

#### Service-Oriented Communication

Services consist of three element types:

- **Events:** server-to-client notifications (publish/subscribe).
- **Methods:** request/response calls, optionally fire-and-forget.
- **Fields:** state with getter, setter, and notifier.

A **skeleton** (server side) offers a service. A **proxy** (client side) discovers and consumes it. Service discovery (SOME/IP-SD) matches requirers to providers at runtime.

**Example: simplified service interface description (ARXML)**

```xml
<SERVICE-INTERFACE>
  <SHORT-NAME>ObstacleDetectionService</SHORT-NAME>
  <NAMESPACES>
    <SYMBOL-PROPS>
      <SHORT-NAME>robot</SHORT-NAME>
      <SYMBOL>robot</SYMBOL>
    </SYMBOL-PROPS>
  </NAMESPACES>
  <MAJOR-VERSION>1</MAJOR-VERSION>
  <MINOR-VERSION>0</MINOR-VERSION>
  <EVENTS>
    <VARIABLE-DATA-PROTOTYPE>
      <SHORT-NAME>ObstacleList</SHORT-NAME>
      <TYPE-TREF DEST="IMPLEMENTATION-DATA-TYPE">/Types/ObstacleListType</TYPE-TREF>
    </VARIABLE-DATA-PROTOTYPE>
  </EVENTS>
  <METHODS>
    <CLIENT-SERVER-OPERATION>
      <SHORT-NAME>SetSensitivity</SHORT-NAME>
      <ARGUMENTS>
        <ARGUMENT-DATA-PROTOTYPE>
          <SHORT-NAME>level</SHORT-NAME>
          <TYPE-TREF DEST="IMPLEMENTATION-DATA-TYPE">/Types/uint8</TYPE-TREF>
          <DIRECTION>IN</DIRECTION>
        </ARGUMENT-DATA-PROTOTYPE>
      </ARGUMENTS>
    </CLIENT-SERVER-OPERATION>
  </METHODS>
</SERVICE-INTERFACE>
```

**Example: server and client (C++ sketch)**

Generated class names, namespaces, and signatures are produced by the vendor's code generator from the ARXML and vary by vendor and release. This sketch illustrates the pattern only.

```cpp
// ---- Provider (skeleton) ----
#include "robot/obstacledetectionservice_skeleton.h"

class ObstacleDetectionImpl final
    : public robot::skeleton::ObstacleDetectionServiceSkeleton {
 public:
  using ObstacleDetectionServiceSkeleton::ObstacleDetectionServiceSkeleton;

  ara::core::Future<SetSensitivityOutput> SetSensitivity(std::uint8_t level) override {
    ara::core::Promise<SetSensitivityOutput> p;
    sensitivity_ = level;
    p.set_value(SetSensitivityOutput{});
    return p.get_future();
  }

  void Publish(const ObstacleListType& list) { ObstacleList.Send(list); }

 private:
  std::uint8_t sensitivity_{5U};
};

int main() {
  ara::core::Initialize();
  auto spec = ara::core::InstanceSpecifier::Create("Perception/ObstaclePPort");
  ObstacleDetectionImpl service(spec.Value());
  service.OfferService();   // registers with Service Discovery
  // report running to Execution Management, then run the main loop
}
```

```cpp
// ---- Consumer (proxy) ----
#include "robot/obstacledetectionservice_proxy.h"

void OnObstacles(robot::proxy::ObstacleDetectionServiceProxy& proxy) {
  proxy.ObstacleList.GetNewSamples(
      [](auto sample) { /* use *sample: copy or process quickly */ });
}

// Discovery: StartFindService(handler, instanceSpecifier) is asynchronous;
// create the proxy from the returned handle, then call
// proxy.ObstacleList.Subscribe(/*cacheSize*/ 8) and
// proxy.ObstacleList.SetReceiveHandler([&]{ OnObstacles(proxy); });
```

#### Manifests

Deployment is described by three ARXML manifests:

| Manifest | Content |
| --- | --- |
| Execution Manifest | Executable properties, startup configuration, function-group states in which a process runs, resource limits |
| Service Instance Manifest | Provided and required service instances, SOME/IP or DDS binding parameters (service IDs, ports, QoS) |
| Machine Manifest | Machine-level configuration: network interfaces, function groups, crypto and time-sync configuration |

#### Process Lifecycle and Execution Management

Execution Management starts processes according to **function groups** (for example `MachineFG`, `Navigation`, `Diagnostics`) and their states. A process reports its execution state to EM.

**Example (API shape varies by release)**

```cpp
#include "ara/exec/execution_client.h"

int main() {
  ara::core::Initialize();
  ara::exec::ExecutionClient exec_client;  // construction varies by release
  // ... initialize resources, offer services, subscribe to inputs ...
  exec_client.ReportExecutionState(ara::exec::ExecutionState::kRunning);
  // ... main loop until termination is requested ...
}
```

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Starting: EM launches process
    Starting --> Running: ReportExecutionState(kRunning)
    Running --> Terminating: EM sends SIGTERM
    Terminating --> Terminated: process exits
    Terminated --> Idle: function group re-enabled
    Terminated --> [*]
```

#### Deterministic Execution

Newer Adaptive releases add a **deterministic execution** concept: cyclic, redundant, or parallelizable workloads run through an execution-management-controlled client API so that activation order and data hand-over are reproducible. This helps with replay and with verifying redundant computations. The exact API and supported features depend on the release.

#### Platform Health Management

PHM monitors applications through supervision entities:

- **Alive supervision:** checkpoints reported within an expected count per interval.
- **Deadline supervision:** time between two checkpoints within bounds.
- **Logical supervision:** correct sequence of checkpoints.

On failure, PHM triggers recovery actions through EM or SM, such as restarting a function group.

#### Update and Configuration Management

UCM processes software packages (applications, manifests, and data) and supports transactional installation with rollback, so applications can be updated in the field independently of one another.

### Classic and Adaptive Compared

| Aspect | Classic | Adaptive |
| --- | --- | --- |
| Target hardware | MCU (no MMU required; MPU typical) | Multicore SoC/HPC with MMU |
| Operating system | AUTOSAR OS (OSEK-based) | POSIX-based (for example QNX, real-time Linux) |
| Language | C (BSW); SWCs mostly C | C++ |
| Scheduling | Static, configured at build time | OS scheduler plus EM-controlled startup; dynamic |
| Communication | Signal-based (CAN/LIN/FlexRay) and service-based (Ethernet) | Service-oriented (SOME/IP, DDS binding), signal-based support |
| Configuration | Static; generated and linked into one image | Manifests plus per-application executables |
| Software update | Typically full or partial ECU image flashing | Application-level installation via UCM |
| Memory protection | MPU partitions (SC3/SC4) | Process isolation through the MMU |
| Timing characteristics | Hard real-time, analyzable | Soft or firm real-time; depends on OS and design |
| Typical use | Motor control, brakes, body control, safety MCUs | Perception, planning, gateways, infotainment |

### Interoperability

- **Shared Foundation protocols:** both platforms can speak SOME/IP and SOME/IP-SD over Ethernet, and use the same E2E and SecOC specifications, so a Classic ECU can provide or consume services to an Adaptive HPC.
- **Signal-to-Service Translation (S2S):** maps signal-based data (such as CAN signals) to service events and fields, so Adaptive applications can consume legacy signals through service interfaces.
- **Gateways:** a Classic or Adaptive gateway node bridges CAN/LIN domains to the Ethernet backbone.
- **Unified diagnostics:** both platforms expose UDS; DoIP carries diagnostics over Ethernet.

### Methodology and Tooling

```mermaid
flowchart LR
    A["System Description (ARXML)"] --> B["ECU Extract / Machine Design"]
    B --> C["BSW & RTE Configuration (Classic)"]
    B --> D["Manifests & Service Deployment (Adaptive)"]
    C --> E["Code Generation (RTE, BSW configuration)"]
    D --> F["Code Generation (proxies, skeletons)"]
    E --> G["Compile and Link ECU image"]
    F --> H["Build Adaptive executables and package"]
    G --> I["Flash / Integrate"]
    H --> J["Install via UCM / Deploy"]
```

Typical workflow:

1. Define the system topology, SWCs, and service interfaces.
2. Allocate SWCs and applications to ECUs and machines.
3. Configure the BSW and RTE (Classic) or manifests (Adaptive).
4. Generate code, compile, and integrate with application code.
5. Verify with timing analysis, simulation, and acceptance or conformance tests.

Tooling includes commercial vendor suites (BSW stacks, configuration, and RTE generators) and open-source or in-house ARXML tooling for model manipulation. Vendor tools differ in extensions and generated artifacts.

### Safety and Security

**Safety standards context**

- Automotive: ISO 26262 (ASIL A to D) with the standard Classic safety mechanisms (partitioning, E2E, WdgM) supporting safety concepts up to the highest ASIL, subject to the integrator's safety case.
- Industrial and machinery: IEC 61508 and ISO 13849 define comparable concepts. AUTOSAR mechanisms can support such arguments, but AUTOSAR itself is not certified against them.

**Mixed-criticality patterns**

- Safety function on a Classic MCU with its own watchdog, protected by E2E on all exchanged signals.
- Non-safety or QM functions on an Adaptive HPC, isolated by OS processes or hypervisor partitions.
- Freedom from interference demonstrated through memory partitioning, timing protection, and bounded communication.

**Cybersecurity**

- Cybersecurity engineering is governed by ISO/SAE 21434, with UNECE regulations R155 (cybersecurity management) and R156 (software update management) applying to road vehicles.
- Relevant mechanisms: SecOC, TLS/DTLS for service communication, secure boot, crypto stacks backed by a Hardware Security Module (HSM), IAM policies, and IdsM for security event reporting.

### Applying to Robotics and Automation

AUTOSAR concepts map naturally to robotic systems, though no formal robotics adoption path exists. Treat the following mapping as an architectural analogy.

| Robotics concept | Closest AUTOSAR concept |
| --- | --- |
| ROS 2 node | Adaptive Application (process) |
| ROS 2 topic or service | Service event or method |
| DDS QoS | Binding parameters of the DDS network binding |
| ROS 2 lifecycle node states | Adaptive process states plus function-group states |
| Motor drive firmware or PLC cyclic task | Classic SWC runnables on the OS |
| Safety PLC or safety MCU | Classic ECU with E2E, WdgM, MPU partitions |

**Differences from ROS 2**

- AUTOSAR emphasizes build-time configuration, standardized manifests, and certification-friendly processes, while ROS 2 emphasizes flexibility and an open ecosystem.
- AUTOSAR provides standardized update, diagnostics, and health-management clusters, while ROS 2 relies on ecosystem packages and the integrator's design.
- [Inference] Using both is plausible: for example, a robot with a ROS 2 planning stack on one compute unit and AUTOSAR-based real-time motor/safety controllers, connected through a bridge. Such bridges are system-specific and not covered by the AUTOSAR specifications.

**Worked Example: Autonomous mobile robot (AMR)**

```mermaid
flowchart LR
    subgraph HPC["Adaptive Platform HPC"]
        PER["Perception App"]
        NAV["Navigation App"]
        EM["Execution Management"]
        PHM["Health Management"]
        CM["Communication Management"]
    end
    subgraph SAFE["Classic Platform Safety MCU"]
        ES["E-Stop SWC"]
        WD["WdgM"]
        E2E["E2E Protection"]
    end
    subgraph DRV["Classic Platform Drive MCU"]
        MC["Motor Control SWC"]
        OS["AUTOSAR OS"]
    end
    LIDAR["Lidar / Camera"] --> PER
    PER --> NAV
    NAV --> CM
    CM -- "SOME/IP over Ethernet" --> MC
    ES -- "E2E protected signal" --> MC
    WD --> ES
    PHM --> EM
    MC --> MOT["Motors / Encoders"]
```

**Design decisions**

- Velocity commands travel as a service from the HPC to the drive MCU. The drive MCU must apply a timeout and revert to a safe state if commands stop arriving.
- The emergency-stop path bypasses the HPC entirely and uses E2E-protected signals so that its integrity does not depend on the non-safety compute.
- PHM on the HPC detects stalled perception or navigation processes and requests restart through EM, while the safety MCU independently supervises the HPC heartbeat.

### Best Practices and Common Pitfalls

**Best Practices**

- Keep SWCs hardware-independent and isolate hardware-specific logic in ECU abstraction or complex drivers.
- Version service interfaces explicitly (major and minor), and keep backward compatibility for deployed consumers.
- Define timing budgets per runnable and per cause-effect chain early, and verify with response-time analysis and measurement.
- Protect every safety-relevant exchange with E2E, and authenticate sensitive commands with SecOC or transport-level security.
- Allocate all dynamic memory during initialization on Adaptive processes that require predictable behavior, and avoid unbounded allocation in steady state.
- Use CI to validate ARXML consistency, generate code, and run simulation or hardware-in-the-loop tests.

**Common Pitfalls**

- Over-fragmenting SWCs, which adds RTE and scheduling overhead without architectural benefit.
- Assuming that a POSIX OS or Linux provides hard real-time guarantees without a real-time kernel configuration and verified latencies. Actual behavior varies by kernel, configuration, and hardware.
- Neglecting service discovery latency and startup ordering, causing proxies to be unavailable when applications first run.
- Tight coupling to one vendor's generated API, which complicates portability despite the standardization effort.
- Merge conflicts and inconsistent ARXML when multiple teams edit shared models without clear ownership.

**Conclusion**

AUTOSAR Classic provides deterministic, certifiable, statically configured software for MCU-class controllers. AUTOSAR Adaptive provides a service-oriented, dynamically deployable platform for HPCs. Both share a modeling methodology and Foundation protocols, which allows mixed systems in which each platform handles the workloads it suits best. For robotics and automation, the most reusable ideas are the layered separation of application from hardware, the service-oriented interface model with explicit manifests, health supervision, and end-to-end data protection.

**Related Topics**

- AUTOSAR Classic OS configuration and scalability classes (SC1-SC4)
- RTE generation, implicit vs explicit communication, and data consistency
- SOME/IP protocol and SOME/IP-SD message formats
- E2E protection profiles and SecOC freshness management
- AUTOSAR Timing Extensions (TIMEX) and cause-effect chain analysis
- Adaptive Platform deterministic execution and the Execution Management API
- Platform Health Management supervision configuration
- Update and Configuration Management and OTA architectures
- DDS network binding and QoS mapping
- ROS 2 architecture, lifecycle nodes, and executors
- Mixed-criticality design with hypervisors and freedom from interference
- ISO 26262, IEC 61508, and ISO 13849 safety-case construction
- ISO/SAE 21434 threat analysis and risk assessment
- OPC UA, IEC 61499, and IEC 61131-3 for industrial automation
- Software-Defined Vehicle (SDV) and software-defined machine architectures