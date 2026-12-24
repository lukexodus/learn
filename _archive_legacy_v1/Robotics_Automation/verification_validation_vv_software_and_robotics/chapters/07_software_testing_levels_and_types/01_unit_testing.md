## Unit Testing


### Definition and Scope

Unit testing is the lowest-level testing activity in the software testing hierarchy, targeting the smallest independently testable piece of code — a **unit** — typically a single function, method, or class, in isolation from the rest of the system. The defining characteristic of unit testing is isolation: a unit is exercised with its collaborators (other classes, external systems, hardware interfaces) replaced by controlled substitutes, so that a test failure can be attributed unambiguously to the unit under test rather than to some dependency's behavior.

**Refresher:** *Test level* (unit, integration, system, acceptance) refers to the scope/granularity at which a test operates, independent of *test design technique* (black-box, white-box) or *test type* (functional, performance) — unit testing is most commonly, though not exclusively, conducted using white-box-informed test design given the tester's typical proximity to the source code.

### Test Isolation and Test Doubles

Because a unit frequently depends on other units, external systems, or hardware, unit tests substitute these dependencies with **test doubles** — a general term for any object or component used in place of a real dependency during testing. Established categories, per Gerard Meszaros's taxonomy:

- **Dummy**: an object passed to satisfy a parameter/interface requirement but never actually used or invoked during the test.
- **Stub**: provides canned/hardcoded responses to calls made during the test, with no verification of how it was called.
- **Fake**: a working but simplified implementation unsuitable for production use (e.g., an in-memory data store substituting for a real database).
- **Spy**: a stub that additionally records information about how it was called (call count, arguments received), enabling post-execution verification of interaction.
- **Mock**: pre-programmed with expectations about the calls it should receive, and capable of causing the test to fail if those expectations are not met — verification occurs as an intrinsic part of the mock's behavior rather than as a separate post-hoc assertion.

**Refresher:** *Dependency injection* is a design pattern where a unit's dependencies are supplied externally (via constructor, setter, or parameter) rather than instantiated internally by the unit itself; it is what makes substituting test doubles for real dependencies structurally possible without modifying the unit's source code for testing purposes.

#### Worked Example: Test Double for a Hardware-Dependent Unit

```c
// Unit under test: reads a temperature sensor and returns a fault code if out of range
typedef struct {
    float (*read_temperature)(void);  // dependency: injected sensor-read function
} TemperatureMonitor;

int check_temperature_fault(TemperatureMonitor *monitor, float max_safe_temp) {
    float reading = monitor->read_temperature();
    return (reading > max_safe_temp) ? FAULT_OVERTEMP : FAULT_NONE;
}
```

```c
// Test double: stub replacing the real hardware sensor read
float stub_read_temperature_high(void) { return 95.0f; }
float stub_read_temperature_normal(void) { return 25.0f; }

// Test cases
void test_check_temperature_fault_detects_overtemp(void) {
    TemperatureMonitor monitor = { .read_temperature = stub_read_temperature_high };
    assert(check_temperature_fault(&monitor, 80.0f) == FAULT_OVERTEMP);
}

void test_check_temperature_fault_normal_reading(void) {
    TemperatureMonitor monitor = { .read_temperature = stub_read_temperature_normal };
    assert(check_temperature_fault(&monitor, 80.0f) == FAULT_NONE);
}
```

The stub substitutes deterministic, controllable values for what would otherwise be a nondeterministic, hardware-dependent, and slow real sensor read — enabling fast, repeatable, isolated verification of `check_temperature_fault`'s logic alone.

```mermaid
flowchart TD
    A["Unit Under Test: check_temperature_fault"] --> B["Dependency: read_temperature function pointer"]
    B --> C["Test Double: stub_read_temperature_high returns 95.0"]
    B --> D["Test Double: stub_read_temperature_normal returns 25.0"]
    C --> E["Test asserts FAULT_OVERTEMP"]
    D --> F["Test asserts FAULT_NONE"]
```

### Unit Test Structure: Arrange-Act-Assert

The dominant structural convention for individual unit test cases is **Arrange-Act-Assert (AAA)**:

- **Arrange**: set up the unit under test, its inputs, and any required test doubles.
- **Act**: invoke the specific method/function under test.
- **Assert**: verify the actual outcome matches the expected outcome.

This structure promotes test readability and a single clear responsibility per test case, and is closely related to the older **Given-When-Then** phrasing used in behavior-driven test descriptions.

### Test Independence and Determinism

Well-formed unit tests satisfy the **FIRST** properties, a widely cited mnemonic:

- **Fast**: execute in milliseconds, enabling frequent execution (e.g., on every code change).
- **Independent**: no test's outcome depends on another test's execution or execution order; tests may run in any order or in parallel without affecting results.
- **Repeatable**: identical results across environments and repeated runs, requiring elimination of hidden dependencies on system time, network state, or filesystem state unless explicitly controlled.
- **Self-validating**: the test itself produces a clear pass/fail outcome via assertions, without requiring manual inspection of output logs.
- **Timely**: written closely in time with (ideally before, per test-driven development practice) the production code under test.

