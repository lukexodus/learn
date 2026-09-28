## Incident Response Planning for Control Systems


### Overview

Incident Response (IR) planning for Industrial Control Systems adapts general cybersecurity incident response practices to environments where safety, physical process continuity, and human life may be directly affected by both the incident and the response actions taken. Unlike IT incident response, where isolating or shutting down a compromised host is usually low-risk, isolating or shutting down a PLC controlling a physical process can itself create a hazardous condition — making ICS IR planning fundamentally a cross-disciplinary exercise between cybersecurity, process engineering, and safety teams.

### Why ICS Incident Response Differs from IT Incident Response

**Key Points**

- **Containment risk**: Disconnecting a compromised PLC may leave a process in an unsafe or uncontrolled state (e.g., a valve left open, a motor left running) if not done in coordination with process safety procedures.
- **Forensic evidence volatility**: PLC memory (program, retentive data) can be volatile or overwritten on power cycle; forensic imaging must often occur before any remediation action that could erase evidence.
- **Extended recovery timelines**: Restoring a physical process to safe, validated operation after an incident can take substantially longer than restoring an IT service, due to physical equipment checks, safety re-certification, and phased restart procedures.
- **Regulatory and safety reporting overlap**: An ICS incident may simultaneously trigger cybersecurity incident reporting obligations and process safety/regulatory reporting requirements (e.g., environmental, occupational safety, or sector-specific regulators), depending on jurisdiction and industry.
- **Cross-disciplinary response team**: Effective ICS IR requires participation from control engineers and process safety personnel alongside the cybersecurity incident response team, since only they can assess safe containment actions for a specific process.

### ICS Incident Response Lifecycle

Building on the general NIST SP 800-61 incident response lifecycle, adapted for ICS-specific considerations:

#### 1. Preparation

- Maintain an up-to-date OT asset inventory (PLC models, firmware versions, network topology, safety-critical functions).
- Develop ICS-specific playbooks covering scenarios such as: unauthorized PLC program change, ransomware on an engineering workstation, HMI/SCADA loss of view, and safety system anomaly.
- Establish pre-approved safe-state procedures per process unit, defining what containment actions are safe to take without further process-engineering sign-off (and which require engineering approval before execution).
- Conduct joint tabletop exercises with both cybersecurity and operations/process safety personnel.
- Pre-stage forensic tools compatible with the specific PLC platforms in use (vendor-specific diagnostic/upload tools, protocol analyzers for Modbus/S7comm/EtherNet-IP).

#### 2. Detection and Analysis

- Sources of detection: OT-specific intrusion detection systems, anomaly-based monitoring (unexpected mode changes, unauthorized program uploads, abnormal communication patterns), HMI alarms, and operator-reported anomalous process behavior.
- Analysis priorities: determine whether the anomaly is a safety-relevant physical condition, a cybersecurity event, or both — misclassification in either direction can lead to inappropriate response (e.g., treating a genuine equipment fault as an attack, or vice versa).
- Timeline reconstruction using available logs: PLC event logs (where supported), engineering software audit logs, network traffic captures, and historian data correlated against known-good baselines.

#### 3. Containment

- **Key Points**
  - Containment decisions must be evaluated jointly against cybersecurity risk and process safety risk before execution.
  - Preferred containment approaches, in order of typical preference where feasible: network-layer isolation (blocking the conduit/firewall path) rather than powering down the PLC directly, since network isolation can stop further unauthorized commands while preserving the PLC's current safe operating state.
  - If direct PLC isolation is required, coordinate with operations to first bring the controlled process to a safe state through normal operational procedures (not by an abrupt disconnect).
  - Isolate the identified point of compromise (e.g., a specific engineering workstation) from both the OT and IT networks to prevent further lateral movement while preserving forensic state where possible.

#### 4. Eradication and Recovery

