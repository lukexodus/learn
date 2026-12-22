## Zero Copy and Shared Memory Transport


### Overview

In a distributed robotics or automation system, a large share of the CPU time and memory bandwidth spent on communication is not spent on the network at all. It is spent **moving bytes between buffers**: encoding an object into a serialization buffer, copying that buffer into a kernel socket buffer, copying it out again on the receiving side, and decoding it into another object. For small control messages this overhead is negligible. For camera frames, lidar point clouds, depth maps, occupancy grids, and tensors flowing between perception, planning, and control processes on the same computer, it can dominate the processing budget.

**Zero-copy communication** is the family of techniques that remove these intermediate copies. In the strict sense, the payload is written **once** into memory that every consumer can access, and consumers read it **in place**; only a small reference (an offset, handle, or index) travels between components. **Shared memory transport** is the most common mechanism for achieving this between processes on one host: several processes map the same physical memory pages into their own address spaces, and a lightweight protocol (queues, flags, and notifications) coordinates ownership and lifetime of the buffers inside it.

Terminology used in this document:

| Term | Meaning |
| --- | --- |
| **Copy** | A CPU-executed duplication of payload bytes from one buffer to another |
| **Zero-copy** | No CPU copy of the payload between producer and consumers; the payload is written once and read in place |
| **One-copy shared memory** | Shared-memory delivery in which the sender still serializes into the segment and the receiver deserializes out of it (copies at both ends, none in the kernel) |
| **Zero-serialization** | The in-memory layout of the data is identical to its transmitted form, so no encode or decode step exists |
| **Loaned message / loan** | A buffer allocated by the middleware (often in shared memory) and lent to the publisher to fill directly, then handed back by publishing it |
| **Chunk / slot** | A fixed-size block within a shared-memory pool that holds one message |
| **Relocatable pointer** | A reference stored as an offset from a base address, valid in every process regardless of where the memory is mapped |

**Key Points**

- Zero-copy removes the **size-dependent** part of local communication cost. With a conventional socket path, latency and CPU load grow linearly with payload size; with a well-built shared-memory path, transfer latency is largely independent of payload size.
- "Zero-copy" does **not** mean "zero cost". Cache-coherence traffic, remote-memory access on multi-socket machines, queue operations, wake-ups, and page faults remain, and a consumer that reads every byte still pulls the data through its caches.
- Zero-copy requires **data types that are valid in shared memory**: fixed-size, free of process-local pointers, and trivially copyable. Dynamic types (unbounded strings, vectors, maps) generally force a serialization step.
- Shared memory trades **isolation for speed**. All participants can see the same bytes, so ownership rules, immutability after publication, read-only mappings, crash recovery, and memory protection become design requirements rather than afterthoughts.
- Zero-copy is useful across several levels: within a process (move ownership instead of copying), between processes (shared memory), between devices on one host (DMA buffer sharing between camera, ISP, GPU), and between hosts (kernel zero-copy send paths and RDMA).
- Middleware support and API details (ROS 2 loaned messages, Fast DDS data sharing, Cyclone DDS with iceoryx, iceoryx2, Zenoh shared memory) vary by version. Verify against the documentation of the exact release in use.

### Where Copies Come From

#### The Conventional Message Path

Consider a publisher and a subscriber on the same host communicating over local sockets (UDP, TCP over loopback, or Unix domain sockets) with a serialization format such as CDR or Protocol Buffers.

| Stage | Operation | CPU copy? |
| --- | --- | --- |
| 1 | Message object encoded into a serialization buffer | Yes (encode) |
| 2 | `send()`: user buffer copied into a kernel socket buffer | Yes |
| 3 | Delivery to the receiver's socket queue | Typically no further copy on the same host; across hosts the NIC moves data by DMA |
| 4 | `recv()`: kernel buffer copied into a user buffer | Yes |
| 5 | Received bytes decoded into a message object | Yes (decode) |

That is **four CPU copies** per subscriber, two system calls, and typically a context switch or wake-up on the receiving side. With several subscribers, the sender repeats stages 1–2 (or reuses the serialized buffer but still pays the kernel copy) per receiver, and each receiver pays stages 4–5.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" font-family="Helvetica, Arial, sans-serif" font-size="12.5">
<rect x="0" y="0" width="800" height="400" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#1f2937">Copy Chain: Sockets versus Shared Memory (svg_diagram)</text>
<text x="15" y="55" font-weight="bold" fill="`#7f1d1d`">Conventional path over sockets: 4 CPU copies per subscriber</text>

<rect x="15" y="65" width="135" height="60" rx="8" fill="`#fee2e2`" stroke="`#b91c1c`" />

<text x="82" y="92" text-anchor="middle" fill="`#7f1d1d`" font-weight="bold">Publisher</text>

<text x="82" y="110" text-anchor="middle" fill="`#7f1d1d`">message object</text>

<rect x="185" y="65" width="135" height="60" rx="8" fill="`#fee2e2`" stroke="`#b91c1c`" />

<text x="252" y="92" text-anchor="middle" fill="`#7f1d1d`" font-weight="bold">Serialized</text>

<text x="252" y="110" text-anchor="middle" fill="`#7f1d1d`">buffer</text>

<rect x="355" y="65" width="135" height="60" rx="8" fill="`#fee2e2`" stroke="`#b91c1c`" />

<text x="422" y="92" text-anchor="middle" fill="`#7f1d1d`" font-weight="bold">Kernel</text>

<text x="422" y="110" text-anchor="middle" fill="`#7f1d1d`">socket buffer</text>

<rect x="525" y="65" width="135" height="60" rx="8" fill="`#fee2e2`" stroke="`#b91c1c`" />

<text x="592" y="92" text-anchor="middle" fill="`#7f1d1d`" font-weight="bold">Subscriber</text>

<text x="592" y="110" text-anchor="middle" fill="`#7f1d1d`">user buffer</text>

<rect x="695" y="65" width="90" height="60" rx="8" fill="`#fee2e2`" stroke="`#b91c1c`" />

<text x="740" y="92" text-anchor="middle" fill="`#7f1d1d`" font-weight="bold">Message</text>

<text x="740" y="110" text-anchor="middle" fill="`#7f1d1d`">object</text>

<line x1="150" y1="95" x2="183" y2="95" stroke="`#374151`" stroke-width="2" marker-end="url(#zarrow)" />

<line x1="320" y1="95" x2="353" y2="95" stroke="`#374151`" stroke-width="2" marker-end="url(#zarrow)" />

<line x1="490" y1="95" x2="523" y2="95" stroke="`#374151`" stroke-width="2" marker-end="url(#zarrow)" />

<line x1="660" y1="95" x2="693" y2="95" stroke="`#374151`" stroke-width="2" marker-end="url(#zarrow)" />

