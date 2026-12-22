## Export Controls and Sanctions Compliance


### Overview and Scope

Export controls and economic sanctions are two related bodies of law that restrict who may receive goods, software, technology, services, and money, and for what purposes. **Export controls** restrict the transfer of specific items (and the technology to make or use them) for national security, non-proliferation, human rights, and foreign policy reasons. **Economic sanctions** restrict dealings with designated countries, regions, entities, individuals, vessels, and sectors, regardless of what the item is.

In a tiered supply chain (Tier-n suppliers feeding Tier-2, Tier-1, and OEM or brand-owner nodes, then distributors and end users), both regimes attach to many points: a controlled component may be exported by a Tier-2 supplier, incorporated by a Tier-1 assembler, re-exported by the OEM, and resold by a distributor to an end user the OEM never meets. Liability can follow the item and the transaction through every hop, and a party may be liable even when it did not export anything itself (for example, by financing, shipping, brokering, or "causing" another party's violation).

This reference covers the legal architecture, classification and license determination, ownership-and-control analysis, restricted party screening, red flags, compliance program design, enforcement, and how to architect controls across supplier and customer tiers. It closes with a worked example, including code.

This material is educational and is not legal advice. Sanctions designations, control lists, license policies, and penalty amounts change frequently, sometimes within days, and regimes differ by jurisdiction. Verify current requirements with the issuing authority (for example, BIS, DDTC, OFAC, the EU Official Journal, UK OFSI and ECJU) and qualified export and sanctions counsel. All numeric examples are hypothetical unless stated.

**Key Points**

- Export controls follow the **item, technology, destination, end user, and end use**. Sanctions follow the **party, jurisdiction, and activity**. A transaction must clear both.
- Classification is the foundation of export controls, in the same way that tariff classification is the foundation of customs. The exporter or the party that controls the technical data usually has to determine it.
- Ownership and control rules can extend restrictions to unlisted entities, so screening only the names on a list is not enough.
- US civil sanctions and export control liability is generally strict, meaning intent or knowledge is not needed for a civil violation, while criminal liability requires willfulness.
- The weakest control in a multi-tier chain is usually data: missing classification of lower-tier parts, missing ownership data for counterparties, and unmanaged technology sharing.

### Export Controls, Sanctions, and Customs Compared

| Dimension | Export controls | Economic sanctions | Customs and tariffs |
| --- | --- | --- | --- |
| Primary purpose | Restrict transfer of sensitive items and know-how | Restrict dealings with designated targets | Collect duty, enforce admissibility, compile statistics |
| What triggers it | Item classification, destination, end user, end use | Identity or ownership of a party, location, sector, activity | Tariff classification, origin, value |
| Typical legal object | Goods, software, technology, sometimes services | Persons, property interests, transactions, financial services | Goods crossing a border |
| Scope of persons | Often attaches to the item wherever it goes (extraterritorial reach in some regimes) | Often attaches to nationals, residents, entities in the jurisdiction, and sometimes non-nationals through secondary measures | Importer of record and declarant |
| Authorization model | Licenses, license exceptions, general authorizations | General and specific licenses, exemptions | Rulings, special regimes |
| Liability style | Strict civil (US), criminal if willful | Strict civil (US, UK), criminal if willful | Reasonable care standard in many systems |
| Evidence | Classification records, license files, end-use statements | Screening records, ownership analysis, license files | Declarations, valuation and origin files |

### Legal Architecture

**Multilateral and plurilateral regimes**

These are political arrangements among participating states, not directly binding on companies. Participating states implement them through national control lists.

| Regime | Focus |
| --- | --- |
| Wassenaar Arrangement | Conventional arms and dual-use goods and technologies |
| Nuclear Suppliers Group | Nuclear and nuclear-related dual-use items |
| Missile Technology Control Regime | Missiles and delivery systems and related items |
| Australia Group | Chemical and biological weapons precursors, equipment, and agents |
| UN Security Council sanctions | Binding on UN member states, implemented through national and regional law |

**United States**

| Regime | Statutory basis (examples) | Administrator | Scope |
| --- | --- | --- | --- |
| Export Administration Regulations (EAR) | Export Control Reform Act of 2018 | Bureau of Industry and Security (BIS), Department of Commerce | Dual-use, commercial, and less sensitive military items on the Commerce Control List (CCL); items not listed are designated EAR99 |
| International Traffic in Arms Regulations (ITAR) | Arms Export Control Act | Directorate of Defense Trade Controls (DDTC), Department of State | Defense articles, services, and technical data on the US Munitions List |
| OFAC sanctions programs | International Emergency Economic Powers Act (IEEPA), Trading with the Enemy Act, program-specific statutes | Office of Foreign Assets Control (OFAC), Department of the Treasury | Asset blocking, embargoes, sectoral and menu-based restrictions, secondary sanctions |
| Nuclear-related controls | Atomic Energy Act and related rules | Department of Energy (technology assistance), Nuclear Regulatory Commission (equipment and materials) | Nuclear technology and materials |
| Anti-boycott rules | EAR Part 760, Internal Revenue Code provisions | BIS, Treasury | Prohibit or require reporting of certain boycott-related requests |

Enforcement partners include the Department of Justice (criminal prosecution), Customs and Border Protection and Homeland Security Investigations (border and investigative enforcement), and the Department of State (additional sanctions authorities).

**European Union**

- **Dual-use controls:** Regulation (EU) 2021/821 sets a common control list (Annex I), authorization types (individual, global, national general, and Union General Export Authorisations), "catch-all" controls for unlisted items with certain end uses, and rules on brokering, technical assistance, and transit. Licenses are issued by Member State authorities.
- **Restrictive measures (sanctions):** Council Decisions under the Common Foreign and Security Policy, implemented by directly applicable Council Regulations (for example, the Russia sectoral measures regulation and the Russia asset freeze regulation). Member States enforce and penalize.
- **Criminalization:** Directive (EU) 2024/1226 requires Member States to criminalize violations of EU restrictive measures. National transposition status and penalties vary, so verify per Member State.

**United Kingdom**

Sanctions are made under the Sanctions and Anti-Money Laundering Act 2018. The Office of Financial Sanctions Implementation (OFSI) handles financial sanctions, the Office of Trade Sanctions Implementation (OTSI) handles trade sanctions enforcement, and the Export Control Joint Unit (ECJU) licenses strategic exports. UK civil liability for financial sanctions breaches is strict.

**Other jurisdictions and conflicts of law**

Many states maintain their own control lists and sanctions (for example, Canada, Japan, Switzerland, Australia, South Korea, and China). Some jurisdictions use counter-measures, including blocking or anti-sanctions legislation (the EU Blocking Statute and China's Anti-Foreign Sanctions Law are examples) that can conflict with other regimes' requirements. Where regimes conflict, companies need a documented legal analysis before acting, and escalation to counsel is generally required.

### Export Control Mechanics

**Classification**

Classification identifies which control list entry, if any, applies to an item, software, or technology. It is a legal determination based on technical parameters.

| System | Identifier | Notes |
| --- | --- | --- |
| EAR | Export Control Classification Number (ECCN) such as a five-character alphanumeric code; EAR99 for items subject to the EAR but not listed | The ECCN structure encodes a category (0 to 9), product group (A to E: equipment, test equipment, materials, software, technology), and a reason-for-control tier |
| ITAR | USML category (Roman numerals) and paragraph | Defense articles and technical data; a product is either ITAR or EAR, and jurisdiction should be settled before classification |
| EU | Annex I entry of Regulation (EU) 2021/821, aligned with the multilateral lists plus EU additions | National military lists apply separately |
| Other | National control list numbers | Often mirror Wassenaar categories |

Practical controls:

- Classify by technical specification (performance parameters, design, function), not by the commercial name or HS code. A tariff code and an export control classification are different determinations, and one does not substitute for the other.
- Where jurisdiction or classification is uncertain, authorities offer formal mechanisms (for example, commodity classification requests and commodity jurisdiction requests in the US system).
- Re-classify when the design, firmware, performance, or source technology changes, and when the control list is amended.
- Classify software and technology separately from the hardware they relate to.

**Jurisdiction and reach under the EAR**

The EAR applies to items in the US, all US-origin items wherever located, foreign-made items that incorporate more than a specified level of controlled US-origin content, and certain foreign-produced items made with US technology or software or at plants built with them. Key concepts:

- **General Prohibitions:** The EAR sets ten general prohibitions (for example, exporting or re-exporting controlled items without a license, re-exporting certain foreign-made items containing US content, foreign direct product rules, dealing with denied parties, end-use prohibitions, embargoes, and proceeding with a transaction with knowledge that a violation has occurred).
- **De minimis rule:** A foreign-made item that contains controlled US-origin content below a specified percentage of its value is generally not subject to the EAR on that basis. The common thresholds are 25% and 10% (the lower threshold applies to certain destinations), and some items have no de minimis threshold. Calculation methods are prescribed.
- **Foreign direct product rules (FDPR):** These capture certain foreign-made items that are direct products of US-origin technology or software (or made by a plant or major component that is itself a direct product of such technology), when destined for specified end users or destinations. Several FDPRs exist, with different conditions.
- **Deemed exports and re-exports:** Releasing controlled technology or source code to a foreign national in the US is treated as an export to that person's most recent country of citizenship or permanent residency, subject to rule-specific details.
- **Re-export and transfer (in-country):** Moving an item from one foreign country to another, or changing its end use or end user within a country, can require authorization.

ITAR does not have a de minimis rule: ITAR-controlled components generally keep their controlled status when incorporated into foreign-made items, absent specific provisions.

**License determination logic (EAR-style)**

```mermaid
flowchart TD
    A["Transaction: item, party, destination, end use"] --> B{"Party screening: listed, or owned 50 percent or more by listed parties?"}
    B -- "Hit" --> X["Stop: escalate, no dealings without authorization analysis"]
    B -- "Clear" --> C{"Destination or region under embargo or sectoral ban?"}
    C -- "Yes" --> Y["Stop or analyze specific authorization and exemptions"]
    C -- "No" --> D["Classify item: ECCN, USML category, EU Annex I, or not listed"]
    D --> E{"Controlled for this destination, or end-use catch-all triggered?"}
    E -- "Yes" --> F{"License exception or general authorization available?"}
    F -- "Yes" --> G["Document eligibility and conditions"]
    F -- "No" --> H["Apply for license and hold shipment"]
    E -- "No" --> I["No license required, with documented rationale"]
    G --> J["Ship after screening re-check, filing, and recordkeeping"]
    I --> J
    H --> K["Ship only after license issued and within its terms"]
    J --> L["Retain records for the required period"]
    K --> L
```

Steps in order:

1. Identify the parties: exporter, consignee, intermediate consignees, end user, freight forwarder, banks, and vessel or carrier where relevant.
2. Screen all parties against restricted party lists and ownership data.
3. Check the destination and any regional or sectoral restrictions.
4. Classify the item, software, or technology.
5. Determine reasons for control (for example, national security, regional stability, anti-terrorism, missile technology, chemical and biological weapons, crime control) and check them against the destination country in the applicable control table.
6. Check end-use and end-user based controls, which can apply to items that are not otherwise controlled for the destination (for example, military end use, nuclear, missile, WMD, or specific industry-based end-use controls).
7. Identify available license exceptions or general authorizations and verify that **all** conditions are met, since an exception can be lost by a single unmet condition.
8. If a license is needed, apply, wait for approval, and comply with its conditions and expiry.
9. File required export data and retain records.

**License types and exceptions (illustrative)**

| Authorization | Description |
| --- | --- |
| Individual license | Specific transaction or party, usually with conditions |
| Broader or multi-shipment license (global, project, or distribution) | Covers repeated shipments within defined limits |
| General authorization (EU Union General Export Authorisations, UK Open General Export Licences) | Pre-published authorization for defined items, destinations, and conditions, usually with registration or reporting duties |
| License exception (EAR) | Regulatory exemption from a license requirement if specific conditions are satisfied; examples cover certain low-value shipments, temporary exports, governments, and technology and software under restriction |
| No license required (NLR) | The item is not controlled for that destination and no prohibitions apply |
| ITAR exemptions | Specific, narrow exemptions in the ITAR, each with record and notice requirements |

**Technology, software, and cloud**

- Controlled technology can move by email, shared drives, product lifecycle management systems, design reviews, supplier portals, visits, and conversations. Controls attach to the release of technical information, not just to physical shipments.
- Cloud and remote access can constitute an export or re-export when controlled technology is stored or accessed outside the authorized jurisdiction or by foreign persons. Specific carve-outs exist for certain end-to-end encrypted storage and transmission arrangements under conditions, so confirm eligibility with counsel.
- A **technology control plan** documents access restrictions, user nationality and location checks where legally relevant, logging, visitor control, and data location rules.

### Sanctions Mechanics

**Types of sanctions**

| Type | Description | Example effect |
| --- | --- | --- |
| Comprehensive (embargo) | Broad prohibition on dealings with a country or region | Almost all trade and financial dealings prohibited unless licensed or exempt |
| List-based (targeted) | Designation of specific persons, entities, vessels, aircraft | Assets blocked; prohibited from dealings |
| Sectoral | Restrictions on defined sectors or activities | Prohibitions on debt, equity, technology, services, or goods for a sector |
| Import and export bans | Prohibitions on specific goods, origins, or destinations | Bans on certain commodities or technology categories |
| Services and maritime restrictions | Restrictions on providing services (shipping, insurance, financial) | Price cap compliance conditions on certain oil services |
| Secondary sanctions | Measures targeting non-national parties for dealings with sanctioned targets | Loss of access to a market or financial system |
| Anti-circumvention measures | Controls aimed at diversion and evasion | Third-country restrictions and tool-based measures |

Comprehensive programs, targets, and general licenses change over time. Always check the current program status and licensing.

**Ownership and control**

Designated parties often hold interests in other entities, so authorities extend restrictions to those entities.

- **US (OFAC):** Entities owned 50% or more, directly or indirectly, in the aggregate, by one or more blocked persons are themselves blocked, even if not listed. Ownership is aggregated across blocked owners. Control alone, without 50% ownership, does not automatically block an entity under this rule, but it is a major risk factor and may lead to designation.
- **EU and UK:** Asset freeze rules generally cover entities that are owned (above 50%) or controlled by listed persons, and the control test uses factors such as the ability to appoint a majority of the board or direct the entity's affairs. Treatment of aggregation and indirect ownership differs by regime and guidance [Inference: aggregation of separate minority holdings by multiple listed persons is not treated identically across US, EU, and UK regimes, so each must be analyzed separately].
- **Dealings with blocked entities:** Prohibitions generally cover making funds or economic resources available directly or indirectly, with specific exceptions and licenses.

A formal expression of the OFAC-style ownership test is:

$$B(x) = \sum_{o \in O(x),\ \text{blocked}(o)} s_{o,x}$$



$$\text{blocked}(x) \iff x \in L \ \lor\ B(x) \ge 50$$

where $L$ is the set of listed parties, $O(x)$ is the set of owners of entity $x$, and $s_{o,x}$ is the percentage of $x$ held by owner $o$. Indirect ownership counts through intermediate entities that are themselves blocked. For risk analysis beyond the legal test, a pro-rata exposure measure is useful:

$$E(x) = \sum_{o \in O(x)} s_{o,x} \cdot \frac{E(o)}{100}, \qquad E(o) = 100 \ \text{for listed}\ o$$

Entities with meaningful but sub-threshold exposure should receive enhanced due diligence because designations, ownership changes, and control facts can shift quickly.

**Who is bound**

- **US persons:** US citizens and permanent residents wherever located, entities organized under US law (and their foreign branches), and anyone physically in the US. Some programs also reach foreign subsidiaries of US companies or non-US persons who cause violations by US persons (for example, by routing US dollar payments or by exporting US-origin goods).
- **Non-US persons:** May be liable for causing violations, for conspiracy, for re-exporting US-controlled items, and for conduct that triggers secondary measures.
- **EU persons:** Nationals of Member States, entities incorporated in the EU, anyone in EU territory, and EU business done anywhere. Several Russia-related measures require EU parents to use best efforts to ensure that non-EU subsidiaries comply, and require contractual "no re-export" clauses for specified goods when selling to third countries.

**Russia-related sectoral and anti-circumvention features (illustrative of how modern programs work)**

- Export bans on categories of dual-use, industrial, and technology goods, including "common high priority" items identified by coordinating states by tariff code because they are found in Russian military equipment.
- Import bans on specified commodities and on products that incorporate Russian-origin inputs even when processed in third countries, which creates mill certificate and origin tracing duties for some metals.
- Contractual "no re-export to Russia" clauses for specified items, with obligations to include them in sale contracts.
- Oil price cap rules, with attestation and recordkeeping duties on service providers.
- Transaction bans on certain third-country entities and payment facilitators.
- Anti-circumvention tools that allow restricting exports of specified items to third countries identified as diversion points.
- Rolling designation of third-country traders, banks, crypto services, and vessels.

**General licenses and exemptions**

Sanctions programs often include general licenses (authorizations open to everyone meeting conditions) and specific licenses (granted to an applicant). Wind-down licenses allow orderly exit within limited time. Humanitarian, agricultural, medical, telecommunications, and personal communications exemptions exist in many programs, but each has conditions. Always verify the current license text and expiry.

### Current Developments (as of 10 November 2026)

These developments illustrate how quickly this area moves. Verify each against the primary source before relying on it.

- **BIS Affiliates Rule:** In late September 2025, BIS issued a rule that extends Entity List style restrictions to any entity at least 50 percent owned, directly or indirectly, individually or in the aggregate, by one or more Entity List parties, or by unlisted entities that are restricted because of their ownership. The rule also reached entities held by parties on the Military End User List or covered OFAC sanctions programs, and conformed the Entity List and Russia and Belarus military end user foreign direct product rules. [federalregister](https://www.federalregister.gov/documents/2025/11/12/2025-19846/one-year-suspension-of-expansion-of-end-user-controls-for-affiliates-of-certain-listed-entities)[pillsburylaw](https://www.pillsburylaw.com/en/news-and-insights/bis-affiliates-rule.html)
- **Suspension and extension:** BIS paused the rule for one year beginning 10 November 2025, following the US-China trade arrangement reached in late October 2025. On 5 November 2026, BIS released a final rule extending the suspension through 10 January 2027. The rule remains in the regulations in a dormant state and has not been deleted, so companies should keep ownership data collection and screening capabilities ready. Further extension, modification, or reinstatement is possible [Inference: the pattern of short extensions suggests the date could move again, so teams should monitor Federal Register notices rather than assume a fixed reinstatement date]. [U.S.-China Trade Truce Extended Two Months: BIS Affiliates Rule Suspension Follows +2](https://www.mondaq.com/unitedstates/export-controls-trade-investment-sanctions/1854664/us-china-trade-truce-extended-two-months-bis-affiliates-rule-suspension-follows)
- **OFAC penalty regulations:** OFAC published the Sanctions Penalties Regulations (31 CFR Part 505), effective 25 September 2026, consolidating penalty provisions previously scattered across program-specific rules. Law firm summaries state that these updates memorialize existing enforcement practice and do not make substantive changes. The consolidation codifies the practice of halving base civil penalties where OFAC learns of a violation through a voluntary self-disclosure. [OFAC Creates Unified Sanctions Penalties Regulations +2](https://www.mondaq.com/unitedstates/money-laundering/1852394/ofac-creates-unified-sanctions-penalties-regulations)
- **Penalty amounts:** The IEEPA civil penalty maximum is the greater of $377,700 or twice the transaction that underlies the violation, and the same source notes that civil IEEPA liability is strict while criminal liability requires willfulness. A law firm summary reports that the Office of Management and Budget issued a memorandum in April 2026 stating that there would be no annual inflation adjustment to federal civil monetary penalties for calendar year 2026. [OFAC Creates Unified Sanctions Penalties Regulations +2](https://www.mondaq.com/unitedstates/money-laundering/1852394/ofac-creates-unified-sanctions-penalties-regulations)
- **EU 20th Russia package:** The package entered into force on 24 April 2026 and added measures aimed at circumvention, including activation of the anti-circumvention tool against Kyrgyzstan, which commentators describe as the first time the EU used this tool in practice. [mondaq](https://www.mondaq.com/export-controls-trade-investment-sanctions/1780154/deadlock-broken-eu-adopts-20th-russia-sanctions-package)[jdsupra](https://www.jdsupra.com/legalnews/the-eu-s-20th-sanctions-package-against-4864249/)
- **EU 21st Russia package:** The Council adopted it on 23 July 2026. Summaries report a large number of new listings, a suspension for one year of the oil price cap adjustment mechanism that leaves the crude cap at $44.10 per barrel, and new restrictions on crypto-asset service channels. [mondaq](https://www.mondaq.com/export-controls-trade-investment-sanctions/1823564/eu-council-adopts-21st-sanctions-package-against-russia)
- **Rolling approach:** The EU also adopted a smaller package in June 2026 as part of a plan to impose sanctions on a rolling basis, so screening lists and rule sets should be refreshed continuously and not only at major package dates. [mondaq](https://www.mondaq.com/export-controls-trade-investment-sanctions/1806566/eu-adopts-mini-sanctions-package-against-russia)

### Restricted Party Screening

Restricted party screening compares transaction parties against government lists and internal risk data.

**Lists to consider (non-exhaustive)**

| Jurisdiction | Examples |
| --- | --- |
| US | OFAC Specially Designated Nationals (SDN) list and other OFAC lists; BIS Entity List, Military End User List, Unverified List, Denied Persons List; State Department debarred and nonproliferation lists |
| EU | Consolidated list of persons, groups, and entities subject to EU financial sanctions; Annexes listing entities supporting the Russian military-industrial complex |
| UK | UK Sanctions List and OFSI consolidated list |
| UN | UN Security Council consolidated list |
| Other | National lists (Canada, Switzerland, Japan, Australia, and others) and internal watchlists |

Each list has different legal consequences. An SDN hit means blocking and reporting obligations, while an Entity List hit means license requirements with a policy of denial in many cases, and an Unverified List hit usually means added diligence and statements.

**What to screen**

- Customers, ship-to and bill-to parties, end users, distributors, resellers
- Suppliers and sub-tier suppliers, contract manufacturers, subcontractors
- Beneficial owners (ownership data), directors, signatories, and agents
- Banks and payment intermediaries, freight forwarders, carriers, notify parties, consignees
- Vessels (IMO numbers), aircraft, and ports where relevant
- Addresses and countries, since regional programs apply to places

**Screening points**

At onboarding, at each order, before shipment, at payment, when list updates occur (event-driven re-screening of the whole population, not only new transactions), and when ownership or control changes.

**Matching and tuning**

A basic string similarity score between a party name $a$ and a list name $b$ uses an edit-distance measure $d_L$:

$$\text{sim}(a,b) = 1 - \frac{d_L(a,b)}{\max(|a|,|b|)}$$

Production tools combine fuzzy matching, transliteration, alias tables, phonetic algorithms, address and identifier matching (registration number, tax ID, IMO, date of birth), and country context. Thresholds should be risk-based and documented, tested with known true positives, and re-tuned on a schedule. Over-tuning to reduce false positives is a recognized risk.

**Alert adjudication**

Define a tiered review process with documented rationale, second-level review for high-risk or ambiguous matches, escalation to sanctions counsel for potential true matches, and a decision log that is retained. Where a true match to a blocked person occurs, regimes impose specific blocking, rejection, and reporting duties, usually within short deadlines. Do not release the transaction before the legal consequence is understood.

### Red Flags

Government guidance and enforcement cases highlight recurring indicators of diversion and evasion:

- The customer or its address is similar to a listed party or is a shell or newly formed company with opaque ownership
- The customer declines to provide end-use or end-user information, or the stated end use is inconsistent with its business
- The product's capability exceeds the stated needs, or the order is unusual for the customer's business
- Delivery to a freight forwarder, trading hub, or free zone address as the final destination
- Unusual shipping routes, circuitous routing, or use of transshipment points known as diversion routes
- Payment from a third party, payment through unrelated jurisdictions, or willingness to pay in cash or at inflated prices
- Reluctance to accept normal installation, training, or maintenance services for sophisticated equipment
- Requests to remove labels, change documentation, mislabel goods, or alter classification
- Orders for items on high-priority lists (for example, electronic components found in military systems) by new customers in transshipment countries
- Vessels with disabled or manipulated tracking, frequent flag or name changes, or ship-to-ship transfers
- Sudden changes in ownership after a designation of a former owner, or a new owner that is a relative or associate of a listed person

A single red flag may have an innocent explanation, but unresolved red flags should trigger documented follow-up and hold the transaction. "Knowledge" in many regimes includes awareness of a high probability, and deliberate avoidance of learning the facts can be treated as knowledge.

### Enforcement and Penalties

- **United States:** Civil penalties for IEEPA-based sanctions and export controls are the greater of a fixed statutory amount, adjusted for inflation, or twice the value of the transaction. Criminal penalties for willful violations can include fines up to $1 million and imprisonment up to 20 years per violation under the principal statutes. Administrative sanctions can include denial of export privileges, Entity List designation, debarment, and loss of licenses.
- **Aggravating and mitigating factors:** Enforcement guidelines weigh willfulness or recklessness, awareness of conduct, harm to program objectives, individual characteristics, compliance program quality, remedial response, and cooperation. Voluntary self-disclosure can substantially reduce penalties.
- **Statute of limitations and recordkeeping:** US limitation periods and record retention requirements have lengthened in recent years (a ten-year limitation period now applies to many sanctions violations, and OFAC recordkeeping periods were extended accordingly), while EAR record retention is generally five years from the relevant event. Verify current periods.
- **EU and UK:** Penalties and procedures are set nationally in the EU (supported by the EU criminalization directive), and the UK applies strict civil liability for financial sanctions with penalties tied to the breach value, plus criminal offences for knowing or reasonable-cause conduct.
- **Individual liability:** Directors, officers, and employees can face personal liability. Corporate liability can arise from acts of employees, agents, and, in some regimes, subsidiaries.
- **Successor and acquisition liability:** Acquirers can inherit violations, so pre-acquisition due diligence and post-acquisition remediation are standard practice.

### Compliance Program Architecture

Regulators publish expectations for compliance programs. BIS describes eight elements of an export compliance program: management commitment, risk assessment, export authorization, recordkeeping, training, audits, handling violations and taking corrective action, and a compliance manual. OFAC describes five components of a sanctions compliance program: management commitment, risk assessment, internal controls, testing and auditing, and training. The two frameworks are compatible, and a combined program usually works best.

| Component | Key practices |
| --- | --- |
| Management commitment | Senior sponsorship, adequate resources, empowered compliance officers, reporting lines that allow independence, a culture that rewards escalation |
| Risk assessment | Periodic assessment of products, technologies, customers, geographies, channels, supply chain, and M&A, with risk ratings that drive controls |
| Internal controls | Written policies and procedures, classification process, screening, license management, technology control plan, contract clauses, transaction holds, escalation matrix |
| Testing and auditing | Independent testing of screening effectiveness, sample transaction audits, license condition audits, issue tracking and remediation |
| Training | Role-based training for sales, procurement, engineering, logistics, finance, IT, and executives, with test and attendance records |
| Recordkeeping | Retain classification, screening, license, shipping, and decision records for the longest applicable period in an accessible, auditable form |
| Violation handling | Defined process for investigation, privileged review, voluntary self-disclosure decisions, corrective action, and discipline |

**Suggested roles**

- A senior export and sanctions compliance officer (in ITAR contexts, an "empowered official" with authority to refuse transactions)
- Screening operations team and adjudicators
- Classification specialists working with engineering
- Procurement and supplier management, who hold supplier data
- Logistics and customs functions, who hold shipping and filing data
- Finance and treasury, who control payments and bank relationships
- IT security and HR, for technology access and foreign person access controls
- Legal counsel for escalations, licenses, and disclosures

**Suggested control metrics**

- Share of active part numbers with a current, approved classification
- Share of counterparties screened, with ownership data collected and refreshed within policy
- Time from list update to completed re-screening
- Alert volume, true match rate, false positive rate, and average clearance time
- Number of transactions held, released, and rejected, with reasons
- Open audit findings and remediation age
- Training completion by role
- License utilization and condition compliance rate
- Number and root cause of internal incidents and disclosures

### Controls Across a Tiered Supply Chain

**Why tiers complicate compliance**

- Classification information sits with the party that designs and makes the part, but the exporter of record is often a different party downstream.
- An item may be controlled when sold as a component and not controlled once incorporated, or vice versa, depending on the control entry and de minimis analysis.
- De minimis and foreign direct product analysis require knowing the US-origin content and the technology origin of foreign-made items, which sits in lower-tier supplier data.
- Counterparty ownership is rarely visible beyond the first tier.
- Technology flows through engineering collaboration with suppliers, contract manufacturers, and joint development partners, often outside the shipping system.
- Distributors and resellers can divert products to prohibited end users or destinations after the OEM has sold the product.
- Sanctions import restrictions can require proof that inputs are not of prohibited origin even when the supplier itself is not sanctioned.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="100%" role="img" aria-labelledby="ecs_gates_title">
<title id="ecs_gates_title">Six Control Gates for Every Cross-Border Transaction (svg_diagram)</title>
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Six Control Gates for Every Cross-Border Transaction (svg_diagram)</text>
<rect x="10" y="50" width="130" height="100" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="75" y="76" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">1 Parties</text>
<text x="75" y="100" text-anchor="middle" font-size="11" fill="currentColor">Restricted lists,</text>
<text x="75" y="116" text-anchor="middle" font-size="11" fill="currentColor">ownership 50%</text>
<text x="75" y="132" text-anchor="middle" font-size="11" fill="currentColor">and control</text>
<rect x="160" y="50" width="130" height="100" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="225" y="76" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">2 Destination</text>
<text x="225" y="100" text-anchor="middle" font-size="11" fill="currentColor">Embargoes, regions,</text>
<text x="225" y="116" text-anchor="middle" font-size="11" fill="currentColor">sectoral and</text>
<text x="225" y="132" text-anchor="middle" font-size="11" fill="currentColor">diversion hubs</text>
<rect x="310" y="50" width="130" height="100" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="375" y="76" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">3 Item</text>
<text x="375" y="100" text-anchor="middle" font-size="11" fill="currentColor">ECCN, USML, EU</text>
<text x="375" y="116" text-anchor="middle" font-size="11" fill="currentColor">Annex I, EAR99,</text>
<text x="375" y="132" text-anchor="middle" font-size="11" fill="currentColor">technology and code</text>
<rect x="460" y="50" width="130" height="100" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="525" y="76" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">4 End use</text>
<text x="525" y="100" text-anchor="middle" font-size="11" fill="currentColor">Catch-all controls,</text>
<text x="525" y="116" text-anchor="middle" font-size="11" fill="currentColor">military end use,</text>
<text x="525" y="132" text-anchor="middle" font-size="11" fill="currentColor">red flags</text>
<rect x="610" y="50" width="130" height="100" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="675" y="76" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">5 Authorization</text>
<text x="675" y="100" text-anchor="middle" font-size="11" fill="currentColor">License, exception,</text>
<text x="675" y="116" text-anchor="middle" font-size="11" fill="currentColor">general license,</text>
<text x="675" y="132" text-anchor="middle" font-size="11" fill="currentColor">conditions</text>
<rect x="760" y="50" width="130" height="100" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="825" y="76" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">6 Release</text>
<text x="825" y="100" text-anchor="middle" font-size="11" fill="currentColor">Final screen,</text>
<text x="825" y="116" text-anchor="middle" font-size="11" fill="currentColor">filing, records,</text>
<text x="825" y="132" text-anchor="middle" font-size="11" fill="currentColor">audit trail</text>
<line x1="140" y1="100" x2="158" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#ecs_arr)" />
<line x1="290" y1="100" x2="308" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#ecs_arr)" />
<line x1="440" y1="100" x2="458" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#ecs_arr)" />
<line x1="590" y1="100" x2="608" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#ecs_arr)" />
<line x1="740" y1="100" x2="758" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#ecs_arr)" />
<line x1="10" y1="185" x2="890" y2="185" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" />
<text x="10" y="212" font-size="13" font-weight="bold" fill="currentColor">Where each tier touches the gates</text>
<text x="10" y="236" font-size="12" fill="currentColor">Tier-2 and Tier-1: supply classification data, origin of technology, subcontractor and ownership details.</text>
<text x="10" y="256" font-size="12" fill="currentColor">OEM: owns the final classification, license decisions, end-user due diligence, and contract flow-down.</text>
<text x="10" y="276" font-size="12" fill="currentColor">Distributors and logistics partners: screen resellers and consignees, report diversion, and keep transaction records.</text>
<text x="10" y="306" font-size="12" font-style="italic" fill="currentColor">Any gate can stop a shipment. Repeat gates 1 and 6 at order, pre-shipment, and payment stages.</text>
</svg>

**Allocation of responsibilities**

| Role | Typical control responsibilities | Data it should hold or provide |
| --- | --- | --- |
| Tier-n and Tier-2 suppliers | Classify own products; disclose US-origin content and controlled technology; screen their own suppliers; notify of ownership changes and listings | Classification, content percentages, technology origin, ownership information |
| Tier-1 suppliers and contract manufacturers | Classify assemblies; manage subcontractor access to technology; comply with flowed-down clauses; maintain records | BOM-level data, subcontractor list, access logs |
| OEM or brand owner | Determine final classification and jurisdiction; obtain licenses; screen customers and distributors; manage technology control plan | Classification master, license register, screening records, end-use statements |
| Distributors and resellers | Screen downstream customers; honor re-export restrictions; report suspicious orders | Customer lists, end-use statements, sales records |
| Freight forwarders and carriers | Screen consignees and routes; hold shipments on request; keep shipping records | Booking and routing data, vessel details |
| Banks and payment providers | Apply their own sanctions controls; may reject or block payments | Transaction data |
| Compliance and legal | Policy, training, audit, licensing strategy, disclosures | Program records |

**Illustrative trade controls master record**

```yaml
part:
  part_number: "CTRL-3301"
  description: "Programmable motor controller module"
  classification:
    - regime: "EAR"
      value: "ECCN-PLACEHOLDER"
      basis_ref: "CLS-2026-0412"
      reviewed: "2026-09-15"
      next_review_trigger: ["design_change", "control_list_update"]
    - regime: "EU_Annex_I"
      value: "ENTRY-PLACEHOLDER"
      basis_ref: "CLS-2026-0412"
  us_origin_content:
    percent_of_value: 8.0
    controlled_us_content: true
    de_minimis_basis_ref: "DM-2026-0077"
  technology:
    controlled_technology_ref: "TECH-ECCN-PLACEHOLDER"
    shared_with_suppliers: ["Tier1-B"]
    technology_control_plan_ref: "TCP-044"
counterparty:
  id: "CUST-88120"
  type: "distributor"
  country: "Country-X"
  screening:
    last_screened: "2026-11-09"
    lists_checked: ["US_SDN", "BIS_Entity", "BIS_MEU", "EU_Consolidated", "UK", "UN"]
    ownership_data:
      source: "registry_extract"
      collected: "2026-10-12"
      max_listed_ownership_percent: 0.0
      pro_rata_exposure_percent: 0.0
    result: "clear"
  risk:
    tier: "elevated"
    factors: ["transshipment_region", "high_priority_item"]
  contract_controls:
    no_reexport_clause: true
    end_use_statement_ref: "EUS-2026-0391"
    audit_right: true
review_triggers:
  - "list_update"
  - "ownership_change"
  - "new_ship_to_address"
  - "order_anomaly"
  - "classification_change"
```

**Architectural principles**

- **Central screening and classification services:** One governed service for restricted party screening, ownership analysis, classification lookup, and license determination, called by the ERP, order management, procurement, transportation, and payment systems. This avoids fragmented local logic.
- **Event-driven controls:** Re-screen the full counterparty population when lists change, re-evaluate classifications when specifications or control lists change, and hold in-flight orders that become non-compliant.
- **Hard system holds:** Block order release, shipment confirmation, and payment until screening and licensing steps are complete, with override rights limited and logged.
- **Ownership data pipeline:** Collect beneficial ownership information at onboarding and refresh periodically, using registry data, questionnaires, and commercial data providers, and compute ownership exposure across multi-level chains.
- **Supplier data requirements:** Contractually require suppliers to provide classification, US-origin content, technology origin, country of manufacture, and notification of changes in a structured format.
- **Technology access governance:** Tie access to controlled engineering data to user identity, nationality or authorization status where legally relevant, location, and approvals, with logging and periodic recertification.
- **Segregation of duties:** Separate classification, screening adjudication, license decisions, and shipment release.
- **Evidence retention:** Preserve screening results, adjudication rationales, classifications, licenses, end-use statements, and shipping records in a tamper-evident store.
- **Jurisdiction-aware rules:** Encode rules per regime (US, EU, UK, UN, others) with effective dates so decisions can be reproduced and conflicts of law flagged for legal review.
- **Distribution channel controls:** Use partner agreements with screening duties, sales reporting, re-export restrictions, and audit rights, and monitor sell-through data for anomalies.

```mermaid
flowchart LR
    T2["Tier-2 suppliers: classification, content, ownership data"] --> SCR["Central screening and classification service"]
    T1["Tier-1 suppliers: BOM, technology access, subcontractors"] --> SCR
    CUST["Customers, distributors, end users"] --> SCR
    LOG["Forwarders, carriers, banks, vessels"] --> SCR
    LISTS["Control and sanctions lists: US, EU, UK, UN"] --> SCR
    SCR --> DEC["Decision engine: block, hold, license, release"]
    DEC --> ERP["ERP and transport systems: holds and releases"]
    DEC --> LIC["License management and condition tracking"]
    DEC --> AUD["Audit trail and records"]
    AUD --> SCR
```

**Contract clauses that matter in tiered structures**

- Compliance with export control and sanctions laws and representations about ownership, listing status, and no dealings with prohibited parties
- Obligation to disclose classification, origin of technology, and US-origin content, and to update on change
- No re-export, no diversion, and no sale to specified countries or end users, with flow-down to downstream buyers, including statutory clauses where required (for example, "no re-export to Russia" clauses for specified goods under EU rules)
- End-use and end-user statements and the right to require them again on request
- Audit and record access rights, including for authority inquiries
- Notification duties for listings, investigations, change of control, and licenses
- Right to suspend or terminate without penalty if performance would violate law or create sanctions risk
- Sanctions and force majeure clauses drafted to deal with new designations, embargoes, and license refusals, including payment currency and bank rejection scenarios
- Technology transfer terms: permitted recipients, locations, security measures, and sub-licensing limits
- Indemnities, understanding that enforceability can be limited and that a regulator will hold the legally responsible party accountable regardless of contract allocation

### Worked Example

**Scenario:** An OEM operates a global supply chain. Its compliance engine runs two checks on every proposed transaction: (1) an ownership analysis on counterparties, and (2) a simplified license determination. All entities, ownership data, classifications, and rules below are fictional and the logic is a simplified illustration, not a statement of any real control list.

**Part A: Ownership screening.** Two named parties, SDN-Alpha and SDN-Beta, are on a sanctions list. The engine computes whether an entity is blocked by the 50% aggregate rule and its pro-rata exposure.

| Entity | Owners (percentage) |
| --- | --- |
| Delta Trading | SDN-Alpha 30, SDN-Beta 25, Private Investors 45 |
| Echo Components | SDN-Alpha 30, Holding Co 70 |
| Foxtrot Logistics | Delta Trading 60, Other 40 |
| Golf Metals | Echo Components 80, Other 20 |

Reasoning: Delta Trading is owned 55% in aggregate by two blocked persons, so it is blocked. Foxtrot Logistics is 60% owned by a blocked entity, so it is blocked through indirect ownership. Echo Components has only 30% blocked ownership, so it is not blocked by the ownership test, and Golf Metals is not blocked because its owner Echo is not itself blocked. Both Echo and Golf still carry meaningful exposure and need enhanced due diligence.

**Part B: License determination and penalty exposure.**

```python
from functools import lru_cache

LISTED = {"SDN-Alpha", "SDN-Beta"}
OWNERS = {
    "Delta Trading":     {"SDN-Alpha": 30, "SDN-Beta": 25, "Private Investors": 45},
    "Echo Components":   {"SDN-Alpha": 30, "Holding Co": 70},
    "Foxtrot Logistics": {"Delta Trading": 60, "Other": 40},
    "Golf Metals":       {"Echo Components": 80, "Other": 20},
}


@lru_cache(maxsize=None)
def blocked(entity):
    """OFAC-style test: listed, or 50 percent or more owned by blocked parties."""
    if entity in LISTED:
        return True
    held = sum(s for o, s in OWNERS.get(entity, {}).items() if blocked(o))
    return held >= 50


@lru_cache(maxsize=None)
def exposure(entity):
    """Pro-rata percentage of ownership traceable to listed parties."""
    if entity in LISTED:
        return 100.0
    return sum(s * exposure(o) / 100 for o, s in OWNERS.get(entity, {}).items())


print("Ownership screening")
for name in ["Delta Trading", "Echo Components", "Foxtrot Logistics", "Golf Metals"]:
    b, e = blocked(name), exposure(name)
    if b:
        action = "Reject and escalate"
    elif e >= 10:
        action = "Enhanced due diligence"
    else:
        action = "Standard screening"
    print(f"{name:<18}{'BLOCKED' if b else 'not blocked':<13}exposure={e:.1f}%  -> {action}")


def determine(classification, dest_tier, party_listed, red_flag):
    """Simplified, fictional decision logic for illustration only."""
    if party_listed:
        return "STOP: restricted party, no shipment without licensing counsel"
    if dest_tier == "embargoed":
        return "STOP: comprehensive sanctions, specific authorization analysis"
    if red_flag:
        return "HOLD: resolve end-use red flags"
    if classification == "EAR99":
        return "No license required (re-check end-use and end-user controls)"
    if dest_tier == "low":
        return "Evaluate license exception, else apply for license"
    return "License required"


cases = [
    ("T1", "EAR99", "low",        False, False),
    ("T2", "XA001", "elevated",   False, False),
    ("T3", "XA001", "low",        False, False),
    ("T4", "EAR99", "elevated",   True,  False),
    ("T5", "EAR99", "embargoed",  False, False),
    ("T6", "EAR99", "low",        False, True),
]
print()
print("License determination")
for cid, cls, tier, listed, flag in cases:
    print(f"{cid}: {determine(cls, tier, listed, flag)}")


def ieepa_max_civil(txn_value, floor=377_700):
    """Statutory maximum civil penalty: greater of fixed amount or twice the transaction."""
    return max(floor, 2 * txn_value)


print()
print("Penalty exposure")
for v in (50_000, 400_000):
    print(f"Transaction ${v:,}: statutory max civil penalty ${ieepa_max_civil(v):,}")
```

**Output**



```
Ownership screening
Delta Trading     BLOCKED      exposure=55.0%  -> Reject and escalate
Echo Components   not blocked  exposure=30.0%  -> Enhanced due diligence
Foxtrot Logistics BLOCKED      exposure=33.0%  -> Reject and escalate
Golf Metals       not blocked  exposure=24.0%  -> Enhanced due diligence

License determination
T1: No license required (re-check end-use and end-user controls)
T2: License required
T3: Evaluate license exception, else apply for license
T4: STOP: restricted party, no shipment without licensing counsel
T5: STOP: comprehensive sanctions, specific authorization analysis
T6: HOLD: resolve end-use red flags

Penalty exposure
Transaction $50,000: statutory max civil penalty $377,700
Transaction $400,000: statutory max civil penalty $800,000
```

The penalty rule is:

$$P_{max} = \max(F,\ 2V)$$

where $F$ is the fixed statutory amount and $V$ is the transaction value. For a $50,000 transaction the fixed amount governs. For a $400,000 transaction twice the value governs, which shows that exposure scales with deal size and that a statutory maximum is far above the transaction value for small deals.

**Conclusion:** Foxtrot Logistics has a lower pro-rata exposure (33%) than Delta Trading, yet it is blocked, because the legal test counts a blocked intermediary's holding fully while the pro-rata measure does not. Echo Components and Golf Metals pass the legal test but carry significant exposure, which is why a risk-based process sends them to enhanced due diligence. In a real program, results also depend on list contents, ownership data quality and recency, jurisdiction-specific tests (EU and UK control criteria differ), and counsel review.

### Common Failure Modes

- Screening only direct customers and not intermediaries, end users, owners, banks, vessels, or sub-tier suppliers
- Treating a clear name match result as a clean result without ownership analysis
- Confusing a tariff classification with an export control classification, or relying on a supplier's classification for a different jurisdiction
- Ignoring technology and software transfers through engineering systems, email, cloud access, and visitors
- Failing to compute de minimis and direct product content because lower-tier suppliers cannot provide data
- Using a license exception without checking every condition, or shipping after a license expired or was exhausted
- Releasing shipments to freight forwarders or hubs without final end-user information
- Overlooking list updates between order and shipment, or between periodic batch screenings
- Treating sanctions as only a banking issue when trade, services, and technology flows are also covered
- Insufficient controls on resellers and distributors, with no downstream diversion monitoring
- Poor tuning of screening tools, either generating unmanageable noise or missing aliases and transliterations
- Inadequate response to red flags, including closing alerts without documented rationale
- Neglecting conflicts of law (for example, blocking statutes and anti-sanctions laws) when operating in multiple jurisdictions
- Not diligencing acquisitions, leading to inherited violations
- Weak records, making it impossible to defend decisions or support a voluntary disclosure

### Best Practices

- Approve a written, risk-based program with named owners, senior sponsorship, and the resources to enforce stop-ship decisions.
- Build and maintain a classification master for all products, software, and technology, and route design changes through a classification review.
- Collect structured supplier data on classification, US-origin content, and technology origin, and tie data refreshes to engineering changes.
- Collect and refresh beneficial ownership data for higher-risk counterparties, and compute multi-level ownership exposure in addition to name screening.
- Apply event-driven re-screening whenever relevant lists change, and monitor rule changes that alter legal tests (for example, ownership-based restrictions that are suspended but may return).
- Maintain a technology control plan for controlled engineering data, including cloud and remote access.
- Use contractual flow-downs with distributors and suppliers, and audit them.
- Test screening effectiveness periodically with synthetic and historical cases, and tune thresholds with documented rationale.
- Maintain an escalation and voluntary disclosure process with counsel, including decision criteria and timelines.
- Train staff in role-specific scenarios, including sales, procurement, engineering, logistics, and finance.
- Monitor regulatory changes in every jurisdiction where the company operates and map them to affected products, customers, and contracts.
- Run due diligence and post-closing integration plans for acquisitions and joint ventures.

### Emerging Issues

- Rolling and frequent sanctions packages, with growing use of third-country designations and anti-circumvention tools that put pressure on intermediaries, banks, crypto platforms, and trading hubs
- Ownership-based restrictions that extend list-based controls to affiliates, which are suspended or revised on short cycles, creating planning uncertainty
- Extension of controls to advanced computing, semiconductor manufacturing, quantum, and artificial intelligence related items and technology, with frequent rule changes [Inference: companies in these sectors should expect classification and license policy changes within a typical product development cycle]
- Increased use of critical minerals and related technology export licensing as a trade policy tool by several states
- Greater cooperation among enforcement authorities and increased corporate and individual criminal exposure, including EU-level criminalization of sanctions violations
- Consolidation and modernization of enforcement regulations and guidelines, with continued emphasis on compliance programs and self-disclosure
- Maritime sanctions enforcement focused on shadow fleets, vessel identity manipulation, and price cap attestations
- Intersection with forced labor, due diligence, and customs enforcement regimes, requiring material-level traceability beyond sanctions screening alone
- Growing conflict-of-law risk as blocking statutes and counter-sanctions measures expand
- Use of analytics and AI in screening and classification, which can improve efficiency but still requires validation and human accountability [Inference: regulators generally hold the company responsible for the accuracy of decisions regardless of the tool used]

**Related Topics**

- Export Control Classification methodology for dual-use and military items
- ITAR registration, licensing, and technical data controls
- Foreign direct product rules and de minimis analysis
- Beneficial ownership analysis and ownership-based restrictions
- Restricted party screening system design and tuning
- End-use and end-user due diligence and red flag escalation
- Technology control plans, cloud controls, and foreign national access
- Russia-related sectoral, import, and anti-circumvention measures
- Maritime and shipping sanctions compliance
- Voluntary self-disclosure strategy and internal investigations
- Anti-boycott compliance
- Sanctions and export clauses in supply and distribution contracts
- Mergers and acquisitions trade compliance due diligence
- Conflict of laws, blocking statutes, and multinational compliance governance