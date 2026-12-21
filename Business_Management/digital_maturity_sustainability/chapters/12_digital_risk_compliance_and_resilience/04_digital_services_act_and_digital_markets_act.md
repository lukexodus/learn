## Digital Services Act and Digital Markets Act


### Scope and Purpose

The **Digital Services Act (DSA)**, Regulation (EU) 2022/2065, and the **Digital Markets Act (DMA)**, Regulation (EU) 2022/1925, together form the European Union's core horizontal rulebook for online platforms. They are directly applicable in all Member States and have extraterritorial reach: they apply to services offered to recipients in the EU regardless of where the provider is established.

| Dimension | DSA | DMA |
| --- | --- | --- |
| Core question | How do intermediaries handle illegal content, systemic societal risk, and user rights? | How do the largest platforms treat business users, rivals, and end users, and can markets stay contestable? |
| Legal nature | Horizontal due-diligence and liability framework | Ex ante, competition-style regulation |
| Regulated parties | All intermediary services, with obligations rising by tier | Only designated "gatekeepers" |
| Main enforcer | Commission for very large services; national Digital Services Coordinators (DSCs) for the rest | Commission only (national authorities assist) |
| Maximum fine | 6% of worldwide annual turnover | 10% of worldwide turnover (20% for repeat infringement) |
| Primary risk addressed | Systemic risk, illegal content, opacity, manipulation | Lock-in, self-preferencing, data hoarding, anti-steering |

**Key Points**

- The DSA keeps the conditional liability exemptions of the earlier e-Commerce Directive and adds graduated, asymmetric due-diligence duties.
- The DMA does not require proof of dominance in a specific case. It uses quantitative and qualitative designation criteria, then applies fixed "dos and don'ts."
- Both regimes demand technical evidence: logs, audits, transparency data, APIs, and documented risk assessments. They are therefore engineering and governance problems as well as legal ones.
- Regulatory status changes quickly. Enforcement facts below reflect public sources available as of early October 2026 and should be verified against official Commission and EUR-Lex publications. Behavior of individual proceedings may vary as appeals and compliance steps progress.

### Regulatory Timeline

| Date | DSA | DMA |
| --- | --- | --- |
| 1 Nov 2022 | — | Entered into force |
| 16 Nov 2022 | Entered into force | — |
| 2 May 2023 | — | Began to apply (notification and designation phase) |
| 25 Apr 2023 | First designations of very large online platforms (VLOPs) and very large online search engines (VLOSEs) | — |
| 6 Sep 2023 | — | First gatekeeper designations |
| 17 Feb 2024 | Applies to all in-scope providers | — |
| 7 Mar 2024 | — | Gatekeepers' compliance deadline for designated core platform services |
| 3 May 2026 | — | Statutory deadline for the first DMA review |

### Digital Services Act: Architecture

#### Scope and Provider Categories

The DSA regulates **intermediary services** in four nested categories, and each tier inherits the obligations of the tiers around it.

- **Mere conduit, caching, and hosting services** are the basic intermediary categories (Arts. 4–6 liability rules).
- **Hosting services** store information at the request of a recipient (cloud storage, web hosting).
- **Online platforms** are hosting services that also disseminate information to the public (social networks, app stores, content-sharing sites).
- **Online marketplaces** are platforms that let consumers conclude distance contracts with traders.
- **VLOPs and VLOSEs** have at least 45 million average monthly active recipients in the EU (roughly 10% of the population) and are designated by the Commission.

