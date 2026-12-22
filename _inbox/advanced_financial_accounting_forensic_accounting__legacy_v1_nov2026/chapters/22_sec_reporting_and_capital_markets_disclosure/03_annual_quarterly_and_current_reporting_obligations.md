## Annual, Quarterly, and Current Reporting Obligations


### Scope and Purpose

Once an issuer is subject to Section 13(a) or Section 15(d) of the Securities Exchange Act of 1934, it must keep investors informed on a recurring schedule and when specified events occur. Three reports form the core of that obligation:

- **Form 10-K** is the annual report. It contains audited financial statements and a full business, risk, and MD&A narrative.
- **Form 10-Q** is the quarterly report. It contains reviewed, condensed interim financial statements and updated MD&A.
- **Form 8-K** is the current report. It discloses specified events on a short fuse, generally four business days.

Accountants prepare, review, and certify most of the content, and forensic accountants use the filing record to reconstruct what management reported and when.

This reference covers:

- Who files which form, and how the filer-status categories set deadlines
- Filing mechanics, including EDGAR, signatures, "filed" versus "furnished" information, and Inline XBRL
- Item-by-item content of Forms 10-K, 10-Q, and 8-K, with accounting significance
- Deadline computation, late-filing notices, and the consequences of delinquency
- Disclosure controls, Sarbanes-Oxley certifications, and internal control reporting
- Restatements and the Item 4.02 non-reliance process
- Pending SEC proposals, including optional semiannual reporting and filer-status simplification
- Forensic techniques that exploit the structure of the periodic reporting record

> Form items, thresholds, deadlines, and proposals change through rulemaking, litigation, and staff guidance. The descriptions below reflect general understanding at the time of writing. Confirm against the current rule and form text before relying on them. This material is educational and is not legal advice.

### Framework Overview

| Report | Legal basis (general) | Frequency | Financial statements | Auditor involvement |
| --- | --- | --- | --- | --- |
| Form 10-K | Exchange Act Section 13(a) or 15(d); Rules 13a-1, 15d-1 | Annual | Audited | Full audit under PCAOB standards; internal control attestation for accelerated and large accelerated filers; critical audit matters for most audits |
| Form 10-Q | Rules 13a-13, 15d-13 | First three fiscal quarters | Unaudited, condensed permitted | Review under PCAOB AS 4105 required before filing (Regulation S-X Rule 10-01(d)) |
| Form 8-K | Rules 13a-11, 15d-11 | Event-driven | Varies by item | None for most items; audited statements for significant acquisitions |
| Form 12b-25 (NT 10-K, NT 10-Q) | Rule 12b-25 | As needed | None | None |
| Form 10-K/A, 10-Q/A, 8-K/A | Rule 12b-15 | As needed | Complete amended items | Updated opinion if financial statements change |
| Form 10-KT, 10-QT | Rules 13a-10, 15d-10 | After a change in fiscal year | Transition period | Varies |
| Foreign private issuers: Forms 20-F, 40-F, 6-K | Rules 13a-16, 15d-16 | Annual, event-driven | Audited annual | Full audit |

**Refresher: Section 13(a) versus Section 15(d).** A class of securities registered under Section 12 (by exchange listing or by meeting holder and asset thresholds) triggers Section 13(a) reporting. An effective Securities Act registration statement triggers Section 15(d) reporting, which may be suspended when holders of record fall below a threshold at the start of a fiscal year. In practice the forms, content, and deadlines are the same.

**Refresher: filer status.** Filer status is determined from **public float**, which is the market value of voting and non-voting common equity held by non-affiliates, measured on the last business day of the most recently completed second fiscal quarter:

$$\text{Public float} = \text{Shares held by non-affiliates} \times \text{Market price per share}$$

| Category | Public float | Other conditions | Form 10-K due | Form 10-Q due | Auditor attestation on ICFR |
| --- | --- | --- | --- | --- | --- |
| Large accelerated filer | $700 million or more | Reporting at least 12 months; at least one annual report filed | 60 days | 40 days | Required |
| Accelerated filer | $75 million to under $700 million | Same, and not eligible under the smaller reporting company revenue test (annual revenues under $100 million) | 75 days | 40 days | Required |
| Non-accelerated filer | Under $75 million, or smaller reporting company meeting the revenue test | None | 90 days | 45 days | Not required |

A **smaller reporting company (SRC)** has public float under $250 million, or annual revenues under $100 million and public float under $700 million (or zero float). SRCs may use scaled disclosure. An **emerging growth company (EGC)** has annual gross revenues below an inflation-adjusted ceiling ($1.235 billion at its most recent adjustment) and is subject to loss-of-status triggers. EGCs are exempt from the auditor ICFR attestation and have scaled executive compensation disclosure.

### Filing Mechanics

| Topic | Requirement or practice |
| --- | --- |
| EDGAR | Electronic filing is mandatory (Regulation S-T). Filers use individual account credentials under the EDGAR Next access framework; confirm current enrollment and delegation requirements |
| Signatures | A Form 10-K must be signed by the registrant, its principal executive officer, principal financial officer, controller or principal accounting officer, and at least a majority of the board. Form 10-Q and Form 8-K are signed by the registrant through a duly authorized officer |
| Rule 12b-20 | A report must include, besides the specifically required information, any further material information needed to make the required statements not misleading |
| Cover page | Identifies the registrant, filer status, securities registered under Section 12(b) and 12(g), shell company status, aggregate market value held by non-affiliates (annual report), shares outstanding at the latest practicable date, documents incorporated by reference, and checkboxes related to restatements and compensation recovery analysis |
| Inline XBRL | Cover page information and financial statements, including footnotes, are tagged in Inline XBRL (Item 601(b)(101) exhibits) |
| Exhibits | Item 601 of Regulation S-K governs exhibit lists, including material contracts, subsidiaries, auditor consent, certifications (Exhibits 31 and 32), compensation recovery policy (Exhibit 97), and insider trading policy (Exhibit 19) where applicable |
| Incorporation by reference | Permitted within limits (Rule 12b-23), for example Part III of the 10-K from a proxy statement filed within 120 days after fiscal year end |
| "Filed" versus "furnished" | Information in a report is generally "filed" and subject to Section 18 liability and automatic incorporation into registration statements. Items furnished under Form 8-K Items 2.02 and 7.01, and Part I of Form 10-Q for Section 18 purposes, follow special rules |

