## OpenRTM


### Overview

OpenRTM-aist is an open-source implementation of the **OMG Robotic Technology Component (RTC)** specification. It is the reference middleware of the Japanese **RT-Middleware (RTM)** ecosystem. openrtm.org describes it as an open-source robotic technology middleware developed and distributed by Japan's National Institute of Advanced Industrial Science and Technology (AIST). [openrtm](https://www.openrtm.org/openrtm/en/download)

It is a **component-model framework**. A robot application is built as a network of independently developed, language-neutral, loadable **RT Components (RTCs)**. These are wired together at run time into an **RT System** through typed ports, and their life cycles are driven by pluggable **Execution Contexts**.

**Key Points**

- Component-oriented: the component is the unit of development, deployment, and reuse. It has a standardized life cycle, standardized ports, and a standardized introspection and management interface.
- Standards-based: the component model, life cycle, and port model are defined by the OMG RTC specification, with an SDO (Super Distributed Objects) heritage. OpenRTM-aist is one implementation of it.
- Multi-language: C++, Python, and Java editions share the same component model. Components written in different languages can be connected in one system.
- Tool-driven: graphical (RTSystemEditor, RTCBuilder) and command-line (rtshell) tools create, connect, configure, and orchestrate components at run time.
- Distributed by design: components in different processes or on different hosts are connected through port connectors. The default transport is CORBA, and in-process, shared-memory, and bridge transports are also available.

### Position Among Robot Frameworks

| Aspect | OpenRTM-aist | ROS 2 | Orocos RTT | YARP |
| --- | --- | --- | --- | --- |
| Governing model | OMG RTC specification (standard) | De facto community standard | Component library (RTT) | Communication library |
| Unit of composition | RT Component with life-cycle state machine | Node (managed nodes optional) | TaskContext | Port-based modules |
| Run-time wiring | Explicit connector profiles via tools | Topic names, QoS, launch files | Deployment XML / scripts | Connection manager |
| Execution control | Execution Context (periodic, external trigger, etc.) | Executors and callbacks | Activities (periodic, event) | User-defined threads |
| Typical home | Japanese industrial and humanoid robotics, system integration | General robotics research and products | Real-time control | Humanoid and research platforms |

This table is a qualitative summary. [Inference] The practical choice among frameworks usually depends on ecosystem, existing hardware drivers, and real-time needs more than on the component model alone.

### History and Ecosystem

