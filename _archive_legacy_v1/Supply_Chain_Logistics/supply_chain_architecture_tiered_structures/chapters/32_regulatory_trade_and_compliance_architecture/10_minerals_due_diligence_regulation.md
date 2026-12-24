## Minerals Due Diligence Regulation


### Overview

Minerals due diligence regulation governs supply chain traceability and risk management for tin, tantalum, tungsten, and gold ("3TG"), plus increasingly cobalt and other critical minerals, sourced from conflict-affected and high-risk areas (CAHRAs). The dominant frameworks are the **US Dodd-Frank Act Section 1502 (conflict minerals)** and the **EU Conflict Minerals Regulation (EU 2017/821)**, both built on the **OECD Due Diligence Guidance for Responsible Supply Chains of Minerals from Conflict-Affected and High-Risk Areas** as the shared methodological backbone. Unlike EUDR's geolocation-plot model, minerals due diligence centers on a **chain-of-custody / smelter-and-refiner traceability model**, since raw ore from many mine sites is physically commingled at the smelting stage.

### Regulatory Frameworks Compared

| Regime | Jurisdiction | Trigger | Minerals Covered | Obligation Type |
| --- | --- | --- | --- | --- |
| **Dodd-Frank Section 1502** | US, SEC-reporting companies | Minerals "necessary to functionality or production" of a manufactured product | Tin, Tantalum, Tungsten, Gold (3TG) | Disclosure-based (annual Conflict Minerals Report filing) |
| **EU Conflict Minerals Regulation (2017/821)** | EU importers of 3TG (ores/metals) above volume thresholds | Direct EU importers of 3TG ores and metals | Tin, Tantalum, Tungsten, Gold | Mandatory due diligence (OECD-aligned), not merely disclosure |
| **OECD Due Diligence Guidance** | Voluntary framework, referenced/incorporated by both above | N/A — methodology, not law | 3TG explicitly; extended supplements for cobalt, mica | Methodological standard |

**Key Points**

- Dodd-Frank 1502 is fundamentally a **disclosure regime** — it requires reporting on due diligence findings, not an absolute prohibition on sourcing conflict minerals, though reputational and downstream commercial pressure often functions as a de facto sourcing constraint.
- The EU regulation is a **binding due diligence duty** for in-scope importers, closer in enforcement character to CSDDD/LkSG than to Dodd-Frank's disclosure model.
- **[Unverified]** Dodd-Frank Section 1502's SEC enforcement posture and reporting requirements have been subject to periodic legal and political challenge since original adoption; current enforcement intensity should be verified against the latest SEC guidance rather than assumed static.

### OECD Five-Step Due Diligence Framework

The OECD Guidance provides the methodological core referenced by both Dodd-Frank and EU regimes:

```mermaid
flowchart TD
    A[Step 1: Establish Strong Company Management Systems] --> B[Step 2: Identify and Assess Supply Chain Risk]
    B --> C{Red Flags Identified?}
    C -->|No| D[Step 3: Design and Implement Risk Mitigation Strategy - Continue Sourcing]
    C -->|Yes| E[Step 3: Design and Implement Risk Mitigation - Enhanced Measures]
    E --> F{Risk Mitigated Within Reasonable Timeframe?}
    F -->|Yes| D
    F -->|No| G[Suspend/Discontinue Engagement with High-Risk Supplier]
    D --> H[Step 4: Independent Third-Party Audit of Smelter/Refiner Due Diligence]
    G --> H
    H --> I[Step 5: Annual Public Reporting on Due Diligence]
    I --> B
```

### Chain-of-Custody Architecture: The Smelter/Refiner Chokepoint

**Key Points**

- Raw ore is extracted from numerous, often artisanal and small-scale mine (ASM) sites, transported through multiple intermediary traders, and then **physically commingled** at smelting/refining facilities — after which individual mine-of-origin traceability becomes technically impossible for the metal itself.
- Consequently, minerals due diligence architecture treats the **smelter/refiner (SoR)** as the critical traceability chokepoint: due diligence focuses on verifying which smelters/refiners a company's supply chain sources from, and whether those specific facilities are validated as conformant to a recognized due diligence standard, rather than tracing individual ore parcels back to specific mines.
- This is architecturally distinct from EUDR's plot-level geolocation model or UFLPA's facility-tier tracing — minerals traceability collapses to a **known smelter list validation** problem once past the smelter chokepoint, with upstream-of-smelter traceability (mine-to-smelter) handled separately via industry bag-and-tag or digital tracking schemes.



