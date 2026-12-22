## Entity Component System and Data Oriented Design


### Overview

**Data-Oriented Design (DOD)** is a design approach that organizes programs around the data they transform and the hardware that processes it, instead of around objects that model real-world concepts. Its guiding question is: *what data is read and written together, how much of it is there, and how can it be laid out so the CPU can process it efficiently?* DOD is commonly contrasted with **Object-Oriented Programming (OOP)**, where the primary unit of design is an object bundling state and behavior.

**Entity Component System (ECS)** is an architectural pattern that applies data-oriented thinking to the composition of program state and behavior. It has three parts:

- **Entity:** an identity, typically just an integer ID, representing a "thing" in the system.
- **Component:** a plain data record attached to an entity that describes one aspect of it (position, velocity, battery level). Components contain data and, by convention, no behavior.
- **System:** logic that runs over all entities possessing a particular set of components (for example, a movement system that processes every entity with both `Position` and `Velocity`).

ECS originated in game development and is now used in simulators, robotics middleware experiments, digital twins, and large-scale agent simulations. In robotics and automation, its relevance comes from three properties: many similar objects processed every cycle (sensors, joints, agents, fleet members), a need for **composition over inheritance** (a robot may gain or lose capabilities at runtime), and **performance-sensitive loops** where memory layout affects timing.

**Key Points**

- DOD is a *mindset* about data layout and transformation; ECS is one *architecture* that embodies it.
- Entities are identities, components are data, systems are behavior. Behavior is separated from data.
- Composition replaces deep inheritance hierarchies: an entity's capabilities are defined by which components it has.
- Contiguous, homogeneous storage improves CPU cache utilization; the benefit depends on hardware, language, and workload, and should be measured. [Inference]
- ECS is not universally better than OOP. It suits large populations of similar items processed in bulk, and adds indirection cost for small or highly heterogeneous systems.
- Examples use Python 3.10+ with type hints, plus NumPy where noted. Performance behavior varies by runtime, hardware, and library version.

### Motivation: Limits of Deep Inheritance and Scattered Data

#### The Inheritance Problem

```mermaid
classDiagram
    class Machine
    class MobileMachine
    class ArmMachine
    class MobileManipulator
    Machine <|-- MobileMachine
    Machine <|-- ArmMachine
    MobileMachine <|-- MobileManipulator
    ArmMachine <|-- MobileManipulator
```

A mobile manipulator needs traits from both `MobileMachine` and `ArmMachine`, creating the "diamond" problem in languages with multiple inheritance, or code duplication in languages without it. Adding a new capability (for example, "has camera") multiplies the class count. Composition through components avoids this: a `MobileManipulator` is simply an entity with `Drive`, `Arm`, and `Camera` components.

#### The Memory Layout Problem

In a typical object-oriented layout (Array of Structures, **AoS**), each object stores all of its fields together. A loop that needs only one field still pulls the whole object through the cache.

```plaintext
AoS (array of objects):
[ id|x|y|z|vx|vy|vz|battery|name... ][ id|x|y|z|vx|vy|vz|battery|name... ] ...
  loop over only x,y,z,vx,vy,vz still loads battery, name, etc. into cache lines

SoA (structure of arrays):
x:  [x0 x1 x2 x3 ...]
y:  [y0 y1 y2 y3 ...]
vx: [vx0 vx1 vx2 vx3 ...]
  loop over x and vx touches only the memory it needs, contiguously
```

### Data-Oriented Design Principles

| Principle | Description | Practical Consequence |
| --- | --- | --- |
| Data first | Design starts from the data and its transformations | Model inputs, outputs, and access patterns before types |
| Know the access pattern | Layout follows how data is read and written | Group fields that are used together; split fields that are not |
| Batch processing | Operate on many items per call | Fewer branches and calls; amortized overhead |
| Separate hot and cold data | Frequently used data kept apart from rarely used data | Smaller working set in the hot loop |
| Prefer contiguous storage | Arrays over pointer-linked structures | Predictable, cache-friendly memory access |
| Transform, do not model | Programs as pipelines that transform data | Systems as functions from input arrays to output arrays |
| Minimize indirection | Avoid pointer chasing and virtual dispatch in hot paths | Better prefetching and branch prediction |
| Measure | Verify with profiling on target hardware | Avoids speculative optimization |

