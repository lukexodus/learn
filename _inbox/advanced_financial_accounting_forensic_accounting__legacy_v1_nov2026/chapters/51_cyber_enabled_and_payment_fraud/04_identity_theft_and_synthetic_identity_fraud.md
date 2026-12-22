## Identity Theft and Synthetic Identity Fraud


### Definitions and Scope

**Identity theft** is the unauthorized use of a real person's personally identifiable information (PII) to obtain money, credit, goods, services, benefits, or other advantage. A real victim exists whose name, Social Security number (SSN) or other national identifier, date of birth, account credentials, or biometric data was misused.

**Synthetic identity fraud** builds a new, fictitious identity and uses it to commit fraud. The Federal Reserve-led industry definition, released in April 2021, describes it as the use of a combination of PII to fabricate a person or entity in order to commit a dishonest act for personal or financial gain. The definition is voluntary and is not intended to create regulatory or reporting requirements, liability for fraud losses, or any legal status. A synthetic identity typically combines at least one real, verifiable element (often an SSN) with invented or borrowed elements (name, date of birth, address, phone, email). [acamstoday](https://www.acamstoday.org/?p=28980)[fedpaymentsimprovement](https://fedpaymentsimprovement.org/?p=28869)

| Dimension | Traditional identity theft | Synthetic identity fraud |
| --- | --- | --- |
| Identity used | A real person's complete identity | A fabricated identity, usually anchored on one real identifier |
| Victim awareness | Victim often notices quickly (bills, alerts, credit report) | No one monitors the identity, so there may be no complaint for years |
| Typical timeline | Fast: days to weeks | Slow: months to years of "nurturing" before cash-out |
| Detection signal | Victim dispute or credit-file alert | Behavioral and network patterns, or the eventual non-payment |
| Loss classification | Usually recorded as fraud | Frequently recorded as credit loss or bad debt |
| Harm to real persons | Direct and obvious | Often indirect (a child, deceased person, or other SSN holder with a polluted file) |

Closely related categories investigators must separate: **account takeover** (attacker controls an existing account), **first-party fraud** (a real person deliberately defaults or misrepresents), **impersonation scams** (victim sends money under deception), and **business identity theft** (misuse of a company's name, tax ID, or registration).

**Key Points**

- Identity theft and synthetic identity fraud are different crimes with different evidence, victims, and loss patterns. Misclassification distorts loss reporting, risk models, and recovery.
- Synthetic identities exploit gaps in identity verification and credit-file logic, and can mature for a long period before a "bust-out."
- Investigation relies on entity resolution and link analysis across shared attributes, backed by authoritative verification sources, not on a single red flag.
- Many synthetic losses are booked as credit losses. Retrospective reclassification is a core forensic accounting task.
- Legal and regulatory positions are jurisdiction-dependent and should be confirmed with counsel.

### Threat Landscape

**Identity theft volume.** The figures below come from reporting systems, each of which measures something different. They should not be added together.

- Consumers filed roughly 1.135 million identity theft reports with the FTC in 2024, up about 9.5% from the prior year. New-account fraud accounts for roughly 90% of credit-card identity theft in the FTC data cited by a secondary compilation. A secondary analysis reports 1,157,317 FTC identity theft reports through the third quarter of 2025, which already exceeded the full-year 2024 total. Confirm against the FTC's published data, since the agency's detailed 2025 breakdown may not yet be available. [Identity Theft Statistics (2026) +2](https://walnutinvest.com/stats/identity-theft-statistics)
- The FBI's IC3 recorded 31,675 identity theft complaints in 2025 with reported losses of about $185.8 million. IC3 data reflects only complaints that victims submit to the FBI. [finsidersbrasil](https://uploads.finsidersbrasil.com.br/2026/04/2025_IC3Report.pdf)
- Javelin Strategy and Research estimated identity fraud costs of $27.3 billion in 2025 and 36 million victims of identity fraud and scams combined. Survey-based estimates differ in method from complaint-based counts. [review42](https://resources.review42.com/identity-theft-statistics/)

**Synthetic identity exposure.** Estimates vary widely because the crime is hard to see and loss classification is inconsistent.

- The Federal Reserve has cited an industry estimate of $35 billion in synthetic identity fraud losses for 2023, but does not produce its own loss count. [deepstrike](https://deepstrike.io/blog/synthetic-identity-fraud-statistics)
- TransUnion research found that synthetic identities linked to newly opened accounts exposed US lenders to more than $3.3 billion in potential losses by the end of 2024. A later report cites $2.4 billion of US credit available to suspected synthetic identities in June 2026. [omniwatch](https://omniwatch.com/blog/types-of-identity-theft-a-complete-guide/)[deepstrike](https://deepstrike.io/blog/synthetic-identity-fraud-statistics)
- Payments experts quoted by the Federal Reserve estimate that 1% to 3% of US bank and fintech accounts may be synthetic. [deepstrike](https://deepstrike.io/blog/synthetic-identity-fraud-statistics)
- The Federal Reserve has noted that synthetics are hard to track partly because they can be difficult to tell apart from standard identity theft. [nationalmortgagenews](https://www.nationalmortgagenews.com/news/how-fed-aims-to-help-lenders-spot-synthetic-identity-fraud)

[Inference: the wide spread between exposure figures and loss estimates reflects different definitions, time frames, and classification practices, not necessarily a change in the underlying threat.]

### Taxonomy of Identity Theft

| Type | Description | Typical evidence |
| --- | --- | --- |
| New-account fraud | Credit cards, loans, or accounts opened in the victim's name | Applications, credit inquiries, mailing and contact data |
| Account takeover | Existing accounts controlled by the attacker | Login, device, and credential-change logs |
| Tax refund identity theft | False return filed with the victim's tax ID | Tax authority records, refund deposit account |
| Benefits and unemployment fraud | Claims filed under stolen identities | Agency claim data, payment destination accounts |
| Medical identity theft | Use of identity or insurance information for care or claims | Provider and payer records, altered medical history |
| Employment identity theft | Another person works under the victim's SSN | Wage and tax records that do not match the victim's work history |
| Child identity theft | A minor's SSN is used, often undetected until adulthood | Credit file that exists for a minor, SSN issuance records |
| Deceased-person identity theft ("ghosting") | A deceased person's identifiers are reused | Death records, estate and credit file activity after death |
| Criminal identity theft | An offender gives a victim's identity to law enforcement | Arrest and booking records, biometric mismatch |
| Mortgage, title, and property fraud | Identity used to transfer or encumber property | Recorded deeds, notary and closing records |
| Business identity theft | A company's name or tax ID is used to open accounts or obtain credit | Corporate filings, trade credit data |
| Synthetic identity fraud | A fabricated identity | Entity-link patterns, thin or oddly built credit file |

### How Synthetic Identities Are Constructed and Used

**Identity elements.** Common elements include SSN, name, date of birth, address, phone number, email address, device and IP, and sometimes fabricated or altered documents.

**Sources of the anchoring identifier.** Frequently exploited sources include:

- Children's SSNs, because minors have no credit file and no one monitors them.
- Deceased persons' SSNs.
- SSNs of people with little credit activity, such as recent immigrants or the elderly.
- Data obtained through breaches or sold on illicit markets.
- Misuse of schemes that sell "credit profile numbers," which are not legitimate substitutes for SSNs.

**Construction approaches** (commonly described categories, not a legal classification): manipulation (altering elements of a real identity), compilation (combining real and invented elements), and fabrication (inventing nearly everything).

**SSN issuance context.** The Social Security Administration began randomizing SSN assignment in 2011, which removed the geographic meaning of the first digits. The consequence is that older "area number" plausibility checks are no longer reliable for newer SSNs, and verification against the issuing record matters more. [acamstoday](https://www.acamstoday.org/?p=28980)

**Lifecycle.**

```mermaid
flowchart TD
    A["Acquire real identifier: child SSN, deceased SSN, breached data"] --> B["Assemble identity: name, date of birth, address, phone, email, device"]
    B --> C["Create credit footprint: applications, rejections create a bureau file"]
    C --> D["Build history: authorized-user tradelines, secured cards, small loans, on-time payments"]
    D --> E["Increase limits and add products across multiple lenders"]
    E --> F["Bust-out: maximize borrowing, cash advances, transfers out"]
    F --> G["Stop paying and disappear"]
    G --> H["Account charged off, often recorded as credit loss"]
    H --> I["Retrospective review reclassifies as fraud"]
```

**Typical stage durations** vary widely. A footprint-building phase commonly lasts from several months to a few years, and the bust-out itself can be completed in days to weeks. [Inference: individual rings adapt their timing to the controls they expect.]

**Modern enablers.** Generative AI can produce convincing identity documents, profile photos, and voice. Deepfake or injected video can be used to attempt to pass remote identity verification. Industry commentary describes identity fraud and scam losses as increasingly shaped by AI-enabled tools. In November 2024 FinCEN issued an alert on fraud schemes involving deepfake media. Verify the current text and any later guidance. [sqmagazine](https://sqmagazine.co.uk/identity-theft-statistics/)

### Entity Relationships in a Synthetic Ring

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="100%" role="img" aria-label="Shared attributes linking synthetic identities">
<title>Shared Attributes Linking Synthetic Identities (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="17" font-weight="bold" fill="currentColor">Shared Attributes Linking Synthetic Identities (svg_diagram)</text>
<rect x="300" y="46" width="180" height="40" rx="6" fill="#c62828" fill-opacity="0.25" stroke="currentColor" />
<text x="390" y="71" text-anchor="middle" font-size="13" fill="currentColor">Shared SSN (ends 1234)</text>
<circle cx="150" cy="190" r="48" fill="#1565c0" fill-opacity="0.22" stroke="currentColor" />
<text x="150" y="186" text-anchor="middle" font-size="13" fill="currentColor">Identity A</text>
<text x="150" y="203" text-anchor="middle" font-size="11" fill="currentColor">Name 1, DOB 1</text>
<circle cx="390" cy="190" r="48" fill="#1565c0" fill-opacity="0.22" stroke="currentColor" />
<text x="390" y="186" text-anchor="middle" font-size="13" fill="currentColor">Identity B</text>
<text x="390" y="203" text-anchor="middle" font-size="11" fill="currentColor">Name 2, DOB 1</text>
<circle cx="630" cy="190" r="48" fill="#1565c0" fill-opacity="0.22" stroke="currentColor" />
<text x="630" y="186" text-anchor="middle" font-size="13" fill="currentColor">Identity C</text>
<text x="630" y="203" text-anchor="middle" font-size="11" fill="currentColor">Name 3, DOB 2</text>
<line x1="350" y1="86" x2="170" y2="146" stroke="currentColor" stroke-width="2" />
<line x1="390" y1="86" x2="390" y2="142" stroke="currentColor" stroke-width="2" />
<line x1="430" y1="86" x2="610" y2="146" stroke="currentColor" stroke-width="2" />
<rect x="180" y="296" width="180" height="40" rx="6" fill="#f9a825" fill-opacity="0.25" stroke="currentColor" />
<text x="270" y="321" text-anchor="middle" font-size="13" fill="currentColor">Shared phone number</text>
<rect x="420" y="296" width="180" height="40" rx="6" fill="#2e7d32" fill-opacity="0.25" stroke="currentColor" />
<text x="510" y="321" text-anchor="middle" font-size="13" fill="currentColor">Shared device identifier</text>
<line x1="185" y1="232" x2="250" y2="296" stroke="currentColor" stroke-width="2" />
<line x1="365" y1="232" x2="290" y2="296" stroke="currentColor" stroke-width="2" />
<line x1="410" y1="232" x2="490" y2="296" stroke="currentColor" stroke-width="2" />
<line x1="610" y1="232" x2="530" y2="296" stroke="currentColor" stroke-width="2" />
</svg>

### Forensic Investigation Methodology

#### Phase 1: Classify the Case

Before collecting evidence, determine which fraud type is most consistent with the facts.

| Observation | Points toward |
| --- | --- |
| A real person disputes the account and reports not applying | True-person identity theft |
| No one claims the identity, contact data does not trace to a person, and payments never started or stopped abruptly | Synthetic identity or first-party fraud |
| Same SSN with multiple names or dates of birth | Synthetic or identity manipulation |
| Existing customer, credentials changed, then transfers | Account takeover |
| Real person applied, provided true data, then defaulted | First-party fraud or credit loss |
| Very thin or newly created credit file for an adult, plus authorized-user tradelines on unrelated accounts | Synthetic footprint-building |

Classification may change as evidence develops. Document the reasoning and the alternatives considered.

#### Phase 2: Preserve and Collect

- **Application records:** all submitted data, timestamps, IP addresses, device fingerprints, document images, selfie or liveness results, and responses from each verification vendor. Preserve the original images, not only the pass or fail result.
- **Credit bureau files:** header data, inquiries, tradelines, authorized-user relationships, and address and name variations at each bureau.
- **SSN verification results:** results from consent-based SSN verification, where available. The SSA's electronic Consent Based SSN Verification (eCBSV) service, launched in June 2020, lets permitted entities verify in real time whether a name, date of birth, and SSN combination matches SSA records, provided they obtain the individual's written consent. SSA reported that 21 entities participated through fiscal 2024. A GAO audit found that SSA lacked strategies and tradeoff assessments for expanding the service's use. [Inference: coverage and uptake are still limited, so many institutions may have onboarded without an SSA match.] [biometricupdate](https://www.biometricupdate.com/202410/report-synthetic-identity-fraud-is-growing)[deepstrike](https://deepstrike.io/blog/synthetic-identity-fraud-statistics)
- **Address and contact intelligence:** commercial mail receiving agency (private mailbox) addresses, vacant or non-residential addresses, phone type (VoIP, prepaid, recently activated), email domain age and pattern.
- **Behavioral and network data:** device and browser fingerprints, proxies and virtual private networks, session behavior, copy-and-paste or scripted input patterns.
- **Transaction records:** payments, balance and utilization trends, cash advances, transfers out, third-party payment sources, and destination accounts.
- **Collections and servicing records:** contact attempts, returned mail, and any statement that the person does not exist.
- **Consortium and shared data:** fraud databases, and peer-institution information where lawful sharing is available. Participation in FinCEN's voluntary 314(b) information-sharing program can allow institutions to alert one another when the same synthetic identity surfaces at multiple banks. [fluxforce](https://www.fluxforce.ai/glossary/synthetic-identity-fraud)

Preserve under legal hold, and record the chain of custody for each data source.

#### Phase 3: Entity Resolution and Link Analysis

Build a graph in which identities are linked by shared attributes (SSN, phone, email, device, address, bank account, employer). Look for clusters in which many nominally unrelated identities share a small number of attributes.

```sql
-- SSNs associated with multiple names or dates of birth (use hashed identifiers)
SELECT ssn_hash,
       COUNT(DISTINCT UPPER(last_name || '|' || first_name)) AS distinct_names,
       COUNT(DISTINCT dob) AS distinct_dobs,
       COUNT(*) AS applications
FROM applications
WHERE app_ts >= DATEADD(month, -24, CURRENT_DATE)
GROUP BY ssn_hash
HAVING COUNT(DISTINCT UPPER(last_name || '|' || first_name)) >= 2
    OR COUNT(DISTINCT dob) >= 2;

-- Attribute values shared by several otherwise unrelated identities
SELECT attr_type, attr_value, COUNT(DISTINCT ssn_hash) AS distinct_identities
FROM application_attributes  -- phone, email, device_id, address_key, bank_acct
GROUP BY attr_type, attr_value
HAVING COUNT(DISTINCT ssn_hash) >= 3;
```

```python
import networkx as nx

def build_identity_graph(rows):
    """rows: iterable of (identity_id, attr_type, attr_value) tuples."""
    g = nx.Graph()
    for identity_id, attr_type, attr_value in rows:
        id_node = ("id", identity_id)
        attr_node = (attr_type, attr_value)
        g.add_edge(id_node, attr_node)
    return g

def suspicious_clusters(g, min_identities=3):
    clusters = []
    for comp in nx.connected_components(g):
        ids = [n for n in comp if n[0] == "id"]
        if len(ids) >= min_identities:
            clusters.append({"identities": len(ids), "nodes": len(comp)})
    return sorted(clusters, key=lambda c: c["identities"], reverse=True)
```

Shared attributes also occur innocently, for example family members sharing an address or an employer's switchboard number. Weight each shared attribute by its rarity. For an attribute value shared by $n_v$ identities out of $N$ total:

$$w_v = \ln\!\left(\frac{N}{n_v}\right)$$

A shared value linking two identities among a million is strong evidence. A shared value linking thousands (a common public Wi-Fi network) is weak. Similarity between two identities' attribute sets $A$ and $B$ can also be measured with the Jaccard index:

$$J(A,B) = \frac{|A \cap B|}{|A \cup B|}$$

The queries use placeholders for table and column names, and behavior varies by platform. Hash or tokenize SSNs in analytic datasets for privacy.

#### Phase 4: Test Identity Plausibility

Questions to test, each supported by a record:

- Does the SSN exist, and does it match the name and date of birth at the issuing agency?
- Was the SSN issued at a time consistent with the claimed date of birth, recognizing that post-2011 randomization limits older heuristics?
- Does the credit file's age match the claimed age of the applicant?
- Do authorized-user tradelines come from unrelated individuals?
- Does the address history show a coherent residence, or only mailbox drops and short stays?
- Do phone and email show a history, or were they created shortly before applying?
- Are the supplied documents authentic, or do they show template reuse, metadata anomalies, or image manipulation?
- Did selfie or liveness checks involve signs of injected or replayed media?

#### Phase 5: Identify and Notify Real Victims

For synthetic cases anchored on a real SSN, the SSN holder may suffer credit-file contamination without ever being an applicant. Identify the SSN holder where possible, notify through appropriate channels, and consider whether a victim-assistance process applies.

#### Phase 6: Quantify and Reclassify Losses

Review charged-off accounts for synthetic indicators: no verifiable contact after origination, first-payment default or only minimal payments, rapid limit growth followed by maxed utilization, shared attributes with known synthetic clusters, and failed or never-completed identity verification. Reclassify and record the loss as fraud where the evidence supports it, and measure the effect on loss rates and models.

#### Phase 7: Trace Proceeds and Report

Follow cash-out routes: cash advances, peer-to-peer transfers, wire and ACH to mule or shell accounts, purchases of resalable goods, and cryptocurrency purchases. Coordinate with law enforcement and prepare required regulatory reports (see below).

### Detection Analytics

**Model performance metrics.** For a detection process with true positives $TP$, false positives $FP$, and false negatives $FN$:

$$\text{Precision} = \frac{TP}{TP+FP}, \quad \text{Recall} = \frac{TP}{TP+FN}, \quad F_1 = \frac{2PR}{P+R}$$

**Early-warning indicators for bust-out.**

- Rapid utilization ramp toward the credit limit.
- Multiple recent limit-increase requests, especially followed by large spends.
- Cash advances and peer-to-peer or wire transfers out shortly after limit increases.
- Payments from third-party accounts or from accounts that themselves belong to suspicious clusters.
- Large payments followed by immediate re-use of available credit (a pattern sometimes called "kiting").
- Simultaneous activity across several lenders for identities in the same cluster.

**Weighting and thresholds.** Calibrate rules against historical confirmed cases and the cost of false positives, which fall on genuine customers with thin credit files. [Inference: thin-file customers who are legitimate (young adults, recent immigrants) are at high risk of false rejection if rules are not tuned carefully.]

### Controls

| Layer | Control | Threat addressed | Residual weakness |
| --- | --- | --- | --- |
| Onboarding | Document authenticity checks and selfie matching with presentation-attack detection | Forged documents, impersonation | Injection attacks, high-quality fakes |
| Onboarding | Consent-based SSN verification against the issuing agency | Fabricated or mismatched SSN data | Fraudsters with enough data to obtain consent, limited coverage |
| Onboarding | Phone, email, and address intelligence (age, type, reputation) | Newly created contact data | Aged accounts bought or farmed |
| Onboarding | Device and behavioral analysis | Scripted and repeat applications | Residential proxies, device spoofing |
| Network | Graph analytics and entity resolution across applicants and accounts | Rings of linked identities | Ring operators vary attributes |
| Portfolio | Early-warning monitoring of utilization and payment sources | Bust-out | Slow-burn identities |
| Portfolio | Retrospective review and reclassification of charge-offs | Misclassified loss and poor model training | Resource-intensive |
| Information sharing | Consortium data, 314(b) sharing | Cross-institution reuse | Participation gaps |
| Consumer | Credit freezes, including for minors, and monitoring | True-person identity theft, child identity theft | Does not prevent synthetic use of a fabricated profile |
| Tax and benefits | Identity protection PINs, enhanced agency verification | Refund and benefits fraud | Agency capacity and false positives |
| Governance | Identity theft prevention program and red-flags procedures, staff training | Missed red flags | Process drift |

**Standards and guidance.** NIST SP 800-63 (identity proofing and authentication guidelines, whose current revision defines identity assurance levels), the Federal Reserve's synthetic identity fraud mitigation toolkit and definition, FinCEN guidance and alerts, and FFIEC resources. Confirm the current versions.

### Legal and Regulatory Considerations

**Criminal law (US illustrations).**

- Fraud in connection with identification documents and information, 18 U.S.C. § 1028.
- Aggravated identity theft, 18 U.S.C. § 1028A, which carries a mandatory consecutive sentence when the identity of another person is used during certain predicate offenses. Application to wholly fictitious identities can be contested, since the statute refers to "another person." [Inference: whether a synthetic identity that incorporates a real SSN satisfies this element depends on the facts and case law.]
- Access device fraud (§ 1029), wire fraud (§ 1343), bank fraud (§ 1344), and conspiracy.
- Other jurisdictions have comparable offenses.

**Identity verification and AML duties (US).** Banks must maintain a customer identification program under the USA PATRIOT Act, collecting identifying information and verifying identity within a reasonable time, and must apply customer due diligence requirements. Institutions file suspicious activity reports on known or suspected fraud. Failure to detect a synthetic portfolio can attract supervisory criticism of identity verification and monitoring. [Inference: examiners focus on whether controls were reasonable for the institution's risk profile.]

**Identity theft prevention.** The Red Flags Rule requires covered financial institutions and creditors to maintain a written identity theft prevention program. Under the Fair Credit Reporting Act, consumer reporting agencies must block information resulting from identity theft within a short statutory period after receiving appropriate proof, and furnishers have related duties. Confirm the current text and deadlines.

**Consumer liability.** For credit cards, the Truth in Lending Act generally caps the cardholder's liability for unauthorized use, and for electronic fund transfers Regulation E sets tiered limits. For synthetic identity fraud, there is typically no individual liable party whose protections apply, so the loss rests with the lender or issuer, subject to recoveries.

**Privacy and data protection.** Evidence handling must respect data-protection laws, such as the Gramm-Leach-Bliley Act safeguards requirements, state privacy and breach-notification laws, and, where applicable, the GDPR. Hash or minimize sensitive identifiers in analytics, and restrict access to case files.

**Evidence and admissibility.** Business-records foundations for application, vendor, and bureau data should be established early. Preserve vendor responses and decision logs, since automated verification results are central evidence.

### Worked Examples

**Example 1: Link analysis of an application cluster**

An institution reviews five applications received over eight months.

| App | Name | DOB | SSN (hashed ID) | Phone | Device | Address |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | A. Rowan | 1994-03-02 | S-7731 | P-01 | D-11 | Unit 245, private mailbox store |
| 2 | A. Rowan | 1994-03-02 | S-7731 | P-01 | D-11 | Unit 245, private mailbox store |
| 3 | A. Rowen | 1994-03-02 | S-7731 | P-01 | D-12 | 18 Alder St |
| 4 | M. Pereda | 1993-11-19 | S-7731 | P-02 | D-12 | 18 Alder St |
| 5 | J. Lindqvist | 1995-06-30 | S-7731 | P-02 | D-13 | Unit 245, private mailbox store |

**Output (analysis)**

- One SSN hash appears with four name variants and three dates of birth, which is inconsistent with a single real person.
- Phone, device, and address values recur across names, and one address is a commercial mailbox store. These attribute links connect all five applications in one graph component.
- The pattern fits a synthetic ring that reuses a real SSN with manufactured identities, or an identity-manipulation scheme. It does not yet prove which.
- Next steps: run an SSA match through consent-based verification, check death and child-SSN indicators, review credit file ages and tradelines for each name, trace the accounts opened and their transaction histories, and identify the real SSN holder.

**Example 2: Bust-out exposure**

A ring of 40 synthetic identities, each approved by 4 lenders, reaches an average of $8,000 in credit limits per account by month 18.

$$\text{Exposure} = 40 \times 4 \times 8{,}000 = \$1{,}280{,}000$$

At bust-out, utilization reaches 95% and recoveries are 3% of the drawn balance:

$$\text{Net loss} = 1{,}280{,}000 \times 0.95 \times (1 - 0.03) = \$1{,}179{,}520$$

**Output**

| Item | Amount |
| --- | --- |
| Total credit exposure | $1,280,000 |
| Drawn at bust-out (95%) | $1,216,000 |
| Recovery (3% of drawn) | $36,480 |
| Net loss | $1,179,520 |

If 70% of these charged-off balances were originally recorded as credit losses, only about 30% of the $1,179,520, or roughly $353,856, appears in the fraud loss ledger. The rest sits in credit-loss reserves and models. This is why retrospective reclassification matters to both reported fraud rates and model training.

**Example 3: Detection model performance**

A detection process flags 500 applications for review. Of these, 120 are confirmed synthetic. The total number of synthetic applications in the population was 200.

$$P = \frac{120}{500} = 24\%, \quad R = \frac{120}{200} = 60\%$$



$$F_1 = \frac{2 \times 0.24 \times 0.60}{0.24 + 0.60} \approx 34.3\%$$

**Output**

| Metric | Value |
| --- | --- |
| Precision | 24% |
| Recall | 60% |
| F1 score | about 34% |
| Missed synthetic applications | 80 |
| Legitimate applications reviewed unnecessarily | 380 |

Review capacity and the cost of a missed synthetic identity should guide the choice of threshold. Precision of 24% may be acceptable if review is cheap and each missed bust-out is expensive, and unacceptable if reviews delay many genuine applicants.

**Example 4: Child SSN discovered at adulthood**

At age 18, a student is denied a loan and finds a credit file with three tradelines and collections accounts opened a decade earlier. The student never applied for credit.

Investigation steps:

1. Obtain files from all three bureaus and record every name, address, phone, and tradeline source.
2. Confirm with the SSA that the SSN was issued in the student's early childhood and verify the date of birth on record.
3. Compare the applications behind each tradeline: the applicants used different names, a different date of birth, and a private-mailbox address.
4. Request preservation and records from each creditor, including the original applications and vendor verification results.
5. Prepare an identity theft report for the victim, and use it to request blocking of the fraudulent items and to dispute the accounts.
6. Place a credit freeze on the file and consider whether related benefits or tax records have also been misused.

**Output (findings structure):** the evidence supports a finding that the SSN was used by unknown parties under at least three identities. The student is a victim. The creditors' losses arise from synthetic or manipulated identities. Both sets of facts should appear in the report.

### Common Pitfalls and Red Flags

- Treating a successful credit bureau match as proof that the applicant exists. Synthetic identities can build matching files.
- Equating "SSN valid" with "SSN belongs to this applicant."
- Relying on older SSN area-number heuristics for SSNs issued after randomization.
- Booking bust-out losses as ordinary credit losses and training models on mislabeled data.
- Over-rejecting thin-file applicants who are genuine, which creates customer harm and discriminatory-impact risk.
- Examining each application in isolation and missing cross-application links.
- Retaining only pass or fail verification results and losing the underlying evidence.
- Ignoring the real people whose identifiers were used.
- Over-attributing: shared devices, addresses, or phones can have innocent explanations.

### Documentation Checklist for the Investigation File

1. Scope, authority, and chain of custody for each evidence source.
2. Classification rationale, with the alternatives considered.
3. Entity-resolution method, including attribute weights and thresholds used.
4. Identity plausibility tests and their results.
5. Victim identification and notification steps.
6. Loss quantification and reclassification method, with the population reviewed.
7. Fund tracing results and external requests made.
8. Regulatory filings and law enforcement referrals.
9. Limitations, unavailable data, and assumptions.

**Conclusion**

Identity theft exploits a real person's data, and synthetic identity fraud manufactures a person who does not exist. Both depend on weak identity verification at onboarding, and synthetic fraud adds a long maturation period that hides the crime from standard victim-driven detection. Effective defense combines authoritative verification (including consent-based SSN checks), layered document and biometric controls, device and network intelligence, and graph analytics across applicants and accounts. Effective investigation classifies the case correctly, builds link analysis from preserved evidence, tests whether the identity is plausible, and reclassifies misrecorded losses so that reported fraud, reserves, and models reflect reality.

**Related Topics**

- Account takeover and SIM swap fraud
- Know-your-customer, customer identification, and customer due diligence programs
- Credit bureau data, tradeline manipulation, and authorized-user abuse
- Deepfake and presentation-attack detection in remote onboarding
- Benefits, unemployment, and tax refund fraud investigations
- Money mule networks and cash-out analysis
- Fraud loss classification, charge-off review, and model governance
- Graph analytics and entity resolution for fraud investigation