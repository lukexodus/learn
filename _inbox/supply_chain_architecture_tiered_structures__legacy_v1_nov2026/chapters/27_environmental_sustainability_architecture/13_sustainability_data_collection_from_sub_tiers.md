## Sustainability Data Collection from Sub Tiers


### Overview

A **sub tier** is any supplier that sits beyond the buyer's direct contractual relationships. In a tiered supply chain, Tier 1 suppliers sell directly to the brand owner, Tier 2 suppliers sell to Tier 1, Tier 3 suppliers sell to Tier 2, and so on. The brand owner usually has a contract, a purchase order history, and an audit right only at Tier 1. Yet most environmental impact (energy use, process emissions, land conversion, water use, chemical releases, waste) occurs in Tier 2 and beyond, in mills, smelters, farms, refineries, and component plants that the brand owner may never have heard of.

**Sustainability data collection from sub tiers** is the set of methods, data models, governance rules, and technologies used to identify those sub-tier entities, obtain trustworthy environmental and social data from them, validate it, and combine it into reporting, compliance, and decision-making. It matters because several demands now converge on the same data:

- Scope 3 greenhouse gas inventories and supplier-specific product carbon footprints (PCFs).
- Regulatory reporting that reaches into the value chain, such as the EU Corporate Sustainability Reporting Directive (CSRD) and its European Sustainability Reporting Standards (ESRS).
- Border and product regulations that need installation-level or plot-level data, such as the EU Carbon Border Adjustment Mechanism (CBAM), the EU Deforestation Regulation (EUDR), and digital product passports.
- Corporate due diligence on human rights and environmental risk.
- Customer, investor, and lender requests, including science-based target programs that rely on supplier engagement.

**Key Points**

- Sub-tier data collection is an architecture problem with four parts: finding the suppliers, getting them to respond, trusting what they send, and storing it so that it can be reused.
- No single collection method works for all tiers. Direct questionnaires, cascade requests, data exchange networks, third-party platforms, remote sensing, and modeled estimates are combined according to risk and feasibility.
- Data quality needs explicit labeling (primary, secondary, estimated, verified, unverified) so that decisions and disclosures reflect what is actually known.
- Legal limits and commercial sensitivities shape what can be requested and shared, for example the EU "value chain cap" that restricts information requests to smaller companies.
- Reusing one standardized data set for many purposes ("report once, use many times") reduces supplier burden and improves response rates.

### Why Sub Tiers Are Hard

| Challenge | Description | Typical consequence |
| --- | --- | --- |
| No direct relationship | The buyer has no contract, leverage, or contact at Tier 2 and beyond | Low response, reliance on the intermediary |
| Hidden structure | Intermediaries, traders, and distributors obscure who produced what | Incomplete supplier maps, origin gaps |
| Multiplicity | One Tier 1 supplier may have dozens of Tier 2 suppliers, and each has more | Combinatorial growth, high coordination cost |
| Mixing and blending | Materials from many sources are combined, so batch origin is lost | Averaged data, weak traceability |
| Data maturity | Small firms may not meter energy, track waste, or compute emissions | Estimates, errors, inconsistent units |
| Fragmented requests | Every customer sends a different questionnaire | Survey fatigue, copy-paste answers |
| Confidentiality | Suppliers fear disclosing costs, formulations, or customers | Withheld or aggregated data |
| Trust and verification | Self-reported data may be wrong or inflated | Need for audits and plausibility checks |
| Legal limits | Rules may cap what can be requested or require personal data safeguards | Compliance risk if requests exceed limits |
| Language and infrastructure | Different languages, formats, and connectivity | Need for localization and simple tools |

### Data Needs by Use Case

Different uses require different data granularity. Collecting everything from everyone is neither possible nor justified, so the design starts from the decision each data set supports.

| Use case | Typical data from sub tiers | Required granularity |
| --- | --- | --- |
| Scope 3 inventory (purchased goods and services) | Energy, fuel, emissions, production volumes, allocation to products | Supplier-level or product-level; supplier-specific preferred over spend-based |
| Product carbon footprint | Cradle-to-gate emissions per unit of product, with data source labels | Product-level at each tier |
| CBAM | Installation-level embedded emissions, production route, verification report, carbon price paid | Installation and product, verified |
| EUDR | Plot geolocation, production date, legality evidence, supplier identity | Plot-level |
| Human rights and environmental due diligence | Site list, certifications, audit findings, grievances, incidents | Site-level |
| Water, waste, and chemicals | Withdrawal, discharge, hazardous waste, restricted substance declarations | Site or product |
| Circularity and recycled content | Recycled content, material composition, origin | Material or component |
| Biodiversity and land use | Sourcing area, land conversion risk, protected area overlap | Landscape or plot |

#### Data Categories

