## CODESYS Device Ecosystem


### Overview

The **CODESYS Device Ecosystem** is the collection of hardware vendors, runtime ports, device description files, libraries, licensing mechanisms, and online services that allow one engineering tool, the **CODESYS Development System**, to program controllers from many manufacturers. A single CODESYS project can target an industrial PC, an embedded Linux board, a vendor-branded PLC, a drive with an integrated controller, or a remote I/O coupler, provided a suitable runtime and device description exist for that target.

Terminology refresher:

- The **CODESYS Development System** is the PC-based IDE used to write, compile, download, and debug IEC 61131-3 applications.
- The **CODESYS Runtime System** (the "CODESYS Control" family) is the software component on the target that executes the compiled application.
- A **device description file** is an XML-based file that tells the IDE what a device offers (interfaces, I/O, parameters, supported features).

The ecosystem is built on a division of responsibilities:

| Party | Responsibility |
| --- | --- |
| **CODESYS Group** | Develops the IDE, the runtime source and toolkit, standard libraries, and add-on products. |
| **Device manufacturers (OEMs)** | Port the runtime to their hardware, provide device descriptions, drivers, libraries, and licensing, and support their customers. |
| **Third-party developers** | Provide libraries, add-ons, fieldbus stacks, and application packages. |
| **System integrators and end users** | Select devices, install packages, and program and commission applications. |

**Key Points**

- The ecosystem is **vendor-neutral at the engineering level** but **vendor-specific at the runtime level**. Features, limits, licensing, and support depend on the manufacturer's runtime port.
- Compatibility is governed by **device descriptions** and **library versions**, not by the IDE alone.
- Because many vendors ship customized runtimes, behavior of the same project can differ between devices. [Inference: differences typically appear in timing, I/O handling, retain memory, and available libraries.]

