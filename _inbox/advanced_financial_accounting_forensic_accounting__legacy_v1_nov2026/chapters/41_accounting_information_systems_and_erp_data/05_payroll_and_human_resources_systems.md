## Payroll and Human Resources Systems


### Scope and Context

A **Human Resources (HR) system** (often called an HRIS or HCM system) is the system of record for workforce data: who the employees are, what positions they hold, where they are assigned, what they are paid, when they joined and when they left. A **payroll system** converts that workforce data, together with time and attendance records, into gross pay, deductions, employer contributions, net pay, payments and accounting entries. In most ERPs the two are tightly coupled. HR master data drives payroll calculation, and payroll results post to the general ledger (GL), the cash and bank accounts, and tax and benefit liability accounts.

For forensic accountants, this domain combines several risks in one data set. Payroll is typically one of the largest expense lines of an entity, it runs on a recurring schedule with high volume and low individual-transaction scrutiny, and it depends on master data (employees, pay rates, bank accounts) that a single insider can alter. Occupational fraud schemes found in this domain include ghost employees, falsified hours, unauthorized pay rate changes, commission and bonus manipulation, payments after termination, fictitious expense reimbursements and misuse of payroll liability accounts. Financial reporting risks include misstated accruals (wages, bonuses, vacation), improper capitalization of labor, and manipulation of stock-based compensation inputs.

**Key Points**

- Payroll data is the outcome of a chain: **HR master data** (employee, position, pay rate, bank account) plus **time data** (hours, absences) plus **configuration** (pay rules, tax rules, deduction rules) produce **payroll results**, which produce **payments** and **GL postings**.
- A payroll run is a batch process that can be run in simulation and then finalized. Retroactive changes can recalculate prior periods, so results for a given pay date may be revised in a later run.
- The most effective forensic tests compare independent data sets: HR master to payroll results, payroll to bank, payroll to GL, payroll to time records, and employee data to vendor and other master data.
- Payroll data contains highly sensitive personal information. Access, extraction and retention must follow applicable privacy and employment law, which varies by jurisdiction.
- Table names, field names and behaviors cited for specific ERP products are representative and **version- and configuration-dependent**. Verify them against the system's data dictionary before building queries.
- Anomalies are leads, not conclusions. Legitimate explanations exist for most red flags, and corroborating evidence is required.

---

### System Landscape and Architecture

#### Components of an HR and Payroll Environment

| Component | Function | Data Produced |
| --- | --- | --- |
| Core HR | Employee records, organization structure, positions, job assignments | Employee master, position and org data, employment status history |
| Recruiting and onboarding | Candidate and new-hire processing | Applicant data, offer data, onboarding tasks |
| Time and attendance | Hours worked, absences, shift and overtime data | Clock events, timesheets, approved absences |
| Payroll engine | Gross-to-net calculation, deductions, employer costs, retroactive recalculation | Payroll results, pay statements, payment files |
| Benefits administration | Enrollment, premiums, plan elections | Enrollment records, deduction and employer contribution amounts |
| Compensation management | Salary structures, merit, bonus, equity grants | Grade and band data, bonus awards, grant records |
| Expense management | Employee reimbursements | Expense reports, reimbursement payments |
| Talent and learning | Performance, training | Supporting data (rarely central to forensics) |
| Self-service portals | Employee and manager changes (address, bank account, time entry) | Change transactions with user and device context |
| Third-party payroll providers (outsourced) | Processing under service agreement | Input files out, result files and registers back |
| Banking and tax interfaces | Net pay disbursement, statutory remittances | Payment files, tax filings |

#### Data Flow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" width="820" height="400" role="img" aria-label="Data flow from HR master data and time data through the payroll engine to payments, general ledger and reporting">
<title>HR and Payroll Data Flow (svg_diagram)</title>
<rect x="0" y="0" width="820" height="400" fill="#ffffff" stroke="#cccccc" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#111111">HR and Payroll Data Flow (svg_diagram)</text>
<g font-family="Arial, Helvetica, sans-serif" fill="#111111" text-anchor="middle">
<rect x="20" y="60" width="150" height="56" rx="8" fill="#E3F2FD" stroke="#1565C0" />
<text x="95" y="84" font-size="11" font-weight="bold">HR master data</text>
<text x="95" y="100" font-size="10">Employee, pay rate, bank</text>
<rect x="20" y="136" width="150" height="56" rx="8" fill="#E3F2FD" stroke="#1565C0" />
<text x="95" y="160" font-size="11" font-weight="bold">Time and attendance</text>
<text x="95" y="176" font-size="10">Hours, absences</text>
<rect x="20" y="212" width="150" height="56" rx="8" fill="#E3F2FD" stroke="#1565C0" />
<text x="95" y="236" font-size="11" font-weight="bold">Benefits and bonuses</text>
<text x="95" y="252" font-size="10">Elections, awards</text>
<rect x="20" y="288" width="150" height="56" rx="8" fill="#E3F2FD" stroke="#1565C0" />
<text x="95" y="312" font-size="11" font-weight="bold">Configuration</text>
<text x="95" y="328" font-size="10">Pay and tax rules</text>
<rect x="250" y="130" width="170" height="110" rx="8" fill="#E8F5E9" stroke="#2E7D32" />
<text x="335" y="160" font-size="12" font-weight="bold">Payroll engine</text>
<text x="335" y="182" font-size="10">Gross-to-net calculation</text>
<text x="335" y="198" font-size="10">Simulation, then release</text>
<text x="335" y="214" font-size="10">Retroactive recalculation</text>
<rect x="510" y="60" width="150" height="56" rx="8" fill="#FFF3E0" stroke="#EF6C00" />
<text x="585" y="84" font-size="11" font-weight="bold">Payroll results</text>
<text x="585" y="100" font-size="10">Pay statements, register</text>
<rect x="510" y="136" width="150" height="56" rx="8" fill="#FFF3E0" stroke="#EF6C00" />
<text x="585" y="160" font-size="11" font-weight="bold">Bank payment file</text>
<text x="585" y="176" font-size="10">Net pay disbursement</text>
<rect x="510" y="212" width="150" height="56" rx="8" fill="#FFF3E0" stroke="#EF6C00" />
<text x="585" y="236" font-size="11" font-weight="bold">General ledger</text>
<text x="585" y="252" font-size="10">Expense and liabilities</text>
<rect x="510" y="288" width="150" height="56" rx="8" fill="#FFF3E0" stroke="#EF6C00" />
<text x="585" y="312" font-size="11" font-weight="bold">Remittances and filings</text>
<text x="585" y="328" font-size="10">Tax, benefits, pensions</text>
<rect x="700" y="130" width="100" height="110" rx="8" fill="#F3E5F5" stroke="#6A1B9A" />
<text x="750" y="178" font-size="11" font-weight="bold">Financial</text>
<text x="750" y="194" font-size="11" font-weight="bold">statements</text>
</g>
<g stroke="#444444" stroke-width="2" marker-end="url(#arrowPay)">
<line x1="170" y1="88" x2="248" y2="160" />
<line x1="170" y1="164" x2="248" y2="176" />
<line x1="170" y1="240" x2="248" y2="196" />
<line x1="170" y1="316" x2="248" y2="214" />
<line x1="420" y1="160" x2="508" y2="90" />
<line x1="420" y1="180" x2="508" y2="164" />
<line x1="420" y1="200" x2="508" y2="240" />
<line x1="420" y1="220" x2="508" y2="314" />
<line x1="660" y1="240" x2="698" y2="190" />
</g>
<rect x="20" y="360" width="780" height="30" rx="6" fill="#FFF8E1" stroke="#F9A825" />
<text x="410" y="379" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Independent reconciliations: HR to payroll, payroll to bank, payroll to GL, payroll to time records</text>
</svg>

