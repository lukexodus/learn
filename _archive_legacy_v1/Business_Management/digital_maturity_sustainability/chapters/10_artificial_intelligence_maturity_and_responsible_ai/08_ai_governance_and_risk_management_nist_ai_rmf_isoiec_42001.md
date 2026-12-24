## AI Governance and Risk Management (NIST AI RMF, ISO/IEC 42001)


### Overview

**AI governance** is the set of policies, roles, processes, and controls that direct how an organization develops, acquires, deploys, and retires AI systems. **AI risk management** is the discipline of identifying, assessing, treating, and monitoring the risks those systems create for the organization, individuals, communities, and the environment.

Two widely referenced instruments structure this work:

- **NIST AI Risk Management Framework (AI RMF 1.0)**: a voluntary, use-case-agnostic framework published by the U.S. National Institute of Standards and Technology (January 2023). It organizes risk work into four functions: **GOVERN, MAP, MEASURE, MANAGE**.
- **ISO/IEC 42001:2023**: an international, certifiable **AI management system (AIMS)** standard. It follows the ISO harmonized management-system structure (Plan-Do-Check-Act) and includes a catalog of AI-specific controls (Annex A).

In the context of Digital Maturity & Sustainability, governance converts AI from a set of isolated experiments into an accountable, auditable, and repeatable capability. Without it, organizations accumulate unmanaged models, undocumented data dependencies, and unquantified harm, all of which erode trust and long-term viability.

**Key Points**

- NIST AI RMF is a **risk-management framework** (guidance, not certifiable); ISO/IEC 42001 is a **management-system standard** (requirements, certifiable by accredited bodies).
- They are complementary: the NIST AI RMF supplies a rich vocabulary and outcome-oriented practices for risk work, while ISO/IEC 42001 supplies the organizational scaffolding (policy, roles, audit, continual improvement) that makes those practices durable.
- Neither framework is a law. Legal obligations (for example, the EU AI Act, data-protection law, sector regulation) apply independently, and applicability depends on jurisdiction and use case.
- Accountability stays with the deploying organization, even when models, data, or platforms are sourced from third parties.
- Risk is contextual: the same model can be low-risk in one use and high-risk in another.

---

### Foundational Concepts

#### Risk

NIST AI RMF describes risk as a composite of the probability of an event and the magnitude of its consequences. A simple quantitative framing is:

$$\text{Risk} = \text{Likelihood} \times \text{Impact}$$

In practice, organizations often use ordinal scales (for example, 1 to 5) and treat the product as a prioritization aid rather than a precise measurement.

#### Characteristics of Trustworthy AI (NIST AI RMF)

| Characteristic | Meaning |
| --- | --- |
| Valid and reliable | The system performs as intended and consistently, with measured accuracy and robustness |
| Safe | The system does not endanger human life, health, property, or the environment under defined conditions |
| Secure and resilient | The system withstands attacks and unexpected conditions, and can recover |
| Accountable and transparent | Information about the system and its outputs is available; responsibility is assignable |
| Explainable and interpretable | Mechanisms and outputs can be understood at a level suited to the audience |
| Privacy-enhanced | Human autonomy, identity, and data are protected |
| Fair, with harmful bias managed | Harmful bias and discrimination are identified and mitigated |

In the AI RMF, *valid and reliable* is the foundation, and *accountable and transparent* cuts across all the others.

#### AI Actors and Lifecycle

AI risk is managed across the whole lifecycle: plan and design, collect and process data, build and use the model, verify and validate, deploy, operate and monitor, and use or impact assessment through to retirement. Different **AI actors** (developers, deployers, operators, domain experts, affected communities, evaluators, regulators) hold different responsibilities at different stages.

---

### NIST AI Risk Management Framework

#### Structure

The framework has two parts: **Part 1** frames risk and trustworthiness; **Part 2** is the **Core**, made of four functions divided into categories and subcategories (19 categories and 72 subcategories in AI RMF 1.0). Supporting resources include the **AI RMF Playbook**, **Profiles**, and **crosswalks** to other standards.

