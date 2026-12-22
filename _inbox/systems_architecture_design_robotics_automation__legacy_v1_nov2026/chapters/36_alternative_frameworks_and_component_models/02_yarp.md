## YARP


### Scope and Motivation

**YARP** (Yet Another Robot Platform) is a C++ middleware and library collection for building distributed robot control systems out of independent processes. It originated in humanoid robotics research (MIT, then the Italian Institute of Technology for the iCub humanoid) and is maintained today by the open-source `robotology` community. It is the communication backbone of the iCub software stack and a number of humanoid, whole-body control, and perception projects.

Its **component model** has four ideas:

- A **port** is a named, process-owned endpoint that sends or receives data. Ports are registered by name with a **name server**.
- A **connection** is an explicit link between one output port and one input port, with a **carrier** (the transport and protocol) chosen per connection.
- A **module** is a process, usually built from the `RFModule` pattern, that opens ports, reads configuration through a `ResourceFinder`, and runs an update loop.
- A **device** is a hardware or algorithm abstraction that uses standard interfaces, opened through the `PolyDriver` factory. It can be exposed to the network by wrapper devices.

Two systems recur throughout this reference. **ROS 2** is a middleware where nodes exchange typed messages over topics, services, and actions, with endpoints matched by name and QoS (Quality of Service) policies. **Orocos RTT** (Real-Time Toolkit) is a C++ component framework built around the `TaskContext` abstraction and lock-free ports, aimed at hard real-time control loops.

**Key Points**

- Data flows **peer to peer**. The name server resolves names to addresses, and it is not in the data path.
- Connections are normally made by an **external agent** (the `yarp connect` command, a manager application, or code), not by automatic name and QoS matching. The graph topology is therefore a deployment artifact.
- The **carrier is a per-connection decision**, so the same output port can feed a local consumer over shared memory, a remote consumer over TCP, and a viewer over MJPEG at the same time.
- YARP is a **soft real-time** middleware. Fixed-rate loops are supported (`PeriodicThread`), but bounded latency depends on OS configuration, not on YARP [Inference].
- Standard carriers provide no built-in authentication or encryption [Unverified for the latest releases]. Deploy YARP inside a trusted or tunneled network.
- Tool names, device names, and CMake macros change between YARP 3.x releases (several network-wrapper devices were renamed). Validate commands against the installed version.

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="100%" role="img" font-family="sans-serif">
<title>YARP Network Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" stroke="#999999" />
<text x="450" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#111111">YARP Network Architecture (svg_diagram)</text>
<rect x="350" y="45" width="200" height="75" rx="8" fill="#fff4e0" stroke="#c27c0e" stroke-width="2" />
<text x="450" y="72" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">yarpserver</text>
<text x="450" y="92" text-anchor="middle" font-size="11" fill="#111111">name to host:port and carrier</text>
<text x="450" y="108" text-anchor="middle" font-size="11" fill="#111111">not in the data path</text>
<rect x="20" y="60" width="300" height="300" rx="8" fill="#e8f1ff" stroke="#3b6fb6" stroke-width="2" />
<text x="170" y="82" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Host A (robot computer)</text>
<rect x="40" y="95" width="260" height="75" rx="6" fill="#ffffff" stroke="#3b6fb6" />
<text x="170" y="113" text-anchor="middle" font-size="12" fill="#111111">grabber (device wrapper)</text>
<rect x="60" y="123" width="220" height="32" rx="4" fill="#cfe0fa" stroke="#3b6fb6" />
<text x="170" y="144" text-anchor="middle" font-size="12" fill="#111111">/grabber/img:o</text>
<rect x="40" y="195" width="260" height="145" rx="6" fill="#ffffff" stroke="#3b6fb6" />
<text x="170" y="213" text-anchor="middle" font-size="12" fill="#111111">controller (RFModule)</text>
<rect x="60" y="231" width="220" height="30" rx="4" fill="#cfe0fa" stroke="#3b6fb6" />
<text x="170" y="251" text-anchor="middle" font-size="12" fill="#111111">/ctrl/setpoint:i</text>
<rect x="60" y="275" width="220" height="30" rx="4" fill="#cfe0fa" stroke="#3b6fb6" />
<text x="170" y="295" text-anchor="middle" font-size="12" fill="#111111">/ctrl/rpc:i</text>
<rect x="580" y="60" width="300" height="300" rx="8" fill="#e6f6e9" stroke="#2e8b57" stroke-width="2" />
<text x="730" y="82" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Host B (workstation)</text>
<rect x="600" y="95" width="260" height="75" rx="6" fill="#ffffff" stroke="#2e8b57" />
<text x="730" y="113" text-anchor="middle" font-size="12" fill="#111111">yarpview</text>
<rect x="620" y="123" width="220" height="32" rx="4" fill="#cdecd3" stroke="#2e8b57" />
<text x="730" y="144" text-anchor="middle" font-size="12" fill="#111111">/view</text>
<rect x="600" y="195" width="260" height="145" rx="6" fill="#ffffff" stroke="#2e8b57" />
<text x="730" y="213" text-anchor="middle" font-size="12" fill="#111111">planner (RFModule)</text>
<rect x="620" y="231" width="220" height="30" rx="4" fill="#cdecd3" stroke="#2e8b57" />
<text x="730" y="251" text-anchor="middle" font-size="12" fill="#111111">/plan/setpoint:o</text>
<rect x="620" y="275" width="220" height="30" rx="4" fill="#cdecd3" stroke="#2e8b57" />
<text x="730" y="295" text-anchor="middle" font-size="12" fill="#111111">/plan/rpc:i</text>
<line x1="280" y1="139" x2="618" y2="139" stroke="#333333" stroke-width="3" marker-end="url(#arrY1)" />
<text x="450" y="160" text-anchor="middle" font-size="11" fill="#111111">image stream (mjpeg or udp)</text>
<line x1="618" y1="246" x2="282" y2="246" stroke="#333333" stroke-width="3" marker-end="url(#arrY1)" />
<text x="450" y="238" text-anchor="middle" font-size="11" fill="#111111">setpoints (fast_tcp)</text>
<line x1="170" y1="60" x2="350" y2="85" stroke="#c27c0e" stroke-width="2" stroke-dasharray="6,4" />
<line x1="730" y1="60" x2="550" y2="85" stroke="#c27c0e" stroke-width="2" stroke-dasharray="6,4" />
<text x="228" y="62" text-anchor="middle" font-size="10" fill="#111111">register / query</text>
<text x="672" y="62" text-anchor="middle" font-size="10" fill="#111111">register / query</text>
<text x="450" y="385" text-anchor="middle" font-size="12" fill="#111111">Dashed: name resolution (control plane). Solid: data between ports (data plane).</text>
<text x="450" y="403" text-anchor="middle" font-size="12" fill="#111111">Connections are created by an external agent or by the modules, one carrier per connection.</text>
</svg>
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 370" width="100%" role="img" font-family="sans-serif">
<title>YARP Software Stack (svg_diagram)</title>
<rect x="0" y="0" width="900" height="370" fill="#ffffff" stroke="#999999" />
<text x="450" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#111111">YARP Software Stack (svg_diagram)</text>
<rect x="30" y="45" width="560" height="52" rx="6" fill="#e6f6e9" stroke="#2e8b57" stroke-width="2" />
<text x="310" y="66" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Applications</text>
<text x="310" y="85" text-anchor="middle" font-size="11" fill="#111111">RFModule processes, yarpmanager application XML, robot interface XML</text>
<rect x="30" y="105" width="560" height="52" rx="6" fill="#fff4e0" stroke="#c27c0e" stroke-width="2" />
<text x="310" y="126" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Device layer (yarp_dev)</text>
<text x="310" y="145" text-anchor="middle" font-size="11" fill="#111111">PolyDriver, device interfaces, network wrapper servers and clients</text>
<rect x="30" y="165" width="560" height="62" rx="6" fill="#e8f1ff" stroke="#3b6fb6" stroke-width="2" />
<text x="310" y="186" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Core libraries</text>
<text x="310" y="205" text-anchor="middle" font-size="11" fill="#111111">yarp_os: Port, Bottle, Property, Thread, ResourceFinder, Time</text>
<text x="310" y="220" text-anchor="middle" font-size="11" fill="#111111">yarp_sig: Vector, Matrix, Image yarp_math: linear algebra helpers</text>
<rect x="30" y="235" width="560" height="52" rx="6" fill="#f3e8fb" stroke="#7a3fa0" stroke-width="2" />
<text x="310" y="256" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Carrier and device plugins</text>
<text x="310" y="275" text-anchor="middle" font-size="11" fill="#111111">tcp, fast_tcp, udp, mcast, shmem, local, mjpeg, h264, portmonitor, tcpros</text>
<rect x="30" y="295" width="560" height="45" rx="6" fill="#f2f2f2" stroke="#777777" stroke-width="2" />
<text x="310" y="322" text-anchor="middle" font-size="12" fill="#111111">Operating system: sockets, threads, shared memory, clocks (Linux, macOS, Windows)</text>
<rect x="620" y="45" width="250" height="165" rx="6" fill="#fde8e8" stroke="#b03a3a" stroke-width="2" />
<text x="745" y="66" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Companion tools</text>
<text x="745" y="88" text-anchor="middle" font-size="11" fill="#111111">yarp (command line), yarpserver</text>
<text x="745" y="106" text-anchor="middle" font-size="11" fill="#111111">yarprun, yarpmanager, yarpdev</text>
<text x="745" y="124" text-anchor="middle" font-size="11" fill="#111111">yarprobotinterface, yarplogger</text>
<text x="745" y="142" text-anchor="middle" font-size="11" fill="#111111">yarpview, yarpscope</text>
<text x="745" y="160" text-anchor="middle" font-size="11" fill="#111111">yarpdatadumper, yarpdataplayer</text>
<text x="745" y="178" text-anchor="middle" font-size="11" fill="#111111">yarpmotorgui</text>
<rect x="620" y="220" width="250" height="120" rx="6" fill="#e8e8f8" stroke="#5a5aa6" stroke-width="2" />
<text x="745" y="241" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Language bindings</text>
<text x="745" y="263" text-anchor="middle" font-size="11" fill="#111111">C++ (native), Python, Java, C#</text>
<text x="745" y="281" text-anchor="middle" font-size="11" fill="#111111">Lua, Ruby, MATLAB, Simulink</text>
<text x="745" y="299" text-anchor="middle" font-size="11" fill="#111111">generated mostly through SWIG</text>
<text x="745" y="317" text-anchor="middle" font-size="11" fill="#111111">availability varies by release</text>
</svg>

