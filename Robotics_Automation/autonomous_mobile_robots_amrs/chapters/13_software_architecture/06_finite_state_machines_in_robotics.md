## Finite State Machines in Robotics


### Overview

A **Finite State Machine (FSM)** is a computational model with a finite set of **states**, a set of **events** (inputs), and **transitions** that move the system from one state to another in response to events. At any instant the machine is in exactly one state (for a flat FSM), and the state determines which behavior is active.

For Autonomous Mobile Robots (AMRs), FSMs are used wherever discrete operating modes must be managed deterministically: power-up and self-test, idle, navigating, docking, charging, fault handling, and emergency stop. Their strengths are predictability, ease of visualization, exhaustive analyzability, and suitability for safety arguments. Their weakness is growth in transition complexity as behaviors multiply. Implementation details vary by framework, language, and library version.

### Formal Definition

A deterministic finite state machine can be described by the tuple:

$$M = (S, \Sigma, \delta, s_0, F)$$

where:

- $S$ is a finite set of states.
- $\Sigma$ is a finite input alphabet (events).
- $\delta : S \times \Sigma \to S$ is the transition function.
- $s_0 \in S$ is the initial state.
- $F \subseteq S$ is an optional set of terminal (accepting) states.

**Moore vs. Mealy machines** differ in where outputs are produced:

| Type | Output depends on | Robotics interpretation |
| --- | --- | --- |
| **Moore** | Current state only | Each state runs a fixed behavior (for example, state `Charging` always commands the charger relay closed) |
| **Mealy** | Current state and input event | Outputs occur on transitions (for example, on event `BumperHit` while `Navigating`, publish a stop command) |

In practice, robotic FSMs mix both: **entry actions**, **exit actions**, **do activities** (Moore-like), and **transition actions** (Mealy-like).

The number of possible transitions in a fully connected machine with $N$ states and $E$ events is bounded by $N \cdot E$ table entries. When every state must react to every other state directly, transitions grow as $O(N^2)$, which is the main scalability limit of flat FSMs.

### Core Concepts

- **State**: a mode of operation with associated behavior and invariants.
- **Event**: a discrete occurrence (message received, timer expiry, sensor threshold crossing, goal result).
- **Transition**: a change of state triggered by an event, optionally guarded by a condition and accompanied by an action.
- **Guard**: a boolean condition that must be true for a transition to fire (for example, `battery > 20%`).
- **Entry / Exit action**: code that runs when a state is entered or left, ideal for acquiring and releasing resources.
- **Do activity**: behavior executed continuously while in the state.
- **Initial and final states**: the start point and any terminal points.
- **Outcome**: in robotics frameworks such as SMACH and YASMIN, a state returns a named outcome string and the machine maps outcomes to next states.

### Reference AMR Mode FSM

```mermaid
stateDiagram-v2
    [*] --> Initializing
    Initializing --> Idle: self_test_ok
    Initializing --> Fault: self_test_failed
    Idle --> Navigating: goal_received
    Navigating --> Idle: goal_reached
    Navigating --> Recovering: path_blocked
    Recovering --> Navigating: recovery_succeeded
    Recovering --> Fault: recovery_exhausted
    Idle --> Docking: battery_low
    Navigating --> Docking: battery_critical
    Docking --> Charging: dock_contact
    Docking --> Fault: dock_failed
    Charging --> Idle: battery_full
    Idle --> EStop: estop_pressed
    Navigating --> EStop: estop_pressed
    Docking --> EStop: estop_pressed
    Charging --> EStop: estop_pressed
    Recovering --> EStop: estop_pressed
    EStop --> Idle: estop_released_and_reset
    Fault --> Idle: operator_reset
```

