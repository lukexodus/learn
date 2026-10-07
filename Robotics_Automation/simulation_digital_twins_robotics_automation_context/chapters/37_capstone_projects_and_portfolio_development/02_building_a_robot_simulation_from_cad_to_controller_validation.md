## Building a Robot Simulation from CAD to Controller Validation


### Overview

A **CAD-to-controller-validation pipeline** takes a mechanical design (a CAD assembly) and turns it into a simulation model that is credible enough to develop, tune, and verify a controller before, or instead of, touching hardware. The pipeline has six broad stages:

1. **CAD preparation:** cleaning and structuring the assembly so that it can be exported.
2. **Model description:** converting geometry and kinematics into a robot description format (URDF, SDF, MJCF, or USD).
3. **Physical parameterization:** assigning inertial properties, joint limits, friction, actuator, and sensor models.
4. **Simulation integration:** loading the model into a physics engine with a controller interface.
5. **Controller development:** implementing kinematic, dynamic, or learning-based controllers against the simulated plant.
6. **Validation:** quantifying how well the simulation matches reality (or a higher-fidelity reference) and whether the controller meets its requirements across the conditions that matter.

The key conceptual point: a CAD model is a **geometric** artifact; a simulation model is a **dynamical** artifact. CAD gives shapes and (sometimes) material assignments. Everything that makes a robot *move* correctly, such as masses, inertias, joint axes and limits, friction, actuator torque-speed curves, delays, and sensor noise, must be deliberately added, checked, and calibrated. Most simulation failures in capstone projects trace to skipping this translation step.

**Key Points**

- Treat the pipeline as **engineering with feedback loops**, not a one-way conversion; validation results should flow back into the model.
- Separate **visual geometry** from **collision geometry**; collision meshes should be simplified aggressively.
- **Inertial parameters, joint limits, and actuator models** dominate controller-validation credibility far more than visual fidelity.
- Validate in tiers: **verification** (is the model built correctly?), **calibration** (do parameters match measurements?), **validation** (does it predict independent data?), and only then **controller acceptance testing**.
- Pin versions and automate the whole chain so results are reproducible.

### Pipeline Architecture

```mermaid
flowchart TB
    subgraph CAD["1. CAD Preparation"]
        A1["Assembly cleanup: remove fasteners, merge rigid groups"]
        A2["Define coordinate frames & joint axes"]
        A3["Assign materials / masses"]
    end

    subgraph Export["2. Export & Description"]
        B1["Mesh export (STL / OBJ / DAE / glTF)"]
        B2["Robot description (URDF / SDF / MJCF / USD)"]
        B3["Collision simplification (primitives / convex hulls)"]
    end

    subgraph Param["3. Physical Parameterization"]
        C1["Mass, CoM, inertia tensors"]
        C2["Joint limits, damping, friction"]
        C3["Actuator models (torque-speed, delay, saturation)"]
        C4["Sensor models (encoders, IMU, camera, LiDAR)"]
    end

    subgraph Sim["4. Simulation Integration"]
        D1["Physics engine & solver config"]
        D2["Controller interface (ROS 2 / native API)"]
        D3["World & scenarios"]
    end

    subgraph Ctrl["5. Controller Development"]
        E1["Kinematics / IK"]
        E2["Joint-level control (PID / computed torque)"]
        E3["Task-level control (impedance / MPC / RL)"]
    end

    subgraph Val["6. Validation"]
        F1["Model verification (energy, symmetry, unit tests)"]
        F2["System identification & calibration"]
        F3["Validation against measured / reference data"]
        F4["Controller acceptance & robustness tests"]
    end

    A1 --> A2 --> A3 --> B1
    B1 --> B2
    B3 --> B2
    B2 --> C1
    C1 --> C2 --> C3 --> C4 --> D1
    D1 --> D2
    D3 --> D2
    D2 --> E1 --> E2 --> E3
    E3 --> F4
    D1 --> F1
    F1 --> F2 --> F3
    F3 -->|"discrepancy"| C1
    F3 --> F4
    F4 -->|"requirement failed"| E2
```

### Stage 1: CAD Preparation

CAD assemblies are designed for manufacturing and often contain far more detail than a simulation needs. Preparation is the most underestimated step.

**Recommended preparation actions**

| Action | Reason |
| --- | --- |
| Remove or suppress fasteners, wiring, fillets, and small features | Reduces mesh size and collision complexity; these features rarely affect dynamics |
| Group parts that move together into single rigid **links** | Simulation needs rigid bodies connected by joints, not individual parts |
| Define one **coordinate frame per link**, at the joint origin | Simplifies kinematic descriptions and avoids offset errors |
| Align frames to a consistent convention (for example, ROS REP-103: x forward, y left, z up) | Prevents axis and sign errors when mixing tools |
| Verify the **units** (millimeters versus meters) | Unit mismatches produce 1000x errors in mass or length |
| Assign **materials** to parts so CAD can estimate mass and inertia | Provides first-cut inertial properties |
| Model the **as-built** state, including added sensors, cabling mass, and end-effector tooling | Payload and cabling can materially change dynamics |
| Record **joint axes, ranges, and hard stops** | These become joint limits in the description |

**Link decomposition principle.** A link should contain every part that does not move relative to the others. For a 6-DOF arm, this yields a base link, six moving links, and an end-effector/tool link. Fixed sub-assemblies, such as a motor housing bolted to the link it drives, are merged.

**Kinematic tree versus closed chains.** URDF supports only kinematic **trees**. Mechanisms with closed loops (parallel linkages, four-bar mechanisms, delta robots, Stewart platforms) require either equality/loop-closure constraints (supported by MJCF, SDF via joint constraints, and USD physics variants) or cutting the loop and adding a constraint. Decide this early because it drives the choice of description format and physics engine.

### Stage 2: Robot Description Formats and Export

| Format | Strengths | Limitations | Typical Ecosystem |
| --- | --- | --- | --- |
| **URDF** | Ubiquitous in ROS; simple XML; broad tool support | Kinematic trees only; limited physics/sensor/world specification; no native loop closure | ROS/ROS 2, MoveIt, RViz, Gazebo (via conversion) |
| **SDF (SDFormat)** | Supports worlds, sensors, plugins, physics settings, closed loops via joints | Less universal than URDF outside Gazebo | Gazebo (Ignition/Gz) |
| **MJCF** | Compact; rich physics options (tendons, equality constraints, actuators); fast | MuJoCo-specific | MuJoCo, MuJoCo-based RL tools |
| **USD (Universal Scene Description)** | Scene composition, high-fidelity rendering, physics schemas | Larger tooling footprint | NVIDIA Isaac Sim / Omniverse |
| **Xacro** | Macros and parameters for URDF; avoids duplication | An authoring layer that compiles to URDF | ROS |

