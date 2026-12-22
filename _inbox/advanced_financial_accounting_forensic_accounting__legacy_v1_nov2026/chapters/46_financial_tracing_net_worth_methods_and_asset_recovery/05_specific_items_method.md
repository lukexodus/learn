## Specific Items Method


### Introduction and Purpose

The **Specific Items Method** is the principal **direct method of proof** in forensic accounting and financial investigation. It establishes unreported income, diverted funds, or improper disbursements by identifying **individual transactions** and proving each one from source documents, third-party records, and testimony. Each item is shown to have occurred, to have been received or paid by the subject, and to have been omitted from, misclassified in, or concealed from the subject's books, return, or authorized-payment record.

The underlying premise is that **each omitted or diverted item can be proven on its own evidence.** Unlike indirect methods, which infer an aggregate from financial position or behavior, this method requires the investigator to name the item, the payer or payee, the date, the amount, and the path the funds took.

**Typical applications:**

- Criminal and civil tax investigations (evasion, false returns, civil fraud penalties), where specific omitted receipts or false deductions are proven.
- Occupational fraud and embezzlement, such as forged checks, fictitious vendors, skimming, and payroll diversion.
- Public corruption, where individual bribes or kickbacks are traced from payer to official.
- Money laundering, where specific transactions are traced through accounts.
- Family law disputes over concealed receipts or assets.
- Asset tracing and recovery, where identified funds are followed into identifiable assets to support restitution, constructive trust, or forfeiture claims.

**When the method is most appropriate:**

- Third-party records, bank records, or witnesses can establish individual transactions.
- The case involves a limited, identifiable population of transactions.
- The trier of fact needs concrete, easily understood proof.
- Indirect results need corroboration by proven items.

**When it is poorly suited:**

- The subject deals largely in cash and keeps no documentation.
- Records are destroyed, missing, or too incomplete to identify the items.
- The transaction population is very large and cannot be examined item by item.
- The goal is to estimate total income when only a portion of items can be found.

### Legal and Professional Framework

The framework below uses U.S. federal tax and evidence law as its reference point. Rules vary by jurisdiction and forum, so verify current authority before relying on any of it.

**Statutory basis:**

- IRC §6001 requires taxpayers to keep records sufficient to establish income.
- IRC §61 defines gross income broadly, which supports proof of individual omitted items.
- IRC §7201 (evasion) and §7206(1) (false return) are the principal criminal statutes. Evasion requires a tax deficiency, an affirmative act of evasion, and willfulness.
- Federal fraud statutes, such as wire fraud, bank fraud, and embezzlement provisions, frequently rest on specific-item proof.

**Case law (representative):**

- *United States v. Johnson*, 319 U.S. 503 (1943): accepted proof of unreported income through evidence of the taxpayer's financial behavior. It is often cited for the proposition that the government may use either specific items or indirect proof.
- *Holland v. United States*, 348 U.S. 121 (1954): approved the net worth method and noted that, where direct proof of specific items is available, it is not necessary to resort to circumstantial methods. [Unverified] Confirm the precise language and its use by courts before relying on it for that proposition.

**Internal guidance:** The Internal Revenue Manual treats specific items proof and indirect methods in its criminal investigation chapter (Methods of Proof, IRM 9.5.9) and civil examination chapter (IRM 4.10.4). [Unverified] Section numbering and content change between revisions, so confirm against the current manual.

**Evidence rules (U.S. federal reference):**

- **Authentication** (Rule 901): each document must be shown to be what it purports to be.
- **Business records** (Rule 803(6)) and **self-authentication of certified records** (Rule 902(11)): often used to admit bank and vendor records.
- **Hearsay** (Rules 801 to 807): third-party statements need a non-hearsay purpose or an exception.
- **Party admissions** (Rule 801(d)(2)): statements by the subject, and entries in the subject's own records, are often admissible against the subject.
- **Summaries** (Rule 1006): summary schedules of voluminous records are allowed if the underlying records are available to the opposing party.
- **Expert testimony** (Rule 702): governs the forensic accountant's opinions.

**International analogues:**

- UNCAC provisions on bribery, embezzlement, and money laundering rest on proof of specific acts and transactions.
- Mutual legal assistance requests and production orders in many jurisdictions supply the third-party and bank records on which specific-item proof depends.