<text x="167" y="145" text-anchor="middle" fill="`#4b5563`">1 serialize</text>

<text x="337" y="145" text-anchor="middle" fill="`#4b5563`">2 send()</text>

<text x="507" y="145" text-anchor="middle" fill="`#4b5563`">3 recv()</text>

<text x="677" y="145" text-anchor="middle" fill="`#4b5563`">4 deserialize</text>

<text x="15" y="205" font-weight="bold" fill="`#14532d`">Shared-memory zero-copy path: payload written once, read in place</text>

<rect x="15" y="220" width="170" height="70" rx="8" fill="`#dcfce7`" stroke="`#15803d`" />

<text x="100" y="248" text-anchor="middle" fill="`#14532d`" font-weight="bold">Publisher</text>

<text x="100" y="268" text-anchor="middle" fill="`#14532d`">loans a chunk, fills it</text>

<rect x="300" y="220" width="200" height="70" rx="8" fill="`#dbeafe`" stroke="`#1d4ed8`" />

<text x="400" y="248" text-anchor="middle" fill="`#1e3a8a`" font-weight="bold">Shared-memory pool</text>

<text x="400" y="268" text-anchor="middle" fill="`#1e3a8a`">fixed-size chunks (mmap)</text>

<rect x="615" y="220" width="170" height="70" rx="8" fill="`#dcfce7`" stroke="`#15803d`" />

<text x="700" y="248" text-anchor="middle" fill="`#14532d`" font-weight="bold">Subscriber</text>

<text x="700" y="268" text-anchor="middle" fill="`#14532d`">maps pool, reads in place</text>

<line x1="185" y1="255" x2="298" y2="255" stroke="`#374151`" stroke-width="2" marker-end="url(#zarrow)" />

<line x1="500" y1="255" x2="613" y2="255" stroke="`#374151`" stroke-width="2" marker-end="url(#zarrow)" />

<text x="242" y="245" text-anchor="middle" fill="`#4b5563`">write once</text>

<text x="557" y="245" text-anchor="middle" fill="`#4b5563`">read in place</text>

<path d="M100 292 L100 345 L700 345 L700 294" fill="none" stroke="`#6b7280`" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#zarrow)" />

<text x="400" y="337" text-anchor="middle" fill="`#4b5563`">small queue entry (an index or offset) is the only thing that crosses processes</text>

<text x="400" y="385" text-anchor="middle" fill="`#4b5563`">Payload copies between producer and consumers: 4 (sockets) versus 0 (shared memory)</text>

</svg>

#### Quantifying the Cost

Take an uncompressed 4K RGB frame: $S = 3840 \times 2160 \times 3 = 24{,}883{,}200$ bytes (about 24.9 MB), published at 30 Hz to 3 subscribers on the same host.

Each CPU copy reads $S$ bytes and writes $S$ bytes, so it generates $2S$ of memory traffic (an upper-bound estimate that ignores cache hits):

| Path | Memory traffic per frame | At 30 Hz |
| --- | --- | --- |
| **Sockets with serialization**: 4 copies × 3 subscribers × $2S$ | about 597 MB | about 17.9 GB/s |
| **Shared-memory zero-copy**: 1 write ($S$) + 3 in-place reads ($3S$), assuming each subscriber reads the whole frame | about 99.5 MB | about 3.0 GB/s |

The zero-copy path generates roughly one sixth of the memory traffic in this scenario, and if the sensor writes the frame directly into the shared buffer by DMA, the CPU performs no payload copy at all.

CPU time follows the same pattern. If the platform sustains about 10 GB/s of copy bandwidth, one 24.9 MB copy takes about 2.5 ms. Twelve copies per frame cost about 30 ms of CPU time per frame, and at 30 Hz that is roughly **90% of one core spent only on copying** (assumptions: sustained copy rate of 10 GB/s; actual rates depend on the platform, cache behavior, and contention).

#### Latency Model and Break-Even Size

A simple latency model for the two approaches:

$$L_{copy}(S) \approx L_0 + \frac{n_c \cdot S}{B_{mem}} \qquad L_{zc} \approx L_1$$

where $L_0$ is the fixed per-message cost of the conventional path (system calls, wake-ups, headers), $n_c$ is the number of copies, $B_{mem}$ is the effective copy bandwidth, and $L_1$ is the fixed cost of the zero-copy path (loan, queue operations, notification). Zero-copy wins when $L_{copy}(S) > L_{zc}$, giving a break-even size:

$$S^{*} = \frac{(L_1 - L_0)\, B_{mem}}{n_c}$$

If, hypothetically, the zero-copy bookkeeping costs $2\ \mu s$ more than the fixed cost of the socket path ($L_1 - L_0 = 2\ \mu s$), with $B_{mem} = 10\ \text{GB/s}$ and $n_c = 2$ effective copies on the critical path, then $S^{*} = 2\times10^{-6} \times 10^{10} / 2 = 10{,}000$ bytes. [Inference] In practice, the benefit is small or absent for messages of a few hundred bytes (joint commands, small status messages) and increases quickly beyond tens of kilobytes. Measure with representative message sizes before committing.

### Levels of Zero-Copy

