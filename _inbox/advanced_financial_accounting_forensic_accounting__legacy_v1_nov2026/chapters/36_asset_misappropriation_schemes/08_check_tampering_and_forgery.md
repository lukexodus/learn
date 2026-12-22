## Check Tampering and Forgery


### Overview and Classification

**Check tampering** is a category of fraudulent disbursement scheme in which a perpetrator takes physical control of a check, or of the process that produces checks, and converts the employer's funds to personal use. Unlike billing or payroll schemes, which cause the employer to issue a check that appears legitimate, check tampering relies on **forging, altering, intercepting, or fabricating** the payment instrument itself.

A **check** (or *cheque*) is a negotiable instrument: a written, unconditional order from a drawer to a drawee bank to pay a fixed sum to a named payee or to bearer on demand. Four roles matter in every check transaction:

- **Drawer (maker):** the account holder who issues the check
- **Payee:** the party named to receive payment
- **Drawee (payor bank):** the bank that holds the drawer's account and pays the check
- **Depositary (collecting) bank:** the bank where the payee or a later holder deposits the check

In the Association of Certified Fraud Examiners (ACFE) Occupational Fraud and Abuse Classification System (the "Fraud Tree"), check tampering sits here:

- Occupational Fraud
  - Asset Misappropriation
    - Cash
      - Fraudulent Disbursements
        - **Check and Payment Tampering**
          - Forged Maker
          - Forged Endorsement
          - Altered Payee
          - Authorized Maker (the signer is authorized but issues the check for a fraudulent purpose)
          - Concealed Checks

Check tampering is distinguished from neighboring categories:

- **Billing schemes** cause a legitimate check to be issued against a false invoice. The instrument itself is genuine.
- **Payroll schemes** route compensation through the payroll channel.
- **Cash larceny** takes cash that has been received, and does not involve an instrument.
- **External check fraud** (counterfeit checks, stolen checks, and account takeover by outsiders) uses the same instrument types but has a different perpetrator profile. Many control and recovery concepts overlap.

Check tampering historically represents a smaller share of occupational fraud cases than billing or corruption, and median loss per case varies by edition of the ACFE *Report to the Nations*. Declining check usage has reduced incidence in some sectors, but fraud migrates to **electronic payments** (ACH, wire, virtual cards), where the same control logic applies. Many organizations still issue checks for vendor, payroll, refund, and legal payments, and the instrument remains an attractive target because it can be altered, intercepted, or cashed with minimal verification.

### The Check Lifecycle and Fraud Entry Points

