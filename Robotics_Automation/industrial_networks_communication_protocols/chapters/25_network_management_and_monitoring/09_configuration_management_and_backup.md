## Configuration Management and Backup


### Overview

Configuration management and backup encompasses the processes and tooling used to track, control, and recover the configuration state of network devices — switches, routers, firewalls, and industrial gateways — within an industrial network. Where the preceding topics in this chapter focus on observing the network's *operational* state, configuration management addresses its *definitional* state: what each device is supposed to be configured to do, how changes to that configuration are controlled, and how a known-good configuration can be restored quickly after a failure, misconfiguration, or security incident.

### Why Configuration Management Matters in ICS Networks

**Key Points**

- **Availability recovery speed**: Given the availability-first priority established throughout this chapter, the ability to restore a failed device to its exact prior configuration in minutes — rather than hours of manual reconfiguration — directly limits process downtime.
- **Change traceability**: A documented configuration history provides the audit trail referenced during incident investigation, correlating a configuration-change event (visible in centralized logs, as covered earlier) with subsequent operational or security anomalies.
- **Compliance evidence**: Frameworks discussed under Regulatory Compliance explicitly require documented change-control processes — NERC CIP-010 mandates configuration change management and baseline configuration tracking for BES Cyber Systems, while IEC 62443-2-4 addresses configuration management as a service-provider requirement.
- **Drift detection**: Over time, ad hoc manual changes (a technician adjusting a setting during troubleshooting and forgetting to document it) cause configurations to diverge from their documented baseline — configuration management tooling makes this **configuration drift** visible rather than allowing it to accumulate silently.
- **Legacy device constraints**: Many industrial devices (older PLCs, RTUs, media converters) have limited or no native configuration export/versioning capability, requiring manual documentation or vendor-specific tools — a persistent gap compared to the mature configuration management ecosystem available for modern IT network equipment.

### Core Configuration Management Capabilities

```mermaid
flowchart TD
    A[Device Configuration Change] --> B[Change Detection]
    B --> C[Version Capture & Storage]
    C --> D[Diff Against Baseline]
    D --> E{Authorized Change?}
    E -->|Yes - Matches Change Record| F[Update Approved Baseline]
    E -->|No - Unexpected/Unauthorized| G[Alert: Configuration Drift]
    F --> H[(Configuration Repository)]
    G --> H
    H --> I[Backup / Restore on Demand]
    H --> J[Compliance Reporting]
```

- **Automated configuration capture**: Scheduled or event-triggered polling (often via SSH/SNMP/vendor API) retrieves current running configuration from each managed device, independent of whether a human-initiated change was documented elsewhere.
- **Version control / history**: Each captured configuration is stored as a versioned snapshot, enabling comparison between any two points in time — analogous to source-code version control, applied to device configuration text.
- **Diff and drift detection**: Automated comparison between the current configuration and the last-approved baseline surfaces exactly what changed, reducing manual review effort and making unauthorized or undocumented changes immediately visible.
- **Backup and restore**: The repository of captured configurations doubles as a recovery resource — a failed or replaced device can be restored to its last-known-good configuration without manual reconstruction.
- **Golden/baseline configuration templates**: Many organizations maintain an approved "golden" configuration template per device role (e.g., a standard access-switch template), against which individual device configurations are validated for compliance with organizational hardening standards.

### Change Control Process Integration

**Key Points**

- **Pre-change approval**: Consistent with the Management of Change (MOC) process referenced under Security Auditing and Penetration Testing, configuration changes to production ICS network devices typically require documented approval before implementation — not merely after-the-fact logging.
- **Change window scheduling**: Given availability-first priorities, configuration changes to critical-path devices are usually restricted to defined maintenance windows, coordinated with the alarm suppression windows discussed under Alarm Management for Network Events to avoid generating unnecessary alerts during planned work.
- **Post-change verification**: After a change is implemented, automated configuration capture and diff comparison confirms the change matches what was authorized — closing the loop between the approval record and the actual device state.
- **Rollback procedures**: A documented, tested rollback path (reverting to the pre-change configuration snapshot) should be defined before any change is implemented, particularly for changes affecting redundant paths or safety-adjacent systems.

### Backup Strategy Design

**Key Points**

| Consideration | Design Implication |
| --- | --- |
| Backup frequency | Scheduled captures (e.g., daily) plus event-triggered captures immediately after any detected change |
| Storage location | Centralized repository, ideally outside the OT network itself (or in the Industrial DMZ) so a network-wide incident doesn't also destroy the recovery resource |
| Retention duration | Aligned with regulatory requirements (NERC CIP-010, NIS2 evidentiary needs) and internal incident-investigation needs — often longer than operational necessity alone would dictate |
| Encryption at rest | Configuration backups often contain sensitive details (SNMP community strings, local account hashes, network topology) and warrant encryption and access control equivalent to other sensitive security data |
| Integrity verification | Periodic test restores (to a lab/offline device) confirm backups are actually usable, rather than assuming an untested backup will work when needed |

