## Evidence Preservation Without Disrupting Operations


### Overview

**Evidence preservation** is the set of practices that protect digital and physical information relevant to an incident so that it remains complete, unaltered, attributable, and usable for analysis, recovery decisions, regulatory reporting, insurance claims, and legal proceedings. In enterprise IT, preservation often means isolating a host and imaging its disk. In an industrial environment, the equivalent actions can halt a production line, trip a safety function, damage equipment, or create a hazardous process condition.

**Evidence preservation without disrupting operations** reconciles two competing obligations:

1. **Forensic obligation**: Capture volatile and perishable evidence before it is overwritten, lost, or altered by the adversary or by responders.
2. **Operational obligation**: Preserve human safety, environmental protection, process stability, and availability of the control system.

The reconciliation rests on a simple ordering: **safety first, process stability second, evidence third**. But evidence is not sacrificed by that ordering. The discipline lies in choosing collection methods that are **passive, off-device, read-only, or pre-positioned**, so that most of the evidence can be secured without touching the running process at all.

| Dimension | IT-Style Preservation | Operations-Safe Preservation |
| --- | --- | --- |
| Typical first move | Isolate host, capture memory, image disk | Confirm process is stable, then collect from passive and off-device sources |
| Power state | Often acceptable to power off after capture | Power cycling a controller may erase volatile state or upset the process |
| Access method | Agents, remote isolation, direct disk access | Mirrored traffic, exported logs, historian queries, approved vendor tools |
| Timing | As soon as possible | As soon as safely possible, aligned with operations and maintenance windows |
| Decision authority | Security team | Shared: process safety and operations approve any touch on control assets |
| Risk of collection | Low to moderate | Potentially significant; must be assessed per device |
| Best evidence source | The endpoint | Frequently the network, upstream logs, and pre-existing baselines |

**Key Points**

- Most high-value ICS evidence can be captured **without interacting with control devices**: network telemetry, boundary logs, authentication records, historian data, engineering workstation artifacts, and backups.
- The strongest preservation strategy is **forensic readiness**: configuring systems in advance so that evidence is continuously recorded and stored off-device before any incident occurs.
- Any action that touches a control asset must be approved by operations, and by the process safety authority where safety functions are involved.
- Every unavoidable state change caused by collection must be documented, so its effect on the evidence can be explained later.

### Foundational Principles

| Principle | Meaning | Operational Implication |
| --- | --- | --- |
| **Do no harm** | No collection step may endanger people, the environment, or equipment | Safety and process owners hold a veto over evidence actions |
| **Passive before active** | Prefer observation to interaction | Use TAPs, SPAN ports, log forwarding, and exports rather than probing devices |
| **Off-device before on-device** | Evidence stored elsewhere is safer to collect | Prioritize SIEM, sensors, historians, and backups |
| **Volatility ordering** | Collect the most perishable evidence first | Identify data that will be overwritten (circular buffers, rolling captures) and export early |
| **Minimal footprint** | Every interaction changes something | Use the fewest, least invasive steps; document each |
| **Read-only by design** | Avoid write operations to evidence sources | Use read-only accounts, write blockers, and view-only tool modes |
| **Integrity by default** | Prove evidence has not changed | Hash at collection; store copies in write-once locations |
| **Chain of custody** | Track who held what, when, and why | Extend to exported logic files, removed media, and physical items |
| **Repeatability** | Another examiner can reproduce the collection | Record tool versions, commands, and parameters |
| **Proportionality** | Effort and risk match the evidentiary need | Focus on assets tied to the incident hypothesis |
| **Shared authority** | Cyber, operations, engineering, and safety agree in advance | Use a tiered approval model for collection actions |

### Classifying Evidence by Impact of Collection

The central planning tool is a classification of evidence sources by **how much collection risks disturbing the process**. This lets responders start with the safe majority and reserve careful approval for the rest.

| Class | Description | Examples | Operational Risk | Approval |
| --- | --- | --- | --- | --- |
| **A: Fully passive** | Collected without any interaction with production systems | Existing SIEM data, sensor captures, historian archives, previously exported logs, existing backups, CCTV, badge logs | None | Standing authority |
| **B: Off-process interaction** | Interaction with non-control systems in a way that does not affect the process | Enterprise host imaging, firewall log export, directory logs, email, jump host session recordings | Low | Security lead; notify operations |
| **C: Light interaction with OT infrastructure** | Read-only interaction with OT support systems whose loss would not immediately affect the process | Export logs from HMI/SCADA servers, historian queries, engineering workstation triage collection, switch configuration export | Low to moderate | Operations lead + OT security lead |
| **D: Interaction with control assets** | Direct interaction with PLCs, RTUs, IEDs, or DCS controllers | Logic upload, diagnostic buffer export, controller status query | Moderate; device-dependent | Operations lead + controls engineer; process safety informed |
| **E: Invasive or state-altering** | Actions that may alter state, interrupt service, or remove equipment | Power cycling, memory card removal from a running controller, firmware extraction, hardware-level access, unplugging network links | High | Process safety authority + operations + vendor guidance |