Note how `estop_pressed` requires a transition from nearly every state. This is the classic source of transition explosion in flat FSMs, and the motivation for hierarchical state machines described later.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" font-family="sans-serif" font-size="13">
<text x="20" y="28" font-size="15" font-weight="bold">Minimal Docking FSM (svg_diagram)</text>
<circle cx="40" cy="120" r="8" fill="#333" />
<line x1="48" y1="120" x2="100" y2="120" stroke="#333" marker-end="url(#fsm_arrow)" />
<rect x="100" y="95" width="110" height="50" rx="25" fill="#e8f0fe" stroke="#333" />
<text x="155" y="125" text-anchor="middle">Idle</text>
<line x1="210" y1="110" x2="290" y2="110" stroke="#333" marker-end="url(#fsm_arrow)" />
<text x="250" y="102" text-anchor="middle" font-size="11">battery_low</text>
<rect x="290" y="95" width="110" height="50" rx="25" fill="#fff4d6" stroke="#333" />
<text x="345" y="125" text-anchor="middle">Docking</text>
<line x1="400" y1="110" x2="480" y2="110" stroke="#333" marker-end="url(#fsm_arrow)" />
<text x="440" y="102" text-anchor="middle" font-size="11">dock_contact</text>
<rect x="480" y="95" width="110" height="50" rx="25" fill="#e6f4ea" stroke="#333" />
<text x="535" y="125" text-anchor="middle">Charging</text>
<path d="M535,145 C535,210 155,210 155,145" fill="none" stroke="#333" marker-end="url(#fsm_arrow)" />
<text x="345" y="215" text-anchor="middle" font-size="11">battery_full</text>
<path d="M345,145 C345,175 250,175 200,145" fill="none" stroke="#333" stroke-dasharray="4 3" marker-end="url(#fsm_arrow)" />
<text x="275" y="185" text-anchor="middle" font-size="11">dock_failed</text>
<text x="20" y="250" font-size="12" fill="#555">Rounded boxes = states, labeled arrows = event-triggered transitions, dashed = failure path.</text>
</svg>

### Representation Methods

| Representation | Description | Strength | Weakness |
| --- | --- | --- | --- |
| **State diagram** | Graphical nodes and arcs | Intuitive, good for review | Hard to maintain at scale |
| **Transition table** | Matrix of (state, event) to next state | Easy to check completeness | Verbose |
| **Switch/enum code** | `switch(state)` in a loop | Simple, no dependencies | Becomes tangled |
| **State pattern (OOP)** | Each state is a class with handlers | Encapsulated behavior | More boilerplate |
| **Table-driven code** | Data structure drives dispatch | Easily verified and tested | Less readable actions |
| **Framework/DSL** | SMACH, YASMIN, SMACC2, Boost.SML, Boost.MSM | Tooling and introspection | Dependency, learning curve |

Transition table for the docking fragment:

| Current state | Event | Guard | Next state | Action |
| --- | --- | --- | --- | --- |
| Idle | battery_low | none | Docking | start dock action |
| Docking | dock_contact | none | Charging | close charger relay |
| Docking | dock_failed | none | Fault | publish alarm |
| Charging | battery_full | none | Idle | open charger relay |
| Any | estop_pressed | none | EStop | zero velocity |

### Design Principles

**Key Points**

1. **Make states mutually exclusive and collectively exhaustive.** Every reachable situation must map to exactly one state.
2. **Define every (state, event) pair.** Unhandled events should be an explicit, logged decision (ignore, or transition to a fault state), never silent.
3. **Use entry and exit actions for resource management.** Acquire in entry and release in exit, so every path out of a state releases what it took.
4. **Keep states cohesive.** A state should represent one mode with one purpose. Split a state when it has sub-behaviors with independent transitions.
5. **Guards must be pure.** Guard conditions must not have side effects, and should be evaluated deterministically.
6. **Time is an event.** Model timeouts as explicit events (`dock_timeout`) rather than hidden polling inside handlers.
7. **Design a safe default.** Unknown or corrupted state should force a transition to a safe state (stopped, brakes engaged).
8. **Separate the FSM from actuation.** The FSM decides modes and emits commands, while a lower-level controller performs closed-loop control.
9. **Handle event priority.** If several events arrive together, define a deterministic ordering, with safety events always first.

### Hierarchical State Machines

A **Hierarchical State Machine (HSM)**, formalized in Harel statecharts and adopted by UML state machines, nests states inside **superstates**. A substate inherits the transitions of its superstate, so a single transition on the superstate applies to all its children.

Applied to the AMR mode FSM, an `Operational` superstate containing `Idle`, `Navigating`, `Recovering`, `Docking`, and `Charging` needs only one `estop_pressed` transition to `EStop`, instead of five.

