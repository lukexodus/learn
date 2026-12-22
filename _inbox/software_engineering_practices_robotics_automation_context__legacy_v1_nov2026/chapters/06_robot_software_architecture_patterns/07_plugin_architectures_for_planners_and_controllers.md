## Plugin Architectures for Planners and Controllers


### Overview

A **plugin architecture** structures a system as a stable **host** (the core application) plus interchangeable **plugins** (independently developed implementations of a defined interface) that are discovered, loaded, and configured at runtime, typically by name. In robotics, plugins are the standard mechanism for making **planners** (global path planners, motion planners, task planners) and **controllers** (local trajectory followers, joint controllers, velocity controllers) swappable without modifying or recompiling the host framework.

The pattern is the concrete realization of several broader ideas: the *Strategy* design pattern (interchangeable algorithms behind one interface), *dependency inversion* (the host depends on an abstraction it owns, not on concrete algorithms), and *ports and adapters* (the plugin interface is a port; each implementation is an adapter or algorithm provider).

Plugin architectures are pervasive in robotics middleware. Examples include ROS `pluginlib` (used in ROS 1 and ROS 2), Nav2's planner, controller, smoother, and behavior-tree-node plugins, MoveIt's planning pipeline and planner plugins, and `ros2_control`'s controller and hardware-component plugins.

**Key Points**

- A plugin system has four essential parts: an **interface** (contract), **implementations**, a **discovery and loading mechanism**, and a **configuration mechanism** that selects and parameterizes plugins.
- The host owns the interface and the lifecycle; plugins implement the algorithm.
- Planner and controller plugins differ mainly in **timing profile**: planners are typically event-driven with variable latency, while controllers run periodically with tight deadlines.
- Good plugin interfaces are small, explicit about ownership and threading, and stable across versions.
- Plugin loading introduces failure modes (missing libraries, ABI mismatch, misconfiguration) that the host must handle gracefully.

### Why Plugins for Planners and Controllers

| Driver | Consequence Without Plugins | Benefit of Plugins |
| --- | --- | --- |
| Algorithm diversity | Framework hard-codes one planner | Choose per robot, task, or environment |
| Research and experimentation | Each experiment forks the framework | Drop in a new algorithm without touching the core |
| Robot variety | Kinematics-specific logic in core | Controller suited to differential, Ackermann, holonomic, or legged bases |
| Third-party contribution | Contributors must modify core repository | Independent packages extend the system |
| Runtime adaptation | One algorithm for all conditions | Switch planners or controllers by context |
| Testing | Algorithms tested only through the full stack | Test each plugin against the interface in isolation |
| Licensing and dependencies | Heavy dependencies pulled into core | Optional, separately packaged plugins |

### Architecture of a Plugin System

```mermaid
flowchart TD
    subgraph HOST[Host Framework]
        SRV[Server / Manager node]
        LDR[Plugin Loader]
        REG[Plugin Registry / Manifest Index]
        CFG[Configuration: parameters]
    end
    IFACE[[Plugin Interface: abstract base class]]
    subgraph PLUGINS[Plugin Packages]
        P1[Planner A]
        P2[Planner B]
        C1[Controller X]
        C2[Controller Y]
    end
    CFG -->|plugin name + parameters| LDR
    LDR -->|lookup| REG
    REG -->|library + class| LDR
    LDR -->|instantiate| P1
    LDR -->|instantiate| C1
    SRV -->|calls via interface| IFACE
    P1 -. implements .-> IFACE
    P2 -. implements .-> IFACE
    C1 -. implements .-> IFACE
    C2 -. implements .-> IFACE
```

| Component | Responsibility |
| --- | --- |
| **Interface (base class)** | Defines lifecycle and algorithm methods the host calls |
| **Implementation (plugin)** | Provides the algorithm behind the interface |
| **Registry / manifest** | Declares which classes implement which interface and where they are found |
| **Loader** | Resolves a name to a class, loads the library, and constructs an instance |
| **Host / manager** | Owns the plugin instance, drives its lifecycle, and calls it through the interface |
| **Configuration** | Selects which plugin(s) to load and supplies parameters |

### Core Concepts and Terminology

**Plugin Interface (Contract)**

An abstract class or protocol specifying methods, data types, threading expectations, and error semantics that every implementation must honor.

**Registry (Manifest)**

Metadata that maps a human-readable plugin name to a concrete class and library, allowing discovery without hard-coded includes. In ROS, this is an XML description file exported by a package.

**Dynamic Loading**

Loading a shared library (`.so`, `.dll`, `.dylib`, or a Python module) at runtime and instantiating a class from it by name.

**Late Binding**

Deferring the choice of implementation until launch or run time, typically through configuration.

**Lifecycle**

The ordered states a plugin passes through, commonly `configure`, `activate`, `deactivate`, and `cleanup`.

