## Language Evolution from C++11 to C++23


### Overview

Between 2011 and 2023 the ISO C++ committee moved from a three-year-plus release cadence to a predictable three-year train (C++11, C++14, C++17, C++20, C++23). Each revision added features relevant to robotics and automation software, which needs deterministic latency, safe resource ownership, concurrency, and hardware-facing abstractions.

**Key Points**

- C++11 is the "modern C++" baseline: move semantics, smart pointers, lambdas, threads, `constexpr`.
- C++14 refined C++11 (generic lambdas, relaxed `constexpr`).
- C++17 added vocabulary types (`optional`, `variant`, `string_view`) and compile-time branching (`if constexpr`).
- C++20 was a major revision: concepts, ranges, coroutines, modules, `std::span`, `std::jthread`, `std::format`.
- C++23 improves error handling (`std::expected`), ergonomics (deducing `this`, `std::print`), and numerics (`std::mdspan`).
- Newer features often have uneven compiler and standard-library support. Verify against your toolchain before adopting them.

### Timeline

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 220" width="760" height="220" role="img">
<title>C++ Standards Timeline (svg_diagram)</title>
<rect width="760" height="220" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">C++ Standards Timeline (svg_diagram)</text>
<line x1="50" y1="110" x2="710" y2="110" stroke="#444" stroke-width="3" />
<circle cx="90" cy="110" r="9" fill="#2b6cb0" />
<circle cx="200" cy="110" r="9" fill="#2b6cb0" />
<circle cx="330" cy="110" r="9" fill="#2b6cb0" />
<circle cx="480" cy="110" r="9" fill="#2b6cb0" />
<circle cx="640" cy="110" r="9" fill="#2b6cb0" />
<g font-family="sans-serif" font-size="13" text-anchor="middle">
<text x="90" y="90" font-weight="bold">C++11</text>
<text x="90" y="140">move, lambda</text>
<text x="90" y="157">threads, smart ptr</text>
<text x="200" y="90" font-weight="bold">C++14</text>
<text x="200" y="140">generic lambda</text>
<text x="200" y="157">relaxed constexpr</text>
<text x="330" y="90" font-weight="bold">C++17</text>
<text x="330" y="140">optional, variant</text>
<text x="330" y="157">if constexpr</text>
<text x="480" y="90" font-weight="bold">C++20</text>
<text x="480" y="140">concepts, ranges</text>
<text x="480" y="157">coroutines, modules</text>
<text x="640" y="90" font-weight="bold">C++23</text>
<text x="640" y="140">expected, mdspan</text>
<text x="640" y="157">deducing this</text>
</g>
<g font-family="sans-serif" font-size="11" text-anchor="middle" fill="#666">
<text x="90" y="65">2011</text>
<text x="200" y="65">2014</text>
<text x="330" y="65">2017</text>
<text x="480" y="65">2020</text>
<text x="640" y="65">2023</text>
</g>
</svg>

```mermaid
flowchart LR
    A[C++11<br/>Ownership and concurrency] --> B[C++14<br/>Refinements]
    B --> C[C++17<br/>Vocabulary types<br/>Compile-time branching]
    C --> D[C++20<br/>Concepts, Ranges<br/>Coroutines, Modules]
    D --> E[C++23<br/>expected, mdspan<br/>Deducing this]
```

### C++11: The Modern C++ Foundation

#### Core Language Features