```mermaid
stateDiagram-v2
    [*] --> Initializing
    Initializing --> Operational: self_test_ok
    Initializing --> Fault: self_test_failed
    state Operational {
        [*] --> Idle
        Idle --> Navigating: goal_received
        Navigating --> Idle: goal_reached
        Navigating --> Recovering: path_blocked
        Recovering --> Navigating: recovery_succeeded
        Idle --> Docking: battery_low
        Docking --> Charging: dock_contact
        Charging --> Idle: battery_full
    }
    Operational --> EStop: estop_pressed
    Operational --> Fault: unrecoverable_error
    EStop --> Operational: estop_released_and_reset
    Fault --> Operational: operator_reset
```

**Key HSM features:**

- **Transition inheritance**: substates reuse superstate transitions, eliminating duplication.
- **Entry/exit ordering**: when leaving a nested state, exit actions run innermost first. When entering, entry actions run outermost first.
- **History pseudostates**: shallow or deep history lets a superstate resume the last active substate after an interruption (for example, resume `Navigating` after an emergency stop is reset, if that is safe to do).
- **Orthogonal regions (concurrency)**: parallel regions run simultaneously, such as one region for motion mode and another for battery management. Support varies by framework.

### Event Handling Semantics

Several semantic choices must be made explicitly. Different libraries make different defaults.

| Concern | Options | Guidance |
| --- | --- | --- |
| **Run-to-completion** | Finish processing one event before starting the next | Recommended, avoids re-entrancy bugs |
| **Event queue** | FIFO, priority queue | Use a priority queue so safety events preempt |
| **Internal vs. external transitions** | Whether entry/exit actions run on a self-transition | Decide deliberately, since a self-transition may restart a behavior |
| **Deferred events** | Hold an event until a state can handle it | Useful for goal requests received during charging |
| **Conflicting guards** | Multiple enabled transitions | Order guards or make them mutually exclusive |
| **Event source** | Polling vs. interrupt/callback driven | Callbacks converted into queued events avoid races |

### Implementation Examples

#### Enum-Based State Machine in C++

**Example**

```cpp
#include <chrono>
#include <cstdint>
#include <iostream>

enum class State : uint8_t { Initializing, Idle, Navigating, Docking, Charging, EStop, Fault };
enum class Event : uint8_t {
  SelfTestOk, SelfTestFailed, GoalReceived, GoalReached, BatteryLow,
  DockContact, DockFailed, BatteryFull, EStopPressed, EStopReleased, OperatorReset
};

class AmrModeFsm {
public:
  State state() const { return state_; }

  void handle(Event e) {
    // Safety event has highest priority in every state.
    if (e == Event::EStopPressed && state_ != State::EStop) {
      transition(State::EStop);
      return;
    }
    switch (state_) {
      case State::Initializing:
        if (e == Event::SelfTestOk) transition(State::Idle);
        else if (e == Event::SelfTestFailed) transition(State::Fault);
        break;
      case State::Idle:
        if (e == Event::GoalReceived) transition(State::Navigating);
        else if (e == Event::BatteryLow) transition(State::Docking);
        break;
      case State::Navigating:
        if (e == Event::GoalReached) transition(State::Idle);
        else if (e == Event::BatteryLow) transition(State::Docking);
        break;
      case State::Docking:
        if (e == Event::DockContact) transition(State::Charging);
        else if (e == Event::DockFailed) transition(State::Fault);
        break;
      case State::Charging:
        if (e == Event::BatteryFull) transition(State::Idle);
        break;
      case State::EStop:
        if (e == Event::EStopReleased) transition(State::Idle);
        break;
      case State::Fault:
        if (e == Event::OperatorReset) transition(State::Idle);
        break;
    }
    // Unhandled (state, event) pairs fall through here and should be logged in real code.
  }

private:
  void transition(State next) {
    on_exit(state_);
    State prev = state_;
    state_ = next;
    on_entry(state_);
    std::cout << "transition " << static_cast<int>(prev)
              << " -> " << static_cast<int>(next) << "\n";
  }

  void on_exit(State s) {
    if (s == State::Charging) { /* open charger relay */ }
  }

  void on_entry(State s) {
    switch (s) {
      case State::EStop:
      case State::Fault:
        /* publish zero velocity, engage brake */
        break;
      case State::Charging:
        /* close charger relay */
        break;
      default:
        break;
    }
  }

  State state_{State::Initializing};
};
```

