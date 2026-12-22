## Undefined Behavior and Common Pitfalls


### Overview

Robotics software combines low-level hardware access, aggressive optimization, real-time constraints, and long unattended runtimes. In that setting, **undefined behavior (UB)** is one of the most dangerous defect classes in C++. The ISO C++ standard divides behavior into several categories, and code that triggers UB places no requirements on the implementation: the program may crash, silently corrupt data, appear to work for years, or behave differently after a compiler upgrade, a change in optimization level, or a port from x86 to ARM. For a robot, "anything can happen" can mean an actuator command computed from garbage.

**Key Points**

- **Undefined behavior**: the standard imposes no requirements. Compilers assume UB never happens and optimize accordingly, so its effects can appear far from the faulty line (time-travel optimizations).
- **Unspecified behavior**: the implementation chooses among allowed outcomes without documenting the choice (for example, function argument evaluation order).
- **Implementation-defined behavior**: the implementation must document its choice (for example, `sizeof(int)`, signedness of `char`, right shift of negative values before C++20).
- **Ill-formed, no diagnostic required (IFNDR)**: an invalid program that compilers are not obliged to reject, which also has no defined meaning.
- A program that "works" on your machine and compiler is not evidence that it is free of UB.
- Constant evaluation (`constexpr`, `consteval`) rejects UB at compile time, which makes it a useful checking tool.
- Behavior described here follows the ISO C++ standard. Specific compiler treatment, warning coverage, and sanitizer capabilities vary by compiler and version.

### Categories of Behavior

| Category | Meaning | Example |
| --- | --- | --- |
| Well-defined | Fully specified outcome | Unsigned integer wraparound |
| Implementation-defined | Documented per implementation | `sizeof(long)`, `char` signedness |
| Unspecified | One of several valid outcomes, no documentation required | Order of evaluating `f(a(), b())` arguments |
| Undefined | No requirements at all | Signed overflow, out-of-bounds access |
| Ill-formed NDR | Invalid program, no diagnostic required | Some ODR violations across translation units |

### How Compilers Exploit Undefined Behavior

Optimizers reason under the assumption that UB cannot occur. This turns a latent bug into a surprising transformation.

```cpp
int scaleChecked(int x) {
    int y = x + 1;          // signed overflow is UB if x == INT_MAX
    if (x + 1 < x)          // "overflow check": compiler may fold this to false
        return -1;
    return y;
}
```

Because signed overflow is UB, the compiler may assume `x + 1 < x` is always false and delete the check entirely. Correct checks must avoid triggering the overflow in the first place:

```cpp
#include <limits>

bool addWouldOverflow(int a, int b) {
    return (b > 0 && a > std::numeric_limits<int>::max() - b) ||
           (b < 0 && a < std::numeric_limits<int>::min() - b);
}
```

Another classic case is a null check that comes after a dereference:

```cpp
int readFirst(const int* p) {
    int v = *p;             // UB if p is null
    if (!p) return -1;      // compiler may remove this check: p was already dereferenced
    return v;
}
```

The consequence of such elimination is that a defensive check written for safety is silently removed.

```mermaid
flowchart TD
    A[Source contains UB on some input] --> B[Compiler assumes UB never occurs]
    B --> C[Optimizer removes checks and reorders code]
    C --> D{Which behavior appears?}
    D --> E[Works in debug build]
    D --> F[Fails in release build]
    D --> G[Fails after compiler upgrade]
    D --> H[Fails on another CPU or ABI]
```

### Major Sources of Undefined Behavior

#### Memory Access and Object Lifetime

| UB | Example | Typical symptom |
| --- | --- | --- |
| Out-of-bounds access | `arr[10]` on a 5-element array, `vec[vec.size()]` | Corrupted neighbors, crashes, security holes |
| Null pointer dereference | `*p` where `p == nullptr` | Segfault, or optimizer removes later checks |
| Use after free | Access through a deleted pointer | Intermittent corruption |
| Use after scope | Pointer to a destroyed local | Stale data, crashes |
| Double free / mismatched free | `delete` twice, `delete` on `new[]` memory | Heap corruption |
| Use of uninitialized object | Reading an indeterminate value | Random values (may be optimized unpredictably) |
| Dangling reference | Returning a reference to a local | Garbage reads |
| Accessing an object outside its lifetime | Using an object after its destructor ran | Undefined |
| Iterator invalidation | Using an iterator after `push_back` reallocation | Stale reads, crashes |

