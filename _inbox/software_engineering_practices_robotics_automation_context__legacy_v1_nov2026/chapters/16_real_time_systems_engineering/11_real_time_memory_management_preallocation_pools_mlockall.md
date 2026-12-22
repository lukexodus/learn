## Real Time Memory Management (Preallocation, Pools, mlockall)


### Overview

Real-time memory management makes memory access **deterministic**. Every allocation, page mapping, and physical-memory decision that could add unbounded latency is moved out of the time-critical path and into an initialization phase. In steady state, the real-time (RT) thread performs zero heap allocations, zero page faults, and zero kernel memory syscalls.

In robotics and automation, this matters for servo loops (0.25–2 kHz), fieldbus cycles (EtherCAT, CAN, PROFINET IRT), and safety monitors. A single 2 ms stall from a page fault or allocator slow path can miss a deadline in a 1 kHz loop, causing following-error faults, drive watchdog trips, or jerky motion.

**Key Points**

- The core rule is **allocate and lock everything in init; run the steady state allocation-free**.
- Three cooperating mechanisms are needed:
  1. **Locking** (`mlock`/`mlockall`) so pages are never swapped out.
  2. **Prefaulting** so pages are physically present and mapped before the RT loop starts.
  3. **Preallocation with deterministic allocators** (static storage, fixed-block pools, arenas, TLSF) so no general-purpose allocator runs in the RT path.
- Locking alone does not remove all latency sources: first-touch minor faults, `malloc` slow paths, heap trimming, transparent huge page compaction, and page migration all remain.
- System configuration (limits, swap, THP, cgroups) is part of the design and must be verified.

---

### Why Memory Is a Real-Time Hazard

#### Latency Sources

| Source | Mechanism | Typical magnitude |
| --- | --- | --- |
| Allocator slow path | `malloc` searches bins, coalesces, grows the heap via `brk`/`mmap`, takes arena locks | Fast path tens of ns; slow path µs to ms |
| Minor page fault | First touch of an anonymous page; kernel allocates and zeroes a page, updates page tables | ~0.5–several µs |
| Major page fault | Page must be read from swap or a file | ~0.1–10+ ms |
| Heap trimming | `free` returns memory to the OS (`brk` shrink, `munmap`), causing refaults later | µs-scale syscall plus later faults |
| Transparent huge page (THP) compaction | Kernel defragments memory to build 2 MiB pages, possibly synchronously in the fault path | Up to ms |
| Page migration | NUMA balancing or compaction moves pages; the mapping is temporarily unmapped | µs–ms |
| TLB misses | Page-table walk after TLB eviction | ~10s–100s of ns each |
| Copy-on-write | First write to a shared/zero-page mapping faults | µs |
| Lazy dynamic linking | First call through the PLT resolves the symbol, possibly loading pages | µs–ms |
| Lock contention inside the allocator | Another thread holds the arena lock (priority inversion) | Unbounded |

**[Inference]** Magnitudes are order-of-magnitude values that depend strongly on the CPU, kernel version, memory pressure, and configuration. Measure on the target hardware.

#### Page Fault Path

```mermaid
flowchart TD
    A["CPU accesses virtual address"] --> B{"TLB hit?"}
    B -->|yes| Z["Access completes: nanoseconds"]
    B -->|no| C["Page table walk"]
    C --> D{"Page present in RAM?"}
    D -->|yes| E["Fill TLB: TLB miss cost only"]
    D -->|no| F{"Page backed by swap or file data?"}
    F -->|no, first touch| G["Minor fault: kernel allocates zeroed page"]
    F -->|yes| H["Major fault: block on disk I/O"]
    G --> I["Latency: microseconds"]
    H --> J["Latency: milliseconds"]
```

A minor fault also occurs when data is in the page cache but not yet mapped into the process. A **read** of untouched anonymous memory typically maps the shared zero page; a later **write** then triggers a copy-on-write fault. Prefaulting therefore must **write** to each page.

#### Effect on Worst-Case Execution Time

If a job can incur up to $n_{pf}$ page faults of worst-case cost $t_{pf}$ each, its effective WCET is:

$$C_i' = C_i + n_{pf}\, t_{pf}$$

With memory locked and prefaulted, $n_{pf} = 0$ and $C_i' = C_i$ for the memory-management component. An allocator call inside the job adds its own worst-case term $t_{alloc}$, which for general-purpose allocators has no useful upper bound.

TLB reach, the memory covered by TLB entries, is:

$$R = E \cdot P$$

where $E$ is the number of entries and $P$ the page size. For example, 1536 entries with 4 KiB pages give $R = 6$ MiB, while with 2 MiB pages they give $R = 3$ GiB (entry counts vary by CPU).

---

### The Real-Time Memory Lifecycle

```mermaid
flowchart TD
    A["Process start: non-RT init phase"] --> B["Configure malloc and check RLIMIT_MEMLOCK"]
    B --> C["mlockall MCL_CURRENT and MCL_FUTURE"]
    C --> D["Preallocate pools, arenas, buffers"]
    D --> E["Prefault heap and stacks: write one byte per page"]
    E --> F["Create RT threads: pinned, SCHED_FIFO, explicit stack size"]
    F --> G["Steady state: zero malloc, zero page faults"]
    G --> H{"Pool exhausted or fault counter changed?"}
    H -->|yes| I["Degrade safely: drop data, raise flag, report via non-RT path"]
    H -->|no| G
```

**Design principles**

1. **Two-phase design:** an init phase that may block, allocate, and do I/O, and a run phase that never does.
2. **Bounded capacity:** every container, queue, and pool has a compile-time or init-time capacity derived from worst-case analysis.
3. **Explicit exhaustion policy:** define what happens when a pool is empty (drop, overwrite oldest, fail safe), and never fall back to `malloc`.
4. **Ownership discipline:** memory is freed by, or returned to, the thread that owns the pool.
5. **Observability:** expose high-water marks and fault counters so sizing and regressions are measurable.

---

