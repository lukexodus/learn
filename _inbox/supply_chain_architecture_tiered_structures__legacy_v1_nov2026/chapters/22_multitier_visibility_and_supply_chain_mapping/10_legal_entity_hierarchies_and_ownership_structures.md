## Legal Entity Hierarchies and Ownership Structures


Multitier visibility is the ability to identify and monitor suppliers beyond Tier 1, the parties a buyer contracts with directly, down through Tier 2, Tier 3 and deeper. Supply chain mapping is the practice of building that picture as a structured, queryable model. A **legal entity hierarchy** describes how separately incorporated entities relate to one another (parent, subsidiary, affiliate, branch). An **ownership structure** records who holds the equity, voting rights and contractual control over each entity, ideally traced up to natural persons or a state. This topic covers the concepts, the math, the data sources, the regulatory drivers, the data models and the operating practices needed to represent ownership and control accurately in a tiered supply chain map.

**Note:** Thresholds, definitions and regulatory status vary by jurisdiction and change over time. This material is technical education, not legal advice, and legal conclusions should be confirmed with qualified counsel.

---

### Why Legal Entity Structure Matters for Multitier Visibility

A supplier master record usually represents a **contracting entity** or a trading name, not the economic reality behind it. Ownership data is needed to answer questions that supplier-level data cannot:

- **Contagion of restrictions.** Sanctions, export controls and forced-labor enforcement often reach entities owned or controlled by a listed party, even when the entity is not itself listed.
- **Hidden concentration.** Several suppliers at different tiers may share one ultimate parent, so one failure, sanction or strike can affect many nodes at once.
- **Correct assignment of obligations.** Due diligence, reporting and contractual duties attach to specific legal entities, not to brands or sites.
- **Enforceability and recourse.** Who signs, who guarantees, and who is behind a thinly capitalized subsidiary determine whether claims can be recovered.
- **Credit and continuity risk.** Group support, intra-group dependencies and change-of-control events affect supplier viability.
- **Data integrity.** Without a legal-entity backbone, duplicates, aliases and acquired companies fragment the supplier graph.

---

### Foundational Concepts

#### Legal Entities Versus Related Constructs

| Construct | What it is | Separate legal personality? | Typical identifiers | Role in a supply chain map |
| --- | --- | --- | --- | --- |
| Legal entity (company) | Registered juridical person that can contract, own assets and sue | Yes | Registration number, LEI, DUNS, VAT/tax ID | Contracting party and node in the ownership graph |
| Branch / permanent establishment | Extension of one legal entity in another location | No (part of the same entity) | Branch DUNS, LEI branch relationship | Same legal entity as head office, different jurisdiction |
| Site / facility | Physical location such as a plant, mine or warehouse | No | GS1 Global Location Number (GLN), address, coordinates | Where activity happens, operated by a legal entity |
| Brand / trade name (DBA) | Marketing or "doing business as" name | No | Trademark records | Alias used for matching |
| Division / business unit | Internal organizational unit | No | Internal codes | Internal mapping only |
| Corporate group | Set of entities under common control | No (not itself a person) | Ultimate parent's identifiers | Aggregation level for risk and spend |
| Trust, foundation, partnership | Arrangements with jurisdiction-dependent personality | Varies | Varies, often non-public | Frequent intermediate holders requiring look-through |

#### Ownership, Control and Influence

These three ideas are related but not interchangeable:

- **Ownership** is a claim on equity or profits, expressed as a percentage of shares or economic interest.
- **Voting control** is the proportion of votes, which can differ from equity because of dual-class shares, preferred shares or voting agreements.
- **Control by other means** covers the right to appoint or remove a majority of the board, veto rights, golden shares, shareholder agreements, nominee arrangements, and contractual control without equity.
- **Significant influence** is a lower tier of power. Under IAS 28, holding 20% or more of voting power is presumed to indicate it.

Key relationship terms:

| Term | Meaning |
| --- | --- |
| Direct parent (immediate parent) | The entity directly holding a controlling interest |
| Ultimate parent | The top entity of a control chain that is not itself controlled by another entity |
| Ultimate beneficial owner (UBO) | The natural person(s) who ultimately own or control the entity or benefit from it |
| Subsidiary | An entity controlled by another. Accounting definitions (IFRS 10) are based on control, not a fixed percentage |
| Associate | An entity over which the investor has significant influence but not control |
| Joint venture / joint arrangement | An entity or arrangement under joint control (IFRS 11) |
| Affiliate | Loose term for any entity under common control or with a parent-subsidiary link. Its meaning differs by statute |
| Special purpose vehicle (SPV) | Entity created for a narrow purpose, often with limited substance |
| Nominee | A person or entity holding legal title on behalf of another party |

#### Common Entity Forms by Jurisdiction

Legal-form suffixes help infer liability and structure. Standardized form codes exist in ISO 20275 (Entity Legal Forms).

| Jurisdiction | Typical forms | Notes |
| --- | --- | --- |
| United States | Inc., Corp., LLC, LP | LLC ownership is often non-public. State of formation matters |
| United Kingdom | Ltd, plc, LLP | Public register of persons with significant control |
| Germany | GmbH, AG, SE, GmbH & Co. KG | Registered in the Handelsregister with a court-specific number |
| France | S.A., S.A.S., S.A.R.L. | Registered in the Registre du commerce et des sociétés |
| Netherlands | B.V., N.V. | Common holding-company jurisdiction |
| China | Co., Ltd., wholly foreign-owned enterprise (WFOE), equity/contractual joint ventures | Variable interest entity (VIE) structures use contracts instead of equity |
| Japan | K.K., G.K. | Cross-shareholdings (keiretsu) are common |
| Malaysia / Singapore | Sdn Bhd / Pte Ltd | Frequent manufacturing and trading subsidiaries |
| India | Pvt Ltd, Ltd | Private versus public distinction matters for disclosure |
| Mexico / Brazil | S.A. de C.V. / Ltda. | Maquiladora and export-oriented subsidiaries are common |

---

### Ownership Structure Archetypes

