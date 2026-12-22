## PLC Hardening and Access Control


### Overview

A **Programmable Logic Controller (PLC)** is a ruggedized industrial computer that reads inputs, executes user-written control logic in a deterministic scan cycle, and drives outputs that move physical equipment. **Hardening** is the process of reducing a device's attack surface and strengthening its configuration so that it resists misuse. **Access control** is the set of mechanisms that decide who or what may view, change, or command the device, and under which conditions.

PLC security is different from server security in several ways:

- Controllers run **for 15 to 30 years** and are updated rarely and only in planned outages.
- Many industrial protocols were designed for isolated networks and have **no native authentication or encryption**.
- A configuration change can immediately alter a physical process, so **integrity and availability outrank confidentiality**.
- Security features available vary widely among vendors, models, and firmware versions. Always confirm a feature in the product documentation before relying on it, and test changes on a spare or lab unit, because enabling a security feature can interrupt existing communications.

PLC hardening sits inside a defense-in-depth strategy. The controller is the innermost digital layer: network segmentation, workstation protection, and physical security reduce exposure, while PLC hardening ensures that a failure of those layers does not hand an attacker unrestricted control.

**Key Points**

- Treat every path to the controller (network, engineering software, removable media, serial port, front panel) as an attack path that needs its own control.
- The most impactful actions are usually: keep the physical mode switch in RUN, remove default credentials, disable unused services, restrict who can reach the controller, and detect unapproved logic changes.
- Authentication on the controller must not make local safe operation depend on a remote server that may be unreachable.
- Logic-level protections and password-protected project files are supplementary. They do not replace network controls or hardwired safety protections.

### Threat Model for a PLC

| Threat | Description | Typical enabling weakness |
| --- | --- | --- |
| Unauthorized logic download | Attacker or malware replaces or alters control logic | Controller in programming mode, no download authentication, flat network |
| Malicious start/stop or mode change | A remote command stops the CPU or changes operating mode | Unauthenticated protocol commands |
| Write-command injection | Setpoints, outputs, or registers are written directly | No protocol authentication, no network allow-list |
| Credential attack | Guessing, reuse, or theft of controller or engineering credentials | Default or shared passwords, no lockout, weak authenticator |
| Service exploitation | Vulnerability in an embedded web server, FTP, or discovery service | Unused services left enabled, unpatched firmware |
| Firmware tampering | Malicious or unauthorized firmware loaded | No firmware signature check, uncontrolled update tools |
| Engineering workstation compromise | The tool that holds project files and credentials is subverted | Unhardened workstation, internet access, shared accounts |
| Project file tampering | Logic is altered in storage before deployment | Uncontrolled file shares, no hash or version control |
| Denial of service | Malformed traffic or excessive connections exhaust the controller | Connection limits not enforced, flat network, no rate limiting |
| Physical access | Direct use of the programming port, SD card, or keyswitch | Unlocked panels, exposed ports |
| Supply chain and decommissioning | Compromised components or residual data on retired devices | No provenance checks, no wipe procedure |

### Standards Mapping

| Source | Relevant content (examples) |
| --- | --- |
| **NIST SP 800-82 Rev. 3** | OT security guidance and the OT overlay for SP 800-53 Rev. 5 |
| **NIST SP 800-53 Rev. 5** | AC (access control), IA (identification and authentication), CM (configuration management, including CM-5 access restrictions for change and CM-7 least functionality), SI (integrity, including SI-7), AU (audit), PE (physical), CP (contingency, including CP-9 backup) |
| **ISA/IEC 62443-4-2** | Technical security requirements for components. Representative requirements include human user identification and authentication (CR 1.1), account management (CR 1.3), authenticator management (CR 1.5), password strength (CR 1.7), authorization enforcement (CR 2.1), auditable events (CR 2.8), communication integrity (CR 3.1), software and information integrity (CR 3.4), control system backup (CR 7.3), and least functionality (CR 7.7) |
| **ISA/IEC 62443-4-1** | Secure product development lifecycle, which informs vendor evaluation |
| **ISA/IEC 62443-3-3** | System-level requirements, including use control and restricted data flow |

