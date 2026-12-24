## Securities Act and Exchange Act Reporting Regimes


### Scope and Purpose

U.S. federal securities regulation rests on two statutes that impose different disclosure duties:

- The **Securities Act of 1933** governs the *offer and sale* of securities. It requires registration, or a valid exemption, and disclosure at the time of the transaction.
- The **Securities Exchange Act of 1934** governs *trading and ongoing reporting*. It requires registrants to file periodic and event-driven reports, regulates proxy solicitation, insider reporting, and market conduct, and creates the principal antifraud provision, Rule 10b-5.

Financial statements, MD&A, internal control reports, and auditor involvement flow through both regimes. They are also the main evidence in securities fraud and financial reporting enforcement, which is why this topic matters to forensic accountants.

This reference covers:

- The structure and purpose of each regime, and how they interlock
- Registration mechanics, exemptions, and issuer categories
- Periodic and current reporting: Forms 10-K, 10-Q, 8-K, proxy statements, and beneficial ownership reports
- Filer status, deadlines, and the financial statement requirements of Regulation S-X
- Sarbanes-Oxley certifications, internal control reporting, and clawbacks
- Civil liability provisions and damages computations
- Foreign private issuers
- The proposed optional semiannual reporting framework
- Forensic accounting uses of filings, red flags, and enforcement analysis

> Thresholds, deadlines, form items, and rule status change through rulemaking, litigation, and staff guidance. The descriptions below reflect general understanding at the time of writing. Confirm against the current text of the statutes, the SEC's rules and forms, and recent releases before relying on them. This material is educational and is not legal advice.

### Statutory Architecture

| Dimension | Securities Act of 1933 | Exchange Act of 1934 |
| --- | --- | --- |
| Central concern | Disclosure in connection with a distribution of securities | Continuous disclosure and fair trading in secondary markets |
| Trigger | An offer or sale of a security that is not exempt | Listing on a national exchange (Section 12(b)), meeting holder and asset thresholds (Section 12(g)), or an effective Securities Act registration statement (Section 15(d)) |
| Core document | Registration statement and prospectus (Forms S-1, S-3, S-4, F-1, and others) | Forms 10-K, 10-Q, 8-K, proxy statements, Schedules 13D/13G, Forms 3/4/5 |
| Timing | Event-based: each offering | Recurring and event-driven |
| Key sections | 5, 6, 7, 10, 11, 12, 13, 17(a) | 10(b), 12, 13(a), 13(b)(2), 14, 15(d), 16, 18, 20(a), 21C |
| Primary liability provisions | Sections 11, 12(a)(1), 12(a)(2), 17(a) | Section 10(b) and Rule 10b-5, Section 18, Section 20(a), Section 13(b)(2) books and records, Section 32 criminal liability |
| Regulatory rules for content | Regulation C (registration), Regulation S-K (non-financial disclosure), Regulation S-X (financial statements) | Regulations 12B, 13A, 14A, 14C; S-K and S-X also apply |
| Core question | Is the offering registered or exempt, and is the prospectus accurate? | Is the registrant current in its filings, and are they accurate and timely? |

**Refresher: Regulation S-K and Regulation S-X.** Regulation S-K sets out the non-financial disclosure items (business description, risk factors, MD&A, executive compensation, and others). Regulation S-X prescribes the form, content, and age of financial statements, including pro forma information and acquired business financials. Both apply to filings under either statute.

