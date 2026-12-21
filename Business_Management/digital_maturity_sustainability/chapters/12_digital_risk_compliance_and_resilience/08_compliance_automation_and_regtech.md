## Compliance Automation and RegTech


### Definitions and Scope

**Compliance automation** is the use of software, data pipelines, and codified rules to perform compliance activities with less manual effort: identifying obligations, mapping them to controls, testing control operation, collecting evidence, managing exceptions, and producing reports. **RegTech** (regulatory technology) is the wider market and discipline of technology that helps regulated organizations meet regulatory requirements efficiently. **SupTech** (supervisory technology) is the supervisor-side counterpart: technology that regulators use to collect, validate, and analyze data and to supervise.

| Term | Meaning |
| --- | --- |
| Compliance as code | Expressing requirements and checks as version-controlled, executable artifacts |
| Policy as code | Machine-evaluable rules that allow, deny, or flag changes and configurations |
| Continuous controls monitoring (CCM) | Automated, frequent or continuous testing of control operation, replacing periodic sampling |
| GRC platform | Governance, risk, and compliance system of record for risks, controls, issues, and attestations |
| Regulatory change management | Process to detect, assess, and implement changes to laws, rules, and standards |
| Unified control framework (UCF) | One control set mapped to many regulations and standards |
| Evidence automation | Automated collection, normalization, and storage of proof that controls operate |
| Rules as code | Representing legislation or regulatory logic in machine-readable, executable form |

**Why it matters**

- The number of overlapping regimes (operational resilience, cyber, privacy, AI, financial crime, sustainability reporting) is growing, and many now require continuous evidence, structured data submissions, and fast incident reporting.
- Point-in-time audits miss drift. Configurations, access rights, and vendor settings change daily.
- Manual evidence collection is slow, inconsistent, and expensive, and it consumes experts who could be analyzing risk.
- Regulators are moving to structured, machine-readable reporting, which rewards organizations with clean, traceable data.

**Key Points**

- Automation changes *how* compliance is performed and evidenced. It does not transfer accountability. Senior management and control owners remain responsible.
- The highest-value automation targets are controls with high frequency, objective pass/fail criteria, and available system data (identity, configuration, backups, logging, vulnerability, change).
- RegTech tools are themselves third-party and operational-resilience dependencies and need the same governance as any critical vendor.
- Regulatory dates and scope change often. Treat the regulatory facts below as a snapshot (early October 2026) and verify them against official sources.

### Core Concepts

#### From Obligation to Evidence

A compliance program is a chain of traceable elements:

1. **Obligation**: a requirement from law, regulation, standard, contract, or internal policy.
2. **Control objective and control**: what must be true and the mechanism that makes it true.
3. **Test**: a repeatable check that the control operates (design effectiveness and operating effectiveness).
4. **Evidence**: data proving the test and its result, with provenance and time.
5. **Finding and exception**: failure or accepted deviation, with owner, risk acceptance, and due date.
6. **Reporting and attestation**: summaries to management, auditors, customers, and regulators.

Control types determine where automation fits:

| Control type | Automation pattern | Example |
| --- | --- | --- |
| Preventive | Policy engines and pipeline gates block non-compliant changes | Deny deployment of unencrypted storage |
| Detective | Continuous monitoring and alerts | Detect users without multi-factor authentication |
| Corrective | Automated or semi-automated remediation | Revoke a stale access key, reapply a baseline |
| Directive and administrative | Workflow, attestation, training tracking | Annual policy acknowledgment |

#### Unified Control Framework

Many regulations ask for the same capability in different words. A UCF defines each control once, maps it to every relevant obligation, and runs a single test whose evidence supports all mappings.

- Mapping is many-to-many: one control (for example, "privileged access requires multi-factor authentication") satisfies provisions across several frameworks.
- Keep mappings versioned and reviewed, because a mapping is a judgment, not a fact. A control can partly satisfy a requirement.
- Define **authoritative sources** (the legal text or standard clause) and **interpretations** (internal guidance) separately.

#### Automation Spectrum

