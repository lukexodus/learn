## Carbon Accounting and ESG Software Landscape


### Purpose and Scope

Carbon accounting and ESG software is the class of platforms that collect operational and financial data, convert it into greenhouse gas (GHG) emissions and other sustainability metrics, manage audit evidence, and produce disclosures for regulators, investors, and customers. The category covers three overlapping jobs that vendors bundle in different proportions:

- **Carbon accounting:** quantify Scope 1, 2, and 3 emissions from activity data and emission factors.
- **ESG data management and reporting:** collect non-carbon metrics (energy, water, waste, workforce, governance), map them to frameworks, and publish.
- **Sustainability performance management:** set targets, model decarbonization pathways, and track initiatives.

**Refresher: GHG Protocol scopes.** The GHG Protocol Corporate Standard divides an organization's emissions into Scope 1 (direct emissions from owned or controlled sources), Scope 2 (indirect emissions from purchased electricity, steam, heat, and cooling), and Scope 3 (all other value-chain emissions, split into 15 categories). Nearly every platform in this landscape is organized around this taxonomy.

**Key Points**

- The category is moving from standalone sustainability-team tooling toward finance-grade systems with audit trails, controls, and ERP integration.
- Regulation is the main demand driver, but regulatory timelines in 2026 are unstable (see the regulatory section), so platforms need configurable framework mappings rather than hard-coded ones.
- Differentiation is mostly in data ingestion, emission-factor governance, Scope 3 methodology depth, and assurance readiness, not in the arithmetic itself.

---

### Calculation Fundamentals

Understanding what platforms compute is the basis for evaluating them.

**Core activity-based equation**

$$E_{CO_2e} = \sum_{g} \left( A \times EF_{g} \times GWP_{g} \right)$$

where $A$ is activity data (for example kWh, litres, tonne-km), $EF_g$ is the emission factor for gas $g$ per unit of activity, and $GWP_g$ is the global warming potential of that gas over a chosen time horizon (typically 100 years) from a specified IPCC assessment report. Many factor databases publish a pre-aggregated $kgCO_2e$ per unit, which collapses the sum into $E = A \times EF_{CO_2e}$.

**Spend-based (economic input-output) estimation**

$$E = S \times EF_{spend}$$

where $S$ is spend in a currency and $EF_{spend}$ is in $kgCO_2e$ per currency unit for a given sector and base year. This is low-effort but coarse, and it is sensitive to inflation adjustment and currency conversion.

**Scope 2 dual reporting**

- **Location-based:** grid-average emission factor for the region where electricity is consumed.
- **Market-based:** factors tied to contractual instruments (supplier-specific rates, energy attribute certificates, power purchase agreements), with a residual-mix factor for uncontracted consumption.

Platforms must hold both results simultaneously and must label which method a disclosure uses.

**Uncertainty aggregation (simplified, independent sources)**

$$U_{total} = \frac{\sqrt{\sum_{i} \left( U_i \, E_i \right)^2}}{\sum_{i} E_i}$$

where $U_i$ is the relative uncertainty of source $i$ and $E_i$ its emissions. Independence is a simplifying assumption; correlated factors require more rigorous treatment.

**Example**

Illustrative figures only (not real factors):

| Line item | Activity | Factor | Result |
| --- | --- | --- | --- |
| Purchased electricity (location-based) | 120,000 kWh | 0.45 kgCO2e/kWh | 54,000 kgCO2e = 54.0 tCO2e |
| Purchased services (spend-based) | USD 50,000 | 0.35 kgCO2e/USD | 17,500 kgCO2e = 17.5 tCO2e |
| Business travel, air (distance-based) | 80,000 passenger-km | 0.15 kgCO2e/pkm | 12,000 kgCO2e = 12.0 tCO2e |
| **Total** |  |  | **83.5 tCO2e** |

**Key Points**

- Switching GWP basis (for example IPCC AR5 to AR6) changes reported CO2e for methane- and nitrous-oxide-heavy sources, so the GWP basis must be versioned alongside each factor.
- A platform that cannot show which factor, version, and GWP basis produced a number is not audit-ready.

---

### Landscape Taxonomy