```mermaid
flowchart TD
    S["Evidence need identified"] --> A["Class A: Fully passive<br/>SIEM, sensors, historian, backups, CCTV"]
    A --> Q1{"Question<br/>answered?"}
    Q1 -- "Yes" --> R["Analyze and report"]
    Q1 -- "No" --> B["Class B: Off-process systems<br/>Enterprise hosts, firewalls, directory"]
    B --> Q2{"Question<br/>answered?"}
    Q2 -- "Yes" --> R
    Q2 -- "No" --> C["Class C: OT support systems<br/>HMI, SCADA server, EWS, historian<br/>(read-only, approved)"]
    C --> Q3{"Question<br/>answered?"}
    Q3 -- "Yes" --> R
    Q3 -- "No" --> D["Class D: Control assets<br/>Logic upload, diagnostic buffers<br/>(dual approval, dedicated tools)"]
    D --> Q4{"Question<br/>answered?"}
    Q4 -- "Yes" --> R
    Q4 -- "No" --> E["Class E: Invasive<br/>Safety authority + vendor + rollback plan"]
    E --> R
```

**Key Points**

- Work down the classes in order. Each step down costs more risk, so it should be justified by an unanswered investigative question.
- Classification should be recorded per asset in advance (for example, in the asset register), so responders are not deciding under pressure.

### Forensic Readiness: Preserving Evidence Before the Incident

The most effective way to preserve evidence without disrupting operations is to ensure it is already being captured and stored safely. Readiness converts many Class D and E needs into Class A collection.

#### Continuous capture and retention

| Readiness Control | Purpose | Notes |
| --- | --- | --- |
| **Passive network monitoring at key conduits** | Records who communicated with which controllers and what commands were sent | Deploy on the DMZ boundary and critical control segments; TAPs preferred for critical links |
| **Rolling packet capture buffers** | Retrospective access to raw traffic around an alert | Size for at least the expected detection-plus-response window; export on alert |
| **Central log aggregation (SIEM)** | Off-device copies of host, network, and application logs | Forward from HMIs, servers, firewalls, switches, jump hosts, remote access systems |
| **Windows Event Forwarding from OT hosts** | Agentless collection from HMIs and workstations | Increase log sizes; forward security, process creation, and PowerShell events |
| **Controller change detection** | Records logic, firmware, and mode changes | Passive protocol monitoring or vendor integrity tools |
| **Historian and alarm/event retention** | Process-side record of values, alarms, and operator actions | Preserve raw data at native resolution for critical points |
| **Session recording on jump hosts and remote access** | Records administrative and vendor activity | Store recordings off the jump host |
| **Version-controlled baselines** | Known-good reference for logic, firmware, and configuration | Hash-verify and link to change records |
| **Offline, immutable backups** | Restorable known-good state and comparison source | Store at least one copy offline or in write-once storage |
| **Trusted time synchronization** | Consistent timestamps across sources | Local NTP or PTP; record offsets for devices without reliable clocks |
| **Physical evidence sources** | CCTV, badge logs, cabinet seals, key-control logs | Retain for a defined period; export on incident |

#### Sizing capture retention

A simple estimate of the storage required for rolling packet capture at a monitored point:

$$S = \frac{R \times T}{8}$$

where $S$ is storage in bytes, $R$ is the average captured bit rate in bits per second, and $T$ is the retention window in seconds. For example, a segment averaging 20 Mbit/s with a 72-hour retention window requires:

$$S = \frac{20 \times 10^6 \times 259{,}200}{8} = 6.48 \times 10^{11}\ \text{bytes} \approx 648\ \text{GB}$$

Industrial segments are often low-bandwidth and highly repetitive, so retention of full packets for days is frequently affordable. Bursts, mirrored-traffic overhead, and indexing overhead should be added to the estimate [Inference: actual sizing depends on traffic profile and platform overhead].

#### Log sizing and rollover on Windows OT hosts

Default Windows event log sizes are small and roll over quickly under load. Increasing the maximum size on OT hosts (after checking available disk space) extends the useful evidence window.

**Example**

Increasing the Security log size and confirming the setting on a Windows OT host (adjust to the OS version and disk capacity):

```powershell
# Set Security log maximum size to 512 MB (536870912 bytes)
wevtutil sl Security /ms:536870912

# Verify
wevtutil gl Security
```

**Output**

```text
name: Security
enabled: true
type: Admin
owningPublisher:
isolation: Custom
channelAccess: O:BAG:SYD:(A;;0xf0005;;;SY)(A;;0x5;;;BA)(A;;0x1;;;S-1-5-32-573)
logging:
  logFileName: %SystemRoot%\System32\Winevt\Logs\Security.evtx
  retention: false
  autoBackup: false
  maxSize: 536870912
```

