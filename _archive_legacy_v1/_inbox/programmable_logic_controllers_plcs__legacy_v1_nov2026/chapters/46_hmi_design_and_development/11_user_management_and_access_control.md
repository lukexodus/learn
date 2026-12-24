## User Management and Access Control


### Overview

**User management** is the set of HMI and supervisory functions that create, maintain, and retire user identities, assign them to groups or roles, and record their activity. **Access control** is the enforcement mechanism that decides, at the moment a user attempts an action (viewing a screen, writing a tag, acknowledging an alarm, downloading a recipe), whether that action is permitted.

Three related terms are used throughout this reference:

- **Authentication** verifies *who* the user is (password, badge, biometric, directory credential).
- **Authorization** determines *what* an authenticated user may do (view, operate, configure).
- **Accounting/auditing** records *what* the user did, when, and from where.

An HMI sits at the boundary between people and the control process. A misapplied privilege can change setpoints, disable alarms, or alter logic, so access control is both an operational safeguard and a cybersecurity control.

**Key Points**

- Access control must be enforced at more than one layer. HMI-side restrictions improve usability and traceability, but the controller, the network, and the server must also enforce protection because other clients, scripts, and protocols can reach the same data.
- Security guidance for industrial systems is provided by ISA/IEC 62443 (security for industrial automation and control systems), whose foundational requirements include identification and authentication control, use control, system integrity, data confidentiality, restricted data flow, timely response to events, and resource availability. NIST SP 800-82 provides complementary guidance for operational technology security.
- Regulated industries may also need electronic-record and electronic-signature controls such as 21 CFR Part 11.
- Security is not a substitute for functional safety. Safety functions must be implemented in safety-rated logic and hardwired protection, independent of HMI login state.
- Feature names, object names, and configuration procedures vary by vendor and software version. Verify against the documentation for the platform in use.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| User account | An identity record with credentials and attributes |
| Group | A named collection of users who share permissions (for example, `Operators`) |
| Role | A named set of permissions tied to a job function (for example, `Shift Supervisor`) |
| Permission/privilege | A specific allowed action (for example, `Acknowledge Alarm`) |
| Security level/clearance | A numeric or ranked tier where higher levels grant broader access |
| Security zone/area | A segment of the plant or application to which access is scoped |
| Least privilege | Granting only the permissions needed to perform a task |
| Separation of duties | Splitting critical actions across different people (for example, author and approver) |
| Role-Based Access Control (RBAC) | Permissions assigned to roles, and users assigned to roles |
| Attribute-Based Access Control (ABAC) | Decisions based on attributes such as role, location, time, and device state |
| Single Sign-On (SSO) | One authentication used across multiple systems |
| Directory service | A central user store, commonly LDAP or Microsoft Active Directory (AD) |
| Identity provider (IdP) | A service that authenticates users and issues identity assertions (for example, via SAML or OpenID Connect) |
| Multi-Factor Authentication (MFA) | Authentication that combines two or more factor types |
| Session | The period between login and logout or timeout |
| Audit trail | A tamper-resistant chronological record of security-relevant actions |
| Electronic signature | A recorded, user-attributed approval linked to a specific record or action |

### Security Architecture Layers

Access control is strongest when each layer assumes the others may fail.

```mermaid
flowchart TD
    U["User"] --> A["Authentication: Local, Directory, Badge, MFA"]
    A --> B["Authorization: Role and permission check"]
    B --> C["HMI Client: Screen and control access"]
    C --> D["Server / Runtime: Tag and script permissions"]
    D --> E["Network: Segmentation, firewalls, encrypted protocols"]
    E --> F["Controller: Authoritative limits, modes, protection"]
    C --> G["Audit Trail: User, time, action, old and new values"]
    D --> G
```

| Layer | Typical Controls |
| --- | --- |
| Physical | Locked cabinets, controlled operator rooms, port blocking |
| Operating system | Hardened workstation, kiosk mode, restricted shell, disabled USB where policy requires |
| HMI application | Login, screen permissions, per-control security, session timeout |
| Server/runtime | Tag-level permissions, script restrictions, API access control |
| Network | Zones and conduits (an ISA/IEC 62443 concept), firewalls, VLANs, encrypted protocols |
| Controller | Password-protected programming access, mode key switch, write-limit logic, firmware integrity |

