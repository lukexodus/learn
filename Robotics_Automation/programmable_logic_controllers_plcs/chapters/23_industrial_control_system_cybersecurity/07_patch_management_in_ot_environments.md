## Patch Management in OT Environments


### Overview

**Patch management** is the disciplined process of identifying, evaluating, testing, deploying, and verifying software and firmware updates that correct vulnerabilities or defects. In **Operational Technology (OT)** environments (the systems that monitor and control physical processes), patching is far more constrained than in IT because an update can interrupt production, alter real-time behavior, void vendor support, or create safety hazards.

A **Programmable Logic Controller (PLC)** is a ruggedized real-time controller that executes a cyclic scan of inputs, logic, and outputs. PLC firmware, communication modules, engineering software, HMI operating systems, network switches, and firewalls all require patch consideration, but each has different update mechanics, downtime needs, and risk.

**Key Points**

- OT patching is a **risk-management decision**, not an automatic monthly task: each patch is weighed against process, safety, and availability consequences.
- Patches must usually be **vendor-validated** and **tested** before deployment; a patch that is safe for a general IT system may be unsupported for a control application.
- When patching is not feasible, **compensating controls** (segmentation, disabling services, virtual patching, monitoring) reduce exposure.
- ISA/IEC 62443-2-3 (patch management in the IACS environment) and NIST SP 800-82 provide the reference frameworks. Details, timelines, and behavior vary by vendor, product, and site; verify against manufacturer documentation and site change-control rules.

### Why OT Patching Differs from IT Patching

| Aspect | IT Environment | OT Environment |
| --- | --- | --- |
| Availability tolerance | Reboots and short outages usually acceptable | Continuous operation; outages costly or hazardous |
| Patch cadence | Frequent, often automated (monthly cycles) | Infrequent; tied to maintenance windows, shutdowns, or turnarounds |
| Vendor validation | Rarely required | Typically required; control vendors qualify patches against their software |
| Asset lifecycle | Roughly 3-5 years | Often 15-30+ years; some devices are unsupported |
| Testing | Limited pilot rings | Test bench, simulator, or spare hardware needed |
| Rollback | Snapshots and reimaging are common | Rollback may need controller reload, backups, and process re-verification |
| Endpoint agents | Common | Often unsupported on controllers |
| Safety impact | Rare | Possible; patches to safety systems require functional safety re-validation |
| Update channel | Internet-connected update services | Air-gapped or segmented; patches staged through the IDMZ |
| Responsibility | IT operations | Shared: operations, control engineering, vendor, integrator, security |

### Patch Categories in an OT Environment

| Asset Class | Examples | Typical Patch Considerations |
| --- | --- | --- |
| Windows/Linux hosts (Levels 2-3) | HMIs, engineering workstations, historians, SCADA servers | OS and application patches; vendor compatibility lists; reboot planning |
| Controller firmware | PLC, RTU, DCS controller CPUs | Requires downtime or redundancy switchover; may need engineering-tool version alignment |
| Communication and I/O modules | Ethernet modules, remote I/O, drives | Firmware compatibility with CPU and configuration |
| Engineering and configuration software | Programming suites, drivers, OPC servers | Version alignment with firmware and project files |
| Network devices | Industrial switches, routers, firewalls | Firmware updates; redundancy allows staged updating |
| Security tools | Allowlisting, monitoring sensors, jump hosts | Definition and software updates |
| Embedded/IIoT devices | Gateways, smart sensors | Often limited update mechanisms; may be unpatchable |
| Safety controllers | Safety PLCs, SIS logic solvers | Certified firmware only; may require recertification and proof testing |

### Patch Management Lifecycle

```mermaid
flowchart TD
    A[Maintain asset inventory: model, firmware, software versions] --> B[Monitor sources: vendor advisories, CISA ICS advisories, CERTs, vendor portals]
    B --> C[Map vulnerabilities to inventory]
    C --> D[Assess risk: exploitability, exposure, process and safety consequence]
    D --> E{Vendor patch available and qualified?}
    E -- No --> F[Apply compensating controls and monitor]
    E -- Yes --> G[Test on bench, simulator, or spare hardware]
    G --> H[Plan: change request, window, rollback, backups, approvals]
    H --> I[Deploy in maintenance window]
    I --> J[Verify: function, communications, process behavior, integrity]
    J --> K[Document, update inventory and baseline]
    F --> K
    K --> B
```

### Step 1: Asset Inventory and Baseline

