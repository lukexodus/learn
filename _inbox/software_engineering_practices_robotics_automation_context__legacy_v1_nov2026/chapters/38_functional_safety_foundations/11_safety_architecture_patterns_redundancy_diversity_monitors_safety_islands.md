## Safety Architecture Patterns (Redundancy, Diversity, Monitors, Safety Islands)


### Overview

A **safety architecture pattern** is a reusable structural solution that reduces the probability or consequence of dangerous failures in a safety-related system. Patterns are the building blocks that implement the quantitative concepts of functional safety: they determine hardware fault tolerance, diagnostic coverage, common-cause exposure, and the way a complex, high-performance (and therefore hard-to-verify) function is constrained by a simpler, more trustworthy one.

Four families of patterns dominate robotics and automation:

- **Redundancy:** duplicate or triplicate elements (channels) so that one failure does not defeat the safety function.
- **Diversity:** make the redundant elements different (technology, design, software, physical principle, timing) so that a single cause is unlikely to defeat all of them.
- **Monitors:** add an independent element that observes a function and forces a safe reaction when behavior leaves a defined envelope.
- **Safety islands:** isolate safety-related functions into a partition (hardware, firmware, or both) that is protected from interference by non-safety functions and that can reach the safe state on its own.

This topic covers each pattern, how patterns combine, their quantitative effect, freedom from interference, safe-state design, implementation in robot controllers, drives, and mobile robots, a software example, and common pitfalls.

### Core Concepts

**Key Points**

- **Safety function:** a function whose failure can lead to an immediate increase of risk (for example, safe torque off, safe speed monitoring, protective stop on person detection).
- **Safe state:** a condition of the system in which the hazard is absent or acceptably controlled (for example, drive torque removed with brakes applied, or a mobile robot stopped with the load secured). The safe state depends on the hazard and is not always "power off".
- **Fail-safe:** the system moves to the safe state on failure. **Fail-operational:** the system continues to provide the safety function after a failure, at least for a bounded time, and is needed where stopping is itself hazardous (for example, a surgical robot mid-procedure, a vehicle at speed).
- **Hardware fault tolerance (HFT):** the number of faults a subsystem can tolerate while still performing the safety function.
- **Single point of failure:** an element whose failure alone defeats the safety function.
- **Freedom from interference (FFI):** absence of cascading failures between elements, where a fault in a lower-integrity element cannot corrupt a higher-integrity element. It covers memory, timing, and exchange of information.
- **Independence:** the property that elements share no resources or causes whose failure would defeat both. It is the property that redundancy and diversity are meant to deliver.
- **Decomposition:** allocating a safety requirement among independent elements, for example ASIL decomposition in ISO 26262, which depends on demonstrated independence. IEC 61508 and ISO 13849-1 express related ideas through architecture constraints and categories.
- **Trusted/untrusted split:** the principle that a small, verifiable component is trusted to enforce safety while a large, complex component (planner, perception, learning-enabled software) is not trusted and is only allowed to propose actions.

### Pattern Landscape

```mermaid
flowchart TD
    P["Safety architecture patterns"] --> R["Redundancy"]
    P --> D["Diversity"]
    P --> M["Monitors"]
    P --> I["Safety islands and partitioning"]
    R --> R1["1oo2, 2oo3, TMR"]
    R --> R2["Dual-channel with cross-monitoring"]
    R --> R3["Standby and hot spare"]
    D --> D1["Hardware and technology diversity"]
    D --> D2["Software diversity"]
    D --> D3["Functional and temporal diversity"]
    M --> M1["Watchdogs and program flow monitors"]
    M --> M2["Plausibility and range monitors"]
    M --> M3["Safety envelope and runtime monitors"]
    M --> M4["Doer-checker"]
    I --> I1["Separate safety MCU or core"]
    I --> I2["Hypervisor and MPU partitioning"]
    I --> I3["Safe torque off path"]
```

| Pattern family | Primary protection against | Weakness if used alone |
| --- | --- | --- |
| Redundancy | Random hardware failures in one channel | Common-cause and systematic failures defeat identical channels |
| Diversity | Common-cause and systematic failures | Higher cost and integration complexity; comparison of diverse outputs needs tolerance |
| Monitors | Failures and misbehavior of complex functions | Monitor itself can fail; monitor and monitored must be independent |
| Safety islands | Interference from non-safety software and shared resources | Island still needs inputs and outputs, so interfaces become the critical points |

### Redundancy Patterns

