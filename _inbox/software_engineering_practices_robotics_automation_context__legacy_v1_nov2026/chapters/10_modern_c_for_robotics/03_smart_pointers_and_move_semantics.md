## Smart Pointers and Move Semantics


### Overview

Robotics software passes large, expensive-to-copy objects (point clouds, camera frames, trajectories, maps) between threads, drivers, and pipeline stages, and it owns resources that must be released exactly once (device handles, shared memory, sockets). **Smart pointers** are class templates that model ownership of a dynamically allocated object or resource. **Move semantics**, introduced in C++11, let the language transfer a resource from one object to another instead of copying it. Together they make ownership explicit, eliminate most manual `new`/`delete`, and reduce copying in data-heavy pipelines.

**Key Points**

- `std::unique_ptr` models exclusive ownership, is move-only, and typically has no overhead compared to a raw pointer (with a stateless deleter).
- `std::shared_ptr` models shared ownership using an atomic reference count stored in a control block.
- `std::weak_ptr` observes a `shared_ptr`-managed object without extending its lifetime and breaks reference cycles.
- `std::auto_ptr` was deprecated in C++11 and removed in C++17. Do not use it.
- An rvalue reference (`T&&`) binds to temporaries and to objects explicitly marked movable via `std::move`.
- `std::move` performs no move by itself. It is an unconditional cast to an rvalue reference. The move happens in the move constructor or move assignment operator that the cast selects.
- A moved-from object must remain valid and destructible. For standard library types its value is valid but unspecified, except for types with specified post-move states such as `unique_ptr` (null).
- Behavior described here follows the ISO C++ standard. Optimizer decisions, elision details, and performance can vary by compiler, standard library, and platform.

### Value Categories and Rvalue References

#### Lvalues, Prvalues, and Xvalues

C++11 refined expressions into value categories, which determine whether an expression can be moved from.

| Category | Meaning | Example |
| --- | --- | --- |
| lvalue | Has identity, cannot be moved from implicitly | `x`, `*p`, `arr[0]` |
| prvalue | Pure temporary with no identity | `42`, `Pose{}`, `f()` returning by value |
| xvalue | Has identity, resources may be taken ("expiring") | `std::move(x)`, `static_cast<T&&>(x)` |
| glvalue | lvalue or xvalue |  |
| rvalue | prvalue or xvalue |  |

```mermaid
flowchart TD
    E[Expression] --> G[glvalue: has identity]
    E --> R[rvalue: can be moved from]
    G --> L[lvalue]
    G --> X[xvalue]
    R --> X
    R --> P[prvalue]
```

#### Rvalue References

An rvalue reference `T&&` (where `T` is a concrete type, not a deduced template parameter) binds only to rvalues. A named rvalue reference is itself an lvalue inside the function body.

```cpp
#include <iostream>
#include <utility>

void take(int&)  { std::cout << "lvalue\n"; }
void take(int&&) { std::cout << "rvalue\n"; }

int main() {
    int a = 1;
    take(a);              // lvalue
    take(2);              // rvalue
    take(std::move(a));   // rvalue (xvalue)

    int&& r = 3;
    take(r);              // lvalue: r has a name
}
```

**Output**



```
lvalue
rvalue
rvalue
lvalue
```

### Move Semantics

#### Move Constructor and Move Assignment

A class that owns a resource can steal it from an expiring object. The following buffer type shows the pattern for a sensor frame:

```cpp
#include <algorithm>
#include <cstddef>
#include <utility>

class FrameBuffer {
    unsigned char* data_ = nullptr;
    std::size_t size_ = 0;
public:
    explicit FrameBuffer(std::size_t n) : data_(new unsigned char[n]), size_(n) {}

    ~FrameBuffer() { delete[] data_; }

    // Copy: deep, expensive
    FrameBuffer(const FrameBuffer& o) : data_(new unsigned char[o.size_]), size_(o.size_) {
        std::copy(o.data_, o.data_ + size_, data_);
    }
    FrameBuffer& operator=(const FrameBuffer& o) {
        if (this != &o) {
            FrameBuffer tmp(o);      // copy-and-swap: strong exception guarantee
            swap(tmp);
        }
        return *this;
    }

    // Move: cheap, non-throwing
    FrameBuffer(FrameBuffer&& o) noexcept
        : data_(std::exchange(o.data_, nullptr)), size_(std::exchange(o.size_, 0)) {}

    FrameBuffer& operator=(FrameBuffer&& o) noexcept {
        if (this != &o) {
            delete[] data_;
            data_ = std::exchange(o.data_, nullptr);
            size_ = std::exchange(o.size_, 0);
        }
        return *this;
    }

    void swap(FrameBuffer& o) noexcept {
        std::swap(data_, o.data_);
        std::swap(size_, o.size_);
    }

    std::size_t size() const noexcept { return size_; }
};
```

**Key Points**

- Move operations should be `noexcept`. `std::vector` reallocation uses `std::move_if_noexcept`, which copies (when a copy constructor exists) if the move constructor may throw, in order to preserve the strong exception guarantee.
- Leave the source in a state where destruction and assignment are safe (here, null pointer and zero size).
- Guard against self-move-assignment if your implementation would otherwise release resources before reading the source.

#### Special Member Function Generation Rules

| If you declare... | Implicit copy ctor/assign | Implicit move ctor/assign | Implicit dtor |
| --- | --- | --- | --- |
| Nothing | Generated | Generated | Generated |
| Destructor | Generated (deprecated behavior) | **Not generated** | User-provided |
| Copy ctor or copy assign | User-provided | **Not generated** | Generated |
| Move ctor or move assign | **Deleted** | Partially user-provided | Generated |

Consequence: declaring only a destructor silently disables moves, and moves fall back to (possibly expensive) copies. Prefer the **Rule of Zero** (declare none and let members manage themselves), or the **Rule of Five** (declare or `= default`/`= delete` all five deliberately).

#### `std::move` and `std::forward`

`std::move(x)` is effectively `static_cast<std::remove_reference_t<decltype(x)>&&>(x)`. `std::forward<T>(x)` conditionally casts, preserving the value category of a **forwarding reference**.

```cpp
#include <memory>
#include <utility>

template <class T, class... Args>
std::unique_ptr<T> makeOwned(Args&&... args) {          // Args&& = forwarding reference
    return std::unique_ptr<T>(new T(std::forward<Args>(args)...));   // perfect forwarding
}
```

A forwarding reference exists only when `T&&` appears with `T` deduced in the same function template (or `auto&&`). `const T&&` and `std::vector<T>&&` are plain rvalue references.

#### Pitfalls of `std::move`

```cpp
const FrameBuffer cf(10);
FrameBuffer a = std::move(cf);       // const rvalue cannot bind to FrameBuffer&&: COPY happens

FrameBuffer make() {
    FrameBuffer local(1024);
    return std::move(local);         // pessimization: inhibits NRVO (compilers may warn: -Wpessimizing-move)
}

FrameBuffer make2() {
    FrameBuffer local(1024);
    return local;                    // preferred: elision or implicit move
}
```

- Do not use a moved-from object except to destroy it or assign a new value (calling members that have no preconditions is valid for standard types but rarely meaningful).
- Since C++17, **guaranteed copy elision** applies when initializing an object from a prvalue of the same type (`FrameBuffer b = makeFrame();`), so no copy or move constructor is even required. Named return value optimization (NRVO) remains permitted but not guaranteed.
- Since C++20, an implicit move applies in more return situations (including returning rvalue references to locals and some by-value parameters), with details that vary by compiler version [Unverified for specific versions].

### `std::unique_ptr`

#### Semantics

