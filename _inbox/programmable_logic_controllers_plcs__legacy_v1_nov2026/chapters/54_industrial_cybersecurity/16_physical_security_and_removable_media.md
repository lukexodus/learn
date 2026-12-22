## Physical Security and Removable Media


### Overview

Physical security and removable media control are foundational layers of industrial cybersecurity. A Programmable Logic Controller (PLC) is a ruggedized industrial computer that executes control logic and drives field devices (motors, valves, drives). Many PLCs have no built-in authentication, encryption, or malware defenses. Anyone with physical access to the controller, its network ports, its memory card slot, or its programming interface can often read, modify, or replace the logic that governs a physical process.

Removable media (USB flash drives, SD/CompactFlash memory cards, external disks, optical discs, and engineering laptops used as "mobile media") is the most common way to cross the air gap between enterprise IT and operational technology (OT). An air gap is a network separation in which no direct electronic connection exists between two environments. Physical security and removable media control are tightly linked: both limit who and what can physically touch the control system.

**Key Points**

- Physical access frequently equals logical access for PLCs, so physical controls are a primary security control, not an afterthought.
- Removable media bypasses network firewalls, so it needs its own procedural and technical controls.
- Effective protection uses **defense in depth**: multiple independent, layered barriers so that the failure of one does not expose the process.
- Controls must be balanced against safety and availability. Locks and port blockers must never prevent emergency response or impede safe shutdown.
- Behavior of specific PLC features (key switches, memory cards, port locking) varies by vendor, model, and firmware version. Always confirm against the vendor's hardening guide.

---

### Why Physical Access Matters for PLCs

| Physical Access Vector | What an Attacker or Careless Insider Can Do |
| --- | --- |
| Front-panel mode switch (RUN/STOP/PROG) | Stop the process, or place the CPU in a mode that accepts program changes |
| Engineering/programming port (Ethernet, USB, serial) | Upload, download, or alter logic and configuration; read process data |
| Memory card slot (SD, proprietary card) | Swap in a malicious program, extract the logic, or corrupt stored data |
| Network switch ports in the cabinet | Plug in a rogue laptop and gain a foothold on the control network |
| Field wiring and I/O terminals | Spoof sensor signals, bridge safety circuits, or force outputs |
| HMI/SCADA workstation USB ports | Introduce malware or exfiltrate historian and project data |
| Cabinet interior | Install implants (rogue devices, wireless bridges, keyloggers) |
| Backup media and spare parts | Steal or tamper with backups and replacement hardware (supply chain risk) |

**Threat actors to consider:** malicious insiders, disgruntled employees, contractors and vendors with legitimate but excessive access, opportunistic intruders, and targeted attackers using social engineering to get inside a facility.

---

### Layered Physical Security Model

Defense in depth for physical security uses concentric layers, each independently delaying, detecting, or deterring an intruder. The **Purdue Model** (a reference architecture that organizes industrial systems into levels, from field devices at Level 0 up to enterprise IT at Level 4/5) and the **zone and conduit** concept from IEC 62443 (grouping assets of similar security needs into zones, connected by controlled conduits) both apply to physical space as well as networks.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 440" width="640" height="440" role="img" aria-label="Layered physical security model">
<rect x="0" y="0" width="640" height="440" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Layered Physical Security for a PLC (svg_diagram)</text>
<rect x="20" y="42" width="600" height="388" rx="10" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="36" y="64" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Layer 1: Site perimeter (fence, gate, guards, lighting)</text>
<rect x="50" y="76" width="540" height="338" rx="10" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="2" />
<text x="66" y="98" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Layer 2: Building (badge access, visitor log, CCTV)</text>
<rect x="80" y="110" width="480" height="288" rx="10" fill="#fff4e0" stroke="#e8590c" stroke-width="2" />
<text x="96" y="132" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Layer 3: Control / electrical room (two-factor entry, access log)</text>
<rect x="110" y="144" width="420" height="238" rx="10" fill="#fdecec" stroke="#c92a2a" stroke-width="2" />
<text x="126" y="166" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Layer 4: Control cabinet (lock, tamper seal, door sensor)</text>
<rect x="140" y="180" width="360" height="188" rx="10" fill="#f3e8ff" stroke="#7048e8" stroke-width="2" />
<text x="156" y="202" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Layer 5: PLC and network devices</text>
<rect x="170" y="218" width="300" height="130" rx="8" fill="#ffffff" stroke="#495057" stroke-width="1.5" />
<text x="320" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Key switch set to RUN, not PROG</text>
<text x="320" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Port blockers on USB and Ethernet</text>
<text x="320" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Memory card cover and seal</text>
<text x="320" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Disabled unused switch ports</text>
<text x="320" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">Each layer delays, detects, or deters</text>
</svg>

