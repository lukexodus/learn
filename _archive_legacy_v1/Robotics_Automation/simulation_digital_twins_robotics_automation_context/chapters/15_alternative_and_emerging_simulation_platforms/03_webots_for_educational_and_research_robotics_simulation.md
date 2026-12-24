## Webots for educational and research robotics simulation

### Overview

Webots is a free and open-source 3D robot simulator used in industry, education and research, developed and maintained by Cyberbotics Ltd. The project started in 1996, initially developed by Dr. Olivier Michel at the Swiss Federal Institute of Technology (EPFL) in Lausanne, Switzerland, and then from 1998 as a proprietary licensed product of Cyberbotics Ltd., a spin-off company of EPFL. Since December 2018, Webots has been released under the free and open-source Apache 2 license, and Cyberbotics continues to develop it, funded through paid customer support, training, and consulting for industry and academic research projects. The most recent stable release referenced in current documentation is Webots R2025a.

### Positioning: Education, Research, and Industry

Webots provides a complete development environment to model, program, and simulate robots, vehicles, and mechanical systems, and is explicitly described as beginner-friendly software meant to introduce newcomers to the world of robotics — making it a common choice for university robotics courses. At the same time, it is used across industry, education, and research, and continues to be used in graduate-level distributed/intelligent-systems coursework (e.g., EPFL's own robotics laboratories built around it), reflecting its dual role as both a teaching tool and a serious research platform.

### Core Architecture

Webots combines a modern GUI, physics engine, and rendering pipeline into one cross-platform application:

- **GUI** — a modern GUI built on Qt for editing simulations and robot controllers.
- **Physics engine** — an ODE (Open Dynamics Engine) fork, handling rigid-body dynamics, contact, friction, and joint constraints.
- **Rendering engine** — an OpenGL 3.3–based rendering engine referred to internally as "wren."
- **Cross-platform support** — runs under Windows, Linux, and macOS.

```mermaid
flowchart TD
    A[.wbt World File - cross-platform scene format] --> B[Webots Simulation Core]
    B --> C[ODE-fork Physics Engine]
    B --> D[wren OpenGL 3.3 Renderer]
    B --> E[Sensor/Actuator Simulation Layer]
    E --> F[Robot Controller Process]
    F -->|API calls| G{Controller Language}
    G --> H[C]
    G --> I[C++]
    G --> J[Python]
    G --> K[Java]
    G --> L[MATLAB]
    G --> M[ROS]
    F --> N[Commands back to simulated actuators]
    N --> B
```

### Scene and Asset Model

Webots worlds are stored in cross-platform `.wbt` files, a plain-text world description format capturing the scene graph, robot definitions, physical properties, and environment. Scene construction is supported through:

- A large built-in **asset library**, including robots, sensors, actuators, objects, and materials, to design complete robotics simulations without authoring every model from scratch.
- **CAD/format import**, including existing CAD models from Blender and URDF (Unified Robot Description Format) files, easing migration of real robot descriptions (e.g., from ROS-based projects) into simulation.
- **OpenStreetMap import**, allowing outdoor environments to be constructed from real-world map data for automotive or outdoor mobile-robot scenarios.

### Sensor and Actuator Simulation

Webots includes a broad, ready-to-use set of sensors and actuators frequently used in robotic experiments, including lidars, radars, proximity sensors, light sensors, touch sensors, GPS, accelerometers, cameras, emitters and receivers, rotational and linear servo motors, position and force sensors, LEDs, grippers, gyros, compass, and IMU devices. This breadth allows a wide range of robot classes to be modeled directly from the built-in device library rather than requiring custom sensor implementation for common cases.

### Supported Robot Categories

The platform supports creating a wide variety of simulations, including two-wheeled robots, industrial arms, legged robots, modular robots, automobiles, flying drones, autonomous underwater vehicles, tracked robots, and aerospace vehicles — spanning ground, aerial, underwater, and space robotics use cases within one tool.

### Controller Programming Model

Robot controller programs can be written outside of Webots in C, C++, Python, ROS, Java, and MATLAB using a simple API. This separation between the simulator and controller process means the same controller code structure used in simulation can often be transferred toward real robot deployment with comparatively limited adaptation, which is central to Webots' teaching value: students design, program, and simulate virtual robots which act and sense in a 3D environment, and the resulting robot controllers can then be transferred to real robots.

### Fidelity Trade-off: Kinematic vs. Physics Simulation

Webots can either simulate the full physics of the world and the robots — including nonlinear friction, slipping, and mass distribution — or simply apply kinematic laws, and the choice of simulation level is a deliberate trade-off between simulation speed and simulation realism. This makes Webots flexible for both fast prototyping/teaching scenarios (favoring speed) and higher-fidelity research validation (favoring physical realism).

### Example: Minimal Python Controller

```python
from controller import Robot

TIME_STEP = 64

robot = Robot()

# Initialize motors
left_motor = robot.getDevice('left wheel motor')
right_motor = robot.getDevice('right wheel motor')
left_motor.setPosition(float('inf'))
right_motor.setPosition(float('inf'))
left_motor.setVelocity(0.0)
right_motor.setVelocity(0.0)

# Initialize a distance sensor
ds = robot.getDevice('ds0')
ds.enable(TIME_STEP)

while robot.step(TIME_STEP) != -1:
    distance = ds.getValue()
    if distance < 500:
        left_motor.setVelocity(2.0)
        right_motor.setVelocity(-2.0)  # turn away from obstacle
    else:
        left_motor.setVelocity(4.0)
        right_motor.setVelocity(4.0)   # drive forward
```

**Example**

- A classic introductory Webots exercise uses a differential-drive robot (such as the e-puck, widely used in EPFL's own robotics coursework) with proximity sensors to implement simple obstacle-avoidance behavior, as shown above.
- Because Webots can either fully simulate physics or apply pure kinematics, the same controller code can often be validated first under kinematic simulation for logic correctness, then re-run under full physics to check for real-world dynamic effects such as wheel slip.

### Utility Features

- **Screenshot and recording** — Webots offers the possibility to take screenshots and record simulations, useful for coursework submissions, demonstrations, and research documentation.
- **ROS integration** — native support for ROS-based controllers allows Webots to slot into existing ROS robotics pipelines rather than requiring a fully separate toolchain.

### Common Pitfalls

- **Running Webots remotely over thin connections** — Webots has difficulties running remotely due to its graphically-intensive nature, and running it locally on a desktop or in a lab is generally recommended over remote/virtualized access.
- **Mismatched simulator versions between students/labs** — because Webots evolves across releases (e.g., R2022a vs. R2025a), course materials and lab machines should be checked for matching versions before an exercise, since APIs and world-file compatibility can shift between releases.
- **Defaulting to full-physics simulation when kinematics would suffice** — for early-stage logic development or large-scale teaching deployments, kinematic-only simulation is faster and often sufficient; reserving full nonlinear physics for later validation stages improves iteration speed.
- **Underestimating asset/import complexity** — imported CAD or URDF models may require manual adjustment of collision geometry, mass properties, or joint definitions to behave correctly under Webots' ODE-based physics, rather than working correctly purely out of the box.

**Related Topics**

- URDF and CAD import workflows for robot model authoring
- ROS integration patterns for Webots-based robotics pipelines
- ODE (Open Dynamics Engine) physics fundamentals and rigid-body contact modeling
- Comparative evaluation of Webots against Gazebo, MuJoCo, and Isaac Sim for teaching vs. research use cases
- Sim-to-real transfer considerations when moving Webots controllers to physical hardware
- Multi-robot and swarm robotics simulation design in Webots