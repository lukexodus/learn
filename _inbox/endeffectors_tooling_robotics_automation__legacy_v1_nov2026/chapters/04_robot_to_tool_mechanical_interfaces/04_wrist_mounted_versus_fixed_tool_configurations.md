## Wrist Mounted Versus Fixed Tool Configurations

A robot process needs relative motion between a tool and a workpiece. There are two basic ways to provide it. In a **wrist-mounted (robot-carried) tool configuration**, the end-effector is attached to the robot's mounting flange and moves the tool over a workpiece that stays still in the cell. In a **fixed (stationary) tool configuration**, the tool is mounted on the cell structure and the robot carries the workpiece to it. The robot's flange is the last mechanical link of the arm, and the tool center point (TCP) is the reference point of the process, such as a torch tip or a nozzle exit. The choice changes the payload the robot carries, the coordinate frames the programmer works in, where errors enter, how cables are routed, and how safety is organized.

### Terminology

| Term | Meaning |
| --- | --- |
| Wrist-mounted tool, tool-in-hand, carried TCP | Tool is on the flange. The TCP moves with the robot. |
| Fixed tool, stationary tool, workpiece-in-hand, part-in-hand, external TCP, remote TCP | Tool is fixed in the cell. The robot holds the workpiece and moves it relative to the tool. |
| Work object (workpiece frame) | Coordinate frame attached to the workpiece or fixture in which process points are programmed. |
| Payload | Mass, center of gravity (CoG), and inertia the robot is carrying at its flange. |
| Hybrid | Combination, such as a robot that picks a part, presents it to a fixed station, then places it with the same gripper. |
| Positioner configuration | Tool on the robot, workpiece on an external moving axis. Behaves like a wrist-mounted tool in terms of frames, but the workpiece is not fixed in the cell. |

**Key Points**

- Both configurations produce the same relative pose between tool and part. What changes is which element is carried by the robot.
- In a fixed-tool cell, the robot payload is the gripper plus the workpiece. The tool mass does not count against the robot.
- Errors enter differently. A wrist-mounted cell is sensitive to tool calibration and fixture location. A fixed-tool cell is sensitive to the stationary tool location and to how the part sits in the gripper.
- Controllers represent the two configurations with a flag or interpolation mode, and a wrong setting produces mirrored or wildly wrong motion.

### Schematic Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" font-family="sans-serif" font-size="12">
<text x="380" y="22" text-anchor="middle" font-weight="bold" font-size="13" fill="currentColor">Wrist-Mounted Tool Versus Fixed Tool Configurations (svg_diagram)</text>
<text x="195" y="48" text-anchor="middle" font-weight="bold" fill="currentColor">Wrist-mounted tool</text>
<text x="575" y="48" text-anchor="middle" font-weight="bold" fill="currentColor">Fixed tool</text>
<line x1="30" y1="320" x2="360" y2="320" stroke="currentColor" stroke-width="2" />
<rect x="60" y="300" width="60" height="20" fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="1.5" />
<line x1="90" y1="300" x2="120" y2="210" stroke="currentColor" stroke-width="6" stroke-linecap="round" />
<line x1="120" y1="210" x2="240" y2="170" stroke="currentColor" stroke-width="6" stroke-linecap="round" />
<circle cx="240" cy="170" r="7" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="232" y="177" width="16" height="40" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />
<circle cx="240" cy="219" r="3" fill="currentColor" />
<rect x="200" y="270" width="130" height="14" fill="currentColor" fill-opacity="0.15" stroke="currentColor" stroke-width="1.5" />
<rect x="250" y="284" width="30" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<line x1="210" y1="262" x2="320" y2="262" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<line x1="380" y1="60" x2="380" y2="330" stroke="currentColor" stroke-width="0.8" stroke-dasharray="4 4" />
<line x1="410" y1="320" x2="740" y2="320" stroke="currentColor" stroke-width="2" />
<rect x="440" y="300" width="60" height="20" fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="1.5" />
<line x1="470" y1="300" x2="500" y2="210" stroke="currentColor" stroke-width="6" stroke-linecap="round" />
<line x1="500" y1="210" x2="600" y2="170" stroke="currentColor" stroke-width="6" stroke-linecap="round" />
<circle cx="600" cy="170" r="7" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="592" y="177" width="16" height="14" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />
<rect x="596" y="191" width="50" height="14" fill="currentColor" fill-opacity="0.15" stroke="currentColor" stroke-width="1.5" />
<rect x="615" y="250" width="50" height="70" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="630" y="207" width="20" height="43" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />
<circle cx="640" cy="207" r="3" fill="currentColor" />
<text x="195" y="345" text-anchor="middle" fill="currentColor">Tool on the flange; TCP moves with the arm</text>
<text x="195" y="363" text-anchor="middle" fill="currentColor">Workpiece fixed in the cell; dashed line = TCP path</text>
<text x="575" y="345" text-anchor="middle" fill="currentColor">Tool fixed on a pedestal; TCP stays still</text>
<text x="575" y="363" text-anchor="middle" fill="currentColor">Gripper carries the part past the tool</text>
<text x="380" y="388" text-anchor="middle" fill="currentColor" font-style="italic">Schematic only; not to scale</text>
</svg>

