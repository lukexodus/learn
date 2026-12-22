## Sustainability Reporting Landscape and Frameworks


### Purpose and Scope

Sustainability reporting is the disclosure of an entity's environmental, social and governance (ESG) risks, opportunities and impacts, together with the metrics, targets and governance used to manage them. For financial and forensic accountants, this information is now decision-useful to investors, subject to assurance, tied to financial statement judgments, and increasingly litigated. Misstatements in it are treated as disclosure fraud, regulatory breach or misleading marketing.

Regulatory status below reflects sources reviewed on 7 November 2026. Rules in this area change frequently and behavior varies by jurisdiction and transposition, so verify live status with the primary regulator before relying on any date or threshold.

### Core Concepts

**Key Points**

- **Financial materiality (outside-in):** sustainability matters that could reasonably affect the entity's cash flows, access to finance or cost of capital. It is the investor-focused lens used by the ISSB.
- **Impact materiality (inside-out):** the entity's actual or potential effects on people and the environment. It is the stakeholder-focused lens of GRI.
- **Double materiality:** a topic is reportable if it is material under either lens. It is used by the European Sustainability Reporting Standards (ESRS).
- **Reporting boundary:** which entities and which part of the value chain (upstream and downstream) are covered. Boundary choices are a primary manipulation point.
- **Connectivity:** sustainability information must be consistent with, and published alongside, the financial statements, using the same reporting entity and period.
- **Assurance level:** limited assurance (negative-form conclusion) versus reasonable assurance (positive-form conclusion, comparable to an audit opinion).

Greenhouse gas (GHG) quantities are expressed in carbon dioxide equivalent using Global Warming Potentials (GWP):

$$CO_2e = \sum_{g} m_g \times GWP_g$$

where $m_g$ is the mass of gas $g$ emitted and $GWP_g$ is its warming potential relative to $CO_2$ over a specified horizon (typically 100 years).

The GHG Protocol Corporate Standard classifies emissions into three scopes:

| Scope | Definition | Typical sources |
| --- | --- | --- |
| Scope 1 | Direct emissions from owned or controlled sources | Boilers, fleet fuel, process emissions, refrigerant leakage |
| Scope 2 | Indirect emissions from purchased electricity, steam, heat or cooling | Grid electricity |
| Scope 3 | All other indirect value-chain emissions (15 categories) | Purchased goods, business travel, use of sold products, investments (Category 15) |

Scope 2 is reported using two methods: **location-based** (average grid emission factor) and **market-based** (contractual instruments such as renewable energy certificates and the supplier-specific or residual-mix factor).

### Structure of the Landscape

The landscape has five interacting layers. Voluntary frameworks and standard setters supply content; measurement protocols supply the quantification rules; jurisdictions convert content into law; assurance and ethics standards provide credibility; and enforcement closes the loop.