Patch management is only as good as the inventory.

- Record for each asset: vendor, model, serial number, firmware and software versions, installed modules, operating system, network location (zone), criticality, and support status.
- Combine **passive network discovery**, engineering records, and controlled queries from vendor tools; avoid aggressive active scanning of live controllers, since some older stacks may fault under unexpected traffic. [Inference] Behavior varies by device and firmware.
- Keep **offline, versioned backups** of controller programs and configurations together with the firmware version they belong to.
- Track **software bill of materials (SBOM)** information from suppliers where available.

### Step 2: Vulnerability Intelligence

**Sources**

- Vendor security advisories and customer portals
- CISA ICS advisories and CERT/CC notifications
- National CERTs and sector ISACs
- NVD/CVE entries and vendor product security incident response teams (PSIRT)
- Threat intelligence relevant to industrial sectors

**Process**

1. Subscribe to feeds for every vendor and product in the inventory.
2. Match advisories against the inventory (affected versions and configurations).
3. Determine whether the vulnerable feature is actually **enabled and reachable** in the deployed configuration.
4. Track status per vulnerability: not affected, mitigated, scheduled, patched, accepted risk.

### Step 3: Risk Assessment and Prioritization

A high **CVSS** score alone does not determine priority in OT. Consider:

| Factor | Question |
| --- | --- |
| Exploitability | Is there a known exploit or active exploitation? |
| Exposure | Is the asset reachable from IT, remote access paths, or the internet? Is the vulnerable service enabled? |
| Attack prerequisites | Does exploitation need authentication, local access, or adjacent-network access? |
| Process consequence | Could exploitation cause a safety, environmental, equipment, or production impact? |
| Safety relationship | Is the asset part of, or connected to, a safety instrumented system? |
| Compensating controls | Do segmentation, firewalls, or disabled services already block the attack path? |
| Patch risk | What is the risk that the patch itself causes instability? |
| Downtime cost | How much downtime and effort does patching require? |

A conceptual prioritization aid:

$$Priority \propto Exploitability \times Exposure \times Consequence$$

This is a qualitative aid for ranking, not a universal numerical formula.

**Example prioritization**

| Vulnerability | Asset | Exposure | Consequence | Decision |
| --- | --- | --- | --- | --- |
| Remote code execution in an engineering workstation OS component | EWS in Level 3 with remote access via jump host | Moderate | High (can alter PLC logic) | Patch in next window; interim: restrict access, enhance monitoring |
| Web server flaw in a PLC communication module | PLC in isolated cell zone, web server disabled | Low | High | Verify service disabled; schedule at next planned outage |
| Denial-of-service in a legacy PLC firmware | Unsupported controller, no patch exists | Low (segmented) | High | Compensating controls; plan replacement |
| Critical flaw in an internet-facing remote access gateway | IDMZ VPN appliance | High | High | Expedited change; patch quickly with rollback ready |

### Step 4: Vendor Validation and Testing

- Obtain the **vendor's compatibility statement**: which OS and application patches are qualified for the control software version. Many control vendors publish qualified patch lists.
- Test on a **representative environment**: spare hardware, a virtualized or simulated system, a test bench, or a factory acceptance test (FAT) system.
- Test scope:
  - Installation success and required reboots
  - Controller communication (I/O connections, network protocols)
  - HMI and SCADA function, alarms, and historian collection
  - Scan time, CPU load, and real-time performance
  - Interaction with engineering tools and project files
  - Rollback procedure
- For **firmware**, confirm the version path (some products require intermediate versions), engineering software version alignment, and configuration retention after update.
- Record test results and approvals.

### Step 5: Deployment Planning

**Change management inputs (management of change, MOC)**

- Scope: assets, versions, and sequence
- Schedule: maintenance window, shutdown, or turnaround
- Roles: operations, control engineering, IT/OT security, vendor support, safety reviewer
- Pre-checks: verified backups, spare parts, license and engineering software availability
- Rollback plan: criteria for aborting and steps for restoring the previous version
- Communication: notify operators, and prepare manual or safe-state procedures

**Deployment strategies**

| Strategy | Description | Use |
| --- | --- | --- |
| Staged rollout | Patch one non-critical or redundant unit first, observe, then continue | Multiple similar hosts or lines |
| Redundant pair update | Update the standby controller or server, switch over, then update the other | Redundant controllers/servers, subject to vendor procedure |
| Outage-window update | Patch during scheduled shutdown | Non-redundant controllers and firmware |
| Rolling network device update | Update one switch at a time in a redundant ring or dual-path design | Networks with redundancy (for example MRP, PRP, HSR, RSTP) |
| Offline image replacement | Replace the host with a pre-patched, tested image | Engineering and HMI stations |
| Emergency change | Expedited approval for actively exploited critical flaws | Internet-exposed or high-consequence assets |

