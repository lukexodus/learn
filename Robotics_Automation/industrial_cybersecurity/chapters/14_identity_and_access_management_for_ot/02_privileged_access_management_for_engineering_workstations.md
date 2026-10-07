## Privileged Access Management for Engineering Workstations


An Engineering Workstation (EWS) is the host on which engineers run vendor programming and configuration suites to write control logic, download firmware, configure safety systems, tune loops, and administer field devices. Whoever controls an EWS can typically change what a process does, which makes it one of the highest-value assets in an Operational Technology (OT) environment. Privileged Access Management (PAM) is the set of policies, processes, and technologies that control, broker, monitor, and audit privileged access: administrative rights on hosts, engineering authority over controllers, and the credentials that carry them. Applied to engineering workstations, PAM answers five questions for every privileged action: who is acting, on which asset, with what authority, for how long, and with what evidence retained.

Relevant frameworks include ISA/IEC 62443 (foundational requirements FR 1 Identification and Authentication Control and FR 2 Use Control, plus 62443-3-3 and 62443-2-1 for system and program requirements), NIST SP 800-82 Rev. 3, NIST SP 800-53 (AC, IA, AU families), NERC CIP (personnel and interactive remote access requirements, where applicable), and MITRE ATT&CK for ICS. Requirement identifiers differ across editions; confirm against current publications.

### Why Engineering Workstations Are a Critical Privileged Target

| Property of the EWS | Security Consequence |
| --- | --- |
| Holds authority to change controller logic, setpoints, and configuration | Compromise translates directly into process manipulation capability |
| Stores project files, network diagrams, credentials, and license dongles | Reconnaissance and credential theft value for an adversary |
| Runs vendor suites that are often old, unpatched, and tied to specific OS versions | Broad vulnerability exposure that cannot always be remediated |
| Frequently has broad network reach to many controllers | Compromise enables wide lateral movement |
| Historically shared among engineers with generic local administrator accounts | No attribution, easy credential reuse |
| Often dual-homed or connected to corporate, vendor, or removable media paths | Bypasses segmentation |
| Used by contractors and vendors during outages and commissioning | Third-party credentials and devices enter the trust boundary |
| Can reach safety instrumented system (SIS) engineering interfaces | Potential to impair safety functions |

Adversary techniques documented in MITRE ATT&CK for ICS that PAM helps counter include Valid Accounts, Remote Services, Program Download, Modify Program, Modify Controller Tasking, Change Operating Mode, and Impair Process Control [Inference: exact technique mappings should be verified against the current ATT&CK for ICS matrix].

**Key Points**

- The EWS is both a privileged asset to protect and a privileged conduit through which controllers are changed. PAM must cover both roles.
- Standing local administrator rights, shared engineering accounts, and unrestricted network reach are the three most common weaknesses PAM addresses.
- Process safety and availability constrain how PAM is deployed: controls must not block emergency response, corrupt vendor tool licensing, or destabilize certified configurations.

### Scope of Privilege on an Engineering Workstation

Privilege exists at several layers, and each needs its own control.

| Privilege Layer | Examples | Typical Risk |
| --- | --- | --- |
| Operating system administration | Local administrator, domain admin on the EWS, ability to install software or change security settings | Malware persistence, disabling of protections, credential dumping |
| Application administration | Vendor suite administrator roles, project database administration, license and user management | Unauthorized project or user changes |
| Engineering authority over controllers | Logic download, online edits, force I/O, mode changes, firmware update | Direct process manipulation |
| Safety system engineering authority | SIS logic and parameter changes, bypass configuration | Impairment of protective functions |
| Credentials and secrets | Controller passwords, service account credentials, certificates, API keys, VPN credentials | Reuse and lateral movement |
| Network privilege | Ability to reach controller subnets, run scanners, bridge networks | Reconnaissance, pivoting |
| Physical and removable media | USB, serial/programming cables, debug ports | Malware introduction, offline tampering |

### PAM Architecture for Engineering Workstations

