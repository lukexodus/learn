## User access levels and HMI security


### Overview

User access levels and HMI security cover the mechanisms that control who can see, operate, and change a Human-Machine Interface (HMI), and how the HMI and its host device are protected from misuse, error, and attack. An HMI sits between people and a Programmable Logic Controller (PLC), so it is both a convenience layer and an attack surface: a compromised or misused HMI can write to process tags, change alarm limits, alter recipes, or expose plant data.

Two related areas are involved:

| Area | Definition | Typical controls |
| --- | --- | --- |
| User access control | Determining which authenticated users may view screens, write tags, acknowledge alarms, edit recipes, or change configuration | User accounts, groups, roles, permissions, login and logout, audit trail |
| Platform and network security | Protecting the HMI device, its software, its communications, and its data | Hardening, patching, segmentation, encryption, backup, physical protection |

**Key Points**

- Security is layered (defense in depth). No single control, such as a password on a screen, is sufficient.
- HMI permissions are a usability and accountability measure. Protective logic, interlocks, and safety functions belong in the PLC or safety system, independent of the HMI.
- Access rules should follow the principle of least privilege: each user receives only the rights needed for their job.
- Features, defaults, and limits differ by vendor, model, firmware, and license, so confirm them in the product documentation.
- Frameworks such as ISA/IEC 62443 provide structure for industrial cybersecurity. Adopt them according to site policy and applicable regulation.

### Security Architecture

```mermaid
flowchart TD
    U[User] --> AUTH[Authentication: username and password, badge, directory login]
    AUTH --> ROLE[Role and Group Mapping]
    ROLE --> PERM[Permission Check: screen, tag, function]
    PERM --> SCR[Screens and Objects]
    PERM --> TAGW[Tag Writes and Commands]
    PERM --> CFG[Configuration, Recipes, Alarm Limits]
    TAGW --> PLC[PLC with independent interlocks and limits]
    AUTH --> AUD[(Audit Trail and Security Log)]
    PERM --> AUD
    TAGW --> AUD
    CFG --> AUD
    NET[Network: segmentation, firewall, encryption] --> AUTH
    PLAT[Platform: hardening, patching, physical security] --> AUTH
```

Permission checks should apply at more than one point: on the screen object (to hide or disable controls), on the tag (to block unauthorized writes), and on functions (recipe download, user management). Enforcing only at the screen level lets a permission be bypassed through another screen, a script, or a remote client.

### Access Control Models

| Model | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Access level (numeric) | Each user has a level (for example, 1 to 9) and each object requires a minimum level | Simple, supported by many embedded panels | Coarse, rights are hierarchical so a higher level inherits everything below |
| Group-based | Users belong to named groups, and objects require membership in a group | Flexible, non-hierarchical | Group sprawl if unmanaged |
| Role-based access control (RBAC) | Users receive roles that bundle permissions for a job function | Matches organization structure, easy to audit | Needs a well-defined role catalog |
| Attribute or context-based | Permissions depend on conditions such as location, shift, or machine state | Fine-grained | More complex to configure and test |
| Directory-integrated | Accounts and groups come from a central directory (for example, LDAP or Active Directory) | Central management, single identity, faster offboarding | Depends on network availability and needs a fallback |

Terminology and capability vary by vendor. Some platforms offer only numeric levels, others full RBAC with directory integration.

### Typical Roles and Permissions

| Role | Typical rights | Typical restrictions |
| --- | --- | --- |
| Viewer / guest | View screens and trends | No writes, no acknowledgment |
| Operator | Start/stop commands, setpoint changes within limits, alarm acknowledgment | No configuration, no limit changes |
| Supervisor | Operator rights plus recipe management, shelving with reason, report access | No system configuration |
| Maintenance | Manual mode, forcing where permitted, calibration values, diagnostics | No user management |
| Process / control engineer | Alarm limits, tuning parameters, screen and logic changes under change control | Limited user administration |
| Administrator | User and role management, security settings, backups | Ideally separated from routine operation |

Separation of duties reduces risk. For example, the person who edits alarm limits should not be the only person who approves them, and administrators should not use their accounts for routine operation.

**Example** (a permission matrix expressed as data, with a check function):