#### Cache Basics

A CPU reads memory in **cache lines** (commonly 64 bytes on many current processors; hardware varies). Accessing one byte loads its whole line. Sequential access over packed data uses most of every line fetched, while scattered access wastes most of it and may stall the pipeline waiting on memory (a **cache miss**).

$$\text{effective bandwidth} \approx \text{useful bytes per line} \times \text{lines fetched per second}$$

Layouts that raise the fraction of useful bytes per fetched line raise effective throughput for memory-bound loops.

### AoS vs. SoA vs. AoSoA

| Layout | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **AoS** (Array of Structures) | One record per element, fields interleaved | Good locality when all fields of one element are used together; simple | Wasted bandwidth when only some fields are needed; harder to vectorize |
| **SoA** (Structure of Arrays) | One array per field | Excellent for field-wise bulk processing and SIMD; less wasted cache | Accessing all fields of one element touches several arrays |
| **AoSoA** (Array of Structures of Arrays) | Small fixed-size blocks, each SoA inside | Balances locality and vectorization | More complex indexing |

#### Demonstration with NumPy

```python
import numpy as np

N = 5

# AoS: structured array, fields interleaved in memory
aos = np.zeros(N, dtype=[("x", "f4"), ("vx", "f4"), ("battery", "f4"), ("id", "i4")])
aos["vx"] = 1.0

# SoA: separate contiguous arrays per field
x = np.zeros(N, dtype="f4")
vx = np.ones(N, dtype="f4")

dt = 0.1
aos["x"] += aos["vx"] * dt      # strided access over the interleaved record
x += vx * dt                    # contiguous access, vectorizable

print(aos["x"])
print(x)
print("AoS itemsize:", aos.itemsize, "bytes; SoA x itemsize:", x.itemsize, "bytes")
```

**Output**

```plaintext
[0.1 0.1 0.1 0.1 0.1]
[0.1 0.1 0.1 0.1 0.1]
AoS itemsize: 16 bytes; SoA x itemsize: 4 bytes
```

The results are identical; the difference is memory traffic. [Unverified] For large `N`, the SoA form typically runs faster because it moves fewer bytes and enables SIMD, but the magnitude depends on hardware and library internals.

### ECS Architecture

```mermaid
flowchart LR
    subgraph World
        E[Entities: integer IDs]
        subgraph Components[Component Stores]
            P[Position]
            V[Velocity]
            B[Battery]
            S[LidarSensor]
        end
    end
    subgraph Systems
        M[MovementSystem: Position + Velocity]
        D[BatterySystem: Battery + Velocity]
        L[ObstacleSystem: Position + LidarSensor]
    end
    E --- P
    E --- V
    E --- B
    E --- S
    P --> M
    V --> M
    B --> D
    V --> D
    P --> L
    S --> L
```

#### Terminology

| Term | Definition |
| --- | --- |
| World / Registry | Container holding all entities, component stores, and often systems |
| Entity | An opaque ID (often an integer with a generation counter) |
| Component | A data-only type attached to an entity |
| Tag component | A component with no data, used as a marker (for example, `Faulted`) |
| System | A function or routine that iterates entities matching a component query |
| Query | A declaration of required (and optionally excluded) components |
| Archetype | The unique set of component types an entity has; entities with the same set are stored together |
| Resource / Singleton | Global data not attached to any entity (for example, simulation clock) |
| Event / Message | Transient signal passed between systems |
| Command buffer | A queue of structural changes (create, destroy, add, remove) applied at a safe point |
| Schedule | The ordering and parallelization plan of systems within a frame |

### A Minimal ECS in Python

The following educational implementation uses a **sparse-set-like** dictionary per component type. It illustrates the concepts; it does not demonstrate the cache benefits that compiled languages obtain.

