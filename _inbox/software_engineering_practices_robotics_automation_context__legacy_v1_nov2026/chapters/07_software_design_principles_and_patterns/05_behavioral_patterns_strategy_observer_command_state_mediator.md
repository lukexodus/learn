## Behavioral Patterns


### Overview

Behavioral design patterns describe how objects and classes communicate, distribute responsibility, and coordinate control flow. They are catalogued in the Gang of Four (GoF) book *Design Patterns: Elements of Reusable Object-Oriented Software*, which defines eleven behavioral patterns. This reference covers five of the most widely used: **Strategy**, **Observer**, **Command**, **State**, and **Mediator**.

In robotics and automation software, behavioral patterns appear constantly: swappable path-planning algorithms (Strategy), sensor and telemetry event distribution (Observer), queued and undoable motion instructions (Command), robot operating modes and safety interlocks (State), and coordination among subsystems such as arm, gripper, and vision (Mediator).

**Key Points**

- Behavioral patterns reduce coupling between the object that *initiates* an interaction and the object(s) that *perform* it.
- Strategy, State, and Command all rely on **polymorphism** and composition instead of conditionals or inheritance chains.
- Observer and Mediator both manage many-to-many communication, but with different topologies (decentralized publish/subscribe versus centralized hub).
- Behavior described here is language-agnostic; the examples use Python 3.10+ with type hints. Details such as thread-safety and performance vary by runtime and implementation.

### Pattern Comparison

| Pattern | Intent | Varies | Typical Robotics Use |
| --- | --- | --- | --- |
| Strategy | Encapsulate interchangeable algorithms | Algorithm chosen at runtime by the client | Path planners, PID vs. MPC controllers, grasp selection |
| Observer | Notify dependents of state changes | Set of subscribers | Sensor streams, health monitoring, UI dashboards |
| Command | Encapsulate a request as an object | Request, its timing, and its lifetime | Motion queues, undo/redo, macro recording, remote operation |
| State | Alter behavior when internal state changes | Behavior tied to the current state object | Robot mode machine (Idle, Homing, Running, E-Stop) |
| Mediator | Centralize complex inter-object communication | Interaction logic among peers | Cell controller coordinating arm, conveyor, and vision |

### Strategy

#### Intent

Define a family of algorithms, encapsulate each one behind a common interface, and make them interchangeable. The client (called the **context**) delegates work to a strategy object and can swap it at runtime without changing the context's code.

#### Structure

```mermaid
classDiagram
    class Context {
        -strategy: Strategy
        +set_strategy(s: Strategy)
        +execute(data)
    }
    class Strategy {
        \<\<interface\>\>
        +compute(data)
    }
    class ConcreteStrategyA {
        +compute(data)
    }
    class ConcreteStrategyB {
        +compute(data)
    }
    Context o--> Strategy
    Strategy <|.. ConcreteStrategyA
    Strategy <|.. ConcreteStrategyB
```

#### When to Use

- Multiple variants of an algorithm exist and the choice depends on runtime conditions.
- A class contains large `if/elif` or `switch` blocks that select behavior.
- Algorithm-specific data or logic should be hidden from the client.

#### Example: Interchangeable Path Planners

```python
from __future__ import annotations
from abc import ABC, abstractmethod
from dataclasses import dataclass

Point = tuple[float, float]

class PathPlanner(ABC):
    """Strategy interface."""
    @abstractmethod
    def plan(self, start: Point, goal: Point) -> list[Point]: ...

class StraightLinePlanner(PathPlanner):
    def plan(self, start: Point, goal: Point) -> list[Point]:
        steps = 5
        return [
            (start[0] + (goal[0] - start[0]) * i / steps,
             start[1] + (goal[1] - start[1]) * i / steps)
            for i in range(steps + 1)
        ]

class WaypointPlanner(PathPlanner):
    """Routes through a fixed intermediate waypoint (e.g., to avoid an obstacle)."""
    def __init__(self, via: Point):
        self.via = via

    def plan(self, start: Point, goal: Point) -> list[Point]:
        return [start, self.via, goal]

@dataclass
class Navigator:
    """Context."""
    planner: PathPlanner

    def set_planner(self, planner: PathPlanner) -> None:
        self.planner = planner

    def navigate(self, start: Point, goal: Point) -> list[Point]:
        return self.planner.plan(start, goal)

nav = Navigator(StraightLinePlanner())
print(nav.navigate((0, 0), (10, 10)))

nav.set_planner(WaypointPlanner(via=(5, 0)))
print(nav.navigate((0, 0), (10, 10)))
```