### Ecosystem Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 520" width="860" height="520" role="img" aria-labelledby="eco1">
<title id="eco1">CODESYS Device Ecosystem Map (svg_diagram)</title>
<rect x="0" y="0" width="860" height="520" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">CODESYS Device Ecosystem Map (svg_diagram)</text>
<rect x="300" y="50" width="260" height="70" rx="10" fill="#eef4fb" stroke="#1f4e8c" stroke-width="2" />
<text x="430" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">CODESYS Development System</text>
<text x="430" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IDE, Package Manager, Gateway</text>
<rect x="20" y="170" width="190" height="80" rx="8" fill="#fff4dc" stroke="#9a6a00" stroke-width="2" />
<text x="115" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Device Repository</text>
<text x="115" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Device description files</text>
<text x="115" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(XML, per vendor)</text>
<rect x="240" y="170" width="190" height="80" rx="8" fill="#fff4dc" stroke="#9a6a00" stroke-width="2" />
<text x="335" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Library Repository</text>
<text x="335" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">IEC, motion, fieldbus,</text>
<text x="335" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">vendor libraries</text>
<rect x="460" y="170" width="190" height="80" rx="8" fill="#fff4dc" stroke="#9a6a00" stroke-width="2" />
<text x="555" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">CODESYS Store</text>
<text x="555" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Add-ons, packages,</text>
<text x="555" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">licenses</text>
<rect x="680" y="170" width="160" height="80" rx="8" fill="#f3e8fb" stroke="#6b2d8c" stroke-width="2" />
<text x="760" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Automation Server</text>
<text x="760" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fleet and remote</text>
<text x="760" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">management services</text>
<rect x="20" y="320" width="150" height="80" rx="8" fill="#e9f6ec" stroke="#1e7a3c" stroke-width="2" />
<text x="95" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">PLCs and PACs</text>
<text x="95" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vendor-branded</text>
<text x="95" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CODESYS runtime</text>
<rect x="190" y="320" width="150" height="80" rx="8" fill="#e9f6ec" stroke="#1e7a3c" stroke-width="2" />
<text x="265" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Industrial PCs</text>
<text x="265" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Win, RTE, Linux</text>
<text x="265" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">soft PLC runtimes</text>
<rect x="360" y="320" width="150" height="80" rx="8" fill="#e9f6ec" stroke="#1e7a3c" stroke-width="2" />
<text x="435" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Embedded boards</text>
<text x="435" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Raspberry Pi, ARM,</text>
<text x="435" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SoC modules</text>
<rect x="530" y="320" width="150" height="80" rx="8" fill="#e9f6ec" stroke="#1e7a3c" stroke-width="2" />
<text x="605" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Drives and motion</text>
<text x="605" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Servo and inverter</text>
<text x="605" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">integrated PLCs</text>
<rect x="700" y="320" width="140" height="80" rx="8" fill="#e9f6ec" stroke="#1e7a3c" stroke-width="2" />
<text x="770" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Remote I/O</text>
<text x="770" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Couplers, modules,</text>
<text x="770" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">safety I/O</text>
<line x1="430" y1="120" x2="115" y2="168" stroke="#333333" stroke-width="1.5" />
<line x1="430" y1="120" x2="335" y2="168" stroke="#333333" stroke-width="1.5" />
<line x1="430" y1="120" x2="555" y2="168" stroke="#333333" stroke-width="1.5" />
<line x1="430" y1="120" x2="760" y2="168" stroke="#333333" stroke-width="1.5" />
<line x1="335" y1="250" x2="95" y2="318" stroke="#333333" stroke-width="1.5" />
<line x1="335" y1="250" x2="265" y2="318" stroke="#333333" stroke-width="1.5" />
<line x1="335" y1="250" x2="435" y2="318" stroke="#333333" stroke-width="1.5" />
<line x1="335" y1="250" x2="605" y2="318" stroke="#333333" stroke-width="1.5" />
<line x1="335" y1="250" x2="770" y2="318" stroke="#333333" stroke-width="1.5" />
<rect x="20" y="440" width="820" height="56" rx="8" fill="#fdecea" stroke="#a12622" stroke-width="2" />
<text x="430" y="464" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fieldbuses and networks: EtherCAT, PROFINET, EtherNet/IP, Modbus, CANopen, OPC UA</text>
<text x="430" y="482" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sensors, actuators, drives, instruments, and enterprise systems</text>
<line x1="95" y1="400" x2="95" y2="438" stroke="#333333" stroke-width="1.5" />
<line x1="265" y1="400" x2="265" y2="438" stroke="#333333" stroke-width="1.5" />
<line x1="435" y1="400" x2="435" y2="438" stroke="#333333" stroke-width="1.5" />
<line x1="605" y1="400" x2="605" y2="438" stroke="#333333" stroke-width="1.5" />
<line x1="770" y1="400" x2="770" y2="438" stroke="#333333" stroke-width="1.5" />
</svg>

### Device Categories

| Category | Typical examples | Characteristics |
| --- | --- | --- |
| **Compact and modular PLCs** | Vendor-branded controllers with a CODESYS runtime | Fixed or expandable I/O, vendor-specific firmware and tooling extensions. |
| **Industrial PCs and soft PLCs** | x86 or ARM IPCs running Windows or Linux | Flexible resources, large memory, rich networking, determinism depends on OS configuration. |
| **Embedded and single-board computers** | Raspberry Pi, SoC modules, custom boards | Low cost, good for prototyping and OEM products, real-time behavior depends on the Linux kernel setup. |
| **Drives and motion controllers** | Servo drives and inverters with integrated PLC | Tight coupling of logic and motion, often using SoftMotion or vendor motion libraries. |
| **HMI-PLC combinations** | Operator panels with a built-in runtime | Combine target visualization and control on one device. |
| **Remote I/O and fieldbus couplers** | EtherCAT, PROFINET, Modbus, CANopen I/O | Usually controlled by a CODESYS master. Some include a CODESYS runtime as a local controller. |
| **Safety controllers** | Devices with a CODESYS Safety runtime | Certified safety functions programmed with a dedicated safety add-on. [Inference: availability and certification scope depend on the device and vendor.] |
| **Edge and gateway devices** | Linux-based edge gateways with a CODESYS runtime | Combine control with protocol conversion, data logging, and cloud connectivity. |

[Inference: the device categories above are representative. Specific products and brands change over time, so verify support in the vendor catalog.]

### Device Description Files

