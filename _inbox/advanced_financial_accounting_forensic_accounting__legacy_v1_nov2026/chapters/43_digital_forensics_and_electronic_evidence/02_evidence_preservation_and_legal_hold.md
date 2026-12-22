## Evidence Preservation and Legal Hold


### Introduction and Scope

Evidence preservation is the set of legal, procedural, and technical measures that protect potentially relevant information (documents, data, devices, and physical records) from loss, alteration, or destruction once an investigation or dispute is reasonably foreseeable. A **legal hold** (also called a *litigation hold* or *preservation notice*) is the formal, counsel-directed instruction that suspends normal deletion, overwriting, and disposal practices for defined information, custodians, and systems.

In forensic accounting, the evidentiary core of most engagements is electronic: general ledger journal entries, subledger transactions, bank and payment records, email and chat, spreadsheets, approval workflows, and system logs. This data is volatile in practice because retention schedules, auto-delete rules, device refresh cycles, and the actions of the people under investigation can all destroy it. A failure to preserve can:

- Eliminate the proof needed to quantify loss or establish intent.
- Expose the organization and its advisors to court sanctions, regulatory penalties, or criminal liability.
- Undermine the admissibility and weight of the forensic accountant's expert opinion.

**Scope of this reference:** legal duty and triggers, the legal hold lifecycle, technical preservation techniques, chain of custody, authentication and admissibility, financial data integrity controls, spoliation consequences, cross-border issues, metrics, and a worked example.

> This material is educational and is not legal advice. Preservation duties, sanctions standards, and data-protection rules vary by jurisdiction and change over time. Verify current rule text and consult qualified counsel on any live matter.

### Core Terminology

- **ESI (Electronically Stored Information):** Any information created, stored, or transmitted in digital form, including structured data (ERP tables) and unstructured data (email, documents, chat).
- **Custodian:** An individual (or department) who possesses, controls, or has access to potentially relevant information.
- **Data source:** A system, repository, device, or medium that holds relevant ESI, such as the ERP, mail server, file share, mobile device, or backup.
- **Duty to preserve:** The legal obligation to retain relevant information once litigation, investigation, or regulatory action is reasonably anticipated.
- **Spoliation:** The destruction, alteration, or failure to preserve evidence that was subject to a preservation duty.
- **Forensic image:** A bit-for-bit (physical) or logically complete copy of a storage medium, verified by cryptographic hash.
- **Cryptographic hash:** A fixed-length digest $H(M)$ computed from data $M$. Any change to $M$ changes the digest with overwhelming probability.
- **Chain of custody:** The documented, unbroken record of who collected, handled, transferred, stored, and analyzed each evidence item, and when.
- **Work product / privilege:** Protections that may attach to materials prepared in anticipation of litigation or communications with counsel. Forensic accountants engaged through counsel may fall within these protections, depending on jurisdiction and how the engagement is structured.
- **EDRM (Electronic Discovery Reference Model):** A widely used conceptual model of the e-discovery lifecycle: Information Governance, Identification, Preservation, Collection, Processing, Review, Analysis, Production, Presentation.

### Legal and Professional Framework

#### United States Civil Litigation

**Federal Rules of Civil Procedure (FRCP) Rule 37(e)** governs sanctions for failure to preserve ESI. As amended in 2015, it applies when ESI that should have been preserved in anticipation or conduct of litigation is lost because a party failed to take *reasonable steps* to preserve it, and it cannot be restored or replaced through additional discovery.

| Tier | Condition | Available Measures |
| --- | --- | --- |
| Rule 37(e)(1) | Loss caused prejudice to another party | Measures **no greater than necessary** to cure the prejudice (for example, additional discovery, cost-shifting, permitting evidence and argument about the loss) |
| Rule 37(e)(2) | Party acted with **intent to deprive** another party of the information | Presume the lost information was unfavorable, instruct the jury that it may or must presume this, or dismiss the action or enter default judgment |

Key case law, which illustrates principles rather than substituting for current research:

- **Zubulake v. UBS Warburg (S.D.N.Y. 2003–2004):** A series of decisions establishing that the duty to preserve attaches when litigation is reasonably anticipated. They also hold that counsel must take affirmative steps to implement a hold, and that inaccessible backup media generally need not be preserved unless they are the sole source of relevant data for key players.
- **Residential Funding Corp. v. DeGeorge Financial Corp. (2d Cir. 2002):** Historically allowed adverse inferences upon negligent destruction. Its negligence-based approach has been superseded in federal courts by Rule 37(e)(2)'s intent requirement for the harshest ESI sanctions.
- **Pension Committee v. Banc of America Securities (S.D.N.Y. 2010):** Treated failure to issue a written hold as gross negligence. The Second Circuit later rejected a per se rule of this kind (*Chin v. Port Authority*, 2012).
- **Arthur Andersen LLP v. United States, 544 U.S. 696 (2005):** Reversed the firm's obstruction conviction arising from the Enron audit on jury-instruction grounds. It remains the canonical accounting-profession example of how document-retention policies can become evidence-destruction exposure once an investigation looms.
- **United States v. Kovel (2d Cir. 1961):** Recognized that an accountant retained by counsel to assist in giving legal advice may be within the attorney-client privilege. This is the basis for the common "Kovel arrangement" in forensic engagements.

#### United States Criminal and Securities Law