**CAD export routes (commonly used; capabilities depend on tool and version)**

- **SolidWorks to URDF exporter** (community add-in), **Fusion 360 URDF exporters**, **Onshape to Robot** (`onshape-to-robot`) which produces URDF, SDF, or MJCF from Onshape assemblies.
- **Blender** for mesh cleanup and decimation; **MeshLab** for mesh repair and simplification; **trimesh** (Python) for programmatic mesh processing.
- **FreeCAD** with scripting for open-source workflows.

[Unverified] Exporter availability, maintenance state, and feature coverage vary by CAD vendor and version; test on a small sub-assembly before committing to a route.

**Visual versus collision geometry.** Visual meshes can be detailed; collision meshes should use primitives (boxes, cylinders, spheres, capsules) or **convex hulls** or convex decompositions, because contact detection cost and solver robustness degrade sharply with complex non-convex meshes.

**Example: a URDF fragment for one link and joint** (illustrative values)

```xml
<?xml version="1.0"?>
<robot name="arm6">

  <link name="base_link">
    <visual>
      <geometry><mesh filename="package://arm6_description/meshes/visual/base.dae"/></geometry>
    </visual>
    <collision>
      <geometry><cylinder radius="0.09" length="0.12"/></geometry>
      <origin xyz="0 0 0.06" rpy="0 0 0"/>
    </collision>
    <inertial>
      <mass value="4.2"/>
      <origin xyz="0 0 0.05" rpy="0 0 0"/>
      <inertia ixx="0.0182" ixy="0" ixz="0" iyy="0.0182" iyz="0" izz="0.0170"/>
    </inertial>
  </link>

  <link name="shoulder_link">
    <visual>
      <geometry><mesh filename="package://arm6_description/meshes/visual/shoulder.dae"/></geometry>
    </visual>
    <collision>
      <geometry><capsule radius="0.055" length="0.20"/></geometry>
    </collision>
    <inertial>
      <mass value="3.1"/>
      <origin xyz="0 0 0.09" rpy="0 0 0"/>
      <inertia ixx="0.0110" ixy="0" ixz="0" iyy="0.0110" iyz="0" izz="0.0042"/>
    </inertial>
  </link>

  <joint name="shoulder_pan" type="revolute">
    <parent link="base_link"/>
    <child link="shoulder_link"/>
    <origin xyz="0 0 0.12" rpy="0 0 0"/>
    <axis xyz="0 0 1"/>
    <limit lower="-3.05" upper="3.05" effort="120.0" velocity="2.5"/>
    <dynamics damping="0.8" friction="1.2"/>
  </joint>

</robot>
```

**Example: automated URDF sanity checks** (requires `urdfpy` or a similar parser; APIs vary by version)

```python
import numpy as np
from urdfpy import URDF

robot = URDF.load("arm6.urdf")

problems = []
for link in robot.links:
    if link.inertial is None:
        # Fixed "frame" links may legitimately lack inertia; moving links must not.
        problems.append(f"{link.name}: missing <inertial>")
        continue
    m = link.inertial.mass
    I = link.inertial.inertia
    if m <= 0:
        problems.append(f"{link.name}: non-positive mass {m}")
    ev = np.linalg.eigvalsh(I)
    if np.any(ev <= 0):
        problems.append(f"{link.name}: inertia not positive definite (eig={ev})")
    # Triangle inequality on principal moments: Ixx + Iyy >= Izz (and permutations)
    a, b, c = np.sort(ev)
    if a + b < c - 1e-9:
        problems.append(f"{link.name}: principal moments violate triangle inequality")

for joint in robot.joints:
    if joint.joint_type in ("revolute", "prismatic"):
        lim = joint.limit
        if lim is None or lim.lower is None or lim.upper is None:
            problems.append(f"{joint.name}: missing position limits")
        elif lim.lower >= lim.upper:
            problems.append(f"{joint.name}: lower >= upper")
        if lim is not None and (lim.effort is None or lim.velocity is None):
            problems.append(f"{joint.name}: missing effort/velocity limit")

print("Model checks passed." if not problems else "\n".join(problems))
```

The **triangle inequality** check reflects a physical necessity: for any rigid body the principal moments of inertia satisfy $I_1 + I_2 \ge I_3$ (and cyclic permutations). Violations usually mean a copy-paste error, wrong units, or a non-physical inertia.

### Stage 3: Physical Parameterization

#### Inertial Properties

Each moving link needs **mass**, **center of mass (CoM)** location, and a $3\times3$ **inertia tensor** expressed in a specified frame. CAD systems can compute these from geometry and material density, but the result is only as good as the model's internal detail (hollow versus solid, missing motors, wiring, and gearboxes).

The inertia tensor about the CoM is:

$$\mathbf{I} = \begin{bmatrix} I_{xx} & -I_{xy} & -I_{xz} \\ -I_{xy} & I_{yy} & -I_{yz} \\ -I_{xz} & -I_{yz} & I_{zz} \end{bmatrix}, \qquad I_{xx} = \int (y^2 + z^2)\,dm$$

When the inertia is known about one point and needed about another, the **parallel-axis theorem** applies:

$$\mathbf{I}_{P} = \mathbf{I}_{\text{cm}} + m\left(\lVert \mathbf{d} \rVert^{2}\mathbf{1}_{3} - \mathbf{d}\mathbf{d}^{\top}\right)$$

where $\mathbf{d}$ is the vector from the center of mass to the new reference point P and $\mathbf{1}_3$ the identity matrix. Sign or frame errors in URDF `<inertial>` tags (origin and rotation of the inertial frame) are a very common bug: the inertia tensor is defined in the frame given by the `<inertial><origin>` element.

**Example: computing inertia from a mesh with trimesh and validating against a weighed mass**

