## Business Continuity and Disaster Recovery for OT


### Overview

**Business continuity (BC)** is the organizational capability to keep critical products and services available, at acceptable levels, during and after a disruptive event. **Disaster recovery (DR)** is the technical and procedural capability to restore systems, data, and infrastructure after an event has caused loss or damage. Together with **business continuity management (BCM)** governance, they answer two questions: *How do we keep operating while something is wrong?* and *How do we get back to normal after something has broken?*

In IT, these disciplines are mature: data replication, virtualization, cloud failover, and restore-from-backup are routine. In **operational technology (OT)**, the same goals apply but the constraints are very different. The assets are physical processes, field devices, and real-time controllers whose loss can cause safety events, environmental releases, equipment damage, product loss, or interruption of essential public services. Recovery is not merely restoring files. It means restoring **a trusted, correctly configured, safely operating physical process**.

| Dimension | IT BC/DR | OT BC/DR |
| --- | --- | --- |
| Primary asset | Data and applications | Physical process, controllers, field devices, and their logic |
| Failure consequence | Data loss, service interruption | Safety incidents, environmental harm, equipment damage, production and product loss |
| Recovery target | Restore service and data | Restore a **verified, safe, correctly tuned** process, then requalify |
| Backup content | Files, databases, VM images | Controller logic, configurations, firmware, HMI/SCADA projects, historian data, network configs, licenses, calibration data |
| Restore method | Automated, remote, fast | Often manual, on-site, vendor-tool dependent, and sequenced by process dependencies |
| Hardware replacement | Commodity, quickly sourced | Specialized, long lead time, sometimes obsolete |
| Testing | Frequent failover tests are routine | Live testing is risky; requires maintenance windows, lab replicas, and simulators |
| Change cadence | Rapid | Slow, gated by Management of Change (MOC) |
| Recovery dependency | Network, identity, storage | Also: utilities, field devices, instrumentation, physical plant condition, safety systems, skilled personnel |
| Time tolerance | Minutes to days | Seconds (for control) to weeks (for major equipment), process-dependent |
| Governing regimes | Data protection, financial regulation | Process safety, environmental, critical-infrastructure and sector regulations |

**Key Points**

- OT BC/DR must be designed with **process safety, operations, and engineering** as co-owners. A plan written by IT alone will not be executable.
- The most important OT continuity capability is often the ability to **operate in a degraded or manual mode**, not the ability to restore a server quickly.
- Recovery in OT is a **trust problem** as much as a restoration problem: restored systems must be verified against known-good baselines before they control a physical process.
- Cyber incidents (especially ransomware and destructive malware) are now a primary driver of OT DR planning alongside natural disasters, fires, equipment failure, and utility loss.

### Scope and Terminology

| Term | Definition |
| --- | --- |
| **Business Continuity Plan (BCP)** | Documented procedures to continue or resume critical functions during a disruption |
| **Disaster Recovery Plan (DRP)** | Documented procedures to restore technology, data, and facilities after a disaster |
| **Business Impact Analysis (BIA)** | Structured assessment of the effect of disruption on functions, used to set priorities and recovery objectives |
| **Recovery Time Objective (RTO)** | Maximum tolerable time to restore a function or system after disruption |
| **Recovery Point Objective (RPO)** | Maximum tolerable amount of data or configuration change that can be lost, measured in time |
| **Maximum Tolerable Period of Disruption (MTPD)** | The time after which the organization's viability, safety, or legal standing is unacceptably damaged |
| **Minimum Business Continuity Objective (MBCO)** | The minimum level of service acceptable during disruption |
| **Work Recovery Time (WRT)** | Time needed, after systems are restored, to verify data and resume normal work |
| **Recovery Capacity Objective** | Level of production or throughput to be recovered initially |
| **Degraded mode** | Operation at reduced capability, with manual or simplified control |
| **Safe state** | Process condition in which risk of harm is acceptably low |
| **Golden image / known-good baseline** | Verified, trusted copy of a system's software and configuration |
| **Cold, warm, hot site** | Alternate facility readiness levels for relocation or failover |
| **Bare-metal restore** | Rebuilding a system on new hardware from backup images |

The relationship among the timing objectives is commonly expressed as:

$$RTO + WRT \le MTPD$$

meaning the time to restore systems plus the time to verify and resume work must fit inside the maximum period the organization can tolerate the disruption. In OT, $WRT$ often includes **integrity verification, instrumentation checks, safety system testing, and staged restart**, which can be substantial.

### Standards and Frameworks

The list below summarizes commonly used references. Versions and applicability should be verified against current publications.

| Source | Relevance to OT BC/DR |
| --- | --- |
| **ISO 22301** | International standard for business continuity management systems |
| **ISO/IEC 27031** | ICT readiness for business continuity |
| **NIST SP 800-34** | Contingency planning guide for information systems |
| **NIST SP 800-82** | Guide to OT security, including contingency planning and recovery considerations |
| **NIST SP 800-61 / CSF 2.0** | Incident handling and the Recover function |
| **IEC 62443 series** | Industrial security, including requirements touching on resource availability, backup, recovery, and reconstitution (for example, in 62443-3-3 and 62443-2-1) |
| **NERC CIP-009** | Recovery plans for bulk electric system cyber systems |
| **NERC CIP-008 / CIP-012** | Incident reporting and communications integrity (related context) |
| **ISO 31000 / ISO 22316** | Risk management and organizational resilience |
| **API Standard 1164, TSA directives, sector rules** | Sector-specific continuity and recovery obligations for pipelines, rail, and others |
| **ISA/IEC 61511, IEC 61508** | Functional safety, relevant to safe states during and after disruption |
| **NIS2 and similar regional laws** | Business continuity and crisis-management obligations for essential and important entities |

