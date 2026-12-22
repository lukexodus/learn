## Shared Memory and Intra Process Communication


### Overview and Scope

In a robotic system, large and frequent data (camera frames, point clouds, joint states, occupancy grids) often moves between components running on the same computer. **Intra-process communication** exchanges data between threads inside one operating-system process, which share a single address space. **Shared-memory inter-process communication (IPC)** lets separate processes on the same host map the same physical memory pages into their own address spaces and exchange data without the kernel copying payload bytes. **Zero-copy** means the payload is written once and read in place by consumers, so only a small descriptor (an offset, length, or handle) is passed between components.

Both techniques trade the isolation and simplicity of message-based transports for lower latency, less CPU and memory-bandwidth use, and more predictable timing. They also move responsibility for layout, synchronization, ownership, and crash recovery onto the application.

This reference covers:

- The communication-scope spectrum and a quantitative copy-cost model.
- Intra-process mechanisms: locks, lock-free queues, latest-value mailboxes, and ownership transfer.
- POSIX, `memfd`, memory-mapped-file, and Windows shared memory, plus the pointer, layout, and lifetime rules.
- Process-shared synchronization, wake-up mechanisms, and crash recovery.
- Shared-memory pools, loans, and reference counting, with ROS 2 intra-process and loaned-message integration.
- Real-time behavior, sizing, security, containers, testing, and common pitfalls.

Behavior described here varies by operating system, kernel version, compiler, CPU architecture, library version, and container runtime. Measure on your target hardware.

### Communication Scope Spectrum

| Scope | Typical mechanisms | Payload copies | Isolation between parties |
| --- | --- | --- | --- |
| Same thread | Function call, callback | 0 (pass by reference or move) | None |
| Threads in one process | Queues, atomics, mutexes, channels, ownership transfer | 0 to 1 | None (shared address space) |
| Processes on one host | Shared memory, memory-mapped files, `memfd`, DMA-BUF | 0 for payload | Process-level (memory is shared, code is not) |
| Processes on one host | Pipes, Unix domain sockets, POSIX message queues, loopback TCP | Typically 2 (user to kernel to user) | Process-level |
| Hosts | Network middleware (DDS, MQTT, gRPC, ZeroMQ over TCP) | 2 or more plus serialization | Machine-level |

Moving down the table adds isolation and decoupling and increases per-message cost. Moving up removes cost and removes protection: a bug in one thread can corrupt another's data, and a bug in one process that writes to shared memory can corrupt another process's view.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 380" width="820" height="380" role="img">
<title>Shared Memory Mapping Across Two Processes (svg_diagram)</title>
<rect x="0" y="0" width="820" height="380" fill="#ffffff" stroke="#b0bec5" />
<text x="410" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Shared Memory Mapping Across Two Processes (svg_diagram)</text>
<rect x="30" y="50" width="300" height="160" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="180" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Process A (producer) virtual addresses</text>
<rect x="60" y="90" width="240" height="44" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="180" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">shared mapping at VA_A (MAP_SHARED)</text>
<rect x="60" y="150" width="240" height="40" rx="6" fill="#eceff1" stroke="#90a4ae" />
<text x="180" y="175" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">private heap, stack, code</text>
<rect x="490" y="50" width="300" height="160" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="640" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Process B (consumer) virtual addresses</text>
<rect x="520" y="90" width="240" height="44" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="640" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">shared mapping at VA_B (MAP_SHARED)</text>
<rect x="520" y="150" width="240" height="40" rx="6" fill="#eceff1" stroke="#90a4ae" />
<text x="640" y="175" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">private heap, stack, code</text>
<text x="410" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">VA_A and VA_B differ</text>
<text x="410" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">store offsets,</text>
<text x="410" y="146" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">not raw pointers</text>
<rect x="30" y="268" width="760" height="86" rx="8" fill="#f5f5f5" stroke="#607d8b" />
<text x="410" y="290" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Physical RAM (tmpfs pages behind /dev/shm or a memfd)</text>
<rect x="290" y="302" width="240" height="40" rx="6" fill="#fce4ec" stroke="#c2185b" />
<text x="410" y="327" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">shared physical pages (one copy)</text>
<line x1="180" y1="134" x2="330" y2="300" stroke="#37474f" stroke-width="2" marker-end="url(#sm)" />
<line x1="640" y1="134" x2="490" y2="300" stroke="#37474f" stroke-width="2" marker-end="url(#sm)" />
<text x="215" y="232" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">page table A</text>
<text x="605" y="232" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">page table B</text>
</svg>

### Cost Model: Why Copies Matter

Copying a payload of $S$ bytes at an effective memory-copy bandwidth $B$ takes:

$$t_{\text{copy}} = \frac{S}{B}$$

A 1920×1080 RGB frame is $S = 1920 \times 1080 \times 3 = 6{,}220{,}800$ bytes. At an effective $B = 10$ GB/s, one copy costs about $0.62$ ms, a noticeable fraction of a 33 ms frame period, before any serialization cost. Serialization and deserialization of structured messages often cost more than the raw `memcpy` [Inference: depends on message type and library].

#### Memory-Traffic Comparison

Count bytes moved through the memory system for one publisher, $k$ subscribers, frame size $S$, and rate $f$. A simplified model ignores cache hits and counts the source write once, then per subscriber a read of the source, a write of the copy, and the consumer's read:

$$B_{\text{copy}} \approx (1 + 3k)\,S f \qquad B_{\text{shared}} \approx (1 + k)\,S f$$

With $S = 6.22$ MB, $k = 4$, and $f = 30$ Hz, the shared design moves about $5 \times 186.6$ MB/s $\approx 0.93$ GB/s, while the copy-based design moves about $13 \times 186.6$ MB/s $\approx 2.43$ GB/s. Zero-copy transfers a descriptor of $d$ bytes (typically 8 to 64) per subscriber instead of $S$, so transfer cost becomes independent of payload size.

#### End-to-End Latency Decomposition

$$L = t_{\text{write}} + t_{\text{notify}} + t_{\text{wake}} + t_{\text{read}}$$

Zero-copy shrinks $t_{\text{write}}$ and $t_{\text{read}}$ toward a single pass over the data, but $t_{\text{notify}}$ and $t_{\text{wake}}$ (how a consumer learns that data is ready and gets scheduled) often dominate for small messages. Zero-copy does not mean zero memory traffic: a consumer on another core still pulls the payload through the cache hierarchy.

**Key Points**:

- Shared memory pays off for large payloads, high rates, or many consumers. For small, infrequent messages the complexity usually is not worth it.
- Always separate the data path (shared bytes) from the control path (notification, lifetime, discovery).

### Intra-Process Communication

Threads share an address space, so passing a pointer is free. The difficulty is correctness: the C++ and Java memory models define when one thread's writes become visible to another. A **data race** (two unsynchronized accesses to one location with at least one write) is undefined behavior in C++.

#### Mechanism Overview

| Mechanism | Blocking behavior | Copies | Best for |
| --- | --- | --- | --- |
| Mutex plus condition variable queue | Blocks | 0 to 1 | General-purpose producer/consumer; not for hard real-time |
| Lock-free SPSC ring buffer | Non-blocking, wait-free in the common path | 0 to 1 | Sensor driver to processor, one writer, one reader |
| Bounded MPMC queue (Vyukov-style) | Lock-free | 0 to 1 | Work distribution among several threads |
| Immutable snapshot via `shared_ptr<const T>` | Atomic refcount traffic | 0 | Rarely-changing configuration, maps, calibration |
| Double or triple buffer | Non-blocking | 0 | Latest-value data (pose, joint state) where only the newest matters |
| Single-slot mailbox with conflation | Short lock | 0 | Slow consumer of a fast stream |
| Channels (Rust `mpsc`, `crossbeam`, Go channels) | Blocks or non-blocking per variant | Move | Language-native message passing |
| Disruptor-style ring | Lock-free with sequence barriers | 0 | Very high-rate pipelines with several stages |