#### Deployment Models

| Model | Description | Forensic Implication |
| --- | --- | --- |
| Integrated ERP module | HR and payroll in the same database as finance | Direct joins to GL and vendor data; common change log |
| Standalone HCM suite with interface | Separate HR system; payroll results interfaced to finance | Interface files and reconciliations are evidence; completeness depends on interface logs |
| Outsourced payroll provider | Provider calculates and issues payments | Need provider registers, service organization control (SOC) reports, and input and output files; the entity retains responsibility for inputs |
| Multi-country payroll | Several engines or localizations | Different field semantics, currencies, statutory rules and retention rules |

---

### HR Master Data

#### Employee Master Attributes with Control Significance

| Attribute Group | Examples | Effect if Altered Improperly |
| --- | --- | --- |
| Identity | Employee ID, legal name, national identifier, date of birth | Duplicate or fictitious employees |
| Employment status | Hire date, status (active, leave, terminated), termination date and reason | Payments after termination; ghost employees |
| Organizational assignment | Company code, cost center, position, manager | Misallocated cost; approver bypass |
| Compensation | Pay grade, base salary or hourly rate, pay frequency, allowances, bonus eligibility | Unauthorized raises |
| Payment details | Bank account, split payments, payment method | Redirected net pay |
| Tax and statutory | Tax filing status, withholding elections, social insurance data | Under-withholding; compliance exposure |
| Benefits | Plan enrollment, dependents | Ineligible coverage; premium misposting |
| Contact | Address, phone, email | Link to vendors, other employees or external parties |
| Audit | Created by, created on, changed by, changed on | Attribution of changes |

#### Time-Dependent Data

HR data is usually **effective-dated**: each record has a validity period, and a new record supersedes the prior one without deleting it. A query for "the pay rate" is incomplete unless it states the date for which the rate must be valid. If $v_{start}$ and $v_{end}$ are the validity bounds of a record, the record applicable on date $t$ satisfies:

$$v_{start} \le t \le v_{end}$$

Where history is retained through effective dating, many changes can be reconstructed from the data itself. Where a system overwrites values, reconstruction depends entirely on the change log.

#### ERP Table and Object Mapping (Reference)

Names are representative and **version-dependent**. Confirm against the data dictionary of the specific system.

| Concept | SAP HCM / SuccessFactors Employee Central | Oracle HCM / PeopleSoft | Workday | Microsoft Dynamics 365 |
| --- | --- | --- | --- | --- |
| Employee organizational assignment | Infotype `PA0001` | `PER_ALL_ASSIGNMENTS_M` (Oracle HCM Cloud); `JOB` record (PeopleSoft) | Worker and Job data objects | `HcmWorker`, `HcmEmployment` |
| Personal data | `PA0002` | `PER_ALL_PEOPLE_F`, `PER_PERSONS` | Worker personal data | `DirPerson` |
| Addresses | `PA0006` | `PER_ADDRESSES_F` | Contact information | `LogisticsPostalAddress` |
| Basic pay | `PA0008` | `CMP_SALARY` | Compensation data | Compensation tables |
| Bank details | `PA0009` | `PER_PERSONAL_PAYMENT_METHODS_F`, `IBY_EXT_BANK_ACCOUNTS` | Payment election | `HcmPersonPrivateDetails` and bank account tables |
| Payroll results | Cluster `PCL2` (`RT` results table), read through function modules or reports; payroll journal `T52EL` | `PAY_RUN_RESULTS`, `PAY_RUN_RESULT_VALUES` | Payroll results | Payroll module tables |
| Time and attendance | `PA2001` (absences), `PA2002` (attendances), `CATSDB` (time sheets) | `HXT_TIMECARDS_F`, `ANC_PER_ABS_ENTRIES` | Time tracking | Time and attendance tables |
| Change history | Infotype history through validity dates and change logs (`PA0001` through `PA0009` carry `AEDTM`, `UNAME`); `PCL4` for infotype logging | `_F` table date effectivity and audit tables | Business process history | Database log |

**Selected SAP HR field references (representative):**

| Field | Meaning |
| --- | --- |
| `PERNR` | Personnel number (employee ID) |
| `BEGDA` / `ENDDA` | Validity start and end dates |
| `AEDTM` / `UNAME` | Date of last change / user who changed |
| `STAT2` | Employment status |
| `BUKRS` / `KOSTL` / `PLANS` | Company code / cost center / position |
| `TRFAR` / `TRFGR` / `TRFST` | Pay scale type / group / level |
| `BET01`–`BET06` with `LGA01`–`LGA06` | Wage amounts and the wage types they belong to (infotype 0008) |
| `BANKL` / `BANKN` / `BANKS` | Bank key / account number / bank country (infotype 0009) |

In SAP, payroll results are stored in compressed clusters rather than ordinary transparent tables, so extraction normally uses delivered reports, function modules or an extraction tool, and may need basis or specialist support [version-dependent]. In several cloud HCM products, payroll results are reachable only through reports or APIs rather than direct table access.

#### Reference Relational Schema

The following PostgreSQL-style schema is a simplified teaching and test-data model. Production systems contain many more attributes, effective-dating mechanics, country variants and controls.