### Threat and Scenario Landscape for OT Continuity

OT continuity planning should consider scenarios beyond cyber attack, since recovery capabilities overlap.

| Scenario Category | Examples | OT-Specific Consequences |
| --- | --- | --- |
| **Cyber** | Ransomware in OT or IT with OT dependency, wiper malware, unauthorized logic change, compromised remote access, supply-chain compromise | Loss of view/control, corrupted logic or firmware, precautionary shutdown, untrusted process data |
| **Equipment failure** | Controller failure, server disk failure, switch failure, instrument failure | Loss of control function, need for hardware replacement and reconfiguration |
| **Facility and environmental** | Fire, flood, storm, earthquake, extreme temperature, control room loss | Physical destruction of control equipment, loss of site access |
| **Utility loss** | Power outage, loss of cooling water, compressed air, telecom | Forced shutdown, failure of UPS or generator, loss of communications |
| **Human and organizational** | Operator error, key personnel unavailable, strike, pandemic | Loss of manual-operation capability, limited staffing |
| **Supply chain and vendor** | Vendor outage, spare part shortage, end-of-life components, licensing failure | Inability to replace or restore components |
| **Physical security** | Sabotage, theft, unauthorized access | Damage or tampering with field devices and cabinets |
| **Regional and systemic** | Grid disturbance, telecom carrier failure, regional disaster | Simultaneous loss of dependencies |

A useful exercise is to identify **common-cause failures**: single events that take out both a primary and its supposed backup (for example, the same building housing both primary and standby controllers, or a shared network segment carrying both).

### Business Impact Analysis for OT

The BIA translates operational reality into recovery priorities. In OT it must include process, safety, and physical constraints.

#### BIA inputs

- Process criticality: safety, environmental, regulatory, financial, contractual, and public-service impact.
- Dependencies: utilities, upstream and downstream units, control system components, network services, identity, time, data flows, vendors, staff.
- Time sensitivity: how quickly impact accrues after loss of each function (loss of view, loss of control, loss of data).
- Manual operability: whether the process can run in degraded mode, for how long, and with what performance.
- Restart characteristics: time to restart, hazards during restart, and requalification needs.
- Data and configuration change rates: how often logic, parameters, recipes, and historian data change.

#### BIA output for each function or unit

| Attribute | Example |
| --- | --- |
| Function | Boiler feedwater control, Unit 3 |
| Impact category | Safety, production, environmental permit |
| MTPD | 30 minutes (automatic control), 8 hours (manual) |
| RTO (automatic control) | 4 hours |
| RTO (manual operation established) | 30 minutes |
| RPO (logic and configuration) | Last approved baseline (change-controlled) |
| RPO (process/historian data) | 5 minutes (data), acceptable loss of higher-resolution detail |
| Minimum continuity objective | 60% throughput on manual/local control |
| Key dependencies | Cooling water, instrument air, PLC pair A/B, network zone U3, HMI cluster, vendor support |
| Alternate operation | Local panel and manual valves; field operator staffing of three per shift |
| Recovery priority | Tier 1 |

**Example**

A criticality-weighted priority score can be computed to rank recovery order:

$$P_i = w_s S_i + w_e E_i + w_f F_i + w_d D_i$$

where $S_i$ is safety impact, $E_i$ is environmental and regulatory impact, $F_i$ is financial or service impact, $D_i$ is the number or weight of dependent functions, and $w_s, w_e, w_f, w_d$ are organization-chosen weights. The weights and scales are organization-specific, and safety would typically dominate the weighting [Inference: no standard weighting exists].

#### Tiering

| Tier | Description | Typical Recovery Approach |
| --- | --- | --- |
| **Tier 0** | Safety systems and life-safety functions | Never assumed recoverable by generic DR; independent design, tested hardwired safe states, vendor-supported procedures |
| **Tier 1** | Functions whose loss quickly affects safety, environment, or essential service | Redundancy plus manual fallback plus rapid rebuild capability |
| **Tier 2** | Important production functions with moderate tolerance | Prepared backups, spares, and scripted restoration |
| **Tier 3** | Supporting functions (historians, reporting, engineering tools) | Standard IT-style backup and restore |
| **Tier 4** | Non-essential or easily replaced functions | Rebuild on demand |

### OT Continuity Strategy Options

| Strategy | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Redundancy (fault tolerance)** | Duplicate controllers, servers, networks, and power | Fast failover for random faults | May replicate a compromise or shared misconfiguration; does not protect against common-cause events |
| **Manual and local operation** | Operating the process from local panels and manual actions | Independent of the digital control layer | Requires staff, training, instrumentation, and reduced performance |
| **Isolated cold spares** | Pre-configured spare hardware stored offline | Independent of live compromise; rapid replacement | Requires ongoing maintenance and verification |
| **Golden images and offline backups** | Verified, offline copies of software and configuration | Foundation for trustworthy rebuild | Only as good as their currency and testing |
| **Alternate control center** | Backup site able to run supervision | Survives loss of the primary control room | Cost; must be secured and kept current |
| **Virtualized recovery environment** | Virtual copies of servers for fast rebuild | Speeds restoration of HMI, SCADA, historian | Real-time and licensing constraints; hypervisor becomes a critical asset |
| **Simulation and digital twin** | Model of the control system for testing recovery | Safe rehearsal and validation | Fidelity varies; maintenance effort |
| **Vendor-supported recovery** | Contracted vendor assistance and parts | Access to expertise and firmware | Response time and availability dependent on contract and events |
| **Mutual aid / shared spares** | Agreements with peers or sister sites | Access to parts and staff | Coordination complexity; compatibility |
| **Insurance and financial mechanisms** | Risk transfer | Financial recovery | Does not restore operations |

