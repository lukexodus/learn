## Testing Challenges in Cyber Physical Systems


### Overview

A **cyber-physical system (CPS)** tightly integrates computation, networking, and physical processes. Software senses the physical world through sensors, decides, and acts on it through actuators, and the physical world responds according to its own dynamics. Robots, CNC machines, automated guided vehicles, process-control plants, drones, robotic arms, and automated production lines are all CPS.

Testing a CPS is harder than testing conventional software because correctness depends on **software, hardware, physics, timing, and the environment together**. A program that is logically correct can still fail because of sensor noise, actuator lag, a missed deadline, a miscalibrated rig, or an unmodeled disturbance. Failures can also cause physical harm or damage, which limits how freely the system can be exercised.

**Key Points**

- CPS testing must cover **continuous dynamics** (differential equations, noise, disturbances) and **discrete logic** (state machines, mode switching) together. This combination is called a *hybrid system*.
- **Time is a first-class correctness property.** A correct answer delivered late can be a failure.
- The **environment is part of the system under test.** It is open-ended, only partly observable, and cannot be fully enumerated.
- Real hardware is **expensive, slow, scarce, and risky** to test on. Simulation is cheap and safe but approximate.
- The **test oracle problem** is severe. Correct behavior is usually a tolerance band, a property, or a statistical criterion, not a single expected value.
- Evidence from one level (simulation, bench, field) does not automatically transfer to another. The **sim-to-real gap** must be managed explicitly.
- Safety-relevant CPS require testing to be systematic, traceable, and tied to a hazard analysis, not only to functional requirements.

### Terminology

| Term | Definition |
| --- | --- |
| **Cyber-physical system (CPS)** | A system in which computational elements control and are affected by physical processes |
| **Plant** | The physical process or device being controlled |
| **Hybrid system** | A system combining continuous dynamics with discrete mode transitions |
| **Operational design domain (ODD)** | The set of conditions (environment, speed, payload, lighting, and so on) in which the system is intended to operate |
| **Model-in-the-loop (MIL)** | Control model tested against a plant model, usually in a modeling environment |
| **Software-in-the-loop (SIL)** | Production control code tested against a plant model |
| **Processor-in-the-loop (PIL)** | Production code running on target processor (or emulator) against a plant model |
| **Hardware-in-the-loop (HIL)** | Real controller hardware tested against a real-time simulated plant and I/O |
| **Real-time factor (RTF)** | Ratio of simulated time to wall-clock time ($\text{RTF} = t_{sim}/t_{wall}$) |
| **Sim-to-real gap** | Difference in behavior between simulated and physical systems |
| **Falsification** | Searching for inputs or scenarios that violate a specification |
| **Fault injection** | Deliberately introducing faults to verify detection and handling |
| **Worst-case execution time (WCET)** | Upper bound on a task's execution time on given hardware |

### Overview of the Challenge Landscape

```mermaid
mindmap
  root((CPS Testing Challenges))
    Physical world
      Sensor noise and drift
      Actuator dynamics and wear
      Environmental variability
      Safety of test execution
    Timing
      Hard and soft deadlines
      Jitter and latency
      Clock synchronization
      Scheduling interference
    Complexity
      Hybrid continuous-discrete behavior
      Concurrency and distribution
      Huge input space
      Emergent behavior
    Verification
      Test oracle problem
      Coverage definition
      Reproducibility
      Rare events
    Infrastructure
      Simulation fidelity
      Hardware availability
      HIL rig cost and calibration
      Data volume
    Assurance
      Safety and standards
      Traceability
      Regression across hardware revisions
      Security interactions
```

### Challenge 1: The Physical World Is Noisy, Continuous, and Variable

#### Sensor Uncertainty

Sensors never report the true state. A measurement can be modeled as:

$$y(t) = x(t) + b(t) + n(t)$$

where $x(t)$ is the true value, $b(t)$ is a bias or drift term, and $n(t)$ is noise. Real sensors also exhibit quantization, saturation, latency, dropouts, and temperature or lighting dependence.

**Testing consequences**