| Stage | Legitimate Activity | Fraud Exposure |
| --- | --- | --- |
| Stock acquisition | Blank check stock is ordered and stored | Theft of blank stock; ordering duplicate stock |
| Preparation | Accounts payable (AP) or payroll prepares the check | Prepared for fictitious payee; amount altered at preparation |
| Signature | Authorized signer signs, or a signature plate or image applies it | Forged signature; signature stamp misuse; pre-signed blank checks |
| Mailing and distribution | Check is mailed or delivered to the payee | Interception before delivery; redirection to a different address |
| Endorsement | Payee endorses the back | Forged or missing endorsement |
| Deposit and clearing | Depositary bank presents to the drawee bank | Deposit to an unauthorized account; deposit by the perpetrator |
| Payment and posting | Drawee bank pays; entity records disbursement | Posting to wrong account; disbursement recorded to a false payee |
| Bank reconciliation | Entity reconciles bank statement to the cash ledger | Altered or withheld statements; unreconciled items; manipulation of the reconciliation |
| Record retention | Cancelled checks, images, and records retained | Destruction or alteration of returned items |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img" aria-label="Check lifecycle and fraud entry points (svg_diagram)">
<title>Check Lifecycle and Fraud Entry Points (svg_diagram)</title>
<rect x="0" y="0" width="800" height="400" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Check Lifecycle and Fraud Entry Points (svg_diagram)</text>
<rect x="20" y="55" width="140" height="62" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="90" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Blank Stock</text>
<text x="90" y="101" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Stored and ordered</text>
<rect x="180" y="55" width="140" height="62" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="250" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Preparation</text>
<text x="250" y="101" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Payee and amount set</text>
<rect x="340" y="55" width="140" height="62" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="410" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Signature</text>
<text x="410" y="101" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Authorized signer</text>
<rect x="500" y="55" width="140" height="62" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="570" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Mail / Delivery</text>
<text x="570" y="101" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">To the payee</text>
<rect x="660" y="55" width="120" height="62" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="720" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Endorse / Deposit</text>
<text x="720" y="101" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">By holder</text>
<line x1="160" y1="86" x2="178" y2="86" stroke="#444444" stroke-width="2" marker-end="url(#arr6)" />
<line x1="320" y1="86" x2="338" y2="86" stroke="#444444" stroke-width="2" marker-end="url(#arr6)" />
<line x1="480" y1="86" x2="498" y2="86" stroke="#444444" stroke-width="2" marker-end="url(#arr6)" />
<line x1="640" y1="86" x2="658" y2="86" stroke="#444444" stroke-width="2" marker-end="url(#arr6)" />
<rect x="20" y="160" width="140" height="62" rx="8" fill="#fdecea" stroke="#c53030" stroke-width="2" />
<text x="90" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Theft of Stock</text>
<text x="90" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Unlocked storage</text>
<rect x="180" y="160" width="140" height="62" rx="8" fill="#fdecea" stroke="#c53030" stroke-width="2" />
<text x="250" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Fictitious Payee</text>
<text x="250" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Altered amount</text>
<rect x="340" y="160" width="140" height="62" rx="8" fill="#fdecea" stroke="#c53030" stroke-width="2" />
<text x="410" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Forged Maker</text>
<text x="410" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Or pre-signed checks</text>
<rect x="500" y="160" width="140" height="62" rx="8" fill="#fdecea" stroke="#c53030" stroke-width="2" />
<text x="570" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Interception</text>
<text x="570" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Redirected or cashed</text>
<rect x="660" y="160" width="120" height="62" rx="8" fill="#fdecea" stroke="#c53030" stroke-width="2" />
<text x="720" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Forged Endorse.</text>
<text x="720" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Or altered payee</text>
<line x1="90" y1="117" x2="90" y2="158" stroke="#c53030" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr6)" />
<line x1="250" y1="117" x2="250" y2="158" stroke="#c53030" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr6)" />
<line x1="410" y1="117" x2="410" y2="158" stroke="#c53030" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr6)" />
<line x1="570" y1="117" x2="570" y2="158" stroke="#c53030" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr6)" />
<line x1="720" y1="117" x2="720" y2="158" stroke="#c53030" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr6)" />
<rect x="20" y="255" width="760" height="62" rx="8" fill="#fff8e1" stroke="#b7791f" stroke-width="2" />
<text x="400" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Concealment Layer</text>
<text x="400" y="303" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Altered ledger, miscoded disbursement, withheld statements, or manipulated bank reconciliation</text>
<rect x="20" y="335" width="760" height="48" rx="8" fill="#eef7ee" stroke="#2f855a" stroke-width="2" />
<text x="400" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Detective layer: independent bank reconciliation, positive pay, and review of cancelled check images</text>
</svg>

### Scheme Taxonomy

#### Forged Maker Schemes

In a **forged maker scheme**, an employee who is not authorized to sign the check signs it with the signature of an authorized signer, or applies the signer's signature through a stamp, plate, or electronic image.

Typical elements:

1. Gaining access to **blank check stock**, a **signature stamp or plate**, or an electronic **signature image** held in the payment system
2. Preparing the check to a payee the perpetrator controls (the perpetrator, an accomplice, a shell company, or a cash-equivalent payee)
3. Applying the forged signature
4. Negotiating the check through a personal account, a check casher, or an accomplice's account

Variants:

| Variant | Description |
| --- | --- |
| Hand-forged signature | Perpetrator copies the authorized signer's signature |
| Signature stamp or plate misuse | Perpetrator uses a physical or electronic facsimile signature without authority |
| Pre-signed blank checks | A signer signs blank checks in advance for convenience, and a subordinate fills them in |
| Rubber-stamp signing | A second signer countersigns checks without review |
| Dormant or closed account checks | Checks are drawn on accounts with little monitoring |
| Sequence-gap checks | Checks are taken from the end of a stock sequence or from voided ranges, where gaps are less likely to be noticed |

