## Privacy by Design and Data Protection Impact Assessment


Privacy by Design (PbD) is the practice of embedding privacy protection into the architecture, defaults, and operation of systems from the earliest stage, rather than adding it afterwards. In EU law it is a binding obligation called *data protection by design and by default* (Article 25 of the General Data Protection Regulation, GDPR, Regulation (EU) 2016/679). A **Data Protection Impact Assessment (DPIA)** is the structured risk-assessment process (Article 35 GDPR) that a controller must complete *before* starting processing that is likely to result in a high risk to individuals. PbD supplies the design principles and controls. The DPIA supplies the evidence-based method for deciding which risks exist, which controls are needed, and whether the residual risk is acceptable. Together they let organizations ship data-driven products that stay lawful, safe, and trusted over time.

**Key Points**

- **PbD is proactive, not remedial.** It is applied at the time of choosing the means of processing *and* at the time of processing itself, using risk-based and state-of-the-art measures.
- **"By default" means the most privacy-protective settings apply unless the person chooses otherwise.** It covers the amount of data collected, the extent of processing, retention, and accessibility.
- **A DPIA is mandatory for likely high-risk processing,** including systematic and extensive profiling with significant effects, large-scale special-category data, and large-scale public monitoring. Authority lists and a nine-criteria test refine this.
- **The risk assessed is risk to people's rights and freedoms, not risk to the organization.** Financial, physical, and non-material harms all count.
- **A DPIA is a process, not a form.** It starts early, iterates as design changes, and is reviewed when risk changes.
- **If high residual risk remains, the controller must consult the supervisory authority** before processing (Article 36).
- **Outcomes must change the design.** A DPIA that does not alter requirements, architecture, or backlog has failed its purpose.
- **Regulatory harmonization is in motion.** The European Data Protection Board (EDPB) has published a common DPIA template for consultation, and a pending legislative proposal would introduce EU-wide DPIA lists.
- **Sustainability link:** minimization and retention limits reduce data volumes, storage, compute, and the impact of incidents.

---

### 1. Foundations and Terminology

**Refresher on the GDPR.** The GDPR is the EU's general data protection law, applying since 25 May 2018. It rests on seven principles in Article 5: lawfulness, fairness and transparency; purpose limitation; data minimisation; accuracy; storage limitation; integrity and confidentiality; and accountability. It applies to organizations that process the personal data of people in the EU, including organizations established outside the EU that target or monitor those people.

| Term | Meaning |
| --- | --- |
| **Personal data** | Any information relating to an identified or identifiable natural person |
| **Processing** | Any operation on personal data (collection, storage, use, disclosure, erasure, and so on) |
| **Controller / processor** | The controller decides purposes and means of processing. The processor processes on the controller's behalf. |
| **Special-category data** | Data revealing racial or ethnic origin, political opinions, religious or philosophical beliefs, trade union membership, genetic or biometric data used for unique identification, health data, and data on sex life or sexual orientation (Article 9) |
| **Profiling** | Automated processing to evaluate personal aspects such as performance, economic situation, preferences, behavior, or location |
| **Pseudonymisation** | Processing so data cannot be attributed to a person without separately held additional information. Pseudonymised data is still personal data. |
| **Supervisory authority (SA)** | Independent national authority supervising GDPR application |
| **DPO** | Data Protection Officer: independent advisor who monitors compliance, including DPIA performance |
| **Privacy by Design (PbD)** | Design philosophy and engineering approach that builds privacy into systems from the start |
| **Data protection by design and by default (DPbDD)** | The GDPR's legal formulation of PbD (Article 25) |
| **DPIA** | Documented assessment of the necessity, proportionality, and risks of processing, with measures to address them |
| **PIA** | Privacy Impact Assessment: the broader or non-EU term for similar assessments |
| **Risk to rights and freedoms** | The combination of the likelihood and severity of harm to individuals from processing |
| **Inherent / residual risk** | Risk before controls are applied, and risk remaining after controls |
| **Feared event** | A harmful outcome used as a starting point for risk analysis (for example illegitimate access, unwanted modification, or disappearance of data) |
| **Privacy-enhancing technology (PET)** | Technology that reduces personal-data exposure while preserving utility (for example differential privacy, secure computation, on-device processing) |

### 2. Privacy by Design

#### 2.1 Origins and the Seven Foundational Principles

PbD was articulated in the 1990s by Ann Cavoukian, then Information and Privacy Commissioner of Ontario, and endorsed by the international assembly of data protection commissioners in 2010. Its seven principles remain a widely cited conceptual frame:

| # | Principle | Practical reading |
| --- | --- | --- |
| 1 | **Proactive, not reactive. Preventive, not remedial.** | Anticipate privacy risks before they materialize, and do not wait for incidents or complaints |
| 2 | **Privacy as the default setting** | Protection is automatic. Users do not need to act. |
| 3 | **Privacy embedded into design** | Part of core architecture and business processes, not an add-on |
| 4 | **Full functionality (positive-sum, not zero-sum)** | Avoid false trade-offs between privacy and features or security |
| 5 | **End-to-end security and full lifecycle protection** | Secure from collection to secure destruction |
| 6 | **Visibility and transparency** | Operations are open to verification by users and auditors |
| 7 | **Respect for user privacy** | User-centric, with strong defaults, clear notice, and empowering options |

#### 2.2 Legal Codification: Article 25 GDPR