- [Inference] Development began in the early 2000s at AIST. It was initially funded through Japanese national robot-technology programs aimed at making robot software modular and reusable.
- The **OMG Robotics Domain Task Force** adopted the RTC specification, so the component model has a vendor-neutral definition. The OMG family also includes the Robot Localization Service (RLS) and Robotic Interaction Service (RoIS) specifications. Exact specification version numbers should be checked on omg.org.
- The ecosystem includes the following projects:
  - OpenHRP3, a dynamics simulator.
  - Choreonoid, a motion editor and simulator.
  - OpenRTP, an integrated development platform.
  - TORK, the Tokyo Opensource Robotics Association.
  - DAQ-Middleware, from KEK.
  - The openrtm.org project listing names these alongside the AIST RTC collection. [openrtm](https://openrtm.org/openrtm/en/node/7223)

### Versions and Distribution

- The release listed on openrtm.org at the time of writing is OpenRTM-aist 2.1.0-RELEASE. [openrtm](https://openrtm.org/openrtm/en/node/7355)
- The 64-bit Windows MSI installer bundles the C++, Python, and Java editions, OpenRTP, rtshell, OpenCV 4.13.0, omniORB 4.3.4, and JRE 8. [openrtm](https://openrtm.org/openrtm/en/node/7355)
- Supported toolchains are Visual Studio 2019, 2022, and 2026, and Python 3.10 through 3.14. [openrtm](https://openrtm.org/openrtm/en/node/7355)
- Install scripts exist for Ubuntu and Raspberry Pi OS, and a Homebrew tap exists for macOS.
- Older 1.x releases (1.1, 1.2) are still found in legacy robots and tutorials.

Behavior, API names, and bundled dependencies vary between 1.x and 2.x. Verify details against the documentation for the version in use.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="sans-serif" font-size="13">
<title>OpenRTM Runtime Architecture (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold">OpenRTM Runtime Architecture (svg_diagram)</text>
<rect x="290" y="40" width="180" height="40" rx="6" fill="#fff3d6" stroke="#8a6d1f" />
<text x="380" y="65" text-anchor="middle">CORBA Naming Service</text>
<rect x="20" y="110" width="320" height="210" rx="8" fill="#f4f7fb" stroke="#4a6fa5" />
<text x="180" y="130" text-anchor="middle" font-weight="bold">Manager (rtcd) - Process A</text>
<rect x="40" y="150" width="130" height="90" rx="6" fill="#dbe8f7" stroke="#4a6fa5" />
<text x="105" y="200" text-anchor="middle">Sensor RTC</text>
<rect x="165" y="185" width="10" height="10" fill="#2e7d32" />
<rect x="190" y="150" width="130" height="90" rx="6" fill="#dbe8f7" stroke="#4a6fa5" />
<text x="255" y="200" text-anchor="middle">Filter RTC</text>
<rect x="185" y="185" width="10" height="10" fill="#c62828" />
<rect x="315" y="185" width="10" height="10" fill="#2e7d32" />
<line x1="175" y1="190" x2="185" y2="190" stroke="#333" stroke-width="2" />
<rect x="40" y="255" width="280" height="45" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="180" y="282" text-anchor="middle">Execution Context (thread, periodic)</text>
<rect x="420" y="110" width="320" height="210" rx="8" fill="#f4f7fb" stroke="#4a6fa5" />
<text x="580" y="130" text-anchor="middle" font-weight="bold">Manager (rtcd) - Process B</text>
<rect x="440" y="150" width="130" height="90" rx="6" fill="#dbe8f7" stroke="#4a6fa5" />
<text x="505" y="200" text-anchor="middle">Controller RTC</text>
<rect x="435" y="185" width="10" height="10" fill="#c62828" />
<rect x="565" y="185" width="10" height="10" fill="#2e7d32" />
<rect x="590" y="150" width="130" height="90" rx="6" fill="#dbe8f7" stroke="#4a6fa5" />
<text x="655" y="200" text-anchor="middle">Actuator RTC</text>
<rect x="585" y="185" width="10" height="10" fill="#c62828" />
<line x1="575" y1="190" x2="585" y2="190" stroke="#333" stroke-width="2" />
<rect x="440" y="255" width="280" height="45" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="580" y="282" text-anchor="middle">Execution Context (thread, periodic)</text>
<line x1="325" y1="190" x2="435" y2="190" stroke="#333" stroke-width="2" />
<text x="380" y="178" text-anchor="middle" font-size="11">OutPort to InPort</text>
<text x="380" y="210" text-anchor="middle" font-size="11">connector</text>
<line x1="180" y1="110" x2="295" y2="80" stroke="#8a6d1f" stroke-dasharray="5,4" />
<line x1="580" y1="110" x2="465" y2="80" stroke="#8a6d1f" stroke-dasharray="5,4" />
<text x="380" y="345" text-anchor="middle" font-size="12">Green = OutPort, red = InPort, dashed = RTC name registration and lookup</text>
</svg>

The runtime has four layers:

1. **RT Component (RTC)**: user logic plus ports, configuration parameters, and life-cycle callbacks.
2. **Manager**: the container process, either the `rtcd` daemon or a user-written executable with its own `main`. It loads component modules, creates instances, owns Execution Contexts, and registers components with the naming service.
3. **Transport and ORB layer**: this layer carries remote management calls and port data. In 1.x it is based on omniORB (CORBA). In 2.x the data-port transport is pluggable and alternatives exist (see the Transports section).
4. **Tooling layer**: RTSystemEditor and RTCBuilder, plus rtshell and its Python libraries. RTSystemEditor and RTCBuilder run as Eclipse plugins or RCP programs, rtshell provides a command-line interface, and the Python libraries rtctree and rtsprofile let programs manipulate RT Components and RT Systems. [openrtm](https://www.openrtm.org/openrtm/en/download)

### The RT Component Model

#### Component Identity and Profile

Every RTC carries a **component profile** with the following fields:

- `implementation_id`, `type_name`, `description`
- `version`, `vendor`, `category`
- `activity_type`, `max_instance`
- `language`, `lang_type`
- `conf.*` entries that declare configuration parameters and their GUI widgets

The RTC and RT System profile formats (RTCProfile and RTSProfile) are published with XML schemas and are used by RTSystemEditor, RTCBuilder, and rtshell. [openrtm](https://www.openrtm.org/openrtm/en/download)

#### Life Cycle State Machine

An RTC is a **Lightweight RT Object**. The RTC specification defines a *Created* state, an *Alive* state, and an *Exited* state. Within *Alive*, the component has a separate sub-state for each Execution Context in which it participates:

```mermaid
stateDiagram-v2
    [*] --> Created
    Created --> Alive: initialize runs onInitialize
    state Alive {
        [*] --> Inactive
        Inactive --> Active: activate_component runs onActivated
        Active --> Inactive: deactivate_component runs onDeactivated
        Active --> Active: each tick runs onExecute then onStateUpdate
        Active --> Error: callback fails runs onAborting
        Error --> Inactive: reset_component runs onReset
        Error --> Error: each tick runs onError
    }
    Alive --> Exited: exit runs onFinalize
    Exited --> [*]
```

| Callback | Invoked when |
| --- | --- |
| `onInitialize` | The component is created and initialized. Ports and configuration parameters are normally declared here. |
| `onStartup` / `onShutdown` | An Execution Context starts or stops. |
| `onActivated` | The component moves from Inactive to Active. |
| `onExecute` | Periodically (or on trigger) while Active. This is the main data-flow activity. |
| `onStateUpdate` | After `onExecute`, for data-flow components. |
| `onDeactivated` | The component moves from Active to Inactive. |
| `onAborting` / `onError` / `onReset` | The component enters, remains in, or leaves the Error state. |
| `onRateChanged` | The Execution Context rate changes. |
| `onFinalize` | The component is destroyed. |

Each callback returns an `RTC::ReturnCode_t`, typically `RTC_OK` or `RTC_ERROR`. An error return from an Active-state callback drives the component into Error. Components start **Inactive**, so a freshly loaded component does nothing until a tool or supervisor activates it. This is a frequent cause of "my component isn't running" confusion.

#### Execution Contexts

An **Execution Context (EC)** is the logical thread of control that invokes the callbacks of the components attached to it. Standard types vary by version and edition. Commonly encountered ones are:

- `PeriodicExecutionContext`, the default, which calls `onExecute` at a fixed rate in its own thread.
- `ExtTrigExecutionContext`, which runs one step only when an external caller triggers it. This is useful for deterministic tests and for simulators.
- Simulator-oriented contexts, such as the OpenHRP3 EC.
- Real-time OS variants such as an RT-preempt EC. Availability depends on version and platform [Unverified for specific 2.x builds].

One EC can serve several components, which then execute sequentially in registration order within a tick. One component can also participate in several ECs.

The period and the real-time budget relate as follows:

$$T = \frac{1}{f}, \qquad \sum_{i \in EC} C_i \le T$$

Here $C_i$ is the worst-case execution time of component $i$ in the EC. If the sum exceeds $T$, the EC overruns and the effective rate drops. [Inference] Standard desktop operating systems give no hard guarantee on the EC period. Treat the periodic EC as soft real-time unless it runs on a real-time kernel with a real-time EC.

For a chain of $n$ components, each in its own periodic EC with period $T_k$ and execution time $C_k$, a worst-case sampling-latency bound is:

$$L_{\max} \le \sum_{k=1}^{n} \left( T_k + C_k \right)$$

Co-locating the chain in one EC reduces the bound to roughly $T + \sum_k C_k$, at the cost of coupling their rates.

#### Composite Components

RTCs can be grouped into **composite components**. In the shared-EC variant (`PeriodicECSharedComposite` in OpenRTM-aist), the children execute inside the parent's EC. This enforces ordering and gives a single activation point. It is useful for control loops with a strict sensor, filter, controller, actuator sequence.

#### State-Machine Components

OpenRTM-aist 1.2 introduced finite-state-machine component support (FSM4RTC), where a component's behavior is expressed as named states and events instead of one `onExecute`. [Unverified] The exact feature set and API vary by version, so check the documentation of the installed release.

### Ports and Connectors

#### Port Kinds

- **Data ports** (`InPort<T>`, `OutPort<T>`): unidirectional, typed streams. Data types are defined in IDL. Typical types are `TimedDouble`, `TimedDoubleSeq`, `TimedString`, `TimedPose2D`, `TimedPose3D`, and `TimedQuaternion`. Camera images use the `Img` module types. Every `Timed*` type carries a `tm` timestamp (`sec`, `nsec`) and a `data` field.
- **Service ports** (`CorbaPort`): synchronous call interfaces defined in IDL. A component can **provide** an interface and **require** one. This is a request/response pattern.

#### When to Use Which

| Need | Use |
| --- | --- |
| Continuous sensor or command streams | Data ports |
| Rate-decoupled producers and consumers | Data ports with buffers |
| Query, configuration, or command with a return value | Service port |
| Rare, imperative operations such as calibration or "go home" | Service port |

#### Connector Profile Properties

A connection is described by a **ConnectorProfile** whose properties select the transport and delivery behavior. Names below are those commonly used; verify them against the installed version's documentation.

| Property | Typical values | Meaning |
| --- | --- | --- |
| `dataport.interface_type` | `corba_cdr`, `direct`, `shared_memory` | Transport mechanism. `direct` is in-process only. |
| `dataport.dataflow_type` | `push`, `pull` | Who initiates the transfer. |
| `dataport.subscription_type` | `flush`, `new`, `periodic` | Publisher-side send policy. |
| `dataport.push_rate` | Hz | Rate for `periodic` subscription. |
| `dataport.publisher.push_policy` | `all`, `fifo`, `skip`, `new` | Which buffered samples are sent. |
| `dataport.inport.buffer.length` | integer | Ring buffer depth. |
| `dataport.inport.buffer.write.full_policy` | `overwrite`, `do_nothing`, `block` | Behavior when the buffer is full. |
| `dataport.inport.buffer.read.empty_policy` | `readback`, `do_nothing`, `block` | Behavior when the buffer is empty. |

Rules of thumb:

- Use a depth of 1 with `overwrite` for state signals such as joint angles, where only the latest value matters.
- Use a larger FIFO with `do_nothing` or `block` for command streams that must not be dropped.
- Use `direct` or `shared_memory` for large payloads (images, point clouds) between co-located components.

#### Connection Establishment

```mermaid
sequenceDiagram
    participant Tool as RTSystemEditor or rtcon
    participant Out as OutPort of source RTC
    participant In as InPort of sink RTC
    Tool->>Out: connect with ConnectorProfile
    Out->>Out: check data type, interface_type, dataflow_type, subscription_type
    Out->>In: notify_connect with ConnectorProfile
    In-->>Out: ReturnCode and profile updated with provider reference
    Out-->>Tool: ReturnCode and ConnectorProfile with connector id
    Note over Out,In: Data now flows through the selected transport
```

If the data types or the requested interface types are incompatible, the connect request is rejected, and the tool reports an error without disturbing existing connections.

#### Transports

- **CORBA CDR** is the traditional default and the most interoperable. [Inference] It has the highest per-message overhead.
- **Direct** and **shared memory** are optimizations for same-process and same-host links.
- OpenRTM-aist 2.x made the transport layer more pluggable and provides bridges toward ROS and ROS 2 style transports. [Unverified] The exact set of shipped transports, and whether CORBA is optional at build time, depend on the 2.x release.

### Configuration Parameters

Components declare tunable parameters in their profile (`conf.default.<name>`) and bind them to member variables in `onInitialize`. Parameters can be grouped into named **configuration sets**, and tools can switch the active set at run time. Changes are applied to the bound variable asynchronously with respect to `onExecute`, so share parameters carefully across threads.

Instance-specific overrides can be supplied in a configuration file:



```
# rtc.conf (excerpt)
MovingAverage0.conf.default.window: 10
```

### Manager and Deployment

#### Running Components

- **Module mode**: the component is built as a shared library (or a Python/Java module) and loaded by the generic `rtcd` daemon (`rtcd_python` and `rtcd_java` for the other editions).
- **Stand-alone mode**: the component links the Manager and provides its own `main`, as in the examples below.

#### rtc.conf



```
corba.nameservers: localhost
naming.formats: %n.rtc
logger.enable: YES
logger.log_level: INFO
manager.modules.load_path: ./
manager.modules.preload: MovingAverage.so
manager.components.precreate: MovingAverage
exec_cxt.periodic.type: PeriodicExecutionContext
exec_cxt.periodic.rate: 100
```

Key entries:

- `corba.nameservers` points to the naming service host(s).
- `naming.formats` controls the registered name.
- `exec_cxt.periodic.rate` is the default EC frequency in Hz.
- `logger.*` controls logging, with levels from TRACE through FATAL.

Key names and defaults can differ between 1.x and 2.x.

#### Start-up Flow



```
$ rtm-naming              # start the naming service (distribution-dependent helper)
$ rtcd -f rtc.conf        # start a manager that loads and creates components
$ rtls /localhost         # list registered components
```

### Example: C++ Component

**Example**

The following RTC reads a `TimedDouble`, computes a moving average with a configurable window, and writes the result.

```cpp
// MovingAverage.h
#include <deque>
#include <rtm/Manager.h>
#include <rtm/DataFlowComponentBase.h>
#include <rtm/DataInPort.h>
#include <rtm/DataOutPort.h>

class MovingAverage : public RTC::DataFlowComponentBase
{
public:
  explicit MovingAverage(RTC::Manager* manager);
  ~MovingAverage() override;

  RTC::ReturnCode_t onInitialize() override;
  RTC::ReturnCode_t onActivated(RTC::UniqueId ec_id) override;
  RTC::ReturnCode_t onExecute(RTC::UniqueId ec_id) override;

protected:
  RTC::TimedDouble m_in;
  RTC::InPort<RTC::TimedDouble> m_inIn;
  RTC::TimedDouble m_out;
  RTC::OutPort<RTC::TimedDouble> m_outOut;

  int m_window;                 // bound configuration parameter
  std::deque<double> m_buf;
};

extern "C" { void MovingAverageInit(RTC::Manager* manager); }
```

```cpp
// MovingAverage.cpp
#include "MovingAverage.h"
#include <numeric>

static const char* moving_average_spec[] = {
  "implementation_id", "MovingAverage",
  "type_name",         "MovingAverage",
  "description",       "Moving average filter",
  "version",           "1.0.0",
  "vendor",            "Example",
  "category",          "Filter",
  "activity_type",     "PERIODIC",
  "kind",              "DataFlowComponent",
  "max_instance",      "1",
  "language",          "C++",
  "lang_type",         "compile",
  "conf.default.window", "5",
  ""
};

MovingAverage::MovingAverage(RTC::Manager* manager)
  : RTC::DataFlowComponentBase(manager),
    m_inIn("in", m_in),
    m_outOut("out", m_out),
    m_window(5) {}

MovingAverage::~MovingAverage() {}

RTC::ReturnCode_t MovingAverage::onInitialize()
{
  addInPort("in", m_inIn);
  addOutPort("out", m_outOut);
  bindParameter("window", m_window, "5");
  return RTC::RTC_OK;
}

RTC::ReturnCode_t MovingAverage::onActivated(RTC::UniqueId)
{
  m_buf.clear();               // reset filter state on every activation
  return RTC::RTC_OK;
}

RTC::ReturnCode_t MovingAverage::onExecute(RTC::UniqueId)
{
  if (m_inIn.isNew())
  {
    m_inIn.read();
    m_buf.push_back(m_in.data);
    while (static_cast<int>(m_buf.size()) > m_window) m_buf.pop_front();

    m_out.data = std::accumulate(m_buf.begin(), m_buf.end(), 0.0) / m_buf.size();
    // Newer code generators also emit a timestamp helper here, e.g. setTimestamp(m_out)
    m_outOut.write();
  }
  return RTC::RTC_OK;
}

extern "C"
{
  void MovingAverageInit(RTC::Manager* manager)
  {
    coil::Properties profile(moving_average_spec);
    manager->registerFactory(profile,
                             RTC::Create<MovingAverage>,
                             RTC::Delete<MovingAverage>);
  }
}
```

```cpp
// MovingAverageComp.cpp (stand-alone executable)
#include "MovingAverage.h"

void MyModuleInit(RTC::Manager* manager)
{
  MovingAverageInit(manager);
  manager->createComponent("MovingAverage");
}

int main(int argc, char** argv)
{
  RTC::Manager* manager = RTC::Manager::init(argc, argv);
  manager->setModuleInitProc(MyModuleInit);
  manager->activateManager();
  manager->runManager();
  return 0;
}
```

```cmake
# CMakeLists.txt (sketch; variable names can differ by version)
cmake_minimum_required(VERSION 3.10)
project(MovingAverage CXX)
find_package(OpenRTM REQUIRED)
include_directories(${OPENRTM_INCLUDE_DIRS})
link_directories(${OPENRTM_LIBRARY_DIRS})
add_executable(MovingAverageComp MovingAverage.cpp MovingAverageComp.cpp)
target_link_libraries(MovingAverageComp ${OPENRTM_LIBRARIES})
```

### Example: Python Component

```python
#!/usr/bin/env python
import sys
import RTC
import OpenRTM_aist

moving_average_spec = ["implementation_id", "MovingAverage",
                       "type_name",         "MovingAverage",
                       "description",       "Moving average filter",
                       "version",           "1.0.0",
                       "vendor",            "Example",
                       "category",          "Filter",
                       "activity_type",     "STATIC",
                       "max_instance",      "1",
                       "language",          "Python",
                       "lang_type",         "SCRIPT",
                       "conf.default.window", "5",
                       ""]

class MovingAverage(OpenRTM_aist.DataFlowComponentBase):
    def __init__(self, manager):
        OpenRTM_aist.DataFlowComponentBase.__init__(self, manager)

    def onInitialize(self):
        self._d_in = RTC.TimedDouble(RTC.Time(0, 0), 0.0)
        self._inIn = OpenRTM_aist.InPort("in", self._d_in)
        self.addInPort("in", self._inIn)

        self._d_out = RTC.TimedDouble(RTC.Time(0, 0), 0.0)
        self._outOut = OpenRTM_aist.OutPort("out", self._d_out)
        self.addOutPort("out", self._outOut)

        self._window = [5]                      # list wrapper allows binding
        self.bindParameter("window", self._window, "5")
        self._buf = []
        return RTC.RTC_OK

    def onActivated(self, ec_id):
        self._buf = []
        return RTC.RTC_OK

    def onExecute(self, ec_id):
        if self._inIn.isNew():
            self._buf.append(self._inIn.read().data)
            self._buf = self._buf[-self._window[0]:]
            self._d_out.data = sum(self._buf) / len(self._buf)
            self._outOut.write()
        return RTC.RTC_OK

def MovingAverageInit(manager):
    profile = OpenRTM_aist.Properties(defaults_str=moving_average_spec)
    manager.registerFactory(profile, MovingAverage, OpenRTM_aist.Delete)

def MyModuleInit(manager):
    MovingAverageInit(manager)
    manager.createComponent("MovingAverage")

def main():
    mgr = OpenRTM_aist.Manager.init(sys.argv)
    mgr.setModuleInitProc(MyModuleInit)
    mgr.activateManager()
    mgr.runManager()

if __name__ == "__main__":
    main()
```

The Python edition uses the same life cycle, ports, and configuration model as the C++ edition. Binding details (such as list-wrapped parameters) can differ between releases.

### Example: Service Port

An IDL interface defines the contract:

```idl
module Example {
  interface MotorControl {
    void setSpeed(in double rpm);
    double getSpeed();
  };
};
```

A component fragment that **provides** it:

```cpp
// m_motorPort is an RTC::CorbaPort, m_motorImpl implements the generated skeleton
m_motorPort.registerProvider("motor", "Example::MotorControl", m_motorImpl);
addPort(m_motorPort);
```

A **consumer** component declares the matching port and an `RTC::CorbaConsumer<Example::MotorControl>`:

```cpp
m_cmdPort.registerConsumer("motor", "Example::MotorControl", m_motor);
addPort(m_cmdPort);
// later: m_motor->setSpeed(120.0);
```

Interface instance names and type names must match for the ports to be connectable. Consumers should handle call failures and timeouts, because service calls are synchronous and can block the caller's EC.

### Tooling

#### RTCBuilder

Eclipse-based generator driven by an RTC profile (`RTC.xml`). You declare ports, data types, configuration parameters, and the target language. It emits skeleton code, IDL stubs, and build files, and it supports round-trip regeneration without losing hand-written code in marked regions.

#### RTSystemEditor

A graphical editor that discovers components through the naming service. You draw connections, set configuration, activate or deactivate components, and save the whole arrangement as an **RTSProfile**.

#### rtshell

A command-line toolkit, useful for scripting and headless systems:



```
$ rtls /localhost                                                   # list components
$ rtcat /localhost/MovingAverage0.rtc                               # show ports and state
$ rtcon /localhost/Source0.rtc:out /localhost/MovingAverage0.rtc:in # connect ports
$ rtconf /localhost/MovingAverage0.rtc set window 10                # change a parameter
$ rtact /localhost/Source0.rtc /localhost/MovingAverage0.rtc        # activate
$ rtdeact /localhost/MovingAverage0.rtc                             # deactivate
$ rtcryo /localhost > system.rts                                    # snapshot a running system
$ rtresurrect system.rts                                            # restore a snapshot
```

Command options differ across rtshell versions. Use `--help` on the installed tools.

### Example: Closed-Loop Control System

**Example**

A velocity-control system with a joystick, controller, encoder reader, and motor driver:

```mermaid
flowchart LR
    J[Joystick RTC] -->|TimedFloatSeq command| C[Controller RTC]
    E[EncoderReader RTC] -->|TimedDoubleSeq velocity| C
    C -->|TimedDoubleSeq torque| M[MotorDriver RTC]
    S[Supervisor RTC] -.->|service port start and stop| C
    S -.->|service port start and stop| M
```

Design decisions:

- The Controller, EncoderReader, and MotorDriver share one periodic EC (or a composite) so the loop order is deterministic: read sensor, compute, then actuate.
- The command and velocity inputs use depth-1 `overwrite` buffers, so the controller always sees the most recent sample.
- The Supervisor uses a service port for imperative commands, and the control path stays on data ports.

**Output**

After `rtact` on all four components, `rtcat` shows the components as `Active`. Torque samples are produced once per EC period.

### Design Patterns and Best Practices

- **Hardware-abstraction RTC**: one RTC per device, exposing only standard data types, so the controller can be swapped between simulator and real robot without code changes.
- **Sensor, filter, controller, actuator pipeline**: keep each stage a separate RTC and put time-critical stages in a shared EC.
- **Supervisor or sequencer RTC**: use service ports to start, stop, and configure the system. Alternatively, use rtshell scripts and RTSProfiles for deployment.
- **Never block `onExecute`**: blocking I/O breaks the EC period. Use a separate thread inside the RTC, or a data-driven design, for slow devices.
- **Reset state in `onActivated`**: components are re-activated after errors, so internal filters and integrators must start clean.
- **Use `onError` and `onReset` deliberately**: put actuators into a safe state in `onAborting` or `onDeactivated`.
- **Pin versions**: the same IDL data types must be used on both sides of a connection. Keep custom IDL in a shared package.
- **Prefer standard data types** unless there is a strong reason for custom ones, which preserves component reusability.

### Common Pitfalls

- **Naming service not running or unreachable**: components start but are invisible to tools. Check `corba.nameservers` and firewall or endpoint settings (`corba.endpoints`).
- **Components stuck Inactive**: nothing happens until activation, and the cause is usually a missing `rtact` or a missing activation in the system script.
- **Dependency mismatches**: Python version versus bundled omniORBpy, and Visual Studio runtime versus the prebuilt libraries on Windows.
- **Buffer-policy surprises**: `overwrite` can silently drop commands. `block` can stall the producer's EC.
- **Overrun of the EC period**: heavy `onExecute` work lowers the effective rate. Measure and, if needed, move work to a thread.
- **Security**: [Inference] the default CORBA transport does not provide authentication or encryption on its own. Run it on an isolated network or configure transport security in the ORB.

### Interoperability

- **ROS and ROS 2**: bridges exist between RTM and ROS (for example, the `rtmros_common` packages for ROS 1). OpenRTM-aist 2.x also ships ROS and ROS 2 oriented transports [Unverified for exact feature coverage by release].
- **Simulators**: Choreonoid and OpenHRP3 integrate with RTCs, so the same controller RTC can run against a simulated and a real robot.
- **OPC UA and DDS**: [Speculation] a gateway RTC is the usual integration pattern, wrapping an OPC UA client or a DDS participant as ports, because the component model itself is transport-agnostic.

### Testing and Debugging

- Use `ExtTrigExecutionContext` to step components deterministically in unit and integration tests.
- Use `rtinject` and `rtprint` to feed and observe data ports without writing code.
- Increase `logger.log_level` to DEBUG or TRACE to inspect the life cycle and connection events.
- Exercise the Error path by injecting failures. A component that cannot be reset is a deployment defect.

**Conclusion**

OpenRTM-aist provides a standards-based component model. The model has a formal life cycle, typed ports, run-time wiring, and a toolchain for generating, connecting, and supervising components. Its strengths are language-neutral components, deployment-time composition without recompilation, and tight integration with Japanese humanoid and simulation tooling. Its main costs are a learning curve around the RTC model, Execution Contexts, and ConnectorProfiles, and a smaller community than ROS. Use it when a formal component model and tool-driven system assembly matter, and plan bridge components when mixing with other ecosystems.

**Related Topics**

- OMG Robotic Technology Component (RTC) specification and the SDO foundation
- RTCBuilder and RTSystemEditor workflows (RTCProfile and RTSProfile)
- rtshell scripting and automated deployment of RT Systems
- Execution Context design: periodic, external trigger, real-time, and shared composite
- Data-port transport internals: CORBA CDR, direct, shared memory, and ROS and ROS 2 transports in 2.x
- FSM4RTC and state-machine-based component design
- OpenRTM and ROS 2 interoperability and bridge design
- Orocos RTT, YARP, and SmartSoft as alternative component models
- Choreonoid and OpenHRP3 simulation with RTCs
- Safety and security hardening of distributed RT Systems