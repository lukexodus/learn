## Templates, Concepts, and Generic Programming


### Overview

Robotics code repeatedly needs the same algorithm over different types: a filter over `float` or `double`, a transform over 2D or 3D poses, a message queue over many message types, a controller over many plant models. **Templates** let C++ generate type-specific code at compile time with no runtime dispatch. **Generic programming** is the design discipline of writing algorithms against abstract requirements rather than concrete types. **Concepts** (C++20) make those requirements explicit, named, and checkable by the compiler.

**Key Points**

- Templates are instantiated per unique set of template arguments. This gives zero-overhead abstraction but can increase binary size and compile time.
- Template argument deduction works for function templates (and, since C++17, for class templates via CTAD).
- Before C++20, constraints were expressed indirectly through SFINAE (`std::enable_if`) or `static_assert`. Concepts replace most of that with readable syntax and better diagnostics.
- `if constexpr` (C++17) discards untaken branches during instantiation, replacing many tag-dispatch and specialization patterns.
- Variadic templates and fold expressions handle arbitrary argument counts type-safely.
- Templates are typically defined in headers, because the compiler needs the definition at the point of instantiation.
- Behavior described here follows the ISO C++ standard. Diagnostics text, compile times, and code size vary by compiler and version.

### Template Fundamentals

#### Function Templates

```cpp
#include <iostream>

template <typename T>
T clamp(T value, T lo, T hi) {
    return value < lo ? lo : (value > hi ? hi : value);
}

int main() {
    std::cout << clamp(5, 0, 3) << '\n';         // T = int
    std::cout << clamp(1.7, 0.0, 1.0) << '\n';   // T = double
    std::cout << clamp<float>(2, 0, 1) << '\n';  // explicit argument, ints converted to float
}
```

**Output**



```
3
1
1
```

`clamp(2, 0.0, 1.0)` fails to compile because deduction yields conflicting types (`int` and `double`) for `T`. Either pass explicit arguments or use separate template parameters. The standard library provides `std::clamp` (C++17).

#### Class Templates

```cpp
#include <array>
#include <cstddef>

template <typename T, std::size_t N>
class Vec {
    std::array<T, N> data_{};
public:
    constexpr Vec() = default;
    constexpr T& operator[](std::size_t i) { return data_[i]; }
    constexpr const T& operator[](std::size_t i) const { return data_[i]; }

    constexpr Vec& operator+=(const Vec& o) {
        for (std::size_t i = 0; i < N; ++i) data_[i] += o.data_[i];
        return *this;
    }
    static constexpr std::size_t size() { return N; }
};

using Vec3d = Vec<double, 3>;
using Vec6f = Vec<float, 6>;
```

Because `N` is a compile-time constant, size mismatches (adding a `Vec<double, 3>` to a `Vec<double, 6>`) are compile errors rather than runtime bugs.

#### Template Parameter Kinds

| Kind | Example | Robotics use |
| --- | --- | --- |
| Type parameter | `template <typename T>` | Scalar type (`float`/`double`) |
| Non-type parameter | `template <std::size_t N>` | Matrix dimensions, buffer capacity |
| `auto` non-type (C++17) | `template <auto V>` | Compile-time constants of any structural type |
| Template template parameter | `template <template <typename> class C>` | Pluggable container or allocator policy |
| Parameter pack | `template <typename... Ts>` | Message type lists, variadic callbacks |
| Class-type NTTP (C++20) | `template <FixedString S>` | Compile-time topic names |

#### Default Arguments and Aliases

```cpp
template <typename T = double>
struct Pose2D { T x{}, y{}, theta{}; };

Pose2D<> p;           // Pose2D<double>
Pose2D<float> q;

template <typename T>
using Trajectory = std::vector<Pose2D<T>>;   // alias template
```

Alias templates (C++11) cannot be specialized, but they compose cleanly with other templates.

#### Instantiation Model

