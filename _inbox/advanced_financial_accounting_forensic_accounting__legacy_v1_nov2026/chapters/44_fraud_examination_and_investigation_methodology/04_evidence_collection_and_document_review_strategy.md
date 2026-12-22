## Evidence Collection and Document Review Strategy


### 1. Scope and Purpose

Evidence collection and document review turn an investigation plan into a defensible factual record. Collection determines what the examiner can know. Review determines what the examiner does know, how quickly, and at what cost. Errors at either stage are often irreversible: overwritten logs, altered metadata, privileged material produced in error, or a review population so large that the central documents are never read.

This reference covers:

- Evidence concepts, types, and the hierarchy of reliability
- Collection principles, source prioritization, and preservation
- Forensic acquisition of paper, structured, unstructured, mobile, cloud, and collaboration data
- Chain of custody, hashing, and documentation
- Processing, culling, and defensible filtering
- Review platform design, coding protocols, and workflow
- Technology-assisted review (TAR) and its validation
- Privilege, privacy, and cross-border handling during review
- Document authentication, alteration analysis, and linking documents to the theory of the case
- Third-party evidence and legal process
- Production, exhibit management, and quality control
- A worked example, pitfalls, and a checklist

**Note:** This is an educational technical reference, not legal advice. Laws, court rules, tool behavior, and benchmark statistics change, and behavior varies by jurisdiction, platform, and engagement. Items tagged [Unverified] should be confirmed against current primary sources or vendor documentation. Thresholds, recall targets, rates, and time estimates shown are illustrative heuristics, not prescribed standards.

---

### 2. Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| **Evidence** | Information that tends to prove or disprove a fact in issue. Admissibility is a legal determination that varies by forum. |
| **Electronically stored information (ESI)** | Information created, stored, or transmitted in electronic form, including email, databases, chat, logs, and files. |
| **Structured data** | Data organized in defined fields, such as ERP tables, payroll records, and bank files. |
| **Unstructured data** | Free-form content such as email bodies, documents, presentations, and chat messages. |
| **Metadata** | Data describing other data, such as author, created and modified dates, sender and recipient fields, and file paths. |
| **Forensic image** | A bit-for-bit copy of a storage medium, verified by hash. |
| **Logical collection** | Copying specified files or exports without capturing deleted or unallocated space. |
| **Hash value** | A fixed-length digest (for example, SHA-256) that changes if any bit of the input changes. Used to prove integrity. |
| **Chain of custody** | Documented, continuous record of who held evidence, when, where, and why. |
| **Custodian** | A person or system that holds relevant information. |
| **Culling** | Reducing a data population using objective criteria such as date, custodian, file type, and deduplication. |
| **Deduplication** | Removing exact duplicate files, typically by hash, while preserving a record of every custodian who held each document. |
| **Near-duplicate and email threading** | Grouping documents that are highly similar, or messages in the same conversation, so that reviewers handle them together. |
| **Technology-assisted review (TAR)** | Machine-learning methods that prioritize or classify documents using reviewer decisions. |
| **Responsiveness** | Whether a document is relevant to the issues defined for the investigation. |
| **Privilege log** | A list of withheld or redacted documents with the basis for each claim. |
| **Spoliation** | Loss, destruction, or alteration of evidence when a duty to preserve exists. |

---

### 3. Evidence Lifecycle Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 470" width="860" height="470" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="860" height="470" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Evidence Collection and Review Pipeline (svg_diagram)</text>
<rect x="20" y="60" width="150" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="95" y="88" text-anchor="middle" font-weight="bold" fill="#111111">1. Identify</text>
<text x="95" y="106" text-anchor="middle" fill="#111111">sources and custodians</text>
<rect x="200" y="60" width="150" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="275" y="88" text-anchor="middle" font-weight="bold" fill="#111111">2. Preserve</text>
<text x="275" y="106" text-anchor="middle" fill="#111111">hold, silent where needed</text>
<rect x="380" y="60" width="150" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="455" y="88" text-anchor="middle" font-weight="bold" fill="#111111">3. Collect</text>
<text x="455" y="106" text-anchor="middle" fill="#111111">forensic, hashed</text>
<rect x="560" y="60" width="150" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="635" y="88" text-anchor="middle" font-weight="bold" fill="#111111">4. Process</text>
<text x="635" y="106" text-anchor="middle" fill="#111111">extract, index, dedupe</text>
<rect x="740" y="60" width="100" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="790" y="88" text-anchor="middle" font-weight="bold" fill="#111111">5. Cull</text>
<text x="790" y="106" text-anchor="middle" fill="#111111">filter</text>
<rect x="200" y="190" width="190" height="84" rx="8" fill="#fff4e0" stroke="#bb7700" stroke-width="2" />
<text x="295" y="218" text-anchor="middle" font-weight="bold" fill="#111111">6. Review</text>
<text x="295" y="240" text-anchor="middle" fill="#111111">coding, privilege, privacy,</text>
<text x="295" y="258" text-anchor="middle" fill="#111111">issue tagging</text>
<rect x="430" y="190" width="190" height="84" rx="8" fill="#eef7ee" stroke="#2d7a2d" stroke-width="2" />
<text x="525" y="218" text-anchor="middle" font-weight="bold" fill="#111111">7. Analyze</text>
<text x="525" y="240" text-anchor="middle" fill="#111111">timeline, tracing, hypothesis</text>
<text x="525" y="258" text-anchor="middle" fill="#111111">matrix updates</text>
<rect x="660" y="190" width="180" height="84" rx="8" fill="#f3e8fd" stroke="#6633aa" />
<text x="750" y="218" text-anchor="middle" font-weight="bold" fill="#111111">8. Authenticate</text>
<text x="750" y="240" text-anchor="middle" fill="#111111">originals, third parties,</text>
<text x="750" y="258" text-anchor="middle" fill="#111111">integrity checks</text>
<rect x="200" y="330" width="190" height="64" rx="8" fill="#e6f4f1" stroke="#1f7a6d" />
<text x="295" y="358" text-anchor="middle" font-weight="bold" fill="#111111">9. Exhibit and produce</text>
<text x="295" y="376" text-anchor="middle" fill="#111111">redact, log, Bates number</text>
<rect x="430" y="330" width="190" height="64" rx="8" fill="#e6f4f1" stroke="#1f7a6d" />
<text x="525" y="358" text-anchor="middle" font-weight="bold" fill="#111111">10. Retain or dispose</text>
<text x="525" y="376" text-anchor="middle" fill="#111111">per hold and policy</text>
<line x1="170" y1="92" x2="198" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#e1)" />
<line x1="350" y1="92" x2="378" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#e1)" />
<line x1="530" y1="92" x2="558" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#e1)" />
<line x1="710" y1="92" x2="738" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#e1)" />
<line x1="790" y1="124" x2="790" y2="160" stroke="#333333" stroke-width="1.5" />
<line x1="790" y1="160" x2="295" y2="160" stroke="#333333" stroke-width="1.5" />
<line x1="295" y1="160" x2="295" y2="188" stroke="#333333" stroke-width="1.5" marker-end="url(#e1)" />
<line x1="390" y1="232" x2="428" y2="232" stroke="#333333" stroke-width="1.5" marker-end="url(#e1)" />
<line x1="620" y1="232" x2="658" y2="232" stroke="#333333" stroke-width="1.5" marker-end="url(#e1)" />
<line x1="750" y1="274" x2="750" y2="304" stroke="#333333" stroke-width="1.5" />
<line x1="750" y1="304" x2="295" y2="304" stroke="#333333" stroke-width="1.5" />
<line x1="295" y1="304" x2="295" y2="328" stroke="#333333" stroke-width="1.5" marker-end="url(#e1)" />
<line x1="390" y1="362" x2="428" y2="362" stroke="#333333" stroke-width="1.5" marker-end="url(#e1)" />
<line x1="525" y1="190" x2="525" y2="166" stroke="#555555" stroke-width="1.2" stroke-dasharray="5,4" />
<text x="535" y="180" fill="#555555" font-size="10">new leads reopen collection</text>

