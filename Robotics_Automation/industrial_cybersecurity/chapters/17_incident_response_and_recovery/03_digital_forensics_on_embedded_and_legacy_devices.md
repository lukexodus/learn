## Digital Forensics on Embedded and Legacy Devices


### Overview

**Digital forensics** is the disciplined acquisition, preservation, analysis, and reporting of digital evidence so that findings are technically sound and defensible. **Embedded and legacy device forensics** applies that discipline to the equipment that dominates industrial environments: programmable logic controllers (PLCs), remote terminal units (RTUs), intelligent electronic devices (IEDs), protection relays, variable frequency drives (VFDs), smart sensors and transmitters, industrial gateways, serial device servers, and older Windows or embedded-OS hosts running unsupported software.

These devices break most assumptions of conventional forensics:

| Assumption in IT Forensics | Reality in Embedded and Legacy ICS Devices |
| --- | --- |
| A disk can be imaged with a write blocker | Storage may be soldered flash, battery-backed RAM, or proprietary memory with no standard interface |
| A full operating system with rich logs exists | Real-time operating system (RTOS) or bare-metal firmware with a small circular event buffer, or no logging at all |
| Memory can be captured with software tools | No agent can be installed; memory may be reachable only through a debug port or vendor tool |
| Powering off is acceptable after acquisition | Power cycling may erase volatile evidence, change controller state, or disrupt the process |
| Standard file systems (NTFS, ext4) | Proprietary or flat memory layouts, sometimes with no file system |
| Time is synchronized and trustworthy | Devices may have no real-time clock, drift heavily, or reset to a default epoch on power loss |
| Tools are widely available | Acquisition often depends on vendor software, proprietary protocols, or hardware debug access |
| The system can be taken offline for imaging | Continuous processes may not tolerate removal from service |

**Key Points**

- The forensic objective in ICS is usually to answer specific questions: *Was this logic modified? Was the firmware altered? What commands were received, and from where? What was the process state at the time?* Complete bit-for-bit imaging of every device is often neither possible nor necessary.
- The guiding rule is **safety first, then process stability, then evidence**. Evidence collection must never compromise safe operation.
- Much of the best evidence lives **outside** the embedded device: network captures, engineering workstation artifacts, historian data, and upstream logs. Device-level forensics is often a verification step rather than the primary source.
- Every acquisition method on an embedded device carries some risk of altering state. That risk must be understood, minimized, documented, and approved.

### Forensic Principles Adapted for ICS

| Principle | Standard Meaning | ICS Adaptation |
| --- | --- | --- |
| **Preservation** | Prevent alteration of evidence | Prefer read-only, passive, and off-device sources; document any unavoidable state change |
| **Order of volatility** | Collect the most volatile evidence first | Capture volatile device state (RAM, running config, diagnostic buffers) only when safe, and before power cycling |
| **Chain of custody** | Track possession and handling | Extend to field devices, removable media, exported logic files, and physical components |
| **Repeatability** | Another examiner can reproduce results | Record tool versions, firmware versions, connection methods, and exact steps |
| **Minimization of footprint** | Avoid altering the system | Note that connecting a vendor tool may itself write logs or change access counters on the device |
| **Documentation** | Contemporaneous record | Photograph cabinets, wiring, switch positions, and displays before touching anything |
| **Legal defensibility** | Findings withstand scrutiny | Coordinate with legal, and document deviations and the rationale for each |
| **Proportionality** | Effort matches significance | Focus on high-consequence controllers and evidence tied to the incident hypothesis |

### The Embedded and Legacy Device Landscape

#### Categories of devices

| Category | Examples | Typical Storage and Memory | Forensic Notes |
| --- | --- | --- | --- |
| **PLCs and PACs** | Siemens S7 family, Rockwell ControlLogix/CompactLogix, Schneider Modicon, Mitsubishi, Omron, Beckhoff | Flash for firmware and logic, RAM for runtime state, sometimes memory card (SD/CF or proprietary) | Logic upload is the primary acquisition method; diagnostic buffers are limited; memory cards can be imaged |
| **RTUs and gateways** | Utility and pipeline RTUs, cellular and radio gateways | Flash-based, often Linux or RTOS | Some run embedded Linux, allowing shell-based collection if approved |
| **IEDs and protection relays** | Substation relays, meters, bay controllers | Non-volatile settings memory, event and oscillography records | Event records and sequence-of-events (SOE) logs are high-value and time-stamped |
| **DCS controllers** | Vendor-specific distributed control platforms | Proprietary, redundant | Redundant partners may hold an unaltered copy for comparison; vendor support usually required |
| **Safety controllers (SIS)** | Safety PLCs and logic solvers | Certified firmware and logic, strict access control | Highest sensitivity; acquisition only with process safety authorization and vendor guidance |
| **HMI panels** | Embedded Windows CE/Embedded Compact, Linux panels | Flash, sometimes removable storage | Project files, cached credentials, and runtime logs |
| **Drives and motor controllers** | VFDs, soft starters | Parameter memory | Parameter changes and fault logs can reveal tampering |
| **Smart instruments** | HART, Foundation Fieldbus, Profibus/PROFINET field devices | Small non-volatile parameter memory | Parameter and calibration records; limited log capacity |
| **Network and serial infrastructure** | Industrial switches, protocol converters, terminal servers | Config flash, small logs | Configuration and MAC/ARP tables; syslog if enabled |
| **Legacy Windows hosts** | Windows XP/7/Server 2003-2008 running SCADA or engineering software | Standard disks, but unsupported OS and fragile software | Standard imaging possible but applications may be sensitive to downtime; hardware may be old and failure-prone |
| **Legacy Unix/VMS/proprietary hosts** | Older DCS servers, historians | Proprietary file systems and formats | Requires specialized knowledge and media |