#### Dual-channel with comparison (1oo2D, lockstep)

Two channels compute or sense the same quantity. A comparator detects disagreement and drives the safe state. This is the dominant pattern for safety controllers, safe encoders, and drive safety modules.

- **Hardware lockstep:** two CPU cores execute the same instructions, usually with a small time offset (for example, a delay of a few cycles) so that a transient disturbance does not corrupt both identically, and a hardware comparator checks outputs every cycle. Detection is fast, and diagnostic coverage is high for CPU faults. [Inference] Lockstep addresses random CPU faults well but not systematic software defects, since both cores run the same code.
- **Dual MCU cross-check:** two separate microcontrollers (often from different families) exchange state and compare results, and either can trigger the safe state.
- **Two-channel inputs and outputs:** two contacts for an emergency stop or guard interlock with discrepancy-time monitoring, and two independent shut-off paths (for example, two safe torque off inputs on a drive).

#### 2oo3 and triple modular redundancy

Three channels with majority voting tolerate one failing channel without loss of function or a spurious stop. The voter is a potential single point of failure and needs its own diagnostics or hardware implementation. This pattern is used where both missed demands and nuisance stops are costly.

#### Standby (hot, warm, cold) redundancy

A spare element takes over when a primary fails. It is used for fail-operational behavior (redundant power supplies, redundant steering or braking actuators, redundant compute units on an autonomous vehicle).

| Standby type | Behavior | Trade-off |
| --- | --- | --- |
| Hot | Spare runs in parallel with synchronized state | Fast takeover, higher power and complexity |
| Warm | Spare powered, partly synchronized | Moderate takeover time |
| Cold | Spare unpowered until needed | Slow takeover, a latent failure in the spare can go unnoticed unless tested |

**Failover requirements:** failure detection time plus switchover time must be shorter than the fault tolerant time interval (the time a fault can persist before a hazardous event occurs). Fail-silent behavior of the failed unit (it stops producing outputs, instead of producing wrong outputs) simplifies failover.

#### Redundancy analysis

Redundancy helps only if failures are independent. For a dual-channel group with common-cause factor $\beta$ and dangerous undetected failure rate $\lambda_{DU}$ per channel, the simplified high-demand model is:

$$PFH_{1oo2} \approx \left((1-\beta)\lambda_{DU}\right)^2 T_1 + \beta\lambda_{DU}$$

The common-cause term $\beta\lambda_{DU}$ typically dominates, which is the quantitative reason that diversity and independence measures accompany redundancy.

**Redundancy design rules**

- Redundant channels must not share a single supply, clock, reference, connector, or firmware image, or the shared item must itself be monitored and analyzed as a single point.
- Diagnostics must detect a failed channel in a time short enough that a second failure is unlikely before reaction, and latent faults need periodic testing.
- Define degradation behavior explicitly (trip, continue in reduced mode for a bounded time, or bypass with compensating measures).

### Diversity Patterns

Diversity reduces the chance that one cause defeats all channels. It is applied along several dimensions.

| Dimension | Description | Robotics example |
| --- | --- | --- |
| **Hardware / technology** | Different components, vendors, or device families | Safety MCU from one vendor and a diagnostic MCU from another |
| **Physical principle (functional diversity)** | Different physical quantities or sensing principles detect the same hazard | Joint speed from an optical encoder and from motor back-EMF or a resolver |
| **Software** | Different implementations, algorithms, compilers, or development teams | One channel derives velocity by differentiating position, the other by a direct velocity measurement |
| **Data representation / temporal** | Inverted data, different timing or execution offset | Channel B stores inverted values and runs half a cycle later |
| **Design and specification** | Independent interpretation or derivation of requirements | Separate teams derive the safe-speed limits from the risk assessment |
| **Test and calibration** | Different procedures or tools per channel | Offset calibration performed with different reference methods |

**What diversity does and does not deliver**

- Diversity lowers the effective common-cause factor $\beta$, and standards award credit for it in their CCF scoring methods (for example, IEC 61508-6 Annex D and the ISO 13849-1 CCF checklist).
- [Inference] Independently written software often still shares specification errors and sometimes shares similar mistakes, so software diversity reduces but does not eliminate systematic common-cause failures. Diversity of the specification and of the sensing principle is generally more valuable than diversity of code alone.
- Diverse channels rarely produce identical outputs, so the comparator needs a tolerance, and tolerance selection balances nuisance trips against masking drift.
- Diversity increases development and maintenance cost, so it is typically concentrated where the integrity target requires it.

