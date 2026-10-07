## Robot Controller Integration and Tool Data Configuration


### Introduction

A robot controller cannot move or protect an end-effector it knows nothing about. **Tool data configuration** is the process of telling the controller what the tool is (geometry, mass, inertia) and what the tool does (I/O, communication, state). **Controller integration** is the engineering of the electrical, software, and procedural links that let the robot program command the tool and read its feedback.

Three bodies of information are involved:

1. **Tool geometry:** the **Tool Center Point (TCP)**, a coordinate frame fixed to the tool that the controller drives along programmed paths. Its offset and orientation relative to the mounting flange define where "the tool" is.
2. **Tool load:** mass, center of gravity (CoG), and moments of inertia of the tool and of any carried workpiece. The controller uses them in dynamics compensation, collision and force detection, and limit checks.
3. **Tool interface:** the signals, protocols, and logic that actuate and monitor the tool (digital I/O, serial, fieldbus, or vendor plug-ins), including handshakes, timeouts, and safe states.

Errors in any of the three show up as positional inaccuracy, vibration, false protective stops, overloaded gearboxes, or a tool that drops its part.

**Key Points**

- Tool data has two independent halves: a **frame** (where is the tool tip?) and a **load** (what does the tool weigh and where is its CoG?). Vendors store them together or separately.
- Units, reference frames, and orientation notations differ by vendor, and mixing them is among the most common sources of commissioning errors.
- Tool data that is wrong but plausible is more dangerous than tool data that is obviously absent, because the robot appears to work.
- Behavior of specific controllers varies by software version, so confirm syntax and defaults against the manual for your release.

---

### Integration Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" width="900" height="480" role="img" aria-labelledby="t4">
<title id="t4">(svg_diagram) Controller-to-Tool Integration Layers</title>
<rect x="0" y="0" width="900" height="480" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">(svg_diagram) Controller-to-Tool Integration Layers</text>
<rect x="30" y="55" width="560" height="60" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="310" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Robot Program</text>
<text x="310" y="102" text-anchor="middle" font-size="12" font-family="Arial, sans-serif" fill="#111111">Motion instructions, tool and load selection, tool action routines</text>
<rect x="30" y="135" width="270" height="95" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="165" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tool Data</text>
<text x="165" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Frame: TCP offset + orientation</text>
<text x="165" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Load: mass, CoG, inertia</text>
<rect x="320" y="135" width="270" height="95" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="455" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tool Interface Logic</text>
<text x="455" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Command / feedback handshakes</text>
<text x="455" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Timeouts, interlocks, safe states</text>
<rect x="30" y="250" width="270" height="95" rx="8" fill="#ede9fe" stroke="#5b21b6" stroke-width="2" />
<text x="165" y="277" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Motion Control Core</text>
<text x="165" y="299" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Kinematics, dynamics model</text>
<text x="165" y="319" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Collision / force estimation</text>
<rect x="320" y="250" width="270" height="95" rx="8" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="455" y="277" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Safety Configuration</text>
<text x="455" y="299" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tool speed and force limits</text>
<text x="455" y="319" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tool geometry and zones</text>
<rect x="30" y="365" width="560" height="80" rx="8" fill="#e2e8f0" stroke="#334155" stroke-width="2" />
<text x="310" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Physical Channels</text>
<text x="310" y="414" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Wrist I/O | Controller I/O | Serial (RS-485) | Fieldbus | Vendor plug-in</text>
<text x="310" y="432" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Signals to and from the end-effector</text>
<rect x="680" y="200" width="190" height="130" rx="8" fill="#ede9fe" stroke="#5b21b6" stroke-width="2" />
<text x="775" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">End-Effector</text>
<text x="775" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Gripper, tool, sensors</text>
<text x="775" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">+ carried workpiece</text>
<line x1="592" y1="405" x2="678" y2="290" stroke="#334155" stroke-width="2" marker-end="url(#arr4)" />
<line x1="590" y1="85" x2="650" y2="85" stroke="#334155" stroke-width="1" />
<line x1="650" y1="85" x2="650" y2="260" stroke="#334155" stroke-width="1" />
<line x1="650" y1="260" x2="678" y2="260" stroke="#334155" stroke-width="2" marker-end="url(#arr4)" />
<text x="700" y="180" font-family="Arial, sans-serif" font-size="11" fill="#111111">Motion path</text>
<text x="700" y="195" font-family="Arial, sans-serif" font-size="11" fill="#111111">defined at the TCP</text>
</svg>

---

### Tool Data Fundamentals

#### The Frame Chain

The controller computes where the TCP is by chaining transforms. With the flange pose in the robot base frame ${}^{B}T_{F}$ (from forward kinematics) and the configured tool transform ${}^{F}T_{T}$:

$${}^{B}T_{T} = {}^{B}T_{F} \cdot {}^{F}T_{T}$$