```python
import numpy as np
import trimesh

mesh = trimesh.load("shoulder_link_collision.stl")
mesh.apply_scale(0.001)                    # mm -> m (verify units!)

assert mesh.is_watertight, "Mesh must be watertight for volume/inertia computation"

density = 2700.0                           # kg/m^3 (aluminium, nominal)
mesh.density = density
mass_est = mesh.mass                       # kg (uniform-density solid assumption)
com = mesh.center_mass                     # m, in mesh frame
I_com = mesh.moment_inertia                # kg m^2 about the CoM (mesh axes)

measured_mass = 2.85                       # kg, from a scale (real hardware)
scale = measured_mass / mass_est
I_scaled = I_com * scale                   # crude uniform correction of a solid-part assumption

print(f"Estimated mass: {mass_est:.3f} kg vs measured {measured_mass:.3f} kg (scale factor {scale:.3f})")
print("CoM (m):", np.round(com, 4))
print("Inertia about CoM (kg m^2):\n", np.round(I_scaled, 5))
```

Where hardware is available, **weigh each link** and, if possible, measure CoM (balance method) and inertia (bifilar or trifilar pendulum). Scaling a solid-density estimate to match measured mass is a pragmatic first correction, but it assumes uniform density and cannot capture concentrated masses such as motors.

#### Joint Parameters

| Parameter | Meaning | Source |
| --- | --- | --- |
| Position limits | Mechanical or software stops | CAD, datasheets, measured |
| Velocity limit | Maximum joint speed | Actuator datasheet |
| Effort limit | Maximum joint torque | Actuator and gearbox datasheet (peak versus continuous) |
| Damping | Viscous friction coefficient $b$ | System identification |
| Friction | Coulomb friction $\tau_c$ | System identification |
| Armature (reflected rotor inertia) | $N^2 J_{\text{rotor}}$ | Motor datasheet and gear ratio |
| Stiffness/compliance | Joint or transmission elasticity | Identification; matters for harmonic-drive and cable transmissions |

A widely used friction model for joint $i$ is:

$$\tau_{f,i} = b_i\,\dot{q}_i + \tau_{c,i}\,\mathrm{sgn}(\dot{q}_i) + (\tau_{s,i} - \tau_{c,i})\,e^{-(\dot{q}_i/v_s)^2}\,\mathrm{sgn}(\dot{q}_i)$$

with viscous coefficient $b$, Coulomb friction $\tau_c$, static (stiction) friction $\tau_s$, and Stribeck velocity $v_s$. Simulators commonly implement only viscous plus Coulomb terms, so low-speed behavior (stick-slip) may not be reproduced without custom modeling.

**Reflected inertia** matters: with gear ratio $N$, the motor rotor inertia $J_m$ appears at the joint as $N^{2}J_m$, which for high-ratio gearboxes can exceed the link inertia and greatly affects dynamics and control tuning. Many simulators expose this as **armature**.

#### Actuator Models

Directly commanding joint torque in simulation is unrealistic for most hardware. Model the actuator chain:

$$\tau_{\text{joint}} = N\,\eta\,K_t\,i, \qquad \tau_{\text{joint}}\le \tau_{\max}(\dot{q})$$

where $N$ is gear ratio, $\eta$ efficiency, $K_t$ the motor torque constant, and $i$ the current. A DC-motor torque-speed limit (linear approximation) is:

$$\tau_{\max}(\omega) = \tau_{\text{stall}}\left(1 - \frac{\omega}{\omega_{\text{no-load}}}\right)$$

Additional effects that materially change controller behavior:

- **Current-loop bandwidth and voltage saturation** (first-order lag on torque).
- **Command latency and sample-and-hold** (communication delays, control-loop period).
- **Position quantization** (encoder resolution) and velocity estimation noise.
- **Backlash** in gear trains and **elasticity** in transmissions.
- **Thermal derating** (see energy and thermal models in earlier twin discussions; heat limits sustained torque).

**Example: an actuator wrapper class to sit between the controller and simulator**

```python
import numpy as np

class JointActuator:
    """First-order torque dynamics, torque-speed limit, delay, and quantized encoder."""
    def __init__(self, dt, tau_stall, omega_nl, tau_bw_hz=200.0, delay_steps=2,
                 enc_counts_per_rev=16384, gear_ratio=100.0):
        self.dt = dt
        self.tau_stall = tau_stall
        self.omega_nl = omega_nl
        self.alpha = dt / (1.0 / (2 * np.pi * tau_bw_hz) + dt)    # first-order lag coefficient
        self.buf = [0.0] * delay_steps                             # command delay line
        self.tau_out = 0.0
        self.q_res = 2 * np.pi / (enc_counts_per_rev * gear_ratio)

    def step(self, tau_cmd, omega):
        self.buf.append(tau_cmd)
        tau_delayed = self.buf.pop(0)
        limit = self.tau_stall * max(0.0, 1.0 - abs(omega) / self.omega_nl)
        tau_lim = np.clip(tau_delayed, -limit, limit)
        self.tau_out += self.alpha * (tau_lim - self.tau_out)      # current-loop lag
        return self.tau_out

    def read_position(self, q_true):
        return np.round(q_true / self.q_res) * self.q_res          # encoder quantization
```

#### Sensor Models

Encoders, IMUs, force/torque sensors, cameras, and LiDAR each need noise, bias, latency, and dropout models. Otherwise, controllers validated in simulation may rely on unrealistically clean feedback. For an IMU the standard approach is to model white noise plus a bias random walk, calibrated from Allan-variance data measured on the real sensor.

### Stage 4: Simulator Selection and Integration

| Simulator | Strengths | Consider When |
| --- | --- | --- |
| **MuJoCo** | Fast, accurate contact-rich dynamics; good for control and RL | Manipulation, legged locomotion, learning-based control |
| **Gazebo (Gz Sim / Ignition)** | ROS 2 integration, sensors, worlds, plugins | System-level robotics with ROS-based stacks |
| **NVIDIA Isaac Sim / Isaac Lab** | GPU-parallel physics, photoreal sensors, synthetic data | Large-scale RL, vision-heavy pipelines |
| **PyBullet** | Easy Python API, open-source | Prototyping, education, lightweight RL |
| **Drake** | Rigorous multibody dynamics, optimization, and control tools | Model-based control, trajectory optimization, contact-implicit methods |
| **Webots** | Beginner-friendly, cross-platform, many built-in robots | Education, mobile robots |
| **Project Chrono** | Multi-physics including granular terrain | Vehicles on deformable terrain |

**Physics solver configuration matters.** Contact-rich simulation is sensitive to time step, solver iterations, contact model parameters (stiffness, damping, friction cone), and integrator choice. A controller tuned on one solver setting may fail on another. Record and version-control solver settings alongside the model.