**Key Points**

- **Defense in depth** applies to continuity: combine redundancy (for faults), manual operation (for loss of the digital layer), isolated spares and offline backups (for compromise), and alternate sites (for facility loss).
- Each strategy has failure modes, and the plan should identify which scenarios each strategy does **not** cover.

### Architecture for OT Resilience

```mermaid
flowchart TB
    subgraph PROD["Production Site (Primary)"]
        subgraph L3["Level 3: Site Operations"]
            SCADA1["SCADA server (primary)"]
            SCADA2["SCADA server (standby)"]
            HIST["Historian"]
            EWS["Engineering workstation"]
        end
        subgraph L2["Level 2: Supervisory"]
            HMI["HMI cluster"]
            SW["Redundant industrial network<br/>(ring / PRP / HSR)"]
        end
        subgraph L1["Level 1: Control"]
            PLCA["Controller A (primary)"]
            PLCB["Controller B (standby)"]
            SIS["Safety system<br/>(independent)"]
        end
        L0["Level 0: Process<br/>Sensors, actuators, local gauges,<br/>manual valves, local panels"]
    end
    subgraph BACKUP["Recovery Assets (Isolated)"]
        VAULT["Offline / immutable backup vault<br/>Logic, configs, firmware, images"]
        SPARES["Cold spares<br/>Pre-loaded verified baselines"]
        LAB["Lab / staging environment<br/>Restore testing, simulation"]
        MEDIA["Vendor media, licenses,<br/>engineering software"]
    end
    subgraph ALT["Alternate Control Center / DR Site"]
        ASCADA["Standby SCADA and HMI<br/>Verified-good state"]
        ACOMM["Independent comms path"]
    end
    PLCA --- L0
    PLCB --- L0
    SIS --- L0
    HMI --- SW --- PLCA
    SW --- PLCB
    SCADA1 --- SCADA2
    EWS -. "controlled, logged backup export" .-> VAULT
    HIST -. "replicated archive" .-> VAULT
    VAULT -. "restore under approval" .-> SPARES
    VAULT -. "restore testing" .-> LAB
    PROD -. "failover if site lost" .-> ALT
    L0 -. "manual / local fallback" .-> HMI
```

#### Architectural principles

1. **Separate the recovery assets** from the production network. Backup repositories, spares, and media should not be reachable by an adversary who controls the production OT or IT network.
2. **Design for independent verification.** Keep independent instrumentation (local gauges, hardwired indicators) so that operators can check process state without the control system.
3. **Keep safety systems independent.** The safety instrumented system's recovery is handled through its own certified procedures and is not part of generic DR automation.
4. **Segment recovery dependencies.** Identity, time, DNS, and licensing services required to restore OT should have OT-local or isolated instances, so that an enterprise outage does not block OT recovery.
5. **Avoid single points of failure in recovery tooling.** For example, if all controller backups depend on a single engineering workstation or a single license dongle, that item is a critical asset.
6. **Plan for site isolation.** A site should be able to operate, and recover, without WAN or enterprise connectivity for an extended period.

### What to Back Up in OT

OT backup scope is broader than IT backup and includes items that are not "data" in the conventional sense.

| Asset | Backup Content | Notes |
| --- | --- | --- |
| **PLC/PAC/RTU/DCS controllers** | Logic (source and compiled), configuration, parameters, tuning values, I/O configuration, network settings, security settings, firmware images | Includes safety controller logic, handled under safety procedures |
| **IEDs and protection relays** | Settings files, logic, firmware, communication configuration | Settings must match protection studies |
| **HMI/SCADA** | Project files, graphics, tag databases, alarm configuration, scripts, recipes, user configuration | Include runtime configuration, not only design-time projects |
| **Historian** | Database, tag configuration, archive files, interfaces and collector configuration | Large; prioritize configuration plus recent data |
| **Engineering workstations** | System images, engineering software installers, project archives, license files, plug-ins, drivers | Keep the exact software versions needed to open projects |
| **Servers (domain controller, file, application, database)** | System images, application configuration, databases | OT-local directory services if used |
| **Network devices** | Switch, router, firewall, and wireless controller configurations, firmware, certificates | Include VLAN and ACL definitions and management credentials (securely) |
| **Security tooling** | Sensor configurations, SIEM connectors, rulesets, certificates | Needed to restore monitoring alongside operations |
| **Instrumentation and drives** | Parameter sets, calibration data, HART/fieldbus device configurations | Critical for restoring accurate measurement |
| **Time and infrastructure** | GPS/NTP/PTP server configuration | Time integrity underpins logs and sequence-of-events |
| **Documentation** | P&IDs, wiring diagrams, IP schedules, network diagrams, cause-and-effect matrices, operating procedures, contact lists | Keep printed and offline copies |
| **Licenses and keys** | License files, dongles, activation records, encryption keys, certificates | Store securely, with recovery procedures |
| **Vendor media and firmware** | Installation media, service packs, firmware, vendor tool versions | Confirm integrity via vendor hashes |
| **Cloud and remote monitoring configurations** | Vendor-hosted service settings | Vendor-dependent recovery |

#### Backup principles for OT

