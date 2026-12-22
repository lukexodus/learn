## Billing Schemes and Shell Companies


### Overview and Classification

**Billing schemes** are fraudulent disbursement schemes in which a perpetrator causes the victim organization to issue a payment by submitting an invoice (or other payment request) for goods or services that are fictitious, overstated, or personal in nature. The payment goes to the perpetrator or to an entity the perpetrator controls.

A **shell company** is a legal entity, often with no real operations, employees, or assets, that exists mainly on paper. In billing fraud it serves as the false vendor that receives payment. In the Association of Certified Fraud Examiners (ACFE) Occupational Fraud and Abuse Classification System (the "Fraud Tree"), billing schemes sit here:

- Occupational Fraud
  - Asset Misappropriation
    - Cash
      - Fraudulent Disbursements
        - **Billing Schemes**
          - Shell Company Schemes
          - Non-Accomplice Vendor Schemes (pay-and-return, overbilling)
          - Personal Purchases Schemes

Billing schemes differ from two neighboring categories:

- **Register disbursement schemes** (false refunds and voids) are executed at a point-of-sale terminal and hide inside the register's own totals.
- **Expense reimbursement and payroll schemes** run through employee-facing channels (expense reports, timekeeping) rather than through the accounts payable (AP) vendor channel.

Billing schemes are among the most common and costly categories of asset misappropriation in ACFE studies, and median losses are typically higher than for register or skimming schemes. Exact percentages differ by edition of the ACFE *Report to the Nations*. They are costly partly because they exploit the volume and routine nature of the procure-to-pay cycle and can run for long periods.

### The Procure-to-Pay Cycle and Fraud Entry Points

The standard procure-to-pay (P2P) cycle, and where each scheme type attaches:

| Stage | Legitimate Activity | Fraud Exposure |
| --- | --- | --- |
| Requisition | Department requests goods or services | Fabricated need; splitting to avoid approval |
| Vendor onboarding | Vendor master file record created | Shell company added; fictitious vendor |
| Purchase order (PO) | Authorized commitment to buy | Post-hoc POs; POs to shell entities |
| Receiving | Goods or services accepted | False receiving reports; no actual delivery |
| Invoice processing | Invoice matched to PO and receipt (three-way match) | Fake invoices, inflated invoices, duplicate invoices |
| Approval | Authorized approver releases payment | Self-approval; approval of invoices below review threshold |
| Payment | Check, ACH, or wire released | Payment to perpetrator-controlled bank account or address |
| Reconciliation | Bank and ledger reconciled | Altered or hidden payments |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 360" width="800" height="360" role="img" aria-label="Shell company billing scheme flow (svg_diagram)">
<title>Shell Company Billing Scheme Flow (svg_diagram)</title>
<rect x="0" y="0" width="800" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Shell Company Billing Scheme Flow (svg_diagram)</text>
<rect x="30" y="60" width="150" height="70" rx="8" fill="#fdecea" stroke="#c53030" stroke-width="2" />
<text x="105" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Perpetrator</text>
<text x="105" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Employee with access</text>
<rect x="230" y="60" width="150" height="70" rx="8" fill="#fff8e1" stroke="#b7791f" stroke-width="2" />
<text x="305" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Shell Company</text>
<text x="305" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Registered, no operations</text>
<rect x="430" y="60" width="150" height="70" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="505" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Vendor Master File</text>
<text x="505" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Vendor record added</text>
<rect x="630" y="60" width="140" height="70" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="700" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Invoice Submitted</text>
<text x="700" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">For fictitious goods</text>
<line x1="180" y1="95" x2="228" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<line x1="380" y1="95" x2="428" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<line x1="580" y1="95" x2="628" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<rect x="630" y="170" width="140" height="70" rx="8" fill="#eef7ee" stroke="#2f855a" stroke-width="2" />
<text x="700" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Approval</text>
<text x="700" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Perpetrator or weak review</text>
<rect x="430" y="170" width="150" height="70" rx="8" fill="#eef7ee" stroke="#2f855a" stroke-width="2" />
<text x="505" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Payment Released</text>
<text x="505" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Check or ACH</text>
<rect x="230" y="170" width="150" height="70" rx="8" fill="#fff8e1" stroke="#b7791f" stroke-width="2" />
<text x="305" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Shell Bank Account</text>
<text x="305" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Controlled by perpetrator</text>
<rect x="30" y="170" width="150" height="70" rx="8" fill="#fdecea" stroke="#c53030" stroke-width="2" />
<text x="105" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Funds Extracted</text>
<text x="105" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cash to perpetrator</text>
<line x1="700" y1="130" x2="700" y2="168" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<line x1="630" y1="205" x2="582" y2="205" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<line x1="430" y1="205" x2="382" y2="205" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<line x1="230" y1="205" x2="182" y2="205" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<rect x="30" y="270" width="740" height="70" rx="8" fill="#f5f5f5" stroke="#888888" stroke-width="2" />
<text x="400" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Ledger Effect</text>
<text x="400" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Dr Expense (or Inventory) / Cr Accounts Payable, then Dr Accounts Payable / Cr Cash. Cash leaves; no asset received.</text>
</svg>

