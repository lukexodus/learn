## Relevance, Authentication, Hearsay, and Business Records


### Overview

Financial evidence reaches a fact-finder only after it clears a series of admissibility gates. Forensic accountants work with ledgers, bank statements, emails, spreadsheets, and system exports. Each item must be (1) relevant, (2) authentic, (3) free of a hearsay problem or within an exception, and (4) not excludable on policy grounds such as unfair prejudice. An expert's analysis built on evidence that is later excluded can collapse with it, so the practitioner needs to understand these gates when collecting, preserving, summarizing, and relying on records.

This reference focuses on the U.S. Federal Rules of Evidence (FRE), with comparative notes on state, English, and other systems. Rule text, numbering, and judicial interpretation change over time. Verify against current authoritative sources. This material is educational and is not legal advice.

| Gate | Core question | Principal rules | Forensic accounting touchpoint |
| --- | --- | --- | --- |
| **Relevance** | Does the evidence make a consequential fact more or less probable? | FRE 401, 402, 403, 404, 407 to 411 | Tie each schedule or analysis to a disputed element |
| **Authentication** | Is the item what its proponent claims? | FRE 901, 902, 1001 to 1008 | Chain of custody, hash verification, custodian certifications |
| **Hearsay** | Is it an out-of-court statement offered for its truth, and if so does an exclusion or exception apply? | FRE 801 to 807 | Ledgers, invoices, emails, bank records, system logs |
| **Business records** | Does the record qualify under the regularly-conducted-activity exception? | FRE 803(6), 902(11), 902(13), 902(14) | Foundation for accounting records and system exports |
| **Summaries and best evidence** | Can voluminous records be presented in summary form, and is the original required? | FRE 1002, 1006, 1007 | Summary exhibits of transactions |
| **Expert reliance** | May an expert rely on and disclose inadmissible data? | FRE 702, 703, 705 | Basis testimony versus substantive evidence |

**Key Points**

- Admissibility is decided by the court under FRE 104(a) for most preliminary questions, with the jury deciding conditional relevance and authenticity questions under FRE 104(b) once a prima facie showing is made.
- Authentication and hearsay are separate hurdles. Satisfying one does not satisfy the other.
- A document may contain several layers of hearsay, and each layer needs its own exclusion or exception (FRE 805).

### The Admissibility Sequence

```mermaid
flowchart TD
    A["Proposed evidence"] --> B{"Relevant? FRE 401, 402"}
    B -- "No" --> X["Excluded"]
    B -- "Yes" --> C{"Authenticated? FRE 901, 902"}
    C -- "No" --> X
    C -- "Yes" --> D{"Hearsay? FRE 801"}
    D -- "Not hearsay or excluded by 801(d)" --> E{"Best evidence rule satisfied? FRE 1002 to 1004"}
    D -- "Hearsay" --> F{"Exception or exemption? FRE 803, 804, 807"}
    F -- "No" --> X
    F -- "Yes" --> E
    E -- "No" --> X
    E -- "Yes" --> G{"Rule 403 balance, privilege, other exclusions"}
    G -- "Excluded" --> X
    G -- "Passes" --> H["Admitted"]
```

### Relevance

#### Rules 401 and 402

Evidence is relevant if it has any tendency to make a fact more or less probable than it would be without the evidence, and the fact is of consequence in determining the action (FRE 401). Relevant evidence is generally admissible unless the Constitution, a federal statute, the Federal Rules of Evidence, or other rules prescribed by the Supreme Court provide otherwise. Irrelevant evidence is inadmissible (FRE 402).

The threshold is low. Evidence need not prove a fact conclusively. A probabilistic view uses the likelihood ratio:

$$LR=\frac{P(E\mid H)}{P(E\mid \neg H)}$$

where $E$ is the evidence and $H$ is the hypothesis. Evidence is relevant when $LR\neq 1$, because it shifts the probability of $H$ in one direction or the other. The greater the distance of $LR$ from 1, the stronger the probative value.

**Example**

Suppose a payment pattern (invoices just below an approval limit with no receiving record) appears in 60 percent of fictitious-vendor payments and 5 percent of legitimate payments.

$$LR=\frac{0.60}{0.05}=12$$

An $LR$ of 12 is substantially greater than 1, so the evidence has meaningful probative value. If the pattern appeared in 6 percent of fictitious-vendor payments and 5 percent of legitimate payments, $LR=1.2$, which is only slightly probative and invites a Rule 403 challenge. The probabilities are hypothetical and illustrate structure only. Forensic accountants do not typically testify in terms of numerical likelihood ratios about legal liability.

#### Direct and Circumstantial Relevance

| Type | Description | Financial example |
| --- | --- | --- |
| **Direct** | Bears directly on a fact of consequence | Bank record showing the transfer to the defendant's account |
| **Circumstantial** | Supports an inference about a fact | Lifestyle expenditures inconsistent with known income |
| **Background** | Provides context for other evidence | Organizational chart of the finance department |
| **Impeachment** | Bears on witness credibility | Prior inconsistent statement about approval authority |

#### Conditional Relevance (FRE 104(b))

When relevance depends on whether a fact exists, the proponent must introduce evidence sufficient to support a finding that the fact exists. A common financial example is a spreadsheet whose relevance depends on its being the one used by a particular employee.