#### Layer Details

**Layer 1: Perimeter.** Fencing, controlled gates, vehicle barriers, exterior lighting, and perimeter intrusion detection. The goal is to deter and to create early detection and delay.

**Layer 2: Building.** Badge readers, receptionist and visitor management, escort policies, CCTV with retention, and separation of public and restricted areas.

**Layer 3: Control or electrical room.** Dedicated locked rooms, multi-factor entry (badge plus PIN or biometric), anti-tailgating measures (mantrap or turnstile where justified), and access logs reviewed regularly.

**Layer 4: Cabinet.** Lockable enclosures (key or electronic locks), unique or controlled keys rather than a common factory key, tamper-evident seals with serial numbers, door-open sensors, and cable glands or conduit that prevent cable pulling.

**Layer 5: Device.** Mode switch position control, port blockers, memory card covers, disabling unused interfaces, and device-level access protection (passwords and access levels where supported).

---

### Physical Security Controls in Detail

#### Cabinet and Enclosure Hardening

- Replace standard factory-keyed locks (the same key often opens many cabinets of one manufacturer) with unique-key or electronic locks.
- Use a **key control register**: who holds which key, when it was issued, and when it was returned.
- Apply **tamper-evident seals** with unique serial numbers to cabinet doors, memory card slots, and port covers. Record serials in a log and inspect them on a schedule.
- Mount cabinets so the hinge side cannot be defeated (use non-removable hinge pins or hinge-side protection).
- Run network and field cables through conduit, and secure them so that unplugging requires cabinet access.

#### Mode Switch Management

Many PLCs include a hardware mode selector, such as RUN, STOP, and PROG (or similar positions). In RUN position, the CPU typically rejects online program changes and mode changes from the network. In PROG or program-enabled positions, changes may be allowed. Exact positions and behavior vary by vendor and model [Unverified for any specific model; confirm with vendor documentation].

**Best practice:** leave the switch in RUN during normal operation, remove the key where the hardware supports it, and store keys under key control. Monitor the switch position through a diagnostic bit or module status where available, and alarm if it leaves RUN unexpectedly.

#### Port and Interface Management

| Interface | Control |
| --- | --- |
| PLC USB ports | Disable in configuration if unused; physical port blockers or locks |
| PLC Ethernet ports | Enable only needed ports; use managed switches with port security |
| Serial/programming ports | Cover with seals; disable protocols not in use |
| Managed switch ports | Administratively disable unused ports; enable 802.1X or MAC-based port security |
| Wireless interfaces | Remove or disable unneeded Wi-Fi/Bluetooth in OT devices |

**802.1X** is an IEEE standard for port-based network access control that requires a device to authenticate before the switch port passes traffic. **MAC address port security** restricts a switch port to specific hardware addresses, though MAC addresses can be spoofed, so it is a speed bump rather than a strong control.

#### Detection and Monitoring

- **CCTV** covering entrances, cabinets, and engineering workstations, with retention matched to policy and legal requirements.
- **Door contact sensors** and **intrusion alarms** integrated with the security operations team.
- **Supervised circuits** (end-of-line resistor monitoring) that detect cut or shorted sensor wiring, not just door-open events.
- **Access log correlation**: compare badge entries with maintenance tickets and change records. Unexplained entries are an investigation trigger.

**Example: Cabinet door monitoring inside the PLC (IEC 61131-3 Structured Text)**

The door contact is wired normally closed (NC), so a cut wire or open door both read as FALSE. This gives a fail-safe, tamper-aware input.

```iecst
PROGRAM CabinetSecurity
VAR
    DoorClosed      AT %I0.0 : BOOL;   // NC contact: TRUE = door closed and circuit intact
    AckPushbutton   AT %I0.1 : BOOL;   // Authorized reset (e.g., keyed pushbutton)
    AlarmHorn       AT %Q0.0 : BOOL;
    DoorOpenTimer   : TON;
    DoorAlarmLatch  : BOOL;
END_VAR

// 5-second debounce/grace period for authorized, brief openings
DoorOpenTimer(IN := NOT DoorClosed, PT := T#5s);

IF DoorOpenTimer.Q THEN
    DoorAlarmLatch := TRUE;            // latch alarm until acknowledged
END_IF;

// Acknowledge only when the door is closed again
IF AckPushbutton AND DoorClosed THEN
    DoorAlarmLatch := FALSE;
END_IF;

AlarmHorn := DoorAlarmLatch;
END_PROGRAM
```