Control identifiers are examples. Whether a given PLC can satisfy a requirement depends on the product, and compensating controls are used where it cannot.

### Layered Access Path to a PLC

The diagram shows a defensible access path for an engineer or vendor who needs to change logic. Each gate is a separate control, so no single failure grants full access.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 910 260" width="910" height="260" role="img" aria-label="Layered access path to a PLC">
<title>Layered Access Path to a PLC (svg_diagram)</title>
<text x="20" y="24" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Layered Access Path to a PLC (svg_diagram)</text>
<rect x="20" y="50" width="104" height="80" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="72" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Engineer or</text>
<text x="72" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">vendor</text>
<text x="72" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">named account</text>
<rect x="148" y="50" width="104" height="80" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="200" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Gate 1</text>
<text x="200" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">IDMZ gateway</text>
<text x="200" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">MFA, approval</text>
<rect x="276" y="50" width="104" height="80" rx="6" fill="#bbf7d0" stroke="#166534" stroke-width="1.5" />
<text x="328" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Gate 2</text>
<text x="328" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Hardened EWS</text>
<text x="328" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Allowlisting</text>
<rect x="404" y="50" width="104" height="80" rx="6" fill="#fed7aa" stroke="#9a3412" stroke-width="1.5" />
<text x="456" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Gate 3</text>
<text x="456" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cell firewall</text>
<text x="456" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Per-device rule</text>
<rect x="532" y="50" width="104" height="80" rx="6" fill="#fecaca" stroke="#991b1b" stroke-width="1.5" />
<text x="584" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Gate 4</text>
<text x="584" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC login</text>
<text x="584" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Role-based access</text>
<rect x="660" y="50" width="104" height="80" rx="6" fill="#f5f3ff" stroke="#6d28d9" stroke-width="1.5" />
<text x="712" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Gate 5</text>
<text x="712" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Keyswitch mode</text>
<text x="712" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">RUN blocks writes</text>
<rect x="788" y="50" width="104" height="80" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="840" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Protected</text>
<text x="840" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC logic</text>
<text x="840" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">and I/O</text>
<line x1="124" y1="90" x2="146" y2="90" stroke="#111111" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="252" y1="90" x2="274" y2="90" stroke="#111111" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="380" y1="90" x2="402" y2="90" stroke="#111111" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="508" y1="90" x2="530" y2="90" stroke="#111111" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="636" y1="90" x2="658" y2="90" stroke="#111111" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="764" y1="90" x2="786" y2="90" stroke="#111111" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="72" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">PS-3, AT-3</text>
<text x="200" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">AC-17, IA-2</text>
<text x="328" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">CM-7, SI-3</text>
<text x="456" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">SC-7, AC-4</text>
<text x="584" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">AC-3, AC-6, IA-5</text>
<text x="712" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">PE-3, CM-5</text>
<text x="840" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">SI-7, CP-9</text>
<text x="20" y="196" font-family="Arial, sans-serif" font-size="11" fill="#111111">Every gate emits logs (AU-2, AU-12) to a central collector. Controller authentication must not depend only on a remote server for local operation.</text>
<text x="20" y="214" font-family="Arial, sans-serif" font-size="11" fill="#111111">Control identifiers are NIST SP 800-53 Rev. 5 examples. Apply each to the extent the product supports it, and compensate elsewhere when it does not.</text>
<text x="20" y="232" font-family="Arial, sans-serif" font-size="11" fill="#111111">EWS = engineering workstation. IDMZ = industrial demilitarized zone. MFA = multi-factor authentication.</text>
</svg>

### Hardening Domains

#### 1. Physical Protection and the Mode Switch

