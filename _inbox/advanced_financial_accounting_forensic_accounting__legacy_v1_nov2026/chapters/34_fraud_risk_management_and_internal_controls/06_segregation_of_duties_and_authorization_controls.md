## Segregation of Duties and Authorization Controls


### Purpose and Scope

**Segregation of duties (SoD)** divides the steps of a business process among different people so that no one person can both commit and conceal an error or fraud. **Authorization controls** require that transactions, master data changes, and system actions be approved by an individual with the appropriate delegated authority before they are processed. Together they are the main *preventive* controls against the **opportunity** leg of the **fraud triangle**, the model in which fraud occurs when perceived pressure, perceived opportunity, and rationalization converge.

This reference covers definitions, standards, incompatible function analysis, authorization design, system-enforced SoD, detection of violations, compensating controls, testing, financial reporting consequences, and limitations.

### Core Definitions

| Term | Definition |
| --- | --- |
| **Segregation of duties** | Allocation of incompatible responsibilities to different individuals so one person cannot complete and hide a misstatement or misappropriation alone |
| **Incompatible duties** | A pair or set of functions that, when held by one person, create an opportunity for undetected error or fraud |
| **Authorization** | Formal approval of a transaction or action by a person with delegated authority, before or as it is executed |
| **General authorization** | Standing approval for routine transactions under established policy (for example, standard price lists or recurring payments within a budget) |
| **Specific authorization** | Case-by-case approval for non-routine or high-value transactions |
| **Delegation of authority (DoA)** | The formal, board-approved framework defining who may approve what, up to which limits |
| **Maker-checker (four-eyes principle)** | One person initiates (maker), a different person independently reviews and approves (checker) |
| **Dual control** | Two people must act together for a sensitive action (for example, two signatories, or two keyholders) |
| **Least privilege** | Users receive only the access needed to perform their assigned duties |
| **Toxic combination** | A set of permissions that, when held by one user, violates an SoD rule |
| **Compensating control** | An alternative control that reduces a risk when the preferred control (typically full segregation) is impractical |
| **Management override** | Circumvention of controls by individuals with enough authority to do so |

**Key Points**

- SoD addresses *who can do what in combination*. Authorization addresses *who may approve what, and up to what limit*. They are complementary: a perfectly segregated process still fails if approvals are rubber-stamped, and strong approvals fail if the approver can also create the transaction.
- SoD is evaluated at the level of **permissions and effective access**, not only job titles. A person with a clean title can hold conflicting system access through accumulated roles.
- Both manual and automated controls can implement SoD. System-enforced rules are generally more consistent, but only as reliable as the controls over access provisioning and change management that support them.

### Standards and Regulatory Context

| Source | Relevance |
| --- | --- |
| **COSO Internal Control – Integrated Framework (2013)** | Principle 10 (select and develop control activities) lists segregation of incompatible duties among its points of focus. Principle 11 covers general controls over technology. Principle 12 covers deployment through policies and procedures |
| **COSO/ACFE Fraud Risk Management Guide** | Treats SoD and authorization as core preventive fraud control activities |
| **Sarbanes-Oxley Act (US)** | Section 404 requires management's assessment of internal control over financial reporting (ICFR). Section 302 requires certifying officers to disclose significant deficiencies, material weaknesses, and any fraud involving management or employees with a significant role in internal control |
| **PCAOB AS 2201 / AS 2401** | Evaluation of ICFR deficiencies and consideration of fraud, including controls over management override |
| **ISA 315 (Revised 2019) and ISA 240** | Auditor understanding of the control environment and control activities, and fraud responsibilities |
| **NIST SP 800-53 (Rev. 5)** | Control AC-5 (Separation of Duties) and AC-6 (Least Privilege) |
| **ISO/IEC 27001:2022** | Annex A control 5.3, Segregation of duties |

Requirements and numbering vary by edition and jurisdiction. Confirm against the current text of each standard.

### Theoretical Grounding

The classic internal control model separates four functions in any transaction cycle:

1. **Authorization:** approving the transaction or commitment.
2. **Custody:** physical or logical control of the asset (cash, inventory, bank access).
3. **Recordkeeping:** initiating and recording the transaction in the books.
4. **Reconciliation and review:** independently comparing records to assets and to external evidence.