| Archetype | Description | Visibility challenge | Typical signals |
| --- | --- | --- | --- |
| Simple chain | A owns B owns C | Percentages multiply along the chain | Single registry filings |
| Pyramid | Controlling stakes at each level magnify control over a small equity base | Control far exceeds economic interest | Large gap between voting and cash-flow rights |
| Star / holding conglomerate | One parent holds many subsidiaries across industries | Shared parent across unrelated tiers | Group annual report subsidiary lists |
| Cross-holding / circular | Entities hold each other's shares | Cycles break simple tree traversal | Keiretsu or chaebol-style groups |
| Joint venture | Two or more owners share control | Control may be shared at exactly 50% | Shareholders' agreements |
| Trust or foundation interposed | A legal arrangement sits between owner and company | Settlor, trustee and beneficiary roles must be resolved | Non-public trust deeds |
| State-owned or state-influenced | Government holds equity or special rights | Political and sanctions exposure, procurement rules | State holding vehicles, golden shares |
| Contractual control | Control through agreements rather than equity (e.g., VIE) | Registry equity holders differ from true controllers | Exclusive service and voting-proxy agreements |
| Nominee / straw owner | Registered holder acts for an undisclosed principal | Registered owners are not real owners | Many companies sharing one registered holder or address |

---

### Quantifying Ownership and Control

#### Direct and Indirect Economic Ownership

Let $p_{ij}\in[0,1]$ be the fraction of entity $j$ directly held by entity $i$. For a path $\pi=(v_0,v_1,\dots,v_k)$ from owner $i=v_0$ to target $j=v_k$, the path weight is the product of the edge fractions:

$$w(\pi)=\prod_{m=1}^{k}p_{v_{m-1}v_m}$$

When several paths exist, the effective (look-through) economic interest is the sum of the path weights:

$$E_{ij}=\sum_{\pi\in\Pi(i,j)}w(\pi)$$

Example: if $A$ holds 60% of $B$ and $B$ holds 55% of $C$, then $A$'s economic interest in $C$ is $0.60\times0.55=0.33$, or 33%.

#### Cross-Holdings and Cycles

Where entities hold each other's shares, the ownership graph contains cycles and simple path enumeration does not terminate cleanly. If $P$ is the matrix of direct holdings and its spectral radius is below 1, the total (direct plus indirect) ownership matrix is the geometric series:

$$T=\sum_{k=1}^{\infty}P^{k}=P(I-P)^{-1}$$

This integrated-ownership approach is established in the corporate ownership network literature. Variants exist that treat treasury or circular shares differently, so the method should be documented and applied consistently.

#### Control Propagation

Control is tested with thresholds, not multiplication. Starting from a seed entity $r$, define the controlled set iteratively:

$$C_0=\{r\},\qquad C_{t+1}=C_t\cup\Bigl\{j:\sum_{i\in C_t}v_{ij}>\tau\Bigr\}$$

Here $v_{ij}$ is the voting (or ownership) fraction of $j$ held by $i$, and $\tau$ is the threshold. The process repeats until the set stops growing.

- A **majority-control** test uses $\tau=0.5$ with strict inequality ($>$).
- A **"50 percent or more"** test, as used in several sanctions and export-control rules, uses $\ge$ instead.

The key difference from the economic interest calculation is that once an intermediate entity is controlled, its **entire** holding counts toward the next link, not its multiplied fraction. This is why an entity can be controlled, or captured by an aggregation rule, while the owner's multiplied economic interest looks small.

#### Uncertainty and Disclosure Bands

Registers often report ownership in bands rather than exact values. The UK persons-with-significant-control register, for example, reports bands such as more than 25% up to 50%, more than 50% up to under 75%, and 75% or more. When each edge is known only as an interval $[l,u]$, effective ownership can be bounded using the product of lower bounds and the product of upper bounds along each path, summed across paths:

$$E^{\min}_{ij}=\sum_{\pi}\prod_{e\in\pi}l_e,\qquad E^{\max}_{ij}=\sum_{\pi}\prod_{e\in\pi}u_e$$

Mapping systems should store the interval and a flag for "exact versus banded versus unknown", and should avoid collapsing ranges into false precision.

---

### Worked Example

