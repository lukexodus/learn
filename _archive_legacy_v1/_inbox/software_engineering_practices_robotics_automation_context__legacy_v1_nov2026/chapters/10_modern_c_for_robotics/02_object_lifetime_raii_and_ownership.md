## Object Lifetime, RAII, and Ownership


### Overview

Robotics software manages resources that are far more dangerous to leak or double-release than memory: motor drivers that must be disabled on shutdown, serial ports, CAN sockets, GPU buffers, shared-memory segments, mutexes guarding actuator commands, and file handles for logs. C++ addresses this through deterministic object lifetime, where destructors run at well-defined points, and through **RAII** (Resource Acquisition Is Initialization), which binds a resource's lifetime to an object's lifetime. **Ownership** is the discipline of stating, in the type system, which entity is responsible for releasing a resource.

**Key Points**

- Every object has a storage duration (automatic, static, thread, dynamic) and a lifetime that begins after initialization completes and ends when destruction begins.
- RAII acquires resources in constructors and releases them in destructors, so cleanup happens on every exit path, including early returns and exceptions.
- Ownership should be explicit: `std::unique_ptr` for exclusive ownership, `std::shared_ptr` for shared ownership, raw pointers and references for non-owning access.
- Destructors should not throw. Since C++11, destructors are implicitly `noexcept` unless a member or base says otherwise.
- Non-owning views (`std::span`, `std::string_view`, references, raw pointers) are the most common source of lifetime bugs.
- Behavior described here follows the ISO C++ standard. Details such as optimizer behavior, elision, and exact destruction timing of temporaries in edge cases can vary by compiler and standard version.

### Object Lifetime Fundamentals

#### Storage Duration

| Storage duration | Where it lives | Lifetime ends | Robotics example |
| --- | --- | --- | --- |
| Automatic | Stack (typically) | End of enclosing scope | Local `Pose`, scoped lock |
| Static | Program image | Program exit | Global logger, singleton config |
| Thread | Per-thread storage | Thread exit | `thread_local` scratch buffer in a control thread |
| Dynamic | Heap (via `new`, allocators) | Explicit `delete` or owner destruction | Point cloud buffer, trajectory plan |

#### Lifetime Phases

An object's lifetime begins when its storage is obtained and its initialization completes (for class types, when the constructor finishes). It ends when the destructor starts. Accessing an object outside its lifetime is undefined behavior.

```mermaid
stateDiagram-v2
    [*] --> StorageObtained
    StorageObtained --> Constructing: constructor starts
    Constructing --> Alive: constructor completes
    Constructing --> StorageObtained: constructor throws (members already built are destroyed)
    Alive --> Destroying: destructor starts
    Destroying --> StorageReleased: destructor completes
    StorageReleased --> [*]
```

#### Order of Construction and Destruction

- Base classes are constructed first, in declaration order, then members in declaration order (not initializer-list order), then the constructor body runs.
- Destruction runs in exact reverse order.
- Local objects are destroyed in reverse order of declaration when the scope exits.
- Temporaries are destroyed at the end of the full-expression, unless bound to a reference, which extends their lifetime to that of the reference (with specific exceptions, such as a temporary bound to a reference member in a constructor initializer).

**Example**

```cpp
#include <iostream>
#include <string>

struct Trace {
    std::string name;
    explicit Trace(std::string n) : name(std::move(n)) { std::cout << "ctor " << name << '\n'; }
    ~Trace() { std::cout << "dtor " << name << '\n'; }
};

struct Arm {
    Trace shoulder{"shoulder"};
    Trace elbow{"elbow"};
    Arm() { std::cout << "Arm ready\n"; }
    ~Arm() { std::cout << "Arm shutdown\n"; }
};

int main() {
    Trace a{"a"};
    Arm arm;
    Trace b{"b"};
}
```

**Output**



```
ctor a
ctor shoulder
ctor elbow
Arm ready
ctor b
dtor b
Arm shutdown
dtor elbow
dtor shoulder
dtor a
```

#### Constructor Exceptions

