## Backup and Archive Strategies


### Overview

A **backup** is a copy of data or system state kept so that a system can be restored after loss, corruption, failure, or an unwanted change. An **archive** is a long-term, preserved copy of records kept for retention, compliance, traceability, or historical reference, and it is not intended for routine restoration.

For PLC-based systems, the assets worth protecting go well beyond the controller program. A controller may be restorable only if the project, firmware, hardware configuration, network settings, safety program, HMI project, drive parameters, and licensing information are all available and mutually compatible. Losing any one of these can turn a short outage into a prolonged rebuild.

**Key Points**

- A backup that has never been restored is an unverified assumption, not a recovery capability.
- PLC backups must cover the whole automation system: controllers, HMI/SCADA, drives, remote I/O, network devices, safety systems, and engineering tool versions.
- Backups protect against loss. Archives protect against forgetting. Both need ownership, schedules, and retention rules.
- Version-controlled source code, scheduled device backups, and offline archives each solve a different problem, and a robust strategy combines them.
- Backups can contain sensitive logic, credentials, and network details, so they require the same protection as the live system.
- Recovery objectives (how fast, and how much data loss is tolerable) should drive the design, not the other way around.

---

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Backup** | A copy of data or configuration made for restoration after loss or damage. |
| **Archive** | A preserved, long-term copy of records or releases, retained for compliance, reference, or traceability. |
| **Golden Image** | A verified, trusted, known-good backup used as the preferred recovery source. |
| **RPO (Recovery Point Objective)** | The maximum tolerable age of the data that can be restored, which defines how much change may be lost. |
| **RTO (Recovery Time Objective)** | The maximum tolerable time to restore service after a failure. |
| **Full backup** | A complete copy of the selected assets. |
| **Incremental backup** | A copy of only what changed since the previous backup of any type. |
| **Differential backup** | A copy of what changed since the last full backup. |
| **Retention period** | How long a backup or archive must be kept before disposal. |
| **Restore test** | A deliberate recovery exercise that proves a backup is usable. |
| **Air gap / offline copy** | A copy that is not continuously reachable from the production network. |
| **Immutable storage** | Storage that prevents modification or deletion of written data for a defined period. |
| **Bare-metal recovery** | Rebuilding a device from a replacement or blank state using stored images and configuration. |

---

### What Needs to Be Backed Up

The most common recovery failure in industrial systems is an incomplete backup set. Build an asset inventory and map each asset to a backup method.

| Asset category | Examples | Notes |
| --- | --- | --- |
| **Controller program** | Logic, tags, data blocks, tasks, routines | Native project file plus a text export where the platform supports one. |
| **Controller runtime state** | Retentive values, recipe and calibration data, online values | May differ from the offline project. Capture it separately where needed. |
| **Hardware configuration** | Rack layout, module settings, I/O mapping, device addressing | Needed to rebuild a replacement controller. |
| **Firmware and module versions** | CPU, communication module, and I/O module firmware | Restoring a program to a mismatched firmware version may fail or behave differently. |
| **Safety program** | Safety logic, signatures or checksums, safety passwords | Often stored and protected separately from standard logic. |
| **Network configuration** | IP addresses, switch configuration, VLANs, firewall rules, device names | Essential for restoring communications. |
| **HMI/SCADA** | Screens, scripts, tag databases, alarm configuration, user accounts | Includes runtime configuration and historian settings. |
| **Drives and field devices** | VFD and servo parameter sets, instrument calibration, smart device configuration | Frequently overlooked, and replacements often ship with factory defaults. |
| **Motion and robot data** | Axis configuration, tuning, robot programs and calibration | Can be difficult to reproduce from scratch. |
| **Engineering software** | Installers, specific tool versions, licenses, add-ons, drivers, libraries | Old projects may open only in matching tool versions. |
| **Documentation** | Drawings, I/O lists, functional specifications, cause-and-effect matrices | Required to understand what is being restored. |
| **Credentials and keys** | Controller passwords, certificates, license keys | Store separately in a secured vault, never in plain text beside the backups. |
| **Process data** | Historian archives, batch records, audit logs | Often governed by regulatory retention rules. |