- **18 U.S.C. § 1519 (Sarbanes-Oxley § 802):** Criminalizes knowingly altering, destroying, concealing, or falsifying records with intent to impede or influence a federal investigation or matter, with penalties up to 20 years' imprisonment. No pending proceeding is required, since contemplation of a matter suffices.
- **18 U.S.C. § 1512(c)(1):** Criminalizes corruptly altering or destroying records to impair their availability for an official proceeding.
- **18 U.S.C. § 1520 and SEC Regulation S-X Rule 2-06:** Require auditors of issuers to retain audit and review workpapers and related records for seven years.
- **PCAOB AS 1215 (Audit Documentation):** Sets a seven-year documentation retention period from the report release date for audits of issuers.
- **SEC Rules 17a-3/17a-4 (broker-dealers):** Prescribe record creation and retention requirements, including requirements on electronic recordkeeping systems. The SEC and CFTC have pursued enforcement actions against firms for business communications conducted on unapproved ("off-channel") messaging platforms. [Unverified: whether enforcement priorities in this area have shifted since early 2025; verify current agency posture.]

#### Standards and Guidance

- **The Sedona Principles, Third Edition (2018):** Principle 5 provides that the obligation is to make reasonable, good-faith efforts to preserve information expected to be relevant to claims or defenses. It does not require every conceivable or disproportionate step.
- **Sedona Conference Commentary on Legal Holds, Second Edition: The Trigger & The Process (2019):** Practical guidance on trigger assessment, scope, notice content, and release.
- **ISO/IEC 27037:2012:** International guidelines for identification, collection, acquisition, and preservation of digital evidence. It defines the roles of the *Digital Evidence First Responder (DEFR)* and *Digital Evidence Specialist (DES)* and the principles of **relevance, reliability, and sufficiency**.
- **ISO/IEC 27041, 27042, 27043 and 27050:** Cover assurance of investigative methods, analysis and interpretation, investigation principles and processes, and electronic discovery.
- **NIST SP 800-86:** Guide to integrating forensic techniques into incident response (collection, examination, analysis, reporting).
- **IETF RFC 3227:** Guidelines for evidence collection and archiving, including the *order of volatility*.
- **ACPO Good Practice Guide for Digital Evidence (UK):** Four principles: do not change original data; competent persons only for original access; maintain an audit trail; the person in charge is responsible for compliance.
- **AICPA Statement on Standards for Forensic Services No. 1 (SSFS 1):** Professional standards governing the conduct of CPAs performing forensic services, including competence, due care, and the handling of evidence and documents.
- **Other jurisdictions:** England and Wales impose disclosure and preservation duties through the Civil Procedure Rules, including Practice Direction 57AD for the Business and Property Courts, which requires parties to preserve potentially relevant documents once proceedings are contemplated. Canada's *Sedona Canada Principles* address e-discovery. Always confirm local rules.

### Trigger Events and Scope of the Duty

The preservation duty generally arises when litigation, a regulatory inquiry, or a criminal investigation is **reasonably anticipated**. This is an objective, fact-specific assessment.

**Common triggers in forensic accounting contexts:**

- Receipt of a demand letter, complaint, subpoena, civil investigative demand, or regulator inquiry letter.
- A hotline or whistleblower complaint alleging fraud, bribery, or accounting manipulation, especially where regulatory whistleblower protections may apply.
- An internal audit or external auditor finding of suspected irregularities, including notices under Section 10A of the Securities Exchange Act.
- A planned or announced restatement, material weakness, or significant unexplained variance.
- Insurance claims, fidelity bond notices, or a decision to pursue recovery against a suspected perpetrator.
- Merger and acquisition disputes involving earn-outs, purchase-price adjustments, or representation-and-warranty claims.
- Engagement of counsel or a forensic firm in contemplation of a dispute.

**Scope determinants:**