If one person holds two or more of these, they can steal an asset (custody) and conceal the theft (recordkeeping), or approve a bogus transaction and process it unchecked.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="820" height="330" font-family="Arial, Helvetica, sans-serif">
<title>Four Incompatible Functions in a Transaction Cycle (svg_diagram)</title>
<rect x="0" y="0" width="820" height="330" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Four Incompatible Functions in a Transaction Cycle (svg_diagram)</text>
<rect x="20" y="60" width="170" height="110" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="105" y="88" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">AUTHORIZATION</text>
<text x="105" y="112" text-anchor="middle" font-size="11" fill="#111111">Approves transactions</text>
<text x="105" y="128" text-anchor="middle" font-size="11" fill="#111111">and commitments</text>
<text x="105" y="150" text-anchor="middle" font-size="11" fill="#111111">Person A</text>
<rect x="225" y="60" width="170" height="110" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="310" y="88" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">CUSTODY</text>
<text x="310" y="112" text-anchor="middle" font-size="11" fill="#111111">Holds assets or</text>
<text x="310" y="128" text-anchor="middle" font-size="11" fill="#111111">payment instruments</text>
<text x="310" y="150" text-anchor="middle" font-size="11" fill="#111111">Person B</text>
<rect x="430" y="60" width="170" height="110" rx="8" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="515" y="88" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">RECORDKEEPING</text>
<text x="515" y="112" text-anchor="middle" font-size="11" fill="#111111">Initiates and posts</text>
<text x="515" y="128" text-anchor="middle" font-size="11" fill="#111111">entries to the ledgers</text>
<text x="515" y="150" text-anchor="middle" font-size="11" fill="#111111">Person C</text>
<rect x="635" y="60" width="165" height="110" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="717" y="88" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">RECONCILIATION</text>
<text x="717" y="112" text-anchor="middle" font-size="11" fill="#111111">Independently compares</text>
<text x="717" y="128" text-anchor="middle" font-size="11" fill="#111111">records to assets</text>
<text x="717" y="150" text-anchor="middle" font-size="11" fill="#111111">Person D</text>
<line x1="190" y1="115" x2="225" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="395" y1="115" x2="430" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="600" y1="115" x2="635" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="215" width="780" height="80" rx="8" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" />
<text x="410" y="243" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Rule: no single person should hold more than one of these functions for the same transaction</text>
<text x="410" y="268" text-anchor="middle" font-size="12" fill="#111111">If one person holds two functions, they can commit an irregularity and conceal it</text>
<text x="410" y="284" text-anchor="middle" font-size="12" fill="#111111">Collusion between two people can still defeat the separation</text>
</svg>

**Collusion** is the central limit of SoD. The ACFE *Report to the Nations* has consistently found that occupational fraud schemes with multiple perpetrators tend to produce higher median losses than single-perpetrator schemes. It has also repeatedly reported lack of internal controls and override of existing controls among the most commonly cited weaknesses behind fraud. Exact percentages vary by edition, so cite the current edition when quoting figures.

### Incompatible Functions by Business Cycle

#### Procure-to-Pay

| Function A | Function B | Risk created | Typical scheme |
| --- | --- | --- | --- |
| Vendor master creation or change | Payment release | One person can create a shell vendor and pay it | Fictitious vendor billing scheme |
| Vendor master maintenance | Invoice entry | Insider can create a vendor and enter invoices | Shell company, bank detail diversion |
| Purchase order creation | Goods receipt | Orders can be placed and "received" without real delivery | Fictitious receipts, kickbacks |
| Invoice entry | Payment approval | Unreviewed invoices are paid | Fraudulent invoices, duplicate payments |
| Payment preparation | Bank reconciliation | Misappropriation can be concealed in the reconciliation | Check tampering, unauthorized transfers |
| Requisitioner | Approver of the same requisition | Self-approval | Personal purchases, inflated pricing |

#### Order-to-Cash

| Function A | Function B | Risk created | Typical scheme |
| --- | --- | --- | --- |
| Cash receipt handling | Accounts receivable posting | Receipts can be stolen and the account manipulated | Skimming, lapping |
| Customer master changes | Credit memo or write-off authority | Fictitious credits can be issued | Credit memo fraud |
| Sales order entry | Credit limit override | Sales to uncreditworthy parties pushed through | Revenue inflation, bad debt concealment |
| Billing | Shipping | Revenue recorded without shipment | Fictitious or premature revenue |
| Collections follow-up | Write-off approval | Collected cash can be diverted and written off | Lapping, concealed theft |

