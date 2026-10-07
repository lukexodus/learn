## CoppeliaSim scripting and remote API workflows


### Overview

CoppeliaSim (developed by Coppelia Robotics) is a highly customizable simulator in which every aspect of a simulation — and the simulator itself — can be customized and tailored to behave exactly as desired, through an elaborate Application Programming Interface (API). Seven or more different programming or coding approaches are supported, each with particular advantages and disadvantages relative to the others, but all are mutually compatible and can be used simultaneously or hand-in-hand within the same project. This dual nature — flexible in-scene scripting plus multiple external remote-control interfaces — is what makes CoppeliaSim a common platform for both algorithm prototyping and hardware-in-the-loop robotics research.

### Embedded Scripting Model

The simplest and most tightly integrated coding approach is the **embedded script**: customizing a simulation (a scene or its models) via scripting written directly in Lua or Python, associated with objects in the scene. This method is easy and flexible, with guaranteed compatibility across default CoppeliaSim installations, provided customized/plugin-only API functions are not required.

**Script types and callback structure.** CoppeliaSim scripts are event-driven, implemented as `sysCall_*` callback functions that the simulator invokes at defined points in the simulation loop:

- `sysCall_init()` — one-time setup, typically resolving object handles.
- `sysCall_sensing()` — periodic logic tied to the sensing phase of the simulation loop.
- `sysCall_msg(msg, origin)` — inter-script messaging callback.
- `sysCall_actuation()` — periodic logic tied to actuation (not shown in the examples below but structurally analogous).

Historically, this category included what were called "child scripts"; as of CoppeliaSim V4.7.0, **child scripts have been renamed to simulation scripts** as part of a broader reorganization introducing new scene-object-based scripts.

### Inter-Script and Intra-Simulation Messaging

Within and around a running simulation, CoppeliaSim supports several data-exchange mechanisms:

- **Signals** — global-variable-like constructs that can be defined, redefined, read, and cleared; complex data can be serialized via `sim.packTable` / `sim.unpackTable` and transmitted through string signals such as `sim.setStringSignal` / `sim.getStringSignal`.
- **Broadcast messaging** — scripts can broadcast structured messages to other scripts in the scene using `sim.broadcastMsg`, received via each listening script's `sysCall_msg` callback, filtered by origin/message ID as needed.
- **ZMQ plugin messaging** — the ZeroMQ library, wrapped inside the ZMQ plugin, offers API functions for general-purpose ZeroMQ messaging within and around CoppeliaSim, usable from Lua or, in Python, alternatively via the standard `pyzmq` package directly.

```python
# Example: two embedded scripts communicating via a broadcast message
def sysCall_init():
    sim = require('sim')
    self.objectHandle = sim.getObject('.')

def sysCall_sensing():
    message = {'id': 'greetingMessage', 'data': {'msg': 'Hello!'}}
    sim.broadcastMsg(message)

def sysCall_msg(msg, origin):
    if origin != self.objectHandle and msg['id'] == 'greetingMessage':
        print("Received message from script {}:".format(origin))
        print(msg['data']['msg'])
```

### Remote API Architecture

For controlling a simulation — or the simulator itself — from an **external** application or remote hardware (a real robot, a remote computer, etc.), CoppeliaSim exposes dedicated remote APIs rather than relying only on in-scene scripting.

```mermaid
flowchart TD
    A[External Application: Python / C++ / Java / MATLAB] --> B{Remote API Choice}
    B -->|Recommended, current| C[ZeroMQ Remote API]
    B -->|Deprecated| D[B0-based Remote API - BlueZero]
    C --> E[ZMQ Interface Plugin + ZMQ Remote API Add-on]
    D --> F[BlueZero Middleware + simExtB0 Plugin]
    E --> G[CoppeliaSim sim.* API surface]
    F --> G
    G --> H[Full regular sim.* functions]
    G --> I[Plugin functions: simOMPL.*, simUI.*, simIK.*, etc.]
    G --> J[Stepping or Non-stepping simulation control]
    G --> K[Remote scene load / start / pause / stop]
```

### ZeroMQ Remote API (Current, Recommended)

The **ZeroMQ remote API** is the currently recommended external-connectivity mechanism. It allows control of a simulation (or the simulator itself) from an external application or remote hardware, and — unlike the older B0-based API — offers all API functions also available via a CoppeliaSim script: this includes all regular `sim.*`-type functions, as well as all API functions provided by plugins (e.g., `simOMPL.*`, `simUI.*`, `simIK.*`), when those plugins are enabled. The ZeroMQ remote API functions interact with CoppeliaSim via ZeroMQ and its interface plugin, together with the ZMQ remote API add-on, transparently to the user.

**Operating modes:**