A mature design combines an access broker, a credential vault, hardened workstation images, network enforcement, and monitoring. The engineer reaches the EWS (or a virtual EWS) through a brokered, recorded, time-boxed session, and the EWS reaches controllers only through allow-listed paths.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560" width="900" height="560" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>PAM Architecture for Engineering Workstations (svg_diagram)</title>
<rect width="900" height="560" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">PAM Architecture for Engineering Workstations (svg_diagram)</text>
<rect x="20" y="45" width="860" height="80" fill="#eff6ff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="30" y="65" font-weight="bold">Identity and Governance</text>
<rect x="50" y="78" width="180" height="36" fill="#fff" stroke="#374151" />
<text x="140" y="101" text-anchor="middle">OT Directory + MFA</text>
<rect x="260" y="78" width="180" height="36" fill="#fff" stroke="#374151" />
<text x="350" y="101" text-anchor="middle">Access Request / Approval</text>
<rect x="470" y="78" width="180" height="36" fill="#fff" stroke="#374151" />
<text x="560" y="101" text-anchor="middle">Change Ticket System</text>
<rect x="680" y="78" width="180" height="36" fill="#fff" stroke="#374151" />
<text x="770" y="101" text-anchor="middle">Recertification</text>
<rect x="20" y="145" width="860" height="110" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="30" y="165" font-weight="bold">PAM Platform (Industrial DMZ)</text>
<rect x="50" y="180" width="180" height="60" fill="#fff" stroke="#374151" />
<text x="140" y="205" text-anchor="middle">Session Broker</text>
<text x="140" y="223" text-anchor="middle" font-size="11">JIT, policy, recording</text>
<rect x="260" y="180" width="180" height="60" fill="#fff" stroke="#374151" />
<text x="350" y="205" text-anchor="middle">Credential Vault</text>
<text x="350" y="223" text-anchor="middle" font-size="11">Injection and rotation</text>
<rect x="470" y="180" width="180" height="60" fill="#fff" stroke="#374151" />
<text x="560" y="205" text-anchor="middle">Session Recorder</text>
<text x="560" y="223" text-anchor="middle" font-size="11">Video + command logs</text>
<rect x="680" y="180" width="180" height="60" fill="#fff" stroke="#374151" />
<text x="770" y="205" text-anchor="middle">File Transfer Broker</text>
<text x="770" y="223" text-anchor="middle" font-size="11">Scan + approve</text>
<rect x="150" y="275" width="600" height="36" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="450" y="298" text-anchor="middle" font-weight="bold">Inner Firewall (allow-list: PAM to EWS pool only)</text>
<rect x="20" y="330" width="860" height="115" fill="#f0fdf4" stroke="#15803d" stroke-width="1.5" />
<text x="30" y="350" font-weight="bold">Engineering Zone (hardened EWS pool: physical or virtual, non-persistent where feasible)</text>
<rect x="60" y="365" width="230" height="65" fill="#fff" stroke="#374151" />
<text x="175" y="390" text-anchor="middle">EWS - Cell A</text>
<text x="175" y="410" text-anchor="middle" font-size="11">Allow-listed apps; no local admin</text>
<rect x="330" y="365" width="230" height="65" fill="#fff" stroke="#374151" />
<text x="445" y="390" text-anchor="middle">EWS - Cell B</text>
<text x="445" y="410" text-anchor="middle" font-size="11">Scoped to Line B controllers</text>
<rect x="600" y="365" width="260" height="65" fill="#fff" stroke="#b91c1c" stroke-width="2" />
<text x="730" y="390" text-anchor="middle">SIS Engineering Station</text>
<text x="730" y="410" text-anchor="middle" font-size="11">Separate role, key-switch, 2-person</text>
<rect x="20" y="465" width="860" height="80" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" />
<text x="30" y="485" font-weight="bold">Control Zone: Controllers (source-restricted; mode-switch; access levels)</text>
<text x="450" y="520" text-anchor="middle" font-size="12">Programming traffic accepted only from the designated EWS addresses during approved windows</text>
<line x1="450" y1="125" x2="450" y2="145" stroke="#111" stroke-width="2" />
<line x1="450" y1="255" x2="450" y2="275" stroke="#111" stroke-width="2" />
<line x1="450" y1="311" x2="450" y2="330" stroke="#111" stroke-width="2" />
<line x1="450" y1="445" x2="450" y2="465" stroke="#111" stroke-width="2" />
</svg>