### Core Concepts

| Concept | Definition | Closest Analogue |
| --- | --- | --- |
| **Port** | Named endpoint owned by a process. It sends, receives, or serves RPC. Names begin with `/` and are unique within a namespace. | Topic endpoint or node interface |
| **Connection** | Link from one output port to one input port, with a carrier. An output port can have many connections, and an input port can accept many. | Matched publisher and subscriber |
| **Carrier** | Transport and protocol for one connection (`tcp`, `udp`, `shmem`, ...), possibly with modifiers. | Per-connection transport and QoS |
| **Name server** | Registry that maps port names to addresses. Used to open connections, not to move data. | DDS discovery, ROS graph discovery |
| **Namespace** | Name-server scope (default `/root`). Several can coexist. | ROS domain ID |
| **Bottle** | Self-describing, nestable list of ints, doubles, strings, and blobs. | Dynamic message or JSON |
| **Portable** | C++ interface for custom types that serialize themselves onto a port. | Message type |
| **RFModule** | Base class for a module with configure, periodic update, RPC `respond`, and shutdown hooks. | Lifecycle node |
| **ResourceFinder** | Configuration locator and parser (command line, `.ini` files, search contexts). | Parameter files and launch arguments |
| **PolyDriver** | Factory that opens a named device and exposes its interfaces through `view()`. | Hardware interface plugin loader |
| **Envelope / Stamp** | Optional sequence number and timestamp attached to a message. | `header.stamp` |

**Port naming convention.** The community convention is `/<module>/<function>:<direction>`, with `:i` for input, `:o` for output, and `:rpc` or `/rpc:i` for command channels. For robot parts it is `/<robot>/<part>/state:o`, `/<robot>/<part>/command:i`, and `/<robot>/<part>/rpc:i`. Names should include a user-configurable prefix so several instances can coexist.

**Type checking.** By default a connection does not verify that the writer and reader agree on the payload type. A mismatch appears as a failed read or misinterpreted data at the reader. Typed ports with explicit schemas (Thrift-generated types) and a `Vector`-sized check on every read are the practical defenses [Unverified: optional type declarations exist and their enforcement varies by version].

### Name Server and Connection Lifecycle

When a port opens, it binds a listening socket and registers `(name, host, port, carrier list)` with the name server. A connection request is carried out by the *source* port, which asks the name server for the destination's address and contacts it directly.

```mermaid
sequenceDiagram
    participant U as yarp connect
    participant NS as Name Server
    participant A as Output Port a
    participant B as Input Port b
    A->>NS: register a (host, port)
    B->>NS: register b (host, port)
    U->>NS: query a
    NS-->>U: address of a
    U->>A: connect a to b with carrier tcp
    A->>NS: query b
    NS-->>A: address of b
    A->>B: open carrier connection and handshake
    B-->>A: accepted
    A-->>U: connection ok
    loop each message
        A->>B: data sent directly
    end
```

**Consequences**

- If the name server stops, **established connections keep working**, but new ports cannot register and new connections cannot be made.
- A stale registration (a crashed process) remains in the server until cleaned (`yarp clean`), and opening a port with the same name may fail or be refused until then.
- Connection setup requires the name server and both endpoints to be reachable, so firewall rules must allow each port's dynamically assigned listening port, unless a fixed range is configured.

#### Name Server Configuration

```bash
# Start the name server and record its address so clients can find it
yarpserver --write

# Client side: point at a specific server (stored in the YARP configuration directory)
yarp conf 192.168.1.10 10000

# Check configuration and reachability
yarp where
yarp detect          # tries to locate a server on the local network [Unverified: behavior varies by version]
```

Related environment variables include `YARP_CONFIG_HOME` and `YARP_DATA_DIRS` (configuration and resource search paths), `YARP_ROBOT_NAME` (selects robot-specific configuration), `YARP_CLOCK` (network clock port), and `YARP_FORWARD_LOG_ENABLE` (forward logs to a logger port).

#### Command-Line Toolbox

