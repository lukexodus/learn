## Public Records, Open Source Intelligence, and Background Research


### 1. Scope and Purpose

Public records research, open source intelligence (OSINT), and background research supply the independent, low-alerting evidence that anchors a fraud examination. They allow the examiner to verify identities, test the existence and ownership of entities, trace assets and relationships, corroborate or refute allegations, and identify red flags before any person is approached. Because they rely on information the subject does not control and cannot detect being accessed, they are usually among the first procedures performed.

Poorly run research produces predictable failures: misidentified individuals (name collisions), reliance on stale or unreliable sources, unlawful pretexting or unauthorized access, unpreserved web content that later disappears, privacy and data protection violations, defamatory conclusions drawn from unverified records, and alerting of the subject through careless contact.

This reference covers:

- Concepts, source classes, and the reliability hierarchy
- Legal, ethical, and privacy boundaries
- Research planning, identity resolution, and source selection
- Corporate, beneficial ownership, property, litigation, regulatory, financial, and sanctions records
- Open source and social media research, geolocation, imagery, and web archives
- Preservation and documentation of online evidence
- Cross-border and non-English research
- Verification, source evaluation, and bias control
- Link analysis and entity resolution techniques
- Reporting, a worked example, pitfalls, and a checklist

**Note:** This is an educational technical reference, not legal advice. Laws, registry access rules, database coverage, and platform terms change often, and behavior varies by jurisdiction, provider, and engagement. Items tagged [Unverified] should be confirmed against current primary sources. Thresholds, scores, and time estimates shown are illustrative heuristics, not prescribed standards.

---

### 2. Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| **Public record** | A record created or held by a government body that is open to public inspection, in whole or in part, under law or policy. Openness varies by jurisdiction and record type. |
| **Open source intelligence (OSINT)** | Information from publicly available sources, analyzed to answer a defined question. |
| **Background research (due diligence)** | Structured collection and evaluation of information about a person or entity's identity, history, associations, finances, and conduct. |
| **Publicly available information (PAI)** | Information anyone can obtain lawfully, whether free or by subscription or purchase. |
| **Commercially available information** | Data aggregated and sold by data brokers and information providers. Accuracy and provenance vary widely. |
| **Grey literature** | Material not formally published through commercial channels, such as conference papers, reports, and filings. |
| **Beneficial owner (ultimate beneficial owner, UBO)** | The natural person who ultimately owns or controls an entity, often defined by an ownership or control threshold that differs by regime. |
| **Politically exposed person (PEP)** | A person entrusted with a prominent public function, together with family members and close associates, who presents elevated bribery and corruption risk. |
| **Adverse media** | Negative news or reports about a person or entity relating to misconduct. |
| **Entity resolution** | Determining whether records refer to the same real-world person or entity. |
| **Attribution** | Linking an online account, domain, or artifact to a specific person or organization. |
| **Pretexting** | Obtaining information under false pretenses. Often unlawful for certain data types. |
| **Web archive** | A stored snapshot of a web page captured at a point in time. |
| **Sock puppet (research persona)** | A pseudonymous account used for passive research. Platform terms and law may restrict use. |
| **Digital footprint** | The traces a person or entity leaves online, active and passive. |

#### Passive versus active collection

| Mode | Description | Alerting risk | Typical legal exposure |
| --- | --- | --- | --- |
| **Passive** | Viewing publicly accessible material without interaction | Low, but some platforms notify profile owners of views | Low, subject to terms of service and privacy law |
| **Active** | Interacting with the subject or the subject's contacts, such as messaging or friend requests | High | Higher, including deception, harassment, and privacy claims |

Active collection is rarely appropriate without counsel's approval.

---

### 3. Research Workflow Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 470" width="860" height="470" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="860" height="470" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Public Records and OSINT Research Workflow (svg_diagram)</text>
<rect x="20" y="60" width="150" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="95" y="88" text-anchor="middle" font-weight="bold" fill="#111111">1. Define</text>
<text x="95" y="106" text-anchor="middle" fill="#111111">questions and legal limits</text>
<rect x="200" y="60" width="150" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="275" y="88" text-anchor="middle" font-weight="bold" fill="#111111">2. Identify</text>
<text x="275" y="106" text-anchor="middle" fill="#111111">identifiers and aliases</text>
<rect x="380" y="60" width="150" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="455" y="88" text-anchor="middle" font-weight="bold" fill="#111111">3. Select sources</text>
<text x="455" y="106" text-anchor="middle" fill="#111111">by value and reliability</text>
<rect x="560" y="60" width="150" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="635" y="88" text-anchor="middle" font-weight="bold" fill="#111111">4. Collect</text>
<text x="635" y="106" text-anchor="middle" fill="#111111">and preserve</text>
<rect x="740" y="60" width="100" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="790" y="88" text-anchor="middle" font-weight="bold" fill="#111111">5. Log</text>
<text x="790" y="106" text-anchor="middle" fill="#111111">methods</text>
<rect x="200" y="190" width="190" height="84" rx="8" fill="#fff4e0" stroke="#bb7700" stroke-width="2" />
<text x="295" y="218" text-anchor="middle" font-weight="bold" fill="#111111">6. Resolve entities</text>
<text x="295" y="240" text-anchor="middle" fill="#111111">match records to the right</text>
<text x="295" y="258" text-anchor="middle" fill="#111111">person or company</text>
<rect x="430" y="190" width="190" height="84" rx="8" fill="#eef7ee" stroke="#2d7a2d" stroke-width="2" />
<text x="525" y="218" text-anchor="middle" font-weight="bold" fill="#111111">7. Verify and corroborate</text>
<text x="525" y="240" text-anchor="middle" fill="#111111">grade sources, seek</text>
<text x="525" y="258" text-anchor="middle" fill="#111111">independent confirmation</text>
<rect x="660" y="190" width="180" height="84" rx="8" fill="#f3e8fd" stroke="#6633aa" />
<text x="750" y="218" text-anchor="middle" font-weight="bold" fill="#111111">8. Link and analyze</text>
<text x="750" y="240" text-anchor="middle" fill="#111111">relationships, timelines,</text>
<text x="750" y="258" text-anchor="middle" fill="#111111">red flags</text>
<rect x="200" y="330" width="190" height="64" rx="8" fill="#e6f4f1" stroke="#1f7a6d" />
<text x="295" y="358" text-anchor="middle" font-weight="bold" fill="#111111">9. Report</text>
<text x="295" y="376" text-anchor="middle" fill="#111111">findings, confidence, gaps</text>
<rect x="430" y="330" width="190" height="64" rx="8" fill="#e6f4f1" stroke="#1f7a6d" />
<text x="525" y="358" text-anchor="middle" font-weight="bold" fill="#111111">10. Feed the theory</text>
<text x="525" y="376" text-anchor="middle" fill="#111111">update hypotheses, plan</text>
<line x1="170" y1="92" x2="198" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#o1)" />
<line x1="350" y1="92" x2="378" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#o1)" />
<line x1="530" y1="92" x2="558" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#o1)" />
<line x1="710" y1="92" x2="738" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#o1)" />
<line x1="790" y1="124" x2="790" y2="160" stroke="#333333" stroke-width="1.5" />
<line x1="790" y1="160" x2="295" y2="160" stroke="#333333" stroke-width="1.5" />
<line x1="295" y1="160" x2="295" y2="188" stroke="#333333" stroke-width="1.5" marker-end="url(#o1)" />
<line x1="390" y1="232" x2="428" y2="232" stroke="#333333" stroke-width="1.5" marker-end="url(#o1)" />
<line x1="620" y1="232" x2="658" y2="232" stroke="#333333" stroke-width="1.5" marker-end="url(#o1)" />
<line x1="750" y1="274" x2="750" y2="304" stroke="#333333" stroke-width="1.5" />
<line x1="750" y1="304" x2="295" y2="304" stroke="#333333" stroke-width="1.5" />
<line x1="295" y1="304" x2="295" y2="328" stroke="#333333" stroke-width="1.5" marker-end="url(#o1)" />
<line x1="390" y1="362" x2="428" y2="362" stroke="#333333" stroke-width="1.5" marker-end="url(#o1)" />
<line x1="525" y1="328" x2="525" y2="300" stroke="#555555" stroke-width="1.2" stroke-dasharray="5,4" />
<text x="535" y="318" fill="#555555" font-size="10">new leads restart research</text>

