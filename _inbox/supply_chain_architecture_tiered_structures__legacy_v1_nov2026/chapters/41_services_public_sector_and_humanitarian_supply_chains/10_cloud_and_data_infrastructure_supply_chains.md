## Cloud and Data Infrastructure Supply Chains


### Scope and Definitions

A **cloud and data infrastructure supply chain** is the layered network of suppliers, assets and dependencies that lets an organization compute, store, move and protect data on shared infrastructure. It runs from raw materials, chips and electricity up through data centres, networks, platforms and software services to the mission applications and datasets that a Tier-0 organization (the acquirer or service owner) actually cares about.

It behaves like a classic tiered supply chain: direct suppliers depend on their own suppliers, and exposure at deep tiers is invisible to the buyer. It also has three distinctive properties:

- **Extreme concentration.** A handful of hyperscalers, a few chip and memory manufacturers, and a few edge, DNS and identity providers underpin most services.
- **Shared fate.** Many "independent" services share the same regions, control planes or upstream providers, so they fail together.
- **Jurisdictional exposure.** The legal system that governs a provider, its parent and its sub-processors determines who can compel access to data or switch off service.

**Software Bill of Materials (SBOM)** is used below in its standard sense: a machine-readable inventory of the components inside a piece of software. It is one tool for making deep tiers visible.

**Key Points**

- Cloud supply chain risk has four layers: physical (hardware, power, facilities), logical (networks, control planes, shared internet services), software and configuration, and data.
- Resilience is limited less by any single provider's reliability than by hidden common dependencies and by the difficulty of leaving a provider.
- Regulation in 2025–2026 has moved from "trust the provider" toward mapped dependencies, tested exit plans, direct oversight of critical providers and graded sovereignty requirements.
- Public-sector, service-delivery and humanitarian organizations carry heightened exposure because of data sensitivity, mission continuity needs, limited bargaining power and constrained field connectivity.

### Tiered Structure of Cloud and Data Infrastructure

(svg_diagram) The diagram below presents the supply chain as tiers, from the mission owner down to materials.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 480" width="100%" role="img" aria-labelledby="stack-title">
<title id="stack-title">Cloud and Data Infrastructure Tier Stack (svg_diagram)</title>
<rect width="800" height="480" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Cloud and Data Infrastructure Tier Stack (svg_diagram)</text>
<rect x="20" y="44" width="760" height="46" rx="6" fill="#bbf7d0" stroke="#14532d" stroke-width="1.3" />
<text x="36" y="63" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Tier 0 · Mission services and data</text>
<text x="36" y="81" font-family="sans-serif" font-size="12" fill="#111827">Agency portals, case management, logistics and registration platforms, health and beneficiary records</text>
<rect x="20" y="100" width="760" height="46" rx="6" fill="#bfdbfe" stroke="#1e3a8a" stroke-width="1.3" />
<text x="36" y="119" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Tier 1 · SaaS, integrators and managed service providers</text>
<text x="36" y="137" font-family="sans-serif" font-size="12" fill="#111827">Business applications, MSPs, systems integrators, data and analytics vendors, AI service APIs</text>
<rect x="20" y="156" width="760" height="46" rx="6" fill="#fed7aa" stroke="#9a3412" stroke-width="1.3" />
<text x="36" y="175" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Tier 2 · Cloud platform (IaaS / PaaS)</text>
<text x="36" y="193" font-family="sans-serif" font-size="12" fill="#111827">Hyperscalers, sovereign and regional clouds, government clouds, colocation and private cloud</text>
<rect x="20" y="212" width="760" height="46" rx="6" fill="#e9d5ff" stroke="#6b21a8" stroke-width="1.3" />
<text x="36" y="231" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Tier 3 · Shared internet and trust services</text>
<text x="36" y="249" font-family="sans-serif" font-size="12" fill="#111827">DNS, CDN, identity providers, certificate authorities, carriers, internet exchanges, subsea cables, satellite links</text>
<rect x="20" y="268" width="760" height="46" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="1.3" />
<text x="36" y="287" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Tier 4 · Facilities and energy</text>
<text x="36" y="305" font-family="sans-serif" font-size="12" fill="#111827">Data centre sites, grid connection, transformers and switchgear, backup generation, cooling, water, land and permits</text>
<rect x="20" y="324" width="760" height="46" rx="6" fill="#fef08a" stroke="#854d0e" stroke-width="1.3" />
<text x="36" y="343" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Tier 5 · Hardware</text>
<text x="36" y="361" font-family="sans-serif" font-size="12" fill="#111827">Servers, CPUs, GPUs and accelerators, memory (DRAM, HBM), storage, network equipment, optics, firmware</text>
<rect x="20" y="380" width="760" height="46" rx="6" fill="#fecaca" stroke="#991b1b" stroke-width="1.3" />
<text x="36" y="399" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Tier 6 · Fabrication and materials</text>
<text x="36" y="417" font-family="sans-serif" font-size="12" fill="#111827">Wafers and foundries, packaging, substrates, specialty gases, copper, electrical steel, fibre-optic glass</text>

<text x="400" y="450" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">Failures and legal exposure propagate upward. Visibility to Tier 0 decreases with depth.</text>

<text x="400" y="468" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">Each tier can have its own sub-tiers, sub-processors and shared single points of failure.</text>

</svg>

#### Mapping to Classic Supply Chain Concepts

| Physical supply chain concept | Cloud and data equivalent |
| --- | --- |
| Tier-1 / Tier-2 / Tier-N suppliers | SaaS vendor → cloud platform → internet and trust services → facilities → hardware → materials |
| Sole-source component | Single region, single control plane, single DNS or identity provider, single HBM or accelerator source |
| Safety stock | Reserved capacity, warm standby, offline copies and spare field hardware |
| Dual sourcing | Multi-region, multi-cloud or hybrid, with portable architecture |
| Supplier audit | Provider attestations, certifications, oversight reports, penetration tests, customer audits |
| Country-of-origin and sanctions risk | Provider jurisdiction, ownership, access-compulsion laws, sanctions compliance |
| Exit and re-sourcing cost | Switching costs, egress, re-platforming, retraining, data conversion |
| Lead time | Grid interconnection, equipment delivery, capacity reservation windows |

