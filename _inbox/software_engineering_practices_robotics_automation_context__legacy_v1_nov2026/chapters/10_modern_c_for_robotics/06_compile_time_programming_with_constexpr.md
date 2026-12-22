## Compile Time Programming with constexpr


### Overview

Robotics software contains a large amount of data and logic that is fixed when the program is built: kinematic parameters, DH tables, CRC lookup tables, trigonometric tables, unit conversion factors, protocol frame layouts, filter coefficients, and configuration validation. Computing these at runtime wastes cycles and startup time, and validating them at runtime leaves errors to be discovered on the robot. **Compile-time programming** moves this work into the compiler. In C++, the `constexpr` family of keywords (`constexpr`, `consteval`, `constinit`, `if constexpr`) lets ordinary-looking C++ code execute during compilation, so results become constants embedded in the binary and violations become compile errors.

**Key Points**

- `constexpr` on a function means it *can* be evaluated at compile time. It is still callable at runtime unless forced otherwise.
- `constexpr` on a variable means the variable is a constant expression, is implicitly `const`, and must be initialized by a constant expression.
- `consteval` (C++20) makes a function an *immediate function* that must be evaluated at compile time.
- `constinit` (C++20) guarantees constant (static) initialization of a variable that is not itself `const`.
- `if constexpr` (C++17) selects a branch at compile time and discards the other during template instantiation.
- The set of operations allowed in constant evaluation has grown every standard (C++11 single return expression, C++14 loops and locals, C++17 `constexpr` lambdas, C++20 `constexpr` dynamic allocation with transient scope and `constexpr` `std::vector`/`std::string`, C++23 further relaxations).
- Constant evaluation cannot exhibit undefined behavior. The compiler rejects overflow, out-of-bounds access, and null dereference in a constant expression, which makes it a useful checking tool.
- Behavior described here follows the ISO C++ standard. Compiler support, evaluation step limits, and compile times vary by compiler and version.

### Evolution of Compile-Time Facilities

```mermaid
flowchart LR
    A[C++03<br/>Template metaprogramming<br/>enum tricks] --> B[C++11<br/>constexpr: single return expression<br/>static_assert]
    B --> C[C++14<br/>Loops, locals, mutation<br/>variable templates]
    C --> D[C++17<br/>if constexpr<br/>constexpr lambdas<br/>inline variables]
    D --> E[C++20<br/>consteval, constinit<br/>constexpr new/delete<br/>constexpr vector and string<br/>is_constant_evaluated]
    E --> F[C++23<br/>if consteval<br/>relaxed constexpr rules<br/>constexpr cmath subset in some libraries]
```

| Standard | Compile-time capability added |
| --- | --- |
| C++11 | `constexpr` functions (single `return`), `constexpr` variables, literal types, `static_assert` |
| C++14 | Multi-statement `constexpr` functions, local variables, loops, mutation of locals, variable templates |
| C++17 | `if constexpr`, `constexpr` lambdas, `constexpr` `std::array` accessors and many algorithms, inline variables, structured bindings in `constexpr` contexts |
| C++20 | `consteval`, `constinit`, `std::is_constant_evaluated`, `constexpr` virtual functions, `constexpr` `try`/`catch` blocks (without throwing at compile time), transient `constexpr` allocation, `constexpr` `std::vector`/`std::string`, class-type non-type template parameters, `constexpr` `<algorithm>` and `<numeric>` |
| C++23 | `if consteval`, `static constexpr` variables in `constexpr` functions, relaxed rules for unused `constexpr` function parameters and return types, `constexpr` for more library facilities (varies) |

### Constant Expressions and Literal Types

A **constant expression** is an expression the compiler can evaluate during translation. A **literal type** is a type usable in constant evaluation: scalar types, references, literal class types (with a `constexpr` constructor and, since C++20, a `constexpr` destructor if non-trivial), and arrays of literal types.

```cpp
#include <array>
#include <cstdint>

constexpr int kControlHz = 200;                       // constant expression
constexpr double kPeriod = 1.0 / kControlHz;          // computed at compile time
constexpr std::array<int, 3> kIds{10, 20, 30};        // literal type

int lookup(int i) { return kIds[static_cast<std::size_t>(i)]; }   // runtime use of constexpr data

static_assert(kPeriod == 0.005, "control period");
```

