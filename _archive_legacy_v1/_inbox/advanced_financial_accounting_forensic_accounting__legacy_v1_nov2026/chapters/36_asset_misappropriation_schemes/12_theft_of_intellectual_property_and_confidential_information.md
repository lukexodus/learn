## Theft of Intellectual Property and Confidential Information


### Overview and Scope

**Theft of intellectual property (IP) and confidential information** is the unauthorized taking, copying, disclosure, or use of an organization's proprietary knowledge assets. These include trade secrets, unpublished inventions, source code, customer and pricing data, strategic plans, and regulated data. Unlike cash theft, the original usually remains in the owner's possession. The harm is the loss of exclusivity, competitive advantage, and future earnings, which makes it hard to detect and hard to measure.

The topic matters to forensic accountants for four reasons:

- **Detection and tracing:** financial records often show the motive, the beneficiary, and the proceeds.
- **Valuation and damages:** accountants and valuation specialists quantify the loss and the wrongdoer's gain.
- **Financial reporting:** theft affects impairment, loss contingencies, disclosure, and tax treatment.
- **Controls:** the strength of an organization's secrecy measures determines both its loss exposure and its legal protection.

**Key Points**

- Classification varies by author. Some frameworks treat information theft as a non-cash asset misappropriation, and others treat it as a separate "information theft" or cyber-enabled category. Insider schemes also overlap with corruption (sale to a competitor) and conflicts of interest (a side business built on employer information).
- The perpetrator is most often a current or departing insider, a contractor, or a business partner. External actors and state-linked actors also exist.
- Much of the value is internally generated and not on the balance sheet, so the accounting loss is often invisible while the economic loss is large.
- Legal protection depends on the owner having taken reasonable secrecy measures. Weak controls can both enable the theft and weaken the legal remedy.
- Statutes, thresholds, penalties, and case law vary by jurisdiction and change over time. This material is educational and not legal advice.

### Asset Taxonomy

| Asset class | Typical examples | Primary legal protection (U.S.-oriented) | Key evidentiary need |
| --- | --- | --- | --- |
| Trade secrets | Formulas, process parameters, algorithms, manufacturing know-how, negative know-how | Defend Trade Secrets Act (DTSA); state Uniform Trade Secrets Act (UTSA) statutes; Economic Espionage Act (EEA) | Identification with particularity; proof of reasonable secrecy measures; proof of misappropriation |
| Pre-publication inventions | Invention disclosures, unfiled patent drafts, lab notebooks | Trade secret law; patent law once filed or issued | Dated records of conception; access logs |
| Source code and software | Proprietary repositories, models, build scripts | Copyright; trade secret; contract | Code comparison; repository logs; version history |
| Copyrighted works | Designs, documentation, training content | Copyright Act (registration is generally required before suit) | Registration; access plus substantial similarity |
| Customer and supplier data | Customer lists, contract terms, margins, vendor pricing | Trade secret (if secrecy maintained); contract; covenants | Evidence of compilation effort and secrecy |
| Strategic and deal information | M&A plans, bids, board materials, forecasts | Contract; fiduciary duty; securities law when material non-public information (MNPI) is involved | Access lists; communications; trading records |
| Regulated personal and financial data | Client records, payment data, health data | Privacy and breach-notification laws (for example GDPR, state laws, sector rules) | Data inventory; breach logs |
| Professional and privileged material | Audit workpapers, legal advice | Professional standards; privilege | Chain of custody |

### Legal and Regulatory Framework

**Trade secret elements.** Under the DTSA definition (18 U.S.C. § 1839), information qualifies as a trade secret when (1) the owner has taken reasonable measures to keep it secret and (2) it derives independent economic value from not being generally known or readily ascertainable through proper means. Reverse engineering and independent derivation are generally proper means.

**Misappropriation** generally means acquisition by improper means, or disclosure or use in breach of a duty of confidence. A recipient who knew or should have known of the improper source can also be liable.