| Level | Description |
| --- | --- |
| 0. Manual | Spreadsheets, emails, screenshots |
| 1. Assisted | Templates, reminders, workflow ticketing |
| 2. Semi-automated | Scripts and connectors collect evidence; humans review results |
| 3. Automated | Tests run on schedule or event; exceptions routed automatically |
| 4. Continuous and preventive | Policy as code gates changes; auto-remediation within defined limits |
| 5. Adaptive | Risk-based test frequency, anomaly detection, and AI-assisted analysis with human governance |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 750 230" role="img" aria-label="Compliance automation value chain (svg_diagram)">
<text x="375" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Compliance automation value chain (svg_diagram)</text>
<rect x="20" y="50" width="125" height="70" rx="8" fill="#ece3f7" stroke="#6a40a8" stroke-width="1.5" />
<text x="82" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Obligations</text>
<text x="82" y="95" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">laws, standards,</text>
<text x="82" y="109" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">contracts</text>
<rect x="165" y="50" width="125" height="70" rx="8" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="227" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Control library</text>
<text x="227" y="95" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">unified, mapped</text>
<text x="227" y="109" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">to obligations</text>
<rect x="310" y="50" width="125" height="70" rx="8" fill="#e3f4ea" stroke="#2e7d4f" stroke-width="1.5" />
<text x="372" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Automated tests</text>
<text x="372" y="95" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">policy as code,</text>
<text x="372" y="109" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">monitoring</text>
<rect x="455" y="50" width="125" height="70" rx="8" fill="#fff4d6" stroke="#b58105" stroke-width="1.5" />
<text x="517" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Evidence store</text>
<text x="517" y="95" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">immutable,</text>
<text x="517" y="109" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">time-stamped</text>
<rect x="600" y="50" width="125" height="70" rx="8" fill="#fde4e1" stroke="#b3382c" stroke-width="1.5" />
<text x="662" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Reporting</text>
<text x="662" y="95" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">dashboards, audit,</text>
<text x="662" y="109" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">regulator filings</text>
<line x1="145" y1="85" x2="163" y2="85" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="290" y1="85" x2="308" y2="85" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="435" y1="85" x2="453" y2="85" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="580" y1="85" x2="598" y2="85" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<path d="M372,120 V160 H227 V122" fill="none" stroke="#b3382c" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr)" />
<text x="300" y="182" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Findings → remediation → retest; mappings updated when obligations change</text>
<text x="375" y="215" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Accountability stays with named control owners and senior management</text>
</svg>

### Reference Architecture

| Layer | Components | Notes |
| --- | --- | --- |
| Regulatory intelligence | Source monitoring, change alerts, obligation register | Combine official feeds with human legal review |
| Control and risk model | Control library, risk register, UCF mappings, exception register | System of record, versioned |
| Data acquisition | Connectors to cloud, identity, endpoint, network, HR, ticketing, code and CI/CD, SaaS, data catalog | Read-only, least-privilege, API-first |
| Policy and test engines | Policy as code, configuration scanners, query-based tests, CCM jobs | Tests are code reviewed and unit tested |
| Evidence layer | Normalized records, hashes, timestamps, links to controls and periods | Immutable storage and retention policy |
| Workflow | Findings, tasks, approvals, risk acceptance, remediation tracking, SLAs | Integrates with ticketing and chat |
| Reporting | Dashboards, audit portals, regulatory submissions, trust centers | Role-based access |
| Platform services | Identity, secrets, logging, encryption, backup, API gateway | The platform itself must be secured and resilient |

```mermaid
flowchart LR
    S1["Cloud, identity, endpoint, SaaS, HR, CI/CD sources"] --> C["Connectors and collectors"]
    C --> N["Normalise and enrich with asset and owner context"]
    N --> P["Policy and test engines"]
    P --> R{"Pass?"}
    R -- "Yes" --> E["Evidence store: hashed, time-stamped, linked to control"]
    R -- "No" --> F["Finding created with severity and owner"]
    F --> W["Workflow: remediate, accept risk, or auto-remediate"]
    W --> T["Retest"]
    T --> E
    E --> D["Dashboards, audit portal, regulatory reports"]
    CL["Control library and obligation mappings"] --> P
    CL --> D
```

### Policy as Code

Policy as code embeds compliance checks in the places where change happens.

| Pattern | Where it runs | Typical tools (open-source examples) |
| --- | --- | --- |
| Pre-commit and pull request checks | Developer workflow | Linters, secret scanners, Conftest |
| Infrastructure-as-code scanning | CI pipeline on Terraform, CloudFormation, Kubernetes manifests | Checkov, Trivy, OPA/Conftest |
| Kubernetes admission control | Cluster API server | Open Policy Agent Gatekeeper, Kyverno |
| Cloud guardrails | Organization or account level | Cloud provider service control policies, Azure Policy, organization policy constraints |
| Runtime configuration monitoring | Continuous scanning of deployed resources | Cloud-native config services, Cloud Custodian, Steampipe, Prowler |
| Host baseline assurance | Servers and endpoints | OpenSCAP, InSpec, CIS benchmark scanners |

Design principles: express the *intent* of a control once; give every rule an identifier linking to the control library; write unit tests for policies; support time-limited, approved exceptions rather than silent bypass; and version policies like application code.

**Example**: a Rego policy (Open Policy Agent) that evaluates a simplified inventory of storage resources against four controls. It uses `import rego.v1`, which requires a recent OPA release.

```rego
package compliance.storage

import rego.v1

allowed_regions := {"eu-west-1", "eu-central-1"}

deny contains msg if {
    some r in input.resources
    r.type == "storage_bucket"
    not r.encrypted
    msg := sprintf("%s: encryption at rest is required (control CRYPTO-01)", [r.name])
}

deny contains msg if {
    some r in input.resources
    r.type == "storage_bucket"
    r.public
    msg := sprintf("%s: public access is prohibited (control ACCESS-04)", [r.name])
}

deny contains msg if {
    some r in input.resources
    not r.region in allowed_regions
    msg := sprintf("%s: region %s outside approved residency list (control DATA-02)", [r.name, r.region])
}

deny contains msg if {
    some r in input.resources
    not r.tags.owner
    msg := sprintf("%s: missing mandatory 'owner' tag (control GOV-01)", [r.name])
}
```

