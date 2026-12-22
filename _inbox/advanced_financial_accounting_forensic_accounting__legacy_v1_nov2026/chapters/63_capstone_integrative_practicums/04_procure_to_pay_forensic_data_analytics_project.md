## Procure to Pay Forensic Data Analytics Project

<syllabot_broad_topic/>

### Purpose and Scope

A **Procure to Pay (P2P) forensic data analytics project** is a structured, repeatable engagement that applies data analysis to the full purchasing cycle (vendor onboarding, requisitioning, ordering, receiving, invoicing, and payment). It detects fraud, error, waste, and control failures, quantifies the exposure, and converts statistical leads into corroborated findings, recoveries, and control improvements.

**Procure to Pay** is the end-to-end process by which an organization acquires goods and services and pays for them. It is one of the most fraud-exposed business cycles because it moves cash out of the entity through many people, systems, and third parties.

This reference covers:

- The P2P process, its fraud and error taxonomy, and the legal and professional framework
- A seven-phase project lifecycle from charter to remediation
- Data requirements, extraction, validation, and profiling
- A catalog of forensic tests with SQL, Python, and formulas
- Risk scoring, lead triage, validation sampling, and precision management
- Quantification, financial reporting consequences, and reporting
- A complete hypothetical case with calculations
- Continuous monitoring, pitfalls, and capstone practicum exercises

**Key Points**

- **Analytics produce leads, not conclusions.** Every statistical flag must be corroborated with independent evidence (contracts, receiving records, third-party confirmations, bank data, interviews) before it is treated as a finding.
- **Data integrity comes first.** Conclusions are only as reliable as the completeness and accuracy of the extracts, so reconcile before you analyze.
- **Test populations, not samples.** Forensic analytics examines 100% of transactions, which finds rare events that sampling would miss. It also produces many false positives, so precision management is a core design concern.
- **Combine test families.** Vendor master tests, transaction tests, payment tests, access and segregation-of-duties tests, and statistical tests find different things, and overlapping flags raise the probability of a true finding.
- **Avoid double counting.** The same payment can trigger several tests, so net exposure must be de-duplicated before it is reported.
- **Plan the boundary between analytics and investigation.** When a lead meets the predication threshold, the work moves to a governed, privilege-aware investigation protocol.
- **Findings must reach the controls.** A project that does not end in remediation and monitoring will find the same problems again.

---

### Conceptual Foundations

#### The Procure-to-Pay Cycle

| Stage | Core activity | Key records | Primary preventive controls | Representative risks |
| --- | --- | --- | --- | --- |
| **1. Vendor onboarding and master data** | Create and maintain vendor records, bank details, tax IDs, payment terms | Vendor master, vendor change log, due-diligence file | Independent onboarding, tax ID validation, bank detail callback, conflict-of-interest screening | Fictitious vendors, undisclosed related parties, bank detail redirection |
| **2. Requisition and approval** | Business user requests goods or services; budget owner approves | Requisitions, approval workflow logs | Delegation-of-authority matrix, budget checks | Unauthorized or inflated demand, purchase splitting |
| **3. Sourcing and purchase order (PO)** | Select supplier, negotiate, issue PO | RFQs, bids, contracts, PO header and lines | Competitive bidding thresholds, contract management, PO approval limits | Bid rigging, kickbacks, sole-source abuse, after-the-fact POs |
| **4. Receipt** | Confirm goods or services were delivered | Goods receipt or service entry records | Receiving independent of purchasing | False receipts, collusive receiving |
| **5. Invoice processing** | Capture invoice, match to PO and receipt | Invoice register, match results, tolerance overrides | Three-way match, duplicate invoice checks, coding review | Duplicate invoices, fictitious invoices, tolerance abuse |
| **6. Payment** | Schedule and release payment | Payment runs, bank files, check registers | Payment approval, positive pay, dual release | Duplicate payments, off-cycle and manual payments, redirected payments |
| **7. Reconciliation and reporting** | Reconcile subledger to general ledger and bank; accrue unbilled receipts | AP subledger, GL, bank statements, goods-received-not-invoiced (GRNI) accrual | Reconciliation and review, accrual cutoff | Unrecorded liabilities, concealment in reconciling items |

The **three-way match** is the control that compares the vendor invoice with the purchase order (what was ordered) and the goods receipt (what was received) within a tolerance before payment is released. Many P2P fraud and error patterns are, in essence, ways of defeating or bypassing it.

#### Fraud and Error Taxonomy

The ACFE Occupational Fraud and Abuse Classification System places P2P schemes mainly under **asset misappropriation** (billing schemes), **corruption** (bribery, kickbacks, conflicts of interest, bid rigging), and, where costs are concealed or misclassified, **financial statement fraud**. Corruption and billing schemes consistently rank among the most common occupational fraud schemes in ACFE research [verify against the current edition of the ACFE Report to the Nations].

| Scheme | Mechanism | Typical indicators |
| --- | --- | --- |
| **Shell (fictitious) vendor billing** | Insider creates or controls a vendor and approves its invoices | Vendor matches employee data; PO box address; no PO or receipt; no real deliverables |
| **Pass-through** | Insider buys from a real vendor and resells to the company through a controlled entity at a markup | Price above market; intermediary with thin operating history |
| **Personal purchases** | Personal items billed through company accounts | Unusual categories, ship-to addresses, goods with no business purpose |
| **Kickbacks and bribery** | Vendor pays an insider for awards or approvals | Vendor concentration, inflated prices, favorable terms, change-order growth |
| **Bid rigging** | Collusion among bidders or with insiders to fix award | Low bid variation, rotating winners, repeated near-identical bids |
| **Purchase splitting** | Orders divided to stay below approval or bidding limits | Clusters just below a limit, multiple same-day orders |
| **Duplicate payment (error or deliberate)** | Same obligation paid twice | Same vendor, amount, and date window; slightly altered invoice numbers |
| **Payment redirection (business email compromise)** | Criminal impersonates a vendor to change bank details | Bank change followed by payment and then reversion; change from unusual channel |
| **Collusive receiving** | Receiver confirms deliveries that did not occur | Same user creates PO and receives; receipts entered in bulk |
| **Undisclosed conflict of interest** | Employee has a financial interest in a vendor | Shared address, phone, or bank data; no disclosure on file |
| **Sanctions and high-risk party payments** | Payments to restricted parties or intermediaries in high-risk jurisdictions | Screening hits, third-country bank accounts, vague "consulting" descriptions |
| **After-the-fact purchasing** | PO created after the invoice to evade pre-approval | PO date later than invoice date; retroactive approvals |
| **Credit memo and rebate diversion** | Vendor credits diverted or unrecorded | Credits not applied to AP, refunds paid to individuals |

#### Fraud Theory Refresher

The **fraud triangle** (Cressey) holds that fraud generally requires incentive or pressure, a perceived opportunity (often weak control), and rationalization. The **fraud diamond** adds capability. In P2P analytics, "opportunity" is the most directly observable of these, because system permissions, approval limits, and process gaps can be measured. A design principle follows: **pair each analytic with the control gap that would allow the scheme it targets.**

#### Standards and Legal Framework

| Source | Relevance |
| --- | --- |
| **Sarbanes-Oxley Act §404 and PCAOB AS 2201** | Management and auditor assessment of internal control over financial reporting (ICFR); P2P controls are typically key controls |
| **COSO Internal Control Integrated Framework (2013)** | Control environment, risk assessment, control activities, information, monitoring |
| **PCAOB AS 2401 / AICPA AU-C 240 / ISA 240** | Auditor fraud considerations, including journal entry testing and management override |
| **AICPA Statement on Standards for Forensic Services No. 1; ACFE Fraud Examiners Manual** | Forensic engagement standards: objectivity, competence, due care, sufficient relevant data |
| **IIA Global Internal Audit Standards and GTAG 16 (Data Analysis Technologies)** | Internal audit use of data analytics and technology-supported auditing |
| **AICPA Audit Data Standards (ADS)** | Standardized data structures for general ledger, order-to-cash, and procure-to-pay extracts |
| **FCPA and UK Bribery Act** | Third-party payment risk (intermediaries, commissions, facilitation); books-and-records provisions |
| **OFAC and equivalent sanctions regimes** | Payment screening; exposure can arise without intent |
| **GDPR (Arts. 4(5), 6(1)(f), 35, 88) and local employment/privacy law** | Lawful basis, pseudonymization, impact assessments, and works council issues when analyzing employee and sole-proprietor vendor data |
| **Federal Rules of Evidence 803(6), 901, 902(13), 902(14)** | Business records, authentication, and certified electronic data and hash-verified copies in US federal proceedings |
| **Upjohn Co. v. United States; United States v. Kovel** | Privilege for corporate counsel interviews and for accountants engaged to assist counsel |
| **ASC 450, ASC 850, IAS 37, IAS 24** | Loss and gain contingency guidance; related party disclosures (see the financial reporting section) |

Privilege, data protection, and employment law vary by jurisdiction, so confirm applicability with counsel before data extraction begins.

---

