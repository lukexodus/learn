## Firmware and Software Loading


### Purpose and Scope

**Firmware and software loading** is the controlled process of placing the correct embedded firmware, application programs, configuration data, and engineering and runtime software onto every programmable component of a PLC-based control system. The goal is a system whose components run known, approved, compatible versions that can be verified and restored.

Loading covers several layers, each with different tools, risks, and verification methods:

| Layer | Examples | Typical Loading Method |
| --- | --- | --- |
| Device firmware | CPU firmware, I/O module firmware, communication module firmware, drive firmware, network switch firmware, HMI panel firmware | Vendor firmware update tool, web interface, memory card, or bootloader |
| Controller application | PLC program (logic, function blocks, data blocks, tag database), hardware configuration, network configuration, safety program | Engineering software download, memory card, or project transfer |
| Operator and supervisory software | HMI project, SCADA application, historian configuration, alarm database | HMI transfer tool, SCADA deployment, or runtime package install |
| Field device configuration | Drive parameter sets, smart instrument configuration, remote I/O device names and IP addresses | Vendor configuration tool, fieldbus configuration, or device description files |
| Engineering workstation software | Programming software, device drivers, libraries, licenses, device description files | Installer packages, license managers, virtualized engineering images |

Loading is performed during commissioning, after hardware has been installed and energized, and again during maintenance, upgrades, and replacement of failed modules. Site Acceptance Testing (SAT) is the on-site verification phase that follows factory testing, and the loaded software baseline is typically frozen and recorded as part of SAT.

**Key Points**

- **Firmware** is vendor-supplied code embedded in a device. **Application software** is project-specific logic and configuration written by the integrator or end user.
- Compatibility between the firmware version, the engineering software version, and the project revision must be confirmed **before** any load.
- Every load should be preceded by a backup of the existing state and followed by verification of the result.
- Interrupting a firmware update (power loss, cable disconnect, network interruption) can leave a device unusable until it is recovered by a vendor procedure.
- Behavior, supported methods, and recovery procedures differ by manufacturer, product family, and firmware version. Always follow the vendor's release notes and manuals.

---

### Terminology

| Term | Definition |
| --- | --- |
| Firmware | Low-level software stored in non-volatile memory of a device that controls its basic operation. |
| Bootloader | Small program that starts the device and can accept new firmware images. |
| Firmware image / package | File that contains the firmware, sometimes with metadata, release notes, and a digital signature. |
| Release notes | Vendor document listing changes, fixes, known issues, compatibility, and upgrade instructions. |
| Compatibility matrix | Table showing which firmware, software, module, and hardware revision combinations are supported together. |
| Project / program | The engineering source file set (logic, tags, hardware configuration, comments) edited offline. |
| Offline / online | Offline means editing a project without a connection to the controller. Online means connected to a running or stopped controller. |
| Download | Transfer from engineering workstation to the controller. In some platforms the term is reversed (for example, "load to device"). |
| Upload | Transfer from controller to workstation. |
| Online edit | Modifying logic in a controller while it remains in Run mode. Availability and limits depend on platform. |
| Retentive data | Data that survives power cycles or mode changes, depending on configuration. |
| Memory reset / clear | Operation that erases the controller's working memory, and in some cases the program, to a defined state. |
| Device description file | File that describes a device's communication and parameter characteristics for configuration tools (for example EDS for EtherNet/IP, GSDML for PROFINET, GSD for PROFIBUS). |
| Checksum / hash | Value computed from a file's contents to detect modification or corruption. |
| Digital signature | Cryptographic proof of file origin and integrity. |
| Cold spare | Stored replacement module not installed in a running system. |
| Rollback | Returning a device to a previous firmware or program version. |
| Configuration management | Discipline of identifying, controlling, and recording versions of software and configuration items. |
| IEC 62443 | Series of standards addressing security of industrial automation and control systems. |

---

### Software and Firmware Layers

