## Teach Pendant Programming Workflows


### Overview

A **teach pendant** is the handheld human-machine interface (HMI) connected to an industrial robot controller. Operators use it to jog the manipulator, record poses, edit programs, set up frames and tools, test execution, and diagnose faults. **Lead-through** (hand-guided) teaching and offline programming complement the pendant. The pendant remains the primary on-site tool for commissioning and maintenance in most industrial cells.

A *tool center point* (TCP) is the reference point on the tool whose pose the controller plans motion for. A *frame* (user frame, work object, or base) is a coordinate system in which taught poses are expressed. Both concepts underpin every workflow below.

| Pendant | Vendor | Interaction style | Program model |
| --- | --- | --- | --- |
| iPendant | FANUC | Keys, function keys, color display (touch on newer versions) | Line-numbered TP program |
| FlexPendant | ABB | Touchscreen, joystick, hard keys | RAPID editor with instruction picker |
| smartPAD | KUKA | Touchscreen, 6D mouse, hard keys | KRL editor with inline forms |
| PolyScope touchscreen | Universal Robots | Touchscreen, freedrive button | Program tree of nodes |

Other vendors (for example Yaskawa, Kawasaki, Denso, Mitsubishi) follow the same pattern with their own languages and menus. Menu names, key labels, and option availability vary by controller generation and software version, so verify against the manual revision for the installed software.

**Key Points**

- Teaching is an iterative cycle: prepare, jog, record, add logic, step-test, refine, validate, back up.
- A taught pose is only meaningful together with the tool, frame, payload, and arm configuration that were active when it was recorded.
- Safety functions (enabling device, mode selector, E-stop, reduced speed) are part of the workflow, not an add-on.
- A pendant-edited program often exists only on the controller, so exporting and version-controlling it is a deliberate step.

### Teach Pendant Anatomy

| Element | Function | Notes |
| --- | --- | --- |
| Emergency stop button | Removes drive power through the safety circuit | Hard-wired, not software-dependent |
| Enabling device | Three-position switch permitting motion in manual modes | Released = stop, middle = enabled, fully pressed = stop (panic) |
| Mode selector | Selects automatic vs. manual operation | Key switch on the controller or pendant, depending on vendor |
| Jog controls | Move axes or the TCP | Keys, joystick, 6D mouse, or touchscreen arrows |
| Speed override | Scales commanded speed | Percentage of programmed or maximum speed |
| Program control | Start, stop, step forward/backward | Hold-to-run behavior in manual modes |
| Display and menus | Program editor, I/O, variables, frames, diagnostics | Layout is vendor-specific |
| Cable and connector | Carries safety signals and data | Disconnecting without a bypass plug typically triggers a safety stop [version dependent] |

Three-position enabling devices are specified in the robot safety standards (ISO 10218-1) and the device standard IEC 60947-5-8. Some vendors offer wireless pendants, which add requirements for the wireless enabling and stop functions [option dependent].

### Operating Modes and Safety During Teaching

| Mode type | Typical vendor names | Purpose | Speed behavior |
| --- | --- | --- | --- |
| Manual reduced speed | FANUC T1, ABB Manual Reduced Speed, KUKA T1 | Teaching, jogging, step testing with a person in the cell | TCP speed limited to 250 mm/s in the 2011 edition of ISO 10218-1; confirm against the current edition and the controller |
| Manual full speed | FANUC T2 (where offered), ABB Manual Full Speed, KUKA T2 | Run at programmed speed with the enabling device held | Availability varies by region and configuration |
| Automatic | AUTO, KUKA AUT / AUT EXT | Production | Full speed, typically with guarding closed |

Universal Robots controllers use Manual and Automatic operating modes whose behavior depends on the software version and safety configuration [version dependent].

**Safety practices around teaching**

- Take the pendant into the cell. The person who holds the enabling device should be the only one who can start motion.
- Test the pendant E-stop and enabling device before starting.
- Confirm that the safety configuration (speed and separation limits, zone monitoring) is active. Programs cannot override it.
- Keep a clear escape path and watch cable dress, tooling, and fixtures, since taught paths frequently pass close to obstacles.
- Do not leave the pendant hung on a fence or in the cell when the cell returns to automatic. A missing or misplaced pendant can block restart or cause confusion about who has control.

