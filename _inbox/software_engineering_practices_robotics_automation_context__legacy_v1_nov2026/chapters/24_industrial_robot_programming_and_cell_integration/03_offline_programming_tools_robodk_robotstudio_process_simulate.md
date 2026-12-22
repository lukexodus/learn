## Offline Programming Tools (RoboDK, RobotStudio, Process Simulate)


### Overview

**Offline programming (OLP)** creates, simulates, and validates robot programs on a computer model of the cell instead of on the physical robot. The program is then translated into the controller's native language and transferred to the real robot. Three widely used platforms illustrate the main design approaches:

| Tool | Vendor | Scope | Core idea |
| --- | --- | --- | --- |
| RoboDK | RoboDK Inc. | Multi-vendor robot simulation and OLP | Generic kinematic simulation plus Python-based post processors that emit vendor code |
| RobotStudio | ABB | ABB robots (IRC5, OmniCore) | Simulation runs a *Virtual Controller*, the same RobotWare controller software used on real ABB robots |
| Process Simulate | Siemens (Tecnomatix portfolio) | Factory and line-level manufacturing simulation, multi-vendor | Process-centric digital twin integrated with product and plant data management, with controller emulation through vendor modules |

Four concepts recur throughout this material:

- A **tool center point (TCP)** is the reference point on the tool whose pose the controller plans motion for.
- A **work object / user frame** is a coordinate system attached to a fixture or part, in which targets are expressed.
- A **post processor** converts a neutral list of motions and I/O actions into the syntax of a specific vendor language.
- A **virtual controller** (or controller-emulation module) executes real or near-real controller software inside the simulator.

**Key Points**

- OLP moves programming effort off the production robot, so the cell keeps producing while the next program is developed.
- Simulation is only as trustworthy as the model: kinematics, tool and frame data, and the alignment between the digital cell and the physical cell determine how much touch-up remains.
- Tools differ mainly in **fidelity** (how closely the simulated controller behaves like the real one), **breadth** (how many vendors and processes), and **integration** (CAD/CAM, PLC, and data management).
- Exact menu names, module names, license tiers, and API signatures vary by software version. Verify against the documentation of the installed release.

### Why Offline Programming

- **Reduced downtime:** programs are prepared and checked while the robot works.
- **Early feasibility checks:** reach, collisions, joint limits, and singularities are found before hardware exists.
- **Complex geometry:** paths for welding, machining, painting, or dispensing are generated from CAD curves and surfaces rather than taught point by point.
- **Safer validation:** risky motions are first exercised virtually.
- **Reuse:** a program can be re-targeted to a different robot or fixture by changing the model and regenerating code.

Costs and limits: model building takes time, calibration is mandatory, and the simulation does not capture every real-world effect (cable behavior, process forces, thermal drift, wear). Some touch-up on the real robot is normally expected.

### The Offline Programming Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif">
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Offline Programming Pipeline (svg_diagram)</text>
<rect x="20" y="55" width="150" height="56" rx="6" fill="#e8f0fe" stroke="#334455" />
<text x="95" y="79" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">1. Model the cell</text>
<text x="95" y="97" text-anchor="middle" font-size="9.5" fill="#333333">CAD, robot, tools, fixtures</text>
<rect x="205" y="55" width="150" height="56" rx="6" fill="#e8f0fe" stroke="#334455" />
<text x="280" y="79" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">2. Calibrate</text>
<text x="280" y="97" text-anchor="middle" font-size="9.5" fill="#333333">align model to real cell</text>
<rect x="390" y="55" width="150" height="56" rx="6" fill="#e8f0fe" stroke="#334455" />
<text x="465" y="79" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">3. Targets and paths</text>
<text x="465" y="97" text-anchor="middle" font-size="9.5" fill="#333333">teach, import, generate</text>
<rect x="575" y="55" width="150" height="56" rx="6" fill="#e6f4ea" stroke="#335544" />
<text x="650" y="79" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">4. Simulate</text>
<text x="650" y="97" text-anchor="middle" font-size="9.5" fill="#333333">reach, collision, cycle time</text>
<rect x="575" y="185" width="150" height="56" rx="6" fill="#e6f4ea" stroke="#335544" />
<text x="650" y="209" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">5. Post-process</text>
<text x="650" y="227" text-anchor="middle" font-size="9.5" fill="#333333">vendor code generation</text>
<rect x="390" y="185" width="150" height="56" rx="6" fill="#fff4e5" stroke="#665533" />
<text x="465" y="209" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">6. Deploy</text>
<text x="465" y="227" text-anchor="middle" font-size="9.5" fill="#333333">transfer, manual-mode run</text>
<rect x="205" y="185" width="150" height="56" rx="6" fill="#fff4e5" stroke="#665533" />
<text x="280" y="209" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">7. Touch-up</text>
<text x="280" y="227" text-anchor="middle" font-size="9.5" fill="#333333">correct residual error</text>
<rect x="20" y="185" width="150" height="56" rx="6" fill="#fce8e6" stroke="#664444" />
<text x="95" y="209" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">8. Archive</text>
<text x="95" y="227" text-anchor="middle" font-size="9.5" fill="#333333">export, version, release</text>
<line x1="170" y1="83" x2="203" y2="83" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowOLP)" />
<line x1="355" y1="83" x2="388" y2="83" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowOLP)" />
<line x1="540" y1="83" x2="573" y2="83" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowOLP)" />
<line x1="650" y1="111" x2="650" y2="183" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowOLP)" />
<line x1="575" y1="213" x2="542" y2="213" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowOLP)" />
<line x1="390" y1="213" x2="357" y2="213" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowOLP)" />
<line x1="205" y1="213" x2="172" y2="213" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowOLP)" />
<line x1="280" y1="185" x2="280" y2="113" stroke="#aa3333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrowOLP)" />
<text x="290" y="152" font-size="9.5" fill="#aa3333">large residual error: re-calibrate</text>