- **Stepping mode** — external application execution is synchronized with each simulation step, giving deterministic control loop timing.
- **Non-stepping mode** — the normal, free-running operation mode.
- **Remote simulator control** — even actions such as remotely loading a scene, and starting, pausing, or stopping a simulation, are supported.

**Python client setup:**

```bash
python3 -m pip install coppeliasim-zmqremoteapi-client
# ZeroMQ and CBOR dependencies are installed automatically
```

**Minimal Python example — a stepping simulation run for 3 seconds:**

```python
from coppeliasim_zmqremoteapi_client import RemoteAPIClient

client = RemoteAPIClient()
sim = client.require('sim')

sim.setStepping(True)
sim.startSimulation()

while (t := sim.getSimulationTime()) < 3:
    print(f'Simulation time: {t:.2f} [s]')
    sim.step()

sim.stopSimulation()
```

**C++ client:** requires the `jsoncons` and `cppzmq` packages, which are automatically downloaded and used when compiling via CMake, along with system-installed `boost` and `ZMQ` libraries. Reference examples are provided under the `programming/zmqRemoteApi/clients/cpp/` path in the project repository.

### B0-based Remote API (Deprecated)

CoppeliaSim's earlier external-connectivity mechanism, the **B0-based remote API**, is now explicitly deprecated, with official guidance stating: BlueZero is deprecated, and the ZeroMQ remote API is highly recommended instead. For historical/reference context: the B0-based remote API is composed of approximately one hundred specific functions plus one generic function, callable from a C++ application, a Python script, a Java application, a MATLAB program, or a Lua script, interacting with CoppeliaSim via the BlueZero middleware and its interface plugin (`simExtB0.dll` / `libsimExtB0.dylib` / `libsimExtB0.so`), loaded by CoppeliaSim at startup. Because the B0-based API's fixed function set is smaller than the full scripting surface, a generic escape hatch (`simxCallScriptFunction`) was provided to invoke arbitrary CoppeliaSim script functions from the client side when a needed operation wasn't directly exposed. New projects should use the ZeroMQ remote API rather than building on B0/BlueZero.

### Choosing Between Embedded Scripting and Remote API

| Consideration | Embedded Scripting | ZeroMQ Remote API |
| --- | --- | --- |
| Execution location | Inside the CoppeliaSim process, attached to scene objects | External process (any machine/language with a ZMQ client) |
| Latency | Minimal — direct in-process calls | Network/IPC overhead via ZeroMQ |
| Language | Lua or Python (embedded) | Any language with a ZMQ client (Python, C++, and others) |
| Access to plugin functions | Full, direct | Full, when the corresponding plugin is enabled |
| Best fit | Scene logic, sensor/actuator glue code, self-contained behaviors | External controllers, real-hardware-in-the-loop, RL training loops, cross-language integration |
| Simulation timing control | Implicit, tied to callback cadence | Explicit stepping mode for deterministic synchronization |

### Common Pitfalls

- **Building new projects on the B0/BlueZero API** — since BlueZero is deprecated, new remote-control integrations should target the ZeroMQ remote API to avoid building on an unsupported path.
- **Assuming remote API access implies plugin function availability** — plugin-provided functions (`simOMPL.*`, `simIK.*`, etc.) are only exposed via the ZeroMQ remote API when the corresponding plugin is enabled in the running CoppeliaSim instance; missing plugins will cause those calls to fail.
- **Confusing stepping and non-stepping modes** — in non-stepping (normal) mode, external calls are not synchronized to individual simulation steps, which can introduce timing nondeterminism for control-loop-sensitive experiments; use `sim.setStepping(True)` plus explicit `sim.step()` calls when deterministic timing matters.
- **Relying on outdated "child script" terminology** — since CoppeliaSim V4.7.0, child scripts have been renamed to simulation scripts, and documentation or tutorials referencing the older terminology should be read with that renaming in mind.
- **Reinventing event/property handling instead of using the properties framework** — since V4.8.0, most internal variables and states — including signals, custom data, and engine parameters — are handled as properties, queryable/modifiable via dedicated API functions and inspectable through the Property Explorer add-on, which can replace more ad hoc state-tracking code in scripts.

**Related Topics**

- CoppeliaSim scene object model and the Property Explorer / event system (V4.8+)
- Lua vs. Python embedded scripting trade-offs within CoppeliaSim
- OMPL-based motion planning (`simOMPL.*`) and inverse kinematics (`simIK.*`) plugin APIs
- Time-optimal trajectory generation via `sim.generateTimeOptimalTrajectory` (TOPPRA integration)
- Cross-platform robotics middleware comparison: CoppeliaSim ZMQ API vs. ROS/ROS 2 integration
- Hardware-in-the-loop control architectures using external remote API clients