If a constructor throws, the object never becomes alive. Its destructor does not run, but fully constructed members and bases are destroyed. This is why members should themselves be RAII types: a raw resource acquired in a constructor body before a throwing statement leaks unless a member owns it.

```cpp
class BadController {
    int fd_;
    Buffer* buf_;
public:
    BadController() : fd_(open("/dev/ttyUSB0", O_RDWR)) {
        buf_ = new Buffer(4096);          // if this throws, fd_ leaks
        configure(fd_);                   // if this throws, both leak
    }
    ~BadController() { delete buf_; close(fd_); }   // never runs if ctor throws
};
```

The fix is to make each resource a member with its own RAII wrapper, covered below.

### RAII

#### The Idiom

1. Acquire the resource in the constructor. If acquisition fails, throw (or otherwise report failure) so no half-valid object exists.
2. Release the resource in the destructor.
3. Delete or define copy semantics deliberately (usually non-copyable, movable).
4. Never expose the raw resource in a way that lets callers release it independently, unless the API is explicitly a release/adopt pair.

```mermaid
flowchart TD
    A[Enter scope] --> B[Construct guard: acquire resource]
    B --> C{Work}
    C -->|normal return| D[Scope exit]
    C -->|early return| D
    C -->|exception thrown| E[Stack unwinding]
    E --> D
    D --> F[Destructor runs: release resource]
```

#### Standard Library RAII Types

| Type | Resource managed |
| --- | --- |
| `std::unique_ptr<T, D>` | Exclusive heap object or custom resource via deleter |
| `std::shared_ptr<T>` | Shared ownership with atomic reference count |
| `std::lock_guard`, `std::scoped_lock`, `std::unique_lock` | Mutex ownership |
| `std::jthread` (C++20) | Thread (joins on destruction) |
| `std::fstream` family | File handles |
| `std::vector`, `std::string` | Dynamic arrays |

`std::thread` is a notable non-RAII case: destroying a joinable `std::thread` calls `std::terminate`. Prefer `std::jthread` on C++20 or wrap it.

#### Writing a Custom RAII Wrapper

A file-descriptor wrapper that is move-only, with exception-safe construction:

```cpp
#include <fcntl.h>
#include <unistd.h>
#include <stdexcept>
#include <system_error>
#include <utility>

class FileDescriptor {
    int fd_ = -1;
public:
    FileDescriptor() = default;

    explicit FileDescriptor(const char* path, int flags) : fd_(::open(path, flags)) {
        if (fd_ < 0) throw std::system_error(errno, std::generic_category(), "open failed");
    }

    ~FileDescriptor() { reset(); }

    FileDescriptor(const FileDescriptor&) = delete;
    FileDescriptor& operator=(const FileDescriptor&) = delete;

    FileDescriptor(FileDescriptor&& other) noexcept : fd_(std::exchange(other.fd_, -1)) {}

    FileDescriptor& operator=(FileDescriptor&& other) noexcept {
        if (this != &other) {
            reset();
            fd_ = std::exchange(other.fd_, -1);
        }
        return *this;
    }

    int get() const noexcept { return fd_; }
    explicit operator bool() const noexcept { return fd_ >= 0; }

    int release() noexcept { return std::exchange(fd_, -1); }   // give up ownership

    void reset() noexcept {
        if (fd_ >= 0) { ::close(fd_); fd_ = -1; }
    }
};
```

**Key Points**

- `std::exchange` in the move operations guarantees the source is left in a valid, empty state.
- `reset()` and the destructor are `noexcept`; errors from `close` cannot be reported by throwing from a destructor. If close errors matter, provide an explicit `close()` method that returns or throws, and let the destructor act as a best-effort fallback.
- Self-move-assignment is guarded.

#### RAII for Actuator Safety

RAII is not limited to memory. It can enforce a safe state on every exit path:

