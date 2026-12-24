## Simulator Platforms (Gazebo, Isaac Sim, Webots, CoppeliaSim, CARLA)


### Overview

A **simulator platform** is an integrated application or framework that combines everything needed to run a virtual robotic experiment. **Refresher: a physics engine** is the library that advances rigid-body dynamics, collisions, and contacts over simulated time. A platform wraps one or more engines with:

- **Rendering and sensor simulation:** cameras, depth, lidar, IMU, contact and force sensors.
- **Scene and asset management:** file formats for worlds, robots, and reusable components.
- **Actuator and controller interfaces:** joint drives, vehicle controls, scripting.
- **Middleware and APIs:** ROS 2 bridges, language bindings, message transports.
- **Tooling:** GUI, headless runners, recording, scenario tools.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="100%" role="img" aria-labelledby="sp-title">
<title id="sp-title">Simulator Platform Architecture (svg_diagram)</title>
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Simulator Platform Architecture (svg_diagram)</text>
<rect x="40" y="50" width="540" height="52" rx="8" fill="#e6f6e6" stroke="#333333" />
<text x="310" y="82" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Applications and workflows</text>
<text x="600" y="82" font-family="sans-serif" font-size="12" fill="#111111">Scenario tests, RL, data generation</text>
<rect x="40" y="112" width="540" height="52" rx="8" fill="#f0e8ff" stroke="#333333" />
<text x="310" y="144" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Middleware and APIs</text>
<text x="600" y="144" font-family="sans-serif" font-size="12" fill="#111111">ROS 2, ZeroMQ, gz-transport, Python</text>
<rect x="40" y="174" width="540" height="52" rx="8" fill="#fff4e0" stroke="#333333" />
<text x="310" y="206" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Scene and asset formats</text>
<text x="600" y="206" font-family="sans-serif" font-size="12" fill="#111111">SDF, USD, WBT/PROTO, OpenDRIVE, URDF</text>
<rect x="40" y="236" width="540" height="52" rx="8" fill="#e8f0fe" stroke="#333333" />
<text x="310" y="268" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Sensors and rendering</text>
<text x="600" y="268" font-family="sans-serif" font-size="12" fill="#111111">Lidar, cameras, IMU; Ogre2, RTX, Unreal</text>
<rect x="40" y="298" width="540" height="52" rx="8" fill="#fde8e8" stroke="#333333" />
<text x="310" y="330" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Physics engines</text>
<text x="600" y="330" font-family="sans-serif" font-size="12" fill="#111111">DART, PhysX, ODE, MuJoCo, vehicle physics</text>
</svg>

**Key Points**

- The five platforms differ most in their **target domain**. Gazebo, Webots, and CoppeliaSim are general-purpose robotics simulators. Isaac Sim is a GPU-centric platform for robot learning, perception, and synthetic data. CARLA is purpose-built for autonomous driving.
- Choosing a platform is a decision about physics fidelity, rendering fidelity, sensor realism, scale, ecosystem, licensing, and hardware. No platform is best on all of these.
- Version-specific details (module names, flags, plugin names, release status) change frequently. Verify them against the documentation of the release you deploy.

---

### Selection Dimensions

| Dimension | Question to ask | Why it matters |
| --- | --- | --- |
| Domain fit | Mobile robots, manipulators, drones, vehicles, or learning at scale? | Determines available models, sensors, and tooling |
| Physics | Which engines, contact models, and articulation support? | Decides manipulation and contact fidelity |
| Rendering and sensors | Rasterized, ray-traced, or game-engine rendering? | Decides camera and lidar realism for perception work |
| Scale | Single robot, fleet, or thousands of parallel environments? | Decides GPU needs and throughput |
| Integration | ROS 2, Python, C++, scripting, co-simulation? | Decides how the system under test connects |
| Determinism and CI | Headless mode, fixed step, seeding? | Decides automated regression feasibility |
| Licensing | Open source, dual license, or proprietary components? | Decides redistribution and commercial use |
| Hardware | CPU only, or a specific GPU class? | Decides cost and deployment |

---

### Gazebo

**Key Points**