- An exact-equality assertion on a sensor-derived value is almost always wrong.
- Tests need tolerance bands derived from the measured noise characteristics of the specific sensor (or a justified model).
- Code must be tested against degraded input: NaN readings, stuck-at values, spikes, dropouts, and delayed samples.
- Perception components (cameras, LiDAR, radar) are sensitive to lighting, weather, reflectivity, and clutter that are difficult to cover exhaustively.

#### Actuator Behavior

Actuators have finite bandwidth, saturation, backlash, friction, deadband, and wear. A commanded value is not an achieved value. Behavior changes with load, temperature, supply voltage, and age.

**Testing consequences**

- The same command can produce different motion on two units of the same model, or on one unit at two points in its life.
- Tests should check **achieved response metrics** (rise time, overshoot, settling time, tracking error) against requirements, not only commanded values.
- Limit and fault behavior (stall, over-current, end-stop contact) must be tested, and these cases can damage hardware.

#### Environmental Variability

The environment contributes friction, slope, payload, lighting, temperature, electromagnetic interference, people, and other machines. It cannot be fully specified up front. Two runs of the "same" test on a physical rig differ in small ways that can matter.

#### Physical Safety During Testing

Testing a robot can injure people or destroy equipment, particularly when the software under test is not yet trustworthy. Practices include:

- Running early tests in simulation or in a **safety cage** with an independent emergency stop.
- Using **reduced speed, force, or power limits** during early physical trials.
- Enforcing hardware-level interlocks that do not depend on the software under test.
- Defining abort criteria and a safe state for every test procedure.

### Challenge 2: Time Is a Correctness Property

In a CPS, **when** an output occurs matters as much as **what** it is. A control loop with sample period $T_s$ must complete sensing, computation, and actuation within a bounded latency to preserve stability.

For a periodic task with period $T$, deadline $D$, and worst-case execution time $C$, a simple necessary schedulability condition for a set of $n$ periodic tasks on a single processor is total utilization not exceeding 1:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le 1$$

Whether this is also sufficient depends on the scheduling policy and task model. For fixed-priority rate-monotonic scheduling, the classic Liu and Layland utilization bound is a sufficient (but not necessary) condition:

$$U \le n\left(2^{1/n} - 1\right)$$

These are analysis tools, not substitutes for testing. They rely on accurate WCET figures, which are hard to obtain.

#### Timing Properties to Test

| Property | Description | Typical Test Approach |
| --- | --- | --- |
| **End-to-end latency** | Delay from physical stimulus to actuation | Timestamp at sensor interface and actuator output; analyze the distribution |
| **Jitter** | Variation in period or latency | Measure period between samples; check maximum deviation |
| **Deadline misses** | Tasks that complete after their deadline | Count misses under load and in worst-case scenarios |
| **Throughput** | Messages or frames processed per second | Sustained-load tests |
| **Synchronization** | Alignment of timestamps across sensors and nodes | Cross-check clock offsets; inject clock drift |
| **Timeout behavior** | Response to missing or late data | Delay or drop messages and observe reaction |

#### Why Timing Is Hard to Test

- **Average hides the tail.** A mean latency of 2 ms can coexist with rare 50 ms spikes. Evaluate high percentiles and the maximum, and log every deadline miss.
- **Measurement perturbs the system.** Heavy logging, debuggers, and instrumentation change timing. Prefer low-overhead tracing or hardware-assisted timestamping where possible.
- **Hardware dependence.** Timing on a development machine does not predict timing on the target processor, with its cache, interrupts, and bus contention.
- **Interference.** Other tasks, garbage collection, kernel preemption, interrupts, and network traffic all add jitter.
- **Rare interleavings.** Concurrency bugs (races, priority inversion, deadlocks) may appear once in millions of cycles.

