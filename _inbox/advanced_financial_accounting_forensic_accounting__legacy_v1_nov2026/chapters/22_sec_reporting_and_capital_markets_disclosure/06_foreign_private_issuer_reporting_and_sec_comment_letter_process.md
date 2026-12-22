## Foreign Private Issuer Reporting and SEC Comment Letter Process


### Overview

A **foreign private issuer (FPI)** is a non-U.S. company that qualifies for tailored SEC disclosure and reporting accommodations. Those accommodations include annual reporting on **Form 20-F**, current reporting on **Form 6-K**, exemption from U.S. proxy rules and insider short-swing liability, and the ability to use **IFRS as issued by the International Accounting Standards Board (IASB)** without reconciliation to U.S. GAAP.

The **SEC comment letter process** is the principal mechanism by which the SEC's Division of Corporation Finance reviews filings by both domestic and foreign issuers for compliance with disclosure and accounting requirements. For FPIs, comments often combine cross-border issues (home-country GAAP, IFRS statement of compliance, foreign regulatory approvals, PCAOB auditor access) with the same core themes seen in domestic reviews (non-GAAP measures, revenue recognition, segments, impairment, internal control).

**Key Points**

- FPI status is tested annually and determines which forms, financial statement standards, and governance exemptions apply.
- FPI accommodations are a matter of eligibility, not election. An issuer that fails the test must use domestic forms.
- The comment letter process is iterative and written. Staff letters and issuer responses are posted publicly on EDGAR after the review is complete, so the content becomes part of the public record.
- For forensic accountants, FPI filings and comment letters are rich sources of risk indicators: structural complexity, auditor and jurisdictional issues, home-country reporting differences, and the history of staff challenges to the registrant's accounting.

### Foreign Private Issuer Definition

#### Statutory and Rule Basis

The definition appears in Securities Act Rule 405 and Exchange Act Rule 3b-4. A **foreign issuer** is any issuer incorporated or organized under the laws of a non-U.S. jurisdiction, other than a foreign government. A foreign issuer is an FPI unless it meets **both** of the following conditions:

1. **Shareholder test:** more than 50% of its outstanding voting securities are directly or indirectly held of record by residents of the United States; **and**
2. **Business contacts test:** any one of the following applies:
   - the majority of its executive officers or directors are U.S. citizens or residents;
   - more than 50% of its assets are located in the United States; or
   - its business is administered principally in the United States.

An issuer therefore remains an FPI if it passes the shareholder test (50% or less U.S. holders) or, even with more than 50% U.S. holders, it fails all three business contacts criteria.

$$\text{U.S. holder percentage} = \frac{\text{Voting securities held of record by U.S. residents}}{\text{Total outstanding voting securities}}$$

#### Determining Holders of Record

Issuers must "look through" brokers, dealers, banks, and nominees to determine the securities held by U.S. residents, based on reasonable inquiry. Holders of record in the issuer's home country and in the United States are determined by reference to the nominee's reporting of beneficial owners' locations.

#### Test Date and Status Change

- The status test is performed annually as of the last business day of the issuer's most recently completed **second fiscal quarter** (June 30 for a December 31 fiscal year-end issuer).
- An FPI that fails the test must comply with U.S. domestic filer requirements beginning on the **first day of the next fiscal year** (January 1 for a calendar-year issuer).
- An issuer that previously lost status can regain it by passing the test at a later second fiscal quarter-end, and it may then use FPI accommodations from the first day of the following fiscal year.

#### Worked Example: Status Determination

Fictional company Hollander Systems N.V. is incorporated in the Netherlands. At June 30:

| Factor | Observation | Result |
| --- | --- | --- |
| Voting securities held by U.S. residents | 62% (after look-through) | Shareholder test **exceeds** 50% |
| Executive officers and directors | 7 of 9 directors and 4 of 5 executive officers are non-U.S. residents | Not a majority of U.S. persons |
| Assets in the United States | 28% of consolidated assets | Not more than 50% |
| Business administration | Headquartered and managed in the Netherlands | Not administered principally in the U.S. |

Conclusion: although more than 50% of voting securities are held by U.S. residents, **none** of the three business contacts criteria is met, so the issuer remains an FPI.

Alternative scenario: if 3 of the company's 5 executive officers relocated to the United States, a majority of executive officers would be U.S. residents. With 62% U.S. holders, the issuer would fail the FPI test and would be required to use domestic forms (Form 10-K, Form 10-Q, Form 8-K, proxy rules, Section 16) starting the first day of the next fiscal year.