**Burden and standard of proof (general pattern, varies by forum):**

- Criminal cases: the government must prove each element beyond a reasonable doubt.
- Civil tax cases: the taxpayer generally bears the burden of showing error in a deficiency determination, subject to burden-shifting rules. [Unverified] Specific burden rules vary and change, so confirm current law.
- Civil fraud, family law, and recovery cases: typically preponderance of the evidence, though some fraud findings require clear and convincing evidence.

**Professional standards:**

- AICPA Statement on Standards for Forensic Services No. 1 and ACFE practice guidance frame professional conduct and documentation.

### Conceptual Foundation

#### Direct versus Circumstantial Proof

**Direct evidence** proves a fact without inference. A canceled check bearing the subject's endorsement, a customer's testimony that they paid the subject, or a signed admission are direct evidence of the underlying transaction. **Circumstantial evidence** requires an inference from other facts.

The Specific Items Method relies primarily on direct evidence of each transaction. Some inference may remain, for example inferring intent or concluding that a deposit into a controlled account was received by the subject. Those inferences are narrow and tied to the individual item.

#### The Proof Chain for Each Item

Each item should be proven through a chain with four links:

1. **Existence:** the transaction occurred (payment made, receipt issued, check written).
2. **Attribution:** the subject received, controlled, or benefited from it.
3. **Omission or impropriety:** it was not recorded, was misclassified, was unauthorized, or was reported inaccurately.
4. **Quantification and character:** the amount is established, and it is income, a diversion, or a disallowable deduction.

The aggregate result is the sum of the items that survive all four links.

$$\text{Proven Understatement} = \sum_{i=1}^{n} x_i \cdot \mathbb{1}[\text{item } i \text{ passes existence, attribution, omission, and character}]$$

Where $x_i$ is the amount of item $i$ and $\mathbb{1}[\cdot]$ is an indicator equal to 1 when the item is fully supported and 0 otherwise.

#### The Floor Property

Because only items actually found and proven are counted, the total from this method is a **floor** (a lower bound) on the true amount. Items that were not discovered, or that lack sufficient proof, are excluded. That characteristic is a strength, since each included amount is solid, and a limitation, since total understatement may be larger.

#### Relationship to Indirect Methods

Direct and indirect methods are complementary:

- Specific items can be the primary proof when records are good.
- Indirect methods can supply the total when records are poor.
- Specific items corroborate an indirect result, showing concrete examples of the pattern the aggregate implies, which also helps establish a likely source.
- An indirect result can reveal that specific items are missing and direct the search for them.

### Types of Items Proven

| Item category | Description | Typical evidence |
| --- | --- | --- |
| **Omitted receipts** | Income received but not recorded or reported | Customer payment records, information returns, deposited items, testimony |
| **Diverted or skimmed receipts** | Receipts redirected to personal or other accounts | Customer checks deposited to unauthorized accounts, cash receipt books, surveillance |
| **Forged or unauthorized disbursements** | Checks or payments issued without authority | Forged signatures, endorsement analysis, missing approvals |
| **Fictitious vendor payments** | Payments to sham or controlled vendors | Vendor master file changes, incorporation records, address matches, bank account ownership |
| **Payroll diversion** | Ghost employees, inflated hours, redirected pay | Payroll registers, personnel files, direct deposit account records |
| **Kickbacks and bribes** | Payments from third parties to insiders | Payor records, transfers to controlled accounts, communications, testimony |
| **False or personal deductions** | Personal expenses claimed as business expenses | Receipts, credit card statements, invoices showing personal nature |
| **Understated sales** | Sales recorded below actual amounts | Duplicate invoices, customer records, point-of-sale data |
| **Unreported asset sales or gains** | Dispositions not reflected on the return | Closing statements, brokerage confirmations, title records |
| **Undisclosed assets or accounts** | Property or accounts omitted from disclosures | Title records, account opening documents, tax and loan filings |

### Sources of Evidence

**Third-party records (generally the strongest):**

- Bank, brokerage, and credit card records obtained by subpoena or production order.
- Customer and vendor records, invoices, and contracts.
- Information returns (such as Forms 1099 and W-2 in the U.S. context) and their equivalents in other jurisdictions.
- Title, registry, and land records.
- Payment processor and merchant account records.
- Financial intelligence reports and currency transaction records.
- Digital asset exchange records and blockchain data.