**ABI (Application Binary Interface)**

The binary-level contract (layout, calling convention, name mangling) that must match between host and plugin for compiled languages; mismatches cause crashes or load failures.

**Plugin Namespace / Instance Name**

An identifier that scopes parameters and resources so multiple instances of the same plugin class can coexist.

### Planner Plugins

#### Role

A **planner** computes a plan: a path, trajectory, motion sequence, or task sequence that achieves a goal given a world model and constraints. Planners are commonly invoked on demand (when a goal arrives or replanning is needed) and may take variable time.

#### Typical Planner Interface

| Method | Purpose |
| --- | --- |
| `configure(...)` | Receive parameters, shared resources (for example, a costmap or transform buffer), and a name |
| `activate()` / `deactivate()` | Start and stop any background activity |
| `cleanup()` | Release resources |
| `create_plan(start, goal, ...)` | Compute and return a plan or an error |

#### Planner Categories

| Category | Examples | Typical Output |
| --- | --- | --- |
| **Grid / graph search** | A*, Dijkstra, Hybrid A*, lattice planners | 2D or state-space path |
| **Sampling-based** | RRT, RRT*, PRM | Path or joint-space trajectory |
| **Optimization-based** | CHOMP, TrajOpt, STOMP | Smooth, constraint-aware trajectory |
| **Coverage** | Boustrophedon, spiral | Coverage path |
| **Task planners** | PDDL, HTN | Ordered action sequence |
| **Learned planners** | Policy or model-based | Path or action sequence |

#### Example: Planner Interface and Plugins (Python)

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
from typing import List, Tuple, Optional

Point = Tuple[float, float]

@dataclass(frozen=True)
class Plan:
    waypoints: List[Point]
    cost: float

class PlanningError(Exception):
    """Raised when no valid plan can be produced."""

class Planner(ABC):
    """Contract for global planner plugins."""

    @abstractmethod
    def configure(self, name: str, params: dict, world) -> None: ...

    @abstractmethod
    def activate(self) -> None: ...

    @abstractmethod
    def deactivate(self) -> None: ...

    @abstractmethod
    def cleanup(self) -> None: ...

    @abstractmethod
    def create_plan(self, start: Point, goal: Point) -> Plan: ...
```

```python
import heapq
import math

class GridAStar(Planner):
    def configure(self, name, params, world):
        self.name = name
        self.world = world                       # object exposing is_free(x, y)
        self.resolution = float(params.get("resolution_m", 0.5))
        self.allow_diagonal = bool(params.get("allow_diagonal", True))

    def activate(self): pass
    def deactivate(self): pass
    def cleanup(self): pass

    def _neighbors(self, node):
        steps = [(1, 0), (-1, 0), (0, 1), (0, -1)]
        if self.allow_diagonal:
            steps += [(1, 1), (1, -1), (-1, 1), (-1, -1)]
        for dx, dy in steps:
            nx, ny = node[0] + dx, node[1] + dy
            if self.world.is_free(nx * self.resolution, ny * self.resolution):
                yield (nx, ny), math.hypot(dx, dy)

    def create_plan(self, start, goal):
        s = (round(start[0] / self.resolution), round(start[1] / self.resolution))
        g = (round(goal[0] / self.resolution), round(goal[1] / self.resolution))
        frontier = [(0.0, s)]
        best = {s: 0.0}
        parent = {}
        while frontier:
            _, cur = heapq.heappop(frontier)
            if cur == g:
                path = [cur]
                while cur in parent:
                    cur = parent[cur]
                    path.append(cur)
                path.reverse()
                pts = [(x * self.resolution, y * self.resolution) for x, y in path]
                return Plan(pts, best[g] * self.resolution)
            for nxt, step in self._neighbors(cur):
                cost = best[cur] + step
                if cost < best.get(nxt, float("inf")):
                    best[nxt] = cost
                    parent[nxt] = cur
                    h = math.hypot(g[0] - nxt[0], g[1] - nxt[1])
                    heapq.heappush(frontier, (cost + h, nxt))
                    
        raise PlanningError("no path found")


class StraightLinePlanner(Planner):
    """Trivial planner useful for tests and open environments."""
    def configure(self, name, params, world): self.name = name
    def activate(self): pass
    def deactivate(self): pass
    def cleanup(self): pass
    def create_plan(self, start, goal):
        return Plan([start, goal], math.hypot(goal[0]-start[0], goal[1]-start[1]))
