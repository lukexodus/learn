## Accounting and Auditing Enforcement Releases


### Overview and Scope

**Accounting and Auditing Enforcement Releases (AAERs)** are the SEC's designated series for publicizing enforcement actions that involve financial reporting, auditing, and the conduct of accountants and auditors. Each release is also numbered in the underlying SEC release series (litigation release, Exchange Act release, and so on), and the AAER number is added as an overlay. The AAER index is the main public record of U.S. accounting fraud and audit failure enforcement. It serves four groups:

- **Practitioners:** Forensic accountants, auditors, and counsel use it to benchmark fact patterns, remedies, and professional-standard citations.
- **Researchers:** Academics treat AAER-identified cases as a proxy for detected material misstatement.
- **Compliance and audit committees:** They use the releases to calibrate fraud risk assessments and control design.
- **Investigators:** They use prior releases to frame schemes, identify applicable provisions, and estimate remedy exposure.

**Scope note:** The legal references below are U.S.-centric. Statutes, rules, Commission policies, and SEC organizational structure change, so verify current text with counsel. Case descriptions are high-level summaries from public record, with approximate amounts. Verify each against the primary release. Enforcement statistics reflect third-party compilations and vary with how each compiler defines an "action."

---

### Definition, History, and Numbering

#### Origin and Release Series

Before 1982, the SEC published accounting-related policy and enforcement material in a single *Accounting Series Releases* (ASR) series. In 1982 the SEC split the function: policy and interpretive material moved to *Financial Reporting Releases* (FRRs), and enforcement material moved to the sequentially numbered AAER series. [Unverified] Confirm exact dates and the first AAER number against the SEC's historical record.

| Series | Content | Relation to AAERs |
| --- | --- | --- |
| Accounting Series Releases (ASR) | Pre-1982 accounting policy and enforcement | Historical predecessor |
| Financial Reporting Releases (FRR) | Accounting and auditing policy, interpretations | Policy series, not enforcement |
| Staff Accounting Bulletins (SAB) | Staff views on accounting issues (for example, SAB 99 on materiality) | Interpretive, not enforcement |
| Litigation Releases (LR-) | Civil actions filed in federal court and their resolution | Many carry an AAER number |
| Securities Act Releases (33-) | Orders under the Securities Act (for example, Section 8A cease-and-desist orders) | Many carry an AAER number |
| Exchange Act Releases (34-) | Administrative orders (Section 21C orders, Rule 102(e) orders, Section 12(j) orders) | Many carry an AAER number |
| Advisers Act Releases (IA-) | Orders involving investment advisers | Occasionally carry an AAER number |
| PCAOB enforcement orders | PCAOB disciplinary orders against audit firms and associated persons | Separate regulator, not AAERs |

#### Numbering Conventions

