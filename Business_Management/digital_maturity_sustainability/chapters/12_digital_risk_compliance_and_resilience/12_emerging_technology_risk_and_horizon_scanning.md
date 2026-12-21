## Emerging Technology Risk and Horizon Scanning


### Definitions and Scope

**Emerging technology** is technology that is novel or fast-evolving, still maturing in capability, adoption, and regulation, and whose social, economic, and risk consequences are not yet well understood. Examples include generative and agentic AI, quantum computing, advanced connectivity, distributed ledger systems, and autonomous systems.

**Emerging technology risk** is the uncertainty arising from adopting, depending on, or being exposed to such technologies. It includes direct risks (security flaws, unreliable behavior, immature vendors) and indirect risks (regulatory shifts, competitor disruption, adversary capability gains, workforce displacement, environmental impact).

**Horizon scanning** is the systematic, recurring search for, collection of, and analysis of early signals of change, such as technology breakthroughs, regulatory proposals, threat actor techniques, and market shifts. Its purpose is to inform decisions before impacts are fully visible. A **weak signal** is an early, ambiguous indicator of potential change that is not yet supported by strong evidence, while a **strong signal** is an established trend with clear evidence.

| Concept | Time Orientation | Typical Output |
| --- | --- | --- |
| Horizon scanning | Broad and exploratory, 1 to 10+ years | Signal register, radar, trend briefs |
| Emerging risk management | Risks with limited data and high uncertainty | Prioritized emerging risk list, owners, triggers |
| Scenario planning | Plausible alternative futures | Scenarios, stress tests, strategic options |
| Technology due diligence | Specific adoption decision | Risk assessment, stage-gate decision |
| Foresight governance | Continuous | Forums, decision rights, resourcing |

**Key Points**

- Horizon scanning feeds risk identification, strategy, architecture, and investment decisions. It is a decision-support discipline, not a prediction exercise.
- The aim is to reduce surprise and shorten response time, not to forecast the future precisely.
- Emerging risk work complements the established risk register. It covers risks where likelihood and impact cannot yet be credibly quantified.

### Why It Matters for Digital Maturity and Sustainability

- **Digital maturity:** Mature organizations treat technology foresight as a standing capability. They connect signals to architecture decisions, vendor strategy, skills planning, and security roadmaps, instead of reacting after adoption by employees, customers, or adversaries.
- **Resilience:** Many resilience failures originate in unexamined dependencies and fast-moving threats. Early detection of changes (a new attack technique, a vendor discontinuing a service, a cryptographic weakness) provides lead time for planned responses rather than crisis responses.
- **Compliance:** Regulation of AI, product security, operational resilience, and data is evolving quickly. Scanning regulatory proposals lets organizations design controls once instead of retrofitting them.
- **Sustainability:** Emerging technologies can reduce environmental impact (optimization, monitoring, digital twins) or increase it (compute-intensive AI, device churn, rebound effects). Scanning should include environmental and social externalities and not only business and security risk.
- **Strategic advantage and avoidance of regret:** Both over-adoption (adopting hype before controls exist) and under-adoption (missing a durable shift) are costly, and structured scanning supports calibrated timing.

### Core Concepts and Mental Models

#### Characteristics of Emerging Risk

| Characteristic | Implication for Risk Management |
| --- | --- |
| Deep uncertainty | Probabilities cannot be estimated reliably, so use scenarios, ranges, and triggers instead of point estimates |
| High velocity | Risk can move from negligible to material faster than annual risk cycles |
| Interdependence | One technology depends on others (AI on cloud, identity, data), creating cascading effects |
| Sparse historical data | Rely on analogies, expert judgment, and structured elicitation, and document assumptions |
| Governance gaps | Policies, standards, and laws lag capability, so internal principles and guardrails fill the gap |
| Hype distortion | Media and vendor narratives inflate or deflate perceived risk and benefit |

#### Useful Models

- **Hype cycle:** A descriptive model of how attention rises, peaks, falls into disillusionment, and then stabilizes as technology matures. It describes expectations, not actual capability, and not every technology follows it.
- **Technology Readiness Level (TRL):** A nine-level scale from basic principles observed (TRL 1) to proven in operational environments (TRL 9). It helps separate research-stage claims from deployable capability.
- **S-curve adoption:** Adoption is often slow, then rapid, then saturating.
- **Amara's law:** People tend to overestimate the effect of a technology in the short run and underestimate it in the long run.
- **Collingridge dilemma:** Early in a technology's life it is easy to influence but its consequences are unclear. Later the consequences are clear but the technology is entrenched and hard to change. Scanning aims to act in the early window with partial information, through reversible commitments.
- **Knightian uncertainty:** Distinguishes measurable risk (known probabilities) from uncertainty (unknown probabilities). Emerging technology risk is largely the latter.
- **Three Horizons:** Horizon 1 is the current dominant system, Horizon 2 is the transition zone of emerging practices, and Horizon 3 is the long-term emerging future. Portfolios should balance attention across all three.