```

The A* implementation is intentionally compact; it has no iteration limit or timeout, which a production planner should add.

### Controller Plugins

#### Role

A **controller** converts a plan (or reference) plus current state into actuation commands, typically at a fixed rate. Local trajectory followers in mobile robots (for example, pure pursuit, DWA, MPPI, regulated pure pursuit) and joint-level controllers in manipulators are common examples.

#### Typical Controller Interface

| Method | Purpose |
| --- | --- |
| `configure(...)` | Receive parameters and shared resources |
| `activate()` / `deactivate()` / `cleanup()` | Lifecycle management |
| `set_plan(plan)` | Receive the reference path or trajectory |
| `compute_command(state, dt)` | Produce one command per cycle |
| `is_goal_reached(state)` | Report completion |
| `set_speed_limit(limit)` | Accept dynamic constraints |

#### Controller Categories

| Category | Examples | Notes |
| --- | --- | --- |
| **Path tracking** | Pure pursuit, Stanley, regulated pure pursuit | Geometric, low compute |
| **Sampling / predictive** | DWA, TEB, MPPI, MPC | Higher compute, handle constraints |
| **Joint control** | PID, computed torque, impedance | Run inside a real-time loop |
| **Force / compliance** | Admittance, impedance controllers | Contact-rich tasks |
| **Learned policies** | RL or imitation policies | Should be wrapped by limit and safety layers |

#### Example: Controller Interface and Plugins (Python)

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
import math

@dataclass(frozen=True)
class State:
    x: float
    y: float
    yaw: float

@dataclass(frozen=True)
class VelocityCommand:
    linear_mps: float
    angular_rad_s: float

class Controller(ABC):
    @abstractmethod
    def configure(self, name: str, params: dict) -> None: ...
    @abstractmethod
    def activate(self) -> None: ...
    @abstractmethod
    def deactivate(self) -> None: ...
    @abstractmethod
    def cleanup(self) -> None: ...
    @abstractmethod
    def set_plan(self, plan) -> None: ...
    @abstractmethod
    def compute_command(self, state: State, dt_s: float) -> VelocityCommand: ...
    @abstractmethod
    def is_goal_reached(self, state: State) -> bool: ...
    def set_speed_limit(self, limit_mps: float) -> None:
        self._speed_limit = limit_mps
```

```python
class PurePursuit(Controller):
    def configure(self, name, params):
        self.name = name
        self.lookahead = float(params.get("lookahead_m", 0.6))
        self.cruise = float(params.get("cruise_speed_mps", 0.4))
        self.goal_tol = float(params.get("goal_tolerance_m", 0.15))
        self._speed_limit = float("inf")
        self._path = []

    def activate(self): pass
    def deactivate(self): pass
    def cleanup(self): self._path = []

    def set_plan(self, plan):
        self._path = list(plan.waypoints)

    def _target(self, s: State):
        for p in self._path:
            if math.hypot(p[0] - s.x, p[1] - s.y) >= self.lookahead:
                return p
        return self._path[-1] if self._path else (s.x, s.y)

    def compute_command(self, s, dt_s):
        tx, ty = self._target(s)
        dx, dy = tx - s.x, ty - s.y
        local_y = -math.sin(s.yaw) * dx + math.cos(s.yaw) * dy
        dist2 = max(dx * dx + dy * dy, 1e-9)
        curvature = 2.0 * local_y / dist2
        v = min(self.cruise, self._speed_limit)
        return VelocityCommand(v, v * curvature)

    def is_goal_reached(self, s):
        if not self._path:
            return True
        gx, gy = self._path[-1]
        return math.hypot(gx - s.x, gy - s.y) <= self.goal_tol
```

The controller is a pure computation unit: it does not publish messages, read files, or manage threads. The host supplies state and time step, which keeps it testable and deterministic.

### Discovery and Loading Mechanisms

| Mechanism | Ecosystem | How It Works |
| --- | --- | --- |
| **`pluginlib` with XML manifest** | ROS 1 / ROS 2 (C++) | Package exports a plugin description file; loader maps `pkg::Class` names to shared libraries via the package index |
| **Python entry points** | Python packaging | Packages declare entry points in metadata; host enumerates them by group name |
| **Import by dotted path** | Python | Config names a module and class; host imports and instantiates |
| **Shared library + factory symbol** | C / C++ generally | `dlopen` a library and call an exported factory function |
| **Component registration macros** | ROS 2 composition | Macro registers a class so it can be loaded into a container |
| **Service or process plugins** | Any | Plugin runs as a separate process reached through IPC |

#### Example: Registry and Loader (Python)

```python
import importlib

class PluginRegistry:
    """Maps plugin names to import paths and validates against an interface."""

    def __init__(self, interface):
        self._interface = interface
        self._entries = {}

    def register(self, name: str, dotted_path: str) -> None:
        self._entries[name] = dotted_path

    def create(self, name: str):
        if name not in self._entries:
            raise KeyError(
                f"Unknown plugin '{name}'. Available: {sorted(self._entries)}"
            )
        module_name, _, class_name = self._entries[name].rpartition(".")
        try:
            module = importlib.import_module(module_name)
            cls = getattr(module, class_name)
        except (ImportError, AttributeError) as exc:
            raise RuntimeError(f"Failed to load plugin '{name}': {exc}") from exc
        if not (isinstance(cls, type) and issubclass(cls, self._interface)):
            raise TypeError(
                f"Plugin '{name}' does not implement {self._interface.__name__}"
            )
        return cls()
```