#### What "legacy" means for forensics

A legacy device is one that is beyond vendor support, runs an outdated OS or firmware, uses obsolete interfaces (serial RS-232/485, parallel, SCSI, IDE, proprietary buses), or depends on software that no longer installs on modern systems. Legacy status creates additional forensic problems:

- Modern imaging hardware may lack compatible interfaces.
- Original vendor tools may only run on old operating systems, which must be preserved in virtual machines or dedicated hardware.
- Documentation and vendor knowledge may be gone.
- Failing components (electrolytic capacitors, spinning disks, batteries) make each power-up a risk.
- Time and date handling may be incorrect (for example, year-2000 or epoch-rollover workarounds).

### Where Evidence Lives in an ICS Incident

Because device-level evidence is limited, a sound investigation triangulates across many sources.

```mermaid
flowchart TD
    subgraph EXT["External to the Device (preferred, lower risk)"]
        N["Network captures and flow data<br/>(SPAN/TAP, sensors)"]
        F["Firewall, switch, VPN logs"]
        EWS["Engineering workstation artifacts<br/>(projects, tool logs, credentials)"]
        H["Historian and alarm/event journals"]
        A["Authentication and remote-access logs"]
        B["Backups and change records<br/>(known-good baselines)"]
        P["Physical evidence<br/>(CCTV, badge logs, cabinet seals)"]
    end
    subgraph DEV["On the Device (higher risk, targeted)"]
        L["Controller logic and configuration<br/>(upload/export)"]
        FW["Firmware image and version"]
        D["Diagnostic buffer and event log"]
        R["Runtime state and registers<br/>(volatile)"]
        M["Removable media (SD/CF, USB)"]
        I["Hardware-level interfaces<br/>(JTAG, UART, flash chip)"]
    end
    N --> Q["Investigative questions<br/>What changed? By whom? From where?<br/>What did the process do?"]
    F --> Q
    EWS --> Q
    H --> Q
    A --> Q
    B --> Q
    P --> Q
    L --> Q
    FW --> Q
    D --> Q
    R --> Q
    M --> Q
    I --> Q
```

**Key Points**

- Start with external sources, since they are lower risk and often answer the key questions (who connected, what commands were sent, when).
- Use device-level acquisition to **confirm and detail** what the external evidence suggests, or when the device itself is the suspected point of compromise.
- Compare against **known-good baselines** (approved logic, vendor firmware hashes, configuration backups). Without a baseline, distinguishing tampering from legitimate configuration is difficult.

### Acquisition Approaches for Embedded Devices

Acquisition methods are ordered here from least to most invasive. Each step up increases evidentiary depth and also risk.

| Level | Method | Description | Risk | Skill/Equipment |
| --- | --- | --- | --- | --- |
| **1** | External and passive | Network capture, log export, historian data, engineering workstation analysis | Very low | Standard |
| **2** | Non-intrusive device interrogation | Reading identification data, firmware version, and diagnostic buffer via vendor tools or protocol queries | Low to moderate; depends on device and protocol | Vendor tools, protocol knowledge |
| **3** | Logic and configuration upload | Using engineering software to read the program and configuration from the device | Moderate; may modify access logs or briefly load the CPU | Vendor software, trained engineer |
| **4** | Media imaging | Imaging removable storage (SD/CF cards, USB) or panel storage with write protection | Low to moderate | Write blockers, imaging tools |
| **5** | Debug and management interfaces | Using UART/serial console, embedded web server, SSH, or SNMP for read-only data collection | Moderate; may alter state or trigger behaviors | Interface knowledge |
| **6** | Hardware-level acquisition | JTAG/SWD access, or chip-off, ISP, or direct flash reading | High; may be destructive or require removal from service | Specialized lab, electronics skills |
| **7** | Firmware extraction and reverse engineering | Dumping firmware for offline analysis | High effort; may be legally restricted (licensing, terms of use) | Reverse engineering expertise |

#### Level 1: External and passive sources

Prioritize collection of:

- Full packet capture and protocol logs covering the incident window (from OT monitoring sensors and TAPs).
- Firewall, switch, router, VPN, jump host, and remote-access logs.
- Authentication logs for accounts that touched the OT environment.
- Historian and SCADA alarm/event journals, including operator action logs.
- Engineering workstation disk and memory images (where safe), including project files, vendor tool logs, recent-file lists, and USB history.

These are collected using standard forensic methods and are typically more productive than early device-level work.

#### Level 2: Non-intrusive device interrogation

Many controllers expose identification and status information through documented protocols.

**Example**

Querying a Siemens S7 controller's identification with a read-only library (illustrative; validate against the specific device and use only in approved circumstances):

