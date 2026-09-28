## Firmware and Patch Management


### Overview

Firmware and patch management addresses how updates to a PLC's operating firmware, embedded control software, and associated engineering/runtime environments are validated, deployed, and tracked without disrupting availability of a live industrial process. Unlike IT systems, where patching is frequent and largely automated, ICS environments prioritize availability and safety over currency, producing a fundamentally different patching lifecycle governed by change control, offline validation, and extended vendor support windows.

### Why PLC Patch Management Differs from IT Patch Management

**Key Points**

- **Availability over confidentiality**: A control loop halted for a security patch can be more damaging (production loss, safety hazard) than the vulnerability it fixes.
- **Long deployment lifecycles**: PLCs commonly remain in service 15-25 years, often running firmware versions no longer receiving vendor updates.
- **Validation overhead**: A firmware update can alter scan-cycle timing, instruction behavior, or I/O mapping, requiring re-validation of the entire control application before deployment to a live line.
- **Vendor-specific release cadence**: Unlike OS vendors with monthly patch cycles, ICS vendors (Siemens, Rockwell, Schneider Electric, ABB, Mitsubishi) release firmware updates irregularly, often bundled with new hardware revisions or in response to disclosed CVEs.
- **No universal auto-update mechanism**: Nearly all PLC firmware updates require a deliberate, often manual, process involving engineering software and a maintenance window.

### Firmware Update Lifecycle

#### 1. Monitoring for Advisories

Sources for tracking applicable vulnerabilities and updates:

- CISA ICS-CERT advisories (advisories specific to vendor/product line).
- Vendor security bulletins (e.g., Siemens ProductCERT, Rockwell Automation PSIRT, Schneider Electric CPCERT).
- CVE databases cross-referenced against the specific CPU model, order number, and firmware version in the asset inventory.

#### 2. Asset Inventory and Applicability Assessment

- Maintain a firmware/version inventory per device (CPU order number, firmware version, installed technology/communication modules).
- Determine whether an advisory applies to the exact hardware revision in use—vendors often scope CVEs to specific order numbers or firmware version ranges.

#### 3. Offline Validation in a Test Environment

- Apply the candidate firmware to a non-production PLC (ideally identical hardware) loaded with a copy of the production program.
- Validate: scan cycle time, retention of retentive memory/data blocks across the update, I/O module compatibility, and communication driver behavior (especially for third-party SCADA/HMI polling).
- [Unverified] Some firmware updates on modular PLCs (e.g., Rockwell ControlLogix, Siemens S7-1500) support rolling updates to redundant CPU pairs with bumpless transfer; exact support depends on the redundancy module and firmware version pairing—consult vendor compatibility matrices before assuming zero-downtime capability.

#### 4. Change Control and Scheduled Maintenance Window

- Formal change request documenting: reason for update, rollback plan, tested firmware version, affected safety functions (if any), and required downtime.
- Backup of current firmware image and full program (including safety application, if present) before applying the update.

#### 5. Deployment

- Firmware is typically pushed via the vendor engineering software (TIA Portal, Studio 5000, Unity/EcoStruxure Control Expert, GX Works) over the engineering network, not over the internet directly to the device.
- Some platforms support firmware update via removable media (SD card, CompactFlash) for air-gapped environments.

#### 6. Post-Update Verification

- Confirm reported firmware version matches intended target.
- Run functional test cases against known process behavior.
- Re-validate any safety-rated logic against its certified configuration if the CPU is safety-capable.

### Patch Management for the Broader ICS Stack

Firmware is only one layer; comprehensive patch management also covers:

| Layer | Examples | Typical Patch Cadence |
| --- | --- | --- |
| PLC firmware | CPU OS, communication processor firmware | Irregular, vendor-driven |
| Engineering software | TIA Portal, Studio 5000, RSLogix | Periodic version releases |
| HMI/SCADA runtime | WinCC, FactoryTalk View, Ignition | More frequent, IT-adjacent cadence |
| Underlying OS (for PC-based HMI/SCADA) | Windows Server/IoT editions | Monthly, but often delayed in ICS due to validation needs |
| Network infrastructure | Managed industrial switches, firewalls | Vendor-driven, security-advisory-triggered |

### Compensating Controls When Patching Is Not Feasible

Because immediate patching is frequently impractical (end-of-life hardware, certification constraints, lack of maintenance window), compensating controls reduce exposure:

- **Network segmentation and protocol filtering** to prevent exploit traffic from reaching an unpatched device (see access control/DMZ practices).
- **Virtual patching** via an industrial IPS that detects and blocks known exploit signatures at the network layer without touching the device.
- **Increased monitoring** (anomaly detection, unexpected mode changes, unauthorized program uploads) as a detective control substituting for the unavailable preventive fix.
- **Physical/logical isolation** of the specific vulnerable device pending a scheduled shutdown window.

### Example: Firmware Update Change-Control Record (Template)

```plaintext
Change Request ID: CR-2026-0143
Asset: PLC-LINE3-CPU01 (Siemens S7-1516F-3 PN/DP)
Current Firmware: V2.8.3
Target Firmware: V2.9.2
Reason: Mitigates CVE-2026-XXXX (S7comm-plus session handling)
Safety-rated CPU: Yes — F-application re-validation required
Rollback Plan: Restore firmware V2.8.3 image + program backup taken [timestamp]
Test Environment Result: Pass — scan cycle delta +0.2ms, no I/O mapping changes
Scheduled Window: [date/time], estimated downtime 25 minutes
Approved By: [role/signature]
```

### Firmware Update Decision Flow

```mermaid
flowchart TD
    A["Security advisory or firmware release published"] --> B{"Applies to asset inventory?"}
    B -- No --> Z["Log as reviewed, no action"]
    B -- Yes --> C{"Update available and vendor-supported?"}
    C -- No --> D["Apply compensating controls: segmentation, virtual patching, monitoring"]
    C -- Yes --> E["Deploy to offline test environment with production program copy"]
    E --> F{"Validation passes: timing, I/O, comms, safety logic?"}
    F -- No --> D
    F -- Yes --> G["Schedule maintenance window + change control approval"]
    G --> H["Backup current firmware and program"]
    H --> I["Deploy firmware update"]
    I --> J["Post-update functional verification"]
    J --> K["Update asset inventory record"]
```

### Common Pitfalls

- **Key Points**
  - Treating firmware updates like IT patches and deploying directly to production without offline validation.
  - Failing to back up retentive data blocks before an update that could reset memory retention behavior.
  - Overlooking communication module firmware (separate from CPU firmware) that also requires versioned tracking.
  - Assuming redundant/hot-standby architectures always support bumpless firmware updates without confirming the specific compatibility matrix.
  - Not re-certifying safety application logic after a firmware update on a safety-rated CPU, when the vendor's safety manual requires re-validation.
  - No formal end-of-life tracking, leaving devices running firmware with known unpatched vulnerabilities and no vendor remediation path.

### Related Topics

- Access Control and Authentication for PLCs
- ICS Vulnerability Disclosure and CVE Scoring (CVSS for OT)
- Industrial Intrusion Detection and Virtual Patching
- Safety Instrumented System (SIS) Re-Validation Procedures
- Asset Inventory and OT Configuration Management
- Redundant PLC Architectures and Bumpless Failover
- End-of-Life (EOL) Hardware Risk Management in ICS