#### Rule 403: Probative Value Versus Dangers

The court may exclude relevant evidence if its probative value is substantially outweighed by a danger of unfair prejudice, confusing the issues, misleading the jury, undue delay, wasting time, or needlessly presenting cumulative evidence.

| Danger | Forensic accounting illustration |
| --- | --- |
| **Unfair prejudice** | Lifestyle evidence (luxury purchases) offered where the connection to the alleged scheme is weak |
| **Confusion or misleading** | Complex summaries with unexplained assumptions, or charts with truncated axes |
| **Undue delay or waste of time** | Transaction-by-transaction presentation of tens of thousands of entries where a Rule 1006 summary suffices |
| **Cumulative evidence** | Repeated schedules showing the same result by different groupings |

A stylized balancing expression is:

$$\text{Exclude if}\quad V_{prob}<\theta\times D_{harm}$$

where $V_{prob}$ is probative value, $D_{harm}$ is the combined weight of the Rule 403 dangers, and $\theta>1$ reflects that exclusion requires the dangers to *substantially* outweigh probative value. [Inference] Courts do not apply a formula, and the expression illustrates the weighting structure only.

#### Character, Other Acts, and Specialized Relevance Rules

| Rule | Subject | Relevance to financial matters |
| --- | --- | --- |
| **FRE 404(a)** | Character evidence to show action in conformity is generally inadmissible | Prior alleged misconduct cannot generally be used to show propensity |
| **FRE 404(b)** | Other crimes, wrongs, or acts may be admissible for other purposes such as motive, opportunity, intent, preparation, plan, knowledge, identity, absence of mistake | Prior similar schemes may be admitted to show intent or plan, subject to notice requirements in criminal cases and Rule 403 |
| **FRE 405 to 406** | Methods of proving character, habit, and routine practice | Routine practice of an organization (for example, standard approval procedures) |
| **FRE 407** | Subsequent remedial measures not admissible to prove culpability | Post-incident control improvements |
| **FRE 408** | Compromise offers and negotiations | Settlement discussions and valuations exchanged in negotiation |
| **FRE 409 to 411** | Medical expenses, pleas, liability insurance | Insurance evidence limited |

### Authentication

#### Rule 901: The Requirement

To satisfy the authentication requirement, the proponent must produce evidence sufficient to support a finding that the item is what the proponent claims it is (FRE 901(a)). The standard is a prima facie showing, and the jury ultimately weighs authenticity. Authentication does not require proof beyond doubt.

#### Rule 901(b) Illustrative Methods

| Method | Rule | Financial and forensic examples |
| --- | --- | --- |
| **Testimony of a witness with knowledge** | 901(b)(1) | Accounts-payable clerk who recognizes the invoice format and processing stamp |
| **Nonexpert opinion on handwriting** | 901(b)(2) | Colleague familiar with a signature |
| **Comparison by trier or expert** | 901(b)(3) | Comparing signature on a check to verified exemplars |
| **Distinctive characteristics** | 901(b)(4) | Content, internal patterns, letterhead, and reply-chain context of emails |
| **Opinion on voice identification** | 901(b)(5) | Recorded calls |
| **Evidence about a telephone conversation** | 901(b)(6) | Calls to a number assigned to a person or business |
| **Evidence about public records** | 901(b)(7) | Corporate registry filings, property records |
| **Evidence about ancient documents or data compilations** | 901(b)(8) | Documents at least 20 years old in suitable condition (amended effective December 1, 2017 to apply to ancient documents prepared before January 1, 1998 for electronically stored information) |
| **Evidence about a process or system** | 901(b)(9) | Showing a database, accounting system, or export process produces accurate results |
| **Methods provided by statute or rule** | 901(b)(10) | Statutory authentication provisions |

#### Rule 902: Self-Authenticating Evidence

Certain items need no extrinsic evidence of authenticity.

| Rule | Item | Practical use |
| --- | --- | --- |
| **902(1) to 902(4)** | Domestic public documents (sealed and signed, unsealed but signed, and certified copies of public records) | Court filings, corporate registry records |
| **902(5)** | Official publications | Government statistical publications |
| **902(6)** | Newspapers and periodicals | Press reports (authenticity only, not admissibility for truth) |
| **902(7)** | Trade inscriptions | Labels and brand marks |
| **902(8)** | Acknowledged documents | Notarized documents |
| **902(9)** | Commercial paper and related documents | Checks, notes, drafts, bank stamps |
| **902(10)** | Presumptions under federal statute | Statutory presumptions |
| **902(11)** | Certified domestic records of a regularly conducted activity | Bank, vendor, and corporate records with a custodian certification |
| **902(12)** | Certified foreign records of a regularly conducted activity | Foreign bank and corporate records, with certification meeting statutory requirements |
| **902(13)** | Certified records generated by an electronic process or system | System-generated logs and reports |
| **902(14)** | Certified data copied from an electronic device, storage medium, or file | Forensic images authenticated by hash value |

Rules 902(11) and 902(12) require reasonable written notice to adverse parties and an opportunity to inspect the record and certification before trial. The certification must be signed by a qualified person in a manner that, if false, would subject the signer to a criminal penalty.

#### Authenticating Electronically Stored Information

