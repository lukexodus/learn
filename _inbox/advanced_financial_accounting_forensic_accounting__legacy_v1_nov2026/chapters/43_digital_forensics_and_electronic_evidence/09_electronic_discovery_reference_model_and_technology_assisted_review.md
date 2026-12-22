## Electronic Discovery Reference Model and Technology Assisted Review


### Overview

The **Electronic Discovery Reference Model (EDRM)** is a conceptual framework, created by the EDRM organization in 2005, that describes the stages of an electronic discovery (eDiscovery) project from information governance through presentation at trial or hearing. **Technology Assisted Review (TAR)** is a family of methods that use human review decisions on a sample of documents, combined with statistical and machine-learning models, to prioritize, classify, or cull a large document collection with less than full manual review.

In forensic accounting and fraud engagements, the relevant evidence often sits in millions of emails, chat messages, spreadsheets, ERP exports, and contracts. EDRM supplies the process map for handling that volume defensibly, and TAR supplies the statistical engine for finding the small fraction of documents that matter (for example, side letters, backdating instructions, approval-bypass messages, and vendor communications).

By the end of this reference, you should be able to:

- Describe each EDRM stage, its deliverables, and its forensic-accounting application.
- Apply the legal and professional framework governing preservation, proportionality, and defensibility.
- Explain TAR 1.0 (simple active learning and passive learning), TAR 2.0 (continuous active learning), and generative-AI-assisted review.
- Calculate and interpret recall, precision, elusion, richness, and sample sizes.
- Design a validated TAR protocol and negotiate it with opposing parties or regulators.
- Integrate eDiscovery outputs with forensic accounting analysis (timelines, ledger correlation, quantification).
- Produce a defensible report and documentation package.

**Key Points**

- EDRM is a **non-linear, iterative** reference model. It is not a mandatory sequence, and stages are revisited as facts develop.
- TAR is accepted by courts and regulators when it is **validated**. Defensibility rests on documented process, sound sampling, and measurable results, not on the particular algorithm.
- Tool features, court decisions, regulator expectations, and the EDRM diagram itself change over time. Verify against current authority and documentation before relying on any specific detail.

---

### Role in Forensic Accounting Engagements

| Engagement type | eDiscovery role | Typical TAR use |
| --- | --- | --- |
| Internal fraud investigation | Collect custodians' email, chat, and cloud files, then find evidence of scheme design, concealment, and collusion | Prioritize documents likely to relate to the scheme, and find key communications early |
| Securities or regulatory inquiry (SEC, DOJ, FCA, other regulators) | Respond to subpoenas and document requests under negotiated protocols | Cull and prioritize responsive material with statistical validation |
| Commercial litigation (damages, breach of contract, shareholder disputes) | Identify documents supporting loss quantification and causation | Rank documents for relevance and issue tagging |
| Audit and financial-reporting disputes | Locate workpapers, management representations, and correspondence | Classify by issue (revenue recognition, reserves, related parties) |
| Whistleblower and compliance reviews | Rapid triage of a limited set of custodians before broader collection | Early case assessment through prioritization |
| Merger and acquisition disputes, earn-out disputes | Review of deal communications and projections | Issue classification and privilege screening |

**Key Points**

- The forensic accountant rarely runs the whole review, but frequently defines **search concepts**, supplies **financial context** (vendor names, account numbers, amounts, round-dollar patterns, period-end dates), and uses the output for quantification.
- Counsel directs privileged review. The forensic accountant works within the privilege structure (for example, under a Kovel-type arrangement where applicable). [Inference] The availability and scope of such protection vary by jurisdiction, so counsel should confirm the engagement structure.

---

### Foundational Concepts

| Term | Definition |
| --- | --- |
| ESI | Electronically Stored Information: any information created, stored, or transmitted in digital form. |
| Custodian | A person or system that holds or controls potentially relevant data. |
| Data source | A repository of ESI (mailbox, file share, collaboration platform, mobile device, ERP). |
| Legal hold (litigation hold) | A directive to preserve potentially relevant information once litigation or investigation is reasonably anticipated. |
| Culling | Reducing a collection before review by removing non-relevant or duplicate material (date filters, deduplication, file-type filters, search terms). |
| Deduplication | Removing duplicate copies, usually by comparing cryptographic hashes. Global deduplication works across custodians, and custodian-level deduplication works within one. |
| Near-duplicate detection | Grouping documents that are highly similar but not identical (for example, drafts of one contract). |
| Email threading | Grouping messages in a conversation so that the most inclusive message can be reviewed. |
| Concept clustering | Grouping documents by statistical similarity of content. |
| Responsiveness | Whether a document is relevant to a request or issue under review. |
| Privilege | Protection from disclosure for communications or work product (for example, attorney-client privilege, work product doctrine). |
| Richness (prevalence) | The proportion of documents in a population that are relevant. |
| Recall | The proportion of all relevant documents that the process found. |
| Precision | The proportion of documents the process called relevant that actually are. |
| Elusion | The proportion of relevant documents remaining in the set *not* selected for review or production (the "null set"). |
| Seed set | An initial group of coded documents used to train a model. |
| Control set | A randomly selected coded sample held out to measure model performance (used in some TAR 1.0 workflows). |
| Stopping point | The decision point at which review ceases because the remaining unreviewed material is judged not worth reviewing. |
| Proportionality | The principle that discovery burden should be balanced against the needs of the case. |
| Load file / production format | The structured package (images, text, metadata, and a data file) used to exchange documents. |
| Clawback / Rule 502(d) order | A court order protecting against waiver when privileged material is inadvertently disclosed. |

---

### Legal, Regulatory, and Standards Framework

#### United States Federal Rules and Authorities (Illustrative)

| Authority | Relevance |
| --- | --- |
| Fed. R. Civ. P. 26(b)(1) | Defines the scope of discovery as relevant to a claim or defense and proportional to the needs of the case, considering the importance of the issues, the amount in controversy, access to information, resources, and burden versus benefit. |
| Fed. R. Civ. P. 26(f) | Requires parties to confer on discovery plans, including ESI preservation, form of production, and privilege issues. |
| Fed. R. Civ. P. 26(g) | Requires counsel's certification that discovery responses are complete and correct after a reasonable inquiry. |
| Fed. R. Civ. P. 34 | Governs requests for production of documents and ESI, including form of production. |
| Fed. R. Civ. P. 37(e) | Addresses failure to preserve ESI. Measures to cure prejudice are available, while the most severe sanctions require a finding of intent to deprive. |
| Fed. R. Evid. 502 | Limits waiver of privilege for disclosures, and authorizes court orders (502(d)) protecting against waiver in other proceedings. |
| Fed. R. Evid. 901, 902(13), 902(14) | Authentication, including certified machine-generated records and certified data copied from electronic devices. |
| Fed. R. Evid. 1006 | Summaries of voluminous records. |
| Fed. R. Evid. 702 | Standard for admissibility of expert testimony, relevant to experts testifying on TAR methodology or analysis of review output. |
| Sedona Conference Principles | Widely cited, non-binding guidance on proportionality, preservation, cooperation, and defensible TAR use. |