### Core PAM Capabilities Applied to the EWS

#### 1. Eliminating Standing Privilege

Standing privilege means an account holds administrative or engineering authority continuously, whether or not it is in use. PAM replaces it with Just-in-Time (JIT) privilege:

- Engineers operate day to day as standard (non-administrative) users on the EWS.
- Elevation to local administrator or to controller-write authority is requested, approved, time-boxed, and automatically revoked.
- Where the vendor tool requires administrative rights to run, wrap the specific application in a controlled elevation mechanism rather than granting blanket local administrator rights.
- Local administrator passwords are unique per machine and rotated automatically (for example, with a tool like Microsoft LAPS or a PAM vault), so that a stolen local credential cannot be replayed across workstations.

#### 2. Credential Vaulting, Injection, and Rotation

- Controller passwords, service credentials, and shared device secrets are stored in a vault, not in project files, spreadsheets, or engineers' memory.
- The PAM platform injects credentials into the session so the engineer never sees or types them, reducing theft from the EWS and preventing reuse.
- Credentials are rotated after each use or on a schedule, particularly after vendor access.
- Where controllers support only a single shared password, the vault provides accountability through checkout logging and rotation, while the design compensates with strong network restriction and physical controls. Behavior depends on device capability and should be validated per model.

#### 3. Brokered, Recorded Sessions

- The engineer never connects directly to the EWS from an uncontrolled network. Access goes through a gateway and session broker in the Industrial DMZ, terminating in a protocol break.
- Sessions are recorded (screen video for graphical sessions, command and keystroke logs for shells), with recordings stored on integrity-protected, restricted storage.
- Live monitoring and termination capabilities let site staff shadow high-risk sessions.
- Recording is linked to the ticket, identity, target asset, and time window for audit.

#### 4. Strong Authentication

- MFA at the gateway and at the PAM layer; step-up authentication for high-risk actions such as logic download or SIS access.
- Prefer phishing-resistant factors (FIDO2/WebAuthn security keys, smart cards, or certificate-based authentication) over SMS or simple push approval.
- Keep OT identity isolated from the enterprise directory where practical, so that an enterprise Active Directory compromise does not automatically confer EWS or controller authority.

#### 5. Approval Workflows and Context-Aware Authorization

Privileged sessions on an EWS should depend on more than identity:

- An approved change ticket naming the asset and window.
- Plant state (for example, logic downloads only during planned shutdown or maintenance mode).
- Managed device posture where the client is a remote endpoint.
- Two-person approval for safety systems or high-consequence assets.

Conceptual policy expression:

```text
POLICY ews_engineering_session
  SUBJECT    : role IN ("Control Engineer", "Vendor-Temp")
  RESOURCE   : ews.pool = "Cell-A" AND controller.scope = ticket.assets
  ACTION     : open_privileged_session, logic_download
  CONDITIONS :
    - ticket.status = "approved" AND now WITHIN ticket.window
    - mfa.level = "phishing_resistant"
    - session.origin = "pam_broker"
    - plant.mode IN ("maintenance", "planned_shutdown")     # for logic download
    - for role "Vendor-Temp": escort_present = true AND recording = mandatory
  ON_ALLOW   : inject credentials; start recording; set auto-expiry
  ON_DENY    : log + alert + notify OT owner
```

Integrations such as plant-mode signals and ticketing depend on product APIs; validate that each source can be consumed reliably before enforcing on it.

### Hardening the Engineering Workstation

PAM is most effective on a hardened endpoint. Baseline controls:

| Control | Detail |
| --- | --- |
| Least-privilege accounts | Engineers use standard accounts; administrative tasks use separate, vaulted, JIT accounts |
| Application allow-listing | Permit only approved engineering suites and utilities (for example, Windows Defender Application Control or AppLocker); block unsigned or unknown executables |
| Dedicated purpose | No email, general web browsing, office macros, or chat clients on the EWS |
| Patch and version management | Test OS and security updates against the vendor tool compatibility matrix; apply on a defined cadence; document unpatchable systems with compensating controls |
| Credential protection | Enable credential isolation features (for example, Credential Guard on supported Windows editions), disable cached domain credentials where feasible, restrict credential caching |
| Host firewall | Inbound only from the PAM broker; outbound only to the approved controller list and required services |
| Removable media control | Disable USB storage by policy or restrict to a scanning kiosk workflow; block autorun |
| Disk and boot protection | Full-disk encryption, secure boot, BIOS/UEFI passwords, tamper-evident cases where physical risk warrants |
| Logging | Enable process creation, authentication, PowerShell/script, and driver-load logging, forwarded off-host |
| Time synchronization | Trusted time source for consistent audit trails |
| No internet egress | Route updates via an internal patch staging server |
| Anti-malware appropriate for OT | Use tools validated with the vendor suites; configure exclusions cautiously and document them |

Illustrative Windows hardening excerpts (adapt and test before deploying; availability varies by OS edition and version):

```powershell
# Restrict removable storage (conceptual policy application via registry/GPO)
# Computer Configuration > Administrative Templates > System > Removable Storage Access
#   All Removable Storage classes: Deny all access = Enabled

# Enable Credential Guard (requires supported hardware and Windows edition)
# Computer Configuration > Administrative Templates > System > Device Guard >
#   Turn On Virtualization Based Security = Enabled (with Credential Guard configured)

# Restrict who may log on locally and remotely to the EWS
# Local Security Policy > User Rights Assignment:
#   Allow log on locally               : OT-EWS-Engineers (standard users)
#   Deny log on locally                : Everyone else except break-glass
#   Allow log on through RDS           : PAM-Broker-Service (only)

# Enforce Network Level Authentication for RDP
Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp" `
    -Name "UserAuthentication" -Value 1
```

### Deployment Models for the EWS

| Model | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Persistent physical EWS | Dedicated hardware, long-lived OS installation | Simple; compatible with dongles and legacy tools | Configuration drift; persistence of compromise; harder to rebuild |
| Persistent virtual EWS | VM on hardened hypervisor | Snapshots and backups; easier recovery | Hypervisor becomes high-value target; licensing and hardware-key constraints |
| Non-persistent VDI pool (golden image) | Fresh desktop per session, discarded after use | Clean state each time; limits malware persistence | Project files and settings must live on controlled storage; licensing and tool support vary |
| Privileged Access Workstation (PAW) plus jump host | Hardened client for the engineer, brokered into EWS | Separates the engineer's endpoint from OT-facing tools | Additional infrastructure and process overhead |
| Vendor-supplied hardened appliance | Prebuilt engineering station from the OEM | Vendor-validated stack | Less control over patching and configuration; vendor lock-in |

**Key Points**

- Non-persistent images with a controlled golden image reduce persistence risk, but require careful design of where project data, licenses, and credentials reside.
- Hardware license dongles (USB security keys) and serial or vendor-specific programming interfaces may constrain virtualization; USB-over-network solutions exist but add their own risk and support limitations.
- Choose the model by asset criticality and operational constraints rather than uniformly.

### Network Enforcement Around the EWS

PAM depends on the network forcing traffic through the intended path.

```text
# Illustrative rule set (addresses and ports are examples)

# Enterprise/remote -> PAM broker (Industrial DMZ)
ALLOW  src=VPN-POOL 172.16.50.0/24   dst=PAM-GW 10.20.30.10   tcp/443

# PAM broker -> EWS pool (session brokerage only)
ALLOW  src=PAM-GW 10.20.30.10        dst=EWS-CellA 10.10.1.30   tcp/3389
ALLOW  src=PAM-GW 10.20.30.10        dst=EWS-CellB 10.10.2.30   tcp/3389

