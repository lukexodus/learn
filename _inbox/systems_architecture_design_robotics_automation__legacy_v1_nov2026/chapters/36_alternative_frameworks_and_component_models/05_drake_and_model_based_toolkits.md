## Drake and Model Based Toolkits


### Overview

**Model-based toolkits** are software libraries and frameworks in which an explicit mathematical model of the robot and its environment is the central artifact. The same model is reused for simulation, analysis, control synthesis, motion planning, estimation, and verification. They contrast with purely data-driven or purely heuristic approaches because the equations of motion, kinematic structure, inertial parameters, and constraints are first-class objects that algorithms can inspect and differentiate.

**Drake** is the most prominent open-source example in robotics. It is a C++ toolbox (with Python bindings, `pydrake`) that began in the Robot Locomotion Group at MIT CSAIL. Core development is now led by the Toyota Research Institute, and the project emphasizes optimization-based design and analysis of robot dynamics and control systems. [mit](https://drake.mit.edu/release_notes/v1.52.0.html)

Drake is also relevant to systems architecture because its **Systems framework** is a component model. Components (`System` objects with typed input and output ports) are composed hierarchically into a `Diagram`, and all mutable state lives in an external `Context`. This is a different approach from process-and-message frameworks, where components are separate OS processes exchanging serialized messages.

**Version snapshot** (verify against the current documentation, since Drake releases roughly monthly):

- The most recent stable release listed on Drake's binary installation page is v1.57.0, with prebuilt packages for Ubuntu 24.04 ("noble"), Ubuntu 26.04 ("resolute"), and Apple-silicon macOS, plus nightly builds. [mit](https://drake.mit.edu/from_binary.html)
- The release history shows a cadence of about one release per month. [mit](https://drake.mit.edu/release_notes/release_notes.html)
- v1.57.0 announced that Drake's use of pybind11 is deprecated, with the project-wide default expected to change to nanobind around 2026-12-01, and that it is the last release supporting macOS 15. [mit](https://drake.mit.edu/release_notes/v1.57.0.html)
- Since v1.55.0, Drake uses its own `AutoDiffXd` implementation, and support for the Eigen legacy autodiff was removed. [mit](https://drake.mit.edu/release_notes/v1.55.0.html)
- v1.52.0 raised minimum requirements (Ubuntu 24.04, C++23, GCC 13, Clang 20, CMake 3.20, Python 3.12) and deprecated Docker image publishing after 2026-06-01. [mit](https://drake.mit.edu/release_notes/v1.52.0.html)

**Key Points**

- Drake combines a **dynamical-systems framework**, **multibody dynamics**, **geometry and contact**, and **mathematical optimization** in one library with shared scalar types (`double`, `AutoDiffXd`, `symbolic::Expression`).
- Its design target is analysis, planning, and control design with exact derivatives and optimization. It is not a hard-real-time middleware.
- Other model-based toolkits occupy different niches: algorithm libraries (Pinocchio, KDL), physics engines (MuJoCo, Bullet, PhysX), block-diagram tools (Simulink), acausal equation languages (Modelica), and optimal-control toolkits (CasADi, acados, Crocoddyl, OCS2).
- Interoperability between toolkits usually happens through shared model formats (URDF, SDFormat, MJCF, FMI) and thin adapter code.

### Model-Based Design Workflow

```mermaid
flowchart LR
    A["Physical system and requirements"] --> B["Model: URDF, SDFormat, MJCF, Modelica"]
    B --> C["Simulation and validation"]
    C --> D["Analysis: linearization, stability, reachability"]
    D --> E["Synthesis: LQR, MPC, trajectory optimization, planning"]
    E --> F["Verification: simulation campaigns, Lyapunov and SOS certificates, hardware-in-the-loop"]
    F --> G["Deployment: runtime library or generated code"]
    G --> H["Telemetry and system identification"]
    H --> B
```

The loop captures the typical life cycle:

1. **Model.** Describe kinematic tree, inertias, joint limits, actuators, collision and visual geometry, and sensors.
2. **Validate.** Compare simulated trajectories with recorded hardware data. Check energy behavior, symmetry, and limiting cases.
3. **Analyze.** Linearize about equilibria, compute controllability, and estimate regions of attraction.
4. **Synthesize.** Compute feedback gains, optimize trajectories, or plan collision-free paths using the same model.
5. **Verify.** Run randomized simulation campaigns and, where feasible, formal certificates.
6. **Deploy and refine.** Run the model-based controller on hardware, log data, and update parameters.

### Taxonomy of Model-Based Toolkits

| Paradigm | Core abstraction | Examples | Strength | Typical limitation |
| --- | --- | --- | --- | --- |
| **Causal block diagrams** | Components with explicit inputs and outputs, composed into diagrams | Drake Systems framework, Simulink | Clear data flow, hierarchical composition, controller and plant in one graph | Must choose causality up front |
| **Acausal equation-based modeling** | Equations and connectors, with the compiler deriving causality | Modelica (OpenModelica, Dymola), Simscape | Multi-domain physics (mechanical, electrical, thermal, hydraulic) | Less convenient for contact-rich robotics and optimization |
| **Algorithm libraries** | Functions over a kinematic and dynamic model | Pinocchio, KDL, RBDL | Fast rigid-body algorithms, analytical derivatives | No built-in simulation loop or scene management |
| **Physics engines** | World stepping with collision and contact solving | MuJoCo, Bullet, PhysX, Gazebo physics plugins | Throughput, contact handling, sensor simulation | Limited analysis and verification tooling |
| **Optimal-control toolkits** | Symbolic or structured OCP with solvers | CasADi, acados, Crocoddyl, OCS2 | Real-time-capable NMPC and trajectory optimization | Need a separate model and simulator |

Drake spans the first row and parts of the others. It offers a block-diagram framework, a multibody algorithm library, a physics simulator with contact, and a general optimization front end.

### Drake Architecture

#### Module Map

| Layer | C++ namespace | Python module | Purpose |
| --- | --- | --- | --- |
| Math | `drake::math`, `drake::symbolic` | `pydrake.math`, `pydrake.symbolic` | `RigidTransform`, `RotationMatrix`, `RollPitchYaw`, symbolic expressions |
| Autodiff | `drake` (`AutoDiffXd`) | `pydrake.autodiffutils` | Forward-mode derivatives through whole simulations |
| Systems | `drake::systems` | `pydrake.systems.framework`, `.primitives`, `.analysis`, `.controllers`, `.lcm` | `System`, `LeafSystem`, `Diagram`, `Context`, `Simulator` |
| Multibody | `drake::multibody` | `pydrake.multibody.plant`, `.tree`, `.parsing`, `.inverse_kinematics` | `MultibodyPlant`, joints, bodies, parsers, IK |
| Geometry | `drake::geometry` | `pydrake.geometry` | `SceneGraph`, proximity queries, render engines, `Meshcat` |
| Solvers | `drake::solvers` | `pydrake.solvers` | `MathematicalProgram` and solver interfaces |
| Planning | `drake::planning` | `pydrake.planning`, `pydrake.geometry.optimization` | Trajectory optimization, collision checking, IRIS regions, graphs of convex sets |
| Trajectories | `drake::trajectories` | `pydrake.trajectories` | `PiecewisePolynomial`, B-splines, composite trajectories |
| Manipulation | `drake::manipulation` | `pydrake.manipulation` | Hardware-station abstractions, robot drivers |
| Visualization |  | `pydrake.visualization` | Default visualization wiring, model visualizer |
| LCM | `drake::lcm` | `pydrake.lcm` | Interface to the LCM publish/subscribe library |

Module locations shift between releases (for example, trajectory optimization moved into the planning module), so check the API documentation for your version.

#### The Systems Framework

A Drake `System` is a formal dynamical system. In general form it has continuous state $x_c$, discrete state $x_d$, abstract state $x_a$, inputs $u$, and parameters $p$:

$$\dot{x}_c = f_c(t, x_c, x_d, x_a, u, p), \qquad
x_d[n+1] = f_d(t_n, x_c, x_d, x_a, u, p), \qquad
y = g(t, x_c, x_d, x_a, u, p)$$

The main concepts are:

| Concept | Role |
| --- | --- |
| `System` | A stateless description of dynamics and ports. It holds no mutable state itself. |
| `LeafSystem` | A user-extensible atomic system. It declares ports, state, parameters, events, and output calculations. |
| `Diagram` | A composite `System` built from subsystems and port connections. It is itself a `System`, so diagrams nest. |
| `DiagramBuilder` | The construction-time API (`AddSystem`, `Connect`, `ExportInput`, `ExportOutput`, `Build`). |
| `Context` | All mutable data for a system: time, state, parameters, input values, and cache. A diagram context contains subsystem contexts. |
| `Simulator` | Advances a diagram's context in time using an integrator, handling events. |
| Events | Publish, discrete-update, and unrestricted-update events, triggered periodically, per step, or by witness functions (zero crossings). |
| Scalar types | Systems can be converted between `double`, `AutoDiffXd`, and `Expression`, enabling gradients and symbolic analysis of the same model. |

**Why this matters architecturally.**

- **Separation of structure and state.** Because a `System` holds no state, you can create many `Context` objects against one diagram for parallel rollouts, planning queries, or what-if analysis without rebuilding the model.
- **Typed, explicit connectivity.** Port sizes and types are checked when connecting. An unconnected required input is reported as an error at evaluation time.
- **Feedthrough analysis.** Each output declares which inputs it depends on directly. A cycle of direct-feedthrough connections is an algebraic loop and is reported as an error. Real feedback loops pass through state (integrators, discrete delays, plant dynamics).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" width="820" height="400" role="img" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Drake Diagram Composition Example (svg_diagram)</title>
<rect width="820" height="400" fill="#ffffff" />
<text x="410" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Drake Diagram Composition Example (svg_diagram)</text>
<rect x="20" y="45" width="780" height="320" rx="10" fill="#fafafa" stroke="#607d8b" stroke-width="2" stroke-dasharray="8 5" />
<text x="34" y="64" fill="#111111" font-weight="bold">Diagram (composite System built by DiagramBuilder)</text>
<rect x="40" y="130" width="140" height="60" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="110" y="156" text-anchor="middle" fill="#111111" font-weight="bold">Setpoint Source</text>
<text x="110" y="174" text-anchor="middle" fill="#111111">ConstantVectorSource</text>
<rect x="240" y="130" width="150" height="60" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="315" y="156" text-anchor="middle" fill="#111111" font-weight="bold">Controller</text>
<text x="315" y="174" text-anchor="middle" fill="#111111">PidController (LeafSystem)</text>
<rect x="460" y="130" width="150" height="60" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="535" y="156" text-anchor="middle" fill="#111111" font-weight="bold">MultibodyPlant</text>
<text x="535" y="174" text-anchor="middle" fill="#111111">dynamics and contact</text>
<rect x="460" y="265" width="150" height="60" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="535" y="291" text-anchor="middle" fill="#111111" font-weight="bold">SceneGraph</text>
<text x="535" y="309" text-anchor="middle" fill="#111111">geometry and queries</text>
<rect x="670" y="265" width="110" height="60" rx="6" fill="#ede7f6" stroke="#4527a0" />
<text x="725" y="291" text-anchor="middle" fill="#111111" font-weight="bold">Meshcat</text>
<text x="725" y="309" text-anchor="middle" fill="#111111">Visualizer</text>
<rect x="670" y="130" width="110" height="60" rx="6" fill="#eceff1" stroke="#455a64" />
<text x="725" y="156" text-anchor="middle" fill="#111111" font-weight="bold">Logger</text>
<text x="725" y="174" text-anchor="middle" fill="#111111">VectorLogSink</text>
<line x1="180" y1="160" x2="238" y2="160" stroke="#37474f" stroke-width="2" marker-end="url(#dk)" />
<text x="209" y="150" text-anchor="middle" fill="#111111" font-size="10">desired_state</text>
<line x1="390" y1="160" x2="458" y2="160" stroke="#37474f" stroke-width="2" marker-end="url(#dk)" />
<text x="424" y="150" text-anchor="middle" fill="#111111" font-size="10">actuation</text>
<path d="M535,130 V92 H315 V128" fill="none" stroke="#37474f" stroke-width="2" marker-end="url(#dk)" />
<text x="425" y="86" text-anchor="middle" fill="#111111" font-size="10">state to estimated_state (feedback)</text>
<line x1="500" y1="190" x2="500" y2="263" stroke="#37474f" stroke-width="2" marker-end="url(#dk)" />
<text x="492" y="232" text-anchor="end" fill="#111111" font-size="10">geometry_pose</text>
<line x1="570" y1="263" x2="570" y2="192" stroke="#37474f" stroke-width="2" marker-end="url(#dk)" />
<text x="578" y="232" fill="#111111" font-size="10">query</text>
<line x1="610" y1="295" x2="668" y2="295" stroke="#37474f" stroke-width="2" marker-end="url(#dk)" />
<text x="639" y="287" text-anchor="middle" fill="#111111" font-size="10">query</text>
<line x1="610" y1="160" x2="668" y2="160" stroke="#37474f" stroke-width="2" marker-end="url(#dk)" />
<text x="639" y="152" text-anchor="middle" fill="#111111" font-size="10">state</text>
<text x="410" y="350" text-anchor="middle" fill="#111111" font-style="italic">Every box is a System; the whole diagram is also a System with its own Context.</text>
</svg>

The `Simulator` loop proceeds as follows.

```mermaid
flowchart TD
    S["Simulator initialize"] --> E1["Process initialization events"]
    E1 --> L{"Current time below final time?"}
    L -- "yes" --> N["Find next event time from periodic events and witness functions"]
    N --> I["Integrate continuous state to the next time"]
    I --> W["Handle witness triggers and discrete or unrestricted updates"]
    W --> P["Dispatch publish events such as loggers and visualizers"]
    P --> L
    L -- "no" --> D["Return"]
```

#### Multibody Dynamics: `MultibodyPlant`

`MultibodyPlant` models a tree (or graph with constraints) of rigid bodies connected by joints. Generalized positions $q$ and velocities $v$ may differ in dimension, for example when a floating base uses a quaternion, so the kinematic map is $\dot q = N(q)\,v$. The dynamics take the manipulator-equation form:

$$M(q)\,\dot v + C(q, v)\,v = \tau_g(q) + B\,u + \tau_{\text{ext}} + \sum_i J_i(q)^\top F_i$$

Here $M$ is the mass matrix, $C(q,v)v$ collects Coriolis and gyroscopic terms, $\tau_g$ is gravity, $B$ maps actuator inputs $u$ to generalized forces, and the sum is contact and constraint forces mapped by their Jacobians $J_i$.

Modeling choices that affect architecture and fidelity:

| Choice | Options | Notes |
| --- | --- | --- |
| **Time stepping** | `time_step = 0` (continuous, integrated by the `Simulator`) or `time_step > 0` (discrete, plant updates at a fixed period) | Discrete plants are the common choice for contact-rich manipulation. |
| **Contact model** | Point contact, hydroelastic, hydroelastic with point-contact fallback | Hydroelastic contact uses pressure fields over contact surfaces and is more expensive. |
| **Discrete contact solver** | A convex-optimization-based solver (SAP) is the current focus [Version-dependent: older solvers such as TAMSI appear in the removed-API list of v1.57.0] | Select via plant configuration. |
| **Integrator** | Runge-Kutta, implicit Euler, and others via `Simulator`. v1.50.0 added a `CenicIntegrator`, and v1.52.0 extended it to accept nested diagrams, diagrams without a `SceneGraph`, and weld constraints. | Suitability of CENIC depends on your model [Unverified beyond the release notes]. [mit](https://drake.mit.edu/release_notes/v1.50.0.html)[mit](https://drake.mit.edu/release_notes/v1.52.0.html) |

The `Finalize()` call is mandatory before the plant can be placed in a context. After it, the set of bodies, joints, and actuators is fixed.

#### Geometry: `SceneGraph`

`SceneGraph` owns all geometry and answers queries. Each geometry is registered with **roles**:

| Role | Used for |
| --- | --- |
| Proximity | Collision detection, signed distance, contact |
| Illustration | Visualization (Meshcat and other visualizers) |
| Perception | Camera and depth rendering |

Because geometry is owned by `SceneGraph` and not by the plant, the same scene can feed a controller (collision checking), a visualizer, and a simulated camera.

#### Parsing and Scene Composition

`Parser` loads **URDF**, **SDFormat**, and **MJCF** (a subset), plus Drake's own **model directives** YAML for composing scenes. Packaged sample models are distributed via the separate `drake_models` repository, which Drake tracks as a dependency and updates regularly. [mit](https://drake.mit.edu/release_notes/v1.57.0.html)

**Example** (a scene composed with model directives)

```yaml
# scene.dmd.yaml
directives:
- add_model:
    name: table
    file: package://my_robot_pkg/models/table.sdf
- add_weld:
    parent: world
    child: table::table_link
- add_model:
    name: arm
    file: package://drake_models/iiwa_description/urdf/iiwa14_spheres_collision.urdf
- add_weld:
    parent: world
    child: arm::base
```

```python
from pydrake.multibody.parsing import Parser, LoadModelDirectives, ProcessModelDirectives

parser = Parser(plant)
parser.package_map().Add("my_robot_pkg", "/path/to/my_robot_pkg")
directives = LoadModelDirectives("scene.dmd.yaml")
models = ProcessModelDirectives(directives, parser)   # signature is version-dependent
plant.Finalize()
```

For a quick visual check of a model file without writing a diagram, Drake provides a model visualizer (`python -m pydrake.visualization.model_visualizer <file>`), which shows the model in Meshcat with joint sliders [Verify availability in your version].

#### Mathematical Programming

`MathematicalProgram` is a solver-independent front end for declaring decision variables, costs, and constraints, then dispatching to an appropriate installed solver. Program types include:

| Type | Examples |
| --- | --- |
| Linear and quadratic programs | OSQP, Clarabel, SCS, Gurobi, Mosek |
| Second-order cone and semidefinite programs | Clarabel, SCS, Mosek, CSDP |
| Nonlinear programs | SNOPT, IPOPT, NLopt |
| Mixed-integer programs | Gurobi, Mosek |
| Sums-of-squares programs | Polynomial positivity constraints reduced to semidefinite programs |

Availability depends on the install. Drake's binary releases include a precompiled SNOPT, while commercial solvers such as Gurobi and Mosek need their own licenses. [mit](https://drake.mit.edu/release_notes/v1.52.0.html)

#### Planning and Control Building Blocks

| Capability | Description |
| --- | --- |
| **Inverse kinematics** | `InverseKinematics` builds a nonlinear program with position, orientation, collision-distance, and joint-limit constraints. |
| **Differential IK** | A per-step QP that tracks a desired end-effector twist subject to velocity limits, approximately $\min_v \lVert J(q)\,v - V_{\text{des}} \rVert^2$ subject to limits. |
| **Inverse dynamics control** | Joint-space controllers that cancel modeled dynamics using the plant. |
| **LQR and finite-horizon LQR** | Riccati-based feedback, $u = -K x$ with $K = R^{-1}B^\top S$ where $S$ solves the algebraic Riccati equation. |
| **Trajectory optimization** | Direct transcription, direct collocation, and kinematic (spline-based) trajectory optimization. |
| **Collision-free planning** | Convex free-space decomposition (IRIS) and graphs of convex sets for planning through those regions. |
| **Stability analysis** | Lyapunov and sums-of-squares tools for region-of-attraction estimates on polynomial systems. |

#### Visualization and Debugging

- **Meshcat** is a browser-based 3D viewer started with `StartMeshcat()`. It also supports sliders, buttons, and recording to a replayable animation.
- `diagram.GetGraphvizString()` or `pydrake.systems.drawing.plot_system_graphviz` renders the diagram's block structure, which is useful for documentation and debugging connectivity.
- `LogVectorOutput(port, builder)` adds a logger to any vector-valued output port.
- Since v1.56.0 Drake ships a `drake/version.h` header with `DRAKE_VERSION_STRING` and `DRAKE_VERSION_AT_LEAST` macros, which help downstream C++ code adapt across versions. [mit](https://drake.mit.edu/release_notes/v1.56.0.html)

### Installation and Environment

#### Python wheels

```bash
python3 -m venv drake-env
source drake-env/bin/activate
pip install drake
python -c "import pydrake; print(pydrake.__file__)"
```

Supported Python versions track the project's published minimums; v1.52.0 raised the supported minimum Python version to 3.12. Confirm on the installation page for your platform. [mit](https://drake.mit.edu/release_notes/v1.52.0.html)

#### Binary packages (C++ or Python)

Stable binary tarballs are attached to the GitHub release page, with separate builds for Ubuntu 24.04, Ubuntu 26.04, and macOS on Apple silicon. Debian packages (`drake-dev`) are also attached to each release and installed with `apt-get install --no-install-recommends ./drake-dev.deb`. The older drake-apt repository is deprecated and will continue to receive stable Ubuntu 24.04 releases only until March 2028. [Drake: Installation via Direct Download - MIT +2](https://drake.mit.edu/from_binary.html)

```bash
# Example: install the .deb for the running Ubuntu release (adjust the version)
wget -O drake-dev.deb "https://github.com/RobotLocomotion/drake/releases/download/v1.57.0/drake-dev_1.57.0-1_amd64-noble.deb"
sudo apt-get install --no-install-recommends ./drake-dev.deb
```

#### Building from source

Drake can be built with Bazel or CMake. Current minimum toolchain requirements as of v1.52.0 include C++23, GCC 13 or Clang 20, CMake 3.20, and Ubuntu 24.04. Docker images are no longer published after 2026-06-01, so pin a specific release or wheel in your own container build. [mit](https://drake.mit.edu/release_notes/v1.52.0.html)

#### Using Drake from a C++ CMake project

```cmake
cmake_minimum_required(VERSION 3.20)
project(drake_demo CXX)
set(CMAKE_CXX_STANDARD 23)

find_package(drake CONFIG REQUIRED)   # set CMAKE_PREFIX_PATH to the Drake install prefix

add_executable(pendulum_sim pendulum_sim.cc)
target_link_libraries(pendulum_sim drake::drake)
```

```cpp
#include <drake/geometry/scene_graph.h>
#include <drake/multibody/parsing/parser.h>
#include <drake/multibody/plant/multibody_plant.h>
#include <drake/systems/analysis/simulator.h>
#include <drake/systems/framework/diagram_builder.h>

int main() {
  using namespace drake;
  systems::DiagramBuilder<double> builder;
  auto [plant, scene_graph] =
      multibody::AddMultibodyPlantSceneGraph(&builder, 1e-3);
  multibody::Parser parser(&plant);
  parser.AddModels("pendulum.urdf");
  plant.WeldFrames(plant.world_frame(), plant.GetFrameByName("base"));
  plant.Finalize();

  auto diagram = builder.Build();
  systems::Simulator<double> simulator(*diagram);
  simulator.AdvanceTo(2.0);
  return 0;
}
```

Pin the Drake version in both your build configuration and your CI. Drake follows a published stability policy, but deprecations land every month.

### Worked Examples (Python)

#### Example 1: Pendulum with a PID controller and logging

**Example**

```python
import numpy as np
from pydrake.all import (
    AddMultibodyPlantSceneGraph, ConstantVectorSource, DiagramBuilder,
    LogVectorOutput, MeshcatVisualizer, Parser, PidController, Simulator,
    StartMeshcat,
)

PENDULUM_URDF = """
<robot name="pendulum">
  <link name="base"/>
  <link name="arm">
    <inertial>
      <origin xyz="0 0 -0.5"/>
      <mass value="1.0"/>
      <inertia ixx="0.083" ixy="0" ixz="0" iyy="0.083" iyz="0" izz="0.001"/>
    </inertial>
    <visual>
      <origin xyz="0 0 -0.5"/>
      <geometry><cylinder length="1.0" radius="0.02"/></geometry>
      <material name="blue"><color rgba="0.2 0.4 0.8 1"/></material>
    </visual>
  </link>
  <joint name="pivot" type="continuous">
    <parent link="base"/>
    <child link="arm"/>
    <axis xyz="0 1 0"/>
  </joint>
</robot>
"""

meshcat = StartMeshcat()
builder = DiagramBuilder()
plant, scene_graph = AddMultibodyPlantSceneGraph(builder, time_step=1e-3)
Parser(plant).AddModelsFromString(PENDULUM_URDF, "urdf")
plant.WeldFrames(plant.world_frame(), plant.GetFrameByName("base"))
plant.AddJointActuator("pivot_actuator", plant.GetJointByName("pivot"))
plant.Finalize()

pid = builder.AddSystem(PidController(kp=[30.0], ki=[0.0], kd=[5.0]))
target = builder.AddSystem(ConstantVectorSource(np.array([np.pi / 2, 0.0])))

builder.Connect(plant.get_state_output_port(), pid.get_input_port_estimated_state())
builder.Connect(target.get_output_port(), pid.get_input_port_desired_state())
builder.Connect(pid.get_output_port_control(), plant.get_actuation_input_port())

logger = LogVectorOutput(plant.get_state_output_port(), builder)
MeshcatVisualizer.AddToBuilder(builder, scene_graph, meshcat)
diagram = builder.Build()

simulator = Simulator(diagram)
context = simulator.get_mutable_context()
plant_context = plant.GetMyMutableContextFromRoot(context)
plant.SetPositions(plant_context, [0.0])        # start hanging down
simulator.set_target_realtime_rate(1.0)
simulator.AdvanceTo(5.0)

log = logger.FindLog(simulator.get_context())
print("final [angle, velocity]:", log.data()[:, -1])
```

**Output**



```
final [angle, velocity]: [1.41 0.00]   (approximate)
```

The arm settles near 1.41 rad rather than $\pi/2 \approx 1.571$ rad. With no integral term, the PD loop must balance the gravity torque, so the steady-state error satisfies $k_p(\pi/2 - \theta) = m g \ell \sin\theta$ with $m g \ell \approx 4.9\ \text{N·m}$. This is the standard motivation for gravity compensation, integral action, or an inverse-dynamics controller that uses the plant model.

#### Example 2: Writing a custom `LeafSystem`

**Example**

```python
import numpy as np
from pydrake.all import LeafSystem

class SaturatedGain(LeafSystem):
    """Stateless, direct-feedthrough component: u = clip(k * e, -limit, limit)."""
    def __init__(self, k, limit):
        super().__init__()
        self._k, self._limit = k, limit
        self.DeclareVectorInputPort("error", 1)
        self.DeclareVectorOutputPort("u", 1, self._calc_u)

    def _calc_u(self, context, output):
        e = self.get_input_port(0).Eval(context)
        output.SetFromVector(np.clip(self._k * e, -self._limit, self._limit))


class DiscreteIntegrator(LeafSystem):
    """Stateful component: y[n+1] = y[n] + dt * x[n], updated periodically."""
    def __init__(self, dt):
        super().__init__()
        self._dt = dt
        self.DeclareVectorInputPort("x", 1)
        state = self.DeclareDiscreteState(1)
        self.DeclarePeriodicDiscreteUpdateEvent(dt, 0.0, self._update)
        self.DeclareStateOutputPort("y", state)

    def _update(self, context, discrete_state):
        x = self.get_input_port(0).Eval(context)
        y = context.get_discrete_state(0).get_value()
        discrete_state.set_value(0, y + self._dt * x)
```

Design notes:

- Declare ports and state in the constructor. Never store simulation state in Python attributes, because a `Context` clone would not copy it and results would become inconsistent.
- Keep output calculations free of side effects. Drake may evaluate them in any order and cache results.
- Python callbacks run in the interpreter, so heavy per-step computation belongs in C++ if you need speed.

#### Example 3: A quadratic program

**Example**

```python
import numpy as np
from pydrake.all import MathematicalProgram, Solve

prog = MathematicalProgram()
x = prog.NewContinuousVariables(2, "x")
prog.AddLinearConstraint(x[0] + 2 * x[1] >= 1)
prog.AddQuadraticCost(np.eye(2), np.zeros(2), x)     # 0.5 * x' Q x + b' x

result = Solve(prog)
print(result.is_success(), result.GetSolution(x))
```

**Output**



```
True [0.2 0.4]   (approximate)
```

The closed-form answer is $x = a/\lVert a\rVert^2$ with $a = (1, 2)$, giving $(0.2, 0.4)$. `Solve` selects an installed solver automatically, and `result.get_solver_id()` reports which one ran.

#### Example 4: Trajectory optimization for a double integrator

**Example**

```python
import numpy as np
from pydrake.systems.primitives import LinearSystem
from pydrake.planning import DirectCollocation      # import path is version-dependent
from pydrake.all import Solve

A = np.array([[0.0, 1.0], [0.0, 0.0]])
B = np.array([[0.0], [1.0]])
system = LinearSystem(A, B, np.eye(2), np.zeros((2, 1)))
context = system.CreateDefaultContext()

dircol = DirectCollocation(system, context, num_time_samples=21,
                           minimum_time_step=0.05, maximum_time_step=0.2)
dircol.AddEqualTimeIntervalsConstraints()
dircol.AddBoundingBoxConstraint([0.0, 0.0], [0.0, 0.0], dircol.initial_state())
dircol.AddBoundingBoxConstraint([1.0, 0.0], [1.0, 0.0], dircol.final_state())
dircol.AddRunningCost(dircol.input()[0] ** 2)

result = Solve(dircol)
x_traj = dircol.ReconstructStateTrajectory(result)
u_traj = dircol.ReconstructInputTrajectory(result)
print(result.is_success(), x_traj.end_time())
```

The solver finds a minimum-effort input that moves the double integrator from position 0 to position 1 at rest. Direct collocation enforces the dynamics at collocation points using the system's own `AutoDiffXd` conversion, so no hand-derived gradients are required. For real robots, the same pattern applies with a `MultibodyPlant` as the system.

#### Example 5: Inverse kinematics fragment

**Example**

```python
from pydrake.multibody.inverse_kinematics import InverseKinematics
from pydrake.all import Solve
import numpy as np

ik = InverseKinematics(plant, plant_context)
target = np.array([0.5, 0.0, 0.4])
ee = plant.GetFrameByName("iiwa_link_7")
ik.AddPositionConstraint(
    frameB=ee, p_BQ=np.zeros(3),
    frameA=plant.world_frame(),
    p_AQ_lower=target - 1e-3, p_AQ_upper=target + 1e-3)
ik.AddMinimumDistanceLowerBoundConstraint(0.01, 0.1)   # older name: AddMinimumDistanceConstraint

ik.get_mutable_prog().SetInitialGuess(ik.q(), q_guess)
result = Solve(ik.prog())
q_sol = result.GetSolution(ik.q()) if result.is_success() else None
```

Inverse kinematics is a nonconvex problem, so always supply a reasonable initial guess, check `is_success()`, and consider multiple restarts.

#### Example 6: Configuring contact and simulation

**Example**

```python
from pydrake.all import (
    AddMultibodyPlant, MultibodyPlantConfig, Simulator, SimulatorConfig,
    ApplySimulatorConfig,
)

plant_config = MultibodyPlantConfig(
    time_step=1e-3,
    contact_model="hydroelastic_with_fallback",
    discrete_contact_approximation="sap")            # option names are version-dependent
plant, scene_graph = AddMultibodyPlant(plant_config, builder)

# ... build and finalize the diagram ...
simulator = Simulator(diagram)
ApplySimulatorConfig(simulator, SimulatorConfig(
    max_step_size=1e-3, target_realtime_rate=1.0))
```

Config structures like these are serializable to YAML, which makes simulation setups reproducible and easy to diff in version control.

### Integrating Drake into a Robot Systems Architecture

```mermaid
flowchart LR
    subgraph Offline["Offline or planning tier"]
        PL["Planner: IRIS, GCS, trajectory optimization"] --> TR["Trajectory: PiecewisePolynomial"]
    end
    subgraph Online["Online control tier: one Drake Diagram"]
        TR --> TS["TrajectorySource"]
        TS --> CT["Model-based controller"]
        CT --> IF["Hardware or simulation interface systems"]
        IF --> CT
    end
    IF <-->|"LCM or vendor driver"| HW["Robot hardware"]
    IF <-->|"direct port connection"| SIM["MultibodyPlant and SceneGraph"]
    CT --> LG["Loggers and Meshcat"]
```

#### Pattern 1: One diagram, two backends

Build the controller portion of the diagram once. Swap the backend:

- **Simulation:** connect the controller to `MultibodyPlant` and `SceneGraph`.
- **Hardware:** connect the controller to interface systems that read joint state and write commands through a robot driver.

The controller never knows which backend is attached. This keeps simulation and hardware paths identical and is the main architectural benefit of the component model.

#### Pattern 2: Planning tier and execution tier

Planners (IRIS, graphs of convex sets, trajectory optimization) are computationally heavy and nondeterministic in runtime, so run them outside the control loop. They produce trajectory objects. A lightweight trajectory-following system inside the control diagram evaluates those trajectories at each control step.

#### Pattern 3: Messaging boundary using LCM

LCM (Lightweight Communications and Marshalling) is a publish/subscribe library with generated message types, commonly using UDP multicast. Drake historically relies on LCM for inter-process communication with drivers and visualizers, and provides `LcmPublisherSystem` and `LcmSubscriberSystem` that wrap LCM channels as ordinary Drake systems. This lets a diagram publish its outputs and consume external inputs without changing the controller code.

```python
# Sketch: publish a signal and subscribe to a command channel (names illustrative)
from pydrake.lcm import DrakeLcm
from pydrake.systems.lcm import LcmPublisherSystem, LcmSubscriberSystem
from pydrake.all import lcmt_drake_signal   # message availability is version-dependent

lcm = DrakeLcm()
pub = builder.AddSystem(LcmPublisherSystem.Make("STATE", lcmt_drake_signal, lcm, 0.01))
sub = builder.AddSystem(LcmSubscriberSystem.Make("COMMAND", lcmt_drake_signal, lcm))
```

#### Pattern 4: Drake inside a ROS 2 node

A common arrangement keeps ROS 2 as the system-wide middleware and uses Drake as a library:

1. A ROS 2 node loads the robot description and builds a Drake diagram.
2. It receives goals on ROS 2 topics or actions, calls Drake for IK, collision checking, and trajectory optimization, and publishes joint trajectories.
3. Controllers on the robot (for example a ROS 2 control stack) execute them.

Bridging packages exist that expose Drake systems as ROS 2 publishers and subscribers; their maturity and API stability should be evaluated per project [Unverified].

#### Pattern 5: Real-time boundaries

Drake is not a hard-real-time framework. It allocates memory during normal operation, Python callbacks add interpreter latency, and the `Simulator` has no deadline guarantees. Practical guidance:

- Keep hard-real-time inner loops (kHz torque or current control) in a dedicated real-time component or on the drive firmware.
- Run Drake-based controllers at rates your measured latency distribution supports, typically tens to hundreds of hertz for manipulation. Measure worst-case jitter on target hardware.
- Prefer C++ over Python for the deployed control path.

#### Pattern 6: Reproducibility and CI

- Pin the Drake wheel or package version and the model repository revision.
- Run headless simulation tests in CI with fixed random seeds and fixed time steps.
- Add regression tests for invariants: energy conservation in frictionless cases, symmetry of the mass matrix, gradient correctness (compare `AutoDiffXd` derivatives with finite differences), and controller tracking error bounds.
- Use configuration files (YAML) for scenes and simulation settings so changes are reviewable.

### Other Model-Based Toolkits

#### Pinocchio

Pinocchio is a rigid-body dynamics library (originating at LAAS-CNRS and Inria) built on spatial-algebra algorithms, with analytical derivatives of the main dynamics algorithms. It is widely used as the model layer for optimal-control and whole-body-control tools.

**Example**

```python
import numpy as np
import pinocchio as pin

model = pin.buildSampleModelManipulator()
data = model.createData()

q = pin.randomConfiguration(model)
v = np.zeros(model.nv)
a = np.zeros(model.nv)

tau = pin.rnea(model, data, q, v, a)        # inverse dynamics (gravity torques here)
M = pin.crba(model, data, q)                # mass matrix, upper triangle filled
M = np.triu(M) + np.triu(M, 1).T            # symmetrize
print(tau.shape, M.shape)
```

Pinocchio provides algorithms, not a scene or simulation loop. Pair it with a simulator, a controller framework, and a solver stack.

#### MuJoCo and MJX

MuJoCo is a physics engine with a convex-optimization-based soft contact model and an XML model format (MJCF). MJX is its JAX-based variant for accelerator-friendly batched simulation, mainly used for reinforcement learning and sampling-based control.

**Example**

```python
import mujoco

xml = """
<mujoco>
  <worldbody>
    <body pos="0 0 1">
      <joint name="hinge" type="hinge" axis="0 1 0"/>
      <geom type="capsule" fromto="0 0 0 0 0 -0.5" size="0.02" mass="1"/>
    </body>
  </worldbody>
</mujoco>
"""
model = mujoco.MjModel.from_xml_string(xml)
data = mujoco.MjData(model)
for _ in range(1000):
    mujoco.mj_step(model, data)
print(data.qpos)
```

#### Simulink and Simscape Multibody

Simulink provides a graphical causal block-diagram environment. Simscape Multibody adds physical-network modeling of rigid-body systems, and code-generation products can produce C or C++ for deployment. It is a commercial toolchain, attractive when organizations need certified workflows, automatic code generation, and integration with other MathWorks products. The trade-off is licensing cost and less flexibility for custom optimization-heavy research algorithms.

#### Modelica and FMI

Modelica is an equation-based, acausal modeling language implemented by tools such as OpenModelica and Dymola. It excels at multi-physics plants (motors, power electronics, hydraulics, thermal models). The **Functional Mock-up Interface (FMI)** standard packages models as Functional Mock-up Units (FMUs) for model exchange or co-simulation, so a Modelica actuator model can be embedded in a rigid-body simulation or a larger system model. Time-step coupling between FMUs and a multibody simulator affects accuracy and stability, so test co-simulation step sizes explicitly.

#### Gazebo, Isaac Sim, and Bullet

Simulators that bundle physics, rendering, and sensor models. They emphasize scene authoring and sensor simulation (cameras, lidar, depth) and large-scale parallel simulation (for example GPU-based environments for learning). They offer less built-in support for analysis, formal verification, and optimization-based design than Drake.

#### Optimal-control and MPC toolkits

| Toolkit | Focus |
| --- | --- |
| CasADi | Symbolic and algorithmic differentiation with interfaces to NLP solvers; used to prototype and deploy optimal-control problems |
| acados | Embedded-oriented nonlinear MPC with fast structure-exploiting solvers and C code generation |
| Crocoddyl | Differential dynamic programming and related solvers, built on Pinocchio dynamics |
| OCS2 | Optimal control for switched systems, with ROS integration |

#### Kinematics libraries and planning stacks

KDL and RBDL are older, lightweight kinematics and dynamics libraries. MoveIt 2 builds motion planning pipelines on robot description files within ROS 2. These are well suited to conventional pick-and-place pipelines, but they do not offer Drake's integrated optimization-and-analysis stack.

### Choosing a Toolkit

| Requirement | Good fits | Reason |
| --- | --- | --- |
| Optimization-based planning and control with exact gradients through simulation | Drake | `AutoDiffXd` scalar conversion and tight `MathematicalProgram` integration |
| Formal-ish analysis (Lyapunov, SOS, convex free-space decomposition) | Drake | Built-in tools |
| Fast analytic derivatives for whole-body MPC | Pinocchio with Crocoddyl or CasADi | Specialized algorithm library |
| Massive parallel simulation for learning | MJX, Isaac Sim and Isaac Lab, other GPU engines | Batched throughput |
| Multi-domain plant models (electrical, thermal, hydraulic) | Modelica or Simscape | Acausal, equation-based modeling |
| Certified code generation and enterprise toolchain | Simulink and its code generators | Mature workflows |
| System-wide messaging and lifecycle management | ROS 2 or LCM, with Drake or others as libraries | Different layer |

These toolkits are complementary. A frequent combination is a ROS 2 or LCM messaging backbone, Drake or Pinocchio as the model and planning layer, a physics engine for large-scale or sensor-rich simulation, and Modelica or FMUs for actuator and power-system models.

### Interoperability Practices

- **Share one robot description.** Keep a single URDF or SDFormat source and generate other formats from it. Differences in inertia conventions, joint-limit semantics, and collision geometry between tools are a frequent source of discrepancies.
- **Validate across tools.** Compare forward dynamics, mass matrices, and Jacobians for sampled configurations between toolkits. Agreement to numerical tolerance builds trust in the shared model.
- **Wrap with adapters.** Write thin adapter classes that convert between each tool's state vector and joint ordering. Document the ordering, the quaternion convention (scalar-first versus scalar-last), and the units.
- **Isolate tool-specific types at module boundaries.** The rest of the application should depend on a small internal interface (for example `compute_ik(target) -> q`), not on a specific toolkit's classes.

### Common Pitfalls

| Pitfall | Cause | Mitigation |
| --- | --- | --- |
| Errors about unfinalized plants | Using the plant before `Finalize()` | Finalize after all bodies, joints, and actuators are added |
| Wrong or stale values | Reading a subsystem with the wrong context | Obtain subsystem contexts from the root context (`GetMyContextFromRoot`) |
| Port-size mismatch on `Connect` | Plant states include quaternion coordinates, or unactuated joints change actuation size | Check `num_positions()`, `num_velocities()`, and `num_actuated_dofs()` |
| Unstable or exploding simulation | Zero or invalid inertias, large time steps, stiff contact | Validate inertias, shrink the time step, review contact parameters |
| Slow simulation | `AutoDiffXd` conversion, hydroelastic contact, Python callbacks | Profile, simulate in `double`, reduce geometry complexity, move hot loops to C++ |
| Planner returns infeasible or poor solutions | Nonconvex programs, bad initial guesses | Provide good seeds, relax constraints, use convex formulations where possible |
| Breakage after upgrades | Monthly releases with deprecations and platform-support changes | Pin versions, read release notes, and use `DRAKE_VERSION_AT_LEAST` in C++ |
| Deployment surprises | Assuming real-time determinism | Measure latency and jitter on target hardware, keep hard real-time loops outside Drake |

Drake is a research-grade toolbox and is not certified for safety-critical use. Any robot using Drake-based control needs independent safety layers (e-stops, torque and velocity limiters, watchdogs).

**Conclusion**

Model-based toolkits turn an explicit physical model into the common substrate for simulation, analysis, planning, and control. Drake is a distinctive member of this family because it unifies a hierarchical component model (Systems and Diagrams with explicit ports and external contexts), multibody dynamics with contact, geometry, and a general optimization front end, all differentiable through its scalar-type system. From an architectural viewpoint, its best use is as the modeling, planning, and controller-design layer, wired to hardware or middleware through well-defined interface systems, while hard-real-time loops, system-wide messaging, and certification-oriented workflows remain with specialized tools. Selecting among Drake, Pinocchio, MuJoCo, Simulink, Modelica, and optimal-control toolkits is largely a matter of matching the abstraction (block diagram, algorithm library, physics engine, acausal equations, or optimal-control solver) to the problem and combining tools through shared model formats and thin adapters.

**Related Topics**

- Drake Systems framework internals: caching, dependency tickets, events, and witness functions
- Contact modeling: point contact, hydroelastic contact, and convex contact solvers
- Differentiable simulation and gradient-based system identification
- Graphs of convex sets and IRIS for motion planning
- Sums-of-squares verification and region-of-attraction estimation
- Model predictive control with CasADi, acados, Crocoddyl, and OCS2
- Pinocchio algorithms: RNEA, CRBA, ABA, and analytical derivatives
- Physics engine comparisons for learning-based control (MuJoCo, MJX, Isaac Lab)
- Modelica, FMI, and co-simulation of multi-domain plants
- Robot description formats: URDF, SDFormat, MJCF, and model directives
- Integrating Drake with ROS 2 and LCM-based systems
- Hardware-in-the-loop testing and digital-twin architectures
- Real-time Linux and execution-time analysis for model-based controllers