## Interface Design for Actuator and Sensor Drivers

### Overview

Actuator and sensor driver interfaces are the most frequently exercised boundary in a robotic system's software—every control loop iteration, every planning cycle, every safety check ultimately reads through a sensor driver interface or writes through an actuator driver interface. The design quality of these specific interfaces has outsized impact on the rest of the system: a poorly designed driver interface propagates awkwardness, hidden assumptions, or timing hazards into every consumer, while a well-designed one cleanly supports the HAL patterns, testability, and real-time guarantees the rest of the architecture depends on. This topic focuses specifically on the design considerations unique to sensor/actuator driver interfaces, building on the general HAL design patterns already covered.

### Core Design Goals for Driver Interfaces

**Key Points**

- **Explicit timing/freshness semantics**: a sensor reading is only meaningful with an associated timestamp and, ideally, an explicit staleness/validity indication—a driver interface that returns "the last known value" indistinguishably from "a fresh value just read" invites subtle bugs in any consumer that assumes freshness.
- **Explicit failure/fault signaling**: a driver interface must distinguish "valid reading of zero/normal value" from "sensor fault, no valid reading available"—conflating these (e.g., returning 0.0 for both a genuine zero reading and a communication failure) is a frequent source of silent, dangerous misinterpretation downstream.
- **Bounded, predictable timing behavior**: for drivers on real-time control paths, the interface's call latency and blocking behavior must be bounded and documented, not merely "usually fast."
- **Units, coordinate frames, and physical convention clarity**: the interface should make units (SI units strongly preferred, explicitly documented if not) and coordinate frame conventions unambiguous, ideally enforced by the type system rather than relying on documentation alone.

### Sensor Driver Interface Design

**Example: a well-designed sensor reading structure**

```cpp
struct SensorReading {
    double value;              // SI units, explicitly documented per sensor type
    uint64_t timestamp_ns;     // hardware or system timestamp, nanoseconds since epoch
    bool is_valid;             // explicit validity flag - NOT inferred from value
    enum class FaultCode {
        None, CommunicationTimeout, OutOfRange, Saturated, NotCalibrated
    } fault_code;
};

class ITemperatureSensor {
public:
    virtual ~ITemperatureSensor() = default;
    // Returns immediately with the most recent reading; does not block
    // waiting for a new sample. Freshness is assessed via timestamp_ns.
    virtual SensorReading read() = 0;
    // Maximum age (ns) after which a reading should be considered stale
    // for control purposes - documented per sensor, not assumed by caller
    virtual uint64_t staleness_threshold_ns() const = 0;
};
```

**Key Points**

- Separating `is_valid`/`fault_code` from `value` means a consumer can never mistake a fault condition for a legitimate reading of zero or any other in-range value—this single design decision eliminates an entire class of misinterpretation bugs that plague interfaces relying on sentinel values (e.g., "-1 means error") which can collide with legitimate sensor ranges.
- Making the staleness threshold an explicit, queryable part of the interface (rather than an assumption baked into each consumer) means the threshold can be defined once, per sensor, based on that sensor's actual characteristics and the safety/control requirements it serves—directly traceable to the acceptance criteria and hazard-derived requirements that established why a given staleness bound matters.
- Non-blocking `read()` returning the most recent cached reading (rather than blocking until a new sample arrives) is generally preferred for control-loop consumers, since a control loop's timing must not become coupled to an external sensor's potentially variable sampling rate—separate mechanisms (callbacks, condition variables, or the event-driven Observer pattern) are more appropriate when a consumer genuinely needs to react to each new sample as it arrives.

### Actuator Driver Interface Design

**Example: a well-designed actuator command interface**

```cpp
enum class CommandResult { Accepted, RejectedOutOfRange, RejectedFault, RejectedNotReady };

class IJointActuator {
public:
    virtual ~IJointActuator() = default;

    // Commands are validated against safety limits INSIDE the driver,
    // not left to the caller's discipline
    virtual CommandResult commandPosition(double angle_rad) = 0;
    virtual CommandResult commandVelocity(double angular_vel_rad_s) = 0;

    // Explicit state query - callers must be able to confirm actuator
    // is in a commandable state before assuming a command will succeed
    virtual bool isReady() const = 0;
    virtual double maxSafeVelocity() const = 0;

    // Explicit, distinct emergency stop - not just "command zero"
    virtual void emergencyStop() = 0;
};
```

**Key Points**

- Validating commands against safety limits *inside* the driver (rather than trusting every caller to check limits themselves before calling) provides defense-in-depth—a planning or control bug that computes an out-of-range command is caught at the driver boundary rather than reaching the physical actuator, directly supporting the layered safety architecture principle that safety enforcement shouldn't depend solely on every upstream caller behaving correctly.
- `emergencyStop()` as an explicit, distinct interface method (rather than expecting callers to "command zero velocity" as a de facto stop) ensures the actual stop behavior (which may need to be a specific deceleration profile, or an immediate power cutoff, depending on the safety category required) is defined once, correctly, inside the driver—not reimplemented inconsistently by every caller that needs to stop the actuator.
- Returning an explicit `CommandResult` (rather than a bare success/fail boolean or, worse, no return value at all) lets callers distinguish *why* a command was rejected, which matters for both control logic (should it retry, or escalate to a fault state) and for diagnostic logging.

