## Subledgers and Master Data


### Scope and Context

A **subledger** is a detailed, transaction-level record for a specific class of balances (suppliers, customers, inventory items, fixed assets, employees), maintained outside the summary-level general ledger. The **general ledger (GL)** is the central book from which the trial balance and financial statements are produced. Each subledger posts to the GL through one or more **control accounts** (also called reconciliation accounts), whose balance must equal the sum of the subledger's detail.

**Master data** is the relatively stable reference information that gives each transaction its meaning and its accounting treatment. It includes the vendor, customer, item, asset, employee, bank account and account-structure records that transactions point to. Master data decides where a transaction posts, who gets paid, at what price, on what terms, and under what tax and valuation rules.

For forensic accountants, the two topics are inseparable. Many occupational fraud schemes (shell vendors, ghost employees, redirected payments, inflated inventory values, unrecorded liabilities) are carried out by creating or altering a master data record and then running ordinary-looking transactions through the subledger. Misstatement schemes work by weakening the link between subledger and GL, or by changing master data attributes that drive valuation (useful lives, standard costs, credit limits). Reliable analysis therefore requires understanding how master data and subledgers are structured, how they reach the GL, and which controls protect each layer.

**Key Points**

- Subledgers hold the detail. The GL holds the summary. Control accounts connect them, and the equation $\sum SubledgerItems = ControlAccountBalance$ must hold at every period-end.
- Master data is a standing instruction to the system. A single altered record (a bank account, a payment term, a useful life) affects every future transaction that references it.
- Master data tables usually store only the current state. Historical values must be reconstructed from change logs, so the availability and integrity of the change log is itself a forensic dependency.
- Direct manual posting to a control account is the classic way to bypass the subledger, so ERPs are normally configured to block it.
- A reconciled control account proves that subledger and GL agree. It does not prove that the underlying master data or transactions are valid.
- Table names, field names and behaviors cited for specific ERP products are representative and vary by version and configuration. Verify against the system's data dictionary.

---

### Core Concepts

#### Data Classes in an Accounting Information System

| Data Class | Definition | Volatility | Examples | Typical Control Emphasis |
| --- | --- | --- | --- | --- |
| Master data | Business entities and objects referenced by transactions | Low; changed deliberately | Vendor, customer, item, fixed asset, employee, bank account, cost center | Creation approval, change logging, duplicate prevention |
| Transactional data | Records of economic events | High; created continuously | Invoices, receipts, payments, goods movements, journal entries | Validation, authorization, completeness |
| Reference data | Standardized code lists | Very low | Country codes, currency codes, units of measure, document types | Change control |
| Configuration (customizing) data | Settings that drive system behavior | Low; high impact | Account determination, posting rules, tolerance groups, approval limits, number ranges | Restricted access, change management, ITGC coverage |
| Balance and summary data | Aggregates derived from transactions | Derived | Period balances, aging buckets | Reconciliation to detail |

Configuration data deserves explicit attention in forensic work. Account determination rules, tolerance limits and payment-block settings behave like master data, because a single change alters how every transaction of a type is accounted for.

#### Subledger Types

| Subledger | Key Master Data | Typical Control Account | Typical GL Effect | Forensic Focus |
| --- | --- | --- | --- | --- |
| Accounts payable (AP) | Vendor, bank details, payment terms | AP control (credit balance) | Dr Expense or inventory / Cr AP on invoice; Dr AP / Cr Cash on payment | Ghost vendors, duplicate payments, unrecorded liabilities, debit balances |
| Accounts receivable (AR) | Customer, credit limit, terms | AR control (debit balance) | Dr AR / Cr Revenue on invoice; Dr Cash / Cr AR on receipt | Fictitious revenue, lapping, credit memo abuse, aging and allowance manipulation |
| Inventory and costing | Item or material, valuation class, standard or average cost, unit of measure | Inventory accounts | Dr Inventory / Cr GR-IR clearing on receipt; Dr COGS / Cr Inventory on issue | Valuation changes, phantom stock, negative stock, unit-of-measure manipulation |
| Fixed assets | Asset class, capitalization date, useful life, depreciation method, cost | Asset cost and accumulated depreciation | Dr Asset / Cr AP or CIP; Dr Depreciation expense / Cr Accumulated depreciation | Improper capitalization, ghost assets, life and residual value changes |
| Payroll and HR | Employee, pay grade, bank account, tax data | Payroll expense, accrued payroll, withholding liabilities | Dr Salary expense / Cr Cash, withholdings payable | Ghost employees, unauthorized pay rate changes |
| Cash and bank | Bank account master, house banks | Cash and bank accounts | Dr or Cr Cash | Unreconciled items, unauthorized account creation |
| Project accounting | Project, task, billing rules | Work in progress, unbilled receivables | Dr WIP / Cr Expense; Dr Unbilled AR / Cr Revenue | Cost shifting between projects, percentage-of-completion estimates |
| Lease accounting | Lease contract, discount rate, term | Right-of-use asset, lease liability | Dr ROU asset / Cr Lease liability | Term and rate assumptions |

---

### Subledger Architecture