```mermaid
flowchart TD
    G[GOVERN: culture, policies, accountability, oversight]
    G --> M1[MAP: establish context and identify risks]
    G --> M2[MEASURE: analyze, assess, track risks]
    G --> M3[MANAGE: prioritize, respond, treat risks]
    M1 --> M2
    M2 --> M3
    M3 --> M1
```

GOVERN is cross-cutting and informs the other three. MAP, MEASURE, and MANAGE are iterative and can be revisited as context changes.

#### The Four Functions

| Function | Purpose | Categories (AI RMF 1.0) |
| --- | --- | --- |
| **GOVERN** | Cultivate a risk-aware culture and the structures that enable risk management | Policies and processes; accountability structures; workforce diversity and competency; organizational culture; engagement with AI actors and stakeholders; third-party and supply-chain risk |
| **MAP** | Establish context so risks can be framed and identified | Context established and understood; system categorization; capabilities, goals, and costs/benefits; risks and benefits mapped for all components including third-party; impacts on individuals, groups, and society characterized |
| **MEASURE** | Employ quantitative, qualitative, or mixed methods to analyze and monitor risk | Appropriate methods and metrics identified; systems evaluated for trustworthy characteristics; mechanisms for tracking risks over time; feedback on measurement efficacy gathered |
| **MANAGE** | Allocate resources to mapped and measured risks and act on them | Risks prioritized and responded to; strategies to maximize benefit and minimize harm planned; third-party risks managed; response, recovery, and communication plans documented |

#### GOVERN in Practice

- Define an **AI policy** and risk tolerance statements approved by leadership.
- Assign clear roles (system owner, risk owner, reviewer, escalation authority).
- Establish competency expectations and training for people who build or use AI.
- Include legal, privacy, security, domain, and affected-stakeholder perspectives.
- Maintain an **AI inventory** and **third-party AI** due-diligence processes.
- Define decommissioning criteria for systems that exceed risk tolerance.

#### MAP in Practice

- Document intended purpose, users, deployment context, and foreseeable misuse.
- Categorize the system by task and risk tier.
- Identify who could be affected, including indirectly, and how.
- List assumptions, data provenance, and known limitations.
- Document benefits alongside risks, because decisions weigh both.

#### MEASURE in Practice

- Select metrics for each trustworthiness characteristic (for example, accuracy by subgroup, calibration, robustness under perturbation, privacy leakage tests, security testing, explainability evaluations).
- Run pre-deployment evaluation and independent review where warranted.
- Define baselines and thresholds, then track them in production (drift, incidents, user feedback).
- Document measurement limitations; metrics are proxies and may not capture real-world harm.

#### MANAGE in Practice

- Prioritize risks using impact, likelihood, and available resources.
- Choose a response: **mitigate, transfer, avoid, or accept** (within tolerance).
- Maintain incident response, rollback, and communication plans.
- Monitor post-deployment and re-enter MAP/MEASURE when conditions change.

#### Profiles and the Generative AI Profile

A **Profile** tailors the Core to a use case, sector, or organization by selecting and prioritizing outcomes. NIST has published a **Generative AI Profile (NIST AI 600-1, July 2024)** that identifies risks that are novel or amplified by generative AI (such as confabulation, information integrity, data privacy, intellectual property, harmful content, and value-chain integration) and maps suggested actions to the Core. Current versions and companion materials should be confirmed on the NIST website, since the program continues to publish updates. [Unverified for post-2024 revisions]

---

### ISO/IEC 42001:2023

#### Purpose and Nature

ISO/IEC 42001 specifies requirements for establishing, implementing, maintaining, and continually improving an **AI Management System (AIMS)** within an organization that provides or uses AI-based products or services. It is process-oriented and technology-neutral, and organizations can be audited and certified against it by accredited certification bodies.

