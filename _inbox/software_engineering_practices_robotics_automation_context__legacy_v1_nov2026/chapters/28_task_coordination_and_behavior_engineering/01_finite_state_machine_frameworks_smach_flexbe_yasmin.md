## Finite State Machine Frameworks (SMACH, FlexBE, YASMIN)


### Overview

A **finite state machine (FSM)** models behavior as a finite set of states, with transitions triggered by events or results. The frameworks covered here use an **outcome-based** variant. Each state runs a unit of work (call an action, wait, check a condition) and terminates with one outcome label from a finite, declared set. A transition table maps `(state, outcome)` to the next state or to a terminal outcome of the enclosing machine.

$$M = (S, O, \delta, s_0, T), \quad \delta : \{(s, o) \mid s \in S,\ o \in O_s\} \to S \cup T$$

- $S$ is the set of states, and $O_s$ is the finite outcome set declared by state $s$.
- $s_0 \in S$ is the initial state, and $T$ is the set of terminal outcomes of the container.
- $\delta$ is the transition map, which must be total over every declared $(s, o)$ pair.

In robotics and automation, FSMs coordinate discrete task phases (approach, grasp, place, recover). Because every outcome must be mapped, the structure is auditable and the machine is deterministic and easy to visualize.

**Key Points**

- A state is a *blocking unit of work* that returns a string outcome. Transitions are declared statically at construction time.
- A **container** (state machine) is itself a state, so machines nest hierarchically. A nested machine exposes its terminal outcomes as its state outcomes.
- **Userdata / blackboard** is a key-value store used to pass data between states without coupling them.
- **Preemption / cancellation** lets an external caller stop the active state cleanly and propagate an early outcome.
- **Concurrency containers** run child states in parallel and combine their outcomes into one.
- Flat FSMs suffer from state explosion. $k$ independent components with $n$ states each produce $n^k$ product states, versus $k \cdot n$ states with hierarchical or concurrent decomposition.

### Framework Landscape

| Aspect | SMACH | FlexBE | YASMIN |
| --- | --- | --- | --- |
| Primary ROS target | ROS 1 (`smach`, `smach_ros`) | ROS 1 and ROS 2 | ROS 2 |
| Languages | Python | Python (states and behaviors) | Python and C++ |
| Authoring | Code only | GUI editor (FlexBE App) generating Python behavior classes | Code only (an XML factory exists in newer releases; version-dependent) |
| Data passing | `userdata` with `remapping` | `userdata` with `remapping` | `Blackboard` with `remappings` |
| Concurrency | `Concurrence` | `ConcurrencyContainer`, `PriorityContainer` | Version-dependent; check the release notes |
| Operator interaction | None built in | Core feature: autonomy levels, runtime state changes, pause/resume | None built in |
| Visualization | `smach_viewer` (via `IntrospectionServer`) | FlexBE App runtime monitor | `yasmin_viewer` (web) |
| Built-in ROS states | `SimpleActionState`, `ServiceState`, `MonitorState` | `flexbe_states` package (wait, log, decision, publisher, subscriber, action, service) | `ActionState`, `ServiceState`, `MonitorState`, `PublisherState` |
| Typical fit | Legacy ROS 1 stacks, scripted task executives | Supervised or semi-autonomous systems, rapid prototyping with operators | New ROS 2 systems needing a lightweight, code-first FSM |

### Architecture Concepts

```mermaid
stateDiagram-v2
    [*] --> CheckBattery
    CheckBattery --> Navigate: ok
    CheckBattery --> Dock: low
    Dock --> CheckBattery: charged
    Navigate --> Grasp: succeeded
    Navigate --> Recover: aborted
    Grasp --> Place: succeeded
    Grasp --> Recover: aborted
    Recover --> Navigate: retry
    Recover --> Failed: exhausted
    Place --> Done: succeeded
    Done --> [*]
    Failed --> [*]
```

