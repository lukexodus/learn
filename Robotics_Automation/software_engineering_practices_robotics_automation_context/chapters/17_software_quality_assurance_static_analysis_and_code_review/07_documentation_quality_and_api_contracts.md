## Documentation Quality and API Contracts


### Conceptual Overview

Documentation quality and API contracts concern the practice of specifying, generating, and verifying the interface behavior of software components so that consumers — whether human developers or other automated systems — can rely on documented behavior without inspecting implementation details. In software quality assurance, this discipline sits at the intersection of static analysis (contracts that can be mechanically checked) and code review (documentation that must be judged for accuracy and completeness by a human).

In robotics and automation, API contracts carry particular weight because interfaces frequently cross process, language, and hardware boundaries: a ROS 2 service definition, a REST endpoint on a fleet-management backend, and a C++ header exposing a motion-planning library are all "APIs" whose contracts, if wrong or stale, can produce integration failures that are difficult to diagnose because each side of the boundary was independently "correct" relative to its own (incorrect) understanding.

**Key Points**

- A **contract** is a formal or semi-formal specification of an interface's expected inputs, outputs, side effects, error conditions, and invariants — distinct from a **docstring**, which is prose explanation that may or may not be verified against actual behavior.
- Documentation quality is assessed along several axes: **accuracy** (does it match actual behavior), **completeness** (are all parameters, exceptions, and edge cases covered), **currency** (is it kept in sync with code changes), and **discoverability** (can a consumer find it without reading source).

### Design by Contract

Design by Contract (DbC), formalized by Bertrand Meyer in the Eiffel language, defines three contract elements for any interface:

- **Preconditions**: what must be true before a function is called (caller's obligation).
- **Postconditions**: what the function guarantees to be true after it returns (callee's obligation).
- **Invariants**: what must remain true throughout an object's lifetime, checked before and after every public method call.

```mermaid
flowchart TD
    A[Caller invokes function] --> B{Precondition check}
    B -->|Violated| C[Contract violation: caller's bug]
    B -->|Satisfied| D[Function executes]
    D --> E{Postcondition check}
    E -->|Violated| F[Contract violation: callee's bug]
    E -->|Satisfied| G[Return to caller, invariant holds]
```

This framing is valuable in fault attribution: when a contract is violated, the precondition/postcondition split identifies *which side* of the interface introduced the bug, which shortens debugging in multi-team robotics projects where, for example, a perception team and a planning team each own one side of a shared interface.

#### Language-Level Contract Enforcement

**C++**: contracts were proposed for standardization (the Contracts MVP) but were not merged into C++20 as originally planned; as of current standard practice, C++ developers typically approximate contracts using `assert()` for preconditions/postconditions (stripped in release builds) or dedicated libraries.

```cpp
double computeInverseKinematics(double targetX, double targetY) {
    assert(targetX >= -MAX_REACH && targetX <= MAX_REACH); // precondition
    assert(targetY >= -MAX_REACH && targetY <= MAX_REACH); // precondition
    double result = /* ... */;
    assert(std::isfinite(result)); // postcondition
    return result;
}
```

**Python**: the `icontract` and `deal` libraries provide decorator-based contract enforcement checked at runtime:

```python
import icontract

@icontract.require(lambda velocity: -MAX_V <= velocity <= MAX_V)
@icontract.ensure(lambda result: result >= 0)
def compute_stopping_distance(velocity: float) -> float:
    return (velocity ** 2) / (2 * DECELERATION)
```

**Rust**: contracts are commonly expressed through the type system itself (e.g., a `NonZeroU32` type makes "must not be zero" a compile-time-enforced precondition rather than a runtime check) — an approach sometimes summarized as "making illegal states unrepresentable," which shifts contract enforcement from documentation/runtime assertion to the compiler.

### API Documentation Generation Tools

#### C++: Doxygen

```cpp
/**
 * @brief Computes the required joint angles for a target end-effector pose.
 * @param targetX Target X coordinate in meters, must satisfy |targetX| <= MAX_REACH.
 * @param targetY Target Y coordinate in meters, must satisfy |targetY| <= MAX_REACH.
 * @return Joint angle in radians, guaranteed finite.
 * @throws std::out_of_range if the target is unreachable.
 */
double computeInverseKinematics(double targetX, double targetY);
```

Doxygen parses these structured comment blocks to generate cross-referenced HTML/LaTeX documentation, including call graphs when combined with Graphviz.

#### Python: docstrings + Sphinx

Google-style and NumPy-style docstrings are the two dominant conventions; Google style is generally more compact and is common in robotics/ML Python codebases:

```python
def compute_stopping_distance(velocity: float) -> float:
    """Computes stopping distance under constant deceleration.

    Args:
        velocity: Current velocity in m/s. Must be non-negative.

    Returns:
        Stopping distance in meters.

    Raises:
        ValueError: If velocity is negative.
    """
```

**Sphinx** with the `autodoc` and `napoleon` extensions generates HTML documentation directly from these docstrings, keeping documentation co-located with the code it describes so it is more likely to be updated alongside behavioral changes.

#### REST/HTTP APIs: OpenAPI (Swagger)

For fleet-management dashboards, telemetry ingestion endpoints, or any HTTP-based service boundary, the **OpenAPI Specification** provides a machine-readable contract that can be both rendered as human documentation and used to auto-generate client/server stubs and runtime validators:

```yaml
paths:
  /robots/{id}/status:
    get:
      summary: Retrieve current status of a robot
      parameters:
        - name: id
          in: path
          required: true
          schema:
            type: string
      responses:
        '200':
          description: Robot status retrieved successfully
          content:
            application/json:
              schema:
                type: object
                properties:
                  battery_pct:
                    type: number
                    minimum: 0
                    maximum: 100
                  state:
                    type: string
                    enum: [idle, moving, charging, fault]
        '404':
          description: Robot ID not found
```

Because this schema is machine-readable, it can be fed into tools like **Spectral** (linting an OpenAPI spec itself for completeness/style) or **Dredd**/**Schemathesis** (verifying that the running service actually conforms to what the spec promises) — closing the loop between documented contract and actual behavior.

#### ROS/ROS 2 Interface Definitions

`.msg`, `.srv`, and `.action` files are themselves a form of enforced contract — the interface generator (`rosidl`) produces strongly-typed bindings from these definitions, so the contract for a service call is enforced at compile time in C++ and at least at construction time in Python, rather than living solely in prose documentation:



```
# GetRobotStatus.srv
string robot_id
---
float32 battery_pct
string state
bool success
string message
```

Comments within `.msg`/`.srv` files are commonly extracted by documentation tooling but are not themselves contract-enforcing; only the field types and structure are.

### Verifying Documentation Against Behavior

**Key Points**

- **Doctest** (Python's built-in `doctest` module) executes code examples embedded in docstrings as actual test cases, directly catching the common failure mode where a documented example silently becomes incorrect after a code change.

```python
def compute_stopping_distance(velocity: float) -> float:
    """
    >>> compute_stopping_distance(10.0)
    12.5
    """
    return (velocity ** 2) / (2 * DECELERATION)
```

- **Schemathesis** and similar contract-testing tools generate test cases directly from an OpenAPI schema and assert the live service's responses conform to it, which is the closest mechanical analogue to Design by Contract for HTTP interfaces.
- Static type checkers (`mypy` for Python, the C++ type system itself) enforce a *subset* of a contract — the shape and type of inputs/outputs — without addressing semantic constraints like value ranges, making them complementary to, not a replacement for, explicit contract or documentation checks.

### Documentation Coverage and Quality Gates in CI

```yaml
# Example: enforcing docstring coverage
- name: Check docstring coverage
  run: |
    interrogate src/ --fail-under 80 --verbose

- name: Validate OpenAPI spec
  run: spectral lint openapi.yaml

- name: Run doctest suite
  run: python -m doctest src/*.py -v
```

`interrogate` (Python) measures the percentage of functions, classes, and modules with docstrings present, providing a coarse but automatable completeness gate; it says nothing about accuracy, which is why it is typically paired with code review checklist items and doctest/contract-test verification rather than used alone.

### Common Pitfalls

- **Documentation drift**: prose documentation is not mechanically tied to the code it describes, so it silently becomes inaccurate as implementation changes unless verification (doctest, contract testing) or disciplined review practice actively re-checks it on every change.
- **Over-reliance on auto-generated stubs**: tools like Doxygen or Sphinx can produce documentation shells (parameter names, types) without meaningful prose explaining preconditions, units, or failure modes — satisfying a coverage metric while providing little real value to a consumer.
- **Undocumented units and coordinate frames**: a domain-specific but high-frequency failure in robotics — a parameter documented only as "position" without specifying meters vs. millimeters, or which coordinate frame (base link, world, sensor frame) applies, produces integration bugs that type checkers and most contract tools cannot catch, since the type (e.g., `float`) is technically satisfied either way.
- **Contracts checked only in debug builds**: `assert`-based precondition/postcondition checks in C++ are commonly compiled out under `NDEBUG` in release builds, meaning contract violations that only manifest in production configurations go unnoticed unless the checks are deliberately preserved or replaced with non-strippable error handling in safety-relevant code paths.
- **API versioning omitted from the contract**: treating an interface's contract as fixed at initial publication, without a documented versioning/deprecation policy, leads to silent breaking changes for downstream consumers when the contract inevitably evolves.

**Related Topics**

- Semantic versioning and API deprecation policies
- Contract testing between microservices (consumer-driven contracts, Pact)
- Property-based testing as a complement to example-based doctest verification
- Interface Definition Languages (IDL) in distributed robotics middleware (DDS/RTPS used under ROS 2)
- Architecture Decision Records (ADRs) as a documentation practice distinct from API-level contracts