| Feature | Purpose | Robotics relevance |
| --- | --- | --- |
| `auto`, `decltype` | Type deduction | Less noise with long template types (Eigen, ROS message types) |
| Range-based `for` | Simple iteration | Iterate sensor arrays and waypoint lists |
| Lambdas | Inline callables | Callbacks for subscribers, timers, and actuator events |
| Rvalue references, move semantics | Avoid copies, transfer ownership | Move large point clouds and images without copying |
| `nullptr` | Type-safe null | Removes `0`/`NULL` ambiguity in driver APIs |
| `enum class` | Scoped enumerations | Robot states without namespace pollution |
| `constexpr` | Compile-time evaluation | Kinematic constants, lookup tables |
| `override`, `final` | Explicit virtual intent | Safer hardware abstraction hierarchies |
| Variadic templates | Type-safe variadic code | Generic message and logging utilities |
| `= default`, `= delete` | Explicit special members | Non-copyable hardware handles |
| `noexcept` | Non-throwing contract | Enables move optimizations, real-time paths |
| `static_assert` | Compile-time checks | Verify struct layout for wire protocols |
| Uniform (brace) initialization | Consistent init syntax | Prevents narrowing conversions |

#### Library Additions

- **Smart pointers:** `std::unique_ptr`, `std::shared_ptr`, `std::weak_ptr`.
- **Concurrency:** `std::thread`, `std::mutex`, `std::condition_variable`, `std::atomic`, `std::future`/`std::promise`, and a defined memory model.
- **Time:** `std::chrono` with `steady_clock` for monotonic timing.
- **Containers and utilities:** `std::array`, `std::unordered_map`, `std::tuple`, `std::function`, `std::bind`, `<random>`.

**Example**

```cpp
#include <atomic>
#include <chrono>
#include <memory>
#include <thread>
#include <vector>

enum class MotorState { Idle, Running, Fault };

class MotorDriver {
public:
    MotorDriver() = default;
    MotorDriver(const MotorDriver&) = delete;            // hardware handle: not copyable
    MotorDriver& operator=(const MotorDriver&) = delete;
    MotorDriver(MotorDriver&&) noexcept = default;       // but movable
    virtual ~MotorDriver() = default;
    virtual void setVelocity(double rad_s) = 0;
};

class StepperDriver final : public MotorDriver {
public:
    void setVelocity(double rad_s) override { /* write to hardware */ (void)rad_s; }
};

int main() {
    std::atomic<bool> running{true};
    std::unique_ptr<MotorDriver> motor{new StepperDriver};   // no make_unique until C++14

    std::thread control([&] {
        using clock = std::chrono::steady_clock;
        auto next = clock::now();
        while (running.load()) {
            motor->setVelocity(1.0);
            next += std::chrono::milliseconds(10);           // 100 Hz loop
            std::this_thread::sleep_until(next);
        }
    });

    std::this_thread::sleep_for(std::chrono::seconds(1));
    running = false;
    control.join();
}
```

The loop period relates to frequency as:

$$T = \frac{1}{f}$$

so a 100 Hz loop has $T = 10\,\text{ms}$. Using `sleep_until` against an accumulated deadline avoids cumulative drift, unlike `sleep_for`.

### C++14: Refinement

- **Generic lambdas:** `auto` parameters in lambdas.
- **Init-capture (move capture):** `[p = std::move(ptr)]`.
- **Return type deduction:** `auto` and `decltype(auto)` for functions.
- **Relaxed `constexpr`:** loops, local variables, and multiple statements allowed.
- **Variable templates:** `template<class T> constexpr T pi = T(3.14159265358979323846L);`
- **Library:** `std::make_unique`, `std::exchange`, `std::integer_sequence`, heterogeneous lookup in associative containers, chrono literals (`10ms`, `2s`), digit separators (`1'000'000`), `[[deprecated]]`.

**Example**

```cpp
#include <chrono>
#include <memory>
#include <utility>

using namespace std::chrono_literals;

template <class T>
constexpr T deg2rad = T(3.14159265358979323846L) / T(180);

constexpr double clampAngle(double a) {          // multi-statement constexpr (C++14)
    while (a > 180.0)  a -= 360.0;
    while (a < -180.0) a += 360.0;
    return a;
}

int main() {
    auto scale = [](auto v, auto k) { return v * k; };     // generic lambda
    auto motor = std::make_unique<int>(42);
    auto task  = [m = std::move(motor)] { return *m; };    // init-capture (move)
    constexpr auto period = 10ms;
    (void)scale; (void)task; (void)period;
    static_assert(clampAngle(370.0) == 10.0, "wrap");
}
```

