## General Ledger Structure and Journal Entry Flow


### Scope and Context

The **general ledger (GL)** is the central repository of an entity's accounting records. It organizes every recorded financial effect by account and accounting period, and it is the system of record from which the trial balance and financial statements are produced. A **journal entry (JE)** is the atomic unit of recording: a balanced set of debit and credit lines documenting one economic event or adjustment.

In an ERP environment (SAP, Oracle, Microsoft Dynamics 365, NetSuite and similar), the GL is the convergence point for **subledgers** (detailed transaction records for payables, receivables, fixed assets, inventory and payroll that post summarized results to the GL through control accounts) and for manual adjustments. For forensic accountants, the GL and its journal population are the primary evidence base. Journal entries are a main mechanism through which management override of controls and financial statement manipulation are carried out, which is why audit standards require journal entry testing.

**Key Points**

- The GL is built from two linked structures: **master data** (chart of accounts, ledgers, calendars, currencies) and **transactional data** (journal headers and lines, period balances).
- Every posted entry must satisfy $\sum Debits = \sum Credits$ at the document level.
- Subledger transactions reach the GL through automated account determination. Manual entries are the highest-risk channel.
- A posted entry should be immutable. Corrections are made through reversing or adjusting entries so the audit trail stays intact.
- A balanced trial balance proves arithmetic equality only. It does not prove that entries are valid, complete, authorized or correctly classified.
- Table names, field names and behaviors cited for specific ERP products are representative and **version- and configuration-dependent**. Verify them against the system's data dictionary before building queries.

---

### Accounting Foundations

#### Double-Entry and the Accounting Equation

$$Assets = Liabilities + Equity$$



$$\sum_{i} Debit_i = \sum_{i} Credit_i \quad \text{(for every journal entry)}$$

Expanding equity to expose the income statement accounts:

$$Assets = Liabilities + Contributed\ Capital + Retained\ Earnings + (Revenue - Expenses)$$

#### Normal Balances

| Account Class | Normal Balance | Increases With | Decreases With |
| --- | --- | --- | --- |
| Assets | Debit | Debit | Credit |
| Liabilities | Credit | Credit | Debit |
| Equity | Credit | Credit | Debit |
| Revenue / Income | Credit | Credit | Debit |
| Expenses and contra-equity (e.g., dividends) | Debit | Debit | Credit |

For an account with a normal debit balance:

$$B_{end} = B_{begin} + \sum D - \sum C$$

For an account with a normal credit balance:

$$B_{end} = B_{begin} + \sum C - \sum D$$

Many databases store one signed net amount, $B = \sum D - \sum C$, and derive the presentation from the account type.

#### The Trial Balance Check

Because every posted entry balances, the sum of all signed account balances is zero:

$$\sum_{a \in \text{accounts}} (D_a - C_a) = 0$$



---

### Chart of Accounts Design

The **chart of accounts (COA)** is the structured list of all GL accounts. Its design determines reporting granularity, the controls that can be applied, and how easily anomalies can be isolated in an investigation.

#### Typical Numbering Convention

The ranges below are a common convention, not a rule. Each entity defines its own.

| Range | Class | Examples |
| --- | --- | --- |
| 1000–1999 | Assets | Cash, receivables, inventory, property, plant and equipment |
| 2000–2999 | Liabilities | Accounts payable, accrued liabilities, debt |
| 3000–3999 | Equity | Common stock, retained earnings, other comprehensive income |
| 4000–4999 | Revenue | Product sales, service revenue |
| 5000–5999 | Cost of sales | Cost of goods sold, direct labor |
| 6000–7999 | Operating expenses | Payroll, rent, depreciation, travel |
| 8000–8999 | Other income and expense | Interest, FX gain or loss, impairment |
| 9000–9999 | Statistical, clearing, suspense | Statistical counts, bridging accounts |

#### Segmented Account Structures

Modern ERPs separate the account into **segments** (dimensions) so one natural account can be analyzed across many business views.

| Segment | Purpose | Example Value |
| --- | --- | --- |
| Company / legal entity (often the balancing segment) | Ensures each legal entity's books balance independently | `01` |
| Natural account | Nature of the item (cash, rent, revenue) | `6100` |
| Cost center / department | Responsibility accounting | `410` |
| Product / business line | Profitability analysis | `PRD-A` |
| Project | Project-level cost and revenue tracking | `PRJ-2291` |
| Intercompany | Identifies the counterparty entity | `02` |

A combination such as `01-6100-410-PRD-A-PRJ-2291-00` identifies one valid posting destination. Oracle stores these as **code combinations** under the Accounting Flexfield. SAP spreads the same information across GL account, company code, cost center, profit center and segment fields.

#### Account Master Data Attributes

| Attribute | Function | Forensic Relevance |
| --- | --- | --- |
| Account type | Classifies as asset, liability, equity, revenue or expense | Drives reporting and normal-balance logic |
| Control / reconciliation account flag | Blocks direct manual posting so only subledgers post | Direct postings to control accounts indicate subledger bypass |
| Open-item management | Tracks clearing of individual items | Aged unreconciled items may hide misstatements |
| Posting allowed / blocked status | Stops postings to inactive accounts | Activity on blocked or dormant accounts |
| Group account mapping | Maps entity accounts to a consolidation COA | Mismapping can misstate group results |
| Currency control | Restricts to specific currencies | FX anomalies |
| Tax category | Forces tax code usage | Tax compliance indicators |
| Creator and creation date | Master data audit trail | New "miscellaneous" or suspense accounts created shortly before period-end |

#### COA Governance

Changes to the COA (new accounts, remapped accounts, changed attributes) should follow documented change control with independent approval. Accounts labeled "Miscellaneous," "Suspense," "Other" or "Clearing" are frequently used to park items and warrant periodic balance and activity review.

---

### Ledger Types and Structures

| Ledger Type | Purpose |
| --- | --- |
| Primary / leading ledger | The main book, usually following the entity's primary reporting framework |
| Secondary / non-leading ledger | Parallel accounting under a different framework or COA (e.g., IFRS alongside local GAAP) |
| Reporting-currency ledger | Records amounts in a currency different from the functional currency |
| Consolidation ledger | Holds eliminations and group adjustments |
| Budget / encumbrance ledger | Plans and commitments, not actuals |
| Statistical ledger | Non-monetary quantities such as headcount or square meters |

#### Accounting Calendar and Period Control

A ledger is tied to a calendar of periods (typically 12 regular periods plus, in some systems, adjustment or special periods). Period status determines whether postings are accepted.

| Status (Oracle terminology) | Meaning |
| --- | --- |
| Never opened | Period has not been activated |
| Future-entry | Entries may be prepared but not posted |
| Open | Postings accepted |
| Closed | Postings blocked; can be reopened |
| Permanently closed | Postings blocked; cannot be reopened |

SAP controls this through posting period variants and permitted period intervals, and supports up to 16 posting periods per fiscal year variant (12 regular plus up to 4 special), though configuration varies. Period reopening events are themselves a forensic data point.

#### Currency Concepts

- **Transaction (document) currency**: the currency of the original event.
- **Functional (local, ledger) currency**: the primary currency of the entity's economic environment.
- **Reporting (group) currency**: the currency used for consolidated presentation.

---

### Data Model

#### Header and Line Structure

Every ERP journal follows a **header/line** pattern.

**Header-level attributes (common):**

- Unique entry identifier and a human-readable document or journal number
- Ledger and company or legal entity
- Document date, posting date and accounting period
- Source system or subledger, and journal category or document type
- Currency and exchange rate
- Description or header text
- Status (draft, parked, pending approval, approved, posted, reversed)
- Creator, approver and poster identifiers with timestamps
- Reference to the originating document (invoice number, purchase order)
- Reversal linkage (the entry reversed, or the entry that reverses this one)

