## Planner Plugin Architectures


A planner plugin architecture lets a planning framework load, configure, select and replace planning algorithms at runtime without recompiling the framework. A host (a planning server, a pipeline manager or a task composer) defines an abstract interface, concrete planners implement it in separate libraries, and a loader instantiates them by name from configuration. This reference covers the design goals and forces behind plugin systems, interface design, discovery and loading mechanisms (`pluginlib`, class loaders, factories), the plugin layers in Nav2, MoveIt and Tesseract, lifecycle and parameter handling, composition patterns (pipelines, adapters, fallbacks, portfolios), ABI and versioning concerns, testing, and engineering practice.

**Key Points**

- A plugin architecture separates **what the host needs** (a stable abstract interface) from **how a planner works** (a concrete implementation loaded at runtime).
- In ROS 2, the dominant mechanism is `pluginlib`: plugins are shared libraries, declared in an XML description file, registered with the ament index, and loaded through a `ClassLoader` by a string name.
- Interface design decides plugin quality. Narrow, data-oriented interfaces with explicit lifecycle, cancellation and error reporting age better than wide interfaces that expose host internals.
- Nav2 uses plugins for planners, controllers, smoothers, behaviors, goal checkers and costmap layers. MoveIt uses plugins for planners, request adapters, response adapters, kinematics and controller managers. Tesseract uses a plugin factory driven by YAML for kinematics, contact managers, task composer nodes and executors.
- Plugins run in the host's process and address space. A faulty plugin can crash the host, so isolation, validation and watchdogs are part of the architecture.
- Plugin interfaces, base class signatures and configuration keys change between releases. Verify them against the distribution you pin.

---

### Problem Formulation and Design Forces

A planning stack must support many algorithms (sampling-based, search-based, optimization-based, learned) over many problem types (arm in joint space, mobile base on a costmap, multi-robot) while keeping one stable application surface. Formally, the host defines a planning contract

$$\mathcal{P}: (\mathcal{W},\ x_{start},\ \mathcal{G},\ \theta) \longmapsto \sigma \ \text{or}\ \text{failure}(c)$$

where $\mathcal{W}$ is the world model (costmap, planning scene, environment), $x_{start}$ is the start state, $\mathcal{G}$ is the goal specification, $\theta$ is the planner configuration, $\sigma$ is the returned path or trajectory, and $c$ is a structured failure code. Every planner plugin implements $\mathcal{P}$. The architecture's job is to make the following choices explicit.

| Force | Architectural consequence |
| --- | --- |
| Algorithms evolve faster than the framework | Late binding: choose the planner by name from configuration |
| Third parties contribute planners | Stable public interface, headers separate from implementation, versioned |
| Different robots need different planners | Per-group or per-robot configuration selects the plugin |
| Planners need different parameters | Plugin-owned parameter namespaces, declared and validated by the plugin |
| Planners share services (collision checking, kinematics, costmaps) | Host injects services at initialization, plugins do not construct them |
| Real-time or latency budgets | Cancellation, time limits and bounded memory behavior are part of the contract |
| Failures must be diagnosable | Structured error codes and per-plugin diagnostics |
| Reproducible experiments | Plugin identity, version and parameters are recorded with each result |

The core design principle is **dependency inversion**: the host depends on an abstraction, and each planner depends on the same abstraction, so neither depends on the other.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Planner Plugin Architecture (svg_diagram)</title>
<text x="400" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Planner Plugin Architecture (svg_diagram)</text>
<rect x="20" y="45" width="760" height="70" rx="8" fill="#e8f0fe" stroke="#3b6fd4" />
<text x="400" y="68" text-anchor="middle" font-weight="bold" fill="#111111">Host (Planner Server / Planning Pipeline / Task Composer)</text>
<text x="400" y="90" text-anchor="middle" fill="#111111">Reads configuration, resolves plugin names, owns lifecycle, injects shared services</text>
<rect x="20" y="140" width="360" height="70" rx="8" fill="#e6f4ea" stroke="#2e8b57" />
<text x="200" y="163" text-anchor="middle" font-weight="bold" fill="#111111">Plugin Loader</text>
<text x="200" y="185" text-anchor="middle" fill="#111111">ClassLoader / Factory: name to instance</text>
<rect x="420" y="140" width="360" height="70" rx="8" fill="#fff4e0" stroke="#d98a00" />
<text x="600" y="163" text-anchor="middle" font-weight="bold" fill="#111111">Abstract Interface (Base Class)</text>
<text x="600" y="185" text-anchor="middle" fill="#111111">configure, plan, cancel, cleanup</text>
<rect x="20" y="245" width="170" height="70" rx="8" fill="#f3e8fd" stroke="#8a4fd0" />
<text x="105" y="268" text-anchor="middle" font-weight="bold" fill="#111111">Plugin A</text>
<text x="105" y="290" text-anchor="middle" fill="#111111">Sampling-based</text>
<rect x="215" y="245" width="170" height="70" rx="8" fill="#f3e8fd" stroke="#8a4fd0" />
<text x="300" y="268" text-anchor="middle" font-weight="bold" fill="#111111">Plugin B</text>
<text x="300" y="290" text-anchor="middle" fill="#111111">Search-based</text>
<rect x="410" y="245" width="170" height="70" rx="8" fill="#f3e8fd" stroke="#8a4fd0" />
<text x="495" y="268" text-anchor="middle" font-weight="bold" fill="#111111">Plugin C</text>
<text x="495" y="290" text-anchor="middle" fill="#111111">Optimization-based</text>
<rect x="605" y="245" width="175" height="70" rx="8" fill="#f3e8fd" stroke="#8a4fd0" />
<text x="692" y="268" text-anchor="middle" font-weight="bold" fill="#111111">Plugin D</text>
<text x="692" y="290" text-anchor="middle" fill="#111111">Learned / third party</text>
<rect x="20" y="340" width="760" height="64" rx="8" fill="#eeeeee" stroke="#777777" />
<text x="400" y="363" text-anchor="middle" font-weight="bold" fill="#111111">Shared Services (injected, not owned by plugins)</text>
<text x="400" y="385" text-anchor="middle" fill="#111111">Collision checker | Costmap / planning scene | Kinematics | Logger | TF | Clock</text>
<line x1="200" y1="115" x2="200" y2="138" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="600" y1="115" x2="600" y2="138" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="105" y1="245" x2="400" y2="212" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="300" y1="245" x2="450" y2="212" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="495" y1="245" x2="560" y2="212" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="692" y1="245" x2="680" y2="212" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
</svg>