Note that this flat version duplicates `BatteryLow` handling and hard-codes the priority check for the emergency stop. Those are the points at which a hierarchical or table-driven design pays off.

#### Table-Driven FSM in C++

**Example**

```cpp
#include <functional>
#include <map>
#include <utility>

struct Transition {
  State next;
  std::function<bool()> guard;     // may be empty (always true)
  std::function<void()> action;    // may be empty
};

class TableFsm {
public:
  void add(State from, Event ev, Transition t) {
    table_[{from, ev}] = std::move(t);
  }

  bool handle(Event ev) {
    auto it = table_.find({state_, ev});
    if (it == table_.end()) return false;                    // unhandled
    const auto & t = it->second;
    if (t.guard && !t.guard()) return false;                 // guard blocked
    if (t.action) t.action();
    state_ = t.next;
    return true;
  }

  State state() const { return state_; }

private:
  struct KeyHash {
    size_t operator()(const std::pair<State, Event> & k) const {
      return (static_cast<size_t>(k.first) << 8) | static_cast<size_t>(k.second);
    }
  };
  std::map<std::pair<State, Event>, Transition> table_;
  State state_{State::Initializing};
};
```

The `KeyHash` struct is unused with `std::map` (which needs `operator<`, provided by `std::pair` for enum types). It is included as a starting point if you switch to `std::unordered_map`. A table makes completeness checkable: iterate over all (state, event) pairs and flag missing entries.

#### Python State Machine with a ROS 2 Node

**Example**

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String, Float32
from geometry_msgs.msg import Twist


class ModeFsmNode(Node):
    def __init__(self):
        super().__init__('mode_fsm')
        self.state = 'IDLE'
        self.battery = 1.0

        self.create_subscription(String, 'events', self.on_event, 10)
        self.create_subscription(Float32, 'battery', self.on_battery, 10)
        self.mode_pub = self.create_publisher(String, 'mode', 10)
        self.cmd_pub = self.create_publisher(Twist, 'cmd_vel', 10)

        # (state, event) -> next_state
        self.table = {
            ('IDLE', 'goal'): 'NAVIGATING',
            ('NAVIGATING', 'arrived'): 'IDLE',
            ('NAVIGATING', 'blocked'): 'RECOVERING',
            ('RECOVERING', 'recovered'): 'NAVIGATING',
            ('RECOVERING', 'gave_up'): 'FAULT',
            ('IDLE', 'battery_low'): 'DOCKING',
            ('DOCKING', 'docked'): 'CHARGING',
            ('CHARGING', 'full'): 'IDLE',
            ('FAULT', 'reset'): 'IDLE',
            ('ESTOP', 'estop_released'): 'IDLE',
        }
        self.create_timer(0.1, self.publish_mode)

    def on_battery(self, msg):
        self.battery = msg.data
        if self.battery < 0.2:
            self.dispatch('battery_low')

    def on_event(self, msg):
        self.dispatch(msg.data)

    def dispatch(self, event):
        if event == 'estop' and self.state != 'ESTOP':
            self.enter('ESTOP')
            return
        nxt = self.table.get((self.state, event))
        if nxt is None:
            self.get_logger().debug(f'unhandled {event} in {self.state}')
            return
        self.enter(nxt)

    def enter(self, new_state):
        self.get_logger().info(f'{self.state} -> {new_state}')
        self.state = new_state
        if new_state in ('ESTOP', 'FAULT'):
            self.cmd_pub.publish(Twist())   # zero velocity

    def publish_mode(self):
        self.mode_pub.publish(String(data=self.state))


def main():
    rclpy.init()
    rclpy.spin(ModeFsmNode())
    rclpy.shutdown()


if __name__ == '__main__':
    main()
```

Publishing zero velocity once on entry to `ESTOP` is not sufficient for a real robot, since downstream nodes may republish commands. A production design would also inhibit motion at a lower layer.

#### SMACH-Style Outcome-Based States (Python)

The SMACH and YASMIN family defines each state as a class returning a string outcome, with the container mapping outcomes to transitions. The following is a schematic in the style of these libraries, and exact class names and signatures vary by library and version.

**Example**

```python
import smach

