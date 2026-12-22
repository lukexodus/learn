## External Control Interfaces (RSI, EGM, RTDE, FRI, Stream Motion)


### Overview

An **external control interface** lets a program running outside the robot controller (a PC, an industrial computer, or a sensor processor) exchange data with the controller's real-time core and, in many cases, influence the motion cycle by cycle. Vendor robot languages normally issue motion *requests* to a trajectory planner. External control interfaces instead open a *periodic data channel* into that machinery.

Terms used throughout:

- **Interpolation cycle (IPO cycle):** the fixed period $T_s$ at which the controller computes the next commanded pose or joint position.
- **Setpoint:** the commanded position, velocity, or torque the controller applies for one cycle.
- **Correction (overlay):** an offset added on top of a programmed path, rather than a replacement for it.
- **Tool center point (TCP):** the reference point on the tool whose pose the controller plans motion for.
- **Frame:** a coordinate system in which poses are expressed (base, tool, or work object).

The five interfaces covered here:

| Interface | Vendor and platform | Primary purpose |
| --- | --- | --- |
| RSI (Robot Sensor Interface) | KUKA KRC4/KRC5 with KUKA System Software | Cyclic data exchange and path or axis correction from an external sensor system |
| EGM (Externally Guided Motion) | ABB IRC5 and OmniCore (RobotWare) | Streamed joint or pose targets, path correction, and position streaming |
| RTDE (Real-Time Data Exchange) | Universal Robots CB-series and e-Series | Synchronous state streaming and register-based input; motion is executed by a URScript program |
| FRI (Fast Robot Interface) | KUKA LBR iiwa (Sunrise OS) | Monitoring and overlaid position, wrench, or torque commands at up to kHz rates |
| Stream Motion | FANUC R-30iB Plus (option J519) | Streamed joint targets from an external host |

**Key Points**

- Most of these interfaces are **controller-clocked**: the controller sends a state message every cycle, and the external application must answer before a deadline. UR's RTDE is the main exception, because input registers are written asynchronously by the host.
- The external application is a **real-time participant**, so latency, jitter, and packet loss become control-system properties, not just networking concerns.
- These interfaces are **not safety functions**. Safety-rated limits and monitoring stay in the controller's safety configuration, and an external stream cannot override them.
- Option packages, protocol revisions, ports, field names, and cycle times vary by software version. Confirm every detail against the manual for the installed release.

### Taxonomy of External Control

| Coupling level | What the external system does | Typical rate | Examples |
| --- | --- | --- | --- |
| Job / event level | Selects programs, sets flags, exchanges handshake bits | 10 to 1000 ms, event-driven | PLC handshakes, sockets, fieldbus |
| Monitoring only | Receives pose, I/O, and status, with no influence on motion | Controller cycle | EGM position streaming, RTDE outputs, FRI monitoring mode |
| Path correction (overlay) | Adds offsets to a programmed path | Controller cycle | RSI corrections, EGM path correction, FRI overlays |
| Setpoint streaming | Supplies the full position or velocity target each cycle | Controller cycle | EGM guidance, UR `servoj` fed by registers, FANUC Stream Motion |
| Torque / force level | Supplies joint torques or a Cartesian wrench | Typically 1 to 5 ms | FRI torque and wrench modes |

Correction interfaces are the safest starting point, because the robot still follows a programmed path and the external system only perturbs it. Full setpoint streaming gives the external system complete authority over the motion and moves safety responsibility to the application design.

### Architecture and Interface Landscape

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="780" height="340" font-family="sans-serif">
<rect x="0" y="0" width="780" height="340" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">External Control Architecture (svg_diagram)</text>
<rect x="20" y="45" width="210" height="250" rx="8" fill="#e8f0fe" stroke="#334455" />
<text x="125" y="65" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">External application</text>
<rect x="35" y="80" width="180" height="48" rx="6" fill="#ffffff" stroke="#334455" />
<text x="125" y="108" text-anchor="middle" font-size="11" fill="#111111">Sensor / planner logic</text>
<rect x="35" y="145" width="180" height="48" rx="6" fill="#ffffff" stroke="#334455" />
<text x="125" y="173" text-anchor="middle" font-size="11" fill="#111111">Setpoint governor</text>
<rect x="35" y="210" width="180" height="48" rx="6" fill="#ffffff" stroke="#334455" />
<text x="125" y="238" text-anchor="middle" font-size="11" fill="#111111">Watchdog and logging</text>
<rect x="550" y="45" width="210" height="250" rx="8" fill="#e6f4ea" stroke="#335544" />
<text x="655" y="65" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Robot controller</text>
<rect x="565" y="80" width="180" height="48" rx="6" fill="#ffffff" stroke="#335544" />
<text x="655" y="108" text-anchor="middle" font-size="11" fill="#111111">Interface task</text>
<rect x="565" y="145" width="180" height="48" rx="6" fill="#ffffff" stroke="#335544" />
<text x="655" y="173" text-anchor="middle" font-size="11" fill="#111111">Interpolator (IPO)</text>
<rect x="565" y="210" width="180" height="48" rx="6" fill="#ffffff" stroke="#335544" />
<text x="655" y="238" text-anchor="middle" font-size="11" fill="#111111">Servo and drives</text>
<line x1="232" y1="95" x2="548" y2="95" stroke="#333333" stroke-width="1.5" marker-start="url(#arrowEC)" marker-end="url(#arrowEC)" />
<text x="390" y="89" text-anchor="middle" font-size="10" fill="#111111">RSI: UDP, XML</text>
<line x1="232" y1="140" x2="548" y2="140" stroke="#333333" stroke-width="1.5" marker-start="url(#arrowEC)" marker-end="url(#arrowEC)" />
<text x="390" y="134" text-anchor="middle" font-size="10" fill="#111111">EGM: UDP, Protobuf</text>
<line x1="232" y1="185" x2="548" y2="185" stroke="#333333" stroke-width="1.5" marker-start="url(#arrowEC)" marker-end="url(#arrowEC)" />
<text x="390" y="179" text-anchor="middle" font-size="10" fill="#111111">RTDE: TCP, binary registers</text>
<line x1="232" y1="230" x2="548" y2="230" stroke="#333333" stroke-width="1.5" marker-start="url(#arrowEC)" marker-end="url(#arrowEC)" />
<text x="390" y="224" text-anchor="middle" font-size="10" fill="#111111">FRI: UDP, Protobuf</text>
<line x1="232" y1="275" x2="548" y2="275" stroke="#333333" stroke-width="1.5" marker-start="url(#arrowEC)" marker-end="url(#arrowEC)" />
<text x="390" y="269" text-anchor="middle" font-size="10" fill="#111111">Stream Motion: UDP, binary</text>