### Foundations Required Before Teaching

Taught poses are stored relative to whatever tool and frame are active. Errors in these definitions show up as wrong positions during teaching or after a frame is corrected.

- **Tool definition (TCP):** the transform from the flange to the tool tip. Typically measured by touching a fixed point from several orientations.
- **Payload:** mass, center of gravity, and inertia of the tool and part. Used for dynamics, collision detection, and gravity compensation in hand guiding.
- **User frame / work object / base:** the coordinate system of a fixture, table, or conveyor, usually defined with a three-point or four-point touch procedure.
- **Mastering / calibration:** aligning the encoder zero positions with the kinematic model. Taught poses assume the mastering state at the time of teaching.

Frame composition for a pose in the robot base frame:

$$T_{\text{base}\to\text{target}} = T_{\text{base}\to\text{frame}}\; T_{\text{frame}\to\text{target}}$$

If the user frame is defined with an orientation error $\delta\theta$ (radians), a target at distance $L$ from the frame origin is displaced by approximately:

$$\epsilon \approx L\,\delta\theta$$

For example, an orientation error of $0.1^{\circ}$ ($\approx 1.745\times10^{-3}$ rad) at $L = 800$ mm gives about $1.4$ mm of position error. This is a first-order small-angle estimate. Spread the calibration points over a large area to reduce this error.

The same logic applies to tools: lateral TCP error is approximately the tool length times the angular error in the tool definition.

### The Teaching Cycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif">
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Teach Pendant Programming Cycle (svg_diagram)</text>
<rect x="20" y="55" width="150" height="56" rx="6" fill="#e8f0fe" stroke="#334455" />
<text x="95" y="79" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">1. Prepare</text>
<text x="95" y="97" text-anchor="middle" font-size="9.5" fill="#333333">mode, safety, frames</text>
<rect x="205" y="55" width="150" height="56" rx="6" fill="#e8f0fe" stroke="#334455" />
<text x="280" y="79" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">2. Jog and record</text>
<text x="280" y="97" text-anchor="middle" font-size="9.5" fill="#333333">teach points</text>
<rect x="390" y="55" width="150" height="56" rx="6" fill="#e8f0fe" stroke="#334455" />
<text x="465" y="79" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">3. Add logic</text>
<text x="465" y="97" text-anchor="middle" font-size="9.5" fill="#333333">I/O, waits, branches</text>
<rect x="575" y="55" width="150" height="56" rx="6" fill="#e6f4ea" stroke="#335544" />
<text x="650" y="79" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">4. Step test</text>
<text x="650" y="97" text-anchor="middle" font-size="9.5" fill="#333333">manual mode, low override</text>
<rect x="575" y="185" width="150" height="56" rx="6" fill="#e6f4ea" stroke="#335544" />
<text x="650" y="209" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">5. Refine</text>
<text x="650" y="227" text-anchor="middle" font-size="9.5" fill="#333333">touch-up, blending</text>
<rect x="390" y="185" width="150" height="56" rx="6" fill="#fff4e5" stroke="#665533" />
<text x="465" y="209" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">6. Ramp up speed</text>
<text x="465" y="227" text-anchor="middle" font-size="9.5" fill="#333333">stepwise override</text>
<rect x="205" y="185" width="150" height="56" rx="6" fill="#fff4e5" stroke="#665533" />
<text x="280" y="209" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">7. Automatic run</text>
<text x="280" y="227" text-anchor="middle" font-size="9.5" fill="#333333">guarding restored</text>
<rect x="20" y="185" width="150" height="56" rx="6" fill="#fce8e6" stroke="#664444" />
<text x="95" y="209" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">8. Backup, release</text>
<text x="95" y="227" text-anchor="middle" font-size="9.5" fill="#333333">export, version, sign-off</text>
<line x1="170" y1="83" x2="203" y2="83" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowTP)" />
<line x1="355" y1="83" x2="388" y2="83" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowTP)" />
<line x1="540" y1="83" x2="573" y2="83" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowTP)" />
<line x1="650" y1="111" x2="650" y2="183" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowTP)" />
<line x1="575" y1="213" x2="542" y2="213" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowTP)" />
<line x1="390" y1="213" x2="357" y2="213" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowTP)" />
<line x1="205" y1="213" x2="172" y2="213" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowTP)" />
<line x1="280" y1="185" x2="280" y2="113" stroke="#aa3333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrowTP)" />
<text x="290" y="152" font-size="9.5" fill="#aa3333">defect found: re-teach</text>