```python
# Requires: pip install python-snap7
# Read-only identification query. Even read operations load the CPU
# and are logged by some devices; obtain operations approval first.
import snap7

client = snap7.client.Client()
try:
    client.connect("10.20.1.22", 0, 1)          # rack 0, slot 1 (varies by model)
    info = client.get_cpu_info()
    state = client.get_cpu_state()
    print("Module type :", info.ModuleTypeName.decode().strip("\x00"))
    print("Serial      :", info.SerialNumber.decode().strip("\x00"))
    print("AS name     :", info.ASName.decode().strip("\x00"))
    print("CPU state   :", state)
finally:
    client.disconnect()
```

**Output**

```text
Module type : CPU 315-2 PN/DP
Serial      : S C-XXXXXXXXXXXX
AS name     : PLC-BOILER-01
CPU state   : S7CpuStatusRun
```

**Cautions**

- Even a read request consumes controller resources and may be recorded by the device. On some legacy CPUs, connection attempts can affect scan time or occupy a limited number of communication resources [Inference: behavior varies by model and firmware; validate in a lab first].
- Record the exact time, host, tool, and version used to query the device, and the raw output.
- Do not use active enumeration tools (for example, general-purpose port scanners) on production controllers.

#### Level 3: Logic and configuration upload

Uploading logic from a controller to an engineering workstation is often the central forensic act: it preserves the code as it currently exists and enables comparison against the baseline.

**Procedure outline**

1. Obtain operations and process safety approval, and confirm the controller is in a stable state.
2. Use a **clean, dedicated forensic engineering workstation** with the correct vendor software version, not the possibly compromised production engineering workstation.
3. Connect through an approved, monitored path. Capture the network traffic of the upload session for the record.
4. Perform a **read-only upload** (do not perform any "synchronize," "download," or "compile and download" operation).
5. Save the uploaded project to write-protected storage and calculate cryptographic hashes.
6. Export the project to a neutral, human-readable form where the vendor tool supports it (for example, XML, PLCopen XML, text listing), and store both native and exported forms.
7. Compare with the baseline (see the comparison section).

**Cautions**

- Some platforms require the controller to be in a particular mode for upload, and some uploads flag the project as "modified" or change a timestamp.
- Uploaded logic may not include comments, symbolic names, or block structure that were present in the original source project, since compiled code often omits them. Comparison must therefore be performed carefully (compare compiled or block-level content, not only source text).
- Adversaries can conceal changes. Logic-hiding techniques and modified reporting of the running program to engineering tools have been publicly discussed in ICS research and reported in historical incidents [Inference: prevalence and specifics vary]. Independent verification of high-consequence controllers should be considered.

#### Level 4: Media imaging

Removable storage (SD/CF cards, USB drives, panel flash) is often easier to image than the device itself.

**Example**

Imaging a memory card with a hardware write blocker and verifying the hash:

```bash
# Identify the device node (verify carefully before proceeding)
lsblk -o NAME,SIZE,MODEL,TRAN

# Create a forensic image; conv=noerror,sync retains offset alignment on read errors
sudo dc3dd if=/dev/sdb of=/evidence/PLC-Boiler-01_sdcard.dd \
    hash=sha256 log=/evidence/PLC-Boiler-01_sdcard.log \
    bs=4M

# Independent verification of the acquired image
sha256sum /evidence/PLC-Boiler-01_sdcard.dd
```

**Output**

```text
dc3dd 7.2.646 started at 2025-01-15 04:12:07 +0000
compiled options: ...
input file: /dev/sdb
output file: /evidence/PLC-Boiler-01_sdcard.dd
 1024+0 records in ... 
 [ok] hash sha256 = 9d2c...e41a
dc3dd completed at 2025-01-15 04:14:31 +0000
9d2c...e41a  /evidence/PLC-Boiler-01_sdcard.dd
```

The device removal should be coordinated with operations, since removing a memory card from a running controller may cause a fault, mode change, or loss of retained data.

#### Level 5: Debug and management interfaces

Many embedded devices expose management interfaces that can provide evidence.

| Interface | Potential Evidence | Notes |
| --- | --- | --- |
| **Embedded web server** | Configuration, event logs, user lists, firmware version | Use read-only accounts; note the session in network capture |
| **SSH/Telnet console** | Shell access on Linux-based RTUs and gateways; system logs, running processes, network configuration | Prefer read-only commands; avoid commands that write or restart services |
| **SNMP** | System info, interface counters, ARP tables | Use SNMPv3 read-only where available |
| **UART / serial console** | Boot logs, bootloader menus, root shells on some devices | Requires physical access and careful electrical handling (voltage levels, pinout) |
| **Vendor diagnostic ports** | Diagnostic buffers and event logs | Vendor-specific procedures |
| **FTP/TFTP configuration exports** | Configuration and backup files | Verify authentication and record activity |

**Example**

Read-only evidence collection from an embedded-Linux gateway over SSH, saved with hashes (only after approval, and using a forensic account):