### Project Lifecycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" role="img" aria-labelledby="p2pCycleTitle">
<title id="p2pCycleTitle">Procure to Pay Forensic Analytics Project Lifecycle (svg_diagram)</title>
<rect x="0" y="0" width="900" height="300" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Procure to Pay Forensic Analytics Project Lifecycle (svg_diagram)</text>
<rect x="112" y="50" width="150" height="80" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="187" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">1. Charter and</text>
<text x="187" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Scoping</text>
<rect x="287" y="50" width="150" height="80" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="362" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">2. Data</text>
<text x="362" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Acquisition</text>
<rect x="462" y="50" width="150" height="80" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="537" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">3. Validation</text>
<text x="537" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">and Profiling</text>
<rect x="637" y="50" width="150" height="80" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="712" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">4. Analytics</text>
<text x="712" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Build and Run</text>
<rect x="199" y="170" width="150" height="80" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="274" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">5. Scoring</text>
<text x="274" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">and Triage</text>
<rect x="374" y="170" width="150" height="80" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="449" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">6. Lead</text>
<text x="449" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Resolution</text>
<rect x="549" y="170" width="150" height="80" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="624" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">7. Reporting and</text>
<text x="624" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Remediation</text>
<line x1="262" y1="90" x2="285" y2="90" stroke="#374151" stroke-width="2" marker-end="url(#p2pArrow)" />
<line x1="437" y1="90" x2="460" y2="90" stroke="#374151" stroke-width="2" marker-end="url(#p2pArrow)" />
<line x1="612" y1="90" x2="635" y2="90" stroke="#374151" stroke-width="2" marker-end="url(#p2pArrow)" />
<path d="M 712 130 L 712 150 L 274 150 L 274 168" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#p2pArrow)" />
<line x1="349" y1="210" x2="372" y2="210" stroke="#374151" stroke-width="2" marker-end="url(#p2pArrow)" />
<line x1="524" y1="210" x2="547" y2="210" stroke="#374151" stroke-width="2" marker-end="url(#p2pArrow)" />
<text x="450" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Resolved leads feed new tests, tuned thresholds, and scope changes back into the analytics library</text>
</svg>

| Phase | Primary output | Key decision |
| --- | --- | --- |
| 1. Charter and scoping | Signed charter, hypotheses, scope, RACI, data protection and privilege plan | Which schemes, entities, and periods are in scope? Who may see results? |
| 2. Data acquisition | Extracts, manifest with row counts and hashes, data dictionary | Is the population complete and obtained in a forensically sound way? |
| 3. Validation and profiling | Reconciliation memo, data quality log, documented limitations | Is the data reliable enough to run tests? |
| 4. Analytics build and run | Test library, parameter file, exception output | Which tests and thresholds apply to the identified risks? |
| 5. Scoring and triage | Ranked lead list with risk scores | Which leads are worked first given limited capacity? |
| 6. Lead resolution | Corroborated findings, cleared false positives, escalation memos | Does a lead meet predication? Does it transfer to investigation? |
| 7. Reporting and remediation | Report, quantified exposure, recovery list, control recommendations | What is the net exposure and what must change? |

```mermaid
flowchart LR
    A["Vendor onboarding and master data"] --> B["Requisition and approval"]
    B --> C["Purchase order"]
    C --> D["Goods or service receipt"]
    D --> E["Invoice entry and three-way match"]
    E --> F["Payment approval and run"]
    F --> G["Bank, subledger, and GL reconciliation"]
    T1["VM tests: employee match, shell indicators, duplicate vendors, bank changes"] -.-> A
    T2["PO tests: splitting, after-the-fact POs, price variance, concentration, bid screens"] -.-> C
    T3["Receipt and SoD tests: same-user PO and receipt, bulk receipts, no receipt"] -.-> D
    T4["Invoice tests: duplicates, Benford, sequence, tolerance overrides, weekend entry"] -.-> E
    T5["Payment tests: duplicate payments, off-cycle, early pay, bank country mismatch"] -.-> F
    T6["Reconciliation tests: vendor debit balances, reconciling items, unrecorded liabilities"] -.-> G
```

---

### Phase 1: Charter, Scope, and Governance

#### Charter Contents

| Element | Content |
| --- | --- |
| **Objectives** | Detect duplicate and erroneous payments, identify conflicts of interest and fictitious vendors, test compliance with approval and match controls, quantify exposure, and recommend control improvements |
| **Hypotheses** | For example: "an insider controls a vendor," "approval limits are being structured around," "duplicate invoices are bypassing system checks," "vendor bank details are being redirected" |
| **Scope** | Entities, business units, systems, periods (commonly 24 to 36 months), spend categories, and explicit exclusions |
| **Roles (RACI)** | Sponsor (audit committee or chief audit executive), project lead, data engineer, analyst, subject-matter reviewers, legal counsel, HR, IT, data protection officer |
| **Legal and privacy plan** | Lawful basis for processing personal data, data minimization, pseudonymization during analysis, cross-border transfer review, works council or consultation requirements |
| **Privilege plan** | Whether the project is run under counsel direction from the start or begins as an audit procedure with a defined handover to a counsel-led investigation |
| **Confidentiality and communications** | Need-to-know access list, no-tipping-off rule, process for communicating with management and the external auditor |
| **Deliverables and success measures** | Reports, exception logs, recovery list, control recommendations, precision and yield metrics |
| **Stop-or-escalate criteria** | Triggers that expand scope, notify the audit committee, or convert a lead into an investigation |

#### The Boundary Between Analytics and Investigation

Analytics output is a set of **leads**. When a lead becomes specific, credible, and verifiable enough that a reasonable, professionally trained person would believe a fraud may have occurred, the matter has **predication** and should move to a documented investigation protocol (counsel involvement, evidence preservation and chain of custody, interview sequencing, and restricted distribution). Before that point, avoid narrowing in on individuals, and avoid actions that alert potential subjects.

#### Parameter File

Define thresholds and windows in a version-controlled configuration so every run is reproducible and every threshold decision is documented.

```yaml
project: P2P-FDA
extract_period:
  start: 2024-01-01
  end: 2025-12-31
currency: USD
thresholds:
  buyer_po_approval_limit: 5000
  near_threshold_band_pct: [0.90, 1.00]   # 90% to <100% of the limit
  duplicate_window_days: 7
  bank_change_to_payment_days: 5
  bank_change_revert_days: 30
  new_vendor_first_payment_days: 30
  benford_digits: 1
  min_transactions_for_vendor_tests: 10
validation:
  confidence_level: 0.95
  margin_of_error: 0.10
  expected_proportion: 0.50
```

---

### Phase 2: Data Acquisition

#### Data Inventory

| Dataset | Key fields | Used for |
| --- | --- | --- |
| **Vendor master** | vendor_id, name, tax_id, address, phone, email domain, bank account, country, created_by, created_at, status, payment terms | Vendor attribute tests, shell indicators |
| **Vendor change log** | vendor_id, field changed, old value, new value, changed_by, changed_at | Bank change analysis, master data governance |
| **Requisitions** | requisition_id, requester, approver, amount, dates | Approval and demand analysis |
| **PO header and lines** | po_id, vendor_id, created_by, created_at, approved_by, approved_at, line items, quantity, unit price, cost center, amount | Splitting, concentration, after-the-fact POs, price variance |
| **Goods receipts and service entries** | receipt_id, po_id, received_by, received_at, quantity | Three-way match, collusive receiving |
| **Invoices** | invoice_id, vendor_invoice_no, vendor_id, invoice_date, posting_date, entry_date, amount, tax, currency, po_id, entered_by, approved_by, status (parked, blocked, reversed), match tolerance flags | Duplicate, Benford, sequence, and match tests |
| **Payments** | payment_id, invoice_id, payment_date, amount, bank account, method, payment run, approver, void and reissue flags | Duplicate payments, off-cycle and manual payment tests |
| **General ledger entries for AP, GRNI, and expense accounts** | journal_id, account, amount, user, dates | Reconciliation, unrecorded liabilities, reclassification |
| **Employee master and payroll bank data** | employee_id, name, address, phone, bank account, hire and termination dates, department, manager | Vendor-to-employee matching |
| **Conflict-of-interest disclosures** | employee_id, disclosed relationships | Distinguishing disclosed from undisclosed relationships |
| **User access and role assignments** | user_id, roles, effective dates, superuser and emergency access logs | Segregation of duties |
| **Approval matrix and delegation of authority** | limits by role and category | Threshold parameters |
| **Contracts and bid files** | award data, bidder lists and bid amounts | Bid screens, contract compliance |
| **Bank statements** | cleared payments and returns | Payment completeness and cash reconciliation |
| **External reference data** | sanctions and watch lists, corporate registries, tax ID validation services, holiday calendars | Enrichment and screening |

**ERP table examples (SAP; names and structures vary by system and version, so verify against the installed environment):** vendor general data (LFA1), vendor bank data (LFBK), change documents (CDHDR/CDPOS), purchasing documents (EKKO/EKPO), PO history including receipts (EKBE), invoice documents (RBKP/RSEG), accounting documents (BKPF/BSEG), vendor open and cleared items (BSIK/BSAK), and payment run data (REGUH/REGUP). Other ERPs use different structures. AICPA Audit Data Standards provide a vendor-neutral target schema for P2P data.