```mermaid
flowchart LR
    A[Template definition in header] --> B[Use with concrete arguments]
    B --> C[Deduce or substitute template arguments]
    C --> D{Substitution valid?}
    D -->|Yes| E[Instantiate: generate concrete code]
    D -->|No, overload resolution| F[Discard candidate SFINAE]
    D -->|No, no other candidate| G[Compile error]
    E --> H[Compile and link, identical instantiations merged]
```

- **Implicit instantiation** occurs on first use.
- **Explicit instantiation** (`template class Vec<double, 3>;`) forces generation in one translation unit, and `extern template` suppresses it elsewhere, which reduces compile time and bloat.
- **Two-phase lookup:** non-dependent names are resolved at definition time, and dependent names are resolved at instantiation time. Use `typename` to disambiguate dependent type names and `template` to disambiguate dependent member templates (`obj.template get<0>()`).

### Specialization

#### Full and Partial Specialization

```cpp
#include <cstddef>
#include <string_view>

template <typename T>
struct SensorTraits {                       // primary template
    static constexpr std::string_view name = "unknown";
    static constexpr std::size_t channels = 1;
};

template <>
struct SensorTraits<float> {                // full specialization
    static constexpr std::string_view name = "float-sensor";
    static constexpr std::size_t channels = 1;
};

template <typename T>
struct SensorTraits<T*> {                   // partial specialization (class templates only)
    static constexpr std::string_view name = "pointer";
    static constexpr std::size_t channels = 0;
};
```

Function templates cannot be partially specialized. Use overloading, `if constexpr`, constrained overloads, or delegate to a class template with partial specializations.

#### Specialization vs Overloading

Prefer overloading over function template specialization. Specializations do not participate in overload resolution (only the primary templates do), so adding an overload later can silently bypass a specialization.

### Variadic Templates and Fold Expressions

```cpp
#include <iostream>
#include <utility>

// C++11 style recursion
template <typename T>
void logAll(const T& x) { std::cout << x << '\n'; }

template <typename T, typename... Rest>
void logAll(const T& first, const Rest&... rest) {
    std::cout << first << ", ";
    logAll(rest...);
}

// C++17 fold expressions
template <typename... Ts>
auto sum(Ts... xs) { return (xs + ...); }                // unary right fold

template <typename... Ts>
void printAll(const Ts&... xs) { ((std::cout << xs << ' '), ...); std::cout << '\n'; }

template <typename F, typename... Args>
bool allOf(F pred, const Args&... args) { return (pred(args) && ...); }

int main() {
    logAll("x", 1, 2.5);
    std::cout << sum(1, 2, 3) << '\n';
    printAll("pose", 1.0, 2.0);
    std::cout << allOf([](int v) { return v > 0; }, 1, 2, 3) << '\n';
}
```

**Output**



```
x, 1, 2.5
6
pose 1 2 
1
```

Related tools: `sizeof...(Ts)` returns the pack size, and `std::index_sequence` (C++14) expands tuples and arrays by index.

```cpp
#include <tuple>
#include <utility>

template <typename Tuple, typename F, std::size_t... I>
void forEachImpl(Tuple&& t, F&& f, std::index_sequence<I...>) {
    (f(std::get<I>(std::forward<Tuple>(t))), ...);
}

template <typename Tuple, typename F>
void forEach(Tuple&& t, F&& f) {
    constexpr auto n = std::tuple_size_v<std::remove_reference_t<Tuple>>;
    forEachImpl(std::forward<Tuple>(t), std::forward<F>(f), std::make_index_sequence<n>{});
}
```

`std::apply` (C++17) already invokes a callable with a tuple's elements as arguments.

### Deduction

#### Function Template Argument Deduction