#### Ownership Transfer Instead of Copying

- **Unique ownership:** pass `std::unique_ptr<Frame>` through a queue. Exactly one thread owns the buffer at a time, with no locking on the payload and no copy.
- **Immutable sharing:** pass `std::shared_ptr<const Frame>` to several consumers. Immutability after publication removes the need for locks on the data, and only the reference count is atomic. Reference-count updates are atomic read-modify-write operations that contend on one cache line under heavy fan-out.
- **Pool reuse:** return buffers to a fixed pool instead of allocating per message. Heap allocation in a real-time thread can add unbounded latency [Inference: allocator-dependent], so preallocate.
- `std::atomic<std::shared_ptr<T>>` (C++20) provides atomic snapshot swapping, but common implementations are not lock-free (check `is_lock_free()`), so it is poorly suited to hard real-time threads.

#### Memory Ordering for a Queue

A single-producer single-consumer ring uses two monotonically increasing counters. With capacity $N$ (a power of two), the slot index is $\text{idx} = \text{counter} \;\&\; (N-1)$ and occupancy is $\text{head} - \text{tail}$. Unsigned wrap-around keeps that difference correct. A 64-bit counter incremented at 1 MHz takes about $2^{64} / 10^{6}\,\text{s} \approx 5.8 \times 10^{5}$ years to wrap.

The correctness argument uses acquire/release pairs:

1. The producer writes the slot, then publishes it with `head.store(h+1, release)`.
2. The consumer reads `head` with `acquire`, so the slot contents are visible before it reads them.
3. The consumer finishes with the slot, then frees it with `tail.store(t+1, release)`.
4. The producer reads `tail` with `acquire` before overwriting a slot.

**Example**: A compact intra-process SPSC queue that can carry ownership (`std::unique_ptr`) between two threads.

```cpp
#include <array>
#include <atomic>
#include <cstddef>
#include <memory>
#include <utility>

template <typename T, std::size_t N>
class SpscQueue {
    static_assert(N >= 2 && (N & (N - 1)) == 0, "N must be a power of two");
public:
    bool try_push(T&& v) {                                   // producer thread only
        const auto h = head_.load(std::memory_order_relaxed);
        if (h - tail_.load(std::memory_order_acquire) == N) return false;   // full
        buf_[h & (N - 1)] = std::move(v);
        head_.store(h + 1, std::memory_order_release);       // publish the slot
        return true;
    }
    bool try_pop(T& out) {                                   // consumer thread only
        const auto t = tail_.load(std::memory_order_relaxed);
        if (t == head_.load(std::memory_order_acquire)) return false;       // empty
        out = std::move(buf_[t & (N - 1)]);
        tail_.store(t + 1, std::memory_order_release);       // free the slot
        return true;
    }
private:
    alignas(64) std::atomic<std::size_t> head_{0};           // separate cache lines: no false sharing
    alignas(64) std::atomic<std::size_t> tail_{0};
    alignas(64) std::array<T, N> buf_{};
};

struct Frame { std::uint64_t seq; std::array<std::uint8_t, 1024> data; };

// SpscQueue<std::unique_ptr<Frame>, 4> q;
// producer: q.try_push(std::make_unique<Frame>());   consumer: std::unique_ptr<Frame> f; q.try_pop(f);
```

#### Latest-Value Mailbox (Conflation)

For state-like streams (joint positions, pose estimates), a slow consumer should see the newest value, not a growing backlog of stale ones.

```python
import threading
import time
from typing import Generic, Optional, TypeVar

T = TypeVar("T")

class LatestValue(Generic[T]):
    """Single-slot mailbox: writers overwrite, readers get the newest value."""
    def __init__(self) -> None:
        self._cv = threading.Condition()
        self._value: Optional[T] = None
        self._version = 0

    def put(self, value: T) -> None:
        with self._cv:
            self._value = value
            self._version += 1
            self._cv.notify_all()

    def get(self, last_version: int, timeout_s: float) -> tuple[Optional[T], int]:
        with self._cv:
            if not self._cv.wait_for(lambda: self._version != last_version, timeout=timeout_s):
                return None, last_version                  # timed out: no new data
            return self._value, self._version

if __name__ == "__main__":
    box: LatestValue[int] = LatestValue()
    stop = threading.Event()

    def producer() -> None:                                # about 100 Hz
        n = 0
        while not stop.is_set():
            box.put(n)
            n += 1
            time.sleep(0.01)

    threading.Thread(target=producer, daemon=True).start()
    version = 0
    for _ in range(5):
        time.sleep(0.1)                                    # slow consumer, about 10 Hz
        value, version = box.get(version, timeout_s=1.0)
        print("consumer saw", value)
    stop.set()
```

**Output** (illustrative; exact values depend on scheduling):

```text
consumer saw 9
consumer saw 19
consumer saw 29
consumer saw 39
consumer saw 49
```

The consumer skips intermediate values by design. In CPython, threads share objects without copying, but the Global Interpreter Lock (GIL, which lets one thread run Python bytecode at a time in standard builds) limits CPU-bound parallelism. Python threads are best for I/O-bound waits and light coordination. For CPU-bound parallel work, use processes plus shared memory.

#### Cache Effects: False Sharing

Cores move memory between caches in **cache lines** (commonly 64 bytes on x86-64 and many ARM cores, 128 bytes on some Apple silicon). If two threads write different variables that share a line, the line bounces between cores ("false sharing"). Align independently written counters (`head`, `tail`) to separate lines, as in the code above. `std::hardware_destructive_interference_size` (C++17, `<new>`) gives a portable constant where the compiler supports it.

#### Progress Guarantees and Real-Time Use

| Guarantee | Meaning | Real-time implication |
| --- | --- | --- |
| Blocking (mutex) | A stalled lock holder can block everyone | Priority inversion unless priority-inheritance locks are used |
| Obstruction-free | A thread finishes if it runs alone | Weak guarantee |
| Lock-free | Some thread always makes progress | System-wide progress, individual starvation possible |
| Wait-free | Every thread finishes in a bounded number of steps | Strongest; an SPSC ring operation is bounded |

#### ROS 2 Intra-Process Communication

**ROS 2** (Robot Operating System 2) is a robotics middleware with publish/subscribe topics. Its C++ client library `rclcpp` supports an **intra-process** path: when publisher and subscriber nodes run in the same process (for example, composed into one component container) and the feature is enabled, messages can be handed over in memory without serialization or the DDS layer (Data Distribution Service, the underlying publish/subscribe standard). Publishing a `std::unique_ptr` message lets a single subscriber take ownership without a copy. When several subscribers need ownership, the library copies for the additional ones. QoS support and some details have varied across distributions [version-dependent].