(svg_diagram) The diagram below groups the market by functional layer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" font-family="Arial, Helvetica, sans-serif">
<text x="380" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#1f2937">Carbon Accounting and ESG Software Layers (svg_diagram)</text>
<rect x="20" y="44" width="720" height="62" rx="8" fill="#e0f2fe" stroke="#0369a1" />
<text x="380" y="68" font-size="14" font-weight="bold" text-anchor="middle" fill="#0c4a6e">Disclosure and Assurance Layer</text>
<text x="380" y="90" font-size="12" text-anchor="middle" fill="#0c4a6e">Framework mapping (ESRS, ISSB, GRI, CDP) · Digital tagging · Workflow and sign-off · Auditor access</text>
<rect x="20" y="116" width="720" height="62" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="380" y="140" font-size="14" font-weight="bold" text-anchor="middle" fill="#14532d">Performance Management Layer</text>
<text x="380" y="162" font-size="12" text-anchor="middle" fill="#14532d">Targets · Scenario modelling · Reduction initiatives · Supplier engagement</text>
<rect x="20" y="188" width="720" height="62" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="380" y="212" font-size="14" font-weight="bold" text-anchor="middle" fill="#713f12">Calculation and Methodology Layer</text>
<text x="380" y="234" font-size="12" text-anchor="middle" fill="#713f12">Emission factor library · Scope 1/2/3 engine · Uncertainty · Versioning and lineage</text>
<rect x="20" y="260" width="720" height="62" rx="8" fill="#fae8ff" stroke="#a21caf" />
<text x="380" y="284" font-size="14" font-weight="bold" text-anchor="middle" fill="#701a75">Data Ingestion Layer</text>
<text x="380" y="306" font-size="12" text-anchor="middle" fill="#701a75">ERP and finance · Utility data · Travel · Procurement · Meters and IoT · Supplier portals</text>
<rect x="20" y="332" width="720" height="52" rx="8" fill="#f3f4f6" stroke="#4b5563" />
<text x="380" y="354" font-size="14" font-weight="bold" text-anchor="middle" fill="#1f2937">Cross-cutting: Identity · Access control · Audit log · APIs · Data residency</text>
<text x="380" y="373" font-size="12" text-anchor="middle" fill="#1f2937">Vendors typically span two or three layers rather than all five</text>
</svg>

---

### Vendor Segments and Representative Platforms

Vendor names below are representative, not exhaustive, and positioning changes quickly through funding, acquisitions, and product repackaging. [Inference] Consolidation between carbon-native vendors and broader ESG, finance, or ERP suites is likely to continue, but this is a market prediction rather than an established fact. Verify current ownership and product status directly with each vendor.

| Segment | Typical strengths | Representative platforms |
| --- | --- | --- |
| Enterprise carbon-native platforms | Scope 3 depth, factor governance, audit trails, finance-team positioning | Watershed, Persefoni, Sweep, Normative |
| SME and mid-market carbon tools | Fast onboarding, guided data entry, lower cost | Greenly, Plan A, Emitwise, Dcycle |
| ERP and enterprise-suite sustainability modules | Native access to transactional data, existing procurement and security | SAP sustainability products, Salesforce Net Zero Cloud, Microsoft Cloud for Sustainability, IBM Envizi |
| ESG reporting and disclosure management | Multi-framework mapping, workflow, digital tagging, assurance support | Workiva, Novisto, Diligent, Wolters Kluwer Enablon |
| Carbon calculation APIs and developer tooling | Embeddable factor lookup and calculation for custom products | Climatiq and similar APIs |
| Life-cycle assessment (LCA) and product footprint tools | Product carbon footprints, process-level inventories | SimaPro, openLCA, Sphera |
| Financed-emissions and portfolio tools | Attribution of investee emissions per the PCAF methodology | Persefoni, Sweep, and specialist financial-sector vendors |