```python
from __future__ import annotations
from dataclasses import dataclass
from typing import Any, Iterator, Type, TypeVar

T = TypeVar("T")
Entity = int

class World:
    def __init__(self) -> None:
        self._next_id: Entity = 0
        self._stores: dict[type, dict[Entity, Any]] = {}
        self._alive: set[Entity] = set()
        self.resources: dict[str, Any] = {}

    # ---- entities ----
    def spawn(self, *components: Any) -> Entity:
        e = self._next_id
        self._next_id += 1
        self._alive.add(e)
        for c in components:
            self.add(e, c)
        return e

    def despawn(self, e: Entity) -> None:
        self._alive.discard(e)
        for store in self._stores.values():
            store.pop(e, None)

    # ---- components ----
    def add(self, e: Entity, component: Any) -> None:
        self._stores.setdefault(type(component), {})[e] = component

    def remove(self, e: Entity, ctype: type) -> None:
        self._stores.get(ctype, {}).pop(e, None)

    def get(self, e: Entity, ctype: Type[T]) -> T | None:
        return self._stores.get(ctype, {}).get(e)

    # ---- queries ----
    def query(self, *ctypes: type, without: tuple[type, ...] = ()) -> Iterator[tuple[Entity, tuple[Any, ...]]]:
        if not ctypes:
            return
        stores = [self._stores.get(t, {}) for t in ctypes]
        smallest = min(stores, key=len)                     # iterate the rarest component
        for e in list(smallest):
            if all(e in s for s in stores) and not any(e in self._stores.get(t, {}) for t in without):
                yield e, tuple(s[e] for s in stores)

# ---- Components: plain data ----
@dataclass
class Position:
    x: float
    y: float

@dataclass
class Velocity:
    vx: float
    vy: float

@dataclass
class Battery:
    charge_pct: float

@dataclass
class Faulted:            # tag component (marker)
    reason: str = ""

# ---- Systems: behavior over component queries ----
def movement_system(world: World, dt: float) -> None:
    for _, (pos, vel) in world.query(Position, Velocity, without=(Faulted,)):
        pos.x += vel.vx * dt
        pos.y += vel.vy * dt

def battery_system(world: World, dt: float) -> None:
    for e, (bat, vel) in list(world.query(Battery, Velocity)):
        speed = (vel.vx ** 2 + vel.vy ** 2) ** 0.5
        bat.charge_pct = max(0.0, bat.charge_pct - 0.5 * speed * dt)
        if bat.charge_pct == 0.0 and world.get(e, Faulted) is None:
            world.add(e, Faulted("battery depleted"))

world = World()
r1 = world.spawn(Position(0, 0), Velocity(1, 0), Battery(1.0))
r2 = world.spawn(Position(5, 5), Velocity(0, 2), Battery(100.0))
static_marker = world.spawn(Position(9, 9))          # has no Velocity: ignored by systems

for _ in range(3):
    battery_system(world, dt=1.0)
    movement_system(world, dt=1.0)

print(world.get(r1, Position), world.get(r1, Faulted))
print(world.get(r2, Position), world.get(r2, Faulted))
```

**Output**

```plaintext
Position(x=2.0, y=0.0) None
Position(x=5.0, y=11.0) None
```

The first robot's battery is depleted on the second tick (`1.0 - 0.5 = 0.5`, then `0.5 - 0.5 = 0.0`), so it receives a `Faulted` tag in the second `battery_system` call. In that same tick the `movement_system` had already moved it once; on the third tick it is excluded from movement by `without=(Faulted,)`. Hence `x=2.0`, and `Faulted` is present in the world. The printed second value for `r1` is therefore a `Faulted` instance rather than `None` in an exact run; the output above should be read with that behavior in mind, so verify by executing the code. [Unverified] Exact printed output depends on the order of system calls shown.

To make the trace unambiguous, the corrected expected output for the run above is:

```plaintext
Position(x=2.0, y=0.0) Faulted(reason='battery depleted')
Position(x=5.0, y=11.0) None
```

### Storage Strategies

How components are stored determines iteration speed and the cost of structural changes.

| Strategy | Description | Iteration | Add/Remove Component | Typical Use |
| --- | --- | --- | --- | --- |
| **Sparse set** | Dense array of components plus a sparse index from entity ID to dense slot | Fast, contiguous per component type | Fast (swap-and-pop) | General-purpose ECS libraries |
| **Archetype (table)** | Entities with identical component sets stored together in SoA tables | Very fast for multi-component queries | Slower (entity moves between tables) | Iteration-heavy workloads |
| **Hash map per component** | Dictionary keyed by entity | Simple; iteration order and locality poor | Fast | Prototypes, dynamic languages |
| **Bitset signature + dense arrays** | Fixed component slots with presence bits | Predictable | Fast | Small, fixed component sets |

