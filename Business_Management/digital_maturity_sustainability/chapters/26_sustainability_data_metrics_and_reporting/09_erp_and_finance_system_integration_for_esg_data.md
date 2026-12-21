## ERP and Finance System Integration for ESG Data


### Purpose and Scope

An enterprise resource planning (ERP) system is the transactional backbone of an organization. It holds the general ledger, procurement, payables, fixed assets, inventory, production, sales, and often payroll. Integrating ESG (environmental, social, governance) data with ERP and finance systems means sourcing sustainability metrics from these transactional records, applying the same controls used for financial data, and linking sustainability disclosures to the financial statements.

**Refresher: GHG Protocol scopes.** Scope 1 covers direct emissions from owned or controlled sources, Scope 2 covers indirect emissions from purchased electricity, steam, heat, and cooling, and Scope 3 covers all other value-chain emissions in 15 categories (for example purchased goods and services, capital goods, business travel, and use of sold products). Most Scope 3 activity data in the upstream categories originates in procurement and finance systems.

**Why integrate ERP and ESG data**

- **Data origin:** fuel and utility invoices, purchase orders, goods receipts, travel claims, asset registers, and headcount records already exist in ERP. Re-keying them into a separate tool creates errors and weakens traceability.
- **Control environment:** financial data passes through access control, approval workflows, period close, and reconciliation. ESG data that lives in spreadsheets typically lacks these controls.
- **Connectivity requirements:** both the European Sustainability Reporting Standards (ESRS) and the ISSB standards (IFRS S1 and S2) expect sustainability information to be connected to the related financial statements. That is much easier when both draw on a shared organizational structure and master data.
- **Decision-making:** emissions tied to cost centers, products, or projects can be analyzed next to cost and margin.

SAP's own consulting commentary describes the same gap. Financial data is usually highly integrated, controlled, and auditable, while ESG data is often still collected in a decentralized, manual way outside the ERP, and carbon accounting is a central use case for closing that gap (SAP-focused advisory firms describe ERP-based ESG data management as embedding ESG data in existing business processes rather than treating it as a separate tool). [roedl](https://www.roedl.com/insights/nachhaltigkeit-braucht-gute-daten-wie-sap-gestuetztes-esg-datenmanagement-zum-strategischen-vorteil-werden-kann/)

**Key Points**

- ERP integration improves traceability and control, but it does not automatically supply emission factors, supplier-specific data, or Scope 3 methodology. Those still need a calculation layer.
- Finance-system data is a proxy for physical activity, so classification quality (what was bought) determines result quality.

---

### ERP Data Domains That Feed ESG Metrics

| ERP domain | Typical records | ESG metrics supported | Notes |
| --- | --- | --- | --- |
| Procure-to-pay | Purchase orders, goods receipts, vendor invoices, vendor master | Scope 3 categories 1 (purchased goods and services), 2 (capital goods), 4 (upstream transport), 5 (waste) | Quantity data preferred over spend where available |
| Accounts payable and utilities | Fuel, gas, electricity, water invoices | Scope 1 fuels, Scope 2 electricity, water withdrawal | Invoices may lag consumption, so accruals matter |
| Plant maintenance and meters | Meter readings, equipment records | Scope 1 and 2 at site level, energy intensity | Cross-check against invoices |
| Materials and production | Bills of materials, production orders, yield, scrap | Material use, process emissions, waste, product carbon footprints | Requires unit-of-measure discipline |
| Fixed assets | Asset register, capitalization postings | Scope 3 category 2, taxonomy capital expenditure | Capex timing differs from emissions timing |
| Travel and expense | Expense reports, travel bookings | Scope 3 category 6 | Distance and class preferred over spend |
| Order-to-cash | Sales orders, shipments, product volumes | Downstream categories, intensity denominators | Revenue is the most common intensity denominator |
| HR and payroll | Headcount, hires, leavers, training, absence, pay | Workforce metrics, diversity, pay ratios, safety rates | Personal data: apply privacy controls and aggregate |
| General ledger and controlling | Accounts, cost centers, profit centers, segments | Organizational boundary, financial linkage, taxonomy KPIs | Foundation for reconciliation |
| Treasury | Loans, instruments | Sustainability-linked financing KPIs | Specialized, often manual |