**Output**

When the cabinet door is open for more than 5 seconds (or the contact wire is cut), `AlarmHorn` energizes and remains on until the door is closed and the keyed acknowledge input is pressed. The `DoorAlarmLatch` tag can also be mapped to the SCADA alarm list so the event is logged centrally.

---

### Removable Media Risks

**Removable media** includes USB flash drives and hard drives, SD and CompactFlash cards, optical discs, smartphones connected as storage, and engineering laptops that carry project files between networks.

#### Threat Categories

| Threat | Description |
| --- | --- |
| Malware propagation | Autorun and exploit-based malware spreads from media to hosts |
| Data exfiltration | Project files, process data, and credentials copied to unmanaged media |
| Unauthorized logic transfer | Modified PLC programs or configurations loaded from untrusted media |
| BadUSB / HID attacks | A device that appears to be storage but presents itself as a keyboard and injects keystrokes |
| Hardware attacks | Power-surge devices ("USB killers") that damage ports |
| Cross-contamination | Media used in an IT network, then reused in OT without sanitization |
| Lost or stolen media | Unencrypted media containing sensitive engineering data |

#### Documented Incidents

- **Stuxnet (discovered 2010):** widely documented malware that spread via USB drives, using a Windows shortcut-file vulnerability (CVE-2010-2568), and ultimately targeted specific Siemens PLC configurations. It is the canonical example of removable media bridging an air gap.
- **Agent.btz (2008):** publicly reported malware infection of US military networks attributed to removable media, which prompted a broad restriction of removable media use in affected environments.

**MITRE ATT&CK for ICS** (a knowledge base of adversary techniques against industrial control systems) catalogs this as *Replication Through Removable Media* (T0847), and the use of unmanaged laptops and media as *Transient Cyber Asset* (T0864). A **transient cyber asset** is a portable device (such as a vendor laptop) connected to the control network temporarily, rather than being a permanent managed asset.

#### Quantifying the Exposure

If each insertion of untrusted media carries an independent probability $p$ of introducing malware, the probability that at least one infection occurs across $n$ insertions is:

$$P = 1 - (1 - p)^n$$

**Example (illustrative assumptions only, not measured values):** a plant sees $n = 200$ media insertions per year.

- Without controls, assume $p = 0.01$: $P = 1 - 0.99^{200} \approx 0.866$ (about 87%).
- With scanning and approval, assume $p = 0.0005$: $P = 1 - 0.9995^{200} \approx 0.095$ (about 10%).

The lesson holds regardless of exact values: small per-event risk accumulates quickly with volume, so reducing both $p$ (better screening) and $n$ (fewer insertions, via network-based file transfer through a controlled conduit) is the strategy.

---

### Removable Media Controls

#### Governance and Policy

1. **Default deny.** Prohibit removable media on OT assets unless explicitly authorized.
2. **Approved media inventory.** Use only company-owned, labeled, serial-numbered media, with no personal devices.
3. **Dedicated media per zone.** Media used in OT must never be used in IT or at home, and vice versa. Color-code or label by zone.
4. **Named owners and chain of custody.** Record who issues, uses, and returns each item.
5. **Contractor and vendor rules.** Vendor laptops and media must be scanned and approved before connecting, and must be supervised.
6. **Sanitization and disposal.** Follow NIST SP 800-88 (Guidelines for Media Sanitization), whose categories are *Clear*, *Purge*, and *Destroy*, selected by media type and data sensitivity.

#### Intake and Scanning Workflow (Kiosk or "Sheep-Dip" Station)

A **sheep-dip station** (also called a scanning kiosk) is a standalone, hardened computer that inspects media before it enters a sensitive zone. It is isolated from the control network and uses up-to-date, multi-engine antimalware where possible.

```mermaid
flowchart TD
    A["Media requested with business justification"] --> B{"Approved owner and ticket?"}
    B -- "No" --> X["Reject and log"]
    B -- "Yes" --> C["Insert into scanning station (read-only mount)"]
    C --> D["Antimalware scan and file-type check"]
    D --> E{"Clean?"}
    E -- "No" --> Q["Quarantine media and open incident"]
    E -- "Yes" --> F["Record SHA-256 hashes in log"]
    F --> G["Transfer to approved OT media or file-transfer conduit"]
    G --> H["Use on OT asset under supervision"]
    H --> I["Return, reformat, and log chain of custody"]
```

**Example: Linux scanning station script**