<text x="430" y="445" text-anchor="middle" font-size="11" fill="`#333333`">Research is iterative: every new name, address, or entity becomes a new search seed.</text>

</svg>

---

### 4. Legal, Ethical, and Privacy Framework

#### 4.1 Governing Principles

1. **Lawful access only.** Use sources the examiner is entitled to access. Do not circumvent authentication, paywalls, or access controls, and do not use stolen, leaked, or hacked data without counsel's advice.
2. **Proportionality and necessity.** Collect what the investigation requires, and avoid broad profiling of unrelated people such as family members.
3. **No deception without approval.** Pretexting, false personas, and impersonation can violate law and platform terms, and they can taint evidence and expose the organization.
4. **Accuracy.** Treat records as leads to be verified, not facts.
5. **Confidentiality.** Searches in some systems leave logs, notifications, or credit inquiries, so understand what each tool reveals.
6. **Documentation.** Record what was searched, when, how, and with what result, including negative results.

#### 4.2 Illustrative Legal Constraints

| Area | Examples | Planning point |
| --- | --- | --- |
| **Data protection** | GDPR and UK GDPR treat publicly available personal data as still personal data. Lawful basis, minimization, retention limits, and transparency obligations can apply. Art. 14 notice exceptions may cover investigations. | Document the lawful basis and a legitimate interests assessment where required. Public availability does not remove obligations. |
| **Consumer reporting** | In the United States, the Fair Credit Reporting Act (FCRA) governs consumer reports used for employment and other permissible purposes, including disclosure and consent rules. | Do not use consumer-report data outside a permissible purpose. Employment investigations have specific requirements. |
| **Financial privacy** | Gramm-Leach-Bliley Act (US) prohibits pretexting to obtain customer financial information. | Do not obtain bank or account data by deception. |
| **Driver and vehicle data** | Driver's Privacy Protection Act (US) restricts use of motor vehicle records to permissible purposes. | Confirm permissible purpose with the provider. |
| **Computer misuse** | Computer Fraud and Abuse Act (US), Computer Misuse Act (UK), and similar laws criminalize unauthorized access. | Never use credentials or scrape behind a login without authorization. |
| **Telecommunications and call records** | Many jurisdictions prohibit obtaining call records by pretext. | Use only lawful process or consent. |
| **Harassment and stalking** | Repeated contact or monitoring can create liability. | Keep research passive and bounded. |
| **Copyright and terms of service** | Scraping and reuse can breach contracts or copyright. | Review platform terms and counsel advice before automated collection. |
| **Employment law** | Social media screening of employees may implicate discrimination and privacy rules, and some jurisdictions limit employer use of social media information. | Screen out protected characteristics, and use a clean-team or filtering protocol. |
| **Cross-border and localization** | Some countries restrict export of personal data or access to certain registries. | Use in-region researchers and counsel where required. |
| **Defamation** | Publishing unverified allegations can create liability. | Use neutral language, and report records as records. |

Anti-scraping and platform-terms law is unsettled in several jurisdictions and has produced differing court outcomes [Unverified for current status]. Counsel should approve automated collection.

#### 4.3 Protected Characteristics and Filtering

Background research can surface information about race, religion, health, family status, union membership, sexual orientation, and political views. Investigations should not use or record such data unless it is relevant and lawful. A practical control is a two-person model: a researcher collects, a reviewer filters protected or irrelevant information, and only the filtered set reaches decision-makers.

**Key Points**

- Public availability does not make collection lawful, proportionate, or free of data protection duties.
- Never obtain information by deception, unauthorized access, or unlawful pretexting.
- Treat every record as a lead until verified and matched to the correct identity.

---

### 5. Research Planning

#### 5.1 Defining Questions

Tie each research task to a hypothesis or decision.

| Question type | Example | Typical sources |
| --- | --- | --- |
| **Existence** | Is this vendor a real operating business? | Corporate registry, tax registration, premises, website history |
| **Identity** | Who is this person, and which records are theirs? | Identity databases, registries, professional licenses |
| **Ownership and control** | Who owns and controls the entity? | Registries, beneficial ownership records, filings |
| **Relationships** | Are the approver and vendor connected? | Address, phone, bank, officer, litigation, social records |
| **Financial capacity and lifestyle** | Do assets match known income? | Property, vehicles, vessels, aircraft, business interests |
| **History and integrity** | Prior fraud, litigation, sanctions, or regulatory action? | Court records, regulator databases, adverse media |
| **Reputation and conduct** | Public statements or conduct relevant to the allegation? | News, social media, publications |
| **Timeline** | When did an entity form, change officers, or relocate? | Registry histories, web archives, filing dates |

#### 5.2 Seed Identifiers