### Coordinate Frames and Transformations

#### Wrist-Mounted Tool

The pose of the TCP in the robot base frame $B$ follows from the flange pose, which depends on the joint angles $q$, and the calibrated tool offset:

$${}^{B}T_{TCP} = {}^{B}T_{F}(q)\;{}^{F}T_{TCP}$$

The process requires the TCP to coincide with a programmed point $P$ expressed in the work object frame $W$, which is fixed in the cell:

$${}^{B}T_{TCP} = {}^{B}T_{W}\;{}^{W}T_{P}$$

The controller solves for $q$ so that both expressions agree.

```mermaid
flowchart LR
    B["Base frame B"] -->|"joint angles q"| F["Flange frame F"]
    F -->|"calibrated tool offset"| T["TCP frame"]
    B -->|"fixture calibration"| W["Work object frame W"]
    W -->|"programmed targets"| P["Target point P"]
    T -.->|"must coincide with"| P
```

#### Fixed Tool

Here the stationary tool frame $S$ is fixed in the base frame. The part frame $P$ is carried by the robot, and its pose relative to the flange is the grasp transform:

$${}^{B}T_{P} = {}^{B}T_{F}(q)\;{}^{F}T_{P}$$

The programmed path describes where the part feature must be relative to the tool, ${}^{S}T_{P}^{d}$. The flange pose the robot must reach is therefore:

$${}^{B}T_{F} = {}^{B}T_{S}\;{}^{S}T_{P}^{d}\;\left({}^{F}T_{P}\right)^{-1}$$

The inverse of the grasp transform appears in the result. A wrong grasp transform feeds straight into the part pose at the tool.

```mermaid
flowchart LR
    B["Base frame B"] -->|"joint angles q"| F["Flange frame F"]
    F -->|"grasp transform"| P["Carried part frame P"]
    B -->|"stationary tool calibration"| S["Stationary tool frame S"]
    S -->|"programmed part path"| D["Desired part pose"]
    P -.->|"must coincide with"| D
```

#### Worked Example: Required Flange Pose for a Fixed Tool

Given a stationary tool frame at $(800, 0, 900)$ mm aligned with the base axes, a desired part pose relative to the tool of a 30° rotation about $Z$ with a 5 mm offset along $X$, and a part frame carried 120 mm out along the flange $Z$ axis with a 180° rotation about $X$, the script below computes the flange pose.

```python
import math
import numpy as np

def rot_z(deg):
    a = math.radians(deg); c, s = math.cos(a), math.sin(a)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

def rot_x(deg):
    a = math.radians(deg); c, s = math.cos(a), math.sin(a)
    return np.array([[1, 0, 0], [0, c, -s], [0, s, c]])

def make_T(R, t):
    T = np.eye(4); T[:3, :3] = R; T[:3, 3] = t
    return T

def inv_T(T):
    R, t = T[:3, :3], T[:3, 3]
    Ti = np.eye(4); Ti[:3, :3] = R.T; Ti[:3, 3] = -R.T @ t
    return Ti

B_T_S  = make_T(np.eye(3), [800, 0, 900])      # stationary tool frame in the base frame
S_T_Pd = make_T(rot_z(30), [5, 0, 0])          # desired part pose relative to the tool
F_T_P  = make_T(rot_x(180), [0, 0, 120])       # part frame carried relative to the flange

B_T_F = B_T_S @ S_T_Pd @ inv_T(F_T_P)          # required flange pose

print("Required flange pose B_T_F (mm):")
for row in np.round(B_T_F, 3) + 0.0:
    print("  ".join(f"{v:9.3f}" for v in row))

# Sensitivity of the part pose to a grasp rotation error at a given lever arm
lever_mm, err_deg = 120.0, 1.0
print(f"1 deg grasp rotation error at {lever_mm:.0f} mm lever -> "
      f"{lever_mm * math.radians(err_deg):.3f} mm at the feature")

# Static moment at the flange for two payload options
G = 9.81
def static_moment(mass_kg, cg_mm):
    return mass_kg * G * cg_mm / 1000.0

print(f"Option A, wrist-mounted 12 kg tool, CoG 150 mm: {static_moment(12.0, 150.0):.2f} N*m")
print(f"Option B, fixed tool, 5.5 kg gripper + part, CoG 120 mm: {static_moment(5.5, 120.0):.2f} N*m")
```

