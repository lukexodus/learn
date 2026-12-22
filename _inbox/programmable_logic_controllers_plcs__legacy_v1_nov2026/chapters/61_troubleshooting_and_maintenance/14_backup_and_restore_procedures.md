## Backup and Restore Procedures


### Prerequisites and Learning Progression

Backup and restore work for PLC systems depends on several foundations. Each is listed with a short refresher so the later sections rest on firm ground.

| Prerequisite | Why it is needed first | Refresher |
| --- | --- | --- |
| PLC memory architecture | What gets backed up depends on where it lives. | A PLC typically holds a *load memory* (the stored program and configuration, often non-volatile), a *work memory* (the running program and data, often volatile), and *retentive memory* (values deliberately preserved across power loss). Terminology varies by vendor. |
| Project components | A complete backup covers more than the logic. | A PLC project usually includes program logic, hardware configuration, network and device settings, tag or symbol data, recipes, and HMI projects. |
| Online and offline | Backup methods differ based on whether the PLC is running. | *Offline* means working on a project file on a computer. *Online* means connected to a live controller. Uploading reads the controller's content into a project. Downloading writes a project into the controller. |
| Version control | A backup must be identifiable and comparable. | Version control records who changed what, when, and why, so any earlier state can be recovered. |
| Failure and recovery objectives | They set how often and how fast backup and restore must be. | The *Recovery Point Objective (RPO)* is the maximum acceptable data loss measured in time. The *Recovery Time Objective (RTO)* is the maximum acceptable time to restore service. |
| Safe working practice | Restores can start machinery. | Lockout/tagout (LOTO) isolates and locks energy sources before work. A restore must never start equipment unexpectedly. |
| Basic file integrity | A backup that is corrupt is worthless. | A *checksum or hash* is a fixed-length value computed from a file. If the file changes, the hash changes. |

**Learning progression used in this reference**

1. We need to know what a "backup" actually contains first, because many failed restores come from backups that were incomplete.
2. Then upload versus download behavior and the methods available, because they decide what is captured and what is overwritten.
3. Then planning (RPO, RTO, frequency, storage), because it turns methods into a policy.
4. Then restore procedures, validation, and testing, because a backup is only proven by a successful restore.
5. Then automation, security, documentation, and governance, because they keep the process reliable over years.

### Starting Concrete: One Failed CPU, Two Outcomes

Consider a PLC controlling a bottling line. Its CPU fails at 03:00 on a Sunday, and a spare CPU of the same model is on the shelf.

**Outcome A: no usable backup.** The spare CPU is installed but is blank. The original program exists only as an old copy on an engineer's laptop, last updated eight months ago. Several changes made since then (modified setpoints, one added interlock, a corrected sensor scaling) are lost. The line restarts only after days of reconstruction and testing, and subtle faults remain.

**Outcome B: current, verified backup.** The technician loads the latest verified backup into the spare CPU, restores network settings, runs a defined verification checklist, and the line restarts in a couple of hours with the logic exactly as it was running.

The hardware is identical in both outcomes. The difference is the quality of the backup process.

```mermaid
flowchart LR
    A["CPU fails"] --> B{"Current verified backup available?"}
    B -->|"Yes"| C["Load backup, restore settings, verify, restart"]
    B -->|"No"| D["Reconstruct from old copies or drawings"]
    C --> E["Short outage, known state"]
    D --> F["Long outage, uncertain state"]
```

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Backup** | A saved, restorable copy of controller content and related project data. |
| **Restore** | Returning a system to a known state from a backup. |
| **Upload** | Reading the program and configuration from the controller into a programming software project. |
| **Download** | Writing a project from programming software into the controller. |
| **Archive** | A packaged project file, often compressed, containing logic, configuration, and sometimes documentation. |
| **Image (or full backup)** | A copy of the whole device state, which may include firmware, configuration, and data. Availability varies by platform. |
| **Master (golden) copy** | The authorized reference version of the program, held under change control. |
| **Retentive data** | Values preserved across power cycles, such as counters, setpoints, and recipe values. |
| **Online (live) data** | Current values in the running controller, which can differ from the stored initial values in the program. |
| **Compare (diff)** | A function that checks a controller's content against a stored project. |
| **Firmware** | The operating software embedded in a module or device. |
| **Full, incremental, differential** | Backup types distinguished by how much data they copy relative to earlier backups. |
| **3-2-1 rule** | A common guideline: at least 3 copies of data, on 2 different media types, with 1 copy off site. |
| **RPO / RTO** | Recovery point objective and recovery time objective, defined above. |
| **Disaster recovery (DR)** | Planned response and restoration after a major loss of a site or system. |
| **Immutable backup** | A backup that cannot be altered or deleted for a set retention period. |
| **Air gap** | Isolation of a backup copy from the network so malware cannot reach it. |

### What a Complete Backup Contains

A PLC system is more than one file. A complete backup strategy covers every layer that must be recreated for a replacement to behave like the original.

