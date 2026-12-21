## EU Taxonomy and Sustainable Finance Disclosure Regulation


### Overview and Policy Context

The **EU Taxonomy** and the **Sustainable Finance Disclosure Regulation (SFDR)** are two core instruments of the European Union's sustainable finance framework, which grew out of the 2018 Action Plan on Financing Sustainable Growth and the European Green Deal. The framework aims to:

1. Redirect capital flows toward sustainable investment.
2. Manage financial risks arising from climate change and environmental degradation.
3. Foster transparency and long-termism in financial and economic activity.

| Instrument | Role | Who It Mainly Addresses |
| --- | --- | --- |
| EU Taxonomy Regulation (EU) 2020/852 | **Classification:** defines which economic activities count as environmentally sustainable | Companies in CSRD scope, financial market participants, EU and Member States |
| SFDR, Regulation (EU) 2019/2088 | **Disclosure:** standardizes how financial products and firms disclose sustainability risks, impacts, and claims | Asset managers, insurers, pension providers, portfolio managers, financial advisers |
| CSRD, Directive (EU) 2022/2464, with ESRS | **Corporate reporting:** supplies the underlying company data, including Taxonomy KPIs | Large undertakings (scope narrowed by the Omnibus I Directive) |
| Benchmark Regulation amendments, Regulation (EU) 2019/2089 | **Benchmarks:** defines EU Climate Transition and Paris-aligned Benchmarks | Benchmark administrators, index-tracking funds |

In a **Digital Maturity and Sustainability** context, both regimes are data-intensive. Taxonomy alignment depends on activity-level financial tagging and evidence for technical screening criteria. SFDR depends on investee-level indicator data, look-through calculations, and machine-readable templates. Regulatory compliance therefore depends on data architecture, controls, and lineage as much as on legal interpretation.

Architecture of the EU sustainable finance disclosure chain (svg_diagram):

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="100%" role="img" aria-label="EU sustainable finance architecture showing Taxonomy as the classification base, company reporting, SFDR product disclosure, and end investors">
<rect width="760" height="420" fill="#ffffff" stroke="#d1d5db" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">EU Sustainable Finance Disclosure Chain (svg_diagram)</text>
<rect x="230" y="50" width="300" height="44" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="380" y="77" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111827">End investors, clients, supervisors</text>
<line x1="380" y1="140" x2="380" y2="96" stroke="#374151" stroke-width="2" marker-end="url(#arr2)" />
<text x="392" y="123" font-family="Arial, sans-serif" font-size="11" fill="#374151">comparable product disclosures</text>
<rect x="130" y="140" width="500" height="56" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="380" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Financial market participants and advisers</text>
<text x="380" y="183" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">SFDR: entity-level (PAI, policies) and product-level (Art 6, 8, 9) disclosures</text>
<line x1="380" y1="250" x2="380" y2="198" stroke="#374151" stroke-width="2" marker-end="url(#arr2)" />
<text x="392" y="229" font-family="Arial, sans-serif" font-size="11" fill="#374151">investee data, Taxonomy KPIs</text>
<rect x="130" y="250" width="500" height="56" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="380" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Investee companies</text>
<text x="380" y="293" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">CSRD/ESRS reporting plus Taxonomy Art 8 KPIs (turnover, CapEx, OpEx)</text>
<line x1="380" y1="340" x2="380" y2="308" stroke="#374151" stroke-width="2" marker-end="url(#arr2)" />
<rect x="60" y="340" width="640" height="56" rx="8" fill="#fce7f3" stroke="#be185d" />
<text x="380" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">EU Taxonomy classification system (Regulation 2020/852)</text>
<text x="380" y="383" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Six objectives, technical screening criteria, DNSH, minimum safeguards</text>
<path d="M700,368 H735 V168 H632" fill="none" stroke="#374151" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr2)" />
<text transform="rotate(-90 749 268)" x="749" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Taxonomy alignment definitions</text>
</svg>

### Part 1: The EU Taxonomy

#### Purpose and Design Principles

The Taxonomy is a **classification system**, not a rating, a label, or a list of "good" and "bad" companies. It defines in detail when an economic activity may be called *environmentally sustainable* for EU purposes. Its design principles are:

- **Science-based:** Technical screening criteria (TSC) are set by delegated acts, informed by the Platform on Sustainable Finance and technical expert groups.
- **Activity-based:** It classifies activities (identified through NACE codes), not whole companies. A company's alignment is the share of its activities, measured through financial KPIs, that meet the criteria.
- **Binary at activity level:** An activity is either aligned or not. Alignment percentages are only meaningful at company or portfolio level.
- **Technology-neutral and dynamic:** Criteria are reviewed and extended periodically.

#### The Six Environmental Objectives (Article 9)

| Objective | Article for Substantial Contribution |
| --- | --- |
| Climate change mitigation | Art 10 |
| Climate change adaptation | Art 11 |
| Sustainable use and protection of water and marine resources | Art 12 |
| Transition to a circular economy | Art 13 |
| Pollution prevention and control | Art 14 |
| Protection and restoration of biodiversity and ecosystems | Art 15 |

#### The Four Cumulative Conditions (Article 3)

An activity is *Taxonomy-aligned* only if it:

1. Makes a **substantial contribution** to at least one of the six objectives, meeting the relevant TSC.
2. Does **no significant harm (DNSH)** to the other five objectives (Art 17), meeting the DNSH criteria in the delegated acts.
3. Is carried out in compliance with **minimum safeguards** (Art 18).
4. Complies with the **technical screening criteria** established by the Commission.

```mermaid
flowchart TD
    A["Economic activity"] --> B{"Described in a Delegated Act? (Taxonomy-eligible)"}
    B -- "No" --> X["Not eligible: not Taxonomy-aligned"]
    B -- "Yes" --> C{"Substantial contribution TSC met for at least one objective?"}
    C -- "No" --> Y["Eligible but not aligned"]
    C -- "Yes" --> D{"DNSH criteria met for the other five objectives?"}
    D -- "No" --> Y
    D -- "Yes" --> E{"Minimum safeguards met at undertaking level?"}
    E -- "No" --> Y
    E -- "Yes" --> F["Taxonomy-aligned activity"]
    F --> G["Counted in numerator of turnover, CapEx, OpEx KPIs"]
```

#### Activity Types

- **Own-performance activities:** The activity itself meets the criteria (for example, renewable electricity generation).
- **Enabling activities (Art 16):** Activities that allow other activities to make a substantial contribution without causing lock-in (for example, manufacture of wind turbine components).
- **Transitional activities (Art 10(2)):** Activities with no technologically and economically feasible low-carbon alternative that still support the pathway to climate neutrality. Their emissions must be consistent with best-in-class performance, and they must not lock in carbon-intensive assets.

#### Minimum Safeguards (Article 18)

Minimum safeguards are procedures that align the undertaking with the OECD Guidelines for Multinational Enterprises, the UN Guiding Principles on Business and Human Rights, the ILO core labour conventions, and the International Bill of Human Rights. The Platform on Sustainable Finance's 2022 final report on minimum safeguards organizes the assessment around four topics: human rights (including labour rights), bribery and corruption, taxation, and fair competition. It treats both procedural compliance (due diligence processes) and outcome compliance (for example, final convictions) as relevant. This is an *undertaking-level* test and not an activity-level test.

#### Delegated Acts

| Instrument | Content |
| --- | --- |
| Climate Delegated Act, (EU) 2021/2139 | TSC for climate mitigation and adaptation |
| Complementary Climate Delegated Act, (EU) 2022/1214 | Specific nuclear and fossil gas activities, subject to conditions |
| Disclosures Delegated Act, (EU) 2021/2178 | Content, methodology, and templates for Art 8 disclosures by non-financial and financial undertakings |
| Environmental Delegated Act, (EU) 2023/2486 | TSC for the four other objectives |

#### Disclosure Requirements (Article 8 and the Disclosures Delegated Act)

**Non-financial undertakings** disclose three KPIs:

- **Turnover KPI:** the share of net turnover derived from products or services associated with aligned activities.
- **CapEx KPI:** the share of capital expenditure related to assets or processes of aligned activities, to a CapEx plan, or to the purchase of output from aligned activities.
- **OpEx KPI:** the share of a defined set of direct non-capitalised costs (research and development, building renovation measures, short-term leases, maintenance and repair, and other direct expenditure for day-to-day servicing of assets) related to aligned activities.

For each KPI, undertakings report **eligible** and **aligned** shares. The generic alignment ratio is:

$$A_k = \frac{\sum_{i \in \mathcal{A}} x_{i,k}}{\sum_{i} x_{i,k}}, \qquad k \in \{\text{turnover},\ \text{CapEx},\ \text{OpEx}\}$$