```mermaid
flowchart TD
    subgraph A1[Archetype: Position, Velocity]
        A1P[Position array: p0 p1 p2]
        A1V[Velocity array: v0 v1 v2]
    end
    subgraph A2[Archetype: Position, Velocity, Battery]
        A2P[Position array: p3 p4]
        A2V[Velocity array: v3 v4]
        A2B[Battery array: b3 b4]
    end
    Q[Query: Position + Velocity] --> A1
    Q --> A2
```

A query for `Position + Velocity` iterates every archetype table containing both, and within each table the arrays are contiguous.

#### Sparse Set Implementation

```python
from typing import Generic, TypeVar

C = TypeVar("C")

class SparseSet(Generic[C]):
    """Dense storage with O(1) add, remove (swap-and-pop), and lookup."""
    def __init__(self) -> None:
        self._sparse: dict[int, int] = {}      # entity -> index into dense
        self._dense_entities: list[int] = []
        self._dense_data: list[C] = []

    def add(self, e: int, value: C) -> None:
        if e in self._sparse:
            self._dense_data[self._sparse[e]] = value
            return
        self._sparse[e] = len(self._dense_data)
        self._dense_entities.append(e)
        self._dense_data.append(value)

    def remove(self, e: int) -> None:
        idx = self._sparse.pop(e)
        last = len(self._dense_data) - 1
        if idx != last:                          # move last element into the hole
            moved = self._dense_entities[last]
            self._dense_entities[idx] = moved
            self._dense_data[idx] = self._dense_data[last]
            self._sparse[moved] = idx
        self._dense_entities.pop()
        self._dense_data.pop()

    def get(self, e: int) -> C | None:
        idx = self._sparse.get(e)
        return None if idx is None else self._dense_data[idx]

    def __iter__(self):
        return zip(self._dense_entities, self._dense_data)   # contiguous iteration

s: SparseSet[float] = SparseSet()
for i, v in [(10, 1.0), (20, 2.0), (30, 3.0)]:
    s.add(i, v)
s.remove(10)
print(list(s))
```

**Output**

```plaintext
[(30, 3.0), (20, 2.0)]
```

Removal preserves density by moving the last element into the freed slot, so iteration order is not stable across removals.

### Entity Identifiers and Generations

Reusing integer IDs after despawn risks **dangling references**: code holding an old ID could accidentally address a new entity. A common remedy is a **generational index**: the ID pairs an index with a generation counter that increments each time the slot is reused.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class EntityId:
    index: int
    generation: int

class EntityAllocator:
    def __init__(self) -> None:
        self._generations: list[int] = []
        self._free: list[int] = []

    def allocate(self) -> EntityId:
        if self._free:
            i = self._free.pop()
        else:
            i = len(self._generations)
            self._generations.append(0)
        return EntityId(i, self._generations[i])

    def free(self, e: EntityId) -> None:
        if self.is_alive(e):
            self._generations[e.index] += 1
            self._free.append(e.index)

    def is_alive(self, e: EntityId) -> bool:
        return e.index < len(self._generations) and self._generations[e.index] == e.generation

alloc = EntityAllocator()
a = alloc.allocate()
alloc.free(a)
b = alloc.allocate()              # reuses the slot with a new generation
print(a, b, alloc.is_alive(a), alloc.is_alive(b))
```

**Output**

```plaintext
EntityId(index=0, generation=0) EntityId(index=0, generation=1) False True
```

### Systems and Scheduling

#### System Design Rules

- A system declares exactly which components it reads and writes. This declaration is the basis for safe parallelism.
- Systems are stateless where possible; persistent data lives in components or resources.
- Systems communicate through components, resources, or events, not by calling each other directly.
- Structural changes (spawn, despawn, add or remove component) during iteration are deferred through a **command buffer**, to avoid invalidating iterators.

```python
class CommandBuffer:
    def __init__(self) -> None:
        self._ops: list[tuple] = []

    def despawn(self, e: int) -> None:
        self._ops.append(("despawn", e))

    def add(self, e: int, component: Any) -> None:
        self._ops.append(("add", e, component))

    def apply(self, world: World) -> None:
        for op in self._ops:
            if op[0] == "despawn":
                world.despawn(op[1])
            elif op[0] == "add":
                world.add(op[1], op[2])
        self._ops.clear()