| Layer | Typical contents | Common omission |
| --- | --- | --- |
| **Controller program** | Logic blocks or routines, data blocks, user-defined types, libraries | Libraries or add-on instructions stored elsewhere |
| **Hardware configuration** | Rack layout, module types and addresses, module parameters (input filters, ranges, output fault behavior) | Module parameters changed online but not saved in the project |
| **Network configuration** | IP addresses, subnet masks, device names, fieldbus node addresses, network topology, switch settings | Managed switch configurations |
| **Tag and symbol data** | Variable names, comments, descriptions | Comments stripped when only compiled code is stored |
| **Online (live) values** | Current setpoints, tuning parameters, recipe values, retentive counters | Values that differ from the project's initial values |
| **Safety program** | Safety logic and signatures or checksums, safety parameters | Safety passwords and validation records |
| **Motion and drive parameters** | Drive parameter sets, servo tuning, axis configuration | Drive parameters stored only inside the drive |
| **HMI and SCADA projects** | Screens, alarms, tag links, scripts, users | HMI runtime settings and recipes |
| **Remote I/O and field devices** | Smart device parameters, remote station configuration, instrument configuration | Smart transmitter configuration |
| **Network devices** | Managed switch, router, and firewall configuration files | Often never backed up |
| **Licenses and keys** | Software license files, dongles, activation records | Activation limits that block reuse on a new device |
| **Documentation** | Drawings, I/O lists, network diagrams, procedures | Drawings that do not match the installed system |
| **Software tools** | The programming software version and required add-ons used to open the project | A project that opens only in a specific tool version |
| **Credentials** | Passwords and certificates, stored under access control | Lost passwords that prevent access to the controller |

**Key Points**

- Values changed online in a running controller may exist only in the controller. A project file on a laptop can differ from what is running. Capturing the controller's actual content, in addition to the stored project, protects against this gap.
- The programming software version matters. A project archived with one software version may not open, or may behave differently, in another. Keep the installer and the version record with the backup.
- Behavior and terminology differ across vendors and models, so confirm in the vendor documentation exactly what each backup method captures.

### Upload, Download, and Compare: Behavior to Understand First

Backup and restore operations move data in two directions, and confusing them is a common source of damage.

| Operation | Direction | Effect | Typical risk |
| --- | --- | --- | --- |
| **Upload** | Controller → computer | Reads the controller's content into a project | Uploaded content may lack comments, symbols, or structure if only compiled code is stored in the controller (vendor- and model-dependent) |
| **Download** | Computer → controller | Writes the project into the controller | Overwrites the running program, may reset retentive data, and may stop the CPU |
| **Compare** | Both | Checks differences between controller and project | None, if read-only |

```mermaid
flowchart LR
    P["Project file on computer"] -- "Download: overwrites controller" --> C["PLC controller"]
    C -- "Upload: reads controller" --> P
    P <-. "Compare: read-only check" .-> C
```

**What a download can affect (behavior varies by platform and configuration)**

- The CPU may need to go to a stop state for some changes, or may support limited changes while running.
- Retentive values may be preserved, reset to initial values, or overwritten by initial values in the project, depending on configuration.
- Outputs may change state during the transition, so the process must be in a safe condition.
- Module parameters and network settings may be rewritten.

**Pre-download checklist**

1. Confirm the target CPU identity (name, address, serial number) matches the intended machine. Downloading to the wrong CPU is a recognized human-error failure mode.
2. Capture the controller's current content first, so the pre-download state can be recovered.
3. Confirm the process is in a safe state and obtain operations approval.
4. Review how retentive data will be handled.
5. Check LOTO and area clearance as required by the site.

**Key Points**

- Always take a backup of the current controller content before any download, even when the intent is to replace it with a known good version.
- Use the compare function to learn whether the running controller differs from the master copy before overwriting anything.

### Backup Methods for PLC Systems

| Method | How it works | Strengths | Limitations |
| --- | --- | --- | --- |
| **Project archive from programming software** | The engineer saves the full project (logic, configuration, symbols) to an archive file | Rich content, readable and editable | May not reflect online changes; depends on discipline |
| **Upload from controller** | Programming software reads the controller into a new project | Captures what is actually running | May lose symbols or comments depending on platform; needs access to the live device |
| **Memory card or removable media backup** | The controller writes the program and configuration to a card, or the card is cloned | Fast restore by swapping or reading the card | Card can fail or be lost; content and behavior vary by platform |
| **Controller-resident backup or snapshot feature** | The controller stores a backup in its own non-volatile memory | Quick local restore | Lost if the controller fails, so it is not a substitute for off-device copies |
| **Automated backup tool** | A server-based tool uploads and stores controller content on a schedule and compares versions | Consistent, detects unplanned changes, creates history | Needs licensing, network access, and security design |
| **Version control repository** | Text-based exports of logic are committed to a version control system | Line-by-line history and review | Not all platforms export readable text; binary files are harder to compare |
| **Disk image of engineering workstation or HMI computer** | The whole computer drive is imaged | Fast recovery of tools, licenses, and software | Large; images age as software changes |
| **Configuration export from network devices** | Switch, router, and firewall configurations saved as files | Quick network restore | Manual unless automated |
| **Parameter backup from drives and smart devices** | Drive software or fieldbus tools read parameters | Restores tuning and settings | Per-device effort |
| **Documentation snapshot** | Print or export drawings, I/O lists, and setting records | Aids manual reconstruction | Quickly outdated without updates |