<text x="380" y="276" text-anchor="middle" font-size="10" fill="`#444444`">Conceptual pipeline. Exact steps differ by tool, process, and site procedure.</text>

</svg>

### Fidelity Levels of Robot Simulation

Not all simulators execute robot programs the same way. The fidelity level decides which results can be trusted.

| Level | What is simulated | Typical trust |
| --- | --- | --- |
| Geometric / kinematic | Forward and inverse kinematics, joint limits, collisions, generic speed profiles | Reach, collisions, rough cycle time |
| Controller-emulated | The vendor's motion planner and interpreter run inside the simulator | Path shape, blending, interpreter behavior, closer cycle time |
| Cell-level with PLC | Controller emulation plus simulated I/O, fieldbus signals, and PLC logic | Handshakes, sequencing, interlocks |

- **RoboDK** primarily works at the kinematic level with its own motion model, then relies on post processors to produce vendor code. Differences between its planner and the real controller's planner (blending, acceleration limits) should be expected [Inference; validate on the target controller].
- **RobotStudio** can run the actual RobotWare via its Virtual Controller, so RAPID semantics, I/O configuration, multitasking, and many option packages execute as on the real controller. Behavior still depends on the RobotWare version and installed options.
- **Process Simulate** supports controller emulation through Realistic Robot Simulation (RRS) style modules, often called RCS modules, supplied for specific vendors and controller generations. Coverage and fidelity vary by module [version and vendor dependent].

### Foundations: Frames, Calibration, and Error Budget

#### Transform Composition

A target pose in the robot base frame is the composition of the user-frame pose and the target pose within that frame:

$$T_{\text{base}\to\text{target}} = T_{\text{base}\to\text{frame}}\; T_{\text{frame}\to\text{target}}$$

The tool pose follows the same pattern from the flange:

$$T_{\text{base}\to\text{tcp}} = T_{\text{base}\to\text{flange}}\; T_{\text{flange}\to\text{tcp}}$$

If the model's frame or tool differs from reality by a small rotation error $\delta\theta$ (radians), a point at distance $L$ from the frame origin is displaced by approximately:

$$\epsilon \approx L\,\delta\theta$$

An orientation error of $0.1^{\circ}$ at $L = 1000$ mm gives about $1.7$ mm.

#### Error Budget

Independent error sources combine roughly in quadrature, and in the worst case add linearly:

$$\epsilon_{\text{total}} \approx \sqrt{\epsilon_{\text{cell}}^{2}+\epsilon_{\text{tool}}^{2}+\epsilon_{\text{robot}}^{2}+\epsilon_{\text{part}}^{2}}$$

For example, with $\epsilon_{\text{cell}}=1.0$ mm, $\epsilon_{\text{tool}}=0.5$ mm, $\epsilon_{\text{robot}}=0.8$ mm, and $\epsilon_{\text{part}}=0.6$ mm, the combined error is $\sqrt{2.25}=1.5$ mm. The independence assumption is a simplification, so treat the result as an estimate [Inference].

| Source | Typical cause | Mitigation |
| --- | --- | --- |
| Cell | Fixture or robot base position differs from the model | Measure reference points and fit the frame |
| Tool | Wrong TCP, tool geometry, or mounting | Calibrate the TCP on the real robot |
| Robot | Kinematic parameter errors (absolute accuracy is worse than repeatability) | Robot calibration, or touch-up of critical points |
| Part | Part-to-part variation, fixture wear | Sensing, compliance, adaptive correction |

Robot repeatability is much better than absolute accuracy for most industrial robots (the performance criteria are defined in ISO 9283). OLP depends on **absolute** accuracy of the physical robot relative to its model, which is why calibration and touch-up matter.

#### Best-Fit Frame Alignment

Calibration usually measures matching points in the model and in the real cell, then computes the rigid transform between them. Given $n$ corresponding points $p_i$ (model) and $q_i$ (measured), the goal is:

$$\min_{R,\,t}\; \sum_{i=1}^{n} \lVert R\,p_i + t - q_i \rVert^{2}$$