**Line-level attributes (common):**

- Line number and account (or code combination)
- Debit and credit amount in transaction currency and in ledger currency
- Dimensions (cost center, profit center, project, product)
- Line description, assignment or reference field
- Tax code and clearing document reference

#### Entity-Relationship View

```mermaid
erDiagram
    LEDGER ||--o{ PERIOD : defines
    LEDGER ||--o{ JOURNAL_HEADER : records
    PERIOD ||--o{ JOURNAL_HEADER : receives
    JOURNAL_HEADER ||--|{ JOURNAL_LINE : contains
    ACCOUNT ||--o{ JOURNAL_LINE : "is posted to"
    ACCOUNT ||--o{ BALANCE : summarized_in
    PERIOD ||--o{ BALANCE : scopes
    JOURNAL_HEADER ||--o| JOURNAL_HEADER : reverses
    LEDGER {
        int ledger_id PK
        string currency_code
        string accounting_framework
    }
    PERIOD {
        int period_id PK
        int ledger_id FK
        date start_date
        date end_date
        string status
    }
    ACCOUNT {
        bigint account_id PK
        string account_code
        string account_type
        char normal_balance
        boolean is_control_account
    }
    JOURNAL_HEADER {
        bigint je_id PK
        bigint je_number
        date posting_date
        string source
        string status
        string created_by
        string approved_by
        string posted_by
        timestamp created_at
        bigint reverses_je_id FK
    }
    JOURNAL_LINE {
        bigint je_id FK
        int line_number
        bigint account_id FK
        decimal debit_amount
        decimal credit_amount
        string cost_center
    }
    BALANCE {
        int ledger_id FK
        int period_id FK
        bigint account_id FK
        decimal period_debit
        decimal period_credit
    }
```

#### ERP Table Mapping (Reference)

Names are representative and **version-dependent**. Confirm against the data dictionary of the specific system.

| Concept | SAP (ECC / S/4HANA) | Oracle (EBS / Fusion) | Microsoft Dynamics 365 Finance |
| --- | --- | --- | --- |
| Journal header | `BKPF` | `GL_JE_HEADERS` (batches in `GL_JE_BATCHES`) | `LedgerJournalTable` (unposted); `GeneralJournalEntry` (posted) |
| Journal line | `BSEG` (ECC); `ACDOCA` Universal Journal (S/4HANA) | `GL_JE_LINES` | `LedgerJournalTrans` (unposted); `GeneralJournalAccountEntry` (posted) |
| Account master | `SKA1` (chart level), `SKB1` (company code level) | `GL_CODE_COMBINATIONS` plus segment value sets | `MainAccount`, ledger dimension |
| Period balances | `GLT0` (ECC); views over `ACDOCA` (S/4HANA) | `GL_BALANCES` | Derived from posted account entries |
| Import staging | Batch input and upload tools | `GL_INTERFACE` (Journal Import) | Journal import and data entities |
| Subledger-to-GL linkage | Reference procedure and key fields in `BKPF` | `XLA_AE_HEADERS` / `XLA_AE_LINES`, `GL_IMPORT_REFERENCES` | Subledger voucher linkage tables |
| Period control | Posting period variant (`T001B`) | `GL_PERIOD_STATUSES` | Ledger calendar and period status |
| Change log | `CDHDR` / `CDPOS` (change documents) | Audit tables and "who" columns | Database log / audit configuration |

**Selected SAP field references (ECC naming):**

| Field | Meaning |
| --- | --- |
| `BUKRS` | Company code |
| `BELNR` / `GJAHR` | Document number / fiscal year (with company code, the document key) |
| `BLART` | Document type (e.g., `SA` G/L account document, `KR` vendor invoice, `DR` customer invoice, `WE` goods receipt) |
| `BLDAT` / `BUDAT` / `CPUDT` / `CPUTM` | Document date / posting date / entry date / entry time |
| `USNAM` / `TCODE` | User name / transaction code used |
| `XBLNR` | External reference |
| `STBLG` | Reversal document number |
| `BUZEI` / `BSCHL` / `SHKZG` | Line item number / posting key (e.g., 40 debit G/L, 50 credit G/L) / debit-credit indicator |
| `HKONT` | G/L account |
| `DMBTR` / `WRBTR` | Amount in local currency / amount in document currency |
| `KOSTL` / `PRCTR` | Cost center / profit center |

In S/4HANA, `ACDOCA` unifies financial and management accounting line items in a single table (the **Universal Journal**), with fields such as ledger (`RLDNR`), account (`RACCT`) and amounts in company code and transaction currencies [version-dependent].

#### Reference Relational Schema

The following PostgreSQL-style schema is a simplified single-currency model suitable for teaching and for building forensic test data. Production ERPs add multi-currency columns, dimension fields and many more controls.

```sql
CREATE TABLE gl_account (
    account_id         BIGINT PRIMARY KEY,
    account_code       VARCHAR(30)  NOT NULL UNIQUE,
    account_name       VARCHAR(200) NOT NULL,
    account_type       VARCHAR(10)  NOT NULL
        CHECK (account_type IN ('ASSET','LIABILITY','EQUITY','REVENUE','EXPENSE')),
    normal_balance     CHAR(1)      NOT NULL CHECK (normal_balance IN ('D','C')),
    is_control_account BOOLEAN      NOT NULL DEFAULT FALSE,
    allow_manual_post  BOOLEAN      NOT NULL DEFAULT TRUE,
    parent_account_id  BIGINT REFERENCES gl_account(account_id),
    is_active          BOOLEAN      NOT NULL DEFAULT TRUE
);

CREATE TABLE gl_period (
    period_id    INT PRIMARY KEY,
    ledger_id    INT  NOT NULL,
    fiscal_year  INT  NOT NULL,
    period_num   INT  NOT NULL,
    start_date   DATE NOT NULL,
    end_date     DATE NOT NULL,
    status       VARCHAR(10) NOT NULL
        CHECK (status IN ('FUTURE','OPEN','CLOSED','LOCKED')),
    UNIQUE (ledger_id, fiscal_year, period_num)
);

CREATE TABLE gl_journal_header (
    je_id          BIGINT PRIMARY KEY,
    ledger_id      INT         NOT NULL,
    je_number      BIGINT      NOT NULL,
    period_id      INT         NOT NULL REFERENCES gl_period(period_id),
    document_date  DATE        NOT NULL,
    posting_date   DATE        NOT NULL,
    source         VARCHAR(20) NOT NULL,      -- 'AP','AR','FA','INV','PAYROLL','MANUAL'
    category       VARCHAR(30) NOT NULL,
    currency_code  CHAR(3)     NOT NULL,
    description    VARCHAR(500),
    status         VARCHAR(10) NOT NULL DEFAULT 'DRAFT'
        CHECK (status IN ('DRAFT','APPROVED','POSTED')),
    created_by     VARCHAR(50) NOT NULL,
    created_at     TIMESTAMP   NOT NULL DEFAULT now(),
    approved_by    VARCHAR(50),
    approved_at    TIMESTAMP,
    posted_by      VARCHAR(50),
    posted_at      TIMESTAMP,
    reverses_je_id BIGINT REFERENCES gl_journal_header(je_id),
    UNIQUE (ledger_id, je_number),
    CHECK (approved_by IS NULL OR approved_by <> created_by)   -- basic segregation of duties
);

CREATE TABLE gl_journal_line (
    je_id            BIGINT NOT NULL REFERENCES gl_journal_header(je_id),
    line_number      INT    NOT NULL,
    account_id       BIGINT NOT NULL REFERENCES gl_account(account_id),
    cost_center      VARCHAR(20),
    debit_amount     NUMERIC(20,2) NOT NULL DEFAULT 0 CHECK (debit_amount  >= 0),
    credit_amount    NUMERIC(20,2) NOT NULL DEFAULT 0 CHECK (credit_amount >= 0),
    line_description VARCHAR(500),
    PRIMARY KEY (je_id, line_number),
    CHECK (NOT (debit_amount > 0 AND credit_amount > 0))
);

CREATE TABLE gl_balance (
    ledger_id     INT    NOT NULL,
    period_id     INT    NOT NULL REFERENCES gl_period(period_id),
    account_id    BIGINT NOT NULL REFERENCES gl_account(account_id),
    period_debit  NUMERIC(20,2) NOT NULL DEFAULT 0,
    period_credit NUMERIC(20,2) NOT NULL DEFAULT 0,
    PRIMARY KEY (ledger_id, period_id, account_id)
);
```