#### Structural Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 450" width="800" height="450" role="img" aria-label="Master data feeds subledgers, which post through control accounts into the general ledger">
<title>Master Data, Subledgers and General Ledger Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="450" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#111111">Master Data, Subledgers and General Ledger Architecture (svg_diagram)</text>
<g font-family="Arial, Helvetica, sans-serif" fill="#111111" text-anchor="middle">
<text x="105" y="58" font-size="12" font-weight="bold">Master Data</text>
<text x="335" y="58" font-size="12" font-weight="bold">Subledgers</text>
<text x="555" y="58" font-size="12" font-weight="bold">Control Accounts</text>
<text x="721" y="58" font-size="12" font-weight="bold">General Ledger</text>
<rect x="20" y="70" width="170" height="44" rx="6" fill="#E3F2FD" stroke="#1565C0" />
<text x="105" y="96" font-size="11">Vendor master</text>
<rect x="20" y="130" width="170" height="44" rx="6" fill="#E3F2FD" stroke="#1565C0" />
<text x="105" y="156" font-size="11">Customer master</text>
<rect x="20" y="190" width="170" height="44" rx="6" fill="#E3F2FD" stroke="#1565C0" />
<text x="105" y="216" font-size="11">Item / material master</text>
<rect x="20" y="250" width="170" height="44" rx="6" fill="#E3F2FD" stroke="#1565C0" />
<text x="105" y="276" font-size="11">Asset master</text>
<rect x="20" y="310" width="170" height="44" rx="6" fill="#E3F2FD" stroke="#1565C0" />
<text x="105" y="336" font-size="11">Employee master</text>
<rect x="250" y="70" width="170" height="44" rx="6" fill="#E8F5E9" stroke="#2E7D32" />
<text x="335" y="96" font-size="11">Accounts payable</text>
<rect x="250" y="130" width="170" height="44" rx="6" fill="#E8F5E9" stroke="#2E7D32" />
<text x="335" y="156" font-size="11">Accounts receivable</text>
<rect x="250" y="190" width="170" height="44" rx="6" fill="#E8F5E9" stroke="#2E7D32" />
<text x="335" y="216" font-size="11">Inventory and costing</text>
<rect x="250" y="250" width="170" height="44" rx="6" fill="#E8F5E9" stroke="#2E7D32" />
<text x="335" y="276" font-size="11">Fixed assets</text>
<rect x="250" y="310" width="170" height="44" rx="6" fill="#E8F5E9" stroke="#2E7D32" />
<text x="335" y="336" font-size="11">Payroll</text>
<rect x="480" y="70" width="150" height="44" rx="6" fill="#FFF3E0" stroke="#EF6C00" />
<text x="555" y="96" font-size="11">AP control account</text>
<rect x="480" y="130" width="150" height="44" rx="6" fill="#FFF3E0" stroke="#EF6C00" />
<text x="555" y="156" font-size="11">AR control account</text>
<rect x="480" y="190" width="150" height="44" rx="6" fill="#FFF3E0" stroke="#EF6C00" />
<text x="555" y="216" font-size="11">Inventory accounts</text>
<rect x="480" y="250" width="150" height="44" rx="6" fill="#FFF3E0" stroke="#EF6C00" />
<text x="555" y="276" font-size="11">Asset + accum. depr.</text>
<rect x="480" y="310" width="150" height="44" rx="6" fill="#FFF3E0" stroke="#EF6C00" />
<text x="555" y="336" font-size="11">Payroll accruals</text>
<rect x="662" y="70" width="118" height="284" rx="8" fill="#F3E5F5" stroke="#6A1B9A" />
<text x="721" y="200" font-size="12" font-weight="bold">General Ledger</text>
<text x="721" y="224" font-size="11">Trial balance</text>
<text x="721" y="244" font-size="11">Financial</text>
<text x="721" y="258" font-size="11">statements</text>
</g>
<g stroke="#444444" stroke-width="2" marker-end="url(#arrowSub)">
<line x1="190" y1="92" x2="248" y2="92" />
<line x1="190" y1="152" x2="248" y2="152" />
<line x1="190" y1="212" x2="248" y2="212" />
<line x1="190" y1="272" x2="248" y2="272" />
<line x1="190" y1="332" x2="248" y2="332" />
<line x1="420" y1="92" x2="478" y2="92" />
<line x1="420" y1="152" x2="478" y2="152" />
<line x1="420" y1="212" x2="478" y2="212" />
<line x1="420" y1="272" x2="478" y2="272" />
<line x1="420" y1="332" x2="478" y2="332" />
<line x1="630" y1="92" x2="660" y2="92" />
<line x1="630" y1="152" x2="660" y2="152" />
<line x1="630" y1="212" x2="660" y2="212" />
<line x1="630" y1="272" x2="660" y2="272" />
<line x1="630" y1="332" x2="660" y2="332" />
</g>
<rect x="20" y="372" width="760" height="32" rx="6" fill="#FFF8E1" stroke="#F9A825" />
<text x="400" y="392" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Reconciliation check: sum of subledger open items = control account balance in the GL</text>
<rect x="20" y="412" width="760" height="32" rx="6" fill="#FCE4EC" stroke="#C2185B" />
<text x="400" y="432" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Master data governance: creation, approval, change log, blocking and periodic review apply to every domain</text>
</svg>

#### Subledger Design Patterns

| Pattern | Description | Implication |
| --- | --- | --- |
| Open-item management | Each invoice or credit memo is tracked until cleared by a payment or other offsetting item | Supports aging, dunning and accurate settlement; clearing links are evidence |
| Balance-forward | Only a running balance per partner is tracked, with receipts applied to the oldest balance | Less transparent for matching; harder to detect misapplication |
| Document linkage | Each subledger item carries a reference to its originating business document and its GL document | Enables drill-down and completeness testing |
| Dual-currency storage | Transaction currency and local currency amounts are held side by side | Aging and revaluation must use the correct amount field |
| Dimension inheritance | Cost center, project and profit center values flow from master data or the document to the GL line | Mismatches may indicate manual intervention |
| Subledger period control | Subledgers have their own period status, separate from the GL | Subledger and GL can be open or closed on different dates |

#### Subledger-to-GL Integration Mechanics

| Aspect | SAP (ECC / S/4HANA) | Oracle (EBS / Fusion) | Microsoft Dynamics 365 Finance |
| --- | --- | --- | --- |
| Integration model | Real-time integration: a vendor invoice posts one accounting document that updates the subledger and the GL in the same transaction | Subledger Accounting (SLA): events produce subledger journal entries; "Create Accounting" then "Transfer to GL" moves them to the ledger | Posting through vouchers; subledger transactions generate GL entries via posting profiles |
| Control account link | Reconciliation account set on the partner master record (company-code level); GL account flagged as reconciliation account for an account type | Liability or receivables account defined on the supplier site, customer site or system options, and derived through SLA rules | Vendor or customer posting profile assigns the summary account |
| Account determination | Automatic account determination (for example, MM account assignment via configuration) | SLA account derivation rules and mapping sets | Posting profiles and inventory posting setup |
| Manual-posting protection | Direct posting to reconciliation accounts is blocked | Source restrictions and journal-source controls [configuration-dependent] | Main account settings and posting restrictions [configuration-dependent] |

**Subledger accounting event lifecycle (generic):**

1. A business event occurs (invoice validated, goods received, depreciation run).
2. The system derives debit and credit lines from account determination rules, using master data attributes (for example, the vendor's control account or the item's valuation class).
3. The subledger entry is stored, in draft or final status depending on the product.
4. The entry is transferred or posted to the GL, either immediately or in a scheduled batch.
5. Interface errors, rejected entries and unposted transfers remain in exception queues until resolved.

---

### Control Accounts and the Reconciliation Equation

For a payables control account (normal credit balance) and a receivables control account (normal debit balance):

$$GL_{AP\ control} = \sum_{j=1}^{m} OpenItem_{AP,j} \qquad GL_{AR\ control} = \sum_{i=1}^{n} OpenItem_{AR,i}$$

In practice, reconciling items cause a difference, and the unexplained remainder is what requires investigation:

$$Unexplained = Balance_{GL} - \sum Subledger - \sum_{k} Reconciling_k$$

**Common sources of differences**

| Source | Direction | Typical Explanation | Concern Level |
| --- | --- | --- | --- |
| Timing: transfer not yet run | Subledger ahead of GL | Subledger entries awaiting transfer | Low if cleared next period |
| Interface error | Subledger ahead of GL | Rejected or stuck entries | Medium |
| Manual entry to control account | GL differs with no subledger counterpart | Posting that bypassed the subledger | High |
| Period mismatch | Either | Subledger period open while GL period closed (or the reverse) | Medium |
| Foreign currency revaluation | GL differs | Revaluation posted to the GL control account but not reflected in subledger items | Low to Medium |
| Data conversion | Either | Opening balances loaded to GL and subledger separately | Medium |
| Deleted or altered subledger records | Subledger differs | Detail removed directly in the database | High |

