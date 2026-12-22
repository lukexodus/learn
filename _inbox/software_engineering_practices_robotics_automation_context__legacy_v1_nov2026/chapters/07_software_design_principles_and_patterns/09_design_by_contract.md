## Design by Contract


### Overview

**Design by Contract (DbC)** is a software design methodology in which the interaction between a component and its callers is governed by an explicit, checkable agreement. It was introduced by Bertrand Meyer in connection with the Eiffel language and is grounded in Hoare logic, where a program fragment is specified by a precondition, the fragment itself, and a postcondition. The metaphor is a business contract: each party (the **client** that calls and the **supplier** that implements) has obligations and receives benefits.

A contract consists of three primary kinds of assertion:

- **Precondition:** what must be true when a routine is called. It is the *caller's obligation* and the *supplier's benefit* (the supplier may assume it).
- **Postcondition:** what the routine guarantees on return, provided the precondition held. It is the *supplier's obligation* and the *caller's benefit*.
- **Class invariant:** a condition that holds for every object of a class whenever it is observable from outside, that is, after construction and before and after every public method call.

In robotics and automation, contracts make implicit assumptions explicit: joint limits, unit conventions, frame-of-reference expectations, calling order (for example, "motors must be enabled before commanding velocity"), timing budgets, and safe-state guarantees. Violations of these assumptions are a common source of hardware damage and unsafe behavior, so surfacing them as checkable contracts has direct practical value.

**Key Points**

- A contract specifies *who is responsible for what*; a violated precondition is a bug in the **caller**, a violated postcondition is a bug in the **supplier**.
- Contracts are documentation, test oracles, and (optionally) runtime checks in one artifact.
- Contracts differ from input validation: validation handles *expected* bad input from untrusted sources; contracts define *programmer obligations* whose violation indicates a defect.
- Subclasses must honor the contracts of their superclasses, which gives a precise formulation of the Liskov Substitution Principle.
- Examples use Python 3.10+ with type hints. Behavior of specific contract libraries and language features varies by library, version, and runtime configuration.

### Core Concepts

#### The Contract Model

```mermaid
sequenceDiagram
    participant C as Client (caller)
    participant S as Supplier (routine)
    C->>S: call (client guarantees PRECONDITION)
    Note over S: supplier may assume precondition
    S->>S: do work, maintain INVARIANT
    S-->>C: return (supplier guarantees POSTCONDITION)
    Note over C: client may assume postcondition
```

#### Obligations and Benefits

| Party | Obligation | Benefit |
| --- | --- | --- |
| Client | Satisfy the precondition | Receives the postcondition guarantee |
| Supplier | Satisfy the postcondition and preserve the invariant | May assume the precondition; needs no defensive checks for it |

#### Assertion Types

| Assertion | Scope | Checked | Violation Means |
| --- | --- | --- | --- |
| Precondition | One routine | On entry | Caller bug |
| Postcondition | One routine | On exit | Supplier bug |
| Class invariant | Whole object | After construction; around public calls | Supplier bug (or broken encapsulation) |
| Loop invariant | One loop | Each iteration | Algorithm bug |
| Loop variant | One loop | Each iteration | Possible non-termination |
| Assertion (inline) | One statement point | At that point | Internal logic bug |

#### Command-Query Separation

DbC pairs naturally with **Command-Query Separation (CQS)**: *queries* return information without modifying observable state; *commands* change state without returning a value. Contracts are easiest to state and check when queries are side-effect free, because a contract may then call queries safely without altering the system it is checking.

### Contracts in Plain Python

Python has no built-in contract syntax, but the `assert` statement can express conditions directly. Behavior note: assertions are removed when the interpreter runs with the `-O` flag, so they are unsuitable for validating untrusted input.

```python
import math

def clamp_joint_velocity(v: float, limit: float) -> float:
    # Preconditions (caller's obligation)
    assert limit > 0.0, "limit must be positive"
    assert not math.isnan(v), "velocity must not be NaN"

    result = max(-limit, min(limit, v))

    # Postconditions (supplier's guarantee)
    assert -limit <= result <= limit, "result must lie within limits"
    assert result == v or abs(result) == limit, "result is v or saturated at the limit"
    return result

print(clamp_joint_velocity(3.2, 2.0))
print(clamp_joint_velocity(-0.5, 2.0))
```

