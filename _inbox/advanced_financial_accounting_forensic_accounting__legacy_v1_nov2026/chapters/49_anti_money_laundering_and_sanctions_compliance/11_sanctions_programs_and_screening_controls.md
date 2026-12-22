## Sanctions Programs and Screening Controls


### Overview

**Economic sanctions** are legally binding restrictions imposed by governments or international bodies on named persons, entities, vessels, sectors, or whole jurisdictions. They are used to advance foreign policy and national security goals, and they usually prohibit dealing in property or financial services involving the target. In the United States the primary administrator and enforcer is the **Office of Foreign Assets Control (OFAC)** of the Treasury Department. Comparable authorities include the UN Security Council, the European Union, the UK's Office of Financial Sanctions Implementation (OFSI), and national bodies in most major financial centers.

A **sanctions compliance program (SCP)** is the set of governance, risk assessment, screening, investigation, reporting, testing, and training controls an organization uses to avoid prohibited dealings. **Screening controls** are the technical and procedural core of an SCP. They compare customer, counterparty, transaction, and asset data against sanctions lists and ownership logic, and they manage the resulting alerts.

**Key Points**

- Sanctions are **prohibitions**, not risk-based reporting duties. A single dealing with a blocked person can be a violation regardless of the amount.
- U.S. civil liability is **strict**: lack of knowledge is not a defense, though it is a mitigating factor in penalty determination.
- Name screening alone is not enough. Ownership, control, geography, vessels, trade documents, and evasion patterns must also be addressed.
- Forensic accountants encounter sanctions work in lookbacks, investigations of evasion networks, penalty-exposure analysis, and testing of screening effectiveness.

---

### Sanctions Compared with Anti-Money Laundering

| Dimension | Sanctions compliance | AML / BSA compliance |
| --- | --- | --- |
| Core objective | Prevent dealings with prohibited parties, places, or activities | Detect and report illicit funds and suspicious behavior |
| Legal standard | Binary prohibitions; strict liability for U.S. civil violations | Risk-based program; reporting on knowledge, suspicion, or reason to suspect |
| Materiality | No de minimis threshold for a prohibited dealing | Dollar thresholds apply to many reports |
| Primary lists | SDN and other government lists | No single list; risk-based monitoring |
| Typical action | Block or reject, then report to the authority | File a SAR or CTR |
| Main regulator | OFAC (U.S.), OFSI (UK), EU member-state authorities | FinCEN and federal banking regulators |
| Key control | Screening, ownership analysis, license management | Customer due diligence, transaction monitoring |

The two disciplines overlap. Evasion of sanctions is a money laundering predicate in many jurisdictions, and suspicious activity connected to sanctions can also trigger SAR obligations. A report filed with OFAC does not automatically replace a SAR. FinCEN guidance addresses when an OFAC blocking report may satisfy the SAR requirement and when additional suspicious facts require a separate SAR, so confirm the current guidance for each fact pattern.

---

### Sanctions Authorities and Program Types

#### U.S. Statutory Basis

- **International Emergency Economic Powers Act (IEEPA)**, 50 U.S.C. §§1701–1706: the main authority for most programs, activated by executive orders declaring a national emergency.
- **Trading with the Enemy Act (TWEA)**, 50 U.S.C. §4301 et seq.: underpins the Cuba program.
- **Program-specific statutes**: for example the Foreign Narcotics Kingpin Designation Act, the Antiterrorism and Effective Death Penalty Act, and the Countering America's Adversaries Through Sanctions Act (CAATSA).
- **Regulations**: OFAC publishes program regulations in 31 C.F.R. Chapter V, with general rules in Part 501.

#### Program Categories

| Category | How it works | Examples |
| --- | --- | --- |
| Comprehensive (jurisdiction-based) | Broad prohibitions on most dealings with a country or region | Cuba, Iran, North Korea, certain regions of Ukraine. The list changes, so verify the current OFAC program list. |
| List-based (targeted) | Assets of named persons are blocked and dealings prohibited | Counter-terrorism, counter-narcotics, Global Magnitsky, cyber-related, Russia-related |
| Sectoral or menu-based | Restricts specific activities or financing with named entities rather than a full block | Sectoral Sanctions Identifications (SSI) List, Non-SDN Menu-Based Sanctions List |
| Secondary sanctions | Penalties on non-U.S. persons for specified dealings with targeted parties | Certain Iran-, Russia-, and North Korea-related authorities |
| Correspondent account restrictions | Prohibits or conditions U.S. correspondent or payable-through accounts for named foreign banks | CAPTA List |

#### Major Multilateral and National Regimes

| Authority | Instrument | Notes |
| --- | --- | --- |
| United Nations | Security Council resolutions and committee lists | Member states implement through domestic law |
| European Union | Council Regulations and Decisions | Binding on EU persons and EU-nexus business; ownership and control tests differ from the U.S. 50 Percent Rule |
| United Kingdom | Sanctions and Anti-Money Laundering Act 2018; OFSI for financial sanctions | Strict civil liability for OFSI breaches |
| Canada, Australia, Switzerland, others | National special economic measures or autonomous sanctions legislation | Often align with, but do not duplicate, U.S. and EU lists |