- `template <typename T> void f(T x)` deduces by value (drops top-level `const`/references).
- `template <typename T> void f(const T& x)` deduces `T` without the qualifier.
- `template <typename T> void f(T&& x)` is a **forwarding reference**: it deduces `T = U&` for lvalues and `T = U` for rvalues, and reference collapsing yields the correct parameter type.
- Braced-init-lists cannot be deduced as `T` (unless the parameter is `std::initializer_list<T>`).

```cpp
#include <utility>

template <typename F, typename... Args>
decltype(auto) invoke(F&& f, Args&&... args) {
    return std::forward<F>(f)(std::forward<Args>(args)...);   // perfect forwarding
}
```

`std::invoke` (C++17) is the standard equivalent and also handles member pointers.

#### Class Template Argument Deduction (CTAD, C++17)

```cpp
#include <vector>
#include <utility>

std::pair p{1, 2.0};              // pair<int, double>
std::vector v{1, 2, 3};           // vector<int>

template <typename T>
struct Stamped {
    double t;
    T value;
};
template <typename T> Stamped(double, T) -> Stamped<T>;   // deduction guide (needed pre-C++20 for aggregates)

Stamped s{0.5, 3.14};             // Stamped<double>
```

C++20 adds implicit CTAD for aggregates, though compiler support varied initially [Unverified for specific versions].

#### `auto`, `decltype`, and `decltype(auto)`

- `auto` follows template-deduction rules (strips references and top-level `const`).
- `decltype(expr)` yields the exact declared type of an expression.
- `decltype(auto)` (C++14) deduces the return type while preserving references, which is useful for forwarding wrappers.
- Abbreviated function templates (C++20): `void f(auto x)` is a template with an invented type parameter.

### Compile-Time Programming

#### `constexpr`, `consteval`, and `if constexpr`

```cpp
#include <array>
#include <cmath>
#include <cstddef>
#include <type_traits>

template <std::size_t N>
constexpr std::array<double, N> makeRamp(double step) {
    std::array<double, N> a{};
    for (std::size_t i = 0; i < N; ++i) a[i] = step * static_cast<double>(i);
    return a;
}

constexpr auto kRamp = makeRamp<8>(0.5);           // evaluated at compile time

template <typename T>
auto toWire(const T& v) {
    if constexpr (std::is_arithmetic_v<T>) {
        return static_cast<double>(v);              // this branch only compiled for arithmetic T
    } else if constexpr (requires { v.serialize(); }) {
        return v.serialize();                       // C++20 requires-expression in if constexpr
    } else {
        static_assert(!sizeof(T*), "unsupported type");   // dependent false
    }
}
```

The `static_assert(!sizeof(T*), ...)` idiom makes the condition depend on `T`, so it fires only when that branch is instantiated. C++23 relaxed rules on unused `static_assert(false)` in templates, though compiler adoption varies [Unverified for specific versions].

`consteval` (C++20) forces compile-time evaluation, and `constinit` guarantees constant initialization of static variables.

#### Type Traits

`<type_traits>` (C++11) provides compile-time queries and transformations.

| Trait | Purpose |
| --- | --- |
| `std::is_integral_v<T>`, `is_floating_point_v<T>` | Category checks |
| `std::is_same_v<A, B>` | Type identity |
| `std::is_trivially_copyable_v<T>` | Safe for `memcpy` (e.g., wire buffers) |
| `std::is_nothrow_move_constructible_v<T>` | Move-safety checks |
| `std::remove_cv_t`, `remove_reference_t`, `decay_t` | Type transformations |
| `std::conditional_t<B, X, Y>` | Compile-time type selection |
| `std::enable_if_t<B, T>` | SFINAE gating (legacy style) |
| `std::void_t<...>` | Detection idiom |
| `std::invoke_result_t<F, Args...>` | Result type of a call |

Custom traits and the detection idiom (pre-concepts):

```cpp
#include <type_traits>
#include <utility>

template <typename T, typename = void>
struct HasUpdate : std::false_type {};

template <typename T>
struct HasUpdate<T, std::void_t<decltype(std::declval<T&>().update(0.0))>> : std::true_type {};

template <typename T>
inline constexpr bool HasUpdate_v = HasUpdate<T>::value;
```