#### Example: Registration via Python Entry Points (`pyproject.toml`)

```toml
[project.entry-points."robot.planners"]
grid_astar = "my_planners.grid:GridAStar"
straight_line = "my_planners.simple:StraightLinePlanner"

[project.entry-points."robot.controllers"]
pure_pursuit = "my_controllers.pursuit:PurePursuit"
```

```python
from importlib.metadata import entry_points

def discover(group: str) -> dict:
    return {ep.name: ep for ep in entry_points(group=group)}

planners = discover("robot.planners")
planner_cls = planners["grid_astar"].load()
```

The `entry_points(group=...)` call shown targets current Python versions; older versions used a different return type.

### ROS 2 and Nav2 Realization

Nav2 illustrates a mature plugin architecture for both planners and controllers.

```mermaid
flowchart LR
    BT[BT Navigator] -->|ComputePathToPose| PS[Planner Server]
    BT -->|FollowPath| CS[Controller Server]
    BT -->|Smooth| SS[Smoother Server]
    PS --> PP1[Planner plugin: e.g. grid-based]
    PS --> PP2[Planner plugin: e.g. lattice-based]
    CS --> CP1[Controller plugin: e.g. path tracker]
    CS --> CP2[Controller plugin: e.g. predictive]
    CS --> PC[Progress checker plugin]
    CS --> GC[Goal checker plugin]
    PS --> CM[Costmap]
    CS --> LCM[Local costmap]
```

| Nav2 Concept | Plugin Role |
| --- | --- |
| **Planner server** | Hosts one or more planner plugins, each with a name; the client chooses one per request |
| **Controller server** | Hosts controller plugins plus progress-checker and goal-checker plugins |
| **Smoother server** | Hosts path smoother plugins |
| **Behavior tree nodes** | Loaded as plugins so custom nodes can be added |
| **Costmap layers** | Layers are plugins that add obstacle, inflation, or custom information |

#### Example: Selecting Plugins by Parameters (YAML)

```yaml
planner_server:
  ros__parameters:
    planner_plugins: ["GridBased", "Lattice"]
    GridBased:
      plugin: "nav2_navfn_planner::NavfnPlanner"
      tolerance: 0.5
      use_astar: true
    Lattice:
      plugin: "nav2_smac_planner::SmacPlannerLattice"

controller_server:
  ros__parameters:
    controller_frequency: 20.0
    controller_plugins: ["FollowPath"]
    FollowPath:
      plugin: "nav2_regulated_pure_pursuit_controller::RegulatedPurePursuitController"
      desired_linear_vel: 0.5
      lookahead_dist: 0.6
```

The pattern is a list of instance names, each with a `plugin` parameter naming the class and additional parameters scoped under the instance name. Plugin class names, parameters, and defaults vary by Nav2 release, so the documentation for the target distribution should be consulted.

#### Example: `pluginlib` Skeleton (C++, conceptual)

```cpp
// interface (host-owned package)
namespace my_nav
{
class GlobalPlanner
{
public:
  virtual ~GlobalPlanner() = default;
  virtual void configure(
    const rclcpp_lifecycle::LifecycleNode::WeakPtr & parent,
    std::string name) = 0;
  virtual void activate() = 0;
  virtual void deactivate() = 0;
  virtual void cleanup() = 0;
  virtual nav_msgs::msg::Path createPlan(
    const geometry_msgs::msg::PoseStamped & start,
    const geometry_msgs::msg::PoseStamped & goal) = 0;
};
}  // namespace my_nav

// implementation (plugin package)
#include "pluginlib/class_list_macros.hpp"
PLUGINLIB_EXPORT_CLASS(my_planners::MyPlanner, my_nav::GlobalPlanner)
```

```xml
<!-- plugins.xml exported by the plugin package -->
<library path="my_planners">
  <class name="my_planners/MyPlanner"
         type="my_planners::MyPlanner"
         base_class_type="my_nav::GlobalPlanner">
    <description>Example global planner plugin.</description>
  </class>
</library>
```

```cpp
// host-side loading
pluginlib::ClassLoader<my_nav::GlobalPlanner> loader(
  "my_nav", "my_nav::GlobalPlanner");
std::shared_ptr<my_nav::GlobalPlanner> planner =
  loader.createSharedInstance("my_planners/MyPlanner");
```