**Subject-generated records:**

- Books, ledgers, and bank reconciliations.
- Cash receipt books, invoice books, and point-of-sale data.
- Email, text messages, and accounting system logs.
- Tax returns, loan applications, and financial statements submitted to lenders.

**Testimony and admissions:**

- Payors, customers, employees, bookkeepers, and counterparties.
- Statements by the subject, and inconsistencies with the subject's own records.

**Physical and forensic evidence:**

- Document examination (handwriting, alterations, backdating).
- Digital forensics (metadata, deleted files, system access logs).
- Surveillance and site observation, where lawful.

### Workflow

```mermaid
flowchart TD
    A["Define subject, allegation, period, and population of transactions"] --> B["Identify and obtain third-party and subject records"]
    B --> C["Identify candidate items: receipts, disbursements, deductions"]
    C --> D["For each item, establish existence from source documents"]
    D --> E["Establish attribution: who received, controlled, or benefited"]
    E --> F["Compare with books, return, or authorized-payment record"]
    F --> G{"Omitted, misclassified, unauthorized, or inaccurate?"}
    G -- No --> H["Exclude item and record the reason"]
    G -- Yes --> I["Quantify and characterize: income, diversion, or false deduction"]
    I --> J["Corroborate with second source or witness"]
    J --> K["Address nonincome and innocent explanations"]
    K --> L["Aggregate surviving items into schedules"]
    L --> M{"Sufficient on its own?"}
    M -- Yes --> N["Prepare workpapers and report"]
    M -- No --> O["Supplement with indirect method and reconcile"]
    O --> N
```

### Step-by-Step Procedure

1. **Scope the engagement.** Define the subject, related persons and entities, the period, the legal elements to be proven, and the population of transactions to be examined.
2. **Identify sources.** List the third parties that hold records of transactions with the subject, such as banks, customers, vendors, processors, and registries.
3. **Obtain records lawfully.** Use subpoenas, production orders, consent, discovery, mutual legal assistance, or other proper channels. Preserve originals and maintain a chain of custody.
4. **Identify candidate items.** Review records to locate individual receipts, disbursements, or deductions that may be omitted, unauthorized, or improper. Data analytics, such as matching payor records to deposits, can generate candidates.
5. **Establish existence.** For each item, obtain the source document that proves it occurred (canceled check front and back, wire record, contract, invoice, receipt).
6. **Establish attribution.** Show that the subject received, controlled, or benefited from the item. Use endorsements, signature cards, account control records, testimony, and the use of the funds.
7. **Compare with the record of reference.** Compare each item with the ledger, return, authorized-payment list, or approvals, and determine whether it was recorded and properly characterized.
8. **Classify the item.** Determine whether it is omitted income, a diversion, a false deduction, or an unauthorized payment.
9. **Quantify.** Fix the amount, including currency and conversion where relevant, and the period to which it belongs.
10. **Corroborate.** Support each material item with a second independent source or witness where possible.
11. **Address innocent explanations.** Consider nonincome treatment (loans, refunds, transfers, gifts), reporting under another entity or year, and authorization. Document the outcome for each.
12. **Aggregate.** Total the items that survive, by category and period.
13. **Assess sufficiency.** Decide whether the specific items fully support the case, or whether an indirect method should supplement them.
14. **Document and report.** Prepare schedules, workpapers, exhibits, and the lead log.

### Worked Example 1: Omitted Receipts (Tax Context)

**Facts (fictional consulting firm, reported gross receipts of $400,000):**

Third-party records and testimony were obtained for four customers.

| Item | Source of proof | Amount | Reported? |
| --- | --- | --- | --- |
| Customer A payments | Customer ledger and canceled checks endorsed and deposited to business account | $120,000 | Yes |
| Customer B payments | Customer checks endorsed by the subject and deposited to a personal account | $60,000 | No |
| Customer C payment | Customer testimony and the subject's cash receipt book | $25,000 | No |
| Customer D payments | Wire records to the subject's second account | $40,000 | Yes |

Unreported receipts proved by specific items:

$$\$60,000 + \$25,000 = \$85,000$$

**Check of reporting:** Customers A and D appear in the reported receipts ($120,000 + $40,000 = $160,000 of the $400,000 reported), so they are excluded from the understatement. Customers B and C are not reflected in the books or return.

