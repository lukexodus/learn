## Techman, Doosan, and Emerging Asian Manufacturers


### Overview

Asian manufacturers form a large and fast-growing segment of the collaborative robot (cobot) market, competing on price, integrated functionality, and regional supply-chain proximity. This reference covers three tiers:

1. **Techman Robot (Taiwan)**: the **TM series**, notable for a **built-in vision system** on the arm's wrist and the **TMflow** flowchart-based programming environment.
2. **Doosan Robotics (South Korea)**: the **M, H, A, and E series**, notable for a broad payload range (up to 25 kg), high joint-torque-sensing coverage, and the **Dart-Suite** software ecosystem.
3. **Other emerging Asian manufacturers**: including **Elite Robots**, **JAKA**, **AUBO**, **Dobot**, **Flexiv**, **Rainbow Robotics**, **Neuromeka**, **Hanwha**, **UFactory**, and **Hyundai Robotics**, spanning China, South Korea, and other regions.

**Key Points**

- This segment differentiates itself through **integrated vision**, **lower price points**, **fast iteration of product lines**, and **local-language support** in Asian markets.
- Product lineups, brand ownership, model names, and regional availability change frequently. [Unverified] Verify current product names, specifications, certifications, and corporate status against manufacturer documentation before making design or purchasing decisions.
- Specifications in this reference are representative orientation values, not authoritative datasheet figures.

### Techman Robot (TM Series)

#### Company and Product Positioning

Techman Robot is a Taiwan-based manufacturer that has positioned its cobots around **embedded machine vision** as a core feature rather than an add-on. The TM series is widely used in electronics, automotive components, and general assembly and inspection.

#### Model Lineup

| Model Class | Approx. Payload | Approx. Reach | Notes |
| --- | --- | --- | --- |
| TM5 (e.g., TM5-700, TM5-900) | 4 to 6 kg | ~700 to 900 mm | Original core line with built-in camera |
| TM7 / TM12 | 7 to 12 kg | ~700 to 1300 mm | Mid payload, larger reach |
| TM14 | 14 kg | ~1100 mm | Higher payload |
| TM16 / TM20 | 16 to 20 kg | ~900 to 1300 mm | Newer higher-payload models [Unverified] |
| TM AI Cobot series | Varies | Varies | Newer generation with AI-oriented features [Unverified] |

[Unverified] Model names, payload ratings, reach figures, and the existence of specific newer models vary by release. Consult the current Techman catalog for authoritative values.

#### Integrated Vision

The defining feature of the TM series is a **camera mounted on the wrist (eye-in-hand)**, connected directly to the controller.

- Built-in vision tasks include **fixed-position and moving-position part finding**, **pattern matching**, **barcode and QR reading**, **color classification**, and **landmark-based positioning**.
- A **calibration landmark (vision base)** provides a coordinate reference so that taught points can be defined relative to a visually detected frame, enabling the robot to adapt to workpiece position changes.
- Vision jobs are configured in the same software environment as motion, reducing the need for external vision integration.

The position correction from vision can be expressed as a transform:

$$T_{base}^{tcp} = T_{base}^{landmark} \cdot T_{landmark}^{tcp}$$

where $T_{base}^{landmark}$ is the landmark pose in the robot base frame (established by vision) and $T_{landmark}^{tcp}$ is the taught tool pose relative to the landmark.

**Key Points**

- Eye-in-hand vision simplifies deployment but is subject to lighting, focus range, and reflective-surface limitations.
- Lighting control and camera calibration remain the dominant factors in vision reliability.

#### TMflow Software

**TMflow** is Techman's programming environment, based on a **flowchart-style graphical interface**.

| Feature | Description |
| --- | --- |
| **Flow editor** | Drag-and-drop nodes for motion, vision, I/O, conditions, loops, and subflows |
| **Vision nodes** | Integrated vision job creation and execution |
| **Hand guiding** | A button on the robot end (the "robot stick") for teaching points |
| **TM Script** | Script-based programming for advanced logic |
| **Variables and expressions** | Program variables and calculations within flow nodes |
| **Network and fieldbus** | Ethernet-based communication, plus Modbus TCP and other protocols depending on configuration |
| **TM Landmark** | Vision-based frame definition |
| **TMvision** and **TM AOI** | Vision inspection functions [Unverified] verify naming per version |

**Example: Conceptual TMflow sequence for vision-guided pick and place**

1. Start node.
2. Move to the vision-capture pose above the workpiece area.
3. Vision node: locate workpiece and set the resulting frame as a base.
4. Move to the approach point relative to the vision base.
5. Move to the pick point (reduced speed).
6. Gripper close (digital output).
7. Retreat to the approach point.
8. Move to the place location.
9. Gripper open.
10. Loop back or stop on the condition.