**Output**

```plaintext
[(0.0, 0.0), (2.0, 2.0), (4.0, 4.0), (6.0, 6.0), (8.0, 8.0), (10.0, 10.0)]
[(0, 0), (5, 0), (10, 10)]
```

#### Pythonic Variant

In languages with first-class functions, a strategy can be a plain callable, removing the need for class hierarchies when the strategy has no state:

```python
from typing import Callable

Controller = Callable[[float, float], float]  # (setpoint, measurement) -> command

def proportional(setpoint: float, measurement: float, kp: float = 0.8) -> float:
    return kp * (setpoint - measurement)

def bang_bang(setpoint: float, measurement: float) -> float:
    return 1.0 if measurement < setpoint else 0.0

def run_step(controller: Controller, setpoint: float, measurement: float) -> float:
    return controller(setpoint, measurement)

print(run_step(proportional, 10.0, 7.0))
print(run_step(bang_bang, 10.0, 7.0))
```

#### Trade-offs

- **Benefits:** Eliminates conditional logic, supports the Open/Closed Principle, and makes algorithms independently testable.
- **Costs:** Clients must know the differences between strategies to choose one; additional objects increase class count; strategies may need access to context data, which requires either passing parameters or exposing context internals.

### Observer

#### Intent

Define a one-to-many dependency so that when one object (the **subject**, also called publisher) changes state, all registered dependents (the **observers**, also called subscribers) are notified automatically.

#### Structure

```mermaid
classDiagram
    class Subject {
        -observers: list
        +attach(o: Observer)
        +detach(o: Observer)
        +notify()
    }
    class Observer {
        \<\<interface\>\>
        +update(event)
    }
    class ConcreteSubject {
        -state
        +get_state()
        +set_state(s)
    }
    class ConcreteObserver {
        +update(event)
    }
    Subject <|-- ConcreteSubject
    Observer <|.. ConcreteObserver
    Subject o--> Observer
```

#### Push vs. Pull Models

- **Push:** The subject sends the changed data in the notification. Observers receive everything but may get data they do not need.
- **Pull:** The subject sends a minimal signal and observers query the subject for details. This reduces payload coupling but adds round trips.

#### Example: Sensor Publisher with Multiple Subscribers

```python
from __future__ import annotations
from abc import ABC, abstractmethod
from dataclasses import dataclass

@dataclass(frozen=True)
class Reading:
    sensor_id: str
    value: float

class Observer(ABC):
    @abstractmethod
    def update(self, reading: Reading) -> None: ...

class Sensor:
    """Subject."""
    def __init__(self, sensor_id: str):
        self.sensor_id = sensor_id
        self._observers: list[Observer] = []

    def attach(self, observer: Observer) -> None:
        if observer not in self._observers:
            self._observers.append(observer)

    def detach(self, observer: Observer) -> None:
        self._observers.remove(observer)

    def publish(self, value: float) -> None:
        reading = Reading(self.sensor_id, value)
        # Iterate over a copy so observers may detach during notification.
        for observer in list(self._observers):
            observer.update(reading)

class Logger(Observer):
    def update(self, reading: Reading) -> None:
        print(f"[LOG] {reading.sensor_id}={reading.value}")

class OverheatAlarm(Observer):
    def __init__(self, threshold: float):
        self.threshold = threshold

    def update(self, reading: Reading) -> None:
        if reading.value > self.threshold:
            print(f"[ALARM] {reading.sensor_id} exceeded {self.threshold}")

motor_temp = Sensor("motor_temp")
motor_temp.attach(Logger())
motor_temp.attach(OverheatAlarm(threshold=80.0))

motor_temp.publish(65.0)
motor_temp.publish(92.5)
```

**Output**

