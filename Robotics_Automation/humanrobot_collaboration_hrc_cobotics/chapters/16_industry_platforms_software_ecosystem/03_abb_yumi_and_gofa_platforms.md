## ABB YuMi and GoFa Platforms


### Overview

ABB's collaborative robot portfolio addresses two distinct application classes. **YuMi** (IRB 14000) is a dual-arm, small-parts-assembly cobot introduced in 2015 for precision handling alongside humans. **GoFa** (CRB 15000) is a single-arm, mid-payload cobot introduced in 2021 for material handling, machine tending, packaging, and light assembly. A related single-arm variant, **SWIFTI** (CRB 1100), targets higher speed in collaborative-adjacent applications. Both YuMi and GoFa run on ABB's **OmniCore**-generation or **IRC5**-generation controller ecosystems, depending on model and revision, and are programmed with **RAPID**, **Wizard Easy Programming**, or **RobotStudio**.

**Key Points**

- YuMi: dual-arm, 7 axes per arm (14 total), designed for small parts assembly, electronics, and lab automation.
- GoFa: single arm, 6 axes, payload up to 5 kg (CRB 15000-5/0.95) and variants with longer reach (up to 10 kg on CRB 15000-10/1.52).
- Both are designed around ISO 10218 and ISO/TS 15066 collaborative-operation principles (power and force limiting, speed and separation monitoring, hand guiding, safety-rated monitored stop) subject to a mandatory application-level risk assessment.
- Specifications below are representative; they vary by model revision and should be verified against the current ABB product datasheet.

### Platform Comparison

| Attribute | YuMi (IRB 14000) | GoFa (CRB 15000) |
| --- | --- | --- |
| Configuration | Dual-arm, 7 axes per arm | Single arm, 6 axes |
| Typical payload | 0.5 kg per arm | 5 kg (0.95 m reach), 10 kg (1.52 m reach) variants |
| Typical reach | ~559 mm per arm | 950 mm to 1520 mm depending on variant |
| Repeatability | ~0.02 mm | ~0.02 mm to 0.05 mm depending on variant |
| Primary use | Small-parts assembly, electronics, test handling | Machine tending, packaging, palletizing-light, screwdriving |
| Controller | Integrated IRC5 Compact-derived controller (IRB 14000); newer revisions vary | Integrated OmniCore-derived controller |
| Collaborative safety | Inherent low-mass design, soft padding | Integrated force sensing at joints |
| Programming | RAPID, RobotStudio, Lead-through, Wizard | RAPID, Wizard Easy Programming, RobotStudio, hand guiding |

[Unverified] Exact figures vary by production batch, model suffix, and firmware; treat the table as orientation, not a specification.

### YuMi (IRB 14000)

#### Mechanical Design

YuMi's defining characteristic is its **two 7-axis arms** mounted on a shared torso. The redundant seventh axis on each arm provides null-space motion, enabling elbow repositioning without changing the tool pose, which helps in cluttered workcells and human-shared spaces.

- **Lightweight structure**: magnesium-alloy skeleton with a floating plastic cover of padded material to distribute impact forces.
- **Integrated cabling**: signals and air are routed through the arms and to the hand.
- **Integrated hand options**: a servo-electric parallel gripper with an optional vacuum module, plus a vision option in the hand (Cognex-based integrated camera variants).
- **Air supply**: compressed air routed through the arm for vacuum ejectors.

**Key Points**

- Low moving mass and padded covers reduce contact energy, supporting force-limited collaboration.
- Dual-arm coordination enables human-like bimanual tasks (hold with one hand, operate with the other).

#### Software Stack

- **RAPID**: ABB's proprietary structured programming language.
- **RobotStudio**: PC-based offline programming and simulation environment with a virtual controller.
- **Lead-through programming**: manual guiding of arms to capture waypoints.
- **SmartGripper interface**: parameterized gripping through a dedicated RAPID API.
- **YuMi Add-in for RobotStudio**: dual-arm program synchronization and coordinated motion.
- **Externally Guided Motion (EGM)**: real-time streaming interface (UDP-based) for external path correction and sensor-driven control (option availability depends on controller and licensing).
- **Robot Web Services (RWS)**: REST-style HTTP interface for reading state, I/O, and RAPID variables.

**Example: Dual-arm task synchronization in RAPID**