Programmed targets are TCP poses. The controller solves inverse kinematics for the flange pose that places the TCP at the target:

$${}^{B}T_{F} = {}^{B}T_{T} \cdot \left({}^{F}T_{T}\right)^{-1}$$

If ${}^{F}T_{T}$ is wrong, every programmed point is reached with the wrong flange pose, so the tool tip lands off target. Reorientation moves reveal the problem most clearly, because the TCP should stay fixed while the flange swings around it.

#### What the Controller Needs

| Parameter | Description | Used for |
| --- | --- | --- |
| **TCP translation** | Offset (x, y, z) from flange origin to tool tip | Path accuracy, jogging about the tip |
| **TCP orientation** | Tool axes relative to flange axes | Approach direction, reorientation |
| **Mass** | Tool plus carried load | Gravity compensation, collision and force detection, limit checks |
| **Center of gravity** | Position of the mass center | Static torque on the wrist axes |
| **Inertia tensor** | Rotational mass distribution | Dynamic compensation on fast reorientation |
| **Hold mode** | Robot holds the tool vs. tool is stationary | Stationary-TCP processes (for example sealing or deburring against a fixed tool) |
| **Geometry for safety** | Tool sphere or shape, extent beyond the flange | Safety zone and speed monitoring |

#### Reference Frames Differ by Vendor

| Controller family | TCP stored as | CoG reference | Mass and inertia units | Orientation notation |
| --- | --- | --- | --- | --- |
| **ABB (RAPID)** | `tooldata`: `robhold`, `tframe` (trans, rot), `tload` (mass, cog, aom, ix, iy, iz) | Tool coordinate system **[verify in the ABB manual]** | kg, mm for positions, kg·m² for inertia **[verify; see warning below]** | Quaternion `[q1,q2,q3,q4]` (w, x, y, z) |
| **KUKA (KRL)** | `TOOL_DATA[1..16]` assigned via `$TOOL` | Flange **[verify]** | kg, mm, kg·m² | `A, B, C` Euler angles in degrees |
| **FANUC** | `UTOOL[n]` frame, selected with `UTOOL_NUM` | Mechanical interface (flange) **[verify]** | kg, mm, kg·cm² or kg·m² depending on the screen and version **[verify]** | `W, P, R` in degrees |
| **Universal Robots** | TCP pose via installation or `set_tcp()` | Offset from the tool mount (flange), in tool-flange axes | kg, m, kg·m² | Pose vector `p[x,y,z,rx,ry,rz]` (rotation vector, radians) |

The ABB tooldata structure combines a tool frame (`tframe`) and tool load (`tload` with mass, center of gravity, axes-of-moment orientation, and the three inertia values) in one data type. One third-party article lists the inertia values in kg·mm², whereas ABB reference documentation expresses them in kg·m². **[Unverified]**: confirm the unit on your controller before entering CAD-derived inertia, since the two differ by a factor of one million.

On UR controllers, the payload CoG is specified as an offset in meters from the tool mount in the tool-flange axes. KUKA documentation and application notes show the pattern of defining a TOOL and BASE and referencing them through `$TOOL` and `$BASE`, with tools stored in numbered `TOOL_DATA` entries calibrated from the Start-up, Calibrate, Tool menu. KUKA tool data arrays typically run from 1 to 16.

**Key Points**

- The CoG reference frame is a classic trap: a CoG measured from the flange must be shifted by the TCP offset before entering it on a controller that references the tool frame.
- Always record units next to every number you take from CAD.

---

### Orientation Notation Across Vendors

The same physical orientation appears as a different set of numbers on each controller. The KUKA `A, B, C` convention is a ZYX Euler sequence with

$$R = R_z(A)\,R_y(B)\,R_x(C)$$

The FANUC `W, P, R` angles describe rotation about fixed X, Y, Z axes, which produces the same matrix with `W = C`, `P = B`, `R = A`. ABB uses a unit quaternion, and UR uses an axis-angle rotation vector whose direction is the rotation axis and whose length is the angle in radians.

The following script converts one orientation into all four notations and was executed to produce the output shown.