**Control account restriction.** Blocking manual postings on control accounts is a preventive control. When the restriction is removed temporarily, or granted through emergency access, an entry can change the GL balance with no subledger counterpart. A reconciliation performed afterward shows the difference, but only if someone performs it and investigates the result.

---

### Master Data Domains

#### Hierarchical Structure of Partner Master Data

Most ERPs store a vendor or customer at several organizational levels, because some attributes apply to the whole enterprise and others only to a legal entity or purchasing or sales unit.

| Level | Typical Attributes | Why the Level Matters |
| --- | --- | --- |
| General (client or global) | Name, address, tax identification, country, bank details (in some systems) | A change affects every legal entity that uses the record |
| Company or legal entity | Control account, payment terms, payment methods, payment blocks, alternate payee | Drives GL posting and payment behavior |
| Purchasing or sales organization | Order currency, incoterms, pricing, credit terms | Drives operational documents |

In SAP, bank details for a vendor are stored at the general level, so a single bank change applies to all company codes unless separately restricted [version-dependent]. In S/4HANA, the business partner is the lead master data object, and vendor and customer records are linked to it through an integration mechanism [version-dependent].

#### Master Data Attributes with Accounting and Control Significance

| Domain | High-Impact Attributes | Effect if Altered Improperly |
| --- | --- | --- |
| Vendor | Bank account, alternate payee, payment terms, tax ID, payment block, control account, tolerance group | Misdirected payments, duplicate payments, bypass of approval checks |
| Customer | Credit limit, payment terms, dunning procedure, control account, tax status, ship-to and bill-to relationship | Revenue recognized for uncreditworthy customers, collection avoidance, misstated allowance |
| Item or material | Valuation class, standard cost or price control, unit of measure and conversion factors, costing lot size, plant status | Inventory misvaluation, COGS distortion, inflated quantities |
| Fixed asset | Asset class, capitalization date, useful life, residual value, depreciation method, cost center | Misstated depreciation, delayed or accelerated expense, assets hidden in construction in progress |
| Employee | Pay grade and rate, bank account, tax data, employment status, termination date | Ghost employees, unauthorized raises, payments after termination |
| GL account | Account type, reconciliation flag, posting block, group account mapping | Posting to wrong account class, consolidation errors |
| Bank account | Account number, signatories, house bank settings | Unauthorized payment channels |
| Tax and terms | Tax codes, tax rates, payment term definitions | Under-withholding, early-payment discount abuse |

#### ERP Table Mapping (Reference)

Names are representative and **version-dependent**. Confirm against the data dictionary of the specific system.

| Concept | SAP | Oracle (EBS / Fusion) | Microsoft Dynamics 365 Finance |
| --- | --- | --- | --- |
| Vendor general data | `LFA1` | `AP_SUPPLIERS` (EBS); `POZ_SUPPLIERS` (Fusion) | `VendTable` |
| Vendor company-level data | `LFB1` | Supplier sites (`AP_SUPPLIER_SITES_ALL`) | `VendTable` and vendor group posting profile |
| Vendor bank details | `LFBK` | `IBY_EXT_BANK_ACCOUNTS` | `VendBankAccount` |
| Customer general data | `KNA1` | `HZ_PARTIES`, `HZ_CUST_ACCOUNTS` | `CustTable` |
| Customer company or sales data | `KNB1`, `KNVV` | `HZ_CUST_SITE_USES_ALL` | `CustTable` |
| Item or material | `MARA` (general), `MARC` (plant), `MBEW` (valuation) | `MTL_SYSTEM_ITEMS_B` (EBS); `EGP_SYSTEM_ITEMS_B` (Fusion) | `InventTable` |
| Fixed asset | `ANLA`, `ANLB`, `ANLZ` | `FA_ADDITIONS_B`, `FA_BOOKS` | `AssetTable`, `AssetBook` |
| Employee | HR infotypes such as `PA0001` (organizational assignment), `PA0008` (basic pay), `PA0009` (bank details) | `PER_ALL_PEOPLE_F` and related HR tables | `HcmWorker` and related tables |
| Open-item subledger | `BSIK`/`BSAK` (vendors), `BSID`/`BSAD` (customers) [compatibility views in S/4HANA] | `AP_PAYMENT_SCHEDULES_ALL`, `AR_PAYMENT_SCHEDULES_ALL` | `VendTrans`, `CustTrans` |
| Change history | Change documents `CDHDR`/`CDPOS` | Audit tables and "who" columns; supplier audit where enabled | Database log and audit configuration |

**Selected SAP vendor field references (ECC naming):**

| Field | Meaning |
| --- | --- |
| `LIFNR` | Vendor account number |
| `NAME1`, `STRAS`, `ORT01`, `PSTLZ`, `LAND1`, `PFACH` | Name, street, city, postal code, country, PO box |
| `STCD1`, `STCD2` | Tax numbers |
| `KTOKK` | Vendor account group (for example, trade vendor versus one-time account) |
| `SPERR`, `SPERM`, `LOEVM` | Posting block, purchasing block, deletion flag |
| `AKONT` | Reconciliation (control) account |
| `ERNAM`, `ERDAT` | Created by, created on |
| `BANKS`, `BANKL`, `BANKN` (in `LFBK`) | Bank country, bank key, bank account number |

In SAP, one-time accounts store the payee's name, address and bank details on the accounting document rather than on a master record (table `BSEC`) [version-dependent]. This means ordinary vendor-master analytics do not see these payees, and they need separate extraction.

---

### Master Data Lifecycle and Governance

#### Lifecycle Flow

```mermaid
flowchart TD
    A["Request: new or changed master record"] --> B["Duplicate and validity checks"]
    B --> C{"Checks passed?"}
    C -- No --> A
    C -- Yes --> D["Independent approval (four-eyes)"]
    D --> E{"Sensitive field changed? (bank account, tax ID, control account)"}
    E -- Yes --> F["Out-of-band verification (call-back to known contact)"]
    E -- No --> G["Record created or updated"]
    F --> G
    G --> H["Change log written (old value, new value, user, timestamp)"]
    H --> I["Active use in transactions"]
    I --> J{"Dormant or obsolete?"}
    J -- No --> I
    J -- Yes --> K["Block, flag for deletion or archive"]
    K --> L{"Reactivation requested?"}
    L -- Yes --> A
```

#### Data Quality Dimensions and Metrics

| Dimension | Meaning | Example Metric |
| --- | --- | --- |
| Completeness | Required attributes are populated | $Completeness = \frac{N_{populated}}{N_{required}}$ |
| Uniqueness | No duplicate records for the same real-world entity | $DuplicateRate = \frac{N_{duplicate\ records}}{N_{records}}$ |
| Validity | Values conform to format and domain rules | Share of tax IDs passing format or checksum rules |
| Consistency | Related attributes agree across fields and systems | Country code versus tax ID format versus bank country |
| Timeliness | Records are current | Share of records reviewed within policy window |
| Accuracy | Values reflect reality | Verified against independent sources (registry, bank confirmation) |

#### Governance Components