**Output**

```plaintext
Required flange pose B_T_F (mm):
    0.866      0.500      0.000    805.000
    0.500     -0.866      0.000      0.000
    0.000      0.000     -1.000   1020.000
    0.000      0.000      0.000      1.000
1 deg grasp rotation error at 120 mm lever -> 2.094 mm at the feature
Option A, wrist-mounted 12 kg tool, CoG 150 mm: 17.66 N*m
Option B, fixed tool, 5.5 kg gripper + part, CoG 120 mm: 6.47 N*m
```

The flange sits 120 mm above the part feature along its own $Z$ axis, which points downward, so the feature lands at $(805, 0, 900)$ mm. A 1° error in the grasp rotation moves the feature by about 2.1 mm at a 120 mm lever arm.

### How Controllers Represent the Two Configurations

Controllers need to know which element the robot is carrying, so the flag or mode must match the physical cell.

- **ABB RAPID:** Each tool and work object data type carries a `robhold` flag. For a stationary tool, the tool data is set with robhold FALSE and the work object data with robhold TRUE, which tells the controller that the robot carries the work object. The stationary TCP is then a fixed point in space, and linear jogging moves the carried work object around it. [ABB IRC5 Stationary TCP Configuration Guide +2](https://industrialmonitordirect.com/blogs/knowledgebase/abb-irc5-stationary-tcp-configuration-guide)
- **ABB intended use:** The manual describes stationary tools as suited to operations that would be difficult or inconvenient with the tool on the robot, with the robot holding the work object. [manualslib](https://www.manualslib.com/manual/2131954/Abb-Omnicore.html?page=120)
- **Load identification:** In ABB's procedure for a stationary TCP, the stationary tool and the carried work object are activated before running load identification, and the load stored in the tool data is used regardless of whether the tool is carried or stationary. In stationary-tool use, the load's center of gravity describes the device holding the work object. The load data must therefore describe the gripper plus the heaviest part, not the fixed tool. [industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/abb-irc5-stationary-tcp-configuration-guide)[robotstudio](https://developercenter.robotstudio.com/api/robotstudio/api/ABB.Robotics.RobotStudio.Stations.RsLoadData.html)
- **Mode-switch errors:** Switching between carried-tool and stationary-tool modes from the jog screen can raise a controller error stating that it is undefined whether the robot holds the tool or the work object. [industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/abb-irc5-stationary-tcp-configuration-guide)
- **KUKA KRL:** A forum example that manipulates the workpiece with a fixed tool sets the interpolation mode to the TCP option and reports that external tools are stored in base data, while robot-guided items such as the tool and workpiece sit in tool data. The exact semantics of the interpolation mode vary between secondary sources, so check them against the manufacturer's manual [Unverified]. [robodk](https://robodk.com/forum/Thread-KUKA-IPO-MODE)[industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/kuka-krc2-ipo-mode-ptp-rel-tool-frame-not-working-fix)
- **Generic motion-control libraries:** Some libraries expose the same idea as an interpolation-mode field, for example one value for a tool mounted on the flange and another for a stationary tool. [beckhoff](https://infosys.beckhoff.com/content/1033/tf5120/13081351563.html)

An ABB RAPID sketch of a fixed-tool setup follows. Field values are illustrative, and the data structures should be checked against the controller's documentation [Unverified for specific software versions].

```plaintext
! Stationary tool (robhold FALSE) and robot-held work object (robhold TRUE)
! tooldata := [robhold, tframe, tload]; tload = [mass, cog, aom, ix, iy, iz]
PERS tooldata tFixed := [FALSE, [[636.9, 0, 531.9], [1, 0, 0, 0]],
                         [2.5, [0, 0, 70], [1, 0, 0, 0], 0, 0, 0]];

! wobjdata := [robhold, ufprog, ufmec, uframe, oframe]
! oframe here holds the part frame relative to the flange (grasp transform)
PERS wobjdata wCarried := [TRUE, FALSE, "", [[0, 0, 0], [1, 0, 0, 0]],
                           [[0, 0, 120], [0, 1, 0, 0]]];

PROC ProcessPart()
    MoveL pApproach, v200, z10, tFixed \WObj:=wCarried;
    MoveL pStart,    v50,  fine, tFixed \WObj:=wCarried;
ENDPROC
```

### Comparison

| Aspect | Wrist-mounted tool | Fixed tool |
| --- | --- | --- |
| What the robot carries | Tool, adapters, dress pack | Gripper and workpiece |
| Payload limit applies to | Tool mass and CoG | Part mass plus gripper |
| Heavy or large tools | Limited by payload and wrist moment | Supported by a rigid structure |
| Large or heavy workpieces | Handled in place | Limited by payload and grasp |
| Process reaction force path | Through the tool and flange | Through the part, gripper, and flange |
| Dominant error sources | Tool offset calibration, workpiece location | Stationary tool location, grasp pose |
| Cable and hose routing | Dress pack with flex fatigue and wrap limits | Utilities fixed to the cell; fewer moving lines |
| Tool access for service and wear changes | Tool moves with the arm; may need to park | Tool stays in one accessible place |
| Hazard containment (sparks, dust, coolant) | Process follows the arm around the cell | Process confined to one station |
| Multi-feature access on large parts | Natural | Can require re-grasping |
| Flexibility across tools | Quick-change tooling on the flange | Multiple stations or a tool crib |

### Payload, Inertia, and Load Paths

#### Static Moment and Inertia

For a mass $m$ whose CoG lies a distance $\ell$ from the flange, the static moment at the flange is:

$$M = m\,g\,\ell$$

and the additional inertia seen by the wrist axes is approximately:

$$J \approx J_{cg} + m\,\ell^{2}$$

In the earlier example, a 12 kg wrist-mounted spindle at 150 mm gives about 17.7 N·m and a point-mass inertia of $12 \times 0.15^2 = 0.27$ kg·m². A fixed-tool cell with a 5.5 kg gripper plus part at 120 mm gives about 6.5 N·m and $5.5 \times 0.12^2 \approx 0.079$ kg·m². Dynamic factors from acceleration add to the static value, so use the manufacturer's load diagrams and permitted moment and inertia values for the actual robot.

#### Process Force Path and Stiffness

In a wrist-mounted process, reaction forces enter through the tool. In a fixed-tool process, they pass through the part, the gripper fingers, and the flange, so the gripper must hold the part against the process loads. A simple friction-grip estimate for a two-finger gripper is:

$$F_g \ge \frac{S\,\left[m\,(g + a) + F_p\right]}{2\,\mu}$$

where $S$ is a safety factor, $a$ is the part acceleration, $F_p$ is the process force, and $\mu$ is the finger-to-part friction coefficient. This is conservative when all forces act in the same direction.

**Example**

For a 3 kg part, $a = 5$ m/s², $F_p = 40$ N, $\mu = 0.3$, and $S = 2$:

$$F_g \ge \frac{2\,[3 \times 14.81 + 40]}{2 \times 0.3} \approx 281\ \text{N}$$

Form-closing grippers or locating features reduce the reliance on friction. Torque from off-center process forces also loads the grasp.

Robot Cartesian stiffness depends on pose and robot size. A process force $F_p$ with stiffness $k$ deflects the TCP by:

$$\delta = \frac{F_p}{k}$$

With $F_p = 40$ N and an assumed $k = 0.5$ N/µm, $\delta = 80$ µm [Inference: stiffness varies widely between robots and poses]. A compliant spindle or floating head can limit contact force variation whichever side it is on.

### Error Sources and Calibration

| Source of error | Wrist-mounted | Fixed tool |
| --- | --- | --- |
| Tool offset (position and orientation) | TCP calibration error | Stationary tool frame location error |
| Workpiece location | Fixture or work object calibration error | Grasp pose variation in the gripper |
| Orientation sensitivity | Orientation error multiplied by tool length | Orientation error multiplied by the distance from the flange to the part feature |
| Robot accuracy | Pose-dependent; same for both | Pose-dependent; same for both |
| Wear | Tool tip wear shifts the TCP | Tool wear (belt, wheel, abrasive) shifts the stationary tool frame |

Orientation errors grow with lever arm: $\delta \approx \ell\,\theta$. A 0.5° TCP orientation error on a 200 mm tool gives $200 \times 0.00873 \approx 1.75$ mm at the tip.

**Calibration practices**

1. **Wrist-mounted TCP:** Use a multi-point method with several approach orientations to a fixed reference point, and add an orientation step for tools whose axis matters.
2. **Stationary tool frame:** Touch the fixed tool point with a calibrated pointer held by the robot, from several orientations, and define the axes by touching additional points. One ABB forum thread reports that applying the ordinary carried-tool four-point routine directly to a stationary tool with the robot-held flag cleared produced wrong values, which shows why a dedicated procedure is needed.
3. **Grasp pose:** Measure the part pose in the gripper with locating features, a touch probe, or vision, and correct the grasp transform for each part where variation matters.
4. **Wear compensation:** Re-measure the tool frame at intervals, or use sensing to update it automatically for belts, wheels, and other consumables.
5. **Verification:** Run a check program that approaches known reference points from several orientations.

### Application Guidance

| Process | Typical configuration | Reasoning |
| --- | --- | --- |
| Palletizing, pick and place, machine tending | Wrist-mounted (gripper) | The tool is the gripper |
| Arc, spot, and laser welding of large assemblies | Wrist-mounted | Workpiece is large or fixtured |
| Painting and sealing of large parts | Wrist-mounted | Part stays in place |
| Drilling and fastening on large structures | Wrist-mounted | Part is too large to carry |
| Deburring, grinding, and polishing of small castings | Fixed tool | Heavy tool with high reaction forces; part is light |
| Belt grinding and buffing | Fixed tool | Contact belts need a rigid frame and containment |
| Adhesive or sealant dispensing on small parts | Either | Fixed nozzle suits small parts; wrist-mounted suits large ones |
| Inspection with cameras or scanners | Either | Fixed sensor suits small parts; arm-mounted sensor suits large ones |
| Marking, engraving, or flame treatment of small parts | Fixed tool | Process hardware stays on a stationary frame |

### Safety Considerations

- **Fixed tool:** Rotating abrasives, belts, and spindles are hazards that remain stationary and must be guarded, interlocked, and isolated for maintenance. The robot carries sharp or hot parts through the work area, so the swept volume and the part envelope belong in the risk assessment.
- **Wrist-mounted tool:** The tool moves with the arm, so the tool envelope sets guarding distances and stopping behavior. Sharp or hot tool tips, process emissions, and flying parts matter in the whole workspace.
- **Grip loss:** In a fixed-tool cell the process loads act on the grasp. Consider what happens to the part on power or air loss, and use gripper designs that retain the part.
- **Collaborative use:** Process hazards at the tool are not eliminated by a collaborative robot, and tool speed, sharp edges, and pinch points need assessment under the applicable robot-system safety standards.

### Cable, Hose, and Service Routing

A wrist-mounted tool needs a dress pack for power, air, signals, coolant, or process media. The last axis rotates, so the routing must allow for rotation limits, flexing, and wrap. In a fixed-tool cell, process utilities run to a stationary frame, which removes flex fatigue and simplifies sealing and shielding. The gripper still needs its own lines and sensors, but they are lighter and simpler than a full process package.

### Selection Procedure

```mermaid
flowchart TD
    A["Process requires relative motion<br/>between tool and workpiece"] --> B{"Workpiece plus gripper<br/>within payload and<br/>securely graspable?"}
    B -- "No" --> W["Wrist-mounted tool"]
    B -- "Yes" --> C{"Tool heavy, high reaction force,<br/>or bulky utilities?"}
    C -- "Yes" --> F["Fixed tool"]
    C -- "No" --> D{"Process better contained<br/>in a fixed station<br/>(spark, dust, coolant)?"}
    D -- "Yes" --> F
    D -- "No" --> E{"Many part variants with<br/>poor grasp repeatability?"}
    E -- "Yes" --> W
    E -- "No" --> G["Compare both on cycle time,<br/>accuracy, and cost"]
```

A weighted comparison helps when the flowchart ends in a tie. The weights below are illustrative and should reflect the real project priorities [Inference].

| Criterion | Weight | Wrist-mounted (1 to 5) | Fixed tool (1 to 5) |
| --- | --- | --- | --- |
| Payload margin | 20% | 3 | 4 |
| Accuracy at the process | 25% | 3 | 4 |
| Access to all part features | 20% | 5 | 3 |
| Containment and safety | 15% | 3 | 4 |
| Service and wear management | 10% | 3 | 5 |
| Changeover flexibility | 10% | 4 | 3 |

### Commissioning Sequences

**Wrist-mounted tool**

1. Mount the tool on the flange with the locating features and specified screw torque.
2. Enter the tool mass, CoG, and inertia, or run load identification.
3. Calibrate the TCP position and, where needed, orientation.
4. Calibrate the work object frame from the fixture.
5. Verify with reference points and a dry run.

**Fixed tool**

1. Fix and level the tool on a rigid frame and verify that it is stable under process loads.
2. Calibrate the stationary tool frame with a calibrated pointer.
3. Set the controller so the tool is stationary and the work object is robot-held.
4. Run load identification with the gripper and the heaviest part.
5. Calibrate or measure the grasp pose, and teach the path relative to the tool.
6. Verify approach speeds and contact behavior at reduced speed first.
7. Schedule re-checks for wear.

### Hybrid and Related Layouts

- **Pick, present, place:** The robot picks a part, presents it to a fixed camera or process station, then places it. The same gripper serves both roles.
- **Tool on robot, part on positioner:** An external axis rotates or tilts the workpiece while the robot carries the tool. This behaves like a wrist-mounted configuration from a frame standpoint, with a coordinated moving work object.
- **Two robots:** One carries the part and the other carries the tool, with synchronized motion. This needs coordinated control and doubles the calibration effort.
- **Tool changers:** A wrist-mounted robot swaps between gripper and process tools to cover both roles in one cell.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Controller flags do not match the physical setup | Mirrored or unexpected motion, or controller errors | Set tool and work object holding flags together and test at low speed |
| Loading data for the fixed tool instead of the gripper and part | Wrong dynamics, overload faults | Describe the gripper and part load, and run load identification |
| Ignoring grasp variation in a fixed-tool cell | Process errors proportional to lever arm | Use locating features, probing, or vision |
| Underestimating the grasp force needed | Part slips under process load | Calculate grip force with a safety factor, or use form closure |
| Tool wear not compensated | Drifting contact position | Re-measure at intervals or sense automatically |
| Carrying a heavy tool on a small robot | Payload and moment overload | Move the tool to a fixed frame or use a larger robot |
| Poor guarding around a stationary hazard | Injury risk | Include the tool and part envelopes in the risk assessment |
| Skipping access analysis for fixed tools | Features cannot be reached without re-grasp | Check reachability and orientation limits for each feature |

### Design Checklist

- Process requirement stated: which element must move
- Part mass, size, and graspability checked against payload
- Tool mass, reaction force, and utilities assessed
- Frames and controller flags defined and tested
- Calibration method chosen for tool frame and grasp pose
- Load data set for the actual carried load
- Grip force or form closure verified under process loads
- Wear and re-calibration plan in place
- Cable routing or fixed utility layout planned
- Guarding, interlocks, and isolation defined for the tool

**Conclusion**

A wrist-mounted tool suits large or immovable workpieces and flexible access over many features. A fixed tool suits light parts and heavy, force-intensive, or hazardous processes that belong on a rigid, contained station. The two configurations produce the same relative pose but shift the payload, the error sources, the calibration tasks, and the safety measures. The numerical values here are illustrative, and each project needs the robot's load limits, validated calibration, and a documented risk assessment.

**Related Topics**

- Tool center point (TCP) calibration methods
- Work object and user frame calibration
- Payload and load identification
- Compliant spindles and floating heads for contact processes
- Gripper selection and grasp force calculation
- Robot dress packs and cable management
- Tool changers and multi-tool cells
- Robot positioners and coordinated external axes
- Cell guarding and risk assessment for end-effector hazards