# EWS -> controllers (vendor programming ports; window-dependent where supported)
ALLOW  src=EWS-CellA 10.10.1.30      dst=PLC-A1..A6 10.10.1.11-16   tcp/44818,102   # example engineering ports
ALLOW  src=EWS-CellB 10.10.2.30      dst=PLC-B1..B4 10.10.2.11-14   tcp/44818,102

# Block engineering/management protocols from any other source
DENY   src=ANY  dst=CONTROLLERS   proto=vendor_programming|smb|rdp|ssh   LOG+ALERT
DENY   ANY -> ANY   LOG
```

Additional network measures:

- No direct enterprise-to-EWS reachability; no dual-homing that bridges IT and OT.
- Controllers restrict which source addresses may issue programming commands, using device access lists where supported.
- Passive monitoring (network TAP or SPAN feeding OT-aware detection) watches engineering protocol traffic without adding inline risk.

### Controller-Level Coordination

PAM on the workstation does not replace protection on the controller itself:

- **Key-switch and mode protection:** Require the physical switch in a specific position (for example, PROG) for logic changes on critical controllers, with the key under administrative control.
- **Access levels and passwords:** Use the lowest controller access tier that satisfies the task.
- **Secure engineering protocols:** Enable authenticated and encrypted engineering communication where firmware supports it [Inference: support varies widely by vendor and firmware generation, and many legacy controllers lack it].
- **Logic and configuration baselines:** Compare controller content to an approved baseline before and after changes to detect unauthorized modification.

```text
CHANGE FLOW (conceptual): logic download to a critical controller
  1. Ticket approved (engineering + operations + security); asset and window named
  2. PAM issues JIT entitlement; engineer authenticates with phishing-resistant MFA
  3. Brokered, recorded session to the EWS; credentials injected from the vault
  4. On-site staff move controller key-switch RUN -> PROG (event captured by monitoring)
  5. Logic downloaded via the EWS; hash of new logic recorded
  6. Post-change comparison against approved baseline; discrepancies alarmed
  7. Key-switch returned to RUN; key returned; entitlement revoked; credentials rotated
  8. Recording and logs attached to the ticket; ticket closed
```

### Special Handling of Safety System Engineering

Engineering access to safety instrumented systems requires stricter controls:

- **Dedicated SIS engineering station and role**, distinct from BPCS engineering roles, with separation of duties where organizationally feasible.
- **No routine remote write access.** Where remote is unavoidable, require on-site presence confirmation, physical key-switch, and second-person verification.
- **Management of Change and functional-safety review** before any change, aligned with IEC 61511 and ISA-TR84.00.09 guidance.
- **Independent verification** after changes (comparison to the validated baseline and appropriate proof tests).
- **Additional monitoring** for safety-logic changes, forced values, and bypass activation.

### Vendor and Third-Party Privileged Access

External engineers are a frequent source of privileged risk. Controls:

- Vendor accounts are disabled by default and enabled only for an approved, ticketed window.
- Named individuals, not shared vendor accounts; MFA required.
- Scope limited to the specific assets and functions under work.
- Escorted or observed sessions, with the ability for site staff to terminate.
- Vendor laptops do not connect to the OT network. Work occurs through the brokered EWS or a virtual desktop, with files exchanged via the scanning broker.
- Contracts specify security obligations, breach notification, and audit rights.
- Credentials rotated and entitlements revoked at session end.

### Secure File Handling for Project Files and Firmware

Project files and firmware are a primary malware delivery route to the EWS:

1. Uploads land in a DMZ staging area, never directly on the EWS.
2. Multi-engine antimalware scanning and hash or signature verification against vendor-published values.
3. Approval workflow before promotion into the engineering zone.
4. Logged transfer through an allow-listed channel.
5. Golden project repository under version control, with integrity protection and offline backups, so unauthorized changes can be detected and rolled back.

### Monitoring and Detection

| Data Source | What to Watch |
| --- | --- |
| PAM platform | Checkout events, JIT elevation, denied requests, sessions outside windows, break-glass use |
| EWS host logs | New local accounts, privilege escalation, new services, allow-list violations, credential access attempts, USB insertion |
| Network (OT-aware NDR) | Engineering commands (program download, mode change, firmware update) from unexpected sources |
| Controller telemetry | Key-switch changes, logic hash changes, forced values, controller mode changes |
| Directory/IdP | Role changes, new privileged group members, anomalous authentication |
| File transfer broker | Rejected files, hash mismatches |

Example detection logic (conceptual):

```text
RULE engineering_command_from_non_ews
  WHEN  ot_ndr.event IN ("program_download","firmware_update","mode_change")
  AND   source_ip NOT IN (approved_ews_list)
  THEN  ALERT severity=critical