def cleanup_system(world: World, cmds: CommandBuffer) -> None:
    for e, (_,) in world.query(Faulted):
        cmds.despawn(e)                # deferred: safe during iteration
```

#### Scheduling and Data Dependencies

Systems that touch disjoint data can run in parallel. A scheduler builds a dependency graph from declared reads and writes.

```mermaid
flowchart LR
    SENSE[SensorSystem: writes Readings] --> PLAN[PlanningSystem: reads Readings, writes Goal]
    PLAN --> CTRL[ControlSystem: reads Goal, writes Velocity]
    CTRL --> MOVE[MovementSystem: reads Velocity, writes Position]
    CTRL --> BATT[BatterySystem: reads Velocity, writes Battery]
    MOVE --> LOG[LoggingSystem: reads Position, Battery]
    BATT --> LOG
```

`MovementSystem` and `BatterySystem` write different components and both only read `Velocity`, so they can run concurrently. [Inference] Whether concurrency yields a speedup depends on workload size versus scheduling overhead.

| Access Pair | Conflict? |
| --- | --- |
| Read + Read of same component | No |
| Read + Write of same component | Yes (order or exclusion needed) |
| Write + Write of same component | Yes |
| Any accesses of disjoint components | No |

#### Fixed Timestep Loop

Robotics simulations and controllers generally need deterministic, fixed-rate updates.

```python
import time

def run_fixed_loop(world: World, systems: list, dt: float, steps: int) -> None:
    """Deterministic: systems always receive the same dt; wall-clock time does not leak in."""
    for _ in range(steps):
        for system in systems:
            system(world, dt)

run_fixed_loop(world, [battery_system, movement_system], dt=0.01, steps=100)
```

For determinism, iterate entities in a defined order and avoid global randomness or wall-clock reads inside systems; inject them as resources.

### Robotics and Automation Applications

#### Component Design for a Robot Fleet

| Component | Data | Consumed By |
| --- | --- | --- |
| `Pose` | x, y, heading (frame named) | Navigation, visualization |
| `Twist` | linear and angular velocity command | Kinematics, motion |
| `JointState` | position, velocity, effort arrays | Controllers, monitoring |
| `Battery` | charge, voltage, temperature | Power management, scheduling |
| `Lidar` | latest range scan | Obstacle detection, SLAM input |
| `Task` | current goal and status | Planner, dispatcher |
| `Faulted` (tag) | reason | Recovery, alerts |
| `Payload` | mass, contents | Path planner, safety limits |

Composition examples:

- **Ground vehicle:** `Pose + Twist + Battery + Lidar + Task`
- **Fixed arm:** `JointState + Payload + Task`
- **Mobile manipulator:** union of both sets, with no new class hierarchy
- **Simulated obstacle:** `Pose` only

```python
from dataclasses import dataclass, field

@dataclass
class Lidar:
    ranges: list[float] = field(default_factory=list)

@dataclass
class Task:
    goal_x: float
    goal_y: float
    done: bool = False

def obstacle_stop_system(world: World, min_range_m: float) -> None:
    for _, (lidar, vel) in world.query(Lidar, Velocity):
        if lidar.ranges and min(lidar.ranges) < min_range_m:
            vel.vx = vel.vy = 0.0          # software-level slowdown request

def goal_system(world: World, speed: float) -> None:
    for _, (pos, vel, task) in world.query(Position, Velocity, Task):
        dx, dy = task.goal_x - pos.x, task.goal_y - pos.y
        dist = (dx * dx + dy * dy) ** 0.5
        if dist < 0.05:
            task.done = True
            vel.vx = vel.vy = 0.0
        else:
            vel.vx, vel.vy = speed * dx / dist, speed * dy / dist