#### External Control and Integration

- **Listen Node / Socket communication**: the controller can listen on a TCP socket for external commands and scripts. [Unverified] Verify the current protocol format and feature names for the software version in use.
- **Modbus TCP** server and client capabilities for PLC integration.
- **Ethernet/IP and PROFINET** options depending on configuration. [Unverified]
- **ROS and ROS 2 drivers**: community and manufacturer-supported drivers (for example `tmr_ros2`) enable ROS integration. [Unverified] Verify supported ROS distributions and maintenance status.

**Example: Sending a script command over a socket (conceptual Python)**

```python
import socket

HOST = "192.168.10.2"   # controller IP (illustrative)
PORT = 5890             # listen-node port (illustrative)

def send_command(cmd: str) -> str:
    with socket.create_connection((HOST, PORT), timeout=5) as s:
        s.sendall(cmd.encode("ascii"))
        return s.recv(4096).decode("ascii", errors="replace")

# Message format, checksum, and command names must follow the manufacturer's
# protocol document for the installed software version.
print(send_command("$TMSCT,...*XX\r\n"))
```

[Unverified] The port, message framing, header (`$TMSCT`), and checksum behavior are conceptual. Use the manufacturer's protocol specification for the installed TMflow version.

### Doosan Robotics

#### Company and Product Positioning

Doosan Robotics is a South Korean manufacturer that entered the cobot market with a broad lineup and an emphasis on **high payload and reach coverage**, **torque sensors in each joint**, and **a rich software suite**. It is used in machine tending, welding, palletizing, and general manufacturing, and it has a notable presence in food and beverage and semiconductor-adjacent applications.

#### Model Lineup

| Series | Approx. Payload | Approx. Reach | Typical Focus |
| --- | --- | --- | --- |
| **A series** (e.g., A0509, A0912) | 5 to 9 kg | ~900 to 1200 mm | Fast, high-accuracy, lightweight |
| **M series** (e.g., M0609, M1013, M1509) | 6 to 15 kg | ~900 to 1700 mm | General purpose, wide range |
| **H series** (e.g., H2017, H2515, H3020) | 15 to 30 kg | ~1500 to 2000 mm | Heavy payload, palletizing, tending |
| **E series** (e.g., E0509) | ~5 kg | ~900 mm | Cost-optimized entry-level [Unverified] |

[Unverified] Model designations, payload figures, and the positioning of each series change with product revisions. Verify with the current Doosan catalog.

#### Hardware Characteristics

- **Six-axis articulated arm** with **torque sensors in every joint** on many models, supporting collision detection and force control.
- **Modular design** with a controller (CS-series control box) and a teach pendant.
- **Multiple mounting orientations** with model-specific constraints.
- **Ingress protection** ratings vary by model (commonly IP54, with higher options on certain series). [Unverified]

#### Software Ecosystem

| Component | Description |
| --- | --- |
| **Teach pendant (Task Builder)** | Block/workflow-based graphical programming on the pendant |
| **DRL (Doosan Robot Language)** | Python-based scripting language for programming robot behavior |
| **Dart-Suite** | Software suite including **Dart-Platform** (development and monitoring), **Dart-Studio** (offline programming), and **Dart-Vision** or related tools [Unverified] verify component names |
| **Workcell Manager / Job Manager** | Tools for managing programs and workcell configuration [Unverified] |
| **ROS and ROS 2 packages** | `doosan-robot` and `doosan-robot2` repositories for ROS integration |
| **Fieldbus** | Modbus, EtherNet/IP, and PROFINET depending on configuration and option |

**DRL** is a Python-like language, which lowers the barrier for developers already familiar with Python.

**Example: Illustrative DRL program**

```python
# Illustrative DRL-style program (syntax must be verified for the installed version)
set_velx(250, 80)       # linear velocity (mm/s) and angular velocity (deg/s)
set_accx(1000, 200)     # linear acceleration and angular acceleration

home = posj(0, 0, 90, 0, 90, 0)
pick_approach = posx(400, 0, 300, 0, 180, 0)
pick = posx(400, 0, 200, 0, 180, 0)
place = posx(300, 300, 200, 0, 180, 0)

movej(home, vel=60, acc=60)

while True:
    wait_digital_input(1, ON)      # wait for part-present signal
    movel(pick_approach, vel=250, acc=1000)
    movel(pick, vel=100, acc=500)
    set_digital_output(1, ON)      # close gripper
    wait(0.3)
    movel(pick_approach, vel=250, acc=1000)
    movel(place, vel=250, acc=1000)
    set_digital_output(1, OFF)     # open gripper
    wait(0.3)
```