The contexts that *require* a constant expression are: `static_assert`, array bounds, non-type template arguments, `constexpr` variable initializers, `case` labels, and `noexcept(expr)`/`explicit(expr)`/`requires` conditions.

### `constexpr` Variables and Functions

#### `constexpr` Variables

```cpp
constexpr double kPi = 3.14159265358979323846;
constexpr double deg2rad(double d) { return d * kPi / 180.0; }

constexpr double kQuarterTurn = deg2rad(90.0);        // evaluated at compile time
```

A `constexpr` variable at namespace scope has internal linkage by default (because it is `const`). Use `inline constexpr` (C++17) in headers to share a single entity across translation units.

```cpp
// limits.hpp
inline constexpr double kMaxJointVelocity = 3.14;     // one definition program-wide
```

#### `constexpr` Functions

A `constexpr` function can be evaluated at compile time when all arguments are constant expressions, and otherwise runs as a normal function.

```cpp
#include <cstddef>

constexpr std::size_t factorial(std::size_t n) {
    std::size_t r = 1;
    for (std::size_t i = 2; i <= n; ++i) r *= i;      // loops allowed since C++14
    return r;
}

static_assert(factorial(5) == 120);                   // compile time

int main(int argc, char**) {
    constexpr auto a = factorial(6);                  // forced compile time (constexpr variable)
    auto b = factorial(static_cast<std::size_t>(argc));   // runtime call
    return static_cast<int>(a + b);
}
```

**Key Points**

- Being `constexpr` does not guarantee compile-time evaluation. To force it, use the result in a constant-expression context (a `constexpr` variable, `static_assert`, template argument) or use `consteval`.
- A `constexpr` function must have at least one set of arguments that yields a constant expression, otherwise the program is ill-formed with no diagnostic required (though C++23 relaxed this rule).
- `constexpr` functions are implicitly `inline`.
- Prior to C++23, a `constexpr` function could not contain `goto`, `static`/`thread_local` variables, or uninitialized variables, and had to use only literal types for parameters and return values.

#### Constructors and Literal Classes

```cpp
#include <cmath>

struct Vec2 {
    double x{}, y{};
    constexpr Vec2() = default;
    constexpr Vec2(double x_, double y_) : x(x_), y(y_) {}

    constexpr Vec2 operator+(Vec2 o) const { return {x + o.x, y + o.y}; }
    constexpr Vec2 operator*(double k) const { return {x * k, y * k}; }
    constexpr double dot(Vec2 o) const { return x * o.x + y * o.y; }
    constexpr double norm2() const { return dot(*this); }
};

constexpr Vec2 kOrigin{};
constexpr Vec2 kGoal = Vec2{1.0, 2.0} * 3.0;
static_assert(kGoal.norm2() == 45.0);
```

Note that `std::sqrt` and other `<cmath>` functions are not required to be `constexpr` in the standard until C++26 (though GCC provides them as compiler builtins usable in constant expressions, and other compilers may not) [Unverified for specific compiler versions]. For portable compile-time math, write your own `constexpr` implementations (see the sine table example below).

### Compile-Time Errors with `static_assert`

`static_assert` turns design assumptions into build failures. It is the main way to enforce invariants on constants, types, and layouts.

```cpp
#include <cstdint>
#include <type_traits>

struct CanFrame {
    std::uint32_t id;
    std::uint8_t  dlc;
    std::uint8_t  data[8];
};

static_assert(std::is_trivially_copyable_v<CanFrame>, "must be memcpy-safe");
static_assert(std::is_standard_layout_v<CanFrame>, "must be standard layout");
static_assert(sizeof(CanFrame) <= 16, "frame too large: check padding and ABI");
static_assert(offsetof(CanFrame, data) == 5, "unexpected layout");   // requires <cstddef>
```

Struct size and offsets depend on the platform ABI, so these assertions act as portability guards rather than guarantees. The message string is optional since C++17.

### `if constexpr` and Compile-Time Branching

`if constexpr` evaluates its condition during instantiation and discards the untaken branch, so the discarded branch need not compile for that instantiation (it must still be syntactically valid, and in a template it is only checked if it does not depend on template parameters).