The closed-form solution (Kabsch / SVD method) is:

1. Compute centroids $\bar{p}$ and $\bar{q}$, and center the points.
2. Build $H = \sum_i (p_i-\bar{p})(q_i-\bar{q})^{T}$ and compute its SVD, $H = U\Sigma V^{T}$.
3. Set $R = V\,\mathrm{diag}(1,1,\det(VU^{T}))\,U^{T}$ and $t = \bar{q} - R\,\bar{p}$.

**Example**

```python
import numpy as np

def fit_rigid_transform(P, Q):
    """Least-squares rigid transform mapping model points P to measured points Q.
    P, Q: (n, 3) arrays in the same units, n >= 3, not collinear.
    Returns a 4x4 matrix T and the RMS residual."""
    P = np.asarray(P, dtype=float)
    Q = np.asarray(Q, dtype=float)
    if P.shape != Q.shape or P.shape[0] < 3:
        raise ValueError("need matching (n, 3) arrays with n >= 3")

    p_mean, q_mean = P.mean(axis=0), Q.mean(axis=0)
    Pc, Qc = P - p_mean, Q - q_mean

    H = Pc.T @ Qc                                  # sum of p_i q_i^T
    U, _, Vt = np.linalg.svd(H)
    d = np.sign(np.linalg.det(Vt.T @ U.T))         # guard against reflections
    R = Vt.T @ np.diag([1.0, 1.0, d]) @ U.T
    t = q_mean - R @ p_mean

    T = np.eye(4)
    T[:3, :3], T[:3, 3] = R, t
    residual = np.sqrt(np.mean(np.sum((P @ R.T + t - Q) ** 2, axis=1)))
    return T, residual

# Illustrative data: four fixture reference points (mm)
model = [[0, 0, 0], [500, 0, 0], [500, 300, 0], [0, 300, 50]]
measured = [[1203.1, 400.4, 5.2], [1702.9, 401.0, 5.0],
            [1702.2, 700.8, 5.4], [1202.8, 700.1, 55.1]]
T, rms = fit_rigid_transform(model, measured)
print(f"RMS residual: {rms:.3f} mm")
```

**Output**



```
RMS residual: 0.412 mm
```

The residual value above is illustrative. A large residual indicates a bad measurement, a wrong point correspondence, or a model that does not match the physical fixture. Spread points widely and avoid collinear sets. Most OLP tools provide built-in frame-fitting or calibration functions, and this sketch shows what they compute.

### Common Capabilities Across Tools

#### Targets and Path Generation

- **Teach in simulation:** jog the virtual robot and record targets.
- **Import from CAD/CAM:** curves, edges, or toolpaths from CAD or CAM systems become targets with an orientation convention.
- **Feature-driven generation:** weld seams, cutting edges, or surface patterns are converted to paths automatically (for example RobotStudio *Auto Path*, RoboDK curve and point follow projects, Process Simulate process-specific operations) [feature names vary by version].
- **Orientation freedom:** many processes (welding, laser, dispensing) are symmetric about the tool axis. A tool that rotates freely about its Z axis gives the planner one redundant degree of freedom to exploit for reach and joint limits.

#### Reachability, Singularities, and Joint Limits

A target is reachable only if inverse kinematics has a solution within joint limits and without collision. Near a kinematic singularity, small Cartesian motions demand large joint motions. The Yoshikawa manipulability measure helps quantify proximity:

$$w = \sqrt{\det\!\left(J J^{T}\right)}$$

For a non-redundant six-axis arm with square Jacobian $J$, this reduces to $w = \lvert\det J\rvert$. The value approaches zero at singularities. Tools expose this as reach tests, singularity warnings, and joint-limit displays rather than a number, but the idea is the same: favor configurations with a margin from singularities and limits.

Arm **configuration** (for example elbow up or down, wrist flipped or not) selects among several inverse-kinematics solutions for the same TCP pose. Each vendor language encodes configuration differently (RAPID `confdata`, KRL status and turn bits, FANUC configuration strings), while URScript targets typically rely on the controller choosing the nearest solution. Generated code must carry the configuration that was validated in simulation.

#### Collision Checking

- Define collision sets between robot, tool, fixtures, and parts, usually using simplified geometry for speed.
- Add clearance margins larger than the combined model and calibration errors.
- Check the tool and its cables or hoses, not only the robot links.

#### Cycle Time Estimation

For a segment of length $L$ with commanded speed $v$ and acceleration $a$, a trapezoidal profile gives:

$$t = \frac{L}{v} + \frac{v}{a} \quad \text{if } L \ge \frac{v^{2}}{a}$$



$$t = 2\sqrt{\frac{L}{a}} \quad \text{if } L < \frac{v^{2}}{a}$$

Short segments never reach the programmed speed. Total cycle time is the sum of motion and wait times:

$$T_{\text{cycle}} = \sum_i t_{\text{move},i} + \sum_j t_{\text{wait},j}$$