**Interpretation:** At least $85,000 of receipts were omitted. This is a floor, since other omitted items may exist. The investigator should also consider related business expenses properly attributable to the omitted receipts, which reduce net taxable income. Taxable income is computed only after allowable deductions, exemptions, and credits are properly reconstructed.

### Worked Example 2: Fraudulent Disbursements (Occupational Fraud Context)

**Facts (fictional company, accounts payable clerk with payment authority):**

An audit of vendor payments identified payments to a vendor, "Apex Supply Co.," that the company has no record of engaging. The investigator traces each payment.

| Check no. | Date | Amount | Approval / receiving record | Endorsement and deposit |
| --- | --- | --- | --- | --- |
| 5101 | Feb 3 | $9,400 | No purchase order, no receiving report | Deposited to account ending 4417, controlled by the clerk |
| 5188 | Mar 17 | $9,750 | No purchase order, no receiving report | Deposited to account ending 4417 |
| 5240 | May 5 | $9,900 | No purchase order, no receiving report | Deposited to account ending 4417 |
| 5316 | Jun 22 | $9,650 | No purchase order, no receiving report | Deposited to account ending 4417 |
| 5399 | Aug 9 | $4,500 | Valid purchase order and receiving report; legitimate vendor | Deposited to vendor's own account |

The first four items pass all four proof-chain links. The fifth item is excluded because it was a legitimate payment.

$$\$9,400 + \$9,750 + \$9,900 + \$9,650 = \$38,700$$

Supporting evidence for attribution and character:

- Signature cards and account opening documents show the clerk controls account 4417.
- Vendor master file records show the clerk created the vendor record.
- The "vendor" address matches the clerk's address, and no business registration exists.
- Amounts sit just under a $10,000 approval threshold, which is a pattern worth documenting as an indicator of intent. [Inference] Such patterns support intent but are not by themselves proof of fraud.

**Result:** $38,700 of unauthorized disbursements are proven. The loss may be larger, and the investigator can extend the search by testing all payments to the same vendor and to other vendors sharing attributes with the sham vendor.

### Python Implementation

```python
from dataclasses import dataclass, field
from typing import List, Dict


@dataclass
class Item:
    ref: str
    amount: float
    existence: bool       # source document proves the transaction occurred
    attribution: bool     # subject received, controlled, or benefited
    omitted_or_improper: bool  # not recorded, unauthorized, or misclassified
    character: str        # e.g., "omitted_income", "diversion", "false_deduction"
    corroborated: bool = False
    notes: str = ""

    def is_proven(self) -> bool:
        return self.existence and self.attribution and self.omitted_or_improper


@dataclass
class SpecificItemsSchedule:
    items: List[Item] = field(default_factory=list)

    def proven(self) -> List[Item]:
        return [i for i in self.items if i.is_proven()]

    def excluded(self) -> List[Item]:
        return [i for i in self.items if not i.is_proven()]

    def total_proven(self) -> float:
        return sum(i.amount for i in self.proven())

    def total_corroborated(self) -> float:
        return sum(i.amount for i in self.proven() if i.corroborated)

    def by_character(self) -> Dict[str, float]:
        out: Dict[str, float] = {}
        for i in self.proven():
            out[i.character] = out.get(i.character, 0.0) + i.amount
        return out


schedule = SpecificItemsSchedule([
    Item("Customer A", 120_000, True, True, False, "omitted_income", True,
         "Reported on return"),
    Item("Customer B", 60_000, True, True, True, "omitted_income", True,
         "Deposited to personal account"),
    Item("Customer C", 25_000, True, True, True, "omitted_income", True,
         "Cash receipt book and testimony"),
    Item("Customer D", 40_000, True, True, False, "omitted_income", True,
         "Reported on return"),
])

print(f"Proven items: {len(schedule.proven())}")
print(f"Excluded items: {len(schedule.excluded())}")
print(f"Total proven understatement: {schedule.total_proven():,.0f}")
print(f"Of which corroborated: {schedule.total_corroborated():,.0f}")
print(f"By character: {schedule.by_character()}")
```

**Output**

```plaintext
Proven items: 2
Excluded items: 2
Total proven understatement: 85,000
Of which corroborated: 85,000
By character: {'omitted_income': 85000}
```

### Tracing Specific Items Through Accounts