This sketch is simplified; header names, macros, and required export steps (for example, the `pluginlib_export_plugin_description_file` CMake call) depend on the ROS 2 distribution.

### `ros2_control` Controllers as Plugins

`ros2_control` loads **controllers** as plugins that operate only on named **command interfaces** and **state interfaces**. This makes a joint-level controller reusable across different hardware without knowing which driver backs the interfaces.

| Element | Description |
| --- | --- |
| **Controller plugin** | Implements an update method called each control cycle |
| **Claimed interfaces** | Controller declares which command and state interfaces it needs |
| **Controller manager** | Loads, configures, activates, and swaps controllers at runtime |
| **Chaining** | Controllers can feed references to other controllers |
| **Hardware components** | Separate plugin type providing the interfaces |

Because a controller runs in the real-time update loop, its implementation should avoid dynamic allocation, blocking calls, and unbounded locks in the update path.

### Lifecycle and Runtime Switching

```mermaid
stateDiagram-v2
    [*] --> Loaded: loader instantiates plugin
    Loaded --> Configured: configure(params, resources)
    Configured --> Active: activate()
    Active --> Configured: deactivate()
    Configured --> Loaded: cleanup()
    Active --> Failed: exception or fault
    Configured --> Failed: exception or fault
    Failed --> Loaded: reset
    Loaded --> [*]: unload library
```

**Runtime switching** lets the host change algorithms in response to context (for example, a different controller in narrow corridors, or a fallback planner when the primary fails).

**Example: multi-planner manager with fallback**

```python
class PlannerManager:
    def __init__(self, registry, config, world):
        self._planners = {}
        for name, spec in config["planners"].items():
            planner = registry.create(spec["plugin"])
            planner.configure(name, spec.get("params", {}), world)
            self._planners[name] = planner
        self._default = config["default"]
        self._fallback = config.get("fallback")

    def activate_all(self):
        for p in self._planners.values():
            p.activate()

    def plan(self, start, goal, planner_name=None):
        name = planner_name or self._default
        try:
            return self._planners[name].create_plan(start, goal)
        except PlanningError:
            if self._fallback and self._fallback != name:
                return self._planners[self._fallback].create_plan(start, goal)
            raise

    def shutdown(self):
        for p in self._planners.values():
            p.deactivate()
            p.cleanup()
```

**Example: configuration driving the manager**

```yaml
planners:
  primary:
    plugin: grid_astar
    params:
      resolution_m: 0.25
      allow_diagonal: true
  simple:
    plugin: straight_line
default: primary
fallback: simple
```

**Example: hot-swapping a controller safely**

```python
def swap_controller(host, new_name):
    old = host.active_controller
    new = host.controllers[new_name]
    new.set_plan(host.current_plan)
    old.deactivate()
    host.stop_robot()            # command zero velocity during the switch
    new.activate()
    host.active_controller = new
```

A production implementation would perform the switch at a cycle boundary, ensure commands remain continuous or safely zero across the transition, and verify the new plugin is healthy before releasing control.

### Interface Design Principles

| Principle | Guidance |
| --- | --- |
| **Small and focused** | Expose only what the host needs; each added method constrains all implementations |
| **Explicit lifecycle** | Separate construction from configuration so parameters and resources can be validated |
| **Dependency injection** | Pass shared resources (costmaps, transform buffers, clocks) into `configure` rather than global access |
| **Typed data** | Use well-defined data structures with documented units and frames |
| **Stated threading model** | Document which thread calls each method and what may run concurrently |
| **Stated timing model** | State expected call rate and whether methods may block |
| **Error semantics** | Define whether failures are exceptions, error codes, or result objects |
| **Cancellation** | Allow long computations to be interrupted |
| **Versioning** | Version the interface and handle breaking changes deliberately |
| **Introspection** | Provide names, capabilities, and health information for diagnostics |

**Example: result object instead of exceptions on the hot path**

```python
from dataclasses import dataclass
from enum import Enum, auto
from typing import Optional

class Outcome(Enum):
    SUCCESS = auto()
    NO_PATH = auto()
    TIMEOUT = auto()
    INVALID_INPUT = auto()

@dataclass(frozen=True)
class PlanResult:
    outcome: Outcome
    plan: Optional["Plan"] = None
    detail: str = ""
```

Explicit result objects make failure a normal, typed outcome that the host can handle without exception control flow, which suits real-time-adjacent code paths.

### Timing and Real-Time Considerations

| Aspect | Planner Plugins | Controller Plugins |
| --- | --- | --- |
| **Invocation** | On demand, event-driven | Periodic, fixed rate |
| **Latency tolerance** | Seconds acceptable, variable | Bounded per cycle; must meet deadline |
| **Blocking** | May run in worker thread or action server | Must not block the control cycle |
| **Memory** | Dynamic allocation generally acceptable | Avoid allocation in the update path |
| **Failure handling** | Report failure; host may retry or fall back | Fall back to safe command (for example, stop) |
| **Timeouts** | Enforce maximum planning time | Enforce per-cycle compute budget |