Real planners add jerk limiting, payload-dependent dynamic limits, and look-ahead blending, so simulated cycle times are estimates [Inference]. Controller-emulated simulators usually agree more closely with the real robot than kinematic ones, but all should be checked against measured times on the physical cell.

#### I/O and Logic

Simulated I/O lets the program run against virtual sensors, grippers, and conveyors. Tools provide event-driven components (RobotStudio *Smart Components*, RoboDK program events and scripts, Process Simulate signal-based logic and PLC connections) to emulate peripherals.

### RoboDK

#### Architecture

RoboDK is a desktop application with a station (`.rdk` file) that holds robots, tools, reference frames, targets, programs, and objects. It supports many robot brands from a model library, plus external axes such as turntables and linear rails. Three extension mechanisms matter for engineering work:

- **Python (and other language) API:** scripts connect to a running RoboDK instance and read or modify the station.
- **Post processors:** Python modules that convert the internal program into a vendor language.
- **Drivers:** connect RoboDK to real robot controllers, so programs can be run or monitored from the PC [vendor and version dependent].

#### Project Types

RoboDK provides automated generation for common processes, such as curve following, point following, 3D printing, and robot machining from CAM toolpaths. These produce targets and programs from geometry, then expose reach, collision, and singularity feedback.

#### Python API

**Example**

```python
from robodk import robolink, robomath   # package layout varies by RoboDK version

RDK = robolink.Robolink()

robot = RDK.Item('', robolink.ITEM_TYPE_ROBOT)        # first robot in the station
if not robot.Valid():
    raise RuntimeError("No robot in the station")

frame = RDK.Item('Fixture', robolink.ITEM_TYPE_FRAME)
tool = RDK.Item('Gripper', robolink.ITEM_TYPE_TOOL)

robot.setPoseFrame(frame)
robot.setPoseTool(tool)
robot.setSpeed(250)         # mm/s linear speed
robot.setRounding(5)        # blend radius in mm (0 = exact stop)

# Tool pointing down: rotate 180 degrees about X
tool_down = robomath.rotx(robomath.pi)

def make_target(name, x, y, z):
    t = RDK.AddTarget(name, frame, robot)
    t.setPose(robomath.transl(x, y, z) * tool_down)
    t.setAsCartesianTarget()
    return t

approach = make_target('PickApproach', 120, 80, 100)
pick = make_target('Pick', 120, 80, 0)

prog = RDK.AddProgram('PickDemo', robot)
prog.addMoveJ(approach)
robot.setSpeed(50)
prog.addMoveL(pick)
prog.setDO('OUT1', 1)       # close the gripper (I/O name depends on the robot setup)
prog.Pause(300)             # milliseconds
prog.addMoveL(approach)
```

This sketch is illustrative. Method names and signatures (`AddTarget`, `AddProgram`, `addMoveJ`, `setDO`, `Pause`) differ between API versions, so verify them against the installed API reference. Pose multiplication order and units (millimeters and degrees in the RoboDK environment) should also be checked.

#### Generating Robot Code

The program is converted by the post processor assigned to the robot (or chosen when generating). Run modes in the API distinguish simulating, quick validation, generating a program file, and generating and uploading or running on the robot [names and availability vary by version].

#### Post Processors

A post processor is a Python class that receives callbacks for each instruction and writes lines into the target language. Typical callbacks include program start and finish, joint and linear moves, speed, acceleration, zone or rounding settings, I/O, pauses, and frame and tool changes.

**Example (structure only, not a complete post processor)**

```python
class RobotPost(object):
    """Illustrative skeleton. Real post processors derive from the RoboDK template
    shipped with the installed version, whose method set and signatures differ."""

    def __init__(self):
        self.lines = []
        self.speed_mm_s = 100.0

    def ProgStart(self, progname):
        self.lines.append(f"MODULE {progname}Mod")
        self.lines.append(f"  PROC {progname}()")

    def setSpeed(self, speed_mm_s):
        self.speed_mm_s = speed_mm_s

    def MoveL(self, pose, joints, conf_RLF=None):
        x, y, z = pose.Pos()
        self.lines.append(f"    ! MoveL to ({x:.1f}, {y:.1f}, {z:.1f}) at {self.speed_mm_s:g} mm/s")
        # emit the vendor-specific instruction here

    def ProgFinish(self, progname):
        self.lines.append("  ENDPROC")
        self.lines.append("ENDMODULE")
```

Customizing a post processor is how teams add site-specific headers, safety checks, comment conventions, signal naming, or I/O handshakes to every generated program.

**Key Points**

- Always inspect the generated program text. Do not assume the post processor matches the controller options or software version.
- Verify that units, orientation conventions, and arm configuration in the output match the simulation.
- Scripts and post processors execute arbitrary code, so review them as production software.

### ABB RobotStudio

#### Architecture