```cpp
class MotorEnableGuard {
    MotorDriver& motor_;
public:
    explicit MotorEnableGuard(MotorDriver& m) : motor_(m) { motor_.enable(); }
    ~MotorEnableGuard() noexcept {
        try { motor_.disable(); }          // must not propagate exceptions
        catch (...) { /* log via a non-throwing path */ }
    }
    MotorEnableGuard(const MotorEnableGuard&) = delete;
    MotorEnableGuard& operator=(const MotorEnableGuard&) = delete;
};

void runTrajectory(MotorDriver& motor, const Trajectory& t) {
    MotorEnableGuard guard(motor);
    for (const auto& p : t.points()) {
        motor.setPosition(p);              // if this throws, motor is still disabled
    }
}
```

This pattern does not replace hardware-level safety (watchdogs, emergency stops). It complements them for software-detected failures. A crash, `std::terminate`, or power loss will not run destructors.

#### Scope Guards

For one-off cleanup without writing a class, a generic scope guard is useful. C++ standard library does not include one in C++23 (`std::experimental::scope_exit` exists in the Library Fundamentals TS and has uneven availability [Unverified for specific toolchains]), so a minimal version is common:

```cpp
#include <utility>

template <class F>
class ScopeExit {
    F f_;
    bool active_ = true;
public:
    explicit ScopeExit(F f) : f_(std::move(f)) {}
    ScopeExit(ScopeExit&& o) noexcept : f_(std::move(o.f_)), active_(std::exchange(o.active_, false)) {}
    ScopeExit(const ScopeExit&) = delete;
    ScopeExit& operator=(const ScopeExit&) = delete;
    ~ScopeExit() { if (active_) f_(); }
    void dismiss() noexcept { active_ = false; }
};

// CTAD (C++17) deduces F from the lambda
void example(int fd) {
    ScopeExit closer([fd] { ::close(fd); });
    // ... work ...
}
```

### Ownership

#### Ownership Categories

```mermaid
flowchart LR
    R[Resource] --- U[Unique owner: std::unique_ptr / value member]
    R --- S[Shared owners: std::shared_ptr]
    R -.observes.- W[Non-owning: T*, T&, std::weak_ptr, std::span]
```

| Need | Preferred type | Notes |
| --- | --- | --- |
| Object owned by the enclosing scope | Value (local variable) | Cheapest and simplest |
| Object owned by another object | Value or `std::unique_ptr` member | Use `unique_ptr` for polymorphism or incomplete types |
| Exactly one owner, transferable | `std::unique_ptr<T>` | Move-only |
| Genuinely shared lifetime | `std::shared_ptr<T>` | Atomic refcount cost; can hide lifetime design |
| Observe, may outlive owner | `std::weak_ptr<T>` | Must `lock()` before use |
| Observe, guaranteed to outlive use | `T&` or `T*` | Non-owning by convention |
| Contiguous range view | `std::span<T>` (C++20) | Non-owning |

#### `std::unique_ptr`

```cpp
#include <memory>
#include <vector>

struct Sensor {
    virtual ~Sensor() = default;
    virtual double read() = 0;
};

struct Lidar final : Sensor { double read() override { return 4.2; } };

class SensorHub {
    std::vector<std::unique_ptr<Sensor>> sensors_;   // hub exclusively owns sensors
public:
    void add(std::unique_ptr<Sensor> s) { sensors_.push_back(std::move(s)); }  // sink parameter
    Sensor* find(std::size_t i) { return i < sensors_.size() ? sensors_[i].get() : nullptr; }
};

std::unique_ptr<Sensor> makeLidar() { return std::make_unique<Lidar>(); }   // factory returns ownership

int main() {
    SensorHub hub;
    hub.add(makeLidar());
    if (Sensor* s = hub.find(0)) s->read();          // raw pointer = non-owning use
}
```

**Custom deleters** turn C handles into owned resources:

```cpp
struct FileCloser { void operator()(FILE* f) const noexcept { if (f) std::fclose(f); } };
using UniqueFile = std::unique_ptr<FILE, FileCloser>;

UniqueFile log{std::fopen("run.log", "w")};
```

`unique_ptr<T[]>` handles arrays, though `std::vector` or `std::array` is usually preferable.

#### `std::shared_ptr` and `std::weak_ptr`