| Source | Authentication methods |
| --- | --- |
| **Accounting and ERP data** | Testimony from a person with knowledge of the system, 902(13) certification, system documentation, reconciliation to published financial statements |
| **Email** | Distinctive characteristics (header information, signature blocks, content), witness who sent or received, metadata, produced from the party's own files |
| **Text and chat messages** | Phone number or account attribution, content context, device extraction with documented process, witness testimony |
| **Spreadsheets and documents** | Metadata (author, creation, modification history), authorship testimony, production from custodian's files |
| **Websites and social media** | Testimony of a person who viewed the page, archive services where accepted, platform certification, content that only the purported author would know |
| **Forensic images** | Hash value comparison, acquisition logs, 902(14) certification, testimony of the examiner |
| **Bank records** | 902(11) certification from the bank, custodian testimony, or subpoena response with certificate |
| **Database exports and queries** | Documentation of query parameters, system documentation, reconciliation to control totals, 902(13) certification where available |

Courts generally treat challenges to the *possibility* of alteration as going to weight and not admissibility, provided the proponent makes a prima facie showing. A showing of actual alteration or substantial doubt can lead to exclusion.

#### Hash-Based Authentication

A cryptographic hash function $H$ maps a file $F$ to a fixed-length digest. Authenticity of a copy is supported when the digest of the copy equals the digest recorded at acquisition:

$$H(F_{copy})=H(F_{acquired})$$

For a collision-resistant function such as SHA-256, a match supports the conclusion that the copy is bit-for-bit identical, and a mismatch shows that the files differ. Rule 902(14) allows authentication of data copied from an electronic device, storage medium, or file by a process of digital identification, shown by a qualified person's certification. A hash value alone does not show that the original data were accurate or unaltered *before* acquisition. It shows consistency from acquisition forward.

#### Chain of Custody

Chain of custody documents who held an item, when, and under what conditions. In most federal courts, gaps in the chain generally go to the weight and not the admissibility of non-fungible evidence, whereas fungible or easily altered items require a stronger showing.

| Element | Practice |
| --- | --- |
| **Collection record** | Date, time, location, collector, source, method |
| **Identification** | Unique identifiers, serial numbers, hash values |
| **Transfers** | Signatures, dates, purposes, recipients |
| **Storage** | Access-controlled, logged, secured |
| **Handling** | Work performed on verified copies, with originals preserved |
| **Disposition** | Return, retention, or destruction records |

#### Authentication Workflow

```mermaid
flowchart LR
    A["Identify the item and its proponent's claim"] --> B{"Self-authenticating under 902?"}
    B -- "Yes" --> C["Prepare certification and give notice where required"]
    B -- "No" --> D["Identify witness or method under 901(b)"]
    D --> E["Prepare foundation: source, custody, system reliability, hash values"]
    C --> F["Disclose to opponent and offer stipulation"]
    E --> F
    F --> G{"Authenticity challenged?"}
    G -- "No" --> H["Admitted on authentication"]
    G -- "Yes" --> I["Prima facie showing under 104(b)"]
    I --> J["Court rules. Jury weighs remaining doubts"]
```

### Hearsay

#### Rule 801: Definitions

| Term | Definition |
| --- | --- |
| **Statement** | A person's oral assertion, written assertion, or nonverbal conduct intended as an assertion |
| **Declarant** | The person who made the statement |
| **Hearsay** | A statement that the declarant does not make while testifying at the current trial or hearing, and that a party offers to prove the truth of the matter asserted |

Hearsay is inadmissible unless a federal statute, the Federal Rules of Evidence, or other rules prescribed by the Supreme Court provide otherwise (FRE 802).

**What is not hearsay:**

| Category | Explanation | Example |
| --- | --- | --- |
| **Not offered for truth** | Offered to show effect on listener, notice, state of mind, or the fact the statement was made | An email offered to show the CFO was on notice of the problem |
| **Verbal acts** | Words with legal effect (contract formation, offers, threats) | A signed purchase order creating an obligation |
| **Machine-generated output** | A machine is not a "person" and has no "declarant" status for hearsay purposes, though reliability and authentication still matter | Automated timestamp or system log entry generated without human input |
| **Opposing party's statements (801(d)(2))** | Statement offered against the opposing party and made by that party, adopted by it, made by an authorized agent, made by an employee within the scope of the relationship, or made by a co-conspirator in furtherance of the conspiracy | Emails from the defendant's CFO regarding revenue recognition |
| **Prior statements of a testifying witness (801(d)(1))** | Inconsistent statements under oath, consistent statements to rebut a charge of fabrication, and identifications | Prior grand jury testimony inconsistent with trial testimony |

#### Distinguishing Human Assertions From Machine Output

| Item | Hearsay analysis |
| --- | --- |
| Journal entry typed by a bookkeeper describing the transaction | Human statement. Hearsay if offered for truth. Needs an exclusion or exception. |
| Automated audit-log record that user ID 482 changed a field at 14:07 | Generated by a machine without a human declarant. Generally not hearsay, but authentication and reliability must be shown. |
| Spreadsheet with manually entered figures | Human statements. Hearsay concerns attach to the manual inputs. |
| Output of a calculation performed by software on human inputs | The output is not hearsay, but the inputs may be. Foundation and accuracy of the process matter. |
| Bank deposit slip filled out by the customer | Human statement. Potentially an opposing party statement if the customer is the party. |