| Level | Mechanism | What it avoids | What remains |
| --- | --- | --- | --- |
| **Within one process** | Pass ownership of a heap-allocated message (for example `std::unique_ptr` moved to the subscriber); components composed into one process | Serialization and copying entirely | Threads still need synchronization; shared ownership requires care |
| **Between processes, same host** | Shared-memory pools with index queues (iceoryx2, Fast DDS data sharing, Cyclone DDS with iceoryx, eCAL shared-memory layer, Zenoh shared memory) | Serialization, kernel copies, network stack traversal | Queue operations, notification, cache-coherence transfers, lifecycle management |
| **File-descriptor passing** | `memfd_create` or POSIX shared memory object handed over a Unix domain socket (`SCM_RIGHTS`) | Payload copies; allows per-buffer sharing | Descriptor lifecycle; one syscall per hand-off |
| **Between devices on one host** | Video4Linux (V4L2) buffers, DMA-BUF sharing between camera, ISP, display, and GPU; CUDA pinned and mapped memory, CUDA IPC | CPU copies between device and host memory | Cache maintenance on non-coherent platforms; synchronization fences; PCIe traffic for discrete GPUs |
| **Kernel network send path** | `sendfile`, `splice`, `MSG_ZEROCOPY`, `io_uring` zero-copy send | The user-to-kernel copy on transmit | Page pinning overhead; completion notifications; benefit mainly for large buffers |
| **NIC and fabric level** | Scatter-gather DMA, RDMA, kernel-bypass stacks (DPDK, AF_XDP zero-copy mode) | Kernel copies and, with RDMA, remote CPU involvement | Memory registration, specialized hardware and drivers |
| **Serialization layer** | Zero-serialization formats (FlatBuffers, Cap'n Proto), plain types whose layout equals the wire format | Encode and decode steps | Strict type constraints; layout and evolution rules |

Notes on specific kernel features: `MSG_ZEROCOPY` (Linux 4.14 and later) requires enabling `SO_ZEROCOPY` on the socket and reaping completion notifications from the socket error queue; kernel documentation indicates it tends to pay off only for larger writes (on the order of 10 KB or more) because pinning pages has a cost. `io_uring` offers zero-copy send operations in newer kernels (for example `IORING_OP_SEND_ZC`) and zero-copy receive support in recent releases. [Version-dependent: check kernel and driver support.]

### Shared Memory Fundamentals

#### Creating and Mapping Shared Memory

| Mechanism | Description | Typical use |
| --- | --- | --- |
| **POSIX shared memory** (`shm_open`, `ftruncate`, `mmap`) | Named objects, usually backed by a tmpfs at `/dev/shm`; any process that knows the name and has permission can map it | Named, long-lived pools and well-known service regions |
| **`memfd_create`** | Anonymous memory-backed file descriptor, shared by passing the descriptor; supports sealing | Per-buffer sharing, sandboxed components, immutable-after-write buffers |
| **System V shared memory** (`shmget`, `shmat`) | Older key-based API | Legacy code |
| **File-backed `mmap`** | Mapping a regular file with `MAP_SHARED` | Persistence or very large regions (check page-cache behavior) |
| **Windows file mapping** (`CreateFileMapping`, `MapViewOfFile`) | Equivalent facility on Windows | Cross-platform middleware |
| **Huge pages** (`MAP_HUGETLB`, hugetlbfs, tmpfs `huge=` options) | Larger pages to reduce TLB misses | Large pools with latency-sensitive access |

**Sealing** (`fcntl` with `F_ADD_SEALS`) lets a `memfd` be marked as non-growing, non-shrinking, and (with `F_SEAL_WRITE`) read-only, which enforces an immutable-after-publish discipline for consumers that receive the descriptor. Sealing constraints (for example, write seals cannot be applied while writable mappings exist) mean the exact usage pattern needs testing on the target kernel.

#### Addresses Differ per Process

Each process may map the same region at a **different virtual address**. Consequently:

- Raw pointers stored inside shared memory are invalid in other processes. Store **offsets** from the region's base, indices into a pool, or use library types designed for this (for example `boost::interprocess::offset_ptr`).
- Pointers to code, virtual tables, or heap objects must never be placed in shared memory. A C++ object with virtual functions or a `std::string`, `std::vector`, `std::map`, or `std::shared_ptr` contains process-local pointers and is not safe to place there.
- Compilers and standard library versions can lay out these types differently, so even "sharing" the type definition is not sufficient.

| Suitable for shared memory | Not suitable |
| --- | --- |
| Fixed-width integers and floating-point types | Raw pointers and references |
| Fixed-size arrays | `std::string`, `std::vector`, `std::map` (unless allocator-aware, offset-based variants are used) |
| Plain structs of the above with explicit alignment and padding | Objects with virtual functions or non-trivial destructors |
| Fixed-capacity containers (inline arrays with a length field) | `std::shared_ptr`, `std::function`, function pointers |
| Offsets and indices | Mutexes without the process-shared attribute |
| `std::atomic` of lock-free integer types | Types whose layout depends on compiler options or library versions |

Add a **layout fingerprint** (a version number, `sizeof`, and a type hash) to the region header and have consumers verify it on attach. Processes built at different times against different headers are a classic source of silent corruption.

#### Alignment and Cache Lines

- Align frequently written, independently updated fields (queue head and tail indices) to separate **cache lines** (commonly 64 bytes) to avoid false sharing, where unrelated variables on one line cause cache-line ping-pong between cores.
- Align payload buffers to the boundary required by consumers (for example 64 bytes or page size for SIMD and DMA).
- Use `static_assert` on `sizeof` and `offsetof` for structures placed in shared memory.

### Anatomy of a Shared-Memory Transport

#### Components

| Component | Role |
| --- | --- |
| **Pool / allocator** | Preallocated fixed-size chunks (possibly in several size classes) so that allocation is bounded in time and never fragments |
| **Reference queues** | Lock-free queues that carry chunk indices or offsets, not payloads |
| **Ownership protocol** | Rules for who may write and who may read a chunk, and when it returns to the pool |
| **Notification mechanism** | How a sleeping consumer learns that data is available |
| **Registry / discovery** | How publishers and subscribers find each other (service names, region names) |
| **Lifecycle and recovery** | How resources are cleaned up when a participant crashes |

#### Loan–Publish–Take–Release Lifecycle

```mermaid
sequenceDiagram
    participant P as Publisher
    participant M as Shared pool
    participant Q as Queues
    participant S as Subscriber
    P->>M: loan chunk (pop from free list)
    P->>M: write payload in place
    P->>Q: publish chunk index
    Q-->>S: wake or poll, deliver index
    S->>M: read payload in place
    S->>Q: release chunk index
    Q-->>P: chunk returns to free list
```

The essential rules:

1. A chunk has **exactly one writer at a time** (the publisher that loaned it).
2. After publication, a chunk is **immutable** and may have many readers.
3. A chunk returns to the pool only after **all** readers have released it.

Two common ways to implement rule 3:

| Approach | Mechanism | Trade-off |
| --- | --- | --- |
| **Reference counting** in shared memory | An atomic counter per chunk, incremented per subscriber, decremented on release | Simple semantics; every subscriber touches a shared counter (contention); a crashed subscriber leaves a counter that never reaches zero |
| **Per-subscriber queues with return queues** | The publisher pushes the index into one queue per subscriber; each subscriber returns freed indices through a completion queue to the producer | Fewer shared atomics and better robustness; the publisher tracks outstanding references |

Eclipse iceoryx's current generation (iceoryx2) uses single-producer single-consumer queues that carry only offsets into shared memory, with completion queues that send released memory back to the producer instead of cross-process reference counting, and it is fully decentralized (no central broker or daemon). Its predecessor, iceoryx classic, relied on a central shared-memory management daemon (RouDi) and is now in maintenance mode, with development continuing on iceoryx2.

#### Synchronization and Memory Ordering

Cross-process synchronization uses the same memory model as threads, with additional rules:

- Use **`std::atomic` of lock-free types** (assert `is_always_lock_free`) so that atomics operate correctly across processes; lock-based atomic fallbacks use process-local state and are not safe.
- Publish data with **release** semantics and consume with **acquire** semantics. A writer fills the chunk, then stores its index in the queue with a release store; a reader loads the index with an acquire load, after which the payload writes are guaranteed visible.
- Prefer **single-producer single-consumer (SPSC)** queues where possible: they need no compare-and-swap loops and are simple to prove correct. Multi-producer or multi-consumer queues are more complex, and ABA problems (a value changes from A to B and back to A, fooling a compare-and-swap) require care.
- **Avoid locks** on real-time paths. If a mutex is unavoidable, use `PTHREAD_PROCESS_SHARED` and, for crash tolerance, `PTHREAD_MUTEX_ROBUST` (the next locker receives `EOWNERDEAD` and can repair state); add `PTHREAD_PRIO_INHERIT` to limit priority inversion.

#### Notification

| Technique | Latency | CPU cost | Notes |
| --- | --- | --- | --- |
| **Busy polling** | Lowest (sub-microsecond wake) | Burns a core | Acceptable on dedicated isolated cores |
| **Polling with sleep** | Bounded by the sleep interval and timer granularity | Low | Simple; adds jitter |
| **Futex or process-shared condition variable** | Typically microseconds to tens of microseconds | Low | Uses a kernel wake-up |
| **`eventfd` or semaphore per subscriber** | Similar to futex | Low | Works with `poll`/`epoll` and wait-set designs |
| **Hybrid** (spin briefly, then block) | Good compromise | Moderate | Common in production middleware |

[Unverified] Typical figures (sub-microsecond for lock-free queue operations on a warm cache, microseconds to tens of microseconds for kernel-assisted wake-ups) depend strongly on the CPU, kernel configuration, scheduling policy, and core placement; measure on the target.

#### Pool Sizing

The pool must hold every chunk that can be in flight at once. A sizing guideline for one publisher with several subscribers:

$$N_{chunks} \ge 1 + H_{pub} + \sum_{i}\left(Q_i + B_i\right)$$

where $H_{pub}$ is the publisher's retained history (for late joiners), $Q_i$ the queue capacity of subscriber $i$, $B_i$ the number of samples subscriber $i$ may hold simultaneously while processing, and the leading 1 is the chunk currently loaned to the publisher.

Example: 640 × 480 RGB frames (921,600 bytes each), no retained history, three subscribers each with queue depth 2 and at most 1 sample held: $N_{chunks} \ge 1 + 3\times(2+1) = 10$ chunks, about 9.2 MB.

**Overflow policy** decides what happens when a subscriber's queue is full:

| Policy | Behavior | Typical use |
| --- | --- | --- |
| Discard oldest | Newest data wins | Latest-value streams (sensor frames, poses) |
| Discard newest | Existing queue preserved | Rarely preferable for state |
| Block the publisher | Back-pressure | Loss-intolerant pipelines; **couples** publisher timing to the slowest subscriber and can propagate faults, so use deliberately |

If a subscriber hangs while holding chunks, the pool can run dry for everyone. Bound the hold time, monitor pool utilization, and provide a recovery action (see lifecycle below).

### Practical Examples

#### Example 1: Python with `multiprocessing.shared_memory` and NumPy

A NumPy array can wrap shared memory as a **view**, so no copy is made when the second process attaches.

```python
# producer.py
import numpy as np
from multiprocessing import shared_memory

H, W = 480, 640
shm = shared_memory.SharedMemory(create=True, size=H * W * 3, name="frame_demo")
frame = np.ndarray((H, W, 3), dtype=np.uint8, buffer=shm.buf)   # a view over shared memory, not a copy
frame[:] = 42                                                    # written once, visible to all attached processes
input("Consumer may attach now. Press Enter to clean up...")
del frame                                                        # release the exported buffer before closing
shm.close()
shm.unlink()
```

```python
# consumer.py
import numpy as np
from multiprocessing import shared_memory

shm = shared_memory.SharedMemory(name="frame_demo")
frame = np.ndarray((480, 640, 3), dtype=np.uint8, buffer=shm.buf)
print(frame.shape, frame[0, 0], frame.flags["OWNDATA"])         # OWNDATA False: memory belongs to the segment
del frame
shm.close()
```

**Output** (consumer)

```text
(480, 640, 3) [42 42 42] False
```

Notes: on POSIX systems, older Python versions register segments with a resource tracker in every attaching process, which can cause premature unlinking or warnings when a consumer exits; newer versions add a `track` parameter to the `SharedMemory` constructor to control this. [Version-dependent: check the Python release in use.] The segment name is global to the host; use unique names per deployment and clean up on exit.

#### Example 2: C++ SPSC Frame Transfer over POSIX Shared Memory

This program demonstrates the loan/publish/take/release protocol with two index queues (a `ready` queue from producer to consumer and a `free` queue from consumer to producer) over a fixed pool of frame slots. Only a 4-byte slot index crosses between processes; frames are written and read in place.

```cpp
// shm_demo.cpp  -- build: g++ -std=c++17 -O2 shm_demo.cpp -o shm_demo -lrt
// run:   ./shm_demo pub    (start first)     ./shm_demo sub
#include <atomic>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <thread>
#include <type_traits>
#include <fcntl.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>

static constexpr uint32_t kSlots = 4;                  // must be a power of two
static constexpr uint32_t kMagic = 0xC0FFEE01u;
static const char* kName = "/demo_frames";

struct Frame {
    uint64_t seq;
    uint64_t stamp_ns;
    uint32_t width, height;
    uint8_t  pixels[640 * 480 * 3];
};
static_assert(std::is_trivially_copyable<Frame>::value, "payload must be trivially copyable");

template <uint32_t Cap>
struct IndexQueue {                                     // single-producer, single-consumer ring of slot indices
    alignas(64) std::atomic<uint32_t> head;             // advanced by the consumer of this queue
    alignas(64) std::atomic<uint32_t> tail;             // advanced by the producer of this queue
    uint32_t slots[Cap];

    void reset() { head.store(0); tail.store(0); }
    bool push(uint32_t v) {
        uint32_t t = tail.load(std::memory_order_relaxed);
        if (t - head.load(std::memory_order_acquire) == Cap) return false;   // full
        slots[t % Cap] = v;
        tail.store(t + 1, std::memory_order_release);   // publishes the slot content
        return true;
    }
    bool pop(uint32_t& v) {
        uint32_t h = head.load(std::memory_order_relaxed);
        if (h == tail.load(std::memory_order_acquire)) return false;         // empty
        v = slots[h % Cap];
        head.store(h + 1, std::memory_order_release);
        return true;
    }
};

struct Region {
    std::atomic<uint32_t> magic;
    IndexQueue<kSlots> ready;                           // producer -> consumer: filled slots
    IndexQueue<kSlots> free_slots;                      // consumer -> producer: reusable slots
    Frame frames[kSlots];
};
static_assert(std::atomic<uint32_t>::is_always_lock_free, "lock-free atomics are required across processes");

static uint64_t now_ns() {                              // steady_clock is system-wide on Linux
    using namespace std::chrono;
    return duration_cast<nanoseconds>(steady_clock::now().time_since_epoch()).count();
}

static Region* map_region(bool create) {
    int fd = shm_open(kName, create ? (O_CREAT | O_EXCL | O_RDWR) : O_RDWR, 0600);
    if (fd < 0) return nullptr;
    if (create) {
        if (ftruncate(fd, sizeof(Region)) != 0) { close(fd); return nullptr; }
    } else {
        struct stat st{};
        while (fstat(fd, &st) == 0 && static_cast<size_t>(st.st_size) < sizeof(Region))
            std::this_thread::sleep_for(std::chrono::milliseconds(10));      // wait for the creator's ftruncate
    }
    void* p = mmap(nullptr, sizeof(Region), PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    close(fd);
    return p == MAP_FAILED ? nullptr : static_cast<Region*>(p);
}

static int run_producer() {
    shm_unlink(kName);                                  // remove a stale region left by a crashed run
    Region* r = map_region(true);
    if (!r) { std::perror("producer map"); return 1; }
    r->ready.reset();
    r->free_slots.reset();
    for (uint32_t i = 0; i < kSlots; ++i) r->free_slots.push(i);
    r->magic.store(kMagic, std::memory_order_release);  // "initialized" flag, set last

    for (uint64_t n = 1; n <= 100; ++n) {
        uint32_t idx;
        if (r->free_slots.pop(idx)) {                   // loan a slot
            Frame& f = r->frames[idx];
            f.seq = n; f.width = 640; f.height = 480;
            std::memset(f.pixels, static_cast<int>(n & 0xFF), sizeof(f.pixels));  // stand-in for sensor DMA
            f.stamp_ns = now_ns();
            r->ready.push(idx);                         // publish: only the index is transferred
        } else {
            std::puts("no free slot: consumer too slow, frame dropped");
        }
        std::this_thread::sleep_for(std::chrono::milliseconds(33));
    }
    shm_unlink(kName);
    return 0;
}

static int run_consumer() {
    Region* r = nullptr;
    while (!(r = map_region(false))) std::this_thread::sleep_for(std::chrono::milliseconds(50));
    while (r->magic.load(std::memory_order_acquire) != kMagic)
        std::this_thread::sleep_for(std::chrono::milliseconds(10));

    for (;;) {
        uint32_t idx;
        if (!r->ready.pop(idx)) { std::this_thread::sleep_for(std::chrono::microseconds(200)); continue; }
        const Frame& f = r->frames[idx];                // read in place, no copy
        double lat_us = (now_ns() - f.stamp_ns) / 1e3;
        std::printf("seq=%llu slot=%u bytes=%zu latency=%.1f us\n",
                    static_cast<unsigned long long>(f.seq), idx, sizeof(f.pixels), lat_us);
        bool last = (f.seq == 100);
        r->free_slots.push(idx);                        // release: the slot may be reused
        if (last) break;
    }
    return 0;
}

int main(int argc, char** argv) {
    if (argc < 2) { std::puts("usage: shm_demo pub|sub"); return 2; }
    return std::strcmp(argv[1], "pub") == 0 ? run_producer() : run_consumer();
}
```

**Output** (consumer, illustrative; actual latencies depend on hardware and the polling interval)

```text
seq=1 slot=0 bytes=921600 latency=142.3 us
seq=2 slot=1 bytes=921600 latency=118.7 us
seq=3 slot=2 bytes=921600 latency=131.0 us
...
seq=100 slot=3 bytes=921600 latency=125.4 us
```

Observations:

- The measured latency is dominated by the consumer's polling interval, not by the 921,600-byte payload size. Changing the frame size changes the producer's fill time but not the transfer latency.
- Ownership is explicit: a slot is in exactly one of three states (in the `free` queue, held by the producer, or in the `ready` queue or held by the consumer).
- Limitations of this sketch: single producer and single consumer only; consumers must start after the producer; no crash recovery for slots held by a dead process; polling instead of blocking notification; no layout fingerprint beyond a magic value. Production middleware addresses each of these.

#### Example 3: ROS 2 Loaned Messages

In ROS 2, a publisher can ask the middleware for memory instead of allocating its own message. If the underlying middleware supports it, the memory comes from shared memory; otherwise, the library falls back to the publisher's allocator.

```cpp
#include <rclcpp/rclcpp.hpp>
#include "my_interfaces/msg/fixed_frame.hpp"   // fixed-size message type (see below)

class FramePublisher : public rclcpp::Node {
public:
  FramePublisher() : Node("frame_publisher") {
    pub_ = create_publisher<my_interfaces::msg::FixedFrame>("frames", rclcpp::SensorDataQoS());
    timer_ = create_wall_timer(std::chrono::milliseconds(33), [this]() {
      auto loaned = pub_->borrow_loaned_message();    // rclcpp::LoanedMessage<FixedFrame>
      auto & msg = loaned.get();                      // memory owned by the middleware
      msg.width = 640;
      msg.height = 480;
      // ... fill msg.data directly (for example from a camera driver)
      pub_->publish(std::move(loaned));               // hands the loan back; no payload copy if supported
    });
  }
private:
  rclcpp::Publisher<my_interfaces::msg::FixedFrame>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
};
```

A message definition suitable for loaning has only fixed-size members:

```text
# my_interfaces/msg/FixedFrame.msg  -- fixed-size ("plain") type
uint64 stamp_ns
uint32 width
uint32 height
uint8[921600] data        # fixed array (640*480*3); no unbounded sequence, string, or nested dynamic type
```

By contrast, a message such as `sensor_msgs/msg/Image` contains a string field and an unbounded byte sequence, which makes it a non-plain type that typically cannot be loaned with RMW implementations requiring plain types.

Key requirements and behaviors:

- **RMW support is mandatory.** The ROS 2 documentation states that loaned messages require support in the RMW implementation, and that when it is absent the message is allocated with the publisher's allocator (a regular copy path). With Fast DDS, the message type must be plain (a POD, in the documentation's terms).
- The loaned-message path is enabled by default when supported; documentation describes an environment-variable mechanism to disable it (documented as `ROS_DISABLE_LOANED_MESSAGES`). [Version-dependent: confirm the name and default for the ROS 2 distribution in use.]
- Library log output can indicate that the active middleware cannot loan messages; wording varies by version. Treat such a message as a sign that the copy path is in use.
- Intra-process communication within a composed process (components sharing one process) is a separate mechanism: messages published as `std::unique_ptr` can be moved to subscribers in the same process without serialization.

