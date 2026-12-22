## Memory Cards and Firmware


### Overview

Two elements shape how a Programmable Logic Controller (PLC) is deployed, cloned, updated, and recovered: the **memory card** (removable storage) and the **firmware** (the embedded operating software of the CPU and modules). Memory cards carry projects, recipes, logs, and sometimes firmware images. Firmware provides the runtime, instruction set, communication stacks, diagnostics, and security services on which the user program depends.

This reference covers memory card technologies and roles, card types and file systems, program transfer and cloning, data logging, firmware architecture, versioning, update methods, update procedures, rollback and recovery, security, compatibility management, calculations for card sizing and endurance, diagnostics, and best practices.

[Inference] Card sizes, file formats, update procedures, and feature behavior in this reference are representative of common industry practice. Actual behavior varies by vendor, model, and firmware version, so always follow the manufacturer's documentation for the specific hardware.

### Roles of Memory Cards and Firmware

| Element | Primary Role | Typical Content | Typical Volatility |
| --- | --- | --- | --- |
| Firmware (CPU) | Runs the controller | Operating system, runtime engine, instruction library, communication stacks | Non-volatile (Flash) |
| Firmware (modules) | Runs I/O, communication, and drive modules | Module logic, protocol handling, diagnostics | Non-volatile (Flash) |
| Memory card | Removable storage | Project backup, load memory, recipes, logs, firmware images, configuration | Non-volatile |

### Architecture Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img">
<title>Memory Card and Firmware Relationships (svg_diagram)</title>
<rect x="0" y="0" width="800" height="420" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">Memory Card and Firmware Relationships (svg_diagram)</text>
<rect x="250" y="60" width="300" height="260" rx="8" ry="8" fill="#f4f7fb" stroke="#1f4e79" stroke-width="2" />
<text x="400" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1f4e79">PLC CPU Module</text>
<rect x="270" y="95" width="260" height="55" fill="#d5f0d5" stroke="#2e6b2e" stroke-width="1.5" />
<text x="400" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Firmware (Flash)</text>
<text x="400" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OS, runtime, protocol stacks</text>
<rect x="270" y="160" width="260" height="55" fill="#fff2c9" stroke="#8a6d00" stroke-width="1.5" />
<text x="400" y="183" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Load Memory</text>
<text x="400" y="201" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Project and configuration</text>
<rect x="270" y="225" width="260" height="55" fill="#e8dcf5" stroke="#5b3a8a" stroke-width="1.5" />
<text x="400" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Work Memory (RAM)</text>
<text x="400" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Executing code and data</text>
<rect x="30" y="140" width="150" height="90" fill="#ffe0b8" stroke="#a15c00" stroke-width="2" />
<text x="105" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Memory Card</text>
<text x="105" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Project / Recipes / Logs</text>
<text x="105" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Firmware image</text>
<rect x="620" y="140" width="150" height="90" fill="#cfe8ff" stroke="#1f4e79" stroke-width="2" />
<text x="695" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Engineering PC</text>
<text x="695" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Download / upload</text>
<text x="695" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Firmware tools</text>
<line x1="180" y1="185" x2="250" y2="185" stroke="#333333" stroke-width="2" />
<line x1="550" y1="185" x2="620" y2="185" stroke="#333333" stroke-width="2" />
<rect x="270" y="335" width="260" height="40" fill="#f8d4d4" stroke="#8b1e1e" stroke-width="1.5" />
<text x="400" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Module firmware (I/O, comm, drives)</text>
<line x1="400" y1="280" x2="400" y2="335" stroke="#333333" stroke-width="1.5" />
<text x="400" y="404" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Simplified functional view; actual structure varies by vendor and model.</text>
</svg>

### Part 1: Memory Cards

#### Memory Card Technologies and Form Factors

| Form Factor | Typical Use | Notes |
| --- | --- | --- |
| SD / SDHC / SDXC | Common on current controllers and HMIs | Standard size, widely available |
| microSD | Compact controllers and modules | Small, often used with adapters |
| CompactFlash (CF) | Older and some industrial controllers | Larger, rugged variants exist |
| Proprietary cards | Vendor-specific PLC families | Typically sold only by the manufacturer |
| USB memory sticks | Programming and transfer on some CPUs | Generally not for permanent installation |