### Authentication Methods

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Local username/password | Accounts stored in the HMI project or runtime | Simple, works offline | Accounts must be maintained on every station, and password policy enforcement varies |
| Directory-based (AD/LDAP) | HMI delegates authentication to a central directory | Central management, immediate deprovisioning, policy enforcement | Depends on directory availability, so a fallback plan is needed |
| Badge/RFID/smart card | Credential presented to a reader | Fast login for operators, hard to share casually | Cards can be lent or lost, so combine with PIN where risk warrants |
| Biometric (fingerprint) | Physical characteristic | Difficult to share | Enrollment effort, environmental limitations (gloves, dirt) |
| Multi-factor | Combination such as card plus PIN, or password plus token | Stronger assurance | Added friction on the plant floor |
| SSO via IdP (SAML, OpenID Connect) | Central web-based identity | Consistent identity across systems | Mostly applicable to web-based HMI clients, and requires reliable connectivity |
| Auto-login/shared operator account | A default always-logged-in identity | Convenient | No individual traceability. Use only for view-only access |

**Practical guidance**

- Use **individual accounts** for any user who can change values, acknowledge alarms, or modify configuration. Shared accounts defeat accountability.
- A common design allows **anonymous view-only access** (no login) so that operators can always monitor the process, while writes require authentication.
- Plan for **degraded modes**. If the directory or network is unavailable, define what happens (for example, cached credentials, a local emergency account with strict controls, or view-only operation).

### Authorization Models

#### Security Levels (Hierarchical)

Each user is given a level, and each control requires a minimum level. It is simple, but coarse.

| Level | Typical Capability |
| --- | --- |
| 0 | View only |
| 1 | Operator: operate equipment, acknowledge alarms |
| 2 | Supervisor: change setpoints beyond operator ranges, shelve alarms, approve recipes |
| 3 | Engineer: edit limits, tuning, and configuration |
| 4 | Administrator: manage users and system settings |

A weakness of strict hierarchies is that higher levels automatically inherit everything below them, which may violate least privilege and separation of duties.

#### Role-Based Access Control (RBAC)

Permissions are bundled into roles, and users are assigned roles. This is the dominant model in industrial HMIs because it maps to job functions and scales well.

#### Area-Scoped Permissions

Permissions are combined with a plant area, so an operator may operate Unit 2 but only view Unit 3.

#### Attribute-Based and Contextual Rules

Some platforms and custom designs add conditions, such as permitting a command only from a specific workstation, only during a shift window, or only when the process is in a specific state.

### Role and Permission Matrix

A matrix is the central design artifact for access control. The following is an illustrative example, and real matrices must reflect site procedures and risk assessment.

| Action | Viewer | Operator | Supervisor | Engineer | Administrator |
| --- | --- | --- | --- | --- | --- |
| View process graphics | Yes | Yes | Yes | Yes | Yes |
| Start/stop equipment | No | Yes | Yes | Yes | No |
| Change setpoint within operator range | No | Yes | Yes | Yes | No |
| Change setpoint outside operator range | No | No | Yes | Yes | No |
| Acknowledge alarms | No | Yes | Yes | Yes | No |
| Shelve alarms | No | No | Yes | Yes | No |
| Change alarm limits | No | No | No | Yes | No |
| Download recipe | No | Yes | Yes | Yes | No |
| Edit recipe values | No | No | Yes | Yes | No |
| Approve recipe | No | No | Yes (not author) | No | No |
| Bypass interlock (where permitted) | No | No | Yes with signature | Yes with signature | No |
| Modify HMI project | No | No | No | Yes | Yes |
| Manage user accounts | No | No | No | No | Yes |
| View audit trail | No | No | Yes | Yes | Yes |
| Modify or delete audit records | No | No | No | No | No |

Note that no role in the example can alter audit records, and the Administrator does not automatically gain process control. These are deliberate separation-of-duties choices.

### Implementing Access Control in HMI Objects

Access control is applied at several granularities.

| Granularity | Example |
| --- | --- |
| Screen/page | Only supervisors may open the recipe editor |
| Object/control | The Start button is enabled only for Operator and above |
| Field | The alarm limit field is read-only below Engineer |
| Tag write | Writes to `Cfg` tags are rejected unless the user has the right role |
| Script/function | Scripts that modify configuration check the user's role first |
| Navigation | Menu entries are hidden for unauthorized roles |