#### Forged Endorsement Schemes

In a **forged endorsement scheme**, a check made out to a legitimate payee is intercepted and cashed or deposited by the perpetrator, who signs the payee's name (or a variation) on the back.

Common patterns:

- **Interception of outgoing checks** before delivery to a vendor, customer, or employee
- **Interception of refund or rebate checks** (for example, overpayments returned to the entity by vendors, or customer refunds)
- **Cashing of incoming customer checks** by a cashier or mailroom employee, with a false endorsement in the entity's name (which blurs into skimming and lapping, depending on the treatment of the receivable)
- **Redirection through address changes**, where the perpetrator changes the payee address in the master file so the check is mailed to a location the perpetrator controls
- **Intercepted payroll checks**, including undelivered or unclaimed paychecks

**Distinguishing feature:** the check was legitimately issued to a real payee, and the fraud occurs after issuance. The entity's books record a normal disbursement, and the shortfall surfaces later as a vendor complaint, an unreconciled payable, or a bank dispute.

#### Altered Payee Schemes

In an **altered payee scheme**, the perpetrator changes the name of the payee on a check that has already been prepared or signed, or intercepts a legitimate check and re-directs it by altering the payee line.

Methods:

- **Erasure or chemical alteration** (washing) of the original payee, followed by rewriting
- **Overwriting** an ambiguous payee, where the original name was left short enough to be extended (for example, adding text to a short name)
- **Adding a second payee** or an "or" or "and/or" designation
- **Inserting a payee** on a check left with the payee line blank
- **Changing the payee in the accounting system** after the check is printed, so that the ledger and the physical check disagree
- **Digital alteration** of check images in electronic workflows, where relevant controls are weak

Related alteration of **amounts** is also seen: a perpetrator may raise a printed or handwritten amount, adding digits or words to the legal line and numeric box. Software-printed checks with consistent fonts reduce, but do not eliminate, this risk.

#### Authorized Maker Schemes

In an **authorized maker scheme**, the person who signs the check has genuine authority, but issues it for a fraudulent purpose. No signature is forged. The perpetrator is typically an owner, executive, or authorized signer who uses the account for personal benefit.

Examples:

- Checks written to the signer or to the signer's personal creditors, and recorded as business expenses
- Checks to a fictitious or related payee, signed and approved by the same person
- Large checks issued under a single-signer arrangement with no second review
- Use of an authorized second signature that is obtained by deception or pressure

Because the signature is authentic, signature-verification controls do not detect these schemes. Detection relies on approval review, payee analysis, supporting documents, and independent oversight.

#### Concealed Check Schemes

In a **concealed check scheme**, the perpetrator conceals the disbursement from the reviewer rather than concealing the signature.

Variants:

- **Intercepted and withheld statements:** the perpetrator controls delivery or review of the bank statement and removes cancelled check images
- **Check theft and concealment during reconciliation:** the perpetrator prepares the reconciliation and records outstanding or voided entries to hide the stolen item
- **Voided check recording:** the check is written, the ledger entry is voided or deleted, and the physical check is cashed anyway
- **Reversing entries and recoding:** the disbursement is later reclassified to an expense or payable account so the original cash entry looks routine
- **Skipping check numbers:** missing numbers are not investigated because no one reconciles the number sequence

#### Related Instrument Schemes

| Scheme | Description |
| --- | --- |
| **Check kiting** | Moving funds between accounts at different banks to exploit the float, creating the appearance of a balance. This is generally a banking or financial fraud scheme, but it can be used within an organization to conceal a shortage. |
| **Counterfeit checks** | Fabrication of check stock using the entity's account and routing numbers. Often external, but insiders can supply account data. |
| **Remote deposit capture duplicate presentment** | The same check is deposited more than once, by image, at different institutions. |
| **Third-party or two-party check cashing** | A check payable to one party is endorsed and cashed by another. |
| **Cash-out of incoming customer checks** | A cashier or mail clerk diverts incoming checks (skimming or lapping variants). |
| **Unclaimed or stale-dated checks** | Perpetrator retains and cashes checks that were never negotiated, or reissues voided items. |
| **Electronic payment diversion** | Changing bank details for ACH or wire payments to a perpetrator-controlled account. The same logic as altered payee schemes. |

