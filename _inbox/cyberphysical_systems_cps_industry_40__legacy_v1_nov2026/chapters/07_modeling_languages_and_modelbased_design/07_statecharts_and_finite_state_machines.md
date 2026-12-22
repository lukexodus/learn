## Statecharts and Finite State Machines


### Overview

A **Finite State Machine (FSM)** is a computational model in which a system is, at any moment, in exactly one of a finite number of **states**, and moves between states in response to **inputs or events** according to a set of **transitions**. A **statechart** is an extension of the FSM formalism, introduced by David Harel in 1987, that adds **hierarchy (nesting), orthogonality (concurrency), broadcast communication, history, and guarded/timed transitions**. Statecharts were designed to avoid the **state explosion** that makes flat FSMs unmanageable for complex reactive systems.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, these formalisms describe the **discrete, reactive control logic** of machines and processes: operating modes of a production cell, safety interlock sequences, communication protocol handshakes, robot task sequencing, and fault-handling behavior. A reactive system continuously responds to stimuli from its environment (sensors, operators, networks) rather than computing a single result and terminating.

**Key Points**

- A flat FSM has states, transitions, an initial state, and (optionally) actions and final states.
- Statecharts add **hierarchy**, **concurrency**, **history**, **guards**, **actions**, and **event broadcast**, reducing diagram size dramatically for complex behavior.
- Two classical output models exist: **Moore** (outputs depend on state) and **Mealy** (outputs depend on state and input).
- Statechart semantics vary among dialects (Harel original, UML State Machines, SCXML, Stateflow, SysML state machines, IEC 61499 ECC, SFC/Grafcet). Behavior must be checked against the specific tool's execution semantics.
- FSMs are amenable to **formal verification** (model checking), **exhaustive test generation**, and **code generation**.

### Historical Context

| Period | Milestone |
| --- | --- |
| 1950s | Mealy and Moore formalize sequential machines with output models |
| 1956 | Kleene's work on regular events links FSMs to regular languages |
| 1987 | Harel publishes "Statecharts: A Visual Formalism for Complex Systems" |
| 1990s | Statecharts adopted in tools (Statemate, Stateflow, ObjecTime/ROOM) and in UML |
| 2000s | UML 2 State Machines standardize hierarchical/orthogonal state modeling; SCXML developed at W3C |
| 2010s-2020s | SysML v1 reuses UML state machines; SysML v2 defines its own state definitions and usages; W3C SCXML recommendation matures |

Dates reflect the general public record. Consult primary sources for exact details.

### Finite State Machine Fundamentals

#### Formal Definition

A deterministic finite automaton (DFA) is the 5-tuple:

$$M = (Q,\ \Sigma,\ \delta,\ q_0,\ F)$$

where $Q$ is a finite set of states, $\Sigma$ the input alphabet, $\delta : Q \times \Sigma \to Q$ the transition function, $q_0 \in Q$ the initial state, and $F \subseteq Q$ the set of accepting (final) states.

For control applications, machines with outputs are more relevant.

**Moore machine:**

$$M = (Q,\ \Sigma,\ \Lambda,\ \delta,\ \lambda,\ q_0), \qquad \lambda : Q \to \Lambda$$

**Mealy machine:**

$$M = (Q,\ \Sigma,\ \Lambda,\ \delta,\ \lambda,\ q_0), \qquad \lambda : Q \times \Sigma \to \Lambda$$

where $\Lambda$ is the output alphabet.

| Property | Moore | Mealy |
| --- | --- | --- |
| Output depends on | Current state only | Current state and current input |
| Typical number of states | Often more | Often fewer |
| Output timing | Changes after a state change (synchronous with clock) | Can change immediately with input (may glitch in asynchronous hardware) |
| Typical use | Mode indicators, actuator enable by mode | Reaction to events, protocol responses |

#### Deterministic versus Nondeterministic

- A **DFA** has exactly one transition for each state/input pair.
- An **NFA** may have several (or none). Every NFA can be converted to an equivalent DFA (subset construction), potentially with exponential growth in states.
- Control software should be **deterministic** by design. Nondeterminism in a specification typically indicates an ambiguity that must be resolved (for example, by transition priorities).

#### Representations