- **Mode switch.** Many PLCs have a physical keyswitch or equivalent state selector. Names vary by vendor, but the typical modes are RUN (logic executes and program changes are locked), PROGRAM/STOP (logic can be changed or the CPU is halted), and a remote-enabled mode in which network commands may change the controller state. Keep controllers in the most restrictive mode (usually RUN) during normal operation, remove the key, and control key custody.
- **Enclosures.** Use locked panels or cabinets, tamper seals, and tamper switches wired to alarms.
- **Ports and media.** Block or cover USB, serial, and memory-card slots. Disable unused front-panel features where supported.
- **Physical access records.** Log cabinet access (badge, key log) so that a mode change or logic download can be correlated with a physical visit.
- **Field devices.** Remote I/O and field-mounted controllers outside secured rooms need extra protection, such as locked enclosures and monitoring for link loss.

#### 2. Identity, Authentication, and Authorization

**Account and credential practices**

- Replace all default credentials during commissioning. Unique credentials per device are preferable where the platform supports user accounts. Where only a shared password is supported, rotate it on staff or vendor changes and store it in a controlled vault.
- Use **named accounts** for engineers and vendors on engineering software, so changes are attributable.
- Enforce **least privilege** with separate access levels for monitoring, operation, engineering, and security administration.
- Provide a **documented break-glass procedure** for emergencies, with credentials sealed and every use reviewed.
- Ensure authentication on the controller **degrades safely**: if a directory server or authentication service is unreachable, local operation of safety-relevant functions must not be blocked. Use local fallback accounts with strong controls rather than remote-only authentication.
- Treat "know-how protection" or block password protection in engineering software as **intellectual property protection**, not as a strong security boundary. Determined attackers can sometimes bypass such features.

**Authenticator strength.** For a randomly chosen secret of length $L$ drawn from an alphabet of size $|A|$, the number of possibilities is $N = |A|^L$ and its entropy in bits is:

$$H = L \log_2 |A|$$

The expected time for an exhaustive guessing attack at $R$ guesses per second is:

$$T_{\text{expected}} = \frac{N}{2R}$$

For an 8-character secret from 62 alphanumeric characters, $H \approx 47.6$ bits, $N \approx 2.18 \times 10^{14}$, and at $R = 1000$ guesses per second $T_{\text{expected}} \approx 1.09 \times 10^{11}$ seconds, roughly 3,500 years. A 4-digit numeric PIN has $N = 10^4$ and falls in about $5$ seconds at the same rate. [Inference] Real attacks use dictionaries, leaked passwords, and credential reuse rather than uniform random guessing, so length, uniqueness, and lockout or rate-limiting matter more than this idealized figure.

**Example role-based access matrix** (adapt to the organization and to what each product supports)

| Capability | Operator | Maintenance technician | Control engineer | Vendor support | Security auditor | Safety engineer |
| --- | --- | --- | --- | --- | --- | --- |
| View process data and alarms | Yes | Yes | Yes | Limited | Yes | Yes |
| Acknowledge alarms | Yes | Yes | Yes | No | No | Yes |
| Change setpoints within approved limits | Yes | Limited | Yes | No | No | No |
| Force I/O | No | Limited (approved procedure) | Limited (approved procedure) | No | No | No |
| Change operating mode (RUN/STOP) | No | Limited | Yes | No | No | No |
| Download or modify logic | No | No | Yes (change window) | Limited (supervised, time-bound) | No | Safety logic only |
| Update firmware | No | No | Yes (approved procedure) | Limited (supervised) | No | Safety firmware only |
| Change security settings and credentials | No | No | Limited | No | Read-only review | No |
| Read logs and diagnostics | Limited | Yes | Yes | Limited | Yes | Yes |

Forcing I/O overrides logic and can defeat interlocks, so restrict and log it carefully.