```cpp
#include <cstdint>
#include <cstring>
#include <type_traits>

template <typename T>
void writeWire(std::uint8_t* out, T value) {
    static_assert(std::is_arithmetic_v<T>);
    if constexpr (std::is_floating_point_v<T>) {
        static_assert(sizeof(T) == 4 || sizeof(T) == 8);
        std::memcpy(out, &value, sizeof(T));                 // raw IEEE bytes
    } else if constexpr (sizeof(T) == 1) {
        out[0] = static_cast<std::uint8_t>(value);
    } else {
        for (std::size_t i = 0; i < sizeof(T); ++i)          // little-endian encode
            out[i] = static_cast<std::uint8_t>(static_cast<std::make_unsigned_t<T>>(value) >> (8 * i));
    }
}
```

`if constexpr` replaces many tag-dispatch and SFINAE patterns and, unlike a plain `if`, prevents ill-formed code in inactive branches from being instantiated. A plain `if` with a constant condition still compiles both branches.

### Generating Lookup Tables at Compile Time

#### Sine Table with Custom `constexpr` Math

```cpp
#include <array>
#include <cstddef>

namespace ct {
constexpr double kPi = 3.14159265358979323846;

constexpr double wrapPi(double x) {                    // wrap to [-pi, pi]
    while (x >  kPi) x -= 2.0 * kPi;
    while (x < -kPi) x += 2.0 * kPi;
    return x;
}

constexpr double sin(double x) {                       // Taylor series, adequate for a table
    x = wrapPi(x);
    double term = x, sum = x;
    for (int n = 1; n < 12; ++n) {
        term *= -x * x / ((2.0 * n) * (2.0 * n + 1.0));
        sum += term;
    }
    return sum;
}
}  // namespace ct

template <std::size_t N>
constexpr std::array<double, N> makeSineTable() {
    std::array<double, N> t{};
    for (std::size_t i = 0; i < N; ++i)
        t[i] = ct::sin(2.0 * ct::kPi * static_cast<double>(i) / static_cast<double>(N));
    return t;
}

inline constexpr auto kSine = makeSineTable<256>();    // lives in .rodata, no runtime init

double fastSin(std::size_t phase) { return kSine[phase % kSine.size()]; }
```

The Taylor series for the sine function used above is:

$$\sin x = \sum_{n=0}^{\infty} \frac{(-1)^n x^{2n+1}}{(2n+1)!}$$

The loop implements the recurrence $t_{n} = -t_{n-1}\,\dfrac{x^2}{(2n)(2n+1)}$, which avoids computing large factorials. After range reduction to $[-\pi, \pi]$, twelve terms give small error for a lookup table, but validate accuracy against a reference before using it in a control loop [Inference: accuracy depends on the range reduction and term count].

#### CRC-32 Table

```cpp
#include <array>
#include <cstdint>
#include <cstddef>
#include <span>

constexpr std::array<std::uint32_t, 256> makeCrcTable() {
    std::array<std::uint32_t, 256> table{};
    for (std::uint32_t i = 0; i < 256; ++i) {
        std::uint32_t c = i;
        for (int k = 0; k < 8; ++k)
            c = (c & 1u) ? (0xEDB88320u ^ (c >> 1)) : (c >> 1);
        table[i] = c;
    }
    return table;
}

inline constexpr auto kCrcTable = makeCrcTable();

constexpr std::uint32_t crc32(std::span<const std::uint8_t> data) {
    std::uint32_t crc = 0xFFFFFFFFu;
    for (std::uint8_t b : data)
        crc = kCrcTable[(crc ^ b) & 0xFFu] ^ (crc >> 8);
    return crc ^ 0xFFFFFFFFu;
}

constexpr std::uint8_t kCheck[] = {'1','2','3','4','5','6','7','8','9'};
static_assert(crc32(kCheck) == 0xCBF43926u, "CRC-32 self-test failed");
```

The `static_assert` runs the checksum during compilation against the well-known test vector for the string `"123456789"`, so a table bug fails the build. `std::span` is used in constant expressions here, which requires C++20.

### `constexpr` Containers and Algorithms

Since C++20, `<algorithm>` and `<numeric>` functions are `constexpr`, and `std::array` is fully usable at compile time. `std::vector` and `std::string` are `constexpr`-capable, but any dynamic allocation made during constant evaluation must be released before evaluation ends (transient allocation), so a `constexpr` variable cannot directly hold a `std::vector`.