Collect and normalize identifiers before searching. Multiple identifiers reduce misidentification.

| Subject | Identifiers |
| --- | --- |
| **Individual** | Full name and variants, maiden and former names, transliterations, date of birth, addresses (current and past), national or tax ID where lawful, phone numbers, email addresses, usernames, employers, professional license numbers, associates |
| **Entity** | Legal name, trade names, former names, registration number, tax ID, registered and operating addresses, directors, shareholders, website and domains, bank accounts, phone numbers, industry codes |

#### 5.3 Name Variation Handling

Search for variants systematically:

- Spelling variants, nicknames, initials, and transposed order of given and family names
- Transliteration differences (for example, between Arabic, Cyrillic, Chinese, and Latin scripts)
- Diacritics and character normalization
- Honorifics, suffixes, and cultural naming conventions
- Phonetic equivalents (for example, Soundex or Double Metaphone for matching tools)

#### 5.4 Source Selection Matrix

Choose sources by information value, reliability, access barriers, and alerting risk.

| Source class | Value | Reliability | Alerting risk | Cost |
| --- | --- | --- | --- | --- |
| Official registries (company, land, courts) | High | High, for what they record | Low | Low to medium |
| Regulator and sanctions lists | High | High | Low | Low |
| Commercial data aggregators | Medium to high | Variable, stale entries common | Low | Medium to high |
| News and trade press | Medium | Variable by outlet | Low | Low |
| Social media | Medium | Self-reported, easily altered | Low to medium | Low |
| Web archives | Medium to high for history | Good for snapshots, incomplete coverage | Low | Low |
| Professional databases and licensing boards | Medium | High for licensed status | Low | Low |
| Human sources and field inquiries | High | Variable | High | High |

---

### 6. Public Record Categories

#### 6.1 Corporate and Registry Records

| Record | Typical content | Fraud examination use |
| --- | --- | --- |
| **Company registry filings** | Legal name, registration number, formation date, status, registered address, officers, share capital | Shell company indicators, nominee directors, rapid formation before first invoice |
| **Annual returns and financial statements** | Revenue, assets, liabilities, auditor | Capacity test. A vendor billing more than its reported revenue is a red flag. |
| **Charges and security interests** | Liens over assets | Financial stress and related lenders |
| **Officer and director histories** | Appointments, resignations, other directorships | Hidden relationships and serial shell formation |
| **Statutory addresses and registered agents** | Mass-registration addresses | Virtual office or formation agent addresses suggest limited operations |
| **Dissolutions and insolvency notices** | Strike-offs and liquidations | Vendor viability and phoenix company patterns |
| **Trademark and patent records** | Owners and filing dates | Verify claimed intellectual property |

Registry data usually reflects what was filed, not what is true. Filing agents and nominees can supply false or misleading information.

##### Shell company indicators

Common indicators, which are leads and not proof:

- Formation shortly before the first transaction with the entity
- Registered address shared with large numbers of other entities
- No website, or a website with generic or copied content
- No employees, premises, or independent customers evident
- Nominee directors or directors with many unrelated directorships
- Bank account in a different country from operations
- Business description inconsistent with invoices
- Minimal or no filed accounts

#### 6.2 Beneficial Ownership Records

Beneficial ownership transparency varies widely. Examples (status and access rules change [Unverified for current status]):

| Regime | Notes |
| --- | --- |
| **EU** | Registers established under anti-money laundering directives. The 2022 CJEU decision in *WM and Sovim SA* (C-37/20 and C-601/20) invalidated unrestricted public access, so access is now generally limited to persons demonstrating a legitimate interest, with details varying by Member State. |
| **UK** | Persons with significant control (PSC) register at Companies House, with reforms under the Economic Crime and Corporate Transparency Act 2023, including identity verification requirements being phased in. Overseas Entities register for foreign owners of UK property. |
| **United States** | The Corporate Transparency Act created beneficial ownership information reporting to FinCEN, but its scope was narrowed in 2025, with domestic reporting companies reported to be exempted. Current requirements [Unverified]. Access is restricted to authorized users. |
| **Other jurisdictions** | Many offshore and secrecy jurisdictions maintain limited or non-public registers. |

Ownership thresholds that define a beneficial owner (for example, 25 percent in many regimes, 10 percent in some) differ by regime, so a person below a threshold can still exercise control through other means.

#### 6.3 Real Property and Asset Records

| Asset | Record source | Information |
| --- | --- | --- |
| **Real estate** | Land registries, recorder and assessor offices | Owner, purchase price and date, mortgages, liens, transfers |
| **Vehicles** | Motor vehicle registries (restricted access in many places) | Registered owner and lienholder |
| **Vessels and aircraft** | Maritime and aviation registries | Owner, flag, registration history |
| **Securities holdings** | Regulatory filings for insiders and large holders | Insider ownership and transactions |
| **Intellectual property** | Patent and trademark offices | Owners and assignments |
| **Business interests** | Registries and filings | Directorships and shareholdings |

Property records support net worth and lifestyle analysis. Compare acquisition dates and prices with the subject's known legitimate income and the dates of the suspected scheme. Transfers to relatives or trusts shortly before or after the scheme period are leads.

#### 6.4 Litigation, Judgment, and Criminal Records

| Record type | Value | Cautions |
| --- | --- | --- |
| **Civil litigation dockets** | Prior fraud claims, contract disputes, collections | Name collisions, sealed or settled cases, partial coverage |
| **Judgments and liens** | Financial stress, creditors | Satisfied versus unsatisfied status |
| **Bankruptcy filings** | Asset and liability schedules | Statements made under penalty, useful for later comparison |
| **Criminal records** | Convictions and charges | Heavy legal limits on use, such as FCRA rules, expungement, rehabilitation laws, and employment restrictions |
| **Family court records** | Asset disclosures in divorce | Often sealed. Use only lawful access. |
| **Arbitration and administrative proceedings** | Disputes and awards | Frequently confidential |

Court record systems vary in completeness. Absence of a record in one court does not mean absence of litigation elsewhere. Query the right level of court and jurisdiction.

#### 6.5 Regulatory, Licensing, and Enforcement Records

- Securities regulators: enforcement actions, filings, and registered representative histories (for example, SEC, FINRA BrokerCheck, FCA register)
- Professional licensing boards: accountants, lawyers, brokers, engineers, and physicians, with disciplinary actions
- Industry regulators: banking, insurance, and healthcare exclusion lists
- Government contractor debarment lists
- Environmental, safety, and consumer protection enforcement records
- Tax authority public lists (for example, tax lien and delinquency lists)