#### Management-System Clauses (4 to 10)

| Clause | Theme | Typical Outputs |
| --- | --- | --- |
| 4 Context of the organization | Understand internal and external issues, interested parties, scope of the AIMS | Scope statement, stakeholder register, role of the organization (provider, developer, user) |
| 5 Leadership | Commitment, AI policy, roles and responsibilities | Approved AI policy, assigned authorities |
| 6 Planning | Risk and opportunity actions, AI risk assessment, AI risk treatment, **AI system impact assessment**, objectives | Risk assessment methodology, risk treatment plan, Statement of Applicability, impact assessment procedure |
| 7 Support | Resources, competence, awareness, communication, documented information | Training records, document control |
| 8 Operation | Operational planning and control, executing risk assessment/treatment and impact assessment | Lifecycle procedures, operational controls |
| 9 Performance evaluation | Monitoring, measurement, internal audit, management review | Audit reports, KPIs, management review minutes |
| 10 Improvement | Continual improvement, nonconformity and corrective action | Corrective action log |

#### Annex A: Reference Controls

Annex A contains a catalog of AI-specific controls organized into control objectives. As published, it comprises **9 control objectives and 38 controls**. Organizations select the controls they need based on their risk treatment and document the selection and justification in a **Statement of Applicability (SoA)**.

| Annex A Area | Focus |
| --- | --- |
| A.2 Policies related to AI | AI policy, alignment with other policies, policy review |
| A.3 Internal organization | Roles and responsibilities, reporting of concerns |
| A.4 Resources for AI systems | Documentation of data, tooling, system and computing resources, human resources |
| A.5 Assessing impacts of AI systems | Impact assessment process and documentation, impacts on individuals, groups, and society |
| A.6 AI system life cycle | Responsible development objectives, design and development, verification and validation, deployment, operation and monitoring, technical documentation, event logs |
| A.7 Data for AI systems | Data management, acquisition, quality, provenance, preparation |
| A.8 Information for interested parties | System documentation and information for users, external reporting, incident communication |
| A.9 Use of AI systems | Processes for responsible use, objectives for use, intended use |
| A.10 Third-party and customer relationships | Allocation of responsibilities, suppliers, customers |

Annex B provides **implementation guidance** for the controls. Annex C lists potential AI-related organizational objectives and risk sources, and Annex D discusses use of the AIMS across domains and sectors. Control counts and numbering follow the 2023 edition and may change in later revisions or amendments.

#### Related ISO/IEC Standards

| Standard | Relevance |
| --- | --- |
| ISO/IEC 23894:2023 | Guidance on AI risk management, adapting the ISO 31000 process to AI |
| ISO/IEC 42005 | Guidance on AI system impact assessment [Unverified: confirm publication status and edition] |
| ISO/IEC 42006 | Requirements for bodies that audit and certify AI management systems [Unverified: confirm publication status and edition] |
| ISO/IEC 27001 / 27701 | Information security and privacy management systems, often integrated with the AIMS |
| ISO 31000 | General risk management principles and process |
| ISO/IEC 22989 | AI concepts and terminology |

```mermaid
flowchart LR
    A[Plan: context, scope, policy, risk and impact assessment, objectives] --> B[Do: implement controls, operate lifecycle processes]
    B --> C[Check: monitor, measure, internal audit, management review]
    C --> D[Act: corrective action, continual improvement]
    D --> A
```

---

### Comparing and Combining the Two

| Dimension | NIST AI RMF | ISO/IEC 42001 |
| --- | --- | --- |
| Nature | Voluntary risk-management framework | Management-system standard with requirements |
| Certifiable | No | Yes, by accredited certification bodies |
| Structure | Four functions (GOVERN, MAP, MEASURE, MANAGE), categories and subcategories | Clauses 4 to 10, Annex A controls, Annex B guidance |
| Emphasis | Trustworthiness characteristics, contextual risk, socio-technical impact | Organizational governance, documented processes, audit, continual improvement |
| Granularity | Outcome-based, flexible, Playbook suggests actions | Prescriptive on system elements, flexible on how controls are implemented |
| Origin and reach | U.S. government, widely used internationally | International consensus standard |
| Typical use | Designing risk practices, assessing maturity gaps, common vocabulary | Building an auditable program, demonstrating assurance to customers and regulators |

