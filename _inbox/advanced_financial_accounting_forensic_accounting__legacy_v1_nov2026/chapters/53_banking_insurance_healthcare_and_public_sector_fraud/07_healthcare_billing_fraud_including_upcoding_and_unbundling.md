## Healthcare Billing Fraud including Upcoding and Unbundling


### Overview and Scope

Healthcare billing fraud is the knowing submission of false, inflated, or misleading claims to a public or private payer in order to obtain payment the provider is not entitled to receive. Two coding-based schemes dominate enforcement and audit activity:

- **Upcoding** is billing for a higher-paying code than the service, diagnosis, or level of care actually supports.
- **Unbundling** is billing separately for components of a service that payment rules require to be billed together under one comprehensive code, which produces a higher total payment.

Both schemes exploit the same structural weakness. Payers adjudicate millions of claims quickly, based on codes the provider selects, and rely on the provider's attestation that the documentation supports them. Forensic accountants are asked to detect these schemes with data analytics, quantify overpayments with statistical sampling, reconstruct what should have been billed, support or rebut intent, and assess the financial-statement consequences.

The scale is large but imprecise. Annual U.S. national health expenditure is on the order of $5 trillion. The National Health Care Anti-Fraud Association (NHCAA) frequently cites an estimate that 3% of spending is lost to fraud, and up to 10% by some estimates. This figure is widely quoted but cannot be rigorously measured. Government "improper payment" rates are a related but distinct measure: they capture payments that should not have been made, including honest errors and documentation failures, and they do not estimate fraud.

**Key Points**

- Upcoding inflates the *level* of a service. Unbundling inflates the *count* of billed line items.
- Neither requires fabricating a patient or an encounter, so both are hard to detect from a single claim and are best detected statistically across a population of claims.
- Legal liability under the federal False Claims Act does not require specific intent to defraud. Reckless disregard or deliberate ignorance can suffice.
- The forensic task is to separate error, abuse, and fraud using patterns, documentation, and evidence of knowledge.

### Fraud, Abuse, Waste, and Error: Definitions

| Concept | Core characteristic | Typical coding illustration |
| --- | --- | --- |
| Error | Unintentional mistake | A coder selects 99214 when documentation supports 99213 |
| Waste | Overuse or misuse of resources without clear intent to obtain improper payment | Ordering redundant tests as a matter of routine |
| Abuse | Practices inconsistent with accepted business or medical standards that cause unnecessary cost, without proven intent | Routine use of a modifier to bypass edits without a documented basis |
| Fraud | Intentional deception for unauthorized benefit | Systematically billing 99215 for 10-minute visits while knowing the documentation does not support it |

The boundary between abuse and fraud is established by evidence of knowledge and intent. Sustained patterns, training or warnings the provider ignored, financial incentives tied to coding, concealment, and altered records all point toward fraud.

### Healthcare Payment Architecture and Billing Mechanics

Understanding how payers compute payment is a prerequisite for quantifying overpayments.

#### Code Sets and Claim Forms

| Element | Purpose |
| --- | --- |
| CPT (AMA) | Procedure and service codes, including Evaluation and Management (E/M) codes |
| HCPCS Level II | Supplies, drugs, DME, and services not in CPT (for example J-codes, Q-codes) |
| ICD-10-CM / ICD-10-PCS | Diagnosis codes (all settings) and inpatient procedure codes |
| MS-DRG | Inpatient case-mix groups that drive hospital payment |
| Modifiers | Two-character suffixes that alter code meaning (for example 25, 59, XE, XS, XP, XU, 50, 76, 77) |
| Place of Service (POS) | Setting of care, which affects the facility vs non-facility rate |
| NPI | National Provider Identifier for the billing and rendering provider |
| CMS-1500 / 837P | Professional claim |
| UB-04 / 837I | Institutional claim |
| 835 (ERA) | Electronic remittance advice (payment and adjustment detail) |

#### Payment Formulas

Under the Medicare Physician Fee Schedule, each service's payment is built from relative value units (RVUs) for physician work, practice expense, and malpractice, each adjusted by a geographic practice cost index (GPCI), and multiplied by a conversion factor (CF):

$$\text{Payment} = \left[(RVU_{work} \times GPCI_{work}) + (RVU_{PE} \times GPCI_{PE}) + (RVU_{MP} \times GPCI_{MP})\right] \times CF$$

Under the inpatient prospective payment system, payment is approximately the hospital's base rate times the MS-DRG relative weight, plus adjustments:

$$\text{DRG Payment} \approx \text{Base Rate} \times \text{Relative Weight}$$

Because payment is code-determined, any manipulation that moves a claim to a higher-weighted code or to more payable line items converts directly into revenue.

Other payment systems create their own coding incentives:

- **Outpatient Prospective Payment System (OPPS):** payment by Ambulatory Payment Classification (APC), with packaging rules.
- **Skilled nursing facility (SNF):** the Patient Driven Payment Model (PDPM) replaced therapy-minute-based Resource Utilization Groups (RUGs) in October 2019.
- **Home health:** the Patient-Driven Groupings Model (PDGM) took effect in 2020.
- **Medicare Advantage (MA):** capitation adjusted by a diagnosis-based risk score.

#### E/M Coding Fundamentals

For office and outpatient visits, E/M level is selected by medical decision making (MDM) or total practitioner time on the date of the encounter. Since 2023, other E/M categories (hospital, nursing facility, and others) generally follow the same MDM-or-time approach.

| Code (established patient) | MDM | Time threshold (CPT 2024 "met or exceeded") |
| --- | --- | --- |
| 99212 | Straightforward | 10 minutes |
| 99213 | Low | 20 minutes |
| 99214 | Moderate | 30 minutes |
| 99215 | High | 40 minutes |

Guideline details change annually, and payer policies may differ. Verify current CPT and payer rules for the dates of service under review.

#### Claim Lifecycle and Control Points

```mermaid
flowchart LR
    A["Patient encounter"] --> B["Clinical documentation"]
    B --> C["Code assignment: CPT, HCPCS, ICD-10"]
    C --> D["Charge capture and claim build"]
    D --> E["Claim scrubber: NCCI, MUE, LCD edits"]
    E --> F["Submission: 837P or 837I"]
    F --> G["Payer adjudication"]
    G --> H["Payment and remittance: 835"]
    H --> I["Post-payment review: RAC, UPIC, OIG, DOJ"]
    B -. "Upcoding risk: cloned or inflated notes" .-> C
    C -. "Upcoding and unbundling risk" .-> D
    E -. "Modifier 59 or X modifier bypass" .-> F
    I -. "Overpayment and FCA liability" .-> H
```

