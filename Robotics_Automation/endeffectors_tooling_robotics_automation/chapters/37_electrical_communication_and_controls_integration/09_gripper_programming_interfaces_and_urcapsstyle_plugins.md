## Gripper Programming Interfaces and URCaps-Style Plugins


### Overview

A **gripper programming interface** is any layer through which software commands a gripper and reads its state. That includes a digital I/O bit, a fieldbus register map, a vendor socket protocol, a robot-controller script function, or a graphical program node. A **URCaps-style plugin** is a packaged extension installed into a robot controller's programming environment. It adds installation-level configuration screens, program-tree nodes, background driver processes, and generated robot script. The name comes from **URCaps**, the plugin framework for Universal Robots (UR) controllers. Comparable plugin ecosystems exist at other robot vendors, and the same architectural ideas apply to middleware such as ROS 2 controllers.

The goal of this layer is to make the gripper programmable without exposing the operator to registers, handshakes, or timing details. A well-designed plugin gives operators semantic actions ("Grip part, verify width, 40 N") backed by a driver that handles configuration, communication, timeouts, and fault reporting.

**Key Points**

- Programming a gripper is a stack of layers: physical interface, device protocol, driver, robot script API, graphical program node, and application logic. Each layer should hide the one below.
- A plugin has three jobs: **configure** (installation-level setup), **author** (program nodes the operator arranges), and **execute** (generated script plus a driver that talks to hardware).
- In the classic URCaps model, a program node does not execute the gripper action itself. It *generates robot script* that runs on the controller, optionally calling a background daemon.
- Normalize command semantics (units, ranges, blocking behavior, result codes) so different gripper models can sit behind one interface.
- Every blocking wait needs a timeout, and every grip action should report a structured result (reached, object detected, stalled, fault).
- Plugins must not weaken safety configuration. Gripper force, speed, and payload settings interact with the robot's safety limits and with the risk assessment.
- Interface details, ports, SDK class names, and packaging formats are version-dependent. The vendor documentation for the installed software version governs.

### Interface Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 430" width="780" height="430" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Gripper Programming Interface Stack (svg_diagram)</title>
<rect width="780" height="430" fill="#ffffff" />
<text x="20" y="26" font-size="15" font-weight="bold" fill="#0f172a">Gripper Programming Interface Stack (svg_diagram)</text>
<rect x="60" y="50" width="420" height="52" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="270" y="72" text-anchor="middle" font-weight="bold" fill="#0f172a">6. Application layer</text>
<text x="270" y="90" text-anchor="middle" font-size="11" fill="#0f172a">Recipes · pick-and-place logic · MES / cell controller</text>
<rect x="60" y="112" width="420" height="52" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="270" y="134" text-anchor="middle" font-weight="bold" fill="#0f172a">5. Program-node / UI layer (plugin front end)</text>
<text x="270" y="152" text-anchor="middle" font-size="11" fill="#0f172a">Installation screen · program nodes · teach buttons</text>
<rect x="60" y="174" width="420" height="52" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="270" y="196" text-anchor="middle" font-weight="bold" fill="#0f172a">4. Script generation / robot API</text>
<text x="270" y="214" text-anchor="middle" font-size="11" fill="#0f172a">Robot script functions · variables · result codes</text>
<rect x="60" y="236" width="420" height="52" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="270" y="258" text-anchor="middle" font-weight="bold" fill="#0f172a">3. Driver / daemon</text>
<text x="270" y="276" text-anchor="middle" font-size="11" fill="#0f172a">Capability model · state cache · retries · timeouts</text>
<rect x="60" y="298" width="420" height="52" rx="6" fill="#f1f5f9" stroke="#334155" />
<text x="270" y="320" text-anchor="middle" font-weight="bold" fill="#0f172a">2. Device protocol</text>
<text x="270" y="338" text-anchor="middle" font-size="11" fill="#0f172a">Register map · command strings · IO-Link process data</text>
<rect x="60" y="360" width="420" height="52" rx="6" fill="#e2e8f0" stroke="#334155" />
<text x="270" y="382" text-anchor="middle" font-weight="bold" fill="#0f172a">1. Physical interface</text>
<text x="270" y="400" text-anchor="middle" font-size="11" fill="#0f172a">Digital I/O · RS-485 · Ethernet · IO-Link · CAN</text>
<path d="M270,360 V350 M270,298 V288 M270,236 V226 M270,174 V164 M270,112 V102" stroke="#334155" fill="none" marker-start="url(#g1)" marker-end="url(#g1)" />
<rect x="520" y="112" width="240" height="114" rx="6" fill="#ffffff" stroke="#64748b" stroke-dasharray="4,3" />
<text x="640" y="134" text-anchor="middle" font-weight="bold" fill="#0f172a">Typical plugin boundary</text>
<text x="640" y="154" text-anchor="middle" font-size="11" fill="#0f172a">Layers 3 to 5 are what a</text>
<text x="640" y="170" text-anchor="middle" font-size="11" fill="#0f172a">URCaps-style package delivers.</text>
<text x="640" y="190" text-anchor="middle" font-size="11" fill="#0f172a">Layers 1 and 2 belong to the</text>
<text x="640" y="206" text-anchor="middle" font-size="11" fill="#0f172a">gripper vendor and wiring.</text>
<path d="M520,170 H480" stroke="#64748b" stroke-dasharray="4,3" fill="none" marker-end="url(#g1)" />
</svg>