Hiding a control improves clarity, but **hiding is not security**. A hidden button can sometimes still be reached by other means, so the underlying write must also be protected by the server or controller.

#### Example: Role Check in an Ignition-Style Script

The following illustrates the pattern. Function names and behavior vary by platform and version.

```python
def hasRole(session, requiredRoles):
    userRoles = session.props.auth.user.roles
    for r in requiredRoles:
        if r in userRoles:
            return True
    return False

def onStartClick(self, event):
    if not hasRole(self.session, ["Operator", "Supervisor", "Engineer"]):
        system.perspective.openPopup("deny", "Popups/Message",
            params={"text": "You are not authorized to start equipment."})
        return
    # Write a request bit; the PLC still decides whether to act
    system.tag.writeBlocking(["[default]Plant/Area1/P101/Cmd/ReqStart"], [True])
    # Record the action with the authenticated user
    system.util.getLogger("Audit").info(
        "ReqStart P101 by %s" % self.session.props.auth.user.userName)
```

The write sets a **request bit**, and the PLC still evaluates permissives, interlocks, and mode before acting. For the request-bit pattern applied to device objects, see the topic *Faceplates and Reusable Objects*, which describes parameterized per-device displays and the command handshake.

### Controller-Side Enforcement

Because other clients can write to the controller, authoritative protection belongs there.

**Example: Controller-Side Write Limiting (IEC 61131-3 Structured Text)**

```iecst
FUNCTION_BLOCK FB_SetpointGuard
VAR_INPUT
    iReqValue   : REAL;     // value requested by an HMI or other client
    iNewReq     : BOOL;     // TRUE for one scan when a new value is written
    iMin        : REAL;     // authoritative minimum
    iMax        : REAL;     // authoritative maximum
    iRemoteEn   : BOOL;     // TRUE when remote (HMI) changes are allowed
END_VAR
VAR_IN_OUT
    SP          : REAL;     // active setpoint
END_VAR
VAR_OUTPUT
    qRejected   : BOOL;
    qReason     : INT;      // 0 = none, 1 = remote disabled, 2 = out of range
END_VAR

qRejected := FALSE;
qReason   := 0;

IF iNewReq THEN
    IF NOT iRemoteEn THEN
        qRejected := TRUE;  qReason := 1;
    ELSIF (iReqValue < iMin) OR (iReqValue > iMax) THEN
        qRejected := TRUE;  qReason := 2;
    ELSE
        SP := iReqValue;
    END_IF;
END_IF;
```

**Output**

An in-range request while `iRemoteEn` is TRUE updates `SP`. An out-of-range request, or a request while remote changes are disabled, leaves `SP` unchanged and sets `qRejected` with a reason code that the HMI can translate into text.

Limits in this example are inputs, and they must come from controlled configuration. A related approach uses a **role or privilege tag**: the HMI writes the authenticated user's privilege level to the controller, and the logic checks it. Note that this alone is only as trustworthy as the path that writes the tag, so combine it with network protection and with write permissions on the tag [Inference: a privilege tag written by an unauthenticated client would not provide real protection].

### Operator Sessions and Login Behavior

| Setting | Considerations |
| --- | --- |
| Login method | Match the environment: badge for gloved operators, password for engineers |
| Auto-logoff (inactivity timeout) | Short timeouts for elevated roles, longer or disabled for view-only monitoring displays. Never log off in a way that hides alarms |
| Logoff behavior | Return to a view-only state, while alarm visibility remains |
| Concurrent sessions | Decide whether one user may log in on several stations |
| Shift change | Fast logout and login, with a clear indicator of the current user |
| Current-user display | Show user name and role on every screen so the active identity is visible |
| Failed login handling | Lockout or delay after repeated failures, balanced against the risk of locking out operators during an emergency |
| Emergency access | Documented, monitored procedure (for example, a break-glass account with alerting) |

**Key Points**

- Operators must always be able to **see alarms and the process**, even when nobody is logged in. Restrict control, not visibility, unless site policy requires otherwise.
- Account lockout policies must be designed carefully. An attacker can intentionally lock out legitimate users (a denial-of-service), and operators must not be blocked from monitoring in an upset.