#### Example 4: Fast DDS Data Sharing Configuration

Fast DDS provides two distinct local mechanisms. Its **built-in shared-memory transport** serializes the sample into a shared segment and the receiver deserializes it (copies at both ends, bypassing the network stack). Its **data-sharing delivery** places the sample in a shared-memory payload pool and passes references, which gives true zero-copy for plain types. Data sharing is controlled by a QoS policy; an illustrative profile follows (schema details differ across versions):

```xml
<?xml version="1.0" encoding="UTF-8"?>
<profiles xmlns="http://www.eprosima.com">
  <data_writer profile_name="zero_copy_writer">
    <qos>
      <data_sharing>
        <kind>AUTOMATIC</kind>   <!-- ON, OFF, or AUTOMATIC (use when both endpoints qualify) -->
      </data_sharing>
    </qos>
  </data_writer>
  <data_reader profile_name="zero_copy_reader">
    <qos>
      <data_sharing>
        <kind>AUTOMATIC</kind>
      </data_sharing>
    </qos>
  </data_reader>
</profiles>
```

In ROS 2, such a profile is typically supplied to the Fast DDS RMW through its profiles-file environment variable. [Version-dependent: confirm the QoS element names, defaults, and the ROS 2 integration steps in the documentation of the Fast DDS and ROS 2 versions in use.] Data sharing requires plain, bounded data types, same-host endpoints, and compatible QoS settings; when a reader or writer does not qualify, delivery falls back to other transports.