#### Layers of Hearsay: FRE 805

Hearsay within hearsay is admissible only if each layer conforms with an exception or exclusion.

**Example**

A bank's internal memorandum records a customer's oral statement that the wire was a loan repayment. Layer one is the customer's statement to the banker. Layer two is the banker's written memorandum. The memorandum may qualify as a business record (layer two), but the customer's statement needs its own basis. It may be admissible if the customer is the opposing party (801(d)(2)(A)), or if the customer was an employee or agent of the opposing party within the scope of the relationship (801(d)(2)(D)). Without a basis for layer one, the statement is inadmissible hearsay even if the memorandum is a business record. The business-records exception does not cover statements by outsiders to the business who have no business duty to report accurately.

#### Hearsay Exceptions Most Relevant to Financial Evidence

| Rule | Exception | Applicability | Notes |
| --- | --- | --- | --- |
| **803(1)** | Present sense impression | Statement describing an event while or immediately after perceiving it | Contemporaneous emails or chats |
| **803(3)** | Then-existing state of mind | Statement of intent, motive, plan, or emotional condition | Messages about intended plans, but not statements of memory to prove past facts |
| **803(5)** | Recorded recollection | Memorandum on a matter the witness once knew but cannot now recall well enough to testify | Read into evidence, but not received as an exhibit unless offered by the adverse party |
| **803(6)** | Records of a regularly conducted activity | Business records, as described below | Primary exception for ledgers, invoices, and bank records |
| **803(7)** | Absence of a record of a regularly conducted activity | Proves non-occurrence or non-existence where such a record would ordinarily be kept | Absence of a receiving report or invoice entry |
| **803(8)** | Public records | Records of public offices setting out the office's activities, matters observed under legal duty, or (in civil cases and against the government in criminal cases) factual findings from legally authorized investigations | Government audit reports and agency filings; in criminal cases, the limits protect the accused |
| **803(10)** | Absence of a public record | Certification that a diligent search failed to disclose a public record | Absence of a filing or registration |
| **803(16)** | Ancient documents | Statements in a document at least 20 years old whose authenticity is established | Historic ledgers; amended in 2019 to apply to documents prepared before January 1, 1998 |
| **803(17)** | Market reports and similar commercial publications | Lists, directories, or compilations generally relied on by the public or by persons in particular occupations | Price lists, market quotations, directories |
| **803(18)** | Statements in learned treatises, periodicals, or pamphlets | Used in examining or cross-examining experts | Accounting and valuation texts used in expert examination |
| **804(b)(1)** | Former testimony (declarant unavailable) | Prior testimony subject to cross-examination | Prior deposition of unavailable witness |
| **804(b)(3)** | Statement against interest (declarant unavailable) | Statement so contrary to declarant's interests that a reasonable person would not have made it unless true | Accounting entries or admissions against financial interest |
| **807** | Residual exception | Statement has sufficient guarantees of trustworthiness, is more probative than other reasonably available evidence, and notice is given | Rarely used, with reasonable written notice required |

Availability concepts in Rule 804(a) include privilege, refusal to testify despite a court order, lack of memory, death or illness, and absence despite reasonable procurement efforts.

#### Confrontation Clause Overlay in Criminal Cases

In U.S. criminal cases, the Sixth Amendment's Confrontation Clause bars the admission of *testimonial* hearsay unless the declarant is unavailable and the defendant had a prior opportunity for cross-examination (*Crawford v. Washington*). *Melendez-Diaz v. Massachusetts* held that forensic laboratory certificates prepared for litigation are testimonial, and *Bullcoming v. New Mexico* and *Smith v. Arizona* extended related principles to surrogate testimony about reports. Ordinary business records are generally non-testimonial because they are created for administering an entity's affairs and not for establishing facts at trial. Reports prepared by forensic accountants at the request of prosecutors in anticipation of trial are likely to be viewed as testimonial, so the forensic accountant who prepared them may be required to testify.

### Business Records: FRE 803(6)

#### Elements

A record of an act, event, condition, opinion, or diagnosis is admissible if all of the following are shown by the testimony of the custodian or another qualified witness, or by a certification that complies with Rule 902(11) or (12), or by a statute permitting certification:

| Element | Requirement | Foundation evidence |
| --- | --- | --- |
| **(A) Contemporaneity and knowledge** | The record was made at or near the time by, or from information transmitted by, someone with knowledge | Normal procedures for timely entry, source of information |
| **(B) Regularly conducted activity** | The record was kept in the course of a regularly conducted activity of a business, organization, occupation, or calling, whether or not for profit | Description of the business and record-keeping practices |
| **(C) Regular practice** | Making the record was a regular practice of that activity | Policies, routine procedures, volume and consistency of similar records |
| **(D) Foundation** | All conditions shown by the custodian, other qualified witness, or a compliant certification | Testimony or 902(11) or 902(13) certification |
| **(E) Trustworthiness** | The opponent does not show that the source of information or the method or circumstances of preparation indicate a lack of trustworthiness | Absence of litigation motive, controls, audit |

After the 2014 amendment, the burden to show lack of trustworthiness rests on the opponent.

#### The "Business Duty" Requirement