Medicare generally pays clean electronic claims after a short statutory payment floor (about 14 days). This produces a "pay-and-chase" dynamic: most claims are paid before any substantive review, and recovery depends on post-payment analytics, audits, and investigations.

### Legal and Regulatory Framework

#### Core Federal Authorities

| Authority | Citation | Relevance |
| --- | --- | --- |
| False Claims Act (FCA) | 31 U.S.C. §§ 3729–3733 | Civil liability for knowingly presenting false claims; treble damages plus per-claim penalties; *qui tam* whistleblower provisions |
| Health care fraud statute | 18 U.S.C. § 1347 | Criminal scheme to defraud a health care benefit program (up to 10 years; higher if serious bodily injury or death results) |
| Conspiracy | 18 U.S.C. § 1349 | Conspiracy to commit health care fraud |
| False statements relating to health care | 18 U.S.C. § 1035 | Criminal false statements or concealment in connection with health care matters |
| Anti-Kickback Statute (AKS) | 42 U.S.C. § 1320a-7b(b) | Prohibits remuneration to induce or reward federal program referrals |
| Stark Law | 42 U.S.C. § 1395nn | Prohibits certain physician self-referrals for designated health services |
| Civil Monetary Penalties Law | 42 U.S.C. § 1320a-7a | Administrative penalties and assessments |
| Exclusion authorities | 42 U.S.C. § 1320a-7 | Mandatory and permissive exclusion from federal health programs |
| 60-day overpayment rule | 42 U.S.C. § 1320a-7k(d) | Overpayments must be reported and returned within 60 days of identification; a retained overpayment can become a "reverse false claim" |

Private payers are addressed through mail and wire fraud statutes, state insurance fraud statutes, and state false claims acts. Medicaid enforcement runs through state Medicaid Fraud Control Units and state laws as well as federal law.

#### FCA Mechanics

- **Knowledge standard:** actual knowledge, deliberate ignorance, or reckless disregard. No proof of specific intent to defraud is required (31 U.S.C. § 3729(b)(1)).
- **Damages and penalties:** treble the government's damages plus a per-claim civil penalty, adjusted annually for inflation (roughly $14,000–$28,000 per claim in recent adjustments; verify the current Department of Justice adjustment).
- **Exposure model:** for single damages $D$, number of false claims $n$, and per-claim penalty $p$:

$$\text{Exposure} = 3D + n \times p$$

- **Limitations:** generally 6 years from the violation, or 3 years from when the responsible U.S. official knew or should have known the facts, but no more than 10 years (31 U.S.C. § 3731(b)).
- **Qui tam relators:** private persons can sue on the government's behalf and receive a share of the recovery (generally 15–25% if the government intervenes, 25–30% if it does not).

#### Key Judicial Standards

- **Universal Health Services v. United States ex rel. Escobar (2016):** implied false certification can support liability, and the falsity must be *material* to the government's payment decision.
- **United States ex rel. Schutte v. SuperValu Inc. (2023):** scienter turns on the defendant's actual knowledge and subjective beliefs at the time of the claim, not on what an objectively reasonable person might have believed.
- **United States v. AseraCare (11th Cir. 2019):** a reasonable disagreement between clinicians about a medical judgment is not, without more, objective falsity.
- **United States ex rel. Polukoff v. St. Mark's Hospital (10th Cir. 2018):** medical necessity judgments can in some circumstances support FCA liability.

The last two cases are in tension at the margin. For a forensic expert this means that when an upcoding allegation rests on clinical judgment, the expert needs more than a reviewer's disagreement. Objective evidence such as contradicting records, impossible time claims, or altered documentation carries far more weight.

#### 60-Day Overpayment Rule Developments

For Medicare Parts A and B, CMS amended the rule effective January 1, 2025 to align the "identified" standard with the FCA's "knowingly" standard and to permit a limited suspension of the deadline (up to 180 days) while a good-faith investigation is conducted. Confirm the current regulatory text, since the rule is subject to ongoing change and parts of it vary by program.

#### Institutions

- **HHS-OIG** audits, investigates, and administers exclusions, Corporate Integrity Agreements (CIAs), and the Self-Disclosure Protocol.
- **DOJ** prosecutes criminal cases and brings civil FCA cases. The Health Care Fraud Strike Forces have operated since 2007.
- **CMS contractors:** Medicare Administrative Contractors (MACs), Recovery Audit Contractors (RACs), Unified Program Integrity Contractors (UPICs), the Comprehensive Error Rate Testing (CERT) program, and the Supplemental Medical Review Contractor (SMRC). The CMS Fraud Prevention System has applied predictive analytics to Medicare fee-for-service claims since 2011.
- **State Medicaid Fraud Control Units** and state insurance departments.
- DOJ's annual National Health Care Fraud Takedown announcements have reported hundreds of defendants and billions of dollars in *alleged intended loss* in recent years (for example, the June 2025 announcement reported 324 defendants and about $14.6 billion in alleged intended loss; verify against the DOJ release). "Intended loss" is not actual paid loss.

### The Fraud Triangle in Healthcare Billing

| Element | Healthcare manifestations |
| --- | --- |
| Pressure | Productivity and relative value unit (RVU) targets, reimbursement compression, debt service, private equity return expectations, compensation tied to collections |
| Opportunity | Complex coding rules, payment on attestation, limited pre-payment review, clinician-controlled documentation, thin segregation of duties between coding and billing |
| Rationalization | "Medicare underpays us," "everyone codes this way," "the documentation could support it," "no patient was harmed" |

Organizational incentive structures matter. Compensation formulas that pay coders per code level, or physicians per collected dollar, are red flags and are relevant evidence of motive in an investigation.

### Upcoding

#### Definition and Variants

Upcoding is the selection of a code that reimburses more than the code the service, diagnosis, or setting supports. It can occur at the provider, coder, billing-vendor, or system level, and it can be manual or algorithmic.

