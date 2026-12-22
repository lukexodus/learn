## Memory Safety and Resource Management


### Introduction

**Memory safety** is the property that a program only accesses memory it is entitled to access, in ways consistent with the type and lifetime of that memory. A memory-safe program has no out-of-bounds reads or writes, no use of freed memory, no use of uninitialized memory, and no data races on shared mutable state. **Resource management** generalizes the idea beyond memory: every acquired resource (heap blocks, file descriptors, sockets, mutexes, GPU buffers, device handles, motor enable lines) must be released exactly once, at the right time, even when errors occur.

In robotics, these properties carry unusual weight:

- **Physical consequences.** A corrupted setpoint or a stale pointer to a sensor buffer can command an actuator incorrectly. Memory errors are therefore potentially safety-relevant, not only availability problems.
- **Long-running operation.** Robots run for days or months, so a small leak or fragmentation pattern that is harmless in a script eventually exhausts memory.
- **Real-time constraints.** Allocation, page faults, and garbage-collection pauses introduce latency and jitter that can break control deadlines.
- **Constrained and mixed environments.** Firmware on microcontrollers, C++ control code, Python orchestration, and GPU pipelines each have different memory models and failure modes.
- **Security.** Networked robots expose parsers (message deserializers, fieldbus gateways, web interfaces) where memory-corruption bugs can become remote-code-execution vulnerabilities.

**Key Points**

- Many serious defects in C and C++ code bases are memory-safety defects. [Unverified] Published industry analyses report that a large share (often cited as roughly half or more) of severe vulnerabilities in some large C/C++ code bases fall into this category, and the exact proportion varies by project and study.
- Safety can be achieved by **language design** (ownership, bounds checking, garbage collection), by **disciplined idioms** (RAII, smart pointers, static allocation), and by **tooling** (sanitizers, static analysis, fuzzing).
- Real-time code needs memory that is **bounded and predictable**, which often rules out general-purpose heap allocation inside the control loop regardless of language.

---

### Classes of Memory and Resource Errors

| Error class | Description | Typical robotics manifestation |
| --- | --- | --- |
| **Buffer overflow / out-of-bounds access** | Reading or writing past the end of an allocation | Malformed network packet overwrites adjacent control state |
| **Use-after-free** | Accessing memory after it was released | Callback uses a sensor message buffer that the driver already recycled |
| **Double free** | Releasing the same allocation twice | Heap corruption after an error-handling path frees a buffer twice |
| **Dangling pointer or reference** | Reference outliving its referent | Pointer to a stack-allocated transform stored in a long-lived object |
| **Uninitialized read** | Using memory before assigning it | Garbage velocity command on the first control cycle |
| **Memory leak** | Allocation never released | Per-message allocation in a perception callback grows RSS over days |
| **Resource leak** | Handle, descriptor, or lock never released | File descriptors exhausted by repeated reconnects to a camera |
| **Data race** | Unsynchronized concurrent access with at least one write | Torn read of a multi-field pose structure |
| **Integer overflow leading to bad size** | Arithmetic wraps and produces an undersized allocation | Point-cloud width times height overflows a 32-bit size |
| **Stack overflow** | Excessive recursion or large stack buffers | Deep recursive planner crashes a thread with a small stack |
| **Fragmentation** | Free memory exists but not in usable contiguous blocks | Large allocation fails after weeks of mixed-size allocations |
| **Type confusion** | Interpreting memory as the wrong type | Wrong message type cast after a version mismatch |

Spatial safety (bounds) and temporal safety (lifetimes) are the two principal dimensions. Most defects in the table violate one or the other.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" font-family="sans-serif" font-size="13">
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold">Memory Safety Dimensions (svg_diagram)</text>
<rect x="30" y="40" width="280" height="130" fill="#e8f0fe" stroke="#3c5a99" />
<text x="170" y="62" text-anchor="middle" font-weight="bold">Spatial Safety</text>
<text x="170" y="88" text-anchor="middle">Out-of-bounds reads and writes</text>
<text x="170" y="110" text-anchor="middle">Buffer overflow</text>
<text x="170" y="132" text-anchor="middle">Bad pointer arithmetic</text>
<text x="170" y="154" text-anchor="middle">Type confusion</text>
<rect x="330" y="40" width="280" height="130" fill="#fde7f3" stroke="#a02060" />
<text x="470" y="62" text-anchor="middle" font-weight="bold">Temporal Safety</text>
<text x="470" y="88" text-anchor="middle">Use-after-free</text>
<text x="470" y="110" text-anchor="middle">Double free</text>
<text x="470" y="132" text-anchor="middle">Dangling references</text>
<text x="470" y="154" text-anchor="middle">Leaks and uninitialized use</text>
<rect x="30" y="190" width="580" height="90" fill="#e6f4ea" stroke="#2e7d32" />
<text x="320" y="212" text-anchor="middle" font-weight="bold">Thread Safety (cross-cutting)</text>
<text x="320" y="238" text-anchor="middle">Data races turn otherwise valid accesses into undefined behavior</text>
<text x="320" y="258" text-anchor="middle">when memory is shared between threads without synchronization</text>
</svg>