#### Example 5: Cyclone DDS with iceoryx, and iceoryx2

- **Cyclone DDS with iceoryx**: Cyclone DDS can use Eclipse iceoryx for shared-memory delivery. True zero-copy requires the loaned-message API with fixed-size types that do not allocate on the heap; otherwise, a serialization step occurs between the application and the shared-memory transport. Setup involves enabling shared memory in the Cyclone DDS configuration and, for iceoryx classic, running its shared-memory management daemon (RouDi).
- **iceoryx2**: a Rust-core, lock-free, decentralized zero-copy IPC library with bindings for C, C++, Python, and C#, supporting publish–subscribe, request–response, events, and a shared-memory blackboard (a key-value store in shared memory with one writer and several readers, which copies on access). Communication is organized around **services**, which act as factories for **ports** (publishers, subscribers, and so on). Its service types include an inter-process type backed by shared memory and a process-local type for inter-thread communication. Types exchanged must be shared-memory compatible (fixed layout, no process-local pointers); the library provides compatible containers and supports cross-language exchange of such types. [Version-dependent: the project is in active 0.x development, and APIs have changed between releases; consult the documentation of the release in use.]

Typical pattern across these libraries:

| Step | Publisher | Subscriber |
| --- | --- | --- |
| 1 | Open or create a named service (topic) with a payload type | Open the same service |
| 2 | Loan an uninitialized sample from the service's pool | Receive a sample reference |
| 3 | Write the payload in place | Read the payload in place |
| 4 | Send (publish) the sample | Drop the sample (release) when done |