<text x="380" y="276" text-anchor="middle" font-size="10" fill="`#444444`">Conceptual cycle. Exact steps differ by vendor and site procedure.</text>

</svg>

The gate sequence below shows how a teaching session typically starts and ends. Site procedures take precedence over this generic flow.

```mermaid
flowchart TD
    A[Request teach access] --> B[Stop cell and take pendant]
    B --> C[Select manual reduced speed mode]
    C --> D{Pendant E-stop and enabling device test OK}
    D -- No --> X[Tag out pendant and repair]
    D -- Yes --> E[Verify tool, frame, and payload data]
    E --> F[Jog, teach, and edit]
    F --> G[Step test at low override]
    G --> H{Path and I/O correct}
    H -- No --> F
    H -- Yes --> I[Leave cell and restore guarding]
    I --> J[Automatic test with stepwise speed ramp]
    J --> K[Backup and release]
```

### Jogging

Jogging moves the robot manually while the enabling device is held. The key choices are the coordinate system and the increment.

| Jog coordinate system | Motion | Typical use |
| --- | --- | --- |
| Joint / axis-specific | One axis at a time | Leaving singularities, joint-limit recovery, large repositioning |
| World / base | Cartesian motion in the robot or world frame | Gross positioning |
| Tool | Motion along the TCP axes | Approach and retreat along the tool axis, fine alignment to a part |
| User frame / work object | Motion along a fixture frame | Aligning to fixture features |

**Jog techniques**

- **Continuous vs. incremental:** use incremental steps (fixed distance or angle per key press) for fine alignment.
- **Speed:** keep override low near parts and fixtures. Raise it only for free-space moves.
- **Reorientation:** jogging in tool reorientation mode pivots around the TCP, which keeps the tool tip fixed. If the TCP is wrong, the tip visibly swings, which is a quick TCP sanity check.
- **Singularities:** Cartesian jogging near a wrist or shoulder singularity may stall or produce large joint motions. Switch to joint jogging to leave the region.
- **Hand guiding / freedrive:** collaborative and some industrial robots let the operator move the arm by hand, with gravity compensation based on the payload data. A wrong payload typically causes the arm to drift or feel heavy [behavior varies by vendor and option].

### Recording Points

When a point is recorded, the controller stores the current pose together with context. The stored context differs by vendor.

| Vendor | Typical record action | Stored with the pose |
| --- | --- | --- |
| FANUC | Insert a motion instruction with the POINT menu, or press SHIFT with TOUCHUP to overwrite | Cartesian pose or joint values, configuration, user frame and tool numbers |
| ABB | Add an instruction, then use the position-modify function (ModPos) | `robtarget` with position, quaternion, configuration, external axes |
| KUKA | Fill in an inline form and use Touch Up | `E6POS` in the `.dat` file, plus tool and base numbers in the motion data |
| Universal Robots | Set the waypoint from the Move screen | Joint angles and a Cartesian pose, relative to the selected feature |

Menu labels and key combinations vary by software version [version dependent].

**Shared vs. inline points**

- In ABB RAPID, a named `robtarget` can be referenced by several instructions, so modifying it changes every use. An instruction with `*` instead of a name carries its own inline data.
- In KRL, a point name in the `.dat` file can be reused by several motion blocks.
- In FANUC TP, `P[n]` belongs to the program, while position registers `PR[n]` are global across programs.
- Before touching up a point, check where else it is used.

**Approach and retreat poses**

For a target pose $T_t$ whose tool Z axis points into the part, an approach pose offset by distance $d$ along the tool axis is:

$$T_{\text{approach}} = T_t \cdot \text{Trans}(0,\,0,\,-d)$$

Common idioms for this tool-frame offset:

| Vendor | Idiom |
| --- | --- |
| ABB | `RelTool(pTarget, 0, 0, -d)` |
| KUKA | Geometric operator `:` (for example `pTarget : {Z -d}`) |
| Universal Robots | `pose_trans(target, p[0, 0, -d, 0, 0, 0])` |
| FANUC | Tool offset with a position register holding `Z = -d` |

Programming approach and retreat poses as offsets from the process point means one taught point defines the whole motion, so a single touch-up keeps the sequence consistent. Exact syntax varies by software version.

### Motion Parameters Chosen at Teach Time

Each recorded point carries a motion type, speed, and termination or blending setting.

| Choice | Guidance |
| --- | --- |
| Joint interpolation | Free-space moves where the TCP path does not matter. Usually the fastest. |
| Linear interpolation | Approach and retreat, process moves, any path that must be straight |
| Circular interpolation | Arcs defined by a start, a via point, and an end point |
| Exact stop (fine / zero blend) | Process points, pick and place positions, anywhere position accuracy matters |
| Blended pass-through (zone / CNT / approximation / blend radius) | Via points where speed continuity matters more than reaching the exact point |

Blending semantics differ by vendor (distance, percentage, or radius), and a blended point is not reached exactly. Outputs set "at" a blended point may fire before or after the TCP passes it. Use trigger or path-synchronous functions when timing relative to position matters.

For a segment of length $L$ with commanded speed $v$ and acceleration $a$, a trapezoidal profile gives:

$$t = \frac{L}{v} + \frac{v}{a} \quad \text{if } L \ge \frac{v^{2}}{a}$$



$$t = 2\sqrt{\frac{L}{a}} \quad \text{if } L < \frac{v^{2}}{a}$$

Short segments never reach the programmed speed. Cycle time is approximately:

$$T_{\text{cycle}} = \sum_i t_{\text{move},i} + \sum_j t_{\text{wait},j}$$

Vendor planners add jerk limiting, dynamic-model limits, and look-ahead, so these formulas are first-order estimates [Inference]. Measure actual cycle time on the controller or its virtual twin.

### Vendor Cross-Reference

| Task | FANUC iPendant | ABB FlexPendant | KUKA smartPAD | UR PolyScope |
| --- | --- | --- | --- | --- |
| Select jog frame | COORD key cycles jog systems | Jogging window: coordinate system | Jog options: world, base, tool, axis | Move screen: base, tool, feature |
| Record or overwrite a point | POINT menu or SHIFT with TOUCHUP | Modify Position | Touch Up in the inline form | Set the waypoint |
| Step through a program | STEP key with SHIFT and FWD or BWD | Step forward, step backward, step out | Program run mode (motion step, go) with Start key | Step or play from a selected node |
| Move the execution position | Move the cursor to a line | PP to Cursor, PP to Main, PP to Routine | Select a block, then use the block coincidence (BCO) run | Play from a selected node |
| Speed scaling | Override keys | Speed override | Program and manual override | Speed slider |
| Enable motion | Deadman switch with the pendant enable switch | Enabling device and Motors On | Enabling switch and Drives On | Freedrive button or enabling device (3PE accessory, where fitted) |
| Inspect variables | Data screens (registers, position registers) | Program Data window | Variable display and overview | Variables tab |
| Backup | File menu or all-files backup to USB or memory card | Backup and Restore | Archive to USB or network | Save program and installation files |

Where an entry names a key or function, verify against the manual for the installed software, since labels differ across versions.

### Vendor Workflows

#### FANUC iPendant (TP Programs)

1. Set the pendant enable switch ON and select a manual mode.
2. Select or create a program. Set `UFRAME_NUM` and `UTOOL_NUM` at the start of the program.
3. Jog to the first position and insert a motion instruction from the POINT menu. Choose the motion format (joint, linear, circular), the speed, and the termination.
4. Repeat for each point, then add I/O, waits, labels, and calls.
5. Test with the STEP key active and step forward with SHIFT held. Repeat in backward step for verification where supported.
6. Touch up points by jogging and recording with SHIFT and TOUCHUP.
7. Back up programs and system files through the file menu.

**Example (TP listing)**



