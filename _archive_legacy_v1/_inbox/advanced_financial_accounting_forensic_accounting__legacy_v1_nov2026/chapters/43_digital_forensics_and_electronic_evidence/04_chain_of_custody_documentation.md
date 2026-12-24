## Chain of Custody Documentation


### Introduction and Scope

**Chain of custody** (called *continuity of evidence* in many Commonwealth jurisdictions) is the documented, chronological record showing who collected, held, transferred, examined, stored, and disposed of an item of evidence, when each event occurred, where it occurred, why, and in what condition the item was at each point. **Chain of custody documentation** is the set of forms, logs, labels, hash records, photographs, and system audit trails that produce this record.

The documentation answers four questions that opposing counsel, regulators, and courts commonly ask:

1. **Identity:** Is this item the same one that was collected?
2. **Integrity:** Is it in the same condition, with no alteration, addition, or loss?
3. **Continuity:** Is every period of possession accounted for, with no unexplained gaps?
4. **Accountability:** Can each person who handled it be named, and can each be shown to have been authorized and competent?

In Advanced Financial Accounting and Forensic Accounting engagements, items requiring custody documentation include:

- Paper originals: contracts, ledgers, invoices, checks, receipts, personnel files, handwritten notes, and notebooks.
- Computing devices: laptops, desktops, servers, phones, tablets, and removable media.
- Forensic images, memory captures, and logical collections.
- Electronic productions received from third parties, such as bank records, vendor files, and auditor workpapers.
- ERP, database, and general ledger extracts.
- Derived analytical datasets, load files, and exhibits built from those sources.

**Scope of this reference:** legal and standards framework, principles, item identification and lineage, record anatomy, forms and templates, packaging and sealing, digital and tamper-evident logging with code, time documentation, handling of paper, electronic, and third-party evidence, gap management, metrics, a worked forensic accounting example, testimony preparation, disposition, pitfalls, and a checklist.

> This material is educational and is not legal advice. Admissibility standards, evidentiary rules, and professional requirements vary by jurisdiction and change over time. Verify current rules and consult qualified counsel on any live matter.

### Core Terminology

- **Evidence item:** Any discrete object or data set that is collected or received and tracked separately, with its own unique identifier.
- **Original (best evidence):** The source item as first obtained, for example the physical laptop SSD, the signed paper contract, or the first-generation bank production file.
- **Master image / preserved copy:** A verified, read-only copy of an original, kept as the reference from which working copies are made.
- **Working copy:** A duplicate of a master used for analysis so that the master is never handled during examination.
- **Derived evidence:** Material generated from other evidence, such as extracted tables, processed data sets, reports, and exhibits.
- **Custodian (of evidence):** The person or controlled location (such as a locked vault) currently holding an item. Not to be confused with a *data custodian* in a legal hold, who is a person holding potentially relevant information.
- **Evidence custodian / evidence technician:** The role responsible for the evidence store, intake, issue, and return of items.
- **Transfer:** A change of possession or control, documented with a releasing party, a receiving party, and a time.
- **Seal:** A tamper-evident closure applied to packaging, with a unique number or serial.
- **Cryptographic hash:** A function $H$ that maps data of any length to a fixed-length digest. A change to the data changes the digest with overwhelming probability. SHA-256 is the common current choice for new work, with MD5 and SHA-1 retained only as legacy cross-references.
- **Write blocker:** A hardware or software control that allows reads but rejects commands that could modify a storage device, used when connecting original media for imaging.
- **Provenance:** The documented origin and history of an item, including how it was created, obtained, and transformed. Provenance extends chain of custody to derived material.
- **Custody gap (break):** A period or transition in which possession, location, or condition cannot be accounted for.
- **Disposition:** The final handling of an item: return, retention, transfer to another authority, or authorized destruction.

### Legal and Professional Framework

#### United States Evidence Rules (Federal)

- **FRE 901(a):** The proponent must produce evidence sufficient to support a finding that the item is what the proponent claims it is. Chain-of-custody testimony and records are a common way to satisfy this.
- **FRE 901(b)(1), (b)(4), (b)(9):** Authentication by a witness with knowledge, by distinctive characteristics and circumstances, and by evidence describing a process or system and showing it produces an accurate result.
- **FRE 902(13) and 902(14):** Allow self-authentication of records generated by an electronic process or system, and of data copied from an electronic device, medium, or file, through a certification by a qualified person. The certification for 902(14) can rest on identification by a process of digital identification, such as hash-value comparison.
- **FRE 803(6):** The business-records exception, relevant to ledgers, system logs, and custody logs kept in the regular course of an organization's activity.
- **FRE 1001(d) and 1003:** For electronically stored information, an "original" includes printouts that accurately reflect the data, and duplicates are generally admissible unless a genuine question is raised about authenticity or fairness.
- **FRE 1006:** Summaries of voluminous records are permitted when the underlying records are made available. Forensic accounting exhibits depend on documented provenance of the underlying data. The rule was amended effective December 1, 2024, so confirm current text.
- **FRE 702:** Expert opinion must rest on sufficient facts or data. Undocumented or broken custody can undermine the factual foundation of a quantitative opinion.