### C++17: Vocabulary Types and Compile-Time Branching

#### Language

- **Structured bindings:** `auto [x, y] = point;`
- **`if constexpr`:** compile-time branch that discards the untaken branch during template instantiation.
- **`if`/`switch` with initializer:** `if (auto it = m.find(k); it != m.end())`.
- **Class template argument deduction (CTAD):** `std::pair p{1, 2.0};`
- **Fold expressions:** `(args + ...)`.
- **Inline variables:** header-only constants without ODR problems.
- **Guaranteed copy elision:** prvalues are materialized directly in the destination.
- **Attributes:** `[[nodiscard]]`, `[[maybe_unused]]`, `[[fallthrough]]`.
- **Nested namespace definitions:** `namespace robot::drivers {}`.
- **`noexcept` as part of the function type.**

#### Library

- `std::optional`, `std::variant`, `std::any`, `std::string_view`, `std::byte`.
- `std::filesystem` for logs and config directories.
- Parallel algorithms via execution policies (`std::execution::par`). Support varies by standard library implementation and may need extra dependencies such as TBB.
- `std::pmr` polymorphic memory resources for allocator control in latency-sensitive code.
- `std::scoped_lock`, `std::shared_mutex`, `std::clamp`, `std::gcd`/`std::lcm`.

**Example**

```cpp
#include <iostream>
#include <optional>
#include <string_view>
#include <type_traits>
#include <variant>

struct Idle {};
struct Moving { double target; };
struct Fault  { int code; };
using State = std::variant<Idle, Moving, Fault>;

template <class... Ts> struct overloaded : Ts... { using Ts::operator()...; };
template <class... Ts> overloaded(Ts...) -> overloaded<Ts...>;   // deduction guide

void describe(const State& s) {
    std::visit(overloaded{
        [](Idle)          { std::cout << "idle\n"; },
        [](const Moving& m) { std::cout << "moving to " << m.target << '\n'; },
        [](const Fault& f)  { std::cout << "fault " << f.code << '\n'; }
    }, s);
}

template <class T>
auto serialize(const T& v) {
    if constexpr (std::is_integral_v<T>) return static_cast<long long>(v);
    else                                 return v.toBytes();   // only instantiated for non-integral T
}

std::optional<double> readRange(bool ok) {
    if (ok) return 1.25;
    return std::nullopt;
}

template <class... Ts>
auto sum(Ts... xs) { return (xs + ...); }                      // fold expression

int main() {
    describe(Moving{3.14});
    if (auto r = readRange(true); r) std::cout << *r << '\n';
    auto [a, b] = std::pair{1, 2};
    std::cout << sum(a, b, 3) << '\n';
}
```

**Output**



```
moving to 3.14
1.25
6
```

### C++20: Major Revision

#### Language Features

**Concepts** constrain templates with named, checkable requirements and produce clearer diagnostics.

```cpp
#include <concepts>
#include <cstddef>

template <class T>
concept Sensor = requires(T s) {
    { s.read() } -> std::convertible_to<double>;
    { s.id() }   -> std::same_as<std::size_t>;
};

template <Sensor S>
double sample(S& s) { return s.read(); }
```

**Three-way comparison (`<=>`)** lets you default all six comparison operators:

```cpp
struct Version {
    int major, minor, patch;
    auto operator<=>(const Version&) const = default;
};
```

**Other language additions:**