where $x_{i,k}$ is the value of KPI $k$ attributable to activity $i$, and $\mathcal{A}$ is the set of aligned activities.

**Financial undertakings** disclose sector-specific KPIs:

- **Credit institutions:** the Green Asset Ratio (GAR) and, with different timing, the Banking Book Taxonomy Alignment Ratio (BTAR), plus fees and commissions and trading book KPIs.
- **Asset managers:** the proportion of aligned assets under management.
- **Insurers and reinsurers:** investment and underwriting KPIs.

$$\text{GAR} = \frac{\text{Taxonomy-aligned covered assets}}{\text{Total covered assets}}$$

Covered assets exclude exposures such as sovereigns, central banks, and the trading book from the denominator under the methodology [details are version-dependent; verify against the current Disclosures Delegated Act].

#### Simplification Under Omnibus I

The Commission adopted a delegated act in July 2025 to simplify Taxonomy reporting, and it became applicable on 1 January 2026. Key points, with sources:

- A 10% materiality threshold applies to both non-financial and financial companies when assessing eligibility and alignment, and materiality is assessed separately for each KPI. [arthurcox](https://www.arthurcox.com/insights/eu-taxonomy-simplification-measures-adopted/)
- For non-financial undertakings, an activity is treated as immaterial where it contributes less than 10% to overall turnover, CapEx, or OpEx. The delegated act applies from 1 January 2026. [europeanoutdoorgroup](https://www.europeanoutdoorgroup.com/members-knowledge-hub/commission-publishes-delegated-act-simplifying-taxonomy-regulation-as-part-of-omnibus-i)
- The reporting-template simplification was described as reducing data points by roughly 70%. [linklaters](https://sustainablefutures.linklaters.com/post/102k2cg/eu-european-commission-sets-out-proposals-to-simplify-taxonomy-delegated-acts)
- A secondary source also reports that the 10% materiality approach extends to the GAR indicator, and cites Delegated Regulation (EU) 2026/73 as the adopting instrument. [Unverified: confirm the instrument number against the Official Journal.] [anthesisgroup](https://www.anthesisgroup.com/es/articulos/la-simplificacion-de-la-taxonomia-ue-implicaciones-practicas/)
- The OpEx KPI includes a separate materiality assessment for which no numeric threshold is set. [ey](https://www.ey.com/content/dam/ey-unified-site/ey-com/en-gl/technical/csrd-technical-resources/documents/ey-gl-omnibus-and-eu-taxonomy-07-2025.pdf)
- Companies may choose to apply the updated rules one year later, from 2026 reporting onwards. [energyadvicehub](https://energyadvicehub.org/eu-simplifies-sustainability-taxonomy-as-part-of-omnibus-i-reforms/)

**Example**

A simplified, illustrative calculator for the turnover and CapEx alignment KPIs, including a cumulative de minimis exclusion. This is a teaching model and not a legal implementation. [Inference] The exact treatment of excluded activities in templates may differ in the legal text.

```python
from dataclasses import dataclass

@dataclass
class Activity:
    name: str
    turnover: float
    capex: float
    eligible: bool
    sc: bool = False          # substantial contribution TSC met
    dnsh: bool = False        # DNSH criteria met
    ms: bool = False          # minimum safeguards met (undertaking level)
    de_minimis_candidate: bool = False

    @property
    def aligned(self) -> bool:
        return self.eligible and self.sc and self.dnsh and self.ms

activities = [
    Activity("Solar PV manufacturing", 300, 120, True, True, True, True),
    Activity("Rail passenger transport", 150, 60, True, True, True, True),
    Activity("Data hosting", 80, 30, True, True, False, True),
    Activity("Renovation consulting", 40, 10, True, True, True, True, de_minimis_candidate=True),
    Activity("Other (not described in delegated acts)", 430, 80, False),
]

def kpi_breakdown(acts, kpi, threshold=0.10):
    total = sum(getattr(a, kpi) for a in acts)
    cands = [a for a in acts if a.de_minimis_candidate and a.eligible]
    cand_share = sum(getattr(a, kpi) for a in cands) / total
    excluded = {a.name for a in cands} if cand_share <= threshold else set()

    pct = lambda v: 100 * v / total
    aligned = sum(getattr(a, kpi) for a in acts if a.name not in excluded and a.aligned)
    elig_not_aligned = sum(getattr(a, kpi) for a in acts
                           if a.name not in excluded and a.eligible and not a.aligned)
    de_min = sum(getattr(a, kpi) for a in acts if a.name in excluded)
    not_elig = sum(getattr(a, kpi) for a in acts if not a.eligible)

    print(f"KPI: {kpi} | aligned {pct(aligned):.1f}% | "
          f"eligible-not-aligned {pct(elig_not_aligned):.1f}% | "
          f"de minimis excluded {pct(de_min):.1f}% | not eligible {pct(not_elig):.1f}%")

kpi_breakdown(activities, "turnover")
kpi_breakdown(activities, "capex")
```

**Output**

```text
KPI: turnover | aligned 45.0% | eligible-not-aligned 8.0% | de minimis excluded 4.0% | not eligible 43.0%
KPI: capex | aligned 60.0% | eligible-not-aligned 10.0% | de minimis excluded 3.3% | not eligible 26.7%
```

**Key Points**

- Alignment is evaluated per activity and per KPI, so the three KPIs can differ widely, as the output shows.
- "Eligible" means *described in the delegated acts*. It does not imply that the criteria are met.
- Evidence matters more than the arithmetic: each aligned euro needs a documented trail covering the NACE mapping, TSC test results, DNSH evidence, and minimum safeguards assessment.

#### Practical Data Requirements for Taxonomy Reporting

| Data Layer | Examples | Typical Control |
| --- | --- | --- |
| Financial mapping | Activity-to-ledger mapping for revenue, CapEx, OpEx; avoidance of double counting | Reconciliation to audited financial statements |
| Technical evidence | Life-cycle emissions, energy performance certificates, water and chemical compliance, climate risk assessments | Evidence repository with versioned documents |
| DNSH assessment | Criteria checklists per objective and per activity | Four-eyes review, documented rationale |
| Minimum safeguards | Human rights due diligence, anti-corruption, tax governance, fair competition policies | Policy and process attestation, incident logs |
| Supplier and investee data | Counterparty alignment data for CapEx and financial KPIs | Data provider validation and fallback hierarchy |

### Part 2: The Sustainable Finance Disclosure Regulation (SFDR)

#### Purpose and Scope

SFDR (Regulation (EU) 2019/2088) applies from **10 March 2021** (Level 1). The Level 2 regulatory technical standards, Delegated Regulation (EU) 2022/1288, applied from **1 January 2023**. Its aims are to reduce information asymmetry between asset managers and end investors, to curb greenwashing, and to make sustainability claims comparable.

**In scope:** financial market participants (FMPs), including AIFMs, UCITS management companies, insurers offering insurance-based investment products, pension product manufacturers, portfolio managers, and investment firms providing portfolio management or advice. Financial advisers are subject to certain disclosures as well.

#### Entity-Level Requirements

| Article | Requirement |
| --- | --- |
| Art 3 | Disclose policies on integrating **sustainability risks** into investment decision-making or advice |
| Art 4 | Disclose whether **principal adverse impacts (PAIs)** of investment decisions on sustainability factors are considered (mandatory for large groups above 500 employees, comply-or-explain for others) |
| Art 5 | Disclose how remuneration policies are consistent with the integration of sustainability risks |

#### Product-Level Classification (Current Regime)

SFDR does not define an official "label." In practice, the articles became **de facto categories**:

| Article | Product Type | Core Requirement |
| --- | --- | --- |
| Art 6 | Products without sustainability claims | Disclose how sustainability risks are integrated, or why they are not relevant |
| Art 8 | Products promoting environmental or social characteristics | Disclose how the characteristics are met, plus a good governance test for investees |
| Art 9 | Products with a **sustainable investment** objective | Disclose the objective, how it is attained, and the proportion of sustainable investments |

**Sustainable investment** (Art 2(17)) is an investment in an economic activity contributing to an environmental or social objective, provided it does not significantly harm any other objective (DNSH) and the investee follows good governance practices. SFDR's definition is *broader and more discretionary* than Taxonomy alignment, and managers set their own methodologies.

#### Disclosure Channels

- **Pre-contractual disclosures** (prospectus, offering documents), using templates in Delegated Regulation 2022/1288 (Annexes II and III).
- **Website disclosures** (Art 10).
- **Periodic reports** (annual report templates, Annexes IV and V).

#### Principal Adverse Impact (PAI) Indicators

The Level 2 framework defines a mandatory set of indicators for investee companies (14 in Table 1), two for sovereigns and supranationals, and two for real assets (real estate). It also provides opt-in environmental and social indicators in Tables 2 and 3. Representative mandatory corporate indicators include:

- Greenhouse gas emissions (Scopes 1, 2, and 3), carbon footprint, and GHG intensity of investee companies
- Exposure to companies active in the fossil fuel sector
- Share of non-renewable energy consumption and production
- Energy consumption intensity per high-impact climate sector
- Activities negatively affecting biodiversity-sensitive areas
- Emissions to water and hazardous waste ratio
- Violations of UN Global Compact principles and OECD Guidelines, and lack of compliance-monitoring processes
- Unadjusted gender pay gap and board gender diversity
- Exposure to controversial weapons

#### Interaction With the Taxonomy

Taxonomy Regulation Articles 5 and 6 require Art 8 and Art 9 products to disclose how and to what extent their investments are in Taxonomy-aligned activities. Art 9 products with an environmental objective use the same templates. Portfolio-level Taxonomy alignment is typically computed as a weighted average:

$$TA_p = \sum_{j=1}^{n} w_j \cdot a_j$$

where $w_j$ is the portfolio weight of holding $j$ and $a_j$ is its Taxonomy alignment on the chosen KPI (for example, turnover or CapEx).

**Example**

A fund holds four investments with the following weights and alignment percentages:

| Holding | Weight $w_j$ | Alignment $a_j$ |
| --- | --- | --- |
| Company A | 0.40 | 50% |
| Company B | 0.30 | 20% |
| Company C | 0.20 | 0% |
| Company D | 0.10 | 80% |

$$TA_p = 0.40(50) + 0.30(20) + 0.20(0) + 0.10(80) = 20 + 6 + 0 + 8$$

**Output**

Portfolio Taxonomy alignment = 34%.

**Key Points**

- Taxonomy alignment and SFDR "sustainable investment" are different measures. A fund can hold substantial "sustainable investments" by its own methodology with low Taxonomy alignment.
- Alignment data coverage matters. Disclosures must indicate whether data is reported, estimated, or equivalent, and how unavailable data is treated [methodology rules vary by regulatory guidance and by version].
- Sovereign exposures are treated differently in the calculation (typically excluded from the alignment denominator in the Taxonomy-related templates) [version-dependent].

#### Fund Names and Greenwashing Controls

ESMA's *Guidelines on funds' names using ESG or sustainability-related terms* introduce a **minimum 80% threshold** of investments aligned with the claimed characteristics or objectives, plus exclusions (for example, Paris-aligned Benchmark exclusions for "sustainable"-type terms). They applied from 21 November 2024 to new funds and from 21 May 2025 to existing funds [verify current application details]. National supervisors and ESMA have also run Common Supervisory Actions on greenwashing risks.

### Part 3: Current Regulatory Status (as of October 2026)

The regime is in flux. The following status summary draws on sources retrieved in October 2026, and details should be verified against official texts before reliance.

#### Omnibus I and CSRD Scope

- Directive (EU) 2026/470 (Omnibus I) was published in the Official Journal on 26 February 2026 and entered into force on 18 March 2026. Member States must transpose it by 19 March 2027, except for CSDDD provisions, which have a later deadline. [linklaters](https://sustainablefutures.linklaters.com/post/102mkjf/eu-omnibus-i-directive-published-in-the-official-journal-of-the-eu)
- EU undertakings are within CSRD scope only if they exceed 1,000 employees and €450 million net turnover. Listed SMEs are now fully excluded rather than deferred. [fieldfisher](https://www.fieldfisher.com/en-be/locations/belgium/insights/changes-to-sustainability-reporting-csrd-and-due-d)
- The Taxonomy Regulation follows the same scope as CSRD, so the narrowed CSRD thresholds also determine which companies must report under Taxonomy Article 8. [europeanoutdoorgroup](https://www.europeanoutdoorgroup.com/members-knowledge-hub/commission-publishes-delegated-act-simplifying-taxonomy-regulation-as-part-of-omnibus-i)
- The Commission must revise the ESRS by 18 September 2026. [Unverified: check the current status of the revised ESRS.] [compliancesolutions](https://www.compliancesolutions.com/en/?p=24123)

#### SFDR 2.0

- The Commission published its SFDR 2.0 proposal on 20 November 2025. It replaces the Art 8 and Art 9 classification with product categories that have eligibility criteria, and it restricts sustainability-related terms in names and marketing to products that qualify. [globalcompliancenews](https://www.globalcompliancenews.com/2026/01/02/european-union-sfdr-2-0-simplified-disclosures-new-categories-and-stricter-marketing-rules/)
- The three categories are Transition (new Article 7), ESG Basics (Article 8), and Sustainable (Article 9), each with a 70% threshold. The definition of "sustainable investment" is removed, and PAI disclosure becomes a qualifying condition for the Sustainable and Transition categories, with at least three mandatory indicators. [onestopesg](https://onestopesg.com/esg-resources/sfdr-2-product-categories)
- The proposal deletes the Art 2(17) definition of sustainable investment, along with the existing DNSH and good-governance concepts tied to it. [societegenerale](https://www.securities-services.societegenerale.com/fileadmin/user_upload/sgss_regulatory_review/Fiches_Market_initiatives/2026/Fiches_Focus_TKM_6_26/FICHE_FOCUS_CLIENT_SFDR_2026.pdf)
- A Taxonomy safe harbour was proposed: products with at least 15% of assets in Taxonomy-aligned activities would be deemed to meet the 70% positive contribution threshold. A Parliament draft report of May 2026 proposed raising this to 20%. [globalcompliancenews](https://www.globalcompliancenews.com/2026/01/02/european-union-sfdr-2-0-simplified-disclosures-new-categories-and-stricter-marketing-rules/)[jdsupra](https://www.jdsupra.com/legalnews/eu-sfdr-2-0-parliament-draft-published-1116413/)
- The Council agreed its negotiating mandate on 24 June 2026. One industry source expected trilogues from September 2026, with a political agreement possible around November or December 2026. [proskauer](https://www.proskauer.com/insights/get-pdf/30062)[societegenerale](https://www.securities-services.societegenerale.com/fileadmin/user_upload/sgss_regulatory_review/Fiches_Market_initiatives/2026/Fiches_Focus_TKM_6_26/FICHE_FOCUS_CLIENT_SFDR_2026.pdf)
- One law-firm commentary expects SFDR 2.0 not to take effect before 2028. [Inference: timing depends on trilogue outcomes, adoption, and transition periods.] [jdsupra](https://www.jdsupra.com/legalnews/eu-sfdr-2-0-parliament-draft-published-1116413/)

**Simplified SFDR 2.0 category logic (proposal-based, subject to change in negotiations):**

```mermaid
flowchart TD
    A["Financial product making sustainability claims"] --> B{"At least 70 percent of investments in positive contribution to sustainability?"}
    B -- "Yes" --> S["Sustainable category (Article 9)"]
    B -- "No" --> C{"At least 70 percent in investments meeting a clear transition objective?"}
    C -- "Yes" --> T["Transition category (Article 7)"]
    C -- "No" --> D{"At least 70 percent integrating sustainability factors and meeting exclusions?"}
    D -- "Yes" --> E["ESG Basics category (Article 8)"]
    D -- "No" --> N["No category: sustainability terms restricted in name and marketing"]
    S --> P["PAI disclosure and category exclusions apply"]
    T --> P
    E --> Q["Basic exclusions apply"]
```

### Comparison of the Two Regimes

| Dimension | EU Taxonomy | SFDR |
| --- | --- | --- |
| Legal nature | Classification system plus corporate and financial disclosures | Disclosure regulation for financial products and firms |
| Unit of analysis | Economic activity | Financial product and financial firm |
| Environmental scope | Six environmental objectives (social taxonomy not adopted) | Environmental and social factors (and governance) |
| Prescriptiveness | Quantitative TSC and DNSH criteria | Principles-based definitions, standardized templates |
| Output metric | Aligned share of turnover, CapEx, OpEx; GAR | PAI indicators, share of sustainable investments, Taxonomy alignment of products |
| Key weakness | Complexity, data availability, binary pass or fail | Definitional ambiguity, de facto labelling, data gaps |
| Current direction | Simplification with a 10% materiality threshold | Replacement of Art 8 and 9 with product categories |

### Implementation Roadmap

1. **Scope and applicability:** Determine whether the entity is in the narrowed CSRD scope (and thus Taxonomy Article 8) and which SFDR roles apply (manufacturer, adviser, or both).
2. **Activity inventory (corporates):** Map revenue, CapEx, and OpEx to NACE-coded activities and delegated-act descriptions. Document the logic.
3. **Criteria testing:** Run TSC, DNSH, and minimum safeguards assessments with evidence capture and legal review.
4. **Financial KPI integration:** Reconcile Taxonomy KPIs to the audited financial statements, and apply the 10% materiality threshold consistently per KPI.
5. **Data sourcing (financials):** Use investee-reported data first, then vetted vendor data. Maintain a documented estimation hierarchy and tag data quality (reported, estimated, equivalent).
6. **Product classification:** Map every product to current Art 6, 8, or 9, then to the prospective SFDR 2.0 categories. Check fund-name compliance against ESMA guidelines.
7. **Templates and tagging:** Automate pre-contractual, website, and periodic disclosures. Use standardized data exchange (for example, the FinDatEx European ESG Template, EET) and machine-readable digital tagging where required (ESEF/XBRL for CSRD reports) [verify current taxonomy versions].
8. **Controls and assurance:** Apply financial-grade controls to sustainability data, with change management, lineage, access control, and internal or external assurance.
9. **Governance:** Assign board and committee oversight, clear owners per KPI, and escalation for restatements.
10. **Horizon scanning:** Monitor trilogue outcomes, ESRS revisions, delegated act amendments, and supervisory guidance.

### Common Pitfalls and Limitations

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Confusing eligibility with alignment | Reporting eligible share as if it were aligned | Separate KPIs and clear labelling |
| Weak DNSH evidence | Assertions without documents | Evidence repository and sample-based review |
| Double counting | An activity counted in multiple objectives or KPIs | Allocation rules and reconciliation |
| Treating SFDR articles as quality labels | Art 8 or Art 9 are disclosure categories, not endorsements | Clear marketing review and disclosure of methodology |
| Inconsistent "sustainable investment" methodology | Unclear thresholds and DNSH tests | Documented, board-approved methodology (until SFDR 2.0 replaces it) |
| Data gaps | Missing investee data and extrapolated estimates | Transparent estimation, vendor challenge, engagement |
| Regulatory drift | Rapid changes to scope, templates, and criteria | Regulatory change register and impact assessment |
| Greenwashing exposure | Claims that outrun evidence | Claims governance, supervisory guidance alignment |

**Note:** The legal interpretation of Taxonomy criteria and SFDR requirements is jurisdiction- and version-dependent. This material is educational and is not legal advice. Behavior of national supervisors and market practice may vary.

### Key Indicators for Monitoring

| Category | Indicators |
| --- | --- |
| Taxonomy (corporate) | Aligned and eligible turnover, CapEx, OpEx; share of activities with complete evidence |
| Taxonomy (financial) | GAR or BTAR, AUM alignment, share of estimated versus reported data |
| SFDR (product) | Share of Taxonomy-aligned investments, share of sustainable investments, PAI coverage rate |
| SFDR (entity) | PAI statement completeness, engagement coverage |
| Data quality | Reported-data coverage, vendor discrepancy rate, restatement count |
| Governance | Time to produce disclosures, control test pass rate, audit findings |

### Conclusion

The EU Taxonomy establishes *what counts* as environmentally sustainable, and SFDR governs *how financial products and firms disclose* their sustainability characteristics and impacts. Together they form a chain: company-level activity data flows into Taxonomy KPIs, those KPIs feed investor-level calculations, and standardized product disclosures present the outcome to end investors. The regime is moving toward simplification: a 10% materiality threshold in Taxonomy reporting, a narrowed CSRD scope, and a proposed SFDR 2.0 that replaces disclosure-based articles with product categories and minimum criteria. Organizations that build auditable activity-level data, controlled calculation logic, and flexible product-classification mapping can adapt to those changes with limited rework.

### Related Topics

- CSRD and European Sustainability Reporting Standards (ESRS) Structure and Revision
- Double Materiality Assessment
- Corporate Sustainability Due Diligence Directive (CSDDD)
- EU Climate Benchmarks (Climate Transition and Paris-aligned)
- ESMA Fund Naming Guidelines and Greenwashing Supervision
- Green Asset Ratio and Banking Book Taxonomy Alignment Ratio
- EU Green Bond Standard
- ISSB Standards (IFRS S1 and S2) Interoperability With ESRS
- ESG Data Architecture, Lineage, and Digital Tagging (ESEF/XBRL)
- Social Taxonomy and Extended Taxonomy Proposals