#### Indicative Crosswalk

| NIST AI RMF | ISO/IEC 42001 Elements (indicative) |
| --- | --- |
| GOVERN: policies, accountability | Clause 5 Leadership; Annex A.2, A.3 |
| GOVERN: workforce and culture | Clause 7 Support (competence, awareness) |
| GOVERN: third-party risk | Annex A.10; supplier controls |
| MAP: context and categorization | Clause 4 Context; Clause 6 planning; Annex A.9 |
| MAP: impacts on people and society | Clause 6 and 8 AI system impact assessment; Annex A.5 |
| MEASURE: testing, evaluation, monitoring | Annex A.6 verification, validation, monitoring; Clause 9 |
| MANAGE: risk treatment, response | Clause 6 and 8 risk treatment; Clause 10; Annex A.6, A.8 |

This mapping is a simplified, indicative alignment. Official crosswalk documents should be consulted for authoritative mappings, and the correspondence is many-to-many rather than one-to-one.

**Key Points**

- A common pattern: use **ISO/IEC 42001** as the program chassis (policy, roles, audit, improvement) and the **NIST AI RMF** as the working method for risk identification, measurement, and treatment inside that chassis.
- Both align with an organization's existing enterprise risk, information security, and privacy programs; integrate rather than duplicate.

---

### Regulatory Context

Frameworks and standards are not substitutes for legal compliance, but they can support it.

| Instrument | Relationship |
| --- | --- |
| EU AI Act | Risk-based regulation with obligations for providers and deployers of high-risk systems and rules for general-purpose models. Application dates are phased and subject to amendment proposals; confirm current timelines before planning. Harmonized standards under the Act are still developing, and ISO/IEC 42001 is not itself a presumption of conformity. [Unverified: check current status] |
| Data-protection laws (for example, GDPR, Philippines Data Privacy Act of 2012) | Apply to personal data used in AI regardless of framework adoption |
| Sector regulation | Financial, health, employment, and public-sector rules may impose additional requirements |
| Government and procurement policy | Public bodies increasingly reference NIST AI RMF or ISO/IEC 42001 in guidance or contract terms |

Legal review is recommended, because obligations vary by jurisdiction, role (provider vs. deployer), and use case.

---

### AI Risk Taxonomy

| Risk Category | Examples |
| --- | --- |
| Performance and reliability | Inaccurate outputs, drift, poor generalization, hallucination/confabulation |
| Fairness and discrimination | Disparate error rates across groups, proxy variables, biased training data |
| Privacy and data protection | Training-data leakage, re-identification, unlawful processing |
| Security | Adversarial examples, data poisoning, prompt injection, model extraction, supply-chain compromise |
| Safety and harm | Physical, psychological, or financial harm from incorrect or unsafe outputs |
| Transparency and accountability | Opaque decisions, missing records, unclear ownership |
| Legal and compliance | Regulatory breach, intellectual property disputes, contractual liability |
| Operational and third-party | Vendor failure, lock-in, undocumented dependencies, shadow AI |
| Societal and environmental | Misinformation, labor effects, energy and water consumption of training and inference |
| Strategic and reputational | Loss of trust, stakeholder backlash, value not realized |

---

### Risk Management Process

```mermaid
flowchart TD
    A[Establish context and scope] --> B[Identify risks and impacts]
    B --> C[Analyze: likelihood and impact]
    C --> D[Evaluate against risk tolerance]
    D --> E{Within tolerance?}
    E -- Yes --> F[Accept and monitor]
    E -- No --> G[Treat: mitigate, transfer, avoid]
    G --> H[Implement controls]
    H --> I[Residual risk review]
    I --> D
    F --> J[Monitor, review, communicate]
    J --> B
```

