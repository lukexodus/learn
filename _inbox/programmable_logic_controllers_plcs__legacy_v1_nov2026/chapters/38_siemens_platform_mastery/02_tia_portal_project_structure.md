## TIA Portal Project Structure


### Overview

The **Totally Integrated Automation Portal (TIA Portal)** is Siemens' engineering framework. It combines STEP 7 (PLC programming), WinCC (HMI and SCADA), drive engineering (e.g., SINAMICS Startdrive), safety engineering, and network configuration in one environment. All of this is stored in a single **project** that holds the devices, programs, tags, visualization, shared libraries, and settings of an automation solution. Understanding how that project is organized helps with navigation, standardization, teamwork, backup, and troubleshooting.

Key ideas:

- A project is a **hierarchical object tree** (the *project tree*) with devices, their editors, and project-wide resources.
- The user interface has two views: **Portal view** (task-oriented) and **Project view** (object-oriented).
- Projects are **version-specific**. A project created in a given TIA Portal version carries that version's file extension (e.g., `.ap20`, `.ap21`) and is normally opened in the same or a newer version, after an upgrade prompt.
- A third-party file-extension catalog lists `.AP21` as a TIA Portal version 21 file that can be opened with TIA Portal V21 or later. That catalog classifies it as a project archive, whereas Siemens' usual convention is `.apXX` for the project file and `.zapXX` for archives. [Unverified: confirm the V21 extensions in the product documentation.] [fileinfo](https://fileinfo.com/extension/ap21)

Behavior, menu names, and node availability vary by TIA Portal version, installed options (e.g., Safety, Startdrive, WinCC Unified), and device type.

### Portal View and Project View

#### Portal View

The Portal view guides the user through tasks without requiring knowledge of the tree. Its main portals are:

- **Start**: open, create, upgrade, and close projects, and view installed software.
- **Devices and networks**: add devices and configure hardware and networks.
- **PLC programming**: create and open blocks.
- **Motion and technology**: configure technology objects (axes, counters, PID).
- **Visualization**: HMI screens and tags.
- **Online and diagnostics**: accessible devices, diagnostics, and firmware tasks.

A link switches to the Project view, and the currently open project is shown in the footer.

#### Project View

The Project view is the main working environment, with these areas:

| Area | Function |
| --- | --- |
| Menu bar and toolbar | Project operations, compile, download, go online, and simulation controls |
| Project tree | The hierarchical structure of the project (primary navigation) |
| Details view | Shows details of the object selected in the tree (e.g., tags of a table) |
| Work area | Editors: device view, network view, block editors, tag tables, HMI screens |
| Inspector window | Properties, Info, and Diagnostics tabs for the selected object |
| Task cards | Hardware catalog, Online tools, Tasks, Libraries, Instructions, and Add-ins |
| Editor bar | Lists open editors for quick switching, plus the Portal view link |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 500" width="860" height="500" role="img" aria-label="TIA Portal project view layout">
<title>(svg_diagram) TIA Portal Project View Layout</title>
<rect width="860" height="500" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">(svg_diagram) TIA Portal Project View Layout</text>
<rect x="20" y="45" width="820" height="40" rx="4" fill="#eceff1" stroke="#546e7a" stroke-width="2" />
<text x="430" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Menu bar and toolbar (Project, Edit, Online, Options, Compile, Download, Go online)</text>
<rect x="20" y="95" width="190" height="250" rx="4" fill="#e3f1fb" stroke="#1f6fb2" stroke-width="2" />
<text x="115" y="117" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Project tree</text>
<text x="34" y="142" font-family="Arial, sans-serif" font-size="12" fill="#111111">Add new device</text>
<text x="34" y="162" font-family="Arial, sans-serif" font-size="12" fill="#111111">Devices and networks</text>
<text x="34" y="182" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC_1 [CPU]</text>
<text x="34" y="202" font-family="Arial, sans-serif" font-size="12" fill="#111111">HMI_1 [HMI device]</text>
<text x="34" y="222" font-family="Arial, sans-serif" font-size="12" fill="#111111">Ungrouped devices</text>
<text x="34" y="242" font-family="Arial, sans-serif" font-size="12" fill="#111111">Security settings</text>
<text x="34" y="262" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cross-device functions</text>
<text x="34" y="282" font-family="Arial, sans-serif" font-size="12" fill="#111111">Common data</text>
<text x="34" y="302" font-family="Arial, sans-serif" font-size="12" fill="#111111">Languages and resources</text>
<text x="34" y="322" font-family="Arial, sans-serif" font-size="12" fill="#111111">Online access</text>
<rect x="220" y="95" width="470" height="250" rx="4" fill="#fffde7" stroke="#f9a825" stroke-width="2" />
<text x="455" y="117" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Work area (editors)</text>
<text x="455" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device view / Network view / Topology view</text>
<text x="455" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Block editor (LAD, FBD, SCL, GRAPH, STL)</text>
<text x="455" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tag tables, data blocks, watch tables, HMI screens</text>
<rect x="700" y="95" width="140" height="250" rx="4" fill="#e6f6e6" stroke="#2e7d32" stroke-width="2" />
<text x="770" y="117" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Task cards</text>
<text x="770" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hardware catalog</text>
<text x="770" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Online tools</text>
<text x="770" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tasks</text>
<text x="770" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Libraries</text>
<text x="770" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Instructions</text>
<text x="770" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Add-ins</text>
<rect x="20" y="355" width="190" height="80" rx="4" fill="#f3e5f5" stroke="#7b1fa2" stroke-width="2" />
<text x="115" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Details view</text>
<text x="115" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Items of selected object</text>
<rect x="220" y="355" width="620" height="80" rx="4" fill="#ffebee" stroke="#c62828" stroke-width="2" />
<text x="530" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Inspector window</text>
<text x="530" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Properties | Info (compile results) | Diagnostics</text>
<rect x="20" y="445" width="820" height="32" rx="4" fill="#eceff1" stroke="#546e7a" stroke-width="2" />
<text x="430" y="466" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Editor bar: Portal view link | open editors (Device view, Main [OB1], PLC tags)</text>
</svg>

