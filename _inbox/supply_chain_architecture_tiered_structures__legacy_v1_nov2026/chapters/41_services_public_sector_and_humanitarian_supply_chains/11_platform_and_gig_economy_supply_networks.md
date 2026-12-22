## Platform and Gig Economy Supply Networks


### Scope and Definitions

A **platform and gig economy supply network** is a multi-tier network in which a digital intermediary matches demand for tasks, services or goods movement with a flexible supply of independent providers. Those providers are usually workers, but they can also be small fleets, agencies or sub-vendors. The platform coordinates matching, pricing, payment, trust and data. It usually owns few of the physical assets involved.

Four terms are used throughout:

- **Digital labour platform:** an intermediary that organizes work through an app or website. It includes *location-based* platforms (ride-hailing, delivery, home services) and *online web-based* platforms (freelancing, microtasks, expert AI-training work).
- **Platform worker or gig worker:** a person who performs work organized through such a platform, whatever their legal classification.
- **Tier-0 organization:** the acquirer, commissioning body or mission owner at the top of the chain. This can be a consumer, a business, a public agency or a humanitarian organization.
- **Algorithmic management:** the use of automated systems to assign, monitor, evaluate, price or discipline work.

This reference covers:

- the architecture and economics of platform supply networks
- their tiered intermediary structures
- operational mechanics
- the 2026 regulatory landscape
- public-sector and humanitarian dimensions
- the new "human data" supply chain for AI
- resilience, responsible design and implementation

**Key Points**

- Platform supply networks replace owned capacity with elastic, contracted capacity. Flexibility and risk transfer to the supply side, while coordination power concentrates in the platform.
- Real networks are tiered. Fleet partners, staffing intermediaries, payment providers and data vendors sit between the platform and the individual worker, and these tiers blur accountability.
- 2026 is a pivotal regulatory year: the first international labour standard for platform work was adopted, the EU transposition deadline arrives on December 2, 2026, India's gig-worker social security rules are in force, and US federal classification rules are being rewritten.
- Public bodies and humanitarian organizations are regulators, buyers, data stewards and livelihood intermediaries in this ecosystem. Each role carries different obligations and risks.

### Scale and Measurement

Counting platform workers is difficult, and published ranges are wide because definitions differ.