A fictional OEM, Helios Mobility, buys from a Tier 1 supplier. That supplier buys from two Tier 2 suppliers. The ownership links behind those suppliers cross over each other.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 650" width="860" height="650" role="img" aria-labelledby="t1">
<title id="t1">Illustrative Ownership and Supply Overlay (svg_diagram)</title>
<rect width="860" height="650" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Illustrative Ownership and Supply Overlay (svg_diagram)</text>
<g font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<rect x="200" y="70" width="200" height="56" rx="8" fill="#fff4cc" stroke="#333333" />
<text x="300" y="94" font-weight="bold">A. Reyes</text>
<text x="300" y="112" font-size="11">Natural person (UBO candidate)</text>
<rect x="620" y="70" width="200" height="56" rx="8" fill="#dbe8ff" stroke="#333333" />
<text x="720" y="94" font-weight="bold">Kato Corp.</text>
<text x="720" y="112" font-size="11">Third-party JV partner</text>
<rect x="200" y="170" width="200" height="56" rx="8" fill="#dbe8ff" stroke="#333333" />
<text x="300" y="194" font-weight="bold">Reyes Holdings Ltd</text>
<text x="300" y="212" font-size="11">Holding company (BVI)</text>
<rect x="200" y="270" width="200" height="56" rx="8" fill="#dbe8ff" stroke="#333333" />
<text x="300" y="294" font-weight="bold">Meridian Group SE</text>
<text x="300" y="312" font-size="11">Intermediate parent</text>
<rect x="20" y="390" width="200" height="56" rx="8" fill="#d9f2d9" stroke="#333333" />
<text x="120" y="414" font-weight="bold">Meridian Components GmbH</text>
<text x="120" y="432" font-size="11">Tier 1 supplier</text>
<rect x="320" y="390" width="200" height="56" rx="8" fill="#d9f2d9" stroke="#333333" />
<text x="420" y="414" font-weight="bold">Precision Foundry Sdn Bhd</text>
<text x="420" y="432" font-size="11">Tier 2 supplier</text>
<rect x="620" y="390" width="200" height="56" rx="8" fill="#d9f2d9" stroke="#333333" />
<text x="720" y="414" font-weight="bold">Meridian-Kato JV Ltd</text>
<text x="720" y="432" font-size="11">Tier 2 supplier</text>
<rect x="20" y="550" width="200" height="56" rx="8" fill="#e8e8e8" stroke="#333333" />
<text x="120" y="574" font-weight="bold">Helios Mobility</text>
<text x="120" y="592" font-size="11">Buyer (OEM)</text>
</g>
<g stroke="#1f4e9c" stroke-width="2" fill="none">
<line x1="300" y1="126" x2="300" y2="168" marker-end="url(#arrB)" />
<line x1="300" y1="226" x2="300" y2="268" marker-end="url(#arrB)" />
<line x1="240" y1="326" x2="124" y2="388" marker-end="url(#arrB)" />
<line x1="340" y1="326" x2="380" y2="388" marker-end="url(#arrB)" />
<path d="M400,198 H480 V388" marker-end="url(#arrB)" />
<path d="M400,298 H670 V388" marker-end="url(#arrB)" />
<path d="M770,126 V388" marker-end="url(#arrB)" />
</g>
<g stroke="#a05a00" stroke-width="2" fill="none" stroke-dasharray="6,4">
<path d="M320,418 H224" marker-end="url(#arrO)" />
<path d="M720,446 V500 H170 V448" marker-end="url(#arrO)" />
<path d="M70,446 V548" marker-end="url(#arrO)" />
</g>
<g font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1f4e9c" font-weight="bold">
<text x="310" y="152">60%</text>
<text x="310" y="252">55%</text>
<text x="200" y="356">100%</text>
<text x="350" y="360" text-anchor="end">30%</text>
<text x="488" y="360">25%</text>
<text x="560" y="290" text-anchor="middle">50%</text>
<text x="778" y="260">50%</text>
</g>
<g font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#a05a00">
<text x="272" y="410" text-anchor="middle">supplies</text>
<text x="450" y="494" text-anchor="middle">supplies</text>
<text x="80" y="526">supplies</text>
</g>
<rect x="480" y="540" width="360" height="90" rx="6" fill="#f7f7f7" stroke="#999999" />
<g font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">
<line x1="495" y1="564" x2="545" y2="564" stroke="#1f4e9c" stroke-width="2" marker-end="url(#arrB)" />
<text x="558" y="568">Ownership link (equity %)</text>
<line x1="495" y1="588" x2="545" y2="588" stroke="#a05a00" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrO)" />
<text x="558" y="592">Supply flow (goods)</text>
<text x="495" y="616" font-size="11">All entities and names are fictional.</text>
</g>
</svg>

**Example**

Suppose A. Reyes is the person of interest, as either a UBO candidate or a sanctioned party. The table applies three different tests to each supply chain node.

| Target entity | Reyes's effective economic interest | Majority-control test (aggregate holdings from controlled entities > 50%) | "50 percent or more" propagation test |
| --- | --- | --- | --- |
| Reyes Holdings Ltd | 60.0% | Controlled | Captured |
| Meridian Group SE | $0.60\times0.55=33.0\%$ | Controlled | Captured |
| Meridian Components GmbH (Tier 1) | $0.33\times1.00=33.0\%$ | Controlled | Captured |
| Precision Foundry Sdn Bhd (Tier 2) | $0.60\times(0.25+0.55\times0.30)=24.9\%$ | Controlled (25% held directly by the holding company plus 30% held by the controlled Meridian Group is 55%) | Captured |
| Meridian-Kato JV Ltd (Tier 2) | $0.33\times0.50=16.5\%$ | Not controlled (exactly 50% is not a majority, so this is a joint arrangement with Kato) | Captured (exactly 50% from Meridian Group) |

Interpretations:

- **Threshold evasion by structure.** Precision Foundry sits at 24.9% on multiplied economic interest, just under a 25% ownership indicator. A control test that aggregates holdings of controlled entities shows that Reyes still controls it.
- **Exactly 50%.** The JV is not a subsidiary under a majority test, but it is within scope of rules written as "50 percent or more."
- **Tier-1 exposure from Tier-2 ownership.** The Tier 1 supplier and one of its Tier 2 suppliers share an ultimate controller. This is hidden concentration that supplier-level data would miss.

---

### Identifiers, Data Sources and Registries