- Verify and restore PLC program integrity from a known-good, cryptographically verified or independently validated backup — never assume the currently running program is trustworthy after a confirmed compromise.
- Reset all credentials with known or suspected exposure (engineering software accounts, HMI accounts, remote access credentials, and any directory-service accounts tied to FactoryTalk Security/AD or equivalent integrations).
- Apply any relevant firmware/software patches identified as part of root-cause remediation, following the offline validation process from standard firmware and patch management practice before deployment to production.
- Phased restart of the physical process, with heightened monitoring, following the facility's normal startup procedures and any additional safety checks warranted by the incident.

#### 5. Post-Incident Activity

- Root-cause analysis distinguishing initial access vector, lateral movement path, and final impact on the control system.
- Update asset inventory, network diagrams, and IEC 62443 zone/conduit documentation if the incident reveals gaps in segmentation.
- Revise playbooks and safe-state procedures based on lessons learned.
- Fulfill regulatory/legal reporting obligations applicable to the sector and jurisdiction.

### Forensic Considerations Specific to PLCs

| Consideration | Detail |
| --- | --- |
| Memory volatility | Some PLC memory areas (non-retentive) reset on power cycle; capture state before any power action if forensically relevant |
| Program upload vs. online monitoring | Uploading the current program from the PLC for comparison against the last known-good baseline can reveal unauthorized logic changes |
| Vendor tool dependency | Diagnostic and forensic data extraction often requires vendor-specific engineering software rather than generic forensic toolkits |
| Chain of custody | Extracted program files, logs, and network captures should follow documented chain-of-custody procedures if legal or regulatory action is anticipated |
| Limited native logging | Many PLCs have minimal built-in event logging; network-level packet captures and historian data often provide more complete forensic timelines than the device itself |

### ICS Incident Response Flow

```mermaid
flowchart TD
    A["Anomaly Detected: IDS alert, HMI alarm, operator report"] --> B["Joint Triage: Cybersecurity + Process Safety + Engineering"]
    B --> C{"Confirmed Security Incident?"}
    C -- No --> D["Handle as equipment/process fault"]
    C -- Yes --> E{"Immediate Safety Risk?"}
    E -- Yes --> F["Execute pre-approved safe-state procedure"]
    E -- No --> G["Network-layer containment: isolate conduit/firewall path"]
    F --> G
    G --> H["Forensic capture: PLC program upload, network captures, logs"]
    H --> I["Eradication: restore verified program, rotate credentials, patch"]
    I --> J["Phased, monitored process restart"]
    J --> K["Post-incident review and playbook update"]
```

### Roles and Responsibilities Matrix (Example)

| Role | Responsibility During Incident |
| --- | --- |
| Control/Process Engineer | Determines safe containment actions, validates restored program logic, oversees phased restart |
| Cybersecurity Incident Responder | Leads technical investigation, network containment, forensic evidence collection |
| Plant/Site Operations Manager | Authorizes production impact decisions, coordinates with regulatory reporting |
| Safety Officer | Assesses safety-relevant impact, ensures safety-system integrity before restart |
| IT/OT Network Team | Executes network-layer isolation, provides network telemetry and firewall log data |
| Legal/Compliance | Manages regulatory notification obligations and evidence handling requirements |

### Common Pitfalls

- **Key Points**
  - Running IT-only incident response playbooks against an OT incident without process safety input, risking an unsafe containment action.
  - Powering down a PLC as a first containment step without first bringing the process to a safe state through proper operational procedure.
  - Failing to capture the current PLC program for forensic comparison before restoring from backup, losing evidence of the unauthorized change.
  - Treating the incident as resolved once the process is restarted, without completing root-cause analysis and playbook updates.
  - Lack of pre-established, pre-approved safe-state procedures, causing delay and ad hoc decision-making during an actual incident.
  - No joint tabletop exercises conducted in advance, leaving cybersecurity and operations teams unfamiliar with each other's constraints and terminology during a real event.

### Related Topics

- Common ICS Vulnerabilities and Attack Vectors
- IEC 62443 Overview
- Firmware and Patch Management
- Access Control and Authentication for PLCs
- Safety Instrumented Systems and IEC 61511
- OT Asset Inventory and Configuration Management
- Protocol-Aware Intrusion Detection Systems for OT