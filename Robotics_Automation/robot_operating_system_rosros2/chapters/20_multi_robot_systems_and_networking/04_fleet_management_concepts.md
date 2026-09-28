## Fleet Management Concepts


### Overview

Fleet management encompasses the higher-level software and organizational layer responsible for supervising, monitoring, and directing a group of robots as a coordinated whole, rather than as independently operated units. It sits above per-robot autonomy stacks (navigation, manipulation) and below or alongside human operator interfaces, handling concerns such as job dispatch, health monitoring, resource contention, and lifecycle management across the fleet.

### Key Points

- Fleet management is distinct from **multi-robot coordination** (covered separately): coordination handles moment-to-moment interaction between robots (collision avoidance, task negotiation), while fleet management handles longer-horizon concerns — job queues, robot availability, maintenance state, and operator visibility.
- A fleet manager typically maintains a **robot registry** tracking each robot's identity, capabilities, current status, and location, forming the basis for dispatch decisions.
- **Open-RMF** (Robotics Middleware Framework) is a prominent open-source fleet management framework built specifically for ROS 2, providing standardized abstractions for multi-fleet, multi-vendor robot coordination in shared spaces.
- Fleet management systems commonly separate **fleet adapters** (per-robot or per-vendor integration layers) from the **core fleet management logic**, allowing heterogeneous robot fleets (potentially from different manufacturers/stacks) to be managed uniformly.

### Core Fleet Management Responsibilities

```mermaid
flowchart TD
    A[Fleet Management System] --> B[Robot Registry & Status Tracking]
    A --> C[Task/Job Dispatch]
    A --> D[Resource Reservation - docks, elevators, corridors]
    A --> E[Health & Battery Monitoring]
    A --> F[Operator Dashboard / Visualization]
    A --> G[Multi-Fleet Traffic Coordination]

    B --> B1[Robot ID, capabilities, current task, location]
    C --> C1[Job queue, priority, assignment logic]
    D --> D1[Shared infrastructure mutual exclusion]
    E --> E1[Battery level, fault states, maintenance flags]
```

### Robot Registry

A central data model tracking each fleet member's identity and current state, typically including:

| Field | Purpose |
| --- | --- |
| Robot ID / name | Unique fleet-wide identifier |
| Capabilities | What task types this robot can perform (e.g. payload capacity, sensor suite) |
| Current status | Idle, executing task, charging, faulted, offline |
| Location | Current pose/area, often derived from each robot's namespaced localization topics |
| Battery/health state | Charge level, fault flags, maintenance due indicators |

This registry is the data source that task dispatch, monitoring dashboards, and multi-robot traffic coordination all consume.

### Task Dispatch Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Queued: Task submitted
    Queued --> Assigned: Dispatcher selects robot
    Assigned --> InProgress: Robot accepts and begins
    InProgress --> Completed: Robot reports success
    InProgress --> Failed: Robot reports failure / timeout
    Failed --> Queued: Reassignment
    Assigned --> Queued: Robot rejects/unavailable
    Completed --> [*]