```python
import numpy as np

def Rx(a): c, s = np.cos(a), np.sin(a); return np.array([[1,0,0],[0,c,-s],[0,s,c]])
def Ry(a): c, s = np.cos(a), np.sin(a); return np.array([[c,0,s],[0,1,0],[-s,0,c]])
def Rz(a): c, s = np.cos(a), np.sin(a); return np.array([[c,-s,0],[s,c,0],[0,0,1]])

def quat_from_R(R):
    w = np.sqrt(max(0, 1 + R[0,0] + R[1,1] + R[2,2])) / 2
    x = np.sqrt(max(0, 1 + R[0,0] - R[1,1] - R[2,2])) / 2
    y = np.sqrt(max(0, 1 - R[0,0] + R[1,1] - R[2,2])) / 2
    z = np.sqrt(max(0, 1 - R[0,0] - R[1,1] + R[2,2])) / 2
    x = np.copysign(x, R[2,1] - R[1,2]); y = np.copysign(y, R[0,2] - R[2,0]); z = np.copysign(z, R[1,0] - R[0,1])
    return np.array([w, x, y, z])

def rotvec_from_R(R):
    th = np.arccos(np.clip((np.trace(R) - 1) / 2, -1, 1))
    if th < 1e-9: return np.zeros(3)
    k = np.array([R[2,1]-R[1,2], R[0,2]-R[2,0], R[1,0]-R[0,1]]) / (2*np.sin(th))
    return k * th

def zyx_from_R(R):                       # R = Rz(A) Ry(B) Rx(C)
    B = -np.arcsin(np.clip(R[2,0], -1, 1))
    A = np.arctan2(R[1,0], R[0,0]); C = np.arctan2(R[2,1], R[2,2])
    return np.degrees([A, B, C])

A_, B_, C_ = np.radians([30, 45, 10])
R = Rz(A_) @ Ry(B_) @ Rx(C_)
print("KUKA  A,B,C (deg)     :", np.round(zyx_from_R(R), 3))
a, b_, c = zyx_from_R(R)
print("FANUC W,P,R (deg)     :", np.round([c, b_, a], 3), "(W=C, P=B, R=A)")
print("ABB   quaternion wxyz :", np.round(quat_from_R(R), 5))
print("UR    rotation vec (rad):", np.round(rotvec_from_R(R), 5))
```

**Output:**

```text
KUKA  A,B,C (deg)     : [30. 45. 10.]
FANUC W,P,R (deg)     : [10. 45. 30.] (W=C, P=B, R=A)
ABB   quaternion wxyz : [ 0.89764 -0.02089  0.38908  0.20599]
UR    rotation vec (rad): [-0.04327  0.80584  0.42664]
```

A quaternion and its negation describe the same rotation, so a controller may display either sign. Confirm the convention for your software version before pasting numbers between systems.

---

### Defining the TCP

#### Methods

| Method | Procedure | Strength | Limitation |
| --- | --- | --- | --- |
| **CAD-derived numeric entry** | Read the tip offset from the tool model and type it in | Fast, repeatable, no robot time | Ignores manufacturing and assembly error |
| **Pivot (multi-point) calibration** | Touch one fixed reference point from several flange orientations | Finds the tip position to well below a millimeter with good pose spread | Needs a sharp reference and careful jogging |
| **Orientation calibration** | Add points along the tool's Z and X directions to define axes | Defines tool axes, not just the origin | Operator-dependent alignment |
| **Probe or fixture based** | Touch a calibrated fixture automatically | Repeatable, suited to frequent tool changes | Needs hardware |
| **Vision or laser measurement** | Measure the tool position with an external sensor | Highest accuracy, tracks wear | Cost and setup effort |

Controller wizards typically implement the pivot method as a "4-point" TCP measurement, followed by an orientation step for the tool axes. Specific point counts and acceptance thresholds vary by controller and version.

#### Pivot Calibration Mathematics

If the tool tip stays at a fixed point $q$ in the base frame while the flange takes poses $(R_i, p_i)$, then for every pose

$$p_i + R_i\,t = q$$

where $t$ is the unknown tip offset in the flange frame. Rearranged, this is a linear least-squares problem in the six unknowns $(t, q)$:

$$\begin{bmatrix} R_i & -I \end{bmatrix} \begin{bmatrix} t \\ q \end{bmatrix} = -p_i$$

Stacking all poses gives an overdetermined system. The condition of the system, and therefore the accuracy, depends on **how different the flange orientations are**. Poses that differ only by small rotations about one axis leave $t$ poorly determined.

The following simulation uses eight poses with 0.2 mm position noise and was executed to produce the output below.

```python
import numpy as np

def rot_from_rotvec(r):
    th = np.linalg.norm(r)
    if th < 1e-12:
        return np.eye(3)
    k = r / th
    K = np.array([[0, -k[2], k[1]], [k[2], 0, -k[0]], [-k[1], k[0], 0]])
    return np.eye(3) + np.sin(th) * K + (1 - np.cos(th)) * K @ K

rng = np.random.default_rng(7)
t_true = np.array([0.012, -0.008, 0.185])      # tool tip in flange frame (m)
q_true = np.array([0.55, 0.10, 0.30])          # fixed pivot point in base frame (m)
poses = []
for _ in range(8):
    R = rot_from_rotvec(rng.normal(scale=0.7, size=3))
    p = q_true - R @ t_true + rng.normal(scale=0.0002, size=3)   # 0.2 mm noise
    poses.append((R, p))

A = np.vstack([np.hstack([R, -np.eye(3)]) for R, _ in poses])
b = np.concatenate([-p for _, p in poses])
x, *_ = np.linalg.lstsq(A, b, rcond=None)
t_est, q_est = x[:3], x[3:]
res = (A @ x - b).reshape(-1, 3)

print("True tool offset (mm)     :", np.round(t_true * 1000, 2))
print("Estimated tool offset (mm):", np.round(t_est * 1000, 2))
print("Estimated pivot (mm)      :", np.round(q_est * 1000, 2))
print(f"RMS residual: {np.sqrt((res**2).sum(axis=1).mean())*1000:.3f} mm")
print(f"Tool offset error: {np.linalg.norm(t_est - t_true)*1000:.3f} mm")
```

