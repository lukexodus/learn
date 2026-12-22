## FactoryTalk View Integration


### Introduction

FactoryTalk View is Rockwell Automation's HMI/SCADA software family. Integrating it with Logix-based PLCs (ControlLogix, CompactLogix, GuardLogix) involves several layers:

- **Controller design:** tag structure, data types, alarm instructions, and access permissions.
- **Communication:** FactoryTalk Linx (the communication service, formerly RSLinx Enterprise) mapping device paths to named shortcuts.
- **Application design:** graphic displays, animations, alarms, data logging, and security.
- **Deployment:** servers, clients, and terminals.

Behavior and menu names vary by FactoryTalk View version, FactoryTalk Linx version, Studio 5000 Logix Designer version, and controller firmware. Verify details against the release documentation for your installed versions.

**Key Points**

- FactoryTalk View comes in two main runtime flavors:
  - **Site Edition (SE):** PC-based, supports a Local Station (standalone) or Network Distributed/Network Station architectures with servers and clients.
  - **Machine Edition (ME):** runs on PanelView Plus and ME Station terminals, with an application packaged as a `.mer` runtime file.
- Both editions read and write Logix tags through FactoryTalk Linx, using direct tag references such as `[PLC01]Tank1.Level`.
- Good integration depends as much on PLC-side design as on HMI-side design. UDTs, Add-On Instructions, handshake patterns, and tag External Access settings all matter.
- FactoryTalk Services Platform supplies shared services: FactoryTalk Directory, FactoryTalk Security, FactoryTalk Diagnostics, and FactoryTalk Alarms and Events.

### Product Family Context

| Product | Typical Hardware | Role |
| --- | --- | --- |
| FactoryTalk View SE | Windows PC/Server | Supervisory HMI, multi-client, centralized servers |
| FactoryTalk View ME | PanelView Plus 7, PanelView Plus 6, ME Station | Machine-level HMI terminals |
| Studio 5000 View Designer | PanelView 5000 | Separate design environment for PanelView 5000 terminals |
| FactoryTalk Optix | PC and embedded targets | Newer cross-platform HMI platform |

This reference focuses on FactoryTalk View SE and ME, the classic integration targets, and mentions View Designer and Optix only for context.

### Architecture

(svg_diagram) The diagram below shows the logical layers between an operator and a Logix controller in a FactoryTalk View SE network application.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="100%" role="img" aria-labelledby="ftv-title">
<title id="ftv-title">FactoryTalk View SE Integration Layers (svg_diagram)</title>
<rect x="0" y="0" width="760" height="470" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">FactoryTalk View SE Integration Layers (svg_diagram)</text>
<rect x="30" y="45" width="700" height="70" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="380" y="70" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">Operator Layer: FactoryTalk View SE Clients</text>
<text x="380" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Graphic Displays, Alarm Summary/Banner, Trends, Navigation</text>
<rect x="30" y="135" width="340" height="80" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="200" y="160" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">HMI Server</text>
<text x="200" y="182" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Displays, Global Objects, Data Logs,</text>
<text x="200" y="200" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">HMI Tags, Macros, Parameter Files</text>
<rect x="390" y="135" width="340" height="80" rx="8" fill="#fef9c3" stroke="#854d0e" stroke-width="1.5" />
<text x="560" y="160" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">Alarms and Events Server</text>
<text x="560" y="182" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Device-based (Logix ALMD/ALMA) and</text>
<text x="560" y="200" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Tag-based alarms, Alarm History Log</text>
<rect x="30" y="235" width="700" height="70" rx="8" fill="#fae8ff" stroke="#6b21a8" stroke-width="1.5" />
<text x="380" y="260" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">FactoryTalk Services Platform</text>
<text x="380" y="284" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">FactoryTalk Directory, FactoryTalk Security, FactoryTalk Diagnostics, Live Data</text>
<rect x="30" y="325" width="700" height="55" rx="8" fill="#ffedd5" stroke="#9a3412" stroke-width="1.5" />
<text x="380" y="349" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">FactoryTalk Linx (Data Server)</text>
<text x="380" y="368" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Device Shortcuts, EtherNet/IP driver (AB_ETHIP-1), CIP connections</text>
<rect x="30" y="400" width="700" height="55" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="380" y="424" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">Control Layer: Logix Controllers</text>
<text x="380" y="443" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Controller Tags, UDTs, Add-On Instructions, ALMD/ALMA alarms</text>
<line x1="380" y1="115" x2="380" y2="125" stroke="#111111" stroke-width="1.5" />
<line x1="380" y1="215" x2="380" y2="235" stroke="#111111" stroke-width="1.5" />
<line x1="380" y1="305" x2="380" y2="325" stroke="#111111" stroke-width="1.5" />
<line x1="380" y1="380" x2="380" y2="400" stroke="#111111" stroke-width="1.5" />
<line x1="200" y1="125" x2="560" y2="125" stroke="#111111" stroke-width="1.5" />
<line x1="200" y1="125" x2="200" y2="135" stroke="#111111" stroke-width="1.5" />
<line x1="560" y1="125" x2="560" y2="135" stroke="#111111" stroke-width="1.5" />
</svg>