Each person in the chain from the original source to the record-keeper must have been acting in the regular course of business, or the outsider's statement must satisfy a separate exception. A vendor invoice received by a company and filed in its accounts-payable system is a record of the vendor's business. Whether the *recipient's* custodian can authenticate it as the vendor's business record varies. Courts differ on whether the receiving business can lay the foundation for another entity's records. Many courts admit the invoice not for the truth of its contents but as evidence the company received a demand for payment, or admit it as an adopted statement where the company acted on it. Practitioners should seek certifications from the issuing business where the truth of the invoice contents is at issue.

#### Foundation Through Custodian Testimony or Certification

```mermaid
flowchart TD
    A["Identify record and proponent"] --> B["Qualified witness familiar with record-keeping practices"]
    B --> C{"Certification under 902(11) or 902(12) available?"}
    C -- "Yes" --> D["Written certification and reasonable notice to adverse parties"]
    C -- "No" --> E["Live or deposition testimony of custodian or qualified witness"]
    D --> F["Establish 803(6)(A) to (C): timing, regular activity, regular practice"]
    E --> F
    F --> G{"Opponent shows lack of trustworthiness?"}
    G -- "Yes" --> H["Record excluded or limited"]
    G -- "No" --> I["Record admitted. Weight is argued to fact-finder"]
```

#### Key Case Law Themes

| Theme | Principle |
| --- | --- |
| **Qualified witness** | A "qualified witness" need not be the author or the person who created the record. The witness must understand the entity's record-keeping system. |
| **Records created in anticipation of litigation** | Records prepared for litigation lack the trustworthiness that justifies the exception (*Palmer v. Hoffman*). Forensic reports prepared for a case are generally not business records. |
| **Incorporated third-party records** | A business may adopt another entity's records in its own files if it relies on and verifies them in the regular course. Courts differ in their approach. |
| **Opinions and diagnoses** | The rule covers opinions and diagnoses, but not expert opinions prepared for litigation, which must satisfy FRE 702. |
| **Computer-generated records** | Records generated automatically are treated under authentication and non-hearsay principles. Human-entered data comes under 803(6). |

#### Common Accounting Records and Typical Treatment

| Record | Likely route | Foundation focus | Typical vulnerabilities |
| --- | --- | --- | --- |
| **General ledger and subledgers** | 803(6) and 902(13) where system-generated | System operation, posting procedures, reconciliations, close process | Manual journal entries made near period end without support |
| **Journal entries** | 803(6), possibly 801(d)(2) | Preparer, approver, timing, supporting documentation | Back-dated entries and post-close adjustments |
| **Bank statements** | 803(6) with 902(11) certification from bank | Bank custodian certification | Third-party records from non-regular sources |
| **Canceled checks and wire confirmations** | 902(9) commercial paper and 803(6) | Bank stamps, endorsements | Missing back-of-check images |
| **Vendor invoices** | 803(6) from the issuer, or non-hearsay for notice | Source business's record-keeping | Foundation from the recipient only |
| **Contracts** | Non-hearsay (verbal acts), 801(d)(2) | Signatures, authority, authenticity | Unexecuted drafts, authority disputes |
| **Emails** | 801(d)(2) where from a party, 803(6) if business routine | Authorship and context | Casual, ad hoc messages are generally not "regular practice" |
| **Budgets and forecasts** | 803(6) only if regularly prepared, otherwise 803(3) for state of mind | Preparation process | Created for a specific purpose or with a motive |
| **Financial statements** | 803(6) for internal statements, 803(8) for public filings in some contexts | Preparation practices and audit | Differences between draft and final versions |
| **Audit workpapers** | 803(6) in some cases, subject to privilege and work product | Auditor's regular procedures | Not always accessible, and privilege disputes arise |
| **Tax returns** | 801(d)(2) when offered against the filer | Signature, filing evidence | Privacy protections and statutory limits |
| **Regulatory filings** | 803(8) and 902(1) to (4) | Certified copies | Opinions or conclusions of agencies |
| **System audit logs** | Machine output (non-hearsay) with 902(13) | Process and system reliability | Log configuration, retention, and tampering |

#### Absence of Records: FRE 803(7)

The absence of an entry in a regularly kept record is admissible to prove that the matter did not occur or did not exist, if a record was regularly kept for a matter of that kind, unless the opponent shows that the possible source of the information or other circumstances indicate a lack of trustworthiness. Forensic accountants often rely on this principle, for example when testing the absence of receiving reports behind vendor payments.

**Example**

In a vendor diversion matter, the receiving system should contain a record for every delivered shipment. A search of the receiving database shows no receiving record for 41 of 48 invoices. The proponent lays the 803(7) foundation through a witness who explains that every shipment is logged on arrival and that the system is searched by purchase order number.

$$\text{Missing rate}=\frac{41}{48}=85.4\%$$

The statistic supports the inference that deliveries did not occur, subject to evidence that the receiving log was complete and operating during the period.

### Summaries, Best Evidence, and Voluminous Records

#### Best Evidence Rule (FRE 1001 to 1008)

An original writing, recording, or photograph is required to prove its content unless the rules or a statute provide otherwise (FRE 1002).

