## Vendor, Payroll, and Expense Analytics


### Introduction and Purpose

Most cash leaves an organization through three channels: payments to suppliers (procure-to-pay), payments to people (payroll), and reimbursements or card spending by people (travel and expense). Each channel has its own master data, approval path, and fraud schemes. Forensic data analytics tests all three over the full population of records. It looks for fictitious payees, conflicts of interest, inflated or invented claims, and circumvention of controls.

| Domain | Money flow | Typical schemes | Core analytic lens |
| --- | --- | --- | --- |
| Vendor | Purchase requisition, purchase order, receipt, invoice, payment | Shell companies, kickbacks, bid rigging, duplicate billing, bank-detail redirection, pass-through markups | Master-data linkage, invoice behavior, price and concentration screens |
| Payroll | Hire, time capture, pay calculation, bank file | Ghost employees, pay after termination, falsified hours, rate manipulation, commission abuse | HR-to-payroll reconciliation, shared attributes, peer comparison |
| Expense | Claim or card transaction, approval, reimbursement | Fictitious, inflated, duplicated, or personal expenses, receipt-limit avoidance, gift-card purchases | Threshold bunching, duplicates, timing, approver behavior |

**Key Points**

- Analytics produce ranked exceptions and leads, not conclusions about intent. Corroboration with source documents, third parties, and inquiry is required before any finding.
- The three domains share one risk: a payee who should not exist, or who should not be paid. The strongest signals often come from linking master data across domains, for example a vendor bank account that equals an employee bank account.
- Each test should trace to a stated fraud or error hypothesis, such as "a fictitious vendor would be created and paid within weeks, without a purchase order, in amounts just under an approval limit."
- Data completeness must be proven before any exception is trusted.

### Professional Context and Standards

- **Occupational fraud classification (ACFE).** The taxonomy of asset misappropriation (fraudulent disbursements such as billing, payroll, expense reimbursement, and check or payment tampering), corruption (conflicts of interest, bribery, kickbacks), and financial statement fraud supplies the scheme library for test design. Frequency and median-loss statistics change with each edition of the ACFE occupational fraud study, so cite the current edition.
- **Auditing standards (PCAOB AS 2401, AICPA AU-C 240, ISA 240).** They require auditors to assess fraud risks and respond with procedures that address management override. Disbursement and payroll fraud risks are commonly evaluated within those responses. Paragraph numbering and requirements differ by standard and version, so confirm against the current text.
- **Internal control frameworks (COSO) and SOX Section 404.** Vendor onboarding, payment approval, payroll master-file changes, and expense review are common key controls. Analytics can test whether those controls operated.
- **Anti-corruption regimes.** The US Foreign Corrupt Practices Act (accounting provisions covering books and records and internal controls), the UK Bribery Act 2010, and the UK failure-to-prevent-fraud offence under the Economic Crime and Corporate Transparency Act 2023 make third-party payments, gifts, and entertainment compliance-relevant. Applicability depends on jurisdiction and facts, and this is not legal advice.
- **Sanctions and trade controls.** Screening payees against government sanctions lists (for example, the US OFAC Specially Designated Nationals list) is a vendor-onboarding and payment-time control.
- **Privacy and employment law.** Payroll, bank, and identity data are personal data in many jurisdictions (for example under the GDPR), and monitoring employees can trigger consultation or notice duties. Confirm the lawful basis with counsel before running person-level analytics.

### Scheme Taxonomy and Test Mapping

| Scheme | What the data shows | Primary tests |
| --- | --- | --- |
| Shell-company billing | New vendor, shared bank or address with an employee, no tax ID, no purchase orders, consecutive invoice numbers, amounts just under limits | Employee-vendor match, vendor lifecycle, invoice sequence, near-limit |
| Pass-through or inflated markup | Vendor price above peer median for identical items, single approver | Price variance, concentration, approver link |
| Kickback or overbilling | Price premium plus single-source awards and approver-vendor concentration | Price variance, concentration, bid screens |
| Bid rigging | Bids with very low dispersion, rotating winners, repeated bidder sets | Bid coefficient of variation, win-share rotation |
| Duplicate billing or pay-and-return | Same vendor and amount under altered invoice numbers, vendor refunds to third parties | Duplicate payment testing, vendor credit and refund tests |
| Bank-detail redirection (impersonation) | Vendor bank change followed quickly by payment, change not verified by call-back | Bank-change-then-pay test |
| Split purchases | Same vendor, several invoices just under a bid or approval limit | Split-invoice test, threshold bunching |
| Ghost employee | Shared bank account, no leave or system activity, no withholding, invalid identifiers | Shared attributes, activity gap, identifier validity |
| Pay after termination | Pay dates later than termination date | Termination-date test, headcount reconciliation |
| Falsified hours or overtime | Overtime far above peers, implausible hours, one supervisor approving all | Peer outliers, plausibility limits, approver concentration |
| Pay-rate manipulation | Retroactive or off-cycle rate changes, changes by non-HR users | Master-change audit trail |
| Fictitious or inflated expenses | Missing receipts, round amounts, weekend spending, duplicates across claimants | Receipt-limit band, whole-dollar, weekend, duplicate tests |
| Personal spending on cards | Restricted merchant categories, gift cards, cash advances | Merchant restriction list, card analytics |
| Improper third-party payments | Vague "consulting" payments, offshore accounts, round amounts, gifts to officials | Jurisdiction mismatch, text analytics, entertainment tests |

### Data Sources and Preparation

| Data set | Key fields | Used for |
| --- | --- | --- |
| Vendor master and change log | Vendor ID, legal name, address, phone, email, tax ID, bank account, created date and user, change history | Linkage, lifecycle, bank-change tests |
| Purchase orders and receipts | PO number and date, receipt date, quantities, prices | Sequence, three-way match, price analytics |
| Vendor invoices and payments | Invoice number and date, amount, approver, payment date and method | Duplicate, split, near-limit, concentration |
| Employee master and change log | Employee ID, name, address, bank account, hire and termination dates, grade, manager | Ghost-employee, conflict, reconciliation tests |
| Payroll register and bank file | Gross, deductions, net, pay date, off-cycle flag | Reconciliation, peer outliers |
| Time, leave, and access logs | Hours, leave dates, badge and system logins | Activity gap, overtime tests |
| Expense reports and card transactions | Claim lines, merchant, amount, receipt flag, approval timestamps | Expense tests |
| Reference data | Policies and limits, restricted merchant list, sanctions lists, holiday calendar | Thresholds and screening |

**Typical ERP sources.** Table and field names vary by product, version, and configuration, so verify them against the system's data dictionary.

| Concept | SAP (typical) | Oracle EBS (typical) |
| --- | --- | --- |
| Vendor general and company-level data | `LFA1`, `LFB1` | `AP_SUPPLIERS`, `AP_SUPPLIER_SITES_ALL` |
| Vendor bank details | `LFBK` | `IBY_EXT_BANK_ACCOUNTS` (linked through payment-instrument tables) |
| Master-data change history | `CDHDR`, `CDPOS` | Audit tables if enabled, or custom auditing |
| Purchase orders | `EKKO`, `EKPO` | `PO_HEADERS_ALL`, `PO_LINES_ALL` |
| Vendor invoices | `RBKP`, `RSEG`, `BSIK`, `BSAK` | `AP_INVOICES_ALL`, `AP_INVOICE_LINES_ALL` |
| Payments | `PAYR`, `REGUH`, `REGUP` | `AP_CHECKS_ALL` |
| Employee master and pay | Infotypes `PA0001`, `PA0002`, `PA0008`, `PA0009`, payroll results clusters | `PER_ALL_PEOPLE_F`, `PER_ALL_ASSIGNMENTS_F` |
| Expense reports | Travel-management tables or a connected expense platform | `AP_EXPENSE_REPORT_HEADERS_ALL`, `AP_EXPENSE_REPORT_LINES_ALL` |

**Completeness and integrity steps**

1. Obtain independent control totals: accounts payable subledger to general ledger, payroll register to the labor-expense ledger and the bank payment file, expense report totals to card issuer statements.
2. Reconcile record counts, amount totals, and date ranges between the extract and the source system.
3. Record a cryptographic hash (for example SHA-256) of each received file, keep originals read-only, and log who extracted what, when, and how.
4. Profile fields for null rates, data types, ranges, and distinct counts.
5. Keep original values next to normalized values so every exception can be traced.