```rapid
MODULE YuMiSyncExample
    ! Joint targets for each arm (values illustrative)
    CONST jointtarget jtHomeL := [[0,-130,30,0,40,0],[135,9E9,9E9,9E9,9E9,9E9]];
    CONST jointtarget jtHomeR := [[0,-130,30,0,40,0],[-135,9E9,9E9,9E9,9E9,9E9]];

    PERS tasks task_list{2} := [["T_ROB_L"],["T_ROB_R"]];
    VAR syncident sync1;
    VAR syncident sync2;

    PROC main()
        ! Both arms move to a known home pose in a synchronized manner
        MoveAbsJ jtHomeL, v200, fine, tool0;
        WaitSyncTask sync1, task_list;

        ! Left arm holds, right arm operates (task-specific code follows)
        ! ...

        WaitSyncTask sync2, task_list;
    ENDPROC
ENDMODULE
```

[Unverified] Joint values, tool definitions, and task names above are illustrative. In a real YuMi installation, each arm is a separate RAPID task (for example `T_ROB_L` and `T_ROB_R`) and synchronization requires a multitasking-enabled controller configuration.

#### Typical Applications

- Consumer electronics assembly (connectors, small fasteners, flex cables).
- Laboratory automation (pipette handling, sample tubes).
- Small-parts kitting and pick-and-place.
- Test-fixture loading for PCB and module testing.

### GoFa (CRB 15000)

#### Mechanical and Safety Design

GoFa is a 6-axis cobot with a **hollow-wrist, integrated-cabling** architecture. It targets higher speed and payload than YuMi while retaining collaborative safety.

- **Joint torque/force sensing** at the joints enables contact detection and power/force limiting.
- **Integrated I/O and power** through the wrist for grippers and tools, reducing external cable hazards.
- **Speeds**: TCP speed up to 2.2 m/s in the higher-speed variants, subject to the safety configuration in force. [Unverified] Available speed while in collaborative mode is normally limited by the risk assessment and ISO/TS 15066 body-region limits.
- **Ingress protection**: IP54 typical, with variants specifying higher ratings; consult the datasheet.
- **Mounting**: floor, wall, or ceiling with orientation limits.

**Key Points**

- GoFa's safety functions are integrated in the controller and joint electronics; safety-rated functions include safety-rated speed limits, safety-rated stops, and tool/zone monitoring (OmniCore SafeMove-family functions, licensing dependent).
- Cobot status is displayed on a **light ring** at the wrist indicating states such as ready, running, error, and hand guiding.

#### Software Stack