- **Versioned and change-linked**: Each backup version should map to an approved change record, so the "known-good" state is defensible.
- **Immutable and offline copies**: Keep at least one copy that ransomware cannot encrypt or delete. The 3-2-1 rule (three copies, two media types, one offsite) is often extended to 3-2-1-1-0 (one offline or immutable copy, zero verification errors).
- **Integrity-verified**: Record cryptographic hashes at backup time and verify periodically.
- **Restore-tested**: A backup that has never been restored is unproven.
- **Secured**: Backups of logic and configuration contain sensitive information about the process and network, so encrypt and restrict them.
- **Consistent with the physical state**: Backups taken from a running process reflect the state at that time. Some controllers store tuned parameters that change during operation, so backup frequency should match the rate of legitimate change.
- **Tool-independent where possible**: Store both native project formats and neutral exports (for example, XML or text listings), because vendor tools may be unavailable later.

**Example**

Recording a backup manifest with hashes and change linkage:

```yaml
backup_set: BKP-2025-01-10-BOILER
created_utc: "2025-01-10T22:15:00Z"
created_by: controls_engineer_mchen
method: vendor engineering suite v18, read-only upload from forensic-clean workstation
change_record: CHG-2231
items:
  - asset: PLC-BOILER-01
    type: controller_logic_native
    file: PLC-BOILER-01_Boiler_Main_v37.zap
    sha256: 88fa3c1e5b0d4f7a9c2e6b8d1f3a5c7e9b0d2f4a6c8e0b1d3f5a7c9e1b2d4f60
  - asset: PLC-BOILER-01
    type: controller_logic_neutral_export
    file: PLC-BOILER-01_Boiler_Main_v37.xml
    sha256: 5d1e9a3c7b0f2e4a6c8d0b1f3e5a7c9d1b3f5a7c9e0b2d4f6a8c0e1b3d5f7a90
  - asset: PLC-BOILER-01
    type: firmware
    file: X300_fw_2.4.1.bin
    sha256: 4b1e0a9c7d3f5b2e8a6c4d1f9b7e5a3c0d2f4b6a8c1e3d5f7a9b0c2e4d6f8a1b
    vendor_reference_hash_verified: true
storage:
  primary: immutable_vault_site_A
  secondary: offline_media_safe_B
  offsite: escrow_vendor_C
verified_restore_test: "2024-11-04 (lab replica, passed)"
next_verification_due: "2025-05-04"
```

#### Backup verification automation

**Example**

A script that verifies backup integrity against a manifest and flags stale backups (illustrative; adapt to the environment):

```python
import hashlib, json, sys
from datetime import datetime, timezone, timedelta
from pathlib import Path

MANIFEST = Path("/vault/manifests/BKP-2025-01-10-BOILER.json")
MAX_AGE = timedelta(days=90)

def sha256(path, chunk=1 << 20):
    h = hashlib.sha256()
    with open(path, "rb") as fh:
        while block := fh.read(chunk):
            h.update(block)
    return h.hexdigest()

manifest = json.loads(MANIFEST.read_text())
created = datetime.fromisoformat(manifest["created_utc"].replace("Z", "+00:00"))
problems = []

if datetime.now(timezone.utc) - created > MAX_AGE:
    problems.append(f"STALE: backup set older than {MAX_AGE.days} days")

for item in manifest["items"]:
    p = Path("/vault/data") / item["file"]
    if not p.exists():
        problems.append(f"MISSING: {item['file']}")
        continue
    if sha256(p) != item["sha256"]:
        problems.append(f"HASH MISMATCH: {item['file']}")

print("\n".join(problems) if problems else "All items verified.")
sys.exit(1 if problems else 0)
```

**Output**

```text
All items verified.
```

### Recovery Objectives in OT

Recovery objectives should be set per function using BIA results, and then validated by testing.

| Function | Example RTO | Example RPO | Notes |
| --- | --- | --- | --- |
| **Safety system** | Per functional safety design; vendor-supported | Last verified and validated safety logic | Never restored by generic automation |
| **Basic control (BPCS) logic** | Hours (spare hardware and verified logic) | Last approved change baseline | Requires engineering verification |
| **HMI/SCADA runtime** | 1-4 hours (rebuild from image) | Last project version | Operator view critical; manual fallback in the meantime |
| **Historian** | Hours to days | Minutes to hours of data | Lower urgency; large data volumes; gaps may be acceptable |
| **Engineering workstation** | Hours to days | Last project archive | Needed for changes and recovery, but not for immediate operation |
| **Network infrastructure** | Hours (spare switches, config backups) | Last approved configuration | Prerequisite for other restoration |
| **Identity/time services** | Hours | Last configuration | Prerequisite for many OT functions |
| **Security monitoring** | Hours to days | Configuration | Should be restored before or with operational systems to observe re-entry |

Two additional concepts matter for OT:

- **Recovery sequencing**: Systems must be restored in dependency order, and RTOs must be consistent across dependencies. A function cannot have a shorter RTO than the RTO of anything it depends on. For a function $f$ with dependencies $d \in Dep(f)$:

$$RTO_f \ge \max_{d \in Dep(f)} RTO_d$$

- **Requalification time**: After systems are technically restored, safety system testing, instrument checks, and staged restart consume additional time. This is part of $WRT$ and must be included in the total time to resume production.

### Manual and Degraded Operations Planning

Because full automatic recovery may take a long time, planned manual or degraded operation is a core OT continuity control.

#### Elements of manual operation readiness