[Unverified] Function names, argument names, units, and data types are illustrative. Verify against the DRL reference manual for the controller software version in use.

#### Force and Compliance Control

Doosan controllers offer **compliance control** and **force control** functions that use joint torque sensing to implement behaviors such as:

- **Compliance mode** (the arm behaves like a virtual spring in selected Cartesian directions).
- **Force control** (regulating contact force along a specified axis).
- **Collision sensitivity settings** configurable at the pendant.

A simplified Cartesian compliance relationship is:

$$F = K (x_d - x) + D (\dot{x}_d - \dot{x})$$

where $F$ is the commanded contact force, $K$ and $D$ are stiffness and damping, and $x_d$ and $x$ are desired and actual positions.

### Emerging Asian Manufacturers

#### Overview Table

| Manufacturer | Region | Notable Characteristics |
| --- | --- | --- |
| **Elite Robots** | China | Broad cobot lineup with a UR-style software experience [Unverified] |
| **JAKA Robotics** | China | Compact cobots, notable for a wide model range and integrated features |
| **AUBO Robotics** | China | Cobot lines with open interfaces and ROS support |
| **Dobot** | China | Educational and industrial cobots, strong in desktop and low-cost segments |
| **Rokae** | China | Cobots and collaborative arms with a cost-focused profile [Unverified] |
| **Flexiv** | China and US | 7-DoF force-controlled arm (Rizon), adaptive and force-control emphasis |
| **Rainbow Robotics** | South Korea | Cobots (RB series) and humanoid research platforms; associated with Samsung [Unverified] |
| **Neuromeka** | South Korea | Cobot lines (Indy series) with integrated tooling [Unverified] |
| **Hanwha Robotics** | South Korea | HCR series cobots |
| **Hyundai Robotics** | South Korea | Industrial and collaborative robots [Unverified] |
| **UFactory** | China | xArm and Lite series, widely used in education and prototyping |

[Unverified] Company structures, ownership, product names, and market positions in this fast-moving segment change frequently. Treat this table as a starting map for further research, not as a current market survey.

#### Common Traits of This Segment

- **Price competitiveness**, with entry-level arms often priced substantially below established Western and Japanese cobots. [Unverified] Pricing varies by region, configuration, and channel.
- **UR-style interaction paradigms** (pendant-based, hand-guiding, block programming) reducing training friction.
- **ROS and ROS 2 support** through community or manufacturer packages.
- **Rapid product iteration** with frequent new payload and reach variants.
- **Varying certification coverage**: CE marking, ISO 10218, and ISO/TS 15066 conformity claims differ by product and version and should be verified rather than assumed.

**Key Points**

- Total cost of ownership depends on integration effort, support quality, spare-parts availability, and software maturity, not only on arm price.
- Documentation depth, English-language support, and local service networks can differ significantly between manufacturers and regions.

### Comparative Analysis

| Attribute | Techman TM | Doosan | Typical Emerging Asian Cobot |
| --- | --- | --- | --- |
| Distinctive feature | Built-in wrist vision | Wide payload range, joint torque sensors | Low price, UR-style usability |
| Programming | TMflow flowchart, TM Script | Pendant workflows, DRL (Python-based) | Pendant blocks, Python/URScript-like scripting |
| Vision | Native integrated | External or Dart-Vision options [Unverified] | Usually external or optional module |
| Payload span (approx.) | 4 to 20 kg | 5 to 30 kg | 3 to 20 kg, varies |
| ROS support | Yes, driver-based | Yes, driver-based | Common, varies in quality |
| Best fit | Vision-centric assembly and inspection | Heavy-payload tending, palletizing, general use | Cost-sensitive deployments, education, prototyping |

[Unverified] The comparisons are qualitative generalizations and change with product revisions.

### Architecture Diagrams

#### Generic Cobot System Architecture

```mermaid
flowchart TD
    subgraph Dev[Programming Tools]
        PEND[Teach Pendant or Tablet]
        OFFL[Offline Programming Tool]
        SCR[Script Editor - TM Script / DRL / Python]
    end

    subgraph Cell[Workcell]
        CTRL[Controller]
        ARM[Cobot Arm]
        EOAT[Gripper / Tool]
        CAM[Vision - Built-in or External]
        SAFE[Safety I/O and Scanners]
        CTRL --> ARM
        ARM --> EOAT
        CAM --> CTRL
        SAFE --> CTRL
    end

    subgraph Ext[External Systems]
        PLC[PLC via Modbus TCP / EtherNet/IP / PROFINET]
        ROSN[ROS 2 Driver]
        HOST[Host PC via Socket API]
    end

    PEND --> CTRL
    OFFL --> CTRL
    SCR --> CTRL
    CTRL <--> PLC
    CTRL <--> ROSN
    CTRL <--> HOST
```