The underlying storage is NAND Flash, which has limited program/erase endurance and uses a controller for wear leveling and bad-block management.

#### Industrial Versus Consumer Cards

| Characteristic | Industrial-Grade | Consumer-Grade |
| --- | --- | --- |
| Temperature range | Wide (commonly about -40 to 85 °C) | Narrow (about 0 to 70 °C) |
| Endurance | Higher, often with SLC or pSLC NAND | Lower, often TLC or QLC NAND |
| Power-loss protection | Often included | Rarely included |
| Longevity and supply | Controlled bill of materials, long availability | Frequent silicon changes |
| Vendor qualification | Often qualified for specific controllers | Not guaranteed |
| Cost | Higher | Lower |

[Inference] Many controllers accept only vendor-qualified cards, and consumer cards may be rejected, work unreliably, or reduce lifetime. Confirm card support in the product manual.

#### Roles a Memory Card Can Play

| Role | Description |
| --- | --- |
| Load memory extension | The card holds the project and acts as the CPU's load memory (the CPU may need the card present to run) |
| Backup and transfer | The card stores a copy of the project, which is loaded into a CPU when needed |
| Program update and cloning | A prepared card automatically or manually installs the project in a replacement or duplicate CPU |
| Firmware update media | The card carries a firmware image installed at startup or on command |
| Data logging | The program writes production data, alarms, and trends to files |
| Recipe storage | Large recipe sets are kept outside work memory and loaded on demand |
| License or feature key storage | [Inference] Some platforms store license data on the card or on a separate dongle |

#### Card Role Comparison

| Mode | Card Required During Run? | Behavior if Card Is Removed |
| --- | --- | --- |
| Card as load memory | Usually yes | CPU may stop or refuse to start |
| Card as transfer medium | No | No effect after the transfer is complete |
| Card as logging medium | Needed only for logging | Logging stops, control may continue |
| Card as firmware media | Only at update | No effect afterward |

#### File Systems

Controllers commonly use FAT16 or FAT32. Some use exFAT, a vendor-specific format, or a hidden partition for system data.

- **FAT32:** Maximum single-file size is 4 GiB minus 1 byte, and maximum volume size depends on tools and the controller.
- **Vendor-specific formats:** May prevent reading the card on a standard PC, or require a vendor tool to initialize it.
- **Initialization:** Some controllers require a card to be formatted or initialized by the controller or engineering software before use.

#### Cloning and Deployment Workflow

```mermaid
flowchart TD
    A["Engineering PC: build and validate project"] --> B["Write project to memory card"]
    B --> C["Insert card into target CPU"]
    C --> D["CPU powered with STOP or startup transfer setting"]
    D --> E{"Transfer method"}
    E -->|"Automatic at startup"| F["CPU copies project from card to internal memory"]
    E -->|"Manual command"| G["Operator triggers copy via switch or software"]
    F --> H["Verify version and checksum"]
    G --> H
    H --> I["Remove card or leave it per procedure"]
    I --> J["Start CPU and test"]
```

**Key practices:**

- Verify the target hardware type and firmware version are compatible with the project before transfer.
- Confirm whether the transfer overwrites retentive data, as the behavior depends on the platform.
- Document whether the card must remain installed in operation.
- Test the full cloning procedure on a spare CPU before relying on it.

#### Data Logging to a Memory Card

Logging files are typically CSV or a vendor format, written by the program or by a built-in logging function.

**Example**

A Structured Text routine builds one CSV line per batch for a logging function. The write function is a vendor-specific placeholder:

```pascal
PROGRAM BatchLog
VAR
    BatchComplete   : BOOL;
    BatchEdge       : R_TRIG;
    BatchID         : DINT;
    Temperature     : REAL;
    Weight          : REAL;
    LogLine         : STRING[120];
    WriteRequest    : BOOL;
END_VAR

BatchEdge(CLK := BatchComplete);

IF BatchEdge.Q THEN
    // Format one CSV record: ID, temperature, weight
    LogLine := CONCAT(DINT_TO_STRING(BatchID), ',');
    LogLine := CONCAT(LogLine, REAL_TO_STRING(Temperature));
    LogLine := CONCAT(LogLine, ',');
    LogLine := CONCAT(LogLine, REAL_TO_STRING(Weight));
    WriteRequest := TRUE;   // Triggers a vendor-specific file-write block
END_IF;
END_PROGRAM
```