#### Extraction Principles

- Extract the **full population** with read-only access, including system-generated timestamps, user IDs, and change history.
- Capture **entry date and time** as well as document and posting dates, because gaps between them reveal backdating and after-the-fact processing.
- Record each extract's **query or report definition, parameters, extraction timestamp, record count, control totals, and SHA-256 hash**, so results are reproducible and integrity is demonstrable. A SHA-256 hash is a fixed-length cryptographic fingerprint that changes if any byte of the file changes.
- Where the work may become part of an investigation, maintain a **chain of custody** log (who held the data, when, and what was done to it).
- Apply data minimization. Pseudonymize employee identifiers during analysis where the lead does not yet justify identification, and keep the re-identification key under restricted control.

**Example (Python implementation of an extract manifest)**

```python
import csv
import hashlib
import json
import pathlib
import datetime


def sha256_file(path, chunk=1024 * 1024):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for block in iter(lambda: f.read(chunk), b""):
            h.update(block)
    return h.hexdigest()


def build_manifest(extract_dir, out_path="extract_manifest.json"):
    entries = []
    for p in sorted(pathlib.Path(extract_dir).glob("*.csv")):
        with open(p, newline="", encoding="utf-8") as f:
            rows = sum(1 for _ in csv.reader(f)) - 1  # exclude header
        entries.append({
            "file": p.name,
            "rows": rows,
            "sha256": sha256_file(p),
            "recorded_utc": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        })
    with open(out_path, "w", encoding="utf-8") as f:
        json.dump(entries, f, indent=2)
    return entries
```

---

### Phase 3: Validation and Profiling

#### Validation Checks

| Check | Method | Pass criterion |
| --- | --- | --- |
| **Completeness** | Compare record counts and control totals to system reports and the data owner's confirmation | Differences fully explained |
| **Subledger to GL reconciliation** | Total AP invoices posted, less payments and credits, compared to the AP control account movement | Zero unexplained difference |
| **Payments to bank** | Match payment register to cleared bank items | Uncleared and returned items explained |
| **Referential integrity** | Every invoice, PO, receipt, and payment links to a valid vendor, user, and parent document | Orphan records documented |
| **Key uniqueness** | Duplicate primary keys | None, or explained |
| **Date logic** | Entry date not earlier than document date; posting date within the period; PO date relative to invoice date | Exceptions logged (some are the target of later tests) |
| **Null and default profiling** | Null rates and default values (for example, a placeholder tax ID such as all zeros) | Documented and handled |
| **Currency and rounding** | Conversion rates, local versus document currency | Consistent treatment |
| **Cutoff** | Documents near period boundaries and parked or unposted items | Treated consistently |
| **Population profiling** | Distribution of amounts, counts per vendor and user, active versus inactive records | Baselines recorded for test calibration |

**Example (SQL, PostgreSQL syntax; table and column names vary by system)**

```sql
-- Invoice register to GL AP control account reconciliation for the extract period
WITH inv AS (
    SELECT COUNT(*) AS n_docs, SUM(amount_local) AS total_invoiced
    FROM ap_invoices
    WHERE posting_date BETWEEN DATE '2024-01-01' AND DATE '2025-12-31'
      AND status <> 'REVERSED'
),
gl AS (
    SELECT COUNT(*) AS n_lines, SUM(credit_amount - debit_amount) AS net_credits
    FROM gl_entries
    WHERE account_code = '210000'            -- AP control account (example)
      AND posting_date BETWEEN DATE '2024-01-01' AND DATE '2025-12-31'
      AND source_module = 'AP'
)
SELECT inv.n_docs, inv.total_invoiced, gl.n_lines, gl.net_credits,
       inv.total_invoiced - gl.net_credits AS unreconciled_difference
FROM inv CROSS JOIN gl;
```

Document every known limitation (purged records, system migrations, spreadsheets outside the ERP, manual checks, and subsidiaries on other systems) in a **data limitations register** that travels with the final report.

---

### Phase 4: Analytics Library

#### Test Catalog

| ID | Test | Scheme or risk targeted | Frequent false-positive sources |
| --- | --- | --- | --- |
| **VM-01** | Vendor attributes match employee attributes (bank, address, phone, tax ID, email) | Conflict of interest, shell vendor | Shared apartment addresses, employee-owned small vendors that were disclosed |
| **VM-02** | Vendors with PO box or mail-drop address, no phone, no tax ID, or no web presence | Shell vendor | Legitimate small vendors, sole proprietors |
| **VM-03** | Vendor created shortly before first PO or payment; created outside business hours or by non-master-data users | Shell vendor, override | Urgent legitimate onboarding |
| **VM-04** | Distinct vendor IDs with same tax ID, bank account, or fuzzy-matched name | Duplicate vendors enabling duplicate payments | Divisions of the same group |
| **VM-05** | Bank detail changes followed by payment and then reversion | Payment redirection (BEC) | Legitimate banking changes |
| **VM-06** | Dormant vendors reactivated and paid quickly | Account takeover, ghost vendors | Seasonal vendors |
| **VM-07** | Unrelated vendors sharing a bank account | Shell networks | Factoring companies, payment intermediaries |
| **VM-08** | Sanctions, PEP, or high-risk jurisdiction screening matches; bank country differs from vendor country | Sanctions, bribery, laundering | Name collisions |
| **PO-01** | PO created after invoice date (after-the-fact PO) | Circumvented pre-approval | Documented emergency purchases |
| **PO-02** | POs clustered just below approval or bidding thresholds | Purchase splitting | Standard catalog prices that happen to be near limits |
| **PO-03** | Vendor concentration by buyer (Herfindahl-Hirschman Index) and sole-source awards | Kickbacks, favoritism | Single-source specialty categories |
| **PO-04** | Unit price variance versus other vendors, contract, or history | Overpricing, pass-through | Volume, quality, and timing differences |
| **PO-05** | Self-approved POs; approver below required authority | Override | Delegation records not captured |
| **PO-06** | Post-award change orders and value growth | Underbidding then inflating | Genuine scope changes |
| **RC-01** | Invoice with no goods receipt; receipt after invoice | Fictitious billing | Services with no receipt step |
| **RC-02** | Same user creates PO and records receipt | Collusive receiving | Small teams |
| **INV-01** | Exact duplicate invoices (vendor, invoice number, amount) | Duplicate billing or payment | Resubmissions properly voided |
| **INV-02** | Near-duplicates (normalized invoice number, same amount, close dates) | Evading duplicate check | Recurring fixed fees |
| **INV-03** | Round-dollar amounts and amounts just below thresholds | Estimates, structuring | Contract rates |
| **INV-04** | Benford's Law first-digit and first-two-digit tests by vendor, user, and buyer | Fabricated or manipulated amounts | Price points, caps, narrow ranges |
| **INV-05** | Sequential or very low-numbered invoices over long periods | Single-customer shell vendors | New vendors |
| **INV-06** | Weekend, holiday, and after-hours invoice entry or approval | Override, backdating | Shift operations |
| **INV-07** | Tolerance overrides and amounts exceeding PO or receipt | Match bypass | Price changes |
| **INV-08** | Invoices without PO in categories that normally require POs | Policy bypass | Valid non-PO categories (utilities, taxes) |
| **PAY-01** | Duplicate payments (same vendor, amount, near dates, across different invoice records) | Error or fraud | Installments, recurring charges |
| **PAY-02** | Payments before invoice approval, before receipt, or well before due date | Control bypass, cash leakage | Early-payment discounts |
| **PAY-03** | Manual checks, wires, and off-cycle payments | Override | Genuine urgent payments |
| **PAY-04** | Voided and reissued payments; payments to different payee than vendor name | Tampering | Normal reissues |
| **PAY-05** | Payments after contract expiry or after vendor blocked | Control failure | Run-off invoices |
| **SOD-01** | Same user creates vendor and approves its invoices or releases payments | Shell vendor | Compensating controls documented |
| **SOD-02** | Users with conflicting roles; shared or emergency ("firefighter") IDs | Override | Small organizations |
| **NET-01** | Link analysis across vendors, employees, bank accounts, addresses, phones, approvers | Hidden relationships | Shared generic data (registered agents, payment processors) |
| **ML-01** | Unsupervised anomaly scoring on vendor and buyer features | Unknown patterns | Seasonality, new business lines |

#### Vendor-to-Employee Matching (VM-01)

Normalize before matching: uppercase, remove punctuation and whitespace, standardize address abbreviations (street, avenue, suite), and strip non-digits from phone numbers. Exact matches on **bank account** and **tax ID** are the strongest signals. Address and phone matches are strong but need corroboration because shared addresses can be innocent.

**Example (SQL, PostgreSQL syntax)**

