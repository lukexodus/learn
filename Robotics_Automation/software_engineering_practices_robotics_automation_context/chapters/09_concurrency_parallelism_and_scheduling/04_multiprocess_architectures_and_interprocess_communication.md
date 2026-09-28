## Multi-Process Architectures and Inter-Process Communication


### Overview

A multi-process architecture distributes a system's functionality across multiple independent OS processes rather than multiple threads within one process — trading the low-overhead shared memory access of threading (covered under multithreading and thread safety) for strong isolation between components, at the cost of requiring explicit inter-process communication (IPC) mechanisms for any coordination between them. This is the default architecture in ROS2 (where each node conventionally runs as its own process unless deliberately composed, per the composition patterns under launch systems) and is a common choice throughout robotics wherever fault isolation between subsystems matters more than the raw performance of shared memory access.

### Processes vs. Threads: Isolation as the Defining Property

```mermaid
flowchart TD
    subgraph MultiThread["Multi-threaded (one process)"]
        P1[Process] --> T1[Thread 1]
        P1 --> T2[Thread 2]
        T1 -.shared address space.- T2
    end
    subgraph MultiProcess["Multi-process"]
        PA[Process A] -.separate address space.- PB[Process B]
        PA <-->|explicit IPC mechanism| PB
    end
```

**Key Points**

- Each process has its own isolated virtual address space; one process cannot directly read or write another's memory without an explicit, OS-mediated IPC mechanism — this isolation is precisely what threading's shared address space gives up, and precisely what makes a crash in one process not directly corrupt another's memory the way a threading bug within one process potentially can
- **Fault isolation** is the primary architectural argument for multi-process designs in robotics: a crashing perception node does not, by itself, crash the navigation node or the safety-interlock node running as separate processes, whereas a crash inside one component of a monolithic multi-threaded process can take down the entire application, including unrelated components sharing that address space
- The tradeoff is overhead: IPC mechanisms are generally slower than direct shared-memory access between threads, since data must be copied (serialized, transmitted, deserialized) across the process boundary rather than accessed in place — this is the exact overhead that system composition (component containers, discussed under launch systems and system composition) exists to eliminate for tightly coupled nodes that need it

### IPC Mechanism Taxonomy

```mermaid
flowchart TD
    A[IPC Mechanisms] --> B[Shared Memory]
    A --> C[Message Passing]
    A --> D[Synchronization Primitives — Named/Cross-Process]
    A --> E[Signals]
    B --> B1[POSIX shared memory / mmap]
    C --> C1[Pipes / FIFOs]
    C --> C2[Sockets — Unix domain, TCP/UDP]
    C --> C3[Message Queues]
    D --> D1[Named semaphores]
    D --> D2[File locks]
```

### Shared Memory

**Key Points**

- Shared memory maps the same physical memory region into multiple processes' virtual address spaces, allowing them to read and write the same data without a copy — the fastest IPC mechanism by far, since no data serialization or kernel-mediated copy occurs on each access, but it reintroduces exactly the race-condition and synchronization hazards covered under multithreading and synchronization primitives, now across a process boundary rather than within one process
- Because ordinary thread synchronization primitives (a plain `std::mutex`, for instance) are typically not valid across process boundaries by default, cross-process shared memory requires **named** or **process-shared** synchronization primitives specifically designed for this — e.g., POSIX named semaphores, or a `pthread_mutex_t` explicitly initialized with the `PTHREAD_PROCESS_SHARED` attribute
- A process crashing while holding a cross-process lock leaves that lock permanently held with no automatic release (unlike some in-process locking scenarios where thread/process termination can trigger cleanup) — this makes crash-safety of shared-memory IPC a more serious design concern than equivalent in-process locking, since a hung or dead process's crash-time lock state can permanently block every other process depending on that shared region

```c
// POSIX shared memory setup sketch
#include <fcntl.h>
#include <sys/mman.h>
#include <unistd.h>

int fd = shm_open("/robot_shared_state", O_CREAT | O_RDWR, 0666);
ftruncate(fd, sizeof(SharedState));
SharedState *shared = mmap(NULL, sizeof(SharedState),
                            PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
// shared->some_field can now be accessed by any process that maps the same fd/name
```

### Pipes and FIFOs

**Key Points**

- An (anonymous) **pipe** provides a unidirectional byte stream between two related processes (typically parent and child, created via `fork`), while a **named pipe (FIFO)** exposes a similar byte-stream interface via a filesystem path, allowing unrelated processes to connect to it by name
- Pipes provide no message framing by default — data is a raw byte stream, so applications needing discrete message boundaries must implement their own framing (length-prefixing, delimiter characters) on top, a detail easy to overlook when adapting code that assumes message-oriented delivery
- Well suited to simple, linear producer-consumer relationships between a small, typically fixed set of processes, but less naturally suited to many-to-many communication patterns (like a topic with multiple publishers and subscribers) compared to sockets or a proper message-queue mechanism

### Sockets

**Key Points**

