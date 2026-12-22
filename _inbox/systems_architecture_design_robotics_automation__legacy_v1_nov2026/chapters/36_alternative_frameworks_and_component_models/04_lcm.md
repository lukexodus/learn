## LCM

### Overview

**LCM (Lightweight Communications and Marshalling)** is a library set for inter-process message passing and data serialization in real-time robotic systems where low latency and high bandwidth matter. It provides:

- A **publish/subscribe** model over named string channels.
- A **type definition language** (`.lcm` files) with a code generator (`lcm-gen`) that emits serialization code.
- **Tooling** for logging, replay, and live inspection.

The default transport is **UDP multicast**. There is no broker, central hub, or daemon. Peers communicate directly.

The project's published feature list includes low-latency inter-process communication, UDP multicast broadcast, type-safe marshalling, logging and playback, no central hub or daemons, and few dependencies. The maintainers say the project is active again, prioritizing stability and maintenance patches, and will consider new features only if backward compatibility is preserved. [bazel](https://registry-preview.bazel.build/modules/lcm/1.5.2)[bazel](https://registry-preview.bazel.build/modules/lcm/1.5.2)

**Key Points**

- LCM is a **communication and serialization layer**, not a full component framework. It has no lifecycle management, parameter server, RPC/service abstraction, or QoS profiles.
- Components are ordinary OS processes that coordinate by agreeing on **channel names** and **message types**.
- The transport is **best-effort**. Message loss under congestion is possible and must be handled by the system design.
- Marshalling is **schema-hash checked**. A changed struct layout yields a different fingerprint, and receivers reject mismatched messages.
- It suits tightly coupled robots, simulators, and research platforms, especially when everything runs on one host or one wired subnet.

### Origin and Design Philosophy

LCM was created at MIT for the 2007 DARPA Urban Challenge vehicle. It was later used on other MIT robotics efforts and described in an IROS 2010 paper. The design goals were:

| Goal | Realization |
| --- | --- |
| Low latency | Kernel UDP, no broker hop, no intermediate copies beyond encode/decode |
| Simplicity | Small API (`publish`, `subscribe`, `handle`), few dependencies |
| Language neutrality | One schema compiled to many languages |
| Debuggability | Anyone on the multicast group can observe all traffic (`lcm-spy`, `lcm-logger`) |
| Replayability | Simple append-only log format with timestamps |

Many robotics stacks use LCM, including Drake (Toyota Research Institute) for parts of its messaging and visualization, and MIT's legged-robot software. Specifics vary by project and version.

### Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>LCM Brokerless Pub/Sub Topology (svg_diagram)</title>
<rect width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">LCM Brokerless Pub/Sub Topology (svg_diagram)</text>
<rect x="40" y="50" width="180" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="130" y="74" text-anchor="middle" fill="#111111" font-weight="bold">Lidar Driver</text>
<text x="130" y="94" text-anchor="middle" fill="#111111">publishes SCAN</text>
<rect x="290" y="50" width="180" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="380" y="74" text-anchor="middle" fill="#111111" font-weight="bold">State Estimator</text>
<text x="380" y="94" text-anchor="middle" fill="#111111">publishes POSE</text>
<rect x="540" y="50" width="180" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="630" y="74" text-anchor="middle" fill="#111111" font-weight="bold">Planner</text>
<text x="630" y="94" text-anchor="middle" fill="#111111">publishes PLAN</text>
<line x1="130" y1="106" x2="130" y2="163" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="380" y1="106" x2="380" y2="163" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="630" y1="106" x2="630" y2="163" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<rect x="40" y="165" width="680" height="50" rx="6" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="380" y="187" text-anchor="middle" fill="#111111" font-weight="bold">UDP Multicast Group 239.255.76.67:7667 (default udpm provider)</text>
<text x="380" y="206" text-anchor="middle" fill="#111111">Datagrams tagged with channel name; no broker, no daemon</text>
<line x1="130" y1="215" x2="130" y2="268" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="380" y1="215" x2="380" y2="268" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="630" y1="215" x2="630" y2="268" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<rect x="40" y="270" width="180" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="130" y="294" text-anchor="middle" fill="#111111" font-weight="bold">Controller</text>
<text x="130" y="314" text-anchor="middle" fill="#111111">subscribes POSE, PLAN</text>
<rect x="290" y="270" width="180" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="380" y="294" text-anchor="middle" fill="#111111" font-weight="bold">lcm-logger</text>
<text x="380" y="314" text-anchor="middle" fill="#111111">subscribes .* (all)</text>
<rect x="540" y="270" width="180" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="630" y="294" text-anchor="middle" fill="#111111" font-weight="bold">lcm-spy / Operator UI</text>
<text x="630" y="314" text-anchor="middle" fill="#111111">subscribes .* (all)</text>
<text x="380" y="360" text-anchor="middle" fill="#111111" font-style="italic">Every peer joins the group directly; subscription filtering happens at the receiver.</text>
</svg>