**Local gating at the logic level.** A controller program can enforce a second factor for particularly consequential commands, such as a two-step "arm then execute" sequence with a time window. This is a supplementary layer. The commands still originate from the network, so a compromised network path can try to replay both steps, and hardwired protections must remain in place.

```iecst
FUNCTION_BLOCK FB_CriticalCommandGate
VAR_INPUT
    bArmRequest    : BOOL;       // HMI: operator arms the command
    bExecRequest   : BOOL;       // HMI: operator confirms execution
    bRemoteAllowed : BOOL;       // site-authorized remote operation mode
    bPermissivesOK : BOOL;       // process permissives satisfied
    tArmWindow     : TIME := T#10S;
END_VAR
VAR_OUTPUT
    bCommand       : BOOL;       // one-scan pulse to the control logic
    bRejected      : BOOL;       // one-scan pulse for alarm and event logging
    bArmed         : BOOL;
END_VAR
VAR
    fbArmTimer     : TON;
    fbArmEdge      : R_TRIG;
    fbExecEdge     : R_TRIG;
END_VAR

fbArmEdge(CLK := bArmRequest);
fbExecEdge(CLK := bExecRequest);
bCommand  := FALSE;
bRejected := FALSE;

IF fbArmEdge.Q THEN
    IF bRemoteAllowed AND bPermissivesOK THEN
        bArmed := TRUE;
    ELSE
        bRejected := TRUE;
    END_IF;
END_IF;

fbArmTimer(IN := bArmed, PT := tArmWindow);

IF fbExecEdge.Q THEN
    IF bArmed AND NOT fbArmTimer.Q AND bRemoteAllowed AND bPermissivesOK THEN
        bCommand := TRUE;
    ELSE
        bRejected := TRUE;
    END_IF;
    bArmed := FALSE;
END_IF;

IF fbArmTimer.Q THEN
    bArmed := FALSE;             // arm window expired
END_IF;
END_FUNCTION_BLOCK
```

**Output (behavior, illustrative)**

| Sequence | Result |
| --- | --- |
| Arm, then Execute within 10 s, remote allowed, permissives true | `bCommand` pulses once |
| Execute without Arm | `bRejected` pulses, no command |
| Arm, wait 12 s, Execute | Arm window expired, `bRejected` pulses |
| Arm while remote mode not allowed | `bRejected` pulses, not armed |

#### 3. Communications and Services

**Disable or restrict what is not needed.** Each enabled service is attack surface.

| Service or feature | Hardening guidance |
| --- | --- |
| Embedded web server | Disable if unused; if needed, use HTTPS with a valid certificate, strong authentication, and a restricted source list |
| FTP, TFTP, Telnet | Disable; use encrypted alternatives where file transfer or remote shell is truly required |
| SNMP v1 and v2c | Disable or replace with SNMPv3 with authentication and encryption |
| Discovery and diagnostic protocols | Disable on interfaces where they are not needed; limit to engineering segments otherwise |
| Remote engineering access over the network | Restrict to specific engineering workstations through firewall rules and any controller-level peer allow-list |
| Unused communication modules and ports | Disable or physically remove; shut unused switch ports |
| Time synchronization | Use a trusted internal time source; restrict who may serve time |
| Vendor cloud or remote-support features | Disable unless required and approved; treat any enabled feature as a formal conduit |

**Where the controller supports a peer allow-list or IP access control list**, enable it and list only required HMI, engineering, and peer controller addresses. This is a controller-side layer behind the network firewall. Source addresses can be spoofed on a local segment, so it complements network segmentation rather than replacing it.

**Protocol security options**

