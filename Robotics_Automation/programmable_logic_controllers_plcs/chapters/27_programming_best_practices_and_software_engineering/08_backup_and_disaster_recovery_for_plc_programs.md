## Backup and Disaster Recovery for PLC Programs


### Overview

**Backup** is the creation of verified copies of everything needed to rebuild a control system's behavior. **Disaster recovery (DR)** is the planned, rehearsed process of using those copies to restore operation after loss of a controller, engineering station, network, site, or the integrity of the data itself (for example through corruption, human error, or malicious activity).

A PLC system's "program" is only one part of what must be recovered. A controller that is reloaded with the correct logic but with wrong hardware configuration, missing drive parameters, or lost calibration data may run incorrectly or not at all.

| Concept | Meaning |
| --- | --- |
| Backup | A stored, verifiable copy of project, configuration, and data |
| Restore | Applying a backup to a controller or device to return it to a known state |
| Recovery | Returning the whole system and process to a safe operating condition |
| Baseline | The approved, documented, currently valid version of the system |
| RPO (Recovery Point Objective) | Maximum acceptable age of the data that can be lost |
| RTO (Recovery Time Objective) | Maximum acceptable time to restore function |
| Configuration drift | Difference between the running system and the stored baseline |

**Key Points**

- A backup that has never been restored in a test is an **unverified assumption**, not a recovery capability.
- Backup design starts from business and process requirements (RPO and RTO), not from tools.
- The controller's running state can differ from the engineering project file. Both must be protected, and their difference must be monitored.
- Controller behavior on restore (retained data, mode after download, output states) is vendor- and model-specific. Confirm against the manufacturer's documentation.

### What Must Be Backed Up

A complete backup set covers every component whose loss would prevent rebuilding the system.

| Component | Contents | Notes |
| --- | --- | --- |
| PLC project (source) | Logic, tags, data types, libraries, comments, hardware configuration | Source of truth for editing; keep in version control |
| Controller upload / image | Program and configuration as actually running in the CPU | Some platforms cannot upload comments or symbols; check what is recoverable |
| Retentive and runtime data | Recipes, setpoints, counters, totalizers, calibration values | May not be part of a standard program backup; often needs a separate export |
| Safety program | Safety logic, safety configuration, signature or checksum | Often protected separately and restored under a safety procedure |
| HMI / SCADA projects | Screens, tags, alarm configuration, scripts, user accounts | Include runtime databases and historian configuration |
| Historian and alarm/event data | Archived process data and logs | Follows data retention policy, not just configuration backup |
| Drive and motion parameters | VFD, servo, and soft-starter parameter files | Frequently forgotten; a replaced drive comes up with defaults |
| Remote I/O and field device configuration | Fieldbus device parameters, smart instrument settings, IO-Link configuration | Some devices need vendor tools or are configured by the controller at startup |
| Network device configuration | Switch, router, and firewall configuration, VLANs, IP plan | Include managed switch exports and firewall rulesets |
| Engineering software | Installers, versions, licenses, drivers, add-ons, and required OS version | Old projects often open only in specific software versions |
| Documentation | Drawings, I/O lists, network diagrams, procedures, contact lists | See the documentation and change management items |
| Credentials and keys | Controller passwords, certificates, license keys, encryption keys | Store in a secured vault with controlled access, never in the backup files alone |
| Restore procedures | Written, step-by-step recovery instructions | Must be available when the network and file servers are down |

### Backup Types and Strategies

| Type | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Full | Copy of everything in scope | Simple restore | Larger storage and time |
| Incremental | Only changes since the last backup of any type | Small and fast | Restore needs the full backup plus each increment |
| Differential | Changes since the last full backup | Restore needs two sets | Grows until the next full backup |
| Event-based | Triggered by a change record or download | Ties directly to change management | Misses undocumented changes |
| Scheduled | Time-based, such as daily or weekly | Catches drift | May capture a bad state if not verified |
| Snapshot / image | Point-in-time copy of a server or virtual machine | Fast restore of engineering or SCADA servers | Not a substitute for controller-level backups |

