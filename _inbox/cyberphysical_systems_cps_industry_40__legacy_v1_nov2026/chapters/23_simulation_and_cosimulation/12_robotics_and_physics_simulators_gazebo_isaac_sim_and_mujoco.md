## Robotics and Physics Simulators: Gazebo, Isaac Sim, and MuJoCo


### Overview and Motivation

**Robotics and physics simulators** execute a numerical model of rigid and articulated bodies, contacts, actuators, and sensors so that robot software, control policies, and system designs can be tested without hardware. In a Cyber-Physical Systems (CPS) and Industry 4.0 setting they play three roles:

1. **Virtual commissioning and software-in-the-loop (SIL) testing.** The full robot software stack runs against a simulated plant.
2. **Policy training.** Thousands of parallel simulated robots generate experience for reinforcement learning (RL) and imitation learning.
3. **Digital-twin components.** A physics model of a cell, a gripper, or a mobile robot is one federate or component in a larger co-simulation.

This article covers three widely used simulators, which represent different design philosophies:

| Simulator | Design philosophy |
| --- | --- |
| **Gazebo** | Modular, plugin-based, ROS-centred robotics simulator with swappable physics and rendering engines |
| **MuJoCo** | Compact, fast, contact-accurate physics engine for control and learning, with GPU backends for batch simulation |
| **Isaac Sim** | GPU-centred, USD-based platform with photorealistic rendering, synthetic data generation, and a robot-learning ecosystem |

**Key Points**

- These tools differ more in *workflow and ecosystem* than in the underlying rigid-body mathematics. All three integrate equations of motion with a contact model at a fixed or variable step.
- Choose by the question being asked: system integration (Gazebo), contact-rich control and algorithm research (MuJoCo), or perception-heavy and large-scale GPU workflows (Isaac Sim).
- No simulator removes the **sim-to-real gap**. Credibility requires system identification, randomization, and validation against hardware.

### Version and Status Snapshot

This area changes quickly. The points below come from sources checked at the time of writing and should be re-verified before committing to a toolchain.