| Regime | Scope | Notes |
| --- | --- | --- |
| DTSA (2016) | Federal civil claim for trade secret misappropriation | Remedies include injunctions, actual loss, unjust enrichment, reasonable royalty in lieu, exemplary damages up to two times for willful and malicious conduct, and attorney fees. Ex parte seizure is available only in extraordinary circumstances. Limitations period is generally three years from discovery. |
| Economic Espionage Act (18 U.S.C. §§ 1831, 1832) | Criminal theft of trade secrets; § 1831 requires intent to benefit a foreign government or agent | Individual prison terms and organizational fines are substantial. Verify current statutory maximums. |
| State UTSA statutes | State-law trade secret claims | Variations exist, including preemption of other state claims. |
| Computer Fraud and Abuse Act (CFAA) | Unauthorized access to computers | *Van Buren v. United States* (2021) read "exceeds authorized access" narrowly, so improper-purpose use of otherwise authorized access is generally not covered. |
| Copyright, patent, and trademark law | Registered or protectable IP | Separate remedies and registration requirements apply. |
| Contract and covenants | NDAs, invention assignment, non-solicitation, non-compete | Enforceability of non-competes varies by state and has been in flux federally. Verify current status. |
| Securities law (misappropriation theory, *United States v. O'Hagan*, 1997) | Trading on MNPI taken in breach of a duty | Often combined with confidential information theft at deal teams or advisers. |
| Privacy and breach regimes | Personal data exposure | GDPR Article 33 sets a 72-hour regulator notification obligation, subject to conditions. U.S. state laws vary. |
| International | EU Trade Secrets Directive (2016/943); TRIPS Article 39; national laws | Standards and remedies differ by country. |

**Whistleblower interactions.** The DTSA (18 U.S.C. § 1833(b)) provides immunity for certain confidential disclosures to government officials or attorneys. Employers must include a notice of that immunity in contracts governing confidential information, or they may lose the ability to recover exemplary damages and fees from that employee. SEC Rule 21F-17 prohibits actions that impede communication with the SEC, so confidentiality agreements need carve-outs for protected disclosures.

**Evidence and standards.** Business records (FRE 803(6)), summaries (FRE 1006), and expert testimony (FRE 702, with *Daubert* scrutiny of damages models) commonly apply. Forensic and valuation engagements follow professional standards such as AICPA Statement on Standards for Forensic Services No. 1 and Statement on Standards for Valuation Services (VS Section 100).

### The Fraud Triangle Applied to Information Theft

The **fraud triangle** holds that misconduct requires pressure (motive), opportunity, and rationalization.

| Element | Typical drivers |
| --- | --- |
| Pressure | Job loss or demotion, compensation grievance, recruitment by a competitor, a start-up venture, financial stress, a "bring your book of business" expectation from a new employer, extortion or ransom demands |
| Opportunity | Broad "need-to-know" access, no data classification, unmonitored egress channels, weak exit procedures, unmanaged personal devices, privileged administrator rights |
| Rationalization | "I helped create it," "it is my work product," "everyone does this," "the company will never miss it" |

**Insider profiles.** Carnegie Mellon University's Software Engineering Institute (CERT) has described recurring insider IP theft models, including the *entitled independent* (acts alone, often to take work to a new employer or a start-up) and the *ambitious leader* (recruits others to steal on behalf of a planned competing venture). Its research also reported that a substantial share of incidents cluster around the period of resignation. [Inference] Organizations should treat the weeks around notice and departure as an elevated-risk window. The exact proportion varies by study and sample.

| Actor | Typical objective | Distinguishing feature |
| --- | --- | --- |
| Departing employee | New job or venture | Activity spikes near notice and last day |
| Collusive insider with a competitor | Sale or exchange of information | Unexplained payments or benefits |
| Contractor or consultant | Reuse or resale | Access beyond contract scope |
| Business partner, licensee, or contract manufacturer | Unauthorized production or sublicensing | Output exceeds reported volumes |
| State-linked or organized actor | Strategic or commercial advantage | Persistent, targeted access (EEA § 1831 exposure) |
| Careless insider | Convenience | Negligent leakage rather than intentional fraud; still creates loss and legal risk |

### Scheme Typology

1. **Departing-employee data taking:** bulk copying of files, code, and contact lists before or just after resignation.
2. **Sale or "gift" to a competitor:** disclosure for payment, a job offer, or reciprocal favors.
3. **Start-up or side-business formation:** a company is built on the employer's IP and customers, sometimes with the employer billed for work derived from its own IP.
4. **Customer-list and pricing diversion:** solicitation of clients using confidential margins or contract terms.
5. **Insider trading on MNPI:** misuse of confidential deal or earnings information for personal trading or tipping.
6. **Supply chain and licensee misuse:** a contract manufacturer produces overruns, or a licensee underreports royalties, uses the IP beyond the license scope, or sublicenses without consent.
7. **Recruited-source and espionage schemes:** targeted acquisition of technology for third parties.
8. **Extortion and ransom of data:** exfiltration used to demand payment.
9. **"Tainted hire" exposure:** a new employee brings a prior employer's information, making the *receiving* company a defendant.
10. **Fraud against the IP owner's financial reporting:** inflated or fictitious IP assets and royalties, or misrepresented IP ownership in transactions.

### Exfiltration Channels and Forensic Artifacts

The channels below are listed for investigators and control designers. Artifact availability depends on configuration, logging retention, and operating system, and may vary.

| Channel | Typical forensic artifacts and sources |
| --- | --- |
| Removable media | OS device-connection history, file system timestamps, EDR and MDM logs |
| Personal cloud storage and sync | Proxy and CASB logs, sync-client logs, browser history |
| Personal email or auto-forwarding | Mail gateway logs, message trace, mailbox rules |
| Collaboration and messaging tools | Export and eDiscovery logs, audit trails |
| Source code repositories | Clone, pull, fork, and download audit logs; unusual repository-wide access |
| Network transfer (SFTP, VPN, remote access) | Firewall and flow records, VPN session logs |
| Printing and photographing screens | Print server logs, badge and CCTV records |
| Mobile devices and short-range sharing | MDM telemetry, device forensics |
| Unapproved SaaS and generative AI tools | Proxy and CASB logs. [Inference] Disclosure of confidential material to third-party AI services may also weaken secrecy arguments, and legal and audit approaches are still evolving. |
| Physical removal | Visitor logs, inventory counts, lab access records |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" role="img" aria-label="Insider IP theft timeline (svg_diagram)">
<title>Insider IP Theft Timeline (svg_diagram)</title>
<rect x="0" y="0" width="800" height="340" fill="#ffffff" stroke="#d1d5db" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Insider IP Theft Timeline (svg_diagram)</text>
<rect x="290" y="60" width="340" height="150" rx="8" fill="#fef3c7" stroke="#b45309" stroke-dasharray="6 4" />
<text x="460" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#78350f">Elevated-risk window (commonly observed, varies)</text>
<line x1="40" y1="140" x2="760" y2="140" stroke="#374151" stroke-width="3" />
<circle cx="70" cy="140" r="9" fill="#0369a1" />
<circle cx="200" cy="140" r="9" fill="#0369a1" />
<circle cx="330" cy="140" r="9" fill="#b45309" />
<circle cx="460" cy="140" r="9" fill="#b91c1c" />
<circle cx="590" cy="140" r="9" fill="#b91c1c" />
<circle cx="720" cy="140" r="9" fill="#374151" />
<text x="70" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Outside contact</text>
<text x="70" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">or offer</text>
<text x="200" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Staging and</text>
<text x="200" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">reconnaissance</text>
<text x="330" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Bulk access</text>
<text x="330" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">and copying</text>
<text x="460" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Notice given</text>
<text x="590" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Last day and</text>
<text x="590" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">device return</text>
<text x="720" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Post-exit use</text>
<text x="70" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4b5563">Email, social</text>
<text x="70" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4b5563">media, HR notes</text>
<text x="200" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4b5563">Search and file</text>
<text x="200" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4b5563">listing activity</text>
<text x="330" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4b5563">DLP, proxy, USB,</text>
<text x="330" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4b5563">repository logs</text>
<text x="460" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4b5563">HR record,</text>
<text x="460" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4b5563">access review</text>
<text x="590" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4b5563">Device imaging,</text>
<text x="590" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4b5563">badge and exit logs</text>
<text x="720" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4b5563">Competitor product,</text>
<text x="720" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4b5563">hires, filings</text>
<text x="400" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Bottom row: typical evidence sources at each stage</text>
<text x="400" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#4b5563">Pattern is illustrative. Individual cases may skip stages or start well before notice.</text>
<text x="400" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4b5563">Preserve logs and devices as early as possible. Retention windows can erase evidence.</text>
</svg>

### Red Flags

| Category | Indicator | Why it matters |
| --- | --- | --- |
| Behavioral | Resignation or poor review followed by unusual after-hours activity | Common precursor to departing-employee theft |
| Behavioral | Interest in projects outside the role; requests for broad access | Collecting information beyond need-to-know |
| Behavioral | Reluctance to turn in devices; irregular device or account changes | Concealment |
| Technical | Spike in downloads, clones, or printing relative to the person's baseline | Bulk collection |
| Technical | Access to repositories or file shares never previously used | Reconnaissance |
| Technical | Use of personal email, cloud, or removable media for work files | Channel for removal |
| Technical | Deletion or wiping of logs, browser history, or files near departure | Anti-forensics |
| Financial | Unexplained deposits, consulting income, or equity in a competitor or start-up | Potential payment or benefit |
| Financial | Corporate card or expense charges for storage devices, cloud accounts, or travel to a competitor's location | Preparation or contact |
| Financial | Vendor with common address, bank account, or owner as an employee | Related-party channel for IP diversion |
| Market | Competitor launches a similar product with unusually short development time | Possible head-start from stolen know-how |
| Market | Sudden loss of specific customers after an employee departure | Possible customer-list misuse |
| Contract | Licensee royalty reports that fall while market indicators rise | Possible underreporting |
| Contract | Contract manufacturer yields or scrap rates that do not reconcile to shipments | Possible overruns and diversion |

### Financial Reporting and Accounting Implications

**Recognition and impairment.** Under U.S. GAAP, costs of internally developing an intangible asset are generally expensed (ASC 350 and ASC 730 for research and development). A stolen internally generated trade secret therefore usually has no carrying amount to write off. Acquired intangibles are recorded at fair value in a business combination (ASC 805) and tested for impairment (ASC 350, ASC 360). Under IFRS, IAS 38 requires research costs to be expensed but permits development costs to be capitalized when specified criteria are met, so capitalized development assets may become impairment candidates under IAS 36 if their value is compromised.

**Loss contingencies and litigation.** Pending or threatened IP litigation is evaluated under ASC 450-20 (IAS 37 under IFRS). The entity is a *defendant* when a new hire brought a prior employer's information, and is a *plaintiff* when its own information was taken. Gain contingencies, such as expected damages or recoveries, are not recognized until realization is assured. [Inference] Insurance recoveries are generally recognized when probable and estimable under applicable guidance, and the details vary by facts and policy terms. Legal costs are generally expensed as incurred.

**Subsequent events.** A theft or breach discovered after the balance sheet date may be a recognized or non-recognized subsequent event (ASC 855, IAS 10) depending on whether conditions existed at the balance sheet date.

**Royalty and licensing revenue.** Licensors recognize sales-based royalties under ASC 606 (IFRS 15) when the underlying sale occurs, which depends on licensee reporting. Royalty audit findings may result in changes in estimate or correction of an error depending on facts. Evaluate accordingly.

**Tax.** In the U.S., a theft loss is generally deductible under IRC § 165 in the year of discovery, limited by adjusted basis and reduced for any claim with a reasonable prospect of recovery (Treas. Reg. § 1.165-8). Because internally generated IP often has low or zero tax basis, the deduction may be small. Tax treatment varies by jurisdiction and facts.

**Disclosure and governance (U.S. public companies).**

- Form 8-K Item 1.05 requires disclosure of a material cybersecurity incident within four business days after the company determines it is material.
- Regulation S-K Item 106 covers cybersecurity risk management and governance disclosures.
- Risk factors (Item 105) and MD&A may need updates for known trends or uncertainties.
- SOX Sections 302 and 404 may be implicated if the theft reveals a control deficiency.
- Auditors apply AS 2401 or ISA 240 (fraud) and AS 2405 or ISA 250 (illegal acts and noncompliance) when such matters come to their attention.

**Insurance.** [Inference] Many commercial crime policies exclude or limit losses of intellectual property or confidential information, and cyber policies have their own conditions. Review policy language rather than assume coverage.

**Transactions.** Acquirers rely on representations about IP ownership and provenance. Undisclosed misappropriation in the target's IP can lead to impairment of acquired intangibles and to indemnification claims.

### Damages Quantification and Valuation

Forensic accountants commonly measure three categories under trade secret law (the DTSA allows actual loss plus unjust enrichment not already counted, or a reasonable royalty in lieu):

1. **Claimant's actual loss** (lost profits, price erosion, lost growth).
2. **Defendant's unjust enrichment** (profits attributable to the secret, or avoided development costs and head-start benefit).
3. **Reasonable royalty** (a hypothetical negotiation value).

```mermaid
flowchart TD
    A["Misappropriation established"] --> B{"Can claimant prove actual loss with reasonable certainty?"}
    B -- Yes --> C["Lost profits: but-for model"]
    B -- No --> D{"Can defendant benefit be measured and apportioned?"}
    C --> E{"Defendant benefit beyond claimant loss?"}
    E -- Yes --> F["Add unjust enrichment not already counted"]
    E -- No --> G["Actual loss only"]
    D -- Yes --> H["Unjust enrichment: profits or avoided costs"]
    D -- No --> I["Reasonable royalty: hypothetical negotiation"]
    F --> J{"Willful and malicious?"}
    G --> J
    H --> J
    I --> J
    J -- Yes --> K["Consider exemplary damages up to 2x and attorney fees"]
    J -- No --> L["Compensatory award only"]
```

#### Core Formulas

Lost profits, discounted to present value at rate $r$ with $t$ in years (fractional periods allowed):

$$LP = \sum_{t} \frac{\Pi^{but\text{-}for}_t - \Pi^{actual}_t}{(1+r)^{t}}$$

Reasonable royalty with royalty base $B_t$ and rate $\rho$:

$$RR = \sum_{t} \frac{B_t \cdot \rho}{(1+r)^{t}}$$

Relief-from-royalty valuation of a protected asset with tax rate $\tau$, remaining life $n$, and optional terminal value $TV$ (the tax amortization benefit, where applicable, is added separately):

$$V = \sum_{t=1}^{n} \frac{R_t \cdot \rho \cdot (1-\tau)}{(1+r)^{t}} + \frac{TV}{(1+r)^{n}}$$

Customer lifetime value with annual contribution margin $M$, retention rate $\phi$, discount rate $d$, and horizon $T$:

$$LTV = \sum_{t=1}^{T} \frac{M \cdot \phi^{\,t-1}}{(1+d)^{t}}$$

Expected-loss ranking for risk assessment across assets $i$ with probability $P_i$ and loss $L_i$:

$$EL = \sum_{i} P_i \cdot L_i$$

**Reasonable royalty guidance.** Experts commonly structure the hypothetical negotiation using the *Georgia-Pacific* factors (developed in patent cases and frequently adapted to trade secrets), covering comparable licenses, profitability, the value of the secret to the licensee's product, exclusivity, and duration. In patent cases, the *Panduit* factors (demand, absence of acceptable non-infringing substitutes, capacity, and profit amount) are a common route to lost-profit recovery.

#### Example 1: Unjust Enrichment and Reasonable Royalty

**Facts (hypothetical).** Helix Components spent $6.0M over three years developing a proprietary coating process. A departing process engineer copied the specification and yield data and joined Northgate Fabrication. The expert concludes that Northgate reached production 18 months earlier than independent development would have allowed. Helix proved no lost sales.

- Northgate revenue from products using the process: $20.0M in the first 12 months and $10.0M in the next 6 months.
- Incremental profit margin on those sales: 25%.
- Avoided development cost attributable to the secret: $4.0M.
- Discount rate: 10%, with cash flows at the end of each period (12 months and 18 months).
- Hypothetical royalty rate: 5%.

| Method | Computation | Result |
| --- | --- | --- |
| A. Head-start profits | $5.0M ÷ 1.10 + $2.5M ÷ 1.10^1.5 = $4.545M + $2.167M | ≈ $6.71M |
| B. Avoided development cost | Portion of development spend Northgate did not have to incur | $4.0M |
| C. Reasonable royalty | (5% × $20.0M) ÷ 1.10 + (5\% × $10.0M) ÷ 1.10^1.5 = $0.909M + $0.433M | ≈ $1.34M |

Methods A and B both value the benefit of avoiding independent development, so awarding both in full risks double recovery. Which is appropriate depends on the evidence and the jurisdiction. If the court found willful and malicious misappropriation, the DTSA permits exemplary damages of up to two times the damages awarded. On Method A that would be an additional amount of up to roughly $13.4M. Apportionment (isolating the value attributable to the secret rather than other product features) is a frequent point of challenge.

#### Example 2: Relief-from-Royalty Valuation of a Trade Secret

**Facts (hypothetical).** A process secret supports forecast revenue over a five-year remaining life. Assumptions are a 5% royalty rate, 25% tax rate, and 14% discount rate, with no terminal value.

| Year | Revenue ($K) | Pre-tax royalty at 5\% ($K) | After-tax royalty ($K) | Discount factor at 14\% | Present value ($K) |
| --- | --- | --- | --- | --- | --- |
| 1 | 10,000 | 500.0 | 375.0 | 0.8772 | 328.9 |
| 2 | 12,000 | 600.0 | 450.0 | 0.7695 | 346.3 |
| 3 | 14,000 | 700.0 | 525.0 | 0.6750 | 354.4 |
| 4 | 15,000 | 750.0 | 562.5 | 0.5921 | 333.0 |
| 5 | 15,000 | 750.0 | 562.5 | 0.5194 | 292.1 |
| **Total** |  |  |  |  | **≈ 1,654.8** |

The indicated value is about $1.65M before any tax amortization benefit. This type of valuation is used for purchase accounting, impairment testing, and damages cross-checks.

#### Example 3: Customer-List Diversion

**Facts (hypothetical).** A departing sales manager used a confidential customer and margin file to move 12 accounts to a new employer. Each account contributed $150,000 of annual contribution margin, with 85% annual retention, a 10% discount rate, and a three-year horizon.

| Year $t$ | Expected margin | Discount factor | Present value |
| --- | --- | --- | --- |
| 1 | $150,000 | 0.9091 | $136,364 |
| 2 | $127,500 | 0.8264 | $105,372 |
| 3 | $108,375 | 0.7513 | $81,424 |
| **Per account** |  |  | **≈ $323,160** |

For 12 accounts, the gross indicated loss is about $3.88M. Further adjustments typically include the probability that each customer would have stayed absent the misconduct, legitimate competition, mitigation, and causation (customers who followed a personal relationship rather than the misappropriated data). If 60\% of the loss is attributed to the misappropriation, the adjusted figure is about $2.33M.

#### Elements of Total Loss

| Component | Notes |
| --- | --- |
| Lost profits and price erosion | Requires a but-for model and market evidence |
| Unjust enrichment of the wrongdoer | Avoid double counting with lost profits |
| Reasonable royalty | Used when other measures are unreliable |
| Investigation and remediation costs | Forensic work, incident response, system changes |
| Diminution in asset value | Valuation before and after the event |
| Legal and regulatory costs | Fees, penalties, notification expenses |
| Reputational harm | [Inference] Difficult to measure with the reliability courts require |

### Licensee and Third-Party Misuse: Royalty Audit

A **royalty audit** tests whether a licensee or contract manufacturer reported all royalty-bearing activity. It is a core forensic accounting service in IP monetization.

**Typical procedures**

- Read the license for the royalty base, deductions, definitions of "net sales," sublicensing terms, and audit and cost-shifting clauses.
- Reconcile reported sales to general ledger revenue, invoices, shipping documents, production and inventory records, and bank deposits.
- Test deductions (returns, discounts, bundling, related-party sales) against contract limits.
- Compare reported units to component purchase volumes and manufacturing capacity.
- Check for unreported products, territories, or affiliates using the licensed IP.

**Example (hypothetical)**

- Reported royalty-bearing units: 800,000.
- Units shipped per shipping records: 1,000,000.
- Royalty rate: $2.50 per unit.
- Underreported units: 200,000, an underreporting rate of 20%.
- Underpayment: 200,000 × $2.50 = $500,000.
- Contractual interest at 8% for an average of nine months: $500,000 × 8\% × 0.75 = $30,000.

Total claim before audit costs is $530,000. Many license agreements shift audit costs to the licensee when underpayments exceed a stated percentage, commonly around 5% (the threshold is contract-specific).

### Forensic Investigation Methodology

```mermaid
flowchart TD
    A["Trigger: DLP alert, departure, tip, competitor product, audit finding"] --> B["Legal hold and engage counsel"]
    B --> C["Define suspected assets and custodians"]
    C --> D["Forensic imaging and log preservation"]
    D --> E["Timeline analysis of access, transfer, and deletion events"]
    E --> F{"Evidence of unauthorized copying or transfer?"}
    F -- Yes --> G["Identify recipients and onward use"]
    F -- No --> H["Document findings and close or monitor"]
    G --> I["Trace financial benefit and payments"]
    I --> J["Quantify loss and unjust enrichment"]
    J --> K["Remediate: demand letter, injunction, referral, controls"]
    H --> L["Lessons learned"]
    K --> L
```

**Phase 1: Preservation and scoping.**

- Engage counsel first. A counsel-directed engagement (often called a Kovel arrangement in U.S. practice) helps preserve privilege.
- Issue a legal hold. Suspend log rotation and auto-deletion, and preserve email, repositories, cloud audit logs, VPN, badge, and print logs.
- Identify the suspected trade secrets *with particularity*. Some jurisdictions (for example California, CCP § 2019.210) require this before discovery.
- Confirm that monitoring and imaging are lawful. Consent through policy, employment law, and privacy rules (for example EU works council and proportionality requirements, U.S. ECPA and Stored Communications Act) all vary.

**Phase 2: Digital forensic acquisition.**

- Create forensic images of laptops, mobile devices, and relevant cloud accounts using accepted tools (for example EnCase, FTK, Magnet AXIOM, Cellebrite) and document chain of custody and hash values.
- Collect server, proxy, DLP, MDM, repository, VPN, and badge logs.

**Phase 3: Analysis.**

- Build a unified timeline of file access, copies, transfers, deletions, and device connections around key dates (offer, notice, last day).
- Apply file metadata analysis (created, modified, and accessed times) and hash matching to link files on external devices to originals.
- For code, perform comparison between the owner's and the accused party's repositories or products, using abstraction-filtration-comparison for copyright and similarity analysis for trade secrets.
- Examine email and messaging for contact with competitors and for evidence of concealment.

**Phase 4: Financial tracing.**

- Obtain bank, brokerage, and payment records through lawful process.
- Analyze unexplained deposits, compensation changes, entity formation records, consulting invoices, and equity grants.
- Use the **net worth method** (comparing changes in assets and liabilities to known income) to identify unexplained wealth.
- Review corporate card, expense, and procurement records for preparation costs.
- For vendors, compare the vendor master data (addresses, banks, owners) with employee records.

**Phase 5: Quantification and reporting.**

- Select damages methods using the decision framework above, test assumptions, and perform sensitivity analysis.
- Separate facts from inferences in the report, and document limitations.
- Prepare for challenge under *Daubert* and FRE 702.

**Phase 6: Interviews.**

- Interview process owners and IT first, and the subject last, with counsel guidance and appropriate *Upjohn* warnings for corporate interviews.
- Document responses, avoid threats, and respect employment and privacy rules.

#### SQL Screening Example

The query below flags employees who accessed restricted repositories in the 30 days before their separation notice. Table and column names are assumptions, and date-interval syntax varies by database.

```sql
WITH crown_access AS (
  SELECT f.employee_id,
         COUNT(DISTINCT f.file_id)       AS files_accessed,
         SUM(f.bytes_out) / 1048576.0    AS mb_out
  FROM file_access_log f
  JOIN hr_separations s
    ON s.employee_id = f.employee_id
   AND f.event_ts BETWEEN s.notice_date - INTERVAL '30' DAY AND s.last_day
  WHERE f.repository_id IN (SELECT repo_id FROM crown_jewel_repos)
  GROUP BY f.employee_id
)
SELECT c.employee_id,
       c.files_accessed,
       c.mb_out,
       b.avg_mb_out_30d AS baseline_mb,
       c.mb_out / NULLIF(b.avg_mb_out_30d, 0) AS ratio_to_baseline
FROM crown_access c
JOIN user_baseline b ON b.employee_id = c.employee_id
WHERE c.mb_out > 3 * b.avg_mb_out_30d
ORDER BY ratio_to_baseline DESC;
```

#### Python Baseline-Anomaly Example

```python
import statistics as st

def exfil_anomaly(baseline_mb, recent_mb):
    mu = float(st.mean(baseline_mb))
    sd = st.stdev(baseline_mb)
    r_mu = float(st.mean(recent_mb))
    return {
        "baseline_mean": round(mu, 2),
        "baseline_sd": round(sd, 2),
        "recent_mean": round(r_mu, 2),
        "z": round((r_mu - mu) / sd, 2),
        "ratio": round(r_mu / mu, 2),
    }

baseline = [100, 120, 90, 110, 100, 105, 95, 115, 100, 105]
recent = [180, 220, 260]
print(exfil_anomaly(baseline, recent))
```

**Output**

```text
{'baseline_mean': 104.0, 'baseline_sd': 9.07, 'recent_mean': 220.0, 'z': 12.79, 'ratio': 2.12}
```

[Inference] A high z-score or ratio is a prioritization signal, not proof. Legitimate projects, handovers, and backups also cause spikes. Real transfer data is often heavy-tailed, so robust statistics (median and median absolute deviation) can be more reliable than mean and standard deviation. Review context and business purpose before drawing conclusions.

### Reported Cases

Figures below come from public reporting and court records, are approximate, and should be verified against primary sources.

| Case | Summary | Takeaway |
| --- | --- | --- |
| Coca-Cola (2006) | Employees were prosecuted after trying to sell confidential product information to a competitor, who reported the approach to the owner | Detection through a counterparty; criminal exposure for insiders |
| Walter Liew / DuPont | Convicted in 2014 of economic espionage and related charges concerning titanium dioxide process technology for state-linked buyers | EEA § 1831 prosecution; long-term, relationship-based theft |
| DuPont v. Kolon Industries | A 2011 jury awarded about $919.9M over aramid fiber trade secrets; the verdict was later vacated on appeal and the matter settled in 2015 for a reported $275M | Damages can be volatile on appeal and subject to apportionment challenges |
| Waymo v. Uber (2017–2018) | Waymo alleged that a former engineer downloaded thousands of files before leaving. The civil case settled with Uber issuing equity to Waymo, reported at about $245M. The engineer later pleaded guilty to one count of trade secret theft | A receiving company can face major exposure from a hire's conduct |

### Prevention and Internal Controls

**Legal link between controls and protection.** Courts examine whether the owner took *reasonable measures* to protect secrecy. The same controls that deter theft are therefore evidence needed to establish legal protection.

| Risk | Preventive control | Detective control | Forensic test |
| --- | --- | --- | --- |
| Departing-employee theft | Exit procedure: access removal, device return, reminder of obligations, DTSA-compliant agreements | Elevated monitoring from notice date; DLP and UEBA alerts | Device imaging and timeline for high-risk departures |
| Over-broad access | Data classification; least privilege; periodic access recertification | Access anomaly reports | Access-rights versus role analysis |
| Source code and R&D leakage | Repository access controls; branch protections; code-signing | Clone and download alerts | Repository audit log review |
| Customer and pricing data misuse | Role-based CRM access; export restrictions | Export and report-run monitoring | CRM export log analysis |
| Third-party leakage | NDAs; audit rights; need-to-know sharing; secure data rooms | Vendor monitoring; periodic audits | Royalty and production reconciliation |
| Unauthorized production or overruns | Production quotas; serialized parts; scrap tracking | Yield and shipment reconciliation | Component-to-shipment reconciliation |
| Tainted hires | Onboarding certifications; clean-room protocols; legal screening | Review of new-hire devices and files | Pre-hire and post-hire file comparison |
| Weak secrecy evidence | Trade secret register; marking and labeling; documented policies | Periodic secrecy-measure audits | Review of documented reasonable measures |
| Detection gaps | Canary documents and honeytokens; document fingerprinting | Alert triage with documented escalation | Test of alert-to-response effectiveness |
| Accounting blind spots | Reconciliation of IP register to capitalized assets and R&D cost records | Impairment trigger monitoring | Review of valuation support and subsequent events |

**Governance elements**

- A board- or audit-committee-level owner for IP and information protection, with an enterprise IP risk assessment ranking assets by expected loss.
- An insider threat program with HR, legal, security, and finance participation (for example aligned to the CERT Common Sense Guide to Mitigating Insider Threats).
- Technical control alignment with frameworks such as NIST Cybersecurity Framework 2.0, NIST SP 800-53 and 800-171 (where applicable), and ISO/IEC 27001.
- A whistleblower channel and agreements with protected-disclosure carve-outs (DTSA § 1833(b), SEC Rule 21F-17).
- Mandatory leave or rotation for high-access roles, and documented incident response playbooks including breach-notification timelines.

**Practical Tips**

- Prioritize "crown jewel" assets first. Protecting everything equally protects nothing well.
- Preserve evidence before confronting a suspected insider, since confrontation often triggers deletion.
- Do not rely on departure-day device returns alone. Copies often leave earlier through channels not tied to the device.
- Align HR, legal, IT, and finance. Silos delay detection and weaken legal positions.
- Document secrecy measures contemporaneously, because courts weigh evidence of reasonable measures that existed at the time.

### Limitations and Caveats

- Statutes, penalties, thresholds, case law, and regulatory deadlines vary by jurisdiction and change over time. Verify current requirements with counsel.
- Hypothetical examples are simplified. Real damages require case-specific data, apportionment, and expert testing.
- Behavioral, statistical, and risk-window observations are screening heuristics, [Inference], not proof of wrongdoing.
- Forensic artifact availability depends on system configuration, logging, and retention.
- Case figures are drawn from public reporting and are approximate.
- Accounting references are illustrative. Apply the standards and policies applicable to the specific entity and facts.

**Conclusion**

Theft of intellectual property and confidential information removes value without removing the asset, so detection depends on access logs, behavioral signals, and financial anomalies rather than missing inventory. Forensic accountants contribute by tracing benefits and payments, valuing the stolen asset, and quantifying losses and unjust enrichment using lost profits, avoided cost, relief-from-royalty, and reasonable royalty methods. Because internally generated IP rarely appears on the balance sheet, the accounting effect often shows up through impairment, contingencies, disclosure, and tax rather than a direct write-off. The strongest defense combines data classification, least-privilege access, exit controls, monitoring, and well-documented secrecy measures. Those measures reduce loss and also support the legal claim that the information was a protected secret.

**Related Topics**

- Trade secret law and the Defend Trade Secrets Act
- Insider threat programs and behavioral analytics
- Digital forensics and chain of custody
- Data loss prevention, UEBA, and CASB monitoring
- Intangible asset valuation (relief-from-royalty, multi-period excess earnings)
- Damages methodologies and *Daubert* challenges
- Royalty compliance auditing and license management
- Insider trading and misuse of material non-public information
- Cybersecurity incident disclosure and SEC Form 8-K Item 1.05
- Conflicts of interest and side businesses built on employer information
- Net worth method and lifestyle analysis
- Third-party and supply chain risk management