<text x="430" y="445" text-anchor="middle" font-size="11" fill="`#333333`">Review findings feed back into collection: new custodians, new sources, and revised search criteria.</text>

</svg>

---

### 4. Evidence Types and Reliability

#### 4.1 Evidence Categories

| Category | Examples | Typical use |
| --- | --- | --- |
| **Documentary** | Contracts, invoices, approvals, correspondence, bank records | Establish transactions, authority, and representations |
| **Electronic** | ERP data, email, chat, logs, device artifacts | Establish actions, timing, and access |
| **Testimonial** | Interview statements, declarations | Explain events, authenticate documents, identify sources |
| **Physical** | Original paper, signatures, devices, badges | Authenticity and handwriting analysis |
| **Demonstrative** | Timelines, charts, flow diagrams | Communicate analysis, not independent proof |
| **Analytical** | Data analysis outputs, recalculations | Show patterns and quantum |
| **Third-party** | Bank confirmations, registry filings, customer or vendor records | Independent corroboration |

#### 4.2 Direct and Circumstantial Evidence

Direct evidence proves a fact without inference. Circumstantial evidence supports an inference. Fraud cases rely heavily on circumstantial evidence, so strength comes from independent items pointing the same way. The examiner records the inference being drawn, not only the document.

#### 4.3 Reliability Hierarchy

Reliability generally rises with independence from the subject, originality, contemporaneity, system integrity, and corroboration.

| Stronger | Weaker |
| --- | --- |
| Original records obtained directly from third parties | Copies supplied by the subject |
| Contemporaneous system logs with integrity controls | Manually prepared summaries |
| Native files with metadata | Printouts or screenshots without source files |
| Independent confirmations | Management representations |
| Multiple independent sources agreeing | Single uncorroborated source |

**Key Points**

- Prefer originals and native formats, and record why copies were used if originals were unavailable.
- Weigh each item by its provenance, not only its content.
- Seek corroboration from a source the subject cannot influence.

---

### 5. Collection Strategy

#### 5.1 Core Principles

1. **Preserve before approaching.** Legal holds and silent preservation precede any step that might alert the subject. Destruction or alteration of records to impede an investigation can be a crime in many jurisdictions (for example, 18 U.S.C. 1519).
2. **Least intrusive first.** Sequence collection from low-alerting, low-intrusion sources (existing data, public records) to higher-intrusion sources (devices, interviews).
3. **Collect broadly enough, filter later, and document both.** Over-narrow collection risks missing evidence. Over-broad collection raises privacy and cost issues. Balance with a documented rationale.
4. **Collect forensically.** Use methods that preserve metadata and demonstrate integrity.
5. **Respect law and policy.** Employment, privacy, monitoring, banking secrecy, and cross-border rules constrain collection.
6. **Document everything.** Every query, export, image, and custody transfer needs a record.

#### 5.2 Source Prioritization

Prioritize sources by volatility and by evidentiary value.

$$P_s = V_s \times (1 + R_s)$$

where $V_s \in \{1,\dots,5\}$ is the evidentiary value of source $s$ to the hypotheses, and $R_s \in \{0,\dots,3\}$ is the risk of loss (volatility or subject control). This is an illustrative planning heuristic, not a standard.

**Example**

| Source | $V_s$ | $R_s$ | $P_s$ | Action order |
| --- | --- | --- | --- | --- |
| ERP access logs (30-day retention) | 4 | 3 | 16 | 1 |
| Subject's laptop | 5 | 2 | 15 | 2 |
| Email archive (auto-delete at 90 days) | 5 | 2 | 15 | 2 |
| Chat platform (default retention 30 days) | 4 | 3 | 16 | 1 |
| Vendor master file | 4 | 1 | 8 | 3 |
| Public registry records | 3 | 0 | 3 | 4 |