**Output**

On each rising edge of `BatchComplete`, one record such as `1042,78.4,512.7` is prepared and a write request is raised. Writes occur once per batch, which limits wear on the card. String functions and file-write blocks vary by platform, so confirm their names and parameters.

#### Card Capacity Calculations

The storage required for logging is:

$$S_{log} = R \cdot L \cdot T_{ret}$$

where $R$ is the number of records per day, $L$ is the average record length in bytes, and $T_{ret}$ is the retention period in days.

**Example**

A line logs one record every 10 seconds, 24 hours a day. Each record averages 120 bytes, and the plant requires 90 days of retention.

$$R = \frac{86400}{10} = 8640\text{ records/day}$$



$$S_{log} = 8640 \times 120 \times 90 = 93{,}312{,}000\text{ bytes}$$

**Output**

The log needs about 93.3 MB (about 89 MiB), well within a 1 GB card. [Inference] File system overhead, cluster size, file headers, and partial-cluster waste add to this figure, so apply a margin of at least 30 to 50 percent. Many small files waste more space than one large file, because of cluster rounding.

#### Card Endurance Estimation

A simple lifetime model for card Flash is:

$$L_{card} = \frac{E \cdot C}{W_{day} \cdot A}$$

where $E$ is the program/erase endurance per block, $C$ is the card capacity in bytes, $W_{day}$ is the data written per day in bytes, and $A$ is the write amplification factor (greater than or equal to 1). The result is in days, assuming ideal wear leveling across the whole card.

**Example**

A 2 GB (2,000,000,000 bytes) pSLC card has $E = 30{,}000$ cycles. The system writes $W_{day} = 200$ MB per day (200,000,000 bytes) with $A = 4$.

$$L_{card} = \frac{30{,}000 \times 2{,}000{,}000{,}000}{200{,}000{,}000 \times 4} = \frac{6.0 \times 10^{13}}{8.0 \times 10^{8}} = 75{,}000\text{ days}$$

**Output**

The estimate is about 75,000 days, or roughly 205 years, so wear-out is not the limiting factor for this load. [Unverified] Real cards fail from other causes (power-loss corruption, contact wear, retention loss, controller faults) long before ideal wear-out, and consumer cards may have an endurance of only hundreds to a few thousand cycles. Treat this model as an upper bound.

#### Handling and Reliability Practices

- **Safe removal:** Stop logging or use the controller's eject function before removing a card, because removal during a write can corrupt the file system.
- **Power-loss behavior:** Writes in progress during a power failure can corrupt files. Close files after each record or batch where the platform allows it.
- **Write throttling:** Buffer data in RAM and write in blocks, not one record per scan.
- **File rotation:** Create a new file per day or per size limit, and delete or archive old files to prevent a full card.
- **Free-space monitoring:** Monitor remaining space and raise an alarm before the card fills.
- **Periodic replacement:** Replace cards on a maintenance schedule in critical installations.
- **Physical protection:** Use the card slot cover, and keep the card dry and free from contamination.
- **Write protect:** Use the write-protect switch (where present) for cards that must stay read-only.
- **Spare cards:** Keep tested spare cards with the current project image.

### Part 2: Firmware

#### What Firmware Contains

| Component | Function |
| --- | --- |
| Bootloader | Initial startup code that checks and loads the main firmware, and often provides a recovery mode |
| Operating system or real-time kernel | Task scheduling, memory management, interrupt handling |
| Runtime engine | Executes the IEC 61131-3 program |
| System library | Built-in instructions, timers, counters, math, PID, and communication blocks |
| Communication stacks | TCP/IP, fieldbus, web server, OPC UA, and similar services |
| Diagnostics and logging | Event logs, error reporting, module status |
| Security services | User authentication, certificates, encryption, and secure boot (on many current CPUs) |
| Hardware abstraction | Drivers for the backplane, I/O, memory card, and ports |

#### Firmware Layers

```mermaid
flowchart TD
    A["Hardware: processor, memory, ports"] --> B["Bootloader"]
    B --> C["Operating system / real-time kernel"]
    C --> D["Runtime engine and system library"]
    C --> E["Communication stacks and services"]
    D --> F["User program (IEC 61131-3)"]
    E --> F
    F --> G["Process I/O and network data"]
```

