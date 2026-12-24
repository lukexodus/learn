## FactoryTalk View HMI Integration


### Overview

**FactoryTalk View** is Rockwell Automation's HMI and SCADA software family for visualizing and operating Logix 5000 controllers (ControlLogix, CompactLogix, GuardLogix, Compact GuardLogix, and emulated controllers) and legacy PLC-5, SLC 500, and MicroLogix controllers. It exists in two principal editions:

- **FactoryTalk View Machine Edition (ME)**: Runs on PanelView Plus terminals and on PCs (ME Station). Suited to machine-level operator interfaces.
- **FactoryTalk View Site Edition (SE)**: Client/server supervisory HMI for multi-operator, multi-server plant systems, either as a Local (stand-alone) or Network (distributed) application.

Related products are **PanelView 800** (configured in Connected Components Workbench), **PanelView 5000** (configured in Studio 5000 View Designer), and **FactoryTalk Optix**. These use different engineering tools and are outside the scope of this topic except where noted.

Integration means connecting HMI screens, tags, alarms, security, and data logging to controller data in **Studio 5000 Logix Designer** projects. Product names, editions, dialog labels, limits, and licensing change between releases. Verify details in the FactoryTalk View ME and SE User Guides, the FactoryTalk Linx documentation, and the Rockwell Product Compatibility and Download Center (PCDC).

**Key Points**

- HMI tags reference controller tags directly through a **data server** (FactoryTalk Linx or RSLinx Enterprise) or, for ME on a terminal, through the runtime's own communication.
- A **shortcut** in the **Communication Setup** maps a name to a controller path; HMI tag addresses take the form `[ShortcutName]ControllerTag`.
- A tag's **External Access** attribute in Logix Designer limits what an HMI can read or write.
- **Global Objects**, **parameter files**, and **Add-On Graphics** support reusable, scalable displays; Add-On Graphics tie directly to controller instructions in newer software versions.
- Alarming can be **HMI-based** (server-side tag alarms) or **controller-based** (Logix alarm instructions ALMD and ALMA, or Alarms and Events); the two approaches are architecturally different.

### Architecture Overview

```mermaid
flowchart LR
    subgraph ENG["Engineering"]
        LD["Studio 5000 Logix Designer"]
        FTVS["FactoryTalk View Studio (ME and SE)"]
        FTD["FactoryTalk Directory"]
    end
    subgraph SRV["Supervisory (SE)"]
        HMIS["HMI Server"]
        DS["Data Server (FactoryTalk Linx)"]
        AES["Alarms and Events Server"]
        HIST["Data log / Historian"]
    end
    subgraph OP["Operator"]
        SEC["SE Client"]
        PVP["PanelView Plus (ME runtime)"]
    end
    subgraph CTRL["Control"]
        PLC["Logix controller (EtherNet/IP)"]
    end
    LD --> PLC
    FTVS --> HMIS
    FTVS --> PVP
    FTD --- HMIS
    FTD --- DS
    FTD --- AES
    HMIS --> DS
    DS <-->|"CIP explicit messaging"| PLC
    SEC --> HMIS
    PVP <-->|"EtherNet/IP"| PLC
    AES --> SEC
    HMIS --> HIST
```

| Component | Role |
| --- | --- |
| **FactoryTalk View Studio** | Development environment for ME and SE applications |
| **FactoryTalk Directory** | Central repository for application definitions, servers, users, and policies (Local or Network Directory) |
| **HMI Server (SE)** | Hosts displays, tags, alarms, data logs, and parameter files for clients |
| **Data Server (SE)** | Provides live controller data; **FactoryTalk Linx** is the current data server and communication layer, replacing **RSLinx Enterprise** in newer releases |
| **Alarms and Events Server** | Central alarm and event handling and historical logging |
| **SE Client** | Runtime client that displays HMI Server content |
| **ME Station / PanelView Plus** | Runtime for ME applications |
| **FactoryTalk Security** | Authentication and authorization services |