### Accounting Mechanics and Financial Statement Effects

**A routine check disbursement:**

- On issuance: Dr Accounts Payable (or Expense); Cr Cash

**Concealment variants and their entries:**

| Scheme | Typical Ledger Treatment | Effect |
| --- | --- | --- |
| Forged maker to fictitious payee | Dr Expense (or Accounts Payable); Cr Cash | Expense overstated; cash lower |
| Forged endorsement of a legitimate payee check | Dr Accounts Payable; Cr Cash | Payable cleared but the vendor is unpaid; vendor complaint or aged payable follows |
| Altered payee | Ledger shows the original payee; the bank pays a different payee | Mismatch between ledger and cancelled check image |
| Voided-in-ledger check | Original entry reversed (Dr Cash; Cr Expense or Payable) while the bank cashes the check | Book cash overstated relative to bank cash; reconciling difference |
| Cashed incoming customer check | Dr Cash is never recorded; or Cr Accounts Receivable is recorded against a later receipt (lapping) | Receivable or revenue understated or misstated |

**Example**

A bookkeeper with access to unsigned check stock and a signature stamp issues a check for $4,200 to "R&B Maintenance," a name the bookkeeper uses to open a personal business account.

- On issuance: Dr Repairs and Maintenance Expense $4,200; Cr Cash $4,200
- The payee is not a known vendor, so the bank reconciliation shows an unexplained cleared check
- If the bookkeeper also prepares the reconciliation, the item may be matched to the ledger without verifying payee or invoice

For a scheme that runs over $n$ checks with amounts $a_t$, the loss is:

$$L = \sum_{t=1}^{n} a_t$$

For a forged endorsement scheme in which the vendor was owed the amount, the real economic loss to the entity may be **the amount of the check** (the entity must re-pay the vendor) minus any recovery from the banks. Recovery depends on bank liability rules and timeliness of notice, which differ by jurisdiction and account agreement.

$$L_{net} = \sum_{t=1}^{n} a_t - R_{bank} - R_{perp}$$

where $R_{bank}$ is the amount recovered from the drawee or depositary bank, and $R_{perp}$ is the amount recovered from the perpetrator. [Inference] Bank liability depends on the entity's reconciliation diligence, bank agreement terms, and applicable law (for example, the Uniform Commercial Code in the United States, which includes rules on timely examination of statements and on comparative negligence). Counsel should assess the position.

### Process Flow with Fraud Points and Controls

```mermaid
flowchart TD
    A["Payment request approved"] --> B{"Blank stock secured and numbered; signature plates controlled?"}
    B -- "No" --> C["FRAUD POINT: stock theft or unauthorized signing"]
    B -- "Yes" --> D["Check prepared from approved payable only"]
    C --> D
    D --> E{"Dual signature or system release with no pre-signed blanks?"}
    E -- "No" --> F["FRAUD POINT: forged maker or authorized maker abuse"]
    E -- "Yes" --> G["Check delivered or mailed"]
    F --> G
    G --> H{"Delivered by someone independent of preparer; address validated?"}
    H -- "No" --> I["FRAUD POINT: interception, address change, forged endorsement"]
    H -- "Yes" --> J["Check presented to bank"]
    I --> J
    J --> K{"Positive pay and payee match validated at bank?"}
    K -- "No" --> L["FRAUD POINT: altered or counterfeit check is paid"]
    K -- "Yes" --> M["Bank statement received"]
    L --> M
    M --> N{"Reconciliation by independent person with image review?"}
    N -- "No" --> O["Scheme continues undetected"]
    N -- "Yes" --> P["Exceptions investigated; notice to bank within contract deadline"]
```

### Red Flags

**Check stock and number-sequence red flags**

- Missing check numbers, duplicate numbers, or checks out of sequence
- Blank check stock stored in unlocked or unmonitored places
- Voided checks not retained, or voided checks that do not appear on the voids register
- Checks printed outside the normal cycle, or manual checks issued with weak support
- Signature plates or stamps not under dual control or logged out