1. **Identity and structure:** legal entity, site, parent company, location, role in chain, relationships to other suppliers.
2. **Environmental performance:** energy, GHG emissions, water, waste, air pollutants, land use.
3. **Product and material data:** composition, chemical content, recycled content, product carbon footprint.
4. **Origin and traceability:** batch records, sourcing area, geolocation, chain of custody model.
5. **Social and governance data:** labor conditions, health and safety, grievance systems, compliance records.
6. **Evidence and assurance:** certificates, audit reports, verification statements, source documents.

### Visibility Architecture Across Tiers

Visibility falls with each tier. If each tier discloses a fraction $d_j$ of its own suppliers (by spend), the share of Tier $k$ spend that is mapped is approximately:

$$V_k \approx \prod_{j=2}^{k} d_j$$

For example, if every tier discloses 80% of its suppliers by spend, then $V_2 = 0.80$, $V_3 = 0.80^2 = 0.64$, and $V_4 = 0.80^3 \approx 0.51$. Even with good cooperation, about half of Tier 4 spend remains unmapped, which is why estimation and external data complement direct collection.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 410" width="900" height="410" role="img" aria-label="Visibility funnel across tiers (svg_diagram)">
<title>Visibility Funnel Across Tiers (svg_diagram)</title>
<rect x="0" y="0" width="900" height="410" fill="#ffffff" />
<text x="450" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Visibility Funnel Across Tiers (svg_diagram)</text>
<text x="260" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Share of spend that is mapped</text>
<text x="500" y="62" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Typical collection channels</text>
<rect x="40" y="80" width="440" height="56" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="260" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Tier 1: about 100% visible</text>
<text x="500" y="102" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Direct: contracts, supplier portals,</text>
<text x="500" y="120" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">audits, API and data exchange</text>
<rect x="84" y="150" width="352" height="56" rx="6" fill="#eef6e0" stroke="#333333" />
<text x="260" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Tier 2: about 80% visible</text>
<text x="500" y="172" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Cascade through Tier 1, rating platforms,</text>
<text x="500" y="190" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">data exchange networks, mapping tools</text>
<rect x="119" y="220" width="282" height="56" rx="6" fill="#fff4d6" stroke="#333333" />
<text x="260" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Tier 3: about 64% visible</text>
<text x="500" y="242" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Industry initiatives, pooled audits,</text>
<text x="500" y="260" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">spend-based and modeled estimates</text>
<rect x="147" y="290" width="226" height="56" rx="6" fill="#fde8d8" stroke="#333333" />
<text x="260" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Tier 4+: about 51% visible</text>
<text x="500" y="312" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Remote sensing, trade data, plot mapping,</text>
<text x="500" y="330" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">collective programs, risk screening</text>

<text x="450" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#1a1a1a`">Illustrative: assumes each tier discloses 80% of its suppliers by spend.</text>

<text x="450" y="396" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#1a1a1a`">Funnel width is proportional to visibility. Control and data quality typically fall in the same direction.</text>

</svg>

#### Supplier Mapping Methods

- **Self-disclosure and flow-down:** Tier 1 suppliers list their own key suppliers, often required by contract.
- **Bill of materials (BOM) explosion:** product structures from engineering or product data systems identify components, materials, and the supplier of each part.
- **Commercial and customs data:** trade records, shipment data, and company databases reveal relationships that were not disclosed.
- **Ownership resolution:** linking sites to legal entities and parent companies using identifiers such as the Legal Entity Identifier (LEI), tax numbers, or commercial registry numbers, so that one company is not counted as several.
- **Geocoding:** assigning coordinates to facilities so that risk overlays (water stress, flood, protected areas, deforestation) can be applied.
- **Graph modeling:** representing the chain as nodes (entities, sites) and edges (supplies, owns) with time validity and volume shares.

**Metrics for mapping progress**

- Mapped share of spend by tier, $V_k$.
- Share of mapped entities resolved to a legal entity and a geocoded site.
- Share of materials traced to a Tier 3 or origin site (for high-risk commodities).
- Share of mapped relationships confirmed by two independent sources.

### Collection Models

| Model | How it works | Strengths | Limitations |
| --- | --- | --- | --- |
| Direct questionnaire or portal | Brand sends a structured request to selected suppliers | Control over content, good for priority suppliers | Survey fatigue, does not scale beyond a few hundred suppliers |
| Cascade through Tier 1 (flow-down) | Tier 1 passes the request to its own suppliers through contract clauses | Uses existing relationships, scales | Quality depends on Tier 1 effort, loss of visibility, delay |
| Third-party platform or rating | Suppliers complete a shared profile used by many buyers | Reuse, benchmarking, less duplication | Generic content, access and cost, variable verification |
| Data exchange network | Systems exchange standardized data directly (for example product carbon footprints) | Automation, consistent schema, provenance | Requires technical readiness, adoption by suppliers |
| Industry initiative or pooled audit | Companies in a sector share audits or data collection | Shared cost, sector-specific content | Information sharing limits, uneven scope |
| Remote sensing and external data | Satellite, trade, and open datasets assess risk without supplier input | Independent, covers non-responders | Indirect, interpretation needed, limited coverage of operating data |
| Primary measurement | Meters, sensors, or direct production records at the facility | Highest quality for operational data | Cost, access, installation |
| Modeled estimation | Spend-based or industry-average factors fill gaps | Complete coverage, low supplier burden | Low accuracy, weak link to actual performance |

