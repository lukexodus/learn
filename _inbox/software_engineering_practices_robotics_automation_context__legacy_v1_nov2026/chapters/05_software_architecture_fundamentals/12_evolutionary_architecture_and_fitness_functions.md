## Evolutionary Architecture and Fitness Functions


### Overview

An **evolutionary architecture** supports guided, incremental change across multiple dimensions. The term was popularized by Neal Ford, Rebecca Parsons, and Patrick Kua in *Building Evolutionary Architectures*. The core premise is that requirements, technologies, hardware, regulations, and business conditions change continuously, so architecture should be designed to change safely rather than to remain fixed.

Two ideas define the approach:

- **Incremental change:** the system is built and deployed in small, frequent steps, supported by continuous integration and continuous delivery.
- **Guided change:** automated, objective checks called **fitness functions** protect the architectural characteristics that matter, so the architecture does not degrade while it evolves.

A **fitness function** is any mechanism that provides an objective integrity assessment of some architectural characteristic or combination of characteristics. The term is borrowed from evolutionary computing, where a fitness function measures how close a candidate solution is to a goal.

**Key Points**

- Evolutionary architecture replaces "get it right up front" with "make change cheap and safe."
- Fitness functions turn architectural intent (latency budgets, dependency rules, safety limits) into executable, repeatable checks.
- Fitness functions are run continuously (in CI/CD, in production monitoring, in simulation), not only during design reviews.
- The approach complements evaluation methods such as ATAM: scenario-based evaluation identifies which characteristics matter, and fitness functions then guard them over time.

### Why It Matters in Robotics & Automation

Robotics and automation systems have long lifecycles and frequent change drivers:

| Change Driver | Example |
| --- | --- |
| Hardware refresh | New lidar, new compute module, new gripper vendor |
| Middleware evolution | Migration between ROS 2 distributions or DDS vendors |
| Algorithm evolution | Replacing a classical planner with a learned planner |
| Fleet growth | Scaling from 5 to 100 robots at a site |
| Regulatory change | Updated functional safety or cybersecurity requirements |
| Site variation | New layouts, floor surfaces, or workflows per customer |

Without automated guardrails, each change risks silently breaking real-time deadlines, safety behavior, or module boundaries. Fitness functions provide that guardrail.

### Core Concepts

**Architectural Characteristic (Quality Attribute)**

A property of the system beyond functionality, such as performance, safety, testability, deployability, or security. Fitness functions are defined per characteristic.

**Fitness Function**

An automated or manual check yielding an objective pass/fail or a measured value against a threshold for a characteristic.

**Architectural Quantum**

An independently deployable artifact with high functional cohesion and synchronous coupling to its dependencies. The quantum defines the boundary within which a fitness function applies and how changes propagate. In a robot fleet, a perception service, a fleet manager, and an on-robot safety controller are typically separate quanta.

**Appropriate Coupling**

Coupling that is deliberately chosen and constrained. Evolutionary architecture does not eliminate coupling; it makes coupling explicit and checkable.

**Last Responsible Moment**

Deferring an irreversible decision until enough information exists, while not delaying so long that the decision is made by default.

### Taxonomy of Fitness Functions

Fitness functions are classified along several independent axes.

| Axis | Values | Meaning |
| --- | --- | --- |
| **Scope** | Atomic / Holistic | Atomic checks one characteristic in isolation; holistic checks interactions among several |
| **Trigger** | Triggered / Continual | Triggered runs on an event (commit, build, deploy); continual runs constantly (production monitoring) |
| **Outcome** | Static / Dynamic | Static has a fixed pass criterion; dynamic's criterion depends on context (e.g., a threshold that scales with load) |
| **Proactivity** | Intentional / Emergent | Intentional is defined up front; emergent is discovered as the system evolves |
| **Automation** | Automated / Manual | Automated runs unattended; manual involves human judgment (e.g., a safety review gate) |
| **Stage** | Development / Deployment / Operations | Where in the delivery pipeline it executes |
| **Audience** | Domain-specific | Some characteristics (legal, safety, security) require specialized checks |