A **device description** is the contract between a device and the IDE. It is an XML document (commonly with the extension `.devdesc.xml`) distributed alone or inside a package.

A device description typically defines:

| Element | Purpose |
| --- | --- |
| **Device identification** | Vendor ID, device type, device ID, and version. These three values uniquely identify a device. |
| **Connectors** | Interfaces such as Ethernet, CAN, serial, or the slot connectors for I/O modules. |
| **Parameters** | Configurable settings shown in the device editor. |
| **I/O channels** | Input and output channels with data types, used in the I/O Mapping tab. |
| **Required libraries** | Libraries and placeholder versions that must be linked into the application. |
| **Supported features** | Capabilities such as online change, retain handling, or specific task types. |
| **Communication settings** | Defaults and options for the connection between IDE and runtime. |

Device identification is based on a triplet:

$$\text{Device ID} = (\text{VendorID},\ \text{DeviceType},\ \text{DeviceID})$$

plus a **version** string. Two descriptions with the same triplet but different versions can coexist in the repository, and the project stores which version it uses.

#### Related Description Formats

| Format | Used for |
| --- | --- |
| **Device description (XML)** | CODESYS devices, including runtimes and many I/O devices. |
| **ESI (EtherCAT Slave Information, XML)** | EtherCAT slave devices. |
| **GSDML** | PROFINET devices. |
| **EDS (Electronic Data Sheet)** | EtherNet/IP and CANopen devices. |
| **GSD** | PROFIBUS devices. |

CODESYS imports these third-party description formats into the Device Repository so the corresponding devices can be added under the matching master or scanner.

#### Installing Device Descriptions

1. Open **Tools > Device Repository** in the IDE.
2. Select **Install** and choose the description file (for example a `.devdesc.xml`, `.xml`, `.gsdml`, `.eds`, or a package such as `.package`).
3. Confirm the installation. The device appears in the **Add Device** dialog under its vendor group.
4. Alternatively, install a vendor-supplied `.package` file through the **Package Manager**, which also installs libraries and runtime plug-ins.

**Key Points**

- A project that uses a device whose description is missing will show the device as unknown. Install the required description before opening or building the project.
- When you archive a project with **Project Archive**, include device descriptions and libraries so a colleague can restore the same environment.

### Packages and the Package Manager

A **package** (`.package` file) bundles content needed for a device or feature:

- device descriptions,
- libraries,
- runtime plug-ins for the IDE (target-specific compiler and communication support),
- documentation and templates,
- optional installers for runtime software.

The **Package Manager** (**Tools > CODESYS Installer** or **Tools > Package Manager** depending on the version) installs, updates, and uninstalls packages. The **CODESYS Installer** is a separate application that manages entire IDE versions and associated add-ons. [Inference: menu names and layout differ between IDE versions.]

Typical installation flow for a new target:

```mermaid
flowchart TD
    A[Obtain vendor package or description] --> B[Install via Package Manager or Device Repository]
    B --> C[Restart IDE if prompted]
    C --> D[Create project and select device]
    D --> E[Install or verify libraries in Library Repository]
    E --> F[Configure communication settings to target]
    F --> G[Build, login, download]
    G --> H{Runtime licensed and compatible?}
    H -- No --> I[Resolve license or runtime version mismatch]
    I --> F
    H -- Yes --> J[Commission and create boot application]
```

### Runtime Variants and Portability

The runtime exists in several forms, shaped by the target platform.

| Runtime form | Description |
| --- | --- |
| **Soft PLC for PC (Windows)** | Runs as an application or service. Suitable for development, simulation, and non-critical timing. |
| **Soft PLC with real-time extension** | Adds a real-time layer to Windows for improved determinism. [Inference: requires compatible hardware and configuration.] |
| **Linux runtime (x86, ARM)** | Runs as a daemon on Linux. Determinism improves with a real-time kernel patch set such as PREEMPT_RT. |
| **Embedded RTOS ports** | Ported to real-time operating systems on microcontrollers and SoCs through the Runtime Toolkit. |
| **Bare-metal or custom ports** | Created by manufacturers for their own hardware. |
| **Simulation runtime** | Built into the IDE for logic testing without hardware. |

**Portability considerations**