The sequence below shows how one message travels from publisher to subscribers.

```mermaid
sequenceDiagram
    participant P as Publisher process
    participant N as Network or loopback
    participant A as Subscriber A
    participant B as Subscriber B
    P->>P: msg.encode() produces hash plus payload
    P->>N: UDP datagram to multicast group
    N-->>A: datagram delivered
    N-->>B: datagram delivered
    A->>A: receive thread reassembles and matches channel regex
    A->>A: message enqueued on subscription queue
    A->>A: application calls handle and callback runs
    B->>B: channel does not match so datagram is dropped
```

### Core Concepts

| Concept | Description |
| --- | --- |
| **Channel** | A string name attached to every message. It is the only routing key. Subscribers choose channels with a regular expression, and exact names are the common case. |
| **Message / Type** | A struct defined in a `.lcm` file. It is encoded to bytes by generated code. |
| **Fingerprint (hash)** | A 64-bit value derived from the type structure and prefixed to every encoded message for type checking. |
| **Provider** | The transport plugin selected by the URL scheme (`udpm://`, `file://`, `memq://`, and others). |
| **Subscription** | A (channel regex, handler) pair with a bounded receive queue. |
| **Handle loop** | The application-driven dispatch call (`handle()` or `handle_timeout()`) that invokes callbacks. |

Because channels are not bound to types, the system does not stop two publishers from sending different types on the same channel. Receivers detect the mismatch through the fingerprint and fail to decode. Treat the channel-to-type mapping as a design contract.

### Installation