```mermaid
flowchart TD
    A[Standard Setters and Frameworks<br/>ISSB, GRI, EFRAG, SASB, TNFD, CDP] --> B[Measurement Protocols<br/>GHG Protocol, PCAF, SBTi, ISO 14064]
    A --> C[Jurisdictional Regimes<br/>EU CSRD/ESRS, UK SRS, Australia AASB S2, US state laws]
    B --> C
    C --> D[Assurance and Ethics<br/>ISSA 5000, ISAE 3000/3410, IESBA, ISO 14064-3]
    D --> E[Users<br/>Investors, lenders, regulators, NGOs]
    C --> F[Enforcement and Litigation<br/>Securities regulators, consumer authorities, courts]
    F --> G[Forensic Accounting Engagements<br/>Investigation, damages, expert testimony]
    E --> F
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 310" width="640" height="310" role="img" font-family="sans-serif">
<title>Double Materiality Lens (svg_diagram)</title>
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold">Double Materiality Lens (svg_diagram)</text>
<circle cx="245" cy="170" r="105" fill="#2e7d32" fill-opacity="0.28" stroke="#2e7d32" stroke-width="2" />
<circle cx="395" cy="170" r="105" fill="#1565c0" fill-opacity="0.28" stroke="#1565c0" stroke-width="2" />
<text x="185" y="160" text-anchor="middle" font-size="13" font-weight="bold">Impact materiality</text>
<text x="185" y="180" text-anchor="middle" font-size="11">Inside-out: entity's effect</text>
<text x="185" y="196" text-anchor="middle" font-size="11">on people and planet</text>
<text x="185" y="216" text-anchor="middle" font-size="11">(GRI focus)</text>
<text x="455" y="160" text-anchor="middle" font-size="13" font-weight="bold">Financial materiality</text>
<text x="455" y="180" text-anchor="middle" font-size="11">Outside-in: effect on</text>
<text x="455" y="196" text-anchor="middle" font-size="11">cash flows and enterprise value</text>
<text x="455" y="216" text-anchor="middle" font-size="11">(ISSB focus)</text>
<text x="320" y="165" text-anchor="middle" font-size="12" font-weight="bold">Double</text>
<text x="320" y="181" text-anchor="middle" font-size="12" font-weight="bold">materiality</text>
<text x="320" y="199" text-anchor="middle" font-size="10">(ESRS: either lens</text>
<text x="320" y="212" text-anchor="middle" font-size="10">triggers disclosure)</text>
</svg>

### Major Frameworks and Standard Setters

| Body / Framework | Primary audience | Materiality lens | Status and role |
| --- | --- | --- | --- |
| **ISSB** (IFRS S1, IFRS S2) | Investors and capital providers | Financial (enterprise value) | Global baseline; issued June 2023; adopted or referenced by a growing number of jurisdictions |
| **ESRS** (EFRAG, European Commission) | Investors and wider stakeholders | Double | Legally mandated under the EU CSRD |
| **GRI Standards** | Broad stakeholders | Impact | Longest-running voluntary framework; modular (Universal, Sector, Topic Standards) |
| **SASB Standards** | Investors | Financial | 77 industry standards; now maintained by the ISSB and embedded in IFRS S2 industry-based metrics |
| **TCFD** | Investors, lenders, insurers | Financial | Four-pillar climate framework; disbanded in 2023 with monitoring transferred to the ISSB; its structure lives on in IFRS S2 |
| **Integrated Reporting Framework** | Providers of financial capital | Financial (value creation) | Consolidated into the IFRS Foundation in 2022 |
| **TNFD** | Investors | Financial plus impact (LEAP approach) | Nature-related risk framework published 2023 |
| **CDP** | Investors, customers | Disclosure-scoring platform | Questionnaire-based environmental disclosure |
| **GHG Protocol** | Preparers | Not applicable (measurement) | De facto accounting standard for GHG inventories |
| **PCAF** | Financial institutions | Not applicable (measurement) | Methodology for financed emissions |
| **SBTi** | Companies | Not applicable (target validation) | Validates science-based reduction targets |

#### ISSB Standards

IFRS S1 (General Requirements for Disclosure of Sustainability-related Financial Information) requires disclosure of all sustainability-related risks and opportunities that could reasonably be expected to affect prospects. It is organized around four content pillars inherited from the TCFD:

1. **Governance:** oversight and management roles.
2. **Strategy:** risks, opportunities, business model effects, financial position effects, resilience.
3. **Risk management:** processes to identify, assess, prioritize and monitor.
4. **Metrics and targets:** performance measures and progress.

IFRS S2 (Climate-related Disclosures) applies the same pillars to climate. It requires disclosure of physical and transition risks, climate scenario analysis, transition plans, internal carbon prices, capital deployment, and absolute Scope 1, 2 and 3 emissions. It also requires industry-based metrics derived from SASB. Entities may use transitional reliefs, for example for Scope 3 in the first year.

A set of amendments to IFRS S2 issued in December 2025 takes effect on 1 January 2027. [Unverified: confirm the amendment contents and early-application rules against the IFRS Foundation text, since the sources reviewed describe the effective date but not the detailed changes.] [sustainabilityreportingstandards](https://sustainabilityreportingstandards.com/issb-ifrs-s1-s2)

#### ESRS

The ESRS are organized into two cross-cutting standards (ESRS 1 General Requirements and ESRS 2 General Disclosures), five environmental standards (E1 to E5), four social standards (S1 to S4) and one governance standard (G1). The revised ESRS retain the same topic structure, and the Commission no longer has a mandate to adopt sector-specific ESRS, though it may issue guidance. Under ESRS, materiality assessment drives which datapoints are reported, so documentation of the assessment is itself an audit and forensic evidence item. [ekobon](https://www.ekobon.com/blog-csrd-esrs-after-omnibus.html)

#### GRI Standards

GRI uses three layers: Universal Standards (GRI 1 Foundation, GRI 2 General Disclosures, GRI 3 Material Topics), Sector Standards, and Topic Standards (for example GRI 305 Emissions). Entities report "in accordance with" GRI or, with fewer requirements, "with reference to" GRI. GRI is impact-oriented, which makes it complementary to the ISSB's investor focus rather than a substitute.

#### GHG Protocol

The GHG Protocol is the quantification backbone referenced by ISSB, ESRS, GRI and the California laws. It is being revised. A 60-day public consultation on Scope 2 changes ran from 20 October 2025 to 19 December 2025, and the deadline was later extended to 31 January 2026. A feedback summary was published on 29 July 2026, and final publication of the new standard was expected in 2027. [Inference: until the revised standard is final, preparers should document which Scope 2 guidance version they applied, because market-based claims may be restricted under future rules.] [ghg protocol public consultations now open scope 2 and electricity sector consequential +3](https://ghgprotocol.org/blog/ghg-protocol-public-consultations-now-open-scope-2-and-electricity-sector-consequential)

### Comparison of ISSB, ESRS and GRI

| Dimension | ISSB (IFRS S1/S2) | ESRS | GRI |
| --- | --- | --- | --- |
| Materiality | Financial | Double | Impact |
| Legal force | Only where a jurisdiction adopts | Mandatory for in-scope EU entities | Voluntary (often referenced by law) |
| Topics | All sustainability matters (S1); climate (S2) | 10 topical standards | Many topic standards |
| Location of disclosure | General-purpose financial reports | Dedicated section of the management report | Standalone report or integrated |
| Climate structure | TCFD four pillars | Aligned to TCFD, with additional detail | GRI 305 and GRI 302 |
| Assurance expectation | Set by jurisdiction | Limited assurance baseline | Optional |
| Interoperability | Cooperation with GRI and EFRAG | Interoperability work with ISSB | Interoperability work with both |

### Regulatory Regimes

#### European Union

The EU framework consists of the Corporate Sustainability Reporting Directive (CSRD), the ESRS, the EU Taxonomy Regulation, the Sustainable Finance Disclosure Regulation (SFDR), and the Corporate Sustainability Due Diligence Directive (CSDDD). The Omnibus I simplification package substantially narrowed CSRD scope and content.

- **Scope:** Omnibus I Directive (EU) 2026/470 was published in the Official Journal on 26 February 2026, entered into force in March 2026, and requires Member States to transpose the CSRD changes by 19 March 2027. Mandatory CSRD reporting broadly applies to companies with at least 1,000 employees and \€450 million in turnover. Sources report this change removing roughly 80 percent of the companies originally in scope. [ekobon](https://www.ekobon.com/blog-csrd-esrs-after-omnibus.html)[esrsxbrl](https://esrsxbrl.com/csrd-omnibus-explained)
- **Standards:** The revised ESRS (Delegated Regulation (EU) 2026/1563) were adopted on 3 July 2026 and published in the Official Journal on 21 September 2026. They apply to financial years beginning on or after 1 January 2027. Mandatory datapoints are cut by roughly 61 percent compared with the original 2023 standards. [CSRD Omnibus: What the new EU rules mean for companies +2](https://csr-tools.com/en/blog-en/csrd-omnibus-what-the-eu-proposal-means-for-companies/)
- **Voluntary standard:** A voluntary standard built on the VSME can be adopted by undertakings below the new threshold. [corefiling](https://www.corefiling.com/2026/09/22/csrd-omnibus-simplification-project/)
- **Value-chain protection:** A cap restricts in-scope companies from demanding sustainability data beyond the simplified voluntary standard from smaller counterparties. [finspera21](https://finspera21.com/insights/csrd-esrs-omnibus.html)
- **CSDDD:** The CSDDD threshold moved to companies with more than 5,000 employees and more than \€1.5 billion in turnover. [mofo](https://www.mofo.com/resources/insights/251222-eu-sustainability-omnibus-i-detailed-omnibus)

Third-country (non-EU) group thresholds are reported inconsistently across secondary sources. [Unverified: confirm the EU-turnover test and first reporting year against the final Directive text.] Assurance under CSRD is limited assurance at baseline; the earlier plan to move to reasonable assurance was removed. [Unverified: confirm against transposed national law, as Member State implementation varies.]

#### ISSB-Based Jurisdictions

Adoption pathways differ: some jurisdictions adopt the ISSB standards as issued, some issue local equivalents, and some only reference them. Counts depend on definitions. The IFRS Foundation stated on 18 June 2026 that over 40 jurisdictions had decided to use or were taking steps to introduce ISSB Standards. A September 2026 statement cited more than 45 jurisdictions adopting or taking steps, with finalised profiles for 22. The distinction between "decided to use" and "requirements in force" matters when comparing statistics. [sustainabilityreportingstandards](https://sustainabilityreportingstandards.co.uk/issb)[sustainabilityreportingstandards](https://sustainabilityreportingstandards.com/issb-ifrs-s1-s2)

In Australia, climate reporting is mandatory and phased: Group 1 from periods beginning 1 January 2025, Group 2 from 1 July 2026 and Group 3 from 1 July 2027, using AASB S2. The UK published UK SRS S1 and S2 on 25 February 2026, with listed-company application subject to FCA rules. [Unverified: one source reports final FCA rules in late September 2026 applying to periods from 1 January 2027; confirm with the FCA before relying on dates or reliefs.] Brazil's mandatory start for listed companies was reported as revised in 2026. [Unverified: confirm current CVM status.] Singapore, Hong Kong, Japan and Malaysia each apply ISSB-based requirements with different phase-ins. The Philippines appears on the IFRS Foundation's list of jurisdictions that have adopted or announced use of ISSB Standards. [ISSB Standards: Full List, Adoption and 2026 Updates +2](https://continuuiti.com/blog/issb-standards/)

#### United States

- **SEC climate rule:** The SEC proposed on 29 May 2026 to rescind in full the climate disclosure rules it adopted in March 2024. The 2024 rule never became effective, and the SEC stopped defending it in litigation in March 2025. Rescission was a proposal with an open comment period as of mid-2026. [Unverified: check SEC.gov for whether a final rescission has since been adopted.] Existing antifraud rules and the general materiality principle still apply to any sustainability statements in SEC filings. [streetinsider](https://www.streetinsider.com/ACCESS+Newswire/SEC+Proposes+Rescinding+Climate+Disclosure+Rules/26639167.html)[greencalculus](https://greencalculus.com/methodology/sec-climate-disclosure-rule-methodology/)
- **California SB 253 (Climate Corporate Data Accountability Act):** Applies to U.S.-formed entities with more than $1 billion in annual revenue that do business in California; SB 261 uses a $500 million threshold. On 24 June 2026, CARB deferred the first Scope 1 and Scope 2 reporting deadline from 10 August 2026 to 10 November 2026. [Unverified: confirm that the revised regulation was finally approved, since an earlier source treated the November date as a proposal.] Scope 3 reporting is scheduled to begin in 2027 under the statute, and assurance requirements phase up from limited to reasonable assurance. [millernash](https://www.millernash.com/industry-news/more-time-now-more-work-later-carbs-latest-sb-253-proposals)[advancedbiofuelsusa](https://advancedbiofuelsusa.info/sb-253-update-carb-delays-reporting-deadline-to-november-2026-and-proposes-to-clarify-requirements)
- **California SB 261 (Climate-Related Financial Risk Act):** On 18 November 2025 the Ninth Circuit stayed enforcement of SB 261 against the plaintiff trade associations and their members pending appeal. Treat enforceability as litigation-dependent. [conventuslaw](https://conventuslaw.com/report/us-carb-delays-enforcement-of-californias-climate-related-financial-risk-report-law-sb-261-and-issues-new-guidance-on-climate-disclosure-requirements-in-sb-261-and-sb-253/)

#### Regime Comparison

| Regime | Primary topic | Materiality | Assurance | Status (as reviewed) |
| --- | --- | --- | --- | --- |
| EU CSRD/ESRS | Full ESG | Double | Limited (baseline) | Revised ESRS apply from FY2027 |
| ISSB-based (various) | Climate and general | Financial | Varies by jurisdiction | Phased adoption in 40+ jurisdictions |
| SEC (2024 rule) | Climate | Financial | Phased (as adopted) | Stayed; rescission proposed |
| California SB 253 | GHG emissions | Not applicable | Limited, later reasonable | First deadline 10 Nov 2026 (verify) |
| California SB 261 | Climate financial risk | Not applicable | None specified | Enforcement stayed in part |

### Assurance and Ethics Standards

| Standard | Issuer | Use |
| --- | --- | --- |
| ISSA 5000 | IAASB | Standalone sustainability assurance standard for any assurance practitioner; effective for periods beginning on or after 15 December 2026 |
| ISAE 3000 (Revised) | IAASB | General assurance engagements other than audits of historical financial information |
| ISAE 3410 | IAASB | Assurance on GHG statements |
| ISO 14064-3 | ISO | Verification and validation of GHG statements |
| AA1000AS | AccountAbility | Stakeholder-inclusivity-oriented assurance |
| IESBA sustainability assurance provisions | IESBA | Ethics and independence for sustainability assurance practitioners |

Assurance readiness depends on **internal control over sustainability reporting (ICSR)**, which parallels internal control over financial reporting: data owners, system-of-record identification, reconciliation controls, change management for emission factors, and management review controls.

### Connectivity with Financial Statements

Sustainability information must be coherent with the financial statements. Climate and other sustainability assumptions feed directly into accounting estimates.

| Financial reporting area | Sustainability linkage |
| --- | --- |
| IAS 36 Impairment | Cash flow forecasts and discount rates reflecting transition risk, carbon pricing, demand shifts |
| IAS 16 / IAS 38 | Useful lives and residual values of carbon-intensive assets; accounting for emission allowances and certificates |
| IAS 37 Provisions | Decommissioning, restoration and onerous contract provisions; legal obligations from climate commitments |
| IFRS 9 Expected credit loss | Climate-adjusted probability of default and loss given default for exposed sectors |
| IFRS 13 Fair value | Climate-related inputs to valuation |
| IAS 1 / IFRS 18 | Disclosure of significant judgments and estimation uncertainty |
| Going concern | Climate-related uncertainties in the viability assessment |

For financial institutions, **financed emissions** are measured by attributing a share of each borrower's or investee's emissions:

$$FE = \sum_{i} AF_i \times E_i, \qquad AF_i = \frac{O_i}{EVIC_i}$$

where $O_i$ is the outstanding amount to counterparty $i$, $EVIC_i$ is its enterprise value including cash, $AF_i$ is the attribution factor, and $E_i$ is its emissions. The attribution denominator changes by asset class under PCAF, which makes the choice of denominator an assessable judgment.

### Worked Example: Dual Scope 2 Reporting and Intensity Metrics

**Example**

A manufacturer reports the following for the year. All emission factors are illustrative placeholders, not published values; real engagements use the factor sets and years specified by the applicable standard.

| Input | Quantity | Factor |
| --- | --- | --- |
| Diesel (fleet and generators) | 120,000 litres | 2.68 kg $CO_2e$ per litre |
| Natural gas (boilers) | 400,000 m³ | 1.93 kg $CO_2e$ per m³ |
| Purchased electricity | 8,000 MWh | Grid average 0.45 t $CO_2e$ per MWh |
| Contractual instruments | 5,000 MWh covered by certificates | Residual mix 0.55 t $CO_2e$ per MWh for uncovered quantity |
| Revenue | $250 million | — |

```python
diesel_t = 120_000 * 2.68 / 1000          # tonnes CO2e
gas_t = 400_000 * 1.93 / 1000
scope1 = diesel_t + gas_t