| Variant | Mechanism | Example |
| --- | --- | --- |
| E/M level inflation | Billing a higher visit level than MDM or time supports | Routine follow-up visits billed as 99215 |
| Time-based inflation | Overstating total time to reach a higher level, anesthesia time, or critical care time | Billing prolonged service time while the provider was scheduled for other patients |
| Diagnosis (DRG) upcoding | Adding unsupported or unconfirmed secondary diagnoses to cross a complication or comorbidity (CC) or major CC (MCC) threshold | Coding severe malnutrition or acute respiratory failure without clinical support |
| Procedure upcoding | Billing a more complex procedure than performed | Billing a complex repair for a simple closure |
| Level-of-care or status upcoding | Billing a more intensive or higher-paying setting or status | Inpatient admission for cases that met only observation criteria; Advanced Life Support (ALS) transport billed for a Basic Life Support (BLS) patient; hospice general inpatient care billed for routine care |
| Post-acute grouping inflation | Manipulating therapy minutes, assessment items, or comorbidity capture to raise case-mix groups | SNF therapy minutes billed at the "Ultra High" level under the legacy RUG system; manipulated functional or diagnosis inputs under PDPM or PDGM |
| Equipment and supply upcoding | Billing a higher-priced item than delivered | A power wheelchair code billed when a lower-cost device was supplied |
| Risk adjustment upcoding | Reporting diagnoses to a Medicare Advantage plan that are unsupported by face-to-face clinical encounters | Diagnoses captured only through chart review or health risk assessments, without treatment or monitoring |
| Drug units upcoding | Overstating billed units for drugs | Billing a full vial when only part was administered; omitting discarded drug modifiers where required |

#### Documentation-Based Upcoding Mechanisms

- **Cloned or copy-forward notes:** identical text across encounters. Template-driven "review of systems" and "exam" entries can inflate apparent complexity.
- **Auto-populated EHR fields** that insert normal findings or problem-list diagnoses that were not actually evaluated.
- **Retroactive documentation** (late entries and addenda created after claims are submitted or audits begin).
- **Ghost coding:** coders or billers select levels independently of the clinician's documentation.
- **Scribe and AI-assist artifacts:** [Inference] ambient documentation and autonomous coding tools can increase note length and apparent MDM complexity, which may raise coding-intensity risk if not validated by clinicians and audited. Evidence on this effect is still emerging.

#### Illustration: E/M Level Distribution

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-labelledby="svgTitle">
<title id="svgTitle">E/M Level Distribution: Peer Benchmark vs Provider A (svg_diagram)</title>
<rect width="640" height="360" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">E/M Level Distribution: Peer Benchmark vs Provider A (svg_diagram)</text>
<rect x="190" y="36" width="12" height="12" fill="#4C78A8" />
<text x="208" y="47" font-family="Arial, sans-serif" font-size="12" fill="#222222">Peer benchmark (specialty)</text>
<rect x="390" y="36" width="12" height="12" fill="#E45756" />
<text x="408" y="47" font-family="Arial, sans-serif" font-size="12" fill="#222222">Provider A</text>
<line x1="70" y1="300" x2="600" y2="300" stroke="#333333" stroke-width="1.5" />
<line x1="70" y1="220" x2="600" y2="220" stroke="#cccccc" stroke-width="1" />
<line x1="70" y1="140" x2="600" y2="140" stroke="#cccccc" stroke-width="1" />
<line x1="70" y1="60" x2="600" y2="60" stroke="#cccccc" stroke-width="1" />
<text x="62" y="304" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">0%</text>
<text x="62" y="224" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">20%</text>
<text x="62" y="144" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">40%</text>
<text x="62" y="64" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">60%</text>
<rect x="90" y="280" width="40" height="20" fill="#4C78A8" />
<rect x="135" y="292" width="40" height="8" fill="#E45756" />
<rect x="220" y="120" width="40" height="180" fill="#4C78A8" />
<rect x="265" y="228" width="40" height="72" fill="#E45756" />
<rect x="350" y="140" width="40" height="160" fill="#4C78A8" />
<rect x="395" y="180" width="40" height="120" fill="#E45756" />
<rect x="480" y="260" width="40" height="40" fill="#4C78A8" />
<rect x="525" y="100" width="40" height="200" fill="#E45756" />
<text x="110" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">5%</text>
<text x="155" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">2%</text>
<text x="240" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">45%</text>
<text x="285" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">18%</text>
<text x="370" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">40%</text>
<text x="415" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">30%</text>
<text x="500" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">10%</text>
<text x="545" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">50%</text>
<text x="135" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">99212</text>
<text x="265" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">99213</text>
<text x="395" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">99214</text>
<text x="525" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">99215</text>
<text x="335" y="347" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Share of established-patient office visits (illustrative data)</text>
</svg>

#### Worked Example: Quantifying E/M Upcoding

Assume the following *illustrative* allowed amounts (not actual fee schedule values): 99212 = $60, 99213 = $90, 99214 = $128, 99215 = $180. A specialty peer group has a distribution of 5% / 45% / 40% / 10% across 99212 / 99213 / 99214 / 99215. Provider A, with 10,000 established-patient visits per year, bills 2% / 18% / 30% / 50%.

Expected allowed amount per visit at the peer mix:

$$0.05(60) + 0.45(90) + 0.40(128) + 0.10(180) = 3.00 + 40.50 + 51.20 + 18.00 = 112.70$$

Observed allowed amount per visit for Provider A:

$$0.02(60) + 0.18(90) + 0.30(128) + 0.50(180) = 1.20 + 16.20 + 38.40 + 90.00 = 145.80$$

The excess per visit is $33.10, so the annual differential is $33.10 \times 10{,}000 = \$331{,}000$.

A one-sample proportion test for the 99215 share against the peer benchmark $p_0 = 0.10$ gives:

$$z = \frac{\hat{p} - p_0}{\sqrt{p_0(1-p_0)/n}} = \frac{0.50 - 0.10}{\sqrt{0.10 \times 0.90 / 10000}} = \frac{0.40}{0.003} \approx 133.3$$

The statistical deviation is extreme, but it is only a *screening indicator*. The peer comparison does not prove that any specific claim is unsupported. A legitimate referral-based specialty practice with unusually complex patients can also diverge from peers. The next step is a medical record review of a statistically valid sample.

If the pattern is assumed to be constant over a 6-year lookback and the full differential is treated as single damages: $D = 6 \times \$331{,}000 = \$1{,}986{,}000$. Treble damages would be $3D = \$5{,}958{,}000$, before per-claim penalties. These are simplified figures. Actual single damages depend on payer share versus beneficiary coinsurance, the proportion of claims proven unsupported, and the sampling result.