#### Where Firmware Resides

- **Internal Flash:** The usual location. The CPU runs from Flash or copies firmware into RAM at startup.
- **Dual-bank Flash:** Two firmware slots allow the new image to be written to the inactive bank, with a switch after verification. [Inference] This supports rollback on platforms that implement it, but support varies.
- **Memory card:** Some platforms hold the firmware image or update file on the card.
- **Module firmware:** Each intelligent module (communication, motion, analog, drive) has its own firmware, which the CPU or engineering software may update separately.

#### Firmware Versioning

Firmware versions typically follow a pattern such as `major.minor.patch` (for example `V4.5.2`), though formats differ. Hardware revisions may also have product-version or hardware-version numbers.

| Change Type | Typical Scope | Risk |
| --- | --- | --- |
| Patch (bug fix) | Corrects defects and sometimes security issues | Low, but may alter timing or edge behavior |
| Minor release | Adds features or instructions | Moderate, may add new configuration options |
| Major release | Architecture or compatibility changes | Higher, may require a new engineering software version or project conversion |

[Inference] Release notes from the manufacturer describe compatibility with engineering software, modules, and projects. Read them before every update.

#### Compatibility Matrix

A system has several components whose firmware must work together:

| Component | Must Match or Be Compatible With |
| --- | --- |
| CPU firmware | Engineering software version, project version, and module firmware |
| Communication module firmware | CPU firmware and the network protocol version |
| I/O module firmware | CPU firmware and the hardware configuration |
| HMI firmware and runtime | Controller communication driver and project |
| Drive and motion module firmware | Controller firmware and motion library |
| Engineering software | Firmware in all target devices |

Maintain a written compatibility matrix that lists the approved version of each component.

**Example**

| Component | Installed Version | Approved Version | Status |
| --- | --- | --- | --- |
| CPU | V4.5.2 | V4.5.2 | Match |
| Ethernet module | V3.1.0 | V3.2.1 | Update required |
| Analog input module | V2.0.4 | V2.0.4 | Match |
| HMI runtime | V17.0 | V17.0 | Match |

**Output**

The matrix shows one deviation, the Ethernet module, which must be updated to V3.2.1 before the system is released.

### Firmware Update Methods

| Method | Description | Typical Use |
| --- | --- | --- |
| Engineering software | Firmware is loaded from the PC over Ethernet, USB, or serial | Most common method |
| Memory card | The image is placed on a card, which the CPU reads at startup or on command | Updates in the field without a PC |
| Web interface | Firmware file uploaded through the controller's web server | Convenient for remote or networked devices |
| Dedicated update tool | Vendor utility that discovers devices and updates them | Updating many devices at once |
| Fieldbus or network update | A master or tool pushes firmware to modules over the network | Module updates in distributed systems |
| Remote or over-the-air (OTA) | Update delivered over a remote connection or cellular link | Remote installations, with strict security needs |
| Factory service | Device returned to the manufacturer | Major updates or damaged firmware |

#### Firmware Update Procedure

```mermaid
flowchart TD
    A["Read release notes and compatibility info"] --> B["Back up project, configuration, and retentive data"]
    B --> C["Check update file integrity and authenticity"]
    C --> D["Plan downtime and put process in safe state"]
    D --> E["Verify stable power supply and network"]
    E --> F["Start update: do not interrupt"]
    F --> G["Wait for completion and reboot"]
    G --> H{"Update successful?"}
    H -->|"Yes"| I["Verify version, diagnostics, and communication"]
    H -->|"No"| J["Follow recovery procedure"]
    I --> K["Restore or verify project and data"]
    K --> L["Functional test and record the change"]
```

**Pre-update checklist:**

1. Read the manufacturer's release notes, including known issues, prerequisites, and required update order.
2. Back up the project, hardware configuration, retentive data, recipes, and any card contents.
3. Download the firmware only from the manufacturer's official source, and verify its checksum or signature where provided.
4. Confirm the update order for multiple components (commonly engineering software first, then CPU, then modules, then HMI), and follow the vendor's stated order.
5. Schedule a maintenance window, and place the process in a safe state.
6. Make sure power is stable (consider a UPS), and the connection is reliable. An interrupted update can leave the device unusable.
7. Prepare a rollback plan and the previous firmware file.