#### 6.6 Sanctions, PEP, and Watchlists

| List type | Examples |
| --- | --- |
| **Sanctions** | OFAC SDN and consolidated lists, EU consolidated list, UK OFSI list, UN Security Council list |
| **Export control and denied parties** | US Commerce Department lists, equivalents |
| **Debarment** | World Bank and multilateral development bank debarment lists, government contractor exclusion lists |
| **PEP and adverse media** | Commercial screening databases and public sources |

Screening produces false positives. Resolve each potential match using multiple identifiers, such as full name, date of birth, nationality, and address. Record the reasoning for clearing or escalating each match. Lists change frequently, and a clean result applies only to the date of the search.

#### 6.7 Government Contracting and Procurement Records

Public procurement portals disclose awards, bidders, prices, and contract modifications. Useful tests include repeated awards to the same vendor, award values just below competitive thresholds, bid patterns suggesting rotation or cover bidding, and related bidders sharing addresses or officers.

---

### 7. Open Source Intelligence

#### 7.1 Source Types

| Source | Content | Cautions |
| --- | --- | --- |
| **News and media archives** | Reports of misconduct, events, and relationships | Variable accuracy, republished errors, paywalls |
| **Corporate websites and marketing** | Claims about staff, clients, capacity, and locations | Self-serving and easily altered |
| **Social media and professional networks** | Employment, associations, location, lifestyle | Self-reported, fake profiles, privacy settings |
| **Forums, blogs, and review sites** | Employee and customer experiences | Unverified, motivated posts |
| **Domain, DNS, and web infrastructure data** | Domain registration, hosting, shared infrastructure | Privacy-protected registrations, historical records may be incomplete |
| **Imagery and mapping** | Satellite and street-level imagery of premises | Imagery dates and coverage vary |
| **Job postings and recruiting profiles** | Company size, systems, and staffing | Indirect and sometimes inaccurate |
| **Conference, patent, and academic output** | Expertise claims and affiliations | Verify authorship |
| **Leaked or breached data** | Credentials, personal records | Legal and ethical risk, counsel approval required before any use [do not access without advice] |
| **Dark web and closed communities** | Illicit markets and chat | Specialist, legally sensitive, typically outsourced |

#### 7.2 Social Media Research Principles

- Use passive, logged and documented collection, with an approved research account if the platform's terms and law allow.
- Capture content with context: URL, account identifier, timestamp, and visible metadata. Profiles, posts, comments, and friend lists change or vanish.
- Verify account authenticity. Look for creation dates, activity patterns, cross-platform consistency, and photo reuse.
- Treat posts as statements by an account, then attribute the account to a person with independent corroboration.
- Avoid collecting material about unrelated third parties, minors, and protected characteristics.
- Respect jurisdictional limits on employer use of employee social media.

#### 7.3 Attribution of Accounts and Infrastructure

Attribution needs more than a name match. Evidence of linkage includes:

- Shared unique identifiers (phone number, email address, username reused across platforms)
- Photo and image matches with consistent context
- Content consistency (writing, topics, contacts) as supporting evidence only
- Corroboration from independent records or the subject's own admissions
- Shared domain registrant, hosting, or analytics identifiers for websites

Weak attribution (similar name, common username) should be reported as a possibility, not a finding.

#### 7.4 Imagery, Geolocation, and Chronolocation

Open imagery supports verification of locations and events.

- Compare visible landmarks, signage, terrain, and building features with maps and satellite imagery.
- Use shadow direction, sun angle, vegetation, and weather records to bound the time of day and season.
- Examine embedded metadata, if present (platforms often strip it), and treat it as supporting rather than conclusive.
- Reverse image search to find earlier appearances of an image, which can reveal staging, reuse, or fabrication.
- Check premises claims: a vendor reporting a manufacturing plant at an address that imagery shows as a residence or a mail drop is a lead.

Generative tools can now create or modify images and text convincingly, so image authenticity checks should be part of verification, and provenance should be sought from independent sources [Unverified for detection reliability].

#### 7.5 Web Archives and Historical Content

Archived snapshots show prior versions of web pages, which can reveal previous owners, changed claims, removed staff lists, or creation of a website just before a transaction. Archive coverage is partial and snapshot dates are specific, so absence of a snapshot is not evidence of absence of a page. Record the archive URL and capture time of each snapshot relied on.

#### 7.6 Domain and Website Analysis

| Check | What it reveals |
| --- | --- |
| Domain registration date | Whether a vendor's website postdates its claimed history |
| Registrant, registrar, and name servers | Links among sites, even when WHOIS is privacy-protected, through historical records |
| Hosting and IP address history | Shared infrastructure among supposedly unrelated sites |
| Email domain and mail server records | Whether a vendor uses a free email service or a domain linked to an employee |
| Site content reuse | Copied text or images suggest a template or fabricated business |
| Contact details | Shared phone numbers and addresses across entities |

---

### 8. Preservation and Documentation of Online Evidence

Online content changes or disappears, so capture must be immediate and well documented.

#### 8.1 Capture Practices

1. Capture the full page, not only a cropped section, with visible URL and date and time.
2. Save a rendered copy (PDF or image) and, where possible, an HTML or archive file (such as a WARC) that preserves structure.
3. Record the exact URL, retrieval date and time with time zone, tool used, and researcher identity.
4. Hash each captured file and store it with a manifest.
5. Capture a sequence of pages for threads, profiles, and linked content.
6. Use a documented, clean research environment, and note any account or VPN used.
7. Keep original captures unaltered, and annotate working copies only.

Third-party capture and notarization services can supply independent attestation of what a page displayed at a time. Acceptance varies by forum.

**Example**

```python
import hashlib
import json
from datetime import datetime, timezone
from pathlib import Path


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def log_capture(case_id, url, file_path, researcher, tool, notes="", log_file="capture_log.jsonl"):
    p = Path(file_path)
    entry = {
        "case_id": case_id,
        "url": url,
        "file": p.name,
        "sha256": sha256_file(p),
        "captured_at_utc": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "researcher": researcher,
        "tool": tool,
        "notes": notes,
    }
    with open(log_file, "a", encoding="utf-8") as f:
        f.write(json.dumps(entry) + "\n")
    return entry


if __name__ == "__main__":
    # Illustrative use: the capture file must already exist on disk
    example = Path("apex_homepage_2026-11-17.pdf")
    example.write_bytes(b"placeholder content for illustration only")
    entry = log_capture(
        case_id="INV-2026-052",
        url="https://example.com/",
        file_path=example,
        researcher="Analyst D",
        tool="Browser print to PDF",
        notes="Homepage as displayed; no login used",
    )
    print(json.dumps(entry, indent=2))
```