**Guidelines**

- Run planner calls off the control thread and give them a **deadline**.
- Have controllers **precompute** and cache anything expensive when a plan is set, not on every cycle.
- Monitor **deadline misses** and expose them as metrics.
- Provide a defined **safe output** when a controller cannot compute a command.

**Example: planner call with deadline in the host**

```python
from concurrent.futures import ThreadPoolExecutor, TimeoutError as FutureTimeout

_pool = ThreadPoolExecutor(max_workers=1)

def plan_with_deadline(planner, start, goal, timeout_s=2.0):
    future = _pool.submit(planner.create_plan, start, goal)
    try:
        return future.result(timeout=timeout_s)
    except FutureTimeout:
        # The worker thread may still be running; cooperative cancellation
        # inside the plugin is needed to actually stop it.
        raise PlanningError("planner exceeded deadline")
```

### Safety and Robustness Around Plugins

Plugins execute arbitrary algorithm code inside or beside safety-relevant loops, so the host should treat them as **untrusted for timing and output validity**.

| Risk | Mitigation |
| --- | --- |
| **Invalid output** (NaN, out-of-range commands) | Validate every command; clamp to limits in a **host-owned** decorator outside the plugin |
| **Plugin crash** | Catch exceptions at the host boundary; consider out-of-process isolation for unstable or third-party code |
| **Deadline miss** | Watchdog on the control cycle; command safe stop on overrun |
| **Misconfiguration** | Validate parameters at `configure` and fail before activation |
| **Wrong version or ABI** | Verify interface version at load; fail with a clear message |
| **Malicious or unreviewed plugin** | Restrict plugin sources; review and sign packages; least-privilege execution |
| **Learned or opaque planners** | Wrap with independent collision and limit checks |

**Example: host-owned command validation wrapper**

```python
import math

class SafeController(Controller):
    """Decorator: enforces limits on any wrapped controller plugin."""

    def __init__(self, inner: Controller, max_lin=1.0, max_ang=2.0):
        self._inner = inner
        self._max_lin = max_lin
        self._max_ang = max_ang

    def configure(self, name, params): self._inner.configure(name, params)
    def activate(self): self._inner.activate()
    def deactivate(self): self._inner.deactivate()
    def cleanup(self): self._inner.cleanup()
    def set_plan(self, plan): self._inner.set_plan(plan)
    def is_goal_reached(self, state): return self._inner.is_goal_reached(state)

    def compute_command(self, state, dt_s):
        try:
            cmd = self._inner.compute_command(state, dt_s)
        except Exception:
            return VelocityCommand(0.0, 0.0)             # safe stop on plugin fault
        if not (math.isfinite(cmd.linear_mps) and math.isfinite(cmd.angular_rad_s)):
            return VelocityCommand(0.0, 0.0)
        lin = max(-self._max_lin, min(self._max_lin, cmd.linear_mps))
        ang = max(-self._max_ang, min(self._max_ang, cmd.angular_rad_s))
        return VelocityCommand(lin, ang)
```

Software validation of this kind complements, and does not replace, independent hardware safety functions such as certified emergency stops and safety-rated speed monitoring.

### Testing Plugins

| Test Type | Purpose | Technique |
| --- | --- | --- |
| **Contract tests** | Every plugin satisfies interface semantics | One parametrized suite run against all registered plugins |
| **Unit tests** | Algorithm correctness | Plain inputs, no middleware |
| **Simulation tests** | Closed-loop behavior | Simulated robot and environment |
| **Loader tests** | Discovery, naming, error paths | Missing library, wrong class, bad parameters |
| **Timing tests** | Latency and deadline compliance | Measure compute time distribution on target hardware |
| **Regression benchmarks** | Detect quality degradation | Fixed scenario set with path length, smoothness, success rate |
| **Fault injection** | Host resilience | Plugin that throws, returns NaN, or hangs |

**Example: contract test across all planner plugins**

```python
import pytest

class OpenWorld:
    def is_free(self, x, y):
        return True

@pytest.mark.parametrize("plugin_cls", [GridAStar, StraightLinePlanner])
def test_planner_contract(plugin_cls):
    planner = plugin_cls()
    planner.configure("test", {}, OpenWorld())
    planner.activate()
    plan = planner.create_plan((0.0, 0.0), (2.0, 2.0))
    assert len(plan.waypoints) >= 2
    assert plan.waypoints[0] == pytest.approx((0.0, 0.0), abs=0.5)
    assert plan.cost >= 0.0
    planner.deactivate()
    planner.cleanup()
```

