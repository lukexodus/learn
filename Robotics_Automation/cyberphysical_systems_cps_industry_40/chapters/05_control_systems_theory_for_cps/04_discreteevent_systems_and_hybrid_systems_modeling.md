## Discrete-Event Systems and Hybrid Systems Modeling


### Overview

The control systems theory covered in prior material — PID control, state-space representation — models system behavior using continuous-valued state variables evolving according to differential equations, appropriate for describing physical dynamics such as position, velocity, or temperature. However, many aspects of Cyber-Physical Systems are more naturally described by **discrete events**: a machine transitioning between operating modes (idle, running, faulted), a conveyor system responding to part-arrival sensors, or a batch process moving through sequential phases. Discrete-event systems (DES) theory and hybrid systems modeling provide the formal frameworks for representing and analyzing these event-driven and mixed continuous/discrete behaviors, which are pervasive in industrial automation.

### Discrete-Event Systems (DES)

**Defining characteristic**

A discrete-event system's state changes only at discrete points in time, triggered by the occurrence of **events** (rather than evolving continuously according to a differential equation). Between events, the system state remains constant. This is fundamentally distinct from the continuous-time state evolution of the $\dot{x} = Ax + Bu$ systems discussed in state-space representation.

**Formal representation: Finite State Machines (FSM) / Finite Automata**

The most common formalism for modeling discrete-event behavior, defined by a tuple $(Q, \Sigma, \delta, q_0, F)$:

- $Q$ — a finite set of **states**
- $\Sigma$ — a finite set of possible **events** (the "alphabet")
- $\delta: Q \times \Sigma \to Q$ — the **transition function**, defining which state results from a given event occurring in a given state
- $q_0$ — the **initial state**
- $F$ — a set of designated **final/accepting states** (relevant in formal language theory applications; in industrial control contexts, often less emphasized than the transition structure itself)

```mermaid
flowchart LR
    Idle((Idle)) -->|start_command| Running((Running))
    Running -->|stop_command| Idle
    Running -->|fault_detected| Faulted((Faulted))
    Faulted -->|reset_command| Idle
    Running -->|cycle_complete| Idle
```

**Industrial application: sequential control logic**

DES modeling directly underlies common industrial control programming patterns:

- **Ladder logic** (widely used in PLC programming) implicitly encodes state-machine-like behavior through interlocking rung logic, latches, and seal-in circuits
- **Sequential Function Charts (SFC)**, a graphical programming language standardized under IEC 61131-3 (the standard governing PLC programming languages generally), explicitly represents discrete-event sequential control as a series of **steps** (analogous to states) connected by **transitions** (conditions that must be satisfied to advance to the next step), directly mirroring the finite-state-machine formalism in an industrially standardized, graphically programmable form

```mermaid
flowchart TB
    S1[Step 1: Initialize] -->|Transition: sensors ready| S2[Step 2: Load Part]
    S2 -->|Transition: part detected| S3[Step 3: Process Part]
    S3 -->|Transition: process timer elapsed| S4[Step 4: Eject Part]
    S4 -->|Transition: eject confirmed| S1
```

### Petri Nets

A more expressive formalism than basic finite state machines, particularly well suited to modeling **concurrent** and **parallel** processes — a common characteristic of manufacturing systems where multiple machines or process steps may operate simultaneously and interact through shared resources.

**Structural elements**:

- **Places** — represent conditions or resource states (depicted as circles)
- **Transitions** — represent events that can occur, changing the distribution of tokens (depicted as bars/rectangles)
- **Tokens** — represent the presence of a condition or availability of a resource, residing in places (depicted as dots within place circles)
- **Arcs** — connect places to transitions and transitions to places, defining the flow structure

A transition **fires** when all its input places contain at least the required number of tokens, consuming tokens from input places and depositing tokens into output places.

```mermaid
flowchart LR
    P1((Place 1: Part Available - token)) --> T1[Transition: Load]
    P2((Place 2: Machine Idle - token)) --> T1
    T1 --> P3((Place 3: Machine Processing))
    P3 --> T2[Transition: Complete]
    T2 --> P4((Place 4: Part Done))
    T2 --> P5((Place 5: Machine Idle))
```