**Cancelled check image red flags**

- Payee names that differ from the ledger, or payee names that appear altered or smudged
- Endorsements that do not match the payee, or that contain only a stamp or a signature unrelated to the payee
- Second endorsements or endorsements by a third party on a payee check
- Deposits to an account at a bank unrelated to the payee's known bank
- Signatures that are inconsistent, traced, or appear in a different pen, tone, or pressure
- Checks signed by someone not on the authorized signer list
- Amounts or dates that appear overwritten or in a different font from the rest of the check

**Reconciliation and ledger red flags**

- Reconciliations that are late, unsigned, or prepared by the same person who prepares or signs checks
- Unusual reconciling items that are carried forward for months
- Voided or reversed disbursement entries just before month-end
- Disbursements coded to rarely used or vague accounts
- Vendor complaints about unpaid invoices that the ledger shows as paid
- Checks payable to cash, to the signer, or to a new payee with no vendor record
- Check payments to a payee at an address matching an employee

**Behavioral red flags**

- A finance or AP employee who insists on keeping the checkbook, the signature stamp, or the bank statements
- Refusal to take vacations or rotate duties
- Reluctance to allow others to open the bank mail
- Lifestyle that exceeds pay, or known financial pressure
- A signer who regularly signs stacks of checks without reviewing support

### Detection: Data Analytics and Forensic Examination

| Test | Logic | Indicator |
| --- | --- | --- |
| Check sequence analysis | List gaps and duplicates in check numbers for each account | Missing or hidden checks |
| Payee-to-vendor-master match | Compare check payee names to the approved vendor master file | Payee with no vendor record |
| Payee-to-employee match | Compare payee names, addresses, and bank data to employee records | Related-party payee |
| Ledger-to-bank payee comparison | Compare payee in the ledger to payee on the cashed check image | Altered payee |
| Amount comparison | Compare ledger amount to cleared amount | Altered amount |
| Signer authorization test | Compare signer on each check to the authorized signer list at the date | Unauthorized signer |
| Endorsement analysis | Review back images for endorsement patterns, bank of first deposit, and third-party endorsements | Forged endorsement |
| Same-account deposit concentration | Group cashed checks by depositary account | Multiple payees deposited into one account |
| Round-dollar and threshold clustering | Distribution of check amounts near signing or review limits | Approval avoidance |
| Voided check analysis | Compare void register to bank clearing | Voided in ledger but paid |
| Stale and unclaimed items | List checks outstanding beyond policy period | Retained or reissued checks |
| Benford's Law analysis | First-digit distribution of check amounts | Possible fabrication |
| Duplicate check analysis | Same payee, amount, and date window | Duplicate or re-issued checks |
| Weekend and after-hours check creation | Check creation timestamps outside normal hours | Override activity |
| Address change analysis | Payee address edits followed by check issuance | Redirection |
| Dormant account activity | Review of accounts with low volume and few reviewers | Concealed disbursement channels |

**Forensic document examination.** A **questioned document examiner** can compare disputed signatures to known specimens (exemplars), and can assess alterations, erasures, and the age and type of ink or printing method. General principles:

- Genuine signatures show natural variation, while simulated or traced signatures often show hesitation, tremor, or unnatural uniformity.
- Obtain multiple authentic exemplars, written under comparable conditions, because a single exemplar is weak.
- Handle original documents with care to preserve fingerprints, indented writing, and alteration marks.
- Conclusions are expressed as degrees of confidence. [Inference] Examiner conclusions are opinions subject to challenge, and their weight in court varies by jurisdiction.

**Outlier scoring.** A robust alternative to a standard z-score is the modified z-score based on the median and the median absolute deviation (MAD):

$$M_i = \frac{0.6745\,(x_i - \tilde{x})}{\mathrm{MAD}}$$

where $\mathrm{MAD} = \mathrm{median}(|x_i - \tilde{x}|)$. A common screening convention flags $|M_i| > 3.5$. [Inference] That cutoff is a convention for screening, not proof, and it behaves poorly with very small peer groups or when MAD is near zero.

**Example**