- Sole owner. Copy construction and copy assignment are deleted. Move transfers ownership and nulls the source.
- Destroys the managed object through its deleter when the `unique_ptr` is destroyed or reset.
- Size equals a raw pointer when the deleter is empty (for example, a captureless function object). A function-pointer deleter or a capturing lambda deleter increases the size.
- Converts implicitly to `std::shared_ptr` on move.

```cpp
#include <memory>
#include <vector>
#include <cassert>

struct Actuator {
    virtual ~Actuator() = default;
    virtual void command(double v) = 0;
};
struct ServoActuator final : Actuator { void command(double) override {} };

int main() {
    auto a = std::make_unique<ServoActuator>();      // C++14
    assert(a);

    std::unique_ptr<Actuator> base = std::move(a);   // ownership transferred, upcast
    assert(!a && base);                              // a is guaranteed null

    std::vector<std::unique_ptr<Actuator>> bank;
    bank.push_back(std::move(base));                 // vector holds move-only elements
    bank.push_back(std::make_unique<ServoActuator>());

    Actuator* raw = bank[0].get();                   // non-owning observation
    raw->command(0.5);

    bank[0].reset();                                 // destroys the first actuator now
    Actuator* released = bank[1].release();          // gives up ownership WITHOUT deleting
    delete released;                                 // caller is now responsible
}
```

#### Key Member Functions

| Function | Effect |
| --- | --- |
| `get()` | Returns the raw pointer, ownership unchanged |
| `release()` | Returns the raw pointer and relinquishes ownership (no delete) |
| `reset(p)` | Deletes the current object and takes `p` |
| `swap(o)` | Exchanges managed pointers |
| `operator bool` | True if non-null |
| `get_deleter()` | Access to the deleter object |

#### Custom Deleters

Deleters convert C-style resource handles into owned objects:

```cpp
#include <cstdio>
#include <memory>

struct FileCloser {
    void operator()(std::FILE* f) const noexcept { if (f) std::fclose(f); }
};
using UniqueFile = std::unique_ptr<std::FILE, FileCloser>;

// Function-pointer deleter (larger object, since the pointer is stored)
std::unique_ptr<std::FILE, decltype(&std::fclose)> f2{std::fopen("log.txt", "w"), &std::fclose};

// Lambda deleter (C++20 allows a captureless lambda in decltype directly)
auto closer = [](std::FILE* f) { if (f) std::fclose(f); };
std::unique_ptr<std::FILE, decltype(closer)> f3{std::fopen("log2.txt", "w"), closer};
```

The deleter is only invoked for a non-null pointer by the standard `default_delete`; a custom deleter should tolerate or be guarded against null as shown.

#### Arrays and Incomplete Types

- `std::unique_ptr<T[]>` uses `delete[]` and provides `operator[]`. Prefer `std::vector` or `std::array` unless you need a fixed-size heap array without size storage.
- `unique_ptr<T>` with an incomplete `T` works in class members (the pimpl idiom), provided the destructor and move operations are defined in a translation unit where `T` is complete.

```cpp
// driver.h
class Driver {
    struct Impl;
    std::unique_ptr<Impl> impl_;
public:
    Driver();
    ~Driver();                        // declared here, defined in driver.cpp
    Driver(Driver&&) noexcept;        // declared here, defined in driver.cpp
    Driver& operator=(Driver&&) noexcept;
};
```

#### Factories and Sink Parameters

```cpp
std::unique_ptr<Actuator> makeActuator(int id);        // factory: returns ownership

class Arm {
    std::vector<std::unique_ptr<Actuator>> joints_;
public:
    void addJoint(std::unique_ptr<Actuator> j) {       // sink: takes ownership
        joints_.push_back(std::move(j));
    }
};

Arm arm;
arm.addJoint(makeActuator(1));                         // temporary binds directly
auto j = makeActuator(2);
arm.addJoint(std::move(j));                            // explicit transfer required for lvalues
```

### `std::shared_ptr`

#### Semantics and Control Block