**Output** (expected from a standard `pytest` run of the two parametrized cases)



```
2 passed
```

**Example: fault-injection plugin for host testing**

```python
class NaNController(Controller):
    def configure(self, name, params): pass
    def activate(self): pass
    def deactivate(self): pass
    def cleanup(self): pass
    def set_plan(self, plan): pass
    def is_goal_reached(self, state): return False
    def compute_command(self, state, dt_s):
        return VelocityCommand(float("nan"), 0.0)

def test_safe_wrapper_rejects_nan():
    safe = SafeController(NaNController())
    cmd = safe.compute_command(State(0, 0, 0), 0.05)
    assert cmd == VelocityCommand(0.0, 0.0)
```

### Versioning and Compatibility

| Concern | Practice |
| --- | --- |
| **Interface evolution** | Add methods with default implementations; avoid removing or changing signatures without a major version |
| **Version declaration** | Plugins declare the interface version they target; host checks at load |
| **ABI stability (compiled)** | Keep the interface pure virtual, avoid exposing standard-library types across separately built binaries when toolchains differ, and rebuild plugins against the host |
| **Deprecation** | Announce, warn, then remove over documented releases |
| **Parameter compatibility** | Keep parameter names stable; provide migration notes |
| **Semantic versioning** | Use consistent versioning for interface and plugin packages |

**Example: interface version check at load**

```python
INTERFACE_VERSION = (2, 1)

def check_version(plugin_cls):
    declared = getattr(plugin_cls, "INTERFACE_VERSION", None)
    if declared is None:
        raise RuntimeError(f"{plugin_cls.__name__} declares no interface version")
    if declared[0] != INTERFACE_VERSION[0] or declared[1] > INTERFACE_VERSION[1]:
        raise RuntimeError(
            f"{plugin_cls.__name__} targets {declared}, host provides {INTERFACE_VERSION}"
        )
```

### Composition and Configuration Patterns

| Pattern | Description |
| --- | --- |
| **Named instances** | Same plugin class loaded several times with different parameter sets |
| **Per-request selection** | Client or behavior tree names the planner or controller to use for a request |
| **Context switching** | Host changes active plugin based on zone, speed, or task |
| **Chaining / pipelines** | Planner output passes through smoothers, validators, and post-processors, each a plugin |
| **Fallback chains** | Ordered list of planners tried until one succeeds |
| **Ensembles** | Several planners run in parallel and a selector picks the best result |
| **Parameter layering** | Base defaults, robot overrides, site overrides |

```mermaid
flowchart LR
    GOAL[Goal] --> PL[Planner plugin]
    PL -->|raw path| SM[Smoother plugin]
    SM -->|smoothed path| VAL[Path validator plugin]
    VAL -->|valid path| CTRL[Controller plugin]
    CTRL -->|command| LIM[Host-owned limit wrapper]
    LIM --> BASE[Robot base]
    VAL -. invalid .-> FB[Fallback planner plugin]
    FB --> SM
```

### Alternative Extension Mechanisms

| Mechanism | Strength | Weakness | Suitable When |
| --- | --- | --- | --- |
| **In-process plugin (shared library or module)** | Low overhead, direct calls | Crash or hang affects the host; ABI coupling | Trusted, performance-sensitive algorithms |
| **Out-of-process plugin (separate node or service)** | Fault isolation, language freedom | Serialization and IPC latency | Untrusted, heavy, or non-real-time planners |
| **Scripted plugins (embedded language)** | Fast iteration, no rebuild | Performance and determinism limits | Prototyping, tuning, task logic |
| **Compile-time strategy (templates, build flags)** | Zero runtime overhead | No runtime swapping | Fixed products with tight resources |
| **Behavior tree custom nodes** | Modular task-level extension | Not for tight control loops | Task and recovery logic |
| **Configuration-only variants** | Simple | Limited to built-in options | Parameter tuning without new algorithms |

### Common Pitfalls

**Key Points**

- **Fat interfaces:** many optional methods that most plugins stub out, making contracts ambiguous.
- **Hidden global state:** plugins reaching into singletons or static variables, breaking multiple instances and testing.
- **Middleware types in the interface:** message classes leaking into the contract, which ties every plugin to one middleware.
- **Unspecified threading:** plugins assuming single-threaded calls while the host calls from several threads.
- **Blocking in the control path:** a controller plugin performing I/O or unbounded computation inside its update.
- **No deadline for planners:** a planner that can run indefinitely and stall the system.
- **Trusting plugin output:** passing commands to actuators without validation.
- **Silent load failures:** falling back to defaults without reporting that the requested plugin did not load.
- **ABI mismatches:** plugins built against a different compiler, library, or interface version than the host.
- **Configuration drift:** parameters that name plugins or options that no longer exist.
- **Lifecycle violations:** allocating hardware or threads in constructors, or forgetting cleanup on failure paths.
- **Unstable switching:** changing controllers mid-motion without ensuring command continuity.
- **Over-generalization:** interfaces so abstract that they hide capabilities useful to specific algorithms.