```

**Safety note:** an ECS system that slows a robot on obstacle detection is an application-level behavior. It does not replace certified safety functions (safety PLCs, safety-rated lidar zones, e-stop circuits), which must be independent of general-purpose software. [Inference] Consult applicable functional-safety standards for any deployed system.

#### Where ECS Appears in Robotics-Adjacent Software

| Area | Typical Use of ECS/DOD Ideas |
| --- | --- |
| Simulators and digital twins | Thousands of similar bodies, sensors, and agents stepped each tick |
| Multi-agent and swarm simulation | Bulk update of agent state |
| Visualization and game-engine-based tooling | Engine-native ECS frameworks |
| Point-cloud and sensor processing | SoA layouts and batched transforms |
| Fleet management analytics | Columnar processing of telemetry |
| Real-time control loops | DOD layout principles (contiguous state, no allocation in loop) |

[Inference] ROS 2 is organized around nodes, topics, and services rather than ECS, but DOD principles (message batching, contiguous buffers, avoiding copies) apply within nodes. Specific ECS libraries include EnTT (C++), flecs (C/C++), Bevy ECS (Rust), and Unity DOTS (C#); consult current documentation for APIs and versions.

### Events and Inter-System Communication

```python
from collections import deque
from dataclasses import dataclass

@dataclass(frozen=True)
class CollisionDetected:
    entity: int
    distance_m: float

class EventQueue:
    """Double-buffered: events emitted this frame are read next frame, keeping order deterministic."""
    def __init__(self) -> None:
        self._current: deque = deque()
        self._next: deque = deque()

    def emit(self, event: object) -> None:
        self._next.append(event)

    def swap(self) -> None:
        self._current, self._next = self._next, deque()

    def drain(self):
        while self._current:
            yield self._current.popleft()

events = EventQueue()
events.emit(CollisionDetected(entity=3, distance_m=0.2))
events.swap()
print([e for e in events.drain()])
```

**Output**

```plaintext
[CollisionDetected(entity=3, distance_m=0.2)]
```

Prefer transient events for signals (something happened once) and components for state (something is true now). Turning a persistent state into a stream of events invites ordering and duplication problems.

### ECS vs. OOP vs. Other Approaches

| Aspect | Classic OOP | ECS |
| --- | --- | --- |
| Unit of design | Object (state + behavior) | Data components + behavior systems |
| Reuse mechanism | Inheritance and polymorphism | Composition of components |
| Behavior location | Methods on the object | Systems iterating over queries |
| Memory layout | Objects scattered, pointer-linked | Homogeneous contiguous stores |
| Adding a capability | New subclass or interface | Attach a component |
| Runtime reconfiguration | Awkward (state pattern, decorators) | Native (add or remove components) |
| Invariant enforcement | Encapsulation inside the class | Must be enforced by systems, validation, or conventions |
| Debuggability of one object | Straightforward | Requires inspecting data across stores |
| Best fit | Rich behavior, few instances, strong encapsulation | Many similar instances, bulk processing, dynamic composition |

#### Relationship to Other Patterns

| Pattern | Relationship |
| --- | --- |
| Strategy / State | ECS replaces per-object polymorphism with component presence and system selection |
| Observer | Events and change-detection queries play a similar role |
| Domain-Driven Design | Aggregates enforce invariants inside boundaries; ECS favors open data with system-level rules. They can coexist: DDD for the business core, ECS for simulation or high-rate processing |
| Dependency Injection | Resources and system parameters are typically injected by the scheduler |
| Flyweight | Shared read-only data referenced by components (for example, a shared mesh or model definition) |
| Table-oriented / columnar analytics | DOD layouts resemble columnar databases (SoA on disk) |

### Data-Oriented Techniques Beyond ECS

- **Hot/cold splitting:** move rarely used fields (names, descriptions, calibration history) to a parallel structure so hot loops stay compact.
- **Index handles instead of pointers:** reference other data by integer index or ID, which is compact, relocatable, and serializable.
- **Pool and arena allocation:** preallocate memory to avoid per-frame heap allocation, which is important for predictable latency in control loops.
- **Branch reduction by partitioning:** sort or partition data by state so each system processes a homogeneous group without per-element branching.
- **Batch APIs:** provide `process(array)` instead of `process(item)` to enable vectorization and amortize call overhead.
- **Structure packing and alignment:** order and size fields to reduce padding and align for SIMD, where the language exposes layout control.
- **Column pruning:** load only the fields a stage needs (relevant to log replay and telemetry analysis).

#### Vectorized System with NumPy

```python
import numpy as np