### White-Box Techniques Applied at Unit Level

**Refresher:** *Statement, branch, and MC/DC coverage* are structural coverage criteria measuring the extent to which a test suite has executed a unit's internal code structure; *equivalence partitioning* and *boundary value analysis* are black-box techniques for selecting representative input values — both apply directly at unit-test granularity, since a unit test targets a single function/method's full input domain and internal logic simultaneously.

Unit testing is the test level at which structural coverage criteria (statement, branch, MC/DC) are most directly and precisely measurable and enforceable, since the unit's control flow graph is fully accessible and unobscured by integration-level complexity.

### Test-Driven Development (TDD)

**Test-Driven Development** is a development practice (rather than a testing technique per se) structured around a short, repeated cycle:

```mermaid
flowchart LR
    A["Write a failing unit test - Red"] --> B["Write minimal code to pass the test - Green"]
    B --> C["Refactor code while keeping tests passing - Refactor"]
    C --> A
```

TDD produces unit tests as an intrinsic byproduct of the development process itself, rather than as a separate activity performed after implementation, and is credited with encouraging inherently more testable (loosely coupled, dependency-injected) unit designs, since code must be structured for isolated testability from the outset. [Inference: the specific design-quality benefits attributed to TDD are supported by practitioner experience and some empirical studies but are not universally agreed upon in the software engineering literature.]

### Unit Testing Frameworks (Representative Examples by Language)

| Language | Common Frameworks |
| --- | --- |
| C | Unity, CMocka, Ceedling |
| C++ | Google Test (gtest), Catch2 |
| Python | pytest, unittest (standard library) |
| Java | JUnit, TestNG |
| Rust | built-in `#[test]` attribute, cargo test |

Frameworks typically provide: assertion macros/functions, test discovery and execution orchestration, setup/teardown lifecycle hooks (executed before/after each test or test group), and test result reporting.

### Advantages and Limitations

**Key Points:**

- Provides the fastest feedback loop of any test level, since unit tests execute in isolation without requiring full system integration, hardware availability, or lengthy setup — critical for enabling frequent execution during active development and in continuous integration pipelines.
- Precisely localizes defects to a specific unit, substantially reducing debugging effort relative to a failure surfacing only at integration or system level.
- Cannot, by design, detect defects arising from the *interaction* between units — incorrect assumptions about a dependency's actual behavior (as opposed to its test-double behavior) are invisible to unit testing and require integration testing to expose.
- A unit test suite passing entirely provides no direct evidence about end-to-end system behavior or actual requirements satisfaction; it demonstrates only that each unit behaves as its own tests specify, which is a necessary but insufficient condition for overall system correctness.
- Test doubles that inaccurately model a dependency's real behavior (an unfaithful stub/mock) can cause unit tests to pass despite a genuine integration-level defect — a phenomenon sometimes termed **mock/stub drift**, where the test double's assumed contract diverges from the dependency's actual evolved behavior over time. [Inference: the prevalence and impact of this drift phenomenon is process- and codebase-dependent.]

### Application to Robotics Systems

- **Control algorithm logic in isolation from hardware**: unit testing validates control-loop mathematics (e.g., a PID controller's output-computation logic) using injected/stubbed sensor and actuator interfaces, entirely independent of physical hardware availability — enabling continuous verification of control logic on standard development infrastructure without a robot testbed.
- **Message/data structure validation**: unit tests validate individual message serialization, field-validation, and data-transformation functions in robotics middleware independent of the full communication stack.
- **Fault-detection logic**: individual fault-detection and threshold-comparison functions (as in the worked example) are naturally unit-tested in isolation from the sensor hardware and higher-level fault-arbitration logic, which are instead validated at integration and system levels respectively.
- **Cross-compilation/embedded target considerations**: unit tests for embedded robotics firmware are frequently executed on the host development machine (rather than target embedded hardware) using a hardware-abstraction test-double layer, trading some target-fidelity for substantially faster and more scalable test execution; target-specific behavior differences are then addressed at a later hardware-in-the-loop integration test level. [Inference: the specific tradeoff and dual-target testing strategy varies by project and embedded toolchain maturity.]

### Position Within the Testing Level Hierarchy

```mermaid
flowchart TD
    A["Unit Testing - individual functions/classes, isolated via test doubles"] --> B["Integration Testing - interactions between units/modules"]
    B --> C["System Testing - full end-to-end system behavior"]
    C --> D["Acceptance Testing - validation against user/stakeholder requirements"]
```

**Related Topics:**

- Integration Testing and Test-Double Fidelity Considerations
- Test-Driven Development and Behavior-Driven Development Practices
- Structural Coverage Criteria (Statement, Branch, MC/DC) at Unit Granularity
- Dependency Injection and Hardware Abstraction Layers for Testable Embedded Code
- Mocking Frameworks and Mock/Stub Drift Risk Management
- Continuous Integration Pipelines and Fast-Feedback Unit Test Execution