---

### Memory Layout and Lifetimes

A process typically organizes memory into regions with different lifetime rules:

| Region | Lifetime | Allocation cost | Notes |
| --- | --- | --- | --- |
| **Static / global** | Whole program | None at runtime | Fixed size; ideal for real-time buffers |
| **Stack** | Scope of a function call | Very low (pointer adjustment) | Limited size; dangling if address escapes |
| **Heap** | Until explicitly released (or collected) | Variable, may take locks, may call the kernel | Risk of fragmentation and non-deterministic latency |
| **Memory-mapped / shared memory** | Until unmapped | Setup cost, then direct access | Used for zero-copy sensor transport and IPC |
| **Device or GPU memory** | Until freed through a driver API | Driver-dependent | Separate address space; needs explicit transfers |

A **lifetime** is the span during which a reference to an object is valid. Memory safety is largely the discipline of ensuring that no reference outlives its referent and that no two references violate aliasing rules (for example, a writer and any other accessor existing simultaneously).

---

### Approaches to Memory Management

```mermaid
flowchart TD
    A[Memory management strategies] --> B[Manual]
    A --> C[Scope-based / RAII]
    A --> D[Ownership and borrowing]
    A --> E[Reference counting]
    A --> F[Tracing garbage collection]
    A --> G[Static and pool allocation]
    B --> B1[C malloc/free]
    C --> C1[C++ destructors, smart pointers]
    D --> D1[Rust compile-time checked]
    E --> E1[shared_ptr, Python refcount, Swift ARC]
    F --> F1[Java, Go, C#, Python cycle collector]
    G --> G1[Fixed buffers, arenas, object pools]
```

| Strategy | Safety mechanism | Determinism | Typical cost |
| --- | --- | --- | --- |
| **Manual** (`malloc`/`free`) | Programmer discipline only | High (if you avoid the heap in hot paths) | Highest defect risk |
| **RAII / scope-based** | Destructors run automatically at scope exit | High | Low; requires consistent idioms |
| **Ownership and borrowing** (Rust) | Compile-time checking of lifetimes and aliasing | High | Learning curve; some patterns need `unsafe` |
| **Reference counting** | Object freed when the count reaches zero | Mostly predictable; the final release can trigger a cascade | Counter updates (atomic when shared across threads); cycles leak |
| **Tracing GC** | Runtime finds unreachable objects | Pauses vary by collector and configuration | Throughput and memory overhead |
| **Static, pool, arena allocation** | Allocation sizes fixed at design time | Highest | Requires capacity planning |

Pause characteristics of garbage collectors differ widely between runtimes and versions, so any latency claim needs measurement on the target.

---

### C and Manual Memory Management

C provides no bounds checking and no automatic cleanup. Common safe-coding measures:

- Always pair size with pointer (pass `(ptr, len)` or a struct containing both).
- Check the result of every allocation and every size computation.
- Use bounded functions and validate lengths from external sources before use.
- Centralize cleanup with a single exit path.

**Example** (unsafe versus safer parsing of a received packet)

```c
#include <stdint.h>
#include <string.h>
#include <stddef.h>

#define MAX_PAYLOAD 256

typedef struct {
    uint8_t  type;
    uint16_t length;
    uint8_t  payload[MAX_PAYLOAD];
} Packet;

// UNSAFE: trusts the length field supplied by the sender
void parse_unsafe(const uint8_t *buf, Packet *out) {
    out->type   = buf[0];
    out->length = (uint16_t)(buf[1] | (buf[2] << 8));
    memcpy(out->payload, buf + 3, out->length);   // overflow if length > 256
}

// SAFER: validates every length against both input size and destination capacity
int parse_safe(const uint8_t *buf, size_t buf_len, Packet *out) {
    if (buf == NULL || out == NULL || buf_len < 3) return -1;

    uint16_t len = (uint16_t)(buf[1] | (buf[2] << 8));
    if (len > MAX_PAYLOAD)          return -2;    // exceeds destination
    if ((size_t)len > buf_len - 3)  return -3;    // exceeds received data

    out->type   = buf[0];
    out->length = len;
    memcpy(out->payload, buf + 3, len);
    return 0;
}
```