mwh_total = 8_000
scope2_location = mwh_total * 0.45

mwh_covered = 5_000
scope2_market = (mwh_total - mwh_covered) * 0.55

revenue_musd = 250
for label, s2 in [("Location-based", scope2_location), ("Market-based", scope2_market)]:
    total = scope1 + s2
    print(f"{label}: Scope 1 = {scope1:,.1f} t, Scope 2 = {s2:,.1f} t, "
          f"Total = {total:,.1f} t, Intensity = {total / revenue_musd:.2f} t/\$M")

loc_total = scope1 + scope2_location
mkt_total = scope1 + scope2_market
print(f"Market-based reduction vs location-based: {(loc_total - mkt_total) / loc_total:.1%}")
```

**Output**

```plaintext
Location-based: Scope 1 = 1,093.6 t, Scope 2 = 3,600.0 t, Total = 4,693.6 t, Intensity = 18.77 t/$M
Market-based: Scope 1 = 1,093.6 t, Scope 2 = 1,650.0 t, Total = 2,743.6 t, Intensity = 10.97 t/$M
Market-based reduction vs location-based: 41.5%
```

The two methods differ by 41.5 percent purely because of contractual instruments. A forensic or assurance reviewer would test whether the 5,000 MWh of certificates are valid, were retired on the entity's behalf, cover the correct period and market, and are not double-counted by another party. Both numbers must be disclosed, and presenting only the lower figure is a common source of misleading claims.

### Forensic Accounting Perspective

#### Typology of Sustainability Reporting Misstatement

| Type | Description | Illustration |
| --- | --- | --- |
| **Greenwashing** | Overstating or misrepresenting environmental credentials | Marketing a fund as ESG-integrated without applying stated screens |
| **Data fabrication or manipulation** | Altering source data or emission factors | Understating fuel consumption relative to purchase ledgers |
| **Boundary manipulation** | Excluding entities, sites or Scope 3 categories without disclosure | Divesting or deconsolidating high-emission subsidiaries from the inventory only |
| **Baseline and target manipulation** | Choosing favorable base years or restating selectively | Resetting the base year after emissions rise |
| **Offset and instrument misuse** | Netting low-quality offsets against emissions; double-counting certificates | Claiming "net zero" operations on the basis of unretired credits |
| **Metric selection bias** | Reporting only improving metrics or favorable denominators | Reporting intensity per revenue when absolute emissions rose |
| **Defeat devices and process circumvention** | Falsifying regulatory emissions performance | Software designed to pass emissions tests, as in the diesel emissions scandal involving Volkswagen |

#### Fraud Triangle Applied

- **Pressure:** executive compensation linked to ESG metrics, sustainability-linked loan covenants and margin ratchets, investor mandates, regulatory deadlines.
- **Opportunity:** immature controls, estimates and proxies (especially Scope 3), reliance on suppliers' unaudited data, limited segregation between data owners and reporters.
- **Rationalization:** a belief that estimates are inherently imprecise, that peers do the same, or that the data are "non-financial" and therefore low risk.

#### Analytical Red Flags and Tests

| Red flag | Test |
| --- | --- |
| Reported energy use inconsistent with financial costs | Reconcile utility and fuel expense in the general ledger to reported consumption; recompute implied price per unit |
| Emissions fall while production volume rises | Compare emissions to production, headcount and revenue trends; investigate divergence |
| Round or overly smooth data series | Digit analysis (for example Benford-type screens on source-level data), variance analysis by site and month |
| Sudden boundary or methodology change | Compare successive boundary statements and restatement notes; reconcile to the consolidation perimeter in the financial statements |
| Large unexplained Scope 2 market-to-location gap | Inspect certificate registries, retirement records, contracts and period matching |
| Scope 3 categories omitted | Compare against the category screening required by the GHG Protocol; test the rationale for exclusion |
| Incentive plan tied to a metric that changed definition | Compare compensation metric definitions to published definitions each year |
| Targets without a funded transition plan | Compare capital expenditure plans in the financial statements to stated decarbonization pathways |

#### Enforcement and Legal Exposure

Enforcement actions illustrate that sustainability statements are treated like other investor communications:

- U.S. federal antifraud and materiality principles continue to apply even though the SEC's 2024 climate rule never took effect. [streetinsider](https://www.streetinsider.com/ACCESS+Newswire/SEC+Proposes+Rescinding+Climate+Disclosure+Rules/26639167.html)
- The SEC settled with Vale S.A. in 2022 (approximately $55.9 million) over misleading sustainability disclosures about dam safety, and with DWS in 2023 (approximately $19 million) over statements about ESG integration in asset management.
- In the United Kingdom, the FCA's anti-greenwashing rule and the CMA's Green Claims Code govern sustainability claims about financial products and consumer goods respectively. Australian regulators have also brought greenwashing actions against fund managers.

Amounts and case details above are from general knowledge rather than from the sources reviewed for this document. [Unverified: confirm figures against the primary enforcement releases before citing them in work product.]

#### Evidence and Methodology for Investigations

1. **Preserve and map data lineage:** trace each reported metric to the system of record, collection template, calculation workbook, emission factor source and approval trail.
2. **Obtain independent corroboration:** utility invoices, fuel purchase records, meter data, supplier certificates, registry extracts, third-party verification reports.
3. **Reperform calculations:** rebuild the inventory with documented factors; quantify the difference and classify it as error, estimate or intentional bias.
4. **Assess knowledge and intent:** emails, board minutes, internal audit reports and sustainability committee papers showing who knew what and when.
5. **Quantify consequences:** effect on valuation, covenant ratios (sustainability-linked loans), incentive pay, and investor losses for damages analysis.

### Implementation Roadmap

1. **Determine applicability:** which regimes apply by entity, group and jurisdiction, and from which period.
2. **Perform the materiality assessment:** select the lens (financial, impact or double), document stakeholder input, thresholds and conclusions.
3. **Define the reporting boundary:** align with the financial statement consolidation perimeter, then specify the value-chain scope.
4. **Gap-assess against standards:** map required disclosures to existing data, owners and systems.
5. **Build controls (ICSR):** documented procedures, reconciliations, review controls, access and change management.
6. **Prepare the report:** place disclosures with the financial statements where required, ensuring consistent assumptions and period.
7. **Obtain assurance:** engage a practitioner under ISSA 5000 or ISAE 3000/3410; run a readiness review first.
8. **Monitor developments:** track regulatory revisions, standard amendments and litigation.

### Common Pitfalls

**Key Points**

- Treating a single framework as universal. ISSB, ESRS and GRI answer different questions and are not interchangeable.
- Reporting only the favorable Scope 2 method or only the favorable denominator for intensity.
- Changing boundaries, base years or emission factors without disclosure and restatement.
- Using stale regulatory timelines. Dates in this area have moved repeatedly through administrative action and litigation.
- Treating estimates (especially Scope 3) as unauditable. Estimation methods, sources and uncertainty still require documentation and review.
- Disconnecting sustainability assumptions from the financial statements, such as using different discount rates or price scenarios.

### Conclusion

The landscape is converging on a limited set of building blocks: ISSB standards as an investor-focused baseline, ESRS as the EU's double-materiality regime, GRI as the impact-oriented framework, and the GHG Protocol as the measurement backbone. Jurisdictional adoption, however, is uneven and politically contingent, with the EU simplifying, the SEC withdrawing, and states such as California and many Asia-Pacific and Latin American jurisdictions advancing. For accountants, the stable core skills are the same ones used in financial reporting: defining the reporting entity, documenting judgments, designing controls, obtaining evidence, and testing for bias. Forensic practitioners apply those skills to determine whether a disclosure was accurate, whether the data support it, and whether any misstatement was intentional.

**Sources**

- [CSRD Omnibus I simplification project (CoreFiling)](https://www.corefiling.com/2026/09/22/csrd-omnibus-simplification-project/)
- [CSRD Omnibus: What the new EU rules mean for companies (CSR-Tools)](https://csr-tools.com/en/blog-en/csrd-omnibus-what-the-eu-proposal-means-for-companies/)
- [CSRD Omnibus: New Scope, Simplified ESRS and Dates (Ekobon)](https://www.ekobon.com/blog-csrd-esrs-after-omnibus.html)
- [Update on the ISSB's activities (IFRS Foundation)](https://www.ifrs.org/content/dam/ifrs/meetings/2026/april/ac/ac5-issb-update.pdf)
- [ISSB Standards: Full List, Adoption and 2026 Updates (Continuuiti)](https://continuuiti.com/blog/issb-standards/)
- [SEC Proposes Rescinding Climate Disclosure Rules (Baker Tilly)](https://www.streetinsider.com/ACCESS+Newswire/SEC+Proposes+Rescinding+Climate+Disclosure+Rules/26639167.html)
- [SB 253 Update: CARB Delays Reporting Deadline (Sidley)](https://environmentalhealthsafetybrief.sidley.com/2026/06/30/sb-253-update-carb-delays-reporting-deadline-to-november-2026-and-proposes-to-clarify-requirements/)
- [GHG Protocol public consultations](https://ghgprotocol.org/ghg-protocol-public-consultations)

**Related Topics**

- IFRS S1 and IFRS S2 disclosure requirements in detail
- Double materiality assessment methodology
- ESRS datapoint structure and XBRL digital tagging
- GHG Protocol Scope 3 category accounting
- Financed emissions and PCAF methodology
- Sustainability assurance under ISSA 5000 and ISAE 3410
- Internal control over sustainability reporting
- Greenwashing investigation techniques and data analytics
- Climate-related estimates in IFRS financial statements
- EU Taxonomy alignment accounting and KPIs
- Carbon credits, emission allowances and offsets accounting
- Sustainability-linked financing covenants and verification