| Protocol | Native protection | Hardening approach |
| --- | --- | --- |
| Modbus/TCP | None (no authentication or encryption) | Compensate with segmentation, firewall allow-lists, and, where available, protocol-aware filtering of write function codes |
| EtherNet/IP (CIP) | CIP Security (TLS/DTLS, certificates, authorization) on supporting products | Enable where supported; otherwise restrict by network controls |
| OPC UA | Security policies, signing, encryption, application and user authentication | Use SignAndEncrypt, manage certificates, disable anonymous access and the "None" security mode |
| DNP3 | Secure Authentication (IEEE 1815 mechanisms) on supporting products | Enable where supported |
| PROFINET | Security mechanisms defined in newer specifications; support varies | Check product support; keep Layer 2 traffic inside a cell zone |
| Vendor proprietary programming protocols | Vendor-specific; some offer TLS-based secure communication | Enable the secure option if available; restrict by network and by controller access level |
| MQTT (IIoT) | TLS and client certificates at the broker | Use authenticated, encrypted connections to a broker in a DMZ, outbound-only from OT |

Many legacy protocols lack these features, which is why network segmentation and boundary enforcement remain essential. Verify any option on a lab unit first, because enabling secure modes can alter timing or break existing connections.

#### 4. Firmware and Software Integrity

- Obtain firmware only from the vendor through an authenticated channel. Verify hashes or signatures where the vendor provides them.
- Subscribe to vendor product security advisories and national advisories (for example, those issued for industrial control systems) and map each advisory to the asset inventory by model and firmware version.
- Follow a risk-based patch process: assess applicability and exposure, test on a spare or lab unit, schedule a maintenance window, keep a rollback plan, and record the result.
- When a patch cannot be applied, document **compensating controls**, such as isolating the device, restricting the affected service, or adding monitoring.
- Where the platform supports secure boot or signed firmware, enable it. Device behavior varies by model.
- Control the tools that perform firmware updates, because those tools are privileged.

#### 5. Configuration and Logic Integrity

Maintaining a trusted record of what the controller should be running makes unauthorized change detectable.

1. **Establish a baseline** at commissioning and after every approved change: the project or logic export, configuration, firmware version, and network settings.
2. **Hash and store** the baseline in version control or a protected repository, with a record of who approved it.
3. **Compare periodically** by exporting what is running and comparing it with the baseline, using the vendor's comparison tools or a scripted comparison of exports (if exports are deterministic).
4. **Alert on change events** from controller logs, passive network monitoring (program download and CPU stop commands), and workstation logs.
5. **Separate environments**: develop and test in simulation or on a test unit, then promote to production through change control.

```mermaid
flowchart TD
    A["Change request with justification"] --> B["Technical and safety review"]
    B --> C{"Approved?"}
    C -- No --> D["Reject or revise"]
    C -- Yes --> E["Develop and test in simulation or on test unit"]
    E --> F["Compare against current baseline"]
    F --> G["Open change window and enable authorized access"]
    G --> H["Download logic from hardened engineering workstation"]
    H --> I["Verify running logic against approved build"]
    I --> J["Return keyswitch to RUN and disable access"]
    J --> K["Update baseline, backup, and audit record"]
```

#### 6. Logging and Monitoring

- Enable controller diagnostic and security event logging where supported, and forward events to a central collector (for example, via syslog or a vendor mechanism) with synchronized time.
- Capture engineering workstation logs: who connected to which controller, when, and which action was performed.
- Use a passive network monitor (mirror port or tap) to observe protocol functions such as program download, CPU start or stop, firmware update, and writes to critical tags. Active scanning of live controllers can disrupt fragile network stacks, so prefer passive methods or a lab replica.
- Alert on controller mode changes, new peers, new function codes, failed authentication, and logic or firmware changes outside approved windows.

#### 7. Resilience and Availability

- Make sure outputs go to a **safe state** on loss of communication or controller fault, as defined by process engineering.
- Reserve **scan-time headroom** so that extra communication load or security features do not cause watchdog faults.
- Limit simultaneous connections and apply rate limits at the network layer to resist denial of service.
- Use redundant controllers or networks where availability requirements justify them.
- Test failure behavior (power loss, link loss, controller restart) in a maintenance window.