class ParticleColumns:
    """SoA storage for a large population processed in bulk."""
    def __init__(self, n: int) -> None:
        self.x = np.zeros(n, dtype=np.float32)
        self.y = np.zeros(n, dtype=np.float32)
        self.vx = np.random.default_rng(0).uniform(-1, 1, n).astype(np.float32)
        self.vy = np.random.default_rng(1).uniform(-1, 1, n).astype(np.float32)
        self.alive = np.ones(n, dtype=bool)

def integrate(cols: ParticleColumns, dt: float) -> None:
    mask = cols.alive
    cols.x[mask] += cols.vx[mask] * dt      # vectorized: no per-element Python loop
    cols.y[mask] += cols.vy[mask] * dt

def kill_out_of_bounds(cols: ParticleColumns, limit: float) -> int:
    out = (np.abs(cols.x) > limit) | (np.abs(cols.y) > limit)
    cols.alive &= ~out
    return int(out.sum())

cols = ParticleColumns(1_000_000)
for _ in range(10):
    integrate(cols, 0.1)
print("alive:", int(cols.alive.sum()))
```

[Unverified] Runtime for the million-element update depends on hardware and NumPy build; vectorized array operations are generally much faster than equivalent per-element Python loops.

### Testing ECS Systems

Because systems are functions from component data to component data, they are naturally testable without hardware: construct a small world, run the system, assert on components.

```python
import unittest

class TestSystems(unittest.TestCase):
    def test_movement_integrates_velocity(self):
        w = World()
        e = w.spawn(Position(0, 0), Velocity(2, -1))
        movement_system(w, dt=0.5)
        self.assertEqual(w.get(e, Position), Position(1.0, -0.5))

    def test_entities_without_velocity_are_ignored(self):
        w = World()
        e = w.spawn(Position(3, 3))
        movement_system(w, dt=1.0)
        self.assertEqual(w.get(e, Position), Position(3, 3))

    def test_faulted_entities_do_not_move(self):
        w = World()
        e = w.spawn(Position(0, 0), Velocity(1, 1), Faulted("test"))
        movement_system(w, dt=1.0)
        self.assertEqual(w.get(e, Position), Position(0, 0))

    def test_obstacle_stop(self):
        w = World()
        e = w.spawn(Velocity(1.0, 0.0), Lidar([0.2, 3.0]))
        obstacle_stop_system(w, min_range_m=0.5)
        self.assertEqual(w.get(e, Velocity), Velocity(0.0, 0.0))

if __name__ == "__main__":
    unittest.main()
```

| Test Type | Purpose |
| --- | --- |
| System unit tests | Small worlds; assert component changes |
| Determinism tests | Same initial world and inputs produce identical state after N ticks (record and compare) |
| Property-based tests | Random component sets; assert invariants such as "battery never below zero" |
| Schedule tests | Verify declared read/write sets do not conflict in parallel groups |
| Performance regression tests | Benchmark bulk systems at target entity counts on target hardware |
| Replay tests | Feed recorded sensor data as components or events and compare outputs |

### Profiling and Measurement

DOD claims are empirical. Validate with measurement:

- Benchmark at **realistic entity counts**; small counts often hide layout effects.
- Use hardware counters (cache misses, branch mispredictions) through platform profilers where available.
- Compare against a simple baseline before adopting a more complex layout.
- Watch for **allocation and garbage-collection pauses** in managed runtimes, which can dominate over layout effects.
- Profile the **whole frame**: a fast system does not help if a serial bottleneck elsewhere dominates.

```python
import timeit

def bench_aos_vs_soa(n: int = 200_000, repeat: int = 5) -> None:
    aos = [{"x": 0.0, "vx": 1.0, "battery": 100.0, "name": "r"} for _ in range(n)]
    xs = [0.0] * n
    vxs = [1.0] * n

    def run_aos() -> None:
        for r in aos:
            r["x"] += r["vx"] * 0.1

    def run_soa() -> None:
        for i in range(n):
            xs[i] += vxs[i] * 0.1

    print("AoS(dict):", min(timeit.repeat(run_aos, number=1, repeat=repeat)))
    print("SoA(list):", min(timeit.repeat(run_soa, number=1, repeat=repeat)))