| Element | Description |
| --- | --- |
| **Documented procedures** | Step-by-step manual operating procedures per unit, including start-up, steady-state, and shutdown |
| **Local instrumentation** | Local gauges, sight glasses, handheld instruments, and independent indicators to verify state |
| **Manual controls** | Hand-operated valves, local start/stop stations, mechanical overrides, local controllers |
| **Staffing model** | Number and skill of operators needed for manual operation, including field rounds and communication roles |
| **Training and drills** | Regular practice of manual operation, including extended durations |
| **Performance envelope** | Allowed throughput, rate-of-change limits, and prohibited operations during manual mode |
| **Data capture** | Paper logsheets or offline records for later reconciliation |
| **Communications** | Radios, phones, and runners independent of the control network |
| **Fatigue management** | Shift rotation and relief plans for prolonged events |
| **Consumables and support** | Lighting, PPE, tools, spare parts, and supplies |

#### Degraded operation levels

| Level | Description | Example |
| --- | --- | --- |
| **Level 0: Normal** | Full automatic control with full supervisory visibility | Normal operation |
| **Level 1: Supervisory loss** | Controllers run autonomously; operators use local displays | HMI/SCADA unavailable |
| **Level 2: Partial control loss** | Selected loops in manual; reduced throughput | One controller pair failed |
| **Level 3: Local/manual control** | Operators run equipment from local panels and manual valves | Entire control layer distrusted or unavailable |
| **Level 4: Safe hold** | Process held in stable, non-productive condition | Awaiting recovery decisions |
| **Level 5: Shutdown** | Process in designed shutdown state | Safety or integrity concerns |

The plan should define the transition criteria between levels, who authorizes each, and how long each level can be sustained.

### Disaster Recovery Procedures for OT

#### Recovery principles

1. **Safety first**: No recovery step compromises safety systems or bypasses safety functions.
2. **Verify before trust**: Restored logic, configuration, and firmware must be validated against known-good baselines before controlling the process.
3. **Restore in dependency order**: Infrastructure, then servers, then supervisory systems, then controllers and field devices, verifying each layer.
4. **Rebuild rather than clean when compromise is suspected**: Restore from trusted images instead of attempting to remove malware from production systems.
5. **Preserve evidence** where feasible without endangering safety or extending outage unreasonably.
6. **Restore monitoring early** so that recovery can be observed and adversary re-entry detected.
7. **Change control still applies**: Even in recovery, record what was done.
8. **Involve vendors** for firmware verification and specialized restoration where needed.

#### Recovery sequence

```mermaid
flowchart TD
    A["Event and impact assessment<br/>Safety, scope, cause hypotheses"] --> B["Stabilize<br/>Safe state or degraded operation<br/>Manual fallback established"]
    B --> C["Activate BC/DR organization<br/>Roles, authority, communications"]
    C --> D["Preserve evidence<br/>where safe to do so"]
    D --> E["Prepare recovery environment<br/>Isolated, clean network segment,<br/>verified tools and media"]
    E --> F["Restore infrastructure<br/>Network, time, identity, monitoring"]
    F --> G["Restore servers and HMI/SCADA<br/>from golden images"]
    G --> H["Restore controller logic and config<br/>Verify hashes and diffs vs baseline"]
    H --> I["Verify instrumentation and I/O<br/>Calibration and loop checks"]
    I --> J["Test safety systems<br/>Proof tests as required"]
    J --> K["Pre-startup safety review<br/>Authorization to restart"]
    K --> L["Staged restart<br/>Hold points, enhanced monitoring"]
    L --> M["Return to normal operations<br/>Post-incident review"]
```

#### Recovery of controllers

**Steps**

1. **Decide restore versus replace**: If controller hardware is damaged or its firmware is suspect, replace with a spare loaded with verified firmware.
2. **Prepare a clean engineering workstation** with the correct vendor software version, verified installers, and no connection to the compromised network.
3. **Load verified firmware** from vendor-hashed media (or verify the hash of the firmware on the device before use).
4. **Restore logic and configuration** from the approved baseline.
5. **Compare** the downloaded logic with the baseline after restore (upload and compare) to confirm the download matches.
6. **Set security parameters**: passwords, keys, protection levels, and network settings, using unique credentials rather than defaults.
7. **Verify I/O and communications** with the field devices and supervisory systems in a controlled state (for example, with outputs disabled or with the process isolated), before enabling control.
8. **Record** all actions, versions, and hashes.

**Example**

A restoration verification checklist for a controller:

```text
CONTROLLER RESTORATION CHECKLIST - PLC-BOILER-01
[ ] Hardware: new/spare unit serial recorded: ________ ; model matches baseline
[ ] Firmware: version ____ ; hash matches vendor reference: YES / NO
[ ] Workstation: clean forensic/engineering workstation; software version ____
[ ] Baseline: Boiler_Main_v37 (change CHG-2231); hash verified before download: YES / NO
[ ] Download performed by: ________ ; witnessed by: ________ ; time (UTC): ________
[ ] Post-download upload-and-compare: differences = NONE / listed: ________
[ ] Security settings: default credentials changed; protection level ____ ; keys rotated
[ ] Network settings: IP/VLAN per schedule; unused services disabled
[ ] I/O check: sensors verified against local instruments; actuators tested with process isolated
[ ] Interlocks and permissives verified against cause-and-effect matrix
[ ] Safety-related items handled per safety procedure ____ (Process Safety sign-off)
[ ] Controls Engineering sign-off: ________   Operations sign-off: ________
```

#### Recovery of HMI/SCADA and servers

- Restore from golden images onto verified hardware or virtual machines.
- Apply only approved patches and configurations, using the change record for the last known-good state.
- Restore project files and tag databases, then validate that tags, alarms, and graphics match baselines.
- Rejoin redundant pairs only after verifying each node independently.
- Reestablish historian collection and check for data gaps.

#### Recovery of networks