`shared_ptr` shares ownership among copies. Internally it holds a pointer to the object and a pointer to a **control block** containing the strong count, weak count, deleter, and allocator.

```mermaid
flowchart LR
    S1[shared_ptr A] --> O[Managed object]
    S2[shared_ptr B] --> O
    S1 --> C[Control block: strong count, weak count, deleter]
    S2 --> C
    W[weak_ptr] -.-> C
```

- Copying increments the strong count atomically. Destroying or resetting decrements it. The object is destroyed when the strong count reaches zero. The control block is freed when the weak count also reaches zero.
- Reference count operations are atomic, so distinct `shared_ptr` instances sharing ownership can be copied and destroyed from different threads safely. The pointed-to object itself is **not** protected, and concurrent access to the *same* `shared_ptr` variable (for example, one thread assigning while another reads) is a data race.
- The deleter is type-erased and is not part of the `shared_ptr` type, unlike `unique_ptr`.

```cpp
#include <iostream>
#include <memory>

struct Map { int id; ~Map() { std::cout << "Map " << id << " freed\n"; } };

int main() {
    auto m1 = std::make_shared<Map>(Map{7});      // one allocation: object + control block
    std::cout << m1.use_count() << '\n';          // 1
    {
        auto m2 = m1;                             // copy: count 2
        std::cout << m1.use_count() << '\n';      // 2
    }                                             // m2 destroyed: count 1
    std::cout << m1.use_count() << '\n';
}                                                  // m1 destroyed: "Map 7 freed"
```

**Output**



```
1
2
1
Map 7 freed
```

Note that `Map{7}` above creates a temporary that is then moved or copied into the allocation, and its own destructor also prints a message, so real output would include an additional earlier line from the temporary [Inference: exact output depends on elision and the constructed forms]. For clean traces, construct in place with `std::make_shared<Map>(7)` when the type has a suitable constructor.

#### `make_shared` vs `shared_ptr<T>(new T)`

| Aspect | `std::make_shared<T>(...)` | `std::shared_ptr<T>(new T(...))` |
| --- | --- | --- |
| Allocations | Typically one (object and control block together) | Two |
| Exception safety | Safe in argument lists | Historically leak-prone in some expression orderings (mostly resolved by C++17 evaluation rules) |
| Custom deleter | Not supported | Supported |
| Memory release | Object storage may persist until the last `weak_ptr` expires, since it shares an allocation with the control block | Object memory freed at strong count zero |
| Private/protected constructors | Cannot access them | Can be used from a member/friend context |

#### Aliasing Constructor

The aliasing constructor creates a `shared_ptr` that shares ownership with one object but points at another (typically a member or sub-object), keeping the owner alive:

```cpp
struct Robot { Pose pose; Battery battery; };

std::shared_ptr<Robot> robot = std::make_shared<Robot>();
std::shared_ptr<Pose> poseView(robot, &robot->pose);   // owns Robot, points at pose
robot.reset();                                          // Robot survives via poseView
```

#### `shared_ptr` of Immutable Data (Publish Pattern)

A common robotics pattern is to publish immutable snapshots to multiple consumers:

```cpp
#include <memory>
#include <mutex>

struct PointCloud { /* large data */ };

class CloudChannel {
    mutable std::mutex m_;
    std::shared_ptr<const PointCloud> latest_;
public:
    void publish(std::shared_ptr<const PointCloud> c) {
        std::lock_guard lock(m_);
        latest_ = std::move(c);
    }
    std::shared_ptr<const PointCloud> read() const {
        std::lock_guard lock(m_);
        return latest_;                 // copy under lock; consumer keeps the snapshot alive
    }
};
```

The mutex protects the `latest_` variable itself. Consumers then use their own copy without further locking because the pointee is never mutated. C++20 provides `std::atomic<std::shared_ptr<T>>` as an alternative, although implementations may not be lock-free and library support varies.

#### `enable_shared_from_this`

