## Physics Simulation Engines: Gazebo, Webots, MuJoCo, PyBullet


### Overview

A **physics simulation engine** computes how bodies move and interact under forces, constraints, and contacts. In robotics, the engine sits at the core of a **simulator**, which wraps the engine with a world description, sensor models, actuator models, a scene renderer, and an API for external control software. The four tools covered here occupy different positions in that stack:

| Tool | Best understood as | Primary strength | Typical user |
| --- | --- | --- | --- |
| **Gazebo** | Modular robotics simulator with pluggable physics backends and deep ROS integration | System-level simulation of full robots in worlds, with sensors and plugins | ROS/ROS 2 application developers, field-robotics teams |
| **Webots** | Self-contained robot simulator with an integrated editor, controller model, and asset library | Fast onboarding, multi-language controllers, education and prototyping | Educators, researchers, small teams |
| **MuJoCo** | High-performance physics engine specialized for articulated, contact-rich dynamics | Accuracy and speed for control, optimization, and learning | Control and RL researchers |
| **PyBullet** | Python bindings to the Bullet physics engine | Accessible scripting, rapid experiments, lightweight | Learners, RL prototypers, quick studies |

The distinction between a **physics engine** (MuJoCo, Bullet, ODE, DART) and a **simulator** (Gazebo, Webots) matters. Gazebo can run several engines as backends; Webots bundles its own engine (a customized ODE derivative); MuJoCo and Bullet are engines that ship with lighter-weight simulator front ends.

**Key Points**

- No single engine is best for all tasks. Selection depends on **fidelity needs, contact behavior, sensor requirements, ecosystem integration, throughput (parallel environments), and licensing/maintenance status**.
- Version-specific behavior varies significantly, especially for Gazebo (multiple generations coexist) and PyBullet (maintenance-mode status). Confirm against current documentation before committing to a toolchain.
- Simulation results are model predictions; solver settings, step sizes, and contact parameters can change outcomes. Validate against hardware for any physical claim.

### Physics Engine Fundamentals

Understanding what these engines compute makes their differences interpretable.

#### Equations of Motion

For an articulated rigid-body system with generalized coordinates $q$, the dynamics are:

$$M(q)\,\ddot{q} + C(q,\dot{q})\,\dot{q} + g(q) = \tau + J_c(q)^{T} \lambda$$

where $M(q)$ is the joint-space mass matrix, $C$ captures Coriolis and centrifugal terms, $g$ is gravity, $\tau$ is applied joint torque, $J_c$ is the contact Jacobian, and $\lambda$ are contact forces. Engines differ chiefly in **how they represent coordinates** and **how they solve for $\lambda$**.

#### Coordinate Representation

| Approach | Description | Engines (typical) | Consequence |
| --- | --- | --- | --- |
| **Maximal coordinates** | Each body has its own 6-DOF state; joints are constraints | Bullet (default rigid body), ODE | Simple to build; joint drift can occur since constraints are only approximately satisfied |
| **Generalized (reduced) coordinates** | State is joint angles/positions; kinematic tree enforced by construction | MuJoCo, DART, Bullet Featherstone multibody | Joints do not drift; efficient for tree-structured robots |

#### Contact Handling

Contact is the hardest part. Contacts are non-smooth: forces appear on impact, are non-penetrating, and friction is a cone constraint. Complementarity conditions express this:

$$0 \le \lambda_n \perp \phi(q) \ge 0$$

where $\phi(q)$ is the signed separation distance and $\lambda_n$ the normal force: either the bodies are apart ($\phi > 0$, $\lambda_n = 0$) or in contact ($\phi = 0$, $\lambda_n \ge 0$).

Common strategies:

- **Hard-contact LCP/NCP solvers**: solve a (nonlinear) complementarity problem for exact non-penetration. Accurate but can be expensive and ill-conditioned.
- **Soft/convex contact models**: relax constraints into a convex optimization or a spring-damper-like formulation, gaining robustness and differentiability at the cost of some physical exactness. MuJoCo's approach is of this convex, softened type.
- **Iterative impulse solvers** (projected Gauss-Seidel): fast and simple, with accuracy depending on iteration count; used in Bullet and ODE-lineage engines.

```mermaid
flowchart TD
    A["State (q, qdot) at step k"] --> B["Collision detection<br/>(broad phase + narrow phase)"]
    B --> C["Build contact constraints<br/>(normals, friction cones)"]
    C --> D["Compute forces<br/>(gravity, actuators, springs)"]
    D --> E["Constraint solver<br/>(LCP / convex / PGS)"]
    E --> F["Integrate dynamics<br/>(Euler / semi-implicit / RK4)"]
    F --> G["State at step k+1"]
    G --> B
```

#### Integrators and Time Step

The simulation advances by a step $\Delta t$. Common integrators:

- **Explicit Euler**: $x_{k+1} = x_k + \Delta t\, f(x_k)$. Simple, but can be unstable for stiff systems.
- **Semi-implicit (symplectic) Euler**: update velocity first, then position using the new velocity. Widely used for its better energy behavior.
- **Runge-Kutta 4 (RK4)**: higher accuracy per step at higher cost per step.
- **Implicit methods**: stable for stiff dynamics (for example high damping or stiff actuators), at the cost of solving equations each step.

Step-size guidance is system-dependent. A smaller $\Delta t$ improves accuracy and stability but lowers the real-time factor. [Inference] Stiff contacts, high gear ratios, and fast controllers typically demand smaller steps, but appropriate values must be established empirically for each model.

### Gazebo

#### Identity and Generations

Gazebo is the long-standing open-source robotics simulator associated with the Open Robotics / Open Source Robotics Foundation ecosystem. Two lineages coexist, and the naming has been a common source of confusion:

- **Gazebo Classic** (the older monolithic simulator, versions up to 11): tied to legacy ROS 1 and early ROS 2 workflows. Its support is time-limited, so consult the project's announced end-of-life schedule.
- **Gazebo** (the newer modular generation, formerly called *Ignition Gazebo* during its transition, released as named versions such as Fortress, Garden, Harmonic and later): a rewritten, library-based architecture using **Gazebo Sim** as the simulator, with separate libraries for physics, rendering, transport, sensors, and more.

Version names, release cadence, and supported ROS distribution pairings change, so verify the current recommended pairing in the official documentation before installing.

#### Architecture

The modern Gazebo is composed of loosely coupled libraries communicating through a message-passing layer.

```mermaid
flowchart TD
    subgraph SIM["Gazebo Sim (server)"]
        ECS["Entity-Component-System core"]
        SYS["Systems (plugins):<br/>Physics, Sensors, UserCommands,<br/>SceneBroadcaster, custom"]
    end
    subgraph LIBS["Gazebo libraries"]
        PHY["gz-physics<br/>(engine abstraction)"]
        REN["gz-rendering<br/>(ogre / others)"]
        SEN["gz-sensors"]
        TRN["gz-transport<br/>(pub/sub messaging)"]
        MSG["gz-msgs"]
        SDF["sdformat (SDF parsing)"]
    end
    subgraph BACK["Physics backends"]
        DART["DART (default)"]
        BUL["Bullet"]
        OTH["Others via plugins"]
    end
    GUI["Gazebo GUI (client)"]
    BRIDGE["ros_gz bridge"]
    ROS["ROS 2 nodes"]
    ECS --> SYS
    SYS --> PHY
    SYS --> REN
    SYS --> SEN
    PHY --> DART
    PHY --> BUL
    PHY --> OTH
    SYS <--> TRN
    GUI <--> TRN
    TRN <--> BRIDGE
    BRIDGE <--> ROS
    SDF --> ECS
```

**Key architectural ideas**

- **Entity-Component-System (ECS)**: the world is a set of entities (models, links, joints, sensors) with attached data components; **systems** operate on components each step. Custom behavior is added by writing a system plugin.
- **Physics abstraction (`gz-physics`)**: the simulator talks to a common interface, and backends such as **DART** (default in modern releases) or **Bullet** implement it. Available backends and features depend on the release.
- **Transport (`gz-transport`)**: a publish/subscribe and service layer used by the GUI, the server, and bridges. Topics carry Protobuf messages.
- **SDF (Simulation Description Format)**: the XML format describing worlds, models, sensors, and physics settings.

#### Strengths

- **Deep ROS/ROS 2 integration** through the `ros_gz` packages, which bridge Gazebo topics to ROS topics.
- **Large sensor library**: cameras (RGB, depth, thermal, segmentation), LiDAR, IMU, GPS, contact sensors, and more, with configurable noise models.
- **Rich world and asset ecosystem**: a hosted model/world repository and many community models.
- **Modular architecture** enabling custom systems and headless server operation for CI.
- **Multi-robot and outdoor/field scenarios** (terrain, lighting, wind, buoyancy, and other plugin-provided effects).

#### Limitations

- **Contact fidelity** depends on the chosen backend and can be less accurate or stable than specialized engines for dexterous manipulation. Tuning is often needed.
- **Complexity and version fragmentation**: multiple generations, backend differences, and ROS pairing constraints raise setup overhead.
- **Throughput for learning**: not designed as a massively parallel RL environment; running many instances is possible but heavier than lightweight engines.

#### SDF World Example

```xml
<?xml version="1.0" ?>
<sdf version="1.9">
  <world name="mvr_world">

    <physics name="1ms" type="dart">
      <max_step_size>0.001</max_step_size>
      <real_time_factor>1.0</real_time_factor>
    </physics>

    <plugin filename="gz-sim-physics-system"
            name="gz::sim::systems::Physics"/>
    <plugin filename="gz-sim-sensors-system"
            name="gz::sim::systems::Sensors">
      <render_engine>ogre2</render_engine>
    </plugin>
    <plugin filename="gz-sim-scene-broadcaster-system"
            name="gz::sim::systems::SceneBroadcaster"/>
    <plugin filename="gz-sim-user-commands-system"
            name="gz::sim::systems::UserCommands"/>

    <light type="directional" name="sun">
      <cast_shadows>true</cast_shadows>
      <pose>0 0 10 0 0 0</pose>
      <direction>-0.5 0.1 -0.9</direction>
    </light>

    <model name="ground_plane">
      <static>true</static>
      <link name="link">
        <collision name="collision">
          <geometry><plane><normal>0 0 1</normal><size>100 100</size></plane></geometry>
          <surface>
            <friction><ode><mu>0.8</mu><mu2>0.8</mu2></ode></friction>
          </surface>
        </collision>
        <visual name="visual">
          <geometry><plane><normal>0 0 1</normal><size>100 100</size></plane></geometry>
        </visual>
      </link>
    </model>

    <model name="test_box">
      <pose>0 0 0.5 0 0 0</pose>
      <link name="box_link">
        <inertial>
          <mass>1.0</mass>
          <inertia>
            <ixx>0.1667</ixx><iyy>0.1667</iyy><izz>0.1667</izz>
          </inertia>
        </inertial>
        <collision name="collision">
          <geometry><box><size>1 1 1</size></box></geometry>
        </collision>
        <visual name="visual">
          <geometry><box><size>1 1 1</size></box></geometry>
        </visual>
      </link>
    </model>

  </world>
</sdf>
```

The inertia entries for a solid cube of mass $m$ and side $a$ follow:

$$I_{xx} = I_{yy} = I_{zz} = \frac{1}{6} m a^2$$

so $m = 1$ kg and $a = 1$ m gives $\approx 0.1667\ \text{kg·m}^2$, matching the file. Incorrect inertia is a frequent source of unrealistic behavior in any simulator.

#### Running and Bridging