### Monitor Patterns

A monitor observes the behavior of another element and triggers a safe reaction (or a degradation) when a rule is violated.

#### Types of monitor

| Monitor | What it checks | Typical implementation |
| --- | --- | --- |
| **Watchdog (window)** | Software executes within a time window | External watchdog IC with independent clock, question-and-answer protocol |
| **Program flow monitor** | Checkpoints are reached in the expected sequence and timing | Signature accumulation, logical and temporal monitoring |
| **Plausibility / range monitor** | Values lie within physically possible ranges and rates | Limits on joint position, rate of change, current |
| **Cross-comparison** | Redundant or diverse signals agree | Encoder A vs encoder B, position vs integrated velocity |
| **Supply and clock monitor** | Voltage, current, and frequency in range | Independent voltage supervisor, clock-loss detector |
| **Memory and CPU self-test** | Stored data, code, and registers uncorrupted | ECC, CRC over flash, March tests, software self-test libraries |
| **Communication monitor** | Message integrity, timeliness, sequence | Safety protocol with CRC, counter, timeout, and authentication (black channel) |
| **Safety envelope / runtime monitor** | Output or state stays inside a verified safe region | Speed and separation monitor, safe-set enforcement for a planner |
| **Actuator feedback monitor** | Commanded action actually occurred | Brake feedback, contactor mirror contacts, STO feedback signal |

#### Doer-checker (monitor-actuator) pattern

The **doer** is a complex, high-performance function (a motion planner, a neural-network perception stack, a learned controller). The **checker** is a much simpler function that verifies the doer's output against safety rules and either passes it through, replaces it with a safe fallback, or commands the safe state.

```mermaid
flowchart LR
    S["Sensors"] --> DO["Doer: complex planner or learned controller (not safety-trusted)"]
    S --> CH["Checker: simple verified monitor (safety-trusted)"]
    DO -->|"Proposed command"| CH
    CH -->|"Verified command"| ACT["Actuators"]
    CH -->|"Violation: fallback or safe stop"| SAFE["Safe state controller"]
    SAFE --> ACT
```

The value of the pattern is that the integrity burden shifts onto the checker. The checker is small enough for rigorous verification (static analysis, formal methods, exhaustive test), while the doer may be assured to a lower level because its failure is contained.

**Conditions for the pattern to work**

- The checker is **independent** of the doer: separate execution resources, separate inputs where possible, no shared failure causes.
- The **safety envelope is correct and complete** for the hazards. An envelope that is too permissive gives no protection, and one that is too restrictive causes nuisance stops.
- The checker's **sensing is trustworthy**. A monitor that relies on the same unreliable perception as the doer inherits its errors, so safety-critical monitoring often uses independent, simpler sensors (a certified safety laser scanner, a safe encoder).
- A **safe fallback** exists and is reachable in time (see timing below).
- The checker's own failures are covered by diagnostics or redundancy, since it is now a safety-critical element.

#### Safety envelope example: speed and separation monitoring

For a collaborative robot, the checker evaluates the minimum protective separation distance. Using the structure of the standard approach (symbols simplified), the required separation grows with the robot speed, the human speed, and the reaction and stopping times:

$$S_p = \left(v_h\,(T_r + T_s)\right) + \left(v_r\,T_r\right) + S_s + C + Z_d + Z_r$$

where $v_h$ is the assumed human approach speed, $v_r$ the robot speed toward the human, $T_r$ the reaction time of the sensing and control system, $T_s$ the robot stopping time, $S_s$ the robot stopping distance, $C$ an intrusion distance, and $Z_d$, $Z_r$ the position uncertainties of the sensing system and the robot. The monitor limits $v_r$ so that the measured separation always exceeds $S_p$. The exact formulation and parameter values come from the applicable collaborative robot standard and edition, which should be consulted. [Inference] Using the term-by-term structure above as a conceptual guide is appropriate for teaching, but not as a design formula without the standard.

#### Fault reaction timing

Every monitor must react within the **process safety time** (the time between fault occurrence and a hazardous event). The fault reaction time is the diagnostic or monitoring interval plus detection, decision, and actuation latencies:

$$T_{FRT} = T_{diag} + T_{detect} + T_{decide} + T_{act} \le T_{PST}$$

A monitor that detects the problem but cannot reach the safe state within $T_{PST}$ provides no protection for fast hazards.

#### Monitor independence and the monitor-of-monitor problem

A monitor can fail silently. Typical countermeasures:

- A **hardware watchdog** with its own clock that forces a safe state when the monitor stops reporting (the monitor must actively "kick" it with a correct pattern).
- **Periodic self-test** of the monitor path, for example injecting a known fault (a test pulse, a deliberately violating value) and verifying the reaction.
- **Redundant monitors** (the 1oo2 or 2oo3 patterns applied to the checker).
- **Fail-safe default:** the safe state is the state when no valid "permit" signal is present. Absence of a heartbeat removes the enable, and the system never needs a positive signal to stop.

### Safety Islands

A **safety island** is a portion of the system dedicated to safety functions and isolated from the rest so that the large, complex, changing, lower-integrity part cannot interfere with it. Isolation can be physical, logical, or both.

```mermaid
flowchart TD
    subgraph NS["Non-safety domain (QM or lower integrity)"]
        AP["Application processor: planning, perception, UI, networking"]
    end
    subgraph SI["Safety island (high integrity)"]
        SC["Safety controller: monitors, safety functions, diagnostics"]
        WD["Independent watchdog and supply monitor"]
    end
    SENS["Safety sensors: scanner, safe encoders, e-stop"] --> SC
    AP -->|"Requests via restricted interface with CRC and counter"| SC
    SC -->|"Permit signal and safe state command"| DRV["Drive: STO channels 1 and 2"]
    WD --> SC
    WD -->|"Independent shut-off"| DRV
    SC -->|"Status and diagnostics"| AP
```

#### Forms of isolation

| Form | Description | Strength | Limits |
| --- | --- | --- | --- |
| **Separate device** | Dedicated safety MCU or safety PLC, with its own power, clock, and memory | Strongest isolation, simplest argument | Added cost, board space, and interface to the main processor |
| **Safety core in a multicore SoC** | A lockstep or separately clocked core on the same die, with its own memory and peripherals | Compact, good integration | Shared die means shared power, thermal, and some common-cause exposure; needs a documented safety manual from the vendor |
| **Hypervisor or separation kernel** | Partitions on shared hardware with enforced memory and time isolation | Flexible consolidation of functions | Argument depends on the correctness and certification of the hypervisor and hardware support |
| **MPU / MMU partitioning (RTOS)** | Tasks given restricted memory regions and timing budgets | Lower cost, common on single MCUs | Weaker isolation; shared CPU, clock, and bus remain common causes |
| **Hardware safety peripheral** | Dedicated safe I/O, safe PWM, or safe torque off hardware | Independent of software state | Limited functionality, configuration becomes critical |
| **Independent shut-off path** | A path that can remove energy to the actuator without the main CPU | Works even when the compute platform fails | Must be tested and kept independent of the main path |

#### Freedom from interference

A safety island argument depends on showing absence of interference in three categories:

- **Memory:** a non-safety element cannot overwrite safety code, data, configuration, or stack. Mechanisms include memory protection units, separate address spaces, ECC, access control on DMA and bus masters, and read-only safety parameters.
- **Timing and execution:** a non-safety element cannot delay or starve a safety function. Mechanisms include fixed-priority or time-partitioned scheduling, execution time budgets with enforcement, interrupt controls, and bounded resource use.
- **Information exchange:** data crossing the boundary cannot corrupt the safety function. Mechanisms include end-to-end protection (CRC, sequence counter, timeout, source identifier), input validation and range checks, and rejection of malformed requests.

Shared resources are the usual interference paths: shared buses and DMA controllers, shared interconnect bandwidth, shared caches and memory controllers, shared interrupt controllers, shared clocks and power, and shared peripherals. [Inference] On multicore platforms, interference through shared caches and memory bandwidth can be hard to bound, so safety-related timing claims on such platforms are usually supported by measured worst-case behavior, cache partitioning, or conservative budgets, and should be verified on the target.

#### Safe interface design (island boundary)

- **Narrow and simple interface:** the island accepts a small set of well-defined requests (for example, "request speed limit X", "request restart") and never accepts commands that directly drive actuators unchecked.
- **Fail-safe semantics:** requests can only restrict or request safer behavior freely. Requests that relax a restriction, increase speed, or re-enable a function require explicit, validated authorization and the island's own checks.
- **No trust in the caller:** every field is range checked, every message is authenticated or integrity protected against corruption, and stale messages are rejected using counters and timeouts.
- **Heartbeat and permit signals:** the island grants an "enable" only while the non-safety side shows a valid heartbeat, and the absence of a heartbeat leads to the safe state.
- **One-way dependency where possible:** the non-safety side should not be able to block the island's execution through synchronous waits.