### Annual Report on Form 10-K

#### Structure and Accounting Significance

| Part and item | Content | Accounting and forensic significance |
| --- | --- | --- |
| Part I, Item 1 | Business | Revenue model, segments, customers, competition, regulation, human capital |
| Item 1A | Risk factors (Item 105) | Narrative to compare with accounting estimates and contingencies |
| Item 1B | Unresolved staff comments | Applies to accelerated filers, large accelerated filers, and well-known seasoned issuers; discloses material unresolved SEC comment letter issues |
| Item 1C | Cybersecurity risk management, strategy, and governance (Item 106) | Board oversight and management role |
| Item 2 | Properties | Impairment indicators; leases |
| Item 3 | Legal proceedings | Loss contingency assessment (ASC 450) compared with disclosure; environmental proceedings with governmental parties above a threshold (generally $300,000 unless a higher disclosed threshold is elected) |
| Item 4 | Mine safety disclosures | Applies to operators of mines |
| Part II, Item 5 | Market for common equity, holders of record, dividends, issuer repurchases, unregistered sales | Capital return and equity compensation context |
| Item 6 | Reserved | Selected financial data was eliminated in 2021 |
| Item 7 | MD&A (Item 303) | Results, liquidity, capital resources, material cash requirements, known trends, and critical accounting estimates |
| Item 7A | Quantitative and qualitative disclosures about market risk (Item 305) | Interest, currency, commodity exposure |
| Item 8 | Financial statements and supplementary data | Audited statements, notes, and the auditor's report |
| Item 9 | Changes in and disagreements with accountants (Item 304) | Signals auditor disputes |
| Item 9A | Controls and procedures: disclosure controls (Item 307), management's ICFR report and auditor attestation (Item 308) | Material weaknesses and remediation |
| Item 9B | Other information, including quarterly disclosure of Rule 10b5-1 trading arrangements adopted or terminated by directors and officers (Item 408(a)) | Insider trading arrangement timing |
| Item 9C | Disclosure regarding foreign jurisdictions that prevent inspections | Applies to certain foreign-located auditors |
| Part III, Items 10 to 14 | Directors, executive officers, governance (Items 401, 405, 406, 407); executive compensation (Item 402); ownership (Item 403) and equity compensation plans (Item 201(d)); relationships and related transactions (Item 404); principal accountant fees and services | Related party transactions and auditor independence |
| Part IV, Item 15 | Exhibits and financial statement schedules (for example Regulation S-X Schedule II, valuation and qualifying accounts) | Contracts, consents, certifications |
| Item 16 | Form 10-K summary (optional) | Cross-reference summary |

#### Financial Statement Requirements (Regulation S-X)

| Statement | Non-SRC | SRC (Article 8) |
| --- | --- | --- |
| Balance sheets | Two year-ends | Two year-ends |
| Income and comprehensive income | Three years | Two years |
| Cash flows | Three years | Two years |
| Changes in stockholders' equity | Three years | Two years |
| Supplementary quarterly data (Item 302(a)) | Required only when there are material retrospective changes in quarterly results | Not required |

The audit must be performed by an independent registered public accounting firm under PCAOB standards. For large accelerated and accelerated filers, the auditor also audits ICFR (PCAOB AS 2201). The auditor's report includes a basis for opinion section and **critical audit matters (CAMs)**, which are matters communicated to the audit committee that relate to material accounts or disclosures and involve especially challenging, subjective, or complex judgment. EGCs are exempt from CAM requirements.

Management also evaluates whether substantial doubt exists about the entity's ability to continue as a going concern within one year after the financial statements are issued (ASC 205-40), and evaluates subsequent events through the issuance date (ASC 855, where SEC filers are not required to disclose the date through which events were evaluated).

#### MD&A Requirements (Item 303)

| Element | Expectation |
| --- | --- |
| Results of operations | Discussion of material changes in line items, including causes (volume, price, mix, acquisitions), and unusual or infrequent events |
| Liquidity and capital resources | Short-term (next 12 months) and long-term material cash requirements, sources, and known trends and uncertainties |
| Critical accounting estimates | Estimates involving significant judgment, why they are uncertain, and how sensitive results are to changes (without repeating the accounting policy note) |
| Known trends, events, and uncertainties | Those reasonably likely to affect revenue, income, liquidity, or capital resources |
| Non-GAAP measures | If used, Item 10(e) of Regulation S-K requires reconciliation to the most directly comparable GAAP measure and equal or greater prominence for that GAAP measure |
| Key performance indicators | SEC guidance expects clear definitions, calculation methods, and consistency across periods |

#### Part III Timing and Annual Report to Shareholders

Part III information may be incorporated by reference from a definitive proxy statement filed within 120 days after fiscal year end. If the proxy statement will not be filed by then, the registrant must file Part III information in a Form 10-K/A within that 120-day period. Separately, Rule 14a-3 requires an annual report to security holders to accompany or precede a proxy statement for an annual meeting with director elections. That report is not "filed" except to the extent incorporated by reference.

### Quarterly Report on Form 10-Q

#### Structure