#### Worked Example: Inpatient DRG Upcoding

Using illustrative figures: base rate = $7,000, relative weight for a "with MCC" DRG = 1.85, relative weight for the "without MCC" DRG = 1.00.

| Scenario | Payment |
| --- | --- |
| Supported coding (without MCC) | $7,000 × 1.00 = $7,000 |
| Upcoded (unsupported MCC added) | $7,000 × 1.85 = $12,950 |
| Overpayment per case | $5,950 |

Examples of secondary diagnoses that affect classification include severe protein-calorie malnutrition (E43), acute respiratory failure (J96.0-), and severe sepsis (R65.20). CC/MCC designations and DRG weights change by fiscal year, so verify against the applicable Inpatient Prospective Payment System tables.

Hospitals face two opposite pressures. Clinical documentation integrity (CDI) programs legitimately capture *documented and clinically valid* conditions, while payers deny diagnoses they consider clinically unsupported (sepsis and malnutrition are frequent disputes). A forensic review therefore evaluates *clinical validation* (did the patient meet accepted diagnostic criteria?) as well as *documentation presence*.

### Unbundling

#### Definition and Rules

Unbundling is billing separately for services that are components of a single comprehensive service, or that are included in a global payment, when the rules direct the provider to bill one code. The principal rule source in U.S. Medicare is the **National Correct Coding Initiative (NCCI)**, created by CMS in the mid-1990s and updated quarterly.

NCCI components:

- **Procedure-to-Procedure (PTP) edits:** code pairs in a Column One / Column Two structure. When both codes are billed for the same beneficiary, provider, and date of service, the Column Two code is denied unless an allowed modifier is appended and the circumstances justify it.
- **Modifier indicators:** 0 means a modifier is never allowed to bypass the edit; 1 means a modifier is allowed when clinically supported; 9 means the edit does not apply (for example, deleted).
- **Medically Unlikely Edits (MUEs):** the maximum units of a service a provider would normally bill for one beneficiary on one date of service.
- **NCCI Policy Manual:** general rules, including that diagnostic procedures integral to a surgical procedure are not separately reportable, and that separate procedures performed through the same incision generally are not separately reportable.

Edit tables and manual language change quarterly. Always use the version in effect for the dates of service under review.

#### Subtypes of Unbundling

| Subtype | Description | Illustration |
| --- | --- | --- |
| Panel/component unbundling | Billing individual tests rather than the defined panel | Individual tests that make up a comprehensive metabolic panel (CPT 80053) billed separately |
| Modifier bypass | Appending modifier 59 or X{E,S,P,U} to override an NCCI edit without a distinct service | Billing a Column Two code with 59 for the same anatomic site and session |
| Global surgical package violations | Billing pre-op, same-day, or routine post-operative care separately during the global period (0, 10, or 90 days) | Billing E/M visits during a 90-day global period without modifier 24, 25, 57, 58, 78, or 79, as applicable |
| E/M with procedure | Billing a separate E/M with modifier 25 on the same day as a minor procedure when the E/M is not significant and separately identifiable | A routine pre-procedure assessment billed as a distinct visit |
| Splitting same-procedure services | Billing a bilateral procedure as two separate units rather than using bilateral rules | Two units billed instead of the bilateral modifier (payment typically 150% rather than 200%, where applicable) |
| Endoscopy family splitting | Reporting multiple codes within a family where only the most extensive code is payable | Diagnostic colonoscopy (45378) billed with therapeutic colonoscopy codes. Distinct lesions treated by different techniques may support separate reporting, but the diagnostic base code is not reported with therapeutic codes in the family |
| Facility payment-window unbundling | Billing outpatient services separately that fall within the inpatient payment window (generally the 3 days before admission for Medicare) | Pre-admission lab and imaging billed to Part B rather than included in the inpatient DRG |
| SNF consolidated billing evasion | Outside suppliers billing Part B for services that must be billed through the SNF | Imaging billed by an outside vendor during a covered SNF stay, where consolidated billing applies |
| Kit and supply unbundling | Billing components of a kit or tray separately | Separate billing for surgical tray items included in the procedure payment |
| Comprehensive APC avoidance | Billing packaged services separately under OPPS | Separately billing ancillary services that are packaged into a comprehensive APC |

#### Worked Example: Laboratory Panel Unbundling

Assume a comprehensive metabolic panel is paid at an *illustrative* $10.56 as a single code (80053). A laboratory instead bills its 14 component tests individually (albumin, bilirubin, calcium, carbon dioxide, chloride, creatinine, glucose, alkaline phosphatase, potassium, total protein, sodium, ALT, AST, and BUN) at an illustrative average of $4.50 each.

| Item | Amount |
| --- | --- |
| Unbundled billing (14 × $4.50) | $63.00 |
| Correct panel payment | $10.56 |
| Overbilling per panel | $52.44 |
| At 2,500 panels per month | $131,100 per month |
| Annualized | $1,573,200 |

Because component tests are drawn from one specimen on one date, the pattern is easy to detect with a rule-based query: find patients with three or more component codes of a defined panel on the same date.

#### Modifier 25 and 59 as Forensic Indicators

Modifiers 25 and 59 (and the X-modifiers that refine 59) exist for legitimate circumstances. Their forensic value is in *rate analysis*:

- the share of a provider's procedure claims that carry modifier 25 on the same-day E/M;
- the share of edit-pair claims where a bypass modifier is appended, compared with specialty peers; and
- whether the supporting documentation describes a distinct session, site, or practitioner, as the modifier definitions require.

HHS-OIG work in the 2000s reviewing modifier 25 and modifier 59 usage found high rates of claims that did not meet program requirements (on the order of one-third or more in those reviews) [Unverified for exact figures; consult the original OIG reports]. These reviews are a standard reference for why modifier-rate analytics are a core audit technique.

### Related Billing Schemes

Upcoding and unbundling are frequently combined with other schemes in the same investigation.