```cpp
#include <chrono>
#include <memory>
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/image.hpp>

using Image = sensor_msgs::msg::Image;
using namespace std::chrono_literals;

class Camera : public rclcpp::Node {
public:
  explicit Camera(const rclcpp::NodeOptions& opts) : Node("camera", opts) {
    pub_ = create_publisher<Image>("image", 1);
    timer_ = create_wall_timer(33ms, [this] {
      auto msg = std::make_unique<Image>();
      msg->width = 640; msg->height = 480; msg->encoding = "rgb8";
      msg->step = 640 * 3;
      msg->data.assign(msg->step * msg->height, 127);
      pub_->publish(std::move(msg));            // ownership moves: no copy for one intra-process subscriber
    });
  }
private:
  rclcpp::Publisher<Image>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
};

class Detector : public rclcpp::Node {
public:
  explicit Detector(const rclcpp::NodeOptions& opts) : Node("detector", opts) {
    sub_ = create_subscription<Image>("image", 1, [this](Image::UniquePtr msg) {
      RCLCPP_INFO(get_logger(), "got %zu bytes", msg->data.size());   // owns the buffer
    });
  }
private:
  rclcpp::Subscription<Image>::SharedPtr sub_;
};

int main(int argc, char** argv) {
  rclcpp::init(argc, argv);
  const auto opts = rclcpp::NodeOptions().use_intra_process_comms(true);   // opt in per node
  rclcpp::executors::SingleThreadedExecutor exec;
  auto camera = std::make_shared<Camera>(opts);
  auto detector = std::make_shared<Detector>(opts);
  exec.add_node(camera);
  exec.add_node(detector);
  exec.spin();
  rclcpp::shutdown();
}
```

The Python client library `rclpy` does not use this C++ intra-process path [version-dependent], so Python nodes communicate through the middleware even when co-located.

### Inter-Process Shared Memory

#### How It Works

Operating systems use virtual memory: each process sees its own address space, and a page table maps virtual pages to physical pages. Shared memory maps the same physical pages into several address spaces, typically at different virtual addresses (see the diagram above). Writes by one process become visible to others as soon as cache coherence propagates them, with no system call per message.

#### Mechanisms by Platform

| Mechanism | API | Notes |
| --- | --- | --- |
| POSIX shared memory | `shm_open`, `ftruncate`, `mmap`, `munmap`, `shm_unlink` | Names look like `/name` (no further slashes). On Linux, backed by a tmpfs mounted at `/dev/shm`. macOS limits names to about 31 characters and restricts resizing [version-dependent] |
| `memfd` (Linux) | `memfd_create`, then pass the file descriptor over a Unix domain socket with `SCM_RIGHTS` | Anonymous (no name in a namespace), supports **sealing** (`F_SEAL_SHRINK`, `F_SEAL_GROW`, `F_SEAL_WRITE`) |
| System V shared memory | `shmget`, `shmat` | Legacy; key-based, global limits via `ipcs` and kernel parameters |
| Memory-mapped file | `open`, `mmap(MAP_SHARED)` | Persists on disk (flush with `msync`), shares the page cache; useful for logs and recorded data |
| Windows | `CreateFileMapping`, `MapViewOfFile` | Named objects in `Local\` or `Global\` namespaces |
| DMA-BUF (Linux) | Buffer file descriptors exported by drivers (cameras, GPUs, codecs) | Pass descriptors over Unix sockets for device-to-device zero-copy |
| GPU memory sharing | CUDA IPC handles (`cudaIpcGetMemHandle`, `cudaIpcOpenMemHandle`) | Shares device memory between processes on one GPU |
| Python | `multiprocessing.shared_memory`, `mmap` | Standard library, buffer-protocol compatible with NumPy |

#### Kernel and System Details

- A new segment must be sized (`ftruncate`) before use. The new bytes are zero-filled. Accessing beyond the end of the backing object raises `SIGBUS`, including when a peer later shrinks it.
- Pages are allocated lazily on first touch. A first-touch page fault inside a real-time thread adds latency, so prefault with `MAP_POPULATE` or touch the pages at startup, and consider `mlock` to prevent paging out.
- Huge pages (`MAP_HUGETLB` or transparent huge pages) reduce TLB misses for very large buffers, with configuration and latency trade-offs [system-dependent].
- On NUMA systems, the default **first-touch** policy places a page on the node of the thread that first writes it. Place producer and consumers on the same node where possible.
- A named POSIX segment **persists until unlinked**, even after every process exits. Crashes leave stale files in `/dev/shm`.
- The mapping remains valid after `close(fd)`, and after `shm_unlink` for processes that already mapped it.
- Shared memory counts as memory: tmpfs pages are charged to the cgroup of the process that touched them [Inference: accounting details vary by kernel and runtime].

#### Layout Rules for Data in Shared Memory

Each process maps the segment at a different base address, and each has its own copy of code and vtables. Therefore:

| Item | Safe in shared memory? | Reason or alternative |
| --- | --- | --- |
| Fixed-width integers and floats | Yes | Use `std::uint32_t`, `double`, and so on |
| `struct` of the above (standard-layout, trivially copyable) | Yes | Add `static_assert` on `sizeof` and offsets |
| Raw pointers and references | No | The address is valid only in the process that created it. Store **offsets** from the segment base |
| `std::string`, `std::vector`, `std::map` with default allocators | No | They hold pointers to process-local heap memory. Use fixed arrays or allocators that live in the segment (for example Boost.Interprocess containers) |
| Virtual classes | No | The vtable pointer is a per-process address |
| `std::shared_ptr`, `std::function` | No | Hold pointers to process-local control blocks |
| `std::atomic<T>` where `is_always_lock_free` is true | Yes | The C++ standard intends lock-free atomics to be address-free. Verify with `static_assert` |
| `std::mutex`, `std::condition_variable` | Not guaranteed | Use `pthread_mutex_t` initialized `PTHREAD_PROCESS_SHARED`, or lock-free designs |
| Bit-fields, `bool` in structs | Risky | Layout is implementation-defined, so use explicit integer flags |
| `long`, `wchar_t`, plain `enum` | Risky | Size differs across platforms; use fixed-width types |

Put these items in a header at the start of every segment: a **magic number**, a **layout version**, **sizes**, and an **endianness** assumption. Set the magic value last, with release ordering, so attachers never see a half-initialized segment.

#### Example: A Shared-Memory SPSC Frame Ring (C++)

This example implements the ring protocol above across two processes, with a handshake and a layout contract. The producer never blocks: if the ring is full it drops the new frame and counts the drop.

```cpp
// shm_ring.hpp
#pragma once
#include <atomic>
#include <chrono>
#include <cstddef>
#include <cstdint>
#include <ctime>
#include <stdexcept>
#include <string>
#include <thread>
#include <type_traits>
#include <utility>

#include <fcntl.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>