**Combining methods**

No single method covers every layer. A practical approach pairs several:

- **Automated scheduled uploads and comparisons** for controller content and drives.
- **Manual project archives** after every approved change, stored under version control.
- **Removable media copies** for fast local recovery where the platform supports it.
- **Configuration exports** for switches and gateways.
- **Workstation and HMI images** for engineering and operator computers.
- **Off-site or offline copies** of everything above.

### Planning: RPO, RTO, Frequency, and Retention

**Setting objectives**

| Objective | Question | Example reasoning |
| --- | --- | --- |
| **RPO** | How much recent change can the plant afford to lose? | If logic changes are rare and always archived at change time, a controller backup monthly may suffice. If recipes change daily, recipe data needs daily backup. |
| **RTO** | How fast must the system be running again? | A line losing a large amount per hour of downtime justifies pre-staged spares and a rehearsed restore. |

Different data types have different objectives:

| Data type | Change frequency | Illustrative backup trigger |
| --- | --- | --- |
| Program logic | Occasional, under change control | After every approved change and on a periodic schedule |
| Hardware and network configuration | Rare | After every change and on a periodic schedule |
| Recipes, setpoints, tuning values | Possibly frequent | Daily, weekly, or at each change, depending on how often they change |
| HMI project | Occasional | After every change and periodically |
| Historian and process data | Continuous | Handled by database backup practices with their own objectives |

The frequencies above are illustrative. The actual schedule should come from how often each item changes and how much loss the plant can accept.

**Backup types and storage requirement**

| Type | What is copied | Restore need | Storage |
| --- | --- | --- | --- |
| **Full** | Everything | The one backup | Highest |
| **Incremental** | Changes since the last backup of any type | The full backup plus every later incremental | Lowest |
| **Differential** | Changes since the last full backup | The full backup plus the latest differential | Medium |

For most PLC projects, full copies are small enough that simple full backups are practical, so incremental schemes mainly matter for large HMI, historian, or workstation images.

**Storage sizing**

If one full backup set has size $S$, backups run every $\Delta t$ days, and copies are retained for $R$ days, the approximate storage for full copies is:

$$Storage \approx S \times \frac{R}{\Delta t}$$

**Example**

A site has 300 MB of PLC and HMI backup per full set, backs up daily ($\Delta t = 1$), and retains 90 days ($R = 90$):

$$Storage \approx 300\ \text{MB} \times 90 = 27{,}000\ \text{MB} \approx 27\ \text{GB}$$

Compression or deduplication can lower this. The point of the formula is that retention, not any single backup, dominates storage need.

**Checkpoint 1.** A site has a full backup set of 500 MB, runs it every 7 days, and retains copies for 84 days. What is the approximate storage for full copies? (Answers at the end.)

**The 3-2-1 rule applied**

| Element | Example |
| --- | --- |
| 3 copies | Working copy in the engineering repository, a copy on a backup server, and a copy off site or offline |
| 2 media types | Server disk and removable or cloud-based storage |
| 1 off site | A copy stored away from the plant, or an offline copy kept in a separate fire-rated location |

A copy kept only on the same network as the controllers can be encrypted or deleted by the same attack or disaster that damages the plant, which is why at least one offline or immutable copy is recommended.

**Retention**

Retain enough history to roll back to a state before an unnoticed problem began. Many sites keep recent daily or weekly copies, plus monthly and yearly copies, but the right retention depends on regulatory requirements, change frequency, and how long problems can go undetected. Regulated industries may impose specific record-retention periods, so check the applicable requirements.

### Backup Procedures: Step by Step

**A. Manual project archive after a change**

1. Complete and test the approved change under the site's change process.
2. Compare the controller with the project to confirm the project matches what runs.
3. Save the project archive with a clear name (see naming convention below).
4. Record the change in a revision log: date, author, reason, approval reference.
5. Store the archive in the controlled repository and copy it to secondary and off-site locations.
6. Compute and record a checksum of the archive.
7. Update the master (golden) copy designation.

**B. Controller upload backup**

1. Confirm the PLC identity and connect through the approved access path.
2. Where the platform allows it, use a read-only or monitoring connection, since an upload should not change the controller.
3. Upload the program and configuration.
4. Capture live values for variables that change in operation (setpoints, recipes, tuning, counters), using the platform's method for saving online data.
5. Save the result with metadata (device name, firmware version, date, software version).
6. Compare against the master copy and note differences.
7. Store, checksum, and replicate the result.