**Post-update checklist:**

1. Confirm the new version number in the device diagnostics.
2. Check the diagnostic buffer for errors or warnings.
3. Verify the hardware configuration and communication links.
4. Check that retentive data and the project are intact, and restore from backup if not.
5. Measure the scan time and compare with the pre-update value, as firmware changes can alter timing.
6. Run a functional test of critical sequences and safety functions.
7. Update the compatibility matrix and the change log.

#### Update Behavior of Memory and Retained Data

Firmware updates can reset the CPU to its factory state on some platforms. The project in load memory, retentive data, IP configuration, and user accounts may or may not survive. [Inference] Behavior depends on the platform and on the size of the version jump, so assume that anything may be erased until the manual states otherwise.

### Firmware Integrity, Rollback, and Recovery

#### Integrity Mechanisms

- **Checksums and hashes:** Detect corruption of the image file or the stored firmware.
- **Digital signatures:** Verify that the image was issued by the manufacturer.
- **Secure boot:** The bootloader checks the signature of the firmware before running it. [Inference] This is more common on newer controllers than on older ones.
- **Version checks:** Some controllers refuse downgrades or unsupported version jumps.

#### Rollback Strategies

| Strategy | Description | Notes |
| --- | --- | --- |
| Dual-bank rollback | Automatic return to the previous bank on a failed start | Hardware and firmware dependent |
| Manual downgrade | Reload the older image using the standard update method | May be blocked by anti-rollback protection |
| Card-based recovery | Boot from a recovery image on a card | Provided by some platforms |
| Bootloader recovery mode | A special startup mode that accepts a firmware image over a port | Used when the main firmware is damaged |
| Factory repair | Return to the manufacturer | Last resort |

#### If an Update Fails

1. Do not repeatedly power-cycle unless the manual instructs this.
2. Check the indicator LEDs and the vendor's documented fault patterns.
3. Retry the update using the recommended method and a known-good file.
4. Use the bootloader or recovery mode if the manual provides one.
5. Contact the manufacturer's support if recovery fails.

### Part 3: Interaction Between Memory Cards and Firmware

#### Card-Based Firmware Update Flow

A typical card-based update proceeds as follows:

1. Copy the firmware file to the card using the structure required by the vendor (specific folder or file name).
2. Insert the card into the CPU.
3. Trigger the update by a switch position, a power cycle, or a command, depending on the platform.
4. The CPU reads the file, verifies it, and writes it to Flash.
5. The CPU reboots, and the card is removed or left in place per the procedure.

[Inference] If the card remains inserted with the update file present, some platforms may attempt the update again at the next startup. Follow the manual's instructions on card removal.

#### Version Pairing Between Project and Firmware

A project built for a specific firmware version may not load on a CPU with an older firmware. Newer firmware generally loads projects from older engineering versions, but the reverse is often not true. [Inference] Check the compatibility documentation, since the supported direction of compatibility varies.

#### Storing Version Metadata on the Card

Maintaining a small text file on the transfer card with the project name, version, date, firmware requirement, and checksum helps technicians confirm they have the correct image.

**Example**

```text
Project:        PackagingLine_A
Project version: 2.7.1
Build date:     2026-10-18
CPU type:       <approved CPU model>
Required firmware: V4.5.2 or later (validated on V4.5.2)
Retentive data: Not included
Checksum:       <value computed by the engineering tool>
Approved by:    <name>, <date>
```

### Security Considerations

- **Authenticity:** Install only firmware obtained from the manufacturer or an authorized distributor.
- **Integrity:** Verify checksums or signatures before installing.
- **Access control:** Restrict who can perform firmware updates, and require authentication for the web interface and update tools.
- **Card security:** Cards can be copied, so apply know-how protection or encryption to the project, and control physical access to the card slot.
- **Removable media risk:** Treat cards and USB sticks as potential malware carriers. Scan them with an approved workstation, and avoid using unmanaged devices.
- **Disable unused update paths:** Turn off the web-based update or the card update function where they are not needed, if the platform allows it.
- **Remote updates:** Use encrypted, authenticated channels, and limit exposure through a secure remote-access solution.
- **Vulnerability management:** Track manufacturer security advisories, and plan updates through change control. Standards such as IEC 62443 provide a framework.
- **Auditing:** Record who updated what and when.