### Physical and Hardware Supply Chain

Demand for AI and general cloud capacity has stretched the physical layers well beyond chips. Figures below come from industry analyses and trade reporting. Treat them as indicative and verify against primary sources.

| Layer | Typical bottleneck | Why it matters to tenants |
| --- | --- | --- |
| Advanced logic wafers and packaging | Few leading-edge foundries; advanced packaging capacity | Accelerator availability and price |
| High-bandwidth memory (HBM) and DRAM | Very few suppliers, geographically concentrated | Accelerator output and server cost |
| Package substrates and specialty materials | Concentrated suppliers of substrate films, glass cloth and helium | Production delays upstream of the chip |
| Power equipment | Large transformers, switchgear, high-voltage breakers, gas turbines | New capacity delayed regardless of chip supply |
| Grid interconnection | Utility queues and permitting | Regional capacity, pricing and siting |
| Cooling and rack power density | Liquid cooling, higher power per rack | Retrofit cost, facility suitability |
| Optics and networking | Transceivers, switches, fibre | Cluster build-out and east-west bandwidth |

Reported points:

- Data centres account for about 1.5% of global electricity consumption, and in established markets they can account for 20% to 30% of local electricity use. [helpnetsecurity](https://www.helpnetsecurity.com/2026/07/07/ai-data-centers-demand-expansion/)
- Large power transformers have lead times measured in years, and switchgear also requires long delivery schedules. [helpnetsecurity](https://www.helpnetsecurity.com/2026/07/07/ai-data-centers-demand-expansion/)
- One industry analysis estimates that securing grid power for a new data centre in 2026 typically takes 24 to 72 months, with some large-load connections in constrained regions quoted at five to seven years. [inflect](https://inflect.com/blog/data-center-power-shortage-2026-why-grid-capacity-is-now-the-bigger-constraint-than-gpus)
- Another analysis reports that roughly 80% of HBM is made in South Korea and that a single Japanese firm supplies more than 95% of a key substrate film. [Inference] These are opinion-piece figures, and the concentration pattern is more reliable than the exact percentages. [semiengineering](https://semiengineering.com/data-center-ai-growth-faces-challenging-bottlenecks/)
- Trade reporting describes shortages in 2026 spreading beyond semiconductors into helium, substrate materials, power components, optics and thermal infrastructure at the same time. [supplychainconnect](https://www.supplychainconnect.com/procurement/article/55384522/the-2026-supply-chain-supercycle-why-ai-infrastructure-shortages-run-deeper-than-the-chip)

**Implications for tenants**

1. Capacity is not infinitely elastic. During regional shortages, reserved capacity or committed-use agreements can be the difference between getting hardware and queuing.
2. Pricing power sits upstream. Structural cost increases in memory and power can propagate into cloud and AI service prices.
3. New regions and sovereign deployments inherit the same equipment constraints. A "local" cloud still depends on transformers, chips and optics from global suppliers.
4. Physical risk is now kinetic and climatic as well as technical. A Cloudflare review of early-2026 internet disruptions reported drone strikes that damaged AWS data centres in the United Arab Emirates and Bahrain, and described warfare directly damaging cloud sites as a new risk category. It also recorded power failures and storm damage as major causes of disruption elsewhere. [itbrief](https://itbrief.com.au/story/cloudflare-flags-surge-in-major-internet-outages-worldwide)[itbrief](https://itbrief.com.au/story/cloudflare-flags-surge-in-major-internet-outages-worldwide)

### Logical and Operational Supply Chain

#### Shared Control-Plane and Internet Dependencies

Many outages originate not in compute or storage but in **control planes and shared services**: DNS, identity, configuration distribution, routing and edge networks. A service can be "multi-AZ" and still depend on a single global control service.

| Shared dependency | Typical failure mode | Mitigation pattern |
| --- | --- | --- |
| DNS (authoritative and resolver) | Automation fault, misconfiguration, provider outage | Multiple authoritative providers; low-TTL records for critical names; cached fallbacks |
| CDN and edge or WAF | Bad configuration push, routing change | Multi-CDN; origin bypass procedure; staged rollouts |
| Identity provider (IdP) | Outage blocks all logins, including admin | Break-glass accounts outside the primary IdP; local authentication for recovery |
| Regional control plane | Control-plane degradation while the data plane runs | Static stability: run on pre-provisioned capacity without needing control-plane calls |
| Certificate authorities and PKI | Expired or revoked certificates, CA distrust | Automated renewal; short validity with monitoring; multiple CAs |
| Carriers, IXPs and subsea cables | Cable cuts, shutdowns, routing leaks | Diverse paths and carriers; satellite or cellular out-of-band links |
| Observability and incident tooling | Monitoring hosted on the failing platform | Independent monitoring and communications channels |

#### Fourth Parties and Nested Concentration

An organization may sign contracts with five SaaS vendors and believe it is diversified, while all five run on the same cloud region. This is **nested concentration**: Tier-1 diversification can collapse into Tier-2 or Tier-3 concentration. Regulators now require mapping of this chain. For example, DORA obliges financial firms to map the length and complexity of subcontractor chains supporting critical or important functions. [thestack](https://www.thestack.technology/europe-designates-19-tech-firms-critical-suppliers-under-dora/)

#### Provider Actions as a Supply Risk

A supplier's own governance can interrupt service:

- A May 2026 outage at a platform company was caused by an automated account suspension on Google Cloud, and it led to widespread downtime for that company's customers. [incidenthub](https://blog.incidenthub.cloud/h1-2026-cloud-saas-reliability-report)
- The email account of the International Criminal Court's prosecutor was suspended in 2025, forcing a move to a Swiss email provider. Analysts also point out that the US CLOUD Act lets US authorities compel a US-headquartered provider to hand over data it controls wherever the servers are located. [justiceinfo](https://www.justiceinfo.net/en?p=156691)[sota](https://sota.io/blog/icc-microsoft-opendesk-migration-cloud-act-sanctions-case-study-2026)

Account-level suspension, sanctions compliance and compelled-disclosure laws are therefore supply-continuity risks, not only privacy ones.

### Software and Configuration Supply Chain within Cloud Estates

Cloud estates add their own software supply chain on top of the provider's:

| Component | Risk | Control |
| --- | --- | --- |
| Machine and container images, marketplace images | Unpatched or malicious base layers | Signed images, minimal bases, image scanning, internal registries |
| Infrastructure-as-code modules and providers | Compromised or typosquatted modules | Pin versions and digests; mirror modules; review diffs |
| CI/CD pipelines and runners | Secret theft, tampered builds | Ephemeral runners, OIDC federation, least-privilege tokens |
| SaaS-to-SaaS integrations and OAuth tokens | Stolen tokens used to read data across tenants | Token scoping, rotation, anomaly detection, inventory of integrations |
| Provider firmware and hypervisor stack | Out of tenant control | Rely on provider attestations and confidential-computing evidence |
| Managed AI and data APIs | Model, dataset and prompt-handling dependencies | Contractual transparency, data-use restrictions, AI-specific bills of materials |

A **runtime SBOM** (an inventory of what is actually deployed in a production environment) is increasingly requested for cloud services. [Inference] Providers vary in what they will disclose, so negotiate scope and format early.

### Data Supply Chains

Data has its own tiered chain: origin, ingestion, storage, processing, serving and consumption. Each stage can sit with a different supplier in a different jurisdiction.

```mermaid
flowchart LR
    S["Sources: field teams, partners, sensors, registries"] --> I["Ingestion and transfer"]
    I --> L["Storage: lake or warehouse"]
    L --> P["Processing and analytics"]
    P --> V["Serving: APIs, dashboards, exports"]
    V --> C["Consumers: agencies, NGOs, public"]
    K["Key custody: HSM or external KMS"] -.-> L
    G["Governance: lineage, residency, retention, sharing terms"] -.-> I
    G -.-> L
    G -.-> P
    B["Immutable backup at a second provider"] -.-> L
```

**Data-supply-chain controls**

- **Lineage and provenance:** record where data came from, who transformed it and under what authority. This is the data analogue of component provenance.
- **Residency and jurisdiction:** know where data is stored, processed, backed up and administered from, and which laws may compel disclosure.
- **Key custody:** customer-managed or externally held keys (including external key managers or HSMs) limit what a provider can disclose or be forced to disclose. They add operational dependency, so test key availability during recovery.
- **Open formats and interfaces:** columnar and table formats, S3-compatible object APIs and standard SQL reduce lock-in. Proprietary formats raise exit cost.
- **Metadata sensitivity:** metadata (who contacted whom, locations, access patterns) can be as sensitive as content, especially for protection and humanitarian work.
- **Sub-processor chains:** map every party that touches the data, including support staff and analytics vendors. Humanitarian guidance specifically flags long chains of subcontractors out of effective control, further processing incompatible with the original purpose, and extra retention by providers or their subcontractors. [cambridge](https://www.cambridge.org/core/product/0F165A8DC73F68B05680984775908751/core-reader)
- **Immutable, independent backups:** keep at least one copy outside the primary provider's administrative domain so a suspension, compromise or outage cannot remove every copy.

### Concentration, Correlated Failure and Resilience Mathematics

All figures in this section are illustrative.

#### Serial Dependency Chains

If a service needs $n$ dependencies in series, each with availability $A_i$:

$$A_{\text{serial}}=\prod_{i=1}^{n}A_i$$

**Example.** Five serial dependencies at 99.95% each give $0.9995^5\approx 0.9975$, or about 99.75%. That is roughly 21.9 hours of expected downtime per year, much worse than any single component suggests.

#### Parallel Redundancy

For $m$ independent redundant paths:

$$A_{\text{parallel}}=1-\prod_{j=1}^{m}(1-A_j)$$

#### Common-Cause Failure (Beta-Factor Model)

Independence is the usual false assumption. With a pair of redundant units each with unavailability $q$ and a common-cause fraction $\beta$:

$$Q_{\text{system}}\approx \beta q+\big((1-\beta)q\big)^2$$

**Example.** Take $q=0.0005$ (99.95% availability) and $\beta=0.1$. Then $Q\approx 0.00005+(0.00045)^2\approx 5.02\times10^{-5}$, so availability is about 99.995%, or about 26 minutes of downtime per year. Under a naive independence assumption, $Q=q^2=2.5\times10^{-7}$, or about 8 seconds per year. Even a 10% shared-cause fraction dominates the result. Duplicating a service inside the same provider, region or control plane buys much less than the arithmetic suggests.

#### Provider Concentration

The Herfindahl–Hirschman Index (HHI) over the share $s_i$ of critical workloads at each provider:

$$\text{HHI}=\sum_i s_i^2$$

**Example.** Shares of 70%, 20% and 10% give $\text{HHI}=0.49+0.04+0.01=0.54$ (5,400 on the 10,000 scale), which signals high concentration. This measures only concentration in the primary contract layer. Compute it again at Tier 2, Tier 3 and the region level, because nested concentration hides there.

#### Impact Tolerance

For each important service, recovery must fit inside the maximum tolerable period of disruption (MTPD):

$$\text{RTO}+\text{WRT}\le \text{MTPD}$$

Here RTO is the recovery time objective for technology and WRT is the work recovery time (validation, reprocessing, backlog clearing) needed before the service is genuinely usable.

#### Correlated Failover Demand

When a large provider or region fails, many customers try to shift to the same alternative at once. [Inference] Spare capacity at the target region or provider is then itself contended, so reserved or pre-provisioned failover capacity is more reliable than "scale up on demand" plans.

### Incident Patterns 2024–2026

Selected public incidents illustrate the failure modes above. Details are from public reporting and incident write-ups and may be revised.

- **AWS us-east-1, October 20, 2025.** A major outage of about 15 hours, primarily in US-EAST-1, was attributed to a latent race condition in the DynamoDB DNS management system. It showed how an internal automation fault in a foundational service cascades widely. [beehiiv](https://konvoy.beehiiv.com/p/an-unreliable-future)
- **Azure Front Door, October 29, 2025.** An inadvertent configuration change in the edge network caused a global disruption. [beehiiv](https://konvoy.beehiiv.com/p/an-unreliable-future)
- **Cloudflare, November 18, 2025.** The company's CEO described it as the worst failure since 2019, and it originated in software meant to fight bots rather than in an attack. It was one of several back-to-back shared-service failures that autumn. [saobserver](https://saobserver.com/?p=47651)
- **Cloudflare, February 20, 2026.** A cleanup script with an empty API filter deleted about 1,100 customer-owned IP prefixes from the global routing table. It is another example of automation without guardrails at the edge layer. [365i](https://www.365i.co.uk/news/2026/02/24/cloudflare-outage-automation-deleted-1100-prefixes/)
- **Azure, February 2–3, 2026.** An outage affected Virtual Machines, Kubernetes Service and DevOps tooling for several hours. [incidenthub](https://blog.incidenthub.cloud/h1-2026-cloud-saas-reliability-report)
- **Gulf data centre strikes, early 2026.** See the physical-layer discussion above.
- **Aggregate view.** A cloud-outage insurer's report found that critical downtime in 2025 fell about 28% from a 2024 peak, to 175.3 hours, but that every major provider still suffered at least one impactful event. The first EU-wide DORA incident report (June 2026) found that 29% of major ICT incidents in 2025 originated with third-party providers. [reinsurancene](https://www.reinsurancene.ws/critical-cloud-outage-risk-remains-significant-despite-decline-in-occurrence-parametrix)[riskledger](https://riskledger.com/resources/dora-third-party-suppliers-guide)

**Pattern summary**

| Pattern | Typical root | Lesson |
| --- | --- | --- |
| Automation or configuration fault | Internal tooling at a foundational service | Staged rollouts, blast-radius limits and independent control paths |
| Shared service failure | DNS, CDN, identity | Treat these as Tier-3 single points of failure and diversify |
| Regional or physical event | Power, conflict, storms, cable cuts | Geographic diversity with tested failover |
| Provider governance action | Suspension, sanctions, legal compulsion | Contractual and technical independence for critical data and identity |
| Software supply chain compromise | Vendor updates, tokens, CI | Provenance, signing and least privilege |

### Dimensions for Services, Public-Sector and Humanitarian Contexts

#### Managed and Digital Services

- MSPs and SaaS vendors form a concentrated Tier-1 layer that inherits Tier-2 and Tier-3 risks, then passes them on to many customers at once.
- Service contracts should state the vendor's hosting providers, regions, sub-processors and change-notification duties. A vendor that moves hosting without notice changes the customer's risk without the customer knowing.
- Shared-service centres and BPO arrangements often concentrate public-sector data and processing at one supplier, so require explicit continuity and exit tests.

#### Public Sector

- **Mission continuity:** tax, benefits, health, emergency and identity services have impact tolerances measured in hours. Government cloud, sovereign cloud and on-premises or private cloud footprints coexist with commercial cloud.
- **Classification-based placement:** place workloads by sensitivity and criticality, not by a single cloud policy.
- **Procurement leverage:** public bodies increasingly use procurement to shape sovereignty and resilience requirements, as the regulatory section below shows.
- **Concentration in frameworks:** a government-wide framework that favours one provider can concentrate systemic risk. Assess aggregate dependency across ministries, not only per contract.
- **Skills and lock-in:** proprietary managed services increase the skill and conversion cost of exit. Weigh them against open alternatives for critical systems.

#### Humanitarian Organizations

| Factor | Implication |
| --- | --- |
| Highly sensitive data (protection cases, health, displacement, location) | Compromise or compelled disclosure can endanger affected people and damage trust |
| Neutrality and privileges and immunities | Outsourcing processing to a third-party cloud provider may put an organization's privileges and immunities at risk. |
| Government access laws | Organizations should weigh legislation that allows governments to compel disclosure from providers, and note that they depend on how the provider responds, including whether it will tell them. |
| Intermittent connectivity and shutdowns | Offline-first design, edge nodes, store-and-forward sync and satellite or cellular fallback |
| Donated credits and discounted programmes | Credits create lock-in and a cliff when they expire. Plan the exit before relying on them |
| Federated delivery through partners | Different partners control different tiers, and few have security staff. Shared services and consortium purchasing help |
| Weaponized dependency | Cloud, payments and communications access can be affected by sanctions and geopolitics [cambridge](https://www.cambridge.org/core/product/0F165A8DC73F68B05680984775908751/core-reader)[cambridge](https://www.cambridge.org/core/product/3BB97213A8D4F913AB353A1515903494/core-reader) |

An ICRC analysis of an earlier supply chain compromise argued that humanitarian organizations should consider data sovereignty and digital sovereignty, noting that their security assets include a mandate under international law and the trust generated by their principles. [icrc](https://blogs.icrc.org/law-and-policy/2021/03/18/solarwinds-hack-humanitarians/)

**Practical measures for humanitarian settings**

1. Classify data by harm potential. Keep the most sensitive categories on infrastructure the organization controls or with controlled key custody.
2. Prefer encryption with customer-held keys and minimize metadata sent to providers.
3. Maintain offline-capable tools and local copies for field operations.
4. Negotiate consortium terms and shared SLAs with providers.
5. Document a government-request handling procedure with each provider, including notification expectations.
6. Track credits and discounts as dependencies with their own expiry plans.

### Regulation and Policy in 2026

Status below is as of mid-November 2026. Several instruments are proposals or still being phased in, so verify current text and dates.

#### European Union

**DORA (Digital Operational Resilience Act).**

- DORA has applied since January 17, 2025. It covers ICT risk management, incident reporting, resilience testing, third-party ICT risk and information sharing for financial entities. [surecloud](https://www.surecloud.com/resource-hub/dora-compliance-guide)
- On November 18, 2025, the European Supervisory Authorities published the first list of 19 critical ICT third-party providers. The list includes Google Cloud, IBM, London Stock Exchange Group, Microsoft, Orange and Tata Consultancy Services and Amazon Web Services EMEA and Accenture. [eu regulators designate critical ict third party providers under dora +2](https://www.tlt.com/insights-and-events/insight/eu-regulators-designate-critical-ict-third-party-providers-under-dora)
- The list is to be updated and republished annually. Obligations on regulated customers apply regardless of whether a provider is designated. [fintech](https://fintech.global/2026/05/05/dora-ctpps-explained-rules-risks-and-obligations/)
- It matters beyond finance because DORA's contractual and exit-planning model is widely copied by other regulated sectors and public buyers.

**EU Data Act (Regulation (EU) 2023/2854), cloud switching.**

- The Act applies from September 12, 2025, including the switching rules. [ecorpit](https://ecorpit.com/eu-data-act-cloud-switching-fees-ban-january-2027/)
- From January 12, 2027, providers of data processing services may no longer impose switching charges; until then, reduced charges limited to directly linked costs are allowed. Switching charges are defined to include egress charges for the switch. [xictron](https://www.xictron.com/en/blog/data-act-cloud-provider-switching-2027-shops/)[wz-it](https://wz-it.com/en/blog/data-act-switching-charges-2027/)
- Contract terms that obstruct switching are prohibited, and the maximum notice period for switching is two months. [fast-lta](https://www.fast-lta.de/en/blog/eu-data-act-was-sich-f%C3%BCr-cloud-nutzer-%C3%A4ndert)
- Limits: egress charges for in-parallel use (for example, ongoing multi-cloud traffic) may still be charged up to cost. The ban covers switching, not everyday operational egress. [wz-it](https://wz-it.com/en/blog/data-act-switching-charges-2027/)
- A Council negotiating mandate on a "Digital Omnibus" was agreed on October 21, 2026 and Parliament had not yet voted. [Unverified] Whether it will alter cloud switching provisions should be checked as the legislative process continues. [ecorpit](https://ecorpit.com/eu-data-act-cloud-switching-fees-ban-january-2027/)

**Cloud and AI Development Act (CADA) proposal.**

- The European Commission published the proposal on June 3, 2026. It is a proposal, not yet law. [globalpolicywatch](https://globalpolicywatch.com/2026/06/the-eu-cloud-and-ai-development-act-in-depth)
- It introduces a cloud sovereignty framework with four Union assurance levels, linked to public-sector risk assessments and procurement, and a voluntary "EuroCloud Federation" for sharing public-sector cloud capacity. [simmons-simmons](https://www.simmons-simmons.com/en/publications/cmsd0ucrs0010tvy8f98vvfxl/outline-on-the-proposal-for-the-cloud-and-ai-development-act-cada-)
- It would require public authorities to consider "Union added value" as a non-price criterion in procurement for cloud and AI services and would codify an "open source first" principle for the EU public sector. [globalpolicywatch](https://globalpolicywatch.com/2026/06/the-eu-cloud-and-ai-development-act-in-depth)
- At the highest sovereignty level it would, by default, prohibit third-country corporate control, with rare exceptions. [drss](https://drss.io/reader/npub17rlkjdfr30xyrmtw3g8qfqaqch86hfazj4tdfze73ppqc5skrhrslqt24q/bec7784df320eb6530feaceb263417e95b02db6a725b6ca5639890c123c617c2)
- Reports say it restricts use of US hyperscalers for certain public-sector purposes but stops short of banning them. Reception has been mixed. One civil-society analysis argues it is more likely to preserve the status quo than to scale an open and interoperable European stack. [Matthew Finnegan +2](https://www.computerworld.com/article/4180801/eu-sets-out-plans-to-reduce-reliance-on-us-cloud-providers.html)

**NIS2, GDPR transfer rules and sector rules** also bear on cloud contracts and data location. [Unverified] Adequacy and transfer mechanisms between the EU and third countries have been subject to legal challenge, so confirm current status when designing cross-border architectures.

#### United Kingdom

On July 10, 2026, HM Treasury designated four major global cloud and technology providers as critical third parties to the UK financial system, effective July 13, 2026. [natlawreview](https://natlawreview.com/article/hm-treasury-designates-four-critical-third-parties-uk-financial-system)

#### United States

- **FedRAMP.** FedRAMP finalized its Consolidated Rules for 2026 (CR26) on June 25, 2026, bringing the automated 20x model and revised requirements for existing Rev5 holders into one ruleset. 20x certifications are organized into classes (Class A pilot, Class B Low, Class C Moderate) and a January 2026 request for comment calls for machine-readable authorization packages from all Rev5 providers. FedRAMP is expected to stop accepting new Rev5 certification applications on June 11, 2027. [FedRAMP News in 2026: Program Changes, 20x Updates, and Vendor Priorities +2](https://knoxsystems.com/resources/fedramp-news-2026)
- **Software supply chain policy.** US federal attestation memoranda were rescinded in January 2026 in favour of risk-based, contract-driven approaches. Agencies may still require SBOMs by contract, including a runtime-environment SBOM from cloud providers on request.
- **CLOUD Act.** US law allows authorities to compel US-headquartered providers to produce data they control wherever it is stored. [sota](https://sota.io/blog/icc-microsoft-opendesk-migration-cloud-act-sanctions-case-study-2026)

#### Regulatory Comparison

| Instrument | Type | Core idea | Practical consequence |
| --- | --- | --- | --- |
| DORA | Binding (EU, finance) | Third-party risk register, exit strategies, direct oversight of critical providers | Dependency mapping, contract clauses, exit tests |
| EU Data Act switching rules | Binding (EU) | Right to switch; no switching charges from January 12, 2027 | Exit cost falls; contract terms must support portability |
| CADA | Proposal (EU) | Graded sovereignty for public-sector cloud | Possible procurement tiers and sovereign options |
| UK CTP regime | Binding (UK, finance) | Oversight of designated critical third parties | Parallel to DORA oversight |
| FedRAMP CR26 / 20x | Binding for US federal cloud use | Authorization with continuous, machine-readable evidence | Faster authorizations, evidence automation |

### Sovereignty Models

"Sovereign cloud" covers several designs with different guarantees. Distinguish them by **who controls what**.

| Dimension | Question to ask |
| --- | --- |
| Data residency | Where are data, backups and metadata stored and processed? |
| Operational sovereignty | Who can administer the platform? From where? Under which legal control? |
| Technical isolation | Is the environment separated from the provider's global control plane and staff access? |
| Legal and ownership exposure | Does the parent company fall under foreign access-compulsion laws? |
| Key control | Who holds encryption keys, and can the provider be compelled to decrypt? |
| Supply chain autonomy | Does the stack depend on non-local hardware, software updates or support? |
| Exit and interoperability | Can workloads and data move to another provider with open formats and APIs? |

Common models:

1. **Region-level residency** in a hyperscaler's local region. It gives residency but limited operational or legal separation.
2. **Hyperscaler-operated sovereign partition.** For example, AWS announced general availability of its European Sovereign Cloud on January 15, 2026, with a first region in Brandenburg, Germany. It is described as physically and logically separate from other AWS regions. It is operated exclusively by EU residents located in the EU. It launched with more than 90 services. Independent commentary argues that, because the parent remains a US company, this is sovereignty by contract rather than sovereignty by law. [Inference] How far that matters depends on the workload's threat model and applicable law. [58977 aws launches european sovereign cloud plans eu expansion +4](https://chronicle.lu/category/ict-services/58977-aws-launches-european-sovereign-cloud-plans-eu-expansion)
3. **Partnership or licensed models**, where a local operator runs a hyperscaler's technology under local control. The degree of independence varies by design.
4. **European or national providers** and **private and government clouds**, including open-source stacks. They offer more legal alignment but may offer fewer managed services or less scale.
5. **Sovereign by design with portability.** Open interfaces and multi-provider architecture for critical systems.

**Example of a migration decision.** In February 2026 the French Health Data Hub decided to migrate from a US-based cloud provider to a European service to address persistent concerns about data control. [bain](https://www.bain.com/ru/insights/cloud-sovereignty-maintaining-control-without-losing-scale/)

[Inference] Sovereignty is a spectrum tied to the threat model. A procurement requirement should state which of the dimensions above matter for each workload class rather than use the word "sovereign" as a single pass/fail label.

### Dependency Mapping Method

```mermaid
flowchart TD
    A["Inventory critical services and impact tolerances"] --> B["Map direct providers: SaaS, MSP, cloud"]
    B --> C["Map sub-processors and fourth parties"]
    C --> D["Map shared control-plane dependencies: DNS, IAM, CDN, CAs, observability"]
    D --> E["Map regions, zones, sites and carriers"]
    E --> F["Score concentration and single points of failure"]
    F --> G{"Within impact tolerance?"}
    G -- "Yes" --> H["Monitor, re-map on change, test annually"]
    G -- "No" --> I["Choose mitigation: diversify, isolate, pre-provision, or accept with sign-off"]
    I --> J["Run failover and exit tests"]
    J --> F
```

**Example**

A dependency register entry (YAML) combining supplier, jurisdiction and exit data:

```yaml
service: citizen-benefits-portal
criticality: high
impact_tolerance: { mtpd_hours: 8, rto_hours: 4, rpo_minutes: 15 }
dependencies:
  - name: primary-cloud
    tier: 2
    type: iaas
    regions: [eu-central-1]
    jurisdiction: [EU, US-parent]
    sub_processors: [colo-operator-A, carrier-B]
    exit: { documented: true, last_tested: 2026-06-14, est_days: 45 }
  - name: edge-cdn
    tier: 3
    type: cdn
    alternatives: [cdn-B]
    failover_tested: false
  - name: identity-provider
    tier: 3
    type: idp
    break_glass: { exists: true, location: offline-hsm-vault }
  - name: sms-gateway
    tier: 1
    type: saas
    hosted_on: [secondary-cloud:eu-west-1]
data:
  residency: EU
  key_custody: customer-managed-external-kms
  backups: { provider: independent-object-store, immutable: true }
```

Computing which shared dependencies can take down multiple critical services (Python, using the `networkx` library; behaviour may vary by version):

```python
import networkx as nx

G = nx.DiGraph()
G.add_edges_from([
    ("citizen-portal", "cdn-A"), ("citizen-portal", "idp-X"),
    ("citizen-portal", "region-A1"), ("citizen-portal", "dns-A"),
    ("case-db", "region-A1"),
    ("notify-service", "sms-gateway"), ("sms-gateway", "region-B1"),
    ("idp-X", "region-A1"), ("cdn-A", "dns-A"),
])

critical = ["citizen-portal", "case-db", "notify-service"]
infra = ["region-A1", "region-B1", "cdn-A", "idp-X", "dns-A", "sms-gateway"]

for dep in infra:
    hit = [s for s in critical if nx.has_path(G, s, dep)]
    print(dep, len(hit), hit)
```

**Output**

```text
region-A1 2 ['citizen-portal', 'case-db']
region-B1 1 ['notify-service']
cdn-A 1 ['citizen-portal']
idp-X 1 ['citizen-portal']
dns-A 1 ['citizen-portal']
sms-gateway 1 ['notify-service']
```

`region-A1` is the shared single point of failure across two critical services. The `citizen-portal` also relies on several separate Tier-3 services, each of which can individually take it down.

### Resilience and Exit Architecture

#### Resilience Patterns

| Pattern | Description | Protects against | Typical trade-off |
| --- | --- | --- | --- |
| Multi-AZ within a region | Spread across zones | Facility or zone failures | Does not cover regional control-plane or provider-wide faults |
| Multi-region, single provider | Active-passive or active-active across regions | Regional events | Shared provider control plane, account and legal exposure remain |
| Static stability and cell-based design | Pre-provisioned capacity; limited blast radius per cell | Control-plane failures and bad deployments | More idle capacity; design discipline |
| Multi-cloud, active-passive | Warm or pilot-light standby at a second provider | Provider-wide failure, suspension | Duplicated tooling and skills; lowest-common-denominator risk |
| Hybrid and sovereign enclave | Critical data and functions on controlled infrastructure | Jurisdictional and governance risk | Capital and operations burden; fewer managed services |
| Independent core services | Separate DNS, identity, monitoring and communications | Shared-service outages | Extra integration |
| Offline and edge-first | Local operation with later sync | Connectivity loss, shutdowns | Conflict resolution; local device management |
| Immutable cross-provider backup | Copies outside the primary administrative domain | Account compromise, suspension, ransomware | Restore time and cost; key custody |

#### Exit and Portability

An **exit plan** distinguishes a *planned exit* (orderly migration) from a *stressed exit* (a provider fails, is sanctioned or becomes untenable). The stressed case is what regulators and risk managers test.

Bulk data transfer time is bounded by volume and effective bandwidth:

$$T_{\text{transfer}}=\frac{8D}{\eta B}$$

Here $D$ is the data volume in bytes, $B$ is link bandwidth in bits per second and $\eta$ is effective utilization.

**Example.** For $D=2\times10^{15}$ bytes (2 PB), $B=10^{10}$ bit/s (10 Gbit/s) and $\eta=0.8$: $T=\dfrac{1.6\times10^{16}}{8\times10^{9}}=2\times10^{6}$ seconds, or about 23 days. A realistic exit plan must therefore account for transfer time, application re-platforming and validation, which is why it needs periodic rehearsal and pre-staged copies for critical data.

**Exit-readiness checklist**

1. Critical workloads are described as code (infrastructure-as-code), using portable constructs where feasible.
2. Data sits in documented, open formats, with exports tested at representative scale.
3. Identity, keys, certificates and DNS can be recreated or transferred without the outgoing provider.
4. Runbooks, contacts and contractual exit-assistance terms exist and are current.
5. A second environment (cloud, sovereign or on-premises) has been exercised for the most critical services.
6. Exit cost, duration and residual risk are recorded and approved by the accountable owner.

### Contracting and Procurement

| Clause area | What to specify |
| --- | --- |
| Subcontractors and sub-processors | Disclosure, advance notice of change, flow-down of obligations, right to object |
| Location and jurisdiction | Storage, processing and administration locations; applicable law; change-of-control notice |
| Government access | Notification where lawful, challenge procedures, transparency reports, handling of foreign-law conflicts |
| Incident notification | Time limits, content, ongoing updates, access to root-cause analysis |
| Audit and oversight | Customer and regulator audit rights, pooled audits, evidence access |
| Resilience commitments | Recovery objectives, testing participation, capacity guarantees for failover |
| Exit and portability | Data return formats, assistance, minimum notice, no obstructive terms, transition support period |
| Security and supply chain | Attestations, vulnerability handling, SBOM or runtime SBOM on request, secure development practices |
| Termination and suspension | Notice and cure periods before suspension, data retrieval window after termination |
| Pricing and egress | Switching charges consistent with applicable law, egress transparency, credit expiry terms |

**Example**

Illustrative clause (adapt with legal counsel):

> The Provider shall not suspend, restrict or terminate access to the Customer's accounts or data other than (a) on at least [30] days' written notice specifying the grounds and offering a cure period, or (b) where immediate action is legally compelled, in which case the Provider shall notify the Customer without delay where lawful and shall make the Customer's data available for retrieval in an open, documented format for no less than [90] days. The Provider shall list all sub-processors and hosting locations, give [60] days' notice of any change, and shall, on request, provide a current runtime SBOM for the production environment supporting the Services.

### Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Provider HHI | $\sum s_i^2$ over critical workload shares, at each tier | Concentration at contract and infrastructure layers |
| Shared-dependency exposure | Number of critical services sharing a dependency (see the code example) | Single-point-of-failure ranking |
| Mapped-depth coverage | Share of critical services with Tier 3 and deeper dependencies mapped | Visibility |
| Tested-exit coverage | Share of critical services with an exit exercised within 12 months | Readiness |
| Failover success | Fraction of tests meeting RTO and RPO | Operational resilience |
| Time to detect and shift | Interval from provider incident to executed mitigation | Responsiveness |
| Third-party incident share | Share of incidents originating at providers | Oversight prioritization (the 2025 EU-wide figure was 29%) |
| Contract coverage | Share of critical contracts with required resilience and exit clauses | Governance |

### Worked Example

*A hypothetical national social-protection agency.*

1. **Inventory.** Three critical services: benefits portal, case database and notification service, each with an 8-hour maximum tolerable disruption.
2. **Mapping.** The portal uses an edge CDN, a cloud identity provider and one cloud region. The case database uses the same region. The notification service uses an SMS vendor that runs on a second cloud.
3. **Findings.** The shared region and the identity provider are single points of failure. Provider concentration is $\text{HHI}\approx0.74$ for workloads (85% at one provider, 15% at another). The CDN has no tested alternative. Exit has never been rehearsed, and the estimated bulk export is about 3 weeks.
4. **Decisions.**
   - Add a warm standby for the case database and portal in a second provider's EU region, with immutable backups in an independent object store.
   - Add a break-glass identity path independent of the primary IdP.
   - Contract a secondary CDN and test DNS failover.
   - Move key management to customer-controlled keys.
   - Rehearse a stressed exit for the case database annually.
5. **Contract updates.** Add sub-processor disclosure, suspension-notice and retrieval terms and a runtime SBOM request right.
6. **Outcome.** The agency records residual risk and accepts a longer recovery target for the notification service, where a manual fallback exists.

### Limitations and Pitfalls

- **Multi-cloud is not free resilience.** It adds complexity, cost and skill demands, and can reduce reliability if poorly executed or if shared dependencies remain.
- **False redundancy.** Duplicating inside the same region, account, identity provider or DNS provider leaves common-cause failures intact.
- **Lowest-common-denominator design.** Strict portability can forgo managed services that improve security and efficiency. Choose where portability is mandatory (critical data and identity) and where it is acceptable to commit.
- **Sovereignty labels are not guarantees.** Verify control of operations, legal exposure, key custody and supply chain autonomy, not marketing terms.
- **Compliance is not resilience.** Certifications and attestations describe controls at a point in time, and do not prove recovery works under stress.
- **Switching rules do not make migration trivial.** Legal limits on switching charges do not remove technical, skill and time costs.
- **Failover capacity can be contended.** During large events, alternatives may be saturated.
- **Visibility limits.** Deep tiers (materials, firmware, subcontractors) often remain unobservable, so rely on contractual disclosure, attestations and diversification.
- **Regulatory flux.** Several instruments in this area are proposals or are being amended, so dates and obligations may change.
- **Resource-constrained organizations** (small public bodies, NGOs) may not be able to run multi-provider operations. For them, shared services, consortium agreements and carefully chosen simple architectures can be more realistic than full redundancy.

### Implementation Roadmap

1. **Establish governance.** Name an accountable owner, define impact tolerances for important services, and agree a risk appetite for concentration and sovereignty.
2. **Inventory and classify.** List services and data, classify by criticality and sensitivity, and record jurisdiction and residency needs.
3. **Map dependencies to Tier 3 and below.** Capture sub-processors, shared control-plane services, regions and carriers. Keep the register current with change triggers.
4. **Score and prioritize.** Compute concentration and shared-dependency exposure. Rank single points of failure by impact.
5. **Design mitigations by workload class.** Choose from the pattern table (diversify, isolate, pre-provision, repatriate or accept). Align to sovereignty requirements per workload.
6. **Secure the data supply chain.** Implement key custody, immutable independent backups, open formats and lineage.
7. **Update contracts.** Add the clause set above at renewal, and use regulatory timelines (including the January 12, 2027 switching-charge rule for EU services) as leverage.
8. **Test.** Run failover tests, tabletop and technical exit exercises, and recovery-time validation. Record results and remediate.
9. **Monitor and report.** Track the metrics above, review provider incident reports and update the map after material provider changes.
10. **Prepare for field and degraded conditions.** For humanitarian and remote operations, validate offline modes, local replicas and out-of-band communications.

### Conclusion

Cloud and data infrastructure is a deep, concentrated and tightly coupled supply chain. A mission service at Tier 0 inherits the reliability, legal exposure and physical constraints of tiers it never contracts with, from SaaS vendors and hyperscalers to shared DNS and identity services, data centre power and memory chips. The most damaging weaknesses are usually hidden common dependencies and the practical difficulty of leaving a provider. They are less often a single provider's average uptime.

The 2025–2026 environment has raised the stakes. Large outages originating in automation and shared services, physical and geopolitical threats to facilities, and governance-driven access risks have all appeared. Regulation has responded with direct oversight of critical providers, mandatory dependency mapping and exit planning, abolition of switching charges from January 2027 in the EU, and proposed graded sovereignty rules for public-sector cloud. Public-sector and humanitarian organizations should treat dependency mapping, tested exit, controlled key custody, independent backups and clear contractual terms as baseline practice, and match the level of diversification and sovereignty to workload criticality and data sensitivity rather than to a single policy label.

### Related Topics

- Multi-tier supplier mapping, fourth-party risk and concentration risk management
- DORA register of information, critical ICT third-party oversight and exit strategy design
- EU Data Act switching and interoperability specifications; Digital Omnibus developments
- Cloud and AI Development Act, Union assurance levels and sovereign procurement
- Sovereign cloud architectures and customer-controlled key management (HSM, external KMS, confidential computing)
- FedRAMP 20x, Key Security Indicators and machine-readable authorization evidence
- Data centre power, grid interconnection, cooling and equipment lead-time planning
- Semiconductor, HBM and AI accelerator supply chains
- Subsea cable and internet routing resilience; satellite and out-of-band connectivity
- Cloud outage post-incident analysis and blast-radius engineering
- Software supply chain security, SBOM and runtime SBOM for cloud environments
- Humanitarian data protection, privileges and immunities and compelled-disclosure risk
- Offline-first and edge architectures for field operations
- Cloud exit rehearsal, data portability formats and FinOps for repatriation