| Provision | Requirement |
| --- | --- |
| **Article 25(1) By design** | Considering the state of the art, cost of implementation, and the nature, scope, context, and purposes of processing, and the risks of varying likelihood and severity to individuals, the controller must implement appropriate technical and organizational measures, such as pseudonymisation, designed to implement data protection principles (for example data minimisation) effectively and to integrate necessary safeguards. This applies *both* when determining the means of processing *and* at the time of processing. |
| **Article 25(2) By default** | Only personal data necessary for each specific purpose is processed by default. This applies to the amount of data collected, the extent of processing, the period of storage, and accessibility. In particular, data must not be made accessible to an indefinite number of people without the person's intervention. |
| **Article 25(3) Certification** | An approved certification mechanism under Article 42 may serve as an element to demonstrate compliance |
| **Recital 78** | Encourages producers of products, services, and applications to consider data protection in their development. Controllers must choose products and processors that allow compliance. |

**Interpretation points from EDPB Guidelines 4/2019:**

- "State of the art" is a moving benchmark. Controllers must keep up with technological progress and reassess measures.
- Cost of implementation is a proportionality factor, not an excuse. Costs cannot justify skipping effective measures altogether.
- Effectiveness matters. Measures must actually implement the principles, and controllers should be able to demonstrate this with evidence (testing, key performance indicators, audits).
- The key design and default elements follow the principles: transparency, lawfulness, fairness, purpose limitation, data minimisation, accuracy, storage limitation, integrity and confidentiality, and accountability. Supporting individuals' rights is built in as well.

#### 2.3 Enforcement Illustrations

Failing Article 25 falls in the lower fine tier of Article 83(4), up to €10 million or 2% of worldwide annual turnover, whichever is higher (but violations of principles and rights, in the higher tier, are often charged alongside).

| Case (publicly reported, amounts rounded) | Design lesson |
| --- | --- |
| **Berlin authority v. Deutsche Wohnen (2019, about €14.5 million)** | Storing tenant data in an archive system with no mechanism to delete data no longer needed shows that retention and deletion must be designed into systems |
| **Irish DPC v. Instagram (2022, about €405 million)** | Public-by-default account settings for children and exposure of contact details illustrate the "by default" duty and the need for age-appropriate defaults |

Appeals and later developments may change outcomes in individual cases.

#### 2.4 Design Strategies and Tactics

Eight privacy design strategies (Hoepman) provide a vocabulary connecting principles to engineering choices:

| Strategy | Goal | Tactics | Example implementation |
| --- | --- | --- | --- |
| **Minimize** | Limit the data processed | Select, exclude, strip, destroy | Collect birth year instead of full date of birth, drop IP addresses after geolocation lookup |
| **Hide** | Prevent exposure and linkage | Encrypt, mix, unlink, obfuscate | Field-level encryption with separate key custody, keyed pseudonyms |
| **Separate** | Prevent correlation | Distribute, isolate | Identity store apart from behavioral data, different keys per dataset |
| **Aggregate** | Reduce granularity | Summarize, group, perturb | Daily counts instead of event logs, k-anonymity thresholds, differential privacy |
| **Inform** | Make processing visible | Supply, explain, notify | Layered notices, just-in-time prompts, breach alerts |
| **Control** | Give people agency | Consent, choose, update, retract | Preference center, granular consent, self-service deletion |
| **Enforce** | Bind processing to policy | Create policy, uphold, commit | Purpose-based access control, policy-as-code, data tagging |
| **Demonstrate** | Prove compliance | Log, audit, report | Records of processing, access logs, DPIA records, metrics |

The NIST privacy engineering vocabulary adds three system objectives: **predictability** (reliable assumptions about data and processing), **manageability** (granular administration, such as correction and deletion), and **disassociability** (processing without unnecessary association to individuals).

#### 2.5 Privacy by Default in Practice

Defaults are a product decision and an engineering artifact. Encode them in configuration that is reviewed and tested.

```json
{
  "profile_visibility": "private",
  "personalised_ads": false,
  "analytics_sharing": false,
  "location_precision": "city",
  "contact_discovery": false,
  "marketing_email": "off_until_opt_in",
  "data_retention_days": { "activity_log": 90, "support_chat": 365 }
}
```

Data exposure should follow an allow-list, so new internal fields never leak by default:

```python
from dataclasses import dataclass

@dataclass
class UserPublicView:
    display_name: str
    avatar_url: str | None

def to_public_view(user: dict) -> UserPublicView:
    # Explicit allow-list: only these fields are ever exposed through the public API
    return UserPublicView(
        display_name=user["display_name"],
        avatar_url=user.get("avatar_url"),
    )
```

#### 2.6 Embedding PbD in Agile and DevOps

- **Requirements:** add privacy user stories and acceptance criteria (for example "location is stored at city precision unless the user opts in").
- **Architecture decision records:** record data-flow choices and rejected alternatives.
- **Definition of done:** includes updated data catalog, retention configuration, and consent handling.
- **Privacy champions:** embedded engineers who triage privacy questions and escalate to the DPO.
- **Automated guardrails:** fail the build when new personal-data fields lack classification, purpose, and retention.

```python
# check_catalog.py: fail the build if the data catalog is incomplete
import sys
import yaml

REQUIRED = {"classification", "purposes", "retention"}
errors = []

with open("data_catalog.yaml") as f:
    catalog = yaml.safe_load(f)

for dataset in catalog["datasets"]:
    for field in dataset["fields"]:
        missing = REQUIRED - field.keys()
        if missing:
            errors.append(f"{dataset['name']}.{field['name']}: missing {sorted(missing)}")
        if field.get("classification") == "special_category" and "dpia_ref" not in field:
            errors.append(f"{dataset['name']}.{field['name']}: special category needs dpia_ref")

if errors:
    print("\n".join(errors))
    sys.exit(1)
```

**Output** (illustrative build failure):