#### Decision Flow

```mermaid
flowchart TD
    A["Is the issuer a foreign government?"] -- Yes --> Z["Not an FPI under Rule 405 and Rule 3b-4; separate foreign government rules apply"]
    A -- No --> B["Determine U.S. holder percentage at end of second fiscal quarter, with look-through to nominees"]
    B --> C{"More than 50% of voting securities held by U.S. residents?"}
    C -- No --> F["Foreign private issuer"]
    C -- Yes --> D{"Majority of executive officers or directors are U.S. citizens or residents?"}
    D -- Yes --> N["Not an FPI: domestic forms from first day of next fiscal year"]
    D -- No --> E{"More than 50% of assets in the U.S.?"}
    E -- Yes --> N
    E -- No --> G{"Business administered principally in the U.S.?"}
    G -- Yes --> N
    G -- No --> F
```

### Regulatory Developments Affecting FPI Status

- In June 2025 the SEC issued a **Concept Release on Foreign Private Issuer Eligibility** seeking comment on whether the definition should change in light of shifts in the FPI population since the last substantive amendments in 1999. Possible approaches discussed include updating eligibility criteria, adding a foreign trading volume requirement, adding an international cooperation arrangement requirement, and incorporating an SEC assessment of foreign regulation.
- The SEC's regulatory agenda has listed "Foreign Private Issuer Eligibility Enhancements" at the proposed-rule stage, with a notice of proposed rulemaking anticipated in the second half of 2026. As of the sources reviewed, no proposed rule had been issued. [Status may have changed; verify before relying on current eligibility criteria.]
- The SEC has also established a Cross-Border Task Force focused on foreign issuers, including trading suspensions of certain Asia-based issuers. Nasdaq has adopted or proposed listing rule changes affecting certain foreign issuers. [Details and status vary; verify.]

Until rules change, status should be assessed under the existing Rule 405 and Rule 3b-4 tests.

### FPI Reporting Framework

#### Domestic Filer vs. FPI Comparison

| Area | Domestic issuer | Foreign private issuer |
| --- | --- | --- |
| Annual report | Form 10-K | Form 20-F (or Form 40-F for eligible Canadian issuers under the Multijurisdictional Disclosure System) |
| Annual report due date | 60, 75, or 90 days after year-end, depending on filer category | Four months after fiscal year-end (Form 20-F) |
| Interim reports | Form 10-Q (quarterly) | No Form 10-Q; interim information furnished on Form 6-K as required by home-country law, exchange rules, or distribution to holders |
| Current reports | Form 8-K with prescribed items and four-business-day deadline | Form 6-K for information made public in the home country, filed with a stock exchange, or distributed to security holders |
| Proxy rules (Exchange Act Section 14) | Apply | Exempt (Rule 3a12-3(b)) |
| Insider reporting and short-swing profit (Section 16) | Apply | Exempt (Rule 3a12-3(b)) |
| Regulation FD | Applies | Excluded, though many FPIs comply voluntarily |
| Executive compensation | Item 402 of Regulation S-K, including pay-versus-performance and say-on-pay | Individual disclosure if required in the home country or otherwise made public. Otherwise aggregate disclosure |
| Financial statement standards | U.S. GAAP | U.S. GAAP, IFRS as issued by the IASB (no reconciliation), or home-country GAAP with reconciliation to U.S. GAAP |
| Registration statements | Forms S-1, S-3, S-4, S-8 | Forms F-1, F-3, F-4, F-6 (ADRs), and others |
| SOX Section 302 and 906 certifications | Apply | Apply to Form 20-F annual reports |
| SOX Section 404 | Management and auditor attestation as applicable | Same requirements for management's report. Auditor attestation applies based on accelerated filer status |

[Differences vary by specific form, issuer category, and exchange listing rules. Verify current form instructions.]

#### Form 20-F Structure

Form 20-F serves as both the Exchange Act registration statement (for registering a class of securities under Section 12) and the annual report.