```
/PROG PICK_DEMO
   1:  UFRAME_NUM=1 ;
   2:  UTOOL_NUM=1 ;
   3:J P[1:Home] 100% FINE ;
   4:J P[2:PickAppr] 80% CNT50 ;
   5:L P[3:Pick] 100mm/sec FINE ;
   6:  DO[1]=ON ;
   7:  WAIT   0.30(sec) ;
   8:L P[2:PickAppr] 500mm/sec CNT30 ;
```

The text listing (`.LS`) also contains a position section where each point is stored with its frame and tool numbers and configuration. The layout below is approximate, and exact formatting varies by software version:



```
/POS
P[3:"Pick"]{
   GP1:
	UF : 1, UT : 1,		CONFIG : 'N U T, 0, 0, 0',
	X =   520.000  mm,	Y =    80.000  mm,	Z =   210.000  mm,
	W =  -180.000 deg,	P =     0.000 deg,	R =     0.000 deg
};
```

Because the user frame and tool numbers are stored with each position, a point taught under the wrong frame number executes in the frame it was taught under [behavior depends on the program and system variable settings; verify on the controller].

#### ABB FlexPendant (RAPID)

1. Select a manual mode and press the enabling device. Press Motors On.
2. Open the Jogging window and choose the motion mode (axes, linear, reorient), coordinate system, and the active tool and work object.
3. Open the Program Editor, select a routine, and place the cursor. Add instructions from the instruction picker (`MoveJ`, `MoveL`, `SetDO`, `WaitDI`).
4. Jog to the target and apply Modify Position to store the current pose in the selected instruction's target.
5. Use the debug functions to place the program pointer (PP to Cursor, PP to Routine, PP to Main), then step forward or backward.
6. Create or refine tool and work object data in the Calibration or Program Data windows.
7. Back up the system.

Two pointers matter during testing. The **program pointer** marks the next instruction to be executed, and the **motion pointer** marks the motion instruction currently being executed. They can differ when the controller looks ahead.

**Example (generated RAPID)**

```rapid
PROC PickDemo()
    MoveJ pHome, v1000, fine, tGripper\WObj:=wobj0;
    MoveJ Offs(pPick,0,0,100), v500, z50, tGripper\WObj:=wobjConv;
    MoveL pPick, v100, fine, tGripper\WObj:=wobjConv;
    SetDO doGripperClose, 1;
    WaitTime 0.3;
    MoveL Offs(pPick,0,0,100), v300, z20, tGripper\WObj:=wobjConv;
ENDPROC
```

When instructions are added from the pendant with inline data, the target appears as `*`, for example `MoveL *, v100, fine, tGripper\WObj:=wobjConv;`. The pose is then stored inside that instruction rather than in a named `robtarget`.

#### KUKA smartPAD (KRL)

1. Set the mode selector to T1. Switch on the drives and hold the enabling switch.
2. Select the tool and base numbers in the jog options and check the load data.
3. In the editor, insert a motion command through the inline form. Choose the motion type, point name, velocity, and approximation setting.
4. Jog to the position and use Touch Up to store the pose in the point.
5. Select the program and run a block coincidence (BCO) run, so the robot moves to the first point before program execution continues.
6. Step through the program with the program run mode set to motion step, and hold the Start key to move.
7. Archive the controller when finished.

Taught motions are stored as folds. The generated text looks like the following, and exact output varies by KSS version:

```krl
;FOLD PTP P1 Vel=100 % PDAT1 Tool[1]:Gripper Base[1]:Table
$BWDSTART = FALSE
PDAT_ACT=PPDAT1
FDAT_ACT=FP1
BAS(#PTP_PARAMS,100)
PTP XP1
;ENDFOLD
```

The pose of `XP1` lives in the program's `.dat` file as an `E6POS` entry, and the tool and base numbers are stored in the associated frame data.

#### Universal Robots PolyScope

1. Check the TCP, payload, and mounting settings in the Installation tab. Define features (base, plane, point) for fixtures.
2. Open the program tree and insert `MoveJ` or `MoveL` nodes. Add waypoint nodes beneath them.
3. Use the Move screen to jog, or hold the freedrive button to move the arm by hand. Press the button to set the waypoint.
4. Add `Set`, `Wait`, `If`, `Loop`, `Thread`, or `Script` nodes for logic.
5. Run with the speed slider low, using the step or play-from-selected-node controls.
6. Save the program and the installation file.