### Password and Credential Policy

Policies should follow the site's security standard, and current guidance (for example, NIST SP 800-63B) emphasizes length and screening of known-compromised passwords over frequent forced rotation.

| Policy Element | Typical Approach |
| --- | --- |
| Minimum length | Longer is better, and many guidelines favor length over complexity rules |
| Compromised-password screening | Reject common and breached passwords where the platform supports it |
| Rotation | Rotate on suspicion of compromise, role change, or per site policy |
| Reuse prevention | Prevent immediate reuse |
| Storage | Salted, hashed with a slow algorithm. Never store plain text |
| Default accounts | Change or disable all vendor default credentials during commissioning |
| Service accounts | Separate, least-privilege, documented, and not used for interactive login |
| PIN for badge login | Short PINs are acceptable only when combined with a possession factor |

Platform capabilities for enforcing these rules differ, and older HMI products may store credentials weakly. Assess the specific product.

### Directory Integration

Integrating with Active Directory or LDAP centralizes identity and provides immediate deprovisioning.

```mermaid
sequenceDiagram
    participant Op as Operator
    participant HMI as HMI Client
    participant RT as HMI Runtime
    participant DIR as Directory (AD/LDAP)
    Op->>HMI: Enter credentials or present badge
    HMI->>RT: Authentication request
    RT->>DIR: Validate credentials, request group membership
    DIR-->>RT: Success and group list
    RT->>RT: Map directory groups to HMI roles
    RT-->>HMI: Session created with role set
    HMI-->>Op: Access granted per role
    RT->>RT: Write login event to audit trail
```

| Design Choice | Guidance |
| --- | --- |
| Group-to-role mapping | Map directory groups (for example, `HMI-Operators-Area1`) to HMI roles. Manage membership in the directory |
| Separate OT directory | Many sites run a separate domain or directory for the control network, so an IT compromise does not directly expose operations |
| Directory availability | Define fallback behavior and test it |
| Encrypted connection | Use secured directory protocols (for example, LDAPS) where supported |
| Joiner/mover/leaver process | Tie account changes to HR or contractor processes, and review periodically |

### Audit Trail and Accountability

An audit trail supports incident investigation, compliance, and operational improvement.

| Event Class | Examples |
| --- | --- |
| Authentication | Login, logout, failed login, lockout, timeout |
| Authorization changes | Role assignment, permission edit, account creation or deletion |
| Process commands | Start/stop, mode change, setpoint change, interlock bypass |
| Configuration changes | Alarm limit edits, tuning changes, recipe edits, scaling changes |
| Alarm handling | Acknowledge, shelve, suppress, out-of-service |
| Data actions | Export, deletion, annotation, manual data entry |
| System events | Project download, runtime restart, license change |

**Example: Audit Record Structure**

| Field | Example |
| --- | --- |
| Timestamp (UTC) | `2026-11-15T09:12:44Z` |
| User | `asmith` |
| Role at time of action | `Supervisor` |
| Workstation/source | `HMI-UNIT2-01` |
| Action | `Shelve alarm` |
| Object | `T-101 High Level` |
| Old value → new value | `Active → Shelved` |
| Reason | `Level transmitter under calibration` |
| Result | `Accepted` |

Requirements for a trustworthy audit trail:

- **Individual attribution**, so each entry maps to one person.
- **Tamper resistance**: users cannot edit or delete entries, and the store is protected and backed up.
- **Synchronized clocks** across HMI clients, servers, and controllers (NTP, or PTP where tighter accuracy is needed), with timestamps stored in UTC.
- **Retention** consistent with site policy and regulation.
- **Review process**: records are only useful if someone examines them periodically, including alerts for high-risk events such as repeated failed logins or configuration edits outside change windows.

### Electronic Signatures and Critical Actions

For high-consequence actions, a single click may not be sufficient control.

| Mechanism | Description | Use |
| --- | --- | --- |
| Confirmation dialog | "Confirm: start P-101?" | Prevents accidental operation |
| Reauthentication | User re-enters credentials before the action | Ensures the logged-in person is the actor |
| Reason for change | Mandatory selection or text | Documents intent |
| Second-person verification | A different authorized user approves | Separation of duties for critical changes |
| Electronic signature | Signature record linked to the action with meaning (authored, reviewed, approved) | Regulated records |