| Command | Purpose |
| --- | --- |
| `yarp name list` | List registered ports with address and carrier |
| `yarp exists /port` | Test whether a port is registered and reachable |
| `yarp wait /port` | Block until a port appears |
| `yarp connect /a /b [carrier]` | Create a connection, optionally with a carrier string |
| `yarp disconnect /a /b` | Remove a connection |
| `yarp read /name` | Create a port that prints incoming data |
| `yarp write /name` | Create a port that sends typed-in data |
| `yarp rpc /port` | Open an interactive RPC session to a port |
| `yarp ping /port` | Query a port and report basic information |
| `yarp clean` | Remove registrations of unreachable ports |
| `yarp conf`, `yarp where`, `yarp detect`, `yarp namespace` | Inspect or change the name server configuration |
| `yarp run` | Start or use a remote process launcher daemon |
| `yarp plugin` | Inspect registered carrier and device plugins |

### Ports and Data Flow

#### Port Classes

| Class | Behavior |
| --- | --- |
| `yarp::os::Port` | Unbuffered. `write()` sends from the caller's object and can block while sending. |
| `yarp::os::BufferedPort<T>` | Typed port with internal buffers. `prepare()` returns an object to fill, and `write()` hands it off. `read()` returns the next received object. |
| `yarp::os::RpcServer` / `RpcClient` | Request and reply ports for commands. |
| `yarp::os::Node` | ROS-interoperability entity that owns ROS-style publishers and subscribers [Unverified: scope depends on version]. |

#### Write and Read Semantics

- **`BufferedPort::prepare()`** returns a buffer owned by the port. Fill it, call `write()`, and call `prepare()` again for the next message. Never keep a reference across a `write()`.
- **`write(false)`** (default, non-strict) does not wait for the previous message to be delivered. If a receiver is slow, intermediate messages can be skipped, which favors fresh data.
- **`writeStrict()`** (or `setStrict()` on the writer) waits for delivery, which prevents loss but can block or accumulate a backlog.
- **`read(true)`** blocks until data arrives. **`read(false)`** returns `nullptr` immediately when nothing is new, which is the right call inside a fixed-rate loop. The returned pointer is valid until the next `read()`.
- **`setStrict()` on the reader** asks the input port to keep every message instead of only the newest. Backlog is then unbounded unless the consumer keeps up.
- **Callbacks** (`useCallback(TypedReaderCallback<T>&)`) run on a port-owned thread. Protect shared state with a mutex or atomics.
- **`interrupt()`** unblocks pending `read()` calls and must be called before `close()` in a shutdown path, or a reader thread can hang.

Per-connection I/O typically uses one thread per connection endpoint, so a port with many connections costs threads and context switches [Unverified for current versions].

**Example**

```cpp
// sender.cpp
#include <yarp/os/BufferedPort.h>
#include <yarp/os/Bottle.h>
#include <yarp/os/LogStream.h>
#include <yarp/os/Network.h>
#include <yarp/os/Stamp.h>
#include <yarp/os/Time.h>

int main()
{
  yarp::os::Network yarp;                              // initializes the library; keep it alive
  if (!yarp::os::Network::checkNetwork(5.0)) {
    yError() << "name server not reachable";
    return 1;
  }

  yarp::os::BufferedPort<yarp::os::Bottle> out;
  if (!out.open("/demo/sender/data:o")) {
    yError() << "cannot open port (name in use?)";
    return 1;
  }

  for (int i = 0; i < 100; ++i) {
    yarp::os::Bottle& b = out.prepare();               // buffer owned by the port
    b.clear();
    b.addInt32(i);
    b.addFloat64(0.5 * i);
    b.addString("tick");

    yarp::os::Stamp stamp(i, yarp::os::Time::now());   // sequence number and timestamp
    out.setEnvelope(stamp);
    out.write();                                       // non-strict hand-off
    yarp::os::Time::delay(0.1);
  }
  out.close();
  return 0;
}
```

```cpp
// receiver.cpp: callback-based reader
#include <yarp/os/BufferedPort.h>
#include <yarp/os/Bottle.h>
#include <yarp/os/LogStream.h>
#include <yarp/os/Network.h>
#include <yarp/os/Stamp.h>
#include <yarp/os/Time.h>

class Processor : public yarp::os::TypedReaderCallback<yarp::os::Bottle>
{
public:
  yarp::os::BufferedPort<yarp::os::Bottle>* port{nullptr};

  void onRead(yarp::os::Bottle& b) override
  {
    if (b.size() != 3 || !b.get(0).isInt32() || !b.get(1).isFloat64()) {
      yWarning() << "malformed message:" << b.toString();   // validate before use
      return;
    }
    yarp::os::Stamp s;
    port->getEnvelope(s);
    yInfo() << "n =" << b.get(0).asInt32() << "value =" << b.get(1).asFloat64()
            << "seq =" << s.getCount();
  }
};

int main()
{
  yarp::os::Network yarp;
  yarp::os::BufferedPort<yarp::os::Bottle> in;
  Processor proc;
  proc.port = &in;
  in.useCallback(proc);
  if (!in.open("/demo/receiver/data:i")) {return 1;}
  yarp::os::Time::delay(60.0);                         // a real program waits on a signal
  in.interrupt();
  in.close();
  return 0;
}
```

**Output**

```bash
yarpserver --write &
./receiver &
./sender &
yarp connect /demo/sender/data:o /demo/receiver/data:i tcp
```

```text
[INFO] n = 3 value = 1.5 seq = 3
[INFO] n = 4 value = 2 seq = 4
```

The exact log format and prefix depend on the YARP version.

#### RPC Ports

An `RpcServer` accepts a `Bottle` command and returns a `Bottle` reply. The caller blocks until the reply arrives, so a fast control loop should never `write` to a slow RPC peer from its hot path. Typical RPC commands are discrete and rare: configure, start, stop, set a limit, query status.

```bash
yarp rpc /gate/rpc:i
# type: get_limit
# Response: 0.4
```

### Carriers

A carrier is selected by the optional third argument to `yarp connect`, by `Network::connect(src, dst, carrier)`, or by a `<protocol>` element in an application file. The default is `tcp`.

| Carrier | Transport | Delivery | Typical Use |
| --- | --- | --- | --- |
| `tcp` | TCP stream with YARP framing and per-message acknowledgement [Unverified: handshake details vary] | Reliable, ordered | Default for commands, state, and RPC |
| `fast_tcp` | TCP without the per-message reply | Reliable, ordered, lower latency and overhead | High-rate streams and control setpoints |
| `udp` | UDP datagrams | Unreliable, size-limited datagrams | Tolerant streams on a clean LAN |
| `mcast` | UDP multicast | Unreliable, one sender to many receivers | One producer, many LAN consumers |
| `shmem` | Shared memory | Reliable, same host | Large payloads between processes on one machine |
| `local` | In-process hand-off | Reliable | Ports within one process |
| `text`, `text_ack` | ASCII | Reliable | Debugging with `telnet` or `netcat` |
| `mjpeg` | JPEG-compressed image stream | Lossy, image only | Camera streams to viewers |
| `h264` | H.264 video via a media framework | Lossy, image only | Low-bandwidth video [Unverified: requires optional dependencies] |
| `tcpros`, `rossrv`, `xmlrpc` | ROS 1 interoperability protocols | Per protocol | Bridging with ROS 1 nodes |

