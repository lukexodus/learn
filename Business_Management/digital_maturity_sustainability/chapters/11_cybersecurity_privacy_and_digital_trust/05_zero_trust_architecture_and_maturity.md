## Zero Trust Architecture and Maturity


### Overview and Purpose

**Zero trust** is a security model and architectural approach built on the premise that no user, device, network location, or workload is implicitly trusted. Every access request is authenticated, authorized, and evaluated against current context before access to a resource is granted, and access is continuously reassessed. The older **perimeter model** (often called "castle and moat") assumed that anything inside the corporate network was trusted. That assumption fails when workloads run in multiple clouds, staff work remotely, partners connect directly, and attackers who gain one foothold can move laterally across a flat internal network.

Zero trust is a *strategy and set of design principles*, not a single product. Its maturity is the degree to which an organization has implemented those principles across identity, devices, networks, applications and workloads, and data, supported by visibility, automation, and governance.

**Key Points**

- Trust is never granted based on network location alone. Access decisions are made per request or per session using dynamic policy.
- Assume breach: design to limit blast radius and detect compromise quickly.
- Identity, device health, and data sensitivity are first-class inputs to decisions.
- Maturity is progressive and uneven by pillar. Organizations advance incrementally rather than in a single cutover.
- Zero trust depends on strong foundations (asset inventory, identity governance, logging) and fails when those are weak.

### Origins and Reference Sources

| Source | Contribution |
| --- | --- |
| Forrester research (John Kindervag, 2010) | Coined and popularized "zero trust" and the "never trust, always verify" framing |
| Google BeyondCorp (2010s) | Practical enterprise implementation removing reliance on privileged networks, using device and user context for access |
| NIST SP 800-207 (2020) | Vendor-neutral Zero Trust Architecture definition, tenets, logical components, deployment variations |
| US Executive Order 14028 (2021) | Directed federal agencies to move toward zero trust architecture |
| OMB M-22-09 (2022) | Federal zero trust strategy with pillar-based goals |
| CISA Zero Trust Maturity Model | Pillar-by-stage roadmap for assessing progress |
| DoD Zero Trust Strategy (2022) | Seven-pillar model with target-level and advanced-level activity sets |
| NIST SP 800-207A | Guidance for zero trust in cloud-native, multi-cloud environments |
| NIST SP 1800-series practice guides | Example implementations of zero trust architectures |
| UK NCSC zero trust principles | Design principles for zero trust, including treating all networks as untrusted |

### NIST SP 800-207 Tenets

NIST SP 800-207 describes seven tenets (paraphrased here):

1. All data sources and computing services are treated as resources.
2. All communication is secured regardless of network location.
3. Access to individual resources is granted on a per-session basis.
4. Access is determined by dynamic policy that considers the state of client identity, application, and requesting asset, plus behavioral and environmental attributes.
5. The enterprise monitors and measures the integrity and security posture of all owned and associated assets.
6. Authentication and authorization are dynamic and strictly enforced before access is allowed.
7. The enterprise collects as much information as possible about the state of assets, infrastructure, and communications, and uses it to improve security posture.

### Logical Architecture

NIST SP 800-207 separates a **control plane** (decision making) from a **data plane** (traffic to resources).

| Component | Role |
| --- | --- |
| Policy Engine (PE) | Decides whether to grant access, using policy, signals, and a trust algorithm |
| Policy Administrator (PA) | Establishes or tears down the communication path, issuing session tokens or credentials |
| Policy Enforcement Point (PEP) | Enables, monitors, and terminates connections between subject and resource |
| Policy Decision Point (PDP) | The combination of PE and PA |

**Supporting data sources** feed the PE: continuous diagnostics and mitigation systems (asset and vulnerability state), threat intelligence, activity logs and SIEM, data access policies, PKI, identity management and identity governance, and industry compliance requirements.