**Output:**

```text
True tool offset (mm)     : [ 12.  -8. 185.]
Estimated tool offset (mm): [ 12.01  -8.03 185.01]
Estimated pivot (mm)      : [549.89  99.97 299.98]
RMS residual: 0.228 mm
Tool offset error: 0.036 mm
```

The RMS residual is a useful quality indicator: it approximates the combined noise of the robot and the operator's touch. A large residual means the tip moved during measurement, the reference was not fixed, or the tool is not rigid.

#### Orientation Error Amplification

An angular error $\Delta\theta$ in the tool axes displaces the tip by roughly

$$\epsilon \approx L \cdot \Delta\theta$$

For a 1° error: 1.75 mm at 100 mm tool length, 3.49 mm at 200 mm, and 6.98 mm at 400 mm. Long tools such as probes, welding torches, and extended grippers therefore need orientation calibration, not just a tip offset.

#### Stationary TCP

For processes where the robot carries the workpiece to a fixed tool, the tool is flagged as not held by the robot. One ABB-oriented reference describes setting the tool's hold flag to false for a stationary TCP, with the work object carried by the robot. The carried workpiece mass is then handled through load data.

**Key Points**

- Verify a new TCP by **reorientation**: jog about the TCP in tool coordinates and watch the tip. It must stay put.
- Re-measure after any crash, tool change, or finger replacement, and periodically for wear-prone tools.
- Record TCP values and the measurement date with the tool's documentation.

---

### Load Data: Mass, Center of Gravity, Inertia

#### Why It Matters

Controllers use the active load to compute gravity and inertial torques for the joints. UR documentation states that the robot uses the active payload and CoG to control the joint motors correctly during freedrive, jogging, and program execution, and that the installation-level values apply when a program starts and when moving the robot outside program execution.

Consequences of wrong load data:

- **Underestimated mass or misplaced CoG:** sag in freedrive, tracking error, premature or missing collision detection, and overload of wrist and forearm gearboxes.
- **Overestimated mass:** conservative speed and acceleration limits, false protective stops, and degraded force-sensing accuracy.
- **Wrong inertia:** vibration and overshoot during fast reorientation of long or heavy tools.

An ABB community discussion makes a related point: a load setting cannot substitute for process forces. Inflating the mass to account for a tool pressing on a part does not compensate the force and may damage the wrist gearboxes. Use correct load data from an identification routine on the real tool and real load, and handle process forces separately.

#### Static Torque Sensitivity

The static gravity torque at a joint from a mass $m$ whose CoG is offset by $\Delta d$ perpendicular to gravity is

$$\tau = m\,g\,\Delta d$$

For a 3.9 kg tool-plus-part combination with a 50 mm CoG error, $\tau = 3.9 \times 9.81 \times 0.05 \approx 1.91\ \text{N·m}$ on the wrist. Compare that figure with the wrist joint's rated torque and the collision-detection threshold of your robot to judge the effect.

#### Combining Tool and Workpiece (Parallel-Axis Theorem)

When a gripper picks a part, the controller needs the combined mass, combined CoG, and combined inertia about the new CoG:

$$m = \sum_i m_i, \qquad c = \frac{\sum_i m_i c_i}{m}$$



$$I = \sum_i \left[ I_i + m_i\left(\lVert d_i \rVert^2 E_3 - d_i d_i^{T}\right) \right], \qquad d_i = c_i - c$$

where $I_i$ is the inertia of component $i$ about its own CoG, $E_3$ is the identity matrix, and all quantities are expressed in the same axes.

The script below combines a 2.4 kg gripper and a 1.5 kg part, with CoG positions measured from the flange along the tool Z axis. It was executed to produce the output shown.