**Output** (illustrative, hash and timestamp vary):



```
{
  "case_id": "INV-2026-052",
  "url": "https://example.com/",
  "file": "apex_homepage_2026-11-17.pdf",
  "sha256": "<64 hex characters>",
  "captured_at_utc": "2026-11-17T09:12:44+00:00",
  "researcher": "Analyst D",
  "tool": "Browser print to PDF",
  "notes": "Homepage as displayed; no login used"
}
```

**Design notes:**

- The script records a log entry for an existing file. It does not itself capture a web page, so pair it with a documented capture method.
- Store logs and captures in access-controlled, write-once or audit-logged storage.
- A log entry supports, and does not replace, the examiner's contemporaneous notes.

#### 8.2 Research Log Fields

| Field | Content |
| --- | --- |
| Date and time | With time zone |
| Researcher | Name or ID |
| Source and tool | Registry, database, search engine, platform |
| Query | Exact terms, filters, and date limits |
| Result | Hits, no hits, and counts |
| Identifiers matched or excluded | Reasoning for match decisions |
| Evidence references | File names and hashes |
| Follow-up | New seeds and open questions |

Record negative results. "No registry record found for entity X under name variants A, B, and C as of this date" is evidence of search diligence.

---

### 9. Identity and Entity Resolution

#### 9.1 The Misidentification Problem

Common names, shared birth years, and recycled addresses produce false matches. A damaging record attached to the wrong person can harm an innocent individual and compromise the investigation. Require a defined number of independent matching identifiers before attribution.

#### 9.2 Match Scoring

An illustrative scoring approach assigns weights to identifier agreement.

| Identifier | Match weight (illustrative) |
| --- | --- |
| Full legal name (exact) | 2 |
| Date of birth | 4 |
| National or tax ID | 6 |
| Current or past address | 3 |
| Phone number | 3 |
| Email address | 3 |
| Employer or business affiliation | 2 |
| Middle name or initial | 1 |
| Known associate or relative | 2 |

$$S = \sum_{k} w_k \cdot m_k, \quad m_k \in \{-1, 0, +1\}$$

where $m_k = +1$ if identifier $k$ matches, $0$ if one side is missing, and $-1$ if the identifiers conflict.

| Score | Interpretation (heuristic) |
| --- | --- |
| 10 or more | Probable match, verify with an independent source |
| 6 to 9 | Possible match, seek additional identifiers |
| Below 6 | Do not attribute |

Weights and cutoffs are internal heuristics and should be calibrated to data quality. A single strong unique identifier (such as a government-issued ID number) can outweigh several weak ones, and conflicting strong identifiers should block a match.

**Example**

```python
import re
import unicodedata
from difflib import SequenceMatcher

WEIGHTS = {
    "name": 2, "dob": 4, "tax_id": 6, "address": 3,
    "phone": 3, "email": 3, "employer": 2,
}


def norm(text: str) -> str:
    text = unicodedata.normalize("NFKD", text or "")
    text = "".join(c for c in text if not unicodedata.combining(c))
    return re.sub(r"[^a-z0-9 ]", "", text.lower()).strip()


def similar(a: str, b: str) -> float:
    return SequenceMatcher(None, norm(a), norm(b)).ratio()


def compare(field: str, a, b) -> int:
    """Return +1 match, 0 missing, -1 conflict."""
    if not a or not b:
        return 0
    if field == "name":
        return 1 if similar(a, b) >= 0.90 else -1
    if field in ("address", "employer"):
        return 1 if similar(a, b) >= 0.85 else -1
    return 1 if norm(a) == norm(b) else -1


def score(rec_a: dict, rec_b: dict):
    total, detail = 0, {}
    for field, w in WEIGHTS.items():
        m = compare(field, rec_a.get(field), rec_b.get(field))
        detail[field] = m
        total += w * m
    return total, detail


if __name__ == "__main__":
    subject = {
        "name": "Jose A. Ramirez", "dob": "1978-04-12",
        "address": "14 Harbor Lane, Springfield",
        "phone": "5550142", "email": "", "employer": "Meridian Industrial",
        "tax_id": "",
    }
    candidate_1 = {
        "name": "José A Ramirez", "dob": "1978-04-12",
        "address": "14 Harbour Lane Springfield",
        "phone": "5550142", "email": "jramirez@example.com",
        "employer": "Meridian Industrial", "tax_id": "",
    }
    candidate_2 = {
        "name": "Jose Ramirez", "dob": "1981-09-30",
        "address": "820 Oak Street, Riverton",
        "phone": "", "email": "", "employer": "Greenfield Foods",
        "tax_id": "",
    }
    for label, cand in (("candidate_1", candidate_1), ("candidate_2", candidate_2)):
        s, d = score(subject, cand)
        print(label, "score =", s, d)
```