```cpp
#include <string_view>
#include <string>
#include <vector>

const std::string& badRef() {
    std::string s = "arm_left";
    return s;                                   // dangling reference
}

std::string_view badView() {
    return std::string("temp");                 // view of a destroyed temporary
}

void invalidate() {
    std::vector<int> v{1, 2, 3};
    int* first = &v[0];
    v.push_back(4);                             // may reallocate
    int x = *first;                             // possible use after free
    (void)x;
}
```

#### Arithmetic and Numeric

| UB | Example | Note |
| --- | --- | --- |
| Signed integer overflow | `INT_MAX + 1` | Unsigned overflow is well-defined (wraps modulo 2^N) |
| Division by zero | `x / 0`, `x % 0` (integers) | Floating-point division by zero is not UB when IEC 559 is in effect (yields infinity or NaN), but this is implementation-dependent |
| `INT_MIN / -1` | Overflow in division | UB |
| Shift by negative or too-large count | `x << 32` for 32-bit `int` | UB when the count is negative or at least the type width |
| Left shift of a negative signed value | `-1 << 1` | UB before C++20, defined in C++20 |
| Float-to-integer conversion out of range | `int i = 1e20;` | UB |
| Invalid `enum` value conversion (fixed underlying type absent) | Casting an out-of-range integer to an `enum` without a fixed type | UB |

```cpp
#include <cstdint>
#include <cmath>
#include <limits>
#include <optional>

// Safe float-to-int conversion for actuator commands
std::optional<std::int32_t> toCounts(double v) {
    if (!std::isfinite(v)) return std::nullopt;                       // NaN or infinity
    if (v < static_cast<double>(std::numeric_limits<std::int32_t>::min()) ||
        v > static_cast<double>(std::numeric_limits<std::int32_t>::max()))
        return std::nullopt;                                          // out of range: would be UB
    return static_cast<std::int32_t>(v);
}
```

Mixed signed and unsigned arithmetic is a frequent source of logic errors even when it is well-defined:

```cpp
#include <vector>
#include <cstddef>

void bad(const std::vector<int>& v) {
    for (int i = v.size() - 1; i >= 0; --i) { }          // fine here, but...
    for (std::size_t i = v.size() - 1; i >= 0; --i) { }  // infinite loop: size_t is always >= 0
}                                                        // and for an empty vector, size()-1 wraps to a huge value
```

#### Type System and Object Model

| UB | Example | Safe alternative |
| --- | --- | --- |
| Strict aliasing violation | Reading a `float` through an `int*` | `std::memcpy`, `std::bit_cast` (C++20) |
| Type punning via `union` | Writing one member, reading another | `std::memcpy` or `std::bit_cast` (note: C compilers permit union punning, C++ does not) |
| Misaligned access | Casting a `char*` at an odd address to `int*` and dereferencing | `memcpy` into an aligned object |
| Invalid `static_cast` down a hierarchy | Casting to an unrelated derived type | `dynamic_cast` (needs RTTI) or design changes |
| `reinterpret_cast` round trips gone wrong | Using the result as an unrelated type | Restrict to well-defined uses |
| Calling a member function on a null or invalid object | `p->method()` with `p == nullptr` | Check first |
| Deleting a derived object through a base pointer with a non-virtual destructor | `delete basePtr;` | Virtual destructor |
| Missing return in a non-void function | Control reaches the end without `return` | Enable `-Wreturn-type` as an error (flowing off the end is UB, except for `main`) |

```cpp
#include <bit>
#include <cstdint>
#include <cstring>

float bitsToFloat(std::uint32_t bits) {
    // BAD: *reinterpret_cast<float*>(&bits)  -> strict aliasing violation
    return std::bit_cast<float>(bits);          // C++20, well-defined for same-size trivially copyable types
}

std::uint32_t parseU32(const unsigned char* p) {
    std::uint32_t v;
    std::memcpy(&v, p, sizeof v);               // avoids misalignment and aliasing UB, compilers optimize it well
    return v;                                   // note: byte order is still the platform's
}
```

The standard allows inspecting any object through `unsigned char`, `char`, or `std::byte` pointers, which is why `memcpy` and byte-wise parsing are safe.

#### Concurrency