```bash
#!/usr/bin/env bash
# Read-only triage collection for an embedded Linux RTU/gateway.
# Output is written to the examiner's evidence share, never to the device.
set -euo pipefail
HOST="10.20.4.15"
OUT="/evidence/GW-NORTH-07/$(date -u +%Y%m%dT%H%M%SZ)"
mkdir -p "$OUT"

cmds=(
  "date -u; uptime"
  "uname -a; cat /etc/os-release"
  "ps w"
  "netstat -tunap 2>/dev/null || ss -tunap"
  "ip addr; ip route; arp -a"
  "cat /etc/passwd; cat /etc/group"
  "ls -la /etc/cron* /var/spool/cron 2>/dev/null"
  "mount"
  "dmesg | tail -n 200"
  "tail -n 500 /var/log/messages 2>/dev/null"
)

for i in "${!cmds[@]}"; do
  echo "### ${cmds[$i]}" >> "$OUT/collection.txt"
  ssh -o BatchMode=yes forensic_ro@"$HOST" "${cmds[$i]}" >> "$OUT/collection.txt" 2>&1 || true
done

sha256sum "$OUT/collection.txt" | tee "$OUT/collection.txt.sha256"
```

Running commands on the device modifies volatile state (process table, shell history, logs), so each command and its time should be recorded, and the number of commands should be kept to what the investigation needs.

#### Level 6: Hardware-level acquisition

When software interfaces are unavailable or untrusted, hardware techniques may be needed.

| Technique | Description | Considerations |
| --- | --- | --- |
| **JTAG / SWD** | Debug interfaces on many microcontrollers allow memory and register reads | May be disabled by fuses or lock bits; requires pin identification; risk of halting the CPU |
| **UART console** | Serial debug output and sometimes shell access | Low risk if levels are matched; may expose bootloader options |
| **In-system programming (ISP) / SPI/I²C flash read** | Reading flash while on the board using clips or probes | Board may need to be powered or held in reset; risk of bus contention |
| **Chip-off** | Desoldering the flash chip and reading it in a programmer | Destructive to the device; last resort; requires expertise and a lab |
| **Bus sniffing** | Logic analyzer on internal buses | Advanced; captures runtime behavior |

**Key Points**

- Hardware-level work should be performed on a **spare or decommissioned identical unit** for practice, and on the evidence device only by qualified personnel with process owner approval.
- Some devices implement read-out protection, secure boot, or encrypted storage. Circumventing these protections may be legally restricted and technically infeasible.
- Chip-off and similar destructive methods usually mean the device is removed from service and replaced, so recovery planning (spare units, tested backups) must be in place first.

#### Level 7: Firmware extraction and analysis

Firmware analysis can reveal implants, modified functionality, or backdoors.

**Typical workflow**

1. Obtain the firmware image via a vendor-supported export, from a memory card, via a hardware read, or from the vendor's official distribution for comparison.
2. Compute hashes and compare against vendor-published or previously recorded hashes.
3. Unpack the image with tools such as `binwalk`, `unblob`, or vendor-specific utilities.
4. Analyze file systems, configuration files, startup scripts, and binaries. For binaries, use disassemblers/decompilers (Ghidra, IDA, radare2).
5. Compare against a known-good image using binary diffing.

**Example**

Comparing a suspect firmware image with a vendor reference image:

```bash
# Hash comparison
sha256sum vendor_fw_v2.5.0.bin suspect_fw_dump.bin

# Structural extraction for offline review
binwalk -e suspect_fw_dump.bin
binwalk -e vendor_fw_v2.5.0.bin

# Recursive diff of extracted filesystems
diff -rq _vendor_fw_v2.5.0.bin.extracted/ _suspect_fw_dump.bin.extracted/
```

**Output**

```text
a1b2...c3d4  vendor_fw_v2.5.0.bin
f9e8...7a6b  suspect_fw_dump.bin
Files _vendor_fw_v2.5.0.bin.extracted/squashfs-root/etc/rc.local and _suspect_fw_dump.bin.extracted/squashfs-root/etc/rc.local differ
Only in _suspect_fw_dump.bin.extracted/squashfs-root/usr/sbin: telnetd_alt
```

Differences do not automatically prove malicious activity. Legitimate configuration, region-specific builds, or unofficial vendor variants can differ, so findings should be validated with the vendor. Reverse engineering of vendor firmware can have license and legal implications, so legal review is advisable.

### Baseline Comparison and Integrity Verification

Forensic conclusions about controller tampering depend on trustworthy baselines.

#### Baseline sources

- Approved project archives from the engineering repository or version control system.
- Vendor-signed firmware and hash lists.
- Configuration backups made after the last approved change (linked to change records).
- Redundant controller partners (in redundant pairs, the standby may hold an unaltered copy).
- "Golden" configurations from commissioning documentation.

#### Comparison methods

| Method | What It Detects | Limits |
| --- | --- | --- |
| **Hash comparison** of exported project or firmware | Any change in file content | Uploaded projects may differ in metadata even when logic is identical, causing false positives |
| **Block-level or rung-level diff** using vendor comparison tools | Modified logic blocks, added or removed routines | Depends on tool capabilities and what the controller retains |
| **Structural export diff** (XML, PLCopen, text) | Specific logic changes | Requires a normalized export |
| **Parameter and configuration comparison** | Changed setpoints, alarm limits, I/O configuration, communication settings | Legitimate tuning changes appear as differences |
| **Behavioral comparison** | Differences in runtime behavior against a simulation | Requires a simulation model |
| **Firmware hash and version verification** | Modified or unauthorized firmware | Requires trusted reference hashes |

**Example**

A Python sketch comparing two normalized logic exports at the block level (illustrative; real formats and parsers depend on the platform):