#### Logistic Adoption Model

A common approximation for adoption share over time is the logistic function:

$$A(t) = \frac{K}{1 + e^{-k(t - t_0)}}$$

where $K$ is the saturation level, $k$ is the growth rate, and $t_0$ is the midpoint at which adoption reaches half of $K$.

**Example:** With $K = 100\%$, $k = 0.8$ per year, and $t_0 = 2030$:

$$A(2028) = \frac{100}{1 + e^{1.6}} \approx \frac{100}{5.95} \approx 16.8\%$$



$$A(2032) = \frac{100}{1 + e^{-1.6}} \approx \frac{100}{1.20} \approx 83.2\%$$

Adoption nearly quintuples between 2028 and 2032, which shows why waiting for a technology to become obviously important can leave little time to respond. The parameters are scenario assumptions, not forecasts.

### Emerging Technology Landscape and Risk Profiles

The list below is a representative working set. Organizations should maintain their own, tailored to sector and exposure.

| Technology Area | Opportunity | Key Risks | Example Early-Warning Indicators |
| --- | --- | --- | --- |
| Generative AI and agentic AI | Productivity, automation, new interfaces | Hallucination, prompt injection, data leakage, excessive agent autonomy, IP and bias exposure, model supply chain, shadow AI, vendor dependence | Employee use of unsanctioned tools, new jailbreak and agent-hijacking techniques, regulatory guidance, incident reports |
| Quantum computing and post-quantum cryptography | Optimization, simulation, new cryptographic primitives | Future break of widely deployed public-key cryptography, harvest-now-decrypt-later collection, long migration timelines | Hardware milestones, error-correction advances, standards releases, vendor roadmaps |
| IoT, edge, and operational technology convergence | Real-time sensing, automation, efficiency | Expanded attack surface, long device lifecycles, patching difficulty, safety impact | Device inventory growth, unmanaged assets, new vulnerabilities in common firmware |
| Distributed ledger and tokenization | Programmable settlement, traceability | Smart contract defects, key custody failures, legal uncertainty, interoperability, bridge attacks | Regulatory rulings, incident frequency, pilot-to-production transitions |
| Digital twins and spatial computing | Simulation, remote operations, training | Data integrity, model drift, exposure of sensitive operational data, biometric and behavioral data collection | Vendor adoption, privacy guidance on spatial data |
| Advanced connectivity (private 5G, satellite direct-to-device, future 6G research) | Coverage, low latency, resilience | New dependencies, supply chain concentration, spectrum and geopolitical risk, interception | Spectrum policy, provider outages, supply restrictions |
| Autonomous systems and robotics | Efficiency, safety in hazardous tasks | Physical safety, liability, adversarial manipulation of perception, workforce impact | Safety incidents, liability rulings, labor agreements |
| Synthetic media and identity attacks | Content creation, accessibility | Deepfake fraud, impersonation, erosion of verification, disinformation | Fraud typologies, detection tool degradation, regulatory disclosure rules |
| Privacy-enhancing technologies and confidential computing | Secure collaboration, data minimization | Implementation complexity, side channels, false assurance, performance trade-offs | Standardization progress, attestation vulnerabilities |
| Digital identity and verifiable credentials | Portable, user-controlled identity | Interoperability, revocation, recovery, wallet security, legal recognition | Regional wallet mandates, trust framework adoption |

**Key Points**

- The same technology can be an opportunity and a threat. Adversaries adopt emerging technology, so defensive scanning must track adversary capability as well as business use.
- Technologies compound. AI combined with synthetic media and weak identity verification produces larger fraud risk than any one of the three in isolation.

### Risk Dimensions for Assessment

| Dimension | Questions to Ask |
| --- | --- |
| Security and privacy | Does it expand the attack surface, introduce new data flows, or weaken existing cryptographic or identity assumptions? |
| Operational and resilience | Does it add a critical dependency, a single point of failure, or a hard-to-recover failure mode? |
| Legal and regulatory | Which current or proposed laws apply, and what is the direction of regulatory travel? |
| Ethical and societal | Could it produce discriminatory, unsafe, or manipulative outcomes? |
| Third-party and supply chain | Who builds, hosts, trains, or updates it, and what visibility and exit rights exist? |
| Strategic and market | Could it disrupt the business model, and could waiting or acting early create regret? |
| Workforce and capability | Does the organization have, or can it develop, the skills to govern and operate it? |
| Financial | What are the total costs, including integration, assurance, and exit? |
| Environmental | What are the energy, water, embodied carbon, and e-waste implications, including rebound effects? |