**Protecting sensitive identifiers.** Bank accounts and national identifiers should be tokenized for analysis, with a keyed hash (for example HMAC-SHA-256 with a secret held by the investigation team). A plain unkeyed hash of a low-entropy value such as a nine-digit identifier can be reversed by brute force. Restrict the raw values and the key to named investigators.

#### Sample Data Used in the Examples

Amounts are in USD. Employee IDs use a separate range for each domain only to keep the samples self-contained. Illustrative policies: invoices of $10,000 or more require a second approver, purchases of $25,000 or more require competitive bids, and expense lines of $75 or more require a receipt. 31 March 2026 is a Tuesday and 7 and 14 March 2026 are Saturdays.

**`vendor_master`** (bank values are keyed hashes, addresses are shown after normalization)

| vendor_id | vendor_name | address_norm | bank_hash | tax_id | created_date | created_by |
| --- | --- | --- | --- | --- | --- | --- |
| V101 | Northwind Supplies LLC | 410 HARBOR ST DAYTON OH | d84f | 31-4455667 | 2019-05-14 | U210 |
| V310 | Brightline Consulting | 2200 ELM AVE COLUMBUS OH | 9f03 | NULL | 2026-01-08 | U214 |
| V311 | Brightline Advisory Group | 2200 ELM AVE COLUMBUS OH | 9f03 | NULL | 2026-01-12 | U214 |
| V420 | Summit Logistics | PO BOX 771 TOLEDO OH | e5a8 | 55-4443332 | 2026-02-20 | U214 |
| V555 | Keystone Maintenance | 17 QUARRY LN ERIE PA | 2c6a | 25-7778889 | 2022-09-01 | U210 |

**`vendor_bank_changes`**

| change_id | vendor_id | old_hash | new_hash | changed_at | changed_by | callback_verified |
| --- | --- | --- | --- | --- | --- | --- |
| C01 | V101 | b7e2 | d84f | 2026-03-05 | U214 | FALSE |

**`ap_invoices`**

| inv_id | vendor_id | invoice_no | invoice_date | amount | po_no | approver |
| --- | --- | --- | --- | --- | --- | --- |
| 9001 | V310 | 101 | 2026-02-02 | 9,850.00 | NULL | E5001 |
| 9002 | V310 | 102 | 2026-03-04 | 9,900.00 | NULL | E5001 |
| 9003 | V310 | 103 | 2026-04-03 | 9,750.00 | NULL | E5001 |
| 9004 | V311 | 14 | 2026-03-18 | 9,950.00 | NULL | E5001 |
| 9005 | V101 | 55120 | 2026-03-06 | 4,310.22 | PO-7781 | E5002 |
| 9006 | V555 | 8841 | 2026-03-11 | 12,480.00 | PO-7790 | E5002 |
| 9007 | V420 | 3001 | 2026-03-20 | 24,900.00 | PO-7802 | E5002 |
| 9008 | V420 | 3002 | 2026-03-27 | 24,900.00 | PO-7803 | E5002 |

**`payments`** (excerpt)

| pay_id | inv_id | vendor_id | pay_date | amount |
| --- | --- | --- | --- | --- |
| P3005 | 9005 | V101 | 2026-03-10 | 4,310.22 |

**`employee_master`** (excerpt)

| emp_id | emp_name | department | hire_date | term_date | bank_hash | address_norm |
| --- | --- | --- | --- | --- | --- | --- |
| E5001 | Dana Whitfield | Procurement | 2021-02-15 | NULL | 9f03 | 2200 ELM AVE COLUMBUS OH |
| E6001 | Marcus Hale | Operations | 2018-04-02 | NULL | 3a77 | 9 MAPLE DR DAYTON OH |
| E6002 | Priya Nair | Operations | 2020-08-17 | NULL | 3a77 | 9 MAPLE DR DAYTON OH |
| E6003 | Leon Ortiz | Operations | 2021-06-14 | 2025-11-30 | 71bc | 61 RIDGE RD XENIA OH |

**`payroll_register`** (excerpt for the 2026-03-27 run, grade G5; the same employees received the same gross pay on 2026-01-30 and 2026-02-27)

| emp_id | emp_name | grade | gross_pay | bank_hash |
| --- | --- | --- | --- | --- |
| E6001 | Marcus Hale | G5 | 3,200.00 | 3a77 |
| E6002 | Priya Nair | G5 | 3,200.00 | 3a77 |
| E6003 | Leon Ortiz | G5 | 4,100.00 | 71bc |
| E6004 | Tina Brooks | G5 | 2,950.00 | 0d2e |
| E6005 | Omar Reyes | G5 | 3,075.00 | 5c19 |

Three more G5 employees (E6007 at 3,100, E6008 at 3,150, E6009 at 3,050) complete the eight-person peer group used later. Assume the badge and leave logs show activity for every employee in the extract except E6003 since 2025-12-27.

**`expense_lines`**

| line_id | claim_id | emp_id | txn_date | category | merchant | amount | receipt |
| --- | --- | --- | --- | --- | --- | --- | --- |
| L01 | C100 | E7001 | 2026-03-02 | Meals | Harbor Grill | 74.50 | N |
| L02 | C100 | E7001 | 2026-03-02 | Meals | Harbor Grill | 74.80 | N |
| L03 | C100 | E7001 | 2026-03-03 | Meals | Harbor Grill | 74.90 | N |
| L04 | C101 | E7002 | 2026-03-04 | Meals | Lakeside Bistro | 86.40 | Y |
| L05 | C102 | E7004 | 2026-03-04 | Meals | Lakeside Bistro | 86.40 | Y |
| L06 | C103 | E7003 | 2026-03-07 | Entertainment | Skyline Lounge | 480.00 | Y |
| L07 | C103 | E7003 | 2026-03-14 | Gifts | Gift Card Depot | 500.00 | Y |
| L08 | C104 | E7005 | 2026-03-10 | Travel | Metro Rail | 23.15 | Y |
| L09 | C104 | E7005 | 2026-03-11 | Meals | Corner Cafe | 18.75 | N |

**`expense_claims`**

| claim_id | emp_id | submitted_at | approved_at | approver |
| --- | --- | --- | --- | --- |
| C100 | E7001 | 2026-03-05 09:15:00 | 2026-03-05 09:15:22 | E7010 |
| C101 | E7002 | 2026-03-06 11:00:00 | 2026-03-06 16:42:10 | E7010 |
| C102 | E7004 | 2026-03-06 14:30:00 | 2026-03-09 08:05:00 | E7010 |
| C103 | E7003 | 2026-03-16 08:50:00 | 2026-03-16 08:50:31 | E7010 |
| C104 | E7005 | 2026-03-12 10:00:00 | 2026-03-12 13:15:00 | E7010 |

### Analytical Workflow

```mermaid
flowchart TD
    A["Fraud scheme hypotheses: shell vendor, ghost employee, expense abuse"] --> B["Acquire data and reconcile to control totals"]
    B --> C["Normalize names, addresses, bank accounts, identifiers"]
    C --> D["Master-data tests"]
    C --> E["Transaction tests"]
    C --> F["Cross-domain link analysis"]
    D --> G["Entity-level risk score"]
    E --> G
    F --> G
    G --> H["Rank by score and financial exposure"]
    H --> I["Corroborate: documents, bank records, third-party confirmation, inquiry"]
    I --> J{"Legitimate explanation?"}
    J -- Yes --> K["Document, close, and tune rules"]
    J -- No --> L["Escalate under policy, expand scope, preserve evidence"]
    L --> A
```

### Shared Analytical Techniques

#### Normalization and Entity Resolution

Entity resolution decides whether two records describe the same real-world person, company, or place. Normalize before comparing:

- Names: uppercase, strip punctuation, remove legal suffixes (`LLC`, `INC`, `LTD`), and tokenize.
- Addresses: standardize street suffixes (`AVENUE` to `AVE`) and remove unit designators so that building-level matches surface.
- Phones and emails: digits only, lowercase, and the email domain kept as a separate feature.
- Bank accounts and tax IDs: strip separators and leading or trailing spaces, then apply the keyed hash.