Ties are broken by access ease and legal readiness. The order of volatility principle (collecting the most transient data first) is widely used in digital forensics.

#### 5.3 Order of Volatility

| Priority | Data type | Why it is volatile |
| --- | --- | --- |
| 1 | Memory and running processes | Lost at shutdown |
| 2 | Active network sessions and cloud session tokens | Expire quickly |
| 3 | System and access logs with short retention | Overwritten by rotation |
| 4 | Chat and collaboration data with retention settings | Auto-deleted |
| 5 | Mailboxes and file shares | Subject to user deletion and retention policy |
| 6 | Disk contents and deleted-file artifacts | Overwritten over time |
| 7 | Backups and archives | Rotated per schedule |
| 8 | Paper records | Shredded or lost |

Live memory capture is rarely needed in accounting fraud matters, but cases that involve unauthorized system access or malware can require it. Decisions belong to digital forensic specialists working with counsel.

#### 5.4 Collection Methods by Source

| Source | Preferred method | Cautions |
| --- | --- | --- |
| **ERP and databases** | Documented query or standard report, with row counts and control totals, plus the audit trail tables | Extracts depend on query logic. Archive the query and the executor's identity. Confirm completeness. |
| **Email** | Server-side export or in-place hold with search, preserving metadata | Do not collect by forwarding. Account for deleted items, archives, shared mailboxes, and journaling. |
| **Laptops and desktops** | Write-blocked forensic image, or logical collection of targeted data under written protocol | Encryption keys, personal data, and local-law limits. |
| **Mobile devices** | Forensic extraction tools, or backup-based acquisition where full extraction is unavailable | Consent, personal content, device lock state, and cloud synchronization. Success varies by device and operating system version [Unverified for current versions]. |
| **Messaging and collaboration platforms** | Platform export tools or compliance APIs, including edit and deletion history if available | Retention settings, ephemeral messaging, thread reconstruction, and cross-border hosting. |
| **Cloud storage and SaaS** | Provider export or administrative collection, with audit logs | Provider terms, shared responsibility, and data location. |
| **Bank and payment data** | Direct bank statements, bank-confirmed records, payment file archives | Secrecy laws, customer consent, and legal process requirements. |
| **Paper records** | Collect originals under custody log, scan at high resolution, and keep originals sealed | Handle with care for handwriting and ink analysis. Do not mark or staple. |
| **Physical access and badge data** | Security system exports with hash and log | System time synchronization. |
| **Third-party systems** | Contractual audit rights, requests through counsel, or legal process | Contract limits, confidentiality, and tipping off. |

#### 5.5 Collection Scope Decisions

Document each scope decision with its rationale.

| Decision | Considerations |
| --- | --- |
| **Custodians** | Subjects, approvers, assistants, process owners, IT administrators, and recipients of key communications |
| **Date range** | Earliest credible indicator, control changes, and a buffer. Use early analysis to validate the range. |
| **Data types** | Include structured data, email, chat, files, and mobile, based on relevance and legal constraints |
| **Search at collection** | Avoid keyword filtering at collection when feasible, so the full population is preserved. Filtering can occur at processing where legal and cost constraints require it. |
| **Non-custodial sources** | Shared drives, collaboration sites, ticketing systems, procurement portals, and expense systems |

---

### 6. Chain of Custody and Integrity

#### 6.1 Hashing

A cryptographic hash function maps data to a fixed-length digest. Any change to the input produces a different digest. SHA-256 is commonly used. MD5 and SHA-1 are considered weak against deliberate collision attacks, but they remain used in some forensic tools for identification and deduplication, so many labs record more than one algorithm.

Integrity verification compares the hash at collection with the hash at each later stage.

$$\text{Integrity holds} \iff H(\text{copy}) = H(\text{original at acquisition})$$

#### 6.2 Custody Record Contents

- Unique item identifier and description
- Source, custodian, and location of collection
- Collector, date, time (with time zone), and method
- Hash algorithm and value at acquisition
- Storage location and access controls
- Each transfer: from, to, date, purpose, and hash verification
- Legal hold reference and privilege designation
- Notes on anomalies (damaged media, partial reads, encryption, unusual conditions)

#### 6.3 Hash Verification Utility

**Example**

```python
import hashlib
import json
import sys
from pathlib import Path

CHUNK = 1024 * 1024  # 1 MiB


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        while chunk := f.read(CHUNK):
            h.update(chunk)
    return h.hexdigest()


def build_manifest(root: Path) -> dict:
    manifest = {}
    for p in sorted(root.rglob("*")):
        if p.is_file():
            manifest[str(p.relative_to(root))] = sha256_file(p)
    return manifest


def verify(root: Path, manifest: dict) -> list:
    problems = []
    seen = set()
    for rel, expected in manifest.items():
        target = root / rel
        seen.add(rel)
        if not target.exists():
            problems.append(("MISSING", rel))
        elif sha256_file(target) != expected:
            problems.append(("MODIFIED", rel))
    for p in root.rglob("*"):
        if p.is_file():
            rel = str(p.relative_to(root))
            if rel not in seen:
                problems.append(("UNLISTED", rel))
    return problems


if __name__ == "__main__":
    mode, folder, manifest_file = sys.argv[1], Path(sys.argv[2]), Path(sys.argv[3])
    if mode == "build":
        manifest_file.write_text(json.dumps(build_manifest(folder), indent=2))
        print(f"Manifest written for {folder}")
    elif mode == "verify":
        issues = verify(folder, json.loads(manifest_file.read_text()))
        if issues:
            for kind, rel in issues:
                print(f"{kind}: {rel}")
            sys.exit(1)
        print("All files verified")
```