---

### Recovery Objectives and Requirements

Design starts with business and operational requirements:

1. **Identify critical assets.** Rank controllers and systems by consequence of failure (safety, production loss, quality, regulatory).
2. **Set RPO per asset.** A controller whose recipes change hourly has a very different RPO from a fixed-logic machine that is rarely modified.
3. **Set RTO per asset.** Determine how long production can stop. This drives spare hardware, hot standby, and rehearsed procedures.
4. **Choose backup frequency from RPO.** If the RPO is 24 hours, backups at least daily are needed.

$$\text{Backup interval} \le \text{RPO}$$

5. **Estimate restore duration from measured tests**, not from vendor claims or assumptions.

A simple way to express total recovery time is:

$$T_{\text{recover}} = T_{\text{detect}} + T_{\text{decide}} + T_{\text{retrieve}} + T_{\text{restore}} + T_{\text{verify}}$$

The goal is $T_{\text{recover}} \le \text{RTO}$. Teams commonly underestimate $T_{\text{retrieve}}$ (finding the right backup and the right software version) and $T_{\text{verify}}$.

---

### Backup Types and Strategies

#### Full, Incremental, and Differential

PLC project files are typically small compared with IT data, so **full backups are usually practical and preferred** for controllers. Full copies are simpler to restore and avoid dependency chains. Incremental and differential approaches are more relevant for large data sets such as historian databases and virtual machine images.

| Strategy | Storage cost | Restore complexity | Typical PLC suitability |
| --- | --- | --- | --- |
| Full | Higher | Lowest | Controller projects, HMI projects, device configuration |
| Differential | Medium | Medium (needs last full plus latest differential) | Large HMI/SCADA databases |
| Incremental | Lowest | Highest (needs full plus every incremental) | Historians, VM images |

#### Backup Triggers

A balanced program uses several triggers:

- **Scheduled backups**: daily, weekly, or monthly according to RPO and change frequency.
- **Event-driven backups**: before and after every approved change, before firmware updates, and before and after commissioning.
- **Milestone backups**: at FAT, SAT, project handover, and release baselines.
- **On-detection backups**: automatically when a change is detected in a controller.
- **Pre-maintenance backups**: before planned shutdowns or hardware replacement.

#### Online vs. Offline Backups

| Method | Description | Considerations |
| --- | --- | --- |
| **Offline (project file)** | Backup of the engineering project from the repository or workstation. | Represents *intended* logic. May not match what is running. |
| **Upload from controller** | Reading the program from the running device. | Represents *actual* logic. Upload completeness and fidelity vary by platform (for example, comments or symbolic information may not be fully retrievable). |
| **Runtime data backup** | Capturing retentive values, recipes, calibration constants. | Often needs a separate procedure from program upload. |
| **Native device backup** | Vendor-specific backup, such as memory card images or backup/restore functions. | Often the most complete restore path for that platform, but may be tied to specific hardware and firmware. |

Verify upload and restore behavior on your platform with documentation and a test controller, since fidelity differs between vendors, versions, and models.

---

### The 3-2-1-1-0 Rule

A widely used guideline for resilient backups, adapted here for industrial environments:

- **3** copies of the data (the original plus two backups).
- **2** different storage media or storage types.
- **1** copy stored off-site or in a separate location from the plant.
- **1** copy offline, air-gapped, or immutable.
- **0** errors after verification, meaning restore tests and integrity checks pass.

```mermaid
flowchart LR
    A["PLC / HMI / Drive"] --> B["Automated Backup Server (on-site)"]
    B --> C["Secondary Storage (different media)"]
    B --> D["Off-site or Cloud Copy"]
    D --> E["Offline / Immutable Archive"]
    B --> F["Integrity Check and Restore Test"]
    F --> G["Backup Report and Alerts"]
```