```plaintext
customer_profile.health_notes: special category needs dpia_ref
customer_profile.phone: missing ['retention']
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 384" width="820" height="384" role="img" aria-label="Privacy by Design activities and DPIA touchpoints across the delivery lifecycle">
<title>Privacy by Design and DPIA Across the Delivery Lifecycle (svg_diagram)</title>
<rect width="820" height="384" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Privacy by Design and DPIA Across the Delivery Lifecycle (svg_diagram)</text>
<rect x="25" y="50" width="130" height="64" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="90" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Concept</text>
<text x="90" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Why and what data</text>
<rect x="185" y="50" width="130" height="64" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="250" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Design</text>
<text x="250" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">How it works</text>
<rect x="345" y="50" width="130" height="64" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="410" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Build</text>
<text x="410" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Code and configure</text>
<rect x="505" y="50" width="130" height="64" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="570" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Release</text>
<text x="570" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Go live</text>
<rect x="665" y="50" width="130" height="64" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="730" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Operate</text>
<text x="730" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Run and change</text>
<line x1="155" y1="82" x2="183" y2="82" stroke="#37474f" stroke-width="2" marker-end="url(#arrowL)" />
<line x1="315" y1="82" x2="343" y2="82" stroke="#37474f" stroke-width="2" marker-end="url(#arrowL)" />
<line x1="475" y1="82" x2="503" y2="82" stroke="#37474f" stroke-width="2" marker-end="url(#arrowL)" />
<line x1="635" y1="82" x2="663" y2="82" stroke="#37474f" stroke-width="2" marker-end="url(#arrowL)" />
<line x1="90" y1="114" x2="90" y2="136" stroke="#9e9e9e" stroke-width="1.5" />
<line x1="250" y1="114" x2="250" y2="136" stroke="#9e9e9e" stroke-width="1.5" />
<line x1="410" y1="114" x2="410" y2="136" stroke="#9e9e9e" stroke-width="1.5" />
<line x1="570" y1="114" x2="570" y2="136" stroke="#9e9e9e" stroke-width="1.5" />
<line x1="730" y1="114" x2="730" y2="136" stroke="#9e9e9e" stroke-width="1.5" />
<rect x="25" y="136" width="130" height="96" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="90" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">PbD: REQUIREMENTS</text>
<text x="90" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Purposes, lawful basis</text>
<text x="90" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Data needs justified</text>
<text x="90" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Privacy goals set</text>
<rect x="185" y="136" width="130" height="96" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="250" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">PbD: ARCHITECTURE</text>
<text x="250" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Minimize, separate</text>
<text x="250" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Threat model (LINDDUN)</text>
<text x="250" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Defaults chosen</text>
<rect x="345" y="136" width="130" height="96" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="410" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">PbD: IMPLEMENTATION</text>
<text x="410" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">PETs, access control</text>
<text x="410" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Rights tooling</text>
<text x="410" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Retention jobs</text>
<rect x="505" y="136" width="130" height="96" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="570" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">PbD: VERIFICATION</text>
<text x="570" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Privacy tests</text>
<text x="570" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Defaults review</text>
<text x="570" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Notice and consent QA</text>
<rect x="665" y="136" width="130" height="96" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="730" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">PbD: OPERATION</text>
<text x="730" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Rights requests</text>
<text x="730" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Retention enforced</text>
<text x="730" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Vendor oversight</text>
<line x1="90" y1="232" x2="90" y2="254" stroke="#9e9e9e" stroke-width="1.5" />
<line x1="250" y1="232" x2="250" y2="254" stroke="#9e9e9e" stroke-width="1.5" />
<line x1="410" y1="232" x2="410" y2="254" stroke="#9e9e9e" stroke-width="1.5" />
<line x1="570" y1="232" x2="570" y2="254" stroke="#9e9e9e" stroke-width="1.5" />
<line x1="730" y1="232" x2="730" y2="254" stroke="#9e9e9e" stroke-width="1.5" />
<rect x="25" y="254" width="130" height="80" rx="6" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="90" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">DPIA: SCREENING</text>
<text x="90" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Threshold assessment</text>
<text x="90" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Early DPO input</text>
<rect x="185" y="254" width="130" height="80" rx="6" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="250" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">DPIA: ASSESSMENT</text>
<text x="250" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Describe, assess risks</text>
<text x="250" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Select mitigations</text>
<rect x="345" y="254" width="130" height="80" rx="6" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="410" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">DPIA: MITIGATION</text>
<text x="410" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Measures in backlog</text>
<text x="410" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Verify implementation</text>
<rect x="505" y="254" width="130" height="80" rx="6" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="570" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">DPIA: SIGN-OFF</text>
<text x="570" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Residual risk decision</text>
<text x="570" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Art 36 if still high</text>
<rect x="665" y="254" width="130" height="80" rx="6" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="730" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">DPIA: REVIEW</text>
<text x="730" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Reassess on change</text>
<text x="730" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Incident feed-back</text>
<text x="410" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Green: Privacy by Design activities. Orange: DPIA touchpoints. Blue: delivery phases.</text>
</svg>

### 3. Data Protection Impact Assessment

#### 3.1 Purpose and Legal Basis

Article 35(1) requires the controller, *prior to the processing*, to assess the impact of envisaged processing on the protection of personal data where the processing, in particular using new technologies and considering its nature, scope, context, and purposes, is likely to result in a high risk to the rights and freedoms of natural persons. A single assessment can address a set of similar processing operations presenting similar high risks. The DPIA serves to **identify and mitigate risks**, to **demonstrate compliance** (accountability), and to **inform design decisions**.

#### 3.2 When a DPIA Is Required

**Article 35(3) mandatory cases:**

1. Systematic and extensive evaluation of personal aspects based on automated processing, including profiling, on which decisions are based that produce legal effects or similarly significantly affect the person.
2. Large-scale processing of special categories of data (Article 9) or of data on criminal convictions and offences (Article 10).
3. Systematic monitoring of a publicly accessible area on a large scale.

**Supervisory authority lists.** Under Article 35(4), each SA publishes a list of processing operations that require a DPIA. Under Article 35(5), an SA may publish a list that does not. The lists differ by country, so controllers operating in several Member States check each relevant list.

**The nine-criteria test.** The Article 29 Working Party guidelines on DPIAs (WP248 rev.01, endorsed by the EDPB) set out nine criteria indicating likely high risk. As a rule of thumb, meeting **two or more** criteria usually means a DPIA is required, and meeting fewer does not exclude the need. Controllers should document their reasoning either way.

| # | Criterion | Typical example |
| --- | --- | --- |
| 1 | Evaluation or scoring (including profiling and prediction) | Credit scoring, behavioral profiling for marketing |
| 2 | Automated decision-making with legal or similarly significant effect | Automatic rejection of loan or job applications |
| 3 | Systematic monitoring | Employee activity tracking, CCTV with analytics, location tracking |
| 4 | Sensitive data or data of a highly personal nature | Health, communications, financial, location data |
| 5 | Data processed on a large scale | Number of people, volume, geographic extent, duration |
| 6 | Matching or combining datasets | Combining data from separate sources for new purposes |
| 7 | Vulnerable data subjects | Children, employees, patients, asylum seekers |
| 8 | Innovative use or new technological or organizational solutions | AI-driven analytics, biometrics, connected devices |
| 9 | Processing that prevents people from exercising a right or using a service or contract | Screening against a fraud or credit blocklist |

**When a DPIA may not be needed:** the processing is unlikely to result in high risk, it is covered by an SA "no DPIA" list, a similar DPIA already covers it, or a legal basis in EU or Member State law regulating the specific processing already included an impact assessment during adoption of that law (Article 35(10)), unless the Member State requires otherwise.

```mermaid
flowchart TD
    A["New or changed processing"] --> B{"Article 35(3) case? Profiling with significant effects, large-scale special-category data, large-scale public monitoring"}
    B -->|yes| R["DPIA required"]
    B -->|no| C{"On the SA must-DPIA list? (Article 35(4))"}
    C -->|yes| R
    C -->|no| D{"On the SA no-DPIA list, or covered by an existing similar DPIA?"}
    D -->|yes| N["Document reasoning; no new DPIA"]
    D -->|no| E{"How many WP248 criteria are met?"}
    E -->|"2 or more"| R
    E -->|"1"| F{"Likely high risk, judged by controller with DPO advice?"}
    E -->|"0"| N
    F -->|yes| R
    F -->|no| N