**Example**

```python
import re

LEGAL  = {"LLC", "INC", "LTD", "CORP", "CO", "LIMITED"}
SUFFIX = {"AVENUE": "AVE", "STREET": "ST", "ROAD": "RD", "LANE": "LN"}

def name_tokens(s):
    s = re.sub(r"[^\w\s]", " ", s.upper())
    return {t for t in s.split() if t not in LEGAL}

def norm_addr(s):
    s = re.sub(r"\b(?:APT|UNIT|STE|SUITE)\s+\w+\b", " ", s.upper())
    s = re.sub(r"[^\w\s]", " ", s)
    return " ".join(SUFFIX.get(t, t) for t in s.split())

print(norm_addr("2200 Elm Avenue, Apt 4B, Columbus OH"))
print(norm_addr("2200 ELM AVE UNIT 4B COLUMBUS OH"))
a, b = name_tokens("Brightline Consulting"), name_tokens("Brightline Advisory Group")
print(round(len(a & b) / len(a | b), 2))      # Jaccard similarity of name tokens
```

**Output**



```
2200 ELM AVE COLUMBUS OH
2200 ELM AVE COLUMBUS OH
0.25
```

Two differently formatted addresses collapse to the same key. The name-token similarity is only 0.25, so name matching alone would miss this pair, while the shared address (and, in the sample data, the shared bank hash) links them. Entity resolution should therefore combine evidence from several attributes.

The token Jaccard similarity is:

$$J(A,B)=\frac{|A\cap B|}{|A\cup B|}$$

For fuzzy matching of single strings, edit-distance and Jaro-Winkler similarity are standard, with $JW=J+\ell p(1-J)$, where $J$ is the Jaro similarity, $\ell$ is the common prefix length (capped at 4), and $p$ is commonly 0.1. To scale beyond small populations, use blocking (compare only records that share a key such as postal code or a name prefix), because all-pairs comparison grows as $O(n^2)$.

**Combining attribute evidence.** The Fellegi-Sunter model scores a candidate pair by summing log-likelihood weights across fields:

$$w=\sum_{k\in\text{agree}}\log_2\frac{m_k}{u_k}+\sum_{k\in\text{disagree}}\log_2\frac{1-m_k}{1-u_k}$$

Here $m_k$ is the probability that field $k$ agrees when the records truly match, and $u_k$ is the probability that it agrees by chance for non-matches. With illustrative parameters, the bank account agreeing ($m=0.9$, $u=0.0001$) contributes $\log_2 9000\approx 13.1$. The address agreeing ($m=0.8$, $u=0.001$) contributes $\log_2 800\approx 9.6$. The names disagreeing ($m=0.4$, $u=0.01$) contributes $\log_2(0.6/0.99)\approx -0.7$. The total is about 22.1, a strong match despite dissimilar names. Rare-value agreement (a bank account) carries far more weight than common-value agreement (a city name).

#### Link Analysis

Link analysis treats entities (vendors, employees, claimants) and attributes (bank accounts, addresses, phones, emails, tax IDs) as a graph. An entity connects to an attribute value it holds. Connected components and attributes shared by several entities expose hidden relationships.

(svg_diagram) The diagram below shows the sample data as a graph.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" font-family="sans-serif">
<title>Shared-Attribute Link Analysis (svg_diagram)</title>
<rect x="0" y="0" width="780" height="400" rx="8" fill="#ffffff" stroke="#cccccc" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#222222">Shared-Attribute Link Analysis (svg_diagram)</text>
<text x="20" y="48" font-size="12" fill="#555555">Two vendors and one employee linked through a shared bank account and a shared normalized address</text>
<line x1="130" y1="145" x2="240" y2="250" stroke="#c62828" stroke-width="2" />
<line x1="390" y1="145" x2="240" y2="250" stroke="#c62828" stroke-width="2" />
<line x1="650" y1="145" x2="240" y2="250" stroke="#c62828" stroke-width="2" />
<line x1="130" y1="145" x2="555" y2="250" stroke="#e07b00" stroke-width="2" stroke-dasharray="6 4" />
<line x1="390" y1="145" x2="555" y2="250" stroke="#e07b00" stroke-width="2" stroke-dasharray="6 4" />
<line x1="650" y1="145" x2="555" y2="250" stroke="#e07b00" stroke-width="2" stroke-dasharray="6 4" />
<rect x="30" y="75" width="200" height="70" rx="6" fill="#e3f0fd" stroke="#1565c0" stroke-width="1.5" />
<text x="130" y="97" font-size="13" font-weight="bold" text-anchor="middle" fill="#222222">Vendor V310</text>
<text x="130" y="115" font-size="12" text-anchor="middle" fill="#222222">Brightline Consulting</text>
<text x="130" y="133" font-size="11" text-anchor="middle" fill="#555555">created 2026-01-08</text>
<rect x="290" y="75" width="200" height="70" rx="6" fill="#fff4d6" stroke="#b26a00" stroke-width="1.5" />
<text x="390" y="97" font-size="13" font-weight="bold" text-anchor="middle" fill="#222222">Employee E5001</text>
<text x="390" y="115" font-size="12" text-anchor="middle" fill="#222222">Dana Whitfield</text>
<text x="390" y="133" font-size="11" text-anchor="middle" fill="#555555">Procurement</text>
<rect x="550" y="75" width="200" height="70" rx="6" fill="#e3f0fd" stroke="#1565c0" stroke-width="1.5" />
<text x="650" y="97" font-size="13" font-weight="bold" text-anchor="middle" fill="#222222">Vendor V311</text>
<text x="650" y="115" font-size="12" text-anchor="middle" fill="#222222">Brightline Advisory Group</text>
<text x="650" y="133" font-size="11" text-anchor="middle" fill="#555555">created 2026-01-12</text>
<rect x="130" y="250" width="220" height="64" rx="6" fill="#eeeeee" stroke="#555555" stroke-width="1.5" />
<text x="240" y="276" font-size="12" text-anchor="middle" fill="#555555">Bank account hash</text>
<text x="240" y="297" font-size="14" font-weight="bold" text-anchor="middle" fill="#222222">9f03</text>
<rect x="440" y="250" width="230" height="64" rx="6" fill="#eeeeee" stroke="#555555" stroke-width="1.5" />
<text x="555" y="276" font-size="12" text-anchor="middle" fill="#555555">Normalized address</text>
<text x="555" y="297" font-size="13" font-weight="bold" text-anchor="middle" fill="#222222">2200 ELM AVE COLUMBUS OH</text>
<text x="20" y="338" font-size="11" fill="#222222">One connected component: 3 entities, 2 shared attributes, 6 links.</text>
<text x="20" y="355" font-size="11" fill="#555555">Verify against conflict-of-interest disclosures and vendor onboarding records before drawing conclusions.</text>
<line x1="20" y1="380" x2="52" y2="380" stroke="#c62828" stroke-width="2" />
<text x="60" y="384" font-size="12" fill="#222222">Same bank account hash</text>
<line x1="250" y1="380" x2="282" y2="380" stroke="#e07b00" stroke-width="2" stroke-dasharray="6 4" />
<text x="290" y="384" font-size="12" fill="#222222">Same normalized address</text>
</svg>

Practical rules for link analysis:

- Separate high-weight attributes (bank account, tax ID, phone, personal email) from low-weight ones (city, common surname).
- Maintain an allowlist of expected hubs, such as payment processors, factoring companies, shared-service centers, registered-agent addresses, and PO box addresses, so legitimate hubs do not flood results.
- Compute connected components, then rank components by the combination of entity types they contain. A component that mixes a vendor and an employee outranks one that mixes two vendors.

#### Robust Statistics for Peer Comparison

Financial amounts are right-skewed and heavy-tailed, and the mean and standard deviation are distorted by the outliers being sought (a masking effect). The classical z-score is

$$z_i=\frac{x_i-\bar{x}}{s}$$

For a group of $n$ values, the largest attainable sample $|z|$ is bounded:

$$|z|_{\max}=\frac{n-1}{\sqrt{n}}$$