The expression `buf_len - 3` is safe only because `buf_len < 3` was rejected first. Subtraction on unsigned types silently wraps, which is a classic source of size-check bypasses.

**Single-exit cleanup idiom in C**

```c
int load_calibration(const char *path, float **out_matrix, size_t *out_n) {
    int rc = -1;
    FILE *f = NULL;
    float *m = NULL;

    f = fopen(path, "rb");
    if (!f) goto done;

    size_t n = 0;
    if (fread(&n, sizeof n, 1, f) != 1) goto done;
    if (n == 0 || n > 1024) goto done;            // sanity bound

    m = malloc(n * sizeof *m);                    // n bounded above, so no overflow here
    if (!m) goto done;
    if (fread(m, sizeof *m, n, f) != n) goto done;

    *out_matrix = m; m = NULL;                    // transfer ownership to the caller
    *out_n = n;
    rc = 0;

done:
    free(m);                                      // free(NULL) is a defined no-op
    if (f) fclose(f);
    return rc;
}
```

---

### C++ and RAII

**RAII (Resource Acquisition Is Initialization)** ties a resource's lifetime to an object's lifetime: the constructor acquires, the destructor releases, and stack unwinding guarantees the destructor runs on every exit path, including exceptions. This is the central idiom of safe C++.

#### Smart Pointers

| Type | Ownership | Overhead | Use |
| --- | --- | --- | --- |
| `std::unique_ptr<T>` | Exclusive | Typically none beyond the raw pointer (with the default deleter) | Default choice for owning heap objects |
| `std::shared_ptr<T>` | Shared, reference counted | Control block plus atomic counter operations | Genuinely shared lifetime |
| `std::weak_ptr<T>` | Non-owning observer of a `shared_ptr` | Control block access | Break cycles; caches; callbacks that must not extend lifetime |
| Raw pointer / reference | Non-owning | None | Borrowed access where the owner is known to outlive it |

**Example**

```cpp
#include <memory>
#include <vector>
#include <stdexcept>
#include <cstdio>

// RAII wrapper for a C resource (file handle)
class File {
public:
    explicit File(const char* path, const char* mode) : f_(std::fopen(path, mode)) {
        if (!f_) throw std::runtime_error("open failed");
    }
    ~File() { if (f_) std::fclose(f_); }

    File(const File&) = delete;                      // non-copyable
    File& operator=(const File&) = delete;
    File(File&& o) noexcept : f_(o.f_) { o.f_ = nullptr; }   // movable
    File& operator=(File&& o) noexcept {
        if (this != &o) { if (f_) std::fclose(f_); f_ = o.f_; o.f_ = nullptr; }
        return *this;
    }

    std::FILE* get() const { return f_; }
private:
    std::FILE* f_;
};

// Owning container, no manual new/delete
struct Waypoint { double x, y, yaw; };

class Route {
public:
    void add(Waypoint w) { pts_.push_back(w); }
    const Waypoint& at(size_t i) const { return pts_.at(i); }   // bounds-checked access
private:
    std::vector<Waypoint> pts_;
};

std::unique_ptr<Route> make_route() {
    auto r = std::make_unique<Route>();
    r->add({0, 0, 0});
    return r;                                        // ownership moves to the caller
}
```

Design rules that follow from RAII:

- Follow the **Rule of Zero**: prefer members that manage themselves (`std::vector`, `std::unique_ptr`) so no custom destructor or copy operations are needed.
- If a class manages a raw resource, follow the **Rule of Five** (destructor, copy and move constructors, copy and move assignment), or delete the operations that make no sense.
- Prefer `std::make_unique` and `std::make_shared` to bare `new`.
- Use `std::span` (C++20) or a pointer-plus-length pair for non-owning views of contiguous data, and `std::string_view` for read-only strings.
- Prefer `.at()` or explicit checks at trust boundaries, and note that `operator[]` performs no bounds check on standard containers.
- Do not store raw pointers or references to elements of a `std::vector` across operations that may reallocate it. Reallocation invalidates them.

#### Dangling Reference Example

```cpp
#include <string>
#include <string_view>

std::string_view bad() {
    std::string s = "robot_1";
    return s;                    // string_view into a destroyed local: dangling
}

const std::string& also_bad() {
    return std::string("odom");  // reference to a temporary: dangling
}

std::string good() {
    return std::string("odom");  // return by value; moves or elides the copy
}
```