The same flow is shown below as a Mermaid diagram that emphasizes the data path.

```mermaid
flowchart LR
    OP["Operator Client"] --> HS["HMI Server"]
    OP --> AE["Alarms and Events Server"]
    HS --> LX["FactoryTalk Linx Data Server"]
    AE --> LX
    LX -->|"CIP over EtherNet/IP"| PLC["Logix Controller"]
    PLC --> TAGS["UDT and AOI Tags"]
    SEC["FactoryTalk Security"] -.-> OP
    SEC -.-> HS
    DIR["FactoryTalk Directory"] -.-> HS
    DIR -.-> AE
    DIR -.-> LX
```

### Core Integration Concepts

#### FactoryTalk Directory

The FactoryTalk Directory is a central registry of applications, areas, servers, and shortcuts. It comes in two forms:

- **Local Directory:** stored on one computer, used for standalone systems.
- **Network Directory:** hosted on a server so multiple computers share one application definition.

#### FactoryTalk Linx

FactoryTalk Linx is the communication and data service that browses and subscribes to controller tags. Its main concepts are:

- **Driver:** a communication path type, such as the Ethernet devices driver (commonly named `AB_ETHIP-1`).
- **Device Shortcut:** a named alias for a controller path, such as `PLC01`. HMI tag references use the shortcut name, not the IP address, so a controller can be re-addressed by editing one shortcut.
- **Design (Local) vs. Runtime (Target):** many FactoryTalk Linx communication setup editors offer separate configurations. The Design view lets you browse tags during development (including from an offline `.ACD` file). The Runtime view defines the live path used when the application runs.

**Example (device path):**

```text
Driver:     AB_ETHIP-1
Path:       AB_ETHIP-1\192.168.10.10\Backplane\1
Shortcut:   PLC01
```

#### Tag Reference Syntax

| Purpose | Syntax Example |
| --- | --- |
| Controller-scope tag | `[PLC01]Tank1.Level` |
| Program-scope tag | `[PLC01]Program:MainProgram.Tank1_Level` |
| Array element | `[PLC01]Recipe[3].Setpoint` |
| Bit within a DINT | `[PLC01]StatusWord.5` |
| Expression reference (SE) | `{::[PLC01]Tank1.Level}` |
| Expression reference (ME) | `{[PLC01]Tank1.Level}` |

Area-qualified references and exact brace/`::` conventions vary between SE and ME and across versions. Confirm the form your version generates when you use the Tag Browser.

#### Direct References vs. HMI Tags

- **Direct reference:** the display object points straight at `[PLC01]Tag`. The tag database lives only in the controller, which avoids duplicating tags in two places and is generally preferred for Logix controllers.
- **HMI tags (SE) / memory tags:** tags defined in the HMI tag database. They suit HMI-only values (screen state, local operator settings), tags from OPC data servers, or cases where scaling and alarm configuration must live in the HMI.