Plugin availability depends on how YARP was built. Check with `yarp plugin` or the build configuration.

```mermaid
flowchart TD
    A["Connection needed"] --> B{"Same process?"}
    B -->|"Yes"| C["local"]
    B -->|"No"| D{"Same host?"}
    D -->|"Yes, large payloads"| E["shmem"]
    D -->|"Yes, small payloads"| F["tcp or fast_tcp"]
    D -->|"No"| G{"Loss tolerable?"}
    G -->|"No"| H{"Per-message ack needed?"}
    H -->|"Yes"| I["tcp"]
    H -->|"No, minimise latency"| J["fast_tcp"]
    G -->|"Yes"| K{"One producer, many LAN consumers?"}
    K -->|"Yes"| L["mcast"]
    K -->|"No"| M{"Image stream?"}
    M -->|"Yes"| N["mjpeg or h264"]
    M -->|"No"| O["udp"]
```

#### Carrier Modifiers and Port Monitors

A **modifier** is appended to the carrier name with `+`. The **port monitor** modifier runs user code on every message passing through one side of a connection, so it can filter, transform, rate-limit, or log data without changing either module. Monitors can be written as shared-library plugins or as Lua scripts.

```bash
# Run a Lua filter on the receiving side of this connection
yarp connect /gate/out:o /driver/vel:i tcp+recv.portmonitor+type.lua+file.clip_filter
```

The modifier syntax and the monitor callback names (for example `PortMonitor.create`, `PortMonitor.accept`, `PortMonitor.update`) belong to the installed version and should be checked in its documentation [Unverified]. Monitors run in the connection's I/O thread, so a slow monitor delays that connection.

**Persistent connections.** The name server can store a requested connection and establish it whenever both ports appear (`yarp connect --persist`), which suits systems where modules restart independently [Unverified: option name and availability vary by version].

### Data Types and Serialization

| Type | Use When | Notes |
| --- | --- | --- |
| `yarp::os::Bottle` | Low-rate commands, configuration, quick prototypes | Self-describing and printable (`(a 1 2.5)`). Parsing and per-element type tags add cost, so avoid it for high-rate numeric arrays. |
| `yarp::os::Property` | Key-value configuration | Used for device options and parameter exchange. |
| `yarp::sig::Vector` / `Matrix` | Numeric arrays at control-loop rates | Compact binary form. |
| `yarp::sig::ImageOf<PixelRgb>` / `FlexImage` | Camera images | Pair with `mjpeg` or `fast_tcp`. `yarp::cv` helpers wrap images as OpenCV matrices. |
| `yarp::sig::Sound` | Audio buffers | Streams of samples. |
| **Thrift-generated types** | Stable, versioned, typed interfaces | Generated by the YARP IDL tool from a `.thrift` file. |
| Custom `yarp::os::Portable` | Special wire formats | Implement `read(ConnectionReader&)` and `write(ConnectionWriter&)`. |

A Bottle encodes a type tag per element, so a Bottle of doubles is noticeably larger than the same data as a `Vector` [Inference: verify against the wire format of the installed version].

**Value access rule.** `Bottle::get(i)` returns a `Value`. Calling `asInt32()` on a double does not fail loudly. It returns a conversion or zero. Always test `isInt32()`, `isFloat64()`, or `isString()` before use, and check `size()`.

#### Units and Conventions

YARP has no mandatory unit system, but control-board interfaces conventionally use **degrees** and **degrees per second** for joints (an iCub heritage), whereas ROS conventions use radians and meters. Convert at the boundary between the two worlds and name the unit in port documentation.

### Module Pattern: RFModule and ResourceFinder

`RFModule` supplies the standard module skeleton, including RPC dispatch through `respond()`.

```mermaid
stateDiagram-v2
    [*] --> Configuring: runModule(rf)
    Configuring --> Running: configure() returns true
    Configuring --> [*]: configure() returns false
    Running --> Running: updateModule() true, wait getPeriod()
    Running --> Interrupting: updateModule() false or stopModule()
    Interrupting --> Closing: interruptModule()
    Closing --> [*]: close()
```

**Example**

A velocity gate. It clamps incoming velocity vectors, rejects malformed input, outputs zero when commands stop arriving (a **watchdog**), and exposes run-time control over RPC.

```cpp
// velocity_gate.cpp
#include <algorithm>
#include <atomic>
#include <cmath>
#include <cstddef>
#include <string>

#include <yarp/os/BufferedPort.h>
#include <yarp/os/Bottle.h>
#include <yarp/os/LogStream.h>
#include <yarp/os/Network.h>
#include <yarp/os/ResourceFinder.h>
#include <yarp/os/RFModule.h>
#include <yarp/os/RpcServer.h>
#include <yarp/os/Time.h>
#include <yarp/sig/Vector.h>

class VelocityGate : public yarp::os::RFModule
{
public:
  bool configure(yarp::os::ResourceFinder& rf) override
  {
    const std::string prefix = "/" + rf.check("name", yarp::os::Value("gate")).asString();
    period_  = rf.check("period",  yarp::os::Value(0.01)).asFloat64();   // s
    timeout_ = rf.check("timeout", yarp::os::Value(0.2)).asFloat64();    // s
    limit_   = rf.check("limit",   yarp::os::Value(0.5)).asFloat64();    // velocity units
    n_       = static_cast<std::size_t>(rf.check("axes", yarp::os::Value(3)).asInt32());

    if (!(period_ > 0.0) || !(timeout_ > 0.0) || !(limit_.load() > 0.0) || n_ == 0) {
      yError() << "invalid configuration";
      return false;
    }
    if (!cmd_in_.open(prefix + "/cmd:i") || !out_.open(prefix + "/out:o") ||
        !rpc_.open(prefix + "/rpc:i")) {
      yError() << "cannot open ports (name in use, or no name server)";
      return false;
    }
    attach(rpc_);                       // RPC requests are routed to respond()
    cmd_.resize(n_, 0.0);
    last_rx_ = yarp::os::Time::now();
    return true;
  }

  double getPeriod() override { return period_; }

  bool updateModule() override
  {
    yarp::sig::Vector* in = cmd_in_.read(false);          // non-blocking
    if (in != nullptr) {
      if (in->size() == n_ && all_finite(*in)) {
        cmd_ = *in;                                       // copy: the port buffer is reused
        last_rx_ = yarp::os::Time::now();
      } else {
        ++rejected_;                                      // count instead of logging per cycle
      }
    }

    const bool fresh = (yarp::os::Time::now() - last_rx_) <= timeout_;
    const double lim = limit_.load();
    yarp::sig::Vector& out = out_.prepare();
    out.resize(n_);
    for (std::size_t i = 0; i < n_; ++i) {
      const double v = fresh ? cmd_[i] : 0.0;             // watchdog: stale input gives zero
      out[i] = std::min(std::max(v, -lim), lim);
    }
    out_.write();
    return true;                                          // false would stop the module
  }

  bool respond(const yarp::os::Bottle& command, yarp::os::Bottle& reply) override
  {
    const std::string cmd = command.get(0).asString();
    if (cmd == "set_limit" && command.size() == 2 &&
        (command.get(1).isFloat64() || command.get(1).isInt32())) {
      const double l = command.get(1).asFloat64();
      if (l > 0.0 && std::isfinite(l)) {
        limit_ = l;                                       // atomic: RPC thread vs update thread
        reply.addString("ok");
      } else {
        reply.addString("error: limit must be positive and finite");
      }
    } else if (cmd == "get_limit") {
      reply.addFloat64(limit_.load());
    } else if (cmd == "get_rejected") {
      reply.addInt32(static_cast<int>(rejected_.load()));
    } else if (cmd == "help") {
      reply.addString("commands: set_limit <value>, get_limit, get_rejected, help");
    } else {
      reply.addString("error: unknown command");
    }
    return true;                                          // the reply is valid
  }

  bool interruptModule() override
  {
    cmd_in_.interrupt();                                  // unblock any pending reads
    return true;
  }

  bool close() override
  {
    if (out_.isClosed() == false) {                       // leave the output in a safe state
      yarp::sig::Vector& z = out_.prepare();
      z.resize(n_);
      z.zero();
      out_.writeStrict();
    }
    cmd_in_.close();
    out_.close();
    rpc_.close();
    return true;
  }

private:
  static bool all_finite(const yarp::sig::Vector& v)
  {
    for (std::size_t i = 0; i < v.size(); ++i) {
      if (!std::isfinite(v[i])) {return false;}
    }
    return true;
  }

  yarp::os::BufferedPort<yarp::sig::Vector> cmd_in_, out_;
  yarp::os::RpcServer rpc_;
  yarp::sig::Vector cmd_;
  std::atomic<double> limit_{0.5};
  std::atomic<unsigned> rejected_{0};
  double period_{0.01}, timeout_{0.2}, last_rx_{0.0};
  std::size_t n_{3};
};

int main(int argc, char* argv[])
{
  yarp::os::Network yarp;
  if (!yarp::os::Network::checkNetwork(5.0)) {
    yError() << "name server not reachable";
    return 1;
  }
  yarp::os::ResourceFinder rf;
  rf.setDefaultContext("velocity_gate");                  // search path context
  rf.setDefaultConfigFile("gate.ini");                    // default configuration file
  rf.configure(argc, argv);                               // merges the command line
  VelocityGate module;
  return module.runModule(rf);
}
```