For $n=8$ this is about 2.47, so no value in a group of eight can exceed a cutoff of 3. The **modified z-score** (a Median Absolute Deviation method) avoids both problems:

$$M_i=\frac{0.6745\,(x_i-\tilde{x})}{\text{MAD}},\qquad \text{MAD}=\text{median}\left(|x_i-\tilde{x}|\right)$$

where $\tilde{x}$ is the median. A common cutoff is $|M_i|>3.5$. Compute statistics within peer groups (job grade, department, vendor category, cost center) and consider a logarithmic transformation for amounts spanning several orders of magnitude.

#### Threshold Bunching

Fraudulent or avoidant items often sit just under a limit $L$ (approval, receipt, or bid threshold). Compare counts just below and just above the limit:

$$B=\frac{N_{[0.95L,\;L)}}{N_{[L,\;1.05L)}}$$

With a smooth amount distribution, $B$ should be close to the historical or peer baseline, and amounts typically decline with size, so a baseline above 1 is normal. A hypothetical population with 40 invoices in $9,500 to $9,999.99 and 12 invoices in $10,000 to $10,499.99 gives $B=3.33$, which is far above a baseline near 1.3 and worth review. Always compare against the entity's own prior periods and its peers, and examine who approved the bunched items.

### Vendor Analytics

#### Vendor Test Catalog

| ID | Test | Logic | Risk addressed |
| --- | --- | --- | --- |
| VEN-01 | Shared attributes across vendors | Same bank account, tax ID, address, phone, or email under several vendor IDs | Duplicate master records, fictitious vendors |
| VEN-02 | Employee-vendor match | Vendor attribute equals an employee attribute | Conflict of interest, shell company |
| VEN-03 | Vendor lifecycle | Short time from creation to first invoice or payment, created and paid by the same group of users | Fast-tracked fictitious vendor |
| VEN-04 | Master-data quality | Missing or malformed tax ID, PO box or mail-drop address, free-mail domain, residential address | Weak vetting |
| VEN-05 | Sequential invoice numbers | Vendor invoice numbers advance by about one at a slow, regular pace | Vendor with one customer (shell indicator) |
| VEN-06 | Invoices without a purchase order | Invoice with no PO, PO dated after the invoice, invoice before receipt | Bypass of the three-way match (comparing PO, receipt, and invoice before payment) |
| VEN-07 | Threshold bunching and splitting | Amounts just under approval or bid limits, several invoices combining over a limit | Control avoidance |
| VEN-08 | Duplicate payments | Exact and fuzzy repeats by vendor, invoice number, and amount | Error, double billing, pay-and-return |
| VEN-09 | Bank-change-then-pay | Bank details changed shortly before a payment without verified call-back | Impersonation and diversion fraud |
| VEN-10 | Concentration | One approver or buyer directing a high share of spend to one vendor entity | Kickbacks, favoritism |
| VEN-11 | Price variance | Unit price above the peer median for identical items | Overbilling, kickbacks |
| VEN-12 | Bid screens | Low bid dispersion, rotating winners, fixed bidder sets | Bid rigging |
| VEN-13 | Dormant and reactivated vendors | Vendor inactive for a long period, then reactivated and paid | Misuse of stale master records |
| VEN-14 | Jurisdiction and sanctions | Bank country differs from vendor country, high-risk jurisdiction, sanctions-list hits | Sanctions and anti-corruption exposure |
| VEN-15 | Vendor credits and refunds | Credit balances, overpayments, refund checks payable to a different payee | Pay-and-return, refund diversion |

#### Master-Data Linkage and Lifecycle (VEN-01 to VEN-04)

**Example**

Shared bank account across vendor IDs:

```sql
-- PostgreSQL syntax; dialect differs across database systems
SELECT bank_hash,
       COUNT(DISTINCT vendor_id)       AS vendor_count,
       ARRAY_AGG(vendor_id ORDER BY vendor_id) AS vendor_ids
FROM vendor_master
GROUP BY bank_hash
HAVING COUNT(DISTINCT vendor_id) > 1;
```

**Output**



```
bank_hash | vendor_count | vendor_ids
9f03      | 2            | {V310,V311}
```

Employee-vendor match on bank account or normalized address:

```sql
SELECT v.vendor_id, v.vendor_name, e.emp_id, e.emp_name, e.department,
       (v.bank_hash    = e.bank_hash)    AS bank_match,
       (v.address_norm = e.address_norm) AS address_match
FROM vendor_master v
JOIN employee_master e
  ON v.bank_hash = e.bank_hash OR v.address_norm = e.address_norm;
```

**Output**



```
vendor_id | vendor_name               | emp_id | emp_name       | department  | bank_match | address_match
V310      | Brightline Consulting     | E5001  | Dana Whitfield | Procurement | t          | t
V311      | Brightline Advisory Group | E5001  | Dana Whitfield | Procurement | t          | t
```

For large tables, replace the `OR` join with a `UNION` of two equality joins, because an `OR` condition often prevents efficient join strategies. The same employee also approved all four invoices of these two vendors in the sample, which is a segregation-of-duties problem on top of the conflict.

Vendor creation to first invoice:

```sql
SELECT v.vendor_id, v.vendor_name, v.created_date,
       MIN(i.invoice_date)                         AS first_invoice,
       MIN(i.invoice_date) - v.created_date        AS days_to_first_invoice
FROM vendor_master v
JOIN ap_invoices i USING (vendor_id)
WHERE v.created_date >= DATE '2026-01-01'
GROUP BY v.vendor_id, v.vendor_name, v.created_date
HAVING MIN(i.invoice_date) - v.created_date <= 30
ORDER BY days_to_first_invoice;
```

**Output**



```
vendor_id | vendor_name           | created_date | first_invoice | days_to_first_invoice
V310      | Brightline Consulting | 2026-01-08   | 2026-02-02    | 25
V420      | Summit Logistics      | 2026-02-20   | 2026-03-20    | 28
```

V311 is excluded because its first invoice arrived 65 days after creation. All three 2026 vendors (V310, V311, V420) were created by user U214, so vendor-creation concentration by user is another test worth running. A vendor invoiced soon after creation is not suspicious by itself, since urgent purchases occur, so treat this test as a ranking factor.

**Master-data quality checks**

- Tax ID missing, wrong length, or failing format validation (for example `NN-NNNNNNN` for a US EIN). Where available, use government tax-ID matching services.
- Address is a PO box, mail-drop, virtual office, or residence.
- Same address or phone shared with an employee, or an email on a free-mail domain for a business supplier.
- Vendor name resembles an established supplier, or contains an employee's surname.
- Vendor with no phone, no website, or no registry record. Check the company registry and, where available, the beneficial-ownership register.

#### Invoice and Payment Behavior (VEN-05 to VEN-10)

**Sequential invoice numbers (VEN-05).** A legitimate supplier with many customers issues invoice numbers that climb quickly. A vendor whose numbers advance by about one, at a slow regular pace, may have a single customer: the victim organization. The implied issuance rate is

$$r=\frac{s_{\text{last}}-s_{\text{first}}}{t_{\text{last}}-t_{\text{first}}}$$

where $s$ is the numeric invoice sequence and $t$ is the invoice date in days.

**Example**

```sql
WITH steps AS (
  SELECT vendor_id, invoice_no::int AS seq, invoice_date,
         invoice_no::int - LAG(invoice_no::int) OVER w AS seq_step,
         invoice_date    - LAG(invoice_date)    OVER w AS day_step
  FROM ap_invoices
  WHERE invoice_no ~ '^[0-9]+$'
  WINDOW w AS (PARTITION BY vendor_id ORDER BY invoice_date)
)
SELECT vendor_id,
       COUNT(*)                        AS n_invoices,
       ROUND(AVG(seq_step), 2)         AS avg_seq_step,
       ROUND(AVG(day_step), 1)         AS avg_day_step,
       ROUND((MAX(seq) - MIN(seq))::numeric
             / NULLIF(MAX(invoice_date) - MIN(invoice_date), 0), 4) AS invoices_per_day
FROM steps
GROUP BY vendor_id
HAVING COUNT(*) >= 3 AND AVG(seq_step) <= 1.5;
```

**Output**