**Output**

```plaintext
2.0
-0.5
```

Calling `clamp_joint_velocity(1.0, 0.0)` raises `AssertionError: limit must be positive`, signalling a caller defect.

### A Reusable Contract Decorator

The following educational implementation shows the mechanics of pre/postcondition checking with a toggle for disabling checks. Production code typically uses a maintained library.

```python
import functools
import inspect
import os
from typing import Any, Callable

CONTRACTS_ENABLED = os.environ.get("CONTRACTS", "1") == "1"

class ContractViolation(AssertionError):
    """Base class for all contract failures."""

class PreconditionViolation(ContractViolation): ...
class PostconditionViolation(ContractViolation): ...

def contract(*, pre: Callable[..., bool] | None = None,
             post: Callable[..., bool] | None = None,
             pre_msg: str = "precondition failed",
             post_msg: str = "postcondition failed"):
    """pre receives the call arguments; post receives (result, *arguments)."""
    def decorator(fn: Callable[..., Any]) -> Callable[..., Any]:
        if not CONTRACTS_ENABLED:
            return fn
        sig = inspect.signature(fn)

        @functools.wraps(fn)
        def wrapper(*args, **kwargs):
            bound = sig.bind(*args, **kwargs)
            bound.apply_defaults()
            if pre is not None and not pre(**bound.arguments):
                raise PreconditionViolation(f"{fn.__qualname__}: {pre_msg}")
            result = fn(*args, **kwargs)
            if post is not None and not post(result, **bound.arguments):
                raise PostconditionViolation(f"{fn.__qualname__}: {post_msg}")
            return result
        return wrapper
    return decorator

@contract(
    pre=lambda speed, max_speed: 0.0 < max_speed and 0.0 <= speed,
    pre_msg="speed must be >= 0 and max_speed > 0",
    post=lambda result, speed, max_speed: 0.0 <= result <= 1.0,
    post_msg="normalized value must lie in [0, 1]",
)
def normalize_speed(speed: float, max_speed: float) -> float:
    return min(speed / max_speed, 1.0)

print(normalize_speed(0.5, 2.0))
try:
    normalize_speed(-1.0, 2.0)
except ContractViolation as e:
    print(type(e).__name__, "-", e)
```

**Output**

```plaintext
0.25
PreconditionViolation - normalize_speed: speed must be >= 0 and max_speed > 0
```

### Class Invariants

An invariant must hold after construction and at every point where a public method is not executing. Inside a method it may be temporarily broken, provided it is restored before returning.

```python
from __future__ import annotations

class JointLimits:
    """Invariant: lower <= upper."""
    def __init__(self, lower: float, upper: float) -> None:
        self._lower = lower
        self._upper = upper
        self._check_invariant()

    def _check_invariant(self) -> None:
        assert self._lower <= self._upper, "invariant: lower <= upper"

    def widen(self, delta: float) -> None:
        assert delta >= 0.0, "pre: delta >= 0"
        self._lower -= delta
        self._upper += delta
        self._check_invariant()

    def contains(self, q: float) -> bool:          # query: no side effects
        return self._lower <= q <= self._upper
```

A more elaborate example that captures a stateful robot session:

```python
class MotorController:
    """
    Invariants:
      - 0 <= _velocity_cmd <= _max_velocity
      - if not _enabled then _velocity_cmd == 0
    """
    def __init__(self, max_velocity: float) -> None:
        assert max_velocity > 0.0, "pre: max_velocity > 0"
        self._max_velocity = max_velocity
        self._velocity_cmd = 0.0
        self._enabled = False
        self._check()

    def _check(self) -> None:
        assert 0.0 <= self._velocity_cmd <= self._max_velocity, "inv: command in range"
        assert self._enabled or self._velocity_cmd == 0.0, "inv: disabled implies zero command"

    @property
    def enabled(self) -> bool:
        return self._enabled

    def enable(self) -> None:
        assert not self._enabled, "pre: not already enabled"
        self._enabled = True
        self._check()

    def set_velocity(self, v: float) -> None:
        assert self._enabled, "pre: controller must be enabled"
        assert 0.0 <= v <= self._max_velocity, "pre: v within [0, max]"
        self._velocity_cmd = v
        assert self._velocity_cmd == v, "post: command stored"
        self._check()

    def disable(self) -> None:
        self._velocity_cmd = 0.0        # restore invariant before flipping the flag
        self._enabled = False
        assert self._velocity_cmd == 0.0 and not self._enabled, "post: safe state"
        self._check()

m = MotorController(max_velocity=1.5)
m.enable()
m.set_velocity(1.0)
m.disable()
print("ok")
```