```python
import hashlib
import xml.etree.ElementTree as ET

def block_hashes(xml_path):
    """Return {block_name: sha256_of_normalized_block_text} from a PLC XML export."""
    tree = ET.parse(xml_path)
    hashes = {}
    for block in tree.getroot().iter("Block"):        # element name is illustrative
        name = block.get("Name")
        # Normalize: strip whitespace and drop volatile attributes such as timestamps
        for el in block.iter():
            el.attrib.pop("LastModified", None)
        text = ET.tostring(block, encoding="unicode")
        text = "".join(text.split())
        hashes[name] = hashlib.sha256(text.encode()).hexdigest()
    return hashes

baseline = block_hashes("baseline_PLC-Boiler-01.xml")
current  = block_hashes("uploaded_PLC-Boiler-01.xml")

added    = sorted(set(current) - set(baseline))
removed  = sorted(set(baseline) - set(current))
modified = sorted(k for k in baseline.keys() & current.keys()
                  if baseline[k] != current[k])

print("Added blocks   :", added)
print("Removed blocks :", removed)
print("Modified blocks:", modified)
```

**Output**

```text
Added blocks   : ['FC999_HIDDEN_WRITE']
Removed blocks : []
Modified blocks: ['OB1_MAIN', 'FB12_FEEDWATER_CTRL']
```

Modified and added blocks then require review by a control engineer to interpret what the changes do to process behavior.

### Legacy Windows and Proprietary Host Forensics

Legacy HMIs, engineering workstations, and historians often run unsupported operating systems. They can be forensically examined with mostly conventional techniques, but constraints apply.

#### Acquisition considerations

| Concern | Approach |
| --- | --- |
| **Fragile hardware** | Minimize power cycles; image once and work from the image; keep spare hardware where possible |
| **Old interfaces (IDE, SCSI, parallel ATA)** | Maintain compatible adapters and controllers, or use a write-blocked bridge; some very old drives need specialized hardware |
| **Encrypted or proprietary disks** | Determine before shutdown whether disk encryption is active |
| **Live versus dead acquisition** | Prefer live capture of volatile data (memory, running processes, network connections) when the host can be safely touched; then image the disk |
| **Memory capture on old OS** | Modern memory acquisition tools may not support Windows XP or 2003; use compatible older tools, or hardware-based capture, and validate |
| **Unsupported software** | Preserve the exact application and OS environment (for example, as a virtual machine image) to allow later analysis |
| **Time zone and clock issues** | Record system time offset against a trusted reference at acquisition time |
| **Downtime tolerance** | Plan imaging for maintenance windows, or use a redundant or standby host |

**Example**

Recording clock offset and performing a live triage collection on a Windows host (illustrative; adjust to the OS version):

```text
:: Run from trusted external media, output to external evidence drive E:
date /t & time /t
echo Reference time (from trusted source): <record manually>
systeminfo > E:\evidence\systeminfo.txt
tasklist /v > E:\evidence\tasklist.txt
netstat -ano > E:\evidence\netstat.txt
ipconfig /all > E:\evidence\ipconfig.txt
wevtutil epl Security E:\evidence\Security.evtx
wevtutil epl System E:\evidence\System.evtx
```

On very old Windows versions, the command-line utilities differ (for example, `wevtutil` is absent before Vista; event logs are `.evt` files). Examiners must adapt to the actual OS version.

#### High-value artifacts on legacy Windows ICS hosts

- Event logs (Security, System, Application) and any vendor application logs.
- SCADA/HMI project files, runtime databases, alarm and operator action logs.
- Engineering software project directories, recent-file lists, and backup folders.
- Registry hives (persistence, USB device history, RDP and network shares).
- Prefetch, Shimcache/Amcache, and jump lists, where the OS supports them.
- Scheduled tasks, services, and startup items.
- Cached credentials and stored connection profiles.
- Browser history and downloads (often used by vendors and adversaries alike).
- Removable media artifacts (USBSTOR, setupapi logs).
- Remote access tool artifacts (RDP, VNC, vendor remote tools).

### Time and Timeline Challenges

Reliable timelines are the backbone of an investigation, but embedded devices are notorious for unreliable time.

| Problem | Example | Mitigation |
| --- | --- | --- |
| **No real-time clock** | Device resets to a default date at power-up | Use externally observed timestamps (network sensor, historian) |
| **Clock drift** | Device clock deviates by minutes or hours | Record offset against a trusted time source; correct in analysis |
| **Different time bases** | Local time versus UTC; daylight saving changes | Normalize all times to UTC and record original values |
| **Time set by the attacker** | Adversary alters clock to confuse logs | Cross-correlate with multiple independent time sources |
| **Time synchronization events** | NTP/PTP corrections cause discontinuities | Note sync events in the timeline |
| **Coarse or relative timestamps** | Uptime counters or scan-cycle counters instead of wall time | Map to absolute time using known anchor events |
| **Circular buffers** | Oldest events overwritten | Prioritize early export; note gaps |

Correcting a device timestamp to UTC using a measured offset can be expressed as:

$$t_{UTC} = t_{device} - \Delta t_{offset}$$

where $\Delta t_{offset}$ is the difference between the device clock and a trusted reference measured at acquisition. If the device clock drifts linearly over an interval, a drift-corrected estimate can be written:

$$t_{UTC}(t) \approx t_{device}(t) - \left(\Delta t_0 + r\,(t - t_0)\right)$$

