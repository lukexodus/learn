## EU AI Act and Global AI Regulation


### Overview

The **EU AI Act** (Regulation (EU) 2024/1689) is the first comprehensive, horizontal legal framework for artificial intelligence. It uses a **risk-based approach**: the higher the potential harm of an AI system, the stricter the obligations. It applies to organizations that place AI systems or general-purpose AI models on the EU market, or whose AI outputs are used in the EU, wherever those organizations are established.

**Global AI regulation** is a patchwork of comprehensive statutes, sector-specific binding rules, regional laws, soft-law principles, and voluntary frameworks. No single global AI law exists, so organizations operating across borders must build a compliance approach that reconciles several regimes.

In the context of Digital Maturity & Sustainability, regulatory readiness is a core maturity dimension. Organizations with an inventory of AI systems, risk classification, documentation, and monitoring can adapt to new rules incrementally, while those without them face repeated, costly remediation.

**Key Points**

- The EU AI Act classifies AI into **prohibited**, **high-risk**, **limited-risk (transparency)**, and **minimal-risk** categories, and adds a separate regime for **general-purpose AI (GPAI) models**.
- Obligations depend on **role** (provider, deployer, importer, distributor, authorized representative) as well as risk tier.
- The Digital Omnibus on AI, adopted by the Parliament on 16 June 2026 and the Council on 29 June 2026, entered into force on 27 July 2026, changing several application dates. Regulatory timelines are volatile, so always verify current dates before planning. [usercentrics](https://usercentrics.com/knowledge-hub/eu-ai-act-high-risk-delay-article-50-transparency-consent/)
- Outside the EU, binding comprehensive AI laws remain few, and most jurisdictions rely on existing law, sectoral regulators, and voluntary frameworks.
- Management-system and risk-management standards (ISO/IEC 42001, NIST AI RMF) support, but do not replace, legal compliance.
- Legal obligations vary by jurisdiction, role, and use case, so qualified legal review is recommended. This material is educational and is not legal advice.

---

### Foundational Concepts

| Term | Meaning (EU AI Act usage) |
| --- | --- |
| **AI system** | A machine-based system designed to operate with varying levels of autonomy that infers from inputs how to generate outputs (predictions, content, recommendations, decisions) that can influence physical or virtual environments |
| **Provider** | Entity that develops an AI system or GPAI model, or has one developed, and places it on the market or puts it into service under its own name or trademark |
| **Deployer** | Entity that uses an AI system under its authority, other than for personal non-professional activity |
| **Importer / Distributor** | Entities that bring a non-EU provider's system into the EU market or make it available further down the supply chain |
| **Authorized representative** | EU-established agent designated by a non-EU provider |
| **Operator** | Umbrella term covering the roles above |
| **GPAI model** | A model trained on large amounts of data, displaying significant generality and able to perform a wide range of tasks, and integrable into many downstream systems |
| **Systemic-risk GPAI model** | A GPAI model with high-impact capabilities, presumed when cumulative training compute exceeds $10^{25}$ floating-point operations, or designated by the Commission |
| **Substantial modification** | A change after placing on the market that affects compliance or alters the intended purpose, which may re-trigger conformity assessment |

**Role shifts:** A deployer can become a provider of a high-risk system by putting its own name on a system, making a substantial modification, or changing the intended purpose so the system becomes high-risk.

---

### EU AI Act: Scope and Territorial Reach

The Act applies to:

- Providers placing AI systems or GPAI models on the EU market, irrespective of where they are established.
- Deployers established or located in the EU.
- Providers and deployers in third countries where the **output** of the AI system is used in the EU.
- Importers, distributors, product manufacturers integrating AI under their own name, and authorized representatives.

**Principal exclusions** include systems used exclusively for military, defense, or national security purposes, scientific research and development before market placement, and purely personal non-professional use. Certain open-source exemptions exist but do not apply to prohibited practices, high-risk systems, or (in most respects) systemic-risk GPAI models.

---

### The Risk-Based Pyramid

```mermaid
flowchart TD
    A[Unacceptable risk: Prohibited practices, Article 5]
    B[High risk: Annex I products and Annex III use cases, strict requirements]
    C[Limited risk: Transparency obligations, Article 50]
    D[Minimal risk: No specific obligations, voluntary codes]
    A --> B --> C --> D
    G[General-purpose AI models: separate regime, Chapter V, plus systemic-risk tier]
```

| Tier | Treatment | Examples |
| --- | --- | --- |
| **Prohibited** | Banned | Social scoring, manipulative techniques, untargeted facial-image scraping |
| **High-risk** | Allowed subject to extensive requirements and conformity assessment | Recruitment screening, credit scoring, education admissions, safety components of regulated products |
| **Transparency (limited-risk)** | Disclosure duties | Chatbots, synthetic media, emotion recognition |
| **Minimal-risk** | No mandatory obligations | Spam filters, AI in video games |
| **GPAI** | Documentation, copyright policy, training-content summary; extra duties for systemic risk | Large foundation models |

---

### Prohibited Practices (Article 5)

Prohibitions have applied since 2 February 2025. Broadly, they cover:

1. AI that deploys subliminal, purposefully manipulative, or deceptive techniques to materially distort behavior and cause significant harm.
2. AI that exploits vulnerabilities due to age, disability, or social or economic situation.
3. Social scoring leading to detrimental or unjustified treatment.
4. Predicting the risk of an individual committing a criminal offense based solely on profiling or personality traits.
5. Untargeted scraping of facial images from the internet or CCTV to build facial-recognition databases.
6. Emotion recognition in the workplace and educational institutions, except for medical or safety reasons.
7. Biometric categorization that infers sensitive attributes such as race, political opinions, or sexual orientation.
8. Real-time remote biometric identification in publicly accessible spaces for law enforcement, subject to narrow, authorized exceptions.

One source reports that the Omnibus added a new Article 5 prohibition on AI systems that generate non-consensual intimate imagery, with a compliance date of 2 December 2026. [Unverified: confirm the final wording and date in the Official Journal text.] [cloudsecurityalliance](https://labs.cloudsecurityalliance.org/research/csa-research-note-eu-ai-act-omnibus-vii-deadline-delay-20260/)

---

### High-Risk AI Systems

#### Two Routes to High-Risk Status

| Route | Basis | Description |
| --- | --- | --- |
| **Annex I (Article 6(1))** | AI is a product, or a safety component of a product, covered by listed EU harmonization legislation and subject to third-party conformity assessment | Medical devices, radio equipment, toys, machinery, and similar |
| **Annex III (Article 6(2))** | Stand-alone systems used in listed sensitive areas | See below |

**Annex III areas:**

- Biometrics (remote identification, categorization, emotion recognition where permitted)
- Critical infrastructure management
- Education and vocational training (admission, assessment, proctoring)
- Employment and worker management (recruitment, evaluation, promotion, termination)
- Access to essential private and public services and benefits (public benefit eligibility, credit scoring, certain life and health insurance pricing, emergency dispatch)
- Law enforcement
- Migration, asylum, and border control
- Administration of justice and democratic processes

**Derogation (Article 6(3)):** A system in an Annex III area is not high-risk if it does not pose a significant risk to health, safety, or fundamental rights, for example because it only performs a narrow procedural task or a preparatory task. The provider must document this assessment, and systems that perform profiling of natural persons are always high-risk.

#### Requirements for High-Risk Systems (Chapter III, Section 2)

| Requirement | Article | Essence |
| --- | --- | --- |
| Risk management system | 9 | Continuous, iterative lifecycle process identifying, evaluating, and mitigating foreseeable risks |
| Data and data governance | 10 | Relevant, sufficiently representative, and as error-free as possible datasets; bias examination |
| Technical documentation | 11 | Demonstrates compliance; kept up to date |
| Record-keeping (logs) | 12 | Automatic event logging for traceability |
| Transparency and instructions for use | 13 | Information enabling deployers to interpret outputs and use the system properly |
| Human oversight | 14 | Design allowing effective oversight and the ability to intervene or override |
| Accuracy, robustness, cybersecurity | 15 | Appropriate performance levels, resilience to errors, faults, and attacks |

#### Provider Obligations

- Operate a **quality management system** (Article 17).
- Maintain technical documentation and logs, with documentation kept available for the period the Act specifies (ten years after market placement).
- Complete the **conformity assessment** (internal control for most Annex III systems; notified-body involvement in specified cases, such as certain biometric systems and Annex I product routes).
- Draw up the **EU declaration of conformity** and apply **CE marking**.
- **Register** the system in the EU database (Article 49).
- Operate **post-market monitoring** (Article 72) and report **serious incidents** (Article 73).
- Take corrective action when a system does not conform.

#### Deployer Obligations (Article 26 and Related)

- Use the system according to its instructions for use.
- Assign competent, trained human oversight.
- Ensure input data is relevant and sufficiently representative, where the deployer controls it.
- Monitor operation, keep logs under its control, and report serious incidents and risks.
- Inform workers and their representatives before putting high-risk systems into use at work.
- Inform natural persons subject to decisions of high-risk systems, and honor the right to an explanation of individual decision-making where applicable.
- Conduct a **Fundamental Rights Impact Assessment (FRIA)** (Article 27) where required, notably for public bodies and private entities providing public services, and for deployers of certain credit-scoring and insurance-pricing systems.

```mermaid
flowchart TD
    A[Start: describe AI system and intended purpose] --> B{Prohibited practice under Article 5?}
    B -- Yes --> X[Do not place on market or use]
    B -- No --> C{Annex I product or safety component with third-party assessment?}
    C -- Yes --> H[High-risk via Annex I route]
    C -- No --> D{Listed in an Annex III area?}
    D -- No --> E{Transparency trigger under Article 50?}
    D -- Yes --> F{Article 6(3) derogation applies and no profiling?}
    F -- Yes --> G[Document assessment; not high-risk]
    F -- No --> I[High-risk via Annex III route]
    G --> E
    E -- Yes --> T[Limited risk: transparency duties]
    E -- No --> M[Minimal risk: voluntary good practice]
    H --> R[Apply Articles 9 to 15, QMS, conformity assessment, registration, monitoring]
    I --> R
```

---

### Transparency Obligations (Article 50)

| Scenario | Obligation |
| --- | --- |
| AI systems interacting directly with people (for example, chatbots) | Inform people they are interacting with AI, unless obvious from context |
| Providers of systems generating synthetic audio, image, video, or text | Mark outputs in a machine-readable format so they are detectable as artificially generated or manipulated |
| Deployers of emotion recognition or biometric categorization systems | Inform exposed persons about the operation of the system |
| Deployers of deepfakes | Disclose that content has been artificially generated or manipulated |
| Deployers publishing AI-generated text on matters of public interest | Disclose, unless there has been human review and editorial responsibility |

Most Article 50 transparency obligations remained scheduled to apply from 2 August 2026, despite the high-risk delay. Watermarking obligations for certain systems placed on the market before 2 August 2026 take effect from 2 December 2026. [joneswalker](https://www.joneswalker.com/en/insights/blogs/ai-law-blog/yes-august-2-still-matters-the-eu-approved-a-high-risk-ai-delay-but-most-trans.html?id=102nbon)[morganlewis](https://www.morganlewis.com/pubs/2026/06/eu-approves-delays-and-other-amendments-to-certain-eu-ai-act-obligations-what-businesses-should-know)

---

### General-Purpose AI Models (Chapter V)

| Obligation Group | Applies To | Core Duties |
| --- | --- | --- |
| **Baseline GPAI duties (Article 53)** | All GPAI model providers | Maintain technical documentation; provide information to downstream providers; adopt a **copyright-compliance policy**; publish a **sufficiently detailed summary of training content** using the Commission template |
| **Systemic-risk duties (Article 55)** | GPAI models with systemic risk | Model evaluation including adversarial testing; assess and mitigate systemic risks; track and report serious incidents to the AI Office; ensure adequate cybersecurity |
| **Authorized representative** | Non-EU GPAI providers | Appoint an EU representative (with exceptions) |

**Codes of practice:** A GPAI Code of Practice, developed with industry and civil-society input, offers a voluntary route to demonstrate compliance. Adherence can ease the demonstration of compliance, but it is not itself a legal safe harbor. Providers not following it must show alternative adequate means.

**Compute-threshold presumption:**

$$C_{\text{train}} > 10^{25} \text{ FLOPs} \;\Rightarrow\; \text{presumed high-impact capabilities (systemic risk)}$$

The threshold can be amended by the Commission, and the Commission can designate models as systemic-risk on other criteria.

---

### Governance and Enforcement

```mermaid
flowchart TD
    A[European Commission: AI Office] --> B[Supervises GPAI models, coordinates enforcement]
    A --> C[European AI Board: Member State representatives]
    A --> D[Scientific Panel of independent experts]
    A --> E[Advisory Forum: industry, civil society, academia]
    C --> F[National market surveillance authorities]
    C --> G[National notifying authorities]
    G --> H[Notified bodies: conformity assessment]
    F --> I[Enforcement against providers and deployers]
```

| Body | Role |
| --- | --- |
| **AI Office** | Oversees GPAI models, develops guidance and templates, supports consistent application. The Omnibus also expands the AI Office's enforcement role. |
| **European AI Board** | Coordinates national authorities and advises on implementation |
| **Scientific Panel** | Provides technical expertise, including on systemic-risk models |
| **National market surveillance authorities** | Supervise and enforce compliance of AI systems in each Member State |
| **Notified bodies** | Perform third-party conformity assessment where required [orrick](https://www.orrick.com/en/Insights/2026/07/EU-AI-Act-Update-Digital-Omnibus-Finalizes-8-Compliance-Changes) |

#### Penalties

Penalty levels were left unchanged by the Omnibus: up to €35 million or 7% of global turnover for prohibited practices, and up to €15 million or 3% for most other obligations, including high-risk and transparency duties. Supplying incorrect or misleading information to authorities carries a lower tier (up to €7.5 million or 1%). Fines for GPAI providers are imposed by the Commission, with a ceiling of €15 million or 3%. [innovaiden](https://www.innovaiden.com/insights/eu-ai-act-august-deadline-moved-digital-omnibus)

For large undertakings the ceiling is the **higher** of the fixed amount and the turnover percentage, while for SMEs it is the **lower**:

$$\text{Cap}_{\text{non-SME}} = \max\left(F,\; p \cdot T\right), \qquad \text{Cap}_{\text{SME}} = \min\left(F,\; p \cdot T\right)$$

where $F$ is the fixed amount, $p$ the percentage, and $T$ the prior-year worldwide annual turnover.

**Example Implementation (Python)**

```python
def max_fine(turnover_eur: float, fixed_eur: float, pct: float, sme: bool = False) -> float:
    pct_amount = turnover_eur * pct
    return min(fixed_eur, pct_amount) if sme else max(fixed_eur, pct_amount)

# Prohibited-practice tier: fixed 35M, 7 percent of turnover
print(f"{max_fine(2_000_000_000, 35_000_000, 0.07):,.0f}")
print(f"{max_fine(10_000_000, 35_000_000, 0.07, sme=True):,.0f}")
```

**Output**

```text
140,000,000
700,000
```

These are statutory ceilings, not predicted fines. Actual penalties depend on severity, duration, intent, cooperation, and national rules.

---

### Timeline of Application

Adoption of the Omnibus moved the Annex III high-risk deadline to 2 December 2027. High-risk systems that are regulated products or safety components under Annex I move to 2 August 2028. [usercentrics](https://usercentrics.com/knowledge-hub/eu-ai-act-high-risk-delay-article-50-transparency-consent/)[morganlewis](https://www.morganlewis.com/pubs/2026/06/eu-approves-delays-and-other-amendments-to-certain-eu-ai-act-obligations-what-businesses-should-know)

| Date | Milestone |
| --- | --- |
| 1 Aug 2024 | AI Act enters into force |
| 2 Feb 2025 | Prohibitions and AI literacy provisions begin to apply (AI literacy duties were later softened by the Omnibus [Unverified: confirm final wording]) |
| 2 Aug 2025 | GPAI obligations, governance structure, and penalty provisions begin to apply |
| 2 Aug 2026 | Article 50 transparency obligations apply; Commission enforcement powers over GPAI providers begin |
| 2 Dec 2026 | Grace period for watermarking of systems already on the market ends, and the reported new prohibition on non-consensual intimate imagery applies |
| 2 Aug 2027 | Original-Act date by which GPAI models placed on the market before 2 Aug 2025 must comply [Unverified: confirm no Omnibus change] |
| 2 Dec 2027 | Annex III high-risk obligations apply |
| 2 Aug 2028 | Annex I product-related high-risk obligations apply |
| 2 Aug 2030 | Original-Act date for certain legacy high-risk systems used by public authorities [Unverified: confirm no Omnibus change] [cloudsecurityalliance](https://labs.cloudsecurityalliance.org/research/csa-research-note-eu-ai-act-omnibus-vii-deadline-delay-20260/) |

```mermaid
flowchart LR
    A[Aug 2024: entry into force] --> B[Feb 2025: prohibitions]
    B --> C[Aug 2025: GPAI and governance]
    C --> D[Aug 2026: Article 50 transparency]
    D --> E[Dec 2026: watermark grace ends]
    E --> F[Dec 2027: Annex III high-risk]
    F --> G[Aug 2028: Annex I high-risk]
```

#### Digital Omnibus: Notable Changes

- **Deadline deferral:** high-risk dates postponed, as above. The stated rationale was that most of the technical standards needed to operationalize the high-risk requirements had not been finalized. [formalize](https://formalize.com/en/blog/eu-ai-act-digital-omnibus)
- The Machinery Regulation was moved from Section A to Section B of Annex I, reducing the number of AI Act obligations that apply to it. [orrick](https://www.orrick.com/en/Insights/2026/07/EU-AI-Act-Update-Digital-Omnibus-Finalizes-8-Compliance-Changes)
- The GDPR legal basis for certain bias-detection processing was extended. [orrick](https://www.orrick.com/en/Insights/2026/07/EU-AI-Act-Update-Digital-Omnibus-Finalizes-8-Compliance-Changes)
- The definition of "safety component" was narrowed, and registration and AI literacy obligations were streamlined or softened. [winstontaylor](https://www.winstontaylor.com/insights/ai-act-rules-on-high-risk-ai-delayed-as-ai-digital-omnibus-agreed)
- **Unchanged:** the four-tier classification, the GPAI regime, and penalty levels. The risk-based classification framework and the AI Office's oversight role remain. [formalize](https://formalize.com/en/blog/eu-ai-act-digital-omnibus)

Delay does not mean pause. Inventory, classification, documentation, and evidence collection take significant time regardless of the deadline.

---

### Standards and Conformity

- **Harmonized standards** developed by European standardization bodies (notably CEN-CENELEC JTC 21) are intended to give a **presumption of conformity** when followed and cited in the Official Journal. Delays in their finalization were a driver of the Omnibus.
- **ISO/IEC 42001** (AI management systems) and **ISO/IEC 23894** (AI risk management guidance) are widely used to structure compliance programs, but adherence does not by itself establish legal conformity under the Act. [Unverified: confirm current harmonized-standard status and any Commission common specifications.]
- **Regulatory sandboxes** and testing in real-world conditions are provided for to support innovation, particularly for SMEs and start-ups.

---

### Interaction with Other EU Laws

| Law | Interaction |
| --- | --- |
| **GDPR** | Applies in parallel to personal data processing in AI; lawful basis, data minimization, DPIAs, and automated decision-making rules (Article 22) continue to apply |
| **Data Act, Data Governance Act** | Data access and sharing rules that affect training and operation data |
| **Product safety and sector laws** | Medical devices, machinery, radio equipment, and others interact via Annex I |
| **Digital Services Act / Digital Markets Act** | Platform obligations that may cover AI-driven recommender and content systems |
| **Product Liability rules and copyright law** | Liability for defective software and training-data copyright obligations remain relevant |
| **NIS2, Cyber Resilience Act** | Cybersecurity obligations that complement Article 15 |

---

### Global AI Regulation Landscape

#### Regulatory Approaches

| Approach | Characteristics | Examples |
| --- | --- | --- |
| **Comprehensive, horizontal, risk-based** | Single statute across sectors | EU AI Act, South Korea AI Basic Act |
| **Sectoral and use-case regulation** | Targeted rules by domain or technology | China, US federal agencies, state laws |
| **Principles-based, regulator-led** | Existing regulators apply cross-sector principles | United Kingdom |
| **Framework / soft-law promotion** | Strategy, guidance, non-binding principles | Japan, Singapore |
| **Voluntary standards and management frameworks** | Adoption encouraged, not mandated | NIST AI RMF, ISO/IEC 42001, OECD AI Principles |

One October 2026 tracker counts three comprehensive AI laws in force: the EU AI Act, South Korea's AI Basic Act, and Vietnam's AI Law, while the United States, United Kingdom, Australia, and Singapore rely on state law, existing regulators, and voluntary frameworks. Classifications differ between trackers and change quickly. [artificialintelligenceregulations](https://artificialintelligenceregulations.com/)

#### Jurisdiction Snapshots

| Jurisdiction | Status and Character (as of October 2026) |
| --- | --- |
| **European Union** | Comprehensive, phased application; extraterritorial reach; substantial penalties |
| **United States (federal)** | No binding federal AI statute; binding obligations sit mainly in state laws. Federal activity includes executive policy, agency guidance, and the NIST AI RMF. The federal effort to preempt state AI laws is ongoing and unsettled. |
| **United States (states)** | California (SB 53 and AB 2013) and Texas (TRAIGA) took effect in January 2026, and Utah and Illinois have live measures. Colorado's AI Act was rewritten by SB 189, signed 14 May 2026, delaying the effective date to 1 January 2027 and narrowing it toward disclosure and transparency for automated decision-making technologies. |
| **United Kingdom** | Voluntary, sector-led approach with five cross-sector principles applied by existing regulators. |
| **China** | Binding, layered measures rather than a single act: algorithm recommendation, deep synthesis, and generative AI service rules. Synthetic content identification (labeling) rules took effect on 1 September 2025. |
| **South Korea** | The AI Basic Act took effect on 22 January 2026, covers high-impact AI, confirms extraterritorial application, and sets transparency requirements. |
| **Japan** | AI Promotion Act (June 2025): soft-law, innovation-friendly, with no penalty framework. |
| **Vietnam** | An AI Law is in force. |
| **Singapore** | Voluntary but detailed governance frameworks, including guidance extended to generative and agentic AI |
| **Canada** | Federal comprehensive bill did not become law; reliance on existing law and voluntary codes [Unverified: confirm current status] |
| **Brazil** | A comprehensive, EU-style bill is advancing through the legislature. |
| **ASEAN / Philippines** | No comprehensive AI statute identified in this review; the Data Privacy Act of 2012 applies to personal data in AI, the ASEAN Guide on AI Governance and Ethics offers voluntary regional guidance, and national AI bills and strategies have been proposed [Unverified: confirm current legislative status] [AI Regulations Around the World (2026) — CASRAI +9](https://casrai.org/guides/ai-regulations-around-the-world) |

#### Common Regulatory Themes

| Theme | Where It Appears |
| --- | --- |
| Risk-based classification and proportionality | EU, South Korea, Colorado, Brazil bill |
| Transparency and disclosure (AI interaction, synthetic content labeling) | EU Article 50, China labeling rules, South Korea, US states |
| Human oversight and recourse | EU high-risk rules, Colorado human-review rights, South Korea high-impact AI |
| Data protection and privacy overlap | GDPR, Philippines Data Privacy Act, other national privacy laws |
| Frontier / systemic-risk model duties | EU GPAI regime, California SB 53, New York RAISE Act |
| Extraterritorial reach | EU, South Korea |
| Standards-based compliance | EU harmonized standards, ISO/IEC 42001, NIST AI RMF |

---

### Comparing the Major Regimes

| Dimension | EU AI Act | US (state-led) | China | South Korea | UK |
| --- | --- | --- | --- | --- | --- |
| Legal form | Single regulation | Patchwork of state statutes | Multiple binding measures | Framework act | Principles applied by regulators |
| Risk basis | Four tiers plus GPAI | Varies: use case, compute, intent, disclosure | Service type, content, public-opinion impact | High-impact and generative AI | Context-specific, per regulator |
| Extraterritorial | Yes | Varies by state | Applies to services offered in China | Yes | Through existing laws |
| Enforcement | National authorities and AI Office | State attorneys general, private actions in some cases | Administrative agencies | Ministry-led, modest penalties | Existing regulators |
| Certification / conformity | Yes, for high-risk | Generally no | Filing and security assessment for some services | Impact assessment and notice duties | No |

*General tendencies only; details vary and change quickly.*

---

### Building a Multi-Jurisdiction Compliance Program

```mermaid
flowchart TD
    A[AI inventory and role mapping] --> B[Jurisdiction and applicability analysis]
    B --> C[Risk classification per system and per jurisdiction]
    C --> D[Gap analysis against requirements]
    D --> E[Control design: documentation, oversight, testing, transparency]
    E --> F[Implementation in delivery pipeline]
    F --> G[Monitoring, incident handling, reporting]
    G --> H[Regulatory horizon scanning]
    H --> B
```

**Practical steps**

1. **Inventory** every AI system and GPAI model, whether built, bought, or embedded, with owner, purpose, data, and vendors.
2. **Map roles** (provider, deployer, importer, distributor) per system and per market.
3. **Determine applicability**: where the system is placed on the market, where outputs are used, and where affected people are located.
4. **Classify** each system against prohibited, high-risk, transparency, and GPAI categories, and record the reasoning, including any Article 6(3) derogation.
5. **Adopt a "highest common denominator" baseline** (documentation, human oversight, bias testing, logging, transparency, incident response), then add jurisdiction-specific add-ons.
6. **Align supplier contracts** to allocate responsibilities, secure documentation, and set audit, incident-notification, and change-notification terms.
7. **Embed controls in engineering workflows** with deployment gates tied to risk tier.
8. **Scan the regulatory horizon** and maintain a change log, because dates and scope shift.

**Example Compliance Record (YAML)**

```yaml
system_id: AI-0031
name: Candidate screening assistant
role: deployer            # provider if rebranded or substantially modified
markets: [EU, KR, US-CO]
classification:
  eu_ai_act: high_risk_annex_iii_employment
  article_6_3_derogation: not_applicable   # profiling of natural persons
  transparency_triggers: [ai_interaction_notice]
obligations:
  eu:
    - human_oversight_assigned
    - inform_workers_before_use
    - retain_logs
    - report_serious_incidents
    - fria_if_required
    - application_date: "2027-12-02"
  us_colorado:
    - disclosure_of_automated_decision_use
    - human_review_of_adverse_decisions
    - application_date: "2027-01-01"
vendor:
  name: example-vendor
  contract_clauses: [documentation_access, incident_notice, audit_rights, change_notice]
owner: HR Operations
review_date: 2027-03-31
```

**Example Triage Helper (Python)**

```python
PROHIBITED = {"social_scoring", "untargeted_face_scraping",
              "workplace_emotion_inference", "subliminal_manipulation"}
ANNEX_III = {"biometric_identification", "critical_infrastructure",
             "education_admission", "employment_screening", "credit_scoring",
             "essential_public_benefits", "law_enforcement",
             "migration_border", "justice_democratic_processes"}
TRANSPARENCY = {"chatbot", "synthetic_media",
                "emotion_recognition", "biometric_categorisation"}

def classify(purposes: set) -> list:
    if purposes & PROHIBITED:
        return ["prohibited"]
    tiers = []
    if purposes & ANNEX_III:
        tiers.append("high_risk")
    if purposes & TRANSPARENCY:
        tiers.append("transparency")
    return tiers or ["minimal"]

for case in [{"employment_screening", "chatbot"}, {"spam_filter"}, {"social_scoring"}]:
    print(sorted(case), "->", classify(case))
```

**Output**

```text
['chatbot', 'employment_screening'] -> ['high_risk', 'transparency']
['spam_filter'] -> ['minimal']
['social_scoring'] -> ['prohibited']
```

This helper is a first-pass triage aid. Real classification requires legal analysis of the intended purpose, the Article 6(3) derogation, the exact wording of the annexes, and any updated Commission guidelines.

---

### Alignment with Management Frameworks

| Regulatory Need | Supporting Framework Element |
| --- | --- |
| Risk management system (Article 9) | NIST AI RMF MAP, MEASURE, MANAGE functions; ISO/IEC 23894 |
| Quality management system (Article 17) | ISO/IEC 42001 clauses 4 to 10 and Annex A controls |
| Data governance (Article 10) | ISO/IEC 42001 data controls; data-quality and provenance documentation |
| Human oversight (Article 14) | Role definitions and escalation procedures under the AI management system |
| Post-market monitoring (Article 72) | Monitoring and continual-improvement processes |
| Impact assessment (FRIA, DPIA) | AI system impact assessment procedure |

Using one governance chassis lets an organization generate evidence once and reuse it across regimes. The mapping is indicative and many-to-many.

---

### Example: Non-EU Provider Supplying a Document-Classification Service

A software vendor outside the EU sells a document-classification service, used by customers that include public bodies and companies with EU operations.

| Question | Analysis |
| --- | --- |
| Does the EU AI Act apply? | Yes, if the system is placed on the EU market or its output is used in the EU |
| Role | Provider; an EU authorized representative is needed for high-risk systems |
| Risk tier | Classification for sorting records is typically minimal or limited-risk. Using it to route or decide access to benefits, or to rank job applicants, may make it high-risk |
| Transparency | If a chatbot interface is included, disclose AI interaction |
| GPAI | If built on a third-party GPAI model, obtain provider documentation and keep downstream-information records |
| Other regimes | Data protection law in each customer jurisdiction; South Korea if serving users there; US state laws where applicable |
| Evidence | Technical documentation, test and bias reports, logs, instructions for use, incident process |

---

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming a delay equals no action | Late, rushed compliance | Use the interval to complete inventory, classification, and documentation |
| Treating location of the company as the test | Missed extraterritorial duties | Analyze where systems are placed and where outputs are used |
| Ignoring role changes | Deployer unknowingly becomes provider | Control rebranding, modifications, and purpose changes |
| Misclassifying systems as "minimal" | Penalties and forced withdrawal | Documented classification with legal review, re-checked on change |
| Relying on vendor assurances alone | Gaps in documentation and evidence | Contractual documentation rights; independent testing |
| Over-reliance on certification | False sense of legal compliance | Treat ISO/IEC 42001 as supporting evidence, not proof of conformity |
| Ignoring state and national laws | Exposure in non-EU markets | Maintain a jurisdiction register and horizon scanning |
| Neglecting GPAI downstream chain | Information gaps for high-risk integrators | Request model documentation and keep copyright and training-data information records |
| Static compliance | Obsolete controls as rules change | Scheduled reviews tied to regulatory updates |

---

### Conclusion

The EU AI Act sets the reference model for risk-based AI regulation: prohibited practices, tiered obligations for high-risk systems, transparency duties, and a dedicated regime for general-purpose AI models, backed by significant penalties and extraterritorial reach. Application dates have shifted through the Digital Omnibus, but the structure of the Act is largely intact. Globally, the landscape is fragmented, ranging from comprehensive statutes (EU, South Korea, Vietnam) to state-led and sectoral approaches (United States, China) to principles-based and voluntary regimes (United Kingdom, Japan, Singapore). Organizations achieve resilience by building an AI inventory, classifying systems by risk and role, adopting a high-standard baseline of controls, aligning with frameworks such as ISO/IEC 42001 and the NIST AI RMF, and monitoring regulatory change continuously. Dates, thresholds, and legal interpretations may change and vary by jurisdiction, so verify against current official sources and seek legal advice for specific situations.

**Related Topics**

- AI Governance and Risk Management (NIST AI RMF, ISO/IEC 42001)
- Fundamental Rights Impact Assessments and AI System Impact Assessments
- GPAI Code of Practice and Systemic-Risk Model Obligations
- Conformity Assessment, CE Marking, and Harmonized Standards
- GDPR, Data Protection, and Automated Decision-Making
- US State AI Laws and Federal Preemption Developments
- China's Generative AI and Content-Labeling Rules
- South Korea AI Basic Act Compliance
- Third-Party AI Assurance and Vendor Contract Clauses
- Regulatory Horizon Scanning and Compliance Operations
- AI Operating Models and Centers of Excellence