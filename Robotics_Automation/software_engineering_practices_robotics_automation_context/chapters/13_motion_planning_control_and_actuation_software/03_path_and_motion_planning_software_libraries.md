## Path and Motion Planning Software Libraries


### Overview

Path and motion planning software libraries provide reusable, tested implementations of planning algorithms — sampling-based, search-based, and optimization-based — that robotics engineers integrate rather than implementing from scratch. Using established libraries reduces development time and leverages community-validated, performance-tuned implementations, but requires understanding each library's algorithmic scope, integration model, and configuration surface to apply it correctly to a given robot and environment. This topic surveys widely used planning libraries, their underlying algorithmic families, and integration considerations.

### Categories of Planning Algorithms

| Category | Approach | Representative Algorithms |
| --- | --- | --- |
| Sampling-based | Randomly sample configuration space, build a connectivity graph/tree | RRT, RRT*, PRM |
| Search-based (graph search) | Discretize space, search a graph for optimal/feasible path | A*, D* Lite, Dijkstra |
| Optimization-based | Formulate planning as a numerical optimization problem | CHOMP, TrajOpt, STOMP |
| Trajectory optimization with dynamics | Jointly optimize path and time parameterization under dynamic constraints | Time-Optimal Path Parameterization (TOPP), direct collocation methods |

- **Key Points**
  - No single algorithmic family is universally superior; the appropriate choice depends on the problem's dimensionality (a mobile robot's 2D/3D configuration space vs. a manipulator's high-dimensional joint space), environment complexity, real-time requirements, and whether a feasible or optimal solution is required.
  - Sampling-based methods generally scale better to high-dimensional configuration spaces (common in manipulator arms) than exhaustive search-based methods, but typically produce non-optimal, sometimes geometrically jagged paths requiring post-processing (smoothing) before use.
  - Search-based methods are common for 2D/2.5D mobile robot navigation (grid or graph-based environment representations) where the configuration space dimensionality is low enough for exhaustive or near-exhaustive search to remain computationally tractable.

### OMPL (Open Motion Planning Library)

- **Key Points**
  - OMPL is a widely used, open-source library implementing a broad range of sampling-based planning algorithms (RRT, RRT*, PRM, and many variants) with a generic, algorithm-agnostic interface — the user defines a state space, a state validity checker (typically wrapping collision detection), and OMPL handles the underlying sampling and tree/graph construction.
  - [Unverified] OMPL is commonly used as the underlying planning engine within higher-level robotics frameworks (e.g., MoveIt for manipulator motion planning) rather than being used entirely standalone in most robotics applications, since integrating it directly requires implementing the collision-checking and state-space-specific glue code that frameworks like MoveIt provide out of the box.
  - OMPL's genericity is both a strength (broad applicability across robot types and problem formulations) and a practical consideration (the integrator must correctly implement state space definitions and validity checking, since the library itself does not know the specifics of any particular robot).

### MoveIt (Manipulator Motion Planning Framework)