| Rule | Principle | Financial relevance |
| --- | --- | --- |
| **1001(d)** | An "original" of electronically stored information includes any printout or other output readable by sight if it accurately reflects the information | Database printouts and exports qualify as originals if accurate |
| **1003** | A duplicate is admissible to the same extent as the original unless a genuine question is raised about authenticity or fairness | Scanned copies and copies of statements |
| **1004** | Other evidence of content admissible if the original is lost or destroyed (not in bad faith), cannot be obtained, is in the opponent's possession and not produced after notice, or is not closely related to a controlling issue | Lost ledgers or missing bank records |
| **1005** | Copies of public records | Certified copies |
| **1006** | Summaries, charts, or calculations to prove content of voluminous writings, recordings, or photographs that cannot be conveniently examined in court | Principal vehicle for forensic accounting summaries |
| **1007** | Content may be proved by the opponent's testimony, deposition, or written admission | Admissions of ledger contents |
| **1008** | Court decides preliminary questions, and the jury decides certain factual disputes about the content | Disputes about whether the writing existed or whether a copy is accurate |

#### Rule 1006 Summaries

The proponent may use a summary, chart, or calculation to prove the content of voluminous writings, recordings, or photographs that cannot be conveniently examined in court. The proponent must make the originals or duplicates available for examination or copying, or both, by other parties at a reasonable time and place, and the court may order the proponent to produce them in court. Rule 1006 was amended effective December 1, 2024. The amended rule clarifies that a summary, chart, or calculation is admissible to prove the content of voluminous admissible evidence, regardless of whether the underlying evidence itself has been admitted. It also clarifies that the court may order the proponent to produce them in court. Verify the current text.

| Requirement | Practice |
| --- | --- |
| **Underlying records admissible** | Each record in the summary must itself be admissible (authenticated, non-hearsay or within an exception) |
| **Voluminous and inconvenient** | Show why examination in court would be impractical |
| **Accuracy** | Summary is accurate and non-argumentative. Assumptions and groupings are disclosed |
| **Availability** | Underlying data are made available to the opponent in a reasonable time |
| **Neutral labelling** | Titles and headings avoid advocacy language |
| **Disclosure** | Provide summaries and supporting calculations in advance of trial or under the scheduling order |

#### Rule 1006 Versus Rule 611(a) Demonstratives and Rule 702 Analysis

| Category | Purpose | Evidentiary status |
| --- | --- | --- |
| **Rule 1006 summary** | Proves content of voluminous records | Admissible as substantive evidence |
| **Pedagogical or illustrative aid (Rule 107, effective December 1, 2024)** | Helps the jury understand evidence or argument | Not evidence, though the court may allow use. A party may request that the court treat it appropriately |
| **Expert analysis or model** | Opinion testimony that applies expertise to data | Admissibility governed by Rule 702 |

A summary that adds opinion or analysis beyond arithmetic aggregation may need to be presented through an expert and satisfy Rule 702 instead of Rule 1006.

#### Summary Accuracy Check

The accuracy of a summary can be reconciled to underlying records using:

$$\Delta_{sum}=\left|\sum_{i=1}^{n}x_i-S_{reported}\right|$$

where $x_i$ are the underlying transaction amounts and $S_{reported}$ is the figure on the summary. A non-zero $\Delta_{sum}$ requires an explanation (rounding, exclusions, or error) before the summary is used.

**Example**

A summary exhibit reports total diverted payments of $326,300. Recomputing from the 41 supporting payment records gives $326,300, so $\Delta_{sum}=0$. If recomputation yielded $326,950, $\Delta_{sum}=\$650$ and the summary should be corrected or the difference documented before disclosure.

### Expert Reliance on Evidence

#### FRE 703 and 705

| Rule | Principle |
| --- | --- |
| **703** | An expert may base an opinion on facts or data that the expert has been made aware of or personally observed. If experts in the field would reasonably rely on those kinds of facts or data in forming an opinion, they need not be admissible for the opinion to be admitted. But if the facts or data would otherwise be inadmissible, the proponent may disclose them to the jury only if their probative value in helping the jury evaluate the opinion substantially outweighs their prejudicial effect. |
| **705** | An expert may state an opinion and give the reasons for it without first testifying to the underlying facts or data, but the court may require otherwise. The expert may be required to disclose the underlying facts or data on cross-examination. |
| **702** | Admissibility of expert opinion. Amended effective December 1, 2023 to clarify that the proponent must demonstrate to the court that it is more likely than not that the requirements are met. |
| **704** | Opinion on an ultimate issue is not objectionable on that ground. In a criminal case, an expert must not state an opinion about whether the defendant did or did not have a mental state or condition that constitutes an element of the crime (704(b)). |

Rule 703 does not make inadmissible hearsay a conduit for substantive evidence. Courts, following *Crawford* and its progeny in criminal cases, scrutinize experts who relay testimonial hearsay from others as the basis for their opinions, and some limit the expert's ability to disclose the content of such statements.

| Risk | Mitigation |
| --- | --- |
| **Relying on unverified client spreadsheets** | Verify to source records or disclose the limitation |
| **Relying on interview summaries from counsel** | Identify as counsel-provided assumption. Seek corroboration. |
| **Conduit for hearsay** | Present basis through admissible evidence where possible |
| **Conclusions dependent on excluded records** | Identify alternatives and sensitivity analyses |

### Interaction Among the Rules: An Integrated Example

**Example: Tracing a Diverted Payment**