#### Payroll and Human Resources

| Function A | Function B | Risk created | Typical scheme |
| --- | --- | --- | --- |
| HR master data (hiring, termination) | Payroll processing | Ghost employees can be created and paid | Ghost employee scheme |
| Payroll preparation | Payroll approval | Unreviewed changes in pay | Salary inflation |
| Payroll bank file generation | Bank release | Altered bank files go unchecked | Diversion of net pay |
| Time entry | Time approval | Self-approved overtime | Falsified hours |

#### Treasury and Cash

| Function A | Function B | Risk created |
| --- | --- | --- |
| Initiating payments | Releasing payments at the bank | Unauthorized transfers |
| Changing bank account master data | Releasing payments | Redirected payments |
| Cash custody | Cash recording | Concealed theft |
| Preparing the bank reconciliation | Handling cash or posting receipts | Reconciling one's own irregularities |

#### Financial Close and General Ledger

| Function A | Function B | Risk created |
| --- | --- | --- |
| Posting a manual journal entry | Approving the same entry | Unreviewed top-side or manipulative entries |
| Maintaining the chart of accounts or posting periods | Posting entries | Posting into closed periods or unmapped accounts |
| Preparing estimates (reserves, impairments) | Approving the estimates | Earnings management |
| Preparing financial statements | Maintaining consolidation mappings | Manipulation of reported figures |

#### Information Technology

| Function A | Function B | Risk created |
| --- | --- | --- |
| Developer or change author | Production deployment or production data access | Unauthorized code or data changes |
| Security administration (granting access) | Business transaction processing | Self-granted business access |
| Database administration | Business transaction approval | Direct data manipulation bypassing application controls |
| Requesting access | Approving that access | Self-provisioning |

### Authorization Controls

#### Components of an Authorization Framework

| Component | Description |
| --- | --- |
| **Delegation of authority matrix** | Board or senior management approved table of who may approve which transaction types and amounts |
| **Tiered approval limits** | Monetary thresholds that escalate to higher authority levels |
| **Approval by transaction type** | Distinct limits for purchases, payments, write-offs, credit memos, journal entries, capital expenditure, and contract commitments |
| **Master data authorization** | Independent approval for creating or changing vendors, customers, employees, bank accounts, and pricing |
| **Exception authorization** | Approval for overrides, voids, manual adjustments, price changes, and credit limit exceptions |
| **Delegation and absence cover** | Time-bound, documented, and logged substitution of approvers |
| **Evidence of approval** | Signatures, workflow records, or system logs retained and tamper-resistant |
| **Prohibition on self-approval** | The requester, creator, or beneficiary cannot be the approver |

#### Illustrative Delegation of Authority Matrix

The figures below are hypothetical and show structure only.

| Transaction | Level 1 | Level 2 | Level 3 | Above Level 3 |
| --- | --- | --- | --- | --- |
| Purchase commitments | Department manager up to $5,000 | Director up to $50,000 | CFO up to $250,000 | Board or committee |
| Payment release | Treasury analyst prepares, AP supervisor approves up to $25,000 | Controller and CFO jointly above $25,000 | Board-designated signatories above $250,000 | Board-designated signatories |
| Manual journal entries | Preparer cannot approve own entry | Controller approves entries up to $100,000 | CFO approves entries above $100,000 or to reserve and revenue accounts | Audit committee informed of unusual entries |
| Credit memos and write-offs | Credit manager up to $1,000 | Controller up to $10,000 | CFO above $10,000 | Audit committee informed |
| Vendor bank detail changes | Independent call-back to a known contact plus second approver, regardless of amount | n/a | n/a | n/a |

#### Design Principles for Authorization

- **Approval must precede execution.** Retroactive approval (approving after payment or posting) is a control weakness.
- **Approvers must be competent and informed.** An approver who does not review supporting documents provides no real control.
- **Limits apply to the aggregate, not only to a single line.** Rules should evaluate the combined value of related transactions to prevent threshold splitting.
- **Approvers must be independent of the transaction.** Approvers should not report to the requester or have a conflict of interest.
- **Document and review the matrix regularly.** Authority levels must be updated for organizational changes, with prompt removal when people change role or leave.
- **Authority attaches to a role and a limit, not to a person's seniority alone.**