```mermaid
flowchart LR
    C[Architectural Characteristic] --> F[Fitness Function]
    F --> A{Scope}
    A --> AT[Atomic]
    A --> HO[Holistic]
    F --> T{Trigger}
    T --> TR[Triggered]
    T --> CO[Continual]
    F --> P{Proactivity}
    P --> IN[Intentional]
    P --> EM[Emergent]
    F --> M{Automation}
    M --> AU[Automated]
    M --> MA[Manual]
```

### The Evolutionary Architecture Feedback Loop

```mermaid
flowchart TD
    A[Identify important characteristics] --> B[Define fitness functions]
    B --> C[Automate in CI/CD and monitoring]
    C --> D[Make incremental change]
    D --> E{Fitness functions pass?}
    E -- Yes --> F[Deploy]
    E -- No --> G[Fix change or revisit architecture]
    G --> D
    F --> H[Observe production and field data]
    H --> I[Discover new or changed characteristics]
    I --> A
```

### Designing Fitness Functions: A Step-by-Step Process

1. **Identify the characteristics that matter.** Derive them from business drivers and quality attribute scenarios (for example, from an ATAM utility tree).
2. **State each as an objective, measurable criterion.** "Control loop stays fast" becomes "99.9th percentile control loop period jitter is under 200 microseconds on the target hardware."
3. **Choose where it runs.** Unit-level, integration-level, hardware-in-the-loop, simulation, or production.
4. **Decide the trigger.** Every commit, nightly, pre-release, or continuous.
5. **Automate and gate.** Wire into the pipeline so failure blocks or flags the change.
6. **Review periodically.** Thresholds and the set of functions should themselves evolve.

### Example Fitness Functions by Characteristic

#### Modularity and Dependency Structure

**Example: dependency rule test (Python, using `ast`)**

This test enforces that the hardware-abstraction layer does not import from the application layer.

```python
import ast
import pathlib

FORBIDDEN = {
    "robot.hal": {"robot.app", "robot.planning"},
}

def imports_of(path: pathlib.Path) -> set[str]:
    tree = ast.parse(path.read_text())
    found = set()
    for node in ast.walk(tree):
        if isinstance(node, ast.Import):
            found.update(alias.name for alias in node.names)
        elif isinstance(node, ast.ImportFrom) and node.module:
            found.add(node.module)
    return found

def test_hal_does_not_depend_on_upper_layers():
    violations = []
    for package, banned in FORBIDDEN.items():
        package_dir = pathlib.Path(package.replace(".", "/"))
        for py_file in package_dir.rglob("*.py"):
            for imp in imports_of(py_file):
                if any(imp == b or imp.startswith(b + ".") for b in banned):
                    violations.append((str(py_file), imp))
    assert not violations, f"Layer violations: {violations}"
```

Dedicated tools exist for the same purpose in other ecosystems, such as ArchUnit (Java), NetArchTest (.NET), and import-linter (Python). Tool capabilities vary by version.

#### Cyclic Dependency Detection

```python
import networkx as nx

def test_no_cycles_between_modules(dependency_edges):
    """dependency_edges: iterable of (module_a, module_b) meaning a -> b."""
    graph = nx.DiGraph(dependency_edges)
    cycles = list(nx.simple_cycles(graph))
    assert not cycles, f"Dependency cycles found: {cycles}"
```

#### Performance and Real-Time Behavior

**Example: latency budget check in a benchmark harness**

```python
import statistics

LATENCY_BUDGET_MS = 50.0

def test_planning_latency_budget(run_planner_benchmark):
    samples_ms = run_planner_benchmark(iterations=500)
    p99 = statistics.quantiles(samples_ms, n=100)[98]
    assert p99 <= LATENCY_BUDGET_MS, (
        f"p99 planning latency {p99:.1f} ms exceeds {LATENCY_BUDGET_MS} ms"
    )
```

Results depend on hardware, operating system scheduling, and load, so the benchmark should run on the target platform (or a representative one) with a consistent configuration. Shared CI runners often produce noisy timings.

#### Availability and Fault Tolerance

**Example: fault-injection fitness function (pseudocode-style Python)**