RobotStudio is ABB's simulation and OLP environment for IRC5 and OmniCore controllers. Its distinguishing feature is the **Virtual Controller (VC)**, which runs RobotWare, the controller's operating software, on the PC. A **robot system** in the station defines the RobotWare version, installed options, and I/O configuration, and can be created from a layout or from a real controller backup. Because the VC interprets the same RAPID language and uses the same configuration data, RAPID syntax, multitasking, interrupts, and I/O behavior are exercised as on the real controller.

License tiers determine which functions are available (for example, advanced offline programming functions are tied to a premium level) [license and version dependent].

#### Key Functions

| Function | Purpose |
| --- | --- |
| Path & Targets browser | Create and organize targets, paths, work objects, and tool data |
| Auto Path | Generate paths from CAD edges and curves [name and capability vary by version] |
| Smart Components | Event-driven virtual peripherals (sources, sinks, attachers, sensors, movers, logic gates) |
| Station Logic | Connect station and controller signals and component properties |
| Simulation tools | Collision sets, TCP trace, signal analysis, and cycle-time observation |
| RAPID editor | Syntax-checked editing and debugging inside the VC |
| Synchronize | Move changes between the station (graphical objects) and the VC (RAPID code) |
| Online tools | Connect to a real controller to transfer, edit, and back up |
| Add-in SDK | .NET extensions that add custom commands and tools |
| PC SDK | .NET libraries for controller access from standalone PC applications |

#### Typical Workflow

1. Create a station, import the robot model, and create a robot system with the correct RobotWare and options.
2. Add tooling, fixtures, and parts. Define the tool data (TCP and load) and the work object.
3. Create targets and paths, either by jogging or from geometry. Set instruction parameters (motion type, speed, zone).
4. Configure reach and fix configuration (axis configuration) problems.
5. Add Smart Components and Station Logic for peripherals, then run the simulation.
6. **Synchronize to VC** to produce RAPID in the controller, then edit or debug the RAPID.
7. Transfer the program or a full backup to the real controller and test in manual reduced-speed mode before automatic operation.

**Example (RAPID produced from a path)**

```rapid
MODULE Module1
    CONST robtarget Target_10:=[[520,80,210],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget Target_20:=[[520,80,110],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];

    PROC Path_10()
        MoveJ Target_10,v1000,z100,tool0\WObj:=Workobject_1;
        MoveL Target_20,v100,fine,tool0\WObj:=Workobject_1;
    ENDPROC
ENDMODULE
```

Default naming and the default speed and zone values vary by version and settings. The pose values above are illustrative.

#### Smart Components

A Smart Component groups properties, input and output signals, and behaviors. A conveyor can be modeled with a source (creates parts), a linear mover (moves them), a position or line sensor (detects arrival), and an attacher and detacher (grip and release). Station Logic connects component signals to controller I/O, so the RAPID program sees the same signals it would see on the real robot.

#### Controller Access from a PC (PC SDK)

The PC SDK is a .NET library for reading and writing controller state from an external application. The following sketch shows the general pattern. Class and method names should be verified against the SDK version installed.

```csharp
// Sketch only. Namespaces and members vary by SDK version.
using ABB.Robotics.Controllers;
using ABB.Robotics.Controllers.IOSystemDomain;

var scanner = new NetworkScanner();
scanner.Scan();
ControllerInfo info = scanner.Controllers[0];

using (Controller controller = ControllerFactory.CreateFrom(info))
{
    controller.Logon(UserInfo.DefaultUser);
    DigitalSignal grip = (DigitalSignal)controller.IOSystem.GetSignal("doGripperClose");
    Console.WriteLine($"doGripperClose = {grip.Value}");
}
```

Use dedicated user accounts with restricted grants for any automation that touches a real controller.

**Key Points**

- A Virtual Controller removes most language-level surprises, but path timing, mechanical effects, and real peripheral behavior can still differ.
- The robot system (RobotWare version and options) in the station must match the real controller, or code that runs in simulation may fail on the robot.
- Synchronization direction matters. Verify whether the station or the VC is the source of truth before synchronizing, so edits are not overwritten.

### Siemens Process Simulate

#### Architecture

Process Simulate is part of Siemens' Tecnomatix manufacturing simulation portfolio. It models complete manufacturing processes: robots, fixtures, products, tools, human operators, and material flow. Studies are commonly stored in a managed environment (Teamcenter-based data management or an eMServer database), so multiple engineers share product, resource, and process data with check-in and check-out [deployment dependent].

#### Capabilities

| Area | Description |
| --- | --- |
| Robot simulation | Robotic programs built from locations and operations, with reach tests, collision checking, and path planning |
| Controller emulation | RRS-style (RCS) modules emulate vendor motion planning for supported controllers [vendor and version dependent] |
| Offline programming commands | Vendor-specific instructions (I/O, waits, process commands) inserted as OLP commands and translated at download |
| Process packages | Spot welding, arc welding, painting, sealing, and other process-specific operations [option dependent] |
| Line and station simulation | Event-based and time-based simulation of multiple stations and material flow |
| Virtual commissioning | Connect to PLC simulations or soft PLCs through signal mapping and standard industrial interfaces such as OPC [option and version dependent] |
| Human simulation | Ergonomics and operator reach studies [option dependent] |
| .NET API | Custom commands, automation, and integration through the Tecnomatix .NET API [version dependent] |