```sql
CREATE TABLE hr_employee (
    employee_id      VARCHAR(20) PRIMARY KEY,
    full_name        VARCHAR(200) NOT NULL,
    national_id      VARCHAR(30),
    date_of_birth    DATE,
    address_line     VARCHAR(200),
    postal_code      VARCHAR(20),
    phone            VARCHAR(30),
    hire_date        DATE NOT NULL,
    termination_date DATE,
    status           VARCHAR(12) NOT NULL
        CHECK (status IN ('ACTIVE','LEAVE','TERMINATED')),
    cost_center      VARCHAR(20),
    manager_id       VARCHAR(20),
    created_by       VARCHAR(50) NOT NULL,
    created_at       TIMESTAMP   NOT NULL DEFAULT now()
);

CREATE TABLE hr_pay_rate (
    employee_id   VARCHAR(20) NOT NULL REFERENCES hr_employee(employee_id),
    valid_from    DATE NOT NULL,
    valid_to      DATE NOT NULL DEFAULT DATE '9999-12-31',
    pay_basis     VARCHAR(10) NOT NULL CHECK (pay_basis IN ('SALARY','HOURLY')),
    annual_salary NUMERIC(14,2),
    hourly_rate   NUMERIC(10,4),
    changed_by    VARCHAR(50) NOT NULL,
    changed_at    TIMESTAMP   NOT NULL DEFAULT now(),
    PRIMARY KEY (employee_id, valid_from)
);

CREATE TABLE hr_bank_account (
    employee_id    VARCHAR(20) NOT NULL REFERENCES hr_employee(employee_id),
    valid_from     DATE NOT NULL,
    valid_to       DATE NOT NULL DEFAULT DATE '9999-12-31',
    bank_key       VARCHAR(20),
    account_number VARCHAR(40) NOT NULL,
    changed_by     VARCHAR(50) NOT NULL,
    changed_at     TIMESTAMP   NOT NULL DEFAULT now(),
    PRIMARY KEY (employee_id, valid_from)
);

CREATE TABLE time_entry (
    employee_id   VARCHAR(20) NOT NULL REFERENCES hr_employee(employee_id),
    work_date     DATE NOT NULL,
    hours_regular NUMERIC(5,2) NOT NULL DEFAULT 0,
    hours_overtime NUMERIC(5,2) NOT NULL DEFAULT 0,
    entered_by    VARCHAR(50) NOT NULL,
    approved_by   VARCHAR(50),
    PRIMARY KEY (employee_id, work_date)
);

CREATE TABLE payroll_run (
    run_id        BIGINT PRIMARY KEY,
    period_start  DATE NOT NULL,
    period_end    DATE NOT NULL,
    pay_date      DATE NOT NULL,
    run_type      VARCHAR(12) NOT NULL
        CHECK (run_type IN ('REGULAR','OFF_CYCLE','BONUS','CORRECTION')),
    executed_by   VARCHAR(50) NOT NULL,
    approved_by   VARCHAR(50),
    executed_at   TIMESTAMP   NOT NULL
);

CREATE TABLE payroll_result (
    run_id         BIGINT NOT NULL REFERENCES payroll_run(run_id),
    employee_id    VARCHAR(20) NOT NULL REFERENCES hr_employee(employee_id),
    gross_pay      NUMERIC(14,2) NOT NULL,
    tax_withheld   NUMERIC(14,2) NOT NULL DEFAULT 0,
    other_deductions NUMERIC(14,2) NOT NULL DEFAULT 0,
    net_pay        NUMERIC(14,2) NOT NULL,
    employer_cost  NUMERIC(14,2) NOT NULL DEFAULT 0,
    hours_paid     NUMERIC(8,2),
    bank_account_paid VARCHAR(40),
    PRIMARY KEY (run_id, employee_id)
);

CREATE TABLE payroll_wage_type (
    run_id        BIGINT NOT NULL,
    employee_id   VARCHAR(20) NOT NULL,
    wage_type     VARCHAR(10) NOT NULL,     -- 'BASE','OT','BONUS','COMM','ALLOW'
    amount        NUMERIC(14,2) NOT NULL,
    FOREIGN KEY (run_id, employee_id) REFERENCES payroll_result(run_id, employee_id)
);

CREATE TABLE hr_change_log (
    change_id    BIGINT PRIMARY KEY,
    object_type  VARCHAR(20) NOT NULL,     -- 'EMPLOYEE','PAY_RATE','BANK'
    object_id    VARCHAR(40) NOT NULL,
    field_name   VARCHAR(60) NOT NULL,
    old_value    TEXT,
    new_value    TEXT,
    changed_by   VARCHAR(50) NOT NULL,
    changed_at   TIMESTAMP   NOT NULL
);
```

---

### Payroll Processing

#### Run Lifecycle

```mermaid
flowchart TD
    A["Freeze master data and time inputs"] --> B["Simulation or test run"]
    B --> C["Review exceptions: new hires, terminations, large changes"]
    C --> D{"Exceptions resolved and approved?"}
    D -- No --> E["Correct master data or inputs"]
    E --> B
    D -- Yes --> F["Release live payroll run"]
    F --> G["Generate payroll register and pay statements"]
    G --> H["Create bank payment file"]
    H --> I["Independent approval and bank release"]
    I --> J["Post payroll journal to general ledger"]
    J --> K["Remit taxes, benefits and pensions"]
    K --> L["Reconcile payroll to bank and GL"]
    L --> M["Close period and lock payroll results"]
```

#### Gross-to-Net Calculation

For an employee in one pay period:

$$Gross = \sum_{w} Amount_w \qquad Net = Gross - Taxes_{employee} - Deductions_{other}$$

where $w$ indexes wage types (base, overtime, bonus, commission, allowances). The total cost to the employer is:

$$EmployerCost = Gross + Contributions_{employer}$$

For hourly employees with overtime paid at a premium multiplier $m$ (commonly 1.5 where statutory rules apply, though rules vary by jurisdiction):

$$Gross_{hourly} = r \cdot H_{regular} + m \cdot r \cdot H_{overtime}$$

For salaried employees paid in $n$ periods per year:

$$Gross_{period} = \frac{AnnualSalary}{n}$$

**Example**

An hourly employee earns $24.00 per hour and works 80 regular hours and 6 overtime hours in a bi-weekly period, with overtime at 1.5 times the rate.

$$Gross = 24 \times 80 + 1.5 \times 24 \times 6 = 1{,}920 + 216 = 2{,}136$$

With illustrative flat deductions (these are simplified teaching values and do not represent any actual tax rule): employee tax withholding of 15% of gross, a benefit deduction of $60, and an employer contribution of 8% of gross:

| Component | Calculation | Amount |
| --- | --- | --- |
| Gross pay | 1,920 + 216 | $2,136.00 |
| Employee tax withholding | 2,136 × 0.15 | $320.40 |
| Benefit deduction | Flat | $60.00 |
| Net pay | 2,136.00 − 320.40 − 60.00 | $1,755.60 |
| Employer contribution | 2,136 × 0.08 | $170.88 |
| Total employer cost | 2,136.00 + 170.88 | $2,306.88 |

#### Payroll Accounting Entries