where $\Delta t_0$ is the offset at reference time $t_0$ and $r$ is the estimated drift rate. The linear drift model is an approximation, and real oscillator drift also depends on temperature and aging [Inference].

### Volatile Data and the Order of Volatility

| Volatility | Evidence | ICS Considerations |
| --- | --- | --- |
| **Highest** | CPU registers, cache, runtime process image, current I/O values | Usually only reachable through vendor tools or debug access; capture the running state only when safe |
| **High** | RAM contents, network connections, running processes (on OS-based devices) | Memory capture on OS-based hosts; may be impossible on RTOS controllers |
| **Medium** | Diagnostic buffers, event logs (circular), ARP and MAC tables | Export early; these overwrite quickly |
| **Lower** | Flash-resident logic, configuration, and firmware | Stable across power cycles, but may be changed by a re-download |
| **Low** | Removable media, backups, archived logs | Preserve physically |
| **Lowest** | Physical evidence (labels, wiring, cabinet condition) | Photograph before intervention |

**Warning**

Do not power-cycle, reset, change key-switch position, or re-download logic to a controller for "cleaning" before evidence is captured, unless a safety condition demands it. Also recognize that a controller's mode switch (RUN/PROGRAM/STOP) is itself evidence of an adversary or operator action.

### Safety and Operational Constraints on Forensics

1. **Approval and authority**: Any interaction with a control asset requires approval from the operations lead and, for safety controllers, the process safety authority.
2. **Passive first**: Prefer collection that does not touch the device.
3. **Dedicated forensic tools and workstation**: Do not use potentially compromised engineering systems to interrogate controllers.
4. **Network placement**: Connect forensic tools through approved paths, ideally a segmented forensic VLAN or a monitored engineering port.
5. **Timing**: Schedule invasive acquisition during maintenance windows where possible.
6. **Redundancy awareness**: In redundant systems, acquire from the standby first when available.
7. **Rollback plan**: Have replacement units, verified backups, and a restoration procedure ready before any high-risk step.
8. **Documentation**: Record every action, including failed attempts.
9. **Vendor coordination**: For safety and DCS systems, involve the vendor for supported acquisition and integrity verification.
10. **Human safety**: Working inside energized cabinets creates electrical hazards. Follow lockout/tagout and electrical safety procedures for any physical access.

### Chain of Custody and Documentation

Chain of custody must extend to items that are not typical of IT investigations.

| Item | Documentation |
| --- | --- |
| **Exported logic files** | Source device, exporting workstation, software and version, time, examiner, hash, storage location |
| **Removed memory cards or modules** | Photograph in place, label, seal in anti-static evidence bag, record serial numbers and time |
| **Removed controllers or field devices** | Full photographic record of installation and wiring, tag numbers, serial numbers, seals, and handling record |
| **Network captures** | Sensor identity, capture interval, filter settings, hashes |
| **Engineering workstation images** | Imaging tool, write-blocker, hash, and custody |
| **Vendor-provided data** | Transmission method, hashes, and the vendor contact |

**Example**

A minimal chain-of-custody record:

```text
CHAIN OF CUSTODY
Case ID: 2025-OT-014         Item ID: E-007
Description: SD memory card, PLC-BOILER-01 (Model X300, SN 12345678)
Collected by: A. Examiner    Date/Time (UTC): 2025-01-15 04:05
Collected from: Cabinet C-12, Boiler House    Condition: sealed label intact prior to removal
Photos: IMG_0412-0418
Hash of forensic image: sha256 9d2c...e41a
---------------------------------------------------------------
Date/Time (UTC)   From            To              Purpose               Signature
2025-01-15 04:05  A. Examiner     Evidence locker Storage               A.E.
2025-01-16 09:30  Evidence locker B. Analyst      Imaging (write-block) B.A.
2025-01-16 11:10  B. Analyst      Evidence locker Return                B.A.
```

### Tooling Overview

Tool availability and support change over time, so current documentation should be checked before use.

| Purpose | Representative Tools |
| --- | --- |
| **Disk imaging and verification** | dc3dd, dcfldd, FTK Imager, `dd`, Guymager, hardware write blockers |
| **Memory acquisition and analysis** | Volatility, WinPmem, LiME (Linux), vendor-specific utilities |
| **Network forensics** | Wireshark, tcpdump, Zeek, Suricata, NetworkMiner, dedicated OT monitoring platforms |
| **ICS protocol analysis** | Wireshark dissectors (Modbus, DNP3, S7comm, CIP/ENIP, OPC UA, IEC 61850 MMS/GOOSE), Zeek ICS parsers |
| **Controller interaction** | Vendor engineering suites (for example, TIA Portal, Studio 5000, EcoStruxure, GX Works), python-snap7, pycomm3, pymodbus |
| **Firmware analysis** | binwalk, unblob, Ghidra, IDA, radare2, QEMU/firmware analysis toolkits |
| **Hardware acquisition** | JTAGulator, Bus Pirate, Raspberry Pi/FTDI-based adapters, OpenOCD, flashrom, logic analyzers |
| **Windows artifact analysis** | Eric Zimmerman's tools, Autopsy/Sleuth Kit, KAPE, Plaso/log2timeline |
| **Timeline and correlation** | Plaso, Timesketch, SIEM platforms |
| **ICS-specific research tooling** | Community tooling and open-source projects vary widely in maturity [Inference: verify maintenance status and safety before any use near production] |