#### Illustrative Case Law on TAR

| Case | Contribution |
| --- | --- |
| *Da Silva Moore v. Publicis Groupe* (S.D.N.Y. 2012) | Early judicial acceptance of computer-assisted review in appropriate cases, emphasizing transparency and quality control. |
| *Rio Tinto PLC v. Vale S.A.* (S.D.N.Y. 2015) | Recognized that TAR is accepted in appropriate cases and noted that courts generally leave the choice of methodology to the responding party. |
| *Hyles v. New York City* (S.D.N.Y. 2016) | The responding party is best situated to choose its review methodology, and a court generally will not compel TAR over a party's preference. |
| *Irish Bank Resolution Corp. v. Quinn* (Ireland, High Court 2015) | Irish court accepted predictive coding in a significant matter. |
| *Pyrrho Investments v. MWB Property* (England and Wales, 2016) | Approved predictive coding in the English High Court under the Civil Procedure Rules. |
| *Lawson v. Spirit AeroSystems* (D. Kan. 2020) | Illustrates the risk of inconsistent or ill-defined TAR processes and the importance of documented methodology and validation. |

[Inference] Case law on TAR continues to develop, particularly on whether a requesting party may demand TAR, whether seed sets must be disclosed, and how validation results must be shared. Confirm current authority in the applicable jurisdiction.

#### Regulatory and Cross-Border Considerations

- **Government investigations:** Agencies such as the SEC and DOJ typically publish guidance on ESI production formats and may accept TAR when the methodology is disclosed and validated. Agencies may require advance approval of search methodology.
- **United Kingdom:** Practice Direction 57AD (Disclosure in the Business and Property Courts) addresses use of technology in disclosure, and disclosure review documents require discussion of tools and methodology.
- **GDPR and cross-border transfers:** Collection and transfer of personal data across borders requires a lawful basis, data minimization, and transfer safeguards (for example, GDPR Arts. 5, 6, and 44–49). Blocking statutes in some jurisdictions restrict producing data abroad.
- **Privilege review:** Privilege rules differ internationally (for example, in-house counsel privilege is treated differently in the EU and the US).

#### Standards and Guidance

| Standard / Guidance | Focus |
| --- | --- |
| EDRM Model and related EDRM resources | Conceptual process model and supporting guides (for example, the EDRM Information Governance Reference Model and the EDRM Technology Assisted Review guidelines). |
| ISO/IEC 27050 series (Parts 1–4) | Electronic discovery: terminology, identification, preservation, collection, processing, review, analysis, and production. |
| ISO/IEC 27037 | Identification, collection, acquisition, and preservation of digital evidence. |
| NIST SP 800-86 | Integrating forensic techniques into incident response. |
| TREC Total Recall and Legal Tracks (NIST) | Research evaluations of high-recall retrieval methods used in eDiscovery. |
| Sedona Conference commentaries | Best-practice commentaries on TAR, search and retrieval, and privilege logs. |
| AICPA SSFS No. 1 | Standards for forensic services, including objectivity, documentation, and professional care. |

---

### The Electronic Discovery Reference Model

#### Stage Overview

The standard EDRM diagram presents these stages: **Information Governance**, **Identification**, **Preservation**, **Collection**, **Processing**, **Review**, **Analysis**, **Production**, and **Presentation**. Some versions also show **Volume and Relevance** as a gradient, where the volume of data decreases and its relevance increases as work progresses toward the right-hand stages.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 470" width="1000" height="470" role="img" aria-label="Electronic Discovery Reference Model (svg_diagram)">
<title>Electronic Discovery Reference Model (svg_diagram)</title>
<text x="500" y="28" text-anchor="middle" font-size="18" font-weight="bold" font-family="sans-serif" fill="currentColor">Electronic Discovery Reference Model (svg_diagram)</text>
<rect x="30" y="50" width="940" height="44" rx="6" fill="#e2dcf5" stroke="#4b3a8a" stroke-width="1.5" />
<text x="500" y="77" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif" fill="#1a1a1a">Information Governance (policies, retention, records management, data maps)</text>
<rect x="30" y="130" width="100" height="70" rx="6" fill="#cfe8fc" stroke="#0b4f8a" stroke-width="1.5" />
<text x="80" y="170" text-anchor="middle" font-size="12" font-weight="bold" font-family="sans-serif" fill="#1a1a1a">Identification</text>
<rect x="150" y="130" width="100" height="70" rx="6" fill="#cfe8fc" stroke="#0b4f8a" stroke-width="1.5" />
<text x="200" y="170" text-anchor="middle" font-size="12" font-weight="bold" font-family="sans-serif" fill="#1a1a1a">Preservation</text>
<rect x="270" y="130" width="100" height="70" rx="6" fill="#cfe8fc" stroke="#0b4f8a" stroke-width="1.5" />
<text x="320" y="170" text-anchor="middle" font-size="12" font-weight="bold" font-family="sans-serif" fill="#1a1a1a">Collection</text>
<rect x="390" y="130" width="100" height="70" rx="6" fill="#d3f0d6" stroke="#1e6b2d" stroke-width="1.5" />
<text x="440" y="170" text-anchor="middle" font-size="12" font-weight="bold" font-family="sans-serif" fill="#1a1a1a">Processing</text>
<rect x="510" y="130" width="100" height="70" rx="6" fill="#d3f0d6" stroke="#1e6b2d" stroke-width="1.5" />
<text x="560" y="170" text-anchor="middle" font-size="12" font-weight="bold" font-family="sans-serif" fill="#1a1a1a">Review</text>
<rect x="630" y="130" width="100" height="70" rx="6" fill="#d3f0d6" stroke="#1e6b2d" stroke-width="1.5" />
<text x="680" y="170" text-anchor="middle" font-size="12" font-weight="bold" font-family="sans-serif" fill="#1a1a1a">Analysis</text>
<rect x="750" y="130" width="100" height="70" rx="6" fill="#fde2c8" stroke="#8a4b08" stroke-width="1.5" />
<text x="800" y="170" text-anchor="middle" font-size="12" font-weight="bold" font-family="sans-serif" fill="#1a1a1a">Production</text>
<rect x="870" y="130" width="100" height="70" rx="6" fill="#fde2c8" stroke="#8a4b08" stroke-width="1.5" />
<text x="920" y="170" text-anchor="middle" font-size="12" font-weight="bold" font-family="sans-serif" fill="#1a1a1a">Presentation</text>
<line x1="130" y1="165" x2="150" y2="165" stroke="currentColor" stroke-width="1.5" marker-end="url(#edrmArrow)" />
<line x1="250" y1="165" x2="270" y2="165" stroke="currentColor" stroke-width="1.5" marker-end="url(#edrmArrow)" />
<line x1="370" y1="165" x2="390" y2="165" stroke="currentColor" stroke-width="1.5" marker-end="url(#edrmArrow)" />
<line x1="490" y1="165" x2="510" y2="165" stroke="currentColor" stroke-width="1.5" marker-end="url(#edrmArrow)" />
<line x1="610" y1="165" x2="630" y2="165" stroke="currentColor" stroke-width="1.5" marker-end="url(#edrmArrow)" />
<line x1="730" y1="165" x2="750" y2="165" stroke="currentColor" stroke-width="1.5" marker-end="url(#edrmArrow)" />
<line x1="850" y1="165" x2="870" y2="165" stroke="currentColor" stroke-width="1.5" marker-end="url(#edrmArrow)" />
<path d="M 920,200 C 920,250 560,250 560,205" fill="none" stroke="currentColor" stroke-width="1.2" stroke-dasharray="5 3" marker-end="url(#edrmArrow)" />
<text x="740" y="262" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Iteration: new facts trigger earlier stages again</text>
<polygon points="30,300 970,300 970,390 30,350" fill="#fef3e6" stroke="#8a4b08" stroke-width="1" />
<text x="60" y="332" font-size="12" font-family="sans-serif" fill="#1a1a1a">Volume of ESI (broad at left, narrowing toward production)</text>
<polygon points="30,420 970,420 970,400 30,400" fill="none" />
<text x="500" y="412" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Relevance of the remaining set (low at left, high at right)</text>
<text x="500" y="452" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">The model is conceptual and iterative; stages overlap and repeat. Check the current published EDRM diagram for any revisions.</text>
</svg>