```

**Example**

A simple screening helper that records the reasoning (organization-specific policy decides the final call):

```python
WP248_CRITERIA = [
    "evaluation_or_scoring",
    "automated_decision_with_significant_effect",
    "systematic_monitoring",
    "sensitive_or_highly_personal_data",
    "large_scale",
    "matching_or_combining_datasets",
    "vulnerable_data_subjects",
    "innovative_technology",
    "prevents_exercise_of_right_or_service",
]

def dpia_screening(answers: dict[str, bool], art35_3_case: bool = False,
                   on_authority_list: bool = False) -> str:
    if art35_3_case or on_authority_list:
        return "DPIA required (Article 35(3) or authority list)"
    hits = [c for c in WP248_CRITERIA if answers.get(c)]
    if len(hits) >= 2:
        return f"DPIA required ({len(hits)} criteria met: {', '.join(hits)})"
    if len(hits) == 1:
        return f"Judgement needed with DPO advice ({hits[0]} met); record the decision"
    return "DPIA not indicated; record the screening outcome"

print(dpia_screening({"evaluation_or_scoring": True, "large_scale": True}))
```

**Output:**

```plaintext
DPIA required (2 criteria met: evaluation_or_scoring, large_scale)
```

#### 3.3 Roles and Responsibilities

| Actor | Responsibility |
| --- | --- |
| **Controller** | Accountable for carrying out the DPIA, deciding on measures, and accepting residual risk |
| **DPO** | Provides advice on whether to carry out a DPIA, how to do it, whether to outsource, which safeguards to apply, and whether it was done correctly (Articles 35(2) and 39(1)(c)). The DPO monitors performance and does not run or approve it on the controller's behalf. |
| **Processor** | Must assist the controller with information and support (Article 28(3)(f)) |
| **Project or product owner, architects, security, legal** | Supply technical description, risk analysis, and measures |
| **Data subjects or their representatives** | Their views should be sought where appropriate (Article 35(9)), for example through user research, works councils, or surveys. Controllers should document if they decide not to. |
| **Supervisory authority** | Consulted when high residual risk remains (Article 36) |

#### 3.4 Minimum Content (Article 35(7))

1. A **systematic description** of the processing operations and purposes, including, where applicable, the legitimate interest pursued by the controller.
2. An assessment of the **necessity and proportionality** of the operations in relation to the purposes.
3. An assessment of the **risks to the rights and freedoms** of data subjects.
4. The **measures envisaged to address the risks**, including safeguards, security measures, and mechanisms to ensure protection of personal data and to demonstrate compliance.

#### 3.5 Step-by-Step Process

```mermaid
flowchart LR
    S0["0. Screening"] --> S1["1. Describe processing"]
    S1 --> S2["2. Necessity and proportionality"]
    S2 --> S3["3. Identify risks"]
    S3 --> S4["4. Evaluate risks"]
    S4 --> S5["5. Select measures"]
    S5 --> S6{"6. Residual risk still high?"}
    S6 -->|yes| P36["Prior consultation with the SA (Article 36)"]
    S6 -->|no| S7["7. Sign-off by the controller"]
    P36 --> S7
    S7 --> S8["8. Integrate measures into plan and backlog"]
    S8 --> S9["9. Monitor and review"]
    S9 -->|"change in risk or processing"| S1