**Output**

```plaintext
ok
```

Calling `set_velocity` before `enable` is a precondition violation: the *caller* broke the required calling order.

### Contracts and Inheritance

Contracts obey a precise substitution rule so that a subclass instance can stand in for its base class:

| Element | Rule for Overriding Routine | Direction |
| --- | --- | --- |
| Precondition | May be **weakened** (accept the same or more inputs) | Contravariant |
| Postcondition | May be **strengthened** (promise the same or more) | Covariant |
| Invariant | May be **strengthened** (add conditions, keep inherited ones) | Covariant |

```mermaid
classDiagram
    class Gripper {
        +close(force_n) 
        pre: 0 < force_n <= 50
        post: is_closed
    }
    class SoftGripper {
        +close(force_n)
        pre: 0 < force_n <= 80
        post: is_closed and contact_pressure_bounded
    }
    Gripper <|-- SoftGripper
```

Here `SoftGripper` weakens the precondition (accepts up to 80 N) and strengthens the postcondition (adds a pressure bound), which is permitted. Strengthening a precondition or weakening a postcondition breaks substitutability, and this is the formal content of the **Liskov Substitution Principle**.

```python
from abc import ABC, abstractmethod

class Gripper(ABC):
    def close(self, force_n: float) -> None:
        # Template method: contract enforced once in the base class.
        assert 0.0 < force_n <= self.max_force_n(), "pre: 0 < force <= max_force"
        self._do_close(force_n)
        assert self.is_closed(), "post: gripper reports closed"

    @abstractmethod
    def max_force_n(self) -> float: ...     # query
    @abstractmethod
    def is_closed(self) -> bool: ...        # query
    @abstractmethod
    def _do_close(self, force_n: float) -> None: ...

class ParallelGripper(Gripper):
    def __init__(self) -> None:
        self._closed = False
    def max_force_n(self) -> float:
        return 50.0
    def is_closed(self) -> bool:
        return self._closed
    def _do_close(self, force_n: float) -> None:
        self._closed = True

g = ParallelGripper()
g.close(20.0)
print(g.is_closed())
```

**Output**

```plaintext
True
```

The **Template Method** structure (public method enforces the contract; a protected hook does the work) is a common way to make subclasses inherit the checks automatically, though the precondition here is expressed through an overridable query so subclasses can legitimately widen it.

### Contracts vs. Related Techniques

| Technique | Purpose | Failure Handling | Relationship to DbC |
| --- | --- | --- | --- |
| Design by Contract | Specify programmer obligations | Fail fast; signals a bug | Subject of this topic |
| Input validation | Handle untrusted or user input | Report error, recover, retry | Complementary; validate at system boundaries, assert internally |
| Defensive programming | Guard against any misuse | Each routine re-checks everything | DbC assigns responsibility instead of duplicating checks |
| Exceptions for expected failures | Represent foreseeable runtime conditions (timeout, sensor dropout) | Caller catches and handles | Distinct from contract violations |
| Static typing | Compile-time shape checks | Compile error | Types are a lightweight, statically checked subset of contracts |
| Unit tests | Sample-based verification | Test failure | Contracts act as oracles that every test run exercises |
| Formal verification | Proof of correctness | Proof failure | Contracts serve as the specification to be proven |

#### Contract Violation vs. Expected Failure

