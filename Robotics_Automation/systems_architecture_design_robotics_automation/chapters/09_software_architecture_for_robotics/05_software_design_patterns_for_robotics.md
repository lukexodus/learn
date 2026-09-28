## Software Design Patterns for Robotics


### Overview: Why Generic Patterns Need Robotics-Specific Framing

Classic software design patterns (Gang of Four — Observer, Strategy, Factory, Command, etc.) transfer to robotics largely intact, but robotics imposes constraints — real-time deadlines, hardware abstraction needs, distributed process boundaries, safety requirements — that reshape how and where each pattern is applied. This item surveys the patterns that recur most often across robotic software architectures, distinguishing generic object-oriented patterns from patterns that are effectively robotics-native idioms.

### Hardware Abstraction Layer (HAL) Pattern

The HAL pattern defines an abstract interface for a class of hardware (e.g., "motor driver," "IMU," "gripper") that concrete implementations fulfill for specific hardware models. Application logic depends only on the abstract interface, never a specific vendor's driver, making hardware swaps and simulation substitution structural rather than invasive.

```mermaid
classDiagram
    class IMotorDriver {
        \<\<interface\>\>
        +setVelocity(rpm)
        +getEncoderPosition()
        +emergencyStop()
    }
    class MaxonEPOSDriver {
        +setVelocity(rpm)
        +getEncoderPosition()
        +emergencyStop()
    }
    class ODriveDriver {
        +setVelocity(rpm)
        +getEncoderPosition()
        +emergencyStop()
    }
    class SimulatedMotorDriver {
        +setVelocity(rpm)
        +getEncoderPosition()
        +emergencyStop()
    }
    IMotorDriver <|.. MaxonEPOSDriver
    IMotorDriver <|.. ODriveDriver
    IMotorDriver <|.. SimulatedMotorDriver
    ControlLoop --> IMotorDriver
```