---

### Backup Architecture

#### Centralized Asset Management Approach

Dedicated OT backup tools connect to controllers, HMIs, drives, and network devices on a schedule, store versioned copies, compare each backup to the previous one, and alert on differences. Examples include FactoryTalk AssetCentre, versiondog, octoplant, and Copia Automation. Capabilities, device support, and licensing vary by product and version, so verify coverage for your equipment before selecting.

#### Reference Architecture

```mermaid
flowchart TD
    subgraph L1["Cell / Area Zone"]
        P1["PLC-A"]
        P2["PLC-B"]
        H1["HMI"]
        D1["Drives"]
    end
    subgraph L3["Site Operations Zone"]
        BS["Backup and Asset Management Server"]
        VC["Version Control Repository"]
        LOG["Log Collector / SIEM"]
    end
    subgraph DMZ["Industrial DMZ"]
        REP["Replication Gateway"]
    end
    subgraph ENT["Enterprise / Cloud"]
        OFF["Off-site Encrypted Storage"]
        IMM["Immutable Archive"]
    end
    P1 --> BS
    P2 --> BS
    H1 --> BS
    D1 --> BS
    BS --> VC
    BS --> LOG
    BS --> REP
    REP --> OFF
    OFF --> IMM
```

Design principles:

- Place the backup server in a protected zone, and allow only the required industrial protocols from it to the controllers.
- Use one-way or tightly controlled replication across zone boundaries.
- Avoid direct inbound access from enterprise or internet networks to the backup server.
- Use dedicated service accounts with least privilege for automated device access.

#### Combining Version Control and Device Backup

These two mechanisms serve different purposes and complement each other:

| Aspect | Version Control (e.g., Git) | Device/Asset Backup |
| --- | --- | --- |
| Captures | Intended source and release history | Actual device state |
| Strength | Review, diff, branching, traceability | Disaster recovery, drift detection |
| Weakness | May not reflect online edits or runtime data | Less suited to code review and history of intent |
| Use together | Compare device backup against tagged release to detect drift | Commit post-change uploads to the repository |

---

### Backup Procedures

#### Controller Backup Checklist

1. Record controller name, model, serial number, firmware revision, and mode.
2. Confirm the engineering software version that matches the project.
3. Capture the program (upload or native backup) and store it with a unique, structured name.
4. Capture runtime data, recipes, and retentive values if they are not in the program.
5. Capture hardware configuration, module firmware versions, and network settings.
6. Compute a checksum and record it in a manifest.
7. Store the backup in the primary repository and trigger replication to secondary locations.
8. Record who performed the backup, when, and why (linked to a change ID where applicable).
9. Run an automated or manual integrity check.

Be aware that some upload or backup operations can affect controller performance or briefly alter behavior on certain platforms. Confirm the behavior in documentation and test it on non-critical equipment before running it on live critical processes.

#### Naming Convention

A consistent, sortable name makes retrieval faster during an emergency.



```
<Site>_<Area>_<Device>_<Type>_<YYYYMMDDThhmmssZ>_<Version>_<Reason>.<ext>

Example:
PLANT1_LINE3_PLC-A_FULL_20261108T060000Z_v2.4.1_SCHEDULED.zip
PLANT1_LINE3_PLC-A_FULL_20261103T214500Z_v2.4.0_PRE-CR-2026-0142.zip
```

Use UTC timestamps to avoid ambiguity across time zones and daylight saving changes.

#### Backup Manifest

Each backup set should include a manifest describing contents and integrity data.

**Example**

```json
{
  "backup_id": "PLANT1_LINE3_PLC-A_FULL_20261108T060000Z",
  "created_utc": "2026-11-08T06:00:00Z",
  "device": {
    "name": "PLC-Line3-A",
    "model": "Controller model X",
    "serial": "SN-000123",
    "firmware": "34.011"
  },
  "engineering_tool": "Vendor Studio 2x.y (build 123)",
  "trigger": "scheduled",
  "change_request": null,
  "operator": "svc-backup",
  "files": [
    {"name": "PLC-Line3-A.project", "sha256": "<hash>"},
    {"name": "PLC-Line3-A.runtime.dat", "sha256": "<hash>"},
    {"name": "network_config.json", "sha256": "<hash>"}
  ],
  "verified": true
}
```