namespace rk {

constexpr std::uint32_t kMagic = 0x52494E47u;          // 'RING'
constexpr std::uint32_t kLayoutVersion = 1;
constexpr std::size_t   kCacheLine = 64;
constexpr std::uint32_t kSlots = 8;                    // power of two
constexpr std::uint32_t kPayloadBytes = 4096;

struct Slot {
    std::uint64_t seq;
    std::uint64_t stamp_ns;                            // CLOCK_MONOTONIC: comparable across processes on one host
    std::uint32_t length;
    std::uint32_t reserved;
    std::uint8_t  data[kPayloadBytes];
};
static_assert(std::is_trivially_copyable_v<Slot> && std::is_standard_layout_v<Slot>);
static_assert(sizeof(Slot) == 4120, "Slot layout changed: bump kLayoutVersion");
static_assert((kSlots & (kSlots - 1)) == 0, "kSlots must be a power of two");

struct alignas(kCacheLine) Header {
    std::atomic<std::uint32_t> magic;                  // written last by the creator (release)
    std::uint32_t version;
    std::uint32_t slots;
    std::uint32_t slot_size;
    std::atomic<std::uint32_t> consumer_ready;         // handshake flag set by the consumer
};

struct Ring {
    Header hdr;                                                    // offset 0,   64 bytes
    alignas(kCacheLine) std::atomic<std::uint64_t> head;          // offset 64:  slots published (producer writes)
    alignas(kCacheLine) std::atomic<std::uint64_t> tail;          // offset 128: slots consumed (consumer writes)
    alignas(kCacheLine) Slot slots[kSlots];                       // offset 192
};
static_assert(std::atomic<std::uint64_t>::is_always_lock_free, "need address-free lock-free atomics");
static_assert(std::atomic<std::uint32_t>::is_always_lock_free, "need address-free lock-free atomics");
static_assert(sizeof(Ring) == 192 + kSlots * sizeof(Slot),
              "Ring layout differs from the documented layout on this ABI");

inline std::uint64_t now_ns() {
    timespec ts{};
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return static_cast<std::uint64_t>(ts.tv_sec) * 1000000000ull + static_cast<std::uint64_t>(ts.tv_nsec);
}

class SharedRing {
public:
    static SharedRing create(const std::string& name) {
        ::shm_unlink(name.c_str());                                    // remove a stale segment from a crashed run
        int fd = ::shm_open(name.c_str(), O_CREAT | O_EXCL | O_RDWR, 0600);
        if (fd < 0) throw std::runtime_error("shm_open(create) failed");
        if (::ftruncate(fd, sizeof(Ring)) != 0) {                      // new bytes are zero-filled
            ::close(fd); ::shm_unlink(name.c_str());
            throw std::runtime_error("ftruncate failed");
        }
        Ring* r = map_fd(fd);
        r->hdr.version = kLayoutVersion;
        r->hdr.slots = kSlots;
        r->hdr.slot_size = sizeof(Slot);
        r->head.store(0, std::memory_order_relaxed);
        r->tail.store(0, std::memory_order_relaxed);
        r->hdr.magic.store(kMagic, std::memory_order_release);         // publish: attachers wait for this
        return SharedRing(r, name, true);
    }

    static SharedRing attach(const std::string& name, int timeout_ms = 5000) {
        const auto deadline = std::chrono::steady_clock::now() + std::chrono::milliseconds(timeout_ms);
        for (;;) {
            int fd = ::shm_open(name.c_str(), O_RDWR, 0);
            if (fd >= 0) {
                struct stat st{};
                if (::fstat(fd, &st) == 0 && static_cast<std::size_t>(st.st_size) >= sizeof(Ring)) {
                    Ring* r = map_fd(fd);
                    while (r->hdr.magic.load(std::memory_order_acquire) != kMagic) {
                        if (std::chrono::steady_clock::now() > deadline) {
                            ::munmap(r, sizeof(Ring));
                            throw std::runtime_error("timed out waiting for ring initialization");
                        }
                        std::this_thread::sleep_for(std::chrono::milliseconds(1));
                    }
                    if (r->hdr.version != kLayoutVersion || r->hdr.slots != kSlots ||
                        r->hdr.slot_size != sizeof(Slot)) {
                        ::munmap(r, sizeof(Ring));
                        throw std::runtime_error("layout version mismatch");
                    }
                    return SharedRing(r, name, false);
                }
                ::close(fd);                                           // creator has not sized the segment yet
            }
            if (std::chrono::steady_clock::now() > deadline) throw std::runtime_error("attach timed out");
            std::this_thread::sleep_for(std::chrono::milliseconds(10));
        }
    }

    SharedRing(const SharedRing&) = delete;
    SharedRing& operator=(const SharedRing&) = delete;
    SharedRing(SharedRing&& o) noexcept : r_(o.r_), name_(std::move(o.name_)), owner_(o.owner_) {
        o.r_ = nullptr; o.owner_ = false;
    }
    ~SharedRing() {
        if (r_) ::munmap(r_, sizeof(Ring));
        if (owner_) ::shm_unlink(name_.c_str());                       // creator removes the name
    }

    // Producer: returns nullptr when full. Fill the slot in place, then call publish().
    Slot* acquire_slot() {
        const auto h = r_->head.load(std::memory_order_relaxed);
        const auto t = r_->tail.load(std::memory_order_acquire);
        if (h - t >= kSlots) return nullptr;
        return &r_->slots[h & (kSlots - 1)];
    }
    void publish() {
        r_->head.store(r_->head.load(std::memory_order_relaxed) + 1, std::memory_order_release);
    }

    // Consumer: read in place via peek(), then release the slot with pop().
    const Slot* peek() const {
        const auto t = r_->tail.load(std::memory_order_relaxed);
        const auto h = r_->head.load(std::memory_order_acquire);
        if (t == h) return nullptr;
        return &r_->slots[t & (kSlots - 1)];
    }
    void pop() {
        r_->tail.store(r_->tail.load(std::memory_order_relaxed) + 1, std::memory_order_release);
    }