#### 8. Backup and Recovery

- Keep offline, versioned backups of logic, configuration, firmware images, and network device configurations, stored separately from the production network.
- Record the controller model, firmware, and software versions needed to restore.
- Perform restore tests on a spare unit and verify against the approved baseline before returning to production.
- Protect backups from tampering and unauthorized reading, since project files can contain credentials or sensitive logic.

#### 9. Engineering Workstation (EWS) and Tool Security

The engineering workstation is the most privileged path into a PLC, so it needs its own hardening:

- Dedicated, hardened workstation placed in a controlled zone, not a general-purpose laptop.
- Application allowlisting, restricted USB use, no general internet or email, and minimal installed software.
- Separate administrative accounts, multi-factor authentication where possible, and disk encryption for portable units.
- Controlled storage of project files with access control and integrity records.
- Brokered, recorded remote access for vendors; avoid permanent vendor VPNs landing in control networks.
- Protect license keys, certificates, and credential stores used by engineering software.

#### 10. Commissioning, Maintenance, and Decommissioning

| Lifecycle stage | Actions |
| --- | --- |
| **Procurement** | Evaluate vendor security features and update practices; record required features in specifications |
| **Staging** | Perform firmware and configuration setup in a controlled area; change defaults before deployment |
| **Commissioning** | Apply the hardening baseline, remove temporary accounts, record the baseline, test failure modes |
| **Operation** | Monitor, review logs, verify baseline periodically, apply risk-based patches |
| **Maintenance** | Use time-bound, approved, recorded access; return to the secure state after work |
| **Decommissioning or RMA** | Wipe logic, credentials, certificates, and network settings (factory reset as documented), confirm removal, and track the device disposition |

### Hardening Baseline Example (Vendor-Neutral)

| Area | Baseline requirement |
| --- | --- |
| Physical | Keyswitch in RUN; panel locked; unused ports blocked |
| Credentials | No default credentials; unique per device where supported; stored in a vault |
| Access levels | Roles mapped to controller access levels; engineering changes only in change windows |
| Services | Web server, FTP, Telnet, SNMP v1/v2c disabled unless justified and documented |
| Network | Controller in a dedicated cell zone; peer allow-list enabled where supported; firewall rules per device |
| Secure protocols | OPC UA SignAndEncrypt; secure options for other protocols where supported |
| Firmware | Version recorded; advisories reviewed; authenticity verified |
| Logic integrity | Baseline hash stored; comparison at least monthly (set per risk) |
| Logging | Events forwarded to a collector; time synchronized |
| Backup | Offline backup within the defined interval; restore tested |
| Safety | Independent hardwired protections reviewed for cyber independence |

### Practical Example: Auditing Controller Hardening Status

This script reads an inventory of controller configuration summaries (exported by an asset management or configuration tool) and checks each against the baseline. It reports findings by severity. The field names are placeholders to map from your own tooling.