**Output** (illustrative, the exact string-similarity ratios depend on the library's matching):



```
candidate_1 score = 14 {'name': 1, 'dob': 1, 'tax_id': 0, 'address': 1, 'phone': 1, 'email': 0, 'employer': 1}
candidate_2 score = -9 {'name': 1, 'dob': -1, 'tax_id': 0, 'address': -1, 'phone': 0, 'email': 0, 'employer': -1}
```

Candidate 1 agrees on name, date of birth, address, phone, and employer, so it is a probable match that still needs independent verification. Candidate 2 shares only a name and conflicts on date of birth, address, and employer, so it must not be attributed.

**Design notes:**

- The thresholds in the code (0.90 and 0.85 string similarity) are illustrative and need tuning to the data.
- Fuzzy matching helps with typos and transliteration but also creates false positives, so a human reviews every proposed match.
- Do not run unlawfully obtained identifiers (such as government ID numbers) through scripts without a lawful basis.

#### 9.3 Entity Resolution for Companies

- Match on registration number first, then legal name, address, officers, and tax ID.
- Normalize legal suffixes (Ltd, LLC, GmbH, S.A.) and abbreviations.
- Account for name changes, mergers, and re-registrations, which can hide history.
- Treat shared addresses carefully, since formation agents and shared office buildings host many unrelated entities.

---

### 10. Link and Network Analysis

Link analysis maps relationships among people, entities, addresses, accounts, and events. It converts scattered records into a structure that shows overlaps and hubs.

#### 10.1 Graph Construction

- **Nodes:** persons, companies, addresses, phone numbers, emails, bank accounts, domains, properties.
- **Edges:** employment, directorship, ownership, shared address, shared contact detail, payment, litigation party, family relationship.
- Attach a source reference and confidence to every edge.

```mermaid
graph LR
    P1["Procurement manager"] -- "approver for" --> V1["Apex Facilities Ltd"]
    V1 -- "registered address" --> A1["14 Harbor Lane"]
    P2["Manager's relative"] -- "resides at" --> A1
    P2 -- "sole director" --> V1
    V1 -- "bank account" --> B1["Account ending 4471"]
    B1 -- "transfer 6,000" --> B2["Account ending 9902"]
    B2 -- "held by" --> P3["Manager's spouse"]
    P1 -- "married to" --> P3
```

#### 10.2 Analytical Measures

Degree centrality counts the direct connections of a node $v$:

$$C_D(v) = \deg(v)$$

Betweenness centrality measures how often a node lies on shortest paths between other nodes:

$$C_B(v) = \sum_{s \neq v \neq t} \frac{\sigma_{st}(v)}{\sigma_{st}}$$

where $\sigma_{st}$ is the number of shortest paths from $s$ to $t$ and $\sigma_{st}(v)$ is the number that pass through $v$.

**Interpretation:** High-degree address nodes may indicate a shared office building or formation agent, which is often benign. A person with high betweenness bridging otherwise separate vendor clusters may be a broker, an agent, or a collusion point. These measures are screening aids and need verification.

**Example**

```python
from collections import defaultdict
from itertools import combinations

# Edges: (node_a, node_b, relationship, source_ref)
edges = [
    ("Manager", "Apex Facilities", "approves", "EV-0108"),
    ("Relative", "Apex Facilities", "director", "REG-0012"),
    ("Apex Facilities", "14 Harbor Lane", "registered_address", "REG-0012"),
    ("Relative", "14 Harbor Lane", "resides", "REC-0033"),
    ("Apex Facilities", "Acct 4471", "bank_account", "BNK-0007"),
    ("Acct 4471", "Acct 9902", "transfer", "BNK-0009"),
    ("Spouse", "Acct 9902", "holder", "BNK-0009"),
    ("Manager", "Spouse", "married", "REC-0041"),
]

adj = defaultdict(set)
for a, b, rel, src in edges:
    adj[a].add(b)
    adj[b].add(a)

degree = {n: len(nb) for n, nb in adj.items()}


def shortest_path_length(start, goal):
    """Breadth-first search; returns edge count or None."""
    if start == goal:
        return 0
    seen, frontier, dist = {start}, [start], 0
    while frontier:
        dist += 1
        nxt = []
        for node in frontier:
            for nb in adj[node]:
                if nb == goal:
                    return dist
                if nb not in seen:
                    seen.add(nb)
                    nxt.append(nb)
        frontier = nxt
    return None


print("Degree:", dict(sorted(degree.items(), key=lambda kv: -kv[1])))
print("Manager -> Acct 9902 hops:", shortest_path_length("Manager", "Acct 9902"))
print("Manager -> Apex Facilities hops:", shortest_path_length("Manager", "Apex Facilities"))
```

**Output**



```
Degree: {'Apex Facilities': 4, 'Manager': 2, 'Relative': 2, '14 Harbor Lane': 2, 'Acct 4471': 2, 'Acct 9902': 2, 'Spouse': 2}
Manager -> Acct 9902 hops: 2
Manager -> Apex Facilities hops: 1
```

The vendor node has the highest degree, as expected for the central entity. The manager reaches the downstream account in two hops through the spouse. The direct approval edge and the indirect payment edge together are the pattern to investigate, and each edge requires its source record to be verified.

---

### 11. Source Evaluation and Verification

#### 11.1 Source Reliability and Information Credibility

A common intelligence convention grades the source and the information separately, for example with a letter scale for source reliability and a number scale for information credibility. A simplified internal scheme:

| Source grade | Meaning |
| --- | --- |
| **A** | Official or primary source with strong integrity controls |
| **B** | Generally reliable source with occasional errors |
| **C** | Mixed or unknown reliability |
| **D** | Unreliable, anonymous, or motivated source |

| Information grade | Meaning |
| --- | --- |
| **1** | Confirmed by independent sources |
| **2** | Probably true, consistent with other information |
| **3** | Possibly true, not yet corroborated |
| **4** | Doubtful or contradicted |

A record graded B2 (generally reliable source, probably true information) carries different weight than D3. Apply grades to each fact in the research file and update them as corroboration arrives.

#### 11.2 Verification Techniques

- **Triangulate** with at least one independent source before relying on an adverse fact.
- **Go to the primary record.** A database summary of a court case is a lead, while the docket entry or judgment is evidence.
- **Check dates.** Stale data, such as old addresses or former employers, causes false links.
- **Check jurisdiction and record type.** A name match in the wrong court proves nothing.
- **Test plausibility.** Does the information fit the timeline and other known facts?
- **Look for circular reporting.** Multiple articles can all derive from one original claim.
- **Consider motive.** Competitors, disgruntled employees, and short sellers can publish selectively. A motive does not make information false, but it calls for corroboration.

#### 11.3 Bias Controls

| Bias | Risk in research | Countermeasure |
| --- | --- | --- |
| **Confirmation bias** | Searching until the expected link is found | Define disconfirming searches in advance, such as legitimate customers and operations |
| **Anchoring** | Over-weighting the first result | Re-evaluate at checkpoints |
| **Availability bias** | Over-weighting vivid news items | Use base rates and structured checklists |
| **Name-match bias** | Treating similar names as the same person | Require multiple identifiers |
| **Selection bias** | Only using sources that happen to be easy | Document sources considered and skipped |
| **Stereotyping** | Inferring risk from ethnicity, nationality, or religion | Use conduct-based indicators and a filtering protocol |

#### 11.4 Corroboration Strength

Independent items compound. With likelihood ratios $LR_i$ for independent evidence items and prior odds $O_0$:

$$O_n = O_0 \times \prod_{i=1}^{n} LR_i$$

**Example:** For a hypothesis that a vendor is a shell entity, prior odds are $0.25$ (probability 0.20). Registry data shows the vendor formed 12 days before its first invoice (judgmental $LR = 3$). Imagery shows the registered address is a residence ($LR = 2.5$). No independent customer references are found after a defined search ($LR = 2$).

$$O_3 = 0.25 \times 3 \times 2.5 \times 2 = 3.75 \qquad P = \frac{3.75}{4.75} \approx 0.789$$

**Interpretation [Inference]:** The likelihood ratios are professional judgments, and the items may not be independent (a vendor that formed recently may also lack references for that reason alone). The calculation illustrates how corroboration accumulates, and it is not a legal threshold.

---

### 12. Cross-Border and Non-English Research

#### 12.1 Practical Challenges

| Challenge | Approach |
| --- | --- |
| **Registry access and language** | Use local-language searches and local researchers where appropriate. Understand registry naming and numbering systems. |
| **Transliteration** | Search each plausible transliteration. Record the original script form. |
| **Coverage differences** | Some countries have no central registry, limited court records, or fee-based and in-person access only. |
| **Naming conventions** | Patronymics, multiple family names, and name order differ across cultures. |
| **Data protection and secrecy** | Access to individual records can be restricted, and onward transfer of personal data can be regulated. |
| **Reliability of records** | Record accuracy and corruption risk vary. Corroborate registry facts from independent sources where possible. |
| **Date formats and calendars** | Use unambiguous formats and note non-Gregorian calendars. |
| **Machine translation** | Useful for triage, but use qualified translators for key evidence and note the translation method in the file. |

#### 12.2 Offshore and Secrecy Jurisdictions

Entities in low-transparency jurisdictions may reveal little through registries. Alternative angles include:

- Banking intermediaries and correspondent relationships revealed in payment records
- Registered agent and formation agent identification
- Leaked-document databases published by journalists, handled with counsel advice about legality and reliability
- Litigation and enforcement records in other countries where the entity operated
- Directors who also appear in better-regulated jurisdictions

Government-to-government and legal process routes (mutual legal assistance, letters rogatory) are slower but may be the only way to obtain certified records.

---

### 13. Background Research Levels and Product Design

Research depth should match the risk and the decision.

| Level | Scope | Typical sources | Typical use |
| --- | --- | --- | --- |
| **Level 1: Identity and screening** | Identity verification, sanctions and PEP screening, adverse media headline scan | Lists, registries, news search | Initial triage of a subject or vendor |
| **Level 2: Standard background** | Level 1 plus corporate affiliations, litigation, regulatory history, property, licenses | Registries, court records, regulators, commercial databases | Preliminary inquiry on an employee or vendor |
| **Level 3: Enhanced** | Level 2 plus beneficial ownership tracing, financial capacity, social media and web archive review, imagery, network analysis | Above plus OSINT, local researchers | Full examination, material allegations |
| **Level 4: Investigative** | Level 3 plus human inquiries, certified records, foreign sources, forensic imaging of open-web evidence | Above plus legal process | Litigation support, asset recovery |

Move up a level only when the allegation, risk, and legal review justify it.

#### 13.1 Typical Red Flags in Vendor and Counterparty Research

| Red flag | Why it matters |
| --- | --- |
| Entity formed shortly before first transaction | Possible purpose-built conduit |
| Shared address, phone, or bank account with an employee | Possible related-party scheme |
| Officer or owner shares a surname or address with an employee | Possible undisclosed relationship |
| Reported revenue far below billings to the client | Billing exceeds capacity |
| Business description inconsistent with invoices | Possible fictitious billing |
| Multiple unrelated entities with identical directors or addresses | Possible serial shell formation |
| Adverse regulatory or sanctions history | Compliance exposure |
| No verifiable premises, staff, or independent customers | Possible shell |
| Website created recently or reusing content | Possible façade |
| Payments routed to a third country unrelated to operations | Possible layering |

These are indicators to test, and many legitimate small businesses show one or two of them.

#### 13.2 Lifestyle and Capacity Analysis

Public records can test whether a subject's visible assets align with known income. A simple screening comparison:

$$\text{Unexplained asset value} = \sum \text{Assets acquired in period} - \left(\text{Known net income} - \text{Estimated living costs}\right)$$

This is a screening calculation, not proof of illicit income. Gifts, inheritances, loans, spousal income, and prior savings are legitimate explanations that must be evaluated. A formal net worth analysis (covered in a separate topic) is the proper tool for evidentiary use.

---

### 14. Reporting Research Findings

#### 14.1 Report Principles

- State the question, sources searched, search dates, identifiers used, and limitations.
- Report facts as records ("The registry shows...") and not as conclusions about conduct.
- Separate verified, probable, and unverified information using the grading scheme.
- Include search diligence for negative results.
- Identify identity-match confidence and the basis for it.
- Exclude irrelevant personal and protected information.
- Provide source references and capture hashes for key items.
- Avoid speculation and accusatory language.

#### 14.2 Research Memorandum Template

```yaml
research_memo:
  case_id: "INV-2026-052"
  prepared_by: "Analyst D"
  reviewed_by: "Lead Examiner"
  date: "2026-11-18"
  directed_by_counsel: true
  question: "Is Apex Facilities Ltd an independent operating business, and is it connected to the procurement manager?"
  identifiers_used:
    entity: ["Apex Facilities Ltd", "Reg. No. 0012345", "14 Harbor Lane"]
    individuals: ["Procurement manager (name withheld in this template)"]
  sources_searched:
    - "National company registry (filings, officers, history)"
    - "Land registry (address ownership)"
    - "Civil court and bankruptcy dockets"
    - "Sanctions and debarment lists"
    - "Web archive and domain history"
    - "News and adverse media (English and local language)"
  findings:
    - fact: "Company incorporated 12 days before first invoice to the client"
      source: "REG-0012"
      grade: "A1"
    - fact: "Sole director shares surname and registered address with the manager's immediate family member"
      source: "REG-0012, REC-0033"
      grade: "B2"
    - fact: "Website first archived 9 days after incorporation, generic content"
      source: "ARC-0004"
      grade: "B2"
    - fact: "No sanctions or debarment matches"
      source: "SCR-0002 (search date 2026-11-18)"
      grade: "A1"
    - fact: "No independent customer references located after defined search"
      source: "Search log SL-0019"
      grade: "C3"
  identity_match_confidence:
    director_matched_to_manager_relative: "Possible, needs corroboration"
  limitations:
    - "Registry shows filings only; accuracy depends on filers"
    - "Social media accounts not attributed pending corroboration"
  next_steps:
    - "Obtain certified registry extract"
    - "Request bank confirmation through counsel"
    - "Interview process owners before approaching the subject"
```

---

### 15. Worked Example: Vendor Existence and Relationship Research

**Scenario:** An analytics test flags 14 invoices from "Apex Facilities Ltd" clustered just below an approval limit. The preliminary inquiry needs to know whether Apex is a genuine, independent business and whether it is connected to the approving manager. Research is limited to lawful, passive sources. The examiner works at the direction of counsel.

**Step 1: Seeds and legal check**

Seeds are the vendor's legal name, registration number, remittance address, bank account (from the client's own vendor master), and the approver's name. Counsel confirms that the research uses only public sources and the client's own records, with no pretexting and no contact with the vendor or the manager.

