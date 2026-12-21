## AI Safety, Security and Model Risk


### Overview

**AI safety** is concerned with preventing AI systems from causing unintended harm to people, organizations, or the environment, including through errors, unreliable behavior, misuse, or loss of human control. **AI security** is concerned with protecting AI systems, and the data, models, and infrastructure around them, from deliberate attack and abuse. **Model risk** is the potential for adverse consequences from decisions based on incorrect or misused model outputs, whether the cause is a design flaw, bad data, drift, misapplication, or an attack.

The three are closely linked. A security failure (for example, a poisoned dataset) becomes a safety failure when the model behaves dangerously. Both feed model risk when the organization relies on the output. Governance, validation, monitoring, and incident response tie them together.

In the context of Digital Maturity & Sustainability, these disciplines determine whether AI can be operated reliably over its whole lifecycle. Weak controls produce incidents, rework, regulatory exposure, and loss of trust. Mature controls make AI scalable and durable, and they support retirement of unused or high-risk models, which also reduces compute and maintenance burden.

**Key Points**

- Safety, security, and model risk overlap but are not identical: safety asks "can the system harm?", security asks "can the system be attacked or abused?", and model risk asks "can we rely on its outputs for this decision?"
- AI systems add attack surfaces that classical software security does not cover, such as training-data poisoning, adversarial inputs, model extraction, and prompt injection.
- No single control is sufficient. Effective programs use **defense in depth** across data, model, application, infrastructure, and human-process layers.
- Model risk management (MRM), long established in banking, provides a proven lifecycle: inventory, tiering, independent validation, monitoring, and governance. It extends to machine learning and generative AI with adaptations.
- Generative and agentic AI raise the stakes because outputs can trigger actions, and untrusted content can be interpreted as instructions.
- Behavior of any control may vary by model, version, and deployment context, so test in your own environment rather than assuming vendor claims hold.

---

### Foundational Concepts

| Concept | Meaning |
| --- | --- |
| **Safety** | Absence of unacceptable risk of harm from system behavior in intended and foreseeable conditions |
| **Security** | Protection of confidentiality, integrity, and availability of AI assets (data, models, pipelines, outputs) |
| **Robustness** | Ability to maintain performance under noise, distribution shift, or adversarial perturbation |
| **Reliability** | Consistency of correct behavior over time and across conditions |
| **Alignment** | Degree to which system behavior matches intended goals and human values |
| **Resilience** | Ability to withstand, adapt to, and recover from disruptions |
| **Misuse vs. abuse** | Misuse: using a system in unintended harmful ways (often by legitimate users). Abuse and attack: deliberate manipulation by an adversary |
| **Model risk** | Risk of adverse outcomes from model errors or inappropriate model use |
| **Residual risk** | Risk remaining after controls are applied |

The classic security triad maps onto AI as follows:

| Property | AI Example of Violation |
| --- | --- |
| **Confidentiality** | Training-data extraction, model theft, system-prompt or secret leakage |
| **Integrity** | Poisoned training data, adversarial examples, manipulated outputs, tampered model weights |
| **Availability** | Resource exhaustion, denial-of-service via expensive queries, model degradation |

---

### The AI Threat Landscape

#### Attack Surface Across the Lifecycle

```mermaid
flowchart LR
    A[Data collection and labeling] --> B[Training and fine-tuning]
    B --> C[Model storage and registry]
    C --> D[Deployment and serving]
    D --> E[Application and tools]
    E --> F[Users and downstream systems]
    A -. data poisoning, label tampering .-> A
    B -. backdoors, training compromise .-> B
    C -. model theft, tampered artifacts .-> C
    D -. evasion, extraction, denial of service .-> D
    E -. prompt injection, excessive agency .-> E
    F -. overreliance, misuse, feedback loops .-> F
```

#### The NIST Adversarial Machine Learning Taxonomy

NIST published an updated adversarial machine learning taxonomy, **NIST AI 100-2 E2025**, finalized on March 24, 2025. It offers voluntary guidance with standardized terminology and a taxonomy covering evasion, poisoning, and privacy attacks for predictive AI, plus evasion, poisoning, privacy, and misuse attacks for generative AI. Attacks are classified along dimensions that include the targeted system type, the lifecycle stage, the attacker's goals, capabilities, and knowledge of the learning process. NIST states it plans to update the report annually. [NIST publishes an Adversarial Machine Learning taxonomy (NIST AI 100-2) +3](https://www.centerconsulting.com/ai-library/milestones/2025-nist-adversarial-ml-taxonomy)