A practical PLC backup policy usually combines **event-based backups** (after every approved change and commissioning milestone) with **scheduled backups** (to detect unrecorded changes).

#### The 3-2-1 Rule

A widely used guideline for storage resilience:

- **3** copies of the data
- **2** different storage media or systems
- **1** copy stored off-site or offline

A common extension adds **1 immutable or air-gapped copy** so that ransomware or a mistaken deletion cannot alter all copies at once. Whether this level of protection is needed depends on the risk assessment and site policy.

**Example**

| Copy | Location | Purpose |
| --- | --- | --- |
| 1 | Engineering workstation local folder | Working copy |
| 2 | Plant backup server or version-control repository | Primary backup, fast restore |
| 3 | Offline media or off-site/cloud vault, access-controlled | Protection against site loss and ransomware |

### Recovery Objectives

RPO and RTO should be set per system or process area.

$$RPO = \text{maximum tolerable data loss window}$$



$$RTO = \text{maximum tolerable time from failure to restored function}$$

**Example**

| System | Consequence of outage | RPO | RTO |
| --- | --- | --- | --- |
| Batch reactor controller | Product loss, safety concerns | Last approved change | 1 hour |
| Packaging line controller | Lost production | Last approved change | 4 hours |
| Water utility SCADA | Reduced visibility, manual operation possible | 24 hours | 8 hours |
| Non-critical utility panel | Minor inconvenience | Last approved change | 2 days |

Figures in this table are illustrative and must be derived from the site's own risk and business analysis.

The achievable RTO is the sum of the recovery steps:

$$RTO_{achieved} = T_{detect} + T_{decide} + T_{fetch} + T_{restore} + T_{verify} + T_{restart}$$

Rehearsal is the only reliable way to measure each term. Common surprises are long fetch times (backup in an inaccessible location), unavailable engineering software or licenses, and slow verification because no test plan exists.

### Backup Architecture

```mermaid
flowchart TD
    A["PLC controllers"] -->|"Scheduled and event-based upload"| B["Backup / asset management server"]
    C["HMI and SCADA servers"] -->|"Project and database backup"| B
    D["Drives and field devices"] -->|"Parameter export"| B
    E["Network devices"] -->|"Configuration export"| B
    F["Engineering workstation"] -->|"Commit and tag"| G["Version control repository"]
    G --> B
    B --> H["On-site secondary storage"]
    B --> I["Off-site or offline vault"]
    B --> J["Integrity checks and drift reports"]
    K["Secrets vault (passwords, keys, licenses)"] -.-> B
    I --> L["Recovery site or spare hardware"]
```

Design considerations:

- **Separate the backup network path from the control path** where feasible, so that backup traffic does not disturb real-time communication.
- **Limit direct access** to the backup server from the enterprise network, using the plant's segmentation design (for example the zone and conduit model in IEC 62443).
- **Use read-oriented access** for uploading from controllers wherever the platform allows, to reduce the chance of accidental writes.
- Consider **dedicated OT asset management or backup tools** that automate controller uploads, drift detection, and versioning across vendors. Capabilities and supported platforms vary by product, so evaluate against the installed base.

### Version Control and Naming

Backups are only useful if the correct one can be found quickly under pressure.

**Recommended naming pattern**

`<Site>_<Area>_<Controller>_<Type>_<Version>_<YYYYMMDD-HHMM>_<ChangeID>`

**Example:** `PlantA_Line2_PLC01_Project_v3.4.1_20260930-0412_CR2041.zip`

| Element | Purpose |
| --- | --- |
| Site, Area, Controller | Unique identification of the asset |
| Type | Project, Upload, HMI, Drive, Safety, Network |
| Version | Ties to the released baseline |
| Timestamp | Sorting and audit |
| ChangeID | Traceability to the change record |