```cpp
#include <algorithm>
#include <array>
#include <numeric>
#include <vector>

constexpr int sortedSum() {
    std::vector<int> v{5, 3, 9, 1};                   // transient allocation inside constant evaluation
    std::sort(v.begin(), v.end());
    return std::accumulate(v.begin(), v.end(), 0);    // vector destroyed before returning
}
static_assert(sortedSum() == 18);

// Pattern: compute with vector, export as std::array
constexpr auto makeSortedIds() {
    std::array<int, 4> out{5, 3, 9, 1};
    std::sort(out.begin(), out.end());                // constexpr sort since C++20
    return out;
}
inline constexpr auto kSortedIds = makeSortedIds();
```

**Key Points**

- Use `std::array` (or a fixed-capacity container of your own) for data that must persist as a `constexpr` variable.
- A common two-pass pattern computes the result size in one `constexpr` call and then fills an exactly sized `std::array` in a second call, because array sizes must be constant expressions.
- Standard library support for `constexpr` containers and algorithms varies by implementation and version [Unverified for specific versions].

### `consteval`: Immediate Functions (C++20)

A `consteval` function must produce a constant on every call. Any call that cannot be evaluated at compile time is ill-formed. This makes it suitable for validation and code generation helpers where runtime fallback would be wrong.

```cpp
#include <cstdint>

consteval std::uint8_t checkedId(int v) {
    if (v < 0 || v > 127) throw "CAN node id out of range";   // throw in constant evaluation => compile error
    return static_cast<std::uint8_t>(v);
}

constexpr auto kArmNode = checkedId(12);          // OK
// constexpr auto kBad   = checkedId(200);        // compile error with the message text in the diagnostic

int main(int argc, char**) {
    // return checkedId(argc);                    // error: argc is not a constant expression
    return kArmNode;
}
```

Reaching a `throw` expression during constant evaluation makes the expression non-constant, which causes a compile error. This idiom produces readable diagnostics without runtime cost.

#### Compile-Time String Validation

```cpp
#include <cstddef>
#include <string_view>

consteval bool validTopic(std::string_view s) {
    if (s.empty() || s.front() != '/') return false;
    for (char c : s)
        if (!((c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '/' || c == '_'))
            return false;
    return true;
}

template <std::size_t N>
struct FixedString {                                   // class-type NTTP (C++20)
    char value[N]{};
    constexpr FixedString(const char (&s)[N]) { for (std::size_t i = 0; i < N; ++i) value[i] = s[i]; }
    constexpr operator std::string_view() const { return {value, N - 1}; }
};

template <FixedString Name>
struct Topic {
    static_assert(validTopic(std::string_view{Name}), "invalid topic name");
    static constexpr std::string_view name = Name;
};

using OdomTopic = Topic<"/robot/odom">;                // OK
// using BadTopic = Topic<"Robot Odom">;               // compile error: invalid topic name
```

### `constinit` (C++20)

`constinit` guarantees that a variable with static or thread storage duration is initialized by constant initialization, avoiding the **static initialization order fiasco** for dynamic initializers. Unlike `constexpr`, the variable is mutable.

```cpp
struct Config {
    int   maxRetries;
    float gain;
    constexpr Config(int r, float g) : maxRetries(r), gain(g) {}
};

constinit Config gConfig{3, 0.5f};                     // constant-initialized, but modifiable at runtime

void tune(float g) { gConfig.gain = g; }
```

If the initializer is not a constant expression, `constinit` produces a compile error. Note that `constinit` guarantees initialization only. It does not protect against data races when the variable is modified from multiple threads.

### Distinguishing Compile Time from Runtime

```cpp
#include <type_traits>

constexpr double fastOrExact(double x) {
    if (std::is_constant_evaluated()) {                // C++20
        return x * x;                                  // simple, portable in constant evaluation
    } else {
        return runtimeOptimizedSquare(x);              // e.g., intrinsics; not usable at compile time
    }
}

// C++23 syntax: no <type_traits> needed, and it works for immediate contexts
constexpr int pick(int x) {
    if consteval { return x * 2; }
    else         { return x + 1; }
}
```

A frequent mistake is writing `if constexpr (std::is_constant_evaluated())`. The condition of `if constexpr` is itself a constant-evaluated context, so it is always `true`. Use a plain `if`, or `if consteval` in C++23.

