## Vendor Agnostic Programming Layers and Extension Plugins


### Scope and Definitions

A **vendor-agnostic programming layer** is a software boundary that lets application logic (tasks, skills, recipes, orchestration) command and observe industrial robots without depending on one manufacturer's language, units, orientation convention, or communication protocol. An **extension plugin** is a separately packaged, versioned module that adds a capability (a driver, a code generator, a skill, a calibration method, a simulator bridge) to a host system through a defined contract, without modifying the host.

| Term | Meaning |
| --- | --- |
| Canonical robot model | Vendor-neutral data types (pose, joint vector, limits, state, errors) and operations (move, read, I/O) |
| Driver / adapter | Plugin that translates canonical operations into one vendor's interface |
| Post-processor | Plugin that translates a neutral program representation into vendor program text (RAPID, KRL, URScript, ...) |
| Neutral IR | Intermediate representation of a robot program, independent of any vendor language |
| Skill | Reusable, parameterized task capability (pick, place, screw) built only on the canonical model |
| Capability | Declared feature of a driver or robot (blending, streaming, force control) used for negotiation |
| TCP (Tool Center Point) | Reference point on the tool whose pose the controller moves |
| Protective stop | Controller-level stop triggered by a safety function, such as a limit violation or contact detection |
| Entry point | Packaging metadata that lets a host discover plugins installed in its environment |

**Key Points**

- The layer's purpose is to move vendor-specific knowledge into small, replaceable, testable adapters while keeping task logic portable.
- Perfect abstraction is neither achievable nor desirable. Robots differ in real, physically meaningful ways, so the design must expose capabilities and offer controlled escape hatches.
- Certified safety functions remain on the controller or in a safety PLC. Neither the abstraction layer nor any plugin may be the sole implementation of a safety function.

### The Vendor Fragmentation Problem

Each manufacturer ships its own programming language, units, orientation representation, motion semantics, and external-control interfaces. Cell software written against one vendor typically cannot move to another without a rewrite.

| Vendor | Native language | Typical external-control interfaces |
| --- | --- | --- |
| ABB | RAPID | Robot Web Services (REST/WebSocket), Externally Guided Motion (EGM), PC SDK |
| KUKA | KRL (KR C4/KR C5); Java on Sunrise for LBR iiwa | Robot Sensor Interface (RSI), Ethernet KRL Interface (EKI), Fast Research Interface (FRI) |
| FANUC | TP, KAREL | Stream Motion, PC interface options, fieldbus I/O |
| Yaskawa | INFORM | MotoPlus SDK, Ethernet server, community ROS drivers |
| Universal Robots | URScript | RTDE, Dashboard Server, primary/secondary interface, URCaps |
| Stäubli | VAL3 | Socket servers written in VAL3, fieldbus I/O |
| Denso | PacScript | b-CAP, ORiN |
| Franka | none (host-side control) | libfranka / Franka Control Interface (FCI) |

[Unverified] Interface availability, licensing, and naming depend on controller generation and installed software options. Confirm against the documentation for the exact controller and firmware.

#### Integration Economics

With $N$ applications and $M$ robot models, direct point-to-point integration needs $N \times M$ adapters. A hub with one canonical interface needs only $N + M$ components:

$$C_{p2p} = N\,M\,c, \qquad C_{hub} = (N+M)\,c$$

where $c$ is the average cost of one integration. The hub only pays off if the canonical interface is stable and its adapters are verified against a shared conformance suite.

### Standards and Ecosystem Landscape

| Standard / project | Role in vendor-agnostic design |
| --- | --- |
| IEC 61131-3 | PLC programming languages. Object-oriented extensions in the third edition allow interface-based driver abstraction [Unverified: support varies by PLC runtime] |
| PLCopen Motion Control (Part 4, coordinated motion) | Standard function-block vocabulary for PLC-driven coordinated and kinematic motion |
| OPC UA Robotics companion specification (OPC 40010-1) | Information model for robot controllers, motion devices, and safety states, for vertical integration |
| ROS 2, `ros2_control`, MoveIt 2 | Open middleware, hardware-interface plugins, and motion planning with a large driver ecosystem |
| ISO 9787 / ISO 9946 | Coordinate system and motion nomenclature, and presentation of robot characteristics |
| IEC 61499 | Event-driven function-block architecture for distributed automation |
| AutomationML (IEC 62714), Asset Administration Shell (IEC 63278 series) | Engineering data exchange and standardized digital descriptions of assets |
| IEEE 1872 family | Ontologies for robotics and automation |
| ISO 10218-1/-2, ISO 13849-1 | Robot safety requirements and functional safety performance levels |
| IEC 62443 | Industrial cybersecurity, relevant to plugin supply chain and remote access |

**Key Points**

- Prefer adopting an existing information model (OPC UA Robotics states, `ros2_control` interfaces, PLCopen vocabulary) over inventing private naming. This shortens onboarding and tool integration.
- Standards give vocabulary and structure. They do not remove vendor differences in motion semantics, so adapters and conformance tests are still needed.

### Integration Modes

Adapters reach a controller through one of four mechanisms, and the mechanism determines latency, determinism, and how faithfully canonical semantics can be preserved.

| Mode | Mechanism | Timing character | Examples (vendor-specific) | Best fit |
| --- | --- | --- | --- | --- |
| Program generation and download | Post-processor emits native program, transferred by file, REST, or fieldbus, then started | Controller executes natively, so best determinism | RAPID, KRL, URScript, TP generation | Repeatable cells, offline programming |
| Remote command (RPC) | Per-command messages over TCP, REST, or sockets | Millisecond-scale, non-deterministic command latency | Dashboard/socket commands, REST services, EKI-style servers | Interactive tasks, skill-based execution |
| Streaming setpoints | Cyclic real-time setpoints (UDP, shared memory, fieldbus) | Hard real-time, needs real-time threads and jitter control | RTDE servo commands, EGM, RSI, FRI, FCI | Sensor-guided motion, force control |
| PLC mailbox | PLC writes command words and reads status words | Deterministic, limited expressiveness | PROFINET or EtherNet/IP I/O with command interface | Factory cells orchestrated by a PLC |

```mermaid
flowchart TD
    A[Skill or task request] --> B[Canonical Robot API]
    B --> C{Integration mode in driver profile}
    C -->|Program download| D[Post-processor emits vendor program]
    C -->|Remote command| E[RPC adapter: REST, socket, fieldbus mailbox]
    C -->|Streaming| F[Real-time adapter: cyclic setpoints]
    D --> G[Vendor controller executes natively]
    E --> G
    F --> G
    G --> H[Certified safety layer, independent of all software above]
    G --> I[State and faults normalized upward]
    I --> B
```

**Key Points**

- A single canonical API can sit on top of several modes. A driver declares which modes it implements as capabilities.
- Streaming adapters must meet cycle-time and jitter requirements: the loop must satisfy $T_{read} + T_{compute} + T_{write} \le T_{cycle}$ with worst-case jitter much smaller than $T_{cycle}$. Plain Python on a general-purpose OS is generally unsuitable for hard real-time streaming [Inference].