Additional practices:

- Keep a **manifest file** per backup listing contents, software versions, firmware versions, and hash values.
- Mark backups as **Approved baseline**, **Pre-change**, **Post-change**, or **Working**, so a recovery does not restore an untested version.
- Retain a defined number of generations (for example, all baselines plus recent scheduled snapshots), following the retention policy.

**Example**

A script that creates a backup archive with a manifest and hash:

```python
import hashlib
import json
import zipfile
from datetime import datetime, timezone
from pathlib import Path

def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()

def create_backup(source_files, dest_dir, asset, version, change_id, fw_info):
    dest = Path(dest_dir)
    dest.mkdir(parents=True, exist_ok=True)
    stamp = datetime.now(timezone.utc).strftime("%Y%m%d-%H%M")
    archive = dest / f"{asset}_Project_{version}_{stamp}_{change_id}.zip"

    manifest = {
        "asset": asset,
        "version": version,
        "change_id": change_id,
        "created_utc": datetime.now(timezone.utc).isoformat(),
        "firmware": fw_info,
        "files": [],
    }
    with zipfile.ZipFile(archive, "w", zipfile.ZIP_DEFLATED) as z:
        for f in map(Path, source_files):
            manifest["files"].append({"name": f.name, "sha256": sha256(f)})
            z.write(f, arcname=f.name)
        z.writestr("MANIFEST.json", json.dumps(manifest, indent=2))

    archive_hash = sha256(archive)
    (archive.with_suffix(".sha256")).write_text(f"{archive_hash}  {archive.name}\n")
    return archive, archive_hash

if __name__ == "__main__":
    path, digest = create_backup(
        ["Line2_PLC01.project", "Line2_PLC01_tags.csv"],
        "backups", "PlantA_Line2_PLC01", "v3.4.1", "CR2041",
        {"cpu": "example-fw-2.9", "io_modules": "see hardware config"},
    )
    print(path, digest)
```

The hash confirms that the archive is unchanged since creation. It does not confirm that the contents are the correct or complete project, which is why restore testing is required.

### Controller-Level Backup Considerations

Vendor behavior differs, so the following points are prompts for verification, not universal rules.

- **Upload versus project file:** Uploading from a controller may recover logic and configuration but not source comments, tag descriptions, or organizational structure. Keep the original project file as the primary source.
- **Retentive memory:** Some platforms include retained values in a backup, some do not, and some reinitialize them on download.
- **Memory cards and storage media:** Removable memory cards may hold the program, and a card backup may be a fast recovery route. Cards can fail and require periodic checking.
- **Battery-backed memory:** Where the program or data depend on battery-backed RAM, battery failure can cause loss. Track battery replacement in maintenance.
- **Firmware and hardware match:** A restored program often needs compatible firmware. Record firmware versions with every backup.
- **Protected and encrypted programs:** Know-how protection, passwords, and encryption keys can block recovery if lost. Manage them in a controlled vault.
- **Safety controllers:** The safety program and its signature usually have specific restore and validation procedures, and may require a functional test before returning to service.
- **Redundant systems:** Backups must cover both controllers, and restore procedures must state which controller to update and in what order.
- **Mode after restore:** The controller may return in Stop, Run, or a faulted state, and outputs may take default states. Plan for this before restoring on a live process.

### Recovery Scenarios

