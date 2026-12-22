## Audit Trails and Electronic Records


### Overview

An **electronic record** is any information created, modified, stored, transmitted, or archived in digital form that serves as evidence of an activity, measurement, decision, or state. In SCADA and PLC environments this includes historian process data, alarm and event journals, batch and production reports, calibration entries, recipes, PLC program backups, configuration files, operator logs, and flow computer archives.

An **audit trail** is a secure, computer-generated, time-stamped chronological record that independently documents who did what, when, to which record or setting, what the previous and new values were, and (where required) why. It is a record about changes to records and settings, so it must be protected more strictly than the data it describes.

**Terminology refresher**

- **SCADA (Supervisory Control and Data Acquisition):** a layered system in which field controllers (PLCs, RTUs, IEDs) perform local control, and a master station provides supervision through HMIs, alarms, trends, and a historian.
- **Historian:** a time-series database that archives process values, usually with compression and quality flags.
- **Data integrity:** the degree to which data is complete, consistent, accurate, and trustworthy throughout its lifecycle.
- **Electronic signature:** a computer-recognized equivalent of a handwritten signature, executed to show identity, intent, and meaning (for example, "approved" or "verified").
- **Predicate rule:** the underlying regulation (for example, a good manufacturing practice, environmental permit, or pipeline safety rule) that requires a record to exist. Electronic-record rules then govern how that record is kept in digital form.

**Key Points**

- A PLC alone rarely provides a regulatory-grade audit trail. The trail is usually built across the controller, the SCADA/HMI server, the historian, the engineering workstation, and the operating system and network layers.
- An audit trail must never obscure or overwrite prior values. A correction appends a new entry and preserves the original.
- Each entry must be attributable to a unique individual, not a shared account.
- Trustworthy time-stamps need a synchronized, traceable UTC time source.
- Audit trails are only valuable if they are protected from tampering, retained for the full record retention period, and actually reviewed.
- Requirements differ by sector, but the technical building blocks (unique identity, secure time, immutable storage, change control, review) are common to all of them.

### Audit Trails Compared with Other Logs

| Log Type | Primary Purpose | Typical Content | Is It an Audit Trail? |
| --- | --- | --- | --- |
| Audit trail | Evidence of who changed what, when, and why | User, timestamp, object, old and new value, reason | Yes |
| Alarm and event journal | Operational history of process conditions and operator responses | Alarm activation, acknowledgment, return to normal, shelving | Partly: operator actions are audit-relevant, process alarms are process data |
| Sequence of events (SOE) | Reconstruct fast event ordering | Millisecond-stamped status changes (breaker trips, valve limits) | No, but it is an electronic record |
| System/OS log | Platform health and troubleshooting | Service start/stop, driver errors | Only for security-relevant entries |
| Security log | Detect misuse | Logins, failures, privilege changes | Yes, for access events |
| Historian data | Process measurements | Time-stamped values with quality | No. It is the record being protected, and edits to it must be audit-trailed |

### Regulatory and Standards Landscape

These are examples. Verify the current edition and jurisdiction before relying on any of them.

| Domain | Document (Examples) | Relevance to Audit Trails and Records |
| --- | --- | --- |
| Life sciences (US) | 21 CFR Part 11; FDA guidance on Part 11 scope and application; FDA guidance on data integrity for drug CGMP | Secure time-stamped audit trails, signature manifestation and linking, access controls, record retention and copies |
| Life sciences (EU/UK/PIC/S) | EU GMP Annex 11 (computerised systems); PIC/S PI 041-1; MHRA GxP data integrity guidance | Risk-based audit trails, data integrity expectations, archiving, periodic evaluation. A revision of Annex 11 has been under discussion, so check its current status |
| Pharmaceutical validation practice | ISPE GAMP 5 (Second Edition) | Risk-based computerized system validation lifecycle |
| Environmental (US) | NPDES recordkeeping (40 CFR 122.41(j)); drinking water recordkeeping (40 CFR 141.33); CROMERR (40 CFR Part 3) | Retention of monitoring records and rules for electronic reporting and e-signatures |
| Pipelines (US) | 49 CFR Parts 192 and 195 (control room management); API RP 1168; API MPMS Chapter 21.1 | Control room records, alarm and operator action records, electronic flow measurement audit and configuration logs |
| Bulk electric system (North America) | NERC CIP (notably CIP-007 security event monitoring, CIP-010 configuration change management) | Logging of security events, log retention and review, baseline configuration and change tracking |
| Industrial cybersecurity | ISA/IEC 62443-3-3 and 62443-4-2 | Auditable events, storage capacity, response to audit failures, time-stamps, non-repudiation, protection of audit information |
| General security | NIST SP 800-53 (AU control family); NIST SP 800-92 (log management); NIST SP 800-82 (OT security) | Audit content, review, protection, retention, time-stamping |

### ALCOA+ Applied to SCADA Records

ALCOA+ is a widely used data integrity framework. Each attribute maps to concrete SCADA design decisions.