Micro and small enterprises are exempt from the online-platform and marketplace tiers (Art. 19). The exemption does not apply once such a provider is designated a VLOP.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" role="img" aria-label="DSA obligation tiers (svg_diagram)">
<text x="350" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">DSA obligation tiers (svg_diagram)</text>
<rect x="10" y="40" width="680" height="290" rx="8" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="25" y="62" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">All intermediary services — Arts. 11–15 (contact points, legal representative, terms, transparency reports)</text>
<rect x="35" y="75" width="630" height="240" rx="8" fill="#e3f4ea" stroke="#2e7d4f" stroke-width="1.5" />
<text x="50" y="97" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Hosting services — Arts. 16–18 (notice and action, statement of reasons, crime reporting)</text>
<rect x="60" y="110" width="580" height="190" rx="8" fill="#fff4d6" stroke="#b58105" stroke-width="1.5" />
<text x="75" y="132" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Online platforms — Arts. 19–28 (complaints, ODS, trusted flaggers, ads, dark patterns, minors)</text>
<rect x="85" y="145" width="530" height="140" rx="8" fill="#fde4e1" stroke="#b3382c" stroke-width="1.5" />
<text x="100" y="167" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Online marketplaces — Arts. 29–32 (trader traceability, compliance by design)</text>
<rect x="110" y="180" width="480" height="90" rx="8" fill="#ece3f7" stroke="#6a40a8" stroke-width="1.5" />
<text x="125" y="202" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">VLOPs / VLOSEs — Arts. 33–43</text>
<text x="125" y="224" font-family="sans-serif" font-size="12" fill="#111111">Systemic risk assessment, mitigation, independent audit,</text>
<text x="125" y="242" font-family="sans-serif" font-size="12" fill="#111111">crisis response, researcher data access, ad repository,</text>
<text x="125" y="260" font-family="sans-serif" font-size="12" fill="#111111">non-profiling recommender option, compliance function</text>
</svg>

#### Liability Framework

| Article | Rule |
| --- | --- |
| Art. 4 | Mere conduit: no liability if the provider does not initiate, select the recipient of, or modify the transmission |
| Art. 5 | Caching: exemption conditional on compliance with access conditions and expeditious removal on notice |
| Art. 6 | Hosting: no liability unless the provider has actual knowledge or awareness of illegality and fails to act expeditiously |
| Art. 7 | "Good Samaritan" clause: voluntary own-initiative investigations do not forfeit the exemption |
| Art. 8 | No general monitoring or active fact-finding obligation |
| Arts. 9–10 | Orders to act against illegal content and orders to provide information, issued by national judicial or administrative authorities |

#### Due Diligence Obligations by Tier

| Tier | Selected obligations |
| --- | --- |
| All intermediaries | Single points of contact for authorities and recipients (Arts. 11–12); EU legal representative if non-EU (Art. 13); clear, non-discriminatory terms and conditions with restrictions disclosed, including algorithmic decision-making (Art. 14); annual transparency reports (Art. 15) |
| Hosting | Notice-and-action mechanism (Art. 16); statement of reasons for restrictions (Art. 17); notification of suspected criminal offences involving threats to life or safety (Art. 18) |
| Online platforms | Internal complaint-handling system (Art. 20); certified out-of-court dispute settlement (Art. 21); priority for trusted flaggers (Art. 22); measures against misuse (Art. 23); expanded transparency reporting and submission of statements of reasons to the Commission's transparency database (Art. 24); ban on deceptive "dark patterns" (Art. 25); advertising transparency and no profiling-based ads using special-category data (Art. 26); recommender-system transparency (Art. 27); protection of minors (Art. 28) |
| Marketplaces | Trader traceability, i.e. "know your business customer" (Art. 30); compliance-by-design interfaces (Art. 31); consumer information on illegal products (Art. 32) |
| VLOPs / VLOSEs | See next section |

#### Very Large Online Platforms and Search Engines

VLOPs and VLOSEs must comply four months after designation. Their obligations target **systemic risk**:

1. **Risk assessment (Art. 34)** at least annually and before deploying functionality likely to have a critical impact. It covers four risk families:
   - dissemination of illegal content;
   - negative effects on fundamental rights;
   - negative effects on civic discourse, electoral processes, and public security;
   - negative effects relating to gender-based violence, public health, protection of minors, and serious harm to physical and mental well-being.
