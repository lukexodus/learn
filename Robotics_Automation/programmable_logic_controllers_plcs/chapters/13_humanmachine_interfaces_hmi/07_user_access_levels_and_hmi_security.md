## User Access Levels and HMI Security

### Overview

User access control within HMI systems restricts specific screens, controls, and configuration capabilities to appropriately authorized personnel, serving both operational safety purposes (preventing unauthorized or accidental critical actions) and broader industrial cybersecurity objectives. This item covers HMI-level access control mechanisms, their configuration, and their relationship to the wider industrial control system security posture.

### Why Access Control Matters in HMI Systems

Unlike a typical IT business application where access control primarily protects data confidentiality, HMI access control has a direct physical-world safety and operational dimension — an unauthorized or accidental change to a setpoint, mode, or command on an HMI screen can immediately affect running physical equipment and processes. This distinguishes HMI security requirements from many general enterprise IT security contexts and is a key reason role-based restriction of control actions (not just data viewing) is emphasized in industrial HMI design.

### Role-Based Access Control (RBAC) Model

Most HMI/SCADA platforms implement access control through a **role-based** structure, where individual user accounts are assigned to one or more predefined roles, and permissions are configured at the role level rather than individually per user:

```mermaid
flowchart TD
    A[User Account: J.Smith] --> B[Assigned Role: Operator]
    C[User Account: K.Jones] --> D[Assigned Role: Supervisor]
    E[User Account: L.Davis] --> F[Assigned Role: Engineer]
    B --> G[Permission Set: View screens, Ack alarms, Start/Stop equipment]
    D --> H[Permission Set: Operator permissions + Change setpoints, Override interlocks]
    F --> I[Permission Set: Supervisor permissions + Edit HMI project, Modify PLC program access]
```

### Typical Role Hierarchy

| Typical Role | Common Permissions |
| --- | --- |
| Viewer/Guest | View-only access to selected screens, no control actions |
| Operator | Standard operational control (start/stop equipment, acknowledge alarms), no setpoint or configuration changes beyond routine operational values |
| Supervisor | Operator permissions plus ability to change certain setpoints, override specific interlocks under defined conditions, access to broader reporting |
| Engineer/Administrator | Full access including HMI project editing, security configuration, and often underlying PLC program access |

[Inference] The exact number and naming of role tiers, and the specific permission boundaries assigned to each, vary considerably by organization, industry, and the specific HMI platform's capability, so the hierarchy shown here represents a common general pattern rather than a fixed, universal standard applicable to every installation.

### Object-Level and Screen-Level Permission Assignment

Beyond broad role definitions, HMI platforms typically allow granular permission assignment at the level of individual screens or even individual objects/controls within a screen:

- **Screen-level restriction:** An entire screen (e.g., an engineering configuration screen or a security administration screen) may be restricted so only certain roles can navigate to it at all, with lower-privileged users either unable to see the navigation option or receiving an access-denied indication if they attempt to reach it.
- **Object-level restriction:** Within an otherwise generally accessible screen, individual controls (a specific setpoint entry field, a mode-change button) can be independently restricted to a higher privilege level than the screen's general viewing access, allowing operators to view relevant context on a screen while restricting only the specific higher-consequence control action to supervisory or engineering roles.

```mermaid
flowchart LR
    A[Process Overview Screen] --> B[Viewable by: Operator and above]
    A --> C[Start/Stop Button]
    A --> D[Advanced Tuning Parameter Field]
    C --> E[Actionable by: Operator and above]
    D --> F[Actionable by: Engineer only]
```

### Authentication Methods

- **Local username/password:** Credentials stored and managed directly within the HMI/SCADA software's own user database, the simplest configuration but requiring separate credential management from any broader IT identity system.
- **Windows/domain authentication integration:** Some HMI platforms, particularly those running on Windows-based industrial PC or SCADA server platforms, support integrating with existing Windows Active Directory domain accounts, allowing centralized password policy enforcement and avoiding the need to separately manage HMI-specific credentials for every user.
- **Card/badge or biometric authentication:** Some industrial environments, particularly where operators frequently move between stations or wear gloves that complicate keyboard/touchscreen password entry, use badge readers or other physical authentication methods integrated with the HMI login process.
- **PIN-based quick login:** A shorter numeric PIN, sometimes used on the production floor as a faster alternative to a full username/password for routine operator login/logout between shifts, balancing convenience against the generally lower security strength of a short PIN relative to a full password.

### Session and Timeout Management

