## Vendor and Third Party Remote Access Governance


Vendor and third-party remote access governance is the combination of policy, contractual obligations, risk management, technical controls, and operational oversight that determines how external parties (equipment manufacturers, system integrators, maintenance contractors, managed service providers, software vendors, consultants, and outsourced operators) reach an asset owner's Operational Technology (OT) environment. Technical controls such as jump hosts, MFA, and session recording are necessary, but they only work reliably when they sit inside a governance framework that decides who may be granted access, for what purpose, under which conditions, with what evidence retained, and how the arrangement is reviewed and ended.

Third-party access deserves distinct treatment from employee access. External parties operate under different employment and legal relationships, use endpoints the asset owner does not manage, may serve many customers with shared tooling and staff, and often hold deep system knowledge and elevated privileges. Historical industrial incidents and advisories repeatedly involve persistent vendor connections, shared support credentials, and remote-support tools left exposed, and in supply-chain compromises a trusted vendor's own environment becomes the entry point. Governance therefore addresses both the access path and the vendor's security posture.

Relevant references include ISA/IEC 62443-2-4 (security program requirements for IACS service providers), 62443-2-1 (asset owner security program), 62443-3-3 (system requirements), NIST SP 800-82 Rev. 3, NIST SP 800-53 (AC, PS, SA, SR families), NIST SP 800-161 (cybersecurity supply chain risk management), NERC CIP-005 (interactive remote access) and CIP-013 (supply chain risk management) where applicable, and CISA guidance on securing remote access to OT. Requirement identifiers and applicability differ across editions and jurisdictions; confirm against current publications.

### Why Third-Party Access Is a Distinct Governance Problem

| Characteristic | Governance Implication |
| --- | --- |
| Asset owner does not manage the vendor endpoint | Cannot assume patching, EDR, or hardening; must not let vendor devices touch the OT network directly |
| Vendor staff turnover and multi-customer work | Accounts and tokens must be individually attributed and promptly revoked; shared vendor accounts defeat accountability |
| Deep privilege needed for support tasks | Access must be scoped to specific assets and functions and time-boxed |
| Convenience pressure (fast fault resolution during outages) | Controls must be efficient enough that people do not bypass them |
| Persistent, always-on connections negotiated years ago | Legacy site-to-site VPNs, modems, and remote-support tools may be undocumented |
| Contracts predate cyber requirements | Security obligations, notification duties, and audit rights may be absent |
| Nested subcontractors (fourth parties) | Risk extends beyond the direct vendor |
| Software and firmware supplied by the vendor | Access governance must connect to supply chain and update integrity controls |
| Regulatory and safety exposure remains with the asset owner | Outsourcing the work does not outsource accountability |
| Multiple business units engage vendors independently | Fragmented approval leads to inconsistent access and orphaned paths |

**Key Points**

- Default posture is deny: vendor access is disabled until a specific, approved need opens it, and closes again afterward.
- The asset owner remains accountable for everything a vendor does inside the environment.
- Governance covers the full lifecycle: due diligence, contracting, onboarding, access provisioning, operation, monitoring, review, and offboarding.