A CODESYS application is portable at the source level between devices, but several factors restrict direct reuse:

| Factor | Why it matters |
| --- | --- |
| **Processor architecture** | The compiler generates native code per architecture (for example x86, ARM, PowerPC), so the application must be recompiled for each target. |
| **Device description and I/O** | I/O mapping and fieldbus configuration are bound to the device. |
| **Library availability** | A library required by the project may not be offered for the new target. |
| **Runtime features** | Retain memory, task limits, online change support, and memory sizes differ. |
| **Timing and performance** | Cycle times that work on one target may fail on another. |
| **Vendor extensions** | Proprietary function blocks and system libraries are not portable. |

Changing a project's target device in the IDE is done with **Update Device** (right-click the device in the device tree). This replaces the device with another description, and the user typically needs to repair library references and I/O mappings afterward.

### Compatibility Matrix Concepts

Compatibility between IDE, runtime, and libraries involves three version axes.

| Axis | Examples of conflicts |
| --- | --- |
| **IDE version** (V3.5 SPx) | A project saved with a newer IDE may not open in an older one. |
| **Runtime version** | An application compiled against a newer compiler version may not run on an older runtime. |
| **Library version** | A project may require a library version that the device's runtime does not support. |

A practical compatibility check can be expressed as a condition on the compiler version $v_{c}$ used for the application and the range supported by the runtime:

$$v_{min} \le v_{c} \le v_{max}$$

If $v_{c}$ is outside the range, the download may be rejected or the application may behave incorrectly. [Inference: the exact rules for compiler-runtime compatibility are defined by the runtime and the CODESYS release policy, and are documented per release.]

**Best practices for version control of the environment**

- Record the IDE version, compiler version, runtime version, and library versions in project documentation.
- Prefer fixed library versions in production and placeholders in development.
- Keep a **reference engineering PC image** or container for long-lived machines so projects can be reopened years later.

### Fieldbus and Protocol Ecosystem

Fieldbus stacks are provided as device descriptions, libraries, and runtime components. Support depends on the target.

| Protocol | Typical CODESYS role | Description file |
| --- | --- | --- |
| **EtherCAT** | Master | ESI for slaves |
| **PROFINET** | Controller (IO controller) and device (IO device) | GSDML |
| **EtherNet/IP** | Scanner and adapter | EDS |
| **Modbus TCP / RTU** | Master and slave | Built-in generic devices |
| **CANopen** | Manager and device | EDS |
| **CAN (Layer 2), J1939** | Generic CAN | Generic descriptions |
| **PROFIBUS DP** | Master (needs hardware interface) | GSD |
| **OPC UA** | Server and client | Symbol configuration |
| **MQTT** | Client | Library or add-on |
| **BACnet, IEC 60870, IEC 61850** | Application-specific stacks | Libraries from vendor or third party |

[Inference: the list of supported protocols varies by runtime variant, vendor, and license. Some stacks require additional licenses or specific hardware interfaces.]

**Example: Adding an EtherCAT Slave**

1. Install the slave's ESI XML through the **Device Repository**.
2. In the device tree, add an **EtherCAT Master** under the Ethernet interface of the runtime device.
3. Right-click the master and choose **Add Device**. Select the slave under the vendor group, or use **Scan for devices** with the controller online.
4. Open the slave's **I/O Mapping** tab and bind channels to variables.
5. Select the task that updates the bus cycle in the master's **EtherCAT I/O Mapping** settings.

### Libraries in the Ecosystem

Libraries extend the IDE with reusable code and are delivered through packages or the Library Repository.

| Library group | Contents |
| --- | --- |
| **Standard IEC libraries** | Timers, counters, bistables, edge detection, string functions. |
| **System and utility libraries** | File access, time and date, CRC, memory handling, system information. |
| **Fieldbus libraries** | Master and slave function blocks for protocols. |
| **Motion libraries** | PLCopen Motion Control function blocks through SoftMotion, plus CNC and robotics add-ons. |
| **Communication libraries** | TCP/UDP sockets, serial ports, MQTT, REST, and similar. |
| **Visualization libraries** | Widgets, alarm and trend components. |
| **Vendor libraries** | Device-specific I/O, diagnostics, and special function blocks. |
| **Application libraries** | Third-party or in-house packages for industries or machine types. |