### Project Tree Hierarchy

The project tree is the backbone of the project. Its top level contains the project root and several project-wide nodes, and each device contributes its own subtree.

```mermaid
flowchart LR
    P["Project (.apXX)"] --> AD["Add new device"]
    P --> DN["Devices and networks"]
    P --> PLC["PLC device (e.g., PLC_1)"]
    P --> HMI["HMI device (e.g., HMI_1)"]
    P --> UG["Ungrouped devices"]
    P --> SEC["Security settings"]
    P --> XDF["Cross-device functions"]
    P --> CD["Common data"]
    P --> DOC["Documentation settings"]
    P --> LR["Languages and resources"]
    P --> VCI["Version control interface"]
    P --> OA["Online access"]
    P --> CR["Card Reader / USB memory"]
    PLC --> DC["Device configuration"]
    PLC --> OD["Online and diagnostics"]
    PLC --> PB["Program blocks"]
    PLC --> TO["Technology objects"]
    PLC --> ES["External source files"]
    PLC --> TAG["PLC tags"]
    PLC --> UDT["PLC data types"]
    PLC --> WF["Watch and force tables"]
    PLC --> OB["Online backups"]
    PLC --> TR["Traces"]
    PLC --> OPC["OPC UA communication"]
    PLC --> PI["Program info"]
    PLC --> AL["PLC alarm text lists"]
    PLC --> LM["Local modules"]
```

#### Project-Level Nodes

| Node | Purpose |
| --- | --- |
| Add new device | Opens a dialog to insert a PLC, HMI, drive, PC station, or other device from the hardware catalog |
| Devices and networks | Opens the editor with the topology view, network view, and device view |
| Device nodes | One subtree per configured device (PLC, HMI, drive, I/O station, etc.) |
| Ungrouped devices | Devices that are not assigned to a device group (a filing aid, with no effect on function) |
| Security settings | Project security (users, roles, certificates, protection options), depending on the TIA Portal version |
| Cross-device functions | Project-wide functions that span several devices (content depends on installed options) [Unverified: exact contents per version] |
| Common data | Shared resources usable by multiple devices, e.g., alarm classes, scripts, text and graphic lists |
| Documentation settings | Print layouts and frame templates for project documentation |
| Languages and resources | Project languages, project texts (multilingual), and project graphics |
| Version control interface | Interface to external version control (such as Git) when the add-on is installed |
| Online access | Network adapters and accessible devices on the connected networks |
| Card Reader / USB memory | Access to memory cards and USB storage connected to the programming device |

#### PLC Device Subtree