### Gripper Communication Interfaces

| Interface | Typical use | Characteristics | Programming implication |
| --- | --- | --- | --- |
| Discrete I/O (tool or controller) | Pneumatic and simple electric grippers | One bit per command or feedback, no parameters | Command is a level. Parameters are fixed in hardware (stroke, force regulator) |
| Analog I/O | Proportional force or position setpoints | Resolution and noise limits, scaling needed | Plugin must own scaling and range checks |
| RS-485 / Modbus RTU | Electric grippers through the tool connector | Serial parameters (baud, parity, stop bits) must match | Needs a driver that owns the serial port exclusively |
| Modbus TCP | Electric grippers, I/O blocks | Polled client/server, non-deterministic | Good for configuration and moderate-rate commands |
| EtherNet/IP, PROFINET, EtherCAT | Grippers on a cell fieldbus | Cyclic process data plus acyclic parameters | Mapped by a PLC or by the robot's fieldbus client |
| IO-Link | Smart grippers, vacuum generators, hubs | Point-to-point, process data plus parameters, device identity | Master exposes data to PLC or robot. Parameters can be stored and restored |
| CAN / CANopen | Compact servo grippers | Object-dictionary access | Driver or gateway needed on the controller side |
| Vendor TCP/UDP socket protocol | Grippers with a control box or compute box | ASCII or binary commands over Ethernet | Driver encapsulates connection management and parsing |
| OPC UA | Supervisory access and diagnostics | Information model, subscriptions | Better for monitoring and configuration than for hard-timing control |
| ROS 2 action/topic interface | Research and flexible cells | Actions with feedback and result | Standard `GripperCommand`-style action ([Inference]: common but not universal across vendor drivers) |

Notes:

- Robot controllers often expose the **tool connector** (power plus digital I/O and sometimes a serial line) as a resource a driver can claim. Only one component should own the serial line at a time. On UR controllers, serial parameters are configured through the installation tool-I/O setup or through the `set_tool_communication` script function (availability depends on software version).
- A single physical gripper may offer *several* interfaces (for example I/O for open/close plus a fieldbus for parameters). Choose one authoritative command path and treat the others as read-only or configuration-only.

### Anatomy of a Gripper Command Interface

#### Common Capability Model

Most grippers can be described by a small set of capabilities. A plugin that models these explicitly can target many devices.

| Element | Examples | Notes |
| --- | --- | --- |
| Commands | Activate/initialize, calibrate/reference, move to position, open, close, set force, set speed, stop, release | Not every gripper supports every command |
| Parameters | Position (mm or %), force (N or %), speed (mm/s or %), grip type (inside/outside) | Units differ by vendor. Normalize them |
| Status | Position, moving flag, object detected, in-position, ready, fault code, temperature, cycle count | Cache and timestamp each value |
| Configuration | Stroke range, finger offset, part width presets, grip direction | Stored per tool and per recipe |
| Identity | Vendor, model, serial number, firmware | Used to validate the connected device |
| Safety attributes | Maximum force, behavior on power loss (hold or release), finger geometry | Feed into the risk assessment |

#### Illustrative Register Map

The map below is a *generic example* and does not describe a specific product. Real devices define their own addresses, bit meanings, and sequences.

| Register (example) | Direction | Content |
| --- | --- | --- |
| `CTRL_WORD` | Write | Bit 0 enable, bit 1 go-to-position, bit 2 stop, bit 3 reset fault |
| `POS_REQ` | Write | Target position, 0.1 mm units |
| `SPEED_REQ` | Write | Speed, percent |
| `FORCE_REQ` | Write | Force, percent of maximum |
| `STATUS_WORD` | Read | Bit 0 ready, bit 1 moving, bit 2 in-position, bit 3 object detected, bit 4 fault |
| `POS_ACT` | Read | Actual position, 0.1 mm units |
| `FAULT_CODE` | Read | Device-specific fault number |

A typical **go-to sequence** for a register-mapped gripper:

1. Write `POS_REQ`, `SPEED_REQ`, and `FORCE_REQ` while the go bit is low.
2. Raise the go-to-position bit, either as a level or on a rising edge, as the device specifies.
3. Poll `STATUS_WORD` until in-position, object detected, or fault is reported, or until a timeout occurs.
4. Lower the go bit so that the next command produces a new rising edge.

Writing parameters *before* raising the go bit prevents the device from acting on a half-updated set of values.

#### Interpreting Grip Results

A closing gripper stops in one of several ways. A driver should report the outcome as a structured result, not a bare boolean.