```mermaid
flowchart TD
    A["Issuer wants to sell securities or has public security holders"] --> B{"Public offering to US investors?"}
    B -- Yes --> C["Securities Act: register offering (S-1, S-3, F-1) or qualify for exemption"]
    B -- No --> D{"Exemption available? 4(a)(2), Reg D, Reg A, Reg CF, Rule 144A, Reg S"}
    D -- Yes --> E["No registration; limited Exchange Act duty unless thresholds met"]
    D -- No --> C
    C --> F["Registration statement declared effective"]
    F --> G["Section 15(d): file periodic reports"]
    A --> H{"Securities listed on exchange?"}
    H -- Yes --> I["Section 12(b) registration (Form 8-A or Form 10)"]
    H -- No --> J{"Holders of record at or above threshold and assets above 10 million USD?"}
    J -- Yes --> K["Section 12(g) registration"]
    J -- No --> E
    I --> L["Section 13(a): file 10-K, 10-Q, 8-K, proxy; SOX certifications; ICFR reporting"]
    K --> L
    G --> L
    L --> M["Later offerings: Form S-3 incorporates Exchange Act reports by reference"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="780" height="380" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Two Reporting Regimes Across the Issuer Lifecycle (svg_diagram)</text>
<text x="30" y="56" font-size="13" font-weight="bold" fill="#1f4e79">Securities Act of 1933: transaction-based</text>
<rect x="30" y="66" width="220" height="70" rx="6" fill="#eef4fb" stroke="#1f77b4" />
<text x="140" y="90" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Pre-filing period</text>
<text x="140" y="108" text-anchor="middle" font-size="11" fill="#222222">Offers restricted (quiet period)</text>
<text x="140" y="124" text-anchor="middle" font-size="11" fill="#222222">Rule 163B testing the waters</text>
<rect x="270" y="66" width="220" height="70" rx="6" fill="#eef7ee" stroke="#2ca02c" />
<text x="380" y="90" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Waiting period</text>
<text x="380" y="108" text-anchor="middle" font-size="11" fill="#222222">Oral offers, preliminary prospectus</text>
<text x="380" y="124" text-anchor="middle" font-size="11" fill="#222222">Free writing prospectus (conditions)</text>
<rect x="510" y="66" width="240" height="70" rx="6" fill="#fff6e8" stroke="#ff7f0e" />
<text x="630" y="90" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Post-effective period</text>
<text x="630" y="108" text-anchor="middle" font-size="11" fill="#222222">Sales permitted; final prospectus</text>
<text x="630" y="124" text-anchor="middle" font-size="11" fill="#222222">Access equals delivery (Rule 172)</text>
<line x1="250" y1="101" x2="268" y2="101" stroke="#444444" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="490" y1="101" x2="508" y2="101" stroke="#444444" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="260" y1="140" x2="260" y2="205" stroke="#777777" stroke-dasharray="4,3" />
<line x1="500" y1="140" x2="500" y2="205" stroke="#777777" stroke-dasharray="4,3" />
<text x="260" y="152" text-anchor="middle" font-size="11" fill="#333333">Filing</text>
<text x="500" y="152" text-anchor="middle" font-size="11" fill="#333333">Effectiveness</text>
<text x="30" y="205" font-size="13" font-weight="bold" fill="#7a1f1f">Exchange Act of 1934: continuous after Section 12 registration or Section 15(d) trigger</text>
<line x1="30" y1="255" x2="750" y2="255" stroke="#444444" stroke-width="4" />
<circle cx="110" cy="255" r="9" fill="#d62728" />
<circle cx="270" cy="255" r="8" fill="#9467bd" />
<circle cx="430" cy="255" r="8" fill="#9467bd" />
<circle cx="590" cy="255" r="8" fill="#9467bd" />
<circle cx="720" cy="255" r="9" fill="#d62728" />
<text x="110" y="283" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">10-K</text>
<text x="270" y="283" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">10-Q</text>
<text x="430" y="283" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">10-Q</text>
<text x="590" y="283" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">10-Q</text>
<text x="720" y="283" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">10-K</text>
<polygon points="190,228 200,246 180,246" fill="#ff7f0e" />
<polygon points="350,228 360,246 340,246" fill="#ff7f0e" />
<polygon points="520,228 530,246 510,246" fill="#ff7f0e" />
<text x="270" y="222" text-anchor="middle" font-size="11" fill="#333333">8-K (event-driven, as triggered)</text>
<text x="390" y="325" text-anchor="middle" font-size="12" fill="#222222">Form S-3 links the regimes: Exchange Act reports are incorporated by reference into later offerings</text>
<text x="390" y="345" text-anchor="middle" font-size="12" fill="#222222">Misstatements can create liability under both statutes (Section 11 and Rule 10b-5, among others)</text>
</svg>

### Securities Act Regime

#### Section 5 and the Offering Timeline

Section 5 prohibits selling a security through interstate commerce unless a registration statement is in effect, or an exemption applies. It also regulates communications around an offering:

| Period | Allowed | Restricted |
| --- | --- | --- |
| Pre-filing | Ordinary-course factual business communications; communications under safe harbors (for example Rule 163A, and Rule 163B for testing the waters with certain investors) | Offers, including promotional communications that "condition the market" (gun-jumping) |
| Waiting (after filing, before effectiveness) | Oral offers; written offers through a statutory prospectus (preliminary or "red herring"); free writing prospectuses subject to conditions | Sales; written offers outside the permitted forms |
| Post-effective | Sales; the final prospectus; confirmations | Misleading supplemental sales material |

Issuer categories drive the available communications and shelf eligibility. These include **well-known seasoned issuers (WKSI)**, seasoned issuers, unseasoned issuers, non-reporting issuers, and ineligible issuers. WKSIs receive the broadest flexibility, including automatic shelf registration.

#### Registration Forms

| Form | Typical use |
| --- | --- |
| S-1 | Initial public offering and general domestic registrations; full disclosure |
| S-3 | Seasoned, current reporting issuers; short form that relies on incorporation by reference from Exchange Act reports |
| S-4 | Business combinations and exchange offers |
| S-8 | Employee benefit plan securities |
| S-11 | Real estate and REIT offerings |
| F-1, F-3, F-4 | Foreign private issuer equivalents |
| 1-A | Regulation A offering statement |
| D | Notice of exempt offering under Regulation D (filed after sale) |

#### Principal Exemptions

| Exemption | Key features (general description) |
| --- | --- |
| Section 4(a)(2) | Private offering to sophisticated purchasers with access to information; restricted securities result |
| Regulation D, Rule 506(b) | Unlimited accredited investors, up to 35 non-accredited who are sophisticated; no general solicitation |
| Regulation D, Rule 506(c) | General solicitation allowed; all purchasers must be accredited and verified |
| Regulation A | Tier 1 and Tier 2 offerings subject to dollar caps and Commission qualification; Tier 2 requires audited financials and ongoing reporting |
| Regulation Crowdfunding | Small offerings through registered intermediaries, subject to annual dollar limits |
| Rule 144A | Resales to qualified institutional buyers |
| Regulation S | Offshore offers and sales |
| Rule 144 | Safe harbor for resale of restricted and control securities; holding period of generally six months for reporting issuers and one year for non-reporting issuers, plus conditions |

#### Emerging Growth Companies and Smaller Reporting Companies

An **emerging growth company (EGC)** is an issuer with annual gross revenues below an inflation-adjusted ceiling (the figure was $1.235 billion at its most recent adjustment), subject to loss-of-status events (for example becoming a large accelerated filer, issuing more than $1 billion of non-convertible debt in three years, or reaching five years after its IPO). EGC accommodations include:

- Two years of audited financial statements in an IPO registration statement
- Confidential draft submissions
- Testing-the-waters communications
- Exemption from the auditor attestation on internal control over financial reporting (ICFR) under Sarbanes-Oxley Section 404(b)
- Scaled executive compensation disclosure

A **smaller reporting company (SRC)** is an issuer with public float below $250 million, or annual revenues below $100 million and public float below $700 million (or no public float). SRCs may use scaled disclosure (Regulation S-X Article 8, reduced S-K items).

#### Financial Statements in Registration Statements

| Requirement | General rule (non-SRC, non-EGC) | Notes |
| --- | --- | --- |
| Audited balance sheets | Two year-ends | SRCs and EGCs: generally two years of audited statements overall in IPO |
| Audited income, comprehensive income, cash flows, equity | Three years | SRCs: two years |
| Interim financial statements | Unaudited, required once the latest audited statements become stale | Rule 3-12 staleness: roughly 135 days (130 for accelerated filers and large accelerated filers); confirm the current rule text |
| Acquired or to-be-acquired businesses | Rule 3-05, driven by significance tests (investment, asset, income) | Up to three years of acquiree statements at highest significance levels |
| Pro forma financial information | Article 11 | Required for significant acquisitions and dispositions |
| Equity method investees | Rule 3-09 | Separate statements for significant investees |
| Guarantor/issuer disclosures | Rules 13-01, 13-02 | For registered debt with subsidiary guarantees |
| Auditor's report and consent | Independent registered public accounting firm; consent as Exhibit 23 | Auditor is an "expert" for Section 11 purposes for the audited portions |
| Comfort letters | Underwriter due diligence practice (AS 6101) | Not a legal safe harbor but supports the due diligence defense |

#### Shelf Registration and Incorporation by Reference

Rule 415 permits registering securities for delayed or continuous offering. Eligible issuers on Form S-3 incorporate by reference their Exchange Act reports and need only add updates through prospectus supplements. Because filings are incorporated into the registration statement, an inaccuracy in an Exchange Act report can become a Section 11 problem. Auditor involvement is also continuous: the audit firm's consent is renewed with each takedown or amendment.

### Exchange Act Regime

#### Triggers for Reporting

| Trigger | Mechanism | Termination |
| --- | --- | --- |
| Section 12(b) | Registering a class of securities on a national securities exchange (Form 8-A or Form 10) | Delisting plus Form 25, and Form 15 where eligible |
| Section 12(g) | Total assets above $10 million and a class held of record by 2,000 persons or 500 non-accredited investors (banks and bank holding companies use a higher holder threshold) | Form 15 when holders fall below applicable thresholds (generally under 300 holders, or under 500 holders with assets below $10 million for three consecutive years) |
| Section 15(d) | Automatic once a Securities Act registration statement becomes effective | Suspension when holders of record fall below 300 at the start of a fiscal year (other than the fiscal year of effectiveness) and certain conditions are met |

Exact holder-counting rules (for example, excluding employee compensation shares and holders in street name) follow Rule 12g5-1. Section 15(d) duties can be suspended automatically in the way described, but the Section 13(a) duty that applies to a Section 12 registrant cannot.

#### Core Periodic and Current Reports

| Report | Content | Financial statements |
| --- | --- | --- |
| Form 10-K | Annual report: business, risk factors, MD&A, audited financials, controls, governance information | Audited |
| Form 10-Q | Quarterly report for first three fiscal quarters: interim financials, MD&A, controls, legal proceedings, risk factor updates | Unaudited, reviewed by the independent auditor under Regulation S-X Rule 10-01(d) |
| Form 8-K | Current report of specified events | Varies by item |
| Schedule 14A / Form DEF 14A | Proxy statement: director elections, executive compensation, say-on-pay, pay versus performance | None required for typical annual meetings, except in certain actions |
| Schedules 13D and 13G | Beneficial ownership above 5% | None |
| Forms 3, 4, 5 | Insider holdings and transactions (Section 16) | None |
| Form 11-K | Annual report of employee stock plans | Plan financial statements |
| Form SD | Specialized disclosures such as conflict minerals | None |

#### Form 10-K Structure

| Part and item | Content | Accounting significance |
| --- | --- | --- |
| Part I, Item 1 | Business | Revenue streams, customers, competition |
| Part I, Item 1A | Risk factors | Narrative to compare with financial statement assumptions |
| Part I, Item 1C | Cybersecurity risk management, strategy, and governance | Added by 2023 rules |
| Part II, Item 5 | Market information; equity compensation plan information; repurchases | Capital allocation |
| Part II, Item 7 | MD&A, including results, liquidity, capital resources, and critical accounting estimates | Primary narrative on estimates and known trends |
| Part II, Item 7A | Quantitative and qualitative disclosures about market risk | Exposure analysis |
| Part II, Item 8 | Financial statements and supplementary data | Audited statements, notes, auditor's report |
| Part II, Item 9A | Controls and procedures: disclosure controls, management's ICFR report, auditor attestation, changes in ICFR | Material weaknesses |
| Part III | Directors, executive compensation, ownership, related transactions, auditor fees (often incorporated from the proxy statement) | Related party and independence signals |
| Part IV, Item 15 | Exhibits and financial statement schedules | Contracts, subsidiary lists, consents |

Item 6 (Selected Financial Data) was eliminated by rule in 2021. MD&A (Item 303 of Regulation S-K) requires discussion of known trends, events, and uncertainties reasonably likely to affect results or liquidity, and of critical accounting estimates, which are those involving a high degree of subjectivity or uncertainty.

#### Form 8-K Items Most Relevant to Accounting

| Item | Event | Filing timing |
| --- | --- | --- |
| 1.01 / 1.02 | Entry into or termination of a material definitive agreement | Four business days |
| 1.05 | Material cybersecurity incident | Four business days after the registrant determines the incident is material (with limited national security or public safety delay mechanisms) |
| 2.01 | Completion of acquisition or disposition | Four business days |
| 2.02 | Results of operations and financial condition (earnings releases), furnished | Four business days |
| 2.04 | Triggering events that accelerate or increase a direct financial obligation | Four business days |
| 2.05 / 2.06 | Exit or disposal costs; material impairments | Four business days |
| 3.01 | Notice of delisting or failure to satisfy listing standards | Four business days |
| 4.01 | Change in certifying accountant | Four business days |
| 4.02 | Non-reliance on previously issued financial statements | Four business days after the board, committee, or authorized officer concludes (or is advised by the auditor) that non-reliance is warranted |
| 5.02 | Departure or appointment of directors and certain officers (including principal financial and accounting officers) | Four business days |
| 5.07 | Shareholder vote results | Four business days |
| 7.01 / 8.01 | Regulation FD disclosure; other events | Voluntary |

Item 2.02 and 7.01 information is *furnished*, not *filed*, so it is not subject to Section 18 liability by default and is not automatically incorporated by reference into Securities Act registration statements.

### Filer Status, Deadlines, and Control Reporting

#### Filer Categories

The category is determined annually from **public float**, measured at the last business day of the most recently completed second fiscal quarter:

$$\text{Public float} = \text{Shares held by non-affiliates} \times \text{Market price per share}$$

| Category | Public float | Additional conditions | Form 10-K due | Form 10-Q due | ICFR auditor attestation (404(b)) |
| --- | --- | --- | --- | --- | --- |
| Large accelerated filer | $700 million or more | Reporting for at least 12 months; at least one annual report filed | 60 days after fiscal year end | 40 days | Required |
| Accelerated filer | $75 million to under $700 million | Same, and not eligible under the SRC revenue test (annual revenues under $100 million) | 75 days | 40 days | Required |
| Non-accelerated filer | Under $75 million, or an SRC meeting the revenue test | None | 90 days | 45 days | Not required |

Exit rules include transition thresholds (for example, a large accelerated filer exits when float falls below $560 million, an accelerated filer when float falls below $60 million). Form 12b-25 (NT 10-K / NT 10-Q) provides short extensions: generally 15 calendar days for a 10-K and 5 calendar days for a 10-Q.

If a due date falls on a Saturday, Sunday, or federal holiday, the filing is due the next business day.

**Example** (deadline computation)

```python
from datetime import date, timedelta