**Time-step selection.** As a rule of thumb, the simulation step should be small enough to resolve the fastest relevant dynamics (for example, joint-controller bandwidth and contact transients) and at most a fraction of the control period. If the control loop runs at $f_c$ and the physics at $f_s$, choose $f_s = k f_c$ for integer $k\ge1$ so each control update sees consistent physics substeps.

**Example: loading the model in MuJoCo and running a basic step loop** (API details may vary by version)

```python
import mujoco
import numpy as np

model = mujoco.MjModel.from_xml_path("arm6.xml")     # MJCF (converted from URDF)
data = mujoco.MjData(model)

print("Time step:", model.opt.timestep)
print("DoF:", model.nv, "Actuators:", model.nu)

# Basic verification: with gravity on and zero torque, arm should fall without energy blowing up
data.qpos[:] = 0.0
mujoco.mj_forward(model, data)
E0 = data.energy[0] + data.energy[1] if model.opt.enableflags & mujoco.mjtEnableBit.mjENBL_ENERGY else None

for _ in range(int(2.0 / model.opt.timestep)):
    mujoco.mj_step(model, data)

print("Final joint positions:", np.round(data.qpos, 3))
```

**Example: minimal ROS 2 Gazebo launch structure** (package and file names are placeholders)

```python
# launch/sim.launch.py
from launch import LaunchDescription
from launch.actions import IncludeLaunchDescription, ExecuteProcess
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch.substitutions import PathJoinSubstitution
from launch_ros.actions import Node
from launch_ros.substitutions import FindPackageShare

def generate_launch_description():
    pkg = FindPackageShare("arm6_description")
    urdf = PathJoinSubstitution([pkg, "urdf", "arm6.urdf.xacro"])

    return LaunchDescription([
        IncludeLaunchDescription(
            PythonLaunchDescriptionSource(
                PathJoinSubstitution([FindPackageShare("ros_gz_sim"), "launch", "gz_sim.launch.py"])),
            launch_arguments={"gz_args": "-r empty.sdf"}.items()),
        Node(package="robot_state_publisher", executable="robot_state_publisher",
             parameters=[{"robot_description": urdf}]),
        Node(package="ros_gz_sim", executable="create",
             arguments=["-topic", "robot_description", "-name", "arm6"]),
        Node(package="controller_manager", executable="spawner",
             arguments=["joint_state_broadcaster"]),
        Node(package="controller_manager", executable="spawner",
             arguments=["joint_trajectory_controller"]),
    ])
```

### Stage 5: Controller Development

Develop controllers in layers, testing each against the simulated plant before adding the next.

#### Kinematics

Forward kinematics maps joint angles $\mathbf{q}$ to end-effector pose. The differential relationship uses the Jacobian:

$$\dot{\mathbf{x}} = \mathbf{J}(\mathbf{q})\,\dot{\mathbf{q}}$$

Resolved-rate inverse kinematics near singularities benefits from **damped least squares**:

$$\dot{\mathbf{q}} = \mathbf{J}^{\top}\left(\mathbf{J}\mathbf{J}^{\top} + \lambda^{2}\mathbf{1}\right)^{-1}\dot{\mathbf{x}}_d$$

where $\lambda$ is a damping factor trading tracking accuracy against joint-velocity blowup near singular configurations.

#### Joint-Space Dynamics and Computed-Torque Control

The manipulator dynamics are:

$$\mathbf{M}(\mathbf{q})\ddot{\mathbf{q}} + \mathbf{C}(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + \mathbf{g}(\mathbf{q}) + \boldsymbol{\tau}_f = \boldsymbol{\tau}$$

**Computed-torque (inverse dynamics) control** cancels nonlinearities using the model:

$$\boldsymbol{\tau} = \hat{\mathbf{M}}(\mathbf{q})\left(\ddot{\mathbf{q}}_d + \mathbf{K}_d\,\dot{\mathbf{e}} + \mathbf{K}_p\,\mathbf{e}\right) + \hat{\mathbf{C}}\dot{\mathbf{q}} + \hat{\mathbf{g}}, \qquad \mathbf{e} = \mathbf{q}_d - \mathbf{q}$$

If the model matched perfectly, the error dynamics become $\ddot{\mathbf{e}} + \mathbf{K}_d\dot{\mathbf{e}} + \mathbf{K}_p\mathbf{e} = 0$. In practice, model error $\tilde{\mathbf{M}}=\hat{\mathbf{M}}-\mathbf{M}$ and friction mismatch produce residual error, which is exactly what robustness testing in simulation should explore by perturbing the model used by the controller versus the model used by the plant.

Gains are commonly chosen by pole placement: for critically damped behavior with natural frequency $\omega_n$, set $K_p=\omega_n^2$ and $K_d=2\omega_n$ per joint.

**Impedance/admittance control** regulates the interaction between end effector and environment:

$$\mathbf{M}_d\ddot{\tilde{\mathbf{x}}} + \mathbf{D}_d\dot{\tilde{\mathbf{x}}} + \mathbf{K}_d\tilde{\mathbf{x}} = \mathbf{F}_{\text{ext}}$$

where $\tilde{\mathbf{x}}=\mathbf{x}-\mathbf{x}_d$ and $\mathbf{M}_d,\mathbf{D}_d,\mathbf{K}_d$ are the desired inertia, damping, and stiffness.

**Example: a simulation-agnostic computed-torque controller using Pinocchio for the model** (requires `pinocchio`; function names reflect its Python API but may vary by version)

```python
import numpy as np
import pinocchio as pin

class ComputedTorque:
    def __init__(self, urdf_path, wn=12.0):
        self.model = pin.buildModelFromUrdf(urdf_path)
        self.data = self.model.createData()
        self.Kp = (wn ** 2) * np.eye(self.model.nv)
        self.Kd = (2 * wn) * np.eye(self.model.nv)

    def torque(self, q, dq, q_des, dq_des, ddq_des):
        e, de = q_des - q, dq_des - dq
        a = ddq_des + self.Kd @ de + self.Kp @ e
        # Recursive Newton-Euler: M(q) a + C(q, dq) dq + g(q)
        return pin.rnea(self.model, self.data, q, dq, a)
```

The controller uses `rnea` (Recursive Newton-Euler Algorithm) to compute inverse dynamics. For controller-validation credibility, **use a different (perturbed) model in the plant than in the controller**, otherwise the test is circular.

**Example: closed-loop trajectory tracking on a simple 2-DOF planar arm with model mismatch**

```python
import numpy as np

def arm_dynamics(q, dq, tau, p):
    """2-link planar arm with viscous friction. p: dict of physical parameters."""
    m1, m2, l1, l2, lc1, lc2, I1, I2, g, b = (p[k] for k in
        ("m1","m2","l1","l2","lc1","lc2","I1","I2","g","b"))
    c2, s2 = np.cos(q[1]), np.sin(q[1])
    M = np.array([
        [m1*lc1**2 + m2*(l1**2 + lc2**2 + 2*l1*lc2*c2) + I1 + I2, m2*(lc2**2 + l1*lc2*c2) + I2],
        [m2*(lc2**2 + l1*lc2*c2) + I2,                              m2*lc2**2 + I2]])
    h = -m2*l1*lc2*s2
    C = np.array([[h*dq[1], h*(dq[0] + dq[1])],
                  [-h*dq[0], 0.0]])
    G = np.array([(m1*lc1 + m2*l1)*g*np.cos(q[0]) + m2*lc2*g*np.cos(q[0]+q[1]),
                  m2*lc2*g*np.cos(q[0]+q[1])])
    ddq = np.linalg.solve(M, tau - C @ dq - G - b*dq)
    return ddq, M, C, G

true_p = dict(m1=2.0, m2=1.5, l1=0.5, l2=0.4, lc1=0.25, lc2=0.2, I1=0.05, I2=0.03, g=9.81, b=0.10)
# Controller's model is deliberately wrong: masses off by 20%, friction ignored
model_p = {**true_p, "m1": 1.6, "m2": 1.8, "b": 0.0}

dt, T = 0.001, 4.0
wn = 15.0
Kp, Kd = wn**2 * np.eye(2), 2*wn*np.eye(2)

q, dq = np.array([0.0, 0.0]), np.zeros(2)
errs = []
for k in range(int(T/dt)):
    t = k * dt
    q_des = np.array([0.8*np.sin(1.5*t), 0.6*np.sin(2.0*t + 0.5)])
    dq_des = np.array([0.8*1.5*np.cos(1.5*t), 0.6*2.0*np.cos(2.0*t + 0.5)])
    ddq_des = np.array([-0.8*1.5**2*np.sin(1.5*t), -0.6*2.0**2*np.sin(2.0*t + 0.5)])
    _, Mh, Ch, Gh = arm_dynamics(q, dq, np.zeros(2), model_p)     # controller's (wrong) model
    a = ddq_des + Kd @ (dq_des - dq) + Kp @ (q_des - q)
    tau = Mh @ a + Ch @ dq + Gh
    ddq, *_ = arm_dynamics(q, dq, tau, true_p)                    # true plant
    dq = dq + ddq * dt
    q = q + dq * dt
    errs.append(np.abs(q_des - q))

errs = np.array(errs)
print(f"Max tracking error (rad): {errs.max(axis=0)}, RMS: {np.sqrt((errs**2).mean(axis=0))}")
```

#### Learning-Based Controllers

For reinforcement-learning or imitation-learning controllers, additional validation is needed: **domain randomization** over mass, friction, actuator strength, latency, and sensor noise, and evaluation on **held-out parameter sets** that were not used in training. Policies must also be checked for behavior outside training distributions, and wrapped with independent safety limits before any hardware deployment.

### Stage 6: Verification, Calibration, and Validation

This stage turns a simulation from a demo into evidence.

#### 6a. Model Verification (Is the model built right?)

| Test | What It Checks | Method |
| --- | --- | --- |
| Kinematic consistency | Forward kinematics matches CAD | Compare end-effector poses at sampled joint configurations against CAD measurement |
| Mass and CoM check | Total mass and CoM match CAD or scale | Sum link masses; compare with weighed robot |
| Inertia validity | Positive definite, triangle inequality | Automated eigenvalue checks (see earlier) |
| Gravity test | Static hold torque equals gravity term | With zero velocity, $\boldsymbol{\tau}$ should equal $\mathbf{g}(\mathbf{q})$ |
| Energy conservation | Undamped, frictionless free motion conserves energy | Simulate pendulum-like motion with damping and friction off |
| Symmetry and sign tests | Joint axis signs, frame conventions | Command small positive motion and check the direction in the world |
| Solver convergence | Results insensitive to time step | Repeat with step halved; results should converge |
| Limit enforcement | Joint and velocity limits are respected | Command beyond limits and verify saturation or stops |
| Regression tests | No unintended changes after edits | Store reference trajectories in CI |

**Example: energy-drift and timestep-convergence verification test**

```python
import numpy as np

def simulate_pendulum(dt, T=10.0, l=0.5, g=9.81, method="semi_implicit"):
    theta, omega = 1.0, 0.0
    E = []
    for _ in range(int(T/dt)):
        alpha = -(g/l)*np.sin(theta)
        if method == "explicit":
            theta, omega = theta + omega*dt, omega + alpha*dt
        else:  # semi-implicit (symplectic) Euler
            omega = omega + alpha*dt
            theta = theta + omega*dt
        E.append(0.5*l**2*omega**2 + g*l*(1 - np.cos(theta)))   # energy per unit mass
    return np.array(E)

for dt in [0.01, 0.005, 0.0025]:
    for method in ("explicit", "semi_implicit"):
        E = simulate_pendulum(dt, method=method)
        drift = (E[-1] - E[0]) / E[0]
        print(f"dt={dt:<7} {method:14s} relative energy drift over 10 s: {drift:+.3%}")
```

Energy drift that does not shrink as the time step decreases indicates a bug or an inappropriate integrator; explicit Euler typically gains energy artificially, while symplectic integrators keep it bounded.

#### 6b. System Identification and Calibration

Calibrate unknown parameters from experiments on the real robot (or reference data).

**Regressor form.** Rigid-body dynamics is linear in a suitable set of **base inertial parameters** $\boldsymbol{\pi}$:

$$\boldsymbol{\tau} = \mathbf{Y}(\mathbf{q},\dot{\mathbf{q}},\ddot{\mathbf{q}})\,\boldsymbol{\pi}$$

Collecting data along **persistently exciting trajectories** (for example, Fourier-series joint motions) and stacking samples yields a least-squares problem:

$$\hat{\boldsymbol{\pi}} = \arg\min_{\boldsymbol{\pi}} \left\lVert \boldsymbol{\tau}_{\text{meas}} - \mathbf{Y}\boldsymbol{\pi} \right\rVert^{2} = \left(\mathbf{Y}^{\top}\mathbf{Y}\right)^{-1}\mathbf{Y}^{\top}\boldsymbol{\tau}_{\text{meas}}$$

The quality of the excitation trajectory is assessed by the **condition number** of $\mathbf{Y}$; a large condition number means poorly identified parameters. Physical consistency constraints (positive definite inertias, triangle inequality) should be enforced, either via constrained optimization or a reparameterization, since unconstrained least squares can yield non-physical values. Friction parameters are identified from constant-velocity segments, and actuator delay from step responses.

**Example: least-squares identification with a synthetic regressor and conditioning check**

```python
import numpy as np

rng = np.random.default_rng(1)

# Single-joint pendulum: tau = I*ddq + b*dq + tau_c*sign(dq) + m*l*g*sin(q)  -> params pi = [I, b, tau_c, mgl]
pi_true = np.array([0.08, 0.05, 0.30, 1.2])

def regressor(q, dq, ddq):
    return np.array([ddq, dq, np.sign(dq), np.sin(q)])

# Excitation: sum of sinusoids
dt = 0.005
t = np.arange(0, 20, dt)
q = 0.6*np.sin(0.7*t) + 0.4*np.sin(1.9*t + 0.3) + 0.2*np.sin(3.1*t)
dq = 0.6*0.7*np.cos(0.7*t) + 0.4*1.9*np.cos(1.9*t + 0.3) + 0.2*3.1*np.cos(3.1*t)
ddq = -0.6*0.7**2*np.sin(0.7*t) - 0.4*1.9**2*np.sin(1.9*t + 0.3) - 0.2*3.1**2*np.sin(3.1*t)

Y = np.array([regressor(a, b, c) for a, b, c in zip(q, dq, ddq)])
tau = Y @ pi_true + rng.normal(0, 0.03, len(t))          # noisy "measured" torque

pi_hat, *_ = np.linalg.lstsq(Y, tau, rcond=None)
cond = np.linalg.cond(Y)
resid_rms = np.sqrt(np.mean((tau - Y @ pi_hat) ** 2))

print("True :", pi_true)
print("Est. :", np.round(pi_hat, 4))
print(f"Condition number of regressor: {cond:.1f}")
print(f"Residual RMS: {resid_rms:.4f} N*m")
```

Parameter estimates come with uncertainty; the approximate covariance is $\hat{\sigma}^2\left(\mathbf{Y}^{\top}\mathbf{Y}\right)^{-1}$, which is worth reporting.

#### 6c. Validation (Is it the right model?)

Compare the simulation against **independent data not used in calibration**: new trajectories, different payloads, different speeds, and contact events.

| Validation Test | Measurement | Metric |
| --- | --- | --- |
| Free-motion trajectories | Joint positions, velocities, torques or currents | RMSE, NRMSE, max error |
| Payload changes | Response with different masses | Tracking error, torque prediction error |
| Step and frequency responses | Bandwidth, overshoot, settling time | Comparison of Bode plots, step metrics |
| Contact and impact | Contact forces, bounce, stick-slip | Force profiles, impulse magnitude |
| End-effector accuracy | Camera or motion-capture ground truth | Pose error statistics |
| Thermal/energy | Currents over duty cycle | Power and temperature estimates |

A normalized error metric aids comparison across joints:

$$\text{NRMSE}_j = \frac{\sqrt{\frac{1}{N}\sum_{k=1}^{N}\left(y_{j,k}^{\text{meas}} - y_{j,k}^{\text{sim}}\right)^2}}{\max_k y_{j,k}^{\text{meas}} - \min_k y_{j,k}^{\text{meas}}}$$

Define numeric acceptance thresholds for each metric **before** validating (for example, NRMSE below 10% for joint torque on held-out trajectories), and state the **validated envelope** (payload range, speed range, workspace region) so the claim is honest about where it applies.

**Example: comparing simulated and measured logs on a held-out trajectory**

```python
import numpy as np
import pandas as pd

meas = pd.read_csv("hardware_run_heldout.csv")      # columns: t, q1..q6, tau1..tau6
sim = pd.read_csv("sim_run_heldout.csv")             # same columns, same trajectory

# Resample the simulation to measurement timestamps
cols = [c for c in meas.columns if c != "t"]
sim_rs = pd.DataFrame({"t": meas["t"]})
for c in cols:
    sim_rs[c] = np.interp(meas["t"], sim["t"], sim[c])

def nrmse(m, s):
    return np.sqrt(np.mean((m - s) ** 2)) / (m.max() - m.min())

report = {c: nrmse(meas[c].values, sim_rs[c].values) for c in cols}
for c, v in report.items():
    print(f"{c}: NRMSE = {v:.3%}")

THRESH = 0.10
failed = [c for c, v in report.items() if v > THRESH]
print("PASS" if not failed else f"FAIL on: {failed}")
```

#### 6d. Controller Acceptance and Robustness Testing

Once the model is credible, test the controller against requirements.

**Requirements (examples, to be defined per project)**

| Requirement | Example Threshold | Test |
| --- | --- | --- |
| Tracking accuracy | RMS joint error at most 0.5 deg on a reference trajectory | Nominal trajectory suite |
| Settling time | Within 2% in under 0.4 s for a step | Step tests |
| Overshoot | Under 10% | Step tests |
| Torque and velocity limits | Never exceeded | Limit-check assertions |
| Disturbance rejection | Recovers within 1 s from a 20 N end-effector push | Disturbance injection |
| Payload robustness | Meets tracking targets from 0 to 3 kg payload | Parameter sweep |
| Latency tolerance | Stable with up to 10 ms added delay | Delay sweep |
| Sensor-noise tolerance | Meets requirements with modeled encoder and IMU noise | Noise-enabled runs |
| Fault response | Safe stop upon encoder dropout or joint limit violation | Fault injection |

**Robustness analysis** uses parameter sweeps and Monte Carlo sampling over uncertain parameters (mass, friction, delay, gains) and reports **distributions** of performance rather than single runs. For a pass/fail requirement with probability $p$ of success, the number of independent trials needed to demonstrate a reliability $R$ with no failures at confidence $C$ is:

$$N = \frac{\ln(1-C)}{\ln R}$$

which, for example, gives about 299 trials for $R=0.99$ and $C=0.95$. As with all simulation-based reliability claims, this reflects sampling confidence only and says nothing about model-form error; the validated envelope still bounds the claim.

**Example: Monte Carlo robustness campaign for the 2-DOF controller**

```python
import numpy as np

def run_trial(rng, wn=15.0):
    p = dict(m1=2.0, m2=1.5, l1=0.5, l2=0.4, lc1=0.25, lc2=0.2, I1=0.05, I2=0.03, g=9.81, b=0.10)
    # Sample plant uncertainty
    true_p = {**p,
              "m1": p["m1"] * rng.uniform(0.85, 1.25),
              "m2": p["m2"] * rng.uniform(0.85, 1.35),         # includes payload variation
              "b":  p["b"]  * rng.uniform(0.5, 2.0)}
    model_p = {**p, "b": 0.0}                                   # controller model (nominal, no friction)
    delay = rng.integers(0, 8)                                  # control-command delay in steps
    noise_std = 0.0005                                          # encoder noise (rad)

    dt, T = 0.001, 3.0
    Kp, Kd = wn**2 * np.eye(2), 2*wn*np.eye(2)
    q, dq = np.zeros(2), np.zeros(2)
    buf = [np.zeros(2)] * (delay + 1)
    max_err = 0.0
    tau_lim = np.array([60.0, 30.0])

    for k in range(int(T/dt)):
        t = k * dt
        q_des = np.array([0.8*np.sin(1.5*t), 0.6*np.sin(2.0*t + 0.5)])
        dq_des = np.array([1.2*np.cos(1.5*t), 1.2*np.cos(2.0*t + 0.5)])
        ddq_des = np.array([-1.8*np.sin(1.5*t), -2.4*np.sin(2.0*t + 0.5)])
        qm, dqm = q + rng.normal(0, noise_std, 2), dq
        _, Mh, Ch, Gh = arm_dynamics(qm, dqm, np.zeros(2), model_p)
        a = ddq_des + Kd @ (dq_des - dqm) + Kp @ (q_des - qm)
        tau = np.clip(Mh @ a + Ch @ dqm + Gh, -tau_lim, tau_lim)
        buf.append(tau); tau_applied = buf.pop(0)
        ddq, *_ = arm_dynamics(q, dq, tau_applied, true_p)
        dq = dq + ddq * dt
        q = q + dq * dt
        max_err = max(max_err, float(np.abs(q_des - q).max()))
        if not np.all(np.isfinite(q)):
            return np.inf
    return max_err

# reuses arm_dynamics from the earlier 2-DOF example
rng = np.random.default_rng(42)
errs = np.array([run_trial(rng) for _ in range(300)])
req = 0.05    # rad max tracking error requirement
print(f"Median max error: {np.median(errs):.4f} rad, 95th pct: {np.percentile(errs, 95):.4f} rad")
print(f"Fraction meeting requirement (<{req} rad): {(errs < req).mean():.3f}")
```

### Reality-Gap Management

The **sim-to-real gap** is the difference between simulated and real behavior. Its main contributors, and how to address them:

| Source of Gap | Typical Symptoms | Mitigation |
| --- | --- | --- |
| Inaccurate inertial parameters | Wrong torque needs, poor gravity compensation | Weigh links, identify base parameters |
| Unmodeled friction and stiction | Stick-slip, low-speed tracking error | Identify Coulomb/Stribeck friction; use friction compensation |
| Actuator dynamics and saturation | Slower response than simulation, limit cycles | Model current-loop lag, torque-speed limits, delay |
| Transmission compliance and backlash | Oscillation, positional hysteresis | Add joint elasticity; identify backlash |
| Contact-model mismatch | Different bounce, slip, penetration | Tune contact parameters; validate with impact tests |
| Sensor noise, latency, quantization | Derivative-term amplification, jitter | Model noise and latency; test with noise-enabled sims |
| Solver and time-step artifacts | Parameter-sensitive controllers | Verify convergence; run cross-solver comparisons |
| Communication and scheduling jitter | Timing-dependent instabilities | Model jitter; test on real-time OS or HIL |
| Environmental variation | Temperature-dependent friction or motor constants | Randomize, monitor, and recalibrate |

Complementary strategies include **domain randomization** (train and test across parameter distributions), **residual learning** (learn a correction on top of the physics model using real data), **online adaptation**, and **hardware-in-the-loop (HIL)** testing to expose real-time behavior before full deployment.

### Software Engineering and Reproducibility

Treat the simulation as a software product.

**Recommended repository structure**

```plaintext
robot-sim/
├── README.md
├── cad/                      # source CAD (or link) + export notes
├── description/
│   ├── urdf/ (xacro)
│   ├── meshes/visual/
│   ├── meshes/collision/
│   └── mjcf/ or sdf/         # generated formats
├── config/
│   ├── inertia_identified.yaml
│   ├── actuators.yaml
│   ├── sensors.yaml
│   └── solver.yaml           # time step, iterations, contact params
├── src/
│   ├── controllers/
│   ├── models/               # actuator/sensor wrappers
│   ├── sysid/
│   └── scenarios/
├── tests/
│   ├── test_model_checks.py  # inertia validity, limits
│   ├── test_kinematics.py
│   ├── test_gravity_hold.py
│   ├── test_energy.py
│   └── test_regression.py    # golden trajectories
├── validation/
│   ├── data/ (measured logs)
│   ├── validate.py
│   └── report.md
├── scripts/
│   ├── build_description.sh  # CAD export -> URDF -> MJCF
│   └── run_all.sh
├── Dockerfile / environment.yml
└── .github/workflows/ci.yml
```

**Practices**

- **Automate the export chain** (for example, xacro → URDF → MJCF or SDF) so the model is regenerated, not hand-edited in multiple places.
- **Continuous integration** runs model checks, verification tests, and regression trajectories on every change.
- **Pin versions** of the simulator, physics libraries, and dependencies; container images make results portable.
- **Log run metadata:** model hash, solver settings, random seeds, and software versions alongside every result.
- **Separate configuration from code:** parameters in YAML files that the calibration process can update.
- **Golden-trajectory regression tests:** fixed inputs, stored reference outputs, tolerance-based comparison.

**Example: CI regression test for a golden trajectory and gravity hold**

```python
import numpy as np
import pytest

def test_gravity_hold(sim_factory):
    sim = sim_factory()
    q0 = np.array([0.3, -0.5, 0.8, 0.0, 0.4, 0.0])
    sim.reset(q0)
    tau_g = sim.gravity_torque(q0)              # model-based gravity term
    for _ in range(2000):
        sim.step(tau_g)
    assert np.max(np.abs(sim.q - q0)) < 1e-3, "Arm drifted while holding gravity torque"

def test_golden_trajectory(sim_factory, golden_path="tests/golden/traj1.npz"):
    ref = np.load(golden_path)
    sim = sim_factory()
    out = sim.run_trajectory(ref["q_des"], ref["dt"])
    rms = np.sqrt(np.mean((out.q - ref["q_out"]) ** 2))
    assert rms < 1e-3, f"Regression: RMS deviation {rms:.2e} rad from golden output"
```

### Safety, Ethics, and Responsible Practice

- **Simulation is not a safety certificate.** A controller that performs well in simulation can still be unsafe on hardware. Deploy first with reduced speed and torque limits, physical E-stops, and independent safety-rated limits that do not depend on the controller under test.
- **Staged deployment:** software-in-the-loop, then hardware-in-the-loop, then hardware with restricted envelope, then full operation, with defined go/no-go criteria at each stage.
- **Human safety:** if the robot works near people, follow applicable standards (for example, ISO 10218 for industrial robots and ISO/TS 15066 for collaborative operation) and involve qualified safety engineers.
- **Honest reporting:** state the validated envelope, known limitations, and unmodeled effects. Avoid implying real-world performance where only simulation evidence exists.
- **Data and IP:** confirm licensing of CAD models, meshes, and third-party robot descriptions before publishing, and respect confidentiality of proprietary designs.
- **Reproducibility:** publish configuration, seeds, and (where permitted) data so others can verify claims.

### Implementation Roadmap for a Capstone

```mermaid
flowchart LR
    A["1. Define requirements & validation envelope"] --> B["2. Prepare CAD & export meshes"]
    B --> C["3. Generate URDF/MJCF; run model checks"]
    C --> D["4. Walking skeleton: model loads, joints move in sim"]
    D --> E["5. Verification tests: gravity, energy, limits, timestep"]
    E --> F["6. Add actuator & sensor models"]
    F --> G["7. Baseline controller (PD / computed torque)"]
    G --> H["8. Collect hardware or reference data"]
    H --> I["9. System identification & calibration"]
    I --> J["10. Validation on held-out data"]
    J --> K["11. Robustness campaigns & acceptance tests"]
    K --> L["12. Documentation, demo, reproducibility package"]
    J -->|"gap too large"| I
    K -->|"requirements unmet"| G
```

**Suggested milestone evidence**

| Milestone | Demonstrable Evidence |
| --- | --- |
| M1: Model loads | Robot visualized; joint sliders move correct axes in expected directions |
| M2: Model verified | All automated model checks and gravity/energy tests pass in CI |
| M3: Baseline control | Trajectory tracking plot with quantified RMS error in simulation |
| M4: Calibrated | Identified parameters with uncertainty and conditioning report |
| M5: Validated | Held-out comparison plots and metrics against measured or reference data |
| M6: Controller accepted | Robustness campaign summary against stated requirements |
| M7: Portfolio-ready | README, architecture diagram, validation report, demo video, one-command reproduction |

### Common Pitfalls

- **Exporting CAD verbatim.** Dense meshes as collision geometry produce slow, unstable simulations.
- **Wrong units.** Millimeter-versus-meter errors silently scale inertia by factors of $10^6$.
- **Incorrect inertial frames.** The inertia tensor's frame and the `<inertial><origin>` mistakes yield physically wrong rotations.
- **Non-physical inertias.** Unconstrained identification or copy-paste errors yield negative or violating inertia tensors.
- **Circular validation.** Testing a controller whose internal model exactly equals the simulator's plant hides model-mismatch problems.
- **Ignoring actuator limits, delay, and noise.** Controllers that rely on perfect torque commands or clean derivatives fail on hardware.
- **Time-step and solver sensitivity.** Results that change when the step size changes indicate numerical artifacts, not physics.
- **Validating on calibration data.** Reporting fit quality on the same data used for identification overstates accuracy.
- **Over-fitting contact parameters** to one scenario, then failing on a different contact condition.
- **No validated envelope.** Claiming general accuracy without specifying payload, speed, and workspace ranges.
- **Manual, unversioned model edits** that make results irreproducible.
- **Skipping staged hardware deployment**, going straight from simulation to full-speed operation.
- **Overselling.** [Unverified] Reported sim-to-real success rates in the literature are often achieved under favorable, carefully tuned conditions; local measurement on the actual system is the reliable basis for claims.

### Conclusion

Building a robot simulation from CAD to controller validation is a chain of **translation, parameterization, verification, calibration, and validation steps**, each of which can silently invalidate the final claim if skipped. CAD supplies geometry; credibility comes from carefully derived inertial parameters, correct joint and actuator models, realistic sensor behavior, verified numerical behavior, calibration against measured data, and validation on independent cases within a stated envelope. Controllers should be developed in layers, tested against a plant that deliberately differs from the controller's internal model, and accepted only through requirement-driven, statistically framed robustness campaigns. The strongest capstone and portfolio results pair a **fully automated, version-controlled pipeline** with **honest validation evidence and clearly stated limitations**, and treat hardware deployment as a staged, safety-governed step rather than an automatic consequence of good simulation results.

### Related Topics

- **Next Steps:**
  - URDF, Xacro, SDF, MJCF, and USD authoring and conversion workflows
  - Mesh processing and collision-geometry simplification (convex decomposition, primitives)
  - Rigid-body dynamics algorithms (RNEA, ABA, CRBA) and library usage (Pinocchio, Drake, RBDL)
  - Inertial parameter identification, physically consistent estimation, and excitation trajectory design
  - Actuator, transmission, and friction modeling (series-elastic, harmonic drive, Stribeck friction)
  - Contact modeling and solver tuning in MuJoCo, Gazebo, and Isaac Sim
  - Sensor modeling: IMU noise (Allan variance), encoder quantization, camera and LiDAR simulation
  - Computed-torque, impedance, operational-space, and model predictive control implementation
  - Domain randomization, residual learning, and sim-to-real transfer for learned controllers
  - Hardware-in-the-loop and real-time simulation setups
  - Statistical robustness analysis and reliability demonstration with Monte Carlo campaigns
  - Continuous integration and regression testing for simulation models
  - Robot safety standards and staged deployment practices (ISO 10218, ISO/TS 15066)
  - Presenting simulation-validation evidence in a portfolio: reports, demos, and reproducibility packages