| Result | Meaning | Typical program response |
| --- | --- | --- |
| `AT_REQUESTED_POSITION` | Fingers reached the target without contact | For a grip, usually a *miss* (no part). For a move, success |
| `OBJECT_DETECTED_CLOSING` | Fingers stopped on contact while closing | Part gripped. Verify width |
| `OBJECT_DETECTED_OPENING` | Fingers stopped on contact while opening (inside grip) | Part gripped from the inside. Verify width |
| `IN_MOTION` | Movement ongoing | Continue to wait |
| `FAULT` | Device-reported error | Stop and raise an alarm |
| `TIMEOUT` (driver-generated) | No terminal state before the timeout | Treat as a fault. Query status before retrying |

**Width verification.** With measured position $s_{meas}$ and an expected part width window $[s_{min},\,s_{max}]$, accept the grip only if:

$$s_{min} \le s_{meas} \le s_{max}$$

This catches wrong parts, double picks, and parts gripped at an incorrect orientation.

### Robot-Controller Programming Interfaces

#### Native Approaches by Platform

| Platform | Native language | Typical gripper access methods |
| --- | --- | --- |
| Universal Robots | URScript | Tool or controller digital I/O, tool serial communication, sockets, Modbus client functions, XML-RPC to a local daemon |
| FANUC | TP, KAREL | Digital/robot outputs, group I/O, EtherNet/IP or PROFINET adapter, vendor integration packages |
| KUKA | KRL | Output variables (for example `$OUT[n]`), fieldbus-mapped I/O, vendor technology packages |
| ABB | RAPID | `SetDO` and signal declarations, fieldbus devices, add-ins |
| ROS 2 | Python/C++ | Controller action servers, topics, services |

Package names and feature availability vary by controller generation and software option. Check the vendor's current documentation.

#### URScript Integration Methods

| Method | When to use | Caveats |
| --- | --- | --- |
| `set_tool_digital_out`, `get_tool_digital_in`, `set_standard_digital_out` | Simple open/close grippers | No parameters or feedback beyond bits |
| Tool serial plus Modbus RTU framing | Electric grippers on the tool connector | Serial port ownership and timing must be managed |
| `socket_open`, `socket_send_string`, `socket_read_string` | Grippers or drivers with a socket protocol | Always check return values and set timeouts |
| `modbus_add_signal` and related functions | Modbus TCP devices | Signal definitions are created in the installation or script. Behavior depends on software version |
| `rpc_factory("xmlrpc", ...)` | Calling a background daemon | Daemon must be running. Remote calls block the script thread |
| Fieldbus client (EtherNet/IP, PROFINET) | Cell-integrated grippers | Configured in the installation. Signal names are used in scripts |

**Example: discrete I/O gripper with timeout (URScript)**



```
def grip_with_feedback(timeout_s=1.5):
  set_tool_digital_out(1, False)   # release command off
  set_tool_digital_out(0, True)    # grip command on
  local waited = 0.0
  while (get_tool_digital_in(0) == False) and (waited < timeout_s):
    sleep(0.01)
    waited = waited + 0.01
  end
  if get_tool_digital_in(0) == False:
    set_tool_digital_out(0, False)
    popup("Grip confirmation timeout", "Gripper", error=True, blocking=True)
    halt
  end
end
```

**Example: socket-based gripper driver (URScript)**

Many vendor URCaps expose a local socket server so that scripts can send plain-text commands. The port and command vocabulary below follow a pattern used by some vendor drivers [Unverified: confirm the port number, command names, and response format against the installed driver version].



```
def gripper_send(cmd):
  local ok = socket_open("127.0.0.1", 63352, "gripper_sock")
  if not ok:
    popup("Gripper driver not reachable", "Gripper", error=True, blocking=True)
    halt
  end
  socket_send_string(cmd, "gripper_sock")
  sleep(0.05)
  local reply = socket_read_string("gripper_sock", timeout=1.0)
  socket_close("gripper_sock")
  return reply
end

def gripper_move(position, speed, force):
  gripper_send("SET POS " + to_str(position))
  gripper_send("SET SPE " + to_str(speed))
  gripper_send("SET FOR " + to_str(force))
  gripper_send("SET GTO 1")
end
```

Design points for this style:

- Opening and closing a socket per command is simple but adds latency. A persistent connection is faster but must be re-established after a fault.
- Replies should be parsed and validated. Treat empty replies and timeouts as errors, not as success.

#### Controller Network Interfaces Used by External Software

On UR controllers, external software commonly uses several network services (default ports shown, version-dependent):

| Service | Typical port | Typical use in gripper work |
| --- | --- | --- |
| Dashboard server | 29999 | Load and start programs, query robot and program state |
| Primary/secondary interface | 30001 / 30002 | Stream script text to the controller |
| Real-time interface | 30003 | Streaming state at a fixed rate |
| RTDE | 30004 | Synchronized read/write of I/O registers and state at a defined frequency |
| Interpreter mode | 30020 | Send script statements incrementally without replacing the running program |

RTDE general-purpose registers are a convenient pattern for exchanging gripper commands with an external application. The external process writes a command register, and a script loop or generated script block reads it and acts [Inference: a common integration pattern, not the only one].

### URCaps Architecture

#### Concept

A **URCap** is a signed or unsigned package that extends the robot's programming environment. In the classic (Java) model used by PolyScope 3 and PolyScope 5, a URCap is an OSGi bundle built against the URCap SDK. It can contribute:

| Contribution | Purpose | Gripper example |
| --- | --- | --- |
| **Installation node** | Global configuration screen and persistent settings | Gripper model, connection method (tool serial, IP address), default force and speed, stroke limits |
| **Program node** | A node the operator inserts in the program tree | "Gripper Move", "Grip and Verify", "Release" |
| **Toolbar contribution** | Always-available control panel | Manual open/close buttons for jogging parts |
| **Daemon** | Background process started with the controller | Driver that owns the serial port or maintains a fieldbus connection |
| **Script contributions** | Preamble functions added to every program | `gripper_move()`, `gripper_grip()` function definitions |
| **Other services** | Communication, IO, and data-model access | Reading I/O state, storing node parameters |

#### Execution Model

```mermaid
flowchart TD
    A[Operator edits program tree] --> B[Program node UI updates data model]
    B --> C[Operator presses Play]
    C --> D[Controller asks each node to generate script]
    D --> E[Installation node adds preamble functions]
    D --> F[Program nodes emit script calls]
    E --> G[Complete script sent to controller runtime]
    F --> G
    G --> H[Script calls gripper function]
    H --> I{Transport}
    I -->|Daemon via XML-RPC| J[Driver daemon]
    I -->|Socket| K[Vendor driver]
    I -->|Direct I/O| L[Tool outputs]
    J --> M[Gripper hardware]
    K --> M
    L --> M
    M --> N[Status returned to script]
    N --> O[Script sets result variables and continues]
```

Key properties of this model:

- **Authoring and execution are separate.** UI code runs in the programming environment. Generated script runs in the real-time-adjacent script runtime. A UI thread must never be assumed to be available at run time.
- **The program node is a template.** It stores parameters in a data model and converts them into script lines at generation time.
- **Installation-level state is global.** Gripper hardware settings live in the installation node so that every program node reuses the same connection configuration.
- **Preamble functions reduce duplication.** Defining helper functions once keeps the generated program small and makes behavior uniform.

#### Sequence from Authoring to Motion

```mermaid
sequenceDiagram
    autonumber
    participant Op as Operator
    participant UI as Program Node UI
    participant DM as Data Model
    participant GEN as Script Generator
    participant RT as Script Runtime
    participant DRV as Driver Daemon
    participant G as Gripper
    Op->>UI: Set position 30 mm, force 40 percent
    UI->>DM: Store parameters
    Op->>GEN: Press Play
    GEN->>DM: Read parameters
    GEN->>RT: Emit gripper_grip call with parameters
    RT->>DRV: RPC move request
    DRV->>G: Write setpoints and raise go bit
    G-->>DRV: Status object detected
    DRV-->>RT: Result code and measured width
    RT->>RT: Validate width window
    RT-->>Op: Continue program or raise popup
```

#### Java SDK Skeleton (Illustrative)

The classes below follow the general shape of the URCap Java SDK 1.x. Interface names, method signatures, and available services change between SDK versions, so verify them against the SDK release in use.

**Bundle activator**

```java
public class Activator implements BundleActivator {
    @Override
    public void start(BundleContext context) {
        context.registerService(SwingInstallationNodeService.class,
                new GripperInstallationNodeService(), null);
        context.registerService(SwingProgramNodeService.class,
                new GripperActionNodeService(), null);
        context.registerService(DaemonService.class,
                new GripperDaemonService(), null);
    }

    @Override
    public void stop(BundleContext context) { }
}
```

**Program node service**

```java
public class GripperActionNodeService
        implements SwingProgramNodeService<GripperActionContribution, GripperActionView> {

    @Override public String getId() { return "gripper-action"; }

    @Override public void configureContribution(ContributionConfiguration configuration) {
        configuration.setChildrenAllowed(false);
    }

    @Override public String getTitle(Locale locale) { return "Gripper Action"; }

    @Override public GripperActionView createView(ViewAPIProvider apiProvider) {
        return new GripperActionView();
    }

    @Override public GripperActionContribution createNode(
            ProgramAPIProvider apiProvider, GripperActionView view,
            DataModel model, CreationContext context) {
        return new GripperActionContribution(apiProvider, model);
    }
}
```

**Program node contribution: data model plus script generation**

```java
public class GripperActionContribution implements ProgramNodeContribution {
    private static final String KEY_POS   = "position_mm";
    private static final String KEY_FORCE = "force_pct";
    private static final String KEY_SPEED = "speed_pct";
    private final DataModel model;
    private final UndoRedoManager undoRedo;

    public GripperActionContribution(ProgramAPIProvider api, DataModel model) {
        this.model = model;
        this.undoRedo = api.getProgramAPI().getUndoRedoManager();
    }

    public int getPosition() { return model.get(KEY_POS, 50); }

    public void setPosition(final int mm) {
        undoRedo.recordChanges(() -> model.set(KEY_POS, clamp(mm, 0, 85)));
    }

    // getForce, setForce, getSpeed, setSpeed omitted for brevity

    @Override public void openView() { /* refresh the UI from the model */ }
    @Override public void closeView() { }
    @Override public String getTitle() { return "Gripper: " + getPosition() + " mm"; }
    @Override public boolean isDefined() { return true; }

    @Override
    public void generateScript(ScriptWriter writer) {
        writer.appendLine("gripper_move(" + getPosition() + ", "
                + model.get(KEY_SPEED, 50) + ", " + model.get(KEY_FORCE, 40) + ")");
    }

    private static int clamp(int v, int lo, int hi) { return Math.max(lo, Math.min(hi, v)); }
}
```