<text x="390" y="322" text-anchor="middle" font-size="10" fill="`#444444`">Conceptual. Which side is client or server, and who clocks the loop, differs by interface.</text>

</svg>

#### Comparison

| Property | RSI | EGM | RTDE | FRI | Stream Motion |
| --- | --- | --- | --- | --- | --- |
| Controller family | KRC4, KRC5 [version dependent] | IRC5, OmniCore | CB3, e-Series | Sunrise-based LBR iiwa | R-30iB Plus [Unverified: older generations] |
| Transport | UDP | UDP | TCP | UDP | UDP |
| Encoding | XML, user-defined tags | Protocol Buffers | Binary, big-endian | Protocol Buffers (nanopb) | Vendor binary [Unverified layout] |
| Cycle | 12 ms standard; 4 ms in some versions [version dependent] | Multiples of 4 ms, 250 Hz maximum [version dependent] | Up to 125 Hz (CB3), up to 500 Hz (e-Series) | 1 to 100 ms send period | Interpolation period, commonly cited as 8 ms [Unverified] |
| Clocking | Controller | Controller | Controller for outputs, host for inputs | Controller | Controller [Unverified] |
| Commanded quantity | Cartesian or axis corrections | Joint, pose, path correction | Registers read by a script | Joint position, wrench, torque overlays | Joint targets [Unverified] |
| Licensing | Technology package | Optional RobotWare feature | Included in the controller software | Technology package | Optional controller feature (J519) |
| Time sync token | `IPOC` counter | Sequence number and timestamp | Controller `timestamp` field | Timestamps in messages | Sequence number [Unverified] |

#### Vendor Units and Conventions

| Interface | Linear | Angular | Orientation |
| --- | --- | --- | --- |
| RSI | mm | degrees | Euler `A, B, C` |
| EGM | mm | degrees (joints) | Quaternion or Euler, per message field [verify] |
| RTDE / URScript | m | radians | Rotation vector |
| FRI | m (SDK) [verify] | radians (SDK) | Joint-space focus |
| Stream Motion | mm [Unverified] | degrees [Unverified] | Joint-space focus |

Unit mismatches between the application and the interface are among the most common commissioning faults. Centralize conversions in one module.

### Control Loop Timing

#### Clocking Models

- **Controller-clocked request/response:** every cycle the controller sends a state message and expects a reply before a cutoff. The external application is *slaved* to the controller clock. RSI, EGM, FRI, and Stream Motion work this way.
- **Host-clocked setpoint stream:** the host writes values into controller-visible registers at its own rate, and a controller-side program samples them. This is sample-and-hold, so freshness needs explicit watchdogs. UR's RTDE input registers work this way.

```mermaid
sequenceDiagram
    participant IPO as Controller interpolator
    participant NET as Network
    participant APP as External application
    IPO->>NET: State message k, cycle start
    NET->>APP: Deliver state k
    APP->>APP: Compute and limit setpoint k
    APP->>NET: Setpoint message k
    NET->>IPO: Deliver before the cutoff
    IPO->>IPO: Apply setpoint in a later cycle
    Note over IPO,APP: A late reply is held, extrapolated, or faulted, depending on the vendor
```

#### Latency Budget

The round-trip time seen by the controller is:

$$t_{rt} = t_{tx} + t_{proc} + t_{rx}$$

The reply must arrive before a deadline $D$ that is shorter than the period $T_s$:

$$t_{rt} \le D = T_s - t_{guard}$$

Under an assumed Gaussian latency distribution with mean $\mu$ and standard deviation $\sigma$, the per-cycle miss probability is:

$$P_{miss} = \tfrac{1}{2}\operatorname{erfc}\!\left(\frac{D-\mu}{\sigma\sqrt{2}}\right)$$

Worked example: $T_s = 4$ ms, $t_{guard} = 1$ ms, so $D = 3$ ms. With $\mu = 1.0$ ms and $\sigma = 0.3$ ms, $z = (3-1)/0.3 \approx 6.7$, giving $P_{miss} \approx 1.3\times10^{-11}$ per cycle. At 250 cycles per second that is roughly one miss per decade.

Real latency distributions are **heavy-tailed**. Scheduler preemption, garbage collection, interrupt coalescing, and network queuing produce occasional large excursions that a Gaussian model does not capture [Inference]. Measure the tail directly (see the harness below) rather than trusting the Gaussian estimate.

#### Effect of Delay on Closed-Loop Control

If the external application closes a loop (visual servoing, force control), the added delay $\tau$ reduces phase margin at the loop crossover frequency $\omega_c$:

$$\Delta\phi = \omega_c\,\tau$$

For a 5 Hz crossover ($\omega_c \approx 31.4$ rad/s) and $\tau = 10$ ms, $\Delta\phi \approx 0.31$ rad, about $18^{\circ}$. A reply sent in cycle $k$ is typically applied no earlier than cycle $k+1$, so a first approximation is $\tau \approx T_s + t_{proc}$ [Inference].

#### Cycle Time and Path Resolution

Per-cycle step length for a Cartesian speed $v$ is:

$$\Delta s = v\,T_s$$

At 250 mm/s, a 4 ms cycle gives 1 mm per step, while a 12 ms cycle gives 3 mm. A host that updates at period $T_h$ larger than the controller period $T_c$ produces a staircase unless the controller interpolates, with an average added delay of about $T_h/2$.

### KUKA RSI

#### Concept

KUKA.RobotSensorInterface (RSI) lets a sensor system or external computer exchange data with a *signal-processing graph* running inside the robot controller. The graph is built from function blocks (RSI objects) and executed every cycle.

- **RSI context:** a graph definition stored as files on the controller (commonly `.rsi`, `.rsi.xml`, and a `.rsi.diagram` produced by the *RSI Visual* editor) [verify names and paths for the installed version].
- **ETHERNET object:** UDP/XML communication with the external system. A separate configuration file lists the remote IP address and port and defines which tags are sent and received.
- **POSCORR / AXISCORR objects:** apply Cartesian or axis corrections to the motion, with configurable limits.
- **Other objects:** sources, sinks, filters, mappings, and I/O access.

The robot controller sends a message containing an `IPOC` time-stamp counter each cycle. The external system must **echo the same `IPOC` value** in its reply. A reply with a missing or stale `IPOC` is rejected or causes a fault [version dependent].

Cycle time is 12 ms in the standard configuration. Some RSI versions on KRC4 offer a 4 ms mode [version dependent]. The physical Ethernet interface used for RSI traffic depends on controller configuration [consult manual].

#### Message Pattern

Controller to external system (tag names and contents are defined by the RSI configuration):