```python
import numpy as np

def check_loop_timing(timestamps_s, nominal_period_s, max_jitter_s, max_miss_fraction=0.0):
    """Verify a periodic loop's timing from recorded timestamps (seconds)."""
    t = np.asarray(timestamps_s)
    periods = np.diff(t)
    deviation = np.abs(periods - nominal_period_s)

    report = {
        "samples": len(periods),
        "mean_period": float(periods.mean()),
        "p99_deviation": float(np.percentile(deviation, 99)),
        "max_deviation": float(deviation.max()),
        "misses": int(np.sum(deviation > max_jitter_s)),
    }
    miss_fraction = report["misses"] / max(1, report["samples"])
    assert miss_fraction <= max_miss_fraction, f"timing violated: {report}"
    return report
```

**Note:** on a general-purpose operating system without real-time guarantees, timing tests are statistical and results depend on machine load. Treat such checks as indicators, and perform authoritative timing verification on the real target with a real-time configuration [Inference].

### Challenge 3: Hybrid Behavior and Enormous State Spaces

CPS combine **continuous state** (position, velocity, temperature) with **discrete state** (operating mode, fault status, task phase). Behavior changes at mode switches (for example, from "approach" to "grasp" to "retract"), and subtle bugs live at the transitions.

- The continuous state space is uncountably large, so exhaustive testing is impossible. Two nearby inputs can produce very different outcomes near a mode boundary.
- **Emergent behavior** arises from interacting subsystems (a navigation stack, a manipulator, a safety scanner, a fleet manager) in ways that no single component test reveals.
- **Combinatorial explosion** grows with the number of parameters, modes, and environmental factors. A scenario defined by $k$ parameters, each with $m$ levels, has $m^k$ combinations.

For example, 8 parameters with 5 levels each gives $5^8 = 390{,}625$ combinations, which is already too many to run on physical hardware.

**Mitigations**

- **Combinatorial (pairwise or t-way) testing** to cover parameter interactions with far fewer cases.
- **Boundary-focused testing** around mode switches, limits, and thresholds.
- **Scenario-based testing** with curated named scenarios, plus randomized or search-based exploration around them.
- **Model-based testing**, generating tests from state-machine or hybrid models of the intended behavior.
- **Layered testing**, where each level targets what it observes best (see below).

### Challenge 4: The Test Oracle Problem

For many CPS outputs there is no single correct answer. A path planner may return many valid paths, a perception system outputs probabilistic detections, and a controller's response is judged against a performance envelope.

**Oracle strategies for CPS**

| Strategy | Example |
| --- | --- |
| **Tolerance bands** | Joint angle within 0.5° of the target |
| **Requirement-derived metrics** | Overshoot at most 10%, settling time at most 0.5 s |
| **Invariants** | Commanded velocity never exceeds the safety limit; the robot never enters a keep-out zone |
| **Metamorphic relations** | Translating the whole scenario leaves the tracking error unchanged |
| **Reference model comparison** | Observed response compared with a validated plant model |
| **Statistical acceptance** | Grasp success rate lower confidence bound at least 90% over 200 trials |
| **Runtime monitors** | Formal temporal-logic properties checked on recorded traces |

#### Specifying Properties Over Time

Requirements on CPS are often temporal. Temporal logics such as **Signal Temporal Logic (STL)** express properties over continuous signals. A requirement like "if the obstacle distance falls below 0.5 m, the speed must be below 0.2 m/s within 0.3 s, and remain so while the obstacle is present" can be written in STL-style form:

$$\mathbf{G}\big( (d < 0.5) \Rightarrow \mathbf{F}_{[0,\,0.3]}\,\mathbf{G}_{[0,\,\tau]}\,(v < 0.2) \big)$$

Here $\mathbf{G}$ means "always" and $\mathbf{F}_{[a,b]}$ means "eventually within $[a,b]$". The exact formalization depends on the chosen logic and tool; the formula above is a schematic illustration.

STL admits a **robustness** measure, a real number whose sign indicates satisfaction (positive) or violation (negative) and whose magnitude indicates how far the trace is from the boundary. This enables **falsification**, in which an optimizer searches for scenarios that minimize robustness to find violations.