| Attribute | Meaning | SCADA/PLC Implementation Example |
| --- | --- | --- |
| Attributable | Who created or changed the data | Unique user IDs; no shared operator accounts; controller writes carry a user context |
| Legible | Readable for the whole retention period | Open or documented archive formats; human-readable exports; viewer retained for legacy data |
| Contemporaneous | Recorded at the time of the activity | Source-side time-stamps; store-and-forward with original times preserved |
| Original | First capture or a certified true copy | Raw historian data retained; compression settings documented; no overwriting of originals |
| Accurate | Free of errors, with changes documented | Scaling verified at loop check; quality flags; edits recorded with old and new values |
| Complete | All data including repeat and failed attempts | Rejected commands and failed logins are logged; sequence-gap detection |
| Consistent | Chronological order and consistent time basis | UTC storage; synchronized clocks; monotonic sequence numbers |
| Enduring | Preserved for the full retention period | Backups, archive migration with verification, media refresh |
| Available | Retrievable for review and inspection | Indexed archive; tested restore; reporting tools |

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="100%" role="img">
<title>SCADA Audit Trail Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">SCADA Audit Trail Reference Architecture (svg_diagram)</text>
<text x="120" y="55" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Event Sources</text>
<text x="355" y="55" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Site / Control Level</text>
<text x="575" y="55" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Collection</text>
<text x="795" y="55" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Retention and Use</text>
<rect x="20" y="70" width="200" height="44" rx="6" fill="#dcecfb" stroke="#1f4e79" />
<text x="120" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC / RTU events</text>
<text x="120" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">parameter and mode changes</text>
<rect x="20" y="126" width="200" height="44" rx="6" fill="#dcecfb" stroke="#1f4e79" />
<text x="120" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">HMI / SCADA server</text>
<text x="120" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">commands, acks, shelving</text>
<rect x="20" y="182" width="200" height="44" rx="6" fill="#dcecfb" stroke="#1f4e79" />
<text x="120" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Historian</text>
<text x="120" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">value edits, backfill, deletes</text>
<rect x="20" y="238" width="200" height="44" rx="6" fill="#dcecfb" stroke="#1f4e79" />
<text x="120" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Engineering workstation</text>
<text x="120" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">program downloads, versions</text>
<rect x="20" y="294" width="200" height="44" rx="6" fill="#dcecfb" stroke="#1f4e79" />
<text x="120" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Network and security devices</text>
<text x="120" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">logins, firewall, remote access</text>
<line x1="220" y1="92" x2="245" y2="92" stroke="#333333" stroke-width="1.5" />
<line x1="220" y1="148" x2="245" y2="148" stroke="#333333" stroke-width="1.5" />
<line x1="220" y1="204" x2="245" y2="204" stroke="#333333" stroke-width="1.5" />
<line x1="220" y1="260" x2="245" y2="260" stroke="#333333" stroke-width="1.5" />
<line x1="220" y1="316" x2="245" y2="316" stroke="#333333" stroke-width="1.5" />
<line x1="245" y1="92" x2="245" y2="316" stroke="#333333" stroke-width="1.5" />
<line x1="245" y1="190" x2="268" y2="190" stroke="#333333" stroke-width="1.5" marker-end="url(#arrAudit)" />
<rect x="270" y="130" width="170" height="120" rx="6" fill="#fdebd3" stroke="#8a4b08" />
<text x="355" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Local buffer / agent</text>
<text x="355" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Store-and-forward</text>
<text x="355" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sequence numbers</text>
<text x="355" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Source UTC time-stamps</text>
<line x1="440" y1="190" x2="488" y2="190" stroke="#333333" stroke-width="1.5" marker-end="url(#arrAudit)" />
<rect x="490" y="130" width="170" height="120" rx="6" fill="#fdebd3" stroke="#8a4b08" />
<text x="575" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Central log collector</text>
<text x="575" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Firewalled DMZ</text>
<text x="575" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">TLS transport</text>
<text x="575" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Hash chaining</text>
<line x1="660" y1="190" x2="685" y2="190" stroke="#333333" stroke-width="1.5" />
<line x1="685" y1="105" x2="685" y2="295" stroke="#333333" stroke-width="1.5" />
<line x1="685" y1="105" x2="708" y2="105" stroke="#333333" stroke-width="1.5" marker-end="url(#arrAudit)" />
<line x1="685" y1="200" x2="708" y2="200" stroke="#333333" stroke-width="1.5" marker-end="url(#arrAudit)" />
<line x1="685" y1="295" x2="708" y2="295" stroke="#333333" stroke-width="1.5" marker-end="url(#arrAudit)" />
<rect x="710" y="70" width="170" height="70" rx="6" fill="#e9e9e9" stroke="#333333" />
<text x="795" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Immutable archive</text>
<text x="795" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">WORM / object lock</text>
<rect x="710" y="165" width="170" height="70" rx="6" fill="#e9e9e9" stroke="#333333" />
<text x="795" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">SIEM and alerting</text>
<text x="795" y="213" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Correlation and tamper alerts</text>
<rect x="710" y="260" width="170" height="70" rx="6" fill="#e9e9e9" stroke="#333333" />
<text x="795" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Review and reporting</text>
<text x="795" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Signed periodic review</text>
<rect x="270" y="350" width="390" height="36" rx="6" fill="#f6dede" stroke="#7a1f1f" />
<text x="465" y="373" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Common UTC time source (GPS / NTP / PTP)</text>
<line x1="355" y1="350" x2="355" y2="252" stroke="#7a1f1f" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrAudit)" />
<line x1="575" y1="350" x2="575" y2="252" stroke="#7a1f1f" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrAudit)" />
<text x="450" y="408" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Logs flow one way out of the control zone; the archive sits in a separate trust domain from the systems it records</text>
</svg>

### What to Record: Event Taxonomy

