## Defensive Programming and Assertions


### Definition and Scope

**Defensive programming** is the practice of writing code that anticipates misuse, invalid input, unexpected state, and partial failure, and that responds to those conditions in a controlled, predictable way. Instead of assuming that callers, sensors, networks, and configuration files behave correctly, defensive code verifies what it depends on and defines what happens when a dependency is violated.

**Assertions** are executable statements of conditions that must be true at a given point in a program. They document assumptions and detect programmer errors (bugs) close to their source, so that a violated assumption fails loudly instead of corrupting state silently.

In robotics and automation, defensive techniques carry extra weight because:

- **Physical consequences:** a wrong velocity, torque, or tool command can damage equipment or endanger people, not just return a wrong value.
- **Noisy, unreliable inputs:** sensors drop out, produce NaN or spikes, and report stale data.
- **Timing sensitivity:** late or out-of-order messages can be as harmful as wrong ones.
- **Unattended operation:** cells and mobile robots may run for long periods with no operator watching.
- **Hard-to-reproduce faults:** defects depend on physical state and timing, so early detection at the point of violation saves significant diagnosis effort.
- **Layered trust:** software receives data from drivers, planners, operators, fleet managers, and other robots, each with different reliability.

### Core Principles

| Principle | Meaning | Robotics Example |
| --- | --- | --- |
| **Fail fast** | Detect an invalid condition as early as possible and stop or signal, rather than propagating bad state | Reject a NaN pose at the driver boundary instead of letting it reach the planner |
| **Fail safe** | When failure occurs, move to a state that minimizes harm | Command zero velocity and engage brakes on sensor timeout |
| **Least trust at boundaries** | Validate everything crossing a trust boundary; trust internal invariants more | Validate operator commands and network messages; assert internal invariants |
| **Make illegal states unrepresentable** | Use types and structure so invalid values cannot be constructed | A `Speed` type that cannot hold a negative or non-finite value |
| **Explicit contracts** | State preconditions, postconditions, and invariants | Document that a trajectory must be time-monotonic |
| **Graceful degradation** | Continue with reduced capability when a non-critical dependency fails | Fall back from vision-based to odometry-only localization with reduced speed |
| **Single point of validation** | Validate once at a well-defined place, then use validated types downstream | Parse raw configuration into a validated config object at startup |
| **No silent failure** | Never swallow errors without logging or signaling them | Report a failed gripper read instead of using the last value forever |

### Errors vs. Bugs: Choosing the Right Mechanism

The most important design decision in defensive programming is distinguishing two kinds of problems:

- **Expected runtime conditions (errors):** things that can legitimately happen in a correct program, such as a sensor disconnecting, a network timeout, an invalid operator input, or a missing file. These must be *handled* with error returns, exceptions, or fallbacks. They must never be handled with assertions.
- **Programmer mistakes (bugs):** violations of the code's own assumptions, such as passing a null pointer to a function documented as non-null, or an index that the algorithm guarantees is in range. These are *asserted*.

| Situation | Mechanism | Rationale |
| --- | --- | --- |
| Operator enters a velocity above the limit | Validate and reject or clamp | Expected input error |
| Lidar message has not arrived for 500 ms | Timeout handling, safe state | Expected environmental fault |
| Internal function receives an unsorted list its contract requires sorted | Assertion or contract check | Caller bug |
| Configuration file is missing a required key | Validate at startup, refuse to start | Deployment error |
| Switch statement reaches an enum value that should be impossible | Assertion or explicit unreachable handling | Logic bug |
| Array index computed by verified algorithm | Assertion | Internal invariant |
| Data from a network peer | Validation | Untrusted input |

A useful test: *"If this condition fails in a correct, fully deployed system, is it the fault of the environment or of the code?"* Environment faults get handling. Code faults get assertions.

### Assertions in Depth

#### Contracts: Preconditions, Postconditions, Invariants

Design by Contract, popularized by Bertrand Meyer, frames assertions as three kinds of statements:

- **Precondition:** what must be true when a function is called. The caller is responsible.
- **Postcondition:** what the function guarantees on return. The callee is responsible.
- **Invariant:** what must remain true for an object or loop across operations.

In formal notation, a function with precondition $P$, body $S$, and postcondition $Q$ is described by the Hoare triple

$$\{P\}\; S\; \{Q\}$$

meaning that if $P$ holds before executing $S$ and $S$ terminates, then $Q$ holds afterward. A **loop invariant** $I$ must hold before the loop, be preserved by each iteration, and together with the exit condition imply the postcondition.

#### What to Assert

- Preconditions of internal (non-public) functions
- Postconditions of non-trivial computations (for example, a normalized quaternion has unit norm within tolerance)
- Loop and class invariants
- Impossible branches (`default:` in an exhaustive switch)
- Assumptions about ordering, non-null ownership, and state-machine states
- Results of self-check computations in debug builds

#### What Not to Assert

- **External input or environmental conditions.** Assertions can be compiled out, so they cannot be the only defense against real-world faults.
- **Conditions with side effects.** An assertion expression must be free of side effects, otherwise behavior differs between builds.
- **Expensive checks in hot paths** unless they are enabled only in debug or test builds.
- **Anything that should be a recoverable error.**

**Anti-example (side effect inside assertion):**

```cpp
assert(queue.pop(item));   // WRONG: pop() is skipped when NDEBUG is defined
```

**Correct:**

```cpp
const bool ok = queue.pop(item);
assert(ok);
(void)ok;                  // avoid unused-variable warning when assertions are disabled
```

#### Assertion Behavior Across Languages

| Language | Facility | Compile-Time / Disabled Behavior |
| --- | --- | --- |
| **C / C++** | `assert(expr)` from `<cassert>` | Removed entirely when `NDEBUG` is defined |
| **C++11 and later** | `static_assert(expr, "msg")` | Evaluated at compile time; never removed |
| **C++ (contracts)** | Contract attributes proposed for the language standard | [Unverified] Availability and syntax depend on the standard revision and compiler support |
| **Python** | `assert expr, "msg"` | Removed when running with the `-O` flag |
| **Java** | `assert expr : "msg"` | Disabled by default; enabled with `-ea` |
| **Rust** | `assert!`, `debug_assert!` | `assert!` always active; `debug_assert!` removed in release builds |
| **Go** | No built-in assert | Convention is explicit checks and `panic` |

Because behavior when assertions are disabled varies by language and build configuration, verify how your build system sets these flags. Release builds for robots frequently define `NDEBUG` or use optimization flags that disable assertions.

#### Assertions in Production: Enabled or Disabled?

This is a genuine engineering trade-off with no universal answer.

| Approach | Advantages | Disadvantages |
| --- | --- | --- |
| **Disable in release** | No runtime cost; no unexpected aborts | Violated invariants go undetected; corrupted state may propagate to actuators |
| **Enable in release** | Bugs surface at their source; safer failure than silent corruption | Runtime cost; an abort at the wrong moment may itself be hazardous |
| **Hybrid: custom assertion macro** | Always logs and triggers a defined safe-state handler; expensive checks stay debug-only | Requires project infrastructure |

For robots, an abrupt `abort()` inside a control process may leave actuators in their last commanded state, depending on the drive or controller configuration. Many teams therefore replace the default assertion with a project-defined handler that (1) logs the failure with context, (2) requests a safe state, and (3) terminates or restarts the affected component. Whether the hardware actually enters a safe state on process death depends on the drive configuration, watchdogs, and safety hardware, and must be verified on the target system.

### Input Validation and Trust Boundaries

