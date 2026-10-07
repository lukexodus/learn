## Hybrid discrete-continuous simulation for cyber-physical systems


### Overview

Cyber-physical systems (CPS) — robots, automated vehicles, smart factories, power grids — combine physical components governed by continuous-time dynamics (mechanical motion, electrical circuits, thermal processes) with cyber/computational components governed by discrete-time logic (controllers, schedulers, communication protocols, software state machines). Hybrid discrete-continuous simulation is the modeling discipline that couples these two fundamentally different time representations into a single coherent simulation, enabling accurate analysis of systems where neither a purely continuous simulator (e.g., an ODE solver) nor a purely discrete-event simulator alone would capture the full behavior.

### Why Hybridization Is Necessary

- **Continuous dynamics**: Physical plant behavior — a robot arm's joint dynamics, a vehicle's motion, a motor's electrical response — is naturally expressed as ordinary differential equations (ODEs) or differential-algebraic equations (DAEs), evolving smoothly over continuous time.
- **Discrete dynamics**: Controller logic, scheduling decisions, mode switches, sensor sampling, and network communication events occur at discrete instants, naturally expressed as finite state automata, event-triggered rules, or discrete-event models.
- **Tight coupling at the cyber-physical boundary**: A robot controller samples a continuous sensor signal at discrete intervals, computes a discrete control decision, and applies a discrete actuator command that then influences continuous physical dynamics — this feedback loop is inherently mixed-time and cannot be accurately captured by either paradigm operating alone. Standard co-simulation approaches historically provide only limited support for simulating systems that mix continuous and discrete behavior, which is exactly the mixed behavior typical of cyber-physical systems, because the representation of time at the cyber-physical boundary is not straightforward to reconcile between a continuous solver's adaptive time-stepping and a discrete event's instantaneous timestamp.

### Core Modeling Approaches

```mermaid
flowchart TD
    A[Hybrid CPS Modeling<br/>Approaches] --> B[Hybrid Automata /<br/>Hybrid Systems Formalism]
    A --> C[Co-Simulation<br/>Coupled Tools]
    A --> D[Unified Modeling<br/>Languages]
    B --> B1["Finite state automata<br/>+ ODE per mode<br/>(mode switches = events)"]
    C --> C1["FMI/FMU standard<br/>Separate solvers, exchanged<br/>at synchronization points"]
    D --> D1["Modelica: object-oriented<br/>design + DAEs in one language"]
```

#### 1. Hybrid Automata / Hybrid Systems Formalism

A hybrid automaton represents a system as a finite set of discrete **modes** (states), each associated with continuous dynamics (an ODE describing behavior while in that mode) and **guard conditions** that trigger discrete transitions between modes. For example, a robot gripper might have modes "open," "closing," and "closed," with continuous position dynamics within each mode and discrete transitions triggered when position or force thresholds are crossed. Tools and languages for hybrid systems design integrate finite state automata (the cyber side) with ordinary differential equations (the physical side), while discrete-event modeling tools integrate a model of a continuous time continuum with discrete, instantaneous events.

#### 2. Unified Modeling Languages (Modelica)

Modelica is an object-oriented modeling language that integrates object-oriented design principles (a cyber modeling technique) with differential-algebraic equations (a physical modeling technique) within a single unified language and solver environment, rather than coupling separate tools. This avoids some of the synchronization complexity of co-simulation but requires the entire model to be expressible within the Modelica formalism.

#### 3. Co-Simulation (Coupled Heterogeneous Tools)

Rather than modeling the entire system in one unified formalism, co-simulation couples separately developed simulators — for example, a continuous-time physics/plant simulator and a discrete-event controller/network simulator — exchanging data at defined synchronization points. This approach embraces tool heterogeneity: instead of accepting the weaknesses of any single tool, it develops tool integration platforms and protocols to leverage the individual strengths of each specialized simulation environment.

### The Functional Mock-up Interface (FMI) Standard

The **Functional Mock-up Interface (FMI)** is the de facto industry standard for model exchange and co-simulation of heterogeneous CPS components, packaging each model as a **Functional Mock-up Unit (FMU)**. FMI defines two operating modes:

- **Model Exchange (FMI-ME)**: The host simulator is responsible for all numerical integration; the FMU exposes its state derivatives and the host applies its own solver.
- **Co-Simulation (FMI-CS)**: The FMU implements its own internal solving mechanism, advancing its own state variables and outputs in time; the host simulator provides inputs, requests that the FMU advance to a target time, and queries updated outputs — this mode is more focused on tool interoperability than on numerical uniformity.

**Key limitation**: Standard FMI (through version 2.0) is unable to correctly simulate many mixed discrete-and-continuous behaviors, which limits its native utility for CPS model-based design without extension — the community-driven standardization process has explored a mechanism called **hybrid co-simulation** that preserves the loose coupling of standard co-simulation while adding support for discrete and discontinuous signals and instantaneous events.

### The Core Technical Problem: Representing Time

