## Actor Oriented Modeling and Ptolemy II


### Overview

**Actor-oriented modeling** is a design paradigm in which a system is composed of **actors**: concurrent components that communicate through **ports** and **channels**, while a separate entity called a **director** defines the rules of execution, communication, and time. The rules for how actors interact are called the **Model of Computation (MoC)**, the set of semantic rules governing concurrency, communication, and time. The director implements the MoC, so the same actor can be reused under different MoCs where its behavior remains meaningful.

**Ptolemy II** is the reference software framework for actor-oriented modeling. It is an open-source, Java-based system developed at UC Berkeley (the Ptolemy Project, led by Edward A. Lee), and it supports the **hierarchical, heterogeneous composition** of multiple MoCs in one model. **Vergil** is its graphical editor, and **Kepler** and **CapeCode** are examples of derived or related systems. Ptolemy II is primarily a research and teaching platform, and it has directly influenced later work such as **Lingua Franca**, **Accessors** (Internet of Things component interfaces), and parts of the semantics of commercial tools.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, actor-oriented modeling addresses a core difficulty: a CPS combines software, networks, and physical dynamics, each best described by a different MoC. Ptolemy II makes those semantic differences explicit and composable, which supports simulation, analysis, and code generation of heterogeneous designs.

**Key Points**

- An **actor** is a component with ports and (optionally) state; it does not call other components directly. It only reads inputs and writes outputs.
- A **director** owns the MoC. Placing an actor under a different director changes its execution semantics without changing the actor.
- Ptolemy II supports **hierarchical heterogeneity**: a composite actor can contain a sub-model governed by a different director than its parent.
- The **actor abstract semantics** provides a common interface (`initialize`, `prefire`, `fire`, `postfire`, `wrapup`) so that different MoCs can interoperate at boundaries.
- Actor-oriented design contrasts with **object-oriented design**, where control flow is embedded in method calls and concurrency is typically handled by threads.
- Behavior, actor libraries, and director options vary by Ptolemy II version. Verify against the documentation for the version in use.

### Historical Context

| Period | Milestone |
| --- | --- |
| 1990-1991 | The original Ptolemy (now called Ptolemy Classic, written in C++) begins at UC Berkeley, building on the earlier Gabriel system for signal processing |
| Mid-1990s | Design of Ptolemy II starts, using Java, with a stronger focus on domain polymorphism and hierarchy |
| 1997-2000s | Ptolemy II adds directors for DE, CT, SR, FSM, Process Networks, and others; Vergil graphical editor matures |
| 2000s | Concept of "actor-oriented design" is articulated; the tagged signal model provides a unifying comparison of MoCs |
| 2000s-2010s | Extensions: Kepler (scientific workflows), Ptolemy-based tools for CPS, code generation, and the Modal Model; work on time-triggered and PTIDES distributed DE |
| 2010s-2020s | Accessors and CapeCode for IoT; Lingua Franca and the reactor model emerge as deterministic coordination languages influenced by this lineage |

Dates reflect the general public record. Consult the Ptolemy Project website for authoritative history and releases.

### Core Concepts

#### Actors, Ports, and Channels

| Element | Description |
| --- | --- |
| **Actor** | A concurrent component with input ports, output ports, and parameters; may be atomic (Java class) or composite (contains a sub-model) |
| **Port** | Interaction point: input, output, or both; may be single or multiport (multiple channels) |
| **Channel** | The connection through which a port sends or receives tokens or events |
| **Relation** | A connection object that links ports; can fan out one output to several inputs |
| **Token** | A unit of data (integer, double, string, array, record, matrix, and others), typed by the type system |
| **Parameter** | A named, typed value that configures an actor or model |
| **Director** | The object that implements the MoC for the actors contained in a composite |
| **Receiver** | Object in each input channel that determines how tokens are stored and delivered; supplied by the director |
| **Attribute** | Any named property attached to a model element |

A defining trait of the framework is that **receivers are supplied by the director**. This is how the same actor acquires FIFO queue semantics in a dataflow model, event-queue semantics in a DE model, and simultaneous-value semantics in an SR model.

#### Actor-Oriented versus Object-Oriented Design