```
vendor_id | n_invoices | avg_seq_step | avg_day_step | invoices_per_day
V310      | 3          | 1.00         | 30.0         | 0.0333
```

V310 issued invoices 101, 102, and 103 exactly 30 days apart, an implied rate of about one invoice per month across all of its customers. The minimum of three invoices keeps the sample small, and a production test would normally require more invoices. New small suppliers also trip this test, so verify existence (registry check, site visit, ownership review) before concluding anything.

**Threshold bunching and split purchases (VEN-07)**

```sql
SELECT approver, COUNT(*) AS near_limit, SUM(amount) AS total
FROM ap_invoices
WHERE amount >= 0.95 * 10000 AND amount < 10000
GROUP BY approver;
```

**Output**



```
approver | near_limit | total
E5001    | 4          | 39450.00
```

All four invoices approved by E5001 fall in the band $9,500 to $9,999.99 just under the second-approver limit. Split purchases combine several invoices over a limit:

```sql
SELECT a.vendor_id, a.invoice_no AS inv_a, b.invoice_no AS inv_b,
       a.amount AS amt_a, b.amount AS amt_b,
       a.amount + b.amount AS combined,
       b.invoice_date - a.invoice_date AS days_apart
FROM ap_invoices a
JOIN ap_invoices b
  ON  a.vendor_id = b.vendor_id
  AND a.inv_id    < b.inv_id
  AND b.invoice_date - a.invoice_date BETWEEN 0 AND 30
WHERE a.amount < 25000 AND b.amount < 25000
  AND a.amount + b.amount >= 25000;
```

**Output**



```
vendor_id | inv_a | inv_b | amt_a    | amt_b    | combined | days_apart
V420      | 3001  | 3002  | 24900.00 | 24900.00 | 49800.00 | 7
```

Two invoices of $24,900 from one vendor, seven days apart under separate purchase orders, together exceed the $25,000 competitive-bid requirement. This pair is also a same-vendor, same-amount, different-invoice-number match, which is the core pattern of **duplicate payment testing** (grouping payments by vendor, invoice number, and amount, with fuzzy variants, to find repeated payments). A legitimate recurring charge, such as a monthly service, can produce the same pattern, so check contracts and purchase orders.

**Invoices without a purchase order (VEN-06)**

```sql
SELECT vendor_id, COUNT(*) AS invoices_without_po, SUM(amount) AS total
FROM ap_invoices
WHERE po_no IS NULL
GROUP BY vendor_id
ORDER BY total DESC;
```

**Output**



```
vendor_id | invoices_without_po | total
V310      | 3                   | 29500.00
V311      | 1                   | 9950.00
```

Additional procure-to-pay sequence tests:

| Expected order | Violation | What it can imply |
| --- | --- | --- |
| Requisition, then PO | PO dated after the invoice | After-the-fact approval |
| PO, then goods receipt, then invoice | Invoice before receipt, or no receipt at all | Billing for goods or services not delivered |
| Invoice, then approval, then payment | Payment before approval | Override of approval controls |
| Vendor creation, then first PO | Vendor created and paid within days | Fast-tracked fictitious vendor |
| Vendor creator is not the approver or payer | Same user creates vendors and approves or releases payments | Segregation-of-duties breach |

**Bank-change-then-pay (VEN-09).** Business email compromise and insider diversion both appear as a change to a vendor's bank details followed by a payment to the new account. A call-back to a contact number obtained independently of the change request is the standard verification.

```sql
SELECT c.vendor_id, c.changed_at::date AS change_date, c.changed_by,
       c.callback_verified, p.pay_id, p.pay_date, p.amount,
       p.pay_date - c.changed_at::date  AS days_after_change
FROM vendor_bank_changes c
JOIN payments p
  ON p.vendor_id = c.vendor_id AND p.pay_date >= c.changed_at::date
WHERE p.pay_date - c.changed_at::date <= 14
  AND c.callback_verified = FALSE;
```

**Output**



```
vendor_id | change_date | changed_by | callback_verified | pay_id | pay_date   | amount  | days_after_change
V101      | 2026-03-05  | U214       | f                 | P3005  | 2026-03-10 | 4310.22 | 5
```

Related checks: bank changes made by users outside the normal master-data team, changes reversed after a payment, and a new account in a different country from the vendor's address.

**Concentration (VEN-10).** The Herfindahl-Hirschman Index (HHI) measures concentration, here of one approver's or buyer's spend across vendors:

$$HHI=\sum_{i=1}^{N}s_i^2,\qquad s_i=\frac{\text{spend}_i}{\sum_j \text{spend}_j}$$

It ranges from near 0 (many equal vendors) to 1 (one vendor). In the sample, E5001's approved spend is split between V310 ($29,500, share 0.748) and V311 ($9,950, share 0.252), giving $HHI\approx 0.62$. After entity resolution merges V310 and V311 (shared bank account and address), E5001's spend sits entirely with one entity and $HHI=1.00$. Always resolve entities before computing concentration, and compare against peer buyers in the same category, because some categories legitimately have a single qualified supplier.

#### Price, Kickback, and Bid-Rigging Screens (VEN-11, VEN-12)

**Price variance.** For identical items (same SKU or normalized description), compare each vendor's unit price with the peer median $\tilde{p}$:

$$PVI_v=\frac{p_v-\tilde{p}}{\tilde{p}}$$

A persistent premium paid to one vendor, especially one that a single buyer or approver steers work to, is the classic kickback or overbilling signal. Contract prices, volume tiers, delivery terms, and specification differences are the main legitimate explanations.

**Bid screens.** Competitive bids in a healthy auction tend to be dispersed. The coefficient of variation of the bids in a tender is

$$CV=\frac{s}{\bar{b}}$$

For example, four bids of $100,000, $100,500, $101,000, and $101,200 have a mean of $100,675 and a sample standard deviation of about $537.7, so $CV\approx 0.53\%$. A very low CV relative to comparable tenders can indicate coordinated bids, although tightly specified commodity purchases also produce close bids [Inference: any fixed cutoff must be calibrated to the market and procurement category]. The screening literature uses several related statistics (for example a relative distance between the lowest two bids, defined differently by different authors), so define the formula in the working papers.

| Screen | Pattern | Caution |
| --- | --- | --- |
| Low bid dispersion | CV far below comparable tenders | Standardized goods |
| Rotating winners | Each bidder wins its "turn" across tenders | Regional specialization |
| Fixed bidder sets | Same small set of bidders on many tenders | Small supplier market |
| Cover bids | Losing bids consistently higher by round amounts or with incomplete documents | Genuine capacity limits |
| Losers become subcontractors | Losing bidder later paid as the winner's subcontractor | Legitimate subcontracting |
| Shared metadata | Bid documents with identical author, template, or typographical errors | Common consultant |

#### Third-Party Screening (VEN-14)

- Screen vendor names, owners, and bank countries against sanctions and debarment lists at onboarding and on a recurring basis. Use fuzzy matching and manual review, because transliteration and name variants cause both misses and false positives.
- For anti-corruption risk, test payments to agents and consultants for: bank country different from service country, success-fee or round-amount payments, vague descriptions (for example "consulting" or "facilitation"), and payees with ties to government customers. These are risk indicators, not legal conclusions.

### Payroll Analytics

#### Payroll Test Catalog

| ID | Test | Logic | Risk addressed |
| --- | --- | --- | --- |
| PAY-01 | Shared bank account | Several employees paid to one account | Ghost employees, diversion |
| PAY-02 | Pay after termination | Pay date later than termination date plus a grace window | Terminated or ghost employee |
| PAY-03 | Pay before hire | Pay date earlier than hire date | Data error, fictitious record |
| PAY-04 | Activity gap | Paid employee with no leave, badge, login, benefits, or withholding activity | Ghost employee |
| PAY-05 | Identifier integrity | Duplicate or structurally invalid national ID, duplicate name and birth date | Fictitious employee |
| PAY-06 | Shared contact data | Same address, phone, or email across employees, or an address that is a PO box | Ghost employees, collusion |
| PAY-07 | Peer pay outlier | Gross pay far from grade peers by robust z-score | Rate manipulation |
| PAY-08 | Pay outside band or off-cycle | Pay above grade maximum, retroactive rate changes, off-cycle or manual payments | Override, rate manipulation |
| PAY-09 | Master-change audit trail | Bank or rate changes by non-HR users, changes reversed within the cycle | Diversion, unauthorized changes |
| PAY-10 | Hours and overtime | Hours above physical plausibility, overtime concentrated under one supervisor | Falsified time |
| PAY-11 | Headcount reconciliation | HR master versus payroll versus ledger versus tax filings | Unauthorized or ghost payees |
| PAY-12 | Gross-to-net recomputation | Net differs from recomputed pay, zero withholding, net above gross, negative pay | Calculation tampering |
| PAY-13 | Pay during leave or absence | Regular pay during unpaid leave or long absence | Misappropriation, error |
| PAY-14 | Commission and bonus | Commissions on sales later reversed, bonus outside the bonus cycle | Incentive manipulation |