### Governance Framework Overview

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560" width="900" height="560" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Third-Party Remote Access Governance Lifecycle (svg_diagram)</title>
<rect width="900" height="560" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Third-Party Remote Access Governance Lifecycle (svg_diagram)</text>
<rect x="20" y="45" width="860" height="75" fill="#eff6ff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="30" y="65" font-weight="bold">Policy and Oversight</text>
<text x="450" y="95" text-anchor="middle" font-size="12">Executive sponsor, joint IT/OT/security/procurement/legal ownership, risk appetite, exception process</text>
<rect x="20" y="140" width="165" height="120" fill="#fef3c7" stroke="#b45309" />
<text x="102" y="165" text-anchor="middle" font-weight="bold">1. Due Diligence</text>
<text x="102" y="188" text-anchor="middle" font-size="11">Risk tiering</text>
<text x="102" y="205" text-anchor="middle" font-size="11">Security assessment</text>
<text x="102" y="222" text-anchor="middle" font-size="11">62443-2-4 alignment</text>
<rect x="200" y="140" width="165" height="120" fill="#fef3c7" stroke="#b45309" />
<text x="282" y="165" text-anchor="middle" font-weight="bold">2. Contracting</text>
<text x="282" y="188" text-anchor="middle" font-size="11">Security clauses</text>
<text x="282" y="205" text-anchor="middle" font-size="11">Notification duties</text>
<text x="282" y="222" text-anchor="middle" font-size="11">Audit rights</text>
<rect x="380" y="140" width="165" height="120" fill="#fef3c7" stroke="#b45309" />
<text x="462" y="165" text-anchor="middle" font-weight="bold">3. Onboarding</text>
<text x="462" y="188" text-anchor="middle" font-size="11">Named individuals</text>
<text x="462" y="205" text-anchor="middle" font-size="11">Training, NDAs</text>
<text x="462" y="222" text-anchor="middle" font-size="11">Token enrollment</text>
<rect x="560" y="140" width="165" height="120" fill="#fef3c7" stroke="#b45309" />
<text x="642" y="165" text-anchor="middle" font-weight="bold">4. Access Operation</text>
<text x="642" y="188" text-anchor="middle" font-size="11">Ticket-bound JIT access</text>
<text x="642" y="205" text-anchor="middle" font-size="11">Brokered, recorded</text>
<text x="642" y="222" text-anchor="middle" font-size="11">Escort / shadowing</text>
<rect x="740" y="140" width="140" height="120" fill="#fef3c7" stroke="#b45309" />
<text x="810" y="165" text-anchor="middle" font-weight="bold">5. Review</text>
<text x="810" y="188" text-anchor="middle" font-size="11">Recertification</text>
<text x="810" y="205" text-anchor="middle" font-size="11">Session review</text>
<text x="810" y="222" text-anchor="middle" font-size="11">Performance</text>
<line x1="185" y1="200" x2="200" y2="200" stroke="#111" stroke-width="2" />
<line x1="365" y1="200" x2="380" y2="200" stroke="#111" stroke-width="2" />
<line x1="545" y1="200" x2="560" y2="200" stroke="#111" stroke-width="2" />
<line x1="725" y1="200" x2="740" y2="200" stroke="#111" stroke-width="2" />
<rect x="20" y="285" width="860" height="140" fill="#f0fdf4" stroke="#15803d" stroke-width="1.5" />
<text x="30" y="305" font-weight="bold">Technical Enforcement (supports the governance decisions)</text>
<rect x="50" y="320" width="180" height="90" fill="#fff" stroke="#374151" />
<text x="140" y="345" text-anchor="middle">Access Broker / PAM</text>
<text x="140" y="365" text-anchor="middle" font-size="11">MFA, JIT, credential</text>
<text x="140" y="380" text-anchor="middle" font-size="11">injection, recording</text>
<rect x="260" y="320" width="180" height="90" fill="#fff" stroke="#374151" />
<text x="350" y="345" text-anchor="middle">Segmentation</text>
<text x="350" y="365" text-anchor="middle" font-size="11">IDMZ, allow-list rules,</text>
<text x="350" y="380" text-anchor="middle" font-size="11">asset-scoped conduits</text>
<rect x="470" y="320" width="180" height="90" fill="#fff" stroke="#374151" />
<text x="560" y="345" text-anchor="middle">File and Software Control</text>
<text x="560" y="365" text-anchor="middle" font-size="11">Scan, hash verify,</text>
<text x="560" y="380" text-anchor="middle" font-size="11">approve, baseline</text>
<rect x="680" y="320" width="180" height="90" fill="#fff" stroke="#374151" />
<text x="770" y="345" text-anchor="middle">Monitoring</text>
<text x="770" y="365" text-anchor="middle" font-size="11">SIEM, OT NDR, alerts,</text>
<text x="770" y="380" text-anchor="middle" font-size="11">integrity checks</text>
<rect x="20" y="445" width="860" height="95" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="30" y="465" font-weight="bold">Termination and Incident Handling</text>
<text x="450" y="495" text-anchor="middle" font-size="12">Automatic expiry, offboarding checklist, emergency kill switch, credential rotation,</text>
<text x="450" y="515" text-anchor="middle" font-size="12">vendor-incident notification handling, post-engagement review</text>
</svg>

### Phase 1: Risk Tiering and Due Diligence

Not every vendor warrants the same rigor. Tier third parties by the consequence and exposure of their access.