### Data Types for Zero-Copy

#### Why Fixed-Size, Plain Types

A zero-copy transport must allocate chunks in advance and cannot follow pointers into another process. Therefore the message type must satisfy:

- **Fixed maximum size** known at build time (so a pool of equal chunks can be reserved).
- **No process-local pointers or dynamic members** (unbounded strings and sequences are represented with heap pointers in most language bindings).
- **Trivially copyable** layout, so bytes can be placed or moved without running constructors or destructors.

In an Interface Definition Language (IDL), the notation that describes message types independent of programming language, this means using fixed-size arrays and bounded types and avoiding unbounded sequences and strings. For example, in a ROS message definition, a fixed array `uint8[N]` maps to an inline array, whereas `uint8[]` and `string` map to dynamic containers. Even bounded sequences (`uint8[<=N]`) are typically represented with dynamic containers in generated C++ code, so they may not qualify as plain types. [Version-dependent: check how the code generator and the middleware classify each type.]

#### Variable-Size Data in Fixed-Size Chunks

Real data often varies (a lidar scan with a variable number of points). Options:

| Option | Description | Trade-off |
| --- | --- | --- |
| **Maximum-size chunk plus length field** | Allocate for the worst case; send the valid length | Simple; wastes memory when typical size is far below maximum |
| **Several pools by size class** | Select a pool by payload size | More complex; better memory efficiency |
| **Descriptor plus separate buffer** | Message holds an offset or handle to a buffer in another pool | Flexible; two-level lifetime management |
| **Zero-serialization container format** (for example FlatBuffers) built in place inside a chunk | Structured, variable-length data inside a fixed buffer | Builder must write into the loaned buffer; capacity limits remain |

#### Layout Governance

- Use fixed-width types, explicit padding, and `alignas`; verify with `static_assert` on `sizeof` and `offsetof`.
- Keep a **layout version** and a **type fingerprint** in the region header; refuse to attach on mismatch.
- Use `repr(C)`-style layouts (or the equivalent) for cross-language access; Rust, C, and C++ components must agree on field order and alignment.
- Restrict the shared structures to the **minimum necessary**; richer, evolvable messages can be built from fixed-layout building blocks with reserved fields for future use.

### Real-Time and Platform Considerations

#### Determinism

| Concern | Mitigation |
| --- | --- |
| **Page faults on first access** | Prefault and lock: `MAP_POPULATE`, `mlock`/`mlockall(MCL_CURRENT | MCL_FUTURE)`, touch every page during initialization |
| **TLB misses on large pools** | Huge pages for large regions |
| **Allocation in the data path** | Preallocated pools only; no `malloc` in publish or take |
| **Priority inversion** | Lock-free queues; priority-inheritance mutexes where locks are unavoidable |
| **Wake-up jitter** | Real-time scheduling policy for consumer threads; CPU isolation and affinity; hybrid spin-then-block |
| **Cache effects** | Align queue indices to cache lines; place producer and consumer on cores with a favorable cache topology; avoid false sharing |
| **NUMA** | Allocate the pool on the NUMA node of the heaviest user; pin threads to the same node |
| **Memory bandwidth contention** | Budget bandwidth: zero-copy reduces copy traffic but does not remove consumer reads |

#### Zero-Copy Is Not Zero-Cost

When a consumer on another core reads data the producer has just written, the cache lines must be transferred between cores (or through the shared last-level cache or interconnect). For a very large payload that the consumer scans entirely, this is real traffic. The advantage of zero-copy is that it **removes the redundant copies**, not that data movement vanishes. On multi-socket systems, a consumer on a remote socket reads across the inter-socket link, which can be slower than a local copy followed by local reads; measure before assuming.

#### Device-Level Sharing (Camera, ISP, GPU)