- Replace or reset devices from verified configuration backups, and confirm firmware integrity.
- Reapply segmentation, ACLs, and firewall rules, and validate them with testing (for example, verifying that prohibited paths remain blocked).
- Re-enable monitoring (sensors, log forwarding) and verify time synchronization.

**Example**

A configuration drift check comparing a restored switch configuration to the approved baseline (illustrative):

```bash
# Pull running config from the restored switch (read-only account) and compare to the approved baseline
ssh -o BatchMode=yes netops_ro@10.20.3.11 "show running-config" > /tmp/sw-l3-01_running.cfg

# Ignore volatile lines such as timestamps
diff <(grep -vE '^(! Last configuration|! NVRAM config last updated)' /tmp/sw-l3-01_running.cfg) \
     <(grep -vE '^(! Last configuration|! NVRAM config last updated)' /baselines/sw-l3-01_approved.cfg) \
  && echo "CONFIG MATCHES BASELINE" || echo "CONFIG DIFFERS - REVIEW BEFORE PRODUCTION USE"
```

**Output**

```text
CONFIG MATCHES BASELINE
```

Configuration commands and output formats differ between vendors and versions.

### Restoring Trust: Integrity Verification

Because a cyber incident may leave altered logic, firmware, or configurations, restoration must include verification that the restored state is what the organization intends.

| Verification | Method |
| --- | --- |
| **Firmware integrity** | Compare hash to vendor reference; load from vendor-supplied media; consider vendor-assisted verification for high-consequence devices |
| **Logic integrity** | Restore from baseline and compare uploaded logic against baseline (hash and structural diff) |
| **Configuration integrity** | Compare configuration exports to baselines |
| **Operating system and application integrity** | Rebuild from golden images; verify installer hashes; apply approved patch set |
| **Instrumentation accuracy** | Loop checks, calibration verification, comparison with independent references |
| **Safety function integrity** | Proof tests and functional tests per safety lifecycle procedures |
| **Network integrity** | Verify segmentation, rules, and absence of unauthorized devices via discovery and monitoring |
| **Data integrity** | Historian and recipe data validated against expected ranges; check for signs of tampering |
| **Physical integrity** | Inspect cabinets, wiring, seals, and devices for tampering |

### Alternate Sites and Site-Level Continuity

For events that make the primary site or control room unusable:

| Consideration | Practice |
| --- | --- |
| **Alternate control room** | A location that can supervise the process, with secured and verified systems, and defined trigger criteria |
| **Remote operation capability** | Ability to operate or supervise from another site, with strong access controls and monitoring, and safety review of remote control risks |
| **Field device access** | Confirm the alternate location can reach field devices through independent, secured communications |
| **Personnel relocation** | Plans, transport, access, and accommodations for essential staff |
| **Data currency** | Replication of supervisory data and configurations to the alternate site within RPO |
| **Security posture** | The alternate site must meet the same security requirements, and should not become a weaker path into OT |
| **Testing** | Periodic exercise transferring supervision, including authority handover |
| **Regulatory considerations** | Some sectors specify backup control center requirements (for example, in electric grid operations) |

For unmanned or remote sites (pipelines, substations, remote wells), continuity relies on autonomous local control, local fail-safe behavior, and pre-arranged dispatch of technicians, along with secure remote recovery capability.

### Supply Chain, Spares, and Obsolescence

OT hardware often has long lifespans and long lead times, so continuity depends on spares and vendor arrangements.

| Practice | Description |
| --- | --- |
| **Critical spares inventory** | Stock controllers, I/O modules, power supplies, network gear, HMIs, and communication modules for critical functions |
| **Spare readiness** | Spares pre-loaded with verified firmware and baseline logic, stored securely, and periodically powered and tested |
| **Compatibility tracking** | Track hardware revisions and firmware compatibility, since spares may not be drop-in replacements |
| **Obsolescence management** | Maintain a register of end-of-life components with replacement plans and last-time-buy decisions |
| **Vendor agreements** | Contracts for emergency support, replacement parts, and firmware access, with defined response times |
| **Escrow** | Source or configuration escrow for critical software, and license portability |
| **Alternative suppliers** | Identification of substitutes and equivalents for critical parts |
| **Third-party dependency mapping** | Identify which recovery steps depend on vendor personnel or systems |
| **Licensing resilience** | Ensure license servers, dongles, and activation processes do not become single points of failure |

An indicative measure of spare coverage for a class of critical components is:

$$C_{spare} = \frac{N_{spare}}{N_{installed}}$$

with the target set per component class by criticality, failure rate, and lead time. Where lead times are long, a small ratio can still be inadequate if a common-cause event could take out many units simultaneously [Inference: appropriate ratios are organization- and component-specific].

### People and Organization

Continuity depends on people as much as technology.

| Element | Practice |
| --- | --- |
| **BC/DR governance** | Executive sponsor, cross-functional steering group including operations, engineering, safety, IT, security, procurement, and legal |
| **Roles** | Named crisis manager, recovery coordinator, technical recovery leads (controls, networks, servers), operations recovery lead, safety authority, communications lead |
| **Key-person risk** | Identify staff with unique knowledge of legacy systems and cross-train alternates; document tacit knowledge |
| **Vendor and integrator engagement** | Named contacts, contractual response commitments, and secure access procedures |
| **Training** | Regular training on BC/DR procedures, manual operation, and use of recovery tools |
| **Staffing continuity** | Plans for reduced workforce (illness, transport disruption), extended shifts, and relief |
| **Welfare and safety** | Attention to fatigue, personal safety, and family concerns during prolonged events |
| **Communication** | Internal, external, regulator, customer, and supplier communication plans with pre-approved templates |

### Communications and Notification