**C. Removable media or controller-resident backup**

1. Follow the vendor-documented procedure to write the backup. Some platforms write the backup to a card automatically, and others require a specific command.
2. Label the media with the device name, date, and firmware version.
3. Verify that the card contents are readable on an engineering workstation or by the controller.
4. Store a second copy of the card contents off the device.

**D. Network device and drive backup**

1. Export the configuration of each managed switch, router, firewall, and gateway using the vendor tool or a command-line export.
2. Read and save parameter sets from drives and smart devices using the vendor software.
3. Store each file with the device name, model, firmware version, and date.

**E. HMI and workstation backup**

1. Export the HMI project and runtime settings, including users, recipes, and alarm configuration.
2. Create an image of engineering and HMI computers after major changes, and keep the installers for programming tools and licenses.
3. Verify the image or export is readable.

**Naming convention**

A consistent naming scheme makes backups findable under stress. An example pattern:

```text
<Site>_<Line>_<DeviceName>_<Type>_<YYYYMMDD>_<HHMM>_v<Rev>.<ext>
Example: PlantA_Pack2_PLC01_ProjectArchive_20260312_1430_v2.4.zip
```

Include the firmware and programming-software versions in an accompanying metadata file, or in the repository record, rather than relying on the filename alone.

### Verifying a Backup

A backup that has not been verified is an assumption. Verification has several levels, from cheap to thorough.

| Level | Check | What it proves |
| --- | --- | --- |
| 1 | File exists, size is plausible, and checksum is recorded | The file was written |
| 2 | Checksum is recomputed and matches after copying | The file was not corrupted in transfer or storage |
| 3 | The archive opens in the programming software and compiles without errors | The project is readable and internally consistent |
| 4 | Compare shows the project matches the running controller | The archive reflects what is actually running |
| 5 | A restore to a spare or test controller works and passes a functional test | The backup is genuinely recoverable |

Level 5 is the only level that proves the backup works end to end.

**Checksum example (command line)**

```bash
# Create a SHA-256 hash when the backup is made
sha256sum PlantA_Pack2_PLC01_ProjectArchive_20260312_1430_v2.4.zip > PlantA_Pack2_PLC01_ProjectArchive_20260312_1430_v2.4.zip.sha256

# Verify later, after copying or retrieval from storage
sha256sum -c PlantA_Pack2_PLC01_ProjectArchive_20260312_1430_v2.4.zip.sha256
```

A successful check prints `OK`. A mismatch indicates corruption or alteration, and that copy must not be used for a restore.

**Key Points**

- Store the hash separately from the backup file where possible, since an attacker who can alter the backup could also alter an adjacent hash.
- Periodic restore tests (Level 5) are the strongest evidence of readiness.

### Restore Procedures: Step by Step

Restores are higher risk than backups because they write to live equipment. The procedure should be written, reviewed, and rehearsed before it is needed.

**Scenario 1: Restoring a program to the same controller (for example, after a faulty change)**

1. **Stop and assess.** Confirm what went wrong and decide a restore is the right action.
2. **Secure the process.** Place the machine in a safe state, apply LOTO as required, and inform operations.
3. **Preserve the current state.** Capture the controller's present content for later analysis, even if it is faulty.
4. **Select the correct backup.** Choose the master copy or the latest verified known-good version, and verify its checksum.
5. **Confirm identity.** Verify the target CPU name, address, and serial number.
6. **Check compatibility.** Confirm the firmware version and hardware revision match what the project expects.
7. **Download.** Follow the vendor-documented method, paying attention to how retentive data and module parameters are handled.
8. **Restore live data.** Load saved setpoints, recipes, and tuning values if they are stored separately from the program.
9. **Verify.** Run the post-restore verification checklist below.
10. **Return to service** only after sign-off, with outputs and sequences observed under controlled conditions.
11. **Document.** Record what happened, which backup was used, and lessons learned.

**Scenario 2: Replacing a failed CPU with a spare**

1. Confirm the failure and the need for replacement from diagnostics.
2. Secure the process and apply LOTO as required.
3. Record or photograph wiring, switch settings, and card or module positions.
4. Remove the failed CPU, install the spare with the same part number, hardware revision, and compatible firmware.
5. If the spare's firmware differs, update or downgrade it using the vendor-approved procedure and confirm compatibility with the project and modules.
6. Assign network identity (IP address, device name) if the platform does not carry it over from a memory card, and match the settings in the backup.
7. Restore the program and configuration from the backup or from a memory card, following the vendor's documented steps.
8. Restore retentive and live data (setpoints, counters, recipes) from the most recent saved values.
9. Reapply licenses, security settings, and access control where required.
10. Run the verification checklist and a functional test of I/O.
11. Return to service after sign-off, and update inventory and records.

**Scenario 3: Replacing an I/O module**