```python
import numpy as np

def check_slowdown_requirement(t, distance, speed, d_thresh=0.5, v_limit=0.2, reaction=0.3):
    """Simplified trace check: whenever distance < d_thresh, speed must be
    below v_limit within `reaction` seconds of the first violation of the
    distance condition, and stay below while the condition holds."""
    t, distance, speed = map(np.asarray, (t, distance, speed))
    close = distance < d_thresh
    i = 0
    while i < len(t):
        if close[i]:
            start = t[i]
            j = i
            while j < len(t) and close[j]:
                if t[j] - start >= reaction and speed[j] >= v_limit:
                    return False, f"speed {speed[j]:.2f} m/s too high at t={t[j]:.2f}s"
                j += 1
            i = j
        else:
            i += 1
    return True, "requirement satisfied"
```

Because this implementation is a hand-rolled approximation, use a dedicated trace-checking or STL library for production verification and validate it against hand-checked traces.

### Challenge 5: Reproducibility

Re-running a physical test rarely recreates identical conditions: sensor noise differs, the battery sags, surfaces wear, temperature shifts, and humans move differently. Software nondeterminism (thread scheduling, unseeded random numbers, dependence on wall-clock time) adds more variation. The result is **flaky tests** and **non-repeatable failures**.

**Mitigations**

- **Record everything.** Log inputs, sensor data, timestamps, configuration, firmware and software versions, calibration state, random seeds, and environmental conditions.
- **Record and replay.** Replay recorded sensor streams into the software with a controllable clock to reproduce a failure deterministically (software side only; physical effects are not replayed).
- **Deterministic simulation.** Fix the physics step size and solver settings, seed random sources, and use lockstep simulation (the test advances simulation time) rather than real-time simulation.
- **Control the clock.** Inject time sources so timing logic can be tested without sleeping.
- **Characterize the rig.** Run baseline and calibration checks before test campaigns to separate rig problems from software problems.
- **Statistical framing.** For inherently variable behavior, use repeated trials with an acceptance criterion rather than a single pass or fail.

### Challenge 6: Simulation Fidelity and the Sim-to-Real Gap

Simulation is indispensable: it is cheap, safe, fast (if RTF is above 1), parallelizable, and allows rare or dangerous scenarios. But every simulator is a model, and models omit or simplify physics.

#### Common Sources of the Gap

| Source | Examples |
| --- | --- |
| **Dynamics** | Friction, contact, compliance, backlash, and flexible bodies are simplified |
| **Actuators** | Idealized motors; missing saturation, thermal limits, and communication delay |
| **Sensors** | Noiseless or too-Gaussian noise; missing artifacts such as glare, multipath, motion blur, rolling shutter |
| **Environment** | Clean geometry, perfect lighting, no wear or dirt |
| **Timing** | No real scheduling jitter, bus contention, or network delay |
| **Solver artifacts** | Step-size dependence, numerical instability, non-determinism across platforms |
| **Parameter error** | Wrong mass, inertia, friction, or latency values |

#### Strategies for Managing the Gap

- **Validate the model.** Compare simulated and measured responses on the same inputs (system identification), and quantify the error rather than assuming fidelity.
- **Randomize parameters (domain randomization).** Vary mass, friction, sensor noise, and latency across simulated runs to test robustness to model uncertainty.
- **Model the interfaces.** Include sensor and actuator models, latency, and quantization in the simulation, not only ideal physics.
- **Use fidelity appropriate to the question.** A simple model may suffice for logic checks; a high-fidelity model or real hardware is needed for contact-rich or timing-critical behavior.
- **Treat simulation results as evidence of a bounded kind.** A pass in simulation shows the software handles the modeled conditions, not that the physical system is safe.
- **Close the loop with field data.** Use failures observed on hardware to refine the simulator and to add regression scenarios.

### Challenge 7: Test Levels, Infrastructure, and Cost

#### The Test Level Ladder

```mermaid
flowchart LR
    A[Unit tests<br/>host, fast] --> B[MIL<br/>model + plant model]
    B --> C[SIL<br/>production code + plant model]
    C --> D[PIL<br/>target processor + plant model]
    D --> E[HIL<br/>real controller + simulated plant]
    E --> F[Bench / rig<br/>real plant, controlled setting]
    F --> G[Field / pilot<br/>real environment, limited exposure]
    style A fill:#e8f5e9,stroke:#2e7d32
    style G fill:#ffebee,stroke:#c62828
```