| Item | Content |
| --- | --- |
| Item 3 | Key information, including risk factors (Item 3.D) |
| Item 4 | Information on the company (history, business overview, organizational structure, property); Item 4A unresolved staff comments for large accelerated and accelerated filers |
| Item 5 | Operating and financial review and prospects (the FPI equivalent of MD&A), including liquidity, trend information, and critical accounting estimates |
| Item 6 | Directors, senior management, employees, compensation, and recovery of erroneously awarded compensation (clawback) |
| Item 7 | Major shareholders and related party transactions |
| Item 8 | Financial information, including legal proceedings and dividend policy |
| Item 9 | Offer and listing details |
| Item 10 | Additional information (articles of association, material contracts, exchange controls, taxation) |
| Item 11 | Quantitative and qualitative disclosures about market risk |
| Item 15 | Controls and procedures |
| Items 16A to 16K | Audit committee financial expert, code of ethics, principal accountant fees, listing standard exemptions, issuer purchases of equity, change in certifying accountant, corporate governance differences, mine safety, foreign jurisdiction inspection disclosures (HFCAA), insider trading policies, and cybersecurity |
| Items 17 and 18 | Financial statements (Item 18 requires full financial statements; Item 17 is a reduced alternative available in limited circumstances) |
| Item 19 | Exhibits |

[Item numbering and the effective dates of newer items, such as Item 16J and Item 16K, depend on the Form 20-F amendments adopted for insider trading policies and cybersecurity. Confirm applicability for the relevant fiscal year.]

#### Form 6-K

Form 6-K is furnished (not filed in most cases) promptly after the information is made public in the home jurisdiction, filed with a foreign or U.S. stock exchange, or distributed to security holders. Typical content includes interim results, press releases, material transactions, changes in management, and notices of shareholder meetings. Because many such disclosures are furnished rather than filed, liability and incorporation by reference consequences can differ from filed documents. Registrants should confirm whether a 6-K is expressly incorporated by reference into registration statements.

Exchange listing standards impose additional interim reporting requirements on listed FPIs. For example, Nasdaq rules require semiannual interim financial statements on Form 6-K for listed FPIs. [Verify the current listing rule text.]

### Financial Statement Requirements for FPIs

#### Accounting Frameworks

| Framework | Reconciliation to U.S. GAAP | Notes |
| --- | --- | --- |
| U.S. GAAP | Not applicable | Same standards as domestic issuers |
| IFRS as issued by the IASB | Not required | An explicit and unreserved statement of compliance with IFRS as issued by the IASB must appear in the notes, and the auditor's report must refer to it |
| IFRS as adopted by the EU or another jurisdiction (with modifications) | Required unless the financial statements also comply with IFRS as issued by the IASB | The explicit statement of compliance determines eligibility |
| Home-country GAAP | Required (Item 17 or Item 18 reconciliation) | Reconciliation covers net income, equity, and other items depending on the item selected |

#### Audit and Age of Financial Statements

- Financial statements must be audited under PCAOB standards by a PCAOB-registered public accounting firm.
- In registration statements, audited financial statements generally may not be older than 15 months at the time of the offering (12 months for an IPO unless a waiver applies), and if the registration statement is dated more than nine months after the fiscal year-end, interim financial statements covering at least six months are required. [Verify the exact aging rules for the specific form.]
- Inline XBRL tagging is required in Form 20-F, using the U.S. GAAP taxonomy or the IFRS taxonomy as applicable.

#### Cross-Border Audit Oversight: HFCAA

The Holding Foreign Companies Accountable Act (HFCAA) requires FPIs that use an auditor the PCAOB cannot inspect or investigate because of a non-U.S. authority's position to make specific disclosures (Form 20-F Item 16I) and, after consecutive non-inspection years, face potential trading prohibitions. Following the Consolidated Appropriations Act of 2023, the consecutive-year threshold was reduced to two years. The PCAOB vacated its prior determinations covering China and Hong Kong in December 2022 after obtaining access. [The determination regime can be reopened; verify current PCAOB determinations.]

### FPI Governance and Listing Considerations

- **Corporate governance exemptions:** NYSE and Nasdaq permit FPIs to follow home-country governance practices in lieu of certain listing standards, but they must disclose significant differences from U.S. domestic listing standards (Form 20-F Item 16G).
- **Audit committee requirements:** Exchange Act Rule 10A-3 provides accommodations for FPIs (for example, non-executive employee representatives and supervisory boards).
- **Clawback:** Exchange Act Rule 10D-1 and the exchange listing standards on recovery of erroneously awarded compensation apply to listed FPIs.
- **Emerging growth company status:** FPIs may qualify as emerging growth companies if annual gross revenues are below the inflation-adjusted threshold (approximately $1.235 billion at the most recent adjustment). EGC status provides additional accommodations, such as reduced financial statement periods in IPOs.
- **Rule 12g3-2(b) exemption:** non-U.S. issuers with no registered securities may be exempt from Exchange Act registration if they publish specified home-country information in English on their website. This is relevant to unsponsored ADR programs.

