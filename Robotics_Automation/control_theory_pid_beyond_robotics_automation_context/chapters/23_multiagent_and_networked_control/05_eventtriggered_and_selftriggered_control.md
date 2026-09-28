## Event-Triggered and Self-Triggered Control

### Overview

Event-triggered and self-triggered control are alternatives to conventional periodic (time-triggered) sampling, in which control updates or network transmissions occur only when a defined condition warrants them, rather than on a fixed clock. These paradigms reduce computation and communication load — particularly valuable in networked and multi-agent systems with constrained bandwidth or shared processing resources — while introducing distinct analysis and design challenges compared to classical periodic control.

### Periodic vs. Event-Driven Paradigms

```mermaid
flowchart TD
    A[Periodic/Time-Triggered] --> B[Fixed-rate sampling and control update, regardless of system state]
    C[Event-Triggered] --> D[Update occurs when a measured condition crosses a threshold]
    E[Self-Triggered] --> F[Next update time is computed in advance based on a model, without continuous monitoring]
```

**Key Points:**

- Classical digital control almost universally uses periodic sampling: a fixed sample rate chosen conservatively (fast enough) to handle worst-case system behavior
- Event-triggered and self-triggered control instead aim to sample/transmit/compute only as often as actually needed given the current system behavior, reducing average resource usage
- Both paradigms are especially relevant in networked and multi-agent control, where communication bandwidth (not computation) is often the binding constraint

### Event-Triggered Control

**Core Idea:** Continuously (or at a very fast fixed rate, in digital implementation) monitor a triggering condition; when the condition is violated, execute a control update (compute new control input, and/or transmit a message over the network).

**General Triggering Condition Structure**

A common form of triggering condition compares the current measured state error against a threshold:

$$\|e(t)\| = \|x(t) - x(t_k)\| > \sigma$$

Where $x(t)$ is the current true state, $x(t_k)$ is the state at the last triggering event, and $\sigma$ is a design threshold. When this condition is violated, a new event fires: a new measurement/transmission occurs, and $t_k$ is updated to the current time.

```mermaid
flowchart TD
    A[Continuously monitor state error e_t] --> B{"Error exceeds threshold sigma?"}
    B -->|No| A
    B -->|Yes| C[Trigger Event: Transmit/Update Control]
    C --> D[Reset error reference to current state]
    D --> A
```

**Key Points:**