| Facility | Purpose | Considerations |
| --- | --- | --- |
| **V4L2 memory modes** (`MMAP`, `USERPTR`, `DMABUF`) | Capture buffers shared with user space or exported/imported by other drivers | Choose `DMABUF` to pass camera buffers to GPU or encoder without copying |
| **DMA-BUF** (kernel buffer-sharing framework) | Exporter driver shares a buffer through a file descriptor; importers map or attach | On platforms with non-coherent caches, use the DMA-BUF sync interface around CPU access; use fences for ordering between devices |
| **CUDA pinned (page-locked) host memory** | Faster, asynchronous transfers | Pinning reduces available pageable memory |
| **CUDA mapped (zero-copy) host memory** | GPU reads host memory directly | On discrete GPUs, each access crosses PCIe, which is slower than device memory; on integrated-memory platforms (CPU and GPU share DRAM) it can eliminate transfers |
| **CUDA IPC** | Share device memory allocations between processes | Handle lifecycle and synchronization across processes |
| **RDMA** | Remote memory access without remote CPU involvement | Requires specialized NICs, memory registration, and careful security configuration |

A common robotics pipeline is: camera sensor → ISP → buffer exported as DMA-BUF → GPU inference and a shared-memory publisher → multiple consumers. Each hop that can pass a handle instead of bytes removes a copy; each hop that must convert format or move between memory domains reintroduces one.

#### Containers and Isolation Boundaries

- Containers have separate IPC and mount namespaces. Processes in different containers can share memory only if they share the IPC namespace (for example `--ipc=host` or a shared IPC namespace) or a common memory-backed volume.
- The default `/dev/shm` size in many container runtimes is small (commonly 64 MB for Docker); large pools fail with `SIGBUS` or allocation errors unless the limit is raised (for example `--shm-size`) or a memory-backed volume is used.
- Virtual machines and hypervisor partitions do not share memory unless a paravirtualized shared-memory mechanism is explicitly configured.

### Security and Safety

Shared memory removes the process boundary for data, so the usual protections must be re-created deliberately.

| Risk | Mitigation |
| --- | --- |
| **Unauthorized access** | Restrictive permissions (for example mode 0600 or a dedicated group); unique names; mandatory access control policies (SELinux, AppArmor); separate IPC namespaces for untrusted components |
| **Writer corrupts data seen by others** | Map regions **read-only** in subscribers (`PROT_READ`); separate pools per publisher; treat published chunks as immutable; use sealed `memfd` regions where suitable |
| **Time-of-check to time-of-use (double fetch)** | A consumer that validates a field in shared memory and later re-reads it can be fooled if a hostile writer changes it in between; copy small control fields into local variables before validation and use the local copy |
| **Information leakage through recycled chunks** | Clear chunks that held sensitive data before reuse, or use per-publisher pools |
| **Denial of service** | Quotas on pools and subscribers; bounded hold times; monitoring for stuck holders |
| **Freedom from interference** | Safety standards (for example ISO 26262 and IEC 61508) require evidence that a lower-integrity component cannot corrupt a higher-integrity one. Shared memory between components of different integrity levels needs hardware-enforced protection (MMU or MPU partitions, hypervisor isolation) and explicit analysis. [Inference] Plain shared memory between mixed-criticality processes is generally not sufficient evidence by itself. |

Crash tolerance is part of safety: a crashed publisher or subscriber must not leave the transport in a state that blocks or corrupts healthy participants.

### Lifecycle, Failure, and Recovery

| Failure | Consequence | Typical handling |
| --- | --- | --- |
| **Subscriber crashes while holding chunks** | Chunks never return to the pool | Liveness tracking; reclaim chunks held by dead processes; per-subscriber accounting |
| **Publisher crashes mid-write** | A chunk is half-written but never published (safe if publication is the only visibility point) | Unpublished chunks are returned by recovery logic; sequence numbers detect gaps |
| **Crash while holding a process-shared mutex** | Deadlock for others | Robust mutexes (`EOWNERDEAD`) or lock-free design |
| **Stale region after restart** | New process attaches to an old layout or garbage | Unlink-and-recreate on startup by the owner, a layout fingerprint, and generation counters |
| **Orphaned segments** | Memory and names leak in `/dev/shm` | Cleanup on orderly shutdown; startup scavenging; monitoring |
| **Layout mismatch after partial upgrade** | Silent corruption | Fingerprint check on attach; version negotiation |
| **Pool exhaustion** | Publisher cannot loan | Defined behavior: drop, block with timeout, or raise a diagnostic |

Middleware that is decentralized (no central daemon) avoids a single point of failure for the transport; the iceoryx2 project describes its recovery from crashed applications as decentralized, while iceoryx classic depended on a central daemon whose failure would disable the shared-memory path. [Version-dependent: confirm current recovery guarantees in the documentation.]

### Observability and Verification

#### Verifying That Zero-Copy Actually Happens

Many systems believe they are using zero-copy but silently fall back to copying (an unsupported type, a QoS combination that disables the fast path, or an RMW that cannot loan). Verify empirically:

1. **Latency versus payload size**: measure median and tail latency for payloads from 1 KB to tens of MB. Copying paths show latency growing roughly linearly with size; true zero-copy paths stay nearly flat until consumers touch the data.
2. **CPU profile**: confirm that no serialization, `memcpy`, or `send`/`recv` hot spots appear in the data path.
3. **System calls**: `strace -f -e trace=sendto,recvfrom,sendmsg,recvmsg,write,read` on the processes should show no per-message socket calls on the zero-copy path (control-plane calls aside).
4. **Library diagnostics**: check logs for fallback warnings (for example, a message that the middleware cannot loan).
5. **Memory accounting**: compare resident and shared memory of the participants.

#### Commands

```bash
ls -lh /dev/shm                          # POSIX shared-memory objects and sizes
df -h /dev/shm                           # capacity and usage of the shared-memory filesystem
lsof /dev/shm/*                          # which processes hold which regions open
ipcs -m                                  # System V shared-memory segments
grep -E 'Rss|Pss|Shared_' /proc/<pid>/smaps_rollup   # shared versus private memory of a process
perf stat -e cache-misses,cache-references -p <pid>  # cache behavior of a consumer
perf c2c record -p <pid>                 # detect false sharing between cores (requires suitable hardware support)
```

#### Metrics to Monitor