### The SEC Comment Letter Process

#### Review Program Overview

- The Division of Corporation Finance operates the **Disclosure Review Program**. Review staff are organized by industry and include offices that handle international issuers. [Organizational structure may change.] Section 408 of the Sarbanes-Oxley Act directs the SEC to review the disclosures of each reporting issuer at least once every three years, with prioritization based on factors such as restatements, large market capitalization, and volatility.
- The staff consults the **Office of the Chief Accountant (OCA)** on novel or significant accounting and auditing questions, and the **Financial Reporting Manual (FRM)** provides staff guidance for domestic filers and, in Topic 6, for foreign private issuers and foreign businesses.
- Filings reviewed include IPO registration statements (always reviewed), other registration statements, annual reports (Form 10-K and Form 20-F), proxy materials for mergers, and Exchange Act registration statements.

#### Review Types

| Type | Scope |
| --- | --- |
| Full review | Complete review of disclosure, including financial statements |
| Financial statement review | Focus on financial statements, auditor's report, and related items |
| Targeted review | Specific items, often to address a particular issue or recent development |
| No review | Filing processed without comments |

#### Lifecycle of a Review

```mermaid
flowchart TD
    A["Issuer files registration statement, annual report, or other filing"] --> B["Staff selects filing for review: full, financial statement, or targeted"]
    B --> C["Staff issues comment letter via EDGAR"]
    C --> D["Issuer prepares response letter and amended filing if needed"]
    D --> E["Issuer submits CORRESP letter and amendment"]
    E --> F{"Staff satisfied?"}
    F -- No --> G["Staff issues follow-up comments"]
    G --> D
    F -- Yes --> H["Staff completes review, may issue no-further-comments letter"]
    H --> I["Comment and response letters released publicly on EDGAR, generally no earlier than 20 business days after completion"]
```

#### Timing Conventions

| Event | Typical timing |
| --- | --- |
| Initial staff comments on a first-time registration statement | Approximately 27 to 30 calendar days after filing |
| Follow-up comments after an amendment | Often within roughly 5 to 14 days |
| Issuer response to a comment letter | Commonly within 10 business days. If more time is needed, the issuer should contact the staff to agree on a response date |
| Public release of staff letters and issuer responses | No earlier than 20 business days after completion of the staff's review |

[Staff timing is a practice rather than a rule and varies with workload and complexity.]

#### Confidential Draft Registration Statements

The staff allows non-public review of draft registration statements (DRS) for IPOs and, under expanded policies, for certain subsequent offerings and Exchange Act registrations. A DRS reviewed non-publicly must be publicly filed at least 15 days before a road show (or, absent a road show, 15 days before the requested effective date). FPIs may also omit financial information they reasonably believe will not be required at the time of the public offering, subject to the staff's policies. [Verify the current staff statements on nonpublic review before relying on them.]

#### Confidential Treatment of Responses

- **Rule 83 (17 CFR 200.83):** an issuer may request confidential treatment of portions of correspondence or supplemental materials. The request must be made when the material is submitted, with the specified legend and a request letter to the SEC's Office of FOIA Services.
- **Rule 12b-4 / Rule 418 supplemental materials:** supplemental information provided to the staff can be returned on request rather than retained, to avoid public release.

Absent such treatment, staff comment letters and company responses are posted on EDGAR in the filing's file number history (form types UPLOAD for staff letters and CORRESP for company responses).

#### Anatomy of a Comment and Response

| Element | Best practice |
| --- | --- |
| Format | Repeat each staff comment in full, followed by the response |
| References | Cite page numbers and sections of the amended filing (a marked copy is typical) |
| Tone | Factual, specific, and non-defensive |
| Support | Provide the accounting basis (ASC or IFRS paragraphs), quantitative analysis, and references to authoritative literature |
| Commitments | Distinguish between revisions made in the amendment and revisions to be made "in future filings" |
| Consistency | Align the response with other disclosures, auditor communications, and the registrant's prior positions |
| Escalation | If the issuer disagrees, request a call with the staff, then escalate to the review office's assistant director or senior leadership, and consult OCA if an accounting interpretation is at issue |