```mermaid
flowchart LR
    S["Subject<br/>User or service on a device"] -->|request| PEP["Policy Enforcement Point"]
    PEP -->|ask for decision| PA["Policy Administrator"]
    PA --> PE["Policy Engine<br/>Trust algorithm"]
    PE --> PA
    PA -->|configure session| PEP
    PEP ==>|approved session| R["Resource<br/>App, data, API"]
    CDM["Asset and vulnerability state"] --> PE
    TI["Threat intelligence"] --> PE
    IDM["Identity and access management"] --> PE
    PKI["PKI and credentials"] --> PE
    SIEM["Logs and analytics"] --> PE
    DP["Data access policies"] --> PE
    PEP -.telemetry.-> SIEM
    R -.telemetry.-> SIEM
```

#### Trust Algorithm Variants

- **Criteria-based**: requests must satisfy a set of mandatory conditions (for example, managed device, phishing-resistant MFA, patch level).
- **Score-based**: a weighted score from multiple signals is compared with a resource-specific threshold.
- **Singular** (each request evaluated alone) versus **contextual** (history and recent behavior considered).

A simple score-based model:

$$T = \sum_{i=1}^{n} w_i s_i, \qquad \sum_{i=1}^{n} w_i = 1, \quad s_i \in [0,1]$$

Access is granted if $T \ge \theta_r$, where $\theta_r$ is the threshold for the sensitivity of resource $r$. Hard conditions (for example, device must be managed) should be enforced as criteria rather than traded off against other signals.

**Example**

A finance application has threshold $\theta_r = 0.80$. Signals for a request: identity assurance $s_1 = 0.9$ (weight 0.35), device posture $s_2 = 0.8$ (0.25), network and location risk $s_3 = 0.6$ (0.15), behavioral baseline $s_4 = 0.7$ (0.25).

$$T = 0.35(0.9) + 0.25(0.8) + 0.15(0.6) + 0.25(0.7) = 0.78$$

Because $0.78 < 0.80$, the policy engine denies access or requires step-up authentication (for example, a hardware-key prompt). The same request against a low-sensitivity wiki with $\theta_r = 0.50$ is allowed. Weights and thresholds here are illustrative and must be tuned and tested against false-positive and false-negative rates [Inference: opaque scoring models can be hard to audit, so explainable decisions and logged reasons are advisable].

### Pillars of Zero Trust

CISA's model defines five pillars with three cross-cutting capabilities. The DoD strategy uses seven pillars (User, Device, Application and Workload, Data, Network and Environment, Automation and Orchestration, Visibility and Analytics).

| Pillar | Core objective | Representative capabilities |
| --- | --- | --- |
| Identity | Strongly verify users and services | Phishing-resistant MFA (FIDO2/WebAuthn), single sign-on, privileged access management, just-in-time access, identity governance, continuous risk evaluation |
| Devices | Know and assess every endpoint | Asset inventory, MDM/UEM, EDR, device certificates, compliance and posture checks, mobile and IoT handling |
| Networks | Limit lateral movement and protect traffic | Micro-segmentation, encrypted transport (TLS, mutual TLS), DNS security, software-defined perimeter, ZTNA, east-west controls |
| Applications and Workloads | Secure access to and runtime of apps | Per-app access, API gateways, workload identity (for example SPIFFE-style identities), secure SDLC, runtime protection, service mesh |
| Data | Protect data wherever it resides | Classification, encryption at rest and in transit, DLP, rights management, access logging, data minimization |

**Cross-cutting capabilities:** *Visibility and Analytics* (telemetry and detection), *Automation and Orchestration* (policy-driven response), *Governance* (policy, roles, risk management, compliance).

### Deployment Approaches

NIST SP 800-207 describes three common approaches, often combined:

- **Enhanced identity governance**: access policies are driven primarily by identity and attributes, with network location secondary.
- **Micro-segmentation**: resources are placed in small, individually protected segments with gateways or host controls.
- **Software-defined perimeters (SDP) / network infrastructure overlays**: a controller authenticates and authorizes before network connectivity to a resource is established, often called Zero Trust Network Access (ZTNA).

Deployment variations include device agent/gateway, enclave gateway, resource portal, and device application sandboxing. Common commercial packaging includes ZTNA, Secure Web Gateway, CASB, and SASE/SSE platforms, but buying these does not by itself yield zero trust.