```xml
<Rob Type="KUKA">
  <RIst X="500.0" Y="0.0" Z="400.0" A="0.0" B="90.0" C="0.0"/>
  <RSol X="500.0" Y="0.0" Z="400.0" A="0.0" B="90.0" C="0.0"/>
  <Delay D="0"/>
  <IPOC>123456789</IPOC>
</Rob>
```

External system to controller:

```xml
<Sen Type="ImFree">
  <EStr>OK</EStr>
  <RKorr X="0.0100" Y="0.0000" Z="0.0000" A="0.0000" B="0.0000" C="0.0000"/>
  <IPOC>123456789</IPOC>
</Sen>
```

`RIst` is the actual pose and `RSol` the commanded pose in the common sample configuration. `RKorr` carries the correction.

**Absolute versus incremental semantics.** Whether a received correction is an offset from the programmed path or an increment per cycle depends on the object configuration and the `RSI_ON` mode [verify]. Misreading this produces runaway motion, so test with tiny values and low override first.

#### KRL Side

The following sketch shows the general sequence. Function names follow the RSI 3.x/4.x style. Signatures, constants, and the `RSI_ON` mode argument differ by RSI version [Unverified: confirm against the installed manual].

```krl
DEF RsiDemo( )
  DECL INT ret
  DECL INT hRsi
  INI
  PTP HOME Vel=20% DEFAULT

  ret = RSI_CREATE("RSI_EthernetDemo", hRsi, TRUE)   ; load the RSI context (name is illustrative)
  IF ret <> RSIOK THEN
    HALT
  ENDIF
  ret = RSI_ON(#RELATIVE)                            ; mode argument: verify for the installed version
  ret = RSI_MOVECORR()                               ; motion state in which corrections are applied
  ; ... correction active until the session ends or a fault occurs ...
  ret = RSI_OFF()
  ret = RSI_RELEASE(hRsi)
END
```

#### External Server Sketch

**Example**

```python
import socket
import xml.etree.ElementTree as ET

MAX_CORR_MM = 5.0        # application-side clamp; the controller enforces its own limits as well
STEP_MM = 0.01           # per-cycle ramp for a slow test motion

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
sock.bind(("0.0.0.0", 6008))       # must match PORT in the RSI Ethernet configuration
sock.settimeout(1.0)

dx, direction = 0.0, 1
while True:
    try:
        data, peer = sock.recvfrom(2048)
    except socket.timeout:
        continue
    try:
        ipoc = ET.fromstring(data).findtext("IPOC")
    except ET.ParseError:
        continue                    # drop malformed datagrams
    if ipoc is None:
        continue

    dx += direction * STEP_MM
    if abs(dx) >= MAX_CORR_MM:
        direction = -direction
        dx = max(-MAX_CORR_MM, min(MAX_CORR_MM, dx))

    reply = (f'<Sen Type="ImFree"><EStr>OK</EStr>'
             f'<RKorr X="{dx:.4f}" Y="0.0000" Z="0.0000" A="0.0000" B="0.0000" C="0.0000"/>'
             f'<IPOC>{ipoc}</IPOC></Sen>')
    sock.sendto(reply.encode("ascii"), peer)
```

This triangle-wave test moves the TCP slowly in X. Python is adequate for a bench test at 12 ms. A 4 ms loop should use a compiled language and the host tuning described later.

**Key Points**

- Echo `IPOC` exactly. Never cache or reuse an old value.
- Clamp corrections in the application, and also configure correction limits inside the RSI context.
- RSI corrections ride on a robot program that is *executing a motion*, so program state matters for start, stop, and recovery.
- KUKA's Ethernet KRL Interface (EKI) is a separate, non-real-time XML-over-TCP/UDP mechanism and is not a substitute for RSI [option dependent].

### ABB EGM

#### Concept

Externally Guided Motion (EGM) is an optional RobotWare function for IRC5 and OmniCore. The external system exchanges **UDP datagrams encoded as Google Protocol Buffers** with the controller. The controller acts as the UDP client (it sends feedback first), and the external system acts as the UDP server (it replies with targets).

| EGM mode | RAPID entry | What the external system sends |
| --- | --- | --- |
| Joint guidance | `EGMActJoint`, `EGMRunJoint` | Joint targets |
| Pose guidance | `EGMActPose`, `EGMRunPose` | Cartesian pose targets |
| Path correction | `EGMActMove`, `EGMMoveL`, `EGMMoveC` | Offsets relative to a RAPID-programmed path |
| Position streaming | `EGMStreamStart`, `EGMStreamStop` | Nothing; the controller only streams its position |

Controller state is queried with `EGMGetState`, which reports one of `EGM_STATE_DISCONNECTED`, `EGM_STATE_CONNECTED`, or `EGM_STATE_RUNNING`. The sample time is a multiple of 4 ms, and 4 ms is the commonly cited minimum [version dependent].

#### Protocol Messages

The protocol definition is the `egm.proto` file shipped with RobotWare. The two top-level messages are:

- `EgmRobot` (controller to external): header, `feedBack` (measured joints or Cartesian pose), `planned` (the controller's current plan), motor and execution state, and optional measured force.
- `EgmSensor` (external to controller): header and `planned` (the commanded joints or pose), plus optional speed references.

Joint values are in degrees and Cartesian positions in millimeters [verify against the proto comments for the installed version]. Generate bindings with `protoc` from the proto shipped with the installed RobotWare, because field sets differ between versions.

#### RAPID Side

**Example**

```rapid
VAR egmident egmID1;
VAR egmstate egmSt1;
CONST egm_minmax egm_minmax_joint := [-1, 1];    ! convergence window, degrees

PROC EgmJointDemo()
    MoveAbsJ jposHome, v200, fine, tool0;

    EGMGetId egmID1;
    egmSt1 := EGMGetState(egmID1);
    IF egmSt1 <= EGM_STATE_CONNECTED THEN
        EGMSetupUC ROB_1, egmID1, "default", "UCdevice" \Joint;
    ENDIF

    EGMActJoint egmID1 \Tool:=tool0 \WObj:=wobj0,
        \J1:=egm_minmax_joint \J2:=egm_minmax_joint \J3:=egm_minmax_joint
        \J4:=egm_minmax_joint \J5:=egm_minmax_joint \J6:=egm_minmax_joint
        \LpFilter:=20 \SampleRate:=4 \MaxPosDeviation:=10 \MaxSpeedDeviation:=20;

    EGMRunJoint egmID1, EGM_STOP_HOLD \J1 \J2 \J3 \J4 \J5 \J6 \CondTime:=2 \RampInTime:=0.5;

    EGMReset egmID1;
ERROR
    IF ERRNO = ERR_UDPUC_COMM THEN
        TPWrite "EGM communication lost";
        EGMReset egmID1;
        RETURN;
    ENDIF
ENDPROC
```

The names `"default"` and `"UCdevice"` refer to controller configuration entries (an EGM motion configuration and a UDP unicast device with the remote host address and port). Argument names, optional arguments, and parameter values differ by RobotWare version, so confirm them against the *Application manual - Controller software* for the installed release [version dependent]. The deviation limits (`\MaxPosDeviation`, `\MaxSpeedDeviation`) are an important protection against runaway targets, and values should be chosen for the application.

#### External Server Sketch

**Example**

```python
import socket
import time
import egm_pb2        # generated with: protoc --python_out=. egm.proto (proto from the installed RobotWare)

PORT = 6510           # must match the remote port of the UDP device configured on the controller
sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
sock.bind(("0.0.0.0", PORT))

seq = 0
while True:
    data, peer = sock.recvfrom(2048)
    robot = egm_pb2.EgmRobot()
    robot.ParseFromString(data)
    if not robot.HasField("feedBack"):
        continue

    q = list(robot.feedBack.joints.joints)       # measured joints, degrees
    target = q[:]                                # hold position; insert guidance logic here

    sensor = egm_pb2.EgmSensor()
    sensor.header.seqno = seq
    sensor.header.tm = int(time.time() * 1000) & 0xFFFFFFFF
    sensor.header.mtype = egm_pb2.EgmHeader.MSGTYPE_CORRECTION
    sensor.planned.joints.joints.extend(target)
    sock.sendto(sensor.SerializeToString(), peer)
    seq += 1
```

Field names and enum placement should be checked against the generated module for the installed proto [Unverified]. Replying with the *measured* joints, as above, is the safe hold behavior. For guidance, add small bounded offsets to the measured values rather than absolute far targets.

**Key Points**

- Start guidance from the current feedback so the first command causes no jump.
- The controller's `\LpFilter` low-pass adds phase lag. Account for it when tuning an outer loop.
- Convergence windows (`egm_minmax`) and `\CondTime` define when `EGMRunJoint` or `EGMRunPose` may return. A window that is too tight can leave the RAPID program waiting forever.
- Position streaming is the lowest-risk way to log robot motion to an external system.

### Universal Robots RTDE

#### Concept

The Real-Time Data Exchange (RTDE) interface is a **TCP** service on port 30004 for synchronized data exchange. A client (a) subscribes to a set of *output* fields that the controller streams at a requested frequency, and (b) can write *input* fields, including general-purpose registers that a running URScript program can read. RTDE does not by itself move the robot. Motion comes from a URScript program (for example one calling `servoj`, `speedj`, or `movel`) that consumes values written through registers. Output frequency is up to 125 Hz on CB3 and up to 500 Hz on e-Series [version dependent].

A *recipe* is the ordered list of field names negotiated for either direction. The controller returns a numeric recipe ID, and every data packet starts with that ID, followed by the fields in recipe order.

#### Wire Format

All integers and floats are big-endian. Each packet has a three-byte header:

| Header field | Size | Content |
| --- | --- | --- |
| Packet size | `uint16` | Total length including the header |
| Packet type | `uint8` | ASCII code of the packet type |

| Type | ASCII | Meaning |
| --- | --- | --- |
| Request protocol version | `V` | Negotiate protocol version |
| Text message | `M` | Controller log or warning messages |
| Data package | `U` | Recipe ID followed by field values |
| Setup outputs | `O` | Frequency (`double`) and comma-separated field names |
| Setup inputs | `I` | Comma-separated field names |
| Start | `S` | Begin streaming |
| Pause | `P` | Stop streaming |

Field type names returned by setup requests include `DOUBLE`, `VECTOR6D`, `INT32`, `UINT32`, `UINT64`, and `BOOL`. A `NOT_FOUND` entry means a name is unknown for the software version, and `IN_USE` means another client already controls that input.

#### Minimal Client

**Example**

```python
import socket
import struct

RTDE_REQUEST_PROTOCOL_VERSION = 86   # 'V'
RTDE_TEXT_MESSAGE = 77               # 'M'
RTDE_DATA_PACKAGE = 85               # 'U'
RTDE_SETUP_OUTPUTS = 79              # 'O'
RTDE_SETUP_INPUTS = 73               # 'I'
RTDE_START = 83                      # 'S'

FORMATS = {"DOUBLE": "d", "VECTOR6D": "6d", "VECTOR3D": "3d", "INT32": "i",
           "UINT32": "I", "UINT64": "Q", "VECTOR6INT32": "6i",
           "VECTOR6UINT32": "6I", "BOOL": "?", "UINT8": "B"}
VECTOR_LEN = {"VECTOR6D": 6, "VECTOR3D": 3, "VECTOR6INT32": 6, "VECTOR6UINT32": 6}


class RtdeClient:
    def __init__(self, host, port=30004, timeout=2.0):
        self.sock = socket.create_connection((host, port), timeout=timeout)
        self.sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
        self.out_recipes = {}
        self.in_recipe = None

    def _send(self, ptype, payload=b""):
        self.sock.sendall(struct.pack(">HB", 3 + len(payload), ptype) + payload)

    def _recv_exact(self, n):
        buf = b""
        while len(buf) < n:
            chunk = self.sock.recv(n - len(buf))
            if not chunk:
                raise ConnectionError("RTDE connection closed")
            buf += chunk
        return buf

    def _expect(self, ptype):
        while True:
            size, t = struct.unpack(">HB", self._recv_exact(3))
            payload = self._recv_exact(size - 3)
            if t == ptype:
                return payload
            if t not in (RTDE_TEXT_MESSAGE, RTDE_DATA_PACKAGE):   # skip log text and stray data
                raise RuntimeError(f"unexpected RTDE packet type {t}")

    def negotiate(self, version=2):
        self._send(RTDE_REQUEST_PROTOCOL_VERSION, struct.pack(">H", version))
        return bool(self._expect(RTDE_REQUEST_PROTOCOL_VERSION)[0])

    def setup_outputs(self, names, hz):
        self._send(RTDE_SETUP_OUTPUTS, struct.pack(">d", hz) + ",".join(names).encode())
        payload = self._expect(RTDE_SETUP_OUTPUTS)
        rid, types = payload[0], payload[1:].decode().split(",")
        if "NOT_FOUND" in types:
            raise ValueError(f"unknown field in {names}: {types}")
        st = struct.Struct(">" + "".join(FORMATS[t] for t in types))
        self.out_recipes[rid] = (names, types, st)
        return rid

    def setup_inputs(self, names):
        self._send(RTDE_SETUP_INPUTS, ",".join(names).encode())
        payload = self._expect(RTDE_SETUP_INPUTS)
        rid, types = payload[0], payload[1:].decode().split(",")
        if any(t in ("NOT_FOUND", "IN_USE") for t in types):
            raise ValueError(f"cannot use inputs {names}: {types}")
        self.in_recipe = (rid, struct.Struct(">" + "".join(FORMATS[t] for t in types)))

    def send_inputs(self, *values):
        rid, st = self.in_recipe
        self._send(RTDE_DATA_PACKAGE, bytes([rid]) + st.pack(*values))

    def start(self):
        self._send(RTDE_START)
        return bool(self._expect(RTDE_START)[0])

    def read(self):
        payload = self._expect(RTDE_DATA_PACKAGE)
        names, types, st = self.out_recipes[payload[0]]
        values = st.unpack(payload[1:1 + st.size])
        out, i = {}, 0
        for name, t in zip(names, types):
            n = VECTOR_LEN.get(t, 1)
            out[name] = values[i] if n == 1 else values[i:i + n]
            i += n
        return out


if __name__ == "__main__":
    c = RtdeClient("192.168.0.10")                  # placeholder robot address
    assert c.negotiate(2), "protocol version 2 not accepted"
    c.setup_outputs(["timestamp", "actual_q", "actual_TCP_pose", "robot_mode"], hz=125)
    assert c.start()
    for _ in range(3):
        s = c.read()
        print(f"t={s['timestamp']:.3f}s q1={s['actual_q'][0]:+.4f} rad mode={s['robot_mode']}")
```

**Output**



```
t=1523.412s q1=+0.1745 rad mode=7
t=1523.420s q1=+0.1745 rad mode=7
t=1523.428s q1=+0.1745 rad mode=7
```

The values are illustrative and depend on the robot state. The loop must keep reading, since an RTDE client that stops draining the socket eventually stalls or loses its connection [behavior varies by software version]. For production rates, use a maintained C++ client such as the `ur_rtde` library or the Universal Robots Client Library instead of Python.

#### Streaming Setpoints Through Registers

General-purpose registers (`input_int_register_N`, `input_double_register_N`, and bit registers) are readable from URScript as `read_input_integer_register(N)` and `read_input_float_register(N)`. A subset of the register indices is reserved for fieldbus use, and some client libraries reserve additional ones, so check the RTDE guide and avoid collisions with other clients [version dependent].

**Example (URScript consumer with a heartbeat watchdog)**

```python
def rtde_servo():
  global TS = 0.002                     # e-Series control period; CB3 uses 0.008
  last_hb = read_input_integer_register(1)
  stale = 0
  while True:
    mode = read_input_integer_register(0)      # 0 = idle, 1 = servo, 2 = exit
    if mode == 2:
      break
    elif mode == 1:
      hb = read_input_integer_register(1)      # heartbeat counter incremented by the host
      if hb == last_hb:
        stale = stale + 1
      else:
        stale = 0
        last_hb = hb
      end
      if stale > 50:
        textmsg("RTDE heartbeat lost")
        break
      end
      q = [read_input_float_register(0), read_input_float_register(1),
           read_input_float_register(2), read_input_float_register(3),
           read_input_float_register(4), read_input_float_register(5)]
      servoj(q, 0, 0, TS, 0.1, 300)            # blocks for TS
    else:
      sync()
    end
  end
  stopj(2.0)
end
```

`servoj(q, a, v, t, lookahead_time, gain)` blocks for the control time `t`. Lookahead and gain trade smoothness against tracking lag, and their accepted ranges are documented in the URScript manual [version dependent]. Do not mix `servoj` with other motion commands without ensuring the previous motion has ended.

**Key Points**

- RTDE gives synchronized, high-rate *state*. Command latency depends on how the URScript loop samples registers.
- Because input registers are sample-and-hold, always add a heartbeat or timestamp register and stop the robot when it goes stale.
- The ROS-oriented driver stack for UR uses RTDE for state, plus a script-based reverse connection (External Control URCap) for motion commands [maintenance status Unverified].
- The robot's remote-control and protective-stop states determine whether external scripts and the dashboard server can act. Check them before commanding motion.

### KUKA FRI

#### Concept

The Fast Robot Interface (FRI) belongs to the KUKA Sunrise platform used by the LBR iiwa. A Java application on the Sunrise controller opens an **FRI session** that streams UDP/Protocol Buffers messages between the controller and a C++ **FRI client** running on an external PC. The robot does not run RSI; Sunrise and FRI are a different software stack from KRC4 and KRL.

| FRI client command mode | Meaning |
| --- | --- |
| Monitoring only | Controller streams state, and the client commands nothing |
| `POSITION` | Joint position commands overlaid on the robot's motion |
| `WRENCH` | Cartesian force and torque overlay, typically with a Cartesian impedance control mode |
| `TORQUE` | Joint torque overlay |

The send period is configurable from 1 ms to 100 ms through the Java `FRIConfiguration` [verify limits for the installed release]. The default UDP port is 30200 [verify]. Connection quality is reported as `POOR`, `FAIR`, `GOOD`, or `EXCELLENT` and is derived from latency and jitter in the exchange. A degraded quality can block the transition to commanding or end the session.

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> MONITORING_WAIT: session started
    MONITORING_WAIT --> MONITORING_READY: connection quality sufficient
    MONITORING_READY --> COMMANDING_WAIT: motion with overlay starts
    COMMANDING_WAIT --> COMMANDING_ACTIVE: commands accepted
    COMMANDING_ACTIVE --> MONITORING_READY: overlay ends
    MONITORING_READY --> IDLE: session closed
    MONITORING_WAIT --> IDLE: session closed
```

The diagram shows the session states exposed by the client SDK. Exact transitions and triggers should be confirmed in the Sunrise.FRI documentation.

#### Java Side

**Example**

```java
FRIConfiguration cfg = FRIConfiguration.createRemoteConfiguration(lbr, "192.170.10.2");  // client PC address
cfg.setSendPeriodMilliSec(5);
FRISession session = new FRISession(cfg);
try {
    session.await(10, TimeUnit.SECONDS);                      // wait for the client to connect
    FRIJointOverlay overlay = new FRIJointOverlay(session, ClientCommandMode.POSITION);
    lbr.move(positionHold(new PositionControlMode(), 60, TimeUnit.SECONDS)
             .addMotionOverlay(overlay));
} finally {
    session.close();
}
```

Class and method names follow the Sunrise API samples as best recalled and should be checked against the installed Sunrise release [Unverified]. The Java application defines the *underlying motion* (here a position hold), and the external client's commands are overlaid on it.

#### C++ Client Side

**Example**

```cpp
#include <cmath>
#include <cstring>
#include "friClientApplication.h"
#include "friLBRClient.h"
#include "friUdpConnection.h"

using namespace KUKA::FRI;

class SineOverlayClient : public LBRClient {
public:
    SineOverlayClient(double amp_rad, double freq_hz) : amp_(amp_rad), freq_(freq_hz), t_(0.0) {}

    void onStateChange(ESessionState oldState, ESessionState newState) override {
        LBRClient::onStateChange(oldState, newState);
        if (newState == COMMANDING_ACTIVE) t_ = 0.0;
    }

    void command() override {
        double q[LBRState::NUMBER_OF_JOINTS];
        std::memcpy(q, robotState().getIpoJointPosition(), sizeof(q));   // interpolated robot position
        t_ += robotState().getSampleTime();
        q[6] += amp_ * std::sin(2.0 * M_PI * freq_ * t_);               // small overlay on joint 7
        robotCommand().setJointPosition(q);
    }

private:
    double amp_, freq_, t_;
};

int main() {
    UdpConnection connection;
    SineOverlayClient client(0.05, 0.5);
    ClientApplication app(connection, client);
    app.connect(DEFAULT_PORTID, nullptr);        // controller address may be passed instead of nullptr
    bool ok = true;
    while (ok) ok = app.step();                  // one step per received controller message
    app.disconnect();
    return 0;
}
```

Because the commanded value is built from the controller's own interpolated position plus an offset, the overlay starts continuous with the robot motion. Class names and signatures follow the FRI client SDK conventions [verify against the installed SDK version].

**Key Points**

- FRI is available on Sunrise-based robots only. KRC4/KRL robots use RSI instead.
- The commanded value is typically an absolute joint position derived from the interpolated position plus the overlay [Unverified: confirm for the installed SDK].
- Short send periods demand a dedicated network path, a tuned host, and a compiled client.
- Newer KUKA platforms may offer different external interfaces. Check current documentation for the specific robot family [Unverified].

### FANUC Stream Motion

#### Concept

FANUC's **Stream Motion** (option J519) lets an external host stream target positions to an R-30iB Plus controller over UDP. As far as can be said without the vendor specification, it follows the same controller-clocked pattern as the other interfaces: the controller emits a status packet each interpolation period, and the host answers with a command packet containing the next joint targets [Unverified]. The interpolation period is commonly cited as 8 ms for R-30iB Plus [Unverified], and port numbers, packet layouts, and handshake details are defined in FANUC's own documentation, which is released to customers. This material deliberately does not reproduce a packet layout.

Related FANUC mechanisms that sit at other coupling levels include Socket Messaging and KAREL socket programs for event-level exchange, position-register offsets for low-rate corrections, and Ethernet/IP or PROFINET adapters for PLC handshakes [option dependent].

#### Application Skeleton

Whatever the packet layout, the client has the same structure as the other controller-clocked interfaces:

```python
import socket

def encode_command(seq, joints_deg, last_data):    # implement per the FANUC Stream Motion specification
    raise NotImplementedError

def decode_status(datagram):                       # implement per the FANUC Stream Motion specification
    raise NotImplementedError

def run(host_port, governor, controller_addr):
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.bind(host_port)
    sock.settimeout(0.05)
    while True:
        try:
            data, peer = sock.recvfrom(1024)
        except socket.timeout:
            continue                                # no status: send nothing, let the controller time out safely
        status = decode_status(data)
        if status.error or not status.ready:
            governor.reset(status.joints)           # re-seed from feedback after any fault
            continue
        target = governor.step(status.goal_for(status))    # bounded, filtered target
        sock.sendto(encode_command(status.seq, target, last_data=False), peer)
```

`goal_for` is a placeholder for the application's guidance logic. The structure mirrors the safe pattern used elsewhere in this material: never reply faster than the controller asks, re-seed from feedback after faults, and always pass targets through a governor.

**Key Points**

- Treat every FANUC-specific number in this section as unverified until confirmed against the controller's Stream Motion documentation.
- Typical prerequisites include the option installed, the controller configured for the interface, and a robot program (TP or KAREL) that starts and ends the streaming session [Unverified].
- Use a ROBOGUIDE or vendor test setup before connecting production hardware.

### Setpoint Governance

An **external setpoint governor** sits between the application logic and the interface. It guarantees that whatever the upstream algorithm produces, the commanded stream stays within velocity, acceleration, and smoothness limits. Controllers enforce their own limits, but those limits usually react with a fault or stop, so the application should avoid reaching them.

Per-cycle limits for joint position $q_k$ with period $T_s$:

$$\lvert q_k - q_{k-1}\rvert \le v_{max}\,T_s$$



$$\lvert q_k - 2q_{k-1} + q_{k-2}\rvert \le a_{max}\,T_s^{2}$$

A first-order low-pass filter smooths noisy targets, with smoothing factor $\alpha$ derived from time constant $\tau$:

$$y_k = \alpha\,x_k + (1-\alpha)\,y_{k-1}, \qquad \alpha = 1 - e^{-T_s/\tau}, \qquad f_c = \frac{1}{2\pi\tau}$$

The filter adds lag of roughly $\tau$ at low frequencies, which reduces the stability margin of any outer loop. To avoid overshoot when approaching a goal under an acceleration limit, cap speed by the braking curve:

$$v_{brake} = \sqrt{2\,a_{max}\,\lvert e\rvert}$$

where $e$ is the remaining error to the goal.

**Example**

```python
import numpy as np

class SetpointGovernor:
    """Limits step size, velocity, and acceleration of a streamed joint-space setpoint."""

    def __init__(self, q0, ts, vmax, amax, tau=0.0):
        self.ts = float(ts)
        self.vmax = np.asarray(vmax, float)
        self.amax = np.asarray(amax, float)
        self.alpha = 1.0 if tau <= 0 else 1.0 - np.exp(-ts / tau)
        self.q = np.asarray(q0, float).copy()
        self.v = np.zeros_like(self.q)

    def reset(self, q_measured):
        """Re-seed from controller feedback (bumpless start after a fault or restart)."""
        self.q = np.asarray(q_measured, float).copy()
        self.v[:] = 0.0

    def step(self, q_goal):
        goal = self.q + self.alpha * (np.asarray(q_goal, float) - self.q)    # first-order filter
        e = goal - self.q
        v_lim = np.minimum(self.vmax, np.sqrt(2.0 * self.amax * np.abs(e)))  # braking-aware speed cap
        v_des = np.clip(e / self.ts, -v_lim, v_lim)
        dv = np.clip(v_des - self.v, -self.amax * self.ts, self.amax * self.ts)
        self.v = self.v + dv
        self.q = self.q + self.v * self.ts
        return self.q.copy()
```

The governor is a minimal sketch. It does not model joint position limits, coupling between joints, or the controller's own dynamic limits. Validate its behavior in simulation, and keep application limits well inside the controller's configured limits. A final line of defense should be the controller-side limits (for example EGM deviation limits, RSI correction limits, and the robot's safety configuration).

**Stopping distance after stream loss.** If the controller stops following the stream after $n_{miss}$ missed cycles, and then decelerates at $a_{dec}$, a rough upper bound on extra travel is:

$$s_{stop} \approx v\,(n_{miss}\,T_s + t_{react}) + \frac{v^{2}}{2\,a_{dec}}$$

For $v = 0.5$ m/s, three missed 4 ms cycles, a 10 ms reaction time, and $a_{dec} = 5$ m/s², this is about $0.011 + 0.025 = 0.036$ m [Inference]. Use real measured values for risk assessment, and never use this estimate as a safety distance calculation.

### Real-Time Host Design

#### Design Rules

- **Run the loop in a compiled language** (C++, Rust) for cycle times at or below roughly 4 ms. Garbage-collected runtimes can add pauses comparable to the whole period [Inference].
- **Use a dedicated network interface** or VLAN, with no other traffic. Avoid Wi-Fi.
- **Pre-allocate** all buffers. Avoid memory allocation, logging I/O, and locks in the cycle path.
- **Separate concerns:** a real-time thread handles receive, govern, and send, while a non-real-time thread handles planning, logging, and UI. Exchange data through lock-free or bounded queues.
- **Use sequence numbers.** UDP can drop, duplicate, or reorder datagrams, so discard stale ones instead of replying to them.
- **Log everything** with controller timestamps: received state, sent setpoint, and computed latency.

Typical Linux tuning for a host process (details depend on the distribution, kernel, and NIC driver):

```bash
# Real-time priority and CPU pinning for the control process
sudo chrt -f 80 taskset -c 3 ./egm_server

# Reduce interrupt coalescing on the dedicated interface (driver dependent)
sudo ethtool -C eth1 rx-usecs 0 rx-frames 1
```

A PREEMPT_RT kernel, isolated CPU cores (`isolcpus`), and `mlockall` further reduce jitter [environment dependent]. Measure before and after, since results vary by hardware.

#### Measuring Round-Trip Latency

Before connecting a robot, characterize the host with a fake controller that sends periodic datagrams and counts late replies.

**Example**

```python
import socket
import struct
import threading
import time

TS = 0.004                 # emulated controller cycle, seconds
DEADLINE = 0.003           # latest acceptable reply time after each tick
N = 2000
ADDR = ("127.0.0.1", 49152)


def external_app():
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.bind(ADDR)
    s.settimeout(1.0)
    try:
        while True:
            data, peer = s.recvfrom(1024)
            seq = struct.unpack("<Q", data[:8])[0]
            s.sendto(struct.pack("<Q", seq) + b"\x00" * 48, peer)   # compute the setpoint here
    except socket.timeout:
        pass
    finally:
        s.close()


def fake_controller():
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.bind(("127.0.0.1", 0))
    s.settimeout(TS)
    rtts, next_tick = [], time.perf_counter()
    for seq in range(N):
        next_tick += TS
        t0 = time.perf_counter()
        s.sendto(struct.pack("<Q", seq) + b"\x00" * 48, ADDR)
        try:
            while True:
                data, _ = s.recvfrom(1024)
                if struct.unpack("<Q", data[:8])[0] == seq:
                    break
            rtts.append(time.perf_counter() - t0)
        except socket.timeout:
            rtts.append(float("inf"))
        while time.perf_counter() < next_tick:      # busy-wait for a steadier tick
            pass
    finite = sorted(r for r in rtts if r != float("inf"))
    misses = sum(1 for r in rtts if r > DEADLINE)
    p50 = finite[len(finite) // 2]
    p99 = finite[int(0.99 * (len(finite) - 1))]
    print(f"cycles={N} p50={p50*1e3:.3f} ms p99={p99*1e3:.3f} ms "
          f"max={finite[-1]*1e3:.3f} ms deadline misses={misses}")


threading.Thread(target=external_app, daemon=True).start()
time.sleep(0.1)
fake_controller()
```

**Output**



```
cycles=2000 p50=0.062 ms p99=0.211 ms max=1.874 ms deadline misses=0
```

The numbers are illustrative of a lightly loaded machine over loopback. Results vary with the OS scheduler, Python runtime, and load. Loopback excludes NIC and switch effects, so repeat the test across the real network path, with the real application code and realistic CPU load, and examine the maximum and the tail percentiles.

### Safety, Security, and Fault Handling

#### Safety

- External control interfaces are **functional**, not safety-rated. Speed and separation monitoring, safe zones, and stop functions belong to the controller's safety configuration (for example ABB SafeMove, KUKA safety options, UR safety settings, FANUC DCS), and a stream cannot bypass them.
- Relevant standards include ISO 10218-1 and ISO 10218-2 for industrial robot safety, ISO/TS 15066 for collaborative operation, and ISO 13849-1 for the safety performance of control functions. Confirm current editions.
- Design a **defined safe state** for stream loss. Test each failure: late replies, dropped datagrams, host crash, cable pull, and a controller protective stop during streaming.
- After a stop, the external application must **re-initialize** from fresh feedback and require an explicit restart handshake. Automatic resumption from stale state can cause a jump.

#### Security

- RTDE, UDP streaming ports, and dashboard-style services are typically unauthenticated and unencrypted [version dependent]. Treat anything that can reach them as having control authority.
- Put the robot interface on an isolated network segment with firewall rules, and avoid routing it to office or internet networks.
- Follow IEC 62443 practices for industrial network segmentation and access control.
- Treat inbound data from the robot, and outbound commands from upstream planners, as untrusted input. Validate ranges, rates, and message structure.

#### Fault Handling Pattern

```mermaid
flowchart TD
    A[Receive state message] --> B{Valid and sequence fresh}
    B -- No --> C[Drop datagram and count error]
    B -- Yes --> D{Controller state OK}
    D -- No --> E[Reset governor from feedback and hold]
    D -- Yes --> F[Compute goal from application]
    F --> G[Governor limits step, speed, acceleration]
    G --> H[Send setpoint before deadline]
    H --> I{Error counters below threshold}
    I -- No --> J[Stop streaming and report]
    I -- Yes --> A
```

### Integration Patterns

#### ROS 2 and ros2_control

In ROS 2 stacks, a `ros2_control` hardware interface typically wraps a vendor driver and exposes position, velocity, or effort command interfaces plus state interfaces. Its `read()` and `write()` calls correspond to receiving the controller's state message and sending the reply. Community and vendor drivers exist for several of these interfaces (for example `ur_robot_driver`, `abb_libegm`, and `kuka_drivers`), and their maintenance status and supported controller versions change over time [Unverified]. Run the `ros2_control` update loop at the interface cycle, and keep non-real-time nodes (planning, perception) outside the loop.

#### PLC and Cell Orchestration

A PLC usually owns cell sequencing, interlocks, and safety signaling, while the external controller owns high-rate sensing or guidance. A clean split is:

- PLC to robot controller: job selection, enable, and mode through discrete I/O or fieldbus.
- Robot controller to external application: the cyclic stream described here.
- External application to PLC: status and fault flags, via fieldbus or a separate non-real-time channel.

Keep the real-time stream and the PLC handshake on separate channels, so a slow PLC scan cannot disturb the loop.

### Selecting an Interface

```mermaid
flowchart TD
    A[Start: requirement for external control] --> B{Robot family}
    B -- ABB --> C[EGM for guidance or streaming]
    B -- KUKA KRC --> D[RSI for corrections]
    B -- KUKA LBR iiwa --> E[FRI for overlays and torque]
    B -- Universal Robots --> F[RTDE plus URScript consumer]
    B -- FANUC --> G[Stream Motion if option available]
    C --> H{Need only monitoring}
    H -- Yes --> I[Use position streaming]
    H -- No --> J[Prototype with path correction first]
    D --> J
    E --> J
    F --> J
    G --> J
    J --> K[Validate latency and fault behavior]
```

The robot family usually decides the interface. The practical choices are the coupling level (monitoring, correction, or full streaming) and the cycle rate the application needs.

### Commissioning Procedure

1. **Back up** the controller, and record software versions and installed options.
2. **Verify prerequisites:** option licensed, network addressing planned, tool, payload, and frame data correct.
3. **Monitor only:** connect and log state with no commands. Check units, frames, and timestamps.
4. **Measure latency** on the real network path, including worst-case tails.
5. **Send null commands:** reply with zero correction or the measured position, and confirm the robot holds.
6. **Send tiny bounded offsets** at low override in manual reduced-speed mode, with the cell secured and a person holding the enabling device.
7. **Inject faults:** stop the host, drop packets, and delay replies, and confirm the safe-state behavior.
8. **Ramp up** speed and range in steps, then restore guarding and move to automatic mode only when all tests pass.
9. **Archive** configuration, source, protocol definitions, test records, and a changelog.

### Common Pitfalls

- **Wrong correction semantics:** treating an absolute offset as an increment (or the reverse) leads to runaway or no motion.
- **Unit and convention errors:** degrees versus radians, millimeters versus meters, Euler angles versus quaternions versus rotation vectors.
- **Jump at start:** the first command differs from the actual pose. Seed the governor from feedback.
- **Ignoring UDP behavior:** no ordering or delivery guarantee. Use sequence numbers and drop stale data.
- **Echo errors:** missing or mismatched timing tokens, such as RSI's `IPOC`.
- **Garbage-collection and scheduler pauses** in the real-time path.
- **Unbounded retry or catch-up logic** that sends a burst after a delay, which the controller cannot absorb.
- **Register collisions** in RTDE, where multiple clients or libraries write the same general-purpose registers.
- **Assuming a stopped stream stops the robot immediately.** Know the controller's timeout and deceleration behavior.
- **Controller-side filtering** (for example EGM `\LpFilter`) adding lag to an outer control loop.
- **Mixed clocks:** comparing timestamps from different machines without time synchronization.
- **Skipping restart handling** after protective stops and power cycles.

### Checklists

**Before connecting**

- Software version and option set confirmed against the manual
- Network isolated, addressed, and firewalled
- Units, frames, and orientation conventions documented
- Protocol definition files (proto, XML configuration) pinned and versioned

**Before motion commands**

- Round-trip latency percentiles measured on the real path
- Governor limits set inside controller limits
- Controller-side deviation and correction limits configured
- Watchdog and safe-state behavior tested by fault injection

**After commissioning**

- Controller configuration, host source, and protocol files archived with versions
- Logs reviewed for late replies, sequence gaps, and limit hits
- Operator procedure written for restart after faults

**Conclusion**

RSI, EGM, RTDE, FRI, and FANUC Stream Motion expose the same idea through different mechanisms: a periodic, controller-synchronized channel into the motion core. Most are controller-clocked request/response protocols over UDP, so the external application must meet a hard reply deadline every cycle. UR's RTDE is a TCP state stream combined with host-written registers consumed by a URScript loop. Sound designs share a few properties: they start from measured feedback, pass every command through a bounded governor, validate sequence and freshness, enforce limits on both sides of the interface, and define and test a safe state for stream loss. Vendor-specific details such as cycle times, ports, field names, and function signatures change between software versions, so confirm them against the installed manuals before relying on them.

**References**

Details in this material were synthesized without a live documentation lookup, and the items tagged [Unverified] (especially anything FANUC-specific and exact function signatures) need confirmation against the vendor documents for the installed software before use. Bibliographic names below were recalled, so confirm titles and revisions before formal citation.

- KUKA: *KUKA.RobotSensorInterface* manual (RSI); *KUKA System Software* operating and programming instructions; *Sunrise.FRI* documentation and the FRI client SDK
- ABB: *Application manual - Externally Guided Motion (EGM)* and *Technical reference manual - RAPID instructions, functions and data types*; the `egm.proto` file shipped with RobotWare
- Universal Robots: *Real-Time Data Exchange (RTDE) Guide*; *URScript Programming Language* manual; *Client Interfaces* documentation; the `ur_rtde` and Universal Robots Client Library projects
- FANUC: *Stream Motion (J519)* interface documentation provided by FANUC for R-30iB Plus controllers
- Google Protocol Buffers documentation (encoding and code generation)
- Standards: ISO 10218-1 and ISO 10218-2, ISO/TS 15066, ISO 13849-1, IEC 62443 (confirm current editions)
- Linux real-time tuning: PREEMPT_RT documentation and the `chrt`, `taskset`, and `ethtool` manual pages

**Related Topics**

- Vendor robot languages and motion instruction semantics
- Tool center point and frame calibration
- Teach pendant programming workflows and offline programming tools
- Real-time Linux tuning, network determinism, and Time-Sensitive Networking
- Impedance, admittance, and force control with external sensors
- Visual servoing, hand-eye calibration, and sensor-guided path correction
- `ros2_control` hardware interfaces and MoveIt Servo for streamed motion
- Other vendor real-time interfaces (for example Stäubli VAL3 `alter`, Yaskawa MotoPlus and MotoROS, Mitsubishi MELFA real-time external control) [Unverified: names and versions]
- Protective-stop recovery, restart handshakes, and safe-state design
- Industrial cybersecurity for robot cells (network segmentation, IEC 62443)