- **Subject matter:** The claims, defenses, and allegations (proportionality under FRCP 26(b)(1) weighs importance of the issues, amount in controversy, access to information, resources, importance of the discovery, and burden versus benefit).
- **Time period:** The relevant window, extended with a buffer. Fraud schemes often begin earlier than first alleged.
- **Custodians:** Key players (accused individuals, approvers, bookkeepers, executives, IT administrators, auditors' contacts).
- **Systems:** Both primary and secondary (backups, archives, personal devices, shared and third-party platforms).
- **Third parties:** Banks, payment processors, outsourced payroll or accounting providers, cloud vendors, and external auditors, who may hold relevant records and need a separate **preservation letter**.

**Tension in fraud investigations:** Distributing a hold notice to a suspected perpetrator can tip them off and prompt destruction. Practitioners commonly implement **technical preservation first** (system-level holds, image acquisition, credential controls) and have counsel determine the timing and content of custodian notice. [Inference: courts generally look at whether reasonable steps were actually taken rather than the order in which notice and technical steps occurred, but this depends on jurisdiction and facts.]

### Legal Hold Lifecycle

```mermaid
flowchart TD
    A["Trigger event identified"] --> B["Counsel assesses duty to preserve"]
    B --> C{"Litigation or investigation reasonably anticipated?"}
    C -- "No" --> D["Document analysis and keep monitoring"]
    C -- "Yes" --> E["Define scope: matter, period, custodians, systems"]
    E --> F["Technical preservation: suspend auto-delete, apply system holds"]
    E --> G["Issue written legal hold notice"]
    G --> H["Collect acknowledgments and escalate non-responders"]
    F --> I["Forensic acquisition and hashing"]
    H --> J["Periodic reminders and scope review"]
    I --> K["Chain of custody and secure storage"]
    J --> L{"Matter resolved?"}
    K --> L
    L -- "No" --> J
    L -- "Yes" --> M["Counsel authorizes written release"]
    M --> N["Resume retention schedule and document release"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 310" width="960" height="310" role="img" aria-labelledby="pipeTitle">
<title id="pipeTitle">Digital Evidence Preservation Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="960" height="310" rx="10" fill="#ffffff" stroke="#c9d1e6" />
<text x="480" y="32" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#1a1a2e">Digital Evidence Preservation Pipeline (svg_diagram)</text>
<rect x="20" y="70" width="135" height="70" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="87" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">1. Identify</text>
<text x="87" y="120" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">custodians, systems</text>
<rect x="175" y="70" width="135" height="70" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="242" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">2. Secure</text>
<text x="242" y="120" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">holds, access control</text>
<rect x="330" y="70" width="135" height="70" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="397" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">3. Acquire</text>
<text x="397" y="120" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">write-blocked imaging</text>
<rect x="485" y="70" width="135" height="70" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="552" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">4. Hash</text>
<text x="552" y="120" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">SHA-256 verify</text>
<rect x="640" y="70" width="135" height="70" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="707" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">5. Package</text>
<text x="707" y="120" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">label, seal, log</text>
<rect x="795" y="70" width="135" height="70" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="862" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">6. Store</text>
<text x="862" y="120" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">vault, working copies</text>
<line x1="155" y1="105" x2="173" y2="105" stroke="#3b5bdb" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="310" y1="105" x2="328" y2="105" stroke="#3b5bdb" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="465" y1="105" x2="483" y2="105" stroke="#3b5bdb" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="620" y1="105" x2="638" y2="105" stroke="#3b5bdb" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="775" y1="105" x2="793" y2="105" stroke="#3b5bdb" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="87" y="175" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Map by volatility</text>
<text x="242" y="175" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Suspend auto-delete</text>
<text x="397" y="175" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Never alter original</text>
<text x="552" y="175" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Source = image digest</text>
<text x="707" y="175" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Tamper-evident seal</text>
<text x="862" y="175" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Analyze copies only</text>
<rect x="20" y="215" width="910" height="50" rx="8" fill="#fff4e6" stroke="#e8590c" stroke-width="1.5" />
<text x="475" y="238" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">Chain-of-custody log updated at every transfer</text>
<text x="475" y="256" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">who, what, when, where, why, and verified hash at each hand-off</text>
</svg>

### Anatomy of a Legal Hold Notice

An effective notice is clear, specific, written in plain language, and issued under counsel's authority.

| Element | Purpose |
| --- | --- |
| Matter identification | Names the matter without prejudicing privilege or revealing sensitive allegations unnecessarily |
| Rationale | Explains why the recipient is receiving the notice |
| Scope description | Categories of information, date range, and subject matter to preserve |
| Data locations | Email, network shares, cloud drives, local drives, mobile devices, personal accounts, paper files, notebooks |
| Prohibitions | No deleting, editing, overwriting, wiping, or "cleaning up" records and no moving files or reimaging devices |
| Suspension of routine disposal | Instructs recipients to disable auto-delete and disappearing-message settings |
| Duration | Remains in force until written release from counsel |
| Acknowledgment | Requires signed or electronic confirmation within a set period |
| Contact | Named point of contact for questions |
| Consequences | Notes that non-compliance may result in sanctions and disciplinary action |
| Ongoing obligation | Applies to newly created responsive information, not only existing information |

**Example: Skeleton Notice**

```text
PRIVILEGED AND CONFIDENTIAL - ATTORNEY-CLIENT COMMUNICATION
LEGAL HOLD NOTICE - MATTER 2026-014
Date: [issue date]   From: [General Counsel]   To: [Custodian name, title]

1. WHY YOU ARE RECEIVING THIS NOTICE
   The Company is preserving information relating to [neutral matter description].
2. WHAT YOU MUST PRESERVE
   All documents and data (paper and electronic) created or received between
   [start date] and [present, continuing] relating to [subjects], including
   revenue recognition, sales contracts, shipping records, credit memos,
   journal entries, and related communications.
3. WHERE IT MAY BE
   Email, chat/messaging apps (including mobile), shared drives, cloud storage,
   laptops, phones, USB media, notebooks, and personal accounts used for work.
4. WHAT YOU MUST DO
   - Do NOT delete, alter, or discard covered information.
   - Disable auto-delete and disappearing-message features.
   - Do NOT wipe, reimage, trade in, or replace devices without approval.
   - Tell Legal about other people or locations that may hold covered information.
5. DURATION
   Until you receive written release from the Legal Department.
6. ACKNOWLEDGMENT
   Reply "ACKNOWLEDGED" within [3] business days.
7. QUESTIONS
   Contact [name, phone, email].
```

### Mapping Custodians and Data Sources

A defensible hold requires a **data map** that links custodians to systems, owners, retention settings, and preservation methods.

| Source | Examples | Risk | Preservation Approach |
| --- | --- | --- | --- |
| ERP / accounting system | SAP S/4HANA, Oracle EBS/Fusion, NetSuite, Dynamics | Periodic archiving, purges, period-close overwrites, configuration changes | Read-only snapshot/export with audit trails, change logs, user and role tables, workflow history; suspend archive-and-delete jobs |
| Subledgers and sub-systems | AP, AR, fixed assets, payroll, treasury, expense (e.g., Concur) | Vendor-hosted retention limits | Vendor preservation request; export with metadata |
| Email and calendar | Exchange Online, Google Workspace | Mailbox quotas, auto-purge, user deletion | Mailbox or case-level hold; export in native format |
| Chat and collaboration | Teams, Slack, Google Chat | Short retention windows, edit/delete features | Platform legal hold, retention overrides, export with edit history |
| Mobile messaging | iMessage, WhatsApp, Signal, Telegram | Disappearing messages, device loss | Disable ephemeral settings, forensic extraction, preserve device |
| Endpoints | Laptops, desktops, tablets | Reimaging, hardware refresh, remote wipe | Forensic imaging, device quarantine, suspend refresh |
| File shares and cloud storage | SharePoint, OneDrive, Box, Dropbox | Version limits, recycle-bin purge | Site/library holds, version history preservation |
| Spreadsheets and local files | Excel models, CSV extracts | Overwritten on save, metadata changes on open | Copy at file-system level, preserve native files with metadata |
| Databases and data warehouses | SQL, BI tools | Truncation, ETL overwrites | Backup/snapshot, transaction-log preservation, query log retention |
| Logs and audit trails | Authentication, VPN, DLP, M365 audit | Short rolling retention | Early export; extend retention |
| Backups | Tapes, snapshots, cloud backups | Rotation and overwriting | Pull and retain backup sets where they are the only source of relevant data |
| Paper and physical | Contracts, ledgers, receipts, notebooks | Shredding, offsite destruction cycles | Suspend shredding vendors; secure in evidence storage |
| Third parties | Banks, outsourced accountants, auditors | Independent retention policies | Preservation letters |
| Personal accounts/BYOD | Personal email, personal phones used for business | Outside enterprise control | Custodian instruction, consent-based collection, policy enforcement |

### Technical Preservation Methods

#### Order of Volatility

RFC 3227 recommends collecting evidence from most to least volatile:

1. CPU registers and cache
2. Routing tables, ARP cache, process table, kernel statistics, memory
3. Temporary file systems
4. Disk
5. Remote logging and monitoring data
6. Physical configuration and network topology
7. Archival media

In practice, financial investigations most often prioritize **memory (when malware or credential misuse is suspected), mobile devices, cloud audit logs, and database/ERP snapshots**, because those can disappear fastest.

#### Forensic Imaging and Hashing

**Principles:**

- Use a **hardware write blocker** when connecting source media to a forensic workstation so the original cannot be altered.
- Acquire a bit-for-bit image (physical) or, when full imaging is disproportionate, a documented targeted/logical collection.
- Compute a hash of the source and of the image and confirm they match.
- Work from verified copies. Preserve the original image in read-only secure storage.

**Hash integrity:** A cryptographic hash function maps input $M$ to a digest of $b$ bits. For $n$ distinct inputs, the approximate probability of an accidental collision follows the birthday bound:

$$p \approx \frac{n^{2}}{2^{b+1}}$$

For SHA-256 ($b=256$) and $n=2^{40}$ inputs, $p \approx 2^{-177}$, which is negligible. MD5 ($b=128$) and SHA-1 ($b=160$) have known practical collision attacks, so SHA-256 or stronger is the current practice for new work, and legacy hashes are often recorded alongside it for compatibility with older tools.

**Example: Imaging a laptop drive on a Linux forensic workstation**

```bash
# Illustrative. Hardware write blocker is attached; /dev/sdb is the evidence drive.
# Software read-only flag is a supplementary safeguard, not a substitute for a hardware blocker.
sudo blockdev --setro /dev/sdb

# Acquire with dual hashing and an acquisition log
sudo dc3dd if=/dev/sdb \
     of=/evidence/CASE-2026-014/LT-0412.dd \
     hash=sha256 hash=md5 \
     log=/evidence/CASE-2026-014/LT-0412.acq.log

# Independently verify the resulting image file
sha256sum /evidence/CASE-2026-014/LT-0412.dd
```

**Output** (illustrative; values abbreviated and tool output format varies by version):

```text
dc3dd started at 2026-11-10 09:14:02 +0800
command line: dc3dd if=/dev/sdb of=/evidence/CASE-2026-014/LT-0412.dd hash=sha256 hash=md5 log=...
device size: 1000215216 sectors (probed), 512,110,190,592 bytes
512110190592 bytes ( 477 G ) copied ( 100% ), 2140 s, 228 M/s

input results for device `/dev/sdb':
   1000215216 sectors in
   0 bad sectors replaced by zeros
   <64-hex SHA-256 digest> (sha256)
   <32-hex MD5 digest> (md5)

output results for file `/evidence/CASE-2026-014/LT-0412.dd':
   1000215216 sectors out
   <64-hex SHA-256 digest> (sha256)   <-- must equal input digest
```

The acquisition is verified when the digest computed from the source media equals the digest computed from the image. Record both in the chain-of-custody log.

**Memory acquisition:** Use purpose-built tools (for example WinPMem for Windows or LiME for Linux) when live-state evidence matters, such as unlocked encryption keys, running processes, or in-memory messaging content. Memory capture alters system state, so document the tool, version, time, operator, and rationale. [Inference: courts generally accept documented, justified live acquisition, but acceptance depends on the jurisdiction and the quality of the documentation.]

**Encrypted devices:** Determine encryption status (such as BitLocker or FileVault) before powering down. Recovery keys may be held in directory services or MDM platforms. Powering off a running, unlocked device may make data unrecoverable.

#### Cloud and SaaS Holds

Cloud platforms offer tenant-level hold features, but implementation details, licensing requirements, and scope differ by vendor and plan, and they change over time. Verify against current vendor documentation.

**Example: Microsoft 365 hold (Exchange Online Litigation Hold)**

```powershell
Connect-ExchangeOnline

# Place a mailbox on Litigation Hold for 2,555 days (about 7 years)
Set-Mailbox -Identity "controller@example.com" `
    -LitigationHoldEnabled $true `
    -LitigationHoldDuration 2555 `
    -LitigationHoldOwner "Legal Department" `
    -RetentionComment "Matter 2026-014"

# Verify
Get-Mailbox -Identity "controller@example.com" |
    Format-List LitigationHoldEnabled, LitigationHoldDate, LitigationHoldDuration
```

**Example: Microsoft Purview eDiscovery case hold**

```powershell
Connect-IPPSSession

$case   = New-ComplianceCase -Name "Matter-2026-014"
$policy = New-CaseHoldPolicy -Name "Matter-2026-014 Hold" `
              -Case $case.Identity `
              -ExchangeLocation "controller@example.com","vp.sales@example.com" `
              -SharePointLocation "https://example.sharepoint.com/sites/Finance" `
              -Enabled $true
New-CaseHoldRule -Name "Matter-2026-014 Hold Rule" -Policy $policy.Identity
```

**Practical points:**

- Microsoft Teams chats and channel messages are generally stored in Exchange mailbox locations, so holds on the associated mailboxes and groups are what preserve them. Confirm scope settings.
- Audit log retention is time-limited. The default retention for standard audit in Microsoft 365 was extended to 180 days in late 2023, and longer retention depends on licensing. Export relevant audit logs at the start of a matter.
- Google Workspace uses Google Vault holds. Slack's legal hold and export capabilities depend on the plan tier.
- Holds placed through a vendor tool preserve data in place but do not by themselves create forensically defensible *collections*. Document how data was later exported and hashed.
- Silent system-level holds do not notify users, which is useful in covert investigations but does not replace the custodian notice where one is required.

#### ERP and Database Preservation

For fraud and misstatement matters, the *metadata of transactions* is often more probative than amounts: who posted, when, from where, who approved, what was changed, and whether entries were backdated or reversed.

**Preserve, at minimum:**

- Journal entries and line items with posting and document dates, entry timestamps, preparer and approver IDs, document types, source modules, and reversal links.
- Master data and **change logs** (vendors, customers, bank details, employees, chart of accounts).
- User access: user master records, role assignments, privileged-access logs, segregation-of-duties configuration.
- Configuration and workflow: approval limits, posting-period controls, automated rules, interface mappings.
- Batch job logs, interface and integration logs, and system security audit logs.
- Backups or snapshots from key dates (for example, period-end).

**Illustrative SAP objects** (names and availability vary by version and configuration):

- Universal journal (ACDOCA) in S/4HANA, and BKPF/BSEG accounting document tables in classic ECC.
- Change documents (CDHDR/CDPOS), table change logs, user master data tables, role assignment tables, and the security audit log.

**Example: SQL snapshot with control totals**

```sql
-- Create a read-only evidence snapshot of in-scope journal lines
CREATE TABLE legal_hold.gl_lines_snap_20261110 AS
SELECT *
FROM   erp.gl_journal_lines
WHERE  posting_date BETWEEN DATE '2023-01-01' AND DATE '2026-09-30';

-- Control totals: source vs. snapshot
SELECT 'SOURCE' AS dataset, COUNT(*) AS record_count,
       SUM(debit_amount) AS total_debits, SUM(credit_amount) AS total_credits
FROM   erp.gl_journal_lines
WHERE  posting_date BETWEEN DATE '2023-01-01' AND DATE '2026-09-30'
UNION ALL
SELECT 'SNAPSHOT', COUNT(*), SUM(debit_amount), SUM(credit_amount)
FROM   legal_hold.gl_lines_snap_20261110;
```

**Completeness check:** Let $d_i^{src}$ and $d_i^{pres}$ be the amounts of record $i$ in source and preserved datasets, with $N_{src}$ and $N_{pres}$ the record counts. The preserved dataset is considered complete for the control attributes when:

$$N_{src}=N_{pres} \quad\text{and}\quad \sum_{i=1}^{N_{src}} d_i^{src}=\sum_{i=1}^{N_{pres}} d_i^{pres}$$

Also verify that total debits equal total credits, as a data-integrity test on the extraction itself.

**Example: Python manifest builder (file hash plus control totals)**

```python
import csv, hashlib, json, pathlib
from datetime import datetime, timezone
from decimal import Decimal

def sha256_file(path: pathlib.Path, chunk: int = 1 << 20) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(chunk), b""):
            h.update(block)
    return h.hexdigest()