- **Unix domain sockets**: operate entirely within the local machine's kernel (no network stack traversal), offering better performance than a TCP/IP loopback socket for same-machine IPC while still providing the same message/stream-oriented socket API — a common choice for local-machine IPC where TCP/IP's addressing/routing overhead is unnecessary
- **TCP sockets**: reliable, ordered, connection-oriented delivery, appropriate when processes may run on different machines (or when a design deliberately keeps that possibility open even for a currently same-machine deployment) — the standard choice when network transparency matters more than the marginal latency savings of a Unix domain socket
- **UDP sockets**: connectionless, unordered, and not guaranteed delivery, but with lower per-message overhead — appropriate for latency-sensitive telemetry or sensor streams where an occasional dropped message is tolerable and retransmission delay would be worse than simply missing that one sample
- ROS2's own default DDS-based transport (introduced across the ROS2 middleware items in this chapter) is itself built atop UDP in typical configurations, illustrating that "the application-level abstraction is a topic/pub-sub model" and "the underlying IPC mechanism is a raw socket type" are compatible, layered facts rather than competing descriptions of the same system

### Message Queues

**Key Points**

- A message queue (POSIX message queues, System V message queues, or a higher-level broker like the message-queue middleware surveyed under lightweight and proprietary middleware alternatives) provides discrete, framed messages with, in many implementations, built-in priority ordering — addressing the framing gap that plain pipes leave to the application
- Kernel-provided message queues (POSIX/System V) are appropriate for same-machine IPC with a manageable number of participants; broker-based message queues (RabbitMQ/AMQP, Kafka) scale to distributed, many-participant scenarios at the cost of running and depending on an additional broker process, mirroring the same broker-vs-brokerless tradeoff discussed for MQTT/DDS under middleware alternatives

### Signals

**Key Points**

- Unix signals (`SIGTERM`, `SIGINT`, `SIGUSR1`, etc.) provide a minimal, asynchronous notification mechanism between processes — suitable for simple event notification (request graceful shutdown, request a status dump) but carrying no payload beyond the signal number itself (with limited exceptions like `sigqueue`'s ability to attach a small integer)
- Signal handlers execute in a highly restricted context (similar in spirit to the "keep it minimal" discipline for ISRs, introduced under interrupt handling): only a limited, well-defined set of "async-signal-safe" functions may be safely called from within a signal handler, and violating this (e.g., calling `malloc` from a handler) can cause rare, hard-to-reproduce corruption or deadlock, precisely because a signal can interrupt the very code (e.g., the memory allocator) it might then attempt to re-enter
- Robotics processes commonly install a `SIGTERM`/`SIGINT` handler to trigger orderly shutdown (stopping motors, closing hardware handles, flushing logs) rather than allowing an abrupt process kill to potentially leave hardware in an undefined state — a small but operationally important use of this mechanism

### Multi-Process Architecture in ROS2

```mermaid
flowchart LR
    N1[Process: Sensor Driver Node] -->|DDS/RTPS over UDP| DDS[DDS Global Data Space]
    N2[Process: Perception Node] <-->|DDS/RTPS| DDS
    N3[Process: Planning Node] <-->|DDS/RTPS| DDS
    N4[Process: Control Node] <-->|DDS/RTPS| DDS
```

**Key Points**

- ROS2's default per-node-is-a-process model gives each node the fault isolation benefits described above by default — a crashing perception node does not directly crash the planning node — with DDS discovery and RTPS-over-UDP (typically) serving as the IPC layer, abstracted behind the topic/service/action API so application code never manages sockets or shared memory directly
- Some DDS implementations additionally offer a shared-memory transport option for same-machine communication between ROS2 processes, providing the fault isolation of separate processes while approaching the throughput of true shared memory for large messages (e.g., point clouds, images) — this is a distinct mechanism from the composition/component-container pattern (which eliminates the process boundary and serialization step entirely by loading nodes into one process), giving system designers a spectrum of choices between full process isolation with standard DDS transport, full process isolation with a shared-memory DDS transport, and no process isolation at all via composition
- Choosing where on this spectrum a given pair of nodes should sit is a direct application of the same fault-isolation-vs-performance tradeoff introduced under system composition: tightly coupled, high-bandwidth node pairs may justify composition or shared-memory transport, while independently-developed, independently-restartable, or safety-isolated node pairs favor standard separate-process DDS communication despite its relatively higher overhead

### Selecting an IPC Mechanism

**Example**

| Requirement | Likely Mechanism | Rationale |
| --- | --- | --- |
| Maximum throughput, same machine, willing to manage synchronization manually | Shared memory + named/process-shared synchronization primitives | No per-message copy or serialization overhead |
| Simple parent/child linear data flow | Anonymous pipe | Minimal setup for a naturally linear relationship |
| Unrelated processes, same machine, need message boundaries | Unix domain socket | Local performance without pipe's raw-byte-stream framing burden |
| Processes possibly on different machines | TCP or UDP socket | Network-transparent by design |
| Latency-sensitive telemetry tolerating occasional loss | UDP socket | Lower overhead than TCP's reliability/ordering guarantees, which aren't needed here |
| Many-to-many, discrete framed messages, possibly with priority | Message queue (kernel or broker-based) | Built-in framing and, often, priority ordering |
| Simple async notification, no payload | Signal | Minimal mechanism for the minimal need |
| ROS2 node-to-node communication | DDS pub/sub (topics/services/actions) | Abstracts the underlying transport choice behind a stable, framework-managed API |

---

**Related Topics**

- DDS shared-memory transport configuration for same-machine ROS2 node communication
- Component composition versus separate-process deployment tradeoffs (launch systems and system composition)
- Crash-safe locking design for shared-memory IPC (robust mutexes, lock timeout/recovery strategies)
- Async-signal-safe function sets and correct signal handler design
- Container- and namespace-based process isolation (cgroups, Linux namespaces) as a stronger isolation layer beyond plain multi-process architecture