---

### Automation Example

The script below builds a manifest, writes a timestamped archive, and verifies checksums. It illustrates the general approach for a backup folder that has already been collected from a device. Device-specific collection is vendor dependent and is not shown.

**Example**

```python
import hashlib
import json
import shutil
from datetime import datetime, timezone
from pathlib import Path


def sha256_of(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def build_manifest(src: Path, device: str, trigger: str) -> dict:
    files = []
    for p in sorted(src.rglob("*")):
        if p.is_file() and p.name != "manifest.json":
            files.append({"name": str(p.relative_to(src)), "sha256": sha256_of(p)})
    return {
        "device": device,
        "created_utc": datetime.now(timezone.utc).isoformat(),
        "trigger": trigger,
        "files": files,
    }


def create_backup(src_dir: str, dest_dir: str, device: str, trigger: str = "scheduled") -> Path:
    src = Path(src_dir)
    stamp = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%SZ")
    name = f"{device}_FULL_{stamp}"
    manifest = build_manifest(src, device, trigger)
    (src / "manifest.json").write_text(json.dumps(manifest, indent=2))
    archive = shutil.make_archive(str(Path(dest_dir) / name), "zip", root_dir=src)
    return Path(archive)


def verify_backup(archive: Path, scratch: str) -> bool:
    out = Path(scratch)
    if out.exists():
        shutil.rmtree(out)
    shutil.unpack_archive(str(archive), str(out))
    manifest = json.loads((out / "manifest.json").read_text())
    ok = True
    for entry in manifest["files"]:
        target = out / entry["name"]
        if not target.exists() or sha256_of(target) != entry["sha256"]:
            print(f"FAIL: {entry['name']}")
            ok = False
    return ok


if __name__ == "__main__":
    archive = create_backup("./collected/PLC-Line3-A", "./backups", "PLC-Line3-A")
    print("Created:", archive.name)
    print("Verified:", verify_backup(archive, "./verify_tmp"))
```

**Output**



```
Created: PLC-Line3-A_FULL_20261108T060000Z.zip
Verified: True
```

Checksums prove the stored copy is intact relative to when the manifest was written. They do not prove that the backup can be restored to a controller, so they do not replace restore testing.

---

### Retention and Archival

Backups and archives have different retention logic.

| Tier | Purpose | Typical content | Example retention pattern |
| --- | --- | --- | --- |
| **Operational backups** | Rapid recovery | Latest scheduled and pre/post-change backups | Keep a rolling set, for example daily for a short window, weekly for a longer window |
| **Baseline archives** | Reference to released, approved versions | Tagged release packages, FAT/SAT snapshots | Keep for the life of the asset plus an agreed period |
| **Compliance archives** | Regulatory evidence | Validated software versions, audit trails, batch records | Keep for the period required by regulation or contract |
| **Decommission archive** | Final record at end of life | Last known-good package and documentation | Keep per policy after the system is retired |

Retention periods are determined by regulation, contract, insurance, and internal policy. Consult your quality, legal, and compliance functions rather than adopting a generic number. Regulated industries (for example, FDA-regulated manufacturing under 21 CFR Part 11 or EU GMP Annex 11) often have specific record retention and accessibility expectations.

#### Grandfather-Father-Son Rotation

A classic rotation scheme keeps a hierarchy of backups so that recent history is dense and older history is sparse:

- **Son**: frequent backups (for example, daily), kept briefly.
- **Father**: less frequent (for example, weekly), kept longer.
- **Grandfather**: infrequent (for example, monthly or per release), kept longest.

Do not let rotation delete a backup that is a designated baseline, an evidence copy for an open investigation, or under legal hold.