| Event | Typical Debit | Typical Credit |
| --- | --- | --- |
| Payroll run posted | Salary and wage expense (gross); employer payroll tax and benefit expense | Net wages payable (or cash); employee withholdings payable; employer contributions payable; other deduction liabilities |
| Net pay disbursed | Net wages payable | Cash / bank |
| Tax and benefit remittance | Withholdings and contributions payable | Cash / bank |
| Period-end accrual of unpaid wages | Wage expense | Accrued wages |
| Vacation and paid-leave accrual | Compensation expense | Accrued vacation liability |
| Bonus accrual | Bonus expense | Accrued bonus liability |
| Labor capitalized to projects or assets | Asset or work in progress | Labor expense (or absorption account) |

**Example (payroll journal for the run above, for one employee)**

| Account | Debit | Credit |
| --- | --- | --- |
| Salary and wage expense | $2,136.00 |  |
| Employer payroll tax and benefit expense | $170.88 |  |
| Net wages payable |  | $1,755.60 |
| Employee tax withholdings payable |  | $320.40 |
| Benefit deductions payable |  | $60.00 |
| Employer contributions payable |  | $170.88 |
| **Totals** | **$2,306.88** | **$2,306.88** |

#### Accrual Calculation for Unpaid Wages at Period-End

If a pay period ends after the accounting period ends, the accrued wages equal the earned but unpaid portion:

$$Accrual = \frac{WorkdaysEarnedUnpaid}{WorkdaysInPayPeriod} \times GrossPayPeriod$$

For example, if a bi-weekly gross payroll of $400,000 covers 10 workdays and 4 workdays fall before period-end but are unpaid:

$$Accrual = \frac{4}{10} \times 400{,}000 = 160{,}000$$

The accrual should also include the related employer taxes and benefits.

#### Run Types and Special Processing

| Run Type | Purpose | Forensic Note |
| --- | --- | --- |
| Regular | Scheduled pay cycle | Baseline population |
| Off-cycle or manual | Payments outside the cycle (corrections, advances, terminations) | Bypasses regular review; highest scrutiny |
| Bonus or incentive | Variable awards | Approval support and eligibility |
| Retroactive recalculation | Revisits prior periods after a backdated change | Backdated pay rate changes produce lump-sum differences |
| Termination or final pay | Final wages, accrued leave payout | Verify against termination date and policy |
| Reversal or void | Cancels a payment | Check for re-issue to a different account |

---

### Segregation of Duties and Controls

#### Segregation of Duties Matrix

An "X" marks a combination that one person should not hold.

| Function | Maintain HR Master Data | Maintain Pay Rates | Enter or Approve Time | Run Payroll | Approve Payroll and Release Payment | Reconcile Payroll to Bank and GL |
| --- | --- | --- | --- | --- | --- | --- |
| Maintain HR master data (hire, terminate, bank) | n/a | X | X | X | X | X |
| Maintain pay rates | X | n/a | X | X | X | X |
| Enter or approve time | X | X | n/a | X | X | X |
| Run payroll | X | X | X | n/a | X | X |
| Approve payroll and release payment | X | X | X | X | n/a | X |
| Reconcile payroll to bank and GL | X | X | X | X | X | n/a |

In small entities complete separation may be impractical, so compensating controls (independent review of change reports, manager review of payroll registers, owner approval) become critical.

#### Control Framework