### Technical Implementation of Segregation of Duties

#### Role Design and Access Governance

| Practice | Description |
| --- | --- |
| **Role-based access control (RBAC)** | Permissions grouped into roles aligned to job functions. Roles are designed so that no single role contains conflicting permissions |
| **Attribute-based access control (ABAC)** | Decisions use attributes such as department, amount, or location, which supports limit-based authorization |
| **SoD rule set** | A maintained library of permission pairs or sets that must not be held together, risk rated by severity |
| **Preventive provisioning checks** | Access requests are simulated against the rule set before approval, and conflicts require remediation or documented mitigation |
| **Periodic access recertification** | Business owners review and re-approve user access on a defined cycle |
| **Joiner, mover, leaver processes** | Access is adjusted promptly when people change roles or leave, to prevent accumulation of rights |
| **Privileged and emergency access management** | Elevated "break-glass" access is time-limited, approved, logged, and reviewed after use |
| **Shared and generic account control** | Shared credentials defeat accountability and should be prohibited or tightly controlled |
| **Multi-factor authentication for approvals** | Strengthens attribution of approvals to the individual |

Enterprise systems commonly provide governance tooling for SoD analysis and access recertification. Specific features differ by vendor and version, so verify capabilities against current product documentation.

#### Provisioning Workflow Segregation

For access management itself, three roles should be distinct for the same request: the requester (typically the line manager), the approver (the data or process owner), and the administrator who grants the access. If one person can fill more than one of those roles, they can grant themselves conflicting access.

#### Detection Query: Toxic Combinations

```sql
-- Users who hold both permissions in an SoD conflict rule
SELECT ep1.user_id,
       r.rule_id,
       r.permission_a,
       r.permission_b,
       r.risk_rating
FROM   effective_permissions ep1
JOIN   effective_permissions ep2
       ON ep1.user_id = ep2.user_id
JOIN   sod_conflict_rules r
       ON ep1.permission = r.permission_a
      AND ep2.permission = r.permission_b
WHERE  ep1.user_id NOT IN (SELECT user_id FROM sod_approved_mitigations
                           WHERE rule_id = r.rule_id
                             AND expiry_date >= CURRENT_DATE);
```

#### Detection Query: Self-Approval

```sql
SELECT doc_id, created_by, approved_by, amount, posting_date
FROM   ap.payment_documents
WHERE  created_by = approved_by
  AND  posting_date >= DATE '2026-01-01'
ORDER  BY amount DESC;
```

#### Detection Query: Threshold Splitting

Assuming a single-transaction approval limit of $5,000:

```sql
SELECT vendor_id, requested_by, order_date,
       COUNT(*)    AS order_count,
       SUM(amount) AS combined_amount
FROM   purchasing.purchase_orders
WHERE  amount < 5000
GROUP  BY vendor_id, requested_by, order_date
HAVING SUM(amount) >= 5000 AND COUNT(*) >= 2
ORDER  BY combined_amount DESC;
```

These queries are illustrative. Table names, columns, and SQL dialect will differ by system.

#### Conflict Checker Example

```python
from collections import defaultdict

# (permission_a, permission_b, risk rating)
CONFLICT_RULES = [
    ("VENDOR_CREATE",       "PAYMENT_RELEASE",  "High"),
    ("INVOICE_ENTER",       "PAYMENT_RELEASE",  "High"),
    ("PO_CREATE",           "GOODS_RECEIPT",    "Medium"),
    ("JE_POST",             "JE_APPROVE",       "High"),
    ("PAYROLL_MASTER_EDIT", "PAYROLL_APPROVE",  "High"),
]

users = {
    "jdoe":   {"VENDOR_CREATE", "INVOICE_ENTER", "PAYMENT_RELEASE"},
    "asmith": {"PO_CREATE", "GOODS_RECEIPT"},
    "mlee":   {"JE_POST", "JE_APPROVE"},
    "rcruz":  {"BANK_REC_PREPARE"},
}

flagged = defaultdict(list)
for user in sorted(users):
    for a, b, rating in CONFLICT_RULES:
        if a in users[user] and b in users[user]:
            flagged[user].append((a, b, rating))
            print(f"{user} | {a} x {b} | {rating}")

print(f"Users reviewed: {len(users)}, users with conflicts: {len(flagged)}")
```