```python
def test_safe_hold_when_vision_node_crashes(sim, supervisor):
    sim.start_pick_and_place_cycle()
    sim.wait_until(lambda: sim.arm.is_moving())

    sim.kill_process("vision_node")

    assert sim.wait_until(lambda: sim.arm.state == "HOLD", timeout_s=0.5)
    assert sim.arm.max_speed_since_fault() <= sim.limits.safe_hold_speed

    sim.restart_process("vision_node")
    assert sim.wait_until(lambda: sim.arm.state == "READY", timeout_s=5.0)
```

#### Interface and Contract Stability

**Example: message schema compatibility check**

```python
def test_message_schema_is_backward_compatible(old_schema, new_schema):
    old_fields = {f.name: f.type for f in old_schema.fields}
    new_fields = {f.name: f.type for f in new_schema.fields}
    for name, ftype in old_fields.items():
        assert name in new_fields, f"Field removed: {name}"
        assert new_fields[name] == ftype, f"Field type changed: {name}"
```

Consumer-driven contract testing (for example, with Pact) is a related, widely used technique for service boundaries.

#### Security

**Example: dependency vulnerability gate (CI step)**

```yaml
- name: Dependency audit
  run: pip-audit --strict
```

Whether a given scanner catches a particular vulnerability depends on its vulnerability database and version.

#### Deployability and Build Health

**Example: build-time and artifact-size budgets**

```yaml
- name: Enforce firmware image size budget
  run: |
    SIZE=$(stat -c%s build/firmware.bin)
    LIMIT=$((8 * 1024 * 1024))
    test "$SIZE" -le "$LIMIT" || { echo "Image $SIZE exceeds $LIMIT"; exit 1; }
```

### Holistic Fitness Functions

Some characteristics conflict, so checking them independently gives a misleading picture. A holistic fitness function evaluates them together.

**Example: throughput while respecting safety limits (simulation)**

```python
def test_throughput_with_safety_constraints(fleet_sim):
    result = fleet_sim.run(robots=50, duration_s=3600, inject_human_crossings=True)

    assert result.picks_per_hour >= 1200
    assert result.safety_stop_violations == 0
    assert result.min_human_clearance_m >= 0.5
```

Here, optimizing only for `picks_per_hour` could hide unsafe behavior. The combined assertion prevents throughput gains from silently trading away safety.

### Fitness Functions Across the Delivery Pipeline

| Stage | Example Checks | Typical Cost |
| --- | --- | --- |
| **Commit / pre-merge** | Static analysis, dependency rules, unit tests, schema compatibility | Seconds to minutes |
| **Integration** | Contract tests, message-rate tests, container startup checks | Minutes |
| **Simulation** | Fleet-scale scenarios, fault injection, safety scenarios | Minutes to hours |
| **Hardware-in-the-loop (HIL)** | Real-time jitter, sensor timing, actuator response | Hours; needs lab hardware |
| **Pre-release** | Soak tests, regression suites, security scans, regulatory evidence checks | Hours to days |
| **Production / field** | Latency dashboards, error budgets, watchdog trip rates, OTA rollout health | Continuous |

```mermaid
flowchart LR
    A[Commit] --> B[Static and dependency checks]
    B --> C[Unit and contract tests]
    C --> D[Simulation scenarios]
    D --> E[Hardware-in-the-loop]
    E --> F[Staged rollout]
    F --> G[Field telemetry fitness functions]
    G -. feedback .-> A
```

### Continual Fitness Functions in Production

A continual function monitors live behavior and alerts or reacts automatically.

**Example: field telemetry rule (Prometheus-style alert)**

```yaml
groups:
  - name: robot-fitness
    rules:
      - alert: ControlLoopJitterHigh
        expr: histogram_quantile(0.999, rate(control_loop_jitter_us_bucket[5m])) > 200
        for: 10m
        labels:
          severity: page
        annotations:
          summary: "Control loop p99.9 jitter above 200 us"
```

Chaos-style experiments (deliberately injecting failures such as network partitions or node kills) act as continual or triggered fitness functions for resilience. For physical robots, run them in simulation or in controlled test cells first, and only under a safety-reviewed procedure.

### Enabling Practices for Evolutionary Architecture