### Process Address Space and What Handles Each Region

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" font-family="sans-serif" font-size="12">
<title>Address Space Regions and Real-Time Memory Actions (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Address Space Regions and Real-Time Actions (svg_diagram)</text>
<text x="170" y="44" text-anchor="middle" font-size="11">high addresses</text>
<rect x="40" y="50" width="260" height="36" fill="#eeeeee" stroke="#777" stroke-width="1.5" />
<text x="170" y="73" text-anchor="middle">Kernel space (not controllable)</text>
<rect x="40" y="90" width="260" height="56" fill="#ffe3cc" stroke="#d35400" stroke-width="2" />
<text x="170" y="114" text-anchor="middle" font-weight="bold">Stacks (main + per thread)</text>
<text x="170" y="132" text-anchor="middle">grow on demand, faulted lazily</text>
<rect x="40" y="150" width="260" height="76" fill="#dbe9ff" stroke="#2c6fbb" stroke-width="2" />
<text x="170" y="174" text-anchor="middle" font-weight="bold">mmap region</text>
<text x="170" y="192" text-anchor="middle">shared libs, shm, large mallocs,</text>
<text x="170" y="208" text-anchor="middle">hugetlb arenas, thread stacks</text>
<rect x="40" y="230" width="260" height="60" fill="#dff5df" stroke="#27ae60" stroke-width="2" />
<text x="170" y="256" text-anchor="middle" font-weight="bold">Heap (brk)</text>
<text x="170" y="274" text-anchor="middle">glibc malloc arena, grows and trims</text>
<rect x="40" y="294" width="260" height="50" fill="#ebdcf7" stroke="#8e44ad" stroke-width="2" />
<text x="170" y="316" text-anchor="middle" font-weight="bold">.data / .bss</text>
<text x="170" y="334" text-anchor="middle">static pools, arenas, buffers</text>
<rect x="40" y="348" width="260" height="46" fill="#d5f2f0" stroke="#16a085" stroke-width="2" />
<text x="170" y="370" text-anchor="middle" font-weight="bold">.text / .rodata</text>
<text x="170" y="386" text-anchor="middle">code and constants</text>
<text x="170" y="412" text-anchor="middle" font-size="11">low addresses</text>
<line x1="300" y1="118" x2="350" y2="118" stroke="#333" stroke-width="1.5" />
<text x="356" y="114" font-weight="bold">Set explicit size, write-touch pages</text>
<text x="356" y="130">in thread start; small fixed stacks</text>
<line x1="300" y1="188" x2="350" y2="188" stroke="#333" stroke-width="1.5" />
<text x="356" y="184" font-weight="bold">MCL_FUTURE, MAP_LOCKED|MAP_POPULATE,</text>
<text x="356" y="200">link with -z now, no dlopen in RT phase</text>
<line x1="300" y1="260" x2="350" y2="260" stroke="#333" stroke-width="1.5" />
<text x="356" y="256" font-weight="bold">mallopt: no mmap, no trim, one arena;</text>
<text x="356" y="272">prefault by writing, then free into heap</text>
<line x1="300" y1="319" x2="350" y2="319" stroke="#333" stroke-width="1.5" />
<text x="356" y="315" font-weight="bold">Preferred home for RT pools;</text>
<text x="356" y="331">populated and locked by MCL_CURRENT</text>
<line x1="300" y1="371" x2="350" y2="371" stroke="#333" stroke-width="1.5" />
<text x="356" y="367" font-weight="bold">Locked by MCL_CURRENT</text>
<text x="356" y="383">(no eviction, no refault)</text>
<text x="380" y="422" text-anchor="middle" font-size="11">Illustrative Linux user-space layout; exact placement varies by architecture and ASLR</text>
</svg>

---

### Locking Memory: mlock and mlockall

#### API Summary (Linux/POSIX)

| Call | Effect |
| --- | --- |
| `mlock(addr, len)` | Locks the pages covering the range. On success, all those pages are resident in RAM and stay resident until unlocked. |
| `mlock2(addr, len, MLOCK_ONFAULT)` | Locks pages lazily as they are faulted in (Linux 4.4+). It does not prefault, so it is not sufficient alone for RT. |
| `munlock(addr, len)` | Unlocks the range. |
| `mlockall(MCL_CURRENT)` | Locks all currently mapped pages: code, libraries, heap, stacks, data. |
| `mlockall(MCL_FUTURE)` | Locks all pages mapped in the future (`brk`, `mmap`, `shmat`, stack growth). |
| `mlockall(... | MCL_ONFAULT)` | Locks lazily as pages are faulted in. |
| `munlockall()` | Undoes `mlockall`. |

Semantics and constraints:

- **Privilege and limits:** locking requires `CAP_IPC_LOCK` or a sufficient `RLIMIT_MEMLOCK`. Unprivileged defaults are often small (tens of KiB to a few MiB, distribution dependent). Typical errors are `ENOMEM` (limit exceeded), `EPERM` (no privilege), and `EINVAL` (bad flags).
- **Inheritance:** memory locks are not inherited across `fork()` and are removed on `execve()`.
- **What locking guarantees:** residency in RAM. It does not guarantee the absence of minor faults, physical contiguity, or that the page will not be migrated.
- **Effect of `MCL_FUTURE`:** mappings created while it is active are locked and, in current kernels, populated at creation. The exact behavior may vary by kernel version and mapping type, so explicit prefaulting remains recommended.
- **Footprint:** everything mapped becomes committed physical memory. Budget total RAM and account for it in `RLIMIT_MEMLOCK` or cgroup limits.

**Key Points**

- Call `mlockall(MCL_CURRENT | MCL_FUTURE)` early in `main()`, after tuning malloc and before creating threads or allocating pools.
- Check the return value and abort startup on failure. A silently unlocked RT process is a latent field failure.
- Prefer `mlockall` for small and medium processes. On memory-constrained targets with large non-RT libraries, lock only RT regions with `mlock` and keep RT code and data in a small dedicated process.
- Default thread stacks (8 MiB virtual each under glibc, from `RLIMIT_STACK`) become fully locked under `MCL_FUTURE`. Fifty threads can lock about 400 MiB. Set stack sizes explicitly.
- glibc per-thread malloc arenas reserve large virtual ranges and can inflate locked memory under `MCL_FUTURE`. Limit them with `M_ARENA_MAX`.

#### What mlockall Does Not Solve

| Remaining issue | Mitigation |
| --- | --- |
| Untouched static/stack pages faulting on first use | Write-touch during init (prefault) |
| Heap growth/trim by glibc | `mallopt(M_MMAP_MAX, 0)`, `mallopt(M_TRIM_THRESHOLD, -1)`, or avoid glibc malloc in RT |
| Lazy symbol binding | Link with `-Wl,-z,now` (or `LD_BIND_NOW=1`); no `dlopen` in RT phase |
| THP compaction and khugepaged | Disable THP or use explicit huge pages |
| NUMA balancing and page migration | `kernel.numa_balancing=0`, bind memory with `mbind`/`numactl` |
| Compaction moving locked pages | `vm.compact_unevictable_allowed=0` (where available) |
| Page-cache faults on mmapped files | Don't mmap files in the RT path; copy into locked memory at init |
| Kernel allocations inside syscalls (sockets, file writes) | Keep such syscalls out of the RT thread, or use preregistered buffers |

---

### Prefaulting

**Prefaulting** forces the kernel to allocate and map physical pages ahead of time.

- **Write, don't read:** for anonymous memory, writing one byte per page (stride = page size) triggers real allocation and breaks any zero-page sharing.
- **Heap:** allocate a large block, write-touch it, and free it. This only helps if the allocator keeps the memory (trimming disabled, mmap disabled).
- **Stack:** write-touch a large local array in a `noinline` function, run inside the thread whose stack is being warmed.
- **Static storage:** `mlockall(MCL_CURRENT)` populates `.bss`/`.data`, but an explicit touch is a cheap safeguard.
- **Shared memory (`shm_open`):** call `ftruncate`, or better `posix_fallocate`, so pages exist, then `mmap` and write-touch. Sparse tmpfs files fault lazily.
- **`mmap` flags:** `MAP_POPULATE` prefaults at mapping time; `MAP_LOCKED` locks. Combine both for RT arenas. `MAP_NORESERVE` is unhelpful for RT.
- **NUMA first touch:** physical pages are typically placed on the NUMA node of the CPU that first touches them. Pin the thread to its target core, then prefault, or use `mbind`/`set_mempolicy` before touching.

Pages to prefault:

$$n_{pages} = \left\lceil \frac{\text{bytes}}{\text{page size}} \right\rceil$$

**Example: prefault helpers**

```cpp
#include <cstddef>
#include <cstdlib>
#include <cstring>
#include <unistd.h>

// Write one byte per page so the kernel really allocates each page.
inline void touch_pages(void* p, std::size_t bytes) noexcept {
    const std::size_t page = static_cast<std::size_t>(sysconf(_SC_PAGESIZE));
    volatile unsigned char* c = static_cast<volatile unsigned char*>(p);
    for (std::size_t i = 0; i < bytes; i += page) c[i] = 0;
    if (bytes) c[bytes - 1] = 0;
}

// Prefault the CALLING thread's stack. Run at the start of each RT thread.
template <std::size_t Bytes>
__attribute__((noinline)) void prefault_stack() noexcept {
    unsigned char buf[Bytes];
    std::memset(buf, 0, Bytes);
    asm volatile("" : : "r"(buf) : "memory");   // GCC/Clang: keep the compiler from eliding it
}
```

---

### Taming glibc malloc

If general-purpose `malloc` must remain in the process (libraries, non-RT threads), configure it so it never gives memory back and never uses lazy `mmap` regions for large blocks.

| Setting | Effect |
| --- | --- |
| `mallopt(M_MMAP_MAX, 0)` | Disables `mmap` for large allocations; memory comes from the `brk` heap, which stays locked and prefaulted. |
| `mallopt(M_TRIM_THRESHOLD, -1)` | Disables returning heap top memory to the OS. |
| `mallopt(M_TOP_PAD, bytes)` | Requests extra memory whenever the heap grows, reducing `brk` calls. |
| `mallopt(M_ARENA_MAX, 1)` | Uses a single arena, avoiding per-thread arena mappings. |
| Env vars `MALLOC_MMAP_MAX_`, `MALLOC_TRIM_THRESHOLD_`, `MALLOC_TOP_PAD_`, `MALLOC_ARENA_MAX` | Same settings without code changes (useful in service files). |

`mallopt` returns 1 on success and 0 on error. Call it **before** the first large allocation. Setting these parameters also disables glibc's dynamic mmap threshold adjustment. Behavior and defaults may vary by glibc version.

**Key Points**

- Tuning glibc makes `malloc` less harmful but not deterministic: worst-case time still depends on heap state and fragmentation. The RT thread should not call it at all.
- The removed `__malloc_hook` family (dropped from glibc 2.34) means allocation interception now uses `LD_PRELOAD`, `-Wl,--wrap=malloc`, symbol interposition, or sanitizer support.
- Alternative allocators (jemalloc, tcmalloc, mimalloc) improve average speed but use background threads, `madvise`, and purge policies that are unsuitable for hard real-time.

---

### Preallocation Techniques

#### Static and Fixed-Capacity Storage

| Technique | Use | Notes |
| --- | --- | --- |
| Static arrays / globals | Pools, ring buffers, message arenas | Lives in `.bss`; populated by `mlockall(MCL_CURRENT)` |
| `std::array<T, N>` | Fixed-size sequences | No allocation |
| Fixed-capacity vectors (`boost::container::static_vector`, `etl::vector`, C++26 `std::inplace_vector`) | Variable length with bounded max | Storage inline; check capacity |
| `reserve()` at init | `std::vector`, `std::string`, `std::unordered_map` | Must guarantee no growth later; assert `size() < capacity()` |
| Fixed-size strings (`char[N]`, `etl::string<N>`) | Names, frame IDs | Avoid heap-allocating `std::string` |
| Bounded message types | ROS 2 `.msg` fixed arrays (`float64[6]`), bounded strings (`string<=32`), bounded sequences (`int32[<=10]`) | Enables static memory for messages |

#### C++17 Polymorphic Memory Resources (pmr)

`std::pmr` lets containers draw from a preallocated buffer. Using `null_memory_resource()` as upstream makes exhaustion a deterministic failure (`std::bad_alloc`) instead of a hidden heap call.

**Example**

```cpp
#include <array>
#include <cstddef>
#include <memory_resource>
#include <vector>

struct Sample { double q[6]; };

// 1 MiB in .bss: populated and locked by mlockall(MCL_CURRENT).
alignas(64) static std::byte g_rt_buffer[1u << 20];

std::pmr::monotonic_buffer_resource g_rt_arena{
    g_rt_buffer, sizeof g_rt_buffer, std::pmr::null_memory_resource()};

// Pool resource over the arena: recycles freed blocks by size class.
std::pmr::unsynchronized_pool_resource g_rt_pool{
    std::pmr::pool_options{/*max_blocks_per_chunk=*/64, /*largest_required_pool_block=*/512},
    &g_rt_arena};

void init_containers() {
    std::pmr::vector<Sample> history{&g_rt_pool};
    history.reserve(2000);          // one-time allocation from the arena, in init
    // ... move into RT object; never grow past capacity in the RT loop
}
```

**Key Points**

- `monotonic_buffer_resource` never frees individual blocks; memory is reclaimed only by `release()` or destruction, so it suits init-time allocation or per-cycle scratch space.
- `unsynchronized_pool_resource` is not thread-safe; use it from one thread. It obtains new chunks from upstream on demand, so its worst-case operation includes an upstream call. Warm it up in init so steady state only recycles.
- Containers that don't propagate the allocator (plain `std::vector`) silently use the global heap. Use `std::pmr::` aliases consistently and verify with an allocation trap.

#### Hidden Allocation Sources

| Construct | Hidden allocation | RT-safe approach |
| --- | --- | --- |
| `vector::push_back/resize` past capacity | Reallocation and copy | `reserve` in init, fixed-capacity vector |
| `std::string` beyond small-string optimization | Heap buffer | Fixed-size char buffer, `etl::string<N>` |
| `std::map`, `std::list`, `std::set`, `std::unordered_map` | Per-node allocation | Pool allocator, flat containers with reserved capacity |
| `std::function` with large capture | Heap copy of callable | `inplace_function`, templates, function pointers |
| `std::shared_ptr`, `make_shared` | Control block; atomic refcount | `unique_ptr` with pool deleter, intrusive pointers |
| `throw` | Exception object via `malloc`; unwinding table lookups | Error codes; `-fno-exceptions` in RT modules |
| First `printf`/`iostream` use | Lazy stdio buffer allocation | No I/O in RT; or preconfigure with `setvbuf` |
| `pthread_create`, `std::thread` | Stack `mmap`, TLS allocation | Create all threads in init |
| `dlopen`, lazy PLT binding | Page faults, loader locks, malloc | `-Wl,-z,now`, no dlopen in RT phase |
| `localtime`, `getaddrinfo`, `syslog` | First-call allocation and file I/O | Do not call from RT |
| Coroutine frames | Heap allocation unless customized or elided | Custom `operator new` in promise type, or avoid |
| `alloca`, VLAs | Unbounded stack growth | Fixed-size arrays; compile with `-Wvla`, `-Wstack-usage=` |

---

### Allocator Designs for Real-Time Use

#### Comparison

| Allocator | Alloc/free time | External fragmentation | Thread safety | RT suitability |
| --- | --- | --- | --- | --- |
| glibc ptmalloc | Unbounded worst case (bin search, coalescing, `brk`/`mmap`/`madvise`, arena locks) | Yes | Per-thread arenas with locks | Init phase only |
| jemalloc / tcmalloc / mimalloc | Fast average; background purge threads and `madvise` | Yes | Thread caches | Soft RT at best |
| Fixed-block pool | $O(1)$ | None (uniform blocks) | Single owner, or lock-free free list | Excellent |
| Bump/arena (linear) | $O(1)$ alloc; bulk reset | None until reset | Single owner | Excellent for per-cycle scratch |
| Stack (LIFO) allocator | $O(1)$ | None (strict LIFO) | Single owner | Excellent |
| Slab (typed caches) | $O(1)$ per cache | Low | Per-thread/CPU | Good |
| TLSF | $O(1)$ | Low | Needs external sync or one instance per thread | Good for variable sizes |

#### Fixed-Block Pool

A fixed-block pool holds `N` equal-sized slots in preallocated storage and threads a free list through unused slots. Allocation pops the head and free pushes it back, so both are constant time with no fragmentation. This version is for a single owning thread.

**Example**

```cpp
#include <cstddef>
#include <new>
#include <type_traits>
#include <utility>

template <typename T, std::size_t N>
class FixedPool {
    static_assert(N > 0, "pool needs at least one slot");
    static_assert(std::is_nothrow_destructible_v<T>);

    union Slot {
        Slot* next;
        alignas(T) unsigned char storage[sizeof(T)];
    };

public:
    FixedPool() noexcept {
        for (std::size_t i = 0; i + 1 < N; ++i) slots_[i].next = &slots_[i + 1];
        slots_[N - 1].next = nullptr;
        free_ = &slots_[0];
    }
    FixedPool(const FixedPool&) = delete;
    FixedPool& operator=(const FixedPool&) = delete;

    // O(1). Returns nullptr on exhaustion; the caller applies its overflow policy.
    template <typename... Args>
    T* create(Args&&... args) noexcept {
        static_assert(std::is_nothrow_constructible_v<T, Args...>,
                      "constructors on the RT path must not throw");
        if (!free_) return nullptr;
        Slot* s = free_;
        free_ = s->next;
        if (++in_use_ > high_water_) high_water_ = in_use_;
        return ::new (static_cast<void*>(s->storage)) T(std::forward<Args>(args)...);
    }

    // O(1). p must come from this pool.
    void destroy(T* p) noexcept {
        p->~T();
        Slot* s = reinterpret_cast<Slot*>(p);   // storage is the union's storage member
        s->next = free_;
        free_ = s;
        --in_use_;
    }

    bool owns(const T* p) const noexcept {
        auto b = reinterpret_cast<const unsigned char*>(&slots_[0]);
        auto e = reinterpret_cast<const unsigned char*>(&slots_[N - 1]) + sizeof(Slot);
        auto q = reinterpret_cast<const unsigned char*>(p);
        return q >= b && q < e && (static_cast<std::size_t>(q - b) % sizeof(Slot)) == 0;
    }

    std::size_t capacity()   const noexcept { return N; }
    std::size_t in_use()     const noexcept { return in_use_; }
    std::size_t high_water() const noexcept { return high_water_; }   // sizing telemetry

private:
    Slot slots_[N];
    Slot* free_ = nullptr;
    std::size_t in_use_ = 0;
    std::size_t high_water_ = 0;
};
```

**Key Points**

- The pool object itself must live in locked, prefaulted memory (a static, or a member of a static object). Constructing it in init touches every slot, which also prefaults the storage.
- To share a pool between threads, prefer one pool per thread with explicit hand-back queues (see Cross-Thread Ownership Patterns). A shared pool needs a thread-safe free list, such as a lock-free stack of slot indices with a version tag to prevent the ABA problem (a stale compare-and-swap succeeding after a value was popped and re-pushed).
- Expose `high_water()` in telemetry. Real usage data is the best input for sizing.

#### Arena (Bump) Allocator with Per-Cycle Reset

An arena hands out memory by advancing an offset. Freeing individual blocks is not supported; the whole arena is reset at once. This suits scratch memory that lives for one control cycle, such as trajectory segment buffers or temporary matrices.

**Example**

```cpp
#include <cstddef>
#include <cstdint>

class Arena {
public:
    Arena(void* mem, std::size_t bytes) noexcept
        : base_(static_cast<unsigned char*>(mem)), cap_(bytes) {}

    // align must be a power of two. O(1). Returns nullptr on exhaustion.
    void* allocate(std::size_t n, std::size_t align = alignof(std::max_align_t)) noexcept {
        const auto base = reinterpret_cast<std::uintptr_t>(base_);
        const auto p = (base + off_ + (align - 1)) & ~(static_cast<std::uintptr_t>(align) - 1);
        const std::size_t start = static_cast<std::size_t>(p - base);
        if (start > cap_ || n > cap_ - start) return nullptr;
        off_ = start + n;
        if (off_ > high_) high_ = off_;
        return reinterpret_cast<void*>(p);
    }

    void reset() noexcept { off_ = 0; }                 // call at the end of each cycle
    std::size_t used() const noexcept { return off_; }
    std::size_t high_water() const noexcept { return high_; }

private:
    unsigned char* base_;
    std::size_t cap_;
    std::size_t off_ = 0;
    std::size_t high_ = 0;
};
```

Objects allocated from an arena must be trivially destructible, or their destructors must be run manually before `reset()`.

#### TLSF (Two-Level Segregated Fit)

TLSF is a general-purpose allocator designed for real-time use. It provides $O(1)$ allocation and free for arbitrary sizes with low fragmentation by combining:

- Free lists segregated by size class in two levels.
- Bitmaps to find the first non-empty suitable list with a find-first-set instruction.
- Boundary tags for constant-time coalescing with physical neighbors.

The size class of a request of size $s$ is:

$$fl = \lfloor \log_2 s \rfloor, \qquad sl = \left\lfloor \frac{s - 2^{fl}}{2^{fl - SLI}} \right\rfloor$$

where $SLI$ is the second-level index parameter (the number of subdivisions is $2^{SLI}$). Rounding requests up to the next class so that any block in the found list fits wastes roughly $2^{-SLI}$ of the request size on average (about 3% for $SLI = 5$). The exact overhead depends on the implementation.

**Allocation steps:** compute the class, search bitmaps for a suitable non-empty list, remove the block, split off any remainder, and return the block. **Free steps:** coalesce with free physical neighbors via boundary tags, then insert into the correct list.

**Example: TLSF over a preallocated region with an STL adapter**

```cpp
#include <cstddef>
#include <new>
#include "tlsf.h"          // e.g. Matthew Conte's TLSF; API names may vary by fork

alignas(64) static unsigned char g_tlsf_region[8u << 20];   // 8 MiB in .bss
static tlsf_t g_tlsf;

void init_tlsf() {
    g_tlsf = tlsf_create_with_pool(g_tlsf_region, sizeof g_tlsf_region);
}

// Not thread-safe: use one instance per thread, or serialize externally.
template <typename T>
struct TlsfAllocator {
    using value_type = T;
    tlsf_t pool;

    explicit TlsfAllocator(tlsf_t p) noexcept : pool(p) {}
    template <typename U>
    TlsfAllocator(const TlsfAllocator<U>& o) noexcept : pool(o.pool) {}

    T* allocate(std::size_t n) {
        void* p = tlsf_memalign(pool, alignof(T), n * sizeof(T));
        if (!p) throw std::bad_alloc{};       // on the RT path treat as a fatal design error
        return static_cast<T*>(p);
    }
    void deallocate(T* p, std::size_t) noexcept { tlsf_free(pool, p); }

    template <typename U>
    bool operator==(const TlsfAllocator<U>& o) const noexcept { return pool == o.pool; }
    template <typename U>
    bool operator!=(const TlsfAllocator<U>& o) const noexcept { return pool != o.pool; }
};
```

**Key Points**

- TLSF bounds time, but it does not remove fragmentation entirely. Long-running systems with adversarial size patterns can still exhaust a fixed region. Size the region with margin and track the largest free block in telemetry.
- Use TLSF when object sizes truly vary (messages of different types). If sizes fall into a few classes, a set of fixed-block pools is simpler and fully fragmentation-free.

---

### Pool Sizing

Every pool must be sized from worst-case analysis, not average behavior.

**In-flight object bound (Little's law form).** With maximum arrival rate $\lambda_{max}$ and maximum residency time $W_{max}$ (including the slowest consumer's stall):

$$N \ge \lceil \lambda_{max} \cdot W_{max} \rceil + N_{margin}$$

Example: 1 kHz messages, a non-RT consumer that may stall up to 50 ms, gives $N \ge 50$. With a 2× safety factor, choose $N = 100$.

**Footprint.** For object size $s$ and slot alignment $a$:

$$M = N \cdot a \left\lceil \frac{s}{a} \right\rceil$$

Use $a = 64$ for objects touched by different cores to avoid false sharing (two cores writing different variables on one cache line).

**Sizing procedure**

1. Derive $\lambda_{max}$ and $W_{max}$ from the schedulability model and the consumer's worst-case behavior.
2. Add margin, then run a soak test with fault injection (stalled consumers, bursts).
3. Record `high_water()` per pool in production and alert when it exceeds a threshold, such as 70% of capacity.
4. Define behavior on exhaustion and test it deliberately.

---

### Cross-Thread Ownership Patterns

The RT thread should never wait on an allocator lock owned by a non-RT thread, and it should never free memory into a non-RT allocator. The safe pattern is **pool ownership by one thread with pointer hand-off through bounded lock-free queues**. A lock-free single-producer single-consumer (SPSC) queue is a bounded ring buffer in which each index is written by exactly one thread, so its operations never block.

```mermaid
sequenceDiagram
    participant RT as RT thread
    participant Q1 as Queue to non-RT
    participant NR as Non-RT thread
    participant Q2 as Return queue
    RT->>RT: create message from private pool
    RT->>Q1: push pointer
    NR->>Q1: pop pointer
    NR->>NR: process, may block or allocate
    NR->>Q2: push pointer back
    RT->>Q2: pop pointers each cycle
    RT->>RT: destroy message into private pool
```

**Example**

```cpp
#include <boost/lockfree/spsc_queue.hpp>
#include <cstdint>

struct Msg { std::uint64_t t_ns; float v[6]; };

constexpr std::size_t kMsgs = 256;

FixedPool<Msg, kMsgs> g_pool;   // owned by the RT thread only
// Queue capacity >= pool capacity, so a push can never fail while the pool is not exhausted.
boost::lockfree::spsc_queue<Msg*, boost::lockfree::capacity<kMsgs>> g_to_nonrt;
boost::lockfree::spsc_queue<Msg*, boost::lockfree::capacity<kMsgs>> g_from_nonrt;

// Called once per RT cycle. All loops are bounded by kMsgs.
void rt_publish(std::uint64_t now_ns, const float (&v)[6]) noexcept {
    Msg* back;
    while (g_from_nonrt.pop(back)) g_pool.destroy(back);       // reclaim returned messages

    if (Msg* m = g_pool.create()) {
        m->t_ns = now_ns;
        for (int i = 0; i < 6; ++i) m->v[i] = v[i];
        if (!g_to_nonrt.push(m)) g_pool.destroy(m);            // should not happen; drop safely
    } else {
        /* pool exhausted: count a drop, do not allocate */
    }
}

// Non-RT thread: may block, allocate, do I/O.
void nonrt_consume() {
    Msg* m;
    while (g_to_nonrt.pop(m)) {
        /* write to disk / network */
        while (!g_from_nonrt.push(m)) { /* return queue never full when sizing holds */ }
    }
}
```

**Key Points**

- The invariant `queue capacity ≥ pool capacity` makes queue overflow impossible, which removes an entire failure mode.
- Only the owner thread touches the pool's free list, so no atomics are needed inside it.
- Message contents must be trivially copyable or owned by the message. Pointers into other threads' heaps create hidden ownership.

---

### Huge Pages, TLB, and NUMA

#### Huge Pages

| Option | Mechanism | RT considerations |
| --- | --- | --- |
| Explicit huge pages (hugetlbfs) | `vm.nr_hugepages` reserved at boot or runtime; `mmap(... MAP_HUGETLB ...)` | Reserved up front, not swapped, no compaction at fault time. Best fit for large RT arenas. Reservation can fail on fragmented systems if done late; reserve at boot for large counts. |
| Transparent huge pages (THP) | Kernel promotes regions automatically; `khugepaged` scans in the background | Can add compaction latency at fault time and background activity. Commonly set to `madvise` or `never` on RT systems. |

Benefits: fewer page faults (one per 2 MiB instead of 512), and larger TLB reach. Costs: coarser granularity (a 2 MiB page is committed even if partially used) and the need for aligned, sized allocations.

#### NUMA

- Keep the RT thread, its memory, and its I/O device on the same NUMA node.
- Use `numactl --membind=N --cpunodebind=N`, or `mbind`/`set_mempolicy` in code, and prefault from the pinned RT thread.
- Disable automatic NUMA balancing (`kernel.numa_balancing=0`) on RT nodes, since balancing migrates pages by unmapping them temporarily.

#### Cache and Bandwidth Isolation (Advanced)

Cache Allocation Technology and Memory Bandwidth Allocation (Intel RDT via `resctrl`; comparable features such as Arm MPAM on some platforms) can partition last-level cache and memory bandwidth so non-RT workloads don't evict the RT working set. Availability depends on the CPU and kernel.

---

### System Configuration

#### Resource Limits and Service Definition

`/etc/security/limits.d/99-realtime.conf`:

```text
@realtime   -   rtprio    99
@realtime   -   memlock   unlimited
```

systemd unit fragment:

```ini
[Service]
LimitMEMLOCK=infinity
LimitRTPRIO=99
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=80
CPUAffinity=3
OOMScoreAdjust=-1000
MemorySwapMax=0
Environment=MALLOC_MMAP_MAX_=0 MALLOC_TRIM_THRESHOLD_=-1 MALLOC_ARENA_MAX=1 MALLOC_TOP_PAD_=16777216
```

#### Kernel Settings

| Setting | Purpose |
| --- | --- |
| `swapoff -a` or no swap partition | Removes swap-in latency risk entirely (`vm.swappiness=0` only discourages swapping) |
| `echo never > /sys/kernel/mm/transparent_hugepage/enabled` | Avoids THP compaction and khugepaged activity (or `madvise` if huge pages are requested explicitly) |
| `vm.compact_unevictable_allowed=0` | Prevents compaction from migrating mlocked pages. The default differs across kernels and PREEMPT_RT configurations **[Unverified]** |
| `kernel.numa_balancing=0` | Stops background page migration |
| `vm.min_free_kbytes` (raised) | Keeps a free-memory reserve so allocation in the kernel rarely enters direct reclaim |
| `vm.overcommit_memory=2` (optional) | Fails allocations early at init instead of invoking the OOM killer later; requires careful `overcommit_ratio` planning |
| `vm.nr_hugepages=N` | Reserves explicit huge pages |

#### Containers

- Grant locking and RT privileges explicitly: for Docker, `--ulimit memlock=-1:-1 --cap-add=IPC_LOCK --cap-add=SYS_NICE --cpuset-cpus=3`.
- Set cgroup memory limits with enough headroom for locked memory, and set swap limit to 0 (`memory.swap.max=0` in cgroup v2). Consider `memory.min` to protect the RT workload from reclaim.
- Kubernetes: use Guaranteed QoS with integer CPU requests and static CPU manager policy for core pinning. RT scheduling classes and memory locking in pods require deliberate configuration; verify in the actual cluster.

---

### Complete Initialization Example

**Example**

```cpp
// rt_memory_init.cpp
// Build: g++ -std=c++17 -O2 -pthread rt_memory_init.cpp -o rt_memory_init -Wl,-z,now
#include <malloc.h>
#include <pthread.h>
#include <sched.h>
#include <sys/mman.h>
#include <sys/resource.h>
#include <time.h>
#include <unistd.h>
#include <cerrno>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>

constexpr std::size_t kHeapPrefault  = 64u << 20;    // 64 MiB heap kept resident
constexpr std::size_t kStackPrefault = 512u << 10;   // 512 KiB of stack warmed
constexpr std::size_t kRtStackSize   = 1u << 20;     // explicit 1 MiB RT thread stack
constexpr int         kCycles        = 600000;       // 10 minutes at 1 kHz

[[noreturn]] static void fail(const char* msg) {
    std::fprintf(stderr, "init failure: %s (errno=%d: %s)\n", msg, errno, std::strerror(errno));
    std::exit(EXIT_FAILURE);
}

// 1. Configure glibc BEFORE any large allocation.
static void tune_malloc() {
    if (!mallopt(M_MMAP_MAX, 0))        fail("mallopt(M_MMAP_MAX)");
    if (!mallopt(M_TRIM_THRESHOLD, -1)) fail("mallopt(M_TRIM_THRESHOLD)");
    if (!mallopt(M_ARENA_MAX, 1))       fail("mallopt(M_ARENA_MAX)");
    if (!mallopt(M_TOP_PAD, 16 << 20))  fail("mallopt(M_TOP_PAD)");
}

// 2. Lock everything now and in the future.
static void lock_memory() {
    rlimit rl{};
    if (getrlimit(RLIMIT_MEMLOCK, &rl) == 0 && rl.rlim_cur != RLIM_INFINITY)
        std::fprintf(stderr, "warning: RLIMIT_MEMLOCK=%lu bytes\n",
                     static_cast<unsigned long>(rl.rlim_cur));
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) fail("mlockall");
}

// 3. Fault in and retain heap pages: write-touch, then free back into the (untrimmed) heap.
static void prefault_heap(std::size_t bytes) {
    void* p = std::malloc(bytes);
    if (!p) fail("malloc prefault");
    const std::size_t page = static_cast<std::size_t>(sysconf(_SC_PAGESIZE));
    volatile unsigned char* c = static_cast<volatile unsigned char*>(p);
    for (std::size_t i = 0; i < bytes; i += page) c[i] = 0;
    std::free(p);
}

template <std::size_t Bytes>
__attribute__((noinline)) static void prefault_stack() {
    unsigned char buf[Bytes];
    std::memset(buf, 0, Bytes);
    asm volatile("" : : "r"(buf) : "memory");
}

static long thread_faults() {
    rusage ru{};
    getrusage(RUSAGE_THREAD, &ru);
    return ru.ru_minflt + ru.ru_majflt;
}

static void* rt_main(void*) {
    prefault_stack<kStackPrefault>();                 // warm THIS thread's stack

    const long f0 = thread_faults();
    timespec next{};
    clock_gettime(CLOCK_MONOTONIC, &next);

    for (int cycle = 0; cycle < kCycles; ++cycle) {
        /* control step: no allocation, no locks, no I/O */
        next.tv_nsec += 1'000'000;                    // 1 ms period
        if (next.tv_nsec >= 1'000'000'000) { next.tv_nsec -= 1'000'000'000; ++next.tv_sec; }
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, nullptr);
    }

    std::printf("rt-loop: cycles=%d faults_delta=%ld\n", kCycles, thread_faults() - f0);
    return nullptr;
}

int main() {
    tune_malloc();                    // 1
    lock_memory();                    // 2
    prefault_heap(kHeapPrefault);     // 3
    std::puts("init: memory locked and heap prefaulted");
    // 4. Construct pools/arenas here (statics or from the prefaulted heap).

    pthread_attr_t attr;
    pthread_attr_init(&attr);
    pthread_attr_setstacksize(&attr, kRtStackSize);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    sched_param sp{};
    sp.sched_priority = 80;
    pthread_attr_setschedparam(&attr, &sp);
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(3, &set);
    pthread_attr_setaffinity_np(&attr, sizeof(set), &set);

    pthread_t th;
    if (int rc = pthread_create(&th, &attr, rt_main, nullptr); rc != 0) { errno = rc; fail("pthread_create"); }
    pthread_join(th, nullptr);
    return 0;
}
```

**Output**

Illustrative output (values vary by system):

```text
init: memory locked and heap prefaulted
rt-loop: cycles=600000 faults_delta=0
```

A non-zero `faults_delta` means something in the steady-state path still touches unmapped memory.

**Key Points**

- The order matters: `mallopt` → `mlockall` → prefault → create threads.
- Creating the RT thread with explicit attributes avoids inheriting a default 8 MiB locked stack and avoids setting priority after the thread already started running.
- Use `RUSAGE_THREAD` (Linux-specific) for per-thread counters; `RUSAGE_SELF` mixes in all threads.

---

### Detection and Verification

#### Tools

| Goal | Tool / method |
| --- | --- |
| Confirm locked memory | `grep VmLck /proc/<pid>/status`; `grep Locked /proc/<pid>/smaps_rollup` |
| Count faults during the RT loop | `getrusage(RUSAGE_THREAD)` deltas; `perf stat -e minor-faults,major-faults -p <pid>` |
| Find where faults occur | `perf record -e page-faults -g -p <pid>`; `trace-cmd record -e exceptions:page_fault_user` |
| Confirm no memory syscalls in steady state | `strace -f -e trace=memory -p <pid>` (expect no `mmap`, `munmap`, `brk`, `madvise`, `mprotect`) |
| Check residency of a range | `mincore()` |
| Catch allocation in RT code | RealtimeSanitizer (Clang 20+, `-fsanitize=realtime` with `[[clang::nonblocking]]`), custom `operator new` trap, `LD_PRELOAD` malloc interposer |
| Stack usage limits | `-fstack-usage`, `-Wstack-usage=N`, `-Wvla`, `-Walloca` |
| Measure end-to-end jitter | `cyclictest -m -p 95 -a 3 -t1 -n -i 1000` (with `-m` locking memory), plus in-application cycle-time histograms |
| Heap growth monitoring | `mallinfo2()`, pool `high_water()` counters |

**Example: allocation trap for test builds**

```cpp
#include <atomic>
#include <cstdlib>
#include <new>

thread_local bool tl_in_rt_section = false;
std::atomic<unsigned long> g_rt_alloc_violations{0};

struct RtSection {
    RtSection()  { tl_in_rt_section = true; }
    ~RtSection() { tl_in_rt_section = false; }
};

static void note_violation() {
    g_rt_alloc_violations.fetch_add(1, std::memory_order_relaxed);
#ifndef NDEBUG
    std::abort();                       // fail loudly in debug/test builds
#endif
}

void* operator new(std::size_t n) {
    if (tl_in_rt_section) note_violation();
    if (void* p = std::malloc(n)) return p;
    throw std::bad_alloc{};
}
void operator delete(void* p) noexcept {
    if (!p) return;
    if (tl_in_rt_section) note_violation();
    std::free(p);
}
void operator delete(void* p, std::size_t) noexcept { operator delete(p); }
// Also replace operator new[]/delete[] and the std::align_val_t overloads in a real trap.
```

Wrap the RT loop body in `RtSection guard;` in test builds, and assert `g_rt_alloc_violations == 0` after the run.

**Example: RealtimeSanitizer annotation (Clang 20+)**

```cpp
// clang++ -std=c++20 -fsanitize=realtime -g main.cpp
void control_step(const Sample& in, Command& out) [[clang::nonblocking]] {
    // RTSan reports malloc/free, mutex locks, and other blocking calls made from here
}
```

**Verification checklist (CI and commissioning)**

1. `mlockall` returns success; `VmLck` roughly equals RSS.
2. Zero minor and major faults in the RT thread after warm-up, over a soak run (hours) under stress load (CPU, memory pressure, I/O).
3. Zero allocation-trap hits, and no memory syscalls from the RT thread in `strace`.
4. Pool high-water marks well below capacity under worst-case load; exhaustion path exercised in a test.
5. Cycle-time histogram (max, 99.99th percentile) within budget on the target hardware, not only on a development machine.

---

### Language, Framework, and Standards Notes

#### C++

- Prefer allocation-free designs: fixed-capacity containers, pool deleters with `unique_ptr`, `pmr` with a null upstream.
- Build RT modules with `-fno-exceptions` where feasible, or guarantee no throws on the RT path.
- Keep object construction (which may allocate) in `on_configure`-style init hooks, and keep the RT `update()` allocation-free.

#### Rust

- Use `libc::mlockall` for locking; `heapless` (fixed-capacity `Vec`, `String`, queues) and pre-sized `Vec::with_capacity` for containers.
- A custom `#[global_allocator]` that aborts or counts when an RT flag is set catches accidental allocation in tests (the `assert_no_alloc` crate implements this pattern). RTSan bindings exist for annotating nonblocking functions.
- Split ownership types (producer/consumer handles) enforce single-owner pool discipline statically.

#### ROS 2 and Robotics Frameworks

- ROS 2 real-time guidance is to preallocate messages and objects at configuration time, use fixed-size or bounded message fields, use loaned messages where the middleware supports them, and keep allocation out of the control loop. `ros2_control` controllers follow the convention of allocating in lifecycle configuration callbacks and keeping `update()` allocation-free.
- Demo and support packages (such as the `pendulum_control` demo and TLSF allocator support in `realtime_support`) show the pattern of `mlockall`, prefaulting, and a TLSF-backed allocator. Package names and APIs may vary by ROS 2 distribution **[Unverified]**.
- EtherCAT masters and fieldbus stacks use fixed process-image buffers allocated at startup; keep the master's RT thread free of allocation as well.

#### RTOS and Embedded

| Platform | Facilities |
| --- | --- |
| FreeRTOS | Static allocation APIs (`xTaskCreateStatic`, `configSUPPORT_STATIC_ALLOCATION`); heap implementations `heap_1` (no free) through `heap_5` (multiple regions) |
| Zephyr | `k_mem_slab` (fixed-block), `k_heap`; static thread stacks |
| RTEMS / VxWorks | Partitions and fixed-block memory pools |
| Bare metal | Linker-script-defined regions, static pools, no MMU faults |

#### Coding Standards

| Standard | Relevant rule |
| --- | --- |
| MISRA C:2012 | Dir 4.12 (dynamic memory allocation shall not be used); Rule 21.3 (`<stdlib.h>` allocation functions shall not be used) |
| JSF AV C++ | Rule 206 (no allocation/deallocation from the free store after initialization) |
| AUTOSAR C++14 | A18-5-5 (memory management functions shall have deterministic behavior with a worst-case execution time, avoid fragmentation, avoid running out of memory, avoid mismatched allocation/deallocation, and not depend on non-deterministic kernel calls) |
| NASA/JPL "Power of Ten" | Rule 3 (no dynamic memory allocation after initialization) |

Safety standards (IEC 61508, ISO 26262, DO-178C) place further requirements on resource usage and freedom from interference; consult the applicable standard and assessor for project-specific obligations.

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Calling `mlockall` but ignoring failure | Unlocked RT process, intermittent latency | Abort startup on error; check limits in service files |
| Prefaulting by reading | Zero-page mapping, later copy-on-write faults | Write one byte per page |
| Freed prefault block returned to the OS | Refaults in steady state | Disable trimming and mmap; or avoid glibc malloc in RT |
| Creating threads after RT phase starts | Stack `mmap`, TLS allocation, page faults | Create all threads in init with explicit stack size |
| Default 8 MiB thread stacks under `MCL_FUTURE` | Hundreds of MiB locked | `pthread_attr_setstacksize` |
| Lazy PLT binding | First-call faults and loader work | `-Wl,-z,now`, avoid `dlopen` at runtime |
| Pool sized from average load | Exhaustion under bursts or consumer stalls | Size from $\lambda_{max} W_{max}$ with margin; monitor high-water |
| Hidden allocation in STL/library calls | Unbounded latency spikes | Allocation trap, RTSan, code review checklist |
| Freeing across threads into a non-RT allocator | Lock contention, priority inversion | Return memory to the owning pool via a bounded queue |
| Leaving THP enabled | Compaction stalls, khugepaged activity | Set `never` or `madvise`; use explicit huge pages |
| Swap left enabled | Major-fault risk under pressure | Disable swap or set cgroup swap limit to 0 |
| Testing only on a dev laptop | Misses target-specific behavior | Validate on target hardware and kernel under load |
| Logging or file I/O from the RT thread | Kernel allocation, page-cache faults, blocking | Hand records to a non-RT writer through a bounded queue |
| Locked memory exceeding container or cgroup limits | `ENOMEM` at startup or OOM kill | Budget locked memory; raise limits deliberately |

---

**Conclusion**

Deterministic memory behavior in real-time robotic software comes from combining three layers: OS-level locking and configuration (`mlockall`, limits, swap/THP/NUMA settings), init-time prefaulting of every region the RT thread will touch, and allocator discipline in which the RT thread uses only preallocated storage, fixed-block pools, arenas, or TLSF. Sizing pools from worst-case analysis, defining exhaustion behavior, keeping pool ownership single-threaded with queue-based hand-off, and continuously verifying zero faults and zero allocations on the target hardware turn memory from the largest source of latency jitter into a bounded, analyzable component of the schedule.

**Related Topics**

- Lock-free and wait-free queues and free lists for cross-thread message passing
- Linux PREEMPT_RT tuning: scheduling classes, CPU isolation (`isolcpus`, `nohz_full`), IRQ affinity
- Priority inversion protocols and blocking-time analysis
- WCET analysis and measurement-based timing (cyclictest, tracing, histograms)
- Huge pages, TLB behavior, and memory-system performance on ARM64 and x86-64
- NUMA-aware and cache-partitioned (RDT/MPAM) real-time design
- Zero-copy transports: shared memory, loaned messages, iceoryx, AF_XDP and io_uring registered buffers
- ROS 2 real-time design: executors, `realtime_tools`, ros2_control update loop
- Static analysis for stack usage and allocation-freedom (compiler flags, RTSan, coding standards)
- Memory safety and ownership models for embedded and RT systems (Rust `no_std`, MISRA/AUTOSAR guidelines)