### Scheme Taxonomy

#### Shell Company Schemes

In a **shell company scheme**, the perpetrator forms or acquires a legal entity and uses it to bill the employer for goods or services that were never provided, or that were provided at grossly inflated prices.

**Phases:**

1. **Formation.** The perpetrator (or a nominee, relative, or accomplice) registers a business entity, opens a bank account, and obtains a tax identification number. Names often resemble legitimate suppliers or use generic terms such as "Consulting," "Services," or "Solutions."
2. **Vendor onboarding.** The shell is added to the vendor master file. This requires either direct system access, collusion with a master-file clerk, or exploitation of weak onboarding checks.
3. **Invoicing.** The shell submits invoices for amounts that stay below review or approval thresholds. Services and intangibles ("consulting," "maintenance," "marketing") are favored because they leave no physical goods to verify.
4. **Approval and payment.** The perpetrator approves directly, approves through a subordinate, or relies on weak supervisory review.
5. **Extraction.** Funds are withdrawn from the shell's bank account as cash, transferred to personal accounts, or layered through other entities.

**Variants:**

| Variant | Description |
| --- | --- |
| Pure fictitious vendor | Entity has no operations; invoices are wholly fabricated |
| Pass-through shell | Shell buys real goods from a real supplier and resells to the victim at an inflated price, keeping the markup |
| Collusive vendor | A genuine vendor splits kickback or inflated payments with an insider |
| Dormant-vendor reactivation | An inactive vendor record is reactivated and used for false invoices |
| Existing-vendor alteration | Bank details or remit-to address of a real vendor are changed to the perpetrator's |
| Nominee shell | Entity is owned by a relative or friend to avoid conflict-of-interest detection |

**Pass-through shells** are harder to detect because real goods are delivered, and the fraud appears only as an unexplained price premium. They overlap with **conflict-of-interest** (undisclosed related-party) schemes and with corruption.

#### Non-Accomplice Vendor Schemes

In a **non-accomplice vendor scheme**, a real vendor has no knowledge of the fraud. The perpetrator exploits the vendor relationship.

1. **Pay-and-return.** The employee causes a duplicate or overpayment to a legitimate vendor, intercepts the vendor's refund check, and diverts it.
2. **Overpayment and return.** The employee deliberately overpays an invoice (for example, by an extra digit), then contacts the vendor to request a refund payable to a different name or address.
3. **Misdirected payment.** The employee changes the vendor's remit-to address or bank account, redirects the payment to a mailbox or account they control, then restores the original details. Business email compromise (BEC) schemes use the same principle externally.

#### Personal Purchases Schemes

The perpetrator causes the employer to pay for personal goods or services, either by:

- **False invoicing**, in which the perpetrator submits invoices or purchase orders, billed to a real vendor, for items intended for personal use.
- **Purchasing-card (P-card) misuse**, in which personal charges are processed on corporate cards and described as business expenses.
- **Using company accounts** at retailers or utilities for personal consumption.

Common concealment techniques include routing items to a non-business address, miscoding to inventory or supplies accounts, and splitting purchases to stay under review thresholds.

#### Overbilling and Inflated Invoices

An **overbilling scheme** inflates the price or quantity on an otherwise real transaction.