### Layered Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" font-family="sans-serif" font-size="12">
<title>Vendor Agnostic Layers and Plugin Extension Points (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold" font-size="14">Vendor Agnostic Layers and Plugin Extension Points (svg_diagram)</text>
<rect x="30" y="40" width="560" height="56" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="310" y="64" text-anchor="middle" font-weight="bold">L5 Applications</text>
<text x="310" y="83" text-anchor="middle">Recipes · HMI · MES/ERP link · Reporting</text>
<rect x="30" y="108" width="560" height="56" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="310" y="132" text-anchor="middle" font-weight="bold">L4 Orchestration</text>
<text x="310" y="151" text-anchor="middle">PLC sequence · Behavior trees · Workflow engine · Zone/resource manager</text>
<rect x="30" y="176" width="560" height="56" rx="8" fill="#f0f7ee" stroke="#2f855a" />
<text x="310" y="200" text-anchor="middle" font-weight="bold">L3 Skills (plugins)</text>
<text x="310" y="219" text-anchor="middle">Pick · Place · Screw · Dispense · Inspect (use only the canonical API)</text>
<rect x="30" y="244" width="560" height="56" rx="8" fill="#fff5e6" stroke="#c05621" stroke-width="2" />
<text x="310" y="268" text-anchor="middle" font-weight="bold">L2 Canonical Robot API and Neutral IR (stable core)</text>
<text x="310" y="287" text-anchor="middle">Pose · Limits · State · Capabilities · Errors · Program IR · Plugin registry</text>
<rect x="30" y="312" width="560" height="56" rx="8" fill="#f0f7ee" stroke="#2f855a" />
<text x="310" y="336" text-anchor="middle" font-weight="bold">L1 Adapters (plugins)</text>
<text x="310" y="355" text-anchor="middle">Drivers · Post-processors · Simulator bridges · Fieldbus mailboxes</text>
<rect x="30" y="380" width="560" height="56" rx="8" fill="#f3f3f3" stroke="#555" />
<text x="310" y="404" text-anchor="middle" font-weight="bold">L0 Vendor Controllers</text>
<text x="310" y="423" text-anchor="middle">RAPID · KRL · URScript · TP/KAREL · INFORM · VAL3 · PacScript</text>
<line x1="310" y1="96" x2="310" y2="108" stroke="#333" marker-end="url(#ar)" />
<line x1="310" y1="164" x2="310" y2="176" stroke="#333" marker-end="url(#ar)" />
<line x1="310" y1="232" x2="310" y2="244" stroke="#333" marker-end="url(#ar)" />
<line x1="310" y1="300" x2="310" y2="312" stroke="#333" marker-end="url(#ar)" />
<line x1="310" y1="368" x2="310" y2="380" stroke="#333" marker-end="url(#ar)" />
<rect x="610" y="40" width="130" height="236" rx="8" fill="#eef2ff" stroke="#4c51bf" />
<text x="675" y="64" text-anchor="middle" font-weight="bold">Cross-cutting</text>
<text x="675" y="90" text-anchor="middle">Capability</text>
<text x="675" y="106" text-anchor="middle">profiles (config)</text>
<text x="675" y="136" text-anchor="middle">Plugin registry,</text>
<text x="675" y="152" text-anchor="middle">manifests, allow-list</text>
<text x="675" y="182" text-anchor="middle">Observability</text>
<text x="675" y="198" text-anchor="middle">logs, metrics, traces</text>
<text x="675" y="228" text-anchor="middle">Security: signing,</text>
<text x="675" y="244" text-anchor="middle">least privilege</text>
<rect x="610" y="296" width="130" height="140" rx="8" fill="#fde8e8" stroke="#c53030" stroke-width="2" />
<text x="675" y="324" text-anchor="middle" font-weight="bold">Safety Layer</text>
<text x="675" y="344" text-anchor="middle">certified,</text>
<text x="675" y="360" text-anchor="middle">independent of</text>
<text x="675" y="376" text-anchor="middle">all plugins</text>
<text x="675" y="402" text-anchor="middle">Controller safety</text>
<text x="675" y="418" text-anchor="middle">config · Safety PLC</text>
</svg>

| Layer | Responsibility | Portability | Change frequency |
| --- | --- | --- | --- |
| L5 Applications | Product recipes, operator interaction, enterprise integration | Fully portable | High |
| L4 Orchestration | Sequencing, resource arbitration, recovery policy | Portable | Medium |
| L3 Skills | Reusable task primitives expressed through the canonical API | Portable across robots with matching capabilities | Medium |
| L2 Canonical API and IR | Stable contract, validation, plugin registry | The portability anchor | Low (versioned) |
| L1 Adapters | Vendor translation, error normalization, code generation | Vendor-specific by design | Tracks vendor releases |
| L0 Controllers | Native motion execution, servo loops, safety functions | Vendor-specific | Vendor-controlled |

**Key Points**

- Dependencies point downward and only through the canonical API. A skill that imports a vendor SDK has broken the layering.
- L2 changes slowly and is versioned. Most churn lives in L1, where plugin releases follow vendor firmware.

### Canonical Robot Model

#### Design Rules

1. **SI units internally:** metres, radians, seconds, metres per second. Convert at the adapter edge only.
2. **One orientation representation:** unit quaternions $(w, x, y, z)$, with converters to vendor conventions.
3. **Explicit frames:** every pose carries its reference frame name. Never rely on an implicit "current base".
4. **Capabilities, not vendor checks:** callers ask what a robot can do, never which brand it is.
5. **Blocking semantics are part of the contract:** a motion call returns when motion completes or raises. Adapters over asynchronous vendor APIs must wait.
6. **Normalized error taxonomy:** map vendor fault codes to a small set of error classes, and preserve the raw vendor code in the exception for diagnostics.
7. **Defense in depth, not safety:** the canonical layer validates against configured limits and workspace boxes and refuses unsafe requests early. This is a quality and protection measure. It does not replace the controller's certified safety configuration.

#### Reference Implementation

Requires Python 3.10 or newer.

```python
# robotcell/api.py
from __future__ import annotations

import math
from abc import ABC, abstractmethod
from dataclasses import dataclass
from enum import Enum, auto
from typing import Sequence

API_VERSION = (1, 2)   # (major, minor) of this canonical API


@dataclass(frozen=True)
class Pose:
    """Cartesian pose in SI units. Orientation is a unit quaternion (w, x, y, z)."""
    x: float
    y: float
    z: float
    qw: float = 1.0
    qx: float = 0.0
    qy: float = 0.0
    qz: float = 0.0
    frame: str = "base"

    def __post_init__(self):
        n = math.sqrt(self.qw**2 + self.qx**2 + self.qy**2 + self.qz**2)
        if abs(n - 1.0) > 1e-6:
            raise ValueError(f"quaternion not normalized (norm={n:.6f})")


class RobotState(Enum):
    DISCONNECTED = auto()
    POWER_OFF = auto()
    IDLE = auto()
    MOVING = auto()
    PAUSED = auto()
    PROTECTIVE_STOP = auto()
    EMERGENCY_STOP = auto()
    FAULT = auto()


class Capability(Enum):
    MOVE_JOINT = auto()
    MOVE_LINEAR = auto()
    BLENDING = auto()
    STREAM_SETPOINTS = auto()
    FORCE_CONTROL = auto()
    DIGITAL_IO = auto()
    PROGRAM_DOWNLOAD = auto()
    FREEDRIVE = auto()


@dataclass(frozen=True)
class Limits:
    max_tcp_speed: float                    # m/s
    max_tcp_accel: float                    # m/s^2
    max_joint_speed: float                  # rad/s
    max_joint_accel: float                  # rad/s^2
    workspace_min: tuple[float, float, float]   # m, in base frame
    workspace_max: tuple[float, float, float]


@dataclass(frozen=True)
class RobotInfo:
    vendor: str
    model: str
    dof: int
    capabilities: frozenset[Capability]
    limits: Limits


class RobotError(Exception):
    def __init__(self, message: str, vendor_code: str | None = None):
        super().__init__(message)
        self.vendor_code = vendor_code      # raw vendor fault code, kept for diagnostics


class NotSupported(RobotError): ...
class MotionRejected(RobotError): ...       # refused before reaching the controller
class SafetyStopError(RobotError): ...      # protective or emergency stop, or fault state
class CommunicationError(RobotError): ...


class PluginManifest:  # defined here for brevity; see the plugin registry below
    ...


class RobotDriver(ABC):
    """Public methods validate and delegate to adapter hooks (template method)."""

    # ---- adapter responsibilities -------------------------------------------------
    @property
    @abstractmethod
    def info(self) -> RobotInfo: ...
    @abstractmethod
    def connect(self) -> None: ...
    @abstractmethod
    def disconnect(self) -> None: ...
    @abstractmethod
    def state(self) -> RobotState: ...
    @abstractmethod
    def tcp_pose(self) -> Pose: ...
    @abstractmethod
    def joint_positions(self) -> tuple[float, ...]: ...
    @abstractmethod
    def stop(self) -> None: ...
    @abstractmethod
    def _move_joint(self, q: Sequence[float], speed: float, accel: float) -> None: ...
    @abstractmethod
    def _move_linear(self, target: Pose, speed: float, accel: float, blend: float) -> None: ...

    def _set_output(self, channel: int, value: bool) -> None:
        raise NotSupported("digital outputs")

    # ---- validated public API -----------------------------------------------------
    def move_joint(self, q: Sequence[float], speed: float, accel: float) -> None:
        self._require(Capability.MOVE_JOINT)
        self._require_ready()
        if len(q) != self.info.dof:
            raise MotionRejected(f"expected {self.info.dof} joints, got {len(q)}")
        lim = self.info.limits
        self._check_range("joint speed", speed, lim.max_joint_speed)
        self._check_range("joint accel", accel, lim.max_joint_accel)
        self._move_joint(tuple(q), speed, accel)

    def move_linear(self, target: Pose, speed: float, accel: float, *, blend: float = 0.0) -> None:
        self._require(Capability.MOVE_LINEAR)
        if blend > 0.0:
            self._require(Capability.BLENDING)
        self._require_ready()
        self._check_workspace(target)
        lim = self.info.limits
        self._check_range("tcp speed", speed, lim.max_tcp_speed)
        self._check_range("tcp accel", accel, lim.max_tcp_accel)
        self._move_linear(target, speed, accel, blend)

    def set_digital_output(self, channel: int, value: bool) -> None:
        self._require(Capability.DIGITAL_IO)
        self._require_ready()
        self._set_output(channel, value)

    # ---- helpers ------------------------------------------------------------------
    def _require(self, cap: Capability) -> None:
        if cap not in self.info.capabilities:
            raise NotSupported(f"{self.info.vendor} {self.info.model} lacks {cap.name}")

    def _require_ready(self) -> None:
        st = self.state()
        if st is RobotState.DISCONNECTED:
            raise CommunicationError("not connected")
        if st in (RobotState.PROTECTIVE_STOP, RobotState.EMERGENCY_STOP, RobotState.FAULT):
            raise SafetyStopError(f"motion refused in state {st.name}")

    @staticmethod
    def _check_range(name: str, value: float, maximum: float) -> None:
        if not (0.0 < value <= maximum):
            raise MotionRejected(f"{name}={value} outside (0, {maximum}]")

    def _check_workspace(self, p: Pose) -> None:
        lim = self.info.limits
        for v, lo, hi, ax in zip((p.x, p.y, p.z), lim.workspace_min, lim.workspace_max, "xyz"):
            if not (lo <= v <= hi):
                raise MotionRejected(f"{ax}={v:.3f} outside [{lo}, {hi}]")
```

Orientation converters are the most reused adapter utility:

```python
# robotcell/rotations.py
import math


def quat_to_rotvec(w, x, y, z):
    """Unit quaternion -> rotation vector (axis * angle, radians), shortest rotation."""
    if w < 0.0:
        w, x, y, z = -w, -x, -y, -z
    s = math.sqrt(x * x + y * y + z * z)
    if s < 1e-12:
        return (0.0, 0.0, 0.0)
    k = 2.0 * math.atan2(s, w) / s
    return (x * k, y * k, z * k)


def rotvec_to_quat(rx, ry, rz):
    angle = math.sqrt(rx * rx + ry * ry + rz * rz)
    if angle < 1e-12:
        return (1.0, 0.0, 0.0, 0.0)
    s = math.sin(angle / 2.0) / angle
    return (math.cos(angle / 2.0), rx * s, ry * s, rz * s)


def quat_to_euler_zyx(w, x, y, z):
    """Quaternion -> (A, B, C) radians such that R = Rz(A) Ry(B) Rx(C)."""
    a = math.atan2(2.0 * (w * z + x * y), 1.0 - 2.0 * (y * y + z * z))
    b = math.asin(max(-1.0, min(1.0, 2.0 * (w * y - z * x))))
    c = math.atan2(2.0 * (w * x + y * z), 1.0 - 2.0 * (x * x + y * y))
    return (a, b, c)
```

**Key Points**

- The `RobotDriver` template-method structure means every adapter inherits the same validation, capability gating, and error behavior, so adapter authors implement hooks rather than policy.
- Reject versus clamp is a policy choice. Rejecting out-of-limit requests is more predictable, because the caller learns about the problem instead of getting different motion than requested.

### Normalizing Vendor Semantics

Abstraction leaks wherever vendors differ in meaning, not just in syntax. The canonical layer either normalizes the difference or exposes it explicitly.

| Concern | Typical vendor conventions (verify per controller and version) | Canonical approach |
| --- | --- | --- |
| Orientation | UR: rotation vector (radians). ABB: quaternion, scalar first. KUKA: Euler A, B, C (degrees, about Z, Y, X). FANUC: W, P, R (degrees, about X, Y, Z of the reference frame) | Quaternion internally, converters per adapter |
| Length / angle units | UR: metres, radians. ABB, KUKA, FANUC: millimetres, degrees | SI internally |
| Blending | UR: blend radius. ABB: zone data (`fine` means stop). KUKA: approximate positioning (`C_DIS` with `$APO`). FANUC: termination type (`FINE` or `CNT` value) | Blend distance in metres, capability-gated, adapter maps to nearest conservative setting |
| Speed specification | ABB: named speed data (mm/s). KUKA: `$VEL.CP` in m/s for Cartesian, percent for PTP. UR: absolute units | Absolute SI speeds, adapters snap down to the nearest available setting and report it |
| Configuration selection | ABB: configuration data. KUKA: Status and Turn. UR: solution nearest current joints | Expose an optional `configuration` hint, default "closest to current" |
| I/O indexing | KUKA outputs are 1-based, many others 0-based | Canonical 0-based, adapter offsets |
| Motion completion | Some APIs are asynchronous, others blocking | Canonical calls block, adapters wait |
| Fault reporting | Vendor-specific numeric codes | Error class plus preserved raw code |

#### Rotation Conversion Formulas

For a unit quaternion with scalar part $w$ and vector part $\mathbf{v} = (x, y, z)$, the rotation vector used by axis-angle interfaces is:

$$\theta = 2\,\mathrm{atan2}\left(\lVert\mathbf{v}\rVert,\; w\right), \qquad \mathbf{r} = \theta\,\frac{\mathbf{v}}{\lVert\mathbf{v}\rVert}$$

and the Z-Y-X Euler angles used by A, B, C style conventions (with $R = R_z(A)\,R_y(B)\,R_x(C)$) are:

$$A = \mathrm{atan2}\big(2(wz+xy),\,1-2(y^2+z^2)\big),\quad B = \arcsin\big(2(wy-zx)\big),\quad C = \mathrm{atan2}\big(2(wx+yz),\,1-2(x^2+y^2)\big)$$

Euler representations have a singularity at $B = \pm 90^\circ$ (gimbal lock), where $A$ and $C$ are no longer independent. Adapters must handle this case explicitly, and quaternions avoid it in the canonical layer.

**Key Points**

- Snapping a requested speed or blend to a vendor-available setting must round toward the conservative side and emit a warning, never silently exceed the request.
- Convention tables go stale with firmware and option changes. Encode conventions in tested adapter code with golden-file tests, not in documents alone.

### Driver Adapters

A driver adapter implements the canonical hooks for one vendor and one integration mode.

#### Simulated Driver (Reference and Test Double)

```python
# robotcell/drivers/sim.py
from robotcell.api import *


class SimDriver(RobotDriver):
    """Deterministic in-memory robot used for tests and offline development."""

    def __init__(self):
        self._info = RobotInfo(
            vendor="sim", model="sim6", dof=6,
            capabilities=frozenset({Capability.MOVE_JOINT, Capability.MOVE_LINEAR,
                                    Capability.DIGITAL_IO}),
            limits=Limits(max_tcp_speed=1.0, max_tcp_accel=5.0,
                          max_joint_speed=3.14, max_joint_accel=10.0,
                          workspace_min=(-0.8, -0.8, 0.0), workspace_max=(0.8, 0.8, 1.0)),
        )
        self._state = RobotState.DISCONNECTED
        self._pose = Pose(0.4, 0.0, 0.4, 0.0, 1.0, 0.0, 0.0)
        self._q = (0.0, -1.57, 1.57, -1.57, -1.57, 0.0)
        self.outputs: dict[int, bool] = {}

    @property
    def info(self): return self._info
    def connect(self): self._state = RobotState.IDLE
    def disconnect(self): self._state = RobotState.DISCONNECTED
    def state(self): return self._state
    def tcp_pose(self): return self._pose
    def joint_positions(self): return self._q
    def stop(self): pass

    def _move_joint(self, q, speed, accel): self._q = tuple(q)
    def _move_linear(self, target, speed, accel, blend): self._pose = target
    def _set_output(self, channel, value): self.outputs[channel] = value

    # test hook: sim-only fault injection
    def inject_protective_stop(self): self._state = RobotState.PROTECTIVE_STOP
```

#### Hardware Adapter Skeleton (Universal Robots over RTDE)

The skeleton below uses the `ur_rtde` Python bindings. [Unverified] Method names and semantics can differ between `ur_rtde` versions, so check the installed version.

```python
# robotcell_ur/driver.py
from robotcell.api import *
from robotcell.plugins import PluginManifest
from robotcell.rotations import quat_to_rotvec, rotvec_to_quat
from rtde_control import RTDEControlInterface
from rtde_receive import RTDEReceiveInterface
from rtde_io import RTDEIOInterface


class UrDriver(RobotDriver):
    MANIFEST = PluginManifest(
        name="ur_rtde", kind="drivers", api_min=(1, 0), vendor="Universal Robots",
        requires=frozenset({"MOVE_JOINT", "MOVE_LINEAR", "DIGITAL_IO"}))

    def __init__(self, host: str, limits: Limits, model: str = "ur"):
        self._host = host
        self._info = RobotInfo("Universal Robots", model, 6,
                               frozenset({Capability.MOVE_JOINT, Capability.MOVE_LINEAR,
                                          Capability.DIGITAL_IO}), limits)
        self._c = self._r = self._io = None

    @property
    def info(self): return self._info

    def connect(self):
        try:
            self._c = RTDEControlInterface(self._host)
            self._r = RTDEReceiveInterface(self._host)
            self._io = RTDEIOInterface(self._host)
        except RuntimeError as exc:
            raise CommunicationError(str(exc)) from exc

    def disconnect(self):
        for h in (self._c, self._r, self._io):
            if h is not None:
                h.disconnect()
        self._c = self._r = self._io = None

    def state(self):
        if self._r is None:
            return RobotState.DISCONNECTED
        if self._r.isEmergencyStopped():
            return RobotState.EMERGENCY_STOP
        if self._r.isProtectiveStopped():
            return RobotState.PROTECTIVE_STOP
        return RobotState.IDLE          # a fuller mapping would use the robot mode and runtime state

    def tcp_pose(self):
        x, y, z, rx, ry, rz = self._r.getActualTCPPose()
        w, qx, qy, qz = rotvec_to_quat(rx, ry, rz)
        return Pose(x, y, z, w, qx, qy, qz)

    def joint_positions(self): return tuple(self._r.getActualQ())
    def stop(self): self._c.stopL(5.0)

    def _move_joint(self, q, speed, accel):
        if not self._c.moveJ(list(q), speed, accel):
            raise self._failure()

    def _move_linear(self, target, speed, accel, blend):
        rx, ry, rz = quat_to_rotvec(target.qw, target.qx, target.qy, target.qz)
        if not self._c.moveL([target.x, target.y, target.z, rx, ry, rz], speed, accel):
            raise self._failure()

    def _set_output(self, channel, value):
        self._io.setStandardDigitalOut(channel, value)

    def _failure(self) -> RobotError:
        if self._r.isEmergencyStopped():
            return SafetyStopError("emergency stop")
        if self._r.isProtectiveStopped():
            return SafetyStopError("protective stop")
        return RobotError("motion command failed")
```

#### Adapter Responsibilities by Vendor Interface (Typical Patterns)

| Pattern | Adapter work |
| --- | --- |
| REST or WebSocket services | Authentication, subscription management, rate and session limits, mapping resources to canonical state |
| Socket command servers on the controller | Parse and frame messages, match requests with replies, add timeouts and heartbeats |
| Cyclic streaming (UDP or fieldbus) | Real-time thread, buffer handling, watchdogs, interpolation, safe behavior on missed cycles |
| Program generation | Post-processor, transfer mechanism, program start and monitoring through a command channel |
| PLC mailbox | Command and status word handshakes (request, acknowledge, done, reset) mapped to canonical calls |

**Key Points**

- Adapters should keep no business logic. They translate, validate against the vendor's constraints, and normalize errors.
- Every adapter must preserve the raw vendor error code and message in the exception, so diagnostics don't depend on guessing which vendor failed how.
- Heartbeats and timeouts belong in the adapter. A stalled connection must surface as `CommunicationError`, not as an indefinite block.

### Neutral Program IR and Post-Processors

For program-download integration, a **neutral intermediate representation** (IR) decouples program authoring from vendor languages. Post-processors, the same pattern used in CNC and CAM tooling, turn the IR into vendor text.

```python
# robotcell/postproc.py
from __future__ import annotations

import math
from dataclasses import dataclass, field

from robotcell.api import Pose
from robotcell.rotations import quat_to_euler_zyx, quat_to_rotvec


@dataclass(frozen=True)
class MoveL:
    target: Pose
    speed: float                  # m/s
    accel: float                  # m/s^2
    blend: float = 0.0            # m, 0 = stop at point


@dataclass(frozen=True)
class MoveJ:
    joints: tuple[float, ...]     # rad
    speed_frac: float             # fraction of the profile's nominal joint speed
    accel_frac: float = 0.5


@dataclass(frozen=True)
class SetDO:
    channel: int                  # canonical 0-based channel
    value: bool


@dataclass(frozen=True)
class Wait:
    seconds: float


@dataclass(frozen=True)
class Profile:
    joint_speed_nominal: float = 1.05          # rad/s, maps speed_frac for UR
    joint_accel_nominal: float = 1.40          # rad/s^2
    abb_joint_ref_mm_s: float = 1000.0         # reference TCP speed used to map ABB joint speeds
    do_names: dict[int, str] = field(default_factory=dict)   # ABB signal names
    tool: str = "tool0"                        # ABB tool data name


def _f(v: float, nd: int) -> str:
    return f"{v + 0.0:.{nd}f}"                 # "+ 0.0" normalizes negative zero


ABB_SPEEDS = (5, 10, 20, 30, 40, 50, 60, 80, 100, 150, 200, 300, 400, 500, 600,
              800, 1000, 1500, 2000, 2500, 3000, 4000, 5000, 6000, 7000)
ABB_ZONES = (0, 1, 5, 10, 15, 20, 30, 40, 50, 60, 80, 100, 150, 200)


def _floor_snap(value: float, table) -> int:
    ok = [t for t in table if t <= value]
    return max(ok) if ok else min(table)       # below table minimum: smallest entry (may exceed request)


def emit_urscript(prog, prof: Profile = Profile(), name: str = "cell_program"):
    out, warn = [f"def {name}():"], []
    for ins in prog:
        match ins:
            case MoveJ(q, sf, af):
                js = ",".join(_f(c, 5) for c in q)
                out.append(f"  movej([{js}], a={_f(af * prof.joint_accel_nominal, 2)}, "
                           f"v={_f(sf * prof.joint_speed_nominal, 2)})")
            case MoveL(t, spd, acc, blend):
                rv = quat_to_rotvec(t.qw, t.qx, t.qy, t.qz)
                pose = ",".join(_f(c, 5) for c in (t.x, t.y, t.z, *rv))
                out.append(f"  movel(p[{pose}], a={_f(acc, 2)}, v={_f(spd, 2)}, r={_f(blend, 3)})")
            case SetDO(ch, val):
                out.append(f"  set_standard_digital_out({ch}, {'True' if val else 'False'})")
            case Wait(s):
                out.append(f"  sleep({_f(s, 2)})")
    out.append("end")
    return "\n".join(out) + "\n", warn


def emit_rapid(prog, prof: Profile = Profile(), name: str = "CellProgram"):
    out, warn = [f"MODULE {name}", "  PROC main()"], []
    ext = "[9E9,9E9,9E9,9E9,9E9,9E9]"

    def speed_name(mm_s, label):
        mm_s = round(mm_s, 6)
        chosen = _floor_snap(mm_s, ABB_SPEEDS)
        if chosen != mm_s:
            warn.append(f"{label}: {mm_s:g} mm/s snapped down to v{chosen}")
        return f"v{chosen}"

    def zone_name(mm):
        mm = round(mm, 6)
        chosen = _floor_snap(mm, ABB_ZONES)
        if chosen != mm:
            warn.append(f"MoveL: blend {mm:g} mm snapped down to z{chosen}")
        return "fine" if chosen == 0 else f"z{chosen}"

    for ins in prog:
        match ins:
            case MoveJ(q, sf, _):
                warn.append(f"MoveJ: speed fraction {sf:g} mapped via {prof.abb_joint_ref_mm_s:g} mm/s "
                            f"TCP reference; verify joint speed on controller")
                spd = speed_name(sf * prof.abb_joint_ref_mm_s, "MoveJ")
                js = ",".join(_f(math.degrees(c), 3) for c in q)
                out.append(f"    MoveAbsJ [[{js}],{ext}], {spd}, fine, {prof.tool};")
            case MoveL(t, spd, _, blend):
                pos = f"[{_f(t.x * 1000, 1)},{_f(t.y * 1000, 1)},{_f(t.z * 1000, 1)}]"
                quat = f"[{_f(t.qw, 5)},{_f(t.qx, 5)},{_f(t.qy, 5)},{_f(t.qz, 5)}]"
                out.append(f"    MoveL [{pos},{quat},[0,0,0,0],{ext}], "
                           f"{speed_name(spd * 1000, 'MoveL')}, {zone_name(blend * 1000)}, {prof.tool};")
            case SetDO(ch, val):
                try:
                    sig = prof.do_names[ch]
                except KeyError:
                    raise ValueError(f"no ABB signal name mapped for DO channel {ch}") from None
                out.append(f"    SetDO {sig}, {1 if val else 0};")
            case Wait(s):
                out.append(f"    WaitTime {_f(s, 2)};")
    out += ["  ENDPROC", "ENDMODULE"]
    return "\n".join(out) + "\n", warn


def emit_krl(prog, prof: Profile = Profile(), name: str = "cell_program"):
    out, warn = [f"DEF {name}( )", "  INI"], []
    for ins in prog:
        match ins:
            case MoveJ(q, sf, af):
                axes = ", ".join(f"A{i + 1} {_f(math.degrees(a), 3)}" for i, a in enumerate(q))
                out += [f"  $VEL.PTP = {round(sf * 100)}", f"  $ACC.PTP = {round(af * 100)}",
                        "  PTP {" + axes + "}"]
            case MoveL(t, spd, acc, blend):
                A, B, C = (math.degrees(e) for e in quat_to_euler_zyx(t.qw, t.qx, t.qy, t.qz))
                pos = (f"{{X {_f(t.x * 1000, 3)}, Y {_f(t.y * 1000, 3)}, Z {_f(t.z * 1000, 3)}, "
                       f"A {_f(A, 3)}, B {_f(B, 3)}, C {_f(C, 3)}}}")
                out += [f"  $VEL.CP = {_f(spd, 2)}", f"  $ACC.CP = {_f(acc, 2)}"]
                if blend > 0.0:
                    out += [f"  $APO.CDIS = {_f(blend * 1000, 1)}", f"  LIN {pos} C_DIS"]
                else:
                    out.append(f"  LIN {pos}")
            case SetDO(ch, val):
                out.append(f"  $OUT[{ch + 1}] = {'TRUE' if val else 'FALSE'}")   # KUKA is 1-based
            case Wait(s):
                out.append(f"  WAIT SEC {_f(s, 2)}")
    out.append("END")
    return "\n".join(out) + "\n", warn


EMITTERS = {"urscript": emit_urscript, "rapid": emit_rapid, "krl": emit_krl}

if __name__ == "__main__":
    prog = [
        MoveJ((0.0, -1.5708, 1.5708, -1.5708, -1.5708, 0.0), speed_frac=0.4),
        MoveL(Pose(0.4, 0.1, 0.3, 0.0, 1.0, 0.0, 0.0), speed=0.25, accel=1.2, blend=0.005),
        SetDO(0, True),
        Wait(0.5),
        MoveL(Pose(0.4, 0.1, 0.2, 0.0, 1.0, 0.0, 0.0), speed=0.10, accel=1.2),
    ]
    prof = Profile(do_names={0: "do_gripper"})
    for name, emit in EMITTERS.items():
        code, warnings = emit(prog, prof)
        print(f"--- {name} ---")
        print(code, end="")
        for w in warnings:
            print(f"warning: {w}")
```

**Output**

The tool orientation is a 180 degree rotation about X, which is the quaternion $(0, 1, 0, 0)$. This is the common "tool pointing down" pose. The program text is a template that requires validation in the vendor's simulator and on the target controller. [Unverified] Tool and base data, initialization lines, and speed or accuracy data names depend on the controller version and project conventions.

```plaintext
--- urscript ---
def cell_program():
  movej([0.00000,-1.57080,1.57080,-1.57080,-1.57080,0.00000], a=0.70, v=0.42)
  movel(p[0.40000,0.10000,0.30000,3.14159,0.00000,0.00000], a=1.20, v=0.25, r=0.005)
  set_standard_digital_out(0, True)
  sleep(0.50)
  movel(p[0.40000,0.10000,0.20000,3.14159,0.00000,0.00000], a=1.20, v=0.10, r=0.000)
end
--- rapid ---
MODULE CellProgram
  PROC main()
    MoveAbsJ [[0.000,-90.000,90.000,-90.000,-90.000,0.000],[9E9,9E9,9E9,9E9,9E9,9E9]], v400, fine, tool0;
    MoveL [[400.0,100.0,300.0],[0.00000,1.00000,0.00000,0.00000],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]], v200, z5, tool0;
    SetDO do_gripper, 1;
    WaitTime 0.50;
    MoveL [[400.0,100.0,200.0],[0.00000,1.00000,0.00000,0.00000],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]], v100, fine, tool0;
  ENDPROC
ENDMODULE
warning: MoveJ: speed fraction 0.4 mapped via 1000 mm/s TCP reference; verify joint speed on controller
warning: MoveL: 250 mm/s snapped down to v200
--- krl ---
DEF cell_program( )
  INI
  $VEL.PTP = 40
  $ACC.PTP = 50
  PTP {A1 0.000, A2 -90.000, A3 90.000, A4 -90.000, A5 -90.000, A6 0.000}
  $VEL.CP = 0.25
  $ACC.CP = 1.20
  $APO.CDIS = 5.0
  LIN {X 400.000, Y 100.000, Z 300.000, A 0.000, B 0.000, C 180.000} C_DIS
  $OUT[1] = TRUE
  WAIT SEC 0.50
  $VEL.CP = 0.10
  $ACC.CP = 1.20
  LIN {X 400.000, Y 100.000, Z 200.000, A 0.000, B 0.000, C 180.000}
END
```

**Key Points**

- The ABB speed snap (250 mm/s becomes `v200`) shows the conservative-rounding rule and the warning channel. Callers see what the controller will actually do.
- The KUKA output channel shift (canonical 0 becomes `$OUT[1]`) shows why index conventions must live in adapter code.
- Maintain **golden-file tests** per post-processor: a fixed IR program must produce byte-identical output until the emitter is deliberately changed.

### PLC-Centric Abstraction

Many cells are orchestrated by a PLC rather than a host computer. IEC 61131-3 third-edition interfaces allow the same pattern, and a vendor-specific function block hides behind a common interface. [Unverified] Interface and method syntax varies between PLC runtimes, and some runtimes use proprietary object-oriented extensions instead.

```iecst
INTERFACE I_RobotDriver
  METHOD MoveL : BOOL
    VAR_INPUT
      target : ST_Pose;
      speed  : LREAL;   // m/s
      accel  : LREAL;   // m/s^2
    END_VAR
  END_METHOD
  METHOD Status : E_RobotState
  END_METHOD
END_INTERFACE

FUNCTION_BLOCK FB_UrDriver IMPLEMENTS I_RobotDriver
  // converts ST_Pose to the vendor's data layout, writes the command words, handles the handshake
END_FUNCTION_BLOCK

FUNCTION_BLOCK FB_AbbDriver IMPLEMENTS I_RobotDriver
  // same interface, different mailbox layout and unit conversion
END_FUNCTION_BLOCK
```

The application holds an `I_RobotDriver` reference and never names a vendor. The vendor choice happens once, at configuration time.

**Key Points**

- Handshakes (request, acknowledge, done, reset) must be level-based and use heartbeats so a missed edge or a stalled node cannot silently hang the sequence.
- Keep the PLC-side abstraction aligned with the host-side canonical model (same state names, same error classes), so recovery logic is portable across the two.

### Extension Plugins

#### Extension Points

| Extension point | What a plugin adds | Typical contract |
| --- | --- | --- |
| Driver | Connection to a robot model or family | `RobotDriver` hooks, manifest with capabilities |
| Post-processor | Vendor program generation | `emit(program, profile)` returning code and warnings |
| Skill | Reusable task behavior | `check()` for preconditions, `execute()` using the canonical API |
| Calibration method | TCP, base frame, or hand-eye procedures | Input measurements, output transform and residual |
| Perception adapter | Camera, scanner, or zone-sensor data source | Normalized detections or distance streams |
| Simulator bridge | Offline or virtual-commissioning connection | Same driver contract backed by a simulator |
| Exporter / integration | MES, historian, OPC UA, or AAS publishing | Event or telemetry consumer interface |
| UI panel | Operator or engineer screen | Host-defined UI extension API |

#### Plugin Mechanisms

| Mechanism | How it works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| In-process Python entry points | Packages declare entry points, host loads them with `importlib.metadata` | Simple, fast, easy to test | Shares process and fate with host, dependency conflicts |
| ROS 2 `pluginlib` | C++ classes exported as plugins loaded by `class_loader` | Standard in `ros2_control` and MoveIt 2 | C++ ABI discipline required |
| Out-of-process service (gRPC, ROS 2 node, OPC UA) | Plugin runs as separate process, host calls it over a defined interface | Crash and dependency isolation, any language | Network latency, deployment complexity |
| Shared library (`dlopen`) | Host loads `.so` or `.dll` exporting a C ABI | Fast, language-neutral C ABI | Unsafe memory model, platform packaging |
| Vendor-native extension | Package installed on the controller or vendor tool (for example URCaps, ABB add-ins, KUKA technology packages) | Deep access to the vendor environment | Vendor-specific, tied to vendor SDK and release cadence |

[Unverified] The exact names and packaging formats of vendor-native extension mechanisms vary by vendor and generation.

#### Manifest, Registry, and Discovery (Python)

```python
# robotcell/plugins.py
from __future__ import annotations

import logging
from dataclasses import dataclass
from importlib import metadata

log = logging.getLogger("robotcell.plugins")

HOST_API = (1, 2)    # (major, minor) offered by this host
GROUPS = {"drivers": "robotcell.drivers",
          "postprocessors": "robotcell.postprocessors",
          "skills": "robotcell.skills"}


@dataclass(frozen=True)
class PluginManifest:
    name: str
    kind: str                      # drivers | postprocessors | skills
    api_min: tuple[int, int]       # minimum host API (major, minor) this plugin needs
    requires: frozenset[str] = frozenset()   # capability names the plugin depends on
    vendor: str = ""


def is_compatible(m: PluginManifest, host=HOST_API) -> tuple[bool, str]:
    if m.api_min[0] != host[0]:
        return False, f"API major {m.api_min[0]} != host major {host[0]}"
    if m.api_min[1] > host[1]:
        return False, f"needs API {m.api_min[0]}.{m.api_min[1]}, host offers {host[0]}.{host[1]}"
    return True, "ok"


class Registry:
    def __init__(self, host_api=HOST_API, allow: set[str] | None = None):
        self._items: dict[tuple[str, str], type] = {}
        self._host, self._allow = host_api, allow    # allow: optional allow-list of plugin names
        self.rejected: list[tuple[str, str]] = []

    def register(self, kind: str, cls: type) -> bool:
        m = getattr(cls, "MANIFEST", None)
        if m is None or m.kind != kind:
            raise TypeError(f"{cls!r} has no valid MANIFEST for kind '{kind}'")
        ok, why = is_compatible(m, self._host)
        if ok and self._allow is not None and m.name not in self._allow:
            ok, why = False, "not in allow-list"
        if not ok:
            log.warning("rejected plugin %s: %s", m.name, why)
            self.rejected.append((m.name, why))
            return False
        if (kind, m.name) in self._items:
            raise ValueError(f"duplicate plugin {kind}:{m.name}")
        self._items[(kind, m.name)] = cls
        return True

    def discover(self, kind: str) -> None:
        for ep in metadata.entry_points(group=GROUPS[kind]):
            try:
                cls = ep.load()
            except Exception as exc:          # one broken plugin must not take down the host
                log.exception("failed to import plugin %s", ep.name)
                self.rejected.append((ep.name, f"import failed: {exc}"))
                continue
            self.register(kind, cls)

    def create(self, kind: str, name: str, **kwargs):
        try:
            cls = self._items[(kind, name)]
        except KeyError:
            raise LookupError(f"no plugin {kind}:{name}") from None
        return cls(**kwargs)

    def names(self, kind: str) -> list[str]:
        return sorted(n for k, n in self._items if k == kind)
```

The compatibility rule is: a plugin built against minimum API $(a_{major}, a_{minor})$ loads on a host offering $(h_{major}, h_{minor})$ only when

$$a_{major} = h_{major} \quad \text{and} \quad a_{minor} \le h_{minor}$$

Packaging declares the plugin to the host with an entry point:

```toml
# pyproject.toml of the plugin package
[project]
name = "robotcell-ur"
version = "1.0.0"
dependencies = ["ur_rtde"]

[project.entry-points."robotcell.drivers"]
ur_rtde = "robotcell_ur.driver:UrDriver"

[project.entry-points."robotcell.postprocessors"]
urscript = "robotcell_ur.postproc:UrScriptEmitter"
```

#### Plugin Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Discovered
    Discovered --> Rejected: incompatible API, not allow-listed, or import failure
    Discovered --> Verified: signature and compatibility checks pass
    Verified --> Loaded
    Loaded --> Initialized: configure
    Initialized --> Active: activate
    Active --> Degraded: health check failing
    Degraded --> Active: recovered
    Degraded --> Stopped: deactivate
    Active --> Stopped: deactivate
    Stopped --> Initialized: reconfigure
    Stopped --> [*]
    Rejected --> [*]
```

The lifecycle mirrors the managed-node pattern used in ROS 2 (unconfigured, inactive, active, finalized). Configuration and activation are separate steps so hardware connections open only after validation.

#### C++ Plugins with `pluginlib` and `ros2_control`

Hardware drivers in ROS 2 are commonly delivered as `ros2_control` system-interface plugins:

```cpp
// my_robot_hw/src/my_robot_system.cpp
#include "hardware_interface/system_interface.hpp"
#include "pluginlib/class_list_macros.hpp"

namespace my_robot_hw {
class MyRobotSystem : public hardware_interface::SystemInterface {
  // on_init, on_configure, on_activate, read, write, export_state_interfaces, ...
};
}  // namespace my_robot_hw

PLUGINLIB_EXPORT_CLASS(my_robot_hw::MyRobotSystem, hardware_interface::SystemInterface)
```

```xml
<!-- my_robot_hw/plugins.xml -->
<library path="my_robot_hw">
  <class name="my_robot_hw/MyRobotSystem"
         type="my_robot_hw::MyRobotSystem"
         base_class_type="hardware_interface::SystemInterface">
    <description>ros2_control system interface for MyRobot.</description>
  </class>
</library>
```

```xml
<!-- robot description: select the plugin by name; vendor details stay in parameters -->
<ros2_control name="MyRobot" type="system">
  <hardware>
    <plugin>my_robot_hw/MyRobotSystem</plugin>
    <param name="robot_ip">192.168.0.10</param>
  </hardware>
  <joint name="joint_1">
    <command_interface name="position"/>
    <state_interface name="position"/>
  </joint>
</ros2_control>
```

The CMake file registers the description with `pluginlib_export_plugin_description_file(hardware_interface plugins.xml)`. Swapping vendors then changes the `<plugin>` name and parameters, while controllers and planners are unchanged.

#### Out-of-Process Plugins (gRPC)

Isolating a driver in its own process protects the host from crashes and dependency conflicts, and permits any implementation language. The contract is a schema, which also provides versioned evolution through field numbers:

```proto
syntax = "proto3";
package robotcell.v1;

service RobotDriver {
  rpc GetInfo     (Empty)             returns (RobotInfo);
  rpc GetState    (Empty)             returns (StateReply);
  rpc MoveLinear  (MoveLinearRequest) returns (MoveReply);
  rpc MoveJoint   (MoveJointRequest)  returns (MoveReply);
  rpc SetOutput   (SetOutputRequest)  returns (MoveReply);
  rpc StreamState (Empty)             returns (stream StateReply);
  rpc Stop        (Empty)             returns (Empty);
}

message Empty {}
message Pose  { double x = 1; double y = 2; double z = 3;
                double qw = 4; double qx = 5; double qy = 6; double qz = 7; string frame = 8; }
message MoveLinearRequest { Pose target = 1; double speed = 2; double accel = 3; double blend = 4; }
message MoveJointRequest  { repeated double q = 1; double speed = 2; double accel = 3; }
message SetOutputRequest  { int32 channel = 1; bool value = 2; }
message MoveReply { bool ok = 1; string error_class = 2; string vendor_code = 3; string message = 4; }
message StateReply { string state = 1; Pose tcp = 2; repeated double q = 3; }
message RobotInfo { string vendor = 1; string model = 2; int32 dof = 3; repeated string capabilities = 4; }
```

**Key Points**

- Choose the isolation level by consequence: in-process for fast, trusted, well-tested adapters, out-of-process for third-party code, unstable SDKs, or anything that could block or crash.
- Plugin loading must **fail closed per plugin**: a broken or incompatible plugin is rejected and logged, and the host and the other plugins continue.
- Declare requirements in a manifest and validate them at load time. Discovering at runtime in the middle of a cycle that a plugin lacks a capability is a late and expensive failure.

### Skill Plugins

A skill is a parameterized task primitive that uses only the canonical API, so it runs on any robot with the required capabilities.

```python
# robotcell/skills.py
from __future__ import annotations

import time
from abc import ABC, abstractmethod
from dataclasses import replace

from robotcell.api import Capability, Pose, RobotDriver
from robotcell.plugins import PluginManifest


class Skill(ABC):
    MANIFEST: PluginManifest

    @abstractmethod
    def check(self, robot: RobotDriver) -> list[str]:
        """Return a list of unmet preconditions (empty means ready)."""

    @abstractmethod
    def execute(self, robot: RobotDriver, **params) -> None: ...


class PickVertical(Skill):
    MANIFEST = PluginManifest(
        name="pick_vertical", kind="skills", api_min=(1, 0),
        requires=frozenset({"MOVE_LINEAR", "DIGITAL_IO"}))

    def check(self, robot):
        needed = (Capability.MOVE_LINEAR, Capability.DIGITAL_IO)
        return [f"missing capability {c.name}" for c in needed
                if c not in robot.info.capabilities]

    def execute(self, robot, *, target: Pose, approach: float = 0.10, speed: float = 0.15,
                accel: float = 0.5, gripper_do: int = 0, settle_s: float = 0.3):
        above = replace(target, z=target.z + approach)
        robot.move_linear(above, speed, accel)            # approach from above
        robot.move_linear(target, speed / 2.0, accel)     # slower final descent
        robot.set_digital_output(gripper_do, True)        # close gripper
        time.sleep(settle_s)                              # let the grip settle
        robot.move_linear(above, speed, accel)            # retreat
```

**Key Points**

- Skills should declare their required capabilities in the manifest, and the orchestrator should call `check()` before any motion, so unsupported combinations fail at planning time.
- Skills own the process meaning (approach direction, settle time), not the vendor details. Process parameters should come from versioned recipes, not constants inside the skill.
- A skill must handle error classes (`SafetyStopError`, `MotionRejected`, `CommunicationError`) by leaving the cell in a defined state and reporting upward. Recovery policy belongs to the orchestrator.

### Capability Profiles and Configuration

Which plugin serves which robot, and with which cell-specific limits, is configuration, not code:

```yaml
# cell_robots.yaml
robots:
  - id: R1
    plugin: ur_rtde
    params: {host: 192.168.0.10, model: ur10e}
    postprocessor: urscript
    limits:                       # cell-level restrictions, tighter than the robot's own
      max_tcp_speed: 0.5
      max_tcp_accel: 2.0
      max_joint_speed: 1.5
      max_joint_accel: 4.0
      workspace_min: [-0.6, -0.6, 0.02]
      workspace_max: [ 0.6,  0.6, 0.80]
    io:
      gripper: {kind: do, channel: 0}
  - id: R2
    plugin: abb_rws
    params: {host: 192.168.0.20, task: T_ROB1}
    postprocessor: rapid
    profile:
      do_names: {0: do_gripper}
      tool: tGripperA
    limits:
      max_tcp_speed: 0.5
      max_tcp_accel: 2.0
      max_joint_speed: 1.5
      max_joint_accel: 4.0
      workspace_min: [-0.7, -0.7, 0.00]
      workspace_max: [ 0.7,  0.7, 0.90]
```

Configuration limits narrow what the canonical layer accepts. They do not replace the safety configuration stored in the controller or safety PLC, and they should be reviewed whenever that safety configuration changes.

### Startup Negotiation

At startup the host discovers plugins, verifies compatibility, connects drivers, reads capabilities, and only then accepts plans.

```mermaid
sequenceDiagram
    participant App as Application
    participant Reg as Plugin Registry
    participant Drv as Driver plugin
    participant Ctl as Vendor Controller
    App->>Reg: discover(drivers)
    Reg->>Reg: check manifest, API version, allow-list
    App->>Reg: create(drivers, name, params)
    Reg-->>App: driver instance
    App->>Drv: connect()
    Drv->>Ctl: open vendor interfaces
    Ctl-->>Drv: firmware, mode, safety status
    Drv-->>App: info (capabilities, limits)
    App->>App: skill.check(driver)
    alt Preconditions unmet
        App->>App: Refuse plan before any motion
    else Preconditions met
        App->>Drv: move_linear(target, speed, accel)
        Drv->>Ctl: vendor command
        Ctl-->>Drv: done or fault
        Drv-->>App: return or normalized RobotError
    end
```

### Escape Hatches for Vendor-Specific Features

A canonical interface that covers only the common subset will block valuable vendor features (specialized welding, vendor force-control options). A controlled escape hatch avoids both extremes:

```python
from typing import Protocol, Any


class VendorExtension(Protocol):
    namespace: str                      # for example "ur", "abb", "kuka"
    def call(self, op: str, **kwargs: Any) -> Any: ...
```

Rules for escape hatches:

- Expose them through a namespaced registry (`robot.extension("abb")`), so vendor-specific code is greppable and obvious in review.
- Keep an operation allow-list per extension, validated against the cell's change-control record.
- Never let an extension bypass the canonical validation of motion limits. Extensions that move the robot must go through the same checks.
- Treat each extension use as a portability debt, and track it so a later migration knows what is not portable.

### Testing and Conformance

#### Contract Tests Shared by All Drivers

One test suite, parameterized over every driver (simulator, vendor emulator, and hardware-in-the-loop where available), is what makes the "vendor-agnostic" claim verifiable.

```python
# tests/test_driver_contract.py
import pytest
from robotcell.api import *
from robotcell.drivers.sim import SimDriver

DRIVERS = [SimDriver]      # add vendor drivers backed by a vendor emulator fixture in CI


@pytest.fixture(params=DRIVERS)
def robot(request):
    r = request.param()
    r.connect()
    yield r
    r.disconnect()


def test_info_is_consistent(robot):
    assert robot.info.dof == len(robot.joint_positions())
    assert robot.info.limits.max_tcp_speed > 0


def test_rejects_target_outside_workspace(robot):
    far = Pose(robot.info.limits.workspace_max[0] + 0.5, 0.0, 0.3, 0.0, 1.0, 0.0, 0.0)
    with pytest.raises(MotionRejected):
        robot.move_linear(far, 0.1, 0.5)


def test_rejects_excess_speed(robot):
    with pytest.raises(MotionRejected):
        robot.move_linear(robot.tcp_pose(), robot.info.limits.max_tcp_speed * 2, 0.5)


def test_blend_is_capability_gated(robot):
    if Capability.BLENDING in robot.info.capabilities:
        pytest.skip("driver supports blending")
    with pytest.raises(NotSupported):
        robot.move_linear(robot.tcp_pose(), 0.1, 0.5, blend=0.01)


def test_refuses_motion_in_protective_stop(robot):
    if not hasattr(robot, "inject_protective_stop"):
        pytest.skip("no fault-injection hook for this driver")
    robot.inject_protective_stop()
    with pytest.raises(SafetyStopError):
        robot.move_linear(robot.tcp_pose(), 0.1, 0.5)
```

#### Conversion and Emitter Tests

```python
# tests/test_rotations.py
import math, random
from robotcell.rotations import quat_to_rotvec, rotvec_to_quat


def _rand_unit_quat(rng):
    v = [rng.gauss(0, 1) for _ in range(4)]
    n = math.sqrt(sum(c * c for c in v))
    return tuple(c / n for c in v)


def test_rotvec_roundtrip():
    rng = random.Random(7)
    for _ in range(1000):
        q = _rand_unit_quat(rng)
        q2 = rotvec_to_quat(*quat_to_rotvec(*q))
        same = all(abs(a - b) < 1e-9 for a, b in zip(q, q2))
        flipped = all(abs(a + b) < 1e-9 for a, b in zip(q, q2))     # q and -q are the same rotation
        assert same or flipped
```

```python
# tests/test_postproc_golden.py
from pathlib import Path
from robotcell.postproc import emit_urscript, Profile
from tests.programs import PROG


def test_urscript_matches_golden():
    code, _ = emit_urscript(PROG, Profile())
    assert code == Path("tests/golden/cell_program.script").read_text()
```

#### Test Levels

| Level | What it verifies | Tools |
| --- | --- | --- |
| Unit | Converters, snapping rules, manifest compatibility | `pytest`, property-based tests |
| Contract | Every driver obeys the canonical semantics | Shared parameterized suite |
| Golden file | Post-processor output is stable and reviewable | Stored expected outputs |
| Vendor emulator | Generated programs and drivers against offline controller software | Vendor simulators |
| Hardware-in-the-loop | Real controller behavior, timing, fault reactions | Test cell |
| Fault injection | Dropped connections, delayed replies, protective stop, malformed responses | Test doubles, network emulation |

**Key Points**

- Emulators approximate real controllers. They do not reproduce real stopping distances, latencies, or contact behavior, so a hardware test pass is still required before production.
- Run the contract suite in CI for every plugin release and every vendor firmware update the plant intends to adopt.

### Safety Boundary

**Safety functions** (emergency stop, protective stop, speed and separation monitoring, safe zones, enabling devices) are implemented in certified controller functions or a safety PLC, typically evaluated against ISO 13849-1 performance levels derived from a risk assessment.

- The canonical layer's limit checks are early rejection and defense in depth, not safety functions.
- A plugin must never be the only barrier against a hazardous motion. If disabling or crashing the plugin removes the protection, it was a safety function implemented in the wrong place.
- Treat reading safety state (for example "protective stop active") as a normalized, read-only signal. Writing or modifying the controller's safety configuration should not be part of the generic canonical API.
- Changing a plugin that affects motion semantics (units, speed snapping, frame handling) can change real-world behavior, so route it through the cell's change-control and re-validation process.

### Security and Supply Chain

Plugins execute with the host's authority and often with network access to controllers, so they widen the attack surface.

| Control | Practice |
| --- | --- |
| Provenance | Install plugins from a controlled internal index, pin versions and hashes, produce a software bill of materials |
| Signing and allow-listing | Verify signatures where supported and load only allow-listed plugin names (as in the registry above) |
| Least privilege | Give each plugin only the network reach and credentials it needs, ideally separate processes or containers |
| Secrets handling | Controller credentials come from a secrets manager at runtime, never from plugin source or manifests |
| Network segmentation | Keep controller networks isolated from corporate IT, and expose only required ports (IEC 62443 zone and conduit thinking) |
| Audit | Log which plugin and version handled each command, and who changed plugin configuration |
| Update discipline | Test plugin and vendor-firmware updates in simulation and a test cell before production rollout |

### Versioning and Compatibility

| Artifact | Versioning rule |
| --- | --- |
| Canonical API | Semantic versioning. Additive changes bump minor, breaking changes bump major. Provide a deprecation window across at least one minor release |
| Plugin manifest | Declares minimum API as `(major, minor)` and required capabilities |
| IR and gRPC schemas | Never reuse field numbers or change meaning. Add optional fields with safe defaults |
| Post-processor output | Version the emitter, and record emitter version and profile in the generated program header or deployment record |
| Vendor firmware compatibility | Maintain a compatibility matrix: plugin version, controller software version, tested date |

**Key Points**

- Prefer **feature detection through capabilities** over version comparison in application code. "Does this robot support blending?" survives firmware changes better than "is the version at least X?".
- Record exactly which plugin versions and emitter versions produced the running cell programs, because a change in either can alter robot behavior.

### Observability

Instrument at the canonical boundary, where every robot looks the same:

- **Structured logs** per call: robot ID, plugin name and version, operation, parameters (after units normalization), duration, outcome, error class, and raw vendor code.
- **Metrics:** call latency distribution, error counts per class, reconnect counts, heartbeat jitter, speed-snap warning counts.
- **Traces:** one correlation ID per job propagated through skills, canonical calls, and adapter operations, so a failure traces from the recipe to the vendor message.
- **Plugin health:** the lifecycle state, last successful call, and degraded reasons feed the cell's diagnostics.

### Migration Strategy

1. **Inventory:** list robots, controller versions, languages, interfaces, and the cell applications that depend on them.
2. **Start with state and I/O:** a read-only adapter (state, pose, faults) is low risk and delivers value immediately in monitoring.
3. **Add command paths gradually:** introduce motion commands per cell, starting with simple, well-tested skills.
4. **Wrap legacy programs:** treat existing native programs as black-box skills ("run program X") invoked through the canonical API, then migrate them to the IR over time.
5. **Contract-test every adapter** against the same suite before it controls production hardware.
6. **Measure:** track cell changeover time, integration effort per new robot, and defect rates, and use these figures to decide whether further abstraction is worth its cost.

**When abstraction is not worth it:** a single-vendor plant with stable programs and no change planned, or applications that depend on deep vendor-specific process packages, may be better served by thin, well-documented vendor code plus clean interfaces at the PLC or MES boundary.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Lowest-common-denominator interface | Valuable vendor capabilities are inaccessible | Capability negotiation plus governed escape hatches |
| Leaky abstraction (vendor concepts in L3 and above) | Portability illusion | Dependency rule: skills import only the canonical API, enforced in review and linting |
| Silent unit or convention mistakes | Wrong motion, possibly damaging | Single internal convention, converter tests, golden files |
| Silently exceeding requested speed or blend after snapping | Behavior differs from the plan | Snap conservatively and emit a warning |
| Safety logic in a plugin | Invalid safety claim, hazard if the plugin fails | Keep safety functions in certified controller or safety PLC functions |
| Unversioned plugin contracts | Breakage on update | Semantic versioning, manifest compatibility checks |
| Unbounded blocking calls | Orchestrator hangs on lost connection | Timeouts, heartbeats, normalized `CommunicationError` |
| In-process third-party plugins | Host crash from a plugin bug | Out-of-process isolation for untrusted or unstable code |
| Hidden vendor-specific code via raw script passthrough | Unreviewed, unportable behavior | Namespaced, allow-listed extensions with usage tracking |
| Emulator-only validation | Real timing and stopping behavior missed | Hardware tests and measured values before acceptance |
| Generated programs not versioned with their generator | Unreproducible behavior | Store emitter version, profile, and hashes with each deployment |

### Deployment Checklist

- [ ] Canonical API, units, orientation, and frame conventions documented and versioned
- [ ] Each plugin has a manifest with API version and required capabilities
- [ ] Registry loads plugins fail-closed with allow-list and compatibility checks
- [ ] Shared driver contract suite passes for every adapter, including fault injection
- [ ] Post-processors covered by golden-file tests and checked in the vendor's simulator
- [ ] Speed, blend, and I/O mappings per vendor reviewed, with snapping warnings surfaced
- [ ] Cell-level limits configured, and independent safety configuration validated on the controller or safety PLC
- [ ] Plugins sourced from a controlled index with pinned versions, hashes, and an SBOM
- [ ] Credentials stored in a secrets manager, network segmented, remote access defined
- [ ] Structured logging, metrics, and correlation IDs enabled across the canonical boundary
- [ ] Vendor-firmware compatibility matrix maintained, with updates tested before rollout
- [ ] Escape-hatch usage inventoried and approved through change control
- [ ] Recovery procedures defined for communication loss, plugin failure, and protective stop

**Conclusion**

Vendor-agnostic programming layers separate what a cell does (skills, recipes, orchestration) from how each manufacturer's controller is told to do it (drivers, post-processors, interface quirks). The approach rests on a small, stable canonical model with SI units, quaternions, explicit frames, declared capabilities, and a normalized error taxonomy. Plugins carry the vendor-specific work behind versioned manifests and shared conformance tests. The abstraction must stay honest, so it exposes capabilities and governed escape hatches rather than pretending all robots are identical. Safety functions stay in certified controller or safety PLC functions, independent of every plugin. Teams that measure portability through contract tests, golden files, and hardware validation, and that control the plugin supply chain, get faster integration of new robots without trading away predictability. Controller behavior, interface names, and standard editions vary by vendor and release, so verify details against vendor documentation and the standards applicable to each deployment.

**Related Topics**

- Canonical data models and units handling for robotics (frames, transforms, quaternions)
- ROS 2 `ros2_control` hardware interfaces and MoveIt 2 integration
- OPC UA Robotics companion specification and information model design
- PLCopen Motion Control function blocks and IEC 61131-3 object-oriented interfaces
- Offline programming, post-processor development, and virtual commissioning
- Real-time streaming interfaces: RTDE, EGM, RSI, FRI, FCI and their timing requirements
- Skill-based engineering and behavior trees for task orchestration
- Collaborative Robot Application Development
- Multi Robot Cell Coordination
- Robot Cell Commissioning and Handover
- Plugin security, software bills of materials, and IEC 62443 for OT software
- Contract testing and hardware-in-the-loop strategies for automation software