```python
#!/usr/bin/env python3
"""Audit PLC hardening status from an inventory JSON file."""
import json
import sys

SEV_ORDER = {"HIGH": 0, "MED": 1, "LOW": 2}

# (name, predicate returning True when the check passes, severity, message)
CHECKS = [
    ("mode_switch", lambda d: d["mode_switch"] == "RUN", "HIGH",
     "keyswitch not in RUN"),
    ("default_credentials", lambda d: not d["default_credentials"], "HIGH",
     "default credentials still present"),
    ("web_server", lambda d: not d["services"].get("web", False), "MED",
     "embedded web server enabled"),
    ("ftp", lambda d: not d["services"].get("ftp", False), "MED",
     "FTP enabled"),
    ("telnet", lambda d: not d["services"].get("telnet", False), "HIGH",
     "Telnet enabled"),
    ("snmp_v1v2", lambda d: not d["services"].get("snmp_v1v2", False), "MED",
     "SNMP v1/v2c enabled"),
    ("peer_allowlist", lambda d: d["ip_acl_enabled"], "MED",
     "no peer allow-list on controller"),
    ("opcua_security", lambda d: d["services"].get("opcua_mode", "disabled")
     in ("disabled", "SignAndEncrypt"), "HIGH",
     "OPC UA enabled without SignAndEncrypt"),
    ("firmware_verified", lambda d: d["firmware_verified"], "MED",
     "firmware authenticity not verified"),
    ("logic_baseline_age", lambda d: d["days_since_logic_check"] <= 30, "MED",
     "logic baseline not verified within 30 days"),
    ("backup_age", lambda d: d["days_since_backup"] <= 90, "LOW",
     "backup older than 90 days"),
    ("event_forwarding", lambda d: d["logging_to_collector"], "MED",
     "events not forwarded to collector"),
]


def audit_controller(cfg: dict):
    findings = [(sev, msg) for _n, ok, sev, msg in CHECKS if not ok(cfg)]
    findings.sort(key=lambda f: SEV_ORDER[f[0]])  # stable: keeps check order
    return findings


def main(path: str) -> int:
    with open(path) as f:
        inventory = json.load(f)

    totals = {"HIGH": 0, "MED": 0, "LOW": 0}
    compliant = 0
    for cfg in inventory:
        findings = audit_controller(cfg)
        passed = len(CHECKS) - len(findings)
        print(f"{cfg['controller_id']}: {passed}/{len(CHECKS)} checks passed")
        for sev, msg in findings:
            print(f"  {sev:<4} {msg}")
            totals[sev] += 1
        compliant += not findings
    print(f"SUMMARY: {compliant} of {len(inventory)} controllers compliant; "
          f"HIGH={totals['HIGH']} MED={totals['MED']} LOW={totals['LOW']}")
    return 1 if totals["HIGH"] else 0


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("usage: plc_hardening_audit.py <inventory.json>")
        sys.exit(2)
    sys.exit(main(sys.argv[1]))
```

**Example**

Input `inventory.json`:

```text
[
 {"controller_id":"PLC-A1","mode_switch":"RUN","default_credentials":false,
  "services":{"web":false,"ftp":false,"telnet":false,"snmp_v1v2":false,"opcua_mode":"SignAndEncrypt"},
  "ip_acl_enabled":true,"firmware_verified":true,"days_since_logic_check":7,
  "days_since_backup":20,"logging_to_collector":true},
 {"controller_id":"PLC-B1","mode_switch":"PROG","default_credentials":true,
  "services":{"web":true,"ftp":true,"telnet":false,"snmp_v1v2":false,"opcua_mode":"disabled"},
  "ip_acl_enabled":false,"firmware_verified":true,"days_since_logic_check":12,
  "days_since_backup":40,"logging_to_collector":true},
 {"controller_id":"PLC-C1","mode_switch":"RUN","default_credentials":false,
  "services":{"web":false,"ftp":false,"telnet":true,"snmp_v1v2":true,"opcua_mode":"None"},
  "ip_acl_enabled":true,"firmware_verified":false,"days_since_logic_check":45,
  "days_since_backup":120,"logging_to_collector":false}
]
```

**Output**

```text
PLC-A1: 12/12 checks passed
PLC-B1: 7/12 checks passed
  HIGH keyswitch not in RUN
  HIGH default credentials still present
  MED  embedded web server enabled
  MED  FTP enabled
  MED  no peer allow-list on controller
PLC-C1: 5/12 checks passed
  HIGH Telnet enabled
  HIGH OPC UA enabled without SignAndEncrypt
  MED  SNMP v1/v2c enabled
  MED  firmware authenticity not verified
  MED  logic baseline not verified within 30 days
  MED  events not forwarded to collector
  LOW  backup older than 90 days
SUMMARY: 1 of 3 controllers compliant; HIGH=4 MED=7 LOW=1
```