Use shared ownership when lifetime is determined by multiple independent holders, for example a map or point cloud consumed by several asynchronous pipeline stages.

```cpp
#include <memory>
#include <vector>

struct PointCloud { std::vector<float> xyz; };

void publish(std::shared_ptr<const PointCloud> cloud);   // shares an immutable snapshot
void track(std::shared_ptr<const PointCloud> cloud);

void onScan() {
    auto cloud = std::make_shared<const PointCloud>(PointCloud{/*...*/});
    publish(cloud);        // refcount increments (atomically)
    track(cloud);
}   // freed when the last holder releases
```

**Key Points**

- Prefer `std::make_shared` over `shared_ptr<T>(new T)`; it performs one allocation and avoids a leak window in some expression orderings.
- `shared_ptr<const T>` for immutable data is a common thread-safe publishing pattern. The reference count is thread-safe, but the pointee is not automatically protected against concurrent mutation.
- Copying a `shared_ptr` from multiple threads to the same *variable* without synchronization is a data race. Use separate copies or `std::atomic<std::shared_ptr<T>>` (C++20; implementation availability varies).
- Reference cycles leak. Break them with `weak_ptr` for back-references:

```cpp
struct Node : std::enable_shared_from_this<Node> {
    std::shared_ptr<Node> child;
    std::weak_ptr<Node> parent;      // avoids cycle
};

void use(const std::weak_ptr<Node>& w) {
    if (auto sp = w.lock()) {        // atomically promotes if still alive
        // safe to use *sp for the duration of sp
    }
}
```

- `shared_from_this()` is only valid once the object is already owned by a `shared_ptr`. Calling it in the constructor is undefined in practice (throws `bad_weak_ptr` since C++17).
- The refcount adds atomic operations, and destruction of the last reference occurs on whichever thread releases it, which may run an expensive destructor in a latency-sensitive thread [Inference: profile before assuming impact].

#### Passing Ownership Through APIs

Function signatures document ownership. The following conventions follow the C++ Core Guidelines:

| Signature | Meaning |
| --- | --- |
| `void f(Widget&)` / `void f(const Widget&)` | Uses, does not own; caller retains ownership |
| `void f(Widget*)` | Uses, may be null, does not own |
| `void f(std::unique_ptr<Widget>)` | Takes ownership (sink) |
| `void f(std::unique_ptr<Widget>&)` | May reseat the caller's pointer (rare) |
| `void f(std::shared_ptr<Widget>)` | Shares ownership (retains a copy) |
| `void f(const std::shared_ptr<Widget>&)` | Might retain a copy; use sparingly |
| `std::unique_ptr<Widget> f()` | Transfers ownership to caller |
| `Widget f()` | Returns by value; move or elision applies |

Do not pass `shared_ptr` merely to use an object. Pass `const Widget&` or `Widget*` instead, extracting with `*ptr` at the call site.

### Rule of Zero, Three, and Five

- **Rule of Zero:** prefer classes that declare none of the special member functions, because all members are RAII types that already handle copy, move, and destruction correctly.
- **Rule of Three (pre-C++11):** if you declare a destructor, copy constructor, or copy assignment, you likely need all three.
- **Rule of Five (C++11+):** add move constructor and move assignment to that set.

```cpp
// Rule of Zero: all members manage themselves
class TrajectoryPlanner {
    std::vector<Waypoint> waypoints_;
    std::unique_ptr<CostModel> model_;
    std::string name_;
public:
    TrajectoryPlanner(std::string n, std::unique_ptr<CostModel> m)
        : model_(std::move(m)), name_(std::move(n)) {}
    // implicit dtor, move ctor, move assign are correct; copy is implicitly deleted (unique_ptr)
};
```

```cpp
// Rule of Five: class directly owns a raw resource
class SharedMemorySegment {
    void* addr_ = nullptr;
    std::size_t size_ = 0;
public:
    SharedMemorySegment(const char* name, std::size_t size);
    ~SharedMemorySegment();
    SharedMemorySegment(const SharedMemorySegment&) = delete;
    SharedMemorySegment& operator=(const SharedMemorySegment&) = delete;
    SharedMemorySegment(SharedMemorySegment&&) noexcept;
    SharedMemorySegment& operator=(SharedMemorySegment&&) noexcept;
};
```