1. Isolate and lock out the affected circuits as required.
2. Identify the module position, type, and revision.
3. Replace with an identical module, or a verified compatible one, and observe any module-specific settings (address switches, jumpers, parameter sets).
4. Allow the controller to configure the module, or download module parameters from the project as the platform requires.
5. Test each channel with simulation or a safe field test.
6. Confirm diagnostics are clear.

**Scenario 4: Rebuilding after a cyber incident or widespread corruption**

1. Treat the incident as a security event and engage the site's incident response procedure first.
2. Contain the affected network segment before restoring, so restored devices are not reinfected.
3. Establish a trusted clean engineering workstation and trusted installers from verified sources.
4. Use offline or immutable backups. Verify them against recorded checksums.
5. Restore in a planned order (for example, network infrastructure, then controllers, then HMI and servers) to rebuild dependencies correctly.
6. Reset passwords and keys that may have been exposed.
7. Compare restored controllers against the master copy.
8. Monitor closely after return to service.

**Scenario 5: Restoring a failed HMI computer**

1. Restore the image or reinstall the operating system and HMI software with the recorded version.
2. Import the HMI project, users, recipes, and alarm configuration.
3. Re-establish communication drivers and tag links.
4. Reapply licenses and verify communication to controllers.
5. Test screens, alarms, and control actions with operations present.

```mermaid
flowchart TD
    A["Decide to restore"] --> B["Secure process, apply LOTO"]
    B --> C["Capture current controller state"]
    C --> D["Select backup and verify checksum"]
    D --> E["Confirm target identity and firmware compatibility"]
    E --> F["Write program and configuration"]
    F --> G["Restore live data: setpoints, recipes, counters"]
    G --> H["Run verification checklist"]
    H --> I{"All checks pass?"}
    I -->|"Yes"| J["Supervised return to service"]
    I -->|"No"| K["Stop, investigate, correct"]
    K --> E
    J --> L["Document and update records"]
```

**Key Points**

- A restore can start equipment. The process must be in a safe condition, with outputs unable to cause harm during the transition, before any write operation.
- Do not restore over a controller without first capturing its present state. A faulty state is evidence, and a restore can destroy it.
- In safety systems, restoring or replacing components typically requires specific validation steps. Follow the safety manual and applicable standards for the system.

### Post-Restore Verification Checklist

| Item | Check |
| --- | --- |
| Identity | Controller name, address, and serial match the intended device |
| Program match | Compare shows the controller matches the master copy (or the expected differences only) |
| Firmware and revisions | Match records and compatibility requirements |
| Diagnostics | No module faults or communication errors in the diagnostic buffer |
| Network | All expected devices are present and communicating; no duplicate addresses |
| I/O | Representative inputs and outputs tested; analog scaling spot-checked against a known value |
| Retentive and live data | Setpoints, recipes, tuning values, and counters match recorded values |
| Safety functions | Emergency stops, interlocks, and guards tested per procedure |
| Forces and bypasses | No forced I/O or temporary bypasses remain |
| Clock and time synchronization | Date, time, and synchronization source are correct |
| Alarms and HMI | Operator interface shows correct data and alarm behavior |
| Access control | Passwords, users, and permissions set to policy |
| Sequence behavior | Machine cycle observed under supervision before full production |
| Documentation | Records updated, including which backup was used |

### Time Estimates and Planning Restore Time

Total restore time is roughly the sum of its parts:

$$T_{restore} = T_{detect} + T_{diagnose} + T_{retrieve} + T_{install} + T_{load} + T_{verify}$$

where each term is the time for detection, diagnosis, retrieving the spare and backup, physical installation, loading the program and data, and verification.

**Example**

| Component | Time |
| --- | --- |
| Detect | 10 min |
| Diagnose | 20 min |
| Retrieve spare and backup | 15 min |
| Install | 20 min |
| Load program and data | 15 min |
| Verify and functional test | 40 min |

$$T_{restore} = 10 + 20 + 15 + 20 + 15 + 40 = 120\ \text{min}$$

If the RTO is 2 hours, this plan only just meets it with no margin. Rehearsal usually reveals steps that take longer than estimated, such as finding a password or an installer. The RTO should be compared with measured restore times from drills, not with estimates.

**Checkpoint 2.** If the retrieval step above takes 45 minutes instead of 15 because the backup location is unclear, what is the new total restore time? (Answers at the end.)

### Automation of Backups

Manual backups depend on people remembering, so automated backup tools often improve consistency.

**Typical architecture**

```mermaid
flowchart LR
    A["PLCs and drives"] --> B["Backup server in OT network"]
    S["Network switches"] --> B
    H["HMI computers"] --> B
    B --> C["Versioned repository"]
    C --> D["Change detection and alerts"]
    C --> E["Offline or immutable copy"]
    C --> F["Off-site copy"]
```

**Capabilities to look for**