The diagram shows a pick-and-place executive in outcome-based form. Every edge label is an outcome string returned by the source state. `Recover` centralizes failure handling, which keeps the transition graph legible.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif" font-size="13">
<title>FlexBE Runtime Architecture (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">FlexBE Runtime Architecture (svg_diagram)</text>
<rect x="20" y="60" width="200" height="160" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="120" y="85" text-anchor="middle" font-weight="bold" fill="currentColor">Operator Control Station</text>
<text x="120" y="115" text-anchor="middle" fill="currentColor">FlexBE App (editor + monitor)</text>
<text x="120" y="140" text-anchor="middle" fill="currentColor">flexbe_mirror (state mirror)</text>
<text x="120" y="165" text-anchor="middle" fill="currentColor">Autonomy level control</text>
<text x="120" y="190" text-anchor="middle" fill="currentColor">Pause / resume / preempt</text>
<rect x="280" y="60" width="200" height="160" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="85" text-anchor="middle" font-weight="bold" fill="currentColor">Onboard Behavior Engine</text>
<text x="380" y="115" text-anchor="middle" fill="currentColor">flexbe_onboard</text>
<text x="380" y="140" text-anchor="middle" fill="currentColor">Behavior (generated Python)</text>
<text x="380" y="165" text-anchor="middle" fill="currentColor">OperatableStateMachine</text>
<text x="380" y="190" text-anchor="middle" fill="currentColor">EventState instances</text>
<rect x="540" y="60" width="200" height="160" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="640" y="85" text-anchor="middle" font-weight="bold" fill="currentColor">Robot ROS Graph</text>
<text x="640" y="115" text-anchor="middle" fill="currentColor">Action servers</text>
<text x="640" y="140" text-anchor="middle" fill="currentColor">Services</text>
<text x="640" y="165" text-anchor="middle" fill="currentColor">Topics (sensors / commands)</text>
<text x="640" y="190" text-anchor="middle" fill="currentColor">Proxy clients</text>
<line x1="220" y1="140" x2="280" y2="140" stroke="currentColor" stroke-width="2" />
<line x1="480" y1="140" x2="540" y2="140" stroke="currentColor" stroke-width="2" />
<text x="250" y="132" text-anchor="middle" font-size="11" fill="currentColor">commands</text>
<text x="250" y="160" text-anchor="middle" font-size="11" fill="currentColor">status</text>
<text x="510" y="132" text-anchor="middle" font-size="11" fill="currentColor">goals</text>
<text x="510" y="160" text-anchor="middle" font-size="11" fill="currentColor">results</text>
<text x="380" y="260" text-anchor="middle" font-size="12" fill="currentColor">The onboard engine executes the behavior; the OCS observes and constrains it through mirrored state.</text>
</svg>

### SMACH

SMACH is the original Python state machine library for ROS. It is a task-level architecture built on three ideas: states with declared outcomes, containers that compose states, and userdata that moves data between them. The core `smach` package is ROS-independent, and `smach_ros` adds the ROS integration. Community ROS 2 ports exist, but their maintenance status is [Unverified], so treat SMACH as primarily a ROS 1 tool.

#### Core Classes

| Class | Role |
| --- | --- |
| `smach.State` | Base class. Implement `execute(self, userdata)` and return an outcome string. |
| `smach.StateMachine` | Container. States are added with `add(label, state, transitions, remapping)`. |
| `smach.Concurrence` | Runs children in parallel and maps their outcomes to one outcome. |
| `smach.Sequence` | Convenience container that chains states linearly. |
| `smach.Iterator` | Repeats a contained state machine over a list of items. |
| `smach.CBState` | Wraps a plain function as a state, using the `@smach.cb_interface` decorator. |
| `smach_ros.SimpleActionState` | Wraps an `actionlib` client call as a state. |
| `smach_ros.ServiceState` | Wraps a service call as a state. |
| `smach_ros.MonitorState` | Blocks until a topic message satisfies a condition. |
| `smach_ros.IntrospectionServer` | Publishes structure and status for `smach_viewer`. |

#### State Lifecycle

1. The container calls `execute(userdata)` when the state becomes active.
2. The state does work and returns one of its declared outcomes.
3. The container looks up the outcome in the transition table and activates the target.
4. If the target is a container outcome, the container terminates with that outcome.
5. Preemption is cooperative. Long-running states poll `self.preempt_requested()` and call `self.service_preempt()` before returning `'preempted'`.

**Example**

```python
#!/usr/bin/env python3
import rospy
import smach
import smach_ros
from move_base_msgs.msg import MoveBaseAction, MoveBaseGoal


class CheckBattery(smach.State):
    """Branches on battery level read from userdata."""

    def __init__(self, threshold=20.0):
        smach.State.__init__(
            self,
            outcomes=['ok', 'low', 'preempted'],
            input_keys=['battery_level'],
        )
        self._threshold = threshold

    def execute(self, userdata):
        if self.preempt_requested():
            self.service_preempt()
            return 'preempted'
        return 'ok' if userdata.battery_level >= self._threshold else 'low'


class Recover(smach.State):
    """Bounded retry counter stored in userdata."""

    def __init__(self, max_retries=3):
        smach.State.__init__(
            self,
            outcomes=['retry', 'exhausted'],
            input_keys=['retries'],
            output_keys=['retries'],
        )
        self._max = max_retries

    def execute(self, userdata):
        userdata.retries += 1
        rospy.logwarn('Recovery attempt %d/%d', userdata.retries, self._max)
        return 'retry' if userdata.retries <= self._max else 'exhausted'


def nav_goal_cb(userdata, default_goal):
    goal = MoveBaseGoal()
    goal.target_pose.header.frame_id = 'map'
    goal.target_pose.header.stamp = rospy.Time.now()
    goal.target_pose.pose.position.x = userdata.target_x
    goal.target_pose.pose.position.y = userdata.target_y
    goal.target_pose.pose.orientation.w = 1.0
    return goal


def build_machine():
    sm = smach.StateMachine(outcomes=['done', 'failed', 'preempted'])
    sm.userdata.battery_level = 87.0
    sm.userdata.retries = 0
    sm.userdata.target_x = 2.0
    sm.userdata.target_y = 1.5

    with sm:
        smach.StateMachine.add(
            'CHECK_BATTERY', CheckBattery(),
            transitions={'ok': 'NAVIGATE', 'low': 'failed',
                         'preempted': 'preempted'})

        smach.StateMachine.add(
            'NAVIGATE',
            smach_ros.SimpleActionState(
                'move_base', MoveBaseAction,
                goal_cb=nav_goal_cb,
                input_keys=['target_x', 'target_y']),
            transitions={'succeeded': 'done',
                         'aborted': 'RECOVER',
                         'preempted': 'preempted'})

        smach.StateMachine.add(
            'RECOVER', Recover(max_retries=3),
            transitions={'retry': 'NAVIGATE', 'exhausted': 'failed'})
    return sm


if __name__ == '__main__':
    rospy.init_node('smach_demo')
    sm = build_machine()
    sis = smach_ros.IntrospectionServer('smach_demo', sm, '/SM_ROOT')
    sis.start()
    outcome = sm.execute()
    rospy.loginfo('Machine terminated with outcome: %s', outcome)
    sis.stop()
```

**Output**

```text
[INFO] Machine terminated with outcome: done
```

Launch the viewer in a separate terminal with `rosrun smach_viewer smach_viewer.py`.

#### Concurrence

```python
sm_con = smach.Concurrence(
    outcomes=['done', 'failed'],
    default_outcome='failed',
    outcome_map={'done': {'SCAN': 'succeeded', 'MOVE': 'succeeded'}},
    child_termination_cb=lambda outcome_map: True,  # preempt siblings when any child ends
)
with sm_con:
    smach.Concurrence.add('SCAN', scan_state)
    smach.Concurrence.add('MOVE', move_state)
```

`outcome_map` lists which combinations of child outcomes produce each concurrence outcome. Combinations that match no entry fall through to `default_outcome`.

**Key Points (SMACH)**

- All outcomes a state can return must be declared. Returning an undeclared outcome raises an error.
- Container-level `userdata` is visible to children only through declared `input_keys` and `output_keys`, remapped as needed with `remapping={'child_key': 'parent_key'}`.
- Transition targets can be a state label or a terminal outcome of the container.
- `execute` blocks the container thread, so long-running states must poll for preemption.
- Dynamic structure (adding states at runtime) is not supported. Variability is expressed with outcomes and userdata.

### FlexBE

FlexBE (the Flexible Behavior Engine) combines a Python state-machine engine with a graphical editor and an operator-supervision layer. It targets systems where a human may need to observe, constrain, or modify execution while the robot runs. It supports both ROS 1 and ROS 2, but package layouts and launch files differ between ROS distributions, so verify against the release you deploy.

#### Components

| Component | Responsibility |
| --- | --- |
| `flexbe_core` | `EventState`, `OperatableStateMachine`, containers, proxies (`ProxyPublisher`, `ProxySubscriberCached`, `ProxyActionClient`, `ProxyServiceCaller`), `Logger`. |
| `flexbe_onboard` | Loads behaviors by name and executes them on the robot. |
| `flexbe_mirror` | Mirrors the executing structure so the UI reflects the live state. |
| `flexbe_states` | Library of reusable states (wait, log, decision, operator decision, publisher, subscriber, action, service, calculation). |
| `flexbe_app` | Desktop UI to design, run, and monitor behaviors. |
| `flexbe_testing` | Offline unit testing of states and behaviors. |
| `flexbe_msgs` | Messages and actions for engine/UI communication. |

#### EventState Lifecycle

`EventState` replaces the blocking `execute` model with an **event-driven, periodically polled** model. The engine calls `execute` at a fixed rate while the state is active, so a state returns an outcome when its condition is met and returns `None` to remain active.

| Callback | Invoked when |
| --- | --- |
| `on_start` | The behavior starts, once per behavior run. Use it to create resources. |
| `on_enter(userdata)` | The state becomes active. Use it to send goals and reset timers. |
| `execute(userdata)` | Periodically while active. Return an outcome string, or `None` to stay. |
| `on_exit(userdata)` | The state is left, for any reason. Use it for cleanup, such as canceling goals. |
| `on_pause` / `on_resume` | The operator pauses or resumes the behavior. |
| `on_stop` | The behavior ends. |

**Example**

```python
import time

from flexbe_core import EventState, Logger
from flexbe_core.proxy import ProxyPublisher
from std_msgs.msg import String


class AnnounceAndWait(EventState):
    """
    Publishes a message on entry and waits for a fixed duration.

    -- topic      string   Topic to publish on.
    -- wait_time  float    Seconds to wait after publishing.

    ># message    string   Text to publish.

    #> sent_at    float    Wall-clock send time (monotonic seconds).

    <= done                Wait elapsed.
    <= failed              Publish failed.
    """

    def __init__(self, topic, wait_time=2.0):
        super().__init__(
            outcomes=['done', 'failed'],
            input_keys=['message'],
            output_keys=['sent_at'],
        )
        self._topic = topic
        self._wait_time = wait_time
        self._pub = ProxyPublisher({topic: String})
        self._t0 = None

    def on_enter(self, userdata):
        self._t0 = time.monotonic()
        userdata.sent_at = self._t0
        try:
            self._pub.publish(self._topic, String(data=userdata.message))
        except Exception as exc:
            Logger.logerr(f'Publish failed: {exc}')
            self._failed = True
            return
        self._failed = False

    def execute(self, userdata):
        if self._failed:
            return 'failed'
        if time.monotonic() - self._t0 >= self._wait_time:
            return 'done'
        return None  # remain in this state

    def on_exit(self, userdata):
        Logger.loginfo('AnnounceAndWait finished')
```

The docstring format (`--` parameters, `>#` input keys, `#>` output keys, `<=` outcomes) is parsed by FlexBE App to populate the state's UI entry. This sample uses `time.monotonic()` for portability, but states that must follow simulated time should use the ROS clock available through the node that your FlexBE version provides to states.

#### Behavior Structure

A behavior is a Python class generated by FlexBE App from the graphical design. It is stored alongside a manifest (XML) that records name, description, parameters, and other metadata. A generated behavior resembles:

```python
from flexbe_core import Behavior, Autonomy, OperatableStateMachine, ConcurrencyContainer
from flexbe_states.wait_state import WaitState
from flexbe_states.log_state import LogState


class PickPlaceSM(Behavior):
    """Pick and place executive."""

    def __init__(self, node):
        super().__init__()
        self.name = 'Pick Place'
        self.add_parameter('wait_time', 1.0)

    def create(self):
        _state_machine = OperatableStateMachine(outcomes=['finished', 'failed'])

        # x:30 y:40  (editor layout comment, regenerated by the app)
        with _state_machine:
            OperatableStateMachine.add(
                'Settle',
                WaitState(wait_time=self.wait_time),
                transitions={'done': 'Report'},
                autonomy={'done': Autonomy.Low},
            )
            OperatableStateMachine.add(
                'Report',
                LogState(text='Cycle complete', severity=Logger.REPORT_INFO),
                transitions={'done': 'finished'},
                autonomy={'done': Autonomy.Off},
            )
        return _state_machine
```

Import paths, constructor arguments, and enum locations differ slightly between ROS 1 and ROS 2 releases. Treat the generated code from your installed FlexBE App as the source of truth, and edit only the sections the generator marks as manual (`[MANUAL_*]` regions).

#### Autonomy Levels

Each transition is annotated with an autonomy level. The operator sets a runtime autonomy level, and a transition fires automatically only if its level does not exceed the level the operator allowed. Otherwise the engine waits for explicit operator approval.

| Level | Value | Meaning |
| --- | --- | --- |
| Off | 0 | Transition always requires operator confirmation. |
| Low | 1 | Requires confirmation unless the operator selected Low or above. |
| High | 2 | Requires confirmation unless the operator selected High or above. |
| Full | 3 | Always automatic. |

This lets one behavior serve both supervised commissioning (everything gated) and unattended operation (everything automatic), without editing its structure.

#### Runtime Workflow

1. Build the workspace so the behavior package and `flexbe_app` are available.
2. Start the onboard engine (`flexbe_onboard`) on the robot.
3. Start FlexBE App on the operator machine. The commonly documented ROS 2 entry point is a combined launch such as `ros2 launch flexbe_app flexbe_full.launch.py`. Launch file names are version-dependent.
4. Load a behavior in the UI, set the autonomy level, and start execution.
5. Monitor active states, use pause/resume, or preempt. FlexBE also supports modifying certain parameters and states during execution.
6. Headless runs are possible by requesting a behavior by name through the `flexbe_widget` tooling, for example the `be_launcher` node.

#### Testing

`flexbe_testing` runs states against recorded or scripted inputs without a full robot. A test definition is a YAML file naming the state class, its parameters, input userdata, and the expected outcome and output userdata. Test file schema details are version-dependent, so consult the package documentation before authoring tests.

**Key Points (FlexBE)**

- The state API is *polled and non-blocking*. Use `None` as "still running", and never block inside `execute`.
- All communication from states should go through the proxy classes so the engine can share and manage handles.
- Cleanup belongs in `on_exit`, which runs on normal exit and on preemption.
- Generated behavior files are tool-managed. Keep hand-written logic in custom states rather than in manual regions of the behavior.
- Autonomy levels are a runtime safety mechanism, not an authentication or access-control mechanism.

### YASMIN

YASMIN (Yet Another State MachINe) is a ROS 2 library for robot behaviors with equivalent Python and C++ APIs. It follows the SMACH-style model (outcome-labeled states, transition maps, nesting) with a `Blackboard` for data sharing, ready-made ROS 2 client states, cooperative cancellation, and a web viewer.

#### Packages

| Package | Contents |
| --- | --- |
| `yasmin` | Core: `State`, `StateMachine`, `Blackboard`, outcomes. |
| `yasmin_ros` | ROS 2 integration: `ActionState`, `ServiceState`, `MonitorState`, `PublisherState`, ROS logging bridge, basic outcomes (`SUCCEED`, `ABORT`, `CANCEL`, `TIMEOUT`). |
| `yasmin_viewer` | Web viewer (`yasmin_viewer_node`) and `YasminViewerPub` publisher for monitoring. |
| `yasmin_factory` | Optional state/machine construction helpers in newer releases (version-dependent). |
| `yasmin_demos` | Example machines in Python and C++. |

#### Installation

```bash
# Binary install (replace with your ROS distribution via the environment variable)
sudo apt install ros-$ROS_DISTRO-yasmin ros-$ROS_DISTRO-yasmin-*

# Source install (the repository also requires the simple_node dependency in older releases)
cd ~/ros2_ws/src
git clone https://github.com/uleroboticsgroup/yasmin.git
cd ~/ros2_ws
rosdep install --from-paths src --ignore-src -r -y
colcon build
source install/setup.bash
```

Package availability per ROS distribution varies, so check the repository's build matrix for your distribution.

#### Python Example

```python
import time

import rclpy
import yasmin
from yasmin import State, Blackboard, StateMachine
from yasmin_ros.ros_logs import set_ros_loggers
from yasmin_viewer import YasminViewerPub


class FooState(State):
    def __init__(self):
        super().__init__(["outcome1", "outcome2"])
        self.counter = 0

    def execute(self, blackboard: Blackboard) -> str:
        yasmin.YASMIN_LOG_INFO("Executing state FOO")
        time.sleep(1)
        if self.counter < 3:
            self.counter += 1
            blackboard["foo_str"] = f"Counter: {self.counter}"
            return "outcome1"
        return "outcome2"


class BarState(State):
    def __init__(self):
        super().__init__(["outcome3"])

    def execute(self, blackboard: Blackboard) -> str:
        yasmin.YASMIN_LOG_INFO("Executing state BAR")
        time.sleep(1)
        yasmin.YASMIN_LOG_INFO(blackboard["foo_str"])
        return "outcome3"


def main():
    rclpy.init()
    set_ros_loggers()

    sm = StateMachine(outcomes=["outcome4"])
    sm.add_state("FOO", FooState(),
                 transitions={"outcome1": "BAR", "outcome2": "outcome4"})
    sm.add_state("BAR", BarState(),
                 transitions={"outcome3": "FOO"})

    YasminViewerPub(sm, "yasmin_demo")  # argument order is version-dependent

    try:
        outcome = sm()
        yasmin.YASMIN_LOG_INFO(outcome)
    except KeyboardInterrupt:
        if sm.is_running():
            sm.cancel_state()

    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Output**

```text
[INFO] Executing state FOO
[INFO] Executing state BAR
[INFO] Counter: 1
...
[INFO] outcome4
```

Logger names, the `YasminViewerPub` constructor argument order, and the `Blackboard` type location have changed between releases. Use the demo files shipped with your installed version as the authoritative reference.

#### C++ Example

```cpp
#include <iostream>
#include <memory>
#include <string>

#include "yasmin/state.hpp"
#include "yasmin/state_machine.hpp"
// Blackboard header/type: location depends on the release (see note below).

class FooState : public yasmin::State {
public:
  int counter;

  FooState() : yasmin::State({"outcome1", "outcome2"}), counter(0) {}

  std::string
  execute(std::shared_ptr<yasmin::blackboard::Blackboard> blackboard) override {
    std::cout << "Executing state FOO\n";
    if (counter < 3) {
      ++counter;
      blackboard->set<std::string>("foo_str", "Counter: " + std::to_string(counter));
      return "outcome1";
    }
    return "outcome2";
  }
};

class BarState : public yasmin::State {
public:
  BarState() : yasmin::State({"outcome3"}) {}

  std::string
  execute(std::shared_ptr<yasmin::blackboard::Blackboard> blackboard) override {
    std::cout << "Executing state BAR\n";
    std::cout << blackboard->get<std::string>("foo_str") << "\n";
    return "outcome3";
  }
};

int main() {
  auto sm = std::make_shared<yasmin::StateMachine>(
      yasmin::StateMachine({"outcome4"}));

  sm->add_state("FOO", std::make_shared<FooState>(),
                {{"outcome1", "BAR"}, {"outcome2", "outcome4"}});
  sm->add_state("BAR", std::make_shared<BarState>(),
                {{"outcome3", "FOO"}});

  auto blackboard = std::make_shared<yasmin::blackboard::Blackboard>();
  std::string outcome = (*sm)(blackboard);
  std::cout << outcome << "\n";
  return 0;
}
```

The `execute` signature and blackboard accessor style (`set` / `get` versus other forms) changed across releases. Newer releases moved the blackboard type to the top-level `yasmin` namespace, so match the signature in the demos of your installed version.

#### ROS 2 Client States

`yasmin_ros` provides ready-made states that wrap ROS 2 interfaces and return standard outcomes (`SUCCEED`, `ABORT`, `CANCEL`, `TIMEOUT`).

```python
from yasmin_ros import ActionState
from yasmin_ros.basic_outcomes import SUCCEED, ABORT, CANCEL
from nav2_msgs.action import NavigateToPose


class NavigateState(ActionState):
    def __init__(self):
        super().__init__(
            NavigateToPose,            # action type
            "/navigate_to_pose",       # action name
            self.create_goal_handler,  # builds the goal from the blackboard
            None,                      # optional custom outcomes
            self.response_handler,     # maps the result to an outcome
        )

    def create_goal_handler(self, blackboard):
        goal = NavigateToPose.Goal()
        goal.pose.header.frame_id = "map"
        goal.pose.pose.position.x = blackboard["target_x"]
        goal.pose.pose.position.y = blackboard["target_y"]
        goal.pose.pose.orientation.w = 1.0
        return goal

    def response_handler(self, blackboard, response):
        return SUCCEED
```

The constructor argument order and handler signatures are version-dependent. Check the `yasmin_demos` examples for your release.

#### Monitoring

```bash
ros2 run yasmin_viewer yasmin_viewer_node
# then open the viewer in a browser (the project documentation lists the default port)
```

`YasminViewerPub` publishes the machine's structure and active state, and the viewer subscribes to render the live graph.

#### Licensing Note

Early YASMIN releases were published under GPL. Teams embedding it in proprietary systems should verify the current license terms in the repository before adopting it. [Unverified: the license may have changed in later releases.]

**Key Points (YASMIN)**

- Both language APIs share the same model: construct states with their outcome lists, add them with transition maps, call the machine like a function, and read the terminal outcome.
- Cancellation is cooperative. `cancel_state()` requests that the active state stop, and the machine then terminates.
- Nested machines are added as ordinary states, and the blackboard is shared by default and can be remapped.
- Always pass remapping explicitly when reusing the same state class in two places with different key names.

### Design Patterns

#### Outcome Design

- Keep each state's outcome set small, typically two to four outcomes.
- Use outcomes that describe *what happened* (`succeeded`, `timeout`, `no_object`), not *what to do next*. This keeps states reusable across machines.
- Route every failure outcome somewhere deliberate: a recovery state, a retry counter, or a terminal outcome.

#### Recovery with Bounded Retries

Count retries in userdata or the blackboard and exit to a terminal `failed` outcome when exhausted. Unbounded retry loops are a common source of hung deployments.

#### Hierarchical Decomposition

- Group related states into a nested machine with a few terminal outcomes (for example `Pick` with `done` / `failed`).
- Expose only the outcomes the parent cares about.
- This avoids the $n^k$ blowup of a flat product machine and keeps each diagram readable.

#### Data Hygiene

- Namespace keys by purpose (`grasp.pose`, `nav.target`) to prevent collisions.
- Declare input and output keys explicitly where the framework supports it, so unintended data dependencies surface early.
- Do not keep large messages on the shared store when a reference or ID suffices.

#### Timeouts and Safety

- Give every state that waits on an external system a timeout outcome.
- Make cleanup (canceling goals, stopping motion) happen in the exit path (`on_exit` in FlexBE, the cancel handling in YASMIN states, and preemption handling in SMACH states).
- Pair the FSM with a lower-level safety layer. A task-level FSM should not be the only mechanism preventing unsafe motion.

#### Testing

- Unit-test states in isolation with a fake data store and stubbed ROS interfaces.
- Test the transition table for totality: every declared outcome has a target, and every terminal outcome is reachable.
- Run the full machine in simulation, and record the sequence of visited states as a regression artifact.

### Selection Guide

| Situation | Suggested choice |
| --- | --- |
| Existing ROS 1 codebase with scripted task logic | SMACH |
| Human supervision, gated transitions, or runtime intervention required | FlexBE |
| Team prefers a visual editor that generates code | FlexBE |
| New ROS 2 system, code-first, C++ and Python mix | YASMIN |
| Reactive, priority-driven behavior with frequent re-evaluation | Consider a behavior tree library instead of an FSM |

### Limitations of FSM Frameworks

- **State explosion:** Complex reactive behavior needs many transitions. Hierarchy and concurrency reduce this but do not eliminate it.
- **Reactivity:** Outcome-driven machines respond at state boundaries. Behaviors that must react to events mid-state need polling inside states, a concurrent monitor, or a different formalism.
- **Static structure:** Transition tables are fixed at construction time, which limits runtime adaptation.
- **Reuse:** State reuse depends on disciplined outcome and data-key design. Poorly designed states couple tightly to a specific machine.
- **Alternatives:** *Behavior trees* are tree-structured control architectures that re-tick from the root, giving explicit reactivity and modularity. They complement or replace FSMs when priority-based reactive control dominates. Libraries such as BehaviorTree.CPP and `py_trees` implement them, and SMACC2 offers a ROS 2 state-chart approach.

**Conclusion**

SMACH, FlexBE, and YASMIN share an outcome-based, hierarchical FSM model but target different needs. SMACH is the established ROS 1 scripting library. FlexBE adds a graphical editor and operator-supervised autonomy for ROS 1 and ROS 2. YASMIN offers a lightweight, code-first ROS 2 library with Python and C++ parity. Whichever you choose, the same design discipline applies: small outcome sets, bounded recovery, explicit data keys, timeouts on every wait, and cleanup in the exit path.

**Related Topics**

- Behavior trees for reactive task control (BehaviorTree.CPP, `py_trees`)
- SMACC2 and state-chart based ROS 2 architectures
- Hierarchical state machines and orthogonal regions
- ROS 2 action servers, goal handling, and cancellation semantics
- Blackboard and shared-memory patterns in robot software
- Runtime monitoring, logging, and replay of behavior execution
- Safety supervision layers and watchdogs alongside task-level FSMs
- Behavior and state unit testing in simulation (Gazebo and mock interfaces)