Time is a central concept for reasoning about the continuous physical world but is largely abstracted away in the discrete/cyber world, and this asymmetry is identified as a key underlying problem for hybrid co-simulation, because the FMI representation of time does not natively support the discrete events that typically occur at the cyber-physical boundary. A proposed solution, developed under the name **FMI-HC (Hybrid Co-simulation)**, uses a **superdense model of time based on integers**, which resolves many of these problems. Its three main components are:

1. **Integer time representation**: Avoids the ambiguity and rounding issues of floating-point time representations when reconciling event timestamps across coupled simulators.
2. **Negotiated time resolution**: FMUs can negotiate an adequate time resolution for the coupled simulation, and the execution engine can pick a suitable resolution automatically.
3. **Absent signals**: A mechanism to explicitly represent the absence of a signal value at a given superdense time instant, distinguishing "no new discrete event occurred" from "a discrete event occurred with value zero."

[Inference] Because this remains an area of active standardization work with multiple competing proposals and tool-specific extensions, practitioners should verify the current FMI specification version and its hybrid co-simulation support before assuming any particular FMU is capable of correctly representing mixed discrete-continuous behavior at the cyber-physical boundary.

### DEVS-Based Hybrid Modeling

The **Discrete Event System Specification (DEVS)** formalism, and simulators built on it, inherently lend themselves to modeling continuous-time event-oriented systems as well as discrete-time systems, and can be used together with continuous-modeling tools (such as Modelica-based simulators) to enable more robust execution of hybrid systems-of-systems. This combination allows heterogeneous model structures — including cellular automata, DEVS discrete-event models, ODEs, and partial differential equations (PDEs) — to be composed and executed together, illustrating the benefit of supporting varied model structures and behaviors inherent to true hybrid systems.

### Time Synchronization Strategies

```mermaid
sequenceDiagram
    participant Continuous as Continuous Solver<br/>(Plant Dynamics)
    participant Discrete as Discrete Event Sim<br/>(Controller/Scheduler)
    Continuous->>Continuous: Integrate state from t0 to t1
    Continuous->>Discrete: Output state at t1
    Discrete->>Discrete: Evaluate control logic,<br/>schedule next event
    Discrete->>Continuous: Send discrete control<br/>input / actuator command
    Continuous->>Continuous: Integrate state from t1 to t2<br/>(using new input)
    Note over Continuous,Discrete: Repeat with adaptive or<br/>fixed synchronization step
```

Note: the sequence diagram above is a conceptual timing illustration rendered as unrendered Mermaid syntax per this document's formatting requirements, not a live rendering.

- **Fixed-step synchronization**: Both simulators exchange data at fixed, predetermined time intervals; simple to implement but can miss fast discrete events occurring between synchronization points, or force the continuous solver to take unnecessarily small steps.
- **Variable-step / event-driven synchronization**: The continuous solver's adaptive step-size control is coordinated with discrete event timestamps, so a synchronization point is inserted exactly when a discrete event occurs — more accurate but requires tighter coupling between the two solvers' internal event-detection mechanisms (zero-crossing detection in the continuous solver, for instance, to detect when a guard condition is crossed).
- **Rollback/retry mechanisms**: Some co-simulation frameworks allow a simulator to roll back its state and retry with a smaller step size if a discrete event is detected to have occurred within a completed continuous integration interval, trading computational cost for accuracy.

### Domain-Specific Co-Simulation Frameworks

- **mosaik**: A co-simulation framework originally developed for complex cyber-physical energy systems, coupling domain-specific simulation tools and modeling approaches; a more recent version specifically addresses limitations in combining time-stepped and discrete-event simulation efficiently, extending event-handling capabilities for broader hybrid co-simulation scenarios.
- **SystemC TLM + FMI integration**: In automotive and embedded-systems CPS contexts, methodologies exist for encapsulating SystemC Transaction-Level Modeling (TLM) components — commonly used for hardware/software co-design — as FMI-compliant FMUs, enabling standardized integration of hardware-software co-design models into broader heterogeneous FMI-based co-simulation workflows, and addressing key technical challenges including time synchronization and data exchange across the different modeling domains.
- **Event-B / Ptolemy II co-simulation via FMI**: Illustrates coupling a formal, discrete-event-oriented specification and verification tool (Event-B) with a continuous-time-capable modeling and simulation environment (Ptolemy II) through the FMI standard, relevant for safety-critical CPS where formal verification of discrete control logic must be validated against continuous physical plant behavior.

### Example: Conceptual Hybrid Simulation Loop (Robot Controller + Continuous Plant)

