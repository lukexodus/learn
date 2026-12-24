## Anti Dumping and Countervailing Duty Exposure


### Overview

Anti-dumping (AD) and countervailing duty (CVD) measures are trade remedy tariffs imposed on imported goods sold below fair value (dumping) or benefiting from foreign government subsidies (countervailable subsidies), when such imports cause or threaten material injury to a domestic industry. For supply chain architecture, AD/CVD exposure represents a landed-cost variable that can swing dramatically and retroactively, requiring systems to track case scope, country/producer-specific rates, and country-of-origin determinations with legal precision.

### Core Distinction: AD vs CVD

| Dimension | Anti-Dumping (AD) | Countervailing Duty (CVD) |
| --- | --- | --- |
| Trigger | Sale price below "normal value" (home market price or constructed cost) | Foreign government subsidy conferring benefit to producer |
| Calculation basis | Dumping margin = (Normal Value − Export Price) / Export Price | Subsidy rate = Benefit conferred / Sales value |
| Applies to | Any country | Primarily non-market or subsidizing economies |
| Investigating authority (US) | Commerce (rate) + ITC (injury) | Commerce (rate) + ITC (injury) |

$$\text{Dumping Margin (\%)} = \frac{\text{Normal Value} - \text{Export Price}}{\text{Export Price}} \times 100$$

### Investigation and Determination Process (US Model)

Both AD and CVD cases in the U.S. follow a bifurcated process between two agencies:

1. **Petition filed** by domestic industry (or self-initiated by Commerce/ITC).
2. **ITC preliminary injury determination** — is there a reasonable indication of material injury?
3. **Commerce preliminary determination** — calculates preliminary dumping margin / subsidy rate; if affirmative, importers begin posting cash deposits.
4. **Commerce final determination** — final calculated rates.
5. **ITC final injury determination** — confirms material injury or threat thereof.
6. **Order issued** — if both determinations are affirmative, an AD or CVD order publishes with company-specific and "all others" rates.
7. **Administrative reviews** — annual reviews can retroactively adjust the actual duty rate owed versus the cash deposit rate collected at entry.

```mermaid
flowchart TD
    A[Petition Filed by Domestic Industry] --> B[ITC Preliminary Injury Determination]
    B -->|Negative| Z[Investigation Terminated]
    B -->|Affirmative| C[Commerce Preliminary Dumping/Subsidy Determination]
    C -->|Affirmative| D[Cash Deposits Required at Entry]
    C -->|Negative| E[Investigation Continues, No Deposits Yet]
    D --> F[Commerce Final Determination]
    E --> F
    F -->|Affirmative| G[ITC Final Injury Determination]
    F -->|Negative| Z
    G -->|Affirmative| H[AD/CVD Order Published]
    G -->|Negative| Z
    H --> I[Annual Administrative Review]
    I --> J[Retroactive Rate Adjustment - True-Up Assessment]
```

### Rate Structure

Orders assign duty rates at three tiers:

- **Mandatory respondent rates** — individually calculated for the largest exporters/producers investigated.
- **Separate rate** — for cooperating exporters not individually investigated but demonstrating independence from government control (relevant for non-market economies).
- **"All Others" / PRC-wide (country-wide) rate** — a residual, often punitive rate applied to uncooperative or unidentified producers; can be an order of magnitude higher than cooperating-party rates.

**Key Points**

- Country-of-origin and producer/exporter identity are the primary rate-determining variables — the same physical product can face wildly different duty rates depending on which named producer manufactured it.
- Rates are published per HTS subheading scope combined with a written "scope" description in the order — HTS classification alone does not determine AD/CVD applicability; the scope language controls.

### Scope Determination

An AD/CVD order's **scope** is a legal description of covered merchandise, which may not align cleanly with Harmonized Tariff Schedule (HTS) boundaries. Products can be technically classified under an HTS code referenced in an order's scope yet fall outside actual coverage (or vice versa) based on physical/chemical characteristics described in the order text.

- **Scope ruling requests** — importers/exporters can petition Commerce for an official determination of whether a specific product is within scope.
- **Circumvention inquiries** — Commerce can find that minor alterations, third-country assembly, or component-sourcing changes constitute circumvention of an existing order, extending duty liability.