For FDA-regulated and similar environments, 21 CFR Part 11 sets requirements for electronic records and signatures, including unique user identification, audit trails, and signature manifestations. Compliance depends on the entire system, procedures, and validation, and not only on HMI features. Applicability and interpretation depend on the specific product and regulatory context.

### Network and Platform Security Considerations

Access control within the HMI is one part of a defense-in-depth design.

| Control | Purpose |
| --- | --- |
| Network segmentation (zones and conduits) | Limits which devices can reach the HMI and controllers |
| Firewalls and allow-lists | Restrict traffic to required ports and sources |
| Encrypted protocols | Protect credentials and commands in transit (for example, TLS-secured HMI web access and OPC UA with security enabled), where the platform supports it |
| Remote access gateway | Controlled, authenticated, logged entry for remote users, ideally with MFA and session recording |
| Application allow-listing | Prevents unauthorized software on HMI workstations |
| Patch and vulnerability management | Scheduled and tested updates, coordinated with operations |
| Backup and restore | Protected backups of the project, user store, and audit data |
| Removable media control | Prevents uncontrolled data transfer |
| Hardening and kiosk mode | Prevents users from leaving the HMI application to the desktop |

OPC UA supports user authentication tokens (such as username/password and certificates) and message security modes. Whether and how they are enabled depends on the server and client configuration, and disabling security for convenience removes these protections.

### Remote and Mobile Access

| Consideration | Guidance |
| --- | --- |
| Authentication strength | Require MFA for remote sessions |
| Authorization scope | Provide view-only access by default, and grant control remotely only when justified and approved |
| Session recording and logging | Record remote sessions where policy requires |
| Time-limited access | Grant access for a defined window, particularly for vendors and contractors |
| Device trust | Restrict to managed devices where practical |
| Transport security | Use encrypted tunnels and avoid direct exposure of HMI or controller ports to the internet |
| Local override | Local operators should be able to see and, if required, revoke remote sessions |

### Design Workflow

```mermaid
flowchart TD
    A["Identify users and job functions"] --> B["Define roles and areas"]
    B --> C["Build permission matrix"]
    C --> D["Choose authentication and directory design"]
    D --> E["Map roles to HMI objects, tags, and scripts"]
    E --> F["Add controller-side enforcement"]
    F --> G["Configure audit trail and time sync"]
    G --> H["Test: normal, denial, and bypass cases"]
    H --> I["Document, train, and review periodically"]
    I --> B
```

### Worked Example: Pump Station Access Design

**Requirement:** a water pump station with operators, a shift supervisor, maintenance engineers, and an IT/OT administrator.

1. **Roles:** `Viewer`, `Operator`, `Supervisor`, `Engineer`, `Administrator`.
2. **Authentication:** operators use badge plus PIN at the control room HMI. Supervisors, engineers, and administrators use directory accounts from the control-network domain. A view-only anonymous state remains available.
3. **Permissions:** start/stop and setpoints within a defined band for `Operator`. Wider setpoint authority and alarm shelving for `Supervisor`. Alarm limits and tuning for `Engineer`. User and system management for `Administrator`, with no process control.
4. **HMI enforcement:** controls disabled below the required role, and every write tagged with the authenticated user in the audit trail.
5. **Controller enforcement:** the PLC clamps nothing silently. It rejects out-of-range or out-of-mode writes using the guard logic shown earlier and returns a reason code.
6. **Critical actions:** interlock bypass requires reauthentication, a reason, and a second approver.
7. **Remote access:** vendor support through a gateway with MFA, view-only by default, time-limited, and logged.
8. **Audit and time:** all clients synchronize to a control-network NTP source, and audit records are retained per site policy.
9. **Review:** monthly review of failed logins, role changes, and bypass events, and a quarterly review of account lists.

### Testing and Validation