| Node | Contents |
| --- | --- |
| Device configuration | Opens the device view with the rack, slots, and modules |
| Online and diagnostics | Online access to CPU functions: diagnostics buffer, time of day, firmware update, reset to factory settings |
| Program blocks | Organization blocks (OB), function blocks (FB), functions (FC), data blocks (DB), and system blocks |
| Technology objects | Motion axes, counters, PID loops, and other configured objects |
| External source files | Text-based SCL or STL sources, from which blocks can be generated |
| PLC tags | Tag tables (inputs, outputs, bit memory, user constants, system constants) |
| PLC data types | User-defined data types (UDTs) |
| Watch and force tables | Online monitoring, modifying, and forcing of variables |
| Online backups | Complete snapshots of the CPU uploaded from the device |
| Traces | Recording and analysis of tag values over time |
| OPC UA communication | OPC UA server and client configuration (where supported and licensed) |
| Program info | Call structure, dependency structure, assignment list, and resource usage |
| PLC alarm text lists | Text lists for alarm and message texts |
| Local modules | Modules that sit in the central rack (appears in newer versions) |

### Device and Network Configuration

The **Devices and networks** editor has three views:

1. **Topology view**: define physical port-to-port PROFINET connections, enabling topology-based device replacement and neighbor detection.
2. **Network view**: place devices, create logical network connections (PROFINET, PROFIBUS), assign IO devices to an IO controller, and configure connections (S7, HMI, etc.). Sub-views include network overview, connections, and I/O communication.
3. **Device view**: shows the rack and slots of one device. Modules are dragged from the **Hardware catalog** (a task card) into slots, and their properties (addresses, parameters, diagnostics, I/O tags, system constants) are set in the Inspector window.

**Hardware identifiers (HW IDs)** are numbers assigned to every module, interface, and submodule. **System constants** give them symbolic names, which are used by instructions that need a hardware reference (e.g., diagnostics instructions, `LADDR` parameters).

**Support packages**: new device types are added to the hardware catalog through hardware support packages (HSP), and third-party PROFINET and PROFIBUS devices are added by importing GSD files under **Options**. Devices from a catalog are identified by article number and firmware version, which must match the physical device.

### PLC Software Structure

#### Program Blocks

| Block | Role |
| --- | --- |
| Organization block (OB) | Interface between the operating system and the user program. OB1 (Main) is the cyclic program. Others handle events, e.g., startup (OB100), cyclic interrupt (OB30–OB38 range), hardware interrupt (OB40 range), time error (OB80), diagnostic interrupt (OB82), rack or station failure (OB86), programming error (OB121), and I/O access error (OB122). Available OBs depend on the CPU. |
| Function block (FB) | Reusable code with memory. Each call is assigned an instance data block, or the FB is called as a multi-instance inside another FB. |
| Function (FC) | Reusable code without memory; data is passed through parameters or temporary variables. |
| Data block (DB) | Global DB (shared data) or instance DB (data of an FB instance). |
| System blocks | Blocks provided by the system (e.g., system function blocks) |

Block properties include the programming language (LAD, FBD, SCL, STL, GRAPH, depending on the CPU), block number, title, version, family, know-how protection, and **optimized block access**. Optimized access stores data symbolically without fixed offsets. Standard (non-optimized) access preserves absolute addressing, which can matter for legacy systems or third-party access.

#### Organizing Program Blocks in Folders

Blocks can be grouped into folders in the project tree. The grouping is organizational only and does not change execution.

```plaintext
Program blocks
├─ Main [OB1]
├─ 00_System
│  ├─ Startup [OB100]
│  └─ DiagnosticInterrupt [OB82]
├─ 10_Machine
│  ├─ FB_Conveyor
│  ├─ FB_Motor
│  └─ DB_Conveyor_01 (instance)
├─ 20_Types
│  └─ UDT_Motor
└─ 90_Common
   └─ FC_Scaling
```

#### PLC Tags and Data Types

- A **tag table** holds PLC tags, each with a name, data type, and absolute address (e.g., `%I0.0`, `%Q0.0`, `%M0.0`). The **default tag table** exists in every PLC and contains I/O and bit-memory tags created in the project. Additional tag tables help group tags by function.
- Each tag can set attributes such as **retain** and the accessibility flags for HMI and OPC UA (visible, accessible, and writable).
- **User constants** and **system constants** are listed in tag tables for symbolic use in the program.
- **PLC data types (UDTs)** define reusable structures. Updating a UDT and recompiling propagates the change to every block that uses it, which makes UDTs the foundation for standardized data structures.

#### External Source Files

External source files hold SCL or STL text that can be generated into blocks, and blocks can in turn be generated into text. This supports source-code review and import or export workflows.

**Example**

A UDT, a data block, and a function written as SCL source (generated blocks appear in the project tree after compilation):

