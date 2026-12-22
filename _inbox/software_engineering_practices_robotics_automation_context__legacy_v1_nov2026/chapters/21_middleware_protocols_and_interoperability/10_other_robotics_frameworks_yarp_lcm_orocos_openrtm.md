## Other Robotics Frameworks (YARP, LCM, Orocos, OpenRTM)

<syllabot_broad_topic/>

### Overview

Robotics middleware spans a spectrum from thin message buses to full component models with managed lifecycles. Four long-lived frameworks outside the ROS/DDS mainstream sit at distinct points on that spectrum:

- **YARP**: named ports whose connections are wired at runtime, shaped by humanoid-robot research.
- **LCM**: brokerless publish/subscribe over UDP multicast with generated, fingerprinted message types.
- **Orocos RTT**: a real-time-safe component model for control software.
- **OpenRTM-aist**: the reference implementation of the OMG Robotic Technology Component (RTC) standard, built on CORBA.

Comparing them separates the fundamental middleware trade-offs (discovery, delivery semantics, typing discipline, determinism, tooling) from the accidents of any one ecosystem.

### Foundational Concepts

- **Middleware**: the layer between the operating system and application logic that supplies naming, communication, data marshalling, and sometimes lifecycle management for distributed components.
- **Publish/Subscribe**: producers write to a named channel without knowing the consumers. Consumers attach independently, which decouples sender and receiver.
- **Remote Procedure Call (RPC)**: a request/reply interaction in which a client invokes a function hosted in another process.
- **Interface Definition Language (IDL)**: a language-neutral schema from which serializers, stubs, and skeletons are generated.
- **Component-Based Software Engineering**: systems assembled from encapsulated units with explicit interfaces (ports, services) and a managed lifecycle.
- **Hard vs. Soft Real-Time**: in hard real-time a missed deadline is a failure. In soft real-time it only degrades quality.
- **Quality of Service (QoS)**: policies such as reliability, ordering, history depth, and deadlines that shape delivery semantics.
- **Discovery**: how endpoints locate each other, through a central registry, multicast, a naming service, or static configuration.

### Version and Behavior Notes

The descriptions below reflect documented and commonly observed behavior. Defaults, available carriers and transports, and API names vary by version, build options, operating system, and network configuration. Verify against the release you deploy. Claims marked `[Unverified]` or `[Inference]` are explicitly uncertain.

**Key Points**

- No single framework dominates. Choose by determinism needs, deployment topology, typing discipline, and tooling.
- YARP maximizes runtime wiring flexibility. LCM maximizes simplicity and low overhead. Orocos maximizes real-time rigor. OpenRTM maximizes standardization and model-driven composition.
- None of the four interoperate with each other out of the box. Bridging requires gateways that map schemas, clocks, and delivery semantics.
- Typical configurations of all four lack authentication and encryption by default `[Inference]`. Secure them through network design.

### Landscape at a Glance