| Source / identifier | Issuer or owner | Hierarchy content | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Legal Entity Identifier (LEI), ISO 17442 | Global Legal Entity Identifier Foundation (GLEIF) and accredited issuers | Level 1 "who is who"; Level 2 "who owns whom" | Open, free, standardized | Level 2 follows accounting consolidation and many entities lack an LEI |
| DUNS and family tree | Dun & Bradstreet | Headquarters, domestic ultimate, global ultimate, subsidiary, branch | Wide coverage of private firms | Proprietary, and linkage rules may differ from legal ownership |
| National business registers | Government registries | Registered shareholders, directors, filings | Authoritative for the filing entity | Fragmented formats, and shareholders may be nominees |
| European Unique Identifier (EUID) via BRIS | EU Business Registers Interconnection System | Cross-border register linkage within the EU | Common key across member-state registers | Covers register records, not full ownership trees |
| UK Companies House PSC register | UK government | Persons with significant control, using bands | Public and free | Bands only, and self-reported |
| SEC filings (Exhibit 21 on Form 10-K, annual reports) | Listed companies | Significant subsidiaries list | Authoritative for listed groups | Significant subsidiaries only, and typically no percentages |
| Commercial ownership databases | Data vendors (e.g., Moody's Orbis, S&P Capital IQ, LSEG) | Multi-level ownership with percentages | Aggregated and searchable | Cost, coverage gaps and vendor-specific methodology |
| OpenCorporates, OpenSanctions | Open data projects | Entity records and some ownership links | Open licensing and cross-referencing | Uneven depth and freshness |
| Beneficial Ownership Data Standard (BODS) | Open Ownership | Schema for entities, persons and ownership-or-control relationships | Interoperable exchange format | A standard, not a data source |

#### GLEIF Level 1 and Level 2

- A **LEI** is a 20-character alphanumeric code: a 4-character issuer prefix, a 14-character entity-specific part, and 2 check digits computed under ISO 7064 (MOD 97-10).
- **Level 1** data identifies the entity (legal name, address, legal form, registration authority, status).
- **Level 2** data records relationships. The core types are *directly consolidated by* and *ultimately consolidated by*, based on **accounting consolidation**. Fund and international-branch relationship types also exist.
- Where an entity does not report a parent, it must give a **reporting exception** (for example, no known person, natural persons, non-consolidating, or non-public). Treat an exception as information, not as "no parent."

#### Commercial Hierarchies and Registry Data

Commercial databases and registers use different definitions of "parent." Accounting consolidation (control), majority equity ownership and registry shareholder lists can all produce different parents for the same entity. A mapping system should store which definition produced each link instead of storing a single undifferentiated "parent."

---

### Beneficial Ownership Regimes

Beneficial ownership transparency aims to identify the natural persons behind legal entities. The Financial Action Task Force (FATF) sets the global standard through Recommendations 24 (legal persons) and 25 (legal arrangements). Jurisdictions implement different thresholds, with 25% being common.

| Regime | Ownership indicator | Control prong | Fallback | Access |
| --- | --- | --- | --- | --- |
| FATF Recommendation 24 | No single mandated percentage. Jurisdictions set it (25% is common) | Control by other means | Senior managing official | Registers or equivalent mechanisms |
| EU Anti-Money Laundering Directives | More than 25% of shares, voting rights or ownership interest | Control by other means | Senior managing official | Narrowed to parties with a legitimate interest after the November 2022 Court of Justice ruling on public access |
| EU Anti-Money Laundering Regulation (Regulation (EU) 2024/1624) | 25% indicator, with scope for lower thresholds in higher-risk categories [Unverified: confirm against current text] | Control by other means | Senior managing official | Scheduled to apply from July 2027 [Unverified: confirm date] |
| UK persons with significant control | More than 25% of shares or votes | Right to appoint or remove a majority of the board, significant influence or control | Not applicable in the same form | Public, reported in bands |
| US FinCEN customer due diligence rule (for financial institutions) | 25% ownership prong | One individual with significant control | Not applicable | Collected by banks, not public |
| US Corporate Transparency Act | See status below | See status below | See status below | Non-public FinCEN database |

#### Current Status of US Beneficial Ownership Reporting

On 11 August 2026 FinCEN issued a final rule that permanently removes Corporate Transparency Act beneficial ownership reporting for U.S. companies, while certain foreign reporting companies registered to do business in the U.S. remain subject to reporting. The final rule adopts, with limited changes, the March 2025 interim final rule and continues to exempt domestic reporting companies. Commentators note that although the rule is described as permanent, a future administration could issue a new rule reinstating reporting for U.S. persons. [FinCEN Final Rule Permanently Relieves U.S. Companies of Beneficial Ownership Reporting Obligations +2](https://www.bdo.com/insights/tax/fincen-final-rule-permanently-relieves-us-companies-of-beneficial-ownership-reporting-obligations)

State-level regimes persist. New York's LLC Transparency Act took effect in January 2026 and is reported to apply only to non-U.S. entities, and several other states, including California, Maryland and Massachusetts, have proposed corporate transparency requirements. [mondaq](https://www.mondaq.com/unitedstates/corporate-and-company-law/1833640/fincen-terminates-beneficial-ownership-reporting-requirements-under-the-corporate-transparency-act-for-us-entities)

**Key implication:** A supply chain map for U.S.-formed suppliers cannot rely on a federal beneficial ownership database. It must draw on commercial data, filings, supplier attestations and, where available, state or foreign registries.

#### Identifying Beneficial Owners: Three-Prong Logic

1. **Ownership prong:** natural persons above the applicable threshold, via direct or indirect holdings.
2. **Control prong:** natural persons exercising control by other means (board appointment rights, veto rights, voting agreements, family or nominee arrangements).
3. **Fallback prong:** if no one is identified under the first two, record the senior managing official and document that no beneficial owner could be identified.

---

### Regulatory and Commercial Drivers

#### Sanctions and Export Controls

- **OFAC 50 Percent Rule.** Entities owned 50 percent or more, directly or indirectly, by sanctioned parties are subject to the same dealing prohibitions. Ownership of a blocked entity propagates in full through each link rather than being multiplied. Control without ownership does not automatically block an entity but is a significant red flag. [beneschlaw](https://www.beneschlaw.com/insight/new-bis-affiliates-rule-compliance-date-is-november-10-unless-suspended-by-us-china-truce/pdf/)
- **EU and UK restrictive measures.** Both use ownership (more than 50%) and control tests. Definitions of indirect ownership, aggregation and control differ from the OFAC approach, so test each regime separately rather than reusing one calculation.
- **BIS Affiliates Rule (U.S. export controls).** Issued 29 September 2025, the rule extended Export Administration Regulations license requirements to non-U.S. entities owned 50% or more, directly or indirectly, individually or in aggregate, by parties on the Entity List, the Military End-User List or certain OFAC-listed programs. It also introduced a red flag for foreign parties owned by listed entities even below 50%. [cov](https://www.cov.com/news-and-insights/insights/2025/10/suspended-for-one-year-us-department-of-commerce-expansion-of-end-user-controls-to-cover-affiliates-of-certain-listed-entities)[clearytradewatch](https://www.clearytradewatch.com/2025/10/bis-significantly-expands-application-of-export-control-restricted-party-lists-with-new-affiliates-rule/)
  - Status: the rule was suspended from 10 November 2025 through 9 November 2026, with controls to be reimposed on 10 November 2026 unless the suspension is extended. [jdsupra](https://www.jdsupra.com/legalnews/one-year-suspension-of-end-user-2081580/)
  - In late September 2026, the U.S. and China agreed to extend their trade truce through 10 January 2027, which is expected to bring a matching extension of the suspension, but a Federal Register notice formalizing it had not been published at the time of those reports. [natlawreview](https://natlawreview.com/article/bis-affiliates-rule-suspension-extended-uncertainty-remains)
  - [Unverified] Whether BIS has since published the formal notice should be checked in the Federal Register, because the original suspension is scheduled to end on 9 November 2026.
  - The rule remains on the books, so ownership-based screening for Entity List exposure remains prudent.

#### Forced Labor and Import Controls

- The U.S. **Uyghur Forced Labor Prevention Act** creates a rebuttable presumption that goods made wholly or in part in Xinjiang, or by entities on its Entity List, involve forced labor. Ownership and affiliation analysis helps identify related parties [verify against current CBP guidance].
- The EU **Forced Labour Regulation (Regulation (EU) 2024/3015)** is scheduled to apply from December 2027 [Unverified: confirm date] and relies on risk-based identification of products and operators, which depends on understanding who operates and owns upstream entities.

#### Mandatory Due Diligence Laws

- **EU Corporate Sustainability Due Diligence Directive (CSDDD).** The 2026 Omnibus amendments raised the scope thresholds to companies with more than 5,000 employees and more than 1.5 billion euros in net turnover, removed the climate transition plan obligation, capped penalties at 3% of net worldwide turnover, set national transposition by 26 July 2028 and compliance from July 2029. The amendments entered into force on 18 March 2026, deleted the harmonised civil liability norm, and largely retained the risk-based approach across the full chain of activities rather than limiting it to Tier 1 suppliers. [regulationtomorrow](https://www.regulationtomorrow.com/2026/02/omnibus-i-csrd-and-cs3d-simplification-council-of-european-union-adopts-final-text-t-simplify-sustainability-reporting-and-due-diligence-requirements/)[business-humanrights](https://www.business-humanrights.org/it/ultime-notizie/csddd-omnibus/)
- Even in narrower statutes, obligations differ for **direct** versus **indirect** suppliers. Germany's Supply Chain Due Diligence Act, for instance, applies full duties to direct suppliers and event-driven duties for indirect suppliers on substantiated knowledge. The statute has been under reform, so confirm its current status.

#### Anti-Corruption and Government Contracting

- Anti-bribery laws (U.S. FCPA, UK Bribery Act) treat government-owned or government-controlled entities as potential public officials or instrumentalities. Mapping **state ownership** and **politically exposed persons** among owners is therefore relevant to intermediaries and suppliers.
- U.S. federal procurement requires offerors to report their **immediate owner** and **highest-level owner** (FAR 52.204-17).
- Section 889 of the 2019 National Defense Authorization Act covers equipment from named telecommunications vendors and also from their **subsidiaries and affiliates**, which makes ownership data operationally necessary.

#### Trade, Tax and Accounting

- **Customs valuation.** Under the WTO Customs Valuation Agreement and U.S. law (19 U.S.C. §1401a(g)), buyers and sellers are "related" if, among other tests, one holds 5% or more of the other's voting stock, or both are controlled by a third party. Related-party status affects whether the transaction price is accepted as the customs value.
- **Transfer pricing.** Intra-group supply chains require arm's-length documentation, which depends on knowing the group perimeter.
- **Accounting.** IFRS 10 (consolidation based on control), IFRS 11 (joint arrangements), IAS 28 (associates, with 20% voting presumed as significant influence), IAS 24 (related parties) and U.S. ASC 810 (variable interest entities) determine group boundaries and related-party disclosure.

#### Comparison of Thresholds by Regime

| Regime | Simplified threshold or test | Aggregation / propagation notes |
| --- | --- | --- |
| OFAC 50 Percent Rule | 50% or more owned by blocked persons | Aggregates ownership by blocked persons. Ownership propagates in full through each link |
| BIS Affiliates Rule (suspended) | 50% or more owned by listed parties | Individually or in aggregate, including across list types. Red flag below 50% |
| EU / UK restrictive measures | More than 50% ownership, or control | Ownership and control are separate tests. Methods for indirect holdings vary |
| FATF / EU anti-money laundering / UK PSC | Commonly more than 25%, plus control | Control by other means is independent of percentage |
| U.S. customs related-party test | 5% or more of voting stock, or common control | Applies to related-party valuation |
| IFRS consolidation | Control (power, variable returns, link between them) | No fixed percentage |
| IAS 28 significant influence | 20% or more of voting power presumed | Rebuttable presumption |

---

### Data Model and Implementation

#### Core Entity-Relationship Model

A supply chain graph needs separate but linked structures for **legal entities**, **ownership/control edges**, **sites**, and **supply relationships**. Keeping ownership edges separate from supply edges prevents confusing "owns" with "buys from."

```mermaid
erDiagram
    LEGAL_ENTITY ||--o{ OWNERSHIP_EDGE : "is owner in"
    LEGAL_ENTITY ||--o{ OWNERSHIP_EDGE : "is owned in"
    LEGAL_ENTITY ||--o{ ENTITY_IDENTIFIER : "has"
    LEGAL_ENTITY ||--o{ SITE : "operates"
    LEGAL_ENTITY ||--o{ SUPPLY_RELATIONSHIP : "supplies as seller"
    LEGAL_ENTITY ||--o{ SUPPLY_RELATIONSHIP : "buys as buyer"
    OWNERSHIP_EDGE }o--|| SOURCE_RECORD : "evidenced by"
    LEGAL_ENTITY {
        bigint entity_id PK
        string legal_name
        string entity_type
        string jurisdiction
        string status
    }
    OWNERSHIP_EDGE {
        bigint edge_id PK
        bigint owner_id FK
        bigint owned_id FK
        decimal equity_pct
        decimal voting_pct
        string control_basis
        date valid_from
        date valid_to
        timestamp recorded_at
        decimal confidence
    }
    ENTITY_IDENTIFIER {
        bigint entity_id FK
        string scheme
        string value
    }
    SITE {
        bigint site_id PK
        bigint entity_id FK
        string gln
        string country
    }
    SUPPLY_RELATIONSHIP {
        bigint rel_id PK
        bigint seller_id FK
        bigint buyer_id FK
        int tier
        string category
    }
    SOURCE_RECORD {
        bigint source_id PK
        string source_name
        date retrieved_on
    }
```

#### Relational Schema

```sql
CREATE TABLE legal_entity (
  entity_id        BIGSERIAL PRIMARY KEY,
  legal_name       TEXT NOT NULL,
  entity_type      TEXT NOT NULL CHECK (entity_type IN
                     ('COMPANY','NATURAL_PERSON','TRUST','PARTNERSHIP',
                      'GOVERNMENT','FOUNDATION','BRANCH')),
  jurisdiction     CHAR(2),            -- ISO 3166-1 alpha-2
  lei              CHAR(20) UNIQUE,    -- ISO 17442
  duns             CHAR(9),
  registration_no  TEXT,
  status           TEXT DEFAULT 'ACTIVE'
);

CREATE TABLE ownership_edge (
  edge_id       BIGSERIAL PRIMARY KEY,
  owner_id      BIGINT NOT NULL REFERENCES legal_entity(entity_id),
  owned_id      BIGINT NOT NULL REFERENCES legal_entity(entity_id),
  equity_pct    NUMERIC(6,3) CHECK (equity_pct  BETWEEN 0 AND 100),
  voting_pct    NUMERIC(6,3) CHECK (voting_pct  BETWEEN 0 AND 100),
  pct_low       NUMERIC(6,3),          -- lower bound when only a band is known
  pct_high      NUMERIC(6,3),          -- upper bound when only a band is known
  control_basis TEXT,                  -- EQUITY, VOTING, BOARD_APPOINTMENT, CONTRACT, NOMINEE
  valid_from    DATE NOT NULL,         -- when the relationship became true
  valid_to      DATE,                  -- NULL = current
  recorded_at   TIMESTAMPTZ DEFAULT now(),  -- when we learned it (bitemporal)
  source        TEXT NOT NULL,
  confidence    NUMERIC(3,2),
  CHECK (owner_id <> owned_id)
);
```

Storing both **valid time** (when the relationship was true in the world) and **record time** (when the system learned it) allows "as-of" audit queries, such as what ownership was known on the date a purchase order was approved.

#### Effective Ownership by Recursive Query

```sql
WITH RECURSIVE paths AS (
  SELECT owner_id AS root_id,
         owned_id,
         equity_pct / 100.0 AS eff,
         ARRAY[owner_id, owned_id] AS path
  FROM ownership_edge
  WHERE valid_to IS NULL
    AND owner_id = :root_entity_id
  UNION ALL
  SELECT p.root_id,
         e.owned_id,
         p.eff * e.equity_pct / 100.0,
         p.path || e.owned_id
  FROM paths p
  JOIN ownership_edge e ON e.owner_id = p.owned_id
  WHERE e.valid_to IS NULL
    AND NOT e.owned_id = ANY(p.path)   -- cycle guard
)
SELECT owned_id, SUM(eff) AS effective_ownership
FROM paths
GROUP BY owned_id
ORDER BY effective_ownership DESC;
```

The cycle guard discards paths that revisit a node, which approximates results in graphs with cross-holdings. For circular structures, use the matrix formulation instead.

#### Top of the Majority-Ownership Chain

```sql
WITH RECURSIVE up AS (
  SELECT owned_id AS entity_id, owner_id AS ancestor_id,
         1 AS depth, ARRAY[owned_id, owner_id] AS path
  FROM ownership_edge
  WHERE valid_to IS NULL AND equity_pct > 50
  UNION ALL
  SELECT u.entity_id, e.owner_id, u.depth + 1, u.path || e.owner_id
  FROM up u
  JOIN ownership_edge e ON e.owned_id = u.ancestor_id
  WHERE e.valid_to IS NULL
    AND e.equity_pct > 50
    AND NOT e.owner_id = ANY(u.path)
)
SELECT DISTINCT ON (u.entity_id)
       u.entity_id, u.ancestor_id AS ultimate_parent_id, u.depth
FROM up u
WHERE NOT EXISTS (
  SELECT 1 FROM ownership_edge x
  WHERE x.owned_id = u.ancestor_id
    AND x.valid_to IS NULL
    AND x.equity_pct > 50
)
ORDER BY u.entity_id, u.depth DESC;
```

This returns the "majority-chain" ultimate parent. It can differ from a GLEIF accounting-consolidation parent or a commercial "global ultimate," so label the method on each stored result.

#### Control Propagation in Python

```python
import networkx as nx

EDGES = [
    ("Reyes",         "ReyesHoldings",      0.60),
    ("ReyesHoldings", "MeridianGroup",      0.55),
    ("MeridianGroup", "MeridianComponents", 1.00),
    ("MeridianGroup", "PrecisionFoundry",   0.30),
    ("ReyesHoldings", "PrecisionFoundry",   0.25),
    ("MeridianGroup", "MeridianKatoJV",     0.50),
    ("Kato",          "MeridianKatoJV",     0.50),
]

G = nx.DiGraph()
for owner, owned, share in EDGES:
    G.add_edge(owner, owned, share=share)


def effective_ownership(graph, root):
    """Sum of path products from root to each reachable node."""
    result = {}
    for target in graph.nodes:
        if target == root:
            continue
        total = 0.0
        for path in nx.all_simple_paths(graph, root, target):
            product = 1.0
            for u, v in zip(path, path[1:]):
                product *= graph[u][v]["share"]
            total += product
        if total > 0:
            result[target] = total
    return result


def propagate_control(graph, seed, threshold=0.50, inclusive=False):
    """Fixed-point control propagation.
    inclusive=False -> majority test (aggregate > threshold)
    inclusive=True  -> '50 percent or more' test (aggregate >= threshold)
    """
    controlled = {seed}
    changed = True
    while changed:
        changed = False
        for node in graph.nodes:
            if node in controlled:
                continue
            aggregate = sum(
                graph[u][node]["share"]
                for u in graph.predecessors(node)
                if u in controlled
            )
            hit = aggregate >= threshold if inclusive else aggregate > threshold
            if hit:
                controlled.add(node)
                changed = True
    return controlled


print("Effective economic interest of Reyes:")
for name, value in effective_ownership(G, "Reyes").items():
    print(f"  {name:<20} {value:.3f}")

print("Majority control (>50%):", sorted(propagate_control(G, "Reyes")))
print("50% rule (>=50%):      ", sorted(propagate_control(G, "Reyes", inclusive=True)))
```

**Output**



```
Effective economic interest of Reyes:
  ReyesHoldings        0.600
  MeridianGroup        0.330
  MeridianComponents   0.330
  PrecisionFoundry     0.249
  MeridianKatoJV       0.165
Majority control (>50%): ['MeridianComponents', 'MeridianGroup', 'PrecisionFoundry', 'Reyes', 'ReyesHoldings']
50% rule (>=50%):       ['MeridianComponents', 'MeridianGroup', 'MeridianKatoJV', 'PrecisionFoundry', 'Reyes', 'ReyesHoldings']
```

Implementation notes (behavior may vary by library version and graph size):

- `all_simple_paths` can grow exponentially on dense graphs. For large graphs, use matrix methods, dynamic programming on a condensed acyclic graph, or a graph database with bounded traversal depth.
- Floating-point arithmetic can push values across a threshold. Use `Decimal` or fixed-point percentages when comparing against legal thresholds.
- The control routine uses a single threshold. Real regimes differ on aggregation across list types, voting versus equity, and control-by-other-means. Encode each regime as an explicit rule set instead of a single generic function.

---

### Mapping Methodology

#### End-to-End Workflow

```mermaid
flowchart TD
    A["Seed: ERP vendor master and spend data"] --> B["Normalize names, addresses and tax IDs"]
    B --> C{"Match to a legal entity record?"}
    C -- "Yes" --> D["Attach identifiers: LEI, DUNS, registration number, VAT"]
    C -- "No" --> E["Manual review and registry lookup"]
    E --> D
    D --> F["Retrieve hierarchy: parent, ultimate parent, subsidiaries"]
    F --> G["Retrieve beneficial ownership and control data"]
    G --> H["Corroborate across independent sources"]
    H --> I{"Conflicts or gaps?"}
    I -- "Yes" --> J["Supplier outreach and documentary evidence"]
    J --> H
    I -- "No" --> K["Compute effective ownership and control paths"]
    K --> L["Overlay tier, spend, sanctions and risk attributes"]
    L --> M["Publish to supply chain graph"]
    M --> N["Monitor events and refresh"]
    N --> F
```

#### Step-by-Step Practice

1. **Seed from internal data.** Start with the vendor master, accounts payable and purchasing records. Spend data prioritizes where to invest effort.
2. **Resolve to legal entities.** Convert vendor names and trade names to the registered legal entity that invoices and contracts. Distinguish the **bill-from** entity, the **ship-from** site and the **manufacturing** entity, which may differ.
3. **Attach identifiers.** Store LEI, DUNS, registration number with registry and jurisdiction, tax ID and EUID where available. Multiple identifiers make later matching and de-duplication robust.
4. **Pull hierarchy data.** Retrieve direct parent, ultimate parent and known subsidiaries from the chosen sources. Record which source and which definition of "parent" produced each link.
5. **Pull beneficial ownership and control data.** Use registers, commercial data and supplier declarations. Record ownership bands and control-by-other-means separately.
6. **Corroborate.** Compare at least two independent sources for critical suppliers. Treat disagreements as findings to resolve, not as noise.
7. **Compute effective ownership and control.** Apply the explicit rule sets (economic interest, majority control, "50 percent or more," regime-specific tests) and store each result with the method used.
8. **Overlay tier and risk attributes.** Attach tier, spend, location, product category, sanctions and watchlist matches, state-ownership flags and any forced-labor risk indicators.
9. **Monitor.** Refresh on triggers such as acquisition announcements, registry changes, list updates, adverse media and supplier notifications, as well as periodic re-verification.
10. **Govern.** Assign data owners, define acceptable evidence, and keep an audit trail of decisions.

#### Confidence and Provenance

Every edge should carry its source, retrieval date, valid-time interval and confidence. When several independent sources agree, a noisy-OR style combination can summarize confidence:

$$c=1-\prod_{s}(1-r_s)$$

Here $r_s$ is the assigned reliability of each independent source $s$. This is a modeling convention, not a regulatory standard, and the reliability weights are judgment-based [Inference].

---

### Entity Resolution Considerations

- **Normalization.** Standardize legal-form suffixes (using ISO 20275 codes where possible), casing, punctuation, diacritics and address formats before matching.
- **Blocking and scoring.** Narrow candidate pairs using country, postal code or registration number. Then score candidates using string similarity on names, address similarity and identifier agreement.
- **Authoritative keys beat fuzzy names.** An exact match on registration number plus jurisdiction, or on LEI, should override name similarity.
- **Error asymmetry.** A **false merge** can attach another company's sanctions flags or ownership to the wrong supplier. A **false split** hides concentration and ownership links. Set thresholds so that uncertain cases go to human review.
- **Aliases and history.** Keep former names, trading names and predecessor entities from mergers and demergers.
- **Branches versus subsidiaries.** A branch is part of the same legal entity as its head office. Merging a subsidiary into its parent's record, or splitting a branch from its entity, produces wrong liability and jurisdiction analysis.

---

### Combining Ownership Graphs With Tier Maps

An ownership hierarchy is **not** a supply tier. Tier describes who buys from whom. Ownership describes who controls whom. The two graphs must be kept separate and then joined, so that analysis can ask, for example, "which of my Tier 2 suppliers share an ultimate controller with a Tier 1 supplier?"

#### Tier Compression

Where several tiers are controlled by the same parent, the apparent depth of the chain overstates its independence. A chain that looks like three independent tiers may be one economic actor. An ownership-adjusted view collapses entities with a common controller into one node when analyzing concentration and failure propagation.

#### Concentration by Ultimate Parent

A common metric is the Herfindahl-Hirschman Index (HHI) of spend share by ultimate parent group $g$:

$$HHI=\sum_{g}s_g^{2}$$

Here $s_g$ is group $g$'s share of spend, expressed on a 0 to 100 scale for readability.

**Example**

Six suppliers hold spend shares of 30, 20, 15, 15, 10 and 10 percent.

- Supplier-level HHI: $30^2+20^2+15^2+15^2+10^2+10^2=1950$.
- Suppose the first two suppliers share one ultimate parent and the next two share another. Group-level shares become 50, 30, 10 and 10 percent.
- Group-level HHI: $50^2+30^2+10^2+10^2=3600$.

Supplier-level analysis understates concentration by almost half in this example.

---

### Common Pitfalls and Risk Patterns

| Pattern | Why it hides ownership | Mitigation |
| --- | --- | --- |
| Threshold structuring | Holdings kept just under a reporting threshold, such as 24.9% | Apply control tests and aggregation, not only a single percentage |
| Layered holding companies | Many intermediate entities across jurisdictions | Trace to natural persons and record the gap when tracing stops |
| Nominee shareholders and directors | Registered holders are not real owners | Look for shared addresses and service providers, and require declarations |
| Trusts and foundations | Beneficial owners are settlors, trustees or beneficiaries | Collect trust role data and apply look-through where the regime requires it |
| Contractual control (VIE-type) | No equity, but control through agreements | Review the agreements and economic exposure, not only the registry |
| Stale data | Acquisitions take time to appear in registries and databases | Event-driven monitoring and supplier change-of-control notification |
| Definition mismatch | Different sources define "parent" differently | Store the definition and source with every link |
| Over-trusting "no parent" | Absence of a parent record may mean unknown, not independent | Model "unknown" explicitly, and treat GLEIF reporting exceptions as data |
| Government ownership overlooked | State holding vehicles and funds appear as ordinary shareholders | Maintain a government-ownership flag and public-sector holding lists |
| Personal data misuse | Beneficial owner data is personal data | Minimize collection, restrict access, document the lawful basis |

---

### Governance, Monitoring and Metrics

#### Contractual and Procedural Controls

- **Ownership representations and warranties** in supply agreements, with a duty to notify of change of control or sanctions designation.
- **Flow-down clauses** requiring Tier 1 suppliers to obtain equivalent disclosures from their own key suppliers.
- **Audit and information rights** to request ownership evidence.
- **Onboarding questionnaires** that collect immediate parent, ultimate parent, beneficial owners above thresholds, government ownership and relevant affiliations.
- **Re-verification triggers** for ownership changes, adverse media and list updates.

#### Suggested Monitoring Cadence [Inference]

| Supplier criticality | Example cadence |
| --- | --- |
| Critical or high-risk jurisdiction | Continuous event monitoring, with a formal review at least quarterly |
| Important | Event monitoring and semiannual review |
| Standard | Event monitoring and annual review |

These intervals are illustrative practice rather than a regulatory requirement, and should be set from the organization's risk assessment.

#### Program Metrics

- **Entity resolution rate:** share of spend matched to a verified legal entity.
- **Hierarchy coverage:** share of spend with an identified direct and ultimate parent, and share where tracing is explicitly recorded as unknown.
- **Beneficial ownership coverage:** share of in-scope suppliers with identified natural persons or a documented fallback.
- **Freshness:** median age of ownership data, and time from an ownership change to detection.
- **Conflict rate:** share of edges where independent sources disagree.
- **Concentration:** HHI by ultimate parent, and number of Tier 2 or deeper suppliers sharing a controller with a Tier 1 supplier.

#### Data Protection

Beneficial owner and director data identify natural persons and are personal data under regimes such as the EU General Data Protection Regulation. Keep only what is needed, restrict access, record the lawful basis and retention period, and respect any access limits on registers. Access to public beneficial ownership registers in the EU was narrowed after the November 2022 Court of Justice ruling, so assume access conditions can change.

---

### Practical Checklist

- Model legal entities, sites, brands and groups as distinct object types.
- Store ownership edges with percentage (exact or banded), voting versus equity, control basis, valid time, record time, source and confidence.
- Keep ownership edges separate from supply (purchase) edges and join them for analysis.
- Compute economic interest, majority control and "50 percent or more" propagation as separate, labeled results.
- Treat each regulation's definition of ownership, control and aggregation as its own rule set.
- Record unknowns explicitly and never infer independence from missing data.
- Use authoritative identifiers (LEI, registration number with jurisdiction) as primary matching keys.
- Re-check time-sensitive rules, such as the BIS Affiliates Rule suspension, against primary sources before relying on them.

**Key Points**

- A legal entity hierarchy and an ownership structure answer different questions from a supply tier map. They must be modeled separately and then joined.
- Effective economic interest multiplies along chains and sums across paths. Control and "50 percent or more" tests propagate whole holdings, so the two can give very different answers for the same structure.
- Holdings just below a threshold (such as 24.9% against a 25% indicator) can still carry control, so apply control tests alongside percentage tests.
- GLEIF Level 2 reflects accounting consolidation. Commercial hierarchies and registries use other definitions, so store the definition with each link.
- Regulatory status is time-sensitive. U.S. beneficial ownership reporting is now limited to certain foreign reporting companies, EU due diligence scope has narrowed while retaining a risk-based approach across the chain, and the BIS Affiliates Rule suspension is near its scheduled end date with an announced extension not yet formalized in the sources reviewed.
- Aggregating spend by ultimate parent often reveals concentration that supplier-level views hide.

**Conclusion**

Reliable multitier visibility depends on knowing not just who a buyer contracts with, but who owns and controls each contracting entity and how those entities connect across tiers. A sound approach combines a legal-entity backbone with authoritative identifiers, explicit ownership and control rules, bitemporal data with provenance, and event-driven monitoring. Because definitions and regulatory status vary by regime and change over time, implementations should encode each regime's test separately, document the method behind every derived result, and treat unknowns as first-class data.

**Related Topics**

- Beneficial Ownership Registers and UBO Disclosure
- Supplier Master Data Management and Entity Resolution
- Sub-Tier Supplier Discovery and Bill of Materials Tracing
- Restricted Party Screening and Sanctions Compliance
- Supply Chain Graph Databases and Network Analytics
- Concentration and Single-Point-of-Failure Analysis
- Mandatory Human Rights and Environmental Due Diligence Laws
- Forced Labor Traceability and Import Controls
- Related-Party Transactions, Transfer Pricing and Customs Valuation
- Site-Level Geospatial Mapping and Facility Identifiers
- Continuous Monitoring and Event-Driven Risk Alerting
- Supplier Onboarding, Attestations and Contractual Flow-Down