[Inference] Available security features vary widely, and older controllers may lack signature checking or access control. Compensating controls such as physical security and network segmentation are then essential.

### Diagnostics and Monitoring

- **Card status:** Presence, capacity, free space, write protection, and error state, available through the diagnostic buffer or system tags.
- **File system errors:** Reports of a corrupted or unreadable card.
- **Firmware version tags:** Many controllers expose the installed firmware version through system information or tags, which allows automated version auditing.
- **Diagnostic buffer:** Time-stamped events for card insertion and removal, update start and end, and version mismatches.
- **LEDs:** Indicate card activity, update in progress, or fault patterns.
- **Asset management tools:** Software that reads firmware versions from many devices and compares them with an approved baseline.

**Example**

A Structured Text routine checks the card state and free space. The inputs are generic placeholders for vendor-specific system values:

```pascal
PROGRAM CardMonitor
VAR
    CardPresent     : BOOL;    // From a system status tag
    CardFreeBytes   : ULINT;   // From a system status tag
    CardTotalBytes  : ULINT;   // From a system status tag
    FreePercent     : REAL;
    LowSpaceWarn    : BOOL;
    CardMissingAlm  : BOOL;
    MissingTimer    : TON;
END_VAR

IF CardTotalBytes > 0 THEN
    FreePercent := ULINT_TO_REAL(CardFreeBytes) / ULINT_TO_REAL(CardTotalBytes) * 100.0;
ELSE
    FreePercent := 0.0;
END_IF;

LowSpaceWarn := CardPresent AND (FreePercent < 10.0);

MissingTimer(IN := NOT CardPresent, PT := T#5s);
CardMissingAlm := MissingTimer.Q;
END_PROGRAM
```

**Output**

`LowSpaceWarn` is TRUE when less than 10 percent of the card remains free, and `CardMissingAlm` is TRUE if the card is absent for more than 5 seconds. Names and access methods for system status values differ across platforms.

### Common Troubleshooting Scenarios

| Symptom | Likely Cause | Typical Response |
| --- | --- | --- |
| Card not recognized | Unsupported card, wrong format, bad contacts, or the card is not seated | Use a vendor-approved card, reformat per the vendor method, and reseat |
| Project not transferred from card | Wrong folder structure, hardware or firmware mismatch, or the transfer setting is disabled | Check the required file layout, the CPU type, and the version compatibility |
| CPU will not start without the card | The card serves as load memory | Reinstall the card or move the project to internal memory if supported |
| Logging stops unexpectedly | Card full, write-protected, removed, or file system error | Check free space, write protection, and card status, and rotate files |
| Corrupted files after power loss | Card was writing during a power failure | Close files promptly, add power buffering, and use cards with power-loss protection |
| Firmware update refused | Version path not supported, wrong file, or security restriction | Check the update path in the release notes and verify the file |
| CPU in fault after update | Interrupted update or incompatible module firmware | Follow the recovery procedure, and check the compatibility matrix |
| Communication fails after update | Protocol stack changed, configuration reset, or module mismatch | Verify the IP and protocol configuration and module versions |
| Scan time changed after update | Firmware optimization or new background services | Measure, compare, and retune task settings if needed |
| Retentive data lost after update | The update performed a reset | Restore from backup and update the procedure for future changes |
| Card worn out or read-only | Excessive writes, aged card | Replace with an industrial card and throttle writes |

### Design and Selection Guidance

| Factor | Consideration |
| --- | --- |
| Card role | Decide whether the card is a transfer medium, load memory, or logging medium, and design the procedure accordingly |
| Card grade | Use industrial or vendor-qualified cards for continuous logging and harsh environments |
| Capacity | Size for the log volume with margin, and plan file rotation |
| Update strategy | Choose the update method (PC, card, web, network tool) that suits the site's access and change control |
| Rollback capability | Prefer platforms with dual-bank or documented recovery for critical installations |
| Security | Select controllers with signed firmware and access control where required |
| Compatibility management | Maintain a version matrix, and select ecosystems with clear compatibility documentation |
| Remote access | If remote updates are needed, require a secure, authenticated path |
| Lifecycle | Check the firmware support period and the long-term availability of cards |
| Cloning needs | For multiple identical machines, choose a platform with simple card-based deployment |