```python
ROLE_PERMISSIONS = {
    "viewer":      {"view"},
    "operator":    {"view", "ack_alarm", "write_setpoint", "cmd_start_stop"},
    "supervisor":  {"view", "ack_alarm", "write_setpoint", "cmd_start_stop",
                    "edit_recipe", "shelve_alarm"},
    "maintenance": {"view", "ack_alarm", "manual_mode", "calibrate"},
    "engineer":    {"view", "edit_alarm_limits", "tune_parameters"},
    "admin":       {"view", "manage_users", "backup_restore"},
}

def is_allowed(role, action):
    return action in ROLE_PERMISSIONS.get(role, set())

tests = [("operator", "write_setpoint"),
         ("operator", "edit_recipe"),
         ("supervisor", "edit_recipe"),
         ("viewer", "cmd_start_stop")]
for role, action in tests:
    print(f"{role:12s} {action:16s} -> {is_allowed(role, action)}")
```

**Output**

```text
operator     write_setpoint   -> True
operator     edit_recipe      -> False
supervisor   edit_recipe      -> True
viewer       cmd_start_stop   -> False
```

The permission set is illustrative. Real matrices come from a documented site standard and the process risk assessment.

### Authentication

| Method | Description | Considerations |
| --- | --- | --- |
| Username and password | Individual credentials stored on the HMI or a server | Enforce complexity, change defaults, avoid shared accounts |
| Directory login (LDAP / Active Directory) | Credentials validated by a central service | Provide a local fallback account for network outages, and protect it |
| Badge / RFID / smart card | Physical token identifies the user | Fast login for operators, lost tokens need a revocation process |
| PIN | Short numeric code | Convenient but weak alone, best for low-risk actions |
| Biometric | Fingerprint or similar | Availability and privacy rules vary, gloves and dirt affect reliability |
| Multi-factor authentication | Two or more independent factors | Recommended for remote and administrative access, feasibility depends on the platform |

#### Credential Practices

1. Use individual accounts. Shared logins destroy accountability in the audit trail.
2. Change all default passwords and disable unused default accounts during commissioning.
3. Set minimum length and complexity according to site policy. Current guidance generally favors longer passphrases over frequent forced changes. [Inference: exact policy recommendations differ between standards and organizations.]
4. Lock or delay after repeated failed logins to slow guessing, while considering the risk of locking out operators during an emergency.
5. Store credentials as salted hashes rather than plain text, where the platform allows.
6. Provide a documented, controlled process for emergency access.

The rough size of the search space for a random password of length $L$ drawn from an alphabet of $N$ symbols is $N^L$, and its entropy is:

$$H = L \log_2 N$$

For $L = 12$ and $N = 62$ (letters and digits): $H = 12 \times \log_2 62 \approx 71.5$ bits. Real strength depends on how the password was chosen, since human-chosen passwords are far less random than this formula assumes.

### Session Management

| Control | Purpose |
| --- | --- |
| Automatic logout after inactivity | Prevents an unattended station from being used by others |
| Return to a safe default screen on logout | Keeps the process visible to operators |
| Quick user switching | Lets shift changes happen without rebooting |
| Visible current-user indicator | Shows who is logged in and their role |
| Re-authentication for critical actions | Confirms identity at the moment of a high-impact change |
| Concurrent session rules for remote clients | Limits and tracks multiple simultaneous connections |

Timeout length is a trade-off. Very short timeouts frustrate operators and encourage workarounds such as sharing a logged-in session, while very long ones leave stations exposed. Operators who must watch a process continuously often use a view-only default state with no login required, and a login is needed only to act.

### Tag-Level and Function-Level Security

Permissions should be enforced where the data or action lives.

| Level | Example | Enforcement |
| --- | --- | --- |
| Screen | Only maintenance can open a calibration screen | Restrict navigation and screen access |
| Object | The "Start" button is enabled only for operators | Disable or hide controls by permission |
| Tag | A setpoint tag is writable only by supervisors | Write-permission attribute on the tag |
| Function | Recipe download, alarm limit change, user management | Permission required to execute the function |
| Value | Setpoint accepted only within a min and max | Limit checks on entry |

Combine these with the following practices:

1. Set minimum and maximum limits on every writable setpoint.
2. Use confirmation or a two-step action for consequential commands, and avoid confirming trivial ones because that trains operators to click through.
3. Make read-only the default access mode on tags, and grant write access explicitly.
4. Require a reason or comment for sensitive changes where the platform supports it.

### Audit Trail and Security Logging

An audit trail records who did what and when. It is essential for accountability, incident investigation, and regulated environments.

| Event category | Examples |
| --- | --- |
| Authentication | Successful and failed logins, logouts, lockouts |
| Authorization | Denied actions, permission changes |
| Operator actions | Setpoint changes, commands, mode changes, recipe downloads |
| Configuration changes | Alarm limits, user accounts, project downloads, security settings |
| System events | Runtime start and stop, communication loss, time changes, remote connections |

Each record should include a timestamp, user, workstation, action, and the old and new values for changes.

**Example** (an audit record for a rejected write attempt, shown as JSON):

```json
{
  "timestamp": "2026-09-29T09:02:11.204Z",
  "category": "Authorization",
  "result": "Denied",
  "user": "operator_jdoe",
  "role": "operator",
  "workstation": "HMI-Line2-01",
  "action": "edit_alarm_limits",
  "target": "Tank1_Level_HighLimit",
  "attempted_value": 95.0
}
```

Design points:

- Protect logs against alteration and deletion by ordinary users, and back them up.
- Synchronize clocks (NTP or PTP) so events from different devices can be ordered.
- Forward security events to a central log or monitoring system (for example, syslog or a SIEM) where available, so a compromised HMI cannot erase its own history.
- Size storage and define rollover so logging does not stop when space runs out.
- Regulated industries may require secure, attributable, time-stamped audit trails. Requirements vary by industry and jurisdiction, so consult the applicable rules (for example, 21 CFR Part 11 in regulated life-science settings).

### Platform Hardening

| Area | Practice |
| --- | --- |
| Unused services and ports | Disable web servers, FTP, remote desktop, and similar services that are not needed |
| Default credentials | Change or remove them at commissioning |
| Firmware and software updates | Apply vendor security updates through a tested process, and keep a rollback plan |
| Operating system (industrial PC) | Patch on a controlled schedule, remove unneeded software, restrict administrator rights |
| Application allow-listing | Permit only approved executables on industrial PCs |
| Malware protection | Use endpoint protection suited to control systems, and test updates before deployment |
| Removable media | Disable or control USB ports, and scan media before use |
| Boot and configuration protection | Password-protect setup menus, and disable booting from unapproved devices where possible |
| Exit to operating system | Disable kiosk-mode escape keys and shortcuts so operators cannot leave the HMI application |
| Backup and restore | Keep offline copies of the project, configuration, and credentials store |

Panel-mount (embedded) HMIs generally offer a smaller attack surface because the software set is fixed, but they can still expose web servers, remote-access features, and default credentials. Industrial PCs run a general-purpose operating system, so they need patching, allow-listing, and account management comparable to any other computer.

### Network Security

```mermaid
flowchart LR
    ENT[Enterprise / IT Network] --> FW1[Firewall]
    FW1 --> DMZ[Industrial DMZ: historian, remote-access gateway, patch server]
    DMZ --> FW2[Firewall]
    FW2 --> SCADA[Control Network: SCADA servers, IPC HMIs]
    SCADA --> CELL[Cell / Machine Network: panel HMIs, PLCs]
    MOB[Mobile clients on dedicated VLAN or SSID] --> FW3[Firewall rules to HMI server only]
    FW3 --> SCADA
    REM[Remote engineer] --> VPN[VPN with MFA] --> DMZ
```

| Control | Description |
| --- | --- |
| Segmentation | Separate enterprise, DMZ, control, and cell networks with firewalls, consistent with the zones-and-conduits concept in IEC 62443 |
| Least-privilege firewall rules | Allow only the specific protocols, ports, and addresses needed |
| Encrypted transport | Use TLS for web HMIs and OPC UA security modes where supported, since many legacy industrial protocols (for example, plain Modbus TCP) provide no encryption or authentication |
| Secure remote access | Route through a gateway or VPN with multi-factor authentication, logging, and session control, and avoid exposing HMIs directly to the internet |
| Wireless security | Use WPA2-Enterprise or WPA3-Enterprise, separate SSIDs or VLANs for mobile HMIs |
| Port security and monitoring | Disable unused switch ports, and use network monitoring to detect unexpected devices |
| Time and name services | Provide controlled NTP and DNS sources inside the control network |