Log configuration changes on production OT hosts should follow change control. Legacy operating systems use different tools and log formats [Inference: exact commands vary by OS version].

#### Time and identity readiness

- Maintain a **time-offset register** for devices with unreliable clocks so that timestamps can be corrected later.
- Record the **owners and approvers** for each asset class in advance, so authorization is a lookup, not a negotiation.

### Class A: Fully Passive Preservation

Passive sources are the backbone of operations-safe evidence preservation. Their preservation is largely a matter of *protecting them from expiry and tampering*.

#### Immediate actions when an incident is suspected

1. **Freeze retention**: Suspend automatic deletion or rollover for relevant log stores, packet capture buffers, historian archives, and backup rotations. Mark the affected time window as a legal hold where applicable.
2. **Export and copy**: Copy relevant data from rolling stores to protected evidence storage before it ages out.
3. **Hash and record**: Compute hashes of exported files and record collection details.
4. **Protect the sources**: Restrict access to SIEM, sensor, and backup platforms to responders, to reduce the risk of an adversary deleting evidence.
5. **Preserve the sensors themselves**: Note sensor configuration, version, and health status at collection time, since analysis depends on knowing what the sensor could and could not see.

**Example**

Exporting a time-bounded packet capture from a rolling buffer on a Linux-based sensor and hashing it (illustrative; the buffer layout and tooling depend on the platform):

```bash
#!/usr/bin/env bash
# Extract packets for the incident window from rotated capture files and hash the result.
set -euo pipefail

START="2025-01-15 02:30:00"
END="2025-01-15 03:30:00"
CASE="2025-OT-014"
OUT="/evidence/${CASE}/pcap"
mkdir -p "$OUT"

# Merge rotated capture files that overlap the window, then trim to the window
mergecap -w "$OUT/merged.pcapng" /var/captures/ot-core-*.pcapng
editcap -A "$START" -B "$END" "$OUT/merged.pcapng" "$OUT/incident_window.pcapng"

sha256sum "$OUT/incident_window.pcapng" | tee "$OUT/incident_window.pcapng.sha256"
capinfos "$OUT/incident_window.pcapng" | tee "$OUT/incident_window.capinfos.txt"
```

**Output**

```text
c7f1a0...4be9  /evidence/2025-OT-014/pcap/incident_window.pcapng
File name:           /evidence/2025-OT-014/pcap/incident_window.pcapng
Number of packets:   1,842,117
File size:           612 MB
Data size:           575 MB
Capture duration:    3600 seconds
First packet time:   2025-01-15 02:30:00.001
Last packet time:    2025-01-15 03:29:59.998
```

The `editcap` time options and formats can vary slightly between Wireshark versions, so commands should be validated in advance.

#### Preserving SIEM and log-store evidence

- Export raw events, not only dashboard results, since aggregated views lose detail.
- Preserve search queries and time ranges used, so analysis is reproducible.
- Preserve the parsing and normalization configuration in effect at collection time, since parser changes can alter how historical events are interpreted.
- Snapshot audit logs of the SIEM itself (who queried or modified what), to show evidence integrity.

#### Preserving historian and process data

- Export raw, full-resolution data for the incident window and a reasonable margin before and after.
- Include alarm and event journals and operator action logs.
- Record the historian's compression and deadband settings, because lossy compression can mask subtle manipulation.

**Key Points**

- Historian data is often the only independent record of what the process actually did, and therefore of whether an attacker changed process behavior.
- Extract from replicas or archive copies where possible, instead of running heavy queries on the primary historian during an incident.

### Class B and C: Preserving Enterprise and OT Support Systems

#### Enterprise-side systems (Class B)

Enterprise systems that are compromised as part of an IT-to-OT intrusion can generally be handled with conventional forensic methods, subject to a check that they have no undocumented OT dependency.

- Confirm with OT that isolating or imaging a host will not remove a data feed or service the process relies on (for example, a scheduling interface or a licensing server).
- Capture volatile data, then image, following standard procedures.
- Preserve directory, VPN, MFA, PAM, and email logs that record account activity relevant to OT access.

#### OT support systems (Class C): HMIs, SCADA servers, historians, and engineering workstations

These systems are usually Windows or Linux-based and support standard collection, but they often provide the operator's only view of the process, or are the only means to change control logic.

**Preferred approaches**

| Approach | Description | Operational Safeguard |
| --- | --- | --- |
| **Redundant or standby system first** | In redundant pairs, collect from the standby node | Confirm the standby is not also compromised; avoid triggering failover |
| **Log and artifact export** | Copy event logs, application logs, and project files | Use read-only methods; avoid running heavy scans |
| **Live triage with trusted tools** | Run a minimal set of read-only commands from external media | Keep the footprint small; record every command |
| **Virtualization snapshots** | Take a snapshot of virtualized HMI/SCADA servers | Snapshots can briefly pause or slow a VM; verify tolerance and storage space first |
| **Scheduled imaging** | Perform full disk imaging during a maintenance window or after operations arranges an alternate view | Ensure a tested fallback (backup HMI, local panels) is available |
| **Memory capture** | Capture RAM where feasible and safe | Memory capture tools consume resources and can destabilize fragile systems; test in advance |