SQL to find gaps in check numbers within one bank account (PostgreSQL syntax; table and column names are illustrative):

```sql
WITH numbered AS (
    SELECT
        account_id,
        check_number,
        LEAD(check_number) OVER (
            PARTITION BY account_id ORDER BY check_number
        ) AS next_number
    FROM issued_checks
    WHERE account_id = 'OPERATING-001'
)
SELECT
    account_id,
    check_number + 1       AS gap_start,
    next_number - 1        AS gap_end,
    next_number - check_number - 1 AS missing_count
FROM numbered
WHERE next_number IS NOT NULL
  AND next_number - check_number > 1
ORDER BY gap_start;
```

SQL to compare ledger payee to the payee shown on the cleared check image, along with a payee-not-in-vendor-master test (table and column names are illustrative, and the cleared payee is assumed to be captured by image review or bank data):

```sql
SELECT
    l.check_number,
    l.ledger_payee,
    b.cleared_payee,
    l.amount AS ledger_amount,
    b.cleared_amount
FROM check_ledger l
JOIN bank_cleared_items b
  ON b.account_id   = l.account_id
 AND b.check_number = l.check_number
WHERE UPPER(TRIM(l.ledger_payee)) <> UPPER(TRIM(b.cleared_payee))
   OR l.amount <> b.cleared_amount
   OR NOT EXISTS (
        SELECT 1
        FROM vendor_master v
        WHERE UPPER(TRIM(v.vendor_name)) = UPPER(TRIM(b.cleared_payee))
   )
ORDER BY l.check_number;
```

Python (pandas) to flag checks by an unauthorized signer and clustered just below a signing threshold (data are illustrative):

```python
import pandas as pd

LIMIT = 5000
authorized = {"M. Alvarez", "T. Okafor"}

df = pd.DataFrame({
    "check_no": [1001, 1002, 1003, 1004, 1005, 1006],
    "signer":   ["M. Alvarez", "T. Okafor", "J. Smith", "M. Alvarez", "T. Okafor", "J. Smith"],
    "amount":   [1250.00, 4950.00, 4900.00, 310.00, 4980.00, 4975.00],
})

df["unauthorized_signer"] = ~df["signer"].isin(authorized)
df["near_limit"] = df["amount"].between(0.95 * LIMIT, LIMIT, inclusive="left")
df["flag"] = df["unauthorized_signer"] | df["near_limit"]

print(df[df["flag"]])
```

**Output**

| check_no | signer | amount | unauthorized_signer | near_limit | flag |
| --- | --- | --- | --- | --- | --- |
| 1002 | T. Okafor | 4950.00 | False | True | True |
| 1003 | J. Smith | 4900.00 | True | True | True |
| 1005 | T. Okafor | 4980.00 | False | True | True |
| 1006 | J. Smith | 4975.00 | True | True | True |

Checks 1003 and 1006 carry the signature of a person not on the authorized list, and four of the six checks fall within 5% below the $5,000 limit. [Inference] These are leads. Authorized signer lists may be incomplete, and legitimate payments often fall near round limits, so signature and support documents need review.

### Investigation Procedures

1. **Preserve evidence.** Obtain and secure original checks, cancelled check images (front and back), bank statements, signature cards, positive pay files, the check register, the general ledger audit trail, and email. Hash electronic exports and document chain of custody. Handle paper originals with care, and consult counsel before approaching the suspected employee.
2. **Define scope and hypotheses.** Identify accounts, date ranges, suspect employees, and the suspected variant (forged maker, forged endorsement, altered payee, authorized maker, or concealed).
3. **Obtain independent bank records.** Request statements and check images directly from the bank, rather than from the suspect or from locally controlled files. Request deposit-side records (including the depositary account of each suspect check) through legal process or law enforcement where needed.
4. **Run population-level analytics** (see the test table) to produce a prioritized list of checks.
5. **Examine each suspect check.**
   - Compare the payee and amount on the image to the ledger and supporting invoice or payroll record.
   - Examine signatures against exemplars, and identify the signer.
   - Review the endorsement and the depositary account.
   - Contact the named payee to confirm whether payment was received.