Because many legacy industrial protocols lack authentication, network segmentation and access control protect the PLC even when the protocol itself cannot. Verify what each protocol and product supports, since options vary by vendor and version.

### Remote and Mobile HMI Access

| Access method | Security considerations |
| --- | --- |
| Web (HTML5) client | Enforce TLS, individual accounts, role-based permissions, and session timeouts, and consider a reverse proxy in front of the HMI server |
| Native app client | Manage app updates and device enrollment, and require authentication per user |
| Remote desktop / VNC | Avoid direct exposure, require a VPN or gateway, and use unique credentials since default or weak VNC passwords are a common weakness |
| Vendor cloud or remote-service platform | Assess the data flow, authentication, and contractual responsibilities before enabling |
| Mobile devices | Use device management for remote wipe, passcodes, and app control |

A common policy is to make mobile and remote clients read-only by default, or to require additional confirmation or a higher-privilege login for control actions. Certified emergency stops and safety functions must not depend on a general-purpose tablet or remote screen.

### Security for Recipes, Projects, and Data

| Asset | Risk | Protection |
| --- | --- | --- |
| Recipes | Wrong or unauthorized values sent to the process | Role restriction, limit checks, audit, and a handshake with the PLC |
| HMI project file | Theft of intellectual property or tampering | Password or encryption options, access control on engineering workstations |
| Historical data | Disclosure or falsification | Read-only credentials for consumers, integrity protection, backups |
| Configuration backups | Contain credentials and settings | Store encrypted and access-controlled |
| Engineering workstation | Path to change projects and download to devices | Harden, restrict use, and control download rights |

Project download permission deserves special attention because a download can replace the entire HMI configuration. Restrict it to controlled engineering accounts and log every download.

### Physical Security

| Measure | Purpose |
| --- | --- |
| Lockable enclosures and control room access control | Prevents unauthorized hands-on access |
| Blanking or covering unused ports | Reduces USB and network tampering |
| Key switches for local mode or program mode | Physical control over sensitive operations |
| Privacy filters or positioning | Limits screen and credential exposure |
| Tamper detection where justified | Alerts on cabinet opening |

Physical access often bypasses software controls, so physical and logical security work together.

### Risk Assessment and Security Levels

IEC 62443 describes security levels (SL) and a risk-based approach in which the required protection is chosen from the assessed threat, vulnerability, and consequence of each zone. A simplified view of risk is:

$$Risk \approx Likelihood \times Consequence$$

This is a conceptual aid. Formal assessments use structured methods and site-specific scales, and a single multiplication hides important detail. Higher-consequence zones (for example, those controlling hazardous processes) justify stronger controls such as multi-factor authentication, stricter segmentation, and tighter change control.

**Example** (a simple risk ranking to prioritize controls):

```python
items = [
    # (asset, likelihood 1-5, consequence 1-5)
    ("Shared operator login on line HMI", 4, 3),
    ("Remote desktop exposed on plant network", 3, 5),
    ("Unpatched industrial PC HMI", 4, 4),
    ("Default password on panel web server", 5, 3),
    ("Unlocked cabinet with USB port", 2, 3),
]
ranked = sorted(items, key=lambda x: x[1] * x[2], reverse=True)
for name, l, c in ranked:
    print(f"score={l*c:2d}  {name}")
```

**Output**

```text
score=16  Unpatched industrial PC HMI
score=15  Remote desktop exposed on plant network
score=15  Default password on panel web server
score=12  Shared operator login on line HMI
score= 6  Unlocked cabinet with USB port
```

The scores are illustrative. Ties, weighting, and thresholds should follow the site's risk methodology.

### Implementation Workflow