- AAERs are numbered sequentially (AAER-####) and reflect the date the SEC designated the release as accounting- or auditing-related.
- A release can carry several numbers at once, such as an Exchange Act release number, an Advisers Act number, and an AAER number. [sec](https://www.sec.gov/enforcement-litigation/accounting-auditing-enforcement-releases?page=17)
- A single release can also carry more than one AAER number. Counting AAER numbers therefore overstates the number of distinct cases (see the dataset section). [sec](https://www.sec.gov/divisions/enforce/friactions?page=19)
- The series has reached the thousands. An SEC listing of earlier releases shows numbers in the 2000s for the mid-2000s, so current numbers are far higher. Check the SEC listing for the latest number. [sec](https://www.sec.gov/divisions/enforce/friactions?page=25)

#### Coverage Caveat

The SEC itself cautions that its AAER listing is not a complete or exhaustive compilation of all financial reporting-related actions. Designation is a staff judgment, so related actions can appear in other release series without an AAER number. [quarles](https://www.quarles.com/newsroom/publications/sec-establishes-new-accounting-fraud-unit-what-public-companies-auditors-and-executives-need-to-know)

#### Where to Find AAERs

- SEC.gov enforcement and litigation section, "Accounting and Auditing Enforcement Releases" listing (sortable by date, with linked orders, complaints, and judgments).
- Individual release documents (PDF or HTML) linked from the listing, plus related complaints and final judgments for litigated matters.
- Third-party aggregators and academic datasets (see the research section). Respect SEC.gov fair-access and rate-limit policies when retrieving documents programmatically.

---

### Legal Framework for Actions Published as AAERs

| Authority | Subject | Typical Use in AAER Matters |
| --- | --- | --- |
| Securities Act § 17(a)(1)–(3) | Fraud in the offer or sale of securities | Misstatements in registration statements and offering documents |
| Exchange Act § 10(b) and Rule 10b-5 | Antifraud | Materially false periodic reports and press releases (scienter required) |
| Exchange Act § 13(a); Rules 12b-20, 13a-1, 13a-11, 13a-13 | Periodic reporting; additional-information requirement | Inaccurate Forms 10-K, 10-Q, 8-K |
| Exchange Act § 13(b)(2)(A) | Books and records | Inaccurate accounting records |
| Exchange Act § 13(b)(2)(B); Rule 13a-15 | Internal accounting controls; disclosure controls and ICFR | Control failures |
| Exchange Act § 13(b)(5); Rules 13b2-1, 13b2-2 | Falsifying records, circumventing controls, misleading auditors | Individual executive liability |
| Rule 13a-14; SOX §§ 302, 906 | Officer certifications | Executive liability for false certifications |
| Regulation S-X Rule 4-01(a)(1) | Financial statements not prepared under GAAP are presumed misleading | Establishes the GAAP violation baseline |
| Exchange Act § 10A | Auditor illegal-acts detection and reporting duties | Audit failures |
| Regulation S-X Rule 2-01 | Auditor independence | Independence violations |
| Regulation S-X Rule 2-02(b) | Audit reports must comply with PCAOB standards | Audit performance charges |
| Regulation S-X Rule 2-06 and 18 U.S.C. § 1520 | Retention of audit workpapers | Documentation violations |
| Exchange Act § 4C and 17 C.F.R. § 201.102(e) (Rule 102(e)) | Authority to censure, suspend, or bar professionals from practicing before the SEC | Auditor and accountant sanctions |
| Securities Act § 8A; Exchange Act §§ 21C, 21B, 21(d) | Cease-and-desist orders, administrative and civil penalties, injunctions and disgorgement | Core remedies |
| SOX § 304 | Reimbursement of executive compensation after misconduct-driven restatement | Executive clawbacks |

**Refresher: Rule 102(e).** Rule 102(e) lets the Commission discipline accountants and attorneys who appear or practice before it. For accountants, the grounds include lacking the requisite qualifications, improper professional conduct, and willful violations of securities laws. Follow-on proceedings are often instituted after an injunction or criminal conviction. [Verify] Confirm the current subsection mapping (for example, (e)(1), (e)(2), (e)(3), and (e)(5) reinstatement) against the Rules of Practice.

**Refresher: Settled orders.** Most AAERs record orders entered on consent. Respondents typically neither admit nor deny the findings, and the findings bind only the respondent for purposes of the proceeding, not other persons.

---

### AAER Lifecycle

```mermaid
flowchart TD
    A["Trigger: restatement, tip, referral, exam, data analytics"] --> B["Investigation: informal inquiry, then formal order"]
    B --> C["Wells notice and submission"]
    C --> D["Commission authorizes action"]
    D --> E["Settled order or civil complaint"]
    E --> F["Staff designates release as accounting/auditing related"]
    F --> G["Release published with AAER number on sec.gov"]
    G --> H["Follow-on: Rule 102(e) proceedings, state boards, PCAOB"]
    G --> I["Downstream use: litigation, D&O underwriting, academic datasets"]
    G --> J["Compliance learning: benchmarks, control redesign"]
    E --> K["Later releases: final judgments, distributions, amended orders"]
    K --> G
```

A single case can generate several AAERs over time: one for the issuer, others for each individual and auditor, plus later releases reporting judgments, penalties paid, or Rule 102(e) outcomes. Case-level analysis requires deduplication.

---

### Anatomy of an AAER

| Component | What It Contains | Forensic Value |
| --- | --- | --- |
| Caption and release numbers | Release series, AAER number, Administrative Proceeding file number, date | Cross-reference to complaint, judgment, related releases |
| Parties and roles | Issuer, executives, auditors, accountants; titles and tenure | Map of knowledge, responsibility, and control |
| Summary | One- or two-paragraph statement of the scheme | Quick screening and classification |
| Respondent background | Business, filings, auditor, audit committee context | Scoping the reporting period and GAAP framework |
| Facts or findings | Accounting treatment, transactions, journal entries, timing, internal communications | Detailed fact pattern and evidence types the SEC relied on |
| Violations | Statutory and rule provisions charged | Standards of liability and mental state |
| Remedial and cooperation notes | Credit given for self-reporting, remediation, cooperation | Benchmark for cooperation outcomes |
| Sanctions and undertakings | Cease-and-desist, penalties, disgorgement, bars, suspensions, consultants, training | Remedy benchmarking |
| Offer of settlement language | Neither-admit-nor-deny, consent to findings | Effect and scope of findings |
| Related documents | Complaint, final judgment, prior orders | Evidence trail and procedural history |

#### Method for Reading an AAER

1. Identify the release numbers, date, and whether the action is administrative or in court.
2. List each respondent and role, and note who is *not* charged.
3. Define the **relevant period** and the specific GAAP or auditing standards at issue (for example, ASC 606 for revenue, PCAOB AS 2301 for the auditor's response to assessed risks).
4. Reconstruct the **mechanism**: which accounts, which transactions, and what override or concealment.
5. Quantify the **misstatement** (amount and percentage of the relevant line items) and note whether materiality was quantitative, qualitative, or both.
6. Map each charged provision to its required mental state (scienter, negligence, or strict liability).
7. Record remedies, cooperation credit, and undertakings.
8. Build the timeline from misstatement to detection to release, noting the lag.
9. Pull the related releases (complaint, judgment, follow-on orders).

---

### Respondents and Action Types

| Respondent Type | Typical Charges | Typical Remedies |
| --- | --- | --- |
| Issuer | § 17(a), § 10(b), § 13(a), § 13(b)(2)(A)–(B) | Cease-and-desist, civil penalty (often tempered by cooperation), undertakings |
| CEO and CFO | Fraud, false certifications (Rule 13a-14), Rule 13b2-1 and 13b2-2, aiding and abetting | Injunction, civil penalty, officer and director bar, SOX § 304 clawback, disgorgement of bonus or stock-sale gains |
| Other officers and accounting staff (controller, VP finance, revenue accountants, CPAs) | Falsifying records, causing violations | Cease-and-desist, penalty, Rule 102(e) suspension |
| Audit committee members, directors | Rarely charged unless complicit or reckless | Occasional officer and director bars |
| Audit firm | Improper professional conduct, quality control, independence | Censure, penalty, undertakings, practice restrictions |
| Audit partner and manager | Improper professional conduct, causing violations | Rule 102(e) suspension (often with right to reapply after a period), penalties |
| Consultants, valuation specialists, outside advisers | Aiding and abetting, causing | Cease-and-desist, penalties |
| Subsidiary or foreign affiliates' staff | Records and controls violations | Varies |

---

### Common Fact Patterns and Themes

[Inference] Across decades of releases, revenue recognition has been the most frequently cited problem area, but frequencies depend on the sample and period, so verify with a current dataset.

#### Financial Reporting Themes

| Theme | Typical Mechanisms | Forensic Indicators |
| --- | --- | --- |
| Premature or fictitious revenue | Bill-and-hold, channel stuffing, side letters, round-trip transactions, shipments on consignment booked as sales, backdated contracts | Receivables growth outpacing revenue, quarter-end spikes, post-period credit memos and returns, customer confirmation exceptions |
| Improper capitalization of expenses | Operating costs booked as fixed assets or intangibles | Asset additions with weak documentation, capital spending out of line with operations, margin improvement without operational explanation |
| Reserve and estimate manipulation ("cookie jar") | Over-reserving in good periods, releasing reserves to hit targets | Reserve rollforwards that reverse near targets, estimate changes clustered around earnings thresholds |
| Business combination and fair value abuses | Aggressive purchase accounting, unsupported valuations | Large day-one goodwill, valuation specialists' assumptions that shift by outcome |
| Misstated cost savings or operating metrics | Overstated efficiencies, supplier rebates, unsupported benefits | Savings claims that are not traceable to actual cost reductions |
| Non-GAAP and KPI misstatement | Misleading adjustments, inconsistent definitions | Reconciliation inconsistencies, definitional drift |
| Related-party and off-balance-sheet structures | Special-purpose entities, undisclosed side agreements | Unusual counterparties, round dollar flows, consolidation judgments |
| Internal control and disclosure control failures | Management override, unsupported journal entries, falsified sub-certifications | Manual top-side entries, entries by senior management, unusual posting times |

#### Audit Themes

| Theme | Failure Mode | Relevant Standards (PCAOB unless noted) |
| --- | --- | --- |
| Insufficient appropriate audit evidence | Reliance on management representations or unsupported confirmations | AS 1105 (audit evidence), AS 2310 (confirmation) |
| Lack of professional skepticism | Failure to challenge red flags or inconsistent evidence | AS 1015 (due professional care) |
| Fraud risk response | Inadequate procedures for presumed revenue fraud risk, no unpredictability, no testing of journal entries | AS 2110, AS 2301, AS 2401 |
| Supervision and review | Weak partner and manager review, engagement quality review failures | AS 1201, AS 1220 |
| Internal control over financial reporting (ICFR) audits | Scoping and testing deficiencies | AS 2201 |
| Independence | Prohibited services, financial or employment relationships, fee arrangements | Regulation S-X Rule 2-01; PCAOB independence rules |
| Audit documentation | Missing, altered, or backdated workpapers | AS 1215; Rule 2-06 |
| Quality control | Systemic firm-level deficiencies | PCAOB quality control standards [Unverified] The PCAOB adopted a new quality control standard (QC 1000) with a delayed effective date, so confirm the current applicable standard |
| Communication with audit committees | Failure to report required matters | AS 1301 |

#### Illustrative Historical Matters (Summaries Only)

| Matter | Pattern | Lesson |
| --- | --- | --- |
| Enron (2001) | Special-purpose entities and undisclosed related-party structures; auditor involvement | Off-balance-sheet structures need substance-over-form scrutiny |
| WorldCom (2002) | Operating line costs capitalized as assets, producing very large overstated earnings (approximately several billion dollars) | Trend analysis of capital spending against operating metrics |
| Sunbeam (late 1990s, SEC action 2001) | Bill-and-hold sales and cookie jar reserves to produce a turnaround image | Revenue pull-forward and reserve reversals |
| Xerox (2002) | Accelerated lease revenue recognition; large penalty on issuer, later action against the auditor | Aggressive judgment applied systematically |
| Luckin Coffee (2020) | Fabricated sales and expenses, with substantial penalty ultimately offset against other restructuring obligations | Cross-checks of reported transactions against independent operating data |
| Kraft Heinz (2021) | Misstated procurement cost savings via supplier arrangements | Savings claims need traceable evidence |

Amounts are approximate and sources vary, so verify against the primary AAER or court records.

---

### Remedies and Sanctions in AAER Orders

**Refresher: Disgorgement and penalties.** *Disgorgement* requires a wrongdoer to give up net profits from the violation (with prejudgment interest). *Civil penalties* are assessed in tiers per violation, with the greater of an inflation-adjusted cap or the defendant's gross gain as the ceiling.

| Remedy | Typical Application in AAERs |
| --- | --- |
| Cease-and-desist order | Near-universal in administrative resolutions with issuers and individuals |
| Civil money penalty | Issuers (considering shareholder harm and cooperation), individuals |
| Disgorgement and prejudgment interest | Individuals who gained bonuses, stock-sale proceeds, or loss avoided; sometimes issuers |
| Officer and director bar | Court-ordered against culpable executives |
| Rule 102(e) censure or suspension | Auditors and accountants; suspensions often carry a right to apply for reinstatement after a stated period |
| Practice restrictions on audit firms | Limits on accepting new issuer clients [Inference: rare and tied to severe or repeated failures] |
| Independent consultant and undertakings | Remediation of controls, accounting function, quality control; training; certifications |
| SOX § 304 reimbursement | CEO and CFO of issuers with misconduct-driven restatements |
| Reduced or no penalty for cooperation | Self-reporting, remediation, cooperation credit |

---

### AAER Series Mapping (Illustration)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-label="AAER overlay on release series (svg_diagram)">
<title>AAER Overlay on Release Series (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">AAER Overlay on Release Series (svg_diagram)</text>
<rect x="20" y="60" width="190" height="44" rx="8" fill="#e8f0fe" stroke="#1a56b0" />
<text x="115" y="87" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Litigation Release (LR-)</text>
<rect x="20" y="120" width="190" height="44" rx="8" fill="#e8f0fe" stroke="#1a56b0" />
<text x="115" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Exchange Act Release (34-)</text>
<rect x="20" y="180" width="190" height="44" rx="8" fill="#e8f0fe" stroke="#1a56b0" />
<text x="115" y="207" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Securities Act Release (33-)</text>
<rect x="20" y="240" width="190" height="44" rx="8" fill="#e8f0fe" stroke="#1a56b0" />
<text x="115" y="267" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Advisers Act and other (IA-)</text>
<rect x="300" y="125" width="170" height="90" rx="8" fill="#fff4e0" stroke="#b06a1a" />
<text x="385" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Staff designation</text>
<text x="385" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">sequential AAER-####</text>
<text x="385" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">accounting or auditing nexus</text>
<rect x="560" y="125" width="180" height="90" rx="8" fill="#e9f7e9" stroke="#2a7a2a" />
<text x="650" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Public AAER index</text>
<text x="650" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">sec.gov listing with</text>
<text x="650" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">linked orders and filings</text>
<line x1="210" y1="82" x2="298" y2="150" stroke="#444444" stroke-width="2" marker-end="url(#aaerArrow)" />
<line x1="210" y1="142" x2="298" y2="162" stroke="#444444" stroke-width="2" marker-end="url(#aaerArrow)" />
<line x1="210" y1="202" x2="298" y2="178" stroke="#444444" stroke-width="2" marker-end="url(#aaerArrow)" />
<line x1="210" y1="262" x2="298" y2="192" stroke="#444444" stroke-width="2" marker-end="url(#aaerArrow)" />
<line x1="470" y1="170" x2="558" y2="170" stroke="#444444" stroke-width="2" marker-end="url(#aaerArrow)" />

<text x="380" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#555555`">The listing is not exhaustive, and one release may carry multiple AAER numbers.</text>

</svg>

---

### Enforcement Trends and Current Developments

[Inference] Enforcement volume and priorities shift with Commission leadership, so the figures below are time-bound snapshots.

- **Sharp decline in 2025.** A Cornerstone Research review found that the SEC initiated only 10 accounting and auditing actions in 2025, a 68% drop from 2024 and about one-fifth of the prior eight-year annual average. Actions were brought against 11 respondents, versus 38 in 2024, and monetary settlements fell to $31 million (13 respondents) from $907 million (54 respondents). Nearly all of the 2025 amount was imposed in the last weeks of the prior chair's tenure in January 2025. [SEC Accounting and Auditing Enforcement Activity—2025 Year in Review +2](https://www.jdsupra.com/legalnews/sec-accounting-and-auditing-enforcement-7089191/)
- **Definitional caution.** Cornerstone's sample covers civil actions and stand-alone administrative proceedings and excludes follow-on proceedings, and for auditors it excludes actions not tied to audit performance or quality control. The 2025 data are also not comparable to earlier editions because no annual enforcement report was released for fiscal year 2025. Counts therefore differ across compilers. [jdsupra](https://www.jdsupra.com/legalnews/sec-accounting-and-auditing-enforcement-7089191/)[jdsupra](https://www.jdsupra.com/legalnews/sec-accounting-and-auditing-enforcement-7089191/)
- **Overall enforcement volume.** For fiscal year 2026 (ended September 30, 2026), the SEC reported 348 enforcement actions, down from 456 in fiscal 2025 and 583 in fiscal 2024. It reported orders for $752 million in disgorgement and prejudgment interest and $343 million in civil penalties. These figures cover all enforcement, not only AAER matters. [natlawreview](https://natlawreview.com/article/fewer-cases-sharper-focus-sec-releases-fiscal-year-2026-enforcement-results)[natlawreview](https://natlawreview.com/article/fewer-cases-sharper-focus-sec-releases-fiscal-year-2026-enforcement-results)
- **New specialized unit.** On August 5, 2026, the SEC announced a Financial Reporting and Accounting Unit within the Division of Enforcement to provide dedicated expertise and capacity for accounting and financial reporting fraud as well as general accounting and auditing misconduct. The unit is led by Timothy Zimmerman, who joined the Division in May 2026, and is staffed with both attorneys and accountants. It consolidates expertise that previously sat across headquarters and regional offices. [SEC Establishes New Accounting Fraud Unit: What Public Companies, Auditors, and Executives Need to Know +2](https://www.quarles.com/newsroom/publications/sec-establishes-new-accounting-fraud-unit-what-public-companies-auditors-and-executives-need-to-know)
- **Historical context.** This is not the first specialized accounting unit: a Financial Reporting and Audit Task Force (the "FRAud Task Force") was created in 2013. Commentators describe the new unit as the first formal specialized unit in the Division's modern unit structure dedicated solely to accounting and financial reporting fraud. [foleyhoag](https://www.foleyhoag.com/news-and-insights/publications/alerts-and-updates/2026/august/sec-establishes-financial-reporting-and-accounting-unit-within-the-division-of-enforcement/)[natlawreview](https://natlawreview.com/article/sec-creates-financial-reporting-and-accounting-unit-enforcement-division?amp)
- **Stated priorities.** Enforcement Director David Woodcock, in May 2026 remarks, listed financial reporting among his top three priorities. Commentators note it is reasonable to expect more accounting investigations, while cautioning that the unit's mandate must be weighed against the Division's broader mission. [clearygottlieb](https://www.clearygottlieb.com/news-and-insights/publication-listing/sec-formalizes-focus-on-accounting-fraud)[natlawreview](https://natlawreview.com/article/secs-mixed-message-cracking-down-auditors-while-easing-disclosure)
- **Recent action example.** In August 2026 the SEC announced charges against a CPA with substantial revenue recognition and financial statement preparation responsibilities in an alleged revenue overstatement scheme. [mondaq](https://www.mondaq.com/unitedstates/accounting-standards/1834502/sec-establishes-new-financial-reporting-and-accounting-unit-in-enforcement-division)
- **Organizational signals.** Reporting indicates the SEC posted supervisory positions in March 2026 for a newly formed SOX group within Enforcement. [Unverified] Confirm the group's current structure and relationship to the new unit. [bracewell](https://www.bracewell.com/resources/the-secs-mixed-message-cracking-down-on-auditors-while-easing-up-on-disclosure/)

[Inference] A resourced specialized unit would be expected to increase the number of AAER-eligible actions over time, but the lag from investigation to release (often several years) means any change would appear in releases after the investigation pipeline matures.

---

### AAERs as Research and Forensic Data

#### Established Studies and Datasets

| Source | Use |
| --- | --- |
| Dechow, Sloan, and Sweeney (1996) | Early large-sample study of firms subject to AAERs, linking earnings manipulation to financing motives and governance weaknesses |
| Beneish (1999) | Detection model built on AAER-identified manipulators (the M-score), using ratio indices that capture receivables, margins, asset quality, accruals, and leverage |
| Dechow, Ge, Larson, and Sloan (2011) | Predicting material misstatements; produced the F-score and a widely used misstatement dataset |
| UC Berkeley (Haas) Center for Financial Reporting and Management AAER dataset | Compiled AAER-based misstatement firm-years used in many accounting studies [Verify] Check current availability and coverage |
| Karpoff, Lee, and Martin (2008) and Karpoff, Koester, Lee, and Martin (2017) | Consequences to firms and managers; analysis of how dataset construction choices change results |
| COSO studies of fraudulent financial reporting (1987–1997 and 1998–2007) | AAER-based profiles of fraud cases, including top executive involvement (approximately 80% to 90% of cases in both studies) and typical company characteristics |

#### Known Biases and Limitations

| Issue | Effect |
| --- | --- |
| Detection and selection bias | AAERs capture only detected and pursued misstatements, so models may learn what the SEC finds rather than what firms do |
| Enforcement priorities and resources | Counts move with Commission leadership and staffing, not only with true fraud rates |
| Multiple releases per case | AAER-level counts overstate cases. Deduplicate by case or respondent-period |
| Detection lag | Often several years from the misstatement period to the release, which truncates recent years in any sample |
| Misstatement period versus release date | Firm-year labels should use the misstatement period, not the release date |
| Settlement bias | Cases that settle yield less public evidence than litigated cases |
| Definitional differences across compilers | Different treatment of follow-on proceedings, auditor-only matters, and non-issuer respondents |
| Coverage gaps | The listing is not exhaustive (see above) |

#### Base Rates and Screening Models

Fraud prediction models face a base-rate problem. The positive predictive value (PPV) of a screen is:

$$PPV = \frac{Sens \cdot p}{Sens \cdot p + (1 - Spec)(1 - p)}$$

where $Sens$ is sensitivity, $Spec$ is specificity, and $p$ is the base rate of AAER-identified misstatement. At low $p$, even a good model produces mostly false positives, which is why screens serve to prioritize review rather than to conclude fraud.

---

### Forensic Accounting Applications

- **Red-flag library building:** Code a set of AAERs by scheme, mechanism, indicators, and detection source, then map each indicator to a testable analytic (for example, DSO trend, journal entry testing, cut-off testing).
- **Benchmarking remedies:** Compare the facts of a client matter to comparable AAERs for charging patterns, penalties, undertakings, and cooperation credit.
- **Audit committee and board risk assessment:** Use releases to illustrate where management override and weak skepticism have produced enforcement.
- **Expert work:** AAER findings are not evidence of the truth of allegations against non-parties (settled findings do not bind others), and experts should rely on underlying records and avoid treating an AAER as proof.
- **Control redesign:** Translate the specific controls cited in AAERs (journal entry review, revenue contract review, reserve governance, certification sub-processes) into control tests.
- **Auditor quality benchmarking:** Compare engagement procedures to the failure modes cited in auditor AAERs (evidence, skepticism, fraud risk response, documentation, independence).

---

### Worked Examples

#### Worked Example 1: Quantifying an AAER-Type Revenue Misstatement

**Facts:** A company reported revenue of $212.0 million and pre-tax income of $24.0 million. An investigation finds $18.4 million of revenue was recognized on bill-and-hold shipments that did not meet recognition criteria. The associated cost of goods sold was $11.0 million. Assume a 25% tax rate and 20 million shares.

| Item | Calculation | Result |
| --- | --- | --- |
| Revenue overstatement vs. reported revenue | $18.4M / $212.0M | 8.7% |
| Restated revenue | $212.0M − $18.4M | $193.6M |
| Revenue overstatement vs. restated revenue | $18.4M / $193.6M | 9.5% |
| Pre-tax income effect | $18.4M − $11.0M | $7.4M |
| Restated pre-tax income | $24.0M − $7.4M | $16.6M |
| Pre-tax income overstatement vs. restated | $7.4M / $16.6M | 44.6% |
| After-tax effect | $7.4M × (1 − 0.25) | $5.55M |
| EPS effect | $5.55M / 20M | about $0.28 per share |

**Conclusion:** A revenue overstatement under 10% produced an income overstatement of about 45%, which is why the SEC's materiality analysis (SAB 99) looks at the effect on income, trends, covenants, and compensation targets as well as the revenue percentage. A 5% quantitative benchmark is an initial screen, not a safe harbor.

#### Worked Example 2: Misstatement-to-Release Timeline

**Facts:** A company overstated results for fiscal years 2019 through 2021 (year-end December 31, 2021). It announced a non-reliance conclusion in March 2022, the SEC opened an investigation in the second half of 2022, a settled order was entered in October 2025, and the SEC designated it an AAER at release.

| Milestone | Date |
| --- | --- |
| End of misstatement period | December 31, 2021 |
| Non-reliance announcement | March 2022 |
| Settled order and AAER | October 2025 |
| Lag from misstatement period end to AAER | about 3.8 years |

**Conclusion:** Researchers who label firm-years by release year will mislabel this case by about four years. Limitations timing for a scienter-based violation (for example, a false Form 10-K filed in March 2022) would extend to about March 2027 for civil penalties and later for equitable remedies and disgorgement, subject to tolling agreements. [Verify] Confirm current limitations provisions.

#### Worked Example 3: Screening Model Base Rate

**Facts:** Suppose the base rate of AAER-identified misstatement is 0.5% of firm-years ($p = 0.005$). A model has 70% sensitivity and 80% specificity.

$$PPV = \frac{0.70 \times 0.005}{0.70 \times 0.005 + 0.20 \times 0.995} = \frac{0.0035}{0.2025} \approx 0.0173$$

**Conclusion:** Only about 1.7% of flagged firm-years would be true positives, so the model is useful for ranking where to look first and not for concluding that misstatement occurred.

---

### Code Example

**Example**

Deduplicating AAER-level records to the case level, computing detection lag, and tagging themes from release text using a simple keyword approach. The records are synthetic and illustrative, and a real study would read an AAER dataset file.

```python
import re
import pandas as pd

records = [
    {"aaer": 3001, "case_id": "C1", "type": "issuer",             "misstmt_end": 2015, "release_year": 2018, "theme": "revenue"},
    {"aaer": 3002, "case_id": "C1", "type": "individual",         "misstmt_end": 2015, "release_year": 2018, "theme": "revenue"},
    {"aaer": 3003, "case_id": "C2", "type": "issuer",             "misstmt_end": 2016, "release_year": 2020, "theme": "reserves"},
    {"aaer": 3004, "case_id": "C3", "type": "auditor",            "misstmt_end": 2017, "release_year": 2021, "theme": "audit quality"},
    {"aaer": 3005, "case_id": "C3", "type": "auditor_individual", "misstmt_end": 2017, "release_year": 2021, "theme": "audit quality"},
    {"aaer": 3006, "case_id": "C4", "type": "issuer",             "misstmt_end": 2019, "release_year": 2022, "theme": "revenue"},
]
df = pd.DataFrame(records)
df["lag_years"] = df["release_year"] - df["misstmt_end"]

cases = (
    df.sort_values("aaer")
      .groupby("case_id")
      .agg(n_releases=("aaer", "count"),
           theme=("theme", "first"),
           lag_years=("lag_years", "max"))
)

print(f"AAER rows: {len(df)} | distinct cases: {len(cases)}")
for case_id, row in cases.iterrows():
    print(f"{case_id}: releases={row.n_releases}, theme={row.theme}, lag={row.lag_years}y")
print(f"Mean lag: {cases['lag_years'].mean():.1f} years | Median lag: {cases['lag_years'].median():.1f} years")

share = cases["theme"].value_counts(normalize=True)
for theme in sorted(share.index):
    print(f"{theme}: {share[theme]:.0%}")

# ---- crude keyword tagging of release text ----
THEMES = {
    "revenue recognition": r"revenue recognition|bill-and-hold|channel stuffing|fictitious (?:sales|revenue)",
    "reserves/estimates":  r"reserve|allowance|cookie jar|estimate",
    "internal controls":   r"internal (?:accounting )?controls?|13\(b\)\(2\)\(B\)",
    "auditor conduct":     r"improper professional conduct|102\(e\)|auditor independence|PCAOB standards",
}

def tag_themes(text):
    return [name for name, pattern in THEMES.items()
            if re.search(pattern, text, flags=re.IGNORECASE)]

sample = ("The order finds that the issuer recognized revenue on bill-and-hold transactions and "
          "failed to maintain internal accounting controls; the CFO is suspended under Rule 102(e).")
print(tag_themes(sample))
```

**Output**

```plaintext
AAER rows: 6 | distinct cases: 4
C1: releases=2, theme=revenue, lag=3y
C2: releases=1, theme=reserves, lag=4y
C3: releases=2, theme=audit quality, lag=4y
C4: releases=1, theme=revenue, lag=3y
Mean lag: 3.5 years | Median lag: 3.5 years
audit quality: 25%
reserves: 25%
revenue: 50%
['revenue recognition', 'internal controls', 'auditor conduct']
```

The keyword tagger is deliberately crude. It tagged "auditor conduct" for a CFO suspension because Rule 102(e) also covers non-auditors, so real classification needs respondent roles and manual review.

---

### Limitations and Practitioner Cautions

- An AAER is a regulator's published account, mostly of settled matters, so its findings are not adjudicated facts as to third parties.
- Statutory references, penalty amounts, and policies change, so check current law before applying any benchmark.
- AAER designation is discretionary and incomplete, so absence of an AAER does not imply absence of an enforcement action or misconduct.
- Enforcement counts reflect resources and priorities, so trend analysis should separate changes in fraud from changes in SEC capacity and policy.
- Behavior of datasets and compiled statistics varies by definition, period, and source, so document your sample construction.

---

**Key Points**

- AAERs are the SEC's numbered overlay identifying enforcement releases that concern financial reporting, auditing, and accountant or auditor conduct. They sit on top of litigation, Securities Act, Exchange Act, and Advisers Act release series, and a release can carry multiple numbers.
- The SEC states the listing is not exhaustive, and one case can generate several AAERs (issuer, individuals, auditors, later judgments and follow-on orders), so case-level deduplication is essential.
- Charges draw on antifraud, reporting, books-and-records, internal control, certification, auditor-misleading, independence, and Rule 102(e) provisions, with mental state varying from scienter to negligence to strict liability.
- Common patterns include premature or fictitious revenue, improper capitalization, reserve manipulation, misstated metrics, control override, and audit failures in evidence, skepticism, fraud-risk response, documentation, and independence.
- Remedies include cease-and-desist orders, penalties, disgorgement, officer and director bars, Rule 102(e) suspensions, clawbacks, and undertakings, with cooperation credit affecting penalties.
- Activity dropped sharply in 2025 by one compiler's count, then the SEC created a dedicated Financial Reporting and Accounting Unit in August 2026. Pipeline lags mean any resulting increase would appear in later releases.
- Research use of AAERs requires care with selection bias, detection lag, definitional differences, and low base rates, and screening models rank risk rather than prove misstatement.

**Related Topics**

- SEC Rule 102(e) proceedings and reinstatement
- PCAOB inspections, standards, and disciplinary orders
- SAB 99 materiality and restatement accounting (ASC 250)
- Revenue recognition fraud under ASC 606
- Beneish M-score and Dechow F-score misstatement models
- COSO fraud studies and the fraud triangle in financial reporting
- Auditor independence and non-audit services
- SOX § 302, § 304, and § 906 and Rule 10D-1 clawbacks
- Internal controls over financial reporting enforcement (Section 13(b)(2)(B))
- Cooperation credit, self-reporting, and the Seaboard factors
- Securities class actions following restatements
- Data analytics and journal entry testing for fraud detection