```

| Step | Activities | Outputs |
| --- | --- | --- |
| **0 Screening** | Apply Article 35(3), authority lists, and the nine criteria. Record the decision. | Screening record |
| **1 Describe** | Document *nature* (what is done with the data), *scope* (data types, volume, frequency, duration, geography, number of people), *context* (relationship with people, their expectations, vulnerabilities, state of technology, public concerns), and *purposes* (intended outcomes and benefits). Map data flows, recipients, processors, transfers, retention, and supporting assets (hardware, software, networks, people, paper). | Data flow diagram, data inventory |
| **2 Necessity and proportionality** | Lawful basis and, if needed, an Article 9 condition. Purpose specification. Minimization. Accuracy. Storage limitation. Information given to people. Support for rights. Processor arrangements. Transfer safeguards. Consider less intrusive alternatives. | Compliance assessment, alternatives analysis |
| **3 Identify risks** | From the perspective of individuals, list feared events and the harms that could follow, their sources, and the weaknesses enabling them. | Risk scenarios |
| **4 Evaluate risks** | Rate severity and likelihood to derive an inherent risk level. | Inherent risk register |
| **5 Select measures** | Choose technical, organizational, and legal measures that cut likelihood or severity, linked to scenarios. Reassess risk with measures in place. | Measures plan, residual risk register |
| **6 Residual risk check** | Decide if any residual risk is still high. | Consultation decision |
| **7 Sign-off** | Controller approves, with DPO advice documented. Record conditions and owners. | Approved DPIA |
| **8 Integrate** | Convert measures into requirements, backlog items, tests, and contracts. Track to completion. | Implementation evidence |
| **9 Monitor and review** | Reassess when processing, technology, context, or risk changes (Article 35(11)), and periodically. Feed incidents and complaints back in. | Review log |

#### 3.6 Risk Assessment Method

**What counts as harm.** Recital 75 lists the kinds of damage that may follow from processing: physical, material, or non-material harm, in particular discrimination, identity theft or fraud, financial loss, reputational damage, loss of confidentiality of data protected by professional secrecy, unauthorised reversal of pseudonymisation, and any other significant economic or social disadvantage. It also covers people being deprived of their rights and freedoms or prevented from exercising control over their data. Risk is higher where special categories, vulnerable people (such as children), profiling, or large volumes are involved.

**Feared events.** A practical decomposition (used in some SA methodologies) examines three events for each dataset: *illegitimate access* (loss of confidentiality), *unwanted modification* (loss of integrity), and *disappearance* (loss of availability). Privacy-specific threat modeling with **LINDDUN** extends this with linking, identifying, non-repudiation, detecting, data disclosure, unawareness, and non-compliance.

**Scales.** A common four-level scale for both severity and likelihood, used in some national methodologies, is:

| Level | Severity (impact on individuals) | Likelihood |
| --- | --- | --- |
| 1 Negligible | Individuals are unaffected or face minor, easily overcome inconveniences | Very unlikely given threat sources and controls |
| 2 Limited | Significant inconveniences, overcome with some difficulty | Possible but unlikely |
| 3 Significant | Serious consequences, overcome with serious difficulty | Likely |
| 4 Maximum | Irreversible or very hard-to-overcome consequences | Very likely, or already occurring |

**Risk calculation:**

$$R = L \times S$$

where $L$ is likelihood and $S$ is severity, each scored 1 to 4, so $R$ ranges from 1 to 16. Illustrative bands: 1 to 3 Low, 4 to 8 Medium, 9 to 16 High. [Inference: the scales and thresholds shown are illustrative. No numeric scale is mandated by the GDPR, and organizations or authorities define their own.]

Residual risk after measures:

$$R_{\text{res}} = L_{\text{res}} \times S_{\text{res}}$$

A simple measure of how much a measure set helps is the risk reduction ratio:

$$\text{RRR} = \frac{R_{\text{inh}} - R_{\text{res}}}{R_{\text{inh}}}$$

where $R_{\text{inh}}$ is inherent risk. For example $R_{\text{inh}} = 12$ and $R_{\text{res}} = 8$ gives $\text{RRR} \approx 33\%$. Multiplication can hide critical cases, so many methodologies add a rule such as "any scenario with severity 4 is escalated for review regardless of score." Where several scenarios affect the same individuals, a qualitative review of cumulative effect is also needed.

#### 3.7 Mitigation Catalogue

| Risk theme | Technical measures | Organizational and legal measures |
| --- | --- | --- |
| **Excessive collection or use** | Field minimization, coarsening, on-device processing, purpose tags | Purpose register, change control for new uses |
| **Unauthorised access or disclosure** | Encryption, strong authentication, least privilege, key separation, logging and anomaly detection | Access reviews, confidentiality commitments, vendor security terms |
| **Re-identification and linkage** | Keyed pseudonymisation, aggregation thresholds, differential privacy, dataset separation | Re-identification bans in contracts, access to key material restricted |
| **Inaccuracy and unfair outcomes** | Data quality checks, bias testing, explainability, confidence thresholds | Human review, contestation route, periodic fairness audits |
| **Opacity and loss of control** | Preference center, just-in-time notices, self-service export and deletion | Plain-language notices, user testing, DPO contact |
| **Excess retention** | Automated deletion, expiry on backups, crypto-shredding | Retention schedule with documented justification |
| **Processor and transfer risk** | Customer-controlled keys, regional hosting | Article 28 contracts, transfer assessment, audit rights |
| **Function creep** | Purpose-bound access policies, data tagging | Governance gate for secondary uses, new DPIA triggers |
| **Incident impact** | Segmentation, backups, rapid revocation | Tested breach response, 72-hour notification readiness |

#### 3.8 Prior Consultation (Article 36)

If the DPIA shows high risk that the controller cannot mitigate by reasonable means in light of available technology and implementation costs, the controller must consult the SA *before* processing. The submission includes the responsibilities of controller and processors, purposes and means, measures and safeguards, DPO contact details, the DPIA itself, and any other information requested. The SA should give written advice within **eight weeks**, extendable by **six weeks** for complex cases, and the period can be suspended while it waits for information. The SA may use its corrective powers, including banning the processing.

#### 3.9 Documentation Skeleton

```yaml
dpia:
  id: DPIA-2026-014
  title: "AI-assisted candidate screening"
  version: 1.3
  status: approved_with_conditions
  controller: "Example Corp"
  dpo_advice: {date: "2026-09-18", summary: "Proceed subject to human-review safeguards"}
  description:
    nature: "Ranking of applications using CV text and interview transcripts"
    scope: "About 10,000 applicants per year, EU and UK, retention 6 months for unsuccessful"
    context: "Employment context with power imbalance; novel model-based scoring"
    purposes: ["Shortlisting applicants against job criteria"]
  necessity_proportionality:
    lawful_basis: "Legitimate interests (assessment LIA-2026-07)"
    alternatives_considered: ["Fully manual screening", "Rule-based keyword filter"]
    minimization: "No photos, voice features, social media data, or emotion inference"
  risks: [R1, R2, R3]
  measures: [M1, M2, M3, M4]
  residual_risk: medium
  prior_consultation_required: false
  review: {next_review: "2027-03-18", triggers: ["model change", "new data source", "incident"]}