Input (`input.json`):

```json
{
  "resources": [
    {"type": "storage_bucket", "name": "claims-archive", "encrypted": false,
     "public": false, "region": "eu-west-1", "tags": {"owner": "claims"}},
    {"type": "storage_bucket", "name": "marketing-assets", "encrypted": true,
     "public": true, "region": "us-east-1", "tags": {}}
  ]
}
```

Evaluate with: `opa eval -f pretty -d policy.rego -i input.json "data.compliance.storage.deny"`

**Output**

```json
[
  "claims-archive: encryption at rest is required (control CRYPTO-01)",
  "marketing-assets: missing mandatory 'owner' tag (control GOV-01)",
  "marketing-assets: public access is prohibited (control ACCESS-04)",
  "marketing-assets: region us-east-1 outside approved residency list (control DATA-02)"
]
```

OPA returns set members in sorted order, and syntax details can vary by OPA version. In a pipeline, a non-empty `deny` set fails the build and writes the findings, with control IDs, to the evidence store.

### Continuous Controls Monitoring and Posture Scoring

**Test design**

- Define the **population** (all in-scope assets or events), the **test logic**, the **frequency**, the **pass threshold**, and the **evidence** to retain.
- Prefer **full-population testing** over sampling where data allows. Automated tests can check every account, every server, or every change.
- Record **exceptions** with owner, justification, compensating control, and expiry. Expired exceptions must reopen automatically.
- Keep **evidence quality attributes**: completeness, accuracy, authenticity (source and integrity), timeliness, and traceability.

**Metrics**

For control $i$ with $passed_i$ successful tests out of $total_i$, weight $w_i$ (reflecting risk or criticality), the pass rate and the weighted posture score for a framework $f$ are:

$$p_i = \frac{passed_i}{total_i} \qquad S_f = \frac{\sum_{i \in f} w_i\,p_i}{\sum_{i \in f} w_i}$$

Automation coverage, evidence freshness, and a simple return-on-investment measure:

$$C_{auto} = \frac{N_{automated\ controls}}{N_{controls}} \qquad F = \frac{N_{fresh\ evidence}}{N_{evidence}} \qquad ROI = \frac{(H_{manual} - H_{auto})\,r - C_{tool}}{C_{tool}}$$

**Worked example**: reducing control-testing effort from 6,000 to 2,000 hours a year at a loaded rate of EUR 80 per hour saves EUR 320,000. With an annual tool cost of EUR 250,000, $ROI = (320{,}000 - 250{,}000)/250{,}000 = 0.28$, or 28%. Benefits such as faster audits, fewer findings, and reduced penalty exposure are additional but harder to quantify. [Inference: real savings depend on baseline process maturity and implementation quality.]

**Example**: computing framework posture scores from a unified control set. A weighted average can hide a single serious failure, so critical controls should also have hard gates.

```python
from collections import defaultdict

THRESHOLD = 0.95

controls = [
    {"id": "ACC-01",    "weight": 3, "passed": 98,  "total": 100, "frameworks": ["DORA", "NIS2", "ISO27001"]},
    {"id": "CRYPTO-01", "weight": 2, "passed": 150, "total": 150, "frameworks": ["DORA", "ISO27001", "GDPR"]},
    {"id": "BCK-01",    "weight": 3, "passed": 18,  "total": 20,  "frameworks": ["DORA", "NIS2", "ISO27001"]},
    {"id": "LOG-01",    "weight": 1, "passed": 47,  "total": 50,  "frameworks": ["NIS2", "ISO27001"]},
]

num, den = defaultdict(float), defaultdict(float)
for c in controls:
    c["p"] = c["passed"] / c["total"]
    for fw in c["frameworks"]:
        num[fw] += c["weight"] * c["p"]
        den[fw] += c["weight"]

print("Framework scores")
for fw in sorted(num):
    s = num[fw] / den[fw]
    print(f"  {fw:<9} {s:.3f}  {'OK' if s >= THRESHOLD else 'BELOW THRESHOLD'}")

print("Controls below threshold")
for c in sorted(controls, key=lambda c: c["p"]):
    if c["p"] < THRESHOLD:
        print(f"  {c['id']:<10} {c['p']:.3f}  ({c['total'] - c['passed']} failed of {c['total']})")
```

**Output**

```text
Framework scores
  DORA      0.955  OK
  GDPR      1.000  OK
  ISO27001  0.953  OK
  NIS2      0.940  BELOW THRESHOLD
Controls below threshold
  BCK-01     0.900  (2 failed of 20)
  LOG-01     0.940  (3 failed of 50)
```

