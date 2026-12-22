## Models of Computation: Dataflow, Discrete Event, and Synchronous Reactive


### Overview

A **Model of Computation (MoC)** is a set of rules that defines how the components of a model execute, how they communicate, and how time and concurrency are interpreted. A MoC gives the *semantics* of a modeling language: two models with identical block diagrams can behave differently under different MoCs. In the terminology of the Ptolemy project (UC Berkeley), a MoC is the "operational semantics" that governs the interaction among **actors** (components) through **ports** and **channels**, coordinated by a **director** (the entity that implements the MoC).

This item covers three MoCs central to Cyber-Physical Systems (CPS) and Industry 4.0 design:

- **Dataflow (DF)**: actors fire when input data are available; ordering is determined by data dependencies. Variants include Kahn Process Networks (KPN), Synchronous Dataflow (SDF), and Dynamic Dataflow (DDF).
- **Discrete Event (DE)**: actors communicate through time-stamped events processed in timestamp order. It is the basis for hardware description simulation and network simulation.
- **Synchronous Reactive (SR)**: computation proceeds in logical instants, and all actors react simultaneously and instantaneously per tick, with a fixed-point semantics for feedback. It is the basis of Lustre, Esterel, and SCADE.

CPS combine software, networks, and physical processes, so no single MoC fits every part. Heterogeneous modeling composes several MoCs hierarchically.

**Key Points**

- A MoC defines **concurrency, communication, and time semantics**, and determines which properties (determinism, boundedness, schedulability, deadlock freedom) can be analyzed.
- **Dataflow** models suit signal processing and streaming computation; **DE** models suit systems with timed, sporadic events; **SR** models suit deterministic, safety-critical control.
- Expressiveness and analyzability trade off against each other: more restrictive MoCs (e.g., SDF) permit static scheduling and boundedness proofs, while more general MoCs (e.g., KPN, DDF) make some questions undecidable.
- **Determinism** is a property of the MoC, not of the implementation language. Lee's "The Problem with Threads" argument is that unconstrained threads give up determinism, while well-chosen MoCs preserve it.
- Semantics of the same-named MoC differ among tools (Ptolemy II, Simulink, LabVIEW, SystemC, AADL, SCADE), so tool documentation is authoritative.

### Foundations: What a MoC Specifies

| Dimension | Question Answered |
| --- | --- |
| **Component model** | What is an actor? What are its ports, state, and firing rules? |
| **Communication** | Are channels FIFO queues, wires, shared variables, or events? Bounded or unbounded? Blocking or non-blocking? |
| **Concurrency** | Which actors may execute in parallel? What is the ordering rule? |
| **Time** | Is there a notion of time? Is it logical (ticks), model time (timestamps), or physical (wall-clock)? |
| **Determinism** | Does the same input always yield the same output? |
| **Scheduling** | Is the schedule computed statically, dynamically, or fixed by the semantics? |
| **Composition** | How are sub-models nested, and how do different MoCs interact at boundaries? |

#### Actor-Oriented Modeling

In actor-oriented design, components are **concurrent actors** that communicate only through ports, and the MoC lives in the director rather than in the actors. This allows an actor to be reused under different MoCs where its behavior remains meaningful. Contrast this with object-oriented design, where components interact through method calls and the control flow is embedded in the code.

```mermaid
flowchart LR
    subgraph DIR[Director: implements the MoC]
        A[Actor A] -->|channel| B[Actor B]
        B -->|channel| C[Actor C]
        C -->|feedback channel| A
    end
    ENV[Environment: sensors and actuators] --> A
    C --> ENV
```

#### The Tagged Signal Model

Lee and Sangiovanni-Vincentelli's **tagged signal model** provides a common framework for comparing MoCs. A **signal** is a set of **events**, each an (tag, value) pair:

$$e = (t, v), \qquad t \in \mathcal{T},\ v \in \mathcal{V}$$

The tag set $\mathcal{T}$ and its ordering define the MoC's notion of time and causality:

| MoC | Tag Set $\mathcal{T}$ | Ordering |
| --- | --- | --- |
| **Kahn / dataflow** | Natural numbers (sequence positions) | Total order per channel; no order across channels |
| **Discrete event** | Real numbers (model time), often with a microstep index | Total order across all events |
| **Synchronous reactive** | Natural numbers (tick index) shared by all signals | Events at the same tick are simultaneous |
| **Continuous time** | Real numbers | Signals defined for all $t$ |

### Dataflow Models of Computation

#### General Principle

In a dataflow model, a program is a directed graph. **Nodes** are actors and **arcs** are FIFO channels carrying **tokens**. An actor **fires** when its **firing rule** is satisfied, meaning enough tokens are available on its inputs. Firing consumes input tokens and produces output tokens. Timing does not appear in the semantics, and only the *ordering of tokens on each channel* is defined.

#### Kahn Process Networks (KPN)

A KPN consists of **sequential processes** communicating over **unbounded FIFO channels** with:

- **Blocking reads**: a process that tries to read from an empty channel waits (it cannot test a channel for emptiness).
- **Non-blocking writes**: writes always succeed since the channel is unbounded.

Under these rules the network is **determinate**: the sequence of tokens on every channel is independent of process execution speed and scheduling. Mathematically, each process is a **continuous function** on sequences under the prefix ordering, and the network's behavior is the **least fixed point** of the composed system of equations:

$$X = F(X)$$

where $X$ is the tuple of channel histories and $F$ combines the process functions. Kahn's theorem guarantees a unique least fixed point when all processes are monotonic and continuous.

Practical issues with KPN include:

- **Unbounded channel memory**: a KPN can require unbounded buffers, and whether a given KPN executes in bounded memory is undecidable in general.
- **Scheduling under bounded buffers** (Parks' algorithm): begin with small capacities and increase them only when an artificial deadlock is detected, which executes any bounded KPN in bounded memory where one exists.

#### Synchronous Dataflow (SDF)

**SDF** (Lee and Messerschmitt, 1987) restricts each actor to a **fixed, statically known number of tokens consumed and produced** on each port per firing. This makes the model **statically analyzable**.

For an edge from actor $a$ to actor $b$, let $p$ be the tokens produced by $a$ per firing and $c$ the tokens consumed by $b$ per firing. The **balance equation** requires that in one schedule iteration:

$$r_a \cdot p = r_b \cdot c$$

where $r_a$ and $r_b$ are the numbers of firings of $a$ and $b$. Collecting one such equation per edge gives, in matrix form, the **topology matrix** $\Gamma$ (rows = edges, columns = actors, entries = net token production):

$$\Gamma\,\vec{r} = \vec{0}$$

- A **consistent** SDF graph has a non-trivial integer solution $\vec{r} > 0$, the **repetitions vector**, whose smallest such solution determines one schedule period.
- An inconsistent graph (no positive solution) requires unbounded buffer growth or starvation.
- Consistency is necessary, but not sufficient. The graph must also be **deadlock-free**: enough initial tokens (delays) must exist on feedback loops so that a valid firing order exists.

#### Worked Example: SDF Repetitions Vector and Schedule

Consider a chain of three actors in a sensor-processing pipeline: a Sampler $A$, a Decimating Filter $B$, and a Packetizer $C$.

- $A$ produces 1 token per firing (a sample).
- $B$ consumes 4 tokens and produces 1 token per firing.
- $C$ consumes 2 tokens per firing and produces none.

Balance equations:

$$r_A \cdot 1 = r_B \cdot 4 \qquad\text{(edge A→B)}$$



$$r_B \cdot 1 = r_C \cdot 2 \qquad\text{(edge B→C)}$$

Choose $r_C = 1$. Then $r_B = 2$, and $r_A = 8$.

**Output**

The smallest repetitions vector is $\vec{r} = (r_A, r_B, r_C) = (8, 2, 1)$. One valid periodic admissible sequential schedule is:

$$A\,A\,A\,A\,B\,A\,A\,A\,A\,B\,C$$

Minimum buffer sizes for this schedule are 4 tokens on edge A→B and 2 tokens on edge B→C (the maximum accumulated tokens during the schedule). Other valid schedules exist with different buffer requirements, and finding the minimum-memory schedule is an optimization problem. This example assumes no initial tokens and a single processor.

```mermaid
flowchart LR
    A["A: Sampler<br/>produces 1"] -- "1 : 4" --> B["B: Decimator<br/>consumes 4, produces 1"]
    B -- "1 : 2" --> C["C: Packetizer<br/>consumes 2"]
```

#### Related Dataflow Variants

| Variant | Rate Rule | Static Analysis | Expressiveness |
| --- | --- | --- | --- |
| **Homogeneous SDF (HSDF)** | Every rate equals 1 | Equivalent to a marked graph; throughput analysis via maximum cycle mean | Lowest |
| **SDF** | Fixed integer rates | Consistency, deadlock, buffer sizing, static schedule | Low |
| **Cyclo-Static Dataflow (CSDF)** | Rates vary periodically in a fixed cycle | Similar to SDF, with finer buffer bounds | Moderate |
| **Parameterized SDF (PSDF), Scenario-Aware DF (SADF)** | Rates depend on parameters or scenarios | Analysis per configuration or scenario | Moderate to high |
| **Boolean Dataflow (BDF), Dynamic Dataflow (DDF)** | Data-dependent rates | Boundedness and deadlock are undecidable in general | High (Turing-complete) |
| **Kahn Process Network** | Arbitrary, blocking reads | Determinate; boundedness undecidable | Highest among determinate models |

#### Throughput Analysis of SDF

For a strongly connected SDF graph converted to HSDF, the steady-state **iteration period** (assuming unlimited processors and self-timed execution) equals the **maximum cycle mean**:

$$T_{\text{iter}} = \max_{\text{cycles } \gamma} \frac{\sum_{a \in \gamma} \tau_a}{\text{tokens}(\gamma)}$$

where $\tau_a$ is the execution time of actor $a$ and $\text{tokens}(\gamma)$ is the number of initial tokens on the cycle. Throughput is $1/T_{\text{iter}}$. The HSDF expansion can be exponentially larger than the SDF graph, so direct SDF algorithms are used for large models. This analysis assumes fixed actor execution times, and variability requires worst-case or statistical treatment.

#### Where Dataflow Appears in Practice

| Environment | Notes |
| --- | --- |
| **Simulink (discrete/fixed-step blocks)** | A block-diagram model with data dependencies; execution order is determined by sorting, and it is not pure SDF |
| **LabVIEW** | Graphical dataflow; nodes execute when inputs arrive |
| **Ptolemy II SDF/KPN/DDF directors** | Direct implementations of each variant |
| **GNU Radio** | Streaming signal processing flow graphs |
| **Apache Beam, Flink, Kafka Streams** | Stream-processing dataflow at data-center scale, with different semantics (windows, watermarks) |
| **TensorFlow, ONNX** | Computation graphs, structurally dataflow but with differing execution semantics |
| **IEC 61131-3 Function Block Diagram** | Dataflow-style notation, executed under a cyclic scan model |
| **Node-RED** | Flow-based programming for IoT edge integration |

### Discrete Event Models of Computation

#### General Principle

In a **discrete event (DE)** model, actors communicate through **events** that carry a **timestamp** in **model time**. A global **event queue** stores pending events ordered by timestamp. The simulator repeatedly:

1. Removes the earliest event from the queue.
2. Advances model time to that timestamp.
3. Delivers the event to its destination actor(s), which fire and may schedule new events at times $\geq$ the current time.

Model time advances in jumps, and nothing happens between events. The state of the model is the actor states plus the pending event queue.

```mermaid
flowchart TD
    START[Initialize actors and event queue] --> EMPTY{Queue empty or end time reached?}
    EMPTY -->|Yes| STOP[Stop]
    EMPTY -->|No| POP[Remove earliest event: timestamp t]
    POP --> ADV[Advance model time to t]
    ADV --> FIRE[Fire destination actor with event]
    FIRE --> NEW[Actor may schedule new events at time >= t]
    NEW --> EMPTY
```

#### Formal Structure

A DE system can be described as a tuple of timed event sequences. Each event is $(t, v)$ with $t \in \mathbb{R}_{\geq 0}$. The general **DEVS** (Discrete Event System Specification, Zeigler) formalism defines an atomic model as:

$$M = (X,\ Y,\ S,\ \delta_{\text{int}},\ \delta_{\text{ext}},\ \lambda,\ ta)$$

where $X$ are input events, $Y$ output events, $S$ states, $\delta_{\text{int}}$ the internal transition function, $\delta_{\text{ext}}$ the external transition function, $\lambda$ the output function, and $ta : S \to \mathbb{R}_{\geq 0} \cup \{\infty\}$ the time advance function.

#### Simultaneous Events and Superdense Time

A critical semantic issue is **simultaneous events**: several events may have the same timestamp, and causality may require some to be processed before others (a zero-delay feedback loop, for example). Two standard remedies exist:

- **Delta cycles** (VHDL, Verilog, SystemC): events at the same physical time are processed in successive infinitesimal "delta" steps.
- **Superdense (or hybrid) time** (Lee, Zheng): each tag is a pair $(t, n)$ with real time $t$ and integer **microstep** index $n$, ordered lexicographically:

$$(t_1, n_1) < (t_2, n_2) \iff t_1 < t_2 \ \text{ or }\ (t_1 = t_2 \text{ and } n_1 < n_2)$$

Superdense time gives deterministic handling of zero-delay feedback and hybrid discrete-continuous behavior.

Without such a mechanism, results may depend on arbitrary tie-breaking rules, and different simulators may produce different outputs for the same model. Tool implementations differ, so tie-breaking behavior should be checked in each tool's documentation.

#### Zeno Behavior

**Zeno behavior** arises when an infinite number of events occur within a finite model-time interval, so that model time never advances past a limit. Example: a bouncing ball whose bounce intervals shrink geometrically. Simulators typically stall or stop making time progress. Modelers avoid Zeno behavior by adding a minimum event separation, a regularization (for example, a restitution threshold), or by changing the abstraction.

#### Worked Example: Machine with Job Queue

A machine processes jobs. Jobs arrive at times 0, 2, and 3 (in seconds). Each job requires 2.5 s of service. The machine handles one job at a time, FIFO.

The event sequence:

| Model Time | Event | State After | Scheduled |
| --- | --- | --- | --- |
| 0.0 | Arrival J1 | Machine busy with J1, queue empty | Departure J1 at 2.5 |
| 2.0 | Arrival J2 | Queue: [J2] | None new |
| 2.5 | Departure J1 | Machine starts J2, queue empty | Departure J2 at 5.0 |
| 3.0 | Arrival J3 | Queue: [J3] | None new |
| 5.0 | Departure J2 | Machine starts J3, queue empty | Departure J3 at 7.5 |
| 7.5 | Departure J3 | Machine idle | None |

**Output**

Waiting times: J1 waits 0 s, J2 waits $2.5 - 2.0 = 0.5$ s, J3 waits $5.0 - 3.0 = 2.0$ s. Mean waiting time is $(0 + 0.5 + 2.0)/3 \approx 0.833$ s. Machine utilization over $[0, 7.5]$ is $7.5/7.5 = 100\%$ because the machine is continuously busy. A DE simulator computes exactly these values, with no time-stepping error.

For stochastic arrivals, the same structure supports queueing analysis. For an M/M/1 queue with arrival rate $\lambda$ and service rate $\mu$ ($\lambda < \mu$), the mean number in the system is:

$$L = \frac{\rho}{1 - \rho}, \qquad \rho = \frac{\lambda}{\mu}$$

Simulation results should be compared against such closed-form results as a validation step, under the M/M/1 assumptions.

#### Strengths and Limits of DE

| Strengths | Limits |
| --- | --- |
| Efficient for sparse, sporadic events: computation only where events occur | Global event queue is a centralized ordering point, which hinders parallel simulation |
| Natural fit for networks, queues, digital hardware, logistics | Simultaneous-event semantics vary by tool and can hide nondeterminism |
| Exact event timing rather than fixed-step approximation | Zeno behavior and event storms can stall execution |
| Supports timestamps that model physical latency and delays | Distributing the model across processors needs conservative or optimistic synchronization (e.g., Chandy-Misra, Time Warp) |

#### Where DE Appears in Practice

| Environment | Notes |
| --- | --- |
| **VHDL / Verilog / SystemC** | Hardware simulation with delta cycles |
| **ns-3, OMNeT++** | Network simulation |
| **Simulink SimEvents, Arena, AnyLogic, Plant Simulation** | Manufacturing and logistics simulation (discrete-event portions) |
| **Ptolemy II DE director** | Reference implementation with superdense time |
| **Modelica** | Hybrid: continuous-time plus events at `when` clauses |
| **DEVS tools (e.g., PythonPDEVS, DEVSim++)** | Formal DE simulation |
| **Lingua Franca** | Reactor model with deterministic, timestamp-ordered logical time; a modern DE-inspired coordination language |

### Synchronous Reactive Models of Computation

#### General Principle

In the **synchronous reactive (SR)** model, execution proceeds in a sequence of **ticks** (logical instants). In each tick, all signals have a value (or are marked absent), and all actors react **simultaneously and instantaneously**. Communication within a tick is also instantaneous, so an actor's output in tick $n$ can affect another actor's input in the same tick. This is the **synchronous hypothesis**.

The behavior of a network with feedback is defined as a **fixed point**. Let $s$ denote the vector of all signal values in a tick. The system solves:

$$s = F(s, x_n)$$

where $x_n$ are external inputs and $F$ combines all actor functions. Two questions arise: does a solution exist, and is it unique?

#### Fixed-Point Semantics and Causality

Following Edwards and Lee, signal values are elements of a **flat complete partial order** (CPO) with a bottom element $\bot$ ("unknown"), the value **absent**, and ordinary values:

$$\bot \sqsubseteq v \quad \text{for all values } v$$

Actor functions must be **monotonic** with respect to this order. The tick's outcome is the **least fixed point**, computed iteratively from all-unknown:

$$s^{(0)} = \bot, \qquad s^{(k+1)} = F(s^{(k)}, x_n), \qquad s^{*} = \bigsqcup_k s^{(k)}$$

If the least fixed point assigns a value to every signal, the model is **constructive** (well-defined). If some signal stays at $\bot$, the model has a **causality problem**, meaning either an undetermined or a paradoxical dependency cycle.

Example: two actors form a zero-delay loop where $y = \text{not}(x)$ and $x = y$. The least fixed point leaves both at $\bot$, so a constructive compiler or director rejects this model. Adding a unit delay (`pre`) on the feedback path breaks the instantaneous cycle and yields a legal program.

#### Clocks and Presence

Signals may be **absent** in some ticks. The distinction between "absent" (known no value) and "unknown" ($\bot$) is what allows non-strict actors (for example, a multiplexer that only needs the selected input) to resolve feedback cycles that a naive dependency analysis would reject.

#### Worked Example: Tick-by-Tick Evaluation

Consider a machine-safety monitor with three streams:

- `estop` (Boolean input)
- `run_cmd` (Boolean input)
- `motor = run_cmd and not estop`
- `alarm = estop and (false -> pre(motor))` (alarm if e-stop pressed while the motor was running in the previous tick)

| Tick | estop | run_cmd | motor | pre(motor) | alarm |
| --- | --- | --- | --- | --- | --- |
| 0 | F | T | T | F (initial) | F |
| 1 | F | T | T | T | F |
| 2 | T | T | F | T | T |
| 3 | T | F | F | F | F |

**Output**

At tick 2, `motor` is F (because `estop` is asserted), and `alarm` is T since the previous tick's motor value was T. At tick 3 the alarm clears since the motor was already off in tick 2. Every signal is defined in every tick, and the result is identical on every run, which is the determinism guarantee of SR.

#### Implementation and Timing

An SR model is compiled into a **single step function**: read inputs, evaluate equations in a data-dependency order, update memories (`pre` cells), write outputs. The real-time requirement for the synchronous hypothesis to hold is:

$$C_{\text{WCET}}^{\text{step}} \leq T_{\text{tick}}$$

where $C_{\text{WCET}}^{\text{step}}$ is the worst-case execution time of one reaction and $T_{\text{tick}}$ the period at which inputs are sampled. This is analyzable because the generated code typically has bounded loops and no dynamic allocation. The analysis depends on the target processor, compiler, and cache behavior.

#### Where SR Appears in Practice

| Environment | Notes |
| --- | --- |
| **Lustre / SCADE** | Dataflow SR with clock calculus and qualified code generation |
| **Esterel** | Imperative SR with constructive semantics |
| **Signal (Polychrony)** | Multi-clock (polychronous) relational SR |
| **Ptolemy II SR director** | Fixed-point computation with CPO semantics |
| **PLC scan cycle** | Approximates SR (read inputs, execute, write outputs) without formal clock analysis |
| **Lingua Franca (logical time)** | Deterministic reactors, with SR-like behavior at equal tags |
| **Hardware synchronous circuits (RTL)** | Clocked logic is synchronous, with combinational logic settling within each cycle |

### Comparison of the Three Models

| Aspect | Dataflow (SDF/KPN) | Discrete Event | Synchronous Reactive |
| --- | --- | --- | --- |
| **Time model** | None (token order only) | Real-valued timestamps (model time) | Logical ticks |
| **Communication** | FIFO channels of tokens | Timestamped events via global queue | Instantaneous signals (with presence/absence) |
| **Firing trigger** | Token availability | Event arrival | Every tick (or clock-defined ticks) |
| **Determinism** | Yes (KPN, SDF) | Yes if simultaneous events are handled deterministically | Yes, by fixed-point semantics |
| **Static scheduling** | Yes for SDF/CSDF | Not generally (dynamic queue) | Yes (compile-time ordering within a tick) |
| **Boundedness** | Decidable for SDF; undecidable for KPN/DDF | Queue size depends on the model | Bounded by construction |
| **Zero-delay feedback** | Needs initial tokens (delays) | Needs delta cycles or microsteps | Needs constructive fixed-point resolution |
| **Best suited to** | Streaming signal processing, multimedia | Networks, queues, hardware, logistics | Safety-critical control, protocols |
| **Typical analysis** | Consistency, deadlock, buffer sizing, throughput | Simulation, queueing, timing/latency | Model checking, causality, WCET per tick |
| **Weakness** | Weak timing notion | Simulation cost, tie-breaking subtleties | Rigid single-rate assumption unless multi-clock |
| **Typical tools** | Ptolemy II, GNU Radio, LabVIEW | ns-3, OMNeT++, SystemC, Ptolemy II | SCADE, Lustre tools, Esterel |

#### Expressiveness Relationships

- KPN can encode SDF, CSDF, and DDF as special cases.
- DE can simulate a dataflow model by treating token production as timestamped events, at the cost of unnecessary event-queue overhead when timing is irrelevant.
- SR can be embedded in DE by treating each tick as a delta-cycle-like sequence of events at the same timestamp.
- Exact mappings depend on definitions, so translations should be verified rather than assumed.

### Heterogeneous Composition

CPS models combine cyber components (software, networks) with physical dynamics. A standard practice is **hierarchical heterogeneity**: a composite actor at one level uses one MoC internally while presenting the interface of an actor in the enclosing MoC.

| Layer | Suitable MoC |
| --- | --- |
| Physical plant (motors, thermal, hydraulics) | Continuous time (ODE/DAE) |
| Sampled-data controller | SR or discrete-time dataflow |
| Mode logic, supervision | Finite state machines / statecharts (SR semantics) |
| Network and communication | Discrete event |
| Signal-processing pipeline (vision, filtering) | SDF / dataflow |
| Production-system throughput | Discrete event, queueing models |

```mermaid
flowchart TD
    TOP[Top level: Discrete Event director]
    TOP --> NET[Network model: DE]
    TOP --> CTRL[Controller composite: SR director]
    TOP --> PLANT[Plant composite: Continuous-time director]
    CTRL --> FSM[Mode logic: FSM inside SR]
    CTRL --> FILT[Filter: SDF or discrete dataflow]
    PLANT --> ODE[ODE solver with zero-crossing events]
    NET -- timestamped messages --> CTRL
    CTRL -- actuator commands --> PLANT
    PLANT -- sampled sensor values --> CTRL
```

Interfaces between MoCs require explicit **semantic adapters**: a sampler (continuous to discrete), a zero-order hold (discrete to continuous), and a timestamping rule (SR tick to DE event). Poorly defined boundaries are a leading source of subtle errors in co-simulation, such as off-by-one-sample latency and lost events.

#### Co-Simulation Standards

The **Functional Mock-up Interface (FMI)** defines how independently simulated components exchange data at communication points. In co-simulation mode each FMU carries its own solver and the master algorithm chooses communication steps, which effectively imposes a synchronous-step MoC on the ensemble unless the master implements finer event handling. FMI 3.0 adds clocks and scheduled execution to better support discrete and hybrid behavior. Capabilities differ by tool and version.

### Choosing a Model of Computation

| Requirement | Recommended MoC | Rationale |
| --- | --- | --- |
| Streaming filters with fixed rates, static memory, high throughput | SDF / CSDF | Static schedule, buffer sizing, throughput analysis |
| Concurrent processes with data-dependent communication, determinate results | KPN | Determinacy without lockstep timing |
| Timing-accurate simulation of networks or plants with sporadic events | DE | Exact timestamps, sparse computation |
| Deterministic, certifiable control software | SR (Lustre/SCADE/Esterel) | Bounded resources, formal verification |
| Continuous physics plus discrete switching | Hybrid (continuous + DE/SR) | Zero-crossing events, superdense time |
| Distributed control with a shared timeline | Time-triggered / logical execution time / Lingua Franca | Deterministic composition with explicit timing |
| Non-deterministic asynchronous services | Actors with message passing (Erlang/Akka style) | Flexibility, at the cost of analyzability |

### Determinism, Analyzability, and the Expressiveness Trade-off

A recurring principle is that **restricting a MoC increases what can be proven**:

| MoC | Determinate | Bounded Memory Decidable | Deadlock Decidable | Static Schedule |
| --- | --- | --- | --- | --- |
| HSDF | Yes | Yes | Yes | Yes |
| SDF | Yes | Yes | Yes | Yes |
| CSDF | Yes | Yes | Yes | Yes |
| KPN | Yes | No | Not in general (artificial deadlocks exist) | No |
| DDF / BDF | Yes (with blocking reads) | No | No | No |
| DE (with deterministic tie-breaking) | Yes | Model-dependent | Model-dependent | No |
| SR (constructive) | Yes | Yes (finite state) | Decidable for finite-state programs | Yes |

Undecidability results for the general classes are theoretical, and practical tools use conservative analysis or bounded exploration.

### Practical Design Guidance

- **Decide the MoC before the notation**: a block diagram alone does not define semantics.
- **Use the most restrictive MoC that fits the problem**, since restriction unlocks static scheduling, buffer bounds, and proofs.
- **Make time explicit at boundaries**: state the sample period, timestamp rule, and hold behavior wherever MoCs meet.
- **Break zero-delay cycles deliberately** with a documented delay and account for the added one-tick or one-microstep latency.
- **Prefer deterministic tie-breaking** for simultaneous events, and document it if the tool exposes it.
- **Size buffers from analysis**, not from trial and error, and add margin for jitter and rate variation.
- **Verify the synchronous hypothesis** on the target: compare per-tick WCET with the tick period.
- **Guard against Zeno and event storms** with minimum separations or rate limiters.
- **Keep actors side-effect free** where the MoC assumes functional behavior, because hidden state or I/O invalidates the determinism argument.
- **Validate against a reference**: analytical results (queueing formulas, steady-state gains) or measured data.
- **Pin tool versions** and record director settings (solver, tolerances, scheduling options) with the model.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming a block diagram has one universal meaning | Different tools yield different results | Identify the MoC and read the tool's semantics documentation |
| Inconsistent SDF rates | No valid periodic schedule; unbounded buffers | Solve balance equations; fix rates or add rate-conversion actors |
| Feedback loop without initial tokens (dataflow) | Deadlock at startup | Add initial tokens (delays) on cycles |
| Unbounded queues in KPN or DE | Memory exhaustion | Use bounded channels with analysis or Parks' algorithm |
| Ties among simultaneous events resolved arbitrarily | Non-reproducible results | Use delta cycles or superdense time with defined ordering |
| Zeno behavior | Simulation stalls | Introduce minimum event separation or regularization |
| Zero-delay loops in SR | Causality error or rejected model | Add explicit delay; use constructive analysis |
| Ignoring WCET vs. tick period | Missed deadlines on the target | Measure or bound WCET; add margin |
| Mixing MoCs without explicit adapters | Off-by-one latency, lost or duplicated samples | Define sampling, hold, and timestamp semantics at each boundary |
| Using a fixed-step co-simulation for stiff or event-heavy interactions | Inaccuracy, missed events | Use smaller steps, event-aware masters, or FMI 3.0 features where supported |
| Treating simulation as a proof | Undetected corner cases | Combine simulation with formal analysis where the risk justifies it |
| Assuming a PLC scan cycle is formally synchronous | Order-of-execution surprises | Document scan order and consider a synchronous language for critical logic |

### Application to CPS and Industry 4.0

| Use Case | Typical MoC(s) |
| --- | --- |
| **PLC and drive control logic** | SR-like scan cycle; SR languages for safety functions |
| **Machine vision and signal conditioning pipelines** | SDF / CSDF / streaming dataflow |
| **Factory-floor logistics, AGV traffic, buffer sizing** | DE simulation and queueing models |
| **Industrial networks (TSN, fieldbus, OPC UA pub/sub)** | DE for network simulation; time-triggered schedules for deployment |
| **Digital twin runtime** | Hybrid: continuous plant, DE events, data-driven components |
| **Virtual commissioning** | Co-simulation (FMI) of plant models and real or emulated control code |
| **Edge analytics and IoT flows** | Dataflow/stream processing (Node-RED, stream engines) |
| **Multi-robot coordination** | DE or reactor-style models with explicit logical time |
| **Safety controllers and interlocks** | SR (Lustre/SCADE/Esterel) with formal verification |

### Conclusion

Models of computation give a precise meaning to the concurrency, communication, and time semantics of a model. Dataflow models emphasize token flow and support static analysis in restricted forms such as SDF. Discrete event models order timestamped events on a shared timeline and suit networks, queues, and logistics, provided simultaneous events and Zeno behavior are handled carefully. Synchronous reactive models use logical ticks and fixed-point semantics to give deterministic, boundedly executable behavior that is well suited to certifiable control. CPS engineering rarely uses one MoC alone, so effective design chooses the most restrictive adequate MoC per subsystem, composes them hierarchically, and defines explicit adapters at the boundaries. Sound results depend on understanding each tool's actual semantics, validating timing assumptions on the target platform, and combining simulation with formal analysis.

### Related Topics

- Kahn's theorem and denotational semantics of process networks
- SDF scheduling algorithms and buffer minimization
- Cyclo-static and scenario-aware dataflow
- Discrete event simulation algorithms and parallel/distributed synchronization
- DEVS formalism and hierarchical DEVS
- Superdense time and hybrid systems semantics
- Constructive semantics and fixed-point computation in SR
- Ptolemy II directors and heterogeneous modeling
- Lingua Franca and the reactor model
- Time-triggered architectures and Logical Execution Time
- FMI 3.0 clocks, scheduled execution, and co-simulation master algorithms
- Timing analysis: WCET and end-to-end latency across MoC boundaries