```ini
# gate.ini (found through the "velocity_gate" context in the YARP data directories)
name    gate
period  0.01
timeout 0.2
limit   0.5
axes    3
```

```bash
./velocity_gate --name gate --limit 0.4
yarp rpc /gate/rpc:i
# set_limit 0.3
# Response: ok
```

**Design notes**

- `updateModule()` runs in the module's main thread at about `getPeriod()`. It is adequate for rates up to roughly 100 Hz on a desktop OS. For tighter loops use a `PeriodicThread` (see the next section) [Inference].
- State shared between the RPC thread and the update loop must be atomic or mutex-protected, as `limit_` is here.
- Validate length, finiteness, and range at every input boundary, and drive outputs to a safe value on timeout and on shutdown.

### Threads, Timing, and Clocks

`yarp::os::PeriodicThread` runs `run()` at a fixed period with hooks for startup and shutdown, and tracks its own timing statistics.

```cpp
#include <yarp/os/PeriodicThread.h>
#include <yarp/os/Time.h>

class ControlLoop : public yarp::os::PeriodicThread
{
public:
  ControlLoop() : yarp::os::PeriodicThread(0.005) {}    // 5 ms period, 200 Hz

  bool threadInit() override
  {
    // Allocate and open everything here, not in run().
    setPriority(30);                                    // optional; effect is OS-dependent
    return true;
  }

  void run() override
  {
    const double t0 = yarp::os::Time::now();
    // ... read the latest state with read(false), compute, write the command ...
    const double used = yarp::os::Time::now() - t0;
    if (used > getPeriod()) {++overruns_;}              // count; do not log in the loop
  }

  void threadRelease() override
  {
    // Drive outputs to a safe state.
  }

private:
  unsigned overruns_{0};
};

// After start(): getEstimatedPeriod() and getEstimatedUsed() report measured mean and
// deviation; getIterations() reports the cycle count.
```

| Facility | Purpose |
| --- | --- |
| `yarp::os::Time::now()` | Current time from the active clock (system clock by default) |
| `yarp::os::Time::delay(s)` | Sleep on the active clock |
| `yarp::os::Time::useNetworkClock("/clock")` | Follow a clock published on a port, used for simulation and replay (also `YARP_CLOCK`) |
| `yarp::os::Stamp` with `setEnvelope` / `getEnvelope` | Message sequence number and timestamp |
| `yarp::os::Mutex`, `Semaphore`, `Event`, or standard `std::mutex` | Synchronization |

Rules of thumb:

- **Use one time base.** Do not mix system time and network (simulated) time. When a simulator publishes `/clock`, every module must use it, including timeouts.
- **Timestamp at the source.** Set the envelope where the data is acquired, and compute latency at the consumer.
- **Do not block the control thread.** Use `read(false)` plus a freshness check, and keep RPC and logging outside the hot path.
- **Hard real-time is not a YARP property.** Pair a `PeriodicThread` with a real-time kernel configuration (for example PREEMPT_RT), memory locking, CPU isolation, and measured jitter to get bounded behavior. Many production robots place the hard real-time loop in firmware or a dedicated controller and use YARP above it [Inference].

### Device Abstraction Layer

The `yarp::dev` library separates **what a device does** (an interface) from **how it is implemented** (a driver) and **where it lives** (a network wrapper).

| Interface | Role |
| --- | --- |
| `IEncoders` | Read joint positions, velocities, and accelerations |
| `IPositionControl`, `IVelocityControl`, `ITorqueControl`, `IPWMControl`, `ICurrentControl` | Command modes for joint control |
| `IControlMode` | Select the control mode per joint |
| `IControlLimits` | Joint limits |
| `IAnalogSensor`, `IMultipleWrapper` | Generic analog sensors and wrapper attachment |
| `IFrameGrabberImage` and related camera interfaces | Image acquisition |
| `IRGBDSensor` | Color and depth sensors |
| `ILaser2D`, `IOdometry2D`, `INavigation2D`, `IMap2D`, `ILocalization2D` | Mobile-base sensing and navigation interfaces |

**Network wrappers.** A *wrapper server* opens a device in its own process and publishes its interfaces as ports (state streams plus an RPC channel). A *wrapper client* is a device that implements the same interface by talking to those ports. Application code uses the same interface whether the device is local or remote. Wrapper device names changed over releases (for example the control-board server evolved from `controlboardwrapper2` toward names ending in `_nws_yarp`, and clients toward `_nwc_yarp`), so confirm names with `yarpdev --list` or the release notes [Unverified].

**Example**

```cpp
#include <vector>
#include <yarp/dev/IControlMode.h>
#include <yarp/dev/IEncoders.h>
#include <yarp/dev/IPositionControl.h>
#include <yarp/dev/PolyDriver.h>
#include <yarp/os/LogStream.h>
#include <yarp/os/Network.h>
#include <yarp/os/Property.h>

int main()
{
  yarp::os::Network yarp;

  yarp::os::Property opt;
  opt.put("device", "remote_controlboard");       // client device that talks to a wrapper server
  opt.put("local",  "/demo/client/arm");          // prefix for this client's ports
  opt.put("remote", "/robot/arm");                // prefix published by the wrapper server

  yarp::dev::PolyDriver drv;
  if (!drv.open(opt)) {
    yError() << "cannot open the control board client";
    return 1;
  }

  yarp::dev::IEncoders* enc = nullptr;
  yarp::dev::IPositionControl* pos = nullptr;
  yarp::dev::IControlMode* mode = nullptr;
  if (!(drv.view(enc) && drv.view(pos) && drv.view(mode))) {
    yError() << "required interfaces not available";
    return 1;
  }

  int axes = 0;
  enc->getAxes(&axes);
  std::vector<double> q(axes, 0.0);
  enc->getEncoders(q.data());                     // degrees by YARP convention

  mode->setControlMode(0, VOCAB_CM_POSITION);
  pos->positionMove(0, q[0] + 5.0);               // move joint 0 by 5 degrees
  drv.close();
  return 0;
}
```