- **Ownership.** Each master data domain has a named business owner, and a data steward who performs maintenance. IT administers the system but does not own the business content.
- **Standards.** Naming conventions, mandatory fields, address and tax ID formats, and rules for one-time accounts.
- **Workflow.** Creation and change requests route through validation and approval, with additional steps for sensitive fields.
- **Golden record.** Where several systems hold copies of the same entity, a master data management (MDM) hub or governance process designates the authoritative version and synchronizes it.
- **Periodic review.** Scheduled cleansing for duplicates, dormant records and incomplete data, with blocks applied before deletion.
- **Data migration.** During conversions, legacy records are cleansed and mapped, and opening subledger balances must reconcile to the legacy trial balance. Migration batches contain bulk creation of records and often appear as unusual activity in later analytics.

---

### Data Model

#### Relationship View

```mermaid
erDiagram
    VENDOR ||--o{ VENDOR_BANK : has
    VENDOR ||--o{ AP_INVOICE : bills
    AP_INVOICE ||--o{ AP_PAYMENT : settled_by
    VENDOR ||--o{ MASTER_CHANGE_LOG : audited_in
    AP_INVOICE ||--o| GL_JOURNAL_HEADER : posts_to
    GL_JOURNAL_HEADER ||--|{ GL_JOURNAL_LINE : contains
    GL_ACCOUNT ||--o{ GL_JOURNAL_LINE : receives
    VENDOR }o--|| GL_ACCOUNT : "uses control account"
    EMPLOYEE ||--o{ PAYROLL_PAYMENT : receives
```

#### Simplified Reference Schema

The following PostgreSQL-style schema is a teaching and test-data model. Production ERPs contain many more attributes, organizational levels and controls. The ledger tables (`gl_account`, `gl_journal_header`, `gl_journal_line`) are assumed to follow a simplified header-and-line design: `gl_account(account_id, account_code)`, `gl_journal_header(je_id, posting_date, source, status, created_by)` and `gl_journal_line(je_id, account_id, debit_amount, credit_amount)`.

```sql
CREATE TABLE vendor (
    vendor_id      BIGINT PRIMARY KEY,
    vendor_name    VARCHAR(200) NOT NULL,
    tax_id         VARCHAR(30),
    address_line   VARCHAR(200),
    city           VARCHAR(80),
    postal_code    VARCHAR(20),
    country        CHAR(2),
    phone          VARCHAR(30),
    payment_terms  VARCHAR(10),
    account_group  VARCHAR(10),           -- 'TRADE', 'ONETIME', 'EMPLOYEE'
    status         VARCHAR(10) NOT NULL DEFAULT 'ACTIVE'
        CHECK (status IN ('ACTIVE','BLOCKED','DELETED')),
    created_by     VARCHAR(50) NOT NULL,
    created_at     TIMESTAMP   NOT NULL DEFAULT now(),
    approved_by    VARCHAR(50),
    CHECK (approved_by IS NULL OR approved_by <> created_by)
);

CREATE TABLE vendor_bank (
    vendor_id       BIGINT REFERENCES vendor(vendor_id),
    bank_seq        INT,
    bank_key        VARCHAR(20),
    account_number  VARCHAR(40) NOT NULL,
    account_holder  VARCHAR(200),
    created_by      VARCHAR(50),
    created_at      TIMESTAMP DEFAULT now(),
    PRIMARY KEY (vendor_id, bank_seq)
);

CREATE TABLE employee (
    employee_id      VARCHAR(20) PRIMARY KEY,
    full_name        VARCHAR(200) NOT NULL,
    tax_id           VARCHAR(30),
    address_line     VARCHAR(200),
    postal_code      VARCHAR(20),
    bank_account     VARCHAR(40),
    status           VARCHAR(12),
    hire_date        DATE,
    termination_date DATE
);

CREATE TABLE ap_invoice (
    invoice_id     BIGINT PRIMARY KEY,
    vendor_id      BIGINT NOT NULL REFERENCES vendor(vendor_id),
    invoice_number VARCHAR(50),
    invoice_date   DATE NOT NULL,
    posting_date   DATE NOT NULL,
    gross_amount   NUMERIC(20,2) NOT NULL,
    currency       CHAR(3) NOT NULL,
    po_number      VARCHAR(30),
    entered_by     VARCHAR(50),
    approved_by    VARCHAR(50),
    status         VARCHAR(10) NOT NULL DEFAULT 'OPEN'
        CHECK (status IN ('OPEN','PAID','CANCELLED')),
    gl_je_id       BIGINT                  -- link to the GL document
);

CREATE TABLE ap_payment (
    payment_id        BIGINT PRIMARY KEY,
    vendor_id         BIGINT NOT NULL REFERENCES vendor(vendor_id),
    invoice_id        BIGINT REFERENCES ap_invoice(invoice_id),
    payment_date      DATE NOT NULL,
    amount            NUMERIC(20,2) NOT NULL,
    bank_account_paid VARCHAR(40),
    released_by       VARCHAR(50)
);

CREATE TABLE payroll_payment (
    employee_id   VARCHAR(20) REFERENCES employee(employee_id),
    pay_date      DATE NOT NULL,
    gross_amount  NUMERIC(20,2) NOT NULL,
    tax_withheld  NUMERIC(20,2) NOT NULL DEFAULT 0,
    net_amount    NUMERIC(20,2) NOT NULL
);

CREATE TABLE master_change_log (
    change_id   BIGINT PRIMARY KEY,
    object_type VARCHAR(20) NOT NULL,      -- 'VENDOR', 'CUSTOMER', 'ASSET', ...
    object_id   VARCHAR(40) NOT NULL,
    field_name  VARCHAR(60) NOT NULL,
    old_value   TEXT,
    new_value   TEXT,
    changed_by  VARCHAR(50) NOT NULL,
    changed_at  TIMESTAMP   NOT NULL
);
```

---

### Worked Examples

#### Example: Reconciling the AP Subledger to the GL

**Example**

Three vendor invoices are posted in January, and one partial payment is made.

| Document | Vendor | Date | Debit | Credit | Subledger Effect |
| --- | --- | --- | --- | --- | --- |
| INV-A | V-1001 | Jan 05 | Expense $40,000 | AP control $40,000 | Open item $40,000 |
| INV-B | V-1002 | Jan 12 | Expense $25,000 | AP control $25,000 | Open item $25,000 |
| INV-C | V-1003 | Jan 18 | Expense $15,000 | AP control $15,000 | Open item $15,000 |
| PMT-1 | V-1001 | Jan 25 | AP control $10,000 | Cash $10,000 | INV-A reduced to $30,000 |

**Output (January 31 reconciliation, before any manual entry)**

| Item | Amount |
| --- | --- |
| Subledger open items: 30,000 + 25,000 + 15,000 | $70,000 |
| GL AP control balance: 40,000 + 25,000 + 15,000 − 10,000 | $70,000 |
| Difference | $0 |

On January 30, a manual journal is posted: Dr Consulting expense $12,000 / Cr AP control $12,000, with no vendor reference.