---

### Journal Entry Types and Sources

| Entry Type | Purpose | Typical Source | Principal Risk |
| --- | --- | --- | --- |
| Standard / operational | Records routine transactions (sales, purchases, payments) | Subledger, automated | Low when automated; account determination errors |
| Manual | Records items not captured by subledgers | User keyed or spreadsheet upload | Highest: override, concealment, error |
| Recurring | Repeats a template (rent, amortization) | Template or scheduler | Stale templates, unauthorized template changes |
| Accrual | Recognizes revenue or expense before cash movement | Manual or automated | Estimation bias, earnings management |
| Reversing (auto-reversing) | Accrual reversed at the start of the next period | Flag on original entry | Misuse to shift results across periods |
| Adjusting | Corrects balances to accrual-basis amounts (deferrals, depreciation, reserves) | Manual | Judgmental amounts, unsupported estimates |
| Reclassification | Moves amounts between accounts or dimensions | Manual | Hiding expenses in assets; misclassification |
| Allocation | Distributes shared costs by a driver | Scheduler or manual | Inappropriate drivers |
| Revaluation | Remeasures foreign-currency monetary balances | System program | Rate manipulation |
| Intercompany | Records transactions between group entities | Subledger or manual | Mismatches, unexplained eliminations |
| Consolidation / top-side | Eliminations and group adjustments, often outside the ERP | Consolidation tool or spreadsheet | Unsupported, unlogged adjustments |
| Closing / carry-forward | Transfers net income to retained earnings | System program | Rare but sensitive |
| Statistical / memo | Non-monetary tracking | Manual or system | Low financial risk |
| Correction / reversal | Offsets an erroneous posted entry | Manual | Used to conceal the original entry |

---

### Journal Entry Flow

#### Overview

The flow below traces an economic event from origination to financial reporting.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 310" width="760" height="310" role="img" aria-label="Journal entry flow from source events to financial statements">
<title>Journal Entry Flow: Source to Financial Statements (svg_diagram)</title>
<rect x="0" y="0" width="760" height="310" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="30" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#111111">Journal Entry Flow: Source to Financial Statements (svg_diagram)</text>
<g font-family="Arial, Helvetica, sans-serif" fill="#111111" text-anchor="middle">
<rect x="24" y="55" width="120" height="100" rx="8" fill="#E3F2FD" stroke="#1565C0" />
<text x="84" y="78" font-size="11" font-weight="bold">1. Source Event</text>
<text x="84" y="100" font-size="10">Invoice, receipt,</text>
<text x="84" y="114" font-size="10">payroll, asset or</text>
<text x="84" y="128" font-size="10">manual request</text>
<rect x="172" y="55" width="120" height="100" rx="8" fill="#E8F5E9" stroke="#2E7D32" />
<text x="232" y="78" font-size="11" font-weight="bold">2. Entry Creation</text>
<text x="232" y="100" font-size="10">Account coding,</text>
<text x="232" y="114" font-size="10">subledger rules,</text>
<text x="232" y="128" font-size="10">header + lines</text>
<rect x="320" y="55" width="120" height="100" rx="8" fill="#FFF3E0" stroke="#EF6C00" />
<text x="380" y="78" font-size="11" font-weight="bold">3. Validation</text>
<text x="380" y="100" font-size="10">Balanced, valid</text>
<text x="380" y="114" font-size="10">accounts, open</text>
<text x="380" y="128" font-size="10">period, approval</text>
<rect x="468" y="55" width="120" height="100" rx="8" fill="#F3E5F5" stroke="#6A1B9A" />
<text x="528" y="78" font-size="11" font-weight="bold">4. Posting</text>
<text x="528" y="100" font-size="10">Ledger balances</text>
<text x="528" y="114" font-size="10">updated; entry</text>
<text x="528" y="128" font-size="10">locked</text>
<rect x="616" y="55" width="120" height="100" rx="8" fill="#E0F7FA" stroke="#00838F" />
<text x="676" y="78" font-size="11" font-weight="bold">5. Reporting</text>
<text x="676" y="100" font-size="10">Trial balance,</text>
<text x="676" y="114" font-size="10">financial</text>
<text x="676" y="128" font-size="10">statements</text>
</g>
<line x1="144" y1="105" x2="170" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="292" y1="105" x2="318" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="440" y1="105" x2="466" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="588" y1="105" x2="614" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="24" y="175" width="712" height="44" rx="8" fill="#FFF8E1" stroke="#F9A825" />
<text x="380" y="202" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Audit trail captured at every stage: user ID, timestamps, document number, source reference, change log</text>
<rect x="24" y="235" width="712" height="52" rx="8" fill="#FCE4EC" stroke="#C2185B" />
<text x="380" y="257" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Corrections after posting use a reversal or adjusting entry;</text>
<text x="380" y="273" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">a posted entry is not deleted or overwritten.</text>
</svg>

#### Entry Lifecycle States

```mermaid
flowchart TD
    A["Draft or Parked"] --> B{"Balanced and valid?"}
    B -- No --> A
    B -- Yes --> C["Submitted for approval"]
    C --> D{"Approver decision"}
    D -- Reject --> A
    D -- Approve --> E{"Period open and posting date valid?"}
    E -- No --> F["Blocked or re-dated to open period"]
    F --> A
    E -- Yes --> G["Posted"]
    G --> H["Ledger balances updated"]
    H --> I["Trial balance and financial reports"]
    G --> J["Reversal entry (offsets original)"]
    G --> K["Adjusting entry (corrects balance)"]
    J --> C
    K --> C
```

#### Subledger-to-GL Interaction (Generic Sequence)

```mermaid
sequenceDiagram
    participant U as User or Process
    participant S as Subledger
    participant R as Account Determination Rules
    participant V as GL Validation
    participant L as General Ledger
    U->>S: Enter or generate transaction
    S->>R: Request accounting for event
    R-->>S: Debit and credit lines derived
    S->>V: Transfer or post journal
    V->>V: Check balance, accounts, period, dimensions
    alt Validation fails
        V-->>S: Reject to error queue
    else Validation passes
        V->>L: Update ledger lines and period balances
        L-->>S: Return GL document reference
    end
```

#### Stage-by-Stage Detail

**Stage 1: Initiation.** An economic event occurs (goods received, invoice approved, payroll run completed) or a user identifies a need for a manual adjustment. Operational documents (purchase orders, goods receipts, invoices) carry the business data from which the accounting will be derived.

**Stage 2: Account determination and entry creation.** In integrated ERPs, accounting is derived from configuration:

- SAP uses automatic account determination (for example, valuation and posting rules for inventory and goods receipt/invoice receipt clearing).
- Oracle uses Subledger Accounting (SLA) rules, which map events to journal lines through account derivation rules.
- Dynamics 365 uses posting profiles and ledger posting definitions.