The raw SVG below shows the layered structure of a typical PLC system and where each type of load takes place.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img">
<title>PLC System Software and Firmware Layers (svg_diagram)</title>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">PLC System Software and Firmware Layers (svg_diagram)</text>
<rect x="40" y="55" width="330" height="60" rx="6" fill="#e8f0fe" stroke="#1a56a0" />
<text x="205" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Engineering Workstation</text>
<text x="205" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">IDE, drivers, licenses, libraries, project files</text>
<rect x="40" y="135" width="330" height="60" rx="6" fill="#fff4e0" stroke="#b36b00" />
<text x="205" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Version Control and Backup Store</text>
<text x="205" y="179" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Approved images, hashes, release notes, change log</text>
<rect x="430" y="55" width="430" height="50" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="645" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Layer 4: HMI / SCADA Application</text>
<text x="645" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Screens, tags, alarms, runtime</text>
<rect x="430" y="115" width="430" height="50" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="645" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Layer 3: PLC Application</text>
<text x="645" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Program logic, data, hardware and network configuration</text>
<rect x="430" y="175" width="430" height="50" rx="6" fill="#fde8e8" stroke="#a02020" />
<text x="645" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Layer 2: Device Firmware</text>
<text x="645" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CPU, I/O, comms module, drive, HMI panel, switch</text>
<rect x="430" y="235" width="430" height="50" rx="6" fill="#f0e8fe" stroke="#5a2a9a" />
<text x="645" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Layer 1: Bootloader and Hardware</text>
<text x="645" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Recovery path, flash memory, processor, backplane</text>
<line x1="370" y1="85" x2="430" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#fw1)" />
<line x1="370" y1="85" x2="430" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#fw1)" />
<line x1="370" y1="85" x2="430" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#fw1)" />
<line x1="205" y1="135" x2="205" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#fw1)" />
<rect x="40" y="320" width="820" height="70" rx="6" fill="#f5f5f5" stroke="#666666" />
<text x="450" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Compatibility Rule (svg_diagram)</text>
<text x="450" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Engineering software version + project revision + device firmware version + hardware revision</text>
<text x="450" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">must be a combination the vendor supports and the project has been tested against.</text>
</svg>

---

### Loading Workflow Overview

```mermaid
flowchart TD
    A["Collect approved software baseline and release notes"] --> B["Check compatibility matrix"]
    B --> C{"Combination supported and tested?"}
    C -->|"No"| D["Resolve with vendor or revise baseline"]
    D --> B
    C -->|"Yes"| E["Prepare engineering workstation, licenses, drivers"]
    E --> F["Verify file integrity: hash and signature"]
    F --> G["Back up existing device state"]
    G --> H["Confirm stable power and network, safe process state"]
    H --> I["Update device firmware in required order"]
    I --> J["Verify firmware version and device health"]
    J --> K["Load hardware configuration, network configuration, program"]
    K --> L["Compare online and offline project"]
    L --> M["Load HMI, SCADA, drive and field device configuration"]
    M --> N["Verify communications, I/O mapping, diagnostics"]
    N --> O["Functional check and first-scan review"]
    O --> P["Take final backup, record versions, update change log"]
```

---

### Phase 1: Planning and Preparation

#### Define the Software Baseline

A **software baseline** is the approved, documented set of versions that make up the running system. It should list:

- Firmware version and hardware revision for every programmable device.
- PLC project name, revision, date, and file hash.
- HMI/SCADA project and runtime versions.
- Engineering software name and version used to build the project.
- Library, add-on instruction, and function block versions.
- Device description files and their versions.
- Network configuration (IP plan, device names, VLANs, time source).
- Safety program signature or identifier where a safety controller is used.

**Example: Baseline Record**

| Item | Identifier | Version / Revision | Hash (SHA-256, truncated) |
| --- | --- | --- | --- |
| Main CPU firmware | CPU-01 | V3.1.2 | 9f2c...a41b |
| Analog input module firmware | AI-02 | V2.0.4 | 51de...77c0 |
| PLC project | LineA_Main.proj | Rev 1.4.0 | c3a8...0d92 |
| HMI project | LineA_HMI.proj | Rev 1.3.1 | 7b10...e5f4 |
| Drive parameter set | VFD-101.param | Rev 1.0.2 | 2e6a...b9c3 |

Values are illustrative.

#### Compatibility Checks

Check each relationship before loading:

| Relationship | Question to Answer |
| --- | --- |
| Engineering software and controller firmware | Does this software version support the target firmware? Some platforms require matching or minimum versions. |
| Project and controller firmware | Was the project built for this firmware (or a compatible one)? In some platform families the major revision of the project must match the controller's firmware major revision before a download is allowed. |
| Firmware and hardware revision | Does the module hardware revision support the new firmware? |
| Firmware across modules | Are comms modules, I/O modules, and the CPU on mutually supported versions? |
| Device description files | Is the installed file version appropriate for the device's firmware? |
| HMI runtime and HMI project | Does the runtime version support the project's features? |
| Operating system and tools | Is the workstation operating system supported by the engineering software? |