**Example**

Taking a snapshot of a virtualized SCADA server before any remediation, while verifying that the snapshot will not disrupt the workload (VMware PowerCLI illustration; behavior varies by platform and version):

```powershell
# Confirm host resources and VM state before snapshotting
Get-VM "SCADA-SRV-01" | Select Name, PowerState, NumCpu, MemoryGB, VMHost

# Snapshot WITH memory preserves volatile state but pauses the VM briefly.
# Snapshot WITHOUT memory is faster and less disruptive but loses RAM contents.
# Choose only after Operations approves.
New-Snapshot -VM "SCADA-SRV-01" `
             -Name "IR-2025-OT-014-preserve" `
             -Description "Evidence preservation, approved by Ops Lead" `
             -Memory:$true -Quiesce:$false

# Record snapshot details for the chain of custody
Get-Snapshot -VM "SCADA-SRV-01" | Select Name, Created, SizeGB
```

A snapshot that includes memory can cause a brief stun of the VM, which may be unacceptable for real-time SCADA workloads, so testing in advance is important [Inference: the pause duration depends on memory size, storage performance, and hypervisor version].

**Example**

A read-only triage collection script for a Windows HMI, run from trusted external media and writing to an external evidence volume (illustrative; use only after approval and adapt to the OS version):

```powershell
# Run from removable media; write output only to the evidence drive (E:)
$out = "E:\evidence\HMI-UNIT3-01\" + (Get-Date -Format "yyyyMMddTHHmmssZ")
New-Item -ItemType Directory -Path $out | Out-Null

# Record clock reference first
"Local time: $(Get-Date -Format o)" | Out-File "$out\clock.txt"
"UTC time:   $((Get-Date).ToUniversalTime().ToString('o'))" | Out-File -Append "$out\clock.txt"

# Lightweight volatile data
Get-Process | Select Id,ProcessName,Path,StartTime | Export-Csv "$out\processes.csv" -NoTypeInformation
Get-NetTCPConnection | Export-Csv "$out\tcp_connections.csv" -NoTypeInformation
Get-Service | Select Name,Status,StartType | Export-Csv "$out\services.csv" -NoTypeInformation

# Event log export (copies, does not clear)
wevtutil epl Security "$out\Security.evtx"
wevtutil epl System   "$out\System.evtx"
wevtutil epl Application "$out\Application.evtx"

# Hash the results
Get-ChildItem $out -File | ForEach-Object {
    "{0}  {1}" -f (Get-FileHash $_.FullName -Algorithm SHA256).Hash, $_.Name
} | Out-File "$out\SHA256SUMS.txt"
```

**Cautions**

- Even lightweight commands consume CPU and disk I/O on older HMIs, which may already be near capacity.
- Avoid installing software, running antivirus scans, or launching disk-intensive tools on fragile production hosts.
- Never write evidence to the system drive of the host being examined.

### Class D: Preserving Control-Asset Evidence Safely

Direct interaction with PLCs, RTUs, IEDs, and DCS controllers carries the highest risk that collection itself affects the process. The aim is to collect only what is needed, using the least invasive method, with explicit approval.

#### Decision checklist before touching a controller

- [ ] Is the process stable and under operator control?
- [ ] Have operations and the control engineer approved this specific action on this specific device?
- [ ] For a safety-related controller, has the process safety authority approved, and has the vendor's supported method been identified?
- [ ] Is the action read-only (for example, upload), and has its side effects on this model and firmware been tested in a lab?
- [ ] Is a rollback or recovery plan ready (spare unit, verified backup, redundant partner)?
- [ ] Is the connection path approved and monitored (dedicated forensic workstation, captured session)?
- [ ] Is the evidence question specific enough to justify the risk?

#### Least-invasive options

| Option | What It Preserves | Disruption Risk |
| --- | --- | --- |
| **Network-derived evidence of controller interactions** | Commands sent, source, timing, function codes | None to the controller |
| **Diagnostic buffer or event log export** | Recent controller events (mode changes, faults) | Low, but the buffer may overwrite quickly; export early if approved |
| **Logic and configuration upload (read-only)** | Current program and settings | Low to moderate; consumes communication resources and may alter access counters |
| **Comparison with a redundant partner** | Independent copy for cross-checking | Low, if done via approved methods |
| **Backup comparison** | Whether the running logic differs from the last approved backup | None to the controller if backups already exist |

**Key Points**

- If passive monitoring already recorded the download of malicious logic, the network evidence can prove **that** a change occurred, and the device upload confirms **what** the change was. Sometimes the upload can be deferred to a maintenance window without loss of the network evidence.
- Do not switch controller modes (RUN/PROGRAM/STOP) as part of evidence collection. Mode state and recent mode-change events are themselves evidence.

**Example**

A documented approval record for a Class D action:

```yaml
action_id: EV-D-0007
case: 2025-OT-014
asset: PLC-BOILER-01
class: D
action: read-only logic upload via forensic engineering workstation FWS-01
justification: Confirm whether logic differs from baseline Boiler_Main_v37 after unauthorized download alert
risk_assessment:
  process_state: stable, automatic control, boiler at 78% load
  known_side_effects: brief increase in scan time possible (lab-tested on identical model, <2 ms)
  rollback: standby controller PLC-BOILER-01B available; verified backup v37