**Why Petri nets matter for CPS**: unlike a simple finite state machine (which represents a single sequential thread of state), Petri nets naturally represent **concurrency** (multiple transitions can be enabled and fire independently), **synchronization** (a transition requiring tokens from multiple places models the synchronization of multiple concurrent processes/resources), and **resource sharing** (a place representing a limited resource, such as a single shared machine, can only supply tokens to one consuming transition's firing at a time) — capabilities essential for accurately modeling real manufacturing systems with multiple interacting machines, buffers, and shared resources, which a single-threaded finite state machine cannot naturally express without significant state-space explosion (since every possible combination of concurrent sub-system states would need to be enumerated as a single combined state).

[Fact] Petri nets and their extensions (colored Petri nets, timed Petri nets) are well-established, formally analyzable tools in manufacturing systems engineering specifically because they support rigorous verification of properties such as **deadlock freedom** (proving the system can never reach a state where no further transitions can fire, representing a manufacturing line stall) and **boundedness** (proving buffer/queue places never exceed a specified capacity) — properties of direct practical importance in production line design.

### Hybrid Systems

**Defining characteristic**

Many real Cyber-Physical Systems exhibit **both** continuous dynamics (governed by differential equations, as in state-space/PID control) **and** discrete event-driven mode switching (governed by DES-like logic) — these are termed **hybrid systems**. A hybrid system's overall behavior alternates between periods of continuous evolution within a given discrete mode, punctuated by instantaneous discrete transitions between modes, often triggered when the continuous state crosses a specified threshold (a "guard condition").

**Canonical example: a thermostat-controlled heating system**

- **Discrete modes**: {Heating ON, Heating OFF}
- **Continuous dynamics within each mode**: temperature evolves according to a differential equation specific to that mode (e.g., $\dot{T} = -k(T - T_{ambient}) + Q_{heat}$ when ON, versus $\dot{T} = -k(T - T_{ambient})$ when OFF)
- **Discrete transitions**: switching from OFF to ON when $T$ drops below a lower threshold; switching from ON to OFF when $T$ rises above an upper threshold — these threshold-crossing events are precisely the "guard conditions" triggering discrete mode transitions

```mermaid
flowchart LR
    OFF((Mode: OFF - T decays toward ambient)) -->|Guard: T less than T_low| ON((Mode: ON - T rises toward setpoint))
    ON -->|Guard: T greater than T_high| OFF
```

**Hybrid Automaton formalism**

The formal mathematical representation of a hybrid system extends the finite-automaton concept by associating each discrete state ("location" or "mode") with a continuous differential equation governing state evolution while in that mode, plus **guard conditions** (conditions on the continuous state that enable a discrete transition) and **reset maps** (specifying how continuous state variables may be reinitialized upon a discrete transition, such as a velocity reversing sign upon an idealized bounce/collision event).

```mermaid
flowchart TB
    subgraph Mode1["Mode: Location 1"]
        Dyn1[Continuous dynamics: x-dot = f1 of x,u]
    end
    subgraph Mode2["Mode: Location 2"]
        Dyn2[Continuous dynamics: x-dot = f2 of x,u]
    end
    Mode1 -->|Guard g1: condition on x; Reset: r1 of x| Mode2
    Mode2 -->|Guard g2: condition on x; Reset: r2 of x| Mode1
```

### Hybrid Systems in Industrial CPS Applications

Hybrid systems modeling is particularly relevant to:

- **Batch process control** — a chemical batch process moves through discrete phases (fill, heat, react, cool, drain), each governed by distinct continuous dynamics (temperature/pressure/concentration evolution equations specific to that phase), with discrete transitions triggered by process completion conditions (timer elapsed, setpoint reached, sensor threshold crossed)
- **Robotic manipulators with contact/collision events** — continuous motion dynamics interrupted by discrete, instantaneous events (contact with a surface, grasping an object), where the reset map captures the discontinuous velocity/force change at the moment of contact
- **Mode-switching control systems** — a motion control system that switches between different control laws depending on operating regime (e.g., a coarse, fast-approach control law followed by a fine, precision-positioning control law upon reaching proximity to a target position) — a common pattern in precision manufacturing and robotics
- **Safety interlock systems** — a machine's continuous operation is interrupted by discrete safety-triggered mode transitions (e.g., an emergency stop event immediately transitioning the system from "Running" continuous dynamics to a "Stopped" mode with different, safety-constrained dynamics)

### Verification and Analysis Challenges

Hybrid systems present distinctive analytical challenges not present in purely continuous or purely discrete systems:

- **Zeno behavior** — a pathological (and physically unrealizable) phenomenon where a hybrid system model predicts an infinite number of discrete transitions occurring within a finite time interval (a classic example being an idealized bouncing ball with a coefficient of restitution model that predicts infinitely many, infinitesimally-spaced bounces before coming to rest) — [Fact] this is a recognized modeling artifact requiring specific mathematical handling (such as introducing a minimum dwell time between transitions, or transitioning to a different dynamic regime once bounce amplitude falls below a threshold) rather than a genuine physical behavior, and its presence in a model is generally considered a sign the model requires refinement for practical simulation/analysis purposes
- **Reachability analysis** — determining whether a hybrid system can reach a specified (typically unsafe) region of its combined discrete-continuous state space from a given initial condition, a computationally challenging problem central to formal safety verification of hybrid CPS, particularly relevant to safety-critical industrial applications where formal guarantees of never reaching a hazardous state are desired
- **State-space explosion** — as with pure discrete-event systems (particularly relevant to Petri net-based models of complex, highly concurrent manufacturing systems), the number of possible combined discrete-continuous states/modes can grow rapidly with system complexity, posing scalability challenges for exhaustive formal verification techniques

### Comparative Framework Summary

| Formalism | State Type | Best Suited For | Key Analytical Concern |
| --- | --- | --- | --- |
| Finite State Machine | Discrete only | Sequential control logic (single thread) | State/transition completeness |
| Petri Net | Discrete (token-based) | Concurrent, resource-sharing manufacturing processes | Deadlock freedom, boundedness |
| Hybrid Automaton | Discrete + Continuous | Systems combining physical dynamics with mode-switching logic | Zeno behavior, reachability |
| State-Space (continuous) | Continuous only | Physical dynamics without discrete mode switching | Stability, controllability/observability |

### Modeling Approach Selection Flow

```mermaid
flowchart TD
    A[Characterize system behavior] --> B{Purely continuous physical dynamics, no discrete mode changes?}
    B -- Yes --> C[Use continuous state-space / classical control methods]
    B -- No, discrete events/modes present --> D{Continuous dynamics also present within modes?}
    D -- No, purely discrete/sequential --> E{Concurrent/parallel processes or shared resources involved?}
    E -- Yes --> F[Petri Net modeling]
    E -- No, single sequential thread --> G[Finite State Machine / Sequential Function Chart]
    D -- Yes, mixed discrete and continuous --> H[Hybrid Automaton modeling]
    H --> I[Analyze for Zeno behavior and verify reachability/safety properties]
```

### Common Pitfalls in Discrete-Event and Hybrid Systems Modeling

- **Modeling inherently concurrent processes with a single finite state machine**: attempting to represent multiple simultaneously operating machines or resources as a single sequential state machine leads to state-space explosion (every possible combination of sub-system states must be enumerated as a distinct combined state) — a strong signal that Petri net modeling (which natively represents concurrency without this combinatorial blow-up) is the more appropriate formalism.
- **Overlooking guard condition completeness in hybrid automata**: failing to define guard conditions that collectively and correctly partition the continuous state space, potentially leaving gaps (states where no transition is defined despite requiring one) or overlaps (states satisfying multiple guard conditions simultaneously, creating non-deterministic or undefined behavior).
- **Ignoring Zeno behavior in physical system models**: constructing a hybrid model that produces mathematically predicted infinite discrete transitions in finite time without recognizing this as a modeling artifact requiring refinement, potentially leading to simulation failures or non-physical analytical conclusions if not addressed.
- **Neglecting formal verification for safety-critical discrete/hybrid logic**: relying solely on informal testing/simulation for safety-critical sequential or hybrid control logic (e.g., safety interlock sequencing) rather than applying available formal verification techniques (deadlock/reachability analysis) capable of providing guarantees that testing alone generally cannot provide, given testing's inherent limitation of only exercising a finite subset of possible execution paths.

**Related Topics**

- IEC 61131-3 PLC programming languages (Sequential Function Chart, Ladder Logic, Structured Text)
- State-space representation and modern control (continuous-dynamics foundation for hybrid systems)
- Formal verification methods for safety-critical industrial control systems
- Batch process control architecture (ISA-88 standard)
- Model Predictive Control (MPC) extensions for hybrid/switched systems
- Embedded system architecture fundamentals (execution models underlying discrete-event control implementation)