```sql
WITH v AS (
    SELECT vendor_id, vendor_name, created_by, created_at,
           NULLIF(REGEXP_REPLACE(UPPER(COALESCE(bank_account_no,'')), '[^0-9A-Z]', '', 'g'), '') AS bank_key,
           NULLIF(REGEXP_REPLACE(UPPER(COALESCE(street_address,'')), '[^0-9A-Z]', '', 'g'), '') AS addr_key,
           NULLIF(REGEXP_REPLACE(COALESCE(phone,''), '[^0-9]', '', 'g'), '')                    AS phone_key,
           NULLIF(tax_id, '')                                                                   AS tax_key
    FROM vendor_master
),
e AS (
    SELECT emp.employee_id,
           NULLIF(REGEXP_REPLACE(UPPER(COALESCE(pd.bank_account_no,'')), '[^0-9A-Z]', '', 'g'), '') AS bank_key,
           NULLIF(REGEXP_REPLACE(UPPER(COALESCE(emp.home_address,'')),  '[^0-9A-Z]', '', 'g'), '') AS addr_key,
           NULLIF(REGEXP_REPLACE(COALESCE(emp.phone,''), '[^0-9]', '', 'g'), '')                    AS phone_key,
           NULLIF(emp.tax_id, '')                                                                   AS tax_key
    FROM employee_master emp
    LEFT JOIN payroll_direct_deposit pd ON pd.employee_id = emp.employee_id
)
SELECT v.vendor_id, v.vendor_name, e.employee_id,
       (v.bank_key  = e.bank_key)  AS bank_match,
       (v.tax_key   = e.tax_key)   AS tin_match,
       (v.addr_key  = e.addr_key)  AS address_match,
       (v.phone_key = e.phone_key) AS phone_match,
       EXISTS (SELECT 1 FROM coi_disclosures d
               WHERE d.employee_id = e.employee_id AND d.vendor_id = v.vendor_id) AS disclosed
FROM v
JOIN e ON v.bank_key  = e.bank_key
       OR v.tax_key   = e.tax_key
       OR v.addr_key  = e.addr_key
       OR v.phone_key = e.phone_key
ORDER BY bank_match DESC, tin_match DESC, address_match DESC;
```

Supplement exact matching with fuzzy name and address matching (for example, trigram similarity with the PostgreSQL `pg_trgm` extension), and always show whether a **disclosure exists**, because disclosed relationships are a control question while undisclosed ones are a potential fraud or policy question.

#### Link and Network Analysis (NET-01)

Build a graph where entities (vendors, employees) connect to shared attribute values (bank account, address, phone, tax ID). Connected components that contain both an employee and a vendor reveal indirect relationships. **Cap attribute frequency**, because values shared by many entities (a registered agent address, a payment processor account) create giant, uninformative components.

**Example (Python implementation)**

```python
import networkx as nx
import pandas as pd

ATTRS = ("bank_key", "addr_key", "phone_key", "tax_key")


def build_graph(vendors: pd.DataFrame, employees: pd.DataFrame, max_degree=5):
    G = nx.Graph()
    for prefix, df, id_col in (("VEND", vendors, "vendor_id"), ("EMP", employees, "employee_id")):
        for row in df.to_dict("records"):
            for a in ATTRS:
                val = row.get(a)
                if val:
                    G.add_edge(f"{prefix}:{row[id_col]}", f"{a}:{val}")
    # remove attribute nodes shared by too many entities (generic values)
    generic = [n for n, d in G.degree() if ":" in n and not n.startswith(("VEND", "EMP")) and d > max_degree]
    G.remove_nodes_from(generic)
    return G


def employee_vendor_clusters(G):
    out = []
    for comp in nx.connected_components(G):
        has_emp = any(n.startswith("EMP:") for n in comp)
        has_vend = any(n.startswith("VEND:") for n in comp)
        if has_emp and has_vend:
            out.append(sorted(comp))
    return out
```

#### Duplicate Invoice and Payment Tiering (INV-01, INV-02, PAY-01)

ERP duplicate checks typically compare a defined combination of vendor, reference number, amount, and date, and their exact behavior depends on configuration. Fraudsters and honest error alike defeat them through small variations (a dash in the invoice number, a different date, a transposed digit, or the same invoice submitted under a duplicate vendor record). A **tiered approach** separates high-precision from low-precision leads:

| Tier | Logic | Expected precision |
| --- | --- | --- |
| **Tier 1** | Same vendor, same invoice number, same amount | Highest |
| **Tier 2** | Same vendor, same amount, invoice dates within a window, different invoice numbers | Lowest (recurring charges produce many false positives) |
| **Tier 3** | Same vendor and amount, invoice numbers equal after normalization (case, punctuation, leading zeros) | High |
| **Cross-vendor** | Same amount and invoice number or same bank account across different vendor IDs (duplicate vendor records) | Moderate |

**Example (Python implementation)**

```python
import re
import pandas as pd


def norm_invoice_no(s):
    return re.sub(r"[^A-Z0-9]", "", str(s).upper()).lstrip("0")


def duplicate_tiers(inv: pd.DataFrame, window_days: int = 7) -> dict:
    """inv columns: invoice_id, vendor_id, vendor_invoice_no, invoice_date (datetime), amount"""
    inv = inv.copy()
    inv["inv_norm"] = inv["vendor_invoice_no"].map(norm_invoice_no)
    inv["amt_cents"] = (inv["amount"] * 100).round().astype("int64")

    t1 = inv[inv.duplicated(["vendor_id", "vendor_invoice_no", "amt_cents"], keep=False)]

    t3 = inv[inv.duplicated(["vendor_id", "inv_norm", "amt_cents"], keep=False)]
    t3 = t3[~t3["invoice_id"].isin(t1["invoice_id"])]

    s = inv.sort_values(["vendor_id", "amt_cents", "invoice_date"])
    g = s.groupby(["vendor_id", "amt_cents"])
    s["prev_date"] = g["invoice_date"].shift()
    s["prev_no"] = g["vendor_invoice_no"].shift()
    s["days_gap"] = (s["invoice_date"] - s["prev_date"]).dt.days
    t2 = s[(s["days_gap"] <= window_days)
           & (s["vendor_invoice_no"] != s["prev_no"])
           & (~s["invoice_id"].isin(t1["invoice_id"]))
           & (~s["invoice_id"].isin(t3["invoice_id"]))]
    return {"tier1": t1, "tier2": t2, "tier3": t3}
```

This sketch compares consecutive records within each vendor-and-amount group, so extend it to all pairs if triplicate patterns matter. Exclude known recurring charges (monthly fees, fixed leases) using a recurrence profile so that Tier 2 precision improves.

The **recoverable amount** of a confirmed duplicate pair is the value of the second (redundant) payment, because only one payment was owed.

#### Threshold Clustering and Purchase Splitting (PO-02, INV-03)

Where an approval or bidding limit exists, people who must stay below it generate an abnormal concentration of amounts in a band just beneath the limit. Compare the proportion of a buyer's, approver's, or vendor's transactions in the band with the **baseline proportion** across the population. Under a normal approximation, with $n$ transactions, baseline band rate $p_0$, and $x$ transactions observed in the band:

$$z = \frac{x - np_0}{\sqrt{np_0(1-p_0)}}$$

For small samples or extreme proportions, use the exact binomial test. Also test for **same-day or same-week multiple POs to one vendor** whose combined value exceeds the limit.

**Example (Python implementation)**

```python
from math import sqrt


def threshold_cluster_test(n, x, p0):
    expected = n * p0
    sd = sqrt(n * p0 * (1 - p0))
    z = (x - expected) / sd
    return {"observed_rate": round(x / n, 4),
            "expected_count": round(expected, 3),
            "z": round(z, 2)}


print(threshold_cluster_test(186, 71, 0.031))
```

**Output**



```
{'observed_rate': 0.3817, 'expected_count': 5.766, 'z': 27.59}
```

**Example (SQL, PostgreSQL syntax; split-purchase detection)**

```sql
SELECT po.created_by AS buyer_id, po.vendor_id, po.po_date,
       COUNT(*)            AS po_count,
       SUM(po.po_amount)   AS combined_amount
FROM purchase_orders po
WHERE po.po_date BETWEEN DATE '2024-01-01' AND DATE '2025-12-31'
GROUP BY po.created_by, po.vendor_id, po.po_date
HAVING COUNT(*) >= 2
   AND SUM(po.po_amount) > 5000          -- approval limit
   AND MAX(po.po_amount) <= 5000
ORDER BY combined_amount DESC;
```

#### Benford's Law Testing (INV-04)

**Benford's Law** states that in many naturally occurring financial datasets spanning several orders of magnitude, the expected frequency of leading digit $d$ is

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \quad d = 1,\dots,9$$

so the digit 1 appears about 30.1% of the time and the digit 9 about 4.6%. For the first two digits, $P(d_1 d_2) = \log_{10}\left(1 + \frac{1}{10 d_1 + d_2}\right)$ over 10 to 99. Conformity is measured with the **mean absolute deviation** (MAD), a per-digit **z-statistic**, and the **chi-square** statistic:

$$MAD = \frac{1}{K}\sum_{i=1}^{K}\left|AP_i - EP_i\right|, \qquad z_i = \frac{\left|AP_i - EP_i\right| - \frac{1}{2n}}{\sqrt{\dfrac{EP_i(1-EP_i)}{n}}}, \qquad \chi^2 = \sum_{i=1}^{K}\frac{n\,(AP_i - EP_i)^2}{EP_i}$$

where $AP_i$ is the actual proportion, $EP_i$ the expected proportion, $K$ the number of digit categories, and $n$ the sample size. The 5% critical chi-square value for first digits (8 degrees of freedom) is about 15.51. With large $n$, chi-square flags trivial departures, so MAD is generally the better size-independent measure.

| Test | Close conformity | Acceptable | Marginally acceptable | Nonconformity |
| --- | --- | --- | --- | --- |
| **First digit MAD** (Nigrini) | 0.000 to 0.006 | 0.006 to 0.012 | 0.012 to 0.015 | above 0.015 |
| **First-two digits MAD** (Nigrini) | 0.0000 to 0.0012 | 0.0012 to 0.0018 | 0.0018 to 0.0022 | above 0.0022 |

Benford testing is **not appropriate** for assigned numbers (invoice numbers), data with built-in minimums or maximums (a $5,000 approval cap), or narrow ranges. Run it on meaningful subpopulations (by buyer, approver, vendor, or entry user), because a population-level test can show close conformity while a subpopulation is strongly nonconforming.

**Example (Python implementation)**

```python
import numpy as np
import pandas as pd


def leading_digits(amounts, k=1):
    s = pd.Series(amounts).abs()
    s = s[s >= 10 ** (k - 1)]
    exp = np.floor(np.log10(s))
    return (s // (10 ** (exp - k + 1))).astype(int)


def benford_test(amounts, k=1):
    d = leading_digits(amounts, k)
    n = len(d)
    support = range(10 ** (k - 1), 10 ** k)
    actual = d.value_counts(normalize=True).reindex(support, fill_value=0.0)
    expected = pd.Series({i: np.log10(1 + 1 / i) for i in support})
    diff = (actual - expected).abs()
    mad = diff.mean()
    z = (diff - 1 / (2 * n)).clip(lower=0) / np.sqrt(expected * (1 - expected) / n)
    chi2 = (n * (actual - expected) ** 2 / expected).sum()
    return pd.DataFrame({"actual": actual, "expected": expected, "z": z}), mad, chi2, n
```

#### Segregation of Duties and Process Compliance (SOD-01, RC-02, PO-01)

