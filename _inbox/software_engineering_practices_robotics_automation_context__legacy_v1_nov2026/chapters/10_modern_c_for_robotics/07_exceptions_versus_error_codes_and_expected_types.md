## Exceptions Versus Error Codes and Expected Types


### Overview

Robotics software fails in many ways: a serial port disappears, a CAN frame arrives with a bad CRC, a planner cannot find a path, a configuration file is malformed, a motor driver reports an over-current fault, or memory allocation fails. How a program *reports* and *handles* these failures affects latency determinism, code size, safety behavior, and maintainability. C++ offers three main mechanisms: **exceptions** (non-local control transfer with stack unwinding), **error codes** (status values returned or stored by functions), and **expected-style result types** (`std::expected<T, E>` in C++23, or equivalents such as `tl::expected`, `boost::outcome`, and `std::variant`-based types) that carry either a value or an error in the return type. Each mechanism makes a different trade-off between explicitness, performance predictability, and ergonomics.

**Key Points**

- Exceptions separate the error path from the success path, propagate automatically, and integrate with RAII. Their cost is concentrated on the throw path, which is slow and hard to bound, and they require unwind tables that increase binary size.
- Error codes are explicit and have predictable cost, but they are easy to ignore, clutter code, and cannot carry rich context unless designed to.
- `std::expected<T, E>` (C++23) returns a value or a typed error, is checkable by the compiler through `[[nodiscard]]`, avoids unwinding cost, and supports monadic chaining (`and_then`, `transform`, `or_else`, `transform_error`).
- A common robotics policy: exceptions (or `expected`) for recoverable, exceptional conditions during initialization and non-real-time code, and error codes or `expected` on hard real-time paths where exceptions are disabled or unbounded latency is unacceptable.
- No mechanism replaces hardware-level safety. Software error handling must be paired with watchdogs, safe states, and certified safety functions where required.
- Performance and size figures are typical characteristics. Actual results depend on the compiler, ABI, optimization level, and code, so measure on the target.

### Error Categories

Choosing a mechanism starts with classifying the failure.

| Category | Example | Typical handling |
| --- | --- | --- |
| Programming error (contract violation) | Null pointer, out-of-range index, violated precondition | Assertion or terminate. Do not attempt recovery |
| Expected, frequent failure | Sensor timeout, CRC mismatch, no path found, parse failure of untrusted input | Return an error value and handle locally |
| Rare, recoverable exception | Config file missing at startup, device not present, allocation failure in non-critical code | Exception or error return, handled near the top level |
| Unrecoverable environment failure | Out of memory in the control loop, corrupted state | Enter a safe state, log, and terminate or restart |
| Hardware fault | Over-current, encoder fault, E-stop | Not a C++ error-handling question alone. Requires a fault-management design (state machine, safe torque off) |

A useful rule: if a failure is part of normal operation (it happens regularly in a healthy system), it should not be modeled as an exception. If a failure means the current operation cannot possibly continue and the caller several frames up is best placed to decide, an exception is a natural fit.

```mermaid
flowchart TD
    A[Failure occurs] --> B{Programming error<br/>or violated precondition?}
    B -->|Yes| C[assert / contract check / terminate]
    B -->|No| D{Hard real-time path<br/>or exceptions disabled?}
    D -->|Yes| E[Error code or std::expected<br/>no throw, no allocation]
    D -->|No| F{Failure common in healthy operation?}
    F -->|Yes| G[std::expected or error code<br/>handle at caller]
    F -->|No| H{Handler several frames up?}
    H -->|Yes| I[Exception]
    H -->|No| G
```

### Exceptions

#### Mechanics

`throw` transfers control to the nearest matching `catch` up the call stack. During **stack unwinding**, destructors of fully constructed automatic objects run in reverse order, which is why RAII is the foundation of exception-safe C++.