| Test Case | Expected Result |
| --- | --- |
| Login with valid credentials | Session created with the correct role and a log entry |
| Login with invalid credentials | Rejected, logged, and counted toward lockout policy |
| Operator attempts supervisor-only action | Control disabled or action rejected, and attempt logged |
| Hidden control bypass attempt | A direct tag write from an unauthorized client is rejected by the server or controller |
| Out-of-range write from another client | Rejected by the PLC, with a reason code |
| Inactivity timeout | Elevated session ends, view-only access and alarm visibility remain |
| Directory unavailable | Fallback behavior works as documented |
| Account disabled in directory | Access is removed in the expected time |
| Role change | New permissions take effect and old ones are removed |
| Audit trail completeness | Each test action has a record with user, time, old value, and new value |
| Audit tamper attempt | Users cannot modify or delete entries |
| Clock skew | Timestamps across systems remain consistent |
| Remote session | Requires MFA, honors role limits, and is logged |
| Emergency access | Break-glass account works, generates alerts, and is reviewed afterward |
| Concurrent login | Behavior matches policy |
| Backup restore | Users, roles, and audit data restore correctly |
| Default credentials | None remain active after commissioning |

Test on the deployed architecture (servers, clients, directory, network), because behavior can differ from a single-station development setup.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Shared operator or admin accounts | No accountability | Individual accounts and role-based access |
| Relying on hidden buttons | Unauthorized writes still possible | Enforce permissions at server and controller |
| Security only in the HMI | Other clients bypass restrictions | Layered enforcement with controller-side checks |
| Default vendor credentials left in place | Easy unauthorized access | Change or disable at commissioning, and verify |
| Over-privileged roles | Excess risk and weak separation of duties | Least privilege, and review matrices regularly |
| Administrators with full process control | Single point of misuse | Separate administrative and operational roles |
| Aggressive lockout or short timeouts on monitoring screens | Operators lose awareness | View-only access remains, and timeouts target elevated roles |
| No emergency access plan | Operators locked out in an upset | Documented, monitored break-glass procedure |
| Orphaned accounts after staff or contractor departures | Lingering access | Joiner/mover/leaver process and periodic reviews |
| Unsynchronized clocks | Unreliable audit sequencing | NTP or PTP, with UTC storage |
| Audit logs that no one reviews | Events go unnoticed | Scheduled review and alerts on key events |
| Editable or unprotected logs | Loss of evidence | Protect, back up, and restrict deletion |
| Unprotected remote access | Exposure of the control network | Gateway, MFA, segmentation, and logging |
| Weak credential storage in legacy products | Credential exposure | Assess the product, and compensate with network controls or upgrade |
| Security disabled in protocols for convenience | Credentials and commands exposed | Enable available security modes and test interoperability |

### Documentation Checklist for Access Control Design

- Security policy and standards referenced (for example, ISA/IEC 62443 and site procedures)
- User, group, and role definitions
- Permission matrix by role and area
- Authentication design, including directory integration and fallback behavior
- Password and credential policy
- Session, timeout, and emergency access procedures
- Controller-side enforcement description
- Audit trail specification, retention, and review procedure
- Electronic signature and approval workflows (where applicable)
- Remote access procedure
- Account lifecycle process (joiner, mover, leaver) and review schedule
- Test records and acceptance results
- Backup and recovery procedure for the user store and audit data
- Change history of roles, permissions, and configuration

**Conclusion**

Effective user management and access control combine identity (individual authenticated accounts, preferably tied to a central directory), authorization (role-based permissions designed around least privilege and separation of duties), and accountability (a protected, time-synchronized audit trail). Enforcement must be layered, with the HMI providing usability and traceability while the server, network, and controller provide authoritative protection. Operators must retain visibility of alarms and process state at all times, critical actions deserve confirmation, reauthentication, or second-person approval, and emergency and remote access need documented, monitored procedures. Validate the complete design on the deployed architecture, including denial and bypass scenarios, and maintain it through periodic review.

**Related Topics**

- ISA/IEC 62443 zones, conduits, and security levels
- NIST SP 800-82 guidance for OT security
- Active Directory and LDAP integration for industrial systems
- Multi-factor authentication in operations environments
- OPC UA security modes and certificate management
- 21 CFR Part 11 and electronic signatures
- Audit trail design and log management
- Secure remote access for vendors and support staff
- Controller access protection and mode key switches
- Network segmentation for control systems
- Alarm shelving authorization and alarm management security
- Backup, restore, and disaster recovery for HMI systems