A non-zero exit code on HIGH findings allows the audit to gate a change or reporting pipeline. The script verifies recorded configuration data. It does not verify that the data is accurate, so periodic physical and technical spot checks remain necessary.

### Responding to Suspected Unauthorized Change

```mermaid
flowchart TD
    A["Alert: unexpected logic download, mode change, or baseline mismatch"] --> B["Notify operations and safety contacts"]
    B --> C{"Process in safe, controlled state?"}
    C -- No --> D["Move to manual or safe operating mode per procedure"]
    C -- Yes --> E["Preserve evidence: logs, captures, running logic export"]
    D --> E
    E --> F["Restrict access: disable suspect accounts, isolate affected segment if safe"]
    F --> G["Compare running logic with approved baseline"]
    G --> H{"Unauthorized change confirmed?"}
    H -- No --> I["Document as false positive and tune detection"]
    H -- Yes --> J["Restore verified logic and configuration from offline backup"]
    J --> K["Rotate credentials and review access paths"]
    K --> L["Verify process behavior and record lessons learned"]
```

### Prioritized Hardening Roadmap

| Tier | Actions | Rationale |
| --- | --- | --- |
| **Quick wins** | Keyswitch to RUN; remove default credentials; disable unused services; lock panels; take offline backups | Low cost, high risk reduction |
| **Foundation** | Role-based access and named accounts; peer allow-lists; secure protocol options where supported; logic baseline and change control; hardened engineering workstations | Establishes control and accountability |
| **Detection** | Passive monitoring of OT protocols; controller event forwarding; scheduled baseline comparison; alerting on mode changes | Detects what prevention misses |
| **Advanced** | Signed firmware and logic where supported; certificate-based device identity; protocol-aware filtering at cell boundaries; independent safety verification of cyber exposure | Raises the cost of sophisticated attacks |
| **Sustain** | Advisory tracking, scheduled audits, restore tests, training, lifecycle wipe procedures | Keeps controls effective |

### Common Pitfalls

- Leaving controllers in PROGRAM or remote-programming mode after maintenance.
- Shared, unrotated passwords known to many staff and vendors, or default credentials remaining after commissioning.
- Relying on project password or "know-how protection" as a security control.
- Enabling security features without testing, which can break HMI or SCADA communications or cause scan-time overruns.
- Authentication that depends entirely on a remote server, which locks out operators during a network failure.
- Disabling logging or leaving logs only on the device, where an attacker can erase them or a power cycle can lose them.
- Ignoring the engineering workstation, so a compromised laptop undermines every controller setting.
- Backups stored on the same network or never restore-tested.
- Assuming a vendor feature works as documented on every model and firmware without verification.
- Treating cybersecurity measures on the PLC as a replacement for hardwired safety protections and engineering safeguards.

**Conclusion**

PLC hardening reduces what an attacker can reach, and access control limits what an attacker or a mistaken operator can do once they reach it. The strongest practical program combines physical protection and mode control, unique and least-privilege credentials, disabled unused services and restricted peers, secure protocol options where available, verified firmware and logic baselines, logging and passive monitoring, tested backups, and hardened engineering workstations. Each control should be tested against the specific controller family, firmware, and process, because product capabilities and side effects vary. These measures belong inside a layered design that also includes network segmentation and independent process safeguards.

**Related Topics**

- Defense in depth for industrial control systems
- Purdue Model and zone segmentation
- Industrial DMZ and firewall policy for OT
- Engineering workstation hardening and secure project file management
- Secure remote access and privileged access management for OT
- ISA/IEC 62443-4-2 component security requirements
- Secure industrial protocols: OPC UA security, CIP Security, DNP3 Secure Authentication
- OT vulnerability management and compensating controls
- Passive OT network monitoring and anomaly detection
- PLC logic integrity verification and change management
- OT backup, recovery, and restore testing
- Functional safety independence and cyber-informed engineering