Waypoints can be fixed, relative, or variable, and a waypoint taught relative to a feature moves with that feature when the feature is re-taught.

```text
Robot Program
  BeforeStart
    Set payload 1.2 kg
  Robot Program
    MoveJ
      Home           (waypoint)
    MoveL
      Approach_Pick  (waypoint, relative to Fixture feature)
      Pick           (waypoint, relative to Fixture feature)
    Set DO[0] = High
    Wait 0.3 s
    MoveL
      Approach_Pick
```

This is a conceptual rendering of the program tree rather than a file format. A newer PolyScope generation may differ in layout and capabilities [version dependent].

**Example Session**

A short session teaching a pick on a fixture looks like this on any of the platforms above:

1. Select the manual reduced-speed mode and verify the active tool, frame, and payload.
2. Jog the robot above the pick position and record it as the approach pose with a joint move.
3. Jog down to the part in small increments in the tool frame, record the pick pose with a linear move and exact stop.
4. Add the gripper output and a short wait or sensor check.
5. Add the retreat as an offset from the pick pose.
6. Step through at 10 percent override, then repeat at higher override.

**Output**

The result is a four-instruction motion sequence (approach, pick, grip, retreat) whose geometry derives from a single taught point. The vendor listings above show what each platform generates.

### Editing and Modifying Programs

| Operation | Typical support |
| --- | --- |
| Insert, delete, copy, paste lines | All platforms |
| Find and replace | Available on most (variable names, labels, numbers) |
| Renumber lines | FANUC TP renumber function |
| Change point data | Touch-up, or numeric entry in position screens |
| Apply an offset to a group of points | Program shift or offset functions, or a frame change |
| Mirror a program | Mirror functions where available [option dependent] |
| Edit while running | Often restricted. Programs typically must be stopped, and some platforms restrict edits in automatic mode. |

**Frame-based programming** lets one frame update correct many points. If a fixture moves, re-teach the frame (typically three or four points) rather than every point in the program. This works only if the points were taught relative to that frame.

**Pallet and pattern work:** teach reference corners and compute the pattern with offsets or a palletizing function, rather than teaching every slot. This reduces teaching time and touch-up errors.

### Testing and Debugging

1. **Step test:** execute one instruction at a time at low override in a manual mode. Watch the TCP, the cable dress, and the I/O state.
2. **Forward and backward stepping:** backward stepping helps verify retreat paths. Support and behavior vary by platform and motion type [version dependent].
3. **Position the execution pointer:** start from a chosen line or routine to test a section.
4. **Simulated I/O:** simulate inputs and outputs, so the program can run without the real peripherals. Remove simulation flags before production.
5. **Machine lock or dry-run modes:** some controllers can execute a program without moving the robot (for example FANUC machine lock). This is useful for logic checks [feature availability varies].
6. **Speed ramp:** increase override in steps (for example 10, 25, 50, 100 percent), rerunning the full cycle at each step.
7. **Monitor variables:** watch registers, counters, and flags in the data screens during the run.
8. **Read the logs:** each platform keeps an alarm or event history with timestamps and error codes.

| Symptom | Likely causes |
| --- | --- |
| Point not reachable | Target outside the workspace, joint limit, or wrong arm configuration |
| Motion stops near a pose | Singularity or joint limit |
| Robot approaches from an unexpected direction | Configuration flag differs between the start pose and the target |
| Position offset after frame edit | Points were taught under a different frame or tool |
| Overspeed or jerky motion | Short segments with high speed, blending interactions |
| Collision detection trips | Wrong payload data, or genuine contact |

### Accuracy and Repeatability

Teaching on the real robot records the encoder-based pose the robot actually reached. Even with a kinematic model that has small errors in absolute accuracy, the robot repeats the taught pose within its repeatability (specified per ISO 9283). Accuracy matters more when poses come from simulation or are computed rather than taught.