```bash
#!/usr/bin/env bash
# Usage: media-intake.sh /dev/sdb1
set -uo pipefail

DEV="${1:?device required}"
MNT=/mnt/intake
LOGDIR=/var/log/media-intake
STAMP="$(date +%Y%m%dT%H%M%S)"
LOG="$LOGDIR/$STAMP.log"

mkdir -p "$MNT'' ''$LOGDIR"

# Mount read-only with no execution, no setuid, no device nodes
mount -o ro,nosuid,nodev,noexec "$DEV'' ''$MNT" || { echo "mount failed"; exit 2; }

echo "== Scan started $STAMP for $DEV ==" | tee -a "$LOG"

# ClamAV returns 0 = clean, 1 = infection found, 2 = error
clamscan -r --infected --log="$LOG'' ''$MNT"
rc=$?

if [ "$rc" -eq 0 ]; then
    echo "== Hashes ==" >> "$LOG"
    find "$MNT'' -type f -exec sha256sum {} + >> ''$LOG"
    echo "RESULT: CLEAN" | tee -a "$LOG"
elif [ "$rc" -eq 1 ]; then
    echo "RESULT: INFECTED - quarantine media" | tee -a "$LOG"
else
    echo "RESULT: SCAN ERROR - treat as untrusted" | tee -a "$LOG"
fi

umount "$MNT"
exit "$rc"
```

**Output (illustrative)**

```text
== Scan started 20261119T093012 for /dev/sdb1 ==
----------- SCAN SUMMARY -----------
Infected files: 0
== Hashes ==
9f2c...e41a  /mnt/intake/PlantA_PLC1_v3.zap
RESULT: CLEAN
```

> Note: a signature-based scanner will not detect novel or targeted malware. A "clean" result lowers risk but does not eliminate it, which is why layered controls and hash verification of approved project files matter.

#### Technical Enforcement on Windows Endpoints

Disable USB mass storage on HMI and SCADA workstations that have no need for it:

```bat
:: Disable the USB mass storage driver (Start = 4 means disabled; 3 means manual/enabled)
reg add "HKLM\SYSTEM\CurrentControlSet\Services\USBSTOR" /v Start /t REG_DWORD /d 4 /f

:: Disable AutoRun/AutoPlay for all drive types
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v NoDriveTypeAutoRun /t REG_DWORD /d 255 /f
```

In domain environments, prefer **Group Policy** (for example, the "All Removable Storage classes: Deny all access" setting) or a dedicated endpoint **device control** product that supports an allow-list by vendor ID, product ID, and serial number. Test changes on non-production systems first, because blocking USB can also block license dongles, which some engineering software requires.

#### Technical Enforcement on Linux Endpoints

**USBGuard** is a Linux framework that implements allow-listing for USB devices.

```bash
# Generate a baseline policy from currently attached, trusted devices
usbguard generate-policy > /etc/usbguard/rules.conf

# Example allow rule for one specific, approved storage device (values are illustrative)
# allow id 0781:5583 serial "4C530001234567890123" with-interface 08:*:*

systemctl enable --now usbguard
```

By default, devices not covered by the policy are blocked (depending on the configured implicit policy).

#### Verifying Project File Integrity

Before loading a project or firmware file onto a PLC, compare its hash against a value recorded when the file was approved.

```powershell
Get-FileHash -Algorithm SHA256 .\PlantA_PLC1_v3.zap | Format-List
```

Match the output to the hash in the controlled change-management record. A mismatch means the file must not be loaded until investigated.

#### Encryption and Protection of Media Content

- Encrypt media that carries sensitive engineering data (for example, BitLocker To Go on Windows, or LUKS on Linux), and manage recovery keys centrally.
- Prefer **write-protected** media or hardware write blockers when the use case only requires reading (such as installing firmware from a known-good source).
- Digitally sign firmware and project packages where the vendor supports it, and verify signatures before use.

#### Memory Cards Inside PLCs

Many PLCs use SD or proprietary memory cards for program storage, firmware update, or data logging. Risks include card swapping, cloning, and tampering. Controls:

- Disable or restrict memory-card-based program loading in the CPU configuration if the platform supports it.
- Cover and seal the card slot, and record seal serials.
- Keep spare, pre-approved, labeled cards in a locked inventory.
- Include card contents in the configuration baseline so unauthorized changes are detectable.