| Capability | Benefit |
| --- | --- |
| Scheduled upload and compare | Regular copies and detection of unplanned changes |
| Version history | Rollback to any earlier state |
| Change alerts | Notification when a controller differs from the master |
| Multi-vendor support | Covers mixed fleets |
| Role-based access and audit trail | Accountability for who restored or changed what |
| Encryption of stored backups | Protection of program intellectual property and credentials |
| Reporting | Evidence for audits and compliance |

**Design considerations**

- The tool needs network reachability to the controllers, so place it with attention to segmentation and the site's industrial security architecture.
- Uploads place load on the controller and network. Schedule them in low-demand periods and confirm the platform tolerates the access method.
- Credentials used by the tool should have the minimum privileges required, and should be stored securely.
- Automated uploads capture what is running, which may differ from the engineered master. Comparing the two is a key value of the approach.
- Confirm in the vendor documentation which controllers and firmware versions the tool supports.

**Scripted exports for network devices (example concept)**

The following Python sketch shows a concept for pulling and storing configuration text from a device. It uses placeholder values, and it must be adapted to the device vendor, with credentials held in a secrets manager and the script reviewed under the site's security policy.

```python
import hashlib
import datetime
import pathlib

def save_config(device_name: str, config_text: str, out_dir: str = "backups") -> pathlib.Path:
    """Write a timestamped configuration file and a SHA-256 hash file."""
    stamp = datetime.datetime.now().strftime("%Y%m%d_%H%M")
    folder = pathlib.Path(out_dir) / device_name
    folder.mkdir(parents=True, exist_ok=True)

    cfg_path = folder / f"{device_name}_{stamp}.cfg"
    cfg_path.write_text(config_text, encoding="utf-8")

    digest = hashlib.sha256(config_text.encode("utf-8")).hexdigest()
    (folder / f"{cfg_path.name}.sha256").write_text(f"{digest}  {cfg_path.name}\n")
    return cfg_path

def has_changed(device_name: str, new_config_text: str, out_dir: str = "backups") -> bool:
    """Return True if the new config differs from the most recent saved one."""
    folder = pathlib.Path(out_dir) / device_name
    previous = sorted(folder.glob("*.cfg")) if folder.exists() else []
    if not previous:
        return True
    old_text = previous[-1].read_text(encoding="utf-8")
    return hashlib.sha256(old_text.encode()).hexdigest() != \
           hashlib.sha256(new_config_text.encode()).hexdigest()

# Usage concept: config_text would come from a vendor-specific, authenticated export.
# if has_changed("SW-PACK2-01", config_text):
#     save_config("SW-PACK2-01", config_text)
```

**Using a version control system for text-based exports**

Where a platform can export logic or configuration to text formats (for example, XML or structured text files), a version control system adds line-by-line history, review, and tagging. Concept commands:

```bash
git add exports/
git commit -m "PLC01: added low-pressure interlock; ref CHG-2041"
git tag -a PLC01-v2.4 -m "Approved release after FAT"
git log --oneline -- exports/PLC01
```

Binary project files do not diff well, so they are usually stored as versioned artifacts alongside any text exports. Whether a given platform's export is complete enough to rebuild a project is vendor-specific, so verify by round-trip testing.

### Retentive and Live Data Handling

Many failed restores involve data that was not in the project.

| Data | Why it differs from the project | Recommended handling |
| --- | --- | --- |
| Setpoints changed by operators | The project holds initial values; the controller holds current ones | Save live values on a schedule, and after any tuning session |
| PID tuning parameters | Often adjusted online during commissioning | Record in the project after approval, and archive the live values |
| Recipes | Edited in HMI or database | Back up the recipe store with its own schedule |
| Counters and totalizers | Accumulate during operation | Record before replacement; decide whether to restore or reset based on process rules |
| Calibration values | Set during instrument calibration | Store in calibration records and the project |
| Alarm limits | Adjusted for the process | Keep under change control |

**Why initial values and live values differ**

When a project is downloaded, variables with initial values may be set back to those values, replacing the live values the process had been using. Whether this happens depends on the platform, on how the variable is declared (retentive or not), and on the download method. Test the behavior on a spare or test controller before relying on it, and document the result for the platform.

**Key Points**

- Treat live values as data that needs its own backup, separate from the logic.
- Before a restore, note the key live values, so they can be compared after the restore.

### Security of Backups

Backups contain program logic, network layout, and often credentials. They are a valuable target and a critical recovery asset.

| Concern | Practice |
| --- | --- |
| **Access control** | Restrict who can read, write, and delete backups. Use individual accounts and audit logs. |
| **Integrity** | Use checksums, and consider digital signatures for master copies. |
| **Confidentiality** | Encrypt stored backups, and control the keys separately from the backups. |
| **Ransomware resilience** | Keep at least one offline, air-gapped, or immutable copy. |
| **Credential handling** | Avoid storing passwords in plain text inside backups or documents. Use a managed vault with controlled emergency access. |
| **Media control** | Track removable media and sanitize it before disposal or return. |
| **Third-party handling** | When sending a failed module or card for repair, remove or protect stored program data first. |
| **Network exposure** | Place backup servers and repositories under the site's network segmentation and monitoring policies. |
| **Access to restore** | Define who is authorized to restore, and log each restore with an approval reference. |

