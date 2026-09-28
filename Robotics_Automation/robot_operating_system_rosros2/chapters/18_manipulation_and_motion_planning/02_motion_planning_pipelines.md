## Motion Planning Pipelines

### Overview

A Motion Planning Pipeline in MoveIt 2 is the structured processing chain that transforms a high-level planning request into an executable, time-parameterized joint trajectory. It wraps a specific motion planner plugin with a configurable sequence of pre-processing and post-processing steps called **planning request adapters**, ensuring the raw planner output is refined into something safe and executable on real hardware.

### Key Points

- A pipeline is not the planner itself — it is the surrounding infrastructure (`planning_pipeline::PlanningPipeline`) that loads a planner plugin and runs adapters before and after invoking it.
- `move_group` can host multiple named pipelines simultaneously (e.g. `ompl`, `pilz_industrial_motion_planner`, `chomp`), selectable per planning request.
- Adapters handle concerns the core planner does not: start-state validity correction, time parameterization, path simplification, and constraint fixing.
- Pipeline and adapter configuration lives in YAML files loaded alongside `move_group` (`ompl_planning.yaml`, `pilz_industrial_motion_planner_planning.yaml`, etc.).

### Pipeline Structure

```mermaid
flowchart LR
    A[MotionPlanRequest] --> B[Pre-Planning Adapters]
    B --> C[Planner Plugin]
    C --> D[Post-Planning Adapters]
    D --> E[RobotTrajectory - time-parameterized]

    subgraph Pre["Pre-Planning Adapters"]
        B1[FixWorkspaceBounds]
        B2[FixStartStateBounds]
        B3[FixStartStateCollision]
        B4[FixStartStatePathConstraints]
    end

    subgraph Post["Post-Planning Adapters"]
        D1[ValidateSolution]
        D2[TimeOptimalTrajectoryGeneration]
    end
```

### Pre-Planning Adapters

Executed before the planner runs, these correct or validate the incoming request:

| Adapter | Function |
| --- | --- |
| `FixWorkspaceBounds` | Expands planning workspace bounds if the start/goal state falls outside them |
| `FixStartStateBounds` | Nudges a start state that is marginally outside joint limits back within tolerance |
| `FixStartStateCollision` | Attempts small perturbations to resolve a start state found to be in self-collision |
| `FixStartStatePathConstraints` | Adjusts start state to satisfy path constraints if slightly violated |

### Post-Planning Adapters

Executed after a raw plan is produced, these refine it into an executable trajectory:

| Adapter | Function |
| --- | --- |
| `ValidateSolution` | Re-checks the full solution path against collision and joint limits before returning it |
| `AddTimeOptimalParameterization` | Assigns velocities/accelerations to waypoints (time parameterization) — most commonly used |
| `AddRuckigTrajectorySmoothing` | Applies Ruckig-based smoothing for jerk-limited, time-optimal trajectories |
| `DisplayMotionPath` | Publishes the resulting path for RViz visualization |

Configured in `ompl_planning.yaml` as an ordered list:

```yaml
planning_plugin: ompl_interface/OMPLPlanner
request_adapters: >-
  default_planning_request_adapters/ResolveConstraintFrames
  default_planning_request_adapters/ValidateWorkspaceBounds
  default_planning_request_adapters/CheckStartStateBounds
  default_planning_request_adapters/CheckStartStateCollision
response_adapters: >-
  default_planning_response_adapters/AddTimeOptimalParameterization
  default_planning_response_adapters/ValidateSolution
  default_planning_response_adapters/DisplayMotionPath
```

[Inference] The exact adapter package namespace (`default_planning_request_adapters` vs. legacy `default_planner_request_adapters`) and the request/response adapter split shown above reflects the refactored adapter architecture introduced in more recent MoveIt 2 releases; older configurations may use a single combined adapter list.

### Multiple Named Pipelines

`move_group` can be configured to load several pipelines concurrently, each independently selectable at plan-request time:

```yaml
move_group:
  ros__parameters:
    planning_pipelines: ["ompl", "pilz_industrial_motion_planner", "chomp"]
    default_planning_pipeline: "ompl"
```

A client selects a non-default pipeline explicitly:

```python
move_group_interface.set_planning_pipeline_id("pilz_industrial_motion_planner")
move_group_interface.set_planner_id("LIN")
```

This is commonly used to combine sampling-based planning (OMPL) for free-space motion with deterministic Cartesian planning (Pilz) for precise linear/circular tool-path segments within the same application.

### Time Parameterization

Raw planner output (particularly from OMPL) is typically a **geometric path** — a sequence of waypoints with no timing information. Time parameterization algorithms assign feasible velocities, accelerations, and timestamps subject to joint limits:

| Algorithm | Notes |
| --- | --- |
| **Time-Optimal Trajectory Generation (TOTG)** | Default; computes minimum-time trajectories respecting velocity/acceleration bounds |
| **Iterative Spline Parameterization (ISP)** | Alternative smoother, spline-based approach |
| **Ruckig** | Jerk-limited online trajectory generation, increasingly used for smoother industrial motion |

### Planner-Specific Pipeline Behavior

**OMPL pipeline**: samples the configuration space, producing a valid but non-optimal geometric path by default (unless an optimizing planner variant like `RRTstar` is selected), which then requires simplification and time parameterization adapters to become a usable trajectory.

**Pilz pipeline**: generates deterministic, analytically-defined Cartesian trajectories (point-to-point, linear, circular) without requiring the sampling/simplification adapters OMPL needs, trading flexibility for predictability — a common requirement in industrial safety-certified contexts.

**CHOMP/STOMP pipelines**: produce trajectories via optimization over an initial (often straight-line) seed path, incorporating obstacle cost gradients directly into the trajectory rather than adding obstacle avoidance as a post-hoc adapter step.

### Custom Adapters

Adapters implement the `planning_request_adapter::PlanningRequestAdapter` (or response adapter equivalent) interface and are loaded via pluginlib, allowing application-specific pre/post-processing (e.g. custom smoothing, safety zone enforcement) to be inserted into the pipeline without modifying MoveIt core.

```cpp
class MyCustomAdapter : public planning_request_adapter::PlanningRequestAdapter
{
public:
  bool adaptAndPlan(
    const PlannerFn& planner,
    const planning_scene::PlanningSceneConstPtr& scene,
    const planning_interface::MotionPlanRequest& req,
    planning_interface::MotionPlanResponse& res,
    std::vector<std::size_t>& added_path_index) const override
  {
    // Custom pre-processing
    bool result = planner(scene, req, res);
    // Custom post-processing
    return result;
  }
};
```

### Common Issues

- **Jerky or infeasible trajectories despite a valid plan**: usually indicates a missing or misconfigured time parameterization adapter — verify `AddTimeOptimalParameterization` (or equivalent) is present in the response adapter list.
- **Planner succeeds but execution is rejected**: `ValidateSolution` catching a marginal collision or limit violation introduced during time parameterization; tighten joint limit margins or adjust velocity/acceleration scaling factors.
- **Wrong pipeline used unexpectedly**: forgetting to call `set_planning_pipeline_id()` results in silently falling back to `default_planning_pipeline`, which can produce unexpected planner behavior when multiple pipelines are configured.
- **Start state adapters failing repeatedly**: persistent `FixStartStateCollision` failures often indicate a genuinely invalid current robot state (e.g. sensor noise or an actual collision) rather than an adapter tuning issue.

**Related Topics**

- MoveIt 2 Architecture and the `move_group` node
- OMPL planner selection and configuration
- Pilz Industrial Motion Planner for deterministic Cartesian motion
- Trajectory execution and `ros2_control` `FollowJointTrajectory` interfacing
- Time parameterization algorithms (TOTG, Ruckig) in depth