| Level | Fidelity | Speed | Cost per Test | Risk | Best For |
| --- | --- | --- | --- | --- | --- |
| **Unit** | Low | Very fast | Very low | None | Logic, math, state machines |
| **MIL / SIL** | Low to medium | Fast (often above real time) | Low | None | Control algorithm behavior, scenario coverage, large parameter sweeps |
| **PIL** | Medium | Medium | Medium | Low | Compiler, numeric, and target-specific effects |
| **HIL** | High for I/O and timing | Real time | High | Low | Timing, drivers, fault injection, safety functions |
| **Bench / rig** | High | Real time or slower | High | Medium | Real dynamics, calibration, wear |
| **Field** | Highest | Slowest | Highest | Highest | Environmental validation, acceptance, long-duration reliability |

A common principle is to **push as many tests as possible down the ladder** while ensuring that each level is used for what it uniquely reveals. Failures found late are costly, so earlier levels aim to catch most defects, and later levels confirm that the model assumptions hold.

#### Infrastructure Challenges

- **Limited hardware.** Robots and rigs are few; tests queue and block each other. Use reservation and scheduling, and run the maximum possible in simulation.
- **Rig health.** HIL rigs need calibration, maintenance, and consumable replacement. An unhealthy rig produces false failures that look like software bugs.
- **Setup and reset time.** Returning a physical system to a known starting state (homing, charging, repositioning objects) dominates test duration.
- **Heterogeneous hardware.** Different robot revisions, firmware, sensors, and payloads multiply the test matrix.
- **Data volume.** Sensor recordings (cameras, point clouds) reach gigabytes per minute. Storage, transfer, indexing, and retention need planning.
- **Toolchain diversity.** Simulators, middleware, vendor tools, and proprietary protocols complicate automation and CI integration.
- **CI integration.** Pipelines must separate fast hermetic tests (blocking) from slow hardware tests (scheduled or on-demand) with clear reporting of infrastructure failures versus software failures.

### Challenge 8: Coverage and Rare Events

Traditional code coverage (statement, branch) is necessary but far from sufficient for a CPS. It measures what code ran, not what situations were handled.

**Useful coverage notions for CPS**

| Coverage Notion | Question It Answers |
| --- | --- |
| **Requirement coverage** | Is every requirement exercised by at least one test with a meaningful oracle? |
| **Scenario / ODD coverage** | How much of the intended operating domain has been exercised (speeds, lighting, payloads, layouts)? |
| **State and mode coverage** | Were all modes and transitions visited, including degraded and fault modes? |
| **Fault coverage** | Which hardware and communication faults were injected, and was each handled correctly? |
| **Input-space coverage** | Do tests span the ranges and boundaries of continuous inputs? |
| **Hazard coverage** | Is each identified hazard linked to tests showing the mitigation works? |

#### Rare and Safety-Critical Events

Dangerous situations are rare in normal operation, so random testing seldom finds them. If a failure condition occurs with probability $p$ per operating hour, the expected exposure needed to see it once is about $1/p$ hours. Demonstrating a very low failure rate by testing alone requires prohibitive exposure.

For zero observed failures in $n$ independent trials, an approximate 95% upper confidence bound on the failure probability is given by the "rule of three":

$$p_{upper} \approx \frac{3}{n}$$

So showing $p < 10^{-6}$ with 95% confidence would take roughly three million failure-free trials, which is impractical on physical hardware. This is why high-assurance CPS combine testing with analysis, formal methods, redundancy, and defense-in-depth rather than relying on testing alone. The rule of three assumes independent, identically distributed trials, which real operation may not satisfy [Inference].

**Approaches for rare events**

- **Targeted scenario generation** from hazard analysis and incident data.
- **Search-based testing and falsification** that drives scenarios toward the requirement boundary.
- **Importance sampling** or accelerated simulation focusing on dangerous regions.
- **Fault injection** to force rare conditions on demand.
- **Field data mining** to convert real near-misses into regression scenarios.