**Step 2: Registry research**

| Finding | Source grade |
| --- | --- |
| Incorporated 12 days before the first invoice | A1 |
| One director and one shareholder, the same person | A1 |
| Filed accounts: none yet due | A1 |
| Registered address is a two-family residence | B2 (cross-checked with land records and imagery) |

**Step 3: Identity resolution**

The director's name matches that of a relative named in the manager's own emergency-contact record. Applying the match scoring approach, the director and relative record agree on full name (2), address (3), and date of birth from the client's HR file compared with a registry-stated birth month and year (a partial agreement, treated as 2 for illustration), giving a score of 7. That is a possible match, so the team seeks one more independent identifier, such as the relative's telephone number from the vendor master and the HR file, before attributing the connection.

**Step 4: Open source and web research**

| Check | Result |
| --- | --- |
| Web archive | First snapshot is 9 days after incorporation. Content is generic, with stock imagery. |
| Domain registration | Domain registered 3 days before incorporation, with privacy protection. |
| Social and professional networks | No company page located. Director's personal profile lists an unrelated full-time job. |
| News and adverse media | No hits under name variants in English and the local language. |
| Imagery | Satellite and street-level imagery show a residence with no signage, no loading area, and no visible business activity. |
| Customer references | A targeted search for other customers finds none. |