| Item | Amount |
| --- | --- |
| Subledger open items | $70,000 |
| GL AP control balance: 70,000 + 12,000 | $82,000 |
| Unexplained difference | $12,000 |

The difference points directly at a posting that reached the control account without passing through the subledger. A reviewer would pull the entry, identify the preparer and approver, ask what liability it represents and to whom, and determine whether the control account restriction was bypassed. Possible explanations range from an innocent estimate booked in the wrong place to a fabricated expense with no supporting vendor.

#### Example: Useful Life Change on an Asset Master Record

A fixed asset is recorded with cost $1,200,000, no residual value and a 10-year straight-line life:

$$Depreciation_{annual} = \frac{Cost - Residual}{Life} = \frac{1{,}200{,}000 - 0}{10} = 120{,}000$$

After 3 years, accumulated depreciation is $3 \times 120{,}000 = 360{,}000$ and net book value (NBV) is $840,000. Someone changes the useful life on the asset master record to 15 years total. Under the prospective treatment required for changes in accounting estimates (ASC 250, IAS 8), the remaining NBV is spread over the remaining 12 years:

$$Depreciation_{revised} = \frac{840{,}000}{12} = 70{,}000$$

Annual depreciation falls by $50,000, so pre-tax profit rises by $50,000 per year from a single field change. The change may be legitimate if supported by an engineering or usage analysis, but it requires documented evidence, appropriate approval and, where material, disclosure. A forensic review would examine the change log for who changed the life, when (frequently shortly before period-end), and whether the change was applied to an entire asset class.

#### Example: Standard Cost Change on an Item Master Record

An item has 40,000 units on hand. The standard cost is raised from $8.00 to $9.50 per unit.

$$Revaluation = 40{,}000 \times (9.50 - 8.00) = 60{,}000$$

Depending on configuration, the revaluation is credited to a price difference or revaluation account, which can increase profit. Inventory must be carried at the lower of cost and net realizable value (ASC 330, IAS 2), and standard cost is acceptable only if it approximates actual cost. An unsupported standard cost increase inflates both inventory and earnings.

For weighted moving average pricing, the average updates on each receipt:

$$MAP_{new} = \frac{Qty_{old} \times MAP_{old} + Qty_{in} \times Price_{in}}{Qty_{old} + Qty_{in}}$$

And purchase price variance under standard costing is:

$$PPV = (Price_{actual} - Price_{standard}) \times Qty$$

#### Example: Fictitious Vendor Billing Scheme

**Example**

| Date | Event | Control Gap |
| --- | --- | --- |
| Mar 03 | An AP clerk creates vendor V-88017 ("Apex Consulting LLC") with a PO box address and no tax ID | No independent approval of vendor creation |
| Mar 04 | A bank account is added to the vendor record | No verification of ownership of the account |
| Mar 10 – Apr 28 | Eight invoices of $9,900 each are entered by the same clerk, without purchase orders | Invoice approval limit is $10,000, and the same user created the vendor and entered the invoices |
| Mar 24 – May 12 | Eight payments are released | Payment run does not flag new vendors or missing POs |

$$8 \times 9{,}900 = 79{,}200$$

**Output (illustrative result of an employee-to-vendor match)**

| employee_id | vendor_id | match_type |
| --- | --- | --- |
| E-2041 | 88017 | BANK_ACCOUNT |

The vendor's bank account number is identical to the payroll bank account of employee E-2041. This is a strong lead, not a conclusion. Further steps include confirming that no services were received, checking whether the employee is a legitimate sole proprietor, and tracing the funds.

---

### Internal Controls

#### Segregation of Duties Across the Procure-to-Pay Cycle

The following conflicts should be prevented by role design and monitored through access reviews. An "X" marks a combination that one person should not hold.

| Function | Maintain Vendor Master | Enter or Approve Invoice | Release Payment | Reconcile Bank or AP |
| --- | --- | --- | --- | --- |
| Maintain vendor master | n/a | X | X | X |
| Enter or approve invoice | X | n/a | X | X |
| Release payment | X | X | n/a | X |
| Reconcile bank or AP | X | X | X | n/a |

#### Master Data and Subledger Control Framework

| Control Objective | Typical Preventive Controls | Typical Detective Controls |
| --- | --- | --- |
| Authorized creation | Four-eyes approval; mandatory attributes; duplicate check at entry | Review of newly created records; creation-to-first-payment report |
| Sensitive field integrity (bank, tax ID, alternate payee) | Out-of-band verification (call-back to an independently sourced number); payment hold after bank change | Change-log review of sensitive fields; reports on bank changes followed by payment |
| Segregation of duties | Role design; access request workflow | Periodic conflict analysis; review of emergency access |
| Uniqueness | System duplicate checks on tax ID, bank account and normalized name | Periodic fuzzy-match duplicate analysis |
| Completeness of subledger postings | Automated integration; interface error queues | Reconciliation of subledger totals to control accounts; review of interface errors |
| Control account protection | Block manual postings; restrict code combinations | Report of any manual posting to control accounts |
| Dormant record risk | Auto-block after defined inactivity | Review of reactivated records |
| Valuation parameter integrity (standard cost, useful life, credit limit) | Approval workflow; documented support | Change-log review near period-end; trend analysis |
| Audit trail | Change logging enabled for all sensitive tables and fields | Monitoring of log configuration and log integrity |

**Business email compromise (BEC) and vendor impersonation.** An external party poses as a vendor and requests a change of bank details. Controls that address this include verifying the request by calling a known contact, requiring documentation from an independent source, and confirming the change to the vendor through the existing contact data after the update. The detection pattern (a bank change followed by a payment) is the same as for internal fraud.

---

### Forensic Analysis of Subledgers and Master Data

#### Why These Areas Are Fraud Focus Points

In the ACFE fraud classification, asset misappropriation schemes involving disbursements (billing schemes through shell companies, payroll schemes involving ghost employees, check and payment tampering) rely heavily on master data manipulation. Financial statement schemes often rely on altered estimates and parameters (reserves, lives, costs) and on entries that bypass subledger controls. Both categories leave footprints in master data tables, change logs, and the reconciliation between subledger and GL.

#### Step 1: Obtain and Validate the Populations

1. **Extract master data snapshots and the change log.** Master tables show the current state only. If a bank account was changed to a fraudulent number and changed back, the current record shows nothing. Request change documents or audit-trail tables for the full period under review, plus a pre-period baseline.
2. **Preserve evidence.** Record the extraction query, date, user and a hash of the exported files (for example, `sha256sum vendor_master.csv`). Work on read-only copies.
3. **Reconcile completeness.** Subledger totals must agree to the GL control account at each period-end, and the extracted transaction population must agree to subledger balances.
4. **Verify that logging was enabled.** Confirm that change logging covered the relevant tables and fields throughout the period. Logging gaps are a significant limitation.
5. **Identify special populations.** One-time accounts, migration batches, interface-created records, generic users and archived data.

#### Step 2: Reconcile the Subledger to the GL

This query assumes a single currency, with opening balances loaded as invoices, and a control account code of `2100`. Adjust for multi-currency and for the actual structure of the system.