- **Price inflation.** Collusive vendor invoices at above-market rates, with the surplus shared with the insider.
- **Quantity inflation.** Invoice shows more units than delivered; receiving report is falsified.
- **Duplicate billing.** The same invoice is submitted or paid more than once under a slightly changed number, date, or amount.
- **Altered invoices.** A genuine invoice is changed before payment.

### Accounting Mechanics and Financial Statement Effects

**Booking of a fictitious invoice** (non-inventory services):

- Dr Operating Expense (e.g., Consulting Fees); Cr Accounts Payable
- On payment: Dr Accounts Payable; Cr Cash

**Booking of a fictitious invoice** (if disguised as inventory or fixed assets):

- Dr Inventory or Property, Plant and Equipment (PP&E); Cr Accounts Payable
- On payment: Dr Accounts Payable; Cr Cash

**Financial statement effects:**

| Disguise Account | Effect on Statements | Detection Signal |
| --- | --- | --- |
| Operating expense | Expense overstated, income understated, cash lower; no asset created | Unexplained variance vs. budget; unusual vendor in expense category |
| Inventory | Inventory overstated until physical count; shrinkage booked later | Shrinkage spike; phantom receipts |
| PP&E | Asset overstated; depreciation understated; expense deferred | Assets that cannot be located or inspected |
| Prepaid or deferred accounts | Expense deferred; assets overstated | Long-outstanding prepaid with no benefit |
| Cost of Goods Sold (COGS) | Gross margin distorted | Margin anomalies by product or location |

Misappropriation through billing normally *reduces* reported net income, because the cost is expensed. If the cost is capitalized or deferred, income is temporarily *overstated*, creating a secondary financial reporting concern.

**Example**

A purchasing manager creates "Apex Facility Solutions LLC" and submits invoices of $4,900 monthly for "building maintenance consulting." The company's invoice approval threshold for the manager's own authority is $5,000.

- Monthly entry: Dr Maintenance Expense $4,900; Cr Accounts Payable $4,900
- Payment entry: Dr Accounts Payable $4,900; Cr Cash $4,900
- Annual loss: 12 × $4,900 = $58,800

The loss in a repeated scheme with $n$ periods and invoice amounts $a_t$ is:

$$L = \sum_{t=1}^{n} a_t$$

If the perpetrator also receives a share $s$ of overbilled amounts from a collusive vendor, the personal gain is:

$$G = s \sum_{t=1}^{n} (a_t - m_t)$$

where $m_t$ is the market-reasonable value of goods or services for period $t$. [Inference] The market value $m_t$ is usually estimated, so the overbilling component of loss is an estimate that can be challenged.

### Process Flow with Fraud Points and Controls

```mermaid
flowchart TD
    A["Vendor request or onboarding"] --> B{"Independent vendor validation?"}
    B -- "No" --> C["FRAUD POINT: shell added to vendor master"]
    B -- "Yes" --> D["Verify TIN, address, bank account, ownership"]
    C --> E["Invoice received"]
    D --> E
    E --> F{"Three-way match: PO, receipt, invoice?"}
    F -- "No match or no PO" --> G["FRAUD POINT: manual override or after-the-fact PO"]
    F -- "Match" --> H{"Receiving by independent party?"}
    G --> I{"Approval by someone other than requester?"}
    H -- "No" --> J["FRAUD POINT: false receiving report"]
    H -- "Yes" --> I
    J --> I
    I -- "No" --> K["FRAUD POINT: self-approval"]
    I -- "Yes" --> L["Payment released"]
    K --> L
    L --> M{"Post-payment analytics and vendor review?"}
    M -- "No" --> N["Scheme continues undetected"]
    M -- "Yes" --> O["Investigate flagged vendors and payments"]
```

### Red Flags

**Vendor master file red flags**

- Vendor address matches an employee's address, a PO box, a mail-drop, or a residential address
- Vendor phone number or bank account matches an employee's
- Vendor has no website, no physical presence, no online footprint, or a recently registered domain
- Vendor name is generic, has unusual initials, or closely resembles a known legitimate supplier
- Vendor TIN is missing, invalid, shared with another vendor, or fails a government validation check
- Vendor was added shortly before large payments and by a user who does not normally maintain the master file
- Vendor bank details were changed shortly before a payment
- Duplicate or near-duplicate vendor records (same bank account under different names)