### Compile-Time Programming Techniques for Robotics

#### Forward Kinematics Parameters

```cpp
#include <array>
#include <cstddef>

struct DhParam { double a, alpha, d, theta0; };

template <std::size_t Dof>
struct ArmModel {
    std::array<DhParam, Dof> dh;
    constexpr double reachUpperBound() const {          // sum of link lengths bounds the reach
        double r = 0.0;
        for (const auto& p : dh) r += (p.a < 0 ? -p.a : p.a) + (p.d < 0 ? -p.d : p.d);
        return r;
    }
};

inline constexpr ArmModel<3> kPlanarArm{{{
    {0.30, 0.0, 0.0, 0.0},
    {0.25, 0.0, 0.0, 0.0},
    {0.10, 0.0, 0.0, 0.0},
}}};

static_assert(kPlanarArm.reachUpperBound() > 0.6, "arm too short for workspace requirement");
```

A planar two-link arm's end-effector position illustrates why baking geometry into constants is useful:

$$x = l_1\cos\theta_1 + l_2\cos(\theta_1+\theta_2), \qquad y = l_1\sin\theta_1 + l_2\sin(\theta_1+\theta_2)$$

With `constexpr` link lengths and a `constexpr` sine and cosine, the workspace boundary and reachability checks can be verified at build time.

#### Unit-Safe Constants and Conversions

```cpp
constexpr double operator""_deg(long double d) { return static_cast<double>(d) * 3.14159265358979323846 / 180.0; }
constexpr double operator""_ms(long double v)  { return static_cast<double>(v) / 1000.0; }

constexpr double kHomeAngle   = 45.0_deg;      // radians, computed at compile time
constexpr double kDebounce    = 25.0_ms;       // seconds
static_assert(kHomeAngle > 0.78 && kHomeAngle < 0.79);
```

User-defined literals can be `constexpr`, so unit conversion has no runtime cost.

#### Compile-Time Filter Coefficients

A first-order low-pass filter with cutoff frequency $f_c$ and sample period $T_s$ has smoothing factor:

$$\alpha = \frac{T_s}{T_s + \dfrac{1}{2\pi f_c}}$$

```cpp
struct LowPass {
    double alpha;
    double y = 0.0;
    constexpr LowPass(double cutoffHz, double sampleHz)
        : alpha(makeAlpha(cutoffHz, sampleHz)) {}
    constexpr double step(double x) { y += alpha * (x - y); return y; }
private:
    static constexpr double makeAlpha(double fc, double fs) {
        constexpr double twoPi = 6.28318530717958647692;
        const double ts = 1.0 / fs;
        return ts / (ts + 1.0 / (twoPi * fc));
    }
};

constexpr LowPass kEncoderFilter{20.0, 1000.0};
static_assert(kEncoderFilter.alpha > 0.0 && kEncoderFilter.alpha < 1.0);

constexpr double simulate() {                          // run the filter at compile time as a unit test
    LowPass f{20.0, 1000.0};
    double out = 0.0;
    for (int i = 0; i < 200; ++i) out = f.step(1.0);
    return out;
}
static_assert(simulate() > 0.99, "step response should settle");
```

Because constant evaluation is deterministic and free of undefined behavior, `static_assert` on a `constexpr` simulation acts as a compile-time unit test. Floating-point results at compile time may differ from runtime results in the last bits depending on the compiler, target, and optimization flags [Unverified: verify for your toolchain and use tolerances rather than exact equality].

#### Compile-Time State Machine Transition Table

```cpp
#include <array>
#include <cstddef>
#include <cstdint>

enum class State : std::uint8_t { Idle, Homing, Running, Fault, Count };
enum class Event : std::uint8_t { Start, HomeDone, Error, Reset, Count };

constexpr auto kStates = static_cast<std::size_t>(State::Count);
constexpr auto kEvents = static_cast<std::size_t>(Event::Count);

constexpr auto makeTransitions() {
    std::array<std::array<State, kEvents>, kStates> t{};
    for (auto& row : t) for (auto& s : row) s = State::Fault;     // default: any unexpected event faults
    auto set = [&](State from, Event e, State to) {
        t[static_cast<std::size_t>(from)][static_cast<std::size_t>(e)] = to;
    };
    set(State::Idle,    Event::Start,    State::Homing);
    set(State::Homing,  Event::HomeDone, State::Running);
    set(State::Running, Event::Error,    State::Fault);
    set(State::Fault,   Event::Reset,    State::Idle);
    return t;
}

inline constexpr auto kTransitions = makeTransitions();

constexpr State next(State s, Event e) {
    return kTransitions[static_cast<std::size_t>(s)][static_cast<std::size_t>(e)];
}

static_assert(next(State::Idle, State::Idle == State{} ? Event::Start : Event::Start) == State::Homing);
static_assert(next(State::Running, Event::Error) == State::Fault);
```