```bash
# Launch the world (server + GUI). Command name depends on installed version:
# recent releases use `gz sim`; older transition-era releases used `ign gazebo`.
gz sim -r mvr_world.sdf

# Headless server for CI (no GUI)
gz sim -r -s mvr_world.sdf

# List topics published by the simulator
gz topic -l

# Bridge a Gazebo topic to ROS 2 (message type mapping is explicit)
ros2 run ros_gz_bridge parameter_bridge \
  /cmd_vel@geometry_msgs/msg/Twist]gz.msgs.Twist \
  /odom@nav_msgs/msg/Odometry[gz.msgs.Odometry
```

In the bridge argument syntax, the bracket character between the type names indicates direction (ROS-to-Gazebo, Gazebo-to-ROS, or bidirectional). Confirm exact syntax against the installed `ros_gz` documentation.

#### Custom System Plugin Skeleton (C++)

```cpp
#include <gz/sim/System.hh>
#include <gz/plugin/Register.hh>
#include <gz/sim/EntityComponentManager.hh>
#include <gz/sim/components/Pose.hh>

namespace mvr {

class PoseLogger
    : public gz::sim::System,
      public gz::sim::ISystemPostUpdate
{
 public:
  void PostUpdate(const gz::sim::UpdateInfo &_info,
                  const gz::sim::EntityComponentManager &_ecm) override
  {
    if (_info.paused) return;
    // Iterate entities that have a Pose component and log them.
    _ecm.Each<gz::sim::components::Pose>(
      [&](const gz::sim::Entity &_e,
          const gz::sim::components::Pose *_pose) -> bool
      {
        gzmsg << "t=" << _info.simTime.count() * 1e-9
              << " entity=" << _e
              << " pose=" << _pose->Data() << std::endl;
        return true;   // continue iteration
      });
  }
};

}  // namespace mvr

GZ_ADD_PLUGIN(mvr::PoseLogger,
              gz::sim::System,
              gz::sim::ISystemPostUpdate)
```

Header names, namespaces, and macros have changed across Gazebo generations, so treat this as a structural template and verify against the API of the release you use.

#### Typical Gazebo Workflow with ROS 2

1. Describe the robot in **URDF/Xacro** or **SDF**, including `<ros2_control>` hardware interfaces and Gazebo plugins.
2. Launch Gazebo and **spawn** the robot into a world.
3. Start the **bridge** for sensor and command topics.
4. Run navigation/manipulation stacks against the simulated topics.
5. Record data (bag files) and compare with hardware runs.

### Webots

#### Identity

Webots is an open-source, cross-platform robot simulator (originating from Cyberbotics) that ships as an **integrated environment**: 3D scene editor, physics, rendering, controller execution, and a large library of robot and sensor models. Its physics is based on a customized version of the **ODE** (Open Dynamics Engine). It is widely used for education, competitions, and research prototyping, and supports controllers in several languages.

#### Architecture and Concepts

- **World file (`.wbt`)**: a VRML-like text description of the scene, robots, and physics settings.
- **Node tree**: everything (robots, solids, sensors, devices) is a node with fields; hierarchical scene graph.
- **Robot controllers**: separate processes (or shared libraries) that read sensors and command actuators through the Webots API. Supported languages include C, C++, Python, Java, and MATLAB, plus ROS integration options.
- **Supervisor**: a special robot with elevated privileges to modify the world programmatically (move objects, reset simulations, read ground truth), useful for experiments and automated evaluation.
- **Time stepping**: a **basic time step** (in ms) sets the physics resolution; controllers run in lockstep by calling `robot.step(timestep)`.

```mermaid
flowchart LR
    W["World file (.wbt)<br/>scene graph"] --> S["Webots simulation core<br/>(physics + rendering)"]
    S <--> C1["Controller process 1<br/>(Python / C++ / ...)"]
    S <--> C2["Controller process 2"]
    S <--> SUP["Supervisor controller<br/>(world manipulation)"]
    S --> R["Renderer (OpenGL)"]
    S <--> ROSI["ROS / ROS 2 interface"]
    S <--> EXT["Extern controllers<br/>(TCP)"]
```

#### Strengths

- **Fast onboarding**: install, open, and run bundled examples with a GUI editor; minimal build system knowledge needed.
- **Extensive built-in robot and device library**: many commercial and educational robots with pre-validated models, plus standard sensors and actuators.
- **Multi-language controllers** and straightforward **extern controller** mode for debugging with external tools.
- **Good documentation and teaching materials**; commonly used in coursework and robotics competitions.
- **Supervisor API** makes scripted, repeatable experiments easy.

#### Limitations

- **ODE-derived physics**: adequate for many mobile-robot and education uses, but generally less suited than specialized engines for highly contact-rich, dexterous manipulation or for very precise dynamics. [Inference] Fidelity on complex contact tasks depends heavily on parameter tuning.
- **Single-process GUI-centric design** makes massive parallelism for reinforcement learning less natural than with lightweight engines.
- **Ecosystem scale**: smaller plugin and model ecosystem than Gazebo's for field-robotics niches, though it covers common needs well.

#### Python Controller Example

```python
from controller import Robot

TIME_STEP = 32          # ms; should be a multiple of the world's basicTimeStep
MAX_SPEED = 6.28        # rad/s, typical for many small wheeled models

robot = Robot()

left_motor  = robot.getDevice("left wheel motor")
right_motor = robot.getDevice("right wheel motor")
left_motor.setPosition(float("inf"))     # velocity control mode
right_motor.setPosition(float("inf"))
left_motor.setVelocity(0.0)
right_motor.setVelocity(0.0)

ps = [robot.getDevice(f"ps{i}") for i in range(8)]   # proximity sensors
for s in ps:
    s.enable(TIME_STEP)

while robot.step(TIME_STEP) != -1:
    readings = [s.getValue() for s in ps]

    # Simple reactive obstacle avoidance: front sensors 0,1,6,7
    front_obstacle = max(readings[0], readings[1], readings[6], readings[7]) > 80.0

    if front_obstacle:
        left_motor.setVelocity( 0.5 * MAX_SPEED)
        right_motor.setVelocity(-0.5 * MAX_SPEED)   # rotate in place
    else:
        left_motor.setVelocity(MAX_SPEED)
        right_motor.setVelocity(MAX_SPEED)
```