Wire-format checks with `static_assert`:

```cpp
#include <cstdint>
#include <type_traits>

struct MotorCommand {
    std::uint16_t id;
    float velocity;
};
static_assert(std::is_trivially_copyable_v<MotorCommand>);
static_assert(sizeof(MotorCommand) == 8, "unexpected padding: check ABI and alignment");
```

Struct layout and padding depend on the platform ABI, so a size assertion is a portability guard, not a guarantee.

### SFINAE

**Substitution Failure Is Not An Error**: when substituting deduced arguments into a function template's signature produces an invalid type or expression, that candidate is silently removed from the overload set instead of causing a hard error. Errors inside the function body are hard errors and are not SFINAE-friendly.

```cpp
#include <type_traits>

// Legacy constraint style
template <typename T, std::enable_if_t<std::is_floating_point_v<T>, int> = 0>
T lerp(T a, T b, T t) { return a + (b - a) * t; }

template <typename T, std::enable_if_t<std::is_integral_v<T>, int> = 0>
double lerp(T a, T b, double t) { return a + (b - a) * t; }
```

This works but produces long, opaque diagnostics and mixes constraints into the signature. Concepts supersede it in C++20 code.

### Concepts (C++20)

#### Defining and Using Concepts

A concept is a named compile-time predicate on template arguments.

```cpp
#include <concepts>
#include <cstddef>

// Simple concept built from a trait or standard concept
template <typename T>
concept Scalar = std::floating_point<T> || std::integral<T>;

// Concept with a requires-expression: syntax and return-type requirements
template <typename T>
concept Sensor = requires(T s, const T cs) {
    { s.read() } -> std::convertible_to<double>;
    { cs.id() } -> std::same_as<std::size_t>;
    typename T::Config;                          // nested type requirement
};

// Compound concept
template <typename T>
concept ControllableSensor = Sensor<T> && requires(T s, typename T::Config c) {
    s.configure(c);
};
```

Four ways to apply a concept:

```cpp
template <Sensor S>                       // 1. constrained template parameter
double sample(S& s) { return s.read(); }

template <typename S>
    requires Sensor<S>                    // 2. requires-clause
double sample2(S& s) { return s.read(); }

template <typename S>
double sample3(S& s) requires Sensor<S> { // 3. trailing requires-clause
    return s.read();
}

double sample4(Sensor auto& s) {          // 4. abbreviated function template
    return s.read();
}
```

#### Requirement Kinds Inside `requires`

| Requirement | Syntax | Checks |
| --- | --- | --- |
| Simple | `a + b;` | Expression is valid |
| Type | `typename T::value_type;` | Named type exists |
| Compound | `{ expr } noexcept -> Concept;` | Validity, optional `noexcept`, result type constraint |
| Nested | `requires Cond<T>;` | Additional boolean condition |

Note the difference between `requires` clauses and `requires` expressions: the clause introduces a constraint, and the expression is a boolean prvalue that tests validity.

#### Standard Library Concepts (`<concepts>`, `<iterator>`, `<ranges>`)

| Category | Examples |
| --- | --- |
| Core language | `same_as`, `derived_from`, `convertible_to`, `integral`, `floating_point` |
| Comparison | `equality_comparable`, `totally_ordered` |
| Object | `movable`, `copyable`, `semiregular`, `regular` |
| Callable | `invocable`, `predicate`, `regular_invocable` |
| Iterator/range | `input_iterator`, `random_access_iterator`, `ranges::range`, `ranges::contiguous_range` |

#### Subsumption and Overloading

When two constrained overloads are both viable, the compiler picks the **more constrained** one, provided one constraint *subsumes* the other. Subsumption works on the atomic constraints of concepts, so building refined concepts by conjunction (`&&`) of named concepts enables it.