**Output** (illustrative):



```
$ python manifest.py build ./collection_001 manifest_001.json
Manifest written for ./collection_001

$ python manifest.py verify ./collection_001 manifest_001.json
All files verified

$ python manifest.py verify ./collection_001 manifest_001.json
MODIFIED: finance/ap_extract.csv
UNLISTED: finance/notes.txt
```

**Design notes:**

- Build the manifest at the time of collection and store it separately from the evidence, ideally with write-once or access-logged storage.
- This script supports integrity checking, and it does not by itself create a legally sufficient chain of custody record. Handling logs and approvals are still required.
- Tools used for forensic acquisition normally generate their own hashes and logs, which should be preserved.

#### 6.4 Custody Log Entry

```yaml
custody_record:
  item_id: "EV-0108"
  case_id: "INV-2026-044"
  description: "Mailbox export, procurement manager, 2022-01-01 to 2026-11-15"
  collected_by: "Forensic Technology Analyst C"
  collected_at: "2026-11-17T08:20:00Z"
  method: "Server-side export, metadata preserved"
  hash_algorithm: "SHA-256"
  hash_at_collection: "<64 hex characters recorded here>"
  storage: "Encrypted evidence repository, access logged"
  transfers:
    - from: "Analyst C"
      to: "Review platform ingestion"
      at: "2026-11-17T13:45:00Z"
      hash_verified: true
  legal_hold: "LH-2026-052"
  privilege_designation: "Prepared at the direction of counsel"
  anomalies: "None recorded"
```

---

### 7. Processing and Culling

#### 7.1 Processing Steps

| Step | Purpose | Notes |
| --- | --- | --- |
| **Ingestion and verification** | Load data, verify hashes and counts | Record exceptions |
| **Extraction** | Expand containers and attachments, extract text and metadata | Track exceptions such as password-protected and corrupted files |
| **OCR** | Convert scanned images to text | Quality varies. Verify on a sample. |
| **Language identification** | Route to appropriate reviewers | Important in multi-country matters |
| **Deduplication** | Remove exact duplicates | Record all custodians per document (global or custodian-level) |
| **Email threading and near-duplicate grouping** | Reduce review volume and improve consistency | Keep the thread's inclusive messages |
| **Date and time normalization** | Standardize time zones | Essential for timelines across countries |
| **Indexing** | Enable search and analytics |  |
| **Personal data and privilege screening** | Flag sensitive material | Supports privacy and privilege workflows |

#### 7.2 Defensible Culling

Culling steps should be objective, documented, and reproducible.

| Filter | Example | Risk |
| --- | --- | --- |
| **Date range** | Remove items outside the look-back period | Misses earlier context if the range is wrong |
| **File type** | Exclude system files and known software files | Over-exclusion of unusual but relevant types |
| **De-NIST (known file lists)** | Remove standard operating system and application files | Low risk |
| **Deduplication** | Remove exact copies | Preserve custodian information |
| **Domain and sender filters** | Remove obvious newsletters and spam | Verify with samples |
| **Search terms** | Retain documents hitting terms | Terms miss synonyms, code words, and misspellings |

Search terms should be tested and refined, not guessed.

#### 7.3 Culling Funnel Metrics

$$\text{Cull rate} = 1 - \frac{N_{\text{retained}}}{N_{\text{processed}}}$$

**Example:** A mailbox collection of 1,850,000 items yields the following funnel.

| Stage | Items | Share of start |
| --- | --- | --- |
| Collected | 1,850,000 | 100.0% |
| After date filter | 1,240,000 | 67.0% |
| After de-NIST and file type exclusion | 1,030,000 | 55.7% |
| After deduplication | 640,000 | 34.6% |
| After search terms and concept clustering | 118,000 | 6.4% |

$$\text{Cull rate} = 1 - \frac{118{,}000}{1{,}850{,}000} \approx 0.936$$

About 93.6 percent of the collected items are not routed to first-level review. The culled items remain preserved so that they can be searched again if the theory changes.

#### 7.4 Search Term Development and Testing

Effective terms combine subject knowledge from interviews and data analysis.

- Include names, aliases, nicknames, project names, entity names, account numbers, and invoice numbers.
- Include code words and euphemisms identified from early review.
- Include misspellings, abbreviations, and foreign-language terms.
- Use proximity and Boolean operators to reduce noise.
- Test on samples. Check hit counts, unique hits, and precision of each term.
- Review a sample of documents that do not hit any term (the null set) to estimate missed relevant material.

**Term precision and unique hit contribution**

$$\text{Precision}_t = \frac{\text{Relevant hits}_t}{\text{Total hits}_t} \qquad \text{Unique contribution}_t = \frac{\text{Hits only from term } t}{\text{Total hits across all terms}}$$

**Example**

| Term | Total hits | Relevant in sample | Precision | Unique hits |
| --- | --- | --- | --- | --- |
| "Apex" w/5 "invoice" | 4,200 | 62% | 0.62 | 1,100 |
| "facilities" AND "commission" | 900 | 71% | 0.71 | 310 |
| "split" w/3 "PO" | 350 | 54% | 0.54 | 190 |
| "cash" w/10 "envelope" | 120 | 83% | 0.83 | 120 |
| "approve" | 210,000 | 4% | 0.04 | 5,600 |

The term "approve" has very low precision, and its large volume dominates cost, so it needs a narrower form, such as proximity to a vendor name or an amount range.

---

### 8. Document Review Strategy

#### 8.1 Review Objectives

Review should answer investigation questions, not only classify documents. The review design flows from the hypothesis register: each coding field should help confirm or disconfirm a hypothesis, identify actors, build the timeline, or support quantification.

#### 8.2 Review Workflow Design