#### Reference-Count Cycles

Two objects holding `shared_ptr` to each other are never freed. The fix is to make one direction a `weak_ptr`.

```cpp
struct Node;
struct Parent { std::shared_ptr<Node> child; };
struct Node   { std::weak_ptr<Parent> parent; };   // non-owning back-reference
```

---

### Rust: Ownership, Borrowing, and Lifetimes

Rust enforces memory safety at compile time in safe code, with no garbage collector. Its rules:

1. Each value has exactly one **owner**.
2. When the owner goes out of scope, the value is **dropped** (its destructor runs).
3. Ownership can be **moved**, after which the old binding is unusable.
4. References are **borrows**. At any time a value may have either any number of shared (`&T`) borrows or exactly one mutable (`&mut T`) borrow, never both, and no borrow may outlive the owner.

The aliasing rule, "shared XOR mutable," also eliminates data races in safe code, because data shared across threads must satisfy the `Send` and `Sync` marker traits.

```rust
#[derive(Debug)]
struct SensorFrame { stamp: f64, data: Vec<f32> }

fn consume(frame: SensorFrame) -> usize {      // takes ownership
    frame.data.len()
}                                              // frame dropped here

fn peek(frame: &SensorFrame) -> f64 {          // shared borrow
    frame.stamp
}

fn scale(frame: &mut SensorFrame, k: f32) {    // exclusive mutable borrow
    for v in frame.data.iter_mut() { *v *= k; }
}

fn main() {
    let mut f = SensorFrame { stamp: 1.0, data: vec![1.0, 2.0, 3.0] };
    println!("{}", peek(&f));
    scale(&mut f, 2.0);
    let n = consume(f);                        // f moved
    println!("{n}");
    // println!("{:?}", f);                    // compile error: use of moved value
}
```

**Lifetime annotations** express relationships between the lifetimes of references:

```rust
// The returned reference is valid only as long as both inputs are
fn newer<'a>(a: &'a SensorFrame, b: &'a SensorFrame) -> &'a SensorFrame {
    if a.stamp >= b.stamp { a } else { b }
}
```

**Important qualifications**

- `unsafe` blocks, foreign function interfaces, and a number of library internals can reintroduce memory errors. The guarantee is that errors cannot originate from safe code alone, so audit effort concentrates on `unsafe` regions.
- Rust prevents data races but not all race conditions or deadlocks.
- Rust does not guarantee leak freedom: reference-count cycles (`Rc`/`Arc`) and deliberate leaks are permitted in safe code.
- Overflow behavior in integer arithmetic differs between debug and release profiles by default (panic versus wrapping), so use `checked_*`, `saturating_*`, or `wrapping_*` explicitly where it matters.
- Bounds-checked indexing can panic. Panics in embedded or real-time contexts require a deliberate policy (abort, handler, or recovery strategy).

---

### Managed Languages: Python and Garbage-Collected Runtimes

Python (CPython) uses reference counting plus a cycle detector. This removes most manual memory errors but leaves resource and performance concerns:

| Concern | Description | Mitigation |
| --- | --- | --- |
| **Non-deterministic finalization** | Objects with `__del__` may be finalized late, especially in cycles | Use context managers (`with`) for resources |
| **Hidden retention** | Caches, closures, and global lists keep objects alive | Bounded caches, `weakref`, explicit clearing |
| **Large buffers** | Copying NumPy arrays or images multiplies memory use | Use views and in-place operations; avoid unnecessary copies |
| **Native extension bugs** | C/C++ extensions can corrupt memory regardless of Python's safety | Vet and sanitize native dependencies |
| **GC pauses and latency** | Cycle collection and allocation can add jitter | Keep Python out of hard real-time loops |

```python
from contextlib import contextmanager
import weakref

class Camera:
    def __init__(self, dev): self.dev = dev; self.open = True
    def close(self):
        if self.open:
            # release device handle
            self.open = False

@contextmanager
def open_camera(dev):
    cam = Camera(dev)
    try:
        yield cam
    finally:
        cam.close()                  # runs even when the body raises

with open_camera("/dev/video0") as cam:
    pass                             # use cam

# Observer that must not keep its subject alive
class Listener:
    def __init__(self, subject):
        self._subject_ref = weakref.ref(subject)
    def poll(self):
        s = self._subject_ref()
        return None if s is None else s.state
```

Go, Java, and C# use tracing collectors. They eliminate use-after-free and double free in managed code, but pauses, memory overhead, and tuning remain concerns. Collector design differs between runtime versions, so check current documentation.

---

### Real-Time Memory Management