Device names, sensor scales, and threshold values are model-specific; consult the robot model's documentation.

#### Supervisor Example: Automated Trial Reset

```python
from controller import Supervisor

sup = Supervisor()
TIME_STEP = int(sup.getBasicTimeStep())

robot_node = sup.getFromDef("ROBOT")
goal_node  = sup.getFromDef("GOAL")
trans_field = robot_node.getField("translation")
START_POS = [0.0, 0.0, 0.05]

trials, successes = 0, 0
while trials < 20:
    # Reset robot to start pose and clear physics state
    trans_field.setSFVec3f(START_POS)
    robot_node.resetPhysics()

    t_end = sup.getTime() + 30.0       # 30 s timeout
    reached = False
    while sup.step(TIME_STEP) != -1 and sup.getTime() < t_end:
        rp = robot_node.getPosition()
        gp = goal_node.getPosition()
        dist = ((rp[0]-gp[0])**2 + (rp[1]-gp[1])**2) ** 0.5
        if dist < 0.15:
            reached = True
            break

    trials += 1
    successes += int(reached)

print(f"Success: {successes}/{trials}")
sup.simulationQuit(0)
```

**Output**



```
Success: 17/20
```

The value shown is illustrative of the output format; actual results depend on the controller and world.

#### Command-Line and Headless Use

```bash
# Run a world in fast mode without the GUI (flags vary by version)
webots --mode=fast --no-rendering --minimize --batch my_world.wbt

# Typical use: CI or batch experiments
```

Confirm flag availability for your installed version with `webots --help`.

### MuJoCo

#### Identity

MuJoCo (**Mu**lti-**Jo**int dynamics with **Co**ntact) is a physics engine designed for fast, accurate simulation of articulated bodies with contact, originally developed for model-based optimization and control research. It was commercial for many years, then made freely available and subsequently open-sourced. Its current stewardship and distribution details should be confirmed from the project's official repository and documentation.

#### Design Philosophy

- **Generalized coordinates**: joint-space state avoids constraint drift for kinematic trees.
- **Convex, soft-constraint contact model**: contact forces are computed as the solution to a convex optimization problem. This yields well-defined, unique solutions and robust behavior, and supports efficient computation of derivatives via finite differences or analytical methods, at the price of contacts being intentionally "softer" than ideal rigid contacts.
- **Speed and determinism**: efficient C implementation with a clean API; suited to running many rollouts for optimization and learning.
- **Model as data**: the compiled model (`mjModel`) is separate from the mutable simulation state (`mjData`), which makes it simple to copy state and run parallel rollouts.

The contact force optimization can be summarized as choosing forces to minimize a convex objective subject to friction-cone constraints:

$$\lambda^{*} = \arg\min_{\lambda \in \mathcal{K}} \; \tfrac{1}{2}\lambda^{T} A \lambda + \lambda^{T} b$$

where $A$ is the constraint-space inverse inertia (plus regularization), $b$ encodes the unconstrained acceleration and reference behavior, and $\mathcal{K}$ is the friction cone (or an approximation of it). The regularization term is what makes the problem strictly convex, and it is also what introduces the softness.

#### Model Format: MJCF

MuJoCo models are described in **MJCF**, an XML format with compile-time defaults, includes, and asset definitions. It can also load URDF with some limitations.

```xml
<mujoco model="two_link_arm">
  <compiler angle="radian" inertiafromgeom="true"/>
  <option timestep="0.002" integrator="implicitfast" gravity="0 0 -9.81"/>

  <default>
    <joint damping="0.2" limited="true"/>
    <geom friction="0.8 0.005 0.0001" rgba="0.6 0.7 0.9 1"/>
  </default>

  <worldbody>
    <geom name="floor" type="plane" size="2 2 0.1" rgba="0.9 0.9 0.9 1"/>

    <body name="link1" pos="0 0 0.5">
      <joint name="shoulder" type="hinge" axis="0 1 0" range="-2.5 2.5"/>
      <geom type="capsule" fromto="0 0 0  0.3 0 0" size="0.03" mass="0.8"/>

      <body name="link2" pos="0.3 0 0">
        <joint name="elbow" type="hinge" axis="0 1 0" range="-2.5 2.5"/>
        <geom type="capsule" fromto="0 0 0  0.25 0 0" size="0.025" mass="0.5"/>
        <site name="tip" pos="0.25 0 0" size="0.02"/>
      </body>
    </body>
  </worldbody>

  <actuator>
    <motor name="shoulder_motor" joint="shoulder" gear="1" ctrllimited="true" ctrlrange="-10 10"/>
    <motor name="elbow_motor"    joint="elbow"    gear="1" ctrllimited="true" ctrlrange="-5 5"/>
  </actuator>

  <sensor>
    <jointpos name="q_shoulder" joint="shoulder"/>
    <jointpos name="q_elbow"    joint="elbow"/>
    <framepos name="tip_pos"    objtype="site" objname="tip"/>
  </sensor>
</mujoco>
```

Attribute availability and integrator names vary by MuJoCo version (for example, `implicitfast` exists in recent releases), so consult the XML reference for your installed version.

#### Python Usage