| Control Objective | Typical Preventive Controls | Typical Detective Controls |
| --- | --- | --- |
| Valid employees only | Hiring approval workflow independent of payroll; identity verification; HR-to-payroll interface controls | Periodic payroll distribution or headcount verification; HR-to-payroll reconciliation |
| Authorized pay rates | Compensation approval workflow; effective-dated changes with reason codes | Review of pay rate change report against approvals |
| Accurate hours | Manager approval of time; system-enforced overtime rules | Overtime and hours analytics; time-to-pay reconciliation |
| Secure payment details | Bank account changes require verification (call-back or confirmation to employee's prior contact); payment hold after change | Report of bank changes followed by payment; shared-account tests |
| Authorized payroll runs | Run approval by someone independent of preparer; off-cycle run approval | Register review; run-over-run variance analysis |
| Timely terminations | Termination checklist; system-triggered pay stop | Paid-after-termination test |
| Complete and accurate accounting | Automated payroll journal; account determination controls | Payroll-to-GL reconciliation; accrual review |
| Remittance completeness | Calendar of statutory deadlines; payment approval | Liability account roll-forward and aging |
| Data protection | Role-based access; masking of sensitive fields; logging of access | Access review; extraction log monitoring |
| Audit trail | Change logging on pay, status and bank fields | Log completeness and integrity checks |

**Payment-diversion risk through self-service.** Employee self-service portals let staff update bank details directly. Attackers who obtain employee credentials can change the account and redirect a pay run. Controls include multi-factor authentication, notifications to the prior contact details, a hold period before the new account is used, and a report of bank changes ahead of each run.

**Outsourced payroll.** The entity remains responsible for the accuracy of inputs and for reviewing outputs. A service organization controls report (for example, a SOC 1 report) describes the provider's controls, and complementary user entity controls describe what the entity must still do.

---

### Forensic Analysis of Payroll and HR Data

#### Why Payroll Is a Fraud Focus

In the ACFE occupational fraud classification, payroll schemes (ghost employees, falsified wages, commission schemes) are a recognized category within asset misappropriation, and expense reimbursement schemes sit alongside them. Payroll often has lower detection rates than other schemes because of its recurring nature and the trust placed in HR master data. Financial statement risks include accrual manipulation and improper deferral or capitalization of compensation costs.

#### Step 1: Obtain and Validate the Populations

1. **Scope and extract.** Identify HR master data, pay rate history, time data, payroll results (including off-cycle and corrections), payment files, bank statements and the GL, plus the change log for HR objects. Include a pre-period baseline.
2. **Preserve evidence.** Record the extraction query, date, user and a hash of each file (for example, `sha256sum payroll_result.csv`). Work on read-only copies.
3. **Reconcile completeness.** Total net pay by run must agree to the bank payment file and to the bank statement. Total gross and employer cost must agree to the payroll journal and to GL expense accounts:

$$\sum_{e} Net_{e,run} = PaymentFile_{run} = BankDebit_{run}$$



$$\sum_{e} Gross_{e,run} + \sum_{e} EmployerContrib_{e,run} = GLPayrollExpense_{run}$$

4. **Check data integrity.** Null employee IDs, duplicate employee-run keys, results without a master record, negative amounts, and changed-by fields populated with generic or system IDs.
5. **Understand semantics.** Effective dating, how retroactive corrections appear (new run versus restated results), whether payroll results are in a cluster or table, which wage types represent which components, and country-specific treatment.
6. **Confirm legal and privacy basis.** Payroll data includes national identifiers, bank accounts and health-related benefit data. Apply data minimization, restricted access and applicable law (jurisdiction-specific).

#### Step 2: Reconcile Payroll to GL and Bank (SQL)

This query assumes payroll results carry a run ID, that the GL journal for each payroll run is tagged with the run ID in a `source_ref` column, and that wage expense accounts are identified by an account type (adapt to the actual system).

```sql
SELECT r.run_id, r.pay_date,
       SUM(p.gross_pay + p.employer_cost) AS payroll_cost,
       g.gl_expense                       AS gl_expense,
       SUM(p.gross_pay + p.employer_cost) - g.gl_expense AS difference
FROM payroll_run r
JOIN payroll_result p ON p.run_id = r.run_id
LEFT JOIN (
    SELECT h.source_ref::BIGINT AS run_id,
           SUM(l.debit_amount - l.credit_amount) AS gl_expense
    FROM gl_journal_header h
    JOIN gl_journal_line   l ON l.je_id = h.je_id
    JOIN gl_account        a ON a.account_id = l.account_id
    WHERE h.source = 'PAYROLL' AND h.status = 'POSTED'
      AND a.account_type = 'EXPENSE'
    GROUP BY h.source_ref
) g ON g.run_id = r.run_id
GROUP BY r.run_id, r.pay_date, g.gl_expense
HAVING SUM(p.gross_pay + p.employer_cost) <> COALESCE(g.gl_expense, 0);
```

**Net pay per run versus bank disbursements (assumes a `bank_transaction` table with a `payroll_run_ref` column):**

```sql
SELECT r.run_id,
       SUM(p.net_pay)        AS net_pay_calculated,
       b.bank_debits         AS bank_disbursed,
       SUM(p.net_pay) - COALESCE(b.bank_debits, 0) AS difference
FROM payroll_run r
JOIN payroll_result p ON p.run_id = r.run_id
LEFT JOIN (SELECT payroll_run_ref AS run_id, SUM(amount) AS bank_debits
             FROM bank_transaction
            WHERE payroll_run_ref IS NOT NULL
            GROUP BY payroll_run_ref) b ON b.run_id = r.run_id
GROUP BY r.run_id, b.bank_debits
HAVING SUM(p.net_pay) <> COALESCE(b.bank_debits, 0);
```

Differences point to payments made outside the file, bank-side changes after file creation, or incomplete extraction.

#### Step 3: Ghost Employee and Master Data Tests (SQL)

**Paid after termination:**

```sql
SELECT p.run_id, r.pay_date, e.employee_id, e.full_name, e.termination_date,
       p.gross_pay, p.net_pay
FROM payroll_result p
JOIN payroll_run   r ON r.run_id = p.run_id
JOIN hr_employee   e ON e.employee_id = p.employee_id
WHERE e.termination_date IS NOT NULL
  AND r.period_start > e.termination_date
  AND p.gross_pay > 0;
```

Final pay and accrued leave payouts are legitimate after the termination date, so the test uses the pay period start (work period) rather than the pay date. Confirm against policy for payments of earned amounts.

**Paid before hire date:**

```sql
SELECT p.run_id, e.employee_id, e.hire_date, r.period_start, p.gross_pay
FROM payroll_result p
JOIN payroll_run r ON r.run_id = p.run_id
JOIN hr_employee e ON e.employee_id = p.employee_id
WHERE r.period_end < e.hire_date AND p.gross_pay > 0;
```

**Employees paid with no tax withholding across all runs:**

```sql
SELECT employee_id, COUNT(*) AS pay_runs, SUM(gross_pay) AS total_gross
FROM payroll_result
GROUP BY employee_id
HAVING SUM(tax_withheld) = 0 AND SUM(gross_pay) > 0;
```

**Shared bank accounts among employees (using the account actually paid):**

```sql
SELECT bank_account_paid, COUNT(DISTINCT employee_id) AS employee_count,
       ARRAY_AGG(DISTINCT employee_id) AS employee_ids
FROM payroll_result
WHERE bank_account_paid IS NOT NULL
GROUP BY bank_account_paid
HAVING COUNT(DISTINCT employee_id) > 1;
```

Shared accounts can be legitimate (joint accounts of family members), so review requires follow-up.

**Duplicate employees (same national ID, or same name and date of birth):**

```sql
SELECT national_id, COUNT(*) AS records, ARRAY_AGG(employee_id) AS employee_ids
FROM hr_employee
WHERE COALESCE(national_id, '') <> ''
GROUP BY national_id
HAVING COUNT(*) > 1
UNION ALL
SELECT UPPER(full_name) || '|' || date_of_birth::TEXT, COUNT(*), ARRAY_AGG(employee_id)
FROM hr_employee
GROUP BY UPPER(full_name), date_of_birth
HAVING COUNT(*) > 1;
```

**Employees with no time records but paid hourly wages (assumes hourly pay basis on the pay rate record in effect):**

```sql
SELECT p.run_id, p.employee_id, p.hours_paid, COALESCE(t.hours, 0) AS hours_recorded
FROM payroll_result p
JOIN payroll_run r ON r.run_id = p.run_id
JOIN hr_pay_rate pr ON pr.employee_id = p.employee_id
                   AND pr.pay_basis = 'HOURLY'
                   AND r.period_end BETWEEN pr.valid_from AND pr.valid_to
LEFT JOIN (SELECT employee_id, work_date,
                  hours_regular + hours_overtime AS daily_hours
             FROM time_entry) tx ON FALSE
LEFT JOIN LATERAL (
        SELECT SUM(hours_regular + hours_overtime) AS hours
          FROM time_entry te
         WHERE te.employee_id = p.employee_id
           AND te.work_date BETWEEN r.period_start AND r.period_end
     ) t ON TRUE
WHERE COALESCE(p.hours_paid, 0) > COALESCE(t.hours, 0);
```

**Employee-to-vendor matches (bank account, address, phone), where `vendor_bank` and `vendor` tables exist as in the AP data model:**

```sql
SELECT e.employee_id, v.vendor_id, 'BANK_ACCOUNT' AS match_type
FROM hr_employee e
JOIN hr_bank_account b ON b.employee_id = e.employee_id
JOIN vendor_bank vb    ON vb.account_number = b.account_number
JOIN vendor v          ON v.vendor_id = vb.vendor_id
UNION
SELECT e.employee_id, v.vendor_id, 'ADDRESS'
FROM hr_employee e
JOIN vendor v
  ON UPPER(REGEXP_REPLACE(e.address_line, '[^A-Za-z0-9]', '', 'g'))
   = UPPER(REGEXP_REPLACE(v.address_line, '[^A-Za-z0-9]', '', 'g'))
 AND e.postal_code = v.postal_code
UNION
SELECT e.employee_id, v.vendor_id, 'PHONE'
FROM hr_employee e
JOIN vendor v ON v.phone = e.phone
WHERE COALESCE(e.phone, '') <> '';
```

**Paid bank account differs from master bank account in effect:**

```sql
SELECT p.run_id, p.employee_id, p.bank_account_paid, b.account_number AS master_account
FROM payroll_result p
JOIN payroll_run r ON r.run_id = p.run_id
LEFT JOIN hr_bank_account b
       ON b.employee_id = p.employee_id
      AND r.pay_date BETWEEN b.valid_from AND b.valid_to
WHERE p.bank_account_paid IS DISTINCT FROM b.account_number;
```

#### Step 4: Pay Rate, Bank Change and Off-Cycle Tests (SQL)

**Bank account changes followed by payment within seven days:**

```sql
SELECT cl.object_id AS employee_id, cl.changed_by, cl.changed_at,
       r.run_id, r.pay_date, p.net_pay
FROM hr_change_log cl
JOIN payroll_result p ON p.employee_id = cl.object_id
JOIN payroll_run    r ON r.run_id = p.run_id
WHERE cl.object_type = 'BANK'
  AND r.pay_date BETWEEN CAST(cl.changed_at AS DATE)
                     AND CAST(cl.changed_at AS DATE) + 7;
```

A bank account that was changed and then changed back shortly afterward (a temporary diversion of one payment) appears as two log entries. Check for that pair:

```sql
SELECT a.object_id AS employee_id, a.changed_at AS first_change, b.changed_at AS reverting_change
FROM hr_change_log a
JOIN hr_change_log b
  ON b.object_id = a.object_id
 AND b.object_type = 'BANK' AND a.object_type = 'BANK'
 AND b.old_value = a.new_value AND b.new_value = a.old_value
 AND b.changed_at > a.changed_at
 AND b.changed_at <= a.changed_at + INTERVAL '30 days';
```

**Pay rate increases above a threshold, or made by the user who also runs payroll:**

```sql
SELECT pr.employee_id, pr.valid_from, pr.changed_by, pr.changed_at,
       prev.annual_salary AS old_salary, pr.annual_salary AS new_salary,
       ROUND(100.0 * (pr.annual_salary - prev.annual_salary) / prev.annual_salary, 1) AS pct_increase
FROM hr_pay_rate pr
JOIN hr_pay_rate prev
  ON prev.employee_id = pr.employee_id
 AND prev.valid_to = pr.valid_from - 1
WHERE pr.annual_salary IS NOT NULL AND prev.annual_salary > 0
  AND (pr.annual_salary > prev.annual_salary * 1.20
       OR pr.changed_by IN (SELECT executed_by FROM payroll_run));
```

**Backdated pay rate changes (effective date earlier than the entry date by more than 30 days):**

```sql
SELECT employee_id, valid_from, changed_at, changed_by,
       CAST(changed_at AS DATE) - valid_from AS days_back
FROM hr_pay_rate
WHERE CAST(changed_at AS DATE) - valid_from > 30;
```

**Off-cycle and manual runs by executor, with amounts:**

```sql
SELECT r.run_id, r.run_type, r.pay_date, r.executed_by, r.approved_by,
       COUNT(*) AS employees_paid, SUM(p.net_pay) AS total_net
FROM payroll_run r
JOIN payroll_result p ON p.run_id = r.run_id
WHERE r.run_type <> 'REGULAR'
GROUP BY r.run_id, r.run_type, r.pay_date, r.executed_by, r.approved_by
ORDER BY total_net DESC;
```

**Payroll runs where the executor and approver are the same (or approval is missing):**

```sql
SELECT run_id, run_type, pay_date, executed_by, approved_by
FROM payroll_run
WHERE approved_by IS NULL OR approved_by = executed_by;
```

**Bonus and commission payments concentrated on few employees or just below an approval limit (example limit of $10,000):**

```sql
SELECT w.employee_id, w.wage_type, COUNT(*) AS payments, SUM(w.amount) AS total
FROM payroll_wage_type w
WHERE w.wage_type IN ('BONUS','COMM')
GROUP BY w.employee_id, w.wage_type
HAVING SUM(w.amount) > 0
ORDER BY total DESC
LIMIT 25;
```

```sql
SELECT w.employee_id, w.run_id, w.wage_type, w.amount
FROM payroll_wage_type w
WHERE w.wage_type IN ('BONUS','COMM')
  AND w.amount BETWEEN 9500 AND 9999.99;
```

#### Step 5: Time, Overtime and Run-Variance Analytics

**Overtime concentration.** Excessive or growing overtime for a few employees, particularly when approved by the same supervisor, is a lead for falsified hours or for collusion between a supervisor and subordinate. Compare each employee's overtime hours to peers in the same cost center:

$$z_{e} = \frac{OT_{e} - \mu_{OT,group}}{\sigma_{OT,group}}$$

```sql
SELECT employee_id, SUM(hours_overtime) AS ot_hours, SUM(hours_regular) AS reg_hours,
       ROUND(100.0 * SUM(hours_overtime) / NULLIF(SUM(hours_regular), 0), 1) AS ot_pct
FROM time_entry
WHERE work_date BETWEEN DATE '2025-01-01' AND DATE '2025-12-31'
GROUP BY employee_id
ORDER BY ot_hours DESC
LIMIT 25;
```

**Impossible or improbable hours.** Daily hours above a plausible limit, work recorded during approved leave, or work recorded after termination.

```sql
SELECT employee_id, work_date, hours_regular + hours_overtime AS total_hours
FROM time_entry
WHERE hours_regular + hours_overtime > 16;
```

**Run-over-run variance.** Compare payroll totals by run to the prior run and to the prior-year equivalent. Large unexplained increases without headcount or rate changes require a bridge analysis:

$$\Delta Payroll = \underbrace{(H_t - H_{t-1}) \cdot \bar{P}_{t-1}}_{headcount} + \underbrace{H_t \cdot (\bar{P}_t - \bar{P}_{t-1})}_{rate\ and\ mix}$$

where $H$ is headcount paid and $\bar{P}$ is the average gross per employee. A residual not explained by headcount, rates, overtime or one-time items is a lead.

```sql
SELECT r.run_id, r.pay_date,
       COUNT(*)           AS headcount_paid,
       SUM(p.gross_pay)   AS total_gross,
       ROUND(SUM(p.gross_pay) / COUNT(*), 2) AS avg_gross,
       SUM(p.gross_pay) - LAG(SUM(p.gross_pay)) OVER (ORDER BY r.pay_date) AS change_vs_prior
FROM payroll_run r
JOIN payroll_result p ON p.run_id = r.run_id
WHERE r.run_type = 'REGULAR'
GROUP BY r.run_id, r.pay_date
ORDER BY r.pay_date;
```

**Salary ratio and band testing.** Compare actual pay to the approved band for the grade. Pay outside band without documented approval is a lead.

#### Step 6: Python Workflow for Payroll Risk Scoring

```python
import numpy as np
import pandas as pd

emp   = pd.read_csv("hr_employee.csv", parse_dates=["hire_date", "termination_date"])
res   = pd.read_csv("payroll_result.csv")
runs  = pd.read_csv("payroll_run.csv", parse_dates=["period_start", "period_end", "pay_date"])
chg   = pd.read_csv("hr_change_log.csv", parse_dates=["changed_at"])
time_ = pd.read_csv("time_entry.csv", parse_dates=["work_date"])

df = (res.merge(runs, on="run_id")
         .merge(emp[["employee_id", "hire_date", "termination_date", "status", "national_id"]],
                on="employee_id", how="left"))

# --- Row-level flags ---
df["f_no_master"]    = df["hire_date"].isna()
df["f_post_term"]    = df["termination_date"].notna() & (df["period_start"] > df["termination_date"]) & (df["gross_pay"] > 0)
df["f_pre_hire"]     = df["hire_date"].notna() & (df["period_end"] < df["hire_date"]) & (df["gross_pay"] > 0)
df["f_no_tax"]       = (df["tax_withheld"] == 0) & (df["gross_pay"] > 0)
df["f_offcycle"]     = df["run_type"].ne("REGULAR")
df["f_same_approver"] = df["executed_by"].eq(df["approved_by"]) | df["approved_by"].isna()

# Shared bank account (on the account actually paid)
shared = (df.dropna(subset=["bank_account_paid"])
            .groupby("bank_account_paid")["employee_id"].nunique())
shared_accts = set(shared[shared > 1].index)
df["f_shared_bank"] = df["bank_account_paid"].isin(shared_accts)

# Hours paid versus hours recorded (hourly staff)
hrs = []
for r in runs.itertuples():
    m = time_[(time_.work_date >= r.period_start) & (time_.work_date <= r.period_end)]
    g = (m.assign(h=m.hours_regular + m.hours_overtime)
           .groupby("employee_id", as_index=False)["h"].sum()
           .rename(columns={"h": "hours_recorded"}))
    g["run_id"] = r.run_id
    hrs.append(g)
hrs = pd.concat(hrs, ignore_index=True)
df = df.merge(hrs, on=["run_id", "employee_id"], how="left")
df["hours_recorded"] = df["hours_recorded"].fillna(0)
df["f_hours_gt_time"] = df["hours_paid"].fillna(0) > df["hours_recorded"] + 0.01

# Bank change within 7 days before pay date
bank_chg = chg[chg["object_type"] == "BANK"][["object_id", "changed_at"]].rename(
    columns={"object_id": "employee_id"})
tmp = df[["run_id", "employee_id", "pay_date"]].merge(bank_chg, on="employee_id")
tmp = tmp[(tmp["pay_date"] >= tmp["changed_at"].dt.normalize()) &
          (tmp["pay_date"] <= tmp["changed_at"].dt.normalize() + pd.Timedelta(days=7))]
df["f_bank_change"] = df.set_index(["run_id", "employee_id"]).index.isin(
    tmp.set_index(["run_id", "employee_id"]).index)

# --- Composite score (weights are judgmental and illustrative) ---
weights = {"f_no_master": 5, "f_post_term": 4, "f_pre_hire": 3, "f_no_tax": 2,
           "f_offcycle": 1, "f_same_approver": 2, "f_shared_bank": 2,
           "f_hours_gt_time": 2, "f_bank_change": 3}
df["risk_score"] = sum(df[c].astype(int) * w for c, w in weights.items())

top = (df.groupby("employee_id")["risk_score"].agg(["max", "sum"])
         .sort_values("sum", ascending=False).head(25))
print(top)
```

A composite risk score takes the form

$$R_j = \sum_{k} w_k \, f_{jk}, \quad f_{jk} \in \{0, 1\}$$

and its weights are professional-judgment parameters that should be calibrated to the entity's risk profile and documented. The `hours_paid` versus `hours_recorded` flag applies only to employees paid by recorded hours. Salaried employees without time records will flag, so restrict it to hourly staff in practice.

**Output (illustrative console result)**

```plaintext
             max  sum
employee_id
E-90017       12   72
E-90018       12   60
E-41022        7   21
...
```

In this hypothetical output, two adjacent employee IDs with identical high scores would direct review toward their creation records, shared payment attributes and the user who created them.

#### Step 7: Worked Scenarios

**Example: Ghost Employee Scheme**

| Date | Event | Control Gap |
| --- | --- | --- |
| Jan 08 | Payroll administrator creates employee E-90017 with an address matching a PO box, no national ID and no manager | HR master maintenance by the payroll administrator; no independent hire approval |
| Jan 08 | Administrator enters a bank account | No verification of account ownership |
| Jan 15 onward | E-90017 is paid every bi-weekly cycle; no tax withheld; no time records, leave or benefit enrollment | No headcount verification; payroll register review did not flag a new employee with no deductions |
| Nov 20 | Payroll administrator enters a "correction" run with a manual payment to E-90017 | Off-cycle run without independent approval |

If the bi-weekly gross is $2,400 with 26 pay periods per year and an additional $5,000 manual correction, the annual exposure is:

$$26 \times 2{,}400 + 5{,}000 = 62{,}400 + 5{,}000 = 67{,}400$$

**Output (illustrative employee-to-vendor and bank-match result)**

| employee_id | matched_to | match_type |
| --- | --- | --- |
| E-90017 | E-90018 | SHARED_BANK_ACCOUNT |
| E-90017 | V-88017 | BANK_ACCOUNT |

A match to another ghost record or to a vendor strengthens the lead. Confirmation requires physical verification of the individual, supporting HR documentation and tracing of funds. Hours not corroborated by time records or tax filings not matching registered employees are corroborating items.

**Example: Unauthorized Pay Rate Change**

An employee's annual salary is raised from $80,000 to $120,000 on the pay rate record by the same user who runs payroll, with an effective date 75 days before the entry date.

$$Retro\ lump\ sum = \frac{120{,}000 - 80{,}000}{365} \times 75 \approx 8{,}219$$

The change appears in the next regular run as a lump-sum difference, and annualized cost increases by $40,000. Detection comes from the backdated-change test, the same-user test and the run-over-run variance analysis. A forensic review would obtain the compensation approval, the personnel action form and the employee's own account of the change.

**Example: Falsified Overtime**

A supervisor approves overtime for a subordinate that is 4 times the group average. The pair also shares a bank account detail pattern or the supervisor receives a transfer from the subordinate. Detection comes from overtime concentration analysis, comparison against badge or system access logs for the hours claimed, and supervisor-to-subordinate relationship analysis.

**Example: Payroll Liability Misuse**

Withheld taxes or benefits are not remitted, and the liability account is left to grow, or amounts are diverted to a related account. The signals are a growing payroll tax payable balance without remittances, remittances lower than the withholding totals, and payroll liabilities carrying aged items:

$$Expected\ Payable = Withheld_{period} + EmployerContrib_{period} - Remitted_{period}$$

A balance higher than the amount due at the current statutory schedule requires explanation.

#### Step 8: Financial Statement Considerations

| Area | Risk | Test |
| --- | --- | --- |
| Accrued wages, vacation and bonuses | Understated accruals at period-end to flatter earnings | Recalculate accrual from payroll calendar, leave balances and bonus plans; compare to subsequent payments |
| Labor capitalization | Operating labor reclassified to assets or inventory | Review allocation rules and journals moving payroll cost to asset accounts; compare time records to capitalized hours |
| Stock-based compensation | Misstated grant-date fair value inputs, vesting assumptions or forfeitures (ASC 718, IFRS 2) | Re-perform valuation inputs; compare vesting data in HR to expense recognized |
| Pension and post-employment benefits | Aggressive discount rate or return assumptions (ASC 715, IAS 19) | Compare assumptions to benchmarks and actuarial reports |
| Termination benefits and restructuring | Premature or reversed reserves (ASC 420, IAS 37) | Compare reserve movements to actual separations |
| Payroll expense classification | Cost of goods versus operating expense misclassification | Review cost center mapping and account determination |

**Stock-based compensation expense** for a grant with straight-line vesting over $T$ years is:

$$Expense_{year} = \frac{FairValue_{grant} \times Units \times (1 - ForfeitureRate)}{T}$$

where the fair value is set at the grant date and the forfeiture assumption (or actual forfeitures, depending on policy election) affects expense. HR data on grants, vesting schedules and terminations is the source for these inputs.

#### Step 9: Investigating a Flagged Employee or Payroll Run

1. Obtain the full employee record, history of pay rate, bank and status changes, and the audit-log records for creation, change and approval.
2. Identify who created, changed and approved each record, and compare timing to the payments made.
3. Verify existence independently: physical verification at a payroll distribution event, personnel file contents (signed documents, identification, prior employment), tax or social insurance registration, and a manager's confirmation of the person's role and work.
4. Compare the employee's attributes (address, phone, bank, national ID, email) against other employees, vendors, officers and customers.
5. Trace payments through the bank statement to the beneficiary account and identify the account holder.
6. Obtain time, badge, system access, project and output records that corroborate (or fail to corroborate) the work.
7. Quantify exposure: gross, net, employer cost, tax effects, period and accounts affected.
8. Preserve evidence under a documented chain of custody. Consult legal counsel on privacy, employment law and interview protocols before contacting individuals.

#### Limitations and False Positives

- Employees paid after termination may be receiving legitimate final pay, accrued leave, severance or retroactive adjustments.
- Shared bank accounts occur with joint household accounts, and shared addresses occur with relatives or co-residents.
- New hires may legitimately lack deductions or time records in their first cycle, and expatriates, contractors and special programs may have unusual tax or benefit treatment.
- Employees on leave or with salaried exempt status will not have matching time records.
- Backdated pay rate changes can result from late-approved promotions, union agreements or error corrections.
- Overtime concentration may reflect real operational demands, shift patterns or staffing shortages.
- Payroll results in some systems are stored as compressed or restated data, so extraction errors and retroactive recalculation can produce apparent anomalies.
- Missing or incomplete change logs can hide manipulation. The absence of a log entry is not evidence that no change occurred.
- Analytic output supports professional judgment and requires corroboration with independent evidence.

---

### Common Pitfalls and Edge Cases

- **Effective dating.** A join that ignores validity dates returns multiple or wrong records per employee. Always select the record valid on the relevant date.
- **Pay period versus pay date versus accounting period.** Wages for work in one period can be paid and posted in the next. Cut-off and accrual tests need all three dates.
- **Retroactive recalculation.** Corrections can produce differences from earlier periods inside a later run, so a single run's results may include amounts relating to prior periods.
- **Gross versus net versus employer cost.** Reconcile like to like. Net pay agrees to the bank, gross and employer cost to the GL.
- **Multiple payments per employee per run.** Split payments across several bank accounts, garnishments and third-party payments can create several lines for one employee.
- **Negative amounts.** Reversals, corrections and recoveries appear as negative lines. Sign conventions must be confirmed before summing.
- **Rehires and duplicate IDs.** A rehired person may receive a new or reused employee ID, and a legitimate duplicate-looking record is not always a duplicate.
- **Contingent workers and contractors.** They may be paid through accounts payable rather than payroll, so ghost-worker tests should include AP and vendor data.
- **Multi-country and multi-currency payroll.** Different tax regimes, wage type meanings and currency amounts. Do not aggregate across countries without normalization.
- **Outsourced payroll data.** Provider registers can differ in format and timing from the ERP, so reconcile inputs sent to outputs received.
- **Archived and purged data.** Retention periods vary and some personal data is purged by policy, so confirm what history exists before concluding on completeness.
- **Privacy and access constraints.** National identifiers, health data and union membership are sensitive categories in many jurisdictions. Use pseudonymized extracts where feasible and restrict access to authorized investigators.
- **Interface and system users.** Records created by interface jobs or administrator IDs hide the human originator, so gather job logs and access records for attribution.

---

**Conclusion**

Payroll and HR systems join workforce master data, time records and calculation rules into recurring payments and ledger entries. Integrity depends on controlled HR master data (employees, pay rates, bank accounts), independent execution of each step (hiring, rate setting, time approval, payroll processing, payment release, reconciliation), configuration controls over pay and tax rules, and reconciliations that tie payroll results to the bank and the GL. For the forensic accountant, the same structure defines where to look: employee records with weak or shared identifiers, changes to bank accounts and pay rates (especially backdated or followed by payment), off-cycle runs, payments inconsistent with termination dates or time records, and accrual and capitalization entries at period-end. Reliable conclusions require validating the completeness of the extracted data and change history first, applying targeted tests, then corroborating flagged items with independent evidence such as physical verification, personnel files, bank records and access logs, all within the applicable privacy and employment law framework.

**Related Topics**

- Ghost employee detection and payroll fraud analytics
- Segregation of duties analysis and access-conflict matrices in ERP systems
- Expense reimbursement fraud and corporate card analytics
- Stock-based compensation accounting (ASC 718, IFRS 2) and equity award data
- Pension and post-employment benefit accounting (ASC 715, IAS 19)
- Employee-to-vendor link analysis and entity resolution techniques
- ERP change-log (change document) analysis and audit trail integrity
- Time and attendance analytics, overtime and labor cost allocation
- Accruals testing and period-end cut-off for compensation liabilities
- Service organization controls (SOC 1) and outsourced payroll oversight
- Data privacy, employment law and cross-border data transfer in HR investigations
- Subledgers and master data control account reconciliation