---

### Plugin Mechanisms

#### Language-Level Patterns

| Mechanism | Description | Typical use |
| --- | --- | --- |
| Abstract base class plus factory | Registry maps a string name to a creator function | In-process extension within one codebase |
| Shared library loading (`dlopen`) | Library discovered and opened at runtime, exposes a registration symbol | Out-of-tree plugins in C++ |
| `pluginlib` (ROS) | `ClassLoader` over a plugin description XML and the ament index | ROS 1 and ROS 2 C++ plugins |
| Python entry points | Packages declare entry points, loaded through `importlib.metadata` | Python planners and tools |
| Out-of-process plugin (service) | Planner runs as its own node, accessed through an action or service | Isolation, language independence, GPU or sandboxed planners |
| WebAssembly or scripted modules | Sandboxed execution of untrusted or user-supplied logic | Rare in robotics, useful when isolation matters [Inference] |

In-process plugins give the lowest latency and the simplest data exchange, and they share the fate of the host. Out-of-process plugins pay serialization and transport costs and gain fault isolation, independent restart and language freedom.

#### The `pluginlib` Mechanism

`pluginlib` is a C++ library that finds, loads and unloads plugin classes from shared libraries. Its moving parts are:

| Part | Role |
| --- | --- |
| Base class (interface) | Abstract class declared by the host package, with a virtual destructor |
| Plugin class | Concrete subclass compiled into a shared library |
| Registration macro | `PLUGINLIB_EXPORT_CLASS(Derived, Base)` in the plugin source file |
| Plugin description XML | Declares library name, class name, base class and description |
| Package export | `pluginlib_export_plugin_description_file(<base_package> <xml>)` in `CMakeLists.txt` |
| `ClassLoader` | Constructed with the base package and the base class type string, creates instances by declared name |

Loading flow:

```mermaid
sequenceDiagram
    participant H as Host
    participant CL as pluginlib::ClassLoader
    participant AI as Ament Index
    participant LIB as Shared Library
    participant P as Plugin Instance

    H->>CL: construct(base_package, base_class)
    CL->>AI: find plugin description XML files
    AI-->>CL: list of XML paths
    CL->>CL: parse declared classes
    H->>CL: createUniqueInstance("pkg/MyPlanner")
    CL->>LIB: open library (dlopen)
    LIB-->>CL: factory registered by macro
    CL->>P: construct derived object
    CL-->>H: unique_ptr<Base>
    H->>P: configure(...)
    H->>P: plan(...)
    H->>P: cleanup()
    H->>CL: release instance, library unloads when last instance is gone
```

Operational properties worth stating explicitly:

- The class name used in configuration is the **declared name** from the XML (for example `my_pkg::MyPlanner` or the `name` attribute used by the host), and a mismatch is the most common loading error.
- A library stays loaded while any instance from it exists. Destroying all instances allows unloading, and destroying an instance after its library is unloaded is undefined behavior, so hosts hold the `ClassLoader` for as long as instances live.
- Plugins constructed through `pluginlib` must be default-constructible, which is why initialization happens in a separate method rather than the constructor.

---

### Interface Design

#### Properties of a Good Planner Interface

| Property | Reason |
| --- | --- |
| **Two-phase initialization** (`configure` after default construction) | Plugins are created by name with no arguments |
| **Dependency injection** of services | Plugins receive collision checkers, costmaps, TF and logger, they do not locate them globally |
| **Explicit lifecycle** (`configure`, `activate`, `deactivate`, `cleanup`) | Resources and threads are acquired and released predictably |
| **Pure data in, pure data out** | Requests and results are plain structures, easy to log, replay and test |
| **Structured errors** | A result carries a code and a message, not only a boolean |
| **Cancellation and time budget** | A planner can be stopped, and the host can bound planning time |
| **Const-correct, side-effect-free planning** | Planning does not mutate the shared world model |
| **Stateless between queries where possible** | Allows concurrent use and reproducibility, and any retained state (roadmaps, caches) is explicit |
| **Narrow surface** | Fewer virtual methods means fewer breaking changes |
| **Capability discovery** | The host can ask which goal types or constraints a plugin supports |