A control loop with a hard deadline should avoid operations with unbounded or unpredictable latency.

| Operation | Hazard in a real-time path | Alternative |
| --- | --- | --- |
| `malloc`/`new` | May take locks, search free lists, or call the kernel | Pre-allocate at startup; pools; arenas |
| First touch of a page | Page fault delays execution | Pre-fault memory; `mlockall` |
| Container growth (`push_back` beyond capacity) | Hidden reallocation and copy | `reserve()` up front; fixed-capacity containers |
| Exceptions | Cost and latency of unwinding can be hard to bound | Error codes or `expected`-style results in the hot path |
| Logging with string formatting | Allocation and I/O | Preformatted messages, lock-free log queues |
| Mutex with unbounded hold time | Blocking and priority inversion | Lock-free handoff, priority-inheritance mutexes |
| Garbage-collected allocation | Possible collection pause | Keep GC-managed code out of the hard real-time domain |

#### Strategy: Allocate at Initialization, Not at Run Time

```cpp
#include <array>
#include <cstddef>
#include <cstdint>

template <typename T, std::size_t N>
class ObjectPool {
public:
    ObjectPool() {
        for (std::size_t i = 0; i < N; ++i) next_[i] = i + 1;   // free list: i -> i+1
        head_ = 0;
    }

    // O(1), no heap, no system call. Returns nullptr when exhausted.
    T* acquire() {
        if (head_ == N) return nullptr;
        std::size_t i = head_;
        head_ = next_[i];
        used_[i] = true;
        return &slots_[i];
    }

    void release(T* p) {
        std::size_t i = static_cast<std::size_t>(p - slots_.data());
        if (i >= N || !used_[i]) return;                         // reject foreign or double release
        used_[i] = false;
        next_[i] = head_;
        head_ = i;
    }

private:
    std::array<T, N> slots_{};
    std::array<std::size_t, N> next_{};
    std::array<bool, N> used_{};
    std::size_t head_ = 0;
};
```

This pool is **not thread-safe**. Concurrent use needs a lock-free free list (with attention to the ABA problem) or per-thread pools. It also does not call destructors for non-trivial `T`, so it suits plain-data message structures.

**Other real-time-friendly allocators**

| Allocator | Idea | Trade-off |
| --- | --- | --- |
| **Arena / bump allocator** | Advance a pointer; free everything at once | Cannot free individual objects |
| **Pool / slab allocator** | Fixed-size blocks from a free list | Internal fragmentation if sizes vary |
| **TLSF (two-level segregated fit)** | General allocator with bounded-time operations | Needs a pre-reserved region; used in real-time systems |
| **Polymorphic memory resources** (`std::pmr`) | Pass an allocator to standard containers | Requires containers declared with `pmr` types |

#### Capacity Planning

For a fixed pool of message buffers fed by a producer at rate $f_p$ and drained by a consumer with worst-case service latency $L$, the minimum buffer count to avoid exhaustion in steady state is approximately

$$N_{\min} \approx \lceil f_p \cdot L \rceil + N_{\text{margin}}$$

where $N_{\text{margin}}$ covers jitter and bursts. For example, a 200 Hz producer with a 30 ms worst-case consumer latency gives $\lceil 200 \times 0.030 \rceil = 6$ buffers in flight, to which a margin is added. [Inference] The margin must be chosen from measured jitter on the target system, and the formula assumes a roughly constant arrival rate.

---

### Resource Management Beyond Memory

| Resource | Failure if mishandled | Idiom |
| --- | --- | --- |
| File descriptors, sockets | Descriptor exhaustion; connection leaks | RAII wrappers, `with` blocks, `defer` |
| Mutexes and locks | Deadlock if never released | Scoped lock guards |
| Threads and tasks | Orphaned workers; shutdown hangs | Join in destructors; structured concurrency |
| Device handles (camera, serial, CAN, motor driver) | Device stuck busy after crash | Handle owner object; explicit shutdown path |
| GPU memory and CUDA streams | Out-of-memory on repeated frames | RAII for buffers; pooled allocation |
| Shared memory segments | Segments persisting after process death | Unlink on startup/shutdown; name hygiene |
| Actuator enable and brake lines | Motor left energized after fault | Fail-safe defaults; hardware-level watchdog |

**Design principle: fail-safe release.** Cleanup that returns a robot to a safe state, such as disabling drives or engaging brakes, should not depend solely on a destructor running. Crashes, kills, and power loss bypass destructors, so use hardware watchdogs, drive-side timeouts, and safety-rated stop channels as the real safeguard, and treat software cleanup as a first line of defense.