    void mark_consumer_ready() { r_->hdr.consumer_ready.store(1, std::memory_order_release); }
    bool consumer_ready() const { return r_->hdr.consumer_ready.load(std::memory_order_acquire) != 0; }

private:
    SharedRing(Ring* r, std::string name, bool owner) : r_(r), name_(std::move(name)), owner_(owner) {}
    static Ring* map_fd(int fd) {
        void* p = ::mmap(nullptr, sizeof(Ring), PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
        ::close(fd);                                                   // the mapping stays valid after close
        if (p == MAP_FAILED) throw std::runtime_error("mmap failed");
        return static_cast<Ring*>(p);
    }
    Ring* r_;
    std::string name_;
    bool owner_;
};

}  // namespace rk
```

```cpp
// producer.cpp
#include "shm_ring.hpp"
#include <cstdio>

int main() {
    rk::SharedRing ring = rk::SharedRing::create("/rk_demo_ring");
    for (int i = 0; i < 1000 && !ring.consumer_ready(); ++i)           // handshake instead of a fixed sleep
        std::this_thread::sleep_for(std::chrono::milliseconds(10));
    if (!ring.consumer_ready()) { std::puts("producer: no consumer attached"); return 1; }

    constexpr std::uint32_t kLen = 1024;
    std::uint64_t dropped = 0;
    auto next = std::chrono::steady_clock::now();
    for (std::uint64_t frame = 0; frame < 1000; ++frame) {             // 100 Hz for 10 s
        if (rk::Slot* s = ring.acquire_slot()) {
            s->seq = frame;
            s->stamp_ns = rk::now_ns();
            s->length = kLen;
            for (std::uint32_t i = 0; i < kLen; ++i)
                s->data[i] = static_cast<std::uint8_t>(frame + i);     // verifiable pattern
            ring.publish();
        } else {
            ++dropped;                                                  // consumer too slow: never block the producer
        }
        next += std::chrono::milliseconds(10);
        std::this_thread::sleep_until(next);                            // absolute schedule: no cumulative drift
    }
    std::printf("producer done, dropped=%llu\n", static_cast<unsigned long long>(dropped));
}
```

```cpp
// consumer.cpp
#include "shm_ring.hpp"
#include <algorithm>
#include <cstdio>

int main() {
    rk::SharedRing ring = rk::SharedRing::attach("/rk_demo_ring");
    ring.mark_consumer_ready();

    std::uint64_t expected = 0, gaps = 0, corrupt = 0, count = 0;
    double worst_age_us = 0.0;
    auto last_rx = std::chrono::steady_clock::now();
    while (std::chrono::steady_clock::now() - last_rx < std::chrono::seconds(2)) {
        const rk::Slot* s = ring.peek();
        if (!s) { std::this_thread::sleep_for(std::chrono::microseconds(200)); continue; }
        last_rx = std::chrono::steady_clock::now();

        const double age_us = static_cast<double>(rk::now_ns() - s->stamp_ns) / 1e3;
        worst_age_us = std::max(worst_age_us, age_us);
        if (s->seq != expected) ++gaps;                                 // a jump means frames were dropped
        expected = s->seq + 1;
        for (std::uint32_t i = 0; i < s->length; ++i) {                 // process in place, no copy
            if (s->data[i] != static_cast<std::uint8_t>(s->seq + i)) { ++corrupt; break; }
        }
        ++count;
        ring.pop();                                                     // release the slot to the producer
    }
    std::printf("received=%llu gaps=%llu corrupt=%llu worst_age_us=%.1f\n",
                static_cast<unsigned long long>(count), static_cast<unsigned long long>(gaps),
                static_cast<unsigned long long>(corrupt), worst_age_us);
}
```

```bash
g++ -std=c++17 -O2 -Wall -Wextra -pthread producer.cpp -o producer     # add -lrt on glibc older than 2.34
g++ -std=c++17 -O2 -Wall -Wextra -pthread consumer.cpp -o consumer
./producer &                  # creates /dev/shm/rk_demo_ring and waits for the consumer
./consumer
ls -l /dev/shm/rk_demo_ring   # exists while the producer is alive
```

**Output** (illustrative; the age depends on hardware, kernel scheduling, and the 200 µs polling sleep):

```text
producer done, dropped=0
received=1000 gaps=0 corrupt=0 worst_age_us=<hardware-dependent>
```

Ring sizing follows from the consumer's worst-case stall. To absorb a stall of duration $T_s$ at producer rate $\lambda$ without loss, the capacity must satisfy:

$$N \ge \lceil \lambda T_s \rceil$$

For $\lambda = 100$ Hz and $T_s = 50$ ms, $N \ge 5$, so 8 slots (a power of two) is sufficient. A full ring means a consumer lags by up to $W \approx N / \mu$ (here about 80 ms at $\mu = 100$ Hz), which may be too stale for control data, so a smaller ring or a latest-value slot may fit better.

#### Example: Sharing a NumPy Frame Between Python Processes

```python
import numpy as np
from multiprocessing import Event, Process, shared_memory

SHAPE = (480, 640, 3)
NBYTES = int(np.prod(SHAPE))                      # uint8 pixels

def consumer(name: str, ready, done) -> None:
    shm = shared_memory.SharedMemory(name=name)                       # attach by name
    try:
        frame = np.ndarray(SHAPE, dtype=np.uint8, buffer=shm.buf)     # zero-copy view
        ready.wait(timeout=5.0)
        print("consumer: mean pixel =", float(frame.mean()))
        del frame                                                     # drop the view before closing
    finally:
        shm.close()
        done.set()

if __name__ == "__main__":
    shm = shared_memory.SharedMemory(create=True, size=NBYTES)
    ready, done = Event(), Event()
    worker = Process(target=consumer, args=(shm.name, ready, done))
    worker.start()
    frame = np.ndarray(SHAPE, dtype=np.uint8, buffer=shm.buf)
    frame[:] = 127                                                    # producer writes in place
    ready.set()
    done.wait(timeout=5.0)
    worker.join()
    del frame
    shm.close()
    shm.unlink()                                                      # the creator removes the name
```

**Output**:

```text
consumer: mean pixel = 127.0
```

Notes: closing a segment while a NumPy view still exists raises `BufferError`. Python versions before 3.13 register attached segments with a resource tracker that can unlink or warn about segments in processes not sharing the creator's tracker, and 3.13 added a `track` parameter to control this [version-dependent]. Python code has no portable atomic operations, so use Event or Lock objects, or a native helper, for synchronization rather than hand-rolled counters.

### Synchronization Across Processes

Processes cannot share a `std::mutex`. Options:

| Technique | How | Strength | Weakness |
| --- | --- | --- | --- |
| Lock-free ring or queue | Atomics in shared memory | No lock holder to crash, bounded steps | Layout and protocol complexity |
| Seqlock | Version counter, readers retry | Writer never blocks, readers need no writes | Large payloads cause retries, formally racy payload copy (below) |
| Process-shared mutex | `pthread_mutex_t` with `PTHREAD_PROCESS_SHARED` | Familiar semantics | Owner death leaves a lock held unless robust |
| Robust mutex | Adds `PTHREAD_MUTEX_ROBUST` | Next locker receives `EOWNERDEAD` and can repair state | Repair logic is application-specific |
| POSIX semaphore | `sem_init` with `pshared` in shared memory, or named `sem_open` | Counting and wake-up combined | Crash leaks a held count |

**Process-shared robust mutex with priority inheritance** (C):

```c
#include <errno.h>
#include <pthread.h>
#include <stdint.h>

typedef struct {
    pthread_mutex_t lock;
    double q[6];
    uint64_t version;
} shared_state;

void repair_state(shared_state *s);        /* application-specific: restore invariants */

int init_shared_mutex(pthread_mutex_t *m) {
    pthread_mutexattr_t a;
    pthread_mutexattr_init(&a);
    pthread_mutexattr_setpshared(&a, PTHREAD_PROCESS_SHARED);
    pthread_mutexattr_setrobust(&a, PTHREAD_MUTEX_ROBUST);
    pthread_mutexattr_setprotocol(&a, PTHREAD_PRIO_INHERIT);   /* bounds priority inversion on RT kernels */
    int rc = pthread_mutex_init(m, &a);
    pthread_mutexattr_destroy(&a);
    return rc;
}

int lock_state(shared_state *s) {
    int rc = pthread_mutex_lock(&s->lock);
    if (rc == EOWNERDEAD) {                 /* previous owner died while holding the lock */
        repair_state(s);
        pthread_mutex_consistent(&s->lock); /* without this, the mutex becomes unrecoverable */
        rc = 0;
    }
    return rc;                              /* ENOTRECOVERABLE if a prior owner never marked it consistent */
}
```

**Seqlock for a latest-value slot** (single writer, many readers). The reader needs no writes, so it may map the segment `PROT_READ`:

```cpp
#include <atomic>
#include <cstdint>
#include <cstring>

struct JointState { double stamp_s; double q[6]; double dq[6]; };      // trivially copyable
struct SeqSlot { std::atomic<std::uint32_t> seq; JointState data; };

void seq_write(SeqSlot& s, const JointState& v) {                      // single writer
    const auto q = s.seq.load(std::memory_order_relaxed);
    s.seq.store(q + 1, std::memory_order_relaxed);                     // odd value: write in progress
    std::atomic_thread_fence(std::memory_order_release);
    std::memcpy(&s.data, &v, sizeof v);
    s.seq.store(q + 2, std::memory_order_release);                     // even value: stable
}

bool seq_read(const SeqSlot& s, JointState& out) {                     // caller retries on false
    const auto q1 = s.seq.load(std::memory_order_acquire);
    if (q1 & 1u) return false;
    std::memcpy(&out, &s.data, sizeof out);
    std::atomic_thread_fence(std::memory_order_acquire);
    return s.seq.load(std::memory_order_relaxed) == q1;
}
```

The payload `memcpy` concurrent with a writer is formally a data race under the C++ memory model, even though the retry check discards torn reads. This pattern is common in practice for trivially copyable payloads, and strictly conforming variants copy through relaxed atomic accesses [Inference: compiler and platform dependent, so validate on your target]. If a writer crashes mid-write, the sequence stays odd forever, so readers need a timeout or a separate heartbeat to detect a dead writer.

**Memory ordering across CPUs:** code that works on x86 (strong ordering) can fail on ARM (weaker ordering) if it relies on plain loads and stores. Use `std::atomic` with explicit orders in native code, and avoid hand-written synchronization in interpreted languages that offer no ordering guarantees.

### Notification and Wake-Up

Data in shared memory does not tell a consumer that it is ready. Options:

| Mechanism | CPU cost while idle | Wake-up latency class [Inference: system-dependent] | Notes |
| --- | --- | --- | --- |
| Busy-wait (spin) on a counter | A full core | Lowest | Only on dedicated, isolated cores |
| Sleep-poll (`sleep` loop) | Low | Up to the sleep period | Simplest; period bounds latency and CPU |
| Futex on a shared word | Near zero | Low to moderate | Linux primitive underlying pthread locks. Do **not** use the `FUTEX_PRIVATE_FLAG` across processes |
| Process-shared semaphore or condition variable | Near zero | Low to moderate | Needs robust handling after crashes |
| `eventfd` | Near zero | Low to moderate | Pass the descriptor over a Unix socket with `SCM_RIGHTS`. Integrates with `poll`/`epoll` |
| Pipe or Unix-socket "doorbell" | Near zero | Moderate | Send one byte per batch, keep payload in shared memory |

A **hybrid** is common: spin briefly (microseconds), then block. Batching (one doorbell per batch of frames) reduces wake-up overhead. Coalesce wake-ups when the consumer is already running.

### Lock-Free Pools, Loans, and Reference Counting

For multiple subscribers sharing large, variable-lifetime payloads, a ring is not enough. The usual design is a **pool of fixed-size chunks** in shared memory with a lock-free free list, plus per-subscriber queues that carry small handles (chunk index or offset).

#### Loan-and-Publish Lifecycle

```mermaid
sequenceDiagram
    participant P as Publisher
    participant M as Shared pool and queues
    participant S1 as Subscriber 1
    participant S2 as Subscriber 2
    P->>M: loan chunk (pop from free list)
    P->>M: fill payload in place
    P->>M: publish: refcount = 2, enqueue handle to each subscriber queue
    M-->>S1: handle (offset and length), no payload copy
    M-->>S2: handle (offset and length), no payload copy
    S1->>M: read in place, then release (refcount 2 to 1)
    S2->>M: read in place, then release (refcount 1 to 0)
    M->>M: refcount 0, chunk returns to the free list
    Note over P,S2: Holders that crash leak references unless a lease or watchdog reclaims them
```

Design rules:

- **Immutability after publish:** once a chunk is published, nobody writes to it until its reference count returns to zero.
- **Handles, not pointers:** queues carry a chunk index or byte offset, valid in every process.
- **Bounded everything:** every queue has a depth, and the pool has a fixed number of chunks.
- **Ownership states:** a chunk is `FREE`, `LOANED` (writer filling), `PUBLISHED` (readers holding), then back to `FREE`.

#### Pool Sizing

Let $H_{\text{pub}}$ be the publisher's history depth (chunks it keeps for late joiners), $Q_i$ the queue depth of subscriber $i$, and 1 the chunk the publisher currently has on loan. A conservative requirement for never exhausting the pool:

$$P \ge H_{\text{pub}} + \sum_{i=1}^{k} Q_i + 1$$

[Inference: this is a conservative design rule, not a universal formula; subscribers holding chunks while processing add to it.] With $H_{\text{pub}} = 1$, three subscribers of depth 2, and the loaned chunk, $P \ge 1 + 6 + 1 = 8$. The memory footprint is $M = P \cdot s_{\text{chunk}}$. For 1080p RGB frames at $s_{\text{chunk}} = 6{,}220{,}800$ bytes and $P = 8$, $M \approx 49.8$ MB. That nearly fills the 64 MB default shared-memory size that Docker applies to a container's `/dev/shm`, so a second camera would exhaust it.

#### Lock-Free Free List with ABA Protection

A lock-free stack ("Treiber stack") that pops the head and pushes it back can suffer the **ABA problem**: a thread reads head `A`, other threads pop `A`, pop `B`, push `A`, and the first thread's compare-and-swap (CAS) succeeds on a changed list. Packing a version tag next to the index defeats this. Store `[tag:32 | index:32]` in one 64-bit atomic and increment the tag on every update.

```cpp
#include <atomic>
#include <cstdint>

constexpr std::uint32_t kMaxChunks = 64;

class ChunkFreeList {                                   // lives inside the shared segment
public:
    static constexpr std::uint32_t kNil = 0xFFFFFFFFu;

