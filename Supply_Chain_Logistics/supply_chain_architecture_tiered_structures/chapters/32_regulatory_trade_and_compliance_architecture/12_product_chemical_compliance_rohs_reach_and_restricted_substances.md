## Product Chemical Compliance: RoHS, REACH, and Restricted Substances


### Overview

Product chemical compliance regimes restrict, ban, or require disclosure of specific hazardous substances in manufactured goods placed on a market. The two dominant EU frameworks are **RoHS (Restriction of Hazardous Substances, Directive 2011/65/EU as amended)**, which bans specific substances above threshold concentrations in electrical and electronic equipment (EEE), and **REACH (Registration, Evaluation, Authorisation and Restriction of Chemicals, Regulation (EC) 1907/2006)**, a far broader chemicals-management regime covering all substances manufactured or imported into the EU above volume thresholds, across all product categories. For supply chain architecture, both regimes require **substance-level, concentration-threshold data at the material/component tier of the BOM** — a granularity below typical part-number or supplier-level tracking.

### RoHS vs REACH: Core Distinction

| Dimension | RoHS | REACH |
| --- | --- | --- |
| Scope | Electrical/electronic equipment (EEE) only | All chemical substances, all product categories |
| Mechanism | Fixed list of banned substances above threshold concentrations | Registration + evaluation + authorization + restriction (four-pillar system) |
| List | 10 restricted substances (RoHS 3) | 200+ Substances of Very High Concern (SVHC) on the Candidate List, expanding continuously |
| Obligation type | Compliance ban (cannot exceed threshold, full stop, unless exempted) | Tiered: registration (importers/manufacturers of substances), disclosure (SVHC in articles), authorization (specific high-risk uses), restriction (specific bans) |

### RoHS: Restricted Substances and Thresholds

RoHS 3 (Directive 2015/863 amendment) restricts ten substances in homogeneous materials of EEE, each subject to a maximum concentration threshold:

| Substance | Max Concentration (by weight) |
| --- | --- |
| Lead (Pb) | 0.1% |
| Mercury (Hg) | 0.1% |
| Cadmium (Cd) | 0.01% |
| Hexavalent Chromium (Cr VI) | 0.1% |
| Polybrominated Biphenyls (PBB) | 0.1% |
| Polybrominated Diphenyl Ethers (PBDE) | 0.1% |
| Di(2-ethylhexyl) phthalate (DEHP) | 0.1% |
| Butyl benzyl phthalate (BBP) | 0.1% |
| Dibutyl phthalate (DBP) | 0.1% |
| Diisobutyl phthalate (DIBP) | 0.1% |

**Key Points**

- Thresholds apply at the **homogeneous material** level — the smallest unit of material that cannot be mechanically disjointed into separate materials (e.g., the plastic coating on a wire, not the wire assembly as a whole) — not at the finished-product or even component level. This means a single component can fail RoHS due to one internal layer/plating exceeding threshold, even if the bulk component composition would pass.
- **Exemptions** exist for specific technically-unavoidable applications (certain lead in high-melting-point solders, specific alloys), published in RoHS annexes and subject to periodic renewal/expiry review.

### REACH: Four-Pillar Structure

```mermaid
flowchart TD
    A[Substance Manufactured or Imported into EU] --> B{Volume >= 1 tonne/year?}
    B -->|No| C[Below Registration Threshold]
    B -->|Yes| D[Pillar 1: REGISTRATION with ECHA]
    D --> E[Pillar 2: EVALUATION - ECHA/Member State Review]
    E --> F{Substance of Very High Concern SVHC?}
    F -->|No| G[Standard Compliant Substance]
    F -->|Yes| H[Added to Candidate List]
    H --> I{Concentration in Article > 0.1% w/w?}
    I -->|Yes| J[Pillar 3 Trigger: SVHC Disclosure Obligation to Downstream Users/Consumers]
    I -->|No| G
    H --> K{Included in Authorisation List - Annex XIV?}
    K -->|Yes| L[Pillar 3: AUTHORISATION Required for Specific Use]
    F --> M{Unacceptable Risk Identified?}
    M -->|Yes| N[Pillar 4: RESTRICTION - Annex XVII Ban/Limit]
```