---

### Tooling for Detecting Memory Errors

| Tool | Detects | Notes |
| --- | --- | --- |
| **AddressSanitizer (ASan)** | Out-of-bounds, use-after-free, double free, some leaks | Compile-time instrumentation; substantial runtime and memory overhead |
| **UndefinedBehaviorSanitizer (UBSan)** | Signed overflow, misaligned access, invalid shifts, and more | Low to moderate overhead |
| **ThreadSanitizer (TSan)** | Data races, some lock-order issues | Higher overhead; cannot be combined with ASan in the same build |
| **MemorySanitizer (MSan)** | Uninitialized reads | Clang-specific; requires an instrumented toolchain |
| **LeakSanitizer (LSan)** | Memory leaks | Often bundled with ASan on supported platforms |
| **Valgrind (Memcheck)** | Memory errors without recompiling | Slow; useful when instrumentation is impractical |
| **Static analyzers** (clang-tidy, clang static analyzer, Coverity, cppcheck, CodeQL) | Defect patterns without running code | False positives and negatives both occur |
| **Fuzzers** (libFuzzer, AFL++, cargo-fuzz) | Crashes and sanitizer findings from malformed inputs | Highly effective on parsers and deserializers |
| **Miri** (Rust) | Undefined behavior in `unsafe` code | Interpreter; slow, run on tests |
| **Heap profilers** (heaptrack, massif, jemalloc/tcmalloc profiling) | Allocation hot spots and growth | For leak and fragmentation analysis |
| **Hardware features** (memory protection units, ARM MTE where available) | Illegal accesses at the hardware level | Availability depends on the processor |

```mermaid
flowchart LR
    DEV[Developer commit] --> STAT[Static analysis and lint]
    STAT --> BUILD[Build with warnings as errors]
    BUILD --> UT[Unit tests with ASan + UBSan]
    BUILD --> TSAN[Concurrency tests with TSan]
    UT --> FZ[Fuzz parsers and deserializers]
    TSAN --> FZ
    FZ --> SOAK[Long-duration soak test on target hardware]
    SOAK --> PROF[Heap profile and RSS trend review]
    PROF --> REL[Release]
```

**Example** (building and running with sanitizers using CMake and GCC or Clang)

```bash
# AddressSanitizer + UndefinedBehaviorSanitizer
cmake -S . -B build-asan \
  -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined -fno-omit-frame-pointer"
cmake --build build-asan
ASAN_OPTIONS=detect_leaks=1:strict_string_checks=1 ./build-asan/tests

# ThreadSanitizer (separate build; do not combine with ASan)
cmake -S . -B build-tsan \
  -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DCMAKE_CXX_FLAGS="-fsanitize=thread"
cmake --build build-tsan
./build-tsan/tests
```

Flags, supported platforms, and interactions with real-time kernels vary by compiler version. Sanitized binaries are slower and usually unsuitable for timing-sensitive tests, so run timing validation separately on uninstrumented builds.

**Example** (fuzz target for a message parser, libFuzzer style)

```cpp
#include <cstddef>
#include <cstdint>

int parse_safe(const uint8_t* buf, size_t len, Packet* out);   // from the C example above

extern "C" int LLVMFuzzerTestOneInput(const uint8_t* data, size_t size) {
    Packet p;
    (void)parse_safe(data, size, &p);   // any crash or sanitizer report is a bug
    return 0;
}
```

---

### Coding Standards and Language Subsets

Organizations in safety-related domains commonly adopt coding rules that restrict risky features:

| Standard or guideline | Focus |
| --- | --- |
| **MISRA C / MISRA C++** | Restricted subsets for embedded and automotive code; limits dynamic allocation, pointer arithmetic, recursion |
| **CERT C / CERT C++ Secure Coding** | Secure-coding rules with an emphasis on memory and integer errors |
| **AUTOSAR C++14 guidelines** (and the later merged MISRA C++:2023) | Modern C++ rules for safety-relevant software |
| **C++ Core Guidelines** | Idioms for safe, modern C++ (ownership, bounds, lifetimes), with the Guidelines Support Library (GSL) |
| **JSF AV C++** | Historic aerospace rules, often cited for its restriction on heap use after initialization |
| **NASA/JPL "Power of Ten" rules** | Ten rules including no dynamic allocation after initialization, bounded loops, and short functions |

Applicable standards depend on the industry, the safety integrity level required, and the certification path. Functional-safety standards such as IEC 61508, ISO 26262, and ISO 13849 set process requirements, and memory-safety measures are one part of satisfying them.

---