### Designing the PLC Side for HMI Integration

#### Use UDTs and Add-On Instructions

A User-Defined Data Type (UDT) groups related tags into one structure. An Add-On Instruction (AOI) packages reusable logic with its own parameters. Together they let one HMI faceplate serve many device instances.

A suggested interface layout splits each device UDT into four member groups:

| Group | Direction | Purpose |
| --- | --- | --- |
| `Cmd` | HMI to PLC | Operator requests (start, stop, reset) |
| `Sts` | PLC to HMI | Status feedback (running, faulted, mode) |
| `Cfg` | HMI to PLC | Operator-adjustable parameters (setpoints, limits) |
| `Val` | PLC to HMI | Process values (speed, flow, level) |

#### Tag External Access

Logix tags have an **External Access** attribute (Read/Write, Read Only, or None). A tag set to None is not visible to HMIs. Set `Sts` and `Val` members to Read Only and only `Cmd` and `Cfg` members to Read/Write. Check the attribute on the UDT member, or on the AOI parameter when using an AOI, because it is a common cause of "tag not found" or write failures.

#### Command Handshake Pattern

The HMI sets a request bit and the PLC arbitrates it. The PLC checks permissives, acts, and clears the request. This prevents the HMI from directly forcing outputs and avoids bits that are written by both the HMI and the logic.

**Example (Structured Text):**

```text
// Pump01 HMI interface routine
// Status mirror (PLC -> HMI)
Pump01.Sts.Running := Pump01.Inp.RunFeedback;
Pump01.Sts.Faulted := Pump01.Inp.OverloadTrip OR Pump01.Alm.FailToStart.InAlarm;

// Start request arbitration
IF Pump01.Cmd.StartReq THEN
    IF Pump01.Sts.Permissive AND NOT Pump01.Sts.Faulted AND Pump01.Sts.ManualMode THEN
        Pump01.Out.RunCmd := TRUE;
    END_IF;
    Pump01.Cmd.StartReq := FALSE;   // PLC always clears the request
END_IF;

// Stop request
IF Pump01.Cmd.StopReq THEN
    Pump01.Out.RunCmd := FALSE;
    Pump01.Cmd.StopReq := FALSE;
END_IF;

// Setpoint validation (never trust HMI-side limits alone)
Pump01.Val.SpActive := Pump01.Cfg.SpHmi;
IF Pump01.Val.SpActive > Pump01.Cfg.SpMax THEN
    Pump01.Val.SpActive := Pump01.Cfg.SpMax;
END_IF;
IF Pump01.Val.SpActive < Pump01.Cfg.SpMin THEN
    Pump01.Val.SpActive := Pump01.Cfg.SpMin;
END_IF;
```

#### Controller Alarms

Logix offers alarm instructions that integrate with FactoryTalk Alarms and Events:

- **ALMD:** digital alarm (a Boolean condition).
- **ALMA:** analog alarm (HiHi, Hi, Lo, LoLo, rate-of-change, deviation).

These are called **device-based alarms**: detection and state tracking run in the controller, and the alarm server subscribes to them. The controller timestamps alarms at the source, so keep controller clocks synchronized (for example, through CIP Sync or NTP-style mechanisms) for consistent event ordering. Alarms detected by the HMI side are **tag-based alarms**. They are polled by the alarm server and timestamped there, so they have less precise timing and place a scan load on the server.

#### Liveness and Heartbeat

A simple pattern is to toggle a heartbeat bit from a periodic task and have the HMI or a supervisory system watch for stale values.

```text
// Periodic task, 500 ms
Plant.Heartbeat.Toggle := NOT Plant.Heartbeat.Toggle;
```

Detecting a frozen toggle on the HMI side requires additional logic whose implementation varies by edition and version. Verify the approach in your version before relying on it for safety-relevant decisions. Safety functions must not depend on HMI communication.

### FactoryTalk View SE Integration Workflow