```sql
WITH params AS (
    SELECT DATE '2026-01-31' AS as_of, '2100' AS ap_control_code
),
sub AS (
    SELECT
        COALESCE((SELECT SUM(i.gross_amount)
                    FROM ap_invoice i, params p
                   WHERE i.posting_date <= p.as_of
                     AND i.status <> 'CANCELLED'), 0)
      - COALESCE((SELECT SUM(py.amount)
                    FROM ap_payment py, params p
                   WHERE py.payment_date <= p.as_of), 0) AS subledger_open
),
gl AS (
    SELECT COALESCE(SUM(l.credit_amount - l.debit_amount), 0) AS gl_balance
      FROM gl_journal_line l
      JOIN gl_journal_header h ON h.je_id = l.je_id AND h.status = 'POSTED'
      JOIN gl_account a        ON a.account_id = l.account_id
      CROSS JOIN params p
     WHERE a.account_code = p.ap_control_code
       AND h.posting_date <= p.as_of
)
SELECT sub.subledger_open,
       gl.gl_balance,
       gl.gl_balance - sub.subledger_open AS difference
  FROM sub CROSS JOIN gl;
```

**Drill-down: manual postings to the control account**

```sql
SELECT h.je_id, h.posting_date, h.source, h.created_by,
       l.debit_amount, l.credit_amount
  FROM gl_journal_line l
  JOIN gl_journal_header h ON h.je_id = l.je_id AND h.status = 'POSTED'
  JOIN gl_account a        ON a.account_id = l.account_id
 WHERE a.account_code = '2100'
   AND h.source = 'MANUAL';
```

**Vendors with debit balances** (payments exceeding invoices, which may indicate overpayment, duplicate payment, or payment against a nonexistent liability):

```sql
WITH inv AS (
    SELECT vendor_id, SUM(gross_amount) AS invoiced
      FROM ap_invoice WHERE status <> 'CANCELLED' GROUP BY vendor_id
),
pay AS (
    SELECT vendor_id, SUM(amount) AS paid
      FROM ap_payment GROUP BY vendor_id
)
SELECT v.vendor_id, v.vendor_name,
       COALESCE(inv.invoiced, 0) AS invoiced,
       COALESCE(pay.paid, 0)     AS paid,
       COALESCE(pay.paid, 0) - COALESCE(inv.invoiced, 0) AS debit_balance
  FROM vendor v
  LEFT JOIN inv USING (vendor_id)
  LEFT JOIN pay USING (vendor_id)
 WHERE COALESCE(pay.paid, 0) > COALESCE(inv.invoiced, 0);
```

The mirror test on the receivables side looks for customers with credit balances, which can represent unapplied cash, overpayments, or the residue of a lapping scheme.

#### Step 3: Master Data Red-Flag Tests

| Domain | Red Flag | Rationale |
| --- | --- | --- |
| Vendor | Missing tax ID, phone or physical address; PO box only | Shell company characteristics |
| Vendor | Vendor address, phone, tax ID or bank account matches an employee | Related party or fictitious vendor |
| Vendor | Several vendors share a bank account, address or tax ID | Duplicate or split-vendor scheme |
| Vendor | Bank account changed shortly before a payment, or changed and reverted | Redirected payments; temporary change to divert one payment |
| Vendor | Created and paid within a short window without a purchase order | Bypass of procurement process |
| Vendor | Created by the same user who enters or approves its invoices | Segregation of duties failure |
| Vendor | Dormant vendor with sudden reactivation | Unauthorized use of old records |
| Vendor | Sequential vendor numbers created in a burst, or created outside business hours | Bulk or irregular creation |
| Vendor | Many invoices just below an approval threshold | Threshold avoidance |
| Customer | Credit limit raised shortly before large sales or at period-end | Revenue to uncreditworthy customers |
| Customer | Customer with no credit check, unusual ship-to address or related-party indicators | Fictitious or related-party revenue |
| Customer | Credit memos concentrated on a few customers; unexplained credit balances | Concealment of skimming or lapping |
| Item | Standard cost or valuation class changed near period-end | Inventory and earnings manipulation |
| Item | Unit-of-measure conversion factor changed | Inflated quantities |
| Item | Negative stock or items with zero price | Posting errors or manipulated valuation |
| Asset | Useful life or residual value changed; capitalization date altered | Depreciation manipulation |
| Asset | Assets under construction that remain untransferred for long periods | Deferral of depreciation |
| Asset | Assets with no physical verification or no location | Ghost assets |
| Employee | Bank account shared by several employees; employee paid after termination | Ghost employee or overpayment |
| Employee | Paid with no tax withholding, no leave, no time records | Ghost employee |
| Employee | Pay rate changed by the payroll administrator who also processes payroll | Unauthorized raise |

#### Step 4: SQL Tests (Against the Reference Schema)

**Employee-to-vendor matches on bank account, tax ID and address:**

```sql
SELECT e.employee_id, v.vendor_id, 'BANK_ACCOUNT' AS match_type
  FROM employee e
  JOIN vendor_bank vb ON vb.account_number = e.bank_account
  JOIN vendor v       ON v.vendor_id = vb.vendor_id
UNION
SELECT e.employee_id, v.vendor_id, 'TAX_ID'
  FROM employee e
  JOIN vendor v ON v.tax_id = e.tax_id
 WHERE e.tax_id IS NOT NULL
UNION
SELECT e.employee_id, v.vendor_id, 'ADDRESS'
  FROM employee e
  JOIN vendor v
    ON UPPER(REGEXP_REPLACE(e.address_line, '[^A-Za-z0-9]', '', 'g'))
     = UPPER(REGEXP_REPLACE(v.address_line, '[^A-Za-z0-9]', '', 'g'))
   AND e.postal_code = v.postal_code;
```

**Vendors sharing a bank account:**

```sql
SELECT account_number,
       COUNT(DISTINCT vendor_id)         AS vendor_count,
       ARRAY_AGG(DISTINCT vendor_id)     AS vendor_ids
  FROM vendor_bank
 GROUP BY account_number
HAVING COUNT(DISTINCT vendor_id) > 1;
```

**Vendors lacking key attributes or using PO boxes:**

```sql
SELECT vendor_id, vendor_name, created_by, created_at
  FROM vendor
 WHERE COALESCE(tax_id, '') = ''
    OR COALESCE(phone, '') = ''
    OR address_line ILIKE '%PO BOX%'
    OR address_line ILIKE '%P.O.%';
```

**Duplicate invoices (same vendor, normalized number, amount):**

```sql
SELECT vendor_id,
       REGEXP_REPLACE(UPPER(invoice_number), '[^A-Z0-9]', '', 'g') AS invoice_norm,
       gross_amount,
       COUNT(*)                     AS occurrences,
       ARRAY_AGG(invoice_id)        AS invoice_ids
  FROM ap_invoice
 WHERE status <> 'CANCELLED'
 GROUP BY vendor_id, invoice_norm, gross_amount
HAVING COUNT(*) > 1;
```

Variants include the same vendor, amount and date with a different invoice number, and the same invoice number with a slightly altered amount.