- `consteval` (must run at compile time), `constinit` (guarantees static initialization, avoiding the static-initialization-order problem), and `constexpr` expansions (`std::vector` and `std::string` at compile time within limits).
- Designated initializers: `Pose{.x = 1.0, .y = 2.0}` (declaration order required).
- Template lambdas: `[]<class T>(T x) {}`.
- `[[likely]]`/`[[unlikely]]`, `[[no_unique_address]]`, and `using enum`.
- Range-based `for` with initializer.
- **Modules:** `export module`, `import`. Build-system and tooling support is still maturing, so verify for your toolchain.

**Coroutines** provide stackless suspendable functions (`co_await`, `co_yield`, `co_return`). C++20 ships only the language machinery, not a ready-made task or generator type.

```cpp
// Sketch: requires a user-provided (or library) promise/awaiter type
Task<void> pollSensor(Sensor& s) {
    while (true) {
        auto v = co_await s.nextReading();   // suspends without blocking a thread
        process(v);
    }
}
```

#### Library Features

**Ranges** are composable, lazy views:

```cpp
#include <ranges>
#include <vector>
namespace rv = std::views;

std::vector<double> scan = {0.1, 0.0, 3.5, 12.0, 2.2};
auto valid = scan
| rv::filter([](double r) { return r > 0.05 && r < 10.0; })
| rv::transform([](double r) { return r * 100.0; });   // cm; lazy
for (double d : valid) { /* use d */ }
```

**Other library additions:**

- `std::span` gives a non-owning view over contiguous data (buffers, DMA regions).
- `std::jthread` (auto-joining) and `std::stop_token` for cooperative cancellation.
- `std::latch`, `std::barrier`, `std::counting_semaphore`, and `std::atomic` wait/notify.
- `std::format` for type-safe formatting.
- `std::source_location`, `std::bit_cast`, `<bit>` utilities, `<numbers>` (`std::numbers::pi`), and `std::chrono` calendars and time zones.
- `std::erase`/`std::erase_if`, `std::ssize`, and `std::midpoint`/`std::lerp`.

**Example**

```cpp
#include <atomic>
#include <chrono>
#include <format>
#include <iostream>
#include <span>
#include <stop_token>
#include <thread>

double mean(std::span<const double> xs) {
    double s = 0;
    for (double v : xs) s += v;
    return xs.empty() ? 0.0 : s / static_cast<double>(xs.size());
}

int main() {
    std::jthread worker([](std::stop_token st) {
        while (!st.stop_requested()) {
            std::this_thread::sleep_for(std::chrono::milliseconds(10));
        }
    });                                   // request_stop() + join on destruction

    double buf[] = {1.0, 2.0, 3.0};
    std::cout << std::format("mean = {:.2f}\n", mean(buf));
}
```

**Output**



```
mean = 2.00
```

### C++23: Ergonomics and Error Handling

#### Language Features

| Feature | Description |
| --- | --- |
| Deducing `this` | Explicit object parameter: `void f(this Self&& self)`; removes const/non-const overload duplication and simplifies CRTP |
| `if consteval` | Branch on whether evaluation is at compile time |
| Multidimensional `operator[]` | `m[i, j]` |
| `static operator()` / `static operator[]` | Stateless call operators without an implicit object |
| `auto(x)` / `auto{x}` | Decay-copy |
| `#elifdef`, `#elifndef` | Preprocessor conveniences |
| `size_t` literal suffix `uz` | `std::size_t n = 0uz;` |
| `[[assume(expr)]]` | Optimizer hint (misuse yields undefined behavior) |
| Relaxed `constexpr` | Wider use of `constexpr` in more contexts |

#### Library Features