Because the accounting is rule-driven, a configuration error affects every transaction of that type, and unauthorized configuration changes are a significant control risk.

**Stage 3: Transfer to the GL.** Subledger entries reach the GL either in real time (SAP's integrated posting) or through a transfer and import process (Oracle's Transfer Journal Entries to GL, followed by Journal Import from an interface table). Manual entries are keyed directly into GL journal screens or uploaded from spreadsheets through a journal upload template.

**Stage 4: Validation.** The system typically checks:

1. The entry balances (total debits equal total credits, in both transaction and ledger currency).
2. Every account or code combination exists, is active, and allows posting from the source.
3. The posting date falls in an open period for the ledger and company.
4. Required dimensions (cost center, project) are populated and valid.
5. Currency and exchange rate are valid.
6. Tolerances and authorization limits are respected.

**Stage 5: Approval.** Workflow routes entries above thresholds or from specific sources to an approver independent of the preparer. Parked, held or saved entries do not update balances until released.

**Stage 6: Posting.** On posting, the system:

1. Assigns a permanent document or journal number (sequential or from number ranges).
2. Stamps the posting user, date and time.
3. Writes lines to the ledger tables and updates period balances.
4. Locks the document against change.
5. Records links to source documents for drill-down.

**Stage 7: Balance maintenance and reconciliation.** Subledger totals are reconciled to GL control accounts:

$$\sum_{i} AR_i = GL_{AR\ control}, \qquad \sum_{j} AP_j = GL_{AP\ control}$$

Differences indicate manual postings to control accounts, timing differences or integration failures.

**Stage 8: Period-end close and reporting.** After accruals, adjustments, reconciliations and eliminations, the period is closed and the trial balance feeds the income statement, balance sheet, cash flow statement and disclosures.

#### Posting Dates and Their Meanings

| Date Field | Meaning | Forensic Use |
| --- | --- | --- |
| Document date | Date of the underlying business document (invoice date) | Matches the evidence the entry relies on |
| Posting date | Date that determines the accounting period | Cut-off testing |
| Entry or creation date and time | When the user actually keyed the entry (system-stamped) | Back-dating and off-hours analysis |
| Approval date and time | When the approver released the entry | Approval latency; approval after posting |
| Value or clearing date | When an open item was cleared | Aging and settlement analysis |

---

### Subledger Integration

| Subledger Event | Typical Debit | Typical Credit |
| --- | --- | --- |
| Goods receipt (inventory purchase) | Inventory | Goods received / invoice received clearing |
| Vendor invoice (matched to receipt) | Goods received / invoice received clearing; input tax | Accounts payable (control) |
| Vendor payment | Accounts payable (control) | Cash / bank |
| Customer invoice | Accounts receivable (control) | Revenue; output tax payable |
| Customer receipt | Cash / bank | Accounts receivable (control) |
| Cost of sales on delivery | Cost of goods sold | Inventory |
| Fixed asset acquisition | Fixed asset (cost) | Accounts payable or construction in progress |
| Depreciation run | Depreciation expense | Accumulated depreciation |
| Payroll run | Salary expense; employer tax expense | Cash; withholdings payable; accrued payroll |

**Control account restriction.** ERPs typically flag subledger control (reconciliation) accounts so that manual GL postings are blocked. When that restriction is removed or bypassed, the subledger and GL can diverge, which is a classic concealment technique.

---

### Worked Example

**Example**

Northwind Components begins operations in January. The following entries are recorded.

| JE No. | Date | Account | Debit | Credit | Description |
| --- | --- | --- | --- | --- | --- |
| JE-1001 | Jan 02 | Cash | $500,000 |  | Issue common stock |
|  |  | Common Stock |  | $500,000 |  |
| JE-1002 | Jan 05 | Inventory | $120,000 |  | Purchase on credit |
|  |  | Accounts Payable |  | $120,000 |  |
| JE-1003 | Jan 12 | Accounts Receivable | $200,000 |  | Credit sale |
|  |  | Sales Revenue |  | $200,000 |  |
| JE-1004 | Jan 12 | Cost of Goods Sold | $110,000 |  | Cost of goods sold |
|  |  | Inventory |  | $110,000 |  |
| JE-1005 | Jan 20 | Cash | $150,000 |  | Customer collection |
|  |  | Accounts Receivable |  | $150,000 |  |
| JE-1006 | Jan 25 | Accounts Payable | $80,000 |  | Supplier payment |
|  |  | Cash |  | $80,000 |  |
| JE-1007 | Jan 31 | Wages Expense | $30,000 |  | Accrue unpaid wages (auto-reversing) |
|  |  | Accrued Wages |  | $30,000 |  |

**Ledger balances after posting:**

| Account | Calculation | Ending Balance |
| --- | --- | --- |
| Cash | 500,000 + 150,000 − 80,000 | $570,000 Dr |
| Accounts Receivable | 200,000 − 150,000 | $50,000 Dr |
| Inventory | 120,000 − 110,000 | $10,000 Dr |
| Accounts Payable | 120,000 − 80,000 | $40,000 Cr |
| Accrued Wages | 30,000 | $30,000 Cr |
| Common Stock | 500,000 | $500,000 Cr |
| Sales Revenue | 200,000 | $200,000 Cr |
| Cost of Goods Sold | 110,000 | $110,000 Dr |
| Wages Expense | 30,000 | $30,000 Dr |

**Output (Trial Balance, January 31)**

| Account | Debit | Credit |
| --- | --- | --- |
| Cash | $570,000 |  |
| Accounts Receivable | $50,000 |  |
| Inventory | $10,000 |  |
| Accounts Payable |  | $40,000 |
| Accrued Wages |  | $30,000 |
| Common Stock |  | $500,000 |
| Sales Revenue |  | $200,000 |
| Cost of Goods Sold | $110,000 |  |
| Wages Expense | $30,000 |  |
| **Totals** | **$770,000** | **$770,000** |

**Verification against the accounting equation:**

$$Net\ Income = 200{,}000 - 110{,}000 - 30{,}000 = 60{,}000$$



$$Assets = 570{,}000 + 50{,}000 + 10{,}000 = 630{,}000$$



$$Liabilities + Equity = (40{,}000 + 30{,}000) + (500{,}000 + 60{,}000) = 630{,}000$$

#### Reversing Entry Behavior

JE-1007 is flagged auto-reversing. On February 1 the system generates:

| JE No. | Date | Account | Debit | Credit |
| --- | --- | --- | --- | --- |
| JE-1008 | Feb 01 | Accrued Wages | $30,000 |  |
|  |  | Wages Expense |  | $30,000 |

On February 15 the company pays $60,000 in wages, of which $30,000 relates to January:

| JE No. | Date | Account | Debit | Credit |
| --- | --- | --- | --- | --- |
| JE-1009 | Feb 15 | Wages Expense | $60,000 |  |
|  |  | Cash |  | $60,000 |

February wages expense is $60{,}000 - 30{,}000 = 30{,}000$, which equals the portion of the payment that relates to February. The reversal avoids having to split the payment between periods.

#### Closing Entries (Conceptual)

At year-end, temporary accounts are transferred to retained earnings:

| Account | Debit | Credit |
| --- | --- | --- |
| Sales Revenue | $200,000 |  |
| Cost of Goods Sold |  | $110,000 |
| Wages Expense |  | $30,000 |
| Retained Earnings |  | $60,000 |

$$RE_{end} = RE_{begin} + NI - Dividends$$