| Category | Examples | Typical Source | Criticality Guidance |
| --- | --- | --- | --- |
| Operator actions | Setpoint change, start/stop command, valve open/close, auto/manual mode change, interlock bypass | HMI/SCADA server, controller | High for actions affecting safety, quality, compliance, or custody |
| Alarm handling | Acknowledge, shelve, suppress, out-of-service, alarm limit or priority change | SCADA alarm subsystem | High for limit and priority changes; medium for acknowledgments |
| Controller program changes | Download, online edit, forced I/O, bypass, firmware update, run/program mode switch | Engineering workstation, controller change log | High |
| Configuration changes | Tag scaling, deadband, recipe, report template, graphic, script, communication map | SCADA configuration database | High for compliance-relevant tags |
| Data-record events | Manual data entry, historian value edit, annotation, backfill, deletion, compression setting change | Historian, report tool | High |
| Electronic signature events | Sign, reject, re-authenticate, meaning applied | SCADA or document system | High |
| Security events | Login success/failure, lockout, password change, privilege or role change, account creation or disablement, remote session | OS, directory, SCADA, firewall, VPN | High to medium |
| System events | Service start/stop, redundancy failover, clock change, storage full, audit trail disabled, communication loss | OS, SCADA, controller diagnostics | High for audit trail and clock events |
| Record lifecycle events | Report generation, export, archive, restore, retention purge | Archive system | Medium to high |

**Key Points**

- Capture failed and rejected attempts, not only successful changes, because they are evidence of misuse or misconfiguration.
- Log actions on the audit system itself, such as attempts to disable, clear, or reconfigure it.
- Where the event source can supply it, also record a reason code or free-text justification for high-criticality changes.

### Audit Trail Record Structure

| Field | Purpose | Notes |
| --- | --- | --- |
| `event_id` / `seq` | Unique, monotonically increasing identifier | Enables detection of missing entries |
| `event_utc` | Time of the event | Store in UTC with millisecond or better resolution, and keep time quality information where available |
| `user_id` | Individual responsible | Unique; never a generic account |
| `user_role` | Authority under which the action occurred | Supports authority-check review |
| `source_host` / `source_app` | Where the action originated | Workstation, HMI node, or controller |
| `event_class` | Category of the event | From a controlled vocabulary |
| `object_id` | Tag, record, parameter, program, or account affected | Use stable identifiers |
| `action` | Create, modify, delete, acknowledge, sign, login, and so on | Controlled vocabulary |
| `old_value` / `new_value` | Before and after state | Include engineering units |
| `reason` | Justification or reason code | Mandatory for defined critical changes |
| `outcome` | Success, denied, failed, or rejected | Required for completeness |
| `session_id` | Ties actions to a login session | Helps correlation |
| `signature_ref` | Link to an electronic signature | Where applicable |
| `prev_hash` / `hash` | Tamper-evidence chain | See the integrity section |

**Example**

An illustrative audit record for a setpoint change, in JSON:

```json
{
  "seq": 1041,
  "event_utc": "2026-11-16T14:32:07.412Z",
  "user_id": "jsmith",
  "user_role": "Process Engineer",
  "source_host": "HMI-02",
  "event_class": "PARAM_CHANGE",
  "object_id": "FIC-101.SP",
  "action": "modify",
  "old_value": 50.0,
  "new_value": 55.0,
  "units": "m3/h",
  "reason_code": 3,
  "reason": "Recipe step 3 target per approved batch instruction",
  "outcome": "success",
  "session_id": "a7f2-9c41",
  "prev_hash": "9be4...e2a1",
  "hash": "41cd...07fb"
}
```

### Electronic Record Lifecycle

```mermaid
flowchart TD
    A["Creation: measurement, entry, or calculation with context and metadata"] --> B["Processing: scaling, compression, aggregation, reporting"]
    B --> C["Review and approval: audit trail review and electronic signature"]
    C --> D["Retention: protected storage with backups and access control"]
    D --> E["Retrieval: indexed search and true copies for inspection"]
    D --> F["Migration: format and platform change with verification"]
    F --> D
    E --> G["Disposition: documented destruction after retention expires"]
    D --> G
```

**Dynamic and static records.** Trends, alarm lists, and historian queries are *dynamic* records: the user can re-process, zoom, filter, and re-scale them. A printed or PDF copy is *static* and loses that interactivity. Where the interactive form supports reconstruction or investigation, retain the electronic original and the ability to view it. Do not keep only a paper or PDF printout.

**Record plus context.** A raw value is not a complete record unless its meaning can be reconstructed. Retain the metadata that gives it meaning: tag name, engineering units, scaling, quality flag, instrument calibration status, time basis, compression settings, software version, and the identity of the person or system that produced it.

**Hybrid systems.** When a printed report is signed in ink while the underlying data is electronic, the link between paper and electronic record must be clear and controlled. These hybrid arrangements are error-prone, and a fully electronic record with electronic signatures is generally easier to control.

### Electronic Signatures

Where a regulation requires a signature on an electronic record (for example, approval of a recipe or release of a batch report), the system must provide a controlled electronic signature mechanism. Using 21 CFR Part 11 as an illustrative framework:

| Requirement | Implementation in SCADA |
| --- | --- |
| Signature manifestation | Each signed record displays the signer's printed name, the date and time of signing, and the meaning (such as authored, reviewed, approved, or verified) |
| Signature/record linking | The signature cannot be excised, copied, or transferred to falsify another record. Signing a modified record invalidates the earlier signature |
| Unique to one individual | Signature credentials are never shared or reassigned |
| Two distinct identification components | For example, a user ID plus a password or token |
| Continuous session rule | The first signing in a continuous session uses all components. Later signings in that session use at least one component. Signings outside a continuous session use all components again |
| Identification code and password controls | Uniqueness, periodic revision, loss management for tokens, safeguards against unauthorized use, and detection and reporting of attempted misuse |

**Example workflow: two-person verification of a critical setpoint change**