approvals:
  operations_lead: {name: "R. Alvarez", time_utc: "2025-01-15T04:02Z"}
  controls_engineer: {name: "M. Chen", time_utc: "2025-01-15T04:04Z"}
  process_safety_informed: {name: "S. Patel", time_utc: "2025-01-15T04:05Z"}
execution:
  performed_by: A. Examiner
  session_capture: sensor SPAN session ID 88412
  tool: vendor engineering suite v18 (read-only upload mode)
  output_hash_sha256: 88fa...12de
  deviations: none
```

### Class E: Invasive or State-Altering Actions

Actions in this class should be rare and only taken when lower-risk sources cannot answer a critical question.

**Examples and safer alternatives**

| Invasive Action | Why It Is Risky | Safer Alternative |
| --- | --- | --- |
| **Power cycling a controller** | Erases volatile state; may cause process upset; may clear evidence of an ongoing attack | Use network evidence and controlled uploads; power cycle only for recovery, after evidence capture |
| **Removing a memory card from a running controller** | May fault the controller or drop retained data | Image the card during a maintenance window, or from a redundant partner |
| **Unplugging network cables to isolate a device** | May cause loss of control or view | Use firewall or switch-level containment approved by operations |
| **Firmware extraction via hardware interfaces** | May brick the device or lock read-out protection | Compare with vendor references; perform on a spare or removed device in a lab |
| **Chip-off acquisition** | Destructive to the device | Reserve for devices already removed from service |
| **Re-downloading logic to "clean" a controller** | Overwrites evidence | Preserve first; restore from verified backup only after evidence capture |

Any Class E action requires the process safety authority's approval, vendor guidance where available, a rollback plan, and a decision record.

### Preserving Volatile Evidence

Volatile evidence is perishable, and preserving it is where the tension with operations is greatest.

| Evidence | Volatility | Safe Preservation Approach |
| --- | --- | --- |
| **Active network connections and sessions** | Seconds to minutes | Network sensor records; firewall session tables exported from the boundary device rather than from endpoints |
| **Circular event buffers on devices and switches** | Minutes to hours under load | Early export by approved method; forward syslog in advance |
| **Rolling packet capture buffers** | Hours to days | Freeze and export upon suspicion |
| **Memory on HMIs, servers, and workstations** | Lost at reboot | Memory capture only after risk assessment; prefer the standby node of a pair |
| **Running processes and loaded modules** | Lost at reboot | Light triage collection if approved |
| **Controller runtime state (registers, timers)** | Lost at power cycle | Capture through historian and protocol monitoring; direct reads only with approval |
| **Session recordings and jump host state** | Depends on retention | Export recordings; do not reboot the jump host until copied |
| **Logs on devices with small buffers** | Rapid overwrite | Forward externally in advance; export first when incident is suspected |
| **Wireless and cellular gateway session data** | Short retention | Export from the gateway or carrier portal early |

**Key Points**

- The single best defense against volatility is **advance forwarding**: send device logs to a central collector continuously, so the perishable copy already exists elsewhere.
- Where memory capture is not safe, capture what the memory would show through other means (network connections through sensors, process activity through EDR telemetry if installed and approved).

### Preservation During Containment and Recovery

Containment and recovery actions can destroy evidence. Sequencing them with preservation is essential.

```mermaid
flowchart LR
    A["Suspected incident"] --> B["Safety check<br/>Process stable?"]
    B --> C["Freeze retention<br/>Protect Class A sources"]
    C --> D["Capture perishable evidence<br/>Buffers, sessions, snapshots"]
    D --> E["Containment decision<br/>(per authority matrix)"]
    E --> F["Network-level containment<br/>(reversible, non-destructive)"]
    F --> G["Deeper collection<br/>Class C and D with approvals"]
    G --> H["Eradication and rebuild"]
    H --> I["Recovery from verified baselines"]
    I --> J["Post-recovery monitoring<br/>Evidence retained for review"]
    B -. "Imminent hazard" .-> S["Safe-state action first<br/>Evidence as secondary goal"]
    S --> C