### Best Practices

- Use industrial or vendor-approved memory cards, and keep tested spares.
- Define in writing what role the card plays and whether it must stay installed.
- Keep a master card or image for each machine, with version metadata and a checksum.
- Throttle writes to the card, buffer in RAM, and rotate or archive files.
- Monitor card presence and free space in the program.
- Eject or stop writing before removing a card.
- Read the release notes before every firmware update, and follow the stated update order.
- Back up the project, configuration, and retentive data before any update.
- Use stable power and a reliable connection during updates.
- Keep a compatibility matrix for every device in the system, and audit it periodically.
- Test firmware updates on a spare or test system before production.
- Measure scan time and verify critical functions after every update.
- Download firmware only from official sources, and verify its integrity.
- Control who can update firmware, and log the activity.
- Keep the previous firmware file available for rollback, where downgrade is supported.
- Scan removable media on a trusted workstation.

### Common Pitfalls

- **Using consumer cards in production:** Higher failure rates and possible rejection by the controller.
- **Assuming the card is not required:** Removing a card that serves as load memory can stop the CPU.
- **Logging every scan:** Rapid wear and file system corruption risk.
- **Removing the card during a write:** Corrupts files or the file system.
- **Skipping release notes:** Missing update-order requirements or known issues.
- **Interrupting a firmware update:** Can leave the device unusable.
- **Updating without a backup:** Lost project or retentive data if the update resets the device.
- **Mismatched firmware across modules:** Communication or diagnostic faults.
- **No compatibility tracking:** Replacement modules arrive with different firmware and cause unexpected behavior.
- **Ignoring timing changes:** Updated firmware alters scan time or task jitter.
- **Leaving an update file on the card:** Unintended repeat updates on some platforms.
- **Unverified firmware sources:** Risk of corrupted or malicious images.
- **Unprotected card slots and update interfaces:** Allow unauthorized program copying or modification.

**Key Points**

- Memory cards extend, back up, transfer, and log data for a PLC, and the card's role determines whether it must stay installed.
- Industrial or vendor-qualified cards offer wider temperature range, better endurance, and fewer compatibility problems than consumer cards.
- Card sizing for logging uses $S_{log} = R \cdot L \cdot T_{ret}$ with a margin for file system overhead, and write throttling protects card life.
- Firmware comprises a bootloader, operating system, runtime, system library, communication stacks, diagnostics, and security services.
- CPU, module, HMI, drive, and engineering software versions must form a compatible set, tracked in a compatibility matrix.
- Updates can be delivered by engineering software, memory card, web interface, network tool, or remote channels, each with its own risks.
- A safe update follows a plan: read release notes, back up, verify the file, ensure stable power, update, then verify version, timing, and function.
- Integrity checks, signatures, secure boot, dual-bank rollback, and recovery modes protect against corrupted or malicious firmware.
- Firmware updates can reset memory, retentive data, or configuration, so assume nothing survives until the documentation says otherwise.
- Always confirm card support, file layouts, update procedures, and compatibility in the manufacturer's documentation.

**Conclusion**

Memory cards and firmware govern how a PLC is commissioned, duplicated, maintained, and secured over its life. Choosing the correct card grade, defining the card's role, and limiting writes protect data integrity, while disciplined firmware management (release-note review, backups, verified images, stable power, compatibility matrices, and post-update testing) protects process continuity. Security controls for removable media and update paths reduce the risk of unauthorized changes. Because card support, file structures, update procedures, rollback features, and compatibility rules differ between products, validate each step against the manufacturer's current documentation and test on non-production hardware before applying changes to a live system.

**Related Topics**

- Memory Types and Retention
- Program Upload, Download, and Online Change
- PLC Backup and Version Control Practices
- Data Logging and Recipe Management
- Secure Boot and Firmware Signing
- PLC Cybersecurity and IEC 62443
- Module Firmware Management in Distributed I/O
- Asset Management and Version Auditing
- Bootloader and Recovery Modes
- CPU Diagnostics and Troubleshooting
- Backplanes, Racks, and Chassis
- Communication Ports and Modules