#### Safety island in a typical robot or AMR architecture

| Element | Assignment |
| --- | --- |
| Application and navigation compute | Non-safety or lower-integrity domain (planning, SLAM, perception, fleet interface) |
| Safety controller / island | Safe speed limiting, protective field switching, emergency stop handling, safe state commands, monitoring of the doer |
| Safety sensors | Certified laser scanners, safe bumpers, safe wheel encoders, e-stop devices wired to the island |
| Actuator safety interface | Dual-channel safe torque off, brake control with feedback |
| Communication | Safety protocol over a black channel between island and drives (for example, a certified safety fieldbus profile) |
| Independent shut-off | Contactor or STO path that the island and an independent watchdog can open |

### Combining Patterns: Reference Architectures

#### Architecture 1: dual-channel safe drive stop

Two diverse channels (for example, a safety controller output and a drive-internal monitor) each remove torque through independent STO inputs. Both channels are monitored through feedback signals, and a discrepancy time check detects stuck or inconsistent paths.

- **Patterns used:** redundancy (1oo2 on the shut-off path), diagnostics (feedback and test pulses), partial diversity (different channel sources).
- **Typical standards mapping:** ISO 13849-1 Category 3 or 4 structures, and IEC 61800-5-2 for drive safety functions.

#### Architecture 2: safety controller with lockstep and independent watchdog

A lockstep dual-core safety MCU runs the safety functions, with a separate window watchdog and supply monitor (independent clock) that can disable outputs.

- **Patterns used:** redundancy (lockstep), monitors (watchdog, supply, clock, flash CRC, RAM tests), safety island (dedicated device).

#### Architecture 3: AMR with doer-checker and safe-speed island

The navigation stack (the doer) proposes velocity commands. A safety island (the checker) receives the commands through a protected interface and also reads certified scanners and safe wheel encoders. It limits the commanded speed to the current safe envelope (protective field and braking distance), and stops the vehicle through dual-channel safe stop if the envelope is violated or if the doer's heartbeat is lost.

- **Patterns used:** doer-checker, safety island, redundancy (dual-channel stop, redundant encoders), functional diversity (scanner-based detection versus wheel-odometry speed checks).

#### Architecture 4: 2oo3 voted sensing with diverse sources

Three sensing channels with differing principles feed a mid-value select and a disagreement diagnostic. A disagreeing channel is flagged and masked while the remaining two continue, with a bounded repair window.

- **Patterns used:** 2oo3 redundancy, diversity (physical principle), monitors (cross-comparison with latching of the faulty channel).

```mermaid
flowchart TD
    A["Select functional requirement and required integrity (PL or SIL)"] --> B{"Can the hazard be removed or limited by inherently safe design?"}
    B -->|"Yes"| C["Prefer: eliminate the hazard (lowest complexity)"]
    B -->|"No"| D{"Is the function complex or learning-enabled?"}
    D -->|"Yes"| E["Doer-checker: simple verified monitor and safe fallback"]
    D -->|"No"| F{"Is HFT of 1 or higher needed?"}
    E --> F
    F -->|"Yes"| G["Redundancy: 1oo2, 1oo2D, or 2oo3 depending on availability needs"]
    F -->|"No"| H["Single channel with high diagnostic coverage"]
    G --> I["Add diversity where common cause or systematic faults dominate"]
    H --> I
    I --> J["Isolate in a safety island with freedom from interference"]
    J --> K["Define safe state, reaction times, and degradation behavior"]
```

### Architecture Pattern Comparison

| Pattern | Protects against | Typical HFT effect | Cost and complexity | Main residual risk |
| --- | --- | --- | --- | --- |
| Single channel with diagnostics (1oo1D) | Random faults detected by diagnostics | 0 | Low | Undetected faults and systematic faults |
| Dual channel with comparison (1oo2D) | Single random faults | 1 | Medium | Common cause, comparator, shared resources |
| Lockstep | Random CPU faults | Reduces CPU-level residual | Medium (silicon feature) | Shared software, shared clock and supply |
| 2oo3 / TMR | Single faults without spurious trip | 1 | High | Voter, common cause, three-channel cost |
| Hot standby | Failure of the primary (fail-operational) | 1 | High | Failover time, latent spare faults |
| Diverse redundancy | Common cause, systematic faults | Lowers effective $\beta$ | High | Comparison tolerance, shared specification errors |
| Monitor / doer-checker | Misbehavior of complex functions | Depends on monitor integrity | Medium | Envelope errors, shared sensing, monitor failure |
| Safety island | Interference from non-safety software | Enables independence argument | Medium to high | Interface design, shared resources |