When funds must be followed from a source to a destination or into an asset, the investigator applies **financial tracing** rules. The choice of rule depends on the forum and the claim, so confirm the governing law.

| Tracing approach | Description | Typical use |
| --- | --- | --- |
| **Direct tracing** | Follow identifiable funds from source to destination through each transfer | Single clear transfers, wire chains |
| **Lowest intermediate balance rule (LIBR)** | Tracked funds in a commingled account are treated as remaining only up to the lowest balance reached after the deposit | Commingled accounts, equitable tracing |
| **First in, first out (FIFO)** | Withdrawals are treated as drawn from the earliest deposits | Some civil and bankruptcy contexts |
| **Pro rata** | Withdrawals are allocated proportionally between tainted and untainted funds | Commingled funds where proportional sharing is appropriate |
| **Last in, first out (LIFO)** | Withdrawals are treated as drawn from the most recent deposits | Less common, certain contexts |

[Inference] Courts and statutes differ in which rule applies and when, so treat the table as a general orientation rather than a statement of governing law.

**Illustration (LIBR):** A fraudster deposits $50,000 of stolen funds into an account holding $10,000 of their own money, bringing the balance to $60,000. They then withdraw $45,000 for personal use, leaving $15,000. Later they deposit $30,000 of their own legitimate money. Under LIBR, the traceable stolen funds remaining are limited to the lowest balance reached after the deposit, which is $15,000. The later legitimate deposit does not restore the dissipated amount. The remaining traceable victim funds are $15,000.

$$\text{Traceable} = \min\left(\text{Tainted deposit}, \min_{t \geq t_0} B_t\right)$$

Here $B_t$ is the account balance at time $t$ after the tainted deposit at $t_0$. The balance includes the deposit itself, so the minimum is taken over balances after each subsequent withdrawal.

[Inference] LIBR is a convention used to answer how much remains, and its result can differ from FIFO or pro rata results on the same facts.

### Corroboration and Strength of Proof

The credibility of the aggregate depends on the quality of each item. A tiered approach helps the investigator allocate effort.

| Strength | Characteristics | Example |
| --- | --- | --- |
| **Strong** | Independent third-party document, plus attribution evidence, plus second source | Customer's canceled check endorsed by the subject and deposited to a controlled account, with customer testimony |
| **Moderate** | Single reliable source with some attribution evidence | Bank record showing deposit into an account the subject controls, no payor identified |
| **Weak** | Inference, uncorroborated testimony, or unauthenticated documents | An unsigned ledger entry of unknown origin |

Guidance:

- Prefer **third-party** over subject-generated sources, since they are harder to attack as self-serving.
- Corroborate each material item with a second independent source where possible.
- Exclude or flag weak items rather than including them in the proven total.
- Test the proven items for **representativeness** if extrapolating (see Sampling below).

### Sampling and Extrapolation

When the transaction population is large, the investigator may examine a sample.

- **Proven-items approach:** only items actually examined and proven are counted. The result is a floor and rests entirely on direct evidence.
- **Extrapolation:** a statistically valid sample is used to estimate the population total. This moves into an inferential, indirect approach, with its own evidentiary requirements, and must be disclosed as an estimate rather than a proven total. [Inference] Acceptance of extrapolated findings varies by forum and by the quality of the sampling design.

When using any sampling:

- Define the population and the sampling frame.
- Choose the sample size and selection method, such as random or stratified sampling, with documented rationale.
- Record sampling error and confidence level for any extrapolation.
- Keep proven items distinct from extrapolated amounts in the presentation.

### Data Analytics for Item Identification

Analytics help locate candidate items but do not by themselves prove them. Every flagged item still requires source-document proof.

- **Matching:** compare payor records and information returns with deposits and reported receipts.
- **Gap analysis:** identify missing sequence numbers in invoices, checks, or receipts.
- **Duplicate detection:** find duplicate payments, vendors, addresses, or bank accounts.
- **Threshold analysis:** identify clusters of amounts just below approval limits.
- **Benford's Law testing:** examine leading-digit distributions for anomalies. Deviations are indicators for further review, not proof.
- **Master file comparison:** compare vendor and employee master files for shared addresses, bank accounts, and telephone numbers.
- **Timing analysis:** look for payments at unusual times, after-hours entries, and backdated records.

### Safeguards and Cautionary Requirements