#### Risk Tiering

Tiering routes each use case to a proportionate level of control.

| Tier | Example | Minimum Controls |
| --- | --- | --- |
| Low | Internal drafting assistant with no personal data | Registration in inventory, acceptable-use policy, basic logging |
| Medium | Document classification affecting internal workflows | Data review, performance and bias checks, monitoring plan, named owner |
| High | Decisions affecting eligibility, benefits, employment, credit, health, or safety | Full impact assessment, independent validation, explainability, human oversight, audit trail, periodic re-assessment |
| Unacceptable | Uses prohibited by law or organizational policy | Not permitted |

#### Risk Treatment Options

- **Mitigate:** add controls (testing, human review, access limits, guardrails, data minimization).
- **Transfer:** use contracts, insurance, or shared responsibility with careful attention to what cannot be transferred (accountability to affected people).
- **Avoid:** do not deploy, or remove the use case.
- **Accept:** formally record acceptance by an authorized owner when residual risk is within tolerance.

---

### Governance Structure

```mermaid
flowchart TD
    A[Board / Executive Leadership: sets risk appetite and policy] --> B[AI Governance Committee: standards, approvals, escalation]
    B --> C[AI Risk and Compliance Function: assessment, independent review]
    B --> D[AI Center of Excellence: platform, tooling, guidance]
    D --> E[System Owners and Product Teams]
    C --> E
    E --> F[Production AI Systems]
    F --> G[Monitoring, Incident Reporting, Audit]
    G --> B
```

#### Three Lines Model Applied to AI

| Line | Role | AI Examples |
| --- | --- | --- |
| First | Own and manage risk | Product teams, model developers, operators |
| Second | Oversee and challenge | Risk, compliance, privacy, security, Responsible AI office |
| Third | Provide independent assurance | Internal audit, external certification or assessment |

#### Key Roles

| Role | Responsibility |
| --- | --- |
| Executive sponsor | Accountability for AI strategy and risk appetite |
| AI governance committee | Policy approval, high-risk use case decisions, escalation |
| System owner | End-to-end accountability for a specific AI system |
| Risk owner | Owns identified risks and their treatment |
| Responsible AI / ethics lead | Impact assessment methods, fairness and transparency guidance |
| Data protection officer | Privacy compliance and data-processing oversight |
| Security lead | Threat modeling, adversarial testing, incident response |
| Internal auditor | Independent evaluation of the AIMS and controls |

---

### Core Governance Artifacts

| Artifact | Purpose |
| --- | --- |
| AI policy | Top-level commitments, principles, scope, and roles |
| Risk appetite and tolerance statement | Defines acceptable levels of AI risk |
| AI inventory / registry | Authoritative list of AI systems, owners, tiers, vendors, status |
| Risk register | Tracked risks with owners, treatments, residual risk |
| AI system impact assessment | Documents effects on individuals, groups, and society |
| Model card / system documentation | Purpose, data, performance, limitations, intended use |
| Data documentation (datasheet) | Provenance, collection method, quality, consent and legal basis |
| Statement of Applicability | Selected ISO/IEC 42001 controls with justification |
| Evaluation and test reports | Evidence of validation, bias, robustness, security testing |
| Monitoring and incident logs | Operational evidence and learning |
| Internal audit and management review records | Evidence for the check and act stages |
| Third-party assessments and contracts | Supply-chain assurance |

**Example AI Policy Skeleton (YAML)**

```yaml
policy:
  name: Organizational AI Policy
  version: "1.0"
  owner: AI Governance Committee
  scope:
    - all AI systems developed, procured, or used by the organization
  principles:
    - human_oversight
    - fairness_and_non_discrimination
    - transparency_and_explainability
    - privacy_and_security_by_design
    - accountability_and_traceability
    - safety_and_robustness
    - environmental_responsibility
  requirements:
    inventory_registration: mandatory_before_pilot
    risk_tiering: mandatory_at_intake
    impact_assessment: required_for_medium_and_high_tiers
    independent_validation: required_for_high_tier
    third_party_ai_due_diligence: mandatory
    incident_reporting_sla_hours: 24
  review_cycle_months: 12
```