| Aspect | Object-Oriented | Actor-Oriented |
| --- | --- | --- |
| Interface | Methods (procedures) | Ports (data and events) |
| Interaction | Call-and-return | Data/event flow through channels |
| Control flow | Embedded in code | Defined by the director (MoC) |
| Concurrency | Threads, locks | Semantics of the MoC |
| Time | Implicit / library-based | Explicit in the MoC where relevant |
| Reuse | Class inheritance | Actor libraries reused under multiple directors |
| Analyzability | Often limited (threads) | Depends on the MoC (e.g., static scheduling in SDF) |

The argument from Lee's paper "The Problem with Threads" is that unconstrained threads make programs difficult to reason about and non-deterministic, whereas well-chosen MoCs constrain interaction so that determinism and analysis are retained.

```mermaid
flowchart LR
    subgraph COMP[Composite Actor]
        DIR[Director: implements MoC]
        A[Actor A] -->|relation| B[Actor B]
        B --> C[Actor C]
        C -->|feedback| A
        DIR -.controls execution and supplies receivers.-> A
        DIR -.-> B
        DIR -.-> C
    end
    IN[External input port] --> A
    C --> OUT[External output port]
```

### The Actor Abstract Semantics

To let heterogeneous MoCs interoperate, all actors in Ptolemy II implement a common **executable interface** with a defined life cycle.

| Method | Purpose |
| --- | --- |
| `preinitialize()` | Static setup, such as building data structures and resolving types; may change the model structure |
| `initialize()` | Initialize state; may produce initial outputs |
| `prefire()` | Test whether the actor is ready to fire (returns a boolean); no state changes |
| `fire()` | Read inputs, compute, and produce outputs; must not change the persistent state (so that iteration can be repeated in fixed-point MoCs) |
| `postfire()` | Commit state updates; returns whether the actor wishes to fire again |
| `wrapup()` | Cleanup at the end of execution |

The separation of `fire()` (which does not commit state) from `postfire()` (which does) is central to how the SR and CT domains work. It allows a director to call `fire()` repeatedly, for example during fixed-point iteration or ODE solver stages, and to commit state exactly once per iteration.

An **iteration** typically consists of `prefire()`, one or more `fire()` calls, and `postfire()`.

#### A Minimal Custom Actor (Java Sketch)

```plaintext
public class Scale extends TypedAtomicActor {
    public TypedIOPort input;
    public TypedIOPort output;
    public Parameter factor;

    public Scale(CompositeEntity container, String name)
            throws NameDuplicationException, IllegalActionException {
        super(container, name);
        input  = new TypedIOPort(this, "input",  true,  false);
        output = new TypedIOPort(this, "output", false, true);
        factor = new Parameter(this, "factor", new DoubleToken(1.0));
        input.setTypeEquals(BaseType.DOUBLE);
        output.setTypeEquals(BaseType.DOUBLE);
    }

    public void fire() throws IllegalActionException {
        super.fire();
        if (input.hasToken(0)) {
            double x = ((DoubleToken) input.get(0)).doubleValue();
            double k = ((DoubleToken) factor.getToken()).doubleValue();
            output.send(0, new DoubleToken(k * x));
        }
    }
}
```

This is a representative sketch of the Ptolemy II actor API. Class names, constructor signatures, and package imports must be checked against the version in use.

### Directors and Domains

A **domain** is a package containing a director, its receivers, and (often) domain-specific actors. Ptolemy II ships many domains. The set below reflects the commonly documented ones, and availability and maturity differ by release.

| Domain (Director) | MoC | Typical Use |
| --- | --- | --- |
| **SDF** | Synchronous Dataflow | Static-rate signal processing; compile-time schedule and buffer sizing |
| **DDF** | Dynamic Dataflow | Data-dependent rates |
| **PN** | Kahn Process Networks | Determinate concurrent processes with blocking reads and threads |
| **DE** | Discrete Event | Timestamped events, queues, networks, timing simulation |
| **CT** | Continuous Time | ODE-based physical dynamics with ODE solvers and event detection |
| **SR** | Synchronous/Reactive | Fixed-point per tick, deterministic control logic |
| **FSM / Modal Models** | Finite State Machines | Mode logic; refinements of states by other MoCs |
| **Wireless** | DE-based | Wireless network modeling |
| **Continuous** | Continuous time with superdense time | Hybrid systems with precise event handling |
| **TM (Timed Multitasking)** | Real-time scheduling | Timing of tasks under priority scheduling |
| **PTIDES** | Distributed DE | Time-stamped distributed real-time coordination |
| **Rendezvous (CSP)** | Communicating Sequential Processes | Synchronous message passing |
| **GR** | Graphics | 3-D rendering of scene graphs |