### Horizon Scanning Methods

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| STEEP or PESTLE scanning | Structured sweep across Social, Technological, Economic, Environmental, Political (and Legal) factors | Broad coverage, easy to communicate | Can become a long unprioritized list |
| Delphi technique | Anonymous, iterative expert surveys converging on judgment | Reduces dominance and groupthink | Time-consuming, depends on expert quality |
| Scenario planning | Develops plausible alternative futures from key uncertainties | Tests strategy across futures, surfaces assumptions | Resource-intensive, risk of treating scenarios as forecasts |
| Backcasting | Starts from a desired or feared future and works backward to required steps | Clarifies milestones and triggers | Dependent on the quality of the chosen end state |
| Wind tunneling | Tests a strategy or plan against each scenario | Reveals robustness and fragility | Needs well-built scenarios |
| Trend and pattern analysis | Quantitative analysis of publications, patents, funding, job postings, repositories | Evidence-based, scalable | Lagging, noisy, and biased toward what is measurable |
| Expert networks and communities | Practitioners, researchers, regulators, industry groups | Access to tacit and early knowledge | Hard to systematize |
| Red teaming and threat modeling | Adversarial exploration of how technology could be misused | Surfaces concrete attack paths | Limited to imagined threats |
| Pre-mortem | Assumes a future failure and explains why it happened | Surfaces hidden risks cheaply | Subjective |
| Crowdsourced or internal sensing | Employees and customers report signals | Captures frontline observations | Variable quality, needs triage |

#### Signal Sources

| Source Type | Examples |
| --- | --- |
| Research and standards | Academic preprints and journals, standards body drafts, technical working groups |
| Regulatory and policy | Consultations, draft legislation, supervisory statements, enforcement actions |
| Threat intelligence | Vulnerability disclosures, incident reports, information sharing communities, vendor threat research |
| Market and investment | Funding rounds, acquisitions, vendor product roadmaps, analyst reports |
| Open source activity | Repository growth, maintainer changes, license changes, ecosystem dependencies |
| Workforce and skills | Hiring trends, skills shortages, training demand |
| Customer and employee behavior | Shadow IT discovery, support tickets, usage telemetry |
| Geopolitical and supply chain | Export controls, sanctions, supplier concentration, resource constraints |

Source evaluation criteria include credibility, independence, recency, specificity, and incentive (vendor materials emphasize benefits, and security vendors may emphasize threats). Corroborating weak signals across independent source types raises confidence more than repeated mentions from one source type.

### Horizon Scanning Process

```mermaid
flowchart TD
    A["Define Scope and Questions: business objectives, sectors, time horizons"] --> B["Select Sources and Methods"]
    B --> C["Collect Signals: continuous monitoring and periodic deep dives"]
    C --> D["Triage and Filter: relevance, credibility, novelty"]
    D --> E["Analyze: cluster signals, map drivers, assess maturity"]
    E --> F["Assess Impact: likelihood range, impact, velocity, preparedness"]
    F --> G["Prioritize and Place on Radar: Watch, Assess, Prepare, Act"]
    G --> H["Communicate: briefs to risk, security, architecture, strategy, board"]
    H --> I{"Trigger threshold reached?"}
    I -- "Yes" --> J["Decision: pilot, control uplift, policy change, investment, or avoid"]
    I -- "No" --> K["Continue Monitoring with Defined Review Date"]
    J --> L["Track Outcomes and Update Risk Register"]
    K --> C
    L --> C
```

#### Process Steps

1. **Scope:** Define the questions the scanning serves (for example: What could break our security model within five years? Which technologies will our customers and competitors adopt?). Set horizons (near term 0 to 2 years, mid term 2 to 5 years, long term 5 to 10 years or more).
2. **Collect:** Combine automated monitoring (feeds, alerts, repository and publication tracking) with human sensing (expert interviews, communities, internal reports).
3. **Triage:** Discard noise, merge duplicates, and tag each signal with category, source, date, and confidence.
4. **Analyze:** Cluster related signals into trends, identify drivers and inhibitors, and map dependencies between technologies.
5. **Assess:** Estimate impact, likelihood range, velocity, and current preparedness. Record assumptions and uncertainty.
6. **Prioritize:** Place items on a radar with defined rings and a review cadence.
7. **Communicate:** Tailor outputs to the audience, from concise briefs for executives to technical analyses for architects.
8. **Decide and act:** Define triggers that convert watching into action (pilot, control build, vendor engagement, policy update).
9. **Review:** Retire stale signals, test past judgments against outcomes, and improve methods.