| Practice | Contribution |
| --- | --- |
| **Continuous integration / delivery** | Small, frequent, verified changes |
| **Automated testing at multiple levels** | Fast feedback on regressions |
| **Infrastructure as code and reproducible builds** | Consistent environments, including robot images |
| **Feature flags and staged rollouts** | Decouple deployment from release; limit blast radius on fleets |
| **Over-the-air (OTA) update pipeline** | Ability to evolve deployed hardware safely, with rollback |
| **Simulation and digital twins** | Cheap, safe execution of scenario-based fitness functions |
| **Observability** | Metrics, logs, and traces feeding continual fitness functions |
| **Architecture Decision Records** | Capture why a decision was made and which function guards it |

### Architectural Patterns That Support Evolvability

- **Layered architecture with a hardware abstraction layer:** swap sensors and actuators behind stable interfaces.
- **Ports and adapters (hexagonal architecture):** isolate domain logic from middleware and drivers.
- **Plugin architecture:** add capabilities (new planners, new perception models) without modifying the core.
- **Publish/subscribe messaging with versioned schemas:** decouple producers and consumers.
- **Strangler fig pattern:** incrementally replace a legacy component by routing behavior to a new implementation piece by piece.
- **Anti-corruption layer:** shield new code from a legacy or vendor model.
- **Safety supervisor pattern:** keep safety-critical behavior in an isolated, rarely changing component whose fitness functions are strict.

**Example: strangler fig migration of a motion planner**

```python
class PlannerRouter:
    """Routes requests to the legacy or new planner during migration."""

    def __init__(self, legacy, modern, rollout_fraction, rng):
        self.legacy = legacy
        self.modern = modern
        self.rollout_fraction = rollout_fraction
        self.rng = rng

    def plan(self, request):
        use_modern = self.rng.random() < self.rollout_fraction
        planner = self.modern if use_modern else self.legacy
        return planner.plan(request)
```

Paired with a fitness function comparing plan quality and latency between the two implementations, the rollout fraction can be raised only while the new planner meets the criteria.

### Fitness Function Governance

Because fitness functions encode architectural decisions, they need lightweight governance:

| Concern | Practice |
| --- | --- |
| **Ownership** | Each function has a named owning team |
| **Traceability** | Link each function to the characteristic and business driver it protects |
| **Threshold changes** | Changes to thresholds go through review, ideally recorded as an ADR |
| **Flakiness** | Track false-failure rates; quarantine or fix unstable functions |
| **Cost** | Balance execution cost against value; run expensive functions less often |
| **Retirement** | Remove functions whose characteristics no longer matter |

**Example: fitness function registry (YAML)**

```yaml
fitness_functions:
  - id: FF-PERF-001
    characteristic: performance
    description: Planner p99 latency under 50 ms
    scope: atomic
    trigger: triggered
    stage: integration
    owner: planning-team
    threshold: 50 ms
    linked_adr: ADR-021
  - id: FF-SAFE-004
    characteristic: safety
    description: Safe hold within 500 ms of perception fault
    scope: holistic
    trigger: triggered
    stage: simulation
    owner: safety-team
    threshold: 500 ms
    linked_adr: ADR-014
```

### Relationship to ATAM and Other Evaluation Methods

| Aspect | ATAM | Fitness Functions |
| --- | --- | --- |
| **Nature** | Human-facilitated, scenario-based workshop | Automated, executable checks |
| **Timing** | Periodic, at milestones | Continuous |
| **Output** | Risks, sensitivity points, tradeoff points, risk themes | Pass/fail or measured values |
| **Strength** | Surfaces unknown tradeoffs and aligns stakeholders | Prevents regression and drift cheaply |
| **Limitation** | Costly to repeat often | Only checks what has been defined |

The two are complementary: ATAM discovers which characteristics and scenarios deserve protection, and fitness functions keep those decisions enforced as the code changes.

### Common Pitfalls and Anti-Patterns

**Key Points**