| Representation | Description | Use |
| --- | --- | --- |
| **State diagram** | Nodes = states, arrows = transitions with labels | Communication and review |
| **State transition table** | Rows = states, columns = events, cells = next state/actions | Completeness and consistency checking |
| **State transition matrix** | Adjacency-style matrix over states | Analysis and algebraic methods |
| **Textual (code/DSL)** | `switch`/`case`, table-driven, or a domain-specific language | Implementation and version control |

#### Example: Simple Conveyor Controller (Flat FSM)

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Running: start [safety_ok]
    Running --> Stopped: stop
    Running --> Fault: overload
    Fault --> Stopped: reset [fault_cleared]
```

State transition table for the same machine:

| Current State | Event | Guard | Next State | Action |
| --- | --- | --- | --- | --- |
| Stopped | start | safety_ok | Running | motor_on |
| Stopped | start | not safety_ok | Stopped | (none) |
| Running | stop | (none) | Stopped | motor_off |
| Running | overload | (none) | Fault | motor_off, alarm_on |
| Fault | reset | fault_cleared | Stopped | alarm_off |
| Fault | reset | not fault_cleared | Fault | (none) |

Tabular form supports **completeness checking** (every state/event pair has a defined behavior) and **determinism checking** (guards on the same state/event pair are mutually exclusive).

#### Implementation Patterns

**Switch-based implementation (C-style):**

```plaintext
typedef enum { ST_STOPPED, ST_RUNNING, ST_FAULT } State;
typedef enum { EV_NONE, EV_START, EV_STOP, EV_OVERLOAD, EV_RESET } Event;

State step(State s, Event e, bool safety_ok, bool fault_cleared)
{
    switch (s) {
    case ST_STOPPED:
        if (e == EV_START && safety_ok) { motor_on(); return ST_RUNNING; }
        break;
    case ST_RUNNING:
        if (e == EV_STOP)     { motor_off(); return ST_STOPPED; }
        if (e == EV_OVERLOAD) { motor_off(); alarm_on(); return ST_FAULT; }
        break;
    case ST_FAULT:
        if (e == EV_RESET && fault_cleared) { alarm_off(); return ST_STOPPED; }
        break;
    }
    return s;   /* no transition taken */
}
```

**Table-driven implementation:** transitions are stored as data (an array of records with source, event, guard function, action function, target), which separates the machine structure from the interpreter and eases modification and verification.

**State pattern (object-oriented):** each state is a class implementing an event-handling interface, and the context object delegates to the current state object.

Implementation details, such as event queuing and interrupt safety, depend on the platform and RTOS.

### Limitations of Flat FSMs

| Limitation | Consequence |
| --- | --- |
| **State explosion** | Independent concurrent aspects multiply states: $n$ subsystems with $m$ states each require $m^n$ product states |
| **Repeated transitions** | A common event (for example, emergency stop) needs a transition from every state |
| **No structure** | Related states cannot be grouped, refined, or reused |
| **No concurrency** | Parallel behavior must be flattened into a product automaton |
| **No memory of past** | Returning to a previous sub-behavior requires duplicated states |
| **No timing notion** | Timeouts require ad hoc counters or timer events |

For example, a machine with a 4-state motor controller, a 3-state door lock, and a 5-state operator mode requires a flat machine of up to $4 \times 3 \times 5 = 60$ states, while the concurrent composition has $4 + 3 + 5 = 12$ states.

### Statecharts

Harel summarized the extension informally as:

**Statecharts = state diagrams + depth + orthogonality + broadcast communication**

#### Hierarchy (Depth)

States can contain **substates**, forming a tree. A **composite (super) state** groups related states and may have its own transitions that apply to all its substates.

- A transition leaving a composite state applies **regardless of which substate is active**, eliminating repeated transitions.
- Substates **inherit** the behavior of their ancestors, similar to inheritance in object orientation.
- A composite state has a **default (initial) substate**, entered when a transition targets the composite state itself.

```mermaid
stateDiagram-v2
    [*] --> Operational
    state Operational {
        [*] --> Idle
        Idle --> Starting: start [interlocks_ok]
        Starting --> Running: after 2 s
        Running --> Idle: stop
    }
    Operational --> Faulted: overload
    Operational --> EmergencyStop: estop
    Faulted --> EmergencyStop: estop
    Faulted --> Operational: reset [fault_cleared]
    EmergencyStop --> Operational: estop_released and reset