**View (Swing)**

```java
public class GripperActionView implements SwingProgramNodeView<GripperActionContribution> {
    @Override
    public void buildUI(JPanel panel, ContributionProvider<GripperActionContribution> provider) {
        panel.setLayout(new BoxLayout(panel, BoxLayout.Y_AXIS));
        final JSlider slider = new JSlider(0, 85, 50);
        slider.addChangeListener(e -> provider.get().setPosition(slider.getValue()));
        panel.add(new JLabel("Target opening (mm)"));
        panel.add(slider);
    }
}
```

**Installation node: preamble functions and daemon call**

```java
public class GripperInstallationContribution implements InstallationNodeContribution {
    @Override
    public void generateScript(ScriptWriter writer) {
        writer.appendLine("gripper_rpc = rpc_factory(\"xmlrpc\", \"http://127.0.0.1:40405/RPC2\")");
        // Function bodies can be emitted here so every program shares them
    }
    // openView, closeView, persistence of connection settings omitted
}
```

**Daemon registration**

```java
public class GripperDaemonService implements DaemonService {
    private DaemonContribution contribution;

    @Override public void init(DaemonContribution c) {
        this.contribution = c;
        try {
            c.installResource(new URL("file:daemon/"));   // packaged daemon files
        } catch (Exception e) { /* log and surface to the user */ }
    }

    @Override public URL getExecutable() {
        try { return new URL("file:daemon/gripper_daemon.py"); }
        catch (MalformedURLException e) { throw new RuntimeException(e); }
    }
}
```

Packaging notes (version-dependent):

- Build with the SDK's Maven archetype or build files. The output is a `.urcap` archive.
- The bundle manifest names the activator class and exports the services.
- Install through the controller's URCaps settings page (commonly from a USB stick), then restart the programming environment.
- The SDK is typically tested against a specific range of software versions. Keep a compatibility matrix for each release of the plugin.

#### Daemon Example (Python XML-RPC)

A daemon owns the hardware connection and exposes a small RPC surface. The version below uses a mock transport. Replace it with a real serial or network transport.

```python
#!/usr/bin/env python3
import threading, time
from xmlrpc.server import SimpleXMLRPCServer

class MockTransport:
    """Replace with a serial, Modbus, or socket implementation."""
    def __init__(self):
        self.pos_mm = 85.0
        self.target = 85.0
        self.object_detected = False
    def command(self, target_mm, speed_pct, force_pct):
        self.target = float(target_mm)
    def poll(self):
        step = 2.0
        if abs(self.pos_mm - self.target) < step:
            self.pos_mm = self.target
        else:
            self.pos_mm += step if self.target > self.pos_mm else -step
        return {"pos_mm": self.pos_mm, "moving": self.pos_mm != self.target,
                "object": self.object_detected, "fault": 0}

class GripperDriver:
    def __init__(self, transport):
        self.t = transport
        self.lock = threading.Lock()   # serialize access to the hardware link

    def move(self, target_mm, speed_pct, force_pct, timeout_s):
        deadline = time.time() + float(timeout_s)
        with self.lock:
            self.t.command(target_mm, speed_pct, force_pct)
            while time.time() < deadline:
                st = self.t.poll()
                if st["fault"]:
                    return {"result": "FAULT", "code": st["fault"], "pos_mm": st["pos_mm"]}
                if st["object"]:
                    return {"result": "OBJECT_DETECTED", "code": 0, "pos_mm": st["pos_mm"]}
                if not st["moving"]:
                    return {"result": "AT_POSITION", "code": 0, "pos_mm": st["pos_mm"]}
                time.sleep(0.01)
            return {"result": "TIMEOUT", "code": 0, "pos_mm": self.t.poll()["pos_mm"]}

    def status(self):
        with self.lock:
            return self.t.poll()

if __name__ == "__main__":
    driver = GripperDriver(MockTransport())
    server = SimpleXMLRPCServer(("127.0.0.1", 40405), allow_none=True, logRequests=False)
    server.register_instance(driver)
    server.serve_forever()
```

Notes:

- The server binds to the loopback address so only processes on the controller can reach it.
- XML-RPC returns a structure with a string result and numeric fields, which the script can parse. Returned structures are typically seen in URScript as a struct-like value. Confirm how the installed software version represents them.
- The lock prevents two scripts or threads from interleaving commands on the same hardware link.
- Add retries and reconnect logic in the transport layer, not in the generated script.

**Generated script calling the daemon**