**Example Risk Register Entry (YAML)**

```yaml
risk_id: R-0042
system: Citizen inquiry assistant
description: Assistant gives incorrect procedural advice to citizens
category: performance_and_reliability
likelihood: 4
impact: 4
inherent_score: 16
treatments:
  - retrieval_limited_to_approved_sources
  - confidence_threshold_with_human_escalation
  - user_notice_that_responses_are_automated
residual_likelihood: 2
residual_impact: 3
residual_score: 6
owner: Head of Citizen Services
status: monitoring
review_date: 2027-03-31
nist_ai_rmf: [MAP, MEASURE, MANAGE]
iso_42001_controls: [A.5, A.6, A.8, A.9]
```

**Example Risk Scoring (Python)**

```python
risks = [
    {"id": "R1", "desc": "Biased routing of citizen requests", "likelihood": 3, "impact": 4},
    {"id": "R2", "desc": "Personal data exposure via third-party API", "likelihood": 2, "impact": 5},
    {"id": "R3", "desc": "Model drift degrades accuracy", "likelihood": 4, "impact": 3},
    {"id": "R4", "desc": "Chatbot gives incorrect procedural advice", "likelihood": 4, "impact": 4},
]

def level(score: int) -> str:
    if score >= 15:
        return "critical"
    if score >= 10:
        return "high"
    if score >= 5:
        return "medium"
    return "low"

for r in sorted(risks, key=lambda r: r["likelihood"] * r["impact"], reverse=True):
    s = r["likelihood"] * r["impact"]
    print(f'{r["id"]}: score={s:>2} level={level(s)}')
```

**Output**

```text
R4: score=16 level=critical
R1: score=12 level=high
R3: score=12 level=high
R2: score=10 level=high
```

The thresholds are illustrative and should be calibrated to the organization's documented risk appetite.

---

### AI System Impact Assessment

An impact assessment evaluates consequences for people and society, not only organizational risk.

**Typical contents**

1. Purpose, intended users, and deployment context
2. Affected individuals and groups, including vulnerable populations
3. Potential benefits and harms (direct and indirect)
4. Data sources, personal data involved, and legal basis
5. Fairness, safety, privacy, and security considerations
6. Human oversight and recourse mechanisms
7. Mitigations, residual impacts, and decision (proceed, modify, stop)
8. Review triggers and responsible owner

Impact assessments are repeated when the system, data, context, or regulation changes.

---

### Operationalizing Controls Across the Lifecycle

| Lifecycle Stage | Governance Activities | Example Evidence |
| --- | --- | --- |
| Intake and design | Register use case, assign tier, define success and harm criteria | Inventory entry, risk tier record |
| Data | Verify provenance, legal basis, quality, representativeness | Data documentation, quality reports |
| Development | Follow documented standards, version data and models, secure the pipeline | Experiment logs, code review records |
| Validation | Test performance, fairness, robustness, security; independent review for high tier | Test reports, review sign-off |
| Deployment | Approval gate, access controls, user disclosure, rollback plan | Release approval, runbook |
| Operation | Monitor drift, incidents, usage, feedback; maintain logs | Dashboards, incident tickets |
| Change management | Re-assess on significant change | Change records, updated assessment |
| Retirement | Decommission, retain records, manage data deletion | Decommission checklist |

**Example Deployment Gate (Python)**