### Analysis Workflow

```mermaid
flowchart TD
    A["1. Define questions and hypotheses<br/>What do we need to prove or disprove?"] --> B["2. Safety and authority check<br/>Approvals, risk assessment, rollback plan"]
    B --> C["3. Collect external evidence<br/>Network, logs, historian, workstation"]
    C --> D["4. Build initial timeline<br/>Normalize to UTC, correlate sources"]
    D --> E{"Device-level evidence<br/>required?"}
    E -- "No" --> H["Analysis and reporting"]
    E -- "Yes" --> F["5. Targeted device acquisition<br/>Least invasive method first"]
    F --> G["6. Integrity verification<br/>Compare with baselines and vendor references"]
    G --> H
    H --> I["7. Interpret with engineering<br/>What does the change do to the process?"]
    I --> J["8. Report findings and confidence<br/>Feed recovery and lessons learned"]
    J -. "New leads" .-> A
```

**Step 1: Define questions and hypotheses.** Examples: "Was the controller's logic altered between two dates?" "Which host issued the write commands?" "Was a firmware update applied outside change control?"

**Step 2: Safety and authority check.** Obtain approvals, identify which devices may be touched and how, and prepare the rollback plan.

**Step 3: Collect external evidence.** Gather network, log, historian, and workstation evidence first.

**Step 4: Build an initial timeline.** Merge sources into a single UTC timeline. Tools such as Plaso or a SIEM can help.

**Step 5: Targeted device acquisition.** Use the least invasive method that can answer the open questions.

**Step 6: Integrity verification.** Compare against baselines and reference hashes, and document differences.

**Step 7: Interpret with engineering.** Have control engineers assess what logic or parameter changes would do to process behavior.

**Step 8: Report.** State findings, confidence, limitations, and uncertainty. Provide inputs to recovery, so the restoration is based on verified-good sources.

#### Timeline construction example

**Example**

A merged timeline excerpt correlating sources (illustrative):

```text
UTC time              Source              Event
2025-01-15 02:41:07   VPN log             Vendor account 'v_support' login from 203.0.113.44
2025-01-15 02:43:52   Jump host (Win)     Interactive RDP logon, user v_support (Event 4624 type 10)
2025-01-15 02:49:15   EWS artifact        Vendor engineering software launched; project 'Boiler_Main' opened
2025-01-15 02:55:30   OT sensor           S7comm program download to 10.20.1.22 from EWS-02
2025-01-15 02:55:31   PLC diag buffer     Event: CPU mode change RUN->STOP (device clock 2025-01-15 03:03:12; offset +7m41s)
2025-01-15 02:56:44   PLC diag buffer     Event: CPU mode change STOP->RUN (device clock 2025-01-15 03:04:25)
2025-01-15 03:02:10   Historian           Feedwater setpoint changed 42.0 -> 61.5
2025-01-15 03:10:03   Operator log        Alarm acknowledged: high drum level
```

Notice how the device diagnostic buffer time (with a known offset) aligns with the network sensor record, which improves confidence in the sequence.

### Anti-Forensics and Adversary Tradecraft in ICS

Awareness of adversary techniques guides collection priorities.

| Technique | Description | Investigative Response |
| --- | --- | --- |
| **Log clearing and tampering** | Deleting or altering logs on hosts and devices | Rely on off-device copies (SIEM, sensor); check for log-cleared events (for example, Windows Event 1102) |
| **Time manipulation** | Changing device or host clocks | Cross-correlate independent time sources |
| **Logic hiding or spoofed reporting** | Malicious logic that masks its presence from engineering software, or reports false values to operators | Independent verification: offline comparison, redundant partner, vendor integrity checks, physical instrumentation cross-checks |
| **Firmware modification** | Implants in firmware that survive logic re-downloads | Firmware hash verification against vendor references; hardware-level extraction for high-consequence devices |
| **Living off the land** | Use of legitimate engineering tools and protocols | Behavioral analysis and identity/session attribution rather than malware signatures |
| **Use of vendor accounts and remote tools** | Blending with legitimate remote support | Session recordings, time-bound access, and correlation with support tickets |
| **Process value spoofing** | Presenting normal values to operators while the process is manipulated | Compare HMI values with independent sensors, historian raw data, and physical gauges |
| **Destruction of evidence** | Wiper malware or forced reboots | Prioritize early capture, and rely on backups and network data |

**Key Points**

- A device that reports normal status to the engineering tool is not necessarily uncompromised. Verification should use independent references where consequence justifies it.
- Physical cross-checks (local gauges, independent sensors, manual measurements) can reveal manipulation of displayed process values.

### Legal, Ethical, and Regulatory Considerations

- **Authorization**: Only examine devices the organization owns or has explicit authority to investigate. Third-party or vendor-owned equipment may require contractual permission.
- **Licensing and terms of use**: Extracting or reverse engineering firmware may violate vendor licenses or anti-circumvention laws in some jurisdictions. Seek legal advice before proceeding.
- **Evidence admissibility**: If legal action is possible, follow documented procedures, maintain chain of custody, and preserve original evidence.
- **Privacy and personal data**: Engineering workstations and logs may contain personal data. Handle according to applicable data-protection law and policy.
- **Disclosure**: Discovered vulnerabilities in vendor products should be reported through coordinated vulnerability disclosure.
- **Regulatory reporting**: Investigative findings may inform reports to sector regulators, and timing obligations vary by jurisdiction and sector.
- **Safety regulation**: A cyber event that affected process safety may trigger separate safety incident investigation requirements, and forensic activity should be coordinated with the safety investigation to avoid destroying evidence needed by either.

