## Vendor Robot Controllers and SDKs


### Scope and Definitions

A **vendor robot controller** is the closed or semi-closed computing and power system, supplied by the manufacturer, that executes robot motion. It typically comprises a cabinet with servo amplifiers, a main CPU running a real-time operating system, a safety controller, I/O and fieldbus modules, and a teach pendant. A **vendor SDK** is the set of languages, libraries, protocols, and tools the manufacturer exposes so that programs, PCs, PLCs, and cloud systems can configure, command, and observe that controller.

In Systems Architecture & Design for Robotics & Automation, the vendor controller is usually treated as a **black-box motion and safety appliance**. The architect decides how much logic lives on the controller, how much lives outside, and which interface tier connects them.

> Behavior, option names, port numbers, and cycle times in this reference vary by controller generation, software version, and installed licensed options. Verify against the manufacturer's manuals for your exact release.

**Key Points**

- Vendor controllers bundle motion planning, kinematics, servo control, and certified safety in one tightly integrated runtime.
- Every vendor has its own programming language, frame and orientation conventions, units, and external interfaces.
- The main architectural decisions are the interface tier (event-level versus real-time streaming versus on-controller code), the abstraction boundary, and the safety and security posture.
- Portability comes from architecture, not from vendor tooling: canonical units and frames, adapter layers, and thin controller programs.

---

### 1. Anatomy of a Vendor Robot Controller

#### 1.1 Hardware Elements

| Element | Role |
| --- | --- |
| Main controller CPU | Runs the real-time OS, the language interpreter, the path planner, and communications |
| Servo drives / amplifiers | Close current (torque) and often velocity loops at high rate |
| Safety controller | Independent, certified channel handling E-stop, enabling device, safe limited speed, safe torque off |
| Teach pendant | Operator HMI, mode selection (manual reduced speed, manual full speed, automatic, external) |
| I/O and fieldbus | Digital/analog I/O, PROFINET, EtherNet/IP, EtherCAT, CC-Link, DeviceNet, Modbus |
| Encoders and brakes | Joint feedback and holding brakes, wired to the drives and safety system |

#### 1.2 Software Layers and Reference Architecture