#### Reference Interface

A generic C++ interface that captures these properties. It is a design template and not any framework's actual API.

**Example**

```cpp
#pragma once
#include <chrono>
#include <memory>
#include <string>
#include <vector>

namespace planning {

enum class ErrorCode {
  Success = 0,
  InvalidStart,
  InvalidGoal,
  Timeout,
  NoSolution,
  Canceled,
  InternalError
};

struct PlanRequest {
  std::vector<double> start;               // joint state or pose
  std::vector<double> goal;
  std::chrono::milliseconds time_budget{1000};
  std::string group;                       // planning group or robot name
};

struct PlanResult {
  ErrorCode code{ErrorCode::NoSolution};
  std::string message;
  std::vector<std::vector<double>> path;   // geometric path
  std::chrono::milliseconds planning_time{0};
};

struct Services;                           // collision checker, kinematics, logger, clock

class Planner {
public:
  virtual ~Planner() = default;

  // Phase 2 of construction: receive services and a parameter namespace.
  virtual void configure(const std::string & name,
                         std::shared_ptr<const Services> services) = 0;

  virtual void activate() {}
  virtual void deactivate() {}
  virtual void cleanup() {}

  // Capability query lets the host filter plugins before dispatch.
  virtual bool supportsGroup(const std::string & group) const = 0;

  // Must be safe to call from one thread at a time per instance.
  virtual PlanResult plan(const PlanRequest & request) = 0;

  // Must be safe to call from another thread while plan() is running.
  virtual void cancel() = 0;
};

}  // namespace planning
```

A matching plugin implementation and registration:

```cpp
#include <atomic>
#include <pluginlib/class_list_macros.hpp>
#include "planning/planner.hpp"

namespace my_planners {

class StraightLinePlanner : public planning::Planner {
public:
  void configure(const std::string & name,
                 std::shared_ptr<const planning::Services> services) override {
    name_ = name;
    services_ = std::move(services);
  }

  bool supportsGroup(const std::string &) const override { return true; }

  planning::PlanResult plan(const planning::PlanRequest & req) override {
    canceled_.store(false);
    planning::PlanResult res;
    if (req.start.size() != req.goal.size()) {
      res.code = planning::ErrorCode::InvalidGoal;
      res.message = "start and goal dimensions differ";
      return res;
    }
    constexpr int kSteps = 20;
    for (int i = 0; i <= kSteps; ++i) {
      if (canceled_.load()) { res.code = planning::ErrorCode::Canceled; return res; }
      const double s = static_cast<double>(i) / kSteps;
      std::vector<double> q(req.start.size());
      for (size_t j = 0; j < q.size(); ++j) q[j] = (1.0 - s) * req.start[j] + s * req.goal[j];
      res.path.push_back(std::move(q));
    }
    res.code = planning::ErrorCode::Success;
    return res;
  }

  void cancel() override { canceled_.store(true); }

private:
  std::string name_;
  std::shared_ptr<const planning::Services> services_;
  std::atomic<bool> canceled_{false};
};

}  // namespace my_planners

PLUGINLIB_EXPORT_CLASS(my_planners::StraightLinePlanner, planning::Planner)
```

The plugin description file:

```xml
<library path="my_planners">
  <class name="my_planners/StraightLinePlanner"
         type="my_planners::StraightLinePlanner"
         base_class_type="planning::Planner">
    <description>Straight-line interpolation in configuration space (no collision checking).</description>
  </class>
</library>
```

And the build wiring in `CMakeLists.txt`:

```cmake
add_library(my_planners SHARED src/straight_line_planner.cpp)
target_link_libraries(my_planners PUBLIC planning_interface::planning_interface)
ament_target_dependencies(my_planners pluginlib)

pluginlib_export_plugin_description_file(planning_interface plugins.xml)

install(TARGETS my_planners LIBRARY DESTINATION lib)
```

Directory and target names above are illustrative. The export macro's first argument must name the package that owns the base class, and `base_class_type` in the XML must match the fully qualified base class [Unverified against any specific pluginlib release for edge cases such as namespaced aliases].

#### Host-Side Loading

```cpp
#include <pluginlib/class_loader.hpp>

pluginlib::ClassLoader<planning::Planner> loader("planning_interface", "planning::Planner");

std::shared_ptr<planning::Planner> make_planner(const std::string & declared_name,
                                                const std::string & instance_name,
                                                std::shared_ptr<const planning::Services> svc)
{
  try {
    auto planner = loader.createSharedInstance(declared_name);   // e.g. "my_planners/StraightLinePlanner"
    planner->configure(instance_name, std::move(svc));
    return planner;
  } catch (const pluginlib::PluginlibException & e) {
    // Report the declared name and the underlying reason; do not continue with a null planner.
    throw std::runtime_error("failed to load planner '" + declared_name + "': " + e.what());
  }
}
```

---

### Plugin Architectures in Robotics Frameworks

#### Nav2 Planner Server