2. **Mitigation (Art. 35)**: proportionate and effective measures, including adapting design, recommender systems, advertising systems, and content moderation.
3. **Crisis response (Art. 36)**: Commission-triggered measures during extraordinary circumstances.
4. **Independent audit (Art. 37)**: annual, at the provider's own expense, with a published audit report and implementation report.
5. **Non-profiling recommender option (Art. 38)**: at least one recommender option not based on profiling.
6. **Ad repository (Art. 39)**: public, searchable repository of advertisements.
7. **Data access (Art. 40)**: access for the Digital Services Coordinator and Commission, and for vetted researchers under the delegated act adopted in 2025.
8. **Compliance function (Art. 41)**: an independent function with a head reporting to the management body.
9. **Enhanced transparency (Art. 42)**: reports every six months.
10. **Supervisory fee (Art. 43)**: charged to cover the Commission's supervision costs.

#### Governance and Enforcement

- **Digital Services Coordinators (DSCs)** supervise non-VLOP providers established in their Member State, certify trusted flaggers and dispute-settlement bodies, and receive complaints.
- **European Board for Digital Services** is an advisory body of DSCs chaired by the Commission.
- **The Commission** has exclusive competence over the systemic obligations of VLOPs and VLOSEs.
- **Investigatory powers**: requests for information (Art. 67), interviews and statements (Art. 68), inspections (Art. 69), interim measures (Art. 70), commitments (Art. 71), monitoring actions (Art. 72).
- **Sanctions**: non-compliance decisions (Art. 73); fines up to 6% of worldwide annual turnover, and up to 1% for incorrect or misleading information (Art. 74); action plans and enhanced supervision (Art. 75); periodic penalty payments up to 5% of average daily turnover or income (Art. 76).
- **Private remedies**: recipients can claim compensation for damage caused by infringement (Art. 54) and mandate representative organizations (Art. 86).

#### Supporting Soft-Law Instruments

- Codes of conduct (Arts. 45–47), such as those on disinformation and illegal hate speech, can become benchmarks for risk mitigation.
- Commission guidelines on protection of minors under Art. 28 and an age-verification blueprint address age assurance.
- Harmonised transparency-report templates standardize the data providers publish.

### Digital Markets Act: Architecture

#### Gatekeeper Designation

An undertaking is presumed a gatekeeper for a core platform service (CPS) if it meets all three criteria (Art. 3):

1. **Significant impact on the internal market**: Union annual turnover of at least EUR 7.5 billion in each of the last three financial years, or average market capitalization or equivalent fair market value of at least EUR 75 billion in the last financial year, and the same CPS provided in at least three Member States.
2. **Important gateway**: at least 45 million monthly active end users established or located in the EU and at least 10,000 yearly active EU business users in the last financial year.
3. **Entrenched and durable position**: the user thresholds met in each of the last three financial years.

Written as conditions:

$$G = \left(T_{EU} \ge 7.5\times10^{9}\ \lor\ V \ge 75\times10^{9}\right) \land \left(U_{end} \ge 45\times10^{6} \land U_{bus} \ge 10^{4}\right) \land \text{3-year persistence}$$

where $T_{EU}$ is Union turnover in euros, $V$ is market value in euros, $U_{end}$ is monthly active end users, and $U_{bus}$ is yearly active business users.

Process steps:

- Undertakings meeting the thresholds must notify the Commission within two months.
- The Commission designates within 45 working days. The undertaking may rebut the presumption with substantiated arguments (Art. 3(5)).
- Designation can also follow a **qualitative market investigation** (Arts. 3(8) and 17), which allows designation even when thresholds are not met.
- Gatekeepers must comply within six months of designation (Art. 3(10)).

#### Core Platform Services

The DMA lists ten CPS categories: online intermediation services, online search engines, online social networking services, video-sharing platform services, number-independent interpersonal communications services, operating systems, web browsers, virtual assistants, cloud computing services, and online advertising services.