```mermaid
flowchart TD
    A["Processed and culled population"] --> B["Prioritize: analytics, key custodians, hot terms, TAR ranking"]
    B --> C["Issue coding and privilege screening by first-level reviewers"]
    C --> D["Escalate hot, privileged, privacy-sensitive, or unclear documents"]
    D --> E["Second-level review by experienced reviewers and counsel"]
    E --> F["Key document set: exhibits, timeline entries, hypothesis matrix links"]
    F --> G["Findings update theory of the case and collection plan"]
    G --> H{"New custodians, sources, or terms needed?"}
    H -- Yes --> I["Expand collection and search criteria with approval"]
    H -- No --> J["Quality control sampling and closure"]
    I --> B
    J --> K["Production, privilege log, and final exhibit set"]
```

#### 8.3 Review Tiers

| Tier | Reviewers | Tasks |
| --- | --- | --- |
| **First level** | Trained reviewers with language skills | Responsiveness, issue tags, privilege and personal data flags, escalation |
| **Second level** | Senior reviewers and forensic accountants | Resolve escalations, assess significance, tag key documents, refine protocol |
| **Counsel review** | Attorneys | Privilege determinations, legal significance, production decisions |
| **Quality control** | Independent reviewer | Sampling of coding decisions and consistency |

For cross-border matters, first-level review in the source jurisdiction often limits personal data transfers, with only escalated and minimized documents reviewed elsewhere.

#### 8.4 Coding Protocol

A written review protocol is essential for consistency.

**Example**

```yaml
review_protocol:
  case_id: "INV-2026-044"
  version: 2
  background: >
    Allegation: improper payments to distributors, possibly passed to
    public officials. Hypotheses: H1 shell distributors, H2 kickbacks
    with real distributors, H3 legitimate commissions.
  coding_fields:
    responsiveness: ["Responsive", "Not Responsive", "Needs Further Review"]
    issues:
      - "Payment terms and commissions"
      - "Approval bypass or splitting"
      - "Related-party or personal connections"
      - "Government customer contact"
      - "Concealment or code language"
      - "Document alteration or backdating"
    significance: ["Hot", "Warm", "Background"]
    privilege: ["Not privileged", "Potential attorney-client", "Potential work product", "Escalate"]
    personal_data: ["None", "Personal", "Special category", "Escalate"]
    confidentiality: ["Standard", "Highly confidential"]
  key_instructions:
    - "Code the document as it stands. Do not infer facts not in the document."
    - "Hot means directly supports or contradicts a hypothesis, or reveals a new actor or source."
    - "Escalate documents involving in-house or outside counsel."
    - "Flag special category personal data and do not forward outside the review platform."
    - "Do not discuss case facts or reviewed content outside the platform."
  escalation_contacts: ["Review Lead", "Supervising Counsel"]
  qc_sampling: "10 percent of first-level decisions, higher for new reviewers"
  training: "Calibration set of 100 documents, discussed before production review"
```

**Key Points**

- Code facts and issues, not conclusions of guilt.
- Capture "contradicting" evidence as carefully as supporting evidence.
- Keep the protocol under version control, and re-calibrate reviewers whenever it changes.

#### 8.5 Prioritization

Review is rarely linear. Prioritize to find the most informative documents early.

- Start with key custodians and the earliest and latest periods in the date range.
- Use analytics outputs, such as flagged invoice numbers, vendors, and approvers, to seed searches.
- Use communication network analysis to find unexpected participants.
- Use email thread and near-duplicate grouping to review related items together.
- Apply TAR prioritization to surface likely relevant documents early.

#### 8.6 Hot Documents and Key Document Sets

Key documents are those that support or undermine the theory, introduce new actors, or fix critical dates. Keep a curated, version-controlled set with:

- Document identifier and source
- Why it matters (hypotheses affected)
- Authentication status and corroboration
- Timeline entry
- Witness who can authenticate it

---

### 9. Technology-Assisted Review

#### 9.1 Methods

| Method | Description | Use |
| --- | --- | --- |
| **Continuous active learning (CAL)** | The model retrains continuously as reviewers code documents, ranking the remaining population | Prioritization and efficient review |
| **Simple active learning / simple passive learning** | Training on a seed or random set, then classifying | Classification of large populations |
| **Clustering and concept search** | Group similar content, helping reviewers see themes | Early assessment |
| **Communication analytics** | Network of senders and recipients, volume over time | Actor discovery and timeline |
| **Entity extraction** | Names, organizations, amounts, account numbers | Linking people and transactions |

TAR performance depends on the data, the quality of coding, and the proportion of relevant documents. Tool behavior and defensibility standards vary by forum and vendor [Unverified for specific tools].

#### 9.2 Validation Metrics

Validation uses a sample of documents with known human coding.

$$\text{Recall} = \frac{TP}{TP + FN} \qquad \text{Precision} = \frac{TP}{TP + FP} \qquad F_1 = \frac{2 \cdot \text{Precision} \cdot \text{Recall}}{\text{Precision} + \text{Recall}}$$



$$\text{Elusion} = \frac{FN_{\text{sample}}}{N_{\text{sample from null set}}}$$

Elusion is the rate of relevant documents in the discard set (documents the process would not review).

**Example:** After CAL ranking, the team stops review when yield falls. A random sample of 1,500 documents from the unreviewed remainder (the null set) contains 6 relevant documents.

$$\text{Elusion} = \frac{6}{1500} = 0.004 = 0.4\%$$

If the unreviewed set has 80,000 documents, the projected number of missed relevant documents is about $80{,}000 \times 0.004 = 320$.

Estimated recall can then be computed. Suppose the review found 9,600 relevant documents:

$$\text{Recall} \approx \frac{9{,}600}{9{,}600 + 320} \approx 0.968$$

Statistical uncertainty applies. A sample with 6 positives yields a wide confidence interval, so teams often report an interval, such as a 95 percent Wilson or exact binomial interval, and sample larger sets when the stakes are high.