Mark move operations `noexcept`. `std::vector` relocates elements using move only when the move constructor is `noexcept` (otherwise it copies, if copyable, to preserve the strong exception guarantee).

### Move Semantics and Ownership Transfer

A move transfers a resource and leaves the source in a *valid but unspecified* state (for standard library types) or a state your class defines.

```cpp
std::unique_ptr<Sensor> a = std::make_unique<Lidar>();
std::unique_ptr<Sensor> b = std::move(a);   // a is now null (guaranteed for unique_ptr)
```

Common mistakes:

- **`std::move` on a `const` object** produces a copy, not a move.
- **`return std::move(local);`** usually prevents copy elision. Return the local by name and let the compiler elide or move.
- **Using a moved-from object** other than to destroy or reassign it. For standard types the object is valid, but its value is unspecified (except types such as `unique_ptr` that specify null).

```cpp
std::vector<double> makeScan() {
    std::vector<double> scan(1080);
    // fill ...
    return scan;                 // NRVO or implicit move; no std::move
}
```

### Common Lifetime Bugs

#### Dangling References and Pointers

```cpp
const std::string& badName() {
    std::string s = "arm_left";
    return s;                          // dangling: s destroyed on return
}

std::string_view badView() {
    return std::string("temp");        // dangling: temporary destroyed at end of full-expression
}
```

Range-based `for` over a temporary's member can also dangle (before C++23's expanded temporary lifetime extension in range-for initializers, which compilers implement to varying degrees [Unverified per version]):

```cpp
for (auto x : makeConfig().values()) { }   // values() returns a reference into a temporary
```

#### Iterator and Pointer Invalidation

```cpp
std::vector<Pose> poses{/*...*/};
Pose* first = &poses[0];
poses.push_back(Pose{});   // may reallocate: `first` may now dangle
```

For a controller that hands out pointers into a container, prefer stable identifiers (indices or handles), `std::deque`/`std::list` (with their own trade-offs), or preallocated storage.

#### Lambda Capture Lifetimes

```cpp
void subscribe(EventBus& bus) {
    int threshold = 5;
    bus.onScan([&threshold](const Scan& s) {   // captures by reference
        /* threshold may be destroyed when callback runs later */
    });
}   // dangling reference if callback fires after return
```

Capture by value (or by `shared_ptr`/`weak_ptr` for objects) whenever a callback outlives its creating scope. Capturing `this` requires that the object outlives the callback, so pair it with explicit unsubscription in the destructor or capture `weak_from_this()` (C++17).

```cpp
class Controller : public std::enable_shared_from_this<Controller> {
public:
    void start(EventBus& bus) {
        bus.onScan([weak = weak_from_this()](const Scan& s) {
            if (auto self = weak.lock()) self->handle(s);   // safe if Controller was destroyed
        });
    }
    void handle(const Scan&);
};
```

#### Use After Move, Double Free, and Slicing

- Do not `delete` a pointer owned by a smart pointer, and do not construct two owning smart pointers from the same raw pointer (double free).
- Base classes with virtual functions need virtual destructors (or a protected non-virtual destructor) so that deleting through a base pointer destroys the derived object. Deleting a derived object through a non-virtual base pointer is undefined behavior.

#### Static Initialization Order Fiasco

Global and namespace-scope objects in different translation units have unspecified relative initialization order. A hardware manager referencing a logger that has not yet been constructed is undefined behavior. Mitigate with function-local statics (initialized on first use, thread-safe since C++11):

```cpp
Logger& logger() {
    static Logger instance;    // constructed on first call
    return instance;
}
```

`constinit` (C++20) guarantees constant initialization for static variables that permit it, avoiding the ordering issue entirely for those. Function-local statics also have destruction-order concerns at shutdown, because a destructor may run after another static it depends on has already been destroyed.