| Scheme | Description | Forensic indicator |
| --- | --- | --- |
| Phantom (ghost) billing | Billing for services never rendered | Services on dates a patient was deceased, hospitalized, or elsewhere; no supporting record |
| Duplicate billing | Billing the same service to multiple payers or multiple times | Matching patient, date, and code across claims; coordination-of-benefits mismatches |
| Medically unnecessary services | Services not reasonable and necessary for the condition | Utilization far above peers; diagnoses that do not meet coverage criteria |
| Kickbacks and referral payments | Payment for referrals, such as medical director fees above market | Payments correlated with referral volume; Open Payments data |
| Identity theft of providers or patients | Using stolen identifiers to bill | Claims from providers with no practice location; patient denials of services |
| Billing for non-covered services as covered | Disguising cosmetic or experimental services | Diagnosis codes inconsistent with procedure |
| Waiving copayments | Routine waiver of patient cost-sharing | Absence of patient billing and collections activity |
| Telehealth misreporting | Incorrect place of service or modifiers, audio-only billed as video | POS and modifier patterns; time-stamp mismatches (telehealth policy has changed repeatedly; verify rules for the dates reviewed) |
| Pharmacy fraud | Billing for drugs not dispensed, or for brand drugs when generics were dispensed | Dispense records vs. claims; inventory purchase reconciliation |
| Hospice and home health abuses | Enrolling ineligible patients; long stays; manipulated assessments | Live-discharge rates, length-of-stay outliers |
| High-cost product focus areas | Billing patterns around expensive products such as skin substitutes (HCPCS Q-codes) | Rapid spend growth and concentrated billing |

### Medicare Advantage Risk Adjustment

In Medicare Advantage, CMS pays plans a capitated amount adjusted by each enrollee's risk score. The risk score is a function of demographic factors and Hierarchical Condition Categories (HCCs) derived from diagnoses submitted by providers:

$$RS = \text{Demographic Factor} + \sum_{i} HCC_i$$

Diagnoses that increase the risk score increase plan payment, and, through provider-plan arrangements, can increase revenue for risk-bearing provider groups. The central forensic issue is whether reported diagnoses were supported by the medical record, particularly diagnoses that were never monitored, evaluated, assessed, or treated (MEAT) in a face-to-face encounter.

Typical allegations:

- unsupported diagnoses submitted from in-home health risk assessments or retrospective chart reviews without clinical follow-up;
- failure to delete diagnoses that the plan knew were unsupported; and
- incentives that rewarded diagnosis capture over clinical care.

Relevant regulatory and structural points:

- CMS's Risk Adjustment Data Validation (RADV) audits test whether submitted HCCs are supported in medical records. CMS has announced expanded RADV auditing in recent years; confirm current audit scope and extrapolation policy.
- CMS has phased in an updated HCC model (V28) over payment years 2024–2026.
- A statutory minimum coding intensity adjustment (5.9%) reduces MA risk scores to reflect coding differences relative to fee-for-service.
- Public enforcement examples include settlements by Cigna (about $172 million, 2023) and Independent Health (about $98 million, 2024). Verify amounts and terms against the primary DOJ announcements.

### Evidence Sources and Forensic Data

| Source | Use |
| --- | --- |
| Claims data (837, CMS-1500 images, UB-04) | Billed codes, units, modifiers, dates, rendering/billing NPI |
| Remittance data (835/ERA, EOBs) | Paid amounts, adjustments, denials, patient responsibility |
| Medical records and EHR | Clinical support for each billed element |
| EHR audit logs and metadata | Note creation time, edit history, copy-paste events, user identity, time spent in chart |
| Scheduling, badge, and payroll records | Whether the provider was present and available for the billed time |
| Coding and charge-capture records | Who selected codes, overrides, and coder-provider queries |
| Compensation plans | Incentives tied to coding or volume |
| Compliance records | Prior audits, hotline tips, training attendance, corrective actions |
| Bank records and general ledger | Matching of deposits to payer remittances; unexplained fund flows |
| Public datasets | CMS provider utilization and payment files; the OIG List of Excluded Individuals/Entities (LEIE); SAM.gov exclusions; the NPPES NPI registry; Open Payments |
| Patient and staff interviews | Whether services were received; coding practices; instructions from management |

Chain-of-custody and privilege matter. Forensic accountants are often retained through counsel so that work product is protected (a "Kovel"-type arrangement), and their analyses may later be tested under *Daubert* and Federal Rule of Evidence 702 standards.

### Analytical Detection Techniques

#### Indicator Library

| Indicator | Computation | Relevance |
| --- | --- | --- |
| High-level E/M ratio | $\dfrac{n_{99215}}{n_{99211}+\cdots+n_{99215}}$ vs specialty peers | Upcoding screen |
| Revenue-weighted code mix | $\sum_k s_k \cdot \text{fee}_k$ vs peer mix | Dollar impact of distribution shift |
| Implied daily hours | $\dfrac{\sum \text{units} \times \text{typical minutes}}{60}$ per provider per date | "Impossible day" and time-based fraud |
| Modifier 25 / 59 rates | Claims with modifier ÷ eligible claims | Unbundling and bypass screen |
| NCCI edit violation rate | Edit pairs billed ÷ opportunities | Unbundling screen |
| MUE exceedance | Units billed above MUE | Unit inflation |
| Services per beneficiary | Utilization vs peer percentile | Volume anomalies |
| Change-point | Statistical break in code mix over time | Onset of a scheme or policy change |
| Referral network concentration | Share of patients from few referrers | Kickback and ring detection |
| Note similarity | Jaccard similarity $J(A,B)=\dfrac{|A\cap B|}{|A\cup B|}$ or cosine similarity on text | Cloned documentation |

#### Statistical Methods

**Peer z-score and robust z-score.** For provider $i$ in a specialty, the standard z-score is:

$$z_i = \frac{x_i - \mu}{\sigma}$$

Because outliers distort $\mu$ and $\sigma$, the modified z-score uses the median and the median absolute deviation (MAD):

$$M_i = \frac{0.6745\,(x_i - \tilde{x})}{\text{MAD}}$$

A common screening threshold is $|M_i| > 3.5$.

**Chi-square goodness of fit** compares a provider's code distribution against the peer-implied expected distribution:

$$\chi^2 = \sum_k \frac{(O_k - E_k)^2}{E_k}$$

with $E_k = n \times p_k^{\text{peer}}$. The test assumes expected counts of roughly 5 or more per cell.

**Benford's Law** gives the expected leading-digit frequencies $P(d) = \log_{10}(1 + 1/d)$. Its usefulness in healthcare billing is limited because most claim amounts are set by fee schedules. It is more informative for unconstrained quantities such as unit counts, patient-level aggregates, or invoice amounts from non-fee-schedule vendors.

#### SQL Examples (PostgreSQL-style)

