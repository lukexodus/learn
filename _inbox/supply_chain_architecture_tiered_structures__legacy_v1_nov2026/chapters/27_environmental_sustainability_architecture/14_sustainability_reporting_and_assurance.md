## Sustainability Reporting and Assurance


Sustainability reporting is the structured disclosure of environmental, social, and governance (ESG) performance. Assurance is the independent evaluation that gives users confidence in that disclosure. In a tiered supply chain, both are data-architecture problems. Most reportable environmental impact sits upstream and downstream of the reporting entity, in tiers it does not control, so the credibility of a report depends on how evidence flows from Tier N suppliers to a signed disclosure.

### Scope and Core Definitions

| Term | Definition |
| --- | --- |
| Reporting entity (Tier 0) | The focal company that publishes the disclosure and is accountable for it |
| Tier 1 supplier | Direct supplier with a contractual relationship to the reporting entity |
| Tier 2 / Tier 3+ supplier | Suppliers of suppliers; typically no direct contract, with decreasing visibility at each level |
| Value chain | Upstream and downstream activities, products, and relationships connected to the entity's operations |
| Organizational boundary | The set of operations included, set by equity share, financial control, or operational control |
| Reporting criteria | The framework or standard against which information is prepared (for example ESRS, IFRS S2, GHG Protocol) |
| Assurance | An engagement in which a practitioner expresses a conclusion that increases users' confidence in the subject matter |
| Verification | Assurance-type work on a specific quantified statement, such as a GHG inventory, commonly under ISO 14064-3 |
| Limited assurance | A moderate level of confidence, expressed as a negative-form conclusion ("nothing has come to our attention") |
| Reasonable assurance | A high but not absolute level of confidence, expressed as a positive-form opinion |

**Key Points**

- Reporting answers "what do you disclose, under which criteria"; assurance answers "how much should users trust it".
- Supply chain tiers set how much evidence the entity can obtain and therefore what level of assurance is feasible.
- The criteria (the standard) and the evidence (the data pipeline) must both be defined before an assurance provider can conclude anything.

### Why Tiers Dominate the Problem

For many sectors, indirect (Scope 3) emissions are the largest share of a corporate footprint, though the share varies widely by industry. Data quality typically degrades as visibility moves outward from Tier 0.

| Tier | Typical data source | Typical data quality | Assurance difficulty |
| --- | --- | --- | --- |
| Tier 0 | Meters, invoices, ERP, fuel cards | High (primary, auditable) | Low to moderate |
| Tier 1 | Supplier questionnaires, product carbon footprints (PCFs), contractual data | Moderate (primary but self-declared) | Moderate |
| Tier 2 | Partial supplier data, industry averages | Low to moderate | High |
| Tier 3+ | Spend-based factors, input-output models | Low (modelled) | Very high; often estimate-evaluation only |

The practical consequence is that assurance practitioners rarely test sub-tier raw data directly. They test the reporting entity's methodology, its controls over receiving and aggregating supplier data, and the reasonableness of its estimates.

### Frameworks and Regimes Landscape

| Framework / regime | Issuer | Materiality lens | Supply-chain relevance |
| --- | --- | --- | --- |
| ESRS under CSRD | EU (EFRAG advice, Commission adoption) | Double materiality | Value-chain topics (E1 climate, E5 resource use, S2 workers in the value chain, G1) |
| IFRS S1 / S2 | ISSB | Financial (enterprise value) materiality | S2 requires Scope 3 measured per the GHG Protocol, with transition reliefs |
| GRI Standards | Global Sustainability Standards Board | Impact materiality | GRI 305 (emissions), 308 (supplier environmental assessment), 414 (supplier social assessment) |
| GHG Protocol Corporate Value Chain (Scope 3) Standard | WRI / WBCSD | Not applicable (accounting method) | The de facto accounting basis for 15 Scope 3 categories |
| ISO 14064-1 / -3 | ISO | Not applicable | Inventory quantification and verification |
| ISO 14067 | ISO | Not applicable | Product carbon footprint quantification |
| CDP | CDP | Investor and customer request | Supply-chain program cascades questionnaires to suppliers |
| SBTi | Science Based Targets initiative | Target validation | Scope 3 targets are expected where Scope 3 is a large share of total emissions |
| CSDDD | EU | Due diligence | Obliges identification and mitigation of adverse impacts in chains of activities |
| SB 253 / SB 261 | California | Statutory | Scope 1, 2, 3 emissions disclosure and climate-risk reports |
| VSME | EFRAG | Voluntary SME standard | Proportionate dataset for suppliers outside mandatory scope |