```

In the diagram above, the single `estop` transition out of `Operational` replaces three separate transitions that a flat machine would need.

#### Orthogonality (Concurrency)

A composite state can be divided into **orthogonal regions** (AND-decomposition), where each region contains its own state machine and all regions are active simultaneously. The active configuration is a tuple containing one active state per region.

```mermaid
stateDiagram-v2
    [*] --> Cell
    state Cell {
        state Motion {
            [*] --> MotionIdle
            MotionIdle --> Moving: go
            Moving --> MotionIdle: arrived
        }
        --
        state Gripper {
            [*] --> Open
            Open --> Closed: grip
            Closed --> Open: release
        }
        --
        state Safety {
            [*] --> Safe
            Safe --> Tripped: light_curtain_broken
            Tripped --> Safe: curtain_clear
        }
    }
```

The number of statechart states grows **additively** with regions, while the equivalent flat machine grows **multiplicatively**.

Compositional semantics differ between tools on how orthogonal regions execute (true parallelism versus a defined sequential ordering) and how they communicate. Verify the ordering rules of the tool in use.

#### State Configuration

A **configuration** is the set of all currently active states. For a hierarchical machine, if a leaf state is active, all its ancestors are also active. For a design with orthogonal regions, the configuration contains one leaf per region.

#### History

**History pseudostates** let a composite state remember its last active substate:

| Type | Behavior |
| --- | --- |
| **Shallow history** (H) | Restores the most recently active direct substate; deeper levels start in their default states |
| **Deep history** (H*) | Restores the full previous nested configuration |

History is useful for interruptions: after an emergency stop is cleared, the machine may resume at the interrupted step instead of restarting.

#### Actions and Activities

| Construct | Executes | Typical Use |
| --- | --- | --- |
| **Entry action** | On entering a state | Initialization, start timers, enable outputs |
| **Exit action** | On leaving a state | Cleanup, disable outputs |
| **Do activity / during** | While in the state | Continuous or repeated behavior |
| **Transition action** | While the transition fires | Event-specific side effects |

In a hierarchical transition, actions execute in a defined order: exit actions from the source (innermost first), then the transition action, then entry actions to the target (outermost first). This order is standard in UML semantics, but it should be confirmed in the tool in use.

#### Transition Label Syntax

The general form used in many statechart dialects is:

```plaintext
trigger [guard] / action
```

- **Trigger**: the event that makes the transition eligible.
- **Guard**: a Boolean condition that must be true.
- **Action**: behavior executed when the transition fires.

Example: `start [safety_ok && !fault] / motor_on(); log("started")`

#### Pseudostates and Special Elements

| Element | Purpose |
| --- | --- |
| **Initial pseudostate** | Marks the default entry |
| **Final state** | Indicates completion of a region or composite state |
| **Choice / junction** | Dynamic or static branching of transitions |
| **Fork / join** | Splits into or merges from orthogonal regions |
| **Entry / exit points** | Named connection points on composite state boundaries |
| **Terminate** | Ends the state machine |

#### Time and Events

| Event Type | Description | Example |
| --- | --- | --- |
| **Signal event** | Asynchronous message | `estop` |
| **Call event** | Operation invocation | `start()` |
| **Change event** | A condition becomes true | `when(temperature > 80)` |
| **Time event (relative)** | After a duration in the state | `after(2 s)` |
| **Time event (absolute)** | At a point in time | `at(12:00)` |
| **Completion event** | State's internal work is done | (implicit) |

### Execution Semantics

Statechart semantics define what happens when an event arrives. Key concepts:

#### Run-to-Completion (RTC)

Under **run-to-completion** semantics (used in UML state machines), an event is processed completely, including all resulting transitions and actions, before the next event is dequeued. This avoids interference between concurrent event handlers within one state machine.

#### Transition Selection and Priority

When several transitions are enabled:

- In hierarchical machines, transitions from **deeper (more nested) source states** typically take priority over those from ancestors (UML convention). Some dialects, including Harel's original semantics and certain tool defaults, use different rules.
- Remaining conflicts are usually resolved by an explicit **priority order** or **document order**, or are treated as a specification error.

#### Step Semantics

Dialects differ on how a "step" is defined.

| Semantics Family | Description |
| --- | --- |
| **Synchronous / perfect synchrony** | Reaction to inputs is instantaneous; generated events may be handled in the same step |
| **Asynchronous / queued** | Events are placed in queues and processed one at a time (UML) |
| **Microstep / macrostep** | A macrostep consists of a sequence of microsteps until stable (SCXML, some Harel semantics) |

Because of these differences, identical-looking diagrams can behave differently in different tools. This is a well-known source of portability problems, and the specific tool's semantics documentation should be treated as authoritative.

#### Nondeterminism and Race Conditions

Sources of nondeterminism include overlapping guards, unordered orthogonal regions, and simultaneous events. Design rules commonly used to avoid them:

- Make guards on the same trigger **mutually exclusive** or assign explicit priorities.
- Avoid data races between orthogonal regions by using events or defined ownership of variables.
- Prefer a single event queue with defined ordering for each state machine.

### Worked Example: Packaging Cell Supervisor

A packaging cell has an operating mode machine and, in parallel, a door-safety monitor.

```mermaid
stateDiagram-v2
    [*] --> Supervisor
    state Supervisor {
        state Mode {
            [*] --> Idle
            Idle --> Starting: start [door_closed]
            Starting --> Producing: after 3 s
            Producing --> Idle: stop
            Producing --> Paused: door_open
            Paused --> Producing: door_closed and resume
        }
        --
        state Health {
            [*] --> Normal
            Normal --> Warning: temp_high
            Warning --> Normal: temp_ok
            Warning --> Alarm: after 30 s
            Alarm --> Normal: reset [temp_ok]
        }
    }