```

Task assignment logic ranges from simple round-robin/nearest-available-robot heuristics to sophisticated optimization (see market-based/auction and centralized optimization approaches under fleet coordination), layered beneath the fleet manager's job queue.

### Open-RMF Architecture

Open-RMF is a widely referenced open-source framework specifically targeting multi-fleet, multi-vendor robot deployments in shared human-robot spaces (e.g. buildings with delivery robots, cleaning robots, and elevators operated by different vendors coexisting).

```mermaid
flowchart TD
    A[RMF Core: Traffic Schedule, Task Dispatch] --> B[Fleet Adapter: Vendor A Robots]
    A --> C[Fleet Adapter: Vendor B Robots]
    A --> D[Building Systems Adapter: Elevators, Doors]
    B --> E[Vendor A Fleet's Native Control Stack]
    C --> F[Vendor B Fleet's Native Control Stack]
```

Key Open-RMF concepts:

| Concept | Purpose |
| --- | --- |
| **Fleet Adapter** | Vendor/robot-specific integration layer translating RMF's standardized commands/queries into a given robot fleet's native interface |
| **Traffic Schedule** | Centralized reservation system for shared space/time, preventing physical conflicts between robots from different fleets that have no direct awareness of each other |
| **Task Dispatch** | Standardized task request format (e.g. `Delivery`, `Loop`, `Clean`) that can be fulfilled by any capable registered fleet |
| **Building Systems Adapter** | Integrates non-robot infrastructure (elevators, automatic doors, lifts) as first-class participants in traffic scheduling |

[Inference] Open-RMF's traffic scheduling approach is particularly relevant when multiple independently-developed robot fleets (potentially from different vendors, with no shared coordination protocol) must safely share physical infrastructure — its value proposition is most pronounced in genuinely multi-vendor deployments rather than single-vendor homogeneous fleets, which may find simpler custom coordination sufficient.

### Fleet Adapter Pattern

A fleet adapter exposes a standardized interface (e.g. Open-RMF's `RobotCommandHandle` interface) while internally translating to/from a specific robot's native ROS 2 (or other) interfaces:

```python
class MyRobotCommandHandle(RobotCommandHandle):
    def follow_new_path(self, waypoints, next_arrival_estimator, path_finished_callback):
        # Translate RMF waypoints into this robot's native
        # NavigateToPose action goals, namespaced appropriately
        self.nav_client.send_goal(waypoints_to_native_goal(waypoints))
        self._path_finished_callback = path_finished_callback

    def stop(self):
        self.nav_client.cancel_goal()
```

This isolates the fleet-management core from robot-specific implementation details, allowing new robot types/vendors to be onboarded by implementing the adapter interface rather than modifying core dispatch logic.

### Health and Battery Monitoring

Fleet managers commonly implement policy logic around robot health state, independent of individual robot autonomy:

- **Low-battery interception**: redirecting a robot to a charging dock when battery falls below a threshold, potentially interrupting or completing its current task first depending on policy.
- **Fault escalation**: surfacing robot-reported fault states to operator dashboards, potentially removing the robot from the available pool automatically.
- **Maintenance scheduling**: tracking usage metrics (distance traveled, operating hours) to flag robots for scheduled maintenance, removing them from task eligibility until serviced.

```python
if robot_status.battery_percent < LOW_BATTERY_THRESHOLD:
    if robot_status.current_task is None:
        dispatch_to_charging_dock(robot_status.robot_id)
    else:
        flag_for_charging_after_current_task(robot_status.robot_id)
```

### Resource Reservation

Shared infrastructure (elevators, narrow corridors, charging docks, loading zones) requires explicit mutual-exclusion management at the fleet level, since individual robots' local planners have no inherent awareness of fleet-wide contention for these resources:

```mermaid
sequenceDiagram
    participant R1 as Robot 1
    participant FM as Fleet Manager
    participant R2 as Robot 2
    R1->>FM: Request elevator access
    FM->>R1: Granted
    R2->>FM: Request elevator access
    FM->>R2: Denied - queued
    R1->>FM: Release elevator
    FM->>R2: Granted
```

### Operator Interfaces and Dashboards

Fleet management systems typically expose a monitoring/control dashboard aggregating registry state, task queues, and alerts for human operators — commonly web-based, consuming fleet state via a bridge from ROS 2 topics/services to a web-friendly protocol (e.g. `rosbridge_suite`, or a dedicated REST/WebSocket API layer).

```mermaid
flowchart LR
    A[Fleet Management Core] -->|rosbridge / REST API| B[Web Dashboard]
    B -->|operator commands: pause, reassign, e-stop| A
```

### Common Issues

- **Stale registry state after robot disconnect**: fleet manager continuing to consider a disconnected robot "available" due to missing heartbeat/timeout detection; implement explicit staleness checks on last-received status.
- **Task reassignment thrashing after transient failures**: a robot reporting a transient failure (e.g. brief network hiccup) repeatedly loses and regains task assignment; add retry/grace-period logic before triggering reassignment.
- **Deadlock in resource reservation**: two robots each holding a resource the other needs (e.g. opposite ends of a one-way corridor); requires timeout-based reservation expiry or a centralized conflict-free scheduling algorithm (as Open-RMF's traffic schedule aims to provide).
- **Fleet adapter mismatched with native robot capabilities**: an adapter reporting standardized capabilities/status that don't accurately reflect the underlying robot's actual native constraints, causing dispatch of tasks the robot cannot actually fulfill.

**Related Topics**

- Coordination Patterns for Robot Fleets and their relationship to fleet-level task dispatch
- Open-RMF architecture, Fleet Adapters, and Traffic Schedule internals
- Namespacing Strategies for Robot Fleets as the underlying per-robot communication substrate
- Multi-vendor robot integration and standardized task request formats
- Building systems integration (elevators, automatic doors) in shared robot deployments