#### Shared Attributes and Terminated Employees (PAY-01, PAY-02)

**Example**

```sql
SELECT bank_hash,
       COUNT(DISTINCT emp_id)                  AS emp_count,
       ARRAY_AGG(emp_id ORDER BY emp_id)       AS emp_ids
FROM payroll_register
WHERE pay_date = DATE '2026-03-27'
GROUP BY bank_hash
HAVING COUNT(DISTINCT emp_id) > 1;
```

**Output**



```
bank_hash | emp_count | emp_ids
3a77      | 2         | {E6001,E6002}
```

Spouses and family members legitimately share joint accounts, and these two employees also share a home address in the sample, so this exception is low risk. A shared account becomes more significant when the employees have different addresses, sit in different departments, are approved by the same manager, or were hired close together.

```sql
SELECT p.emp_id, e.term_date,
       COUNT(*)            AS pays_after_term,
       SUM(p.gross_pay)    AS gross_after_term,
       MAX(p.pay_date)     AS last_pay
FROM payroll_register p
JOIN employee_master e USING (emp_id)
WHERE e.term_date IS NOT NULL
  AND p.pay_date > e.term_date + 31          -- grace window for final pay and accrued leave
GROUP BY p.emp_id, e.term_date;
```

**Output**



```
emp_id | term_date  | pays_after_term | gross_after_term | last_pay
E6003  | 2025-11-30 | 3               | 12300.00         | 2026-03-27
```

Employee E6003 received three monthly payments of $4,100 more than 31 days after the termination date. Legitimate causes include late processing of termination data, severance paid in installments, and garden-leave arrangements, so obtain the termination documentation and any severance agreement.

#### Activity Gap Test (PAY-04)

A real employee generates traces: badge swipes, system logins, leave requests, benefit enrollments, expense claims, and manager emails. A ghost employee generates none of them.

```sql
SELECT p.emp_id, e.emp_name
FROM payroll_register p
JOIN employee_master e USING (emp_id)
LEFT JOIN leave_records l ON l.emp_id = p.emp_id AND l.leave_date >= DATE '2025-12-27'
LEFT JOIN badge_log     b ON b.emp_id = p.emp_id AND b.event_date >= DATE '2025-12-27'
WHERE p.pay_date = DATE '2026-03-27'
GROUP BY p.emp_id, e.emp_name
HAVING COUNT(l.emp_id) = 0 AND COUNT(b.emp_id) = 0;
```

**Output**



```
emp_id | emp_name
E6003  | Leon Ortiz
```

The window starts 90 days before the pay date. Remote workers, field staff, and employees on approved leave may have sparse badge data, so tune the evidence sources by population. Other structural checks include national identifiers that cannot be validly issued (for example, US Social Security number patterns with area 000, 666, or 900 to 999, group 00, or serial 0000), identical identifiers on different records, and records with no withholding or benefits deductions.

#### Peer Pay Outliers (PAY-07)

**Example**

```python
import pandas as pd

pay = pd.Series({"E6001": 3200, "E6002": 3200, "E6003": 4100, "E6004": 2950,
                 "E6005": 3075, "E6007": 3100, "E6008": 3150, "E6009": 3050},
                name="gross_pay")

med = pay.median()
mad = (pay - med).abs().median()
out = pd.DataFrame({
    "gross_pay":  pay,
    "z":          ((pay - pay.mean()) / pay.std(ddof=1)).round(2),
    "modified_z": (0.6745 * (pay - med) / mad).round(2),
})
print(f"median={med}, MAD={mad}, max possible |z| for n={len(pay)}: {(len(pay)-1)/len(pay)**0.5:.2f}")
print(out.sort_values("modified_z", ascending=False))
```

**Output** (formatting approximate)



```
median=3125.0, MAD=75.0, max possible |z| for n=8: 2.47
       gross_pay     z  modified_z
E6003       4100  2.41        8.77
E6001       3200 -0.08        0.67
E6002       3200 -0.08        0.67
E6008       3150 -0.22        0.22
E6007       3100 -0.35       -0.22
E6005       3075 -0.42       -0.45
E6009       3050 -0.49       -0.67
E6004       2950 -0.77       -1.57
```

The classical z-score of 2.41 stays below 3, and 2.47 is the largest value any employee in a group of eight could reach, while the modified z-score of 8.77 flags E6003 clearly. The same employee is also the terminated employee still being paid, so independent tests converge on one record.

#### Reconciliation Tests (PAY-11, PAY-12)

Headcount roll-forward:

$$H_{\text{close}}=H_{\text{open}}+\text{hires}-\text{terminations}$$

| Item | Count |
| --- | --- |
| Opening headcount (HR master, 28 February 2026) | 412 |
| Add: hires in March | 9 |
| Less: terminations in March | (11) |
| Expected closing headcount | 410 |
| Employees paid in the 27 March 2026 run | 412 |
| Unreconciled difference | 2 |

Each unreconciled payee needs an explanation. In this illustration, E6003 would be one candidate, since the HR master records a termination but payroll continues to pay. Reconcile in four directions: HR master to payroll register, payroll register to the labor-expense ledger, payroll register to the bank payment file, and payroll register to tax and social-contribution filings.

Gross-to-net recomputation uses the identity

$$\text{Net}=\text{Gross}-\text{Taxes}-\text{Deductions}$$

and tests for net above gross, negative net, zero tax withholding for taxable pay, deductions that stop without a documented change, and recomputed net that differs from paid net by more than a rounding tolerance.

#### Time, Overtime, and Master-Change Tests (PAY-08, PAY-09, PAY-10)

- Hours above a plausibility limit (for example more than 24 hours in a day, or sustained weeks well above normal maximums) and overtime that is high relative to peers in the same role. Use robust statistics within peer groups.
- Overtime or time approvals concentrated under a single supervisor, or time approved by the same person who benefits.
- Rate or bank-account changes made by users outside HR or payroll, changes effective retroactively, and changes reversed immediately after a pay run (a pattern that redirects one payment).
- Off-cycle runs, manual checks, and one-time payments by a small set of payroll administrators.
- Commissions paid on sales that are later credited, returned, or written off, which a clawback test can identify.

### Expense Analytics

#### Expense Test Catalog

| ID | Test | Logic | Risk addressed |
| --- | --- | --- | --- |
| EXP-01 | Duplicate claims | Same claimant, merchant, date, and amount, or the same expense claimed by two people or on both card and reimbursement | Multiple reimbursement |
| EXP-02 | Receipt-limit band | Repeated claims just under the receipt threshold, without receipts | Avoiding documentation |
| EXP-03 | Split transactions | Same claimant and merchant on one day, each under a limit, together over it | Avoiding limits |
| EXP-04 | Weekend and holiday | Business expenses on non-working days | Personal or fictitious expenses |
| EXP-05 | Whole-dollar amounts | Whole-dollar claims at or above a minimum, spikes in the last two digits | Estimated or invented amounts |
| EXP-06 | Restricted merchants and categories | Gift cards, cash equivalents, gambling, adult entertainment, jewelry, unrelated retail | Personal use, policy breach |
| EXP-07 | Approval behavior | Approval in seconds, one approver for every claim, self-approval, approval of limit breaches | Rubber-stamping, collusion |
| EXP-08 | Peer outliers | Claimant totals far above role or grade peers | Inflated claims |
| EXP-09 | Conflicts with other data | Expense during recorded leave, location conflicts with badge or calendar data | Fictitious claims |
| EXP-10 | Travel and per diem | Per diem plus meal claims, car rental plus mileage, hotel plus personal lodging, ticket refunds not credited | Double claiming |
| EXP-11 | Mileage | Claimed distance above routed distance, repeated identical round trips | Overstatement |
| EXP-12 | Card analytics | Cash advances, merchants unique to one cardholder, personal purchases on corporate cards | Misuse |
| EXP-13 | Receipt integrity | Identical receipt images, near-sequential receipt numbers from one merchant across claimants, claimed amount differing from the OCR amount | Fabricated receipts |
| EXP-14 | Entertainment and gifts | Gifts or hospitality to government officials or to employees of vendors and customers, round amounts, vague purposes | Improper payments, conflicts |
| EXP-15 | Merchant-vendor match | Merchant or payee equals a vendor or employee-owned business | Self-dealing |