**Starting a device from the command line**

```bash
# Serve a simulated camera on the network (device names vary by version)
yarpdev --device frameGrabber_nws_yarp --subdevice fakeFrameGrabber \
        --name /grabber --width 320 --height 240 --period 0.033

yarpview --name /view &
yarp connect /grabber /view mjpeg
```

**Robot interface.** `yarprobotinterface` reads an XML description of all devices on a robot, opens them in dependency order, attaches wrappers to drivers, and runs per-phase actions (configure, attach, startup, shutdown). It moves hardware bring-up out of application code and into a reviewable configuration. The XML schema (`<robot>`, `<devices>`, `<device>`, `<param>`, `<action phase level type>`) changes between versions, so start from an example shipped with the target release [Unverified].

**Plugins.** Devices and carriers are discovered through plugin registration. Static linking requires linking `YARP::YARP_init` so the registry initializes, and shared plugins are located through the YARP data directories.

### Typed RPC with Thrift

For stable inter-module APIs, the YARP IDL tool generates C++ (and other-language) types and service stubs from a Thrift file. The generated service class derives from `yarp::os::Wire`, handles marshalling, and maps method calls to RPC.

```thrift
// NavService.thrift
struct Waypoint {
  1: double x;          // m
  2: double y;          // m
  3: double theta;      // rad
}

service NavService {
  bool     goTo(1: Waypoint target);
  Waypoint getPose();
  void     stop();
}
```

```cpp
// Server
class NavServiceImpl : public NavService
{
public:
  bool goTo(const Waypoint& target) override
  {
    if (!std::isfinite(target.x) || !std::isfinite(target.y) || !std::isfinite(target.theta)) {
      return false;                                  // reject invalid goals at the boundary
    }
    // ... queue the goal ...
    return true;
  }
  Waypoint getPose() override { Waypoint w; /* fill from state */ return w; }
  void stop() override { /* command zero velocity */ }
};

// main():
yarp::os::RpcServer port;
port.open("/nav/rpc:i");
NavServiceImpl impl;
impl.yarp().attachAsServer(port);                    // routes incoming requests to impl

// Client
yarp::os::RpcClient client;
client.open("/nav/client");
yarp::os::Network::connect("/nav/client", "/nav/rpc:i");
NavService nav;
nav.yarp().attachAsClient(client);
Waypoint wp; wp.x = 1.0; wp.y = 2.0; wp.theta = 0.0;
bool accepted = nav.goTo(wp);                        // blocking RPC
```

```cmake
cmake_minimum_required(VERSION 3.16)
project(nav_demo LANGUAGES CXX)

find_package(YARP 3 COMPONENTS os sig dev REQUIRED)

# The macro signature differs between releases; check the installed YARP CMake documentation.
yarp_idl_to_dir(INPUT_FILES ${CMAKE_CURRENT_SOURCE_DIR}/NavService.thrift
                OUTPUT_DIR ${CMAKE_CURRENT_BINARY_DIR}/idl
                SOURCES_VAR IDL_SRCS HEADERS_VAR IDL_HDRS INCLUDE_DIRS_VAR IDL_INCLUDE_DIRS)

add_executable(nav_server src/nav_server.cpp ${IDL_SRCS} ${IDL_HDRS})
target_include_directories(nav_server PRIVATE ${IDL_INCLUDE_DIRS})
target_link_libraries(nav_server PRIVATE YARP::YARP_os YARP::YARP_init YARP::YARP_sig)
```

Evolve a Thrift interface by **adding optional fields with new IDs**. Never reuse or retype an existing field ID. Keep the `.thrift` file in a small package that both server and client projects depend on.

### Applications and Deployment

#### Application Description

`yarpmanager` (GUI) and its command-line variant read an XML application that lists modules, resources, and connections. A module's `<name>` is the executable name, `<node>` is the machine that runs it through a `yarp run` daemon, and `<dependencies>` (not shown) can wait for ports before launching.

```xml
<application>
  <name>GateDemo</name>
  <description>Velocity gate between a planner and a driver</description>
  <authors><author email="dev@example.com">Dev Team</author></authors>

  <module>
    <name>velocity_gate</name>
    <parameters>--name gate --limit 0.4</parameters>
    <node>localhost</node>
    <tag>gate</tag>
  </module>

  <connection>
    <from>/planner/vel:o</from>
    <to>/gate/cmd:i</to>
    <protocol>fast_tcp</protocol>
  </connection>
  <connection>
    <from>/gate/out:o</from>
    <to>/driver/vel:i</to>
    <protocol>fast_tcp</protocol>
  </connection>
</application>
```

The element set and attributes follow the manager version in use [Unverified].

#### Remote Process Launch

```bash
# On each compute node
yarp run --server /node_robot

# From any machine on the namespace
yarp run --on /node_robot --as gate --cmd "velocity_gate --name gate"
```

#### Deployment Practices

- Start order: name server, device wrappers (through the robot interface), core modules, then optional tools and GUIs.
- Keep **launch** (what runs, where) separate from **wiring** (which ports connect, with which carrier), so the same modules can be rewired without recompiling.
- In containers, either share the host network or publish a fixed port range, and give every container the same `yarp conf` target, because the registered address must be reachable from the peer.
- Use a **port prefix parameter** for every module to run several robots or simulations in one namespace.
- Version configuration files with the code, and install them under named contexts so a robot's configuration is selected by name.

### Language Bindings

Bindings mirror the C++ API closely. Memory and lifetime rules still apply: keep the `Network` object initialized for as long as ports exist.

**Example**

```python
import yarp

yarp.Network.init()
if not yarp.Network.checkNetwork():
    raise SystemExit("name server not reachable")

port = yarp.BufferedPortBottle()
port.open("/py/sender/data:o")

for i in range(10):
    b = port.prepare()
    b.clear()
    b.addInt32(i)
    b.addString("hello")
    port.write()
    yarp.Time.delay(0.1)

port.close()
yarp.Network.fini()
```

Binding class names and static-method forms (`Network.init()`, `BufferedPortBottle`) differ slightly between releases and languages [Unverified]. Python is convenient for supervision, scripting, and prototyping. Keep fast loops in C++.

### Quantitative Foundations

#### Bandwidth

For message size $s$ bytes at rate $f$ Hz:

$$B = 8\,f\,s \quad \text{(bits per second)}$$

A raw 640×480 RGB image has $s = 640 \times 480 \times 3 = 921\,600$ bytes. At 30 Hz:

$$B = 8 \times 30 \times 921\,600 \approx 221.2\ \text{Mbit/s}$$

