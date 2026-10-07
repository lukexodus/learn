## Universal Robots and the URCap Ecosystem


Universal Robots (UR) is a Danish collaborative-robot manufacturer based in Odense. It was founded in 2005 and acquired by Teradyne in 2015. Its software model is unusually open: the vendor publishes scripting, data-exchange, and plug-in interfaces alongside its robots. The central extension mechanism is the **URCap** (Universal Robots Capability), a software bundle that extends the robot by wrapping the scripting language in user-friendly programming screens, and that operates as a child process of the PolyScope programming environment. Around it sits **UR+**, a partner certification program for grippers, sensors, vision systems, software, and application kits. [github](https://github.com/api-evangelist/universal-robots)[universal-robots](https://www.universal-robots.com/developer/ur-cap/polyscope-x-urcap)

In Human-Robot Collaboration (HRC), UR arms are among the most common robotic platforms, and the URCap layer is where tools, sensors, and application logic become operator-friendly program nodes. This reference covers the hardware and software platform generations, the safety boundary between URCaps and the robot's safety system, the two URCap architectures (PolyScope 5 Java/OSGi and PolyScope X containers/web), the open data interfaces, the UR+ program, design patterns for HRC, deployment, testing, cybersecurity, and lifecycle management.

### Platform Landscape

#### Product Families and Naming

| Family | Examples | Control Box / Software | Notes |
| --- | --- | --- | --- |
| **CB3 (legacy)** | UR3, UR5, UR10 | CB3, PolyScope 3.x | Older URCap SDK versions apply |
| **e-Series** | UR3e, UR7e (formerly UR5e), UR12e (formerly UR10e), UR16e | CB5.x, PolyScope 5.x; PolyScope X on CB5.6 | Established collaborative range |
| **UR Series** | UR8 Long, UR15, UR18, UR20, UR30 | CB5.x, PolyScope 5.x; PolyScope X on CB5.6 | Higher payload and reach |
| **Gen 7 (2026)** | g-Series (UR10g-1750, UR17g-1300, UR18g-950), UR20-1750, UR30-1300 | CB7 with TP7 Core pendant, PolyScope X | New naming: payload (kg) and reach (mm) |

With the 2026 Generation 7 platform, UR changed its naming to include payload in kilograms and reach in millimeters, renaming UR20 and UR30 to UR20-1750 and UR30-1300, while the UR8 Long, UR15, and UR18 were succeeded by g-Series models but remain supported. It recommends the TP7 Core pendant with the CB7 controller and PolyScope X for the renamed UR20 and UR30. The e-Series names UR7e and UR12e replaced UR5e and UR10e after payload upgrades. Exact designations and specifications should be confirmed against UR's current catalog and datasheets. [Universal Robots](https://www.universal-robots.com/insights/faq/)[Universal Robots](https://www.universal-robots.com/2025/productlaunch/)

```mermaid
flowchart LR
    CB3["CB3 with PolyScope 3.x (legacy)"] --> ES["e-Series with PolyScope 5.x"]
    ES --> US["UR Series with PolyScope 5.x"]
    US --> G7["Gen 7 platform (2026): g-Series, CB7, TP7 Core"]
    ES --> PSX["PolyScope X on CB5.6 (upgrade path)"]
    US --> PSX
    G7 --> PSX
```

#### Software Platforms

- **PolyScope 3.x** runs on CB3 robots.
- **PolyScope 5.x** is the mainstream environment for e-Series and UR Series. The January 2026 PolyScope 5 release was designated 5.26 LTS (Long Term Support); it covers the full current portfolio and control boxes CB5.0 through CB5.6, and adds support for CB5.6, the hardware platform for PolyScope X. Support for 5.26 is planned through the end of 2027. [Universal Robots](https://www.universal-robots.com/articles/ur/documentation/product-notice-introduction-of-polyscope-526-long-term-support-lts/)[Universal Robots](https://www.universal-robots.com/articles/ur/release-notes/release-note-software-version-526x/)
- **PolyScope X** (10.x releases) is the next-generation, web-technology environment. It is supported only on control box version CB5.6, and existing e-Series and UR Series robots can be upgraded by replacing the control box. [Universal Robots](https://www.universal-robots.com/articles/ur/release-notes/release-note-software-version-1013x/)

**Key Points**

- URCap compatibility depends on the whole tuple: arm model, control box, pendant, PolyScope release, and URCap package version. Purchase and migration documents should state all five instead of writing "PolyScope X compatible".
- PolyScope 5 URCaps (`.urcap`) and PolyScope X URCaps (`.urcapx`) are different packages built on different technologies. PolyScope X URCaps are containerized and replace the legacy Java URCap model, so a PolyScope 5 URCap should be treated as needing re-implementation for PolyScope X. Confirm with UR's migration guidance for each product. [github](https://github.com/api-evangelist/universal-robots)

### Safety Boundary for Software Extensions

**Refresher.** UR robots contain a **safety system** that is separate from the general robot program software. It enforces configurable limits (joint limits, safety planes, tool speed and force limits, stop inputs). UR documents its safety system as certified to Performance Level d, Category 3 (ISO 13849-1); verify this against the datasheet of the specific model. **Power and Force Limiting (PFL)** is a collaborative mode in which the robot restricts contact forces and pressures to biomechanical thresholds.

URCaps and their backend services are general-purpose software. They are not part of the safety-rated chain.

**Key Points**

- A URCap can command motion and read status, but it should never be the mechanism that keeps a person safe. Stop-on-intrusion, safe speed, and safe zones belong in the safety configuration and certified safety devices.
- The public URCap interfaces are generally not intended to weaken or rewrite the safety configuration. Verify this for the specific release, and never design a URCap that depends on bypassing a safety limit.
- Safety-relevant robot settings can change between releases. For example, PolyScope 5.25 added a Force Limit option controlling wrist clamping torque, enabled by default, which is not safety rated; when it is disabled the robot can push harder with its wrist joints, and clamping risks between the wrist, payload, and lower arm must be mitigated by other means. [Universal Robots](https://www.universal-robots.com/articles/ur/release-notes/release-note-software-version-525x/)
- Tool and payload data affect the accuracy of collision detection and force limiting. Since URCap API 1.5.0, URCaps can contribute their own TCPs (tool center points) to the installation. A URCap that installs wrong tool data degrades protective behavior. [universal-robots](https://forum.universal-robots.com/t/release-of-urcap-sdk-1-5-0-polyscope-5-2-and-3-8/3247)

**Example: Effect of a Payload Error**

A gripper URCap installs a payload mass that is $\Delta m = 0.5$ kg too low, with the payload's center of gravity $r = 0.15$ m from a wrist joint axis. The worst-case (horizontal lever arm) gravity torque error is:

$$\Delta\tau = \Delta m \cdot g \cdot r = 0.5 \times 9.81 \times 0.15 \approx 0.74\ \text{N·m}$$

**Output**

About 0.74 N·m of unmodeled torque appears at that joint. Because collision detection and force limiting compare measured and expected torque, this bias consumes part of the margin. It can cause nuisance stops or reduce how accurately contact forces are limited. The numbers are illustrative; how much margin is lost depends on the model and configuration.

### URCap Fundamentals

URCaps can add program nodes, installation screens, daemons, and driver contributions for tools such as grippers, screwdrivers, and vision systems. [github](https://github.com/api-evangelist/universal-robots)

| Extension Point | Purpose | Typical Example |
| --- | --- | --- |
| **Installation node / screen** | Persistent configuration of a device | IP address, tool baud rate, calibration data |
| **Program node** | A step in the robot program tree that emits robot script | "Grip", "Scan", "Dispense" |
| **Daemon or backend service** | Background process or container that talks to hardware or software | Camera driver, protocol bridge |
| **TCP and feature contributions** | Add tool definitions or reference frames | Gripper TCP, camera frame |
| **Operator-facing screens** | Simplified runtime interface | Production screen for operators (PolyScope X) |

**Core concept: URScript generation.** The robot executes **URScript**, UR's scripting language. A program node does not usually run its logic itself; it writes URScript statements into the program that the robot controller runs. A URCap therefore has two runtime domains: the UI and configuration side, and the controller side where URScript executes in real time.

**Key Points**

- Program state is saved in the URCap's data model with the robot program and restored on load.
- A node must report whether it is fully configured, so an incomplete node can flag the program as undefined instead of running with missing data.
- Generated script should be deterministic and handle error cases explicitly, because it executes on a robot beside people.

### PolyScope 5 URCap Development (Java/OSGi)

#### Toolchain

The PolyScope 5 SDK is Maven-based. A new project is generated with the SDK's `newURCap.sh` script, the URCap is built and deployed to the URSim simulator with `mvn install -P ursim`, and the resulting `.urcap` file is placed in the project's `target` folder. The Swing tutorial (SDK version 1.13.0) targets PolyScope 5.11.0 on e-Series; CB3 robots on PolyScope 3.3.x to 3.15.x require SDK 1.12.0 or older. API levels grow with each release; API 1.5.0, released with PolyScope 5.2 and 3.8, added TCP contributions and an "auto move" request that lets a URCap ask the user to move the arm. [universal robots sdk +2](https://github.com/pheobeyeung/universal_robots_sdk)

#### Skeleton of a Program Node

The following Java sketch shows the contribution pattern. Interface names and signatures vary by SDK version, so consult the matching API reference.

```java
public class SetWidthNodeContribution implements ProgramNodeContribution {
    private static final String WIDTH_KEY = "width_mm";
    private final DataModel model;

    public SetWidthNodeContribution(DataModel model) { this.model = model; }

    public void setWidth(int mm) { model.set(WIDTH_KEY, mm); }
    public int getWidth() { return model.get(WIDTH_KEY, 50); }

    @Override public void openView() { /* refresh Swing UI from the model */ }
    @Override public void closeView() { }
    @Override public String getTitle() { return "Set Gripper Width: " + getWidth() + " mm"; }

    @Override public boolean isDefined() {
        return getWidth() >= 0 && getWidth() <= 110;   // reject invalid configuration
    }

    @Override
    public void generateScript(ScriptWriter writer) {
        writer.appendLine("gripper_set_width(" + getWidth() + ")");
    }
}
```

#### Daemon and XML-RPC Pattern

A common PolyScope 5 pattern is an external daemon (an OS process started by PolyScope) that owns the hardware, while URScript calls it through XML-RPC.



```
# Emitted by the installation node's generateScript()
global gripper_rpc = rpc_factory("xmlrpc", "http://127.0.0.1:40405/RPC2")

def gripper_set_width(width_mm):
    ok = gripper_rpc.set_width(width_mm)
    if not ok:
        popup("Gripper command failed", "Gripper", error=True, blocking=True)
    end
end
```

**Key Points**

- The XML-RPC call blocks the program thread, so daemons need bounded response times and timeouts. A hung daemon can stall the robot program.
- Keep hardware-specific logic in the daemon or backend and keep the emitted URScript short and readable, so integrators can diagnose it.
- Test the URCap in URSim and on real hardware, because tool communication, timing, and power behavior do not exist in simulation.

### PolyScope X and URCapX

#### Architecture

PolyScope X moves URCaps to web and container technology. The SDK lets developers contribute customized program nodes, application nodes, and Docker container contributions, packaged as a single `.urcapx` file that can run on a real robot or in the PolyScope X simulator. [universal-robots](https://docs.universal-robots.com/PolyScopeX_SDK_Documentation/build/SDK-v0.13/UserGuide.html)

| Contribution | Technology | Purpose |
| --- | --- | --- |
| **Program node** | Web archive (HTML5, TypeScript) | Adds a step to the program tree |
| **Application node** | Web archive | Adds an application or configuration screen |
| **Backend container** | Docker/Linux container | Drivers, vision, protocol bridges, ROS 2 nodes |
| **Operator screen** | Web archive | A simplified screen an operator can select from the Application menu, demonstrated by the SDK's `simple-operator-screen` sample |

Program and application nodes are of type web-archive, and each identifies itself in a `contribution.json` file placed in the `src` folder; a ROS 2 contribution must live in a container. The node descriptor for an application node has this shape: [universal-robots](https://docs.universal-robots.com/PolyScopeX_SDK_Documentation/build/SDK-v0.14/HowToGuides/install.html)

```json
{
  "applicationNodes": [
    {
      "translationPath": "assets/i18n/",
      "behaviorURI": "my-gripper-application.worker.js",
      "presenterURI": "main.js",
      "componentTagName": "acme-my-gripper-application"
    }
  ]
}
```

The separation of `behaviorURI` (a worker script) and `presenterURI` (the UI bundle) reflects a design that separates node logic from its presentation. Program nodes use analogous keys plus toolbox options; verify exact keys against the SDK version in use.

#### Backend Containers and Connectivity

Backend contributions run in Linux containers and, although isolated, can reach peripherals such as USB devices and the robot tool connector as well as external networks; peripherals are configured through the URCap's `Manifest.yaml` descriptor. A port-exposure fragment from the connectivity guide looks like this: [universal-robots](https://docs.universal-robots.com/PolyScopeX_SDK_Documentation/build/SDK-v0.15/BackendContributionConnectivity.html)

```yaml
- id: websocket-api
  containerPort: 8888
  protocol: websocket
  proxyUrl: /
```

Frontend-to-backend communication options are illustrated by SDK samples:

- `simple-websocket` and `simple-rest` demonstrate WebSocket and REST links between the Docker backend and the web frontend, `simple-ros2-node` shows a ROS 2 node in a container talking to the controller, `rtde-sample` shows RTDE access from a container, and `simple-gripper` builds a full gripper contribution on ROS 2 and the tool serial interface. [universal-robots](https://docs.universal-robots.com/PolyScopeX_SDK_Documentation/build/SDK-v0.15/UserGuide.html)
- PolyScope X has extensive ROS 2 support; a frontend can use the `ROS2Client` API to talk to a backend ROS 2 node or to the built-in robot ROS 2 interface, which broadly assembles the RTDE data. [universal-robots](https://docs.universal-robots.com/PolyScopeX_SDK_Documentation/build/SDK-v0.15/BackendContributionConnectivity.html)

**Refresher.** **RTDE** (Real-Time Data Exchange) is UR's binary interface for synchronized, high-rate exchange of robot state and inputs with external software. It is covered in the open-interfaces section below.

```mermaid
flowchart TB
    subgraph PS5["PolyScope 5 URCap (.urcap)"]
        A1["Java OSGi bundle in the PolyScope process"]
        A2["Swing installation and program nodes"]
        A3["generateScript emits URScript"]
        A4["Optional daemon process via XML-RPC"]
        A1 --> A2
        A2 --> A3
        A3 --> A4
    end
    subgraph PSX["PolyScope X URCapX (.urcapx)"]
        B1["Frontend web-archive: program and application nodes"]
        B2["Backend Docker container"]
        B3["WebSocket, REST, or ROS 2 link"]
        B1 --> B3
        B3 --> B2
    end
    PS5 --> RT["URControl: URScript execution, I/O, motion"]
    PSX --> RT
    SAFE["Safety system: separate and safety-rated"] -.->|"status only"| RT
```

#### Build and Install Workflow

A generated or sample URCap includes tooling: `npm install` fetches dependencies, `npm run build` produces the `.urcapx` in the `target` folder, and `npm run install-urcap` installs it into a running simulator. On ARM64 development machines, a container image produced by the build is an AMD64 image, so container compatibility needs attention. UR also provides a GitHub Codespaces repository with the SDK and simulator artefacts, and a URCap can be installed from local storage through the system manager in the simulator. [PolyScope X SDK user guide +2](https://docs.universal-robots.com/PolyScopeX_SDK_Documentation/build/SDK-v0.19/UserGuide.html)

```bash
npm install
npm run build
npm run install-urcap
```

**Key Points**

- The PolyScope X SDK is still pre-1.0 and changes between releases. SDK 0.18, compatible with PolyScope X 10.8, added simulator support for UR7e, UR12e, and UR15 and made a breaking Angular upgrade from version 17 to 19. [Inference] Expect further API changes, and pin SDK, framework, and PolyScope X versions in every project. [Universal-robots](https://docs.universal-robots.com/PolyScopeX_SDK_Documentation/build/SDK-v0.18/Changelog.html)
- Containerization sandboxes backends from each other and from the robot software, but it does not make a backend safety-rated.

#### PolyScope 5 versus PolyScope X

| Aspect | PolyScope 5 URCap | PolyScope X URCapX |
| --- | --- | --- |
| Package | `.urcap` | `.urcapx` |
| Implementation | Java (OSGi), Swing UI | TypeScript/HTML5 frontend, Docker backend |
| Backend model | Daemon executable, XML-RPC | Container with WebSocket, REST, or ROS 2 |
| Isolation | Runs inside or beside the PolyScope process | Containerized backend, web frontend |
| Simulator | URSim | PolyScope X simulator |
| Hardware | CB3, CB5.x | CB5.6, CB7 (Gen 7) |
| Maturity | Mature, LTS through 2027 | Evolving, SDK versions below 1.0 |

### Open Interfaces Beyond URCaps

Many HRC cells use UR robots through open interfaces instead of, or alongside, URCaps. UR publishes client libraries for C++, Python, and ROS/ROS 2 covering RTDE, the Dashboard Server, the Primary/Secondary interfaces, and motion streaming. [github](https://github.com/api-evangelist/universal-robots)

| Interface | Port | Typical Use |
| --- | --- | --- |
| **Dashboard Server** | 29999 | Text commands: load and play programs, power on, brake release, status queries |
| **Primary/Secondary client** | 30001 / 30002 | Stream robot state, send URScript |
| **Real-time client** | 30003 | Legacy real-time state stream |
| **RTDE** | 30004 | Synchronized binary data exchange, up to about 500 Hz on e-Series and UR Series (125 Hz on CB3) |
| **Interpreter mode** | 30020 | Send URScript statements incrementally |
| **Modbus TCP server** | 502 | Registers and I/O for PLCs and SCADA |
| **XML-RPC** | User-defined | Robot program calling an external server |

Ports and rates are as documented by UR and should be verified for the software version. Some interfaces must be enabled, and state-changing Dashboard commands on e-Series generally require the robot to be in Remote Control mode.

#### RTDE Data Rate

For a recipe of fields with sizes $s_i$ bytes, sampled at frequency $f$, the approximate payload bandwidth is:

$$B \approx f \cdot \sum_i s_i$$

**Example**

A recipe with `actual_TCP_pose` (6 doubles, 48 bytes), `speed_scaling` (8 bytes), and `safety_mode` (4 bytes) totals 60 bytes. At $f = 500$ Hz the sample period is $T = 1/f = 2$ ms and:

$$B \approx 500 \times 60 = 30{,}000\ \text{B/s} \approx 0.24\ \text{Mbit/s}$$

**Output**

The payload load is under 0.25 Mbit/s, negligible on Ethernet. Packet headers add a small overhead not counted here. The practical limits are client scheduling jitter and processing time, not bandwidth.

#### RTDE Safety-Status Monitoring (Python)

The RTDE recipe file selects the fields:

```xml
<rtde_config>
  <recipe key="state">
    <field name="actual_TCP_pose" type="VECTOR6D"/>
    <field name="speed_scaling" type="DOUBLE"/>
    <field name="safety_mode" type="INT32"/>
  </recipe>
</rtde_config>
```

The client, using UR's official Python RTDE client library (API details vary by library version):

```python
import rtde.rtde as rtde
import rtde.rtde_config as rtde_config

HOST, PORT, FREQ = "192.168.0.10", 30004, 125
SAFETY_MODES = {1: "NORMAL", 2: "REDUCED", 3: "PROTECTIVE_STOP",
                4: "RECOVERY", 5: "SAFEGUARD_STOP", 6: "SYSTEM_EMERGENCY_STOP",
                7: "ROBOT_EMERGENCY_STOP", 8: "VIOLATION", 9: "FAULT"}

conf = rtde_config.ConfigFile("monitor.xml")
names, types = conf.get_recipe("state")

con = rtde.RTDE(HOST, PORT)
con.connect()
con.get_controller_version()
if not con.send_output_setup(names, types, frequency=FREQ):
    raise RuntimeError("RTDE output setup failed")
if not con.send_start():
    raise RuntimeError("RTDE start failed")

try:
    for _ in range(4):
        state = con.receive()
        if state is None:
            break
        mode = SAFETY_MODES.get(state.safety_mode, "OTHER")
        tcp = [round(x, 3) for x in state.actual_TCP_pose]
        print(f"safety_mode={mode} speed_scaling={state.speed_scaling:.2f} tcp={tcp}")
finally:
    con.send_pause()
    con.disconnect()
```

**Output**



```
safety_mode=NORMAL speed_scaling=1.00 tcp=[0.412, -0.13, 0.305, 0.0, 3.141, 0.0]
safety_mode=NORMAL speed_scaling=1.00 tcp=[0.414, -0.129, 0.303, 0.0, 3.141, 0.0]
safety_mode=REDUCED speed_scaling=0.35 tcp=[0.417, -0.127, 0.301, 0.0, 3.141, 0.0]
safety_mode=REDUCED speed_scaling=0.35 tcp=[0.419, -0.126, 0.300, 0.0, 3.141, 0.0]
```

The output is illustrative. Safety mode enumerations may include values beyond those listed, so verify them against the RTDE documentation for the installed release. This data is for monitoring, logging, and operator indication; it is not a safety-rated signal.

#### Dashboard Server Query (Python)

```python
import socket

def dashboard(cmd, host="192.168.0.10", port=29999, timeout=2.0):
    with socket.create_connection((host, port), timeout=timeout) as s:
        s.recv(1024)                          # greeting line
        s.sendall((cmd + "\n").encode())
        return s.recv(1024).decode().strip()

for c in ("robotmode", "safetystatus", "programState"):
    print(dashboard(c))
```

**Output**



```
Robotmode: RUNNING
Safetystatus: NORMAL
STOPPED unnamed
```

#### ROS 2 and the External Control URCap

The External Control URCap is the user interface for UR's ROS, ROS 2, and Isaac SDK drivers and the underlying client library; it supports CB3 and e-Series robots, uses Swing, and therefore needs URCap library 1.3.0 or newer (PolyScope 3.7 or 5.1 minimum). A typical driver launch, with `ur_type` set to the model supported by the installed driver release: [github](https://github.com/UniversalRobots/Universal_Robots_ExternalControl_URCap)

```bash
ros2 launch ur_robot_driver ur_control.launch.py ur_type:=ur5e robot_ip:=192.168.0.10 launch_rviz:=false
```

The operator then loads a robot program containing the External Control node and presses play, and the ROS 2 side takes control of motion through the driver.

**Key Points**

- External control paths add latency and a second point of failure. Define what the robot does if the external connection drops, and test it.
- The Dashboard and the primary/secondary ports have no per-user authentication by default, so network placement and firewalling are the main protections.

### UR+ Ecosystem

**UR+** is a certification and marketplace program. It is a collaboration between UR and makers of end-of-arm tooling, sensors, software, vision systems, application kits, and accessories, and its marketplace lists over 500 certified products. The program dates from 2016 and involves more than 300 partners; UR states that its products are tested for compatibility and reliability and that predictable behavior simplifies risk assessment. In 2020, UR added application kits, bundles of hardware and software for common tasks such as finishing, inspection, assembly, machine tending, and dispensing. [The UR + Program +2](https://www.universal-robots.com/ur-plus/)

#### Product Criteria and Certification Path

A UR+ product should use at least one of the robot's electrical, mechanical, or software interfaces, and any configuration or operation should happen in PolyScope through a URCap. Setup should be plug and play, so an inexperienced user can work with it without compromising robust operation. The path runs from first contact and go-to-market planning through development, scheduled testing with a product submission form, review of the test report with a lifecycle plan, and publication in the UR+ showroom. UR describes five stage gates and notes that prior Java experience helps, and it can introduce partners to third-party consultancies that write URCaps. [Certify products +2](https://www.universal-robots.com/plus/partner/certify-product/)

```mermaid
flowchart LR
    S1["1. Contact UR+ team"] --> S2["2. Define go-to-market"]
    S2 --> S3["3. Develop product and URCap to UR+ requirements"]
    S3 --> S4["4. Schedule testing and submit product form"]
    S4 --> S5["5. Review test report and lifecycle plan"]
    S5 --> S6["6. Publish showroom page and launch"]
    S4 -->|"issues found"| S3
```

**Key Points**

- For integrators, a UR+ product reduces custom driver and wiring work and gives a known interface behavior.
- [Inference] UR+ certification addresses compatibility, usability, and quality of the product with the robot. It does not replace the integrator's risk assessment of the complete application, including the tool's hazards, the workpiece, and the collaborative mode.
- Claims such as "plug and play" are vendor statements. Verify them during commissioning against the actual cell.

### Design Patterns for HRC URCaps

#### 1. Gripper and Tool URCaps

Grippers are the most common URCap. Design considerations:

- **Fail-safe behavior on power or communication loss.** Decide and document whether the gripper holds, opens, or is spring-loaded when power or the tool link fails. A part dropping on a person or a released part on a hot surface are both hazards.
- **Grip verification.** Confirm the part is actually held (feedback or sensor) before motion, and treat a failed grip as a program fault.
- **Force and speed limits.** Bound finger force and closing speed to what the application's risk assessment allows. Pinch and crush hazards at the fingers are often the limiting factor in PFL applications, even when arm contact forces are acceptable.
- **Tool communication latency.** For a serial gripper, the time to send a frame of $N$ bytes at baud rate $R$ with $b$ bits per character (10 for 8N1 framing) is:

$$t_{frame} = \frac{N \cdot b}{R}$$

**Example**

An 8-byte Modbus RTU-style command at $R = 115200$ baud gives $t_{frame} = 80/115200 \approx 0.69$ ms. A request and equally sized response take about 1.4 ms on the wire, plus the gripper's processing time and any bus turnaround delay.

**Output**

Wire time is small compared with a typical gripper actuation time (tens to hundreds of milliseconds), so latency is dominated by the device, not the link. Command retries and timeouts should be sized from measured device behavior.

#### 2. Vision and Sensing URCaps

- Provide a guided calibration (camera-to-robot, hand-eye) and store results in the installation.
- Contribute reference frames or TCPs cleanly so operators do not re-enter numbers manually.
- Define behavior for "no detection", "low confidence", and "stale result". These are normal events, and the program must handle them without unexpected motion.

#### 3. Force-Controlled Applications

UR arms provide force-mode functions in URScript, and PFL limits still apply. Force-controlled URCaps must state the maximum force, speed, and compliance axes they command and how these interact with the safety configuration's force limits. Where a release lets an integrator disable a protective torque limit (as with the wrist clamping option above), the URCap documentation should tell integrators what residual risk they must control.

#### 4. Operator Screens and Guidance

Reduce error-prone interaction for the person working next to the robot. Show only the choices an operator needs (start, pause, recipe select, fault recovery) and use clear language and state indication. On PolyScope X, an operator-screen contribution serves this purpose.

#### 5. Collaborative-State Awareness

A URCap or external monitor can read the robot's safety mode and speed scaling and reflect them through beacons, on-screen messages, or logging. It should not attempt to substitute for the safety system by reacting to those values.

#### Anti-Patterns

| Anti-Pattern | Consequence | Better Approach |
| --- | --- | --- |
| Implementing "safety" checks (intrusion stop, safe zone) in URCap code | Non-safety-rated software in a safety role | Use safety-rated inputs and the safety configuration |
| Overriding speed scaling or limits from a URCap to gain cycle time | Silently defeats a validated setting | Change the safety configuration through a controlled, revalidated process |
| Installing an unverified TCP or payload | Degraded collision detection and force accuracy | Verify tool data and payload identification at commissioning |
| Blocking calls without timeouts | Program stalls on a hung device | Bounded waits, retries, and explicit fault handling |
| Hiding hardware state from the operator | Confusion and workaround behavior | Show clear status and recovery steps |
| Undocumented hardware assumptions (baud rate, address) | Failures on replacement | Store configuration in the installation and document it |

### Installation, Deployment, and Compatibility

#### Deployment Steps

- **PolyScope 5:** copy the `.urcap` to removable storage, install it from the URCap settings screen, and restart PolyScope.
- **PolyScope X:** install the `.urcapx` through the system manager (in the simulator, from local storage, as noted above), and confirm the frontend and any backend container start correctly.
- Record the URCap name, version, and vendor as part of the cell's baseline.

#### Compatibility Matrix

Maintain a table like this for every deployed cell:

| Item | Record |
| --- | --- |
| Arm model and serial | e.g., UR12e |
| Control box | e.g., CB5.6 |
| Pendant | e.g., 3PE or TP7 Core |
| PolyScope release | e.g., 5.26.x or 10.13.x |
| Safety configuration checksum | recorded value |
| URCap packages and versions | name, version, vendor |
| Backend container image tags | digest or version |
| External components | driver versions, firmware |

**Key Points**

- Platform updates can break URCaps. PolyScope 5.26 introduced architectural changes that break compatibility with MotionPlus URCap version 1.5 and earlier, requiring version 1.6 or higher, and the newer version does not work with 5.25 or earlier, so both components must be upgraded together. [Universal Robots](https://www.universal-robots.com/articles/ur/release-notes/release-note-software-version-526x/)
- Treat a PolyScope update, a URCap update, and a container image update as changes requiring impact assessment, regression testing, and, where safety behavior could change, revalidation of the affected safety functions.
- Keep a rollback path: the previous PolyScope image, previous URCap packages, and backups of programs and installation files.

### Testing and Quality Assurance

| Level | Method | Focus |
| --- | --- | --- |
| **Unit** | Test logic outside the robot (state machines, parsers) | Correctness of URCap-side code |
| **Simulation** | URSim (PolyScope 5) or the PolyScope X simulator | UI, script generation, program flow |
| **Hardware-in-the-loop** | Real robot at reduced speed, no people in the cell | Tool communication, timing, power behavior |
| **Fault injection** | Unplug tool cable, kill backend, drop network, power-cycle | Fail-safe behavior and recovery |
| **Regression** | Repeat a defined test set after each change | Prevent silent breakage |
| **Compatibility** | Test across PolyScope versions and robot models | Support matrix |

Test cases specific to collaborative operation include: the program stopped by a protective or safeguard stop mid-command and then resumed, the tool losing power during a grip, the operator aborting during a URCap-initiated move, and data-model persistence across save and load. On PolyScope X, also test container start-up ordering and behavior after a controller reboot.

### Cybersecurity

URCaps and their backends run on the robot controller, so an untrusted or vulnerable one is an attack path to a machine that moves.

- **Vet third-party code.** Prefer certified or vendor-supported URCaps, review permissions and network exposure, and keep an inventory with versions.
- **Limit network exposure.** Open only the ports a URCap needs. Place the robot on a segmented industrial network behind a firewall. Unauthenticated interfaces such as the Dashboard Server should not be reachable from general IT networks.
- **Least privilege for containers.** Grant a backend only the devices, ports, and mounts it needs. PolyScope X containerizes URCaps for sandboxing, which helps only if the manifest is not over-permissive. [Inference] Broad device or network access negates much of the isolation benefit. [github](https://github.com/api-evangelist/universal-robots)
- **Patch management.** Track vendor advisories for PolyScope, URCaps, base images, and libraries; apply updates under change control.
- **Secrets and remote access.** Avoid hard-coded credentials, use controlled and logged remote access, and restrict who can install URCaps.

### Lifecycle and Governance

- **Support horizons.** PolyScope 5.26 LTS has a planned end-of-2027 support horizon, so plan migration of long-lived cells accordingly. PolyScope X releases continue in the 10.x line.
- **Vendor dependency.** Every URCap has a maintainer. Record who supports it, its release cadence, and what happens if the vendor stops supporting it.
- **Documentation.** Keep the URCap release notes, configuration values, and the compatibility matrix with the cell's technical file.
- **Revalidation triggers.** A new URCap, an updated URCap, a changed tool or payload, a firmware or PolyScope update, or changed safety parameters should each trigger an impact assessment.
- **Decommissioning.** Remove credentials and stored data from controllers and backends before disposal or redeployment.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" font-family="Arial, Helvetica, sans-serif">
<title>URCapX Architecture on PolyScope X (svg_diagram)</title>
<rect width="760" height="450" fill="#ffffff" />
<text x="380" y="26" font-size="16" font-weight="bold" text-anchor="middle">URCapX Architecture on PolyScope X (svg_diagram)</text>
<rect x="30" y="55" width="210" height="110" rx="6" fill="#d6eaf8" stroke="#1f618d" stroke-width="1.5" />
<text x="135" y="80" font-size="13" font-weight="bold" text-anchor="middle">Frontend (web-archive)</text>
<text x="135" y="102" font-size="11" text-anchor="middle">Program nodes</text>
<text x="135" y="120" font-size="11" text-anchor="middle">Application nodes</text>
<text x="135" y="138" font-size="11" text-anchor="middle">Operator screens</text>

<rect x="275" y="55" width="210" height="110" rx="6" fill="#d5f5e3" stroke="#1e8449" stroke-width="1.5" />
<text x="380" y="80" font-size="13" font-weight="bold" text-anchor="middle">Backend (Docker container)</text>
<text x="380" y="102" font-size="11" text-anchor="middle">Drivers, vision, protocols</text>
<text x="380" y="120" font-size="11" text-anchor="middle">WebSocket / REST / ROS 2</text>
<text x="380" y="138" font-size="11" text-anchor="middle">Declared in Manifest.yaml</text>

<rect x="520" y="55" width="210" height="110" rx="6" fill="#fdebd0" stroke="#b9770e" stroke-width="1.5" />
<text x="625" y="80" font-size="13" font-weight="bold" text-anchor="middle">Peripherals and Plant</text>
<text x="625" y="102" font-size="11" text-anchor="middle">Gripper (tool connector)</text>
<text x="625" y="120" font-size="11" text-anchor="middle">Camera (USB / network)</text>
<text x="625" y="138" font-size="11" text-anchor="middle">PLC (fieldbus)</text>

<line x1="240" y1="110" x2="275" y2="110" stroke="#444" stroke-width="2" marker-end="url(#ua)" />
<line x1="485" y1="110" x2="520" y2="110" stroke="#444" stroke-width="2" marker-end="url(#ua)" />

<rect x="30" y="205" width="700" height="60" rx="6" fill="#fcf3cf" stroke="#b7950b" stroke-width="1.5" />
<text x="380" y="230" font-size="13" font-weight="bold" text-anchor="middle">PolyScope X runtime</text>
<text x="380" y="250" font-size="11" text-anchor="middle">Program tree, URScript generation, ROS 2 interface, system manager (installs .urcapx)</text>
<line x1="135" y1="165" x2="135" y2="205" stroke="#444" stroke-width="2" marker-end="url(#ua)" />
<line x1="380" y1="165" x2="380" y2="205" stroke="#444" stroke-width="2" marker-end="url(#ua)" />

<rect x="30" y="300" width="330" height="70" rx="6" fill="#e8daef" stroke="#7d3c98" stroke-width="1.5" />
<text x="195" y="327" font-size="13" font-weight="bold" text-anchor="middle">Robot controller (URControl)</text>
<text x="195" y="348" font-size="11" text-anchor="middle">Motion, I/O, tool communication</text>

<rect x="400" y="300" width="330" height="70" rx="6" fill="#fadbd8" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,3" />
<text x="565" y="327" font-size="13" font-weight="bold" text-anchor="middle">Safety system (safety-rated)</text>
<text x="565" y="348" font-size="11" text-anchor="middle">Limits, planes, e-stop, safeguard stop</text>
<line x1="195" y1="265" x2="195" y2="300" stroke="#444" stroke-width="2" marker-end="url(#ua)" />
<line x1="565" y1="300" x2="565" y2="265" stroke="#c0392b" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#ua)" />
<text x="600" y="287" font-size="10" fill="#c0392b">status only</text>
<line x1="360" y1="335" x2="400" y2="335" stroke="#c0392b" stroke-width="2" stroke-dasharray="5,3" />

<text x="380" y="410" font-size="11" text-anchor="middle" fill="#555">URCaps are non-safety software. Safety functions stay in the safety system.</text>

</svg>

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming a PolyScope 5 URCap runs on PolyScope X | Failed migration | Plan re-implementation and test on the target platform |
| Treating "PolyScope X compatible" as a full specification | Wrong control box or pendant purchased | State arm, control box, pendant, release, and packages |
| Putting safety logic in a URCap | Non-safety-rated protection | Use the safety configuration and certified devices |
| Unpinned SDK and framework versions on PolyScope X | Build breaks and behavior drift | Pin versions and track changelogs |
| No timeouts on daemon or backend calls | Stalled program, unsafe idle motion states | Bounded waits and explicit fault paths |
| Wrong TCP or payload from a URCap | Degraded collision detection and force accuracy | Verify tool data at commissioning |
| Updating PolyScope without checking URCap compatibility | Broken URCaps in production | Compatibility matrix and staged rollout |
| Exposing Dashboard or RTDE ports to the plant network | Unauthorized control | Segmentation and firewalls |
| Over-permissive container manifest | Weak isolation | Grant minimum devices and ports |
| Relying on UR+ certification as an application safety approval | Unassessed application hazards | Perform a full application risk assessment |
| ARM64 build hosts producing incompatible images | Deployment failures | Build or verify AMD64 images for the target |

### Emerging Directions

- **Container-first robot software.** PolyScope X's containers and ROS 2 support make it feasible to package perception, planning, and analytics services as URCap backends. [Inference] Practical adoption will depend on latency, resource limits on the controller, and how vendors certify such content.
- **Gen 7 hardware.** The 2026 platform pairs new controllers and pendants with PolyScope X; the ecosystem of URCapX packages is likely to grow with it. [Speculation] Timing of feature parity with the PolyScope 5 URCap catalog is uncertain.
- **Simulation and digital twins.** Simulator support for new robot types lets teams test URCaps and programs before hardware arrives, though simulation does not reproduce tool electronics, timing, or contact.
- **Open-source integration.** UR's open client libraries and ROS 2 drivers keep research and industrial workflows converging.

**Conclusion**

The UR ecosystem combines an open programming and data-interface surface, a plug-in model (URCaps), and a partner certification program (UR+). For HRC work, the essential engineering discipline is keeping roles clear. The safety system enforces protection, URCaps and their backends provide application capability and operator experience, and open interfaces provide monitoring and integration. Two URCap architectures now coexist: mature Java/OSGi URCaps on PolyScope 5 (with an LTS release supported through 2027) and container-and-web URCapX packages on PolyScope X, which requires CB5.6 or Gen 7 hardware and has a still-evolving SDK. Successful deployments record the full compatibility tuple, pin versions, test failure behavior and recovery, verify tool and payload data, segment networks, and revalidate after any change that could affect safety. Product names, releases, ports, and SDK details change frequently, so all values here should be verified against current UR documentation and the applicable standards before design or purchase decisions.

**Related Topics**

- URScript programming: motion commands, force mode, sockets, and XML-RPC
- PolyScope 5 URCap API in depth (installation nodes, data model, ScriptWriter, daemons)
- PolyScope X SDK: manifest schema, Angular components, ROS 2 client, and container packaging
- RTDE recipes, synchronization, and real-time client design
- UR safety configuration: safety planes, force and speed limits, checksums, and validation
- ROS 2 UR driver, External Control, and motion streaming
- UR+ product certification, testing, and lifecycle planning
- Fieldbus integration with UR (PROFINET, EtherNet/IP, Modbus TCP) and PLC handshakes
- End-of-arm tooling integration: tool communication interface, power, and I/O
- Migration planning from PolyScope 5 to PolyScope X
- Industrial cybersecurity for robot controllers and containerized backends
- Simulation workflows: URSim and the PolyScope X simulator