```python
import math

def rule_of_three_upper_bound(n_trials_without_failure: int) -> float:
    """Approximate 95% upper bound on failure probability after n failure-free trials."""
    if n_trials_without_failure <= 0:
        raise ValueError("need at least one trial")
    return 3.0 / n_trials_without_failure

def trials_needed(target_p: float, confidence: float = 0.95) -> int:
    """Failure-free trials needed so that P(no failures | true rate = target_p) <= 1 - confidence."""
    return math.ceil(math.log(1 - confidence) / math.log(1 - target_p))

print(rule_of_three_upper_bound(300))      # ~0.01
print(trials_needed(1e-3))                 # ~2995
```

### Challenge 9: Fault Handling and Robustness

A CPS must behave acceptably when parts of it fail: a sensor dies, a bus drops frames, a motor stalls, a battery sags, or a human steps into the workspace. Testing the **fault-handling path** is as important as testing nominal behavior, and it is harder because faults are rare and hazardous.

#### Fault Injection Points

| Layer | Example Faults |
| --- | --- |
| **Sensor** | Stuck-at, noise burst, drift, dropout, delayed or out-of-order samples, calibration error |
| **Actuator** | Saturation, stall, reduced gain, delayed response, sign error |
| **Communication** | Message loss, duplication, corruption, latency spike, partition, wrong sequence |
| **Compute** | CPU overload, memory exhaustion, task starvation, process crash and restart |
| **Power** | Voltage sag, brownout, abrupt power loss |
| **Environment** | Obstruction, slippery surface, lighting change, human intrusion |
| **Timing** | Clock jump, drift, missed deadline |

```python
import random

class FaultySensor:
    """Wraps a sensor read function with configurable, seeded faults."""
    def __init__(self, read_fn, seed=0, dropout_p=0.0, stuck_after=None, spike_p=0.0, spike_mag=0.0):
        self._read = read_fn
        self._rng = random.Random(seed)       # seeded for reproducibility
        self.dropout_p, self.stuck_after = dropout_p, stuck_after
        self.spike_p, self.spike_mag = spike_p, spike_mag
        self._n, self._last = 0, None

    def read(self):
        self._n += 1
        if self.stuck_after is not None and self._n > self.stuck_after:
            return self._last                          # stuck-at fault
        if self._rng.random() < self.dropout_p:
            return None                                # dropout
        value = self._read()
        if self._rng.random() < self.spike_p:
            value += self.spike_mag * self._rng.choice([-1, 1])   # spike
        self._last = value
        return value
```

A test using this wrapper checks that the system detects the fault, enters a safe state within a deadline, raises the right diagnostic, and recovers correctly when the fault clears.

#### Safe-State and Degradation Behavior

Verify that each failure mode leads to a defined **safe state** (stop, hold position, retract, limp mode) within a required **fault-reaction time**, and that safety functions do not depend solely on the software being tested.

### Challenge 10: Safety, Standards, and Assurance

Many CPS operate near people or in critical processes. Assurance is therefore not only "does it work?" but "can we argue that it is acceptably safe?"

- **Hazard analysis** (for example, HAZOP, FMEA, STPA) identifies hazards, and tests must be traceable to them.
- **Domain standards** impose process and evidence requirements. Examples include functional-safety standards (the IEC 61508 family and domain derivatives), machinery and robot safety standards (such as ISO 10218 for industrial robots and ISO 13849 for safety-related control systems), and automotive standards (such as ISO 26262 and ISO 21448). The applicable set depends on the sector, region, and risk level, so confirm applicability with a qualified safety engineer [Inference].
- **Traceability** links requirements, hazards, tests, results, and configuration versions so that evidence stays valid as the system changes.
- **Independence.** Safety-relevant verification often needs independence between developers and testers, and between a safety function and the function it monitors.
- **Regression impact.** A software update, a new sensor revision, or a changed parameter can invalidate earlier evidence, so retesting scope must be decided deliberately.

### Challenge 11: Machine Learning and Adaptive Components

Learning-enabled components (perception networks, learned controllers) add further difficulties:

- **No explicit specification.** Behavior is defined by training data, so requirements are hard to state precisely.
- **Brittleness to distribution shift.** Performance can degrade sharply on inputs unlike the training data.
- **Opaque failures.** Errors are hard to explain and reproduce, and small input changes can cause large output changes.
- **Statistical oracles.** Performance is measured in aggregate (precision, recall, failure rate) with confidence bounds.
- **Test-set discipline.** Keep training, validation, and test data separate, and avoid tuning against the test set.
- **Scenario coverage.** Systematically cover the ODD (lighting, weather, object types, occlusion), including rare and adversarial cases.
- **Runtime monitoring.** Pair learned components with out-of-distribution detectors and simple, verifiable safety monitors that can override them.

### Challenge 12: Security and Cross-Domain Interactions

Networked CPS expose a security surface, and security faults are safety hazards: spoofed sensors, forged commands, and compromised update channels can cause physical harm. Testing must include **security testing** (fuzzing of protocols and parsers, authentication and authorization checks, penetration testing, update-integrity checks) in addition to functional testing. Safety and security measures can interact, for example when a security timeout interferes with a real-time deadline, so they should be analyzed together.

### A Layered Test Strategy for a CPS

```mermaid
flowchart TD
    H[Hazard analysis + requirements] --> T[Test plan with traceability]
    T --> U[Unit + property tests<br/>logic, math, state machines]
    T --> S[Simulation campaigns<br/>scenarios, randomization, falsification]
    T --> I[Integration + SIL/PIL<br/>interfaces, timing on target CPU]
    T --> HL[HIL<br/>fault injection, timing, safety functions]
    T --> R[Rig / bench<br/>real dynamics, calibration]
    T --> FD[Field trials<br/>ODD validation, reliability]
    U --> E[Evidence store]
    S --> E
    I --> E
    HL --> E
    R --> E
    FD --> E
    E --> A[Assurance case + release decision]
    FD -.field findings.-> S
    FD -.new scenarios.-> T
```

| Concern | Where It Is Best Tested |
| --- | --- |
| Algorithm correctness, state machine logic | Unit tests, property-based tests, SIL |
| Scenario breadth, parameter sweeps, rare scenarios | Simulation (SIL), with search-based generation |
| Timing, scheduling, driver behavior | PIL and HIL on the real target |
| Fault detection and safe-state reaction | HIL with fault injection; selected rig tests |
| Real dynamics, friction, wear, calibration | Bench or rig |
| Environmental robustness, operator interaction | Field or pilot trials |
| Protocol and parser robustness, security | Fuzzing and security test environments |

### Example: Test Plan Excerpt for a Mobile Manipulator

**System.** An autonomous mobile manipulator picks totes from shelves in a warehouse zone shared with people.

| Challenge | Test Activity | Oracle | Level |
| --- | --- | --- | --- |
| Sensor noise | Replay recorded LiDAR with injected dropout and spikes into the localization module | Position error stays under 0.10 m; no NaN outputs | SIL (record and replay) |
| Timing | Measure end-to-end latency from obstacle detection to velocity command under CPU load | 99th percentile at most 50 ms; zero deadline misses in 1 hour | HIL |
| Hybrid mode switching | Drive approach to grasp to retract across randomized shelf poses | Mode transitions occur only in permitted order; no collision | Simulation with domain randomization |
| Fault handling | Cut the safety scanner signal during motion | Robot reaches safe stop within the specified reaction time | HIL, then rig with safety cage |
| Sim-to-real gap | Compare simulated and measured stopping distance at several payloads | Simulated distance within the agreed error band of the measurement | Rig |
| Rare events | Falsification search over person-crossing scenarios | No violation of the minimum-separation requirement; robustness margin recorded | Simulation |
| Reproducibility | Run each scenario with fixed seeds; archive configuration and logs | Same seed reproduces the same simulated outcome | Simulation CI |
| ML perception | Evaluate on a held-out dataset spanning lighting and occlusion conditions | Recall lower confidence bound at least the required level | Offline evaluation, then field |

### Practical Guidelines