```cpp
#include <concepts>
#include <iostream>

template <typename T>
concept Number = std::integral<T> || std::floating_point<T>;

template <typename T>
concept Integer = Number<T> && std::integral<T>;

void describe(Number auto) { std::cout << "number\n"; }
void describe(Integer auto) { std::cout << "integer\n"; }   // more constrained wins

int main() {
    describe(3);      // integer
    describe(3.0);    // number
}
```

**Output**



```
integer
number
```

Subsumption compares the normalized atomic constraints by their source-level identity. Writing the same boolean expression twice in separate places does not create a subsumption relationship, so reuse named concepts.

#### Concepts vs SFINAE

| Aspect | SFINAE (`enable_if`) | Concepts |
| --- | --- | --- |
| Readability | Poor | Reads as documentation |
| Error messages | Deep instantiation traces | Points at the unsatisfied constraint |
| Overload ranking | Manual disambiguation | Subsumption-based ordering |
| Constrain non-template members | Awkward | `requires` on member functions |
| Availability | C++11 and later | C++20 and later (compiler support widely available, with some library concepts arriving later) |

#### Constraining Member Functions and Classes

```cpp
template <typename T>
class Filter {
    T state_{};
public:
    void update(T x) { state_ = x; }

    // Only exists when T supports subtraction and comparison
    bool changed(T x) const requires std::equality_comparable<T> {
        return !(state_ == x);
    }
};

template <std::floating_point T>
class KalmanScalar { /* only floating-point instantiations allowed */ };
```

### Generic Programming Design

#### Concept-Based Interfaces for Robotics

Instead of a virtual `ISensor` hierarchy, a compile-time interface removes virtual dispatch and enables inlining:

```cpp
#include <concepts>
#include <utility>
#include <vector>

template <typename T>
concept Estimator = requires(T e, typename T::Measurement z, double dt) {
    typename T::State;
    typename T::Measurement;
    { e.predict(dt) } -> std::same_as<void>;
    { e.correct(z) } -> std::same_as<void>;
    { std::as_const(e).state() } -> std::convertible_to<typename T::State>;
};

template <Estimator E>
class EstimationLoop {
    E est_;
public:
    explicit EstimationLoop(E e) : est_(std::move(e)) {}

    template <std::ranges::input_range R>
        requires std::convertible_to<std::ranges::range_value_t<R>, typename E::Measurement>
    typename E::State run(const R& measurements, double dt) {
        for (const auto& z : measurements) {
            est_.predict(dt);
            est_.correct(z);
        }
        return est_.state();
    }
};
```

Any type meeting `Estimator` (an EKF, a UKF, a complementary filter) plugs in with no inheritance.

#### Static vs Dynamic Polymorphism

| Aspect | Templates and concepts | Virtual functions |
| --- | --- | --- |
| Binding | Compile time | Run time |
| Heterogeneous runtime collections | Not directly | Natural (`vector<unique_ptr<Base>>`) |
| Inlining | Typically excellent | Limited (unless devirtualized) |
| Code size | Grows per instantiation | Compact |
| Plugin loading at runtime | Not possible | Supported |
| ABI stability across libraries | Fragile (header-defined code) | More stable with care |

Use templates when types are known at compile time and performance or inlining matters (control loops, math kernels). Use virtual dispatch or type erasure when the set of types is open at runtime (plugins, configuration-driven pipelines).

```mermaid
flowchart TD
    A[Need polymorphic behavior] --> B{Types known at compile time?}
    B -->|Yes| C{Hot path or needs inlining?}
    C -->|Yes| D[Templates with concepts]
    C -->|No| E[Either: prefer simplest]
    B -->|No: runtime or plugin| F{Value semantics wanted?}
    F -->|Yes| G[Type erasure]
    F -->|No| H[Virtual interface]
```

#### Policy-Based Design

Policies inject behavior through template parameters:

```cpp
#include <concepts>

template <typename P>
concept ClampPolicy = requires(P p, double v) {
    { p(v) } -> std::convertible_to<double>;
};

struct SaturatePolicy {
    double lo, hi;
    double operator()(double v) const { return v < lo ? lo : (v > hi ? hi : v); }
};

struct PassThroughPolicy {
    double operator()(double v) const { return v; }
};

template <ClampPolicy Limit = PassThroughPolicy>
class PidController {
    double kp_, ki_, kd_, integral_ = 0, prev_ = 0;
    Limit limit_;
public:
    PidController(double kp, double ki, double kd, Limit l = {})
        : kp_(kp), ki_(ki), kd_(kd), limit_(l) {}

    double step(double error, double dt) {
        integral_ += error * dt;
        double d = (error - prev_) / dt;
        prev_ = error;
        return limit_(kp_ * error + ki_ * integral_ + kd_ * d);
    }
};

PidController pid{1.0, 0.1, 0.01, SaturatePolicy{-10.0, 10.0}};   // CTAD deduces Limit
```

Note that this PID sketch has no anti-windup and no guard for `dt == 0`. Production controllers need both.

#### CRTP and Deducing `this`

The Curiously Recurring Template Pattern gives static polymorphism through inheritance:

```cpp
template <typename Derived>
class Driver {
public:
    void run() {
        static_cast<Derived*>(this)->init();
        static_cast<Derived*>(this)->loop();
    }
};

class CanDriver : public Driver<CanDriver> {
public:
    void init() { /* open socket */ }
    void loop() { /* poll frames */ }
};
```

C++23 **deducing `this`** (explicit object parameter) can replace many CRTP uses:

```cpp
struct Base {
    void run(this auto&& self) {     // self deduces the most derived type
        self.init();
        self.loop();
    }
};
struct Spi : Base {
    void init() {}
    void loop() {}
};
```

Compiler support for deducing `this` is newer than most C++20 features [Unverified for specific versions].

#### Type Erasure

When you want a uniform runtime type but do not want to force inheritance on users, wrap a concrete type behind a virtual interface internally:

```cpp
#include <memory>
#include <utility>

class AnyActuator {
    struct Concept {
        virtual ~Concept() = default;
        virtual void command(double) = 0;
        virtual std::unique_ptr<Concept> clone() const = 0;
    };
    template <typename T>
    struct Model final : Concept {
        T obj;
        explicit Model(T o) : obj(std::move(o)) {}
        void command(double v) override { obj.command(v); }
        std::unique_ptr<Concept> clone() const override { return std::make_unique<Model>(*this); }
    };
    std::unique_ptr<Concept> impl_;
public:
    template <typename T>
        requires (!std::same_as<std::remove_cvref_t<T>, AnyActuator>)
    AnyActuator(T t) : impl_(std::make_unique<Model<T>>(std::move(t))) {}

    AnyActuator(const AnyActuator& o) : impl_(o.impl_->clone()) {}
    AnyActuator(AnyActuator&&) noexcept = default;
    AnyActuator& operator=(AnyActuator o) noexcept { impl_ = std::move(o.impl_); return *this; }

    void command(double v) { impl_->command(v); }
};
```

The `requires` clause prevents the converting constructor from hijacking copy construction. The standard library uses this technique for `std::function`, `std::any`, and `std::move_only_function` (C++23).

### Ranges and Generic Algorithms

C++20 ranges express algorithms over constrained range concepts:

```cpp
#include <algorithm>
#include <concepts>
#include <ranges>
#include <vector>

template <std::ranges::input_range R, typename Pred>
    requires std::predicate<Pred, std::ranges::range_reference_t<R>>
auto countIf(R&& r, Pred p) {
    std::ranges::range_difference_t<R> n = 0;
    for (auto&& x : r) if (p(x)) ++n;
    return n;
}

int main() {
    std::vector<double> scan{0.1, 4.0, 12.0, 0.0};
    auto valid = scan | std::views::filter([](double r) { return r > 0.05 && r < 10.0; });
    auto n = std::ranges::distance(valid);                       // 2
    std::ranges::sort(scan);
    auto near = countIf(scan, [](double r) { return r < 1.0; }); // 2
    (void)n; (void)near;
}
```