    void init(std::uint32_t n) {                        // call once, before other processes use it
        for (std::uint32_t i = 0; i < n; ++i)
            next_[i].store(i + 1 < n ? i + 1 : kNil, std::memory_order_relaxed);
        head_.store(pack(0, n ? 0u : kNil), std::memory_order_release);
    }
    std::uint32_t pop() {                               // returns kNil when the pool is exhausted
        auto old = head_.load(std::memory_order_acquire);
        for (;;) {
            const auto idx = index(old);
            if (idx == kNil) return kNil;
            const auto nxt = next_[idx].load(std::memory_order_relaxed);
            if (head_.compare_exchange_weak(old, pack(tag(old) + 1, nxt),
                                            std::memory_order_acq_rel, std::memory_order_acquire))
                return idx;                             // on failure, `old` is refreshed and we retry
        }
    }
    void push(std::uint32_t idx) {
        auto old = head_.load(std::memory_order_relaxed);
        do {
            next_[idx].store(index(old), std::memory_order_relaxed);
        } while (!head_.compare_exchange_weak(old, pack(tag(old) + 1, idx),
                                              std::memory_order_release, std::memory_order_relaxed));
    }
private:
    static constexpr std::uint64_t pack(std::uint32_t t, std::uint32_t i) {
        return (static_cast<std::uint64_t>(t) << 32) | i;
    }
    static constexpr std::uint32_t index(std::uint64_t v) { return static_cast<std::uint32_t>(v & 0xFFFFFFFFu); }
    static constexpr std::uint32_t tag(std::uint64_t v) { return static_cast<std::uint32_t>(v >> 32); }