### Destructors and Exceptions

- Destructors are `noexcept` by default. If a destructor exits via an exception, `std::terminate` is called.
- During stack unwinding, a second exception escaping a destructor also terminates the program.
- Keep destructors simple: release resources, log through a non-throwing path, and avoid blocking on operations that may deadlock (for example, joining a thread that is waiting on the object being destroyed).

Providing an explicit fallible cleanup alongside a best-effort destructor:

```cpp
class LogFile {
    std::FILE* f_;
public:
    explicit LogFile(const char* p) : f_(std::fopen(p, "w")) {
        if (!f_) throw std::runtime_error("cannot open log");
    }
    void close() {                       // caller can handle failure
        if (f_ && std::fclose(f_) != 0) { f_ = nullptr; throw std::runtime_error("flush failed"); }
        f_ = nullptr;
    }
    ~LogFile() { if (f_) std::fclose(f_); }   // best effort, no throw
    LogFile(const LogFile&) = delete;
    LogFile& operator=(const LogFile&) = delete;
};
```

### Real-Time and Embedded Considerations

- **Avoid allocation in control loops.** RAII does not require the heap. Preallocate buffers during initialization and let RAII guard *ownership of the preallocated resource*.
- **Custom and polymorphic allocators** (`std::pmr`, C++17) let containers draw from a fixed arena:

```cpp
#include <memory_resource>
#include <array>

std::array<std::byte, 64 * 1024> arena;
std::pmr::monotonic_buffer_resource pool{arena.data(), arena.size(), std::pmr::null_memory_resource()};
std::pmr::vector<double> samples{&pool};   // allocates from arena; throws bad_alloc when exhausted
```

- **Exceptions in real-time paths:** some projects disable exceptions (`-fno-exceptions`) for predictable latency or code size. RAII still guarantees cleanup on normal control flow. Constructors then cannot signal failure by throwing, so use factory functions returning `std::expected` (C++23) or an `optional`/status type:

```cpp
static std::expected<FileDescriptor, std::error_code> open(const char* path, int flags) noexcept;
```

- **Releasing large objects on the wrong thread:** dropping the last `shared_ptr` inside a real-time thread can trigger a slow destructor or deallocation there [Inference: depends on allocator and object size]. A common mitigation is to hand objects back to a non-real-time thread for release.
- **Signal handlers and abnormal termination** bypass destructors. Do not rely on RAII for emergency-stop behavior; use hardware or OS-level mechanisms in addition.

### Ownership in Robotics Architectures

| Pattern | Ownership design |
| --- | --- |
| Hardware abstraction layer | Driver objects owned uniquely by a `RobotHardware` aggregate; controllers borrow references or non-owning handles |
| Sensor pipelines | Immutable data frames published as `shared_ptr<const Frame>`; stages hold shared references while processing |
| Callback/subscription systems | Subscriptions are RAII handles; destroying the handle unsubscribes |
| Plugin systems | Plugin instance owned by a `unique_ptr` with a custom deleter that calls the plugin's destroy function; the library handle must outlive all plugin objects |
| Message passing between threads | Move a `unique_ptr<Message>` through a queue to transfer ownership without copies |

**Example: subscription handle as RAII**

```cpp
class Subscription {
    EventBus* bus_ = nullptr;
    int id_ = -1;
public:
    Subscription() = default;
    Subscription(EventBus& b, int id) : bus_(&b), id_(id) {}
    ~Subscription() { reset(); }
    Subscription(const Subscription&) = delete;
    Subscription& operator=(const Subscription&) = delete;
    Subscription(Subscription&& o) noexcept
        : bus_(std::exchange(o.bus_, nullptr)), id_(std::exchange(o.id_, -1)) {}
    Subscription& operator=(Subscription&& o) noexcept {
        if (this != &o) { reset(); bus_ = std::exchange(o.bus_, nullptr); id_ = std::exchange(o.id_, -1); }
        return *this;
    }
    void reset() noexcept { if (bus_) { bus_->unsubscribe(id_); bus_ = nullptr; } }
};
```