#### Quantifying Segmentation Benefit

Count directed reachable workload pairs as a proxy for lateral movement paths. In a flat network of $N$ workloads, every workload can reach every other:

$$P_{flat} = N(N-1)$$

If workloads are divided into segments of size $k$ with no cross-segment access:

$$P_{seg} = \frac{N}{k}\cdot k(k-1) = N(k-1)$$

The fractional reduction is:

$$1 - \frac{P_{seg}}{P_{flat}} = 1 - \frac{k-1}{N-1}$$

**Example:** with $N = 1000$ and $k = 20$, $P_{flat} = 999{,}000$ and $P_{seg} = 19{,}000$, a reduction of about 98.1%. Real environments require some cross-segment flows (shared services, management), so this is an upper bound on benefit, and effective segmentation depends on correctly mapped dependencies.

### Policy Design

Policies should be explicit, least-privilege, and expressed as code where possible for review and version control.

```yaml
policy:
  id: finance-app-access
  resource: app://finance/ledger
  sensitivity: high
  subjects:
    groups: [finance-analysts, finance-managers]
  require:                       # criteria that must all hold
    authentication: phishing_resistant_mfa
    device:
      managed: true
      disk_encrypted: true
      edr_healthy: true
      os_patch_age_days: {max: 30}
    network:
      deny_if: [anonymizer, high_risk_geo]
  score:
    threshold: 0.80
    step_up_if_below: hardware_key
  session:
    max_duration_minutes: 60
    reauthenticate_on: [risk_increase, privilege_change]
  actions_allowed: [read, write]
  data_controls:
    download: blocked_on_unmanaged
    watermark: true
  logging:
    level: full
    forward_to: siem
```

Break-glass access, service accounts, and machine-to-machine flows need equal rigor: workload identities, short-lived credentials, and explicit allow rules.

### Implementation Methodology

A commonly used five-step approach (popularized by the originator of the zero trust concept) focuses on a *protect surface* (critical data, applications, assets, and services) rather than the entire attack surface:

1. **Define the protect surface**: the most critical data and systems.
2. **Map transaction flows**: how traffic and dependencies move to and from the protect surface.
3. **Build the architecture**: place controls (identity, segmentation, enforcement points) close to the protect surface.
4. **Create policy**: who, what, when, where, why, and how for each access ("Kipling method").
5. **Monitor and maintain**: telemetry, tuning, and continuous improvement.

**Phased roadmap**

| Phase | Activities | Outputs |
| --- | --- | --- |
| Foundation | Asset, identity, and data inventories; logging baseline; strong MFA; identify crown jewels | Inventories, baseline telemetry |
| Pilot | Select a protect surface and user group; deploy ZTNA or segmentation; define policies | Working pilot, measured outcomes |
| Expand | Extend to more applications and populations; automate onboarding; integrate device posture | Broader coverage |
| Optimize | Dynamic, risk-based decisions; cross-pillar automation; continuous validation | Mature, automated enforcement |
| Sustain | Governance, metrics, exercises, deprecation of legacy VPN and implicit trust paths | Ongoing program |

### Zero Trust Maturity

#### CISA Zero Trust Maturity Model

CISA's Zero Trust Maturity Model version 2.0 organizes implementation across five pillars (identity, devices, networks, applications and workloads, and data), each with four maturity stages (traditional, initial, advanced, and optimal), combined with three cross-cutting capabilities (visibility and analytics, automation and orchestration, and governance). The update was published in April 2023. The "Initial" stage was added because organizations start their zero trust journeys from different points, and the model integrates the federal strategy in OMB memorandum M-22-09 (the document was released together with the OMB federal ZTA strategy it incorporates). CISA describes the model as one of many roadmaps, and although it is tailored for federal agencies, private organizations are encouraged to use it. [cisa publishes new guidance for achieving zero trust maturity +3](https://www.securityweek.com/cisa-publishes-new-guidance-for-achieving-zero-trust-maturity/)

