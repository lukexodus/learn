## Namespaces, Remapping, and Naming


### Overview

ROS 2 uses a hierarchical naming system to identify nodes, topics, services, actions, and parameters in a shared graph. **Namespaces** group related names under a common prefix, **remapping** rewrites names at startup without changing source code, and **naming rules** define how names are validated and resolved. Together they let the same node binary be reused across multiple robots, subsystems, and test setups.

| Concept | Description |
| --- | --- |
| Name | A string identifying a node, topic, service, or action |
| Namespace | A prefix applied to a node's name and to its relative resource names |
| Fully qualified name (FQN) | Absolute name beginning with `/` (for example, `/robot1/camera/image_raw`) |
| Relative name | Name without a leading `/`, resolved against the node's namespace |
| Private name | Name beginning with `~`, resolved against the node's FQN |
| Remapping rule | A `from:=to` rewrite applied at node startup |

### Name Kinds and Resolution

#### The Three Name Forms

| Form | Example | Resolution (node `/robot1/driver`, namespace `/robot1`) |
| --- | --- | --- |
| Absolute | `/scan` | `/scan` (namespace ignored) |
| Relative | `scan` | `/robot1/scan` (namespace prepended) |
| Private | `~/debug` | `/robot1/driver/debug` (node FQN prepended) |

```mermaid
flowchart TD
    A["Name in source code<br/>e.g. 'scan', '/scan', '~/debug'"] --> B{"Starts with '/'?"}
    B -- Yes --> C["Absolute: use as-is"]
    B -- No --> D{"Starts with '~'?"}
    D -- Yes --> E["Private: expand '~' to node FQN"]
    D -- No --> F["Relative: prepend node namespace"]
    C --> G["Apply remapping rules"]
    E --> G
    F --> G
    G --> H["Final fully qualified name<br/>used by the middleware"]
```

The order matters: the name is **expanded first**, and remapping rules are then matched against the expanded form (and, for relative rules, the original form as well; see Remapping below). [Unverified] Precise matching order for edge cases (a rule written in relative form versus expanded form) may vary by distribution; test with `ros2 node info`.

#### Node FQN

A node's fully qualified name is `<namespace>/<node_name>`. A node named `driver` in namespace `/robot1` has FQN `/robot1/driver`. A node in the root namespace `/` has FQN `/driver`.

### Naming Rules

#### Valid Characters

| Rule | Detail |
| --- | --- |
| Allowed characters | Alphanumerics (`a-z`, `A-Z`, `0-9`), underscores (`_`), and forward slashes (`/`) as separators |
| Tokens | Names are split into tokens by `/`; each token must be non-empty |
| First character of a token | Must not be a digit |
| No trailing slash | `/robot1/` is invalid as a resource name |
| No consecutive slashes | `/robot1//scan` is invalid |
| Hyphens and dots | Not allowed in topic, service, or node names |
| Substitutions | `{name}` substitution syntax appears in topic and service names only when expanded by the client library (`{node}`, `{ns}`, `{namespace}`); support varies |
| Length | Bounded by middleware limits; very long names are discouraged |

Node names exclude `/` entirely; the namespace is separate. Namespaces are given as absolute paths (`/robot1/arm`); a relative namespace passed at node creation is made absolute by prepending `/`.

#### Validating Names

```python
from rclpy.validate_topic_name import validate_topic_name
from rclpy.validate_node_name import validate_node_name
from rclpy.validate_namespace import validate_namespace

print(validate_topic_name('/robot1/scan'))   # returns True if valid
try:
    validate_topic_name('robot-1/scan')
except Exception as e:
    print(e)                                  # InvalidTopicNameException
```

```cpp
#include "rclcpp/rclcpp.hpp"
#include "rcl/validate_topic_name.h"

int validation_result;
size_t invalid_index;
rcl_validate_topic_name("/robot1/scan", &validation_result, &invalid_index);
// validation_result == RCL_TOPIC_NAME_VALID when valid
```

### Namespaces

#### Setting a Node's Namespace

**Constructor (C++):**

```cpp
auto node = std::make_shared<rclcpp::Node>("driver", "robot1");     // namespace "/robot1"
auto node2 = std::make_shared<rclcpp::Node>("driver", "/robot1/arm");
```

**Constructor (Python):**

```python
node = rclpy.create_node('driver', namespace='robot1')
```

**Command line:**

```bash
ros2 run my_pkg driver --ros-args -r __ns:=/robot1 -r __node:=front_driver
```

**Launch (Python):**

```python
Node(package='my_pkg', executable='driver', name='driver', namespace='robot1')
```