OFAC and OFSI published a joint comparative guidance on June 23, 2026 setting out similarities and differences between the U.S. and UK regimes. The guidance underscores that the two regimes apply beyond their national borders and that their 50 percent ownership rules differ in material ways, so screening that addresses only one regime leaves the other exposure unmanaged. [natlawreview](https://natlawreview.com/article/ofac-and-ofsi-publish-joint-guidance-us-and-uk-sanctions-0)[windward](https://windward.ai/blog/what-the-new-ofac-ofsi-guide-means-for-maritime-compliance/)

---

### Legal Framework, Jurisdiction, and Liability

#### Who Must Comply (U.S. Programs)

- U.S. citizens and permanent residents wherever located.
- Entities organized under U.S. law, including their foreign branches.
- Any person physically in the United States.
- For certain programs (for example Cuba and Iran), foreign entities owned or controlled by U.S. persons.
- Non-U.S. persons who **cause** a violation, for example by routing a prohibited payment through a U.S. bank, or who facilitate prohibited dealings by U.S. persons.
- Non-U.S. persons exposed to **secondary sanctions** under specific authorities.

#### Strict Liability

U.S. civil enforcement does not require proof of intent. Both OFAC and OFSI apply strict liability for sanctions violations, with OFSI's strict liability applying to breaches occurring after June 15, 2022. Criminal liability under IEEPA requires willfulness. [dlapiper](https://www.dlapiper.com/en-at/insights/publications/2026/07/ofac-and-ofsi-publish-joint-comparative-guidance-on-us-and-uk-sanctions)

#### Penalties, Limitations Period, and Recordkeeping

- **Civil penalty ceiling (IEEPA)**: the January 2025 adjustment set the maximum at $377,700 per violation, or twice the transaction value that is the basis of the violation. OMB announced in April 2026 that there would be no annual inflation adjustment to federal civil monetary penalties for calendar year 2026, so this figure should be confirmed against the current Federal Register before use. [govinfo](https://www.govinfo.gov/content/pkg/FR-2025-01-29/html/2025-01633.htm)[bakermckenzie](https://sanctionsnews.bakermckenzie.com/category/ofac/civil-monetary-penalties/)
- **Criminal penalties (IEEPA, willful violations)**: up to $1 million per violation and up to 20 years of imprisonment for individuals, plus forfeiture exposure.
- **Statute of limitations**: legislation in April 2024 raised the limitation period for civil and criminal IEEPA and TWEA violations from five to ten years. OFAC guidance indicates that the ten-year period applies to violations that were not already time-barred when the law was enacted, which in practice means violations after April 24, 2019. [mondaq](https://www.mondaq.com/unitedstates/export-controls-trade-investment-sanctions/1607144/us-treasury-extends-recordkeeping-requirement-for-economic-sanctions-compliance-to-10-years)[lexblog](https://www.lexblog.com/?p=2943234)
- **Recordkeeping**: OFAC extended certain recordkeeping requirements from five to ten years to align with the new limitation period. The final rule took effect on March 21, 2025, following an interim version effective March 12, 2025. Records of sanctions-relevant transactions, screening decisions, licenses, and blocked property should be retained for at least ten years. [aba](https://bankingjournal.aba.com/2025/03/ofac-finalizes-rule-extending-time-limit-for-keeping-certain-foreign-transaction-records)[gtlaw](https://www.gtlaw.com/ja/insights/2025/4/us-treasury-extends-recordkeeping-requirement-for-economic-sanctions-compliance-to-10-years)

#### Enforcement Guidelines and Base Penalties

OFAC's Economic Sanctions Enforcement Guidelines (31 C.F.R. Part 501, Appendix A) set out how OFAC resolves cases. OFAC may close a matter without action, issue a cautionary letter, make a finding of violation, or impose a civil monetary penalty. Two threshold questions drive the base penalty:

1. Is the case **egregious**? Factors include willful or reckless conduct, awareness of the conduct, harm to program objectives, and the individual characteristics of the subject person.
2. Was there a **voluntary self-disclosure (VSD)** before OFAC learned of the apparent violation?

| Case type | Base penalty (IEEPA) |
| --- | --- |
| Non-egregious, VSD | One-half of the transaction value, capped at one-half of the statutory maximum |
| Non-egregious, no VSD | Applicable schedule amount, capped at the statutory maximum |
| Egregious, VSD | One-half of the applicable statutory maximum |
| Egregious, no VSD | The applicable statutory maximum |

OFAC then adjusts the base penalty using the General Factors in the Guidelines: willfulness or recklessness, awareness, harm, individual characteristics, compliance program quality, remedial response, cooperation, timing, other enforcement action, and the future compliance and deterrent effect. Factor K covers other relevant considerations, including conflicts of law.

**Example**

A bank processes a single $150,000 payment for an SDN.

- Non-egregious with a VSD: base penalty = $0.5 \times 150{,}000 = \$75{,}000$ (below the cap of $188,850, which is one-half of the 2025 IEEPA maximum).
- Egregious with a VSD: the statutory maximum for the violation is the greater of $377,700 and $2 \times 150{,}000 = \$300{,}000$, which is $377,700, so the base is $0.5 \times 377{,}700 = \$188{,}850$.
- Egregious without a VSD: base = $377,700.

These are *base* amounts only. Each transaction can be a separate violation, and mitigating or aggravating factors change the final figure. Penalty ceilings are updated periodically, so verify current amounts.

---

### Sanctions Compliance Program Framework

#### Five Components

OFAC's *Framework for OFAC Compliance Commitments* (2019) identifies five essential components of an effective SCP. OFAC reiterated them in a June 2026 introductory guide: management commitment, risk assessment, internal controls, testing and auditing, and training. [clydeco](https://www.clydeco.com/zh/insights/2026/06/ofac-publishes-introduction-to-the-office-of-forei)

| Component | What it requires | Evidence examiners look for |
| --- | --- | --- |
| Management commitment | Senior leadership supports the program, provides resources, and promotes a culture of compliance | Board reporting, adequate staffing, empowered sanctions officer, authority to reject business |
| Risk assessment | Periodic, documented assessment of customers, products, services, geographies, channels, and counterparties | Written methodology, updates after trigger events, link to control design |
| Internal controls | Written policies, procedures, screening, escalation, blocking and rejecting workflows, recordkeeping | Policies matched to actual practice, documented alert dispositions |
| Testing and auditing | Independent evaluation of the program and its technology | Audit reports, scenario testing, remediation tracking |
| Training | Role-based training tied to identified risks | Training logs, content tailored to roles, completion tracking |

#### Common Root Causes of Violations

OFAC's Framework lists recurring root causes drawn from its enforcement actions:

- Lack of a formal SCP.
- Misinterpreting or failing to understand the applicability of OFAC regulations.
- Facilitating transactions by non-U.S. persons, including through related entities.
- Exporting or re-exporting U.S.-origin goods, technology, or services to OFAC-sanctioned persons or countries.
- Using the U.S. financial system, or processing payments to or through U.S. financial institutions, for commercial transactions involving sanctioned parties.
- Sanctions screening software or filter faults.
- Improper due diligence on customers, clients, and other third parties.
- De-centralized compliance functions and inconsistent application of the program.
- Using non-standard payment or commercial practices.
- Individual liability, where employees knowingly participate or direct violations.

#### Sanctions Risk Assessment

A risk assessment scores *inherent risk* by dimension and then discounts for the effectiveness of controls.

$$\text{Residual Risk} = \text{Inherent Risk} \times (1 - \text{Control Effectiveness})$$

**Example**

A trade-finance business line has an inherent risk score of 20 (on a 25-point scale) because of exposure to transshipment hubs and complex ownership chains. Testing shows that screening and trade-document review controls are 60% effective.

$$\text{Residual Risk} = 20 \times (1 - 0.60) = 8$$

| Dimension | Example risk drivers |
| --- | --- |
| Customers | Ownership opacity, PEP links, connections to high-risk jurisdictions, exposure to sanctioned sectors |
| Products and services | Correspondent banking, trade finance, private banking, cross-border wires, digital assets |
| Geography | Proximity to sanctioned jurisdictions, transshipment hubs, free trade zones |
| Delivery channels | Non-face-to-face onboarding, third-party introducers, API access for fintech partners |
| Supply chain and counterparties | Intermediaries, agents, shipping companies, sub-distributors |

---

### Sanctions Lists and Data

#### Principal Lists

| List | Issuer | Purpose |
| --- | --- | --- |
| Specially Designated Nationals and Blocked Persons (SDN) List | OFAC | Core list of blocked persons, including individuals, entities, vessels, and aircraft |
| Consolidated (Non-SDN) Lists | OFAC | SSI, FSE (Foreign Sanctions Evaders), NS-MBS, NS-CMIC, CAPTA, and others with different restrictions |
| UN Consolidated List | UN Security Council committees | Basis for implementation in member states |
| EU Consolidated Financial Sanctions List | European Commission | EU restrictive measures |
| UK Sanctions List | UK government | UK designations (verify the current official source, as UK list publication arrangements have changed) |
| Export control lists (BIS Entity List and others) | U.S. Commerce Department | Not sanctions lists, but frequently screened in parallel for trade-related risk |

#### Key Data Fields

An SDN entry commonly contains the primary name, **aliases** (strong "a.k.a." and weaker "f.k.a." or "n.k.a." entries), dates and places of birth, nationalities, passport and national ID numbers, addresses, vessel details (IMO number, flag, tonnage), aircraft identifiers, program tags (for example, [RUSSIA-EO14024] or [SDGT]), and, for some entries, **digital currency addresses**. Screening systems need data models that preserve these distinctions, because strong and weak aliases should not carry equal weight.

#### List Management Controls

- Ingest list updates promptly and automatically, with a documented service level (for example, same business day).
- Validate ingestion (record counts, schema checks, comparison of new against prior versions).
- Preserve **historical list versions with effective dates** so that past transactions can be re-screened against the list as it stood on the transaction date.
- Track program tags so that activity can be assessed under the correct restriction (block, reject, sectoral limit).

---

### Ownership and Control

#### The OFAC 50 Percent Rule

OFAC treats an entity as blocked if it is owned, directly or indirectly, 50 percent or more **in the aggregate** by one or more blocked persons, even if the entity does not appear on any list. Control without 50 percent ownership does not automatically block an entity under U.S. rules, but it is a significant risk factor that warrants enhanced due diligence and possibly legal analysis.

$$\text{Aggregate Blocked Ownership}(E) = \sum_{i \in \text{blocked owners}} o_i \geq 50\% \;\Rightarrow\; E \text{ is blocked}$$

Two features of the rule matter in practice:

1. **Aggregation**: stakes held by different blocked persons are added together.
2. **No multiplication through non-blocked intermediaries**: if an intermediate entity is itself blocked (50 percent or more owned by blocked persons), its holdings count in full downstream. If it is not blocked, ownership does not flow through automatically, although the indirect economic interest is still a risk indicator.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" role="img" aria-label="OFAC 50 Percent Rule aggregation example">
<title>OFAC 50 Percent Rule Aggregation (svg_diagram)</title>
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">OFAC 50 Percent Rule Aggregation (svg_diagram)</text>
<g transform="translate(0,30)">
<rect x="20" y="15" width="120" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="80" y="45" text-anchor="middle" font-size="12" fill="currentColor">B (SDN)</text>
<rect x="20" y="120" width="120" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="80" y="150" text-anchor="middle" font-size="12" fill="currentColor">A (SDN)</text>
<rect x="260" y="25" width="140" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="330" y="45" text-anchor="middle" font-size="12" fill="currentColor">X: BLOCKED</text>
<text x="330" y="62" text-anchor="middle" font-size="11" fill="currentColor">30% + 25% = 55%</text>
<rect x="500" y="25" width="170" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="585" y="45" text-anchor="middle" font-size="12" fill="currentColor">Y: BLOCKED</text>
<text x="585" y="62" text-anchor="middle" font-size="11" fill="currentColor">60% held by blocked X</text>
<rect x="260" y="225" width="140" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="330" y="245" text-anchor="middle" font-size="12" fill="currentColor">Z: NOT BLOCKED</text>
<text x="330" y="262" text-anchor="middle" font-size="11" fill="currentColor">40% held by A</text>
<rect x="500" y="225" width="170" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="585" y="245" text-anchor="middle" font-size="12" fill="currentColor">W: NOT BLOCKED</text>
<text x="585" y="262" text-anchor="middle" font-size="11" fill="currentColor">60% held by non-blocked Z</text>
<line x1="140" y1="40" x2="258" y2="45" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="140" y1="135" x2="258" y2="62" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="140" y1="160" x2="258" y2="245" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="400" y1="50" x2="498" y2="50" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="400" y1="250" x2="498" y2="250" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="195" y="32" font-size="11" fill="currentColor">25%</text>
<text x="180" y="95" font-size="11" fill="currentColor">30%</text>
<text x="185" y="215" font-size="11" fill="currentColor">40%</text>
<text x="440" y="42" font-size="11" fill="currentColor">60%</text>
<text x="440" y="242" font-size="11" fill="currentColor">60%</text>
</g>
</svg>

In the diagram, A's indirect economic interest in W is $0.40 \times 0.60 = 24\%$. That does not trigger blocking under the 50 Percent Rule, but it is still a risk indicator worth documenting and monitoring.

#### Gap Between CDD Thresholds and Sanctions Aggregation

Beneficial ownership collection under customer due diligence rules typically uses a 25 percent threshold. A sanctions analysis may need information below that level, because aggregated stakes below 25 percent each can reach 50 percent. For example, two blocked persons holding 20 percent and 30 percent respectively reach 50 percent in aggregate, but a 25 percent collection rule would capture only the 30 percent holder. Programs that rely on 25 percent ownership data should supplement it, for example by collecting lower-tier ownership for higher-risk customers and cross-checking against corporate registry and commercial ownership data.

#### Cross-Regime Differences

U.S., UK, and EU frameworks use different ownership and control tests, and they treat aggregation differently. A single screening rule applied identically across regimes can over- or under-detect. Document which test applies to each regime and apply the stricter test where the same customer is exposed to more than one.

**Example (Python)**

```python
def blocked_by_50_rule(sdn_set, edges):
    """edges: list of (owner, owned, percent). Iterate to a fixed point."""
    blocked = set(sdn_set)
    changed = True
    while changed:
        changed = False
        owned = {o for _, o, _ in edges}
        for ent in owned - blocked:
            pct = sum(p for owner, o, p in edges if o == ent and owner in blocked)
            if pct >= 50:
                blocked.add(ent)
                changed = True
    return blocked

edges = [("A", "X", 30), ("B", "X", 25), ("X", "Y", 60),
         ("A", "Z", 40), ("Z", "W", 60)]
print(sorted(blocked_by_50_rule({"A", "B"}, edges)))
print("indirect A->W economic interest:", 0.40 * 0.60)
```

**Output**



```
['A', 'B', 'X', 'Y']
indirect A->W economic interest: 0.24
```

The loop continues until no further entities become blocked, which handles multi-tier chains. This is a teaching sketch: production systems must also handle circular holdings, missing or stale data, control relationships, and legal review of borderline cases.

---

### Screening Controls

#### What to Screen

| Population | Examples |
| --- | --- |
| Customers and prospects | Individuals and legal entities at onboarding and on an ongoing basis |
| Related parties | Beneficial owners, controllers, directors, signatories, authorized users, guarantors |
| Transaction parties | Originators, beneficiaries, intermediary and correspondent banks, ordering and account-holding institutions |
| Counterparties | Vendors, distributors, agents, joint-venture partners |
| Trade elements | Vessels (IMO numbers), ports, flag states, aircraft, goods, end-users and end-use |
| Employees and contractors | Where required by risk or local law |
| Geography | Countries, regions, cities, IP addresses, addresses, BIC and IBAN country codes |
| Digital assets | Wallet addresses, counterparties, exchange exposure |

#### Screening Timing

| Event | Control |
| --- | --- |
| Onboarding or new relationship | Screen before account opening or contract signature |
| Customer data change | Event-driven re-screening (name, address, ownership, nationality, authorized signers) |
| List update | Delta or full re-screening of the customer base against new or changed list entries |
| Payment or transaction | Real-time screening before release of funds |
| Periodic | Risk-based rescreening cycle as a backstop |

#### Matching Techniques

Names are noisy: transliteration (Arabic, Cyrillic, Chinese), word order, nicknames, abbreviations, and typographical errors all create variation. Typical techniques include:

1. **Normalization**: case folding, removal of punctuation and diacritics, standardizing corporate suffixes (LLC, Ltd, OOO, JSC), and token sorting.
2. **Edit distance**: counts the insertions, deletions, and substitutions needed to turn one string into another.
3. **Phonetic algorithms**: Soundex, Metaphone, and variants to catch names that sound alike.
4. **Similarity metrics**: Jaro–Winkler, n-gram overlap, and token-set measures.
5. **Secondary attributes**: date of birth, country, ID numbers, and addresses to confirm or exclude a candidate.
6. **Machine learning and entity resolution**: used to rank candidates, with controls for explainability and validation.

**Levenshtein similarity:**

$$s_{lev}(a,b) = 1 - \frac{d_{lev}(a,b)}{\max(|a|,|b|)}$$

**Jaro similarity** (with $m$ matching characters and $t$ transpositions) and **Jaro–Winkler** (with common prefix length $\ell$ up to 4 and scaling factor $p = 0.1$):

$$sim_j = \frac{1}{3}\left(\frac{m}{|s_1|} + \frac{m}{|s_2|} + \frac{m - t}{m}\right), \qquad sim_{jw} = sim_j + \ell \, p \, (1 - sim_j)$$

**Example**

Compare "mohammed" and "muhammad" (after normalization, within the strings "al mohammed rashid" and "al muhammad rashid"). Two characters differ, so $d_{lev} = 2$ across 18 characters:

$$s_{lev} = 1 - \frac{2}{18} \approx 0.889$$

For the classic pair "martha" and "marhta": $m = 6$, $t = 1$, so $sim_j = \frac{1}{3}\left(1 + 1 + \frac{5}{6}\right) \approx 0.944$ and, with $\ell = 3$, $sim_{jw} \approx 0.944 + 0.3 \times 0.056 \approx 0.961$.

**Example (Python screening sketch)**

```python
import re
import unicodedata

STOP = {"llc", "ltd", "ooo", "jsc", "inc", "co", "limited", "gmbh"}

def normalize(name: str) -> str:
    s = unicodedata.normalize("NFKD", name).encode("ascii", "ignore").decode().lower()
    s = re.sub(r"[^a-z0-9 ]", " ", s)
    return " ".join(sorted(t for t in s.split() if t not in STOP))

def levenshtein(a, b):
    prev = list(range(len(b) + 1))
    for i, ca in enumerate(a, 1):
        cur = [i]
        for j, cb in enumerate(b, 1):
            cur.append(min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + (ca != cb)))
        prev = cur
    return prev[-1]

def lev_sim(a, b):
    return 1 - levenshtein(a, b) / max(len(a), len(b), 1)

def jaro(a, b):
    if a == b:
        return 1.0
    window = max(len(a), len(b)) // 2 - 1
    af, bf, m = [False] * len(a), [False] * len(b), 0
    for i, ca in enumerate(a):
        for j in range(max(0, i - window), min(len(b), i + window + 1)):
            if not bf[j] and b[j] == ca:
                af[i] = bf[j] = True
                m += 1
                break
    if m == 0:
        return 0.0
    am = [c for c, f in zip(a, af) if f]
    bm = [c for c, f in zip(b, bf) if f]
    t = sum(x != y for x, y in zip(am, bm)) / 2
    return (m / len(a) + m / len(b) + (m - t) / m) / 3

def jaro_winkler(a, b, p=0.1):
    j, l = jaro(a, b), 0
    for x, y in zip(a[:4], b[:4]):
        if x != y:
            break
        l += 1
    return j + l * p * (1 - j)

def screen(customer, entries, threshold=0.85):
    c = normalize(customer)
    hits = []
    for e in entries:
        n = normalize(e)
        score = max(lev_sim(c, n), jaro_winkler(c, n))
        if score >= threshold:
            hits.append((e, round(score, 3)))
    return sorted(hits, key=lambda x: -x[1])

sdn = ["MOHAMMED AL-RASHID", "PETROV TRADING LLC", "Zhang Wei"]
for cust in ["Muhammad Al Rashid", "Petrov Trading Ltd", "Weiss Trading Co", "Jane Doe"]:
    print(cust, "->", screen(cust, sdn))
```

**Output**



```
Muhammad Al Rashid -> [('MOHAMMED AL-RASHID', 0.931)]
Petrov Trading Ltd -> [('PETROV TRADING LLC', 1.0)]
Weiss Trading Co -> []
Jane Doe -> []
```

The "Petrov Trading" case scores 1.0 because normalization removes the corporate suffix. That is useful for recall, but it also shows why secondary attributes (country, registration number, address) are needed to disposition alerts. Results from a given implementation depend on its normalization rules, list content, and thresholds.

#### Threshold Calibration

Lower thresholds increase recall (fewer missed true matches) but also raise alert volume and analyst workload.

$$\text{Precision} = \frac{TP}{TP + FP}, \qquad \text{Recall} = \frac{TP}{TP + FN}$$

**Above-the-line (ATL) testing** evaluates alerts generated at or above the current threshold. **Below-the-line (BTL) testing** samples records just under the threshold to estimate what is being missed. Together they give an empirical basis for the threshold.

**Example**

A screening run covers 1,000,000 names. At a threshold of 85, the system generates 20,000 alerts, of which 20 are true matches, so precision is $20 / 20{,}000 = 0.1\%$. To test a lower threshold of 80, an analyst samples 2,000 records from the 40,000 additional records that would alert in the 80–85 band, and finds 1 true match.

$$\hat{p}_{band} = \frac{1}{2{,}000} = 0.05\%, \qquad \text{Estimated additional true matches} = 0.0005 \times 40{,}000 = 20$$

Lowering the threshold would roughly double the true matches caught (from 20 to about 40) at the cost of three times the alert volume (from 20,000 to 60,000). A sample with a single hit is statistically very noisy, so the estimate should be confirmed with a larger sample and an exact confidence interval before making a decision. The *right* choice depends on risk appetite, since sanctions programs generally prioritize recall.

#### Payment and Message Screening

- Screen the **full message**, not only the party fields. Free-text fields, remittance information, and intermediary details can contain names, vessel references, or country names.
- Screen BIC and country elements, since banks and branches can be sanctioned or located in sanctioned jurisdictions.
- Watch for **wire stripping** or removal of originator information, and for payment routing designed to avoid screening points. Use cover payment messages that preserve originator and beneficiary data.
- ISO 20022 structured data improves screening accuracy but requires updated parsing and mapping. Test coverage after message-format migrations.
- Include sanctions checks for **payment instructions that bypass the standard flow** (manual payments, treasury operations, bulk files).

#### Trade, Maritime, and Digital Asset Screening

- **Trade finance**: screen applicants, beneficiaries, banks, shipping lines, notify parties, consignees, vessels, ports of loading and discharge, and goods descriptions. Compare documents (invoices, bills of lading, certificates of origin) for inconsistencies.
- **Vessels**: screen by IMO number (names change), review ownership and management, and look for AIS gaps, ship-to-ship transfers, flag hopping, and unusual routing. The EU proposed its 21st sanctions package on June 9, 2026 and the UK announced a package on June 16, 2026 designating 27 additional tankers, both targeting Russia's shadow fleet. [windward](https://windward.ai/?p=53560)
- **Digital assets**: OFAC lists specific wallet addresses. Use blockchain analytics for direct and indirect exposure, and combine with IP geolocation and device intelligence to identify users in sanctioned locations.

#### Alert Disposition

An alert is a candidate match, not a finding. A disciplined disposition process:

1. Compare the alert against all available identifiers (full name, aliases, date and place of birth, nationality, ID numbers, addresses, vessel IMO, ownership).
2. Classify as **true match**, **false positive**, or **inconclusive** (escalate for more information).
3. Record the rationale, evidence, reviewer, and timestamp, and apply four-eyes review for high-risk or true-match outcomes.
4. Use "good-guy" or suppression lists only with documented approval, expiry dates, and re-validation when underlying data changes.
5. Enforce service levels so that held transactions are resolved promptly and alerts do not age out.

```mermaid
flowchart TD
    A["Input: customer, party, or payment data"] --> B["Normalize and standardize fields"]
    B --> C["Match against current lists and ownership logic"]
    C --> D{"Score above threshold?"}
    D -- "No" --> E["Release or continue processing, retain audit record"]
    D -- "Yes" --> F["Alert generated, transaction held"]
    F --> G["Analyst review: compare identifiers and ownership"]
    G --> H{"Disposition"}
    H -- "False positive" --> I["Document rationale, release"]
    H -- "Inconclusive" --> J["Escalate for more information or sanctions officer review"]
    H -- "True match" --> K["Escalate to sanctions officer and legal"]
    J --> H
    K --> L["Block or reject, report, consider SAR and licensing"]
```

---

### Blocking, Rejecting, Licensing, and Reporting

#### Block or Reject?

- **Block** when a blocked person has an interest in the property. The property is frozen in a blocked account, and no dealing is permitted without OFAC authorization.
- **Reject** when a transaction is prohibited but no blocked person has an interest (for example, a payment that violates a jurisdiction-based prohibition or lacks required authorization). The transaction is refused, not frozen.

```mermaid
flowchart TD
    A["True match or prohibited activity identified"] --> B{"Does a blocked person have an interest in the property?"}
    B -- "Yes" --> C{"Is there a valid license authorizing the dealing?"}
    C -- "Yes" --> D["Proceed within license terms, keep records"]
    C -- "No" --> E["Block: freeze in blocked account"]
    B -- "No" --> F{"Is the transaction otherwise prohibited?"}
    F -- "Yes" --> G["Reject: refuse to process"]
    F -- "No" --> H["Release and document"]
    E --> I["File blocking report within 10 business days"]
    G --> J["File rejected transaction report within 10 business days"]
    I --> K["Annual blocked property report, retain records 10 years"]
```

#### Reporting Obligations (U.S.)

| Report | Timing | Notes |
| --- | --- | --- |
| Blocked property report | Within 10 business days of blocking (31 C.F.R. §501.603) | Covers property blocked under OFAC regulations |
| Rejected transaction report | Within 10 business days of rejecting (31 C.F.R. §501.604) | Covers transactions refused because of prohibition |
| Annual report of blocked property | Due by September 30 for property blocked as of June 30 | Summarizes holdings of blocked property |
| License-related reports and records | As specified in the license | Specific and general licenses can carry their own conditions |
| Records of transactions and screening | At least 10 years | 31 C.F.R. §501.601 [mondaq](https://www.mondaq.com/unitedstates/government-public-sector/1808834/ofac-and-ofsi-publish-first-joint-sanctions-compliance-guide-key-takeaways-for-global-businesses) |

#### Licensing

- **General licenses** authorize defined categories of activity for everyone who meets the conditions. Check the text, scope, expiry date, and any reporting requirement.
- **Specific licenses** are issued to named applicants for specified activity.
- **Wind-down licenses** give a limited period to end dealings with newly designated parties.
- Maintain a license register listing the authority, conditions, expiry, owner, and linked transactions. Expired or misread licenses are a recurring source of violations.

#### Voluntary Self-Disclosure

When an organization discovers an apparent violation, it may submit a voluntary self-disclosure to OFAC. A timely, complete VSD generally reduces the base penalty (see the penalty matrix above). Disclosure decisions should be coordinated with legal counsel, because they interact with other regulators, criminal exposure, and cross-border obligations.

---

### Sanctions Evasion Typologies and Red Flags

| Typology | Typical indicators | Analytic response |
| --- | --- | --- |
| Front and shell companies | Newly formed entity, no operations, nominee directors, address shared with many companies | Ownership tracing, registry checks, comparison of declared and actual activity |
| Ownership restructuring | Stake reduced to just under 50 percent, transfer to relatives or associates after designation | Review ownership history, family and associate links, control rights |
| Transshipment and third-country routing | Goods or payments flow through intermediary jurisdictions with no commercial rationale | Trade document analysis, price and routing benchmarking |
| Trade misinvoicing | Prices, quantities, or descriptions inconsistent with market | Price comparison, customs data, shipping records |
| Maritime evasion | AIS gaps, ship-to-ship transfers, flag changes, vessel renaming, opaque ownership | IMO-based screening, voyage analysis, ownership review |
| Payment stripping or concealment | Missing originator data, unusual intermediaries, repeated message rejections | Message data analysis, routing review |
| Use of digital assets | Exposure to sanctioned exchanges or wallets, mixing, rapid conversion | Blockchain tracing, wallet attribution |
| Cash, gold, and informal value transfer | Bulk cash, precious metals, hawala-type networks | Source-of-funds analysis, link analysis |

Each red flag is an indicator that supports further review, not proof of a violation.

---

### Forensic Accounting Perspective

#### Where Forensic Skills Apply

- **Lookbacks**: re-screening historical transactions and relationships, typically over the 10-year limitation period, to determine whether past dealings involved blocked persons or prohibited activity. Because designations change over time, screening should use **point-in-time** lists reflecting what was on the list *when each transaction occurred* and also check against the current list for emerging exposure.
- **Ownership unmasking**: reconstructing beneficial ownership through registries, shareholder records, loan and guarantee documents, and bank account signatories.
- **Funds tracing**: following value across accounts, intermediaries, and jurisdictions to establish whether a blocked person had an interest in property.
- **Penalty exposure modeling**: counting violations, summing transaction values, applying the base-penalty matrix, and testing sensitivities (for example, VSD versus no VSD).
- **Control testing**: re-performing screening on a sample, measuring recall with seeded test records, and testing whether the screened population equals the complete population.
- **Litigation and investigation support**: preparing exhibits that explain how a payment moved, why an alert did or did not fire, and what the institution knew and when.

#### Completeness and Seeded Testing

1. **Population completeness**: reconcile the number of records sent to screening against the source system totals, by channel and product. Unscreened channels are a common finding.
2. **Seeded test files**: insert known list entries and plausible variants (transliterations, reordered names, typos, missing fields) into a test file. Calculate detection rate by variant type.
3. **Alert aging and backlog**: measure how long alerts wait and whether payments were released without review.
4. **Disposition quality**: re-review a sample of closed alerts to estimate the error rate.

For discovery-style sampling, the sample size needed to have confidence $C$ of finding at least one deviation if the true deviation rate is at least $p$ is

$$n = \frac{\ln(1 - C)}{\ln(1 - p)}$$

For $C = 95\%$ and $p = 5\%$, $n \approx 58.4$, so sample 59 alert dispositions.

---

### Governance, Testing, and Metrics

#### Governance

- **Three lines of defense**: business units own and operate controls, a sanctions compliance function sets policy and oversees, and internal audit provides independent assurance.
- A designated **sanctions officer** with sufficient authority and resources, direct access to senior management, and the ability to stop transactions and relationships.
- **Policies** covering risk appetite (for example, prohibited jurisdictions and sectors), escalation, exit decisions, and conflicts between sanctions regimes.
- **Change management** for lists, rules, thresholds, and vendor updates, with testing and approval before release.
- **Model risk management** for screening engines and ML models (documentation, validation, performance monitoring), consistent with applicable supervisory model risk expectations.

#### Key Metrics

| Metric | Why it matters |
| --- | --- |
| List update latency | Delays create exposure to newly designated parties |
| Alert volume and true-positive rate | Shows effectiveness and efficiency of rules |
| Seeded-test detection rate | Direct measure of recall |
| Average time to disposition and backlog age | Operational risk and customer impact |
| QA error rate on closed alerts | Quality of decisions |
| Number of blocked and rejected items and reports filed on time | Compliance with reporting obligations |
| Exceptions and overrides | Control bypass indicator |
| Training completion | Program coverage |

---

### Recent and Emerging Developments

Sanctions law and guidance change frequently. Confirm current status with OFAC, OFSI, and the relevant EU authorities.

- **Longer exposure window**: the ten-year limitation period and ten-year recordkeeping requirement mean that screening, alert, and payment records need to be retrievable much further back than before. Organizations that retained records for only five years may face retrieval difficulty.
- **OFAC introductory guide (June 2026)**: OFAC published a plain-language guide on June 1, 2026 that restates baseline expectations and encourages a risk-based sanctions compliance program built on the five framework components. Commentators read it as a signal that sanctions compliance extends well beyond large banks. [clydeco](https://www.clydeco.com/zh/insights/2026/06/ofac-publishes-introduction-to-the-office-of-forei)
- **OFAC–OFSI comparative guidance (June 2026)**: published June 23, 2026, it sets out similarities and differences between the U.S. and UK regimes. It also highlights different annual reporting timing between the two regimes. UK ownership and control rules are under continued review. [natlawreview](https://natlawreview.com/article/ofac-and-ofsi-publish-joint-guidance-us-and-uk-sanctions-0)[mondaq](https://www.mondaq.com/unitedstates/government-public-sector/1808834/ofac-and-ofsi-publish-first-joint-sanctions-compliance-guide-key-takeaways-for-global-businesses)
- **UK enforcement activity**: OFSI fined the London branch of Deutsche Bank £165,000 on April 30, 2026 for processing two 2022 payments to a Russian company, and on June 17, 2026 imposed a penalty of about £1.0 million on Sabre Global Technologies Limited, described as its largest post-2022 Russia-related civil penalty. [burnesspaull](https://www.burnesspaull.com/legal-insights-news-events/insights/uk-sanctions-update-summer-2026/?page=2)
- **Shadow fleet and circumvention focus**: new EU and UK packages target vessels, bunkering, and circumvention channels, which increases the importance of vessel-level screening and maritime due diligence.

---

### Enforcement Lessons

The cases below are frequently cited in sanctions training. Amounts are rounded from public announcements.

| Institution (year) | Core issue |
| --- | --- |
| Standard Chartered (2012, 2019) | Processing of payments involving sanctioned jurisdictions, including concealment of information in payment messages, with multi-hundred-million to billion-dollar resolutions |
| HSBC (2012) | Processing of transactions for sanctioned jurisdictions alongside AML control failures, within a multi-billion-dollar global settlement |
| BNP Paribas (2014) | Systematic processing of U.S. dollar payments for sanctioned jurisdictions over several years, with a resolution of about $9 billion across authorities |
| Binance (2023) | Operating a platform that allowed users in sanctioned jurisdictions to trade, with OFAC penalties as part of a multi-billion-dollar resolution |
| Smaller and non-financial cases | Violations arising from unscreened counterparties, ownership blind spots, and misunderstood license terms |

**Common lessons**

- Concealment of sanctions-relevant data in payments is treated as aggravating conduct.
- A strong, documented compliance program is a mitigating factor; the absence of one is aggravating.
- Weak ownership analysis and unresolved alerts recur in enforcement narratives.
- Early, complete self-disclosure and cooperation can materially reduce penalties.

---

### Practical Checklist

1. Maintain a documented sanctions risk assessment covering customers, products, geographies, channels, and counterparties, and update it after trigger events.
2. Map every data source and payment channel into screening, and reconcile screened populations to source totals.
3. Ingest list updates automatically and measure latency; store historical list versions.
4. Apply regime-specific ownership and control logic, and collect ownership data below standard CDD thresholds for higher-risk customers.
5. Calibrate matching thresholds with ATL and BTL testing, and revalidate after list, data, or model changes.
6. Screen full payment messages and trade documents, including vessels, ports, and goods.
7. Define clear block, reject, and escalation procedures with legal review of true matches.
8. File blocked, rejected, and annual reports on time, and align SAR decisions with the underlying facts.
9. Keep a license register with expiry dates and conditions.
10. Retain sanctions records, including alert dispositions, for at least ten years.
11. Test independently, including seeded-record testing, and track remediation to closure.
12. Train staff by role, and monitor developments in U.S., UK, EU, and local regimes.

**Conclusion**

Sanctions compliance depends on getting five things right together: accurate and current list data, ownership and control analysis, well-calibrated matching, disciplined alert disposition, and timely blocking, rejecting, and reporting. Because U.S. civil liability is strict and the limitation and recordkeeping periods are now ten years, weaknesses in any of these can produce long-tail exposure. Forensic accountants add value by testing whether the control environment actually works: reconstructing ownership, tracing funds, measuring screening recall, and quantifying penalty exposure.

**Related Topics**

- OFAC 50 Percent Rule and Ownership Aggregation Analysis
- SDN List Structure, Aliases, and Identifier Matching
- Fuzzy Matching Algorithms and Threshold Tuning
- Above-the-Line and Below-the-Line Testing
- Sanctions Lookbacks and Point-in-Time Re-Screening
- Trade-Based Sanctions Evasion and Maritime Due Diligence
- OFAC Licensing: General and Specific Licenses
- Voluntary Self-Disclosure and OFAC Enforcement Guidelines
- Export Controls and Their Interaction with Sanctions
- Digital Asset Sanctions Compliance and Blockchain Analytics