**Example**

Fictional staff comment on a Form 20-F:

> "We note that you present 'Adjusted EBITDA' that excludes recurring customer acquisition costs. Please tell us how you considered Question 100.01 of the Non-GAAP Financial Measures Compliance and Disclosure Interpretations, and revise or remove the adjustment, as appropriate."

Illustrative response structure:

> "The Company has reviewed Question 100.01. Customer acquisition costs are incurred in each reporting period and are part of normal, recurring cash operating expenses of the business. Accordingly, in future filings, and in the Amendment No. 1 to the Form 20-F, the Company has removed this adjustment from Adjusted EBITDA (see page 62). The Company has also updated the reconciliation to reflect the revised measure and has revised the discussion of the measure's usefulness and limitations."

The response acknowledges the interpretation, makes the change in the amendment (not only in future filings), updates the reconciliation, and gives page references.

### Common Comment Themes

| Theme | Typical staff focus | FPI-specific angle |
| --- | --- | --- |
| Non-GAAP measures | Equal or greater prominence of GAAP or IFRS measures, reconciliations, misleading adjustments | Measures labeled "non-IFRS" or "non-GAAP." Prominence in 6-K earnings releases |
| Operating and financial review (Item 5) / MD&A | Reasons for changes, known trends, liquidity and capital resources, critical accounting estimates | Home-country regulatory effects, currency and capital control disclosures |
| Revenue recognition | Principal vs. agent, variable consideration, performance obligations (ASC 606 or IFRS 15) | Multi-jurisdiction contracts and local regulatory accounting |
| Segment reporting | Identification of operating segments, chief operating decision maker, aggregation | IFRS 8 and ASC 280 differences |
| Impairment | Goodwill and long-lived asset assumptions and headroom | IAS 36 vs. ASC 350 and ASC 360 methodology differences |
| IFRS compliance | Explicit and unreserved statement of compliance with IASB IFRS | Use of EU-adopted IFRS without IASB compliance statement |
| Internal control | Management's report on ICFR, material weaknesses, disclosure controls conclusions | Reliance on U.S. GAAP expertise within the group |
| Auditor and PCAOB matters | Auditor's report content, auditor location and inspection status | HFCAA disclosures (Item 16I) |
| Structure and control | Organizational structure, variable interest entity or contractual arrangements, holding company cash flows | Disclosure for issuers with operations in jurisdictions that restrict capital movement or require regulatory approvals |
| Cybersecurity | Item 1C or Item 16K disclosures and incident reporting | Alignment with home-country notification regimes |
| FPI status | Basis for FPI eligibility, consistency of holder data | Impact of ADR programs and nominee holdings on the shareholder test |

[Comment themes are informed by observed staff practice and public comment letters and vary by period and industry.]

### Forensic Accounting Perspective

#### Reading Comment Letters as Evidence

Comment letters are public, dated, and written under pressure from regulators and issuers. They help forensic accountants trace the history of accounting positions and management representations.

| Signal | Why it matters |
| --- | --- |
| Repeated comments on the same issue across years | Persistent weakness in disclosure or accounting policy |
| Staff questions on revenue timing or customer arrangements | Elevated risk of premature or improper recognition |
| Response letters that promise changes only in "future filings" for material issues | Possible reluctance to correct existing disclosure |
| Staff challenges on non-GAAP adjustments, followed by quietly reintroduced measures | Earnings presentation pressure |
| Comments on auditor identity, qualifications, or inspection access | Audit quality and access risk |
| Comments on related parties or complex structures | Possible hidden obligations, round-tripping, or control issues |
| Unresolved staff comments (Form 20-F Item 4A or Form 10-K Item 1B) | Longstanding disagreement with the staff |
| Review followed by restatement or auditor change | Possible validation of the staff's concern |

#### Analytical Procedures

1. **Chronological reconstruction:** build a timeline of comment rounds, response dates, amendments, and subsequent filings to see whether promised changes were made.
2. **Topic coding:** classify comments by subject (revenue, impairment, segments, non-GAAP, control) and compare against peers.
3. **Text comparison:** compare the issuer's response letters with the actual disclosure in later filings to test consistency.
4. **Cross-document consistency:** compare statements in response letters with earnings releases, investor presentations, and auditor communications.
5. **Behavioral signals:** note response latency, number of rounds, and the use of confidential treatment requests.
6. **FPI-specific tests:** reconcile IFRS or home-country GAAP statements to local statutory accounts; test related party networks; confirm the existence of cash and customers in jurisdictions with limited transparency; and review Form 16F auditor changes and Form NT 20-F late filing notices.