def roll(d):
    # Weekend roll only; federal holidays are not modeled here
    while d.weekday() >= 5:          # 5 = Saturday, 6 = Sunday
        d += timedelta(days=1)
    return d

fye = date(2025, 12, 31)
qend = date(2026, 3, 31)

rows = [
    ("10-K large accelerated filer (60 days)", roll(fye + timedelta(days=60))),
    ("10-K accelerated filer (75 days)",       roll(fye + timedelta(days=75))),
    ("10-K non-accelerated filer (90 days)",   roll(fye + timedelta(days=90))),
    ("10-Q large accelerated/accelerated (40 days)", roll(qend + timedelta(days=40))),
    ("10-Q non-accelerated (45 days)",         roll(qend + timedelta(days=45))),
]
for label, d in rows:
    print(f"{label:48} {d.isoformat()}")
```

**Output**

```plaintext
10-K large accelerated filer (60 days)           2026-03-02
10-K accelerated filer (75 days)                 2026-03-16
10-K non-accelerated filer (90 days)             2026-03-31
10-Q large accelerated/accelerated (40 days)     2026-05-11
10-Q non-accelerated (45 days)                   2026-05-15
```

The 60-day date for a December 31, 2025 year end falls on Sunday, March 1, 2026, so the filing is due Monday, March 2. The 40-day 10-Q date falls on Sunday, May 10, 2026, so it rolls to Monday, May 11. This script is a teaching aid, and a real compliance calendar must also handle holidays and rule changes.

#### Sarbanes-Oxley Reporting Layer

| Provision | Requirement | Standard of liability |
| --- | --- | --- |
| Section 302 (Rule 13a-14(a)) | CEO and CFO certify each periodic report: no material misstatements or omissions, financial statements fairly present, responsibility for disclosure controls and ICFR, disclosure to auditors and the audit committee of significant deficiencies, material weaknesses, and fraud involving management or employees with a significant role | Civil and regulatory liability under the Exchange Act |
| Section 906 (18 U.S.C. §1350) | Separate certification that the report fully complies with Exchange Act requirements and fairly presents, in all material respects, financial condition and results | Criminal penalties for knowing and willful false certification |
| Section 404(a) | Management's annual report on ICFR using a suitable framework (COSO is the most common) | Reported in Item 9A |
| Section 404(b) | Auditor's attestation on ICFR (accelerated and large accelerated filers; EGCs exempt) | PCAOB AS 2201 |
| Section 304 | Forfeiture of bonuses and trading profits by CEO and CFO after a restatement due to misconduct | Actions brought by the SEC |
| Section 303 | Prohibition on improperly influencing the conduct of audits | SEC enforcement |
| Sections 802, 806 | Records destruction crimes; whistleblower protection for employees of public companies | Criminal and civil |

A **material weakness** is a deficiency, or combination of deficiencies, in ICFR such that there is a reasonable possibility a material misstatement of the annual or interim financial statements will not be prevented or detected on a timely basis.

#### Compensation Recovery (Clawbacks)

Under Exchange Act Rule 10D-1 and the implementing listing standards (effective for compensation received after October 2, 2023, with issuer policies adopted by December 1, 2023), listed issuers must recover erroneously awarded incentive-based compensation from current and former executive officers after an **accounting restatement**. This applies whether the restatement corrects an error material to previously issued financial statements (often called a "Big R" restatement) or corrects an error that would be material if left uncorrected or its correction recognized in the current period (a "little r" revision). The look-back covers the three completed fiscal years before the date the issuer is required to prepare the restatement. Recovery is not dependent on fault.

$$\text{Recoverable amount} = \text{Incentive compensation received} - \text{Incentive compensation that would have been received on restated figures}$$

(computed on a pre-tax basis)

**Example**

- An executive received a bonus of $800,000 based on reported earnings per share (EPS) of $2.10.
- Restated EPS is $1.85, which results in a bonus calculated at $500,000 under the same plan formula.

**Output**

$$800{,}000 - 500{,}000 = 300{,}000$$

The issuer must recover $300,000 (before tax), subject to narrow impracticability exceptions. For awards tied to stock price or total shareholder return, a reasonable estimate of the effect of the restatement is used.

### Civil Liability Framework

Refresher: **materiality.** A fact is material if there is a substantial likelihood that a reasonable investor would consider it important in deciding how to act, or that it would have significantly altered the "total mix" of available information (*TSC Industries v. Northway*; *Basic v. Levinson*). SEC Staff Accounting Bulletin No. 99 emphasizes that materiality involves qualitative factors as well as quantitative size, and that a numerical rule of thumb (such as 5% of pre-tax income) is not a safe harbor.

| Provision | Applies to | Elements and defenses | Mental state |
| --- | --- | --- | --- |
| Securities Act §11 | Registration statements (including incorporated documents) containing a material misstatement or omission | Plaintiff must show a material misstatement or omission and purchase of the security (tracing is generally required). Reliance is generally not required, except where purchase occurs after the issuer has made generally available an earnings statement covering 12 months. Defendants: issuer (strict liability, no due diligence defense), signers, directors, experts for expertised portions, underwriters. Defenses: due diligence, reliance on experts for expertised parts, negative causation, plaintiff's knowledge | No scienter for the issuer; negligence-based for others |
| Securities Act §12(a)(1) | Sales in violation of Section 5 | Rescission remedy | None |
| Securities Act §12(a)(2) | Prospectus or oral communication in a public offering containing a material misstatement or omission | Statutory seller; plaintiff need not prove reliance; defense of reasonable care; negative causation | Negligence-based |
| Securities Act §17(a) | Fraud in offer or sale | SEC enforcement; §17(a)(1) requires scienter, §17(a)(2) and (3) generally require negligence | Varies by subsection |
| Exchange Act §10(b) / Rule 10b-5 | Fraud in connection with the purchase or sale of any security | Material misrepresentation or omission (a half-truth; pure omissions are not actionable under Rule 10b-5(b) following the Supreme Court's 2024 decision in *Macquarie v. Moab Partners*), scienter, connection with purchase or sale, reliance (often presumed under the fraud-on-the-market theory), economic loss, loss causation | Scienter (intent or severe recklessness); the PSLRA requires pleading facts giving rise to a strong inference |
| Exchange Act §18 | False or misleading statements in filed documents | Actual reliance and a good faith defense | Limited use |
| Exchange Act §20(a) | Control person liability | Derivative of a primary violation; defense of good faith | Good faith defense |
| Exchange Act §13(b)(2)(A), (B), Rule 13b2-1, 13b2-2 | Books, records, internal accounting controls; misleading auditors | SEC enforcement; no private right of action | No scienter for books and records and controls provisions |

#### Section 11 Damages

Statutory damages are the difference between the amount paid (not exceeding the offering price) and:

1. The value at the time of suit, if the plaintiff still holds the security, or
2. The price at which the security was sold before suit, or
3. The price at which it was sold after suit but before judgment, if that yields lower damages than item 1.

$$\text{Damages per share} = P_{paid} - V$$

where $P_{paid}$ does not exceed the offering price and $V$ is the applicable value or sale price. Damages are reduced to the extent defendants prove that the decline stems from factors other than the misstatement (negative causation).

**Example**

An IPO prices at $20 per share on a registration statement later shown to overstate revenue.

| Scenario | Calculation | Damages per share |
| --- | --- | --- |
| Plaintiff holds at suit; price at filing is $8 | $20 - 8$ | $12 |
| Plaintiff sold before suit at $10 | $20 - 10$ | $10 |
| Plaintiff sold after suit but before judgment at $6 | Compare $20 - 6 = 14$ with $20 - 8 = 12$; lower governs | $12 |
| Holds at suit, but $3 of the decline is proven to result from a market-wide drop | $12 - 3$ | $9 |

#### Rule 10b-5 Damages and the 90-Day Look-Back

The PSLRA caps damages at the difference between the purchase price and the mean trading price during the 90-day period beginning on the date the corrective information is disseminated. If the plaintiff sells before the end of that period, the cap uses the mean trading price from the date of the corrective disclosure to the sale date.

**Example**

- A plaintiff buys at $50 and holds. After a corrective disclosure, the mean trading price over the next 90 days is $31.
- The 90-day cap is $50 - 31 = 19$ per share.
- If actual out-of-pocket loss measured by inflation at purchase was $24, the PSLRA cap limits recovery to $19 per share.

### Foreign Private Issuers

A **foreign private issuer (FPI)** is a non-U.S. issuer, other than a foreign government, that is not disqualified. An issuer loses FPI status if more than 50% of its voting securities are held by U.S. residents *and* any of the following is true: a majority of its executive officers or directors are U.S. citizens or residents, more than 50% of its assets are located in the United States, or its business is administered principally in the United States. The test is applied annually at the end of the second fiscal quarter.

| Feature | FPI | Domestic filer |
| --- | --- | --- |
| Annual report | Form 20-F (or Form 40-F for eligible Canadian issuers under the multijurisdictional disclosure system) | Form 10-K |
| Interim reporting | Form 6-K, furnished for information made public in the home country, filed with an exchange, or distributed to holders | Form 10-Q and Form 8-K |
| Accounting framework | IFRS as issued by the IASB without reconciliation, or U.S. GAAP; home-country GAAP requires reconciliation to U.S. GAAP | U.S. GAAP |
| Proxy rules and Section 16 | Generally exempt | Apply |
| Registration forms | F-1, F-3, F-4 | S-1, S-3, S-4 |
| Regulation FD | Not applicable | Applies |
| SOX certifications | Required in the Form 20-F and Form 40-F annual report | Required in 10-K and 10-Q |

The SEC has solicited public input on the FPI definition, and the framework may change. [Unverified: current status of any rulemaking]

### Proposed Optional Semiannual Reporting

On May 5, 2026, the SEC released a proposal that would allow Exchange Act reporting companies to adopt a semiannual reporting framework, including a new Form 10-S filed in lieu of three quarterly reports on Form 10-Q. Form 10-S would require the same disclosures as Form 10-Q but would cover a six-month period instead of a single quarter. A company would make the choice each year by checking a box on its Form 10-K cover page; leaving the box unchecked means quarterly reporting. Form 10-S would be due 40 or 45 days after the end of the first semiannual period, depending on filer status, consistent with current Form 10-Q deadlines. [SEC Proposes Semiannual Reporting Framework +3](https://www.mofo.com/pdf/resources/insights/260506-sec-proposes-semiannual-reporting-framework)

The proposal also contemplates Regulation S-X changes, including clarifying that "interim" means a semiannual period for semiannual filers. Foreign private issuers are not affected, because they are already exempt from Form 10-Q. Item 2.02 of Form 8-K would continue to apply to public releases of results for completed quarterly, semiannual, or annual periods, but a company that stops issuing quarterly earnings releases would not trigger it for those quarters. Rules of national securities exchanges and the PCAOB that reflect quarterly reporting would not be amended by the proposal. [SEC Proposes Semiannual Reporting Framework +3](https://www.mofo.com/pdf/resources/insights/260506-sec-proposes-semiannual-reporting-framework)

The comment period closed on July 6, 2026, and the proposal remained a proposed rule rather than a final rule, with the SEC reviewing feedback. The most recent sources reviewed at the time of writing did not show a final adoption, so confirm the current status. Practical issues that remain relevant under any final rule include: [bpm](https://www.bpm.com/insights/sec-semiannual-reporting-proposal/)

- Debt covenants, credit agreements, and exchange listing standards may still require quarterly information.
- Registration statement "staleness" rules and offering timelines interact with interim reporting frequency.
- Internal quarterly closes, insider trading blackout windows, and investor expectations may continue regardless of the SEC form requirement.
- If a company stops quarterly reporting, quarterly information that was previously available for analytical review and forensic screening would no longer be filed.

### Interaction of the Regimes

| Interaction | Effect |
| --- | --- |
| Incorporation by reference (Form S-3, S-8, S-4 where permitted) | A Section 11 claim can arise from a misstatement in an Exchange Act report incorporated into a registration statement |
| Section 15(d) | A Securities Act registration creates Exchange Act reporting duties even without a Section 12 registration |
| Section 10(b) and Section 17(a) | The same false financial statement can support SEC claims under both statutes |
| Auditor responsibilities | The auditor's report on financial statements appears in both registration statements and Form 10-K, and the auditor must comply with Section 10A (illegal acts detection and reporting) |
| Regulation FD and Regulation G | Selective disclosure and non-GAAP measures apply to Exchange Act reports and earnings releases; non-GAAP measures require reconciliation to the most directly comparable GAAP measure and equal or greater prominence for the GAAP measure (Item 10(e) of Regulation S-K) |
| Insider trading and Rule 10b5-1 plans | Item 408 of Regulation S-K requires quarterly disclosure of insider trading plan adoptions and terminations, and annual disclosure of insider trading policies |

### Recent and Evolving Requirements

| Area | General description | Status caution |
| --- | --- | --- |
| Cybersecurity disclosure | Form 8-K Item 1.05 incident disclosure and Form 10-K Item 1C risk management and governance disclosure | In effect; confirm current staff interpretations |
| Climate-related disclosure | SEC adopted climate disclosure rules in 2024, which were stayed pending litigation, and the SEC later withdrew its defense of the rules | [Unverified] Current legal status uncertain; verify before relying |
| Pay versus performance and clawback disclosure | Item 402(v) and compensation recovery policy exhibits and checkboxes on Form 10-K | In effect |
| EDGAR access | EDGAR Next requires individual account credentials and delegation structure for filers | Confirm current compliance and enrollment requirements |
| Share repurchase disclosure | Rules adopted in 2023 were vacated by a federal court of appeals | Prior Item 703 disclosure applies |
| Periodic reporting frequency | Optional semiannual framework proposed | Proposed only at the time of writing |

### Forensic Accounting Perspective

SEC filings are the central evidence set in financial reporting fraud investigations. Each filing type captures different decisions by management, the board, and the auditor.

#### Filing Events as Red Flags

| Event | Why it matters | Follow-up |
| --- | --- | --- |
| Form NT 10-K or NT 10-Q (late filing notice) | Delays often reflect unresolved accounting questions, audit disagreements, or control failures | Read the narrative explanation; compare to subsequent 8-Ks |
| Item 4.01 8-K (auditor change) | Resignations or dismissals near year-end can signal disputes; Item 304 of Regulation S-K requires disclosure of disagreements and reportable events | Review the former auditor's letter (Exhibit 16) and the timing relative to restatements |
| Item 4.02 8-K (non-reliance) | Management or the auditor concluded prior statements should no longer be relied upon | Identify periods, accounts, and root causes; assess materiality under SAB 99 |
| Form 10-K/A or 10-Q/A | Amendments may reflect restatements, missing information, or Part III additions | Compare to original and read explanatory note |
| Item 5.02 8-K (departure of CFO, controller, or principal accounting officer) | Abrupt departures in the finance function can signal disagreement or pressure | Review timing relative to earnings and audit |
| Item 9A material weakness disclosures, especially repeated or unremediated | Signals control environment weakness that increases fraud risk | Map weaknesses to affected accounts |
| SEC comment letters (UPLOAD and CORRESP correspondence on EDGAR, generally released after review completion) | Reveals accounting issues the staff questioned (revenue recognition, segments, non-GAAP, goodwill) | Track recurring themes and management responses |
| Going concern language, covenant waivers, and debt-related 8-K items | Liquidity pressure raises earnings-management incentives | Compare to liquidity disclosures in MD&A |
| Large gap between net income and operating cash flow, or rising receivables relative to revenue | Classic indicators of aggressive revenue recognition | Compute accruals and receivable ratios |

#### Illustrative Scoring Script

The following script shows how a screening tool might tally filing events. The weights are illustrative, not validated, and are not an accepted model. [Inference]

```python
from datetime import date