**Invoice and payment red flags**

- Invoice numbers are sequential with no gaps, which suggests the vendor has no other customers
- Invoice amounts consistently just below an approval threshold
- Round-dollar invoices, or invoices with identical amounts at regular intervals
- Missing details: no PO number, no line-item description, no contact information
- Services described vaguely ("consulting," "miscellaneous," "administration")
- Invoices without receiving reports or without evidence of deliverables
- Payment promptly processed, expedited, or hand-delivered
- Vendor paid by a single approver every time
- Increased spending with one vendor not explained by business volume

**Behavioral red flags**

- Employee closely controls interaction with a particular vendor
- Employee resists rotation, vacation, or delegation of vendor-related duties
- Procurement staff living beyond known means
- Undisclosed relationships with vendors, or failure to complete conflict-of-interest declarations
- Complaints from legitimate vendors about delayed or misdirected payments

### Detection: Data Analytics

**Core tests**

| Test | Logic | Indicator |
| --- | --- | --- |
| Vendor-employee match | Join vendor master to HR file on address, phone, bank account, TIN, email | Related-party or shell |
| Duplicate vendor detection | Fuzzy match on name, address, bank account | Cloned or fictitious vendors |
| Duplicate payment test | Same vendor, amount, and date or invoice number | Duplicate billing or pay-and-return |
| Benford's Law analysis | Compare first-digit distribution of invoice amounts to expected | Fabricated amounts |
| Threshold clustering | Invoice amounts just below approval limit | Approval avoidance |
| Sequential invoice test | Vendor invoices with consecutive numbers | Single-customer vendor |
| Round-amount test | Frequency of round-dollar invoices per vendor | Fabricated billing |
| Vendor with no PO or receipt | Payments without matching documents | Bypassed controls |
| Master file change log | Bank and address changes followed by payment | Diversion |
| Vendor concentration | Spend share per approver and vendor | Collusion or captured process |
| Dormant vendor reactivation | Vendors with long inactivity then sudden payments | Reactivated shell |
| Weekend and holiday posting | Invoices entered or approved outside business hours | Override activity |
| Time-to-pay analysis | Abnormally fast payment cycle | Preferential treatment |

**Benford's Law.** For naturally occurring numbers spanning several orders of magnitude, the expected frequency of leading digit $d$ is:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \quad d \in \{1,2,\dots,9\}$$

Fabricated invoices often depart from this distribution. [Inference] Benford's Law is a screening tool: it applies poorly to small datasets, amounts bounded by policy, or data generated by fixed price lists, so deviations need follow-up rather than treatment as proof.

**Example**

SQL to match the vendor master file with the employee file (PostgreSQL syntax; table and column names are illustrative):

```sql
SELECT
    v.vendor_id,
    v.vendor_name,
    e.employee_id,
    e.employee_name,
    CASE
        WHEN v.bank_account = e.bank_account THEN 'BANK ACCOUNT'
        WHEN UPPER(TRIM(v.address)) = UPPER(TRIM(e.address)) THEN 'ADDRESS'
        WHEN v.phone = e.phone THEN 'PHONE'
        WHEN v.tin = e.ssn THEN 'TIN/SSN'
    END AS match_type
FROM vendor_master v
JOIN employee_master e
  ON v.bank_account = e.bank_account
  OR UPPER(TRIM(v.address)) = UPPER(TRIM(e.address))
  OR v.phone = e.phone
  OR v.tin = e.ssn;
```

Python for a Benford first-digit comparison:

```python
import numpy as np
import pandas as pd

amounts = pd.Series([4900, 4850, 4975, 4920, 1250, 310, 4890, 4960, 2200, 4930])

first_digit = amounts.astype(str).str[0].astype(int)
observed = first_digit.value_counts(normalize=True).reindex(range(1, 10), fill_value=0)
expected = pd.Series({d: np.log10(1 + 1 / d) for d in range(1, 10)})

result = pd.DataFrame({
    "observed": observed.round(3),
    "expected": expected.round(3),
    "diff": (observed - expected).round(3),
})
print(result)
```

**Output**