The following SVG shows the layered structure of a typical vendor controller and the points where external systems can attach.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 490" width="800" height="490" role="img" aria-labelledby="t1">
<title id="t1">Vendor Robot Controller Reference Architecture (svg_diagram)</title>
<text x="400" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Vendor Robot Controller Reference Architecture (svg_diagram)</text>
<rect x="20" y="50" width="470" height="420" rx="8" fill="#f4f6f8" stroke="#455a64" stroke-width="2" />
<text x="30" y="70" font-family="sans-serif" font-size="12" fill="#37474f">Vendor controller (closed runtime)</text>
<rect x="40" y="90" width="430" height="60" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="255" y="115" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Application Layer</text>
<text x="255" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">TP programs, RAPID, KRL, KAREL, URScript, VAL3</text>
<rect x="40" y="165" width="430" height="60" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="255" y="190" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Motion Planning and Interpolation</text>
<text x="255" y="210" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">PTP/LIN/CIRC, blending, look-ahead, speed and accel limits</text>
<rect x="40" y="240" width="430" height="60" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="255" y="265" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Kinematics and Dynamics Model</text>
<text x="255" y="285" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">FK/IK, calibration, tool and payload data, singularities</text>
<rect x="40" y="315" width="430" height="60" rx="6" fill="#fce4ec" stroke="#c2185b" />
<text x="255" y="340" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Servo Control</text>
<text x="255" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Cascaded position, velocity, and current loops</text>
<rect x="40" y="390" width="430" height="60" rx="6" fill="#ede7f6" stroke="#5e35b1" />
<text x="255" y="415" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Drives, Motors, Encoders, Brakes</text>
<text x="255" y="435" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Power electronics and joint feedback</text>
<line x1="255" y1="150" x2="255" y2="165" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="255" y1="225" x2="255" y2="240" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="255" y1="300" x2="255" y2="315" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="255" y1="375" x2="255" y2="390" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="510" y="90" width="130" height="60" rx="6" fill="#ffffff" stroke="#455a64" />
<text x="575" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111111">Request/Response</text>
<text x="575" y="127" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">and Fieldbus I/O</text>
<text x="575" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(TCP, REST, OPC UA)</text>
<rect x="510" y="165" width="130" height="60" rx="6" fill="#ffffff" stroke="#455a64" />
<text x="575" y="187" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111111">On-controller SDK</text>
<text x="575" y="202" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(KAREL, MotoPlus,</text>
<text x="575" y="217" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Sunrise Java)</text>
<rect x="510" y="240" width="130" height="60" rx="6" fill="#ffffff" stroke="#455a64" />
<text x="575" y="262" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111111">Real-time streaming</text>
<text x="575" y="277" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(RSI, EGM, J519,</text>
<text x="575" y="292" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">RTDE servo)</text>
<rect x="510" y="315" width="130" height="60" rx="6" fill="#ffffff" stroke="#455a64" />
<text x="575" y="337" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111111">Joint/torque access</text>
<text x="575" y="352" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(FCI, FRI,</text>
<text x="575" y="367" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Kortex low-level)</text>
<rect x="510" y="390" width="130" height="60" rx="6" fill="#ffebee" stroke="#c62828" stroke-width="2" />
<text x="575" y="412" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111111">Safety Controller</text>
<text x="575" y="427" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(STO, SS1, SLS)</text>
<text x="575" y="442" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">independent channel</text>
<line x1="510" y1="120" x2="470" y2="120" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" marker-start="url(#arr)" />
<line x1="510" y1="195" x2="470" y2="195" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" marker-start="url(#arr)" />
<line x1="510" y1="270" x2="470" y2="270" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" marker-start="url(#arr)" />
<line x1="510" y1="345" x2="470" y2="345" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" marker-start="url(#arr)" />
<line x1="510" y1="420" x2="470" y2="420" stroke="#c62828" stroke-width="2" marker-end="url(#arr)" />
<rect x="680" y="90" width="100" height="285" rx="8" fill="#e0f2f1" stroke="#00695c" stroke-width="2" />
<text x="730" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">External</text>
<text x="730" y="232" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">PC / PLC /</text>
<text x="730" y="249" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Cloud</text>
<text x="730" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">orchestrator</text>
<line x1="640" y1="120" x2="680" y2="120" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" marker-start="url(#arr)" />
<line x1="640" y1="195" x2="680" y2="195" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" marker-start="url(#arr)" />
<line x1="640" y1="270" x2="680" y2="270" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" marker-start="url(#arr)" />
<line x1="640" y1="345" x2="680" y2="345" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" marker-start="url(#arr)" />
<text x="400" y="486" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#37474f">Safety acts on the drives independently of every external interface</text>
</svg>

#### 1.3 Cascaded Control and Timing

Servo control is almost always a cascade of nested loops, with the inner loops running fastest:

$$\text{position loop} \rightarrow \text{velocity loop} \rightarrow \text{current (torque) loop}$$

A PID position controller with feedforward has the form:

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt} + u_{ff}$$

The rigid-body dynamics the controller's model approximates are:

$$\tau = M(q)\ddot{q} + C(q,\dot{q})\dot{q} + g(q) + F(\dot{q})$$

Here $M(q)$ is the inertia matrix, $C$ the Coriolis/centrifugal terms, $g$ gravity, and $F$ friction. Vendors ship identified dynamic models and payload/load data parameters, and these are rarely open to modification.

| Layer | Representative rate | Notes |
| --- | --- | --- |
| Current loop (drive) | Several kHz to tens of kHz | Inside the amplifier |
| Velocity/position loop | About 1–8 kHz | Controller or drive dependent |
| Interpolation cycle | 1–12 ms | The external-streaming interfaces synchronize to this |
| PLC/I/O scan | 1–10 ms | Fieldbus dependent |
| Program/application logic | Tens of ms to seconds | Interpreter dependent |

Values are representative; actual rates vary by model and are not uniformly published. [Inference]

**Key Points**

- External systems almost never reach the current loop. The deepest widely available access is joint position/velocity setpoints at the interpolation cycle.
- A small number of research-grade or collaborative arms (for example, Franka FCI, KUKA FRI on LBR iiwa) expose joint torque interfaces.
- Safety functions are implemented in a separate certified channel, not in the application layer.

---

### 2. Vendor Landscape

| Vendor | Controller families (examples) | Native language(s) | PC / external SDKs and interfaces | Real-time external motion | Simulator / offline tool |
| --- | --- | --- | --- | --- | --- |
| ABB | IRC5, OmniCore | RAPID | PC SDK (.NET), Robot Web Services (REST), Socket Messaging in RAPID | Externally Guided Motion (EGM), UDP + Protobuf | RobotStudio |
| KUKA | KRC4, KRC5, KR C5 micro, newer iiQKA-based systems | KRL; Java (Sunrise OS for LBR iiwa) | EthernetKRL (EKI), OPC UA, mxAutomation (PLC), Sunrise Java API | Robot Sensor Interface (RSI), FRI for iiwa | KUKA.Sim, OfficeLite, WorkVisual |
| FANUC | R-30iB, R-30iB Plus, CRX controllers | TP, KAREL | PCDK, Socket Messaging, FTP/data transfer, EtherNet/IP | Stream Motion (J519) option | ROBOGUIDE |
| Yaskawa | DX200, YRC1000, YRC1000micro | INFORM III | MotoPlus (on-controller C/C++), Ethernet Server, MotoCom | MotoPlus-based or Ethernet-server-based streaming | MotoSim EG-VRC |
| Universal Robots | CB3, e-Series, newer PolyScope X | URScript | RTDE, Dashboard Server, XML-RPC, URCaps | `servoj`/`speedj` via script, RTDE | URSim |
| Stäubli | CS8, CS9 | VAL3 | uniVAL, Stäubli Robotics Suite, socket I/O | Controller-side trajectory alteration (for example, `alter`) | Stäubli Robotics Suite |
| Mitsubishi | CR800 series | MELFA-BASIC | Ethernet, MELFA SDK tools | Real-time external control (MXT) | RT ToolBox |
| Denso | RC8 | PacScript | b-CAP, ORiN | Vendor-specific | WINCAPS |
| Franka | Franka Control | None (apps via Desk; real-time via library) | libfranka, franka_ros2 | Franka Control Interface (FCI), 1 kHz | Via ROS/MoveIt tooling |
| Kinova | Gen3 | None | Kortex API | Low-level servoing via API | Via ROS tooling |

Interface availability frequently depends on separately licensed software options, controller generation, and firmware version.

---

### 3. Integration Tiers

Interfaces cluster into tiers with sharply different determinism, risk, and engineering cost.

| Tier | Mechanism | Determinism | Typical use | Risk |
| --- | --- | --- | --- | --- |
| 0 | Teach pendant programming | Controller native | Commissioning, touch-up | Low |
| 1 | Vendor language program, started and monitored remotely | Controller native | Production cycles | Low |
| 2 | Request/response (sockets, REST, fieldbus handshakes, OPC UA) | Soft real-time | Job dispatch, parameter exchange, I/O | Low–medium |
| 3 | Real-time streaming setpoints (UDP at the interpolation rate) | Hard-ish real-time constraints on the external side | Visual servoing, path correction, teleoperation | Medium–high |
| 4 | On-controller native code (KAREL, MotoPlus, Sunrise Java, URCaps) | Runs under controller scheduling | Custom drivers, low-latency logic | Medium–high (can destabilize the controller) |
| 5 | Joint torque / impedance control (FCI, FRI) | 1 kHz or faster with hard deadlines | Research, contact-rich manipulation | High |

**Key Points**

- Prefer the lowest tier that meets the requirement. Tier 1 and 2 designs are the most portable and easiest to certify.
- Tier 3 and above transfer real-time responsibility to the external system and demand deterministic networking and compute.

```mermaid
flowchart TD
    APP["Application / Skill Layer"] --> ORCH["Cell Orchestrator"]
    ORCH --> ABS["Canonical Robot Abstraction API"]
    ABS --> ADA1["UR Adapter - RTDE / URScript"]
    ABS --> ADA2["ABB Adapter - RWS / EGM"]
    ABS --> ADA3["KUKA Adapter - EKI / RSI"]
    ABS --> ADA4["FANUC Adapter - Socket / Stream Motion"]
    ADA1 --> C1["UR Controller"]
    ADA2 --> C2["ABB Controller"]
    ADA3 --> C3["KUKA Controller"]
    ADA4 --> C4["FANUC Controller"]
    C1 --> SAFE["Certified Safety Layer per Controller"]
    C2 --> SAFE
    C3 --> SAFE
    C4 --> SAFE
```

---

### 4. Native Language Comparison

The same task, in each vendor's idiom: approach above a pick point, descend linearly, close the gripper, retract. Coordinates and frame values are illustrative.

#### 4.1 ABB RAPID

```rapid
MODULE MainModule
  CONST robtarget pPick := [[500,100,300],[0,0,1,0],[0,0,0,0],
                            [9E9,9E9,9E9,9E9,9E9,9E9]];
  PERS tooldata tGripper := [TRUE,[[0,0,120],[1,0,0,0]],
                             [1.2,[0,0,60],[1,0,0,0],0,0,0]];

  PROC main()
    MoveJ Offs(pPick,0,0,100), v1000, z50, tGripper\WObj:=wobj0;
    MoveL pPick, v200, fine, tGripper\WObj:=wobj0;
    SetDO doGripper, 1;
    WaitTime 0.3;
    MoveL Offs(pPick,0,0,100), v500, z20, tGripper\WObj:=wobj0;
  ENDPROC
ENDMODULE
```

`robtarget` is `[position_mm, quaternion(w,x,y,z), configuration, external_axes]`.

#### 4.2 KUKA KRL

```krl
DEF pick_place()
  DECL E6POS pPick, pApproach
  INI
  BAS(#INITMOV,0)
  $TOOL = TOOL_DATA[1]
  $BASE = BASE_DATA[1]
  $VEL.CP = 0.5
  $APO.CDIS = 20
  $APO.CPTP = 50

  pPick = {X 500, Y 100, Z 300, A 0, B 180, C 0, S 2, T 3}
  pApproach = pPick
  pApproach.Z = pApproach.Z + 100

  PTP pApproach C_PTP
  LIN pPick
  $OUT[1] = TRUE
  WAIT SEC 0.3
  LIN pApproach C_DIS
END
```

#### 4.3 Universal Robots URScript

```python
def pick_place():
  set_tcp(p[0, 0, 0.12, 0, 0, 0])
  set_payload(1.2, [0, 0, 0.06])
  pick = p[0.5, 0.1, 0.3, 0, 3.14159, 0]
  above = pose_trans(pick, p[0, 0, -0.1, 0, 0, 0])
  movel(above, a=0.5, v=0.25, r=0.02)
  movel(pick, a=0.3, v=0.1)
  set_digital_out(0, True)
  sleep(0.3)
  movel(above, a=0.5, v=0.25)
end
```

Poses are `p[x, y, z, rx, ry, rz]` in metres and radians, with the orientation expressed as an axis-angle rotation vector.

#### 4.4 FANUC TP (LS listing, abbreviated)



```
/PROG PICK_PLACE
/MN
   1:  UFRAME_NUM=1 ;
   2:  UTOOL_NUM=1 ;
   3:J P[1:APPROACH] 100% CNT50 ;
   4:L P[2:PICK] 200mm/sec FINE ;
   5:  RO[1:GRIPPER]=ON ;
   6:  WAIT   0.30(sec) ;
   7:L P[1:APPROACH] 500mm/sec CNT20 ;
/POS
 (position data omitted)
/END
```

#### 4.5 Concept Mapping

| Concept | ABB RAPID | KUKA KRL | FANUC TP | UR URScript |
| --- | --- | --- | --- | --- |
| Joint move | `MoveJ` | `PTP` | `J` | `movej` |
| Linear move | `MoveL` | `LIN` | `L` | `movel` |
| Circular move | `MoveC` | `CIRC` | `C` | `movec` |
| Blending | zonedata (`z10`, `fine`) | `C_PTP`, `C_DIS`, `C_VEL`, `C_ORI` with `$APO` | `CNT0`–`CNT100`, `FINE` | blend radius `r` |
| Speed spec | speeddata (`v1000`) | `$VEL.CP`, `$VEL.ORI1`, `$VEL_AXIS` | mm/sec, deg/sec, % | `v`, `a` |
| Tool definition | `tooldata` | `$TOOL`, `TOOL_DATA` | `UTOOL` | `set_tcp` |
| Work frame | `wobjdata` | `$BASE`, `BASE_DATA` | `UFRAME` | feature frames / `pose_trans` |
| Pose encoding | mm + quaternion + config | X,Y,Z,A,B,C + S,T | X,Y,Z,W,P,R + config | m + rotation vector |
| Digital output | `SetDO` | `$OUT[n]` | `RO[n]`, `DO[n]` | `set_digital_out` |
| Asynchronous events | `TRAP`, `IWatch` | `INTERRUPT` | Condition monitors, background logic | threads |

**Key Points**

- Blending (zones, approximation, CNT, blend radius) trades positional accuracy at waypoints for continuous velocity. Choosing `fine` or `FINE` forces a stop at the point.
- Frames, tools, and payload definitions are mandatory for correct Cartesian motion and safe dynamics. Wrong payload data degrades path accuracy and can trigger collision detection.

---

### 5. Orientation, Units, and Frame Conventions

The most common integration defect is a silent mismatch of pose conventions.

| Vendor | Length unit | Angle unit | Orientation representation |
| --- | --- | --- | --- |
| ABB | mm | deg (joints), quaternion `[w,x,y,z]` | Quaternion |
| KUKA | mm | deg | A, B, C Euler: $R = R_z(A)R_y(B)R_x(C)$ |
| FANUC | mm | deg | W, P, R: $R = R_z(R)R_y(P)R_x(W)$ |
| Universal Robots | m | rad | Rotation vector (axis-angle) |

Verify each convention against a known test pose on your controller version before trusting any conversion code.

#### 5.1 Mathematics

A rigid transform is a homogeneous matrix:

$$T = \begin{bmatrix} R & p \\ 0 & 1 \end{bmatrix}$$

The TCP in the world frame composes through the base, flange, and tool transforms:

$$T_{world}^{tcp} = T_{world}^{base}\,T_{base}^{flange}\,T_{flange}^{tcp}$$

A rotation vector $r$ encodes angle $\theta = \lVert r \rVert$ and axis $\hat{k} = r/\theta$. The rotation matrix follows from Rodrigues' formula:

$$R = I + \sin\theta\,K + (1-\cos\theta)\,K^2$$

where $K$ is the skew-symmetric matrix of $\hat{k}$.

Euler-angle representations lose a degree of freedom near $B = \pm 90^\circ$ (KUKA) or $P = \pm 90^\circ$ (FANUC), the gimbal-lock configuration. Prefer quaternions or rotation matrices in your own code, and convert only at the adapter boundary.

#### 5.2 Conversion Code

**Example**

```python
import numpy as np
from scipy.spatial.transform import Rotation as R

def kuka_abc_to_rot(a_deg, b_deg, c_deg):
    # R = Rz(A) @ Ry(B) @ Rx(C): intrinsic Z-Y'-X'' sequence
    return R.from_euler("ZYX", [a_deg, b_deg, c_deg], degrees=True)

def fanuc_wpr_to_rot(w_deg, p_deg, r_deg):
    # R = Rz(R) @ Ry(P) @ Rx(W): fixed-axis (extrinsic) x-y-z sequence
    return R.from_euler("xyz", [w_deg, p_deg, r_deg], degrees=True)

def abb_quat_to_rot(q_wxyz):
    w, x, y, z = q_wxyz
    return R.from_quat([x, y, z, w])      # SciPy is scalar-last

def ur_rotvec_to_rot(rv):
    return R.from_rotvec(rv)

print(np.round(kuka_abc_to_rot(90, 0, 0).as_matrix(), 3))
abb = abb_quat_to_rot([0, 0, 1, 0])       # 180 deg about Y
ur = ur_rotvec_to_rot([0, np.pi, 0])
print(np.allclose(abb.as_matrix(), ur.as_matrix()))
```

**Output**



```
[[ 0. -1.  0.]
 [ 1.  0.  0.]
 [ 0.  0.  1.]]
True
```

Formatting of the printed matrix may differ slightly by NumPy version.

**Key Points**

- ABB quaternions are scalar-first, while SciPy and ROS use scalar-last.
- Under the conventions listed, KUKA A,B,C and FANUC R,P,W describe the same composition $R_zR_yR_x$ with the angle names swapped.
- Normalize to SI units (metres, radians) and one quaternion convention inside your application, and convert at the vendor adapter.

---

### 6. External Interfaces in Depth

#### 6.1 Request/Response (Tier 2)

Typical mechanisms are raw TCP/UDP sockets, REST services, fieldbus handshake bits, and OPC UA.

**ABB Robot Web Services (REST).** The example uses the IRC5-style HTTP digest interface. Newer controllers use HTTPS and different media types, and write operations require acquiring mastership first.

```python
import requests
from requests.auth import HTTPDigestAuth

BASE = "http://192.168.125.1"
s = requests.Session()
s.auth = HTTPDigestAuth("Default User", "robotics")   # change defaults in production

ctrl = s.get(f"{BASE}/rw/panel/ctrlstate", params={"json": 1})
print(ctrl.status_code, ctrl.json())

jt = s.get(f"{BASE}/rw/motionsystem/mechunits/ROB_1/jointtarget",
           params={"json": 1})
print(jt.json())
```

**Universal Robots Dashboard Server (port 29999).**

```python
import socket

def dashboard(cmd, ip="192.168.0.10", port=29999):
    with socket.create_connection((ip, port), timeout=2) as s:
        s.recv(1024)                       # greeting banner
        s.sendall((cmd + "\n").encode())
        return s.recv(1024).decode().strip()

print(dashboard("robotmode"))
print(dashboard("safetystatus"))
```

**UR network services (commonly documented ports):**

| Port | Service |
| --- | --- |
| 29999 | Dashboard Server |
| 30001 | Primary interface |
| 30002 | Secondary interface |
| 30003 | Real-time interface |
| 30004 | RTDE |
| 502 | Modbus TCP |

**KUKA EthernetKRL (EKI).** The controller exchanges XML over TCP/UDP, and the exchange structure is configured in an XML file on the controller.

```xml
<ETHERNETKRL>
  <CONFIGURATION>
    <EXTERNAL>
      <IP>192.168.1.50</IP>
      <PORT>54600</PORT>
      <TYPE>Server</TYPE>
    </EXTERNAL>
    <INTERNAL>
      <ENVIRONMENT>Program</ENVIRONMENT>
      <BUFFERING MODE="FIFO" LIMIT="10"/>
    </INTERNAL>
  </CONFIGURATION>
  <RECEIVE>
    <ELEMENTS>
      <ELEMENT TAG="Cmd/Target/@X" TYPE="REAL"/>
      <ELEMENT TAG="Cmd/Target/@Y" TYPE="REAL"/>
    </ELEMENTS>
  </RECEIVE>
</ETHERNETKRL>
```

This is an abbreviated structure. Element names and required sections follow the EKI manual for your version.

**FANUC.** Typical options are Socket Messaging (the controller opens client or server sockets from TP/KAREL), FTP/data transfer, Robot Web Server, and EtherNet/IP I/O. Availability varies by installed options.

#### 6.2 Real-time Streaming (Tier 3)

| Interface | Typical cycle | Transport | Notes |
| --- | --- | --- | --- |
| KUKA RSI | 4 ms (fast) or 12 ms | UDP + XML | Controller initiates each cycle. The external side must echo the cycle timestamp |
| KUKA FRI (iiwa) | Configurable, down to 1 ms | UDP | Sunrise OS option |
| ABB EGM | About 4 ms sample rate | UDP + Protobuf | Joint or pose mode, optional filtering and deviation limits |
| FANUC Stream Motion | Interpolation period (commonly 8 ms, model dependent) | UDP | Option-licensed |
| UR RTDE / `servoj` | Up to 500 Hz (e-Series), 125 Hz (CB-series) | TCP (RTDE), script | Cycle depends on hardware generation |
| Franka FCI | 1 kHz | UDP via libfranka | Requires a real-time kernel on the host |

These are representative documented values. Verify for your version and installed options. [Unverified]

**KUKA RSI message pattern.** The controller sends the current state each cycle:

```xml
<Rob Type="KUKA">
  <RIst X="500.0" Y="100.0" Z="300.0" A="0.0" B="180.0" C="0.0"/>
  <RSol X="500.0" Y="100.0" Z="300.0" A="0.0" B="180.0" C="0.0"/>
  <Delay D="0"/>
  <IPOC>123456789</IPOC>
</Rob>
```

The external system replies within the cycle, echoing `IPOC`:

```xml
<Sen Type="ImFree">
  <RKorr X="0.10" Y="0.00" Z="-0.05" A="0.0" B="0.0" C="0.0"/>
  <IPOC>123456789</IPOC>
</Sen>
```

Corrections are relative offsets in mm and degrees, clamped by limits set in the RSI configuration. Missing a reply for several consecutive cycles stops the motion.

**ABB EGM program flow (structure only).** The exact optional arguments of `EGMActJoint`, `EGMRunJoint`, and their pose equivalents are defined in the Application manual for Externally Guided Motion.

```rapid
VAR egmident egmID1;

PROC runEGM()
  EGMGetId egmID1;
  EGMSetupUC ROB_1, egmID1, "default", "UCdevice" \Joint;
  EGMActJoint egmID1 \Tool:=tool0 \WObj:=wobj0;   ! plus filter/deviation args
  EGMRunJoint egmID1, EGM_STOP_HOLD;               ! plus condition/ramp args
  EGMReset egmID1;
ENDPROC
```

**UR streaming loop with ur_rtde.**

```python
import numpy as np
from rtde_control import RTDEControlInterface as RTDEControl
from rtde_receive import RTDEReceiveInterface as RTDEReceive

ip = "192.168.0.10"
rtde_c, rtde_r = RTDEControl(ip), RTDEReceive(ip)
dt = 1.0 / 500
q0 = np.array(rtde_r.getActualQ())

try:
    for k in range(1000):
        t_start = rtde_c.initPeriod()
        q = q0.copy()
        q[0] += 0.2 * np.sin(2 * np.pi * 0.25 * k * dt)   # starts continuous at q0
        rtde_c.servoJ(q.tolist(), 0.0, 0.0, dt, 0.1, 300)
        rtde_c.waitPeriod(t_start)
finally:
    rtde_c.servoStop()
    rtde_c.stopScript()
```

The peak commanded joint speed is $0.2 \cdot 2\pi \cdot 0.25 \approx 0.31$ rad/s. A general-purpose OS can miss deadlines, so for production, run streaming code on a real-time-capable host.

**Franka FCI (libfranka) joint position callback.**

```cpp
#include <franka/robot.h>
#include <cmath>

int main() {
  franka::Robot robot("192.168.1.2");
  franka::RobotState init = robot.readOnce();
  double t = 0.0;
  robot.control([&](const franka::RobotState&, franka::Duration period)
                    -> franka::JointPositions {
    t += period.toSec();
    franka::JointPositions out(init.q);
    out.q[0] += 0.1 * (1.0 - std::cos(M_PI * 0.25 * t)) / 2.0;
    if (t >= 4.0) return franka::MotionFinished(out);
    return out;
  });
}
```

The callback is invoked every 1 ms and must complete well inside that period.

#### 6.3 On-controller Extensions (Tier 4)

| Mechanism | Vendor | Language | Notes |
| --- | --- | --- | --- |
| KAREL | FANUC | Pascal-like, compiled | Background tasks, custom protocols, option dependent |
| MotoPlus | Yaskawa | C/C++ | Runs under the controller's RTOS. A faulty application can affect the controller [Inference] |
| Sunrise Java API | KUKA | Java | LBR iiwa. Real-time threading rules apply |
| URCaps | UR | Java / containerized (newer) | UI extensions and daemon services |
| RAPID/KRL libraries | ABB/KUKA | Native | Share modules and function libraries across projects |

```java
public class PickPlace extends RoboticsAPIApplication {
  @Inject private LBR lbr;
  @Inject @Named("Gripper") private Tool tool;

  @Override
  public void run() {
    tool.attachTo(lbr.getFlange());
    lbr.move(ptp(getApplicationData().getFrame("/P1")).setJointVelocityRel(0.3));
    lbr.move(lin(getApplicationData().getFrame("/P2")).setCartVelocity(100));
  }
}
```

**Key Points**

- Streaming interfaces apply corrections or setpoints that the controller's own limits and safety still clamp.
- Controller-side execution gives lower latency than any network path, but ties code to one vendor runtime and release.

---

### 7. Designing Real-time Streaming Loops

#### 7.1 Timing Budget

For each cycle of period $T_{cycle}$, the external round trip must satisfy:

$$t_{net,up} + t_{compute} + t_{net,down} + t_{jitter} < T_{cycle}$$

A stale or missing reply is typically treated as a fault after a configurable number of misses.

Latency also bounds tracking accuracy. For a target moving at speed $v$, the lag error is approximately:

$$e \approx v\, t_{latency}$$

For a visual-servoing loop modelled as an integrator with gain $K$ and pure delay $\tau$, the open loop is $L(s) = K e^{-s\tau}/s$. The phase margin is positive only when:

$$K\tau < \frac{\pi}{2}$$

So the delay in the streaming path directly limits the achievable loop gain.

#### 7.2 Smoothing and Limiting

A first-order low-pass filter on commands:

$$y_k = \alpha x_k + (1-\alpha)\,y_{k-1}, \quad 0 < \alpha \le 1$$

A velocity- and acceleration-limited step keeps streamed setpoints inside what the arm can follow:

```python
import numpy as np

def rate_limit(q_prev, v_prev, q_target, v_max, a_max, dt):
    v_des = np.clip((q_target - q_prev) / dt, -v_max, v_max)
    dv = np.clip(v_des - v_prev, -a_max * dt, a_max * dt)
    v = v_prev + dv
    return q_prev + v * dt, v
```

This simple limiter does not guarantee stopping within a given distance. Add look-ahead braking if the target can change abruptly.

#### 7.3 Trapezoidal Motion Timing

For a move of distance $d$ with limits $v_{max}$ and $a_{max}$, when $d \ge v_{max}^2/a_{max}$ (the profile reaches cruise speed):

$$T = \frac{d}{v_{max}} + \frac{v_{max}}{a_{max}}$$

Otherwise the profile is triangular:

$$T = 2\sqrt{\frac{d}{a_{max}}}$$

Vendor planners add blending, look-ahead, and jerk limiting, so use these formulas only for first-order cycle-time estimates.

```mermaid
sequenceDiagram
    participant C as Vendor Controller
    participant E as External PC
    loop Every interpolation cycle
        C->>E: State message with cycle timestamp
        E->>E: Compute correction, apply limits and filters
        E->>C: Correction echoing cycle timestamp
        C->>C: Clamp correction, add to interpolated path
    end
    Note over C,E: Missed or late replies trigger stop or hold after a configured count
```

**Key Points**

- Treat the network and the external host as part of the control loop. Dedicated NICs, direct cabling, CPU isolation, and real-time scheduling reduce jitter.
- Always implement external-side limiting. Do not rely only on controller-side clamps.
- Define explicit behavior for loss of communication: hold, controlled stop, or safe retract.

---

### 8. Middleware, Standards, and Framework Integration

#### 8.1 ROS and ROS 2 Drivers

| Vendor | Common open-source or vendor-supported driver packages |
| --- | --- |
| Universal Robots | `Universal_Robots_ROS2_Driver` (`ur_robot_driver`) |
| ABB | `abb_robot_driver`, `abb_libegm`, community `abb_ros2` |
| KUKA | `kuka_drivers` (RSI, EKI, FRI variants), older `kuka_rsi_hw_interface` |
| FANUC | ROS-Industrial `fanuc` package |
| Yaskawa | ROS-Industrial `motoman` package |
| Franka | `franka_ros2` |

Most expose a `ros2_control` hardware interface so that controllers and MoveIt operate on a uniform command/state interface.

```cpp
class VendorSystem : public hardware_interface::SystemInterface {
public:
  CallbackReturn on_init(const hardware_interface::HardwareInfo & info) override;
  std::vector<hardware_interface::StateInterface> export_state_interfaces() override;
  std::vector<hardware_interface::CommandInterface> export_command_interfaces() override;
  CallbackReturn on_activate(const rclcpp_lifecycle::State &) override;
  CallbackReturn on_deactivate(const rclcpp_lifecycle::State &) override;
  hardware_interface::return_type read(const rclcpp::Time &, const rclcpp::Duration &) override;
  hardware_interface::return_type write(const rclcpp::Time &, const rclcpp::Duration &) override;
};
```

Interface export method signatures changed across recent ROS 2 distributions. Check the API of the distribution in use. [Unverified for specific distro]

#### 8.2 Standards That Reduce Lock-in

| Standard | Relevance |
| --- | --- |
| IEC 61131-3 with PLCopen Motion Control (Part 4 for robotics) | PLC-centric programming of robots through vendor or third-party libraries |
| OPC UA for Robotics (OPC 40010 family) | Vendor-neutral information model for robot state, program, and safety status |
| ISO 8373 | Robot vocabulary |
| ISO 9787 | Coordinate systems and motion nomenclature |
| ISO 9283 | Performance criteria (accuracy and repeatability) |
| ISO 10218-1 / -2 | Industrial robot and robot system safety (revised editions published in 2025; confirm the edition required in your jurisdiction) |

Several PLC and motion platforms (for example Beckhoff TwinCAT, B&R mapp, CODESYS) provide kinematics runtimes and vendor-specific robot function blocks, which let a PLC be the single programming environment. Capabilities and supported robot models vary by product and version.

#### 8.3 Canonical Abstraction Layer

An anti-corruption layer keeps vendor concepts out of application logic.

```mermaid
classDiagram
    class RobotDriver {
        \<\<interface\>\>
        +connect()
        +joint_positions()
        +tcp_pose()
        +move_l(target, speed, accel)
        +set_digital_out(index, value)
        +stop()
    }
    class URDriver
    class ABBDriver
    class KUKADriver
    class FANUCDriver
    class FakeDriver
    RobotDriver <|-- URDriver
    RobotDriver <|-- ABBDriver
    RobotDriver <|-- KUKADriver
    RobotDriver <|-- FANUCDriver
    RobotDriver <|-- FakeDriver
```

**Example**

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
import numpy as np
from scipy.spatial.transform import Rotation as R

@dataclass(frozen=True)
class CartesianPose:
    position_m: np.ndarray        # shape (3,), metres
    orientation: R                # canonical orientation object
    frame: str = "base"

class RobotDriver(ABC):
    @abstractmethod
    def connect(self) -> None: ...
    @abstractmethod
    def joint_positions(self) -> np.ndarray: ...      # radians
    @abstractmethod
    def tcp_pose(self) -> CartesianPose: ...
    @abstractmethod
    def move_l(self, target: CartesianPose, speed_mps: float,
               accel_mps2: float) -> None: ...
    @abstractmethod
    def set_digital_out(self, index: int, value: bool) -> None: ...
    @abstractmethod
    def stop(self) -> None: ...

class URDriver(RobotDriver):
    def __init__(self, ip: str):
        self.ip = ip

    def connect(self):
        from rtde_control import RTDEControlInterface
        from rtde_receive import RTDEReceiveInterface
        from rtde_io import RTDEIOInterface
        self._c = RTDEControlInterface(self.ip)
        self._r = RTDEReceiveInterface(self.ip)
        self._io = RTDEIOInterface(self.ip)

    def joint_positions(self):
        return np.array(self._r.getActualQ())

    def tcp_pose(self):
        p = self._r.getActualTCPPose()
        return CartesianPose(np.array(p[:3]), R.from_rotvec(p[3:]))

    def move_l(self, target, speed_mps, accel_mps2):
        pose = [*target.position_m, *target.orientation.as_rotvec()]
        self._c.moveL(pose, speed_mps, accel_mps2, False)

    def set_digital_out(self, index, value):
        self._io.setStandardDigitalOut(index, value)

    def stop(self):
        self._c.stopL(2.0)

def abb_robtarget_to_pose(trans_mm, quat_wxyz) -> CartesianPose:
    w, x, y, z = quat_wxyz
    return CartesianPose(np.asarray(trans_mm) / 1000.0, R.from_quat([x, y, z, w]))
```

Unit and convention conversions live only inside adapters, such as `abb_robtarget_to_pose`.

---

### 9. Safety, Reliability, and Cybersecurity

#### 9.1 Safety Architecture

- The certified safety controller enforces functions such as emergency stop, Safe Torque Off (STO), Safe Stop 1 and 2 (SS1, SS2), Safely Limited Speed (SLS), and Safe Operating Stop (SOS).
- Operating modes (manual reduced speed, manual full speed, automatic, external) are selected at the pendant or a safety-rated selector. Remote commands cannot legitimately bypass them.
- Collaborative operation (speed and separation monitoring, power and force limiting, hand guiding, safety-rated monitored stop) is implemented in controller safety configuration, not in the external application.
- Safety configuration is checksummed or password protected, and changes require revalidation.

**Key Points**

- Never use an external API as a substitute for a safety function.
- Define streaming-loop watchdog behavior and verify stopping distances at the highest commanded speed.
- The risk assessment must cover the whole system, including the external software, tooling, and payloads.

#### 9.2 Reliability Patterns

- Heartbeat and sequence numbers on every external link, with defined timeout behavior.
- Idempotent commands and explicit acknowledgements in request/response protocols, since duplicate delivery on retry is possible.
- Controller-side programs kept small, deterministic, and version-controlled. Backup and restore are routine operations.
- Explicit state machines for controller modes (powered, brakes released, program running, faulted) rather than inferred state.

#### 9.3 Cybersecurity

| Concern | Practice |
| --- | --- |
| Unauthenticated services (for example, plain-text dashboard or script ports) | Isolate on a dedicated robot network. Do not expose to office or internet networks |
| Default credentials | Change at commissioning. Use per-user roles where the controller supports them (for example, RobotWare user authorization) |
| Remote maintenance | VPN or secure gateway with logging. No direct port forwarding |
| Transport security | Prefer HTTPS and OPC UA with signing/encryption where available |
| Program integrity | Source control, signed releases, controlled backups |
| Governance | Segment per IEC 62443 zones and conduits |

---

### 10. Simulation, Testing, and Verification

#### 10.1 Virtual Controllers

| Vendor | Tool | Note |
| --- | --- | --- |
| ABB | RobotStudio with virtual controller | Runs actual RobotWare, so RAPID behavior is close to real |
| KUKA | OfficeLite, KUKA.Sim | OfficeLite emulates the KRC software |
| FANUC | ROBOGUIDE | Virtual robot with offline programming |
| Yaskawa | MotoSim EG-VRC | Virtual robot controller |
| Universal Robots | URSim | Official simulator, Docker-friendly |
| Stäubli, Mitsubishi, Denso | Respective suites | Vendor specific |

Virtual controllers typically do not reproduce real network jitter, safety hardware, or dynamics. [Inference]

#### 10.2 Test Strategy

1. **Unit tests** with a fake driver, to verify application logic and unit/frame conversions without hardware.
2. **Contract tests** that run the same scenario suite against each adapter, to confirm identical canonical behavior.
3. **Virtual-controller integration tests** in CI.
4. **Hardware-in-the-loop** at reduced speed (manual reduced-speed mode).
5. **Acceptance tests** at full speed after safety validation.

```python
class FakeDriver(RobotDriver):
    def __init__(self):
        self.log = []
    def connect(self): pass
    def joint_positions(self): return np.zeros(6)
    def tcp_pose(self): return CartesianPose(np.zeros(3), R.identity())
    def move_l(self, target, speed_mps, accel_mps2):
        self.log.append(("move_l", target.position_m.copy()))
    def set_digital_out(self, index, value):
        self.log.append(("do", index, value))
    def stop(self): self.log.append(("stop",))

def pick(driver, pose, approach_m=0.1):
    above = CartesianPose(pose.position_m + np.array([0, 0, approach_m]),
                          pose.orientation)
    driver.move_l(above, 0.25, 0.5)
    driver.move_l(pose, 0.05, 0.2)
    driver.set_digital_out(0, True)
    driver.move_l(above, 0.25, 0.5)

def test_pick_sequence():
    d = FakeDriver()
    pick(d, CartesianPose(np.array([0.5, 0.1, 0.3]), R.identity()))
    kinds = [e[0] for e in d.log]
    assert kinds == ["move_l", "move_l", "do", "move_l"]
```

#### 10.3 ISO 9283 Performance Verification

Pose accuracy and repeatability are measured over $n$ repeated visits to a target.

With measured mean position $(\bar{x},\bar{y},\bar{z})$ and commanded position $(x_c,y_c,z_c)$:

$$AP_P = \sqrt{(\bar{x}-x_c)^2 + (\bar{y}-y_c)^2 + (\bar{z}-z_c)^2}$$

Repeatability uses the distance of each visit from the mean, $l_j = \sqrt{(x_j-\bar{x})^2+(y_j-\bar{y})^2+(z_j-\bar{z})^2}$:

$$RP_l = \bar{l} + 3S_l, \quad \bar{l} = \frac{1}{n}\sum_{j=1}^{n} l_j, \quad S_l = \sqrt{\frac{\sum_{j=1}^{n}(l_j-\bar{l})^2}{n-1}}$$

Compare measured values against the controller datasheet and the process tolerance. Manufacturer repeatability specs usually describe unloaded, nominal-condition tests.

---

### 11. Selection Criteria and Lock-in Mitigation

#### 11.1 Weighted Evaluation

A simple decision matrix scores each candidate vendor $j$ against criteria $i$ with weights $w_i$ and scores $s_{ij}$:

$$S_j = \sum_{i} w_i\, s_{ij}, \quad \sum_i w_i = 1$$

| Criterion | Questions to answer |
| --- | --- |
| Payload, reach, repeatability | Does the arm meet process geometry and accuracy? |
| Interface openness | Is a real-time streaming option available? What does it cost? |
| Licensing | Which features are separately licensed options? |
| Simulation fidelity | Is there a virtual controller usable in CI? |
| Safety | Which certified safety functions and collaborative modes are built in? |
| Skills and ecosystem | Are integrators and engineers available for this language? |
| Lifecycle | Controller generation roadmap, spare parts, long-term support |
| Cybersecurity | Authentication, encryption, patch cadence |
| ROS / PLC integration | Maintained drivers or function-block libraries? |

#### 11.2 Thin versus Thick Controller Programs

| Aspect | Thin controller (logic outside) | Thick controller (logic on controller) |
| --- | --- | --- |
| Portability | High | Low |
| Latency for local decisions | Higher | Lower |
| Testability | Strong (software in CI) | Weaker |
| Failure behavior when link drops | Must be designed explicitly | Program continues autonomously |
| Operator familiarity | Lower for vendor-trained staff | Higher |

A common compromise is a thin, parameterized controller program (motion primitives, I/O handshakes, error handling) driven by a richer external orchestrator.

#### 11.3 Mitigation Practices

- Keep one canonical data model for poses, frames, tools, payloads, and I/O maps, and generate vendor-specific files from it.
- Store tool, work-object, and payload definitions as versioned data, not hard-coded in programs.
- Pin controller software versions and option packages, and test upgrades on a virtual controller first.
- Avoid leaking vendor types into application code.
- Document the options required for each interface (for example, streaming licenses).

---

### 12. Common Pitfalls and Troubleshooting

| Symptom | Likely causes | Remedy |
| --- | --- | --- |
| Robot moves to the wrong orientation | Quaternion order, Euler convention, or rotation vector mismatch | Test with known poses. Convert only in adapters |
| Positions off by a factor of 1000 or 57.3 | mm vs m or deg vs rad | Enforce SI units in the canonical API |
| Motion stops after several seconds of streaming | Missed cycle replies or echo timestamp not matched | Reduce jitter, verify echo of cycle counter, check watchdog settings |
| Jerky streamed motion | Unfiltered or discontinuous setpoints, thread scheduling jitter | Apply rate limiting and filtering, use real-time scheduling |
| Path deviation or collision-detection triggers | Wrong payload or tool center point | Re-identify payload and recalibrate TCP |
| Unreachable target or configuration flip | Wrong configuration/turn data for Cartesian target | Provide explicit configuration, check joint limits and singularities |
| Command ignored | Wrong operating mode, program not in external/remote mode, mastership not held | Check mode and remote-control permissions |
| Blended path cuts corners | Large zone/CNT/approximation values | Reduce blending, use `fine` at critical points |
| Interface unavailable | Missing licensed option or disabled service | Verify installed options and service settings |
| Intermittent connection loss | Shared network, switch buffering, power management on the PC | Use a dedicated link and disable NIC power saving |

---

### 13. Worked Example: Multi-vendor Cell Orchestration

**Scenario.** A cell contains a UR e-Series arm that loads parts and an industrial arm from another vendor that machine-tends. A cell orchestrator coordinates them over a canonical API.

**Design decisions**

1. Tier 1 and 2 control only. Each arm runs its own thin vendor program, and the orchestrator dispatches jobs and exchanges handshake bits.
2. Canonical SI units and a single world frame, with calibrated base transforms $T_{world}^{base_k}$ stored as data.
3. Handshake signals for the shared handover zone are wired as hardwired safety-rated or fieldbus I/O, never inferred from software state alone.
4. A fake-driver test suite and per-vendor virtual-controller runs gate every release.

**Orchestrator logic**

```python
def handover(loader: RobotDriver, tender: RobotDriver,
             part_pose_world: CartesianPose, T_w_base_loader, T_w_base_tender):
    # Convert world-frame target into each robot's base frame (4x4 matrices)
    def to_base(T_w_base, pose_w):
        T_w_p = np.eye(4)
        T_w_p[:3, :3] = pose_w.orientation.as_matrix()
        T_w_p[:3, 3] = pose_w.position_m
        T_b_p = np.linalg.inv(T_w_base) @ T_w_p
        return CartesianPose(T_b_p[:3, 3], R.from_matrix(T_b_p[:3, :3]), "base")

    loader.move_l(to_base(T_w_base_loader, part_pose_world), 0.1, 0.3)
    loader.set_digital_out(1, True)           # signal: part presented
    # wait on the tender's "ready" input through the PLC or fieldbus, with timeout
    tender.move_l(to_base(T_w_base_tender, part_pose_world), 0.1, 0.3)
    tender.set_digital_out(0, True)           # grip
    loader.set_digital_out(0, False)          # release
```

In production, the wait on shared signals needs timeouts, interlocks, and an explicit fault path to a defined safe state.

**Conclusion**

Vendor robot controllers provide certified safety, high-quality motion, and deeply optimized servo control, at the cost of heterogeneous languages, conventions, interfaces, and licensing. A sound architecture selects the lowest interface tier that meets requirements, keeps vendor specifics inside adapter layers, normalizes units and frames to a canonical model, treats safety as a controller-owned function, and tests against virtual controllers and fake drivers before touching hardware.

---

**Related Topics**

- ROS 2 `ros2_control` hardware interfaces and MoveIt integration
- OPC UA for Robotics information model (OPC 40010)
- PLCopen Motion Control Part 4 and PLC-based robot kinematics
- Real-time Linux (PREEMPT_RT), network determinism, and Time-Sensitive Networking
- Functional safety (ISO 13849, IEC 62061) and robot safety standards (ISO 10218, ISO/TS 15066)
- Industrial cybersecurity for robot cells (IEC 62443)
- Digital twins and offline programming workflows
- Robot calibration (kinematic, TCP, hand-eye) and ISO 9283 testing
- Open-architecture and software-defined robot controllers

**Next Steps**

- Select one target vendor and implement a minimal adapter with unit and frame conversion tests.
- Stand up the vendor's virtual controller in CI and run the contract test suite against it.
- Prototype a streaming loop with strict limiting and watchdog behavior at reduced speed.
- Document the interface options, licenses, ports, and software versions required for the cell.