#### Stage-by-Stage Reference

| Stage | Purpose | Key activities | Forensic-accounting application | Key risks |
| --- | --- | --- | --- | --- |
| **Information Governance** | Manage information proactively to reduce cost and risk | Retention schedules, data maps, records policies, device and messaging policies, defensible disposal | Know where ledgers, ERP exports, chat, and approval records live. Retention gaps explain why evidence is missing | Undocumented systems, shadow IT, off-channel messaging |
| **Identification** | Determine what ESI may be relevant, where it lives, and who holds it | Custodian interviews, data mapping, source prioritization, scoping | Identify finance, procurement, sales, and executive custodians, the ERP, expense, banking, and collaboration systems | Overlooked sources (personal devices, ephemeral apps, third-party platforms) |
| **Preservation** | Protect ESI from alteration or destruction | Legal hold notices, suspension of auto-delete, snapshots, in-place holds, hold acknowledgments and reminders | Preserve ERP audit trails, mailbox contents, and cloud logs before retention windows expire | Spoliation, late holds, departing employees, device refreshes |
| **Collection** | Gather ESI in a forensically sound, documented manner | Targeted collection or forensic imaging, API exports, hashing, chain of custody | Collect journal-entry tables and audit logs along with email and chat, using methods that keep metadata intact | Altered metadata, over-collection, privacy and cross-border issues |
| **Processing** | Convert collected data into a reviewable, searchable form | Extraction, text and metadata indexing, OCR, deduplication, date and file-type filtering, exception handling, threading | Normalize time zones, identify spreadsheets with formulas, and preserve hidden content and comments | Corrupt or password-protected files, lost metadata, inconsistent time zones |
| **Review** | Determine responsiveness, privilege, confidentiality, and issues | Linear review, TAR, issue coding, privilege screening, quality control | Tag documents by scheme, account, period, and counterparty | Reviewer inconsistency, privilege errors, unvalidated TAR |
| **Analysis** | Evaluate content, context, patterns, and relationships | Timelines, communication-pattern and network analysis, key-document identification, early case assessment | Link communications to ledger events, vendor-master changes, and payments | Confirmation bias, correlation mistaken for causation |
| **Production** | Deliver responsive, non-privileged ESI in an agreed format | Load files, Bates numbering, redaction, privilege logs, clawback arrangements | Produce native spreadsheets and databases where formulas and structure matter | Format disputes, inadvertent disclosure, incomplete metadata fields |
| **Presentation** | Display evidence in depositions, hearings, and trial | Exhibit preparation, authentication, demonstratives, timelines | Present summaries of voluminous records and recovered communications | Authentication challenges, unreadable native formats |

**Key Points**

- Volume decreases and relevance increases moving from left to right, but this is a tendency, not a rule. Analysis can send the team back to identify new custodians or sources.
- Early stages (Information Governance, Preservation) are where most avoidable cost and sanctions risk originates.

#### Collection Methods Comparison

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Forensic image | Bit-level copy of a device or volume | Captures deleted and unallocated data, strongest authenticity | Costly, over-inclusive, privacy impact |
| Targeted logical collection | Collection of specified folders, mailboxes, or date ranges with metadata preserved | Efficient, proportionate | Does not capture deleted data |
| In-place hold with export | Hold within the cloud platform, followed by export through the platform's eDiscovery tool | Fast, preserves live state | Depends on platform licensing and configuration |
| API or admin export | Programmatic collection from SaaS (for example, collaboration and ERP platforms) | Preserves system-generated fields, scalable | Rate limits, provider-specific formats, retention limits |
| Custodian self-collection | Custodian copies their own files | Low cost | Highest risk of omission, alteration, and spoliation, so generally disfavored for key custodians |

#### Processing Pipeline

```mermaid
flowchart TD
    A["Collected data with chain of custody and hash log"] --> B["Ingest and extract: containers, attachments, embedded objects"]
    B --> C["Normalize: time zone to UTC, character encoding, metadata fields"]
    C --> D["Exception handling: password-protected, corrupt, and unsupported files"]
    D --> E["Text extraction and OCR for images and scanned PDFs"]
    E --> F["Deduplication: hash-based, global or custodian-level"]
    F --> G["Filtering: date range, file type, domain, and search terms"]
    G --> H["Threading and near-duplicate grouping"]
    H --> I["Load to review platform with processing report"]
```