The first `static_assert` line above is written in a redundant way. A clearer equivalent is `static_assert(next(State::Idle, Event::Start) == State::Homing);`. A table-driven state machine with `constexpr` transitions is stored in read-only memory, and its legal transitions are testable at build time.

### `constexpr` Lambdas (C++17) and Functional Patterns

Lambdas are implicitly `constexpr` when they satisfy the requirements.

```cpp
#include <array>
#include <cstddef>

constexpr auto square = [](int x) { return x * x; };
static_assert(square(7) == 49);

template <std::size_t N, typename F>
constexpr auto generate(F f) {
    std::array<decltype(f(std::size_t{})), N> out{};
    for (std::size_t i = 0; i < N; ++i) out[i] = f(i);
    return out;
}

inline constexpr auto kSquares = generate<8>([](std::size_t i) { return i * i; });
static_assert(kSquares[5] == 25);
```

### Compile-Time Programming Compared to Template Metaprogramming

| Aspect | Template metaprogramming (TMP) | `constexpr` / `consteval` |
| --- | --- | --- |
| Syntax | Recursive templates, specializations | Ordinary imperative C++ |
| Data | Types and integral constants | Any literal type, including floating-point and arrays |
| Loops | Recursion via instantiation | `for`/`while` |
| Compile-time cost | High (each instantiation is a new type) | Generally lower, interpreter-style evaluation |
| Diagnostics | Often deep template traces | Point of failure in a normal function, plus custom `throw` messages |
| Best for | Manipulating types | Manipulating values |

Use `constexpr` for value computation and templates (with concepts) for type computation. They combine freely: `constexpr` results can be template arguments, and type traits can appear in `constexpr` functions.

### Limits and Costs

- **Evaluation limits.** Compilers cap constexpr evaluation steps and recursion depth (for example, GCC `-fconstexpr-ops-limit` and `-fconstexpr-depth`, Clang `-fconstexpr-steps` and `-fconstexpr-depth`). Large tables can hit these limits and may need the flags raised or algorithms simplified.
- **Compile time and memory.** Computing very large tables or running heavy algorithms during compilation slows builds. Measure with `-ftime-trace` (Clang) or `-ftime-report` (GCC).
- **Binary size.** Large `constexpr` tables are placed in read-only data. On flash-constrained microcontrollers, a table trades flash for CPU time, so size it deliberately.
- **Debuggability.** You cannot step through constant evaluation in a debugger. Reproduce the logic at runtime (the same `constexpr` function is callable there) to debug it.
- **Cross-compilation.** Compile-time floating-point uses the compiler host's evaluation, with the result converted for the target. Differences between host and target floating-point behavior can produce results that differ from a runtime evaluation on the robot [Unverified per toolchain].
- **Code bloat.** Each distinct `constexpr` template instantiation can produce distinct data, and inline variables are merged across translation units by the linker.

### Common Pitfalls