**[Unverified]** The precise boundary of scope language is frequently litigated and subject to change via scope rulings; a product's in-scope/out-of-scope status should not be treated as permanently fixed without periodic legal re-verification.

### Transshipment and Country-of-Origin Risk

A major AD/CVD circumvention vector in tiered supply chains is transshipment — routing goods through a third country to disguise true origin and evade order-specific duties.

**[Inference]** Products subject to substantial AD/CVD rate differentials between the true country of manufacture and a nearby low-duty third country face elevated transshipment risk, particularly where minimal "substantial transformation" occurs in the transshipment country.

Detection mechanisms:

- **CBP Enforce and Protect Act (EAPA)** investigations — allow domestic industry to petition CBP directly (faster than Commerce circumvention inquiries) when evasion is suspected.
- **Substantial transformation test** — determines true country of origin; simple repackaging, relabeling, or minor processing in a transshipment country typically does not confer new origin.

### Data Model for AD/CVD-Aware Supply Chain Systems

```typescript
interface ADCVDCase {
  caseNumber: string; // e.g., "A-570-XXX" (AD), "C-570-XXX" (CVD)
  country: string;
  productScope: string; // legal scope description, not just HTS
  htsCodesReferenced: string[];
  orderType: 'AD' | 'CVD';
  effectiveDate: string;
  status: 'PRELIMINARY' | 'ORDER_IN_EFFECT' | 'REVOKED' | 'SUSPENDED';
}

interface ProducerRate {
  caseNumber: string;
  producerName: string;
  exporterName: string;
  rateType: 'MANDATORY_RESPONDENT' | 'SEPARATE_RATE' | 'ALL_OTHERS' | 'COUNTRY_WIDE';
  cashDepositRate: number; // percent, applied at entry
  effectiveFrom: string;
  effectiveTo?: string; // updated by administrative review
}

interface ImportEntry {
  entryNumber: string;
  hts: string;
  countryOfOrigin: string;
  declaredProducer: string;
  declaredExporter: string;
  adCvdCaseNumbers: string[]; // linked cases, if scope applies
  cashDepositPosted: number;
  finalAssessedDuty?: number; // determined post administrative review
  reviewPeriod?: string;
}
```

### Retroactive Liability and Landed Cost Volatility

Unlike ordinary tariffs, AD/CVD cash deposits collected at time of entry are **not final** — actual liability is determined later via administrative review, often 12–18+ months after entry, and can result in additional duty bills (or refunds) retroactively.

$$\text{True-Up Liability} = (\text{Final Assessed Rate} - \text{Cash Deposit Rate}) \times \text{Entered Value}$$

**Key Points**

- Supply chain cost-modeling systems that treat AD/CVD cash deposit rates as final landed cost understate true financial exposure.
- Importer of record bears liability, not the foreign producer — sourcing decisions should model importer-of-record risk explicitly.
- New shipper reviews allow new exporters (post-order) to request individually calculated rates rather than defaulting to the country-wide rate.

### Practical Example

A DMS/procurement platform onboards a new supplier of steel fasteners from a country with an active AD order (scope: certain steel fasteners, HTS subheadings listed).

1. Item classification triggers a scope-check flag due to HTS code match against the order's referenced subheadings.
2. Supplier's producer name is queried against `ProducerRate` records — no match found (new/uncooperative producer) → system defaults to country-wide "all others" rate (historically punitive, e.g., 150%+ in comparable cases).
3. Procurement requests a scope ruling or verifies eligibility for a new shipper review to obtain an individually calculated rate.
4. Pending resolution, landed cost model flags the shipment with the country-wide rate as the conservative cost basis and posts the corresponding cash deposit estimate.
5. Eighteen months later, an administrative review publishes a lower final rate for the specific exporter — a **[Speculation]** likely refund scenario is flagged for the finance/customs team to pursue via CBP liquidation.

### Next Steps

- **HTS Classification and Substantial Transformation Rules of Origin**
- **CBP Enforce and Protect Act (EAPA) Evasion Investigation Process**
- **Free Trade Agreement Origin Rules vs AD/CVD Country-of-Origin Determination**
- **Customs Bonds and Continuous Bond Sufficiency for AD/CVD-Exposed Importers**
- **Section 301 Tariffs vs AD/CVD: Stacking and Cumulative Duty Exposure**
- **Administrative Review Timelines and Duty True-Up Financial Modeling**