### Memory Safety in ROS 2 and Middleware Contexts

| Topic | Guidance |
| --- | --- |
| **Message ownership** | Subscribers typically receive messages through shared or unique pointers. Do not modify a shared message that other subscribers may hold, and do not store raw pointers into message data beyond the callback unless ownership is taken. |
| **Intra-process communication** | Can pass `std::unique_ptr` messages without serialization, which removes copies but demands correct ownership transfer. Behavior and supported QoS combinations depend on the ROS 2 distribution. |
| **Loaned messages / zero-copy** | Middleware may lend a buffer from shared memory. The loan must be returned or published exactly once, and the buffer must not be used afterward. |
| **Real-time callbacks** | Avoid dynamic allocation in control callbacks. Use fixed-size message types and pre-allocated messages, and use middleware features for bounded-size or statically allocated messages where available. |
| **Callback lifetimes** | Capturing `this` in a lambda registered with a timer or subscription is only safe while the object outlives the registration. Use `weak_ptr` capture or unregister in the destructor. |
| **Deserialization of untrusted input** | Treat network-facing message handlers as attack surfaces: bound sizes, validate fields, and fuzz them. |

```cpp
// Safer callback capture: do not extend the object's lifetime, and skip if it is gone
class Controller : public std::enable_shared_from_this<Controller> {
public:
    void start() {
        std::weak_ptr<Controller> weak = weak_from_this();
        register_callback([weak](const Cmd& c) {
            if (auto self = weak.lock()) self->on_command(c);   // lifetime-checked access
        });
    }
private:
    void on_command(const Cmd&);
};
```

`weak_from_this()` requires that the object is already owned by a `shared_ptr` when `start()` is called.

---

### Language Comparison for Robotics

| Property | C | C++ (modern) | Rust | Python | Go / Java / C# |
| --- | --- | --- | --- | --- | --- |
| Bounds checking by default | No | Partial (`.at()`, hardened libraries) | Yes (panics on violation) | Yes (exceptions) | Yes |
| Use-after-free prevention | No | By idiom, not enforced | Compile-time in safe code | Runtime (refcount/GC) | Runtime (GC) |
| Data-race prevention | No | No | Compile-time in safe code | GIL limits but does not eliminate logic races | Race detectors; language-dependent |
| Deterministic destruction | Manual | Yes (RAII) | Yes (`Drop`) | Mostly (refcount), not guaranteed for cycles | No (finalizers non-deterministic) |
| Hard real-time suitability | Yes, with discipline | Yes, with discipline | Yes, with discipline and `no_std`/allocation control | No | Generally no |
| Ecosystem maturity in robotics | Very high (firmware, drivers) | Very high (ROS 2, MoveIt, Nav2) | Growing | Very high (prototyping, orchestration) | Moderate |

[Inference] Language-level safety reduces the number of defect classes a team must guard against, but it does not remove timing, logic, or integration errors, and mixed-language systems inherit the weakest component's guarantees at each foreign-function boundary.

---

### Defensive Design Patterns

1. **Single ownership by default.** Every resource has one clearly identified owner, and transfers of ownership are explicit in the type system (move semantics, `unique_ptr`).
2. **Make invalid states unrepresentable.** Use enums, strong types, and constructors that validate invariants, so the compiler rejects incorrect use.
3. **Validate at trust boundaries.** Check all external input (network, files, fieldbus, operator interface) for size, range, and consistency before use.
4. **Prefer value semantics and immutable data across threads.** Copy small messages, and share large immutable buffers read-only.
5. **Bound everything.** Queue depths, container sizes, retry counts, recursion depth, and buffer lengths all have explicit limits.
6. **Initialize everything.** Use default member initializers, and compile with warnings for uninitialized use.
7. **Isolate unsafe code.** Wrap raw-pointer or `unsafe` operations in small, heavily tested modules with a safe public interface.
8. **Fail safe.** On detecting corruption, exhaustion, or an invariant violation in a control path, transition to a defined safe state instead of continuing.
9. **Separate processes for fault containment.** A perception crash should not corrupt the memory of the motion controller, and process boundaries enforce this through the operating system's memory protection.
10. **Monitor in production.** Track resident set size, descriptor counts, queue depths, and allocation rates, and alert on sustained growth.

**Example** (strong types prevent unit and index mix-ups)

```cpp
struct Meters { double v; };
struct Seconds { double v; };
struct MetersPerSecond { double v; };

constexpr MetersPerSecond operator/(Meters d, Seconds t) { return {d.v / t.v}; }

// compute({2.0}, {1.0}) compiles; compute({1.0}, {2.0}) with swapped types would not
MetersPerSecond compute(Meters d, Seconds t) { return d / t; }
```