    std::atomic<std::uint64_t> head_;
    std::atomic<std::uint32_t> next_[kMaxChunks];
};
static_assert(std::atomic<std::uint64_t>::is_always_lock_free);
```

A chunk popped by a process that then crashes is lost. Practical systems add a per-chunk owner or lease field, process heartbeats, and a supervisor that reclaims chunks held by dead processes. This is why many production designs include a central manager process.

#### Existing Libraries and Frameworks

| Technology | Role | Notes |
| --- | --- | --- |
| Eclipse iceoryx | Zero-copy shared-memory middleware with loan-and-publish, pools, and pub/sub or request/response | The original design uses a central daemon ("RouDi") to manage memory pools and discovery. iceoryx2 is a newer rewrite with a different architecture that its documentation describes as daemon-less [Unverified: check the documentation for your version] |
| Boost.Interprocess | C++ shared-memory segments, offset pointers, STL-like containers with segment allocators, named synchronization | General building block; no pub/sub semantics |
| Cyclone DDS shared-memory transport | Zero-copy for fixed-size types, via iceoryx integration | Requires a compatible configuration and iceoryx runtime [version-dependent] |
| Fast DDS shared-memory transport and data-sharing delivery | The shared-memory transport still serializes into a shared segment. Data-sharing delivery achieves zero-copy for plain (fixed-size, bounded) types | Behavior is version-dependent |
| ROS 2 loaned messages | `rclcpp` publishers can borrow a message buffer owned by the middleware, fill it, and publish without a serialization copy | Needs middleware support and loan-capable (fixed-size) types; otherwise falls back to ordinary allocation [version-dependent] |
| Aeron IPC | Low-latency messaging whose IPC channel uses memory-mapped log buffers | JVM/C/C++ clients |
| Cap'n Proto, FlatBuffers | Serialization formats readable in place from a buffer | Pair with memory-mapped files or shared memory for zero-copy reads |

**ROS 2 loaned-message publishing** (C++):

```cpp
// inside a node with pub_ of type rclcpp::Publisher<MyFixedSizeMsg>::SharedPtr
if (pub_->can_loan_messages()) {
  auto loaned = pub_->borrow_loaned_message();       // buffer owned by the middleware (shared memory)
  loaned.get().stamp_ns = now_ns;
  loaned.get().value = 1.5;                          // fill in place
  pub_->publish(std::move(loaned));                  // hand the buffer back to the middleware
} else {
  MyFixedSizeMsg msg;                                // ordinary path: serialization and copy
  msg.stamp_ns = now_ns;
  msg.value = 1.5;
  pub_->publish(msg);
}
```

True zero-copy generally requires **fixed-size message types** (no unbounded strings or sequences), because the middleware must know the size to carve a chunk from a pool. Whether a given type, QoS, and RMW (ROS middleware layer) combination qualifies depends on the distribution and configuration.

### Lifecycle, Naming, and Cleanup

- **Naming convention:** include a project and instance identifier (`/rk_<robot>_<channel>`), and keep names short for macOS.
- **Creator unlinks:** the owning process calls `shm_unlink` on clean shutdown. After unlinking, existing mappings continue to work.
- **Crash leftovers:** stale `/dev/shm` files survive crashes. A creator should unlink before creating, as the example above does. Attachers should verify a **generation or instance ID** in the header to avoid attaching to a stale segment from a previous run.
- **Anonymous alternatives:** `memfd_create` plus descriptor passing avoids global names entirely, and the memory disappears when the last descriptor and mapping close.
- **Service managers:** a systemd unit with `RuntimeDirectory=` or similar can clean up per-service files [Inference: depends on configuration].
- **Heartbeat and owner liveness:** keep a heartbeat counter and the producer's PID in the header so consumers detect a dead producer and stop trusting stale data.
- **Versioning:** reject unknown layout versions loudly instead of misreading memory.

### Containers, Namespaces, and Platform Notes

- A container's `/dev/shm` is a separate tmpfs by default. Docker's default size is 64 MB, which large frames exhaust quickly. Raise it with `--shm-size`, or share the host's IPC namespace with `--ipc=host` or `--ipc=container:<name>` (this widens the trust boundary).
- Two containers can share POSIX shared memory only if they see the same tmpfs, either via a shared volume mounted at the same path or a shared `/dev/shm`. In Kubernetes, an `emptyDir` volume with `medium: Memory` is a common way to size and share a memory-backed volume between containers in one pod [version-dependent].
- IPC namespaces separate System V objects and POSIX message queues. POSIX shared memory on Linux is file-based, so visibility follows mount visibility.
- Shared memory consumes the container's memory limit, so an out-of-memory kill can follow oversized pools.
- Windows named mappings use `Local\` (session) or `Global\` (system-wide, privilege-dependent) prefixes.

### Real-Time and Performance Considerations

- **Prefault and lock memory:** touch all pages at startup (or `MAP_POPULATE`), then `mlock`/`mlockall` so page faults cannot occur in the control loop.
- **Avoid blocking:** use lock-free structures or priority-inheritance mutexes in real-time paths. Avoid heap allocation after startup.
- **Pin and isolate:** set CPU affinity for producers and consumers, isolate cores for spinning waiters, and keep communicating threads on the same NUMA node and, ideally, sharing a last-level cache.
- **Run-time kernel:** a real-time kernel (PREEMPT_RT) and real-time scheduling policies reduce wake-up jitter [system-dependent].
- **Measure tails:** record per-message age (receive time minus source timestamp, using a clock common to both processes, such as `CLOCK_MONOTONIC` on one host) and report p99 and maximum, not only the mean.
- **Payload alignment:** align buffers to cache lines (and SIMD or DMA requirements) so consumers can process data without extra copies.
- **Device-to-device paths:** for camera-to-GPU or encoder pipelines, DMA-BUF descriptors and pinned or device memory sharing can avoid CPU copies entirely, but follow driver-specific rules.
- **Zero-copy limits:** very small messages (tens of bytes) are usually cheaper to copy than to manage handles, reference counts, and cache-line ownership for.
- **Safety:** treat shared memory as a data plane. Emergency stop, current limits, and watchdogs belong in firmware or hardware independent of any process or memory region that software can corrupt.

### Security and Fault Containment

- **Permissions:** create segments with a restrictive mode (`0600` or `0660` with a dedicated group) and mind the process `umask`. Any process with access can read and write the data.
- **Treat shared contents as untrusted** whenever writers are less trusted than readers: bounds-check every index and length before use, never trust sizes read from the segment, and **read each shared field once** into a local variable before validating it (otherwise a concurrent writer can change it between check and use, a time-of-check/time-of-use "double fetch" bug).
- **Read-only mappings:** a consumer that only reads (seqlock or broadcast designs) can map the segment `PROT_READ`, and the MMU then prevents it from corrupting the data. A ring that needs a consumer-written `tail` counter needs a writable page for that counter, so place consumer-written state on its own page.
- **Prevent truncation attacks:** a peer that shrinks the backing object causes `SIGBUS` in other mappers. On Linux, `memfd` sealing (`F_SEAL_SHRINK`, `F_SEAL_GROW`) prevents resizing after setup.
- **Shared fate for data:** a crashing writer can leave a half-written chunk or a held lock. Design readers to survive it (sequence checks, checksums for critical records, robust mutexes, heartbeats).
- **Isolation trade-off:** a memory-corrupting bug in one process can silently damage data consumed by others, and cannot be contained by process boundaries alone. Separate safety-relevant functions from the shared data path.

### Comparison with Host-Local Alternatives

| Mechanism | Payload copies [Inference: typical] | Kernel involved per message | Message framing | Built-in synchronization | Typical use |
| --- | --- | --- | --- | --- | --- |
| Pipe or FIFO | 2 | Yes | Byte stream | Blocking I/O | Simple tools, small commands |
| Unix domain socket | 2 | Yes | Datagram preserves boundaries, stream does not | Blocking I/O, `poll`/`epoll` | Control messages, descriptor passing |
| Loopback TCP | 2 plus protocol processing | Yes | Byte stream | Yes | Code that may later run across a network |
| POSIX message queue | 2 | Yes | Preserves boundaries and priorities | Blocking, bounded by system limits | Small real-time messages |
| Shared memory | 0 beyond the writer's own write | Not for data (notification may need it) | None, you define it | None, you build it | Bulk data, high rates |
| Memory-mapped file | 0 (page cache) | Not for data | None | None | Sharing plus persistence, recording |
| Messaging library over `ipc`/`inproc` | 1 to 2 for `ipc`, 0 to 1 for `inproc` | `ipc`: yes. `inproc`: no | Messages | Yes | Structured messaging inside one host or process |
| DDS or ROS 2 over loopback UDP | 2 or more plus serialization | Yes | Typed messages | QoS policies | Standard robot middleware |

### Choosing a Mechanism

```mermaid
flowchart TD
    A["Need to move data between components on one host"] --> B{"Same process?"}
    B -- "Yes" --> C{"Large payload or high rate?"}
    C -- "No" --> D["Mutex + condvar queue or channel, pass by value or move"]
    C -- "Yes" --> E["Move unique ownership or share immutable pointer, SPSC ring on real-time paths"]
    B -- "No" --> F{"Payload larger than a few KB or rate above about 1 kHz?"}
    F -- "No" --> G["Unix domain socket or message queue, or a messaging library over ipc"]
    F -- "Yes" --> H{"Several subscribers and managed buffer lifetime?"}
    H -- "No" --> I["Raw shared-memory SPSC ring or seqlock latest-value slot"]
    H -- "Yes" --> J["Pool with loan and refcount: iceoryx, DDS data sharing, ROS 2 loaned messages"]
    D --> K["Add: bounded queues, drop policy, sequence numbers, timestamps"]
    E --> K
    G --> K
    I --> L["Add: layout contract, version check, heartbeat, crash recovery, cleanup"]
    J --> L
```

The numeric thresholds are rules of thumb [Inference]. Validate with measurements for your payload sizes and hardware.

### Testing and Debugging

**Test matrix for shared-memory code:**

| Test | What it catches |
| --- | --- |
| Producer and consumer integrity check (pattern plus sequence number, as in the example) | Torn reads, ordering bugs, lost or duplicated frames |
| `kill -9` the producer mid-write and the consumer mid-read, then restart | Stuck locks, odd seqlock counters, leaked chunks, stale segments |
| Start counters near the wrap-around value | Index and difference arithmetic errors |
| Slow, stalled, and bursty consumers | Drop policy, back-pressure, staleness |
| Attach before create, attach to a stale segment, version mismatch | Handshake and validation logic |
| Many attach/detach cycles and long soak runs | Leaks of segments, descriptors, or chunks |
| Run on ARM and on x86 | Memory-ordering assumptions |
| Run inside the target container configuration | `/dev/shm` size, permissions, namespace sharing |
| Run under CPU stress and affinity changes | Tail latency and wake-up behavior |

**Tooling:**

| Tool | Use |
| --- | --- |
| `ls -l /dev/shm`, `df -h /dev/shm`, `ipcs -m` | Inspect POSIX and System V segments and tmpfs usage |
| `/proc/<pid>/maps`, `pmap <pid>` | See mappings per process |
| `lsof`, `fuser` | Which processes hold a segment open |
| `strace -e trace=memfd_create,openat,mmap,futex` | Trace mapping and wake-up calls |
| ThreadSanitizer | Data races between threads in one process. It does not track synchronization that happens through memory shared across processes [Inference], so rely on stress tests there |
| `perf c2c`, `perf stat` | Detect false sharing and cache-miss behavior |
| AddressSanitizer, UBSan | Out-of-bounds offsets and undefined behavior in the native side |
| Latency histograms | Track p50, p99, and maximum message age over long runs |

### Common Pitfalls

- **Raw pointers in shared memory:** valid in one process only. Use offsets and a base address.
- **Non-trivial C++ types in shared memory:** `std::string`, `std::vector`, virtual classes, and `std::shared_ptr` contain process-local pointers.
- **Missing layout contract:** no magic, version, size, or endianness check leads to silent corruption after a rebuild or platform change.
- **Publishing before initialization completes:** set the magic or ready flag last with release ordering, and check `fstat` size before mapping.
- **Counters sharing a cache line:** false sharing inflates latency. Align independently written fields.
- **Weak memory ordering:** relaxed or plain accesses work on x86 by accident and fail on ARM. Use acquire/release pairs.
- **Writing to a chunk after publishing it:** violates the immutability rule and corrupts readers.
- **Reference-count leaks after crashes:** without leases or a supervisor, the pool slowly drains.
- **Stale segments:** a crashed run leaves `/dev/shm` files, and a new attacher may bind to old data. Use a generation ID.
- **`/dev/shm` too small in containers:** allocation fails with `SIGBUS` or `ENOSPC` when memory is touched.
- **Unbounded or oversized queues:** large depths create stale data and large memory footprints. Size from the staleness and pool formulas.
- **Spinning without isolation:** busy-waiting on shared cores wastes CPU and increases jitter for other tasks.
- **Using `FUTEX_PRIVATE_FLAG` across processes:** private futexes do not work between processes.
- **Python views outliving the segment:** closing shared memory with live NumPy views raises `BufferError`, and unlinking too early or too late leaks or breaks attachers.
- **Assuming zero-copy is free:** cache misses, NUMA distance, and notification latency still apply, and tiny messages are often cheaper to copy.
- **Clock mismatch:** timestamps from different clock domains (monotonic versus wall-clock) or different hosts are not comparable.
- **Fork after mapping:** a forked child shares the mapping, locks, and thread state. Reinitialize synchronization objects deliberately.
- **Trusting writers:** unvalidated indices and lengths read from shared memory become out-of-bounds accesses.

**Key Points**:

- Intra-process communication is cheap but requires disciplined synchronization. Prefer ownership transfer, immutable sharing, and bounded lock-free queues over shared mutable state.
- Shared-memory IPC maps the same physical pages into several processes. Data must be position-independent (offsets), fixed-layout, trivially copyable, and versioned.
- Zero-copy separates the data path from the control path: bytes are written once, and small handles carry ownership and notification.
- Reduce the traffic estimate from $(1+3k)Sf$ to $(1+k)Sf$ and eliminate serialization, but budget for notification and wake-up latency, which often dominate small messages.
- Bound every queue and pool, derive sizes from stall duration, subscriber count, and message size, and choose an explicit drop or conflation policy.
- Plan for process death: robust mutexes, sequence counters, heartbeats, leases, generation IDs, and cleanup.
- Containers, permissions, and `/dev/shm` sizing are part of the design, not deployment afterthoughts.
- Use proven building blocks (SPSC rings, seqlocks, pool middleware, DDS data sharing, ROS 2 loaned messages) before inventing a new protocol, and keep safety functions independent of any shared-memory data path.

**Conclusion**: Intra-process and shared-memory communication give robotic systems the lowest-latency, highest-throughput path for bulk sensor and state data on one host. They remove copies and serialization by handing around descriptors instead of payloads. They also shift responsibility to the designer: define the memory layout and ownership rules, choose memory orderings carefully, bound every queue, handle crashes and stale state, and verify behavior on the real hardware, operating system, and container configuration. Systems that do this well keep a small, well-tested shared-memory core for the data that justifies it and use messaging middleware for everything else.

**Related Topics**:

- C++ memory model, atomics, and lock-free algorithm verification
- Seqlocks, RCU, and triple-buffering for latest-value data
- Eclipse iceoryx and iceoryx2 architecture: pools, loans, and discovery
- ROS 2 composition, executors, and intra-process communication QoS
- DDS shared-memory transports and data-sharing delivery
- Real-time Linux: PREEMPT_RT, CPU isolation, `mlockall`, and latency measurement
- DMA-BUF, V4L2, and GPU interop for camera and accelerator pipelines
- Zero-copy serialization formats (FlatBuffers, Cap'n Proto) with memory-mapped files
- Crash-consistent shared-memory designs: leases, watchdogs, and recovery protocols
- Container and Kubernetes IPC namespaces, `/dev/shm`, and memory-backed volumes