A command-line or launch-level namespace override takes precedence over the namespace passed in code.

#### Effect on Resources

Given a node in `/robot1`:

```python
node.create_publisher(LaserScan, 'scan', 10)        # /robot1/scan
node.create_publisher(LaserScan, '/scan', 10)       # /scan (absolute, ignores namespace)
node.create_publisher(Diagnostic, '~/status', 10)   # /robot1/<node_name>/status
node.create_service(Trigger, 'reset', cb)           # /robot1/reset
```

Parameters and parameter services belong to the node and therefore follow the node FQN (for example, `/robot1/driver/set_parameters`).

#### Nested Namespaces

Namespaces can be nested arbitrarily deep, typically mirroring physical or logical structure:



```
/fleet/robot1/arm/left/controller
/fleet/robot1/base/lidar_driver
/fleet/robot2/arm/left/controller
```

#### Namespaces in Launch Files

```python
from launch.actions import GroupAction
from launch_ros.actions import Node, PushRosNamespace

GroupAction([
    PushRosNamespace('robot1'),
    GroupAction([
        PushRosNamespace('arm'),
        Node(package='my_pkg', executable='controller', name='controller'),  # /robot1/arm/controller
    ]),
    Node(package='my_pkg', executable='lidar_driver', name='lidar'),         # /robot1/lidar
])
```

`PushRosNamespace` accumulates: nested groups append to the parent namespace. A node's own `namespace` argument combines with the pushed namespace (the pushed namespace is prepended to the node's relative namespace; an absolute node namespace is treated as absolute relative to the group in current launch_ros behavior). [Unverified] Combination rules for absolute namespaces inside pushed groups have varied across releases; check the `launch_ros` documentation for your distribution.

```xml
<launch>
  <group>
    <push-ros-namespace namespace="robot1"/>
    <node pkg="my_pkg" exec="driver" name="driver"/>
  </group>
</launch>
```

### Remapping

#### Purpose

Remapping changes the final name a node uses for a resource without modifying its code. Common uses include:

- Connecting a generic node to specific topics (`image` to `/camera_front/image_raw`).
- Instantiating the same node multiple times with distinct names.
- Adapting third-party nodes to an existing topic layout.

#### Command-Line Syntax

```bash
ros2 run my_pkg driver --ros-args \
  -r scan:=/robot1/lidar/scan \
  -r __node:=front_driver \
  -r __ns:=/robot1
```

| Rule | Effect |
| --- | --- |
| `-r from:=to` | Remap a topic, service, or action name |
| `-r __node:=name` | Rename the node |
| `-r __ns:=/ns` | Set the namespace |
| `-r /absolute/from:=/absolute/to` | Remap an absolute name |
| `-r node_name:from:=to` | Apply the rule only to a specific node |

**Node-specific rules** are useful when one command line starts multiple nodes (for example, through a wrapper):

```bash
-r driver:scan:=/lidar/scan
-r /robot1/driver:scan:=/lidar/scan
```

#### Remapping in Launch Files

```python
Node(
    package='my_pkg', executable='driver', name='driver',
    namespace='robot1',
    remappings=[
        ('scan', '/robot1/lidar/scan'),
        ('cmd_vel', 'cmd_vel_nav'),
        ('~/debug', '/debug/driver'),
    ],
)
```

Scoped remaps for groups:

```python
from launch_ros.actions import SetRemap

GroupAction([
    SetRemap(src='cmd_vel', dst='cmd_vel_nav'),
    Node(package='nav_pkg', executable='follower', name='follower'),
    Node(package='nav_pkg', executable='smoother', name='smoother'),
])
```

```xml
<node pkg="my_pkg" exec="driver" name="driver">
  <remap from="scan" to="/robot1/lidar/scan"/>
</node>
```

#### Remapping Semantics

**Key Points**