Validation is distinct from assertion: it handles conditions that are *expected* to occasionally fail.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img">
<title>Trust Boundaries and Validation Layers (svg_diagram)</title>
<rect width="760" height="360" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#222222">Trust Boundaries and Validation Layers (svg_diagram)</text>
<rect x="20" y="60" width="150" height="240" rx="8" fill="#fde9c9" stroke="#444444" />
<text x="95" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Untrusted sources</text>
<text x="95" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Sensors and drivers</text>
<text x="95" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Operator commands</text>
<text x="95" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Network messages</text>
<text x="95" y="210" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Config files</text>
<text x="95" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Fleet or cloud APIs</text>
<rect x="215" y="60" width="180" height="240" rx="8" fill="#dbe9fb" stroke="#444444" />
<text x="305" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Boundary validation</text>
<text x="305" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Range, type, size, format</text>
<text x="305" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">NaN and infinity checks</text>
<text x="305" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Timestamp and freshness</text>
<text x="305" y="210" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Reject, clamp, or degrade</text>
<text x="305" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Log with context</text>
<rect x="440" y="60" width="150" height="240" rx="8" fill="#d9f2d9" stroke="#444444" />
<text x="515" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Trusted core</text>
<text x="515" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Validated types</text>
<text x="515" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Assertions on</text>
<text x="515" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">internal invariants</text>
<text x="515" y="210" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Planning and control</text>
<rect x="635" y="60" width="105" height="240" rx="8" fill="#eeeeee" stroke="#444444" />
<text x="687" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Output guard</text>
<text x="687" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Limit check</text>
<text x="687" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Rate limit</text>
<text x="687" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Watchdog</text>
<text x="687" y="210" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">to actuators</text>
<line x1="170" y1="180" x2="213" y2="180" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="395" y1="180" x2="438" y2="180" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="590" y1="180" x2="633" y2="180" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="380" y="335" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">Validate at the boundary; assert inside; guard the output.</text>
</svg>

#### Validation Strategies

- **Allow-list over deny-list:** define what is valid rather than trying to enumerate what is invalid.
- **Check range, type, size, and format:** including array lengths and string lengths for messages from other processes.
- **Check freshness:** compare message timestamps to the current time and reject or flag stale data.
- **Check numeric health:** reject or handle NaN and infinity before arithmetic.
- **Check semantic validity:** for example, that a quaternion has approximately unit norm, or that a joint trajectory respects joint limits.
- **Decide the response deliberately:** *reject* (discard and report), *clamp* (limit to range), *substitute* (use a safe default), or *escalate* (enter a fault state). The choice depends on the hazard. Clamping an operator speed request is often acceptable. Clamping a corrupted position sensor reading usually is not.

### Defensive Techniques Catalog

#### Type-Level Defense

Encode constraints in types so the compiler enforces them.

```cpp
#include <cmath>
#include <optional>

// A speed in metres per second, guaranteed finite and within [0, max].
class Speed {
public:
  static std::optional<Speed> make(double mps, double max_mps) {
    if (!std::isfinite(mps) || !std::isfinite(max_mps) || max_mps < 0.0) return std::nullopt;
    if (mps < 0.0 || mps > max_mps) return std::nullopt;
    return Speed(mps);
  }
  double mps() const { return mps_; }

private:
  explicit Speed(double mps) : mps_(mps) {}
  double mps_;
};
```

Code that accepts a `Speed` does not need to re-validate it. Distinct types for different units (meters versus millimeters, radians versus degrees) also prevent unit-mixing errors.

Python equivalent using a validated dataclass:

```python
import math
from dataclasses import dataclass


@dataclass(frozen=True)
class Speed:
    mps: float

    def __post_init__(self) -> None:
        if not math.isfinite(self.mps) or self.mps < 0.0:
            raise ValueError(f"Speed must be finite and non-negative, got {self.mps!r}")
```

#### Explicit Error Signaling

Prefer signatures that make failure visible and force the caller to consider it.

| Mechanism | Language Examples | Notes |
| --- | --- | --- |
| Return an optional/result type | `std::optional`, `std::expected` (C++23), `Result<T,E>` (Rust) | Failure is part of the type; hard to ignore |
| Exceptions | Python, C++, Java | Convenient, but unsuitable in some real-time or safety-restricted code |
| Status codes | C APIs, ROS 2 service responses | Easy to ignore unless annotated (`[[nodiscard]]` in C++) |
| Assertion / abort | All | Reserved for bugs, not for expected failures |