```python
class SensorTimeout(Exception):
    """Expected runtime condition: the caller may catch and recover."""

def read_range(sensor, timeout_s: float) -> float:
    assert timeout_s > 0.0, "pre: timeout must be positive"    # contract: caller bug if false
    value = sensor.poll(timeout_s)
    if value is None:
        raise SensorTimeout("no reading within timeout")        # expected failure: not a bug
    assert value >= 0.0, "post: range is non-negative"          # contract: supplier bug if false
    return value
```

A hardware timeout is a normal event and belongs in the exception path; a negative timeout value is a programming error and belongs in the contract.

### Tooling and Language Support

| Language / Ecosystem | Support | Notes |
| --- | --- | --- |
| Eiffel | Native `require`, `ensure`, `invariant`, `check`, `variant` | The origin of DbC |
| Ada 2012 and later / SPARK | Native `Pre`, `Post`, `Type_Invariant` aspects | SPARK adds static proof; widely used in safety-critical domains |
| C++ | C++26 introduces contract assertions (`pre`, `post`, `contract_assert`) | [Unverified] compiler support and exact semantics vary by compiler and version; check current toolchain documentation |
| Python | `assert`; libraries such as `icontract` and `deal` | Library behavior differs; `-O` strips assertions |
| Java | `assert`; JML (Java Modeling Language); Bean Validation for boundary data | JML enables static and runtime checking with tools |
| C# | Code Contracts (legacy, no longer actively developed); `Debug.Assert`; nullable reference types | Modern practice relies on guard clauses and analyzers |
| Kotlin | `require()`, `check()`, `ensure` via stdlib preconditions (`require`, `check`); experimental contracts API for compiler hints | `require` throws `IllegalArgumentException`, `check` throws `IllegalStateException` |
| Rust | `assert!`, `debug_assert!`; type system encodes many invariants; crates for contracts | Ownership and types eliminate whole classes of violations at compile time |
| Dafny, Frama-C (ACSL), Why3 | Specification languages with automated proof | Contracts as verifiable specifications |

#### Library Example: `icontract` Style

[Unverified] The exact decorator names and behavior below reflect common use of the `icontract` library and may differ by version; consult its documentation.

```python
# pip install icontract
import icontract

@icontract.require(lambda speed: speed >= 0.0)
@icontract.ensure(lambda result: 0.0 <= result <= 1.0)
def normalized(speed: float) -> float:
    return min(speed / 2.0, 1.0)
```

### Runtime Checking Strategy

Checks cost time and can affect timing-sensitive code, so decide deliberately which to keep enabled.

| Build / Environment | Typical Policy |
| --- | --- |
| Development and unit tests | All assertions enabled |
| Simulation and hardware-in-the-loop | All enabled; treat any violation as a test failure |
| Staging / integration | Enabled |
| Production, non-critical paths | Cheap preconditions enabled; expensive postconditions and invariants often disabled |
| Production, safety-critical paths | Keep essential range and state checks; define an explicit **safe reaction** to violations |

**Safe reaction to violations in deployed robots.** An uncaught `AssertionError` in a control process may be an unacceptable failure mode. A common design routes contract violations to a defined handler that commands a safe state (stop motion, disable outputs, latch a fault) and logs diagnostics.

```python
import logging

log = logging.getLogger("robot.contracts")

class SafeStateHandler:
    def __init__(self, motors: "MotorController") -> None:
        self._motors = motors

    def on_violation(self, exc: BaseException) -> None:
        log.critical("contract violation: %s", exc)
        self._motors.disable()        # drive the system to its safe state

def control_step(motors: "MotorController", handler: SafeStateHandler, v: float) -> None:
    try:
        motors.set_velocity(v)
    except AssertionError as exc:
        handler.on_violation(exc)
        raise
```

[Inference] Because the handler itself must be trustworthy, keep it minimal, avoid dependencies that could fail, and test it independently.

#### Cost-Aware Checks

```python
def set_waypoints(path: list[tuple[float, float]]) -> None:
    assert len(path) >= 2, "pre: need at least two waypoints"          # O(1): keep
    if __debug__:
        # O(n) check: only evaluated when assertions are enabled
        assert all(len(p) == 2 for p in path), "pre: waypoints are 2-D points"
```

### Writing Good Contracts