- **Automatic logout/session timeout:** Configuring an HMI session to automatically log out after a period of inactivity reduces the risk of an authenticated session being left active and accessible to an unauthorized person after the original user has stepped away — a relevant consideration given HMI panels are often mounted in shared, physically accessible production floor locations.
- **Concurrent session handling:** Some platforms restrict a given user account to a single active session at a time, or provide visibility into which stations a user is currently logged into, relevant for both security and for understanding operational accountability (which specific login was active when a given control action occurred).

### Audit Trail and Accountability

Effective HMI security extends beyond simply restricting actions to also **recording** who performed which actions:

- **Action logging with user identity:** As covered under event logging, recording the specific authenticated user identity alongside each logged setpoint change, mode change, or other significant action provides an accountability trail valuable for both routine operational review and post-incident investigation.
- **Electronic signature requirements:** In some regulated industries (such as pharmaceutical manufacturing under FDA 21 CFR Part 11 requirements), certain critical actions may require an explicit electronic signature (a re-entry of credentials specifically to confirm and attribute a particular action) beyond the general logged-in session, providing stronger, action-specific accountability than session-level login alone. [Inference] The specific regulatory requirements triggering electronic signature functionality, and the exact implementation details required for compliance, are industry- and jurisdiction-specific, so applicable regulatory guidance for the specific industry should be consulted rather than assuming a generic electronic signature implementation satisfies all regulated environments' requirements.

### HMI Security Within the Broader OT Cybersecurity Context

HMI user access control is one layer within a broader industrial control system (OT — Operational Technology) cybersecurity posture, which typically also includes:

```mermaid
flowchart TD
    A[Industrial Control System Security Layers] --> B[Network Segmentation - OT/IT separation, VLANs, Firewalls]
    A --> C[HMI/SCADA User Access Control]
    A --> D[PLC Program Access Protection]
    A --> E[Physical Security - Cabinet locks, restricted area access]
    A --> F[Patch Management for PC-Based HMI/SCADA Systems]
    A --> G[Remote Access Security - VPN, secure remote connectivity]
```

- **Network segmentation:** As covered under industrial Ethernet topology topics, separating control-network traffic from general IT/business network traffic limits the potential impact of a security incident originating outside the immediate control system.
- **PLC program protection:** Many PLC platforms support their own separate access control/password protection for the PLC program itself, independent of HMI-level access control — an operator with HMI operational access does not necessarily have (and generally should not have) direct access to modify the underlying PLC program logic.
- **Physical security:** HMI access control provides limited protection if the underlying PLC cabinet, network switch, or engineering workstation is physically accessible to unauthorized personnel, making physical security measures a complementary rather than substitute consideration.
- **Patch management for PC-based platforms:** Industrial PC-based HMI/SCADA systems running general-purpose operating systems require ongoing security patch management, balanced carefully against the operational risk of patching potentially disrupting a running production system — a consideration generally less relevant to embedded standalone HMI panels with their more limited, purpose-built software environment.

### Default Credentials and Common Security Weaknesses

A well-documented industrial cybersecurity concern is the persistence of **default or unchanged factory credentials** on HMI and other control system components, which represents a straightforward and well-known attack vector if not addressed during commissioning. Standard security hygiene practice includes:

- Changing all default usernames/passwords during initial commissioning, before the system is connected to any network beyond an isolated commissioning/testing environment.
- Enforcing reasonable password complexity and periodic rotation policies appropriate to the organization's security posture and the specific platform's capability.
- Removing or disabling unused default accounts rather than leaving them present with unchanged or well-known default credentials.

[Inference] While default credential vulnerabilities are widely documented as a general industrial control system security concern across many published incident analyses and security advisories, the specific prevalence of unaddressed default credentials in any particular current population of installed systems is not something that can be stated precisely without current survey or audit data.

### Common HMI Security Configuration Pitfalls

- **Overly broad default role permissions:** Assigning excessive default access to standard operator roles rather than following a principle of least-privilege assignment appropriate to actual job function.
- **Shared/generic login credentials across multiple operators:** Undermines individual accountability in the audit trail, since actions cannot be attributed to a specific individual when multiple people share one login.
- **No session timeout configured:** Leaving authenticated sessions active indefinitely on physically accessible shared HMI panels.
- **Unchanged default/factory credentials:** A persistent and well-documented industrial security weakness when commissioning personnel fail to update default accounts before placing a system into production network connectivity.
- **Confusing HMI-level access control with comprehensive OT security:** Treating user access restriction on the HMI as sufficient security in itself, without addressing complementary network segmentation, physical security, and PLC-level protection measures.

**Related Topics:**

- HMI Software and Screen Design Principles
- Alarming and Event Logging
- Industrial Cybersecurity: OT/IT Network Segmentation
- Industrial Ethernet Topologies and Switches
- Regulatory Compliance in Industrial Control (FDA 21 CFR Part 11)
- PLC Program Security and Access Protection