```

DPIAs need not be published, but publishing a summary supports transparency and trust. Keep the full document accessible to the DPO and, on request, to the SA.

#### 3.10 Review and Lifecycle

- Treat the DPIA as a **living record**. Article 35(11) requires a review, at least when the risk represented by processing changes.
- Typical triggers: new data sources or purposes, new technology or model versions, new recipients or transfers, incidents or near misses, regulatory or case-law changes, and changes in context (for example a new user population).
- **Existing processing** that predates a DPIA process should be assessed on a risk-prioritized basis, especially where risk has grown.
- In agile environments, run a **rolling DPIA**: keep one record, update it per significant release, and tie updates to architecture review gates.

### 4. Integrating PbD and DPIA

| Aspect | Privacy by Design | DPIA |
| --- | --- | --- |
| **Nature** | Continuous design discipline and legal duty | Documented, bounded risk-assessment process |
| **Timing** | Throughout, from concept to decommission | Before processing starts, then at each review |
| **Output** | Architecture, defaults, controls | Risk decision, measures, evidence |
| **Question answered** | "How do we build this to protect people?" | "What could go wrong for people, and is the risk acceptable?" |
| **Relationship** | Implements the measures the DPIA selects | Evidences that PbD was applied and works |

A DPIA that is completed late, after the architecture is fixed, can only recommend patches. Starting screening at concept stage and running the assessment during design lets findings change requirements, data models, and defaults while that is still cheap.

### 5. Standards, Methodologies, and Regulatory Developments

| Resource | Role |
| --- | --- |
| **EDPB Guidelines 4/2019 on Article 25** | Regulator interpretation of data protection by design and by default |
| **WP248 rev.01 (endorsed by the EDPB)** | DPIA guidelines and the nine criteria |
| **ISO/IEC 29134** | Guidelines for privacy impact assessment |
| **ISO/IEC 29100** | Privacy framework and terminology |
| **ISO 31700** | Privacy by design for consumer goods and services |
| **ISO/IEC 27701** | Privacy information management extension to information security management |
| **NIST Privacy Framework** | Voluntary risk-based framework (Identify, Govern, Control, Communicate, Protect) |
| **CNIL PIA guides and open-source tool** | Structured national methodology and software |
| **ICO and DPC DPIA guidance** | National authority guidance |
| **LINDDUN** | Privacy threat-modeling methodology |
| **ENISA reports on privacy and data protection by design** | Technical guidance on strategies and techniques |

**Regulatory developments (monitor these):**

- **EDPB common DPIA template.** The EDPB adopted a standard DPIA template and opened it for public consultation until 9 June 2026. Use is currently voluntary, and the template is intended to break down the information needed to satisfy the four content elements of Article 35(7). Responses from industry bodies criticized parts of it as going beyond the legal minimum.
- **Digital Omnibus proposal.** The European Commission's proposal would let the EDPB draft an EU-wide list of processing operations that require a DPIA, an EU-wide list of operations that do not, and a common template and methodology. The proposal would amend Article 35 GDPR and, if adopted, could turn the template from voluntary guidance into an expected or mandatory standard. [Unverified: negotiations were ongoing in the sources checked, so confirm the current legislative status and final text.]
- **AI Act and the Fundamental Rights Impact Assessment (FRIA).** Article 27 of the EU AI Act requires certain deployers of high-risk AI systems (for example public bodies and some private entities providing public services, and deployers of credit-scoring and certain insurance systems) to assess impacts on fundamental rights. Where an obligation is already covered by a DPIA, the FRIA complements it. A companion proposal would defer some high-risk AI obligations. [Unverified: confirm current application dates and the adoption status of the proposed deferral.]
- **Other jurisdictions.** The UK GDPR has a parallel DPIA requirement, and several US state privacy laws require "data protection assessments" for activities such as targeted advertising, sale of data, profiling, and processing sensitive data. Scope and content vary, so multinational programs usually maintain one core assessment with jurisdiction-specific addenda.

### 6. Context-Specific Guidance

| Context | Typical high-risk features | Representative mitigations |
| --- | --- | --- |
| **AI and machine learning** | Profiling, automated decisions, opaque models, bias, training-data provenance | Documented data lineage, bias testing, human oversight, explanations, restricted features, output controls |
| **Biometrics and facial recognition** | Special-category data when used for unique identification, irreversibility, function creep | Strict necessity test, alternatives, on-device templates, short retention, separate keys |
| **IoT, smart buildings, smart cities** | Continuous monitoring, location data, many bystanders | Edge aggregation, sensor-level anonymisation, signage and notice, short retention |
| **Employee monitoring** | Power imbalance, intrusion into private life | Proportionality review, works council involvement, limits on tools and purposes |
| **Children's services** | Vulnerable users, profiling, default exposure | High-privacy defaults, age-appropriate design, no profiling for ads, parental tools |
| **Health and wellness apps** | Special-category data, sharing with third parties | Explicit consent or other Article 9 condition, strict processor controls, minimal sharing |
| **Cloud and vendor migrations** | Loss of control, transfers, sub-processors | Customer-managed keys, regional hosting, contractual audit rights, exit plans |
| **Adtech and analytics** | Large-scale tracking, data combination | Consent before non-essential tracking, aggregation, differential privacy, limited sharing |

### 7. Worked Example: AI-Assisted Candidate Screening

**Scenario.** A company plans to use a vendor-provided AI tool to rank applicants using CV text and interview transcripts, producing a shortlist of the top 20% for human interviewers. About 10,000 people apply each year.

**Step 0, Screening.** Criteria met: evaluation or scoring, potentially automated decisions with significant effect, innovative technology, vulnerable data subjects (employment power imbalance), and large scale. Five criteria are met, so a DPIA is required. The employment use also falls into a category the EU AI Act treats as high-risk, so a fundamental rights assessment should be coordinated with the DPIA, subject to application dates.

**Step 1, Describe.**

| Element | Description |
| --- | --- |
| **Nature** | Text extraction from CVs, transcript analysis, scoring against job criteria, ranking list shown to recruiters |
| **Scope** | Contact data, work history, education, transcript text. Excluded by design: photos, voice or facial features, social media scraping, emotion or personality inference |
| **Context** | Candidates have little power. Expectations of fairness are high. Model behavior is hard to explain. |
| **Purposes** | Shortlist applicants against job-related criteria, reduce recruiter workload |
| **Recipients** | Recruiters, hiring managers, the vendor as a processor (hosting region in the EEA) |
| **Retention** | Unsuccessful applicants' data deleted after 6 months (justified by the period for handling disputes) |

**Step 2, Necessity and proportionality.** Lawful basis: legitimate interests, supported by a documented balancing assessment. Alternatives considered: fully manual screening (higher workload, also subject to human bias) and keyword filtering (cruder, higher exclusion risk). Decision: use AI as a *ranking aid* only, with no automatic rejection. Special-category data is not sought, and a procedure removes any that is volunteered.

**Steps 3 and 4, Risks (inherent).**

| ID | Risk to individuals | Likelihood | Severity | Inherent |
| --- | --- | --- | --- | --- |
| R1 | Biased ranking systematically disadvantages protected groups | 3 | 4 | 12 (High) |
| R2 | Unauthorised access to the CV database | 3 | 3 | 9 (High) |
| R3 | Candidates cannot understand or contest a rejection | 4 | 3 | 12 (High) |

**Step 5, Measures.**

| ID | Measure | Addresses |
| --- | --- | --- |
| M1 | No solely automated rejection. Trained reviewers with authority to override and a documented review of every rejection. | R1, R3 |
| M2 | Pre-deployment and quarterly bias testing across protected characteristics, plus removal of proxy features | R1 |
| M3 | Candidate notice explaining the use of AI, the logic in plain language, and a channel to request human reconsideration | R3 |
| M4 | Encryption at rest and in transit, role-based access, access logging, vendor security audit, EEA hosting, deletion at 6 months | R2 |

A common screening statistic for group comparison is the selection-rate ratio:

$$\text{impact ratio} = \frac{\text{SR}_{\text{group}}}{\text{SR}_{\text{reference}}}$$

where $\text{SR}$ is the proportion of applicants shortlisted. A ratio below 0.8 (the "four-fifths" heuristic from US practice) is a warning sign worth investigating. [Inference: this is a screening heuristic, not an EU legal threshold, and conclusions require statistical and legal analysis.]

**Residual risk scoring script:**

```python
def band(score: int) -> str:
    if score >= 9:
        return "High"
    if score >= 4:
        return "Medium"
    return "Low"

