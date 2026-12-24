## Network Automation and Infrastructure as Code in OT


### Overview

Network Automation and Infrastructure as Code (IaC) apply software-engineering practices — version-controlled definitions, automated validation, and programmatic deployment — to network device configuration and management. In IT networking, these practices are well established; in OT/ICS networks, their adoption is more cautious and selective, shaped by the same availability-first priorities, legacy device constraints, and change-control rigor that have run throughout this chapter, but the underlying principles offer substantial value when adapted carefully to industrial constraints.

### Core Concepts

**Key Points**

- **Infrastructure as Code**: Representing network device configuration as version-controlled text files (rather than manually configured, undocumented device state), enabling the same change history, review, and rollback discipline used in software development.
- **Network automation**: Programmatic execution of configuration changes, validation checks, or data collection across multiple devices — ranging from simple scripted tasks to full orchestration platforms that manage configuration drift and enforce desired state continuously.
- **Declarative vs. imperative approaches**: Declarative IaC defines the *desired end state* (e.g., "this interface should be in VLAN 10") and lets the automation tooling determine how to achieve it; imperative automation defines the *specific steps* to execute (e.g., "run this exact CLI command sequence") — declarative approaches are generally preferred for their idempotency (running the same definition repeatedly produces the same result without unintended side effects).
- **Idempotency**: A property where applying the same automation repeatedly produces the same end state without cumulative side effects — a critical safety property in OT, since a non-idempotent script re-run during troubleshooting could otherwise compound unintended changes on a live production network.

### Why OT Adoption Differs from IT

```mermaid
flowchart TD
    A[IT Network Automation] -->|High change velocity, frequent CI/CD-style deployment| B[Rapid, automated rollout common]
    C[OT Network Automation] -->|Availability-first, scheduled maintenance windows| D[Automation primarily for validation and controlled deployment, not continuous auto-remediation]
    E[Legacy Device Constraints] --> C
    F[Safety-Critical Change Review] --> C
```

- **Change velocity mismatch**: IT networks often tolerate frequent, automated configuration pushes as part of continuous deployment pipelines; OT networks, bound by the maintenance-window discipline established under Configuration Management and Backup and Firmware Lifecycle Management for Network Devices, typically restrict automated deployment to pre-approved windows rather than continuous auto-remediation.
- **Legacy device API gaps**: As noted under Configuration Management and Backup, many older industrial switches and gateways lack a scriptable API or structured data model (e.g., NETCONF/YANG), limiting automation to screen-scraping CLI output or manual processes for a meaningful portion of a typical ICS device fleet.
- **Heightened consequence of automation errors**: A flawed automated change pushed simultaneously to many IT switches is disruptive; the same error pushed to many OT switches on control-critical paths carries process-safety implications, making staged, carefully validated rollout essential rather than optional.
- **Human-in-the-loop requirement**: Most mature OT automation practices retain a mandatory human approval gate before changes reach production devices, even when the change itself was generated and validated automatically — contrasting with fully autonomous CI/CD deployment common in IT.

### Automation Use Cases Well-Suited to OT

**Key Points**