| digit | observed | expected | diff |
| --- | --- | --- | --- |
| 1 | 0.1 | 0.301 | -0.201 |
| 2 | 0.1 | 0.176 | -0.076 |
| 3 | 0.1 | 0.125 | -0.025 |
| 4 | 0.7 | 0.097 | 0.603 |
| 5 | 0.0 | 0.079 | -0.079 |
| 6 | 0.0 | 0.067 | -0.067 |
| 7 | 0.0 | 0.058 | -0.058 |
| 8 | 0.0 | 0.051 | -0.051 |
| 9 | 0.0 | 0.046 | -0.046 |

The heavy concentration at leading digit 4 reflects invoices clustered just below a $5,000 threshold. [Inference] With only ten observations the result is illustrative, and a real test would use a much larger sample and a formal goodness-of-fit statistic, such as the chi-square test or mean absolute deviation (MAD).

### Investigation Procedures

1. **Preserve evidence.** Secure vendor master file audit logs, AP ledger, payment records, email, and approval workflows. Freeze changes where possible, preserve backups, hash exports, and document chain of custody.
2. **Scope the exposure.** Define the period, vendors, approvers, and cost centers. Identify the likely scheme variant before testing.
3. **Run population-level analytics** (see the test table) to produce a prioritized vendor and payment list.
4. **Validate the vendor.**
   - Check the legal registration and status with the relevant government registry.
   - Confirm physical existence through site visits or independent address checks.
   - Obtain public records: business licenses, incorporation filings, beneficial ownership information where available.
   - Compare against employee data, conflict-of-interest declarations, and known relatives.
5. **Trace the money.** Follow payments to the receiving bank account. Obtain bank records through the organization's own records, subpoena, or law enforcement processes. Identify account signatories and downstream transfers.
6. **Test performance.** Determine whether goods or services were delivered. Interview requesting departments. Inspect inventory, assets, or deliverables, and verify through independent third parties.
7. **Quantify the loss.** Separate payments to fictitious vendors (full amount is loss) from overbilled real transactions (loss is the excess over fair value). Document methodology.
8. **Interview.** Interview process owners and witnesses first, and the subject last. Use open questions and obtain statements consistent with local law. Counsel should review labor, privacy, and union constraints, which vary by jurisdiction.
9. **Report and remediate.** Prepare a findings report that separates facts from inferences. Consider law enforcement referral, civil recovery, insurance and fidelity bond notice within the policy's time limits, and disclosure obligations to auditors or regulators.

### Controls

| Control | Type | Addresses |
| --- | --- | --- |
| Segregation of duties among vendor setup, PO creation, receiving, invoice approval, and payment | Preventive | Single-person control of the cycle |
| Independent vendor master file maintenance, with dual approval for new vendors and changes | Preventive | Shell insertion, bank-detail diversion |
| Vendor validation: TIN match, registry check, address verification, callback to known contact | Preventive | Fictitious vendors |
| Three-way match (PO, receiving report, invoice) enforced by the system | Preventive | Fake, duplicate, and inflated invoices |
| Callback verification of bank-detail changes using independently sourced contact information | Preventive | Misdirected payments, BEC |
| Approval limits by role, with no self-approval and no split-purchase workarounds | Preventive | Threshold avoidance |
| Conflict-of-interest declarations and periodic vendor-relationship attestations | Preventive | Nominee and related-party shells |
| Periodic review of vendor master file for dormant, duplicate, and incomplete records | Detective | Reactivated and cloned vendors |
| Continuous analytics on AP data, including matching to HR data | Detective | Related-party vendors, duplicates |
| Review of change logs for master file edits | Detective | Unauthorized changes |
| Budget-to-actual variance analysis by vendor and cost center | Detective | Unexplained spend growth |
| Mandatory vacation and rotation for procurement and AP staff | Detective | Schemes that require continuous concealment |
| Anonymous reporting hotline | Detective | Tips, historically the most common detection method for occupational fraud |
| Right-to-audit clauses and periodic vendor audits | Detective | Pass-through shells, overbilling |

Controls alter perpetrator behavior. When vendor onboarding becomes stricter, perpetrators shift toward altering existing vendors, collusion with real suppliers, or splitting invoices. Control design should be reviewed regularly.

### Sector Variations