class Navigate(smach.State):
    def __init__(self):
        smach.State.__init__(self,
                             outcomes=['arrived', 'blocked', 'preempted'])

    def execute(self, userdata):
        # send goal, wait for result, map result to an outcome string
        return 'arrived'


class Recover(smach.State):
    def __init__(self):
        smach.State.__init__(self, outcomes=['recovered', 'gave_up'])

    def execute(self, userdata):
        return 'recovered'


sm = smach.StateMachine(outcomes=['done', 'failed'])
with sm:
    smach.StateMachine.add('NAVIGATE', Navigate(),
                           transitions={'arrived': 'done',
                                        'blocked': 'RECOVER',
                                        'preempted': 'failed'})
    smach.StateMachine.add('RECOVER', Recover(),
                           transitions={'recovered': 'NAVIGATE',
                                        'gave_up': 'failed'})
outcome = sm.execute()
```

### Framework Landscape

| Framework | Language | Notes |
| --- | --- | --- |
| **SMACH** | Python (ROS 1 origin) | Hierarchical containers, concurrence, introspection viewer; ROS 2 support is limited or unofficial |
| **YASMIN** | Python, C++ (ROS 2) | SMACH-inspired, with a viewer; verify current maintenance status |
| **SMACC2** | C++ (ROS 2) | Event-driven, built on Boost.Statechart, orthogonal regions and state reactors |
| **Boost.SML / Boost.MSM / Boost.Statechart** | C++ | Compile-time, high-performance general-purpose libraries |
| **QP / Quantum Leaps** | C/C++ | Active-object framework with UML statecharts, common in embedded systems |
| **transitions** | Python | Lightweight general-purpose library with hierarchical and async extensions |
| **ROS 2 lifecycle nodes** | C++, Python | Built-in fixed FSM (Unconfigured, Inactive, Active, Finalized) for node startup and shutdown |

Framework maintenance status and ROS 2 distribution support change over time, so verify against the project repositories before adopting one [Unverified for your target distribution].

### FSMs in the AMR Software Stack

| Layer | FSM role | Example |
| --- | --- | --- |
| **Firmware / drive** | Motor driver and safety states | Disabled, Ready, Enabled, Fault (for instance, the CiA 402 drive state machine used with CANopen drives) |
| **Safety controller** | Safe-torque-off and protective-stop logic | Run, Protective Stop, Restart Interlock |
| **Robot mode manager** | Overall operating mode | Idle, Navigating, Docking, Charging, Fault |
| **Process supervisor** | Startup ordering and health | ROS 2 lifecycle transitions |
| **Communication** | Protocol handshakes | Fleet manager connection: Disconnected, Connecting, Registered, Degraded |
| **Task/mission layer** | Multi-step job execution | Pick, Transport, Drop, Return |

### FSMs Versus Behavior Trees

| Criterion | FSM / HSM | Behavior Tree |
| --- | --- | --- |
| Control flow | Explicit transitions triggered by events | Implicit, tick-driven priority evaluation |
| Reactivity | Event-driven, natural for asynchronous events | Poll-based, reactivity via reactive nodes |
| Scalability | Transitions grow quickly without hierarchy | Subtrees compose easily |
| Formal verification | Mature model-checking tools and theory | Less mature |
| Memory of mode | Natural, the state is the memory | Requires blackboard or memory nodes |
| Best for | Modes, protocols, safety logic, lifecycle | Task orchestration, prioritized fallbacks |

The two are commonly combined: an FSM or HSM governs high-level modes and safety, while a behavior tree runs the task logic inside the `Operational` mode.

### Verification and Testing

1. **Completeness check.** Enumerate every (state, event) pair and confirm each is handled or explicitly ignored.
2. **Reachability analysis.** Every state must be reachable from the initial state, and every non-terminal state should have an exit. Unreachable states and dead-end states indicate design bugs.
3. **Determinism check.** For each (state, event) pair, at most one guarded transition may be enabled at a time.
4. **Unit tests.** Drive the machine with event sequences and assert state and emitted commands. Table-driven tests scale well:

```cpp
#include <gtest/gtest.h>