```cpp
#include <fstream>
#include <stdexcept>
#include <string>
#include <iostream>

struct ConfigError : std::runtime_error {
    using std::runtime_error::runtime_error;
};

std::string loadConfig(const std::string& path) {
    std::ifstream f(path);
    if (!f) throw ConfigError("cannot open config: " + path);
    std::string content((std::istreambuf_iterator<char>(f)), {});
    if (content.empty()) throw ConfigError("empty config: " + path);
    return content;
}

int main() {
    try {
        auto cfg = loadConfig("robot.yaml");
        std::cout << cfg.size() << " bytes\n";
    } catch (const ConfigError& e) {
        std::cerr << "startup failed: " << e.what() << '\n';
        return 1;
    } catch (const std::exception& e) {
        std::cerr << "unexpected: " << e.what() << '\n';
        return 2;
    }
}
```

**Key Points**

- Throw by value, catch by `const&`. Catching by value slices derived exception types.
- Derive custom exceptions from `std::exception` (usually `std::runtime_error` or `std::logic_error`) so generic handlers work.
- Order `catch` clauses from most to least specific.
- `noexcept` declares that a function does not throw. If an exception escapes a `noexcept` function, `std::terminate` is called. Destructors are implicitly `noexcept`, and `noexcept` on move operations enables container optimizations.

#### Exception Safety Guarantees

| Guarantee | Meaning | Typical technique |
| --- | --- | --- |
| No-throw | Operation never throws | `noexcept`, simple operations, `swap` |
| Strong | Operation either succeeds or leaves state unchanged (commit-or-rollback) | Copy-and-swap, do work on a temporary then commit with no-throw operations |
| Basic | Invariants preserved and no leaks, but state may have changed | RAII members, no raw resource handling |
| None | Leaks or broken invariants possible | Avoid |

```cpp
#include <utility>
#include <vector>

class Trajectory {
    std::vector<double> points_;
public:
    // Strong guarantee: build the new state aside, then swap (no-throw)
    void replace(const std::vector<double>& next) {
        std::vector<double> tmp = next;    // may throw; *this untouched if it does
        points_.swap(tmp);                 // no-throw commit
    }
};
```

#### Costs of Exceptions

- **Throw path:** throwing typically involves allocating the exception object, searching for a handler via unwind tables, and running destructors. It is commonly orders of magnitude slower than a normal return, and its latency is hard to bound, since it depends on stack depth, cache state, and the first-throw cost (loading unwind data) [Inference: magnitude varies by implementation, so benchmark].
- **Non-throw path:** on mainstream ABIs using table-based ("zero-cost") exceptions, code that does not throw adds little or no runtime overhead in the common case, though exceptions can inhibit some optimizations and enlarge code.
- **Binary size:** unwind tables and exception-handling code increase size, which matters on microcontrollers. Many embedded projects build with `-fno-exceptions` for that reason.
- **Determinism:** the unbounded and hard-to-analyze throw path makes exceptions unsuitable for hard real-time control loops.
- **Allocation:** exception objects are usually heap-allocated by the runtime, and allocation failure while throwing can call `std::terminate`.

#### Exceptions and Threads

An exception must be caught within the thread that throws it. An exception escaping a `std::thread` entry function calls `std::terminate`. To transfer failure across threads, capture it with `std::current_exception()` and rethrow it elsewhere, or use `std::promise`/`std::future`, which carry exceptions.

```cpp
#include <exception>
#include <future>
#include <iostream>
#include <stdexcept>
#include <thread>

int main() {
    std::promise<int> p;
    auto fut = p.get_future();

    std::thread worker([&p] {
        try {
            throw std::runtime_error("sensor thread failed");
        } catch (...) {
            p.set_exception(std::current_exception());   // hand the exception to the waiting thread
        }
    });

    try {
        fut.get();                                        // rethrows here
    } catch (const std::exception& e) {
        std::cout << "caught: " << e.what() << '\n';
    }
    worker.join();
}
```

**Output**



```
caught: sensor thread failed
```

#### Constructors and Exceptions

Constructors have no return value, so an exception is the standard way to report a failed construction and avoid half-valid objects. Members already constructed are destroyed automatically. If exceptions are disabled, use a factory function returning `std::expected` and keep constructors trivial (see below).

### Error Codes

#### C-Style Status Returns

```cpp
#include <cstdint>

enum class DriverStatus : std::uint8_t {
    Ok = 0,
    Timeout,
    CrcMismatch,
    NotConnected,
    OverCurrent,
};

DriverStatus readEncoder(int channel, double& outAngle);   // out-parameter carries the value

void loop() {
    double angle;
    if (auto s = readEncoder(0, angle); s != DriverStatus::Ok) {
        // handle error here
        return;
    }
    // use angle
}
```