#### FPI-Specific Fraud and Misstatement Risk Indicators

- Complex ownership structures, offshore holding companies, and contractual control arrangements.
- Sole-practitioner or small audit firms with limited PCAOB inspection history, or auditors located in jurisdictions with limited inspection access.
- Significant related party revenue, loans, or prepayments.
- Late or repeated extensions of Form 20-F filing deadlines.
- Dependence on a small number of distribution channels, customers, or bank relationships that cannot be independently confirmed.
- Differences between home-country regulatory filings and SEC filings for the same period.
- Frequent changes in IFRS elections, accounting estimates, or group reporting structure.

### Preparing for and Managing a Review

**Before the filing**

1. Confirm FPI status and document the holder-of-record analysis, including look-through procedures.
2. Perform a pre-filing review against Form 20-F or registration statement instructions and recent comment letters to peers.
3. Prepare an issues list for areas of judgment (segments, non-IFRS measures, impairment, revenue).
4. Confirm the IASB IFRS compliance statement and the auditor's report language.

**During the review**

1. Assign a response team that includes finance, legal, and the audit firm. Establish a single point of contact with the staff.
2. Calendar response deadlines and agree on extensions early.
3. Maintain consistent positions across response letters, amendments, and other communications.
4. Where a comment is unclear, request a call with the staff.
5. Evaluate whether an issue warrants consultation with OCA, particularly for novel accounting questions.
6. Consider whether the response may constitute a correction of an error that affects previously issued financial statements and whether SAB 99 materiality analysis, restatement evaluation, or Form 6-K disclosure is needed.

**After the review**

1. Confirm completion of the review and compile commitments to revise "in future filings."
2. Track those commitments in a disclosure calendar for the next filing cycle.
3. Anticipate public release of correspondence and review it for confidential information requiring Rule 83 treatment.

### Common Pitfalls

1. Failing to re-test FPI status annually and missing the transition date to domestic forms.
2. Treating Form 6-K as optional or informal, even though it is the primary channel for interim and event disclosure.
3. Omitting an explicit and unreserved IASB IFRS statement, or relying on EU-adopted IFRS without confirming IASB compliance.
4. Giving only "future filings" commitments when the staff's concern relates to a misleading current disclosure.
5. Responding with legal argument alone when the staff asks for the accounting analysis and supporting quantification.
6. Allowing earnings releases and investor presentations to use measures that the staff has challenged in comment letters.
7. Underestimating the public nature of comment letters, which can be read by plaintiffs' counsel, short sellers, and competitors.
8. Neglecting HFCAA-related disclosures and auditor access considerations in affected jurisdictions.

**Conclusion**

Foreign private issuer reporting combines accommodations (Form 20-F, Form 6-K, IFRS without reconciliation, proxy and Section 16 exemptions) with conditions (annual status testing, PCAOB-audited financial statements, and continuing exposure to the antifraud provisions and SEC review). The SEC comment letter process is the iterative, public mechanism through which the staff tests whether disclosures and accounting meet the standards. Practitioners should treat both as ongoing compliance processes. Forensic accountants should use FPI filings and comment correspondence as evidence of the registrant's accounting judgments, control environment, and responsiveness to regulatory scrutiny. FPI eligibility rules may change if the SEC proceeds from its 2025 concept release to a formal proposal. [Verify current rules and proposals.]

[Regulatory references, thresholds, deadlines, and staff practices reflect the author's understanding as of the preparation date and may change through rulemaking, staff guidance, or exchange listing rule amendments. Verify against current SEC rules, form instructions, and staff guidance before relying on them for a specific filing.]

**Related Topics**

- Form 20-F Item-by-Item Preparation and Review
- IFRS to U.S. GAAP Reconciliation Mechanics
- Multijurisdictional Disclosure System (Form 40-F)
- Holding Foreign Companies Accountable Act and PCAOB Inspection Access
- American Depositary Receipts and Form F-6
- Non-GAAP Measures and the Non-GAAP C&DIs
- Confidential Treatment Requests under Rule 83
- Restatements, Error Corrections, and SAB 99 Materiality Analysis
- Statistical and Textual Analysis of SEC Comment Letters in Forensic Reviews
- Cross-Border Enforcement and Trading Suspension Authority