1. An authorized engineer requests a change to a critical limit and enters a reason code.
2. The system holds the change as pending and records the request in the audit trail.
3. A second authorized person reviews the change and applies a "verified" signature using re-authentication.
4. The system applies the change, appends the new and old values to the audit trail, and links both signatures to the change record.
5. If the pending request is altered after signing, the earlier signature is invalidated and the sequence restarts.

### Time Synchronization and Time-stamps

Audit trail value depends on trustworthy time. Key design rules:

- Store all time-stamps in **UTC** and convert to local time only for display. This avoids ambiguity during daylight-saving changes.
- Assign time-stamps at the **source** (controller, IED, or RTU) when the event time matters, rather than at the master on receipt.
- Synchronize with a controlled source: GPS-disciplined clocks, NTP, or IEEE 1588 PTP, with a documented hierarchy and failure alarms.
- Record and alarm any manual clock change as an audit event, restrict the privilege to change time, and prefer slewing over stepping where the platform supports it.
- Carry a **time quality** indicator where the protocol supports it, so that an event stamped by an unsynchronized clock can be recognized.

**Clock drift.** A free-running oscillator with a drift of $d$ parts per million accumulates error:

$$\epsilon_{drift} = d \times 10^{-6} \times T$$

For an assumed 20 ppm oscillator, the drift is $20 \times 10^{-6} \times 86400\ \text{s} = 1.728\ \text{s}$ per day, or about 12.1 s over a week without synchronization. With hourly synchronization, the worst-case drift between updates is $20 \times 10^{-6} \times 3600 = 0.072\ \text{s}$ (72 ms). Actual oscillator performance varies by hardware and temperature.

**Combined uncertainty.** If the source, synchronization, and transport error contributions are independent, a root-sum-square combination is commonly used:

$$\epsilon_{total} = \sqrt{\epsilon_{src}^2 + \epsilon_{sync}^2 + \epsilon_{net}^2}$$

For example, contributions of 10 ms, 30 ms, and 5 ms give $\sqrt{100 + 900 + 25} \approx 32$ ms. Required accuracy depends on the application. Sequence-of-events analysis in power systems typically needs millisecond-level resolution, while many water and batch records can tolerate coarser resolution.

### Tamper-Evidence and Integrity Protection

An audit trail that a privileged administrator can silently edit is not trustworthy. Layered protection is recommended:

| Control | Description |
| --- | --- |
| Append-only storage | The audit application can write new entries but has no update or delete capability |
| Separate trust domain | Forward logs in near real time to a collector the operational administrators cannot modify |
| WORM / object-lock storage | Write-once media or storage with retention locks |
| Cryptographic chaining | Each entry's hash covers the previous entry's hash, so changing or removing a middle entry breaks the chain |
| Keyed hashing or signatures | Using an HMAC or digital signature with a key held outside the logged system prevents recomputation of the chain by an attacker without the key |
| External anchoring | Periodically store the latest chain hash in an independent system, so truncation of the tail is detectable |
| Access control | Restrict read, export, and administration separately; separate duties between system administrators and audit reviewers |
| Monitoring | Alert when logging stops, a source goes silent, the clock jumps, or sequence gaps appear |

A hash chain with entries $R_i$ and a secret key $K$ can be written as:

$$H_i = \text{HMAC}_K\left(H_{i-1} \,\|\, R_i\right), \qquad H_0 = \text{genesis value}$$

Verification recomputes each $H_i$ from the stored entries and compares it with the stored value. The first mismatch identifies the earliest altered or missing entry.

**Example**

An illustrative Python implementation of an append-only, HMAC-chained audit log. The key handling here is simplified for teaching; in production, store the key in an HSM or key management service outside the logged system.

```python
import hashlib
import hmac
import json
from datetime import datetime, timezone

GENESIS = "0" * 64

def canonical(body: dict) -> bytes:
    # Deterministic serialization so the same record always hashes the same way
    return json.dumps(body, sort_keys=True, separators=(",", ":")).encode("utf-8")

def link_hash(prev_hash: str, body: dict, key: bytes) -> str:
    msg = prev_hash.encode("ascii") + canonical(body)
    return hmac.new(key, msg, hashlib.sha256).hexdigest()

def append(log: list, record: dict, key: bytes) -> dict:
    prev = log[-1]["hash"] if log else GENESIS
    body = {
        "seq": len(log) + 1,
        "event_utc": datetime.now(timezone.utc).isoformat(timespec="milliseconds"),
        **record,
    }
    entry = {"body": body, "prev": prev, "hash": link_hash(prev, body, key)}
    log.append(entry)
    return entry

def verify(log: list, key: bytes):
    prev = GENESIS
    for i, entry in enumerate(log, start=1):
        if entry["prev"] != prev or entry["body"]["seq"] != i:
            return False, i
        expected = link_hash(prev, entry["body"], key)
        if not hmac.compare_digest(entry["hash"], expected):
            return False, i
        prev = entry["hash"]
    return True, None

if __name__ == "__main__":
    key = b"demo-key-use-an-hsm-or-kms-in-production"
    log = []
    append(log, {"user": "jsmith", "obj": "FIC-101.SP", "old": 50.0, "new": 55.0,
                 "reason": "Recipe step 3"}, key)
    append(log, {"user": "jsmith", "obj": "FIC-101.SP", "old": 55.0, "new": 60.0,
                 "reason": "Recipe step 4"}, key)
    append(log, {"user": "mlee", "obj": "LAH-205.LIMIT", "old": 3.2, "new": 3.4,
                 "reason": "Approved change request CR-118"}, key)

    print(verify(log, key))          # intact chain
    log[1]["body"]["new"] = 90.0     # simulated tampering with entry 2
    print(verify(log, key))          # chain broken at entry 2
```

**Output**