Compression (MJPEG or H.264) typically reduces this by one to two orders of magnitude, depending on content and quality settings [Inference].

#### Fan-Out Cost

With unicast carriers, the sender transmits one copy per connection. With $N$ receivers:

$$B_{tx,\text{unicast}} = N\,B, \qquad B_{tx,\text{mcast}} = B$$

Four unicast consumers of the raw stream above need about $885\ \text{Mbit/s}$ on the sender's link, which nearly saturates gigabit Ethernet. This is the case for `mcast`, for compressing once and fanning out the compressed stream, or for local-only `shmem` consumers.

#### Slow Consumers

Let the producer rate be $f_p$ and the effective consumer rate $f_c$, with $f_p > f_c$.

Non-strict (latest-wins) delivery drops a fraction:

$$p_{\text{drop}} = 1 - \frac{f_c}{f_p}$$

Strict (lossless) delivery accumulates a backlog $Q(t)$ that costs memory $s\,Q(t)$:

$$Q(t) = (f_p - f_c)\,t$$

The backlog is unbounded, so strict mode is safe only when the consumer's long-run rate is at least the producer's rate, or when a bounded buffer or load shedding is applied.

#### Latency and Data Age

From a physical event to its use by a consumer polling the latest value:

$$L_{\text{event}\to\text{use}} \le T_p + L_{ser} + L_{net} + L_{deser} + T_c$$

where $T_p$ is the producer's sampling period, $T_c$ is the consumer's polling period, and the middle terms are serialization, network, and deserialization delays. The $T_c$ term (sampling delay) disappears if the consumer is event-driven via a callback.

#### Cross-Host Latency Measurement

If a message is stamped at time $t_s$ on the sender's clock and received at $t_r$ on the receiver's clock, the one-way latency is only meaningful after correcting for the clock offset $\theta$ (receiver minus sender):

$$L = (t_r - t_s) - \theta$$

An NTP-style estimate uses a request sent at $t_0$, received at $t_1$, answered at $t_2$, and the reply received at $t_3$:

$$\theta = \frac{(t_1 - t_0) + (t_2 - t_3)}{2}, \qquad \delta = (t_3 - t_0) - (t_2 - t_1)$$

where $\delta$ is the round-trip delay. In practice, synchronize hosts with `chrony` or PTP (IEEE 1588) before trusting cross-host timestamps.

#### Jitter and Tails

For a periodic activity with ideal release times $kT$:

$$J = \max_k \left| (t_k - t_0) - kT \right|$$

Report the maximum and high percentiles (such as p99.9) in addition to the mean, because control failures are driven by the tail.

### Reliability and Real-Time Considerations

| Pattern | Purpose | Implementation Hint |
| --- | --- | --- |
| **Input watchdog** | Fail safe when commands stop | Track last-receive time on the monotonic or active clock and output zero on timeout |
| **Latest-wins streams** | Avoid stale backlog on state and setpoints | Non-strict write, `read(false)`, no strict reader |
| **Lossless events** | Preserve discrete commands | RPC, strict ports, or a bounded queue with an acknowledgement |
| **Input validation** | Block NaN, wrong sizes, out-of-range values | Check `size()`, `std::isfinite`, and range at every port |
| **Safe shutdown** | Leave actuators stationary | Write zero in `close()` or `threadRelease()` |
| **Bounded resources** | Avoid memory growth | Avoid strict readers on fast streams without bounded handling |
| **Heartbeat and discovery** | Detect missing peers | `yarp::os::Network::exists()` loops with timeouts, and `getOutputCount()` / `getInputCount()` checks |
| **Supervision** | Restart failed modules | `yarprun`, `systemd`, or an orchestrator, with restart limits |
| **Name-server resilience** | Avoid a single point of failure for new connections | Pre-establish connections, run the server on a stable host, and monitor it |

**Quality-of-service hooks.** YARP exposes thread priority and network packet priority (DSCP) settings through its QoS styles on connections [Unverified: API and effect vary by version and OS]. These influence scheduling but do not replace a real-time OS configuration.

**Real-time checklist for a control module**

1. Allocate and open everything in the init phase.
2. Use `read(false)` and fixed-size types in the loop.
3. Keep logging, RPC, and file I/O out of the loop.
4. Measure period and execution time (`getEstimatedPeriod`, `getEstimatedUsed`) on the target machine.
5. Run under representative load and record worst-case values.

### Security

The standard carriers do not authenticate peers or encrypt data [Unverified for the newest releases]. Any host that can reach the name server can register ports, list them, and typically connect or disconnect them. Any host that can reach a port can send it data or RPC commands.

| Risk | Mitigation |
| --- | --- |
| Unauthorized control commands | Isolate the robot network (VLAN, firewall), and accept command ports only from known hosts |
| Eavesdropping on camera and state data | Tunnel traffic over a VPN or SSH, or segment the network physically |
| Name-server tampering | Run the server on a trusted host and restrict who can reach it |
| Malformed input | Validate sizes, types, and ranges at each port, and treat Bottle contents as untrusted |
| Safety bypass | Keep emergency stops and safety interlocks on independent, safety-rated hardware, never on a middleware path |
| Port monitor and plugin code | Treat Lua scripts and shared-library plugins as code that runs inside the connection thread, and control who can install them |

### Interoperability

**ROS 1.** YARP has ROS interoperability through the `tcpros` carrier and the `yarp::os::Node` API with `Publisher<T>` and `Subscriber<T>` helpers, plus tools that generate YARP types from ROS message definitions. The ROS side sees a normal node, and the YARP side sees ports [Unverified: scope and maintenance state depend on the YARP version].

**ROS 2.** Support exists in some devices and in separate integration projects. Verify the specific package, ROS 2 distribution, and maintenance state before relying on it [Unverified].

**Other integration points**

- **OpenCV**: `yarp::cv` converts images to and from `cv::Mat` without copying where layouts allow.
- **Simulation**: Gazebo plugins from the robotology community expose simulated devices as YARP devices and publish a network clock.
- **MATLAB and Simulink**: bindings and toolboxes allow controller prototyping against live ports.
- **Recording and replay**: `yarpdatadumper` writes port data with timestamps to disk, and `yarpdataplayer` replays it through ports.

**Comparison with related frameworks**

| Aspect | YARP | ROS 2 | Orocos RTT |
| --- | --- | --- | --- |
| Core unit | Process with named ports (module) | Node | `TaskContext` component |
| Connection creation | Explicit, by an external agent or by code | Automatic by topic name and QoS match | Explicit, by the deployer |
| Per-connection transport | Yes (carrier string) | Per-endpoint QoS and RMW | Connection policy and transport plugins |
| Discovery | Central name server | Distributed (DDS or router-based) | Deployment-time wiring |
| Type safety | Weak by default, optional IDL | Strong, generated messages | Typekits |
| Real-time focus | Soft, application-level | Soft, with real-time-safe patterns possible | Hard, by design |
| Device abstraction | Built-in (`PolyDriver` and interfaces) | `ros2_control` hardware interfaces and drivers | Component-level |
| Typical domain | Humanoid and research robots | General robotics ecosystem | Hard real-time controllers |

**Selection guidance.** Choose YARP when an existing robot stack (for example iCub-derived software) uses it, when per-connection carrier control and the device-wrapper pattern fit the system, or when a centralized name server and externally managed wiring match how the system is operated. Choose ROS 2 for ecosystem breadth and tooling, and Orocos RTT for hard real-time component loops [Inference].