- **3-2-1 principle applicability**: The general backup best practice of maintaining multiple copies across different storage media/locations applies to configuration backups as much as to any other critical data — a configuration repository that itself has no backup is a single point of failure in the recovery plan.
- **Separation from production network dependency**: If the configuration repository is only reachable via the same network segment it's meant to help recover, a sufficiently severe outage can leave the recovery resource itself inaccessible — architectural placement should account for this circular dependency risk.

### Configuration Drift Detection in Practice

**Key Points**

- **Drift as a security signal**: An unexpected configuration change detected outside of any documented change window — particularly one altering access control lists, SNMP community strings, or routing — is a strong indicator warranting correlation against centralized logs and authentication records, similar to the unauthorized-device-connection detection pattern discussed under LLDP and Topology Discovery.
- **Drift as an operational signal**: Not all drift is malicious; undocumented "quick fix" changes made during troubleshooting are a common and more mundane source, but still represent risk since they bypass the review process that would catch an unintended side effect before it causes a problem.
- **Periodic reconciliation**: Even with automated capture, periodic manual reconciliation against physical device inventories helps catch devices that were added, removed, or replaced without updating the configuration management system's device list — connecting back to the asset inventory validation role of topology discovery.

### Vendor and Protocol Diversity Challenges

**Key Points**

- **Heterogeneous configuration formats**: Unlike the relatively standardized text-based configuration syntax common across many IT networking vendors, industrial devices often use proprietary configuration formats, vendor-specific engineering software, or binary project files (e.g., PLC ladder-logic programs) that don't lend themselves to simple text-diff comparison.
- **PLC/RTU program backup as a distinct discipline**: Backing up a PLC's control logic (the actual program governing process behavior) is conceptually related to but operationally distinct from network device configuration backup — it typically requires the vendor's engineering software and produces project files rather than text configurations, and is often owned by control engineering rather than network/IT staff, requiring coordination across organizational boundaries.
- **API and automation gaps on legacy devices**: Older industrial switches and gateways may lack a scriptable API or even SSH access, limiting configuration capture to manual console-based extraction — a practical constraint that shapes how comprehensive automated configuration management can realistically be across a mixed-age ICS network.

### Worked Example: Detecting and Responding to Unauthorized Configuration Drift

**Example**

A configuration management system performs its nightly scheduled capture across all Level 2/3 switches:

1. **Drift detection**: The system flags that a Level 2 switch's access control list has changed since the last capture, with no corresponding entry in the change-control/MOC record for that date.
2. **Correlation**: The security team cross-references the configuration-change timestamp against centralized syslog data (per the centralized logging architecture) and finds a corresponding authenticated session from a maintenance contractor's account at the same time.
3. **Investigation**: Follow-up with the contractor's organization reveals the change was legitimate emergency troubleshooting work that bypassed the standard change-approval process due to time pressure during an active production issue.
4. **Outcome**: The change is formally reviewed, retroactively documented, and either approved as the new baseline or rolled back if it introduces unacceptable risk; the incident also prompts a process review of emergency-change procedures to ensure future urgent changes still pass through at least an expedited approval step rather than bypassing documentation entirely.

### Conclusion

Configuration management and backup provide the recovery and accountability foundation beneath the monitoring and alarm management capabilities covered throughout this chapter — while SNMP, syslog, and flow data reveal what the network is *doing*, configuration management governs what each device is *configured to do* and ensures that state can be restored quickly and traced accurately after any change. In ICS environments specifically, the discipline must account for legacy device limitations, the distinct challenge of PLC/RTU program backup alongside network device configuration, and tight integration with formal change-control processes to support both rapid availability recovery and the audit trail required by regulatory frameworks like NERC CIP and NIS2.

**Next Steps / Related Topics**

- Syslog and Centralized Logging (correlating configuration-change events with authentication records)
- Alarm Management for Network Events (handling configuration-drift alerts without adding to alarm fatigue)
- Security Auditing and Penetration Testing in ICS Environments (Management of Change process integration)
- Regulatory Compliance (NERC CIP, NIS2, Cyber Resilience Act) — CIP-010 configuration change management requirements
- LLDP and Topology Discovery (reconciling configuration inventory against physical topology)
- PLC/RTU program version control and engineering software backup practices