Seven undertakings are designated gatekeepers: Alphabet, Apple, Booking.com, ByteDance and Meta were named in one recent summary, alongside Amazon and Microsoft. A European Parliament resolution of April 2026 refers to Microsoft among the designated gatekeepers. Check the Commission's current designation decisions for the precise CPS list per gatekeeper. [silicon](https://www.silicon.co.uk/cloud/eu-azure-aws-630383)[europa](https://data.europarl.europa.eu/distribution/doc/TA-10-2026-0160_en.pdf)

#### Obligations

Obligations are grouped into three articles.

**Art. 5 (self-executing)**

| Provision | Summary |
| --- | --- |
| Art. 5(2) | No combining or cross-using personal data across services, or signing users into other services, without valid consent (GDPR standard) |
| Art. 5(3) | No price or condition parity clauses restricting business users from offering better terms elsewhere |
| Art. 5(4) | Business users may communicate and promote offers to end users outside the gatekeeper's store (anti-steering) |
| Art. 5(5) | End users may access content and features acquired outside the gatekeeper's service |
| Art. 5(7)–(8) | No forcing business users into the gatekeeper's identity, browser engine, payment, or other ancillary services, and no tying CPS subscriptions together |
| Art. 5(9)–(10) | Price and performance transparency for advertisers and publishers |

**Art. 6 (subject to specification)**

| Provision | Summary |
| --- | --- |
| Art. 6(2) | No use of non-public business-user data to compete with those business users |
| Art. 6(3) | Easy uninstall of preinstalled apps, changeable defaults, and choice screens |
| Art. 6(4) | Allow third-party apps and app stores (sideloading), subject to proportionate integrity safeguards |
| Art. 6(5) | No self-preferencing in ranking, indexing, and crawling; fair, transparent, non-discriminatory conditions |
| Art. 6(7) | Free, effective interoperability with hardware and software features used for the gatekeeper's own services |
| Art. 6(9)–(10) | Effective end-user data portability and business-user access to data generated on the platform |
| Art. 6(11) | Fair, reasonable, and non-discriminatory (FRAND) sharing of search ranking, query, click, and view data with rival search engines |
| Art. 6(12)–(13) | FRAND access conditions for app stores, search engines, and social networks; no disproportionate termination conditions |

**Art. 7**: number-independent interpersonal communications services of the largest gatekeepers must offer basic interoperability with third-party providers.

**Cross-cutting duties**

- Anti-circumvention (Art. 13): no behavior that undermines the obligations, including through design, contract, or choice architecture.
- Reporting and assurance: annual compliance reports (Art. 11), merger notification (Art. 14), independent audit of consumer-profiling techniques (Art. 15), and an independent compliance function (Art. 28).

#### Enforcement Toolbox

```mermaid
flowchart TD
    A["Monitoring and regulatory dialogue"] --> B{"Is compliance measure effective?"}
    B -- "Yes" --> C["Continue monitoring"]
    B -- "Unclear for Art. 6 obligation" --> D["Specification proceedings (Art. 8) - binding measures, about 6 months"]
    B -- "No" --> E["Non-compliance proceedings (Art. 20)"]
    E --> F["Preliminary findings"]
    F --> G["Gatekeeper reply and access to file"]
    G --> H{"Decision"}
    H -- "Commitments or closure" --> C
    H -- "Non-compliance decision (Art. 29)" --> I["Cease-and-desist order plus fine up to 10 percent of worldwide turnover"]
    I --> J["Periodic penalty payments up to 5 percent of average daily turnover (Art. 31)"]
    I --> K{"Three non-compliance decisions within 8 years?"}
    K -- "Yes" --> L["Market investigation into systematic non-compliance (Art. 18) - behavioral or structural remedies"]
    E --> M["Interim measures (Art. 24) where serious and irreparable damage risk"]
```

Additional tools: market investigations to designate new services or update obligations (Arts. 17–19), whistleblower channel (Art. 43), cooperation with national courts and private enforcement (Arts. 38–39), and requests for information and inspections.

### Enforcement Landscape (as of October 2026)

#### DSA