**Output**



```
asmith | PO_CREATE x GOODS_RECEIPT | Medium
jdoe | VENDOR_CREATE x PAYMENT_RELEASE | High
jdoe | INVOICE_ENTER x PAYMENT_RELEASE | High
mlee | JE_POST x JE_APPROVE | High
Users reviewed: 4, users with conflicts: 3
```

#### Scale of the Analysis Problem

With $n$ sensitive permissions, the number of possible permission pairs is:

$$\binom{n}{2} = \frac{n(n-1)}{2}$$

For 40 sensitive permissions this is 780 pairs. Maintaining a risk-rated rule set of meaningful pairs, rather than reviewing every pair, makes analysis tractable.

### Compensating Controls

When full segregation is impractical (small entities, specialized roles, or temporary staffing gaps), compensating controls may reduce the residual risk:

| Compensating control | Operation |
| --- | --- |
| **Enhanced management review** | Owner or senior manager reviews detailed transaction reports, not summaries |
| **Independent reconciliation** | A person outside the process (or an outside accountant) performs bank and account reconciliations, and reviews returned checks and bank statements directly from the bank |
| **Surprise counts and audits** | Unannounced cash and inventory counts |
| **Transaction logging and exception review** | System logs of changes and overrides reviewed by an independent party |
| **Mandatory leave and job rotation** | Another person performs the role during absence, which can expose irregularities |
| **Increased analytics** | Frequent testing of duplicates, vendor-to-employee matches, and threshold clustering |
| **Dual custody and sealed controls** | Two people for cash handling, sealed or alarmed storage |

A compensating control must address the same risk with enough precision, operate on a defined frequency, be performed by someone competent and independent of the conflict, and leave evidence of operation. A review that is described but undocumented is unlikely to be accepted as effective by auditors.

### Common Methods of Defeating SoD and Authorization Controls

| Method | Description | Counter-measure |
| --- | --- | --- |
| **Collusion** | Two or more people cooperate to bridge separated functions | Rotation, surprise audits, analytics on recurring pairings of preparer and approver, hotline |
| **Credential sharing** | One person uses another's login or approval token | Multi-factor authentication, session and location analytics, prohibition and enforcement |
| **Threshold splitting** | Splitting one purchase into several under the limit | Aggregation rules, analytics on clustering below limits |
| **Role creep** | Accumulation of access as staff change positions | Recertification, mover process that removes prior access |
| **Delegation abuse** | Approver delegates to a subordinate or a colleague who approves without review | Time-bound delegation, logs, review of approvals by delegates |
| **Emergency access misuse** | Break-glass accounts used for routine or concealed transactions | Approval and ticketing for use, post-use review |
| **Management override** | A senior person directs staff to bypass controls | Independent channels, board and audit committee oversight, reviews of entries by senior personnel |
| **Back-door access** | Database, administrator, or interface access bypassing application controls | Privileged access management, monitoring of direct data changes |
| **Rubber-stamp approval** | Approver signs without reviewing | Approval time analytics, evidence of review, sampling of approved items |
| **Forged approval** | Falsified signature or manipulated workflow | Digital signatures, workflow integrity, bank verification |

### Red Flags and Continuous Monitoring

| Red flag | Possible indication |
| --- | --- |
| Same user creates and approves a document | Self-approval, SoD failure |
| Approval within seconds of submission, repeatedly | Rubber-stamping or automated or shared approval |
| High volume of approvals by one delegate | Delegation misuse |
| Approvals during an approver's leave | Credential sharing |
| Payments consistently just below approval thresholds | Threshold avoidance |
| Employees refusing to take leave or to share duties | Concealment risk |
| Vendors with addresses or bank accounts matching employees | Fictitious vendor or conflict of interest |
| Frequent use of emergency access | Process or control design problem, or abuse |
| User with access across both entry and approval functions with no documented mitigation | Unmanaged toxic combination |
| Manual journal entries posted and approved by the same pair repeatedly | Possible collusion or weak review |
| Users retaining access from previous roles | Role creep |

### Worked Examples

#### Example 1: Procurement Threshold Splitting