- **Replacing a robot or motor:** taught poses may shift because the mastering or calibration changed. Re-master and re-verify critical points.
- **After a collision:** re-check tool definition, mastering, and critical taught points, since a bent tool or shifted encoder invalidates them.
- **Thermal and wear effects:** may produce small drift. Whether this matters depends on tolerance. [Unverified: magnitude varies by robot model and application.]
- **Unidirectional approach:** approaching critical points from a consistent direction reduces backlash effects in the final positioning.

### Backup, Versioning, and Change Management

Programs edited at the pendant should be exported and tracked in version control.

| Platform | Typical export |
| --- | --- |
| FANUC | `.TP` binary programs and `.LS` text listings, plus system files (`.VR`, `.SV`, `.IO`) from the file menu |
| ABB | System backup folder containing RAPID modules and system parameters |
| KUKA | Archive (zip) containing programs, data, and configuration |
| Universal Robots | Program (`.urp`) and installation (`.installation`) files |

Formats and folder layouts vary by version, so treat this table as a guide.

**Practices**

- Back up before teaching, after teaching, and before and after any software or hardware change.
- Use meaningful names and a changelog (who, when, which points, why).
- Restrict edit permissions with the controller's user levels and passwords.
- Keep a "known good" backup for each production release.
- Diff exports in version control, and review point changes against tolerances.

**Example (comparing taught KRL points between two exports)**

```python
#!/usr/bin/env python3
"""Compare taught E6POS points between two KRL .dat files."""
import re
import sys
from pathlib import Path

POS_RE = re.compile(
    r"DECL\s+E6POS\s+(?P<name>\w+)\s*=\s*\{(?P<body>[^}]*)\}",
    re.IGNORECASE,
)
LINEAR = ("X", "Y", "Z")
ANGULAR = ("A", "B", "C")
DISCRETE = ("S", "T")


def parse_points(text):
    points = {}
    for m in POS_RE.finditer(text):
        fields = {}
        for item in m.group("body").split(","):
            parts = item.split()
            if len(parts) != 2:
                continue
            key, raw = parts[0].upper(), parts[1]
            try:
                fields[key] = float(raw)
            except ValueError:
                fields[key] = raw          # e.g. status/turn written as a bit string
        points[m.group("name").upper()] = fields
    return points


def num(fields, key):
    value = fields.get(key)
    return value if isinstance(value, float) else None


def angle_diff(a, b):
    return abs((a - b + 180.0) % 360.0 - 180.0)


def compare(old, new, tol_mm=0.5, tol_deg=0.1):
    report = []
    for name in sorted(old.keys() | new.keys()):
        if name not in new:
            report.append(f"REMOVED  {name}")
            continue
        if name not in old:
            report.append(f"ADDED    {name}")
            continue
        o, n = old[name], new[name]
        diffs = []
        for k in LINEAR:
            a, b = num(o, k), num(n, k)
            if a is not None and b is not None and abs(a - b) > tol_mm:
                diffs.append(f"{k} {a:.2f}->{b:.2f}")
        for k in ANGULAR:
            a, b = num(o, k), num(n, k)
            if a is not None and b is not None and angle_diff(a, b) > tol_deg:
                diffs.append(f"{k} {a:.2f}->{b:.2f}")
        for k in DISCRETE:
            if o.get(k) != n.get(k):
                diffs.append(f"{k} {o.get(k)}->{n.get(k)}")
        if diffs:
            report.append(f"CHANGED  {name}: " + ", ".join(diffs))
    return report


def main():
    if len(sys.argv) != 3:
        sys.exit("usage: diff_points.py OLD.dat NEW.dat")
    old = parse_points(Path(sys.argv[1]).read_text(errors="replace"))
    new = parse_points(Path(sys.argv[2]).read_text(errors="replace"))
    lines = compare(old, new)
    print("\n".join(lines) if lines else "No point changes above tolerance.")
    return 1 if lines else 0


if __name__ == "__main__":
    sys.exit(main())
```

**Output**



```
CHANGED  XP2: Z 300.00->298.40, C 180.00->179.20
ADDED    XP7
```

**Limitations:** the script compares Euler angles, and different `A, B, C` triples can represent nearly the same orientation near gimbal-lock configurations, so a rotation-matrix comparison is more robust there. It also ignores tool and base numbers stored in the frame data, so a point re-taught under a different frame would not be flagged.