Many vendors publish release notes and a compatibility or product lifecycle matrix, and these are the controlling references.

#### Engineering Workstation Preparation

- Install the exact engineering software version and service packs required by the baseline.
- Install device drivers, communication drivers, and device description files.
- Activate or verify licenses, including any hardware license keys, floating licenses, or feature licenses (for example motion, safety, or HMI runtime tags).
- Disable operating system updates, sleep mode, and aggressive antivirus scanning of project files during a load, in line with site policy.
- Confirm the network adapter is configured on the correct subnet, with a fixed address if required.
- Use a workstation that is malware-scanned and under site cybersecurity control, since a compromised laptop is a recognized route for introducing malicious code to controllers.

#### Verify File Integrity and Authenticity

Firmware and project files should come from a controlled source such as the vendor's official support site or the project's configuration management repository. Compare the file hash against the published value or the baseline record.

```bash
# Linux: compute and verify SHA-256 hashes
sha256sum CPU_FW_V3.1.2.pkg
sha256sum -c manifest.sha256
```

```powershell
# Windows PowerShell: compute SHA-256 hash
Get-FileHash -Algorithm SHA256 .\CPU_FW_V3.1.2.pkg
```

A script can check an entire baseline against a manifest:

```python
import hashlib
import json
import pathlib

def sha256_of(path, chunk=1024 * 1024):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for block in iter(lambda: f.read(chunk), b""):
            h.update(block)
    return h.hexdigest()

# manifest.json example: {"CPU_FW_V3.1.2.pkg": "9f2c...", "LineA_Main.proj": "c3a8..."}
manifest = json.loads(pathlib.Path("manifest.json").read_text())

all_ok = True
for name, expected in manifest.items():
    p = pathlib.Path(name)
    if not p.exists():
        print(f"MISSING  {name}")
        all_ok = False
        continue
    actual = sha256_of(p)
    status = "OK" if actual == expected.lower() else "MISMATCH"
    if status != "OK":
        all_ok = False
    print(f"{status:9}{name}")

print("RESULT:", "PASS" if all_ok else "FAIL")
```

**Output**

```text
OK       CPU_FW_V3.1.2.pkg
OK       AI_FW_V2.0.4.pkg
MISMATCH LineA_Main.proj
RESULT: FAIL
```

A mismatch means the file differs from the approved baseline (corruption, partial download, or a different revision), and it should not be loaded until the cause is resolved. Some vendors sign firmware images, and the update tool validates the signature automatically. Where a vendor provides a signature or hash, use it.

#### Backup Before Change

Before modifying any device, capture its current state:

- Upload the existing program, hardware configuration, and data from the controller, and save with a date and a "before" label.
- Save retentive data values that matter to the process (setpoints, recipes, totalizer values, calibration constants).
- Export HMI/SCADA projects and alarm databases.
- Export drive parameters and smart device configurations.
- Record the existing firmware versions of every device and the existing IP addresses and device names.
- Store the backups on separate media from the workstation's only copy, such as a secured network share or offline media.

Uploads from some controllers do not include comments, symbolic names, or all source elements, depending on platform and settings. The offline master project should be the primary source, with uploads as a supplementary check.

#### Operating Conditions

- Confirm that the process is in a safe state and that operations has authorized the work.
- Confirm that outputs are isolated, or that the process can tolerate controller stoppage. Downloading to a controller or updating its firmware typically stops control, and output modules go to their configured fault state.
- Use stable power for firmware updates. A UPS for the workstation and for the target devices reduces the risk of interruption.
- Use a direct, wired connection where possible, and avoid wireless links, VPN sessions, and switches that are being reconfigured.
- Plan time for recovery. Allow enough window to restore the previous baseline if the update fails.

---

### Phase 2: Firmware Loading

#### Why Firmware Is Updated

- Correct defects or security vulnerabilities.
- Gain features required by the project (for example a communication protocol or instruction set).
- Match the firmware revision to the revision the project was developed and tested on.
- Align a replacement or spare module with the installed baseline.
- Meet a customer or regulatory requirement for a validated version.

Updating firmware for its own sake carries risk. The decision to update should weigh vendor release notes, project requirements, known issues, and the revalidation effort.