Each pillar can progress at its own pace and may advance more quickly than others until cross-pillar coordination is required, so maturity is typically assessed per pillar and then examined as a whole. [scmagazine](https://scmagazine.com/brief/cisa-updates-zero-trust-maturity-guidance)

| Stage | General characteristics |
| --- | --- |
| Traditional | Manual configuration, static policy, perimeter-centric trust, limited correlation across systems |
| Initial | Starting automation, some centralized visibility, partial MFA and inventory, early policy centralization |
| Advanced | Greater automation and integration across pillars, risk-informed access, more granular segmentation, centralized policy and analytics |
| Optimal | Fully automated, dynamic policy enforcement, continuous validation, real-time risk analytics, integration across all pillars |

#### Examples of Progression by Pillar

| Pillar | Traditional | Initial | Advanced | Optimal |
| --- | --- | --- | --- | --- |
| Identity | Passwords, static roles | MFA for some users, federated SSO | Phishing-resistant MFA, risk-aware access, JIT privilege | Continuous identity risk evaluation, automated entitlement management |
| Devices | Partial inventory, manual compliance | Managed fleet inventory, some posture checks | Posture integrated into access decisions | Real-time, comprehensive posture and automated remediation |
| Networks | Flat or coarsely segmented, VPN trust | Initial segmentation, encrypted traffic partially | Micro-perimeters, ZTNA, widespread encryption | Extensive micro-segmentation, dynamic, fully encrypted |
| Applications and Workloads | Network-based access, periodic testing | Some per-app access controls | Per-session access, secure pipelines | Continuous authorization, real-time risk analytics |
| Data | Limited classification, manual controls | Basic inventory and categorization | Automated classification, DLP enforcement | Continuous inventory, automated categorization and protection |

#### DoD Zero Trust Strategy

The DoD strategy sets two capability tiers. Defense agencies must meet 91 activities to reach the "target level" of zero trust, and a total of 152 activities for "advanced" zero trust, with a department-wide implementation goal of fiscal year 2027. The NSA has published Zero Trust Implementation Guidelines (a Primer and a Discovery Phase) that cover the 91 target-level activities and support practitioners. Schedule and organizational names have shifted over time (the department is now also called the Department of War), so confirm current requirements with official sources. [meritalk](https://www.meritalk.com/articles/nsa-unveils-zero-trust-implementation-guidance/)[meritalk](https://www.meritalk.com/articles/nsa-unveils-zero-trust-implementation-guidance/)

#### Scoring Maturity

Map stages to numeric levels $m_p$ (Traditional = 0, Initial = 1, Advanced = 2, Optimal = 3). With pillar weights $w_p$ summing to 1, an aggregate score is:

$$M = \sum_{p} w_p\, m_p$$

Because uneven maturity creates exploitable weak links, also track the minimum:

$$M_{min} = \min_p m_p$$

**Example:** five pillars with equal weights ($w_p = 0.2$): Identity 2, Devices 1, Networks 1, Applications 1, Data 0.

$$M = 0.2(2+1+1+1+0) = 1.0$$

The overall score of 1.0 indicates "Initial", but $M_{min} = 0$ shows that the Data pillar remains Traditional. Priorities follow risk, not just score: if sensitive data is the main exposure, raising the Data pillar yields more risk reduction than another identity improvement. Aggregates also hide dependencies, such as segmentation requiring accurate asset inventory, so evidence and roadmaps should be reviewed alongside the number.

### Metrics

| Category | Metric | Notes |
| --- | --- | --- |
| Identity | % users and admins with phishing-resistant MFA; standing privileged accounts | Target steady reduction in standing privilege |
| Devices | % assets inventoried and compliant at time of access | Include unmanaged and IoT |
| Network | % workloads under segmentation policy; east-west flows with explicit allow rules | Compare to $P_{seg}/P_{flat}$ modelling |
| Application | % applications behind per-session authorization; % with workload identity | Track legacy exceptions |
| Data | % sensitive data classified and encrypted; DLP policy coverage | Measure coverage of regulated data |
| Detection and response | Mean time to detect and contain lateral movement | Validate with purple-team exercises |
| Access decisions | Policy deny rate, step-up rate, false-positive rate, help-desk tickets | Quantifies usability impact |
| Resilience | Policy engine availability; break-glass test success | Control plane is critical infrastructure |

### Challenges and Risks

- **Legacy and OT systems**: devices that cannot run agents, support modern authentication, or tolerate latency require compensating controls such as gateways and enclaves.
- **Identity as a single point of failure**: compromise or outage of the identity provider or policy engine has large impact. Mitigate with hardened identity infrastructure, redundancy, monitoring, and tested break-glass procedures.
- **Complexity and operational burden**: policies that are too numerous or poorly modelled generate outages and exceptions that erode security.
- **User experience**: excessive prompts cause fatigue and workarounds. Use risk-based step-up to prompt only when needed.
- **Telemetry quality and privacy**: continuous monitoring collects sensitive data, which requires purpose limitation, access controls, and retention limits in line with privacy law.
- **Vendor claims and lock-in**: "zero trust" labels vary widely. Evaluate against standards, interoperability, and open protocols.
- **Cost and skills**: budgeting and staffing should reflect multi-year transformation.

### Digital Maturity and Sustainability Linkages

- **Resilience of digital operations**: segmentation and least privilege reduce the blast radius of incidents, supporting continuity of essential services.
- **Infrastructure consolidation**: replacing legacy VPN concentrators and duplicated tooling with cloud-delivered or consolidated enforcement can reduce hardware footprint and energy use, though results depend on implementation [Inference: net energy impact is not guaranteed because continuous telemetry and analytics also consume compute].
- **Telemetry efficiency**: tiered log retention, sampling, and filtering retain detection value while limiting storage and processing energy.
- **Enabling distributed and remote work**: secure access independent of location supports flexible work models that can reduce travel-related emissions, though that benefit depends on organizational practice.
- **Critical infrastructure and energy transition**: zero trust principles applied to OT, distributed energy resources, and grid-edge devices help secure increasingly connected energy systems.
- **Trust and privacy**: data-centric controls and minimization support digital trust and regulatory compliance.
- **Maturity alignment**: the staged model fits digital maturity programs, tying security modernization to cloud, identity, and data-governance maturity.

### Common Pitfalls

- Treating zero trust as a product purchase or a rebranding of existing VPN or firewall deployments.
- Starting with technology before inventories of assets, identities, and data exist.
- Attempting enterprise-wide rollout instead of protecting prioritized surfaces first.
- Ignoring service accounts, APIs, and machine identities, which often outnumber human users.
- Weak governance: no owner for policy, exception approval, or periodic review.
- Over-reliance on a numeric maturity score while leaving a critical pillar at Traditional.
- Failing to test resilience, including policy engine failure and break-glass use.
- No measurement of usability impact, leading to shadow IT and bypass.

**Conclusion**

Zero trust replaces implicit, location-based trust with continuous, context-aware verification of identities, devices, workloads, and data. NIST SP 800-207 provides the architectural vocabulary of policy engines, administrators, and enforcement points, while maturity models such as CISA's give a staged, per-pillar roadmap and the DoD model adds a concrete activity set. Success depends on strong foundations in inventory, identity, and telemetry, risk-based prioritization of protect surfaces, and operational discipline around policy, resilience, and usability. Specific requirements, dates, and model versions change over time, so confirm current guidance from the issuing agencies.

**Related Topics**

- NIST SP 800-207 and SP 800-207A in Depth
- Identity and Access Management and Privileged Access Management
- Micro-segmentation and Software-Defined Perimeter Design
- ZTNA, SASE, and Security Service Edge Platforms
- Device Posture and Endpoint Detection and Response
- Workload Identity and Service Mesh Security
- Data Classification, DLP, and Data-Centric Security
- Zero Trust for Operational Technology and Industrial Control Systems
- Security Telemetry, SIEM, and Behavioral Analytics
- Zero Trust Metrics and Assurance Testing
- Federal Zero Trust Policy (EO 14028, OMB M-22-09)