| Part and item | Content |
| --- | --- |
| Part I, Item 1 | Condensed consolidated financial statements: balance sheet as of the end of the latest quarter and the preceding fiscal year-end; income statement and comprehensive income for the quarter and year to date with comparable prior periods; cash flows year to date; changes in equity for the current quarter and year to date and the comparable prior periods |
| Part I, Item 2 | MD&A (Item 303(c)): material changes in financial condition and results compared with the prior period, known trends, and updates to critical accounting estimates as needed |
| Part I, Item 3 | Quantitative and qualitative disclosures about market risk |
| Part I, Item 4 | Controls and procedures: conclusion on disclosure controls and any change in ICFR during the quarter that materially affected or is reasonably likely to materially affect ICFR |
| Part II, Item 1 | Legal proceedings |
| Item 1A | Risk factors: material changes from the prior 10-K |
| Item 2 | Unregistered sales of equity securities, use of proceeds, and issuer repurchases of equity securities |
| Item 3 | Defaults upon senior securities |
| Item 4 | Mine safety disclosures |
| Item 5 | Other information, including Rule 10b5-1 trading arrangements adopted or terminated by directors and officers during the quarter (Item 408(a)) |
| Item 6 | Exhibits, including certifications |

#### Interim Financial Statements (Regulation S-X Article 10)

Interim statements may be condensed and need not repeat all annual footnotes, but they must include disclosures sufficient to keep the statements from being misleading, and they must disclose material events, including subsequent events, acquisitions and dispositions, changes in accounting principles or estimates, and significant contingencies. Results for the interim period do not necessarily indicate full-year results, particularly for seasonal businesses. Under ASC 270, interim periods are generally treated as an integral part of the annual period, and income tax expense is generally recognized using an estimated annual effective tax rate.

#### Review Requirement

Before filing, the independent accountant must review interim financial statements under PCAOB AS 4105 (Regulation S-X Rule 10-01(d)). A review consists mainly of inquiry and analytical procedures and provides limited assurance, not an opinion. If the independent accountant's review report is included in a filing, Securities Act Rule 436(c) provides that it is not treated as a report or part of a registration statement prepared or certified by an expert, so the Section 11 expert liability does not attach to it.

#### Ten-K versus Ten-Q Comparison

| Feature | Form 10-K | Form 10-Q |
| --- | --- | --- |
| Assurance | Audit, plus ICFR audit for accelerated filers | Review (limited assurance) |
| Footnotes | Complete | Condensed permitted |
| Income statement periods | Three years (two for SRCs) | Current quarter and year to date with comparatives |
| Risk factors | Full discussion | Material changes only |
| Controls | Annual management ICFR report and attestation, plus quarterly changes | Disclosure controls conclusion and changes in ICFR |
| Executive compensation | Included or incorporated from proxy | Not included |
| Fourth quarter | Included in the annual figures; no separate 10-Q | Not applicable |

### Current Reports on Form 8-K

#### General Rules

| Rule | Description |
| --- | --- |
| Timing | Generally four business days after the event occurs (General Instruction B.1), unless an item specifies otherwise |
| Business day | Excludes Saturdays, Sundays, and federal holidays |
| Previously reported information | Not required again if already reported in another filing |
| Voluntary disclosure | Items 7.01 (Regulation FD disclosure) and 8.01 (other events) may be used voluntarily |
| Furnished versus filed | Information under Items 2.02 and 7.01 is furnished, not filed, unless the registrant states otherwise |
| Amendments | Form 8-K/A supplies later-available information (for example, determination of a financial impact) |
| Item 9.01 | Financial statements and exhibits. Acquisition financial statements and pro forma information may be filed by amendment within 71 calendar days after the initial 8-K due date |

**Refresher: Regulation FD.** Regulation FD requires that when an issuer discloses material nonpublic information to specified market professionals or shareholders, it must make public disclosure simultaneously (for intentional disclosure) or promptly (for non-intentional disclosure). Form 8-K Item 7.01 is one common method of public disclosure.

#### Principal Items Relevant to Accounting

| Item | Event | Notes |
| --- | --- | --- |
| 1.01 | Entry into a material definitive agreement not in the ordinary course | Material terms and relationships |
| 1.02 | Termination of a material definitive agreement | Includes reasons and penalties |
| 1.03 | Bankruptcy or receivership | Court and plan details |
| 1.05 | Material cybersecurity incident | Four business days after the registrant determines the incident is material, with a limited delay mechanism for national security or public safety; the determination must be made without unreasonable delay |
| 2.01 | Completion of acquisition or disposition of assets | Triggers Item 9.01 financial statements for significant acquisitions |
| 2.02 | Results of operations and financial condition | Public announcement or release of material nonpublic information about a completed fiscal period; furnished |
| 2.03 | Creation of a direct financial obligation or an off-balance sheet arrangement | Material obligations |
| 2.04 | Triggering events that accelerate or increase a direct financial obligation | Covenant defaults, acceleration |
| 2.05 | Costs associated with exit or disposal activities | When the board or authorized officer commits to a plan and material charges are expected |
| 2.06 | Material impairments | When the board, committee, or authorized officer concludes a material charge is required under GAAP; not required if the conclusion is made in connection with preparing a periodic report that is timely filed and discloses the impairment |
| 3.01 | Notice of delisting or failure to satisfy a continued listing rule | Deficiency notices |
| 3.02 | Unregistered sales of equity securities | Generally 1% of the outstanding class (5% for SRCs) |
| 3.03 | Material modification to rights of security holders | Charter and indenture changes |
| 4.01 | Changes in registrant's certifying accountant | Dismissal, resignation, engagement; disagreements and reportable events |
| 4.02 | Non-reliance on previously issued financial statements | Four business days after the board, committee, or authorized officer concludes (or is advised by the auditor) that previously issued statements should no longer be relied upon |
| 5.02 | Departure or appointment of directors and certain officers, and material compensatory arrangements | Includes principal financial officer and principal accounting officer changes |
| 5.03 | Amendments to articles or bylaws; change in fiscal year | Fiscal year change leads to transition report |
| 5.07 | Submission of matters to a vote of security holders | Four business days after the meeting |
| 7.01 | Regulation FD disclosure | Furnished |
| 8.01 | Other events | Voluntary or filed |
| 9.01 | Financial statements and exhibits | Exhibit index, pro formas |

#### Safe Harbors and Consequences of Late Filing