```
gripper_rpc = rpc_factory("xmlrpc", "http://127.0.0.1:40405/RPC2")

def gripper_grip(target_mm, speed_pct, force_pct, wmin, wmax, timeout_s):
  local r = gripper_rpc.move(target_mm, speed_pct, force_pct, timeout_s)
  if r["result"] == "FAULT" or r["result"] == "TIMEOUT":
    popup("Gripper " + r["result"], "Gripper", error=True, blocking=True)
    halt
  end
  if r["result"] != "OBJECT_DETECTED":
    return False                      # no part
  end
  if r["pos_mm"] < wmin or r["pos_mm"] > wmax:
    return False                      # wrong width
  end
  return True
end
```

#### PolyScope X and Successor Models

Newer UR software (PolyScope X) uses a different extension architecture from the Java/OSGi model. Public descriptions indicate a web-technology front end for the UI, containerized back-end services that can use different languages, and a declarative manifest [Unverified: confirm the SDK structure, supported languages, and communication mechanisms against current UR documentation]. The *conceptual* split is the same as in classic URCaps: installation-level configuration, program-tree contributions, a service that talks to hardware, and generated or invoked robot behavior. Code is not portable between the two models, but the interface design (capability model, result codes, timeouts, safety interplay) transfers directly.

### URCaps-Style Plugin Ecosystems and Alternatives

| Ecosystem | Typical mechanism | Notes |
| --- | --- | --- |
| UR URCaps | Java SDK (classic) or new containerized SDK, plus daemons | Large third-party gripper catalog ([Inference]: availability varies by vendor and region) |
| ROS 2 controllers and drivers | `ros2_control` hardware interface plus a gripper controller | Standard action interface. Needs a ROS-capable controller or companion computer |
| Vendor-specific robot add-ins | Technology packages, add-in SDKs, teach-pendant apps | Names, capabilities, and openness vary by vendor |
| PLC-side function blocks | Vendor libraries for gripper control | Fits PLC-master architectures. Robot calls PLC routines through I/O handshakes |
| IO-Link device descriptions (IODD) | Parameter and process-data description files | Enables generic masters and engineering tools to configure the gripper |
| OPC UA information models | Companion specifications for robotics and machinery | Useful for supervisory coordination ([Unverified]: gripper-specific coverage varies) |

**ROS 2 example: gripper action client (Python)**

Many gripper controllers expose the `control_msgs/action/GripperCommand` action. Topic names and the supported fields depend on the specific driver.

```python
import rclpy
from rclpy.action import ActionClient
from rclpy.node import Node
from control_msgs.action import GripperCommand

class GripperClient(Node):
    def __init__(self, action_name='/gripper_controller/gripper_cmd'):
        super().__init__('gripper_client')
        self._client = ActionClient(self, GripperCommand, action_name)

    def move(self, position_m, max_effort_n, timeout_s=3.0):
        if not self._client.wait_for_server(timeout_sec=timeout_s):
            raise RuntimeError('Gripper action server not available')
        goal = GripperCommand.Goal()
        goal.command.position = position_m
        goal.command.max_effort = max_effort_n
        send_future = self._client.send_goal_async(goal)
        rclpy.spin_until_future_complete(self, send_future, timeout_sec=timeout_s)
        handle = send_future.result()
        if handle is None or not handle.accepted:
            raise RuntimeError('Goal rejected')
        result_future = handle.get_result_async()
        rclpy.spin_until_future_complete(self, result_future, timeout_sec=timeout_s)
        result = result_future.result()
        if result is None:
            raise TimeoutError('No result before timeout')
        return result.result   # fields: position, effort, stalled, reached_goal
```

Interpretation: `reached_goal` true with `stalled` false means the fingers reached the commanded position. `stalled` true commonly means the fingers stopped against an object or an obstruction, though the exact semantics depend on the driver.

### Gripper Plugin Design Patterns

#### Program Node Taxonomy

| Node | Parameters | Result handling |
| --- | --- | --- |
| Initialize / activate | Gripper ID, calibration option | Fault if not ready within timeout |
| Move to position | Position, speed, force | Success when position reached |
| Open | Open width, speed | Success when open position reached |
| Grip | Direction, force, speed | Sets a result variable (object detected, width) |
| Grip and verify | Force, speed, width window | Branches or faults on width mismatch |
| Release | Release position, optional blow-off | Verifies release (position or feedback) |
| Wait for object | Timeout | Branches on presence |
| Select tool | Tool ID | Changes active gripper configuration and payload |

#### Design Rules

1. **Separate configuration from action.** Hardware connection settings belong in the installation node. Program nodes contain only task parameters.
2. **Use physical units in the UI.** Show millimeters and newtons where the gripper supports them. Convert to device units inside the driver.
3. **Clamp and validate.** Reject or clamp values outside the device's range at both UI and driver levels. Do not rely on the device alone.
4. **Return structured results.** A node that can fail in several ways should write a result variable (code, measured width, force status) that program logic can branch on.
5. **Always apply timeouts.** Time-limit every wait. A missing acknowledgment must lead to a defined fault.
6. **Make blocking behavior explicit.** Offer "start and continue" for overlapping gripper motion with robot motion, and "start and wait" for deterministic sequencing. State clearly which a node performs.
7. **Support a teach workflow.** A "teach from current" button that reads the gripper's actual position and stores it reduces entry errors.
8. **Handle undo and persistence.** Parameter changes should participate in the platform's undo/redo, and stored data should carry a version number for migration.
9. **Offer a simulation mode.** A flag that skips hardware calls and returns canned results allows offline program testing.
10. **Keep one hardware owner.** Only the driver should talk to the gripper. Operator toolbar buttons should call the same driver.
11. **Surface diagnostics.** Show connection state, firmware, last fault, and cycle count on the installation screen.
12. **Log events.** A time-stamped log of commands and results speeds up troubleshooting.