1. **Start from hazards and requirements.** Derive tests from what could go wrong, not only from what the software does.
2. **Design for testability.** Provide seams for clocks, sensors, actuators, and communication so components can be tested with doubles and fault injection.
3. **Separate logic from I/O.** Pure decision logic runs fast on a host. Thin hardware layers are tested on target or in HIL.
4. **Make simulation deterministic and quantify its error.** Fix seeds and step size, and validate against hardware.
5. **Prefer properties and metrics over exact values.** Use tolerance bands, invariants, metamorphic relations, and statistical acceptance.
6. **Test time explicitly.** Measure distributions and tails, on the real target when timing matters.
7. **Inject faults routinely.** Treat fault handling as a first-class feature with its own tests.
8. **Record richly.** Capture inputs, versions, seeds, and conditions to make every failure investigable.
9. **Manage hardware as shared infrastructure.** Schedule it, calibrate it, monitor its health, and separate rig failures from software failures.
10. **Close the loop.** Feed field failures back into simulation scenarios and regression suites.
11. **Be honest about residual risk.** Document what was not tested, what assumptions the evidence depends on, and what monitoring remains at runtime.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Trusting simulation results without model validation | False confidence; failures appear on hardware | Validate and bound the sim-to-real error; randomize parameters |
| Asserting exact equality on physical quantities | Spurious, flaky failures | Tolerance bands based on measured noise |
| Reporting mean latency only | Missed tail-latency and deadline problems | Track percentiles, maximum, and miss counts |
| Testing only nominal behavior | Fault handling untested until a real incident | Systematic fault injection and degraded-mode tests |
| Treating code coverage as sufficient | Unexercised situations remain | Add scenario, mode, fault, and hazard coverage |
| Unrecorded test conditions | Non-reproducible failures | Log versions, seeds, calibration, and environment |
| Ignoring rig health | Hardware faults blamed on software | Precondition checks, calibration schedules, per-rig failure tracking |
| Running risky tests with only software safeguards | Injury or damage if the software misbehaves | Independent hardware e-stop, cages, reduced limits |
| Late hardware testing only | Defects found at high cost | Shift tests down the level ladder; use SIL and HIL early |
| Assuming earlier evidence survives changes | Invalid assurance after updates | Traceability and change-impact analysis |
| Reusing the ML test set for tuning | Optimistic performance estimates | Strict dataset separation and fresh evaluation data |

**Note:** Numeric thresholds, confidence bounds, formulas, and standards references in this material are illustrative starting points. Applicable values, standards, and required evidence depend on the system, its operating domain, and its risk level, and should be confirmed with qualified safety and domain engineers. Tool behavior may vary by version and platform.

**Conclusion**

Testing a cyber-physical system means testing software that is entangled with physics, time, and an open environment. The central challenges are noisy and variable physical behavior, timing as a correctness property, hybrid continuous-discrete state spaces, the lack of simple oracles, poor reproducibility, an imperfect sim-to-real correspondence, scarce and costly hardware, rare but severe events, and the need to show safety rather than only functionality. No single technique addresses all of these. Effective practice combines a layered ladder of test levels (unit, MIL, SIL, PIL, HIL, rig, field), oracles built from tolerances, invariants, temporal properties, and statistics, deterministic and validated simulation, systematic fault injection, careful timing measurement, rich recording for reproducibility, and traceability from hazards to evidence. Testing reduces risk and builds evidence, but for high-consequence systems it is combined with analysis, formal methods, redundancy, and runtime safeguards, because testing alone cannot demonstrate the absence of failures.

**Related Topics**

- Hardware-in-the-loop test architecture and rig design
- Simulation-based testing and domain randomization
- Signal Temporal Logic, runtime monitoring, and falsification tools
- Fault injection and robustness testing methodologies
- Real-time systems timing analysis and WCET estimation
- Model-based testing for hybrid systems
- Scenario-based testing and operational design domain definition
- Functional safety standards and safety case construction
- Testing machine-learning-enabled components
- Security testing and fuzzing for networked CPS
- Record-and-replay and observability for robotic systems
- Digital twins for test and validation