**Guidelines**

- **Express obligations in domain terms**: "target pose lies within the reachable workspace," not "x < 1.3."
- **Prefer queries over ad-hoc expressions**: define `is_enabled()`, `is_homed()` and use them in contracts so the conditions are documented and reusable.
- **Keep assertions side-effect free**: a check that mutates state changes behavior when checks are disabled.
- **Do not duplicate the body**: a postcondition should describe *what* holds, not re-implement *how* it is computed (though a simple independent check is acceptable when cheap).
- **State units and frames**: contracts are an ideal place to pin down "radians," "meters," and "base frame."
- **Make preconditions checkable by the caller**: expose the queries a caller needs to verify the precondition before calling.
- **Prefer weaker preconditions only when meaningful**: an over-permissive precondition pushes complexity into the supplier and dilutes responsibility.
- **Document the contract**: docstrings should list preconditions, postconditions, invariants, and the exceptions that represent expected failures.

```python
def move_to(self, pose: "Pose", speed_m_s: float) -> "MoveHandle":
    """Command the tool center point toward ``pose``.

    Preconditions:
        - ``self.is_homed()`` and ``self.is_enabled()``
        - ``pose`` is expressed in the base frame, in meters and radians
        - ``self.workspace.contains(pose)``
        - ``0 < speed_m_s <= self.max_speed_m_s``
    Postconditions:
        - returns a handle whose status is PENDING or RUNNING
        - no motion command is issued if a precondition fails
    Invariants:
        - commanded speed never exceeds ``max_speed_m_s``
    Raises:
        MotionTimeout: controller did not acknowledge (expected failure).
    """
```

### Contracts as Test Oracles

Because contracts describe correctness conditions, tests can focus on generating inputs while contracts judge the outputs. This pairs well with **property-based testing**.

```python
# pip install hypothesis
from hypothesis import given, strategies as st

@given(
    v=st.floats(min_value=-1e6, max_value=1e6, allow_nan=False),
    limit=st.floats(min_value=1e-3, max_value=1e3),
)
def test_clamp_never_violates_its_postconditions(v, limit):
    clamp_joint_velocity(v, limit)     # internal assertions act as the oracle
```

[Unverified] Exact strategy parameters and behavior depend on the `hypothesis` version; the principle is that generated inputs satisfying the precondition should never trigger a postcondition failure.

Contract-based test flow:

```mermaid
flowchart TD
    G[Generate inputs satisfying precondition] --> R[Run routine with contracts enabled]
    R --> P{Postcondition and invariant hold?}
    P -- yes --> N[Next input]
    P -- no --> F[Report supplier bug + minimal failing input]
    X[Inputs violating precondition] --> Q[Expect PreconditionViolation]
```

### Contracts and State Machines

Many robotics contracts concern *ordering*. These can be modeled as **typestate** or as state-dependent preconditions.

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> Enabled: enable() [pre: no fault]
    Enabled --> Homed: home() [pre: enabled]
    Homed --> Moving: move_to() [pre: homed, target in workspace]
    Moving --> Homed: motion complete
    Enabled --> Disabled: disable()
    Homed --> Disabled: disable()
    Moving --> Disabled: emergency_stop() [always allowed]
```

```python
from enum import Enum, auto

class Phase(Enum):
    DISABLED = auto()
    ENABLED = auto()
    HOMED = auto()

class Arm:
    def __init__(self) -> None:
        self._phase = Phase.DISABLED

    def enable(self) -> None:
        assert self._phase is Phase.DISABLED, "pre: arm is disabled"
        self._phase = Phase.ENABLED

    def home(self) -> None:
        assert self._phase is Phase.ENABLED, "pre: arm is enabled and not yet homed"
        self._phase = Phase.HOMED

    def move_to(self, x: float) -> None:
        assert self._phase is Phase.HOMED, "pre: arm must be homed"
        ...

    def emergency_stop(self) -> None:
        # Weakest possible precondition: callable in every phase.
        self._phase = Phase.DISABLED
        assert self._phase is Phase.DISABLED, "post: safe state"