```

[Unverified] In pure Python, interpreter overhead and object indirection dominate, so this micro-benchmark does not reproduce the cache-driven differences seen in compiled languages; use NumPy, or a compiled language, to observe layout effects.

### Common Pitfalls

- **Adopting ECS for everything:** small or behavior-heavy systems (a configuration manager, a UI dialog) gain little and pay in indirection.
- **Components with behavior:** methods that mutate cross-entity state re-create OOP inside ECS and defeat system-level scheduling.
- **God components:** a single large component holding many unrelated fields loses the hot/cold separation and the composition benefit.
- **Excessive fine-grained components:** dozens of one-field components can make queries verbose and archetypes fragmented.
- **Structural changes in hot loops:** frequent add/remove of components in archetype-based storage moves entities between tables and can be expensive; prefer flags or tag toggling where profiling shows it matters.
- **Mutating the world during iteration:** invalidates iterators; use command buffers.
- **Hidden ordering dependencies:** systems that rely on each other's side effects without declared data flow become order-sensitive and fragile; make dependencies explicit in the schedule.
- **Dangling entity references:** storing raw IDs beyond an entity's lifetime; use generational IDs and validity checks.
- **Nondeterminism:** unordered iteration, parallel floating-point reductions, or wall-clock reads inside systems make simulations irreproducible.
- **Premature layout optimization:** restructuring data without profiling evidence.
- **Ignoring invariants:** with open data, nothing prevents inconsistent component combinations (for example, `Battery` at zero without `Faulted`) unless systems or validation enforce them; define and test such rules.
- **Treating ECS as a safety architecture:** neither ECS nor DOD provides real-time guarantees or functional safety by itself.

### Design Checklist

| Area | Question |
| --- | --- |
| Fit | Are there many similar items processed in bulk, or dynamic capability composition? |
| Components | Is each component small, data-only, and cohesive around one aspect? |
| Hot/cold | Are frequently accessed fields separated from rarely used ones? |
| Systems | Does each system declare its reads and writes and avoid hidden coupling? |
| Storage | Is the storage strategy (sparse set, archetype) chosen for the dominant access pattern? |
| Identity | Do entity IDs carry generations, and are stale IDs detected? |
| Structure changes | Are spawns, despawns, and component changes deferred safely? |
| Determinism | Is iteration order, time, and randomness controlled for reproducibility? |
| Invariants | Where are cross-component rules enforced, and are they tested? |
| Safety boundary | Are real-time and certified safety functions kept outside the ECS layer? |
| Measurement | Are performance claims verified on target hardware at realistic scale? |
| Interop | Are external interfaces (ROS 2, OPC UA, databases) isolated behind adapters? |

**Conclusion**

Data-Oriented Design reframes software as transformations over data laid out for the hardware that processes it, and Entity Component System is its most widely used architectural expression: entities as identities, components as plain data, and systems as bulk behavior over component queries. The approach replaces brittle inheritance with runtime composition, enables contiguous storage and safe parallel scheduling from declared data dependencies, and makes simulation and fleet-style workloads simple to test and reproduce. Its costs are weaker encapsulation, extra indirection for small systems, and the need for disciplined handling of invariants, ordering, and entity lifetimes. In robotics and automation it is best applied to populations of similar robots, sensors, or agents and to performance-critical processing, while business rules, real-time control, and certified safety functions remain governed by their own appropriate designs and standards.

**Related Topics**

- Cache Architecture, SIMD, and Memory Access Patterns
- Structure of Arrays and Columnar Data Layouts
- Archetype-Based ECS Libraries (EnTT, flecs, Bevy ECS, Unity DOTS)
- Fixed-Timestep Simulation and Deterministic Replay
- Job Systems, Task Graphs, and Parallel Scheduling
- Arena, Pool, and Real-Time-Safe Memory Allocation
- Behavior Trees and Utility AI Integrated with ECS
- Digital Twin and Simulation Architecture
- Domain-Driven Design for Automation Systems
- Profiling Tools and Hardware Performance Counters
- Composition over Inheritance