- **Key Points**
  - MoveIt is a widely used ROS/ROS 2-integrated motion planning framework specifically targeting robotic manipulators, providing integrated collision checking (using the robot's URDF/kinematic model), inverse kinematics, and trajectory execution alongside its planning capability, built largely atop OMPL as the default underlying planner (with support for alternative planning backends).
  - MoveIt handles much of the integration work (kinematic model parsing, self-collision and environment-collision checking, trajectory execution interfacing with `ros2_control`) that would otherwise need to be custom-implemented when using OMPL directly for a manipulator application.
  - [Unverified] Specific configuration details, supported planner plugins, and API conventions evolve across MoveIt versions (MoveIt vs. MoveIt 2 for ROS 2), and current documentation should be consulted for the specific target version rather than assuming API stability across major versions.

### Navigation-Focused Libraries (Mobile Robotics)

#### Nav2 (ROS 2 Navigation Stack)

- **Key Points**
  - Nav2 is the ROS 2 ecosystem's standard navigation framework for mobile robots, providing an integrated pipeline including global path planning (typically graph/search-based over a costmap representation), local trajectory control/obstacle avoidance, localization integration, and recovery behavior handling.
  - Nav2's architecture is plugin-based, allowing different global planners, local controllers, and costmap layers to be selected/configured per application rather than being tied to a single fixed algorithm — a design pattern consistent with the modular, interchangeable-component approach discussed for filtering and motion controller interfaces elsewhere in this curriculum.
  - [Unverified] Specific default algorithms, plugin names, and configuration parameters evolve across Nav2 releases; current documentation should be consulted for the specific target ROS 2 distribution and Nav2 version.

#### Global Planner Algorithms Commonly Used in Navigation Stacks

- **Key Points**
  - **A* and Dijkstra**: classic graph-search algorithms commonly used for global path planning over a discretized costmap, guaranteed to find an optimal path within the discretization given an admissible heuristic (for A*) — well-understood, predictable, but computationally scaling with map size/resolution.
  - **D* Lite**: an incremental replanning variant of D* commonly used where the environment or costmap changes during navigation, since it can efficiently update a previous solution rather than replanning from scratch, which is advantageous for dynamic or partially-known environments.

### Trajectory Optimization Libraries

- **Key Points**
  - **CHOMP (Covariant Hamiltonian Optimization for Motion Planning)**: formulates trajectory generation as gradient-based optimization over a smoothness and obstacle-cost objective, producing smooth trajectories directly rather than requiring separate smoothing of a sampling-based planner's raw output.
  - **TrajOpt / STOMP**: additional optimization-based trajectory generation approaches, differing in their specific optimization formulation (e.g., sequential convex optimization for TrajOpt, stochastic trajectory optimization for STOMP) — the choice among these and CHOMP depends on problem characteristics (convexity of the cost landscape, availability of gradient information) that should be evaluated for the specific application rather than assumed interchangeable. [Inference — relative performance among these methods is problem- and implementation-dependent, and claims of general superiority of one over another should be treated cautiously without benchmarking on the specific application.]

### Choosing a Planning Library

```mermaid
flowchart TD
    A["What is the robot type / problem?"] --> B{"Manipulator arm, high-DOF?"}
    B -->|"Yes"| C["MoveIt (OMPL-based) or optimization-based (CHOMP/TrajOpt)"]
    B -->|"No"| D{"Mobile robot, 2D/2.5D navigation?"}
    D -->|"Yes"| E["Nav2 (search-based global + local controller)"]
    D -->|"No"| F["Custom/domain-specific — evaluate OMPL directly or specialized library"]
```

- **Key Points**
  - For manipulator applications within the ROS/ROS 2 ecosystem, MoveIt is generally the practical default starting point given its integrated collision-checking and execution pipeline, rather than integrating OMPL standalone, unless a specific need (unsupported planning algorithm, non-standard integration requirement) justifies the additional integration effort of a direct OMPL integration.
  - For mobile robot navigation within ROS 2, Nav2 similarly provides the integrated, practical starting point over assembling individual planning algorithm implementations independently.
  - Outside the ROS/ROS 2 ecosystem, or for specialized problem domains (e.g., legged robot footstep planning, highly dynamic/differential-drive-constrained systems), domain-specific libraries or custom implementations built on lower-level algorithmic libraries (like OMPL) may be necessary, since general-purpose frameworks are not universally applicable to every robot morphology and task.

### Integration Considerations

- **Key Points**
  - **Collision checking performance** is frequently the dominant computational cost in sampling-based and search-based planning; the efficiency of the underlying collision detection library (e.g., FCL — Flexible Collision Library, commonly used alongside OMPL/MoveIt) materially affects overall planning performance and should be evaluated as part of the planning pipeline, not treated as a separate, independent concern.
  - **Configuration space and constraint definition correctness** is the integrator's responsibility regardless of which library is used — an incorrectly specified joint limit, an incomplete self-collision model, or an inaccurate environment representation will cause the planner to produce invalid or unsafe plans even though the planning algorithm itself is functioning correctly, since planners can only be as correct as the model they are given.
  - **Real-time and computational budget validation**: planning libraries' worst-case or average planning time should be empirically validated against the specific application's timing requirements under realistic environment complexity, since planning algorithms (particularly sampling-based methods) can exhibit high variance in computation time depending on problem difficulty, and a library that performs well in simple benchmark scenarios may not meet timing requirements in a cluttered, complex real deployment environment.

### Testing and Validation of Planning Integration

- **Key Points**
  - Planning library integration should be tested against representative environment complexity and robot configurations, not only simplified benchmark scenarios, since planner behavior (success rate, planning time, path quality) can vary substantially with problem difficulty.
  - Regression testing of planning behavior (verifying planning success and path quality remain acceptable as library versions, configuration, or robot models change) follows the same recorded-scenario regression testing principles discussed for perception pipeline testing, applied to the planning domain.
  - Simulation-based validation (testing planned trajectories in a physics simulator before deployment on physical hardware) provides a lower-risk environment for identifying planning integration issues, consistent with the simulation-testing principles discussed for perception systems, though final validation on physical hardware remains necessary to confirm real-world applicability.

### Related Topics

- Trajectory Generation and Execution Pipelines
- Software Interfaces for Motion Controllers
- Collision Detection and Dynamic Obstacle Avoidance
- ROS 2 ros2_control Framework Architecture
- Nav2 Costmap Configuration and Plugin Architecture
- Perception Pipeline Testing and Validation
- Simulation-Based Testing for Robotics Algorithms