The queries assume tables `claim_lines`, `cpt_time_ref`, and `ncci_ptp_edits`. Adapt syntax to your database engine and validate on test data, since function behavior and null handling vary by platform.

```sql
-- 1. E/M level mix per provider with specialty peer z-score
WITH em AS (
  SELECT provider_npi, specialty, cpt, SUM(units) AS visits
  FROM claim_lines
  WHERE cpt IN ('99211','99212','99213','99214','99215')
    AND service_year = 2025
  GROUP BY provider_npi, specialty, cpt
),
prov AS (
  SELECT provider_npi, specialty,
         SUM(visits) AS total_visits,
         SUM(CASE WHEN cpt = '99215' THEN visits ELSE 0 END)::numeric
           / NULLIF(SUM(visits), 0) AS pct_99215
  FROM em
  GROUP BY provider_npi, specialty
  HAVING SUM(visits) >= 200
)
SELECT p.provider_npi, p.specialty, p.total_visits, p.pct_99215,
       (p.pct_99215 - AVG(p.pct_99215) OVER (PARTITION BY p.specialty))
         / NULLIF(STDDEV_SAMP(p.pct_99215) OVER (PARTITION BY p.specialty), 0) AS z_99215
FROM prov p
ORDER BY z_99215 DESC NULLS LAST
LIMIT 50;
```

```sql
-- 2. Implied billed hours per provider per day (time-based screen)
SELECT cl.provider_npi, cl.dos,
       SUM(cl.units * t.typical_minutes) / 60.0 AS implied_hours
FROM claim_lines cl
JOIN cpt_time_ref t ON t.cpt = cl.cpt
GROUP BY cl.provider_npi, cl.dos
HAVING SUM(cl.units * t.typical_minutes) / 60.0 > 16
ORDER BY implied_hours DESC;
-- Caveat: team-based care, supervised staff, and incident-to arrangements
-- can legitimately generate more billed time than one provider's hours.
```

```sql
-- 3. NCCI PTP edit pairs billed together, with modifier-bypass rate per provider
WITH pairs AS (
  SELECT a.provider_npi, a.patient_id, a.dos,
         e.col1_cpt, e.col2_cpt, e.modifier_indicator,
         b.modifiers AS col2_modifiers
  FROM claim_lines a
  JOIN claim_lines b
    ON  a.provider_npi = b.provider_npi
    AND a.patient_id   = b.patient_id
    AND a.dos          = b.dos
    AND a.claim_line_id <> b.claim_line_id
  JOIN ncci_ptp_edits e
    ON  e.col1_cpt = a.cpt
    AND e.col2_cpt = b.cpt
    AND a.dos BETWEEN e.effective_date
                  AND COALESCE(e.deletion_date, DATE '9999-12-31')
)
SELECT provider_npi,
       COUNT(*) AS edit_pairs_billed,
       AVG(CASE WHEN col2_modifiers ~ '(59|XE|XS|XP|XU)' THEN 1.0 ELSE 0 END) AS bypass_rate,
       SUM(CASE WHEN modifier_indicator = '0' THEN 1 ELSE 0 END) AS never_allowed_pairs
FROM pairs
GROUP BY provider_npi
HAVING COUNT(*) >= 30
ORDER BY bypass_rate DESC;
```

#### Python Example: Peer Outlier and Distribution Tests

```python
import numpy as np
import pandas as pd
from scipy import stats

def robust_z(series: pd.Series) -> pd.Series:
    med = series.median()
    mad = (series - med).abs().median()
    if mad == 0:
        return pd.Series(0.0, index=series.index)
    return 0.6745 * (series - med) / mad

# df: one row per provider; columns: npi, specialty, n99212, n99213, n99214, n99215
levels = ["n99212", "n99213", "n99214", "n99215"]
df["total"] = df[levels].sum(axis=1)
df = df[df["total"] >= 200].copy()
df["pct_99215"] = df["n99215"] / df["total"]
df["rz_99215"] = df.groupby("specialty")["pct_99215"].transform(robust_z)

# Peer-implied distribution per specialty (includes the provider itself;
# consider leave-one-out peers for small specialties)
peer = df.groupby("specialty")[levels].sum()
peer_share = peer.div(peer.sum(axis=1), axis=0)

def chi2_vs_peer(row):
    expected = peer_share.loc[row["specialty"]].values * row["total"]
    observed = row[levels].values.astype(float)
    stat, p = stats.chisquare(observed, f_exp=expected)
    return pd.Series({"chi2": stat, "p_value": p})

df = df.join(df.apply(chi2_vs_peer, axis=1))
suspects = (df[(df["rz_99215"] > 3.5) & (df["p_value"] < 0.001)]
            .sort_values("rz_99215", ascending=False))
print(suspects[["npi", "specialty", "total", "pct_99215", "rz_99215", "p_value"]].head(25))
```

Analytical flags are leads, not conclusions. Validate chi-square assumptions (adequate expected counts), account for case-mix differences (patient acuity, referral patterns, new vs established patient mix), and corroborate any flagged provider with record review.

### Sampling, Extrapolation, and Damages Quantification

Because reviewing every claim is rarely feasible, overpayments are commonly estimated from a statistically valid random sample, and the result is extrapolated to the universe of claims. Medicare contractors and the OIG use these methods, and courts have accepted extrapolation in many contexts, though acceptance and requirements vary by jurisdiction and program.

#### Steps

1. **Define the universe** (provider, payer, time period, service category) and the sampling frame.
2. **Choose a design** (simple random, stratified by paid amount or code, or a combination). OIG's RAT-STATS software is a common tool for sample selection and estimation.
3. **Run a probe sample** to estimate variability and required sample size.
4. **Review each sampled claim** with qualified coders and clinicians and record the correct payment for each.
5. **Compute the per-claim difference** $d_i = \text{paid}_i - \text{supported}_i$.
6. **Extrapolate and compute a confidence interval.**

For a simple random sample of $n$ claims from a universe of $N$ claims, with mean difference $\bar{d}$ and sample standard deviation $s$:

$$\hat{D} = N\bar{d}$$



$$SE(\hat{D}) = N \cdot \frac{s}{\sqrt{n}}\sqrt{1-\frac{n}{N}}$$



$$\text{CI} = \hat{D} \pm t_{\alpha/2,\,n-1}\, SE(\hat{D})$$