| Scenario | Typical cause | Recovery approach |
| --- | --- | --- |
| Controller CPU failure | Hardware fault, power surge | Install identical spare, match firmware, restore program and configuration, verify I/O and retentive data |
| Program corruption or accidental erase | Interrupted download, memory fault, human error | Restore last approved baseline, compare online to offline, verify logic |
| Bad change deployed | Logic error, wrong file loaded | Execute the change's backout plan, restore the pre-change backup |
| Engineering workstation loss | Hardware failure, theft, ransomware | Rebuild from the standard image, reinstall software and licenses, pull projects from repository |
| Ransomware or malicious modification | Compromised IT/OT network | Isolate, verify clean backups, rebuild systems from trusted media, verify controller programs against baseline before restart |
| HMI/SCADA server failure | Disk failure, OS corruption | Restore virtual machine or image, restore project and database, verify tag connectivity |
| Drive or smart device replacement | Failure | Restore parameter file, verify direction and limits, run a bump test |
| Network device failure | Hardware or configuration loss | Restore configuration to identical hardware, verify VLANs and addressing |
| Site-level disaster | Fire, flood, prolonged power loss | Use off-site copies and spare hardware, follow the site business continuity plan |
| Lost credentials | Personnel change, poor records | Recover from the credential vault, or vendor recovery process, which may require reinitializing the device and losing data |

### Recovery Workflow

```mermaid
flowchart TD
    A["Incident detected"] --> B["Make process safe and stable"]
    B --> C["Assess scope: what failed, what is affected"]
    C --> D["Select recovery point (approved baseline)"]
    D --> E["Verify backup integrity (hash, manifest)"]
    E --> F{"Backup valid?"}
    F -- "No" --> G["Select previous backup or rebuild from source"]
    G --> E
    F -- "Yes" --> H["Prepare hardware and software (firmware, licenses)"]
    H --> I["Isolate outputs and confirm safe restore conditions"]
    I --> J["Restore program, configuration, data"]
    J --> K["Compare online to offline baseline"]
    K --> L["Verify I/O, communications, interlocks and safety"]
    L --> M["Controlled restart of process"]
    M --> N["Monitor stabilization"]
    N --> O["Record incident, update documents, review lessons"]
```

**Key Points**

- The first priority is **safe process state**, not speed of restoration.
- Restoring on a live or partly running process can start equipment unexpectedly. Isolate outputs or confirm the equipment state before changing controller mode.
- After any restore, verify that the controller matches the baseline and that safety functions have been validated per procedure.

### Backup Verification and Restore Testing

A backup process needs three kinds of verification.

| Level | Check | Frequency |
| --- | --- | --- |
| Integrity | Hash matches, archive opens, manifest lists all expected files | Every backup |
| Completeness | Backup contains all components in scope (controller, HMI, drives, network) | Each scheduled cycle, and after system changes |
| Restorability | Backup successfully restored to a test controller or simulator, and the result matches baseline | Periodically (for example annually), and after major changes |

**Restore test outline**

1. Select a backup at random from the archive, including at least one from off-site storage.
2. Restore it onto spare hardware, an identical test controller, or an emulator where available.
3. Compare the restored program to the expected baseline.
4. Time each step and compare to the RTO.
5. Record deficiencies (missing licenses, undocumented steps, unavailable credentials) and correct them.

**Example**

A drift check that compares the hash of a freshly uploaded controller image to the approved baseline:

```python
import hashlib
from pathlib import Path

def sha256(path: str) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()

def check_drift(baseline_path: str, uploaded_path: str) -> str:
    if not Path(baseline_path).exists() or not Path(uploaded_path).exists():
        return "ERROR: missing file"
    if sha256(baseline_path) == sha256(uploaded_path):
        return "OK: controller image matches baseline"
    return "DRIFT: controller image differs from baseline, investigate"

print(check_drift("baseline/PLC01_v3.4.1.bin", "uploads/PLC01_latest.bin"))
```

**Output**

```plaintext
DRIFT: controller image differs from baseline, investigate
```

Byte-level hashing works only when the vendor's upload format is deterministic. Many platforms embed timestamps or non-deterministic metadata in exported images, which causes false differences. In that case, use the vendor's compare tool or a normalized export (for example a text export with volatile fields removed), and treat the hash approach as [Inference] dependent on the platform's format.

### Security of Backups

Backups contain logic, network layouts, credentials, and intellectual property, so they are a valuable target.