1. **Create the application.** In FactoryTalk View Studio, create a Site Edition Network or Local application. Define areas to organize equipment.
2. **Add servers.** An HMI server and an Alarms and Events server are typical, and the Linx data server is created or added through the Directory.
3. **Configure communication.** Open Communication Setup, add a device shortcut with the correct driver and path, then verify the status and browse the tag list (online, or offline from an `.ACD` file).
4. **Build graphics.** Create displays, global objects, and parameter files (see below).
5. **Configure alarms.** Use Alarm and Event Setup to define the alarm server and subscribe to the device-based alarms from the controller.
6. **Configure data logging and trends.** Define logging models for historical tags.
7. **Configure security.** Set up users, groups, and permissions in FactoryTalk Security.
8. **Test and deploy.** Use the Test Display function, then deploy servers and client files (`.cli`) to target computers.

#### Global Objects and Parameterization

A **global object** is a reusable graphic whose instances stay linked to the original definition. **Parameter files** (`.par`) and **tag substitution** (`#1`, `#2`, and so on) let one faceplate bind to any instance.

**Example (parameter file):**

```text
#1=[PLC01]Pump01
#2=Feed Pump 01
```

**Example (animation expressions in the faceplate):**

```text
Fill color (running state):    {#1.Sts.Running}
Visibility (fault icon):       {#1.Sts.Faulted}
Numeric display (speed):       #1.Val.Speed
Momentary button (start):      #1.Cmd.StartReq
Numeric input (setpoint):      #1.Cfg.SpHmi
```

Parameter file syntax and the Display command's parameter arguments vary by edition and version. Confirm them in the help for your installed release.

**Output** (conceptual runtime result when `Pump01.Sts.Running = 1` and `Pump01.Sts.Faulted = 0`): the pump symbol appears in the "running" color, the fault icon is hidden, and the title shows "Feed Pump 01". Selecting another parameter file (for example `#1=[PLC01]Pump02`) rebinds the same faceplate to Pump02 with no graphic edits.

#### Alarm Display Objects

| Object | Purpose |
| --- | --- |
| Alarm Summary | Live list of current alarms with acknowledge, shelve, and suppress actions |
| Alarm Banner | Compact strip showing the highest-priority active alarms |
| Alarm Log Viewer | Historical alarm and event records, typically from a SQL database |
| Alarm Status Explorer | Diagnostic view of alarm states by source |

#### Security

FactoryTalk Security controls both design-time and runtime access:

- **Users and groups** can be local or linked to Windows or Active Directory accounts.
- **Action permissions** (such as who may acknowledge alarms or edit displays) are assigned per user or group on areas and objects.
- **Security codes** (letters A to P in SE) can restrict individual objects or commands at runtime.
- **Controller-level security** can restrict a Logix controller to trust a specific FactoryTalk Security authority, which limits unauthorized writes from other sources.

Combine HMI security with controller-side validation (the setpoint clamping above), because HMI security alone does not protect against other clients.

#### Data Logging and Historian Integration

- **Data Log models** write selected tags to a database, commonly Microsoft SQL Server, at configurable intervals or on change.
- **Trend objects** can read live and logged data.
- **FactoryTalk Historian** is a separate, higher-capacity historian often used for plant-wide history, and it can be accessed alongside View. See the Related Topics below.

#### Redundancy

- **HMI server redundancy** pairs a primary and secondary server so clients fail over automatically. Both servers must be configured consistently.
- **Controller redundancy** (for example, ControlLogix redundancy systems) requires communication paths that follow the active controller. Path configuration for redundant systems differs from standard paths and is version-specific. Follow the redundancy documentation for your platform.

### FactoryTalk View ME Integration Workflow

1. **Create the application** in FactoryTalk View Studio, selecting the target terminal model and resolution.
2. **Set up communications** in Communication Setup. The Design (Local) tab is used for browsing in Studio and the Runtime (Target) tab holds the path used on the terminal. Both must be correct.
3. **Build screens** with global objects, parameters, alarms, trends, and recipes.
4. **Create the runtime file** (`.mer`) from the application.
5. **Transfer to the terminal** using one of these methods:
   - Ethernet transfer through the Transfer Utility
   - SD card or USB media
   - ME Station, which loads the application on the terminal