**Example**

```python
import math


def wilson_interval(successes: int, n: int, z: float = 1.96):
    """Wilson score interval for a binomial proportion."""
    if n == 0:
        raise ValueError("n must be positive")
    p = successes / n
    denom = 1 + z**2 / n
    centre = (p + z**2 / (2 * n)) / denom
    margin = z * math.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return max(0.0, centre - margin), min(1.0, centre + margin)


def validate(found_relevant, null_set_size, sample_n, sample_hits):
    elusion = sample_hits / sample_n
    lo, hi = wilson_interval(sample_hits, sample_n)
    est_missed = null_set_size * elusion
    recall = found_relevant / (found_relevant + est_missed)
    # Recall bounds from the interval ends
    missed_hi = null_set_size * hi
    missed_lo = null_set_size * lo
    recall_lo = found_relevant / (found_relevant + missed_hi)
    recall_hi = found_relevant / (found_relevant + missed_lo)
    return elusion, (lo, hi), est_missed, recall, (recall_lo, recall_hi)


if __name__ == "__main__":
    e, ci, missed, r, r_ci = validate(
        found_relevant=9600, null_set_size=80000,
        sample_n=1500, sample_hits=6,
    )
    print(f"elusion={e:.4f}  95% CI=({ci[0]:.4f}, {ci[1]:.4f})")
    print(f"projected missed={missed:.0f}")
    print(f"recall={r:.3f}  95% CI=({r_ci[0]:.3f}, {r_ci[1]:.3f})")
```

**Output** (approximate):



```
elusion=0.0040  95% CI=(0.0018, 0.0087)
projected missed=320
recall=0.968  95% CI=(0.932, 0.985)
```

The recall interval shows why a point estimate alone can overstate certainty. Targets (such as 75 to 80 percent recall in some e-discovery contexts, or higher in investigations) are negotiated or chosen by counsel for the matter, not fixed by a universal rule [Unverified as a standard].

#### 9.3 When Not to Rely on TAR Alone

- Small populations, where full manual review is cheaper than model training
- Non-text evidence, such as images, audio, and handwriting
- Highly coded language not present in the training set
- Matters where completeness expectations are high, for example regulatory productions with agreed protocols

Supplement TAR with search terms, analytics, and targeted review of key custodians.

---

### 10. Privilege, Privacy, and Cross-Border Handling in Review

#### 10.1 Privilege Review

- Identify attorneys, law firms, and legal domains to build screening terms and lists.
- Treat communications with in-house counsel, outside counsel, and agents of counsel as potential privilege.
- Distinguish legal advice from business advice. A lawyer copied on a business email does not automatically create privilege.
- Consider third-party presence, which may defeat privilege.
- Use clawback and non-waiver protections where available (for example, Federal Rule of Evidence 502(d) orders in US federal proceedings, or comparable arrangements in other forums).
- Log withheld and redacted documents as required, with enough detail to support the claim without revealing protected content.

Privilege rules and waiver doctrines differ sharply by country. For example, EU competition investigations do not protect in-house counsel communications (*Akzo Nobel*, C-550/07 P). Design the review protocol jurisdiction by jurisdiction.

**Example of a privilege log entry**

| Control no. | Date | Author | Recipients | Type | Basis | Description |
| --- | --- | --- | --- | --- | --- | --- |
| PRIV-00412 | 2025-03-14 | A. Counsel (Legal) | CFO, Controller | Email | Attorney-client | Email providing legal advice regarding distributor contract terms |
| PRIV-00413 | 2025-03-15 | CFO | A. Counsel (Legal) | Email | Attorney-client | Email requesting legal advice regarding distributor contract terms |

#### 10.2 Personal Data and Special Category Data

Mailboxes contain personal and sensitive information unrelated to the investigation, such as health, family, religion, and union membership. Review design should:

- Flag and segregate special category data
- Exclude personal folders where law or policy requires
- Apply role-based access, so that only needed reviewers see sensitive data
- Redact before transfer or production where required
- Keep an audit log of reviewer access