### Edition Comparison

| Aspect | View ME | View SE |
| --- | --- | --- |
| Target hardware | PanelView Plus terminals, industrial PCs (ME Station) | Servers and client PCs |
| Deployment | Application file (`.mer`) transferred to the terminal | Client/server; displays served to clients |
| Scale | Single machine or line | Plant-wide, multiple servers and clients |
| Tag source | Direct device shortcuts or RSLinx Enterprise data server | FactoryTalk Linx data server, OPC servers |
| Alarms | Tag-based alarm setup and, in newer versions, FactoryTalk Alarms and Events | FactoryTalk Alarms and Events (tag-based and device-based) |
| Security | Runtime security options with FactoryTalk Security in some configurations | FactoryTalk Security integrated |
| Redundancy | Limited | Redundant HMI servers and data servers supported |

Feature availability depends on version and licensing.

### Communication Setup

#### Shortcuts and Data Sources

A **shortcut** binds a logical name to a controller. In ME, shortcuts are created in **Communication Setup**; in SE, they are created under the **Data Server** in the FactoryTalk Directory (Application > Networks and Devices).

```plaintext
Shortcut name:   Line1_PLC
Path:            Ethernet driver AB_ETHIP-1 -> 192.168.10.11 -> Backplane -> Slot 0
Access:          [Line1_PLC]Tank_Level_PV
Program tag:     [Line1_PLC]Program:Mixer.Batch_Count
Array element:   [Line1_PLC]Pump[3].Run_Cmd
Bit of DINT:     [Line1_PLC]Status_Word.5
```

**Syntax rules**

- The shortcut name is enclosed in square brackets, followed immediately by the tag name.
- Program-scoped tags require the `Program:ProgramName.` prefix.
- Structure members and arrays use the same dot and bracket notation as in Logix Designer.
- An HMI tag in FactoryTalk View can be a **Direct Reference** (literal `[Shortcut]Tag`) or a **Tag Database** entry with additional attributes (scaling, alarming, data logging).

#### Communication Paths

| Environment | Configuration |
| --- | --- |
| **ME on PanelView Plus** | Set the driver and IP addresses in the terminal's Communication Setup or in the ME application's RSLinx Enterprise configuration |
| **ME Station on PC** | Uses RSLinx Enterprise or FactoryTalk Linx and the PC's network adapter |
| **SE Network Application** | Data server runs on a server PC; drivers are configured under the FactoryTalk Linx configuration |
| **Runtime target** | Ensure the runtime device has an IP address on the same routed network as the controller and the required firewall ports are open |

Required ports include **44818 (TCP/UDP)** for EtherNet/IP explicit messaging. Additional ports apply to FactoryTalk Services, Directory, and DCOM-related components in older configurations. Consult the FactoryTalk Security and network guidance for the current port list.

### Data Access and Tag Connections

#### Direct Tag References Versus HMI Tag Database

| Method | Description | Use |
| --- | --- | --- |
| **Direct reference** | Objects reference `[Shortcut]ControllerTag` without an HMI tag entry | Simple, fast to build, mirrors the controller structure |
| **HMI tag (tag database)** | Named tag with data source, scaling, alarm setup, and logging | Scaling, alarms, and data logging in the HMI, or an indirection layer between screens and controller |
| **Memory (internal) tag** | Exists only in the HMI runtime | Screen state, local navigation, temporary values |

Direct references keep a single source of truth in the controller and reduce duplication, which is generally preferred with Logix controllers because of their symbolic tags.

#### Tag Browsing and Verification

- Use the **Tag Browser** in FactoryTalk View Studio to select controller tags from the online controller or from an offline `.ACD` project file.
- Selecting from an offline project avoids online browsing of production controllers, but the offline file must match the running controller.
- Check the **Tag Cross Reference** and **Diagnostic** views for unresolved or invalid tag references before deployment.

#### External Access and Data Consistency

In Logix Designer, each tag has an **External Access** setting:

