## Firmware Updates and Version Management

### Overview

Firmware updates and version management address the ongoing task of maintaining, tracking, and deliberately updating the low-level software that runs on PLC processors, I/O modules, communication modules, HMI panels, and other intelligent field devices. Unlike application program changes, firmware updates modify the device's underlying operating logic, and mismanaging this process can introduce compatibility issues, unexpected behavior changes, or complete device failure if interrupted. A disciplined version management practice reduces these risks and ensures the as-built documentation established under documentation standards remains accurate over the system's operating life.

### Firmware vs. Application Program — Distinction

- **Firmware**: The embedded software controlling the fundamental operation of the hardware device itself (the PLC processor's operating system, an I/O module's internal logic, a VFD's control algorithm)
- **Application program**: The user-created logic (ladder logic, structured text, function block diagrams per IEC 61131-3) that runs on top of the firmware, implementing the specific process control behavior

**Key Points**

- Firmware is supplied and updated by the equipment manufacturer; the application program is created and maintained by the system integrator or end user's engineering staff
- A firmware update can, in some cases, require the application program to be recompiled or re-validated against the new firmware version, since instruction behavior, memory allocation, or timing characteristics can change between firmware revisions
- Firmware version compatibility between a processor and its I/O modules, or between a processor and its programming software, is a common source of commissioning and maintenance issues, since not every application program version is compatible with every firmware version

### Reasons for Firmware Updates

| Driver | Description |
| --- | --- |
| Security vulnerability patching | Addressing a discovered cybersecurity vulnerability in the device's embedded software |
| Bug fixes | Correcting documented defects in existing firmware functionality |
| New feature support | Enabling new instructions, communication protocols, or diagnostic capabilities |
| Compatibility requirements | Required to support a newer version of the programming software or a newly added module |
| Manufacturer end-of-support | Migrating to a supported firmware branch before the manufacturer discontinues support for an older version |

### Firmware Update Risk Considerations

- **Key Points**
  - An interrupted firmware update (power loss, communication failure mid-transfer) can leave a device in a non-functional state (often called "bricking"), in some cases requiring factory service or specialized recovery procedures to restore
  - Firmware updates on a production system carry direct availability risk, since most PLC platforms cannot execute the application program while a firmware update is being applied to the processor
  - A new firmware version can change subtle behaviors (default timing, instruction execution order edge cases, rounding behavior in math instructions) that a previously validated application program implicitly relied upon, making revalidation important even when no application program change is being made [Inference: the specific behaviors affected by any given firmware update are documented in that update's release notes, and revalidation scope should be scoped based on the specific changes listed rather than assumed to be uniform across all updates]

### Firmware Update Process

```mermaid
flowchart TD
    A[1. Review release notes<br/>and identify update driver] --> B[2. Verify compatibility with<br/>existing hardware and software]
    B --> C[3. Back up current<br/>firmware version and application program]
    C --> D[4. Schedule maintenance window<br/>or offline test environment]
    D --> E[5. Perform update on<br/>test/offline system first, if available]
    E --> F{Test system<br/>update successful?}
    F -->|No| G[Investigate issue,<br/>consult manufacturer support]
    F -->|Yes| H[6. Validate application program<br/>behavior on new firmware]
    H --> I[7. Schedule production<br/>update during planned downtime]
    I --> J[8. Apply update to<br/>production system]
    J --> K[9. Verify successful<br/>update and full functionality]
    K --> L[10. Update documentation<br/>and version records]
```

#### Pre-Update Preparation

- Review the manufacturer's release notes in detail, identifying not only what the update addresses but any noted behavior changes, deprecated features, or compatibility requirements
- Confirm the firmware update is compatible with the specific hardware revision installed, since firmware compatibility can be tied to a specific hardware series or revision level
- Back up the current firmware image (where the platform supports firmware backup/rollback) and the current application program, ensuring a known-good restore point exists before proceeding

#### Testing Before Production Deployment

- Applying the update first to a test system, development environment, or a spare unit — where available — allows validation of compatibility and behavior before committing a production system to the update
- Where no separate test environment exists, some organizations schedule the update during a planned maintenance window with sufficient time allocated for rollback if unexpected issues arise, accepting the increased risk of updating directly on the production system

#### Performing the Update

- Firmware updates are typically performed via the manufacturer's dedicated firmware update utility, the programming software itself, or in some cases a direct file transfer to the device (SD card, USB, network transfer) depending on platform
- An uninterruptible power supply (UPS) for the equipment being updated, and a stable network connection for network-based updates, reduce the risk of an interrupted transfer
- Some platforms support redundant/hot-standby update procedures allowing an update to proceed on a standby controller first, with failover testing before updating the primary — availability during firmware updates in redundant systems is platform-specific and should be confirmed against the specific redundancy architecture's documentation

#### Post-Update Verification

- Confirm the device reports the expected new firmware version through its status display, programming software, or web interface
- Re-run relevant portions of I/O verification and loop checking to confirm the application program continues to behave correctly under the new firmware, particularly for updates with noted behavior changes
- Monitor the system for a period following the update, watching for any delayed or intermittent issues not apparent immediately after the update completes

### Version Management Practices

#### Maintaining a Firmware Inventory

- **Key Points**
  - A documented inventory recording the firmware version of every PLC processor, I/O module, HMI, and networked intelligent device is a foundational version management practice, supporting both maintenance planning and cybersecurity vulnerability assessment
  - This inventory should be kept current as part of routine documentation maintenance, cross-referenced against the network architecture diagram and I/O list established under project documentation standards
  - Firmware inventory is particularly critical for identifying which devices are affected when a manufacturer issues a security advisory referencing specific vulnerable firmware version ranges

**Example firmware inventory record:**

| Device | Location | Current Firmware | Last Updated | Update Available? |
| --- | --- | --- | --- | --- |
| PLC Processor (Line 1) | Panel PNL-101 | v33.011 | 2025-11-02 | No |
| Ethernet I/O Adapter | Remote Rack RIO-3 | v11.002 | 2024-06-15 | Yes — security patch |
| HMI Panel | Operator Station 1 | v2.14.0 | 2025-02-20 | No |

#### Change Control for Firmware Updates

- Firmware updates should be treated as a formal change subject to the same change management and configuration control discipline applied to application program changes, including documented justification, approval, and testing before production deployment
- Revision history documentation should record the firmware version alongside the application program version, since the combination of the two — not either alone — defines the validated operating configuration of the system

#### Coordinating Firmware and Application Program Compatibility

$$\text{Validated Configuration} = \{\text{Firmware Version}, \text{Application Program Version}, \text{Programming Software Version}\}$$

A validated or qualified system (particularly relevant in GAMP 5-governed environments) is defined by this complete combination, not by the application program version in isolation — updating firmware without re-validating against this combination can invalidate the system's qualified status even without any application program change.

### Rollback Planning

- Identify whether the specific device and firmware platform support rollback to a previous version, and under what conditions (some platforms retain a previous firmware image as a fallback; others do not)
- Maintain the pre-update application program backup and firmware image (where obtainable) specifically to support rollback if the new firmware introduces an unacceptable issue
- Document a specific rollback trigger criteria before beginning the update (e.g., "if X behavior is observed, roll back within Y time window") rather than deciding reactively under time pressure during a production issue

### Cybersecurity Considerations

- Outdated firmware is a commonly cited attack surface in industrial control system security assessments, since known vulnerabilities in older firmware versions may have publicly available exploit information
- Firmware update files should be obtained only from the manufacturer's official source and verified (checksum/signature, where the manufacturer provides one) before application, to guard against a compromised or corrupted update file
- Firmware update capability itself is a security-relevant function that should be access-controlled, since unauthorized firmware modification represents a significant risk to system integrity [Inference: specific access control mechanisms and cybersecurity requirements for firmware update processes are typically governed by the organization's industrial cybersecurity policy and applicable standards such as IEC 62443, rather than a single universal practice]

### Common Pitfalls

- **Updating firmware without reviewing release notes**, missing a noted behavior change that affects the existing application program
- **No backup taken before updating**, leaving no recovery path if the update fails or introduces an unacceptable issue
- **Updating directly on a production system without any testing**, when a test environment or spare unit could have caught a compatibility issue first
- **Incomplete firmware inventory**, making it difficult to assess exposure when a security advisory is issued for a specific firmware version range
- **Treating firmware updates as routine IT patching** rather than a controlled engineering change requiring the same validation rigor as an application program modification

### Next Steps

- Change Management and Configuration Control for Industrial Control Systems
- Documentation Standards and Deliverables
- Industrial Control System Cybersecurity Fundamentals (IEC 62443)
- Systematic Fault-Finding Methodology
- Preventive Maintenance Program Development
- Redundancy and High-Availability PLC Architectures