```

Key design decisions illustrated:

- The **Mode** and **Health** regions are orthogonal: a temperature warning does not multiply the number of operating-mode states.
- The `Paused` state accepts `door_open` only from `Producing`, and a `resume` event is required in addition to the door closing, which prevents automatic restart (a common safety design principle).
- Timed transitions (`after 3 s`, `after 30 s`) replace hand-written counters.

#### State-Count Comparison

The Mode region has 4 states and the Health region has 4 states.

$$\text{Flat product states} = 4 \times 4 = 16, \qquad \text{Statechart states} = 4 + 4 = 8$$

The gap widens rapidly as regions are added. With $k$ regions of $m$ states each, the flat machine has $m^k$ states versus $k \cdot m$ in the statechart.

### Formal Analysis and Verification

FSMs and statecharts can be analyzed with well-established techniques.

| Technique | Purpose | Examples |
| --- | --- | --- |
| **Reachability analysis** | Determine which states can be reached | Detect unreachable (dead) states |
| **Deadlock detection** | Find states with no outgoing enabled transition | Unintended lock-ups |
| **Completeness / determinism checks** | Verify all events handled and guards disjoint | Table analysis |
| **Model checking** | Verify temporal-logic properties over all reachable states | SPIN, NuSMV/nuXmv, UPPAAL (timed), TLA+ |
| **Runtime verification** | Monitor properties during execution | Property monitors from LTL |
| **Test generation** | Derive tests covering states, transitions, or paths | Transition coverage, W-method, UIO sequences |
| **Equivalence and minimization** | Reduce a DFA to the smallest equivalent machine | Hopcroft's algorithm |

Typical safety and liveness properties, expressed in Linear Temporal Logic (LTL):

$$\mathbf{G}\,(\text{estop} \rightarrow \mathbf{X}\,\text{motor\_off})$$

("Globally, whenever emergency stop is asserted, the motor is off in the next step.")

$$\mathbf{G}\,(\text{start\_cmd} \rightarrow \mathbf{F}\,\text{producing})$$

("Globally, whenever a start command occurs, the machine eventually produces.") Liveness properties like the second one usually require fairness assumptions to hold.

Model checking faces its own state explosion for large models; abstraction, symmetry reduction, and compositional techniques are used to mitigate this. Scalability depends on the model and tool.

**Test Coverage Criteria**

| Criterion | Meaning |
| --- | --- |
| State coverage | Every state visited |
| Transition coverage | Every transition fired |
| Guard/condition coverage | Each guard evaluated both true and false |
| MC/DC | Each condition independently affects the guard outcome (relevant to safety-critical standards) |
| Path/sequence coverage | Specific event sequences exercised |

### Dialects and Standards

| Language / Standard | Notes |
| --- | --- |
| **Harel Statecharts (Statemate)** | Original formalism, with multiple documented semantic variants |
| **UML State Machines** | Behavioral and protocol state machines; run-to-completion semantics; standardized by OMG |
| **SysML v1 State Machine Diagram** | Reuses UML state machines |
| **SysML v2 `state def` / `state`** | Definition/usage based state modeling with the KerML foundation, distinct from UML semantics |
| **SCXML (W3C)** | XML-based statechart notation for controlling dialogs and general state machines, with defined algorithmic semantics |
| **Stateflow (MathWorks)** | Statecharts integrated with Simulink, with its own execution rules and action language |
| **IEC 61499 Execution Control Chart (ECC)** | Flat state machine inside a basic function block driven by events |
| **IEC 61131-3 Sequential Function Chart (SFC)** | Step/transition sequencing for PLCs, with parallel branches (related to Grafcet, IEC 60848) |
| **Grafcet** | Step-transition language for sequential control, related to Petri nets |
| **Harel-inspired frameworks** | Yakindu/Itemis Create, Qt State Machine Framework, Boost.Statechart, XState (JavaScript), and similar libraries |

Tool availability and feature support change over time, so confirm current status before adoption.

### Relationship to Other Formalisms

| Formalism | Relationship |
| --- | --- |
| **Petri nets** | Model concurrency and resources explicitly; FSMs are a subclass (state machines) of Petri nets; SFC/Grafcet is Petri-net-like |
| **Timed automata** | FSMs extended with clocks and timing constraints; verified with UPPAAL |
| **Hybrid automata** | Combine discrete modes with continuous dynamics per mode; the model class for many CPS |
| **Activity diagrams / flowcharts** | Emphasize control and data flow rather than state |
| **Behavior trees** | Hierarchical task selection widely used in robotics; differ from statecharts in tick-based evaluation and lack of explicit states |
| **Synchronous languages** (Lustre, Esterel, SCADE) | Provide deterministic synchronous semantics; SCADE combines dataflow with safe state machines |
| **Process algebras** (CSP, CCS) | Emphasize communication and composition; used for formal reasoning |

#### Hybrid Automata for CPS

A hybrid automaton attaches continuous dynamics to each discrete mode:

$$\dot{x} = f_q(x, u) \quad \text{in mode } q, \qquad \text{with guards and resets on transitions}$$

For example, a heating process may have a `Heating` mode $\dot{T} = a(T_{max} - T)$ and a `Cooling` mode $\dot{T} = -bT$, with switching guards at temperature thresholds. Statecharts in tools such as Stateflow or Modelica state machines commonly serve as the discrete layer of such models.

### Application to CPS and Industry 4.0

| Use Case | Role of FSM/Statechart |
| --- | --- |
| **Machine operating modes** | Automatic, manual, setup, maintenance, e-stop, and mode transitions (aligned with concepts such as PackML state models) |
| **Safety sequences** | Interlock logic, safe-state entry, restart conditions |
| **Robot task control** | Pick-and-place sequences, error recovery |
| **Communication protocols** | Handshakes, connection lifecycle (for example, OPC UA session states, MQTT client states) |
| **Batch and process control** | Phase and unit-procedure logic (ISA-88 concepts) |
| **Fault management** | Degraded modes, alarm escalation, reset logic |
| **Digital twin behavior** | Discrete-event layer synchronized with the physical asset |
| **Edge and gateway logic** | Connectivity states, retry policies, store-and-forward |

PackML (an ISA-TR88.00.02 implementation) defines a standard state model for packaging machines, with states such as Idle, Starting, Execute, Held, Stopped, and Aborted. Consult the current PackML documentation for the exact model and state names.

### Implementation and Code Generation

| Approach | Description | Trade-offs |
| --- | --- | --- |
| **Hand-coded `switch` / table** | Direct implementation | Simple, but error-prone at scale |
| **Generated code from statechart tools** | Tool emits C/C++/Java/IEC 61131-3 code | Faster, traceable, semantics fixed by the generator |
| **Interpreter of a statechart description** | Runtime engine executes SCXML or a state table | Flexible, higher runtime overhead |
| **PLC implementation** | Sequential Function Chart, or a `CASE` statement in Structured Text | Familiar to automation engineers |

Example of a PLC-style Structured Text implementation:

```plaintext
CASE state OF
    0: (* Stopped *)
        motor := FALSE;
        IF start AND safety_ok THEN state := 1; END_IF;
    1: (* Running *)
        motor := TRUE;
        IF stop THEN state := 0;
        ELSIF overload THEN state := 2; END_IF;
    2: (* Fault *)
        motor := FALSE; alarm := TRUE;
        IF reset AND fault_cleared THEN alarm := FALSE; state := 0; END_IF;