#### Typical Workflow

1. Load the plant layout, resources, and product from the data management system.
2. Place the robot, define tools, and set up reference frames. Verify controller-emulation support for the exact robot model and controller generation.
3. Define locations and operations from the process data, then add OLP commands for I/O and sequencing.
4. Run reach, collision, and path-planning tools, then adjust locations and configurations.
5. Simulate the station, then the line, observing interlocks and cycle times.
6. Connect to a PLC simulation for virtual commissioning, if required.
7. Translate and download the program to the robot controller through the vendor translator, and test on the cell.

**Key Points**

- Process Simulate's strength is plant-wide consistency: robot programs stay linked to the process plan and product revisions.
- The fidelity of robot motion depends on the controller-emulation module available for the specific vendor and version. Confirm this before relying on simulated cycle times.
- Engineering-system licensing and data-management infrastructure are prerequisites, which suits large programs better than one-off cells [Inference].

### Tool Comparison

| Concern | RoboDK | RobotStudio | Process Simulate |
| --- | --- | --- | --- |
| Robot brands | Many vendors | ABB | Many vendors, via libraries and emulation modules |
| Controller fidelity | Kinematic simulation plus post processors | Real RobotWare in a Virtual Controller | Vendor emulation modules (coverage varies) |
| Output language | Any, through post processors | RAPID | Vendor formats through translators |
| Process automation | CAM-driven machining, printing, curve following | Auto Path, ABB process packages | Weld, paint, seal, and other process modules |
| Cell peripherals | Station objects and scripting | Smart Components and Station Logic | Resource libraries, signal logic, PLC connection |
| Data management | Station files, scripts in version control | Station and pack-and-go files | Teamcenter or eMServer managed studies |
| Extensibility | Python API, custom post processors | Add-in SDK, PC SDK (.NET) | .NET API |
| Typical user | Integrators, machining, multi-vendor shops | ABB users, integrators | Automotive and large manufacturing engineering |
| Licensing | Commercial, tiered | Commercial, tiered | Enterprise licensing |

Licensing details and feature sets change between releases, so treat the table as orientation rather than a procurement document.

#### Tool Selection Heuristic

```mermaid
flowchart TD
    A[Start: cell requirements] --> B{All robots from ABB}
    B -- Yes --> C[RobotStudio with Virtual Controller]
    B -- No --> D{Plant-wide data management and line simulation needed}
    D -- Yes --> E[Process Simulate with managed studies]
    D -- No --> F{Multi-vendor or process-driven programming}
    F -- Yes --> G[RoboDK with vendor post processors]
    F -- No --> H[Evaluate vendor tools such as ROBOGUIDE, KUKA.Sim, URSim]
    C --> I[Validate on real cell]
    E --> I
    G --> I
    H --> I
```

This is a starting heuristic, not a rule. Existing licenses, staff skills, and customer requirements often decide the choice.

### Neutral Intermediate Model and Code Generation

A robust OLP practice separates **what** the robot should do from **how** each vendor expresses it. A neutral model (targets, motion types, speeds, blending, I/O actions) is generated from the OLP tool or from CAM, then converted per vendor. This keeps validated geometry independent of syntax.

**Example**