A forensic accountant intends to prove that a purchasing manager diverted $326,300 to a shell vendor. The proponent plans to offer the following items.

| Item | Relevance | Authentication | Hearsay | Other |
| --- | --- | --- | --- | --- |
| Vendor master file showing the vendor's address matches the manager's relative | Relevant to existence of a fictitious vendor | 902(13) certification from IT custodian, or 901(b)(9) system testimony | Entries by the employee who created the vendor may be 801(d)(2)(D) statements if offered against the company's employee-party, or 803(6) records | Metadata linking creation to the manager's user ID is machine output |
| Bank statements of the shell vendor | Relevant to receipt and onward transfer of funds | 902(11) certification by the bank | 803(6) | Subpoena response and notice under 902(11) required |
| Audit log of invoice approvals | Relevant to who approved | 902(13) certification, 901(b)(9) | Machine output not hearsay | Retention and tamper-resistance may be probed on cross |
| Receiving database search showing no receipt for 41 invoices | Relevant to non-delivery | Custodian testimony or certification | 803(7) absence of record | Foundation that the database was complete |
| Manager's email approving a payment to the vendor | Relevant to knowledge and approval | 901(b)(4) distinctive characteristics, produced from the manager's mailbox | 801(d)(2)(A) statement of opposing party if offered against the manager | Rule 403 only if inflammatory |
| Warehouse supervisor's email to the manager saying "no shipments from this vendor ever arrived" | Relevant to notice | Authentication through the supervisor or distinctive characteristics | Not hearsay if offered for notice. If offered to prove non-delivery, needs an exception (for example, 803(6) if routine reporting) | Limiting instruction may be requested |
| Forensic accountant's summary of 48 payments | Relevant to the amount | Summarizes admitted records | Summary under Rule 1006 | Underlying records must be available |
| Forensic accountant's opinion on the diversion amount | Relevant | Methodology and data foundation | Expert opinion under Rules 702 and 703 | Cannot opine on intent where 704(b) applies |

### Comparative Notes: State Courts and Other Systems

| Jurisdiction | Approach | Practitioner implications |
| --- | --- | --- |
| **U.S. state courts** | Most states have adopted rules modeled on the FRE, with variations. Some states have different business-records foundations or different approaches to expert reliance on hearsay. | Check state evidence rules, especially on certifications and expert reliance |
| **England and Wales (civil)** | The Civil Evidence Act 1995 abolished the exclusionary hearsay rule in civil proceedings. Hearsay is admissible, with notice requirements and weight considerations. | Business records are routinely admissible, with the contest focused on weight |
| **England and Wales (criminal)** | The Criminal Justice Act 2003 provides statutory hearsay gateways, including business documents (section 117) | Foundation requirements and discretion to exclude |
| **Canada** | Principled approach to hearsay (necessity and reliability), with statutory business records provisions (for example, Canada Evidence Act s. 30 and provincial statutes) | Statutory notice and foundation requirements |
| **Australia** | Uniform Evidence Acts include a hearsay rule with exceptions, including business records provisions | Exceptions differ in detail from the U.S. rules |
| **Civil-law systems** | No formal exclusionary hearsay rules. Judges evaluate evidence freely. | Weight and reliability are the focus, and expert reports may be court-appointed |
| **International arbitration** | The IBA Rules on the Taking of Evidence give the tribunal discretion on admissibility and weight, with no strict hearsay exclusion | Tribunals generally admit documents and assess weight |

[Inference] Statements about non-U.S. systems are generalizations. Procedures differ by country and matter type, and local counsel should be consulted.

### Implementation Example: Evidence Foundation Checklist

The following Python sketch illustrates a simple checklist that records, for each exhibit, whether relevance, authentication, hearsay, and Rule 803(6) foundation elements are documented. It is a conceptual illustration and not a legal tool. Actual determinations are made by the court, and results vary with the facts and jurisdiction.

```python
from dataclasses import dataclass, field

BUSINESS_RECORD_ELEMENTS = [
    "made_at_or_near_time_by_person_with_knowledge",
    "kept_in_course_of_regularly_conducted_activity",
    "regular_practice_to_make_record",
    "foundation_by_custodian_or_902_11_13_certification",
    "no_indication_of_untrustworthiness",
]


@dataclass
class Exhibit:
    label: str
    relevance_issue: str = ""
    authentication_route: str = ""
    hearsay_route: str = ""
    machine_generated: bool = False
    business_record_elements: dict = field(default_factory=dict)

    def gaps(self):
        issues = []
        if not self.relevance_issue:
            issues.append("relevance: no disputed fact identified")
        if not self.authentication_route:
            issues.append("authentication: no 901/902 route identified")
        if not self.machine_generated and not self.hearsay_route:
            issues.append("hearsay: no exclusion or exception identified")
        if self.hearsay_route == "803(6)":
            for el in BUSINESS_RECORD_ELEMENTS:
                if not self.business_record_elements.get(el):
                    issues.append(f"803(6): missing {el}")
        return issues


e1 = Exhibit(
    label="Bank statements, shell vendor",
    relevance_issue="receipt and onward transfer of diverted funds",
    authentication_route="902(11) certification and notice",
    hearsay_route="803(6)",
    business_record_elements={
        "made_at_or_near_time_by_person_with_knowledge": True,
        "kept_in_course_of_regularly_conducted_activity": True,
        "regular_practice_to_make_record": True,
        "foundation_by_custodian_or_902_11_13_certification": True,
    },
)

e2 = Exhibit(
    label="Approval audit log",
    relevance_issue="identifies approver",
    authentication_route="902(13) certification",
    machine_generated=True,
)

for e in (e1, e2):
    print(e.label, "->", e.gaps() or "no gaps recorded")
```