**Key Points**

- **Registration** — manufacturers/importers of a substance (on its own, in a mixture, or in some cases in articles) above 1 tonne/year must register with the European Chemicals Agency (ECHA), providing hazard/safety data.
- **Evaluation** — ECHA and Member State authorities review registration dossiers and can request further testing; substances of concern are evaluated for SVHC candidacy.
- **Authorisation** — substances on **Annex XIV** cannot be placed on the market or used after a "sunset date" unless a specific authorization has been granted for that use, following a case-by-case risk/socio-economic assessment.
- **Restriction** — **Annex XVII** lists substances with conditions or outright bans on manufacture, placing on the market, or use, applicable regardless of registration/authorization status.

### SVHC Disclosure: The 0.1% Threshold

The most operationally significant REACH obligation for supply chain systems is the **Substances of Very High Concern (SVHC) communication duty** under Article 33: any supplier of an article containing an SVHC above **0.1% weight by weight (w/w)** must, on request, provide sufficient information to allow safe use to any downstream user or consumer within 45 days, and proactively for consumers upon request.

$$\text{Disclosure Triggered} = \frac{\text{Mass of SVHC in Article}}{\text{Total Mass of Article}} \geq 0.001$$

**Key Points**

- The 0.1% threshold applies at the **article** level (a complex product, e.g., a laptop) by default in current ECHA guidance interpretation, not necessarily the individual homogeneous-material level as in RoHS — this is a materially different calculation basis and a common source of compliance confusion between the two regimes.
- The **SCIP database** (Substances of Concern In articles as such or in complex objects, Products) requires EU-market suppliers of articles containing SVHCs above 0.1% to notify ECHA, separate from and in addition to the downstream communication duty — creating a mandatory data submission obligation, not merely an on-request disclosure.
- The Candidate List is **expanded roughly twice yearly**, meaning a product compliant today can become non-compliant (trigger disclosure) purely due to a list update, with no change to the product itself.

### Comparative Threshold Architecture



```
RoHS vs REACH SVHC Threshold Calculation Basis (svg_diagram)
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300">
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">RoHS vs REACH SVHC Threshold Calculation Basis (svg_diagram)</text>
<rect x="40" y="60" width="320" height="200" rx="8" fill="#2c3e50" />
<text x="200" y="90" text-anchor="middle" font-size="13" fill="#fff" font-weight="bold">RoHS</text>
<rect x="70" y="110" width="260" height="30" rx="4" fill="#34495e" />
<text x="200" y="130" text-anchor="middle" font-size="10" fill="#fff">Finished Product</text>
<rect x="90" y="150" width="220" height="25" rx="4" fill="#4a6278" />
<text x="200" y="167" text-anchor="middle" font-size="9" fill="#fff">Component</text>
<rect x="110" y="185" width="180" height="25" rx="4" fill="#5d7a92" />
<text x="200" y="202" text-anchor="middle" font-size="9" fill="#fff">Homogeneous Material ← threshold applies HERE</text>
<rect x="400" y="60" width="320" height="200" rx="8" fill="#8e44ad" />
<text x="560" y="90" text-anchor="middle" font-size="13" fill="#fff" font-weight="bold">REACH SVHC (Art. 33)</text>
<rect x="430" y="110" width="260" height="55" rx="4" fill="#9b59b6" />
<text x="560" y="135" text-anchor="middle" font-size="10" fill="#fff">Article ← threshold applies HERE</text>
<text x="560" y="150" text-anchor="middle" font-size="9" fill="#fff">(0.1% w/w of total article mass)</text>
<rect x="450" y="185" width="220" height="25" rx="4" fill="#a569bd" />
<text x="560" y="202" text-anchor="middle" font-size="9" fill="#fff">Component (not separately thresholded)</text>

<text x="380" y="285" text-anchor="middle" font-size="11" fill="`#c0392b`">Different calculation basis = a substance-tracking system built for one regime does not automatically satisfy the other</text>

</svg>

### Data Model for Chemical Compliance Systems