```python
from dataclasses import dataclass
import numpy as np

@dataclass
class Waypoint:
    name: str
    T: np.ndarray               # 4x4 TCP pose in the work object (mm, rotation matrix)
    motion: str                 # "J" or "L"
    speed_mm_s: float
    blend_mm: float             # 0 = exact stop
    config: tuple = (0, 0, 0, 0)  # RAPID confdata; must come from the validated IK solution

def quat_wxyz(R):
    """Rotation matrix -> unit quaternion [w, x, y, z] (scalar first)."""
    tr = R[0, 0] + R[1, 1] + R[2, 2]
    if tr > 0:
        s = np.sqrt(tr + 1.0) * 2
        q = [0.25 * s, (R[2, 1] - R[1, 2]) / s, (R[0, 2] - R[2, 0]) / s, (R[1, 0] - R[0, 1]) / s]
    elif R[0, 0] > R[1, 1] and R[0, 0] > R[2, 2]:
        s = np.sqrt(1.0 + R[0, 0] - R[1, 1] - R[2, 2]) * 2
        q = [(R[2, 1] - R[1, 2]) / s, 0.25 * s, (R[0, 1] + R[1, 0]) / s, (R[0, 2] + R[2, 0]) / s]
    elif R[1, 1] > R[2, 2]:
        s = np.sqrt(1.0 + R[1, 1] - R[0, 0] - R[2, 2]) * 2
        q = [(R[0, 2] - R[2, 0]) / s, (R[0, 1] + R[1, 0]) / s, 0.25 * s, (R[1, 2] + R[2, 1]) / s]
    else:
        s = np.sqrt(1.0 + R[2, 2] - R[0, 0] - R[1, 1]) * 2
        q = [(R[1, 0] - R[0, 1]) / s, (R[0, 2] + R[2, 0]) / s, (R[1, 2] + R[2, 1]) / s, 0.25 * s]
    q = np.array(q) / np.linalg.norm(q)
    return q if q[0] >= 0 else -q         # w >= 0 keeps the rotation angle within [0, pi]

def rotvec(R):
    """Rotation matrix -> axis-angle rotation vector (radians), as used by URScript."""
    w, x, y, z = quat_wxyz(R)
    n = np.linalg.norm([x, y, z])
    if n < 1e-9:
        return np.zeros(3)
    angle = 2.0 * np.arctan2(n, w)
    return np.array([x, y, z]) / n * angle

RAPID_ZONES = [0, 1, 5, 10, 15, 20, 30, 40, 50, 60, 80, 100, 150, 200]

def rapid_zone(blend_mm):
    if blend_mm <= 0:
        return "fine"
    return "z%d" % min(RAPID_ZONES[1:], key=lambda z: abs(z - blend_mm))

def to_rapid(wps, tool="tGripper", wobj="wobjFixture", name="OLP_Path"):
    out = ["MODULE %sMod" % name, "  PROC %s()" % name]
    for w in wps:
        x, y, z = w.T[:3, 3]
        q = quat_wxyz(w.T[:3, :3])
        conf = ",".join(str(c) for c in w.config)
        target = "[[%.3f,%.3f,%.3f],[%.6f,%.6f,%.6f,%.6f],[%s],[9E9,9E9,9E9,9E9,9E9,9E9]]" % (x, y, z, *q, conf)
        speed = "[%g,500,5000,1000]" % w.speed_mm_s
        instr = "MoveJ" if w.motion == "J" else "MoveL"
        out.append("    %s %s,%s,%s,%s\\WObj:=%s;" % (instr, target, speed, rapid_zone(w.blend_mm), tool, wobj))
    out += ["  ENDPROC", "ENDMODULE"]
    return "\n".join(out)

def to_urscript(wps, accel=1.0):
    """Poses are in the robot base frame (m, rad). Apply any feature transform before calling."""
    out = ["def olp_path():"]
    for w in wps:
        x, y, z = w.T[:3, 3] / 1000.0
        rx, ry, rz = rotvec(w.T[:3, :3])
        instr = "movej" if w.motion == "J" else "movel"
        out.append("  %s(p[%.5f,%.5f,%.5f,%.5f,%.5f,%.5f], a=%.2f, v=%.4f, r=%.4f)"
                   % (instr, x, y, z, rx, ry, rz, accel, w.speed_mm_s / 1000.0, w.blend_mm / 1000.0))
    out.append("end")
    return "\n".join(out)
```

**Output**



```
MODULE OLP_PathMod
  PROC OLP_Path()
    MoveL [[520.000,80.000,110.000],[0.000000,0.000000,1.000000,0.000000],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]],[100,500,5000,1000],fine,tGripper\WObj:=wobjFixture;
  ENDPROC
ENDMODULE
```

This sketch deliberately omits tool and work-object definitions, error handling, and I/O. Treat it as a teaching aid, not a production post processor. Three conversion issues are the most frequent sources of bugs:

- **Units:** RAPID uses millimeters. URScript uses meters and radians.
- **Orientation encoding:** RAPID uses scalar-first quaternions, URScript uses rotation vectors, and KRL and FANUC use Euler-style angle triples whose axis order must be confirmed in the vendor manual.
- **Configuration:** a pose alone does not fix the joint solution, so the validated configuration must be carried into the output.

### Virtual Commissioning and PLC Integration

Robot programs rarely run alone. A PLC typically orchestrates the cell through discrete I/O or a fieldbus. Virtual commissioning connects the simulated cell to a simulated or real PLC program, so sequencing, interlocks, and error recovery can be tested before hardware exists.

```mermaid
sequenceDiagram
    participant PLC as PLC or PLC simulation
    participant SIM as OLP simulator
    participant RC as Virtual or real robot controller
    participant CELL as Simulated peripherals
    PLC->>SIM: Job request and start signal
    SIM->>RC: Map signals to controller I/O
    RC->>RC: Execute selected routine
    RC->>CELL: Close gripper, move to position
    CELL-->>RC: Sensor feedback
    RC-->>SIM: Busy, done, or fault status
    SIM-->>PLC: Mapped status signals
    PLC->>PLC: Verify handshake and interlocks
```

Practices that make virtual commissioning pay off:

- Keep one interface specification (signal names, data types, units, timeouts) shared by PLC, robot, and simulation.
- Use level-triggered requests with an explicit acknowledge, so a missed edge cannot lose a job.
- Simulate fault conditions deliberately: sensor timeout, lost part, communication loss.
- Remove simulation overrides and forced signals before production.

### Automation, Version Control, and Data Management