6. **Verify** communication and tags on the terminal, including the terminal's own network settings and time.

A common ME mistake is that the Design shortcut works in Studio but the Runtime path was never updated for the terminal's network, so tags show errors only on the device.

**Key Points**

- ME terminals have limited memory, so keep displays lean and avoid excessive numbers of animated tags per screen.
- Alarm handling in ME is typically tag-based or device-based depending on the terminal software version [Inference: verify for your terminal firmware].
- Always test the final `.mer` on the real hardware, not just in Studio's test mode.

### SE vs. ME Comparison

| Aspect | FactoryTalk View SE | FactoryTalk View ME |
| --- | --- | --- |
| Typical use | Supervisory, multi-station | Machine-level operator terminal |
| Runtime host | Windows PC/Server | PanelView Plus, ME Station |
| Architecture | Servers and clients (network) or local | Single standalone runtime file |
| Security | FactoryTalk Security, central | Terminal-level and FactoryTalk Security options |
| Alarm infrastructure | FactoryTalk Alarms and Events server | Terminal-resident alarm handling |
| Data logging | SQL-based models | Terminal-resident logging, exportable |
| Deployment | Application Manager, client files | Transfer Utility, SD card, ME Station |

### Using Rockwell Libraries

The Rockwell Automation **Library of Process Objects** (used in PlantPAx systems) supplies matched pairs of Logix Add-On Instructions and FactoryTalk View global objects and faceplates. Using them standardizes alarm behavior, mode handling, and operator interaction. Studio 5000 Application Code Manager can help instantiate and manage library content at scale. Library versions must match across the controller code and HMI graphics. Check the library's compatibility matrix against your Studio 5000 and FactoryTalk View versions.

### Integration with Other Systems

- **OPC data servers:** FactoryTalk View can consume data from external OPC servers through an OPC data server configuration, which lets non-Rockwell devices appear as HMI tags.
- **FactoryTalk Linx Gateway:** exposes controller data to OPC clients, so third-party software can read Logix tags. [Unverified: supported OPC specifications, including OPC UA, depend on product version.]
- **FactoryTalk Historian, Batch, and VantagePoint:** commonly paired with View for long-term history, batch execution, and reporting respectively.
- **Third-party controllers:** typically accessed through OPC or protocol-specific drivers. Tag reference syntax differs from the Logix direct form.

### Performance and Sizing

Each active display subscribes to the tags it uses, so the load depends on how many tags are on screen and how often values change. A rough estimate of communication load is:

$$B \approx \frac{N_{tags} \cdot S_{avg}}{T_{update}} \cdot k_{overhead}$$

where $N_{tags}$ is the number of subscribed tags, $S_{avg}$ is the average bytes per tag, $T_{update}$ is the update interval in seconds, and $k_{overhead}$ is a factor for CIP and protocol overhead. This is a planning approximation only. Real behavior depends on tag grouping, packet packing, and controller load.

Practical guidelines:

- Read UDT members that belong together rather than many unrelated scalar tags.
- Keep numeric displays and animations to what the operator needs. Do not animate hundreds of objects that change constantly.
- Remember that each device shortcut consumes CIP connections on the target communication module. Connection limits are module-specific, so check the datasheet.
- Avoid unnecessary tag-based (polled) alarms in favor of device-based alarms.
- Size and index SQL databases for alarm and data logging, and archive old data on a schedule.

### Troubleshooting