| UB | Example |
| --- | --- |
| Data race | Two threads access a non-atomic variable, at least one writes, no synchronization |
| Destroying a locked mutex | Mutex destructor runs while held |
| Unlocking a mutex you do not own | `unlock()` from the wrong thread |
| Concurrent non-const access to a standard container | Two threads calling `push_back` |
| Accessing a `thread_local` or static object during or after destruction | Static destruction order problems at shutdown |

A data race is UB even when the racing accesses are to a `bool` or an `int` that "seems atomic" on the target hardware, because the compiler may cache, reorder, or duplicate the access.

#### Standard Library Preconditions

Many library functions have preconditions whose violation is UB and is not diagnosed in release builds:

| Call | Precondition violated by |
| --- | --- |
| `vector::operator[]`, `front()`, `back()`, `pop_back()` | Empty or out-of-range access |
| `optional::operator*`, `expected::operator*` | Empty state |
| `*end()` on any container | Dereferencing a past-the-end iterator |
| `std::sort` with a comparator that is not a strict weak ordering | Using `<=`, or comparing NaN values inconsistently |
| `std::copy` into a too-small destination | Overflow |
| `std::memcpy` with overlapping ranges | Use `memmove` |
| `std::memcpy` / `std::memset` on non-trivially-copyable types | Bypasses constructors and invariants |
| `std::span` with mismatched size and pointer | Out-of-range subview |
| `string_view` constructed from a null pointer with a nonzero length | Invalid range |

```cpp
#include <algorithm>
#include <vector>

struct Bad {
    bool operator()(double a, double b) const { return a <= b; }   // NOT a strict weak ordering
};

void crashProne(std::vector<double>& v) {
    std::sort(v.begin(), v.end(), Bad{});       // UB: can read out of bounds in some implementations
}
```

NaN values break `<`-based ordering too. Filter them out or use a comparator that orders them consistently (for example, `std::partial_ordering` with an explicit policy, or `std::strong_order` on floating-point values from C++20, which provides a total order).

#### Templates, ODR, and Initialization

| Issue | Description |
| --- | --- |
| ODR violation | Two different definitions of the same entity across translation units (differing macros, `inline` function bodies, or class layouts) is IFNDR |
| Static initialization order fiasco | Namespace-scope objects in different translation units have unspecified relative initialization order, so one may use another before construction |
| Static destruction order | An object may be used after another static it depends on has been destroyed |
| Exceptions escaping `noexcept` | Calls `std::terminate` (well-defined, but usually fatal) |
| Returning from a `[[noreturn]]` function | UB |
| Reaching `std::unreachable()` (C++23) or a false `[[assume(expr)]]` | UB |
| Modifying a `const` object | Writing to an object defined `const` (even through `const_cast`) |
| Modifying a string literal | UB |

```cpp
// Fiasco mitigation: construct on first use
Logger& logger() {
    static Logger instance;                     // thread-safe initialization since C++11
    return instance;
}
```

### Unspecified and Implementation-Defined Behavior

Code that is not UB can still be non-portable.

| Behavior | Category | Guidance |
| --- | --- | --- |
| Order of function argument evaluation | Unspecified (with sequencing rules tightened in C++17) | Do not depend on it |
| `sizeof(int)`, `sizeof(long)`, `sizeof(void*)` | Implementation-defined | Use fixed-width types (`std::int32_t`) for wire formats |
| Signedness of plain `char` | Implementation-defined | Use `unsigned char`, `std::byte`, or `std::uint8_t` for raw bytes |
| Struct padding and layout | Implementation-defined | Do not memcpy structs into wire formats without `static_assert` checks |
| Endianness | Implementation-defined | Serialize explicitly, `std::endian` (C++20) for detection |
| Bit-field layout | Implementation-defined | Avoid for hardware register maps and protocols |
| Right shift of negative signed values | Implementation-defined before C++20, arithmetic shift required since C++20 | Prefer unsigned for bit manipulation |
| Floating-point results across compilers | Implementation-defined details (fused multiply-add contraction, x87 excess precision, fast-math flags) | Verify with tolerances |

```cpp
#include <cstdint>
#include <type_traits>

struct Wire {
    std::uint16_t id;
    std::uint32_t value;
};
static_assert(sizeof(Wire) == 8, "padding differs: serialize field by field instead");

// Portable little-endian encode
void putLe32(unsigned char* out, std::uint32_t v) {
    out[0] = static_cast<unsigned char>(v);
    out[1] = static_cast<unsigned char>(v >> 8);
    out[2] = static_cast<unsigned char>(v >> 16);
    out[3] = static_cast<unsigned char>(v >> 24);
}
```