The framework names are labels for mapped controls, not assessments of legal compliance. A score is an indicator that must be interpreted against what each regulation actually requires.

### Regulatory Change and Obligation Management

#### Process

1. **Horizon scanning**: monitor official gazettes, regulator publications, standards bodies, and consultation papers.
2. **Triage and applicability**: decide whether the change applies, based on entity type, activities, geographies, products, and size.
3. **Impact analysis**: identify affected policies, processes, systems, data, vendors, and controls.
4. **Obligation extraction**: break the text into discrete, testable obligations with citation and effective date.
5. **Control mapping and gap analysis**: reuse existing controls where possible; design new ones where not.
6. **Implementation tracking**: assign owners, milestones, and testing.
7. **Attestation and evidence**: show readiness before the effective date.

Natural language processing and large language models can accelerate scanning, summarization, and first-pass mapping, but legal interpretation and sign-off need qualified humans. Machine-readable legal sources help: EUR-Lex offers structured formats and the European Legislation Identifier (ELI) gives stable identifiers for legal acts.

**Example**: an obligation record in YAML (illustrative schema).

```yaml
obligation_id: OBL-CRA-014
source:
  instrument: "Regulation (EU) 2024/2847 (Cyber Resilience Act)"
  citation: "Art. 14"
  effective_date: 2026-09-11
summary: "Report actively exploited vulnerabilities and severe incidents via the single reporting platform"
applies_if:
  role: manufacturer
  product_type: product_with_digital_elements
  market: EU
owner: product-security
deadlines:
  early_warning_hours: 24
  notification_hours: 72
mapped_controls: [VULN-03, IR-07, REG-02]
status: implemented
last_reviewed: 2026-09-15
evidence_query: "evidence/reporting/cra_drills/*"
```

#### Dynamic Regulatory Calendar (selected items, as of early October 2026)