Ranges algorithms accept projections (`std::ranges::sort(poses, {}, &Pose::stamp)`) and reject ill-formed calls through concept constraints.

### Numeric and Robotics Examples

#### A Generic Fixed-Size Matrix Multiply

```cpp
#include <array>
#include <concepts>
#include <cstddef>

template <typename T> concept Arithmetic = std::is_arithmetic_v<T>;

template <Arithmetic T, std::size_t R, std::size_t C>
struct Mat {
    std::array<T, R * C> a{};
    constexpr T& operator()(std::size_t r, std::size_t c) { return a[r * C + c]; }
    constexpr const T& operator()(std::size_t r, std::size_t c) const { return a[r * C + c]; }
};

template <Arithmetic T, std::size_t R, std::size_t K, std::size_t C>
constexpr Mat<T, R, C> operator*(const Mat<T, R, K>& x, const Mat<T, K, C>& y) {
    Mat<T, R, C> out{};
    for (std::size_t i = 0; i < R; ++i)
        for (std::size_t j = 0; j < C; ++j) {
            T s{};
            for (std::size_t k = 0; k < K; ++k) s += x(i, k) * y(k, j);
            out(i, j) = s;
        }
    return out;
}
```

The inner dimension `K` appears in both parameters, so a mismatch is rejected at compile time. The matrix product being computed is:

$$C_{ij} = \sum_{k=1}^{K} A_{ik} B_{kj}$$

This naive version is for illustration. Production code typically uses Eigen or a BLAS backend, which apply expression templates, vectorization, and blocking.

#### Units as Types

Distinct types prevent unit mix-ups such as adding radians to degrees:

```cpp
template <typename Tag, typename T = double>
struct Quantity {
    T value{};
    constexpr explicit Quantity(T v) : value(v) {}
    friend constexpr Quantity operator+(Quantity a, Quantity b) { return Quantity{a.value + b.value}; }
};

struct RadiansTag {};
struct DegreesTag {};
using Radians = Quantity<RadiansTag>;
using Degrees = Quantity<DegreesTag>;

constexpr Radians toRadians(Degrees d) { return Radians{d.value * 3.14159265358979323846 / 180.0}; }
// Radians{1.0} + Degrees{90.0}   // compile error: no matching operator+
```

Mature libraries exist for this (for example, mp-units, and Boost.Units) and handle dimensional analysis in full [Unverified: check current library maintenance status].

#### Message Type Registry with Parameter Packs

```cpp
#include <tuple>
#include <variant>

template <typename... Msgs>
struct MessageSet {
    using Variant = std::variant<Msgs...>;
    static constexpr std::size_t count = sizeof...(Msgs);

    template <typename Handler>
    static void dispatch(const Variant& v, Handler&& h) {
        std::visit(std::forward<Handler>(h), v);
    }
};

struct Odometry { double x, y; };
struct Imu { double ax, ay, az; };
using RobotMessages = MessageSet<Odometry, Imu>;
```

### Compile-Time Cost and Diagnostics

#### Managing Bloat and Build Time

- **Explicit instantiation** of common instantiations in one `.cpp` plus `extern template` declarations in the header.
- **Move non-dependent code out** of templates into non-template helpers, so it is compiled once.
- **Limit template recursion depth.** Prefer fold expressions and `if constexpr` over recursive instantiation.
- **Precompiled headers** or C++20 modules can reduce repeated parsing (module tooling maturity varies by toolchain).
- **Beware of code bloat** in constrained embedded targets. Identical function bodies may be merged by linker options such as identical code folding (toolchain-specific).
- **Measure.** Tools such as `-ftime-trace` (Clang) and `-ftime-report` (GCC) show where time is spent.