```python
import numpy as np

def composite(parts):
    """parts: (mass_kg, cog_xyz_m, inertia_diag_kgm2 about own CoG), all in the flange axes."""
    m_tot = sum(p[0] for p in parts)
    cog = sum(p[0] * np.array(p[1]) for p in parts) / m_tot
    I = np.zeros((3, 3))
    for m, c, Id in parts:
        d = np.array(c) - cog
        I += np.diag(Id) + m * (np.dot(d, d) * np.eye(3) - np.outer(d, d))
    return m_tot, cog, I

gripper = (2.4, [0.0, 0.0, 0.060], [0.004, 0.004, 0.002])
part    = (1.5, [0.0, 0.0, 0.140], [0.002, 0.003, 0.001])
m, cog, I = composite([gripper, part])
print(f"Combined mass : {m:.2f} kg")
print(f"Combined CoG  : [{cog[0]:.4f}, {cog[1]:.4f}, {cog[2]:.4f}] m")
print("Inertia about combined CoG (kg*m^2):")
print(np.array2string(I, precision=5, suppress_small=True))
```

**Output:**

```text
Combined mass : 3.90 kg
Combined CoG  : [0.0000, 0.0000, 0.0908] m
Inertia about combined CoG (kg*m^2):
[[0.01191 0.      0.     ]
 [0.      0.01291 0.     ]
 [0.      0.      0.003  ]]
```

The gripper and part values are illustrative. Real values come from CAD mass properties, a scale-and-balance measurement, or a controller's load identification routine.

#### Sources of Load Data

| Source | Accuracy | Notes |
| --- | --- | --- |
| **CAD mass properties** | Good if the model is complete | Include cables, fasteners, fluids, adapter plates |
| **Scale and balance measurement** | Good for mass and CoG | Inertia is hard to measure by hand |
| **Controller load identification** | Good, measures dynamic effect on the real robot | Requires free motion, a calibrated robot, and a rigid mount. KUKA offers a dedicated package that determines mass, center of gravity, and moment of inertia from robot motion. ABB provides a load identification service routine |
| **Manufacturer datasheet** | Starting value only | Often excludes mounting hardware and cables |

Identification routines are sensitive to a very light payload relative to the tool: if the carried part is a tiny fraction of the gripper mass, the difference between measurements with and without it can fall within measurement noise. For light parts, use the weighed value and a conservative CoG.

#### Changing the Load During a Program

The load must be updated when a part is picked or released, and the update should follow the **confirmed** grip state, not the grip command.

On UR controllers, `set_target_payload` sets the mass, CoG, inertia, and an optional transition time of the active payload. It replaces the older payload commands, and mass and CoG are required while inertia and transition time are optional. The deprecated `set_payload` family was retired because of the risk of inconsistent payload parameters. Using it also resets the inertia matrix, and omitting its CoG argument makes the TCP the CoG, so a later TCP change moves the CoG. Setting the payload zeroes force-torque readings automatically, as `zero_ftsensor()` would. PolyScope supports only one global payload and CoG per installation, so payload changes belong in the program when the load varies.

**Key Points**

- Update load data only after the grip is confirmed, and restore the empty-tool load only after the release is confirmed.
- Provide inertia whenever the controller accepts it. Omitting it commonly means "zero inertia", which underestimates rotational effects.
- Check each controller's sign and axis convention for off-diagonal inertia terms before entering them.

---

### Controller-Specific Configuration Examples

The examples below show structure and intent. Syntax details, defaults, and available options differ between software versions, so **verify against the manual for your release before running them on a robot.**

#### ABB RAPID

A `tooldata` value holds the hold flag, the tool frame, and the tool load. CoG values in `tload` and in `loaddata` are given in the tool coordinate system **[verify]**, so the CoG measured from the flange is shifted by the TCP offset. In this example the TCP is 185 mm from the flange, the gripper CoG is 60 mm from the flange (z = 60 − 185 = −125 mm in the tool frame), and the part CoG is 140 mm from the flange (z = −45 mm).

```text
MODULE GripperTool
  ! tooldata := [robhold, [[x,y,z],[q1,q2,q3,q4]], [mass, [cx,cy,cz], [aom q1..q4], ix, iy, iz]]
  PERS tooldata tGripper := [TRUE, [[0,0,185],[1,0,0,0]],
                             [2.4, [0,0,-125], [1,0,0,0], 0.004, 0.004, 0.002]];
  ! Load carried by the gripper (workpiece)
  PERS loaddata ldPart := [1.5, [0,0,-45], [1,0,0,0], 0.002, 0.003, 0.001];
  VAR bool bTimeout;

  PROC GripClose()
    SetDO doGrip, 1;
    WaitDI diClosed, 1 \MaxTime:=2.0 \TimeFlag:=bTimeout;
    IF bTimeout THEN
      ErrWrite "Gripper", "Close not confirmed within 2 s";
      Stop;
    ENDIF
    GripLoad ldPart;          ! load changes only after confirmed grip
  ENDPROC

  PROC GripOpen()
    SetDO doGrip, 0;
    WaitDI diOpen, 1 \MaxTime:=2.0 \TimeFlag:=bTimeout;
    IF bTimeout THEN
      ErrWrite "Gripper", "Open not confirmed within 2 s";
      Stop;
    ENDIF
    GripLoad load0;           ! no workpiece after confirmed release
  ENDPROC

  PROC PickPlace()
    MoveL pPickApproach, v500, z20, tGripper \WObj:=wobjCell;
    MoveL pPick,         v100, fine, tGripper \WObj:=wobjCell;
    GripClose;
    MoveL pPickApproach, v200, z20, tGripper \WObj:=wobjCell;
  ENDPROC
ENDMODULE
```

