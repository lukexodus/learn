## Observer and Event-Driven Design for Sensor Data

### Overview

The Observer pattern and event-driven design more broadly provide the structural foundation for how sensor data propagates through a robotic system to the multiple consumers that need it—directly underlying the publish-subscribe communication architecture at the middleware level, but also relevant *within* a single process or component where multiple internal consumers need to react to the same sensor update. This topic covers the Observer pattern's classic structure, its relationship to reactive/event-driven design more broadly, and robotics-specific concerns around event ordering, backpressure, and timing determinism that don't arise in typical event-driven application software.

### The Observer Pattern: Core Structure

**Definition**: The Observer pattern defines a one-to-many dependency between objects, such that when the "subject" (observable) changes state, all registered "observers" are notified automatically.

```cpp
// Observer interface
class ISensorObserver {
public:
    virtual ~ISensorObserver() = default;
    virtual void onNewReading(const SensorReading& reading) = 0;
};

// Subject/Observable
class SensorSubject {
    std::vector<ISensorObserver*> observers_;
public:
    void attach(ISensorObserver* observer) {
        observers_.push_back(observer);
    }
    void detach(ISensorObserver* observer) {
        observers_.erase(
            std::remove(observers_.begin(), observers_.end(), observer),
            observers_.end());
    }
    void notify(const SensorReading& reading) {
        for (auto* obs : observers_) {
            obs->onNewReading(reading);
        }
    }
};

// Concrete observers with independent concerns
class SafetyMonitorObserver : public ISensorObserver {
public:
    void onNewReading(const SensorReading& r) override {
        if (r.value > SAFETY_THRESHOLD) triggerSafeStop();
    }
};

class LoggingObserver : public ISensorObserver {
public:
    void onNewReading(const SensorReading& r) override {
        logToTelemetry(r);
    }
};
```

**Key Points**

- This is precisely the structural pattern that pub-sub middleware (ROS 2 topics) implements at the inter-process level—understanding Observer at the object-oriented design level clarifies why pub-sub middleware behaves the way it does (multiple independent subscribers, publisher unaware of subscriber count), and is directly applicable *within* a single process where multiple internal components need the same sensor update without middleware overhead.
- Because `notify()` here calls observers synchronously and in registration order, a slow or blocking observer (e.g., `LoggingObserver` performing disk I/O) directly delays every other observer's notification, including `SafetyMonitorObserver`—this is a critical robotics-specific concern absent from typical GUI-event-driven Observer use cases, where such delays are rarely safety-relevant.

### Event-Driven Design Beyond Classic Observer

Robotics event-driven architectures typically extend beyond the classic synchronous Observer pattern into asynchronous, queued event processing to address the timing and backpressure concerns synchronous notification introduces:

```mermaid
graph TD
    A[Sensor Driver] -->|publishes event| B[Event Queue/Bus]
    B --> C[Safety Monitor Handler<br/>highest priority, dedicated thread]
    B --> D[State Estimator Handler]
    B --> E[Logging Handler<br/>lowest priority, can be dropped under load]
```

**Key Points**

- Decoupling notification from processing via an event queue prevents one slow handler from blocking others—each handler processes events from its own queue (or a shared queue with priority scheduling) at its own pace, rather than the publisher/subject blocking until every observer's callback returns.
- This introduces its own timing consideration: **queue depth and processing latency become part of the system's timing behavior** and must be bounded and monitored, particularly for safety-relevant handlers—an unbounded queue backing up under load can silently introduce arbitrary latency into a nominally "event-driven, low-latency" architecture.

### Priority and Criticality in Event Dispatch

**Key Points**

- Not all observers/handlers are equally time-critical—a safety monitor reacting to a sensor threshold breach has fundamentally different latency requirements than a logging handler recording the same reading for later analysis, yet a naive Observer implementation treats all observers identically.
- Robotics event-driven designs commonly implement **priority-based dispatch**, ensuring safety-relevant handlers are notified first (or via a dedicated, higher-priority execution context) rather than relying on registration order, which is an implementation accident rather than a deliberate priority decision.

**Example: priority-aware dispatch**

```cpp
enum class HandlerPriority { Safety, Control, Logging };

class PrioritizedSensorSubject {
    std::multimap<HandlerPriority, ISensorObserver*> observers_;
public:
    void attach(HandlerPriority p, ISensorObserver* observer) {
        observers_.insert({p, observer});
    }
    void notify(const SensorReading& reading) {
        // std::multimap iterates in key order: Safety handlers notified first
        for (auto& [priority, obs] : observers_) {
            obs->onNewReading(reading);
        }
    }
};
```