#### Archive Package Contents

An archive release package should be self-explanatory to someone opening it years later:

- Project source and compiled artifacts.
- Native and text-exported formats where available.
- Hardware, firmware, and network configuration records.
- Exact engineering software and driver versions, and installers or a reference to where they are stored.
- Licensing information and activation instructions.
- Release notes, change request references, and test evidence.
- Drawings, I/O lists, and functional specifications.
- A README describing contents, restore steps, and contacts.
- Checksum manifest and archive creation record.

---

### Long-Term Preservation Challenges

PLC archives face problems specific to long equipment lifecycles, which commonly run decades.

| Risk | Description | Mitigation |
| --- | --- | --- |
| **Media degradation** | Optical discs, USB drives, and tapes can degrade or become unreadable. | Use managed storage with periodic integrity checks and refresh copies to new media on a schedule. |
| **Format obsolescence** | Proprietary project formats may require tools that are no longer supported. | Archive the engineering software and OS or virtual machine image, and keep open-format exports. |
| **Software license loss** | Licenses may be tied to hardware dongles, vendors, or cloud activation that no longer exists. | Document licensing, retain dongles securely, and confirm offline activation options. |
| **Hardware obsolescence** | Replacement controllers or modules may be discontinued. | Maintain spares, document migration paths, and keep configuration in a form that supports migration. |
| **Knowledge loss** | Staff turnover erases the context. | Keep documentation, README files, and recovery runbooks alongside the archive. |
| **Environment dependency** | Projects may require old operating systems or drivers. | Preserve a virtual machine image of the engineering workstation. |

An engineering workstation virtual machine is often the most reliable way to guarantee the project opens years later, provided the VM and its licensing remain usable. Check the vendor's license terms for virtualization.

---

### Security of Backups

Backups are high-value targets. They can reveal control logic, network topology, passwords, and certificates, and they are also the recovery path after a cyber incident such as ransomware.

- **Access control.** Limit read and write access using role-based accounts, and keep the ability to delete backups separate from the ability to create them.
- **Encryption.** Encrypt backups at rest and in transit where practical, and manage keys in a separate secured location. Losing the key means losing the backup.
- **Immutability and air gaps.** Keep at least one copy that attackers cannot modify or delete from the production network, such as immutable object storage or offline media.
- **Credential handling.** Do not store passwords in plain text in backup folders, and use a vault.
- **Integrity.** Use checksums or digital signatures to detect tampering.
- **Malware hygiene.** Scan engineering workstations and transfer media, and avoid restoring from a copy that may have been taken after compromise. Prefer a known-good baseline from before the suspected event.
- **Network segmentation.** Isolate the backup system and restrict the protocols it uses. Industrial security guidance such as IEC 62443 and NIST SP 800-82 discusses zone and conduit design and configuration management.
- **Logging.** Record every backup, restore, access, and deletion event in a protected audit log.

---

### Restore Procedures and Testing

A tested, documented, rehearsed restore procedure is the value of the backup system. A written runbook reduces errors under pressure.

#### Restore Runbook Outline

1. **Declare and scope.** Confirm the failure, affected equipment, and authority to proceed. Notify operations and safety personnel.
2. **Make the plant safe.** Ensure the process is in a safe state and that restoring will not cause unexpected motion or output changes. Lock out and isolate as required.
3. **Preserve evidence.** If the failure may be a security incident or the cause is unknown, preserve the failed device state and logs before overwriting anything.
4. **Select the backup.** Choose the correct, verified backup. Prefer the most recent known-good backup before the problem, and confirm it matches the device model, firmware, and project version.
5. **Prepare the target.** Match firmware and module versions. Verify hardware configuration and addressing.
6. **Restore.** Perform the vendor-appropriate restore, following documented procedure.
7. **Restore runtime data.** Reload recipes, calibration constants, and retained values as needed.
8. **Verify.** Compare the restored program to the backup, check diagnostics, communications, and I/O mapping, and perform functional checks under supervision.
9. **Return to service.** Obtain operations sign-off, bring the process up in stages, and monitor closely.
10. **Record.** Document the event, actions taken, time to recover, and lessons learned.