6. **Trace the funds.** Identify account holders, signers, and downstream transfers for each depositary account. Link the account to the perpetrator through account opening records, addresses, phone numbers, and identification.
7. **Reconstruct the concealment.** Determine how the ledger, reconciliation, and statements concealed the item, and identify who prepared and reviewed each step.
8. **Quantify the loss.** List each fraudulent item by number, date, payee, amount, and scheme type. Separate confirmed items from suspected items. Identify amounts recoverable from banks or insurers.
9. **Interview.** Interview witnesses, vendors, and finance staff first, and the subject last. Use open questions and document statements. Counsel should review labor, privacy, and union constraints, which vary by jurisdiction.
10. **Notify and report.** Give prompt notice to the bank and to insurers, because contractual and statutory deadlines can limit recovery. Prepare a findings report that separates facts from inferences. Evaluate law enforcement referral, civil recovery, and disclosure to auditors or regulators.

### Controls

| Control | Type | Addresses |
| --- | --- | --- |
| Secure storage and numbered inventory of blank check stock, with access logs | Preventive | Stock theft |
| Dual control and logging for signature plates, stamps, and electronic signature images | Preventive | Unauthorized signing |
| Prohibition on pre-signed blank checks | Preventive | Blank-check fraud |
| Dual signature or system approval above a threshold | Preventive | Single-person authorization |
| Segregation of duties among check preparation, signing, mailing, and reconciliation | Preventive | Single-person control of the cycle |
| Positive pay (and payee positive pay) at the bank | Preventive / Detective | Altered amount, altered payee, counterfeit checks |
| Reverse positive pay and account-level debit blocks or filters | Preventive | Unauthorized presentment |
| Restrictive endorsement and remote deposit controls for incoming checks | Preventive | Third-party cashing of incoming items |
| Delivery of signed checks by someone independent of the preparer, with address validation | Preventive | Interception and redirection |
| Controlled vendor master file with dual approval for address and bank changes | Preventive | Redirection |
| Bank reconciliation by an employee independent of cash handling, reviewed by a supervisor | Detective | Concealed checks |
| Review of cancelled check images, including endorsements | Detective | Forged endorsements, altered payees |
| Timely statement review within the bank agreement deadline | Detective | Loss of recovery rights |
| Void and stale-check registers with independent review | Detective | Voided-in-ledger fraud, retained checks |
| Move to electronic payments with dual authorization and callback verification | Preventive | Check-specific fraud, with new electronic risks |
| Mandatory vacation and rotation for finance staff | Detective | Schemes needing continuous concealment |
| Anonymous reporting hotline | Detective | Tips, historically the most common detection method for occupational fraud |

Controls change behavior. When checks are tightly controlled, perpetrators may shift to electronic payments, vendor bank-detail changes, and payment card schemes. Control design should be reviewed regularly and extended to all payment channels.

### Sector Variations

| Setting | Typical Variant |
| --- | --- |
| Small business and nonprofit | Single bookkeeper controls checks, reconciliation, and statements; authorized-maker abuse by owner or director |
| Government and public sector | Forged maker on dormant accounts; checks to fictitious vendors on small purchase thresholds |
| Healthcare | Intercepted insurance refund checks and patient refunds; forged endorsements on payer checks |
| Property management and homeowners associations | Management agent writes checks from client trust accounts for personal use |
| Law firms and escrow agents | Trust account checks issued for personal use; altered payees on settlement checks |
| Construction | Intercepted subcontractor checks; altered amounts on progress payments |
| Retail and distribution | Intercepted vendor refund and rebate checks; incoming customer checks diverted |
| Churches, clubs, and associations | Authorized signer writes checks to self with little oversight |

### Accounting and Audit Considerations