This is architecturally load-bearing rather than optional in robotics: it is what allows the exact same planning/control codebase to run against Gazebo/Ignition simulation and physical hardware without modification (`ros2_control`'s hardware interface abstraction is a direct production instance of this pattern), enabling simulation-based testing and CI without physical robot access.

```cpp
// Abstract interface (C++)
class IMotorDriver {
public:
    virtual void setVelocity(double rpm) = 0;
    virtual double getEncoderPosition() const = 0;
    virtual void emergencyStop() = 0;
    virtual ~IMotorDriver() = default;
};

// Concrete implementation
class ODriveDriver : public IMotorDriver {
public:
    void setVelocity(double rpm) override {
        // vendor-specific CAN/UART protocol call
    }
    double getEncoderPosition() const override {
        // vendor-specific read
        return 0.0;
    }
    void emergencyStop() override {
        // vendor-specific stop sequence
    }
};
```

### Observer Pattern (Publish-Subscribe)

The Observer pattern — subjects notify registered observers of state changes without knowing their concrete type — is the object-oriented ancestor of the publish-subscribe communication pattern that underlies most robotic middleware. Within a single process, it is used for internal event propagation (a sensor manager notifying multiple internal consumers of new data); across processes, it manifests as the middleware pub-sub itself (ROS2 topics, DDS DataWriters/DataReaders).

```mermaid
classDiagram
    class Subject {
        \<\<interface\>\>
        +attach(Observer)
        +detach(Observer)
        +notify()
    }
    class SensorManager {
        -observers: List~Observer~
        +notify()
    }
    class Observer {
        \<\<interface\>\>
        +update(data)
    }
    class Logger {
        +update(data)
    }
    class SafetyMonitor {
        +update(data)
    }
    Subject <|.. SensorManager
    Observer <|.. Logger
    Observer <|.. SafetyMonitor
    SensorManager --> Observer
```

The distinction worth making explicit: intra-process Observer implementations can call `update()` synchronously and cheaply, while the middleware-level pub-sub equivalent (across process/machine boundaries) always carries serialization and transport cost — an architectural reason to keep tightly-coupled, high-frequency internal event chains in-process rather than routing them through inter-process middleware unnecessarily.

### Strategy Pattern

The Strategy pattern encapsulates interchangeable algorithms behind a common interface, selected and swapped at runtime. In robotics, this is the standard mechanism for supporting multiple interchangeable algorithms for the same architectural role — multiple path planners (A*, RRT*, Dijkstra), multiple local controllers (DWB, TEB, MPPI), or multiple localization algorithms — without the calling code needing to know which specific algorithm is active.

```cpp
class IPathPlanner {
public:
    virtual Path plan(const Pose& start, const Pose& goal, const Costmap& map) = 0;
    virtual ~IPathPlanner() = default;
};

class AStarPlanner : public IPathPlanner {
public:
    Path plan(const Pose& start, const Pose& goal, const Costmap& map) override {
        // A* implementation
    }
};

class RRTStarPlanner : public IPathPlanner {
public:
    Path plan(const Pose& start, const Pose& goal, const Costmap& map) override {
        // RRT* implementation
    }
};

// Consumer depends only on the interface
class Navigator {
    std::unique_ptr<IPathPlanner> planner_;
public:
    explicit Navigator(std::unique_ptr<IPathPlanner> p) : planner_(std::move(p)) {}
    Path computeRoute(const Pose& s, const Pose& g, const Costmap& m) {
        return planner_->plan(s, g, m);
    }
};
```

Nav2's plugin-based planner/controller architecture is a direct production instance: planners and controllers are loaded as runtime-selectable plugins conforming to a shared interface, letting users swap algorithms via configuration rather than code changes.

### Command Pattern

The Command pattern encapsulates a request (an action to perform, with its parameters) as a standalone object, decoupling the invoker from the executor and enabling queuing, logging, undo, and deferred/asynchronous execution. This maps naturally onto robotic action/task queuing: a motion command, a gripper command, or a manipulation task can be represented as a Command object, queued, logged for post-hoc debugging, and potentially reversed (a "return to previous pose" undo for certain motion classes).

```mermaid
classDiagram
    class ICommand {
        \<\<interface\>\>
        +execute()
        +undo()
    }
    class MoveToCommand {
        -targetPose
        +execute()
        +undo()
    }
    class GripCommand {
        -force
        +execute()
        +undo()
    }
    class CommandQueue {
        -history: List~ICommand~
        +enqueue(ICommand)
        +executeNext()
        +undoLast()
    }
    ICommand <|.. MoveToCommand
    ICommand <|.. GripCommand
    CommandQueue --> ICommand
```

ROS2 Actions (discussed under Robot Operating System architecture) are functionally a middleware-native realization of this pattern: a goal object encapsulates a request, is queued and executed asynchronously, supports cancellation, and reports a terminal result — the same structural intent as the Command pattern, implemented at the middleware layer rather than in-process.

### State and Strategy Relationship in Robotics

The State pattern (an object's behavior changes based on internal state, with state-specific behavior encapsulated in per-state classes rather than conditional branching) is the object-oriented implementation technique frequently underlying the finite state machines discussed under state machines and behavior trees — each FSM state can be realized as a class implementing a shared interface, with the context object delegating to whichever state instance is currently active, avoiding large `switch`/`if-else` blocks that grow unmanageable as states and transitions accumulate.

```cpp
class RobotState {
public:
    virtual void handleObstacle(RobotContext& ctx) = 0;
    virtual void handleGoalReached(RobotContext& ctx) = 0;
    virtual ~RobotState() = default;
};

class NavigatingState : public RobotState {
public:
    void handleObstacle(RobotContext& ctx) override {
        ctx.setState(std::make_unique<AvoidingObstacleState>());
    }
    void handleGoalReached(RobotContext& ctx) override {
        ctx.setState(std::make_unique<IdleState>());
    }
};
```

### Factory Pattern for Hardware and Plugin Instantiation

The Factory pattern centralizes object creation logic, particularly valuable in robotics for instantiating hardware drivers or algorithm plugins based on runtime configuration (a YAML/parameter file naming which concrete implementation to load) rather than compile-time code paths. This pairs directly with the HAL and Strategy patterns above — the factory is typically what constructs the concrete `IMotorDriver` or `IPathPlanner` implementation selected via configuration, often backed by a plugin-loading mechanism (`pluginlib` in ROS, or a `dlopen`-based loader) so new implementations can be added without recompiling the consuming code.

```cpp
std::unique_ptr<IMotorDriver> MotorDriverFactory::create(const std::string& type) {
    if (type == "odrive") return std::make_unique<ODriveDriver>();
    if (type == "maxon_epos") return std::make_unique<MaxonEPOSDriver>();
    if (type == "simulated") return std::make_unique<SimulatedMotorDriver>();
    throw std::invalid_argument("Unknown motor driver type: " + type);
}
```

### Producer-Consumer Pattern with Bounded Buffers

Distinct from generic pub-sub, the Producer-Consumer pattern with an explicit bounded buffer addresses the specific architectural problem of a fast producer (a high-rate sensor) feeding a slower consumer (an expensive perception algorithm) without unbounded memory growth. This connects directly to the real-time software design concerns of bounded resource use and backpressure: the buffer's overflow policy (block the producer, drop oldest, drop newest) is an explicit architectural decision with real consequences — dropping oldest sensor frames is generally correct for perception (latest data is most relevant), while dropping newest may be appropriate for an ordered command queue where sequence matters.

```mermaid
graph LR
    Producer["Camera Driver - 30Hz (svg_diagram)"] --> Buffer["Bounded Ring Buffer, size=3 (svg_diagram)"]
    Buffer --> Consumer["Object Detector - ~10Hz (svg_diagram)"]
    Buffer -.overflow: drop oldest.-> Discard[Discarded Frame]
```

### Adapter Pattern for Protocol and Middleware Translation

The Adapter pattern wraps an incompatible interface to make it conform to an expected one, widely used in robotics to bridge between middleware domains or hardware protocols discussed under middleware and distributed computing — for instance, an adapter node translating between a legacy serial-protocol sensor and a modern DDS-based topic, or bridging ROS1 and ROS2 graphs during a migration period (`ros1_bridge` is a production example of this pattern applied at the middleware level).

### Singleton Pattern: Common Misapplication in Robotics

The Singleton pattern (ensuring a class has exactly one instance, globally accessible) appears frequently in robotics codebases for hardware managers or configuration objects, but it is architecturally risky in this domain specifically: singletons complicate the HAL pattern's core benefit (swapping a hardware driver for a simulated one becomes harder when code reaches a hardcoded global instance rather than an injected interface), and they interact poorly with the HAL-driven testability that simulation-based robotics development depends on. [Inference] The generally preferable alternative, consistent with the HAL and Factory patterns above, is dependency injection — passing the needed interface into a class's constructor rather than having it reach for a global — though a small number of genuinely single-instance system resources (a hardware bus handle, in some architectures) may still justify a carefully-scoped singleton.

### Pattern Interaction in a Typical Robotic Architecture

```mermaid
graph TB
    Config["YAML Config"] --> Factory["Factory Pattern (svg_diagram)"]
    Factory -->|constructs| HAL["HAL Interface Instance (svg_diagram)"]
    Factory -->|constructs| Strategy["Strategy: Planner/Controller (svg_diagram)"]
    Sensor["Sensor Driver"] -->|Observer/Pub-Sub| Buffer["Producer-Consumer Buffer (svg_diagram)"]
    Buffer --> Perception["Perception Module"]
    Perception --> StatePattern["State Pattern: FSM Context (svg_diagram)"]
    StatePattern -->|issues| Command["Command Pattern: Motion Goal (svg_diagram)"]
    Command --> HAL
```

**Key Points**

- The Hardware Abstraction Layer pattern is the structural foundation enabling simulation/hardware interchangeability and is effectively mandatory in production robotic architectures, not merely a nice-to-have.
- Observer/pub-sub exists at two distinct scales in robotics — cheap intra-process notification versus costlier inter-process middleware transport — and conflating them has real performance implications.
- Strategy and Factory patterns together are what let robotic systems swap planners, controllers, and drivers via configuration rather than code changes (Nav2's plugin architecture is a direct instance).
- Command pattern and ROS2 Actions share the same structural intent — encapsulated, queueable, cancellable requests — implemented at different layers (in-process object vs. middleware primitive).
- The State pattern is commonly the implementation technique underlying finite state machines discussed elsewhere in this curriculum.
- Producer-Consumer with bounded buffers makes backpressure and overflow policy an explicit, reasoned architectural decision rather than an accident of unbounded queuing.
- Singletons are a common but risky pattern in robotics due to their tension with HAL-driven testability; dependency injection is generally the safer default.

**Next Steps**

- `ros2_control` hardware interface architecture as a production HAL implementation
- `pluginlib` and runtime plugin-loading mechanisms in ROS2
- Dependency injection frameworks and patterns in C++/Python robotics codebases
- Nav2 planner/controller plugin interface design in depth
- Lock-free bounded buffer implementation for producer-consumer pipelines
- Anti-patterns in robotic software architecture (tight hardware coupling, God objects, synchronous chains across middleware boundaries)