| Metric | Why |
| --- | --- |
| Pool utilization (chunks in flight versus capacity) | Early warning of slow or stuck consumers |
| Drops per subscriber | Overflow policy effects |
| End-to-end latency percentiles (p50, p99, p99.9, max) | Tail behavior, not averages |
| Loan failures | Pool exhaustion |
| Chunks held longer than a threshold | Stuck or slow holders |
| Number of attached processes and their liveness | Detects dead participants |
| `/dev/shm` usage and orphaned objects | Leaks |

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Using a dynamic message type (strings, vectors) and expecting zero-copy | Silent fallback to serialization and copying | Define fixed-size types; verify with latency-versus-size tests |
| Storing raw pointers or `std::string`/`std::vector` in shared memory | Crashes or corruption in other processes | Offsets, fixed arrays, fixed-capacity containers |
| Mutating a published chunk | Other subscribers observe changing data | Immutable-after-publish rule; read-only mappings; exclusive loans if mutation is required |
| Subscriber holds chunks indefinitely | Pool exhaustion for all participants | Bounded processing time; hold-time monitoring; reclamation |
| Publisher blocks on a full subscriber queue | Subscriber fault stalls the publisher | Prefer discard-oldest for state streams; timeouts if blocking is required |
| No memory-ordering discipline | Rare, hardware-dependent data races | Release/acquire on publication; test on weakly ordered CPUs (for example ARM) as well as x86 |
| False sharing of queue indices | Latency jitter and throughput loss | Cache-line alignment of independently written fields |
| Page faults in the control loop | Latency spikes | Prefault and lock memory during initialization |
| Container `/dev/shm` too small | `SIGBUS` or failed allocation at runtime | Raise the limit or use a memory-backed volume |
| Different IPC namespaces | Processes cannot see each other's regions | Share the IPC namespace or use a shared volume |
| Layout drift between builds | Silent corruption | Fingerprint and version checks on attach |
| Assuming zero-copy across hosts | Network path still copies | Use network-level techniques (RDMA, kernel zero-copy) or accept serialization for remote subscribers |
| Zero-copy for tiny messages | Overhead without benefit | Use the regular transport below the measured break-even size |
| Mixed-criticality components sharing writable memory | Fault propagation | Hardware memory protection; read-only consumers; safety analysis |
| Stale regions after crash | Restart attaches to garbage | Unlink-and-recreate by the owner; generation counters |

### Choosing a Transport Path

```mermaid
flowchart TD
    A["Producer and consumer in the same process?"] -->|"Yes"| B["Intra-process: move ownership (unique_ptr), no serialization"]
    A -->|"No"| C{"Same host?"}
    C -->|"Yes"| D{"Large payload, high rate, or many subscribers (about 10 KB or more per message)?"}
    D -->|"Yes"| E{"Fixed-size trivially copyable type available?"}
    E -->|"Yes"| F["Shared-memory zero-copy: loaned messages, data sharing, iceoryx2"]
    E -->|"No"| G["Redesign the type as fixed-size, or accept one-copy shared memory"]
    D -->|"No"| H["Regular local transport: UDP or Unix sockets, built-in shared memory with copy"]
    C -->|"No"| I{"Latency or CPU critical across hosts?"}
    I -->|"Yes"| J["Kernel zero-copy send paths, RDMA, or NIC offload"]
    I -->|"No"| K["Standard network transport with serialization"]
```

| Situation | Recommended starting point |
| --- | --- |
| Nodes of one perception pipeline that can live in one process | Composition into one process with intra-process ownership transfer |
| Camera or lidar fan-out to several processes on one computer | Shared-memory zero-copy with fixed-size frame types and discard-oldest queues |
| Small control messages (joint commands, status) | Regular transport; zero-copy adds little |
| Camera to GPU inference | DMA-BUF or CUDA-aware buffer sharing end to end |
| Cross-host streaming of large data | Compression or downsampling, kernel zero-copy features, or RDMA where hardware permits |
| Mixed-criticality software on one SoC | Hardware-partitioned memory with explicit, audited shared regions; avoid general writable sharing |

### Design Checklist

1. **Quantify the need**: compute copies × payload × rate × subscribers, and the share of CPU and memory bandwidth it consumes; set the break-even size from measurements.
2. **Stay as local as possible**: prefer intra-process ownership transfer where deployment allows; use shared memory for inter-process; use network features only for remote consumers.
3. **Define fixed-size, trivially copyable types** with explicit layout, a version number, and a fingerprint.
4. **Size the pool** with the chunk-count guideline and add headroom; define overflow behavior per stream.
5. **State the ownership rules**: one writer per chunk, immutable after publish, release on completion, bounded hold time.
6. **Choose notification** (polling, hybrid, or blocking) according to latency and CPU budgets; keep locks out of real-time paths.
7. **Make it deterministic**: prefault and lock memory, use huge pages where useful, align cache lines, control NUMA placement, and schedule consumer threads appropriately.
8. **Protect the data**: restrictive permissions, read-only subscriber mappings, sealed or write-once buffers where possible, hardware protection for mixed criticality.
9. **Plan for failure**: liveness tracking, reclamation of chunks held by dead processes, startup scavenging, and layout checks on attach.
10. **Verify zero-copy empirically** (latency versus size, CPU profile, system calls) and monitor pool utilization and tail latency in operation.
11. **Handle containers and deployment**: IPC namespace sharing, `/dev/shm` sizing, and cleanup on restart.

**Conclusion**

Zero-copy and shared-memory transport remove the size-dependent cost from local communication: instead of encoding, copying through the kernel, and decoding for every subscriber, a producer writes a payload once into a pool of preallocated chunks and passes only small references through lock-free queues. In robotics and automation, where high-rate sensor data feeds several processes on the same computer, this can reduce memory traffic and CPU load by large factors and make transfer latency largely independent of payload size. The benefit depends on disciplined design: fixed-size, pointer-free data types; clear ownership and immutability rules; bounded pools with explicit overflow policies; correct memory ordering; deterministic memory handling for real-time threads; and protection and recovery mechanisms that compensate for the isolation that shared memory removes. Because middleware can silently fall back to copying when conditions are not met, the final step is always empirical verification, and because zero-copy is not zero-cost, the decision to adopt it should rest on measured break-even sizes, not on assumption.

**Related Topics**

- Lock-free queue design: SPSC and MPMC rings, memory ordering, and the ABA problem
- ROS 2 intra-process communication, composition, and loaned messages
- Fast DDS data sharing and built-in shared-memory transport
- Cyclone DDS shared memory with Eclipse iceoryx, and Eclipse iceoryx2 architecture
- Zenoh shared memory and eCAL shared-memory layers
- Zero-serialization formats: FlatBuffers, Cap'n Proto, and plain DDS types
- Linux DMA-BUF, V4L2 buffer modes, and camera-to-GPU pipelines
- CUDA pinned memory, mapped memory, and CUDA IPC
- `memfd_create`, file sealing, and file-descriptor passing over Unix domain sockets
- `MSG_ZEROCOPY`, `io_uring` zero-copy send and receive, and AF_XDP
- RDMA (RoCE, InfiniBand) for cross-host zero-copy
- Real-time memory management: `mlockall`, huge pages, NUMA placement, and cache partitioning
- Freedom from interference and memory protection in mixed-criticality systems
- Performance measurement: tail-latency analysis, `perf c2c`, and cache-miss profiling