---

### Diagnosing Leaks and Growth in a Running Robot

A practical triage sequence when a deployed robot's memory use grows over time:

1. **Confirm the trend.** Record resident set size (RSS) per process over hours. Distinguish steady growth (leak or unbounded cache) from a step change (new feature) or plateau (normal warm-up).
2. **Isolate the process.** Compare per-process RSS and per-thread allocation to locate the offender.
3. **Separate leak types.** Memory that is still reachable (an ever-growing container or cache) differs from memory that is unreachable but not freed. Leak checkers find the second kind, while heap profilers find the first.
4. **Profile allocation sites.** Use a heap profiler or allocator statistics to rank call stacks by live bytes.
5. **Check fragmentation.** If RSS grows while live bytes stay flat, suspect allocator fragmentation. Mitigations include pools, arenas, a different allocator, or restructuring allocation patterns.
6. **Reproduce under a sanitizer.** Run the suspected module's tests or a recorded data replay (for example a recorded ROS 2 bag) under ASan or LSan.
7. **Add a regression guard.** A long-duration soak test with a memory-growth threshold prevents recurrence.

The slope of RSS over time gives a simple estimate of time to exhaustion:

$$t_{\text{exhaust}} \approx \frac{M_{\text{limit}} - M_{\text{now}}}{\dot{M}}$$

For instance, a leak of $\dot{M} = 2$ MB/hour on a device with 1 GB headroom gives roughly $1024 / 2 = 512$ hours, about 21 days. [Inference] Real growth is rarely linear, so treat such estimates as a prompt to investigate and not as a prediction.

---

### Best Practices Summary

| Practice | Rationale |
| --- | --- |
| Use RAII or ownership types for every resource | Releases happen on all paths, including errors |
| Prefer containers and views to raw arrays and pointer arithmetic | Removes manual bounds bookkeeping |
| Compile with strict warnings and run sanitizers in CI | Catches defects early and cheaply |
| Fuzz every parser and deserializer exposed to external input | Memory-corruption bugs concentrate at input boundaries |
| Pre-allocate and pre-fault memory in real-time paths | Bounded latency |
| Keep unsafe, FFI, and hardware-access code small and isolated | Concentrates review effort |
| Use hardware watchdogs and drive-side timeouts for physical safety | Software cleanup may not run after a crash |
| Track memory and handle metrics in production | Detects leaks before they cause failures |
| Adopt a coding standard appropriate to the safety level | Consistent, reviewable, auditable code |
| Treat memory safety as one layer of defense in depth | Combine with process isolation, least privilege, and input validation |

**Common pitfalls**

- Assuming a garbage-collected or reference-counted language cannot leak (retained references and cycles still leak).
- Calling `new`, `malloc`, or logging functions inside a hard real-time loop.
- Returning references or views into local variables or temporaries.
- Invalidated iterators and references after container modification.
- Trusting length fields from the network or from files.
- Capturing `this` or raw pointers in asynchronous callbacks that outlive the object.
- Using unsigned subtraction in size checks without first comparing operands.
- Treating destructors as a safety mechanism for actuators instead of hardware-level fail-safes.
- Combining sanitizers that cannot coexist, or benchmarking timing with sanitizers enabled.

---

**Conclusion**

Memory safety and resource management protect both software correctness and physical safety in robotic systems. The two fundamental properties, spatial safety (accesses stay within bounds) and temporal safety (references never outlive their targets), can be established through language design (Rust ownership, managed runtimes), through idioms (RAII, smart pointers, bounded containers, pools), and through verification tooling (sanitizers, static analysis, fuzzing, soak tests). Real-time control code adds a further requirement, which is predictable memory behavior, usually met by allocating everything during initialization and keeping garbage-collected or blocking components out of the control loop. Because destructors and cleanup code cannot be relied upon after a crash, final protection for actuators belongs in hardware watchdogs and safety-rated channels.

**Related Topics**

- Rust `unsafe`, FFI boundaries, and `no_std` embedded development
- C++ Core Guidelines, GSL, and hardened standard library modes
- Lock-free data structures, memory ordering, and the ABA problem
- Real-time allocators (TLSF, arenas, `std::pmr`) and `PREEMPT_RT` tuning
- Fuzzing strategies for robot message parsers and fieldbus gateways
- MISRA, CERT, and functional-safety coding standards
- Zero-copy transport, shared memory, and loaned messages in ROS 2
- Memory protection units, process isolation, and fault-containment architectures