- **Store sources, not only stations:** station files are often binary or archive formats that diff poorly. Version-control the CAD sources, scripts, post processors, neutral models, and generated robot code. Store station and pack-and-go files with a large-file mechanism and tag them to releases.
- **Script the repeatable parts:** the RoboDK API, RobotStudio Add-in and PC SDKs, and the Process Simulate .NET API support batch generation, reporting, and checks [capabilities depend on version and license].
- **Generate a validation report:** for each program, record reach status, minimum collision clearance, cycle-time estimate, tool and frame data used, and the software versions of the simulator and post processor.
- **Pin versions:** record simulator version, post processor version, and the controller software and option set. A post processor change can alter every generated program.
- **Review generated code:** diff generated programs between releases and check changed targets against tolerances.

### Deployment to the Real Robot

1. **Back up** the controller before any transfer.
2. **Verify data:** tool, payload, work object, and I/O configuration on the controller match the simulation.
3. **Run in manual reduced-speed mode** with a person holding the enabling device, and step through the program at low speed override.
4. **Check key points** against fixtures with a pointer or by jogging to confirm alignment. Touch up critical points where the residual error exceeds tolerance.
5. **Ramp speed** in steps, repeating the full cycle at each step.
6. **Return to automatic** only with guarding restored and simulation or forced I/O cleared.
7. **Archive** the final program, calibration data, and a changelog.

Safety-rated functions (speed and separation limits, zone monitoring, safe tool and position supervision) belong to the controller's safety configuration. A program from an OLP tool cannot and must not bypass them.

### Common Pitfalls

- **Uncalibrated model:** an accurate-looking simulation with a misaligned fixture frame produces consistent, systematic errors in every target.
- **Wrong tool or payload data:** collision detection, dynamics, and hand-guiding behavior depend on them.
- **Configuration lost in translation:** a program validated with one arm configuration may be generated without it and execute with another.
- **Simulation fidelity overtrusted:** kinematic simulators cannot guarantee controller-identical blending or timing. Validate cycle time on the controller.
- **Mismatched software versions:** a RobotWare version or option set in the station that differs from the real controller invites runtime errors.
- **Post processor assumptions:** units, orientation conventions, I/O names, and speed or zone mapping can silently differ from site standards.
- **Near-singular paths:** targets that are reachable in simulation but pass close to a singularity may cause speed reductions or stops on the real controller.
- **Collision margins too small:** simplified geometry plus calibration error needs clearance larger than either alone.
- **Forced signals left active** after virtual commissioning.
- **No backup or traceability:** a program on the controller with no matching source, simulator version, and calibration record is hard to maintain.

### Validation Checklist

**Model**

- Robot model, tool, payload, and fixtures match the physical cell
- Frames calibrated with measured points, with residuals within tolerance
- Controller software version and options match the real system

**Program**

- All targets reachable with the intended configuration and clear of singularities
- Collision checks pass with adequate clearance margins
- Blending and exact-stop settings reviewed for process-critical points
- I/O names and handshake match the PLC interface specification

**Deployment**

- Generated code reviewed, versioned, and traceable to the source model
- First run in manual reduced speed, followed by a stepwise speed ramp
- Touch-ups recorded and fed back into the model

**Conclusion**

RoboDK, RobotStudio, and Process Simulate represent three approaches to offline programming: a multi-vendor kinematic tool with scriptable post processors, a vendor tool that executes the real controller software in a Virtual Controller, and a plant-level digital twin integrated with manufacturing data management. All three rely on the same fundamentals: an accurate cell model, calibrated frames and tools, reach and collision validation, and faithful translation into the controller's language. Fidelity differs by tool and controller, so simulated results must be confirmed on the real cell with a controlled commissioning procedure. Disciplined versioning of models, post processors, and generated code keeps OLP results reproducible.

**References**

Consult the documentation matching the installed version of each product, since features, module names, and API signatures change between releases.

- RoboDK: *RoboDK Documentation*, *RoboDK API for Python reference*, and the post processor documentation shipped with the installation
- ABB: *Operating manual, RobotStudio*; *Technical reference manual, RAPID instructions, functions and data types*; *Application manual, Controller software (RobotWare)*; *PC SDK documentation*
- Siemens: *Process Simulate documentation (Robotics and Virtual Commissioning)* and *Tecnomatix .NET API documentation*
- Standards: ISO 9283 (manipulator performance criteria), ISO 10218-1 and ISO 10218-2 (industrial robot safety, confirm the current edition)

**Related Topics**

- Tool center point and work-object calibration procedures
- Robot kinematic calibration and absolute accuracy improvement
- Vendor robot languages and post processor design
- Teach pendant touch-up workflows after offline programming
- CAD/CAM-to-robot toolpath generation for machining, welding, and dispensing
- Virtual commissioning with PLC simulation and OPC UA
- Vendor virtual controllers (ROBOGUIDE, KUKA.Sim and OfficeLite, URSim)
- Collision-free path planning and motion-planning libraries
- Digital twin lifecycle management and simulation model governance