- **`std::expected<T, E>`:** value-or-error type with monadic operations (`and_then`, `transform`, `or_else`, `transform_error`), which suits real-time code that avoids exceptions.
- **`std::print` / `std::println`:** `<print>` header. Standard library availability varies (for example, some implementations shipped it later than the compiler support) [Unverified for specific versions].
- **`std::mdspan`:** non-owning multidimensional view for images, occupancy grids, and matrices.
- **`std::generator`:** synchronous coroutine generator (`<generator>`). Support is toolchain-dependent.
- **Ranges additions:** `std::ranges::to`, `views::zip`, `views::enumerate`, `views::chunk`, `views::slide`, `views::adjacent`, `views::join_with`, `views::cartesian_product`, `views::stride`, and others.
- **Containers:** `std::flat_map`, `std::flat_set` (contiguous storage, cache-friendly; availability varies).
- **Utilities:** `std::move_only_function`, `std::unreachable`, `std::to_underlying`, `std::byteswap`, `std::stacktrace`, `std::optional` monadic operations, `std::string::contains`, and `import std;` (module support varies by toolchain).

**Example**

```cpp
#include <expected>
#include <print>
#include <string>
#include <vector>
#include <ranges>

enum class DriverError { Timeout, CrcMismatch, NotConnected };

struct Pose { double x, y, theta; };

std::expected<Pose, DriverError> readPose(bool connected, bool crcOk) {
    if (!connected) return std::unexpected(DriverError::NotConnected);
    if (!crcOk)     return std::unexpected(DriverError::CrcMismatch);
    return Pose{1.0, 2.0, 0.5};
}

struct Counter {
    int n = 0;
    // Deducing this: one definition serves const and non-const objects
    template <class Self>
    auto&& value(this Self&& self) { return std::forward<Self>(self).n; }
};

int main() {
    auto r = readPose(true, true)
        .transform([](Pose p) { p.x *= 100.0; return p; })            // monadic
        .or_else([](DriverError) -> std::expected<Pose, DriverError> { return Pose{}; });
    std::println("x = {}", r->x);

    std::vector<int> ids = {10, 20, 30};
    std::vector<std::string> names = {"a", "b", "c"};
    for (auto [id, name] : std::views::zip(ids, names))
        std::println("{} -> {}", id, name);

    Counter c;
    c.value() = 5;
}
```

**Output**



```
x = 100
10 -> a
20 -> b
30 -> c
```

### Feature Evolution Across Versions: Error Handling

A recurring robotics concern is reporting hardware failure without unpredictable latency. The idioms evolved as follows.

```cpp
// C++11: out-parameter + bool (verbose, easy to ignore the result)
bool readPose(Pose& out);

// C++17: optional (loses the error reason)
std::optional<Pose> readPose();

// C++17: variant-based result (verbose)
std::variant<Pose, DriverError> readPose();

// C++23: expected (value or typed error, with monadic chaining)
std::expected<Pose, DriverError> readPose();
```

Combine with `[[nodiscard]]` (C++17) so callers cannot silently drop results.

### Feature Evolution Across Versions: Concurrency

| Concern | C++11 | C++17 | C++20 |
| --- | --- | --- | --- |
| Thread lifecycle | `std::thread` (manual `join`) | same | `std::jthread` (RAII join) |
| Cancellation | Ad hoc `atomic<bool>` | same | `std::stop_token` |
| Locking multiple mutexes | `std::lock` | `std::scoped_lock` | same |
| Reader/writer | none | `std::shared_mutex` | same |
| Synchronization primitives | mutex, condvar | same | `latch`, `barrier`, `counting_semaphore` |
| Asynchronous flow | `future`/`promise` | same | coroutines (with user or library types) |

Note that the `std::execution` sender/receiver framework is not part of C++23. It targets a later standard.

### Feature-Test Macros and Toolchain Configuration

Compiler flags (behavior may vary by compiler version):

```bash
g++     -std=c++23 ...   # GCC 11+ accepts -std=c++23 (earlier: -std=c++2b)
clang++ -std=c++23 ...   # Clang 17+ (earlier: -std=c++2b)
```

CMake:

```cmake
cmake_minimum_required(VERSION 3.20)
project(robot_control LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_executable(controller main.cpp)
target_compile_options(controller PRIVATE -Wall -Wextra -Wpedantic)
```

Portable feature detection:

```cpp
#if defined(__cpp_lib_expected) && __cpp_lib_expected >= 202211L
  #include <expected>
  #define HAS_STD_EXPECTED 1
#else
  #define HAS_STD_EXPECTED 0   // fall back to tl::expected or similar
#endif

#if __has_include(<print>)
  #include <print>
#endif
```

### Adoption Strategy for Robotics Codebases

1. **Pin the baseline to your slowest platform.** Embedded targets, vendor cross-compilers, and middleware constraints often dictate the standard. Distribution-default compilers may lag [Unverified for specific distributions].
2. **Adopt in tiers.** C++17 is a safe floor on most modern toolchains. C++20 features (concepts, `span`, `jthread`, `format`) are broadly usable. Treat modules, `std::generator`, `flat_map`, and `import std` as toolchain-dependent.
3. **Backport where needed.** `tl::expected`, `range-v3`, `fmt`, `gsl::span`, and `mdspan` reference implementations replicate newer facilities on older standards.
4. **Keep hard real-time paths conservative.** Avoid heap allocation, exceptions, and unbounded containers in control loops. Use `std::pmr` or fixed-capacity containers, `constexpr` tables, and `std::expected`.
5. **Enforce with tooling.** `clang-tidy` (`modernize-*`, `cppcoreguidelines-*`), sanitizers (ASan, UBSan, TSan), and CI matrices across compilers.

**Example: modernization mapping**

| Legacy pattern | Modern replacement |
| --- | --- |
| `new`/`delete` | `std::make_unique` / `std::make_shared` |
| `NULL` | `nullptr` |
| Raw pointer + length | `std::span` |
| C-style `enum` | `enum class` |
| Manual iterator loops | Range-`for` / ranges views |
| `printf`-style formatting | `std::format` / `std::print` |
| Boolean-return + out-param | `std::expected` |
| SFINAE (`enable_if`) | Concepts / `if constexpr` |
| Manual thread join | `std::jthread` |
| Duplicate const/non-const members | Deducing `this` |

### Common Pitfalls

- **Dangling views:** `std::ranges` views and `std::span` do not own their data. A view of a destroyed temporary is undefined behavior.
- **Coroutine lifetime:** reference parameters can dangle after the first suspension point.
- **`std::shared_ptr` overuse:** atomic reference counting adds cost and can hurt determinism.
- **`constexpr` assumptions:** `constexpr` functions may run at runtime unless forced through `consteval` or a constant-evaluated context.
- **`[[assume]]` misuse:** a false assumption is undefined behavior.
- **Parallel algorithms:** execution policies may silently fall back to sequential execution depending on the implementation [Unverified per toolchain].
- **ABI and library mismatches:** mixing standard library versions across shared libraries or vendor SDKs can break at link or run time.

### Conclusion

From C++11 to C++23, the language shifted from manual resource handling toward value semantics, compile-time computation, and composable abstractions. For robotics and automation, the strongest gains are safer ownership (C++11), explicit error handling (`std::expected`, C++23), constrained generic interfaces (concepts, C++20), safer buffer handling (`std::span`, C++20; `std::mdspan`, C++23), and structured concurrency primitives (`std::jthread` and `std::stop_token`, C++20). Adoption should be gated by toolchain support and by determinism requirements in real-time code paths.

**Related Topics**

- Move semantics and perfect forwarding
- Smart pointer ownership models for hardware resources
- `constexpr`, `consteval`, and compile-time kinematics tables
- Concepts and constrained hardware abstraction layers
- Ranges pipelines for sensor data processing
- C++20 coroutines and asynchronous device I/O
- `std::pmr` and allocator strategies for real-time systems
- `std::expected` and exception-free error handling
- `std::mdspan` for image and grid data
- C++ modules and build system integration
- C++26 preview: static reflection, `std::execution`, contracts
- Cross-compilation and toolchain pinning for embedded robotics