- **Internal**: Use out-of-band channels (radios, dedicated phones, printed contact lists) that do not depend on the affected network.
- **Regulatory**: Understand mandatory notification timelines for the sector and jurisdiction, and prepare templates.
- **Customers and supply chain**: Coordinate messages about service impacts and expected recovery.
- **Public and media**: Use a single spokesperson and legal-cleared statements, especially where public safety or essential service is affected.
- **Emergency services and neighbors**: Coordinate through the site's emergency response plan when there is a public-safety dimension.
- **Insurers**: Meet notice and cooperation conditions in policies.

### Testing, Exercising, and Maintenance

A BC/DR plan that is not tested is a hypothesis. OT testing must be safe and progressive.

| Test Type | Description | Typical Frequency |
| --- | --- | --- |
| **Plan review and walkthrough** | Stakeholders read and validate the plan | Semiannual, and after changes |
| **Tabletop exercise** | Scenario discussion (for example, ransomware with loss of view; fire in the control room) | At least annual |
| **Backup verification** | Automated hash and completeness checks | Continuous or monthly |
| **Restore test in lab** | Restore controller logic, HMI/SCADA, and servers in a staging or lab environment | At least annual for critical assets |
| **Component failover test** | Controlled switchover of redundant components | Per vendor and site policy, during maintenance windows |
| **Manual operation drill** | Operators run a unit on local/manual control | Annual per critical unit |
| **Alternate site exercise** | Transfer supervision to the alternate control center | Annual or as feasible |
| **Simulator or digital-twin exercise** | Practice recovery on a model of the control system | As available |
| **Communication failure drill** | Simulate loss of networks and phones | Annual |
| **Full-scale exercise** | Realistic multi-team exercise, possibly with live operations under strict safety controls | Infrequent, carefully planned |
| **Supplier and vendor call-out test** | Verify vendor contacts and response commitments | Annual |

**Warning**

Do not test destructive scenarios (for example, simulated ransomware or wiped controllers) on production systems. Use isolated test beds, replicas, or simulators, and apply rigorous change control and safety review to any live test such as a failover or manual-mode drill.

#### Metrics

| Metric | Purpose |
| --- | --- |
| **Percentage of critical assets with verified, current, offline backups** | Recovery readiness |
| **Backup restore success rate and time in tests** | Actual versus target RTO |
| **Age of oldest verified baseline per critical asset** | Currency |
| **Percentage of Tier 0-1 functions with tested manual operation procedures** | Degraded-mode readiness |
| **Spare coverage for critical components** | Hardware resilience |
| **Mean time to establish degraded operation** | Effectiveness of transition |
| **Mean time to restore per tier (from exercises)** | Validation of RTOs |
| **Exercise findings closed within target period** | Continuous improvement |
| **Vendor response time versus contract** | External dependency reliability |
| **Number of common-cause single points of failure identified and mitigated** | Architecture improvement |

The gap between demonstrated and required recovery performance can be tracked as:

$$G_{RTO} = RTO_{demonstrated} - RTO_{target}$$

A positive $G_{RTO}$ indicates that the tested capability does not meet the objective and that either the objective must be revisited (with management acceptance of risk) or the recovery capability improved.

### Governance and Documentation

| Document | Purpose |
| --- | --- |
| **BCM policy and charter** | Executive-approved scope, objectives, and authority |
| **Business impact analysis** | Priorities, dependencies, and recovery objectives |
| **Business continuity plans (site and function-level)** | How to continue critical operations, including degraded mode |
| **OT disaster recovery plans** | Technical restoration procedures per asset class and site |
| **Runbooks** | Step-by-step recovery for specific components (controllers, HMIs, network devices) |
| **Manual operating procedures** | Local and manual operation per unit |
| **Backup and baseline standard** | What to back up, how often, where stored, and how verified |
| **Spares and obsolescence register** | Inventory and lifecycle information |
| **Contact and escalation directory** | Internal and external contacts with alternates and out-of-band methods |
| **Vendor and third-party agreements** | Support commitments and access procedures |
| **Exercise and test records** | Evidence of testing and corrective actions |
| **Regulatory notification procedures** | Required notifications and timelines |

Documentation must be stored in forms accessible during an outage: printed copies in control rooms, offline digital copies with responders, and copies at the alternate site.

**Example**

A runbook header for a component recovery procedure:

```yaml
runbook: RB-OT-HMI-UNIT3-REBUILD
version: 2.1
owner: controls_engineering_lead
approved_by: operations_manager
last_tested: 2024-11-04 (lab)
applies_to: HMI-UNIT3-01, HMI-UNIT3-02
scenario: HMI hardware failure or suspected compromise
rto_target_minutes: 120
prerequisites:
  - manual operation of Unit 3 established (SOP-U3-MAN-07)
  - clean recovery workstation available
  - golden image GI-HMI-U3-2024Q4 verified (sha256 recorded in manifest)
  - spare hardware HW-SP-114 in Stores B-14
dependencies:
  - network zone U3 operational
  - time source NTP-OT-01 available
  - PLC-U3-COMP-A/B operating (autonomous)
steps_reference: runbook_steps/RB-OT-HMI-UNIT3-REBUILD_steps.pdf   # printed copy in control room
verification:
  - tag count and alarm configuration match baseline export
  - operator acceptance test checklist AT-U3-HMI signed
sign_off: [controls_engineer, operations_lead]
```

### Regulatory and Legal Considerations