```python
import mujoco
import numpy as np

model = mujoco.MjModel.from_xml_path("two_link_arm.xml")
data  = mujoco.MjData(model)

print(f"nq={model.nq}, nv={model.nv}, nu={model.nu}, timestep={model.opt.timestep}")

# Simple joint-space PD controller toward a target configuration
q_target = np.array([0.6, -0.4])
kp, kd = 40.0, 3.0

def controller(model, data):
    q, qd = data.qpos[:2], data.qvel[:2]
    data.ctrl[:] = kp * (q_target - q) - kd * qd

steps = int(3.0 / model.opt.timestep)     # 3 seconds of sim time
for _ in range(steps):
    controller(model, data)
    mujoco.mj_step(model, data)

tip = data.sensor("tip_pos").data
print(f"final q = {data.qpos[:2]}, tip = {tip}")
```

**Output**



```
nq=2, nv=2, nu=2, timestep=0.002
final q = [ 0.5998 -0.3999], tip = [0.38 0. 0.71]
```

Numerical values are illustrative; the exact result depends on the model and the MuJoCo version.

#### Copying State and Parallel Rollouts

Because `mjData` is separate from `mjModel`, you can snapshot and branch cheaply, which underpins sampling-based control and model-predictive methods.

```python
import copy
import mujoco
import numpy as np

def rollout(model, data0, u_seq):
    """Run a control sequence from a copied state; return total cost."""
    data = copy.deepcopy(data0)          # cheap snapshot of state
    cost = 0.0
    for u in u_seq:
        data.ctrl[:] = u
        mujoco.mj_step(model, data)
        cost += float(np.sum(data.qpos[:2] ** 2))   # illustrative cost
    return cost

rng = np.random.default_rng(0)
candidates = [rng.normal(0, 2.0, size=(100, model.nu)) for _ in range(64)]
costs = [rollout(model, data, seq) for seq in candidates]
best = int(np.argmin(costs))
print(f"best candidate {best}, cost {costs[best]:.3f}")
```

For large-scale throughput, MuJoCo offers multi-threaded rollout utilities and a JAX-based variant (**MJX**) for GPU/TPU-accelerated batch simulation, and a separate **MuJoCo Warp** effort exists. These extensions differ in feature coverage from the C engine, so verify supported features (particularly contact types and solvers) before relying on them.

#### Strengths

- **Excellent for control, trajectory optimization, and RL**: speed, stable contacts, and clean state management.
- **Reduced-coordinate accuracy** for articulated systems (legged robots, arms, humanoids).
- **Rich actuator and sensor models**: position/velocity/motor actuators, tendons, muscles, and many sensor types.
- **Widely used in research benchmarks**, with many maintained model collections and RL environment suites built on top.

#### Limitations

- **Less of a full-stack robotics simulator**: minimal built-in ROS integration, sensor realism (camera/LiDAR noise), and large-world/environment tooling compared to Gazebo. The viewer is functional rather than a full scene editor.
- **Soft contact tuning**: contact softness parameters (`solref`, `solimp`) strongly affect behavior and need care for accurate grasping or impact.
- **Modeling effort**: authoring MJCF for complex robots can be laborious without conversion tools or existing model libraries.

#### Key Contact Parameters

| Parameter | Role | Effect of increasing |
| --- | --- | --- |
| `timestep` | Integration step | Faster sim, lower accuracy/stability |
| `solref` | Constraint reference (time constant, damping ratio) | Larger time constant gives softer contacts |
| `solimp` | Constraint impedance range | Adjusts how stiffly constraints act versus penetration depth |
| `friction` | Sliding, torsional, rolling coefficients | Higher grip; may change stability |
| `condim` | Contact dimensionality (1, 3, 4, 6) | More friction dimensions, higher cost |
| `cone` | Pyramidal vs elliptic friction cone | Elliptic is more accurate, costlier |

### PyBullet

#### Identity

PyBullet is the Python interface to the **Bullet Physics** engine, distributed by the Bullet project. It exposes rigid-body dynamics, multibody (articulated) dynamics, collision detection, inverse kinematics/dynamics helpers, and a simple built-in renderer through a compact functional API. It became very popular in robotics learning, RL prototyping, and hobbyist work because of its low friction to start.

**Status caution**: PyBullet has been in a low-activity/maintenance posture relative to newer engines, and its relationship to Bullet's ongoing development should be checked in the repository. Verify current maintenance, Python-version compatibility, and wheel availability before adopting it for a long-lived project.

#### Architecture

- **Client-server model**: PyBullet connects to a physics server in one of several modes.

| Connection mode | Meaning |
| --- | --- |
| `p.DIRECT` | Physics runs in-process, no GUI; fastest, best for training and CI |
| `p.GUI` | Opens an OpenGL window with debug visualization |
| `p.SHARED_MEMORY` / `p.UDP` / `p.TCP` | Connect to a separate physics server (for example, a VR or remote setup) |

- **Multibody vs rigid-body**: Bullet supports maximal-coordinate rigid bodies and a **Featherstone** reduced-coordinate multibody solver used for URDF-loaded robots.
- **Model formats**: loads **URDF**, **SDF**, **MJCF** (partial), and OBJ/mesh assets; ships with `pybullet_data` containing common robots and objects.

```mermaid
flowchart TD
    PY["Python script"] -->|"pybullet API"| CL["PyBullet client"]
    CL --> MODE{"Connection mode"}
    MODE -->|"DIRECT"| SRV1["In-process physics server<br/>(no GUI)"]
    MODE -->|"GUI"| SRV2["Physics server + OpenGL viewer"]
    MODE -->|"SHARED_MEMORY / TCP / UDP"| SRV3["Remote physics server"]
    SRV1 --> BUL["Bullet engine"]
    SRV2 --> BUL
    SRV3 --> BUL
    BUL --> ASSET["URDF / SDF / MJCF / mesh assets"]
```

#### Python Example: Load a Robot and Step

