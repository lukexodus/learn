## Third Party and Concentration Risk


### Definitions and Scope

**Third-party risk** is the risk of loss or disruption arising from an external party that provides goods, services, data, software, or infrastructure to an organization. **Third-party risk management (TPRM)** is the governance, process, and tooling used to identify, assess, control, monitor, and exit those relationships.

**Concentration risk** is the risk created when too many critical dependencies converge on one provider, product, location, or technology. A failure then propagates widely and simultaneously. It can be viewed at three levels:

- **Entity level**: one organization depends too heavily on one provider or shared component.
- **Sector level**: many organizations in a sector depend on the same provider, so one failure creates correlated losses (systemic risk).
- **Ecosystem level**: shared upstream layers (DNS, identity, content delivery, power, a common open-source library, a hardware supplier) sit beneath many providers.

| Term | Meaning |
| --- | --- |
| Third party | Direct supplier or partner under contract |
| Fourth party / nth party | Subcontractor or upstream dependency of a third party |
| Critical or important function | Function whose disruption would materially impair a regulated entity's services, soundness, or continuity |
| Impact tolerance | Maximum tolerable disruption to an important service, in time or severity |
| Exit strategy | Planned way to leave or replace a provider, under stressed or non-stressed conditions |
| Substitutability | How readily a service can be moved or replaced, in time, cost, and technical effort |

#### Types of Concentration

| Type | Example | Typical failure mode |
| --- | --- | --- |
| Provider | One cloud vendor hosts most critical workloads | Provider-wide outage, insolvency, or contract dispute |
| Region or geography | All workloads in one cloud region or one country | Regional outage, disaster, sanctions, regulatory action |
| Service layer | One identity provider, DNS, CDN, or payment gateway | Shared control-plane fault disables many applications |
| Product or technology | One operating system, security agent, or library | Faulty update or vulnerability affects all users at once |
| Fourth-party | Several providers rely on the same upstream host | Hidden single point of failure |
| Skills and knowledge | Only one vendor or team can operate a system | Loss of expertise, lock-in |
| Jurisdictional | Provider under legal regimes that conflict with the customer's obligations | Access restrictions, data-localization conflicts |

**Key Points**

- Direct provider counts understate risk. The dependency graph beneath the providers matters as much as the contract list.
- Concentration is not automatically bad. Scale brings security investment, quality, and cost advantages. The goal is to **know, bound, and be able to exit** the concentration, not to eliminate it.
- Regulators now treat third-party and concentration risk as a prudential and systemic matter, not only a procurement one.

### Why It Matters: Real Dependency Events