Use it when an object needs to hand out `shared_ptr`s to itself:

```cpp
class Node : public std::enable_shared_from_this<Node> {
public:
    std::shared_ptr<Node> self() { return shared_from_this(); }
};

auto n = std::make_shared<Node>();
auto s = n->self();                    // shares ownership with n
```

Calling `shared_from_this()` on an object not already owned by a `shared_ptr` throws `std::bad_weak_ptr` (since C++17). This includes calling it inside the constructor. Never construct a second independent `shared_ptr` from `this`, because that creates two control blocks and a double delete.

### `std::weak_ptr`

#### Purpose

A non-owning observer of a `shared_ptr`-managed object. It does not affect the strong count and can detect whether the object still exists.

```cpp
#include <memory>

struct Parent;
struct Child {
    std::weak_ptr<Parent> parent;      // back-reference: weak avoids a cycle
};
struct Parent {
    std::shared_ptr<Child> child;
};

void useParent(const Child& c) {
    if (auto p = c.parent.lock()) {    // atomic promotion; null if expired
        // p is a valid shared_ptr for the duration of this scope
    }
}
```

**Key Points**

- Use `lock()` for safe access. Avoid the `expired()` then `lock()` pattern as a check-then-act sequence, since the object can expire between the calls in multithreaded code. Call `lock()` once and test the result.
- Typical uses: cycle breaking, caches that must not keep objects alive, and callbacks that must not extend the lifetime of their target.
- Because `make_shared` places the object and control block in one allocation, the object's *memory* is not returned until all `weak_ptr`s are gone (its destructor still runs when the strong count hits zero).

#### Callback Safety Pattern

```cpp
class Controller : public std::enable_shared_from_this<Controller> {
public:
    void attach(EventBus& bus) {
        bus.onEvent([weak = weak_from_this()](const Event& e) {   // weak_from_this: C++17
            if (auto self = weak.lock()) self->handle(e);          // skip if destroyed
        });
    }
    void handle(const Event&);
};
```

### Choosing a Smart Pointer

```mermaid
flowchart TD
    A[Need to manage a resource?] -->|No: just use it| B[Reference, raw pointer, or span]
    A -->|Yes| C{Can it be a value or container member?}
    C -->|Yes| D[Use a value: Rule of Zero]
    C -->|No| E{Multiple independent owners?}
    E -->|No| F[std::unique_ptr]
    E -->|Yes| G[std::shared_ptr]
    G --> H{Back-reference or optional observer?}
    H -->|Yes| I[std::weak_ptr]
```

| Scenario | Recommended |
| --- | --- |
| Local object | Plain value |
| Polymorphic object owned by one owner | `unique_ptr<Base>` |
| C handle (FILE, fd, driver handle) | `unique_ptr` with custom deleter, or a dedicated RAII class |
| Immutable snapshot shared with many consumers | `shared_ptr<const T>` |
| Observer that must not keep object alive | `weak_ptr` |
| Function that only uses an object | `T&`, `const T&`, or `T*` |
| Hot real-time loop | Avoid per-cycle allocation and refcount traffic; prefer preallocated storage |

### Ownership in Function Signatures

| Signature | Meaning |
| --- | --- |
| `void f(T&)` / `void f(const T&)` | Uses the object, no ownership |
| `void f(T*)` | Uses the object, may be null, no ownership |
| `void f(std::unique_ptr<T>)` | Takes ownership |
| `void f(std::shared_ptr<T>)` | Shares ownership (retains a copy) |
| `void f(const std::shared_ptr<T>&)` | May or may not retain a copy |
| `void f(std::unique_ptr<T>&)` | May reseat the caller's pointer (unusual) |
| `std::unique_ptr<T> f()` | Returns ownership |

Do not pass a smart pointer when the function does not participate in ownership. Dereference at the call site and pass a reference.

### Moving Through Containers and Queues

Move-only types work in standard containers, and they enable ownership transfer across threads without copies:

```cpp
#include <condition_variable>
#include <memory>
#include <mutex>
#include <queue>

template <class T>
class MessageQueue {
    std::mutex m_;
    std::condition_variable cv_;
    std::queue<std::unique_ptr<T>> q_;
public:
    void push(std::unique_ptr<T> msg) {
        {
            std::lock_guard lock(m_);
            q_.push(std::move(msg));
        }
        cv_.notify_one();
    }
    std::unique_ptr<T> pop() {
        std::unique_lock lock(m_);
        cv_.wait(lock, [this] { return !q_.empty(); });
        auto msg = std::move(q_.front());
        q_.pop();
        return msg;
    }
};
```

Ownership of each message moves from the producer to the queue to the consumer. Only pointer-sized state is copied, and there is exactly one owner at every moment.

### Move Semantics in Standard Library Idioms

- `std::vector::push_back(T&&)` and `emplace_back(Args&&...)` construct elements by moving or forwarding.
- `std::swap` and `std::exchange` are built on moves. `std::exchange(obj, new_value)` returns the old value and assigns the new one, which is convenient for move constructors.
- `std::optional<T>`, `std::variant`, `std::pair`, and `std::tuple` are movable when their members are.
- `std::string` and `std::vector` use move to transfer their heap buffers. Small string optimization means moving a short `std::string` may still copy characters [Inference: implementation-specific].
- Lambdas capture move-only types with init-capture (C++14):

```cpp
auto job = [frame = std::make_unique<FrameBuffer>(4096)]() mutable {
    process(*frame);
};
auto task = std::move(job);            // closure is move-only because it holds a unique_ptr
```

`std::function` requires a copyable callable. `std::move_only_function` (C++23) accepts move-only callables, though standard library availability varies [Unverified for specific versions]. Until then, wrap move-only state in a `shared_ptr` or use a `packaged_task`-style type.

### Common Mistakes

| Mistake | Consequence | Fix |
| --- | --- | --- |
| Two `shared_ptr`s built from the same raw pointer | Two control blocks, double delete | Copy an existing `shared_ptr`, or use `enable_shared_from_this` |
| `shared_ptr<T>(this)` | Double delete | `shared_from_this()` |
| Using an object after `std::move` | Unspecified value or null dereference | Reassign or do not use |
| `return std::move(local)` | Blocks elision | `return local;` |
| `std::move` on a `const` object | Silent copy | Remove `const` or accept the copy |
| Reference cycles between `shared_ptr`s | Memory leak | Use `weak_ptr` for the back edge |
| Passing `shared_ptr` by value everywhere | Atomic refcount traffic | Pass `const T&` when not sharing |
| `unique_ptr<T>(raw)` in two places | Double delete | One owner only |
| Returning `unique_ptr::get()` and storing it | Dangling after owner dies | Store references only for the owner's lifetime |
| Missing `noexcept` on move operations | Containers copy instead of move | Mark moves `noexcept` |
| Arguments evaluated in an unspecified order with raw `new` | Potential leak (pre-C++17) | Use `make_unique`/`make_shared` |
| Deleting through a base pointer without a virtual destructor | Undefined behavior | Virtual destructor on polymorphic bases |
| Pimpl `unique_ptr` with destructor defaulted in the header | Compile error on incomplete type | Define destructor in the `.cpp` |

### Performance and Real-Time Considerations

- `unique_ptr` with an empty deleter is generally as cheap as a raw pointer. Compilers typically inline its operations, but the exact calling convention effects (a non-trivially-destructible type is usually passed by memory in common ABIs) can differ from raw pointers [Inference: verify on your target ABI].
- `shared_ptr` copies incur atomic increments and decrements, and its size is typically two pointers. Contended refcounts across cores can become a scalability bottleneck [Inference: profile your workload].
- The final release of a `shared_ptr` runs the object's destructor on whichever thread drops the last reference. In real-time control threads, hand large objects to a non-real-time thread for release, or avoid dynamic destruction there entirely.
- Allocation in a control loop is a latency hazard. Preallocate objects, use pools or `std::pmr` resources, and move pointers between lock-free queues instead of allocating per cycle.
- `std::allocate_shared` lets `shared_ptr` control blocks come from a custom allocator (for example, an arena).
- Moving small trivially-copyable types is the same as copying them. Move semantics pay off for types owning heap resources.