- **OmniCore controller** (the GoFa's integrated controller is OmniCore-generation): supports RAPID, PC SDK, and industrial fieldbuses.
- **Wizard Easy Programming**: block-based graphical programming with drag-and-drop skills, run from the FlexPendant or a tablet-style interface.
- **Lead-through / hand-guiding programming** with a hand-guide button on the arm.
- **RobotStudio**: offline programming and simulation, including a virtual OmniCore controller.
- **AppStudio** (where available): builds custom operator interfaces for the FlexPendant.
- **Fieldbus options**: PROFINET, EtherNet/IP, and EtherCAT are available depending on controller options. [Unverified] Confirm the specific fieldbus set against your controller's option list.
- **Interfaces for external control**: RWS (HTTP/REST), EGM (real-time), and Socket Messaging from RAPID.

**Example: Simple machine-tending routine in RAPID**

```rapid
MODULE GoFaTending
    CONST robtarget pPickApproach := [[400,0,300],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget pPick         := [[400,0,200],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget pPlaceApproach:= [[300,300,300],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget pPlace        := [[300,300,200],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];

    PROC main()
        WHILE TRUE DO
            ! Wait for part-present signal from the fixture or conveyor
            WaitDI diPartPresent, 1;

            MoveJ pPickApproach, v500, z10, tGripper\WObj:=wobj0;
            MoveL pPick, v100, fine, tGripper\WObj:=wobj0;
            SetDO doGripperClose, 1;
            WaitTime 0.3;
            MoveL pPickApproach, v200, z10, tGripper\WObj:=wobj0;

            MoveJ pPlaceApproach, v500, z10, tGripper\WObj:=wobj0;
            MoveL pPlace, v100, fine, tGripper\WObj:=wobj0;
            SetDO doGripperClose, 0;
            WaitTime 0.3;
            MoveL pPlaceApproach, v200, z10, tGripper\WObj:=wobj0;

            ! Signal cycle complete to the machine or PLC
            PulseDO doCycleDone;
        ENDWHILE
    ENDPROC
ENDMODULE
```

[Unverified] Target coordinates, tool data (`tGripper`), signal names, and speed data are illustrative and must be defined and calibrated for a real cell. Behavior depends on controller configuration and RobotWare version.

#### Typical Applications

- Machine tending (CNC, injection molding, press loading).
- Packaging and light palletizing.
- Screwdriving and small-part assembly.
- Testing and inspection with mounted sensors or cameras.

### Programming Paradigms

#### Wizard Easy Programming

Wizard is ABB's block-based, no-code interface aimed at operators and technicians without RAPID expertise.

- Blocks represent skills: move, grip, wait for input, loop, conditional.
- Programs are composed graphically and executed on the controller.
- Practical limit: complex logic, data structures, and custom communication generally require RAPID.

#### Lead-Through (Hand Guiding)

- The operator physically moves the arm, and taught poses are stored as targets.
- Requires the arm to be in a hand-guiding-enabled mode; an enabling-device or hand-guide button is used.
- Safety: the hand-guiding function must be included in the risk assessment (ISO 10218-1 and ISO 10218-2 describe hand-guiding requirements).

#### RAPID

- Structured, procedural language with modules, routines, and typed data (`robtarget`, `jointtarget`, `tooldata`, `wobjdata`).
- Supports multitasking (multiple parallel RAPID tasks), interrupts (`TRAP`), and error handlers (`ERROR`).
- Motion instructions: `MoveJ`, `MoveL`, `MoveC`, `MoveAbsJ`, and variants.

#### RobotStudio

- Offline programming, cell layout, reachability analysis, collision detection, and cycle-time estimation.
- Includes a **Virtual Controller** that runs the same RobotWare as the physical controller, enabling realistic simulation.
- Provides Add-ins for specific robots and Smart Components for simulated peripherals.

### Safety Architecture

Collaborative operation with ABB cobots relies on layered safety measures. The four collaboration modes defined in ISO 10218 and ISO/TS 15066 are:

1. **Safety-rated monitored stop**
2. **Hand guiding**
3. **Speed and separation monitoring**
4. **Power and force limiting**

**Key Points**

- Cobots are not automatically "safe": safety depends on the **complete application**, including tool, payload, workpiece shape, speed, and the human body regions that may be contacted.
- ISO/TS 15066 provides body-region-specific limits for transient and quasi-static contact, informing the maximum allowable speed for a given effective mass.
- An application-level risk assessment (ISO 12100 method, ISO 10218-2 requirements) is mandatory.

The physical relationship behind power and force limiting can be summarized by the kinetic energy of the moving system:

$$E_k = \frac{1}{2} m_{eff} v^2$$

where $m_{eff}$ is the effective mass of the robot and payload at the contact point and $v$ is the relative speed. Reducing speed near humans lowers transferable energy quadratically.

The maximum permissible speed for a given contact scenario can be estimated from an allowable force limit as follows (ISO/TS 15066 Annex A model):

$$v_{max} = \frac{F_{max}}{\sqrt{k \cdot \mu}}$$

where $F_{max}$ is the body-region force limit, $k$ is the effective spring constant of the body region, and $\mu$ is the reduced mass of the two-body system.

[Unverified] The specific $F_{max}$ and $k$ values for each body region are tabulated in ISO/TS 15066 and should be taken from the current standard edition, not from this reference. Consult the standard directly.

### Architecture Diagrams

#### System Architecture

```mermaid
flowchart TD
    subgraph Dev[Development Environment]
        RS[RobotStudio]
        VC[Virtual Controller]
        RS --> VC
    end

    subgraph Cell[Physical Workcell]
        CTRL[Controller - IRC5 or OmniCore]
        ARM[Robot Arm - YuMi or GoFa]
        GRP[Gripper / End Effector]
        SENS[Sensors / Vision]
        CTRL --> ARM
        ARM --> GRP
        SENS --> CTRL
    end

    subgraph Ext[External Systems]
        PLC[PLC via PROFINET / EtherNet/IP]
        APP[Custom App via RWS / EGM]
        MES[MES / SCADA]
    end

    RS -- Deploy RAPID --> CTRL
    CTRL <--> PLC
    CTRL <--> APP
    PLC <--> MES
```

#### Programming Method Selection

```mermaid
flowchart TD
    A[New Application] --> B{Operator has RAPID skills?}
    B -- No --> C{Task is simple sequence?}
    C -- Yes --> D[Wizard Easy Programming]
    C -- No --> E[Hand Guide for waypoints, then RAPID for logic]
    B -- Yes --> F{Need offline validation?}
    F -- Yes --> G[RobotStudio + Virtual Controller]
    F -- No --> H[Direct RAPID on Controller]
    G --> I[Deploy to Physical Controller]
    H --> I
    D --> I
    E --> I
```

### External Integration Interfaces

#### Robot Web Services (RWS)

RWS exposes controller state and control through HTTP. Common operations include reading and writing I/O signals, reading RAPID variables, and starting or stopping execution.

**Example: Reading an I/O signal via RWS (Python)**

```python
import requests
from requests.auth import HTTPDigestAuth

CONTROLLER = "https://192.168.125.1"   # default service-port address (illustrative)
AUTH = HTTPDigestAuth("Default User", "robotics")  # default credentials; change in production

def read_signal(name: str) -> str:
    url = f"{CONTROLLER}/rw/iosystem/signals/{name}"
    headers = {"Accept": "application/hal+json;v=2.0"}
    r = requests.get(url, auth=AUTH, headers=headers, verify=False, timeout=5)
    r.raise_for_status()
    return r.json()["state"][0]["lvalue"]

if __name__ == "__main__":
    print("diPartPresent =", read_signal("diPartPresent"))
```

[Unverified] URL paths, JSON field names, and authentication behavior differ between IRC5 (RWS 1.0) and OmniCore (RWS 2.0), and between RobotWare releases. Enabling HTTPS certificate verification is recommended in production.

#### Externally Guided Motion (EGM)

- UDP-based, protobuf-encoded interface for streaming position or velocity references at controller-cycle-related rates (typically on the order of 4 ms to 48 ms).
- Enables sensor-guided path correction, visual servoing, and external motion planners.
- Requires the corresponding controller option to be installed.

#### PC SDK and Other APIs

- **PC SDK**: .NET-based library to build PC applications that interact with the controller.
- **Socket Messaging** in RAPID: TCP/UDP communication with external devices.
- **ROS integration**: community and ABB-supported packages (for example `abb_libegm` and `abb_robot_driver`) bridge ROS to ABB controllers using EGM and RWS. [Unverified] Package maintenance status and supported ROS distributions change over time.

### Deployment Workflow

**Example: Typical GoFa cell commissioning sequence**

1. **Risk assessment**: define tasks, hazards, human interaction, and required collaboration mode(s).
2. **Mechanical installation**: mount base, verify stiffness and orientation limits, install end effector.
3. **Tool and payload definition**: configure `tooldata` and payload accurately, since force sensing and safety functions depend on correct mass and center-of-gravity data.
4. **Safety configuration**: configure speed limits, zones, and tool monitoring; validate.
5. **I/O and fieldbus setup**: map signals to PLC or gripper.
6. **Programming**: hand guide targets, refine in Wizard or RAPID.
7. **Validation**: contact-force and pressure measurements against ISO/TS 15066 limits using a certified measurement device.
8. **Documentation and handover**: risk assessment file, safety validation report, operator training.

**Key Points**

- Incorrect payload or tool data is a frequent cause of false collision detection and unsafe force behavior.
- Safety validation is performed on the physical installed system, not only in simulation.

### Selection Guidance

| Requirement | Better fit |
| --- | --- |
| Small components, fine bimanual assembly | YuMi |
| Larger parts, machine loading, up to ~10 kg | GoFa (long-reach variant) |
| Human-shared workspace with limited guarding | Either, subject to risk assessment |
| Fast cycle time with limited human interaction | Consider SWIFTI or a conventional industrial robot |
| Non-expert programming | GoFa with Wizard |

### Common Pitfalls

- Assuming "collaborative" means "no risk assessment needed".
- Using default payload data instead of measured tool mass and center of gravity.
- Treating simulation timing as guaranteed cycle time: simulated cycle times are estimates and may differ on physical hardware.
- Exposing RWS with default credentials on an open network.
- Ignoring that end-effector geometry (sharp edges, pinch points) can dominate the risk even when the arm itself is force-limited.

### Conclusion

YuMi and GoFa represent two complementary points in ABB's cobot portfolio: YuMi optimizes dexterity and precision for small-parts bimanual assembly, while GoFa optimizes payload, reach, and integration ease for general collaborative automation. Both share the RAPID and RobotStudio ecosystem, enabling common skills and tools across platforms, while safe deployment always depends on a validated, application-specific risk assessment.

**Related Topics**

- ISO 10218-1/-2 and ISO/TS 15066 collaborative operation requirements
- OmniCore controller architecture and RobotWare versions
- SafeMove safety functions and configuration
- RobotStudio Virtual Controller and Smart Components
- Externally Guided Motion (EGM) and sensor-guided control
- ROS integration for ABB manipulators (`abb_libegm`, `abb_robot_driver`)
- Wizard Easy Programming skill development
- End-effector design and safety for cobots
- Comparison with Universal Robots, FANUC CRX, and KUKA LBR iiwa platforms