```python
import pybullet as p
import pybullet_data
import time

client = p.connect(p.DIRECT)                 # use p.GUI to visualize
p.setAdditionalSearchPath(pybullet_data.getDataPath())
p.setGravity(0, 0, -9.81)
p.setTimeStep(1.0 / 240.0)                   # PyBullet's default timestep is 1/240 s

plane = p.loadURDF("plane.urdf")
robot = p.loadURDF("r2d2.urdf", basePosition=[0, 0, 0.5])

num_joints = p.getNumJoints(robot)
print(f"Robot has {num_joints} joints")
for j in range(num_joints):
    info = p.getJointInfo(robot, j)
    # index 1: name, index 2: joint type, indices 8/9: lower/upper limits
    print(j, info[1].decode(), "type", info[2], "limits", (info[8], info[9]))

for _ in range(240):                         # 1 second of simulated time
    p.stepSimulation()

pos, orn = p.getBasePositionAndOrientation(robot)
print("Base position after 1 s:", [round(x, 3) for x in pos])
p.disconnect()
```

#### Joint Control Example

```python
import pybullet as p
import pybullet_data
import math

p.connect(p.DIRECT)
p.setAdditionalSearchPath(pybullet_data.getDataPath())
p.setGravity(0, 0, -9.81)
p.setTimeStep(1/240)

p.loadURDF("plane.urdf")
arm = p.loadURDF("kuka_iiwa/model.urdf", useFixedBase=True)

n = p.getNumJoints(arm)
target = [0.4 * math.sin(i) for i in range(n)]

# Position control with explicit gains
for i in range(n):
    p.setJointMotorControl2(
        bodyUniqueId=arm,
        jointIndex=i,
        controlMode=p.POSITION_CONTROL,
        targetPosition=target[i],
        positionGain=0.1,
        velocityGain=1.0,
        force=200,
    )

for _ in range(480):
    p.stepSimulation()

q = [p.getJointState(arm, i)[0] for i in range(n)]
err = max(abs(a - b) for a, b in zip(q, target))
print(f"Max joint error after 2 s: {err:.4f} rad")
```

#### Inverse Kinematics and Camera Rendering

```python
import pybullet as p
import numpy as np

# Inverse kinematics for the end-effector of a loaded arm
ee_link = 6
target_pos = [0.5, 0.0, 0.4]
target_orn = p.getQuaternionFromEuler([0, -np.pi, 0])

joint_angles = p.calculateInverseKinematics(
    arm, ee_link, target_pos, target_orn,
    maxNumIterations=100, residualThreshold=1e-4,
)

# Render a synthetic RGB-D image from a virtual camera
view = p.computeViewMatrix(cameraEyePosition=[1, 0, 1],
                           cameraTargetPosition=[0, 0, 0.3],
                           cameraUpVector=[0, 0, 1])
proj = p.computeProjectionMatrixFOV(fov=60, aspect=1.0, nearVal=0.1, farVal=5.0)
w, h, rgb, depth, seg = p.getCameraImage(320, 240, view, proj)
rgb = np.reshape(rgb, (h, w, 4))[:, :, :3]
print("RGB shape:", rgb.shape)
```

#### Gymnasium-Style Environment Wrapper

Many RL projects wrap PyBullet in the standard `reset()` / `step()` interface.

```python
import gymnasium as gym
import numpy as np
import pybullet as p
import pybullet_data
from gymnasium import spaces

class ReachEnv(gym.Env):
    metadata = {"render_modes": []}

    def __init__(self, max_steps=200):
        super().__init__()
        self.client = p.connect(p.DIRECT)
        p.setAdditionalSearchPath(pybullet_data.getDataPath())
        self.max_steps = max_steps
        self.action_space = spaces.Box(-1.0, 1.0, shape=(7,), dtype=np.float32)
        self.observation_space = spaces.Box(-np.inf, np.inf, shape=(17,), dtype=np.float32)

    def reset(self, seed=None, options=None):
        super().reset(seed=seed)
        p.resetSimulation()
        p.setGravity(0, 0, -9.81)
        p.setTimeStep(1/240)
        p.loadURDF("plane.urdf")
        self.arm = p.loadURDF("kuka_iiwa/model.urdf", useFixedBase=True)
        self.goal = self.np_random.uniform([0.3, -0.3, 0.3], [0.6, 0.3, 0.6])
        self.t = 0
        return self._obs(), {}

    def _obs(self):
        q  = [p.getJointState(self.arm, i)[0] for i in range(7)]
        qd = [p.getJointState(self.arm, i)[1] for i in range(7)]
        return np.array(q + qd + list(self.goal[:3]), dtype=np.float32)[:17]

    def step(self, action):
        for i, a in enumerate(action):
            p.setJointMotorControl2(self.arm, i, p.VELOCITY_CONTROL,
                                    targetVelocity=float(a), force=100)
        for _ in range(4):                      # frame skip
            p.stepSimulation()
        ee = np.array(p.getLinkState(self.arm, 6)[0])
        dist = float(np.linalg.norm(ee - self.goal))
        self.t += 1
        terminated = dist < 0.05
        truncated = self.t >= self.max_steps
        return self._obs(), -dist, terminated, truncated, {}

    def close(self):
        p.disconnect(self.client)
```

Observation-space sizing above is illustrative and would need to match the actual observation vector length.

#### Strengths

- **Very low barrier to entry**: `pip install`, a handful of function calls, and built-in example assets.
- **Fast headless mode** suitable for RL and batch experiments.
- **Broad format support** (URDF, SDF, partial MJCF) and helper functions (IK, cameras, debug drawing, collision queries).
- **Large body of tutorials and community environments**, though some are dated.

#### Limitations

- **Maintenance uncertainty** and aging documentation; some behaviors are discoverable only from source or forum threads.
- **Contact fidelity** is adequate for many tasks but generally less precise for delicate manipulation than MuJoCo, and behavior depends on solver iterations and margins. [Inference] Results on grasping can differ noticeably between engines for the same scene.
- **Limited built-in sensor realism and ROS integration** compared to Gazebo.
- **Global-state API**: functions operate on a connection and integer body IDs rather than object handles, which complicates large codebases and multi-simulation management (though `physicsClientId` allows multiple clients).