Nav2's planner server hosts one or more global planner plugins, each selected by an identifier and a type string. The planner interface is `nav2_core::GlobalPlanner`, and the server exposes a `ComputePathToPose` action (and related variants, depending on version) that dispatches to the plugin named in the request.

| Nav2 plugin family | Interface | Role |
| --- | --- | --- |
| Global planners | `nav2_core::GlobalPlanner` | Compute a path from start to goal on a costmap (NavFn, Smac 2D, Smac Hybrid-A*, Smac State Lattice, Theta*) |
| Controllers | `nav2_core::Controller` | Track a path and output velocity commands (DWB, Regulated Pure Pursuit, MPPI) |
| Smoothers | `nav2_core::Smoother` | Smooth a path |
| Behaviors | `nav2_core::Behavior` | Recovery and utility actions (spin, backup, wait) |
| Goal checkers, progress checkers | `nav2_core::GoalChecker`, `ProgressChecker` | Termination and progress conditions |
| Costmap layers | `nav2_costmap_2d::Layer` | Static, obstacle, inflation and custom layers |
| Behavior tree nodes | BT plugin libraries | Action, condition and decorator nodes |

The global planner interface follows the lifecycle and injection principles above. A representative shape (signatures vary across Nav2 releases):

```cpp
class MyGlobalPlanner : public nav2_core::GlobalPlanner
{
public:
  void configure(
    const rclcpp_lifecycle::LifecycleNode::WeakPtr & parent,
    std::string name,
    std::shared_ptr<tf2_ros::Buffer> tf,
    std::shared_ptr<nav2_costmap_2d::Costmap2DROS> costmap_ros) override;

  void cleanup() override;
  void activate() override;
  void deactivate() override;

  nav_msgs::msg::Path createPlan(
    const geometry_msgs::msg::PoseStamped & start,
    const geometry_msgs::msg::PoseStamped & goal) override;   // newer releases add a cancel checker argument
};
```

Configuration selects planners by an identifier, and each identifier gets its own parameter namespace:

**Example**

```yaml
planner_server:
  ros__parameters:
    expected_planner_frequency: 20.0
    planner_plugins: ["GridBased", "Lattice"]

    GridBased:
      plugin: "nav2_smac_planner/SmacPlanner2D"
      tolerance: 0.5
      allow_unknown: true
      max_iterations: 1000000

    Lattice:
      plugin: "nav2_smac_planner/SmacPlannerLattice"
      allow_unknown: true
      max_planning_time: 5.0
```

Keys and plugin type strings differ between Nav2 releases. A client then picks a planner by identifier in the goal (for example `planner_id: "GridBased"`), and a behavior tree can select different planners for different situations.

#### MoveIt Planning Pipelines

MoveIt 2 structures planning as a **pipeline** with three plugin kinds, all loaded through `pluginlib`:

| Plugin kind | Role | Examples |
| --- | --- | --- |
| Planner plugin | Produces a motion plan from a request | OMPL interface, Pilz Industrial Motion Planner, CHOMP, STOMP |
| Request adapter | Pre-processes the request before planning | Resolve constraint frames, validate workspace bounds, check start state bounds and collisions |
| Response adapter | Post-processes the response after planning | Add time parameterization, validate solution, display path |

```mermaid
flowchart LR
    R[MotionPlanRequest] --> A1[Request Adapter 1]
    A1 --> A2[Request Adapter 2]
    A2 --> P[Planner Plugin]
    P --> B1[Response Adapter 1]
    B1 --> B2[Response Adapter 2]
    B2 --> S[MotionPlanResponse]
    A1 -.->|reject| E[Error code]
    A2 -.->|reject| E
    P -.->|failure| E
    B1 -.->|failure| E
```

Multiple pipelines can coexist in one system, each configured separately, and a client chooses by pipeline identifier and planner identifier. This separates a **planner** (an algorithm) from a **pipeline** (the planner plus its mandatory pre- and post-processing), and it makes cross-cutting behavior such as time parameterization a configurable stage instead of code copied into each planner.

**Example**

```yaml
planning_pipelines:
  pipeline_names: ["ompl", "pilz_industrial_motion_planner"]

ompl:
  planning_plugins:
    - ompl_interface/OMPLPlanner
  request_adapters:
    - default_planning_request_adapters/ResolveConstraintFrames
    - default_planning_request_adapters/ValidateWorkspaceBounds
    - default_planning_request_adapters/CheckStartStateBounds
    - default_planning_request_adapters/CheckStartStateCollision
  response_adapters:
    - default_planning_response_adapters/AddTimeOptimalParameterization
    - default_planning_response_adapters/ValidateSolution
```

The `planning_plugins` (plural) key and the adapter namespaces reflect recent MoveIt 2 releases. Older releases used a single `planning_plugin` key and a different adapter set, so copy the structure from the configuration generated for your distribution. MoveIt also loads kinematics solvers, controller managers and constraint samplers through the same mechanism.

#### Tesseract Plugin Factories

Tesseract's core libraries are ROS-agnostic, so its plugins are not tied to `pluginlib`. They use a plugin infrastructure in `tesseract_common` that loads shared libraries and creates objects through factory classes, and configuration is expressed in YAML.