Advantages: no hidden control flow, predictable cost, no runtime support needed, works across C ABIs and shared-library boundaries, and usable with `-fno-exceptions`.

Drawbacks:

- **Easy to ignore.** A dropped return value silently continues with garbage data. Mitigate with `[[nodiscard]]` (C++17) on functions or on the status type.
- **Out-parameters** obscure data flow and force default-constructible values.
- **Boilerplate.** Every call site needs a check, and propagation needs manual `if (err) return err;`.
- **Limited context.** An integer or enum says what failed but not where or why, unless you add side channels.

```cpp
enum class [[nodiscard]] Status { Ok, Timeout, Crc };   // any function returning Status warns if ignored

Status configure();
void init() {
    configure();          // compiler warning: discarded [[nodiscard]] value
}
```

#### `errno` and `std::error_code`

`errno` is thread-local state set by many C and POSIX functions. It must be read immediately after the failing call, since any subsequent call may overwrite it. C++11 added `std::error_code` and `std::error_category` for a portable, extensible, non-throwing error representation, paired with `std::system_error` for throwing.

```cpp
#include <cerrno>
#include <cstring>
#include <fcntl.h>
#include <system_error>
#include <unistd.h>

// Non-throwing form
std::error_code openPort(const char* path, int& fdOut) {
    int fd = ::open(path, O_RDWR | O_NOCTTY);
    if (fd < 0) return {errno, std::generic_category()};   // capture errno immediately
    fdOut = fd;
    return {};                                             // default error_code == success
}

// Throwing form
int openPortOrThrow(const char* path) {
    int fd = ::open(path, O_RDWR | O_NOCTTY);
    if (fd < 0) throw std::system_error(errno, std::generic_category(), "open failed");
    return fd;
}
```

The filesystem library follows the same dual pattern: each function has a throwing overload and an overload taking `std::error_code&`.

**Custom error categories** let a domain define its own error space while remaining compatible with `std::error_code`:

```cpp
#include <string>
#include <system_error>

enum class MotorErr { Ok = 0, OverCurrent, Stall, EncoderFault };

class MotorCategory final : public std::error_category {
public:
    const char* name() const noexcept override { return "motor"; }
    std::string message(int c) const override {
        switch (static_cast<MotorErr>(c)) {
            case MotorErr::Ok:           return "ok";
            case MotorErr::OverCurrent:  return "over-current";
            case MotorErr::Stall:        return "stall detected";
            case MotorErr::EncoderFault: return "encoder fault";
        }
        return "unknown motor error";
    }
};

const std::error_category& motorCategory() {
    static const MotorCategory c;
    return c;
}

// Opt in to implicit conversion from the enum
namespace std { template <> struct is_error_code_enum<MotorErr> : true_type {}; }

std::error_code make_error_code(MotorErr e) { return {static_cast<int>(e), motorCategory()}; }
```

After this, `std::error_code ec = MotorErr::Stall;` works, and `ec.message()` returns a readable string. The `make_error_code` function is found through argument-dependent lookup, so it should be declared in the same namespace as the enum (the example places both at global scope for brevity).

### `std::expected<T, E>` and Result Types

#### Basic Use (C++23)

`std::expected<T, E>` holds either a value of type `T` or an unexpected error of type `E`. Errors are created with `std::unexpected`.

```cpp
#include <expected>
#include <cstdint>
#include <span>
#include <string_view>

enum class ParseError { TooShort, BadHeader, BadCrc };

struct Frame { std::uint8_t id; std::uint8_t len; };

std::expected<Frame, ParseError> parseFrame(std::span<const std::uint8_t> raw) {
    if (raw.size() < 3)   return std::unexpected(ParseError::TooShort);
    if (raw[0] != 0xAA)   return std::unexpected(ParseError::BadHeader);
    Frame f{raw[1], raw[2]};
    return f;                                     // implicit conversion to the value state
}

std::string_view describe(ParseError e) {
    switch (e) {
        case ParseError::TooShort:  return "too short";
        case ParseError::BadHeader: return "bad header";
        case ParseError::BadCrc:    return "bad crc";
    }
    return "?";
}

void consume(std::span<const std::uint8_t> raw) {
    auto r = parseFrame(raw);
    if (r) {
        // *r or r->id is the value
    } else {
        // r.error() is the ParseError
        (void)describe(r.error());
    }
}
```