```mermaid
flowchart TD
    A["Failure Detected"] --> B["Make Process Safe"]
    B --> C{"Possible Security Incident?"}
    C -- "Yes" --> D["Preserve Evidence and Isolate"]
    C -- "No" --> E["Select Verified Backup"]
    D --> E
    E --> F["Match Firmware and Hardware"]
    F --> G["Restore Program and Runtime Data"]
    G --> H["Compare and Verify"]
    H --> I{"Verification Passed?"}
    I -- "No" --> J["Troubleshoot or Select Earlier Backup"]
    J --> F
    I -- "Yes" --> K["Operations Sign-off and Staged Startup"]
    K --> L["Record Event and Review"]
```

#### Restore Testing

| Test type | Description | Suggested frequency |
| --- | --- | --- |
| **Integrity check** | Verify checksums and readability of stored backups. | Automated, with every backup |
| **Compare test** | Compare the latest device backup to the baseline or previous backup. | Scheduled, such as daily or weekly |
| **Lab restore** | Restore onto a spare or test controller and verify behavior. | Periodic, such as annually or after major changes |
| **Tabletop exercise** | Walk the team through a failure scenario using the runbook. | Periodic |
| **Full disaster recovery drill** | Rebuild a representative system from the off-site copy. | Periodic, for the most critical systems |

Frequencies are suggestions. Set yours based on risk and criticality. Record the measured restore duration in each test, because it validates the RTO.

---

### Special Considerations

#### Controllers with Memory Cards or Removable Storage

Some controllers store the program on a removable memory card. A card image is a useful backup source, but cards can fail. Keep spare, pre-loaded, labeled cards for critical machines, and document how to load them. Mixing card images across different firmware versions may cause problems on some platforms, so verify compatibility.

#### Controllers Without Easy Upload

Some controllers cannot upload the full original project, for example if only compiled code is stored in the device. For these, the offline project repository is the only complete source, which makes disciplined version control essential. Confirm the upload capability of every controller model during commissioning.

#### Safety Systems

Safety programs may need separate handling, such as specific safety passwords, signatures or checksums, and validation procedures after restore. A restored safety program normally requires verification against the validated version, and may require re-validation, according to your functional safety procedures. Consult the vendor documentation and your safety lifecycle requirements.

#### Redundant and Hot-Standby Systems

Redundancy protects against hardware failure but not against bad logic or malicious changes, since a faulty program replicates to the standby partner. Redundancy is not a substitute for backup.

#### Cloud and Virtualized Environments

Virtualized SCADA servers and historians can be protected using VM snapshots and image-based backup. Snapshots alone are not a backup strategy, because they typically live on the same storage as the source. Replicate images to separate storage.

#### Remote and Unattended Sites

Where connectivity is limited, schedule backups for available windows, store local copies at the site, and replicate when the link is available. Consider capacity and security of the remote link.

#### Spare Parts Strategy

Backups are only useful if replacement hardware exists. Maintain critical spares, record their firmware versions, and keep them pre-staged where feasible. Many spare controllers need firmware alignment before a program can be loaded.

---

### Governance and Documentation

- **Policy.** A written backup and archive policy defines scope, frequency, retention, storage, security, roles, and restore testing.
- **Ownership.** Each asset class has a named owner who is accountable for its backup.
- **Inventory.** An up-to-date inventory lists every device, its backup method, schedule, and last verified backup date.
- **Linkage to change management.** Every approved change triggers pre- and post-change backups, and the resulting baseline is recorded.
- **Monitoring.** Failed or overdue backups raise alerts to a monitored queue, and unattended failures are a common weakness.
- **Training.** Technicians should be trained on the restore runbook and have practiced it.
- **Review.** Review the strategy after incidents, major system changes, and at least periodically.