- **Fraud risk assessment.** Auditing standards such as AS 2110 / ISA 315 and AS 2401 / ISA 240 require consideration of fraud risk factors, including weak controls over cash disbursements and bank reconciliation. Specific requirements vary by standard and jurisdiction.
- **Substantive procedures.** Auditors commonly perform independent bank reconciliations, examine subsequent disbursements, test voided and unusual checks, and send bank confirmations. A **proof of cash** compares receipts, disbursements, and balances at bank and book level across periods, and can reveal unrecorded or altered items.
- **Cut-off testing.** Examining checks recorded near period end but cleared after the period (or vice versa) can reveal window dressing and held checks.
- **Internal control over financial reporting.** Weaknesses in check security, authorization, and reconciliation may be control deficiencies, and, depending on magnitude and likelihood, significant deficiencies or material weaknesses.
- **Bank liability and notice.** Recovery from banks often depends on the customer's duty to examine statements and report unauthorized items within the time stated in the deposit agreement and applicable law (for example, the Uniform Commercial Code in the United States). [Inference] Deadlines and allocation of loss differ by jurisdiction, so counsel should evaluate each case promptly.
- **Misappropriation versus other categories.** Intercepted incoming customer checks may be classified as skimming or lapping, and intercepted outgoing checks as check tampering. Classification follows the stage of the cash cycle at which the theft occurred.

### Distinguishing Related Schemes

| Feature | Forged Maker | Forged Endorsement | Altered Payee | Authorized Maker | Concealed Check |
| --- | --- | --- | --- | --- | --- |
| Signature genuine? | No | Maker genuine; endorsement forged | Maker genuine | Yes | Varies |
| Payee on the check | Perpetrator-controlled | Legitimate payee | Changed by perpetrator | Often perpetrator or related | Perpetrator-controlled |
| Instrument legitimate when issued? | No | Yes | Yes, then changed | Yes | Varies |
| Typical perpetrator | Employee with stock access | Mailroom, AP, or clerk | Employee with check access | Owner or signer | Bookkeeper or reconciler |
| Principal evidence | Signature examination; unauthorized signer | Endorsement review; vendor complaint | Ledger-to-image mismatch | Payee and support analysis | Reconciliation gaps; missing numbers |
| Loss measure | Face value | Face value less bank recovery | Face value less bank recovery | Face value | Face value |

**Key Points**

- Check tampering is the fraudulent use, alteration, or interception of a payment instrument. The ACFE Fraud Tree divides it into forged maker, forged endorsement, altered payee, authorized maker, and concealed check schemes.
- Perpetrators need access to check stock, signing authority, or the delivery and reconciliation steps. Segregation of duties across preparation, signing, delivery, and reconciliation is the main structural defense.
- Positive pay and payee positive pay detect many altered and counterfeit checks at the bank before payment, but they do not detect an authorized maker or a forged endorsement on a genuine check.
- Detection relies on independent bank data: cancelled check images (front and back), check sequence analysis, payee-to-vendor-master matching, and endorsement review.
- Authorized maker schemes defeat signature controls, so they require independent review of payees and support.
- Timely reconciliation and notice to the bank affect recovery rights, and deadlines vary by contract and jurisdiction.
- Statistical outliers and Benford's Law deviations are leads that need documentary and third-party confirmation. Questioned document conclusions are opinions with varying weight.
- Payment fraud migrates to electronic channels as checks decline, so controls should cover ACH, wire, and card payments.
- System behavior and legal requirements vary by bank, payment platform, and jurisdiction, so verify how a specific system records changes and what local law permits.

**Conclusion**

Check tampering exploits physical and procedural gaps in the disbursement cycle: unsecured stock, unsupervised signing, unmonitored delivery, and unreviewed reconciliation. Because the instrument is negotiable and often processed at high volume, a small number of altered or forged items can go unnoticed for long periods. Effective defense combines segregation of duties, secured stock and signing tools, bank-side controls such as positive pay, and independent review of cancelled check images and reconciliations. Investigators should obtain bank records directly, compare payee, amount, signature, and endorsement to supporting evidence, and act quickly on bank notice and insurance deadlines.

**Related Topics**

- Billing schemes and shell companies
- Payroll schemes including ghost employees
- Expense reimbursement and corporate card schemes
- Skimming, lapping, and cash larceny
- Check kiting and bank-related fraud
- Positive pay and bank fraud prevention services
- Electronic payment fraud (ACH, wire, and business email compromise)
- Bank reconciliation and proof of cash techniques
- Questioned document and handwriting examination
- Uniform Commercial Code rules on forged and altered instruments
- Benford's Law and digital analysis in forensic accounting
- Interviewing techniques and evidence handling in fraud examinations