Direct modification of `tload` fields at run time while the robot is stopped is described as supported in third-party material, but the `GripLoad` approach with separate `loaddata` values keeps the tool and workpiece loads cleanly separated.

#### Universal Robots URScript

UR uses meters, kilograms, and a rotation-vector pose. CoG is measured from the tool mount. `set_tcp` accepts a pose, and an on-the-fly TCP change affects only variable waypoints and script commands, not fixed waypoints taught with the earlier TCP, and a move that changes TCP may need its recalculate option set so the new TCP is used.

```text
# URScript sketch (verify function availability and signatures for your software version)
set_tcp(p[0.0, 0.0, 0.185, 0.0, 0.0, 0.0])
set_target_payload(2.4, [0.0, 0.0, 0.060], [0.004, 0.004, 0.002, 0.0, 0.0, 0.0])

# ... approach, close gripper, wait for confirmed "closed" feedback ...

# Combined gripper + part, with a short transition to avoid a torque step
set_target_payload(3.9, [0.0, 0.0, 0.0908],
                   [0.01191, 0.01291, 0.003, 0.0, 0.0, 0.0], 0.1)
```

The inertia vector is `[Ixx, Iyy, Izz, Ixy, Ixz, Iyz]` in kg·m² with origin at the payload CoG and axes aligned with the tool-flange axes. The diagonal terms must not be negative.

#### FANUC Teach Pendant Pattern

FANUC programs select the tool frame with `UTOOL_NUM` and payload schedules with `PAYLOAD[n]`. Tool frames are entered in the setup screens as `X Y Z W P R`, and payload schedules hold mass, CoG, and inertia. The timeout duration for a `WAIT` instruction is governed by a system variable **[verify the variable name for your software version]**.

```text
 1:  UFRAME_NUM=1 ;
 2:  UTOOL_NUM=1 ;
 3:  PAYLOAD[1] ;                 ! empty gripper
 4:  L P[1] 500mm/sec FINE ;
 5:  RO[1]=ON ;                   ! close
 6:  WAIT RI[1]=ON TIMEOUT,LBL[99] ;
 7:  PAYLOAD[2] ;                 ! gripper + part
 8:  L P[2] 300mm/sec CNT50 ;
 ...
 99: ! timeout handler: raise alarm / stop
```

#### KUKA KRL Pattern

KRL programs commonly assign the tool with `$TOOL = TOOL_DATA[1]` after calibrating it through the start-up calibration menu. Load data for the tool and any payload is managed with the KUKA load data tools, and the method for changing payload at run time depends on the system software version **[verify before use]**.

```text
; KRL sketch (verify against your KSS version)
$TOOL = TOOL_DATA[1]
$BASE = BASE_DATA[1]
; Payload assignment follows your KSS load data procedure
```

---

### I/O Integration and Handshaking

#### Signal Mapping

Physical signals should map to **named logical signals** in the controller so that programs never reference raw channel numbers.

| Logical signal | Direction | Typical physical path | Purpose |
| --- | --- | --- | --- |
| `doGripClose` | Output | Wrist or controller digital output to valve or gripper | Command close (single-solenoid) |
| `doGripOpen` | Output | Same | Command open (double-solenoid grippers) |
| `diGripClosed` | Input | Sensor on the gripper | Confirms closed position |
| `diGripOpen` | Input | Sensor on the gripper | Confirms open position |
| `diPartPresent` | Input | Part sensor or vacuum switch | Confirms workpiece presence |
| `diToolID` | Input group | Coded pins, RFID, or serial query | Identifies the mounted tool |
| `giToolStatus` / registers | Input | Serial or fieldbus | Detailed state and fault codes |

Keep a one-page mapping document for each tool: signal name, physical pin, polarity (normally open or normally closed), logic level, and fail-safe state.

#### Command and Feedback State Machine

```mermaid
stateDiagram-v2
    [*] --> Open
    Open --> Closing: command close
    Closing --> Closed: closed sensor true and part present
    Closing --> Fault: timeout or no part detected
    Closed --> Opening: command open
    Opening --> Open: open sensor true
    Opening --> Fault: timeout
    Closed --> Fault: part lost while closed
    Fault --> Open: operator reset and safe recovery
```

Design rules that make this robust:

1. **Command, then confirm.** Never assume the tool reached the commanded state. Wait for the feedback signal with a timeout.
2. **Check for contradictory feedback.** Both "open" and "closed" sensors true, or neither true for longer than the expected travel time, is a fault.
3. **Detect part loss.** Monitor the part-present signal while moving with a part, and stop the motion if it drops.
4. **Debounce.** Require a feedback signal to be stable for a short time (a few tens of milliseconds) before accepting it, using a time that suits the sensor.
5. **Define a safe state for every output** at power-up, stop, and fault. For grippers, prefer designs that hold the part when power is lost.
6. **Separate motion and tool timing.** Start the next motion only after the confirmed tool state, or deliberately overlap with a documented safe margin.

#### Timing Budget

The tool cycle time contributes to the robot's cycle time:

$$t_{tool} = t_{cmd} + t_{actuate} + t_{sense} + t_{debounce} + t_{scan}$$

where $t_{cmd}$ is the command latency (program scan and signal path), $t_{actuate}$ the mechanical travel, $t_{sense}$ the sensor response, $t_{debounce}$ the filter time, and $t_{scan}$ the controller's I/O scan period. Pneumatic grippers usually take tens to hundreds of milliseconds, and the sensors confirm only the end of the stroke. Measure rather than guess.

---

### Fieldbus and Plug-in Integration

#### Integration Paths

| Path | How it connects | Best for |
| --- | --- | --- |
| **Direct wrist or controller I/O** | Digital outputs and inputs wired to the tool | Simple grippers and valves |
| **Serial (RS-485 Modbus RTU)** | Tool communicates through a serial interface exposed by the controller | Electric grippers with position, force, and speed setpoints |
| **Fieldbus device or master** | Controller exchanges cyclic process data with the tool over PROFINET, EtherNet/IP, or EtherCAT (industrial Ethernet protocols that exchange fixed-size cyclic data plus on-demand parameter data) | Smart tools, IO-Link masters, tool changers |
| **Vendor plug-in or package** | Software module adds tool commands and configuration screens to the controller | Branded grippers, force sensors, vision |
| **External orchestrator (PLC)** | A PLC commands the tool and the robot through handshake signals | Cells where the PLC owns the process |

The UR documentation describes serial tool communication as a configuration step plus a backend URCap contribution that handles the exchange, with a tool communication interface that reuses the tool analog input pins for serial and a separate function that sets the tool supply voltage. Plug-in packages for other controllers follow the same idea: the plug-in encapsulates the protocol, and the program calls high-level commands.

#### Device Description Files

Fieldbus devices ship with machine-readable descriptions (for example EtherCAT ESI, PROFINET GSDML, EtherNet/IP EDS, IO-Link IODD) that the controller's engineering tool imports to build the process-data layout. Match the file revision to the device firmware.

#### Process Data Mapping Example

A gripper exposing 4 bytes of output process data and 4 bytes of input process data might map as:

| Direction | Byte | Content |
| --- | --- | --- |
| Output (controller to tool) | 0 | Command bits: grip, release, reset |
|  | 1 | Force setpoint |
|  | 2 to 3 | Position setpoint |
| Input (tool to controller) | 0 | Status bits: closed, open, part detected, fault |
|  | 1 | Fault code |
|  | 2 to 3 | Actual position |

Check byte order and bit offsets in the device description. Mismatches here produce plausible-looking but wrong values.

---

### Tool Changing and Multi-Tool Management

When a robot uses several tools, the controller must always know **which tool is physically mounted** and must apply that tool's frame and load.

```mermaid
sequenceDiagram
    participant P as Robot Program
    participant C as Controller
    participant TC as Tool Changer
    participant T as New Tool
    P->>C: Deactivate current tool outputs
    P->>C: Move to tool rack, activate load0 and flange TCP
    P->>TC: Command unlock
    TC-->>P: Unlocked sensor true
    P->>C: Move to new tool pickup position
    P->>TC: Command lock
    TC-->>P: Locked sensor true
    P->>T: Read tool ID
    T-->>P: Tool ID
    alt ID matches expected tool
        P->>C: Select tool frame and load data for this tool
        P->>T: Initialize tool and confirm ready
    else ID mismatch
        P->>P: Stop, raise alarm, keep outputs off
    end
```

Practices:

- **Never rely on the operator** to select the matching tool data. Read a tool identity (coded pins, RFID, or serial identity) and compare it with the program's expectation.
- **Switch frame and load together.** A tool frame without its load, or the reverse, is a partially configured tool.
- **Use the empty-flange configuration** (load0, flange as TCP) during the exchange.
- **Disable tool outputs** before unlocking and keep them off until the identity check passes.
- **Account for stored waypoints.** Fixed waypoints taught with one TCP are reached with the wrong flange pose under another TCP. Use one tool per taught point set, or record points in a tool-independent way. UR documentation notes that an on-the-fly TCP change affects only variable waypoints and script lines.
- **Reconnect delays:** fieldbus and serial tools need a defined boot and reconnect time after each exchange. Add a wait-for-ready step rather than a fixed delay alone.