#### Technology Radar Concept

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 440" width="640" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Emerging Technology Risk Radar (svg_diagram)</title>
<text x="320" y="20" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Emerging Technology Risk Radar (svg_diagram)</text>
<circle cx="320" cy="235" r="185" fill="#f3f4f6" stroke="#6b7280" />
<circle cx="320" cy="235" r="140" fill="#e5e7eb" stroke="#6b7280" />
<circle cx="320" cy="235" r="95" fill="#fef3c7" stroke="#b45309" />
<circle cx="320" cy="235" r="50" fill="#fecaca" stroke="#b91c1c" />
<line x1="135" y1="235" x2="505" y2="235" stroke="#374151" stroke-width="1" />
<line x1="320" y1="50" x2="320" y2="420" stroke="#374151" stroke-width="1" />
<text x="324" y="190" font-size="10" fill="#111111">Act</text>
<text x="324" y="145" font-size="10" fill="#111111">Prepare</text>
<text x="324" y="98" font-size="10" fill="#111111">Assess</text>
<text x="324" y="62" font-size="10" fill="#111111">Watch</text>
<text x="10" y="42" font-size="11" font-weight="bold" fill="#111111">Technology</text>
<text x="630" y="42" font-size="11" font-weight="bold" text-anchor="end" fill="#111111">Regulation and Policy</text>
<text x="630" y="432" font-size="11" font-weight="bold" text-anchor="end" fill="#111111">Market and Society</text>
<text x="10" y="432" font-size="11" font-weight="bold" fill="#111111">Threat Landscape</text>
<circle cx="265" cy="185" r="5" fill="#1d4ed8" />
<text x="257" y="189" font-size="10" text-anchor="end" fill="#111111">Agentic AI</text>
<circle cx="270" cy="270" r="5" fill="#1d4ed8" />
<text x="262" y="274" font-size="10" text-anchor="end" fill="#111111">PQC migration</text>
<circle cx="345" cy="215" r="5" fill="#1d4ed8" />
<text x="353" y="211" font-size="10" fill="#111111">AI regulation</text>
<circle cx="190" cy="150" r="5" fill="#1d4ed8" />
<text x="182" y="154" font-size="10" text-anchor="end" fill="#111111">Fault-tolerant quantum</text>
<circle cx="225" cy="330" r="5" fill="#1d4ed8" />
<text x="217" y="334" font-size="10" text-anchor="end" fill="#111111">Deepfake fraud</text>
<circle cx="400" cy="300" r="5" fill="#1d4ed8" />
<text x="408" y="304" font-size="10" fill="#111111">Tokenized assets</text>
<circle cx="455" cy="330" r="5" fill="#1d4ed8" />
<text x="463" y="334" font-size="10" fill="#111111">Satellite direct-to-device</text>
<circle cx="390" cy="150" r="5" fill="#1d4ed8" />
<text x="398" y="154" font-size="10" fill="#111111">Product security rules</text>
</svg>

The placements are illustrative. Each organization positions items according to its own exposure, preparedness, and time to impact.

**Key Points**

- Radar rings should have written definitions and entry and exit criteria, so placement is a decision rather than an impression.
- Review cadence differs by ring: Watch items quarterly or semiannually, Assess items quarterly, Prepare items monthly, and Act items through normal risk and project governance.

### Quantification and Prioritization

#### Multi-Factor Prioritization Score

Because probabilities are unreliable, many organizations score on ordinal scales and include **velocity** (speed of onset) and **preparedness**. A common structure is:

$$S = I \times L \times V \times (1 - C)$$

where $I$ is impact (1 to 5), $L$ is likelihood or plausibility (1 to 5), $V$ is velocity (1 to 5), and $C$ is current preparedness or control coverage (0 to 1). The maximum score is $125$. This is a ranking aid, not a measurement of loss, and scales should be calibrated and documented.

**Example:** Impact 4, likelihood 4, velocity 5, preparedness 0.4:

$$S = 4 \times 4 \times 5 \times (1 - 0.4) = 80 \times 0.6 = 48$$

#### Updating Signal Confidence with Bayes' Rule

Evidence strength can be updated formally. Let $H$ be a hypothesis (for example, "a technique will be widely used in attacks within two years") and $E$ be a new piece of evidence:

$$P(H \mid E) = \frac{P(E \mid H)\,P(H)}{P(E \mid H)\,P(H) + P(E \mid \neg H)\,\bigl(1 - P(H)\bigr)}$$

**Example:** Prior $P(H) = 0.10$. Evidence is three times more likely if $H$ is true than if false, with $P(E \mid H) = 0.6$ and $P(E \mid \neg H) = 0.2$:

$$P(H \mid E) = \frac{0.6 \times 0.10}{0.6 \times 0.10 + 0.2 \times 0.90} = \frac{0.06}{0.24} = 0.25$$

The estimate rises from 10% to 25%. The inputs are subjective judgments, and the value of the method is in making assumptions explicit and consistent, not in the precision of the output.