- **Metric worship:** optimizing the measured value while the underlying characteristic degrades (for example, gaming a coverage number).
- **Too many functions:** an unmaintainable suite that teams learn to ignore. Prioritize the characteristics that matter most.
- **Flaky, noisy checks:** timing-based tests on shared infrastructure erode trust. Use representative hardware or statistical thresholds.
- **Static thresholds forever:** thresholds should be revisited as requirements change.
- **Ignoring the human and manual side:** some characteristics (regulatory compliance, safety case review) need manual or hybrid functions.
- **No feedback path:** functions that fail without anyone owning the response provide no value.
- **Checking only in CI:** characteristics like real-time behavior and fleet-scale behavior often require simulation, HIL, or field telemetry.
- **Over-engineering for change that never comes:** evolvability has a cost; invest where change is likely and where failure is expensive.

### Worked Example: Evolving a Robot Perception Stack

**Scenario:** A team wants to replace a classical object detector with a neural-network-based detector on deployed pick-and-place robots without degrading cycle time or safety.

**Step 1: Identify characteristics**

- Performance: detection-to-plan latency
- Accuracy: pick success rate
- Availability: graceful degradation if the detector fails
- Modularity: detector replaceable behind an interface

**Step 2: Define fitness functions**

| ID | Characteristic | Function | Stage |
| --- | --- | --- | --- |
| FF-1 | Modularity | Only the `Detector` interface is imported by the planner | Commit |
| FF-2 | Performance | p99 inference latency under 40 ms on target compute | HIL |
| FF-3 | Accuracy | Pick success rate at least the baseline on a fixed simulated dataset | Simulation |
| FF-4 | Availability | Detector fault leads to safe hold within 500 ms | Simulation |
| FF-5 | Production | Field pick success rate stays within tolerance during staged rollout | Continual |

**Step 3: Roll out incrementally**

```mermaid
flowchart TD
    A[Implement Detector interface] --> B[Add NN detector adapter]
    B --> C{FF-1 to FF-4 pass?}
    C -- No --> D[Iterate on model or integration]
    D --> B
    C -- Yes --> E[Canary: 5 percent of robots]
    E --> F{FF-5 within tolerance?}
    F -- No --> G[Rollback via OTA]
    F -- Yes --> H[Expand to 25, then 100 percent]
```

**Step 4: Record the decision**

```markdown
# ADR-030: Replace Classical Detector with Neural Detector

Status: Accepted
Context: Improve pick success on cluttered bins while preserving cycle time.
Decision: Introduce a Detector interface; roll out the NN adapter via canary.
Guarded by: FF-1 through FF-5.
Consequences:
- Requires GPU-capable compute on target robots.
- Latency and accuracy thresholds must be re-validated on each model update.
```

### Measuring Evolvability

Teams sometimes track indicators of how easily the architecture accepts change. These are heuristics, and their usefulness depends on team context.

| Indicator | Interpretation |
| --- | --- |
| Lead time for changes | Time from commit to deployed change |
| Change failure rate | Fraction of deployments causing incidents or rollbacks |
| Mean time to restore | Recovery speed after a failed change |
| Coupling metrics (afferent/efferent coupling, instability) | Structural sensitivity to change |
| Fitness function pass rate and flakiness | Health of the guardrail suite |

The DORA delivery metrics (deployment frequency, lead time, change failure rate, time to restore) are commonly used for the first three.

### Conclusion

Evolutionary architecture treats change as the normal condition and uses fitness functions as executable architectural intent. In robotics and automation, where hardware, algorithms, fleets, and regulations all shift over long lifetimes, automated guardrails across commit-time checks, simulation, hardware-in-the-loop, and field telemetry let teams change systems incrementally without silently eroding performance, safety, or modularity. The practical path is to start with a small set of high-value fitness functions tied to real business drivers, automate them, govern them, and let the set grow as the system and its environment evolve.

**Related Topics**

- Architecture Tradeoff Analysis Method (ATAM)
- Quality Attribute Scenarios and Utility Trees
- Architecture Decision Records (ADRs)
- Architectural Quanta and Connascence
- Strangler Fig and Branch by Abstraction Patterns
- Continuous Delivery and OTA Update Pipelines for Robots
- Hardware-in-the-Loop and Simulation-Based Testing
- Consumer-Driven Contract Testing
- Chaos Engineering and Fault Injection
- Observability and Telemetry for Fleet Monitoring