### Step 6: Secure Patch Distribution

- Download patches only from **vendor-authenticated sources** and verify **hashes or digital signatures** before use.
- Stage patches in the **IDMZ** (Level 3.5) through a patch relay or repository (for example a WSUS-type server or a vendor update server), then transfer into OT under approved procedures.
- Scan patch media and files with anti-malware in a controlled station; use dedicated, labeled removable media where transfer by media is required.
- Avoid granting OT hosts direct internet access for updates.
- Keep an offline archive of approved patches, firmware images, and installer versions with their checksums, since older versions may be needed for recovery.

### Step 7: Verification and Documentation

After deployment:

1. Confirm the installed version (software and firmware) matches the plan.
2. Verify communications, I/O status, alarms, and HMI function.
3. Compare **controller logic and configuration** with the approved baseline to confirm nothing changed unintentionally.
4. Observe the process under normal operation; monitor scan time and diagnostics.
5. Update the asset inventory, baseline, and documentation.
6. Take a new **offline backup** and record checksums.
7. Close the change record with results and lessons learned.

### Compensating Controls When Patching Is Not Possible

Where no patch exists, the vendor has not qualified it, the asset is end-of-life, or downtime is unacceptable, reduce risk through layered controls.

| Control | How It Helps |
| --- | --- |
| Network segmentation and conduit firewalls | Restrict who can reach the vulnerable service (ISA/IEC 62443 zones and conduits) |
| Disable unused services | Removes the vulnerable attack surface (web server, FTP, SNMP v1/v2c) |
| Virtual patching (IPS/DPI rules) | Blocks known exploit patterns or dangerous function codes in the conduit |
| Application allowlisting | Prevents unauthorized code execution on Windows hosts |
| Access control and MFA | Limits engineering and remote access |
| Removable media and port controls | Reduces malware introduction |
| Passive monitoring and anomaly detection | Alerts on exploitation attempts, program downloads, mode changes |
| Enhanced logging and backups | Speeds detection and recovery |
| Physical controls | Locked cabinets, key switch in RUN |
| Replacement planning | Retire unsupported devices on a defined roadmap |

Risk acceptance decisions should be **documented, time-limited, and approved** by the responsible owner, with periodic review.

### Special Cases

#### Safety Instrumented Systems and Safety Controllers

- Only apply **certified** firmware and software versions approved by the safety vendor.
- Changes to safety system firmware can trigger **functional safety re-validation**, proof testing, and updated documentation (IEC 61511 / IEC 61508 lifecycle).
- Coordinate safety and security teams; involve the functional safety assessor as required.
- Do not patch safety systems opportunistically; plan under a formal safety management of change.

#### Legacy and Unsupported Systems

- Isolate in a restricted zone with strict conduits, no internet or email, and allowlisting.
- Use monitoring and offline backups; maintain spare hardware and images.
- Plan replacement or migration; document interim risk acceptance.

#### Virtualized OT Infrastructure

- Snapshots enable fast rollback and pre-deployment testing of patched clones.
- Patch the hypervisor and management layers carefully, since a failure affects multiple control workloads; use maintenance-mode workflows and redundancy where available.

#### Cloud-Connected and IIoT Devices

- Prefer devices with **signed, authenticated over-the-air updates** and a vendor-published support period.
- Segment gateways in dedicated zones and restrict outbound destinations.

#### Third-Party and Vendor-Managed Equipment

- Include patching responsibilities, response times, and testing in **contracts** (IEC 62443-2-4 for service providers).
- Require the vendor to notify the owner of vulnerabilities and to provide qualified patches, and ensure patches are applied through the owner's change process.

### Roles and Responsibilities (ISA/IEC 62443-2-3 Perspective)

| Role | Responsibilities |
| --- | --- |
| **Asset owner** | Maintain inventory, evaluate risk, approve and schedule patches, run change management, verify results |
| **Product supplier** | Publish advisories, develop and qualify patches, provide compatibility information and documentation |
| **Integration / maintenance service provider** | Apply patches per the owner's process, maintain project-specific compatibility, support testing and rollback |
| **IT/OT security team** | Track threats, coordinate compensating controls and monitoring |
| **Operations** | Approve outages, prepare process procedures, observe post-patch behavior |
| **Safety function owner** | Review impact on safety functions and revalidation needs |