Whether a given PLC family can disable card-based loading is model- and firmware-specific [Unverified; confirm with the vendor's hardening guide].

---

### Alternatives That Reduce Media Use

The most effective way to reduce $n$ in the risk equation above is to remove the need for media in the first place.

- **Secure file transfer conduit:** place a hardened jump server or file transfer server in an industrial demilitarized zone (DMZ), a buffer network between IT and OT where traffic is brokered and inspected, with scanning at the boundary.
- **Data diodes:** hardware-enforced one-way transfer for exporting historian data without allowing inbound traffic.
- **Remote, supervised vendor access** through a managed, logged, MFA-protected gateway instead of the vendor carrying a laptop on site.
- **Centralized engineering workstation** with controlled software repositories, replacing ad hoc USB transfers of software installers and project files.

---

### Standards and Regulatory Mapping

| Framework | Relevant Content |
| --- | --- |
| IEC 62443 (series) | Security for industrial automation and control systems. Parts 2-1 (security program requirements), 3-3 (system security requirements), and 4-2 (component requirements) address physical access and use control of portable and mobile devices |
| NIST SP 800-82 Rev. 3 | Guide to OT security, covering physical access controls and managing portable media in OT environments |
| NIST SP 800-53 | Control families *PE* (Physical and Environmental Protection) and *MP* (Media Protection) |
| NIST SP 800-88 | Media sanitization methods (Clear, Purge, Destroy) |
| NERC CIP | CIP-006 (Physical Security of BES Cyber Systems) and CIP-010 (configuration change management, including requirements for transient cyber assets and removable media) apply to the North American bulk electric system |
| ISO/IEC 27001 Annex A | Physical and technological controls, including media handling |

Applicability depends on your sector and jurisdiction. Verify the current version of each standard before citing it in a compliance program.

---

### Implementation Checklist

| Area | Check |
| --- | --- |
| Cabinets | Unique or controlled keys; door sensors; tamper seals logged |
| Access | Badge plus PIN to control rooms; visitor escort; quarterly access review |
| PLC mode | Switch in RUN; key removed and controlled; position monitored |
| Ports | Unused USB/Ethernet disabled or blocked; switch ports shut down |
| Media policy | Default deny; approved inventory; zone-labeled media |
| Scanning | Station patched and offline; scan logs retained |
| Endpoints | USB storage disabled or allow-listed; AutoRun off |
| Integrity | Hash verification before any program download |
| Vendors | Laptops scanned and supervised; remote access preferred |
| Monitoring | CCTV, alarms, and log correlation; incident playbook defined |
| Disposal | NIST SP 800-88 methods documented per media type |

---

### Common Pitfalls

- **Safety versus security conflicts:** locks that delay emergency access to e-stops or safety controllers. Design with safety engineers, and never lock out emergency functions.
- **Shared or unmanaged keys:** a cabinet key hanging in the control room defeats the lock.
- **"Temporary" USB exceptions** that become permanent.
- **Personal or vendor media** bypassing inventory and scanning.
- **Neglecting engineering laptops:** a laptop that moves between IT, home, and OT is effectively removable media with a network card.
- **No sanitization between zones**, allowing IT-sourced malware to ride along on reused media.
- **Over-reliance on antimalware**, which does not catch targeted or unknown malware.
- **Ignoring non-obvious ports:** HMI panels, printers, and network switches often expose USB or console ports.

---

### Incident Response Considerations

1. **Detect:** alarms from door sensors, broken seals, endpoint device-control logs, or unexpected PLC mode changes.
2. **Contain:** isolate the affected workstation or segment without disrupting safe process operation. Coordinate with operations before any shutdown.
3. **Preserve evidence:** retain the media, seal records, CCTV footage, and logs. Do not reuse suspect media.
4. **Verify PLC integrity:** compare running logic and configuration against the approved baseline hashes or backups.
5. **Recover and review:** restore from known-good backups, rotate affected keys and credentials, and update procedures.

---

**Conclusion**

Physical security and removable media control protect the points where digital defenses cannot reach: the cabinet, the front panel, the memory card slot, and the USB port. Layered physical barriers raise the cost and detectability of tampering, while a strict removable media program (default deny, scanning, allow-listing, hash verification, and chain of custody) shrinks the most common path by which malware crosses the air gap. Combined with network-based alternatives that remove the need for media altogether, these controls form a practical, auditable foundation for PLC security.

**Related Topics**

- Network segmentation and DMZ design for OT
- IEC 62443 zones, conduits, and security levels
- Secure remote access for vendors and engineers
- PLC hardening: access levels, password protection, and disabling unused services
- Engineering workstation security and application allow-listing
- Backup, restore, and configuration baseline management for PLCs
- Supply chain security and firmware integrity verification
- Security monitoring and anomaly detection in OT networks
- Incident response planning for industrial environments
- Media sanitization under NIST SP 800-88