#### Capability-Based Driver Abstraction (Python)

A plugin that supports multiple gripper models can define a common interface and let each model implement what it supports.

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
from enum import Enum

class GripResult(Enum):
    AT_POSITION = "AT_POSITION"
    OBJECT_DETECTED = "OBJECT_DETECTED"
    FAULT = "FAULT"
    TIMEOUT = "TIMEOUT"

@dataclass
class Capabilities:
    min_mm: float
    max_mm: float
    has_force_control: bool
    has_speed_control: bool
    has_object_detection: bool
    has_position_feedback: bool

@dataclass
class MoveOutcome:
    result: GripResult
    position_mm: float | None
    fault_code: int = 0

class GripperDriver(ABC):
    @abstractmethod
    def capabilities(self) -> Capabilities: ...
    @abstractmethod
    def connect(self) -> None: ...
    @abstractmethod
    def move(self, target_mm: float, speed_pct: float, force_pct: float,
             timeout_s: float) -> MoveOutcome: ...
    @abstractmethod
    def stop(self) -> None: ...
    @abstractmethod
    def read_position_mm(self) -> float | None: ...

def clamp_to_caps(value, lo, hi):
    return max(lo, min(hi, value))
```

Using a capabilities record lets the UI hide unsupported fields (for example force on a fixed-force pneumatic gripper) and lets the driver degrade gracefully.

### Timing, Blocking, and Force Parameters

#### Timeout Selection

Estimate the nominal move time from stroke $\Delta s$, speed $v$, and an acceleration allowance $t_{acc}$:

$$T_{nom} = \frac{\Delta s}{v} + t_{acc}$$

Set the timeout with a multiplier $k>1$ and a fixed margin for communication and polling:

$$T_{timeout} = k\,T_{nom} + T_{margin}$$

**Example:** $\Delta s = 85$ mm, $v = 100$ mm/s, $t_{acc} = 0.1$ s, $k = 2$, $T_{margin} = 0.5$ s:

$$T_{nom} = 0.85 + 0.1 = 0.95\ \text{s}$$



$$T_{timeout} = 2 \times 0.95 + 0.5 = 2.4\ \text{s}$$

Tune $k$ and $T_{margin}$ from measured behavior. A timeout set too tight causes nuisance faults when a cold gripper is slower, and one set too loose delays fault detection.

#### Command-to-Feedback Latency

The delay between issuing a command and seeing it reflected in status is the sum of driver scheduling, transport latency, and device response:

$$t_{fb} = t_{driver} + t_{transport} + t_{device}$$

Do not treat the first status reading after a command as valid. Immediately after a command, stale status can still show the *previous* "in-position" state. Good drivers wait for an explicit "moving" indication or a command-acknowledge flag, or wait a short guard time, before accepting "in-position".

#### Grip Force Estimation

For a friction grip with $n$ finger contacts, friction coefficient $\mu$, part mass $m$, and peak acceleration $a$ of the robot motion, the required normal force on each contact is approximately:

$$F_{grip} = \frac{S\,m\,(g + a)}{n\,\mu}$$

where $S$ is a safety factor and $g = 9.81\ \text{m/s}^2$. This is a simplified estimate. It ignores shear direction changes, moment loads from off-center parts, and surface compliance.

**Example:** $m = 1.5$ kg, $a = 5\ \text{m/s}^2$, $\mu = 0.3$, $n = 2$, $S = 2$:

$$F_{grip} = \frac{2 \times 1.5 \times (9.81 + 5)}{2 \times 0.3} = \frac{44.43}{0.6} \approx 74\ \text{N per finger}$$

A plugin can offer this as a helper calculator. Treat the result as a starting point, validate it by test, and confirm that it does not exceed the gripper's rating, the part's strength, or the force allowed by the risk assessment for collaborative operation.

#### Payload Update After Grip

When a part is gripped, the robot's total payload changes. A plugin can optionally update the controller's payload (mass and center of gravity) after a confirmed grip and restore it after release. UR controllers provide `set_payload` for this. Incorrect payload data can affect dynamics, collision detection, and path accuracy, so the update should be explicit, parameterized per part, and reversible.

### Safety, Reliability, and Security Considerations

- **Do not override safety configuration.** Gripper force and speed parameters set by a plugin must stay within limits defined by the cell's risk assessment. A plugin should not be able to raise force above a configured maximum.
- **Define the loss-of-power behavior.** Whether the gripper holds the part or releases it on power, air, or communication loss is a hazard-analysis decision. Spring-return, self-locking, or check-valve designs implement the chosen behavior in hardware.
- **Collaborative operation.** Finger geometry, pinch points, and gripping force are part of the risk assessment. A plugin that exposes force as a free parameter should enforce an administrator-set limit.
- **Standard logic is not safety.** A software confirmation bit cannot be the sole protection against a hazard. Safety-rated functions use dedicated safety hardware and configuration.
- **Standards to consult:** ISO 10218-1 and ISO 10218-2 (robots and robot systems), ISO/TS 15066 (collaborative operation), and ISO 13849-1 (safety-related control performance). Check current editions and applicability.
- **Network exposure.** Bind driver services to the loopback address when they are only used on the controller. For network-reachable gripper interfaces, restrict access with segmentation and authentication where the device supports it.
- **Input validation.** Validate all parameters at the driver, because scripts and external clients can send out-of-range values.
- **Failure behavior of the driver.** If the daemon crashes, scripts must see an error and stop, not continue with stale state. A watchdog in the daemon and an error check in every script call enforce this.
- **Versioning and signing.** Treat plugin packages as executable code on the controller. Use controlled distribution, version numbers, and signing options where the platform offers them [Unverified: signing and verification requirements vary by platform and version].

### Testing and Deployment

| Test level | What to verify | Tools |
| --- | --- | --- |
| Unit | Script-generation output for each node and parameter combination, clamping, result parsing | Standard unit-test frameworks, string comparison of generated script |
| Driver | Protocol framing, retries, reconnect, timeouts, thread safety | Mock transports, protocol analyzers, fault injection |
| Simulation | Program tree behavior, UI flow, installation persistence | Vendor simulators (for example UR provides an offline simulator, often distributed as a container image [Unverified: confirm current distribution and version support]) |
| Hardware-in-the-loop | Real gripper timing, force, and result codes | Test fixtures with known parts |
| Fault injection | Unplug the cable, remove power, block the fingers, send invalid parameters | Manual test plan |
| Upgrade | Program loading after plugin or controller software update | Regression programs saved from earlier versions |
| Endurance | Many cycles with logging of command time and fault counts | Automated cycle loops |

Deployment practices:

1. Keep a **compatibility matrix** of plugin version, controller software version, and gripper firmware.
2. Use **semantic versioning** and store a schema version in each node's saved data, so older programs migrate cleanly.
3. Provide **uninstall behavior** that leaves programs readable, with unknown nodes flagged rather than silently removed.
4. Document **installation steps**, including serial settings, wiring, and tool-connector configuration.
5. Offer a **diagnostic page** that reports connection state, firmware, and last error.

### Common Pitfalls

1. **Confusing "no error" with "grip succeeded."** A gripper that closed fully with no object reports a valid position. Check object detection and width.
2. **No timeouts on waits.** A missing feedback signal then hangs the program.
3. **Reading stale status.** The first poll after a command may show the previous state. Wait for the moving or acknowledge indication.
4. **Two owners of one gripper.** A daemon and a script both writing the serial line produce intermittent faults.
5. **Unit mismatches.** Percent, millimeters, and raw device units are confused between UI, script, and driver.
6. **Opening a socket per command in a tight loop.** This adds latency and can exhaust connections.
7. **Assuming the daemon is running.** Scripts need a clear error path when the RPC endpoint is unreachable.
8. **Hard-coding hardware settings in program nodes.** This makes programs non-portable between cells.
9. **Ignoring payload changes after grip.** Dynamics and collision settings are wrong while holding a part.
10. **Skipping data-model versioning.** An update breaks previously saved programs.
11. **Treating UI thread and script runtime as the same context.** UI actions are not available at run time.
12. **Unbounded force parameters.** Operators can exceed safe force for collaborative operation.
13. **Copying vendor example commands without checking version.** Ports, command names, and response formats change between releases.
14. **No simulation mode.** Programs cannot be tested offline.

### Conclusion

Gripper programming interfaces turn low-level hardware signals into reliable, operator-friendly actions. The same layered design applies whether the delivery vehicle is a URCap, another vendor plugin, a PLC library, or a ROS 2 controller: a driver that owns the hardware and exposes a capability model, a script or API layer with structured results and timeouts, and a front end that stores validated parameters. A URCaps-style plugin packages these layers so that configuration, authoring, and execution stay separate. Keeping safety limits enforced in the driver, measuring timing instead of assuming it, and versioning both the plugin and its saved data are what make the result maintainable across gripper models and software releases.

### Related Topics

**Related Topics**

- URCap SDK project setup, build tooling, and packaging workflow
- PolyScope X extension architecture and containerized services
- RTDE register-based integration of external gripper control
- Modbus RTU/TCP register-map design for electric grippers
- IO-Link integration of grippers, including IODD files and parameter storage
- ROS 2 `ros2_control` hardware interfaces for grippers
- PLC function blocks for gripper control
- Gripper force calculation, part-handling safety factors, and finger design
- Tool changer integration with plugin-based gripper selection
- Collaborative gripper risk assessment and force/speed limiting
- Offline simulation and virtual commissioning of gripper programs
- Vision-guided grasping and plugin integration of camera-based part detection