## FANUC CRX Series


### Overview

The **FANUC CRX series** is FANUC's family of 6-axis collaborative robots, introduced in 2019 with the CRX-10iA and CRX-10iA/L and since expanded to additional payload and reach classes. It is positioned for applications where people and robots share a workspace without the need for traditional safety fencing, subject to an application-level risk assessment. The series is distinguished by its **tablet-based, icon-driven programming (Tablet Teach Pendant, TP)**, integrated **contact-stop force/torque sensing**, and compatibility with the broader **FANUC controller, software, and vision ecosystem**.

**Key Points**

- CRX is FANUC's collaborative line; the older **CR series** (for example CR-7iA, CR-35iA) preceded it and used a different design generation.
- The series is marketed with a long-life design target (FANUC advertises up to 8 years of maintenance-free operation for the mechanical unit under specified conditions). [Unverified] Actual service life depends on duty cycle, payload, environment, and maintenance practice.
- Specifications vary by model and revision; values in this reference are representative and should be verified against the current FANUC datasheet.
- Model names include the payload class in kg (for example CRX-10iA = 10 kg) and suffixes such as `/L` for the long-reach variant.

### Model Lineup

| Model | Approx. Payload | Approx. Reach | Notes |
| --- | --- | --- | --- |
| CRX-5iA | 5 kg | ~994 mm | Compact, light-payload tending and assembly |
| CRX-10iA | 10 kg | ~1249 mm | Original flagship, general purpose |
| CRX-10iA/L | 10 kg | ~1418 mm | Long-reach variant |
| CRX-20iA/L | 20 kg | ~1418 mm | Higher payload, palletizing, heavier tending |
| CRX-30iA | 30 kg | ~1889 mm | Extended payload and reach, palletizing |
| CRX-25iA | 25 kg | ~1889 mm | Long-reach heavy-payload variant |

[Unverified] Model availability, exact payload and reach figures, and regional offerings change with product revisions. The table is an orientation aid, not a specification. Consult the current FANUC CRX catalog for authoritative values.

### Mechanical and Sensing Design

#### Structure

- **Six-axis articulated arm** with a hollow-wrist-style integrated cabling design that keeps utility lines inside the arm.
- **Rounded, lightweight arm housing** to reduce the effective mass and pinch/trap hazards.
- **Integrated wrist connector** providing power, signal, and I/O to end-of-arm tooling.
- **Multi-orientation mounting**: floor, ceiling, and wall mounting are supported within model-specific limits. [Unverified] Verify payload derating for non-floor mounts against the datasheet.
- **Ingress protection**: typically IP67 for the arm on many models, which is notably higher than many competing cobots. [Unverified] Confirm the rating per model and per axis area.

#### Contact Detection

CRX robots detect contact through **joint torque sensing** and controller-side dynamics modeling, and stop or retreat when an unexpected external force is detected.

- Contact detection sensitivity is configurable, and correct **payload and tool data** are needed for accurate detection.
- Contact detection is part of the **power and force limiting (PFL)** collaboration approach defined in ISO 10218 and ISO/TS 15066.
- The stop behavior after contact (stop in place, retreat) is configurable.

The kinetic energy of the moving system, which governs potential contact severity, is:

$$E_k = \frac{1}{2} m_{eff} v^2$$

where $m_{eff}$ is the effective mass (arm plus payload as seen at the contact point) and $v$ is the relative speed. Because $E_k$ scales with $v^2$, reducing speed in shared zones is an effective lever for lowering contact severity.

**Key Points**

- Force-limited collaboration is application-specific: sharp tools or workpieces can create hazards even when the arm itself is force-limited.
- The **Dual Check Safety (DCS)** functions provide safety-rated position, speed, and zone monitoring and are separate from contact detection. [Unverified] DCS licensing and availability depend on the controller and configuration.

### Controller and Software Ecosystem

#### Controller

- CRX robots use the **R-30iB Mini Plus** controller family, a compact controller designed for the CRX and small-footprint cells. [Unverified] Newer controller revisions may be paired with newer CRX models; verify the controller type for each model.
- The controller runs FANUC's **system software** (FANUC OS). Feature availability depends on installed software options.
- Standard I/O includes digital I/O; fieldbus support through options (for example EtherNet/IP, PROFINET, and others depending on option and region).

#### Programming Interfaces

| Interface | Description | Typical User |
| --- | --- | --- |
| **Tablet Teach Pendant (Tablet TP)** | Tablet-style interface with icon-based programming; runs the CRX-specific interface | Operators, technicians |
| **iPendant / standard TP (option)** | Conventional FANUC teach-pendant programming with TP language | Robot programmers |
| **Hand guiding** | Physically moving the arm to teach points | Operators |
| **ROBOGUIDE** | PC-based offline programming and simulation | Integrators, engineers |
| **Karel** | Pascal-like programming language for advanced logic and system extension | Advanced programmers |
| **PC-side APIs and options** | Socket messaging, and Stream Motion options for external control | Integrators |