**Weight versus admissibility:** In many U.S. courts, a gap in the chain of custody affects the *weight* of the evidence more often than its *admissibility*, particularly for items that are unique and readily identifiable, provided there is no affirmative showing of tampering or substitution. Fungible items and data whose integrity is easily altered attract closer scrutiny. [Inference: this general pattern varies by jurisdiction, by the type of evidence, and by the trial judge's discretion.]

**Confrontation and witnesses:** In *Melendez-Diaz v. Massachusetts* (2009), the U.S. Supreme Court addressed forensic analyst certificates under the Confrontation Clause, and noted that it is not necessarily the case that every person in the chain of custody must testify. The scope of who must testify depends on the proceeding and on current case law, so consult counsel.

**Expert-reliability framework:** *Daubert v. Merrell Dow Pharmaceuticals* (1993) and later cases direct courts to consider testability, peer review, known or potential error rates, and general acceptance. Documented handling and validated methods support the reliability showing.

#### Criminal and Regulatory Exposure

- **18 U.S.C. § 1519 and § 1512(c):** Criminalize knowingly altering, destroying, concealing, or falsifying records with intent to impede or influence an investigation or proceeding. A falsified or backdated custody record can itself be an obstruction or falsification issue.
- **PCAOB AS 1215 and SEC Rule 2-06 of Regulation S-X:** Impose seven-year retention requirements for audit documentation of issuer audits. Where forensic work overlaps with audit documentation, retention periods affect disposition decisions.

#### Standards and Guidance

| Source | Relevance to custody documentation |
| --- | --- |
| **ISO/IEC 27037:2012** | Guidelines for identification, collection, acquisition, and preservation of digital evidence. It sets the properties of auditability, repeatability, reproducibility, and justifiability, and defines the Digital Evidence First Responder and Digital Evidence Specialist roles. |
| **ISO/IEC 27041, 27042, 27043** | Assurance of methods, analysis and interpretation, and investigation processes |
| **NIST IR 8387** | *Digital Evidence Preservation: Considerations for Evidence Handlers.* Addresses documentation, handling, and preservation concerns for digital evidence. Verify the current version. |
| **NIST SP 800-86** | Guide to integrating forensic techniques into incident response, including collection, examination, and reporting |
| **IETF RFC 3227** | Guidelines for evidence collection and archiving, including documentation expectations and order of volatility |
| **IETF RFC 3161** | Time-Stamp Protocol, used to prove that a digest (for example, of a custody log) existed at a given time |
| **SWGDE best-practice documents** | Practitioner guidance on evidence handling, documentation, and imaging |
| **ISO/IEC 17025:2017** | Laboratory competence standard. It requires controlled identification, handling, and records for test items. |
| **UK Forensic Science Regulator Codes** and **ACPO Good Practice Guide for Digital Evidence** | UK guidance, including principles on audit trails and competent handling. The ACPO guide is older and has been succeeded by newer guidance in places, so verify the current UK position. |
| **AICPA SSFS No. 1** | Standards for CPAs performing forensic services, including competence, due care, and handling of client and evidentiary materials |

### Principles of Chain of Custody Documentation

1. **Contemporaneous recording.** Record events when they happen. Records created long afterward are weaker and invite challenge.
2. **Unbroken continuity.** Every change of possession is documented, and the person who receives an item is the same person recorded as receiving it from the previous holder.
3. **Minimal handling.** Fewer transfers mean fewer opportunities for error and fewer people who may need to testify. Originals are handled as little as possible.
4. **Unique identification.** Every item, copy, and derivative has a unique identifier that never changes and is never reused.
5. **Integrity evidence at each transfer.** For electronic evidence, hash values are re-verified at hand-offs. For physical evidence, seal numbers, condition notes, page counts, and photographs serve the same purpose.
6. **Authorized and competent handlers.** Access is limited to named personnel, and access to storage is logged.
7. **Secure storage between transfers.** A custody record that shows a handler "holding" an item is only as strong as the evidence that storage was secure.
8. **Separation of original and working material.** Analysis happens on copies, and the master is accessed only for verification and duplication.
9. **Transparent anomalies.** Any deviation, including loss of a seal, a late entry, or a mismatch, is documented with an explanation and never quietly corrected.
10. **Tamper-evident records.** The custody record is itself protected against alteration, with append-only entries, no overwriting, and independent anchoring.

### Evidence Identification and Lineage

#### Identifier Scheme

A hierarchical identifier ties each derivative to its parent. A common pattern is `CASE-ITEM[-SUFFIX]`:

| Identifier | Meaning |
| --- | --- |
| `EV-031-001` | Item 1 in case 031: an original paper binder |
| `EV-031-002` | Item 2: an original laptop (physical) |
| `EV-031-002-IMG` | Master forensic image of EV-031-002 |
| `EV-031-002-WC1` | Working copy 1 of the master image |
| `EV-031-002-OUT-004` | Derived output 4 from analysis of the working copy |
| `EV-031-004` | Item 4: an electronic production received from a bank |
| `EV-031-004-WC1` | Working copy of the production |

**Rules:** Identifiers are assigned at the moment of collection or receipt. They are not changed or reused. Each derivative's record names its parent and the process that produced it.

#### Lineage of Evidence

The lineage diagram below shows how identity and integrity carry from an original through master, working copy, and derived exhibit.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 400" width="960" height="400" role="img" aria-labelledby="linTitle">
<title id="linTitle">Evidence Lineage and Hash Anchors (svg_diagram)</title>
<rect x="0" y="0" width="960" height="400" rx="10" fill="#ffffff" stroke="#c9d1e6" />
<text x="480" y="32" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#1a1a2e">Evidence Lineage and Hash Anchors (svg_diagram)</text>
<rect x="30" y="80" width="190" height="95" rx="8" fill="#fff4e6" stroke="#e8590c" stroke-width="1.5" />
<text x="125" y="106" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">Original</text>
<text x="125" y="127" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">EV-031-002 (laptop SSD)</text>
<text x="125" y="145" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Sealed bag, seal number logged</text>
<text x="125" y="163" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Handled as little as possible</text>
<rect x="270" y="80" width="190" height="95" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="365" y="106" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">Master Image</text>
<text x="365" y="127" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">EV-031-002-IMG</text>
<text x="365" y="145" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Anchor: source hash equals image hash</text>
<text x="365" y="163" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Read-only vault storage</text>
<rect x="510" y="80" width="190" height="95" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="605" y="106" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">Working Copy</text>
<text x="605" y="127" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">EV-031-002-WC1</text>
<text x="605" y="145" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Hash re-verified before use</text>
<text x="605" y="163" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Analysis on this copy only</text>
<rect x="750" y="80" width="190" height="95" rx="8" fill="#ebfbee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="845" y="106" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">Derived Output</text>
<text x="845" y="127" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">EV-031-002-OUT-004</text>
<text x="845" y="145" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Parent ID, tool, version, query</text>
<text x="845" y="163" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Hash of output recorded</text>
<line x1="220" y1="127" x2="268" y2="127" stroke="#3b5bdb" stroke-width="2" marker-end="url(#arrL)" />
<line x1="460" y1="127" x2="508" y2="127" stroke="#3b5bdb" stroke-width="2" marker-end="url(#arrL)" />
<line x1="700" y1="127" x2="748" y2="127" stroke="#3b5bdb" stroke-width="2" marker-end="url(#arrL)" />
<text x="244" y="117" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#1a1a2e">image</text>
<text x="484" y="117" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#1a1a2e">copy</text>
<text x="724" y="117" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#1a1a2e">derive</text>
<rect x="30" y="215" width="910" height="60" rx="8" fill="#f8f9fa" stroke="#868e96" stroke-width="1.2" />
<text x="485" y="240" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#1a1a2e">Custody log entry at every transfer of every item</text>
<text x="485" y="260" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Releasing party, receiving party, UTC time, location, purpose, condition, seal number, verified hash</text>
<rect x="30" y="300" width="910" height="75" rx="8" fill="#fff4e6" stroke="#e8590c" stroke-width="1.5" />
<text x="485" y="325" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#1a1a2e">Independent anchors protect the records themselves</text>
<text x="485" y="345" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Signed manifest, trusted timestamp, digest copy held by counsel, append-only log</text>
<text x="485" y="363" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">A hash proves integrity only relative to a digest that was recorded somewhere independent</text>
</svg>

### Anatomy of a Custody Record

#### Required Elements for Each Item

| Element | Content | Why it matters |
| --- | --- | --- |
| Case and item identifiers | Case number, unique item ID, parent item ID for copies and derivatives | Identity and lineage |
| Description | Make, model, serial number, capacity, color, labels, distinguishing marks. For documents: title, date, number of pages, volume count. | Allows later identification of the exact item |
| Source and authority | Where, from whom, and under what authority the item was obtained (consent, engagement letter, subpoena, search warrant, contractual access right) | Supports lawful acquisition |
| Collection details | Who collected it, date and time (UTC and local), exact location, method | Establishes the first link |
| Condition on collection | Physical condition, power state, lock state, encryption state, photographs, seals found intact or broken | Baseline for later comparison |
| Integrity data | Hash values with algorithm names for electronic items. Page counts, Bates ranges, and seal numbers for paper. | Evidence of integrity at that time |
| Packaging | Bag or container type, seal numbers, labels | Tamper-evidence |
| Transfer entries | Releasing person, receiving person, date and time, purpose, location, condition, hash verification result, signatures | Continuity |
| Storage entries | Storage location, access control description, entry and exit logs | Secure custody between transfers |
| Examination entries | Who examined what, when, which tool and version, and whether the original or a copy was used | Accountability |
| Anomalies | Description of any deviation, who discovered it, and the response | Transparency |
| Disposition | Return, retention, transfer, or authorized destruction, with approver and date | Closure |

#### Time Documentation

- Record every time in **UTC** with the local time zone and offset noted, for example `2026-11-10T01:05:00Z (09:05 UTC+8)`.
- Record the clock offset of any running device or workstation relative to a trusted time source when the device's own timestamps are relevant.
- Use a consistent date format such as ISO 8601 across all forms and logs.
- Time-zone inconsistency between logs, forms, and system timestamps is a frequent line of cross-examination.

#### Signatures and Attribution

- Both the releasing and receiving parties sign or electronically attest each transfer, since a single-sided entry cannot demonstrate that the receiving party accepted custody.
- Electronic signatures should be attributable to an authenticated individual account, never a shared login.
- Print the name next to each signature and initial, because initials alone become hard to attribute months later.

### Forms and Templates

#### Evidence Intake and Custody Form

```text
CHAIN OF CUSTODY FORM
Case No.: ________   Item ID: ________   Parent Item ID (if copy): ________
Description: __________________________________________________________
Make/Model/Serial or Page Count/Volumes: ______________________________
Source location: ______________________   Obtained from: ______________
Authority: [ ] Consent  [ ] Engagement  [ ] Subpoena  [ ] Warrant  [ ] Other: ____
Collected by: ___________   Date/Time (UTC): ___________   Local TZ/offset: ____
Condition at collection (photos taken: Y/N, count: __): _________________
Power/Lock/Encryption state: ___________________________________________
Hash (algorithm / value) or Bates/page count: _________________________
Packaging: Bag/Box No.: ______   Seal No.: ______   Seal intact on receipt: Y/N

TRANSFER LOG
| # | Date/Time (UTC) | Released by (print/sign) | Received by (print/sign) | Purpose | Location | Seal No. | Condition | Hash verified (Y/N) |
|---|-----------------|--------------------------|--------------------------|---------|----------|----------|-----------|---------------------|
| 1 |                 |                          |                          |         |          |          |           |                     |

STORAGE ACCESS LOG
| Date/Time In | Date/Time Out | Person | Reason | Seal checked | Initials |

ANOMALIES / NOTES: _____________________________________________________
DISPOSITION: [ ] Returned  [ ] Retained  [ ] Transferred  [ ] Destroyed (authorized by: ____ date: ____)
```

#### Receipt of Third-Party and Client Productions

```text
INCOMING PRODUCTION RECEIPT
Case No.: ________   Production ID: ________   Item ID assigned: ________
From (organization / person): ____________  Via: [ ] Secure portal [ ] Encrypted media [ ] Courier [ ] Email
Request/subpoena reference: ____________   Cover letter retained: Y/N
Date/time received (UTC): ____________   Received by: ____________
Media/file list with sizes: ____________________________________________
Hash provided by sender (algorithm/value): _____________________________
Hash computed on receipt (algorithm/value): ____________   Match: Y/N
Password or key delivered separately: Y/N   Method: _____________________
Virus/malware scan performed before opening: Y/N   Tool/version: ________
As-received copy preserved read-only at: __________________________________
```

### Chain of Custody Lifecycle

```mermaid
flowchart TD
    A["Item identified at source"] --> B["Assign unique item ID, photograph in place"]
    B --> C["Record condition, state, and authority"]
    C --> D{"Electronic or physical?"}
    D -- "Electronic" --> E["Acquire through write blocker or documented method, compute hashes"]
    D -- "Physical" --> F["Record page count, labels, markings, take photographs"]
    E --> G["Package with tamper-evident seal, log seal number"]
    F --> G
    G --> H["First transfer entry: releasing and receiving parties sign"]
    H --> I["Transport under documented conditions"]
    I --> J["Intake at evidence store: verify seal and hash, record condition"]
    J --> K["Secure storage with access log"]
    K --> L{"Examination needed?"}
    L -- "Yes" --> M["Create working copy, check out copy not original, log transfer"]
    M --> N["Analyze and record tool, version, and outputs with lineage"]
    N --> K
    L -- "No" --> O{"Matter resolved?"}
    K --> O
    O -- "No" --> K
    O -- "Yes" --> P["Counsel authorizes disposition"]
    P --> Q["Return, retain, transfer, or destroy with signed record"]
```

### Packaging, Labeling, and Sealing

**Physical evidence and devices:**

- Use tamper-evident bags or containers that cannot be opened and resealed without visible damage.
- Apply a seal with a unique number, and have the collector write initials and the date across the seal edge so that any replacement is visible.
- Use anti-static bags and, where appropriate, shielded (Faraday) bags for devices that may receive remote wipe commands. Document that the device was isolated and when.
- Keep device power cords, keys, tokens, and documented passwords packaged and logged as separate items or as clearly listed accessories.
- Do not label the evidence itself where marking would alter it. Label the container instead.
- Photograph the item in situ, before it is moved, then in the packaging, and photograph the seal.

**Label contents:** case number, item ID, short description, date and time collected, collector name, source location, seal number.

**Paper documents:**

- Do not annotate, highlight, fold, staple, unstaple, or add marks to originals. Work from copies.
- Record the number of pages, volumes, binder or folder labels, and any visible stains, tears, or annotations.
- Make a complete scan or photocopy at intake, number the pages on the copy, and hash the scan. This copy later helps show that the content has not changed, even if a custody gap occurs.
- Where questioned-document examination, ink analysis, or fingerprint recovery may be needed, avoid handling beyond the minimum, avoid removing staples or fasteners, and consult a qualified examiner before additional processing.
- Keep originals in acid-free folders in a controlled, access-logged location.

**Seal verification at each transfer:** The receiving party checks the seal number against the log, checks for signs of tampering, and records the result before signing. If a seal is broken, the transfer is documented as an anomaly with an explanation.

### Digital Custody Documentation

#### Hash Records at Each Hand-Off

For electronic items, record the algorithm and full hash value at collection, at storage entry, and at every transfer in which data moves between systems or media.

**Example: Verifying a received file against a recorded digest**

```bash
# Create a digest record at collection
sha256sum EV-031-004_bank_production.zip > EV-031-004_bank_production.zip.sha256

# Verify at a later hand-off
sha256sum -c EV-031-004_bank_production.zip.sha256
```

**Output:**

```text
EV-031-004_bank_production.zip: OK
```

On Windows, `Get-FileHash -Algorithm SHA256 <file>` provides an equivalent digest. A file-level digest of an archive is distinct from the digest of the data stored inside it, so label which is being recorded.

#### Tamper-Evident Custody Logs: Hash Chaining

A custody log held in a spreadsheet or database can be edited after the fact. A **hash-chained log** makes undetected edits to earlier entries difficult. Each entry $r_i$ is committed together with the digest of the previous entry:

$$h_i = H\left(h_{i-1}\,\Vert\,\text{canon}(r_i)\right),\qquad h_0 = 0^{256}$$

where $\Vert$ denotes concatenation and $\text{canon}(\cdot)$ is a canonical serialization. Altering any $r_k$ changes $h_k$ and every later digest $h_{k+1},\dots,h_n$.

**Limitation:** Anyone with write access to the entire log can recompute every digest, so the chain alone does not prove authenticity. The most recent digest $h_n$ must be anchored independently, for example by a countersigned printout, a copy held by counsel, a digital signature, or an RFC 3161 timestamp token.

**Continuity rules.** For consecutive entries $i$ and $i+1$, the log is continuous when:

$$\text{from}_{i+1}=\text{to}_{i}\qquad\text{and}\qquad t_{i+1}\ge t_{i}$$

and, for any entry that is not a derivation, the recorded content hash is unchanged from the previous entry:

$$s_{i+1}=s_i$$

**Example: Hash-chained custody log with an automated audit**

```python
import hashlib
import json
from datetime import datetime

GENESIS = "0" * 64

def canon(rec: dict) -> str:
    return json.dumps(rec, sort_keys=True, separators=(",", ":"), ensure_ascii=False)

def link_hash(prev: str, rec: dict) -> str:
    return hashlib.sha256((prev + canon(rec)).encode("utf-8")).hexdigest()

def append(log: list, **fields) -> dict:
    prev = log[-1]["entry_hash"] if log else GENESIS
    rec = {"seq": len(log) + 1, **fields}
    log.append({"record": rec, "prev_hash": prev, "entry_hash": link_hash(prev, rec)})
    return log[-1]

def audit(log: list) -> list:
    problems, prev = [], GENESIS
    for i, e in enumerate(log):
        rec = e["record"]
        if rec["seq"] != i + 1:
            problems.append(f"seq {i + 1}: sequence number out of order")
        if e["prev_hash"] != prev:
            problems.append(f"seq {rec['seq']}: prev_hash does not match preceding entry")
        if link_hash(e["prev_hash"], rec) != e["entry_hash"]:
            problems.append(f"seq {rec['seq']}: entry hash mismatch (record altered)")
        if i > 0:
            p = log[i - 1]["record"]
            if rec["from_holder"] != p["to_holder"]:
                problems.append(f"seq {rec['seq']}: continuity break "
                                f"({rec['from_holder']} released, but {p['to_holder']} held)")
            if datetime.fromisoformat(rec["timestamp_utc"]) < datetime.fromisoformat(p["timestamp_utc"]):
                problems.append(f"seq {rec['seq']}: timestamp earlier than previous entry")
            if (rec["action"] != "DERIVE" and rec.get("sha256") and p.get("sha256")
                    and rec["sha256"] != p["sha256"]):
                problems.append(f"seq {rec['seq']}: content hash changed without a DERIVE action")
        prev = e["entry_hash"]
    return problems

if __name__ == "__main__":
    H = "<64-hex SHA-256 of master image>"
    log = []
    append(log, item_id="EV-031-002-IMG", action="DERIVE", from_holder="LAB-BAY-2", to_holder="A. Reyes",
           timestamp_utc="2026-11-10T01:55:00+00:00", purpose="Image created and verified", sha256=H)
    append(log, item_id="EV-031-002-IMG", action="STORE", from_holder="A. Reyes", to_holder="VAULT-A",
           timestamp_utc="2026-11-10T02:10:00+00:00", purpose="Master to read-only vault", sha256=H)
    append(log, item_id="EV-031-002-IMG", action="CHECKOUT", from_holder="VAULT-A", to_holder="M. Santos",
           timestamp_utc="2026-11-11T00:30:00+00:00", purpose="QA hash re-verification", sha256=H)
    append(log, item_id="EV-031-002-IMG", action="RETURN", from_holder="M. Santos", to_holder="VAULT-A",
           timestamp_utc="2026-11-11T01:05:00+00:00", purpose="Returned after verification", sha256=H)

    print("Clean log:", audit(log) or "OK - chain intact, continuity intact")

    # Case (a): record edited, stored entry hash left unchanged
    log[2]["record"]["purpose"] = "Analysis"
    print("Edit without recompute:", audit(log))

    # Case (b): record edited and that entry's own hash recomputed
    log[2]["entry_hash"] = link_hash(log[2]["prev_hash"], log[2]["record"])
    print("Edit with recompute:", audit(log))
```

**Output** (illustrative):

```text
Clean log: OK - chain intact, continuity intact
Edit without recompute: ['seq 3: entry hash mismatch (record altered)']
Edit with recompute: ['seq 4: prev_hash does not match preceding entry']
```

If an editor recomputes *every* later entry as well, the chain verifies cleanly. That is why the final digest $h_n$ must be recorded outside the system being protected.

#### Electronic Evidence Management Systems

Organizations with higher evidence volumes use evidence management or laboratory information management systems. Desirable features include:

- Unique, immutable item identifiers and parent-child lineage.
- Role-based access control with individual authenticated accounts and no shared credentials.
- Append-only audit trails that capture user, action, time, and prior values.
- Barcode or QR scanning at intake, issue, and return to reduce transcription errors.
- Automatic hash capture and re-verification workflows.
- Storage-location tracking, with alerts for overdue returns.
- Export of signed custody reports for court or regulator use.
- Backups of the audit trail, with periodic external anchoring of the log state.

Tool features and compliance claims vary by product, so validate them against the organization's requirements before relying on them.

#### Secure Electronic Transfer

When evidence moves electronically, for example from a client's IT team to the forensic firm, or between firms:

- Use an encrypted transfer method with authenticated parties. Record the method, the sender, the recipient, and the time.
- Send hashes through a different channel from the data where practicable.
- Deliver keys or passwords separately from the data.
- On receipt, verify the hash, then preserve an **as-received** copy read-only, and work from copies.
- Scan incoming media for malware in an isolated environment before opening, and record the scan. This should not alter the as-received copy.
- Record the receipt in the custody log with the sender's stated hash and the computed hash.

#### Transport

- Hand-carry high-value or sensitive items where possible, or use a bonded courier with tracking and signature on delivery.
- Document the vehicle or carrier, the route or tracking number, the packaging, and the seal number on departure and on arrival.
- Do not leave evidence unattended in vehicles, hotel rooms, or unlocked offices. If unavoidable, document the circumstances and the controls that applied.

### Custody Documentation Across Evidence Types in Forensic Accounting

| Evidence type | Custody-specific considerations |
| --- | --- |
| Original paper records | Record volumes and page counts, scan at intake, avoid marking originals, restrict handling, and store in a controlled location. Record any signs of alteration, such as erasures or inconsistent ink, without cleaning or marking. |
| Laptops, desktops, servers | Photograph, record serial numbers and states, isolate from networks as appropriate, seal, then image through a validated write blocker and record hashes. |
| Mobile devices | Record IMEI, OS version, lock state, and isolation method. Document extraction level and tool. Keep the device sealed and powered under documented conditions. |
| Removable media | Record markings and serial numbers. Image through a validated write blocker, since a physical write-protect switch is not by itself reliable evidence of protection. |
| Third-party productions | Preserve the cover letter, the request or subpoena reference, the transmission method, and the sender's hash. Keep an as-received copy. |
| ERP and database extracts | Record the query or report definition, extraction time, user, system version, filters, record counts, control totals, and file hash. Preserve the extraction script. |
| Client-supplied (PBC) schedules and workpapers | Record who provided the file, when, how, and in what format. Note whether the client generated it from the system or edited it manually. |
| Cloud and SaaS exports | Record account, tenant, export tool, scope, date range, time, and the hash of the export package. Preserve audit logs. |
| Derived analytics and exhibits | Record parent item IDs, the tool and version, scripts or queries, parameters, and output hashes so that the analysis can be reproduced. |
| Interview recordings and notes | Record date, time, attendees, device used, and hash of the recording. Store with the same controls as other evidence. |

**Provenance of data:** For quantitative opinions, the question "where did this number come from?" often reaches back to a data source. A documented lineage from source system to extract to working file to exhibit supports the data-foundation showing and enables a second analyst to reproduce the figures.

### Documenting Derived Evidence and Analysis

When a working copy is used to create outputs, record:

- The parent item identifier and its verified hash before analysis began.
- The date, time, analyst, and workstation.
- The tool name and version, and key settings.
- The scripts, queries, or procedures run, saved with the evidence.
- The hash of each output file.
- Any filters or exclusions applied and the reasons.

**Example: Analysis provenance record**

```text
DERIVED ITEM: EV-031-005-OUT-002 (payroll anomaly report)
Parent item(s): EV-031-005-WC1 (ERP payroll extract, working copy)
Parent hash verified before use (SHA-256): <64-hex digest>   Time (UTC): 2026-11-12T03:20:00Z
Analyst: R. Lim      Workstation: FA-ANALYSIS-02
Tools: Python 3.12, pandas 2.x (versions recorded in requirements.lock)
Script: payroll_dup_bank_accounts.py (hash recorded: <64-hex digest>)
Parameters: period 2024-01 to 2026-09; exclude voided pay runs; match on normalized bank account number
Output file: payroll_dup_bank_accounts.csv   Hash: <64-hex digest>   Rows: 31
Notes: 3 pay runs excluded as voided per ERP status flag. List attached.
```

### Custody Gaps, Breaks, and Remediation

#### Common Break Types

| Break type | Example |
| --- | --- |
| Missing transfer entry | Item appears in a new location with no record of who moved it |
| Mismatched handoff | A releasing party is named, but the previous record shows a different holder |
| Unsecured storage | An item left in an open office or an unlocked vehicle |
| Seal anomaly | Seal number does not match the log, or the seal is broken |
| Hash mismatch | A recomputed hash differs from the recorded value |
| Time inconsistency | Entries out of order, or two locations at the same time |
| Late or backdated entry | Entry created long after the event, or with a time that does not match system records |
| Undocumented handling | Original opened or used for analysis without a log entry |
| Missing signatures | One party's attestation absent |
| Multiple unlogged copies | Copies made without identifiers or hashes |

#### Response Procedure

```mermaid
flowchart TD
    A["Discrepancy discovered"] --> B["Stop handling the item, secure it, and notify supervisor and counsel"]
    B --> C["Document what was found: time, place, who discovered, condition"]
    C --> D["Preserve current state: photographs, seal check, hash verification"]
    D --> E["Establish facts: interview handlers, review access logs, badge records, video, system audit trails"]
    E --> F{"Evidence of alteration or substitution?"}
    F -- "No evidence" --> G["Compare against independent integrity anchors: intake scan, page count, earlier hash, duplicate copy"]
    F -- "Possible" --> H["Escalate to counsel, assess whether the item can still be relied upon, consider additional examination"]
    G --> I["Write a contemporaneous memorandum to file stating facts, limits, and conclusions"]
    H --> I
    I --> J["Record a late or corrective entry as a new entry, never overwrite the original record"]
    J --> K["Implement corrective action to prevent recurrence"]
```

**Principles of remediation:**

- Never overwrite or delete a prior entry. Corrections are added as new, dated entries that reference the entry being corrected.
- Late entries are labeled as late, giving the date written, the date of the event, and the reason for delay.
- Do not guess. State what is known, what is not known, and what independent evidence supports the conclusion about integrity.
- Where integrity can be shown by independent means (such as a hash recorded before the break and recomputed after), document the comparison. Gaps then bear on weight less severely.
- Inform counsel promptly, because disclosure decisions and the effect on admissibility are legal questions.

#### Exposure Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Transfer count | $n_T$ = number of custody transfers per item | Fewer transfers generally mean lower risk and fewer potential witnesses |
| Unsecured exposure time | $E=\sum_i (t_{i+1}-t_i)\,u_i$ where $u_i=1$ if the holder's storage between entries was unsecured or unlogged, otherwise $0$ | Quantifies the window of vulnerability |
| Continuity compliance | $C=\dfrac{n_{ok}}{n_{T}}\times 100\%$, where $n_{ok}$ counts transfers with matching handoffs, valid times, signatures, and hash checks | Process quality measure |
| Hash verification rate | $V=\dfrac{n_{verified}}{n_{required}}\times 100\%$ | Compliance with hash-at-handoff policy |
| Late-entry rate | Late entries divided by total entries | Indicator of contemporaneous recording discipline |

Targets should be set by policy. A compliance target of 100% for continuity and hash verification is typical for new engagements.

### Roles and Responsibilities

| Role | Responsibilities |
| --- | --- |
| Engagement lead / forensic accountant | Directs scope, ensures the process meets professional and legal standards, reviews custody records for completeness |
| Counsel | Determines authority, privilege handling, and legal consequences of any break |
| Collector / first responder | Identifies, photographs, packages, and documents items at the source |
| Evidence custodian | Controls intake, storage, issue, and return. Maintains access logs and inventories. |
| Examiner / analyst | Works from authorized copies, records analysis steps, and returns materials |
| Witness / second person | Observes critical steps and countersigns where the policy requires |
| QA reviewer | Periodically audits custody records, hash verifications, and storage inventories |
| Client IT or records contact | Supplies data and access, and documents source-side extraction steps |

**Segregation of duties:** Where practicable, the person who manages storage should not be the only person who performs analysis. This reduces the risk that a single individual could alter both the evidence and the record.

### Storage, Inventory, and Audit

- Store evidence in an access-controlled area with a logged entry system, and restrict access to named personnel.
- Maintain an inventory and perform periodic reconciliations, physically checking that each item and seal matches the records.
- Control environmental conditions appropriate to the media: temperature and humidity for paper and magnetic media, and protection from magnetic fields, static, and water.
- Retain at least two copies of key electronic images on separate media, with one held offline.
- Re-verify hashes of master images at defined intervals and before key uses, and log each verification.
- Use write-once or access-logged repositories for master images and manifests.
- Review the custody log and the physical inventory for each active matter on a regular schedule, and record the review.

### Disposition and Retention

- Disposition requires written authorization from counsel or the client, who confirms that no legal hold, regulatory requirement, or pending proceeding requires continued retention.
- Record the date, the approver, the method (return, transfer, secure destruction), and the receiving party.
- Destroy electronic media using a method consistent with the sensitivity of the data and a recognized sanitization standard, and record certificates of destruction. NIST SP 800-88 provides sanitization guidance, and its current revision should be verified.
- Retain custody records and manifests for at least as long as the evidence and any related hold or retention requirement. Longer retention may be required by professional standards or by regulation, for example when the work product forms part of audit documentation.
- Destruction of evidence or custody records while a duty to preserve exists can create serious legal exposure, so never dispose without confirming that the duty has ended.

### Privilege, Privacy, and Cross-Border Considerations

- **Privilege:** Material collected under a counsel-directed engagement may be protected by attorney-client privilege or work-product doctrine, depending on jurisdiction and how the engagement is structured. Mark privileged items, restrict access, and keep privileged review notes separate from the general custody record where counsel advises.
- **Personal data:** Evidence may contain personal or sensitive data subject to data-protection laws. The custody record should document who accessed personal data and for what purpose, and access should be limited to what is necessary.
- **Cross-border transfers:** Moving evidence between countries can trigger transfer restrictions and local-law limits on collection and export. Log the legal basis and mechanism for any cross-border transfer, and consult local counsel before moving data or devices.
- **Employee devices:** Collection from personal devices may require consent, notice, or works-council consultation. Record the authority relied on for each collection.

### Testimony and Cross-Examination Preparation

**Typical questions a witness should be able to answer from the records:**

1. Who collected the item, and how did you identify it as the same item now before the court?
2. Where was it kept between collection and examination, and who had access?
3. How do you know the seal or the contents were not altered?
4. How was the hash computed, by what tool, and where is the recorded value stored?
5. What happened between the dates shown in the log, and are there any unlogged periods?
6. Who else handled the item, and can they be identified?
7. Were any entries made after the fact, and why?
8. Did any anomaly occur, how was it handled, and what independent evidence shows the item was unaffected?
9. How do you know that the derived exhibit comes from this source?

**Practical measures:**

- Prepare a custody summary for each key item that can be understood at a glance, supported by the underlying logs.
- Ensure the witness has reviewed the actual forms and logs before testifying.
- Keep a list of everyone who handled the item, with roles.
- Be ready to explain the hash process in plain language and to describe tool validation.
- Answer exactly what the records show, and state clearly where the records are silent.

### Worked Example: Ghost Employee Payroll Investigation

**Scenario:** Harbor Point Distribution, a fictional company, receives an internal audit finding that several payroll recipients cannot be matched to physical employees. Counsel retains a forensic accounting firm. The evidence includes a paper HR binder, the payroll manager's laptop, a USB drive found in the manager's desk, an electronic payroll extract from the ERP, and a production of account-holder records from the company's bank.

**Evidence inventory**

| Item ID | Description | Type |
| --- | --- | --- |
| EV-031-001 | HR personnel binders, three volumes | Paper original |
| EV-031-002 | Payroll manager's laptop with NVMe SSD | Device |
| EV-031-002-IMG | Verified E01 image of the laptop SSD | Master image |
| EV-031-003 | USB flash drive, 64 GB | Removable media |
| EV-031-004 | Bank production (encrypted archive via secure portal) | Third-party electronic |
| EV-031-005 | ERP payroll extract, FY2024 to FY2026 | System extract |

**Custody log for EV-031-001 (HR binders, illustrative)**

| # | UTC time | Released by | Received by | Purpose | Location | Seal / condition | Verification |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 2026-11-10 01:15 | HR Director (L. Vega) | A. Reyes (collector) | Collection under engagement | HR office, 3rd floor | Binders 1 to 3, 1,214 pages total, no seals | Pages counted by two people |
| 2 | 2026-11-10 02:40 | A. Reyes | Evidence custodian (M. Santos) | Intake and secure storage | Evidence room | Bag B-8841, seal S-5503 applied, photographed | Seal number logged |
| 3 | 2026-11-10 03:05 | M. Santos | R. Lim (analyst) | Full scan | Scanning room | Seal S-5503 intact, opened and recorded | 1,214 pages scanned, scan hash recorded |
| 4 | 2026-11-10 06:10 | R. Lim | M. Santos | Return to storage | Evidence room | Re-bagged B-8842, seal S-5504 | Page count 1,214 confirmed |

**Event and anomaly:** On Day 2, the evidence room's access log showed that a cleaner's badge opened the room at 02:15 UTC on Day 1 before the first intake, during a period in which the binders were not yet stored there. This was an unrelated access to a different room area, but it was flagged by the QA review as a possible conflict between access records and the custody log.

**Response:**

1. The evidence custodian documented the discrepancy as an anomaly.
2. Facility management provided badge records and video, which showed the cleaner entered a different corridor and did not enter the evidence storage area.
3. The binders had not yet been moved into the evidence room at that time, so there was no exposure for the binders.
4. The engagement lead wrote a memorandum to file describing the facts, sources, and conclusion, and counsel was notified.
5. As an independent integrity check, the page count and the intake scan hash were compared with a second scan made after the event. The count and content matched.

**Electronic evidence handling for the laptop (EV-031-002)**

| Step | Action | Verification |
| --- | --- | --- |
| 1 | Collect the running laptop and record state, photographs, serial number, and BitLocker status | Photographs and notes |
| 2 | Capture memory and a live logical image because the volume is encrypted and unlocked, and record the recovery key source | Hash of memory image and logical image |
| 3 | Controlled shutdown, remove the SSD, seal in antistatic bag, log seal number | Seal number recorded |
| 4 | Image through a validated NVMe write blocker to sterile media, compute SHA-256 during the read and verify the image afterward | $H_{src}=H_{img}$ |
| 5 | Store the master image in a read-only vault, and create working copy EV-031-002-WC1 | Hash re-verified before use |
| 6 | Sign the manifest with the examiner's key and obtain a trusted timestamp. Send a digest copy to counsel. | Signature and timestamp token stored |

**Bank production (EV-031-004):** The bank's legal department transmitted an encrypted archive through its portal in response to a subpoena. The receipt record recorded the cover letter, the subpoena reference, the sender's stated SHA-256, and the computed SHA-256, which matched. The as-received copy was stored read-only, and the working copy was decrypted and processed with a recorded script.

**Derived analysis and findings (hypothetical):** The analyst linked 9 payroll recipients to 4 bank accounts shared with the payroll manager's family, using a normalized bank-account match recorded in `payroll_dup_bank_accounts.py`. The estimated overpayment was $412,500 over 22 months. The report cited each source item and included the lineage table so that a second analyst could reproduce the figures from the as-received copies.

**Quantities (illustrative):** If the SSD is $500{,}107{,}862{,}016$ bytes and the effective imaging rate is $350$ MB/s, acquisition takes approximately $500{,}108/350\approx1{,}429$ s, or about 24 minutes. These rates are assumptions for illustration.

**Metrics for the matter:** Across the 6 items, there were 27 recorded transfers, and 27 of 27 had matching handoffs, valid times, and signatures:

$$C=\frac{27}{27}\times100\%=100\%$$

and 11 of 11 required hash verifications were performed:

$$V=\frac{11}{11}\times100\%=100\%$$

One anomaly was recorded and resolved with a memorandum to file.

**Testimony outline:** The forensic accountant explains the chain for each item using the custody log and the lineage table, describes the hash process, explains the anomaly and how independent evidence resolved it, and ties each exhibit number to a parent item and a verified hash.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Recording custody after the fact from memory | Weak, challengeable records | Record at the time of each event |
| Single-signature transfers | Cannot prove the receiving party accepted custody | Require both parties to sign |
| Reusing or reassigning item IDs | Identity confusion | Never reuse identifiers |
| Working directly on originals or masters | Alters evidence or invites claims that it was altered | Use working copies, and log any master access |
| Hash recorded only alongside the data | An editor could change both | Record digests independently and sign them |
| Comparing hashes of different things | False mismatch or false match | Label container hashes and media hashes separately |
| Ambiguous locations such as "the office" | Cannot show secure storage | Record precise location and access control |
| Shared logins on evidence systems | No individual attribution | Use individual accounts |
| Unlogged copies or exports | Lineage cannot be reconstructed | Assign IDs and log every copy |
| Time zones or clock offsets omitted | Cross-examination on timestamps | Record UTC and offsets |
| Overwriting entries to correct errors | Looks like tampering | Add dated correction entries |
| Excessive handling and transfers | More risk and more witnesses | Minimize transfers, and plan workflows |
| Leaving evidence unattended while in transit | Possible gap | Use direct hand-carry or tracked courier with seals |
| Missing authority record | Questions about lawful acquisition | Record authority for every collection |
| Destroying evidence or custody records too early | Spoliation exposure | Confirm release of any hold before disposition |

### Best-Practice Checklist

1. Assign a unique item ID at the moment of collection or receipt, and record parent-child relationships for every copy and derivative.
2. Record the authority, source, collector, and condition, with photographs, before moving the item.
3. Record times in UTC, with local time zone and any relevant clock offsets.
4. Package in tamper-evident containers, record seal numbers, and have the collector initial across the seal.
5. For electronic evidence, compute and record SHA-256 (and legacy hashes only where needed for compatibility), and re-verify at each transfer.
6. Require both releasing and receiving parties to sign every transfer.
7. Minimize the number of transfers and the number of people who handle originals.
8. Store evidence in access-controlled, logged locations, and reconcile inventory on a regular schedule.
9. Analyze only working copies, and record analysis tools, versions, scripts, parameters, and output hashes.
10. Preserve as-received copies of all third-party and client productions.
11. Use append-only logs, record corrections as new entries, and anchor log digests independently.
12. Document anomalies immediately, notify counsel, and base conclusions on independent integrity evidence.
13. Manage privilege, privacy, and cross-border constraints through documented protocols.
14. Obtain written authorization before disposition, confirm no hold applies, and record the outcome.
15. Prepare custody summaries and witnesses in advance of any testimony.

**Key Points**

- Chain of custody documentation proves identity, integrity, continuity, and accountability for each evidence item from collection to disposition.
- Every item, copy, and derivative needs a unique identifier and a recorded lineage, so that exhibits can be traced to a verified source.
- Both parties sign every transfer, and each entry records time (UTC), place, purpose, condition, seal number, and verified hash.
- A hash proves integrity only relative to a digest recorded in a place an alterer could not also edit. Signing, trusted timestamps, and independent digest copies provide that anchoring.
- Hash-chained, append-only logs make retroactive edits detectable, with the limitation that the latest digest must be anchored outside the system.
- Gaps in custody often go to weight rather than admissibility in many U.S. courts, but they invite challenge, so document them transparently and support integrity with independent evidence.
- Forensic accounting exhibits depend on documented provenance of data from the source system through each extract and transformation.
- Disposition needs written authorization and confirmation that no legal hold or retention duty remains.

**Conclusion**

Chain of custody documentation converts handling of evidence from an assertion into a record that can be examined, tested, and defended. For forensic accountants, the stakes are practical: the quantitative conclusions of an engagement are only as credible as the evidence behind them, and that credibility depends on a demonstrable path from source to exhibit. Well-designed forms, unique identifiers, hash verification at every hand-off, secure storage with logged access, tamper-evident and independently anchored logs, and honest documentation of anomalies make that path visible. The goal is a record that allows an independent reviewer to confirm what was collected, who held it, what was done to it, and that the item presented is the item collected.

**Related Topics**

- Evidence preservation and legal hold execution
- Forensic imaging, write blocking, and hash validation
- Authentication and admissibility of electronic evidence (FRE 901, 902(13), 902(14))
- Forensic data acquisition from ERP systems and database exports
- Digital signatures, RFC 3161 timestamping, and tamper-evident logging
- Evidence management systems and laboratory information management systems
- Privilege, work product, and Kovel arrangements in forensic engagements
- Third-party subpoena responses and bank record productions
- Expert reports, FRE 702 reliability, and testimony on evidence handling
- Records retention, evidence disposition, and sanitization standards
- Laboratory quality systems and accreditation under ISO/IEC 17025