### Complementary Programming Methods

| Method | Description | Role relative to the pendant |
| --- | --- | --- |
| Lead-through / hand guiding | Operator moves the arm by hand and records poses | Faster for coarse teaching, typically paired with pendant refinement |
| Offline programming (OLP) | Programs generated in simulation from CAD | Reduces robot downtime. Touch-up on the pendant corrects the simulation-to-real calibration gap |
| Teaching by demonstration | Motion captured from a human or tracked tool | Emerging in some applications. [Unverified: maturity varies by vendor and use case] |
| Sensor-guided correction | Vision or force sensing adjusts poses at run time | Reduces dependence on exact taught poses |

A common hybrid workflow is to generate the program offline, then use the pendant to calibrate frames and touch up the critical points.

### Customizing the Pendant Interface

Operators often need to interact with the program during production (confirm a recovery, enter a count). Vendors offer mechanisms for this [option dependent]:

- **Message boxes and prompts:** simple dialogs from the program (for example RAPID `UIMessageBox`, URScript `popup`).
- **User screens and custom views:** FANUC user screens, ABB FlexPendant SDK custom views, KUKA user dialogs.
- **Plug-in architectures:** Universal Robots URCaps add program nodes, toolbars, and installation pages.

Keep operator prompts short, unambiguous, and tied to a defined recovery action. Avoid designs where an operator can resume production without the cell being in a verified safe state.

### Common Pitfalls

- **Wrong tool or frame active** while teaching, which produces poses that execute incorrectly later.
- **Wrong payload**, which affects collision detection and hand guiding.
- **Shared point modified unintentionally**, because several instructions reference it.
- **Configuration mismatch:** the target was taught in a different arm configuration than the start pose.
- **Teaching at high override** and losing fine control near fixtures.
- **Blended point treated as exact:** I/O or process timing assumes the TCP reached the point.
- **Simulation or forced I/O left on** after commissioning.
- **Program left in step or manual-test state** when returning to automatic.
- **No backup before changes**, making it impossible to identify what was altered.
- **Pendant left in the cell** or an E-stop left pressed, causing confusion or blocked restart.

### Checklists

**Before teaching**

- Pendant E-stop and enabling device tested
- Manual reduced-speed mode selected and cell secured
- Tool, payload, and frames verified (touch a known reference point)
- Latest backup exists
- Collision risks and cable dress inspected

**After teaching**

- Every changed point reviewed for shared use
- Full cycle step-tested, then run with a stepwise speed ramp
- Simulated and forced I/O cleared
- Program exported, versioned, and annotated
- Guarding restored and mode returned to the production setting

**Conclusion**

Teach pendant programming is a disciplined loop of jogging, recording, testing, and refining, performed within the safety framework of the enabling device and manual speed limits. The workflow is similar across vendors, but menu names, how points and frames are stored, step and pointer semantics, and backup formats differ. Reliable results depend on correct tool, frame, and payload data, careful handling of shared points and blending, thorough stepwise testing, and disciplined backup and version control.

**References**

Consult the manual revision matching the installed controller software, since menus, keys, and options are version dependent.

- FANUC: *Operator's Manual (TP programming)* and *Handling Tool / Setup and Operations Manual* for the installed R-30iB family software
- ABB: *Operating manual, IRC5 with FlexPendant* and *Operating manual, OmniCore*
- KUKA: *KUKA System Software 8.x Operating and Programming Instructions for System Integrators* and *Operating Instructions for the smartPAD*
- Universal Robots: *User Manual* for the installed PolyScope version
- Standards: ISO 10218-1 and ISO 10218-2 (industrial robot safety, confirm the current edition), IEC 60947-5-8 (three-position enabling switches), ISO 9283 (manipulator performance criteria)

**Related Topics**

- Tool center point and work-object calibration procedures
- Robot mastering and calibration after maintenance
- Offline programming and simulation touch-up workflows
- Hand guiding, lead-through teaching, and collaborative robot safety (ISO/TS 15066)
- Vendor robot languages and motion instruction semantics
- Palletizing and pattern-generation functions
- Backup, restore, and version control for controller programs
- Operator HMI design and recovery routines
- Safety configuration, risk assessment, and lockout procedures