- Remap rules match against the **expanded** name and, in most implementations, also the name as written in code. Write rules using the form that appears in the source, or use fully qualified names for clarity.
- The right-hand side of a rule may be relative (resolved against the node's namespace) or absolute.
- Remapping applies to the node's own resources; it does not retroactively rename resources of other nodes.
- Service and action names are remappable with the same syntax as topics. Actions expand into several underlying names (`<action>/_action/send_goal`, `.../cancel_goal`, `.../get_result`, `.../feedback`, `.../status`); remapping the base action name covers all of them.
- Parameter service names follow the node name, so use `__node:=` (not a topic remap) to change them.

```mermaid
sequenceDiagram
    participant S as Source code
    participant R as Name resolution
    participant M as Remap rules
    participant W as Middleware
    S->>R: create_publisher("scan")
    R->>R: expand: prepend namespace "/robot1" -> "/robot1/scan"
    R->>M: apply rules
    M-->>R: matched "scan:=/lidar/scan"
    R->>W: register topic "/lidar/scan"
```

#### Remapping Multiple Instances

```python
def generate_launch_description():
    nodes = []
    for i in (1, 2):
        nodes.append(Node(
            package='camera_pkg', executable='camera_driver',
            name='camera', namespace=f'robot{i}',
            remappings=[('image_raw', f'/shared/cam{i}/image_raw')],
        ))
    return LaunchDescription(nodes)
```

Both instances run the same binary; namespaces keep their private state (for example, parameters and diagnostics) separate, while remapping attaches each instance's image output to a specific shared topic.

### Global Names vs Namespaced Design

| Approach | Pros | Cons |
| --- | --- | --- |
| Relative names in code, namespace at launch | Reusable across robots, testable, flexible | Requires discipline to keep cross-robot topics absolute |
| Absolute names in code | Predictable, simple | Hard to run multiple instances; requires remaps for reuse |
| Private names (`~/`) for node-specific outputs | Avoids collisions, good for debug topics | Harder for other nodes to discover without knowing the node name |

**Design guidance:**

- Write **relative** names in reusable nodes (`scan`, `cmd_vel`, `map`).
- Use **absolute** names only for truly global resources (for example, `/tf`, `/tf_static`, `/parameter_events`, `/clock`, `/diagnostics`).
- Use **private** names for debugging, introspection, and node-internal services.

### Special and Global Topics in Namespaces

Some well-known topics are absolute and shared across namespaces by design:

| Topic | Note |
| --- | --- |
| `/tf`, `/tf_static` | Global transform tree; multi-robot setups usually keep a single tree with distinct frame IDs, or remap `tf` per robot |
| `/parameter_events` | Global event topic |
| `/clock` | Simulation time |
| `/rosout` | Logging output |

**Multi-robot `tf` handling** is a frequent source of confusion. Two common strategies:

1. Keep global `/tf` and give each robot unique frame names (`robot1/base_link`, `robot2/base_link`).
2. Remap `tf` and `tf_static` into the robot namespace (`/robot1/tf`) and run a separate transform aggregator if a combined tree is needed.

```python
GroupAction([
    PushRosNamespace('robot1'),
    SetRemap(src='/tf', dst='tf'),
    SetRemap(src='/tf_static', dst='tf_static'),
    Node(package='robot_state_publisher', executable='robot_state_publisher'),
])
```

[Unverified] The exact form of `/tf` remapping (absolute-source rule versus relative) that works for a given node depends on how that node declares its `tf2_ros` listeners and broadcasters; some use constructor-level QoS and namespace options. Validate with `ros2 topic list` and `ros2 topic info -v`.

### Parameters and Namespaces

Parameter files key on the node's **fully qualified name**:

```yaml
/robot1/driver:
  ros__parameters:
    port: /dev/ttyUSB0

/robot2/driver:
  ros__parameters:
    port: /dev/ttyUSB1

/**:
  ros__parameters:
    use_sim_time: false
```

| Key Form | Matches |
| --- | --- |
| `driver` | Node named `driver` (any namespace, in practice resolved against launch settings) |
| `/robot1/driver` | Exactly this FQN |
| `/robot1/*` | Any node directly in `/robot1` |
| `/**` | Any node in any namespace |

When a node is renamed through `__node:=` or `name=` in launch, the YAML key must match the **new** name.

### Naming Conventions and Style

| Item | Convention | Example |
| --- | --- | --- |
| Node names | `lower_snake_case`, describes function | `lidar_driver`, `ekf_filter` |
| Topic names | `lower_snake_case`, nouns for data, verbs avoided | `scan`, `joint_states`, `cmd_vel` |
| Service names | Imperative verb phrases | `set_mode`, `reset_odometry` |
| Action names | Gerund or task-oriented | `navigate_to_pose`, `follow_joint_trajectory` |
| Namespaces | `lower_snake_case`, hierarchical, stable | `/fleet/robot1/arm` |
| Frame IDs | `lower_snake_case`, optionally prefixed per robot | `robot1/base_link` |
| Parameters | `lower_snake_case`, dotted for grouping | `controller.kp` |

Additional guidance:

- Keep names short and stable, since they are part of the system's public interface.
- Avoid embedding type information or units in topic names when the message type already conveys it.
- Reserve a consistent top-level namespace scheme (robot ID, subsystem) and document it.

### Introspection and Debugging

```bash
ros2 node list
ros2 node info /robot1/driver
ros2 topic list -t
ros2 topic info /robot1/scan -v
ros2 service list
ros2 action list
ros2 param list /robot1/driver
ros2 doctor --report
rqt_graph
```

`ros2 node info` shows each publisher, subscriber, service, and action endpoint as the **final resolved name**, which makes it the primary check for remapping results.

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Subscriber receives nothing | Publisher and subscriber resolved to different names (namespace or remap mismatch) | Compare `ros2 node info` output for both |
| Topic appears under an unexpected prefix | Relative name resolved against a pushed or set namespace | Use an absolute name or remap to the desired path |
| Two nodes with the same FQN warning | Duplicate node names in the same namespace | Give unique `name` or `namespace`; duplicates can make graph introspection and parameters ambiguous |
| Remap rule has no effect | Rule written in a form that does not match the name, or typo in the source name | Try the fully qualified form; verify the name the node actually uses |
| `InvalidTopicNameException` | Illegal character, leading digit, or trailing slash | Validate with `validate_topic_name` |
| Parameters not applied after rename | YAML keyed on old node name | Key on the new FQN or use wildcards |
| `tf` frames clash between robots | Shared global `/tf` with identical frame IDs | Prefix frame IDs or namespace-remap `tf` |
| Action client cannot find server | Action name resolved differently on each side | Compare `ros2 action list` and remap the base action name |
| Private topic not found by other nodes | `~/` includes the node name | Publish under a relative or absolute name for shared data |

### Testing Names and Remaps

```python
import rclpy
from rclpy.node import Node


def test_namespaced_topic_resolution():
    rclpy.init()
    node = Node('driver', namespace='robot1')
    pub = node.create_publisher(__import__('std_msgs.msg', fromlist=['String']).String, 'status', 10)
    assert pub.topic_name == '/robot1/status'

    priv = node.create_publisher(__import__('std_msgs.msg', fromlist=['String']).String, '~/debug', 10)
    assert priv.topic_name == '/robot1/driver/debug'

    abs_pub = node.create_publisher(__import__('std_msgs.msg', fromlist=['String']).String, '/global', 10)
    assert abs_pub.topic_name == '/global'

    assert node.get_fully_qualified_name() == '/robot1/driver'
    node.destroy_node()
    rclpy.shutdown()


def test_remap_from_args():
    rclpy.init(args=['--ros-args', '-r', 'status:=/custom/status'])
    node = Node('driver', namespace='robot1')
    from std_msgs.msg import String
    pub = node.create_publisher(String, 'status', 10)
    assert pub.topic_name == '/custom/status'
    node.destroy_node()
    rclpy.shutdown()
```

Also verify launch-level naming by starting the launch file in a `launch_testing` test and asserting that expected FQNs appear in `ros2 node list` output.

### Best Practices

**Key Points**

- Write reusable nodes with relative names, and choose namespaces and remaps at launch time.
- Use absolute names only for intentionally global resources.
- Keep one documented namespace scheme per project (for example, `/<robot_id>/<subsystem>/<node>`).
- Give every node an explicit `name` and (when needed) `namespace` in launch files.
- Prefer `PushRosNamespace` and `SetRemap` within `GroupAction` for multi-robot or multi-subsystem launches.
- Plan the `tf` strategy for multi-robot systems early (unique frame IDs or per-robot `tf` topics).
- Key YAML parameter files on FQNs or wildcards that stay valid when names change.
- Validate resolved names with `ros2 node info` after any change to namespaces or remaps.
- Avoid hyphens, dots, and leading digits in names; validate with the provided functions.
- Remap interface boundaries (topics crossing subsystems) rather than editing internal node code.

### Conclusion

The ROS 2 naming system combines three mechanisms: a hierarchical namespace that groups resources, a three-form name resolution (absolute, relative, private) that determines the final name, and remapping rules that rewrite names at startup. Writing nodes with relative names, then assigning namespaces and remaps in launch files, is what makes one node binary reusable across robots, simulations, and test rigs. Verifying the resolved names with introspection tools catches nearly all wiring errors.

### Related Topics

- Launch files: `PushRosNamespace`, `SetRemap`, and `GroupAction`
- Parameters and YAML files keyed by node FQN
- `tf2` strategies for multi-robot systems
- Multi-robot system design and fleet-level namespacing
- Domain IDs and discovery partitioning (`ROS_DOMAIN_ID`) as an alternative to namespaces
- Action name expansion and client/server remapping
- Component composition and per-component namespaces
- Topic statistics and graph introspection tooling
- Security policies (SROS 2) scoped by node FQN
- Name substitutions and client-library-specific naming features