```python
REQUIRED = {
    "low": {"registered", "owner_assigned"},
    "medium": {"registered", "owner_assigned", "impact_assessment", "monitoring_plan"},
    "high": {"registered", "owner_assigned", "impact_assessment", "monitoring_plan",
             "independent_validation", "human_oversight", "rollback_plan"},
}

def gate(tier: str, evidence: set) -> tuple[bool, set]:
    missing = REQUIRED[tier] - evidence
    return (len(missing) == 0, missing)

ok, missing = gate("high", {"registered", "owner_assigned", "impact_assessment",
                            "monitoring_plan", "human_oversight"})
print(ok, sorted(missing))
```

**Output**

```text
False ['independent_validation', 'rollback_plan']
```

Such gates are typically integrated into CI/CD or approval workflows; enforcement mechanisms vary by tooling.

---

### Measurement and Monitoring

| Area | Example Metrics |
| --- | --- |
| Performance | Accuracy, precision/recall, calibration, error rates by subgroup |
| Robustness | Performance under noise, distribution shift, adversarial testing results |
| Fairness | Disparity ratios or error-rate differences across groups |
| Drift | Population stability index, feature or prediction drift alerts |
| Security | Number of vulnerabilities, red-team findings closed, incident count |
| Privacy | Leakage test results, data subject request handling time |
| Governance | Percentage of systems inventoried, assessments completed on time, open audit findings, mean time to resolve incidents |
| Sustainability | Compute hours and estimated energy per system, share of retired or consolidated models |

One illustrative fairness measure is the demographic parity difference:

$$\Delta_{DP} = \left| P(\hat{Y}=1 \mid A=a) - P(\hat{Y}=1 \mid A=b) \right|$$

where $\hat{Y}$ is the model's decision and $A$ is a group attribute. No single fairness metric is appropriate in all contexts, and different fairness definitions can be mutually incompatible, so metric choice should be justified in the impact assessment.

---

### Third-Party and Supply-Chain Risk

Both frameworks treat third-party AI (vendor models, APIs, datasets, open-source components) as in scope.

**Due-diligence topics**

- Data handling, retention, and whether customer data is used for vendor training
- Security certifications and testing evidence
- Model documentation, known limitations, evaluation results
- Update, deprecation, and change-notification policies
- Contractual allocation of responsibility, audit rights, incident notification, and exit terms
- Sub-processors and concentration risk

**Practice:** evaluate third-party models on the organization's own data and use case, because published benchmarks may not transfer to the deployment context.

---

### Implementation Roadmap

| Phase | Activities | Outputs |
| --- | --- | --- |
| 1. Foundation | Secure sponsorship, define scope, inventory AI systems, assess current maturity against NIST AI RMF outcomes and ISO/IEC 42001 clauses | Gap analysis, scope statement |
| 2. Design | Draft AI policy, risk methodology, tiering, roles, impact assessment template, control set | Policy suite, risk framework, draft SoA |
| 3. Pilot | Apply the process to two or three representative use cases of differing risk | Lessons learned, refined templates |
| 4. Roll out | Train staff, integrate gates into delivery workflows, deploy registry and monitoring tooling | Operational AIMS |
| 5. Assure | Internal audit, management review, remediate findings, optionally pursue external certification | Audit reports, certification readiness |
| 6. Improve | Track KPIs, update for regulatory and technology change, run periodic reviews | Continual improvement plan |

**Preparing for ISO/IEC 42001 certification**