Fast-math flags (`-ffast-math`, `/fp:fast`) permit the compiler to assume no NaNs or infinities and to reassociate arithmetic. They change results and can invalidate `isnan` checks, so they are hazardous for control and safety code unless carefully audited [Unverified for specific compilers: check each flag's exact effects in your toolchain documentation].

### Robotics-Specific Pitfalls

| Pitfall | Why it hurts | Mitigation |
| --- | --- | --- |
| Parsing untrusted CAN, serial, or network frames with unchecked lengths | Out-of-bounds reads and writes from malformed input | Validate length fields against buffer size before use, fuzz the parser |
| Casting raw byte buffers to structs | Alignment, aliasing, and padding UB | `memcpy` into a local struct, or field-wise decode |
| NaN or infinity propagating into actuator commands | Comparison logic fails, integer conversion becomes UB | Validate with `std::isfinite`, clamp, and reject before conversion |
| Time arithmetic on mixed clock types | Wrong deadlines, signed overflow of tick counts | `std::chrono` types, `steady_clock`, checked conversions |
| Callbacks capturing references to locals | Use after scope when the callback fires later | Capture by value or use `weak_ptr` |
| Sharing state between control and logging threads without synchronization | Data races, torn reads | Atomics, SPSC ring buffers, snapshot publication |
| Unsigned underflow in indexing (`size() - 1` on empty containers) | Huge index, out-of-bounds access | Check emptiness first, use signed sizes (`std::ssize`) where suitable |
| Angle wraparound using `%` on floating point | `%` is not defined for floats, `fmod` sign surprises | `std::remainder`, `std::fmod` with explicit normalization |
| Holding pointers into containers across insertions | Invalidated pointers | Use indices, handles, or stable storage |
| Uninitialized struct members (state, gains, flags) | Nondeterministic startup behavior | Default member initializers `double kp{};` |
| Mixing units silently (degrees and radians) | Logic errors that no sanitizer catches | Strong types for units |
| Integer overflow in encoder tick accumulation | Signed overflow UB after long runtimes | Use unsigned wraparound with explicit difference logic, or wider types |
| Blocking or allocating in real-time loops | Latency spikes (not UB, but a correctness failure under real-time requirements) | Preallocate, avoid locks |
| Relying on debug-build behavior | Release builds differ | Test with optimization enabled and sanitizers |

**Example: encoder counter with well-defined wraparound**

```cpp
#include <cstdint>

// Encoder reports a 16-bit free-running counter. Compute the signed delta safely.
std::int16_t encoderDelta(std::uint16_t now, std::uint16_t prev) {
    const std::uint16_t diff = static_cast<std::uint16_t>(now - prev);   // unsigned wrap is well-defined
    return static_cast<std::int16_t>(diff);                              // modular conversion, defined since C++20
}
```

Conversion of an out-of-range unsigned value to a signed type was implementation-defined before C++20 and is defined as modular in C++20 and later. Mainstream compilers already behaved this way earlier.

### Defensive Idioms

#### Prefer Types That Encode Invariants

```cpp
#include <array>
#include <cstddef>
#include <span>

double sumFirstN(std::span<const double> data, std::size_t n) {
    auto head = data.first(n);                  // precondition: n <= data.size(), checked by hardened libraries
    double s = 0;
    for (double v : head) s += v;
    return s;
}
```

Useful vocabulary types that remove classes of UB:

| Instead of | Use |
| --- | --- |
| Raw pointer plus length | `std::span` |
| C-style array | `std::array` |
| Raw owning pointer | `std::unique_ptr`, values |
| Nullable pointer to mean "maybe" | `std::optional`, `std::expected` |
| C-style cast | `static_cast`, `std::bit_cast`, `std::memcpy` |
| `union` type punning | `std::variant`, `std::bit_cast` |
| Plain `enum` | `enum class` with a fixed underlying type |
| Manual index loops | Range-`for` and algorithms |
| Uninitialized locals | Initialize at declaration |

#### Checked Access

```cpp
#include <vector>

double safeGet(const std::vector<double>& v, std::size_t i, double fallback) {
    return i < v.size() ? v[i] : fallback;      // explicit bounds check
}
// v.at(i) throws std::out_of_range, so it is only appropriate where exceptions are allowed
```

#### Assertions, Contracts, and Assumptions

- Use `assert` for internal invariants that indicate programming errors. `assert` compiles out when `NDEBUG` is defined, so do not use it for runtime input validation.
- Use explicit checks with error returns for conditions that can occur with valid but unlucky inputs (sensor glitches, malformed frames).
- C++26 contracts are intended to standardize precondition and postcondition checking [Unverified: compiler support is still emerging].
- `[[assume(expr)]]` (C++23) and `std::unreachable()` (C++23) tell the optimizer a condition holds. If the assumption is false, the behavior is undefined, so use them only for facts you have proven.

```cpp
#include <cassert>

void setGain(double g) {
    assert(g >= 0.0 && "gain must be non-negative");   // programming error if violated
}
```

#### Compile-Time Checking

`constexpr` and `consteval` evaluation diagnoses UB such as overflow, out-of-bounds access, and null dereference as compile errors, so testing pure logic in constant expressions is a cheap way to find UB.

```cpp
#include <array>
#include <cstddef>

constexpr int sumArray() {
    std::array<int, 3> a{1, 2, 3};
    int s = 0;
    for (std::size_t i = 0; i < a.size(); ++i) s += a[i];
    // s += a[3];   // out-of-bounds: would make this a compile error in a constant expression
    return s;
}
static_assert(sumArray() == 6);
```

### Detection Tooling

| Tool | What it detects | Notes |
| --- | --- | --- |
| AddressSanitizer (`-fsanitize=address`) | Heap, stack, and global buffer overflows, use-after-free, use-after-scope (with `-fsanitize-address-use-after-scope`), double free, leaks (via LeakSanitizer) | Roughly 2x slowdown and higher memory use (typical figures) |
| UndefinedBehaviorSanitizer (`-fsanitize=undefined`) | Signed overflow, invalid shifts, null dereference, misaligned access, invalid enum or bool loads, out-of-bounds on arrays with known bounds, float-to-int overflow (`float-cast-overflow`, not enabled by default) | Individual checks can be enabled separately, and a trapping mode (`-fsanitize-trap`) exists for small runtimes |
| ThreadSanitizer (`-fsanitize=thread`) | Data races, some deadlocks | Not combinable with ASan |
| MemorySanitizer (Clang, `-fsanitize=memory`) | Reads of uninitialized memory | Requires an instrumented standard library and dependencies, Linux-focused |
| Valgrind (Memcheck, Helgrind, DRD) | Invalid memory access, leaks, races | No recompilation, large slowdown |
| Compiler warnings (`-Wall -Wextra -Wpedantic -Wconversion -Wshadow -Wnull-dereference -Wuninitialized -Wreturn-type`) | Many static UB patterns | Treat as errors in CI (`-Werror`) |
| Static analyzers (`clang-tidy`, Clang Static Analyzer, cppcheck, commercial tools) | Null derefs, use-after-move, dangling handles, leaks | False positives and negatives both occur |
| Hardened standard library modes (`_GLIBCXX_ASSERTIONS`, libc++ hardening modes) | Bounds checks on `operator[]`, `front()`, `back()` and similar | Lower cost than full debug mode [Unverified for specific versions] |
| Debug iterator modes (`_GLIBCXX_DEBUG`, `_ITERATOR_DEBUG_LEVEL`) | Invalid iterator use | ABI-changing, so build all code consistently |
| Fuzzers (libFuzzer, AFL++, honggfuzz) with sanitizers | Input-dependent UB in parsers and decoders | Pair with ASan and UBSan |
| Model checkers for lock-free code (CDSChecker, Relacy, GenMC) | Weak-memory bugs | Availability and maintenance vary [Unverified] |
| Bounds-safe compiler modes (`-fbounds-safety` in some Clang versions, `-fstack-protector`, `-D_FORTIFY_SOURCE`) | Some overflow classes at runtime | Coverage differs per toolchain |

```bash
# Development / CI build with common sanitizers (Clang or GCC)
clang++ -std=c++20 -O1 -g -fno-omit-frame-pointer \
        -fsanitize=address,undefined -fno-sanitize-recover=undefined \
        -Wall -Wextra -Wpedantic -Wconversion -Werror \
        main.cpp -o robot_test

# Separate build for data races (cannot be combined with ASan)
clang++ -std=c++20 -O1 -g -fsanitize=thread main.cpp -o robot_tsan
```

```mermaid
flowchart LR
    A[Write code with safe types] --> B[Compile with strict warnings as errors]
    B --> C[Static analysis: clang-tidy, analyzers]
    C --> D[Unit tests under ASan and UBSan]
    D --> E[Separate TSan run for concurrency]
    E --> F[Fuzz parsers and decoders with sanitizers]
    F --> G[Simulation and hardware-in-the-loop soak tests]
```

**Key Points**

- Sanitizers only observe executions that actually run, so absence of reports does not prove absence of UB. Combine them with fuzzing, broad tests, and static analysis.
- Run sanitizer builds in CI and simulation, not on production hardware, because of overhead.
- Test with optimizations enabled, because some UB only manifests at higher optimization levels (for example, `-O2`).
- Test on more than one compiler and architecture. Different compilers make different optimization choices, and weakly ordered CPUs (ARM) expose concurrency bugs that x86 can hide.

### A Worked Example: Finding and Fixing UB in a Frame Parser

```cpp
// BEFORE: multiple UB hazards
struct Header { std::uint8_t start; std::uint8_t len; std::uint16_t id; };

int parse(const unsigned char* buf, int n) {
    const Header* h = reinterpret_cast<const Header*>(buf);   // alignment + aliasing UB
    if (h->start != 0xAA) return -1;
    int payload = h->len;                                     // n never compared to len
    int sum = 0;
    for (int i = 0; i <= payload; ++i)                        // off-by-one: <= reads one extra byte
        sum += buf[sizeof(Header) + i];                       // may read beyond the buffer
    return sum;                                               // signed overflow possible for large sums
}
```

```cpp
// AFTER: bounds-checked, no aliasing, no signed overflow
#include <cstdint>
#include <cstring>
#include <expected>
#include <span>

enum class ParseError { TooShort, BadStart, LengthMismatch };

struct Header { std::uint8_t start; std::uint8_t len; std::uint16_t id; };

std::expected<std::uint32_t, ParseError> parse(std::span<const unsigned char> buf) {
    constexpr std::size_t kHeader = 4;                        // fixed wire size, checked below
    static_assert(sizeof(Header) == kHeader, "wire header size assumption");

    if (buf.size() < kHeader) return std::unexpected(ParseError::TooShort);

    Header h;
    std::memcpy(&h, buf.data(), kHeader);                     // safe copy, no alignment or aliasing UB
    if (h.start != 0xAA) return std::unexpected(ParseError::BadStart);

    if (buf.size() - kHeader < h.len)                         // subtraction is safe: size >= kHeader
        return std::unexpected(ParseError::LengthMismatch);

    std::uint32_t sum = 0;                                    // unsigned: wraparound is well-defined
    for (std::size_t i = 0; i < h.len; ++i)
        sum += buf[kHeader + i];
    return sum;
}
```

The fixed version checks sizes before use, copies instead of casting, uses an exclusive loop bound, accumulates in an unsigned type, returns a typed error instead of a sentinel, and uses `std::expected` so callers cannot ignore failure silently (mark the function `[[nodiscard]]` in real code). Struct layout is still platform-dependent, so a production parser would decode fields byte by byte with explicit endianness rather than `memcpy` into a `Header`.

### Common Pitfalls Reference

| Pitfall | Consequence | Fix |
| --- | --- | --- |
| Assuming signed overflow wraps | Optimizer removes checks | Use unsigned arithmetic, wider types, or explicit pre-checks |
| Dereferencing before null check | Check removed | Check first |
| Reading uninitialized variables | Nondeterministic behavior | Initialize at declaration |
| Type punning via cast or union | Strict aliasing UB | `std::bit_cast`, `memcpy` |
| Casting byte buffers to structs | Alignment and aliasing UB | Copy or decode field by field |
| Comparators that are not strict weak orderings | Undefined behavior in `sort` and associative containers | Use `<`, handle NaN explicitly |
| Erasing while iterating | Iterator invalidation | Use `erase_if` or `it = c.erase(it)` |
| Storing iterators, pointers, or views across container modification | Dangling | Use indices, reserve capacity, or stable containers |
| Returning references or views to temporaries | Dangling | Return by value, or ensure the owner outlives the view |
| Range-`for` over a temporary's member | Dangling before some C++23 lifetime extensions | Bind the temporary to a named variable first |
| Lambdas capturing locals by reference and outliving them | Use after scope | Capture by value |
| Using `memcpy`/`memset` on non-trivial types | Broken invariants | Use construction and assignment |
| Data races on flags and counters | UB even for `bool` | `std::atomic` |
| Double-checked locking with plain variables | Data race | `std::call_once`, function-local statics |
| Shifting by an unchecked amount | UB | Mask or validate the count |
| Using `INT_MIN` with `abs` or negation | Overflow | Widen or check |
| Missing `return` on some paths | UB | `-Werror=return-type` |
| Exceptions thrown across C ABI or callback boundaries | Termination or UB | Catch and convert at the boundary |
| Base class with virtual functions and a non-virtual destructor | UB on delete through a base pointer | Virtual (or protected non-virtual) destructor |
| `assert` used for input validation | Removed in release builds | Explicit checks |
| Fast-math without auditing NaN and infinity assumptions | Checks removed, results change | Avoid or restrict per-function, and test |
| Assuming an ISO type size or layout | Portability bugs | Fixed-width types and `static_assert` |
| Trusting that "it works" | Latent bug | Sanitizers, fuzzing, multiple compilers and architectures |

### Best Practices Checklist

1. Treat any UB as a critical defect, regardless of whether it currently appears to work.
2. Compile with high warning levels (`-Wall -Wextra -Wpedantic -Wconversion`) and treat warnings as errors in CI.
3. Run unit and integration tests under AddressSanitizer and UndefinedBehaviorSanitizer, with a separate ThreadSanitizer run for concurrent code.
4. Fuzz every parser and decoder that handles untrusted or hardware-provided bytes, with sanitizers enabled.
5. Enable hardened standard library assertions in development and, where the cost is acceptable, in production builds.
6. Prefer safe vocabulary types (`std::span`, `std::array`, `std::optional`, `std::expected`, `std::unique_ptr`, `enum class`) over raw pointers, C arrays, and sentinel values.
7. Initialize every variable at its declaration and give members default initializers.
8. Validate all external inputs (lengths, ranges, NaN and infinity) before using them for indexing, arithmetic, or conversion.
9. Use unsigned types for wrapping counters and bit manipulation, and check or widen signed arithmetic that can overflow.
10. Use `std::bit_cast` and `std::memcpy` for type punning, and decode wire formats field by field with explicit endianness.
11. Avoid `reinterpret_cast`, C-style casts, `const_cast` on originally-const objects, and `union` punning.
12. Keep ownership explicit with RAII, and never let views, references, or iterators outlive the data they refer to.
13. Synchronize all shared mutable data (mutexes or atomics), and document which thread owns each object.
14. Use `constexpr` tests to detect UB in pure logic at compile time.
15. Test optimized builds on multiple compilers and CPU architectures, and never rely on debug-build behavior.
16. Use `assert` only for internal invariants, and use `[[assume]]` and `std::unreachable()` only for proven facts.
17. Pair software checks with hardware and safety-rated protections, since no software technique can guarantee freedom from every fault.

### Conclusion

Undefined behavior is not just a source of crashes but a contract violation that lets compilers transform code in ways that discard safety checks and produce results that vary with build settings and platforms. For robotics and automation, where malformed sensor data, long uptimes, real-time threads, and hardware interfaces all raise the stakes, the most reliable defense is layered: safe vocabulary types and RAII that make whole classes of UB unrepresentable, strict validation of external input, well-defined arithmetic and type-punning idioms, strong compiler warnings, sanitizer-driven testing, fuzzing, and static analysis. These techniques reduce risk substantially but cannot prove correctness, so critical functions should also be protected by independent hardware mechanisms and a fault-management design.

**Related Topics**

- Sanitizer configuration and CI integration (ASan, UBSan, TSan, MSan)
- Fuzzing parsers and protocol decoders with libFuzzer and AFL++
- `std::span`, `std::mdspan`, and bounds-safe programming
- Strict aliasing, `std::bit_cast`, and object representation
- Integer safety: checked arithmetic and saturating operations
- Floating-point semantics, NaN handling, and fast-math hazards
- The C++ memory model and data race freedom
- Hardened standard library modes and `-fbounds-safety`
- Contracts, `[[assume]]`, and precondition checking (C++26 preview)
- Static analysis with `clang-tidy` and the Clang Static Analyzer
- Coding standards for safety-critical C++ (MISRA C++, AUTOSAR C++14, C++ Core Guidelines)
- Memory-safe language interoperability and incremental migration strategies