RULE ews_session_without_ticket
  WHEN  pam.session.target.type = "EWS"
  AND   NOT EXISTS(ticket WHERE window CONTAINS session.start AND assets CONTAINS session.target)
  THEN  ALERT severity=high

RULE local_admin_on_ews
  WHEN  ews.event = "user_added_to_local_administrators" AND actor NOT IN (pam_service_accounts)
  THEN  ALERT severity=high

RULE logic_hash_changed_without_change_record
  WHEN  controller.logic_hash != approved_baseline_hash AND NOT EXISTS(active_change_window)
  THEN  ALERT severity=critical

RULE break_glass_used
  WHEN  pam.account.type = "break_glass"
  THEN  ALERT severity=high  ACTION=require_post_use_review
```

### Break-Glass and Emergency Access

PAM must never prevent legitimate emergency response:

- Maintain sealed, offline break-glass credentials for the EWS and controllers, stored under physical control (for example, a dual-control safe).
- Define who may invoke break-glass and under what declared conditions.
- Every use triggers alerting, automatic session recording where possible, and mandatory post-use review and credential rotation.
- Test the break-glass procedure periodically, including with the PAM platform unavailable.
- Protective and safety functions should remain independent of PAM and identity infrastructure, so an authentication outage cannot block emergency action.

### Worked Example: Onboarding a Site to Privileged EWS Access

**Starting point:** A plant has three shared engineering PCs with a common local administrator password known to twelve people, vendor remote support via a persistent VPN, and controller passwords in a spreadsheet.

**Target design and steps:**

| Step | Action | Result |
| --- | --- | --- |
| 1 | Inventory EWS assets, users, vendor paths, and controller credentials | Accurate scope; discovered a forgotten cellular modem |
| 2 | Rebuild EWS from a hardened golden image; remove local admin from engineers; deploy allow-listing | Standard-user workflows; reduced malware execution risk |
| 3 | Randomize and vault local administrator credentials per host | No shared local admin password |
| 4 | Vault controller credentials; enable injection and rotation | Engineers no longer see secrets |
| 5 | Deploy PAM broker in the Industrial DMZ; enforce MFA; place EWS behind inner firewall allow-list | Single, monitored path to the EWS |
| 6 | Retire persistent vendor VPN; implement JIT vendor role tied to tickets | Vendor access default-off, time-boxed |
| 7 | Enable session recording and forward logs to SIEM; build detections | Evidence and alerting |
| 8 | Define SIS engineering role, dedicated station, and physical key-switch procedure | Stricter safety controls |
| 9 | Document break-glass and test it | Emergency path retained |
| 10 | Establish quarterly recertification of privileged roles | Ongoing governance |

**Output (illustrative audit record after go-live):**

```text
TICKET-6042 approved (assets=PLC-A3, window=09:00-11:00, approver=ctrl.lead)
09:03 AUTH eng.lopez MFA=fido2 role=Control-Engineer
09:04 PAM  checkout local-admin ews-cella (JIT 30m) reason="install licensed plug-in"   [approved: sec.duty]
09:05 SESSION start id=b77e broker=pam-gw target=EWS-CellA recorded=yes
09:12 KEYSWITCH PLC-A3 mode=PROG (on-site: tech.cruz)
09:27 NDR  program_download src=EWS-CellA dst=PLC-A3 (rule ok: ticket 6042)
09:34 INTEGRITY plc-a3 logic hash = approved new baseline v14
09:36 KEYSWITCH PLC-A3 mode=RUN
09:37 PAM  revoke JIT elevation; rotate ews-cella local-admin credential
09:38 SESSION end id=b77e
```

### Challenges and Limitations

| Challenge | Impact | Mitigation |
| --- | --- | --- |
| Vendor tools require local administrator rights | Blanket admin conflicts with least privilege | Application-specific controlled elevation; test and document required privileges; ask vendors for least-privilege support |
| Hardware license dongles and proprietary interfaces | Limit virtualization and non-persistent images | Physical EWS with strict controls, or vetted USB-over-network solutions; plan procurement requirements |
| Legacy OS and unpatchable software | Vulnerability exposure | Network isolation, allow-listing, virtual patching, replacement roadmaps, compensating monitoring |
| Controllers with single shared passwords or no authentication | Limited per-user accountability at the device | Vault checkout logging, broker-enforced access, source restrictions, key-switch, integrity baselines |
| Availability priority | Aggressive PAM policies could block work or emergency response | Break-glass, tested fallback, independent protective functions |
| Change friction and workarounds | Engineers bypass controls | Streamlined approval, pre-approved standing windows for low-risk tasks, user-centered design |
| Vendor resistance | Third parties reluctant to use brokered sessions | Contract requirements, demonstration of workflow, phased adoption |
| Session recording volume and privacy | Storage, retention, and personal-data considerations | Retention policy, access control, legal review, selective recording where appropriate |
| Dependency on PAM availability | PAM outage blocks planned engineering | High-availability design, documented offline procedures, local break-glass |
| Complexity and cost | Slower adoption | Phase by criticality; start with highest-consequence zones |
| Small teams and night shifts | Two-person controls hard to staff | Compensating controls: recording, alerts, next-day review |

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Risk | Corrective Practice |
| --- | --- | --- |
| Shared local administrator password across EWS fleet | One theft compromises all workstations | Unique, vaulted, rotated local admin credentials |
| Engineers logged in as administrators all day | Malware runs with full privilege | Standard accounts with JIT elevation |
| Controller passwords in project files or spreadsheets | Credential exposure | Central vault with injection and rotation |
| Persistent vendor VPN straight to the EWS | Unmonitored standing access | Brokered, ticket-bound, time-boxed vendor sessions |
| EWS used for email, browsing, or general tasks | Malware entry point | Single-purpose workstation; no internet egress |
| Dual-homed EWS bridging IT and OT | Bypasses segmentation | Remove dual-homing; enforce via IDMZ and firewall |
| PAM deployed without network enforcement | Users bypass the broker | Firewall allow-lists forcing traffic through the broker |
| EWS joined to broad corporate domain with wide admin rights | Enterprise compromise pivots to OT | Isolated OT identity realm and tiered administration |
| No session recording or unreviewed recordings | No forensics or deterrence | Mandatory recording with sampled or triggered review |
| Skipping controller-side controls | EWS compromise directly reprograms devices | Key-switch, access levels, source restriction, baselines |
| Treating SIS engineering like ordinary engineering | Impairment of safety functions | Dedicated role, physical controls, second-person verification |
| Untested break-glass | Emergency delays or improvised bypass | Documented, drilled, and reviewed emergency access |
| Permanent standing access "for convenience" | Privilege creep | JIT with automatic expiry; periodic recertification |
| Unscanned removable media and files | Malware introduction | Brokered file transfer with scanning and hash verification |

### Standards and Framework Alignment

- **ISA/IEC 62443-3-3:** System requirements including SR 1.x (identification and authentication), SR 2.x (use control, authorization enforcement, least privilege), and audit-related requirements; relevant to privileged EWS access design.
- **ISA/IEC 62443-2-1 and 62443-2-4:** Security program requirements and service provider requirements, applicable to vendor and integrator access to engineering assets.
- **ISA/IEC 62443-4-2:** Component requirements that inform what engineering software and devices should support (for example, strong authentication, role-based authorization, audit logging).
- **NIST SP 800-82 Rev. 3:** Guidance on securing OT, including remote access, engineering workstation protection, and privileged account control.
- **NIST SP 800-53 (AC-2, AC-5, AC-6, IA-2, IA-5, AU families):** Account management, separation of duties, least privilege, authentication, and audit controls commonly mapped to PAM.
- **NERC CIP-004, CIP-005, CIP-007 (where applicable):** Personnel access authorization, interactive remote access through intermediate systems with multi-factor authentication, and system security management for the bulk electric system.
- **IEC 61511 and ISA-TR84.00.09:** Safety lifecycle and cybersecurity considerations for SIS engineering access and change control.
- **MITRE ATT&CK for ICS:** Adversary techniques (Valid Accounts, Program Download, Modify Program, Change Operating Mode) that guide detection and PAM control selection.
- **CISA guidance:** Joint advisories on securing remote access and hardening OT environments, including engineering workstation and vendor access recommendations.

Requirement identifiers and text differ across revisions and jurisdictions; consult current editions for design and audit.

### Implementation Checklist

1. Inventory all engineering workstations, engineering software, controller credentials, vendor access paths, and privileged accounts; identify shared and generic credentials.
2. Classify assets and functions by consequence; prioritize SIS and other high-consequence zones.
3. Isolate OT identity and deploy MFA (phishing-resistant for privileged roles).
4. Deploy a PAM platform in the Industrial DMZ with credential vaulting, session brokering, JIT elevation, and session recording.
5. Rebuild EWS from hardened golden images; remove standing local administrator rights; deploy application allow-listing and removable-media controls.
6. Randomize and vault local administrator and controller credentials; enable injection and rotation after use.
7. Enforce the path at the network: EWS reachable only from the PAM broker; controllers accept engineering traffic only from designated EWS; block dual-homing.
8. Integrate change tickets, approval workflows, and (where feasible) plant-mode conditions into authorization for privileged sessions.
9. Coordinate with controller-side controls: key-switches, access levels, source restrictions, and logic baselines.
10. Establish dedicated SIS engineering roles, stations, and physical and two-person procedures.
11. Implement vendor access as default-disabled, ticket-bound, escorted, and recorded; retire persistent tunnels.
12. Build a brokered file-transfer workflow with scanning, hash verification, and a golden repository with offline backups.
13. Forward PAM, host, network, and controller telemetry to the SIEM; implement detections for out-of-window sessions, unauthorized programming sources, and baseline drift.
14. Define, seal, and test break-glass access; ensure protective functions are independent of PAM and identity systems.
15. Run recertification, joiner-mover-leaver, and privileged session review on a defined schedule; measure coverage and revise based on incidents and exercises.

### Conclusion

Privileged access management for engineering workstations concentrates on the point where cyber authority becomes physical authority: the ability to change how controllers behave. By eliminating standing privilege, vaulting and rotating credentials, brokering and recording sessions through the Industrial DMZ, hardening the workstation image, restricting network paths, and coordinating with controller-side protections such as key-switches and logic baselines, organizations turn an open-ended risk into a small number of controlled, auditable, time-boxed actions. Safety-system engineering, vendor access, and emergency procedures need explicitly stricter governance, and the whole program must respect availability and safety constraints, with break-glass paths tested and protective functions kept independent of identity infrastructure. Sustained effectiveness depends on lifecycle discipline: recertification, monitoring, exercises, and continuous refinement.

**Related Topics**

- Jump hosts and engineering access control
- Role-based access control in industrial systems
- Just-in-time access and credential rotation for OT
- Hardened golden images and application allow-listing for OT endpoints
- Controller integrity monitoring, logic baselining, and key-switch procedures
- Vendor and third-party remote access governance
- Secure file transfer and removable media control in OT
- Safety instrumented system engineering access and management of change
- Break-glass and emergency access design
- Detecting Valid Accounts and Program Download abuse (MITRE ATT&CK for ICS)