**Example (SQL, PostgreSQL syntax; vendor creator who also approves that vendor's invoices)**

```sql
SELECT v.vendor_id, v.created_by AS user_id,
       COUNT(DISTINCT i.invoice_id) AS invoices_approved,
       SUM(i.amount)                AS amount_approved
FROM vendor_master v
JOIN ap_invoices i
  ON i.vendor_id = v.vendor_id
 AND i.approved_by = v.created_by
GROUP BY v.vendor_id, v.created_by
ORDER BY amount_approved DESC;
```

**Example (SQL, PostgreSQL syntax; after-the-fact purchase orders)**

```sql
SELECT po.po_id, po.vendor_id, po.created_by,
       po.created_at::date          AS po_date,
       MIN(i.invoice_date)          AS first_invoice_date,
       (po.created_at::date - MIN(i.invoice_date)) AS days_after_invoice,
       SUM(i.amount)                AS invoiced_amount
FROM purchase_orders po
JOIN ap_invoices i ON i.po_id = po.po_id
GROUP BY po.po_id, po.vendor_id, po.created_by, po.created_at
HAVING po.created_at::date > MIN(i.invoice_date)
ORDER BY invoiced_amount DESC;
```

**Example (SQL, PostgreSQL syntax; PO creator who also records the goods receipt)**

```sql
SELECT po.created_by AS user_id, COUNT(*) AS pos_received_by_creator, SUM(po.po_amount) AS total_amount
FROM purchase_orders po
JOIN goods_receipts gr ON gr.po_id = po.po_id AND gr.received_by = po.created_by
GROUP BY po.created_by
ORDER BY total_amount DESC;
```

#### Payment Redirection: Change, Pay, Revert (VM-05)

Business email compromise often shows a signature sequence: a vendor's bank details are changed, a payment is released to the new account, and the details are then reverted to the original. Test for bank-field changes followed within a short window by a payment, and for a reversion within a longer window.

**Example (SQL, PostgreSQL syntax)**

```sql
SELECT c.vendor_id, c.changed_by, c.changed_at, c.old_value, c.new_value,
       p.payment_id, p.payment_date, p.amount,
       EXISTS (
           SELECT 1 FROM vendor_change_log r
           WHERE r.vendor_id = c.vendor_id
             AND r.field_name = c.field_name
             AND r.changed_at > c.changed_at
             AND r.changed_at <= c.changed_at + INTERVAL '30 days'
             AND r.new_value = c.old_value
       ) AS reverted_within_30_days
FROM vendor_change_log c
JOIN ap_payments p
  ON p.vendor_id = c.vendor_id
 AND p.payment_date BETWEEN c.changed_at::date AND c.changed_at::date + 5
WHERE c.field_name = 'BANK_ACCOUNT'
ORDER BY reverted_within_30_days DESC, p.amount DESC;
```

Corroborate with callback verification records, the channel and IP address of the change request, and bank recall options. Speed matters, because recall windows after an unauthorized payment are short.

#### Pricing, Concentration, and Bid-Rigging Screens (PO-03, PO-04)

**Vendor concentration by buyer** uses the Herfindahl-Hirschman Index (HHI), where $s_{b,v}$ is vendor $v$'s share of buyer $b$'s PO spend:

$$HHI_b = \sum_{v} s_{b,v}^2$$

A high HHI for a buyer whose category has many qualified suppliers merits review, though specialty categories legitimately concentrate.

**Example (SQL, PostgreSQL syntax)**

```sql
SELECT buyer_id, SUM(share * share) AS hhi
FROM (
    SELECT created_by AS buyer_id, vendor_id,
           SUM(po_amount) / SUM(SUM(po_amount)) OVER (PARTITION BY created_by) AS share
    FROM purchase_orders
    WHERE po_date BETWEEN DATE '2024-01-01' AND DATE '2025-12-31'
    GROUP BY created_by, vendor_id
) s
GROUP BY buyer_id
ORDER BY hhi DESC;
```

**Price variance** compares the unit price $p$ of an item with the distribution for the same item across vendors and time:

$$z_{price} = \frac{p - \mu_{item}}{\sigma_{item}}$$

**Competitive-bid screens** for each tender include the coefficient of variation of submitted bids and the relative gap between the lowest and second-lowest bid:

$$CV = \frac{\sigma_{bids}}{\mu_{bids}}, \qquad \Delta = \frac{b_{(2)} - b_{(1)}}{b_{(1)}}$$

Unusually low CV, very small or very large $\Delta$ relative to the norm for the category, rotating winners, repeated near-identical bids, and bidders sharing addresses or bank accounts are screens for collusion. They are not proof, because standardized specifications and commodity pricing also compress bids.

#### Unsupervised Anomaly Scoring (ML-01)

An **isolation forest** isolates observations by random partitioning, and points that are isolated in fewer splits receive higher anomaly scores. Use vendor-level features such as spend growth, invoice count, average amount, share of invoices without PO, share in near-threshold band, weekend entry rate, tolerance override rate, days from creation to first payment, and number of distinct approvers.

**Example (Python implementation)**

```python
import pandas as pd
from sklearn.ensemble import IsolationForest
from sklearn.preprocessing import StandardScaler


def score_vendors(feat: pd.DataFrame, cols, seed=42):
    X = StandardScaler().fit_transform(feat[cols].fillna(0))
    model = IsolationForest(n_estimators=300, contamination="auto", random_state=seed)
    model.fit(X)
    out = feat.copy()
    out["anomaly_score"] = -model.score_samples(X)   # higher = more anomalous
    out["anomaly_pct"] = out["anomaly_score"].rank(pct=True)
    return out
```

An unsupervised score identifies **unusual** vendors, not **fraudulent** ones. Use it as one input to a composite score, document the features and random seed, and be prepared to explain why a vendor was flagged. If historical labeled outcomes from previous investigations exist, a supervised model such as logistic regression can estimate the probability of a confirmed finding:

$$P(y=1 \mid \mathbf{x}) = \frac{1}{1 + e^{-(\beta_0 + \boldsymbol{\beta}^{\top}\mathbf{x})}}$$

Labeled fraud data is typically scarce and biased toward previously detected schemes, so treat supervised model output with caution [Inference].

#### Process Mining

Process mining reconstructs the actual sequence of P2P events from system timestamps (case identifier equal to the PO line, activities such as create requisition, approve, create PO, receive goods, post invoice, release payment). It then compares the observed process variants with the designed process. Rare variants (invoice posted before PO creation, payment before receipt, approval by the creator) correspond directly to several tests in the catalog and are useful for communicating control bypass patterns to management.

---

### Phase 5: Risk Scoring and Triage

#### Composite Vendor Risk Score

Combine test outcomes into a vendor-level score so that overlapping flags rank higher than isolated ones. Normalize each indicator to the unit interval (for example, by percentile rank or a capped scaled value) so no single test dominates because of scale:

$$R_v = 100 \sum_{k=1}^{K} w_k\, s_{v,k}, \qquad \sum_{k=1}^{K} w_k = 1, \quad s_{v,k}\in[0,1]$$

| Indicator ($k$) | Illustrative weight ($w_k$) |
| --- | --- |
| Employee attribute match (undisclosed) | 0.25 |
| No PO or receipt, or after-the-fact PO share | 0.15 |
| Near-threshold clustering | 0.15 |
| Bank change anomaly | 0.10 |
| Duplicate invoice or payment involvement | 0.10 |
| New vendor ramp (rapid spend after creation) | 0.10 |
| Address or registration anomaly | 0.05 |
| Benford or distribution anomaly | 0.05 |
| Concentration with a single buyer | 0.05 |

Weights are a judgment call calibrated to the organization's risk appetite and should be reviewed after each cycle using confirmed-finding data [Inference].

**Example (worked score)**

A vendor has these scores: employee match 1.0, no PO or receipt 0.9, near-threshold 0.8, bank change 0.5, duplicates 0, new vendor ramp 1.0, address anomaly 1.0, Benford 0.6, concentration 0.7.

$$R_v = 100 \times (0.25(1.0) + 0.15(0.9) + 0.15(0.8) + 0.10(0.5) + 0.10(0) + 0.10(1.0) + 0.05(1.0) + 0.05(0.6) + 0.05(0.7)) = 77$$

#### Triage Tiers

| Tier | Criterion (illustrative) | Action |
| --- | --- | --- |
| **Critical** | Score at least 70, or a single "hard" indicator such as undisclosed bank-account match with an employee | Immediate escalation to project lead and counsel; evidence preservation; predication assessment |
| **High** | Score 50 to 69 | Targeted validation within days |
| **Medium** | Score 30 to 49 | Validation in queue order, sampling permitted |
| **Low** | Below 30 | Monitor, feed to control recommendations |

#### Precision, Prevalence, and Positive Predictive Value

When true fraud is rare, even accurate tests produce mostly false positives. The **positive predictive value** (PPV) is the probability that a flagged item is a true positive:

$$PPV = \frac{TPR\cdot \pi}{TPR\cdot \pi + FPR\,(1-\pi)}$$

where $TPR$ is the true positive rate (sensitivity), $FPR$ is the false positive rate, and $\pi$ is the prevalence of true issues in the population.

**Example**

With $\pi = 0.005$, $TPR = 0.90$, and $FPR = 0.02$:

$$PPV = \frac{0.90 \times 0.005}{0.90 \times 0.005 + 0.02 \times 0.995} = \frac{0.0045}{0.0244} \approx 18.4\%$$

Only about one in five flags would be a true positive despite a test with 90% sensitivity and 2% false positive rate. This is why tiering, combination scoring, and capacity-aware triage matter.

#### Expected-Value Prioritization

When investigator capacity is limited, rank leads by expected recoverable value per unit of effort. For lead $i$ with estimated probability $p_i$ of being true (taken from pilot or tier precision), amount $A_i$, and estimated validation cost $c_i$:

$$\text{Priority}_i = \frac{p_i \, A_i}{c_i}$$

A Tier 1 duplicate with a high probability and a moderate amount is typically reviewed before a low-probability Tier 2 candidate of the same amount.

---

### Phase 6: Lead Resolution

#### Resolution Workflow

```mermaid
flowchart TD
    A["Scored lead enters queue"] --> B["Retrieve source documents: contract, PO, receipt, invoice, payment, bank record"]
    B --> C{"Documents explain the pattern?"}
    C -- "Yes" --> D["Clear as false positive; record reason code to tune tests"]
    C -- "No or partially" --> E["Obtain independent corroboration: vendor confirmation, site check, registry, access logs, requester inquiry"]
    E --> F{"Corroborated as error, control failure, or possible misconduct?"}
    F -- "Error or process failure" --> G["Quantify, initiate recovery, log control deficiency"]
    F -- "Possible misconduct, predication met" --> H["Escalate to counsel-governed investigation: preserve evidence, restrict distribution, no tipping off"]
    F -- "Inconclusive" --> I["Document limits, set monitoring, revisit on new data"]
    D --> J["Update false-positive library and thresholds"]
    G --> J
    H --> J
    I --> J
```

#### Corroboration by Lead Type

| Lead | Independent evidence to obtain |
| --- | --- |
| Duplicate payment | Original invoices, remittance advice, vendor statement of account, bank clearing records, vendor confirmation of receipt of both payments |
| Vendor-employee match | Registry filings, conflict-of-interest disclosures, payroll and vendor bank records, ownership information, email and approval trails (under counsel guidance) |
| Threshold splitting | Requisitions and business justification, delivery records, comparable pricing, other POs the same days |
| After-the-fact PO | Emergency documentation, approver explanations, delivery date evidence |
| Bank change | Callback records, request channel and sender, bank confirmation, vendor confirmation through known contact data |
| Shell vendor indicators | Site visit, third-party confirmation, deliverable inspection, badge and visitor logs, customer or user confirmation of services |
| Pricing anomaly | Market quotes, other vendor invoices, specifications and volume data |

#### Sample-Based Validation of Large Exception Populations

When a test flags a large population (for example, thousands of after-the-fact POs), review a statistically valid sample to estimate the true exception rate. For an estimated proportion with confidence $z$, margin $e$, and expected proportion $p$ (0.5 is the conservative default):

$$n_0 = \frac{z^2\,p(1-p)}{e^2}, \qquad n = \frac{n_0}{1 + \dfrac{n_0 - 1}{N}}$$

where $N$ is the population size (finite population correction). With $z = 1.96$, $e = 0.10$, and $p = 0.5$, $n_0 \approx 96.04$. The standard error of a sample proportion $\hat p$ with finite population correction is:

$$SE = \sqrt{\frac{\hat p(1-\hat p)}{n}}\sqrt{\frac{N-n}{N-1}}$$

#### Reason Codes for Cleared Leads

Record every false positive with a code (recurring charge, installment, documented emergency, disclosed relationship, legitimate vendor change, data error, standard price point). The codes drive threshold tuning, exclusion rules, and reporting of precision by test.

---

### Phase 7: Quantification, Financial Reporting, and Reporting

#### Exposure, Loss, and Recovery

| Term | Meaning |
| --- | --- |
| **Flagged exposure** | Gross value of transactions touched by a lead (not a loss estimate) |
| **Confirmed overpayment or loss** | Amount corroborated as not owed or not received (net of value actually received) |
| **Net exposure** | De-duplicated amount after removing overlap between leads |
| **Recoveries** | Vendor refunds, credits, insurance, restitution, and bank recalls |

Net direct loss on a payment stream to a questionable vendor is the amount paid less the demonstrated value of goods or services actually received:

$$L_{net} = \sum_{i=1}^{n} P_i - \sum_{j=1}^{m} V_j$$

If several tests flag overlapping populations, de-duplicate at the transaction level:

$$E_{net} = \Big| \bigcup_{t} S_t \Big|_{\$}, \qquad \text{not} \quad \sum_{t} |S_t|_{\$}$$

where $S_t$ is the set of transactions flagged by test $t$ and $|\cdot|_{\$}$ is their total value. Useful program metrics are:

$$\text{Precision}_t = \frac{\text{confirmed leads}_t}{\text{leads reviewed}_t}, \qquad \text{Leakage rate} = \frac{\text{confirmed overpayments}}{\text{total P2P spend}}$$

Practitioner literature commonly cites duplicate payment rates of a fraction of one percent of spend, with wide variation by organization, system maturity, and industry [Unverified].

#### Financial Reporting Considerations

- **Vendor debit balances.** A confirmed duplicate payment typically leaves a debit balance in accounts payable. Reclassify material vendor debit balances to receivables or other assets, and assess collectibility.
- **Recoveries.** Under US GAAP, evaluate vendor refund claims and insurance recoveries using loss recovery and gain contingency principles (ASC 450 concepts). Under IFRS, a contingent asset is recognized only when realization is virtually certain (IAS 37). Agree treatment with the external auditor.
- **Fraud losses.** Losses from misappropriation are recognized in the period identified or when they are probable and estimable, and the classification and the effect on prior periods require materiality analysis. Quantitative and qualitative factors apply (see the SEC Staff Accounting Bulletin No. 99 framework for materiality, including intent and concealment as qualitative factors).
- **Unrecorded liabilities and cutoff.** P2P analytics can reveal received-not-invoiced goods, unrecorded invoices, and parked documents that affect period-end accruals.
- **Related party disclosures.** ASC 850 and IAS 24 apply to relationships involving specified related parties such as management and principal owners and their close family. A buyer-level conflict of interest typically falls outside the formal related party definition but is still relevant to fraud, control, and disclosure analysis.
- **Internal control evaluation.** Assess the severity of any control deficiency identified (for example, an ineffective duplicate check or approval limits). Fraud involving senior management is an indicator of a material weakness under PCAOB AS 2201. SOX §302 certifications and subcertification processes may also be affected.

#### Report Structure

| Section | Content |
| --- | --- |
| **Executive summary** | Scope, key findings, net exposure, recoveries, and priority recommendations |
| **Scope, data, and limitations** | Entities, periods, systems, extract manifest, data limitations register |
| **Methodology** | Test catalog, parameters, scoring, and validation approach |
| **Results by test family** | Leads, precision, validated findings, and false-positive reasons |
| **Quantification** | Exposure schedule with overlap removed, recovery status |
| **Root cause and control analysis** | Failed or missing controls, contributing factors |
| **Escalated matters** | High-level status of matters transferred to investigation, written to protect privilege and confidentiality |
| **Recommendations** | Owner, priority, deadline, and verification method |
| **Appendices** | Query and code repository references, parameter file, reconciliation memo, exception logs |

Write with factual, non-conclusory language. Use phrases such as "the data is consistent with" rather than "the buyer defrauded the company," and let counsel determine legal characterizations.

---

### Worked Case: Northgate Industrial Supply

**Example**

All entities, people, systems, and figures are hypothetical. Northgate Industrial Supply Corp. is a manufacturer and distributor with an enterprise ERP system. The project covers January 1, 2024 through December 31, 2025. Buyers may issue POs up to $5,000 without a second approval, and purchasing managers approve up to $25,000.

#### Scope and Data

| Item | Value |
| --- | --- |
| Vendor records in master | 6,420 |
| Vendors paid in the period | 3,150 |
| Invoices | 48,200 |
| Total invoiced P2P spend | $96.4M |
| Payments made | $95.1M |
| Hypotheses | Duplicate payments evading ERP checks; undisclosed conflicts of interest; purchase splitting below the $5,000 buyer limit; vendor bank detail redirection |

The $1.3M difference between invoiced spend ($96.4M) and payments ($95.1M) is open items unpaid at the extract date, confirmed against the open AP report. The AP subledger reconciled to the GL control account with no unexplained difference, and every extract was hashed and logged in the manifest.

#### Results

| Test | Leads | After validation | Precision | Amount |
| --- | --- | --- | --- | --- |
| INV-01 Tier 1 exact duplicates | 38 pairs | 36 confirmed | 94.7% | $141,100 confirmed of $147,900 flagged |
| PAY-01 Tier 2 same vendor, amount, within 7 days | 61 pairs | 22 confirmed | 36.1% | $118,300 confirmed of $362,700 flagged |
| INV-02 Tier 3 normalized invoice number | 13 pairs | 11 confirmed | 84.6% | $23,900 confirmed of $27,800 flagged |
| **Duplicate total** | **112 pairs** | **69 confirmed** | **61.6%** | **$283,300 confirmed of $538,400 flagged** |
| VM-01 Vendor-employee match | 4 vendors | 3 disclosed relationships (cleared); 1 undisclosed | n/a | $287,400 paid to the undisclosed-match vendor |
| PO-02 Threshold clustering | 1 buyer (B-17) | Under investigation | n/a | 71 POs, $338,100 |
| RC-02 Same-user PO and receipt | 1 buyer (B-17) | Part of the same matter | n/a | 49 of 58 receipts on the matched vendor's POs |
| VM-05 Bank change, pay, revert | 41 events | 39 verified by callback records; 2 unverified | n/a | $73,900 paid within 5 days; recall initiated |
| PO-01 After-the-fact POs | 2,310 POs (4.8% of invoices) | Sample review (see below) | n/a | Control deviation; no loss estimated |

The duplicate-test precision shows why tiering matters. Tier 2 produced the most leads (61) but the lowest precision (36.1%), because monthly recurring charges and installments repeatedly matched the same-amount, short-window pattern. Tier 1 and Tier 3 were high-yield.

#### Threshold Clustering for Buyer B-17

Buyer B-17 issued 186 POs in the period. The population-wide rate of POs between $4,500 and $4,999.99 was 3.1%. B-17 placed 71 POs (38.2%) in that band:

$$z = \frac{71 - 186(0.031)}{\sqrt{186(0.031)(0.969)}} = \frac{65.23}{2.364} \approx 27.6$$

Of those 71 POs ($338,100), 58 ($276,200) went to one vendor, Altair Packaging Solutions LLC.

#### Benford Testing: Population Versus Subpopulation

The first-digit MAD for all 48,200 invoice amounts was 0.0041, which Nigrini's guidance classes as close conformity. The population-level test therefore gave no alert. Applied to buyer B-17's 186 PO amounts, the result differs sharply:

| Leading digit | Count | Actual % | Expected % | Difference (points) |
| --- | --- | --- | --- | --- |
| 1 | 30 | 16.1 | 30.1 | -14.0 |
| 2 | 17 | 9.1 | 17.6 | -8.5 |
| 3 | 12 | 6.5 | 12.5 | -6.0 |
| **4** | **80** | **43.0** | **9.7** | **+33.3** |
| 5 | 14 | 7.5 | 7.9 | -0.4 |
| 6 | 11 | 5.9 | 6.7 | -0.8 |
| 7 | 9 | 4.8 | 5.8 | -1.0 |
| 8 | 7 | 3.8 | 5.1 | -1.3 |
| 9 | 6 | 3.2 | 4.6 | -1.4 |

The MAD is approximately 0.074 (above the 0.015 nonconformity cutoff), the chi-square statistic is approximately 240 (critical value about 15.51), and for digit 4 the z-statistic is approximately 15.2. Because the buyer's amounts are capped by the $5,000 limit, Benford's assumptions are partly violated by design, so the deviation is interpreted as **consistent with structuring below the limit**, which the threshold test already shows more directly, rather than as independent proof. This illustrates two lessons: subpopulation testing finds what whole-population testing masks, and Benford results should be read together with the control environment.

#### Composite Risk Scoring

Altair Packaging Solutions scored 77 using the weights and indicator values from the worked score above (employee match 1.0, no receipt or after-the-fact PO 0.9, near-threshold clustering 0.8, bank change 0.5, duplicates 0, new vendor ramp 1.0, address anomaly 1.0, Benford 0.6, concentration 0.7). It ranked first among 3,150 paid vendors, and the next-highest vendor scored 58.

Validation of the Altair lead found:

- The vendor's registered address and a contact phone number match buyer B-17's home address and phone number after normalization.
- No conflict-of-interest disclosure exists for B-17.
- Altair was created in the vendor master 19 days before its first PO, based on a request from B-17, with no independent verification of the vendor.
- 49 of the 58 receipts for Altair's near-threshold POs were recorded under B-17's own user ID.
- No site delivery evidence has been located for a sample of Altair's invoices.

Because the lead is specific, credible, and verifiable, it meets predication. The project lead stops analytic work on this lead beyond preservation steps and transfers it to a counsel-governed investigation. Access to B-17's data is restricted to the investigation team, and analytics outputs are not discussed with B-17's management chain.

#### Sample Review of After-the-Fact POs

For 2,310 after-the-fact POs, the sample size at 95% confidence, a margin of 0.10, and $p = 0.5$ is:

$$n = \frac{96.04}{1 + \dfrac{95.04}{2{,}310}} = \frac{96.04}{1.0411} \approx 92.3 \;\Rightarrow\; 93$$

Review of 93 POs found 64 (68.8%) supported by documented emergency purchases (equipment failures, safety-critical repairs) and 29 (31.2%) with no valid explanation. The standard error with finite population correction is:

$$SE = \sqrt{\frac{0.312(0.688)}{93}}\sqrt{\frac{2{,}310-93}{2{,}309}} \approx 0.0471$$

so the 95% margin is about $1.96 \times 0.0471 \approx 0.092$, giving an estimated 21.9% to 40.4% of the population (roughly 507 to 933 POs) lacking valid support. This is a **control failure** estimate, not a loss estimate. Conclusions about loss require review of each flagged PO's value for money.

#### Quantification and De-Duplication

| Category | Gross flagged | Overlap removed | Net exposure | Status |
| --- | --- | --- | --- | --- |
| Confirmed duplicate payments | $283,300 | 0 | $283,300 | Confirmed; recovery requests issued |
| Payments to Altair (undisclosed match) | $287,400 | 0 | $287,400 | Under counsel-led investigation |
| Buyer B-17 near-threshold POs | $338,100 | ($276,200) overlap with Altair | $61,900 | Under review |
| Unverified bank change payments | $73,900 | 0 | $73,900 | Bank recall in progress |
| **Total** | **$982,700** | **($276,200)** | **$706,500** |  |

The overlap adjustment is essential: summing the Altair payments and the B-17 near-threshold POs would count $276,200 twice. Net exposure of $706,500 equals about 0.73% of the $96.4M spend. Confirmed duplicate payments of $283,300 equal a leakage rate of about 0.29%. The $706,500 is **exposure**, and the loss on the Altair matter cannot be stated until the investigation determines what value, if any, was received. Duplicates are fully confirmed overpayments, subject to recovery.

**Financial reporting assessment (hypothetical).** The $283,300 of duplicate payments sit as vendor debit balances and are reclassified to receivables pending recovery, with collectibility assessed vendor by vendor. The Altair and redirected-payment amounts are assessed with the external auditor for loss recognition and the effect on the period. The matched buyer is not an executive, but the control findings (no independent vendor verification, PO and receipt by the same user, ineffective duplicate check) are evaluated for deficiency severity and SOX §302 subcertification impact.

#### Root Causes

| Observation | Root cause |
| --- | --- |
| Tier 3 duplicates passed the ERP check | System duplicate check used the raw invoice reference and did not normalize punctuation and leading zeros |
| Tier 2 duplicates paid | No review of same-vendor, same-amount invoices with different numbers |
| Undisclosed related vendor onboarded | Master data team created vendors on buyer request with no independent verification or conflict screening |
| One user created POs and received goods | Role design allowed purchasing and receiving in one profile for lower-value categories |
| Purchase structuring below $5,000 | No monitoring of near-threshold clustering; no periodic review of buyer approval limits |
| Redirected bank details | Vendor portal changes accepted without out-of-band callback verification for two vendors |
| After-the-fact POs | Emergency purchasing procedure lacked documentation and retroactive approval requirements |

#### Remediation Plan

| Action | Owner | Verification |
| --- | --- | --- |
| Normalize invoice references in the duplicate check; add amount-and-window duplicate alerts | Finance systems | Re-run Tier 1 to Tier 3 tests on new invoices for three months |
| Independent vendor onboarding with registry, tax ID, and bank ownership validation; conflict screening against employee data | Procurement and master data | Sample of new vendors, vendor-employee match monitor |
| Segregate purchasing and receiving roles; review users holding both | Internal controls and IT | SoD report, zero unresolved conflicts |
| Continuous near-threshold monitoring by buyer; periodic approval-limit review | Internal audit | Monthly exception report |
| Mandatory callback for any bank change before payment; lock bank changes for payment runs within five days unless verified | Treasury and AP | 100% callback log inspection |
| Emergency purchase procedure with documentation and next-day retroactive approval | Procurement | Quarterly sample |
| Annual conflict-of-interest disclosure with vendor-level attestation for buyers | Compliance and HR | Completion rate and exceptions |

#### Timeline

| Weeks | Activity |
| --- | --- |
| 1 | Charter, hypotheses, legal and privacy review, data requests |
| 2 to 3 | Extraction, manifest, reconciliation, profiling |
| 4 to 6 | Build and run test library, calibrate thresholds on a pilot sample |
| 7 | Composite scoring, triage, escalation of the critical lead |
| 8 to 10 | Lead validation, vendor confirmations, sample review, duplicate recovery requests |
| 11 | Quantification, de-duplication, financial reporting assessment |
| 12 | Report, management and audit committee briefing, remediation plan approval |

Durations vary with data availability, system complexity, and vendor responsiveness [Inference].

---

### Remediation and Continuous Monitoring

#### Preventive and Detective Controls

| Control | Type | Related tests |
| --- | --- | --- |
| Independent vendor onboarding and periodic vendor revalidation | Preventive | VM-01 to VM-04, VM-06 |
| Out-of-band callback for bank detail changes | Preventive | VM-05 |
| System-enforced three-way match with tolerance governance | Preventive | INV-07, RC-01 |
| Normalized and fuzzy duplicate invoice checks | Preventive | INV-01, INV-02, PAY-01 |
| Role design with enforced segregation of duties | Preventive | SOD-01, SOD-02, RC-02 |
| Approval matrix aligned to system workflow and reviewed annually | Preventive | PO-02, PO-05 |
| Continuous monitoring dashboards by buyer, approver, and vendor | Detective | PO-02, PO-03, INV-04 |
| Recovery audit of duplicate and erroneous payments | Detective | PAY-01 |
| Whistleblower channel and vendor hotline | Detective | Complements analytics |
| Conflict-of-interest disclosure and monitoring | Preventive and detective | VM-01 |

#### Continuous Monitoring Architecture

Move from a one-time project to a monitored process: schedule extracts, run validated tests automatically, route exceptions to a case management workflow with reason codes, track metrics, and report to the audit committee. Version-control the test code and parameters, require peer review of changes, and document model and threshold governance. Review thresholds at least annually and after major system or process changes. For machine-learning components, monitor for drift and retain the ability to explain each flag.

**Monitoring metrics**

| Metric | Purpose |
| --- | --- |
| Precision by test | Tune or retire low-yield tests |
| Confirmed overpayments and recoveries | Show value and drive priority |
| Exception aging and time to resolve | Operational control |
| Recall estimate from **seeded anomalies** (synthetic known exceptions planted in a test copy of the data) | Estimate how many true cases the tests catch, since recall cannot be measured directly on real, unlabeled data |
| Leakage rate trend | Program effectiveness |

---

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Analyzing before reconciling extracts | False findings or missed populations |
| Treating a flag as a finding | Wrongful accusations and loss of credibility |
| Summing overlapping exceptions | Overstated exposure |
| Using a single global Benford test | Misses subpopulation manipulation |
| Applying Benford to capped or assigned numbers | Spurious deviations |
| Ignoring innocent explanations and reason codes | Poor precision and wasted effort |
| Tipping off potential subjects during analytics | Evidence destruction, loss of recovery chances |
| Skipping the privilege and privacy plan | Discoverable work product, regulatory exposure |
| Hard-coding thresholds without documentation | Irreproducible, indefensible results |
| Reporting exposure as loss | Overstatement and misdirected recovery efforts |
| Failing to test for value received | Overstated loss on partially legitimate vendors |
| Relying on one scheme family | Missed corruption, collusion, or redirection schemes |
| No remediation tracking or monitoring | Recurrence of the same findings |
| Not scoring and prioritizing leads | Investigator effort spent on low-yield items |

---

### Capstone Practicum Exercises

**Exercise 1: Charter and Data Plan.** Draft a project charter for a P2P forensic analytics engagement at a company with two ERP systems and operations in two countries. Include hypotheses, a data inventory, a privacy and works council analysis, a privilege decision, and an escalation protocol.

*Deliverable*: Charter, data request list, and privacy memorandum.

**Exercise 2: Extraction and Validation.** Using supplied vendor, PO, receipt, invoice, and payment files, build an extract manifest with hashes, reconcile invoices to the GL control account and payments to bank data, and write a data limitations register.

*Deliverable*: Manifest, reconciliation memo, and limitations register.

**Exercise 3: Test Build.** Implement at least ten tests from the catalog, covering vendor master, duplicates, threshold clustering, Benford by subpopulation, SoD, and bank change patterns. Document parameters and produce a ranked exception log.

*Deliverable*: Query or notebook repository, parameter file, and exception log.

**Exercise 4: Scoring, Triage, and Precision.** Build a composite vendor risk score, compute PPV for given sensitivity, false positive rate, and prevalence assumptions, and design a sampling plan with a stated confidence level and margin of error for a large exception population.

*Deliverable*: Scoring model, PPV analysis, sampling plan, and sample results.

**Exercise 5: Quantification and Report.** Quantify exposure and net loss with overlap removed, assess financial reporting consequences (vendor debit balances, recoveries, deficiency evaluation), and write the final report with root causes and remediation actions.

*Deliverable*: Exposure schedule, accounting memo, and final report.

**Suggested evaluation rubric**

| Dimension | Weight |
| --- | --- |
| Governance, privacy, and privilege planning | 15% |
| Data acquisition and validation integrity | 15% |
| Analytical design, correctness, and reproducibility | 25% |
| Scoring, triage, and statistical reasoning | 15% |
| Quantification accuracy and de-duplication | 15% |
| Reporting quality and remediation recommendations | 15% |

**Conclusion**

A P2P forensic data analytics project is a governed, reproducible pipeline from a chartered question to a corroborated finding and a fixed control. Its disciplines are reconciling data before analyzing it, combining test families so overlapping evidence raises priority, managing precision with tiers, scoring, and sampling, and de-duplicating exposure so the numbers hold up. It also requires a clear boundary where analytics hands over to a counsel-directed investigation when predication is met. Statistical thresholds, scoring weights, legal requirements, and accounting treatments vary by organization and jurisdiction and change over time. Confirm them with counsel, auditors, and current authoritative sources before applying them to a live engagement.

**Related Topics**

- Vendor master data governance and onboarding due diligence
- Duplicate payment recovery audit and vendor statement reconciliation
- Bid rigging detection and procurement collusion screens
- Business email compromise and payment fraud response
- Journal entry testing and accounts payable cutoff analysis
- Process mining and continuous controls monitoring
- Anti-bribery and third-party risk analytics (FCPA, UK Bribery Act)
- Segregation of duties analysis and ERP access governance
- Statistical sampling and Benford's Law in audit and forensic practice
- Full cycle fraud investigation from allegation to report