Library features:

- **Protected (compiled) libraries** hide source code and are distributed as `.compiled-library` files.
- **Version placeholders** let a library reference resolve to different versions per device.
- **Namespaces** prevent name collisions.
- **Managed libraries** can be signed and distributed through the Library Repository.

**Key Points**

- A library built for one runtime might use functions not present on another. Check the library's **target compatibility** in its properties.
- Always review library dependencies, because loading one library can pull in several others.

### Licensing Models

The development system is free of license fees. Runtime licensing is where cost enters the ecosystem.

| Model | Description |
| --- | --- |
| **Device-bound licenses** | The license is tied to the specific hardware, often provided by the vendor as part of the device price. |
| **Soft container license** | A file-based license stored on the device in a protected container. |
| **Dongle (hardware key)** | A USB or other physical key holding the license. |
| **Time-limited demo mode** | Allows use without a license for a limited period, after which the application stops. [Inference: the duration and behavior vary by runtime variant.] |
| **Add-on licenses** | Separate licenses for SoftMotion, Safety, additional fieldbus stacks, and similar features. |
| **OEM licensing** | A device manufacturer or machine builder embeds licenses in their products and manages them under a contract with the CODESYS Group. |

Licenses are handled through the **CODESYS License Manager** in the IDE and the **CODESYS Store** for online purchase and activation. License checking behavior and enforcement depend on the runtime and vendor.

### CODESYS Store and Automation Server

| Service | Purpose |
| --- | --- |
| **CODESYS Store** | An online marketplace for add-ons, libraries, packages, and licenses. Content is delivered to the IDE through the Package Manager or as downloadable licenses. |
| **CODESYS Automation Server** | A cloud or on-premises platform for managing devices and applications across many installations. Typical functions include device registration, remote access, application deployment, version management, and user and role management. [Inference: feature set depends on the current product version.] |

The Automation Server requires a device with a runtime that supports connecting to the service, and the connection is typically established by an agent on the device. Treat remote access as a security-sensitive capability.

### Certification and Quality Programs

The ecosystem includes mechanisms that help users assess device quality and compatibility.

| Program | Purpose |
| --- | --- |
| **Runtime and device conformity checks** | CODESYS Group provides test suites and processes for manufacturers to verify their ports. [Inference: scope and naming of programs vary over time.] |
| **PLCopen certification** | Third-party certification of IEC 61131-3 compliance and PLCopen Motion Control function blocks for products that apply. |
| **Functional safety certification** | Certified safety runtime and libraries for devices that offer a CODESYS Safety solution. |
| **Industrial security certification** | Product or process certifications against IEC 62443 for some runtimes. [Unverified: availability varies by vendor and product.] |

Users should check the device vendor's documentation for the certifications that apply to a specific product rather than assume that every CODESYS-based device has them.

### Selecting a Device

A systematic selection process reduces risk.

| Criterion | Questions to answer |
| --- | --- |
| **Performance** | What cycle time is required? How many I/O points, axes, and tasks? |
| **Determinism** | Is hard real-time needed? Does the OS configuration or hardware support it? |
| **Interfaces** | Which fieldbuses and Ethernet ports are required, and are they supported as master or slave? |
| **Features** | Is online change, retain memory, WebVisu, OPC UA, SoftMotion, or Safety needed? |
| **Environment** | Temperature range, shock, protection class, certifications for the target market. |
| **Lifecycle** | How long is the product available? What is the vendor's support policy and firmware update cadence? |
| **Licensing and cost** | What licenses are included, and what additional ones are needed? |
| **Security** | Are user management, encrypted communication, and secure boot supported? |
| **Ecosystem support** | Are libraries, examples, and technical support available from the vendor? |

A simple weighted decision score for $m$ candidate devices over $n$ criteria can be computed as:

$$S_j = \sum_{i=1}^{n} w_i \, s_{ij}$$

where $w_i$ is the weight of criterion $i$ and $s_{ij}$ is the score of device $j$ for that criterion. The device with the highest $S_j$ meets the weighted requirements best, but hard constraints (for example a required fieldbus) should be applied as pass/fail filters before scoring.