#### Receipt-Limit Band and Split Transactions (EXP-02, EXP-03)

**Example**

```sql
SELECT emp_id, COUNT(*) AS lines_in_band, SUM(amount) AS total
FROM expense_lines
WHERE amount >= 0.95 * 75 AND amount < 75 AND receipt = 'N'
GROUP BY emp_id
HAVING COUNT(*) >= 3;
```

**Output**



```
emp_id | lines_in_band | total
E7001  | 3             | 224.20
```

```sql
SELECT emp_id, merchant, txn_date, COUNT(*) AS n, SUM(amount) AS combined
FROM expense_lines
WHERE amount < 75 AND receipt = 'N'
GROUP BY emp_id, merchant, txn_date
HAVING COUNT(*) > 1 AND SUM(amount) >= 75;
```

**Output**



```
emp_id | merchant     | txn_date   | n | combined
E7001  | Harbor Grill | 2026-03-02 | 2 | 149.30
```

Three receipt-free lines between $74.50 and $74.90, two of them at one merchant on one day, is a classic receipt-avoidance pattern. A frequent business lunch at the same restaurant can produce legitimate repeated amounts, so obtain merchant records.

#### Duplicates, Timing, and Round Amounts (EXP-01, EXP-04, EXP-05)

```sql
SELECT merchant, txn_date, amount,
       COUNT(DISTINCT emp_id)             AS employees,
       ARRAY_AGG(DISTINCT emp_id)         AS emp_ids
FROM expense_lines
GROUP BY merchant, txn_date, amount
HAVING COUNT(DISTINCT emp_id) > 1;
```

**Output**



```
merchant        | txn_date   | amount | employees | emp_ids
Lakeside Bistro | 2026-03-04 | 86.40  | 2         | {E7002,E7004}
```

Two employees claiming the same amount at the same restaurant on the same day can be a shared meal that each claimed in full, or two separate meals with the same price. Check attendee lists and card data.

```sql
SELECT line_id, emp_id, txn_date, TO_CHAR(txn_date, 'Dy') AS dow,
       category, merchant, amount
FROM expense_lines
WHERE EXTRACT(ISODOW FROM txn_date) IN (6, 7)
  AND amount >= 100
  AND amount = TRUNC(amount);
```

**Output**



```
line_id | emp_id | txn_date   | dow | category      | merchant        | amount
L06     | E7003  | 2026-03-07 | Sat | Entertainment | Skyline Lounge  | 480.00
L07     | E7003  | 2026-03-14 | Sat | Gifts         | Gift Card Depot | 500.00
```

Weekend entertainment with a whole-dollar amount and a gift-card purchase (a cash equivalent) by one claimant is a combination to review, although client events do occur on weekends. For amounts recorded to the cent, each last-two-digit pair from `00` to `99` should appear roughly 1% of the time in many populations, so a spike at `00` suggests estimates or invented figures. **Benford's Law** (which gives the expected leading-digit frequency $P(d)=\log_{10}(1+1/d)$ in many naturally occurring amounts) can be applied to claim populations that span several orders of magnitude. It does not apply to capped amounts, such as meal limits, or to small populations.

#### Approval Behavior (EXP-07)

```sql
SELECT c.claim_id, c.emp_id, c.approver,
       EXTRACT(EPOCH FROM (c.approved_at - c.submitted_at))::int AS seconds_to_approve,
       SUM(l.amount)                                             AS claim_total
FROM expense_claims c
JOIN expense_lines l USING (claim_id)
GROUP BY c.claim_id, c.emp_id, c.approver, c.submitted_at, c.approved_at
HAVING EXTRACT(EPOCH FROM (c.approved_at - c.submitted_at)) < 60
   AND SUM(l.amount) >= 100
ORDER BY claim_total DESC;
```

**Output**



```
claim_id | emp_id | approver | seconds_to_approve | claim_total
C103     | E7003  | E7010    | 31                 | 980.00
C100     | E7001  | E7010    | 22                 | 224.20
```

No reviewer can meaningfully examine receipts in half a minute. Legitimate causes include auto-approval rules for low-risk claims and mobile approval of pre-reviewed items, so check the approval configuration. Related tests include approvers who never reject, approvers who approve claims from subordinates who are related to or socially close to them, claims approved by the claimant's own subordinate, and claims approved while the approver was on leave.

#### Receipt, Card, and Travel Analytics (EXP-09 to EXP-13)

**Receipt integrity**

- Hash receipt images and flag identical or near-identical images across claims and claimants.
- Compare OCR-extracted amounts, dates, and merchants with the claim line.
- Look for sequential receipt numbers from one merchant across different claimants or dates, which suggests a stock of receipts.
- Image metadata and editing traces can support an inquiry, but metadata is easily altered, and receipts that are edited or generated with software or AI tools are a recognized concern, so treat image analysis as a lead and obtain merchant confirmation.

**Corporate card analytics**

- Merchants used by one cardholder only, cash advances, ATM withdrawals, and recurring charges to subscription or retail merchants unrelated to the business.
- Merchant category code (MCC) checks against the restricted list. MCC assignment is by the merchant's acquirer, so it can be wrong or generic.
- Reimbursement claims for items already paid on a corporate card.

**Travel, mileage, and per diem**

- Meals claimed on days when meals were provided, or per diem claimed together with actual meals.
- Mileage above the routed distance between stated addresses by a margin, identical round trips repeated across days, and commuting mileage.
- Airfare refunds that never reach the company, hotel rates well above benchmark, and bookings on personal cards that were also invoiced to the company.
- Expenses dated during recorded leave or in a city that conflicts with calendar or access-control data.

### Cross-Domain Integration

The most informative links cross domain boundaries, because a payee who appears in two systems under different roles is rarely accidental.

| Link | Test | Interpretation |
| --- | --- | --- |
| Vendor and employee master | Shared bank, address, phone, email, tax ID or national ID | Conflict of interest or shell company |
| Payroll and vendor | An employee also paid as a vendor or contractor | Undisclosed outside payment, possible dual payment for the same work |
| Expense and vendor | Merchant or payee in expense claims equals a vendor-master entity or employee-owned business | Self-dealing |
| Payroll account and expense reimbursement account | Reimbursements deposited to an account different from the payroll account | Redirected reimbursements |
| Approver and vendor | One approver approving most invoices of vendors that share attributes | Collusion |
| Reporting line and conflict-of-interest disclosures | Vendor relationship to an employee that is absent from disclosures | Undisclosed conflict |
| Vendor created by user and later payment approved by the same user group | Creation and approval by a small closed group | Segregation-of-duties failure |

Run cross-domain linkage on normalized, tokenized attributes in a restricted environment, and keep the linkage key and raw identifiers with the investigation team only.

### Risk Scoring and Prioritization

Independent flags accumulate evidence. For entity $e$ (vendor, employee, or claimant) with binary flags $f_{ek}\in\{0,1\}$ and weights $w_k$:

$$R_e=\sum_{k}w_k f_{ek}$$

Weights should reflect each test's historical precision and the severity of the scheme it addresses. Where no outcome history exists, they are set by professional judgment and revised as outcomes accumulate [Inference].

**Vendor weights**