- **Faulty security-software update (July 2024)**: a defective content update to a widely deployed endpoint security agent crashed an estimated 8.5 million Windows machines worldwide, disrupting airlines, hospitals, and banks. The event showed how a single product vendor can cause correlated failure through a trusted update channel.
- **Cloud region outage (October 2025)**: A major Amazon Web Services outage showed how dependence on a few cloud regions can disrupt industries, even those not directly hosted there. Analysts pointed out that concentration risk arises when many companies across industries depend on one cloud provider and, more precisely, on a single region. Reported durations vary by source, from roughly nine to fifteen hours. [techtarget](https://www.techtarget.com/searchCIO/feature/AWS-cloud-outage-reveals-vendor-concentration-risk)[techfinitive](https://www.techfinitive.com/features/aws-falls-over-makes-the-world-reconsider-cloud-computing-so-what-lessons-should-we-learn-from-the-aws-outage/)
- **Content delivery and traffic management outages**: An Azure Front Door configuration and DNS issue in late October 2025 caused an outage of about eight hours affecting Azure, Microsoft 365, and many enterprise customers. In November 2025 an oversized configuration file crashed a key Cloudflare traffic management system and disrupted many major services for close to three hours. [easyredmine](https://www.easyredmine.com/blog/aws-cloud-jira)[gulfnews](https://gulfnews.com/technology/cloudflare-aws-outages-expose-hidden-weaknesses-in-the-internet-1.500351324)
- **Hidden interdependencies**: A June 2025 Google Cloud outage showed that fallback environments in other providers can fail because of unforeseen links such as shared DNS and identity dependencies. [cxotoday](https://cxotoday.com/news-analysis/have-cloud-outages-become-more-frequent-or-is-the-internet-more-dependent/)
- **Market concentration**: AWS, Microsoft Azure, and Google Cloud together held about 63% of the cloud market in the second quarter of 2025, according to Synergy Research. [cxotoday](https://cxotoday.com/news-analysis/have-cloud-outages-become-more-frequent-or-is-the-internet-more-dependent/)

Software supply-chain events (a compromised build system in 2020, a widely used logging library vulnerability in 2021, and a mass-exploited file-transfer product in 2023) show the same pattern at the component layer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 310" role="img" aria-label="Hidden concentration through a shared fourth party (svg_diagram)">
<text x="350" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Hidden concentration through a shared fourth party (svg_diagram)</text>
<rect x="60" y="50" width="150" height="40" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="135" y="75" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Payments service</text>
<rect x="275" y="50" width="150" height="40" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="350" y="75" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Customer portal</text>
<rect x="490" y="50" width="150" height="40" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="565" y="75" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Trading service</text>
<line x1="135" y1="90" x2="220" y2="140" stroke="#555555" stroke-width="1.5" />
<line x1="350" y1="90" x2="220" y2="140" stroke="#555555" stroke-width="1.5" />
<line x1="350" y1="90" x2="480" y2="140" stroke="#555555" stroke-width="1.5" />
<line x1="565" y1="90" x2="480" y2="140" stroke="#555555" stroke-width="1.5" />
<rect x="130" y="140" width="180" height="40" rx="6" fill="#fff4d6" stroke="#b58105" stroke-width="1.5" />
<text x="220" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Third party A (cloud)</text>
<rect x="390" y="140" width="180" height="40" rx="6" fill="#fff4d6" stroke="#b58105" stroke-width="1.5" />
<text x="480" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Third party B (cloud)</text>
<line x1="220" y1="180" x2="350" y2="235" stroke="#b3382c" stroke-width="2" stroke-dasharray="5,3" />
<line x1="480" y1="180" x2="350" y2="235" stroke="#b3382c" stroke-width="2" stroke-dasharray="5,3" />
<rect x="220" y="235" width="260" height="44" rx="6" fill="#fde4e1" stroke="#b3382c" stroke-width="2" />
<text x="350" y="255" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Fourth party: shared DNS / edge layer</text>
<text x="350" y="271" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Single point of failure for all three services</text>
<text x="350" y="299" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Two distinct direct providers, one common upstream dependency</text>
</svg>

### Risk Taxonomy for Third Parties

| Risk domain | Examples of concern | Typical controls |
| --- | --- | --- |
| Operational resilience | Outage, capacity limits, poor change control | SLAs, redundancy, tested failover, incident cooperation clauses |
| Cybersecurity | Compromised vendor, weak access controls, vulnerable software | Security assessments, attestations, patch SLAs, SBOM, access segregation |
| Data protection and privacy | Unlawful transfers, sub-processor sprawl | Data processing agreements, location controls, encryption, audit rights |
| Financial viability | Insolvency, acquisition, price shocks | Financial monitoring, escrow, step-in rights |
| Compliance and legal | Sanctions, licensing, conflicting laws | Screening, contractual compliance warranties |
| Geopolitical and sovereignty | Export controls, foreign legal access, regional instability | Location and jurisdiction analysis, sovereign options |
| Strategic and lock-in | Proprietary APIs, high switching cost | Portability design, exit plans, multi-sourcing for key services |
| ESG and ethical | Labour practices, emissions, energy and water use | Supplier code, ESG due diligence, reporting |
| Model and AI dependency | Model deprecation, data use terms, API concentration | Contract controls, fallback models, evaluation of provider changes |
| Reputational | Supplier misconduct or breach becomes the customer's problem | Monitoring, communication plans |

### The Third-Party Risk Management Lifecycle

```mermaid
flowchart LR
    A["1. Strategy and sourcing decision"] --> B["2. Criticality tiering and due diligence"]
    B --> C["3. Contracting and onboarding"]
    C --> D["4. Ongoing monitoring and assurance"]
    D --> E["5. Incident and issue management"]
    E --> D
    D --> F["6. Resilience testing and exit planning"]
    F --> G["7. Termination and transition"]
    G --> A
    D --> H["Register of arrangements and concentration reporting"]
    B --> H
    C --> H
```

| Stage | Key activities | Primary outputs |
| --- | --- | --- |
| Strategy and sourcing | Decide outsource versus build; define risk appetite and concentration limits | Sourcing decision, appetite statement |
| Tiering and due diligence | Classify criticality; assess security, resilience, financial health, compliance, subcontractors | Risk tier, due diligence report |
| Contracting and onboarding | Negotiate required clauses; integrate access and monitoring | Executed contract, onboarding checklist |
| Ongoing monitoring | Performance, security, financial, and news monitoring; periodic reassessment | KRI dashboards, reassessment reports |
| Incident and issue management | Joint incident handling, root cause, remediation tracking | Incident records, corrective actions |
| Resilience testing and exit | Test failover and exit plans; update dependency maps | Test reports, exit plans |
| Termination | Data return, secure deletion, knowledge transfer, replacement go-live | Exit completion record |

#### Criticality Tiering

Tier suppliers by the consequence of their failure rather than by spend. Typical factors are support of critical or important functions, data sensitivity and volume, number of dependent services, substitutability and time to replace, regulatory sensitivity, and the supplier's own dependence on subcontractors.

A simple scoring model: with impact $I$ (1 to 5), likelihood of disruption $L$ (1 to 5), and control effectiveness $c$ (0 to 1):

$$R_{inh} = I \times L \qquad R_{res} = R_{inh} \times (1 - c)$$

**Example**: a payment gateway with $I = 5$, $L = 3$, and $c = 0.6$ has $R_{inh} = 15$ and $R_{res} = 6$. A document-translation tool with $I = 2$, $L = 3$, $c = 0.3$ has $R_{res} = 4.2$. Control scores should be backed by evidence such as test results, not by questionnaire answers alone.

### Quantifying Concentration

#### Herfindahl-Hirschman Index

Concentration of exposure across $n$ providers, where $s_i$ is provider $i$'s share (as a fraction) of spend, workloads, or criticality-weighted dependency:

$$HHI = \sum_{i=1}^{n} s_i^{2} \qquad N_{eff} = \frac{1}{HHI}$$

$N_{eff}$ is the effective number of equally sized providers.

**Worked example**: shares of 60%, 25%, 10%, and 5% give $HHI = 0.36 + 0.0625 + 0.01 + 0.0025 = 0.435$ and $N_{eff} \approx 2.3$. Four providers behave like roughly two and a third.

#### Availability Arithmetic

For a service that needs all components in series, with component availabilities $a_i$:

$$A_{serial} = \prod_{i} a_i$$

For redundant, independent components in parallel:

$$A_{parallel} = 1 - \prod_{i}(1 - a_i)$$

**Worked example**: three serial dependencies at 99.9%, 99.9%, and 99.95% give $A = 0.99750$, an annual downtime of about $0.0025 \times 525{,}600 \approx 1{,}313$ minutes, or roughly 21.9 hours. Contractual SLAs of three nines per dependency still produce a composite below the 99.9% a customer may expect.

#### Common-Cause Failure

The parallel formula assumes independent failures, which fails for shared control planes, shared software, or shared upstream providers. The beta-factor model adds a fraction $\beta$ of failures that hit both components together. With single-component unavailability $q$:

$$P_{both} \approx \beta\,q + \left((1-\beta)\,q\right)^{2}$$

**Worked example**: $q = 0.001$ and $\beta = 0.1$ give $P_{both} \approx 0.0001 + 0.00000081 \approx 1.0\times10^{-4}$, about a hundred times the $10^{-6}$ predicted by independence. Redundancy that shares a root cause delivers far less protection than the independent calculation suggests. These parameters are illustrative, and $\beta$ must be estimated from real dependency analysis and incident history.

#### Dependency Exposure

For a dependency $d$ (provider or fourth party), with $w_s$ the criticality weight of service $s$ and $S_d$ the set of services that depend on $d$ directly or transitively:

$$E_d = \frac{\sum_{s \in S_d} w_s}{\sum_{s} w_s}$$

A high $E_d$ marks a single-point-of-failure candidate even when direct-provider counts look diversified.

**Example**: transitive dependency analysis in Python.

```python
from collections import defaultdict

# service -> direct third parties
services = {
    "payments": ["cloud_a", "payments_saas"],
    "customer_portal": ["cloud_a", "idp_vendor"],
    "trading": ["cloud_b", "idp_vendor"],
    "reporting": ["cloud_b"],
}
# third party -> its own upstream dependencies (fourth parties)
upstream = {
    "cloud_a": ["dns_x", "power_grid_eu_west"],
    "cloud_b": ["dns_x"],
    "payments_saas": ["cloud_a"],
    "idp_vendor": ["cloud_a", "sms_gateway"],
}
criticality = {"payments": 5, "customer_portal": 3, "trading": 5, "reporting": 2}

def collect(node, graph, acc):
    for up in graph.get(node, []):
        if up not in acc:
            acc.add(up)
            collect(up, graph, acc)

service_deps = {}
for svc, direct in services.items():
    acc = set()
    for p in direct:
        acc.add(p)
        collect(p, upstream, acc)
    service_deps[svc] = acc

total = sum(criticality.values())
exposure = defaultdict(int)
for svc, deps in service_deps.items():
    for d in deps:
        exposure[d] += criticality[svc]

print(f"{'dependency':<20}{'exposure':>9}  flag")
for dep, w in sorted(exposure.items(), key=lambda kv: (-kv[1], kv[0])):
    pct = 100 * w / total
    print(f"{dep:<20}{pct:8.1f}%  {'SPOF-candidate' if pct >= 80 else ''}")

# HHI over direct providers only (criticality-weighted)
direct_weight = defaultdict(int)
for svc, direct in services.items():
    for p in direct:
        direct_weight[p] += criticality[svc]
tw = sum(direct_weight.values())
hhi = sum((w / tw) ** 2 for w in direct_weight.values())
print(f"\nDirect-provider HHI = {hhi:.3f}; effective providers = {1/hhi:.2f}")
```

**Output**

```text
dependency           exposure  flag
dns_x                  100.0%  SPOF-candidate
cloud_a                 86.7%  SPOF-candidate
power_grid_eu_west      86.7%  SPOF-candidate
idp_vendor              53.3%
sms_gateway             53.3%
cloud_b                 46.7%
payments_saas           33.3%

Direct-provider HHI = 0.258; effective providers = 3.88
```

The direct-provider view suggests almost four effective providers, which looks healthy. The transitive view shows that one fourth-party DNS layer carries 100% of the criticality-weighted exposure. The 80% flag threshold is an illustrative policy parameter, not a regulatory value.

### Regulatory and Standards Landscape

#### European Union

**Digital Operational Resilience Act (DORA)**, Regulation (EU) 2022/2554, applies to EU financial entities from 17 January 2025.

| Provision | Requirement |
| --- | --- |
| Art. 28 | Manage ICT third-party risk as an integral part of ICT risk; maintain a **register of information** of all contractual arrangements; strategy for ICT third-party risk; exit strategies for critical or important functions |
| Art. 29 | Preliminary assessment of **ICT concentration risk** before entering arrangements, including subcontracting chains and substitutability |
| Art. 30 | Mandatory minimum contract content, with extra provisions for critical or important functions |
| Arts. 31–44 | Oversight framework for **critical ICT third-party providers (CTPPs)** by the European Supervisory Authorities (ESAs) |

Key facts on the CTPP regime:

- On 18 November 2025 the ESAs published the first list of designated CTPPs, built from the registers of information that financial entities maintain. The first list names 19 providers. [europa](https://www.esma.europa.eu/press-news/esma-news/european-supervisory-authorities-designate-critical-ict-third-party-providers)[surecloud](https://www.surecloud.com/resource-hub/dora-esa-oversight-framework)
- Designation weighs four criteria: systemic impact of a failure, systemic importance of the financial entities that depend on the provider, reliance on the provider for critical or important functions, and substitutability. [surecloud](https://www.surecloud.com/resource-hub/dora-critical-ict-third-party-providers)
- Non-EU providers designated as critical must establish an EU subsidiary within 12 months of designation. [surecloud](https://www.surecloud.com/resource-hub/dora-esa-oversight-framework)
- Operational supervision by the ESAs was expected to begin from 2026, and reports note that designated providers include large cloud and platform vendors. Consult the ESAs' published list for the authoritative provider names. [paytechlaw](https://paytechlaw.com/en/esas-publish-list-of-critical-ict-third%E2%80%91party-providers/)
- Designation of a provider does **not** transfer responsibility. Financial firms remain responsible for maintaining transparency over dependencies and managing risks from their third-party relationships. [paytechlaw](https://paytechlaw.com/en/esas-publish-list-of-critical-ict-third%E2%80%91party-providers/)
- Lead Overseers may require information, conduct inspections, and issue recommendations. Periodic penalty payments for non-compliance with oversight measures can reach 1% of average daily worldwide turnover.

**Other EU instruments**

| Instrument | Relevance |
| --- | --- |
| NIS2 Directive (EU) 2022/2555 | Art. 21(2)(d) requires supply-chain security measures, and Art. 22 supports coordinated risk assessments of critical supply chains |
| Data Act (Regulation (EU) 2023/2854) | Chapter VI sets cloud switching rights: a maximum two-month notice period, a 30-day transition period, and phase-out of switching charges by 12 January 2027; reduces lock-in |
| Digital Markets Act | In June 2026 the Commission reached a preliminary position that AWS and Azure should be designated under the DMA even though they fall below the quantitative thresholds. If confirmed, interoperability and anti-lock-in duties could apply to cloud services [Inference: obligations and timing were not specified at the preliminary stage] |
| Cyber Resilience Act (Regulation (EU) 2024/2847) | Requires manufacturers to maintain SBOMs and exercise due diligence on third-party components, which improves downstream supply-chain visibility |
| EBA Guidelines on Outsourcing (2019) | Continue to apply to non-ICT outsourcing for banks, alongside DORA for ICT services [europa](https://europa.eu/newsroom/ecpc-failover/pdf/ip-26-1444_en.pdf) |

#### United Kingdom

- HM Treasury designated the first Critical Third Parties on 10 July 2026 under the Critical Third Parties (Designation) Regulations 2026, the first designations since the UK regime came into force on 1 January 2025. The Bank of England, PRA, and FCA began overseeing them on 13 July 2026. [hsfkramer](https://www.hsfkramer.com/de/notes/fsrandcorpcrime/2026-posts/hm-treasury-makes-first-designations-under-uk-ctp-regime)[bankofengland](https://www.bankofengland.co.uk/news/2026/july/uk-financial-regulators-to-begin-overseeing-critical-third-parties-announced-by-hmt)
- HM Treasury expects its risk-based approach to designate only a small number of providers whose failure could pose wider risks to the UK financial sector. [hsfkramer](https://www.hsfkramer.com/de/notes/fsrandcorpcrime/2026-posts/hm-treasury-makes-first-designations-under-uk-ctp-regime)
- New material third-party reporting rules require in-scope firms to maintain and annually submit registers of material third-party arrangements from 18 March 2027, and the data will help regulators identify future CTP candidates. [mofo](https://www.mofo.com/pdf/resources/insights/260716-uk-announces-list-of-first-critical-third-parties)
- The PRA's outsourcing and third-party risk management supervisory statement (SS2/21) and the FCA's operational resilience rules continue to apply to firms, which must remain within impact tolerances for important business services.

#### International and Cross-Sector Standards

| Source | Contribution |
| --- | --- |
| FSB Toolkit for Enhancing Third-Party Risk Management and Oversight (2023) | Common terminology and practices for financial institutions and authorities, including critical service identification |
| Basel Committee Principles for Operational Resilience (2021) | Mapping of dependencies and tolerance for disruption |
| US Interagency Guidance on Third-Party Relationships: Risk Management (2023) | Lifecycle risk management expectations for US banking organizations |
| NIST SP 800-161 Rev. 1 and NIST CSF 2.0 (Govern function, supply chain risk management category) | Cybersecurity supply chain risk management practices |
| ISO/IEC 27036 and ISO/IEC 27002:2022 controls on supplier relationships | Information security in supplier relationships and cloud services |
| ISO 31000 and ISO 22301 | Risk management and business continuity management foundations |

These regimes overlap. A single register of arrangements, a single dependency map, and a single exit-plan library can serve DORA, UK, and other regimes when designed with a common data model.

### Governance and Operating Model

| Role | Responsibility |
| --- | --- |
| Board and senior management | Approve risk appetite and concentration limits; own the third-party strategy; receive concentration reporting |
| Business owner of the arrangement | Accountable for the supplier relationship, performance, and exit plan |
| TPRM function (second line) | Methodology, tiering, challenge, aggregate and concentration reporting |
| Information security, resilience, and privacy | Specialist assessments and testing |
| Procurement and legal | Sourcing, contract negotiation, clause compliance |
| Internal audit (third line) | Independent assurance over the framework |

**Key risk indicators (KRIs)** for the dashboard:

| KRI | Purpose |
| --- | --- |
| Percentage of critical arrangements with a tested exit plan | Exit readiness |
| Criticality-weighted HHI or $N_{eff}$ by service category | Provider concentration |
| Maximum dependency exposure $E_d$ across all fourth parties | Hidden concentration |
| Percentage of critical suppliers with documented subcontractor chains | Fourth-party visibility |
| Percentage of contracts containing all required clauses | Contract compliance |
| Open high-severity findings past due date | Remediation discipline |
| Time to detect and escalate a provider incident | Monitoring effectiveness |
| Percentage of critical suppliers with attestation older than 12 months | Assurance currency |

Concentration limits should be set per service category and should refer to **impact on important services**, not only to spend share. [Inference] Thresholds such as "no more than 80% exposure to any single dependency without a tested exit plan" are policy choices that need justification against the institution's impact tolerances.

### Due Diligence and Contracting

#### Due Diligence Domains

| Domain | Evidence examples |
| --- | --- |
| Security | Independent audit reports (for example SOC 2 Type II or ISO/IEC 27001 certificates with scope statements), penetration test summaries, vulnerability management metrics |
| Resilience | Architecture overview, recovery objectives, DR test results, history of incidents |
| Data protection | Processing locations, sub-processor list, encryption and key management |
| Financial health | Financial statements, ownership structure, insurance cover |
| Compliance | Licenses, sanctions screening, regulatory actions |
| Subcontracting | Material subcontractors, how they are managed, concentration within the vendor's own stack |
| Substitutability | Data formats, API portability, migration tooling, contractual exit support |

#### Contract Clause Checklist (aligned with DORA Art. 30)

| Area | Typical clause |
| --- | --- |
| Services and locations | Clear description of services; countries and regions where services and data are processed |
| Service levels | Precise quantitative and qualitative targets, reporting obligations, and remedies |
| Data protection | Availability, authenticity, integrity, and confidentiality provisions; access, recovery, and return of data, including on insolvency |
| Incident support | Assistance at no extra cost or at a predefined cost when an incident occurs |
| Cooperation with authorities | Obligation to cooperate with competent and resolution authorities |
| Audit and access | Unrestricted rights of access, inspection, and audit for the entity and its regulators |
| Security measures | Minimum security standards; participation in the customer's security awareness and testing programs |
| Resilience testing | Participation in business continuity testing and, where required, threat-led penetration testing |
| Subcontracting | Conditions for subcontracting, notice, flow-down of obligations, right to object |
| Termination | Termination rights, notice periods, transition period, and exit assistance |
| Business continuity | Obligation to implement and test contingency plans |

#### Register Entry Example

The following YAML is an illustrative simplified structure. Regulatory templates for the register of information define the official fields and identifiers.

```yaml
arrangement_id: ARR-2026-0412
provider:
  legal_name: ExampleCloud Ltd
  lei: "5493001KJTIIGC8Y1R12"        # illustrative identifier
  ultimate_parent: ExampleCloud Holdings
service:
  type: iaas_cloud_hosting
  supports_critical_or_important_function: true
  functions_supported: [payments_processing, customer_portal]
  data_classification: confidential
  processing_locations: [IE, DE]
contract:
  start: 2024-03-01
  renewal: 2027-02-28
  audit_rights: true
  exit_assistance_months: 12
subcontractors:
  - name: EdgeDNS Corp
    role: dns_and_traffic_management
    material: true
concentration:
  provider_share_of_critical_workloads: 0.62
  substitutability: medium
  exit_plan_last_tested: 2026-05-14
```

### Continuous Monitoring

| Signal | Source | Use |
| --- | --- | --- |
| Provider status and incident feeds | Status pages, notifications, RSS or webhooks | Early detection of degradation |
| Security posture | External attack-surface ratings, vulnerability disclosures, breach reports | Trigger reassessment |
| Assurance artifacts | Annual attestations, certificate expiry, audit findings | Keep due diligence current |
| Financial and corporate signals | Credit indicators, acquisitions, leadership changes | Early warning of viability issues |
| Software composition | SBOMs and vulnerability exploitability statements from vendors | Component-level exposure |
| Performance | SLA metrics, synthetic transactions from the customer side | Verify provider-reported figures independently |
| Regulatory and geopolitical events | Sanctions lists, export controls, designation decisions | Jurisdictional risk |

Independent monitoring from the customer's side (synthetic probes through each critical dependency path) is stronger evidence than provider-reported availability, and it exposes hidden shared layers.

### Resilience Architecture and Exit Strategies

#### Resilience Patterns

| Pattern | Description | Concentration effect | Caveats |
| --- | --- | --- | --- |
| Multi-AZ within a region | Spread across availability zones | Reduces facility-level risk only | Regional control-plane failures still affect all zones |
| Multi-region, same provider | Active-active or warm standby in other regions | Reduces regional risk | Provider-wide faults, shared identity and billing planes, and shared global services remain |
| Multi-cloud | Critical services run on two providers | Reduces provider concentration | Cost, skills, data synchronization, lowest-common-denominator design; hidden shared dependencies such as DNS or identity can persist |
| Hybrid or on-premises fallback | Core capability can run in owned facilities | Strong exit option | Capacity and currency of the fallback must be maintained |
| Portable abstractions | Open standards, containers, infrastructure as code, open data formats | Lowers switching cost | Managed proprietary services reduce portability |
| Static stability and graceful degradation | Systems keep running without calling control planes | Reduces dependence on provider management APIs | Needs deliberate design and testing |
| Independent control paths | Out-of-band DNS, identity break-glass, communications outside primary provider | Removes common-cause links | Must be tested regularly |
| Escrow arrangements | Source code or SaaS environment escrow for critical vendors | Mitigates vendor failure | Operability of escrowed material must be verified |
| Manual or alternate process | Business workaround when technology fails | Maintains minimum service | Staff training and capacity limits |

Analyses of the 2025 outages warned that fallback environments can fail through unforeseen DNS and identity interlocks, which is why dependency mapping must precede redundancy investment. [cxotoday](https://cxotoday.com/news-analysis/have-cloud-outages-become-more-frequent-or-is-the-internet-more-dependent/)

#### Stressed and Non-Stressed Exit

- **Non-stressed exit**: a planned transition, for example at contract end or on strategic change, with time to migrate.
- **Stressed exit**: the provider fails, becomes insolvent, loses a licence, is sanctioned, or becomes unusable. The plan must work with limited or no provider cooperation, which affects data access and runtime availability.

```mermaid
flowchart TD
    A["Trigger: provider failure, insolvency, regulatory action, or sustained breach"] --> B{"Can service continue within impact tolerance?"}
    B -- "Yes" --> C["Invoke contingency measures and monitor"]
    B -- "No" --> D["Activate exit or failover plan"]
    D --> E{"Alternative provider or in-house capability ready?"}
    E -- "Yes" --> F["Fail over critical workloads and restore data from independent backups"]
    E -- "No" --> G["Invoke manual or degraded-service procedures and notify regulators and customers"]
    F --> H["Stabilise service and communicate"]
    G --> H
    H --> I["Run transition programme: migrate, validate, decommission"]
    I --> J["Post-incident review and update dependency map and exit plan"]
    C --> J
```

#### Testing

| Test | Objective |
| --- | --- |
| Tabletop exercise | Rehearse decisions, communications, and escalation for a severe provider failure |
| Technical failover test | Prove that workloads and data can be recovered at the alternate location |
| Backup restoration test | Confirm backups are independent of the failed provider and restorable |
| Dependency fault injection | Verify behavior when DNS, identity, or a SaaS API becomes unavailable |
| Exit rehearsal | Demonstrate data extraction and migration for a representative workload |
| Threat-led or scenario testing | Test severe but plausible scenarios against impact tolerances; for EU financial entities this complements TLPT obligations under DORA |

Record the results against objectives (recovery time and recovery point objectives, impact tolerance) and track remediation of gaps.

### Software Supply Chain Controls

- **Inventory**: maintain SBOMs for products you build and request them from suppliers. VEX statements reduce noise by stating whether a vulnerability is exploitable in a given product.
- **Provenance and integrity**: signed artifacts, verifiable build provenance (for example SLSA levels), pinned dependency versions, and private mirrors for critical packages.
- **Controlled update adoption**: staged rollouts, canary groups, and update rings for vendor agents and content updates, so that a faulty update does not reach every system at once. Contractual rights to defer non-emergency updates support this.
- **Vendor security cadence**: patch SLAs, disclosure commitments, and evidence of secure development practices.
- **Open source**: identify critical packages and maintainers, track end-of-life, and contribute to or fund critical dependencies where appropriate.

### AI and Emerging Dependencies

AI services introduce new concentration channels: model providers, accelerator capacity, and specialized data sources.

- Commentators observed that an AWS outage also affected a leading AI provider, showing intertwined risk across the AI infrastructure stack. [geekwire](https://www.geekwire.com/2025/column-the-aws-outage-is-a-warning-about-the-risks-of-digital-dependance-and-ai-infrastructure/)
- A January 2026 UK Treasury Committee report recommended designating major AI and cloud providers as critical third parties by the end of 2026. [mofo](https://www.mofo.com/resources/insights/260716-uk-announces-list-of-first-critical-third-parties)
- Practical controls: abstraction layers that allow model substitution, regression evaluation suites run before switching models, contractual notice for model deprecation, data-use and retention terms, fallback to smaller or self-hosted models for critical flows, and monitoring of provider-side changes in model behavior.

### Sustainability and ESG Dimension

- **Supplier sustainability due diligence**: assess labour, human-rights, and environmental practices in the supply chain. EU sustainability due diligence and reporting rules have been subject to ongoing legislative change, so confirm current scope and timelines [verify].
- **Scope 3 emissions**: purchased cloud, hardware, and outsourced services contribute to value-chain emissions, so supplier emissions data and energy sourcing belong in vendor selection.
- **Physical resource dependencies**: data-centre power, cooling water, and grid capacity create location-specific concentration. [Inference] Climate-related events and grid constraints may increasingly affect regional concentration assessments.
- **Digital sovereignty and strategic autonomy**: dependence on non-domestic providers is treated in policy discussions as a strategic risk. It should be assessed alongside technical resilience, not as a substitute for it.

### Maturity Model

| Level | Characteristics |
| --- | --- |
| 1. Ad hoc | Vendor list in spreadsheets; assessments at onboarding only; no fourth-party view |
| 2. Defined | Policy and tiering; standard due diligence questionnaire; basic contract templates |
| 3. Managed | Central register of arrangements; periodic reassessment; exit plans for critical suppliers; provider-level concentration reporting |
| 4. Measured | Dependency graphs including fourth parties; KRIs and limits; tested exit and failover plans; independent monitoring |
| 5. Optimized | Continuous, automated risk signals; scenario-based sector and systemic analysis; design for portability by default; regulator-ready evidence generated from operations |

### Common Pitfalls

- Equating **spend share** with risk share. A small contract can carry a critical dependency.
- Counting providers instead of mapping **dependencies**, which hides shared fourth parties.
- Treating multi-region or multi-cloud deployment as proof of resilience without testing for common control planes.
- Producing exit plans that have never been executed and assume provider cooperation that a stressed exit will not have.
- Relying on questionnaires and certificates whose scope does not cover the service actually consumed.
- Letting contracts for critical services lack audit, subcontracting, data-return, and transition provisions.
- Assuming that regulatory designation of a critical provider reduces the customer's own accountability.
- Ignoring non-technology concentration such as a single logistics supplier, a single professional-services firm, or a single key person at a vendor.

**Key Points**

- Third-party risk is managed across a lifecycle from sourcing to exit. Concentration risk is the portfolio-level view of the same dependencies.
- Measure concentration with criticality-weighted indices and transitive dependency exposure, and correct for common-cause failure.
- EU and UK regimes now supervise critical providers directly (DORA CTPP oversight and the UK Critical Third Parties regime), while regulated entities keep full responsibility for their own resilience.
- Registers of arrangements, tested exit strategies, and contractual rights are the core evidence expected by supervisors.
- Resilience engineering must address hidden shared layers, and exit plans must be tested for stressed scenarios.

**Related Topics**

- DORA register of information, ICT incident reporting, and threat-led penetration testing
- UK operational resilience: important business services, impact tolerances, and the Critical Third Parties regime
- NIS2 supply-chain security measures
- Cloud exit planning and cloud switching rights under the Data Act
- Software supply-chain security: SBOM, VEX, SLSA, and artifact signing
- Business continuity management and disaster recovery design
- Systemic risk and financial stability analysis of technology dependencies
- AI vendor risk management and model governance
- Supplier ESG due diligence and Scope 3 emissions accounting
- Digital sovereignty and sovereign cloud options