| Plugin family | Role | Configuration location |
| --- | --- | --- |
| Kinematics plugins | FK and IK solvers for a manipulator group (KDL, OPW, UR, REP) | SRDF-referenced plugin YAML |
| Contact manager plugins | Discrete and continuous collision managers (Bullet, FCL) | SRDF-referenced plugin YAML |
| Task composer nodes | Individual tasks in a planning graph | Task composer YAML |
| Task composer executors | Run a task graph (Taskflow-based) | Task composer YAML |
| Motion planner profiles | Named planner settings looked up from a `ProfileDictionary` | Application code or YAML |

Each factory is a small class with a `create(...)` method, and a library exports its factories through a registration macro. The host reads a YAML map from a logical name to a library and a factory class, then calls `create` with a parameter node. This follows the same dependency-inversion pattern as `pluginlib`, without the ROS build tooling.

**Example**

```yaml
task_composer_plugins:
  search_paths:
    - /usr/local/lib
  search_libraries:
    - tesseract_task_composer_factories
  executors:
    default: TaskflowExecutor
    plugins:
      TaskflowExecutor:
        class: TaskflowTaskComposerExecutorFactory
        config:
          threads: 4
  tasks:
    default: FreespacePipeline
    plugins:
      FreespacePipeline:
        class: FreespacePipelineTaskFactory
        config:
          conditional: true
```

Keys, class names and nesting differ between Tesseract releases [Unverified against any specific release], so use the configuration shipped with the version you build.

#### Comparison

| Aspect | Nav2 | MoveIt 2 | Tesseract |
| --- | --- | --- | --- |
| Loader | `pluginlib` | `pluginlib` | Own plugin factory infrastructure |
| Plugin granularity | Planner, controller, smoother, behavior, layer | Planner, request adapter, response adapter, kinematics, controller manager | Kinematics, contact manager, task node, executor |
| Selection | Plugin identifier in a parameter list and in the action goal | Pipeline and planner identifiers in the request | Task and executor names in YAML, profile names in the program |
| Lifecycle | ROS 2 lifecycle node integrated | Created and configured by the pipeline, with initialize hooks | Created by factory, configured through a YAML node |
| Composition | Behavior trees orchestrate actions that call plugins | Linear adapter chain around one planner | DAG of tasks with conditional edges |
| Framework dependence | ROS 2 | ROS 2 | Core is ROS-independent |

---

### Parameters and Configuration

Plugins need configuration that is namespaced, declared, validated and, where safe, changeable at runtime.

| Practice | Detail |
| --- | --- |
| Namespace by instance | Parameters live under the instance name (`GridBased.tolerance`), so two instances of one plugin class can coexist with different settings |
| Declare with defaults and ranges | Every parameter is declared with a default value, a type and a valid range |
| Validate at `configure` | Fail fast with a message naming the parameter and the allowed range |
| Dynamic reconfiguration | Accept a limited set of parameters at runtime through a validated callback, rejecting values that would break invariants |
| Immutable after activation (where needed) | Parameters that size buffers or select algorithms are applied only at configure time |
| Record effective configuration | Log or publish the full resolved parameters at startup |

**Example**

A ROS 2 plugin declaring and validating its parameters in `configure`:

```cpp
void MyGlobalPlanner::configure(
  const rclcpp_lifecycle::LifecycleNode::WeakPtr & parent, std::string name,
  std::shared_ptr<tf2_ros::Buffer> tf, std::shared_ptr<nav2_costmap_2d::Costmap2DROS> costmap_ros)
{
  auto node = parent.lock();
  name_ = name;
  logger_ = node->get_logger();

  node->declare_parameter(name + ".tolerance", rclcpp::ParameterValue(0.5));
  node->declare_parameter(name + ".max_iterations", rclcpp::ParameterValue(100000));
  node->get_parameter(name + ".tolerance", tolerance_);
  node->get_parameter(name + ".max_iterations", max_iterations_);

  if (tolerance_ < 0.0 || max_iterations_ <= 0) {
    throw std::runtime_error(name + ": tolerance must be >= 0 and max_iterations > 0");
  }
  tf_ = tf;
  costmap_ = costmap_ros->getCostmap();
}
```

---

### Composition Patterns

Plugin architectures are most useful when plugins combine. Common patterns:

| Pattern | Description | Typical example |
| --- | --- | --- |
| **Chain of responsibility** | Ordered adapters transform a request or response | MoveIt request and response adapters |
| **Fallback chain** | Try planners in order, take the first success | Fast planner first, robust planner second, deterministic planner last |
| **Portfolio / parallel race** | Run several planners concurrently, take the first or best result | Multiple sampling-based planners on different threads |
| **Seed and refine** | One planner produces an initial path, another improves it | Sampling-based seed, then optimization-based refinement |
| **Decorator** | Wraps a planner to add behavior | Caching, logging, timing, retry, smoothing |
| **Router / strategy selector** | Chooses a planner by request properties | Select a Cartesian planner for line moves, a sampling planner for free-space moves |
| **DAG / behavior tree** | Explicit graph of planning and recovery steps with conditional edges | Tesseract task composer, Nav2 behavior trees |

#### Fallback and Portfolio Decorators