```plaintext
(True, None)
(False, 2)
```

A chain alone cannot detect deletion of the *most recent* entries, because nothing later refers to them. Anchoring the latest hash and sequence number in an independent system closes this gap.

### Controller-Level Change Logging

Many PLCs record limited information natively, and the available features (online-edit logs, change detection, program checksums, security event logs) vary by vendor, model, and firmware version. For parameters that matter, a controller-resident change log provides a source-stamped record that persists even if communications are lost. The SCADA system then collects it.

**Important limits.** The controller cannot independently verify who a person is. A user identifier supplied by an HMI is only as trustworthy as the HMI path and its authentication. The authoritative attributable record should therefore be created by the authenticated server layer, with the controller log serving as corroborating, source-time evidence.

**Example**

An illustrative IEC 61131-3 Structured Text function block that validates a parameter write, records the outcome (including rejected attempts) in a circular buffer with a sequence number, and applies the change only when authorized, justified, and in range. Time-source access, retentive-memory handling, and `ULINT`/array behavior vary by platform, so adapt and test before field use.

```pascal
TYPE ST_ChangeEvent :
STRUCT
    Seq        : UDINT;
    TimeUtcMs  : ULINT;   // Milliseconds since 1970-01-01 UTC (platform-specific source)
    TimeValid  : BOOL;    // FALSE when the controller clock is unsynchronized
    ParamId    : UINT;
    OldVal     : REAL;
    NewVal     : REAL;    // Requested value (also logged when rejected)
    UserId     : UINT;
    ReasonCode : UINT;
    SourceId   : USINT;   // 1 HMI, 2 SCADA, 3 engineering, 4 local panel
    Outcome    : USINT;   // 0 accepted, 1 not authorized, 2 reason missing, 3 out of range
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_ParamChangeLog
VAR_INPUT
    Request    : BOOL;
    ParamId    : UINT;
    ReqVal     : REAL;
    LoLim      : REAL;
    HiLim      : REAL;
    UserId     : UINT;
    ReasonCode : UINT;    // 0 = none supplied
    SourceId   : USINT;
    NowUtcMs   : ULINT;
    TimeValid  : BOOL;
    AuthOk     : BOOL;    // Permission result for this user and parameter
END_VAR
VAR_IN_OUT
    ActiveVal  : REAL;                              // Retentive parameter being protected
    LogBuf     : ARRAY[0..99] OF ST_ChangeEvent;    // Retentive circular buffer
    LogHead    : UINT;                              // Next write index (retentive)
    SeqCtr     : UDINT;                             // Last used sequence number (retentive)
END_VAR
VAR_OUTPUT
    Done       : BOOL;    // One-scan pulse: change applied
    Rejected   : BOOL;    // One-scan pulse: change refused (and logged)
END_VAR
VAR
    rReq : R_TRIG;
    ev   : ST_ChangeEvent;
END_VAR

Done := FALSE;
Rejected := FALSE;
rReq(CLK := Request);

IF rReq.Q THEN
    ev.TimeUtcMs  := NowUtcMs;
    ev.TimeValid  := TimeValid;
    ev.ParamId    := ParamId;
    ev.OldVal     := ActiveVal;
    ev.NewVal     := ReqVal;
    ev.UserId     := UserId;
    ev.ReasonCode := ReasonCode;
    ev.SourceId   := SourceId;

    IF NOT AuthOk THEN
        ev.Outcome := 1;
    ELSIF ReasonCode = 0 THEN
        ev.Outcome := 2;
    ELSIF (ReqVal < LoLim) OR (ReqVal > HiLim) THEN
        ev.Outcome := 3;
    ELSE
        ev.Outcome := 0;
    END_IF;

    IF ev.Outcome = 0 THEN
        ActiveVal := ReqVal;
        Done := TRUE;
    ELSE
        Rejected := TRUE;
    END_IF;

    SeqCtr := SeqCtr + 1;
    ev.Seq := SeqCtr;
    LogBuf[LogHead] := ev;
    LogHead := (LogHead + 1) MOD 100;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

Assuming limits of 20.0 to 80.0, an active value of 50.0 at the start, and `SeqCtr` at 1040:

| Request | User | Reason Code | Requested | Authorized | Outcome | Active After | Seq |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 12 | 3 | 55.0 | Yes | 0 (accepted) | 55.0 | 1041 |
| 2 | 12 | 3 | 95.0 | Yes | 3 (out of range) | 55.0 | 1042 |
| 3 | 7 | 3 | 60.0 | No | 1 (not authorized) | 55.0 | 1043 |
| 4 | 12 | 0 | 60.0 | Yes | 2 (reason missing) | 55.0 | 1044 |

**Buffer sizing and loss detection**

The circular buffer must be large enough to hold events generated while the SCADA system cannot collect them:

$$N_{buf} \ge R_{peak} \times T_{outage} \times (1 + m)$$

where $R_{peak}$ is the peak event rate, $T_{outage}$ is the longest expected collection outage, and $m$ is a safety margin. With 2 events/min, an 8 h (480 min) outage, and a 25 percent margin, $N_{buf} \ge 2 \times 480 \times 1.25 = 1200$ entries. The 100-entry buffer above is for brevity only.

The collector detects loss from sequence gaps. For consecutive received sequence numbers $S_{n-1}$ and $S_n$:

$$G = S_n - S_{n-1} - 1$$

A value $G > 0$ means $G$ events were overwritten or lost, and it should raise an alarm and an audit entry of its own. Standard SCADA protocols offer related mechanisms, such as DNP3 event buffers with overflow indications, IEC 61850 buffered reports with entry identifiers, and OPC UA audit event types.

### Alarm Journal and Operator Action Records

Alarm management practice (for example, ISA-18.2) treats alarm configuration as a controlled asset, and operator handling of alarms as auditable behavior.

| Record | What to Capture | Why It Matters |
| --- | --- | --- |
| Alarm activation and return to normal | Time, tag, priority, value at activation | Reconstructs process events |
| Acknowledgment | User, time, workstation | Shows operator awareness |
| Shelving and suppression | User, duration, reason, automatic expiry | Detects hidden or prolonged suppression |
| Out-of-service designation | User, reason, approval, expected return | Prevents silent permanent disablement |
| Alarm limit, priority, or deadband change | Old and new values, user, approval reference | Treated as a controlled configuration change |
| Alarm system performance | Rates, stale alarms, chattering alarms | Supports periodic review |

### Historian Data Integrity

- **Compression:** deadband or swinging-door compression discards values that fall within tolerance. Compression settings are therefore part of the record's definition and must be documented, validated, and controlled. Where the raw signal is regulatory evidence, store it uncompressed.
- **Quality flags:** retain good, uncertain, and bad quality per point (for example, an OPC-style quality code) so that suspect data is not silently treated as valid.
- **Edits and backfill:** any manual edit, insertion, or backfill after a communications outage must preserve the original value, record the new value, user, time, and reason, and be flagged on trends and reports.
- **Store-and-forward:** buffered data uploaded after an outage must keep its original source time-stamps. Late arrival must not be recorded as the event time.
- **Deletions:** physical deletion of historian data should be technically blocked or limited to a controlled, audited retention process.
- **Annotations:** operator comments (for example, "analyzer in maintenance") are records and need attribution and time-stamps.

**Example**

An illustrative audit record for a manual historian correction after an instrument calibration:

```json
{
  "seq": 88213,
  "event_utc": "2026-11-16T09:15:44.201Z",
  "user_id": "tnguyen",
  "event_class": "HISTORIAN_EDIT",
  "object_id": "AIT-310.PV",
  "action": "modify",
  "interval_start_utc": "2026-11-15T22:00:00Z",
  "interval_end_utc": "2026-11-15T23:00:00Z",
  "old_value": "7.9 (quality: bad, sensor fouled)",
  "new_value": "excluded from compliance average",
  "reason": "Probe fouling confirmed by lab grab sample; see work order WO-5521",
  "outcome": "success"
}
```

### Program and Configuration Change Control

PLC logic, HMI graphics, historian configuration, and communication maps are all records whose integrity affects the validity of the data they produce.

```mermaid
flowchart TD
    A["Change request with reason and risk assessment"] --> B["Impact review and approval"]
    B --> C["Implement and test in a non-production environment"]
    C --> D["Verification: peer review and test evidence"]
    D --> E["Approval for deployment"]
    E --> F["Deploy to production with audit trail entry"]
    F --> G["Compare running program to approved baseline"]
    G --> H{"Match?"}
    H -- "Yes" --> I["Update baseline and close change record"]
    H -- "No" --> J["Investigate as unauthorized change"]
    J --> A