Medicare contractors have commonly used the lower limit of a 90% two-sided confidence interval as the demand amount (confirm against the current CMS Program Integrity Manual, since requirements can change). The lower bound is conservative in the provider's favor, while plaintiffs in FCA cases may rely on the point estimate.

#### Worked Example (Illustrative)

Suppose $N = 12{,}000$ claims, $n = 100$ sampled, mean overpayment per claim $\bar{d} = \$38.50$, and $s = \$61.00$.

- Point estimate: $\hat{D} = 12{,}000 \times 38.50 = \$462{,}000$
- Standard error: $12{,}000 \times \dfrac{61.00}{10} \times \sqrt{1 - \tfrac{100}{12000}} \approx \$72{,}894$
- $t_{0.05,\,99} \approx 1.660$ (two-sided 90%)
- Lower limit: $462{,}000 - 1.660 \times 72{,}894 \approx \$341{,}000$
- Upper limit: approximately $583{,}000

```python
import numpy as np
from scipy import stats

def extrapolate(N, diffs, conf=0.90):
    diffs = np.asarray(diffs, dtype=float)
    n = len(diffs)
    mean, s = diffs.mean(), diffs.std(ddof=1)
    se = N * s / np.sqrt(n) * np.sqrt(1 - n / N)   # finite population correction
    t = stats.t.ppf(1 - (1 - conf) / 2, n - 1)      # two-sided critical value
    point = N * mean
    return point, point - t * se, point + t * se
```

**Key Points for Damages Work**

- Document the sampling plan before reviewing records, and keep review criteria consistent across claims.
- Use independent second-level review for disputed claims.
- Distinguish *upcoded* claims (paid at a higher level than supported) from *wholly unsupported* claims (no payable service). Damages differ.
- Consider the payer's share versus beneficiary coinsurance, deductibles, and interactions between claims.
- Tie to the legal framework: FCA damages are generally the difference between what the government paid and what it would have paid had the claim been accurate, subject to trebling and penalties.

### Investigation Workflow

```mermaid
flowchart TD
    A["Trigger: analytics alert, hotline tip, qui tam, audit finding"] --> B["Triage and scoping with counsel"]
    B --> C["Data acquisition: claims, remittances, EHR audit logs, payroll"]
    C --> D["Peer and rule-based analytics"]
    D --> E{"Anomaly corroborated?"}
    E -- "No" --> F["Document and close or monitor"]
    E -- "Yes" --> G["Stratified probe sample and medical record review"]
    G --> H["Coder and clinician validation"]
    H --> I["Statistical extrapolation and damages model"]
    I --> J["Report, testimony, or disclosure and repayment decision"]
```

#### Assessing Intent and Knowledge

Evidence that moves a matter from error toward fraud includes:

- repeated prior audits or payer notices on the same issue;
- internal emails acknowledging non-compliance;
- coding or billing instructions from management that override documentation;
- compensation incentives tied to coding level;
- altered, backdated, or templated records;
- concealment from auditors; and
- patterns that persist after correction.

Evidence that supports an error or good-faith position includes documented attempts to follow guidance, consultation of coding resources, prompt correction after discovery, and active compliance investment.

### Accounting, Reporting, and Financial Statement Implications

#### Revenue Recognition

Under ASC 606 and the industry guidance in ASC 954 for health care entities, patient service revenue is measured at the amount the entity expects to be entitled to, after implicit price concessions and contractual adjustments. Revenue earned through upcoding or unbundling is not revenue to which the entity is entitled. Where there is exposure to refund, the entity considers whether a refund liability and a constraint on variable consideration are needed. Estimates of third-party payer settlements are a recurring area of judgment and audit focus.

#### Loss Contingencies (ASC 450-20)

| Likelihood of loss | Accounting |
| --- | --- |
| Probable and reasonably estimable | Accrue; if a range exists with no best estimate, accrue the low end of the range |
| Reasonably possible | Disclose nature and an estimate of the possible loss or range, or state that an estimate cannot be made |
| Remote | Generally no disclosure |

FCA matters add estimation complexity: single damages, multiplier, per-claim penalties, extrapolation risk, exclusion risk, and the cost of a Corporate Integrity Agreement. Government investigations, civil investigative demands, and *qui tam* complaints (which are often sealed) create disclosure and subsequent-event questions.

#### Overpayment Liabilities

Identified overpayments create a liability to the payer. Under the 60-day rule, retaining an identified Medicare overpayment past the deadline can transform it into an FCA exposure. Provider entities need a documented process to quantify, report, and return overpayments, and to record the associated liability.

#### Tax Considerations

Under IRC § 162(f), amounts paid to a government in connection with a violation of law are generally non-deductible, except amounts identified in the settlement agreement as restitution or remediation (and that meet the statutory requirements). Settlement agreements should therefore be drafted with the tax treatment in mind. Consult tax counsel for current requirements.

#### Valuation and Transactions

In M&A due diligence, billing compliance findings affect quality-of-earnings adjustments, purchase price, escrow, indemnities, and representations and warranties coverage. As a simplified illustration, if $2 million of annual revenue is attributable to unsupported coding and flows through to EBITDA, a 10x EBITDA multiple implies $20 million of enterprise value at risk, before considering liability for past overpayments. Successor liability can attach to purchasers in some structures.

#### Audit and Internal Control

- External auditors presume a fraud risk in revenue recognition (ISA 240, AU-C 240, AS 2401) and consider legal and regulatory non-compliance (AS 2405 and equivalents).
- For SEC registrants, Sarbanes-Oxley Sections 302 and 404 require management certification and internal control over financial reporting, including the revenue cycle.
- Medicare cost reports (for example, CMS-2552-10 for hospitals) are certified submissions; errors or manipulation in cost reporting create separate FCA exposure from claim-level coding.

### Compliance Programs, Controls, and Audit Work Program

HHS-OIG's General Compliance Program Guidance (issued November 2023) describes the elements of an effective compliance program:

1. written policies and procedures;
2. a compliance officer and committee;
3. training and education;
4. open lines of communication (hotline, non-retaliation);
5. auditing and monitoring;
6. enforcement through disciplinary standards and incentives; and
7. response to detected problems, including corrective action and refunds.

#### Preventive and Detective Controls