### Software Example: Doer-Checker Safety Island Monitor (C++)

The following sketch implements a simplified checker for a mobile robot. It accepts velocity requests from a non-trusted planner, validates the message, enforces a speed envelope derived from the nearest obstacle distance (from an independent safety sensor), checks a heartbeat, and drives a latched safe-state output. It is an illustrative teaching model, not production safety code.

```cpp
#include <algorithm>
#include <cmath>
#include <cstdint>

enum class SafeAction : uint8_t { PassThrough, Limited, SafeStop };

struct VelocityRequest {
    float    linear_mps;   // requested forward speed
    uint32_t counter;      // sequence counter from the sender
    uint16_t crc;          // end-to-end integrity check (computed by caller)
    bool     crcValid;     // result of CRC verification at the boundary
};

struct SafetySensorData {
    float nearestObstacle_m;  // from an independent certified sensor
    bool  valid;              // sensor validity flag from its own diagnostics
};

struct EnvelopeParams {
    float maxSpeed_mps;       // absolute limit
    float reactionTime_s;     // sensing + control + actuation latency
    float decel_mps2;         // verified worst-case deceleration (loaded)
    float margin_m;           // fixed safety margin (uncertainties)
    uint32_t heartbeatTimeout_ticks;
};

class DoerChecker {
public:
    explicit DoerChecker(EnvelopeParams p) : p_(p) {}

    // Called once per safety cycle. Returns the permitted speed and action.
    SafeAction step(const VelocityRequest& req, const SafetySensorData& sensor,
                    bool newRequest, float& permittedSpeed) {
        permittedSpeed = 0.0f;
        if (latched_) return SafeAction::SafeStop;

        // Heartbeat: absence of fresh, valid requests removes the permit.
        if (newRequest && req.crcValid && req.counter != lastCounter_) {
            lastCounter_ = req.counter;
            ticksSinceValid_ = 0;
            lastSpeed_ = req.linear_mps;
        } else if (++ticksSinceValid_ > p_.heartbeatTimeout_ticks) {
            return latch();
        }

        // Independent sensing must be valid, otherwise fail safe.
        if (!sensor.valid || !std::isfinite(sensor.nearestObstacle_m)) return latch();

        // Reject nonsensical requests (range check).
        if (!std::isfinite(lastSpeed_) || lastSpeed_ < 0.0f) return latch();

        // Envelope: speed v must allow stopping within the free distance:
        //   v*Tr + v^2/(2a) + margin <= distance
        const float free = sensor.nearestObstacle_m - p_.margin_m;
        float vmax = 0.0f;
        if (free > 0.0f) {
            const float a = p_.decel_mps2, tr = p_.reactionTime_s;
            // Solve v^2/(2a) + v*tr - free = 0 for v >= 0.
            vmax = -a * tr + std::sqrt((a * tr) * (a * tr) + 2.0f * a * free);
        }
        vmax = std::min(vmax, p_.maxSpeed_mps);

        if (vmax <= 0.0f) return latch();

        permittedSpeed = std::min(lastSpeed_, vmax);
        return (permittedSpeed < lastSpeed_) ? SafeAction::Limited
                                             : SafeAction::PassThrough;
    }

    // Reset only through an authorized, deliberate action (not the planner).
    void authorizedReset() { latched_ = false; ticksSinceValid_ = 0; }

private:
    SafeAction latch() { latched_ = true; return SafeAction::SafeStop; }

    EnvelopeParams p_;
    bool latched_ = false;
    uint32_t lastCounter_ = 0;
    uint32_t ticksSinceValid_ = 0;
    float lastSpeed_ = 0.0f;
};
```

**Design notes**

- The checker only **restricts** the planner's request (it takes the minimum of the request and the envelope). It never increases speed, which follows the fail-safe semantics rule for the boundary.
- The envelope formula follows from stopping distance $d = v\,T_r + \dfrac{v^2}{2a}$. Solving $d + d_{margin} = d_{free}$ for $v$ gives the quadratic used in the code. The deceleration $a$ must be a verified worst-case value (maximum payload, worst floor friction, degraded brakes) and not a nominal one.
- The latched state requires an authorized reset path, so a recurring fault cannot silently clear itself.
- Production code additionally needs a verified CRC implementation at the interface, independent timing supervision (an external watchdog), redundant evaluation or lockstep for the checker, dual-channel output to the safe stop path, and a development process matching the target integrity level (for example, coding standards and structural coverage). Behavior and timing depend on the hardware, compiler, and real-time platform and must be verified on the target.