1. Define the AIMS scope and the organization's role(s) (provider, developer, user).
2. Document the AI policy, risk assessment and treatment process, and Statement of Applicability.
3. Operate the system long enough to generate records.
4. Perform an internal audit and management review.
5. Undergo a staged external audit by an accredited certification body; address nonconformities.
6. Maintain through surveillance audits and periodic recertification (the cycle follows the certification body's scheme).

---

### Example: Public-Sector Application

A local government unit deploys AI for document classification, routing of citizen requests, and a citizen inquiry assistant.

| Governance Element | Application |
| --- | --- |
| Scope | All AI used in records management and citizen services |
| Roles | Executive sponsor (municipal administrator), governance committee (IT, legal, data protection officer, department heads), system owners per department |
| Tiering | Document auto-tagging: Medium. Citizen assistant: Medium with escalation. Any automated decision on permits or benefits eligibility: High, with mandatory human decision |
| NIST AI RMF use | MAP to document context, affected citizens, and failure modes; MEASURE with accuracy by document type and complaint-rate tracking; MANAGE with escalation paths and rollback |
| ISO/IEC 42001 use | Policy and roles (clause 5), risk and impact assessment (clause 6/8), monitoring and internal audit (clause 9), data controls (A.7), third-party controls for hosted models (A.10) |
| Records and transparency | Public notice that the assistant is automated, accessible channel to reach a human, retained logs for audit |
| Data protection | Privacy impact assessment aligned with applicable national data-protection law |

---

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating frameworks as checklists | Paper compliance without risk reduction | Tie controls to real risks, test effectiveness, review evidence quality |
| Governance after deployment | Late rework, blocked releases | Risk tiering at intake and automated gates in delivery pipelines |
| Uniform controls for all systems | Slowdown for low-risk work or weak oversight for high-risk work | Proportionate, tier-based controls |
| Incomplete inventory | Shadow AI, unmanaged vendor tools | Mandatory registration, procurement and network visibility, amnesty periods |
| Ignoring affected stakeholders | Unforeseen harms | Include stakeholder input in MAP and impact assessment |
| Metrics without thresholds or owners | Data collected, no action taken | Define thresholds, owners, and escalation per metric |
| Assuming vendor assurance suffices | Hidden performance or bias problems | Independent evaluation on organization's data, contractual audit rights |
| One-time assessment | Stale risk picture | Re-assess on change and on a fixed review cycle |
| Confusing certification with safety | False confidence | Treat certification as evidence of a management system, not a guarantee of any system's outputs |
| Overlooking environmental cost | Unmeasured energy and resource use | Track compute and energy per system; include in risk and objectives |

---

### Maturity Perspective

| Level | Governance Characteristics |
| --- | --- |
| Initial | Ad hoc practices, no inventory, informal reviews |
| Developing | Policy drafted, some systems tiered, manual reviews |
| Defined | Standard process, roles assigned, inventory, impact assessments, aligned to NIST AI RMF and ISO/IEC 42001 |
| Managed | Metrics-driven monitoring, integrated gates, regular audits, third-party assurance |
| Optimizing | Continuous improvement, automated evidence collection, external certification, adaptive to regulation |

Progression is usually incremental; skipping foundations such as inventory and ownership tends to cause rework. [Inference]

---

### Conclusion

AI governance and risk management turn trustworthy-AI principles into operating practice. The NIST AI RMF contributes a flexible, outcome-oriented structure (GOVERN, MAP, MEASURE, MANAGE) and a shared vocabulary for trustworthiness and socio-technical risk, while ISO/IEC 42001 provides a certifiable management-system framework with defined clauses and Annex A controls that make those practices auditable and continuously improved. Used together, and integrated with existing security, privacy, and enterprise risk programs, they support proportionate controls, clear accountability, evidence for regulators and stakeholders, and sustainable scaling of AI. Specific obligations, standard editions, and regulatory timelines can change, so organizations should verify current versions and seek legal advice for their jurisdiction and use cases.

**Related Topics**

- Responsible AI Principles and AI System Impact Assessments
- EU AI Act Risk Classification and Compliance Obligations
- ISO/IEC 23894 AI Risk Management Guidance
- NIST AI 600-1 Generative AI Profile
- Model Documentation: Model Cards and Datasheets
- AI Inventory and Model Registry Practices
- Third-Party AI Assurance and Vendor Risk Management
- Bias, Fairness, and Explainability Evaluation Methods
- AI Security: Adversarial Testing and Red Teaming
- AI Operating Models and Centers of Excellence
- Internal Audit and Certification Readiness for AI Management Systems
- Sustainable AI and Energy Measurement