**Example** (hash-based deduplication with preserved custodian provenance)

Global deduplication removes duplicate copies from the review set but should preserve a record of every custodian who held each document, since "who had it" is often evidentially important.

```python
import hashlib
import pandas as pd

def sha256_of(path: str) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()

# inventory.csv columns: path, custodian, doc_id
inv = pd.read_csv("inventory.csv")
inv["sha256"] = inv["path"].map(sha256_of)

# One primary document per hash; keep a list of all custodians who held it
primary = (inv.sort_values("doc_id")
              .groupby("sha256", as_index=False)
              .agg(primary_doc=("doc_id", "first"),
                   custodians=("custodian", lambda s: sorted(set(s))),
                   copies=("doc_id", "count")))

print(primary.head().to_string(index=False))
print(f"Total files: {len(inv)} | Unique after global dedup: {len(primary)}")
```

**Output** (fictional)



```
                                                          sha256  primary_doc          custodians  copies
 02f6...a91c  DOC-000012  [controller, cfo, ap_manager]       3
 1b7e...d340  DOC-000013  [controller]                         1
 ...
Total files: 1,204,880 | Unique after global dedup: 702,315
```

[Inference] Hash-based deduplication of emails depends on which fields are hashed (for example, sender, recipients, subject, body, and attachments). Different platforms use different algorithms, so identical-looking messages may not deduplicate identically across tools. Document the method used.

---

### Search Terms and Early Case Assessment

Before or alongside TAR, keyword searching is still widely used for culling and for early case assessment. Poorly designed searches have predictable weaknesses: they miss documents using different vocabulary (low recall) and sweep in unrelated documents (low precision).

#### Search Design Practices

- Build term lists with input from custodians, finance staff, and the forensic accountant (project code names, vendor names and aliases, account numbers, invoice numbers, slang for payments).
- Use proximity operators and wildcards carefully (for example, `(side w/5 letter)` or `kickback*`).
- Test terms against a sample, review the hit results, and refine iteratively. Record hit counts and refinements.
- Account for typos, abbreviations, non-English text, and shorthand in chat.
- Apply search to extracted text and to metadata fields (sender, recipient, date, file name) separately.

**Example** (term hit report)

| Term | Unique docs hit | Docs hit with family | Sample precision (reviewed) | Action |
| --- | --- | --- | --- | --- |
| `"side letter" OR sideletter` | 1,940 | 3,120 | 62% | Keep |
| `(change w/3 "bank account")` | 8,300 | 11,050 | 9% | Narrow with `AND (vendor OR remit*)` |
| `backdat*` | 760 | 1,210 | 71% | Keep |
| `invoice` | 410,000 | 640,000 | under 1% | Remove (too broad) |

#### Limits of Keyword Search

Studies from legal-information-retrieval research (for example, the Blair and Maron study of 1985 and later TREC Legal Track work) indicate that keyword searches negotiated without testing often retrieve a modest share of relevant documents, and that lawyers tend to overestimate their recall. [Inference] The exact figures depend on collection and topic, so treat any single number as illustrative rather than universal.

---

### Technology Assisted Review

#### Family of Methods

| Method | Description | Typical use |
| --- | --- | --- |
| Keyword search and Boolean filters | Rule-based retrieval | Culling, early assessment, targeted searches |
| Concept clustering and email threading | Unsupervised grouping | Organization and navigation of the collection |
| Predictive coding (supervised machine learning) | Trains a classifier on human-coded examples and predicts relevance scores for the rest | Prioritization, culling, quality control |
| TAR 1.0 (simple active learning, simple passive learning) | Train on a seed or control set, stabilize the model, apply it to the collection, then review above a cutoff | Large collections with relatively stable relevance definitions |
| TAR 2.0 (continuous active learning, CAL) | The model is retrained continuously as reviewers code, and documents ranked most likely relevant are served first | Rolling collections, shifting issues, and high-recall goals |
| Active-learning issue classification | Models trained for multiple issues or privilege | Issue coding and privilege screening support |
| Generative-AI-assisted review | Large language models read documents against written instructions and produce relevance calls, rationales, and summaries | Emerging use for first-pass review and summarization, with human validation |

#### Conceptual Pipeline

```mermaid
flowchart TD
    A["Processed, deduplicated review population"] --> B["Define relevance criteria and issue codes with counsel"]
    B --> C["Estimate richness with a random sample"]
    C --> D{"Select TAR workflow"}
    D -->|"TAR 1.0"| E["Train on seed set, stabilize model, set cutoff"]
    D -->|"TAR 2.0 (CAL)"| F["Prime model, review top-ranked documents, retrain continuously"]
    E --> G["Review documents above cutoff"]
    F --> H["Continue until stopping criteria are met"]
    G --> I["Validate: elusion or recall sample from the unreviewed set"]
    H --> I
    I --> J{"Recall and precision acceptable?"}
    J -->|"No"| K["Continue review or retrain with more examples, and re-sample"]
    K --> I
    J -->|"Yes"| L["Privilege review, QC, and production"]
```

#### TAR 1.0 (Simple Active and Passive Learning)

1. **Seed or control set:** Reviewers code a random sample (control set) and sometimes targeted examples.
2. **Training rounds:** The model trains on coded examples. In *simple passive learning*, training documents are chosen randomly. In *simple active learning*, the system picks documents it is least certain about to improve the model efficiently.
3. **Stabilization:** Training continues until the model's performance on the control set levels off.
4. **Cutoff selection:** A score threshold is chosen to balance recall against the review burden.
5. **Application:** The model scores the collection. Documents above the cutoff go to human review. Those below are treated as the null set, which is sampled to validate.

**Strengths:** Predictable workload, clear stabilization point.

**Weaknesses:** Sensitive to changes in relevance definitions or new data (the model may need retraining), and a control set becomes stale if the issues change.

#### TAR 2.0 (Continuous Active Learning)

1. **Priming:** A few relevant examples (or a seed) start the model. Search hits, key documents, and prior knowledge can prime it.
2. **Ranking and review:** The system ranks the unreviewed documents by predicted relevance, and reviewers code the top-ranked batch.
3. **Continuous retraining:** Each coding decision (or batch) updates the model.
4. **Stopping:** Review stops when new relevant documents become rare, backed by a validation sample.

**Strengths:** Handles rolling collections and evolving issues, tends to surface relevant documents early, and needs no separate control set to guide training.

**Weaknesses:** The total workload is not fixed in advance, and the stopping decision relies on sampling and judgment.