```

Practices that support the process:

- Keep PLC projects, HMI projects, and configuration exports in a version-controlled repository with check-in comments linked to change requests.
- Compute and store a cryptographic hash or a vendor program signature of each approved release.
- Periodically compare running controller logic and configuration against the approved baseline, and treat any difference as an event to investigate.
- Control online edits and forcing. Log them, limit the privilege, and require removal or documented approval at the end of a work activity.
- Keep tested offline backups of controller programs, SCADA configuration, and historian configuration.
- Protect engineering workstations and project files with access control and malware protection, because they are the route by which programs are changed.

### Access Control and Segregation of Duties

| Role (Example) | Typical Permissions | Separation Principle |
| --- | --- | --- |
| Operator | View, acknowledge alarms, limited setpoint and command authority | No configuration or audit administration |
| Supervisor | Operator rights plus approval of selected actions | Cannot alter audit settings |
| Process/control engineer | Change parameters, alarm limits, and logic through controlled process | Changes need a recorded reason and, for critical items, a second approval |
| System administrator | Manage accounts, servers, and platform | Cannot delete or alter audit records |
| Audit reviewer / quality | Read audit trails, run reports, sign reviews | Read-only access to audit data |
| Emergency ("break-glass") account | Time-limited elevated access in emergencies | Heavily logged, alarmed, and reviewed after use |

Design considerations:

- Use unique accounts. Control rooms often resist per-user logins because of speed, so address this with fast user switching, badge or proximity authentication, or role-bound console logins combined with individually authenticated critical actions.
- Apply least privilege, session time-outs, account lockout, and periodic access reviews, and remove access promptly when personnel change roles.
- Protect against shared credentials in vendor and contractor access by using individually named accounts, multi-factor authentication, and time-limited approvals.

### Log Collection, Storage, and Retention

**Transport and collection.** Forward events from sources to a central collector using authenticated, encrypted transport (for example, syslog over TLS, Windows Event Forwarding, or vendor agents). Where the policy requires it, send data from the control network to the enterprise side through a one-way gateway or a tightly restricted firewall rule. Buffer locally during outages and preserve source time-stamps and sequence numbers.

**Storage sizing.** For an average event rate $R$ (events/s), average entry size $L$ (bytes), retention period $T$ (s), and index/overhead fraction $o$:

$$S = R \times L \times T \times (1 + o)$$

**Example.** With $R = 20$ events/s, $L = 400$ bytes, and $o = 0.5$:

- Raw rate: $20 \times 400 = 8000$ B/s, which is about 0.69 GB/day.
- Per year: about 252 GB raw, or about 378 GB with overhead.
- Ten years: about 3.8 TB.

Real systems have bursts and variable event sizes, so size with margin and monitor actual growth.

**Retention.** Retention periods come from the governing regulation, permit, contract, or corporate policy. The audit trail must generally be kept at least as long as the records it relates to. Examples (verify the current text for your jurisdiction):

| Context | Example Retention Basis |
| --- | --- |
| US drug manufacturing | Batch records retained for at least one year after batch expiration (21 CFR 211.180) |
| US NPDES monitoring | Monitoring records retained at least three years (40 CFR 122.41(j)) |
| US drinking water | Retention periods in 40 CFR 141.33 vary by record type |
| NERC CIP-007 | Event logs retained for at least 90 consecutive calendar days, with summaries or samples reviewed at intervals of no more than 15 calendar days (confirm the current standard version) |
| Pipeline and measurement | Governed by pipeline safety rules, API measurement standards, and contracts |

### Audit Trail Review

A trail nobody reads has limited value. Regulatory guidance for drug manufacturing expects audit trails of critical data to be reviewed as part of routine record review before final approval of a record, and many organizations also review security and system audit trails periodically.

| Review Type | Frequency (Risk-Based Examples) | Focus |
| --- | --- | --- |
| Record-level review | With each batch, report, or compliance period before approval | Changes to critical data in that record |
| Periodic system review | Weekly to quarterly depending on risk | Configuration, access, and program changes |
| Security log review | Frequent or automated, with alerts | Failed logins, privilege changes, remote access, audit failures |
| Event-driven review | After incidents, deviations, or upgrades | Reconstruct causes, validate scope |

**Patterns worth investigating**

- Changes outside normal working hours, or by users outside their usual role.
- A setpoint or limit changed shortly before a report period and restored afterward.
- High-criticality changes without a reason.
- Repeated failed logins or logins followed by privilege changes.
- Alarm shelving or suppression that is long-lived or repeated.
- Gaps in sequence numbers, silent sources, or unexpected clock changes.
- Edits or deletions concentrated before audits or report submissions.
- Audit trail disabled, cleared, or reconfigured.

**Example**

An illustrative query (PostgreSQL syntax; `event_utc` is assumed to be a `timestamptz` column) for high-criticality parameter changes outside working hours or without a reason:

```sql
SELECT event_utc, user_id, source_host, object_id, old_value, new_value, reason
FROM audit_trail
WHERE event_class = 'PARAM_CHANGE'
  AND criticality = 'HIGH'
  AND (
        EXTRACT(HOUR FROM event_utc AT TIME ZONE 'America/Chicago') NOT BETWEEN 6 AND 18
        OR reason IS NULL
        OR reason = ''
      )
  AND event_utc >= now() - interval '7 days'