**Key Points**

- `operator bool` / `has_value()` checks the state. `*r` and `r->` access the value with undefined behavior if it holds an error, and `r.value()` throws `std::bad_expected_access<E>` if it holds an error. `r.value_or(default)` supplies a fallback.
- `E` is often an enum, `std::error_code`, or a struct carrying context (for example, an error code plus a message and source location).
- `std::expected<void, E>` represents an operation that returns no value but can fail.
- The type is `[[nodiscard]]`-friendly: mark functions returning it `[[nodiscard]]` so callers cannot silently drop the error (whether the class itself is marked is implementation-dependent, so annotate functions explicitly).
- Storage is inline, so no heap allocation is required for the result itself (allocation may still occur if `T` or `E` allocate, such as `std::string`).
- Library availability varies by standard library version, so check `__cpp_lib_expected` [Unverified for specific versions]. Before C++23, use `tl::expected` (API-compatible by design) or `boost::outcome`.

#### Monadic Operations

C++23 provides `and_then`, `transform`, `or_else`, and `transform_error`, which chain operations and propagate the first error without a check at every step.

```cpp
#include <expected>
#include <string>

enum class Err { NotConnected, Timeout, Range };

struct Raw { int counts; };

std::expected<Raw, Err> readSensor(bool connected) {
    if (!connected) return std::unexpected(Err::NotConnected);
    return Raw{2048};
}

std::expected<double, Err> toVolts(Raw r) {
    if (r.counts < 0 || r.counts > 4095) return std::unexpected(Err::Range);
    return r.counts * 3.3 / 4095.0;
}

std::expected<double, Err> readVolts(bool connected) {
    return readSensor(connected)
        .and_then(toVolts)                                       // Raw -> expected<double, Err>
        .transform([](double v) { return v * 2.0; })             // double -> double (wrapped)
        .or_else([](Err e) -> std::expected<double, Err> {
            if (e == Err::Timeout) return 0.0;                   // recover from one specific error
            return std::unexpected(e);                           // otherwise propagate
        });
}

std::expected<double, std::string> readVoltsText(bool connected) {
    return readVolts(connected).transform_error([](Err e) { return std::to_string(static_cast<int>(e)); });
}
```

| Operation | Applied when | Result |
| --- | --- | --- |
| `and_then(f)` | Value present. `f` returns another `expected` | Flattened `expected` |
| `transform(f)` | Value present. `f` returns a plain value | `expected` of the transformed value |
| `or_else(f)` | Error present. `f` returns an `expected` | Recovery or re-error |
| `transform_error(f)` | Error present. `f` returns a new error value | Same value type, new error type |

#### Propagation Without Macros

Rust offers `?` for early return. C++ has no equivalent operator, and macros that emulate it (a `TRY` macro using GNU statement expressions or a `return` inside a macro) are non-portable and hide control flow. Prefer monadic chaining, or an explicit check:

```cpp
std::expected<double, Err> pipeline(bool connected) {
    auto raw = readSensor(connected);
    if (!raw) return std::unexpected(raw.error());     // explicit, portable propagation
    auto volts = toVolts(*raw);
    if (!volts) return std::unexpected(volts.error());
    return *volts * 2.0;
}
```

#### Factory Functions for Exception-Free Construction

When exceptions are disabled, or construction can fail routinely, keep the constructor private and expose a factory returning `expected`:

```cpp
#include <expected>
#include <utility>
#include <fcntl.h>
#include <unistd.h>
#include <cerrno>
#include <system_error>

class SerialPort {
    int fd_;
    explicit SerialPort(int fd) noexcept : fd_(fd) {}
public:
    static std::expected<SerialPort, std::error_code> open(const char* path) noexcept {
        int fd = ::open(path, O_RDWR | O_NOCTTY);
        if (fd < 0) return std::unexpected(std::error_code{errno, std::generic_category()});
        return SerialPort{fd};
    }

    SerialPort(const SerialPort&) = delete;
    SerialPort& operator=(const SerialPort&) = delete;
    SerialPort(SerialPort&& o) noexcept : fd_(std::exchange(o.fd_, -1)) {}
    SerialPort& operator=(SerialPort&& o) noexcept {
        if (this != &o) { reset(); fd_ = std::exchange(o.fd_, -1); }
        return *this;
    }
    ~SerialPort() { reset(); }

    int fd() const noexcept { return fd_; }
private:
    void reset() noexcept { if (fd_ >= 0) { ::close(fd_); fd_ = -1; } }
};
```