| Setting | HMI Behavior |
| --- | --- |
| **Read/Write** | HMI can read and write |
| **Read Only** | HMI can read only |
| **None** | Tag is not visible to the HMI |

Set the minimum required access. **Constant** tags cannot be written by the HMI. Program-scoped tags and module-defined tags follow the same rules.

**Data consistency**: Multi-element or structured data read over CIP is not guaranteed to be an atomic snapshot. For related values that must be consistent (for example, a recipe written from an HMI), use a **handshake**: the HMI writes the data, then sets a "data ready" bit, and the controller validates and copies the data before clearing the bit.

### Recommended Controller Design for HMI Integration

| Practice | Rationale |
| --- | --- |
| Use **UDTs** for equipment (motor, valve, PID) with `Cmd_`, `Sts_`, and `Cfg_` members | Consistent HMI faceplates and tag structures |
| Use **AOIs** with an equipment interface and matching HMI faceplates | Standardized behavior and displays |
| Create **interface tags** at controller scope for HMI use, separate from internal logic | Clear boundary and controlled External Access |
| Use **command bits** that the controller resets, not values the HMI holds | Prevents stuck commands after a communication loss |
| Provide a **heartbeat** from the HMI or controller | Detects a stale connection |
| Use **DINT** and **REAL** rather than smaller integers where possible | Efficient access and fewer conversions |
| Validate HMI-entered setpoints in the controller | The HMI is not a safety or validation layer |

**Example: HMI command and status handling in Structured Text**

```pascal
// Motor01 is of type Motor_UDT with members Cmd_Start, Cmd_Stop, Sts_Running, Sts_Fault
// Cmd_Start and Cmd_Stop are set by the HMI as momentary commands

IF Motor01.Cmd_Start AND NOT Motor01.Sts_Fault THEN
    Motor01_Run_Latch := 1;
END_IF;

IF Motor01.Cmd_Stop OR Motor01.Sts_Fault THEN
    Motor01_Run_Latch := 0;
END_IF;

// Controller clears HMI momentary commands each scan after use
Motor01.Cmd_Start := 0;
Motor01.Cmd_Stop  := 0;

Motor01.Sts_Running := Motor01_Run_Latch AND Motor01_Run_FB;
```

Note that clearing a command written by an external client each scan means the HMI's write must persist long enough to be seen. A common approach is to clear the command only after the controller acts on it, or to use the HMI's **Momentary Push Button** with a controller-side one-shot. Verify the pattern against the scan time and the HMI update behavior.

### Graphic Displays and Objects

| Element | Description |
| --- | --- |
| **Display** | A screen (`.gfx`) containing graphic objects, buttons, numeric displays, trends, and alarm objects |
| **Global Object Display** | A master display whose objects (and linked copies) update everywhere they are used |
| **Parameter files** | Text files that substitute tag names into displays, enabling one display to serve many similar devices |
| **Local messages / Tag placeholders** | `#1`, `#2`, and so on, replaced with parameter values at display load |
| **Animation** | Visibility, color, fill, position, rotation, and size linked to tag values or expressions |
| **VBA** (SE and ME on PC, where supported) | Scripting for display logic; availability and support status vary by version |
| **Add-On Graphics** | Graphic objects bound to an AOI or UDT structure and imported with the controller definition in newer releases |
| **Faceplates / pop-ups** | Detailed control screens opened from an overview graphic |

**Example: parameterized faceplate**

```plaintext
Parameter file: Motor_Params.par
#1=[Line1_PLC]Motor01
#2=Conveyor 1 Motor

Display objects reference:
  Numeric display:    #1.Sts_RunHours
  Start button (write): #1.Cmd_Start
  Indicator (visible): #1.Sts_Running
  Caption:            #2
```

One faceplate display plus multiple parameter files (or parameters passed by a button) serves every motor with the same UDT.

### Navigation and Display Design