### Regulatory Status

Regulatory timelines are version- and date-dependent. The following reflects sources reviewed on 9 November 2026; confirm against primary legal texts before relying on any date.

**EU CSRD after the Omnibus I simplification**

- The EU published the final Omnibus amendments as Directive (EU) 2026/470 on 26 February 2026, significantly narrowing reporting and due diligence requirements. [jonesday](https://trendingnowinesg.jonesday.com/post/102mkne/eu-publishes-pared-back-esg-rules-in-the-omnibus)
- CSRD scope now requires more than 1,000 employees and net turnover above €450 million, and the new thresholds apply to financial years beginning on or after 1 January 2027. [greenstep](https://greenstep.com/articles/csrd-and-omnibus-what-changes-2026/)
- Member States may exempt companies that were in scope for financial year 2024 but fall below the new thresholds from reporting for financial years 2025 and 2026. [forvismazars](https://www.forvismazars.com/uk/en/insights/sustainability-insights/eu-omnibus-i-adopted)
- The Commission's power to adopt sector-specific ESRS was removed. [jdsupra](https://www.jdsupra.com/legalnews/simplification-of-eu-sustainability-9616752/)
- The Commission was required to adopt a delegated act reforming the ESRS by 18 September 2026. Revised ESRS are to be used from financial year 2027, with optional earlier use for 2026, and cut mandatory datapoints by roughly 60%. [Unverified: the final adopted text and any late changes should be confirmed against the Official Journal.] [jonesday](https://trendingnowinesg.jonesday.com/post/102mkne/eu-publishes-pared-back-esg-rules-in-the-omnibus)[dechert](https://www.dechert.com/knowledge/onpoint/2026/9/simplification-in-action---eu-csrd-and-csddd-after-the-omnibus-i.html)
- Member States must transpose the Directive by 19 March 2027. [speeki](https://resources.speeki.com/csrd-scope-decision-framework-omnibus.html)
- Supplier information requests are capped for value-chain companies below the size thresholds: suppliers under 1,000 employees should not be asked for ESRS-style datasets, and the voluntary SME standard is used instead; digital (XBRL) tagging remains required. [dcycle](https://help.dcycle.io/learning-hub/csrd-omnibus-2026/)

**EU CSRD assurance**

- The Commission's empowerment to adopt reasonable assurance standards was removed, so there is no mandatory progression from limited to reasonable assurance, and the deadline for adopting limited assurance standards moved to 1 July 2027. [elvingerhoss](https://elvingerhoss.lu/insights/publications/csrd-and-csddd-simplification-requirements-through-omnibus-i)

**California SB 253**

- SB 253 applies to entities with annual revenue above $1 billion, requires Scope 1 and 2 disclosure starting in 2026 and Scope 3 starting in 2027, and the first Scope 1 and 2 deadline was deferred from 10 August 2026 to 10 November 2026. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- CARB stated that Scope 3 is not required for the 2026 reporting year and proposed a limited, five-category Scope 3 approach starting in the 2027 cycle. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/08/california-climate-disclosure-laws-carb-finalizes-its-initial-rulemaking-resets-the-2026-deadline-and-previews-the-2027-framework)
- Beginning with reports submitted in 2027, independent limited assurance over Scope 1 and 2 is generally expected. [akingump](https://www.akingump.com/en/insights/blogs/speaking-sustainability/carb-previews-next-phase-of-sb-253-insights-from-the-latest-public-workshop)
- A later step previewed by CARB would require reasonable assurance for Scope 1 and 2 and limited assurance for Scope 3 from 2030. [Inference: this was described as pre-proposal and may change.] [ramboll](https://dk.ramboll.com/en-us/regulatory-roundup-carb-july-2026-update)

**Assurance standards**

- ISSA 5000 is effective for sustainability assurance engagements for periods beginning on or after 15 December 2026, with early application permitted. [tx](https://www.tx.cpa/news/todays-cpa-magazine/current-issue/article/november-december-2025/2025/11/05/iaasb-approves-new-standard-on-sustainability-assurance)
- For jurisdictions adopting IAASB standards, ISAE 3000 (Revised) and ISAE 3410 will no longer apply to sustainability assurance engagements once ISSA 5000 becomes effective. [ethicsboard](https://www.ethicsboard.org/taxonomy/term/230?page=19)
- Jurisdictions adopt on their own timelines: the UK's ISSA (UK) 5000 follows the 15 December 2026 date, while Canada's CSSA 5000 applies from periods beginning on or after 15 December 2027. [iaasb](https://www.iaasb.org/issa5000)[iaasb](https://www.iaasb.org/ISSA5000)
- IESBA's ethics pronouncements take effect from 15 December 2026, except provisions for value chain components, effective from 1 July 2028. [apesb](https://apesb.org.au/?p=21993)

**GHG Protocol revisions**

- The March 2026 Scope 3 progress update proposes disaggregating Scope 3 emissions by data type and requiring disclosure about verification. It also proposes a prescriptive 95% inclusion requirement for the minimum Scope 3 boundary. These are draft proposals subject to change before public consultation. [orennow](https://www.orennow.com/blog/ghg-protocol-scope-3-revisions-phase-1-2026)[ghgprotocol](https://ghgprotocol.org/sites/default/files/2026-03/S3-Phase1ProgressUpdate-20260331.pdf)
- An integrated public consultation is planned for Q2 2027 with publication expected in Q4 2028; current requirements do not change yet. [zevero](https://www.zevero.earth/blog/ghg-protocol-iso-consolidated-corporate-standard)

**ISSB**

- IFRS S1 and S2 are effective from 1 January 2024, subject to adoption in individual jurisdictions. [apesb](https://apesb.org.au/wp-content/uploads/2025/08/Agenda_Item_11_Update_on_Sustainability_Related_matters.pdf)

### Reporting Architecture

A defensible reporting system is a pipeline with explicit control points. Each stage should leave evidence an assurance provider can re-perform.

```mermaid
flowchart LR
    subgraph SRC["Evidence Sources"]
        A1["Tier 0 meters, invoices, ERP"]
        A2["Tier 1 supplier portals and PCFs"]
        A3["Tier 2-3 averages and spend data"]
        A4["Logistics TMS, travel, HR data"]
    end
    subgraph ING["Ingestion and Validation"]
        B1["Schema validation"]
        B2["Range and outlier checks"]
        B3["Supplier attestation capture"]
    end
    subgraph CALC["Calculation Engine"]
        C1["Emission factor library, versioned"]
        C2["Allocation and boundary rules"]
        C3["Uncertainty and DQ scoring"]
    end
    subgraph DISC["Disclosure Management"]
        D1["Consolidation by tier and scope"]
        D2["Narrative and metric tagging"]
        D3["Management review and sign-off"]
    end
    subgraph ASR["Assurance"]
        E1["Evidence repository, immutable log"]
        E2["Practitioner procedures"]
        E3["Assurance report"]
    end
    A1 --> B1
    A2 --> B1
    A3 --> B2
    A4 --> B2
    B1 --> C1
    B2 --> C1
    B3 --> C3
    C1 --> C2 --> C3 --> D1 --> D2 --> D3
    D3 --> E2
    B1 -.-> E1
    C1 -.-> E1
    D1 -.-> E1
    E1 --> E2 --> E3
```

The next diagram shows how evidence strength narrows outward across tiers, which is why assurance reliance shifts from direct testing to control and estimate evaluation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" role="img" aria-label="Evidence strength by supply chain tier">
<title>Evidence Strength by Supply Chain Tier (svg_diagram)</title>
<rect x="0" y="0" width="720" height="400" fill="#f8fafc" />
<text x="360" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#1f2937">Evidence Strength by Supply Chain Tier (svg_diagram)</text>
<rect x="60" y="60" width="440" height="60" rx="6" fill="#bbf7d0" stroke="#166534" stroke-width="1.5" />
<text x="280" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f2937">Tier 0: Reporting entity</text>
<text x="280" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Meters, invoices, ledgers (direct testing)</text>
<rect x="90" y="130" width="380" height="60" rx="6" fill="#d9f99d" stroke="#3f6212" stroke-width="1.5" />
<text x="280" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f2937">Tier 1: Direct suppliers</text>
<text x="280" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">PCFs, verified statements, attestations</text>
<rect x="120" y="200" width="320" height="60" rx="6" fill="#fef08a" stroke="#854d0e" stroke-width="1.5" />
<text x="280" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f2937">Tier 2: Sub-suppliers</text>
<text x="280" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Partial primary data, industry averages</text>
<rect x="150" y="270" width="260" height="60" rx="6" fill="#fecaca" stroke="#991b1b" stroke-width="1.5" />
<text x="280" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f2937">Tier 3+: Deep tiers</text>
<text x="280" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Spend-based and modelled estimates</text>
<line x1="540" y1="70" x2="540" y2="320" stroke="#1f2937" stroke-width="2" marker-end="url(#arr)" />
<text x="560" y="100" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Direct testing</text>
<text x="560" y="200" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Controls and</text>
<text x="560" y="216" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">attestation reliance</text>
<text x="560" y="300" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Estimate evaluation</text>
<text x="360" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Width indicates relative volume of auditable primary evidence</text>
</svg>

### Supplier Data Collection Models

Scope 3 Category 1 (purchased goods and services) is the main place where tiers meet reporting. The GHG Protocol recognizes four calculation approaches, ordered here from weakest to strongest data.

| Method | Formula basis | Strength | Weakness |
| --- | --- | --- | --- |
| Spend-based | Spend × environmentally extended input-output factor | Fast; covers everything | Price-sensitive; not supplier-specific |
| Average-data | Physical quantity × average factor | Better than spend | Ignores supplier differences |
| Hybrid | Supplier data plus averages for the gaps | Practical blend | Needs documented gap logic |
| Supplier-specific | Allocated supplier or product footprint | Reflects real performance | Requires supplier capability and trust |

$$E_{\text{spend}} = \sum_{i} S_i \cdot EF_i$$

where $S_i$ is spend in currency on category $i$ and $EF_i$ is kgCO2e per unit of currency.

$$E_{\text{supplier}} = \sum_{j} Q_j \cdot PCF_j$$

where $Q_j$ is purchased quantity of product $j$ and $PCF_j$ is the supplier-reported product carbon footprint per unit.

When a supplier site serves several customers, emissions must be allocated, commonly by physical or economic share:

$$E_{\text{alloc}} = E_{\text{site}} \times \frac{R_{\text{buyer}}}{R_{\text{total}}}$$

The allocation key ($R$ may be mass, units, or revenue) must be documented and applied consistently, because assurance providers test it.

**Cascade mechanisms**

- Contractual flow-down: supplier codes of conduct and data-sharing clauses that bind Tier 1 to pass requirements to Tier 2.
- Supplier portals and questionnaires: CDP supply chain, EcoVadis-type platforms, or in-house portals.
- Product-level data exchange: PCFs in interoperable formats (for example the WBCSD PACT Pathfinder Framework, and industry data spaces such as Catena-X) [Unverified: current versions of each specification should be checked before implementation].
- Sub-tier mapping: use procurement data and supplier declarations to identify Tier 2 and Tier 3 sources by spend or emissions hotspots, rather than attempting complete mapping.
- Proportionality: request ESRS-grade data only from suppliers within regulatory scope; use the VSME dataset for smaller suppliers.

### Calculation Quality: Uncertainty, Coverage, and Data Quality

For independent additive terms, relative uncertainty of the total combines by root-sum-square:

$$U_{\text{total}} = \frac{\sqrt{\sum_{i}\left(U_i \cdot E_i\right)^2}}{\sum_{i} E_i}$$

An emissions-weighted data-quality score summarizes how much of the inventory rests on weak evidence:

$$DQ = \frac{\sum_i E_i \cdot q_i}{\sum_i E_i}$$

where $q_i$ is a numeric method-quality rating (1 best, 4 worst in the worked example).

Assurance providers set materiality as a threshold against which misstatements are judged. Practice varies by provider and engagement; 5% of the reported figure is a common planning convention [Inference]. Performance materiality is set below overall materiality (the example uses 75%) to leave headroom for undetected misstatements.

For testing a control with zero expected deviations, the attribute-sampling size at confidence $c$ and tolerable deviation rate $p_t$ is approximately:

$$n = \left\lceil \frac{\ln(1-c)}{\ln(1-p_t)} \right\rceil$$

At $c = 0.95$ and $p_t = 0.05$, this gives $n = 59$.

### Worked Example: Three-Tier Category 1 Inventory

A manufacturer has eight supplier records across three tiers. The script computes tier and method shares, combined uncertainty, a data-quality score, materiality thresholds, and control-test sample sizes.

**Example**

```python
import math
from collections import defaultdict

# Method quality scale: 1 = best (verified supplier-specific) ... 4 = weakest (spend-based)
records = [
    # id,   tier, method,                 tCO2e, rel_unc(95% half-width), dq
    ("S01", 1, "supplier_verified",       4200, 0.05, 1),
    ("S02", 1, "supplier_self_declared",  3100, 0.15, 2),
    ("S03", 1, "average_data",            2600, 0.30, 3),
    ("S04", 2, "supplier_self_declared",  1500, 0.20, 2),
    ("S05", 2, "average_data",            2200, 0.35, 3),
    ("S06", 2, "spend_based",             1900, 0.50, 4),
    ("S07", 3, "spend_based",             3400, 0.60, 4),
    ("S08", 3, "spend_based",             1100, 0.60, 4),
]

total = sum(r[3] for r in records)
# Root-sum-square propagation for independent additive terms
abs_unc = math.sqrt(sum((r[3] * r[4]) ** 2 for r in records))
rel_unc_total = abs_unc / total
dq_weighted = sum(r[3] * r[5] for r in records) / total

by_tier, by_method = defaultdict(float), defaultdict(float)
for _id, tier, method, e, u, dq in records:
    by_tier[tier] += e
    by_method[method] += e

print(f"Total Cat 1 inventory: {total:,.0f} tCO2e")
print(f"Combined uncertainty (95% CI, RSS): +/-{abs_unc:,.0f} tCO2e (+/-{rel_unc_total:.1%})")
print(f"Emissions-weighted data-quality score: {dq_weighted:.2f} (1 best, 4 worst)")
print("\nShare by tier:")
for t in sorted(by_tier):
    print(f"  Tier {t}: {by_tier[t]:>7,.0f} tCO2e  ({by_tier[t]/total:.1%})")
print("\nShare by method:")
for m, e in sorted(by_method.items(), key=lambda kv: -kv[1]):
    print(f"  {m:<24}{e:>7,.0f} tCO2e  ({e/total:.1%})")

verified = by_method["supplier_verified"]
primary = verified + by_method["supplier_self_declared"]
print(f"\nVerified supplier-specific coverage: {verified/total:.1%}")
print(f"Primary-data coverage (verified + self-declared): {primary/total:.1%}")

# Overall materiality at 5% of total, performance materiality at 75% of overall
overall_m = 0.05 * total
perf_m = 0.75 * overall_m
print(f"\nOverall materiality (5% of total): {overall_m:,.0f} tCO2e")
print(f"Performance materiality (75%):     {perf_m:,.0f} tCO2e")
flag = [r[0] for r in records if r[3] * r[4] > perf_m]
print(f"Records whose uncertainty alone exceeds performance materiality: {flag}")

# Attribute-sampling size for zero expected deviations
def sample_size(confidence, tolerable_rate):
    return math.ceil(math.log(1 - confidence) / math.log(1 - tolerable_rate))
for c, p in [(0.90, 0.10), (0.95, 0.05), (0.95, 0.10)]:
    print(f"Controls test sample: confidence={c:.0%}, tolerable deviation={p:.0%} -> n={sample_size(c,p)}")
```

**Output**

```text
Total Cat 1 inventory: 20,000 tCO2e
Combined uncertainty (95% CI, RSS): +/-2,655 tCO2e (+/-13.3%)
Emissions-weighted data-quality score: 2.67 (1 best, 4 worst)

Share by tier:
  Tier 1:   9,900 tCO2e  (49.5%)
  Tier 2:   5,600 tCO2e  (28.0%)
  Tier 3:   4,500 tCO2e  (22.5%)

Share by method:
  spend_based               6,400 tCO2e  (32.0%)
  average_data              4,800 tCO2e  (24.0%)
  supplier_self_declared    4,600 tCO2e  (23.0%)
  supplier_verified         4,200 tCO2e  (21.0%)

Verified supplier-specific coverage: 21.0%
Primary-data coverage (verified + self-declared): 44.0%

Overall materiality (5% of total): 1,000 tCO2e
Performance materiality (75%):     750 tCO2e
Records whose uncertainty alone exceeds performance materiality: ['S03', 'S05', 'S06', 'S07']
Controls test sample: confidence=90%, tolerable deviation=10% -> n=22
Controls test sample: confidence=95%, tolerable deviation=5% -> n=59
Controls test sample: confidence=95%, tolerable deviation=10% -> n=29
```

**Interpretation**

- Only 21% of the inventory rests on verified supplier-specific data, and 56% rests on average-data or spend-based estimates.
- The headline ±13.3% combined uncertainty exceeds the assumed 5% materiality, which is normal for Scope 3 and is why disclosure of methods and uncertainty matters as much as the number.
- Four records carry uncertainty larger than performance materiality, so an assurance provider will focus on evaluating the estimation basis for those rather than trying to re-measure them.
- Moving S03 and S06 (Tier 1 and Tier 2 average or spend-based) to supplier-specific data is the highest-value improvement for both accuracy and assurability.

### Assurance Fundamentals

**Engagement elements.** A sustainability assurance engagement involves three parties (the practitioner, the responsible party, and the intended users), an underlying subject matter, suitable criteria, sufficient appropriate evidence, and a written report.

**Limited versus reasonable assurance**

| Dimension | Limited assurance | Reasonable assurance |
| --- | --- | --- |
| Objective | Reduce risk to an acceptable level, higher than for reasonable assurance | Reduce risk to a low acceptable level |
| Evidence gathering | Primarily inquiry, analytical procedures, limited testing | Substantive testing, control testing, corroboration |
| Conclusion form | Negative ("nothing came to our attention that...") | Positive opinion ("in our opinion, ... is prepared in accordance with...") |
| Typical use | Initial regimes, broad-scope reports | Mature metrics, financial-style rigor |
| Relative effort and cost | Lower | Higher |

**Standards**

- ISSA 5000: IAASB's general-requirements standard for sustainability assurance across topics, criteria, and levels of assurance.
- ISAE 3000 (Revised) and ISAE 3410: the standards historically used for non-financial assurance and GHG statements; their applicability to sustainability engagements ends where ISSA 5000 is adopted and effective (see the regulatory status for dates).
- ISO 14064-3: specification for validation and verification of GHG statements; ISO 14065 sets requirements for the bodies performing it.
- AA1000AS v3: assurance standard based on inclusivity, materiality, responsiveness, and impact principles.
- IESBA ethics provisions for sustainability assurance: independence and professional-ethics requirements, with value-chain provisions on a later effective date.
- Jurisdiction-specific standards: for example the UK's ISSA (UK) 5000, Canada's CSSA 5000, and US attestation standards.

**Practitioner conclusions.** Reports are typically unmodified, qualified, adverse, or a disclaimer of conclusion. A scope limitation (for example, no access to supplier evidence) can lead to a qualified or disclaimed conclusion on the affected disclosure.

### How Assurance Works on Value Chain Information

Practitioners generally cannot inspect Tier 2+ operations. Assurance on value-chain data therefore leans on the reporting entity's own arrangements.

| Procedure | What the practitioner examines | Tier focus |
| --- | --- | --- |
| Boundary and completeness review | Whether all material suppliers, categories, and exclusions are identified and justified | All tiers |
| Methodology evaluation | Calculation approach, allocation keys, emission factor sources and versions | All tiers |
| Supplier data testing | Reconciliation of supplier-provided quantities to purchase records and supporting documents | Tier 1 |
| Control testing | Onboarding checks, validation rules, change control, reconciliation, review sign-offs | Tier 0 controls over all tiers |
| Estimate evaluation | Reasonableness of spend-based and extrapolated values; sensitivity to key assumptions | Tier 2, Tier 3+ |
| Reliance on third-party verification | Competence, independence, and scope of any supplier-level verifier | Tier 1, Tier 2 |
| Analytical procedures | Year-on-year, per-unit, and peer-benchmark trends; outlier investigation | All tiers |
| Disclosure review | Whether limitations, uncertainty, and estimation methods are described fairly | All tiers |

### Internal Control over Sustainability Reporting

Assurance quality is bounded by control quality. The COSO internal control framework has been adapted for sustainability data in COSO's guidance on internal control over sustainability reporting. Typical controls for tiered supply chain data:

| Control objective | Example control |
| --- | --- |
| Completeness | Supplier master list reconciled to the procurement ledger; coverage ratio tracked per category |
| Accuracy | Automated unit and range validation on ingestion; maker-checker review on manual overrides |
| Cut-off | Defined reporting period; locked data once the period closes |
| Valid sourcing | Required supporting document per supplier submission; supplier attestation with named signatory |
| Methodology governance | Versioned emission factor library with change approval and impact analysis |
| Consistency | Recalculation policy for base-year and boundary changes; restatement log |
| Access and integrity | Role-based access, audit trails, no silent edits to submitted supplier values |
| Oversight | Three-lines model: operational owners, sustainability controllers or risk, internal audit |

### Evidence Architecture

Evidence strength differs by type; assurance providers weight it accordingly.

| Evidence type | Example | Relative strength |
| --- | --- | --- |
| Directly observed or metered | Utility meter reading, fuel invoices | Strongest |
| Third-party verified supplier data | ISO 14064-3 verification statement; verified PCF | Strong |
| Supplier-calculated with documentation | PCF with a methodology statement and data sources | Moderate |
| Supplier self-declared without support | Questionnaire answer | Weak |
| Modelled or extrapolated | Average-data, spend-based | Weakest (requires disclosure of method and uncertainty) |

**Evidence record schema.** Each submitted data point should carry enough metadata to be traced and re-performed.

```json
{
  "record_id": "EV-2026-004211",
  "reporting_period": "2026-01-01/2026-12-31",
  "supplier_id": "SUP-0457",
  "tier": 1,
  "scope3_category": 1,
  "quantity": { "value": 18500, "unit": "kg" },
  "emission_factor": { "source": "supplier PCF", "value": 2.31, "unit": "kgCO2e/kg" },
  "emissions_tco2e": 42.7,
  "method": "supplier_specific",
  "verification": { "status": "third_party_verified", "standard": "ISO 14064-3", "verifier": "accredited-body-name" },
  "supporting_documents": ["sha256:9f2c...", "sha256:41ab..."],
  "submitted_by": "supplier-sustainability-lead",
  "submitted_at": "2027-02-11T09:32:00Z"
}
```

**Tamper-evident logging.** Chaining hashes across records makes silent edits detectable.

```python
import hashlib, json

def seal(record: dict, prev_hash: str) -> dict:
    body = json.dumps(record, sort_keys=True, separators=(",", ":"))
    digest = hashlib.sha256((prev_hash + body).encode()).hexdigest()
    return {**record, "prev_hash": prev_hash, "hash": digest}
```

Behavior depends on how records are serialized and stored; the chain only protects integrity if the log itself is write-restricted and independently backed up.

### Materiality and Boundary Setting in Supply Chains

- **Double materiality** (ESRS) assesses both how sustainability matters affect the entity financially and how the entity affects people and the environment. Value-chain impacts feed the second dimension.
- **Financial materiality** (IFRS S1/S2) limits disclosure to information that could reasonably affect investor decisions, which still often includes Scope 3 where it is a major driver of transition risk.
- **Boundary documentation** should record which tiers and categories are in scope, the thresholds used (spend share, emissions share, or influence), and justifications for each exclusion. The proposed GHG Protocol revision shows the direction of travel: quantified justification of exclusions rather than qualitative statements.
- **Estimation when data is unavailable.** Both ESRS and the GHG Protocol allow reasonable estimates for value-chain data, provided the entity discloses the basis and uncertainty. An estimate with a documented method is assurable; an undocumented gap is not.

### Digital Reporting and Machine Readability

Reports are increasingly filed as tagged, machine-readable documents. Where digital tagging applies (for example EU ESRS reporting), the taxonomy tags themselves become part of what is assured: mis-tagged values or units are a reportable control deficiency. Design the disclosure pipeline so each tagged fact links back to its calculation record and evidence record.

### Assurance Readiness Roadmap

| Phase | Activities | Outputs |
| --- | --- | --- |
| 1. Scope and criteria | Identify applicable regimes; set organizational and value-chain boundary; select criteria | Reporting basis document |
| 2. Gap assessment | Map data flows by tier; rate data quality; assess control design | Gap register with owners |
| 3. Control build | Implement validation, versioned factors, supplier attestation, review workflows | Control matrix and procedures |
| 4. Supplier program | Segment suppliers; flow down contract terms; stage data requests by materiality | Supplier engagement plan |
| 5. Dry run | Internal or pre-assurance review on a prior period | Findings and remediation plan |
| 6. First engagement | Limited assurance on a defined subset (for example Scope 1 and 2), then expand scope | Assurance report |
| 7. Maturity | Move metrics from estimates to primary data; consider higher assurance where required or valuable | Improvement roadmap |

### Common Pitfalls

- Treating Scope 3 spend-based figures as precise: always disclose method and uncertainty.
- Changing emission factor versions or boundaries mid-period without a restatement policy.
- Letting suppliers overwrite submitted values without an audit trail.
- Over-requesting data from smaller suppliers that are outside mandatory scope, creating low-quality submissions.
- Assuming a supplier's certification covers the same boundary and period as the figure reported.
- Starting assurance preparation after the reporting period ends instead of building controls during the period.
- Applying a single regime's assumptions to multiple jurisdictions without mapping differences in scope, timing, and assurance level.

### Conclusion

Credible sustainability reporting in a tiered supply chain depends on a data and control architecture that delivers evidence upward from each tier, together with disclosure of the limits of that evidence. Assurance does not remove estimation, but it tests whether estimates are reasonable, documented, and honestly disclosed. Regulatory dates and assurance requirements change frequently, so verify current status against primary sources when planning.

**Key Points**

- Tier structure determines evidence availability; assurance on deep tiers focuses on controls and estimates.
- Limited assurance is the near-term baseline in the EU, and California requires it for Scope 1 and 2 from 2027 reporting, with higher levels previewed for later years.
- ISSA 5000 is the emerging global assurance baseline, with jurisdictional adoption dates varying.
- Data quality, coverage, and uncertainty are quantifiable and should be reported, not only the point estimate.
- Controls, versioned methodologies, and tamper-evident evidence are what make a number assurable.

**Related Topics**

- Scope 3 category-level accounting methods and allocation rules
- Product carbon footprint (PCF) exchange standards and data spaces
- Double materiality assessment methodology
- Supply chain due diligence and CSDDD obligations
- Digital Product Passport and EU CBAM embedded-emissions verification
- Science-based target setting and Scope 3 target validation
- ESRS and IFRS S2 interoperability mapping
- Internal control frameworks for sustainability data (COSO ICSR)
- Supplier engagement programs and tier mapping techniques
- Carbon credit and offset claims assurance