This keeps RAII ownership while making failure an ordinary return value, and it works with `-fno-exceptions`.

#### Designing the Error Type

| Error type | Pros | Cons |
| --- | --- | --- |
| Plain `enum class` | Tiny, no allocation, trivially copyable | No context, callers cannot add detail |
| `std::error_code` | Interoperable, extensible categories, comparable across domains via `error_condition` | Message strings are static per code, no dynamic context |
| Struct (code + fields) | Carries context such as joint index or register address | Larger, needs care to stay allocation-free |
| `std::string` | Human-readable | Allocates, so unsuitable for real-time paths |
| Polymorphic or `std::exception_ptr` | Full flexibility | Heap allocation, ties results to exception machinery |

For real-time code, prefer a small trivially copyable error type. Attach human-readable text lazily at the reporting layer, not at the failure site.

```cpp
struct DriveError {
    enum class Code : std::uint8_t { Timeout, CrcMismatch, OverCurrent } code;
    std::uint8_t joint;         // context without allocation
    std::uint16_t raw;          // device-specific detail
};
static_assert(std::is_trivially_copyable_v<DriveError>);
```

### Other Result-Type Options

| Option | Notes |
| --- | --- |
| `std::optional<T>` | Value or nothing. No error reason, so use it only when the cause is irrelevant (lookup miss) |
| `std::variant<T, E>` | Works pre-C++23 but is verbose and has no monadic API |
| `tl::expected` | Header-only, near-identical API to `std::expected`, usable from C++11/14/17 |
| `boost::outcome` (`result`, `outcome`) | Rich features (policies, exception interop). Heavier dependency |
| `absl::StatusOr`, `llvm::Expected` | Established in their ecosystems. `llvm::Expected` enforces checking at runtime in debug builds |
| Callback or error-handler injection | Flexible, but obscures control flow. Use sparingly |
| `std::exception_ptr` | Type-erased, transportable exception across threads or async boundaries |

Library specifics change between versions, so verify current APIs before adopting [Unverified for specific versions].

### Comparison

| Aspect | Exceptions | Error codes | `std::expected` |
| --- | --- | --- | --- |
| Error visible in signature | No (unless documented or `noexcept` is used) | Yes (return type or out-param) | Yes |
| Can be silently ignored | Not without a catch, an uncaught exception terminates | Yes, unless `[[nodiscard]]` | Harder, and `[[nodiscard]]` helps |
| Propagation | Automatic | Manual | Manual or monadic |
| Success-path cost | Near zero on table-based implementations | Branch per call | Branch per call, inline storage |
| Failure-path cost | High, variable, hard to bound | Low, predictable | Low, predictable |
| Binary size | Increases (unwind tables) | Minimal | Minimal |
| Constructors | Natural | Awkward (two-phase init or factories) | Factories |
| Works with `-fno-exceptions` | No | Yes | Yes (avoid `value()` which throws) |
| Rich context | Yes (exception object) | Limited | Yes (error type of your choice) |
| Real-time suitability | Poor on throw path | Good | Good |
| Cross-language/C ABI boundary | Must not cross | Yes | Must convert to C-compatible codes |
| Cross-thread transport | `exception_ptr` | Return value | Return value |
| Composition ergonomics | Excellent | Poor | Good (C++23 monadic API) |

### Choosing a Policy for a Robotics Codebase

A layered policy is common:

| Layer | Recommended mechanism | Rationale |
| --- | --- | --- |
| Hard real-time control loop | Error codes or `expected`, no exceptions, no allocation | Bounded, analyzable timing |
| Drivers and hardware abstraction | `expected` with `std::error_code` or a compact error struct | Failures are frequent (timeouts, CRC) and must be handled locally |
| Parsing and validation of untrusted data (network, files, sensors) | `expected` | Malformed input is expected behavior |
| Planning and perception (non-real-time) | `expected` for routine failures (no plan found). Exceptions acceptable for truly exceptional conditions | Ergonomics for deep call stacks |
| Startup, configuration, and resource acquisition | Exceptions or `expected` | One failure aborts startup, and the top-level handler reports it |
| Public library API | Pick one and document it. Consider offering both throwing and `error_code&` overloads (as `<filesystem>` does) | Lets callers choose |
| C ABI or plugin boundary | Error codes | Exceptions must not cross C or foreign-language boundaries |
| Programming errors | `assert`, contract checks, `std::terminate` | Recovery from broken invariants is unsafe |

```mermaid
flowchart LR
    subgraph RT[Hard real-time layer]
        A[Control loop<br/>codes / expected<br/>no throw, no alloc]
    end
    subgraph DR[Driver layer]
        B[Drivers and HAL<br/>expected with error_code]
    end
    subgraph AP[Application layer]
        C[Planning, perception<br/>expected and selective exceptions]
    end
    subgraph ST[Startup layer]
        D[Config and init<br/>exceptions caught at main]
    end
    B --> A
    B --> C
    D --> B
    C -.translate errors.-> A
```

When crossing layers, **translate** errors at the boundary (for example, catch exceptions from a library and convert them to `expected` values, or convert `expected` errors to a fault state in the control state machine) rather than letting one mechanism leak through.

```cpp
#include <exception>
#include <expected>
#include <string>

enum class LoadError { Io, Parse, Unknown };

// Adapter: convert a throwing library call into an expected-returning API
std::expected<Config, LoadError> loadConfigNoThrow(const std::string& path) noexcept {
    try {
        return loadConfigThrowing(path);               // may throw std::ios_base::failure, ParseException, ...
    } catch (const std::ios_base::failure&) {
        return std::unexpected(LoadError::Io);
    } catch (const ParseException&) {
        return std::unexpected(LoadError::Parse);
    } catch (...) {
        return std::unexpected(LoadError::Unknown);
    }
}
```

Note that the `noexcept` on this adapter is safe only because every exception is caught, including `bad_alloc` inside the `catch (...)`. The `Config`, `ParseException`, and `loadConfigThrowing` names are placeholders for your own types.

### Error Handling in the Control Loop

Failure in a control loop should drive a defined behavior, not just a log line.

```cpp
#include <expected>
#include <cstdint>

enum class LoopFault : std::uint8_t { None, EncoderTimeout, CommandStale, OverCurrent };

enum class Mode : std::uint8_t { Running, Degraded, SafeStop };

class Controller {
    Mode mode_ = Mode::Running;
    std::uint8_t consecutiveFailures_ = 0;
    static constexpr std::uint8_t kMaxFailures = 3;

public:
    void step() noexcept {
        auto enc = readEncoder();                       // std::expected<double, LoopFault>
        if (!enc) {
            if (++consecutiveFailures_ >= kMaxFailures) enterSafeStop(enc.error());
            else useLastKnownGoodEstimate();            // tolerate isolated glitches
            return;
        }
        consecutiveFailures_ = 0;
        applyControl(*enc);
    }

private:
    std::expected<double, LoopFault> readEncoder() noexcept;
    void useLastKnownGoodEstimate() noexcept;
    void applyControl(double) noexcept;
    void enterSafeStop(LoopFault) noexcept { mode_ = Mode::SafeStop; /* disable outputs, latch fault */ }
};
```

The pattern shows three elements: the failure is a value (no unwinding), the response is graded (tolerate a bounded number of glitches, then safe stop), and the whole step is `noexcept`. Tolerance thresholds are design parameters that depend on the plant and the safety analysis. Certified safety functions require dedicated, verified mechanisms rather than application-level counters like this one.

### Building With or Without Exceptions

| Setting | Effect |
| --- | --- |
| `-fno-exceptions` (GCC/Clang) | Disables exception support. `throw` becomes a compile error, or `try`/`catch` are rejected. Standard library code that would throw typically calls `abort` instead (behavior is implementation-defined). Reduces binary size |
| `/EHsc` (MSVC) | Standard exception handling model. Disabling exceptions uses different switches |
| `-fno-rtti` | Often combined with `-fno-exceptions` on embedded targets. Removes `dynamic_cast` and `typeid` on polymorphic types |
| `-Wexceptions` and `-Wterminate` (GCC) | Warn about throws that would call `terminate` |