```

**Sequencing guidance**

1. **Preserve before you remediate** whenever safety allows. Reimaging a host, restoring logic, resetting credentials, or clearing malware removes the artifacts that show how the adversary got in.
2. **Prefer reversible containment**: Firewall rules, switch port shutdowns, and account disablement are reversible and preserve system state, unlike wiping or powering off.
3. **Snapshot before rebuild**: Even if a system will be rebuilt, capture an image or snapshot first.
4. **Preserve replaced hardware**: If a device is replaced, label and retain the removed device as evidence (or return it under a controlled process if the vendor requires).
5. **Keep the adversary's view in mind**: An abrupt containment can alert the adversary, prompting destructive actions. Coordinate timing of containment with the completion of critical collection when safe to do so.
6. **Document deviations**: When safety forces a preservation shortcut, record what was lost and why.

**Warning**

Never delay a safety-critical action to collect evidence. If the process safety authority orders a safe-state transition or shutdown, that takes precedence, and evidence collection continues around it.

### Integrity, Hashing, and Secure Storage

#### Integrity

- Compute cryptographic hashes (SHA-256 or stronger) at the time of collection, and record them in the chain-of-custody record and a separate hash manifest.
- Store originals in write-once or access-restricted locations and work from verified copies.
- For collection performed over a network, hash both at source (where possible) and after transfer, and confirm they match.

The verification relationship is:

$$H(\text{copy}) = H(\text{original})$$

If the two hashes differ, the copy is not bit-identical and the difference must be explained before the evidence is relied upon.

**Example**

Creating and verifying a hash manifest for a collection directory:

```bash
cd /evidence/2025-OT-014/
find . -type f ! -name 'SHA256SUMS.txt' -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS.txt