```

Note the design principle that safety operations such as `emergency_stop` should have the **weakest achievable precondition** (ideally none) and a postcondition that guarantees the safe state.

### Benefits and Limitations

| Benefits | Limitations |
| --- | --- |
| Makes assumptions and responsibilities explicit | Runtime checks add overhead and code volume |
| Pinpoints the faulty party (caller or supplier) quickly | Expressive postconditions can be as complex as the implementation |
| Serves as executable documentation | Contracts cannot capture every property (for example, liveness, real-time deadlines) without specialized tools |
| Improves test effectiveness and debugging | Weak or incorrect contracts give false confidence |
| Supports safe subclassing (LSP) | Concurrency complicates invariants; checks may race with other threads |
| Enables static analysis and proof in supporting toolchains | Inconsistent tool support across languages |

**Concurrency caution.** An invariant checked in one thread can be transiently violated by another thread's partially completed update unless the object synchronizes access. [Inference] Check invariants while holding the same lock that protects the state, and prefer immutable data where possible.

### Common Pitfalls

- **Using assertions to validate external input:** assertions can be disabled and are intended for programmer errors; validate sensor data, network messages, and user input with explicit checks and exceptions.
- **Side effects in contract expressions:** behavior then differs between checked and unchecked builds.
- **Catching and swallowing contract violations:** hides defects; if caught, log and drive the system to a safe state.
- **Overly strict preconditions on safety operations:** an emergency stop that refuses to run because a precondition failed defeats its purpose.
- **Vacuous contracts:** `assert True` or postconditions that merely restate the code add cost without protection.
- **Duplicated checks everywhere:** checking the same condition in caller and supplier obscures responsibility; assign it to one party.
- **Contract drift:** documentation and assertions diverge from behavior over time; keep them in the same place as the code and exercise them in tests.
- **Ignoring inheritance rules:** strengthening a precondition in a subclass silently breaks callers that use the base type.
- **Unit and frame ambiguity left out of the contract:** the most frequent real-world violation in robotics interfaces.
- **Expensive checks in real-time loops:** verify timing impact before enabling in production.

### Design Checklist

| Area | Question |
| --- | --- |
| Preconditions | Are caller obligations explicit, checkable via public queries, and minimal? |
| Postconditions | Does each routine promise observable results in domain terms? |
| Invariants | Are class-level truths stated and re-established before every public return? |
| Responsibility | Is each condition owned by exactly one party? |
| Failure taxonomy | Are contract violations (bugs) separated from expected runtime failures (exceptions)? |
| Inheritance | Do overrides only weaken preconditions and strengthen postconditions? |
| Safety | Do safety operations have the weakest preconditions and guarantee a safe state? |
| Units and frames | Are units, coordinate frames, and ranges part of the contract? |
| Runtime policy | Which checks run in test, simulation, and production, and what is the reaction to a violation? |
| Testing | Do tests and property-based generators exercise contracts as oracles? |
| Concurrency | Are invariants protected by the synchronization that guards the state? |

**Conclusion**

Design by Contract turns implicit assumptions into explicit, checkable agreements: preconditions bind the caller, postconditions bind the supplier, and invariants protect the integrity of objects across their lifetime. The methodology clarifies responsibility, improves debugging and documentation, supplies oracles for testing, and yields a rigorous rule for subclassing that matches the Liskov Substitution Principle. In robotics and automation, contracts are most valuable for pinning down units, frames, ranges, calling order, and safe-state guarantees, provided that contract violations are kept distinct from expected hardware failures, runtime checking is chosen deliberately, and every deployed system defines a safe reaction to a violated contract.

**Related Topics**

- Liskov Substitution Principle and Behavioral Subtyping
- Hoare Logic and Weakest Preconditions
- Command-Query Separation
- Defensive Programming and Fail-Fast Design
- Assertions, Guard Clauses, and Input Validation Boundaries
- Property-Based Testing (Hypothesis, QuickCheck)
- Formal Specification and Verification (SPARK/Ada, Dafny, Frama-C, JML)
- Typestate and Type-Driven Design
- Exception Handling Strategies and Error Taxonomies
- Runtime Verification and Monitoring of Robotic Systems
- Safety-Critical Software Standards and Practices