| Setting | Typical Variant |
| --- | --- |
| Construction and facilities | Inflated change orders, phantom subcontractors, pass-through contractors |
| Government and public sector | Shell contractors on small-purchase thresholds, bid-splitting |
| Healthcare | Phantom consultants, kickback-driven overbilling, fictitious equipment maintenance |
| Technology and professional services | Vague "consulting" or "licensing" invoices from shell vendors |
| Retail and distribution | Pass-through suppliers, inventory-disguised billing |
| Nonprofit and education | Grant-funded phantom vendors, weak board review |
| Financial institutions | Shell vendors in outsourcing and marketing spend |

### Accounting and Audit Considerations

- **Fraud risk assessment.** Auditing standards, such as AS 2110 / ISA 315 and AS 2401 / ISA 240, require auditors to consider fraud risk factors, including opportunities created by weak vendor and disbursement controls. Specific procedure requirements vary by standard and jurisdiction.
- **Substantive procedures.** Confirm significant vendor balances, test unusual journal entries and manual overrides, and perform search-for-unrecorded-liabilities procedures. Compare vendor addresses and bank accounts with employee data.
- **Internal control over financial reporting.** Weaknesses in vendor master file maintenance or segregation of duties in P2P may indicate a control deficiency, and, depending on magnitude and likelihood, a significant deficiency or material weakness.
- **Capitalization risk.** Misappropriated amounts hidden in PP&E or inventory can overstate assets and delay expense recognition, so asset existence testing is relevant.
- **Distinguishing misappropriation from corruption.** Billing schemes in which the vendor is a willing participant and the insider receives a kickback overlap with corruption schemes. The difference lies in who receives the benefit and whether the entity is a true counterparty.

### Distinguishing Related Schemes

| Feature | Shell Company | Non-Accomplice Vendor | Personal Purchases | Kickback / Overbilling |
| --- | --- | --- | --- | --- |
| Real vendor? | No | Yes | Yes | Yes |
| Vendor knows of fraud? | N/A (perpetrator-controlled) | No | No | Yes |
| Goods or services delivered? | Usually none | Yes (overpaid or diverted) | Yes (to perpetrator) | Yes (at inflated price) |
| Beneficiary | Perpetrator via shell account | Perpetrator via diverted refund | Perpetrator via items | Perpetrator via kickback |
| Primary evidence | Vendor-employee links, bank trace | Refund diversion, duplicate payments | Delivery address, item type | Price comparison, side payments |

**Key Points**

- A billing scheme causes the employer to pay for goods or services that are fictitious, inflated, or personal. The payment moves through the normal accounts payable channel.
- Shell company schemes depend on getting a fictitious vendor into the vendor master file and getting its invoices approved. Vendor onboarding and approval controls are therefore the main defense.
- Services and intangible items are favored for fictitious invoices because no physical goods need to be produced.
- The strongest detective evidence links vendor attributes (address, bank account, phone, TIN) to employee data and traces payments to their final recipient.
- Pass-through shells and collusive vendors are harder to detect because goods arrive. Price benchmarking and independent verification of delivery help.
- Statistical tests, such as Benford's Law and threshold clustering, only produce leads. Each flagged item needs documentary and third-party confirmation.
- Behavior and system configuration vary by organization and ERP platform, so verify how a specific system records vendor changes and approvals.

**Conclusion**

Billing schemes and shell companies exploit the routine nature of the procure-to-pay cycle. A perpetrator who can add a vendor, generate invoices, and approve payment can divert funds for long periods while the transactions appear ordinary. Effective defense combines segregation of duties, rigorous vendor validation, enforced three-way matching, and continuous analytics that connect vendor, employee, and bank data. Investigators should corroborate analytic leads with registry checks, bank tracing, and independent verification of delivery.

**Related Topics**

- Check tampering and forged endorsement schemes
- Payroll and ghost employee schemes
- Expense reimbursement schemes
- Purchasing card (P-card) fraud
- Kickback and bid-rigging schemes
- Conflict-of-interest and related-party transactions
- Vendor master file governance and data quality
- Business email compromise and vendor payment diversion
- Benford's Law and digital analysis in forensic accounting
- Bank record tracing and net worth analysis
- Beneficial ownership and corporate transparency regimes