**Example**

```python
import concurrent.futures
import time
from dataclasses import dataclass
from typing import Optional, Protocol, Sequence

@dataclass
class PlanRequest:
    start: Sequence[float]
    goal: Sequence[float]
    time_budget_s: float = 1.0

@dataclass
class PlanResult:
    success: bool
    path: Sequence[Sequence[float]] = ()
    planner: str = ""
    elapsed_s: float = 0.0
    error: str = ""

class Planner(Protocol):
    name: str
    def plan(self, req: PlanRequest) -> PlanResult: ...


class FallbackPlanner:
    """Try planners in order within an overall budget; return the first success."""
    def __init__(self, planners: Sequence[Planner], name: str = "fallback"):
        self.planners, self.name = list(planners), name

    def plan(self, req: PlanRequest) -> PlanResult:
        deadline = time.monotonic() + req.time_budget_s
        errors = []
        for p in self.planners:
            remaining = deadline - time.monotonic()
            if remaining <= 0:
                errors.append("budget exhausted")
                break
            sub = PlanRequest(req.start, req.goal, time_budget_s=remaining)
            res = p.plan(sub)
            if res.success:
                return res
            errors.append(f"{p.name}: {res.error}")
        return PlanResult(False, planner=self.name, error="; ".join(errors))


class PortfolioPlanner:
    """Run planners concurrently; return the first success, else the aggregated failure.
    Note: Python threads cannot be forcibly stopped, so each planner must honor its own time budget."""
    def __init__(self, planners: Sequence[Planner], name: str = "portfolio"):
        self.planners, self.name = list(planners), name

    def plan(self, req: PlanRequest) -> PlanResult:
        with concurrent.futures.ThreadPoolExecutor(max_workers=len(self.planners)) as pool:
            futures = {pool.submit(p.plan, req): p for p in self.planners}
            errors = []
            for fut in concurrent.futures.as_completed(futures, timeout=req.time_budget_s + 1.0):
                res = fut.result()
                if res.success:
                    return res
                errors.append(f"{futures[fut].name}: {res.error}")
        return PlanResult(False, planner=self.name, error="; ".join(errors))
```

A composite is itself a `Planner`, so it can be registered as a plugin and nested. This closure property is what makes decorators and portfolios composable.

#### Expected Cost of a Fallback Chain

For planners $i=1,\dots,m$ tried in order, with success probability $p_i$ and expected time $\tau_i$ (assumed independent, which real planners often are not), the expected time and success probability are

$$\mathbb{E}[T] = \sum_{i=1}^{m} \tau_i \prod_{k=1}^{i-1} (1 - p_k), \qquad P_{success} = 1 - \prod_{i=1}^{m}(1-p_i)$$

Ordering planners by decreasing $p_i/\tau_i$ minimizes $\mathbb{E}[T]$ for the independent case. Planners with correlated failures (two sampling planners on the same narrow passage) add less than this formula suggests, so measured data on representative scenes should drive the ordering.

---

### Lifecycle, Concurrency and Resource Management

#### Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure (declare params, acquire services)
    Inactive --> Active: activate (start threads, publishers)
    Active --> Inactive: deactivate (stop threads, release publishers)
    Inactive --> Unconfigured: cleanup (release resources)
    Unconfigured --> Finalized: shutdown
    Inactive --> Finalized: shutdown
    Active --> Finalized: shutdown
    Active --> Errored: unhandled error
    Errored --> Unconfigured: recover
```

| Phase | Plugin responsibility |
| --- | --- |
| Construction | Nothing beyond default member initialization |
| `configure` | Read and validate parameters, store injected service handles, allocate large buffers |
| `activate` | Start worker threads, enable publishers and subscriptions |
| `plan` calls | Use only configured and injected state |
| `deactivate` | Stop workers, make `plan` return a clear "not active" error |
| `cleanup` | Release memory and handles, return to the post-construction state |
| Destruction | Safe at any point, no dangling threads |

#### Concurrency Rules

- State the threading contract in the interface: whether `plan` may be called concurrently on one instance, and whether `cancel` may be called from another thread.
- Prefer **one instance per concurrent request** or a pool of instances, instead of locking inside planners.
- Never mutate shared world state (a costmap or planning scene) from `plan`. Read from a snapshot or clone so that updates arriving during planning do not corrupt the search.
- Use `std::atomic` or condition variables for cancellation flags, and check them at bounded intervals inside the planning loop.
- Exceptions must not cross the plugin boundary unhandled. The host should wrap each call and convert exceptions into structured failures.

#### Cancellation and Time Budgets

A planner honors a deadline by polling a termination condition. A conservative bound on cancellation latency is the time between two successive checks:

$$L_{cancel} \le \max_k \,(t_{k+1} - t_k)$$

where $t_k$ are the instants at which the planner polls its cancel flag and deadline. A planner whose inner loop can run for seconds without polling (a single large collision-checking batch, an optimizer iteration) has a correspondingly long cancellation latency, so inner loops should check at a granularity matched to the host's latency requirement.

---

### ABI, Versioning and Compatibility

| Concern | Consequence | Mitigation |
| --- | --- | --- |
| C++ ABI between host and plugin | Plugins must be built with a compatible compiler, standard library and flags | Build plugins against the same distribution, use consistent build environments |
| Virtual interface changes | Adding, removing or reordering virtual methods breaks binary compatibility | Treat the interface as frozen within a release series, add a new interface version for changes |
| Exceptions and RTTI across libraries | Behavior depends on visibility settings and linker flags | Keep exception types in shared headers, control symbol visibility consistently |
| Memory ownership across the boundary | Allocation in one library and free in another can mismatch allocators | Return smart pointers created by the same allocator domain, or use the factory to own destruction |
| Message type changes | Serialized requests and results change meaning | Version message definitions, deprecate rather than repurpose fields |
| Parameter renames | Existing configuration files stop working | Accept old names for a deprecation window and log a warning |
| Plugin and host version skew | A plugin built for an old interface loads but misbehaves | Expose an interface version constant, check it at load time |

#### Versioned Interface Pattern

```cpp
namespace planning {

constexpr int kPlannerInterfaceVersion = 2;

class Planner {
public:
  virtual ~Planner() = default;
  virtual int interfaceVersion() const { return kPlannerInterfaceVersion; }
  // ... methods as before ...
};

}  // namespace planning