#### Reading Template Errors

- With concepts, the message usually names the unsatisfied constraint. Read from the bottom of the error output upward to find the actual cause.
- Use `static_assert(Concept<T>)` at the point of use to get an early, focused diagnostic.
- `static_assert(sizeof(T) == 0)` and unused-variable tricks are legacy debugging aids. Prefer `concept` checks and named traits.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Template code only in `.cpp` file | Linker errors (no instantiation) | Define in header, or explicitly instantiate |
| Missing `typename` on dependent type | Parse error | Add `typename` (C++20 relaxes it in more contexts) |
| Specializing function templates | Surprising overload behavior | Overload or use class-template delegation |
| Forwarding reference confused with rvalue reference | Unexpected binding | Remember `T&&` with deduced `T` is a forwarding reference |
| Converting constructor template hijacks copy | Infinite recursion or wrong overload | Constrain with `requires` |
| Over-constraining with concepts | Rejects valid types | Constrain on the operations actually used |
| Concept checks only syntax | Semantically wrong types satisfy the concept | Document semantic requirements, and test with representative types |
| ODR violations from differing definitions across TUs | Undefined behavior | Keep template definitions identical, and beware of macros changing them |
| Unbounded template instantiation | Long builds, compiler limits | Reduce recursion, use `constexpr` loops |
| Header-only templates across shared library boundaries | ABI fragility | Keep template types out of public ABI, or pin toolchain versions |
| `auto` deduction dropping references | Unexpected copies | Use `auto&`, `const auto&`, or `decltype(auto)` |
| Dependent-name lookup surprises with base classes | Name not found | Use `this->name` or `Base<T>::name` |

### Best Practices Checklist

1. Prefer concepts over `enable_if`, and name concepts for the semantic role they represent.
2. Constrain on the minimal set of operations the algorithm actually uses.
3. Build refined concepts by conjunction of existing concepts so overload subsumption works.
4. Use `if constexpr` for type-dependent branches inside a single function.
5. Overload functions rather than specializing them.
6. Use `static_assert` with traits to enforce layout and type assumptions at compile time (wire formats, trivially copyable requirements).
7. Prefer value semantics, `constexpr` where possible, and `noexcept` where accurate.
8. Choose templates for hot paths with known types, and type erasure or virtual interfaces for runtime-open sets.
9. Use explicit instantiation and header hygiene to control compile time and bloat.
10. Constrain converting constructor templates so they cannot capture copies and moves.
11. Test constrained templates with types that should be accepted and types that should be rejected (`static_assert(!Concept<Bad>)`).
12. Profile build times and binary size on the actual embedded or cross-compiled target.

### Conclusion

Templates supply the compile-time machinery for writing one algorithm that works across many types with no runtime penalty, which is central to numeric, control, and messaging code in robotics. Concepts turn the informal requirements of generic code into explicit, checkable interfaces with clear diagnostics and overload ordering, replacing most SFINAE tricks. Combined with `if constexpr`, fold expressions, type traits, and ranges, they enable expressive, type-safe, high-performance abstractions. The trade-offs are compile time, code size, and ABI fragility, so the choice between static polymorphism and runtime polymorphism should follow whether types are known at build time and whether the code sits on a hot path.

**Related Topics**

- Perfect forwarding and forwarding references
- Type traits and the detection idiom
- Expression templates and Eigen internals
- Compile-time reflection and metaprogramming (C++26 preview)
- Type erasure and `std::function`/`std::move_only_function`
- C++20 modules and template export
- Ranges views and custom range adaptors
- Units and dimensional analysis libraries
- Policy-based design and CRTP versus deducing `this`
- Explicit instantiation strategies and build-time profiling
- Fixed-capacity and allocator-aware generic containers for real-time systems
- Static analysis and `clang-tidy` checks for template code