risks = [
    {"id": "R1", "L_inh": 3, "S_inh": 4, "L_res": 2, "S_res": 4},
    {"id": "R2", "L_inh": 3, "S_inh": 3, "L_res": 1, "S_res": 3},
    {"id": "R3", "L_inh": 4, "S_inh": 3, "L_res": 1, "S_res": 3},
]

highest = 0
for r in risks:
    inh = r["L_inh"] * r["S_inh"]
    res = r["L_res"] * r["S_res"]
    highest = max(highest, res)
    reduction = round(100 * (inh - res) / inh)
    print(f"{r['id']} inherent {inh} ({band(inh)}) -> residual {res} ({band(res)}), reduction {reduction}%")

print(f"Highest residual: {band(highest)}")
```

**Output:**

```plaintext
R1 inherent 12 (High) -> residual 8 (Medium), reduction 33%
R2 inherent 9 (High) -> residual 3 (Low), reduction 67%
R3 inherent 12 (High) -> residual 3 (Low), reduction 75%
Highest residual: Medium
```

**Step 6, Residual risk and consultation.** The highest residual risk is Medium (R1, severity remains maximum, so it receives continuous monitoring). No residual high risk remains, so prior consultation with the SA is not required.

**Step 7, Sign-off conditions.** Approval is conditional on completing M1 to M4 before launch, a vendor contract with Article 28 terms and model-change notification duties, a quarterly bias report to the DPO, and reassessment if the model, data sources, or purpose change.

**Steps 8 and 9, Integrate and monitor.** Measures become backlog items and acceptance tests, the data catalog records fields and retention, and the DPIA enters the review calendar with triggers (model update, complaint trends, incident).

**Conclusion of the example.** The DPIA reshaped the design: AI became an assistive ranking tool, high-risk features were dropped, human review gained real authority, and candidate transparency and contestation were built in. These are the outcomes a DPIA exists to produce.

### 8. Governance and Metrics

| Practice | Description |
| --- | --- |
| **Policy and procedure** | A DPIA standard with screening questionnaire, templates, scales, approval thresholds, and escalation paths |
| **Gates** | DPIA screening at project initiation, completed assessment before build commitments, sign-off before go-live |
| **Registry** | A central register of DPIAs, status, owners, residual risk, and review dates |
| **Independence** | The DPO advises and monitors without a conflict of interest. Risk acceptance stays with accountable business owners. |
| **Vendor management** | Processor assistance clauses, security evidence, notice of material changes |
| **Training** | Role-based training for product, engineering, procurement, and HR |
| **Assurance** | Internal audit of DPIA quality, sampling for implemented measures, post-implementation reviews |

| Metric | Why it matters |
| --- | --- |
| % of new projects screened before design approval | Early-integration coverage |
| % of required DPIAs completed before go-live | Compliance with the "prior" requirement |
| Average time from screening to sign-off | Process efficiency |
| % of DPIA measures implemented on schedule | Whether outcomes translate into change |
| % of DPIAs reviewed within their review period | Living-document discipline |
| Number of design changes caused by DPIAs | Whether DPIAs influence design |
| Residual high-risk items awaiting SA consultation | Regulatory exposure |
| Privacy defects found in testing vs production | Effectiveness of PbD verification |

### 9. Digital Maturity and Sustainability Perspective

**Illustrative maturity scale** [Inference: synthesized for teaching, not a standardized model]

| Level | Description | Typical capabilities |
| --- | --- | --- |
| **1 Ad hoc** | Privacy handled late and inconsistently | DPIAs done retrospectively or not at all, defaults left to developers |
| **2 Managed** | Basic process exists | DPIA template, screening checklist, DPO review, records of processing |
| **3 Defined** | Integrated into delivery | Screening at project start, privacy requirements in backlogs, data catalog, standard measures catalogue |
| **4 Measured** | Evidence-driven | Metrics, automated guardrails in pipelines, privacy testing, DPIA registry linked to risk management |
| **5 Optimizing** | Continuously improving | Rolling DPIAs, PET adoption, feedback loops from incidents and user research, regulatory horizon scanning |

**Sustainability considerations**

- **Less data, lower footprint.** Minimization and automated retention reduce storage, replication, backup, and compute, which lowers energy use and cost. [Inference: the size of the saving depends on architecture and is hard to generalize.]
- **Lower incident impact.** Data that is not collected or has been deleted cannot be exposed, reducing harm to people and recovery effort for the organization.
- **Design-stage efficiency.** Fixing privacy issues during design avoids costly rework, abandoned launches, and regulatory interventions that waste engineering effort.
- **Responsible AI and analytics.** Curated, documented, minimal training data supports better quality, less bias, and fewer wasteful retraining cycles.
- **Durable trust.** Transparent, risk-assessed, rights-respecting products maintain user confidence and resilience as rules evolve, supporting long-term digital sustainability.
- **Skills and continuity.** Reusable templates, catalogs of vetted measures, and trained privacy champions reduce reliance on a few experts.

**Conclusion**

Privacy by Design and the Data Protection Impact Assessment are two halves of the same discipline. PbD sets the expectation that privacy is built in, through minimization, separation, protective defaults, and transparent, controllable processing, and Article 25 of the GDPR makes this a legal duty. The DPIA provides the structured method for identifying risks to people, choosing proportionate measures, deciding on residual risk, and proving that the decision was reasoned. Their value is realized only when the assessment starts early, involves the right people, changes the design, and is revisited as systems and risks evolve. Regulatory templates, EU-wide lists, and adjacent assessments such as the AI Act's fundamental rights assessment are changing the details, but the underlying logic of anticipating harm, designing against it, and demonstrating the result is stable. Legal requirements vary by jurisdiction and change over time, so confirm applicability with qualified counsel.

**Common Pitfalls**

- Completing the DPIA after the architecture is fixed, so it can only document risks and cannot change the design.
- Treating the DPIA as a form to file rather than a decision process, with no linkage to the backlog or tests.
- Assessing risk to the organization (fines, reputation) instead of risk to individuals.
- Relying on a single criterion check or a single country's list when processing spans several Member States.
- Using inflated "mitigations" that are not implemented, tested, or owned, then scoring residual risk as if they were.
- Failing to update the DPIA when models, data sources, vendors, or purposes change.
- Equating pseudonymisation with anonymisation and underestimating re-identification risk.
- Making defaults permissive (public profiles, tracking on, long retention) and relying on users to change them.
- Having the DPO author and approve the DPIA, which undermines independence and blurs accountability.
- Skipping consultation of affected people or their representatives without recording why.
- Ignoring prior consultation when high residual risk remains.

**Related Topics**

- Legitimate interests assessments and balancing-test methodology
- Data mapping, data catalogs, and records of processing activities
- Privacy threat modeling with LINDDUN and privacy design patterns
- Privacy-enhancing technologies: differential privacy, secure multi-party computation, federated learning, confidential computing
- Consent management and preference center design, dark patterns avoidance
- Retention schedules, automated deletion, and crypto-shredding
- Algorithmic impact assessments, bias testing, and the AI Act fundamental rights impact assessment
- Age-appropriate design and children's data protection
- Transfer impact assessments and international data transfer safeguards
- Data subject rights automation and DSAR workflows
- Article 28 processor agreements and vendor risk assessment
- ISO/IEC 29134, ISO 31700, ISO/IEC 27701, and NIST Privacy Framework implementation
- Privacy engineering metrics, assurance, and audit programs
- Regulatory horizon scanning for GDPR reform and national DPIA lists