For fuller treatment of the SDF, DE, and SR semantics, recall the formal definitions: **SDF** restricts each actor to a fixed number of tokens produced and consumed per firing, giving balance equations $r_a \cdot p = r_b \cdot c$ per edge; **DE** processes timestamped events in timestamp order from a global queue; **SR** computes a fixed point of the actor equations at each logical tick.

### Type System

Ptolemy II has a **static type system** with a lattice of types and type inference through **type constraints** solved at preinitialize time.

- Token types include `boolean`, `int`, `long`, `double`, `complex`, `string`, `array`, `record`, `matrix`, and `unsigned byte`.
- The type lattice supports implicit **lossless conversion**, for example `int` to `double` is allowed, whereas `double` to `int` is not.
- Ports may declare a type, or receive one through inference. For example, an actor may constrain its output type to be greater than or equal to its input type.
- The **Expression language** is used to compute parameter values and expression actors. It is a Java-like language with built-in operators on the token types.

A type-resolution failure stops the model before execution. This catches interface mismatches early, similar to compile-time checks.

### Heterogeneity and Hierarchy

#### Hierarchical Composition

A **composite actor** has an internal director. From the outside, it looks like an ordinary actor to the enclosing director. This is achieved through the actor abstract semantics: the outer director calls the composite's `fire()`, and the composite's internal director then runs its own iteration.

For a well-defined composition, the inner (**local**) director must be compatible with what the outer (**executive**) director expects. Examples:

- An SDF composite inside a DE model behaves as an atomic actor that fires when its inputs arrive, and produces outputs at the same model time (the SDF iteration is instantaneous in model time).
- An SR or FSM composite inside DE is fired once per event time at the current tag.
- A DE composite inside SDF requires care, because time in the inner model must be reconciled with the outer model (typically the inner model runs to a defined time for each outer firing).

Some combinations are not meaningful, and the framework may report an error. Whether a given combination is supported depends on the release.

```mermaid
flowchart TD
    TOP[Top level: DE Director]
    TOP --> NETWORK[Network model: DE actors]
    TOP --> CTRLC[Controller composite: SR Director]
    TOP --> PLANTC[Plant composite: Continuous Director]
    CTRLC --> MODES[Modal Model: FSM with refinements]
    MODES --> R1[Refinement: SDF filter]
    MODES --> R2[Refinement: SR fault handler]
    PLANTC --> ODE[Integrator actors with ODE solver]
    NETWORK -->|timestamped messages| CTRLC
    CTRLC -->|actuator commands| PLANTC
    PLANTC -->|sampled sensor values| CTRLC
```

#### Modal Models

A **modal model** combines an FSM with **refinements**: each state of the FSM has a sub-model (the refinement) that executes while that state is active. Transitions are guarded by expressions over input values and events.

This is the Ptolemy II approach to hybrid and mode-based systems. A hybrid system arises when a refinement uses a continuous-time director and transitions capture discrete switching. The formal foundation is related to **hybrid automata**, where each discrete mode carries continuous dynamics:

$$\dot{x} = f_q(x, u) \quad \text{in mode } q, \qquad \text{with guards and resets on transitions}$$