In practice, a program blends these:

1. **Prioritize** suppliers and materials by emissions, risk, and spend.
2. **Collect directly or through exchange networks** for the highest priority.
3. **Cascade** requests for the broad base through Tier 1.
4. **Estimate** the remainder, labeling estimates clearly.
5. **Improve over time** by replacing estimates with primary data where it matters most.

```mermaid
sequenceDiagram
    participant B as Brand owner
    participant T1 as Tier 1 supplier
    participant T2 as Tier 2 supplier
    participant T3 as Tier 3 supplier
    B->>T1: Standard data request, deadline, and quality rules
    T1-->>B: Own facility data and sub-supplier list
    B->>T2: Direct request for priority sub-suppliers or via platform
    T1->>T2: Flow-down request under contract clause
    T2-->>T1: Facility data, product footprints, evidence
    T2->>T3: Flow-down request for origin and process data
    T3-->>T2: Facility data and origin records
    T1-->>B: Consolidated data with provenance and quality flags
    B->>B: Validate, score quality, store, and feed reporting
```

### Regulatory and Standards Landscape

Rules change quickly, so the following should be treated as versioned inputs to the program and checked against current official texts.

#### EU Sustainability Reporting and the Value Chain Cap

- The Council gave final approval to the Omnibus I simplification package on 24 February 2026, and Directive (EU) 2026/470 was published in the Official Journal on 26 February 2026. [dcycle](https://dcycle.io/blog/csrd-omnibus-approved-2026)
- On 3 July 2026 the Commission adopted a delegated act revising the ESRS and, at the same time, a separate delegated act for a voluntary reporting standard. The simplified ESRS and the voluntary standard were published in the Official Journal on 21 September 2026, with fewer datapoints for in-scope entities. [arendt](https://www.arendt.com/news-insights/news/revised-european-sustainability-reporting-standards-eu-commission-adopts-delegated-act/)[hlc](https://hlc.com/en/publications/eu-corporate-sustainability-reporting-simplified-esrs-and-vesrs-finally-published-following-omnibus)
- A "value chain cap" limits what in-scope companies can ask of value chain partners with 1,000 or fewer employees (called protected companies): they cannot be required to provide more than the forthcoming voluntary standard covers, and they may refuse requests that exceed it. The Commission describes the voluntary standard as a single, proportionate framework for smaller companies that also sets the limit on what reporting companies can require from them. [forvismazars](https://www.forvismazars.com/uk/en/insights/sustainability-insights/eu-omnibus-i-adopted)[europa](https://finance.ec.europa.eu/news/commission-adopts-revised-sustainability-reporting-standards-reduce-administrative-burdens-eu-2026-07-03_en?prefLang=pl)
- The cap is anchored in the amended Accounting Directive and extends to non-EU value chain undertakings, although commentators note its protective reach is limited. [arendt](https://www.arendt.com/news-insights/news/revised-european-sustainability-reporting-standards-eu-commission-adopts-delegated-act/)
- According to the Commission's draft schedule, the revised ESRS apply from financial year 2027 with voluntary early application in 2026, and the value chain cap applies from financial year 2027. [Unverified: confirm the final timetable in the adopted acts.] [mofo](https://www.mofo.com/resources/insights/260513-european-commission-proposes-revised-esrs)
- The corporate due diligence directive was also amended by Omnibus I, and one comparison describes a limit on requesting information from business partners below a higher employee threshold unless the information cannot be obtained otherwise. That summary refers to partners with fewer than 5,000 employees. [Unverified: confirm the exact article, thresholds, and exceptions in the final text.] [complianceandrisks](https://www.complianceandrisks.com/blog/eu-omnibus-i-finalized-comparing-key-structural-changes-to-the-csrd-and-csddd/)

**Design implications**

- Build the standard request profile for protected suppliers around the voluntary standard's "necessary" datapoints, and treat anything beyond it as optional, clearly labeled, and refusable. [Inference: legal review is advisable before any request goes to suppliers below the thresholds.]
- Keep the request schema versioned so changes to the cap or the standard can be implemented without redesign.
- Where larger suppliers are involved, the cap does not apply, but proportionality and burden remain relevant for response rates.

#### Product Carbon Footprint Exchange

- The Partnership for Carbon Transparency (PACT) published Methodology Version 3 for calculating and exchanging cradle-to-gate product carbon footprints on 2 June 2026. [wbcsd](https://www.wbcsd.org/resources/pact-methodology-version-3/)
- The PACT Network is an open, global network for secure peer-to-peer exchange of primary, verified product emissions data, with technical specifications defining the data model and protocol. One reviewer of the specification reports that the current technical specification version is 3.0.3, and that its data quality indicators use values from 1 to 5 across three items. [github](https://wbcsd.github.io/data-exchange-protocol/v3)[ldas](https://ldas.jp/ja/posts/pact-pcf-data-exchange/)
- A secondary source states that version 2 of the specification was deprecated in April 2026 and that more than four million product footprints have been generated. [Unverified: single secondary source, confirm with WBCSD publications.]
- The methodology includes the concept of a primary data share (PDS), which expresses how much of a footprint rests on primary data. [cecodes](https://cecodes.org.co/wp-content/uploads/2026/06/PACT-Methodology.pdf)

#### Other Drivers

- **EU CBAM:** where verified installation data is unavailable, default values apply, which increases the importer's cost. This creates a direct financial incentive to collect verified Tier 2 and Tier 3 emissions data for covered goods. [bsigroup](https://www.bsigroup.com/en-GB/insights-and-media/insights/blogs/preparing-for-eu-cbam-the-20262027-transition-explained)
- **EUDR:** without plot geolocation coordinates, there is no valid due diligence statement. Origin and geolocation data must therefore be collected from the production end of the chain for covered commodities. [dcycle](https://dcycle.io/blog/eudr-simplification-review-2026/)
- **EU digital product passports:** the Ecodesign for Sustainable Products Regulation foresees product-level data carriers that include environmental information, with carbon footprint a candidate field. A secondary source reports that the registry became operational in July 2026 with initial product groups. [Unverified: confirm product groups, dates, and data requirements in Commission publications.]
- **Voluntary frameworks:** the GHG Protocol Corporate Value Chain (Scope 3) Standard, ISO 14064 (quantification and verification), ISO 14067 (product carbon footprint), GRI topic standards, CDP supply chain disclosure, and science-based target setting that expects supplier engagement. [Unverified: the GHG Protocol is revising several standards, so check current versions.]
- **Due diligence guidance:** OECD due diligence guidance and the UN Guiding Principles shape expectations for risk-based supply chain data on human rights and environmental impacts.

### Data Model and Schema Design

#### Supply Network Graph

```plaintext
LegalEntity
  ├── entity_id, legal_name, registry_id, LEI, parent_entity_id, country
  └── identifiers (tax_id, duns, vat), status, valid_from, valid_to

Site
  ├── site_id, entity_id, name, address, latitude, longitude, site_type (farm | mill | plant | warehouse | office)
  └── certifications [ (scheme, code, scope, valid_to) ]

SupplyRelationship
  ├── relationship_id, buyer_entity_id, supplier_entity_id, tier_level_from_brand
  ├── material_or_product_ids, volume_share, confidence (declared | corroborated | inferred)
  └── valid_from, valid_to, source (self_declared | bom | trade_data | platform)

DataSubmission
  ├── submission_id, site_id | entity_id | product_id, reporting_period
  ├── metric_code, value, unit, method, data_source_type (primary | secondary | estimated)
  ├── verification_status (none | self_checked | third_party_verified)
  ├── data_quality_score, evidence_refs
  └── submitted_by, received_at, schema_version

Product
  ├── product_id, supplier_id, material_class, declared_unit
  └── ProductFootprint (pcf_value, scope_boundary, primary_data_share, method_version, valid_period)
```

Key design rules:

- **Time-valid relationships:** supply relationships change, so edges carry validity periods and sources.
- **Confidence on structure:** an inferred relationship from trade data is not the same as a declared one.
- **Provenance on every value:** each metric records who supplied it, how it was derived, and what evidence supports it.
- **Separation of site and entity:** emissions and risks attach to sites, while contracts and ownership attach to entities.

#### Footprint Inheritance Across Tiers

A cradle-to-gate product carbon footprint at one tier inherits the footprints of its inputs:

$$PCF_{product} = \sum_i m_i \cdot PCF_i + E_{process}$$

Where $m_i$ is the mass of input $i$ per unit of product, $PCF_i$ is its footprint per unit mass (obtained from the supplier of that input), and $E_{process}$ is the direct emissions and purchased energy emissions of the product's own manufacturing step.

**Example:** A component uses 0.8 kg of steel with a footprint of 2.1 kg CO2e/kg, 0.2 kg of aluminium at 8.0 kg CO2e/kg, and 0.9 kg CO2e of process energy:

$$PCF = 0.8 \times 2.1 + 0.2 \times 8.0 + 0.9 = 1.68 + 1.60 + 0.90 = 4.18 \text{ kg CO2e}$$

This is why Tier 3 and Tier 4 data matter: errors or gaps in the steel and aluminium footprints flow directly into the final number.

#### Simplified Footprint Record

The following example is illustrative and not conformant to any specific exchange standard.

```json
{
  "productId": "COMP-0071",
  "supplierEntityId": "ENT-T2-0415",
  "declaredUnit": "1 kg",
  "reportingPeriod": { "start": "2026-01-01", "end": "2026-12-31" },
  "pcfKgCo2ePerUnit": 2.1,
  "boundary": "cradle_to_gate",
  "primaryDataShare": 0.72,
  "dataQuality": { "coverage": 2, "technology": 2, "geography": 3 },
  "verification": { "status": "third_party_verified", "referenceId": "VER-2026-118" },
  "methodology": "PACT_V3",
  "evidenceRefs": ["DOC-5521", "DOC-5522"],
  "schemaVersion": "1.4"
}
```

#### Standard Data Request Profile

```yaml
data_request_profile:
  id: "STD-ENV-2026-01"
  version: "1.2"
  audience: ["tier1", "tier2", "tier3"]
  size_aware:
    protected_undertakings:          # smaller companies covered by a value chain cap
      required: ["energy_total", "scope1_scope2_emissions", "water_withdrawal", "waste_total"]
      optional: ["product_carbon_footprint", "recycled_content"]
      refusal_allowed_for_optional: true
    other_suppliers:
      required: ["energy_total", "scope1_scope2_emissions", "water_withdrawal", "waste_total", "product_carbon_footprint"]
  periodicity: "annual"
  deadlines: { request_issue: "2027-01-31", response_due: "2027-03-31" }
  formats: ["portal_form", "csv_template", "api"]
  languages: ["en", "zh", "es", "pt", "id", "vi"]
  evidence_required: ["utility_bills_or_meter_records", "production_records", "certificates_if_claimed"]
  data_labeling:
    source_type: ["measured", "calculated_from_activity_data", "estimated"]
    verification: ["none", "internal_review", "third_party"]
  confidentiality: "aggregation_for_customer_reporting; no_disclosure_of_supplier_identity_without_consent"
```

### Engagement and Incentives

Data collection depends on supplier willingness and capacity. A program that only issues requests tends to get low response and low quality.

#### Segmentation

Suppliers can be prioritized by a composite score combining spend or emissions contribution, risk, and data gap:

$$Priority_i = w_1 \cdot S_i + w_2 \cdot R_i + w_3 \cdot G_i$$

Where $S_i$ is normalized spend (or emissions), $R_i$ is risk (country, sector, commodity, past incidents), and $G_i$ is the data gap (1 if no primary data, 0 if available), with weights that sum to 1.

```python
suppliers = [
    {"id": "S-A", "tier": 2, "spend_share": 0.20, "risk": 0.90,  "has_primary_data": False},
    {"id": "S-B", "tier": 2, "spend_share": 0.10, "risk": 0.40,  "has_primary_data": True},
    {"id": "S-C", "tier": 3, "spend_share": 0.05, "risk": 0.80,  "has_primary_data": False},
    {"id": "S-D", "tier": 3, "spend_share": 0.15, "risk": 0.35,  "has_primary_data": False},
]

def priority(s, max_spend, w=(0.4, 0.4, 0.2)):
    spend_norm = s["spend_share"] / max_spend
    data_gap = 0.0 if s["has_primary_data"] else 1.0
    return round(w[0] * spend_norm + w[1] * s["risk"] + w[2] * data_gap, 2)

max_spend = max(s["spend_share"] for s in suppliers)
ranked = sorted(suppliers, key=lambda s: priority(s, max_spend), reverse=True)

for s in ranked:
    print(s["id"], f"tier={s['tier']}", f"priority={priority(s, max_spend)}")

total = sum(s["spend_share"] for s in suppliers)
covered = sum(s["spend_share"] for s in suppliers if s["has_primary_data"])
print(f"primary_data_coverage_by_spend={covered / total:.0%}")
```

**Output**

```plaintext
S-A tier=2 priority=0.96
S-D tier=3 priority=0.64
S-C tier=3 priority=0.62
S-B tier=2 priority=0.36
primary_data_coverage_by_spend=20%
```

Supplier S-A is the first target because it combines the highest spend with high risk and no primary data. Weights and risk scores are policy choices that should be documented and reviewed.

#### Cascade Yield

If $N_1$ Tier 1 suppliers are engaged and the response rate at tier $k$ is $r_k$, the expected number of responding suppliers at tier $k$ depends on how many sub-suppliers are identified at each step.

**Example:** 100 Tier 1 suppliers with $r_1 = 0.85$ gives 85 responses. If each responder identifies 6 Tier 2 suppliers, that is $85 \times 6 = 510$ requests, and at $r_2 = 0.5$ there are 255 responses. If each of those identifies 4 Tier 3 suppliers, that is $255 \times 4 = 1{,}020$ requests, and at $r_3 = 0.3$ there are 306 responses. The number of data points grows, but the response share at lower tiers is small, so targeted engagement of priority sub-suppliers is needed in addition to broad cascade.

#### Engagement Practices

- **One request, many uses:** consolidate internal requests (procurement, sustainability, quality, regulatory) into a single standard profile, and accept data already provided to a recognized platform or standard.
- **Proportionality:** reduce the request for small suppliers to the datapoints needed, and make extra items optional.
- **Capacity building:** training, templates, calculation tools, emission factor libraries, help desks, and local-language materials.
- **Incentives:** preferred supplier status, longer contracts, faster payment, volume commitments, co-financing of metering or verification, and recognition of improvement.
- **Contract clauses:** data delivery obligations, flow-down to sub-suppliers, audit rights, data accuracy warranties, confidentiality terms, and remedies.
- **Feedback loop:** give suppliers benchmark reports and show how their data is used.
- **Escalation path:** structured follow-up for non-responders, from reminders to executive contact to sourcing decisions, with documented criteria.

**Key Points**

- Treat suppliers as partners in a data exchange, because an extractive, repeated, and unexplained request pattern reduces quality.
- Reward quality over volume of responses.
- Small suppliers need simple tools and clear value, such as access to financing or customers, to justify the effort.

### Validation, Quality, and Assurance

Collected data is only useful if it is trustworthy and labeled honestly.

#### Validation Pipeline

```mermaid
flowchart TD
    A["Receive submission"] --> B{"Schema and unit checks pass?"}
    B -- "No" --> R1["Return to supplier with error report"]
    B -- "Yes" --> C{"Plausibility checks pass?<br/>Ranges, ratios, time series"}
    C -- "No" --> Q["Raise query to supplier<br/>Request explanation or evidence"]
    C -- "Yes" --> D["Triangulate with other sources<br/>Production volumes, utility data, trade data, peers"]
    D --> E["Assign data quality score and source label"]
    E --> F{"Score meets threshold for intended use?"}
    F -- "Yes" --> G["Accept and store with provenance"]
    F -- "No" --> H["Accept as provisional, label clearly,<br/>plan improvement or verification"]
    Q --> C
    G --> I["Release to calculation and reporting"]
    H --> I
```

#### Validation Rules

| Rule type | Example |
| --- | --- |
| Schema and units | Energy in MWh, emissions in tCO2e, mandatory fields present |
| Range checks | Emission intensity within plausible bounds for the process |
| Ratio checks | Energy per tonne of output compared with peers or physical benchmarks |
| Time-series checks | Year-on-year change beyond a threshold requires explanation |
| Mass balance | Inputs, outputs, and waste reconcile within tolerance |
| Cross-source checks | Reported electricity use matches utility invoices or grid data |
| Completeness | All required sites and products covered for the period |
| Duplicate and overlap checks | Plot polygons or sites that overlap or repeat |
| Evidence checks | Certificates are valid and within scope |

#### Outlier Detection Query

```sql
WITH peer AS (
    SELECT
        product_category,
        PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY intensity_kgco2e_per_kg) AS median_intensity
    FROM supplier_pcf
    WHERE reporting_year = 2026
      AND verification_status = 'third_party_verified'
    GROUP BY product_category
)
SELECT
    p.supplier_id,
    p.product_category,
    p.intensity_kgco2e_per_kg,
    peer.median_intensity,
    ROUND(p.intensity_kgco2e_per_kg / peer.median_intensity, 2) AS ratio_to_peer_median
FROM supplier_pcf AS p
JOIN peer ON peer.product_category = p.product_category
WHERE p.reporting_year = 2026
  AND (p.intensity_kgco2e_per_kg / peer.median_intensity > 3.0
       OR p.intensity_kgco2e_per_kg / peer.median_intensity < 0.33);
```

Flagged values are queries, not rejections: a very low intensity can reflect a real technology or an error, so follow-up asks for evidence.

#### Data Quality Labels and Uncertainty

A common hierarchy, from best to weakest, is:

1. Primary, supplier-specific data, third-party verified.
2. Primary, supplier-specific data, not verified.
3. Secondary data from industry averages or databases that match the product and region.
4. Spend-based or generic estimates.

Programs should also record the share of primary data in each footprint. Weaker quality is not a reason to omit data. It is a reason to label it and, where it matters, to improve it.

For a footprint that sums independent contributions, the combined standard uncertainty can be approximated as:

$$\sigma_{total} = \sqrt{\sum_i \sigma_i^2}$$

**Example:** For the component above, steel contributes 1.68 kg CO2e with 10% relative uncertainty ($\sigma = 0.168$), aluminium contributes 1.60 with 25% ($\sigma = 0.400$), and process energy contributes 0.90 with 15% ($\sigma = 0.135$):

$$\sigma_{total} = \sqrt{0.168^2 + 0.400^2 + 0.135^2} = \sqrt{0.206449} \approx 0.454 \text{ kg CO2e}$$

That is about 10.9% of the 4.18 kg CO2e total, and the aluminium term dominates the uncertainty, so improving the aluminium data has the greatest effect on quality. [Illustrative values and independence assumption.]

#### Assurance

- **Third-party verification** of selected data sets using recognized verification standards (for example, ISO 14064-3 for GHG assertions).
- **Audits and site visits** for high-risk or high-impact suppliers, including unannounced visits where appropriate.
- **Remote verification** using documents, video, and satellite data.
- **Sampling plans** that cover each tier and region over time.
- **Provenance controls**, such as signed submissions and immutable audit trails, to show when and by whom data was entered or changed.

### Data Governance, Confidentiality, and Legal Considerations

- **Data rights and purpose:** contracts and privacy notices state what is collected, for what purpose, who sees it, and how long it is kept.
- **Commercial sensitivity:** suppliers may not want to reveal production volumes, formulas, or customer names. Options include aggregation, masking, role-based access, sharing with a neutral third party, and releasing only the data needed.
- **Competition law:** sharing detailed data among competitors through pooled initiatives or platforms can raise antitrust concerns, so legal review and neutral governance are advisable. [Inference: specific limits depend on jurisdiction.]
- **Personal data:** worker data, grievance reports, and farmer geolocation can be personal data. Collection requires a lawful basis, minimization, and safeguards, and local laws may apply.
- **Information requests and the value chain cap:** requests to protected suppliers must stay within the permitted scope, as described above.
- **Ownership and reuse:** clarify whether suppliers allow their data to be reused for other customers, regulators, or product passports.
- **Records and retention:** keep evidence and decisions for the period required by the relevant regulations and for audit.
- **Dispute handling:** provide a way for suppliers to correct or challenge data and flags.

### Technology Architecture

```plaintext
Layer 1: Intake
  Supplier portal, API, file upload, mobile forms, exchange network connector, email-to-ticket

Layer 2: Identity and entity resolution
  Entity matching, LEI and registry lookup, site geocoding, ownership graph

Layer 3: Data storage
  Operational store for submissions, graph store for supply network, document store for evidence

Layer 4: Rules and validation engine
  Schema checks, plausibility rules, triangulation, quality scoring, workflow for queries

Layer 5: Calculation engine
  Footprint inheritance across tiers, allocation, emission factor library, uncertainty, estimation for gaps

Layer 6: Integration
  ERP and procurement, product data management (BOM), customs and trade systems, regulatory registries

Layer 7: Reporting and analytics
  Scope 3 inventory, disclosure tagging, dashboards, supplier scorecards, risk maps

Cross-cutting: access control, audit trail, versioning, encryption, data catalog, monitoring
```

**Exchange network integration (illustrative).** In an exchange network based on a published technical specification, a buyer system authenticates to a supplier system and requests footprint records through a standardized interface. The exact endpoints, authentication flow, and data model are defined in the current specification, so implementers should rely on that document. [Unverified: confirm endpoint names and versions in the current technical specification.]

```python
import requests

def list_footprints(base_url, token, filter_params=None):
    """Illustrative client for a footprint exchange API (endpoint names vary by specification version)."""
    headers = {"Authorization": f"Bearer {token}", "Accept": "application/json"}
    resp = requests.get(f"{base_url}/footprints", headers=headers, params=filter_params or {}, timeout=30)
    resp.raise_for_status()
    return resp.json()
```

This sketch is not tied to a specific version of any standard and has not been executed here.

**Principles**

- **Interoperability first:** prefer open data models and exchange formats to bespoke integrations.
- **Layered trust:** accept machine-to-machine data with signatures and provenance, and keep manual uploads for suppliers that cannot integrate.
- **Event-driven updates:** capture changes (new supplier, production route change, certificate expiry) as events.
- **Graceful degradation:** let suppliers submit partial data, label gaps, and complete it later.
- **Low-bandwidth options:** offline-capable forms and simple files for suppliers with limited connectivity.

### KPIs and Governance

| KPI | Definition |
| --- | --- |
| Mapped spend by tier | Share of spend mapped at each tier ($V_k$) |
| Entity and site resolution rate | Share of mapped entities resolved to legal entities and geocoded sites |
| Response rate | Responses divided by requests, by tier and region |
| Primary data share | Share of footprint or inventory based on primary data |
| Verified share | Share of reported emissions or volume that is third-party verified |
| Data quality score | Weighted score of completeness, accuracy, timeliness |
| Time to data | Days from request to validated submission |
| Supplier burden | Average hours per supplier per year and number of distinct requests received |
| Estimate reduction | Share of Scope 3 emissions moved from estimates to primary data |
| Follow-up closure | Share of validation queries and audit findings closed on time |
| Uncertainty | Relative uncertainty of key footprints and of the Scope 3 category |

**Governance elements**

- A cross-functional owner group (procurement, sustainability, legal, IT, quality, finance).
- A single data request catalog, with change control for new questions.
- A documented method for estimation, allocation, and quality scoring.
- Management review of coverage, quality, and supplier burden, with improvement targets.
- Alignment with disclosure processes so that collected data supports reporting and assurance.

### Worked Example: Battery Pack Footprint Across Tiers

A consumer electronics brand needs a cradle-to-gate carbon footprint for a 4.5 kg battery pack, to support its Scope 3 reporting and a product-level declaration.

1. **Mapping.** The BOM shows cells (Tier 2 to the pack assembler), an aluminium housing, and a control electronics board. The Tier 1 assembler builds the pack. Cathode material producers and a cell manufacturer are at Tier 2 and Tier 3, and the aluminium comes from a smelter at Tier 3 through a metals trader.
2. **Initial footprint (illustrative values).**
   - Cells: 3.0 kg at a supplier-specific, verified 12 kg CO2e/kg, giving 36.0 kg CO2e.
   - Aluminium housing: 1.0 kg at a secondary, generic 9 kg CO2e/kg, giving 9.0 kg CO2e.
   - Electronics: 0.5 kg at a secondary 25 kg CO2e/kg, giving 12.5 kg CO2e.
   - Assembly energy at Tier 1 (primary): 6.0 kg CO2e.
   - Total: $36.0 + 9.0 + 12.5 + 6.0 = 63.5$ kg CO2e per pack.
3. **Hotspot and quality analysis.** Contributions are cells 56.7%, electronics 19.7%, aluminium 14.2%, and assembly 9.4%. The primary data share, measured here by emissions, is $(36.0 + 6.0) / 63.5 \approx 66.1\%$.
4. **Targeted engagement.** The brand and the assembler ask the aluminium supplier (through the trader) for installation-specific, verified data, and add a flow-down clause. The electronics board supplier is a lower priority for primary data collection because its contribution is smaller than the cell contribution and primary data from the cell supplier already exists.
5. **Updated footprint.** The aluminium smelter reports a verified 6.5 kg CO2e/kg, so the housing contributes 6.5 kg CO2e. The new total is $36.0 + 6.5 + 12.5 + 6.0 = 61.0$ kg CO2e, which is 3.9% lower. The primary data share rises to $(36.0 + 6.5 + 6.0) / 61.0 = 48.5 / 61.0 \approx 79.5\%$.
6. **Validation.** The smelter's intensity is compared with peer values, and the electricity source and production volumes are cross-checked with utility data. The verification report is stored with the record.
7. **Governance and reuse.** The submission follows the standard request profile, is labeled with source type and verification status, and is available for the product declaration, the Scope 3 inventory, and customer requests, so the supplier is asked once.
8. **Next steps.** The brand plans to request primary data for the electronics board in the next cycle and to track the reduction in uncertainty.

### Common Pitfalls

- **Starting with the questionnaire instead of the decision:** collecting data without a defined use leads to low quality and wasted supplier effort.
- **Assuming Tier 1 will cascade effectively:** flow-down depends on contracts, incentives, and monitoring.
- **Duplicate requests:** many internal teams send separate questionnaires, which reduces response and accuracy.
- **Ignoring legal limits on requests:** requests to protected suppliers that go beyond permitted scope create compliance risk.
- **Unlabeled estimates:** mixing primary, secondary, and estimated values without labels hides uncertainty and can mislead.
- **Over-reliance on self-reported data:** no plausibility checks, evidence requirements, or verification.
- **Ignoring structure of ownership:** treating one company as several (or the reverse) distorts coverage and risk.
- **Treating the supplier as the problem:** failing to provide tools, language support, or a clear purpose.
- **One-time data collection:** data goes stale, so refresh cycles and change events are needed.
- **Poor data governance:** unclear rights, retention, and access cause trust issues and legal risk.
- **Forgetting the user of the data:** collected data that is not integrated into calculations, reporting, or sourcing decisions loses support from suppliers and management.

The behavior and effectiveness of any collection method vary by sector, region, supplier maturity, and regulation, so pilots with measured response and quality results should precede scale-up, and all regulatory parameters should be checked against current official sources.

**Conclusion**

Sustainability data collection from sub tiers combines supply chain mapping, targeted engagement, standardized exchange, rigorous validation, and careful governance. The goal is not to gather the most data but to obtain decision-grade, labeled, and reusable data where it matters most: at the sites and materials that dominate emissions, risk, and regulatory exposure. Regulatory changes such as value chain caps, product-level data requirements, and border measures are reshaping what can be asked and what must be known, which favors proportionate, standardized, and verifiable approaches over ever-longer questionnaires. Organizations that invest in supplier identity resolution, shared schemas, quality labeling, and supplier capacity can reduce estimates over time, lower uncertainty, and meet disclosure and compliance obligations with less effort and more credibility.

**Related Topics**

- Product carbon footprint methodologies and data exchange networks
- Scope 3 inventory methods and supplier-specific data hierarchies
- Multi-tier supply chain mapping and entity resolution
- Supplier engagement programs and capacity building
- Traceability, chain of custody, and geolocation data
- Data quality management, uncertainty analysis, and verification
- Value chain due diligence and responsible sourcing systems
- Digital product passports and product-level data carriers
- Privacy, confidentiality, and competition law in data sharing
- Estimation methods: spend-based, hybrid, and environmentally extended input-output models