**Bank account change followed by payment within seven days:**

```sql
SELECT cl.object_id AS vendor_id, cl.changed_by, cl.changed_at,
       p.payment_id, p.payment_date, p.amount
  FROM master_change_log cl
  JOIN ap_payment p
    ON p.vendor_id = CAST(cl.object_id AS BIGINT)
   AND p.payment_date BETWEEN CAST(cl.changed_at AS DATE)
                          AND CAST(cl.changed_at AS DATE) + 7
 WHERE cl.object_type = 'VENDOR'
   AND cl.field_name  = 'BANK_ACCOUNT';
```

**Vendor created by the same user who enters or approves its invoices:**

```sql
SELECT DISTINCT v.vendor_id, v.vendor_name, v.created_by, i.invoice_id
  FROM vendor v
  JOIN ap_invoice i ON i.vendor_id = v.vendor_id
 WHERE i.entered_by  = v.created_by
    OR i.approved_by = v.created_by;
```

**New vendors invoiced without a purchase order shortly after creation:**

```sql
SELECT v.vendor_id, v.vendor_name, v.created_by,
       COUNT(*)            AS invoice_count,
       SUM(i.gross_amount) AS total_invoiced
  FROM vendor v
  JOIN ap_invoice i ON i.vendor_id = v.vendor_id
 WHERE i.po_number IS NULL
   AND i.invoice_date <= CAST(v.created_at AS DATE) + 60
 GROUP BY v.vendor_id, v.vendor_name, v.created_by
 ORDER BY total_invoiced DESC;
```

**Same-day split invoices below an approval limit (example limit of $10,000):**

```sql
SELECT vendor_id, invoice_date,
       COUNT(*)          AS invoice_count,
       SUM(gross_amount) AS total_amount
  FROM ap_invoice
 WHERE gross_amount < 10000
 GROUP BY vendor_id, invoice_date
HAVING COUNT(*) >= 2
   AND SUM(gross_amount) >= 10000;
```

**Reactivation after dormancy (gap of more than 365 days between invoices):**

```sql
SELECT vendor_id, invoice_id, invoice_date, prev_date,
       invoice_date - prev_date AS gap_days, gross_amount
  FROM (
        SELECT vendor_id, invoice_id, invoice_date, gross_amount,
               LAG(invoice_date) OVER (PARTITION BY vendor_id
                                       ORDER BY invoice_date) AS prev_date
          FROM ap_invoice
       ) t
 WHERE invoice_date - prev_date > 365;
```

**Ghost employee indicators:**

```sql
-- Paid after termination
SELECT p.employee_id, e.full_name, SUM(p.net_amount) AS paid_after_termination
  FROM payroll_payment p
  JOIN employee e ON e.employee_id = p.employee_id
 WHERE e.termination_date IS NOT NULL
   AND p.pay_date > e.termination_date
 GROUP BY p.employee_id, e.full_name;

-- Shared bank account among employees
SELECT bank_account, COUNT(*) AS employee_count
  FROM employee
 WHERE bank_account IS NOT NULL
 GROUP BY bank_account
HAVING COUNT(*) > 1;

-- Paid with no tax withheld
SELECT employee_id, COUNT(*) AS pay_runs, SUM(gross_amount) AS total_gross
  FROM payroll_payment
 GROUP BY employee_id
HAVING SUM(tax_withheld) = 0 AND SUM(gross_amount) > 0;
```

#### Step 5: Fuzzy Duplicate Detection

Exact matching misses variants such as "Apex Consulting LLC" and "APEX CONSULTING, L.L.C.". Fuzzy matching on normalized names compares strings by an edit-based similarity. The Levenshtein similarity between strings $a$ and $b$ is:

$$sim_{lev}(a,b) = 1 - \frac{d_{lev}(a,b)}{\max(|a|,|b|)}$$

where $d_{lev}$ is the minimum number of single-character insertions, deletions and substitutions required. Python's `difflib.SequenceMatcher.ratio()` uses a related but different measure, $\frac{2M}{T}$ (matching characters over total characters), so scores are not interchangeable.

For attributes other than names, set-overlap measures such as the Jaccard index compare token sets:

$$J(A,B) = \frac{|A \cap B|}{|A \cup B|}$$

```python
import itertools
import re

import pandas as pd
from difflib import SequenceMatcher

LEGAL_SUFFIXES = {"INC", "LLC", "LTD", "CORP", "CORPORATION", "CO", "COMPANY",
                  "GMBH", "SA", "PLC", "LP", "LLP", "PTE", "BV"}

def normalize(name: str) -> str:
    s = re.sub(r"[^A-Z0-9 ]", " ", str(name).upper())
    tokens = [t for t in s.split() if t not in LEGAL_SUFFIXES]
    return " ".join(tokens)

vendors = pd.read_csv("vendor_master.csv", dtype=str)
vendors["norm"]  = vendors["vendor_name"].map(normalize)
vendors["block"] = vendors["norm"].str[:3]     # blocking key to limit comparisons

THRESHOLD = 0.88   # judgmental; calibrate on known duplicates

pairs = []
for _, grp in vendors.groupby("block"):
    rows = list(grp[["vendor_id", "norm", "tax_id"]].itertuples(index=False, name=None))
    for (id1, n1, t1), (id2, n2, t2) in itertools.combinations(rows, 2):
        score = SequenceMatcher(None, n1, n2).ratio()
        same_tax = bool(t1) and t1 == t2
        if score >= THRESHOLD or same_tax:
            pairs.append({"vendor_a": id1, "vendor_b": id2,
                          "name_a": n1, "name_b": n2,
                          "similarity": round(score, 3),
                          "same_tax_id": same_tax})

candidates = pd.DataFrame(pairs).sort_values("similarity", ascending=False)
print(candidates.head(25))
```

[Inference] Blocking on the first three characters of the normalized name reduces comparison volume substantially but will miss duplicates whose first characters differ (for example, a typo at the start or a reordered name). Production approaches commonly run several blocking keys (postal code, tax ID prefix, phonetic code) and merge results. The 0.88 threshold is illustrative and should be calibrated against labeled examples.

**Output (illustrative)**

```plaintext
 vendor_a vendor_b            name_a              name_b  similarity  same_tax_id
    10442    77310  APEX CONSULTING     APEX CONSULTING        1.000        False
    20118    20119  NORTHSTAR LOGISTICS NORTH STAR LOGISTICS   0.972         True
```

#### Step 6: Subledger Analytics

Ratios built from subledger and GL data can reveal manipulation or process failure. They indicate where to look and do not prove misstatement.

$$DSO = \frac{AR_{average}}{Revenue} \times Days \qquad DPO = \frac{AP_{average}}{COGS} \times Days \qquad DIO = \frac{Inventory_{average}}{COGS} \times Days$$

| Analytic | What a Shift May Indicate |
| --- | --- |
| DSO rising faster than sales | Fictitious or premature revenue; collectability problems; delayed write-offs |
| DPO falling sharply, or AP shrinking relative to purchases | Accelerated payments, unrecorded liabilities, or misstated cut-off |
| DIO rising with inventory growth outpacing sales | Obsolescence not reserved, inflated valuation |
| AR aging concentration in older buckets without allowance growth | Understated allowance for credit losses (ASC 326 or IFRS 9 expected credit loss models) |
| Vendor concentration | Dependence on a single, possibly related, supplier |