| Dimension | YARP | LCM | Orocos RTT | OpenRTM-aist |
| --- | --- | --- | --- | --- |
| Origin / steward | MIT CSAIL, then IIT (iCub) | MIT (DARPA Urban Challenge team) | KU Leuven, then community | AIST (Japan), OMG RTC standard |
| Core paradigm | Named ports, runtime-wired connections, RPC | Brokerless pub/sub on named channels | Components with ports, properties, operations | Components with data ports, service ports, execution contexts |
| Default transport | TCP (selectable carriers) | UDP multicast | In-process; CORBA, MQueue, ROS plugins | CORBA IIOP |
| Typing / serialization | Dynamic `Bottle`, `Portable`, Thrift IDL | `lcm-gen` types with 64-bit fingerprint | C++ types registered via typekits | CORBA IDL with CDR encoding |
| Discovery | Central name server | None (shared multicast group) | Deployer wiring; CORBA naming for remote | CORBA Naming Service |
| Real-time stance | Soft | Soft, best-effort | Hard-RT capable design | Soft; depends on OS, ORB, execution context |
| Languages | C++ with SWIG bindings (Python, Java, C#, Lua, others) | C, C++, Java, Python, Lua, C#, MATLAB, Go | C++ (Lua via RTT-Lua) | C++, Python, Java |
| Typical niches | Humanoid and cognitive robotics | Legged robots, vehicles, telemetry, logging | Machine and robot control | Service and humanoid robots, system integration |

License summary: YARP is BSD-3-Clause in current releases. LCM uses an LGPL-family license. Orocos RTT uses GPL with a linking exception, and KDL is LGPL. OpenRTM-aist uses an Eclipse-Public-License-family license. `[Unverified]` Confirm terms for the exact version before redistribution.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 392" width="100%" role="img" aria-label="Middleware topologies of four robotics frameworks (svg_diagram)" font-family="Helvetica, Arial, sans-serif">
<title>Middleware Topologies: YARP, LCM, Orocos RTT, OpenRTM-aist (svg_diagram)</title>
<rect x="0" y="0" width="960" height="392" rx="8" fill="#fafafa" stroke="#cbd5e1" />
<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Middleware Topologies (svg_diagram)</text>
<rect x="14" y="40" width="222" height="340" rx="8" fill="#ffffff" stroke="#16a34a" stroke-width="1.5" />
<text x="125" y="64" text-anchor="middle" font-size="15" font-weight="bold" fill="#14532d">YARP</text>
<text x="125" y="81" text-anchor="middle" font-size="10.5" fill="#374151">name server + named ports</text>
<rect x="60" y="100" width="130" height="42" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="125" y="118" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Name server</text>
<text x="125" y="133" text-anchor="middle" font-size="10" fill="#374151">name → address</text>
<line x1="70" y1="238" x2="95" y2="142" stroke="#6b7280" stroke-dasharray="4 3" />
<line x1="180" y1="238" x2="155" y2="142" stroke="#6b7280" stroke-dasharray="4 3" />
<text x="125" y="192" text-anchor="middle" font-size="10" fill="#6b7280">register/lookup</text>
<rect x="30" y="238" width="80" height="44" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="70" y="257" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Port</text>
<text x="70" y="272" text-anchor="middle" font-size="10" fill="#374151">/a:o</text>
<rect x="140" y="238" width="80" height="44" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="180" y="257" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Port</text>
<text x="180" y="272" text-anchor="middle" font-size="10" fill="#374151">/b:i</text>
<line x1="110" y1="260" x2="140" y2="260" stroke="#374151" stroke-width="1.6" marker-end="url(#mwArrow)" />
<text x="125" y="304" text-anchor="middle" font-size="10" fill="#374151">direct connection, chosen carrier:</text>
<text x="125" y="318" text-anchor="middle" font-size="10" fill="#374151">tcp, udp, mcast, shmem</text>
<text x="125" y="348" text-anchor="middle" font-size="10" fill="#374151">Late binding: connect by name</text>
<text x="125" y="362" text-anchor="middle" font-size="10" fill="#374151">at runtime, from outside</text>
<rect x="250" y="40" width="222" height="340" rx="8" fill="#ffffff" stroke="#2563eb" stroke-width="1.5" />
<text x="361" y="64" text-anchor="middle" font-size="15" font-weight="bold" fill="#1e3a8a">LCM</text>
<text x="361" y="81" text-anchor="middle" font-size="10.5" fill="#374151">brokerless pub/sub on a shared bus</text>
<rect x="301" y="100" width="120" height="42" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="361" y="118" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Publisher</text>
<text x="361" y="133" text-anchor="middle" font-size="10" fill="#374151">channel + bytes</text>
<line x1="361" y1="142" x2="361" y2="176" stroke="#374151" stroke-width="1.6" marker-end="url(#mwArrow)" />
<rect x="266" y="178" width="190" height="28" rx="14" fill="#bfdbfe" stroke="#2563eb" />
<text x="361" y="196" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">UDP multicast group</text>
<line x1="308" y1="206" x2="308" y2="238" stroke="#374151" stroke-width="1.6" marker-end="url(#mwArrow)" />
<line x1="414" y1="206" x2="414" y2="238" stroke="#374151" stroke-width="1.6" marker-end="url(#mwArrow)" />
<rect x="260" y="240" width="96" height="44" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="308" y="259" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Subscriber</text>
<text x="308" y="274" text-anchor="middle" font-size="10" fill="#374151">regex channel</text>
<rect x="366" y="240" width="96" height="44" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="414" y="259" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Subscriber</text>
<text x="414" y="274" text-anchor="middle" font-size="10" fill="#374151">logger / spy</text>
<text x="361" y="312" text-anchor="middle" font-size="10" fill="#374151">default provider URL:</text>
<text x="361" y="326" text-anchor="middle" font-size="10" fill="#374151">udpm://239.255.76.67:7667?ttl=0</text>
<text x="361" y="350" text-anchor="middle" font-size="10" fill="#374151">Best-effort UDP, fragmented;</text>
<text x="361" y="364" text-anchor="middle" font-size="10" fill="#374151">type fingerprint per message</text>
<rect x="486" y="40" width="222" height="340" rx="8" fill="#ffffff" stroke="#d97706" stroke-width="1.5" />
<text x="597" y="64" text-anchor="middle" font-size="15" font-weight="bold" fill="#78350f">Orocos RTT</text>
<text x="597" y="81" text-anchor="middle" font-size="10.5" fill="#374151">components + deployer, RT core</text>
<rect x="527" y="100" width="140" height="42" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="597" y="118" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Deployer</text>
<text x="597" y="133" text-anchor="middle" font-size="10" fill="#374151">.ops script / XML</text>
<line x1="565" y1="142" x2="538" y2="206" stroke="#6b7280" stroke-dasharray="4 3" />
<line x1="629" y1="142" x2="656" y2="206" stroke="#6b7280" stroke-dasharray="4 3" />
<text x="597" y="178" text-anchor="middle" font-size="10" fill="#6b7280">lifecycle</text>
<rect x="496" y="206" width="84" height="70" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="538" y="226" text-anchor="middle" font-size="10.5" font-weight="bold" fill="#111827">TaskContext A</text>
<text x="538" y="242" text-anchor="middle" font-size="10" fill="#374151">updateHook()</text>
<text x="538" y="258" text-anchor="middle" font-size="10" fill="#374151">out port</text>
<rect x="614" y="206" width="84" height="70" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="656" y="226" text-anchor="middle" font-size="10.5" font-weight="bold" fill="#111827">TaskContext B</text>
<text x="656" y="242" text-anchor="middle" font-size="10" fill="#374151">updateHook()</text>
<text x="656" y="258" text-anchor="middle" font-size="10" fill="#374151">in port</text>
<line x1="580" y1="258" x2="614" y2="258" stroke="#374151" stroke-width="1.6" marker-end="url(#mwArrow)" />
<text x="597" y="304" text-anchor="middle" font-size="10" fill="#374151">OutputPort → InputPort</text>
<text x="597" y="318" text-anchor="middle" font-size="10" fill="#374151">ConnPolicy: data or buffer(N)</text>
<text x="597" y="342" text-anchor="middle" font-size="10" fill="#374151">Lock-free ports, RT allocator,</text>
<text x="597" y="356" text-anchor="middle" font-size="10" fill="#374151">SCHED_FIFO periodic activities</text>
<text x="597" y="370" text-anchor="middle" font-size="10" fill="#374151">local, CORBA, MQueue, ROS</text>
<rect x="722" y="40" width="222" height="340" rx="8" fill="#ffffff" stroke="#7c3aed" stroke-width="1.5" />
<text x="833" y="64" text-anchor="middle" font-size="15" font-weight="bold" fill="#4c1d95">OpenRTM-aist</text>
<text x="833" y="81" text-anchor="middle" font-size="10.5" fill="#374151">OMG RTC model over CORBA</text>
<rect x="763" y="100" width="140" height="42" rx="6" fill="#ede9fe" stroke="#7c3aed" />
<text x="833" y="118" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Naming Service</text>
<text x="833" y="133" text-anchor="middle" font-size="10" fill="#374151">CORBA name lookup</text>
<line x1="801" y1="142" x2="774" y2="206" stroke="#6b7280" stroke-dasharray="4 3" />
<line x1="865" y1="142" x2="892" y2="206" stroke="#6b7280" stroke-dasharray="4 3" />
<text x="833" y="178" text-anchor="middle" font-size="10" fill="#6b7280">bind/resolve</text>
<rect x="732" y="206" width="84" height="70" rx="6" fill="#ede9fe" stroke="#7c3aed" />
<text x="774" y="226" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">RTC A</text>
<text x="774" y="242" text-anchor="middle" font-size="10" fill="#374151">onExecute()</text>
<text x="774" y="258" text-anchor="middle" font-size="10" fill="#374151">EC: periodic</text>
<rect x="850" y="206" width="84" height="70" rx="6" fill="#ede9fe" stroke="#7c3aed" />
<text x="892" y="226" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">RTC B</text>
<text x="892" y="242" text-anchor="middle" font-size="10" fill="#374151">onExecute()</text>
<text x="892" y="258" text-anchor="middle" font-size="10" fill="#374151">EC: periodic</text>
<line x1="816" y1="236" x2="850" y2="236" stroke="#374151" stroke-width="1.6" marker-end="url(#mwArrow)" />
<line x1="816" y1="262" x2="850" y2="262" stroke="#374151" stroke-width="1.4" stroke-dasharray="4 3" marker-end="url(#mwArrow)" />
<text x="833" y="304" text-anchor="middle" font-size="10" fill="#374151">DataPort: corba_cdr, shm, local</text>
<text x="833" y="318" text-anchor="middle" font-size="10" fill="#374151">ServicePort: IDL-defined RPC</text>
<text x="833" y="342" text-anchor="middle" font-size="10" fill="#374151">States: Inactive, Active, Error</text>
<text x="833" y="356" text-anchor="middle" font-size="10" fill="#374151">rtcd loads modules; rtshell CLI</text>
<text x="833" y="370" text-anchor="middle" font-size="10" fill="#374151">RTSystemEditor composes systems</text>
</svg>

### Concept Mapping Across Frameworks

| Concept | YARP | LCM | Orocos RTT | OpenRTM-aist |
| --- | --- | --- | --- | --- |
| Unit of software | Module or process (often `RFModule`) | Process | `TaskContext` | RTC (`DataFlowComponentBase`) |
| Data channel | Port (`/name:o`, `/name:i`) | Channel (string) | `OutputPort<T>`, `InputPort<T>` | `OutPort<T>`, `InPort<T>` |
| Request/reply | RPC port, `Bottle` or Thrift service | None built in | Operations (`OperationCaller`) | Service ports (CORBA IDL) |
| Configuration | `ResourceFinder`, `.ini` files | Application-defined | Properties, XML or scripts | Configuration sets, `rtc.conf` |
| Launch and compose | `yarpmanager`, `yarprun` | OS tools only | Deployer (`.ops` or XML) | `rtcd`, RTSystemEditor, rtshell |
| Introspection | `yarp` CLI, `yarplogger` | `lcm-spy`, `lcm-logger` | TaskBrowser, reporting components | rtshell, RTSystemEditor |

### YARP

#### Origins and Design Philosophy

YARP (Yet Another Robot Platform) began in the early 2000s at MIT CSAIL for humanoid platforms. It has since been developed mainly at the Istituto Italiano di Tecnologia (IIT) around the iCub humanoid. Three ideas drive its design:

- **OS and language independence.** It has a C++ core with SWIG-generated bindings.
- **Late binding.** Modules open uniquely named ports, and the wiring between ports is created, changed, and removed at runtime, outside module code.
- **Pluggable carriers.** The transport of each connection is chosen per connection.

#### Architecture

- **Library layering:** `YARP_os` (ports, threads, time, logging, configuration), `YARP_sig` (images, vectors, matrices), `YARP_dev` (device interfaces and `PolyDriver`), plus math, robot-interface, and other optional libraries.
- **Name server (`yarpserver`):** a registry mapping port names such as `/module/port` to network endpoints, commonly on TCP port 10000. Clients find it through stored configuration or multicast detection (`yarp detect`).
- **Direct data path:** data flows port to port. The server is consulted at registration and connection time. A server outage therefore typically blocks new registrations and connections while existing links continue, but this may vary by carrier and version.
- **Ports:** named endpoints owned by a process. They support many-to-many connections. Types include `Port` (unbuffered), `BufferedPort<T>`, `RpcClient`/`RpcServer`, and `Publisher<T>`/`Subscriber<T>` for ROS-style topics.
- **Connections:** created externally (`yarp connect`), by `yarpmanager`, or in code (`Network::connect`). Each selects a carrier.
- **Framing:** each connection begins with a magic header identifying YARP and the carrier, followed by a handshake exchanging port names. Payload framing depends on the carrier.
- **Naming convention:** `/module/function:i` for inputs, `/module/function:o` for outputs, and `/module/rpc` for command ports.

#### Carriers

| Carrier | Semantics | Typical use |
| --- | --- | --- |
| `tcp` | Reliable stream with per-message acknowledgment (default) | Commands, general data |
| `fast_tcp` | Reliable stream with reduced acknowledgment overhead | Higher-rate streams |
| `udp` | Unreliable datagrams | High-rate sensor data where loss is tolerable |
| `mcast` | UDP multicast | One-to-many streaming |
| `shmem` | Shared memory, same host | Large images |
| `local` | In-process | Components in one executable |
| `text`, `text_ack` | Line-oriented ASCII | Debugging, simple clients |
| `tcpros`, `rossrv`, `xmlrpc` | ROS 1 compatibility | Bridging to ROS 1 |
| `portmonitor` (modifier) | In-flight filtering or transformation via plugins | Rate limiting, format adaptation |

Carrier availability depends on build options and plugins. Acknowledgment behavior may vary by version.

#### Data Model and Typing

- **`Bottle`:** a self-describing nested list of 32/64-bit integers, doubles, strings, and blobs, with text (`(1 2.5 "hi" (a b))`) and binary encodings. It is flexible and tolerant of change, but offers no compile-time schema.
- **`Portable`:** user-defined classes implement `read(ConnectionReader&)` and `write(ConnectionWriter&)` to control the wire format.
- **Thrift IDL:** `yarpidl_thrift` generates C++ structs and RPC service stubs from `.thrift` files. The CMake helper `yarp_idl_to_dir` wires this into builds. Generated services attach to ports with `yarp().attachAsServer(port)` and `yarp().attachAsClient(port)`.

```thrift
struct Pose {
  1: double x;
  2: double y;
  3: double theta;
}

service RobotService {
  bool goto_pose(1: Pose target);
  Pose get_pose();
}
```

#### Execution Patterns

- **Read semantics:** `BufferedPort` is non-strict by default. If the reader lags, older unread messages may be dropped (latest-value semantics). `setStrict()` keeps every message at the cost of queue growth.
- **Write semantics:** `write(true)` waits for the previous write to complete, so a slow connection can block the writer.
- **Callbacks:** `useCallback(...)` on a `BufferedPort` invokes a handler on arrival instead of polling.
- **`RFModule`:** the standard module skeleton, with `configure`, `updateModule`, `getPeriod`, `respond`, and `close`.
- **`PeriodicThread`:** a periodic worker (it replaces the older `RateThread`).
- **`ResourceFinder`:** locates configuration files by context and command-line overrides (`--context`, `--from`).

#### Tooling

- `yarp` CLI: `name list`, `connect`, `disconnect`, `read`, `write`, `rpc`, `ping`, `detect`, `namespace`.
- `yarpmanager`: XML-described applications (modules, connections, resources) with a GUI.
- `yarprun`: remote process launching.
- `yarplogger`: log aggregation.
- `yarpview`: image viewing.
- `yarpdev`: instantiates device drivers.
- `yarprobotinterface`: loads robot hardware from XML.

#### Hardware Abstraction and Simulation Time

`yarp::dev::PolyDriver` is a factory for device drivers that implement standard interfaces (for example `IPositionControl`, `IEncoders`). Network wrapper/client device pairs (for example a control-board wrapper and `remote_controlboard`) expose the same interface across processes. For simulation, `yarp::os::Time::useNetworkClock("/clock")` makes module timing follow a simulator-published clock.

**Example**

```cpp
// producer.cpp
#include <yarp/os/Network.h>
#include <yarp/os/BufferedPort.h>
#include <yarp/os/Bottle.h>
#include <yarp/os/Time.h>
#include <yarp/os/LogStream.h>

int main()
{
    yarp::os::Network yarp;
    if (!yarp::os::Network::checkNetwork()) {
        yError() << "Name server not reachable (is yarpserver running?)";
        return 1;
    }
    yarp::os::BufferedPort<yarp::os::Bottle> out;
    if (!out.open("/demo/producer:o")) { return 1; }

    for (int i = 0; i < 1000; ++i) {
        yarp::os::Bottle& b = out.prepare();
        b.clear();
        b.addInt32(i);
        b.addFloat64(0.5 * i);
        b.addString("tick");
        out.write();
        yarp::os::Time::delay(0.1);
    }
    out.close();
    return 0;
}
```

```cpp
// consumer.cpp
#include <yarp/os/Network.h>
#include <yarp/os/BufferedPort.h>
#include <yarp/os/Bottle.h>
#include <yarp/os/LogStream.h>

int main()
{
    yarp::os::Network yarp;
    yarp::os::BufferedPort<yarp::os::Bottle> in;
    if (!in.open("/demo/consumer:i")) { return 1; }

    while (yarp::os::Bottle* b = in.read()) {      // blocking read
        yInfo() << "Received:" << b->toString();
    }
    return 0;
}
```

```cmake
cmake_minimum_required(VERSION 3.12)
project(yarp_demo LANGUAGES CXX)
find_package(YARP COMPONENTS os REQUIRED)
add_executable(producer producer.cpp)
target_link_libraries(producer PRIVATE YARP::YARP_os YARP::YARP_init)
add_executable(consumer consumer.cpp)
target_link_libraries(consumer PRIVATE YARP::YARP_os YARP::YARP_init)
```

```bash
yarpserver --write                                   # terminal 1: name server
./producer                                           # terminal 2
./consumer                                           # terminal 3
yarp name list                                       # inspect registered ports
yarp connect /demo/producer:o /demo/consumer:i udp   # wire at runtime; carrier chosen here
yarp disconnect /demo/producer:o /demo/consumer:i    # rewire without touching code
yarp read /probe /demo/producer:o                    # attach an extra debugging reader
```

**Output**

Representative only. Format, addresses, and port numbers vary.

```text
registration name /root ip 127.0.0.1 port 10000 type tcp
registration name /demo/producer:o ip 127.0.0.1 port 10012 type tcp
registration name /demo/consumer:i ip 127.0.0.1 port 10022 type tcp
[INFO] Received: 41 20.5 tick
```

**Example**

The `RFModule` pattern for a configurable, RPC-capable module:

```cpp
#include <yarp/os/all.h>

class DemoModule : public yarp::os::RFModule
{
    yarp::os::BufferedPort<yarp::os::Bottle> in_;
    yarp::os::RpcServer rpc_;
    double period_{0.05};

public:
    bool configure(yarp::os::ResourceFinder& rf) override
    {
        period_ = rf.check("period", yarp::os::Value(0.05)).asFloat64();
        const std::string name = rf.check("name", yarp::os::Value("demo")).asString();
        return in_.open("/" + name + "/in:i")
            && rpc_.open("/" + name + "/rpc")
            && attach(rpc_);                        // route RPC to respond()
    }
    double getPeriod() override { return period_; }
    bool updateModule() override
    {
        if (yarp::os::Bottle* b = in_.read(false)) { /* process b */ }
        return true;                                // false stops the module
    }
    bool respond(const yarp::os::Bottle& cmd, yarp::os::Bottle& reply) override
    {
        reply.addString(cmd.get(0).asString() == "ping" ? "pong" : "unknown");
        return true;
    }
    bool close() override { in_.close(); rpc_.close(); return true; }
};

int main(int argc, char** argv)
{
    yarp::os::Network yarp;
    yarp::os::ResourceFinder rf;
    rf.configure(argc, argv);
    DemoModule module;
    return module.runModule(rf);
}
```

The following diagram shows how a runtime connection between two YARP ports is established.

```mermaid
sequenceDiagram
    participant W as Writer process /demo/out
    participant S as yarpserver
    participant R as Reader process /demo/in
    participant C as yarp connect CLI
    W->>S: register /demo/out
    R->>S: register /demo/in
    C->>S: resolve /demo/out
    S-->>C: address of /demo/out
    C->>W: connect to /demo/in using carrier tcp
    W->>S: resolve /demo/in
    S-->>W: address of /demo/in
    W->>R: open connection and send carrier header
    loop streaming
        W->>R: message payload
    end
```

#### Interoperability and Limitations

**Key Points**

- **Strengths:** runtime rewiring, per-connection carriers, device abstraction, strong tooling, simulated-clock support, Thrift-based typed RPC, and maturity in humanoid research.
- **ROS 1:** supported through the `tcpros`/`rossrv` carriers and the `Node`/`Publisher`/`Subscriber` API. ROS 2 interoperability is typically achieved through bridges or wrapper devices `[Unverified]`. Check the current release notes.
- **Limitations:**
  - It depends on a central name server for new connections.
  - It has no DDS-style QoS policy set.
  - It offers soft real-time only.
  - `Bottle` payloads lack compile-time safety.
  - Documentation and community are centered on the iCub ecosystem `[Inference]`.

### LCM

#### Origins and Design Philosophy

LCM (Lightweight Communications and Marshalling) was created at MIT for the 2007 DARPA Urban Challenge vehicle. It was published as "LCM: Lightweight Communications and Marshalling" (Huang, Olson, Moore; IROS 2010). Its goals are:

- low latency and low overhead;
- no broker, daemon, or registry;
- type-safe cross-language messages from a small IDL;
- first-class logging, replay, and inspection tools.

#### Architecture

- **Providers and URLs:** the transport is selected by a URL. `udpm://` is UDP multicast, the default and the core of LCM. `file://` reads or writes log files. `memq://` is an in-process queue, useful for tests. A TCP-based provider (`tcpq://`) exists in some versions `[Unverified]`, so confirm availability and maturity for your release.
- **Default URL:** `udpm://239.255.76.67:7667?ttl=0`. The default TTL of 0 typically confines traffic to the local host. Raise it (`ttl=1` for a subnet) for multi-machine setups. `LCM_DEFAULT_URL` overrides the default.
- **Channels:** messages are published to a string channel name (at most 63 characters). Subscriptions take a regular expression, so one handler can cover many channels.
- **Packet format:** a single-datagram message carries a magic number, a sequence number, the channel name, and the payload. Larger messages are split into fragments carrying offsets and counts, and receivers reassemble them. Magic values distinguish short messages from fragments (commonly written LC02 and LC03). `[Unverified]` Protocol constants may differ between versions.
- **Type fingerprint:** each encoded message starts with an 8-byte hash derived recursively from the type definition. Decoders compare it to their compiled-in hash and reject mismatches.
- **Byte order:** big-endian on the wire.
- **Event loop:** the application calls `handle()` (blocking) or `handleTimeout(ms)`, and the registered callbacks run in the calling thread. A file descriptor is exposed so LCM can join `select`/`poll` loops.
- **Subscription queues:** bounded per subscription (tens of messages by default) and configurable. Overflow drops messages.
- **Delivery:** best-effort. There are no acknowledgments, retries, or backpressure, and one lost fragment drops the whole message.
- **Timestamps:** by convention, message types carry an `int64_t utime` in microseconds. The receive buffer also exposes a receive timestamp.

#### Message Definition and Code Generation

```text
package exlcm;

struct example_t
{
    int64_t  timestamp;
    double   position[3];
    double   orientation[4];
    int32_t  num_ranges;
    int16_t  ranges[num_ranges];
    string   name;
    boolean  enabled;
}
```

- **Primitives:** `int8_t`, `int16_t`, `int32_t`, `int64_t`, `byte`, `float`, `double`, `string`, `boolean`.
- **Compound types:** nested structs, fixed-size arrays, variable-length arrays whose length is another field, constants, and packages.
- **Not supported:** unions, optional fields, and inheritance.

```bash
lcm-gen -p example_t.lcm     # Python package exlcm/
lcm-gen -x example_t.lcm     # C++ headers exlcm/example_t.hpp
lcm-gen -j example_t.lcm     # Java classes
```

#### Tooling

- `lcm-gen`: code generation.
- `lcm-spy`: a Java GUI that lists channels, rates, and decoded fields. Generated Java types must be on its classpath.
- `lcm-logger`: records channels to a log file.
- `lcm-logplayer`: replays logs with speed control.
- `lcm-tunnel`: bridges LCM traffic between hosts or subnets over unicast.

#### Network Configuration

```bash
# LAN-scoped multicast instead of the default host-local scope
export LCM_DEFAULT_URL="udpm://239.255.76.67:7667?ttl=1"

# Single host with no network: give the loopback interface a multicast route
sudo ip link set lo multicast on
sudo ip route add 224.0.0.0/4 dev lo

# Larger socket receive buffers reduce drops on bursty or large messages
sudo sysctl -w net.core.rmem_max=2097152
sudo sysctl -w net.core.rmem_default=2097152
```

**Example**

```python
# publisher.py
import time
import lcm
from exlcm import example_t

lc = lcm.LCM()
msg = example_t()
msg.timestamp = int(time.time() * 1e6)
msg.position = (1.0, 2.0, 3.0)
msg.orientation = (1.0, 0.0, 0.0, 0.0)
msg.ranges = list(range(15))
msg.num_ranges = len(msg.ranges)
msg.name = "demo"
msg.enabled = True
lc.publish("EXAMPLE", msg.encode())
```

```python
# subscriber.py
import lcm
from exlcm import example_t

def on_example(channel, data):
    msg = example_t.decode(data)      # raises on fingerprint mismatch
    print(f"Received on {channel}: name={msg.name!r} "
          f"position={tuple(msg.position)} ranges={len(msg.ranges)}")

lc = lcm.LCM()
lc.subscribe("EXAMPLE", on_example)
try:
    while True:
        lc.handle()
except KeyboardInterrupt:
    pass
```

```cpp
// subscriber.cpp  (build: g++ -std=c++11 subscriber.cpp -llcm -o subscriber)
#include <iostream>
#include <lcm/lcm-cpp.hpp>
#include "exlcm/example_t.hpp"

struct Handler {
    void onExample(const lcm::ReceiveBuffer* rbuf, const std::string& chan,
                   const exlcm::example_t* msg) {
        std::cout << "Received on " << chan << ": " << msg->name << "\n";
    }
};

int main() {
    lcm::LCM lcm;
    if (!lcm.good()) return 1;
    Handler h;
    lcm.subscribe("EXAMPLE", &Handler::onExample, &h);
    while (0 == lcm.handle()) {}
    return 0;
}
```

**Output**

```text
Received on EXAMPLE: name='demo' position=(1.0, 2.0, 3.0) ranges=15
```

#### Fragmentation and Loss Amplification

A message of $S$ bytes sent through packets with usable payload $P$ needs $n$ fragments. If each fragment is lost independently with probability $p$, the probability that the whole message is lost is:

$$n = \left\lceil \frac{S}{P} \right\rceil, \qquad P_{\text{loss}} = 1 - (1 - p)^{n}$$

For $p = 0.01$, a 10-fragment message is lost about 9.6% of the time and a 100-fragment message about 63.4% of the time. Large payloads such as images over lossy links therefore need smaller messages, wired networks, or a different transport.

#### Schema Evolution

Any change to a type definition changes its fingerprint, so older decoders reject newer messages. Common strategies:

- Publish a new type on a versioned channel (for example `POSE_V2`).
- Dual-publish old and new types during migration.
- Log the schema source alongside recordings so old logs stay decodable.

#### Strengths and Limitations

**Key Points**

- **Strengths:**
  - Minimal setup and no broker.
  - Constant sender-side cost for any number of multicast subscribers.
  - Strong tooling for logging, replay, and inspection.
  - Simple, predictable semantics.
- **Limitations:**
  - It is pub/sub only. There is no built-in RPC, discovery, QoS, or security.
  - Delivery is best-effort with no flow control.
  - Strict fingerprint matching offers no schema evolution.
  - It needs multicast-friendly networks. Wi-Fi, container networks, and managed switches without IGMP configuration commonly cause problems.
- **Typical users:** MIT's Cheetah-family robot software, DARPA Robotics Challenge-era teams, and Drake's LCM interfaces `[Inference]`.

### Orocos RTT

#### Origins and Design Philosophy

Orocos (Open RObot COntrol Software) started in 2001 around KU Leuven and later passed to community maintainers. The ecosystem includes:

- **RTT (Real-Time Toolkit):** the component framework.
- **OCL (Orocos Component Library):** the deployer, TaskBrowser, reporting, and logging components.
- **KDL (Kinematics and Dynamics Library).**
- **BFL (Bayesian Filtering Library).**
- **Orocos Toolchain:** aggregates RTT, OCL, and code-generation tooling.

Its principle is that communication, execution, and configuration primitives must be usable inside hard real-time loops. That means bounded-time operations, lock-free data exchange, and no dynamic allocation in the real-time path.

#### Component Model

| Primitive | Purpose |
| --- | --- |
| Port (`InputPort<T>`, `OutputPort<T>`) | Data-flow communication between components |
| Property | Persistent configuration, loadable from and storable to XML |
| Attribute | Runtime state exposed to scripting and tools |
| Operation | Callable function, executed by the owner's thread (`OwnThread`) or the caller's (`ClientThread`) |
| Service | Named grouping of operations, ports, and properties |
| Activity | The thread of execution: periodic, non-periodic, slave, or sequential |
| Execution engine | Runs hooks, operation calls, and scripts for a component |
| Typekit | Registers types for transport, scripting, and introspection |

Operations can be invoked synchronously (`OperationCaller<T>`) or asynchronously (`.send()` returning a `SendHandle`, then `collect()`).

#### Lifecycle

`TaskContext` exposes lifecycle hooks: `configureHook`, `startHook`, `updateHook`, `stopHook`, `cleanupHook`, and `errorHook`. `updateHook` runs once per activity period, or per event for event-driven components. A component that calls `error()` enters a recoverable runtime-error state, and its `errorHook` runs in place of `updateHook`.

```mermaid
stateDiagram-v2
    [*] --> PreOperational
    PreOperational --> Stopped : configure()
    Stopped --> PreOperational : cleanup()
    Stopped --> Running : start()
    Running --> Stopped : stop()
    Running --> RunTimeError : error()
    RunTimeError --> Running : recover()
    Running --> Exception : uncaught exception
    Running --> FatalError : fatal()
```

Recovery paths out of `Exception` and `FatalError` differ between RTT versions. `[Unverified]` Consult the manual for your release.

#### Ports and Connection Policies

A `ConnPolicy` configures each connection:

| Field | Values | Meaning |
| --- | --- | --- |
| `type` | `DATA`, `BUFFER`, `CIRCULAR_BUFFER` | Last-value slot, FIFO that discards new samples when full, or FIFO that overwrites the oldest when full |
| `size` | integer | Buffer capacity |
| `lock_policy` | `UNSYNC`, `LOCKED`, `LOCK_FREE` | Synchronization strategy; lock-free is typical for real-time paths |
| `pull` | boolean | Receiver pulls instead of sender pushing (remote connections) |
| `transport`, `name_id` | integer, string | Select a transport plugin (CORBA, MQueue, ROS) and its endpoint or topic |

In code, `outPort.connectTo(inPort, RTT::ConnPolicy::buffer(10))` connects with a policy, and `ConnPolicy::data()` and `ConnPolicy::circularBuffer(n)` are the common alternatives. `read()` returns a `FlowStatus` of `NoData`, `OldData`, or `NewData`.

#### Activities and Execution

- `RTT::Activity`: owns a thread, periodic or event-driven, with a priority and scheduling policy.
- `SlaveActivity`: driven by another component's activity.
- `SequentialActivity`: executes in the caller's thread.
- Targets include `gnulinux` (SCHED_FIFO on PREEMPT_RT), `xenomai`, `lxrt` (RTAI), `macosx`, and `win32`.
- Real-time memory: RTT can use a TLSF (Two-Level Segregated Fit) allocator for bounded-time allocation in real-time contexts.
- Lock-free data structures: `DataObjectLockFree` and `BufferLockFree` back the lock-free port policies.

#### Real-Time Design Rules

- Pre-allocate in `configureHook`, including calling `setDataSample()` on output ports for variable-size types.
- Avoid allocation, blocking I/O, unbounded loops, and exceptions in `updateHook`.
- Use lock-free connection policies for cross-thread data.
- Lock and prefault memory (for example `mlockall`), and isolate CPUs and interrupt affinity for critical activities.
- Validate with measurement tools such as `cyclictest` and kernel tracing. Do not rely on analysis alone.

Fixed-priority periodic activities map directly onto classical analysis. For $n$ tasks with worst-case execution time $C_i$ and period $T_i$, the Liu–Layland rate-monotonic utilization bound is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

The exact worst-case response time $R_i$ is the fixed point of the following recurrence, where $hp(i)$ is the set of higher-priority tasks:

$$R_i^{(k+1)} = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

**Example**

An illustrative budget with assumed worst-case times, rate-monotonic priorities, independent tasks, and negligible blocking:

| Task | $C$ (ms) | $T$ (ms) | Utilization | Worst-case response (ms) |
| --- | --- | --- | --- | --- |
| Control loop | 0.15 | 1 | 0.15 | 0.15 |
| State estimator | 0.8 | 5 | 0.16 | 0.95 |
| Planner | 3 | 20 | 0.15 | 4.55 |

Total utilization is $U = 0.46$, below the bound $3(2^{1/3} - 1) \approx 0.78$. The planner's recurrence converges as $3 \rightarrow 4.25 \rightarrow 4.55 \rightarrow 4.55$, well inside its 20 ms period. Shared resources, I/O blocking, and jitter break these assumptions and need separate analysis.

#### Deployment and Scripting

The deployer loads component libraries, creates activities, wires ports, and drives the lifecycle. It is configured by `.ops` scripts, XML property files, or the Lua-based RTT-Lua. RTT scripting also supports program scripts and state-machine scripts (`.osd`). The TaskBrowser console lets you list components, read and set properties, call operations, and run script statements interactively.

**Example**

```cpp
// Integrator.cpp
#include <rtt/TaskContext.hpp>
#include <rtt/Port.hpp>
#include <rtt/Component.hpp>

class Integrator : public RTT::TaskContext
{
public:
    explicit Integrator(const std::string& name)
        : RTT::TaskContext(name, PreOperational), dt_(0.001), x_(0.0)
    {
        addEventPort("velocity_in", velocity_in_).doc("Velocity input; new data triggers updateHook");
        addPort("position_out", position_out_).doc("Integrated position");
        addProperty("dt", dt_).doc("Integration step in seconds");
        addOperation("reset", &Integrator::reset, this, RTT::OwnThread).doc("Reset state");
    }

    bool configureHook() override
    {
        position_out_.setDataSample(0.0);   // pre-allocate for real-time safety
        return dt_ > 0.0;
    }
    bool startHook() override { return true; }
    void updateHook() override
    {
        double v;
        if (velocity_in_.read(v) == RTT::NewData) {
            x_ += v * dt_;
            position_out_.write(x_);
        }
    }
    void stopHook() override {}
    void cleanupHook() override {}
    void reset() { x_ = 0.0; }

private:
    RTT::InputPort<double>  velocity_in_;
    RTT::OutputPort<double> position_out_;
    double dt_, x_;
};

ORO_CREATE_COMPONENT(Integrator)
```

```cmake
cmake_minimum_required(VERSION 3.5)
project(integrator)
find_package(OROCOS-RTT REQUIRED)
include(${OROCOS-RTT_USE_FILE_PATH}/UseOROCOS-RTT.cmake)
orocos_component(integrator Integrator.cpp)
orocos_generate_package()
```

```text
// deploy.ops
import("integrator")
loadComponent("integrator", "Integrator")
loadComponent("source", "VelocitySource")        // assumed second component

setActivity("source", 0.001, 80, ORO_SCHED_RT)   // 1 kHz, SCHED_FIFO priority 80
setActivity("integrator", 0.0, 70, ORO_SCHED_RT) // event-driven (period 0)

var ConnPolicy cp
cp.type = BUFFER
cp.size = 10
cp.lock_policy = LOCK_FREE
connect("source.velocity_out", "integrator.velocity_in", cp)

integrator.dt = 0.001
integrator.configure()
source.configure()
integrator.start()
source.start()
```

```bash
deployer-gnulinux -s deploy.ops     # real-time priorities require rtprio limits or CAP_SYS_NICE
```

Script constant names and deployer executable names may vary by RTT version and installation. `[Unverified]`

#### Transports and Integration

- **Transports:** local (in-process), CORBA for distributed deployments, POSIX message queues (MQueue) for inter-process on one host, and ROS via transport plugins. Transports marshal data through typekit-provided type support.
- **ROS 1:** `rtt_ros_integration` maps ports to topics.
- **ROS 2:** community integration packages exist, but their maintenance status varies. `[Unverified]`
- **Code generation:** `typegen` creates typekits for user types. The Rock framework (DFKI) builds on RTT with oroGen.
- **Algorithm libraries:** KDL is widely reused outside Orocos, notably in ROS kinematics tooling.

#### Strengths and Limitations

**Key Points**

- **Strengths:** deterministic, lock-free data exchange, a rigorous lifecycle, scripting and state machines, and mature kinematics libraries.
- **Limitations:**
  - It has a steep learning curve and heavy C++/CMake machinery.
  - Typekit and transport setup is intricate.
  - Development activity has been comparatively low in recent years `[Inference]`. Verify current maintenance before committing.
  - Some real-time control use cases have shifted to `ros2_control` in the ROS 2 ecosystem `[Inference]`.

### OpenRTM-aist

#### Origins and the RTC Standard

OpenRTM-aist is developed by AIST (Japan) as the reference implementation of the OMG Robotic Technology Component (RTC) specification, which builds on OMG's Super Distributed Objects (SDO) model. It is the core of RT-Middleware. Implementations exist in C++, Python, and Java. Components in different languages interoperate over CORBA IIOP. The project has multiple major release lines (1.x and 2.x). 2.x adds additional data-port transports and modernized build tooling `[Unverified]`, so confirm against the release notes.

#### Component Profile and Lifecycle

Every RTC carries a profile: `implementation_id`, `type_name`, `description`, `version`, `vendor`, `category`, `activity_type`, `max_instance`, `language`, and default configuration values (`conf.default.<name>`). The lifecycle is state-based, with callbacks:

- Created, then `onInitialize` into Inactive.
- `activate` moves to Active and calls `onActivated`.
- While Active, `onExecute` and then `onStateUpdate` run every tick.
- `deactivate` calls `onDeactivated`.
- An error return from `onExecute` triggers `onAborting` and moves the component to Error, where `onError` runs. `reset` calls `onReset` and returns to Inactive.
- `exit` calls `onFinalize`.

```mermaid
stateDiagram-v2
    [*] --> Created
    Created --> Inactive : onInitialize()
    Inactive --> Active : activate / onActivated()
    Active --> Active : onExecute() then onStateUpdate()
    Active --> Inactive : deactivate / onDeactivated()
    Active --> Error : RTC_ERROR / onAborting()
    Error --> Error : onError()
    Error --> Inactive : reset / onReset()
    Inactive --> [*] : exit / onFinalize()
```

#### Execution Contexts

An execution context (EC) is the logical thread that drives attached RTCs. The default `PeriodicExecutionContext` ticks at a configured rate. Variants include externally triggered contexts, plus simulator and real-time-OS-specific contexts (for example for OpenHRP3 or ART-Linux). `[Unverified]` Availability varies by version. The RTCs attached to one EC are typically executed sequentially in the same thread, so one slow `onExecute` delays its peers. Use separate ECs for components with different timing needs.

#### Ports and Connections

- **Data ports (`InPort<T>`, `OutPort<T>`):** typed unidirectional streams, using CORBA CDR-encoded types such as `RTC::TimedDouble` (a timestamp plus a value).
- **Service ports (`CorbaPort`):** provided and required interfaces defined in CORBA IDL, for request/reply interactions.
- **Interface types:** `corba_cdr` is the portable default. `shared_memory` and `direct` (in-process) are optimizations. The CORBA data-port interfaces (`OpenRTM::InPortCdr`, `OpenRTM::OutPortCdr`) return status codes such as `PORT_OK` and `BUFFER_FULL`.
- **Connection properties:** set through the `ConnectorProfile`.

| Property | Typical values |
| --- | --- |
| `dataport.dataflow_type` | `push`, `pull` |
| `dataport.interface_type` | `corba_cdr`, `shared_memory`, `direct` |
| `dataport.subscription_type` | `flush`, `new`, `periodic` |
| `dataport.buffer.length` | integer |
| `dataport.buffer.write.full_policy` | `overwrite`, `do_nothing`, `block` |
| `dataport.buffer.read.empty_policy` | `readback`, `do_nothing`, `block` |
| `dataport.publisher.push_policy` | `all`, `fifo`, `skip`, `new` |

#### Configuration, Naming, and Deployment

- **Naming:** RTCs register in a CORBA Naming Service (for example omniNames, started with `rtm-naming`), using name formats such as `%h.host_cxt/%n.rtc`.
- **Configuration sets:** parameters bound with `bindParameter` can be changed at runtime from tools.
- **Daemon:** `rtcd` loads RTC modules (shared libraries or Python modules) according to `rtc.conf`.

```text
corba.nameservers: localhost:2809
naming.formats: %h.host_cxt/%n.rtc
logger.enable: YES
logger.log_level: INFO
exec_cxt.periodic.type: PeriodicExecutionContext
exec_cxt.periodic.rate: 100
manager.modules.load_path: ./lib
manager.modules.preload: GainRTC.so
manager.components.precreate: GainRTC
```

#### Tooling

- **RTCBuilder:** an Eclipse plugin that generates RTC skeletons from a profile.
- **RTSystemEditor:** a GUI for composing systems by connecting ports and activating components.
- **rtshell:** a CLI toolset: `rtls`, `rtcon`, `rtdis`, `rtact`, `rtdeact`, `rtconf`, `rtcat`, `rtinject`, `rtresurrect`, and more.
- **Ecosystem:** the Choreonoid simulator and `hrpsys-base` humanoid controllers integrate with RTCs. ROS 1 bridges exist (for example `rtmros_common`), and ROS 2 bridging options vary. `[Unverified]`

**Example**

```cpp
#include <rtm/Manager.h>
#include <rtm/DataFlowComponentBase.h>
#include <rtm/DataInPort.h>
#include <rtm/DataOutPort.h>
#include <rtm/idl/BasicDataTypeSkel.h>      // include paths vary by version

static const char* gain_spec[] = {
    "implementation_id", "GainRTC",
    "type_name",         "GainRTC",
    "description",       "Scales a double signal",
    "version",           "1.0.0",
    "vendor",            "Example",
    "category",          "Example",
    "activity_type",     "PERIODIC",
    "kind",              "DataFlowComponent",
    "max_instance",      "10",
    "language",          "C++",
    "lang_type",         "compile",
    "conf.default.gain", "1.0",
    ""
};

class GainRTC : public RTC::DataFlowComponentBase
{
public:
    explicit GainRTC(RTC::Manager* manager)
        : RTC::DataFlowComponentBase(manager),
          m_inIn("in", m_in), m_outOut("out", m_out), m_gain(1.0) {}

    RTC::ReturnCode_t onInitialize() override
    {
        addInPort("in", m_inIn);
        addOutPort("out", m_outOut);
        bindParameter("gain", m_gain, "1.0");
        return RTC::RTC_OK;
    }
    RTC::ReturnCode_t onExecute(RTC::UniqueId /*ec_id*/) override
    {
        if (m_inIn.isNew()) {
            m_inIn.read();
            m_out.data = m_gain * m_in.data;
            m_outOut.write();
        }
        return RTC::RTC_OK;
    }

private:
    RTC::TimedDouble m_in, m_out;
    RTC::InPort<RTC::TimedDouble>  m_inIn;
    RTC::OutPort<RTC::TimedDouble> m_outOut;
    double m_gain;
};

extern "C" void GainRTCInit(RTC::Manager* manager)
{
    coil::Properties profile(gain_spec);
    manager->registerFactory(profile, RTC::Create<GainRTC>, RTC::Delete<GainRTC>);
}
```

```bash
rtm-naming                                        # start the CORBA naming service
rtcd -f rtc.conf                                  # load and instantiate RTC modules
rtls /localhost/                                  # browse registered components
rtcon /localhost/GainRTC0.rtc:out /localhost/Sink0.rtc:in
rtact /localhost/GainRTC0.rtc                     # activate (Inactive -> Active)
rtconf /localhost/GainRTC0.rtc set gain 2.5       # change configuration at runtime
rtdeact /localhost/GainRTC0.rtc
```

Exact path syntax and options vary by rtshell version.

#### Strengths and Limitations

**Key Points**

- **Strengths:**
  - A standards-based component model (OMG RTC/SDO).
  - Multi-language interoperability through CORBA.
  - Model-driven tooling (RTCBuilder, RTSystemEditor).
  - Runtime reconfiguration through configuration sets.
  - Integration with Japanese humanoid and industrial robotics ecosystems.
- **Limitations:**
  - CORBA adds marshalling overhead and conceptual weight.
  - Determinism depends on the OS, ORB, and execution context. Treat it as soft real-time unless validated otherwise `[Inference]`.
  - Community and some documentation are concentrated in Japan, and English resources may lag `[Inference]`.

### Cross-Framework Analysis

#### Communication Semantics

| Aspect | YARP | LCM | Orocos RTT | OpenRTM-aist |
| --- | --- | --- | --- | --- |
| Delivery | Reliable (`tcp`) or unreliable (`udp`, `mcast`) per connection | Best-effort | Per `ConnPolicy`; reliable over CORBA, local lock-free | CORBA-reliable; buffer policies define drops |
| Backpressure | `tcp` can block writers in strict mode | None (drops on overflow) | Buffer-full behavior set by policy | Full/empty policies: `overwrite`, `do_nothing`, `block` |
| Fan-out cost | Per connection (unicast) or multicast carrier | Constant at sender (multicast) | Per connection | Per connection |
| Schema evolution | Tolerant (`Bottle`); Thrift rules | Brittle (fingerprint) | Typekit-dependent | IDL-dependent |
| Discovery | Name server | None | Deployer/CORBA naming | CORBA naming |
| RPC | RPC ports, Thrift | None | Operations | Service ports |

Relative latency and jitter depend heavily on payload size, carrier, OS tuning, and hardware. Without a benchmark of the target system, treat any ordering as `[Inference]`. In-process or shared-memory paths are expected to beat network paths, and lock-free local connections to beat marshalled remote ones.

#### Quantitative Models

End-to-end latency is the sum of its stages:

$$L_{e2e} = L_{\text{enc}} + L_{\text{queue}} + L_{\text{net}} + L_{\text{dec}} + L_{\text{sched}}$$

Here $L_{\text{enc}}$ and $L_{\text{dec}}$ cover serialization, $L_{\text{queue}}$ covers buffering, $L_{\text{net}}$ is transport, and $L_{\text{sched}}$ is the wait for the receiving thread to run.

With $N$ subscribers, publish rate $f$, payload size $S$, and per-message overhead $H$, sender egress bandwidth is:

$$B_{\text{unicast}} = N \cdot f \cdot (S + H), \qquad B_{\text{multicast}} = f \cdot (S + H)$$

Per-connection transports (YARP `tcp`/`udp`, OpenRTM `push`, remote Orocos connections) follow the unicast form. Multicast transports (LCM `udpm`, YARP `mcast`) follow the multicast form, though each receiver still ingests the full stream.

#### Selection Guide

```mermaid
flowchart TD
    A{"Hard real-time control loop with bounded jitter?"}
    A -- yes --> O["Orocos RTT: RT-safe ports, SCHED_FIFO activities"]
    A -- no --> B{"Standards-based components, GUI composition, CORBA-style multi-language interop?"}
    B -- yes --> R["OpenRTM-aist"]
    B -- no --> C{"Brokerless, low-setup, loss-tolerant LAN telemetry, logging, visualization?"}
    C -- yes --> L["LCM"]
    C -- no --> D{"Runtime port wiring by name, device abstraction, selectable carriers?"}
    D -- yes --> Y["YARP"]
    D -- no --> X["Evaluate ROS 2 / DDS, ZeroMQ, or Zenoh"]
```

### Interoperability Patterns

The four frameworks use incompatible wire protocols and object models. Even where two share a base technology, such as Orocos' CORBA transport and OpenRTM's CORBA ports, application-level interoperability is not expected, because their IDL, naming, and object models differ `[Inference]`. Practical integration options:

- **Gateway process:** one process subscribes on framework A, translates, and publishes on framework B. This is the most common and most controllable approach.
- **Native transport plugins:** YARP carriers for ROS 1, Orocos transport plugins for ROS, and OpenRTM transport plugins let a framework speak another protocol directly.
- **Common wire format:** agree on an external schema (Protobuf, FlatBuffers, CDR, JSON) and implement thin adapters per framework.
- **Standards-based middleware:** DDS/RTPS interoperates across vendors by specification, and the OMG RTC specification standardizes component semantics. Both reduce bespoke bridging.

```mermaid
flowchart LR
    subgraph LCMDomain["LCM domain"]
        L1["Controller publishers"]
        LB(["udpm bus"])
        L1 --> LB
    end
    subgraph Gateway["Gateway process"]
        D1["LCM subscriber and decoder"]
        M["Schema and time mapping"]
        E1["YARP port writer"]
        D1 --> M --> E1
    end
    subgraph YARPDomain["YARP domain"]
        Y1["/bridge/pose:o"]
        Y2["Perception and cognition modules"]
        Y1 --> Y2
    end
    LB --> D1
    E1 --> Y1
```

**Example**

An LCM-to-YARP gateway in Python:

```text
package bridge;

struct pose_t
{
    int64_t utime;
    double  position[3];
    double  orientation[4];
}
```

```python
# lcm_to_yarp.py   (generate types first: lcm-gen -p pose_t.lcm)
import lcm
import yarp
from bridge import pose_t

yarp.Network.init()
out = yarp.BufferedPortBottle()
if not out.open("/bridge/pose:o"):
    raise SystemExit("cannot open YARP port")

def on_pose(channel, data):
    msg = pose_t.decode(data)
    b = out.prepare()
    b.clear()
    b.addInt64(msg.utime)                 # forward the source timestamp, do not restamp
    for v in list(msg.position) + list(msg.orientation):
        b.addFloat64(v)
    out.write()

lc = lcm.LCM()
lc.subscribe("POSE", on_pose)
try:
    while True:
        lc.handle()
finally:
    out.close()
    yarp.Network.fini()
```

**Key Points**

- **Schema mapping:** decide field correspondence and units explicitly. Version the mapping.
- **Time domains:** LCM messages carry application-defined timestamps (conventionally `utime` in microseconds). YARP uses `Stamp` (sequence number plus time) and can follow a simulated network clock. OpenRTM uses `RTC::Time` (seconds and nanoseconds). Forward source timestamps and define one reference clock for the system.
- **Delivery mapping:** a best-effort source feeding a reliable sink does not become reliable. Decide what happens on gaps and duplicates.
- **Rate and backpressure:** a gateway must drop, decimate, or buffer deliberately. Never let a slow sink stall a fast source.
- **Loop prevention:** with bidirectional bridges, tag or namespace bridged traffic so messages do not echo forever.
- **Failure handling:** reconnect automatically, expose health and drop counters, and log translation errors.

### Engineering Practices

- **Dependency inversion:** keep application logic independent of any middleware API behind a small interface, with one adapter per framework and an in-process fake for tests.

```cpp
#include <functional>
#include <string>

template <typename Msg>
struct MessageBus {
    using Handler = std::function<void(const Msg&)>;
    virtual ~MessageBus() = default;
    virtual bool publish(const std::string& topic, const Msg& msg) = 0;
    virtual void subscribe(const std::string& topic, Handler handler) = 0;
};
```

- **Testing:** unit-test logic without middleware. For integration tests, use LCM's `memq://` provider, a throwaway YARP name server, a scripted Orocos deployer run, or an OpenRTM naming service plus an rtshell script.
- **Containers and CI:** LCM multicast usually needs host networking or a configured bridge. YARP and CORBA use dynamic ports that firewalls must allow.
- **Observability:** use `lcm-spy` and logs, `yarplogger`, the Orocos TaskBrowser and reporting components, and RTSystemEditor or rtshell. Add heartbeat and rate monitors for every critical stream.
- **Record and replay:** LCM log files, YARP data dumpers, and Orocos reporting are the basis for regression tests against recorded data.
- **Interface contracts:** adopt naming conventions (YARP `/module/name:i`, versioned LCM channels, consistent Orocos and RTC port names) and treat message schemas as versioned APIs.
- **Security:** none of the four typically authenticates or encrypts by default `[Inference]`. Use network segmentation, VPN or tunnels, restricted multicast TTL, and firewalls. CORBA SSL options may exist for OpenRTM deployments `[Unverified]`.
- **Installation channels** typically include distribution packages, conda, PyPI (for example `lcm` and the Python OpenRTM implementation), and source builds. `[Unverified]` Check each project's documentation for the current method.

### Common Pitfalls

- **YARP:**
  - Running without a reachable name server.
  - Assuming `BufferedPort` delivers every message.
  - Carrier or namespace mismatches between machines.
- **LCM:**
  - Default `ttl=0` hides traffic from other hosts.
  - Multicast over Wi-Fi.
  - Missing IGMP configuration.
  - Undersized socket buffers.
  - Changing a type without updating all peers.
  - Very large messages over lossy links.
- **Orocos:**
  - Allocating or logging inside `updateHook`.
  - Forgetting `setDataSample`.
  - Running real-time activities without priority permissions.
  - Treating non-lock-free policies as real-time safe.
- **OpenRTM:**
  - Putting slow components in a shared execution context.
  - Mismatched IDL or CDR types between RTCs.
  - A missing or misconfigured naming service.
  - Assuming CORBA marshalling is deterministic.

**Conclusion**

YARP, LCM, Orocos RTT, and OpenRTM-aist each optimize a different corner of robotics middleware design. YARP favors runtime flexibility, LCM favors minimal brokerless messaging, Orocos favors deterministic real-time component execution, and OpenRTM favors standardized, tool-assisted component systems. They are not drop-in substitutes, and moving between them or combining them means translating schemas, clocks, and delivery guarantees. Choose by the control-loop timing requirements, network environment, typing discipline, and tooling needs of the system. Hide the middleware API behind an adapter interface so that choice stays reversible.

**Next Steps**

- Build the LCM-to-YARP gateway and measure drop rate and added latency under load.
- Deploy the Orocos `Integrator` under a PREEMPT_RT kernel and measure jitter with `cyclictest`.
- Create two OpenRTM RTCs, compose them with rtshell, and compare `push` and `pull` data-flow settings.
- Implement the `MessageBus` abstraction with LCM and YARP adapters and an in-process fake for tests.

**Related Topics**

- ROS 2, DDS, and the RTPS wire protocol; DDS QoS policies
- Zenoh, ZeroMQ, and NNG as lightweight transports
- gRPC, Protobuf, FlatBuffers, and Cap'n Proto schema evolution
- OPC UA, MQTT, and fieldbus integration (EtherCAT, CAN)
- `ros2_control` and real-time controller frameworks
- PREEMPT_RT tuning, CPU isolation, and latency measurement
- CORBA fundamentals and the OMG RTC/SDO specifications
- Logging and replay formats (MCAP, rosbag2) and time synchronization (PTP, chrony)
- Middleware benchmarking methodology