- Requires continuous (or very fast) monitoring of the triggering condition, which in a digital implementation is often approximated by sampling at a rate much faster than the expected event rate — sometimes called "sample-and-hold" event triggering
- The threshold $\sigma$ directly trades off communication/computation frequency against tracking/control accuracy: a larger threshold reduces event frequency but allows more state deviation before correction
- Common variants include **absolute error triggering** (as above), **relative error triggering** (threshold scaled by the magnitude of the state itself), and **Lyapunov-based triggering** (event fires when a Lyapunov function's decrease condition is at risk of violation)

### Self-Triggered Control

**Core Idea:** Rather than continuously monitoring a condition, the controller computes — at the time of the current update — when the *next* update should occur, based on a model of the system's dynamics and worst-case disturbance/uncertainty bounds. No continuous monitoring is required between updates.

```mermaid
flowchart TD
    A[At time tk: Compute control update] --> B[Using system model and bounds, compute next trigger time tk+1]
    B --> C[Sleep/idle until tk+1 - no monitoring needed]
    C --> D[At tk+1: Compute new control update]
    D --> B
```

**Key Points:**

- Eliminates the need for continuous state monitoring between events, which can be advantageous for resource-constrained embedded systems (e.g., battery-powered sensor nodes) where even monitoring hardware costs power/computation
- Since no monitoring occurs between updates, the next-trigger-time computation must be based on worst-case bounds (e.g., a bound on disturbance magnitude, or Lipschitz bounds on the dynamics) to guarantee that the triggering condition (had it been continuously monitored) would not have been violated before the computed next update time
- Generally more conservative than true event-triggered control, since it must guarantee safety/stability without the benefit of continuous monitoring — the self-triggered update rate is typically higher (i.e., updates occur more often) than an idealized continuously-monitored event-triggered scheme would require, given the same guarantees
- [Unverified] The degree of conservatism depends heavily on how tight the available bounds on disturbance/model uncertainty are; tighter bounds allow the self-triggering mechanism to schedule less frequent updates while still guaranteeing the same stability margin.

### Comparison: Periodic vs. Event-Triggered vs. Self-Triggered

| Aspect | Periodic | Event-Triggered | Self-Triggered |
| --- | --- | --- | --- |
| Monitoring requirement | None (fixed clock) | Continuous (or fast sampling) | None between updates |
| Update frequency | Fixed, worst-case-driven | Adapts to actual system behavior | Adapts, but conservatively (bound-driven) |
| Communication/computation load | Potentially high (conservative fixed rate) | Generally lower, state-dependent | Generally lower, but higher than ideal event-triggered |
| Implementation complexity | Low | Moderate (requires monitoring hardware/software) | Higher (requires predictive next-trigger computation) |
| Suitability | Well-understood, simple systems | Bandwidth/computation-constrained networked systems | Systems where continuous monitoring itself is costly (e.g., wireless sensor nodes) |

### Stability Analysis Considerations

Because event-triggered and self-triggered systems do not update at fixed intervals, classical periodic-sampling stability analysis tools (e.g., standard discrete-time control theory assuming a fixed sample period) do not directly apply.

**Key Points:**

- Stability is commonly analyzed using Lyapunov-based methods, where the triggering condition is explicitly designed to ensure the Lyapunov function continues to decrease (or stays bounded) despite the inter-event state error
- A critical property that must be verified for any triggering design is the absence of **Zeno behavior**: an infinite number of triggering events occurring within a finite time interval, which would make the scheme practically unimplementable
- [Unverified] Formal Zeno-exclusion proofs typically require establishing a strictly positive minimum inter-event time (a lower bound on the time between consecutive events); the specific technique for establishing this bound varies by the particular triggering condition and system dynamics, and is a standard requirement in the event-triggered control literature rather than an optional refinement.

### Application in Networked and Multi-Agent Control

**Key Points:**

- In consensus-based multi-robot systems, event-triggered communication allows agents to only broadcast their state to neighbors when it has changed sufficiently, substantially reducing network traffic compared to fixed-rate broadcasting — particularly valuable in large-scale swarms or bandwidth-constrained wireless networks
- Self-triggered approaches are attractive for battery-powered wireless sensor nodes in distributed sensing/control applications, where the energy cost of periodic wake-and-transmit cycles is a primary design constraint
- Both paradigms interact with the network delay and packet loss effects discussed under networked control systems: an event/self-triggered message can still be delayed or lost in transit, requiring the same categories of compensation (state prediction, safety fallback) as periodic NCS designs

```mermaid
flowchart LR
    A[Agent Local State] --> B{Trigger Condition Met?}
    B -->|Yes| C[Transmit State to Neighbors]
    B -->|No| D[No Transmission - Neighbors use last received value]
    C --> E[Neighbor Consensus Update]
    D --> E
```

### Practical Example: Simplified Event-Triggered Sampling Logic

**Example:**

```python
# Simplified event-triggered control update logic
class EventTriggeredController:
    def __init__(self, threshold):
        self.threshold = threshold
        self.last_triggered_state = None
        self.last_control_output = None

    def step(self, current_state):
        if self.last_triggered_state is None:
            error = float('inf')  # force initial trigger
        else:
            error = abs(current_state - self.last_triggered_state)

        if error > self.threshold:
            # Trigger event: recompute control and update reference state
            self.last_control_output = self.compute_control(current_state)
            self.last_triggered_state = current_state

        # Between events, hold the last computed control output
        return self.last_control_output

    def compute_control(self, state):
        # Placeholder for actual control law (e.g., PID, state feedback)
        raise NotImplementedError
```

[Unverified] This pseudocode illustrates the conceptual triggering logic only; a rigorous implementation requires a formally derived threshold and triggering condition (typically from a Lyapunov-based stability analysis) to guarantee stability and exclude Zeno behavior, neither of which is provided by this simplified example — the threshold here is illustrative, not derived from any specific stability guarantee.

### Common Pitfalls

- **Arbitrary threshold selection without stability analysis**: Choosing a triggering threshold based on intuition alone, without a formal stability/Lyapunov-based derivation, risks either excessive triggering (defeating the purpose) or insufficient triggering (risking instability)
- **Ignoring Zeno behavior in design**: Some naive triggering condition designs can theoretically produce infinitely many events in finite time; verifying a minimum inter-event time is a necessary design step, not an optional check
- **Assuming self-triggered guarantees hold under model mismatch**: Self-triggered scheduling relies on model-based worst-case bounds; if actual disturbances or dynamics exceed the assumed bounds, the computed next-trigger time may be too conservative or, worse, unsafe
- **Treating event-triggered messages as delay-free**: Even though a message is sent only "when needed," it is still subject to the same network delay/packet loss effects as periodic messages, and must be handled accordingly on the receiving end

### Related Topics

- Lyapunov stability analysis for hybrid/event-driven systems
- Zeno behavior exclusion and minimum inter-event time bounds
- Networked control systems and time delay effects
- Consensus algorithms and event-triggered communication for multi-robot systems
- Sampled-data control theory and classical periodic sampling design
- Energy-aware control for battery-powered wireless sensor networks