### Worked Example: Adding a New Local Controller to a Mobile Robot

**Scenario:** A warehouse robot uses a pure pursuit controller. The team wants to add an experimental predictive controller for narrow aisles and switch between them by zone, without changing the navigation server.

| Step | Action | Layer |
| --- | --- | --- |
| 1 | Implement `PredictiveController` against the `Controller` interface | Plugin package |
| 2 | Register it in the package manifest or entry points | Registry |
| 3 | Add parameters under a new instance name in configuration | Configuration |
| 4 | Add a zone-based rule that requests the predictive controller in aisles | Coordination |
| 5 | Wrap all controllers in the host-owned limit and watchdog wrapper | Host |
| 6 | Run the shared contract suite and simulation scenarios | Testing |
| 7 | Measure per-cycle compute time on target hardware | Timing validation |
| 8 | Roll out gradually behind a feature flag and monitor deadline misses | Deployment |

```mermaid
flowchart TD
    CFG[Configuration: controller_plugins list] --> SRV[Controller Server]
    SRV --> PP[Controller: pure_pursuit]
    SRV --> PR[Controller: predictive]
    ZONE[Zone rule: open floor or narrow aisle] --> SEL[Controller selector]
    SEL -->|open floor| PP
    SEL -->|narrow aisle| PR
    PP --> WRAP[Limit and watchdog wrapper]
    PR --> WRAP
    WRAP --> BASE[Robot base]
```

**Example: zone-based selection**

```yaml
controller_server:
  controller_plugins: ["open_floor", "narrow_aisle"]
  open_floor:
    plugin: pure_pursuit
    params:
      lookahead_m: 0.8
      cruise_speed_mps: 1.0
  narrow_aisle:
    plugin: predictive
    params:
      horizon_s: 2.0
      max_speed_mps: 0.4

zone_rules:
  - zone: aisle
    controller: narrow_aisle
  - zone: default
    controller: open_floor
```

```python
def select_controller(zone_rules, zone_name):
    for rule in zone_rules:
        if rule["zone"] == zone_name:
            return rule["controller"]
    return next(r["controller"] for r in zone_rules if r["zone"] == "default")
```

**Output**



```
select_controller(rules, "aisle")   -> narrow_aisle
select_controller(rules, "dock")    -> open_floor
```

The navigation server, costmaps, and behavior tree are unchanged. Only a new plugin package, a configuration entry, and a selection rule were added. Speed values shown are illustrative; real limits must come from the robot's stopping-distance analysis and applicable safety requirements.

### Plugin Architecture Versus Related Concepts

| Concept | Relationship |
| --- | --- |
| **Strategy pattern** | Plugins are runtime-selectable strategies loaded by name |
| **Hexagonal architecture** | The plugin interface is a port; each plugin is an adapter or algorithm provider |
| **Dependency injection** | The host injects resources into plugins during `configure` |
| **Hardware Abstraction Layer** | Hardware-facing counterpart; `ros2_control` uses plugins for both hardware components and controllers |
| **Component-based design** | Plugins are components loaded into a host, distinct from standalone processes |
| **Microservice / node isolation** | Out-of-process alternative with stronger fault isolation |
| **Behavior trees** | Coordinate task logic that invokes planner and controller plugins |

### Conclusion

Plugin architectures let robot frameworks keep a stable core while planners and controllers evolve independently. The essential ingredients are a small, well-documented interface that separates construction from configuration, a registry and loader that map names to implementations, parameter-driven selection and named instances, and a host that owns lifecycle, limits, and timing. Planners and controllers differ chiefly in timing: planners need deadlines and off-thread execution, while controllers need bounded, allocation-free updates and safe fallback outputs. Treating plugins as untrusted for timing and output validity, testing every implementation against a shared contract suite, versioning interfaces deliberately, and validating commands in host-owned wrappers yield systems in which algorithms can be added, swapped, and compared with limited risk, while independent hardware safety functions remain the final layer of protection.

**Related Topics**

- Hardware Abstraction Layers for Robots
- Driver and Adapter Layer Design
- ROS 2 `pluginlib` and Component Composition
- Nav2 Planner, Controller, and Behavior Tree Plugin Architecture
- `ros2_control` Controller Chaining and Hardware Components
- MoveIt Planning Pipelines and Planner Plugins
- Strategy Pattern and Dependency Injection
- Lifecycle Managed Nodes and Runtime Reconfiguration
- Real-Time Scheduling and Deadline Monitoring
- Fault Isolation and Out-of-Process Extension Design