| Flag | Weight |
| --- | --- |
| Vendor attribute matches an employee | 5 |
| Bank change within 14 days of a payment without verified call-back | 4 |
| Shared bank, address, or tax ID with another vendor | 3 |
| Sequential invoice numbers | 3 |
| Split purchases over a limit | 3 |
| Missing tax ID | 2 |
| Created and invoiced within 30 days | 2 |
| Invoices without a purchase order | 2 |
| Within 5% below an approval or bid limit | 2 |
| PO box or mail-drop address | 1 |

**Vendor results for the sample data**

| vendor_id | Flags | Score | Spend |
| --- | --- | --- | --- |
| V310 | Employee match, shared attributes, missing tax ID, fast first invoice, no PO, near limit, sequential invoices | 19 | $29,500.00 |
| V311 | Employee match, shared attributes, missing tax ID, no PO, near limit | 14 | $9,950.00 |
| V420 | PO box, fast first invoice, near bid limit, split purchases | 8 | $49,800.00 |
| V101 | Bank change without call-back before payment | 4 | $4,310.22 |
| V555 | None | 0 | $12,480.00 |

Because V310 and V311 resolve to one entity, the combined exposure is $39,450.00. Ranking by score and then by exposure puts that entity first. V420 has a lower score but the largest exposure, so it deserves early review.

**Payroll weights and results**

| Flag | Weight |
| --- | --- |
| Pay after termination beyond the grace window | 5 |
| No activity evidence for 90 days | 3 |
| Peer pay outlier (modified $z>3.5$) | 2 |
| Shared bank account with another employee | 2 |

E6003 scores 10 (pay after termination, no activity, peer outlier). E6001 and E6002 each score 2, which is low and consistent with a likely family account.

**Expense weights and results**

| Flag | Weight |
| --- | --- |
| Split transactions at one merchant on one day | 3 |
| Gift-card or other restricted merchant | 3 |
| Repeated receipt-limit-band claims | 2 |
| Claim approved in under a minute | 2 |
| Same expense claimed by two employees | 2 |
| Weekend expense | 1 |
| Whole-dollar amount of at least $100 | 1 |

E7001 scores 7 (split, receipt-limit band, fast approval). E7003 scores 7 (restricted merchant, fast approval, weekend, whole dollar). E7002 and E7004 each score 2 for the duplicate meal.

**Measuring effectiveness.** Track the precision of each test and of the ranked list as exceptions are resolved:

$$\text{Precision}=\frac{TP}{TP+FP},\qquad P@k=\frac{TP_k}{k},\qquad \text{Lift@}k=\frac{P@k}{\text{base rate}}$$

For example, if 9 of the top 50 ranked exceptions are confirmed, $P@50=0.18$, and with a base rate of 0.02 the lift is 9. Tests with persistently low precision should have thresholds tightened or weights reduced, and tests that surface confirmed issues deserve more weight. When labeled historical outcomes exist, supervised models (logistic regression, gradient-boosted trees) can learn weights, and unsupervised detectors such as Isolation Forest can score unusual feature combinations. Class imbalance, label leakage, drift, and explainability need attention, and person-level models require review for bias, because features can act as proxies for protected characteristics.

### Investigation and Follow-Up

1. **Triage against source documents.** Obtain the vendor file, contract, purchase order, receiving report, invoice, approval trail, bank statement, time records, and expense receipts.
2. **Test for legitimate explanations first.** Examples include joint accounts, recurring charges, auto-approval rules, severance arrangements, late HR processing, and shared-service addresses. Document why each cleared exception was cleared.
3. **Vendors.** Verify existence and ownership independently (registry, beneficial-ownership data, site visit, independent contact details), confirm that goods or services were delivered, and compare prices to market. Obtain confirmation from the vendor through a channel not supplied by the vendor.
4. **Payroll.** Confirm the identity and existence of flagged payees with HR and the manager, using documents and, where lawful, in-person verification (for example through a controlled paycheck distribution or identity check).
5. **Expenses.** Obtain merchant confirmations, card statements, calendars, and attendee lists. Interview only after the document picture is understood.
6. **Expand scope around confirmed issues.** If one payee is confirmed fictitious, test the same creator, approver, bank account, address, and period for others.
7. **Separate fact from inference.** "The data shows three payments after termination" is a fact, while "the employee was knowingly paid" is an inference that needs evidence of intent.
8. **Preserve evidence.** Keep hashed extracts, saved queries, outputs, and a log of who ran what and when. Involve legal counsel before steps that could affect individuals or create privilege issues, and escalate under the organization's policy and any reporting duties.

### Preventive and Detective Control Mapping

| Analytic finding | Related control to test or strengthen |
| --- | --- |
| Employee-linked vendors | Conflict-of-interest declarations, independent vendor onboarding review, automated attribute screening at creation |
| Bank change then payment | Call-back verification using independent contact details, dual approval of bank changes, change-notification to the vendor |
| Invoices without purchase orders, split purchases | No-PO-no-pay policy, three-way match, aggregation rules for bid thresholds |
| Duplicate payments | Duplicate-invoice checks at entry, payment-run duplicate screening, recovery of overpayments |
| Ghost employees | Regular HR-to-payroll reconciliation, independent payroll change review, periodic identity verification |
| Pay after termination | Automated terminations feed, payroll stop on termination, exception reports |
| Overtime and time fraud | Supervisor approval with analytics-based sampling, biometric or system-based time capture |
| Expense abuse | Receipt-required thresholds applied to aggregated spend, card controls, MCC blocking, risk-based audit of claims instead of auto-approval alone |
| Approval rubber-stamping | Minimum review time, approver analytics, delegation rules |
| Concentration and price premiums | Competitive bidding, category management, buyer rotation, mandatory leave |

### Legal, Ethical, and Privacy Considerations

- Payroll, bank, and identity data are often personal or sensitive personal data. Limit access, document the lawful basis and purpose, minimize data, and apply retention limits. Rules differ by jurisdiction, and employee monitoring may require notice or consultation.
- Do not tip off subjects. Keep the investigation team small, and coordinate with HR and legal counsel before interviews or access to personal devices and accounts.
- Treat exceptions as unproven. Avoid reputational harm from premature disclosure, and apply consistent standards across employees and managers.
- Screening tools and models can embed bias. Review features, and validate outcomes across groups.
- This material is for professional education and is not legal advice. Confirm applicable law and policy for each engagement.

### Limitations and Pitfalls

- Tests detect only what the data records. A fully documented scheme, such as collusion with a coherent paper trail, can pass every test.
- Perpetrators who understand the tests can avoid them. Keep thresholds, weights, and keyword lists restricted to the investigative team, and vary them over time.
- Master-data attributes are often incomplete or stale, which causes missed links, and generic attributes (shared offices, payment processors) cause false links.
- Hash-based matching only works when normalization is applied consistently to both sides of the comparison.
- Thresholds are population-specific. A cutoff that works for one company, category, or country can be wrong for another.
- Many of the patterns here have innocent explanations, including recurring charges, family accounts, shared-service addresses, urgent purchases, and automatic approvals.
- Behavior of SQL window functions, date arithmetic, regular expressions, and library defaults varies by database and package version. Validate each test on a small known dataset (such as the sample above) before running it on the full population.

**Conclusion**

Vendor, payroll, and expense analytics test the three main channels through which cash reaches people and suppliers. Master-data linkage exposes conflicts and fictitious payees, transaction tests reveal threshold avoidance and duplication, peer and robust statistics expose inflated pay and claims, and reconciliations prove that the population of payees is real. The tests carry the most weight when combined, because entities flagged independently by several tests are far more likely to matter. Reliable results depend on proven data completeness, careful entity resolution, hypothesis-driven design, calibrated scoring, and disciplined, lawful corroboration that separates unusual from improper.

**Related Topics**

- Duplicate, gap, sequence, and outlier testing fundamentals
- Journal entry analytics for unusual postings
- Benford's Law and digital analysis
- Entity resolution and fuzzy matching at scale
- Network and link analysis for fraud investigation
- Procure-to-pay controls and three-way match analytics
- Conflict-of-interest and related-party analytics
- Bid-rigging detection and procurement fraud screens
- Anti-corruption compliance analytics (FCPA and UK Bribery Act)
- Continuous controls monitoring and automated exception workflows
- Machine-learning anomaly detection and explainability
- Evidence preservation, chain of custody, and working-paper documentation