# Later verification
sha256sum -c SHA256SUMS.txt
```

**Output**

```text
./pcap/incident_window.pcapng: OK
./hmi-unit3-01/Security.evtx: OK
./hmi-unit3-01/System.evtx: OK
./plc-boiler-01/Boiler_Main_upload.zip: OK
```

#### Secure storage

| Control | Purpose |
| --- | --- |
| **Dedicated evidence repository** with role-based access | Limits who can view or alter evidence |
| **Write-once (WORM) or object-lock storage** | Prevents modification or deletion |
| **Encryption at rest and in transit** | Protects sensitive OT data such as network diagrams and logic |
| **Access logging** | Shows who accessed evidence and when |
| **Separation from production and adversary-reachable networks** | Prevents tampering |
| **Multiple copies in different locations** | Protects against loss |
| **Retention schedule and legal hold capability** | Meets legal and regulatory needs |

Because OT evidence often contains sensitive information (control logic, network topology, process parameters), the evidence repository is itself a high-value target and must be protected accordingly.

### Chain of Custody for OT Evidence

Chain of custody records must cover both digital and physical items.

| Item Type | Record |
| --- | --- |
| **Digital exports** | Source system, method, tool and version, time (UTC), examiner, hash, storage location |
| **Removed media (SD/CF, USB)** | Photographs in place, serial numbers, seal numbers, handler names, time |
| **Removed devices** | Tag number, serial number, location, wiring photographs, seal or label condition |
| **Vendor-supplied data** | Transmission channel, hash, recipient, and the vendor's contact |
| **Physical documents or logs** | Original location, copy made, original retained |
| **Photographs and video** | Camera, time, examiner, and storage location |

**Example**

A custody transfer log entry:

```text
CASE 2025-OT-014
Item: E-011  Description: Forensic export of PLC-BOILER-01 logic (Boiler_Main_upload.zip)
Hash (SHA-256): 88fa...12de
Date/Time (UTC)     Released by     Received by      Location / Purpose                      Signatures
2025-01-15 04:31    A. Examiner     Evidence store   WORM repository /cases/2025-OT-014/     A.E. / system
2025-01-16 08:55    Evidence store  B. Analyst       Read-only copy for baseline comparison  B.A.
2025-01-16 12:20    B. Analyst      Evidence store   Copy destroyed per procedure            B.A. / system
```

### Documentation That Protects the Evidence

Good documentation compensates for unavoidable state changes and makes the evidence defensible.

- **Contemporaneous notes**: Write down what was done, when, by whom, and why, as it happens.
- **Photographs and video**: Capture cabinets, wiring, indicator lights, key-switch positions, HMI screens, and any on-screen messages before touching anything. Screen photographs of ransom messages or unusual operator displays can be crucial.
- **Diagrams**: Sketch or record network connections, device locations, and the connection paths used for collection.
- **Command and tool logs**: Save terminal logs and tool output.
- **Deviations log**: Record every departure from the planned procedure.
- **Impact log**: Record every state change caused by collection (for example, "Logic upload increased scan time by ≈1 ms for about 4 s; no alarms").

**Example**

An evidence action log:

```text
Case: 2025-OT-014
UTC                Actor        Action                                          Target            Result / State change
04:02:10           A. Examiner  Requested approval EV-D-0007                    -                 Approved 04:04-04:05
04:12:30           A. Examiner  Connected forensic workstation to eng. port     Switch SW-L2-03   None (link up)
04:14:05           A. Examiner  Started read-only upload                        PLC-BOILER-01     Scan time +1.2 ms peak (sensor stat)
04:14:41           A. Examiner  Upload complete; exported project               FWS-01            None
04:15:10           A. Examiner  Hash calculated and recorded                    Boiler_Main.zip   sha256 88fa...12de
04:16:00           A. Examiner  Disconnected forensic workstation               SW-L2-03          Link down
```

### Coordination With Operations

Preservation without disruption depends on continuous coordination.

| Practice | Description |
| --- | --- |
| **Pre-brief** | Before any Class C-E action, brief the operations lead on what will happen, expected effects, and abort criteria |
| **Abort criteria** | Define in advance what observations (alarm, scan-time spike, loss of communication) trigger an immediate stop |
| **Operator observer** | Have an operator or engineer watch the process display during the action |
| **Timing** | Schedule invasive collection during stable operation, low load, or maintenance windows |
| **Two-person rule** | One person performs, another verifies and watches for adverse effects |
| **Post-action check** | Confirm process and device health after the action, and record it |
| **Clear stop authority** | Any operations or safety participant may halt an action immediately |
| **Communication channel** | Open line between the examiner and the control room throughout |

### Preserving Evidence in Special Environments

#### Remote and unmanned sites

- Evidence may be reachable only over slow or intermittent links (radio, cellular, satellite). Prefer compact exports and local capture with later retrieval.
- Sites with no on-site staff need pre-arranged procedures for a technician or vendor to collect and ship evidence, with chain-of-custody guidance.
- Enable remote log forwarding and local storage buffers to survive link outages.

#### Continuous and hazardous processes

- Processes that cannot tolerate interruption (for example, continuous chemical, refining, or power generation) require the most conservative approach: Class A and B evidence first, Class D only with explicit approval, and Class E almost never.
- Physical entry into hazardous areas requires permits, protective equipment, and escorts. Evidence collection is subordinate to site safety rules.

#### Safety instrumented systems

- Treat SIS evidence as the most sensitive. Do not connect to safety controllers without process safety authority approval and vendor-supported procedures.
- Preserve evidence of SIS status through existing diagnostic and event records, passive monitoring, and independent verification, rather than through new interactions.
- Do not bypass, force, or modify safety functions for the purpose of evidence collection.

#### Cloud and vendor-hosted components

- Data in vendor-managed cloud services (remote monitoring platforms, cloud historians) may be outside the organization's direct control. Send preservation requests to the provider quickly and confirm retention periods contractually.
- Request logs and snapshots through documented channels and record the request and response times.

### Legal, Regulatory, and Contractual Considerations

- **Legal hold**: Once litigation, regulatory investigation, or insurance claims are reasonably anticipated, suspend deletion of relevant evidence. Coordinate with legal counsel.
- **Regulatory obligations**: Sector rules and incident reporting regimes may require retention of specific records for defined periods. Confirm the current requirements for your jurisdiction and sector.
- **Privacy**: OT logs, engineering workstation data, and session recordings can contain personal data. Handle according to data protection law and policy, with access limited to those who need it.
- **Third-party evidence**: Vendor equipment or vendor-hosted data may require contractual permission to examine. Include evidence-cooperation clauses in vendor agreements.
- **Admissibility**: If criminal referral or civil litigation is possible, follow documented procedures, maintain chain of custody, and involve counsel early.
- **Safety investigations**: A cyber incident that causes a process safety event may trigger a separate safety or environmental investigation. Coordinate so that evidence preserved for one is available to the other.
- **Insurance**: Cyber insurance policies commonly impose notice and cooperation obligations, and may require use of approved forensic providers.

### Metrics for Evidence Preservation Readiness

| Metric | Purpose |
| --- | --- |
| **Percentage of critical assets with logs forwarded off-device** | Reduces dependence on perishable local evidence |
| **Capture retention depth (hours or days) at critical conduits** | Confirms sufficient look-back |
| **Percentage of controllers with verified baselines and hashes** | Enables integrity comparison |
| **Backup restoration test success rate** | Confirms recoverability and comparison sources |
| **Time from incident declaration to retention freeze** | Measures how fast perishable evidence is protected |
| **Mean time to approval for Class C and D actions** | Measures authority clarity |
| **Number of evidence actions that caused operational impact** | Should be zero or near zero |
| **Percentage of evidence items with complete chain of custody** | Measures documentation quality |
| **Time-offset register coverage** | Fraction of devices with recorded clock offsets |

The time from declaration to retention freeze can be tracked as:

$$T_{freeze} = t_{freeze} - t_{declare}$$

where $t_{declare}$ is when the incident was declared and $t_{freeze}$ is when retention on the relevant sources was actually suspended. A small $T_{freeze}$ indicates that perishable evidence is being protected promptly.

### Implementation Roadmap

```mermaid
flowchart LR
    P1["Phase 1<br/>Classify<br/>Evidence sources by<br/>collection-risk class"] --> P2["Phase 2<br/>Instrument<br/>Passive capture, log forwarding,<br/>time sync, baselines"]
    P2 --> P3["Phase 3<br/>Authorize<br/>Approval matrix, abort criteria,<br/>pre-approved procedures"]
    P3 --> P4["Phase 4<br/>Equip<br/>Forensic workstations, kits,<br/>evidence repository, legacy toolchains"]
    P4 --> P5["Phase 5<br/>Rehearse<br/>Lab tests, tabletop and<br/>functional exercises"]
    P5 --> P6["Phase 6<br/>Operate and improve<br/>Metrics, lessons learned,<br/>procedure updates"]
    P6 -. "Continuous" .-> P1