**Key Points**

- Even with priority ordering, a synchronous dispatch model still means a safety handler's response is delayed by however long it takes to iterate to it—for genuinely hard real-time safety response, the architecturally preferred pattern is a fully independent, higher-priority-scheduled safety monitor path (as discussed in layered architecture's cross-cutting safety monitor placement) rather than relying on careful ordering within a shared Observer dispatch mechanism.

### Backpressure and Overload Handling

**Key Points**

- High-frequency sensor sources (IMUs at 1kHz+, high-resolution cameras) can produce events faster than some observers/handlers can process them—the architecture must explicitly define backpressure behavior: drop old events in favor of new ones (appropriate for state-representing data like the latest pose estimate), drop new events until capacity is available (appropriate when every event's content matters, e.g., discrete fault events), or block the publisher (rarely appropriate in robotics, since it can propagate delay back into a sensor driver's real-time loop).
- This directly parallels the QoS `history`/`keep_last(N)` vs. `keep_all` configuration decisions in publish-subscribe middleware—Observer-pattern-based in-process event handling should apply the same deliberate reasoning about which policy fits each data type, rather than defaulting to unbounded queuing (which risks unbounded memory growth and latency) or naive dropping (which risks silently losing safety-relevant events).

### Event Ordering and Timestamp Consistency

**Key Points**

- When multiple sensor sources feed into observers/handlers performing sensor fusion, the *order* in which events are delivered and the *timestamps* attached to them must be handled consistently—an observer receiving a camera event and a lidar event slightly out of their true temporal order (due to independent queuing/processing delays) can produce incorrect fusion results if the fusion logic assumes delivery order matches true event order rather than explicitly using event timestamps.
- This connects directly to the clock synchronization concerns raised in publish-subscribe architecture design—event-driven sensor processing should key logic off of embedded event timestamps rather than assumed delivery order, particularly across sensor sources with independent, potentially variable processing latencies.

### Testability Benefits of Observer/Event-Driven Design

**Key Points**

- Because observers/handlers register against an abstract interface (as in the HAL design patterns discussed for hardware abstraction), a test can attach a test-specific observer to a `SensorSubject` and directly assert on received events, or inject synthetic sensor events into an event bus to validate handler logic—without requiring the actual physical sensor or its driver to be present, directly supporting component-level and simulation-based test strategies.

### Common Anti-Patterns

- **Synchronous, blocking Observer notification with no priority distinction**, allowing a slow or misbehaving observer (e.g., one performing blocking I/O) to delay a safety-relevant observer's notification.
- **Unbounded event queues** without an explicit backpressure policy, risking unbounded memory growth and unpredictable latency under sensor burst conditions.
- **Relying on delivery order as a proxy for true event temporal order** across independently-queued sensor sources, rather than using embedded timestamps for fusion logic that depends on true chronological ordering.
- **Embedding safety-relevant reaction logic as "just another observer" in a shared, non-prioritized dispatch mechanism**, rather than architecting it with independent, higher-priority execution as the cross-cutting safety monitor pattern recommends.
- **No monitoring of queue depth/processing latency for event-driven handlers**, leaving a silently growing backlog undetected until it manifests as an unexplained system-wide latency or fault.

**Conclusion**

Observer and event-driven design provide the structural foundation for how sensor data reaches its multiple consumers in a robotic system, extending from the classic synchronous Observer pattern (useful for simple in-process fan-out) to asynchronous, priority-aware, backpressure-managed event dispatch appropriate for the mixed-criticality, high-frequency data streams robotics systems actually handle. The core robotics-specific disciplines are: explicitly prioritizing safety-relevant observers rather than relying on incidental registration order (and preferring architecturally independent safety-monitor execution for genuinely hard real-time response), defining explicit backpressure policy per data type rather than defaulting to unbounded queuing, and keying fusion logic off embedded event timestamps rather than assumed delivery order across independently-processed sensor sources.

**Related Topics**

- Publish-Subscribe and Message-Passing Architectures
- Layered and Modular Architectures for Robotic Systems (independent safety monitor placement)
- Design Patterns for Hardware Abstraction Layers
- Clock synchronization and sensor fusion timing
- State Machines and Behavior Trees
- Real-time scheduling and worst-case execution time analysis