TEST(AmrModeFsm, EStopOverridesEveryState) {
  for (State s : {State::Idle, State::Navigating, State::Docking, State::Charging}) {
    AmrModeFsm fsm;
    fsm.handle(Event::SelfTestOk);              // Initializing -> Idle
    if (s == State::Navigating) fsm.handle(Event::GoalReceived);
    if (s == State::Docking)    fsm.handle(Event::BatteryLow);
    if (s == State::Charging) { fsm.handle(Event::BatteryLow); fsm.handle(Event::DockContact); }
    fsm.handle(Event::EStopPressed);
    EXPECT_EQ(fsm.state(), State::EStop);
  }
}
```

5. **Property-based and fuzz testing.** Feed random event sequences and check invariants (for example, "velocity command is zero whenever state is EStop or Fault").
6. **Model checking.** Export the machine to a formal tool (for example, UPPAAL, NuSMV, or SPIN) to prove properties such as "the charger relay is never closed while moving" [applicability depends on how much of the logic can be modeled faithfully].
7. **Simulation and fault injection.** Inject sensor dropouts, lost messages, and timeouts, and confirm the machine reaches a safe state.
8. **Runtime monitoring.** Log every transition with a timestamp, event, and prior state for post-mortem reconstruction.

### Common Pitfalls

1. **State explosion.** Encoding independent concerns (motion mode and battery status) in one flat machine multiplies states. Use hierarchy or orthogonal regions.
2. **Transition explosion.** Repeating the same emergency transition from every state. Move it to a superstate.
3. **Missing default handling.** Unhandled events silently ignored, hiding integration bugs.
4. **Blocking in state handlers.** Long operations inside entry actions or event handlers delay event processing. Use asynchronous actions and completion events.
5. **Race conditions between callbacks.** Multiple threads modifying the state variable. Funnel all events through a single queue processed by one thread.
6. **Non-idempotent entry actions.** Self-transitions or repeated events that restart hardware behaviors unexpectedly.
7. **Missing timeouts.** A state waiting for an event that never arrives, leaving the robot stuck. Add timeout events to every waiting state.
8. **Inconsistent state after fault.** Failing to release resources (relays, action goals, brakes) on exit. Enforce exit actions.
9. **Putting hard safety only in software mode logic.** Protective stops for people-safety must live in an independently verified safety layer, with the FSM treated as a supervisory component.
10. **Undocumented event semantics.** Ambiguity about queueing, priority, and run-to-completion behavior leads to library-dependent surprises.

**Key Points**

- An FSM is a finite set of states, events, and transitions, with exactly one active state, and it is a natural fit for AMR operating modes, protocols, and lifecycle management.
- Moore outputs attach to states and Mealy outputs attach to transitions. Practical designs use entry, exit, do, and transition actions together.
- Flat FSMs suffer $O(N^2)$ transition growth. Hierarchical state machines with superstates, history, and orthogonal regions control this.
- Define every (state, event) pair, use run-to-completion processing with a priority event queue, and give safety events top priority.
- Transition tables and data-driven designs make completeness and determinism checkable.
- FSMs and behavior trees are complementary: FSMs for modes and safety, behavior trees for task orchestration.
- Hard safety functions belong in an independently verified lower layer.

**Conclusion**

Finite state machines give AMR software a deterministic, analyzable structure for managing discrete modes such as initialization, navigation, docking, charging, and fault handling. Their value depends on disciplined design: explicit event semantics, complete transition coverage, hierarchical organization to avoid duplication, timeouts on every waiting state, and correct resource release on exit. Combined with behavior trees for task logic and a separate safety layer for protective functions, they form a robust supervisory architecture. Verify timing, priority handling, and fault responses on target hardware and in simulation, since behavior depends on the chosen framework, middleware, and platform.

**Related Topics**

- Hierarchical state machines and UML statecharts (Harel semantics)
- Boost.SML, Boost.MSM, and Boost.Statechart usage
- SMACC2 and YASMIN in ROS 2
- ROS 2 lifecycle node state machine
- CiA 402 drive state machine for CANopen motor controllers
- Behavior trees and hybrid FSM plus BT architectures
- Formal verification with UPPAAL, NuSMV, and SPIN
- Safety-rated control logic and functional safety (ISO 3691-4, ISO 13849, IEC 61508)
- Petri nets and timed automata for concurrent robot tasks
- Event-driven architectures and active-object frameworks (QP)