```scl
TYPE "UDT_Motor"
VERSION : 0.1
   STRUCT
      Cmd_Start   : Bool;
      Cmd_Stop    : Bool;
      Sts_Running : Bool;
      Sts_Fault   : Bool;
      Speed_SP    : Real;
   END_STRUCT;
END_TYPE

DATA_BLOCK "DB_Motors"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
NON_RETAIN
   VAR
      Motor : Array[1..4] of "UDT_Motor";
   END_VAR
BEGIN
END_DATA_BLOCK

FUNCTION "FC_Motors" : Void
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
   VAR_TEMP
      i : Int;
   END_VAR
BEGIN
   FOR #i := 1 TO 4 DO
      "DB_Motors".Motor[#i].Sts_Running :=
         ("DB_Motors".Motor[#i].Cmd_Start OR "DB_Motors".Motor[#i].Sts_Running)
         AND NOT "DB_Motors".Motor[#i].Cmd_Stop
         AND NOT "DB_Motors".Motor[#i].Sts_Fault;
   END_FOR;
END_FUNCTION
```

Source syntax details, attribute names, and permitted constructs can vary with the CPU type and TIA Portal version.

#### Program Info and Cross-References

- **Cross-references** show where a tag or block is used (read, write, or call).
- **Call structure** shows which blocks call which.
- **Dependency structure** shows which blocks depend on others.
- **Assignment list** shows I/O, bit memory, timers, and counters in use.
- **Resources** shows memory usage of the device.

These help find unused or conflicting addresses before commissioning.

### HMI and Other Devices

HMI devices (e.g., Comfort Panels, Unified panels, and PC runtimes) are inserted as separate devices in the same project. A typical HMI subtree includes device configuration, runtime settings, screens, screen management, HMI tags, HMI alarms, scripts, scheduled tasks, cycles, text and graphic lists, and user administration. An **integrated connection** between an HMI and a PLC in the network view lets HMI tags reference PLC tags directly, so that symbolic changes in the PLC are detected and updated in the HMI. Drives, PC stations, and other supported devices follow the same pattern: each contributes a device subtree and participates in the network view.

### Libraries

TIA Portal provides two library types, both opened in the **Libraries** task card:

| Library | Scope | Notes |
| --- | --- | --- |
| Project library | Stored inside the project | Convenient for project-specific standards |
| Global library | Stored as a separate file (`.alXX`) | Shared across projects and users |

Library content comes in two forms:

- **Types** (e.g., block types, UDT types, HMI faceplate types) are **versioned**. When a type is updated, instances in the project can be updated to the new version, which supports a controlled standardization process.
- **Master copies** are unversioned templates that are copied into the project and then become independent.

### Project Lifecycle Operations

| Operation | Menu location | Purpose |
| --- | --- | --- |
| Save / Save as | Project menu | Saves the project; "Save as" creates a copy under a new name |
| Archive | Project > Archive | Packs the project into one compressed archive file (`.zapXX`) for transport or backup. The option to discard restorable data reduces file size. |
| Retrieve | Project > Retrieve | Unpacks an archive to a chosen folder |
| Upgrade | Prompted when opening an older project | Converts the project to the current TIA Portal version (generally one-way) |
| Compare | Tools > Compare | Offline-offline, offline-online, or project-to-project comparison of blocks and hardware |
| Compile | Toolbar or context menu | Hardware (configuration) and software (blocks) compile; results appear in the Inspector window under Info |
| Download | Toolbar or context menu | Loads hardware and software to the device |

Notes:

- Downgrading a project to an older TIA Portal version is limited and version-dependent. [Unverified: confirm per version in the product documentation.]
- Several TIA Portal versions can be installed side by side on one engineering station, but each project must be opened in the version it requires or a later one.
- Copying the project folder is not a supported backup method. Use Archive.

**Output**

Compiling a consistent project typically ends with a summary in the Inspector window (Info > Compile tab):

```plaintext
Compiling finished (errors: 0; warnings: 0)
```

Blocks that are inconsistent, or that use instructions unsupported by the selected CPU firmware, are marked in the project tree, and the compile messages link directly to the affected objects.

### Project Folder and File Structure on Disk

A TIA Portal project consists of a project file named `<ProjectName>.apXX` (where `XX` is the TIA Portal version number) and a project folder with internal subfolders. Typical content includes folders for internal project data, system files, logs, cross-reference data, additional files, and user files. [Unverified: exact subfolder names vary by version.]

Best handling rules:

- Treat the project folder as a unit and do not edit, move, or delete internal files manually.
- Keep projects on a **local drive** with a short path, and avoid network shares while editing.
- Exchange projects as archives, not as loose folders.

Related file types:

| Extension | Content |
| --- | --- |
| `.apXX` | TIA Portal project file (version-specific) |
| `.zapXX` | TIA Portal project archive (version-specific) |
| `.alXX` | Global library (version-specific) |
| `.scl`, `.awl` | SCL and STL source files |
| `.xml` | SimaticML export or import (blocks, tags) |
| `.aml` | AutomationML export (devices, topology) |
| `.xml` (GSDML) | PROFINET device description (GSD) files |

### Multiuser Engineering and Version Control

- **Multiuser engineering**: several engineers work simultaneously on one project. A server project holds the master data, and each engineer works in a local session, with locking of edited objects and synchronization with the server.
- **Version control interface (VCI)**: an add-on that exports project objects to a workspace folder in a text-friendly form, so that Git or another version control tool can track and merge changes.
- **TIA Portal Openness**: an API for scripting repetitive engineering tasks (for example, mass generation of devices, blocks, or tags). It is a separate option with its own installation requirements.

### Naming and Organization Best Practices

| Area | Recommendation |
| --- | --- |
| Project name | Include the plant, machine, and a revision indicator. Avoid special characters and very long names. |
| Device names | Use unique, descriptive names (e.g., `PLC_Line1`, `ET200SP_Station3`). IO device names double as PROFINET device names, so follow DNS-compatible naming rules. |
| Block names | Use prefixes (`FB_`, `FC_`, `DB_`, `UDT_`) and numbering ranges by function group. |
| Tag names | Use a consistent scheme (area, equipment, signal) and add comments to tags. |
| Folders | Group blocks and tag tables by function or machine section. |
| Libraries | Put reusable code in libraries as versioned types. |
| Comments | Fill in block titles, network comments, and tag comments, using project languages for multilingual teams. |
| Backups | Archive at milestones and before each download to production. Also keep online backups of the running CPU. |

### Typical Project Creation Workflow

1. In the Portal view, choose **Create new project**, enter name, path, author, and comment.
2. Switch to the Project view and use **Add new device** to insert the CPU by article number and firmware version.
3. Open **Devices and networks**. Add I/O stations and an HMI, then draw the network connections and assign IO devices.
4. Configure module addresses, IP address, and parameters in the Device view and Inspector window.
5. Create tag tables and UDTs, then create program blocks and call them from OB1.
6. Add technology objects, library types, or HMI screens as the design requires.
7. Compile hardware and software and resolve all errors and meaningful warnings.
8. Download to the device (or to PLCSIM or PLCSIM Advanced for simulation), then go online to monitor and diagnose.
9. Compare, document, and archive the finished state.

### Common Pitfalls

- **Firmware mismatch**: choosing a CPU firmware in the project that differs from the real device can limit instructions or cause download errors.
- **Upgrading without backup**: always archive before opening a project in a newer version.
- **Using the wrong version**: an older TIA Portal version cannot open a newer project.
- **Editing the project folder manually**: this can corrupt the project.
- **Missing support packages or GSD files**: devices may not appear in the hardware catalog until the packages are installed.
- **Duplicate PROFINET names or IPs**: devices do not join the IO system or cause communication faults.
- **Large single blocks and no folders**: these make long-term maintenance and review difficult.
- **No libraries**: copy-and-paste code diverges across machines.
- **Ignoring inconsistencies**: unresolved inconsistent blocks can block downloads or cause runtime surprises.

**Key Points**

- The Portal view is task-oriented. The Project view is the object-oriented working environment, with the project tree as the primary navigation structure.
- The project tree combines project-wide nodes (devices and networks, security, common data, languages, libraries) with a subtree per device.
- A PLC subtree is organized around device configuration, program blocks, tag tables, data types, technology objects, and diagnostic tools.
- The Devices and networks editor uses topology, network, and device views to define physical and logical structure.
- Libraries (types versus master copies) enable standardization and controlled reuse.
- Projects and archives are version-specific. Archive for transport, upgrade deliberately, and keep the project folder untouched.
- Use consistent naming, folder grouping, and documentation for maintainable projects.

**Conclusion**

A well-understood TIA Portal project structure turns the environment from a collection of editors into a predictable workspace. Knowing where devices, blocks, tags, libraries, and settings live makes it easier to build standardized projects, collaborate, archive and migrate safely, and diagnose problems quickly.

**Related Topics**

- Hardware catalog, GSD files, and support packages
- PLC tag tables, UDTs, and symbolic addressing
- Organization blocks and program execution model
- Block types: OB, FB, FC, DB, and instance data
- Libraries, versioned types, and master copies
- Online and diagnostics, accessible devices, and online backups
- Compare editor, cross-references, and program info
- Multiuser engineering and the version control interface
- TIA Portal Openness scripting
- PLCSIM and PLCSIM Advanced simulation
- Security settings, project protection, and know-how protection