[Inference] Comparative research (for example, Cormack and Grossman's work) reports that CAL tends to be more efficient than simple passive learning for high-recall goals. The relative performance depends on richness, document characteristics, and implementation, so test on a sample where the matter justifies it.

#### TAR Method Comparison

| Attribute | TAR 1.0 | TAR 2.0 (CAL) |
| --- | --- | --- |
| Training basis | Seed or control set, then stabilization | Continuous reviewer feedback |
| Control set | Typically required | Not required for training, though validation samples are still used |
| Handles new data | Needs retraining or reassessment | Naturally incorporates new documents |
| Reviewer effort | Fixed after training and cutoff | Variable until stopping |
| Best for | Stable, large, one-time collections | Dynamic matters, high-recall requirements |
| Stopping criterion | Score cutoff plus validation | Diminishing returns plus validation |

#### How the Classifier Works (Conceptual)

A common baseline represents each document as a vector of word weights using term frequency–inverse document frequency (TF-IDF):

$$w_{t,d} = \text{tf}_{t,d} \cdot \log\frac{N}{\text{df}_t}$$

Here $\text{tf}_{t,d}$ is the count of term $t$ in document $d$, $N$ is the number of documents, and $\text{df}_t$ is the number of documents containing term $t$. A supervised classifier such as logistic regression then estimates relevance probability:

$$P(\text{relevant} \mid \mathbf{x}) = \frac{1}{1 + e^{-(\mathbf{w}^\top \mathbf{x} + b)}}$$

Active learning selects the next documents to review using criteria such as **uncertainty sampling** (documents with probability near 0.5) or **relevance feedback** (documents with the highest predicted probability, as in CAL). Commercial platforms vary in their algorithms, features, and thresholds, so the formulas above describe a common textbook baseline, not any particular vendor's implementation.

**Example** (minimal CAL simulation using scikit-learn on a labeled test collection)

This is a teaching simulation with known labels, not a production workflow.

```python
import numpy as np
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.linear_model import LogisticRegression

def cal_simulation(texts, labels, seed_idx, batch=50, rounds=20):
    X = TfidfVectorizer(sublinear_tf=True, min_df=2).fit_transform(texts)
    y = np.array(labels)
    reviewed = set(seed_idx)
    total_rel = int(y.sum())
    found = [int(y[list(reviewed)].sum())]
    for _ in range(rounds):
        idx = sorted(reviewed)
        # Skip retraining until both classes appear in the reviewed set
        if len(set(y[idx])) < 2:
            pool = [i for i in range(len(y)) if i not in reviewed]
            reviewed.update(pool[:batch])
        else:
            model = LogisticRegression(max_iter=1000, class_weight="balanced")
            model.fit(X[idx], y[idx])
            pool = np.array([i for i in range(len(y)) if i not in reviewed])
            scores = model.predict_proba(X[pool])[:, 1]
            top = pool[np.argsort(-scores)[:batch]]    # review highest-ranked first
            reviewed.update(top.tolist())
        found.append(int(y[sorted(reviewed)].sum()))
    recall_curve = [f / total_rel for f in found]
    return len(reviewed), recall_curve[-1]

# docs reviewed vs. recall reached
# n_reviewed, recall = cal_simulation(texts, labels, seed_idx=[0, 5, 17])
```

**Notes on the code**

- The simulation uses known labels to measure how quickly relevant documents are found. In a live matter, labels come from human reviewers, and recall is estimated by sampling.
- Production platforms add stopping rules, batch management, multi-issue models, and audit logs.

#### Generative-AI-Assisted Review

Large language models (LLMs) can be given written review instructions and a document, and return a relevance decision with a short rationale. Emerging practice includes first-pass review, issue tagging, summarization, and privilege-screening support.

| Consideration | Guidance |
| --- | --- |
| Validation | Treat LLM calls like any other classifier. Measure recall and precision against a human-coded sample. Do not rely on the model's own confidence statements. |
| Instruction quality | Relevance definitions must be specific, with examples of responsive and non-responsive documents. Revise instructions after error analysis. |
| Consistency | Outputs can vary between runs and model versions. Record the model name, version, settings, prompt text, and date. Re-validate after any model change. |
| Confidentiality and privilege | Confirm where data is processed, whether it is retained or used for training, and contractual protections. Privileged material requires particular care. |
| Cross-border and privacy | Processing location and sub-processors matter for GDPR and similar regimes. |
| Explainability | Rationales help reviewers but are not proof of how the model reached a decision. |
| Cost and scale | Per-document processing costs and latency should be modeled against the collection size. |
| Disclosure | [Inference] Courts and regulators are still developing expectations. Counsel should decide what to disclose and agree on validation with the other side where appropriate. |

---

### Measuring Performance: Recall, Precision, Elusion, and Richness

#### Confusion Matrix

Let the review population be split by the true status (relevant or not) and the process's decision (called relevant or not):

|  | Truly relevant | Truly not relevant |
| --- | --- | --- |
| **Called relevant** | True Positives (TP) | False Positives (FP) |
| **Called not relevant** | False Negatives (FN) | True Negatives (TN) |

**Core formulas**

$$\text{Recall} = \frac{TP}{TP + FN}$$



$$\text{Precision} = \frac{TP}{TP + FP}$$



$$F_1 = \frac{2 \cdot \text{Precision} \cdot \text{Recall}}{\text{Precision} + \text{Recall}}$$



$$\text{Richness (prevalence)} = \frac{TP + FN}{TP + FP + FN + TN}$$



$$\text{Elusion} = \frac{FN}{FN + TN}$$

Elusion is the rate of relevant documents in the null set (the unselected documents).

#### Estimating Recall from Elusion

Suppose the population has $N$ documents, richness is $\rho$, the process selected $S$ documents for review (called relevant), and the null set has $N - S$ documents with elusion $e$. Then:

$$FN \approx e \cdot (N - S)$$



$$TP + FN \approx \rho N$$



$$\text{Recall} \approx 1 - \frac{e \cdot (N-S)}{\rho N}$$

#### Sample Size for Estimating a Proportion

To estimate a proportion from a simple random sample with confidence $z$, margin of error $E$, and expected proportion $p$:

$$n = \frac{z^2 \, p(1-p)}{E^2}$$

With $z=1.96$ (95% confidence), $p=0.5$, $E=0.02$:

$$n = \frac{1.96^2 \times 0.25}{0.02^2} = \frac{0.9604}{0.0004} = 2401$$

For a finite population of size $N$, apply the correction:

$$n_{\text{adj}} = \frac{n}{1 + \frac{n - 1}{N}}$$

[Inference] When the proportion being estimated is small (for example, an elusion rate around 0.5%), the normal-approximation interval is unreliable. An exact binomial (Clopper–Pearson) or Wilson interval is generally more appropriate. Use the interval method that suits the sample, and document it.

#### Worked Example: Validation by Elusion Sampling

**Scenario (fictional).** A fraud investigation collects 1,000,000 documents after deduplication.

1. A random sample of 1,500 documents is reviewed to estimate richness. 45 are relevant, so $\rho \approx 45/1500 = 3.0\%$, implying about 30,000 relevant documents in the population.
2. A CAL workflow reviews the highest-ranked 120,000 documents (set $S$) and finds 26,400 relevant documents (precision $= 26{,}400 / 120{,}000 = 22\%$).
3. The null set has $1{,}000{,}000 - 120{,}000 = 880{,}000$ documents. A random sample of 2,400 null-set documents is reviewed, and 12 are relevant, so elusion is $e = 12/2400 = 0.5\%$.

**Estimate false negatives.**

$$FN \approx 0.005 \times 880{,}000 = 4{,}400$$

**Estimate recall.**

$$\text{Recall} \approx \frac{TP}{TP+FN} = \frac{26{,}400}{26{,}400 + 4{,}400} = \frac{26{,}400}{30{,}800} \approx 85.7\%$$

This is consistent with the richness-based estimate:

$$\text{Recall} \approx 1 - \frac{0.005 \times 880{,}000}{0.03 \times 1{,}000{,}000} = 1 - \frac{4{,}400}{30{,}000} \approx 85.3\%$$

(The small difference arises because the richness estimate is itself a sample estimate with its own uncertainty.)

**Output** (fictional validation summary)

| Metric | Estimate |
| --- | --- |
| Population | 1,000,000 documents |
| Estimated richness | 3.0% (about 30,000 relevant) |
| Documents reviewed | 120,000 |
| Relevant found | 26,400 |
| Precision | 22.0% |
| Elusion | 0.50% |
| Estimated recall | about 86% |

**Interpretation.** Whether 86% is acceptable depends on the matter, the proportionality analysis, the agreement with the requesting party or regulator, and the importance of the missed document types. [Inference] Practitioners often cite recall targets in a range of roughly 70% to 80% or higher for TAR in civil litigation, but no universal legal threshold exists. In regulatory inquiries or where missing a key document is costly (for example, a core fraud scheme), a higher target may be warranted.

**Conclusion of the example:** The 4,400 estimated missed documents need not be a failure, but the team should examine the *kind* of relevant documents in the elusion sample (for example, whether they are marginal or include key communications). Qualitative review of the misses is as important as the percentage.

**Example** (Python: recall and confidence interval for elusion)

```python
from math import sqrt

def wilson(k: int, n: int, z: float = 1.96):
    p = k / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = z * sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return center - half, center + half

N = 1_000_000
S = 120_000
TP = 26_400
null_size = N - S
k, n = 12, 2400                          # relevant found / sample size in null set

lo, hi = wilson(k, n)
for label, e in [("point", k / n), ("low", lo), ("high", hi)]:
    fn = e * null_size
    recall = TP / (TP + fn)
    print(f"{label:5s} elusion={e:.4%}  est FN={fn:,.0f}  est recall={recall:.1%}")
```

**Output** (approximate)



```
point elusion=0.5000%  est FN=4,400  est recall=85.7%
low   elusion=0.2864%  est FN=2,520  est recall=91.3%
high  elusion=0.8725%  est FN=7,678  est recall=77.5%
```

The interval shows that the recall estimate has meaningful uncertainty (roughly 77% to 91% here), so a protocol that states a target recall should also state the confidence level and the interval method.

#### Stopping Decisions in CAL

| Approach | Description | Caveat |
| --- | --- | --- |
| Diminishing-returns heuristic | Stop when the proportion of relevant documents in recent review batches falls to a very low level | Subjective, and a low rate in recent batches does not prove high recall |
| Elusion test | Sample the unreviewed set and estimate remaining relevant documents | Sample size is large when richness is low |
| Recall-target stopping | Estimate recall with a statistical method and stop when the target is met with stated confidence | Requires a defensible sampling design |
| Cost-benefit stopping | Compare the expected cost of further review with the expected value of additional relevant documents | Requires assumptions about value and cost |
| Fixed review budget | Review a predetermined number of documents | May stop before the target is met |

---

### Quality Control and Reviewer Management

| Control | Purpose | Method |
| --- | --- | --- |
| Review protocol and coding manual | Consistent understanding of relevance, privilege, and issues | Written criteria with examples, updated as understanding changes |
| Reviewer training and calibration | Align reviewers | Joint review of sample documents and discussion of disagreements |
| Overturn analysis | Measure reviewer accuracy against senior decisions | Second-level review of a sample of each reviewer's coding |
| Inter-reviewer agreement | Detect inconsistent understanding | Overlap assignments and compute agreement statistics |
| Consistency checks | Treat duplicates and near-duplicates consistently | Reports that flag conflicting coding on identical or near-identical documents |
| Privilege second-pass | Reduce inadvertent disclosure | Targeted searches (attorney names, law-firm domains, legal terms) on the production set |

**Cohen's kappa** measures agreement beyond chance between two reviewers:

$$\kappa = \frac{p_o - p_e}{1 - p_e}$$

Here $p_o$ is observed agreement and $p_e$ is the agreement expected by chance. Values near 1 indicate strong agreement.

**Example.** Two reviewers independently code 200 documents. They agree on 170 ($p_o = 0.85$). Each calls 40% of documents relevant, so expected chance agreement is $p_e = 0.4^2 + 0.6^2 = 0.52$:

$$\kappa = \frac{0.85 - 0.52}{1 - 0.52} = \frac{0.33}{0.48} \approx 0.69$$

A value around 0.69 suggests moderate-to-substantial agreement, and low-agreement categories should trigger protocol clarification and reviewer retraining.

**Key Points**

- Human reviewers are imperfect, and recall of exhaustive manual review is not 100%. Studies of manual review show substantial inter-reviewer disagreement. [Inference] The magnitude depends on the matter and the clarity of the protocol.
- A TAR model learns from the coding it is given, so inconsistent or incorrect coding degrades results. Quality control of training decisions matters.

---

### Privilege, Confidentiality, and Clawback

- **Privilege screening:** Use attorney and law-firm name lists, domain lists, and privilege-term searches, and consider classifiers trained on privilege coding. Privilege calls remain a legal judgment.
- **Privilege log:** A document-by-document log typically lists date, author, recipients, privilege basis, and a description sufficient to assess the claim without disclosing the privileged content. Categorical logs may be negotiated in large matters.
- **Rule 502(d) order:** Seek an order providing that inadvertent production does not waive privilege in the case or other proceedings.
- **Confidentiality designations:** Protective orders can designate documents as Confidential or Highly Confidential, with restrictions on use and access.
- **Forensic-accountant access:** Confirm that the engagement structure supports privilege and work-product protection, and restrict the accountant's access to what is necessary. [Inference] The treatment of consultant communications varies by jurisdiction.
- **Personal data and sensitive categories:** Use redaction, access controls, and minimization. Review of personal devices, health data, and family communications requires scoping discipline.

---

### Production and Presentation

#### Production Specification Elements

| Element | Typical content |
| --- | --- |
| Image format | Single-page TIFF or PDF with Bates numbers |
| Extracted text | Document-level text files, or OCR text for redacted documents |
| Native files | Spreadsheets, databases, audio, video, and files where formatting or formulas matter |
| Metadata fields | Custodian, author, recipients, dates sent and received, file name, file path, hash value, family relationships |
| Load files | Standard formats for review platforms (for example, `.dat` and `.opt`) |
| Family handling | Parent email and attachments produced together, with exceptions for privilege |
| Redaction handling | Redaction labels and OCR of the redacted image rather than the original text |
| Time zone | An agreed time zone (often UTC) for date and time fields |

**Key Points**

- **Produce spreadsheets and ledger extracts in native format** when formulas, hidden sheets, comments, and cell dependencies are relevant, because static images lose them.
- Agree on **time-zone treatment** and **metadata field lists** early to avoid disputes over date-based analysis.

#### Presentation

- **Authentication:** Prepare custodian declarations or certifications under FRE 902(13) and 902(14) where applicable, and be ready to testify on the collection and processing steps.
- **Summaries:** Use FRE 1006 summaries for voluminous records, with underlying data made available.
- **Demonstratives:** Timelines and communication-network visuals should reference exhibit numbers and avoid unsupported inference.

---

### Integrating eDiscovery Output with Forensic Accounting Analysis

#### Evidence Fusion Workflow

1. **Define the questions** (for example, who authorized the change in revenue recognition, and when).
2. **Use TAR and search to isolate relevant communications and documents.**
3. **Extract structured facts** from the reviewed set: dates, amounts, counterparties, account references, and approvals.
4. **Normalize and join** the extracted facts to ledger, bank, and system-audit data.
5. **Build a unified timeline** across communications, system events, and payments.
6. **Test alternatives** (legitimate business reasons, delegated access, shared credentials).
7. **Quantify** the financial effect and document assumptions and sensitivities.

**Example** (joining reviewed documents with ledger entries)

```python
import pandas as pd

# reviewed.csv: doc_id, sent_utc, custodian, issue_tag, amount_mentioned, counterparty
# gl.csv:       je_id, entry_utc, posting_date, user, amount, account, counterparty
rev = pd.read_csv("reviewed.csv", parse_dates=["sent_utc"])
gl  = pd.read_csv("gl.csv", parse_dates=["entry_utc", "posting_date"])

for df, col in ((rev, "sent_utc"), (gl, "entry_utc")):
    df[col] = df[col].dt.tz_localize("UTC") if df[col].dt.tz is None else df[col].dt.tz_convert("UTC")

# Link each tagged document to ledger entries with the same counterparty and amount,
# posted within 14 days after the document was sent
cand = rev[rev["issue_tag"] == "side_agreement"].merge(
    gl, on="counterparty", suffixes=("_doc", "_gl"))
cand = cand[
    (cand["amount_mentioned"] == cand["amount"]) &
    (cand["entry_utc"] >= cand["sent_utc"]) &
    (cand["entry_utc"] <= cand["sent_utc"] + pd.Timedelta(days=14))
]

# Flag entries whose posting date precedes the document that supposedly supports them
cand["backdated_flag"] = cand["posting_date"].dt.tz_localize("UTC") < cand["sent_utc"]
print(cand[["doc_id", "sent_utc", "je_id", "entry_utc", "posting_date", "user", "amount", "backdated_flag"]]
      .to_string(index=False))
```

**Output** (fictional)



```
     doc_id                  sent_utc   je_id                 entry_utc posting_date  user    amount  backdated_flag
 DOC-448210 2025-03-28 16:05:00+00:00 JE-90417 2025-03-29 08:12:00+00:00   2025-03-15  jdoe  850000.0            True
```

A match of this kind is a **lead**: it suggests a revenue entry posted to a date that precedes the document supporting it. It needs corroboration through the ERP audit trail, approval workflow, customer confirmations, and testimony.

#### Quantification Example

**Scenario (fictional).** TAR-assisted review identifies 11 side agreements granting extended return rights on shipments recorded as revenue in Q1. Total revenue recognized on those shipments is $3,400,000. Customers returned 60% of the goods in Q2, and the gross margin on the affected products is 35%.

$$\text{Revenue overstated} = 3{,}400{,}000 \times 0.60 = 2{,}040{,}000$$



$$\text{Gross profit overstated} = 2{,}040{,}000 \times 0.35 = 714{,}000$$

So, subject to the assumption that returns follow the reviewed agreements and to confirmation against actual return records, Q1 revenue was overstated by about $2.04 million and gross profit by about $714,000. The report should present the sensitivity of these figures to the assumed return rate.

#### Communication-Pattern Analysis

- **Network analysis:** Build a graph with people as nodes and communications as edges, weighted by volume. Unusual bridging between finance, sales, and an outside party can indicate a concealed channel.
- **Temporal analysis:** Count messages per hour and per day relative to period-end, audit start, and trigger events. Bursts before period-end close or after audit notice warrant attention.
- **Sentiment and language cues:** [Inference] Keyword and linguistic indicators (for example, urgency or secrecy language) are weak signals that should not be treated as evidence of intent.
- **Language and code words:** Review chats for nicknames and euphemisms that stand in for sensitive terms, and feed confirmed examples back into the TAR training or search lists.

---

### Defensibility: Documentation and Protocol Design

#### What a Defensible TAR Protocol Records

| Element | Content |
| --- | --- |
| Scope | Population definition, date range, custodians, data sources, and exclusions |
| Relevance definition | Written criteria, issue codes, and examples |
| Methodology | TAR type, tool and version, training approach, and batch sizes |
| Seed and training selection | How examples were chosen (random, targeted, or both) and who coded them |
| Sampling design | Sample sizes, confidence levels, interval method, and random-number procedure |
| Validation | Recall and elusion estimates with intervals, and review of misses |
| Stopping criteria | The rule and the evidence that it was met |
| Quality control | Reviewer calibration, overturn rates, and consistency checks |
| Privilege | Screening approach and clawback arrangements |
| Change log | Changes to criteria, models, or reviewers, with dates and reasons |
| Transparency level | What is disclosed to the other side or regulator and what remains protected |

#### Negotiating with Opposing Parties or Regulators

- Many courts treat the choice of method as the responding party's prerogative, but cooperation and early agreement reduce disputes (see the Sedona Conference cooperation principles).
- Offer **outcome-based** validation (for example, a recall estimate with a stated interval) rather than sharing the privileged coding of seed documents. [Inference] Practice on disclosing seed sets and training documents varies, so counsel should decide the scope of transparency.
- In regulatory inquiries, confirm any pre-approval requirement for search methodology in writing.

---

### Common Challenges and Mitigations

| Challenge | Description | Mitigation |
| --- | --- | --- |
| Low richness | When few documents are relevant, sample sizes needed for validation become large and models learn slowly | Prime with targeted examples, stratify by custodian or date, and use CAL |
| Non-text content | Images, scanned PDFs, audio, and video lack searchable text | OCR, transcription, and specialized handling |
| Spreadsheets and structured data | Text-based models handle numbers poorly | Review structured data with analytics and database queries rather than TAR alone |
| Short messages and chat | Brief context-dependent messages are difficult to classify | Review in conversation-level or time-window units, not message-by-message |
| Multilingual collections | Models may not generalize across languages | Language identification, separate models per language, and qualified reviewers |
| Concept drift | Understanding of relevance changes as facts develop | Prefer CAL, re-validate after changes, and document the evolution |
| Reviewer inconsistency | Conflicting coding degrades the model | Calibration, overturn analysis, and senior-reviewer arbitration |
| Privileged documents in training sets | Training on privileged content raises confidentiality concerns | Follow platform controls on where data is processed and stored, and restrict access |
| Ephemeral and off-channel messaging | Content may be missing or incomplete | Early identification, preservation, and device or counterparty sources |
| Over-reliance on scores | Treating model scores as final decisions | Human review of the relevant and borderline sets plus sampling of the remainder |

---

### Tooling Landscape

Capabilities and terminology vary by vendor and release. The categories below are illustrative and not endorsements.

| Category | Examples | Notes |
| --- | --- | --- |
| Review platforms with TAR and analytics | Relativity (including its active-learning features), Reveal, Everlaw, DISCO, Exterro, Nuix | Offer processing, review workflow, active learning, and production |
| Processing engines | Nuix, Relativity processing, and open-source extraction libraries | Extraction, deduplication, and filtering at scale |
| Cloud-native eDiscovery | Microsoft Purview eDiscovery, Google Vault | Holds, search, and export within the tenant |
| Early case assessment and analytics | Review-platform analytics, link analysis tools | Communication networks and timelines |
| Forensic accounting analytics | SQL, Python (pandas), ACL/Galvanize-style analytics, spreadsheet and visualization tools | Joining reviewed evidence with ledger data |
| Open-source building blocks | scikit-learn, Python text-processing libraries | Useful for teaching, validation scripts, and sampling calculators |
| Collaboration and chat export tools | Platform-native exporters and APIs | Preserve threads and metadata |

---

### Best Practices Checklist

- [ ] Duty to preserve triggered, hold issued, auto-delete suspended, and acknowledgments tracked.
- [ ] Data map and custodian list created, including personal devices and ephemeral channels.
- [ ] Collection methods documented with hashes and chain of custody.
- [ ] Processing report retained (exceptions, deduplication method, time zone normalization).
- [ ] Relevance criteria written and agreed with counsel before review.
- [ ] TAR method selected with justification, and richness estimated by random sample.
- [ ] Validation designed in advance (recall target, interval method, sample sizes).
- [ ] Misses in the elusion sample reviewed qualitatively.
- [ ] Privilege protocol, Rule 502(d) order, and protective order in place.
- [ ] Production format and time-zone treatment agreed in writing.
- [ ] Reviewer calibration and overturn analysis performed and logged.
- [ ] Review outputs joined to ledger and system data, with alternatives tested.
- [ ] Complete protocol and change log preserved for potential challenge.

### Common Pitfalls

- **Treating EDRM as a rigid, one-way sequence** instead of an iterative model.
- **Starting review before preservation and scoping are complete**, causing rework and spoliation risk.
- **Using custodian self-collection** for key custodians.
- **Running keyword searches without testing them**, then assuming they achieved high recall.
- **Applying TAR to data it handles poorly** (spreadsheets, images, very short messages) without alternative methods.
- **Reporting recall without an interval or sampling method.**
- **Validating only the number, not the content of the misses.**
- **Changing relevance definitions mid-review without re-validating.**
- **Producing spreadsheets as images**, losing formulas and hidden content.
- **Ignoring time-zone differences** and misordering events in the timeline.
- **Allowing unrestricted access for the forensic accountant** to privileged material.
- **Using generative-AI tools without confirming data handling, validation, and confidentiality terms.**
- **Equating a high model score with proof**, rather than a lead requiring corroboration.

---

**Conclusion**

The Electronic Discovery Reference Model organizes eDiscovery into iterative stages, from information governance through presentation, and gives forensic accountants a shared vocabulary with counsel, IT, and regulators. Technology Assisted Review, whether using TAR 1.0, continuous active learning, or generative-AI-assisted methods, makes large collections tractable when it is paired with sound sampling, written protocols, quality control, and measured validation of recall and precision. The forensic accountant's distinctive contribution lies in defining financially meaningful search concepts, joining reviewed evidence to ledger and system data, and quantifying the effect with documented assumptions. Because case law, regulator expectations, platform features, and AI capabilities evolve quickly, every protocol should be checked against current authority and documentation, and its results should be validated and recorded before reliance.

**Related Topics**

- Legal holds, preservation duties, and spoliation sanctions
- Information governance, records retention, and defensible disposal
- Email and collaboration-platform forensics
- Mobile device and cloud forensics
- Anti-forensics, encryption, and data destruction detection
- Statistical sampling and acceptance-testing methods for document review
- Privilege review, privilege logs, and Rule 502(d) orders
- Generative AI in legal review: validation, governance, and confidentiality
- Communication network analysis and timeline reconstruction
- ERP and general-ledger audit-trail analysis, including journal-entry testing
- Cross-border discovery, GDPR, and blocking statutes
- Expert witness practice and reliability challenges under FRE 702