Because the method rests on direct evidence, the safeguards focus on quality of proof, fairness, and completeness.

1. **Authentication and chain of custody.** Every document should be authenticated and its custody documented.
2. **Attribution.** The link between the subject and each item should be explicit, not assumed from the account name or the document's location.
3. **Consideration of innocent explanations.** Loans, refunds, transfers, gifts, authorized payments, and reporting in another year or entity should be considered and either supported or rejected with evidence.
4. **Consistent period and entity treatment.** Items should be assigned to the correct period and reporting entity.
5. **Related expenses.** In tax contexts, expenses attributable to the omitted receipts should be considered so that net income is not overstated.
6. **Willfulness (criminal cases).** Intent should be supported by evidence such as concealment, false entries, use of nominee accounts, destroyed records, and a consistent pattern.
7. **Fair presentation.** Schedules and assumptions should be transparent, and the investigator should avoid overstating items that rest on thin evidence.
8. **Legal compliance in evidence gathering.** Records should be obtained by lawful process, and privileges and privacy rules respected.

### Common Defenses and Investigative Responses

| Defense or challenge | Typical investigative response |
| --- | --- |
| **Item was reported** | Trace the item to the ledger or return, and reconcile carefully before excluding or including |
| **Item was a loan, refund, or transfer** | Obtain loan documents, vendor credits, and matching account entries, and test the substance of the claim |
| **Item belonged to someone else** | Establish control and benefit through endorsements, signature cards, funding, and use of funds |
| **Item was authorized** | Review approval records, contracts, delegations, and the approver's independence |
| **Witness lacks credibility** | Corroborate with documents, and prepare the witness and the record |
| **Documents are unreliable or altered** | Authenticate through custodians, obtain originals, and use forensic document examination |
| **Wrong period or entity** | Re-test cutoff and entity attribution, and correct schedules as needed |
| **Related expenses were omitted** | Allow supported expenses and present net results as well as gross |
| **Chain of custody or legality of gathering** | Maintain custody logs and use proper legal process |
| **The sum understates or overstates the true amount** | Explain the floor property, and supplement with an indirect method if needed |

### Adaptation to Specific Contexts

**Tax investigations:**

- Prove omitted receipts, false deductions, and unreported gains item by item.
- Pair with indirect methods to address items that cannot be individually proven.

**Occupational fraud and embezzlement:**

- Trace forged checks, fictitious vendors, skimmed receipts, expense reimbursement abuse, and payroll diversion.
- Quantify the loss for restitution, insurance claims, and civil recovery.

**Public corruption:**

- Trace payments from contractors or interested parties to officials or nominees, and link them to official acts or decisions through documents and testimony.

**Money laundering:**

- Trace specific transactions through placement, layering, and integration stages, and document the source and the path of funds.

**Family law:**

- Identify specific concealed receipts, transfers, or assets, and trace them to accounts and property.

**Asset tracing and recovery:**

- Follow identified funds into specific assets using the applicable tracing rule, supporting constructive trusts, freezing orders, forfeiture, or restitution.

**Digital assets:**

- Identify specific on-chain transactions, link wallet addresses to the subject through exchange records and other evidence, and record dates and fiat values at the time of each transaction. Forensic acceptance of blockchain attribution continues to develop and varies by jurisdiction.

### Specific Items versus Indirect Methods

| Dimension | Specific Items | Net Worth, Expenditures, and Bank Deposits |
| --- | --- | --- |
| **Core logic** | Prove each omitted or diverted item | Infer total unreported income from financial position or behavior |
| **Evidence type** | Primarily direct evidence | Circumstantial evidence from aggregates |
| **Records needed** | Transaction-level, usually third-party | Aggregate data such as balances, deposits, and spending |
| **Works when records are poor** | Poorly | Well |
| **Amount proven** | Only items found (a floor) | Estimate of total understatement |
| **Level of inference** | Low | Higher |
| **Principal vulnerabilities** | Authentication, attribution, completeness | Opening position, account completeness, classification, cash defense |
| **Ease of presentation** | Easy for lay triers of fact | Requires careful schedules and expert explanation |
| **Typical role** | Primary proof, or corroboration | Primary proof when records fail, or cross-check |

**Selection guidance:**