// Host-side check immediately after creation
if (planner->interfaceVersion() != planning::kPlannerInterfaceVersion) {
  throw std::runtime_error("planner '" + name + "' built against interface version " +
                           std::to_string(planner->interfaceVersion()) + ", host expects " +
                           std::to_string(planning::kPlannerInterfaceVersion));
}
```

This check cannot protect against a vtable layout mismatch that crashes before the call returns, so it complements, and does not replace, building plugins against matching headers.

---

### Out-of-Process Plugin Architecture

When isolation, language independence or special runtime needs (a Python or GPU planner, a vendor library with a restrictive license, an untrusted planner) outweigh latency, the plugin runs as a separate process and the host calls it through an action or service.

| Aspect | In-process plugin | Out-of-process plugin |
| --- | --- | --- |
| Latency | Function call | Serialization plus transport per call |
| Data exchange | Shared memory, no copies for large maps | Messages, so large maps need compact encodings or shared storage |
| Fault isolation | None, a crash takes down the host | Host survives, can restart the planner |
| Language | Must match the host ABI | Any language |
| Resource control | Shares host resources | Separate CPU, memory and GPU limits possible |
| Deployment | Library in the same image | Separate node or container, independent upgrades |
| Lifecycle | Host-managed | Needs liveness checks and reconnect logic |

A thin **proxy plugin** can present the in-process interface to the host while forwarding calls to a remote planner, so the rest of the system is unchanged:

```python
class RemotePlannerProxy:
    """Implements the Planner protocol by calling a remote planner node."""
    name = "remote_planner"

    def __init__(self, client, timeout_margin_s: float = 0.5):
        self._client = client                       # e.g. an action client
        self._margin = timeout_margin_s

    def plan(self, req):
        if not self._client.wait_for_server(timeout_sec=0.2):
            return PlanResult(False, planner=self.name, error="planner service unavailable")
        goal = self._to_goal(req)
        handle = self._client.send_goal(goal)
        result = handle.get_result(timeout=req.time_budget_s + self._margin)
        if result is None:
            handle.cancel()
            return PlanResult(False, planner=self.name, error="remote planner timed out")
        return self._from_result(result)
```

The proxy owns the timeout, so a hung remote planner cannot block the host indefinitely.

---

### Validation, Safety and Trust

Planner plugins run inside the host process with the host's privileges, so the architecture should treat their output as untrusted input:

- **Validate every result** in the host before use: path continuity, joint and workspace limits, start and goal match, and a collision re-check against the current world model. The host's validator should be independent of the planner's own checking.
- **Bound resources**: enforce time budgets with host-side watchdogs, and limit memory where the platform allows.
- **Catch failures at the boundary**: convert exceptions, error codes and timeouts into a single structured result type.
- **Control which plugins load**: restrict plugin search paths to trusted install locations, and do not load libraries from user-writable directories on production systems.
- **Separate planning from execution**: a plugin that fails or returns a poor result must never directly command hardware.
- **Record provenance**: plugin name, library version, parameters and random seed with each result, so a bad plan can be reproduced.

Software validation does not replace certified safety functions. Plugin outputs feed motion that must still be supervised by safety-rated monitoring when people or equipment are at risk.

---

### Testing Plugin Architectures

| Test level | Focus | Technique |
| --- | --- | --- |
| Interface contract tests | Every plugin satisfies the same behavioral contract | A shared parametrized test suite run against each registered planner |
| Loader tests | Declared names resolve, libraries load, descriptions are consistent | Instantiate every class in every plugin XML in CI |
| Configuration tests | Valid and invalid parameters produce correct accept and reject results | Table-driven tests of `configure` |
| Lifecycle tests | Transitions in all legal orders, repeated configure and cleanup | State-sequence tests, leak checks |
| Concurrency tests | Cancellation and parallel instances | Stress tests with sanitizers (thread and address) |
| Fault injection | Plugin throws, hangs, returns garbage | Mock plugins that misbehave, assert the host recovers |
| Regression and replay | Stable behavior across versions | Recorded requests replayed, compared on success rate and path cost |
| Benchmarks | Comparison across planners | Common scenes, fixed seeds, reported with variance |

**Example**

A contract test shared by all planners, written with `pytest` against the Python protocol above:

```python
import pytest