Industrial security practices and standards (for example, the IEC 62443 series) address access control, segmentation, and hardening for control systems. Follow the site's security policy and applicable requirements.

### Change Management and Backup Triggers

Backups should be tied to events, not only calendars.

| Trigger | Action |
| --- | --- |
| Approved program change | Archive the project, compare with the controller, update the master copy |
| Hardware change or module replacement | Update the configuration backup and the asset record |
| Firmware update | Back up before and after, and record versions |
| Commissioning milestone or factory acceptance test | Create a baseline archive |
| Tuning session | Save live values |
| Network change | Export device configurations |
| Cyber or safety incident | Capture evidence and take a protected copy |
| Scheduled interval | Automated upload and compare |
| Before any download or restore | Capture the current controller state |

**Detecting unplanned changes**

Comparing the running controller with the master copy on a schedule is a strong control. A difference should trigger an investigation: was it an authorized change that was not documented, a local fix, or an unauthorized modification?

### Disaster Recovery Planning

Disaster recovery covers losing an entire cabinet, room, or site.

**Elements of a DR plan**

| Element | Content |
| --- | --- |
| **Scope and priorities** | Which systems restore first, based on criticality and dependencies |
| **Contact list** | Internal responders, vendors, integrators, and emergency suppliers |
| **Recovery resources** | Spare hardware, test racks, laptops with installed tools, installers, licenses |
| **Backup locations** | Where each backup copy is stored and how to access it, including off site |
| **Access credentials** | A controlled process to retrieve passwords and keys in an emergency |
| **Restore sequence** | The ordered steps, with dependencies |
| **Communication plan** | Who informs operations, management, and regulators |
| **Alternate operation** | Manual or degraded modes that can be used while systems are restored |
| **Drill schedule** | Regular exercises to prove the plan and measure restore times |

**Restore order (illustrative)**

1. Power and network infrastructure
2. Domain, time, and authentication services where used
3. Controllers, starting with the most critical
4. Drives, remote I/O, and smart devices
5. HMI and SCADA servers and clients
6. Historian and reporting systems
7. Auxiliary systems

**Drill design**

- Pick a scenario (for example, CPU failure on a critical line).
- Use a spare or test controller, never a live production controller, unless the exercise is carefully planned.
- Time each step, and record gaps such as missing passwords or unreadable media.
- Update procedures and re-test after each finding.

### Documentation and Records

**Backup register fields**

| Field | Purpose |
| --- | --- |
| Device name, tag, location | Identification |
| Model, hardware revision, firmware version | Compatibility |
| Programming software and version | Ability to open the project |
| Backup date, author, and method | Traceability |
| Backup file location and checksum | Retrieval and integrity |
| Verification level reached (1 to 5) | Confidence |
| Change or ticket reference | Link to the reason |
| Master copy designation | Which version is authoritative |
| Retention class | Retention handling |
| Last restore test date and result | Readiness evidence |

**Restore record fields**

| Field | Purpose |
| --- | --- |
| Reason for restore | Context |
| Date, time, and person | Accountability |
| Backup used and its checksum | Traceability |
| Pre-restore state capture location | Evidence |
| Verification checklist outcome | Proof of correct return to service |
| Problems encountered | Improvement input |
| Approval reference | Authorization |

**Keep with the backup:** the compatibility notes, replacement procedure, network diagram, I/O list, and installers for the programming tools, so the whole recovery package is available together.

### Key Performance Indicators

| KPI | Formula or definition | What it shows |
| --- | --- | --- |
| **Backup coverage** | $\dfrac{\text{devices with a current backup}}{\text{total devices}} \times 100\%$ | Completeness |
| **Backup currency** | Percentage of devices backed up within their target interval | Schedule adherence |
| **Backup success rate** | $\dfrac{\text{successful backup jobs}}{\text{total jobs}} \times 100\%$ | Reliability of the process |
| **Restore test pass rate** | $\dfrac{\text{restore tests passed}}{\text{restore tests run}} \times 100\%$ | True recoverability |
| **Measured restore time** | Time from start to verified return to service in drills | Comparison with RTO |
| **Unplanned change detections** | Count of controller-versus-master differences found | Change control health |
| **Time since last restore test** | Elapsed days per critical system | Staleness |

**Example**

Of 120 devices, 111 have a current backup:

$$\text{Coverage} = \frac{111}{120} \times 100\% = 92.5\%$$

Of 20 restore tests run during the year, 17 passed:

$$\text{Restore test pass rate} = \frac{17}{20} \times 100\% = 85\%$$

A high backup success rate with a low restore test pass rate shows that backups are being made but are not reliably usable, which is a gap that only restore testing exposes.