- **Access control:** Restrict who can read, write, and delete backups. Use role-based access and individual accounts.
- **Encryption:** Encrypt backups at rest and in transit where practical, and manage the keys under a separate process. Lost keys make encrypted backups unusable.
- **Immutability and offline copies:** Use write-once or air-gapped storage for at least one copy, to protect against ransomware and deliberate deletion.
- **Integrity protection:** Store hashes separately, and consider digital signatures for release baselines.
- **Malware hygiene:** Scan engineering stations and media before connecting them to control networks. Treat restored files from unknown sources as untrusted until verified.
- **Segmentation:** Follow the site's network zone design. Avoid opening broad inbound paths from enterprise networks to controllers for the sake of backup convenience.
- **Audit logging:** Record who created, accessed, restored, or deleted backups.
- **Vault for secrets:** Keep controller passwords, license keys, and certificates in a controlled password manager or secrets vault with break-glass procedures for emergencies.

Security requirements depend on the site's risk assessment and applicable standards (for example IEC 62443 or sector regulations).

### Spare Parts and Hardware Readiness

A perfect backup is not useful without hardware to run it on.

- Maintain **critical spares** for controllers, communication modules, power supplies, and I/O modules, identified through a criticality analysis.
- Track **firmware versions** of spares, and pre-load or document the procedure to match firmware before use.
- Keep **memory cards, programming cables, adapters, and engineering laptops** ready and tested.
- Record **obsolescence status** of installed hardware. If a model is discontinued, plan a migration or a spares stockpile.
- Keep spares in a controlled, environmentally suitable location, and test them periodically.

### Engineering Workstation Recovery

Engineering stations are often the least documented part of a control system.

- Maintain a **standard, documented build** (operating system version, software versions, drivers, licenses, network settings).
- Keep **offline installers** and a license inventory, including how licenses are transferred or reissued. Some software uses hardware-bound licenses that need vendor action to move.
- Retain **older engineering software versions** needed to open legacy projects.
- Consider **virtual machine images** for legacy toolchains, so that old software can run on modern hardware. Licensing and driver compatibility for online connections vary and must be tested.
- Keep a **second, tested workstation** or a documented procedure for rapid replacement.

### Documentation and Procedures

A recovery plan should exist in a form that is available when systems are down.

Recommended contents:

- Scope, systems covered, and criticality ranking
- RPO and RTO per system
- Roles, responsibilities, and contact lists (internal, vendor, integrator), including out-of-hours contacts
- Location and access method for backups, spares, licenses, and credentials
- Step-by-step restore procedures for each system type, with expected results at each step
- Safe-state and restart procedures agreed with operations
- Decision criteria for escalation and for invoking the wider business continuity plan
- Post-recovery verification checklist
- Schedule and record of recovery tests

Store a **printed or offline copy** of essential procedures and contact information at the plant, since network shares and email may be unavailable during an incident.

### Governance, Schedule, and Metrics

**Example: Backup and recovery schedule**

| Activity | Frequency |
| --- | --- |
| Controller backup after approved change | Every change |
| Scheduled controller upload and drift check | Weekly or monthly, by criticality |
| HMI/SCADA and server backups | Daily or per RPO |
| Drive and network configuration export | After change and periodically |
| Backup integrity verification | Every backup |
| Restore test on spare or test hardware | Annually or after major change |
| Off-site/offline copy refresh | Per policy (for example monthly) |
| Spare parts audit | Annually |
| Review of the recovery plan and contacts | Annually and after incidents |

**Useful metrics**

| Metric | Indicates |
| --- | --- |
| Percentage of controllers with a current, verified backup | Coverage |
| Age of newest backup per asset | RPO compliance |
| Number of assets with drift from baseline | Configuration control |
| Restore test success rate and time versus RTO | Recovery capability |
| Percentage of assets with documented restore procedures | Readiness |
| Number of assets with unsupported or unrecoverable protection (lost passwords) | Hidden risk |