```python
import numpy as np
from scipy.integrate import solve_ivp

class ContinuousPlant:
    """Simple 1-DOF robot joint: double integrator dynamics under torque input."""
    def __init__(self, mass=1.0):
        self.mass = mass

    def dynamics(self, t, state, torque):
        position, velocity = state
        acceleration = torque / self.mass
        return [velocity, acceleration]

class DiscreteController:
    """Discrete-time PD controller, sampled at fixed intervals."""
    def __init__(self, kp=10.0, kd=2.0, target=1.0):
        self.kp, self.kd, self.target = kp, kd, target

    def compute_torque(self, position, velocity):
        return self.kp * (self.target - position) - self.kd * velocity


def hybrid_simulate(plant, controller, t_end=5.0, control_dt=0.05):
    state = [0.0, 0.0]  # [position, velocity]
    t = 0.0
    history = []

    while t < t_end:
        # Discrete step: sample continuous state, compute control action
        torque = controller.compute_torque(state[0], state[1])

        # Continuous step: integrate plant dynamics forward under fixed torque
        sol = solve_ivp(
            plant.dynamics, [t, t + control_dt], state,
            args=(torque,), method="RK45"
        )
        state = sol.y[:, -1].tolist()
        t += control_dt
        history.append((t, state[0], state[1], torque))

    return history

plant = ContinuousPlant(mass=2.0)
controller = DiscreteController(kp=15.0, kd=4.0, target=1.0)
results = hybrid_simulate(plant, controller)
```

**Key Points**:

- The discrete controller executes once per `control_dt` interval (representative of a real digital controller's fixed sampling rate), while the continuous plant is integrated using an adaptive-step ODE solver (`solve_ivp` with RK45) within each discrete interval — a fixed-step synchronization pattern.
- Passing `torque` as a constant `args` parameter to the continuous integration assumes zero-order-hold actuation (the control input is held constant between samples), a standard and realistic simplification matching how most digital controllers actually drive physical actuators.
- This simplified example uses fixed-step synchronization for clarity; production hybrid co-simulation of safety-critical CPS typically requires additional handling for zero-crossing/guard-condition detection within the continuous integration interval, which this basic example does not implement. [Inference] Omitting event-detection-within-interval handling can produce inaccurate results whenever a discrete-triggering condition (e.g., a limit switch, a collision) occurs between rather than exactly at synchronization points.

### Applications in Robotics and Automation

- **Robot controller-plant co-simulation**: Validating a discrete digital controller (running at a fixed sample rate) against a continuous-time model of robot arm or mobile-base dynamics before deployment on physical hardware.
- **Networked/distributed robot control**: Modeling communication network effects (packet loss, discrete transmission events, variable latency) coupled with continuous robot dynamics, relevant for teleoperated or multi-robot systems where network-induced discrete events materially affect closed-loop stability.
- **Manufacturing cell digital twins**: Coupling discrete-event production scheduling/logistics models with continuous physics simulation of individual robot motion and dynamics within the same digital twin, so that high-level throughput analysis and low-level motion feasibility can be assessed together.
- **Smart grid and energy-aware robotics**: For battery-powered robot fleets (e.g., AGVs/AMRs), coupling continuous battery discharge/charging dynamics with discrete task-scheduling and charging-station-allocation events.
- **Safety-critical embedded control validation**: Co-simulating formally verified discrete control logic against continuous physical plant models to validate that discrete-level safety guarantees hold under real continuous-time physical behavior, relevant to certification processes for safety-critical robotic systems.

### Common Pitfalls

- **Naively applying pure FMI co-simulation to systems with fast discrete dynamics**: Standard FMI's limited native support for discrete/discontinuous signals can silently produce inaccurate results at the cyber-physical boundary unless a hybrid-co-simulation-aware extension or tool is used.
- **Fixed synchronization steps too coarse relative to discrete event timing**: Can cause a synchronization step to "miss" or misalign a discrete event that actually occurred partway through the interval, introducing timing errors that compound over a long simulation run.
- **Ignoring zero-crossing/guard-condition detection**: In hybrid automata-style models, failing to detect exactly when a mode-switching condition is crossed (rather than only sampling state at fixed intervals) can produce qualitatively wrong simulated behavior, especially for stiff or fast-switching systems.
- **Assuming numerical solver compatibility across coupled tools**: Different continuous solvers (fixed-step vs. adaptive-step, different integration methods) coupled via co-simulation can produce inconsistent results if their respective error tolerances and step-size behaviors are not carefully reconciled.
- **Treating co-simulation and unified modeling as interchangeable without considering trade-offs**: Co-simulation offers tool flexibility and reuse of specialized simulators but introduces synchronization complexity; unified modeling languages like Modelica avoid synchronization issues but require the entire system to be expressible in one formalism — the right choice depends on whether reusing existing specialized tools outweighs the benefit of a single coherent solver.

### Related Topics

- Discrete-event simulation fundamentals
- Hybrid automata and hybrid systems verification
- Functional Mock-up Interface (FMI) and Functional Mock-up Units (FMU)
- Modelica and equation-based physical modeling
- Digital twin architectures for robotic work cells
- Model-based design for cyber-physical systems
- DEVS formalism and multi-formalism system-of-systems simulation
- Real-time control system validation and hardware-in-the-loop testing