ORDER BY event_utc;
```

Document each review (scope, period, reviewer, findings, follow-up actions) and, where required, sign it electronically. Reviewers need independence from the people whose actions they are reviewing.

### Validation and Verification

Computerized system validation is risk-based: effort is scaled to the impact on patient or product safety, environmental compliance, custody accuracy, or grid reliability. Audit trail and record functions are typically verified with scripted tests:

| Test | Expected Result |
| --- | --- |
| Create, modify, and delete a controlled record | Each action creates an audit entry with user, UTC time, old and new values |
| Attempt to edit or delete an audit entry | Operation blocked, and the attempt is itself logged |
| Attempt to disable the audit trail as a normal and as an administrative user | Prevented, or logged and alarmed per design |
| Change without a required reason | Rejected or flagged per configuration |
| Change by a user without authority | Denied and logged as a failed attempt |
| Change system clock | Clock change is restricted, logged, and alarmed; subsequent entries remain ordered |
| Disconnect the SCADA server from a site controller and restore | Buffered events upload with original source time-stamps and no sequence gaps |
| Fill audit storage to the warning and full thresholds | Alarms raised; defined response to audit failure occurs (for example, block critical changes) |
| Apply an electronic signature, then alter the record | Signature shows the manifestation; the alteration invalidates it |
| Export and print an audit trail and record | Human-readable copies contain full content and context |
| Restore from backup and archive | Records and audit trails are intact, readable, and verifiably identical |
| Failover of redundant servers | No loss or duplication of audit entries |

Re-verify after upgrades, patches, platform migrations, and changes to retention or logging configuration. The guidance above reflects general practice, and specific validation expectations vary by regulator and organization.

### Backup, Archive, Migration, and Retrieval

- **Readability over time:** verify that records and their audit trails remain readable for the whole retention period, including the software, drivers, and viewer required to interpret them. Prefer documented or open formats for long-term archives.
- **Migration:** when changing platforms or formats, verify completeness and accuracy by comparing record counts, hashes, and sampled content before and after, and keep evidence of the verification. Preserve metadata and audit trails, not only values.
- **Backup and restore:** protect backups with the same access controls as the live system, store copies in a separate location, and test restores periodically.
- **Copies for inspection:** provide accurate and complete human-readable and electronic copies for authorities and auditors, including the audit trail.
- **Disposition:** destroy records only under a documented, approved retention schedule, and log the destruction event.

### Cybersecurity Alignment

Audit trails are a core cybersecurity control as well as a compliance control. ISA/IEC 62443-3-3 contains system requirements that map directly to them:

| Requirement Area | Practical Meaning |
| --- | --- |
| Auditable events (SR 2.8) | Define which events are generated, including access, control, and configuration events |
| Audit storage capacity (SR 2.9) | Size storage and alert before it runs out |
| Response to audit processing failures (SR 2.10) | Define behavior when logging fails, such as alarming, buffering, or blocking critical actions |
| Time-stamps (SR 2.11) | Use synchronized, reliable time sources |
| Non-repudiation (SR 2.12) | Make it difficult for a user to deny an action |
| Protection of audit information (SR 3.9) | Restrict access to and prevent alteration of audit data |

Requirement numbering can differ between editions, so confirm against the edition you are using. NERC CIP-007 requires logging of security events such as successful and failed logins and detected malicious code, plus alerting and review. NIST SP 800-53's AU family covers the content, review, protection, and retention of audit records.

### Sector Applications

| Sector | Typical Records and Audit Needs |
| --- | --- |
| Water and wastewater | Turbidity, disinfectant residual, chemical feed, and discharge flow records for compliance reporting. Operators may annotate or exclude data during instrument faults, which must be attributable and justified. Electronic submission of compliance reports may require e-signature controls (for example, under the US CROMERR framework) |
| Oil and gas | Flow computer event logs and configuration logs covering changes to orifice size, calibration constants, meter factors, and gas composition. Control room records such as alarm responses, shift handover, valve operations, and leak detection events. Custody transfer disputes depend on provable, unaltered measurement history |
| Electric power | Sequence-of-events records, relay event reports and disturbance files (for example, COMTRADE format), operator switching and tagging records, relay settings change logs, and security event logs for access to critical cyber assets |
| Life sciences and regulated manufacturing | Electronic batch records, recipe management, equipment calibration and cleaning status, electronic signatures, and audit trail review as part of batch release |
| Food, beverage, and general industry | Traceability records and quality-critical parameter histories, where audit trails support recalls and customer or certification audits |

### Where to Implement Audit Capability

| Layer | Strengths | Limitations |
| --- | --- | --- |
| PLC/RTU | Source time-stamping; survives communication loss; independent corroboration | Limited identity assurance; limited memory; features vary by platform |
| HMI/SCADA server | Authenticated users; rich context; electronic signatures | Dependent on server security and clock |
| Historian | Records data edits and compression settings | Needs protection against direct database access |
| Operating system and directory | Access and administration events | High volume; requires filtering |
| Network and security devices | Remote access, firewall, and intrusion events | Not process-aware |
| Central collector/SIEM | Independent, tamper-resistant retention; correlation | Added infrastructure and governance; latency |

Combining layers gives defense in depth. If one layer is compromised or fails, the others still provide evidence.

### Common Pitfalls

- Shared operator or engineering accounts that make actions unattributable.
- Time-stamping at the master on receipt, which destroys event-time accuracy after outages.
- Local time instead of UTC, causing ambiguous or duplicated entries across daylight-saving changes.
- Audit trails stored on the same server and under the same administrator control as the data they protect.
- Audit trail features available in the product but not enabled, or enabled for some objects but not for compliance-relevant ones.
- Overwriting values on correction instead of appending a change with the original preserved.
- Not logging failed or rejected attempts, which removes evidence of misuse.
- Historian compression or deadband changed without control, silently changing what the record contains.
- Circular buffers or log storage that overwrite silently, with no gap detection or capacity alarm.
- No review process, or reviews that are not documented.
- Archives in formats or on media that can no longer be read when the retention period has not yet ended.
- Forgetting the engineering workstation and offline project files, which are a common route for unlogged program changes.
- Relying on printouts or PDFs while discarding the dynamic electronic original.

### Design and Commissioning Checklist

- Governing regulations, permits, and contracts are identified, and record and audit trail requirements are documented.
- Each critical record and parameter is classified, with the audit level and retention period defined.
- All users have unique identities, and roles enforce least privilege and segregation of duties.
- Audit events, content fields, and reason-code requirements are specified for each category.
- Time sources are defined, synchronized, monitored, and protected, and all time-stamps are stored in UTC.
- Controllers buffer events with sequence numbers and source time-stamps, and the collector detects gaps.
- Audit data is forwarded to a protected store with tamper-evidence and external anchoring.
- Program and configuration changes follow a controlled process with baselines and comparison.
- Electronic signatures meet manifestation, linking, and credential-control requirements.
- Alarms exist for audit failure, source silence, clock changes, and storage thresholds.
- Review procedures, frequency, and independence are defined and documented.
- Validation or verification tests are executed and evidence retained, and are repeated after changes.
- Backup, archive, migration, restore, and long-term readability are tested.
- Operators and administrators are trained on their record and audit responsibilities.

**Conclusion**

Audit trails and electronic records turn a SCADA system from a control tool into a source of defensible evidence. The essential ingredients are consistent across sectors: unique identity, secure and synchronized time, append-only and tamper-evident storage, controlled change management, protected electronic signatures, and risk-based review. They are implemented across several layers of the architecture, from controller to central archive, because no single component can supply all of them. Treat the audit capability as part of the control system's design requirements from the outset, verify it with documented testing, and keep it protected and reviewed for as long as the records must be trusted. The code examples here are illustrative patterns, and exact behavior and available features vary by platform, version, and regulatory requirement.

**Related Topics**

- 21 CFR Part 11 and EU Annex 11 compliance for control systems
- Computerized system validation and GAMP 5 risk-based testing
- ALCOA+ data integrity governance and audit trail review procedures
- Time synchronization design with NTP, PTP, and GPS clocks
- ISA/IEC 62443 security requirements for logging and non-repudiation
- NERC CIP security event monitoring and configuration change management
- PLC program version control, baselining, and change detection
- Historian compression, quality codes, and data validation
- Sequence-of-events recording and disturbance data (COMTRADE)
- Electronic flow measurement audit logs and custody transfer records
- SIEM integration and log management for OT environments
- Long-term digital preservation and archive migration