Implications of disabling exceptions:

- Standard containers and `new` will not throw `std::bad_alloc`. Allocation failure typically terminates, so size and preallocate up front.
- Prefer `new (std::nothrow)` or allocator-based designs where allocation failure must be observed [Unverified for specific standard library configurations].
- Third-party libraries built with exceptions cannot be freely linked into an exception-free program without care. Check the library's build options.
- `std::expected::value()`, `std::optional::value()`, and `std::vector::at()` throw on misuse, so avoid them in exception-free builds (use checked access with `has_value()`, `operator*`, or `find`).

### Handling and Reporting Errors

- **Add context as errors propagate.** A low-level "timeout" is more useful as "left elbow encoder timeout during homing". With `expected`, use `transform_error` or `or_else` to wrap errors at layer boundaries. With exceptions, use `std::throw_with_nested` and `std::rethrow_if_nested`:

```cpp
#include <exception>
#include <stdexcept>
#include <iostream>

void lowLevel() { throw std::runtime_error("encoder timeout"); }

void homing() {
    try { lowLevel(); }
    catch (...) { std::throw_with_nested(std::runtime_error("homing failed")); }
}

void printChain(const std::exception& e, int depth = 0) {
    std::cerr << std::string(static_cast<std::size_t>(depth) * 2, ' ') << e.what() << '\n';
    try { std::rethrow_if_nested(e); }
    catch (const std::exception& inner) { printChain(inner, depth + 1); }
}
```

- **Log once, at the handling site,** not at every propagation step, to avoid duplicate noise.
- **Use `std::source_location` (C++20)** to attach file and line to errors without macros. Store it in the error struct only if size and allocation constraints allow.
- **Use `std::stacktrace` (C++23)** for diagnostics in non-real-time code. Capturing a trace is expensive and allocates, so avoid it on hot paths [Unverified: availability varies by standard library].
- **Map internal errors to external ones.** A ROS 2 service, a fieldbus status word, or a REST API each has its own error vocabulary, and translation belongs in an adapter layer.
- **Rate-limit repeated errors.** A failing sensor at 1 kHz can flood logs and starve the system, so aggregate counts and report periodically.

### Testing Error Paths

Error handling code is rarely exercised in normal runs, so test it deliberately.

| Technique | Purpose |
| --- | --- |
| Fault injection in drivers (fake devices returning timeouts, CRC errors) | Confirm graded responses and safe-state entry |
| Unit tests on parsers with malformed, truncated, and oversized input | Confirm `expected` errors, not crashes |
| Allocation-failure injection (custom `operator new` or allocator that fails on demand) | Confirm exception safety or graceful degradation |
| Fuzzing (libFuzzer, AFL++) on parsers and protocol decoders | Find unhandled inputs and undefined behavior |
| Sanitizers (ASan, UBSan, TSan) | Detect leaks on error paths, undefined behavior, and races |
| Exception-safety tests (throw at every point in an operation, verify invariants) | Verify strong or basic guarantees |
| Compile-time checks (`static_assert`, `noexcept` assertions) | Guarantee no-throw properties of critical functions |

```cpp
#include <type_traits>

static_assert(noexcept(std::declval<Controller&>().step()), "control step must not throw");
static_assert(std::is_nothrow_move_constructible_v<SerialPort>, "move must not throw");
```

(The `Controller` and `SerialPort` names refer to the types defined earlier in this document.)

### Common Pitfalls