- Use Specific Items when records permit item-level proof and the population is manageable.
- Add an indirect method when the proven items are incomplete and an estimate of the total is needed.
- Use both together where feasible, and reconcile the proven floor with the indirect estimate. A proven total that exceeds the indirect estimate signals a flaw in one of them and should be investigated.

### Documentation, Admissibility, and Reporting

- **Item-level workpapers:** For each item, document the source document, the proof-chain links, the comparison to the record of reference, the amount, the period, and the corroboration.
- **Exhibit index:** Maintain an index of exhibits with authentication method and custodian.
- **Summary schedules:** Prepare summaries consistent with Rule 1006 principles, with underlying records available to the opposing party.
- **Excluded-items log:** Record items examined and excluded, with reasons. This shows balance and supports credibility.
- **Lead log:** Record each lead investigated and its outcome.
- **Explicit assumptions:** State period cutoffs, currency conversion, entity attribution, and treatment of related expenses.
- **Expert preparation:** Be ready to explain methodology, data sufficiency, and reliability under Rule 702 standards.
- **Independent review:** Have another qualified professional re-perform key schedules and re-trace a selection of items.

### Common Pitfalls and Quality Control

- Including items without adequate attribution to the subject.
- Relying on subject-generated records without independent corroboration.
- Counting an item reported on the return as omitted because of a timing or entity difference.
- Ignoring related expenses when computing net income effects.
- Double counting the same item through multiple accounts or documents.
- Presenting a floor as the total, or failing to explain that unproven items may exist.
- Failing to consider innocent explanations such as loans, refunds, transfers, or authorized payments.
- Neglecting authentication and chain of custody.
- Mixing gross and net comparisons.
- Treating analytics flags (Benford deviations, threshold clustering) as proof.
- Failing to reconcile with an indirect method where one is feasible.
- Presenting the proven amount as taxable income without computing deductions, exemptions, and credits.

**Quality control checklist:**

1. Tie each item to an authenticated source document.
2. Verify that each item passes all four proof-chain links.
3. Confirm each item was compared with the correct record of reference, period, and entity.
4. Check for duplicates and double counting across accounts and documents.
5. Verify corroboration for material items.
6. Document innocent explanations considered and their outcome.
7. Re-perform the arithmetic independently.
8. Reconcile with an indirect method where feasible.
9. Review all leads and exclusions, and document outcomes.
10. Obtain peer or legal review before issuing conclusions.

**Key Points**

- The Specific Items Method is the principal direct method of proof. It proves individual transactions from source documents, third-party records, and testimony.
- Each item should pass a four-link proof chain: existence, attribution, omission or impropriety, and quantification and character.
- The total is a floor. It includes only proven items, so it is solid but may understate the true amount.
- Third-party records and corroboration from a second independent source make the strongest proof.
- Analytics can generate candidate items, but every item still needs source-document proof.
- Tracing rules such as direct tracing, LIBR, FIFO, and pro rata apply when funds must be followed through commingled accounts, and the governing rule depends on the forum.
- The method is complementary to indirect methods. Used together, with the proven floor reconciled to the indirect estimate, they produce the most defensible results.

**Conclusion**

The Specific Items Method gives forensic accountants a transparent, verifiable form of proof. Because each item is established from documents and testimony, the evidence is easy for a trier of fact to follow and difficult to attack as speculative. Its limitation is that it proves only what can be found, so it is strongest when records are good and the transaction population is manageable. Applied with rigorous authentication, explicit attribution, consideration of innocent explanations, corroboration, and, where needed, supplementation by an indirect method, it produces a defensible quantification of unreported income, diverted funds, and improper disbursements for tax, fraud, corruption, money laundering, family law, and asset recovery purposes.

**Related Topics**

- Direct versus Indirect Methods of Proof
- Net Worth Method
- Expenditures and Sources and Applications of Funds Methods
- Bank Deposits Method
- Financial Tracing Rules (lowest intermediate balance, FIFO, pro rata)
- Document Examination and Authentication
- Fraudulent Disbursement Schemes (fictitious vendors, payroll diversion, check tampering)
- Data Analytics and Benford's Law Testing
- Statistical Sampling and Extrapolation in Forensic Engagements
- Expert Witness Reporting and Admissibility Standards
- Digital Asset Tracing and Cryptocurrency Valuation
- Asset Recovery, Restitution, and Forfeiture Procedures