```cpp
[[nodiscard]] bool read_joint_state(JointState& out);   // caller must check the result
```

#### Resource Safety

Tie resource lifetime to scope so cleanup occurs on every path, including error paths.

- **C++:** RAII (smart pointers, lock guards, scoped handles)
- **Python:** context managers (`with` statements)
- **Rust:** ownership and `Drop`

```python
from contextlib import contextmanager


@contextmanager
def enabled_motors(driver):
    driver.enable()
    try:
        yield driver
    finally:
        driver.disable()   # runs even if the body raises
```

#### Timeouts, Watchdogs, and Heartbeats

Absence of data is a fault condition that must be detected explicitly.

- **Message timeout:** if no valid command arrives within a deadline, stop or hold.
- **Watchdog timer:** a component must periodically signal liveness, otherwise a supervisor triggers a safe response.
- **Heartbeat:** periodic messages between processes let each detect the other's failure.
- **Hardware watchdog:** independent of software, it resets or disables outputs if the software stops servicing it.

A monitoring model for detecting a stale input at time $t$ is

$$\text{stale}(t) = \left(t - t_{last}\right) > T_{timeout}$$

where $t_{last}$ is the timestamp of the last valid message. Choose $T_{timeout}$ from the control loop rate and the acceptable reaction time, and verify it experimentally. [Inference] A common starting point is a small multiple of the expected message period, but the right value depends on the application's hazard analysis.

#### Retry with Bounded Backoff

Transient faults (a busy bus, a momentary disconnect) justify retries, but unbounded retries can mask permanent faults or flood a system.

$$T_n = \min\left(T_{max},\; T_0 \cdot 2^{n}\right)$$

where $T_n$ is the delay before retry $n$, $T_0$ is the base delay, and $T_{max}$ caps growth. Bound the *number* of retries, and escalate to a fault state when they are exhausted.

#### Other Techniques

- **Redundancy and cross-checks:** compare independent sensors and flag disagreement beyond a tolerance.
- **Plausibility checks:** reject readings that violate physics, such as a position change implying speeds beyond mechanical capability.
- **Rate limiting of outputs:** limit command slew (change per second) even if upstream code requests more.
- **State machine enforcement:** reject transitions that the state machine does not permit, and assert that state variables hold valid values.
- **Immutable data:** prefer `const` and frozen structures so state cannot be modified accidentally.
- **Redundant encoding for critical values:** checksums or CRCs for messages and stored calibration data.
- **Fuzzing:** feed malformed and random input into parsers and message handlers to reveal missing validation.

### Worked Example: Guarded Command Pipeline

**Example**

A ROS 2 node in Python receives velocity commands, validates them, enforces freshness, limits output rate, and enters a safe state on timeout. Assertions check internal invariants, while validation handles external input.