### Testing and Diagnostics

| Tool | Use |
| --- | --- |
| AddressSanitizer (`-fsanitize=address`) | Use-after-free, double free, leaks (via LeakSanitizer) |
| ThreadSanitizer (`-fsanitize=thread`) | Races on shared `shared_ptr` variables and pointees |
| `clang-tidy` `bugprone-use-after-move` | Flags use of moved-from objects |
| `clang-tidy` `modernize-make-unique`, `modernize-make-shared` | Replaces raw `new` |
| `clang-tidy` `performance-move-const-arg` | Flags ineffective moves such as `std::move` on `const` |
| Compiler warnings `-Wpessimizing-move`, `-Wredundant-move` | Detects harmful or redundant moves |

A simple instrumented type helps verify that moves happen where expected:

```cpp
#include <iostream>

struct Probe {
    Probe() { std::cout << "default\n"; }
    Probe(const Probe&) { std::cout << "copy\n"; }
    Probe(Probe&&) noexcept { std::cout << "move\n"; }
    Probe& operator=(const Probe&) { std::cout << "copy-assign\n"; return *this; }
    Probe& operator=(Probe&&) noexcept { std::cout << "move-assign\n"; return *this; }
};
```

### Best Practices Checklist

1. Prefer values and container members. Use smart pointers only when heap allocation or polymorphism requires them.
2. Default to `std::unique_ptr`. Move to `std::shared_ptr` only when ownership is truly shared.
3. Create with `std::make_unique` and `std::make_shared`. Avoid naked `new` and `delete`.
4. Use `weak_ptr` for back-references and non-owning observers of shared objects.
5. Pass by reference or raw pointer when the callee does not take part in ownership.
6. Accept `unique_ptr` by value to express ownership transfer (sink parameters).
7. Follow the Rule of Zero. If you own a raw resource, implement or delete all five special members.
8. Mark move constructors and move assignment operators `noexcept`.
9. Do not `return std::move(local)`. Do not `std::move` a `const` object.
10. Treat moved-from objects as valid-but-unspecified unless the type documents otherwise.
11. Use `shared_ptr<const T>` for immutable data shared across threads. Protect the pointer variable itself when it is mutated concurrently.
12. Keep allocation, deallocation, and refcount churn out of hard real-time loops.
13. Verify with sanitizers and `clang-tidy` in CI.

### Conclusion

Smart pointers convert ownership from a convention into something the compiler enforces, and move semantics make transferring that ownership cheap. `unique_ptr` covers the majority of ownership needs with essentially no overhead, `shared_ptr` handles genuinely shared data such as sensor snapshots, and `weak_ptr` prevents cycles and dangling callbacks. In robotics pipelines, combining these types with disciplined move operations yields code that avoids leaks and double frees, moves large data without copying, and makes ownership visible in every interface.

**Related Topics**

- Perfect forwarding and forwarding references
- Copy elision, NRVO, and guaranteed elision in C++17
- RAII wrappers for hardware handles
- `std::atomic<std::shared_ptr<T>>` and lock-free ownership handoff
- Custom allocators, `std::allocate_shared`, and `std::pmr`
- Lock-free SPSC queues for pointer handoff between real-time and non-real-time threads
- Exception safety guarantees and `noexcept` move operations
- `std::move_only_function` and type-erased callables
- Pimpl idiom and ABI stability
- Object pools and arena allocation in control loops
- Static analysis and sanitizer pipelines in CI