| Control | Addresses |
| --- | --- |
| Claim scrubbers with current NCCI, MUE, and coverage edits | Unbundling and unit errors |
| Pre-bill coding review for high-risk codes and modifiers | Upcoding, modifier misuse |
| Clinical documentation integrity with clinical validation | DRG upcoding and unsupported diagnoses |
| Periodic provider-level coding audits (for example, a sample of charts per provider per period) | Early detection; education |
| Peer-benchmark dashboards by provider | Outlier detection |
| EHR safeguards (limiting copy-forward, flagging cloned text) | Documentation integrity |
| Independent coding and billing authority; separation of duties | Override and collusion |
| Compensation design review (avoid per-code incentives) | Pressure |
| Credentialed coders (for example CPC, CCS) and continuing education | Competence |
| Exclusion screening (LEIE, SAM.gov) of staff and vendors | Excluded-person billing |
| Hotline, investigations, and documented overpayment refund process | Response and 60-day compliance |

Audit pass-rate targets such as 95% accuracy are common industry conventions, not regulatory standards [Inference]. Programs should set thresholds based on risk and the payer's own error criteria.

#### Audit Work Program Outline

1. Define scope (entity, payers, specialties, period) and obtain claims and remittance data.
2. Reconcile billed charges to payments and to general ledger revenue.
3. Run peer benchmarks, modifier-rate, NCCI, MUE, and time-based analytics.
4. Select a risk-based sample (and a random sample for extrapolation).
5. Review documentation against coding guidelines and payer policies; apply independent second review.
6. Quantify the error rate and overpayment; compute confidence intervals.
7. Identify root causes (training, template, incentive, system edit, workflow).
8. Recommend corrective actions, repayment, and disclosure options (including the OIG Self-Disclosure Protocol, which has generally used a minimum multiplier of 1.5 times single damages, or the CMS Self-Referral Disclosure Protocol for Stark issues; confirm current terms).
9. Re-audit to confirm remediation.

### Selected Public Enforcement Examples

Amounts and details are from public announcements as generally reported. Verify against primary DOJ or OIG releases before citing in work product.

| Matter | Theme | Notes |
| --- | --- | --- |
| HCA / Columbia (resolutions in 2000–2003) | Upcoding (including pneumonia DRG), cost report manipulation, kickbacks | Combined resolutions well over $1 billion; a landmark in hospital-system enforcement |
| Community Health Systems (2014) | Medically unnecessary inpatient admissions | About $98 million settlement concerning inpatient versus observation/outpatient status |
| Life Care Centers of America (2016) | SNF therapy upcoding | About $145 million settlement over therapy intensity and length of stay |
| Cigna (2023) | Medicare Advantage risk adjustment | About $172 million settlement over diagnoses submitted for risk adjustment |
| Independent Health (2024) | Medicare Advantage risk adjustment | About $98 million settlement |

### Common Defenses and Forensic Pitfalls

- **Clinical judgment disagreement:** a reviewer's difference of opinion is not, standing alone, proof of falsity (*AseraCare*). Look for objective contradictions in the record.
- **Ambiguous guidance:** payer or coding guidance that is unclear can support a good-faith defense under the subjective knowledge standard (*SuperValu*), though evidence the defendant actually knew a different interpretation matters.
- **Materiality:** the government's knowledge and continued payment can be relevant to materiality (*Escobar*).
- **Sampling challenges:** sample design flaws, non-representative frames, and inadequate review procedures undermine extrapolation.
- **Peer-comparison confounders:** case mix, referral patterns, patient acuity, new-versus-established mix, and practice setting can explain outliers.
- **Template and EHR artifacts:** a defective template can produce unsupported notes without intent; assess who designed and approved it.
- **Overlooking undercoding:** audits that count only overbilling are biased. Undercoding offsets and compliance risk should be considered, though offsets do not generally excuse false claims.
- **Policy-in-effect errors:** applying current NCCI edits, CPT rules, or payer policies to historical dates of service is a common error.

### International Comparators

- **United Kingdom (NHS):** tariff-based payment and Healthcare Resource Group (HRG) coding create comparable incentives for coding intensity, and the NHS Counter Fraud Authority addresses fraud.
- **Germany:** the DRG hospital payment system has produced upcoding disputes handled through medical service audits and, in serious cases, criminal billing fraud provisions.
- **Australia:** Medicare Benefits Schedule item-number billing is reviewed through the Professional Services Review scheme.

Legal standards and enforcement mechanisms differ significantly by jurisdiction. Verify local rules before applying U.S. frameworks.

### Emerging Trends

- **Data analytics and machine learning:** CMS and DOJ increasingly use predictive models, network analytics, and cross-payer data to target cases.
- **Medicare Advantage focus:** risk adjustment audits and FCA enforcement have grown, and DOJ and HHS have publicly signaled priorities in this area.
- **AI-assisted documentation and coding:** [Inference] may increase coding intensity and create new audit risk if outputs are not clinically validated.
- **Telehealth and new care models:** coding and place-of-service rules continue to change, creating compliance traps.
- **Private equity and consolidation:** enforcement has looked at ownership-driven pressure on coding and utilization.
- **Global expansion of value-based and bundled payment models:** bundled and episode payments reduce some unbundling incentives but create others (quality reporting manipulation, patient selection, cost avoidance).

**Conclusion**

Upcoding and unbundling are code-selection frauds that exploit payment systems built on provider attestation and high claim volume. Detecting them requires an understanding of the payment formula being manipulated, the coding rules being bypassed, and the statistical behavior of legitimate peers. Proving them requires independent record review, defensible sampling, and evidence of knowledge. Quantifying them requires translating coding differences into payer-specific damages. Their financial reporting consequences extend to revenue, contingencies, overpayment liabilities, tax treatment, and transaction value. Forensic accountants add value by combining data analytics, coding-literate review, damages modeling, and attention to the legal standards that decide whether a pattern is error, abuse, or fraud.

**Related Topics**

- False Claims Act litigation strategy and qui tam mechanics
- Anti-Kickback Statute and Stark Law arrangement analysis
- Medicare Advantage risk adjustment and RADV audit methodology
- Statistical sampling design and extrapolation for overpayment audits
- Hospice, home health, and skilled nursing fraud schemes
- Pharmacy, laboratory, and DME fraud schemes
- Telehealth billing fraud and regulatory change
- EHR audit log forensics and documentation integrity
- Corporate Integrity Agreements and Independent Review Organization engagements
- Healthcare M&A billing compliance due diligence
- Machine learning for claims anomaly detection and network analysis
- Loss contingency accounting for government investigations and settlements