```python
#!/usr/bin/env python3
"""guarded_commander.py - defensive velocity command pipeline (illustrative sketch)."""
import math

import rclpy
from geometry_msgs.msg import Twist
from rclpy.node import Node
from rclpy.qos import QoSProfile


class GuardedCommander(Node):
    def __init__(self) -> None:
        super().__init__("guarded_commander")

        # Parameters with documented units in their names
        self.declare_parameter("max_linear_mps", 0.5)
        self.declare_parameter("max_accel_mps2", 1.0)
        self.declare_parameter("command_timeout_s", 0.25)
        self.declare_parameter("control_period_s", 0.02)

        self.max_v = float(self.get_parameter("max_linear_mps").value)
        self.max_a = float(self.get_parameter("max_accel_mps2").value)
        self.timeout = float(self.get_parameter("command_timeout_s").value)
        self.dt = float(self.get_parameter("control_period_s").value)

        # Validate configuration once, at startup: a deployment error, not a bug
        if not (0.0 < self.max_v < math.inf and 0.0 < self.max_a < math.inf
                and 0.0 < self.timeout < math.inf and 0.0 < self.dt < math.inf):
            raise ValueError("Invalid configuration: limits and periods must be finite and positive")

        self._target_v = 0.0          # latest validated target
        self._output_v = 0.0          # last published value
        self._last_cmd_time = None    # rclpy Time of last valid command

        qos = QoSProfile(depth=1)     # only the latest command matters
        self._pub = self.create_publisher(Twist, "cmd_vel", qos)
        self.create_subscription(Twist, "cmd_vel_raw", self._on_command, qos)
        self.create_timer(self.dt, self._on_tick)

    # ---- boundary validation (expected faults) ----
    def _on_command(self, msg: Twist) -> None:
        v = msg.linear.x
        if not math.isfinite(v):
            self.get_logger().warning("Rejected non-finite command", throttle_duration_sec=1.0)
            return                                  # reject; do not refresh the timeout
        self._target_v = max(-self.max_v, min(self.max_v, v))   # clamp operator intent
        self._last_cmd_time = self.get_clock().now()

    # ---- control tick ----
    def _on_tick(self) -> None:
        now = self.get_clock().now()

        # Timeout: absence of data is a fault, so decay toward a safe state
        if self._last_cmd_time is None:
            stale = True
        else:
            age_s = (now - self._last_cmd_time).nanoseconds * 1e-9
            stale = age_s > self.timeout
        target = 0.0 if stale else self._target_v

        # Output rate limit: bound acceleration regardless of upstream requests
        max_step = self.max_a * self.dt
        step = max(-max_step, min(max_step, target - self._output_v))
        self._output_v += step

        # Internal invariants (bugs if violated): assert, do not handle
        assert math.isfinite(self._output_v), "output velocity became non-finite"
        assert abs(self._output_v) <= self.max_v + 1e-9, "output exceeds configured limit"

        out = Twist()
        out.linear.x = self._output_v
        self._pub.publish(out)


def main() -> None:
    rclpy.init()
    node = GuardedCommander()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Key Points**

- **Validation vs. assertion:** non-finite input is an expected fault, so it is rejected and logged. A non-finite *output* would indicate a logic bug, so it is asserted.
- **Timeout as a fault:** silence from upstream causes a controlled decay to zero rather than holding the last command indefinitely.
- **Output guard:** acceleration is limited at the last step before actuation, so an upstream defect cannot request an abrupt change.
- **Configuration validated once** at startup, with units in parameter names.
- **Caveats:** this sketch is a single-axis illustration. If Python's `-O` flag is used, the assertions are removed. A Python node running under a general-purpose scheduler cannot guarantee hard real-time timing. A safety claim (such as a guaranteed stopping distance) requires separate analysis and typically safety-rated hardware. Exact QoS, logging, and clock API behavior varies across ROS 2 distributions.

**Output**

Illustrative log sequence (hypothetical):

```plaintext
[guarded_commander]: Rejected non-finite command
[guarded_commander]: Rejected non-finite command
# upstream stops publishing; node decays output to 0.0 m/s within the acceleration limit
```

#### Testing the Defenses

Defensive code is only trustworthy if the failure paths are exercised.

```python
import math
import pytest


def clamp(value: float, limit: float) -> float:
    if not math.isfinite(value):
        raise ValueError("non-finite input")
    return max(-limit, min(limit, value))


@pytest.mark.parametrize("value, expected", [(0.3, 0.3), (2.0, 0.5), (-2.0, -0.5)])
def test_clamp_limits_both_directions(value, expected):
    assert clamp(value, 0.5) == expected


@pytest.mark.parametrize("bad", [math.nan, math.inf, -math.inf])
def test_clamp_rejects_non_finite(bad):
    with pytest.raises(ValueError):
        clamp(bad, 0.5)
```

### Assertion Infrastructure: A Custom Handler (C++)

A project-defined macro can keep assertions active in release builds while routing failures to a controlled safe-state handler.

```cpp
// project_assert.hpp
#pragma once
#include <cstdio>
#include <cstdlib>