| Pitfall | Consequence | Fix |
| --- | --- | --- |
| Using exceptions for frequent, expected failures (timeouts, parse errors of untrusted data) | Slow, unbounded-latency paths, and noisy control flow | Return `expected` or an error code |
| Throwing inside a destructor | `std::terminate` (destructors are implicitly `noexcept`) | Catch inside the destructor, or provide an explicit fallible `close()` |
| Letting an exception escape a thread entry point | `std::terminate` | Catch at the thread boundary and transfer via `exception_ptr` or `promise` |
| Ignoring returned error codes | Silent continuation with bad state | `[[nodiscard]]` on functions and status types, and enable warnings as errors |
| Reading `errno` after another call | Overwritten value | Capture `errno` immediately after the failing call |
| Calling `expected::value()` in exception-free builds | Throw or abort | Check `has_value()` first, use `*` or `value_or` |
| Dereferencing an `expected` in the error state | Undefined behavior | Always test before `*` or `->` |
| Catching by value | Slicing loses derived information | Catch by `const&` |
| Catch-all `catch (...)` that swallows errors | Hidden failures | Log and rethrow or translate to a defined state |
| Mixing mechanisms without translation boundaries | Unhandled exceptions leaking into `noexcept` code or C callbacks | Adapt at layer boundaries |
| Throwing across a C ABI, callback, or plugin boundary | Undefined behavior or termination | Catch and convert to a code at the boundary |
| Missing `noexcept` on move operations | Containers copy instead of move on reallocation | Mark moves `noexcept` |
| Allocating in the error path of real-time code (`std::string` messages) | Latency spikes | Use compact error structs and format lazily |
| Using `assert` for recoverable conditions | Checks vanish in release builds (`NDEBUG`) | Use real error handling for runtime conditions, `assert` only for invariants |
| Treating every error as fatal or every error as recoverable | Fragile or unsafe behavior | Classify errors and define a policy per class |
| Exception-safety gaps from raw resource handling | Leaks on the throw path | RAII for every resource |
| Relying on software error handling for safety | Insufficient integrity level | Use hardware protections and certified safety functions |

### Best Practices Checklist

1. Classify failures first: programming error, expected runtime failure, rare exceptional condition, or hardware fault.
2. Use assertions or termination for contract violations, and real error handling for runtime conditions.
3. Do not use exceptions on hard real-time paths, and do not use them for failures that occur regularly in healthy operation.
4. Prefer `std::expected` (or `tl::expected`) for routine, locally handled failures such as drivers and parsers. Choose a compact, trivially copyable error type for real-time code.
5. Mark functions returning status or result types `[[nodiscard]]`, and enable warnings for ignored results.
6. Wrap resource ownership in RAII regardless of which mechanism is used, so cleanup is correct on every path.
7. Make move operations and destructors `noexcept`, and mark truly non-throwing functions `noexcept`.
8. Use factory functions returning `expected` when exceptions are disabled or construction can fail routinely.
9. Catch exceptions by `const&`, never let them escape thread entry points, and never let them cross C or plugin boundaries.
10. Translate errors at layer boundaries and add context as they propagate.
11. Log at the handling site, rate-limit repeated errors, and keep formatting off the real-time path.
12. Define graded responses (retry, degrade, safe stop) and back them with hardware-level safety mechanisms.
13. Test error paths with fault injection, fuzzing, sanitizers, and exception-safety tests.
14. Document the error policy per module so contributors know which mechanism applies where.

### Conclusion

Exceptions, error codes, and expected types are complementary tools rather than competitors. Exceptions give excellent ergonomics and automatic propagation, which suits startup, configuration, and deep non-real-time call stacks, but their unbounded throw cost and binary size make them a poor fit for control loops and constrained targets. Error codes are simple and predictable but easy to ignore and awkward for constructors and rich context. `std::expected` combines an explicit signature, predictable cost, typed errors, and monadic composition, which makes it a strong default for drivers, parsers, and any code where failure is routine. A robust robotics codebase states its policy per layer, uses RAII throughout, translates errors at boundaries, drives failures into a graded fault-handling state machine, and treats software error handling as one part of a broader safety design.

**Related Topics**

- Exception safety guarantees and copy-and-swap
- `std::error_code`, `std::error_category`, and `std::error_condition`
- `std::optional` and `std::variant` as lightweight result types
- Monadic programming with `std::expected` and `std::optional`
- `-fno-exceptions` builds and embedded C++ constraints
- Fault management and safe-state design for robots
- Contracts and precondition checking (C++26 preview)
- Fuzzing parsers and protocol decoders
- Fault injection and chaos testing for robotic systems
- Error handling across ROS 2 nodes, services, and lifecycle transitions
- `std::source_location` and `std::stacktrace` for diagnostics
- Cross-language error propagation at C ABI and FFI boundaries