Rules 13a-11(c) and 15d-11(c) provide that failure to timely file certain items does not violate Rule 10b-5 for that failure alone. Failure to timely file certain items also does not cause loss of Form S-3 eligibility, which otherwise requires timely filing of all Exchange Act reports for the prior 12 months. The listed items generally include 1.01, 1.02, 2.03, 2.04, 2.05, 2.06, 4.02(a), 5.02(e), and 6.03, and Item 1.05 was added with the cybersecurity rules. [Inference] Confirm the current list in the rule and form text. Untimely filing of other items, or of a Form 10-K or 10-Q, can cost the issuer the ability to use short-form registration and well-known seasoned issuer status, and may also trigger Rule 144 current public information problems and exchange listing deficiencies.

#### Earnings Releases: Item 2.02

Item 2.02 of Form 8-K applies to public announcements or releases of material nonpublic information regarding results of operations or financial condition for a completed period, and under the semiannual reporting proposal a company that stops issuing quarterly earnings releases would not trigger Item 2.02 for those quarters. Many issuers furnish the earnings release under Item 2.02 before filing the Form 10-Q. Where the 10-Q later differs from the release because of audit adjustments, subsequent events, or review findings, the difference warrants analysis. [harvard](https://corpgov.law.harvard.edu/2026/05/18/sec-proposes-semiannual-reporting-framework/)

#### Item 4.02 Non-Reliance Process

1. The board, a committee, or an authorized officer concludes that previously issued financial statements should no longer be relied upon (or the auditor advises the company that reliance should stop).
2. The registrant files Form 8-K Item 4.02 within four business days, identifying the affected periods, the facts underlying the conclusion, and the effect, to the extent known.
3. The registrant provides a copy of the disclosure to its auditor and requests a letter on whether the auditor agrees, filing any letter received as an exhibit by amendment.
4. The registrant restates the affected periods by filing an amended report (Form 10-K/A or 10-Q/A) or by including the restated information in a later periodic report.
5. The registrant evaluates compensation recovery obligations and the effect on disclosure controls and ICFR conclusions.

A restatement may be a **"Big R" restatement**, in which the previously issued statements are materially misstated and are reissued, or a **"little r" revision**, in which the error is immaterial to prior periods but would be material if left uncorrected or corrected in the current period. Both can create compensation recovery obligations under the listing standards implementing Rule 10D-1, and both are evaluated under the materiality framework of SEC Staff Accounting Bulletin No. 99, which considers qualitative and quantitative factors.

### Deadlines and Timeliness

If a due date falls on a Saturday, Sunday, or federal holiday, the filing is due on the next business day (Rule 0-3).

**Example** (deadline computation)

```python
from datetime import date, timedelta

# Federal holidays relevant to the example window (2026)
HOLIDAYS = {
    date(2026, 9, 7),    # Labor Day
    date(2026, 10, 12),  # Columbus Day
    date(2026, 11, 11),  # Veterans Day
    date(2026, 11, 26),  # Thanksgiving
    date(2026, 12, 25),  # Christmas
}

def is_business_day(d):
    return d.weekday() < 5 and d not in HOLIDAYS

def next_business_day(d):
    while not is_business_day(d):
        d += timedelta(days=1)
    return d

def calendar_due(start, days):
    # Calendar-day deadline; rolls forward if it lands on a non-business day
    return next_business_day(start + timedelta(days=days))

def business_due(start, n):
    # Business-day deadline (for example Form 8-K)
    d = start
    while n > 0:
        d += timedelta(days=1)
        if is_business_day(d):
            n -= 1
    return d

rows = [
    ("10-K, FYE 2026-06-30, large accelerated (60d)", calendar_due(date(2026, 6, 30), 60)),
    ("10-K, FYE 2026-06-30, accelerated (75d)",       calendar_due(date(2026, 6, 30), 75)),
    ("10-K, FYE 2026-06-30, non-accelerated (90d)",   calendar_due(date(2026, 6, 30), 90)),
    ("10-Q, Q ended 2026-09-30, LAF/AF (40d)",        calendar_due(date(2026, 9, 30), 40)),
    ("10-Q, Q ended 2026-09-30, non-accelerated (45d)", calendar_due(date(2026, 9, 30), 45)),
    ("8-K Item 1.05, materiality determined 2026-12-02", business_due(date(2026, 12, 2), 4)),
    ("8-K Item 4.02, conclusion reached 2026-12-04",  business_due(date(2026, 12, 4), 4)),
    ("8-K Item 5.02, event 2026-12-24 (holiday skipped)", business_due(date(2026, 12, 24), 4)),
]
for label, due in rows:
    print(f"{label:<52} {due.isoformat()} ({due.strftime('%a')})")
```

**Output**

```plaintext
10-K, FYE 2026-06-30, large accelerated (60d)        2026-08-31 (Mon)
10-K, FYE 2026-06-30, accelerated (75d)              2026-09-14 (Mon)
10-K, FYE 2026-06-30, non-accelerated (90d)          2026-09-28 (Mon)
10-Q, Q ended 2026-09-30, LAF/AF (40d)               2026-11-09 (Mon)
10-Q, Q ended 2026-09-30, non-accelerated (45d)      2026-11-16 (Mon)
8-K Item 1.05, materiality determined 2026-12-02     2026-12-08 (Tue)
8-K Item 4.02, conclusion reached 2026-12-04         2026-12-10 (Thu)
8-K Item 5.02, event 2026-12-24 (holiday skipped)    2026-12-31 (Thu)
```

The 60-day date for the June 30 year end falls on Saturday, August 29, and rolls to Monday, August 31. The 75-day date falls on Sunday, September 13, and rolls to Monday, September 14. The 45-day 10-Q date falls on Saturday, November 14, and rolls to Monday, November 16. The December 24 event skips the December 25 holiday. This script is a teaching aid. A production compliance calendar must also handle rule changes and filer status changes.

#### Form 12b-25 (Notification of Late Filing)

| Feature | Description |
| --- | --- |
| Purpose | Notify the SEC that a Form 10-K, 10-Q, or certain other reports cannot be filed on time without unreasonable effort or expense |
| Filing timing | No later than one business day after the due date |
| Extension | Up to 15 calendar days for a Form 10-K and 5 calendar days for a Form 10-Q |
| Effect | If the report is filed within the extension period, it is deemed timely for purposes of Form S-3 eligibility and similar timeliness requirements |
| Content | Reason in reasonable detail, and, for expected significant changes in results, a narrative and quantitative explanation |
| Forensic value | The stated reason, and any later restatement or auditor change, are valuable indicators |

#### Consequences of Delinquency

| Consequence | Description |
| --- | --- |
| Loss of Form S-3 and WKSI status | Generally for 12 months after a late filing (other than the safe-harbored items) |
| Rule 144 | The issuer must be current in its reports for non-affiliate and affiliate resales under the current public information condition |
| Form S-8 | Availability depends on being current in reports |
| Exchange listing | Notices of non-compliance, cure periods, and potential delisting under exchange rules |
| Enforcement | SEC proceedings to revoke registration under Section 12(j) for delinquent filers |
| Contractual | Credit agreement and indenture reporting covenants may be breached |

```mermaid
flowchart TD
    A["Reporting period ends or event occurs"] --> B{"Periodic report or event-driven?"}
    B -- "Event-driven" --> C["Identify 8-K item; start four-business-day clock"]
    B -- "Periodic" --> D["Close books; draft financial statements and MD&A"]
    D --> E["Auditor: annual audit or interim review under AS 4105"]
    E --> F["Disclosure committee review; subcertifications from business leaders"]
    F --> G["Audit committee review"]
    G --> H["CEO and CFO certifications: Sections 302 and 906"]
    C --> I["Draft 8-K; legal and accounting review"]
    H --> J["Inline XBRL tagging and EDGAR filing"]
    I --> J
    J --> K{"Filed by deadline?"}
    K -- Yes --> L["Timely: S-3, Rule 144, and listing status preserved"]
    K -- No --> M["Form 12b-25 within one business day after due date"]
    M --> N{"Filed within 15 days (10-K) or 5 days (10-Q)?"}
    N -- Yes --> L
    N -- No --> O["Delinquent: loss of S-3, listing notices, possible Section 12(j) action"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="820" height="330" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="820" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="410" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Periodic and Current Reporting Calendar, Calendar-Year Filer (svg_diagram)</text>
<rect x="50" y="40" width="60" height="24" fill="#f4f4f4" stroke="#dddddd" />
<rect x="110" y="40" width="60" height="24" fill="#ffffff" stroke="#dddddd" />
<rect x="170" y="40" width="60" height="24" fill="#f4f4f4" stroke="#dddddd" />
<rect x="230" y="40" width="60" height="24" fill="#ffffff" stroke="#dddddd" />
<rect x="290" y="40" width="60" height="24" fill="#f4f4f4" stroke="#dddddd" />
<rect x="350" y="40" width="60" height="24" fill="#ffffff" stroke="#dddddd" />
<rect x="410" y="40" width="60" height="24" fill="#f4f4f4" stroke="#dddddd" />
<rect x="470" y="40" width="60" height="24" fill="#ffffff" stroke="#dddddd" />
<rect x="530" y="40" width="60" height="24" fill="#f4f4f4" stroke="#dddddd" />
<rect x="590" y="40" width="60" height="24" fill="#ffffff" stroke="#dddddd" />
<rect x="650" y="40" width="60" height="24" fill="#f4f4f4" stroke="#dddddd" />
<rect x="710" y="40" width="60" height="24" fill="#ffffff" stroke="#dddddd" />
<text x="80" y="57" text-anchor="middle" font-size="12" fill="#111111">Jan</text>
<text x="140" y="57" text-anchor="middle" font-size="12" fill="#111111">Feb</text>
<text x="200" y="57" text-anchor="middle" font-size="12" fill="#111111">Mar</text>
<text x="260" y="57" text-anchor="middle" font-size="12" fill="#111111">Apr</text>
<text x="320" y="57" text-anchor="middle" font-size="12" fill="#111111">May</text>
<text x="380" y="57" text-anchor="middle" font-size="12" fill="#111111">Jun</text>
<text x="440" y="57" text-anchor="middle" font-size="12" fill="#111111">Jul</text>
<text x="500" y="57" text-anchor="middle" font-size="12" fill="#111111">Aug</text>
<text x="560" y="57" text-anchor="middle" font-size="12" fill="#111111">Sep</text>
<text x="620" y="57" text-anchor="middle" font-size="12" fill="#111111">Oct</text>
<text x="680" y="57" text-anchor="middle" font-size="12" fill="#111111">Nov</text>
<text x="740" y="57" text-anchor="middle" font-size="12" fill="#111111">Dec</text>
<line x1="230" y1="64" x2="230" y2="286" stroke="#999999" stroke-dasharray="4,3" />
<line x1="410" y1="64" x2="410" y2="286" stroke="#999999" stroke-dasharray="4,3" />
<line x1="590" y1="64" x2="590" y2="286" stroke="#999999" stroke-dasharray="4,3" />
<line x1="770" y1="64" x2="770" y2="286" stroke="#999999" stroke-dasharray="4,3" />
<rect x="170" y="84" width="60" height="18" rx="3" fill="#fdecec" stroke="#d62728" />
<text x="240" y="97" font-size="11" fill="#111111">10-K for prior year: due Mar 1 / Mar 16 / Mar 31 (60/75/90 days)</text>
<polygon points="290,113 298,121 290,129 282,121" fill="#2ca02c" />
<text x="305" y="125" font-size="11" fill="#111111">Part III due Apr 30 if the proxy is not filed within 120 days</text>
<rect x="303" y="142" width="22" height="16" rx="3" fill="#eef4fb" stroke="#1f77b4" />
<text x="335" y="154" font-size="11" fill="#111111">Q1 10-Q: May 10 / May 15 (40/45 days)</text>
<rect x="483" y="170" width="22" height="16" rx="3" fill="#eef4fb" stroke="#1f77b4" />
<text x="515" y="182" font-size="11" fill="#111111">Q2 10-Q: Aug 9 / Aug 14</text>
<rect x="663" y="198" width="22" height="16" rx="3" fill="#eef4fb" stroke="#1f77b4" />
<text x="655" y="210" text-anchor="end" font-size="11" fill="#111111">Q3 10-Q: Nov 9 / Nov 14</text>
<rect x="50" y="226" width="720" height="20" rx="3" fill="#fff6e8" stroke="#ff7f0e" />
<text x="410" y="240" text-anchor="middle" font-size="11" fill="#111111">Form 8-K: event-driven, generally four business days after the event</text>
<circle cx="140" cy="262" r="6" fill="#9467bd" />
<circle cx="300" cy="262" r="6" fill="#9467bd" />
<circle cx="480" cy="262" r="6" fill="#9467bd" />
<circle cx="660" cy="262" r="6" fill="#9467bd" />
<text x="410" y="280" text-anchor="middle" font-size="11" fill="#111111">Earnings releases (Form 8-K Item 2.02), typically before the periodic report</text>
<text x="410" y="304" text-anchor="middle" font-size="11" fill="#333333">Illustrative for a calendar-year large accelerated filer. Dashed lines mark quarter ends.</text>
<text x="410" y="320" text-anchor="middle" font-size="11" fill="#333333">Due dates move to the next business day when they fall on weekends or federal holidays.</text>
</svg>

### Disclosure Controls, Certifications, and Internal Control

| Element | Requirement |
| --- | --- |
| Disclosure controls and procedures (Rule 13a-15(e)) | Controls designed to ensure that information required in Exchange Act reports is recorded, processed, summarized, and reported within the SEC's time periods, and accumulated and communicated to management, including the CEO and CFO, to allow timely decisions about required disclosure |
| Evaluation | Management, with CEO and CFO participation, evaluates effectiveness as of the end of each period covered by a periodic report |
| ICFR (Rule 13a-15(f)) | A process designed to provide reasonable assurance about the reliability of financial reporting and the preparation of external financial statements under GAAP |
| Annual management report (Item 308(a)) | Management states responsibility, the framework used (commonly COSO), its assessment of effectiveness as of year end, and disclosure of any material weaknesses |
| Auditor attestation (Item 308(b)) | Required for accelerated and large accelerated filers (not EGCs) |
| Changes in ICFR (Item 308(c)) | Disclosure each quarter of changes that materially affected, or are reasonably likely to materially affect, ICFR |
| Section 302 certification (Rule 13a-14(a)) | CEO and CFO certify each periodic report: no material misstatement or omission, fair presentation, responsibility for disclosure controls and ICFR, and disclosure to the auditors and audit committee of significant deficiencies, material weaknesses, and fraud involving management or employees with a significant role in ICFR |
| Section 906 certification (18 U.S.C. §1350) | Separate certification furnished with each periodic report that it complies with the Exchange Act and fairly presents, in all material respects, the financial condition and results; false certification carries criminal exposure for knowing and willful violations |

A **material weakness** is a deficiency, or combination of deficiencies, in ICFR such that there is a reasonable possibility that a material misstatement of the annual or interim financial statements will not be prevented or detected on a timely basis.

**Practice.** Many registrants use a **disclosure committee**, quarterly subcertification from business unit and function leaders, and an audit committee review of earnings releases and periodic reports. These practices create a documented record that supports certification and the registrant's good-faith defenses.

### Related Event and Ownership Reports

| Report | Trigger and timing (general) | Relevance |
| --- | --- | --- |
| Form 4 | Insider transactions: two business days | Insider selling around reporting dates |
| Form 3, Form 5 | Initial and annual statements of insider holdings | Equity ownership |
| Schedule 13D, 13G | 5% beneficial ownership; 13D filed within five business days after crossing the threshold; 13G deadlines vary by filer type | Activist and passive holders |
| Form 11-K | Annual report for employee stock purchase, savings, and similar plans | Plan audit |
| Form SD | Specialized disclosures such as conflict minerals | Supply chain |
| Schedule 14A | Proxy statement, including executive compensation, pay versus performance, and say-on-pay | Part III source |
| Form 10-D, 10-K (ABS) | Asset-backed issuers: distribution and annual reports | Structured finance |
| Foreign private issuers: Form 6-K | Furnished promptly after information is made public in the home country, filed with an exchange, or distributed to holders | Event-driven reporting for foreign private issuers |

### Pending Rule Proposals

#### Optional Semiannual Reporting

The semiannual reporting proposal would allow companies currently filing Form 10-Q to file one semiannual report on a new Form 10-S covering six months instead of fiscal quarters, with the same substantive disclosure as Form 10-Q and the same 40 or 45 day deadline after the first semiannual period. The election would be made annually through a Form 10-K cover page checkbox, and the proposal would add definitions of "quarterly filer" and "semiannual filer" to Exchange Act Rule 12b-2 and Securities Act Rule 405. As an illustration from one analysis, an election made on the Form 10-K filed in March 2027 for the year ended December 31, 2026 would lead to one Form 10-S filing in August 2027 for the six months ended June 30, 2027, and the proposal would expressly require auditor review of the interim financial statements in Form 10-S, in parallel with the Rule 10-01(d) review required for Form 10-Q. The proposal would also consolidate Regulation S-X Rule 3-12 on the age of financial statements into Rule 3-01. [SEC Proposes Semiannual Reporting Framework +3](https://corpgov.law.harvard.edu/?p=181060)

The comment period closed on July 6, 2026, and the proposal remained a proposed rule, with the SEC reviewing feedback. The most recent sources reviewed at the time of writing did not show final adoption, so confirm the current status. If adopted in anything like proposed form, the practical effects would include: [bpm](https://www.bpm.com/insights/sec-semiannual-reporting-proposal/)

- A semiannual filer would file one Form 10-S and one Form 10-K per year instead of three Forms 10-Q and one Form 10-K.
- Item 2.02 earnings release obligations would apply only if the company chooses to release quarterly results.
- Debt covenants, exchange listing standards, and investor expectations may still call for quarterly information. Exchange rules and PCAOB standards that refer to quarterly reports would not be amended by the SEC proposal itself.
- Forensic analysts would lose quarterly filed data for companies that elect the option.

#### Filer Status Simplification

On May 19, 2026, the SEC proposed to streamline the five partly overlapping filer statuses into two primary categories, large accelerated filers and non-accelerated filers, while keeping emerging growth company status as a statutory category. The proposal would require at least five years of Exchange Act reporting before a company could become a large accelerated filer, and non-accelerated filers would receive the disclosure scaling currently available to smaller reporting companies and emerging growth companies. The comment period for the reporting framework proposal ran through July 20, 2026. If adopted, the changes would alter deadlines, auditor attestation scope, and scaled disclosure eligibility, so monitor final rule text. [SEC Proposes Reforms To Registered Offerings And Public Company Reporting +2](https://www.mondaq.com/unitedstates/securities/1791250/sec-proposes-reforms-to-registered-offerings-and-public-company-reporting)

#### Other Developments

| Area | General description | Status caution |
| --- | --- | --- |
| Climate-related disclosure | The SEC has taken formal steps to propose rescinding its climate-related disclosure rules in their entirety. | Proposed rescission; confirm current status |
| Cybersecurity | Item 1.05 of Form 8-K and Item 1C of Form 10-K | In effect; confirm current staff interpretations |
| Insider trading arrangements | Item 408 disclosure in Forms 10-K and 10-Q | In effect |
| Compensation recovery | Cover page checkboxes, Exhibit 97 policy, and Rule 10D-1 listing standards | In effect [harvard](https://corpgov.law.harvard.edu/2026/07/16/quarterly-sec-round-up-q2/) |

### Restatements and Corrections

| Concept | Description |
| --- | --- |
| Error correction (ASC 250) | Correct prior-period errors by restating prior-period financial statements |
| "Big R" restatement | Previously issued financial statements materially misstated; reissue and Item 4.02 8-K |
| "Little r" revision | Immaterial to prior periods but correction in the current period would be material; revise prior-period comparatives with disclosure |
| Materiality (SAB 99, SAB 108) | Evaluate quantitative and qualitative factors; consider both rollover and iron curtain effects of uncorrected misstatements |
| Reporting | Item 4.02 8-K, 10-K/A or 10-Q/A, or revision in the next periodic report, plus disclosure of the effect on controls |
| Compensation recovery | No-fault recovery of erroneously awarded incentive compensation for the preceding three completed fiscal years under listing standards implementing Rule 10D-1 |

**Example** (compensation recovery)

- An executive received a bonus of $800,000 based on reported earnings per share of $2.10.
- Restated earnings per share are $1.85, which produces a bonus of $500,000 under the same plan formula.

$$\text{Recoverable amount} = 800{,}000 - 500{,}000 = 300{,}000$$

The issuer must recover $300,000 on a pre-tax basis, subject to narrow impracticability exceptions.

### Forensic Accounting Perspective

The periodic reporting record is layered, with earnings releases, interim reviews, annual audits, event-driven reports, and ownership filings published on different clocks. That structure supports cross-checks that are difficult for management to defeat consistently.

#### Red Flags in the Reporting Record

| Red flag | Why it matters | Test |
| --- | --- | --- |
| Form 12b-25 notices, especially repeated | Late filings often reflect unresolved accounting questions or auditor disagreements | Read the narrative; compare to later restatements or auditor changes |
| Item 4.01 8-K (auditor change) near a year end or restatement | May signal disagreement | Review Exhibit 16 letter and Item 304 disclosure |
| Item 4.02 8-K and subsequent 10-K/A or 10-Q/A | Restatement reveals earlier misstatement | Identify periods, accounts, root causes, and who knew what |
| Item 5.02 8-K for CFO, controller, or chief accounting officer departures | Finance leadership turnover can indicate pressure or disagreement | Compare timing to earnings, audit, and certification |
| Earnings release (Item 2.02) later differing from the 10-Q or 10-K | Late adjustments or incomplete close | Compare figures line by line |
| Material weakness in Item 9A that persists or recurs | Weak control environment | Map weaknesses to accounts and review remediation evidence |
| Unusual fourth quarter results | Year-end adjustments, reserve releases, and "plug" entries often land in the quarter without a separate filed report | Derive implied fourth quarter (below) and test |
| Changes in accounting estimates or policies in the fourth quarter | Earnings smoothing near audit | Review notes and critical accounting estimates |
| Filings made late on Fridays or before holidays with negative content | May reflect attempts to limit attention [Inference; empirical evidence is mixed] | Examine timing patterns across filings |
| Frequent changes in non-GAAP definitions or key metrics | Masks trends | Compare definitions across periods and reconcile to GAAP |
| Repeated SEC comment letters on the same account | Persistent aggressive judgment | Review correspondence on EDGAR |
| Insider sales or new Rule 10b5-1 plans shortly before adverse disclosures | Possible misuse of information | Compare Form 4 and Item 408 disclosures with the event timeline |

#### Implied Fourth Quarter Analysis

No Form 10-Q is filed for the fourth quarter, so the fourth quarter must be derived from annual and year-to-date information:

$$Q_4 = FY - (Q_1 + Q_2 + Q_3)$$

The share of annual revenue or earnings falling in the fourth quarter can be compared with an expected share, such as 25% for a business without seasonality, or the historical seasonal pattern.

**Example**

| Metric | Q1 | Q2 | Q3 | Full year |
| --- | --- | --- | --- | --- |
| Revenue | 100 | 105 | 110 | 520 |
| Net income | 8 | 9 | 9 | 55 |

```python
data = {
    "revenue":    ([100, 105, 110], 520),
    "net_income": ([8, 9, 9], 55),
}

THRESHOLD = 0.325   # illustrative: 1.3 x an expected 25 percent share

for name, (quarters, fy) in data.items():
    q4 = fy - sum(quarters)
    share = q4 / fy
    vs_q3 = q4 / quarters[-1] - 1
    flag = "FLAG" if share > THRESHOLD else "ok"
    print(f"{name:11} Q4={q4:>5} share={share:6.1%} vs Q3={vs_q3:+8.1%} {flag}")
```

**Output**

```plaintext
revenue     Q4=  205 share= 39.4% vs Q3=  +86.4% FLAG
net_income  Q4=   29 share= 52.7% vs Q3= +222.2% FLAG
```

Implied fourth quarter revenue of 205 is 86.4% above the third quarter, and net income of 29 is 52.7% of annual earnings. The threshold is illustrative and must be calibrated to seasonality and industry [Inference]. A legitimate explanation (seasonal peak, large contract, or acquisition) may exist, so any flag requires follow-up with contracts, shipping records, subsequent collections, and audit committee communications.

#### Forensic Procedures Using the Reporting Record

1. **Build a filing timeline.** List every 10-K, 10-Q, 8-K, amendment, and notice of late filing, and compare dates to the deadlines for the registrant's filer status.
2. **Reconcile across versions.** Compare the earnings release, the 10-Q or 10-K, and any later amendment. Differences point to adjustments made after management first communicated results.
3. **Analyze quarter-to-annual patterns.** Compute implied fourth quarters and seasonal shares over several years.
4. **Review Item 9A and auditor reports.** Track material weaknesses, remediation claims, CAMs, and changes in auditors or audit committees.
5. **Read MD&A against the notes.** Confirm that critical accounting estimates, loss contingencies, and revenue recognition disclosures match the amounts reported.
6. **Match insider activity.** Align Form 4 filings and Rule 10b5-1 plan disclosures with periodic report and 8-K dates.
7. **Review comment letter history.** Recurring staff questions on the same account suggest an area of aggressive judgment.
8. **Corroborate externally.** Confirm customers, cash, shipments, and contracts with third-party evidence, because filings reflect management's assertions.

### Common Errors

1. Applying the wrong filer status, or failing to update status after the annual public float determination, which leads to missed deadlines or omitted attestation.
2. Not rolling a due date that falls on a weekend or holiday, or conversely assuming an 8-K deadline rolls in the same way as a calendar-day deadline.
3. Treating Items 2.02 and 7.01 as "filed" when they are furnished, or relying on furnished status without considering Regulation FD and incorporation by reference into registration statements.
4. Omitting the Item 4.02 8-K after concluding that prior financial statements should not be relied upon, or waiting for the restated periodic report.
5. Filing a 10-Q without completing the auditor's interim review.
6. Failing to disclose changes in ICFR for the quarter, or conflating quarterly changes with the annual management report.
7. Overlooking the 120-day deadline for Part III information.
8. Using inconsistent non-GAAP definitions or key metric definitions between the earnings release and the periodic report.
9. Missing Item 408 disclosure of Rule 10b5-1 trading arrangements adopted or terminated in the quarter.
10. Assuming that a timely Form 12b-25 filing alone preserves Form S-3 eligibility without filing the report within the extension period.

**Key Points**

- Section 13(a) and 15(d) issuers file Form 10-K annually, Form 10-Q for the first three quarters, and Form 8-K for specified events. The fourth quarter appears only inside the annual report.
- Filer status, based on public float on the last business day of the second fiscal quarter, sets the Form 10-K deadline (60, 75, or 90 days), the Form 10-Q deadline (40 or 45 days), and whether the auditor attests to ICFR.
- Form 8-K items generally require filing four business days after the event, with special rules for Items 1.05 (materiality determination), 2.02 (furnished earnings releases), 4.02 (non-reliance), and 9.01 (acquisition financials within 71 calendar days).
- Annual statements are audited, and interim statements are reviewed under AS 4105 before filing. Interim statements may be condensed but cannot be misleading.
- CEO and CFO certifications under Sections 302 and 906, disclosure controls, and management's ICFR assessment are required, with quarterly disclosure of changes in ICFR.
- Late filings carry consequences beyond the SEC, including loss of Form S-3 and well-known seasoned issuer status (with narrow safe-harbored 8-K items), Rule 144 and listing issues, and possible registration revocation.
- Restatements can be "Big R" or "little r," and both can trigger Item 4.02, amended filings, and compensation recovery.
- Optional semiannual reporting on a Form 10-S and a two-tier filer status framework were proposed in 2026 and, at the time of writing, had not been confirmed as final.
- For forensic work, the layered reporting record (earnings release, 10-Q, 10-K, 8-K, amendments, Forms 4) supports cross-checks, implied fourth quarter analysis, and timeline reconstruction, but findings require corroboration with source evidence.

**Conclusion**

The three core Exchange Act reports divide the work of continuous disclosure by horizon: the 10-K provides the audited annual picture, the 10-Q provides reviewed interim updates, and the 8-K covers events that cannot wait. Their content, deadlines, assurance levels, and liability treatment differ, and mistakes in classification, timing, or certification have consequences for capital market access as well as enforcement exposure. Accountants must manage the close, the controls, and the disclosure process so that numbers, narrative, and certifications are consistent across all three reports. Forensic accountants use the same structure, comparing releases to filings, quarters to years, and events to insider activity, to test whether the record is coherent.

**Related Topics**

- Regulation S-K: MD&A, risk factors, and executive compensation items
- Regulation S-X Article 10, interim financial statements, and ASC 270
- PCAOB AS 4105 interim reviews and AS 2201 audits of ICFR
- Sarbanes-Oxley Sections 302, 404, and 906 compliance programs
- Regulation FD and earnings release practices
- Non-GAAP measures and key performance indicators
- Restatements, SAB 99, SAB 108, and compensation recovery under Rule 10D-1
- Form 8-K Items 1.05 and 4.02 deep dives
- Section 12(j) proceedings and delinquent filer enforcement
- Proxy statements, Schedule 14A, and Part III disclosure
- SEC comment letter analysis and review processes
- Semiannual reporting and filer-status reform developments