| Guideline | Description |
| --- | --- |
| **Hierarchy** | Overview, area, equipment, and detail levels |
| **Consistency** | Uniform colors, alarm indications, and layouts across screens |
| **High-performance HMI principles** | Grayscale backgrounds with color reserved for abnormal conditions, and clear alarm states (see ISA-101) |
| **Limit objects per screen** | Reduces the number of tag subscriptions and improves display call-up time |
| **Show state and trend** | Provide values in context with ranges and trends, not only numbers |
| **Standard navigation bar** | Persistent global objects for area selection and alarm summary access |

ISA-101 is a standard for HMI design in process automation; it guides but does not prescribe a specific product configuration.

### Alarms and Events

Two architectures exist, and they are not interchangeable.

| Approach | Where alarms are detected | Typical Use |
| --- | --- | --- |
| **HMI (tag-based) alarms** | HMI/Alarm server monitors HMI tags against thresholds | Simpler applications, legacy systems, non-Logix devices |
| **Device (controller-based) alarms** | The Logix controller evaluates `ALMD` (digital) and `ALMA` (analog) instructions and reports state and timestamps | Time-accurate sequence-of-events, consistent alarms across HMI and other clients |
| **Legacy (FactoryTalk View ME) alarm setup** | ME alarm triggers, summaries, and banners | Machine-level ME applications |

```mermaid
flowchart TD
    A["Logix ALMD / ALMA instruction"] -->|"Alarm state and timestamp"| B["FactoryTalk Linx (device-based alarm subscription)"]
    B --> C["FactoryTalk Alarms and Events Server"]
    C --> D["Alarm Summary / Banner in SE or ME client"]
    C --> E["Alarm and event history (database)"]
    F["HMI tag with alarm thresholds"] -->|"Tag-based alarm"| C
```

| Alarm Property | Description |
| --- | --- |
| **Severity and priority** | Configurable levels used for filtering and coloring |
| **Acknowledge** | Operator confirmation; can be configured to require a user with permission |
| **Shelve, suppress, disable** | Operator or administrator actions with audit records |
| **Time stamp source** | Device-based alarms use the controller's time, which requires **time synchronization** across controllers and servers (for example, with NTP or CIP Sync) |
| **Alarm history** | Logged to a database (SQL Server or a supported alternative, depending on version) |

Time synchronization between controllers, HMI servers, and clients is required to interpret sequences of events reliably. Alarm rationalization (consequence, response time, and priority) is a design step that should precede screen configuration; ISA-18.2 and IEC 62682 provide guidance.

### Security Integration

| Feature | Description |
| --- | --- |
| **FactoryTalk Security** | Central authentication (Windows-linked users or FactoryTalk users) and authorization by action (for example, "Write to a tag", "Acknowledge alarm", "Change setpoint") |
| **Security by area or resource** | Permissions can be assigned to areas, tags, displays, and commands |
| **Runtime security** | Users log in at the client; security codes (A to P) apply in legacy ME configurations |
| **Audit** | FactoryTalk Audit records configuration changes and operator actions where configured |
| **Electronic signature** | Available in some validated applications [Inference: depends on licensed options and version] |
| **Controller-side protection** | External Access, trusted slot, key switch, and source protection remain necessary; the HMI is not a substitute |
| **CIP Security** | Encrypts and authenticates communication between FactoryTalk Linx and supported controllers on suitable firmware and software versions |

Follow site policy for account management, and follow IEC 62443 principles: segmentation, least privilege, and hardened operating systems on servers and clients.

### Data Logging and Trends

| Feature | Description |
| --- | --- |
| **Trends** | Real-time and historical charts in displays (FactoryTalk Trend); ME and SE each have trend objects |
| **Data Log Model** | Configuration of which tags to log, how often (periodic or on change), and where |
| **Storage** | Files (ME) or a database such as SQL Server (SE); FactoryTalk Historian is an optional, separate product for larger historical needs |
| **Controller-based trending** | Logix controllers can capture high-speed samples (Trend objects in the controller project) for detailed diagnosis |