| Tier | Typical Access | Example | Governance Intensity |
| --- | --- | --- | --- |
| Tier 1 (Critical) | Privileged engineering access to safety or high-consequence control systems; ability to change logic or firmware | DCS/SIS integrator, turbine OEM performing remote tuning | Highest: full due diligence, contractual audit rights, on-site presence for safety changes, two-person control, per-session approval |
| Tier 2 (High) | Privileged access to non-safety control assets or servers | PLC vendor support, SCADA vendor maintenance | Strong: JIT access, brokered and recorded sessions, escorted, ticket-bound |
| Tier 3 (Moderate) | Read-only diagnostics, monitored access to limited assets | Condition-monitoring service, remote analytics | Standard: scoped read-only access, monitoring, periodic review |
| Tier 4 (Low) | No OT access; data receipt only via one-way export | Reporting or benchmarking service | Basic: contractual controls, data-flow review |

Due diligence questions and evidence (adapt to tier):

- Does the vendor operate under a recognized security framework, and can it show conformance to ISA/IEC 62443-2-4 (service provider security) or 62443-4-1 (secure product development) through certification or independent assessment?
- How are vendor personnel vetted, trained, and offboarded, and how are their endpoints managed and hardened?
- How does the vendor secure remote-support tooling, and does it use multi-tenant infrastructure that mixes customers?
- What is the vendor's vulnerability disclosure, incident response, and customer notification process?
- What subcontractors (fourth parties) have access, and how are they governed?
- How are software, firmware, and updates built, signed, and delivered, and are SBOMs provided?
- What is the history of security incidents affecting customers?

### Phase 2: Contracting and Legal Controls

Contracts turn expectations into enforceable obligations. Security terms should be negotiated at procurement rather than retrofitted.

| Clause Area | Typical Content |
| --- | --- |
| Access conditions | Access only through the asset owner's approved brokered mechanism; no direct connections, modems, or unapproved remote-support tools; no vendor devices on the OT network |
| Individual accountability | Named personnel only; no shared accounts or tokens; prompt notice of staff changes |
| Authentication | MFA required, with stated authenticator types; credential handling rules |
| Least privilege and scope | Access limited to specified assets and functions and approved windows |
| Endpoint security | Minimum security standards for vendor endpoints (patching, anti-malware, disk encryption, no shared or personal devices for OT access) |
| Personnel security | Background screening where lawful and appropriate, confidentiality agreements, security awareness training |
| Subcontractors | Flow-down of security requirements; prior approval and notice of fourth-party access |
| Software and firmware integrity | Signed releases, hash publication, SBOM delivery, vulnerability notification |
| Incident notification | Timely notification of vendor-side security incidents that could affect the customer (define timeframes) |
| Audit and inspection | Right to review session recordings, logs, and, for higher tiers, to assess vendor security controls |
| Data handling | Rules for engineering data, project files, and any data copied out; retention and return or destruction |
| Change and maintenance procedures | Adherence to the asset owner's management-of-change process |
| Liability and remedies | Allocation of responsibility and remedies for security failures, consistent with legal advice |
| Termination | Revocation of access, return of credentials and materials, and post-termination obligations |
| Regulatory compliance | Obligations tied to applicable regulations (for example, NERC CIP, NIS2, or sector-specific rules) |

Contract language and enforceability vary by jurisdiction; legal counsel should review templates.

### Phase 3: Onboarding

Before any access is granted:

1. **Register the vendor and each individual** in an authoritative inventory with a business owner (an internal sponsor accountable for the relationship).
2. **Verify identity** of each named individual through a defined process (for example, verified through the vendor's designated security contact plus in-person or strong remote verification).
3. **Complete required training and acknowledgments** (site safety, security policy, acceptable use).
4. **Enroll authenticators** (hardware tokens, FIDO2 keys, or certificates) under controlled enrollment with out-of-band confirmation.
5. **Assign a role** from the vendor role catalog, scoped to assets and functions, but leave the account disabled by default.
6. **Document the approved access methods** and prohibit alternatives.
7. **Record data-handling and confidentiality commitments.**

### Phase 4: Technical Access Architecture for Third Parties

The reference architecture forces every vendor session through a brokered, monitored path that terminates in the Industrial DMZ; the vendor never receives routable access to the control network.

| Control | Purpose | Notes |
| --- | --- | --- |
| Industrial DMZ and protocol break | Terminate the vendor connection outside the control zone and re-originate inward | No direct enterprise-to-control paths |
| Remote access gateway with MFA | Authenticate vendor users before any session | Prefer phishing-resistant or hardware OTP methods; avoid SMS |
| Jump host / PAM broker | Single monitored hop; credential injection and rotation | Vendor never sees device passwords |
| Just-in-time entitlements | Access exists only for the approved window | Automatic expiry |
| Asset-scoped firewall rules | Only the specified assets and ports, only from the broker | Rules tied to the ticket where the platform supports it |
| Session recording and live shadowing | Evidence and real-time oversight | Site staff can terminate |
| Clipboard, drive, and device redirection disabled | Prevent uncontrolled data transfer | Use brokered file transfer instead |
| Brokered file transfer | Scan and approve uploads and downloads | Hash verification against vendor manifests |
| No vendor-owned devices on OT network | Prevent unmanaged endpoints | Vendor works through the brokered desktop or a managed loaner |
| Separate vendor identity and roles | Distinct from employee roles | Default-disabled accounts |
| Monitoring and detection | Alert on out-of-window, off-scope, and anomalous activity | SIEM correlation with tickets |

(Where the vendor uses its own remote-support product, that tooling should be replaced by, or tunneled through, the asset owner's broker. Vendor-controlled inbound connections, persistent reverse tunnels, and always-on cellular gateways are the exposures governance most often needs to eliminate.)

#### Access Models Compared

| Model | Description | Assessment |
| --- | --- | --- |
| Persistent site-to-site VPN to vendor | Always-on tunnel | Highest risk; unmonitored standing path; generally discouraged |
| Vendor-installed remote-support agent on OT hosts | Vendor tool with vendor-controlled cloud relay | High risk; opaque and difficult to audit; avoid or strictly contain |
| Vendor VPN to a DMZ landing zone | Tunnel ends in the DMZ, then brokered | Acceptable if paired with MFA, JIT, and recording |
| Clientless brokered access (HTML5 gateway) | Browser-rendered RDP/SSH/VNC | Strong: no network-level access for the vendor endpoint |
| PAM-brokered JIT sessions | Ticket-bound, recorded, credential-injected | Preferred for privileged support |
| Escorted on-site work | Vendor staff physically present | Strongest for safety-critical changes; still requires device and media control |
| Offline/data-diode-based support | One-way telemetry export; support via staged files | Appropriate for very high-consequence zones |

### Phase 5: Operational Workflow for a Vendor Session

```mermaid
sequenceDiagram
    participant V as Vendor Technician
    participant S as Internal Sponsor / OT Owner
    participant T as Ticketing and Approval
    participant P as PAM / Access Broker
    participant G as Gateway (MFA)
    participant A as OT Asset
    participant M as SIEM / Monitoring

    V->>T: Submit request (assets, window, task, justification)
    T->>S: Route for approval (risk tier drives approvers)
    S->>T: Approve; require escort and safety review if Tier 1/2
    T->>P: Provision time-boxed, asset-scoped entitlement
    V->>G: Authenticate with MFA
    G->>P: Brokered session request
    P->>P: Verify ticket, window, role, scope
    P->>A: Credential-injected session (allow-listed port only)
    P->>M: Stream session metadata and recording index
    Note over S,A: Escort shadows session; may terminate at any time
    P->>M: Log file transfers, commands, mode changes
    T->>P: Window expires or task closed
    P->>A: Revoke entitlement, rotate credentials
    P->>M: Archive recording linked to ticket
    S->>T: Post-work review and close-out
```

Illustrative policy for a Tier 2 vendor session (conceptual; product syntax varies):

```text
POLICY vendor_session
  SUBJECT    : role = "Vendor-Temp" AND identity.named = true AND vendor.status = "active"
  RESOURCE   : assets = ticket.assets ONLY
  ACTION     : open_session(rdp|ssh|vendor_engineering_protocol)
  CONDITIONS :
    - ticket.status = "approved" AND now WITHIN ticket.window
    - mfa.level IN ("fido2","hw_otp")
    - escort.assigned = true            # Tier 1/2
    - session.origin = "pam_broker"
    - device_redirection = "disabled"
    - file_transfer = "brokered_only"
  ON_ALLOW   : inject credential; record; auto-expire at window end
  ON_DENY    : log + alert + notify sponsor
  ON_END     : revoke entitlement; rotate credential; archive recording
```

### Phase 6: Monitoring, Logging, and Evidence

| Evidence Type | Purpose |
| --- | --- |
| Authentication logs (gateway, IdP, PAM) | Who authenticated, when, with which factor |
| Session recordings and command logs | Reconstruct actions; support audit and incident response |
| Ticket and approval records | Link each session to an authorized need |
| Firewall and conduit logs | Verify that only scoped flows occurred; detect denied attempts |
| OT network detection events | Identify engineering commands (program download, mode change, firmware update) and their source |
| File transfer records | Track what entered or left, with hashes and scan results |
| Configuration and logic integrity comparisons | Confirm post-change state matches the approved baseline |
| Break-glass and exception records | Accountability for emergency use |

Example detection logic (conceptual):

```text
RULE vendor_session_without_ticket
  WHEN  session.role = "Vendor-Temp"
  AND   NOT EXISTS(ticket WHERE window CONTAINS session.start AND assets CONTAINS session.target)
  THEN  ALERT severity=high  ACTION=terminate_session

RULE vendor_off_scope_access
  WHEN  session.role = "Vendor-Temp" AND session.target NOT IN ticket.assets
  THEN  ALERT severity=critical  ACTION=block

RULE persistent_vendor_connection_detected
  WHEN  flow.src IN (known_vendor_networks) AND flow.duration > 24h AND NOT via(pam_broker)
  THEN  ALERT severity=critical

RULE vendor_engineering_command_no_escort
  WHEN  ot_ndr.event IN ("program_download","firmware_update","mode_change")
  AND   session.role = "Vendor-Temp" AND escort.present = false
  THEN  ALERT severity=critical

RULE logic_hash_changed_post_vendor_session
  WHEN  controller.logic_hash != approved_baseline AND session.ended_recently(vendor)
  THEN  ALERT severity=high  ACTION=open_integrity_review
```

### Phase 7: Periodic Review and Recertification

| Activity | Purpose | Frequency (guidance) |
| --- | --- | --- |
| Vendor access recertification | Sponsors confirm each vendor individual and role is still needed | Periodic, for example quarterly for privileged tiers |
| Contract and clause review | Confirm security terms remain adequate and enforced | At renewal and after significant incidents |
| Session recording sampling and review | Verify sessions match approved tasks; detect misuse | Continuous or sampled; full review for Tier 1 |
| Access path inventory audit | Discover undocumented modems, VPNs, cellular routers, and remote-support tools | Periodic, using network scanning approved for OT and physical inspection |
| Vendor performance and posture reassessment | Reassess due diligence evidence and incident history | Annually or on trigger |
| Dormant account cleanup | Remove unused vendor accounts and tokens | Periodic |
| Subcontractor review | Confirm fourth-party governance | With each engagement change |
| Exercise and tabletop testing | Test response to vendor-originated compromise | Annually |

### Phase 8: Offboarding and Termination

- Disable and remove vendor accounts, tokens, certificates, and VPN or gateway entitlements immediately on contract end, engagement completion, or personnel departure.
- Rotate any credentials the vendor could have known or that were shared, including device passwords, service accounts, and API keys.
- Remove vendor remote-support software, dormant tunnels, and firewall rules; verify by scanning and configuration review.
- Retrieve or confirm destruction of engineering data, project files, and documentation per the contract.
- Confirm return of loaned equipment and removal of vendor devices.
- Record closure and archive evidence for audit.

Emergency termination capability (a "kill switch") should allow the site to sever all vendor access immediately, with documented authority for who may invoke it and the process safety implications reviewed in advance.

### Special Cases

#### Managed Service Providers and Outsourced Operations

Where a provider operates the OT environment (monitoring, patching, or full operations), privileged access is continuous rather than episodic. Additional considerations:

- Distinguish routine automated access (service accounts, agents) from human interactive access and govern each.
- Segregate the provider's management plane; do not allow provider tooling to span the customer's zone boundaries unmediated.
- Require tenant isolation in multi-customer provider platforms and evidence of it.
- Define service-level and security-level obligations together, and monitor the provider's actions with independent logging held by the asset owner.

#### Safety System Access

Vendor access to Safety Instrumented Systems warrants the strictest handling: on-site presence, physical key-switch control, second-person verification, management of change and functional-safety review, and no routine remote write. Coordinate with IEC 61511 and ISA-TR84.00.09 practices.

#### Emergency Vendor Support

Outages create pressure for fast, informal access. Provide a defined expedited path (pre-approved emergency role, streamlined approval by an on-call authority, mandatory recording, and post-event review) so speed does not become a reason to bypass controls.

#### Vendor Software and Firmware Delivery

Connect access governance to update integrity: verify signatures and hashes against published values, scan in a DMZ staging area, test in a non-production environment where feasible, and compare controller state to baselines after updates. See related supply chain controls under Secure by Design practices.

#### Cloud-Based Vendor Monitoring and Remote Services

Vendor cloud platforms that ingest OT data or issue commands introduce continuous connectivity. Prefer one-way data export (for example, through a unidirectional gateway) for monitoring, and treat any inbound command channel as privileged access requiring the full governance stack.

### Roles and Responsibilities

| Role | Responsibility |
| --- | --- |
| Executive sponsor | Sets risk appetite, resources the program, resolves conflicts |
| Internal relationship owner (sponsor) | Accountable for the vendor's business need, approves access, participates in recertification |
| OT/plant manager | Approves work windows and operational impact; authorizes escorts |
| OT security team | Defines controls, operates monitoring, reviews recordings and alerts |
| IT security | Provides identity and infrastructure integration; coordinates enterprise controls |
| Procurement and legal | Embed security terms; manage contract lifecycle and remedies |
| Functional safety engineer | Reviews changes affecting safety functions |
| Escort / on-site supervisor | Observes sessions and can terminate; validates physical actions |
| Vendor security contact | Vendor-side accountability for personnel, endpoints, and incident notification |
| Internal audit / compliance | Independent verification of governance effectiveness |

### Metrics and Continuous Improvement

| Metric | Meaning |
| --- | --- |
| Percentage of vendor sessions brokered, recorded, and ticket-bound | Coverage of the control |
| Number of standing or unbrokered vendor connections | Residual exposure (target: zero) |
| Vendors with current security assessment and contractual clauses | Governance completeness |
| Mean time to revoke access after engagement end or personnel change | Offboarding effectiveness |
| Count of shared or generic vendor accounts | Accountability gaps |
| Alerts for out-of-window or off-scope vendor activity, and time to respond | Detection effectiveness |
| Findings from access path inventory audits | Discovery of shadow paths |
| Percentage of Tier 1/2 vendors with recertification completed on schedule | Review discipline |
| Exercise outcomes | Preparedness for vendor-originated incidents |

### Worked Example: Retiring a Persistent Vendor Tunnel

**Starting point:** A turbine OEM maintains an always-on IPsec tunnel from its operations center to the plant control network, using a shared support account, established a decade ago. No ticketing, no session records, and the contract has no security terms.

**Governance actions:**

| Step | Action | Outcome |
| --- | --- | --- |
| 1 | Inventory and classify: identify the tunnel, the reachable assets, and the business owner; tier the vendor as Tier 1 because of privileged access to turbine controls | Ownership and risk level established |
| 2 | Assess: request the vendor's security evidence and personnel list; review incident history | Gaps documented |
| 3 | Renegotiate: add security clauses (named personnel, MFA, brokered access only, incident notification, audit rights, subcontractor controls) at the next renewal and via an amendment | Enforceable obligations |
| 4 | Build the replacement: brokered access through the Industrial DMZ with hardware-token MFA, JIT entitlements, asset-scoped rules to the turbine controllers only, session recording, escort requirement | Controlled path ready |
| 5 | Migrate and test with a non-critical support task under observation | Validated workflow |
| 6 | Decommission the tunnel: remove firewall rules and VPN configuration, rotate the shared support password, verify by scan | Standing path eliminated |
| 7 | Operate and review: ticket-bound sessions, monthly recording sampling, quarterly recertification | Sustained governance |

**Output (illustrative record after go-live):**

```text
VENDOR-REG  TurbineCo  tier=1  sponsor=plant.eng.mgr  contract-security-addendum=signed
TICKET-8801 approved (asset=TURB-CTRL-2, window=Tue 13:00-15:00, escort=op.reyes, safety-review=done)
13:01 AUTH vendor.akhan factor=fido2 result=success
13:02 SESSION start id=e93a broker=pam-gw target=TURB-CTRL-2 recorded=yes escort=op.reyes
13:20 FILE turbine_tuning_v7.cfg sha256 verified vs vendor manifest; scan=clean; promoted
13:34 KEYSWITCH TURB-CTRL-2 mode=PROG (on-site: op.reyes)
14:05 KEYSWITCH TURB-CTRL-2 mode=RUN
14:12 INTEGRITY controller config hash matches approved baseline v9
14:15 SESSION end id=e93a; entitlement revoked; device credential rotated
LEGACY-TUNNEL decommissioned; firewall rule removed; scan confirms no listener
```

### Challenges and Limitations

| Challenge | Impact | Mitigation |
| --- | --- | --- |
| Vendor resistance to brokered access | Delays adoption; requests for direct tunnels | Contract requirements, demonstrate the workflow, phased migration, executive support |
| Vendor tools that require direct connectivity or specific ports | Compatibility problems with brokers | Test with the vendor; use approved protocol proxies; segregated support enclave; escorted on-site alternative |
| Multi-tenant vendor platforms | Cross-customer exposure | Require tenant isolation evidence; prefer one-way data export |
| Emergency pressure | Informal bypass | Expedited but controlled emergency path with post-event review |
| Small sites with limited staff | Difficult to provide escorts and approvals | Remote shadowing, on-call approval authority, compensating recording and review |
| Legacy contracts without security terms | No leverage | Amend at renewal; use procurement policy for new work; risk-accept and compensate meanwhile |
| Shadow paths (modems, cellular routers, vendor-installed tools) | Unknown exposure | Periodic path inventory audits; physical inspection; network discovery approved for OT |
| Fourth-party (subcontractor) risk | Unknown personnel and tooling | Flow-down clauses, notification, approval rights |
| Evidence volume | Recording storage and review burden | Tiered retention, risk-based sampling, automated analytics |
| Privacy and legal constraints | Recording and personnel screening restrictions | Legal review; retention limits; regional compliance |
| Jurisdictional and export considerations | Restrictions on cross-border access or data | Legal review; region-restricted access and data handling |
| Availability dependency on the broker | Outage blocks support | High availability; documented fallback; on-site work; break-glass |
| Vendor security posture cannot be verified fully | Residual risk | Assume breach of the vendor; rely on brokered path, least privilege, monitoring, and integrity checks |

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Risk | Corrective Practice |
| --- | --- | --- |
| Persistent always-on vendor VPN | Unmonitored standing access | JIT, ticket-bound, time-boxed sessions via the broker |
| Shared vendor accounts or tokens | No accountability; hard to revoke | Named individuals with individual authenticators |
| Vendor laptops connected to the OT network | Unmanaged endpoint inside the trust boundary | Brokered desktop or managed loaner; no vendor devices on OT |
| Vendor-controlled remote-support agents on OT hosts | Opaque, vendor-relayed access | Replace with the asset owner's broker or contain and monitor tightly |
| Contracts with no security terms | No enforceable obligations | Standard security addendum; negotiate at procurement and renewal |
| Access approved once and never reviewed | Privilege and account sprawl | Recertification and expiry |
| No business owner for the vendor relationship | Orphaned access | Named internal sponsor accountable for each vendor |
| Treating all vendors the same | Over- or under-control | Risk tiering with proportionate controls |
| Trusting vendor self-attestation without evidence | False assurance | Independent assessment, certification evidence, audit rights |
| Recordings collected but never reviewed | No detection value | Risk-based review and automated analytics |
| Ignoring subcontractors | Hidden access paths | Flow-down and approval requirements |
| Allowing device or clipboard redirection in vendor sessions | Uncontrolled data and malware transfer | Disable redirection; use brokered file transfer |
| Remote vendor changes to safety systems without on-site controls | Impairment of protective functions | On-site presence, key-switch, two-person verification, MOC |
| Skipping post-engagement credential rotation | Residual vendor knowledge of secrets | Rotate on session end and at engagement close |
| No emergency path | Improvised bypasses during outages | Defined expedited process with mandatory review |
| Assuming cyber liability transfers to the vendor | Asset owner remains accountable for consequences | Retain oversight, controls, and independent evidence |

### Standards and Framework Alignment

- **ISA/IEC 62443-2-4:** Security program requirements for IACS service providers; a primary source for evaluating and contracting with integrators and maintenance providers.
- **ISA/IEC 62443-2-1:** Asset owner security management program, including third-party and remote access policy.
- **ISA/IEC 62443-3-3 and 62443-4-2:** System and component requirements (identification and authentication, use control, audit) that vendor access architecture must satisfy.
- **ISA/IEC 62443-4-1:** Secure product development lifecycle, relevant to assessing vendors as product suppliers.
- **NIST SP 800-82 Rev. 3:** OT security guidance including remote access and third-party considerations.
- **NIST SP 800-53 (AC-17, AC-2, PS-7, SA-9, SR families) and NIST SP 800-161:** Remote access, external personnel security, external system services, and supply chain risk management.
- **NERC CIP-005, CIP-004, and CIP-013 (where applicable):** Interactive remote access through intermediate systems with MFA, personnel access, and supply chain risk management, including vendor remote access provisions.
- **CISA guidance and joint advisories:** Recommendations on securing remote access to OT and managing third-party risk.
- **EU NIS2 and sector regulations:** Supply chain security duties on operators of essential and important entities, influencing supplier requirements.
- **MITRE ATT&CK for ICS:** Techniques such as External Remote Services, Valid Accounts, Trusted Relationship, and Supply Chain Compromise inform monitoring and control selection.

Clause numbers, obligations, and effective dates differ across editions and jurisdictions; consult current official texts for compliance planning.

### Implementation Checklist

1. Establish governance: executive sponsor, joint ownership across OT, IT security, procurement, legal, and functional safety, plus a documented third-party access policy and exception process.
2. Inventory all vendors and third-party access paths (VPNs, modems, cellular routers, remote-support tools, cloud connectors, service accounts), and assign a business owner to each.
3. Tier vendors by consequence and exposure; define required controls per tier.
4. Conduct due diligence proportionate to tier, including security posture, personnel practices, subcontractors, and incident history.
5. Standardize a contract security addendum (access methods, named personnel, MFA, endpoint standards, incident notification, audit rights, flow-down, termination duties) and apply it at procurement and renewal.
6. Deploy the technical access architecture: Industrial DMZ, gateway with MFA, PAM/jump host with credential injection and recording, JIT entitlements, asset-scoped firewall rules, disabled device redirection, brokered file transfer.
7. Implement a vendor role catalog with default-disabled accounts, named individuals, and individual authenticators enrolled under verified processes.
8. Integrate ticketing and approvals so access is bound to a specific task, asset list, and window; require escorts and safety review for Tier 1 and 2 work.
9. Apply special handling for safety-system access: on-site presence, key-switch control, second-person verification, and management of change.
10. Retire persistent tunnels and vendor-installed remote agents; verify removal through configuration review and scanning.
11. Forward authentication, session, firewall, and OT network events to the SIEM; build detections for out-of-window, off-scope, unescorted, and unbrokered vendor activity, and for post-session integrity drift.
12. Define an expedited emergency vendor access process and an emergency kill switch with documented authority.
13. Run recertification, session review, access-path audits, and contract reviews on a defined schedule; track metrics.
14. Standardize offboarding: immediate revocation, credential rotation, removal of tools and rules, data return or destruction, and evidence archiving.
15. Test through tabletop exercises simulating vendor-originated compromise, and update policy, contracts, and controls from lessons learned.

### Conclusion

Vendor and third-party remote access governance treats external access as a managed lifecycle rather than a technical convenience. It begins with risk tiering and due diligence, is anchored by contracts that make security obligations enforceable, and is implemented through a brokered architecture in which every session is named, authenticated with strong factors, scoped to specific assets, bound to an approved task and window, recorded, and monitored, with the vendor's own devices kept off the OT network. Safety-system work, managed service providers, emergency support, and vendor-supplied software each require explicit handling, and the program is sustained through recertification, evidence review, offboarding discipline, and exercises. Because the asset owner remains accountable for outcomes in its environment, the guiding assumption is that any third party can be compromised, and the design limits what a compromised vendor identity can reach and what it can change.

**Related Topics**

- ISA/IEC 62443-2-4 service provider security requirements
- Jump hosts and engineering access control
- Privileged access management for engineering workstations
- Multi-factor authentication in legacy environments
- Supply chain risk management for OT (SBOM, VEX, signed updates, NERC CIP-013)
- Secure file transfer and removable media control in OT
- Managed security and managed service provider governance for industrial environments
- Break-glass and emergency access design
- Access recertification and joiner-mover-leaver processes
- Detecting Trusted Relationship and External Remote Services abuse (MITRE ATT&CK for ICS)