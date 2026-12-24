## Open RMF for Multi Robot Interoperability


### Overview

Open-RMF (Robotics Middleware Framework) is an open-source set of libraries, ROS 2 nodes, and tools for coordinating **heterogeneous robot fleets that share a physical space**. Individual vendors usually ship their own navigation stack and fleet manager, and these systems cannot see each other. Two robots from different vendors can deadlock in a corridor, queue badly for an elevator, or compete for the same charger. Open-RMF adds a vendor-neutral coordination layer above the individual fleets so that they can:

- share one **traffic schedule** and avoid conflicts or negotiate resolutions;
- receive tasks from one **dispatcher** that assigns work to the most suitable fleet;
- share **building infrastructure** (doors, lifts, workcells, chargers) through standard messages;
- be monitored and controlled from a common **API and dashboard**.

Open-RMF works from a traffic schedule in which each robot submits its planned trajectory. The link between RMF and a specific fleet is a *fleet adapter*, which translates between RMF's schedule and task world and the fleet's native command and status world. Writing and operating fleet adapters is the main engineering activity in an Open-RMF deployment. [robocloudhub](https://www.robocloudhub.tech/learn/blog/open-rmf-robotics-fleet-management)[robocloudhub](https://www.robocloudhub.tech/learn/blog/open-rmf-robotics-fleet-management)

**Key Points**

- Open-RMF does **not replace** a robot's local navigation (for example Nav2) or a vendor's fleet manager. It coordinates *between* fleets and the building, and delegates execution to them through adapters.
- Interoperability is achieved through well-defined interfaces: ROS 2 message types for traffic, tasks, doors, lifts, dispensers, and ingestors; a navigation graph describing where robots may travel; and adapter APIs for each fleet.
- Integration depth is a design choice: *full control* (RMF plans and commands paths), *traffic light* (the fleet navigates; RMF holds or releases it at checkpoints), or *read-only* (RMF only observes positions).
- Package names, launch files, message schemas, and supported ROS 2 distributions change between releases. Verify them against the installed version and the Open-RMF documentation; [Unverified] details marked below are especially version-dependent.

### Core Components

| Component | Typical packages / repositories | Responsibility |
| --- | --- | --- |
| Traffic library and schedule | `rmf_traffic`, `rmf_traffic_ros2` (schedule node, negotiation) | Stores participant itineraries, detects conflicts, supports path planning and negotiation |
| Task system | `rmf_task`, `rmf_task_ros2`, `rmf_task_msgs` | Task definitions, task planner (assignment), dispatcher node and bidding |
| Fleet adapter library | `rmf_fleet_adapter` (C++), `rmf_fleet_adapter_python` (bindings) | API for connecting a fleet; plans paths, manages tasks per robot, reports state |
| Battery model | `rmf_battery` | Estimates energy use and state of charge for planning and charging decisions |
| Infrastructure messages | `rmf_door_msgs`, `rmf_lift_msgs`, `rmf_dispenser_msgs`, `rmf_ingestor_msgs` and supervisors | Standard interfaces for doors, lifts, and workcell hand-offs |
| Maps and editors | `rmf_building_map_tools`, traffic editor / site editor | Building description to navigation graphs and simulation worlds |
| Simulation | `rmf_demos`, `rmf_simulation` plugins | Demo worlds (office, hotel, airport, clinic) and Gazebo plugins for doors, lifts, and robots |
| Web | `rmf-web` (API server, dashboard framework) | HTTP/WebSocket API, task submission, visualization |
| Example/real adapters | `rmf_demos_fleet_adapter`, `fleet_adapter_template`, `free_fleet` | Reference or generic adapters to start from |

### Architecture

(svg_diagram) Open-RMF layered architecture:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 520" width="960" height="520" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Open-RMF Layered Architecture (svg_diagram)</title>
<text x="480" y="24" text-anchor="middle" font-size="16" font-weight="bold">Open-RMF Layered Architecture (svg_diagram)</text>
<rect x="20" y="45" width="920" height="70" rx="10" fill="#f3e8ff" stroke="#7e22ce" />
<text x="40" y="66" font-weight="bold" fill="#7e22ce">Users and business systems</text>
<rect x="40" y="76" width="200" height="30" rx="6" fill="#fff" stroke="#7e22ce" />
<text x="140" y="96" text-anchor="middle">Web dashboard</text>
<rect x="260" y="76" width="200" height="30" rx="6" fill="#fff" stroke="#7e22ce" />
<text x="360" y="96" text-anchor="middle">REST / WebSocket clients</text>
<rect x="480" y="76" width="200" height="30" rx="6" fill="#fff" stroke="#7e22ce" />
<text x="580" y="96" text-anchor="middle">WMS / MES / ERP</text>
<rect x="700" y="76" width="220" height="30" rx="6" fill="#fff" stroke="#7e22ce" />
<text x="810" y="96" text-anchor="middle">Scripts (ros2 run dispatch_*)</text>
<rect x="20" y="135" width="920" height="120" rx="10" fill="#fff4e5" stroke="#c2410c" />
<text x="40" y="156" font-weight="bold" fill="#c2410c">Open-RMF core (ROS 2)</text>
<rect x="40" y="168" width="200" height="75" rx="6" fill="#fff" stroke="#c2410c" />
<text x="140" y="190" text-anchor="middle">API server</text>
<text x="140" y="208" text-anchor="middle" font-size="11">rmf-web, task and state APIs</text>
<text x="140" y="224" text-anchor="middle" font-size="11">auth, history</text>
<rect x="260" y="168" width="200" height="75" rx="6" fill="#fff" stroke="#c2410c" />
<text x="360" y="190" text-anchor="middle">Task dispatcher</text>
<text x="360" y="208" text-anchor="middle" font-size="11">bidding, assignment</text>
<text x="360" y="224" text-anchor="middle" font-size="11">task state and logs</text>
<rect x="480" y="168" width="200" height="75" rx="6" fill="#fff" stroke="#c2410c" />
<text x="580" y="190" text-anchor="middle">Traffic schedule</text>
<text x="580" y="208" text-anchor="middle" font-size="11">itineraries, conflict detection</text>
<text x="580" y="224" text-anchor="middle" font-size="11">negotiation</text>
<rect x="700" y="168" width="220" height="75" rx="6" fill="#fff" stroke="#c2410c" />
<text x="810" y="190" text-anchor="middle">Door / lift supervisors</text>
<text x="810" y="208" text-anchor="middle" font-size="11">session arbitration</text>
<text x="810" y="224" text-anchor="middle" font-size="11">dispenser / ingestor flow</text>
<rect x="20" y="280" width="920" height="110" rx="10" fill="#e6f7ec" stroke="#15803d" />
<text x="40" y="301" font-weight="bold" fill="#15803d">Adapters (integration layer)</text>
<rect x="40" y="312" width="200" height="66" rx="6" fill="#fff" stroke="#15803d" />
<text x="140" y="334" text-anchor="middle">Fleet adapter: vendor A</text>
<text x="140" y="352" text-anchor="middle" font-size="11">full control</text>
<rect x="260" y="312" width="200" height="66" rx="6" fill="#fff" stroke="#15803d" />
<text x="360" y="334" text-anchor="middle">Fleet adapter: vendor B</text>
<text x="360" y="352" text-anchor="middle" font-size="11">traffic light</text>
<rect x="480" y="312" width="200" height="66" rx="6" fill="#fff" stroke="#15803d" />
<text x="580" y="334" text-anchor="middle">Fleet adapter: Nav2 fleet</text>
<text x="580" y="352" text-anchor="middle" font-size="11">via middleware bridge</text>
<rect x="700" y="312" width="220" height="66" rx="6" fill="#fff" stroke="#15803d" />
<text x="810" y="334" text-anchor="middle">Door / lift / workcell adapters</text>
<text x="810" y="352" text-anchor="middle" font-size="11">BACnet, Modbus, REST, PLC</text>
<rect x="20" y="410" width="920" height="90" rx="10" fill="#eff6ff" stroke="#1a56db" />
<text x="40" y="431" font-weight="bold" fill="#1a56db">Physical world</text>
<rect x="40" y="442" width="200" height="48" rx="6" fill="#fff" stroke="#1a56db" />
<text x="140" y="470" text-anchor="middle">Vendor A robots and manager</text>
<rect x="260" y="442" width="200" height="48" rx="6" fill="#fff" stroke="#1a56db" />
<text x="360" y="470" text-anchor="middle">Vendor B robots and manager</text>
<rect x="480" y="442" width="200" height="48" rx="6" fill="#fff" stroke="#1a56db" />
<text x="580" y="470" text-anchor="middle">ROS 2 / Nav2 robots</text>
<rect x="700" y="442" width="220" height="48" rx="6" fill="#fff" stroke="#1a56db" />
<text x="810" y="470" text-anchor="middle">Doors, elevators, conveyors</text>
<line x1="480" y1="115" x2="480" y2="133" stroke="#333" stroke-width="1.5" marker-end="url(#a5)" />
<line x1="480" y1="255" x2="480" y2="278" stroke="#333" stroke-width="1.5" marker-end="url(#a5)" />
<line x1="480" y1="390" x2="480" y2="408" stroke="#333" stroke-width="1.5" marker-end="url(#a5)" />
</svg>

### Integration Levels

Open-RMF supports different degrees of control, so that a robot with a closed navigation stack can still participate.

| Level | Who plans motion | What the adapter provides | When it fits |
| --- | --- | --- | --- |
| **Full control** | RMF plans paths on the navigation graph and commands each waypoint sequence | Command path following, report position and battery, support stop/resume | Robots that accept waypoint or goal commands from an external system |
| **Easy full control** | Same behavior, but through a simplified adapter API with callbacks | `navigate`, `stop`, and action callbacks plus periodic state updates | Most new integrations (it hides schedule and plan-following details) |
| **Traffic light** | The fleet's own planner | Report planned paths and positions; accept hold/proceed decisions at checkpoints | Vendor systems that cannot accept externally planned paths |
| **Read only** | The fleet's own planner | Publish observed paths or positions | Robots that cannot be controlled; RMF avoids but cannot command them |

The EasyFullControl API was added to `rmf_fleet_adapter` in the Jazzy release of Open-RMF. Its C++ API documents classes such as `EasyFullControl`, `CommandExecution`, `Destination`, `RobotCallbacks`, `RobotConfiguration`, and `RobotState`, and the adapter class offers entry points for adding easy fleets and easy traffic-light participants. [github](https://github.com/open-rmf/rmf/releases)[ros](https://docs.ros.org/en/ros2_packages/jazzy/api/rmf_fleet_adapter/genindex.html)

### Mathematical Foundations

#### Trajectories and Conflict Detection

A participant's itinerary is a sequence of *trajectories*; each trajectory is a list of waypoints with a time $t_i$, position $\mathbf{p}_i$, and velocity $\mathbf{v}_i$. Between consecutive waypoints, position is interpolated with a cubic Hermite spline. With $\tau = (t - t_i)/\Delta t_i$ and $\Delta t_i = t_{i+1} - t_i$:

$$\mathbf{p}(t) = h_{00}(\tau)\,\mathbf{p}_i + h_{10}(\tau)\,\Delta t_i\,\mathbf{v}_i + h_{01}(\tau)\,\mathbf{p}_{i+1} + h_{11}(\tau)\,\Delta t_i\,\mathbf{v}_{i+1}$$

where $h_{00}, h_{10}, h_{01}, h_{11}$ are the Hermite basis polynomials. Each participant has a *profile*: a **footprint** shape (the space the robot occupies) and a **vicinity** shape (extra space it wants kept clear). Conceptually, two participants $a$ and $b$ conflict if, for some time $t$ in the overlap of their itineraries, one robot's footprint intersects the other's vicinity. For circular shapes with footprint radius $r^{f}$ and vicinity radius $r^{v}$:

$$\exists\, t:\quad \lVert \mathbf{p}_a(t) - \mathbf{p}_b(t) \rVert < r^{f}_a + r^{v}_b \quad \text{or} \quad \lVert \mathbf{p}_a(t) - \mathbf{p}_b(t) \rVert < r^{f}_b + r^{v}_a$$

When the schedule detects a conflict, the participants take part in a **negotiation**: each adapter proposes alternative itineraries (for example waiting, taking another lane, or moving aside), and the negotiation continues until a conflict-free combination is found or the process is escalated.

#### Time Along a Lane

For lane length $d$, speed limit $v$, and acceleration limit $a$, a start-to-stop trapezoidal velocity profile gives the traversal time:

$$t_{lane} =
\begin{cases}
\dfrac{d}{v} + \dfrac{v}{a} & d \ge \dfrac{v^2}{a} \quad \text{(reaches cruise speed)} \\[2mm]
2\sqrt{\dfrac{d}{a}} & d < \dfrac{v^2}{a} \quad \text{(triangular profile)}
\end{cases}$$

Planners on the navigation graph search for the sequence of lanes and waits that reaches the goal earliest while respecting the schedule; the cost of a plan is the arrival time (plus penalties such as extra waiting or turning).

#### Task Assignment

Let $R$ be the set of robots, $K$ the set of tasks, $x_{rk} \in \{0, 1\}$ the assignment variable, and $c_{rk}$ the cost (for example completion time or energy) of robot $r$ performing task $k$ given its queue. A simplified assignment problem is

$$\min_{x} \sum_{r \in R} \sum_{k \in K} c_{rk}\, x_{rk} \quad \text{s.t.} \quad \sum_{r} x_{rk} = 1 \;\; \forall k, \qquad \mathrm{SOC}_r \ge \mathrm{SOC}_{min} \text{ after assigned tasks}$$

Open-RMF's task planner and dispatcher implement assignment with a configurable objective (for example minimizing finish time) and battery feasibility; exact algorithms and defaults depend on the release.

#### Energy Model

A typical mobile-robot power model decomposes total power into mechanical, ambient (computing and sensing), and tool contributions:

$$P_{total} = \frac{P_{mech}}{\eta} + P_{amb} + P_{tool}, \qquad P_{mech} = (m a + \mu m g)\, v + I \alpha \omega$$

with mass $m$, friction coefficient $\mu$, moment of inertia $I$, drive efficiency $\eta$. The state of charge evolves as

$$\mathrm{SOC}(t + \Delta t) = \mathrm{SOC}(t) - \frac{P_{total}\,\Delta t}{E_{capacity}}$$

These quantities correspond to the mechanical, ambient, tool, and battery systems typically configured per fleet, and they are used to decide when a robot must return to a charger.

#### Coordinate Frame Alignment

A vendor's map coordinates rarely match RMF's map. A 2D similarity transform with scale $s$, rotation $\phi$, and translation $\mathbf{t}$ maps robot coordinates to RMF coordinates:

$$\mathbf{p}_{rmf} = s\,R(\phi)\,\mathbf{p}_{robot} + \mathbf{t}, \qquad \theta_{rmf} = \theta_{robot} + \phi$$

The parameters are estimated from $n$ reference points measured in both frames by least squares (the Umeyama method): with centered point sets and covariance $\Sigma = \frac{1}{n}\sum_i (\mathbf{d}_i - \bar{\mathbf{d}})(\mathbf{s}_i - \bar{\mathbf{s}})^\top = U D V^\top$,

$$R = U S V^\top, \qquad s = \frac{\operatorname{tr}(D S)}{\sigma_s^2}, \qquad \mathbf{t} = \bar{\mathbf{d}} - s R \bar{\mathbf{s}}$$

where $S = \operatorname{diag}(1, \operatorname{sign}(\det(U V^\top)))$ prevents reflections and $\sigma_s^2$ is the variance of the source points.

### Installation and Deployment Topology

Open-RMF has been released as binary and source packages for ROS 2 Jazzy Jalisco, primarily on Ubuntu 24.04 (amd64 and arm64), with the demo packages requiring a source build in that release. [Unverified] Support for newer ROS 2 distributions lags core ROS releases; one third-party Open-RMF project reported in 2026 that the fleet adapter, dispatcher, and websocket packages had no release for ROS 2 Lyrical and therefore ran RMF in a separate Jazzy container. Check the current Open-RMF release notes before selecting a ROS 2 distribution. [github](https://github.com/open-rmf/rmf/releases)[github](https://github.com/RaduPotlog/rover_rmf)

```bash
# Binary install on a supported distribution (names may vary by release)
sudo apt install ros-<distro>-rmf-dev        # metapackage (core libraries and ROS 2 nodes)

# Demos and web components are often built from source
mkdir -p ~/rmf_ws/src && cd ~/rmf_ws
git clone https://github.com/open-rmf/rmf_demos.git src/rmf_demos -b <branch>
rosdep install --from-paths src --ignore-src -yr
colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release
```

**Typical runtime processes**

| Process | Count | Notes |
| --- | --- | --- |
| Traffic schedule node | 1 (optionally with a monitor/standby) | Central database of itineraries; critical for conflict detection |
| Task dispatcher | 1 | Receives task requests, runs bidding, publishes task state |
| Fleet adapter | 1 per fleet (some designs use one process for several fleets) | The only fleet-specific code |
| Door / lift supervisors and adapters | 1 each per building system | Arbitrate multiple robots and translate to building controllers |
| API server and dashboard | 1 | Web access, authentication, history |
| Visualization (schedule, fleet states) | optional | RViz or web-based |

The Open-RMF web packages support Ubuntu 24.04 with ROS 2 Jazzy and the latest Open-RMF release, and the fleet adapters in a deployment must be configured to use the API server's endpoints. The `rmf_demos` changelog records a `server_uri` option added to the dispatcher node for this connection. [github](https://github.com/open-rmf/rmf-web)[ros](https://docs.ros.org/en/jazzy/p/rmf_demos/CHANGELOG.html)

### Maps and Navigation Graphs

RMF plans on a **navigation graph**: vertices (waypoints) joined by directed lanes, per level, with optional lift and door annotations. Graphs are produced from a building description (created in the traffic editor or site editor) by `rmf_building_map_tools`, or written by hand for simple cases.

```bash
# Generate navigation graphs and a simulation world from a building description (command syntax may vary by release)
ros2 run rmf_building_map_tools building_map_generator nav office.building.yaml ./nav_graphs
ros2 run rmf_building_map_tools building_map_generator gazebo office.building.yaml office.world ./models
```

**Illustrative navigation graph (`0.yaml` for one fleet)**

```yaml
building_name: office
levels:
  L1:
    vertices:
      - [0.0, 0.0, {name: "charger_A1", is_charger: true, is_parking_spot: true}]
      - [5.0, 0.0, {name: "hallway_mid"}]
      - [10.0, 0.0, {name: "pantry", pickup_dispenser: "coke_dispenser"}]
      - [10.0, 4.0, {name: "lounge", dropoff_ingestor: "coke_ingestor"}]
    lanes:
      - [0, 1, {speed_limit: 1.0}]
      - [1, 0, {speed_limit: 1.0}]
      - [1, 2, {speed_limit: 1.0}]
      - [2, 1, {speed_limit: 1.0}]
      - [2, 3, {speed_limit: 0.5}]
      - [3, 2, {speed_limit: 0.5}]
```

Design guidance:

- Use **one navigation graph per fleet**, because vehicle sizes, turning, and allowed lanes differ; all graphs share the same global coordinates.
- Add parking, charging, and holding vertices deliberately; they define where idle robots wait without blocking traffic.
- Keep lanes **bidirectional only where physically safe**; one-way lanes reduce head-on negotiation.
- Name vertices consistently because task requests refer to them.

### Fleet Configuration

Each fleet is configured with its limits, physical profile, battery model, task capabilities, and robot list. The schema belongs to the adapter implementation (the standard demos adapters share a common layout); the following is an illustrative configuration, not a fixed schema.

```yaml
rmf_fleet:
  name: "tinyFleet"
  limits:
    linear: [0.7, 0.75]        # max velocity (m/s), max acceleration (m/s^2)
    angular: [0.6, 2.0]        # max angular velocity (rad/s), acceleration (rad/s^2)
  profile:
    footprint: 0.3             # radius (m) of the robot body
    vicinity: 0.5              # radius (m) of the space to keep clear
  reversible: true
  battery_system:
    voltage: 12.0
    capacity: 24.0             # Ah
    charging_current: 5.0      # A
  mechanical_system:
    mass: 20.0                 # kg
    moment_of_inertia: 10.0
    friction_coefficient: 0.22
  ambient_system:
    power: 20.0                # W
  tool_system:
    power: 0.0
  recharge_threshold: 0.2      # start looking for a charger below 20 percent
  recharge_soc: 1.0
  account_for_battery_drain: true
  task_capabilities:
    loop: true
    delivery: true
    clean: false
  finishing_request: "park"    # what a robot does when idle: park, charge, or nothing
  robots:
    tinyRobot1:
      charger: "charger_A1"
      responsive_wait: true
    tinyRobot2:
      charger: "charger_A2"
      responsive_wait: true
  fleet_manager:
    prefix: "http://127.0.0.1:22011/open-rmf/demo_fm"
    user: "fleet_user"
    password: "change_me"
  robot_state_update_frequency: 0.5   # seconds
  reference_coordinates:
    L1:
      rmf:   [[0.0, 0.0], [10.0, 0.0], [10.0, 4.0], [0.0, 4.0]]
      robot: [[100.0, 200.0], [300.0, 200.0], [300.0, 280.0], [100.0, 280.0]]
```

`reference_coordinates` supplies the paired points used to compute the transform described in the mathematics section.

### Fleet Adapters

#### Adapter Responsibilities

A fleet adapter does the following:

1. **Register** the fleet, its profile, and each robot as participants in the traffic schedule.
2. **Report state** periodically: map/level, position (x, y, yaw), battery, and activity status.
3. **Execute commands** produced by RMF: navigate to a destination, stop, and perform fleet-specific actions.
4. **Translate** between RMF's conventions (meters, radians, RMF map frame, graph vertices) and the vendor's (units, frames, mission models, authentication).
5. **Handle edge cases**: command rejection, localization loss, blocked paths (request replanning), emergency stop, and lost communications.

#### Adapter Architectures

- **Vendor REST API adapter**: The `rmf_demos_fleet_adapter` package is a Python fleet adapter template with a REST fleet manager (built with FastAPI) in front of the robots, and the adapter relays commands and reads state through it. Its fleet manager exposes endpoints for status, navigate, stop, and start-activity, each addressed per robot. This pattern fits commercial robots that already provide HTTP or cloud APIs. [github](https://github.com/open-rmf/rmf_demos/tree/main/rmf_demos_fleet_adapter)[ros](https://docs.ros.org/en/iron/p/rmf_demos_fleet_adapter)
- **ROS 2 / Nav2 fleets**: Free Fleet is a Python implementation of the Open-RMF fleet adapter that uses Zenoh as the communication layer between each robot and the adapter, allowing the adapter to control robots' navigation stacks. Each robot's navigation stack runs un-namespaced while its Zenoh bridge carries the robot name as namespace, so the adapter can address robots individually, and the adapter may run on a different ROS_DOMAIN_ID from the robots. Isolating robots from the RMF domain limits DDS discovery traffic and name clashes. [github](https://github.com/open-rmf/free_fleet)[github](https://github.com/open-rmf/free_fleet)
- **Standards-based bridge**: One public example uses an EasyFullControl adapter acting as VDA 5050 master control over MQTT, so the robot keeps its existing VDA 5050 connector and the only link is the MQTT protocol; the fleet configuration carries a transform from RMF coordinates to the robot's map frame. [github](https://github.com/RaduPotlog/rover_rmf)
- **Vendor-specific adapters**: A MiR adapter built with the Python bindings translates RMF path-following requests into move-to-coordinate missions for the robot and has to reconcile angle units and two coordinate systems. [github](https://github.com/open-rmf/fleet_adapter_mir)

The `rmf_fleet_adapter_python` package exposes bindings that allow a complete fleet adapter to be written in Python, and the bindings include mock adapters for tests. [ros](https://index.ros.org/p/rmf_fleet_adapter_python/)

#### Example: Vendor Fleet Manager (Stand-In for a Real Robot API)

A small REST service that simulates robots is useful for developing and testing an adapter without hardware. The endpoints mimic the style of the demo fleet manager.

```python
# fleet_manager.py - simulated vendor fleet manager (FastAPI)
import math
import threading
import time
from typing import Dict, Optional

import uvicorn
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel


class Target(BaseModel):
    x: float
    y: float
    yaw: float
    map_name: str
    speed_limit: float = 0.0


class SimRobot:
    def __init__(self, name: str, x: float, y: float, yaw: float, map_name: str):
        self.name, self.x, self.y, self.yaw, self.map_name = name, x, y, yaw, map_name
        self.battery = 1.0
        self.max_speed = 0.7
        self.target: Optional[Target] = None

    def step(self, dt: float) -> None:
        if self.target is None:
            return
        dx, dy = self.target.x - self.x, self.target.y - self.y
        dist = math.hypot(dx, dy)
        if dist < 0.05:
            self.x, self.y, self.yaw = self.target.x, self.target.y, self.target.yaw
            self.target = None
            return
        speed = self.target.speed_limit if self.target.speed_limit > 0.0 else self.max_speed
        stride = min(min(speed, self.max_speed) * dt, dist)
        self.x += stride * dx / dist
        self.y += stride * dy / dist
        self.yaw = math.atan2(dy, dx)
        self.battery = max(0.0, self.battery - 1e-4 * stride)


robots: Dict[str, SimRobot] = {
    'tinyRobot1': SimRobot('tinyRobot1', 100.0, 200.0, 0.0, 'L1'),
    'tinyRobot2': SimRobot('tinyRobot2', 100.0, 280.0, 0.0, 'L1'),
}
lock = threading.Lock()
app = FastAPI(title='demo fleet manager')


def snapshot(r: SimRobot) -> dict:
    return {'robot_name': r.name, 'map_name': r.map_name,
            'position': {'x': r.x, 'y': r.y, 'yaw': r.yaw},
            'battery': r.battery, 'moving': r.target is not None}


def get_robot(name: str) -> SimRobot:
    if name not in robots:
        raise HTTPException(status_code=404, detail=f'unknown robot {name}')
    return robots[name]


@app.get('/open-rmf/demo_fm/status/')
def status(robot_name: Optional[str] = None):
    with lock:
        if robot_name is None:
            return {'success': True, 'data': [snapshot(r) for r in robots.values()]}
        return {'success': True, 'data': snapshot(get_robot(robot_name))}


@app.post('/open-rmf/demo_fm/navigate/')
def navigate(robot_name: str, target: Target):
    with lock:
        get_robot(robot_name).target = target
    return {'success': True}


@app.post('/open-rmf/demo_fm/stop/')
def stop(robot_name: str):
    with lock:
        get_robot(robot_name).target = None
    return {'success': True}


def sim_loop() -> None:
    last = time.monotonic()
    while True:
        time.sleep(0.05)
        now = time.monotonic()
        dt, last = now - last, now
        with lock:
            for r in robots.values():
                r.step(dt)


if __name__ == '__main__':
    threading.Thread(target=sim_loop, daemon=True).start()
    uvicorn.run(app, host='127.0.0.1', port=22011)
```

#### Example: Robot API Client and Coordinate Transform

```python
# robot_api.py - what the adapter uses to talk to the vendor system
import math
from typing import Optional, Tuple

import numpy as np
import requests


class RobotToRmfTransform:
    """2D similarity transform: rmf = s * R(phi) * robot + t, fitted from reference points."""

    def __init__(self, rmf_points, robot_points):
        src = np.asarray(robot_points, dtype=float)
        dst = np.asarray(rmf_points, dtype=float)
        n = len(src)
        mu_s, mu_d = src.mean(axis=0), dst.mean(axis=0)
        s_c, d_c = src - mu_s, dst - mu_d
        cov = d_c.T @ s_c / n
        u, sig, vt = np.linalg.svd(cov)
        sign = 1.0 if np.linalg.det(u) * np.linalg.det(vt) >= 0 else -1.0
        e = np.diag([1.0, sign])
        self.R = u @ e @ vt
        var_s = float((s_c ** 2).sum() / n)
        self.scale = float((sig * np.diag(e)).sum() / var_s)
        self.t = mu_d - self.scale * self.R @ mu_s
        self.phi = math.atan2(self.R[1, 0], self.R[0, 0])

    def to_rmf(self, xy) -> np.ndarray:
        return self.scale * self.R @ np.asarray(xy, dtype=float) + self.t

    def to_robot(self, xy) -> np.ndarray:
        return (self.R.T @ (np.asarray(xy, dtype=float) - self.t)) / self.scale

    def yaw_to_rmf(self, yaw: float) -> float:
        return math.atan2(math.sin(yaw + self.phi), math.cos(yaw + self.phi))

    def yaw_to_robot(self, yaw: float) -> float:
        return math.atan2(math.sin(yaw - self.phi), math.cos(yaw - self.phi))


class RobotAPI:
    def __init__(self, prefix: str, timeout: float = 2.0):
        self.prefix, self.timeout = prefix.rstrip('/'), timeout

    def _get(self, path: str, **params) -> Optional[dict]:
        try:
            r = requests.get(f'{self.prefix}/{path}/', params=params, timeout=self.timeout)
            r.raise_for_status()
            return r.json()
        except (requests.RequestException, ValueError):
            return None                      # treat as "unknown", never crash the adapter loop

    def state(self, robot_name: str) -> Optional[dict]:
        res = self._get('status', robot_name=robot_name)
        return res['data'] if res and res.get('success') else None

    def position(self, robot_name: str) -> Optional[Tuple[float, float, float]]:
        d = self.state(robot_name)
        return (d['position']['x'], d['position']['y'], d['position']['yaw']) if d else None

    def battery_soc(self, robot_name: str) -> Optional[float]:
        d = self.state(robot_name)
        return d['battery'] if d else None

    def navigation_completed(self, robot_name: str) -> bool:
        d = self.state(robot_name)
        return bool(d) and not d['moving']

    def navigate(self, robot_name: str, pose, map_name: str, speed_limit: float = 0.0) -> bool:
        body = {'x': pose[0], 'y': pose[1], 'yaw': pose[2],
                'map_name': map_name, 'speed_limit': speed_limit}
        try:
            r = requests.post(f'{self.prefix}/navigate/', params={'robot_name': robot_name},
                              json=body, timeout=self.timeout)
            return r.ok and r.json().get('success', False)
        except (requests.RequestException, ValueError):
            return False

    def stop(self, robot_name: str) -> bool:
        try:
            r = requests.post(f'{self.prefix}/stop/', params={'robot_name': robot_name},
                              timeout=self.timeout)
            return r.ok and r.json().get('success', False)
        except (requests.RequestException, ValueError):
            return False
```

#### Example: Connecting the Adapter to RMF (EasyFullControl Pattern)

[Unverified] The following skeleton shows the structure of an EasyFullControl-style adapter. Exact module, class, and method names of the Python bindings (`rmf_adapter`, its `easy_full_control` submodule) and their argument lists differ between releases; start from the `fleet_adapter_template` repository or `rmf_demos_fleet_adapter` for the release in use and adapt this structure.

```python
# fleet_adapter.py - structure only; verify binding names against the installed release
import threading
import time

import rclpy
import rmf_adapter as adpt
import rmf_adapter.easy_full_control as rmf_easy

from robot_api import RobotAPI, RobotToRmfTransform


class RobotAdapter:
    """Wraps one robot: executes RMF commands and pushes state updates."""

    def __init__(self, name, api: RobotAPI, tf: RobotToRmfTransform):
        self.name, self.api, self.tf = name, api, tf
        self.update_handle = None            # set after the robot is added to the fleet
        self.execution = None                # active command (to report completion)

    # --- callbacks registered with RMF (RobotCallbacks) ---
    def navigate(self, destination, execution):
        x, y = self.tf.to_robot(destination.xy)           # RMF frame to robot frame
        yaw = self.tf.yaw_to_robot(destination.yaw)
        if self.api.navigate(self.name, (x, y, yaw), destination.map, destination.speed_limit or 0.0):
            self.execution = execution
        # else: report failure / request replan according to the release's API

    def stop(self, activity):
        self.api.stop(self.name)
        self.execution = None

    def execute_action(self, category, description, execution):
        pass                                  # fleet-specific actions (for example teleop, docking)

    # --- state loop ---
    def update(self):
        pos = self.api.position(self.name)
        soc = self.api.battery_soc(self.name)
        if pos is None or soc is None:
            return                            # communications problem: skip this cycle
        xy = self.tf.to_rmf(pos[:2])
        state = rmf_easy.RobotState('L1', [xy[0], xy[1], self.tf.yaw_to_rmf(pos[2])], soc)
        self.update_handle.update(state, self.execution.identifier if self.execution else None)
        if self.execution and self.api.navigation_completed(self.name):
            self.execution.finished()
            self.execution = None


def main():
    rclpy.init()
    adapter = adpt.Adapter.make('tiny_fleet_adapter')
    fleet_config = rmf_easy.FleetConfiguration.from_config_files('fleet.yaml', 'nav_graph.yaml')
    fleet_handle = adapter.add_easy_fleet(fleet_config)
    # For each robot in fleet.yaml: build RobotAdapter, create RobotCallbacks(navigate, stop, execute_action),
    # call fleet_handle.add_robot(...), store the returned update handle, and start a polling thread.
    adapter.start()
    # ... run polling threads; adapter.wait() to block until shutdown ...


if __name__ == '__main__':
    main()
```

Common causes of failure when robots are added: an assertion failure in `add_robot` occurred when the start set was empty, meaning the robot's initial position did not map onto the graph or the time source was not ready. Ensure each robot starts on or near a graph vertex and that clocks (including simulated time) are valid before adding robots. [github](https://github.com/open-rmf/rmf_ros2/pull/7)

### Infrastructure Adapters

Shared infrastructure is accessed through standard messages, so every fleet interacts with it the same way.

| System | Message packages | Mechanism |
| --- | --- | --- |
| Doors | `rmf_door_msgs` | Adapters publish door state; supervisors aggregate open requests from multiple sessions (robots) and open or close the door |
| Lifts | `rmf_lift_msgs` | Fleet adapters request a lift session for a destination floor; the lift adapter reports cabin position, door state, and availability |
| Dispensers and ingestors | `rmf_dispenser_msgs`, `rmf_ingestor_msgs` | Hand-off protocols for pickup and drop-off at workcells (conveyors, shelves, robotic arms) |
| Chargers | graph vertex properties and fleet configuration | Charger vertices in the navigation graph; chargers are assigned through adapters |

A door or lift adapter implements the building-specific protocol (BACnet, Modbus, vendor REST, PLC I/O) behind the standard messages. Because several fleets may request the same door or lift, the **supervisor** resolves sessions and prevents one fleet from closing a door while another robot is still passing.

Design rules:

- Keep infrastructure adapters stateless where possible and always publish a heartbeat state; dispatchers and fleet adapters treat missing state as "not available".
- Implement timeouts and fail-safe modes (for example hold doors open on communications loss only when this is safe for the facility).
- Do not let a vendor fleet bypass the supervisor to command a door directly; that breaks arbitration.

### Tasks and Dispatch

#### Task Types

Open-RMF defines task categories that fleets declare capabilities for, typically including patrol (visit places in order, optionally repeated), delivery (pickup from a dispenser and drop-off at an ingestor), clean, and compose (a custom sequence of phases or actions). Fleet configuration lists which categories each fleet accepts; the dispatcher only asks capable fleets to bid.

#### Bidding and Assignment Flow

```mermaid
sequenceDiagram
    participant U as Client (dashboard / API / script)
    participant D as Task dispatcher
    participant FA as Fleet adapter A
    participant FB as Fleet adapter B
    participant S as Traffic schedule
    participant R as Robot (via vendor API)
    U->>D: dispatch task request (category, description, start time)
    D->>FA: bid request
    D->>FB: bid request
    FA-->>D: bid (finish time, cost, feasibility)
    FB-->>D: bid (finish time, cost, feasibility)
    D->>D: select best bid
    D->>FA: award task
    FA->>FA: plan path on nav graph
    FA->>S: submit itinerary
    S-->>FA: conflict detected with fleet B
    FA->>FB: negotiation (propose alternatives)
    FB-->>FA: accept compatible itinerary
    FA->>R: navigate (waypoint 1)
    R-->>FA: position, battery updates
    FA->>S: update itinerary progress
    FA-->>D: task state (phase, progress, finished)
    D-->>U: task completed
```

#### Submitting Tasks

From the command line with the demo helper scripts (script names and options depend on the release):

```bash
ros2 run rmf_demos_tasks dispatch_patrol -p lounge pantry -n 2 --use_sim_time
ros2 run rmf_demos_tasks dispatch_delivery -p pantry -ph coke_dispenser -d hardware_2 -dh coke_ingestor --use_sim_time
```

Through the ROS 2 task API, a JSON request is wrapped in an API request message and published on the request topic; a response with the assigned task ID appears on the response topic. [Unverified] The JSON schema and topic names shown here follow the commonly documented layout and are release-dependent:

```json
{
  "type": "dispatch_task_request",
  "request": {
    "unix_millis_earliest_start_time": 0,
    "category": "patrol",
    "description": {
      "places": ["pantry", "lounge"],
      "rounds": 2
    },
    "requester": "warehouse_wms",
    "priority": 0
  }
}
```

Through the API server (recommended for integrations with business systems), tasks are created, queried, and cancelled over HTTP or WebSocket with authentication; FastAPI-style interactive documentation is typically available at the server's `/docs` path.

Practical notes:

- Task start times must match the clock in use. When tasks are created from the web dashboard in a simulated deployment, the requested start time has to suit simulation time, which starts at unix millisecond zero. [github](https://github.com/open-rmf/rmf-web)
- Treat task IDs as the correlation key between the business system and RMF; store them on creation and subscribe to state updates rather than polling.
- Specify `finishing_request` behavior (park, charge, nothing) in each fleet so idle robots do not block corridors.

### Traffic Negotiation and Deadlock Avoidance

- **Prevention**: a well-designed navigation graph (one-way lanes in narrow corridors, passing bays, dedicated parking and charging vertices) reduces conflicts more effectively than negotiation alone.
- **Negotiation**: when itineraries conflict, adapters propose alternatives; the process uses participant priorities and the cost of each proposal. Negotiation is bounded in time; unresolved conflicts escalate (for example one participant waits).
- **Responsiveness**: participants that cannot adjust their path (for example read-only or teleoperated vehicles, or humans detected as obstacles) are treated as fixed constraints that responsive robots plan around.
- **Replanning**: adapters replan when a robot is delayed, blocked, or when the schedule changes. Configure `max_delay`-style thresholds and retreat-to-charger intervals to control how aggressively adapters react to deviations.
- **Waiting behavior**: whether an idle robot stays responsive (moves out of the way) or holds its position is a per-robot setting; responsive waiting reduces blockages but increases motion.

### Web API and Dashboard

The `rmf-web` packages provide a **dashboard** and an **API server** that gathers state from RMF via a WebSocket connection, stores history, and exposes REST and WebSocket interfaces. They are described as a collection of web-based packages for visualizing and controlling all aspects of Open-RMF deployments, with Docker images available for trying them with `rmf_demos`. If floor plans fail to load, the likely cause is missing walls in the building description's levels, which can be added with the traffic editor or site editor. [github](https://github.com/open-rmf/rmf-web)[github](https://github.com/open-rmf/rmf-web)

Production considerations: put the API server behind TLS and a reverse proxy, use an identity provider (OIDC) rather than static tokens, restrict network access between the RMF domain and untrusted networks, and log task submissions with the requester identity.

### Simulation and Testing

- **Demo worlds**: `rmf_demos` provides office, hotel, airport terminal, clinic, and campus-style worlds with simulated doors, lifts, dispensers, and robots; use them to rehearse tasks and negotiations.
- **Mock adapters**: The Python bindings include mock adapter classes, which allow adapter logic to be unit tested without a full RMF installation. [ros](https://index.ros.org/p/rmf_fleet_adapter_python/)
- **Hardware-in-the-loop**: run the real adapter against the simulated vendor manager (like the FastAPI stand-in above) before connecting to production robots.
- **Scenario tests**: write launch tests that start the schedule, dispatcher, adapters, and a simulator, submit tasks over the API, and assert on task completion, absence of conflicts, and total time.
- **Fault injection**: drop the vendor API (timeouts), return invalid positions, hold a lift, kill a fleet adapter, and verify RMF behavior and alarms.
- **Replay**: record ROS bags of schedule, task, and fleet state topics for post-incident analysis.

### Operational Concerns

| Concern | Guidance |
| --- | --- |
| **Time** | Use one clock domain. In simulation set `use_sim_time` for all RMF nodes and adapters; in production synchronize hosts with NTP or PTP |
| **DDS and network** | RMF nodes use ROS 2 discovery; keep the RMF domain separate from robot domains (as in the Zenoh-bridged pattern) and tune discovery on large networks. Test the chosen RMW implementation with the full deployment |
| **Reliability** | Run the traffic schedule with a standby/monitor if the release supports it; supervise processes with systemd or container orchestration |
| **Security** | Authenticate and authorize API access; protect fleet manager credentials (do not store plain passwords in YAML in production); segment networks for robots and building controllers |
| **Observability** | Collect schedule and task states, adapter logs, and robot diagnostics; alarm on stalled tasks and robots that stop reporting |
| **Upgrades** | Pin RMF and ROS versions across all machines; upgrade adapters and core together; keep navigation graphs and configs in version control |
| **Safety** | RMF coordinates traffic but is not a safety system. Collision avoidance, speed and separation monitoring, and emergency stops remain the responsibility of each robot's safety-rated controllers |

### Common Problems and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Robot never appears in the schedule | Adapter failed to add the robot (start location not on graph, clock not ready, wrong fleet name) | Check adapter logs; place the robot at a graph vertex; verify the fleet name matches the navigation graph |
| Robots stop and wait indefinitely | Unresolved conflict, closed door or reserved lift, missing supervisor | Inspect the schedule visualizer and door/lift states; ensure supervisors run; review lane directions |
| Robot drives to wrong place | Wrong coordinate transform, angle units (degrees vs radians), mismatched map names | Recompute reference-point transform; validate with known points; convert units explicitly |
| Task stays "queued" | No fleet reports capability, battery infeasible, or no bids received | Check `task_capabilities`, `recharge_threshold`, graph connectivity to task places, and dispatcher logs |
| Dashboard shows no robots or tasks | API server not connected (URI mismatch) or authentication problem | Verify the dispatcher and adapters' server URI parameter and tokens |
| Tasks in simulation never start | Start time not in simulation time | Use simulated time for requests (`--use_sim_time` helper option or earliest start time near zero) |
| Frequent replans and jitter | Position noise or delayed updates, thresholds too tight | Filter state, increase update rate or tolerance, tune `max_delay` and responsiveness |
| Adapters fail only on some RMW or networks | Discovery or timing differences | Test RMW choices and discovery settings; split launches to control startup order |
| Fleet ignores stop commands | Vendor API semantics (pause vs cancel) not mapped | Map RMF stop to the vendor's equivalent; confirm state transitions in the adapter |

### Software Engineering Practices

1. **Keep adapters thin and testable.** Separate the vendor client (`RobotAPI`), the coordinate/unit transform, and the RMF glue; test each independently, with the glue using mock adapters.
2. **Treat configuration as code.** Navigation graphs, fleet YAMLs, and reference coordinates live in version control, are validated in CI (graph connectivity, named vertices present, task places reachable), and carry the building map version.
3. **Never block RMF callbacks.** Perform network I/O to vendors in worker threads with timeouts; callbacks should return quickly, and failures should surface as explicit task failures, not hangs.
4. **Be explicit about units and frames.** Use RMF conventions internally (meters, radians, RMF map frame) and convert only at the adapter boundary.
5. **Prefer idempotent, observable commands.** Retried navigation or stop requests must not corrupt robot state; log every command with task and robot IDs.
6. **Model failure.** Define what happens on communication loss, localization loss, battery emergency, and operator override; test these paths in simulation.
7. **Minimize integration depth when needed.** Start with traffic-light or read-only integration for hard-to-control vendors and move toward full control only if the vendor API supports it reliably.
8. **Document the interface contract** with each vendor: endpoints, authentication, rate limits, error semantics, map identifiers, and angle/coordinate conventions.
9. **Capacity-plan.** Measure schedule and adapter CPU and network usage as robots, lanes, and doors increase; large deployments may need domain splitting and tuned discovery.
10. **Version and rehearse upgrades** in a staging environment that mirrors the building graph and fleets before production rollout.

**Conclusion**

Open-RMF provides the coordination layer that lets heterogeneous robot fleets share facilities: a common traffic schedule with conflict detection and negotiation, a dispatcher that assigns tasks across fleets, standard interfaces for doors, lifts, and workcells, and a web API for operators and business systems. Interoperability is delivered by fleet adapters, whose quality determines how well RMF can plan and recover: careful coordinate and unit handling, robust state reporting, non-blocking command execution, and well-chosen integration depth (full control, traffic light, or read only). Simulation and mock adapters allow rigorous testing before deployment, while operational practices (time synchronization, network segmentation, security, versioned configuration, and monitoring) keep multi-vendor deployments dependable. Because Open-RMF packages, schemas, and supported ROS 2 distributions evolve, confirm details against the release in use.

**Related Topics**

- Navigation graph authoring with the traffic editor and site editor
- `rmf_traffic` internals: itineraries, planners, negotiation, and blockades
- `rmf_task` planner algorithms, task phases, and custom task categories
- Writing C++ fleet adapters: `RobotCommandHandle`, `FleetUpdateHandle`, and `EasyFullControl`
- Zenoh and DDS bridging strategies for multi-domain ROS 2 fleets
- VDA 5050 and other AGV/AMR interoperability standards
- Door, lift, and workcell integration with building automation protocols (BACnet, Modbus)
- Nav2 behaviors, multi-robot namespacing, and costmap sharing
- Fleet observability: telemetry, dashboards, and diagnostics aggregation
- Security architecture for fleet APIs: OIDC, TLS, secrets management, and network segmentation
- Large-scale deployment patterns: Kubernetes/containers, redundancy, and failover for schedule and dispatcher