### Interface Granularity: Raw vs. Semantic Operations

**Key Points**

- A driver interface can expose raw, low-level operations (e.g., "set PWM duty cycle") or higher-level, semantic operations (e.g., "command joint angle")—the appropriate level of abstraction depends on where in the layered architecture the interface sits and who its consumers are.
- Exposing only raw operations forces every consumer to reimplement the same conversion/calibration logic (PWM-to-angle mapping, calibration offset application), risking inconsistency between consumers; exposing only high-level semantic operations can hide information a specialized consumer (a calibration tool, a diagnostic utility) genuinely needs access to.
- A common resolution is a layered driver interface: a low-level raw interface (used primarily by calibration/diagnostic tooling and the semantic layer itself) plus a higher-level semantic interface (used by normal planning/control consumers)—rather than forcing a single interface to serve both needs awkwardly.

### Synchronous vs. Asynchronous Interface Design

```mermaid
graph TD
    A[Driver Interface Style] --> B{Consumer is a tight<br/>real-time control loop?}
    B -- Yes --> C[Synchronous, non-blocking,<br/>cached-value read pattern]
    B -- No, consumer needs to react<br/>to each new sample --> D[Asynchronous, callback/event-driven<br/>pattern - Observer/pub-sub style]
    B -- No, consumer issues<br/>occasional discrete commands --> E[Synchronous request-response,<br/>bounded blocking acceptable]
```

**Key Points**

- Real-time control loop consumers need the non-blocking, cached-value read pattern shown in the sensor example above, since blocking on a potentially-delayed sensor read would couple the control loop's timing to external, less-deterministic factors.
- Consumers that need to react to each new sample (event-driven fusion pipelines, logging) are better served by an asynchronous/callback interface (see Observer and event-driven design for sensor data) layered on top of, or alongside, the synchronous cached-read interface—rather than every consumer polling.

### Error Handling and Degraded-Mode Signaling

**Key Points**

- Driver interfaces for safety-relevant sensors/actuators should support signaling a *degraded but still partially usable* state, not just a binary working/faulted distinction—e.g., a sensor reporting reduced confidence due to partial occlusion rather than a full fault, allowing upstream logic to make an informed choice (reduce speed, request additional confirmation) rather than being forced into either "trust it fully" or "treat as fully faulted."
- This graduated fault signaling should be explicitly designed into the interface from the start (as part of the `FaultCode` enumeration or equivalent), since retrofitting graduated fault states into an interface originally designed with only binary valid/invalid semantics is a disruptive breaking change to every existing consumer.

### Testability Through Interface Design

**Key Points**

- A driver interface designed per these principles (explicit validity/fault signaling, explicit timing semantics, bounded behavior) is directly mockable for unit and simulation testing—a test double can simulate specific fault conditions, staleness scenarios, or out-of-range command rejections that would be difficult or dangerous to reliably reproduce on real hardware, directly supporting the scenario-based testing techniques discussed for operational scenario modeling and acceptance criteria verification.

### Common Anti-Patterns

- **Sentinel-value error signaling** (returning -1, NaN, or 0.0 to indicate a fault) rather than an explicit validity/fault field, risking collision with legitimate sensor values and forcing every consumer to independently guess at the sentinel convention.
- **Blocking reads on a real-time control loop's critical path**, coupling control timing to external sensor sampling variability.
- **No safety-limit validation inside the actuator driver**, relying entirely on upstream callers to never send an out-of-range or unsafe command—removing a valuable defense-in-depth layer.
- **Treating emergency stop as "just commanding zero"** rather than an explicit, distinctly-implemented interface method with its own defined (and potentially safety-category-specific) stop behavior.
- **Ambiguous or undocumented units/coordinate frames**, relying on tribal knowledge or comments rather than type-system or interface-level enforcement, a frequent source of integration bugs when a new team member or new hardware variant makes a differing assumption.
- **Binary-only fault signaling** when a graduated/degraded-confidence signal would allow upstream logic to make a better-informed decision.

**Conclusion**

Well-designed actuator and sensor driver interfaces make timing/freshness explicit, distinguish faults from legitimate values unambiguously, validate safety limits as a defense-in-depth measure at the driver boundary itself, and expose bounded, predictable timing behavior appropriate to their real-time or non-real-time consumers. Because these interfaces are the most heavily and consistently exercised boundary in a robotic system, investing design care here—explicit fault/validity signaling, graduated degraded-mode states, clear units and coordinate frame conventions, and appropriate synchronous/asynchronous interface style per consumer type—pays dividends across every layer of the system that ultimately depends on sensor and actuator interaction.

**Related Topics**

- Design Patterns for Hardware Abstraction Layers
- Observer and Event-Driven Design for Sensor Data
- SOLID Principles Applied to Robotic Codebases
- Writing Verifiable Acceptance Criteria for Robotic Behaviors
- Safety and Hazard-Derived Requirements
- Real-time scheduling and worst-case execution time analysis