### Comparative Analysis

| Dimension | Gazebo | Webots | MuJoCo | PyBullet |
| --- | --- | --- | --- | --- |
| **Type** | Simulator with pluggable physics | Integrated simulator (ODE-based) | Physics engine + viewer | Python API to Bullet engine |
| **Core physics approach** | Backend-dependent (DART, Bullet, others) | ODE-derived, maximal coordinates | Generalized coordinates, convex soft contact | Bullet (maximal + Featherstone multibody) |
| **Contact-rich manipulation** | Moderate; backend/tuning dependent | Moderate | Strong | Moderate |
| **Sensor library** | Extensive, with noise models | Extensive, integrated | Basic (joint, force, IMU-like, simple rangefinders) | Basic; camera and ray tests |
| **ROS 2 integration** | First-class via `ros_gz` | Available (interface packages) | Community/third-party | Community/third-party |
| **Model format** | SDF, URDF | PROTO / `.wbt` | MJCF, URDF import | URDF, SDF, MJCF (partial) |
| **GUI / editor** | Full GUI, world tools | Full editor and IDE | Viewer only | Basic debug GUI |
| **Headless / CI** | Yes | Yes | Yes | Yes (`DIRECT`) |
| **RL / parallel throughput** | Lower | Lower | High (MJX/threaded rollouts) | Moderate–high (many CPU instances) |
| **Learning curve** | Steeper (ecosystem + versions) | Gentle | Moderate (MJCF, tuning) | Gentle |
| **Determinism** | Configurable; settings-dependent | Configurable | Generally deterministic per build/platform | Generally deterministic per build/platform |
| **Licensing (verify current)** | Apache 2.0 | Apache 2.0 | Apache 2.0 (open-sourced) | zlib (Bullet) |
| **Best fit** | Full-system ROS robots, field/outdoor, multi-sensor | Education, prototyping, competitions | Control research, RL, dexterous and legged dynamics | Quick prototypes, RL experiments, teaching |

Licensing and maintenance status change over time, so confirm current terms and activity in each project's official repository before selecting a tool.

### Selection Guide

```mermaid
flowchart TD
    A["What is the primary goal?"] --> B{"Need full robot stack<br/>with ROS 2 + rich sensors?"}
    B -- "Yes" --> C{"Field / outdoor / multi-robot,<br/>custom plugins?"}
    C -- "Yes" --> G["Gazebo"]
    C -- "No, faster onboarding" --> W["Webots"]
    B -- "No" --> D{"Contact-rich control,<br/>optimization, or large-scale RL?"}
    D -- "Yes" --> M["MuJoCo (MJX for batch)"]
    D -- "No, quick scripted study" --> P["PyBullet"]
    G --> V["Validate on hardware<br/>before physical claims"]
    W --> V
    M --> V
    P --> V
```

**Key Points**

- **Choose by the riskiest question.** If the risk is navigation with real sensor stacks, Gazebo or Webots fit. If the risk is a grasp or locomotion controller, a contact-focused engine like MuJoCo is generally more informative.
- **Use more than one.** Cross-checking a controller in two engines exposes over-fitting to solver quirks, a practical form of robustness testing.
- **Keep the model source of truth engine-neutral** where possible (URDF plus per-engine overlays) to lower switching costs.

### Common Cross-Engine Concerns

#### Model Fidelity Checklist

- **Mass and inertia**: compute from CAD or measure; do not leave defaults. Inertia tensors must be physically valid (positive definite, satisfying triangle inequalities).
- **Center of mass**: incorrect COM offsets cause biased tipping and gait behavior.
- **Joint properties**: damping, friction, armature (reflected rotor inertia), limits, and effort/velocity caps.
- **Collision geometry**: use simplified convex primitives or convex hulls for speed and stability; keep detailed meshes for visuals only.
- **Actuator dynamics**: motors saturate, have bandwidth limits and delays; ideal torque sources hide these effects.
- **Contact parameters**: friction coefficients, restitution, and softness measured or estimated for the actual surfaces.

$$\text{Inertia validity: } I_{xx} + I_{yy} \ge I_{zz}, \quad I_{yy} + I_{zz} \ge I_{xx}, \quad I_{zz} + I_{xx} \ge I_{yy}$$

#### Determinism and Reproducibility

- Fix random seeds, step sizes, and solver settings.
- Record engine name and version, model hash, and configuration with each result.
- Note that threading, floating-point differences across platforms, and library versions can alter trajectories even with identical inputs, especially for chaotic contact dynamics.

#### Time and Real-Time Factor

$$\text{RTF} = \frac{t_{sim}}{t_{wall}}$$

Track RTF and step size; a simulator that silently falls below real time can distort timing-sensitive control comparisons.

#### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Wrong or default inertia | Robot tumbles or floats unrealistically | Compute inertia from geometry/CAD; check validity |
| Overly complex collision meshes | Jitter, slow simulation | Use convex primitives/hulls |
| Time step too large | Explosions, tunneling through thin objects | Reduce $\Delta t$; enable continuous collision detection where offered |
| Overstiff joints/actuators | Instability, energy blow-up | Add damping; reduce gains; use implicit integration |
| Ideal actuators | Sim controller fails on hardware | Model saturation, latency, backlash |
| Simulator-specific exploits | Policy relies on physics glitches | Domain randomization; test in a second engine; validate on hardware |
| Mismatched units/frames | Wrong scale or orientation | Standardize on SI units and a fixed frame convention; add unit tests |
| Unlogged versions | Irreproducible results | Record versions and configs with every experiment |

### Integrating an Engine into an Agile Workflow

A backend-agnostic architecture lets teams swap or combine engines without rewriting application logic.