---

### Safety Configuration Interactions

Tool data feeds the robot's safety and collision systems, so configuration changes must be treated as safety-relevant.

| Item | Why it matters |
| --- | --- |
| **TCP position** | Speed and position limits referenced to the TCP are only correct if the TCP is correct |
| **Tool geometry for safety** | Safety zones and tool-extent models must cover sharp or protruding features, not only the TCP |
| **Mass and CoG** | Force and power limiting and collision detection rely on the dynamic model |
| **Payload changes during operation** | A heavier carried part changes stopping distances and contact forces |
| **Tool outputs and stop behavior** | A stop category that removes tool power or leaves it on defines whether the part is held |
| **Safety checksum or configuration lock** | Changes to safety-related tool settings usually require re-confirmation and re-validation |

For collaborative applications, the end-effector and the workpiece define most contact hazards, so the risk assessment covers the **tool and part**, not only the arm. Applicable standards include ISO 10218 for industrial robot safety and the associated guidance on collaborative operation and contact forces. Confirm the current edition and scope for your market before relying on a specific clause.

Tool I/O is generally a control signal path, not a safety-rated channel. If the gripper hold force or a tool-change lock is a safety function, implement it with safety-rated components and wiring.

---

### Validation and Commissioning Checklist

1. Record the robot model, controller software version, and the tool's drawing revision.
2. Confirm units and reference frames for every number entered (mm vs. m, kg·m² vs. kg·mm², flange vs. tool frame for CoG).
3. Enter or measure the TCP, then verify by **reorientation**: the tip must stay fixed within the expected tolerance.
4. Enter load data for the empty tool, then for each carried workpiece. Run load identification where available and compare with calculated values.
5. Check freedrive or hand-guiding behavior with and without a part: the arm should neither sag nor climb.
6. Map and test every I/O signal manually, including polarity and fail-safe state.
7. Test handshakes: normal operation, missing feedback, contradictory feedback, and part loss.
8. Run the program at reduced speed first and watch for protective stops, tracking errors, and vibration.
9. Test power loss, emergency stop, and protective stop with a part in the gripper.
10. Re-validate any safety-related setting that changed, and archive the configuration (tool data, load data, signal map, versions).

---

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Tool tip misses targets, errors vary with orientation | Wrong TCP offset or tool axes | Reorientation test, repeat pivot calibration with more varied poses |
| TCP correct in one orientation but not another | Tool axes (orientation) wrong | Calibrate orientation, check for a bent tool or loose mount |
| Robot sags or drifts in freedrive | Mass or CoG too low | Compare with a weighed value, recheck the CoG reference frame |
| Spurious protective stops during motion | Mass too high, CoG wrong, or inertia wrong | Compare against load identification, test at lower speed |
| Vibration on wrist reorientation | Wrong inertia, flexible tool | Enter inertia, stiffen the mount, reduce reorientation acceleration |
| Values correct on paper but wrong on robot | Unit mismatch (mm vs. m, kg·m² vs. kg·mm²) | Check the unit of each field in the controller manual |
| Part drops at a stop | Gripper not self-holding, stop behavior removes power | Change the gripper design or stop category, add a check valve |
| Gripper works manually but not in the program | Signal name or polarity mismatch, wrong output mode | Verify the signal map, read back the output state in the I/O monitor |
| Program stops waiting for feedback | Sensor not reaching its threshold, wrong polarity, timeout too short | Measure the real stroke time, check the sensor LED, adjust the timeout |
| Wrong points after switching tools | Fixed waypoints taught with a different TCP | Re-teach per tool or use variable points |
| New tool behaves like the old tool | Tool data not switched or load data not updated | Log the active tool and load at each exchange |

---

### Conclusion

Robot controller integration turns an end-effector from a bolted-on accessory into a configured subsystem. The TCP defines where the controller thinks the tool is, the load data defines how the robot moves it, and the I/O or fieldbus interface defines how the program commands it and learns its state. The disciplined approach is to measure rather than assume, keep units and reference frames explicit, confirm every tool action with feedback, switch tool and load data together, and treat tool configuration as part of the safety case. Vendor-specific syntax and defaults change between software releases, so each integration should be verified against the documentation and the behavior of the actual robot.

---

**Related Topics**

- Tool changer electrical interfaces and signal pass-through
- Fieldbus protocols for end-effectors (EtherCAT, PROFINET, EtherNet/IP, IO-Link)
- Force/torque sensor installation, gravity compensation, and zeroing
- Load identification routines and payload verification
- Tool calibration with vision, laser trackers, and touch probes
- Safety configuration for collaborative end-effectors (force and power limiting, tool zones)
- Kinematic calibration and absolute accuracy of the robot arm
- Gripper fail-safe design and part-presence verification
- Offline programming and digital-twin validation of tool data
- Version control and backup of controller configuration