**Scenario:** The single-transaction approval limit for an employee in the purchasing department is $5,000. A buyer needs $14,400 of services from a related party and divides it into three purchase orders of $4,800 each, placed on the same day with the same vendor.

| Item | Amount |
| --- | --- |
| Purchase order 1 | $4,800 |
| Purchase order 2 | $4,800 |
| Purchase order 3 | $4,800 |
| **Combined value** | **$14,400** |

Each order is below the limit, but the combined $14,400 exceeds it by $9,400.

**Control gaps:** Approval limits evaluated per document and not per vendor, requester, and time window, and no independent review of the vendor.

**Responses**

- *Preventive:* Aggregate related orders (same vendor, same requester, short window) against the limit, require conflict-of-interest declaration, and obtain independent vendor verification.
- *Detective:* Run the threshold-splitting query monthly and review vendor concentration by requester.
- *Corrective:* Investigate, suspend the vendor, recover amounts if services were not delivered, discipline as warranted, and update the rule configuration.

#### Example 2: Access Recertification Results

An access review covers 240 users in accounts payable and general ledger roles.

| Metric | Value |
| --- | --- |
| Users reviewed | 240 |
| Users with at least one conflict | 18 |
| Conflicts with a documented, operating mitigating control | 11 |
| Conflicts remediated by removing access | 7 |

$$\text{Conflict rate} = \frac{18}{240} = 0.075 = 7.5\%$$

All seven unmitigated conflicts were remediated in this scenario. Auditors would also test whether the eleven mitigating controls actually operated throughout the period.

#### Example 3: Quantifying Residual Risk (Illustrative)

Suppose seven users hold unmitigated conflicts. Management assumes, for illustration only, an annual probability of abuse of 0.01 per user and an impact of $150,000 per event. The probability is a hypothetical assumption [Inference] and not an empirical rate.

$$E[L] = N_c \times P \times I = 7 \times 0.01 \times 150{,}000 = 10{,}500$$

The estimated annual expected loss is $10,500, which can be compared to the cost of redesigning roles or adding a compensating review. Such estimates do not capture reputational, regulatory, or reporting consequences.

#### Example 4: Accounting for the Loss When an SoD Failure Is Exploited

**Scenario:** An accounts payable clerk who could both create vendors and release payments caused $72,000 of payments to a fictitious vendor, previously recorded as professional fees expense.

| Account | Debit | Credit |
| --- | --- | --- |
| Loss from Fraud | $72,000 |  |
| Professional Fees Expense |  | $72,000 |

If an insurance recovery is expected, recognition depends on the framework. Under US GAAP, a recovery of a recognized loss is recorded when realization is probable, up to the amount of the loss. Under IFRS (IAS 37), a reimbursement is recognized only when it is virtually certain. If the payments relate to prior periods, evaluate error-correction guidance (ASC 250 for US GAAP, IAS 8 for IFRS), including whether the effect is material enough to require restatement. Treatment depends on facts, jurisdiction, and professional judgment.

### Evaluating Segregation of Duties in an Audit or Assessment

#### Testing Approach

| Step | Procedure |
| --- | --- |
| **1. Understand the process** | Walk through each cycle and identify who performs initiation, approval, custody, recording, and reconciliation |
| **2. Map functions to access** | Obtain role-to-permission and user-to-role listings |
| **3. Test design** | Determine whether the SoD rule set and DoA cover the significant risks |
| **4. Run conflict analysis** | Evaluate the full user population against the rule set and examine each conflict |
| **5. Evaluate mitigating controls** | Test the design and operation of the compensating controls over the period |
| **6. Test authorization operation** | Inspect samples for approver identity, authority level, timing relative to execution, and supporting review evidence |
| **7. Test access governance** | Test provisioning approvals, recertification completeness, leaver removal, and privileged access reviews |
| **8. Evaluate system information** | Verify the completeness and accuracy of reports used in testing (information produced by the entity) |

#### Deficiency Severity Considerations

Under the PCAOB AS 2201 framework, a control deficiency is evaluated by whether there is a *reasonable possibility* that a misstatement will not be prevented or detected, and the *magnitude* of the potential misstatement. Factors specific to SoD include:

- The nature of the accounts and assertions affected.
- The susceptibility of the related assets to loss or fraud.
- The number and role of users holding the conflict, and whether any are senior management.
- Whether compensating controls exist and operate with sufficient precision.
- Whether actual misstatements or irregularities occurred.
- The interaction among multiple deficiencies.