### Safe State, Degradation, and Reaction Design

- **Define the safe state per hazard.** For a drive, the safe state is often torque removed (STO) or a controlled stop followed by STO (safe stop 1 and 2 categories). For a load held against gravity, removing torque without a brake is hazardous, so the brake engagement is part of the safe state. For a vehicle at speed, a controlled deceleration may be safer than immediate loss of traction.
- **Reaction ladder.** Use graded reactions: warning, speed reduction, protective stop, safe torque off with brake, and power isolation. The monitor selects the least disruptive reaction that still meets the time budget.
- **Degraded modes.** When one channel of a redundant system fails, define what the system may do (continue at reduced speed for a bounded time, return to a service position, or stop), and how long, with the time limit derived from the residual integrity.
- **Fail-operational design.** When stopping is not the safe state, the architecture needs additional redundancy and a bounded-time fallback that is sufficient to reach a minimal risk condition.
- **Restart behavior.** A recovery from a safe stop requires a deliberate reset or restart condition that verifies the cause is cleared, and the system never restarts automatically into a hazard.
- **Initial and test states.** The system starts in the safe state, and power-up self-tests complete before enabling hazardous outputs.

### Robotics Examples by Domain

| Domain | Typical pattern combination |
| --- | --- |
| Industrial robot cell | Dual-channel e-stop and guard interlocks, safety PLC with lockstep or dual-processor, dual-channel STO, safe-limited speed monitoring with redundant encoders |
| Collaborative robot | Redundant joint position and torque sensing with cross-comparison, power and force limiting monitors, safety-rated monitored stop, independent brake control |
| Autonomous mobile robot | Doer-checker with certified scanner and safe speed island, dual-channel safe stop, safe odometry from diverse sources, independent bumper shut-off |
| Mobile manipulator | Combined islands for base and arm, with coordinated envelope monitoring and shared protective stop logic |
| Surgical or medical robot | Fail-operational or fail-safe with locked position hold, diverse redundant position sensing, watchdogs on all axes |
| Autonomous vehicle or outdoor robot | Redundant compute, redundant power and communication, minimal-risk-condition fallback, runtime monitors on learned components |

### Verification and Validation

- **Architecture review:** confirm independence claims by enumerating shared resources (power, clock, connectors, buses, firmware, tools, environment) for each redundant or isolated pair.
- **FMEDA and fault tree analysis:** quantify diagnostic coverage and architecture contribution, including the monitor, voter, and interface elements.
- **Common-cause analysis:** score the architecture with the applicable checklist and document the evidence for separation and diversity.
- **Freedom-from-interference analysis:** demonstrate memory, timing, and information-exchange separation, with partitioning configuration review and measurements.
- **Fault injection:** inject stuck-at, bit-flip, clock loss, supply dips, communication loss, delayed or corrupted messages, and verify detection and reaction within the process safety time. Include faults in the monitor and in the interface.
- **Back-to-back and negative tests:** send out-of-range, stale, duplicate, and malicious requests across the safety island boundary and confirm they are rejected.
- **Timing verification:** measure worst-case execution and reaction times on the target under maximum load of the non-safety domain, with instruments such as logic analyzers or oscilloscopes and trace tools.
- **Envelope validation:** validate the safety envelope parameters (deceleration, reaction time, uncertainty) with physical tests across payload, speed, surface, temperature, and wear conditions.
- **Degradation behavior tests:** verify transitions between full operation, degraded modes, and safe state, including time limits.
- **Safety case integration:** record the architecture argument, assumptions, and evidence in the safety case, and update it when the architecture or platform changes.

### Common Pitfalls