def control_totals(path: pathlib.Path):
    n, deb, cred = 0, Decimal("0"), Decimal("0")
    with path.open(newline="", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            n += 1
            deb += Decimal(row["debit_amount"] or "0")
            cred += Decimal(row["credit_amount"] or "0")
    return n, deb, cred

def build_manifest(path: pathlib.Path) -> dict:
    n, deb, cred = control_totals(path)
    return {
        "file": path.name,
        "sha256": sha256_file(path),
        "record_count": n,
        "total_debits": str(deb),
        "total_credits": str(cred),
        "balanced": deb == cred,
        "collected_utc": datetime.now(timezone.utc).isoformat(timespec="seconds"),
    }

if __name__ == "__main__":
    p = pathlib.Path("gl_journal_lines_2023-01_2026-09.csv")
    print(json.dumps(build_manifest(p), indent=2))
```

**Output** (illustrative):

```json
{
  "file": "gl_journal_lines_2023-01_2026-09.csv",
  "sha256": "<64-hex digest>",
  "record_count": 1842211,
  "total_debits": "9482113345.17",
  "total_credits": "9482113345.17",
  "balanced": true,
  "collected_utc": "2026-11-10T02:31:47+00:00"
}
```

#### Mobile Devices and Ephemeral Messaging

- Isolate the device from networks (airplane mode or a Faraday enclosure) to prevent remote wipe, but be aware that changing state can affect data.
- Document the device's make, model, serial number, IMEI, OS version, lock state, and any passcode obtained lawfully.
- Prefer a *full file system* extraction where lawful and feasible, because logical backups often omit app databases. Capability varies by device, OS version, and tooling.
- Instruct custodians to disable disappearing messages and auto-delete settings immediately. Organizations should prohibit or technically control ephemeral messaging for business use.
- For personal devices used for business, rely on policy, consent, and counsel-led protocols.

### Chain of Custody

**Purpose:** To prove that the item presented in court or to a regulator is the same item that was collected and has not been altered, substituted, or contaminated.

**Required elements for each item:**

- Unique evidence identifier and description (make, model, serial number, source location)
- Who collected it, when, where, and how
- Hash values at acquisition and at each transfer
- Packaging method and tamper-evident seal numbers
- Each transfer: releasing person, receiving person, date/time, purpose
- Storage location and access controls (logged access to the evidence vault)
- Disposition (return, destruction authorized by counsel, retention)

**Example: Chain-of-custody log (illustrative)**

| Item ID | Description | SHA-256 (truncated) | Date/Time | Released by | Received by | Purpose | Location |
| --- | --- | --- | --- | --- | --- | --- | --- |
| EV-014-001 | Laptop SSD, serial XYZ123, controller's workstation | `3f9c...e1a7` | 2026-11-10 09:05 | IT Manager (J. Cruz) | Examiner (A. Reyes) | Forensic imaging | Lab, bay 2 |
| EV-014-001-IMG | Forensic image LT-0412.dd | `3f9c...e1a7` | 2026-11-10 09:55 | Examiner (A. Reyes) | Evidence custodian (M. Santos) | Secure storage | Vault, shelf C |
| EV-014-001-WC | Working copy of image | `3f9c...e1a7` | 2026-11-11 08:30 | Evidence custodian (M. Santos) | Analyst (R. Lim) | Transaction analysis | Analysis server |

**Best practices:**

- Maintain at least two copies of key acquisitions on separate media, with the original held offline.
- Re-verify hashes at transfer points and before analysis.
- Use write-once or access-logged storage for evidence repositories.
- Keep working copies separate from the preserved original. Analysts never work on the original.
- Record time zones explicitly. Timestamp inconsistencies are a frequent source of cross-examination.

### Authentication and Admissibility

Preservation quality determines whether evidence can be authenticated and admitted. Under the U.S. Federal Rules of Evidence (FRE), relevant provisions include:

- **FRE 901:** Authentication requires evidence sufficient to support a finding that the item is what the proponent claims. Chain-of-custody records, hash verification, and system-process testimony all contribute.
- **FRE 902(13) and 902(14):** Allow self-authentication of records generated by an electronic process or system, and of data copied from an electronic device, medium, or file, via a qualified person's certification (902(14) specifically contemplates authentication by hash value comparison).
- **FRE 803(6):** The business-records exception for regularly kept records, which supports admission of ledgers and system data.
- **FRE 1006:** Permits summaries, charts, or calculations of voluminous records, which is central to forensic accounting exhibits. The underlying data must be preserved and made available. Rule 1006 was amended effective December 1, 2024; confirm current text.
- **FRE 702:** Governs expert testimony. The 2023 amendment clarified that the proponent must show it is more likely than not that the testimony meets the admissibility requirements, including a sufficient factual basis. Preservation gaps can weaken the "sufficient facts or data" showing.

Admissibility rules differ outside the United States, and many jurisdictions weigh integrity evidence more flexibly. The preservation discipline is nonetheless the same.

### Preserving Financial Records: Integrity and Forensic Accounting Specifics

**Spreadsheets and models:**

- Do not open the original. Copy at the file-system level to retain created, modified, and accessed timestamps, then work on the copy.
- Preserve native files (formulas, hidden sheets, comments, tracked changes, document properties, version history, and external links), not only PDFs or printouts.
- Capture cloud-version history (for example, SharePoint/OneDrive versions) before it rolls off.

**Period-end and adjustment evidence:**

- Preserve top-side adjustments, manual journals, reclassifications, consolidations, and elimination entries together with their approvals.
- Preserve the close calendar, checklists, and sub-certifications.
- Preserve sales-side evidence for revenue investigations: contracts, side letters, purchase orders, shipping and delivery documents, customer correspondence, credit memos, and return authorizations.

**Bank and third-party records:**

- Send preservation letters to financial institutions and processors, because their retention schedules are outside the client's control.
- Preserve online banking user logs, dual-control and token logs, and positive-pay files.

**Audit workpapers and auditor communications:**

- Auditors of issuers are bound by SOX and PCAOB retention rules (seven years). Client-side hold notices should cover auditor correspondence, management representation letters, and PBC (provided-by-client) schedules.

**Forensic accountant responsibilities:**

- Advise counsel on data sources and risks, and engage under counsel's direction where privilege or work-product protection is sought.
- Segregate privileged materials and document the protocol.
- Maintain separate working files that never alter source evidence.
- Retain engagement workpapers according to professional standards and the matter's hold.
- Avoid actions that could constitute altering evidence, such as "fixing" spreadsheets, re-running reports that overwrite earlier outputs, or running updates on systems under examination.

### Spoliation: Standards, Sanctions, and Defensibility

**Typical elements of a spoliation finding (U.S. civil):**

1. The party had a duty to preserve.
2. The information was lost or destroyed.
3. Loss occurred because the party failed to take reasonable steps (for ESI under Rule 37(e)).
4. The information cannot be restored or replaced.
5. Prejudice resulted, or the party acted with intent to deprive.

Courts outside the federal ESI framework, including state courts and non-ESI evidence, apply their own standards. Some recognize negligence-based adverse inferences, and some recognize independent spoliation torts. Standards vary significantly.

**Possible consequences:**

- Monetary sanctions and fee-shifting
- Preclusion of evidence or defenses
- Adverse-inference jury instructions
- Dismissal or default judgment
- Criminal exposure for obstruction (for example, 18 U.S.C. §§ 1512(c), 1519)
- Regulatory penalties and reputational harm
- For professionals, discipline by licensing bodies and loss of credibility as a testifying expert

**Defensibility factors courts and regulators look at:**

- Promptness in identifying the trigger and issuing the hold
- Reasonableness and documentation of scope decisions
- Evidence that auto-delete and routine destruction were suspended
- Acknowledgment tracking and follow-up
- Technical enforcement rather than reliance on custodian discretion alone
- Handling of departing employees, device refreshes, and third-party data
- Good-faith responses to discovered loss, including prompt remediation and disclosure

### Cross-Border and Privacy Considerations

Preservation can conflict with data-protection and state-secrecy laws.

- **GDPR (EU/EEA and similar regimes):** Storage-limitation and data-minimization principles must be balanced against preservation duties. Preservation can rely on legitimate interests or on the legal-claims exemptions (for example, Art. 17(3)(e) permits retention needed for the establishment, exercise, or defense of legal claims). Document the necessity analysis, restrict access, and limit preserved scope.
- **International transfers:** Moving preserved data across borders may require a transfer mechanism (for example, standard contractual clauses or an adequacy framework). Where possible, preserve in place and move only what is necessary.
- **Blocking statutes and secrecy laws:** Some jurisdictions (for example, France, Switzerland) restrict gathering or transferring information for foreign proceedings. China's data-security and personal-information laws restrict providing data to foreign judicial or enforcement authorities without approval. Seek local counsel before collection.
- **Employee privacy and works councils:** Monitoring and device imaging may require notice, consultation, or consent.
- **Practical approach:** Preserve in place under local hold, defer cross-border transfer, use protocols from recognized international guidance (such as the Sedona Conference International Principles), and keep a record of the proportionality reasoning.

### Metrics and Cost-Benefit Analysis

| Metric | Formula / Definition | Use |
| --- | --- | --- |
| Time-to-hold | $T_{hold}=t_{notice}-t_{trigger}$ | Measures promptness of issuance |
| Acknowledgment rate | $A=\dfrac{n_{ack}}{n_{notified}}\times 100\%$ | Measures custodian compliance |
| Preserved volume | $V=\sum_{k=1}^{K}(m_k+o_k+d_k)$ | Estimates storage and processing scope (mail, cloud, device) |
| Effective volume | $V_{eff}=V\,(1-\delta)$ | Adjusts for deduplication rate $\delta$ |
| Expected sanction exposure | $E[L]=p\,(S+C_{adv})$ | Compares preservation cost to downside |

**Worked example (illustrative assumptions):**

- $K=18$ custodians. Average mailbox $m=25$ GB, cloud drive $o=15$ GB, laptop used space $d=200$ GB.
- Per custodian $=240$ GB, so $V=18\times 240=4{,}320$ GB (about 4.32 TB).
- With $\delta=0.35$: $V_{eff}=4{,}320\times0.65=2{,}808$ GB (about 2.81 TB).
- Suppose the probability of a sanctionable preservation failure without a structured program is $p=0.30$, with sanction and adverse-outcome cost $S+C_{adv}=\$2{,}000{,}000$. Then $E[L]=0.30\times \$2{,}000{,}000=\$600{,}000$.
- If the structured preservation effort costs $C_p=\$45{,}000$, the ratio is $E[L]/C_p=600{,}000/45{,}000\approx 13.3$.

These probabilities and costs are assumptions for teaching purposes and are not empirical benchmarks.

### Worked Example: Suspected Channel-Stuffing at a Manufacturer

**Scenario:** Meridian Components Inc., a fictional listed manufacturer, receives an anonymous hotline report that the VP of Sales and the Regional Controller shipped goods to distributors at quarter-end under side agreements permitting free return, with revenue booked in full. The audit committee retains outside counsel, who engages a forensic accounting firm under a Kovel-style arrangement.

**Timeline of preservation actions:**

| Time | Action | Rationale |
| --- | --- | --- |
| Day 0, 08:00 | Hotline report received; Audit Committee Chair informed | Trigger established; investigation reasonably anticipated |
| Day 0, 14:00 | Counsel confirms duty to preserve; defines provisional scope: FY2025 Q1 to present, sales, finance, shipping, and IT functions | Prompt, documented scope decision |
| Day 0, 17:00 | IT (under counsel's direction) places mailboxes of 18 custodians on hold, suspends mailbox auto-purge and Teams retention deletion, pauses backup rotation, and exports 12 months of audit logs | Silent technical preservation before custodians are alerted |
| Day 1, 07:00 | ERP snapshot with change logs, user and role tables, and approval workflows; control totals computed and hashed | Preserves transaction metadata and system integrity |
| Day 1, 09:00 | Forensic imaging of laptops and phones of the two principal subjects and the sales operations manager; memory capture of unlocked machines | Highest-risk custodians and devices |
| Day 1, 12:00 | Preservation letters sent to the two largest distributors, the freight forwarder, and the company's primary bank | Third-party sources outside company control |
| Day 2, 09:00 | Written hold notice issued to 18 custodians; shredding service suspended; device refresh frozen | Formal hold now issued, with counsel's timing judgment |
| Day 5 | 17 of 18 acknowledgments received; escalation on the remaining custodian | $A=17/18=94.4\%$, follow-up documented |
| Day 30 and every 90 days | Reminder notices and scope review as new custodians or periods emerge | Maintains an ongoing, defensible hold |

**Findings supported by preserved evidence (hypothetical):** ERP change logs show 14 manual entries posted by the Regional Controller within the last 48 hours of each quarter. Chat preservation recovers messages discussing "bridge shipments" and return side-letters that do not appear in the sales contracts, and freight records show shipments dispatched but returned in the following quarter. Because source-to-snapshot control totals reconcile and image hashes verify, the forensic accountant can quantify the revenue overstatement and defend the data's integrity under cross-examination.

### Common Pitfalls

- **Late trigger recognition:** Waiting for formal process (such as a subpoena) when internal facts already made investigation foreseeable.
- **Relying on custodian self-preservation** without technical enforcement or monitoring.
- **Over-narrow scope:** Limiting preservation to the accused individuals and missing approvers, assistants, IT administrators, and shared mailboxes.
- **Ignoring non-email sources:** Chat, mobile messages, collaboration platforms, and personal accounts.
- **Auto-delete left on:** Mailbox, chat, and log retention policies continuing to purge data.
- **Device lifecycle events:** Laptop refresh, reimaging, or departed-employee account deletion proceeding during the matter.
- **Original data modified:** Opening, re-saving, or re-running reports on original evidence.
- **Weak documentation:** Missing hash values, undocumented transfers, or inconsistent time zones.
- **Not preserving metadata:** Exporting to PDF or printing and losing native fields.
- **Forgetting third parties:** Banks, vendors, and outsourced providers with independent retention schedules.
- **Never releasing holds:** Indefinite holds create cost and privacy risk. Release should be written, reasoned, and authorized by counsel.
- **Cross-border violations:** Transferring personal data or restricted information without a lawful basis.

### Best-Practice Checklist

1. Record the trigger date and the reasoning for the preservation decision.
2. Involve counsel at the outset, and structure the forensic engagement through counsel where privilege matters.
3. Build or update the data map: custodians, systems, retention settings, owners.
4. Apply technical holds and suspend auto-deletion and disposal processes.
5. Issue a clear written notice and track acknowledgments to completion.
6. Preserve ERP data with metadata, change logs, and control totals.
7. Acquire high-risk devices forensically with write blockers and verified hashes.
8. Send preservation letters to third parties.
9. Maintain chain-of-custody records for every item and transfer.
10. Separate originals from working copies, and analyze only copies.
11. Re-issue reminders periodically, add new custodians, and update scope as facts develop.
12. Address departing employees, device refresh, and system migrations through hold-aware processes.
13. Manage privacy and cross-border constraints through documented proportionality analysis.
14. Release holds only upon written authorization, then restore normal retention and document the release.

**Key Points**

- The preservation duty is triggered by *reasonable anticipation* of litigation or investigation, not by formal service of process.
- A legal hold is both a legal instrument (notice) and a technical program (system-level suspension of deletion).
- Forensic integrity depends on write-blocked acquisition, cryptographic hashing, documented chain of custody, and working only from verified copies.
- For financial evidence, transaction **metadata and audit trails** are as important as ledger amounts, and completeness is demonstrated through control totals.
- FRCP 37(e) ties the harshest ESI sanctions to **intent to deprive**, but lesser measures can follow from prejudice caused by failure to take reasonable steps. Criminal statutes such as 18 U.S.C. § 1519 do not require a pending proceeding.
- Defensibility rests on promptness, reasonableness, documentation, technical enforcement, and good-faith remediation.
- Data-protection and blocking laws can limit how and where evidence is preserved and transferred, and local counsel input is needed in multinational matters.

**Conclusion**

Evidence preservation and legal hold practice combines legal duty, forensic technique, and records governance. For forensic accountants, the quality of preservation determines whether quantitative findings can survive scrutiny, because well-preserved, verifiable data supports sound damages calculations, defensible expert opinions, and credible regulatory responses. A disciplined, documented, counsel-directed process that pairs written notices with technical enforcement and rigorous chain of custody is the most reliable way to protect evidence and the organization.

**Related Topics**

- Electronic discovery (EDRM) processing, review, and production workflows
- Digital forensic acquisition from cloud, mobile, and IoT sources
- Forensic data analytics for journal entry testing (Benford's Law, duplicate and gap analysis)
- Privilege, work product, and Kovel arrangements in forensic engagements
- Records retention schedules and information governance programs
- Expert reports, FRE 702 reliability, and testimony preparation
- Whistleblower program design and investigation protocols
- Cross-border investigations: GDPR, blocking statutes, and data-transfer mechanisms
- Incident response and breach forensics for financial systems
- Digital asset and cryptocurrency evidence preservation and tracing