### Practical Example: Preparing a Project for a Third-Party Device

**Example**

Scenario: An integrator wants to program a vendor's CODESYS-based controller with EtherCAT I/O.

1. Download the vendor's package (`.package`) from the vendor's support site.
2. In the IDE, open the **Package Manager** and install the package. Restart the IDE if prompted.
3. Create a **Standard Project**. In the dialog, pick the vendor's controller from the device list.
4. Open the **Library Manager** and verify that all required libraries show as resolved. Install missing libraries if needed.
5. Right-click the Ethernet interface and add an **EtherCAT Master**. Install ESI files for the I/O modules and add them under the master.
6. Open **Communication Settings** in the device editor, scan the network, and select the controller.
7. Build the project, log in, and download.
8. Open the **Task Configuration** and assign the bus cycle task for the EtherCAT master.
9. Start the application and verify that slaves reach the operational state in the EtherCAT diagnostics view.
10. Create a boot application.

**Output**

| Step | Expected result |
| --- | --- |
| Package installation | Device appears in the **Add Device** dialog. |
| Library Manager | No red entries and no unresolved references. |
| Build | Message window shows 0 errors. |
| EtherCAT diagnostics | Slaves display the state OP (operational). |
| Restart controller | Application starts automatically from the boot application. |

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Device missing from the Add Device dialog | Description or package not installed, or filtered by version | Install the package, clear the version filter in the dialog. |
| Project opens with an unknown device warning | Description not present on this PC | Install the device description and reopen the project. |
| Library placeholder cannot be resolved | Required library not installed | Install through the Package Manager, or change the placeholder resolution in the Library Manager. |
| Download rejected | Compiler or runtime version mismatch, or incompatible target ID | Verify versions, use a compatible IDE or runtime, or update the target. |
| Controller found but cannot log in | User management enabled, wrong credentials, or access rights | Provide valid credentials, check the device's user settings. |
| Application stops after a period on a PC runtime | Demo mode expired or license missing | Activate a license through the License Manager. |
| EtherCAT slaves not reaching OP | ESI mismatch, cabling, or wrong bus cycle task | Verify ESI revision, check wiring, assign the bus cycle task. |
| Differing behavior between two vendor devices | Runtime differences in timing, retain, or libraries | Review device documentation and test timing on each target. |

### Best Practices

- **Install vendor packages instead of loose files** when available, so libraries and plug-ins come together.
- **Document the full environment** (IDE version, packages, library versions, runtime version) for each machine delivered.
- **Standardize on a small set of device families** to reduce the maintenance burden and the number of libraries to support.
- **Isolate vendor-specific code** behind interfaces or wrapper function blocks to ease future migration between devices.
- **Verify real-time performance on the target** and not only in simulation.
- **Plan the license strategy** early, including spare licenses and the process for replacing failed hardware.
- **Maintain a device and library archive** on the engineering network so older projects can be reopened.
- **Apply security hardening** by enabling user management, disabling unused services, and keeping firmware current.

**Conclusion**

The CODESYS Device Ecosystem combines a common engineering tool with a diverse set of vendor runtimes, device descriptions, libraries, licenses, and online services. Its strength is breadth: one skill set applies to many controllers, and code can be reused when it is structured with portability in mind. Its main risk is variation between vendor implementations, which makes careful device selection, version management, and early testing on the actual target essential.

**Related Topics**

- CODESYS Development System and Runtime architecture and communication
- Device Repository, Library Repository, and Package Manager administration
- EtherCAT, PROFINET, and EtherNet/IP configuration in CODESYS
- CODESYS SoftMotion and PLCopen Motion Control
- CODESYS Safety and certified safety runtimes
- Runtime porting with the CODESYS Runtime Toolkit
- Linux real-time configuration (PREEMPT_RT) for CODESYS runtimes
- CODESYS licensing, License Manager, and OEM models
- CODESYS Automation Server and remote device management
- OPC UA server configuration and Symbol Configuration
- Project archiving, version control, and PLCopen XML exchange
- IEC 62443 security for PC-based and embedded controllers