**Example backup inventory**

| Asset | Type | Method | Frequency | Last verified backup | Copies | Owner |
| --- | --- | --- | --- | --- | --- | --- |
| PLC-Line3-A | Controller | Automated upload and native backup | Daily plus pre/post-change | 2026-11-08 | 3 | Control Engineering |
| Line3-HMI | HMI | Project and runtime backup | Weekly plus pre/post-change | 2026-11-07 | 3 | Control Engineering |
| Line3-VFD-01 | Drive | Parameter export | Monthly plus pre/post-change | 2026-10-31 | 2 | Maintenance |
| Switch-L3-01 | Network | Config export | Weekly | 2026-11-07 | 3 | IT/OT Network |
| Historian-01 | Server | Image and database backup | Daily incremental, weekly full | 2026-11-08 | 3 | IT/OT Operations |

---

### Metrics and Continuous Improvement

| Metric | Definition | Purpose |
| --- | --- | --- |
| Backup coverage | Devices with a current verified backup / total devices | Measures completeness |
| Backup success rate | Successful backups / scheduled backups | Measures reliability |
| Restore test success rate | Passed restore tests / total restore tests | Measures confidence in recovery |
| Measured restore time | Actual time to restore in tests | Validates RTO |
| Backup age | Time since last successful backup per device | Validates RPO |
| Drift count | Devices differing from baseline without approved change | Measures control effectiveness |
| Immutable copy coverage | Devices with an off-site, immutable copy / total devices | Measures resilience to ransomware |

$$\text{Backup coverage} = \frac{N_{\text{devices with verified backup}}}{N_{\text{total devices}}} \times 100\%$$



$$\text{Backup success rate} = \frac{N_{\text{successful}}}{N_{\text{scheduled}}} \times 100\%$$

Set targets from your own risk assessment, since no universal benchmark applies.

---

### Common Pitfalls

- **Untested backups** that fail when needed.
- **Backing up only the controller program**, while omitting HMI, drives, network devices, and safety data.
- **Storing the only backup on the engineering laptop**, or on the same server as the live system.
- **No record of firmware and software versions**, making restoration to a matching environment difficult.
- **Backups that exist but cannot be found quickly** because of inconsistent naming and storage.
- **Silent failures**, where scheduled jobs stop running and nobody notices.
- **Overwriting the only good copy** during rotation or when saving a new version.
- **Relying on redundancy or snapshots** as if they were backups.
- **Unprotected backups** containing passwords or sensitive logic.
- **Restoring a copy taken after compromise** and reintroducing malicious logic.
- **Ignoring runtime data** such as recipes and calibration constants that are not in the program.
- **Forgetting the engineering software**, licenses, and operating system needed to open archived projects.
- **No retention policy**, which leads to either unbounded storage growth or premature deletion.

---

**Conclusion**

Sound backup and archive strategies combine complete asset coverage, defined recovery objectives, multiple verified copies (including an offline or immutable one), disciplined linkage to change management, protected storage, and regular restore testing. Backups address fast recovery, and archives preserve approved baselines and evidence over a system's long life. Platform capabilities, upload fidelity, and restore behavior vary by vendor, model, and firmware version, so confirm specifics against vendor documentation and prove them through rehearsed restore tests in your own environment.

**Related Topics**

- Change management and audit trails
- Version control workflows for PLC projects (Git, PLCopen XML, text-based exports)
- Disaster recovery and business continuity planning for control systems
- OT cybersecurity: IEC 62443 and NIST SP 800-82 configuration management and ransomware resilience
- Asset inventory and configuration drift detection for industrial controllers
- Functional safety lifecycle and safety program validation after restore
- Computerized system validation and data integrity (GAMP 5, 21 CFR Part 11, EU Annex 11)
- Engineering workstation virtualization and image management
- Spare parts management and controller migration planning
- Immutable storage, encryption, and key management for OT backups
- Historian and SCADA database backup and recovery
- Automated testing and simulation of restored PLC logic