```typescript
interface HomogeneousMaterial {
  materialId: string;
  bomComponentId: string;
  parentArticleId: string;
  massGrams: number;
  substances: SubstanceComposition[];
}

interface SubstanceComposition {
  casNumber: string; // Chemical Abstracts Service registry number
  substanceName: string;
  concentrationPercent: number; // % w/w within this homogeneous material
  regulatoryFlags: {
    isRohsRestricted: boolean;
    rohsThresholdPercent?: number;
    isSvhc: boolean;
    svhcCandidateListDate?: string;
    isAnnexXiv: boolean; // Authorisation List
    isAnnexXvii: boolean; // Restriction List
  };
}

interface ArticleComplianceRollup {
  articleId: string;
  totalMassGrams: number;
  rohsCompliance: {
    status: 'COMPLIANT' | 'NON_COMPLIANT' | 'EXEMPTED';
    failingHomogeneousMaterials: string[]; // materialIds exceeding threshold
    applicableExemptions?: string[];
  };
  reachSvhcCompliance: {
    svhcConcentrationPercent: number; // aggregated across whole article, per Art 33
    disclosureTriggered: boolean; // >= 0.1%
    scipNotificationRequired: boolean;
    scipNotificationId?: string;
  };
  lastRecalculatedDate: string; // must re-run on each Candidate List update
}

interface SupplierDeclaration {
  supplierId: string;
  materialId: string;
  declarationType: 'FULL_MATERIAL_DISCLOSURE' | 'ROHS_CERTIFICATE' | 'SVHC_STATEMENT';
  documentRef: string;
  issuedDate: string;
  expiryOrReviewDate?: string;
}
```

### Full Material Disclosure (FMD) as Foundational Data

**Key Points**

- Both RoHS and REACH compliance ultimately depend on obtaining **Full Material Disclosure (FMD)** data from suppliers — a complete substance-level composition breakdown, typically exchanged via standardized formats (e.g., IEC 62474 material declarations) rather than ad hoc spreadsheets.
- Without FMD data captured at supplier onboarding/component qualification, downstream compliance calculations (RoHS homogeneous-material rollup, REACH article-level SVHC aggregation) cannot be automated and instead depend on reactive supplier certificates — a materially weaker compliance posture, since certificates alone do not surface *which specific substance/concentration* triggered a pass/fail determination.
- **[Inference]** Because the SVHC Candidate List expands on a recurring cycle, a compliance architecture that only calculates `ArticleComplianceRollup` at initial product launch (rather than re-running the calculation against every list update) will systematically miss newly-triggered disclosure obligations for products already in the supply chain or on the market.

### Practical Example

An electronics manufacturer's DMS/PLM system evaluates a new connector component for an EU-market product:

1. `HomogeneousMaterial` records are populated from supplier FMD data — the connector's plastic housing, metal contacts, and plating are each modeled as separate homogeneous materials.
2. RoHS check: the plating layer's `SubstanceComposition` shows Cadmium at 0.015% w/w **of that homogeneous material** — exceeds the 0.01% RoHS threshold. `rohsCompliance.status` set to `NON_COMPLIANT`, no applicable exemption found.
3. Component is rejected for EU-market use pending supplier reformulation or exemption research.
4. Separately, REACH SVHC rollup is calculated at the **whole connector article** level — a different substance (a phthalate plasticizer) is present at 0.05% of total article mass, below the 0.1% disclosure threshold — no SVHC disclosure currently triggered.
5. Six months later, that phthalate is added to the SVHC Candidate List at a lower listing concentration relevance; `ArticleComplianceRollup` recalculation (triggered by the Candidate List update event) flags `disclosureTriggered: true` retroactively for products already sold, requiring SCIP notification and downstream customer communication.

### Next Steps

- **IEC 62474 Full Material Disclosure Data Exchange Standards**
- **SCIP Database Submission Architecture and ECHA Reporting Integration**
- **RoHS Exemption Renewal Tracking and Sunset Date Risk Management**
- **REACH Authorisation List (Annex XIV) Sunset Date Compliance Planning**
- **Comparative Global Regimes: China RoHS 2, California Prop 65, US TSCA**
- **BOM-Level Substance Rollup Engine Design for Multi-Regime Compliance**