| Attack Class | Stage | Attacker Goal | Illustrative Example | Typical Mitigations |
| --- | --- | --- | --- | --- |
| **Evasion** | Inference | Cause misclassification or unwanted output | Small perturbations that flip an image classifier's output | Adversarial training, input validation, ensemble and anomaly detection, monitoring |
| **Poisoning** | Training or fine-tuning | Corrupt the model, insert backdoors, degrade accuracy | Injecting mislabeled or trigger-bearing samples into training data | Data provenance, curation, outlier filtering, access controls, backdoor scanning, reproducible pipelines |
| **Privacy attacks** | Inference or release | Learn about training data or the model | Membership inference, model inversion, training-data extraction | Differential privacy, output limiting, data minimization, deduplication, access limits |
| **Model extraction / theft** | Inference | Replicate model behavior or steal weights | High-volume querying to train a copycat; unauthorized weight access | Rate limiting, query monitoring, authentication, weight encryption and access control |
| **Abuse / misuse (GenAI)** | Deployment | Bypass safeguards or steer the system | Prompt injection, jailbreaks, harmful-content generation | Layered guardrails, privilege separation, output filtering, monitoring |
| **Supply-chain compromise** | Any | Insert malicious components | Tampered pretrained model or dependency | Provenance, signing, scanning, safe formats |
| **Availability attacks** | Inference | Exhaust resources or degrade service | Crafted inputs that trigger very expensive processing | Quotas, timeouts, budget caps, autoscaling limits |

The **MITRE ATLAS** knowledge base catalogs adversary tactics and techniques against AI systems, and NIST's report references it for real-world adversarial examples. Using ATLAS alongside ATT&CK-style threat modeling helps security teams reason about AI systems with familiar methods. [nist](https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=959735)

#### Formal View: Adversarial Examples and Robust Training

An adversarial example is an input $x' = x + \delta$ with a small perturbation $\delta$ that changes the model's output:

$$f(x + \delta) \ne f(x), \qquad \|\delta\|_p \le \epsilon$$

Adversarial training approximates a **min-max** optimization:

$$\min_{\theta} \; \mathbb{E}_{(x,y)} \Big[ \max_{\|\delta\|_p \le \epsilon} \mathcal{L}\big(f_\theta(x + \delta), y\big) \Big]$$

Robustness is typically reported as **robust accuracy** under a specified threat model (norm, $\epsilon$, attacker knowledge). A claim of robustness is only meaningful relative to that threat model, and defenses evaluated against weak attacks can overstate protection.

#### Formal View: Differential Privacy

A randomized mechanism $M$ is $(\varepsilon, \delta)$-differentially private if, for datasets $D$ and $D'$ differing in one record and any set of outputs $S$:

$$P\big[M(D) \in S\big] \le e^{\varepsilon} \, P\big[M(D') \in S\big] + \delta$$

Smaller $\varepsilon$ gives stronger privacy but generally lower utility. Practical deployments balance the privacy budget against accuracy requirements.

---

### Security of Generative AI and LLM Applications

#### OWASP Top 10 for LLM Applications (2025)

The 2025 list names ten risks: prompt injection, sensitive information disclosure, supply chain vulnerabilities, data and model poisoning, improper output handling, excessive agency, system prompt leakage, vector and embedding weaknesses, misinformation, and unbounded consumption. The 2025 edition (version 2.0, dated 18 November 2024) added newer entries, notably system prompt leakage, vector and embedding weaknesses, and unbounded consumption, and it does not cover agent-specific risks, which a separate OWASP list for agentic applications addresses. [promptfoo](https://www.promptfoo.dev/docs/red-team/owasp-llm-top-10/)[modulos](https://docs.modulos.ai/frameworks/owasp-top-10-llm/index)

| ID | Risk | Description | Representative Controls |
| --- | --- | --- | --- |
| LLM01 | Prompt injection | Inputs, direct or from external content, alter model behavior in unintended ways | Privilege separation, input and context segregation, output validation, human approval for sensitive actions |
| LLM02 | Sensitive information disclosure | Leakage of personal, confidential, or proprietary data in outputs | Data minimization, redaction, access control, output filtering |
| LLM03 | Supply chain | Compromised models, datasets, plugins, or dependencies | Provenance, signing, vetting, pinned versions, AI bill of materials |
| LLM04 | Data and model poisoning | Manipulated training, fine-tuning, or embedding data | Data validation, trusted sources, anomaly detection, versioned datasets |
| LLM05 | Improper output handling | Model output passed unsanitized to downstream systems | Treat output as untrusted; encode, validate, and sandbox |
| LLM06 | Excessive agency | Too much functionality, permission, or autonomy for the LLM | Least privilege, narrow tools, approval gates |
| LLM07 | System prompt leakage | Exposure of hidden instructions or embedded secrets | Never place secrets in prompts; enforce controls outside the model |
| LLM08 | Vector and embedding weaknesses | Weak access control, poisoning, or leakage in retrieval stores | Per-document authorization at retrieval, validation of ingested content |
| LLM09 | Misinformation | Confident but false or fabricated outputs | Grounding, citations, verification, user disclosure, human review |
| LLM10 | Unbounded consumption | Excessive resource use, cost, or denial of service; model extraction via queries | Quotas, rate limits, timeouts, monitoring |

#### Prompt Injection in Depth

Direct prompt injection occurs when a user's own prompt changes the model's behavior in an unintended way, while indirect prompt injection occurs when the model ingests external content such as websites or files that then alters its behavior. [promptfoo](https://www.promptfoo.dev/docs/red-team/owasp-llm-top-10/)

The core difficulty is that LLMs do not reliably separate **instructions** from **data** within the same context window. Retrieval-augmented generation and fine-tuning improve relevance, but studies indicate they are not sufficient on their own to fully address prompt injection. Treat prompt injection as a risk to be contained by architecture rather than a bug to be fully eliminated by prompt wording. [indusface](https://www.indusface.com/learning/owasp-top-10-llm/)

**Design principles**

1. **Assume the model can be manipulated.** Place security enforcement in deterministic code outside the model.
2. **Least privilege.** Give the model and its tools only the data and actions the task requires.
3. **Separate trust zones.** Do not let content from untrusted sources (web pages, emails, uploaded files) directly drive privileged actions.
4. **Validate outputs.** Treat model output as untrusted input to downstream systems.
5. **Human approval** for irreversible, costly, or sensitive actions.
6. **Monitor and log** prompts, tool calls, and outputs for detection and forensics.

```mermaid
flowchart TD
    U[User or external content] --> I[Input controls: validation, size limits, content tagging]
    I --> M[Model with minimal-privilege context]
    M --> O[Output controls: schema validation, filtering, encoding]
    O --> P{Action requested?}
    P -- No --> R[Return response]
    P -- Yes --> G[Policy gate outside the model: allowlist, scope, rate limits]
    G --> H{High-risk action?}
    H -- Yes --> A[Human approval]
    H -- No --> X[Execute in sandbox with scoped credentials]
    A --> X
    X --> L[Audit log and monitoring]
    R --> L
```

#### Agentic AI and Tool Use

Agents that plan and call tools amplify risk because errors and manipulations convert into real-world actions.

| Risk | Description | Control |
| --- | --- | --- |
| **Excessive agency** | Broad permissions, many tools, high autonomy | Narrow tool set, scoped credentials, approval thresholds |
| **Confused deputy** | Agent uses its own authority on behalf of an untrusted party | Propagate the end user's identity and authorization, not the agent's blanket authority |
| **Tool poisoning / untrusted tool descriptions** | Malicious or compromised tool metadata or outputs steer the agent | Vet and pin tool servers, review tool descriptions, treat tool output as untrusted [Unverified: specifics vary by protocol and implementation] |
| **Goal drift and runaway loops** | Agent pursues unintended sub-goals or loops, consuming resources | Step and budget limits, timeouts, supervision, kill switch |
| **Multi-agent contamination** | One compromised agent influences others | Isolation, message validation, least-trust communication |
| **Credential exposure** | Secrets accessible in context or environment | Short-lived scoped tokens, secret managers, no secrets in prompts |

**Example: Tool Authorization Gate (Python)**

```python
TOOLS = {
    "search_docs":   {"risk": "low"},
    "read_record":   {"risk": "medium"},
    "send_email":    {"risk": "high"},
    "delete_record": {"risk": "high"},
}
NEEDS_APPROVAL = {"high"}

def authorize(tool: str, user_scopes: set, approved: bool = False) -> str:
    spec = TOOLS.get(tool)
    if spec is None:
        return "deny: tool not allowlisted"
    if tool not in user_scopes:
        return "deny: outside user scope"
    if spec["risk"] in NEEDS_APPROVAL and not approved:
        return "hold: human approval required"
    return "allow"

print(authorize("search_docs", {"search_docs"}))
print(authorize("send_email", {"send_email"}))
print(authorize("delete_record", {"search_docs"}, approved=True))
print(authorize("run_shell", {"run_shell"}))
```

**Output**

```text
allow
hold: human approval required
deny: outside user scope
deny: tool not allowlisted
```

The gate runs in application code, so a manipulated model cannot talk its way past it. Real deployments also need authentication, logging, and sandboxing.

#### Retrieval-Augmented Generation (RAG) Security

| Concern | Description | Control |
| --- | --- | --- |
| Cross-user or cross-department leakage | Retrieval returns documents the requester should not see | Enforce document-level authorization at query time, not only at ingestion |
| Corpus poisoning | Malicious or low-quality documents are ingested and later retrieved | Source vetting, ingestion review, provenance metadata |
| Indirect injection via documents | Retrieved text contains instructions | Mark retrieved content as untrusted data; limit what actions retrieved content can influence |
| Embedding leakage | Embeddings may reveal information about source text | Protect vector stores like the source data; apply access control and encryption |
| Stale or incorrect content | Outdated sources produce wrong answers | Freshness metadata, review cycles, citation display |

---

### AI Supply Chain Security

AI systems depend on pretrained models, datasets, libraries, plugins, and hosted services, each a potential entry point.

| Risk | Example | Control |
| --- | --- | --- |
| Malicious or tampered model artifacts | Model files that execute code on load (for example, some serialization formats) | Prefer safe tensor formats, scan artifacts, load in isolated environments |
| Unvetted pretrained models | Hidden backdoors or undisclosed training data issues | Provenance checks, evaluation before adoption, trusted registries |
| Dependency vulnerabilities | Vulnerable ML libraries or inference servers | Software composition analysis, patching, pinned versions |
| Dataset provenance and licensing | Poisoned or unlawfully sourced data | Dataset documentation, licensing review, hash verification |
| Third-party API dependence | Provider changes, outages, or data handling changes | Contractual terms, abstraction layers, fallbacks, monitoring |

**Example AI Bill of Materials Entry (YAML)**

```yaml
ai_system: citizen-inquiry-assistant
version: "1.4.0"
components:
  - type: model
    name: base-language-model
    source: vendor-hosted-api
    version_pinned: true
    evaluation_report: eval/2026-09-baseline.md
  - type: embedding_model
    name: text-embedder
    source: open-source-registry
    artifact_hash: sha256:<recorded-at-download>
    format: safetensors
  - type: dataset
    name: approved-faq-corpus
    provenance: internal-records-office
    license: internal
    last_validated: 2026-09-15
  - type: library
    name: inference-server
    version: "pinned"
    vulnerability_scan: passed-2026-09-20
controls:
  signed_artifacts: true
  isolated_loading: true
  review_cycle_months: 6
owner: IT Security and AI Governance
```

---

### AI Safety

#### Common Safety Failure Modes

| Failure Mode | Description | Example | Mitigation |
| --- | --- | --- | --- |
| **Confabulation (hallucination)** | Fluent but false or fabricated output | Invented citations or procedures | Grounding in verified sources, citation display, human review, calibrated uncertainty |
| **Distribution shift / drift** | Real-world data departs from training data | Behavior degrades as document formats change | Monitoring, retraining triggers, fallback rules |
| **Specification gaming / proxy optimization** | System optimizes a metric in unintended ways | Maximizing clicks harms user wellbeing | Better objectives, multiple metrics, human review |
| **Harmful content generation** | Output that is dangerous, abusive, or illegal | Instructions facilitating harm | Safety training, classifiers, policy filters, red teaming |
| **Overreliance and automation bias** | Humans accept outputs uncritically | Operators rubber-stamp recommendations | Training, confidence displays, forced independent judgment for high-stakes cases |
| **Unsafe autonomy** | Agents take consequential actions without adequate oversight | Irreversible actions executed automatically | Approval gates, reversibility, rate limits |
| **Bias and discrimination** | Systematically unfair outcomes | Disparate error rates across groups | Fairness testing and monitoring |
| **Feedback loops** | Outputs influence future data | Predictions reinforce their own training signal | Data hygiene, holdout evaluation, periodic resets |

#### Dual-Use and Frontier Risks

Highly capable general-purpose models can lower barriers to misuse in sensitive domains such as cybersecurity, and chemical or biological threats, and they may display unexpected capabilities. Organizations that develop or deploy frontier-scale models commonly adopt **frontier safety frameworks** that define capability thresholds, evaluations, and corresponding safeguards, and they use **safety cases**, structured arguments with evidence that a system is acceptably safe for a given deployment. Regulation increasingly addresses this area, for example systemic-risk obligations for general-purpose AI models in the EU AI Act. Most organizations that only deploy models should focus on vendor assurance, use-case restrictions, and monitoring rather than building such programs themselves. Specific thresholds and practices differ across developers and evolve quickly. [Unverified: confirm current published frameworks and regulatory requirements]

#### Safety Engineering Practices

| Practice | Description |
| --- | --- |
| **Hazard analysis** | Adapt methods such as FMEA, fault trees, or STPA to identify how AI behavior can lead to harm |
| **Operational design domain** | Define the conditions under which the system is intended to operate and detect when it leaves them |
| **Fail-safe and graceful degradation** | Default to safe behavior (refuse, escalate, use rules-based fallback) when confidence is low or inputs are out of scope |
| **Human oversight** | Appropriately trained operators with the ability to understand, intervene, and override |
| **Reversibility and containment** | Prefer reversible actions, sandboxing, and blast-radius limits |
| **Kill switch and rollback** | Ability to disable or revert a model or feature quickly |
| **Staged rollout** | Pilot, canary, and progressive exposure with monitoring |

#### Evaluation and Red Teaming

| Method | Purpose | Notes |
| --- | --- | --- |
| **Benchmark evaluation** | Measure capability and safety on standard tests | Benchmarks can be contaminated, saturated, or unrepresentative |
| **Task-specific evaluation** | Test on your own data and use cases | Most predictive of operational performance |
| **Automated adversarial testing** | Scale probing for jailbreaks, injections, leakage | Coverage depends on attack library quality |
| **Manual red teaming** | Creative human adversaries and domain experts | Finds novel failures; resource-intensive |
| **Domain-expert review** | Assess subtle harms in specialized contexts | Essential in health, legal, public-sector uses |
| **Stress and robustness testing** | Noise, shifts, edge cases | Includes out-of-distribution and malformed inputs |
| **Continuous evaluation in production** | Detect regressions after updates | Include vendor model version changes |

Useful metrics include attack success rate, harmful-output rate, false-refusal rate (over-blocking), groundedness or citation-accuracy rate, leakage test results, and time to detect and contain incidents. Report uncertainty and test-set limitations, since a clean result shows only that tested attacks failed.

---

### Model Risk

#### Definition and Sources

Model risk arises from two main sources:

1. **Fundamental errors:** flawed design, data, assumptions, implementation, or numerical issues produce inaccurate outputs.
2. **Inappropriate use:** a sound model is applied outside its intended scope, or its limitations are ignored.

It is commonly assessed as a function of **uncertainty** about model outputs and **materiality** of the decisions that rely on them. An expected-loss framing helps prioritize:

$$\text{EL} = \sum_{i} p_i \cdot L_i$$

where $p_i$ is the probability of failure scenario $i$ and $L_i$ is its impact. In practice, probabilities are often estimated ordinally, so treat results as a prioritization aid rather than a precise forecast.

#### Regulatory and Standards Anchors

| Instrument | Relevance |
| --- | --- |
| **SR 11-7 / OCC 2011-12 (US banking supervisory guidance)** | Foundational model risk management principles: development and implementation, use, governance and controls, independent validation, "effective challenge" |
| **PRA SS1/23 (UK, banks)** | Model risk management principles, including explicit coverage of AI/ML models [Unverified: confirm current scope and effective dates] |
| **EU AI Act** | Risk management (Article 9) and accuracy, robustness, and cybersecurity (Article 15) requirements for high-risk systems |
| **NIST AI RMF** | MAP, MEASURE, and MANAGE functions cover system risks, evaluation, and response |
| **ISO/IEC 42001 and ISO/IEC 23894** | Management system and risk guidance for AI |
| **Sector and national rules** | Financial, health, and public-sector requirements vary; legal review is recommended |

#### Model Risk Management Lifecycle

```mermaid
flowchart TD
    A[Use-case intake and model inventory entry] --> B[Risk tiering]
    B --> C[Development with documented assumptions and data lineage]
    C --> D[Independent validation: conceptual soundness, testing, benchmarking]
    D --> E{Approved for intended use?}
    E -- No --> C
    E -- Yes, with limitations and conditions --> F[Deployment with controls and fallback]
    F --> G[Ongoing monitoring: performance, drift, incidents]
    G --> H{Within tolerance?}
    H -- Yes --> I[Periodic revalidation per tier]
    H -- No --> J[Remediate, restrict use, or retire]
    I --> G
    J --> C
```

#### Model Inventory and Tiering

A complete inventory, covering internally built, vendor, open-source, and embedded models, is the foundation. Tiering assigns proportionate validation depth and monitoring frequency.

**Example Tiering Factors**

| Factor | Higher-Risk Indicators |
| --- | --- |
| Decision impact | Affects rights, safety, finances, eligibility |
| Autonomy | Acts without human review |
| Data sensitivity | Personal or confidential data |
| Complexity and opacity | Hard to interpret, many dependencies |
| External exposure | Public-facing, adversarial exposure |
| Scale | Large number of users or decisions |

**Example Implementation (Python)**

```python
WEIGHTS = {"impact": 0.35, "autonomy": 0.25, "data_sensitivity": 0.20,
           "complexity": 0.10, "external_exposure": 0.10}

def tier(scores: dict) -> tuple:
    s = sum(WEIGHTS[k] * scores[k] for k in WEIGHTS)   # each score from 1 to 5
    if s >= 4.0:
        label = "tier_1_high"
    elif s >= 2.5:
        label = "tier_2_medium"
    else:
        label = "tier_3_low"
    return round(s, 2), label

print(tier({"impact": 5, "autonomy": 4, "data_sensitivity": 4,
            "complexity": 3, "external_exposure": 5}))
print(tier({"impact": 2, "autonomy": 1, "data_sensitivity": 2,
            "complexity": 2, "external_exposure": 1}))
```

**Output**

```text
(4.35, 'tier_1_high')
(1.65, 'tier_3_low')
```

Weights and thresholds are illustrative and should be calibrated to the organization's documented risk appetite.

#### Independent Validation Components

| Component | Activities |
| --- | --- |
| **Conceptual soundness** | Review of objectives, assumptions, methodology, data suitability, and limitations |
| **Process verification** | Check implementation, code, data pipelines, reproducibility |
| **Outcomes analysis** | Back-testing and comparison with actual results; subgroup analysis |
| **Benchmarking** | Compare with challenger or simpler models |
| **Sensitivity and stress testing** | Examine behavior under extreme and adversarial conditions |
| **Security testing** | Adversarial, privacy, injection, and supply-chain testing |
| **Documentation review** | Model card, data documentation, intended-use statement |
| **Effective challenge** | Qualified, independent, and empowered reviewers who can credibly question and require changes |

#### Ongoing Monitoring and Drift

Monitoring should track data drift, prediction drift, performance against ground truth (when available with delay), subgroup behavior, security signals, and operational metrics. The **Population Stability Index (PSI)** is a common drift measure comparing a baseline (expected) and current (actual) distribution across bins:

$$\text{PSI} = \sum_{i=1}^{B} \left(a_i - e_i\right) \ln\!\left(\frac{a_i}{e_i}\right)$$

where $a_i$ and $e_i$ are the actual and expected proportions in bin $i$. Common rules of thumb treat values below about 0.1 as stable, 0.1 to 0.25 as moderate shift, and above 0.25 as significant shift, but thresholds should be validated for each use case.

**Example Implementation (Python)**

```python
import math

expected = [0.25, 0.25, 0.25, 0.25]
actual   = [0.20, 0.22, 0.28, 0.30]

psi = sum((a - e) * math.log(a / e) for a, e in zip(actual, expected))
status = "stable" if psi < 0.1 else "moderate_shift" if psi < 0.25 else "significant_shift"
print(round(psi, 4), status)
```

**Output**

```text
0.0275 stable
```

#### Generative AI Considerations for Model Risk

| Challenge | Why It Differs | Adaptation |
| --- | --- | --- |
| Non-deterministic outputs | Same input can yield different results | Statistical evaluation across many samples; set temperature and determinism where appropriate |
| Vendor-controlled models | Weights, training data, and updates are opaque | Vendor due diligence, version pinning, regression suites, contractual change notification |
| Open-ended outputs | No single "correct" answer | Rubric-based, expert, and groundedness evaluations |
| Prompt and context as part of the model | Behavior depends on prompts, retrieval, tools | Validate the whole system, not only the base model |
| Rapid change | Frequent model and prompt updates | Change management with automated regression tests |
| Emergent misuse | Users find new ways to use the system | Usage monitoring, policy enforcement, feedback channels |

#### Mitigating Model Risk in Practice

- **Use limitations:** explicitly document where the model must not be used.
- **Overlays and adjustments:** documented, approved expert adjustments to outputs, with tracking.
- **Challenger models and fallbacks:** simpler or rules-based alternatives for degraded operation.
- **Decision thresholds and human review:** route uncertain or high-impact cases to people.
- **Contingency planning:** rollback and replacement plans for critical models.
- **Vendor models:** obtain documentation, test on your own data, and monitor continuously, since the deploying organization retains accountability.

---

### Governance, Controls, and Incident Response

#### Roles Using the Three Lines Model

| Line | AI Safety, Security, and Model Risk Role |
| --- | --- |
| **First** | Model owners, developers, and operators: build securely, test, monitor, and respond |
| **Second** | Model risk management, information security, privacy, compliance: set standards, challenge, and oversee |
| **Third** | Internal audit and external assurance: independent evaluation of the control environment |

#### Control Mapping

| Need | NIST AI RMF | OWASP / ATLAS / NIST AML | ISO/IEC 42001 (indicative) |
| --- | --- | --- | --- |
| Know the systems | GOVERN, MAP | Inventory, AI bill of materials | Clause 4, Annex A resources |
| Identify threats | MAP | OWASP LLM Top 10, MITRE ATLAS, NIST AI 100-2 | Clause 6 risk assessment |
| Test and validate | MEASURE | Red teaming, adversarial testing | Annex A verification and validation |
| Protect | MANAGE | Least privilege, supply-chain controls, guardrails | Annex A lifecycle and data controls |
| Monitor and respond | MEASURE, MANAGE | Logging, detection, incident response | Clause 9, Clause 10 |
| Third-party assurance | GOVERN, MAP | Vendor due diligence | Annex A third-party relationships |

The mapping is indicative and many-to-many.

#### Deployment Gate Checklist (Example)

- Model and data registered in the inventory with owner and risk tier
- Intended use, out-of-scope use, and limitations documented
- Threat model completed (including prompt injection, data leakage, and abuse cases for generative systems)
- Security testing and red-team results reviewed to the depth required by tier
- Validation completed independently for medium- and high-tier models
- Least-privilege access confirmed for data, tools, and credentials
- Logging, monitoring, alerting, and rollback or kill-switch tested
- Human oversight and escalation paths defined
- Third-party components assessed and pinned
- Incident response contacts and runbook assigned

#### Incident Response

```mermaid
flowchart LR
    A[Detect: alerts, user reports, monitoring] --> B[Triage and classify severity]
    B --> C[Contain: disable feature, revoke credentials, rollback model]
    C --> D[Investigate: logs, prompts, data lineage, model version]
    D --> E[Remediate: patch, retrain, add controls]
    E --> F[Recover and verify with regression tests]
    F --> G[Report and notify as required]
    G --> H[Post-incident review and control improvement]
    H --> A
```

**Playbook elements:** defined severity levels, on-call ownership, preserved evidence (prompts, outputs, model and data versions), communication templates, regulatory notification procedures, and a feedback loop into red-team libraries and validation tests. Some regimes impose serious-incident reporting duties (for example, for high-risk systems and systemic-risk general-purpose models under the EU AI Act), so legal review of reporting obligations is recommended.

**Metrics:** mean time to detect, mean time to contain, number and severity of incidents, percentage of models with current validation, open findings by age, percentage of systems with tested rollback, and red-team coverage.

---

### Example Scenario: Citizen Inquiry Assistant for a Local Government Unit

A local government unit deploys a retrieval-augmented assistant that answers questions using approved procedures and records.

| Risk | Scenario | Control |
| --- | --- | --- |
| Indirect prompt injection | An uploaded or indexed document contains hidden instructions | Treat retrieved text as untrusted; restrict the assistant to read-only actions; ingestion review |
| Data leakage | Assistant reveals another resident's personal data | Document-level authorization at retrieval; redaction; privacy review aligned with applicable data-protection law |
| Confabulation | Assistant gives incorrect procedural or fee information | Answer only from cited approved sources; show citations; escalate low-confidence questions to staff |
| Excessive agency | Assistant could submit or modify applications | No write tools; any transaction requires a human officer |
| Supply chain | Vendor model changes behavior after an update | Version pinning, regression suite, contractual change notification |
| Unbounded consumption | Automated scripts flood the service | Rate limits, quotas, budget alerts |
| Overreliance | Staff accept answers without checking | Training, spot audits, clear "automated assistant" notices |
| Model risk | Silent accuracy decline as regulations change | Quarterly content review, drift and quality monitoring, tier-based revalidation |

**Example Risk Register Entry (YAML)**

```yaml
risk_id: R-0107
system: Citizen inquiry assistant
description: Retrieved document injects instructions that alter assistant behavior
owasp_llm: [LLM01, LLM08]
likelihood: 3
impact: 4
inherent_score: 12
treatments:
  - retrieved_content_treated_as_untrusted_data
  - read_only_tool_set
  - ingestion_review_for_new_documents
  - output_schema_validation
  - injection_test_suite_in_ci
residual_likelihood: 2
residual_impact: 3
residual_score: 6
owner: Head of ICT
monitoring: weekly_injection_test_results_and_flagged_conversations
review_date: 2027-03-31
```

---

### Sustainability Considerations

- **Right-size models:** smaller, task-specific models often reduce attack surface, cost, and energy use compared with very large general models, provided accuracy meets requirements. Measure rather than assume. [Inference]
- **Retire unused models and endpoints:** stale models and forgotten endpoints are security and cost liabilities.
- **Efficient testing:** automate regression and red-team suites to avoid repeated manual effort while tracking the compute they consume.
- **Resilience engineering:** fallbacks and graceful degradation reduce the cost of failures and support continuity of public services.

---

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Relying on prompt wording ("never reveal...") for security | Easily bypassed protections | Enforce policy in code, permissions, and architecture |
| Treating model output as trusted | Injection into downstream systems | Validate, encode, and sandbox outputs |
| Giving agents broad credentials | Large blast radius | Least privilege, scoped short-lived tokens, approvals |
| Testing only with benign inputs | Hidden vulnerabilities | Adversarial and red-team testing |
| One-time validation | Undetected drift and regressions | Continuous monitoring and scheduled revalidation |
| Ignoring vendor model updates | Behavior changes without notice | Version pinning, regression suites, change-notification terms |
| Incomplete inventory | Unmanaged shadow AI | Mandatory registration; procurement and network visibility |
| Over-trusting benchmarks | Misjudged readiness | Evaluate on task-specific data and scenarios |
| Security and safety teams working separately | Gaps and duplicated effort | Joint threat modeling and shared incident processes |
| No tested rollback | Prolonged incidents | Practice rollback and kill-switch drills |
| Hiding limitations from users | Overreliance and harm | Clear disclosure, intended-use statements, training |

---

### Conclusion

AI safety, security, and model risk form a connected discipline for keeping AI systems trustworthy in operation. Security addresses deliberate attack and abuse, using taxonomies such as NIST AI 100-2 E2025, MITRE ATLAS, and the OWASP Top 10 for LLM Applications. Safety addresses harmful failure modes through hazard analysis, evaluation, red teaming, human oversight, and fail-safe design. Model risk management supplies the governance backbone of inventory, tiering, independent validation, monitoring, and effective challenge. For generative and agentic systems, the central principle is to assume the model can be manipulated and to enforce least privilege, validation, and approval in deterministic controls around it. Programs mature through continuous testing, monitoring, incident response, and periodic review, because threats, models, and regulations all change quickly. Specific attack techniques, defenses, thresholds, and legal obligations vary by context and over time, so verify current guidance and obtain specialist review for high-stakes deployments.

**Related Topics**

- Adversarial Machine Learning and Robust Training
- Prompt Injection Defense and LLM Application Security
- AI Red Teaming Methodologies and Evaluation Design
- Agentic AI Security and Tool-Use Governance
- AI Supply Chain Security and AI Bills of Materials
- Privacy-Preserving ML: Differential Privacy and Federated Learning
- Model Risk Management (SR 11-7 and Equivalents) for ML and GenAI
- Drift Detection, Monitoring, and Observability for AI
- AI Incident Response and Vulnerability Disclosure
- Frontier Safety Frameworks and Safety Cases
- AI Governance and Risk Management (NIST AI RMF, ISO/IEC 42001)
- EU AI Act and Global AI Regulation