| Area | Status and implication for automation |
| --- | --- |
| EU Cyber Resilience Act | Manufacturers must report actively exploited vulnerabilities and severe incidents from 11 September 2026 through a single reporting platform. The full set of product obligations applies from 11 December 2027. Automate detection-to-report workflows and drills |
| EU AI Act | The Council and Parliament reached a provisional agreement on 7 May 2026 to delay high-risk AI obligations. The agreed dates are 2 December 2027 for stand-alone Annex III systems and 2 August 2028 for systems embedded in regulated products. The new dates only bind once the amending act is published in the Official Journal, so verify its adoption status |
| European Single Access Point (ESAP) | Collection authorities began feeding data into ESAP in July 2026, with public access expected from July 2027. Prepare machine-readable filings |
| EU AML framework | AMLA became operational on 1 July 2025, took over the European Banking Authority's AML mandates on 1 January 2026, and is preparing to directly supervise around 40 institutions from 2028. A provisional list of eligible entities was expected by the end of September 2026. |
| EU DORA critical provider oversight | The first list of critical ICT third-party providers was published on 18 November 2025. RegTech vendors that are material ICT providers must be covered by the register of information and contractual requirements |
| UK critical third parties | The Bank of England, PRA, and FCA began overseeing the first designated critical third parties on 13 July 2026. |
| US FedRAMP | See the OSCAL section: machine-readable package requirements have been published and revised, so verify current scope [cra reporting +8](https://digital-strategy.ec.europa.eu/en/policies/cra-reporting) |

### OSCAL and Machine-Readable Assurance

The **Open Security Controls Assessment Language (OSCAL)** is a NIST-developed set of standardized formats for security control information. It is available in XML, JSON, and YAML and turns compliance documentation from static files into automatable data. Its models cover control catalogs, profiles (baselines), mappings, component definitions, system security plans, assessment plans, assessment results, and plans of action and milestones. [platform28](https://www.platform28.com/blog/oscal-implementation-guide)

Benefits: structured data that can be version-controlled, validated, diffed, and reused across systems and frameworks; automated generation of plans and reports from system state; and machine-to-machine exchange between providers, assessors, and agencies.

Adoption in the US federal cloud authorization program (FedRAMP) has been pushed by policy, but facts shift:

- An OMB memo of July 2024 requires agencies to adopt OSCAL within two years for FedRAMP authorizations. [pivotpointsecurity](https://www.pivotpointsecurity.com/got-fedramp-oscal/)
- FedRAMP published RFC-0024 on 13 January 2026, setting deadlines for machine-readable packages, with 30 September 2027 as the date after which non-compliant services could lose certification. [elevateconsult](https://elevateconsult.com/?p=254007)
- FedRAMP's Consolidated Rules for 2026, launched on 25 June 2026, named OSCAL the primary machine-readable standard for Rev5. [knoxsystems](https://knoxsystems.com/resources/open-security-controls-assessment-language)
- One later analysis states that the comprehensive machine-readable requirement was narrowed to the Rev5 High baseline and that RFC-0024 never governed the separate FedRAMP 20x process. [Unverified: these sources are secondary and partly vendor-authored; confirm scope and dates with FedRAMP's official publications.] [elevateconsult](https://elevateconsult.com/insights/fedramp-automation-when-oscal-saves-time)

**Example**: a minimal OSCAL assessment-results fragment in JSON (illustrative; identifiers and version are placeholders, and validation against the current OSCAL schema is required).

```json
{
  "assessment-results": {
    "uuid": "3f9d3b1e-5a1c-4c8e-9d52-1a2b3c4d5e6f",
    "metadata": {
      "title": "Quarterly automated control assessment",
      "last-modified": "2026-10-01T09:00:00Z",
      "version": "1.0.0",
      "oscal-version": "1.1.2"
    },
    "import-ap": { "href": "#9b2f6c34-7d11-4f0a-8a55-0c1d2e3f4a5b" },
    "results": [
      {
        "uuid": "c1d2e3f4-a5b6-4c7d-8e9f-0a1b2c3d4e5f",
        "title": "Identity controls",
        "description": "Automated test results for account management.",
        "start": "2026-10-01T08:00:00Z",
        "reviewed-controls": {
          "control-selections": [ { "include-controls": [ { "control-id": "ac-2" } ] } ]
        },
        "findings": [
          {
            "uuid": "0e1f2a3b-4c5d-4e6f-8a7b-9c0d1e2f3a4b",
            "title": "Dormant accounts not disabled",
            "description": "3 of 214 accounts inactive for more than 90 days remain enabled.",
            "target": {
              "type": "objective-id",
              "target-id": "ac-2_obj",
              "status": { "state": "not-satisfied" }
            }
          }
        ]
      }
    ]
  }
}
```

### RegTech Solution Categories

| Category | Typical capabilities | Key data and technology |
| --- | --- | --- |
| Customer onboarding, KYC and KYB | Identity verification, document and liveness checks, beneficial-owner discovery, risk scoring, ongoing due diligence | Registries, identity wallets and credentials, entity resolution, device and biometric signals |
| AML and sanctions | Transaction monitoring, name screening, alert triage, case management, suspicious-activity reporting | Rules plus machine learning, network analytics, watchlists |
| Regulatory reporting | Data lineage, mapping to templates, validation, submission, reconciliation | XBRL and xBRL-CSV, ISO 20022, LEI, taxonomy rules |
| GRC and CCM | Risk and control libraries, tests, issues, attestations, audit management | Connectors, workflow engines, evidence stores |
| Cyber and IT compliance | Cloud posture management, vulnerability management, evidence collection for certifications | Configuration APIs, scanners, SBOM and vulnerability feeds |
| Privacy compliance | Data discovery, records of processing, consent, data subject requests, retention enforcement | Classification engines, data catalogs |
| Third-party risk | Due diligence, monitoring, registers of arrangements, concentration analytics | Risk signals, contract data, dependency graphs |
| Conduct and communications surveillance | Monitoring of e-communications and voice for misconduct | Speech-to-text, natural language processing |
| Regulatory intelligence | Change feeds, obligation extraction, impact tracking | NLP, knowledge graphs |
| ESG and sustainability reporting | Data collection, calculations, digital tagging, audit trail | Carbon accounting, ERP, iXBRL |
| AI governance | Model inventory, risk classification, evaluation, documentation | Model registries, evaluation suites |
| Tax and e-invoicing | Real-time transaction reporting and validation | Structured invoice formats, government platforms |
| SupTech | Automated data collection, anomaly detection, analytics for supervisors | APIs, data warehouses, machine learning |

### Regulatory Reporting Automation

Reliable reporting depends on data quality and lineage before it depends on submission tooling.

**Pipeline**: source systems → curated golden data layer (with lineage) → transformation to regulatory data model → validation against taxonomy and business rules → submission via the required channel → acknowledgment and error handling → reconciliation and archive.

**Principles**: the Basel Committee's risk data aggregation principles (BCBS 239) stress accuracy, completeness, timeliness, adaptability, and strong data governance, and they apply well beyond banks as design guidance. Open lineage metadata standards (for example OpenLineage) help to trace data from source to filing.

**Digital reporting formats**: The ESAP technical rules require machine-readable formats such as XML, Inline XBRL, XBRL-CSV, and XHTML, and reports must include metadata such as the Legal Entity Identifier (LEI), entity size, and sector. They also require a free public API and that errors trigger a response within 60 minutes. In financial supervision, templates for the DORA register of information are submitted in xBRL-CSV according to the data point model published by the European Supervisory Authorities [verify current templates]. [xbrl](https://www.xbrl.org/?p=17417)[xbrl](https://www.xbrl.org/?p=17417)

**Example**: validating and generating an LEI check digit (ISO 17442, using the ISO 7064 MOD 97-10 algorithm), a typical pre-submission validation rule. The identifier below is synthetic.

```python
import re

def _to_number(s: str) -> int:
    # digits stay as-is; A=10 ... Z=35, then concatenate as decimal text
    return int("".join(str(int(ch, 36)) for ch in s))

def lei_check_digits(prefix18: str) -> str:
    n = _to_number(prefix18.upper() + "00")
    return f"{98 - (n % 97):02d}"

def is_valid_lei(lei: str) -> bool:
    if not re.fullmatch(r"[0-9A-Z]{18}[0-9]{2}", lei):
        return False
    return _to_number(lei) % 97 == 1

prefix = "529900123456789012"
lei = prefix + lei_check_digits(prefix)
tests = {
    "generated": lei,
    "one digit changed": lei[:17] + "3" + lei[18:],
    "too short": lei[:19],
    "letter in check": lei[:18] + "4A",
}
for label, value in tests.items():
    print(f"{label:<18} {value:<22} valid={is_valid_lei(value)}")
```

**Output**

```text
generated          52990012345678901245   valid=True
one digit changed  52990012345678901345   valid=False
too short          5299001234567890124    valid=False
letter in check    5299001234567890124A   valid=False
```

Validation of identifiers is only one layer. A full engine also validates taxonomy rules, cross-field consistency, reconciliations with ledgers, and period-over-period reasonableness before filing.

### Financial Crime and Identity Automation

- **Entity resolution** links records across customers, counterparties, beneficial owners, and watchlists despite spelling, transliteration, and date variations.
- **Risk-based monitoring** combines static rules (typologies) with statistical or machine-learning models and network analysis.
- **Alert triage** uses models to prioritize or suppress alerts, with documented validation and sampling of suppressed alerts.
- **Case management** captures investigations, decisions, rationale, and regulatory filings with full audit trail.
- **Data sharing and central databases**: The EU AML authority regulation provides for requirements on information to be supplied to a central AML/CFT database maintained by AMLA. Design data models so the same facts serve internal monitoring and supervisory submissions. [hoganlovells](https://digital-client-solutions.hoganlovells.com/resources/amla/tracker)

**Worked example (alert triage)**: a system produces 10,000 alerts a month and 200 are true positives (2% precision). A triage model sends 3,000 alerts for review and captures 190 of the 200. Then recall is $190/200 = 0.95$ and precision rises to $190/3{,}000 \approx 6.3\%$, with 70% fewer alerts to review. The 10 missed cases must be examined through below-the-line testing to confirm the model's risk is acceptable:

$$Precision = \frac{TP}{TP + FP} \qquad Recall = \frac{TP}{TP + FN}$$

### Privacy and Data Protection Automation

| Capability | Automation approach | Compliance anchor (examples) |
| --- | --- | --- |
| Data discovery and classification | Scanners and catalogs tag personal and sensitive data | Records of processing, minimization |
| Records of processing | Generated from system inventory and data flows | GDPR Art. 30 |
| Data subject requests | Intake, identity verification, search across systems, redaction, response tracking | One-month response period (GDPR Art. 12(3)) |
| Consent and preferences | Central consent store, propagation to downstream systems | Valid consent requirements |
| Retention and deletion | Policy-driven retention schedules, deletion jobs, proofs | Storage limitation |
| Impact assessments | Triggered workflows when new processing is registered | GDPR Art. 35 |
| Breach management | Detection integration, severity scoring, notification clocks | 72-hour supervisory authority notification (GDPR Art. 33) |

### Security and Cloud Compliance Automation

| Control area | Automated test or action | Evidence |
| --- | --- | --- |
| Identity and access | Multi-factor authentication coverage, dormant account detection, privileged role review, joiner-mover-leaver reconciliation | Identity provider exports, review records |
| Configuration baselines | Benchmark scans, drift detection, guardrails | Scan reports, policy decisions |
| Encryption and keys | Storage and transit encryption checks, key rotation status | Configuration snapshots |
| Vulnerability management | Scan coverage, patch SLA compliance, exploitable vulnerabilities in the SBOM | Scanner results, ticket history |
| Change management | Approvals, tests, and deployment records linked to commits and tickets | CI/CD logs |
| Logging and monitoring | Log source coverage, retention, alert testing | SIEM health reports |
| Backup and recovery | Backup success, immutability, restore test results | Job logs, test reports |
| Third-party risk | Contract clause checks, attestation expiry, concentration metrics | Register data |
| Segregation of duties | Detect conflicting role combinations | Access matrices |

Evidence should be generated from systems of record via APIs and signed or hashed at collection time. Screenshots are weak evidence unless they carry provenance.

### Sustainability Reporting Automation

- Collect activity data (energy, fuel, travel, procurement, waste, workforce) from ERP, meters, supplier portals, and HR systems; apply emission factors with version control; keep calculation lineage.
- Apply digital tagging of sustainability statements in Inline XBRL according to the relevant taxonomy so that disclosures can flow into structured platforms such as ESAP.
- Maintain an audit trail from reported number back to source records to support assurance.
- Scope and timelines of EU sustainability reporting and due-diligence rules have been subject to simplification proposals and changes, so confirm which entities and years apply [verify].
- The compliance platform's own footprint (compute, storage retention, duplicate data copies) is a minor but real sustainability consideration; retain evidence only as long as necessary and use efficient storage tiers. [Inference]

### AI and Generative AI in Compliance

**Use cases**: anomaly detection and transaction monitoring; alert triage; entity resolution; document classification and extraction; regulatory change summarization; policy drafting and gap comparison; control-to-requirement mapping suggestions; security questionnaire completion; evidence summarization for audit; communications surveillance.

| Risk | Mitigation |
| --- | --- |
| Incorrect or fabricated outputs from generative models | Ground outputs in retrieved source text with citations; require human review of anything relied upon; evaluate against labeled test sets |
| Opacity and weak explainability | Use interpretable models where decisions affect individuals; record features, versions, and reason codes |
| Bias and unfair outcomes | Test across groups; monitor drift; apply governance for models influencing customers |
| Data protection | Minimize and mask personal data in prompts and training; control data residency and vendor retention; follow GDPR rules on automated decisions |
| Model risk | Maintain model inventory, validation, performance monitoring, and change control in line with model risk guidance |
| Vendor and concentration risk | Apply third-party due diligence; avoid single-model dependency for critical decisions |
| Regulatory classification | Assess whether the use case falls under high-risk categories such as certain creditworthiness uses; track the AI Act timeline noted above |
| Security | Guard against prompt injection, data exfiltration, and tool misuse in agentic workflows; restrict tool permissions |

Keep a human-in-the-loop for decisions with legal or customer impact, log prompts, retrieved sources, outputs, and reviewer actions, and treat prompts and configurations as controlled artifacts.

### SupTech and the Regulator's View

Supervisors increasingly require granular, structured, API-delivered data and use analytics to target supervision.

- Digital reporting platforms (for example ESAP) and structured registers (for example DORA registers of ICT arrangements) shift supervision toward continuous, data-based oversight.
- Machine-readable rules and "report once, use many" principles reduce duplication but make data quality visible.
- [Inference] Organizations with strong data lineage and automated reconciliation will find supervisory data requests and thematic reviews easier to meet than those relying on manual compilation.
- Supervisors increasingly test not only controls but also the reliability of the data and tools used to evidence them.

### Implementation Approach

#### Phased Roadmap

| Phase | Focus | Outputs |
| --- | --- | --- |
| 1. Foundation (0–3 months) | Obligation inventory and prioritization; asset and system inventory; control library baseline; ownership model | Obligation register, control catalog, data-source map |
| 2. Core automation (3–9 months) | Connectors and tests for identity, configuration, vulnerability, change, backup, and logging; evidence store; findings workflow | Automated tests with evidence; dashboards |
| 3. Integration (9–18 months) | Regulator-specific reporting, privacy and third-party workflows, UCF mappings to all major regimes, audit portal | Reusable evidence across audits |
| 4. Optimization (18+ months) | Policy-as-code gates, auto-remediation within limits, risk-based test frequency, AI-assisted analytics | Preventive and adaptive controls |

```mermaid
flowchart TD
    A["Automated test fails"] --> B["Create finding with control ID, severity and asset owner"]
    B --> C{"Auto-remediation approved for this control?"}
    C -- "Yes" --> D["Apply remediation and log action"]
    C -- "No" --> E["Assign to owner with SLA"]
    D --> F["Retest"]
    E --> G{"Fix, or risk acceptance with expiry?"}
    G -- "Fix" --> F
    G -- "Accept" --> H["Record approval, compensating control and expiry date"]
    F --> I{"Pass?"}
    I -- "Yes" --> J["Close finding and store evidence"]
    I -- "No" --> B
    E --> K{"SLA breached?"}
    K -- "Yes" --> L["Escalate to management and report in governance forum"]
    H --> M["Reopen automatically at expiry"]
```

#### Build versus Buy

| Factor | Build | Buy or subscribe |
| --- | --- | --- |
| Fit with unique systems | Strong | May need custom connectors |
| Speed to value | Slower | Faster |
| Control over data and logic | High | Depends on contract and architecture |
| Ongoing maintenance | Internal burden | Vendor roadmap, but with dependency |
| Regulatory content and updates | Self-maintained | Often included, with variable quality |
| Cost profile | Engineering-heavy | Subscription and integration |

A common hybrid uses open standards and policy-as-code in-house for technical controls, with commercial platforms for workflow, content, and reporting.

#### Vendor Selection Criteria

- Coverage of required regimes and update cadence, with transparent mapping logic.
- Open standards and exportability (APIs, OSCAL, open data formats), with no lock-in of evidence.
- Evidence integrity features: hashing, immutability, audit trails, and time-stamping.
- Security posture: certifications, tenant isolation, secret handling, and least-privilege connectors.
- Data residency, sub-processors, retention, and deletion terms.
- Third-party and ICT regulatory fit: contractual provisions on audit, incident reporting, subcontracting, and exit. Financial firms remain responsible for transparency over dependencies and for managing third-party risks even where providers are subject to direct oversight. [paytechlaw](https://paytechlaw.com/en/esas-publish-list-of-critical-ict-third%E2%80%91party-providers/)
- Resilience: availability commitments, recovery capabilities, and concentration risk of the RegTech itself.
- Transparency of AI features: models used, training data handling, evaluation evidence, and human oversight options.

### Governance, Risk, and Limits of Automation

| Risk | Description | Control |
| --- | --- | --- |
| False assurance | Dashboards show green because scope is incomplete or tests are weak | Test the tests; reconcile populations to inventories; independent validation |
| Coverage gaps | Shadow IT and unmanaged assets are invisible to connectors | Asset discovery, onboarding gates, exception reporting |
| Privileged connector risk | Compliance connectors often hold broad read access and become high-value targets | Least privilege, short-lived credentials, network isolation, monitoring |
| Tool and vendor dependency | Outage or failure of the platform stops evidence flow | Resilience design, exit plan, offline evidence copies |
| Data quality errors | Wrong mapping or stale data produces wrong results | Data quality checks, lineage, change control |
| Evidence tampering | Altered evidence undermines credibility | Immutable storage, hashing, access logging |
| Over-automation | Auto-remediation breaks production | Scope limits, approvals, canary actions, kill switch |
| Compliance theater | Focus on passing automated checks rather than reducing risk | Risk-based design, qualitative reviews, scenario testing |
| Responsibility confusion | Assumption that the tool or vendor is accountable | Named control owners and management attestation |
| Regulatory acceptance | Supervisors may challenge methods | Early engagement, documentation of methodology and validation |

Keep **segregation of duties**: owners of a control should not alone control the automated test of that control, and changes to tests and policies need review.

### Metrics and Maturity

| KPI | Purpose |
| --- | --- |
| Automation coverage $C_{auto}$ by control tier | Progress of automation |
| Percentage of controls with evidence fresher than the policy window | Evidence currency |
| Mean time to detect and to remediate findings | Responsiveness |
| Exception count and age | Risk acceptance hygiene |
| Audit preparation effort (hours) and number of audit findings | Efficiency and quality |
| Regulatory deadline readiness (obligations with approved implementation plans) | Change management health |
| False positive and negative rates of monitoring models | Model quality |
| Cost per control tested | Efficiency |

| Level | Characteristics |
| --- | --- |
| 1. Ad hoc | Manual evidence, per-framework spreadsheets, audit scrambles |
| 2. Defined | Central control library, templates, periodic testing, partial mappings |
| 3. Managed | UCF, scheduled automated tests for key controls, evidence repository, workflow |
| 4. Measured | Continuous monitoring, quantified posture, policy-as-code gates, integrated regulatory change process |
| 5. Optimized | Risk-adaptive testing, machine-readable exchange with regulators and customers, validated AI assistance, continuous improvement |

### Common Pitfalls

- Buying a platform before defining controls, owners, and data sources; automation amplifies unclear processes.
- Mapping controls to frameworks once and never maintaining the mappings as laws change.
- Measuring the number of automated checks instead of risk reduction and audit outcomes.
- Collecting evidence by screenshot or manual export that cannot be validated or reproduced.
- Treating generative AI summaries of regulation as authoritative without legal review.
- Granting connectors excessive permissions, or failing to monitor them.
- Ignoring the compliance platform's own resilience, security, and exit requirements.
- Failing to capture business-process and human controls that cannot be automated (decisions, culture, training effectiveness).
- Relying on dated regulatory timelines; delays, omnibus changes, and revised guidance can change obligations quickly.

**Key Points**

- Build a traceable chain from obligation to control, test, evidence, and report, and keep it in structured, versioned form.
- Use a unified control framework so one test and one body of evidence can serve many regimes.
- Apply policy as code to prevent non-compliance at change time, and continuous controls monitoring to detect drift.
- Machine-readable standards (OSCAL, XBRL and its variants, LEI, structured registers) are becoming the interface between organizations, assessors, and regulators.
- AI can speed up analysis, triage, and drafting, but needs validation, explainability, and human accountability.
- RegTech increases the importance of data quality, lineage, and platform resilience, and it does not remove management accountability.

**Next Steps**

- Inventory obligations for the next 24 months and rank them by deadline and effort.
- Select 10 to 20 high-frequency technical controls and automate their tests and evidence.
- Define the evidence integrity standard and retention schedule.
- Establish governance for AI-assisted compliance use cases, including validation and logging.

**Related Topics**

- NIST OSCAL models and tooling
- Open Policy Agent, Kyverno, and Terraform policy testing
- Unified control frameworks and control mapping methodology
- Digital regulatory reporting: XBRL, xBRL-CSV, Inline XBRL, and ESAP
- DORA register of information and ICT third-party risk reporting
- AML technology: transaction monitoring, entity resolution, and AMLA data requirements
- Privacy engineering: data discovery, DSAR automation, and consent management
- Model risk management and AI governance for compliance models
- Supervisory technology (SupTech) and regulator data strategies
- Evidence integrity: hashing, time-stamping, and tamper-evident logging