Logging rate and tag count influence data server, network, and disk load. Log only what is needed at the required resolution.

### Recipes and Batch Data

| Approach | Description |
| --- | --- |
| **RecipePlus (ME)** | Recipe files stored on the terminal and downloaded to controller tags |
| **Recipe UDT in the controller** | Structured recipe data stored in the controller, with HMI screens editing an "edit buffer" and a **download** command that validates the data |
| **Database-driven recipes** | Recipes stored in SQL and transferred with FactoryTalk components or scripts |

Recommended pattern: the HMI edits a staging structure, and the controller validates ranges before copying the staging structure to the active recipe under a handshake. Do not let the HMI write directly to values that drive the process without validation.

### Development Workflow

```mermaid
flowchart TD
    A["1. Define interface: UDTs, AOIs, interface tags in Logix Designer"] --> B["2. Set External Access and alarm definitions"]
    B --> C["3. Create FactoryTalk View application: ME or SE"]
    C --> D["4. Configure communication: shortcuts, data server, drivers"]
    D --> E["5. Build displays, global objects, faceplates, parameter files"]
    E --> F["6. Configure alarms, security, data logs, trends"]
    F --> G["7. Test against Logix Emulate or a test controller"]
    G --> H{"Issues found?"}
    H -->|"Yes"| E
    H -->|"No"| I["8. Deploy to terminal or server, set startup and runtime options"]
    I --> J["9. Commission, train operators, back up"]
```

#### Deployment Steps for ME (PanelView Plus)

1. In FactoryTalk View Studio, create the application and set the **Runtime Application** and startup display under **System > Startup**.
2. Configure **Communication Setup** with the driver, IP, and shortcuts.
3. Use **Application > Create Runtime Application** to produce the `.mer` file.
4. Transfer the `.mer` file to the terminal using the **Transfer Utility**, an SD card, or a USB drive, and load it in **ME Station**.
5. Configure the terminal's IP address, time zone and clock, and startup behavior (application to run and delay).
6. Test communication, then test each critical function in the field.

#### Deployment Steps for SE

1. Create a **Network Application** (or Local Application) and add an **HMI Server** and **Data Server** (FactoryTalk Linx).
2. Add areas and shortcuts to controllers.
3. Build displays and configure alarms, security, and data logs.
4. Create a **Client file** (`.cli`) that defines the displays and servers a client will open at startup.
5. Deploy the client file to operator PCs, and confirm FactoryTalk Directory access.
6. Configure **redundancy** where required, and test failover.

### Performance and Sizing

| Factor | Guidance |
| --- | --- |
| **Tag subscriptions per display** | Keep the number of live tags per display moderate; large displays can slow call-up |
| **Update rates** | Use the default scan class unless a faster rate is required; faster rates increase load on the controller and network |
| **Controller communication load** | HMI reads consume controller connections and time-slice; check connection usage and the system overhead time slice |
| **Array and structure reads** | Read structures where possible to reduce the number of CIP requests; FactoryTalk Linx optimizes requests by grouping tags |
| **Historical logging volume** | Match the logging interval to the process dynamics |
| **Server resources** | Size CPU, memory, and disk to the number of clients, tags, and alarms |

Performance figures depend on hardware, software version, and tag counts; test under realistic load rather than relying on generic limits.

### Version and Compatibility Management

| Item | Practice |
| --- | --- |
| **View Studio and runtime versions** | ME runtime, View Studio, and FactoryTalk Services versions should be compatible; an application built in a newer version may not run on an older runtime |
| **PanelView Plus firmware** | Match terminal firmware to the ME version used for the application |
| **Logix Designer version** | Verify compatibility of FactoryTalk Linx and View with the controller firmware and Logix Designer version |
| **Windows and SQL versions** | SE servers depend on supported operating system and database versions |
| **Migration** | FactoryTalk View ME and SE applications can be upgraded through **Application Manager** or by opening in a newer Studio; back up before migrating and test in a copy |
| **Legacy HMI conversion** | PanelBuilder32 and RSView32 projects can be converted with migration tools, and the result needs manual review |