Most ERPs do not post a literal closing entry each period. A year-end balance carry-forward program (for example, SAP's G/L balance carry-forward) moves the net result to retained earnings and brings forward balance sheet balances [implementation varies by system].

---

### Posting Logic Implementation

The following PostgreSQL function illustrates the validation and posting stages. It is **illustrative**. Real ERPs implement these controls with far more depth, and behavior varies by product.

```sql
CREATE OR REPLACE FUNCTION post_journal(p_je_id BIGINT, p_user VARCHAR)
RETURNS VOID AS $fn$
DECLARE
    h            gl_journal_header%ROWTYPE;
    v_imbalance  NUMERIC(20,2);
BEGIN
    SELECT * INTO h FROM gl_journal_header WHERE je_id = p_je_id FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Journal % not found', p_je_id;
    END IF;

    IF h.status <> 'APPROVED' THEN
        RAISE EXCEPTION 'Journal % is not approved (status = %)', p_je_id, h.status;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM gl_journal_line WHERE je_id = p_je_id) THEN
        RAISE EXCEPTION 'Journal % has no lines', p_je_id;
    END IF;

    -- 1. Balance check
    SELECT COALESCE(SUM(debit_amount), 0) - COALESCE(SUM(credit_amount), 0)
      INTO v_imbalance
      FROM gl_journal_line WHERE je_id = p_je_id;
    IF v_imbalance <> 0 THEN
        RAISE EXCEPTION 'Journal % is out of balance by %', p_je_id, v_imbalance;
    END IF;

    -- 2. Period check: period must be open and contain the posting date
    PERFORM 1 FROM gl_period
     WHERE period_id = h.period_id
       AND status = 'OPEN'
       AND h.posting_date BETWEEN start_date AND end_date;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Posting date % is outside an open period', h.posting_date;
    END IF;

    -- 3. Account checks: active accounts only; no manual postings to restricted accounts
    IF EXISTS (SELECT 1 FROM gl_journal_line l
                 JOIN gl_account a ON a.account_id = l.account_id
                WHERE l.je_id = p_je_id AND a.is_active = FALSE) THEN
        RAISE EXCEPTION 'Journal % references an inactive account', p_je_id;
    END IF;
    IF h.source = 'MANUAL' AND EXISTS (
           SELECT 1 FROM gl_journal_line l
             JOIN gl_account a ON a.account_id = l.account_id
            WHERE l.je_id = p_je_id AND a.allow_manual_post = FALSE) THEN
        RAISE EXCEPTION 'Manual posting to a restricted account in journal %', p_je_id;
    END IF;

    -- 4. Update balances
    INSERT INTO gl_balance (ledger_id, period_id, account_id, period_debit, period_credit)
    SELECT h.ledger_id, h.period_id, l.account_id,
           SUM(l.debit_amount), SUM(l.credit_amount)
      FROM gl_journal_line l
     WHERE l.je_id = p_je_id
     GROUP BY l.account_id
    ON CONFLICT (ledger_id, period_id, account_id)
    DO UPDATE SET period_debit  = gl_balance.period_debit  + EXCLUDED.period_debit,
                  period_credit = gl_balance.period_credit + EXCLUDED.period_credit;

    -- 5. Mark posted with audit stamps
    UPDATE gl_journal_header
       SET status = 'POSTED', posted_by = p_user, posted_at = now()
     WHERE je_id = p_je_id;
END;
$fn$ LANGUAGE plpgsql;
```

**Immutability trigger for posted lines:**

```sql
CREATE OR REPLACE FUNCTION block_posted_line_changes() RETURNS TRIGGER AS $fn$
DECLARE
    v_je BIGINT;
BEGIN
    v_je := CASE WHEN TG_OP = 'INSERT' THEN NEW.je_id ELSE OLD.je_id END;
    IF EXISTS (SELECT 1 FROM gl_journal_header
                WHERE je_id = v_je AND status = 'POSTED') THEN
        RAISE EXCEPTION 'Posted journals are immutable; use a reversal entry';
    END IF;
    IF TG_OP = 'DELETE' THEN RETURN OLD; END IF;
    RETURN NEW;
END;
$fn$ LANGUAGE plpgsql;

CREATE TRIGGER trg_block_posted_line_changes
BEFORE INSERT OR UPDATE OR DELETE ON gl_journal_line
FOR EACH ROW EXECUTE FUNCTION block_posted_line_changes();
```

**Generating a reversal** (psql-style parameters; the reversal header is created first with `reverses_je_id` set to the original entry):

```sql
INSERT INTO gl_journal_line
    (je_id, line_number, account_id, cost_center, debit_amount, credit_amount, line_description)
SELECT :new_je_id, line_number, account_id, cost_center,
       credit_amount,   -- debit and credit swapped
       debit_amount,
       'Reversal of journal ' || :orig_je_id
  FROM gl_journal_line
 WHERE je_id = :orig_je_id;
```

---

### Period-End Close Flow

#### Typical Close Sequence

| Step | Activity | Reason for Order |
| --- | --- | --- |
| 1 | Complete operational cut-off (receipts, shipments, invoices) | Establishes the transaction population |
| 2 | Close subledgers (inventory, payables, receivables, fixed assets, payroll) | Subledger entries must be final before transfer |
| 3 | Transfer and post subledger accounting to the GL | Ensures the GL reflects all subledger activity |
| 4 | Post accruals, deferrals and recurring entries | Matches revenue and expense to the correct period |
| 5 | Run depreciation, amortization and allocations | Depends on closed asset and cost data |
| 6 | Revalue foreign-currency monetary balances | Uses period-end rates |
| 7 | Reconcile subledgers and bank to control accounts | Detects integration and posting differences |
| 8 | Post intercompany entries and eliminate | Requires both sides finalized |
| 9 | Post estimates and reserves (allowances, warranties, impairment) | Judgmental; typically requires management review |
| 10 | Review trial balance, flux analysis and the journal entry review report | Detects errors and unusual entries |
| 11 | Soft close (restricted posting), then hard close (period locked) | Controls late entries |
| 12 | Produce financial statements and disclosures | Final output |

#### Adjusting Entry Categories

| Category | Example Entry |
| --- | --- |
| Accrued expense | Dr Utilities expense / Cr Accrued liabilities |
| Accrued revenue | Dr Unbilled receivables / Cr Revenue |
| Deferred revenue release | Dr Deferred revenue / Cr Revenue |
| Prepaid expense amortization | Dr Rent expense / Cr Prepaid rent |
| Depreciation | Dr Depreciation expense / Cr Accumulated depreciation |
| Allowance for credit losses | Dr Bad debt expense / Cr Allowance |

---

### Multi-Currency Mechanics

Under US GAAP (ASC 830) and IFRS (IAS 21), foreign-currency transactions are **remeasured** into the functional currency, and foreign operations are **translated** into the reporting currency. Remeasurement gains and losses go to profit or loss. Translation differences go to other comprehensive income (cumulative translation adjustment).

For a monetary item, the exchange difference is:

$$FX\ Difference = Amount_{FC} \times (Rate_{settle} - Rate_{book})$$

**Example**

A US-dollar functional-currency entity receives a EUR 10,000 vendor invoice when EUR/USD is 1.08, then settles it when the rate is 1.10.

| Event | Debit | Credit |
| --- | --- | --- |
| Invoice booked (10,000 × 1.08) | Expense $10,800 | Accounts Payable $10,800 |
| Payment (10,000 × 1.10) | Accounts Payable $10,800; FX Loss $200 | Cash $11,000 |

$$10{,}000 \times (1.10 - 1.08) = 200 \text{ (loss, because the liability grew in USD terms)}$$

At each period-end, open monetary balances are revalued at the closing rate and the unrealized difference is posted, commonly with an automatic reversal on the first day of the next period. ERPs also generate **rounding difference lines** when converting multi-line entries, so small remnants in functional currency are normal and are posted to designated rounding accounts.

---

### Intercompany Entries

When Entity A sells to Entity B within the same group, each entity books its own side:

| Entity | Debit | Credit |
| --- | --- | --- |
| A (seller) | Intercompany receivable from B | Intercompany revenue |
| B (buyer) | Inventory or expense | Intercompany payable to A |

On consolidation the group eliminates the balances and the intragroup revenue and cost. If the intercompany receivable and payable do not agree, the difference lands in suspense or elimination-difference accounts. Persistent, unexplained intercompany differences are a recognized red flag because they can conceal unsupported entries.

---

### Internal Controls Over the Ledger and Journal Entries

**Control Framework**

| Control Objective | Typical Preventive Controls | Typical Detective Controls |
| --- | --- | --- |
| Authorization | Workflow approval, authorization limits by user and amount | Journal entry review report, management review |
| Segregation of duties | Role design separating preparation, approval, posting and master data maintenance | Periodic user-access and conflict reviews |
| Completeness | Sequential numbering, interface error queues | Gap analysis, subledger-to-GL reconciliation |
| Accuracy | Mandatory balance checks, validation rules, required fields | Flux and trend analysis, tolerance reporting |
| Cut-off | Period locks and posting-period variants | Review of entries posted after close or back-dated |
| Restricted accounts | Block manual posting to control accounts | Exception reports on manual postings |
| Master data integrity | Dual approval of COA and rule changes | Change-log reviews of accounts and account determination |
| Audit trail | Immutable posted entries, enabled change logging | Log integrity monitoring |
| Privileged access | Firefighter or emergency IDs with logging | Review of emergency-ID activity |

**Information technology general controls (ITGCs)** underpin all of the above: logical access management, program change management (including configuration of posting rules), and computer operations (job scheduling, interfaces, backup). Weak ITGCs undermine reliance on automated controls and on the completeness of data extracted for analysis.

**Sequence gaps can have innocent causes.** Number-range buffering or cached database sequences can produce gaps in document numbers without any deletion having occurred [system-dependent]. A gap is a prompt for inquiry, not proof of wrongdoing.

---

### Forensic Examination of the Ledger and Journal Entries

#### Why Journal Entries Are a Fraud Focus

Audit standards (PCAOB AS 2401, AICPA AU-C 240, ISA 240) require auditors to treat **management override of controls** as a risk present in every engagement and to test the appropriateness of journal entries and other adjustments. The standards describe the procedures broadly as understanding the financial reporting process and related controls, identifying and selecting entries for testing, inquiring of individuals involved in the process, and considering entries made at the end of or after the reporting period. Verify the current versions of these standards for exact requirements.

Fraudulent financial reporting generally requires either (a) entries to the ledger that would not occur in the normal course, or (b) alteration of recorded amounts and estimates. Both surface in journal data.

#### Step 1: Obtain and Validate the Population

1. **Define the population**: all ledgers, companies, periods (including a pre-period and post-period window) and sources, including manual, subledger and consolidation entries.
2. **Extract through a controlled, documented method** and preserve a read-only copy. Record the extraction query, date, user and a hash of the exported file (for example, `sha256sum gl_export.csv`).
3. **Reconcile completeness** to an independent control: the population's period debit and credit totals must agree to the trial balance, and opening balance plus activity must equal closing balance:

$$Opening_a + \sum D_a - \sum C_a = Closing_a$$

4. **Check data integrity**: records with null user IDs, missing posting dates, unbalanced documents, duplicate keys, truncated descriptions, and mismatches between header and line totals.
5. **Understand field semantics**: which date is document date versus posting date versus entry date, how reversals are represented, whether amounts are signed, and how multi-currency columns map.

**Completeness reconciliation query:**

```sql
SELECT b.ledger_id, b.period_id, b.account_id,
       b.period_debit  - COALESCE(s.debits, 0)  AS debit_diff,
       b.period_credit - COALESCE(s.credits, 0) AS credit_diff
FROM gl_balance b
LEFT JOIN (
    SELECT h.ledger_id, h.period_id, l.account_id,
           SUM(l.debit_amount) AS debits, SUM(l.credit_amount) AS credits
    FROM gl_journal_header h
    JOIN gl_journal_line   l ON l.je_id = h.je_id
    WHERE h.status = 'POSTED'
    GROUP BY h.ledger_id, h.period_id, l.account_id
) s ON  s.ledger_id  = b.ledger_id
    AND s.period_id  = b.period_id
    AND s.account_id = b.account_id
WHERE b.period_debit  <> COALESCE(s.debits, 0)
   OR b.period_credit <> COALESCE(s.credits, 0);
```

A non-empty result indicates that the extracted journals do not explain the reported balances, which means missing data, direct balance manipulation or an extraction error. Accounts that appear only in the journal population and not in the balance table would need a second query with the join reversed.

#### Step 2: Apply Red-Flag Tests

| Test | Rationale | Notes |
| --- | --- | --- |
| Unbalanced entries | Systems should prevent them; presence indicates data issues or control bypass | Check multi-currency rounding first |
| Gaps in sequential numbers | May indicate deleted or suppressed entries | Rule out buffering and cached sequences |
| Duplicate entries | Same account, amount, date and reference suggests double-posting or fabricated duplicates | Include near-duplicates |
| Weekend, holiday or off-hours entry | Unusual timing for business activity | Thresholds are organization-specific; 24/7 operations produce many false positives |
| Entry created by unusual or senior users | Executives rarely key entries | Include generic, shared and dormant IDs |
| Same user prepares and approves or posts | Segregation-of-duties failure | Check for use of another person's credentials |
| Round-amount entries | Estimates and fabricated entries are often round | Combine with source and size |
| Entries just below an approval threshold | Possible threshold avoidance | Examine a band beneath each limit |
| Back-dated or late entries | Posting date far earlier than entry date | Prior-period postings after close |
| Entries after period close or to prior periods | Manipulation of results after the fact | Include reopened periods |
| Period-end entries to revenue or reserves | Earnings management | Manual source only |
| Entries to rarely used accounts | Concealment or classification abuse | Compare against 12–24 months of history |
| Entries to suspense, clearing or miscellaneous accounts | Parking of unsupported items | Examine aging and clearing |
| Unusual account pairings | E.g., debit to asset and credit to expense in large amounts | Pair frequency analysis |
| Missing or vague descriptions | Poor documentation | Descriptions such as "adjustment" or "per management" |
| Entries with no source reference | Lack of supporting transaction | Manual entries without a document number |
| Reversing entries that are never reversed, or reversed in an unintended period | Distortion of period results | Match reversal pairs |
| Manual entries to control accounts | Subledger bypass | Should be blocked in configuration |
| Entries from consolidation or top-side tools outside the ERP | Lack of ERP controls | Request supporting files |

#### Step 3: SQL Tests (Against the Reference Schema)

**Unbalanced entries:**

```sql
SELECT je_id, SUM(debit_amount) - SUM(credit_amount) AS imbalance
FROM gl_journal_line
GROUP BY je_id
HAVING ROUND(SUM(debit_amount) - SUM(credit_amount), 2) <> 0;
```

**Gaps in journal numbering:**

```sql
SELECT ledger_id, je_number AS gap_after, next_number,
       next_number - je_number - 1 AS missing_count
FROM (
    SELECT ledger_id, je_number,
           LEAD(je_number) OVER (PARTITION BY ledger_id ORDER BY je_number) AS next_number
    FROM gl_journal_header
) t
WHERE next_number - je_number > 1;
```

**Weekend and off-hours manual entries (PostgreSQL date functions):**

```sql
SELECT je_id, created_by, created_at, posting_date
FROM gl_journal_header
WHERE source = 'MANUAL'
  AND (EXTRACT(ISODOW FROM created_at) IN (6, 7)
       OR EXTRACT(HOUR FROM created_at) NOT BETWEEN 6 AND 21);
```

**Large round-amount lines:**

```sql
SELECT je_id, line_number, account_id,
       GREATEST(debit_amount, credit_amount) AS amount
FROM gl_journal_line
WHERE GREATEST(debit_amount, credit_amount) >= 10000
  AND MOD(GREATEST(debit_amount, credit_amount), 1000) = 0;
```

**Back-dated entries (entered more than 30 days after the posting date):**

```sql
SELECT je_id, posting_date, CAST(created_at AS DATE) AS entry_date,
       CAST(created_at AS DATE) - posting_date AS days_back
FROM gl_journal_header
WHERE CAST(created_at AS DATE) - posting_date > 30;
```

**Manual revenue entries in the last three days of a period:**

```sql
SELECT h.je_id, h.created_by, h.posting_date, l.account_id,
       l.debit_amount, l.credit_amount
FROM gl_journal_header h
JOIN gl_period       p ON p.period_id  = h.period_id
JOIN gl_journal_line l ON l.je_id      = h.je_id
JOIN gl_account      a ON a.account_id = l.account_id
WHERE h.source = 'MANUAL'
  AND a.account_type = 'REVENUE'
  AND h.posting_date >= p.end_date - 3;
```

**Entries in a band just below an approval limit (example limit of 50,000):**

```sql
SELECT je_id, SUM(debit_amount) AS total_debits
FROM gl_journal_line
GROUP BY je_id
HAVING SUM(debit_amount) BETWEEN 47500 AND 49999.99;
```

**Seldom-used accounts (fewer than 5 lines in the last 12 months) that received manual postings:**

```sql
SELECT a.account_code, a.account_name, COUNT(*) AS line_count
FROM gl_journal_line l
JOIN gl_journal_header h ON h.je_id = l.je_id
JOIN gl_account a        ON a.account_id = l.account_id
WHERE h.posting_date >= CURRENT_DATE - INTERVAL '12 months'
GROUP BY a.account_code, a.account_name
HAVING COUNT(*) < 5
   AND SUM(CASE WHEN h.source = 'MANUAL' THEN 1 ELSE 0 END) > 0;
```

**Account-pair frequency (pattern discovery):**

```sql
SELECT d.account_id AS debit_account, c.account_id AS credit_account,
       COUNT(DISTINCT d.je_id) AS entry_count
FROM gl_journal_line d
JOIN gl_journal_line c ON c.je_id = d.je_id
WHERE d.debit_amount > 0 AND c.credit_amount > 0
GROUP BY d.account_id, c.account_id
ORDER BY entry_count ASC;
```

For multi-line entries this pairing produces a Cartesian combination of debit and credit lines, so use it to discover rare combinations and not to quantify amounts.

**Same user prepares and posts:**

```sql
SELECT je_id, created_by, posted_by, posting_date
FROM gl_journal_header
WHERE status = 'POSTED' AND created_by = posted_by AND source = 'MANUAL';
```

**Manual postings to control accounts:**

```sql
SELECT h.je_id, h.posting_date, h.created_by, a.account_code,
       l.debit_amount, l.credit_amount
FROM gl_journal_line l
JOIN gl_journal_header h ON h.je_id = l.je_id AND h.status = 'POSTED'
JOIN gl_account a        ON a.account_id = l.account_id
WHERE a.is_control_account = TRUE
  AND h.source = 'MANUAL';
```

**Reversal pairs that do not net to zero:**

```sql
SELECT r.je_id AS reversal_je, r.reverses_je_id AS original_je,
       o.total_debits AS original_amount, rv.total_debits AS reversal_amount
FROM gl_journal_header r
JOIN (SELECT je_id, SUM(debit_amount) AS total_debits
        FROM gl_journal_line GROUP BY je_id) rv ON rv.je_id = r.je_id
JOIN (SELECT je_id, SUM(debit_amount) AS total_debits
        FROM gl_journal_line GROUP BY je_id) o  ON o.je_id  = r.reverses_je_id
WHERE r.reverses_je_id IS NOT NULL
  AND rv.total_debits <> o.total_debits;
```

#### Step 4: Statistical Analysis with Benford's Law

Benford's Law states that in many naturally occurring financial datasets the leading digit $d$ appears with probability:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \quad d \in \{1, \dots, 9\}$$

| Digit | Expected Frequency |
| --- | --- |
| 1 | 30.1% |
| 2 | 17.6% |
| 3 | 12.5% |
| 4 | 9.7% |
| 5 | 7.9% |
| 6 | 6.7% |
| 7 | 5.8% |
| 8 | 5.1% |
| 9 | 4.6% |

Deviation measures commonly used include:

$$\chi^2 = n\sum_{d=1}^{9}\frac{(p_o(d) - p_e(d))^2}{p_e(d)}, \quad df = 8$$



$$MAD = \frac{1}{9}\sum_{d=1}^{9}\left|p_o(d) - p_e(d)\right|$$



$$z_d = \frac{\left|p_o(d) - p_e(d)\right| - \frac{1}{2n}}{\sqrt{\frac{p_e(d)\,(1 - p_e(d))}{n}}}$$

Nigrini's published first-digit MAD conformity ranges are: 0.000–0.006 close conformity, 0.006–0.012 acceptable, 0.012–0.015 marginally acceptable, and above 0.015 nonconformity. The $\chi^2$ test becomes oversensitive on large populations (it flags trivial deviations), which is why MAD is often preferred for GL-sized datasets.

**Applicability limits.** Benford analysis is not meaningful for assigned numbers (invoice numbers, account codes), data with narrow ranges, populations with built-in minimums or maximums, or small samples. A deviation indicates where to look and is not evidence of fraud.

#### Step 5: Python Workflow

```python
import numpy as np
import pandas as pd
from scipy import stats

lines = pd.read_csv("gl_journal_lines.csv", parse_dates=["posting_date", "created_at"])
lines["amount"] = lines[["debit_amount", "credit_amount"]].max(axis=1)

# ---------- Benford first-digit test ----------
amt = lines.loc[lines["amount"] >= 1, "amount"]
first = amt.map(lambda x: int(str(int(x))[0]))

observed = (first.value_counts(normalize=True)
                 .reindex(range(1, 10), fill_value=0.0)
                 .to_numpy())
expected = np.log10(1 + 1 / np.arange(1, 10))
n = len(first)

chi2 = n * np.sum((observed - expected) ** 2 / expected)
p_value = 1 - stats.chi2.cdf(chi2, df=8)
mad = np.mean(np.abs(observed - expected))
z = (np.abs(observed - expected) - 1 / (2 * n)) / np.sqrt(expected * (1 - expected) / n)

print(f"n = {n}, chi2 = {chi2:.2f}, p = {p_value:.4f}, MAD = {mad:.4f}")
for d, po, pe, zz in zip(range(1, 10), observed, expected, z):
    print(f"digit {d}: observed {po:.3%}  expected {pe:.3%}  z = {zz:.2f}")

# ---------- Rule-based flags ----------
lines["created_date"] = lines["created_at"].dt.normalize()
lines["days_back"]    = (lines["created_date"] - lines["posting_date"]).dt.days

lines["f_weekend"]    = lines["created_at"].dt.dayofweek >= 5
lines["f_offhours"]   = ~lines["created_at"].dt.hour.between(6, 21)
lines["f_round"]      = (lines["amount"] >= 10_000) & ((lines["amount"].round(2) % 1_000) == 0)
lines["f_backdated"]  = lines["days_back"] > 30
lines["f_manual"]     = lines["source"].eq("MANUAL")
lines["f_no_desc"]    = lines["line_description"].fillna("").str.strip().str.len().lt(5)

# ---------- Composite score (weights are judgmental and illustrative) ----------
weights = {"f_weekend": 1, "f_offhours": 1, "f_round": 2,
           "f_backdated": 2, "f_manual": 1, "f_no_desc": 1}
lines["risk_score"] = sum(lines[c].astype(int) * w for c, w in weights.items())

top = (lines.groupby("je_id")["risk_score"].max()
            .sort_values(ascending=False)
            .head(20))
print(top)
```

A composite risk score of the form

$$R_j = \sum_{k} w_k \, f_{jk}, \quad f_{jk} \in \{0, 1\}$$

ranks entries for review. The weights $w_k$ are professional-judgment parameters and should be calibrated to the entity's risk profile and documented. Output of this kind is a prioritization aid and not a conclusion of wrongdoing.

**Output (illustrative console result)**

```plaintext
n = 184213, chi2 = 41.87, p = 0.0000, MAD = 0.0071
digit 1: observed 29.4%  expected 30.1%  z = 3.21
digit 2: observed 17.0%  expected 17.6%  z = 3.28
...
digit 5: observed 9.3%   expected 7.9%   z = 21.40
```

In this hypothetical case an excess of leading 5s, concentrated in manual entries, would prompt targeted review of those entries (for example, a cluster of amounts just below a 50,000 approval limit). Note that the overall MAD still falls in the acceptable range, which shows why digit-level and subpopulation analysis can reveal what an aggregate statistic hides.

#### Step 6: Recognizing Common Manipulation Patterns

| Scheme | Typical GL Footprint | Detection Approach |
| --- | --- | --- |
| Fictitious or premature revenue | Manual Dr Receivables / Cr Revenue near period-end, often reversed next period; no matching delivery or billing document | Manual revenue entries, reversals within the following period, subledger-to-GL differences |
| Improper capitalization of expenses | Large reclassifications from operating expense accounts to asset accounts, typically near close | Reclass entries between expense and asset accounts, approver level, absence of capital approval |
| Reserve manipulation ("cookie jar") | Reserve built in strong periods and released in weak periods through manual entries | Reserve account movement versus supportable estimate methodology |
| Concealed misappropriation | Dr Expense, miscellaneous or suspense / Cr Cash or Payables, in round or near-threshold amounts | Round amounts, rare accounts, vendor and bank master data changes, aging of suspense |
| Expense deferral | Dr Prepaid or other assets / Cr Expense; omitted accruals | Unusual growth in prepaids, missing accrual reversals, search for unrecorded liabilities |
| Period shifting via reversing entries | Accruals booked in one period with automatic reversal designed to shift income | Review of accrual support and comparison of reversal behavior across periods |
| Back-dating and cut-off manipulation | Posting date earlier than entry timestamp; reopened periods; entries posted after close | Date-gap analysis, period-status change logs |
| Consolidation and top-side manipulation | Unsupported group-level adjustments outside the ERP; unexplained intercompany differences | Consolidation workpapers, intercompany difference analysis, version history of consolidation files |
| Subledger bypass | Direct postings to control accounts; subledger total differs from GL | Control-account manual postings, reconciliation breaks |

**Historical illustration.** In the widely documented WorldCom case, ordinary line costs were reported as capital expenditures through journal entries, and reserves were released through top-side adjustments. The misstatement was initially reported at roughly $3.8 billion and was later revised substantially higher (figures are approximate; consult primary records for exact amounts). The case is often cited to illustrate why large, unsupported manual reclassifications at or after period-end warrant scrutiny.

#### Step 7: Investigating a Flagged Entry

1. Obtain the full entry (header, lines, descriptions, attachments) and the audit-log record of its creation, change and approval.
2. Trace to the originating business document: contract, shipping record, invoice, bank statement or board approval.
3. Establish who prepared, approved and posted the entry, and whether the credentials were used from an unusual device, location or time.
4. Check for related reversals, subsequent adjustments and linked entries to the same counterparties.
5. Corroborate with external evidence (customer confirmations, bank records, vendor statements).
6. Inquire of the preparer and approver and document the business rationale.
7. Assess whether the entry is an error, an aggressive but legitimate estimate, or an intentional misstatement, and quantify the effect on each financial statement line.
8. Preserve evidence under a documented chain of custody.

#### Limitations and False Positives

- Legitimate business processes (month-end batches, shared-service centers, global operations across time zones) can create weekend and off-hours activity.
- Round numbers arise naturally in rent, retainers, grants and loan principal.
- Benford-type deviations can be driven by pricing structures, policy limits or data-entry conventions.
- Incomplete data (missing user or timestamp fields, spreadsheets outside the ERP) can mask manipulation, so test results are only as reliable as the completeness of the population.
- Analytic output supports judgment. It does not substitute for corroborating evidence.

---

### Common Pitfalls and Edge Cases

- **Parked, held and draft documents** do not update balances but may appear in extracts if the status filter is not applied.
- **Reversed documents** appear twice (original and reversal). Net the pair when analyzing amounts, and match the reversal linkage to detect orphaned reversals.
- **Posting date versus document date versus entry date** have different meanings. Cut-off and back-dating analyses require all three.
- **Multi-currency data** contains several amount fields. Mixing transaction and ledger currency in one analysis yields misleading totals and distorts Benford tests.
- **Rounding lines** from currency conversion generate small entries that should be excluded from some tests.
- **Fiscal calendars and special periods** (adjustment periods) can place entries "after" the twelfth month in the same fiscal year. Period logic must use the ledger calendar.
- **Data conversions and system migrations** produce opening-balance entries and bulk uploads that look like unusual manual entries. Identify the conversion batch and verify it separately.
- **Archiving** may remove older line items from live tables. Confirm the retention and archive structure before concluding on completeness.
- **Generic and service accounts** (batch users, interface IDs, administrator IDs) obscure individual accountability, so gather job and interface context to attribute entries.
- **Entries made outside the ERP** (consolidation tools, spreadsheet-based top-side entries) are not covered by ERP controls and need separate evidence requests.
- **Parallel ledgers** may hold different amounts for the same business event. Confirm which ledger a test population represents.

---

**Conclusion**

The general ledger is a structured data store whose integrity depends on three layers working together: a governed master data foundation (chart of accounts, ledgers, calendars), a validated and authorized journal entry flow (creation, validation, approval, posting, immutability), and reconciliations that tie subledgers and balances back to source documents. For a forensic accountant, each layer defines both what normal looks like and where abnormal activity concentrates: manual entries, period-end adjustments, control-account postings, back-dated and after-close entries, and anything made outside the ERP's controls. Reliable conclusions require first proving that the journal population is complete, then applying targeted tests, then corroborating flagged entries with independent evidence.

**Related Topics**

- Chart of accounts design and group account mapping for consolidation
- Subledger Accounting (SLA) rules and account determination configuration
- Automated journal entry analytics and continuous monitoring
- Management override of controls and fraud risk assessment (PCAOB AS 2401, AU-C 240, ISA 240)
- Segregation of duties analysis and access-conflict matrices in ERP systems
- ERP change-log analysis (document change tables, configuration change history)
- Benford's Law, digital analysis and other statistical anomaly techniques
- Period-end close management and financial close automation
- Consolidation, intercompany reconciliation and elimination entries
- Foreign currency remeasurement and translation (ASC 830, IAS 21)
- Data extraction, chain of custody and evidence preservation for digital forensics
- ITGCs and SOX 404 testing of financial reporting controls