Modal models support **preemptive** and **non-preemptive** transitions, **reset** transitions, and **history**-like behavior. The exact semantics (for example, when a guard is evaluated relative to the refinement's execution) depend on the director combination. The Ptolemy II documentation for modal models defines the execution order.

#### Semantic Adapters at Boundaries

When MoCs meet, explicit **adapters** are required.

| Boundary | Typical Adapter |
| --- | --- |
| Continuous to discrete | Sampler, level-crossing detector |
| Discrete to continuous | Zero-order hold, piecewise-constant signal |
| Dataflow to DE | Token-to-event with a timestamp at current model time |
| DE to dataflow | Event-to-token, possibly with a clock or trigger |
| SR to DE | Tick becomes an event at the current tag (time, microstep) |

Careless boundaries cause off-by-one-sample errors, lost events, and simultaneity ambiguities.

### Time and Superdense Time

Ptolemy II's **DE** and **Continuous** domains use **superdense time**: a tag is a pair $(t, n)$ of model time $t$ and integer **microstep** index $n$, ordered lexicographically.

$$(t_1, n_1) < (t_2, n_2) \iff t_1 < t_2 \ \text{ or }\ (t_1 = t_2 \text{ and } n_1 < n_2)$$

This gives deterministic treatment of simultaneous events and zero-delay feedback, so that causally related events at the same time $t$ are ordered by microstep. It avoids arbitrary tie-breaking rules that may make results depend on internal implementation details.

Time in Ptolemy II models is **model time**, which advances according to the director, and it is not physical wall-clock time unless a director such as one used for real-time execution ties it to a physical clock. In the DE domain, time is typically handled with exact arithmetic in newer versions (a resolution parameter), which avoids floating-point drift when comparing timestamps. Details depend on the version.

### Worked Example: Sensor Processing Chain under SDF

A sensor delivers 1 sample per firing. A decimating filter consumes 4 samples and produces 1. A logger consumes 2 filtered values per firing.

- Sensor $S$: produces 1.
- Decimator $D$: consumes 4, produces 1.
- Logger $L$: consumes 2.

Balance equations:

$$r_S \cdot 1 = r_D \cdot 4, \qquad r_D \cdot 1 = r_L \cdot 2$$

Choosing $r_L = 1$ gives $r_D = 2$ and $r_S = 8$.

**Output**

The repetitions vector is $(r_S, r_D, r_L) = (8, 2, 1)$. An SDF director in Ptolemy II computes this at preinitialize time and constructs a periodic schedule, for example $S\,S\,S\,S\,D\,S\,S\,S\,S\,D\,L$, with buffer sizes of 4 tokens on the S→D channel and 2 on the D→L channel. This example assumes no initial tokens and a single processor. If a feedback loop were added without initial tokens (delays), the director would report a deadlock, since no actor could fire first.

If the SDF composite is then placed inside a DE model and fired every 10 ms by a clock actor, the entire 11-firing SDF iteration is treated as one instantaneous firing at model time $t$, so the composite's outputs are stamped at the same model time as its triggering event. This shows how hierarchical composition assigns time semantics at the boundary.

### Worked Example: Hybrid Thermostat (Modal Model)

A heater switches on below 18 °C and off above 22 °C. The temperature follows a first-order model.

Heating mode:

$$\dot{T} = -a\,T + b\,u_{\max}$$

Cooling mode:

$$\dot{T} = -a\,T$$

Transitions: from Cooling to Heating when $T \leq 18$, and from Heating to Cooling when $T \geq 22$.

In Ptolemy II, this is built as a **modal model**: an FSM with two states, each refined by a Continuous-domain sub-model containing an Integrator actor, and guard expressions over $T$. The Continuous director's solver detects the guard crossing using its **event detection** mechanism, and then the modal model switches state at the crossing time.

**Output**

For $a = 0.1\ \text{s}^{-1}$ and $b\,u_{\max} = 3.0\ \text{°C/s}$, the heating-mode equilibrium is $T_{\infty} = b\,u_{\max}/a = 30\ \text{°C}$, which lies above the 22 °C threshold, so the heater switches off when $T$ reaches 22. In the cooling mode the temperature decays toward 0 °C, so it crosses 18 °C, and the cycle repeats. The result is a periodic switching trajectory with a hysteresis band of 4 °C. The exact switching times are computed by the solver, and accuracy depends on the solver choice and tolerances.

### Ptolemy II Tooling

#### Vergil, the Graphical Editor

Vergil provides drag-and-drop composition, parameter dialogs, and run controls. Models are stored in **MoML** (Modeling Markup Language), an XML format that describes entities, ports, relations, and parameters.

```plaintext
<?xml version="1.0" standalone="no"?>
<entity name="Pipeline" class="ptolemy.actor.TypedCompositeActor">
  <property name="director" class="ptolemy.domains.sdf.kernel.SDFDirector">
    <property name="iterations" value="1"/>
  </property>
  <entity name="Ramp" class="ptolemy.actor.lib.Ramp"/>
  <entity name="Scale" class="ptolemy.actor.lib.Scale">
    <property name="factor" value="2.0"/>
  </entity>
  <entity name="Display" class="ptolemy.actor.lib.gui.Display"/>
  <relation name="r1" class="ptolemy.actor.TypedIORelation"/>
  <relation name="r2" class="ptolemy.actor.TypedIORelation"/>
  <link port="Ramp.output"   relation="r1"/>
  <link port="Scale.input"   relation="r1"/>
  <link port="Scale.output"  relation="r2"/>
  <link port="Display.input" relation="r2"/>
</entity>
```

This is an illustrative MoML sketch. Class paths, actor names, and parameter names differ across Ptolemy II versions, so use models saved by Vergil in the installed version as the reference for exact syntax.

#### Running Models

| Mode | Description |
| --- | --- |
| **Vergil GUI** | Interactive editing and execution |
| **Command line** | Execute a MoML file without the GUI (for batch runs and testing) |
| **Java API** | Construct and run models programmatically |
| **Headless / CapeCode** | Deploy accessor-based models to embedded or server hosts |

Typical command-line execution has the form:

```plaintext
$PTII/bin/ptexecute Pipeline.xml
```

The `PTII` variable points to the installation root. Script names and options depend on the release and platform.

#### Code Generation

Ptolemy II includes **code generators** (for example, a C code generator for certain domains and the Copernicus framework in older versions). Coverage is domain- and actor-dependent. Code generation is more mature for statically schedulable domains (SDF), and less complete for dynamic ones. [Unverified: the extent of code generation support for a specific domain in the current release; check the documentation before relying on it.]

### Related Frameworks Built on the Same Ideas

| System | Relationship |
| --- | --- |
| **Ptolemy Classic** | Predecessor in C++, with a focus on signal processing |
| **Kepler** | Scientific workflow system built on Ptolemy II; actors are analysis steps, directors govern workflow execution |
| **Accessors / CapeCode** | Actor-like interfaces to devices and web services for IoT; uses JavaScript actors and a host runtime |
| **Lingua Franca (reactors)** | Deterministic reactor-oriented coordination language with logical time and tags; a direct conceptual descendant of the DE and SR ideas |
| **Simulink** | Block-diagram tool with similar visual style, but with a fixed, mostly tool-defined semantics rather than a pluggable-director framework |
| **LabVIEW** | Graphical dataflow, a single dominant MoC |
| **SystemC / VHDL** | DE semantics with delta cycles |
| **Modelica** | Acausal continuous with events; a different modeling philosophy (equations rather than actors) |
| **SysML** | System-level architecture; can be linked to executable actor models |

### Application to CPS and Industry 4.0

| Use Case | Contribution of Actor-Oriented Modeling |
| --- | --- |
| **Heterogeneous CPS design** | Compose plant (continuous), controller (SR), network (DE), and signal chains (SDF) in one model |
| **Timing and network effects on control** | Explicit DE modeling of latency and jitter between sensor, controller, and actuator |
| **Virtual commissioning and co-simulation** | Ptolemy II-based models can act as orchestrators of heterogeneous components (for example, via the FMI-related capabilities where available) |
| **Distributed real-time coordination** | PTIDES and time-stamped semantics for deterministic distributed execution [Inference: production adoption is limited compared with research use] |
| **IoT integration** | Accessors expose sensors, actuators, and web services as composable actors |
| **Education and research** | Making MoC semantics tangible, and prototyping new MoCs and directors |
| **Semantic exploration** | Comparing the effect of different MoCs on the same logical design |

### Design Guidelines

- **Choose the MoC first**, then build the model. A block diagram has no meaning until the director is chosen.
- **Use the most restrictive director that fits** each subsystem, because restriction enables static scheduling, buffer bounds, and stronger analysis.
- **Structure with hierarchy**: put each MoC in its own composite and expose clean ports.
- **Make time explicit at boundaries**: define sampling, hold, and timestamp behavior where MoCs meet.
- **Keep actors side-effect free** in `fire()`, committing state in `postfire()`, so that fixed-point and solver-based directors can call `fire()` repeatedly.
- **Declare types on ports** where inference is ambiguous, and treat type errors as design feedback.
- **Break zero-delay cycles deliberately** with delay actors or unit delays, and document the added latency.
- **Use parameters** (including model-level parameters) to avoid hard-coded constants and to enable parameter sweeps.
- **Test each composite in isolation** under its own director before integrating.
- **Version-control MoML files** and record the Ptolemy II version, since semantics and library contents can change between releases.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Changing the director without rechecking the model | Actors may behave unexpectedly, or fail to execute | Review semantic assumptions of every actor under the new MoC |
| Assuming an actor is polymorphic across all directors | Runtime errors or wrong results | Check the actor's documentation for domain compatibility |
| State updated in `fire()` instead of `postfire()` | Incorrect results under fixed-point or solver iteration | Commit state only in `postfire()` |
| Inconsistent SDF rates | No valid schedule | Solve the balance equations; fix rates or add rate-conversion actors |
| Feedback loop without initial tokens | Deadlock | Add initial tokens or delay actors |
| Zero-delay feedback in DE without microsteps | Ordering ambiguities | Use a domain with superdense time and delay actors |
| Zeno behavior in hybrid models | Simulation stalls | Add minimum separation or regularization |
| Unbounded queues in PN or DE | Memory exhaustion | Use bounded channels with analysis or director settings |
| Unclear MoC boundaries (for example, DE inside SDF) | Time semantics mismatch | Use explicit adapters and validate with small test models |
| Ignoring solver settings in CT | Inaccurate switching times or slow runs | Select an appropriate solver and tolerances; test on known solutions |
| Treating simulation as verification | Undetected corner cases | Combine with formal analysis where warranted |
| Relying on research-grade features in production | Instability or missing support | Evaluate maturity and maintenance before adopting |

### Comparison with Commercial and Standard Tools

| Aspect | Ptolemy II | Simulink / Stateflow | Modelica Tools | SCADE |
| --- | --- | --- | --- | --- |
| **Semantic model** | Pluggable directors (many MoCs) | Fixed solver and sample-time semantics | Acausal equation-based | Synchronous (Lustre-based) |
| **Heterogeneity** | First-class, hierarchical | Limited, via specific blocks and subsystems | Hybrid via events and state machines | Single MoC |
| **Openness** | Open source, research framework | Commercial | Open specification, mixed tools | Commercial |
| **Certified code generation** | Not a primary goal | Available with add-on products | Varies by tool | Qualified generator (KCG) |
| **Primary use** | Research, education, MoC exploration | Industrial control and simulation | Physical system modeling | Safety-critical software |
| **Maturity for production** | Research-oriented | High | High (tool-dependent) | High |

### Conclusion

Actor-oriented modeling separates the *components* of a system (actors with ports) from the *rules of interaction* (the director and its MoC), which allows reuse across MoCs and makes semantics an explicit design choice. Ptolemy II realizes this idea with a common actor interface, a lattice-based type system, director-supplied receivers, hierarchical heterogeneity, modal models, and superdense time, providing a laboratory for combining dataflow, discrete event, continuous time, synchronous reactive, and finite-state behavior in one model. For CPS and Industry 4.0, this offers a principled way to reason about how software, networks, and physical processes interact, especially at the timing boundaries where errors are most common. Its main limits are its research orientation and uneven code-generation support, so it is most valuable for exploring semantics and prototyping, alongside industrial tools for certified implementation.

### Related Topics

- Tagged signal model and comparison of models of computation
- Kahn Process Networks and Parks' scheduling algorithm
- Synchronous Dataflow scheduling and buffer minimization
- Superdense time and hybrid systems semantics
- Modal models and hybrid automata in Ptolemy II
- Ptolemy II type system and type inference
- MoML and programmatic model construction
- Lingua Franca and the reactor model
- Accessors and CapeCode for IoT
- PTIDES and distributed discrete-event execution
- Kepler and scientific workflow directors
- FMI co-simulation with actor-oriented models