Consult the PCDC compatibility matrix for the specific combination in use.

### Common Problems and Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Tags display as `#COM` or invalid | Wrong shortcut path, offline controller, or a network problem | Verify the shortcut, ping the controller, and check the communication path and firewall |
| Tag not found | Renamed or deleted controller tag, or External Access set to None | Re-browse the tag, and check the External Access setting and program-scope prefix |
| Writes have no effect | Tag is Read Only or Constant, or the logic overwrites the value each scan | Check External Access, review the logic, and verify the security permissions |
| Displays slow to open | Too many tags or objects, or slow communication | Reduce the object count, use parameterized displays, and check the controller load |
| Alarm times do not match between systems | Unsynchronized clocks | Use NTP or CIP Sync and align time zone settings |
| Terminal cannot load the application | Version mismatch or insufficient memory | Check the ME version and terminal firmware, and free memory |
| Redundant server does not fail over | Misconfiguration of the redundancy pair or network | Check the redundancy configuration and the network path, and test in a controlled window |
| Duplicate or stuck commands | HMI holds a command value | Use momentary commands and controller-side handshake resets |
| Client cannot connect to the server | FactoryTalk Directory or DNS problems, or a firewall block | Verify name resolution, the directory location, and the firewall rules |
| Unauthorized changes to setpoints | Weak security configuration | Apply FactoryTalk Security with role-based permissions, and enable auditing |

### Best Practices

- Design the **controller interface** (UDTs, AOIs, interface tags) before building displays.
- Use **direct references** to Logix tags where possible to avoid duplicated tag definitions.
- Standardize on **faceplates and global objects** driven by parameters or Add-On Graphics.
- Set **External Access** to the minimum required and validate HMI writes in the controller.
- Use **controller-based alarms** for sequence-of-events accuracy where the platform supports them, and rationalize alarms per ISA-18.2.
- Synchronize time across controllers, servers, and clients.
- Apply **FactoryTalk Security** with least-privilege roles, and enable auditing where required.
- Keep the **FactoryTalk View, FactoryTalk Linx, Logix Designer, controller firmware, and terminal firmware** versions documented and compatible.
- Test with **Logix Emulate** or a bench controller before commissioning.
- Back up HMI applications, client files, and FactoryTalk Directory configuration together with controller projects.
- Follow a **display style guide** (for example, ISA-101 principles) for consistent operator experience.

### Summary

**Conclusion**

FactoryTalk View integrates HMI and SCADA functionality with Logix controllers through FactoryTalk Linx (or RSLinx Enterprise), shortcuts, and direct tag references, with ME serving machine-level PanelView Plus terminals and SE serving plant-wide client/server systems. Successful integration begins with a well-structured controller interface built from UDTs, AOIs, and interface tags with limited External Access, continues with parameterized displays and reusable faceplates, and relies on carefully chosen alarm architecture, FactoryTalk Security, time synchronization, and version management. Validation of operator inputs in the controller, handshake patterns for multi-value writes, and realistic load testing keep the HMI a reliable window into the control system rather than a source of hidden logic.

**Related Topics**

- FactoryTalk Linx and RSLinx Enterprise configuration
- FactoryTalk Alarms and Events: device-based and tag-based alarms
- Logix ALMD and ALMA alarm instructions
- Add-On Graphics and Add-On Instruction faceplate design
- FactoryTalk Security policies and role-based access
- PanelView Plus, PanelView 800, and PanelView 5000 differences
- Recipe management patterns between HMI and controller
- FactoryTalk View SE redundancy and multi-server architectures
- FactoryTalk Historian and data logging strategies
- ISA-101 HMI design and ISA-18.2 alarm management
- Time synchronization with NTP and CIP Sync
- Migrating RSView32 and PanelBuilder32 applications to FactoryTalk View