| Symptom | Common Causes | Checks |
| --- | --- | --- |
| Tag shows error or "not found" | Wrong shortcut, path, or tag name; External Access set to None; program-scope tag with wrong path | Browse the tag in the Tag Browser; verify External Access in Logix Designer |
| Tag value stale or quality bad | Lost communication, CIP connection exhausted, wrong runtime path | Check FactoryTalk Linx diagnostics and the module's connection count |
| Writes fail silently | Tag is Read Only; FactoryTalk Security denies the action; controller security restricts writes | Verify tag access and the user's permissions |
| Works in Studio, fails on terminal (ME) | Runtime (Target) path not updated, terminal IP or time incorrect | Compare the Design and Runtime tabs; test the terminal network |
| Alarm timestamps out of order | Unsynchronized controller clocks | Verify time synchronization across controllers and servers |
| Faceplate shows wrong device | Missing or incorrect parameter substitution | Check the parameter file and `#n` references |
| Display slow to open | Too many tags or animations, SQL contention | Reduce subscriptions, review the load on the server |

Useful tools include the FactoryTalk Diagnostics Viewer, the Tag Monitor in FactoryTalk View Studio, and Communication Setup status views in FactoryTalk Linx.

### Worked Example: Pump Faceplate Integration

**Goal:** operate `Pump01` and `Pump02` from a single reusable faceplate.

1. **Logix Designer:** create a `Pump_UDT` containing `Cmd` (`StartReq`, `StopReq`, `ResetReq`), `Sts` (`Running`, `Faulted`, `Permissive`, `ManualMode`), `Cfg` (`SpHmi`, `SpMin`, `SpMax`), and `Val` (`SpActive`, `Speed`). Create tags `Pump01` and `Pump02`, set External Access on each member, and add the arbitration routine shown earlier.
2. **Alarms:** add an `ALMD` instruction for fail-to-start and an `ALMA` instruction for discharge pressure on each pump.
3. **Communication:** add the shortcut `PLC01` in FactoryTalk Linx, point it at the controller, and browse `Pump01` to confirm visibility.
4. **Graphics:** build `Faceplate_Pump` as a display with animations bound to `#1.Sts.Running`, `#1.Sts.Faulted`, `#1.Val.Speed`, `#1.Cmd.StartReq`, `#1.Cmd.StopReq`, and `#1.Cfg.SpHmi`. Create `Pump01.par` and `Pump02.par` with different `#1` values.
5. **Navigation:** place pump symbols on the process overview display with buttons that open the faceplate and pass the matching parameter file.
6. **Alarm configuration:** add the device-based alarm server pointing at `PLC01` and place an Alarm Summary and Alarm Banner on the template.
7. **Security:** restrict the start/stop buttons and setpoint entry to the Operators group.
8. **Test:** open the faceplate for `Pump01`, press Start, then confirm the following.

**Output** (expected behavior, subject to your logic and permissives):

- With permissives satisfied, `Pump01.Cmd.StartReq` is set, the PLC runs the arbitration, sets `Out.RunCmd`, and clears `StartReq`. The faceplate then shows the running state when the feedback input turns on.
- With a permissive missing, the request is cleared without action and the pump stays stopped. Consider adding a status or message bit so the operator sees why.
- Entering a setpoint above `SpMax` results in `SpActive` being clamped to `SpMax`.

**Conclusion**

Effective FactoryTalk View integration depends on a clean division of responsibilities. The PLC owns logic, arbitration, validation, and alarm detection, while the HMI owns presentation and operator intent. FactoryTalk Linx provides the named, secure data path between them, and FactoryTalk Services provide shared directory, security, and diagnostics. Standardized UDTs, parameterized global objects, correct External Access settings, and a consistent alarm approach make a system scalable and maintainable. Details of syntax, defaults, and capabilities vary by software version and hardware, so confirm them in the release documentation for your system.

**Related Topics**

- FactoryTalk Linx configuration and redundancy
- FactoryTalk Alarms and Events (device-based and tag-based alarms, ISA-18.2 alarm management)
- FactoryTalk Security design and policy configuration
- Global Objects, parameter files, and faceplate design standards
- Data logging with SQL Server and FactoryTalk Historian
- PlantPAx and the Rockwell Automation Library of Process Objects
- Studio 5000 Application Code Manager
- PanelView Plus application deployment and recovery
- Studio 5000 View Designer for PanelView 5000
- FactoryTalk Optix
- FactoryTalk Linx Gateway and OPC connectivity
- HMI performance tuning and capacity planning