**Example: plugin ownership with a custom deleter**

```cpp
struct PluginDeleter {
    void (*destroy)(Plugin*) = nullptr;
    void operator()(Plugin* p) const noexcept { if (p && destroy) destroy(p); }
};
using PluginPtr = std::unique_ptr<Plugin, PluginDeleter>;
// Declare the library handle BEFORE the PluginPtr in the owning class,
// so the plugin is destroyed first (reverse declaration order) and the library unloads last.
```

### Tooling for Verifying Lifetimes

| Tool | Detects |
| --- | --- |
| AddressSanitizer (`-fsanitize=address`) | Use-after-free, use-after-scope (with `-fsanitize-address-use-after-scope`), heap/stack overflows, leaks (via LeakSanitizer) |
| UndefinedBehaviorSanitizer (`-fsanitize=undefined`) | Misaligned access, invalid casts, and other UB |
| ThreadSanitizer (`-fsanitize=thread`) | Data races, including racy `shared_ptr` variable access |
| Valgrind (Memcheck) | Leaks and invalid accesses without recompiling |
| `clang-tidy` | `bugprone-use-after-move`, `cppcoreguidelines-owning-memory`, `modernize-make-unique`, `bugprone-dangling-handle` |
| Compiler warnings | `-Wall -Wextra -Wdangling-gsl` (Clang), `-Wdangling-reference` (GCC 13+) [Unverified for exact versions] |
| GSL `gsl::owner<T*>` | Annotates owning raw pointers in legacy code for analyzers |

Sanitizer builds are typically slower and use more memory, so run them in CI and simulation rather than on production robots. Sanitizers cannot be combined arbitrarily (for example, ASan and TSan are mutually exclusive).

### Best Practices Checklist

1. Default to automatic storage and value members. Reach for the heap only when needed.
2. Wrap every resource (memory, file, socket, mutex, thread, hardware enable state) in an RAII type.
3. Prefer the Rule of Zero. When a class directly owns a resource, implement or delete all five special members.
4. Make move operations `noexcept`.
5. Use `std::make_unique` and `std::make_shared`. Avoid naked `new` and `delete` in application code.
6. Default to `unique_ptr`. Use `shared_ptr` only for genuinely shared lifetime, and break cycles with `weak_ptr`.
7. Express ownership in signatures. Pass non-owning access by reference or pointer.
8. Never let destructors throw. Provide explicit fallible cleanup methods when failures matter.
9. Treat views (`span`, `string_view`, iterators, references) as borrowed and check that the owner outlives them.
10. Capture by value, or by `weak_ptr`, in callbacks that outlive their scope.
11. Declare members in the order that yields correct destruction order (dependencies declared first).
12. Combine RAII with hardware-level safety mechanisms rather than replacing them.

### Conclusion

Deterministic destruction is the core mechanism that makes C++ suitable for resource-critical robotics software. RAII turns cleanup into a property of scope, ownership types make responsibility visible in interfaces, and move semantics allow that responsibility to be transferred without copying. Most lifetime bugs come from non-owning references outliving their owners, from unclear ownership at API boundaries, and from resources managed manually. Consistent use of value semantics, `unique_ptr`, and small purpose-built RAII wrappers, verified with sanitizers and static analysis, addresses the majority of them.

**Related Topics**

- Move semantics and perfect forwarding
- Copy elision and return value optimization
- `std::shared_ptr` internals: control blocks, aliasing constructor, `enable_shared_from_this`
- Custom allocators and `std::pmr` for real-time systems
- Lock-free ownership handoff and `std::atomic<std::shared_ptr>`
- Exception safety guarantees (basic, strong, nothrow)
- Error handling without exceptions using `std::expected`
- Non-owning views: `std::span`, `std::string_view`, `std::mdspan`
- C++ Core Guidelines: resource management (R.*) and lifetime profile
- Thread lifecycle management with `std::jthread` and `std::stop_token`
- Plugin loading and ABI-stable ownership across shared libraries
- Static and dynamic analysis pipelines in CI (ASan, TSan, clang-tidy)