- The first DSA fine, €120 million, was imposed on X in December 2025 after a two-year investigation. [mlex](https://www.mlex.com/mlex/articles/2422388)
- In May 2026 Temu was fined €200 million for failing to properly assess systemic risks of illegal products, which was only the second DSA non-compliance decision and the largest fine at that time. Temu was required to submit an Art. 75 action plan by 28 August 2026, followed by an opinion from the Board and a final Commission decision on implementation. [mlex](https://www.mlex.com/mlex/articles/2482700)[mondaq](https://www.mondaq.com/product-liability-safety/1797908/european-commission-fines-temu-%E2%82%AC200-million-for-breaching-the-digital-services-act)
- In July 2026 AliExpress received a non-compliance decision, with an action plan due by 20 October 2026. The fine was €550 million and the Commission found moderation resources, detection systems, penalty-policy enforcement, and product-compliance checks inadequate. [ieu-monitoring](https://ieu-monitoring.com/?p=1246145)[scl](https://www.scl.org/european-commission-fines-aliexpress-e550-million-for-breaching-dsa/)
- Preliminary findings were issued against Meta over the addictive design of Instagram and Facebook, including inadequate risk assessment of effects on well-being. [Substack](https://datalawgy.substack.com/p/dsa-tracker-10)
- In September 2026 the Commission issued preliminary findings that TikTok's minor-account settings do not meet DSA privacy, safety, and security standards. [wko](https://www.wko.at/information-consulting/werbung-marktkommunikation/aig-newsletter-14-september-2026)
- Reports also note new designations of additional services as very large online services. [Unverified] the precise category (VLOP versus VLOSE) assigned to each; consult the Commission's designation list. [wko](https://www.wko.at/information-consulting/werbung-marktkommunikation/aig-newsletter-14-september-2026)

Pattern: early decisions concentrate on **risk assessment and mitigation (Arts. 34–35)**, **advertising transparency**, **minors**, and **design choices**, rather than individual content-removal decisions.

#### DMA

- Apple and Meta received the first DMA non-compliance fines in April 2025 (EUR 500 million for anti-steering and EUR 200 million for the "pay or consent" model, respectively).
- On 23 July 2026 the Commission adopted two non-compliance decisions against Google, fining it €460 million for search self-preferencing and €430 million for Google Play anti-steering, a total of €890 million. Google has 60 days to comply or risks periodic penalty payments of up to 5% of worldwide turnover. [europa](https://europa.eu/newsroom/ecpc-failover/pdf/ip-26-1670_en.pdf)[europa](https://europa.eu/newsroom/ecpc-failover/pdf/ip-26-1670_en.pdf)
- In January 2026 the Commission opened specification proceedings on Google's interoperability and search-data-sharing obligations. [theatl](https://peachpie.theatl.social/c/technology/p/203465/commission-opens-proceedings-to-assist-google-in-complying-with-interoperabili)
- The first DMA review, published 28 April 2026, concluded the Act remains fit for purpose after two years of application. The review highlighted cloud services and AI as future focus areas. [coe](https://merlin.obs.coe.int/download/10547/pdf)[cepic](https://www.cepic.org/post/digital-markets-act-meps-want-stronger-enforcement-amid-external-pushback)
- The European Parliament's 30 April 2026 resolution urged full use of all enforcement tools and expressed concern that earlier fines on Meta and Apple were modest relative to the infringements. [digitalpolicyalert](https://digitalpolicyalert.org/event/39529-european-parliament-adopted-resolution-on-the-enforcement-of-the-digital-markets-act)
- On 25 June 2026 the Commission reached a preliminary position that AWS and Azure should be designated even though they do not meet the quantitative thresholds. Amazon and Microsoft can respond before a final decision, expected later in the year. [Inference] A confirmed designation would extend interoperability, data-portability, and anti-lock-in duties to cloud services, but the exact obligations and timeline were not specified in the preliminary stage. [europa](https://europa.eu/newsroom/ecpc-failover/pdf/ip-26-1444_en.pdf)[computerworld](https://www.computerworld.com/article/4190069/eu-microsoft-and-amazons-cloud-services-should-probably-be-classified-as-gatekeepers.html)

### Comparative Analysis

| Aspect | DSA | DMA |
| --- | --- | --- |
| Trigger | Service type and size | Designation as gatekeeper |
| Standard of proof | Breach of specific due-diligence duties | Breach of specific prohibitions and mandates; no market definition exercise per case |
| Remedies | Action plans, fines, periodic penalties, temporary access restriction as last resort | Cease-and-desist, fines, periodic penalties, specification, structural remedies after systematic non-compliance |
| Audit | Annual independent audit (VLOPs) | Independent audit of profiling techniques; annual compliance reports |
| User redress | Complaints, ODS bodies, courts, representative actions | Private enforcement in national courts; representative actions |
| Typical engineering workstreams | Notice-and-action, statement-of-reasons pipeline, ad repository, researcher APIs, risk assessment | Consent flows, choice screens, interoperability APIs, data portability, search data sharing, fee and steering terms |

### Penalty Exposure Calculations

Maximum statutory exposure scales with global turnover $T$:

$$F_{DSA}^{max} = 0.06\,T \qquad F_{DMA}^{max} = 0.10\,T \qquad F_{DMA,repeat}^{max} = 0.20\,T$$

Periodic penalty payments accrue daily. With average daily turnover $d = T/365$:

$$P_{DSA,day}^{max} = 0.05\,d \qquad P_{DMA,day}^{max} = 0.05\,d$$

**Example**: a provider with worldwide turnover of EUR 50 billion faces a theoretical DSA ceiling of EUR 3.0 billion and a DMA ceiling of EUR 5.0 billion (EUR 10.0 billion for a repeat infringement). The daily periodic penalty ceiling is $0.05 \times 50\times10^{9}/365 \approx 6.85\times10^{6}$, about EUR 6.85 million per day. Actual fines are calibrated on gravity, duration, recurrence, and affected users and have so far been far below these ceilings.

### Implementation Guidance

#### DSA: Notice-and-Action and Statement-of-Reasons Workflow

```mermaid
flowchart LR
    N["Notice received (Art. 16)"] --> V{"Required elements present?"}
    V -- "No" --> R["Request clarification"]
    V -- "Yes" --> T["Triage: trusted flagger priority, risk class"]
    T --> A["Assess: illegality or terms breach"]
    A --> D{"Decision"}
    D -- "No action" --> NF["Notify notifier with reasons and redress options"]
    D -- "Restrict content or account" --> S["Statement of reasons (Art. 17)"]
    S --> U["Notify affected recipient"]
    S --> DB["Submit to transparency database (Art. 24)"]
    U --> C["Internal complaint (Art. 20)"]
    C --> O["Out-of-court settlement body (Art. 21) or court"]
```

**Example**: a simplified Python sketch that validates an Art. 16 notice and produces a statement-of-reasons record. Field names are illustrative and do not reproduce the official database schema.

```python
from dataclasses import dataclass, asdict
from datetime import datetime, timezone
import json

@dataclass
class Notice:
    notice_id: str
    url: str
    explanation: str
    notifier_email: str | None
    good_faith_statement: bool
    trusted_flagger: bool = False

def validate_notice(n: Notice) -> list[str]:
    """Check Art. 16(2)-style minimum elements."""
    issues = []
    if len(n.explanation.strip()) < 30:
        issues.append("insufficiently substantiated explanation")
    if not n.url.startswith(("http://", "https://")):
        issues.append("exact electronic location missing")
    if not n.good_faith_statement:
        issues.append("bona fide statement missing")
    return issues

def statement_of_reasons(n: Notice, decision: str, ground: str, automated: bool) -> dict:
    return {
        "notice_id": n.notice_id,
        "decision": decision,                 # e.g. "removal", "demotion", "no_action"
        "facts_and_circumstances": n.explanation,
        "ground_type": ground,                # "illegal_content" or "terms_incompatibility"
        "automated_detection": automated,
        "automated_decision": False,
        "redress": ["internal_complaint", "out_of_court_settlement", "judicial_remedy"],
        "issued_at": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "priority_queue": "trusted_flagger" if n.trusted_flagger else "standard",
    }

notice = Notice("N-1042", "https://shop.example/item/889", 
                "Listing sells a product lacking the mandatory safety marking required by EU law.",
                "reporter@example.org", True, trusted_flagger=True)

problems = validate_notice(notice)
if problems:
    print({"status": "needs_clarification", "issues": problems})
else:
    print(json.dumps(statement_of_reasons(notice, "removal", "illegal_content", False), indent=2))
```

**Output**

```json
{
  "notice_id": "N-1042",
  "decision": "removal",
  "facts_and_circumstances": "Listing sells a product lacking the mandatory safety marking required by EU law.",
  "ground_type": "illegal_content",
  "automated_detection": false,
  "automated_decision": false,
  "redress": [
    "internal_complaint",
    "out_of_court_settlement",
    "judicial_remedy"
  ],
  "issued_at": "2026-10-04T09:30:00+00:00",
  "priority_queue": "trusted_flagger"
}
```

The timestamp varies per run. Production systems should also record the legal basis in detail, retention periods, and handling of personal data in submissions to the Commission's database.

#### DSA: Systemic Risk Register Pattern (Art. 34)

| Risk family | Example risk scenario | Likelihood / severity inputs | Mitigation candidates (Art. 35) | Evidence |
| --- | --- | --- | --- | --- |
| Illegal content | Sale of non-compliant products via marketplace sellers | Notice volumes, test-purchase failure rates, repeat-offender rate | Seller verification, listing-time checks, penalty-policy enforcement, moderator capacity matched to volume | Test results, moderation staffing ratios, appeal outcomes |
| Fundamental rights | Over-removal chills lawful speech | Appeal reversal rate, error rates by language | Human review, bias testing, clear appeal paths | Audit sampling |
| Civic discourse and elections | Coordinated manipulation of recommender feeds | Reach of inauthentic networks | Election-period reinforcement, ad restrictions, researcher access | Incident reviews |
| Minors and well-being | Addictive design, exposure to harmful content, unwanted contact | Usage patterns of minors, default settings | Age assurance, private-by-default accounts, no profiling-based ads to minors, limits on engagement loops | Design review records, A/B test documentation |

Regulators have emphasized that risk assessments must be realistic about resource constraints and test the actual platform behavior, not only document policies.

#### DMA: Compliance Engineering Map for Gatekeepers

| Obligation area | Technical control | Evidence artifact |
| --- | --- | --- |
| Consent (Art. 5(2)) | Granular consent service with no dark patterns; purpose-bound data stores | Consent logs, A/B test results, audit report |
| Anti-steering (Art. 5(4)) | Developer-facing terms and APIs permitting external offers; fee model scoped to initial acquisition | Terms, fee schedules, developer communications |
| Ranking neutrality (Art. 6(5)) | Common ranking pipeline with measurable parity metrics for own versus third-party services | Ranking experiment logs, parity dashboards |
| Interoperability (Arts. 6(7), 7) | Documented APIs, request-handling workflow with predictable timelines | Spec documents, request tracker metrics |
| Portability and data access (Arts. 6(9)–(10)) | Real-time, authorized export APIs | API uptime and usage statistics |
| Search data sharing (Art. 6(11)) | Anonymization pipeline, FRAND terms, access program | Anonymization assessment, access agreements |

#### DMA: What Business Users Can Do

1. Map which of your dependencies are on designated core platform services (app store, search, marketplace, advertising).
2. Review whether your contracts permit steering, parity, data access, and portability as the DMA now requires.
3. Retain evidence (ranking changes, fee notices, communications) to support complaints to the Commission or private claims in national courts.
4. Use the DSA channels in parallel where relevant: statements of reasons, internal complaints, and out-of-court dispute settlement for account suspensions.

### Interplay With Adjacent Frameworks

- **GDPR**: the DSA bans profiling-based advertising using special-category data (and to minors where reasonably certain), while the DMA's Art. 5(2) imports the GDPR consent standard. A platform may owe both a lawful basis under GDPR and compliance with these overlays.
- **AI Act and Data Act**: Parliament has urged complementarity between the DMA, the Data Act, and the AI Act. AI assistants and generative services are increasingly in scope for risk assessment (DSA) and for virtual-assistant and search analyses (DMA).
- **Product safety and consumer law**: marketplace duties under the DSA work together with product-safety and consumer-protection rules, which explains the focus on illegal products in recent decisions.
- **Operational resilience and security rules (NIS2, DORA)**: a service can be a DSA-regulated intermediary, a NIS2 entity, and a critical ICT third-party provider. Incident, continuity, and audit processes should be designed once and mapped to each regime.
- **Overlap of the two Acts**: some undertakings are both gatekeepers and VLOPs. Their compliance programs must manage simultaneous supervision by different enforcement tracks.

### Digital Maturity, Sustainability, and Resilience Perspective

| Maturity level | DSA readiness | DMA readiness (gatekeeper or dependent business) |
| --- | --- | --- |
| 1. Ad hoc | Manual takedowns; no statements of reasons | No inventory of platform dependencies |
| 2. Defined | Documented notice-and-action; basic transparency report | Contracts reviewed against DMA rights |
| 3. Managed | Automated SoR pipeline, appeals metrics, trusted-flagger routing | Monitored parity and interoperability metrics, or tracked fee and steering terms |
| 4. Measured | Quantified risk register with testing; audit-ready evidence | Continuous control testing; regulator-ready compliance reports |
| 5. Optimized | Risk and design review embedded in product lifecycle; researcher data access automated | Contestability treated as a product principle; multi-platform strategy to limit lock-in |

**Sustainability and resilience links**

- *Societal sustainability*: systemic risk assessment treats well-being, minors, and civic integrity as measurable risk categories, which makes platform design choices accountable.
- *Economic sustainability*: contestability, data portability, and fair access reduce concentration risk and make room for smaller European providers.
- *Resilience*: interoperability and portability reduce vendor lock-in and support exit strategies. The DSA's crisis-response mechanism and audit regime enforce continuity and preparedness expectations.
- *Environmental angle*: [Inference] cloud interoperability and switching rights could enable workload placement based on efficiency, but neither Act sets energy or carbon obligations directly.

### Common Pitfalls

- Treating the DSA as a content-takedown law only, and neglecting design, advertising, and recommender duties.
- Producing generic risk assessments that ignore real moderation capacity, language coverage, and testing data.
- Assuming DMA compliance means offering a technical option while degrading it through friction, fees, or warnings; anti-circumvention rules apply.
- Ignoring the legal-representative and point-of-contact duties for non-EU providers.
- Failing to retain evidence needed for audits and regulator requests for information.
- Assuming a micro or small enterprise exemption survives designation as a VLOP.

**Key Points**

- DSA: graduated obligations, safe harbours retained, systemic-risk regime for very large services, Commission-led enforcement with fines up to 6%.
- DMA: gatekeeper designation by thresholds or market investigation, obligations under Arts. 5–7, enforcement through dialogue, specification, fines up to 10% (20% repeat), and structural remedies.
- Enforcement is now producing fines and binding decisions under both Acts, with cloud and AI emerging as new frontiers.
- Compliance is an engineering, evidence, and governance discipline that benefits from a unified control framework.

**Related Topics**

- Systemic risk assessment methodologies and independent audit under the DSA
- DSA researcher data access and the ad repository APIs
- Protection of minors, age assurance, and dark-pattern design rules
- DMA specification decisions and interoperability engineering
- DMA treatment of cloud computing and AI services
- GDPR, AI Act, and Data Act interplay with platform regulation
- NIS2 and DORA obligations for digital service providers
- Private enforcement and representative actions against platforms
- Digital sovereignty and vendor lock-in risk management