**Step 5: Screening**

Sanctions, debarment, and PEP screens return no matches, with the search date recorded. Court and bankruptcy dockets show no records for the entity or director.

**Step 6: Link analysis**

The graph in Section 10.1 shows the manager as approver, the relative as director, a shared address with the relative's residence, and the vendor's bank account. Bank tracing (which relies on records obtained by the client or through legal process, not on public sources) later extends the graph to the spouse's account.

**Step 7: Corroboration estimate**

Prior odds for the shell-vendor hypothesis are $0.25$. Evidence items:

| Evidence | Judgmental $LR$ |
| --- | --- |
| Formation 12 days before first invoice | 3 |
| Residential registered address with no business indicators | 2.5 |
| No independent customers found after defined search | 2 |
| Domain registered before incorporation, generic site | 1.5 |

$$O_4 = 0.25 \times 3 \times 2.5 \times 2 \times 1.5 = 5.625 \qquad P = \frac{5.625}{6.625} \approx 0.849$$

**Interpretation [Inference]:** The result is a ranking aid. The ratios are judgmental and partially dependent. A small home-based consulting start-up could produce several of the same indicators, so the research report states the facts and the confidence grades, and the team treats the shell hypothesis and the legitimate small business hypothesis as both still open until delivery evidence and bank tracing are obtained.

**Step 8: Reporting and next steps**

The research memo records identity-match confidence as "possible," lists limitations, and recommends certified registry extracts, a bank confirmation through counsel, tests of delivery evidence, and witness interviews before any approach to the subject. Findings update the hypothesis register and feed the evidence collection plan.

---

### 16. Common Pitfalls

- Treating a name match as an identity match
- Relying on aggregator summaries instead of the primary record
- Using stale addresses, employers, or records without checking dates
- Assuming that no record found means no record exists, without checking the right court, registry, and name variants
- Failing to preserve web content that later changes or disappears
- Capturing screenshots without URL, time, hash, or method
- Using pretexting, false personas, or unauthorized access that creates legal exposure and taints evidence
- Using leaked or hacked data without counsel's advice
- Ignoring data protection duties because information is public
- Collecting and circulating protected characteristics or unrelated third-party data
- Alerting the subject through contact, platform view notifications, or careless inquiries
- Over-trusting registry data, which reflects filings and not truth
- Treating shell indicators or lifestyle indicators as proof
- Relying on circular reporting that traces to a single unverified claim
- Using unqualified machine translation for key evidence
- Not recording negative search results and search diligence
- Stating conclusions about conduct instead of reporting records and confidence levels
- Letting research drift beyond scope and proportionality

---

### 17. Checklist

1. Confirm the research questions, authority, and legal and privacy constraints, with counsel's direction where needed.
2. Collect and normalize seed identifiers, including name variants and transliterations.
3. Select sources by value, reliability, and alerting risk, starting with passive and official sources.
4. Maintain a research log recording queries, dates, results, and negative results.
5. Capture and hash online evidence at the time of retrieval, with URL, time zone, tool, and researcher.
6. Resolve identities with multiple independent identifiers, and record match reasoning.
7. Check corporate, beneficial ownership, property, litigation, regulatory, licensing, sanctions, PEP, and adverse media records as relevant.
8. Examine web archives, domains, infrastructure, imagery, and social media passively, attributing accounts only with corroboration.
9. Grade sources and information, and seek independent corroboration for every adverse or critical fact.
10. Build a link graph with sourced edges, and treat centrality results as leads.
11. Filter protected and irrelevant information, and limit access to the filtered set.
12. Apply cross-border, language, and registry-access constraints, using local professionals where needed.
13. Test disconfirming explanations, not only confirming ones.
14. Report records as records, with confidence levels, limitations, and source references.
15. Feed findings into the hypothesis register, collection plan, and interview strategy.
16. Retain and dispose of research data per policy, legal hold, and privacy law.

---

**Conclusion**

Public records, OSINT, and background research give a fraud examination its earliest, lowest-risk, and often most independent evidence. Done well, they verify whether counterparties exist, reveal ownership and relationships, test lifestyle and capacity, screen for sanctions and misconduct, and direct later collection and interviews, all without alerting the subject. Done poorly, they misidentify people, rely on stale or unreliable records, break privacy and computer misuse laws, and lose volatile online evidence. The discipline rests on lawful and proportionate collection, rigorous identity resolution, immediate preservation with hashes and logs, graded and corroborated sources, deliberate testing of benign explanations, and neutral reporting that presents records and confidence levels rather than conclusions about guilt.

**Related Topics**

- Investigation planning and scope
- Evidence collection and document review strategy
- Beneficial ownership transparency and shell company analysis
- Sanctions, PEP, and adverse media screening
- Net worth, expenditures, and lifestyle analysis methods
- Forensic data analytics and master data matching
- Link analysis and network visualization
- Digital forensics and web evidence preservation
- Data privacy and cross-border transfer constraints
- Bank records analysis and funds tracing
- Interviewing techniques and Upjohn warnings
- Third-party due diligence and vendor risk management