- A 2023 World Bank study estimated between 154 million and 435 million online gig workers worldwide, or 4.4% to 12.5% of the global workforce, with the high estimate including people who do gig work on a secondary or marginal basis. It counted 545 online gig work platforms. [staffingindustry](https://www.staffingindustry.com/news/global-daily-news/world-bank-estimates-there-are-435-million-online-gig-workers-globally)[staffingindustry](https://www.staffingindustry.com/news/global-daily-news/world-bank-estimates-there-are-435-million-online-gig-workers-globally)
- The ILO reported that the number of digital labour platforms grew from 193 in 2010 to more than 1,070 in 2023. [tni](https://www.tni.org/es/node/19011)
- The ILO also cautions that current data sources remain insufficient to estimate accurately how many people engage in platform employment. [ilo](https://www.ilo.org/publications/digital-labour-platforms-number-platforms-and-workers)
- In the EU, about 28 million people were estimated to work through digital labour platforms in 2021, with a projection of about 43 million by 2025. [cxcglobal](https://www.cxcglobal.com/pt/blog/cxc-comply/eu-directive-platform-work-guide/)

[Inference] Treat all headline figures as order-of-magnitude indicators. Differences between "any platform income in a year" and "platform work as main job" can change counts by several multiples.

### Tiered Architecture of Platform Supply Networks

(svg_diagram) The diagram below shows the tiers and flows in a typical platform supply network.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 470" width="100%" role="img" aria-labelledby="plat-title">
<title id="plat-title">Platform Supply Network Tiers (svg_diagram)</title>
<rect width="800" height="470" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Platform Supply Network Tiers (svg_diagram)</text>
<rect x="20" y="40" width="760" height="52" rx="6" fill="#e9d5ff" stroke="#6b21a8" stroke-width="1.3" />
<text x="36" y="62" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Governance tier</text>
<text x="36" y="80" font-family="sans-serif" font-size="12" fill="#111827">Labour regulators · tax and social security authorities · standard setters · worker organizations · courts</text>
<rect x="20" y="108" width="230" height="160" rx="8" fill="#bbf7d0" stroke="#14532d" stroke-width="1.5" />
<text x="135" y="132" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Demand side (Tier 0)</text>
<text x="135" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Consumers</text>
<text x="135" y="178" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Businesses and shippers</text>
<text x="135" y="198" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Public agencies</text>
<text x="135" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Humanitarian organizations</text>
<rect x="285" y="108" width="230" height="160" rx="8" fill="#bfdbfe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="400" y="132" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Platform operator (Tier 1)</text>
<text x="400" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Matching and dispatch</text>
<text x="400" y="178" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Pricing and incentives</text>
<text x="400" y="198" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Payments and payouts</text>
<text x="400" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Trust, safety and ratings</text>
<text x="400" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Data and algorithms</text>
<rect x="550" y="108" width="230" height="160" rx="8" fill="#fed7aa" stroke="#9a3412" stroke-width="1.5" />
<text x="665" y="132" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Supply side (Tier 2 and below)</text>
<text x="665" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Independent providers</text>
<text x="665" y="178" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Fleet partners and agents</text>
<text x="665" y="198" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Staffing intermediaries</text>
<text x="665" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Sub-vendors (data, BPO, training)</text>
<line x1="252" y1="188" x2="283" y2="188" stroke="#374151" stroke-width="2" marker-start="url(#pa)" marker-end="url(#pa)" />
<line x1="517" y1="188" x2="548" y2="188" stroke="#374151" stroke-width="2" marker-start="url(#pa)" marker-end="url(#pa)" />
<rect x="20" y="286" width="760" height="48" rx="6" fill="#fef08a" stroke="#854d0e" stroke-width="1.3" />
<text x="36" y="308" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Enabling tier</text>
<text x="36" y="325" font-family="sans-serif" font-size="12" fill="#111827">Cloud · maps and routing · payment rails and mobile money · identity and KYC · insurance · telecom · app stores</text>
<rect x="20" y="344" width="760" height="48" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="1.3" />
<text x="36" y="366" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Asset and resource tier</text>
<text x="36" y="383" font-family="sans-serif" font-size="12" fill="#111827">Vehicles and vehicle financing · dark stores and kitchens · devices and data plans · fuel, charging and energy</text>

<text x="400" y="418" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">Risk, cost and legal exposure are pushed downward and outward. Coordination power concentrates in the platform.</text>

<text x="400" y="436" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">Each tier can add its own intermediaries, which blurs who is accountable for pay, safety and data.</text>

</svg>

#### Mapping to Classic Supply Network Concepts

| Classic supply chain concept | Platform supply network equivalent |
| --- | --- |
| Owned capacity (fleet, workforce, warehouse) | Contracted, elastic capacity pooled across many providers |
| Tier-1 supplier | The platform operator as coordinator, or a managed fleet partner |
| Tier-2/Tier-N supplier | Intermediary agencies, sub-contracted providers, account holders who delegate work to others |
| Supplier onboarding and qualification | Identity checks, licensing, background screening, training, equipment requirements |
| Capacity planning and safety stock | Incentives, surge pricing, supply positioning, waitlists, bench of onboarded but inactive providers |
| Service level agreements | Acceptance rates, on-time targets, ratings thresholds, deactivation rules |
| Lead time and utilization | Pickup time, logged-in versus engaged time |
| Transfer pricing and take rate | Platform commission, fees and payout rules |
| Supplier concentration risk | Provider dependence on one platform, platform dependence on a few cloud, payment and map suppliers |

### Platform Typology

| Type | Examples of activity | Supply characteristics | Typical supply-side tiers |
| --- | --- | --- | --- |
| Location-based on-demand | Ride-hailing, food and grocery delivery, courier, home and care services | Local, time-sensitive, asset-dependent (vehicles, bikes, phones) | Individual providers, fleet partners, account renters, local agencies |
| Online web-based freelance | Design, software, writing, translation | Global, skills-based, asynchronous | Individuals, small agencies |
| Microtask and crowdwork | Data labelling, content moderation, transcription, surveys | Highly fragmented, low per-task pay, global | Individuals, BPO vendors, managed workforces |
| Expert marketplace for AI | Domain experts training and evaluating AI models | High-skill, hourly, concentrated demand from a few AI labs | Individuals through brokers, then labs as end clients |
| Staffing and shift marketplaces | Healthcare shifts, hospitality, warehousing | Credentialed, regulated | Agencies, individual professionals |
| B2B logistics marketplaces | Freight brokerage, crowdsourced last mile | Carriers and owner-operators | Carriers, drivers, dispatch partners |
| Asset-sharing platforms | Accommodation, vehicle rental | Asset owners as suppliers | Property managers, co-hosts |

### Core Mechanisms and Mathematics

All numerical examples are illustrative.

#### Two-Sided Matching

The rate of successful matches is often modelled with a matching function. A common form is:

$$M=A\,U^{\alpha}V^{\beta}$$

Here $M$ is matches per period, $U$ is unmatched demand (open orders or riders waiting), $V$ is available supply (idle providers), $A$ is matching efficiency (routing, information, trust) and $\alpha,\beta$ are elasticities. When $\alpha+\beta>1$ the market has increasing returns to thickness, which is one source of the network effects that favour large platforms. [Inference] Real elasticities vary by market and must be estimated empirically.

#### Supply Required for a Demand Level

If peak demand is $\lambda$ tasks per hour, each task consumes $T$ engaged hours, and providers are engaged a fraction $u$ of their logged-in time (utilization), the logged-in provider-hours needed per hour is:

$$H=\frac{\lambda T}{u}$$

**Example.** For $\lambda=1200$ orders per hour, $T=0.35$ hours and $u=0.70$: $H=\dfrac{420}{0.70}=600$ concurrent providers. Raising utilization from 0.70 to 0.85 would cut required supply to about 494, which saves the platform capacity. It also raises provider earnings per logged-in hour, but congestion and wait times for customers can rise.

#### Provider Economics

A provider's net earnings per logged-in hour depend on utilization, pay per engaged hour net of commission ($g$) and costs per logged-in hour ($c$):

$$\text{Net}_{\text{logged}}=u\,g-c$$

**Example.** With $g=18$ (currency units per engaged hour after commission) and $c=4$: at $u=0.60$ the net is $10.8-4=6.8$ per logged-in hour. At $u=0.40$ it falls to $7.2-4=3.2$. Waiting time is unpaid, so small changes in utilization have a large effect on take-home pay. This is the mechanism behind many policy debates about "engaged-time-only" pay.

#### Supply Replenishment and Churn

If a platform recruits $a$ new providers per month and a fraction $\delta$ leave each month, steady-state supply is:

$$S^{*}=\frac{a}{\delta}$$

**Example.** With $a=5000$ and $\delta=0.25$ per month, $S^{*}=20{,}000$. High churn means constant recruitment, onboarding and screening cost. It also keeps the provider pool less experienced and less organized.

#### Platform Take Rate

$$\tau=\frac{R_{\text{platform}}}{\text{GMV}}$$

Here $R_{\text{platform}}$ is platform revenue (commissions and fees) and GMV is gross merchandise (or services) value passing through. Take rates differ across segments, and the share paid by each side (customer fees versus provider commissions) can change without changing the platform's total.

#### Reclassification Cost Pass-Through

If labour is a share $s$ of the customer price and a legal or policy change raises labour cost by a fraction $\Delta$, full pass-through gives a price rise of roughly:

$$\Delta p/p \approx s\,\Delta$$

**Example.** With $s=0.55$ and $\Delta=0.20$, prices rise about 11% under full pass-through. Platforms can instead absorb costs, reduce supply, change incentives, restructure fees or alter service coverage, so real outcomes depend on market conditions and competition.

### Operational Lifecycle

```mermaid
flowchart LR
    A["Demand request: order, ride, task or contract"] --> B["Eligibility and compliance checks"]
    B --> C["Matching and dispatch engine"]
    C --> D{"Provider accepts?"}
    D -- "No" --> C
    D -- "Yes" --> E["Fulfilment and tracking"]
    E --> F["Verification: proof of delivery or completed work"]
    F --> G["Payment, payout and fee settlement"]
    G --> H["Ratings, quality and deactivation review"]
    H --> I["Reporting to regulators and tax authorities"]
    H -.-> C
```

#### Supply-Side Lifecycle Components

| Stage | Typical controls | Risks |
| --- | --- | --- |
| Onboarding | Identity verification, right-to-work checks, licensing, background screening, equipment requirements | Fake or borrowed identities, exclusion of people without documents, biometric over-collection |
| Training and safety | Safety modules, task guidance, protective equipment | Short or optional training, uneven safety enforcement |
| Dispatch and pricing | Automated allocation, dynamic pricing, incentives | Opaque logic, unpredictable earnings, perceived bias |
| Monitoring | GPS, ratings, acceptance and cancellation rates | Surveillance, penalties for factors outside provider control |
| Payment | Instant payout, wallets, mobile money, bank transfer | Fees, delayed settlement, payment-rail dependence |
| Deactivation and appeal | Automated flags, human review, appeal channels | Loss of livelihood without explanation or recourse |
| Offboarding and records | Data portability, earnings statements, reputation transfer | Loss of rating history and earnings evidence |

### Intermediary Tiers and Accountability Gaps

Real networks are rarely just "platform and worker." Common intermediary structures include:

1. **Fleet and agency partners** that recruit providers, hold vehicles or licences, and take a margin.
2. **Account lending and sub-delegation**, where an account holder lets another person do the work, often informally and sometimes in breach of platform rules. This hides the real worker from the platform and can leave them without protection.
3. **Staffing and payroll intermediaries** that formally employ or contract workers who deliver to a platform's clients.
4. **Vendor chains in data and content work**, where a platform contracts a managed vendor that in turn engages individual contractors.
5. **Financing and asset providers** (vehicle leasing, device financing) whose repayments are linked to platform income.

#### Accountability Map

| Obligation | Candidate responsible party | Common gap |
| --- | --- | --- |
| Pay and minimum earnings | Platform, intermediary or client, depending on law and contract | Each tier points to another |
| Occupational safety and health | Platform, intermediary, asset owner | Safety rules apply to "employees," while platform workers may be outside scope |
| Social security contributions | Platform (where required), intermediary, worker | Contribution base unclear for variable income |
| Tax withholding and reporting | Platform (reporting), worker (income tax) | Informal sub-delegation escapes records |
| Data protection | Platform as controller, intermediaries as processors | Workers' data shared across tiers without clear terms |
| Grievance and appeal | Platform | Intermediary-managed workers cannot reach the platform |
| Liability for harm to third parties | Platform, provider, insurer | Insurance gaps between "app on" and "on trip" states |

The EU Platform Work Directive responds directly to the intermediary problem. It requires Member States to give workers engaged through intermediaries the same protection as those contracted directly. [cxcglobal](https://www.cxcglobal.com/blog/risk-compliance-and-law/the-eu-platform-work-directive-deadline/)

### Infrastructure Dependencies

Platform supply networks depend on shared digital and financial infrastructure:

- **Cloud and edge services.** An outage in a major cloud or edge provider can halt matching, dispatch and payment at once. (Cloud supply chains are concentrated, with a few providers and shared control-plane services such as DNS and identity underlying many apps.)
- **Maps, routing and geolocation.** Dependency on a small number of mapping vendors or datasets.
- **Payment rails and mobile money.** Instant payout, wallets and cross-border transfers. Refugees and unbanked workers can be excluded because they lack accounts or accepted identification.
- **Identity and KYC.** Document and biometric verification, which can exclude people without standard IDs.
- **Telecoms and device access.** Data costs, handset affordability and connectivity gaps determine who can participate.
- **App stores and operating-system policies.** Distribution can be restricted by policy or sanctions.
- **Insurance and financing.** Coverage for accidents, liability and asset loans.

[Inference] Platforms therefore concentrate dependency risk in two directions: workers depend on platforms for income, and platforms depend on a few infrastructure suppliers for operation.

### Regulatory and Policy Landscape (as of mid-November 2026)

Details change quickly. Verify current text and national implementation before relying on any item.

#### International: ILO Convention No. 193

- On June 12, 2026, the International Labour Conference adopted the Convention concerning Decent Work in the Platform Economy (No. 193), by 406 votes to 8, with 36 abstentions. [ilo](https://www.ilo.org/resource/news/new-ilo-convention-platform-work-offers-important-safeguards-workers)
- It is described as the first international labour standard specifically designed for working conditions in the platform economy. [ilo](https://www.ilo.org/resource/article/new-ilo-convention-platform-work-offers-important-safeguards-workers)
- The text applies to all digital labour platforms and all digital platform workers, whether in the formal or the informal economy. [tribune](https://tribune.com.pk/story/2612861/worlds-first-gig-economy-treaty-adopted-at-ilo?amp=1)
- Reported content includes accountability in the use of algorithms and automated decision-making, and it covers areas such as occupational safety and health and employment termination or deactivation. [von](https://von.gov.ng/ilo-adopts-historic-convention-for-platform-workers/)[mondaq](https://www.mondaq.com/employee-rights-labour-relations/1805954/ilo-adopts-global-standard-on-platform-work)
- [Inference] Following ILO practice, a convention binds only states that ratify it and normally enters into force a set period after the required ratifications. National implementation will determine real effect.

#### European Union: Platform Work Directive (Directive (EU) 2024/2831)

- The Directive was published in the Official Journal on November 11, 2024, and Member States must transpose it by December 2, 2026. [cxcglobal](https://www.cxcglobal.com/pt/blog/cxc-comply/eu-directive-platform-work-guide/)
- **Presumption of employment.** The Directive introduces a rebuttable legal presumption of employment, and a platform that wants to rebut it must prove that the relationship is not an employment relationship. The presumption is not retroactive and, for contracts already running on December 2, 2026, applies only from that date, and it does not extend to tax, criminal or social security proceedings unless national law does so. [iuslaboris](https://iuslaboris.com/?p=76341)[cxcglobal](https://www.cxcglobal.com/blog/risk-compliance-and-law/the-eu-platform-work-directive-deadline/)
- **Algorithmic management.** Restrictions cover processing of certain data, including data used to infer race, ethnicity, migration status, political opinions, religious beliefs or health status, and biometric data other than for authentication. The Directive also sets transparency and human-oversight duties for automated monitoring and decision systems. [cxcglobal](https://www.cxcglobal.com/es/blog/cxc-comply/eu-directive-platform-work-guide/)
- **Transparency and information.** Platforms must provide information such as headcount, worker status, general terms, and (on request) averages for duration of activity, weekly hours and income, along with the intermediaries they contract with. [cxcglobal](https://www.cxcglobal.com/blog/risk-compliance-and-law/the-eu-platform-work-directive-deadline/)
- **Redress.** Workers, including those whose relationship has ended, must have access to effective dispute resolution and the right to seek legal redress. [cms](https://cms.law/en/int/legal-updates/from-gig-to-guarantee-how-the-eu-is-transforming-platform-work)
- **Transposition status.** As of July 1, 2026, no Member State had a full transposing law in force, and Slovakia has since passed one that takes effect on December 2, 2026. The Commission has reportedly stated that no postponement is possible. [Unverified] Status changes frequently, so check national legislation. [cxcglobal](https://www.cxcglobal.com/blog/risk-compliance-and-law/the-eu-platform-work-directive-deadline/)[remoteworkeurope](https://remoteworkeurope.eu/news/2026/platform-work-directive-enforcement-divergence-2026)
- **AI Act interaction.** High-risk obligations for recruitment and HR systems under the AI Act were deferred to December 2, 2027 by an "AI Omnibus." [thenextweb](https://thenextweb.com/news/eu-employment-law-2026-compliance-deadlines)
- **Tax reporting.** [Inference] Separately, the EU's DAC7 framework requires platform operators to report seller income to tax authorities. It has applied since 2023.

#### United States

- On February 26, 2026, the Department of Labor's Wage and Hour Division released a proposed rule revising the Fair Labor Standards Act test for independent contractor status, the third major change in less than five years. It would restore the 2021 test and rescind the 2024 rule. [mondaq](https://www.mondaq.com/unitedstates/employee-rights-labour-relations/1768674/federal-independent-contractor-rules-may-be-changing-again-but-new-hampshire-businesses-still-face-a-higher-bar)[jdsupra](https://www.jdsupra.com/legalnews/worker-classification-in-focus-dol-2131241/)
- Comments were due by April 28, 2026. Bloomberg Law reported on September 30, 2026 that the rule was in final review before publication. [Unverified] Check whether it has been finalized. [jacksonlewis](https://www.jacksonlewis.com/node/32381)[bloomberglaw](https://news.bloomberglaw.com/daily-labor-report/trump-dol-rule-easing-path-to-contractor-status-in-final-review?link_source=ta_bluesky_link&taid=6abd3b66a32b78000172fd13)
- The rule does not affect how states define independent contractors under state law, and many states apply stricter standards such as the ABC test. [Inference] Multi-state platforms therefore face a patchwork, and federal changes may matter less than state rules. [jdsupra](https://www.jdsupra.com/legalnews/independent-contractor-classification-1810704/)
- The Department estimated that 250,000 to 750,000 new independent contractor arrangements could emerge, from new workers rather than from reclassifying existing employees. [hcamag](https://www.hcamag.com/us/specialization/employment-law/dol-moves-to-scrap-2024-independent-contractor-rule-for-clearer-test/568467)

#### India

- Four labour codes came into effect on November 21, 2025, requiring aggregators such as delivery and service platforms to contribute 1–2% of annual turnover for gig and platform worker welfare. [yourstory](https://yourstory.com/2025/11/new-labour-codes-aggregators-pay-1-2-turnover-gig-workers-welfare)
- The Social Security (Central) Rules, 2026 were notified on May 8, 2026. The framework creates a separate, scheme-based architecture for gig and platform workers rather than automatic provident-fund coverage. [mondaq](https://www.mondaq.com/epf-compliance-in-the-gig-economy-is-indias-new-social-security-framework-enough/1831806)[mondaq](https://www.mondaq.com/epf-compliance-in-the-gig-economy-is-indias-new-social-security-framework-enough/1831806)
- The contribution is capped at 5% of payouts to gig workers, and workers receive a portable ID. Aggregators must upload worker details to a government portal within 45 days, and late contributions attract interest of 1% per month. [inc42](https://inc42.com/?p=539605)[thepeoplesboard](https://www.thepeoplesboard.com/?p=18176)
- Draft rules proposed eligibility thresholds of 90 days of engagement with a single aggregator or 120 days across multiple aggregators. [Unverified] Confirm the final eligibility rules. [thequint](https://www.thequint.com/news/breaking-news/centre-sets-90-day-rule-gig-workers-strike-social-security-benefits-latest)

#### Other Jurisdictions

[Inference, verify current details] Spain's "Rider Law" created a presumption of employment for delivery couriers. Singapore's Platform Workers Act introduced contribution, injury-compensation and representation rules. The UK, Canada, Australia, Brazil and Indonesia, among others, have court-led or legislative approaches that differ in classification tests and social protection design.

#### Comparison of Policy Approaches

| Approach | Core idea | Example | Trade-off |
| --- | --- | --- | --- |
| Presumption of employment | Shift burden of proof to the platform | EU Directive, some national laws | Strong protection, but platforms may restructure or limit supply |
| Third category of worker | Intermediate status with some protections | Various national schemes | Flexibility, but boundary disputes |
| Contractor status with benefits | Keep independence, add contribution-based protections | India's Code on Social Security | Wider coverage, but benefits depend on scheme design |
| Federal deregulation with state variation | Narrow federal test, state tests apply | US 2026 proposal plus state ABC tests | Predictability at the federal level, fragmentation across states |
| Algorithmic accountability | Transparency, human review, data limits | EU Directive, ILO C193 | Addresses control without settling status |

```mermaid
flowchart TD
    A["Automated decision proposed: suspension, deactivation or pay change"] --> B{"Significant impact on the provider?"}
    B -- "No" --> C["Apply with logging and transparency"]
    B -- "Yes" --> D["Human review by trained staff"]
    D --> E["Written reasons given to provider"]
    E --> F{"Provider contests?"}
    F -- "No" --> G["Decision takes effect and record retained"]
    F -- "Yes" --> H["Independent appeal or dispute resolution"]
    H --> I["Reinstate, adjust or confirm"]
```

(The flow above is an illustrative design pattern aligned with the direction of EU and ILO instruments. It is not the text of any legal requirement.)

### Public-Sector Dimensions

Governments interact with platform supply networks in four roles.

| Role | Description | Key issues |
| --- | --- | --- |
| Regulator | Sets classification, social protection, data, competition and consumer rules | Cross-border platforms, enforcement capacity, inconsistent national rules |
| Data and infrastructure steward | Operates identity systems, registries and portable benefit accounts | Real-time reporting APIs, worker IDs, privacy, interoperability (for example India's worker registration portal) |
| Buyer or partner | Uses platforms for delivery, mobility, temporary staffing or service access | Procurement terms, labour standards in contracts, continuity if a platform withdraws |
| Social protection provider | Extends coverage to non-standard workers | Contribution design for variable income, eligibility thresholds, portability |

**Public buyer considerations**

1. **Labour standards flow-down.** Contract clauses on pay floors, safety, deactivation processes and intermediary transparency, so public money does not fund evasion of labour standards.
2. **Data rights.** Access to anonymized operational data for planning, with strong privacy controls.
3. **Continuity and exit.** A platform can change terms, withdraw from a market or fail. Critical services need fallbacks and data portability.
4. **Interoperability and open data.** Use open geographic and transit data standards so that services are not locked to one vendor.
5. **Competition.** Avoid frameworks that entrench a single platform as the de facto public infrastructure.
6. **Worker voice.** Consult worker organizations when public programmes depend on platform labour.

### Humanitarian Dimensions

Platform supply networks intersect with humanitarian action in three distinct ways: as logistics capacity, as a livelihood channel, and as a population exposed to crisis.

#### Platforms as Humanitarian Logistics Capacity

Platform technology and local provider networks can add last-mile flexibility. For example, the World Food Programme was reported to use a customised version of Uber's delivery platform, with free access, to schedule, dispatch and track deliveries by a network of cars and small vans to final distribution points in Ukraine. The pattern is a hybrid: the humanitarian organization selects and manages providers, and uses the platform's dispatch tools. [freightwaves](https://www.freightwaves.com/news/uber-united-nations-join-forces-to-deliver-food-in-war-torn-ukraine)

| Use case | Benefit | Risk | Safeguard |
| --- | --- | --- | --- |
| Dispatch software for pre-vetted local providers | Fast set-up, local capacity | Dependence on the platform's terms and continuity | Contract continuity and data-export terms |
| Crowdsourced couriers for urban distribution | Surge capacity, local knowledge | Safety, access constraints, neutrality perception | Vetting, safety protocols, no-fault incident handling |
| Voucher and cash delivery via platform wallets | Speed, traceability | Data exposure, exclusion of those without accounts | Data minimization and non-digital alternatives |
| Mapping and micro-tasking by digital volunteers | Rapid situational awareness | Quality control, volunteer safety | Verification layers and clear task scope |

#### Platforms as a Livelihood Channel

- UNHCR, with ILO and UNDP in the PROSPECTS partnership, researches and pilots models that help refugees and host communities access platform-mediated work. [unhcr](https://www.unhcr.org/innovation/?p=38073)
- WFP's EMPACT programme trained more than 13,500 young refugees and disadvantaged youth in digital and soft skills to connect them to online gig work. [wfp](https://innovation.wfp.org/node/24)
- Barriers are structural. Platforms often do not accept refugee ID cards, many refugees are excluded from bank accounts and so cannot receive payments, and skill and language gaps limit access to better-paid tasks. [ilo](https://voices.ilo.org/podcast/how-digital-labour-platforms-can-provide-decent-jobs)
- Risks are well documented. Researchers warn that aid organizations and firms can act as brokers connecting displaced people to online income opportunities that often lack decent working conditions and adequate protections. Practitioners also note legal ambiguity about work permits, concerns about submitting private information online and the limited scale of gig work. [doaj](https://doaj.org/article/154e5ba77e4748a18eaf4a705cb77251)[fmreview](https://www.fmreview.org/?p=35763)

#### Platform Workers as a Crisis-Exposed Population

Gig workers face income shocks without employer buffers. A March 2026 report described an Indian gig-workers' union saying that fuel shortages linked to a regional conflict cut food-delivery order volumes by roughly half and that it was seeking relief payments. The union stated that orders on major delivery platforms dropped by around 50 to 60 percent. [Inference] This is a union claim and not an independently verified figure. It illustrates that platform workers can need humanitarian and social-protection support. [businesstoday](https://www.businesstoday.in/latest/corporate/story/commercial-lpg-shortage-in-india-zomato-swiggy-deliveries-drop-to-5-10-gig-workers-fear-unemployment-as-west-asia-conflict-rages-on-520313-2026-03-12)

**Humanitarian design principles**

1. **Do no harm and data minimization.** Collect only what is necessary, and avoid exposing location and identity data of vulnerable people.
2. **Neutrality and access.** Check whether platform terms, sanctions compliance or government demands could compromise neutrality or access.
3. **Fair terms for local providers.** Pay on time, ensure safety coverage, and avoid undercutting local labour markets.
4. **Non-platform alternatives.** Offer offline or assisted channels for people without phones, IDs or connectivity.
5. **Exit and transition.** Plan how local capacity continues, or winds down responsibly, when the humanitarian operation ends.
6. **Livelihood programmes with protections.** Pair digital-skills training with attention to contracts, payment access, grievance channels and legal status.

### The Human-Data Supply Chain for AI

A new platform tier has emerged around producing training and evaluation data for AI systems, often organized as gig work.

- A small number of startups act as the main middlemen in a "human data" supply chain feeding AI development, and one major technology company invested more than 14 billion dollars in another data-training venture. [gvwire](https://gvwire.com/2026/07/11/the-work-of-helping-ai-destroy-work/)
- One expert marketplace reportedly logged about 2.5 million expert hours on its platform in the second quarter of 2026, equivalent to about 4,800 people working 40 hours a week. [Unverified] This figure comes from a newsletter reporting a company disclosure. [pathlesspath](https://newsletter.pathlesspath.com/p/will-you-train-the-models-for-pay)
- Marketplaces have also shifted demand. Amazon was reported to have put its Mechanical Turk microtask marketplace into maintenance mode while a leading expert-labour marketplace reported a run rate of about 2 billion dollars gross, paying contractors roughly 60% to 70% of revenue. [Inference] This indicates a shift from low-skill crowd microtasks toward high-skill hourly contracting. [runtimewire](https://runtimewire.com/article/as-amazon-lets-mechanical-turk-fade-mercor-hits-a-2-billion-gross-run-rate)
- Classification disputes are active. Contractors have brought legal action against several data-training startups alleging misclassification and underpayment. An order to reclassify large numbers of contractors could create significant back-pay and tax exposure for these companies. [thestar](https://www.thestar.com.my/tech/tech-news/2026/08/08/the-work-of-helping-ai-destroy-work)[bgov](https://news.bgov.com/daily-labor-report/ai-data-trainers-suits-open-new-misclassification-fight-frontier)
- Workers have raised concerns about task content. Contractors linked to one platform reported tasks that went beyond training models into handling personal and sensitive data. [easterneye](https://www.easterneye.biz/scale-ai-data-scraping-gig-workers-meta-scrutiny/)
- This tier also has a software supply chain exposure. One marketplace was reported to have been affected by a supply-chain cyberattack involving an open-source AI gateway library in March 2026. [Unverified] Confirm details with primary reports. [runtimewire](https://runtimewire.com/article/as-amazon-lets-mechanical-turk-fade-mercor-hits-a-2-billion-gross-run-rate)

**Implications for tiered structures**

1. AI labs are Tier-0 demand and may be several contractual steps away from the individual who produces the data. Quality, security, working conditions and data protection obligations pass through multiple intermediaries.
2. Concentrated demand from a few buyers gives them strong leverage over pay and volume. Project cancellations can cut work for large pools of contractors almost overnight.
3. Humanitarian and public-sector data-labelling, translation and content-moderation work needs the same standards of pay, safety and data protection as any outsourced vendor chain.

### Risk and Resilience

| Risk | Mechanism | Mitigation |
| --- | --- | --- |
| Regulatory shock | Reclassification, new contribution rules, algorithmic limits | Scenario planning, modular cost models, jurisdiction-specific compliance |
| Supply volatility | High churn, multi-homing, seasonal and event-driven swings | Incentive design, bench capacity, transparent earnings guidance |
| Platform outage | Cloud, payment or mapping failure halts dispatch and payout | Fallback dispatch, offline procedures, multi-provider payments |
| Demand shock | Conflict, fuel prices, pandemics, climate events | Worker hardship funds, social protection access, flexible contracts |
| Safety incidents | Accidents, assaults, hazardous conditions | Insurance, safety protocols, incident support, fair deactivation processes |
| Fraud and identity abuse | Fake accounts, account renting, GPS spoofing | Risk-based verification balanced against exclusion risk |
| Data breach or misuse | Large pools of personal and location data | Data minimization, retention limits, security controls |
| Concentrated demand | Few buyers (for example AI labs) or one platform for a city | Diversification and contractual notice periods |
| Algorithmic harm | Biased or erroneous automated decisions | Auditing, human oversight, contestability |

### Responsible Design Framework

| Dimension | Platform practice | Buyer expectation (public or humanitarian) |
| --- | --- | --- |
| Pay | Transparent pricing and fee disclosure, earnings floors based on engaged and waiting time where feasible | Require pay transparency and minimum net-earnings reporting |
| Social protection | Contribution and benefit portability | Verify contribution and registration compliance |
| Safety | Insurance covering app-on time, safety training, incident support | Require insurance evidence and incident reporting |
| Algorithmic management | Plain-language explanation of key rules, human review of significant decisions, no prohibited data uses | Audit rights and impact assessments |
| Deactivation | Notice, reasons, appeal and reinstatement | Contractual commitment to due-process standards |
| Intermediaries | Disclosure of sub-vendors, flow-down of standards, no hidden sub-delegation | Right to map and audit the full provider chain |
| Data | Minimization, purpose limits, worker access to own data, portable records | Data-protection terms and breach notification |
| Voice | Channels for collective representation and feedback | Consultation with worker organizations |

**Example**

Illustrative regulator-facing activity report (schema sketch, not a legal standard):

```json
{
  "platform_id": "example-delivery-platform",
  "reporting_period": "2026-Q4",
  "country": "ES",
  "workers_active": 18250,
  "status_breakdown": {
    "employee": 1200,
    "self_employed": 17050,
    "via_intermediary": 3100
  },
  "avg_weekly_hours_engaged": 14.2,
  "avg_weekly_hours_logged_in": 24.6,
  "median_net_hourly_earnings_logged_in": 9.10,
  "deactivations": { "total": 410, "appealed": 96, "reinstated": 31 },
  "automated_decision_systems": [
    { "name": "dispatch-v7", "purpose": "task allocation", "human_oversight": true }
  ],
  "intermediaries": [
    { "name": "fleet-partner-A", "workers": 1800 }
  ]
}
```

#### Computing Provider Earnings from Shift Logs

A buyer, regulator or worker organization can compute utilization and net earnings from shift records. (Python; behaviour may vary by version.)

```python
shifts = [
    {"logged_min": 240, "engaged_min": 150, "pay": 62.00, "costs": 14.00},
    {"logged_min": 300, "engaged_min": 165, "pay": 68.00, "costs": 17.50},
    {"logged_min": 180, "engaged_min": 70,  "pay": 29.00, "costs": 9.00},
]

logged = sum(s["logged_min"] for s in shifts) / 60
engaged = sum(s["engaged_min"] for s in shifts) / 60
pay = sum(s["pay"] for s in shifts)
costs = sum(s["costs"] for s in shifts)
net = pay - costs

print(f"utilization        {engaged / logged:.3f}")
print(f"pay per logged h   {pay / logged:.2f}")
print(f"net per logged h   {net / logged:.2f}")
print(f"net per engaged h  {net / engaged:.2f}")
```

**Output**

```text
utilization        0.535
pay per logged h   13.25
net per logged h   9.88
net per engaged h  18.47
```

The gap between net earnings per engaged hour (18.47) and per logged-in hour (9.88) shows how unpaid waiting time and costs reduce effective pay. Which figure counts as "hourly pay" is often central to compliance and policy debates.

### Contracting and Procurement Guidance for Public and Humanitarian Buyers

| Clause area | What to specify |
| --- | --- |
| Labour standards | Pay transparency, minimum net-earnings reporting, safety, insurance, no sub-delegation without disclosure |
| Intermediaries | Disclosure and flow-down of obligations to all intermediaries and sub-vendors, audit and mapping rights |
| Algorithmic management | Description of dispatch, pricing and discipline logic relevant to the service, human review, contestability, bias testing |
| Data protection | Purpose limitation, minimization, retention limits, location-data controls, breach notification, no onward use for unrelated purposes |
| Continuity and exit | Notice before withdrawal or material change, data export in open formats, transition assistance |
| Compliance evidence | Proof of registration, contributions, licences and insurance in each operating jurisdiction |
| Humanitarian principles | Neutrality, non-discrimination in service allocation, respect for access constraints, protection of beneficiary data |
| Incident handling | Safety incident reporting, support for providers affected, liability allocation |
| Dispute resolution | Accessible grievance channels for providers and beneficiaries |

### Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Utilization $u$ | Engaged time divided by logged-in time | Earnings and capacity planning |
| Net earnings per logged-in hour | $u\,g-c$ (after costs) | Pay adequacy |
| Earnings-floor attainment | Share of providers whose net hourly earnings meet a reference threshold | Fairness and compliance |
| Churn $\delta$ | Share of providers leaving per period | Stability and recruitment cost |
| Intermediary share | Share of work done through intermediaries or sub-delegated accounts | Accountability gaps |
| Deactivation and reinstatement rates | Deactivations, appeals and reinstatements | Process quality |
| Coverage of protections | Share of providers with accident and social-security coverage | Safety net adequacy |
| Concentration | Share of provider income from one platform; share of demand from one buyer | Dependency risk |
| Incident rates | Safety incidents per 100,000 tasks | Safety performance |
| Data-request response time | Time to give workers their data | Transparency compliance |

### Implementation Roadmap

**For platform operators**

1. Map jurisdictions and classification regimes, including the EU transposition and India's rules.
2. Inventory automated decision systems and document purpose, inputs and human oversight.
3. Design deactivation, appeal and notification processes with reasons and review.
4. Disclose intermediaries and apply standards through the provider chain.
5. Build reporting capability for regulators (worker counts, status, hours, earnings, deactivations).
6. Model cost scenarios (reclassification, contribution obligations) and fee changes.
7. Strengthen continuity (multi-provider payments, fallback dispatch) and data protection.

**For public and humanitarian buyers**

1. Identify where platform labour or platform tools touch programmes and services.
2. Perform due diligence on providers, intermediaries and data practices.
3. Add the contract clauses above to procurement templates.
4. Prepare fallbacks for platform withdrawal or outage.
5. Where programmes connect people to platform work, include protections, payment access and legal-status checks.
6. Monitor outcomes using the metrics above and consult worker representatives.

### Limitations and Pitfalls

- **Classification is only part of the problem.** Reclassifying workers does not by itself fix algorithmic opacity, pay unpredictability or intermediary accountability. Conversely, algorithmic rules do not settle status.
- **Measurement gaps.** Public data on earnings, hours and deactivations is often limited. Most evidence comes from surveys, platform disclosures or litigation.
- **Regulatory divergence.** Even within the EU, national transpositions will differ. US state and federal rules diverge. Multi-jurisdiction platforms face a patchwork.
- **Unintended effects.** Stricter rules can reduce supply, raise prices or shift activity to informal channels. Looser rules can reduce protection. Evidence is still evolving and context-specific.
- **Exclusion risks.** Strict identity and verification can lock out refugees, informal workers and people without documents. Weak verification can enable fraud and safety risks.
- **Humanitarian over-reliance.** Platform tools can accelerate delivery, but dependence on a commercial platform in a crisis can compromise neutrality, continuity or data protection.
- **Livelihood overstatement.** Gig work can be a stepping stone, but it is rarely a substitute for decent work or large-scale development solutions.
- **Volatile data and claims.** Many 2026 figures come from press reports, newsletters or advocacy sources and should be checked against primary documents.

**Conclusion**

Platform and gig economy supply networks pool flexible providers behind a digital coordination layer. They deliver speed, scale and reach, and they push cost and risk outward through intermediary tiers. The central design problems are the same as in other tiered supply networks: who is accountable at each tier, how visible deep tiers are to the organization at the top, and how concentration (of demand, of infrastructure, of the platform itself) is managed.

In 2026 the rules are moving quickly. A first international labour standard has been adopted, the EU's Platform Work Directive is due for transposition on December 2, 2026, India has built a contribution-and-registration system for gig workers, and US classification rules are being rewritten while state tests continue to apply. For public-sector and humanitarian organizations, the practical response is to treat platforms as supply chain partners that need due diligence, contractual standards, data protection, continuity planning and respect for the people who do the work.

**Related Topics**

- Multi-tier labour intermediaries, labour broker regulation and joint liability
- Algorithmic management, auditing and worker data rights
- EU Platform Work Directive national transposition and the AI Act's treatment of employment systems
- ILO Convention No. 193 ratification and national implementation
- Portable benefits and social protection design for variable-income workers
- Platform cooperatives and collective bargaining for platform workers
- Last-mile delivery networks and crowdsourced logistics in humanitarian response
- Digital livelihoods, refugee work rights and payment inclusion
- Cloud and payment infrastructure dependencies of digital platforms
- Human data supply chains for AI, data-labelling vendor chains and contractor classification
- DAC7 and tax reporting by digital platform operators
- Cash and voucher assistance through digital wallets and mobile money
- Gig worker resilience to conflict, climate and energy shocks
- Responsible procurement of platform-delivered public services