#### Manufacturer Selection Logic

```mermaid
flowchart TD
    A[New Cobot Application] --> B{Vision-centric task with variable part position?}
    B -- Yes --> C{Prefer integrated vision on the arm?}
    C -- Yes --> D[Consider Techman TM]
    C -- No --> E[Any cobot plus external vision]
    B -- No --> F{Payload above 15 kg or long reach needed?}
    F -- Yes --> G[Consider Doosan H series or similar high-payload cobots]
    F -- No --> H{Budget or education focus?}
    H -- Yes --> I[Evaluate emerging Asian manufacturers]
    H -- No --> J[Compare full ecosystem, support, and certification]
    D --> K[Verify safety certification and support]
    E --> K
    G --> K
    I --> K
    J --> K
```

### Safety and Certification Considerations

Collaborative operation across all manufacturers follows the same standards framework:

| Standard | Relevance |
| --- | --- |
| **ISO 10218-1 / -2** | Robot and robot-system safety requirements |
| **ISO/TS 15066** | Collaborative operation: contact-force and pressure limits per body region |
| **ISO 13849-1** | Safety-related control system performance level |
| **ISO 12100** | Risk assessment and risk reduction methodology |
| **IEC 61508 / IEC 62061** | Functional safety |

The four collaborative modes are: safety-rated monitored stop, hand guiding, speed and separation monitoring, and power and force limiting.

The kinetic energy relationship that underlies power and force limiting is:

$$E_k = \frac{1}{2} m_{eff} v^2$$

where $m_{eff}$ is the effective mass at the contact point and $v$ is the relative speed.

**Key Points**

- A manufacturer's claim that a robot is "collaborative" or "ISO/TS 15066 compliant" applies to the robot under stated conditions and does **not** replace an application-level risk assessment covering tool geometry, payload, workpiece, and speeds.
- Certification status, notified-body test reports, and safety-function performance levels should be requested in writing and verified for the specific model and software version.
- Integrated safety functions (safety-rated speed limits, zones, and safe stops) vary between manufacturers and may require optional licenses or hardware.

### Selection and Evaluation Checklist

**Example: Evaluation criteria for cobot procurement**

1. **Payload and reach** with margin for the tool and workpiece mass.
2. **Repeatability and accuracy** under actual load and speed. Note that repeatability and absolute accuracy are different properties.
3. **Safety features and certifications**, including the safety-rated functions actually available.
4. **Programming environment fit** for the intended operators.
5. **Vision needs** and whether integrated or external vision is more suitable.
6. **Communication interfaces** required by the existing PLC or MES.
7. **ROS or SDK support** for the software team's needs.
8. **Ecosystem**: available grippers, force sensors, and third-party accessories.
9. **Support and service**: local presence, response time, spare parts, and training.
10. **Software update policy** and long-term availability of the product line.
11. **Total cost of ownership** including integration, tooling, and maintenance.

### Common Pitfalls

- Selecting a cobot on arm price alone and underestimating integration and support costs.
- Assuming integrated vision eliminates the need for lighting design and calibration.
- Assuming that a "collaborative" label removes the need for a risk assessment.
- Overlooking software and API differences when migrating between manufacturers, since scripting languages and protocols are not standardized.
- Using outdated protocol documentation with a newer software version, resulting in silent command failures.
- Assuming feature parity across model generations within the same manufacturer.
- Neglecting to verify export, certification, and regulatory requirements for the deployment region.

### Conclusion

Techman, Doosan, and the wider group of emerging Asian manufacturers broaden the cobot landscape with differentiated strengths: integrated wrist vision and flowchart programming in Techman, wide payload coverage and Python-based DRL scripting in Doosan, and aggressive pricing and rapid iteration across the emerging tier. Effective selection depends on matching platform strengths to the application, verifying certification and support in writing, and validating the full application through a risk assessment, since manufacturer specifications and product lineups in this segment change quickly.

**Related Topics**

- TMflow programming and Techman vision calibration
- TM Script and socket-based external control
- Doosan DRL programming and Dart-Suite tools
- Doosan force and compliance control functions
- ROS 2 drivers for Techman and Doosan robots
- JAKA, AUBO, Elite Robots, and Dobot platform comparison
- Rainbow Robotics, Neuromeka, and Hanwha Korean cobot ecosystems
- Flexiv Rizon and adaptive force-control robotics
- ISO 10218 and ISO/TS 15066 compliance verification
- Eye-in-hand vs. eye-to-hand vision configurations
- Modbus TCP, EtherNet/IP, and PROFINET integration with cobots
- Total cost of ownership analysis for cobot deployment