END_CASE;
```

The example follows the general form of IEC 61131-3 Structured Text. Syntax details and available data types depend on the PLC platform.

### Design Guidelines

- **Define events and states carefully**: states should describe durable conditions ("Running"), not momentary actions.
- **Use hierarchy** to factor out common transitions (for example, emergency stop, fault).
- **Use orthogonal regions** for independent concerns; keep shared variables to a minimum.
- **Specify a safe default**: every reachable configuration should have a defined path to a safe state.
- **Make initialization explicit**, including behavior after power loss or restart.
- **Handle every event in every state** or document that it is intentionally ignored.
- **Use guards that are mutually exclusive**, or assign explicit priorities.
- **Prefer timed transitions** over free-running counters, and define timeout behavior.
- **Separate logic from actuation**: the state machine decides; output-handling code drives hardware.
- **Keep actions short and non-blocking**, especially under run-to-completion semantics.
- **Name events and states consistently** and keep a single source of truth (model or table) that generates both documentation and code.
- **Test with coverage criteria** and verify safety properties with model checking where the risk justifies it.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| State explosion in flat machines | Unmaintainable diagrams | Use hierarchy and orthogonal regions |
| Overlapping guards | Nondeterministic or tool-dependent behavior | Make guards disjoint or assign priorities |
| Ignoring semantic differences between tools | Different behavior after porting | Study and test the target tool's execution semantics |
| Missing transitions for some events | Machine silently ignores critical events | Completeness checks via tables |
| Blocking calls in actions | Missed events and deadlines | Keep actions short, use asynchronous operations |
| Unreachable or dead states | Dead logic, misleading specifications | Reachability analysis |
| Unintended history behavior | Resuming in unsafe configurations | Use history deliberately, and re-validate preconditions on resume |
| Event queue overflow | Lost events | Bound and size queues; define overflow policy |
| Shared-variable races between regions | Unpredictable outcomes | Use events or clear ownership |
| Missing failsafe on power-up/reset | Unsafe initial actuation | Define explicit safe initial state and outputs |
| Timing based on scan cycle assumptions | Behavior changes with cycle time | Use explicit time events and validate on target |

### Conclusion

Finite state machines provide a rigorous, analyzable model for discrete reactive behavior, but flat FSMs scale poorly because of state explosion and repeated transitions. Statecharts address this with hierarchy, orthogonality, history, guarded and timed transitions, and event-based communication, enabling compact and structured descriptions of complex control logic. In CPS and Industry 4.0, they underpin machine mode management, safety sequences, protocol handling, and supervisory control, and they connect to formal verification, test generation, and code generation workflows. Because execution semantics differ between dialects, reliable use requires understanding the semantics of the chosen tool, designing for determinism and safe defaults, and validating behavior through coverage-based testing and, where warranted, model checking.

### Related Topics

- Harel statechart semantics and variants (Statemate, UML, SCXML)
- UML and SysML state machine diagrams
- SysML v2 state definitions and usages
- Stateflow chart semantics and execution order
- Run-to-completion, microstep and macrostep semantics
- Timed automata and UPPAAL model checking
- Hybrid automata and hybrid systems verification
- Petri nets, SFC, and Grafcet
- PackML and ISA-88 state models
- IEC 61499 execution control charts
- Behavior trees versus statecharts in robotics
- Model-based testing and coverage criteria (MC/DC)
- LTL/CTL specification of state machine properties