REGISTRY = {}   # name -> factory, populated by the host's plugin loader or a test fixture

def all_planners():
    return list(REGISTRY.items())

@pytest.mark.parametrize("name,factory", all_planners())
def test_rejects_mismatched_dimensions(name, factory):
    planner = factory()
    res = planner.plan(PlanRequest(start=[0.0, 0.0], goal=[1.0, 1.0, 1.0]))
    assert not res.success
    assert res.error

@pytest.mark.parametrize("name,factory", all_planners())
def test_respects_time_budget(name, factory):
    planner = factory()
    import time
    t0 = time.monotonic()
    planner.plan(PlanRequest(start=[0.0] * 6, goal=[3.0] * 6, time_budget_s=0.2))
    assert time.monotonic() - t0 < 0.2 + 0.5     # budget plus a tolerance for scheduling jitter

@pytest.mark.parametrize("name,factory", all_planners())
def test_successful_path_connects_start_and_goal(name, factory):
    planner = factory()
    req = PlanRequest(start=[0.0, 0.0], goal=[1.0, 1.0], time_budget_s=2.0)
    res = planner.plan(req)
    if res.success:
        assert list(res.path[0]) == pytest.approx(list(req.start), abs=1e-6)
        assert list(res.path[-1]) == pytest.approx(list(req.goal), abs=1e-6)
```

---

### Design Guidance: Choosing an Architecture

| Situation | Reasonable choice |
| --- | --- |
| Single ROS 2 application with a few in-house planners | `pluginlib` with a narrow interface, or direct composition if plugins will never be swapped |
| Multiple teams or third parties contribute planners | `pluginlib` (or an equivalent factory) with a versioned interface and contract tests |
| Need to mix planners and post-processing stages | Pipeline with request and response adapters |
| Branching logic with recovery and conditional steps | DAG or behavior tree around planner plugins |
| ROS-independent or embedded deployment | Factory-based plugin infrastructure with YAML configuration |
| Planner needs a different language, GPU, or sandbox | Out-of-process planner behind a proxy plugin |
| Planner is research code under rapid change | Out-of-process or script-level adapter, promote to an in-process plugin once the interface stabilizes |

Plugin architectures add indirection, so they are justified when late binding is actually needed. If one planner will ever be used, a direct dependency is simpler and easier to debug.

---

### Common Failure Modes

| Symptom | Likely cause |
| --- | --- |
| Host reports the class cannot be found | Declared name in configuration does not match the XML, or the description file was not exported, or the workspace was not re-sourced after building |
| Library loads, then crashes on first call | ABI mismatch, plugin built against different headers or compiler flags |
| Plugin loads in one environment and not another | Missing runtime dependency, wrong library search path, different install layout |
| `configure` succeeds but parameters seem ignored | Parameter namespace mismatch between the configuration key and the plugin's instance name |
| Crash at shutdown | Instance destroyed after its library was unloaded, or a worker thread still running |
| Planning blocks the whole server | No time budget enforced, or planner does not poll cancellation |
| Intermittent wrong results under load | Shared mutable state between concurrent `plan` calls, or planning against a world model that is updated mid-search |
| Different results between runs | Unseeded or time-seeded randomness, thread scheduling effects, or non-deterministic hash iteration order |
| Fallback chain always uses the last planner | Earlier planners fail on a validation step that is configured too strictly |
| Adapter order produces surprising results | Order matters in a chain, for example time parameterization before validation versus after |
| Duplicate registration warnings | Two packages export the same declared name |

---

**Conclusion**

Planner plugin architectures separate a stable planning contract from interchangeable algorithms, so frameworks can add, swap and combine planners through configuration. The mechanism (`pluginlib`, a YAML-driven factory, or an out-of-process service) matters less than the quality of the interface: two-phase initialization, injected services, explicit lifecycle, structured errors, cancellation, and a documented threading contract. Nav2, MoveIt and Tesseract apply the same ideas at different granularities, from single planners to adapter chains to task graphs. Treat plugin output as untrusted input, validate it in the host, pin interface and distribution versions, run a shared contract test suite against every plugin, and use out-of-process isolation when the failure or language boundary demands it.

**Related Topics**

- `pluginlib` internals: class loader, library lifetime and unloading, and description file schema
- ROS 2 lifecycle nodes and managed-node orchestration
- Nav2 behavior trees and custom BT node plugins
- MoveIt request and response adapter development
- Tesseract task composer authoring and custom task nodes
- Dependency injection and service locator patterns in C++ and Python
- C++ ABI stability techniques (pimpl idiom, C interfaces, symbol visibility)
- Python plugin discovery with entry points and `importlib.metadata`
- Out-of-process planners: gRPC, ROS 2 actions, and containerized planning services
- Planner benchmarking infrastructure and reproducible experiment design
- Parameter management: declarative schemas, dynamic reconfigure, validation
- Fault isolation, watchdogs and supervision trees for robotics software
- Learned and hybrid planners as plugins (neural samplers, learned heuristics)