---

### Integration Architecture Patterns

| Pattern | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Batch extract to warehouse or lakehouse | Scheduled extraction of ERP tables or views into an analytics store | Simple, decoupled, supports history | Latency, requires extraction logic maintenance |
| API or OData pull | Incremental pulls via ERP-published interfaces | Controlled, vendor-supported | Rate limits, schema changes, pagination logic |
| Change data capture or events | Stream of row-level changes | Near real time, efficient | Higher engineering and operational complexity |
| Native ERP module | Sustainability functions run inside the ERP landscape | Shared master data, security, close calendar | Coupled to one vendor's roadmap |
| Ledger-based carbon accounting | Carbon quantities posted and allocated using accounting constructs | Strong controls and traceability | Newer practice, requires finance and sustainability co-ownership |
| Integration platform or middleware | Connectors and orchestration between ERP and ESG tools | Reusable connectors, monitoring | Added licence and platform dependency |
| File-based exchange | CSV or Excel templates exchanged on a schedule | Lowest barrier to start | Weak lineage, high manual risk |

**Vendor-specific context (verify current product status before design decisions).**

- SAP positions SAP Sustainability Control Tower as a place to centralize carbon data for reporting, compliance, and targets and to calculate corporate carbon footprints, SAP Sustainability Footprint Management for ERP-centric corporate and product carbon footprints, and SAP Sustainability Data Exchange for sharing carbon data across supply chains (SAP's product page lists Control Tower, Footprint Management, Data Exchange, and Green Ledger as complementary components). [sap](https://www.sap.com/mena/products/sustainability/carbon-accounting.html)
- SAP describes Green Ledger as an accounting layer for carbon that applies double-entry principles to emissions and integrates with cloud ERP finance through SAP Business Technology Platform, so carbon can be imported, posted, allocated, and analyzed with finance-style discipline (per SAP's announcement of its IDC MarketScape placement). An SAP user-group deck lists integration guides for S/4HANA Cloud, S/4HANA, and Datasphere, and notes that Control Tower integration was planned but not in the general availability version at the time of that document (per that deck). [Unverified] Current availability of that integration should be confirmed with SAP. [sap](https://news.sap.com/?p=242354)[sap](https://assets.dm.ux.sap.com/sap-user-groups/pdfs/250128_deep_dive_from_carbon_counting_to_carbon_accounting_with_sap.pdf)
- Microsoft's reference architecture for Cloud for Sustainability describes ingesting ESG data from business systems, sensors, and external datasets into a standardized ESG data estate in Microsoft Fabric, with Power BI templates aligned to frameworks such as CSRD (per Microsoft Learn's architecture overview). [microsoft](https://learn.microsoft.com/en-us/industry/well-architected/sustainability/sustainability-architecture-overview)
- Other ERP, human-capital, and financial-planning vendors offer sustainability modules or partner connectors. Capabilities differ widely, so evaluate each against the control and lineage requirements below.

```mermaid
flowchart LR
    subgraph ERP["ERP and Finance Systems"]
        GL["General Ledger and Controlling"]
        P2P["Procure-to-Pay"]
        AP["Accounts Payable and Utilities"]
        FA["Fixed Assets"]
        HCM["HR and Payroll"]
        MM["Materials and Production"]
        EAM["Plant Maintenance and Meters"]
    end
    subgraph INT["Integration Layer"]
        EXT["Extract via API, OData, CDC or Files"]
        STG["Staging with Immutable Raw Copy"]
        DQ["Data Quality Rules and Reconciliation"]
    end
    subgraph ESGP["ESG Data Platform"]
        MAP["Mapping of GL, Vendor, Material, Cost Center"]
        CALC["Calculation Engine and Factor Library"]
        MART["Metric Store with Lineage"]
    end
    subgraph CTRL["Controls and Reporting"]
        REV["Review and Approval"]
        LOCK["Period Lock"]
        RPT["Disclosure Reporting"]
        AUD["Assurance Evidence Pack"]
    end
    GL --> EXT
    P2P --> EXT
    AP --> EXT
    FA --> EXT
    HCM --> EXT
    MM --> EXT
    EAM --> EXT
    EXT --> STG
    STG --> DQ
    DQ --> MAP
    MAP --> CALC
    CALC --> MART
    MART --> REV
    REV --> LOCK
    LOCK --> RPT
    LOCK --> AUD
    GL -. "control totals" .-> DQ
```

---

### Mapping ERP Data to ESG Metrics

#### Master data alignment

- **Legal entity and company code to organizational boundary.** The reporting boundary follows a consolidation approach (equity share, financial control, or operational control). Map each company code, plant, and cost center to a boundary status with effective dates so acquisitions and disposals are handled correctly.
- **Vendor master to supplier attributes.** Deduplicate vendors, then attach country, industry classification, and (where available) supplier-reported emissions data.
- **Material master to physical attributes.** Standardize units of measure and convert to mass, volume, or energy where emission factors require them.
- **Chart of accounts to ESG categories.** Maintain an explicit table that maps each GL account to a Scope 3 category or to an exclusion (for example taxes, interest, or payroll that should not be treated as purchased goods).
- **Spend classification.** Map procurement categories to a standard taxonomy and then to the sector used by the chosen factor set.

#### Calculation formulas

**Spend-based estimate with price-level and currency adjustment**

$$E = \sum_{j} \left( S_j \times FX_j \times \frac{CPI_{base}}{CPI_{t}} \times EF_{k(j)} \right)$$

where $S_j$ is spend on line $j$ in local currency, $FX_j$ converts to the factor's currency, $CPI_{base}/CPI_t$ deflates to the factor's base year, and $EF_{k(j)}$ is the factor for the sector $k$ that line $j$ maps to. The price basis (producer versus purchaser prices) and base year are properties of the factor set, so confirm them.

**Quantity-based estimate (preferred when quantities exist)**

$$E = \sum_{m} Q_m \times EF_m$$

where $Q_m$ is a physical quantity from receipts or production records and $EF_m$ is a material- or product-specific factor.

**Classification coverage**

$$C = \frac{S_{classified}}{S_{total}}$$

**Reconciliation difference to the ledger**

$$\Delta = S_{ESG} - S_{GL}$$

Acceptable $\Delta$ is a control threshold defined by policy. Differences should be explained (excluded accounts, timing, intercompany).

**Emissions-weighted data quality**

$$DQ = \frac{\sum_i E_i \, q_i}{\sum_i E_i}$$

where $q_i$ is a quality score for line $i$ (for example 1 for supplier-specific data to 5 for spend-based proxy).

**Intensity metric**

$$I = \frac{E}{R}$$

where $R$ is a denominator such as consolidated revenue taken from the financial statements, so the numerator and denominator share the same boundary and period.

**Example**

Illustrative figures only (not real factors or CPI values). Assume the factor base-year deflator $CPI_{base}/CPI_t = 0.88$ and spend is already in the factor's currency.

| Procurement category | Spend (USD) | Deflated spend | Factor (kgCO2e/USD) | Emissions (kgCO2e) |
| --- | --- | --- | --- | --- |
| Metal fabrication | 200,000 | 176,000 | 0.60 | 105,600 |
| Packaging | 90,000 | 79,200 | 0.45 | 35,640 |
| IT services | 60,000 | 52,800 | 0.12 | 6,336 |
| **Total** | **350,000** |  |  | **147,576 (147.6 tCO2e)** |

If in-scope ledger spend is USD 400,000, then $C = 350{,}000 / 400{,}000 = 87.5\%$ and the remaining USD 50,000 sits in an unclassified bucket that must be reviewed or estimated with a documented fallback.

---

### Financial-Statement Linkage

Connecting sustainability and financial reporting goes beyond data sourcing.

- **Shared boundary and period.** Sustainability statements should cover the same reporting entity and period as the financial statements, with any differences disclosed.
- **Financial effects.** Climate-related risks and opportunities may need quantification (for example carbon-cost exposure). An internal carbon price turns emissions into a cost estimate:

$$C_{carbon} = E \times P_{internal}$$

where $P_{internal}$ is a management-set price per tonne. This is a management construct, not a market price, and its basis should be documented.

- **EU Taxonomy KPIs.** Taxonomy alignment ratios for turnover, capital expenditure, and operating expenditure are derived from financial records:

$$KPI_{aligned} = \frac{Amount_{aligned}}{Amount_{total}}$$

Taxonomy reporting under the CSRD was simplified in the 2026 package, so confirm current KPI definitions and templates (a BDO summary notes that EU Taxonomy reporting required as part of the CSRD has been simplified). [bdo](https://www.bdo.com/insights/sustainability-and-esg/csrd-post-omnibus-revised-scope-and-requirements)

- **Emission allowances and carbon credits.** Accounting treatment for compliance allowances and voluntary credits varies by jurisdiction and policy, and no single global standard governs it. Involve technical accounting and the auditor before designing postings.

---

### Ledger-Based Carbon Accounting (Conceptual)

Ledger-based approaches apply accounting constructs to carbon quantities: a chart of carbon accounts, postings with a posting date and organizational dimensions, allocation, and reconciliation. The aim is to inherit finance-grade traceability.

**Example**

Conceptual illustration, not any vendor's actual posting logic. Quantities are in tCO2e.

| Step | Debit | Credit | Quantity |
| --- | --- | --- | --- |
| Record site electricity consumption (location-based) | Emissions: Scope 2, Plant A | Carbon collection clearing | 54.0 |
| Allocate site emissions to cost centers | Emissions: Cost center 1000 | Emissions: Scope 2, Plant A | 30.0 |
| Allocate remaining emissions to a product cost object | Emissions: Product P | Emissions: Scope 2, Plant A | 24.0 |

A balanced trial balance (total debits equal total credits in tCO2e) acts as an integrity check, mirroring financial practice.

**Key Points**

- Carbon is not money. Its measurement uncertainty, factor versions, and methodology choices have no financial equivalent, so ledger structure cannot replace methodology governance.
- Parallel reporting of location-based and market-based Scope 2 needs two quantity sets or dimensions.

---

### Controls and Governance

Internal control over sustainability reporting (ICSR) adapts financial internal control concepts such as the COSO framework to sustainability data.

| Control objective | Example control | Evidence |
| --- | --- | --- |
| Completeness | Reconcile ESG spend extract to GL control totals per company code and period | Signed reconciliation report |
| Accuracy | Validate unit of measure, currency, and sign (credit notes) on ingestion | Data-quality rule log |
| Classification | Review mapping table changes and unclassified spend above threshold | Change tickets, review sign-off |
| Cut-off | Align ESG period to financial close and document accrual method for late invoices | Close calendar, accrual workpaper |
| Authorization | Restrict who can change mappings, factors, and boundaries | Role matrix, access review |
| Change management | Version factors, mappings, and calculation logic | Release notes, test results |
| Integrity after close | Lock approved periods; require restatement log for later changes | Lock status, restatement register |
| Segregation of duties | Separate preparer, reviewer, and approver | Workflow history |

**Assurance considerations.** Limited or reasonable assurance over sustainability information may follow standards such as ISAE 3000 and ISAE 3410 (GHG statements), ISO 14064-3, or the broader ISSA 5000 sustainability assurance standard. Adoption and effective dates vary by jurisdiction, so confirm which standard your assurer applies and which evidence format they require. ERP-sourced data usually eases auditor testing because source documents and system logs already exist.

**Close process alignment**

```mermaid
flowchart TD
    A["Finance Subledger Close"] --> B["ESG Data Cut-off Extract"]
    B --> C["Staging and Raw Copy Retained"]
    C --> D["Reconcile to GL Control Totals"]
    D --> E{"Within Tolerance?"}
    E -- "No" --> F["Investigate and Correct Mapping or Source"]
    F --> D
    E -- "Yes" --> G["Calculate Emissions and Metrics"]
    G --> H["Reviewer Checks Variances and Data Quality"]
    H --> I["Approval and Period Lock"]
    I --> J["Disclosure Reporting and Assurance Pack"]
    J --> K["Post-Lock Changes via Restatement Log"]
```

---

### Implementation Examples

#### Staging, mapping, and reconciliation (PostgreSQL)

```sql
CREATE TABLE esg_stg_ap_line (
  doc_id        text        NOT NULL,
  line_no       integer     NOT NULL,
  company_code  text        NOT NULL,
  gl_account    text        NOT NULL,
  vendor_id     text        NOT NULL,
  posting_date  date        NOT NULL,
  amount_local  numeric     NOT NULL,   -- signed: credit notes negative
  currency      char(3)     NOT NULL,
  extracted_at  timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (doc_id, line_no)
);

CREATE TABLE esg_gl_category_map (
  gl_account  text PRIMARY KEY,
  category    text NOT NULL,            -- e.g. 'S3_C1', 'S3_C6', or 'EXCLUDE'
  valid_from  date NOT NULL,
  valid_to    date
);

-- Spend by category per period with an explicit unmapped bucket
SELECT
  date_trunc('month', l.posting_date)::date AS period,
  COALESCE(m.category, 'UNMAPPED')          AS category,
  SUM(l.amount_local)                       AS spend_local
FROM esg_stg_ap_line l
LEFT JOIN esg_gl_category_map m
  ON m.gl_account = l.gl_account
 AND l.posting_date >= m.valid_from
 AND (m.valid_to IS NULL OR l.posting_date <= m.valid_to)
GROUP BY 1, 2
ORDER BY 1, 2;
```

#### Idempotent reconciliation (TypeScript)

A teaching sketch showing de-duplication on re-extraction, explicit exclusions, fail-on-unmapped behavior, and reconciliation to a ledger control total. It is not a production pipeline.

```typescript
import { z } from "zod";

export const ApLine = z.object({
  docId: z.string(),
  lineNo: z.number().int(),
  companyCode: z.string(),
  glAccount: z.string(),
  vendorId: z.string(),
  postingDate: z.string().regex(/^\d{4}-\d{2}-\d{2}$/),
  amountLocal: z.number(), // signed: credit notes negative
  currency: z.string().length(3),
});
export type ApLine = z.infer<typeof ApLine>;

export interface MapRule {
  glAccount: string;
  category: string; // "EXCLUDE" removes the line from emissions scope
}

export interface ReconResult {
  includedUsd: number;
  excludedUsd: number;
  totalUsd: number;
  glControlUsd: number;
  deltaUsd: number;
  withinTolerance: boolean;
  byCategory: Record<string, number>;
}

export function reconcileSpend(
  rawLines: unknown[],
  rules: MapRule[],
  fxToUsd: Record<string, number>,
  glControlUsd: number,
  tolerancePct = 0.1,
): ReconResult {
  const ruleMap = new Map(rules.map((r) => [r.glAccount, r.category]));
  const seen = new Set<string>();
  const byCategory: Record<string, number> = {};
  let included = 0;
  let excluded = 0;

  for (const raw of rawLines) {
    const line = ApLine.parse(raw);
    const key = `${line.docId}:${line.lineNo}`;
    if (seen.has(key)) continue; // idempotent on re-extraction
    seen.add(key);

    const fx = fxToUsd[line.currency];
    if (fx === undefined) throw new Error(`Missing FX rate for ${line.currency}`);

    const category = ruleMap.get(line.glAccount);
    if (category === undefined) {
      throw new Error(`Unmapped GL account ${line.glAccount}`); // fail loudly
    }

    const usd = line.amountLocal * fx;
    if (category === "EXCLUDE") {
      excluded += usd;
      continue;
    }
    included += usd;
    byCategory[category] = (byCategory[category] ?? 0) + usd;
  }

  const total = included + excluded;
  const delta = total - glControlUsd;
  const withinTolerance =
    glControlUsd === 0
      ? delta === 0
      : (Math.abs(delta) / Math.abs(glControlUsd)) * 100 <= tolerancePct;

  return {
    includedUsd: included,
    excludedUsd: excluded,
    totalUsd: total,
    glControlUsd,
    deltaUsd: delta,
    withinTolerance,
    byCategory,
  };
}
```

Behavior of real implementations varies with ERP version, extraction method, posting conventions (reversals, parked documents, intercompany), and the chosen factor set.

---

### Implementation Roadmap

| Phase | Activities | Deliverables |
| --- | --- | --- |
| 1. Discovery | Inventory ERP modules, interfaces, and data owners; confirm reporting boundary and frameworks in scope | Data source register, boundary memo |
| 2. Design | Define metric dictionary, mapping tables, control totals, and ownership (RACI) between finance, sustainability, procurement, and HR | Metric definitions, mapping specification, control matrix |
| 3. Pilot | Integrate one entity and two to three data domains (for example utilities and procurement); reconcile to ledger | Working pipeline, reconciliation evidence |
| 4. Controls | Add period lock, change management, access reviews; dry-run with auditor | Control documentation, test results |
| 5. Scale | Extend to remaining entities and domains; add supplier-specific data and quantity-based methods | Expanded coverage, improved data-quality score |
| 6. Operate | Embed in monthly or quarterly close; monitor data quality and factor updates | Close calendar, KPI dashboard |

---

### Common Pitfalls

- **Double counting spend:** purchase orders, goods receipts, invoices, and accruals describe the same purchase. Choose one source of record per category.
- **Sign and reversal errors:** credit notes and reversal documents must net correctly.
- **Over-inclusive scope:** taxes, interest, payroll, and intragroup charges often should not be treated as purchased goods and services. Maintain an explicit exclusion list.
- **Intercompany and boundary mismatches:** purchases between consolidated entities may be eliminated in financials but still represent physical flows. Define the treatment.
- **Unit-of-measure drift:** a material measured in pieces in one plant and kilograms in another produces silent errors.
- **Late and backdated postings:** period locks without a restatement process lead to unexplained differences.
- **Vendor master duplicates:** duplicates fragment supplier-level analysis and supplier-specific data.
- **Personal data exposure:** HR metrics should be aggregated and access-controlled, with privacy requirements assessed under applicable law.
- **Treating ERP data as ground truth:** finance data records money, not physical activity. Validate with meters, bills of materials, and logistics records where material.

---

**Conclusion**

ERP and finance system integration brings ESG data under the same discipline as financial data: shared master data, controlled extraction, reconciliation to ledger totals, period locking, and auditable evidence. The architecture choice (batch, API, native module, or ledger-based) matters less than three fundamentals: a governed mapping between ledger structures and ESG categories, explicit reconciliation with defined tolerances, and documented ownership across finance, sustainability, procurement, and HR. Vendor offerings and regulatory requirements are changing quickly, so design for configurable mappings and portable, versioned data rather than assuming any product's current feature set is fixed.

**Related Topics**

- Scope 3 category methodologies (spend-based, average-data, supplier-specific)
- Spend classification taxonomies and sector mapping for emission factors
- Internal control over sustainability reporting (COSO-based approaches)
- Assurance of sustainability information (ISAE 3000, ISAE 3410, ISO 14064-3, ISSA 5000)
- EU Taxonomy KPI derivation and ESRS connectivity requirements
- Supplier data exchange and product carbon footprint standards
- Data lakehouse and master data management for ESG data
- Accounting treatment of emission allowances and carbon credits
- Privacy and access control for workforce metrics