Independent analyst reports and vendor marketing both name Watershed and Sweep among the 2026 leaders in the Verdantix Green Quadrant for enterprise carbon management. Sweep and Watershed each cite a Leader placement in that 2026 evaluation. Treat this as vendor-reported unless you review the analyst report directly. [sweep](https://www.sweep.net/blog/persefoni-alternatives)[dupple](https://dupple.com/learn/best-carbon-accounting-software)

**Market sizing caution.** One published analyst estimate values the global carbon accounting software market at roughly USD 13 billion in 2026, growing at about 22 percent annually through 2033. [Unverified] Market-size figures in this sector vary widely depending on how a report defines the category, so do not treat any single number as authoritative. [coherentmi](https://www.coherentmi.com/industry-reports/carbon-accounting-software-market)

**Pricing caution.** [Unverified] Secondary buyer guides report enterprise pricing in the tens to hundreds of thousands of USD per year and describe at least one vendor tier as free. One buyer's guide describes a free Persefoni tier and an enterprise Watershed range of roughly USD 50,000 to 250,000 or more per year. Confirm against current vendor pricing pages and quotes. [dupple](https://dupple.com/learn/best-carbon-accounting-software)

---

### Reference Architecture

```mermaid
flowchart LR
    subgraph SRC["Sources"]
        ERP["ERP and Finance"]
        UTIL["Utility and Meter Data"]
        TRAVEL["Travel and Logistics"]
        SUP["Supplier Data"]
    end
    subgraph ING["Ingestion"]
        CONN["Connectors and File Import"]
        VALID["Validation and Normalization"]
    end
    subgraph CALC["Calculation"]
        MAP["Activity to Factor Mapping"]
        EFLIB["Versioned Factor Library"]
        ENGINE["Calculation Engine"]
    end
    subgraph GOV["Governance"]
        LINEAGE["Lineage and Audit Log"]
        APPROVE["Review and Approval Workflow"]
    end
    subgraph OUT["Outputs"]
        REPORT["Framework Reports"]
        DASH["Dashboards and Targets"]
        ASSURE["Assurance Evidence Pack"]
        API["APIs and Exports"]
    end
    ERP --> CONN
    UTIL --> CONN
    TRAVEL --> CONN
    SUP --> CONN
    CONN --> VALID
    VALID --> MAP
    EFLIB --> MAP
    MAP --> ENGINE
    ENGINE --> LINEAGE
    LINEAGE --> APPROVE
    APPROVE --> REPORT
    APPROVE --> DASH
    APPROVE --> ASSURE
    ENGINE --> API
```

**Key architectural properties to look for**

- **Immutable lineage:** every reported number traces to source records, a specific factor version, a GWP basis, and the user or process that approved it.
- **Period locking:** approved reporting periods are frozen so later factor updates do not silently restate prior disclosures.
- **Restatement support:** when recalculation is needed (methodology change, boundary change, error correction), the system keeps both original and restated values with reasons.
- **Separation of metric and framework:** data points are stored once and mapped to multiple frameworks, so a regulatory change updates mappings rather than data.

---

### Regulatory Drivers Shaping Requirements

Regulatory facts below were checked against search results as of 6 October 2026. Several items are still moving, so confirm current status with primary sources before relying on them.

#### EU: CSRD after the Omnibus I simplification

- Directive (EU) 2026/470, the Omnibus I amendment package, entered into force on 18 March 2026, raising application thresholds for the CSRD and CSDDD. [kslaw](https://www.kslaw.com/Insights/Articles/simplification-of-eu-sustainability-legislation-omnibus-package-set-to-enter-into-force)
- The directive removes the Commission's power to adopt sector-specific ESRS and removes the obligation to adopt a climate transition plan. [kslaw](https://www.kslaw.com/Insights/Articles/simplification-of-eu-sustainability-legislation-omnibus-package-set-to-enter-into-force)
- The Commission adopted revised ESRS following a feedback period that ended 3 June 2026, applying to companies above 1,000 employees and EUR 450 million net turnover. [kpmg](https://kpmg.com/be/en/insights/sustainability/revised-esrs-now-final.html)
- Simplified ESRS are expected to apply from financial year 2027, with voluntary early adoption possible for financial year 2026. [dcycle](https://dcycle.io/blog/csrd-reporting-timeline-post-omnibus/)
- Companies in the first reporting wave must still report in 2026 on financial year 2025 even if they fall below the new thresholds, subject to Member State options. [thommessen](https://www.thommessen.no/en/sustainability/database/regulation/corporate-sustainable-reporting-directive)

**Implication for software.** Platforms must support both original-ESRS and revised-ESRS datapoint sets in parallel during the transition, and a materially smaller in-scope population changes which buyers need enterprise-grade tooling. [Inference] Companies that fall out of mandatory scope may still collect data because customers and lenders request it, but the extent of that value-chain pull is not established.

#### United States: California SB 253 and SB 261

- SB 253 applies to US-based entities doing business in California above USD 1 billion in revenue, and SB 261 to those above USD 500 million. [watershed](https://watershed.com/de/blog/california-ccdaa-a-guide-for-companies)
- CARB moved the first Scope 1 and Scope 2 reporting deadline from 10 August to 10 November 2026. [akingump](https://www.akingump.com/en/insights/blogs/speaking-sustainability/carb-previews-next-phase-of-sb-253-insights-from-the-latest-public-workshop)
- CARB's proposed modified regulation text confirms Scope 3 reporting is not required in 2026 and is expected to begin in 2027, with enforcement discretion for good-faith first-year efforts. Because that text was still a proposal when the source was published, verify the adopted version. [debevoise](https://www.debevoise.com/insights/publications/2026/08/carb-clarifies-initial-sb-253-regulations)
- No assurance is required for the first filing, and limited assurance becomes mandatory from 2027. [watershed](https://watershed.com/de/blog/california-ccdaa-a-guide-for-companies)

**Implication for software.** Assurance-ready lineage and Scope 3 category coverage matter even before they are legally required, because they are required from 2027.

#### GHG Protocol Scope 2 revision

- The Scope 2 public consultation opened on 20 October 2025 and ran to 31 January 2026. [onestopesg](https://onestopesg.com/esg-resources/ghg-protocol-scope-2-revision)
- Proposed changes include hourly matching of energy attribute certificates to consumption and stronger deliverability requirements. Of 909 respondents on hourly matching, 70 percent expressed little or no support. [onestopesg](https://onestopesg.com/esg-resources/ghg-protocol-scope-2-revision)
- A final standard is targeted for 2027, with implementation potentially in 2028, and further consultation is expected. [environenergy](https://environenergy.com/?p=4884)

**Implication for software.** If hourly matching is adopted in any form, platforms need hourly consumption ingestion and hourly residual-mix or grid factors. [Inference] Vendors that already store interval data will be better positioned, but final requirements are not settled.

#### Other frameworks to map

- **ISSB (IFRS S1 and S2):** a global baseline for investor-focused sustainability and climate disclosure, which jurisdictions adopt or reference with local modifications.
- **CDP, GRI, SBTi:** voluntary but widely requested disclosure and target-validation programs.
- **PCAF:** the standard methodology for financed emissions in financial institutions.

**Key Points**

- Build for framework change: store canonical metrics once and treat framework mappings as versioned configuration.
- Treat all deadlines as provisional until confirmed in the regulator's current text.

---

### Evaluation Framework

A defensible vendor selection uses weighted, evidence-based criteria rather than demos alone.

**Weighted scoring model**

$$S_v = \sum_{k=1}^{n} w_k \, s_{v,k}, \qquad \sum_{k=1}^{n} w_k = 1$$

where $S_v$ is the total score for vendor $v$, $w_k$ the weight of criterion $k$, and $s_{v,k}$ the vendor's score (for example 0 to 5) on that criterion.

**Suggested criteria**

| Criterion | What to verify |
| --- | --- |
| Calculation transparency | Factor source, version, GWP basis, and formula visible per result |
| Factor governance | Update cadence, regional coverage, ability to add custom or supplier-specific factors |
| Scope 3 coverage | Which of the 15 categories are supported, and which method tiers (spend-based, average-data, supplier-specific) |
| Data ingestion | Native ERP connectors, file templates, API, data-quality flags |
| Audit readiness | Immutable log, period locking, evidence attachments, auditor roles |
| Reporting breadth | Framework mappings, version currency, digital tagging export |
| Integration and openness | REST or GraphQL API, bulk export, data portability on exit |
| Security and residency | Certifications, hosting regions, role-based access, single sign-on |
| Total cost | Licence, implementation, data-connector, and consulting fees |
| Vendor viability | Funding, customer base, roadmap, ownership stability |

**Example**

Weights of 0.20 (transparency), 0.15 (Scope 3), 0.15 (audit readiness), 0.15 (ingestion), 0.10 (reporting), 0.10 (openness), 0.10 (cost), 0.05 (security), applied to scores of 4, 3, 5, 4, 3, 4, 2, 5 gives:

$$S_v = 0.20(4) + 0.15(3) + 0.15(5) + 0.15(4) + 0.10(3) + 0.10(4) + 0.10(2) + 0.05(5) = 3.75$$

**Pilot test design.** Run each shortlisted platform on the same slice of real data (one site's energy plus one procurement category) and compare results, time-to-first-number, number of manual corrections, and whether an independent reviewer can reproduce the figures from the evidence pack.

---

### Emission Factor and Methodology Governance

The factor library is the most consequential and least visible part of any platform.

**Common factor source families**

- **National and regional government datasets:** for example the UK government's GHG conversion factors and the US EPA emission factor hub.
- **Commercial LCA databases:** such as ecoinvent, with licensing and redistribution limits.
- **Environmentally extended input-output databases:** for spend-based Scope 3, including EXIOBASE and USEEIO.
- **Grid and residual-mix data:** from the International Energy Agency and regional publishers.
- **Supplier-specific or product-specific data:** product carbon footprints exchanged between companies.

**Governance checklist**

- Record source, publication year, geography, unit, and GWP basis for every factor.
- Define a factor hierarchy (supplier-specific over regional average over global average) and log which tier was used.
- Handle currency and inflation consistently for spend-based factors.
- Schedule periodic factor refreshes, and decide whether past periods are restated or locked.
- Keep a data-quality score per line so reviewers can prioritize improvement.

---

### Interoperability and Data Exchange

- **PACT (Partnership for Carbon Transparency) data model:** a WBCSD-led technical specification for exchanging product carbon footprints between companies and systems, intended to reduce manual supplier questionnaires.
- **Digital tagging:** structured tagging of sustainability statements in machine-readable form (an XBRL-family approach) is part of the EU reporting design. Confirm which platforms export the required taxonomy.
- **APIs and bulk export:** ensure raw inputs, factors, results, and lineage are all exportable so migrating between vendors does not lose audit history.
- **Assurance standards:** limited and reasonable assurance engagements on GHG statements typically reference ISAE 3410 or ISO 14064-3, and broader sustainability assurance standards continue to develop. Check which standard your assurer uses and whether the platform produces its evidence format.

---

### Build, Buy, or Hybrid

| Approach | Fits when | Risks |
| --- | --- | --- |
| Buy a specialist platform | Many sites, Scope 3 needed, assurance expected | Cost, lock-in, opaque factor choices |
| Extend ERP vendor module | Single ERP landscape, strong IT team | Methodology depth may lag specialists |
| Build in-house | Unusual data sources, strong engineering, small scope | Maintenance burden, factor licensing, audit credibility |
| Hybrid (platform plus calculation API plus warehouse) | Need bespoke pipelines with vendor-grade factors | Integration complexity, split accountability |

**Example: minimal versioned calculation with lineage (TypeScript)**

This illustrates the data-model principle of tying every result to a specific factor version. It is a teaching sketch, not a production calculation engine, and the factor values are placeholders.

```typescript
import { z } from "zod";

const IsoDate = z.string().regex(/^\d{4}-\d{2}-\d{2}$/);

export const EmissionFactor = z.object({
  id: z.string(),
  source: z.string(),
  version: z.string(),
  activityType: z.string(),
  unit: z.string(),
  kgCo2ePerUnit: z.number().nonnegative(),
  gwpBasis: z.enum(["AR5", "AR6"]),
  validFrom: IsoDate,
  validTo: IsoDate.nullable(),
  uncertaintyPct: z.number().min(0).max(100).optional(),
});
export type EmissionFactor = z.infer<typeof EmissionFactor>;

export interface ActivityRecord {
  id: string;
  activityType: string;
  quantity: number;
  unit: string;
  periodDate: string; // YYYY-MM-DD
}

export interface EmissionResult {
  activityId: string;
  factorId: string;
  factorVersion: string;
  gwpBasis: "AR5" | "AR6";
  kgCo2e: number;
  uncertaintyPct?: number;
}

export function calculate(
  activity: ActivityRecord,
  factors: EmissionFactor[],
): EmissionResult {
  const match = factors.find(
    (f) =>
      f.activityType === activity.activityType &&
      f.unit === activity.unit &&
      f.validFrom <= activity.periodDate &&
      (f.validTo === null || f.validTo >= activity.periodDate),
  );
  if (!match) {
    throw new Error(
      `No factor for ${activity.activityType} (${activity.unit}) on ${activity.periodDate}`,
    );
  }
  return {
    activityId: activity.id,
    factorId: match.id,
    factorVersion: match.version,
    gwpBasis: match.gwpBasis,
    kgCo2e: activity.quantity * match.kgCo2ePerUnit,
    uncertaintyPct: match.uncertaintyPct,
  };
}

export function combinedUncertaintyPct(results: EmissionResult[]): number {
  const total = results.reduce((s, r) => s + r.kgCo2e, 0);
  if (total === 0) return 0;
  const variance = results.reduce(
    (s, r) => s + Math.pow(((r.uncertaintyPct ?? 0) / 100) * r.kgCo2e, 2),
    0,
  );
  return (Math.sqrt(variance) / total) * 100;
}
```

**Example: relational skeleton (PostgreSQL)**

```sql
CREATE TABLE emission_factor (
  id            text PRIMARY KEY,
  source        text NOT NULL,
  version       text NOT NULL,
  activity_type text NOT NULL,
  unit          text NOT NULL,
  kg_co2e_per_unit numeric NOT NULL CHECK (kg_co2e_per_unit >= 0),
  gwp_basis     text NOT NULL CHECK (gwp_basis IN ('AR5','AR6')),
  valid_from    date NOT NULL,
  valid_to      date
);

CREATE TABLE emission_result (
  id             bigserial PRIMARY KEY,
  activity_id    text NOT NULL,
  factor_id      text NOT NULL REFERENCES emission_factor(id),
  period_locked  boolean NOT NULL DEFAULT false,
  kg_co2e        numeric NOT NULL,
  approved_by    text,
  approved_at    timestamptz
);
```

Behavior of any real implementation will vary with data volume, factor licensing terms, and the reporting framework in use.

---

### Implementation Roadmap by Digital Maturity

| Stage | Characteristics | Recommended focus |
| --- | --- | --- |
| 1. Ad hoc | Spreadsheets, email data requests | Define organizational boundary, consolidate Scope 1 and 2, document factors and sources |
| 2. Structured | Central workbook or entry tool, owners per data stream | Introduce a managed factor library, review workflow, first spend-based Scope 3 screening |
| 3. Integrated | Automated feeds from ERP and utilities | Platform adoption, period locking, auditor trial run |
| 4. Assured | Limited assurance obtained, controls documented | Supplier-specific data, framework mapping automation |
| 5. Optimized | Finance-grade controls, targets tied to planning | Scenario modelling, reduction initiative tracking, product-level footprints |

**Key Points**

- Fix the organizational boundary and reporting policy first, since software cannot resolve an unclear boundary.
- Begin with Scope 1 and 2 data quality, then use a Scope 3 screening to decide where to invest in primary data.

---

### Common Pitfalls

- **Treating a vendor score as a result:** analyst rankings do not replace testing on your own data.
- **Silent factor updates:** a refresh that changes prior-period results without a restatement record undermines credibility.
- **Spend-based Scope 3 as the end state:** it identifies hotspots but is poorly suited to tracking supplier-driven reductions.
- **Boundary drift:** acquisitions, divestments, and leased assets change the boundary, so consolidation approach (equity share, financial control, operational control) must be explicit.
- **Single-framework hard-coding:** regulations changed materially in 2026, so fixed mappings age quickly.
- **No exit plan:** confirm export of raw data, factors, and lineage before signing.

---

**Conclusion**

The carbon accounting and ESG software landscape is a layered market in which vendors converge on a common promise (Scope 1 to 3 calculation plus multi-framework reporting) while differing in factor governance, Scope 3 depth, audit readiness, and openness. Regulation drives demand but is volatile: EU simplification, California deadline changes, and the pending GHG Protocol Scope 2 revision all affect requirements. The most durable selection strategy prioritizes transparent, versioned calculations, configurable framework mappings, and portable data over feature breadth.

**Related Topics**

- GHG Protocol Corporate Standard and Scope 3 Standard category methods
- Emission factor databases and spend-based versus supplier-specific Scope 3 methods
- ESRS E1 climate datapoints and the ISSB IFRS S2 climate standard
- Assurance of GHG statements (ISAE 3410 and ISO 14064-3)
- PACT product carbon footprint exchange and supplier data engagement
- PCAF financed emissions methodology
- Life-cycle assessment and product carbon footprints (ISO 14040, 14044, 14067)
- Digital tagging and machine-readable sustainability reporting
- Internal controls for sustainability data (ICSR) and data-quality scoring