```python
from abc import ABC, abstractmethod
import numpy as np

class SimBackend(ABC):
    """Minimal engine-neutral interface used by controllers and tests."""
    @abstractmethod
    def reset(self, seed: int) -> np.ndarray: ...
    @abstractmethod
    def step(self, action: np.ndarray) -> tuple[np.ndarray, dict]: ...
    @abstractmethod
    def time(self) -> float: ...
    @abstractmethod
    def close(self) -> None: ...

class MuJoCoBackend(SimBackend):
    def __init__(self, xml_path: str):
        import mujoco
        self.mj = mujoco
        self.model = mujoco.MjModel.from_xml_path(xml_path)
        self.data = mujoco.MjData(self.model)
    def reset(self, seed):
        self.mj.mj_resetData(self.model, self.data)
        return self.data.qpos.copy()
    def step(self, action):
        self.data.ctrl[:] = action
        self.mj.mj_step(self.model, self.data)
        return self.data.qpos.copy(), {}
    def time(self): return float(self.data.time)
    def close(self): pass

class PyBulletBackend(SimBackend):
    def __init__(self, urdf: str, gui: bool = False):
        import pybullet as p, pybullet_data
        self.p = p
        p.connect(p.GUI if gui else p.DIRECT)
        p.setAdditionalSearchPath(pybullet_data.getDataPath())
        self.urdf, self._t = urdf, 0.0
    def reset(self, seed):
        p = self.p
        p.resetSimulation(); p.setGravity(0, 0, -9.81); p.setTimeStep(1/240)
        p.loadURDF("plane.urdf")
        self.body = p.loadURDF(self.urdf, useFixedBase=True)
        self._t = 0.0
        return np.array([p.getJointState(self.body, i)[0]
                         for i in range(p.getNumJoints(self.body))])
    def step(self, action):
        p = self.p
        for i, a in enumerate(action):
            p.setJointMotorControl2(self.body, i, p.TORQUE_CONTROL, force=float(a))
        p.stepSimulation(); self._t += 1/240
        q = np.array([p.getJointState(self.body, i)[0]
                      for i in range(p.getNumJoints(self.body))])
        return q, {}
    def time(self): return self._t
    def close(self): self.p.disconnect()

def run_controller(backend: SimBackend, controller, seconds: float, seed: int = 0):
    obs = backend.reset(seed)
    log = []
    while backend.time() < seconds:
        obs, _ = backend.step(controller(obs))
        log.append((backend.time(), obs.copy()))
    return log
```

With this pattern, the same controller and scenario suite can be run against multiple backends, and divergence between them becomes a signal that the result depends on engine-specific behavior. The two backends here use different time steps and actuator conventions, so numerical parity requires deliberate alignment of those settings.

#### CI Pattern

1. Run **headless** scenario suites on every commit against a fast engine (for example MuJoCo or PyBullet in direct mode).
2. Run a **nightly** system-level suite in Gazebo or Webots with full sensors and the middleware stack.
3. Compare metrics across engines and against archived hardware data; investigate large discrepancies.
4. Pin engine versions in lockfiles or container images to keep results reproducible.

### Emerging Alternatives and Context

The landscape is evolving. Other engines and platforms are commonly considered alongside these four, and their maturity, licensing, and features change frequently, so verify current status before adopting any:

- **NVIDIA Isaac Sim / Isaac Lab (PhysX-based, GPU-accelerated)** for high-fidelity rendering and massive parallel RL.
- **DART** and **Drake** for research-grade multibody dynamics and optimization-based control.
- **MuJoCo Playground / MJX / Warp-based efforts** for GPU-parallel simulation.
- **Genesis, Brax, ManiSkill/SAPIEN** and similar projects for accelerated learning workloads.

[Unverified] Relative performance and fidelity comparisons among these tools are often reported in vendor or community benchmarks whose methodology varies; treat published numbers as indicative and reproduce them on your own scenario if a decision hinges on them.

### Best Practices Summary

- **Match the engine to the question**, not the other way around; prototype the riskiest behavior in the engine best suited to it.
- **Model carefully**: correct inertia, realistic actuators, simplified collision shapes, and measured contact parameters.
- **Verify numerics**: check convergence by halving $\Delta t$, and inspect energy or momentum behavior in simple test cases.
- **Randomize and cross-check**: use domain randomization and, where stakes justify it, a second engine.
- **Automate**: headless scenario suites in CI, with pinned versions and logged configuration.
- **Validate on hardware** before making any claim that depends on physical fidelity, and calibrate parameters from measurements.
- **Isolate engine specifics** behind an interface so tool choices remain reversible.

### Conclusion

Gazebo, Webots, MuJoCo, and PyBullet cover complementary regions of the simulation design space. Gazebo excels at ROS-integrated, sensor-rich, system-level simulation with a modular, plugin-driven architecture. Webots offers an approachable, integrated environment with a strong model library and fast onboarding. MuJoCo delivers accurate, fast articulated dynamics with a convex contact formulation that suits control, optimization, and learning. PyBullet provides the lowest-friction path to scripted physics experiments, with caveats about long-term maintenance. Effective teams treat engine selection as an architectural decision, isolate engine-specific details behind interfaces, keep models physically consistent and versioned, and continuously reconcile simulated behavior with measured hardware data.

### Related Topics

- Contact dynamics: LCP, NCP, and convex formulations of friction and impact
- Reduced-coordinate dynamics algorithms: Articulated Body Algorithm and Featherstone methods
- URDF, SDF, and MJCF: robot description formats and conversion pipelines
- `ros2_control` and simulator hardware interfaces
- GPU-accelerated parallel simulation: MJX, Isaac Sim/Isaac Lab, and Warp
- Sensor simulation: camera, LiDAR, and IMU noise and artifact models
- Domain randomization and system identification for sim-to-real transfer
- Differentiable physics simulation and gradient-based control
- Deterministic simulation, seeding, and reproducible experiment tracking
- Continuous integration and containerization for simulation workloads
- Benchmarking simulators: accuracy, throughput, and stability metrics
- Digital twin synchronization with live telemetry