Backup coverage can be calculated as:

$$\text{Coverage} = \frac{N_{assets\ with\ valid\ backup}}{N_{assets\ in\ scope}} \times 100$$

Where "valid" is defined by the site, for example within the RPO and passing the integrity check.

### Common Mistakes and Best Practices

| Common mistake | Consequence | Best practice |
| --- | --- | --- |
| Backing up only the PLC program | Missing drive, HMI, network, or safety data | Define scope by system, using an asset inventory |
| Never testing a restore | Failure discovered during the disaster | Scheduled restore tests with timing |
| Keeping all copies on one PC or one site | Total loss in a single event | 3-2-1 rule with offline or off-site copy |
| Not recording firmware and software versions | Restore fails on incompatible versions | Manifest with versions in every backup |
| Backup taken after a bad change | Restore recreates the fault | Keep pre-change and approved-baseline copies |
| Passwords and keys unrecorded | Locked-out controllers, unrecoverable programs | Controlled vault with break-glass access |
| Storing backups on the same network share as production | Ransomware encrypts everything | Immutable or offline copy, segmentation |
| No spares or unmatched spare firmware | Long outage waiting for hardware | Criticality-based spares, firmware tracking |
| Backups not tied to change records | Cannot tell which version is authorized | Name and tag backups with change IDs |
| Assuming restore preserves runtime data | Lost recipes, totals, calibration | Separate data export and documented handling |
| Recovery plan stored only on the affected network | Inaccessible during an incident | Offline copies and printed key procedures |
| Restoring while outputs are live | Unexpected equipment motion | Safe-state and isolation steps before restore |

### Backup and Recovery Readiness Checklist

- Asset inventory listing every controller, HMI, drive, network device, and workstation
- Backup scope, RPO, and RTO defined per asset by criticality
- Automated or scheduled backups, plus event-based backups after every change
- Each backup includes a manifest with firmware, software, and version data, and a hash
- 3-2-1 storage with at least one offline or immutable copy
- Encryption, access control, and audit logging on backup storage
- Credentials, keys, and licenses stored in a controlled vault
- Version-controlled projects with tagged baselines linked to change records
- Drift detection between controllers and approved baselines
- Documented, rehearsed restore procedures with expected results
- Restore tests performed and timed, with findings closed
- Critical spares available, firmware-matched, and tested
- Engineering workstation build, installers, and licenses preserved
- Offline copies of the recovery plan and contact lists
- Safe-state and restart procedures agreed with operations and safety

### Conclusion

Backup and disaster recovery for PLC programs is a system-wide engineering discipline: identify everything needed to rebuild the control system, capture it consistently and securely, verify it, store it in independent locations, and rehearse the recovery until the achieved recovery time matches the requirement. The most valuable habits are simple: tie every backup to a version and change record, back up the whole system (not only the logic), keep credentials and software recoverable, protect at least one copy from tampering, and test restores on a schedule. With these in place, a failed controller, a bad download, or a serious cyber incident becomes a managed recovery rather than an open-ended outage.

**Next Steps**

- Build an asset inventory and assign criticality, RPO, and RTO to each controller and server
- Set up automated controller uploads with drift detection for your installed platforms
- Write and rehearse a restore procedure for your most critical controller on spare hardware
- Establish an off-site or offline backup copy and a controlled credentials vault

**Related Topics**

- Version control and configuration management for PLC projects
- Change management on live systems
- OT asset inventory and configuration monitoring tools
- Industrial cybersecurity and ransomware resilience (IEC 62443)
- Redundant controller architectures and failover
- Memory cards, battery-backed memory, and controller storage
- HMI/SCADA and historian backup strategies
- Drive parameter management and smart device replacement
- Business continuity and site disaster recovery planning
- Safety controller restore and revalidation procedures
- Spare parts management and obsolescence planning
- Recovery testing and tabletop exercises