```plaintext
[LOG] motor_temp=65.0
[LOG] motor_temp=92.5
[ALARM] motor_temp exceeded 80.0
```

#### Sequence of a Notification

```mermaid
sequenceDiagram
    participant S as Sensor (Subject)
    participant L as Logger
    participant A as OverheatAlarm
    S->>S: publish(92.5)
    S->>L: update(reading)
    S->>A: update(reading)
    A-->>A: value > threshold, raise alarm
```

#### Design Considerations

- **Lifecycle and memory leaks:** A subject holding strong references to observers can keep them alive after they should be collected (the "lapsed listener" problem). Use explicit `detach` or weak references (for example, Python's `weakref.WeakSet`).
- **Notification order:** Order is generally unspecified by the pattern; do not rely on it.
- **Reentrancy:** An observer that modifies the subject during notification can cause cascading or infinite updates.
- **Threading:** Synchronous notification runs observers on the publisher's thread; a slow observer blocks the publisher. Asynchronous dispatch introduces ordering and delivery concerns (behavior varies by implementation).
- **Relation to Pub/Sub:** Observer typically has direct subject-to-observer references. Publish/subscribe systems (for example, ROS topics or message brokers) add a broker that decouples publishers from subscribers entirely.

### Command

#### Intent

Encapsulate a request as an object, letting you parameterize clients with different requests, queue or log requests, and support undoable operations.

#### Participants

- **Command:** Interface declaring `execute()` (and optionally `undo()`).
- **ConcreteCommand:** Binds a receiver to an action.
- **Receiver:** Object that performs the real work.
- **Invoker:** Triggers commands without knowing their concrete type.
- **Client:** Creates commands and assigns receivers.

#### Structure

```mermaid
classDiagram
    class Command {
        \<\<interface\>\>
        +execute()
        +undo()
    }
    class MoveCommand {
        -receiver: Arm
        -target
        -previous
        +execute()
        +undo()
    }
    class Invoker {
        -history: list
        +run(c: Command)
        +undo_last()
    }
    class Arm {
        +move_to(pos)
    }
    Command <|.. MoveCommand
    MoveCommand --> Arm
    Invoker o--> Command
```

#### Example: Undoable Motion Commands with a History Stack

```python
from __future__ import annotations
from abc import ABC, abstractmethod

class Arm:
    """Receiver."""
    def __init__(self) -> None:
        self.position: tuple[float, float, float] = (0.0, 0.0, 0.0)
        self.gripper_closed = False

    def move_to(self, pos: tuple[float, float, float]) -> None:
        self.position = pos
        print(f"Arm moved to {pos}")

    def set_gripper(self, closed: bool) -> None:
        self.gripper_closed = closed
        print(f"Gripper {'closed' if closed else 'opened'}")

class Command(ABC):
    @abstractmethod
    def execute(self) -> None: ...
    @abstractmethod
    def undo(self) -> None: ...

class MoveCommand(Command):
    def __init__(self, arm: Arm, target: tuple[float, float, float]):
        self.arm = arm
        self.target = target
        self._previous: tuple[float, float, float] | None = None

    def execute(self) -> None:
        self._previous = self.arm.position  # snapshot for undo
        self.arm.move_to(self.target)

    def undo(self) -> None:
        if self._previous is not None:
            self.arm.move_to(self._previous)

class GripCommand(Command):
    def __init__(self, arm: Arm, close: bool):
        self.arm = arm
        self.close = close
        self._previous: bool | None = None

    def execute(self) -> None:
        self._previous = self.arm.gripper_closed
        self.arm.set_gripper(self.close)

    def undo(self) -> None:
        if self._previous is not None:
            self.arm.set_gripper(self._previous)

class Invoker:
    def __init__(self) -> None:
        self._history: list[Command] = []

    def run(self, command: Command) -> None:
        command.execute()
        self._history.append(command)

    def undo_last(self) -> None:
        if self._history:
            self._history.pop().undo()

arm = Arm()
inv = Invoker()
inv.run(MoveCommand(arm, (10.0, 0.0, 5.0)))
inv.run(GripCommand(arm, close=True))
inv.undo_last()
inv.undo_last()
```

**Output**

```plaintext
Arm moved to (10.0, 0.0, 5.0)
Gripper closed
Gripper opened
Arm moved to (0.0, 0.0, 0.0)
```

#### Macro Commands and Queues

A **composite** (macro) command holds a list of commands and executes them in order, undoing in reverse order. Combined with a queue, this yields a job scheduler:

```python
class MacroCommand(Command):
    def __init__(self, commands: list[Command]):
        self.commands = commands

    def execute(self) -> None:
        for c in self.commands:
            c.execute()

    def undo(self) -> None:
        for c in reversed(self.commands):
            c.undo()

pick_and_place = MacroCommand([
    MoveCommand(arm, (10.0, 0.0, 5.0)),
    GripCommand(arm, close=True),
    MoveCommand(arm, (0.0, 10.0, 5.0)),
    GripCommand(arm, close=False),
])
inv.run(pick_and_place)
```

#### Design Considerations

- **Undo strategy:** Store a snapshot of prior state (as above) or compute an inverse operation. Snapshots are simpler; inverses use less memory but are not always definable (for example, an irreversible physical action such as dispensing material has no true undo).
- **Physical systems:** In robotics, "undo" of a motion is a new motion, not a rewind of time; it may be unsafe or impossible in the current environment. Validate reversibility before exposing undo.
- **Serialization:** Because commands are data, they can be logged, persisted, replayed, or sent over a network (for example, for remote teleoperation or audit trails).
- **Memory growth:** Bound the history stack when commands are numerous.

### State

#### Intent

Allow an object to alter its behavior when its internal state changes, so that it appears to change its class. Each state is represented by its own object, and the context delegates state-dependent behavior to the current state object.

#### Structure

```mermaid
classDiagram
    class Robot {
        -state: RobotState
        +transition_to(s: RobotState)
        +start()
        +stop()
        +emergency_stop()
    }
    class RobotState {
        \<\<interface\>\>
        +start(robot)
        +stop(robot)
        +emergency_stop(robot)
    }
    class IdleState
    class RunningState
    class EStopState
    Robot o--> RobotState
    RobotState <|.. IdleState
    RobotState <|.. RunningState
    RobotState <|.. EStopState
```

#### State Diagram of the Example

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: start
    Running --> Idle: stop
    Idle --> EStop: emergency_stop
    Running --> EStop: emergency_stop
    EStop --> Idle: reset
```

#### Example: Robot Operating Modes

```python
from __future__ import annotations
from abc import ABC

class RobotState(ABC):
    """Default implementations reject the action; states override what they allow."""
    def start(self, robot: "Robot") -> None:
        print(f"  start rejected in {type(self).__name__}")

    def stop(self, robot: "Robot") -> None:
        print(f"  stop rejected in {type(self).__name__}")

    def emergency_stop(self, robot: "Robot") -> None:
        robot.transition_to(EStopState())

    def reset(self, robot: "Robot") -> None:
        print(f"  reset rejected in {type(self).__name__}")

class IdleState(RobotState):
    def start(self, robot: "Robot") -> None:
        robot.transition_to(RunningState())

class RunningState(RobotState):
    def stop(self, robot: "Robot") -> None:
        robot.transition_to(IdleState())

class EStopState(RobotState):
    def emergency_stop(self, robot: "Robot") -> None:
        pass  # already stopped

    def reset(self, robot: "Robot") -> None:
        robot.transition_to(IdleState())

class Robot:
    def __init__(self) -> None:
        self._state: RobotState = IdleState()

    def transition_to(self, state: RobotState) -> None:
        print(f"{type(self._state).__name__} -> {type(state).__name__}")
        self._state = state

    def start(self) -> None: self._state.start(self)
    def stop(self) -> None: self._state.stop(self)
    def emergency_stop(self) -> None: self._state.emergency_stop(self)
    def reset(self) -> None: self._state.reset(self)

robot = Robot()
robot.start()
robot.start()            # rejected: already running
robot.emergency_stop()
robot.start()            # rejected: must reset first
robot.reset()
```

**Output**

```plaintext
IdleState -> RunningState
  start rejected in RunningState
RunningState -> EStopState
  start rejected in EStopState
EStopState -> IdleState
```

#### Who Owns Transitions?

- **State-owned transitions** (shown above): each state decides its successor. This localizes logic but couples states to each other.
- **Context-owned transitions:** the context holds a transition table. This centralizes flow control and keeps states independent, at the cost of a larger context.

#### State vs. Strategy

The two patterns share the same class structure but differ in intent:

| Aspect | State | Strategy |
| --- | --- | --- |
| Who selects the variant | The state objects or context, based on internal conditions | The client, externally |
| Awareness of siblings | States often know about successor states | Strategies are independent of each other |
| Change over time | Changes automatically as the object progresses | Typically set once, changed occasionally |

#### Design Considerations

- Stateless state objects can be shared as singletons (the Flyweight pattern) to avoid repeated allocation.
- For large machines, consider a table-driven finite state machine or a dedicated library; hierarchical state machines (statecharts) handle nested modes.
- In safety-critical systems, verify that every state defines a defined response to `emergency_stop`, and test transitions exhaustively.

### Mediator

#### Intent

Define an object that encapsulates how a set of objects interact. Mediator promotes loose coupling by preventing objects from referring to each other explicitly, replacing many-to-many dependencies with many-to-one dependencies on the mediator.

#### Structure

```mermaid
classDiagram
    class Mediator {
        \<\<interface\>\>
        +notify(sender, event)
    }
    class CellController {
        -arm
        -conveyor
        -camera
        +notify(sender, event)
    }
    class Component {
        #mediator: Mediator
    }
    class Conveyor
    class Camera
    class Arm
    Mediator <|.. CellController
    Component <|-- Conveyor
    Component <|-- Camera
    Component <|-- Arm
    Component --> Mediator
    CellController --> Conveyor
    CellController --> Camera
    CellController --> Arm
```

#### Example: Robotic Work Cell Coordinator

```python
from __future__ import annotations
from abc import ABC, abstractmethod

class Mediator(ABC):
    @abstractmethod
    def notify(self, sender: "Component", event: str) -> None: ...

class Component:
    def __init__(self) -> None:
        self.mediator: Mediator | None = None

class Conveyor(Component):
    def start(self) -> None:
        print("Conveyor: running")

    def stop(self) -> None:
        print("Conveyor: stopped")

    def part_arrived(self) -> None:
        print("Conveyor: part at station")
        self.mediator.notify(self, "part_arrived")

class Camera(Component):
    def inspect(self) -> None:
        print("Camera: inspecting part")
        self.mediator.notify(self, "inspection_passed")

class Arm(Component):
    def pick(self) -> None:
        print("Arm: picking part")
        self.mediator.notify(self, "pick_done")

class CellController(Mediator):
    def __init__(self, conveyor: Conveyor, camera: Camera, arm: Arm):
        self.conveyor, self.camera, self.arm = conveyor, camera, arm
        for c in (conveyor, camera, arm):
            c.mediator = self

    def notify(self, sender: Component, event: str) -> None:
        if event == "part_arrived":
            self.conveyor.stop()
            self.camera.inspect()
        elif event == "inspection_passed":
            self.arm.pick()
        elif event == "pick_done":
            self.conveyor.start()

conveyor, camera, arm = Conveyor(), Camera(), Arm()
CellController(conveyor, camera, arm)
conveyor.part_arrived()
```

**Output**

```plaintext
Conveyor: part at station
Conveyor: stopped
Camera: inspecting part
Arm: picking part
Conveyor: running
```

Note that `Conveyor`, `Camera`, and `Arm` never reference each other; all coordination rules live in `CellController`.

#### Mediator vs. Observer

| Aspect | Mediator | Observer |
| --- | --- | --- |
| Topology | Centralized hub with coordination logic | Distributed; subject broadcasts to subscribers |
| Where logic lives | In the mediator | In each observer |
| Component awareness | Components know only the mediator | Observers know the subject; subject knows only the observer interface |
| Risk | Mediator becomes a "god object" | Hidden update chains that are hard to trace |

A Mediator is frequently implemented *using* Observer internally (components publish events; the mediator subscribes).

#### Design Considerations

- **God-object risk:** As rules accumulate, the mediator can grow unmanageable. Split by subdomain or delegate to sub-mediators or a state machine.
- **Single point of failure:** In robotics, a central coordinator's failure halts the cell; design watchdogs and safe-state fallbacks.
- **Testing:** Components can be tested in isolation with a fake mediator; the mediator can be tested with stub components.

### Combining the Patterns

These patterns compose naturally in a single robot control stack:

```mermaid
flowchart TD
    S[Sensors: Subject] -->|Observer: readings| M[Cell Controller: Mediator]
    M -->|Command: enqueue motion| Q[Command Queue / Invoker]
    Q -->|execute| R[Robot: State machine]
    R -->|delegates planning| P[PathPlanner: Strategy]
    R -->|Observer: state change events| U[Dashboard / Logger]
```

- Sensors publish readings (Observer).
- The cell controller reacts and issues motion requests (Mediator).
- Requests are wrapped as queued, loggable commands (Command).
- The robot accepts or rejects commands depending on its mode (State).
- Accepted motion commands select a planning algorithm (Strategy).

### Choosing Among the Patterns

| Problem Symptom | Consider |
| --- | --- |
| Long conditionals selecting an algorithm | Strategy |
| One change must update an unknown number of listeners | Observer |
| Need undo, queueing, logging, or deferred execution of requests | Command |
| Object behavior differs by mode and conditionals on a mode flag are spreading | State |
| Many peer objects hold references to each other | Mediator |

### Common Pitfalls

- **Overengineering:** Applying a pattern to a two-branch conditional adds indirection without benefit. [Inference] Patterns pay off once variation points recur or are expected to grow.
- **Observer storms:** Cascading notifications can cause performance problems or feedback loops in high-frequency sensor pipelines.
- **Command bloat:** One class per action can multiply quickly; a generic command that wraps a callable is often sufficient.
- **State explosion:** Many orthogonal flags multiplied together produce combinatorial states; use hierarchical or parallel state machines.
- **Mediator centralization:** Business rules concentrated in one class become the bottleneck for change.

### Testing Strategies

```python
import unittest

class TestStrategy(unittest.TestCase):
    def test_planners_are_interchangeable(self):
        nav = Navigator(StraightLinePlanner())
        self.assertEqual(len(nav.navigate((0, 0), (1, 1))), 6)
        nav.set_planner(WaypointPlanner((0.5, 0)))
        self.assertEqual(len(nav.navigate((0, 0), (1, 1))), 3)

class TestCommand(unittest.TestCase):
    def test_undo_restores_position(self):
        arm = Arm()
        inv = Invoker()
        inv.run(MoveCommand(arm, (1.0, 2.0, 3.0)))
        inv.undo_last()
        self.assertEqual(arm.position, (0.0, 0.0, 0.0))
```

- **Strategy:** Test each strategy in isolation against the shared interface contract.
- **Observer:** Attach a recording fake observer and assert on received events and their order-independent content.
- **Command:** Assert that `execute` followed by `undo` restores the prior state.
- **State:** Drive the context through every valid and invalid transition and assert the resulting state.
- **Mediator:** Use stub components and assert the mediator issues the expected calls for each event.

**Conclusion**

Strategy, Observer, Command, State, and Mediator each isolate a distinct axis of change in object interaction: which algorithm runs, who is informed, how a request is represented, how behavior follows mode, and how peers coordinate. Selecting the pattern by the *problem symptom* rather than by structural similarity (State and Strategy look alike; Observer and Mediator overlap in purpose) keeps designs simple and maintainable.

**Related Topics**

- Chain of Responsibility, Template Method, Iterator, Visitor, Memento, and Interpreter (remaining GoF behavioral patterns)
- Hierarchical State Machines and Statecharts
- Behavior Trees for robotics task orchestration
- Publish/Subscribe Middleware (ROS 2 topics, MQTT, DDS)
- Event Sourcing and CQRS (extensions of the Command idea)
- Reactive Programming and Observable Streams
- SOLID Principles (Open/Closed, Dependency Inversion) as the foundation for these patterns
- Dependency Injection for supplying strategies and mediators