The aging-based allowance estimate is commonly computed as:

$$Allowance = \sum_{b} Balance_b \times Rate_b$$

where $b$ indexes the aging buckets and the rates are management's loss estimates. Changes in these rates between periods should be supported by historical loss data and forward-looking information.

#### Step 7: Recognizing Common Schemes

| Scheme | Master Data or Subledger Footprint | Detection Approach |
| --- | --- | --- |
| Shell company billing | New vendor with PO box, no tax ID, creator also enters invoices, round or sub-threshold amounts, no PO | New-vendor tests, SoD tests, threshold clustering, vendor-employee matches |
| Pass-through or inflated billing | Legitimate vendor invoices with inflated amounts or kickbacks; unusual price patterns | Price comparison against contract and peers; vendor concentration; whistleblower leads |
| Payment redirection | Bank account change followed by payment; change reverted afterwards | Change-log analysis; payment bank account versus master bank account |
| Duplicate payment | Same invoice paid twice, often with altered number | Duplicate-invoice tests with fuzzy and amount-based variants |
| Ghost employee | Employee with shared or vendor-matching bank account; no deductions; paid after termination | Payroll-to-HR reconciliation; bank account matching; physical verification |
| Lapping | Customer receipts applied to other customers' older invoices; delayed application; credit balances | Receipt application analysis; deposit-to-posting lag; customer statement confirmations |
| Fictitious revenue | Invoices to unverifiable customers; manual AR entries; credit limits raised at period-end; reversed next period | Customer master tests; manual AR postings; subsequent reversals; confirmations |
| Inventory inflation | Standard cost increases; unit-of-measure changes; phantom stock | Change-log review; physical count comparison; cost roll-forward testing |
| Depreciation manipulation | Useful life extended; residual value increased; in-service date delayed | Asset master change log; asset class comparisons; CIP aging |
| Subledger bypass | Manual postings to control accounts; reconciling differences carried forward | Control account posting report; reconciliation review |
| One-time account abuse | Payments to one-time accounts that bypass master data checks | Extract and analyze one-time payee data held on documents |

**Historical illustration.** In the Enron-era and later cases involving improper capitalization or unsupported adjustments, a recurring pattern is that transactions are recorded through manual journals or altered parameters rather than through the controlled subledger flow. The practical lesson is to test the path an amount took into the GL (subledger versus manual) as much as the amount itself.

#### Step 8: Investigating a Flagged Record or Transaction

1. Obtain the master record, its full change history, and the audit-log entries for creation, change and approval.
2. Identify who created, changed and approved the record, and examine the timing relative to the transactions it processed.
3. Trace the transactions to supporting documents: contract, purchase order, goods receipt, delivery evidence, timesheets, bank statements.
4. Verify existence independently: business registry, tax authority verification, physical address, telephone confirmation using independently sourced contact data.
5. Compare the master data to related parties: employees, officers, other vendors and customers (address, phone, bank, tax ID, email domain).
6. Trace payments through the bank statement to the beneficiary account and identify the account holder.
7. Quantify the exposure: total invoiced, total paid, period and accounts affected, and effect on each financial statement line.
8. Preserve evidence under a documented chain of custody and consider legal and privacy constraints before interviews or further data collection.

#### Limitations and False Positives

- Legitimate sole proprietors may share an address or bank account with an employee. Related-party relationships can be properly approved and disclosed.
- Vendors with PO boxes and missing phone numbers occur naturally in some industries and regions. Thresholds should be calibrated to the entity.
- Repeated invoices of identical amounts are normal for rent, retainers and subscriptions.
- Fuzzy matching produces false positives for similarly named but distinct entities (for example, franchises or affiliates) and false negatives for deliberately obscured duplicates.
- Missing or incomplete change logs can hide manipulation. The absence of a log entry is not evidence that no change occurred.
- Analytic output supports professional judgment and requires corroboration with independent evidence.

---

### Common Pitfalls and Edge Cases

- **Current-state master data.** A snapshot taken after the event may not show the earlier value. Use change documents and period-end snapshots.
- **Effective dating.** Some systems store time-dependent attributes (for example, SAP asset time-dependent data or HR infotype validity periods). Queries must select the record valid on the transaction date.
- **One-time and generic accounts.** Payee data held on documents, and shared or generic user IDs, escape ordinary master data analytics and individual accountability.
- **Subledger-GL period mismatch.** The subledger can be open when the GL is closed, so period-end totals must be compared at the same cut-off.
- **Join multiplication.** Joining invoices and payments to the same vendor in one query multiplies rows. Aggregate each side first.
- **Multi-currency subledgers.** Open items exist in transaction and local currency. Revaluation adjusts the GL balance of a control account, so reconciliation must use the right amount field and treatment.
- **Compatibility views and data migration.** In newer ERP versions, legacy open-item tables may be views over a unified journal table, and migrated records may carry conversion batch markers.
- **Archiving.** Older subledger and change log entries may be archived and absent from live tables.
- **Master data duplicates created legitimately.** Multiple company codes or purchasing organizations can hold the same partner by design, so uniqueness tests should consider the organizational level.
- **Blocked is not deleted.** Blocked records remain in the data and can be unblocked, so analysis of dormant and blocked records should include their unblocking history.

---

**Conclusion**

Subledgers and master data form two layers beneath the general ledger. Master data defines the entities and parameters that transactions reference, and subledgers record the detailed activity and feed the GL through control accounts. Controls therefore need to operate on both layers: governed creation and change of master records (with independent approval, verification of sensitive fields and complete change logging), and integrity between subledger and GL (protected control accounts, interface monitoring and timely reconciliation). For the forensic accountant, the same structure defines where to look. Master data tests (related-party matches, duplicates, new-vendor and bank-change patterns, valuation parameter changes) identify the setup of a scheme, and subledger reconciliation and transaction tests identify its execution. Reliable conclusions require validating the completeness of the data and change history first, then applying targeted tests, then corroborating flagged items with independent evidence.

**Related Topics**

- Vendor master data fraud, shell company detection and procure-to-pay analytics
- Payroll fraud analytics and HR-to-payroll reconciliation
- Customer master analytics, revenue recognition (ASC 606, IFRS 15) and lapping detection
- Inventory costing methods, valuation (ASC 330, IAS 2) and physical count reconciliation
- Fixed asset accounting, capitalization policy and depreciation estimates (ASC 360, IAS 16)
- Allowance for credit losses (ASC 326, IFRS 9) and aging analysis
- Segregation of duties analysis and access-conflict matrices in ERP systems
- ERP change-log (change document) analysis and audit trail integrity
- Master data management (MDM) architecture and data quality programs
- Data migration, conversion testing and opening balance reconciliation
- Fuzzy matching, entity resolution and link analysis techniques
- Business email compromise and payment fraud controls