events = [
    (date(2025, 2, 14), "8-K",     "4.01"),   # change in auditor
    (date(2025, 3, 17), "NT 10-K", ""),       # late annual report
    (date(2025, 4, 2),  "8-K",     "4.02"),   # non-reliance
    (date(2025, 4, 20), "8-K",     "5.02"),   # officer departure
    (date(2025, 5, 15), "10-K/A",  ""),       # amended annual report
]

weights = {
    ("8-K", "4.01"): 3,
    ("8-K", "4.02"): 5,
    ("8-K", "5.02"): 1,
    ("8-K", "2.06"): 2,
    ("NT 10-K", ""): 3,
    ("NT 10-Q", ""): 2,
    ("10-K/A", ""): 2,
}

THRESHOLD = 8
total = 0
for d, form, item in events:
    w = weights.get((form, item), 0)
    total += w
    print(f"{d} {form:8} item={item or '-':5} weight={w}")

print(f"Total score = {total} -> {'FLAG' if total >= THRESHOLD else 'ok'}")
```

**Output**

```plaintext
2025-02-14 8-K      item=4.01  weight=3
2025-03-17 NT 10-K  item=-     weight=3
2025-04-02 8-K      item=4.02  weight=5
2025-04-20 8-K      item=5.02  weight=1
2025-05-15 10-K/A   item=-     weight=2
Total score = 14 -> FLAG
```

A cluster of auditor change, late filing, non-reliance, and officer departure within a short window warrants a review of the underlying accounting. It does not by itself prove fraud, because each event can have an innocuous explanation.

#### Typical Violations by Provision

| Provision | Typical conduct in enforcement matters |
| --- | --- |
| Section 17(a), Rule 10b-5 | Fictitious or premature revenue, channel stuffing, bill-and-hold abuses, fabricated customers, manipulated reserves ("cookie jar" accruals), improper capitalization of expenses |
| Section 13(a), Rules 13a-1, 13a-13, 12b-20 | Filing reports that contain materially false financial statements or omit information needed to make statements not misleading |
| Section 13(b)(2)(A) and (B) | Inaccurate books and records; failure to maintain adequate internal accounting controls |
| Rules 13b2-1 and 13b2-2 | Falsifying books and records; misleading or lying to auditors in representation letters |
| Rule 13a-14 and Section 302 | False certifications by the CEO and CFO |
| Rule 13a-15 | Failure to maintain disclosure controls and ICFR |
| Section 16 and Schedule 13D/G | Late or omitted insider and beneficial ownership reports |
| Regulation G | Misleading non-GAAP measures that exclude normal, recurring cash operating expenses |
| Regulation FD | Selective disclosure of material nonpublic information |

Historic cases such as Enron (special purpose entities and off-balance-sheet structures) and WorldCom (improper capitalization of line costs) show how structural and control failures interact with the certification, internal control, and auditor independence provisions added after 2002. Luckin Coffee, a foreign private issuer, illustrates that FPIs filing on Form 20-F and Form 6-K remain subject to antifraud provisions and SEC enforcement even though their periodic reporting obligations are lighter.

#### Forensic Procedures Using Filings

1. **Build a filing timeline.** List every periodic report, amendment, and 8-K for the review period, and compare filing dates to deadlines for the filer's status.
2. **Compare original and restated figures.** Use the filing date of each version to identify what management knew and when. Use as-originally-reported data to avoid look-ahead bias when testing predictive models.
3. **Read MD&A against the footnotes.** Check critical accounting estimates against the actual sensitivity and reserve changes disclosed in the notes.
4. **Trace non-GAAP reconciliations.** Verify that each adjustment appears in the GAAP statements and is not a normal, recurring cash operating cost.
5. **Review Part III and related party disclosures.** Identify transactions with executives, directors, and affiliates that could mask economic substance.
6. **Analyze auditor communications.** Review auditor fees, tenure, non-audit services, critical audit matters, and any Item 304 disclosures.
7. **Review comment letter history.** Recurring staff questions on the same account suggest areas of aggressive judgment.
8. **Corroborate externally.** Confirm customers, bank balances, shipping, and contracts against third-party evidence. Filing content reflects management's assertions.

**Key Points**

- The Securities Act regulates *offerings*: Section 5 requires registration or an exemption, and Sections 11, 12(a)(2), and 17(a) govern offering disclosure and liability.
- The Exchange Act regulates *ongoing reporting and trading*: Section 13(a) and 15(d) periodic reports, proxy rules under Section 14, insider reporting under Section 16, and Section 10(b) and Rule 10b-5 fraud liability.
- A Securities Act registration statement creates reporting duties under Section 15(d), and Form S-3 incorporation by reference connects the two regimes so Exchange Act misstatements can create Section 11 exposure.
- Filer status, based on public float at the end of the second fiscal quarter, drives deadlines (60, 75, or 90 days for the 10-K; 40 or 45 days for the 10-Q) and whether the auditor must attest to ICFR.
- Sarbanes-Oxley adds CEO and CFO certifications, management and auditor internal control reporting, and compensation recovery; Rule 10D-1 requires no-fault clawbacks after restatements.
- Liability provisions differ in mental state: Section 11 has no scienter requirement and strict issuer liability, whereas Rule 10b-5 requires scienter, reliance, and loss causation.
- Foreign private issuers use Forms 20-F and 6-K and are exempt from the proxy rules, Section 16, and Regulation FD, but remain subject to antifraud provisions.
- An optional semiannual framework (Form 10-S) was proposed in May 2026 and, at the time of writing, had not been confirmed as final.
- For forensic work, late-filing notices, auditor changes, non-reliance 8-Ks, amendments, officer departures, and recurring comment letter topics are screening signals that require corroboration with source evidence.

**Conclusion**

The two statutes divide disclosure duties by purpose: the Securities Act addresses accuracy at the point of capital raising, and the Exchange Act addresses continuous accuracy for the life of a registrant. They overlap through incorporation by reference, Section 15(d), and shared antifraud provisions, and they depend on the same financial reporting infrastructure of Regulation S-X, auditor reports, management certifications, and internal control. Practitioners must track which regime and which filing a statement appears in, because that determines the applicable deadline, liability standard, and defendants. Forensic accountants use that structure to reconstruct what was reported, when, to whom, and with whose assurance.

**Related Topics**

- Regulation S-X: Article 3 staleness rules, Rule 3-05 significance tests, and Article 11 pro forma information
- Regulation S-K: MD&A requirements, critical accounting estimates, and risk factor disclosure
- Non-GAAP financial measures: Regulation G and Item 10(e) reconciliation requirements
- Sarbanes-Oxley Section 404: ICFR assessment, COSO framework, and PCAOB AS 2201
- SAB 99 and SAB 108: quantitative and qualitative materiality and misstatement quantification
- Restatements: "Big R" versus "little r," Item 4.02 disclosures, and clawback implementation
- SEC enforcement: AAERs, Wells process, settlement, and officer and director bars
- PCAOB inspection, critical audit matters, and auditor independence rules
- Regulation FD, insider trading, and Rule 10b5-1 plans
- Foreign private issuer reporting: Form 20-F, IFRS reconciliation, and the multijurisdictional disclosure system
- Smaller company accommodations: EGC and SRC scaled disclosure and Regulation A
- Securities class action economics: loss causation, event studies, and damages modeling