**Checkpoint 3.** If 95 of 100 devices have a current backup, what is the backup coverage? (Answers at the end.)

### Common Failure Modes in Backup and Restore

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Backup is stale | No schedule or trigger | Automate, and tie to change events |
| Backup is incomplete | Only logic saved; configuration, drives, network devices, or live data missing | Use the layer table as a checklist |
| Backup is corrupt or unreadable | Media failure, interrupted copy, no verification | Checksums, verification levels, multiple copies |
| Wrong version restored | Poor naming and no master copy designation | Naming convention, register, master copy control |
| Download to the wrong controller | Misidentified device | Verify identity before every write, label hardware, use device matching |
| Firmware mismatch | Spare has a different firmware version | Record firmware, stock matching spares, follow vendor update procedure |
| Lost passwords | No controlled credential storage | Managed vault with emergency access process |
| Programming tool version unavailable | Installers not archived | Keep tool installers and license records with backups |
| Retentive data lost or overwritten | Download reset values | Save live data and understand platform behavior |
| Backup encrypted or deleted by ransomware | All copies on the same reachable network | Offline or immutable copy |
| Restore starts equipment unexpectedly | No safe-state or LOTO step | Written procedure with safety steps |
| Forced I/O or bypass left in place | Testing artifacts not reversed | Force check in verification checklist |
| Backup never tested | No drills | Scheduled restore tests |
| Uploaded project lacks symbols or comments | Controller holds only compiled code on some platforms | Keep the engineered project as master, not only uploads |

### Common Pitfalls and Best Practices

**Pitfalls**

- Treating a copy on the engineer's laptop as the backup strategy.
- Assuming a project file matches the running controller without comparing.
- Backing up logic but forgetting drives, smart devices, network switches, and HMI.
- Storing every copy on the same network or in the same building.
- Never performing a restore test, so the first real restore is also the first test.
- Writing to a controller without first capturing its current state.
- Relying on memory cards or controller-resident copies as the only backup.
- Forgetting the programming software version, licenses, and passwords.
- Using names such as "final", "final2", and "final_REAL" instead of a controlled scheme.
- Restoring in a hurry without the safety and verification steps.
- Letting backups accumulate without retention rules, or deleting them too early.
- Not updating backups after approved changes, so the master copy falls behind reality.

**Best practices**

- Define RPO and RTO per system, and design backup frequency and restore resources to meet them.
- Back up every layer: logic, configuration, live data, drives, network devices, HMI, tools, and documentation.
- Tie backups to change events as well as calendar schedules.
- Maintain a designated master copy under version control.
- Compare running controllers to the master regularly and investigate differences.
- Follow the 3-2-1 rule, with at least one offline or immutable copy.
- Verify every backup to at least Level 3, and run Level 5 restore tests on a schedule for critical systems.
- Keep replacement procedures and verification checklists written and rehearsed.
- Capture the current controller state before any download or restore.
- Protect backups with access control, encryption, and integrity checks.
- Store tool installers, licenses, and credentials through a controlled process.
- Record each backup and restore, and review KPIs and drill findings at least annually.
- Keep safety at the center, including LOTO and validation requirements for safety functions.

### Understanding Checkpoints Recap

**Checkpoint Answers**

1. Number of copies retained $= R/\Delta t = 84/7 = 12$. Storage $\approx 500\ \text{MB} \times 12 = 6000\ \text{MB} = 6\ \text{GB}$.
2. New total $= 10 + 20 + 45 + 20 + 15 + 40 = 150$ minutes, which exceeds a 2-hour (120 minute) RTO by 30 minutes. This shows how an unclear backup location can break an RTO.
3. Coverage $= \dfrac{95}{100} \times 100\% = 95\%$.

**Conclusion**

Backup and restore procedures turn a PLC system's engineered state into something that can be recovered on demand. A sound approach defines what a complete backup contains across logic, configuration, live data, drives, network devices, and HMI, and sets frequency and storage from recovery objectives. It verifies backups in levels up to a real restore test, uses written and rehearsed restore procedures with safety steps and post-restore checklists, and protects backups with access control, integrity checks, and offline copies. It also relies on change management triggers, disaster recovery planning, accurate records, and KPI review. Its effectiveness is proven only when a restore succeeds under realistic conditions, so scheduled drills and the feedback they generate are what keep the whole process dependable.

**Related Topics**

- Version control and change management for PLC programs
- Spare Parts Strategy and replacement readiness
- Controller and module replacement procedures
- Firmware management and compatibility
- Disaster recovery planning for industrial control systems
- Industrial cybersecurity and IEC 62443 practices
- Automated backup and configuration management tools
- Backup of drives, servo systems, and smart field devices
- HMI and SCADA backup and recovery
- Credential and password management for control systems
- Recipe and live data management
- Restore testing and drill design
- Network device configuration management
- Safety system validation after replacement or restore