Cross-border constraints (for example, GDPR transfer rules, China's data export and state secrets rules, and Swiss and French blocking statutes) can require in-region review, approvals, and minimization. Use a separate analysis for each jurisdiction before data leaves its source country.

#### 10.3 Special Handling Categories

| Category | Handling |
| --- | --- |
| **Privileged material** | Escalate to counsel, quarantine, and log |
| **Special category personal data** | Restrict access and minimize |
| **State secrets or classified information** | Stop review, escalate to counsel, and seek local advice |
| **Whistleblower identity** | Restrict access, avoid steps that could identify an anonymous reporter |
| **Medical and financial account data of third parties** | Apply regulatory handling rules and redact where appropriate |
| **Trade secrets and third-party confidential data** | Apply contractual and protective-order controls |

---

### 11. Authentication, Alteration, and Forensic Document Examination

#### 11.1 Authentication Questions

For each key document, ask:

1. Where did it come from, and who had custody?
2. Is the original or native version available?
3. Does the metadata fit the story it tells?
4. Do other independent records corroborate its content and date?
5. Who can testify that it is what it purports to be?

#### 11.2 Indicators of Alteration or Fabrication

| Indicator | Example |
| --- | --- |
| **Metadata anomalies** | Modified date earlier than created date, authoring software inconsistent with the stated source, or creation shortly before production |
| **Sequence anomalies** | Invoice numbers out of order, duplicated, or perfectly sequential from a vendor with other customers |
| **Format inconsistencies** | Different fonts, alignment, or logos on supposedly identical templates |
| **Content inconsistencies** | Tax IDs, addresses, or bank details that do not match registries or prior documents |
| **Date and time conflicts** | Documents dated on holidays, or signed when the signer was traveling |
| **Photocopy-only originals** | Only photocopies or scans exist, with no original for inspection |
| **Signature irregularities** | Signatures that are identical across documents (suggesting a stamp or copy) or inconsistent in stroke pattern |
| **Amount patterns** | Round numbers, Benford deviations, or amounts just below approval limits |
| **Editing artifacts** | Layers, compression differences, or residual text in PDFs |

These are leads for follow-up, not proof of forgery. Examination by a qualified forensic document examiner is advisable for handwriting, ink, paper, and print comparisons.

#### 11.3 Metadata Reasoning

Metadata can confirm or contradict a document's claimed history, but it is also easy to misread.

- File system dates change on copy and transfer operations, so interpret them with knowledge of how the file was collected.
- Email header fields and server logs provide stronger evidence of sending time than user-visible dates.
- Time zones and system clocks can differ, and normalization is essential.
- Metadata can be altered, so corroborate with independent sources.

#### 11.4 Document-to-Transaction Matching

For each transaction in scope, confirm the existence and consistency of the supporting documents.

$$\text{Documentation coverage} = \frac{N_{\text{with complete support}}}{N_{\text{tested}}}$$

**Example:** Of 14 invoices tested, 5 have a purchase order, a receiving report, and an approval, so coverage is $5/14 = 35.7\%$. Gaps are then analyzed to see whether they cluster by approver, vendor, or period.

---

### 12. Third-Party Evidence and Legal Process

#### 12.1 Sources and Methods

| Source | Method | Notes |
| --- | --- | --- |
| **Banks** | Direct statements, confirmations, or legal process | Banking secrecy and customer consent rules vary |
| **Vendors and customers** | Contractual audit rights, confirmation requests | Tipping off risk |
| **Public registries and court records** | Direct search | Verify jurisdiction and date |
| **Former employees** | Voluntary interviews | Confidentiality and privilege constraints |
| **Law enforcement and regulators** | Through counsel | Coordination and waiver implications |
| **Subpoenas and letters rogatory** | Court-supervised processes | Slow, but robust where voluntary cooperation fails |
| **Mutual legal assistance** | Government-to-government channels | Time-consuming and typically through authorities |

Third-party requests can alert the subject. Sequence them after preservation and after the plan for protective steps.

#### 12.2 Confirmations

A confirmation sent directly to a third party and returned directly to the examiner is stronger than one routed through the subject or the client's staff. Control the address, delivery, and return path.

---

### 13. Exhibits, Production, and Quality Control

#### 13.1 Exhibit Management

- Assign unique exhibit numbers and Bates numbers.
- Link each exhibit to the finding, hypothesis, and witness that rely on it.
- Maintain native files and a stable image (such as PDF) for presentation.
- Keep redacted and unredacted versions separately, with a record of the redaction basis.
- Use a master exhibit index to prevent version confusion.

**Example**

```yaml
exhibit_index_entry:
  exhibit_id: "EX-017"
  bates_range: "INV044-0004102 to INV044-0004104"
  description: "Email thread between procurement manager and distributor owner discussing invoice amounts"
  source_item: "EV-0108"
  custodian: "Procurement manager"
  date_range: "2025-02-03 to 2025-02-05"
  hypotheses_affected: ["H2 supports", "H3 weakens"]
  authenticated_by: ["Records custodian", "Distributor owner (planned)"]
  redactions: ["Personal phone number"]
  privilege_status: "Not privileged"
  confidentiality: "Highly confidential"
```

#### 13.2 Production Planning

- Agree format (native, image with load file, or searchable PDF), metadata fields, and de-duplication rules where a counterparty or regulator is involved.
- Apply redactions for privilege, personal data, and non-responsive sensitive content, and verify that redactions remove the underlying text and metadata.
- Stage productions, and keep a record of what was produced, when, and to whom.
- Use clawback and protective order terms where available.
- Test productions with a sample before the full release.

#### 13.3 Quality Control

| Control | Method |
| --- | --- |
| **Coding consistency** | Overturn rate between first-level and second-level reviewers. Investigate reviewers with high overturn rates. |
| **Privilege QC** | Second review of all privilege calls and a sample of documents coded not privileged that hit privilege terms |
| **Redaction QC** | Visual and text-layer verification |
| **Production QC** | Count reconciliation, hash verification, load file checks |
| **Exhibit QC** | Independent check of exhibit contents against the exhibit index |

$$\text{Overturn rate} = \frac{N_{\text{coding changes on second-level review}}}{N_{\text{documents sampled}}}$$

**Example:** In a sample of 400 first-level decisions, second-level reviewers change 38. The overturn rate is $38/400 = 9.5\%$. A rate above the team's tolerance (for example, 10 percent as a heuristic) would trigger additional training or protocol clarification.

---

### 14. Worked Example: Distributor Payments Review

**Scenario:** An audit committee authorized an investigation of payments to 12 distributors in a regional subsidiary, with a hypothesis register covering shell distributors (H1), kickbacks (H2), and legitimate commissions (H3). Counsel engaged the forensic team. Local counsel confirmed that mailboxes must be collected and reviewed in-country.

**Step 1: Preservation and prioritization**

| Source | Retention risk | Action |
| --- | --- | --- |
| ERP audit logs (45 days) | Very high | Exported immediately, hashed |
| Chat platform (30 days) | Very high | Retention suspended, export started |
| Email archive (auto-delete at 12 months) | High | In-place hold on 12 custodians |
| Mobile devices (3 employees) | High | Imaging under protocol, after counsel approval |
| Vendor master and payment files | Medium | Snapshot with change log |

**Step 2: Collection and integrity checks**

The payment extract shows 18,244 records and a total of 4,812,350.20, matching the ERP control report. The mailbox export totals 1,850,000 items, and the ingestion hash verification matches for every container file.

**Step 3: Culling**

Using the funnel in Section 7.3, the 1,850,000 items reduce to 118,000 for first-level review (cull rate 93.6 percent). A null set sample of 1,500 documents is reviewed at the outset and finds 6 relevant documents, so search terms are expanded to cover two nicknames for a distributor that appeared in those documents.

**Step 4: Review setup**

The review protocol (Section 8.4) is calibrated on 100 documents. First-level reviewers in-country code responsiveness, issues, privilege, and personal data. Second-level reviewers (a forensic accountant and counsel) resolve escalations.

**Step 5: Review results**

| Metric | Value |
| --- | --- |
| Documents reviewed by CAL stop point | 61,000 of 118,000 |
| Relevant documents identified | 9,600 |
| Hot documents | 214 |
| Privileged documents withheld | 387 |
| Special category flagged and restricted | 1,120 |
| Overturn rate on QC sample (400) | 9.5% |

Review proportion and yield:

$$\text{Review proportion} = \frac{61{,}000}{118{,}000} \approx 51.7\%$$



$$\text{Relevance rate in reviewed set} = \frac{9{,}600}{61{,}000} \approx 15.7\%$$

An elusion sample of 1,500 from the 57,000 unreviewed documents finds 5 relevant:

$$\text{Elusion} = \frac{5}{1500} \approx 0.33\% \qquad \text{Projected missed} \approx 57{,}000 \times 0.0033 = 190$$



$$\text{Estimated recall} \approx \frac{9{,}600}{9{,}600 + 190} \approx 0.981$$

The team reports this estimate with its confidence interval and documents that the unreviewed population was sampled and the stopping rationale recorded.

**Step 6: Findings from key documents**

Hot documents show that a regional finance director and two sales managers discussed splitting commission invoices by distributor. A chat thread uses the word "gift boxes" to refer to cash. Metadata for three distributor contracts shows creation dates after the stated contract dates, which triggers authentication follow-up with originals and third-party confirmations.

**Step 7: Feedback to collection**

The new nickname and code word lead to a request for two additional custodians and an extension of the date range back to late 2021, approved through the change control process. The hypothesis matrix is updated, and H2 gains support while H3 loses support.

**Step 8: Authentication and quantification support**

Direct confirmations to the distributors, sent and returned under the examiner's control, produce bank statements for 9 of 12 distributors. The statements show onward transfers from three distributors to accounts not matching their registered names. The matched documents feed the loss calculation and the tracing schedules.

**Step 9: Production and exhibits**

Counsel prepares a staged production for a regulator, applies redactions for personal data and privilege, produces a privilege log, and keeps the exhibit index linking each exhibit to hypotheses and witnesses.

---

### 15. Common Pitfalls

- Collecting after alerting the subject, or without silent preservation of volatile sources
- Collecting by forwarding emails, screenshots, or copy and paste, which loses metadata
- Failing to hash and record custody at acquisition and at each transfer
- Relying on printouts or summaries instead of native files and system exports
- Running extracts without completeness checks, or without saving the query and executor
- Filtering at collection by keywords so that evidence is never preserved
- Guessing search terms without testing, and never sampling the null set
- Using TAR without validation or documenting stopping criteria
- Treating a Benford deviation, metadata anomaly, or format difference as proof of fraud
- Writing review protocols that ask for conclusions rather than facts
- Letting privileged, personal, or special category data move freely through the review team
- Sending data across borders without legal analysis
- Skipping authentication of key documents until just before use
- Using third-party requests that alert the subject before other steps are in place
- Producing documents with ineffective redactions or without a clawback arrangement
- Ending review without feeding discoveries back into collection and theory
- Losing version control of exhibits, protocols, and key document sets

---

### 16. Checklist

1. Confirm authority, scope, and legal constraints for collection and review.
2. Map sources and custodians, and rank them by value and volatility.
3. Issue legal holds, with silent preservation where needed, before approaching custodians.
4. Collect forensically, with hashes, logs, and custody records for every item.
5. Test the completeness of data extracts, and archive the queries.
6. Process with documented steps: extraction, OCR, deduplication, threading, and time normalization.
7. Cull defensibly, and keep all culled data preserved.
8. Develop and test search terms, and sample the null set.
9. Write a review protocol linked to the hypothesis register, and calibrate reviewers.
10. Design tiered review, with in-region first-level review where law requires.
11. Apply privilege, personal data, and special category controls throughout.
12. Prioritize review with analytics, key custodians, and TAR where appropriate, and validate TAR with elusion and recall estimates.
13. Maintain a key document set tied to the hypothesis matrix and timeline.
14. Authenticate key documents with originals, metadata, and independent corroboration.
15. Control third-party requests and confirmations, and sequence them to limit alerting.
16. Manage exhibits, redactions, production, and logs with quality control.
17. Feed new findings back into collection and the theory of the case.
18. Retain or dispose of data per legal hold, policy, and privacy law, with a documented audit trail.

---

**Conclusion**

Evidence collection and document review strategy determine whether an investigation finds the facts that matter and can prove them. Strong programs preserve before approaching, collect forensically and verifiably, and document every step from acquisition to production. They cull defensibly and validate their methods, design review around the hypotheses rather than around volume, and protect privilege, privacy, and cross-border legal limits throughout. Authentication and corroboration turn documents into evidence, and a disciplined feedback loop from review back into collection and the theory of the case keeps the examination focused and complete.

**Related Topics**

- Evidence preservation, legal hold, and chain of custody
- Investigation planning and scope
- Fraud examination methodology and theory of the case
- Digital forensics and mobile device acquisition
- E-discovery processing, TAR, and validation statistics
- Privilege and work product in internal investigations
- Data privacy and cross-border transfer constraints
- Forensic document examination
- Bank records analysis and funds tracing
- Interviewing techniques and Upjohn warnings
- Forensic data analytics and journal entry testing
- Expert reports, exhibits, and testimony