- **Counting identical channels as independent:** two copies of the same code on the same die with the same supply and clock share most failure causes.
- **Ignoring the voter, comparator, and monitor:** these elements are safety-critical and need their own diagnostics, independence, and analysis.
- **Monitor shares the doer's sensing or computing resources:** a failure of the shared element defeats both, so the monitor adds little.
- **Overly permissive or incomplete envelope:** a monitor that checks the wrong quantity, or misses a hazardous scenario, gives false confidence.
- **Envelope parameters from nominal values:** using nominal braking performance or typical reaction times instead of verified worst-case values.
- **Insufficient reaction time:** a monitor that detects a violation after the hazardous event is already unavoidable.
- **Weak island boundary:** wide interfaces, unvalidated inputs, writable shared memory, or blocking calls into non-safety code defeat isolation.
- **Shared-resource interference on multicore SoCs:** cache, memory bandwidth, and interrupt contention can break timing assumptions.
- **Hypervisor or partitioning treated as a proof by itself:** isolation is only as strong as the configuration, the platform's hardware support, and the evidence behind it.
- **Latent faults in standby elements:** a spare that is never exercised may be failed when needed. Periodic testing is required.
- **Automatic restart after a safe stop:** can reintroduce the hazard, and recovery should require verified conditions and deliberate action.
- **Spurious trips from tight tolerances:** frequent nuisance stops drive operators to bypass or weaken safeguards.
- **Over-engineering:** adding redundancy or diversity without a quantified need adds complexity that can itself reduce safety. Prefer inherently safe design where possible.
- **Neglecting security:** a compromised non-safety domain or interface can attack the island. Interface validation and access control are part of the safety argument.
- **Updating one channel only:** firmware or parameter changes applied inconsistently across redundant channels create disagreement or a common error.

### Verification and Validation Checklist

- Safe states, fault tolerant time intervals, and process safety times are defined for each safety function.
- Required integrity (PL or SIL) and architecture type are allocated and traced to the risk assessment.
- Independence of redundant channels, monitors, and island partitions is demonstrated by a shared-resource analysis and common-cause scoring.
- Diagnostics cover the monitor, voter, and interfaces, and periodic tests exist for latent faults.
- Freedom from interference is argued for memory, timing, and information exchange, with evidence from configuration review and measurement.
- The island interface is minimal, validated, integrity-protected, and fail-safe in semantics.
- Reaction time budgets are verified on the target under worst-case non-safety load.
- Envelope parameters use verified worst-case values and are validated by test.
- Degraded-mode behavior and time limits are specified, implemented, and tested.
- Fault injection results cover channel, monitor, voter, power, clock, and communication faults.
- Restart and reset behavior requires deliberate, authorized action with cause verification.
- Safety case, hazard log, and FMEDA are updated when the architecture, platform, or software changes.

**Key Points**

- Redundancy tolerates random hardware faults, diversity addresses common-cause and systematic faults, monitors constrain complex or unreliable functions, and safety islands protect safety functions from interference.
- The common-cause term, not the number of channels, usually limits the integrity achieved by redundancy, so redundancy should be accompanied by separation, diversity, and independent monitoring.
- The doer-checker pattern moves the integrity burden to a simple, verifiable checker, which is the practical route to using complex or learning-enabled functions inside safety-related systems.
- Monitors, voters, comparators, and island interfaces are themselves safety-critical elements and require diagnostics, independence, and analysis.
- Freedom from interference across memory, timing, and information exchange is the basis of any partitioning or island claim, and shared resources are the usual weak points.
- Safe state definition, reaction time within the process safety time, bounded degradation, and deliberate restart are architecture requirements, not afterthoughts.
- Pattern selection is a trade-off among integrity, availability, complexity, and cost, and simple inherently safe design should be preferred where it removes the hazard.

**Conclusion**

Safety architecture patterns translate the numerical concepts of functional safety (hardware fault tolerance, diagnostic coverage, common-cause factors, process safety time) into concrete structures that engineers can design, verify, and certify. In robotics and automation, effective architectures typically combine several patterns: dual-channel or voted redundancy for random faults, diversity where common causes or systematic errors dominate, independent monitors and doer-checker envelopes to contain complex software, and safety islands with enforced freedom from interference to keep safety functions trustworthy as the surrounding system grows more capable and more changeable. The strength of such an architecture rests on demonstrated independence, minimal and well-protected interfaces, timely and well-defined reactions, and evidence gathered by fault injection, timing measurement, and independent review.

**Related Topics**

- Channel architectures (1oo1, 1oo2, 2oo3) and their quantitative models
- Diagnostic coverage and failure rates
- Common cause failures and beta-factor scoring
- Freedom from interference and mixed-criticality partitioning
- Hypervisors, separation kernels, and MPU-based partitioning
- Runtime monitoring and safety envelope design for learning-enabled components
- Speed and separation monitoring and power and force limiting
- Safe torque off, safe stop categories, and brake monitoring
- Safety communication protocols and the black channel principle
- Lockstep processors and safety MCU selection
- Fail-operational architectures and minimal risk conditions
- Safety assurance cases (GSN, CAE)