| Pitfall | Consequence | Fix |
| --- | --- | --- |
| Assuming `constexpr` function calls always run at compile time | Runtime evaluation, hidden cost | Assign to a `constexpr` variable, or use `consteval` |
| `constexpr` variable of a non-literal type (for example, `std::vector` before C++20, or any type holding persistent dynamic allocation) | Compile error | Use `std::array`, or compute inside a function and export a fixed-size result |
| `if constexpr (std::is_constant_evaluated())` | Always true | Use plain `if` or `if consteval` |
| Using non-`constexpr` functions (for example, `std::sin` on some compilers) in constant expressions | Compile error or non-portable code | Write your own `constexpr` math, or check compiler support |
| Undefined behavior in a constant expression (overflow, out-of-bounds) | Compile error (which is a benefit) | Fix the logic, use unsigned arithmetic where wrap-around is intended |
| Header `constexpr` variables without `inline` (pre-C++17) | Duplicate copies per translation unit, ODR surprises with address identity | Use `inline constexpr` in C++17 and later |
| Very large `constexpr` loops | Compiler step-limit errors or slow builds | Reduce size, raise limits, or generate the table offline |
| Relying on exact floating-point equality in `static_assert` | Fragile across compilers and targets | Compare within a tolerance |
| Confusing `const` with `constexpr` | `const int n = f();` may be initialized at runtime | Use `constexpr` when compile-time initialization is required |
| `constinit` mistaken for `constexpr` | Variable stays mutable and thread-unsafe | Use `constexpr` for immutable constants |
| Forgetting that `static_assert(false)` in a template branch fires unconditionally in older standards | Unexpected compile failure | Use a dependent condition such as `!sizeof(T*)` (C++23 relaxed this, with varying compiler adoption) |

### Testing and Tooling

| Technique | Use |
| --- | --- |
| `static_assert` on `constexpr` results | Compile-time unit tests that run on every build |
| Runtime unit tests calling the same function | Catch differences between compile-time and runtime evaluation |
| `-fconstexpr-steps`, `-fconstexpr-depth`, `-fconstexpr-ops-limit` | Adjust evaluation limits (compiler-specific flag names) |
| `-ftime-trace` (Clang), `-ftime-report` (GCC) | Find compile-time hotspots |
| `clang-tidy` (`readability-*`, `modernize-*`) | Suggest `constexpr` where applicable |
| Objdump, `nm`, or map files | Confirm tables land in `.rodata` and check their size |
| Compiler Explorer | Inspect whether a call folded to a constant |

**Example: verifying folding**

```cpp
constexpr int cube(int x) { return x * x * x; }
int useFolded()  { return cube(4); }                   // typically folds to 64 with optimization on
int useRuntime(int v) { return cube(v); }              // runtime call or inlined multiplication
```

Optimizers may fold non-`constexpr` code as well, but only `constexpr`/`consteval` contexts *guarantee* compile-time evaluation.

### Best Practices Checklist

1. Mark functions `constexpr` by default when they are pure and can be, and use `consteval` when a runtime call would be a bug.
2. Force compile-time evaluation by assigning results to `constexpr` variables, not by trusting the optimizer.
3. Use `static_assert` to validate physical limits, table contents, type layouts, and protocol constants at build time.
4. Prefer `inline constexpr` for shared constants in headers.
5. Use `std::array` for persistent compile-time data, and `constexpr` vectors only as transient scratch space.
6. Write portable `constexpr` math instead of assuming `<cmath>` functions are usable in constant expressions.
7. Use `if constexpr` in place of SFINAE and tag dispatch for type-dependent branching.
8. Use `constinit` to avoid static-initialization-order problems for mutable globals.
9. Treat `constexpr` simulations and checksum self-tests as compile-time unit tests, and compare floating-point results with tolerances.
10. Keep compile-time work bounded, and profile build times and binary size on the real target.
11. Reuse the same `constexpr` function at runtime for debugging.
12. Document the assumptions behind any table (range, resolution, error bound) next to its generator.

### Conclusion

The `constexpr` family turns C++ into a compile-time computation language that uses the same syntax as runtime code. For robotics and automation this yields precomputed lookup tables, validated protocol layouts and configuration, unit-safe constants, table-driven state machines, and build-time unit tests, all with zero runtime cost and with errors caught before the code reaches hardware. The main constraints are compiler evaluation limits, build time, binary size, and floating-point consistency between host and target, so compile-time computation works best when applied to bounded, well-specified data and verified with both `static_assert` and runtime tests.

**Related Topics**

- Template metaprogramming and type traits
- Concepts and constrained generic programming
- Class-type non-type template parameters and compile-time strings
- Compile-time reflection and code generation (C++26 preview)
- `std::array`, `std::span`, and `std::mdspan` in constant expressions
- Fixed-point arithmetic and `constexpr` numeric libraries
- Compile-time unit and dimensional analysis libraries
- Static initialization order and `constinit`
- Table-driven design for state machines and protocol parsers
- Build-time profiling with `-ftime-trace`
- Embedded flash and `.rodata` placement for lookup tables
- Property-based and compile-time testing strategies