- **Sector obligations**: Some sectors mandate recovery plans, testing, and reporting (for example, NERC CIP-009 for bulk electric system assets). Requirements vary by jurisdiction and change over time, so current text should be consulted.
- **Safety regulation**: Process safety management and functional safety regimes govern the handling of safety systems, including after modification or failure.
- **Environmental permits**: Shutdown and restart may trigger permit reporting obligations for emissions or discharges.
- **Contracts and service-level agreements**: Customer, supplier, and utility contracts may impose continuity obligations and penalties.
- **Data protection**: Backups and logs may contain personal data, requiring appropriate handling and retention.
- **Insurance**: Policies may require specific continuity measures, notice, and use of approved providers.
- **Evidence and legal hold**: Recovery activity should be coordinated with legal counsel when litigation, regulatory investigation, or criminal referral is possible.

### Common Pitfalls

- **Treating OT DR as an extension of IT DR** without engineering and safety involvement.
- **Backups that exist but have never been restored**, or that were encrypted along with production during a ransomware event because they were reachable.
- **Missing non-obvious assets**: controller firmware, licenses, engineering software versions, calibration data, and network configurations.
- **Assuming redundancy provides recovery**: Replicated systems can replicate corruption or compromise.
- **Common-cause single points of failure**: Primary and backup in the same room, on the same power, or sharing the same credentials or network.
- **Reliance on the enterprise** for recovery services (identity, DNS, time, licensing, file shares) that may themselves be down.
- **No manual operation capability**, leaving operators unable to run the process without supervisory control.
- **Restoring without verifying**, reintroducing altered logic or malware into a rebuilt system.
- **Underestimating requalification time**, especially safety proof tests, instrument verification, and staged restart.
- **Obsolete, unobtainable hardware** with no documented replacement path.
- **Key-person dependency** on staff who know legacy systems.
- **Documentation held only on affected systems**, unavailable during the outage.
- **Vendor dependency without contractual assurance**, discovering during a crisis that support is unavailable.
- **Untested alternate site**, with stale data, expired credentials, or missing network paths.
- **No prioritization**, causing wasted effort restoring low-value systems first.
- **Skipping the lessons-learned step** after tests and incidents.
- **Neglecting security during recovery**, such as using default credentials, disabling protections to speed restoration, or reconnecting remote access before it is reviewed.

### Implementation Roadmap

```mermaid
flowchart LR
    B1["Phase 1<br/>Govern and scope<br/>Sponsor, team, policy,<br/>asset and dependency inventory"] --> B2["Phase 2<br/>Analyze<br/>BIA, scenarios, tiers,<br/>RTO / RPO / MBCO"]
    B2 --> B3["Phase 3<br/>Design<br/>Strategies, architecture,<br/>backup standard, degraded modes"]
    B3 --> B4["Phase 4<br/>Build<br/>Baselines, immutable backups,<br/>spares, alternate site, runbooks"]
    B4 --> B5["Phase 5<br/>Exercise<br/>Restore tests, drills,<br/>tabletops, failover tests"]
    B5 --> B6["Phase 6<br/>Sustain<br/>Metrics, change integration,<br/>audits, lessons learned"]
    B6 -. "Continuous improvement" .-> B2
```

**Phase 1: Govern and scope.** Establish executive sponsorship and a cross-functional BC/DR steering group. Define scope (sites, systems, third parties). Build or validate the asset inventory and dependency maps, including utilities and vendors.

**Phase 2: Analyze.** Perform the BIA with operations, engineering, and safety. Identify credible scenarios, assign tiers, and set RTO, RPO, MTPD, and MBCO per function. Identify common-cause failures.

**Phase 3: Design.** Choose continuity strategies per tier. Design the recovery architecture (isolated backup vault, spares, alternate site, OT-local services). Define the backup standard and degraded-operation levels.

**Phase 4: Build.** Establish verified baselines and change-linked backup processes. Implement immutable and offline storage. Stock and prepare spares. Preserve legacy toolchains and licenses. Write runbooks and manual operating procedures. Prepare the alternate site.

**Phase 5: Exercise.** Run restore tests in a lab, manual operation drills, controlled failover tests, tabletop exercises, and alternate site transfers. Measure achieved recovery times against objectives. Record and correct gaps.

**Phase 6: Sustain.** Integrate BC/DR updates into MOC so that baselines, runbooks, and spares change with the plant. Track metrics, audit periodically, review after incidents, and refresh the BIA when processes or risks change.

### Conclusion

Business continuity and disaster recovery for OT extend familiar IT disciplines into an environment where the asset being protected is a physical process and where recovery means restoring a verified, safe, correctly configured operation. Effective programs begin with a business impact analysis grounded in safety, environmental, and operational consequences, then apply layered strategies: redundancy for random faults, manual and degraded operation for loss of the digital layer, isolated spares and offline, verified baselines for compromise, and alternate sites for loss of facilities. Backup scope must reach beyond data to include controller logic, firmware, configurations, instrument parameters, licenses, media, and documentation. Recovery must be sequenced by dependency, must verify integrity before restoring trust, and must include requalification and staged restart. Because untested plans fail, safe and progressive exercising, using lab replicas, simulators, tabletop scenarios, and carefully controlled live tests, is essential. When BC/DR is owned jointly by operations, engineering, safety, IT, and security, and is kept current through change management, it turns a potentially prolonged crisis into a managed, bounded recovery.

**Related Topics**

- Safe shutdown and failover procedures
- ICS incident response planning and playbooks
- Defining roles and authority across OT, IT, and engineering
- Backup, golden image, and baseline management for ICS
- Ransomware recovery in industrial environments
- Manual and local operation readiness
- Business impact analysis for industrial processes
- Spares, obsolescence, and lifecycle management for OT
- Alternate control center design and testing
- Post-incident review and continuous improvement for OT resilience