- **Configuration drift detection and validation (read-only)**: Automatically comparing live device state against a version-controlled golden configuration, as introduced under Configuration Management and Backup, is one of the lowest-risk and highest-value automation use cases — it reads device state without pushing changes, immediately flagging unauthorized or undocumented drift.
- **Pre-deployment validation/linting**: Automated syntax and policy checking of a proposed configuration change (e.g., confirming a firewall rule change doesn't violate a documented segmentation policy) before it's ever applied to a live device, catching errors during review rather than after deployment.
- **Bulk data collection**: Automated SNMP polling, configuration backup scheduling, and firmware inventory reconciliation (covered under SNMP Versions, MIBs, and Traps, Configuration Management and Backup, and Firmware Lifecycle Management for Network Devices) are themselves forms of automation already widely adopted in OT monitoring, even where configuration *push* automation remains more cautious.
- **Staged, approved deployment**: Automating the *execution* of a change that has already passed manual review and change-control approval — reducing human error during manual CLI entry across multiple devices, while the approval decision itself remains a human judgment.
- **Standardized golden templates**: Automatically generating device configurations from a validated, version-controlled template library ensures new device deployments (e.g., commissioning a new switch for an expansion) start from a consistent, hardened baseline rather than ad hoc manual configuration.

### A Representative OT-Adapted Workflow

```mermaid
flowchart TD
    A[Engineer proposes config change in version control] --> B[Automated lint/policy validation]
    B --> C{Passes Validation?}
    C -->|No| A
    C -->|Yes| D[Peer review / change-control approval]
    D --> E[Deployment scheduled for maintenance window]
    E --> F[Automated staged deployment - lab/canary device first]
    F --> G{Canary Successful?}
    G -->|No| H[Halt rollout, investigate]
    G -->|Yes| I[Automated rollout to remaining devices in window]
    I --> J[Automated post-deployment verification]
    J --> K[Configuration repository updated as new baseline]
```

- **Version control as the source of truth**: Device configurations are maintained in a version-control system (e.g., Git), with every change tracked, attributed, and reviewable — directly extending the audit-trail value already established for configuration management generally.
- **Canary/staged rollout**: Applying a validated change to a single representative device (or a non-critical device) first, confirming successful operation, before extending to the full device population — reducing the blast radius of an unexpected issue.
- **Automated rollback on failure**: Where device capability allows, automation can be configured to detect a failed post-deployment verification and automatically revert to the prior configuration backup, minimizing the duration of any disruption.

### Risks and Mitigations Specific to OT Automation

| Risk | Mitigation |
| --- | --- |
| Automation script error affecting many devices simultaneously | Staged/canary rollout; limit batch size per maintenance window |
| Automation bypassing change-control approval | Enforce mandatory human approval gate before any production deployment step |
| Legacy devices incompatible with modern automation tooling | Hybrid approach: automate what's supported, retain manual documented process for legacy gaps |
| Credential/secrets management for automation tooling | Centralized secrets management rather than hardcoded credentials in scripts/playbooks |
| Automation platform itself becoming a single point of compromise | Apply the same hardening, access control, and monitoring to the automation platform as to any other privileged management system |
| Loss of institutional knowledge if automation is opaque | Maintain clear documentation of what automation does and why, avoiding "black box" scripts that only the original author understands |

[Unverified] Specific commercial and open-source automation platforms (e.g., configuration management tools adapted for network use, vendor-specific OT automation suites) vary considerably in their OT/ICS device support and vendor integration maturity; platform selection should be validated through a proof-of-concept against the organization's actual device fleet rather than assumed from general-purpose IT automation tooling capability alone.

### Automation Platform's Role Relative to Other Chapter Topics

**Key Points**

- **Feeds and is fed by configuration management**: Automation tooling typically operates directly on top of the configuration repository and backup/version history discussed under Configuration Management and Backup — automation is the execution mechanism, while configuration management is the record-keeping and recovery mechanism.
- **Supports firmware lifecycle consistency**: Automated validation can confirm that firmware versions remain consistent with the approved inventory baseline (per Firmware Lifecycle Management for Network Devices) across the fleet, flagging devices that have drifted from the expected version.
- **Reduces alarm-triggering human error**: Because manual, repetitive CLI configuration across many devices is a known source of typographical and consistency errors, automation can reduce a category of self-inflicted incidents that would otherwise generate alarms under the practices described in Alarm Management for Network Events.

### Worked Example: Automating Configuration Drift Detection Without Push Automation

**Example**

A plant begins its OT automation journey conservatively, starting with read-only drift detection before considering any automated push capability:

1. **Initial scope**: An automation script, scheduled to run nightly, connects to all Level 2/3 switches (where API/SSH access is available), retrieves current running configuration, and compares it against the version-controlled golden baseline in the configuration repository.
2. **Validation-only deployment**: The script makes no changes to any device — it only reads and reports, aligning with the lowest-risk use case identified above and avoiding the change-control complexity of push automation during initial adoption.
3. **Output**: Detected drift is logged and routed through the same alerting pipeline used for other configuration-drift alarms (per Configuration Management and Backup), giving the team early operational experience with automation tooling and its reliability before considering any expansion into automated change deployment.
4. **Phased expansion**: After several months of successful drift-detection operation building institutional trust and tooling familiarity, the team begins piloting automated *deployment* of pre-approved, low-risk changes (e.g., standardized SNMP community string rotation) under the staged canary-rollout model, rather than attempting full push automation from the outset.

### Conclusion

Network Automation and Infrastructure as Code bring meaningful efficiency and consistency benefits to OT network management, but their adoption in industrial environments is appropriately more conservative than in general IT practice — prioritizing read-only validation and drift detection, staged/canary deployment, and mandatory human approval gates over the continuous, fully autonomous deployment models common in IT CI/CD pipelines. Approached incrementally and layered on top of the configuration management, firmware lifecycle, and change-control disciplines established earlier in this chapter, automation can reduce manual error and improve consistency without compromising the availability-first priorities that govern ICS network operations.

**Next Steps / Related Topics**

- Configuration Management and Backup (the foundation automation tooling builds upon)
- Firmware Lifecycle Management for Network Devices (automated firmware inventory validation)
- Alarm Management for Network Events (routing automated drift-detection findings appropriately)
- Security Auditing and Penetration Testing in ICS Environments (Management of Change process integration for automated deployments)
- NETCONF/YANG and structured device data models as a foundation for modern network automation
- Secrets management and access control for network automation platforms