// Called on assertion failure. Must be async-signal-conscious and avoid allocation.
// Project code should define this to log, request a safe state, then terminate/restart.
[[noreturn]] void project_assert_fail(const char* expr, const char* file, int line);

// Always active: use for cheap, critical invariants.
#define PROJECT_ASSERT(cond)                                            \
  do {                                                                  \
    if (!(cond)) { project_assert_fail(#cond, __FILE__, __LINE__); }    \
  } while (0)

// Debug-only: use for expensive checks.
#ifndef NDEBUG
#define PROJECT_DEBUG_ASSERT(cond) PROJECT_ASSERT(cond)
#else
#define PROJECT_DEBUG_ASSERT(cond) do { (void)sizeof(cond); } while (0)
#endif
```

```cpp
// project_assert.cpp
#include "project_assert.hpp"

[[noreturn]] void project_assert_fail(const char* expr, const char* file, int line) {
  std::fprintf(stderr, "ASSERTION FAILED: %s (%s:%d)\n", expr, file, line);
  // 1. Request safe state (e.g., set a shared-memory flag read by a supervisor)
  // 2. Flush minimal diagnostics
  std::abort();   // supervisor/watchdog restarts the component
}
```

Note the `(void)sizeof(cond)` idiom in the debug-only variant: it prevents evaluation of side effects while still referencing the expression so that variables used only in assertions do not trigger unused-variable warnings.

### Compile-Time Checks

Moving checks from runtime to compile time removes an entire category of failure.

```cpp
#include <cstdint>
#include <type_traits>

struct JointCommand {
  std::uint32_t id;
  float position_rad;
  float velocity_radps;
};

// Guard layout assumptions used by a wire protocol
static_assert(std::is_trivially_copyable_v<JointCommand>, "must be memcpy-safe");
static_assert(sizeof(JointCommand) == 12, "unexpected padding: wire format would change");
```

The exact size and padding of structures depend on the compiler and target ABI, so such assertions are a useful guard when porting to a new platform.

### Static Analysis and Sanitizers

Defensive programming is reinforced by tools that detect violations automatically.

| Tool Class | Purpose | Representative Tools |
| --- | --- | --- |
| **Static analyzers** | Detect null dereferences, uninitialized use, resource leaks | clang-tidy, cppcheck, Coverity, pylint |
| **Type checkers** | Detect type and Optional misuse | mypy, pyright |
| **Address/UB sanitizers** | Detect memory errors and undefined behavior at runtime | AddressSanitizer, UndefinedBehaviorSanitizer |
| **Thread sanitizer** | Detect data races | ThreadSanitizer |
| **Fuzzers** | Discover crashes and validation gaps with generated input | libFuzzer, AFL++, Hypothesis (property-based, Python) |
| **Compiler warnings** | Catch common mistakes at build time | `-Wall -Wextra -Werror` (GCC/Clang) |

Sanitizer overhead is significant in most cases, so they are typically enabled in test and simulation builds rather than on production hardware.

### Fault Handling Flow

```mermaid
flowchart TD
    A[Input or event arrives] --> B{Crosses trust boundary?}
    B -->|Yes| C[Validate: range, type, NaN, freshness]
    B -->|No| D[Assert internal invariants]
    C --> E{Valid?}
    E -->|No| F[Reject, clamp, or substitute per hazard analysis]
    F --> G[Log with context and update fault counters]
    G --> H{Fault persistent or critical?}
    H -->|Yes| I[Enter safe state and notify operator]
    H -->|No| J[Continue with degraded or default behavior]
    E -->|Yes| D
    D --> K{Invariant holds?}
    K -->|No| L[Assertion handler: log, request safe state, restart component]
    K -->|Yes| M[Process normally]
    M --> N[Output guard: limits, rate limit, watchdog]
    N --> O[Actuator command]
```

### Balancing Defensiveness

Defensive programming has costs, and over-application produces its own problems.

| Concern | Risk | Mitigation |
| --- | --- | --- |
| **Runtime overhead** | Extra checks in control loops consume time budget | Keep cheap checks always on; move expensive ones to debug or test builds; measure |
| **Code clutter** | Validation noise obscures the core logic | Validate at boundaries once, then use validated types |
| **Masked bugs** | Silently "fixing" bad data hides upstream defects | Log every rejection or correction; count and alert on frequency |
| **False safety** | Redundant checks create the belief that the system is safe | Tie checks to a hazard analysis; do not treat defensive code as a safety function |
| **Excessive redundancy** | The same check repeated at every layer | Define which layer owns each validation |
| **Unreachable handler code** | Untestable error branches that may themselves be buggy | Test failure paths using fault injection |

Two extremes to avoid are **offensive naivety** (trusting all input) and **paranoid programming** (checking every value at every layer, and continuing after errors with fabricated data). The target is *deliberate* checking at defined boundaries, with clear ownership.

### Common Pitfalls and Anti-Patterns

- **Using assertions for input validation.** Assertions may be compiled out, so external input must be handled with real error handling.
- **Assertions with side effects.** Behavior changes between debug and release builds.
- **Catching everything and continuing.** A broad `except Exception: pass` or `catch (...) {}` hides faults and leaves the system in an unknown state.
- **Returning a default on error without signaling.** Callers cannot distinguish "value is zero" from "read failed."
- **Holding the last value indefinitely.** Stale actuator commands or sensor readings persist after the source has failed.
- **Clamping corrupted data.** Clamping a wildly out-of-range sensor value makes it look plausible when it should be treated as a fault.
- **Unbounded retries.** They mask permanent failures and delay escalation.
- **Timeouts chosen arbitrarily.** A timeout too short causes nuisance stops, and one too long allows hazardous behavior to continue.
- **Checking only the happy path in tests.** Defensive code that is never exercised often contains bugs.
- **Assuming assertions equal safety.** A software assertion is not a certified safety function. Safety functions need dedicated design, hardware support, and assessment under applicable standards.
- **Ignoring return values.** Use `[[nodiscard]]`, `-Werror=unused-result`, or equivalent so ignored errors fail the build.
- **Duplicating validation logic in many places.** The copies diverge over time. Centralize in one validated constructor or parser.

### Adoption Checklist

- [ ] Every trust boundary (drivers, network, operator, config) has explicit validation
- [ ] Expected faults use error handling, and only programmer errors use assertions
- [ ] Assertion expressions are free of side effects
- [ ] The project has a documented policy for assertions in release builds and a defined failure handler
- [ ] Physical quantities use types or names that encode units
- [ ] Non-finite numbers (NaN, infinity) are handled at input boundaries
- [ ] Every input stream has freshness or timeout monitoring with a defined safe response
- [ ] Output commands pass through a final limit and rate guard
- [ ] Rejections and corrections are logged with context and counted
- [ ] Failure paths are covered by unit tests, fault injection, or simulation
- [ ] Sanitizers and static analysis run in CI
- [ ] Hardware safe-state behavior on process death has been verified on the target system

**Conclusion**

Defensive programming and assertions turn implicit assumptions into explicit, checked contracts. The core discipline is separating **expected runtime faults**, which are validated and handled, from **programmer errors**, which are asserted and fail fast. In robotics and automation, this discipline extends to timeouts, watchdogs, plausibility checks, output guards, and deliberate safe-state behavior, because a violated assumption can produce physical consequences. Effective practice validates once at trust boundaries, uses types to make invalid states unrepresentable, keeps expensive checks out of hot paths, tests the failure paths, and treats defensive code as a complement to, not a replacement for, a proper safety design.

**Related Topics**

- Design by Contract and formal specification techniques
- Error handling strategies: exceptions, result types, and error codes
- Fault injection and chaos testing for robotic systems
- Watchdogs, heartbeats, and supervision architectures
- Functional safety software practices and safety-rated I/O
- Fuzzing and property-based testing
- Static analysis, sanitizers, and compiler hardening flags
- Logging, diagnostics, and observability for field debugging
- Real-time programming constraints and deterministic execution
- Type-driven design and units-of-measure libraries