AS 2201 treats fraud by senior management, whether or not material, as an indicator of a material weakness. A significant SoD deficiency over a key financial reporting process, combined with weak monitoring, can aggregate into a material weakness. When this occurs, the auditor's approach may shift from relying on controls to extended substantive testing.

### Implementation Roadmap

```mermaid
flowchart TD
    A["Map business processes and key risks"] --> B["Identify sensitive functions and permissions"]
    B --> C["Build risk-rated SoD conflict rule set"]
    C --> D["Design roles to avoid built-in conflicts"]
    D --> E["Define delegation of authority matrix and limits"]
    E --> F["Configure workflow approvals and preventive provisioning checks"]
    F --> G["Analyze existing user access against rules"]
    G --> H{"Conflict found?"}
    H -->|"Yes, can be removed"| I["Remediate: remove or redesign access"]
    H -->|"Yes, cannot be removed"| J["Document risk and assign compensating control"]
    H -->|"No"| K["Continuous monitoring and periodic recertification"]
    I --> K
    J --> K
    K --> L{"Violation or red flag detected?"}
    L -->|"No"| K
    L -->|"Yes"| M["Investigate, correct, and perform root-cause analysis"]
    M --> C
```

### Common Pitfalls and Good Practices

| Pitfall | Better Practice |
| --- | --- |
| Assessing SoD by job title only | Analyze effective system permissions and combinations |
| Rule sets that are never updated | Maintain and review the rule set when systems, processes, or organization change |
| Mitigating controls that exist only on paper | Test operation and retain evidence for each documented mitigation |
| Access recertification by reviewers who do not understand the permissions | Present access in business terms and train reviewers |
| Per-document approval limits only | Aggregate by vendor, requester, and time window |
| Unlimited or permanent delegation | Time-bound, logged, and reviewed delegation |
| Approvers who never decline | Monitor approval times and rejection rates, sample supporting evidence |
| Privileged and emergency access outside the SoD framework | Include privileged access in rule sets, monitoring, and post-use review |
| Developers or administrators with production business access | Restrict and monitor, and separate IT from business duties |
| Treating SoD as an IT project only | Assign process owners in the business, with IT as an enabler |
| Ignoring collusion risk | Use rotation, analytics on repeated pairings, surprise audits, and a reliable reporting channel |

### Limitations

- **Collusion** can defeat any separation of duties.
- **Management override** by those with authority to approve exceptions or direct staff is not prevented by SoD alone.
- **Cost and scale:** Small organizations may be unable to fully separate duties and must rely on compensating controls.
- **Rule completeness:** SoD analysis finds only the conflicts the rule set defines. New processes, integrations, and custom transactions can create unmodeled conflicts.
- **System bypass:** Direct database access, interfaces, spreadsheets, and offline processes can bypass system-enforced rules.
- **Operational friction:** Excessive restrictions can encourage workarounds, such as credential sharing.
- **Point-in-time assurance:** Access and authority change continuously. A clean review does not guarantee ongoing compliance.

Behavior of specific systems varies by configuration, version, and vendor, so conclusions should be validated against the actual environment.

**Conclusion**

Segregation of duties and authorization controls reduce fraud opportunity by ensuring that no one person can authorize, record, handle, and reconcile the same transaction, and that approvals come only from properly delegated, independent, and informed individuals. Effective programs map incompatible functions in each cycle, translate them into risk-rated system permission rules, define a clear delegation of authority, test design and operation, and manage unavoidable conflicts with documented, tested compensating controls. They also plan for the residual risks of collusion and management override through analytics, rotation, independent oversight, and reliable reporting channels.

**Related Topics**

- Preventive, detective, and corrective control design
- Management override of controls and journal entry testing
- Delegation of authority framework design and governance
- Access governance, role engineering, and periodic recertification
- Privileged access management and emergency access controls
- Master data governance for vendors, customers, employees, and bank accounts
- Continuous controls monitoring and forensic data analytics
- Collusion schemes: lapping, kickbacks, and bid rigging
- IT general controls and application controls
- Evaluating and aggregating control deficiencies under PCAOB AS 2201 and ISA 265
- Compensating control design for small and resource-constrained entities
- Remediation planning and control retesting