### Building a Forensic Readiness Program for Embedded and Legacy Devices

Forensic readiness means preparing before an incident so that evidence exists and can be collected safely.

| Readiness Measure | Description |
| --- | --- |
| **Baselines** | Maintain version-controlled, hash-verified logic, configuration, and firmware baselines for every controller |
| **Change records** | Link every approved change to a specific baseline update |
| **Logging and export** | Enable available device logging; forward logs to a central store; increase buffer sizes where supported |
| **Passive monitoring** | Deploy OT network sensors with retention of packet captures or rich metadata around critical assets |
| **Time synchronization** | Establish trustworthy time sources for OT (NTP/PTP/GPS) |
| **Forensic toolkit** | Maintain dedicated forensic laptops, clean engineering software with licenses, write blockers, cables, adapters, electrostatic-safe evidence bags |
| **Preserved legacy environments** | Keep VM images or dedicated hardware capable of running legacy vendor tools |
| **Spare hardware** | Hold spare controllers, cards, and hosts for restoration and practice |
| **Lab environment** | Build a test bench with representative devices to rehearse acquisition procedures safely |
| **Procedures and playbooks** | Write device-class-specific acquisition procedures, approved by operations and safety |
| **Training** | Train responders and engineers in ICS forensics and evidence handling |
| **Vendor support** | Establish agreements for vendor forensic assistance and firmware verification |
| **Legal readiness** | Pre-clear policies for firmware analysis and evidence handling |

**Example**

A per-device forensic acquisition record template:

```yaml
device: PLC-BOILER-01
model: ExampleVendor X300
firmware_baseline: 2.4.1 (sha256: 4b1e...a90c)
logic_baseline: Boiler_Main_v37 (sha256: 88fa...12de) # from change ticket CHG-2231
criticality: 5
safety_related: false
acquisition_methods_approved:
  - passive_network_capture
  - logic_upload_read_only        # requires: ops_lead + controls_eng approval
  - diagnostic_buffer_export      # requires: ops_lead approval
  - memory_card_image             # requires: maintenance window
acquisition_methods_prohibited_without_vendor_and_safety_approval:
  - firmware_dump
  - jtag_access
  - power_cycle
redundant_partner: PLC-BOILER-01B
time_source: NTP 10.20.3.10 (last verified offset: +0.4s)
vendor_forensic_contact: vendor_psirt@example.com (contract SLA 4h)
spare_unit_location: Stores B-14
notes: "Sole feedwater controller for Boiler 1. Do not connect to production network with non-forensic workstation."
```

### Common Pitfalls

- **Touching the device first**: Running tools against a controller before collecting passive evidence risks overwriting volatile data or altering state.
- **Using the potentially compromised engineering workstation** to acquire logic from controllers.
- **Assuming a matching hash proves cleanliness**, when the baseline itself may be untrustworthy or the device may misreport its content.
- **No baseline**, making it impossible to distinguish malicious from legitimate change.
- **Power cycling or re-downloading logic "to fix it"** before evidence capture.
- **Ignoring device clock offsets**, leading to incorrect timelines.
- **Underestimating fragile legacy hardware**, causing failure during imaging with no second chance.
- **Losing the legacy toolchain**, when the only software able to read the project no longer runs.
- **Skipping approvals**, causing operational disruption or safety incidents.
- **Overreliance on vendor tools' output**, without considering that the tool itself may be untrustworthy if the workstation is compromised.
- **Poor chain of custody** for physical items and exported files.
- **Failing to capture the physical context** (photos of cabinets, key switch positions, and display screens).
- **Attempting hardware attacks on production devices without practice**, risking bricking the device.
- **Neglecting the redundant partner or spare** as a comparison source.
- **Forensics conducted in isolation from engineering**, resulting in accurate findings that no one can interpret in process terms.

### Conclusion

Forensics on embedded and legacy ICS devices requires adapting classical principles to constrained, safety-critical equipment. The productive strategy is to collect external, passive evidence first (network captures, authentication and remote-access logs, engineering workstation artifacts, and historian data), then perform the least invasive device-level acquisition necessary to confirm or refute specific hypotheses, verifying controller logic and firmware against trusted baselines. Success depends on preparation: version-controlled baselines, reliable time sources, preserved legacy toolchains, spare hardware, a practiced lab procedure, vendor agreements, and clear approvals from operations and process safety. Every acquisition method changes something, so the guiding discipline is to choose deliberately, document completely, and interpret the results together with control engineers so that findings are both technically defensible and useful for safe recovery.

**Related Topics**

- ICS incident response planning and playbooks
- Defining roles and authority across OT, IT, and engineering
- Controller integrity verification and firmware baselining
- Network forensics for industrial protocols
- Engineering workstation forensics
- Backup, golden image, and disaster recovery for ICS
- Building an ICS forensic lab and test bench
- Firmware analysis and reverse engineering for embedded devices
- Timeline analysis and evidence correlation in OT incidents
- Legal considerations for firmware extraction and evidence handling