#### Common Loading Methods

| Method | Description | Considerations |
| --- | --- | --- |
| Vendor firmware utility | A desktop tool (examples include Rockwell's ControlFLASH family, Schneider's Loader tools, and vendor-specific equivalents) transfers the image over Ethernet, USB, or serial | Needs matching driver and path; follow vendor sequence |
| Integrated in engineering software | The IDE provides a firmware update function (for example in Siemens' TIA Portal for supported modules) | Requires module online and accessible |
| Web server interface | Device hosts a page for firmware upload | Needs the web server enabled and secured; check browser and certificate behavior |
| Memory card | Firmware package is copied to a card, inserted, and the device updates on a defined trigger | Card format and file structure are vendor-specific; card should be vendor-approved |
| Bootloader / recovery mode | Used when normal update is not possible or after a failed update | Procedure is device-specific; may require special cable or switch setting |
| Fieldbus-based update | Update delivered through the network (for example via device management software) | Slower; susceptible to network interruption |
| Factory-provided firmware | Modules ordered with specific firmware preloaded | Confirm on arrival; do not assume |

Product names above are examples of well-known vendor tools. Available tools and exact behavior vary by product family and version.

#### Firmware Update Procedure (Generic)

1. Read the release notes for the target version and note prerequisites, upgrade paths, known issues, and any requirement to update intermediate versions first.
2. Confirm the current version on the device (from front-panel display, web page, or engineering software diagnostics).
3. Confirm compatibility of the target version with the project, other modules, and the workstation software.
4. Verify the firmware file's integrity (hash or signature).
5. Back up the device (program, configuration, data) and record IP address, device name, and communication settings.
6. Place the controller or process in the state required by the procedure. Many CPUs require Stop mode, and some modules must be isolated from live outputs.
7. Establish a stable connection and confirm the tool can see the device.
8. Start the update and **do not interrupt it**. Do not power-cycle, unplug network cables, close the tool, or put the workstation to sleep.
9. Wait for the tool to report completion, then allow the device to reboot. Some devices reboot more than once.
10. Read back the firmware version and compare it with the intended version.
11. Check diagnostics for faults and for configuration loss. Some updates reset IP addresses, device names, or user configuration to defaults, depending on device and version.
12. Re-apply or reload the configuration if needed, then verify communications.
13. Record the result in the firmware update record.

#### Update Sequence Across Multiple Devices

When several components require updates, the order matters because dependent devices may lose communication during the process. Typical considerations include:

- Update according to the vendor's recommended order. When the release notes specify a sequence, follow it.
- Avoid updating a communication module through the same path it provides (for example, updating a remote I/O adapter over a link that the adapter itself serves) unless the vendor procedure explicitly supports it.
- Update one device at a time and verify health before the next.
- For redundant systems, update following the vendor's rolling-update procedure and verify synchronization afterward. Redundancy behavior is vendor-specific.

**Example: Update Plan**

| Step | Device | From | To | Method | Verification |
| --- | --- | --- | --- | --- | --- |
| 1 | Network switch SW-01 | 5.2.1 | 5.3.0 | Web interface | Link status, VLAN config |
| 2 | Remote I/O adapter RIO-01 | 2.1.0 | 2.2.0 | Vendor tool | Online status, module list |
| 3 | I/O modules in RIO-01 | 1.9.3 | 2.0.4 | Vendor tool | Module diagnostics |
| 4 | Main CPU | 3.0.9 | 3.1.2 | Memory card | Diagnostic buffer, version read |
| 5 | HMI panel | 7.0 | 7.2 | Panel update utility | Runtime start, tag comms |

Values are illustrative.

#### Estimating Update Time

Transfer time depends on image size, link speed, and protocol efficiency, plus device write and verification time:

$$t_{transfer} = \frac{S \times 8}{B \times \eta}$$

where $S$ is the file size in bytes, $B$ is the link speed in bits per second, and $\eta$ is the effective efficiency factor (0 to 1).

**Example**

A 2 MiB image over a serial link at 115,200 baud with 8 data bits, no parity, and 1 stop bit (10 bits on the wire per byte), assuming near-full link utilization:

$$t \approx \frac{2{,}097{,}152 \times 10}{115{,}200} \approx 182\ \text{s} \approx 3\ \text{min}$$

A 64 MB image over 100 Mbit/s Ethernet at 40% effective throughput:

$$t = \frac{64 \times 8 \times 10^{6}}{100 \times 10^{6} \times 0.4} \approx 12.8\ \text{s}$$

Flash programming, verification, and reboot times often exceed the raw transfer time, so plan the maintenance window using the vendor's stated durations. These estimates are for planning only.

#### Failed Update and Recovery

Signs of a failed or interrupted update include a device stuck in a boot or fault state, flashing diagnostic LEDs, loss of communications, or a firmware version that does not match the target.

Recovery options depend on the product and may include:

- Retrying the update using the same tool and path.
- Using the device's bootloader or recovery mode with a vendor-specified procedure.
- Using a memory card with a recovery image.
- Returning the device to the vendor for reflash.
- Replacing the device with a cold spare that has already been brought to the baseline version.

Define the recovery path and confirm spare availability **before** starting critical updates.

#### Rollback and Downgrade

Some products allow a downgrade to an earlier firmware version, and others block it for security or technical reasons. A downgrade may also erase configuration or require a factory reset. Check the release notes and vendor guidance. If a rollback is plausible, retain the previous firmware package and its hash in the baseline repository.

---

### Phase 3: Application Software Loading

#### What Is Loaded

A controller download usually transfers some or all of the following:

| Content | Description |
| --- | --- |
| Executable program | Compiled logic: programs, routines, function blocks, functions |
| Data and tags | Tag or data block definitions, initial values, and current values |
| Hardware configuration | Rack, slot, module types, parameters, channel configuration |
| Network configuration | IP addresses, device names, protocol parameters, I/O connections |
| Safety program and configuration | Safety logic, safety parameters, safety signature (on safety-capable controllers) |
| Motion, communication, and technology objects | Axis configurations, drive objects, and similar objects |
| User and security configuration | Access levels, passwords, and certificates (platform-dependent) |
| Source or documentation | Comments, symbols, and project source (optional on some platforms) |

#### Download Types

| Type | Description | Typical Use | Cautions |
| --- | --- | --- | --- |
| Full download | Replaces the whole program and configuration | First commissioning, major revision | Typically requires Stop mode; initial values may overwrite live data |
| Partial / differential download | Sends only changed elements | Minor changes | Available options depend on platform and change type |
| Online edit / run-mode change | Applies logic changes while running | Small changes in operation | Can affect running outputs; test on a safe state; platform limitations apply |
| Memory card load | Program is placed on a card and loaded by the controller on insertion or restart | Spare CPU provisioning, field replacement | Card must be correctly formatted and written; verify after load |
| Clone / duplicate | Copy from one device to another | Multiple identical machines | Hardware and firmware must match; unique settings (IP address, serial, license) must be re-applied |

Behavior differs by platform. For example, some controllers keep current values of selected data and others reinitialize to start values on download.

#### Before the First Download

- Confirm the offline project is the approved revision, and that it compiles with no errors (and, ideally, no unreviewed warnings).
- Confirm the target hardware configuration matches the installed hardware, including module types and firmware.
- Confirm network settings: IP address, subnet mask, gateway, and device name for the target.
- Confirm that outputs are safe: isolated, de-energized, or configured to fail to safe states during Stop.
- Decide on a memory reset or clear if the controller contains an unknown or previous program. A reset erases data, so back up first.
- Confirm that the intended controller is selected. Downloading to the wrong controller on a shared network is a known and serious error. Verify by name, address, and serial number.

#### Download Procedure (Generic)

1. Open the approved offline project and compile or build it.
2. Select the correct target device and confirm its identity.
3. Place the controller in Stop or Program mode if required.
4. Initiate the download. Review any prompts regarding overwriting, data initialization, and mode changes.
5. Wait for completion. Do not disconnect.
6. Compare the online and offline project using the engineering tool's compare function to confirm a match.
7. Review diagnostics for configuration errors, module faults, or version mismatches.
8. Switch to Run mode only after the pre-run checks have been completed and personnel are clear.
9. Observe scan time, CPU load, and memory use.
10. Take a post-load backup and record it.

#### Memory Use and Scan Impact

Check memory use after loading to ensure there is margin:

$$\text{Memory usage} = \frac{M_{used}}{M_{total}} \times 100\%$$

**Example**

A controller with 4 MB of work memory reports 2.6 MB used:

$$\text{Memory usage} = \frac{2.6}{4.0} \times 100\% = 65\%$$

Margin is needed for online edits, future changes, and additional diagnostics. The acceptable margin is a project decision. Also record the scan time (average and maximum) and compare it against the application's timing requirements.

#### Program Identification in the Controller

Embedding a version identifier in the program helps confirm what is running. An HMI screen or diagnostic display can show it.

```pascal
// Program identity constants (Structured Text, platform syntax may vary)
VAR CONSTANT
    PROG_NAME     : STRING := 'LineA_Main';
    PROG_VERSION  : STRING := '1.4.0';
    PROG_DATE     : STRING := '2026-11-19';
END_VAR

VAR
    ExpectedFwCpu : STRING := '3.1.2';
    ActualFwCpu   : STRING;        // Populated from a vendor-specific diagnostic function
    FwMismatch    : BOOL;
END_VAR

// ActualFwCpu is set by a platform-specific module or system information
// instruction. The mechanism differs by vendor.
FwMismatch := (ActualFwCpu <> ExpectedFwCpu);
// Annunciate FwMismatch on the HMI as a maintenance alarm.
```

The retrieval of module firmware information is platform-specific, and some systems expose it through system function blocks, diagnostics objects, or only through the engineering tool.

---

### Phase 4: Related Device Loading

#### HMI and SCADA

- Install the correct runtime version on the panel or server before transferring the project.
- Transfer the HMI project with the vendor's tool, and verify the project's target device type matches.
- Configure the HMI's communication driver, controller address, and tag mapping.
- Verify tag values, alarm state, trends, recipes, and user access after loading.
- Check time synchronization and the alarm/event log.
- For SCADA servers, record installed versions, licenses, redundancy configuration, and database backups.

#### Drives and Smart Field Devices

- Load drive parameter sets from a verified file, and compare key parameters (motor nameplate data, ramps, limits, communication settings) after loading.
- Verify firmware compatibility with the drive's communication option module.
- For smart instruments, verify range, units, damping, and tag as part of configuration, then apply the calibration procedures separately.
- Record the final parameter file in the baseline.

#### Remote I/O and Fieldbus Devices

- Install the correct device description files (EDS, GSDML, GSD) in the engineering tool before configuring the device.
- Assign device identity: IP address and device name. In PROFINET, the device name is assigned using the discovery and configuration protocol so the controller can find the device, and a replacement module may need the name assigned before it connects.
- Confirm that the I/O connection and the cyclic data exchange are established and that diagnostic status is healthy.
- Update device firmware following the vendor's process, and verify the device's version against the baseline.

#### Safety Controllers and Safety Programs

Safety-rated controllers and safety programs have additional requirements:

- Only firmware versions certified for the safety function are permitted, and the certificate or safety manual lists the applicable versions.
- Changing a safety program or its firmware generally changes its **safety signature** (a unique identifier computed from the program), and a changed signature requires revalidation according to the project's safety lifecycle (for example requirements derived from IEC 61511 for the process industry or ISO 13849 and IEC 62061 for machinery).
- Safety program loading may require specific passwords and a confirmation step, and some platforms require a checksum comparison against a validated reference.
- Independent verification, change authorization, and documented testing are normally mandatory.
- Do not mix unverified firmware with a validated safety function.

Requirements vary by safety standard, jurisdiction, and project safety requirements, so follow the safety requirements specification and the vendor's safety manual.

---

### Phase 5: Verification After Loading

#### Verification Checklist

| Check | Expected Result |
| --- | --- |
| Firmware versions | Match the baseline for every device |
| Hardware configuration | Online configuration matches offline; no module mismatch or substitute-module warnings |
| Program comparison | Online project equals offline project (no differences) |
| Diagnostics | No unresolved faults or warnings in the controller and module diagnostic buffers |
| Network | All devices online, IP addresses and names correct, no duplicates, expected cyclic update times |
| I/O mapping | Inputs and outputs respond on the correct addresses |
| Retentive data | Retained values are as intended after a power cycle |
| First scan behavior | Initialization logic ran correctly and outputs are in safe states |
| Scan time and memory | Within design limits |
| HMI/SCADA | Tags update, alarms annunciate, and access control functions |
| Time and date | Correct, with synchronization source operating |
| Security settings | Defaults changed, unused services disabled, access control applied |
| Backup | Final backup stored with correct name and hash |

#### Power-Cycle and Mode-Change Test

After the load, cycle power and switch modes as the project allows to confirm that:

- The program loads from non-volatile memory and starts in the intended mode.
- Retentive data is preserved or reset as designed.
- Outputs remain off until commanded.
- Communications re-establish without manual intervention.

#### Functional Testing

Loading verification is not the same as functional validation. After the baseline is confirmed, proceed to input/output checks, interlock tests, and process commissioning as defined by the project test plan. Any change to firmware or software after functional testing may require partial or full re-testing, depending on the change impact assessment.

---

### Configuration Management and Documentation

#### Naming and Revision Convention

A consistent convention prevents the common field problem of not knowing which file is current.

```text
<Site>_<Area>_<Device>_<Type>_<Major.Minor.Patch>_<YYYYMMDD>.<ext>

Example:
PlantA_Pack_PLC01_Program_1.4.0_20261119.zip
PlantA_Pack_PLC01_AsFound_20261119.zip
PlantA_Pack_HMI01_Project_1.3.1_20261119.zip
```

Define what each number change means. A common approach is: major for functional redesign or platform change, minor for new features, and patch for bug fixes. The scheme is a project decision.

#### Change Control

Every load after the baseline is approved should follow a change process:

1. Describe the change and reason.
2. Assess impact on safety, production, and other systems.
3. Obtain approval from the designated authority.
4. Take a pre-change backup.
5. Perform the change in a test environment where possible.
6. Load, verify, and record.
7. Update documentation, the baseline record, and the as-built files.
8. Communicate the change to operations and maintenance.

Where programs are text-based (Structured Text, exported XML, or similar), standard version control systems can track revisions. Binary project files compare poorly in generic tools, so vendor-specific compare tools or exported formats are often used. Tool capability varies by platform.

#### Firmware Update Record Template

| Field | Entry |
| --- | --- |
| Device tag / location | PLC01 / Cabinet CP-101 |
| Device model and serial number |  |
| Hardware revision |  |
| Firmware before / after | 3.0.9 / 3.1.2 |
| Reason for update |  |
| Release notes reference |  |
| Compatibility confirmed (Y/N) |  |
| File name and hash |  |
| Backup file reference |  |
| Method and tool version |  |
| Date, start and end time |  |
| Performed by / witnessed by |  |
| Post-update diagnostics |  |
| Configuration reloaded (Y/N) |  |
| Functional verification result |  |
| Deviations and follow-up |  |
| Approval signature |  |

#### Software Load Record Template

| Field | Entry |
| --- | --- |
| Project name and revision | LineA_Main 1.4.0 |
| Controller tag, IP, serial number |  |
| Engineering software version |  |
| Source file hash |  |
| Download type | Full / partial / memory card |
| Pre-load backup reference |  |
| Online-to-offline compare result | Match / differences listed |
| Scan time (avg / max) |  |
| Memory use |  |
| Forces and simulations present | None / list |
| Post-load backup reference |  |
| Performed by / witnessed by |  |
| Date and sign-off |  |

---

### Cybersecurity Considerations

Firmware and software loading is a point where integrity and access control matter. Good practice, consistent with frameworks such as the IEC 62443 series and NIST SP 800-82, includes:

- Obtain firmware and tools only from verified vendor sources, and validate hashes and signatures.
- Use dedicated, hardened, and malware-scanned engineering workstations. Control removable media such as USB drives and memory cards.
- Restrict who can load software and firmware using role-based access, controller passwords, and physical key or mode switch settings where available.
- Change default passwords and disable unused services (for example unused web servers, FTP, or remote programming ports).
- Apply security updates after evaluating vendor advisories and testing, balancing vulnerability exposure with operational risk.
- Segment control networks, and avoid direct internet connections from controllers or engineering stations.
- Log loads and access attempts where the platform supports it.
- Protect backups, since they may contain credentials, intellectual property, and process settings.
- Be aware of the vendor's firmware signing and secure boot capabilities, which vary by product.

---

### Spare Parts and Replacement Modules

Replacement modules frequently arrive with a different firmware version than the installed baseline.

- Maintain **cold spares** brought to the baseline firmware before storage, with a label recording the version.
- On replacement, check the firmware version of the new module before or immediately after installation, and update it if needed. Some platforms update automatically from the controller (for example through an electronic keying or automatic device replacement feature). Confirm the actual behavior for the specific product.
- Re-apply device-specific identity (device name, IP address, node number, calibration data) and verify it.
- Use the same hardware revision or a supported equivalent, and verify keying and compatibility settings.
- For CPU replacement, load the baseline firmware first, then the program from the verified backup or memory card, and confirm the licenses and retentive data.

---

### Common Faults and Troubleshooting

| Symptom | Likely Causes | Corrective Action |
| --- | --- | --- |
| Download refused due to version mismatch | Project built for a different firmware or major revision | Update firmware or convert the project to the target version, following the vendor's guidance |
| Tool cannot find the device | Wrong subnet, driver or path error, device in Run mode where Stop is required, firewall | Verify IP, driver, link, firewall rules, and mode |
| Firmware update stalls or fails | Network interruption, incorrect image, insufficient permissions, power instability | Retry using the documented method; verify the file hash; use the recovery mode if required |
| Device does not boot after update | Interrupted flash, incompatible image, corrupted write | Use bootloader recovery or contact the vendor; swap with a prepared spare |
| IP address or device name lost after update | Update reset communication parameters to default | Reassign addresses and names from the baseline record |
| Module shows a mismatch or substitute fault | Installed module type, revision, or firmware differs from configuration | Compare online and offline hardware configuration; correct the configuration or the module |
| Controller faults on first run after download | Program error, module not ready, invalid configuration, initial data | Read the diagnostic buffer; review first-scan logic and I/O configuration |
| Online and offline programs differ | Changes made online without saving, wrong project loaded, partial download | Identify differences with the compare tool; re-download from the approved master |
| Retentive data lost after download | Initialization behavior on download, battery or capacitor depletion | Review the download options; verify retain configuration and backup battery state |
| Wrong controller received the program | Misidentified target on a shared network | Verify name, address, and serial before every load; restore from the pre-load backup |
| HMI cannot read tags after update | Driver, address, or tag database mismatch, runtime version issue | Verify the communication driver and the controller path; reload the tag configuration |
| License error after software load | Missing or invalid license, hardware key not recognized | Activate or reinstall the license; check the license server or dongle |
| Safety signature changed unexpectedly | Safety program or firmware modified | Follow the safety change procedure; revalidate as required |
| Time stamps incorrect after load | Clock reset, time zone or synchronization setting lost | Re-apply time configuration and verify the time source |

---

### Safety and Best Practices

- Obtain authorization and confirm a safe process state before stopping any controller or updating any device.
- Treat firmware updates as higher-risk operations than program downloads, and do not start one without a tested recovery path.
- Read the vendor release notes in full before every update, including known issues and upgrade path restrictions.
- Never interrupt an update, and provide stable power and a stable connection.
- Verify the identity of the target device before every download, particularly on networks with many similar controllers.
- Keep outputs isolated or in a safe state during first loads, and do not run a newly loaded program on live equipment until the pre-run checks are done.
- Back up before and after every load, store backups securely, and test that restoration works.
- Keep a single, controlled master for each project, and avoid uncontrolled copies on laptops and removable media.
- Record all forces, simulations, and temporary changes, and clear or formally approve them before handover.
- Keep the engineering software versions needed for each installed controller generation, since older systems may require older tool versions. Virtual machine images are a common way to preserve them.
- Limit changes made in Run mode, and re-verify after any online edit.
- Re-test after changes in proportion to their impact, and do not assume a firmware update leaves behavior unchanged.
- Coordinate firmware changes in safety systems with the safety lifecycle documentation and independent verification.
- Behavior of specific controllers, modules, and tools varies by manufacturer, product family, and firmware version, so confirm each step against the vendor documentation.

**Conclusion**

Firmware and software loading establishes the exact software baseline that a PLC system runs. Disciplined loading starts with compatibility checks and verified files, protects the existing state with backups, follows the vendor's update sequence without interruption, confirms the result by reading back versions and comparing projects, and records everything in a controlled baseline. Done this way, commissioning teams can reproduce, audit, and restore the system, and maintenance teams inherit a known and recoverable starting point.

**Related Topics**

- Compatibility matrices and product lifecycle management
- Controller backup, restore, and disaster recovery
- Software version control and change management for automation projects
- Industrial cybersecurity (IEC 62443, NIST SP 800-82)
- Safety program validation and safety signature management
- Network configuration and device naming for PROFINET and EtherNet/IP
- Memory cards, retentive data, and power-up behavior
- Spare parts strategy and automatic device replacement
- HMI and SCADA deployment and runtime management
- Drive and smart instrument parameter management
- Redundant controller update procedures