#### Icon-Based Programming

The tablet TP uses drag-and-drop icons representing actions such as motion, gripper control, waiting for I/O, conditionals, and loops. This approach targets rapid deployment without conventional coding. Icon programs are converted to controller programs that run on the robot.

**Example: Conceptual icon-program sequence for machine tending**

1. Wait for part-ready input.
2. Move to approach position above the pick location.
3. Move to pick position (linear, reduced speed).
4. Close gripper output.
5. Move to approach position.
6. Move to machine-door position.
7. Open gripper output.
8. Set cycle-complete output.
9. Loop.

#### TP Language Example

FANUC TP programs use numbered lines, position registers, and standard motion instructions. Below is an illustrative program for a pick-and-place cycle.

```text
/PROG PICK_PLACE
/MN
   1:  UFRAME_NUM=1 ;
   2:  UTOOL_NUM=1 ;
   3:  J P[1:Home] 50% FINE ;
   4:  LBL[1] ;
   5:  WAIT DI[1]=ON ;
   6:  J P[2:PickApproach] 50% CNT50 ;
   7:  L P[3:Pick] 200mm/sec FINE ;
   8:  RO[1]=ON ;
   9:  WAIT 0.30(sec) ;
  10:  L P[2:PickApproach] 300mm/sec CNT50 ;
  11:  J P[4:PlaceApproach] 50% CNT50 ;
  12:  L P[5:Place] 200mm/sec FINE ;
  13:  RO[1]=OFF ;
  14:  WAIT 0.30(sec) ;
  15:  L P[4:PlaceApproach] 300mm/sec CNT50 ;
  16:  DO[2]=PULSE,0.5sec ;
  17:  JMP LBL[1] ;
/POS
/END
```

[Unverified] Position data, signal assignments (`DI[1]`, `RO[1]`, `DO[2]`), frame and tool numbers, and speeds are illustrative. Real programs require calibrated frames, tool center point, and payload definitions. Syntax and available instructions vary with system software version.

### Vision and Sensing Integration

#### iRVision

**iRVision** is FANUC's integrated machine vision system, where vision processing runs on the robot controller, and camera data feeds directly into robot motion.

- **2D single-view** and multi-view part location for pick-and-place and conveyor tracking.
- **3D vision** options using 3D area sensors for bin picking and depalletizing.
- **Calibration**: camera-to-robot calibration using a calibration grid provides the transformation between camera and robot frames.
- **Vision offset**: the vision system returns an offset relative to a taught reference position, and the robot applies it to correct its motion.

A common offset relationship is:

$$P_{corrected} = T_{offset} \cdot P_{taught}$$

where $P_{taught}$ is the taught pose and $T_{offset}$ is the homogeneous transform reported by vision.

#### Other Sensing

- **Force sensors** (third-party or FANUC) for assembly and polishing tasks.
- **Safety scanners and light curtains** for speed and separation monitoring or area-based zoning.
- **Conveyor tracking** options for moving-line applications.

### Collaboration and Safety Architecture

ISO 10218 and ISO/TS 15066 define four collaborative operation modes:

1. Safety-rated monitored stop
2. Hand guiding
3. Speed and separation monitoring
4. Power and force limiting

CRX addresses these as follows:

| Mode | CRX Implementation |
| --- | --- |
| Safety-rated monitored stop | Safety inputs and DCS-based stop functions |
| Hand guiding | Hand-guide mode used for teaching |
| Speed and separation monitoring | External scanners plus DCS speed and zone functions [Unverified] Requires configuration and option availability |
| Power and force limiting | Built-in contact detection and force limiting |

**Key Points**

- Collaborative features do not remove the requirement for a **risk assessment** of the complete application (ISO 12100 process, ISO 10218-2 integration requirements).
- Contact-force limits for body regions are defined in ISO/TS 15066 and should be verified with a certified measurement device on the physical installation.
- Payload, tool geometry, and speed all influence contact severity.

### Architecture Diagrams

#### System Architecture

```mermaid
flowchart TD
    subgraph Dev[Development Tools]
        RG[ROBOGUIDE]
        TAB[Tablet Teach Pendant]
    end

    subgraph Cell[Workcell]
        CTRL[R-30iB Mini Plus Controller]
        ARM[CRX Arm]
        EOAT[End-of-Arm Tooling]
        CAM[iRVision Camera]
        SCAN[Safety Scanner]
        CTRL --> ARM
        ARM --> EOAT
        CAM --> CTRL
        SCAN --> CTRL
    end

    subgraph Ext[External Systems]
        PLC[PLC via EtherNet/IP or PROFINET]
        HOST[Host PC via Socket / Stream Motion]
    end

    RG -- Program transfer --> CTRL
    TAB -- Icon programming --> CTRL
    CTRL <--> PLC
    CTRL <--> HOST
```