**Output**



```
Bank statements, shell vendor -> ['803(6): missing no_indication_of_untrustworthiness']
Approval audit log -> no gaps recorded
```

The first exhibit shows an incomplete trustworthiness check. The second is machine output with a documented authentication route, which the checklist treats as outside the hearsay analysis while still requiring reliability evidence.

### Applied Scenarios

| Scenario | Issues | Recommended handling |
| --- | --- | --- |
| A company offers its own spreadsheet of "estimated losses" prepared after the dispute arose | Business-records exception unlikely (prepared for litigation), possible Rule 1006 or expert presentation | Present through an expert under Rule 702 with the underlying data, or as a Rule 1006 summary if it is only arithmetic aggregation of admissible records |
| A vendor's invoices are in the company's files, and the company's controller testifies | Foundation for vendor's business records, hearsay layers | Obtain a 902(11) certification from the vendor, or offer for a non-hearsay purpose such as notice |
| The defendant's own emails discuss backdating contracts | Authentication and hearsay | Authenticate through production from the defendant's files and distinctive characteristics. Admit as opposing party statements under 801(d)(2)(A). |
| A forensic image of a laptop is offered | Authentication and chain of custody | Provide hash values at acquisition and verification, acquisition logs, and a 902(14) certification with notice |
| An auditor's workpapers are offered to show control weaknesses | Hearsay, privilege, and work product, with possible 803(6) | Establish regular practice of workpaper preparation. Evaluate privilege and access under applicable rules. |
| The opposing expert relies on a client-supplied summary that cannot be verified | Rule 702 and 703 | Challenge sufficiency of data and request production of underlying records. Consider a Rule 702 motion. |
| Prosecutors offer an IRS agent's summary of bank deposits | Confrontation Clause, Rule 1006, Rule 704(b) | Ensure underlying records are available. The agent testifies in person, and the analyst avoids opinions on intent. |
| A text message exchange is offered with a screenshot | Authentication and completeness | Authenticate through a participant or a device extraction. Consider the rule of completeness in FRE 106. |
| A company's ledger shows manual period-end entries without support | Business-records trustworthiness, 803(6)(E) | Opponent may argue lack of trustworthiness. The proponent shows control procedures and reconciliations. |
| Bank records from a foreign branch are needed | Foreign certification under 902(12) and 18 U.S.C. § 3505 in criminal cases | Prepare certification meeting statutory requirements and give notice. Consider local data-protection restrictions. |

### Common Pitfalls

- Assuming that authentication also resolves the hearsay question, or vice versa.
- Treating every record in a company's files as the company's business record, even though the record was created by an outsider.
- Overlooking multiple hearsay layers within a single document (FRE 805).
- Relying on emails as business records when the messages were ad hoc rather than routinely made.
- Offering a litigation-driven spreadsheet as a business record.
- Failing to give reasonable written notice and make records available for inspection when using a 902(11), 902(13), or 902(14) certification.
- Using a Rule 1006 summary that includes argument or analysis beyond aggregation, or without making the underlying records available.
- Not preserving metadata, hash values, and acquisition documentation, which weakens authentication.
- Using an expert as a conduit for inadmissible hearsay, or for testimonial statements in a criminal case.
- Failing to identify counsel-provided assumptions, which makes the basis of opinions unclear.
- Ignoring state-court or foreign-court variations in hearsay and foundation rules.
- Relying on a stale rule text. Several evidence rules, including 107, 702, and 1006, were amended recently.

### Conclusion

Relevance, authentication, hearsay, and business-records rules decide which financial evidence reaches the fact-finder and in what form. Relevance asks whether each analysis connects to a disputed fact, authentication asks whether each item is what it purports to be, and hearsay rules ask whether an out-of-court human statement can be received for its truth. The business-records exception and its certification procedures supply the main route for ledgers, bank records, and system data, while Rule 1006 provides a vehicle for presenting voluminous records in summary form. Forensic accountants strengthen the admissibility of their work by preserving metadata and hash values, documenting chain of custody, obtaining certifications early, verifying client-provided data to source records, separating facts from counsel-provided assumptions, and mapping every exhibit to its evidentiary route. Rules vary by jurisdiction and are amended over time, so practitioners should confirm current text and case law with counsel. This material is educational and is not legal advice.

**Related Topics**

- Expert admissibility under Rule 702, *Daubert*, and *Frye*
- Digital forensics, forensic imaging, and chain of custody
- Summary exhibits, demonstratives, and Rules 1006 and 107
- Confrontation Clause and testimonial forensic reports
- Electronic discovery and production of structured financial data
- Privilege, work product, and *Kovel* arrangements
- Opposing-party statements and co-conspirator statements in financial fraud cases
- Authentication of social media, messaging, and cloud-based evidence
- Foreign records, certifications, and cross-border evidence gathering
- Cross-examination and impeachment of forensic accounting experts