- Modern **Gazebo** (formerly Ignition) is a modular suite of libraries rather than a single program. Gazebo Classic is the older, separate line, and new projects should target the current Gazebo series.
- Gazebo Jetty, the tenth major release, is a long-term-support release maintained until May 2031. Gazebo Sim 10.0.0 was released on 2025-09-30, followed by 10.1.x point releases in early 2026. [gazebosim](https://gazebosim.org/docs/all/release_notes/)[gazebosim](https://gazebosim.org/libs/sim)
- Jetty adds support for Zenoh as an alternative communication option, moves the GUI to Qt6, and ships a reinforcement-learning tutorial using Stable Baselines3. [gazebosim](https://gazebosim.org/docs/all/release_notes/)
- Jetty can be installed in a server-only configuration, with a standalone pure C++ server executable that avoids Qt and other GUI dependencies, which suits CI pipelines, headless servers, and containers. [openrobotics](https://discourse.openrobotics.org/t/gazebo-jetty-server-only-installation-for-ubuntu/53375.md)

**Architecture**

| Library | Role |
| --- | --- |
| `gz-sim` | Simulation core built on an Entity Component System (ECS) |
| `gz-physics` | Physics abstraction with pluggable engine backends (commonly DART, with Bullet-based and lightweight alternatives) [Unverified: plugin set varies by release] |
| `gz-rendering` | Rendering abstraction (Ogre2 is the main backend) |
| `gz-sensors` | Sensor models (camera, depth, lidar, IMU, GPS, contact) |
| `gz-transport` | Protobuf-based publish/subscribe and services between processes |
| `gz-gui` | Qt-based GUI plugins |
| `gz-math`, `gz-msgs`, `gz-common` | Shared math, message definitions, utilities |

**Refresher: an Entity Component System** stores data as *components* attached to numeric *entities*, and *systems* are plugins that read and write those components on each simulation iteration (typically in pre-update, update, and post-update phases). In Gazebo, physics, sensors, scene broadcasting, and robot controllers (for example differential drive) are all systems loaded as plugins from the world file.

**Refresher: SDFormat (SDF)** is the XML format for describing worlds, models, links, joints, sensors, and plugins. It extends the URDF concept with world-level elements and sensors, and also describes models hosted on Gazebo Fuel, the online model repository.

**Example: world with a differential-drive robot and lidar (SDF)**

```xml
<?xml version="1.0"?>
<sdf version="1.9">
  <world name="demo_world">
    <physics name="1ms" type="ignored">
      <max_step_size>0.001</max_step_size>
      <real_time_factor>1.0</real_time_factor>
    </physics>
    <plugin filename="gz-sim-physics-system" name="gz::sim::systems::Physics"/>
    <plugin filename="gz-sim-user-commands-system" name="gz::sim::systems::UserCommands"/>
    <plugin filename="gz-sim-scene-broadcaster-system" name="gz::sim::systems::SceneBroadcaster"/>
    <plugin filename="gz-sim-sensors-system" name="gz::sim::systems::Sensors">
      <render_engine>ogre2</render_engine>
    </plugin>

    <light type="directional" name="sun">
      <direction>-0.5 0.1 -0.9</direction>
      <cast_shadows>true</cast_shadows>
    </light>

    <model name="ground">
      <static>true</static>
      <link name="link">
        <collision name="collision">
          <geometry><plane><normal>0 0 1</normal><size>50 50</size></plane></geometry>
        </collision>
        <visual name="visual">
          <geometry><plane><normal>0 0 1</normal><size>50 50</size></plane></geometry>
        </visual>
      </link>
    </model>

    <model name="diff_bot">
      <pose>0 0 0.12 0 0 0</pose>

      <link name="chassis">
        <inertial>
          <mass>10</mass>
          <inertia><ixx>0.094</ixx><iyy>0.319</iyy><izz>0.375</izz></inertia>
        </inertial>
        <collision name="collision">
          <geometry><box><size>0.6 0.3 0.15</size></box></geometry>
        </collision>
        <visual name="visual">
          <geometry><box><size>0.6 0.3 0.15</size></box></geometry>
        </visual>
        <sensor name="lidar" type="gpu_lidar">
          <pose>0.25 0 0.1 0 0 0</pose>
          <topic>scan</topic>
          <update_rate>10</update_rate>
          <always_on>true</always_on>
          <lidar>
            <scan>
              <horizontal>
                <samples>360</samples>
                <min_angle>-3.14159</min_angle>
                <max_angle>3.14159</max_angle>
              </horizontal>
            </scan>
            <range><min>0.1</min><max>10.0</max></range>
          </lidar>
        </sensor>
      </link>

      <link name="left_wheel">
        <pose>-0.15 0.175 0 -1.5707 0 0</pose>
        <inertial>
          <mass>1</mass>
          <inertia><ixx>0.0038</ixx><iyy>0.0038</iyy><izz>0.0072</izz></inertia>
        </inertial>
        <collision name="collision">
          <geometry><cylinder><radius>0.12</radius><length>0.05</length></cylinder></geometry>
        </collision>
        <visual name="visual">
          <geometry><cylinder><radius>0.12</radius><length>0.05</length></cylinder></geometry>
        </visual>
      </link>

      <link name="right_wheel">
        <pose>-0.15 -0.175 0 -1.5707 0 0</pose>
        <inertial>
          <mass>1</mass>
          <inertia><ixx>0.0038</ixx><iyy>0.0038</iyy><izz>0.0072</izz></inertia>
        </inertial>
        <collision name="collision">
          <geometry><cylinder><radius>0.12</radius><length>0.05</length></cylinder></geometry>
        </collision>
        <visual name="visual">
          <geometry><cylinder><radius>0.12</radius><length>0.05</length></cylinder></geometry>
        </visual>
      </link>

      <link name="caster">
        <pose>0.2 0 -0.06 0 0 0</pose>
        <inertial>
          <mass>0.5</mass>
          <inertia><ixx>0.0007</ixx><iyy>0.0007</iyy><izz>0.0007</izz></inertia>
        </inertial>
        <collision name="collision">
          <geometry><sphere><radius>0.06</radius></sphere></geometry>
          <surface><friction><ode><mu>0</mu><mu2>0</mu2></ode></friction></surface>
        </collision>
        <visual name="visual">
          <geometry><sphere><radius>0.06</radius></sphere></geometry>
        </visual>
      </link>

      <joint name="left_wheel_joint" type="revolute">
        <parent>chassis</parent><child>left_wheel</child>
        <axis><xyz expressed_in="__model__">0 1 0</xyz></axis>
      </joint>
      <joint name="right_wheel_joint" type="revolute">
        <parent>chassis</parent><child>right_wheel</child>
        <axis><xyz expressed_in="__model__">0 1 0</xyz></axis>
      </joint>
      <joint name="caster_joint" type="fixed">
        <parent>chassis</parent><child>caster</child>
      </joint>

      <plugin filename="gz-sim-diff-drive-system" name="gz::sim::systems::DiffDrive">
        <left_joint>left_wheel_joint</left_joint>
        <right_joint>right_wheel_joint</right_joint>
        <wheel_separation>0.35</wheel_separation>
        <wheel_radius>0.12</wheel_radius>
        <odom_publish_frequency>20</odom_publish_frequency>
        <topic>cmd_vel</topic>
      </plugin>
    </model>
  </world>
</sdf>
```

**Running and commanding the simulation** (flags and topic names may vary by version)

```bash
# Run with GUI, starting immediately
gz sim -r demo.sdf

# Headless server for CI: run 5000 iterations (5 s at 1 ms steps), then exit
gz sim -s -r --iterations 5000 demo.sdf

# Send a velocity command through gz-transport
gz topic -t /cmd_vel -m gz.msgs.Twist -p "linear: {x: 0.5}, angular: {z: 0.2}"
```

**Example: ROS 2 launch with bridge and simulated time**

The bridge argument syntax is `topic@ros_type<direction>gz_type`, where `[` means Gazebo to ROS, `]` means ROS to Gazebo, and `@` means bidirectional.

```python
import os
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch_ros.actions import Node


def generate_launch_description():
    ros_gz_sim = get_package_share_directory("ros_gz_sim")
    world = os.path.abspath("demo.sdf")

    sim = IncludeLaunchDescription(
        PythonLaunchDescriptionSource(os.path.join(ros_gz_sim, "launch", "gz_sim.launch.py")),
        launch_arguments={"gz_args": f"-r {world}"}.items(),
    )

    bridge = Node(
        package="ros_gz_bridge",
        executable="parameter_bridge",
        arguments=[
            "/clock@rosgraph_msgs/msg/Clock[gz.msgs.Clock",
            "/cmd_vel@geometry_msgs/msg/Twist]gz.msgs.Twist",
            "/scan@sensor_msgs/msg/LaserScan[gz.msgs.LaserScan",
        ],
        output="screen",
    )
    return LaunchDescription([sim, bridge])
```

Every ROS 2 node that consumes sensor data should set `use_sim_time:=true`, so that it follows the `/clock` topic instead of the wall clock.

**Strengths and limitations**

- Strengths: open source, deep ROS 2 integration, modular plugin architecture, SDF as a rich description format, headless server mode, and a long-term-support release line.
- Limitations: rendering fidelity is below ray-traced or game-engine platforms, large-scale parallel environments for learning are not its design focus, and plugin and library names change across major releases.

---

### Isaac Sim

**Key Points**

- **NVIDIA Isaac Sim** is a robotics simulation and synthetic-data platform built on NVIDIA Omniverse. It uses an RTX renderer, **OpenUSD** scene descriptions, and **PhysX** for physics with a GPU pipeline.
- Isaac Sim 5.0 was the release that open-sourced the codebase under Apache 2.0. Isaac Lab development branches now target the Isaac Sim 6.x line. [nvidia](https://catalog.ngc.nvidia.com/orgs/nvidia/containers/isaac-sim)[github](https://github.com/ModelTC/IsaacLab)
- The Isaac Sim source is Apache 2.0 licensed, while Omniverse Kit, models, and textures needed to build or run it fall under separate terms. Internal R&D use is free, and redistribution or service delivery to third parties is the exception. Review the current license FAQ before commercial redistribution. [nvidia](https://docs.isaacsim.omniverse.nvidia.com/latest/common/license-faq.html)
- Isaac Lab is a GPU-accelerated, open-source framework for reinforcement learning, imitation learning, and motion planning, built on Isaac Sim. [github](https://github.com/needtorch/IsaacLab)
- Requires a supported NVIDIA RTX-class GPU and driver. Check the system requirements for your release.

**Architecture**

| Component | Role |
| --- | --- |
| Omniverse Kit | Application framework with extensions, RTX renderer, and USD runtime |
| OpenUSD stage | Scene graph holding prims, transforms, materials, and physics schemas |
| PhysX 5 (GPU pipeline) | Rigid bodies, reduced-coordinate articulations, deformables; tensor API for batched state |
| Sensor extensions | RTX cameras, RTX lidar and radar, IMU, contact, and force sensors |
| Replicator | Domain randomization and synthetic-data generation (labels, depth, segmentation) |
| ROS 2 bridge | OmniGraph-based publishers and subscribers |
| Importers | URDF and MJCF importers that convert descriptions to USD |
| Isaac Lab | Environment-authoring and training framework for many parallel environments |

**Refresher: OpenUSD (Universal Scene Description)** is a scene description framework in which a *stage* composes *layers* of *prims* (scene objects) with typed attributes and applied *schemas*. The `UsdPhysics` schema family marks prims as rigid bodies, colliders, joints, and articulation roots, and engine-specific extension schemas add solver settings.

**Example: authoring a physics scene with OpenUSD (plain `pxr`)**

This script builds a USD scene with a physics scene, a ground collider, and a falling rigid cube. It runs with the standalone `usd-core` package and does not need Isaac Sim, which makes it useful for validating asset pipelines in CI.

```python
from pxr import Gf, Usd, UsdGeom, UsdPhysics

stage = Usd.Stage.CreateNew("falling_cube.usda")
UsdGeom.SetStageUpAxis(stage, UsdGeom.Tokens.z)
UsdGeom.SetStageMetersPerUnit(stage, 1.0)
UsdGeom.Xform.Define(stage, "/World")

scene = UsdPhysics.Scene.Define(stage, "/World/PhysicsScene")
scene.CreateGravityDirectionAttr(Gf.Vec3f(0.0, 0.0, -1.0))
scene.CreateGravityMagnitudeAttr(9.81)

ground = UsdGeom.Cube.Define(stage, "/World/Ground")
ground.GetSizeAttr().Set(1.0)
UsdGeom.Xformable(ground).AddTranslateOp().Set(Gf.Vec3d(0.0, 0.0, -0.5))
UsdGeom.Xformable(ground).AddScaleOp().Set(Gf.Vec3f(20.0, 20.0, 1.0))
UsdPhysics.CollisionAPI.Apply(ground.GetPrim())            # static collider

cube = UsdGeom.Cube.Define(stage, "/World/Cube")
cube.GetSizeAttr().Set(0.2)
UsdGeom.Xformable(cube).AddTranslateOp().Set(Gf.Vec3d(0.0, 0.0, 1.0))
UsdPhysics.RigidBodyAPI.Apply(cube.GetPrim())
UsdPhysics.CollisionAPI.Apply(cube.GetPrim())
UsdPhysics.MassAPI.Apply(cube.GetPrim()).CreateMassAttr(1.0)

stage.GetRootLayer().Save()
print("wrote falling_cube.usda")
```

**Example: standalone Isaac Sim script**

Module and class names changed across the 4.x, 5.x, and 6.x lines, so treat this as a pattern and check the documentation for your version [Unverified: exact import paths on the current release].

```python
from isaacsim import SimulationApp

simulation_app = SimulationApp({"headless": True})   # must precede other Isaac imports

import numpy as np
from isaacsim.core.api import World
from isaacsim.core.api.objects import DynamicCuboid

world = World(stage_units_in_meters=1.0, physics_dt=1.0 / 240.0, rendering_dt=1.0 / 60.0)
world.scene.add_default_ground_plane()
cube = world.scene.add(
    DynamicCuboid(prim_path="/World/Cube", name="cube",
                  position=np.array([0.0, 0.0, 1.0]), size=0.2,
                  color=np.array([0.0, 0.0, 1.0]))
)
world.reset()

for _ in range(480):                                 # 2 s of simulated time
    world.step(render=False)                         # skip rendering when not needed

position, _ = cube.get_world_pose()
print("cube rest height:", position[2])
simulation_app.close()
```

**Scale-out pattern.** For learning workloads, Isaac Lab clones one environment definition into $N_{env}$ copies in a single stage and steps them together on the GPU, returning batched tensors. The effective throughput is:

$$\text{SPS} = \frac{N_{env}}{t_{step}(N_{env})}$$

where $t_{step}$ is the wall time of one batched step. Throughput is limited by GPU memory, render settings (disable cameras when not needed), and solver iterations. Actual numbers depend heavily on the scene and hardware [Unverified: any specific throughput figure].

**Strengths and limitations**

- Strengths: high visual and sensor fidelity (ray-traced rendering), GPU-parallel physics for learning, USD-based asset pipelines, synthetic-data tooling, and a growing robot-learning ecosystem.
- Limitations: requires an RTX-class GPU, has a large installation and memory footprint, and its APIs and extension names have changed between major versions. Some required components carry separate license terms.

---

### Webots

**Key Points**

- **Webots** is a desktop robot simulator developed by Cyberbotics. It has been Apache 2 licensed since December 2018, uses a fork of the Open Dynamics Engine for dynamics and collisions, and R2025a (31 January 2025) is the latest stable release I could confirm. [Wikipedia](https://en.wikipedia.org/wiki/Webots)
- Worlds are `.wbt` files, and reusable components are **PROTO** files (parameterized node templates). A large library of robots (for example e-puck, NAO, Universal Robots arms), sensors, and objects ships with it.
- **Controllers run as separate processes** in C, C++, Python, Java, or MATLAB, and talk to the simulator through a device API. An `extern` controller mode lets a program started outside Webots drive a robot. ROS 2 integration is through the `webots_ros2` packages.
- A **Supervisor** robot can inspect and modify the whole world (positions, resets, node insertion), which makes automated test harnesses straightforward.
- Rendering uses Webots' own OpenGL-based renderer, which is lighter than ray-traced platforms. The platform is aimed at education, research, and moderate-fidelity simulation.

**Execution model.** Simulation advances in steps of `basicTimeStep` milliseconds. A controller calls `robot.step(timestep)`, which blocks until the simulator has advanced, so controllers are naturally synchronized with simulated time.

**Example: world file** (EXTERNPROTO URLs and release names depend on the Webots version [Unverified: URLs])



```
#VRML_SIM R2025a utf8

EXTERNPROTO "https://raw.githubusercontent.com/cyberbotics/webots/R2025a/projects/objects/backgrounds/protos/TexturedBackground.proto"
EXTERNPROTO "https://raw.githubusercontent.com/cyberbotics/webots/R2025a/projects/objects/floors/protos/RectangleArena.proto"
EXTERNPROTO "https://raw.githubusercontent.com/cyberbotics/webots/R2025a/projects/robots/gctronic/e-puck/protos/E-puck.proto"

WorldInfo {
  basicTimeStep 32
}
TexturedBackground {
}
RectangleArena {
  floorSize 1.5 1.5
}
DEF EPUCK E-puck {
  translation 0 0 0
  controller "obstacle_avoid"
}
Robot {
  name "monitor"
  supervisor TRUE
  controller "monitor"
}
```

**Example: Python controller (reactive obstacle avoidance)**

```python
from controller import Robot

TIME_STEP = 32
MAX_SPEED = 6.28

robot = Robot()

sensors = []
for name in ("ps0", "ps1", "ps2", "ps3", "ps4", "ps5", "ps6", "ps7"):
    s = robot.getDevice(name)
    s.enable(TIME_STEP)
    sensors.append(s)

left_motor = robot.getDevice("left wheel motor")
right_motor = robot.getDevice("right wheel motor")
for m in (left_motor, right_motor):
    m.setPosition(float("inf"))      # velocity-control mode
    m.setVelocity(0.0)

while robot.step(TIME_STEP) != -1:
    v = [s.getValue() for s in sensors]
    right_obstacle = v[0] > 80.0 or v[1] > 80.0 or v[2] > 80.0
    left_obstacle = v[5] > 80.0 or v[6] > 80.0 or v[7] > 80.0

    left_speed = right_speed = 0.5 * MAX_SPEED
    if left_obstacle:                # turn right
        left_speed, right_speed = 0.5 * MAX_SPEED, -0.5 * MAX_SPEED
    elif right_obstacle:             # turn left
        left_speed, right_speed = -0.5 * MAX_SPEED, 0.5 * MAX_SPEED

    left_motor.setVelocity(left_speed)
    right_motor.setVelocity(right_speed)
```

**Example: supervisor-based automated test**

```python
from controller import Supervisor

sup = Supervisor()
dt = int(sup.getBasicTimeStep())
epuck = sup.getFromDef("EPUCK")

start = epuck.getPosition()
inside_arena = True
while sup.step(dt) != -1 and sup.getTime() < 30.0:
    x, y, _ = epuck.getPosition()
    inside_arena &= abs(x) < 0.75 and abs(y) < 0.75

end = epuck.getPosition()
moved = ((end[0] - start[0]) ** 2 + (end[1] - start[1]) ** 2) ** 0.5
passed = inside_arena and moved > 0.3
print(f"moved={moved:.2f} m, inside_arena={inside_arena}, passed={passed}")
sup.simulationQuit(0 if passed else 1)      # exit status usable by CI
```

**Headless run** (flags may vary by version)

```bash
webots --mode=fast --no-rendering --batch --stdout --stderr world.wbt
```

**Strengths and limitations**

- Strengths: easy to install, free and open source, rich built-in robot library, simple controller API, supervisor-based automation, cross-platform.
- Limitations: modest physics fidelity for contact-rich manipulation (ODE-based), no GPU-parallel simulation, and rendering realism below ray-traced platforms.

---

### CoppeliaSim

**Key Points**

- **CoppeliaSim** (formerly V-REP) is developed by Coppelia Robotics. It is dual licensed (commercial or GPL), and supports several physics engines: MuJoCo, Bullet, ODE, Vortex, and Newton Game Dynamics. An educational edition is available for teaching use. Check the current license terms for your use case. [Wikipedia](https://www.wikipedia.org/wiki/CoppeliaSim)
- Version 4.9.0 (January 2025) upgraded the bundled MuJoCo to 3.2.6 and added MuJoCo-specific features. [coppeliarobotics](https://manual.coppeliarobotics.com/en/versionInfo.htm)
- It has a **distributed control architecture**: scripts attach to scene objects, plugins extend the core, and external clients connect through a **ZeroMQ-based remote API**, ROS 2, or other interfaces. Languages include Python, Lua, C/C++, Java, and MATLAB.
- Built-in **kinematics module** (inverse and forward kinematics for arbitrary mechanisms), collision and distance computation, vision and proximity sensors, and path planning through OMPL.
- Scenes (`.ttt`) and models (`.ttm`) are portable. Importers cover URDF, SDF, and common mesh formats.
- Because the engine is selectable per scene, CoppeliaSim is well suited to **comparing engine behavior on the same model**.

**Simulation control modes**

| Mode | Behavior | Use |
| --- | --- | --- |
| Embedded script | Code attached to a scene object, run by the simulator | Self-contained demos and models |
| Remote API client (ZeroMQ) | External process calls the full API | Python or MATLAB control, test harnesses, RL |
| Stepping mode | Client advances the simulation one step at a time | Deterministic, synchronized co-simulation |
| ROS 2 plugin | Topics and services from within the scene | Integration with ROS 2 stacks |
| Headless mode | Simulator runs without a GUI | CI and servers |

**Example: embedded Python script** (the 4.6+ embedded-Python convention uses `self` for per-script state)

```python
def sysCall_init():
    sim = require('sim')
    self.joint = sim.getObject('./joint')

def sysCall_actuation():
    sim.setJointTargetVelocity(self.joint, 1.0)   # rad/s

def sysCall_cleanup():
    pass
```

**Example: external control through the ZeroMQ remote API (synchronous stepping)**

Function signatures can differ across CoppeliaSim versions. The calls below are the commonly stable ones, so confirm argument order against the manual for your release [Unverified: version differences].

```python
from coppeliasim_zmqremoteapi_client import RemoteAPIClient

client = RemoteAPIClient()                 # connects to a running CoppeliaSim instance
sim = client.require("sim")

sim.loadScene("/absolute/path/to/scene.ttt")
sim.setStepping(True)                      # the client now controls simulation time
sim.startSimulation()

body = sim.getObject("/Cuboid")
trace = []
while sim.getSimulationTime() < 5.0:
    client.step()                          # advance exactly one simulation step
    trace.append(sim.getObjectPosition(body, sim.handle_world))

sim.stopSimulation()
print("final position:", trace[-1])
```

With stepping enabled, simulated time advances only when the client calls `step()`, so the client and simulator stay lockstep-synchronized regardless of wall-clock speed.

**Headless operation.** The simulator supports headless startup options and can load a scene and quit after running. Exact command-line flags differ across versions, so list them with the executable's help option before scripting CI [Unverified: flag names].

**Strengths and limitations**

- Strengths: multiple selectable physics engines in one tool, strong kinematics and scripting, flexible remote API, wide import and export support, and good fit for education and prototyping.
- Limitations: GPL or commercial licensing needs review for products, rendering realism is moderate, no GPU-parallel simulation, and API details have evolved across 4.x versions.

---

### CARLA

**Key Points**

- **CARLA** is an open-source simulator for autonomous driving research, built on **Unreal Engine**. It provides urban and rural maps, vehicles, pedestrians, traffic, weather, and a rich autonomous-vehicle sensor suite. CARLA-specific code is released under the MIT license and its assets under CC-BY [Unverified: confirm against the current repository, and note that Unreal Engine has its own license terms for source builds].
- **Two active release lines** exist. CARLA 0.9.16 is built on Unreal Engine 4.26. CARLA 0.10.0 moves to Unreal Engine 5.5 with Lumen and Nanite rendering, introduces a native ROS 2 interface, and recommends at least 16 GB of VRAM. [progresscare](https://private.progresscare.co.uk/pgs/performance-her-latest-film-receiving-me69)[carla](https://carla.org/2024/12/19/release-0.10.0)
- Community guidance at the time recommended 0.9.x as the more stable choice because 0.10.x trailed it in simulator features, unless the 0.10 visuals were specifically wanted. Re-check feature parity for the release you plan to use. [github](https://github.com/autowarefoundation/autoware-projects/wiki/Running-CARLA-with-Autoware)
- CARLA is a **vehicle and traffic simulator**, not a general manipulator or legged-robot simulator.

**Architecture**

| Element | Role |
| --- | --- |
| Server (Unreal Engine) | Renders the world, runs vehicle physics, and hosts actors and sensors |
| Client API (Python, C++) | Spawns actors, attaches sensors, applies controls, ticks the world |
| Traffic Manager | Drives autopilot vehicles with configurable behavior and seeding |
| Maps | Unreal levels plus **OpenDRIVE** road network descriptions |
| Sensors | RGB, depth, semantic and instance segmentation, lidar, radar, GNSS, IMU, event camera, and others |
| ScenarioRunner, Scenic, Leaderboard | Scenario definition, scenario programs, and evaluation |
| ROS integration | External bridge for 0.9.x, native interface in 0.10.x |

**Refresher: OpenDRIVE** is an open XML standard for describing road networks (geometry, lanes, junctions, signals), which CARLA uses for waypoints, routing, and map-aware planning.

**Synchronous mode.** By default, the server runs freely and sensor data arrives asynchronously. For reproducible experiments, enable **synchronous mode** with a fixed time step $\Delta t$. The server then advances only when the client calls `world.tick()`, and a run of duration $T$ takes $n = \lceil T / \Delta t \rceil$ ticks. Sensor update periods should be integer multiples of $\Delta t$.

**Example: synchronous client with a camera and autopilot vehicle**

Blueprint names and attributes can differ across CARLA versions [Unverified: blueprint availability].

```python
import queue

import carla

client = carla.Client("localhost", 2000)
client.set_timeout(20.0)
world = client.get_world()

original_settings = world.get_settings()
settings = world.get_settings()
settings.synchronous_mode = True
settings.fixed_delta_seconds = 0.05            # 20 Hz simulation
world.apply_settings(settings)

traffic_manager = client.get_trafficmanager(8000)
traffic_manager.set_synchronous_mode(True)
traffic_manager.set_random_device_seed(0)      # reproducible traffic behavior

blueprints = world.get_blueprint_library()
vehicle_bp = blueprints.filter("vehicle.tesla.model3")[0]
spawn_point = world.get_map().get_spawn_points()[0]
vehicle = world.spawn_actor(vehicle_bp, spawn_point)
vehicle.set_autopilot(True, traffic_manager.get_port())

camera_bp = blueprints.find("sensor.camera.rgb")
camera_bp.set_attribute("image_size_x", "800")
camera_bp.set_attribute("image_size_y", "600")
camera_bp.set_attribute("fov", "90")
camera = world.spawn_actor(
    camera_bp, carla.Transform(carla.Location(x=1.5, z=2.4)), attach_to=vehicle
)
frames = queue.Queue()
camera.listen(frames.put)

try:
    for _ in range(200):                       # 10 s of simulated time
        frame_id = world.tick()                # returns the frame number just simulated
        image = frames.get(timeout=5.0)
        assert image.frame == frame_id         # sensor data matches the tick
finally:
    camera.stop()
    camera.destroy()
    vehicle.destroy()
    traffic_manager.set_synchronous_mode(False)
    world.apply_settings(original_settings)    # always restore asynchronous mode
```

**Server launch.** Headless servers typically use the off-screen rendering option, for example `-RenderOffScreen`, with a quality-level option to reduce GPU load. The launcher script name differs between the 0.9.x and 0.10.x lines [Unverified: current script names], so use the one in the release package.

**Strengths and limitations**

- Strengths: purpose-built autonomous-driving sensors, maps, traffic, and weather, an OpenDRIVE-based map pipeline, scenario tooling, and a large research community.
- Limitations: heavy GPU requirements (more so for the Unreal Engine 5 line), restricted to driving-style scenarios, and vehicle dynamics are less configurable than dedicated vehicle-dynamics tools. Synchronous-mode discipline is essential for reproducibility.

---

### Platform Comparison

| Aspect | Gazebo | Isaac Sim | Webots | CoppeliaSim | CARLA |
| --- | --- | --- | --- | --- | --- |
| Primary domain | General robotics | Robot learning, perception, digital twins | Education, mobile and general robotics | General robotics, prototyping | Autonomous driving |
| License | Apache-2.0 [Unverified: check per library] | Apache-2.0 source plus separate terms for required components | Apache-2.0 | Dual: commercial or GPL | MIT code, CC-BY assets [Unverified] |
| Physics | Pluggable (DART default, Bullet-based, others) | PhysX (GPU pipeline) | ODE fork | Selectable: MuJoCo, Bullet, ODE, Vortex, Newton | Unreal vehicle physics |
| Rendering | Ogre2-based | RTX ray tracing (Omniverse) | Built-in OpenGL renderer | Built-in OpenGL renderer | Unreal Engine 4 or 5 |
| Scene format | SDF | OpenUSD | WBT and PROTO | TTT and TTM scene and model files | Unreal levels plus OpenDRIVE |
| Primary APIs | C++ plugins, gz-transport, ROS 2 | Python, Kit extensions, Isaac Lab | Controller API (many languages) | Embedded scripts, ZeroMQ remote API | Python and C++ client |
| ROS 2 integration | `ros_gz` bridge | Bridge extension | `webots_ros2` | ROS 2 plugin | Bridge (0.9.x), native (0.10.x) |
| GPU needs | Optional for sensors | Required (RTX class) | Optional | Optional | Required for rendering |
| Parallel environments | Multiple instances | Native, thousands on one GPU | Multiple instances | Multiple instances | Multiple server instances |
| Headless mode | Yes (server binary) | Yes | Yes | Yes | Yes (off-screen) |
| Typical strength | ROS ecosystem fit | Fidelity and scale | Ease of use | Engine flexibility | Driving realism |

```mermaid
flowchart TD
    A["Define the domain and goal"] --> B{"Autonomous driving with road networks and traffic?"}
    B -->|"Yes"| C["CARLA"]
    B -->|"No"| D{"Need thousands of parallel GPU environments or photorealistic sensors?"}
    D -->|"Yes"| E["Isaac Sim with Isaac Lab"]
    D -->|"No"| F{"Need deep ROS 2 integration and open plugin architecture?"}
    F -->|"Yes"| G["Gazebo"]
    F -->|"No"| H{"Need to compare physics engines on one model?"}
    H -->|"Yes"| I["CoppeliaSim"]
    H -->|"No"| J{"Teaching or quick prototyping with built-in robots?"}
    J -->|"Yes"| K["Webots"]
    J -->|"No"| L["Prototype on two platforms and compare"]
```

---

### Sensor and Timing Fundamentals

**Camera model.** Most platforms render cameras with the **pinhole model**. A 3D point $(X, Y, Z)$ in the camera frame projects to pixel coordinates:

$$u = f_x \frac{X}{Z} + c_x, \qquad v = f_y \frac{Y}{Z} + c_y$$

The focal length in pixels follows from image width $W$ and horizontal field of view $\text{FOV}_h$:

$$f_x = \frac{W}{2\tan(\text{FOV}_h / 2)}$$

Lens distortion, rolling shutter, motion blur, and exposure are modeled differently (or not at all) on each platform.

**Range sensor model.** A simple lidar model adds Gaussian range noise and random dropout:

$$r_{\text{meas}} = r_{\text{true}} + \epsilon, \qquad \epsilon \sim \mathcal{N}(0, \sigma_r^2)$$

Calibrate $\sigma_r$, dropout rate, minimum range, and beam divergence against the real sensor's datasheet and logged data.

**Real-time factor and step cost.** **Refresher: the real-time factor (RTF)** is the ratio of simulated time to wall-clock time:

$$\text{RTF} = \frac{\Delta t_{sim}}{\Delta t_{wall}}$$

For a fixed physics step $h$, each step costs:

$$t_{step} = t_{\text{physics}} + t_{\text{sensors}} + t_{\text{render}} + t_{\text{io}}$$

so $\text{RTF} = h / t_{step}$. With $h = 1$ ms and $t_{step} = 0.5$ ms, $\text{RTF} = 2$. Rendering and inter-process communication frequently dominate, which is why disabling unused cameras and GUIs raises RTF dramatically.

**Sensor rates.** Choose sensor update rates $f_s$ as integer divisors of the physics rate $f_p = 1/h$, so that $f_s = f_p / k$ for integer $k$. Otherwise sensor timestamps jitter.

---

### Software Engineering Practices

**Isolate the platform behind an adapter.** A thin interface lets scenario definitions and tests run on several platforms and eases migration.

```python
import statistics
import time
from typing import Protocol, Sequence


class SimBackend(Protocol):
    dt: float                                   # simulated seconds per step

    def reset(self, seed: int) -> None: ...
    def step(self) -> None: ...
    def state(self) -> Sequence[float]: ...     # flat, SI-unit state vector
    def close(self) -> None: ...


def measure_rtf(backend: SimBackend, steps: int = 2000, warmup: int = 200,
                trials: int = 5) -> tuple[float, float]:
    """Return (mean RTF, standard deviation) over repeated trials."""
    values = []
    for trial in range(trials):
        backend.reset(seed=trial)
        for _ in range(warmup):                 # exclude start-up and caching effects
            backend.step()
        t0 = time.perf_counter()
        for _ in range(steps):
            backend.step()
        wall = time.perf_counter() - t0
        values.append(steps * backend.dt / wall)
    return statistics.mean(values), statistics.stdev(values)


def assert_deterministic(make_backend, steps: int = 500, seed: int = 7,
                         tol: float = 1e-9) -> None:
    """Two runs with the same seed must produce the same trajectory."""
    traces = []
    for _ in range(2):
        backend = make_backend()
        backend.reset(seed)
        for _ in range(steps):
            backend.step()
        traces.append(list(backend.state()))
        backend.close()
    assert all(abs(a - b) <= tol for a, b in zip(*traces))
```

**Headless commands by platform** (verify flags for your version)

| Platform | Headless pattern |
| --- | --- |
| Gazebo | `gz sim -s -r --iterations N world.sdf` |
| Isaac Sim | `SimulationApp({"headless": True})` in a standalone Python script |
| Webots | `webots --mode=fast --no-rendering --batch world.wbt` |
| CoppeliaSim | Headless startup option plus a remote-API or embedded-script driver |
| CARLA | Server with off-screen rendering, client in synchronous mode |

**Practices**

- **Pin versions** of the platform, plugins, bindings, and assets. Container images make this practical. GPU-based platforms need GPU-capable CI runners and matching drivers.
- **Use simulated time everywhere** (`use_sim_time` in ROS 2, stepping or synchronous modes in CoppeliaSim and CARLA, `robot.step` in Webots). Never let the system under test read the wall clock.
- **Fix the physics step and seed all random sources**, including traffic, domain randomization, and noise models. Reproducibility holds within one software, hardware, and driver configuration, not across them.
- **Describe scenarios as data** (files with parameters, initial conditions, faults, and pass/fail criteria) separate from platform-specific scene files, so one scenario can drive several platforms.
- **Version scene assets** (SDF, USD, WBT, TTT, maps) alongside code, and lint them in CI (for example, load and step each asset for a short run and check for NaNs, penetrations, and missing meshes).
- **Record traces** (state, sensor streams, simulator logs) for every failed run so failures can be replayed.
- **Record platform configuration** (versions, physics engine, step size, solver settings, render settings) with every result.
- **Cross-check platforms.** Run the same analytic scenario (free fall, pendulum, sliding friction) on each platform in use, and compare against closed-form solutions to catch configuration errors before they affect results.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating the platform as a source of ground truth | Controllers tuned to simulator artifacts | Validate against real data and analytic cases |
| Wall-clock dependence in the system under test | Non-reproducible, speed-dependent behavior | Use simulated time and stepping or synchronous modes |
| Rendering on in batch runs | Slow runs, wasted GPU | Disable GUI and unused sensors; use headless modes |
| Mixing coordinate and unit conventions | Silent transform and scale errors | Normalize frames and units at the adapter layer |
| Unvalidated sensor models | Perception results do not transfer | Calibrate noise, latency, field of view, and dropout |
| Platform upgrades without regression runs | Silent behavior changes | Pin versions; rerun golden scenarios after upgrades |
| Asynchronous CARLA or sensor streams | Misaligned frames and flaky tests | Synchronous mode with frame-matched sensor queues |
| Underestimating GPU memory for large scenes | Crashes or slowdowns | Profile memory; reduce environments, resolution, or sensor count |
| Ignoring licensing for redistribution | Compliance risk | Review license terms before shipping or hosting simulators as a service |
| Choosing by visual appeal alone | Wrong fidelity for the question | Pick the platform per question: contact, perception, scale, or integration |

---

### Conclusion

Gazebo, Isaac Sim, Webots, CoppeliaSim, and CARLA cover different regions of the simulation design space. Gazebo offers an open, modular, ROS-centered suite. Isaac Sim offers GPU-accelerated physics and ray-traced sensing for robot learning and perception at scale. Webots offers an approachable, controller-based environment for education and moderate-fidelity work. CoppeliaSim offers a flexible, multi-engine, scriptable workbench. CARLA offers an autonomous-driving world with traffic, maps, and sensors. Whichever platform is chosen, credible results require simulated-time discipline, fixed and seeded execution, calibrated sensor and physics models, pinned versions, and validation against analytic cases and real hardware data.

**Next Steps**

- Build the same simple robot scenario (driving to a goal with a range sensor) on two platforms and compare trajectories and real-time factors using the adapter interface above.
- Add a headless regression job that loads every scene asset, runs a short simulation, and checks for numerical and geometric defects.
- Calibrate one sensor model against logged hardware data and document the validity range.
- Evaluate a parallel-environment workflow for a learning task and measure throughput against GPU memory.
- Review license terms for every platform component that would be redistributed or hosted.

**Related Topics**

- Physics Engines and Contact Modeling
- Robot Description Formats (URDF, SDF, MJCF, USD)
- ROS 2 Simulation Integration and Clock Synchronization
- Sensor Modeling and Calibration
- GPU-Accelerated Parallel Simulation for Learning
- Scenario Description and Coverage for Autonomous Driving
- Digital Twin Synchronization and Calibration
- Simulation Regression Testing in CI