### Metrics and Governance

| Metric | Purpose |
| --- | --- |
| Inventory coverage (percentage of assets with known versions) | Measures visibility |
| Time from advisory to risk decision | Measures response speed |
| Percentage of high-priority vulnerabilities patched or mitigated within target time | Measures remediation performance |
| Number of accepted-risk items and age of acceptance | Tracks residual exposure |
| Patch-induced incident count | Tracks patch quality and testing effectiveness |
| Unsupported or end-of-life asset count | Feeds lifecycle planning |

Governance elements: a documented **patch management policy**, defined service levels per criticality class, joint IT/OT review board, periodic audits, and integration with the cybersecurity management system (IEC 62443-2-1).

### Worked Example

**Example**

*Situation:* A vendor advisory reports a vulnerability in a PLC's embedded web server that allows unauthenticated remote code execution. The plant has six affected PLCs in three cell zones, and a maintenance shutdown is scheduled in eight weeks.

*Assessment:*

1. Inventory shows all six PLCs run the affected firmware; the web server is enabled on two of them for diagnostics.
2. The cell zones are behind conduit firewalls that permit only engineering and HMI traffic; the web port is not allowed from any host except one engineering workstation.
3. The consequence of exploitation is high (loss of control), and a public exploit exists.

*Actions:*

1. **Immediately:** disable the web server on the two PLCs where it is enabled (during a brief, approved change), and confirm the firewall denies the web port to all hosts; add an IDS alert for any traffic to that port.
2. **Testing:** install the vendor's fixed firmware on a spare PLC and test bench; verify I/O communication, program retention, and scan time; document the rollback procedure with the previous firmware image and program backup.
3. **Planning:** schedule the six PLCs for the shutdown window, updating one cell per shift, with backups verified beforehand.
4. **Deployment:** update the firmware, reload or verify the program per vendor instructions, compare the running logic to the baseline, and run functional checks before restart.
5. **Closure:** update the inventory and baseline; record the change; remove the temporary alert exception.

**Output**

- The exposure is reduced within days by disabling the vulnerable service and confirming firewall restrictions; the permanent fix is applied at the next planned outage with tested rollback, and records show which version each PLC runs.

### Common Mistakes

- Applying IT-style automatic patching to controllers and control hosts without vendor validation.
- Having no reliable asset inventory, so the affected systems are unknown.
- Prioritizing by CVSS score alone and ignoring exposure, consequence, and existing controls.
- Deploying without tested rollback, offline backups, or verified installers.
- Ignoring the compatibility matrix between firmware, engineering software, and modules.
- Patching a safety system without functional safety review and revalidation.
- Accepting risk indefinitely with no owner, expiry, or compensating controls.
- Downloading patches directly to OT hosts from the internet, or using unverified files and media.
- Failing to verify the controller logic and configuration after firmware updates.
- Treating unpatchable legacy assets as "out of scope" instead of isolating and planning replacement.
- Not updating documentation and baselines after patching.
- Neglecting network devices, engineering workstations, and remote access gateways, which are frequent attack entry points.

**Conclusion**

Patch management in OT environments balances the need to remove vulnerabilities against the risk of disrupting a physical process. Effective programs rest on an accurate inventory, continuous vulnerability intelligence, risk-based prioritization that accounts for exposure and process consequence, vendor-qualified and bench-tested patches, controlled change management with rollback, secure distribution through the IDMZ, and careful post-deployment verification against baselines. Where patching is not possible, documented compensating controls (segmentation, disabled services, virtual patching, monitoring) and a replacement roadmap manage residual risk. Practices and timelines vary by vendor, industry, and jurisdiction, so implementations must be validated against manufacturer guidance, site safety requirements, and standards such as ISA/IEC 62443-2-3 and NIST SP 800-82.

**Related Topics**

- ISA/IEC 62443-2-3 patch management requirements in detail
- OT asset inventory and passive discovery
- Vulnerability management and CISA ICS advisory handling
- Virtual patching and industrial intrusion prevention
- Management of change (MOC) for control system modifications
- Secure firmware update and signing practices
- Legacy system protection and end-of-life planning
- Software bill of materials (SBOM) for industrial products
- Functional safety and cybersecurity coordination for safety controllers
- Backup, recovery, and rollback procedures for controllers and HMIs