```mermaid
flowchart TD
    A[Assess risk and identify assets, zones, and roles] --> B[Define roles, permission matrix, and password policy]
    B --> C[Configure users, groups, and directory integration]
    C --> D[Apply tag-level and function-level permissions]
    D --> E[Harden devices and disable unused services]
    E --> F[Segment network and configure firewall rules]
    F --> G[Enable audit trail and central log forwarding]
    G --> H[Test roles, failure cases, and recovery]
    H --> I{Issues found?}
    I -- Yes --> B
    I -- No --> J[Document, train users, and release]
    J --> K[Monitor, patch, review access periodically]
    K --> B
```

### Testing and Commissioning

| Test | Method |
| --- | --- |
| Role verification | Log in as each role and confirm visible screens, enabled controls, and blocked actions |
| Bypass attempts | Try to reach restricted functions through alternate screens, scripts, and remote clients |
| Tag write protection | Attempt writes to protected tags from unauthorized accounts |
| Limit enforcement | Enter out-of-range setpoints and confirm rejection |
| Session behavior | Confirm inactivity logout and safe default screen |
| Failed login handling | Confirm lockout or delay behavior and the audit entries |
| Directory outage | Disconnect the directory service and confirm the documented fallback access |
| Audit content | Verify records show correct user, time, action, and values |
| Backup and restore | Restore a backup to a test device and confirm users and permissions come back correctly |
| Network exposure | Scan for open ports and services on each HMI, using approved methods and with authorization |
| Recovery | Reboot and power-cycle the device and confirm security settings persist |

Security testing on production equipment must follow site safety and change-control procedures, and network scanning of control devices should be coordinated because some legacy devices react badly to scans.

### Common Problems and Troubleshooting

| Symptom | Likely causes | Corrective action |
| --- | --- | --- |
| Operators share one login | Slow login, short timeouts, or missing badge system | Speed up login with badges or PINs, tune timeouts, and enforce individual accounts |
| User cannot perform an expected action | Wrong role, tag write-permission missing, or PLC overwriting the value | Check role mapping, tag attributes, and PLC logic |
| Locked out during network outage | Directory-only authentication with no fallback | Configure a controlled local emergency account |
| Permission change has no effect | User still logged in with old session, or cached permissions | Log out and back in, and check platform refresh behavior |
| Audit trail has gaps | Log full, logging disabled, or device offline | Configure rollover, forwarding, and monitoring |
| Unexpected remote connections | Remote-access service enabled by default | Disable, restrict by firewall, and review logs |
| Old accounts remain active | No offboarding process | Review accounts periodically and tie removal to staff changes |
| Operators exit to the desktop | Kiosk mode not enforced | Disable shell access and shortcut keys, and use restricted accounts |
| Project download overwrote settings | Broad download rights | Restrict download permission and log every download |

### Best Practices

1. Define roles from job functions and apply least privilege.
2. Use individual accounts, remove unused defaults, and review accounts on a schedule.
3. Enforce permissions at the tag and function level, not only on screens.
4. Keep interlocks and safety functions in the PLC or safety system, independent of HMI permissions.
5. Validate setpoint entries with limits, and confirm only consequential actions.
6. Enable an attributable, tamper-resistant audit trail with synchronized time, and forward logs centrally where possible.
7. Harden devices, patch through a tested process, and disable unneeded services and ports.
8. Segment networks, restrict traffic to what is needed, and secure remote and mobile access with encryption and multi-factor authentication where supported.
9. Protect backups, project files, and engineering workstations as sensitive assets.
10. Test roles and failure cases, document the design, train users, and review it periodically under change control.

**Conclusion**

User access levels and HMI security combine identity, permissions, accountability, and protection of the platform and network. Effective designs define roles from operator tasks, authenticate individuals, enforce permissions at screen, tag, and function level, and record actions in a protected audit trail. Hardening, segmentation, secure remote access, and physical protection reduce the chance that a weakness on one device becomes a route to the process. Because HMI controls are not a safety layer, protective logic stays in the PLC or safety system, and the whole design is tested, documented, and reviewed as the plant and its threats change.

**Related Topics**

- ISA/IEC 62443 zones, conduits, and security levels
- HMI tag database configuration and write permissions
- Alarm and event logging and audit trails
- Network segmentation and industrial DMZ design
- Secure remote access for control systems
- OPC UA security modes and certificates
- Patch management for industrial control systems
- Electronic records and signatures in regulated industries
- Mobile device management for plant floor devices
- Safety-related HMI functions and emergency stop design