#### Trigger Rule: Lead Time versus Response Time

Convert watching into action when the time remaining before impact approaches the time required to respond:

$$T_{impact} - T_{response} \le \Delta$$

where $T_{impact}$ is the estimated time until the risk materializes, $T_{response}$ is the time needed to design, fund, and implement a response, and $\Delta$ is a safety margin reflecting estimate uncertainty. Estimates of $T_{impact}$ should be expressed as ranges, and the lower end should drive the trigger.

**Example:** If a response (such as a multi-year system migration) needs $T_{response} = 6$ years, the lower-end estimate for impact is $T_{impact} = 8$ years, and the margin is $\Delta = 3$ years, then $8 - 6 = 2 \le 3$ and the trigger fires. Delay is no longer cheap.

#### Cryptographic Migration Inequality

For long-lived confidential data, a widely used framing (often called Mosca's inequality) states that there is exposure when:

$$X + Y > Z$$

where $X$ is the number of years data must remain confidential, $Y$ is the number of years required to migrate systems to quantum-resistant cryptography, and $Z$ is the number of years until a quantum computer capable of breaking the current cryptography exists.

**Example:** With $X = 10$, $Y = 5$, and an assumed $Z = 12$:

$$10 + 5 = 15 > 12$$

so there is exposure. Because $Z$ is highly uncertain, [Speculation] estimates of $Z$ vary widely among experts, and planning typically uses a range and considers the low end for data with long confidentiality needs.

### Worked Example: Signal Register and Prioritization

**Objective:** Maintain a structured signal register that scores items, assigns radar tiers, and applies an override for long-tail risks where early action is needed despite low near-term likelihood.

```python
from dataclasses import dataclass

@dataclass
class Signal:
    name: str
    impact: int          # 1-5
    likelihood: int      # 1-5
    velocity: int        # 1-5
    preparedness: float  # 0.0-1.0
    long_tail: bool = False

    def score(self) -> float:
        return self.impact * self.likelihood * self.velocity * (1 - self.preparedness)

    def tier(self) -> str:
        s = self.score()
        tier = "Act" if s >= 40 else "Prepare" if s >= 15 else "Assess" if s >= 8 else "Watch"
        # Long-tail override: long migration lead times justify earlier action
        if self.long_tail and tier in ("Assess", "Watch"):
            tier = "Prepare"
        return tier

def bayes_update(prior: float, p_e_given_h: float, p_e_given_not_h: float) -> float:
    numerator = p_e_given_h * prior
    denominator = numerator + p_e_given_not_h * (1 - prior)
    return numerator / denominator

signals = [
    Signal("Agentic AI in finance workflows", 4, 4, 4, 0.3),
    Signal("Cryptographically relevant quantum computer", 5, 2, 2, 0.1, long_tail=True),
    Signal("Deepfake-enabled payment fraud", 4, 4, 5, 0.4),
    Signal("Tokenized asset settlement", 3, 2, 3, 0.5),
]

print(f"{'Signal':<46}{'Score':>6}  Tier")
for s in sorted(signals, key=lambda x: x.score(), reverse=True):
    print(f"{s.name:<46}{s.score():>6.1f}  {s.tier()}")

print(f"\nUpdated confidence: {bayes_update(0.10, 0.6, 0.2):.2f}")
```

**Output** (illustrative)

```text
Signal                                         Score  Tier
Deepfake-enabled payment fraud                  48.0  Act
Agentic AI in finance workflows                 44.8  Act
Cryptographically relevant quantum computer     18.0  Prepare
Tokenized asset settlement                       9.0  Assess

Updated confidence: 0.25
```

**Conclusion (illustrative):** Near-term, fast-moving, under-controlled risks rank highest. The quantum item ranks lower on likelihood but is held at Prepare because migration lead times are long, so the override reflects a deliberate judgment rather than the arithmetic alone. Thresholds and overrides are policy choices and should be approved and documented.

### Worked Example: Post-Quantum Cryptography Readiness

**Context:** A quantum computer able to break widely deployed public-key algorithms (such as RSA and elliptic-curve schemes) would undermine confidentiality and signatures that depend on them. **Harvest now, decrypt later** is the practice of collecting encrypted data today to decrypt it once such a capability exists, so data with long confidentiality lifetimes is exposed before the capability arrives.

Standards status (confirm current details): NIST finalized its first post-quantum cryptography standards in August 2024: FIPS 203 (ML-KEM, key encapsulation), FIPS 204 (ML-DSA, signatures), and FIPS 205 (SLH-DSA, hash-based signatures). A further key-encapsulation algorithm (HQC) was selected for standardization in 2025. NIST has published draft guidance proposing deprecation of certain classical public-key algorithms by 2030 and disallowance by 2035. [Unverified: confirm the current status and final dates of the transition guidance, and each jurisdiction's own timeline.]

#### Readiness Steps

```mermaid
flowchart LR
    A["Governance: executive sponsor, program owner, budget"] --> B["Cryptographic Inventory: algorithms, key sizes, libraries, protocols, certificates"]
    B --> C["Data and System Prioritization: confidentiality lifetime, criticality, exposure"]
    C --> D["Apply Inequality X + Y > Z to Prioritized Assets"]
    D --> E["Crypto-Agility Design: abstraction, configuration-driven algorithms, certificate automation"]
    E --> F["Vendor and Supply Chain Engagement: roadmaps and contractual commitments"]
    F --> G["Pilot Hybrid Schemes: classical plus post-quantum, interoperability and performance tests"]
    G --> H["Phased Migration and Decommissioning of Vulnerable Algorithms"]
    H --> I["Monitor Standards, Threats, and Hardware Progress"]
    I --> C
```

#### Simple Cryptographic Discovery (Illustrative)

```bash
# Search configuration and source files for quantum-vulnerable algorithm references
grep -rEin "rsa|ecdsa|ecdh|secp256|dsa|diffie" \
  --include="*.conf" --include="*.yaml" --include="*.yml" --include="*.properties" \
  ./config ./src > crypto_hits.txt

# Summarize by file for triage
cut -d: -f1 crypto_hits.txt | sort | uniq -c | sort -rn | head -20
```

Text search finds only declared references. Complete discovery also requires network traffic analysis, certificate inventories, library and binary scanning, and vendor attestations. A **Cryptographic Bill of Materials (CBOM)**, an inventory format for cryptographic assets (supported by CycloneDX in recent versions), helps make this inventory machine-readable. [Unverified: confirm specification version and tooling support.]

**Key Points**

- Crypto-agility (the ability to swap algorithms with limited disruption) is the main design objective. It makes the response robust to uncertainty about both the timeline and the final algorithm choices.
- Hybrid approaches that combine classical and post-quantum mechanisms are commonly used during transition, though guidance and support differ by protocol and vendor.
- Vendors and managed services are part of the exposure. Ask for dated migration roadmaps.

### Worked Example: Controls for Agentic AI Adoption

**Context:** An agentic AI system is one that plans and executes multi-step tasks using tools, data, and external services, often with limited human intervention. Added autonomy increases the potential consequences of errors, manipulation, or compromised credentials.

| Risk | Control Examples |
| --- | --- |
| Excessive agency | Least-privilege tool and data permissions, scoped credentials per task, rate and spend limits |
| Prompt injection and indirect injection | Treat external content as untrusted, separate instructions from data, output validation, constrained tool schemas |
| Data leakage | Data classification enforcement, redaction, egress controls, approved model endpoints with contractual no-training terms |
| Unreliable or fabricated output | Grounding with trusted sources, verification steps, confidence reporting, human review for consequential actions |
| Accountability gaps | Named owner, decision logs, traceable tool calls, defined escalation |
| Runaway behavior | Kill switch, execution time and step limits, sandboxing, anomaly monitoring |
| Third-party model risk | Model and provider due diligence, versioning and change notification, fallback options |
| Regulatory exposure | Use-case risk classification, documentation, transparency, impact assessment |

#### Illustrative Stage-Gate Intake Record

```yaml
technology_intake:
  name: "Agent-assisted invoice reconciliation"
  sponsor: "Finance Operations"
  risk_owner: "Head of Technology Risk"
  maturity_assessment:
    technology_readiness_level: 6
    vendor_stability: "moderate"
  classification:
    data_sensitivity: "confidential"
    autonomy_level: "human-approves-payments"
    regulatory_flags: ["ai-governance", "financial-controls"]
  stage_gates:
    - gate: "Exploration"
      criteria: ["synthetic or non-sensitive data only", "isolated environment"]
    - gate: "Controlled pilot"
      criteria: ["threat model complete", "logging enabled", "human approval for write actions"]
    - gate: "Limited production"
      criteria: ["red team results addressed", "rollback tested", "monitoring KRIs defined"]
    - gate: "Scale"
      criteria: ["assurance review complete", "exit plan documented", "training delivered"]
  kill_criteria:
    - "unresolved critical security finding"
    - "error rate above agreed threshold for two consecutive review periods"
  review_date: "next quarter"
```

Gate names, thresholds, and ownership should be adapted to the organization's risk appetite and regulatory context.

### Governance of Emerging Technology Risk

```mermaid
flowchart TD
    A["Board and Executive Committee: risk appetite and strategic direction"] --> B["Emerging Technology and Risk Forum"]
    B --> C["Horizon Scanning Team: analysts and domain experts"]
    B --> D["Architecture and Security: standards, patterns, threat modeling"]
    B --> E["Legal, Compliance, and Privacy: regulatory tracking and interpretation"]
    B --> F["Procurement and Third-Party Risk: vendor and supply chain"]
    B --> G["Business Units: use cases and pilots"]
    C --> H["Signal Register and Radar"]
    D --> I["Guardrails and Reference Architectures"]
    E --> J["Policy and Control Updates"]
    F --> K["Contract and Exit Requirements"]
    G --> L["Sandbox and Stage-Gate Pipeline"]
    H --> B
    I --> L
    J --> L
    K --> L
    L --> M["Internal Audit and Independent Assurance"]
    M --> A
```

#### Key Governance Elements

- **Clear decision rights:** Who may approve a pilot, who may accept residual risk, and who can stop a deployment.
- **Risk appetite statements for technology adoption:** For example, no production use of unapproved external AI tools with confidential data.
- **Sandboxes:** Controlled environments with synthetic or restricted data that permit learning at bounded risk.
- **Stage gates and kill criteria:** Predefined conditions for advancing, pausing, or stopping.
- **Reversibility principle:** Prefer commitments that can be undone (short terms, modular integration, portable data) while uncertainty is high.
- **Shadow technology discovery:** Monitor for unsanctioned tools and provide approved alternatives, since prohibition alone drives use underground.
- **Scenario exercises:** Test response to plausible emerging-risk events (an AI-enabled fraud wave, a cryptographic break announcement, a critical vendor model withdrawal).
- **Independent assurance:** Periodically audit the scanning process itself for coverage, timeliness, and decision linkage.

### Regulatory and Standards Landscape

| Framework or Regulation | Relevance to Emerging Technology Risk |
| --- | --- |
| ISO 31000 | General risk management principles and process, applicable to emerging risk |
| COSO Enterprise Risk Management | Integrates risk with strategy and performance |
| NIST AI Risk Management Framework and its generative AI profile | Govern, Map, Measure, Manage functions for AI risk |
| ISO/IEC 42001 | AI management system requirements |
| EU AI Act | Risk-based obligations for AI providers and deployers, with phased application dates [Unverified: some obligation dates have been subject to proposed adjustment, so confirm the current schedule] |
| EU Digital Operational Resilience Act (DORA) | ICT risk, incident reporting, third-party oversight, and resilience testing for in-scope financial entities |
| NIS2 Directive | Cybersecurity risk management and supply chain security for in-scope entities |
| EU Cyber Resilience Act | Security requirements and vulnerability handling for products with digital elements, with staged application dates [Unverified: confirm current dates] |
| NIST Cybersecurity Framework 2.0 | Govern, Identify, Protect, Detect, Respond, Recover |
| NIST post-quantum standards (FIPS 203, 204, 205) | Cryptographic migration targets |
| ISO/IEC 27001 and 27002 | Information security management and control catalog |
| ISO 22301 | Business continuity management |

Applicability depends on entity type, sector, and jurisdiction, and regulatory timelines change. Horizon scanning of regulation should track proposals, consultations, and supervisory statements, not only enacted law.

### Sustainability Dimensions of Emerging Technology

Emerging technology decisions affect environmental and social outcomes, and these should be part of risk and scanning criteria.

| Topic | Considerations |
| --- | --- |
| Energy and emissions of compute | Training and inference energy, data center efficiency, grid carbon intensity |
| Water use | Cooling demand in data centers, regional water stress |
| Embodied carbon and hardware churn | Accelerator and device manufacturing impact, replacement cycles, e-waste |
| Rebound effects | Efficiency gains that increase total consumption through greater use |
| Enabling effects | Optimization of energy, logistics, materials, and monitoring that reduce impact |
| Social impact | Workforce transition, accessibility, digital exclusion |
| Reporting | Data needed to support sustainability disclosures and customer inquiries |

A simple operational estimate for emissions from a repeated digital workload is:

$$CO_2e = N \times e \times PUE \times EF$$

where $N$ is the number of requests or jobs, $e$ is energy per request (kWh) at the IT equipment level, $PUE$ is power usage effectiveness (facility energy divided by IT energy), and $EF$ is the grid emission factor (kg $CO_2e$ per kWh).

**Example (illustrative values):** $N = 50{,}000{,}000$ requests per month, $e = 0.003$ kWh, $PUE = 1.2$, and $EF = 0.4$ kg $CO_2e$/kWh:

$$CO_2e = 50{,}000{,}000 \times 0.003 \times 1.2 \times 0.4 = 72{,}000 \text{ kg}$$

which is about 72 tonnes $CO_2e$ per month. Real per-request energy varies widely by model, hardware, and workload, and provider-reported values and methodologies are not standardized, so figures should be treated as order-of-magnitude estimates. [Inference] Location- and time-aware workload placement can reduce the grid factor component but is bounded by latency, residency, and capacity constraints.

### Key Risk Indicators and Metrics

| Metric | Purpose |
| --- | --- |
| Number of active signals by ring and category | Coverage and workload of the scanning function |
| Median time from signal detection to briefing | Responsiveness |
| Percentage of Prepare and Act items with named owner and funded plan | Accountability |
| Share of emerging technology use that is sanctioned versus shadow | Governance effectiveness |
| Percentage of critical systems with completed cryptographic inventory | Migration readiness |
| Pilots progressed or stopped under defined stage-gate criteria | Decision discipline |
| Forecast review hit rate (past judgments versus outcomes) | Calibration of the scanning process |
| Lead time gained (time between signal placement in Act and event materialization) | Value of foresight |
| Vendors with documented roadmaps for key emerging requirements | Supply chain readiness |
| Estimated compute emissions of AI workloads by business unit | Sustainability visibility |

Calibration can be tracked with a simple score such as the Brier score for probabilistic forecasts:

$$B = \frac{1}{n}\sum_{i=1}^{n}(f_i - o_i)^2$$

where $f_i$ is the forecast probability and $o_i$ is the observed outcome (1 if it occurred, 0 otherwise). Lower values indicate better calibration. Small samples make the score noisy.

### Cognitive Biases and Failure Modes in Foresight

| Bias or Failure Mode | Effect | Mitigation |
| --- | --- | --- |
| Hype and novelty bias | Overweighting exciting technology | Require evidence of maturity (TRL), independent sources |
| Status quo and normalcy bias | Underweighting disruptive change | Scenario work, pre-mortems, red teams |
| Availability bias | Overweighting recent, vivid events | Systematic source coverage, base rates |
| Anchoring | Fixation on first estimates | Ranges, independent estimates, structured elicitation |
| Groupthink | Convergent but wrong consensus | Anonymous methods (Delphi), devil's advocate roles |
| Vendor influence | Biased framing from sellers | Source diversity, disclosure of incentives |
| Scan without action | Reports with no decisions | Triggers, owners, decision logs |
| Over-engineering | Elaborate scoring with false precision | Simple, transparent, calibrated methods |

### Common Pitfalls

- Treating horizon scanning as a one-off report instead of a continuous process with owners and cadence
- Scanning only technology and omitting regulation, threat actor adoption, supply chain, and societal signals
- Ranking by novelty instead of by exposure to the organization's own assets and dependencies
- Using precise-looking scores built on subjective inputs without documenting assumptions
- Ignoring long-lead-time risks until trigger conditions are already breached
- Banning emerging tools without offering governed alternatives, which drives shadow use
- Approving pilots without exit plans, kill criteria, or data boundaries
- Relying on vendor assurances about future capabilities and compliance without contractual commitments
- Failing to connect scanning outputs to the risk register, architecture roadmap, and budget cycle
- Neglecting environmental and social effects when assessing the business case
- Never reviewing past judgments, so errors repeat and credibility erodes

### Limitations and Caveats

Foresight cannot eliminate uncertainty, and some significant events will be missed or misjudged regardless of method quality. Scoring models and formulas here are decision aids that depend on subjective inputs. Dates, standards, and regulatory timelines mentioned (including AI, product security, and cryptographic transition schedules) change and should be verified against current official sources. Technology maturity claims, adoption curves, and capability timelines are scenario-dependent. Tool behavior, command output, and specification support vary by version and environment. Legal and regulatory interpretation should be confirmed with qualified counsel for the relevant jurisdiction.

**Conclusion**

Managing emerging technology risk means building a repeatable capability that detects signals early, assesses them with transparent and calibrated methods, and links them to decisions through triggers, owners, and stage gates. Effective programs balance breadth (technology, regulation, threats, markets, society, environment) with prioritization by organizational exposure, prefer reversible commitments while uncertainty is high, and treat long-lead-time risks such as cryptographic migration as early-action items. Sustained governance, honest calibration, and integration with risk, architecture, procurement, and sustainability planning turn horizon scanning from an information exercise into a source of resilience and informed adoption.

**Related Topics**

- Scenario planning and stress testing for technology disruption
- AI governance, model risk management, and agentic AI controls
- Post-quantum cryptography migration and crypto-agility architecture
- Third-party and concentration risk for AI and cloud providers
- Threat intelligence and adversary adoption of emerging technology
- Technology readiness and maturity assessment methods
- Regulatory horizon scanning and compliance change management
- Sandboxes, innovation labs, and stage-gate governance
- Green IT, carbon-aware computing, and AI energy accounting
- Foresight methods: Delphi, backcasting, and Three Horizons