```

**Phase 1: Classify.** For each OT asset and support system, record the evidence it can provide, where copies exist off-device, and the collection-risk class of each method. Store the classification in the asset register.

**Phase 2: Instrument.** Deploy passive sensors at critical conduits, forward logs off-device, synchronize time, expand log sizes, establish baselines, and set up immutable backups.

**Phase 3: Authorize.** Create the approval matrix for Class A-E actions with named approvers and alternates. Define abort criteria and pre-approved, lab-validated procedures for common collection tasks.

**Phase 4: Equip.** Assemble dedicated forensic workstations with clean vendor software, write blockers, cables and adapters, evidence bags, cameras, and a secure evidence repository. Preserve legacy toolchains in virtual machines or dedicated hardware.

**Phase 5: Rehearse.** Validate procedures on a test bench with representative devices to measure real effects (scan-time impact, communication-resource use) before relying on them in production. Run tabletop and functional exercises featuring evidence-preservation decisions.

**Phase 6: Operate and improve.** Track metrics, review every evidence action in post-incident reviews, and update procedures after firmware changes, new device deployments, or lessons learned.

### Common Pitfalls

- **Touching controllers first**: Interacting with a PLC before collecting passive evidence risks overwriting volatile state and creating avoidable operational risk.
- **Rebooting to "make it stop"**: Restarting a compromised host or controller destroys memory-resident evidence and often removes the trail.
- **Reimaging before capture**: Rebuilding systems without snapshots or images loses artifacts that show initial access and persistence.
- **Relying on evidence only on the device**: Small circular buffers overwrite quickly, so evidence not already forwarded off-device may be gone by the time responders arrive.
- **No retention freeze**: Automated log rotation and backup rotation continue during the incident and overwrite evidence.
- **Using the suspect engineering workstation** to interrogate controllers.
- **Untested collection tools**: Running unfamiliar tools on fragile legacy hosts can crash the system.
- **Writing evidence to the examined system's disk**, altering the very artifacts being collected.
- **Ignoring time offsets**: Uncorrected device timestamps produce misleading timelines.
- **Unclear authority**: Delays and disputes about who may approve collection actions waste the perishable window.
- **Skipping documentation of state changes**: Unrecorded effects make later interpretation of the evidence unreliable.
- **Forgetting physical evidence**: CCTV, badge logs, and cabinet conditions are overwritten or lost if not exported early.
- **Evidence repository not protected**: Storing evidence on systems an adversary can reach invites tampering.
- **Assuming vendor tools are read-only**: Some engineering tools perform write operations or synchronization by default, so read-only modes and behavior must be verified in advance.
- **Treating containment and preservation as sequential opposites**: With planning, reversible containment and passive preservation can proceed together.

### Conclusion

Preserving evidence without disrupting operations is achievable when the effort is organized around three ideas: collect from the safest sources first, prepare in advance so that critical evidence already exists off-device, and govern any interaction with control assets through explicit classification, approval, and rehearsal. Passive network capture, centralized logs, historian data, engineering workstation artifacts, verified baselines, and immutable backups answer most investigative questions without touching the running process. When device-level evidence is necessary, the least invasive method is chosen, tested in a lab, approved by operations and process safety, watched by an operator, and fully documented, including any state changes it caused. Integrity hashing, secure storage, and rigorous chain of custody make the results defensible. Above all, the ordering remains fixed: human safety and process stability come first, and a well-prepared organization rarely has to choose between them and its evidence.

**Related Topics**

- Digital forensics on embedded and legacy devices
- Defining roles and authority across OT, IT, and engineering
- ICS incident response planning and playbooks
- Forensic readiness and logging architecture for OT
- Passive network monitoring and packet retention design
- Backup, golden image, and baseline management for ICS
- Chain of custody and legal hold procedures for industrial incidents
- Safe containment strategies for OT networks
- Engineering workstation and jump host forensics
- Building an ICS forensic lab and validation test bench