```
Minerals Chain-of-Custody Chokepoint Model (svg_diagram)
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320">
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Minerals Chain-of-Custody Chokepoint Model (svg_diagram)</text>
<circle cx="90" cy="90" r="22" fill="#7f8c8d" />
<circle cx="150" cy="70" r="22" fill="#7f8c8d" />
<circle cx="90" cy="150" r="22" fill="#7f8c8d" />
<circle cx="150" cy="130" r="22" fill="#7f8c8d" />
<text x="120" y="190" text-anchor="middle" font-size="11" fill="#333">Multiple Mine Sites</text>
<text x="120" y="205" text-anchor="middle" font-size="10" fill="#666">(incl. artisanal / ASM)</text>
<line x1="170" y1="100" x2="330" y2="110" stroke="#333" stroke-width="1.5" />
<line x1="170" y1="150" x2="330" y2="115" stroke="#333" stroke-width="1.5" />
<rect x="330" y="70" width="130" height="90" rx="8" fill="#c0392b" />
<text x="395" y="105" text-anchor="middle" font-size="12" fill="#fff">SMELTER /</text>
<text x="395" y="122" text-anchor="middle" font-size="12" fill="#fff">REFINER</text>
<text x="395" y="140" text-anchor="middle" font-size="10" fill="#fff">(traceability</text>
<text x="395" y="153" text-anchor="middle" font-size="10" fill="#fff">chokepoint)</text>
<line x1="460" y1="115" x2="600" y2="115" stroke="#333" stroke-width="2" marker-end="url(#a2)" />
<rect x="600" y="85" width="130" height="60" rx="6" fill="#27ae60" />
<text x="665" y="120" text-anchor="middle" font-size="11" fill="#fff">Downstream: Component/OEM Manufacturers</text>

<text x="380" y="260" text-anchor="middle" font-size="11" fill="#333">Mine-of-origin traceability preserved upstream of smelter via bag-and-tag / mine tags</text>

<text x="380" y="280" text-anchor="middle" font-size="11" fill="#333">Downstream of smelter: traceability = validated smelter/refiner identity, not individual ore parcel</text>

</svg>

### Smelter/Refiner Validation Programs

Industry-run programs assess and certify smelters/refiners against OECD-aligned due diligence standards — the "conformant smelter" list is the operational artifact most supply chain systems integrate against:

- **RMI (Responsible Minerals Initiative) — RMAP (Responsible Minerals Assurance Process)** — the dominant industry program; maintains a public list of "conformant" smelters/refiners per mineral.
- **iTSCi (ITSCI Governance)** — traceability scheme for tin, tantalum, tungsten, primarily covering mine-to-smelter tracking in Central Africa.
- **LBMA (London Bullion Market Association) Responsible Gold Guidance** — gold-refiner-specific standard.

**Key Points**

- A company's due diligence obligation operationally reduces to: (1) identify every smelter/refiner in the supply chain via supplier declarations (commonly using the **Conflict Minerals Reporting Template, CMRT**, or its cobalt equivalent, **CRT**), (2) cross-reference each against the current conformant-smelter list, (3) escalate/investigate any smelter not on the list or flagged as non-conformant.

### Data Model for Minerals Due Diligence Systems

```typescript
interface MineralComponent {
  bomComponentId: string;
  mineralType: 'TIN' | 'TANTALUM' | 'TUNGSTEN' | 'GOLD' | 'COBALT';
  necessaryToFunctionality: boolean; // Dodd-Frank scope test
  supplierDeclarations: SupplierDeclaration[];
}

interface SupplierDeclaration {
  supplierId: string;
  templateType: 'CMRT' | 'CRT' | 'EMRT'; // Conflict/Cobalt/Extended Minerals Reporting Template
  declaredSmeltersRefiners: SmelterRefinerReference[];
  submittedDate: string;
  isCompleteAndReasonable: boolean; // OECD "reasonable country of origin inquiry" test
}

interface SmelterRefinerReference {
  smelterId: string; // standardized ID, e.g., RMI facility ID
  smelterName: string;
  country: string;
  mineralType: string;
  conformanceStatus: 'CONFORMANT' | 'ACTIVE_ASSESSMENT' | 'NOT_LISTED' | 'NON_CONFORMANT';
  lastAssessmentDate?: string;
}

interface CahraRiskAssessment {
  originCountry: string;
  isCahra: boolean; // Conflict-Affected and High-Risk Area designation
  redFlagsIdentified: string[]; // e.g., 'armed group taxation', 'human rights abuses at mine site'
  mitigationRequired: boolean;
}
```

### Reasonable Country of Origin Inquiry (RCOI)

Dodd-Frank compliance begins with a threshold **RCOI** — a good-faith determination of whether the company's 3TG originated from the Democratic Republic of Congo (DRC) or an adjoining country. Only an affirmative or inconclusive RCOI result triggers full OECD-aligned due diligence; a reasonable, well-documented RCOI concluding non-DRC-region origin allows companies to file a simpler disclosure without full supply chain due diligence.

$$\text{Full Due Diligence Required} = \text{RCOI Result} \in \{\text{DRC/Adjoining Origin}, \text{Undeterminable}\}$$

### Practical Example

An electronics OEM's procurement/DMS system processes a new tantalum capacitor component:

1. `MineralComponent` flagged `necessaryToFunctionality: true` — triggers Dodd-Frank scope.
2. Supplier submits a CMRT declaring three smelters supplying the tantalum in the component's supply chain.
3. Cross-reference against the current RMI conformant-smelter list: two smelters are `CONFORMANT`; one is `NOT_LISTED`.
4. `CahraRiskAssessment` run on the not-listed smelter's country of operation — country is a designated CAHRA.
5. Per the OECD five-step framework, the company engages the supplier to either substitute the non-conformant smelter or provide enhanced due diligence evidence within a defined timeframe; failure to resolve triggers supplier disengagement per Step 3 escalation.
6. Findings feed the annual Conflict Minerals Report filed with the SEC (Dodd-Frank) and, where the OEM also imports directly into the EU above volume thresholds, the parallel EU due diligence record.

### Next Steps

- **CMRT/CRT Template Standardization and Supply Chain Data Collection Automation**
- **RMI RMAP Conformant Smelter List Integration and Automated Reconciliation**
- **Cobalt-Specific Due Diligence: EMRT and Artisanal Mining Risk in the DRC**
- **CAHRA Designation Methodology and Red-Flag Location Databases**
- **Comparative Analysis: Dodd-Frank Disclosure Model vs EU Binding Due Diligence Duty**
- **Critical Minerals Supply Chain Security (beyond conflict minerals: lithium, nickel, rare earths)**