- **Gazebo.** The Gazebo Sim 10.x line was at version 10.4.0, dated 2026-06-03, with earlier 10.x releases through the spring. Gazebo Jetty is announced as the latest long-term support release. Gazebo Classic reached end-of-life in January 2025, and users are urged to migrate to the new Gazebo. Earlier named releases (Harmonic, Ionic) remain in use [Unverified: check each release's support window and its pairing with ROS 2 distributions]. [gazebosim.org +2](https://gazebosim.org/libs/sim/)
- **MuJoCo.** MuJoCo Warp was officially released with version 3.5.0 on February 12, 2026. Version 3.7.0 added a DC-motor actuator model. One reference lists 3.14.0 as the stable release dated September 22, 2026. The project targets frequent releases, so check the changelog for the current version. [mujoco.readthedocs.io +2](https://mujoco.readthedocs.io/en/3.5.0/_sources/changelog.rst.txt)
- **Isaac Sim and Newton.** Newton 1.0, Isaac Sim 6.0, and Isaac Lab 3.0 were presented as available releases around NVIDIA GTC in March 2026. Newton is an open-source physics engine built on NVIDIA Warp and OpenUSD, co-developed with Google DeepMind and Disney Research under the Linux Foundation. Isaac Lab's Newton integration was described as experimental in its 3.0 Beta release. [nvidia expands physical ai toolkit for robotics during national robotics week +2](https://neuronfeed.com/news/nvidia-expands-physical-ai-toolkit-for-robotics-during-national-robotics-week)

### Fundamentals of Robotics Physics Simulation

#### Equations of Motion

A robot is modelled as a multibody system in generalized coordinates $q$ with velocities $v$. The standard rigid-body dynamics are:

$$M(q)\,\dot{v} + c(q,v) = \tau + J(q)^T f$$

where $M$ is the joint-space inertia matrix, $c$ collects Coriolis, centrifugal, and gravity terms, $\tau$ is the actuator and passive joint force, $J$ is the constraint Jacobian, and $f$ is the constraint force (contacts, joint limits, equality constraints).

#### Contact Handling

Contact is the hardest part of the model. Three families of formulations appear across engines:

| Formulation | Idea | Typical consequence |
| --- | --- | --- |
| **Complementarity (LCP-style)** | Contact force and gap satisfy $0 \le \lambda \perp \phi \ge 0$ with friction cones | Physically strict; can be non-unique or hard to solve with friction |
| **Soft or regularized constraints** | Constraint forces come from a convex optimization with a regularizer | Always solvable and smooth; penetration and softness are tunable parameters |
| **Penalty (spring-damper)** | Force proportional to penetration | Simple; stiff, so small time steps are needed |

MuJoCo uses the convex, soft-constraint family. In simplified form, the constraint-consistent acceleration $a$ minimizes a convex objective:

$$\min_{a}\ \tfrac{1}{2}\,(a - a_{\text{free}})^T M\,(a - a_{\text{free}}) + s(Ja - a_{\text{ref}})$$

where $a_{\text{free}}$ is the acceleration without constraints, $s$ is a convex constraint cost, and $a_{\text{ref}}$ is a reference acceleration that behaves like a spring-damper pulling violated constraints back. This is a conceptual summary and omits impedance scaling and cone details.

#### Time Integration and Real-Time Factor

Simulators advance state with a step size $\Delta t$. Two quantities matter in practice:

$$\text{RTF} = \frac{\Delta t_{\text{sim}}}{\Delta t_{\text{wall}}}, \qquad \text{throughput} = N_{\text{envs}} \times \text{steps per second}$$

A real-time factor (RTF) of 1 means simulated time keeps pace with wall-clock time. RTF matters for hardware-in-the-loop and interactive work. Aggregate throughput matters for RL training, where many environments run in parallel on a GPU.

#### Sensors and Rendering

Physics engines produce state. Sensors turn that state into measurements (IMU, joint encoders, force-torque, lidar, depth and RGB cameras). Physics-only sensors are cheap. Ray-cast and rendered sensors depend on the rendering backend, so simulators differ more in sensor fidelity than in dynamics.

### Comparison at a Glance

| Aspect | Gazebo | MuJoCo | Isaac Sim |
| --- | --- | --- | --- |
| Primary focus | Robot system simulation and ROS integration | Fast, accurate dynamics for control and learning | Photorealistic, GPU-scale robot simulation and synthetic data |
| Physics | Pluggable engines through `gz-physics` (for example DART, Bullet-based, trivial physics engine) | Own engine; CPU core plus JAX and Warp batch backends | PhysX by default; Newton backend added in recent versions |
| Rendering | Ogre-based `gz-rendering` | Lightweight OpenGL renderer; batch rendering for GPU backends | RTX ray-traced and path-traced rendering |
| Native model format | SDFormat (SDF) | MJCF (XML); URDF import | OpenUSD (USD) with URDF and MJCF importers |
| GPU parallelism | Limited; mostly one world per process | Strong through MJX and MuJoCo Warp | Strong through Isaac Lab and GPU PhysX |
| ROS 2 integration | First-class through `ros_gz` | Community packages | Bridge extension |
| Hardware demands | Modest | Modest (CPU) to GPU for batch | NVIDIA RTX GPU required |
| Typical user | Roboticist integrating software stacks | RL and control researcher | Perception, digital-twin, and large-scale learning teams |
| Licensing | Open source (Apache-2.0) | Open source (Apache-2.0) | Check current NVIDIA license terms [Unverified] |

(svg_diagram) The diagram below contrasts the layering of the three stacks.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Simulator Stack Comparison (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Simulator Stack Comparison (svg_diagram)</text>

<text x="130" y="55" text-anchor="middle" font-size="14" font-weight="bold">Gazebo</text>

<rect x="20" y="65" width="220" height="45" rx="6" fill="`#e8f1fb`" stroke="`#2b6cb0`" />

<text x="130" y="92" text-anchor="middle">Sim core: ECS + Systems</text>

<rect x="20" y="120" width="220" height="45" rx="6" fill="`#e8f1fb`" stroke="`#2b6cb0`" />

<text x="130" y="147" text-anchor="middle">gz-physics: DART / Bullet / TPE</text>

<rect x="20" y="175" width="220" height="45" rx="6" fill="`#e8f1fb`" stroke="`#2b6cb0`" />

<text x="130" y="202" text-anchor="middle">gz-rendering + gz-sensors</text>

<rect x="20" y="230" width="220" height="45" rx="6" fill="`#e8f1fb`" stroke="`#2b6cb0`" />

<text x="130" y="257" text-anchor="middle">gz-transport + ros_gz bridge</text>

<text x="380" y="55" text-anchor="middle" font-size="14" font-weight="bold">MuJoCo</text>

<rect x="270" y="65" width="220" height="45" rx="6" fill="`#e6f6ec`" stroke="`#2f855a`" />

<text x="380" y="92" text-anchor="middle">MJCF / URDF / MjSpec models</text>

<rect x="270" y="120" width="220" height="45" rx="6" fill="`#e6f6ec`" stroke="`#2f855a`" />

<text x="380" y="147" text-anchor="middle">Engine: mjModel + mjData (C API)</text>

<rect x="270" y="175" width="220" height="45" rx="6" fill="`#e6f6ec`" stroke="`#2f855a`" />

<text x="380" y="202" text-anchor="middle">Backends: CPU, MJX, MuJoCo Warp</text>

<rect x="270" y="230" width="220" height="45" rx="6" fill="`#e6f6ec`" stroke="`#2f855a`" />

<text x="380" y="257" text-anchor="middle">Python bindings, viewer, Playground</text>

<text x="630" y="55" text-anchor="middle" font-size="14" font-weight="bold">Isaac Sim</text>

<rect x="520" y="65" width="220" height="45" rx="6" fill="`#f3e8fb`" stroke="`#6b46c1`" />

<text x="630" y="92" text-anchor="middle">OpenUSD stage + Omniverse Kit</text>

<rect x="520" y="120" width="220" height="45" rx="6" fill="`#f3e8fb`" stroke="`#6b46c1`" />

<text x="630" y="147" text-anchor="middle">PhysX (GPU) + Newton backend</text>

<rect x="520" y="175" width="220" height="45" rx="6" fill="`#f3e8fb`" stroke="`#6b46c1`" />

<text x="630" y="202" text-anchor="middle">RTX renderer + Replicator</text>

<rect x="520" y="230" width="220" height="45" rx="6" fill="`#f3e8fb`" stroke="`#6b46c1`" />

<text x="630" y="257" text-anchor="middle">ROS 2 bridge + Isaac Lab</text>

<text x="380" y="310" text-anchor="middle" font-style="italic" fill="`#555555`">Layers are simplified; each stack has additional components</text>

</svg>

### Gazebo

#### Architecture

**Refresher: Entity Component System (ECS).** An ECS stores simulation data as *entities* (bare identifiers), *components* (plain data attached to entities, such as a pose or a joint velocity), and *systems* (logic that reads and writes components every step). Gazebo Sim uses this pattern, so features such as physics stepping, sensor generation, and robot controllers are all systems loaded as plugins.

| Library | Role |
| --- | --- |
| `gz-sim` | Simulation core: ECS, world loading, system plugins, server and GUI |
| `gz-physics` | Abstraction over physics engines through plugin implementations |
| `gz-rendering` | Rendering abstraction (the Ogre-based engine is the common default) |
| `gz-sensors` | Sensor models (camera, lidar, IMU, and others) |
| `gz-transport` | Message passing between simulation, GUI, and external tools |
| `gz-msgs` | Protobuf message definitions for the transport layer |
| `gz-gui` | Plugin-based graphical interface |
| `sdformat` | Parser and specification for SDF world and model files |
| Gazebo Fuel | Online library of models and worlds |
| `ros_gz` | Packages that bridge Gazebo to ROS 2 and launch the simulator from ROS |

Gazebo Sim derives from Gazebo Classic and offers access to multiple physics engines, plugin-based graphical interfaces, a model library, and socket-based message passing so simulation can run on remote servers. [gazebosim](https://gazebosim.org/libs/sim/)

#### Physics Engines

Gazebo selects the physics engine at run time through a plugin. Commonly available choices are:

| Engine plugin | Characteristics |
| --- | --- |
| DART | Default in many releases; reduced-coordinate articulated dynamics |
| Bullet and Bullet-Featherstone | Maximal-coordinate and reduced-coordinate variants |
| TPE (Trivial Physics Engine) | Kinematic motion only; no dynamics. Useful for fast, simple scenes |

Which engines are available, and how complete their feature support is, varies by Gazebo release and by installed packages [Unverified: check the feature table of the release in use].

#### Key Concepts

- **World:** a simulation scene containing models, lights, physics settings, and system plugins.
- **Model, link, joint, collision, visual, sensor:** the SDF building blocks.
- **Systems:** plugins loaded at world or model scope, for example the physics system, the sensors system, user commands, the scene broadcaster, and robot controllers such as a differential-drive system.
- **Transport topics and services:** every piece of simulation state flows over named topics. Services control the simulation, for example pausing or stepping.

#### Example: Differential-Drive Robot World (SDF)

This world defines a ground plane and a two-wheeled robot with a built-in differential-drive controller. SDF version numbers and plugin names vary slightly across Gazebo releases, so check the documentation for the release in use.

```xml
<?xml version="1.0" ?>
<sdf version="1.9">
  <world name="diffdrive_world">
    <physics name="1ms" type="ignored">
      <max_step_size>0.001</max_step_size>
      <real_time_factor>1.0</real_time_factor>
    </physics>

    <plugin filename="gz-sim-physics-system"
            name="gz::sim::systems::Physics"/>
    <plugin filename="gz-sim-user-commands-system"
            name="gz::sim::systems::UserCommands"/>
    <plugin filename="gz-sim-scene-broadcaster-system"
            name="gz::sim::systems::SceneBroadcaster"/>
    <plugin filename="gz-sim-sensors-system"
            name="gz::sim::systems::Sensors">
      <render_engine>ogre2</render_engine>
    </plugin>

    <light type="directional" name="sun">
      <direction>-0.5 0.1 -0.9</direction>
    </light>

    <model name="ground_plane">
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

    <model name="vehicle">
      <pose>0 0 0 0 0 0</pose>

      <link name="chassis">
        <pose>0 0 0.1 0 0 0</pose>
        <inertial>
          <mass>5.0</mass>
          <inertia>
            <ixx>0.0208</ixx><iyy>0.0708</iyy><izz>0.0833</izz>
          </inertia>
        </inertial>
        <collision name="collision">
          <geometry><box><size>0.4 0.2 0.1</size></box></geometry>
        </collision>
        <visual name="visual">
          <geometry><box><size>0.4 0.2 0.1</size></box></geometry>
        </visual>
      </link>

      <link name="left_wheel">
        <pose>0 0.15 0.1 0 0 0</pose>
        <inertial>
          <mass>0.5</mass>
          <inertia>
            <ixx>0.001354</ixx><iyy>0.0025</iyy><izz>0.001354</izz>
          </inertia>
        </inertial>
        <collision name="collision">
          <pose>0 0 0 -1.5707 0 0</pose>
          <geometry><cylinder><radius>0.1</radius><length>0.05</length></cylinder></geometry>
          <surface><friction><ode><mu>1.0</mu><mu2>1.0</mu2></ode></friction></surface>
        </collision>
        <visual name="visual">
          <pose>0 0 0 -1.5707 0 0</pose>
          <geometry><cylinder><radius>0.1</radius><length>0.05</length></cylinder></geometry>
        </visual>
      </link>

      <link name="right_wheel">
        <pose>0 -0.15 0.1 0 0 0</pose>
        <inertial>
          <mass>0.5</mass>
          <inertia>
            <ixx>0.001354</ixx><iyy>0.0025</iyy><izz>0.001354</izz>
          </inertia>
        </inertial>
        <collision name="collision">
          <pose>0 0 0 -1.5707 0 0</pose>
          <geometry><cylinder><radius>0.1</radius><length>0.05</length></cylinder></geometry>
          <surface><friction><ode><mu>1.0</mu><mu2>1.0</mu2></ode></friction></surface>
        </collision>
        <visual name="visual">
          <pose>0 0 0 -1.5707 0 0</pose>
          <geometry><cylinder><radius>0.1</radius><length>0.05</length></cylinder></geometry>
        </visual>
      </link>

      <link name="caster">
        <pose>-0.15 0 0.05 0 0 0</pose>
        <inertial>
          <mass>0.1</mass>
          <inertia><ixx>0.0001</ixx><iyy>0.0001</iyy><izz>0.0001</izz></inertia>
        </inertial>
        <collision name="collision">
          <geometry><sphere><radius>0.05</radius></sphere></geometry>
          <surface><friction><ode><mu>0.0</mu><mu2>0.0</mu2></ode></friction></surface>
        </collision>
        <visual name="visual">
          <geometry><sphere><radius>0.05</radius></sphere></geometry>
        </visual>
      </link>

      <joint name="left_wheel_joint" type="revolute">
        <parent>chassis</parent><child>left_wheel</child>
        <axis><xyz>0 1 0</xyz></axis>
      </joint>
      <joint name="right_wheel_joint" type="revolute">
        <parent>chassis</parent><child>right_wheel</child>
        <axis><xyz>0 1 0</xyz></axis>
      </joint>
      <joint name="caster_joint" type="fixed">
        <parent>chassis</parent><child>caster</child>
      </joint>

      <plugin filename="gz-sim-diff-drive-system"
              name="gz::sim::systems::DiffDrive">
        <left_joint>left_wheel_joint</left_joint>
        <right_joint>right_wheel_joint</right_joint>
        <wheel_separation>0.3</wheel_separation>
        <wheel_radius>0.1</wheel_radius>
        <topic>cmd_vel</topic>
        <odom_topic>odom</odom_topic>
        <frame_id>odom</frame_id>
        <child_frame_id>chassis</child_frame_id>
      </plugin>
    </model>
  </world>
</sdf>
```

**Running and driving the world**

```bash
# Run with GUI, start unpaused
gz sim -r diffdrive.sdf

# Headless server only (no GUI)
gz sim -s -r diffdrive.sdf

# List topics, then command the robot
gz topic -l
gz topic -t /cmd_vel -m gz.msgs.Twist -p 'linear: {x: 0.5}, angular: {z: 0.2}'
```

**Explanation.** The `Physics` system steps dynamics, `SceneBroadcaster` publishes state to the GUI, `Sensors` generates rendered sensor data, and `DiffDrive` converts a velocity command into wheel joint commands using the wheel separation and radius. The wheel inertia is written about the wheel's own frame, with the spin axis along $y$. The caster has zero friction so it does not resist turning.

#### ROS 2 Integration with `ros_gz`

The bridge translates between Gazebo transport messages and ROS 2 messages. In the argument syntax, `[` forwards Gazebo to ROS, `]` forwards ROS to Gazebo, and `@` is bidirectional.

```python
from launch import LaunchDescription
from launch.actions import ExecuteProcess
from launch_ros.actions import Node


def generate_launch_description():
    sim = ExecuteProcess(
        cmd=["gz", "sim", "-r", "diffdrive.sdf"], output="screen")

    bridge = Node(
        package="ros_gz_bridge",
        executable="parameter_bridge",
        arguments=[
            "/cmd_vel@geometry_msgs/msg/Twist]gz.msgs.Twist",
            "/odom@nav_msgs/msg/Odometry[gz.msgs.Odometry",
            "/clock@rosgraph_msgs/msg/Clock[gz.msgs.Clock",
        ],
        output="screen",
    )
    return LaunchDescription([sim, bridge])
```

ROS 2 nodes that consume simulated data should set `use_sim_time` to true so they follow the bridged `/clock` instead of wall-clock time. Pairings between Gazebo releases and ROS 2 distributions are documented per release and have changed over time [Unverified: confirm the supported pairing for your distribution].

#### Controlling Simulation Time

External programs can pause, resume, and single-step Gazebo through its world-control service. This is the hook a co-simulation master uses.

```bash
# Pause, then advance exactly 10 physics steps
gz service -s /world/diffdrive_world/control \
  --reqtype gz.msgs.WorldControl --reptype gz.msgs.Boolean \
  --timeout 3000 --req 'pause: true'

gz service -s /world/diffdrive_world/control \
  --reqtype gz.msgs.WorldControl --reptype gz.msgs.Boolean \
  --timeout 3000 --req 'multi_step: 10'
```

**Strengths and limitations**

| Strengths | Limitations |
| --- | --- |
| Deep ROS 2 integration and a large community model library | Limited native GPU-parallel simulation; scaling usually means many processes |
| Modular architecture; custom systems, sensors, and physics plugins | Dynamics fidelity and feature coverage depend on the chosen engine |
| Runs on modest hardware and headless servers | Rendering and sensor realism lag RTX-based tools |
| SDF is an open, well-specified format | Contact-rich manipulation is generally less robust than in dedicated engines [Inference] |

### MuJoCo

#### Design

MuJoCo (Multi-Joint dynamics with Contact) is a physics engine with a C API, written for model-based control and later widely adopted for RL. Its core design points are:

- **Generalized coordinates** with efficient recursive algorithms for articulated bodies.
- **Soft, convex contact** that is always solvable and differentiable-friendly.
- **Compiled models:** an MJCF file (or URDF) is compiled into an immutable `mjModel`, and all mutable state lives in `mjData`. This split makes it easy to run many `mjData` instances against one model and to copy or reset state cheaply.
- **A small set of building blocks:** bodies, joints, geoms, sites, tendons, actuators, sensors, equality constraints, and deformable (flex) objects.

#### Solver and Integrator Options

| Option | Choices | Notes |
| --- | --- | --- |
| Constraint solver | PGS, CG, Newton | Newton is typically the accurate default for small and medium systems |
| Friction cone | Pyramidal, elliptic | Elliptic is more physically faithful; pyramidal is cheaper |
| Integrator | Euler, RK4, implicit, implicitfast | Implicit variants improve stability with stiff velocity-dependent forces such as damping |
| Time step | Set by `timestep` in `<option>` | The default is 0.002 s; stiffer contacts or high-gain actuators need smaller steps |

Default values and available options can change between releases, so confirm them in the documentation for the version in use.

The soft-contact parameters `solref` and `solimp` set how quickly constraint violations are corrected and how stiff contacts appear. By default `solref` is a time constant of 0.02 s with critical damping. A time constant shorter than about twice the step size is not meaningful, so contact tuning is tied to the time step.

#### Example: Actuated Pendulum (MJCF)

```xml
<mujoco model="pendulum">
  <option timestep="0.002" integrator="implicitfast"/>
  <worldbody>
    <geom name="floor" type="plane" size="2 2 0.1"/>
    <body name="link" pos="0 0 1">
      <joint name="hinge" type="hinge" axis="0 1 0" damping="0.05"/>
      <geom name="rod" type="capsule" fromto="0 0 0 0 0 -0.5"
            size="0.02" mass="1"/>
    </body>
  </worldbody>
  <actuator>
    <motor name="torque" joint="hinge" gear="1"
           ctrllimited="true" ctrlrange="-2 2"/>
  </actuator>
  <sensor>
    <jointpos name="q" joint="hinge"/>
    <jointvel name="dq" joint="hinge"/>
  </sensor>
</mujoco>
```

#### Example: Python Simulation with a PD Controller

```python
import numpy as np
import mujoco

XML = open("pendulum.xml").read()
model = mujoco.MjModel.from_xml_string(XML)
data = mujoco.MjData(model)

kp, kd, q_ref = 8.0, 0.8, 0.6
n_steps = int(5.0 / model.opt.timestep)
log = np.zeros(n_steps)

for i in range(n_steps):
    q, dq = data.sensordata[0], data.sensordata[1]
    data.ctrl[0] = kp * (q_ref - q) - kd * dq   # PD law, clipped by ctrlrange
    mujoco.mj_step(model, data)
    log[i] = data.qpos[0]

print(f"final angle = {log[-1]:.3f} rad (reference {q_ref} rad)")
```

**Output** (illustrative)



```
final angle = 0.460 rad (reference 0.6 rad)
```

**Explanation.** A pure PD controller cannot cancel a constant gravity torque, so the angle settles below the reference. Balancing $k_p(q_{\text{ref}} - q) = m g\, l_c \sin q$ with $m=1$ kg and a centre of mass at $l_c = 0.25$ m gives an equilibrium near 0.46 rad. Adding an integral term or gravity compensation removes the offset. The torque limit of 2 N·m is not reached at this equilibrium.

#### Batch Simulation on GPU: MJX and MuJoCo Warp

For RL, running thousands of environments in parallel matters more than single-environment speed. MuJoCo offers GPU paths through **MuJoCo XLA (MJX)**.

**Refresher: JAX and Warp.** JAX is a Python array framework that compiles functions for CPU, GPU, or TPU and supports automatic vectorization (`vmap`) and differentiation. NVIDIA Warp is a Python framework for writing GPU kernels that are compiled just in time, and it targets NVIDIA GPUs.

MJX exposes a JAX API over two implementations: a pure JAX re-implementation and a Warp implementation, MJX-Warp, which targets NVIDIA GPUs and addresses performance bottlenecks around contacts and constraints in the JAX version. MuJoCo Playground, a collection of RL environments, reports MuJoCo Warp support, with some manipulation environments showing higher throughput than the JAX path. [readthedocs](https://mujoco.readthedocs.io/en/stable/mjx.html)[github](https://github.com/google-deepmind/mujoco_playground/discussions/197)

```python
import jax
import jax.numpy as jnp
import mujoco
from mujoco import mjx

mj_model = mujoco.MjModel.from_xml_string(open("pendulum.xml").read())
mjx_model = mjx.put_model(mj_model)            # JAX implementation by default


def rollout(q0, steps=500):
    d = mjx.make_data(mj_model)
    d = d.replace(qpos=d.qpos.at[0].set(q0))

    def body(d, _):
        d = d.replace(ctrl=jnp.zeros(1))
        d = mjx.step(mjx_model, d)
        return d, d.qpos[0]

    _, traj = jax.lax.scan(body, d, None, length=steps)
    return traj


batched_rollout = jax.jit(jax.vmap(rollout))
trajs = batched_rollout(jnp.linspace(-1.0, 1.0, 4096))   # 4096 parallel rollouts
print(trajs.shape)                                         # (4096, 500)
```

To use the Warp implementation, the model and data are created with an implementation argument and capacity hints, following the MJX documentation for the installed version:

```python
# pip install mujoco-mjx[warp]
mjx_model = mjx.put_model(mj_model, impl='warp')
mjx_data = mjx.make_data(mj_model, impl='warp', naconmax=naconmax, njmax=njmax)
```

`naconmax` and `njmax` bound the number of contacts and constraint rows per environment, so they must be sized for the worst case in the scene. Feature parity between MJX and CPU MuJoCo is not complete, so check the supported features for the version in use.

#### Ecosystem Highlights

- **Python bindings and viewers:** the `mujoco` package ships bindings and an interactive viewer (the passive viewer can be driven from a user loop).
- **`MjSpec`:** programmatic model editing, and model loading from URDF.
- **State access:** `mj_getState` and `mj_setState` capture and restore the full physics state, which supports rollback in co-simulation and planning.
- **Actuator models:** version 3.7.0 added a DC-motor actuator with optional electrical dynamics, cogging torque, thermal effects, and friction modelling, which helps close the actuator part of the sim-to-real gap. [readthedocs](https://mujoco.readthedocs.io/en/3.7.0/changelog.html)
- **Interoperability:** a conversion tool, gz-mujoco, translates in both directions between SDFormat and MJCF. [github](https://github.com/jvlmdr/mujoco)
- **Learning frameworks:** DeepMind Control Suite, Gymnasium environments, MuJoCo Playground, and MuJoCo MPC (a sampling-based predictive control framework) build on MuJoCo.

**Strengths and limitations**

| Strengths | Limitations |
| --- | --- |
| Fast, stable contact dynamics; small, readable models | Rendering is basic compared with RTX tools |
| Deterministic CPU behaviour for fixed inputs on a fixed platform | GPU backends do not yet match every CPU feature |
| Convenient state get/set and derivative utilities for control | No built-in ROS integration or large asset library |
| Strong RL and control research ecosystem | Sensor models (camera, lidar) are simpler than in dedicated platforms |

### Isaac Sim

#### Architecture

**Refresher: OpenUSD.** Universal Scene Description (OpenUSD) is a scene description framework for composing 3D scenes from layered, referenceable assets. A *stage* holds a hierarchy of *prims* (objects) with typed *attributes* and *schemas* (for example the physics schemas that mark a prim as a rigid body or a collider).

Isaac Sim is an application and framework built on NVIDIA Omniverse Kit. Its main building blocks are:

| Component | Role |
| --- | --- |
| **OpenUSD stage** | Single source of truth for scene geometry, materials, and physics properties |
| **PhysX** | GPU-accelerated rigid-body and articulation dynamics (default) |
| **Newton backend** | Alternative GPU physics engine built on Warp; selectable in recent releases |
| **RTX renderer** | Ray-traced rendering for cameras and lidar-like sensors |
| **Replicator** | Synthetic data generation with domain randomization |
| **OmniGraph** | Visual and scripted dataflow graphs for sensors, ROS publishers, and controllers |
| **ROS 2 bridge extension** | Publishes and subscribes ROS 2 topics from the simulation |
| **Isaac Lab** | Separate open-source framework for robot learning built on top of Isaac Sim |

Isaac Sim's multiple-backend support covers both PhysX and Newton, so an asset authored in Isaac Sim can move to Isaac Lab for reinforcement learning without physics-specific rework, and the new importers produce assets structured for several backends. The 6.0 release notes state that URDF and MJCF importers output backend-switchable assets, robot setup tools support Newton, and SIL workflows can test full robot software stacks, including Isaac Lab policies, against Newton. They also state that only Newton's MJWarp solver is currently supported in Isaac Sim. [github](https://github.com/isaac-sim/IsaacSim/discussions/538)[nvidia](https://forums.developer.nvidia.com/t/isaac-sim-6-0-general-availability/372621)

#### Newton

**Newton** is an open-source GPU physics engine for robotics. It bundles several solvers behind one API and builds on Warp and OpenUSD. It integrates with Isaac Lab as a physics and camera-sensor backend, and in an RL workflow everything above the physics layer (task definition, training loop, observations, rewards) stays the same. One report describes it as a swappable backend in Isaac Lab 3.0 and Isaac Sim 6.0, which lets teams author environments once and validate across physics engines. Benchmark claims in press coverage depend on hardware and scenes and should be treated as [Unverified] until reproduced. [nvidia](https://developer.nvidia.com/blog/newton-adds-contact-rich-manipulation-and-locomotion-capabilities-for-industrial-robotics)[mexc](https://www.mexc.com/news/942613)

#### Workflow

```mermaid
flowchart LR
    A[CAD or URDF or MJCF robot description] --> B[Importer to USD asset]
    B --> C[Isaac Sim stage: scene, sensors, physics backend]
    C --> D[Replicator: randomization and synthetic data]
    C --> E[Isaac Lab: parallel environments and RL training]
    E --> F[Trained policy]
    F --> G[SIL test in Isaac Sim with robot software stack]
    G --> H[ROS 2 bridge to real controller or hardware-in-the-loop]
    D --> I[Perception model training]
```

#### Example: Standalone Python Script (Rigid Body Drop)

This script builds a small scene directly with USD physics schemas. Module and extension names have changed across Isaac Sim releases (for example the ROS 2 bridge extension's name), so check the documentation for the installed version.

```python
from isaacsim import SimulationApp

simulation_app = SimulationApp({"headless": True})   # must precede other Omniverse imports

import omni.usd
import omni.timeline
from pxr import Usd, UsdGeom, UsdPhysics, Gf, Sdf

omni.usd.get_context().new_stage()
stage = omni.usd.get_context().get_stage()
UsdGeom.SetStageUpAxis(stage, UsdGeom.Tokens.z)
UsdGeom.SetStageMetersPerUnit(stage, 1.0)

# Physics scene
scene = UsdPhysics.Scene.Define(stage, Sdf.Path("/World/PhysicsScene"))
scene.CreateGravityDirectionAttr(Gf.Vec3f(0.0, 0.0, -1.0))
scene.CreateGravityMagnitudeAttr(9.81)

# Static ground: a thin scaled cube whose top face sits at z = 0
ground = UsdGeom.Cube.Define(stage, "/World/Ground")
ground.GetSizeAttr().Set(1.0)
xf = UsdGeom.XformCommonAPI(ground)
xf.SetScale((20.0, 20.0, 0.1))
xf.SetTranslate((0.0, 0.0, -0.05))
UsdPhysics.CollisionAPI.Apply(ground.GetPrim())

# Dynamic box
box = UsdGeom.Cube.Define(stage, "/World/Box")
box.GetSizeAttr().Set(0.2)
UsdGeom.XformCommonAPI(box).SetTranslate((0.0, 0.0, 1.0))
UsdPhysics.CollisionAPI.Apply(box.GetPrim())
UsdPhysics.RigidBodyAPI.Apply(box.GetPrim())
UsdPhysics.MassAPI.Apply(box.GetPrim()).CreateMassAttr(1.0)

timeline = omni.timeline.get_timeline_interface()
timeline.play()
for _ in range(240):
    simulation_app.update()                      # advances physics and application
timeline.stop()

# Reading poses back through USD may return stale values depending on version and
# Fabric settings [Unverified]; training-grade code uses tensor-based physics views.
simulation_app.close()
```

**Explanation.** Physics behaviour is declared through USD schemas (`CollisionAPI`, `RigidBodyAPI`, `MassAPI`), not through simulator-specific objects. This is why the same asset can be reused by Isaac Lab and, with importers that produce backend-neutral structure, by different physics engines. For large-scale training the standard route is Isaac Lab, which configures the physics backend declaratively. The Newton-backed Isaac Lab setup is described as experimental in its 3.0 beta, with an installation extra selected through the `isaaclab.sh` script [Unverified: confirm current commands in the release documentation].

**Strengths and limitations**

| Strengths | Limitations |
| --- | --- |
| Photorealistic rendering and synthetic-data tooling for perception | Requires an NVIDIA RTX-class GPU; heavy install and memory footprint |
| GPU-parallel simulation and an integrated robot-learning stack | Steeper learning curve; APIs have changed notably between releases |
| USD as a scalable, composable scene format | Licensing and component terms need review for commercial use [Unverified] |
| Large library of robot and environment assets | GPU results may not be bit-reproducible across hardware [Inference] |

### Cross-Simulator Concerns

#### Model Interchange

| Format | Origin | Strengths | Gaps |
| --- | --- | --- | --- |
| **URDF** | ROS | Ubiquitous for robot description | No world description; limited physics parameters; tree structures only |
| **SDFormat** | Gazebo | Describes worlds, models, sensors, plugins; supports closed chains | Engine-specific extensions |
| **MJCF** | MuJoCo | Rich physics parameters (tendons, actuators, solver settings) | MuJoCo-specific |
| **USD** | Pixar / Omniverse | Composable scenes, schemas for physics and rendering | Large specification; tool support varies |

Conversion between formats is lossy at the edges: contact parameters, actuator models, and solver settings rarely map one to one. Converted models should be re-validated, not assumed equivalent.

#### Why the Same Robot Behaves Differently

Even with identical geometry and masses, trajectories differ because:

- Contact models differ (convex soft constraints versus complementarity versus penalty).
- Friction cone approximations differ (pyramidal versus elliptic).
- Integrators and default step sizes differ.
- Actuator models differ (ideal torque, position servos with gains, motor models).
- Default solver tolerances and iteration counts differ.

Cross-simulator comparison is therefore a useful diagnostic of **model-form uncertainty**, but it is not validation against reality.

### Use in CPS Co-Simulation and Digital Twins

**Refresher: co-simulation.** In co-simulation, separately developed simulators are coupled through a *master algorithm* that advances each component over a *communication step* and exchanges input and output variables between steps. The Functional Mock-up Interface (FMI) standardizes this exchange for components packaged as Functional Mock-up Units (FMUs).

#### Integration Patterns

| Pattern | Gazebo | MuJoCo | Isaac Sim |
| --- | --- | --- | --- |
| Middleware coupling | `ros_gz` and `gz-transport`; ROS 2 acts as the integration bus | Wrap in a ROS 2 or custom node | ROS 2 bridge extension |
| Master-driven stepping | World-control service (pause and `multi_step`) | Trivial: the caller invokes `mj_step` | Caller drives application updates in standalone mode |
| State save and restore | Limited; check release support [Unverified] | `mj_getState` and `mj_setState` | Scene reset support; full rollback is less direct [Inference] |
| FMU packaging | Not standard; requires an adapter [Inference] | Possible by wrapping the engine in an FMU adapter [Inference] | Possible with a heavier runtime; rarely practical [Inference] |
| HLA federate | Adapter federate that maps topics to FOM objects [Inference] | Adapter federate | Adapter federate |

MuJoCo's explicit, caller-controlled stepping and cheap state capture make it the easiest of the three to embed as a component under an external master. Gazebo fits ROS-centred systems. Isaac Sim fits cases where rendering fidelity or GPU-scale learning dominates.

(svg_diagram) The sequence below shows a fixed-step master coupling a simulated plant to a controller.

```mermaid
sequenceDiagram
    participant M as Master algorithm
    participant C as Controller component
    participant P as Physics simulator component
    M->>C: set inputs: measurements from previous step
    M->>P: set inputs: actuator commands from previous step
    M->>C: do step h
    M->>P: do step h
    C-->>M: get outputs: new actuator commands
    P-->>M: get outputs: new measurements
    Note over M: Exchange variables, advance communication time by h
    M->>M: repeat until end time
```

#### Example: MuJoCo as a Master-Driven Component

This sketch exposes a MuJoCo model through an FMI-like interface (`set_inputs`, `do_step`, `get_outputs`, state capture) and couples it to a controller using a Jacobi-style fixed-step master with zero-order-hold inputs.

```python
import numpy as np
import mujoco


class MuJoCoComponent:
    """Physics component with an FMI-like, master-driven interface."""

    def __init__(self, xml, comm_step):
        self.m = mujoco.MjModel.from_xml_string(xml)
        self.d = mujoco.MjData(self.m)
        ratio = comm_step / self.m.opt.timestep
        self.n_sub = int(round(ratio))
        assert abs(ratio - self.n_sub) < 1e-9, \
            "communication step must be an integer multiple of the physics step"
        self.spec = mujoco.mjtState.mjSTATE_FULLPHYSICS

    def set_inputs(self, u):
        self.d.ctrl[:] = u                       # held constant over the step

    def do_step(self):
        for _ in range(self.n_sub):
            mujoco.mj_step(self.m, self.d)

    def get_outputs(self):
        return self.d.sensordata.copy()          # [q, dq] in the pendulum model

    def get_state(self):
        s = np.empty(mujoco.mj_stateSize(self.m, self.spec))
        mujoco.mj_getState(self.m, self.d, s, self.spec)
        return s

    def set_state(self, s):                      # supports master-side rollback
        mujoco.mj_setState(self.m, self.d, s, self.spec)


class PDController:
    def __init__(self, kp, kd, q_ref):
        self.kp, self.kd, self.q_ref = kp, kd, q_ref
        self.y = np.zeros(1)

    def set_inputs(self, meas):
        self.meas = meas

    def do_step(self):
        q, dq = self.meas
        self.y = np.array([self.kp * (self.q_ref - q) - self.kd * dq])

    def get_outputs(self):
        return self.y


H = 0.01                                          # communication step (s)
plant = MuJoCoComponent(open("pendulum.xml").read(), H)
ctrl = PDController(8.0, 0.8, 0.6)

meas, cmd = plant.get_outputs(), np.zeros(1)
for k in range(int(5.0 / H)):
    plant.set_inputs(cmd)                         # Jacobi scheme: both use old values
    ctrl.set_inputs(meas)
    plant.do_step()
    ctrl.do_step()
    meas, cmd = plant.get_outputs(), ctrl.get_outputs()
```

**Explanation.** The master exchanges variables only at communication points, so the controller sees measurements delayed by one step and the plant sees commands delayed by one step. That delay is a **coupling error** that grows with $H$. The communication step must stay an integer multiple of the physics step so that no sub-step is truncated. Rollback through `set_state` lets a master implement iterative or step-size-controlled schemes.

#### Digital-Twin Notes

- **Time synchronization:** a twin tracking a real asset needs wall-clock pacing, while a twin used for what-if analysis wants faster-than-real-time execution. Choose a simulator and settings that support the required RTF.
- **State estimation:** the simulated state should be corrected from measurements (for example with a Kalman-type filter), not left to drift from an open-loop model.
- **Drift monitoring:** compare predicted and measured signals continuously and trigger recalibration when residuals leave their validated band.

### Sim-to-Real and Credibility

**Refresher: sim-to-real gap.** The *sim-to-real gap* is the difference between behaviour in simulation and on hardware, caused by unmodelled dynamics, parameter error, sensor and actuator imperfections, latency, and contact modelling.

| Technique | Purpose |
| --- | --- |
| **System identification** | Fit mass, inertia, friction, damping, and actuator parameters to measured data |
| **Actuator modelling** | Represent motor dynamics, gear friction, torque limits, and delays rather than ideal torque sources |
| **Domain randomization** | Randomize physics, visual, and sensor parameters so policies tolerate model error |
| **Latency and noise injection** | Reproduce communication delays and sensor noise |
| **Hardware-in-the-loop validation** | Test controllers on real hardware against the simulated environment |
| **Cross-engine comparison** | Run the same scenario on two engines to expose model-form sensitivity |

**Verification and validation (V&V) in short.** *Verification* checks that the simulator solves the intended equations correctly (for example convergence with step size and energy behaviour in passive systems). *Validation* checks that the model reproduces measured behaviour for the intended use. Simulator-specific checks include:

- Step-size convergence: halve $\Delta t$ and confirm the quantity of interest changes by less than a tolerance.
- Energy audit: a frictionless, contact-free pendulum should conserve energy to within integrator error.
- Contact settling tests: drop and stack objects and check penetration depth and resting stability.
- Replay tests: compare simulated trajectories to logged hardware trajectories using time-series metrics (error norms, phase and amplitude comparison).
- Randomized-parameter sweeps: confirm policy success is not confined to a single parameter point.

**Key Points**

- A policy that succeeds in a single simulator at nominal parameters has not been validated.
- Report the contact parameters, step size, solver, and friction model with every result, since results depend on them.
- Validated envelopes should be recorded with the model and enforced at deployment.

### Performance and Scaling

| Concern | Gazebo | MuJoCo | Isaac Sim |
| --- | --- | --- | --- |
| Single-environment speed | Moderate; depends on engine and sensors | High on CPU for small and medium systems | High, but with rendering and GPU overhead |
| Many environments | Multiple processes; limited per-GPU scaling | Thousands of environments with MJX or MuJoCo Warp | Thousands of environments through Isaac Lab |
| Rendering cost | Sensors system and ray casting add cost | Batch rendering on GPU backends is available in recent releases | Dominant cost when RTX cameras are active |
| Determinism | Repeatable for fixed settings on one platform [Inference] | Repeatable on CPU for fixed inputs on one platform | GPU parallel reductions may reduce bit-level repeatability [Inference] |

General tips:

- Disable rendering and unneeded sensors during training.
- Size contact and constraint buffers for GPU backends to the worst-case scene.
- Prefer larger time steps only after confirming stability and accuracy against a smaller step.
- Profile before optimizing, since transfer between CPU and GPU can dominate in small scenes.

### Selection Guide

```mermaid
flowchart TD
    A[Define the question the simulation answers] --> B{Need photorealistic cameras or synthetic data at scale?}
    B -- Yes --> C[Isaac Sim with Replicator]
    B -- No --> D{Need thousands of parallel environments for RL?}
    D -- Yes --> E{Prefer JAX or Warp ecosystem?}
    E -- Warp or Isaac ecosystem --> F[Isaac Lab or MuJoCo Warp]
    E -- JAX ecosystem --> G[MJX]
    D -- No --> H{Need full ROS 2 software stack in the loop?}
    H -- Yes --> I[Gazebo with ros_gz]
    H -- No --> J{Contact-rich control or planning research?}
    J -- Yes --> K[MuJoCo on CPU]
    J -- No --> L[Gazebo or MuJoCo by team familiarity]
```

| Scenario | Suggested starting point |
| --- | --- |
| Testing a ROS 2 navigation or manipulation stack against a simulated robot and sensors | Gazebo |
| Model-predictive control, trajectory optimization, or contact-rich dexterity research | MuJoCo |
| Large-scale locomotion or manipulation RL | MuJoCo Warp, MJX, or Isaac Lab |
| Training perception models with randomized, photorealistic data | Isaac Sim |
| Virtual commissioning with factory-scale 3D assets in USD | Isaac Sim |
| Embedding a physics model as a component under a co-simulation master | MuJoCo, through an adapter |
| Comparing physics-engine sensitivity for a task | Two or more simulators, with Newton or Gazebo's engine plugins as options |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating default contact parameters as physical truth | Wrong grasp, slip, and impact behaviour | Identify friction and contact parameters from experiments |
| Step size too large for stiff actuators or contacts | Instability or tunnelling | Reduce $\Delta t$; use implicit integration where available; run convergence checks |
| Ideal torque actuators in simulation, real servos on hardware | Policies fail on hardware | Model actuator dynamics, limits, and delay |
| Mismatched coordinate and unit conventions between formats | Flipped axes, wrong scale | Standardize units and frames; test imported models against known poses |
| Assuming converted assets are equivalent | Silent behaviour change | Re-validate after every format conversion |
| Using wall-clock time inside simulated nodes | Time-dependent bugs, non-reproducible runs | Use simulated time and a bridged clock |
| Co-simulation step larger than the fastest dynamics | Coupling error and instability | Use smaller communication steps, input extrapolation, or iteration |
| Overfitting a policy to a single randomization seed or scene | Poor transfer | Randomize broadly and evaluate on held-out parameter sets |
| Ignoring version drift in fast-moving tools | Broken scripts, changed defaults | Pin versions and record them with results |
| Rendering enabled during training | Large slowdown | Disable cameras and GUI when not needed |

**Conclusion**

Gazebo, MuJoCo, and Isaac Sim cover complementary needs. Gazebo is the integration-oriented choice for ROS-based systems, MuJoCo is the compact, fast engine of choice for control and learning research with growing GPU support, and Isaac Sim offers GPU-scale simulation with photorealistic sensing on a USD foundation. In CPS and Industry 4.0 projects the decisive factors are usually how the simulator can be stepped and synchronized under an external master, how well its contact and actuator models can be identified against hardware, and how rigorously the resulting model is verified and validated. Because all three tools evolve quickly, pin versions, record solver and contact settings with every result, and re-check capability claims against current documentation.

**Related Topics**

- Rigid-body dynamics algorithms (articulated-body algorithm, composite rigid body algorithm)
- Contact modelling: complementarity, convex relaxation, and penalty methods
- SDFormat, URDF, MJCF, and OpenUSD specifications and converters
- Gazebo system plugins and custom sensor development
- `ros_gz` bridge configuration and ROS 2 simulated-time handling
- MuJoCo MPC, trajectory optimization, and differentiable simulation
- MJX, MuJoCo Warp, and NVIDIA Warp programming
- Isaac Lab environment design and the Newton physics engine
- Synthetic data generation and domain randomization with Replicator
- System identification and actuator modelling for sim-to-real transfer
- Wrapping physics simulators as FMUs and HLA federates
- Hardware-in-the-loop and software-in-the-loop testing for robots
- Simulation verification, validation, and credibility for learned policies
- Photogrammetry and Gaussian-splat scene reconstruction for digital twins