#### Programming Method Selection

```mermaid
flowchart TD
    A[New CRX Application] --> B{Programmer has FANUC TP or Karel skills?}
    B -- No --> C{Sequence is linear with simple logic?}
    C -- Yes --> D[Tablet TP icon programming]
    C -- No --> E[Hand guide points, then add logic via standard TP]
    B -- Yes --> F{Need offline validation?}
    F -- Yes --> G[ROBOGUIDE simulation]
    F -- No --> H[Direct TP programming]
    G --> I[Deploy to controller]
    H --> I
    D --> I
    E --> I
```

### Application Domains

| Application | CRX Fit |
| --- | --- |
| Machine tending | Strong: door reach, compact base, IP-rated arm |
| Palletizing | Strong on higher-payload, longer-reach models with light-curtain or scanner-based zoning |
| Pick-and-place and packaging | Strong with iRVision |
| Screwdriving and light assembly | Suitable with torque-controlled tools; tool hazards must be assessed |
| Inspection | Suitable with vision or measurement sensors |
| Welding, dispensing, and polishing | Possible with process equipment; process hazards (heat, sparks, sharp tools) often reduce the practical benefit of collaborative mode |

### Deployment Workflow

**Example: Typical CRX commissioning sequence**

1. **Risk assessment**: identify tasks, hazards, human interaction, and required collaboration modes.
2. **Mechanical installation**: mount base within orientation and stiffness limits; install end-of-arm tooling.
3. **Tool and payload setup**: enter tool center point, tool mass, and center of gravity accurately.
4. **Safety configuration**: set contact-detection sensitivity, zones, and speed limits; configure DCS where used.
5. **I/O and fieldbus mapping**: connect gripper, sensors, and PLC signals.
6. **Programming**: hand-guide points and build logic through icons or TP.
7. **Vision calibration** (if used): calibrate camera-to-robot frames and validate offsets.
8. **Validation**: measure contact forces and pressures against ISO/TS 15066 limits; test stops and protective functions.
9. **Documentation and training**: compile the risk assessment, validation records, and operator instructions.

**Key Points**

- Incorrect payload data is a common cause of false contact stops or reduced contact-detection accuracy.
- Safety validation is performed on the installed physical system rather than only in simulation.

### Comparison with Other Cobot Platforms

| Attribute | FANUC CRX | ABB GoFa | Universal Robots UR e-Series |
| --- | --- | --- | --- |
| Programming style | Tablet icons, TP, Karel | Wizard, RAPID | PolyScope, URScript |
| Payload range (approx.) | 5 to 30 kg | 5 to 10 kg | 3 to 30 kg |
| Ingress protection | Often IP67 | Typically IP54 | Typically IP54 |
| Ecosystem | FANUC controllers, iRVision, ROBOGUIDE | RobotStudio, OmniCore | URCaps ecosystem |
| Third-party plugins | Limited compared with UR | Moderate | Extensive |

[Unverified] Comparative figures are approximate and change with product revisions. Verify against current manufacturer datasheets.

### Common Pitfalls

- Assuming "collaborative" means "no risk assessment needed".
- Entering default or estimated payload data instead of measured tool mass and center of gravity.
- Overlooking hazardous end-effector geometry, such as sharp gripper fingers, screwdrivers, or workpiece edges.
- Relying on simulated cycle times as guaranteed physical performance.
- Ignoring that contact detection requires a physical impact and that stopping distance, clamping, and secondary hazards (for example, trapping against fixed structures) still need assessment.
- Leaving controller network services enabled with default settings on an open plant network.

### Conclusion

The FANUC CRX series combines force-limited collaborative operation, tablet-based icon programming, and an industrial-grade sealed arm with access to the mature FANUC controller and iRVision ecosystem. It suits users who value ease of deployment and durability while retaining the option to move to conventional TP or Karel programming when applications grow in complexity. As with any cobot, safe deployment depends on a validated, application-specific risk assessment rather than on the robot alone.

**Related Topics**

- ISO 10218-1/-2 and ISO/TS 15066 collaborative operation requirements
- FANUC Dual Check Safety (DCS) configuration
- R-30iB Mini Plus controller architecture and system software options
- ROBOGUIDE simulation and offline programming
- iRVision 2D and 3D calibration and bin-picking workflows
- Karel programming language basics
- FANUC Stream Motion and external control interfaces
- Speed and separation monitoring with safety scanners
- Tablet TP icon-programming skill development
- Comparison with ABB YuMi and GoFa, Universal Robots, and KUKA LBR iiwa platforms