### Testing and Diagnostics

| Level | Technique |
| --- | --- |
| **Pure logic** | Keep algorithms in classes with no YARP dependency and unit test them directly |
| **Module** | Use `yarp::os::Network::setLocalMode(true)` so tests run without an external name server, then open ports, write inputs, and assert on outputs with bounded waits |
| **Integration** | Start `yarpserver` in the test environment (container or CI job), launch real modules, and wait on `yarp::os::Network::exists()` with timeouts |
| **RPC and IDL** | Test each command, including invalid arguments, using generated clients |
| **Replay** | Record real data with `yarpdatadumper`, then replay it through `yarpdataplayer` with the network clock for deterministic regression |
| **Fault injection** | Kill a module, drop a connection, send NaN or wrong-sized vectors, stop the name server, and verify watchdog and safe-state behavior |
| **Timing** | Run under load on the target and assert on maximum period and execution time |

**Runtime diagnostics**

- `yarplogger` collects log messages forwarded from modules (enable forwarding with `YARP_FORWARD_LOG_ENABLE`).
- Use the `yInfo()`, `yWarning()`, `yError()`, and component-based `yCInfo()` log macros, and avoid per-cycle logging in loops.
- `yarpscope` plots numeric streams, and `yarpview` shows images.
- Count rejected inputs, overruns, and timeouts as module state exposed through RPC.

### Design Guidelines

1. **One responsibility per module.** Separate device access, filtering or control, and coordination into different processes where fault isolation matters.
2. **Name everything through parameters.** Accept a `--name` prefix, derive all port names from it, and document each port's type, rate, and unit.
3. **Separate streams from commands.** Use latest-wins ports for continuous data and RPC for discrete, acknowledged requests.
4. **Choose carriers deliberately.** Use `fast_tcp` or `shmem` for control-rate data, `mjpeg` for images to viewers, `mcast` for LAN fan-out, and `tcp` for everything that needs reliability by default.
5. **Wrap hardware behind device interfaces.** Application code should depend on `yarp::dev` interfaces, so simulated, local, and remote implementations are interchangeable.
6. **Define stable contracts.** Use Thrift IDL for module APIs, and add fields rather than change them.
7. **Fail safe.** Every command consumer needs a watchdog and a defined safe output for timeout, shutdown, and invalid input.
8. **Keep supervisory logic out of fast loops.** Coordination, GUIs, and scripts belong in lower-rate modules.
9. **Treat the name server as infrastructure.** Monitor it, document its address, and avoid depending on dynamic discovery for safety-critical wiring.
10. **Document units and frames.** State degrees versus radians and the frame convention for every numeric port.

### Common Pitfalls

1. **Destroying or never creating the `Network` object.** Ports need an initialized library for their whole lifetime.
2. **Port name collisions.** `open()` fails when a stale or duplicate registration exists. Check the return value, and use `yarp clean` for dead entries.
3. **Blocking `read()` during shutdown.** Call `interrupt()` before `close()`.
4. **Keeping pointers from `prepare()` or `read()`.** Buffers are reused. Copy what must persist.
5. **Using `Bottle` for high-rate arrays.** Prefer `yarp::sig::Vector` or a generated type.
6. **Unchecked `Value` conversions.** Test the type, and check `size()` before `get(i)`.
7. **Strict mode on fast streams.** Backlog and latency grow without bound when the consumer is slower than the producer.
8. **Treating `write()` as delivery.** Non-strict `write()` hands data off but does not guarantee receipt.
9. **Mixed clocks.** Combining system time and a network clock breaks timeouts and latency measurements.
10. **UDP on lossy or filtered networks.** Large messages, firewalls, and NAT cause silent loss.
11. **Wrong name-server target.** Clients and servers disagree on `yarp conf`, giving "name server not reachable" or two separate namespaces.
12. **Degrees versus radians.** Joint interfaces conventionally use degrees. Convert at the boundary to radian-based systems.
13. **RPC from a fast loop.** A blocking RPC call to a slow peer stalls the loop.
14. **Shared state without synchronization** between callback, RPC, and update threads.
15. **Unversioned device names and macros.** Wrapper device names, CMake macros, and XML schemas drift between releases. Pin versions and test upgrades.

### Design Checklist

- [ ] Every port has a documented name, type, rate, unit, and direction suffix
- [ ] All port names derive from a configurable prefix
- [ ] Carrier choice is recorded per connection and justified by loss, latency, and fan-out needs
- [ ] Control-rate streams use latest-wins semantics, and strict mode is used only with bounded consumers
- [ ] Each input path validates size, finiteness, and range
- [ ] Watchdogs bound the age of every command the module acts on
- [ ] Shutdown and error paths write a safe output
- [ ] Hardware is accessed through device interfaces, with wrappers separating driver from network
- [ ] Module APIs use versioned IDL, with fields only added
- [ ] Launch, wiring, and configuration files are version-controlled
- [ ] Clock source is consistent (system or network), and hosts are time-synchronized
- [ ] Network access to the name server and ports is restricted, and safety functions are independent of YARP
- [ ] Tests run in local mode, in integration with a real name server, and with fault injection
- [ ] Period, jitter, and execution time are measured on the target hardware

**Conclusion**

YARP organizes a robot system as a set of processes connected by named ports, with the name server handling only discovery and with data flowing peer to peer. Its distinguishing choices are explicit, externally managed connections, a carrier selected per connection, a device layer that makes local and networked hardware interchangeable, and a module pattern (`RFModule` with a `ResourceFinder`) that standardizes configuration and lifecycle. Reliable systems built on it combine disciplined port design (latest-wins streams, RPC for discrete requests, validated inputs, watchdogs), deliberate carrier selection, stable IDL-defined interfaces, and a deployment model that keeps launch, wiring, and configuration under version control. Because YARP provides soft real-time behavior and no built-in security, bounded latency and protection must come from the operating system, the network, and independent safety hardware around it.

**Next Steps**

- Build the `velocity_gate` module, connect a test publisher, and verify clamping, rejection counters, and watchdog zeroing
- Measure image-stream latency and bandwidth across `tcp`, `fast_tcp`, `udp`, `mcast`, and `mjpeg` carriers on the target network
- Write a Thrift interface for a navigation or manipulation module, then generate and test a client in C++ and Python
- Author a `yarpmanager` application and a robot interface XML for a simulated robot, and bring it up from a clean machine
- Implement a Lua port monitor that rate-limits or filters a connection, and measure its overhead
- Prototype a bridge between a YARP stream and a ROS or ROS 2 topic, keeping the control loop outside the bridge
- Record and replay a session with `yarpdatadumper` and `yarpdataplayer` under a network clock for regression testing

**Related Topics**

- Orocos RTT and lock-free port design for hard real-time loops
- ROS 2 middleware, QoS, and `ros2_control` hardware interfaces
- Device driver abstraction and wrapper patterns for robot hardware
- Thrift and other IDL-based interface evolution strategies
- Real-time Linux: PREEMPT_RT, CPU isolation, and latency measurement
- Time synchronization with `chrony` and PTP for distributed robots
- Network design for robots: VLANs, multicast, and quality-of-service marking
- Whole-body and humanoid control stacks built on YARP
- Safety architectures: watchdogs, safe states, and independent safety hardware