The project lists official support for Ubuntu 22.04 and 24.04, Fedora 42, macOS 14 and 15, and Windows 2019 and 2022. Supported languages are C, C++, Java, Lua, MATLAB, and Python 3.7+. Bindings outside that list are community-contributed or unmaintained, so evaluate any specific one before depending on it. [bazel](https://registry-preview.bazel.build/modules/lcm/1.5.2)

Release 1.5.2 is listed in vcpkg. The Go module page dates 1.5.2 to October 23, 2025. Ubuntu noble ships the `liblcm-bin` and `liblcm-doc` packages at version 1.5.0 (alongside older 1.3.1 builds). Distribution packages therefore lag upstream. Verify the version you actually get. [vcpkg.io +2](https://vcpkg.io/en/package/lcm.html)

**Example**

```bash
# Option A: Ubuntu packages (version may lag upstream)
sudo apt install liblcm-dev liblcm-bin python3-lcm

# Option B: Python bindings from PyPI (check the resulting version)
pip install lcm

# Option C: build from source
git clone https://github.com/lcm-proj/lcm.git
cd lcm && mkdir build && cd build
cmake .. && make -j"$(nproc)"
sudo make install && sudo ldconfig

# Verify the toolchain
lcm-gen --version
```

For Bazel, `bazel_dep(name = "lcm", version = "1.5.2")` is published in the Bazel registry. vcpkg offers a `lcm` port.

### Type Definition Language and `lcm-gen`

#### Primitive types

| LCM type | Encoded size | Notes |
| --- | --- | --- |
| `int8_t`, `int16_t`, `int32_t`, `int64_t` | 1, 2, 4, 8 bytes | Signed, big-endian |
| `byte` | 1 byte | Opaque octet |
| `float`, `double` | 4, 8 bytes | IEEE 754, big-endian |
| `boolean` | 1 byte |  |
| `string` | 4-byte length + characters + NUL | The length includes the NUL terminator |

All multi-byte values use **network byte order (big-endian)**. Struct members are packed in declaration order with **no padding**.

#### Arrays, constants, nesting



```
package exlcm;

struct header_t
{
    int64_t utime;        // microseconds since epoch (community convention)
    string  frame_id;
}

struct example_t
{
    header_t header;               // nested type (same package)
    double   position[3];          // fixed-size array
    double   covariance[3][3];     // multi-dimensional fixed array
    int32_t  num_ranges;
    int16_t  ranges[num_ranges];   // variable-length: sized by an earlier integer field
    string   name;
    boolean  enabled;

    const int8_t MODE_IDLE = 0;
    const int8_t MODE_RUN  = 1;
}
```

A variable-length array must reference an integer field declared earlier in the same struct. The generated code encodes that count field alongside the data.

#### Generating code

```bash
lcm-gen -c example_t.lcm      # C   -> exlcm_example_t.c / .h
lcm-gen -x example_t.lcm      # C++ -> exlcm/example_t.hpp
lcm-gen -p example_t.lcm      # Python package -> exlcm/
lcm-gen -j example_t.lcm      # Java -> exlcm/example_t.java
lcm-gen --help                # additional languages and path options
```

Output directory and namespace options differ by language and version, so consult `lcm-gen --help` for your build.

#### Fingerprint (schema hash)

The first 8 bytes of every encoded message are a big-endian 64-bit **fingerprint**. `lcm-gen` computes it from the struct's member names, member types, array dimensions, and the hashes of nested types, recursively. On decode, the generated code compares the received fingerprint with its own. A mismatch causes a decode error (Python raises an exception; C and C++ return a negative status).

Consequences:

- Any structural change to a type (adding, removing, reordering, or renaming fields, or changing array sizes) produces an **incompatible** type.
- There is **no built-in schema evolution**, so versioning is a design responsibility (see the versioning guidance later).

#### Worked wire example



```
package demo;
struct point_t { int16_t id; float x; }
```

For `id = 7`, `x = 3.1415927`, the encoded payload is 14 bytes:



```
[ 8-byte fingerprint ][ 00 07 ][ 40 49 0f db ]
```

Published on channel `POSE` with datagram sequence number 42, the UDP payload is 27 bytes:



```
4c 43 30 32 | 00 00 00 2a | 50 4f 53 45 00 | <8-byte hash> | 00 07 | 40 49 0f db
 magic LC02   seq = 42      "POSE" + NUL      fingerprint     id      x
```

### Programming Model

#### Python

**Example**

```python
# publisher.py
import time
import lcm
from exlcm import example_t

lc = lcm.LCM()                      # default provider: udpm
msg = example_t()
msg.header.utime = int(time.time() * 1e6)
msg.header.frame_id = "base"
msg.position = [1.0, 2.0, 3.0]
msg.covariance = [[0.0] * 3 for _ in range(3)]
msg.num_ranges = 3
msg.ranges = [100, 200, 300]
msg.name = "demo"
msg.enabled = True

lc.publish("EXAMPLE", msg.encode())
```

```python
# subscriber.py
import lcm
from exlcm import example_t

def on_example(channel, data):
    msg = example_t.decode(data)     # raises on fingerprint mismatch
    print(f"{channel}: {msg.name} ranges={list(msg.ranges)}")

lc = lcm.LCM()
sub = lc.subscribe("EXAMPLE", on_example)
sub.set_queue_capacity(100)          # default capacity is 30 messages
try:
    while True:
        lc.handle()
except KeyboardInterrupt:
    pass
```

**Output**



```
EXAMPLE: demo ranges=[100, 200, 300]
```

#### C++

**Example**

```cpp
#include <lcm/lcm-cpp.hpp>
#include <iostream>
#include "exlcm/example_t.hpp"

class Handler {
 public:
  void onExample(const lcm::ReceiveBuffer* rbuf,
                 const std::string& channel,
                 const exlcm::example_t* msg) {
    std::cout << channel << ": " << msg->name << "\n";
  }
};

int main() {
  lcm::LCM lcm;                       // default provider
  if (!lcm.good()) return 1;

  Handler h;
  auto* sub = lcm.subscribe("EXAMPLE", &Handler::onExample, &h);
  sub->setQueueCapacity(100);

  while (lcm.handleTimeout(100) >= 0) {
    // do periodic work between dispatches
  }
  return 0;
}
```

Publishing is `lcm.publish("EXAMPLE", &msg);`. The C++ API decodes before invoking the handler, so the handler receives a typed pointer.

#### C

**Example**

```c
#include <inttypes.h>
#include <stdio.h>
#include <lcm/lcm.h>
#include "exlcm_example_t.h"

static void on_example(const lcm_recv_buf_t *rbuf, const char *channel,
                       const exlcm_example_t *msg, void *user) {
    printf("%s: %s ts=%" PRId64 "\n", channel, msg->name, msg->header.utime);
}

int main(void) {
    lcm_t *lcm = lcm_create(NULL);          // NULL selects the default URL
    if (!lcm) return 1;
    exlcm_example_t_subscribe(lcm, "EXAMPLE", &on_example, NULL);
    while (1) lcm_handle(lcm);
    lcm_destroy(lcm);
    return 0;
}
```

#### Java

Generated Java classes implement `LCMEncodable`. Subscribers implement `LCMSubscriber.messageReceived(LCM lcm, String channel, LCMDataInputStream ins)`. Java also underpins `lcm-spy`, which loads your generated classes from the classpath.

#### Build integration (CMake)

LCM ships CMake support, with helpers named `lcm_wrap_types` and `lcm_add_library`. Exact helper signatures are version-dependent, so check the documentation for your installed version.

```cmake
cmake_minimum_required(VERSION 3.10)
project(lcm_demo CXX)

find_package(lcm REQUIRED)
include(${LCM_USE_FILE})

lcm_wrap_types(CPP_HEADERS cpp_headers example_t.lcm)
lcm_add_library(exlcm_types CPP ${cpp_headers})
target_include_directories(exlcm_types INTERFACE ${CMAKE_CURRENT_BINARY_DIR})

add_executable(listener listener.cpp)
target_link_libraries(listener lcm exlcm_types)
```

### Providers and URLs

The LCM constructor accepts a provider URL. When none is given, LCM uses the `LCM_DEFAULT_URL` environment variable if set, or the built-in default `udpm://239.255.76.67:7667?ttl=0`.

| Provider | URL example | Purpose |
| --- | --- | --- |
| `udpm` | `udpm://239.255.76.67:7667?ttl=1` | UDP multicast (primary transport) |
| `file` | `file:///data/run1.log?speed=1.0` | Read or write a log file as if it were a live network |
| `memq` | `memq://` | In-process message queue, useful for unit tests |
| `tcpq` / `mpudpm` |  | Additional providers present in some builds [Unverified: availability and options vary by version, so check the source of your release] |

Common `udpm` URL parameters:

| Parameter | Meaning |
| --- | --- |
| `ttl` | Multicast time-to-live. `0` stays on the local host, `1` stays on the local subnet, and larger values require multicast routing. |
| `recv_buf_size` | Requested socket receive buffer size in bytes (the OS may clamp it) |
| `transmit_only` | Publish without receiving |

**Example**

```bash
# Isolate each simulated robot or CI job on its own group and port
export LCM_DEFAULT_URL="udpm://239.255.76.70:7670?ttl=0"
```

```python
import lcm
lc_sim  = lcm.LCM("udpm://239.255.76.68:7668?ttl=0")
lc_test = lcm.LCM("memq://")        # in-process, no network
```

### Transport: The UDPM Wire Protocol

LCM's multicast transport uses two datagram layouts, identified by a 4-byte magic number.

| Layout | Magic | Header | Content |
| --- | --- | --- | --- |
| **Short message** | `0x4c433032` ("LC02") | magic (4) + sequence number (4) | channel name + NUL + payload, in one datagram |
| **Fragmented message** | `0x4c433033` ("LC03") | magic (4), sequence (4), message size (4), fragment offset (4), fragment number (2), fragment count (2) | The channel name appears only in fragment 0. All fragments carry payload bytes. |

A message whose channel name and payload fit in about 64 KB (the practical UDP datagram limit, 65,507 bytes minus an 8-byte header) is sent as a short message. Larger messages are split into fragments, each sent as a separate UDP datagram. Receivers reassemble using the sequence number and fragment offsets. Constants may differ across versions.

Reassembly is all-or-nothing. If any fragment is lost, the whole message is discarded (after a timeout or buffer eviction). Receivers also keep per-sender reassembly state, so many large concurrent messages increase memory use.

### Threading, Queues, and Event Loop Integration

- **Dispatch is application-driven.** Callbacks run on the thread that calls `handle()` or `handle_timeout()`. Internally the transport may use a background receive thread that feeds subscription queues.
- **Each subscription has a bounded queue** (30 messages by default). When it fills, messages are dropped. Raise the capacity for bursty channels, and keep handlers fast to avoid overflow.
- **Subscriptions are filtered by regex at the receiver.** A subscriber on `.*` receives every message on the group.
- **Thread-safety guarantees** for concurrent `publish` and `handle` calls on one LCM instance vary by binding and version [Unverified]. A safe default is one thread running the handle loop, with a lock around shared state.

**Example** (integrating with `select` in Python)

```python
import select, lcm

lc = lcm.LCM()
lc.subscribe("POSE", lambda ch, d: print(len(d)))
fd = lc.fileno()

while True:
    ready, _, _ = select.select([fd], [], [], 0.01)
    if ready:
        lc.handle()
    # run periodic control or UI work here
```

**Example** (latest-value cache between a handler thread and a control loop)

```cpp
#include <lcm/lcm-cpp.hpp>
#include <atomic>
#include <mutex>
#include <thread>
#include "exlcm/example_t.hpp"

class LatestState {
 public:
  void onMsg(const lcm::ReceiveBuffer*, const std::string&, const exlcm::example_t* m) {
    std::lock_guard<std::mutex> lk(mu_);
    latest_ = *m;
    valid_ = true;
  }
  bool get(exlcm::example_t& out) {
    std::lock_guard<std::mutex> lk(mu_);
    if (!valid_) return false;
    out = latest_;
    return true;
  }
 private:
  std::mutex mu_;
  exlcm::example_t latest_;
  bool valid_ = false;
};

int main() {
  lcm::LCM lcm;
  LatestState state;
  lcm.subscribe("EXAMPLE", &LatestState::onMsg, &state);

  std::atomic<bool> run{true};
  std::thread rx([&] { while (run) lcm.handleTimeout(50); });

  // 500 Hz control loop reads the freshest sample without blocking on I/O
  exlcm::example_t s;
  for (int i = 0; i < 5000; ++i) {
    if (state.get(s)) { /* compute and publish command */ }
    std::this_thread::sleep_for(std::chrono::milliseconds(2));
  }
  run = false;
  rx.join();
}
```

### Tooling

| Tool | Function |
| --- | --- |
| `lcm-gen` | Compile `.lcm` types into C, C++, Java, Python, and other languages |
| `lcm-spy` | Java GUI. Lists channels, types, message rate, jitter, and bandwidth. Decodes and displays message fields live, and can plot numeric fields. It needs your generated Java types on the `CLASSPATH`. |
| `lcm-logger` | Records matching channels to a timestamped log file |
| `lcm-logplayer` | Replays a log onto the network at a chosen speed |
| `lcm-logplayer-gui` | GUI replay with seek and speed controls |

**Example**

```bash
# Build a Java types jar for lcm-spy
lcm-gen -j example_t.lcm
javac -cp /usr/local/share/java/lcm.jar exlcm/*.java
jar cf lcmtypes.jar exlcm/*.class
CLASSPATH=lcmtypes.jar:/usr/local/share/java/lcm.jar lcm-spy

# Record only some channels, then replay at double speed
lcm-logger -c "POSE|PLAN" run1.lcmlog
lcm-logplayer -s 2.0 run1.lcmlog
```

Flag details differ between releases, so confirm with `--help`.

#### Log file format

A log is a sequence of events. Each event has this layout:



```
sync word  : 0xEDA1DA01           (4 bytes)
event no.  : int64                (8 bytes)
timestamp  : int64 microseconds   (8 bytes)
channel len: int32                (4 bytes)
data len   : int32                (4 bytes)
channel    : channel-len bytes
data       : data-len bytes       (fingerprint + payload)
```

**Example** (offline analysis in Python)

```python
import lcm
from exlcm import example_t

log = lcm.EventLog("run1.lcmlog", "r")
for event in log:
    if event.channel == "EXAMPLE":
        m = example_t.decode(event.data)
        print(event.timestamp, m.name)
```

#### Ecosystem

The **libbot** ecosystem built around LCM includes a 3D viewer, a parameter server, `lcmgl` (remote OpenGL drawing over LCM), and `bot-procman` (a process manager that launches and monitors components across hosts). Availability and maintenance status vary by project [Unverified].

### Reliability and Performance

#### Loss model for large messages

UDP provides no retransmission. A message of $S$ bytes is split into $N_f = \lceil S / F \rceil$ LCM fragments with $F \approx 65{,}000$ bytes of payload each. Each LCM fragment is a UDP datagram of up to 64 KB, and on a standard Ethernet MTU of 1500 bytes the IP layer splits each datagram into about $N_{ip} \approx 44$ frames. If the per-frame loss probability is $q$, the probability that a message arrives intact is approximately:

$$P_{\text{msg}} = (1 - q)^{N_f \cdot N_{ip}}$$

For a 1 MB image ($N_f \approx 16$, so about 704 frames):

| Per-frame loss $q$ | $P_{\text{msg}}$ |
| --- | --- |
| $10^{-5}$ | about 0.993 |
| $10^{-4}$ | about 0.93 |
| $10^{-3}$ | about 0.49 |

This is a simplified model that assumes independent loss. Real loss is bursty and depends on switch buffers, host load, and socket buffer sizes. The takeaway is that **loss grows steeply with message size**, so a channel that is reliable at 1 KB messages can fail at 1 MB.

#### Latency and throughput

Over loopback (`ttl=0`) latency is typically small, on the order of tens to low hundreds of microseconds [Unverified: depends heavily on CPU, kernel, message size, and load]. Always benchmark on your target hardware. Throughput is bounded by the NIC, switch, and the receiver's ability to drain its socket buffer.

#### Tuning checklist

1. **Raise kernel socket buffer limits** so bursts are not dropped in the kernel.

```bash
sudo sysctl -w net.core.rmem_max=2097152
sudo sysctl -w net.core.rmem_default=2097152
```

2. **Request a larger buffer** with `recv_buf_size` in the URL (the OS clamps the value to `rmem_max`).
3. **Increase subscription queue capacity** for bursty channels.
4. **Keep handlers short.** Offload heavy work to worker threads.
5. **Use wired Ethernet** for cross-host traffic.
6. **Shrink payloads.** Send compressed images, downsample, or reduce publish rates.
7. **Detect loss at the application level** with monotonically increasing sequence counters or timestamps in your messages.

### Network Configuration

#### Single host

Multicast must be routable on the loopback interface. Many minimal Linux systems need the following setup.

```bash
sudo ip link set lo multicast on
sudo ip route add 224.0.0.0/4 dev lo
```

macOS needs an equivalent multicast route on `lo0` plus buffer tuning, as described in the LCM documentation.

#### Multiple hosts

- Use `ttl=1` so datagrams cross the local subnet.
- Put hosts on the same wired segment. Enable **IGMP snooping** (with a querier) on managed switches so multicast is not flooded to every port.
- Avoid Wi-Fi for high-rate multicast. Access points often send multicast at the lowest basic data rate, which can collapse throughput. Behavior varies by hardware.
- Bind to the correct interface on multi-homed machines. Misconfigured routes are a common cause of "no messages received."

#### Containers

Multicast frames are not forwarded across the default Docker bridge. Practical approaches:

- Run containers with `--network host`. With `ttl=0` they then share the host loopback and can talk to each other and to host processes.
- Alternatively, use a user-defined network or macvlan setup that supports multicast.

### Systems Architecture Patterns for Robotics

```mermaid
flowchart LR
    subgraph Robot_Host["Onboard computer"]
        D1["Sensor drivers"] -->|"SCAN, IMU, CAM_JPEG"| BUS(("LCM bus"))
        BUS -->|"IMU, ENCODERS"| EST["State estimator"]
        EST -->|"POSE"| BUS
        BUS -->|"SCAN, POSE"| PLAN["Planner"]
        PLAN -->|"PLAN"| BUS
        BUS -->|"POSE, PLAN"| CTRL["Controller"]
        CTRL -->|"JOINT_CMD"| BUS
        BUS -->|"JOINT_CMD"| ACT["Actuator driver"]
        BUS -->|"all channels"| LOG["lcm-logger"]
    end
    BUS ---|"bridge process"| BR["Gateway to ROS 2 or gRPC"]
    BR --- OPS["Operator station"]
```

#### Pattern 1: Channel naming conventions

Adopt a hierarchical, uppercase scheme with a robot or subsystem prefix, such as `ARM_JOINT_STATE`, `ARM_JOINT_CMD`, `BASE_ODOM`. This enables regex subscriptions (`ARM_.*`) and makes logs self-describing.

#### Pattern 2: Timestamp everything

Include an `int64_t utime` (microseconds) in every message. The log file's timestamp reflects receive or record time, not acquisition time. Sensor-fusion code needs the acquisition timestamp inside the payload. Across hosts, synchronize clocks with PTP or NTP.

#### Pattern 3: State/command separation and watchdogs

Publish **state** (`*_STATE`) and **command** (`*_CMD`) on separate channels. Actuator drivers should treat command loss as a fault: if no `*_CMD` message arrives within a timeout, the driver enters a safe state. Because UDP offers no delivery guarantee, this watchdog is mandatory for any actuated system.

**Example**

```python
import time, lcm
from exlcm import example_t

TIMEOUT_S = 0.1
last_cmd = time.monotonic()

def on_cmd(ch, data):
    global last_cmd
    last_cmd = time.monotonic()
    # apply command ...

lc = lcm.LCM()
lc.subscribe("ARM_JOINT_CMD", on_cmd)
while True:
    lc.handle_timeout(10)   # milliseconds
    if time.monotonic() - last_cmd > TIMEOUT_S:
        pass  # command stale: hold position or disable torque
```

#### Pattern 4: Request/reply (RPC-style) over pub/sub

LCM has no service abstraction. Emulate one with a request channel and a reply channel, plus a correlation id.



```
struct rpc_request_t  { int64_t utime; int64_t request_id; string method; byte args[...]; }
struct rpc_response_t { int64_t utime; int64_t request_id; int8_t status; byte result[...]; }
```

Clients publish on `<SERVICE>_REQ`, then wait on `<SERVICE>_RESP` for a matching `request_id` with a timeout. Retries must be idempotent.

#### Pattern 5: Isolation of environments

Give each simulation, test, or robot its own multicast address/port or `ttl=0` on a host. This prevents cross-talk between concurrent CI jobs and developer machines on the same network.

#### Pattern 6: Simulation and hardware parity

Keep message types and channel names identical between simulator and real hardware. The simulator replaces driver processes, and the rest of the stack runs unchanged.

#### Pattern 7: Large data handling

- Send **compressed** images (JPEG/PNG bytes in a `byte data[size]` field) rather than raw frames.
- For very large or very high-rate streams between processes on one host, use shared memory and send only a small descriptor message over LCM.

#### Pattern 8: Real-time boundary

LCM and UDP over a general-purpose OS are not hard real-time. Keep **hard real-time inner loops** (such as 1 kHz joint control) in a single process or on a deterministic bus (for example EtherCAT or shared memory). Use LCM for supervision, telemetry, planning, and logging, where occasional loss or jitter is tolerable.

#### Pattern 9: Always-on recording

Run `lcm-logger` on every deployment with log rotation. LCM's observable multicast bus makes comprehensive logging nearly free, and logs enable deterministic offline debugging through replay.

#### Pattern 10: Bridging to other ecosystems

A **gateway process** subscribes on LCM, converts types, and republishes on ROS 2, gRPC, MQTT, or WebSocket (and in reverse). Keep conversions in one process so the rest of the system remains independent of the external protocol.

### Message Design and Versioning Guidelines

1. **Treat types as public APIs.** Any struct change breaks compatibility.
2. **Version by name.** Introduce `pose_v2_t` or a new channel (`POSE_V2`) instead of modifying a deployed type. Run a bridge during migration.
3. **Keep messages small and focused.** Smaller messages mean fewer fragments, lower loss, and cheaper decode.
4. **Prefer fixed-size arrays** where possible. They keep encoded size predictable.
5. **Put a header first** (`utime`, `frame_id`, sequence number) in every message type for consistency.
6. **Use constants** for enumerations and mode flags, and document units in comments (SI units recommended).
7. **Avoid deep nesting** of large types. Each nested type adds to the fingerprint and to generated-code size.
8. **Pin the generator.** Generate code in CI from the same `.lcm` files and lcm-gen version across all languages so fingerprints agree.

### Testing Strategies

| Level | Technique |
| --- | --- |
| Unit | `memq://` provider or in-process publish/subscribe so tests need no network |
| Integration | Dedicated multicast group per test run with `ttl=0` |
| Replay / regression | Feed recorded logs through `lcm-logplayer` or the `file://` provider and assert on outputs |
| Fault injection | Drop, delay, or reorder messages in a proxy process to validate watchdogs and retries |
| Performance | Publish at target rates and measure end-to-end latency using embedded `utime` and a shared clock |

**Example** (pytest with an in-memory provider)

```python
import lcm
from exlcm import example_t

def test_roundtrip():
    lc = lcm.LCM("memq://")
    got = []
    lc.subscribe("EXAMPLE", lambda ch, d: got.append(example_t.decode(d)))

    m = example_t()
    m.name = "x"
    m.num_ranges = 0
    m.ranges = []
    m.position = [0.0] * 3
    m.covariance = [[0.0] * 3 for _ in range(3)]
    lc.publish("EXAMPLE", m.encode())

    lc.handle_timeout(100)
    assert got and got[0].name == "x"
```

### Comparison with Alternative Frameworks

| Aspect | LCM | ROS 2 (DDS) | ZeroMQ | Zenoh | MQTT |
| --- | --- | --- | --- | --- | --- |
| Topology | Brokerless multicast | Brokerless DDS (multicast and unicast) | Brokerless sockets, patterns chosen by the app | Peer, router, and client modes | Central broker |
| Discovery | Implicit (channel names) | Automatic (DDS discovery) | Manual endpoint configuration | Automatic scouting | Via broker |
| Reliability | Best-effort only | Configurable QoS (reliable and best-effort) | TCP-based reliable by default | Configurable | QoS levels 0, 1, 2 |
| Schema / serialization | Built-in, hash-checked | IDL (`.msg`), CDR | None (bring your own) | None (bring your own) | None |
| RPC / services | No | Yes (services and actions) | Request/reply patterns | Queryables | No |
| Component lifecycle, parameters | No | Yes | No | No | No |
| Footprint | Very small | Larger | Small | Small to medium | Small |
| WAN suitability | Poor (multicast) | Moderate | Good | Good | Good |
| Strengths | Simplicity, logging, debuggability | Ecosystem, tooling, QoS | Flexibility | Cloud-to-edge, efficiency | IoT telemetry |

Choose LCM when the system is mostly confined to one host or one wired subnet, you value minimal dependencies and easy introspection, and you can accept best-effort delivery. Choose a richer framework when you need delivery guarantees, services and actions, lifecycle management, security, or WAN reach.

### Security Considerations

LCM provides **no authentication, authorization, or encryption**. Any host that can join the multicast group can read or inject messages. Mitigations include:

- Keep traffic on isolated VLANs or physically separate robot networks, and use `ttl=0` for single-host systems.
- Apply firewall rules to the multicast group and port.
- Tunnel cross-site traffic through a VPN.
- Use a gateway that authenticates operators before relaying commands.
- Add application-level integrity checks (such as message signing) on safety-critical command channels.

### Limitations and Failure Modes

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| No messages between hosts | `ttl=0`, firewall, wrong interface, or no multicast route | Set `ttl=1`, open the UDP port, configure routes |
| No messages inside Docker | Bridge network blocks multicast | Use `--network host` |
| Intermittent loss on large messages | Fragment loss, small socket buffers | Raise `rmem_max`, shrink messages, use wired links |
| Decode errors | Fingerprint mismatch (stale generated code) | Regenerate from the same `.lcm` files everywhere |
| Handler stalls then drops | Slow callbacks overflow the 30-message queue | Raise queue capacity, offload work |
| Poor throughput over Wi-Fi | Multicast sent at low basic rates | Use wired Ethernet |
| Messages from another team appear | Shared default multicast group | Use a distinct group/port or `ttl=0` |

Other structural limits:

- There is no built-in schema evolution or optional-field support.
- There is no flow control, so a fast publisher can overwhelm slow receivers.
- Discovery of "who is publishing what" relies on observation (for example `lcm-spy`) and not on a registry.

### Migration and Interoperability Notes

- **LCM to ROS 2:** Write a bridge node that subscribes with LCM and publishes ROS 2 messages (or vice versa). Map `utime` to `builtin_interfaces/Time` and keep channel-to-topic mapping in configuration.
- **Logs:** LCM logs are not directly interchangeable with ROS bag or MCAP files. Convert them with a script that decodes each event and writes it to the target format.
- **Mixed languages:** Generate bindings for every language from the same `.lcm` files and verify fingerprints by cross-language round-trip tests.

### Best-Practice Checklist

- Define and document the channel-to-type mapping.
- Include `utime` and a sequence counter in every message.
- Isolate environments by multicast group, port, or `ttl=0`.
- Implement command watchdogs in every actuator-facing process.
- Record everything with `lcm-logger` and rotate logs.
- Tune kernel buffers and subscription queue sizes, and verify them under load.
- Keep hard real-time loops outside LCM.
- Version message types by name, never by modifying deployed structs.
- Secure the network, since the protocol itself is open.
- Pin `lcm-gen` and library versions across all deployed components.

**Conclusion**

LCM trades features for simplicity and observability. A small publish/subscribe API, hash-checked generated serialization, and brokerless multicast let robotics teams build debuggable, replayable systems quickly. In exchange, the architect takes on responsibility for reliability handling, schema versioning, network configuration, and security. It fits best as the lightweight communication backbone of a self-contained robot or lab system, or as a high-visibility telemetry layer next to a deterministic control core.

**Related Topics**

- ROS 2 and DDS QoS profiles (reliability, durability, deadline)
- Zenoh and ZeroMQ as brokerless alternatives
- Protocol Buffers, Cap'n Proto, and FlatBuffers as serialization options
- MCAP and ROS bag formats for logging and visualization (including Foxglove)
- Multicast networking: IGMP snooping, PIM, and multicast over Wi-Fi
- Time synchronization with PTP and NTP for multi-host robots
- Drake's systems framework and its LCM interface
- Process supervision with systemd and `bot-procman`
- Real-time Linux (PREEMPT_RT) and shared-memory IPC for control loops
- Designing gateway and bridge processes between robotics middleware stacks