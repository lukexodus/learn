## Sanctions and Restricted Party Screening


### Overview

Sanctions and restricted party screening (RPS) is the systematic process of checking supply chain counterparties — customers, suppliers, freight forwarders, financial intermediaries, ultimate consignees — against government-maintained lists of prohibited or restricted parties before and during transactions. Unlike export classification (item-centric), screening is **party-centric** and must run continuously across the transaction lifecycle, not just at onboarding.

### Regulatory Bodies and List Sources

**United States**

- **OFAC (Office of Foreign Assets Control)** — Treasury Department, administers sanctions programs and the **Specially Designated Nationals and Blocked Persons List (SDN List)**.
- **BIS (Bureau of Industry and Security)** — Commerce Department, maintains **Entity List**, **Denied Persons List**, **Unverified List**, **Military End User (MEU) List**.
- **DDTC** — maintains the **Debarred List** (ITAR).

**Other jurisdictions**

- **EU Consolidated Financial Sanctions List** — maintained by the European Commission.
- **UK OFSI Consolidated List** — Office of Financial Sanctions Implementation.
- **UN Security Council Consolidated List** — baseline for many national regimes.

Most compliance platforms aggregate these into a single **Consolidated Screening List (CSL)** feed for unified query.

### Sanctions Program Types

- **Comprehensive/country-based sanctions** — near-total prohibition on transactions with a jurisdiction (e.g., Cuba, North Korea, Iran, Syria historically).
- **List-based (targeted) sanctions** — specific individuals/entities on the SDN List, regardless of location.
- **Sectoral sanctions** — restrict specific transaction types (debt/equity financing) with named entities under Sectoral Sanctions Identifications (SSI) List, without full asset blocking.
- **Secondary sanctions** — extend liability to non-U.S. persons transacting with sanctioned parties, extraterritorial in effect.

### The 50% Rule

An entity is treated as blocked if one or more SDNs own, **in aggregate, 50% or more** of the entity, even if the entity itself is not separately listed.

$$\text{Blocked} = \sum_{i=1}^{n} \text{Ownership}_i \geq 0.50 \quad \text{where } i \in \text{SDN owners}$$

**Key Points**

- Ownership aggregation is cumulative across *all* SDN owners, not per-owner.
- Control-based blocking (non-ownership) is evaluated under separate OFAC guidance and is fact-specific.
- **[Unverified]** Automated 50%-rule determination requires beneficial ownership data that is frequently incomplete or stale in commercial KYC databases, so full automation without human review carries residual risk.

### Screening Architecture

```mermaid
flowchart TD
    A[Counterparty Record Created/Updated] --> B[Fuzzy Match Against Consolidated Lists]
    B --> C{Match Score >= Threshold?}
    C -->|No match| D[Clear - log negative result]
    C -->|Potential match| E[Queue for Analyst Review]
    E --> F{Analyst Disposition}
    F -->|False Positive| D
    F -->|True Match| G[Block Transaction + Escalate]
    G --> H{Comprehensive Sanctions Program?}
    H -->|Yes| I[Block/Reject - no OFAC license path]
    H -->|No, SDN/Entity List| J[Freeze pending OFAC license or Entity List condition review]
    D --> K[Re-screen on: new PO, shipment, payment, periodic batch]
    K --> B
```

### Fuzzy Matching and False Positive Management

Name-matching algorithms must tolerate transliteration variance (especially Arabic, Cyrillic, Chinese names), aliases, and weak identifiers:

- **Levenshtein distance / edit distance** — character-level similarity scoring.
- **Soundex / Metaphone** — phonetic matching for transliterated names.
- **Token-based matching** — handles word-order variance ("Al Qaeda" vs "Qaeda, Al").

```typescript
interface ScreeningMatch {
  partyId: string;
  listSource: 'SDN' | 'ENTITY_LIST' | 'CONSOLIDATED_EU' | 'UN_SC';
  matchedName: string;
  matchScore: number; // 0-100, typically 85+ triggers review
  identifiers: {
    dateOfBirth?: string;
    passportNumber?: string;
    address?: string;
    aircraftTailNumber?: string; // sector-specific identifiers
  };
  disposition: 'PENDING' | 'FALSE_POSITIVE' | 'TRUE_MATCH' | 'ESCALATED';
  reviewedBy?: string;
  reviewedAt?: string;
}
```

**Key Points**

- Threshold tuning trades off false negatives (missed true matches — regulatory/penalty risk) against false positives (analyst workload, transaction friction).
- Weak-identifier lists (common names with no DOB/address) generate disproportionate false-positive volume; risk-based tuning is standard practice.

### Screening Trigger Points in Supply Chain Systems

Screening should not be a one-time onboarding gate — it must re-trigger at each of these events, since lists update continuously (OFAC updates the SDN List on a rolling basis, often multiple times per week):

1. **Vendor/customer master creation** — initial onboarding screen.
2. **Purchase order / sales order creation** — screens counterparty at transaction initiation.
3. **Shipment/logistics booking** — screens freight forwarder, carrier, ultimate consignee, notify party.
4. **Payment processing** — screens beneficiary bank and payee (often duplicated at the banking layer via SWIFT screening, but ERP-level screening remains a compliance control).
5. **Periodic batch re-screening** — full master data re-run against updated lists, typically nightly or on list-publish events.

### Ultimate Consignee and Diversion Risk

Screening the direct counterparty is necessary but insufficient. Compliance architecture must capture the full transaction chain:

- **Consignee** — the receiving party named on shipping documents.
- **Ultimate consignee** — the actual end recipient, may differ from the named consignee in freight-forwarded or distributor transactions.
- **End user** — the party actually using/consuming the item, captured via end-use statements for higher-risk classifications.

Red flags requiring enhanced due diligence: reluctance to provide end-use information, unusual routing through transshipment hubs, payment structured to avoid reporting thresholds, freight forwarder listed as ultimate consignee.

### Data Model for RPS-Aware Supply Chain Systems

```typescript
interface Party {
  id: string;
  legalName: string;
  aliases: string[];
  addresses: Address[];
  countryOfIncorporation: string;
  beneficialOwners: BeneficialOwner[]; // for 50% rule evaluation
  role: 'CUSTOMER' | 'SUPPLIER' | 'CONSIGNEE' | 'ULTIMATE_CONSIGNEE' |
        'FREIGHT_FORWARDER' | 'FINANCIAL_INTERMEDIARY' | 'NOTIFY_PARTY';
}

interface BeneficialOwner {
  partyId: string;
  ownershipPercentage: number;
  isSanctioned: boolean; // resolved via prior screening
}

interface SanctionsScreeningEvent {
  triggerType: 'ONBOARDING' | 'ORDER' | 'SHIPMENT' | 'PAYMENT' | 'BATCH';
  partyIds: string[];
  timestamp: string;
  listVersionHash: string; // pins screening result to specific list snapshot
  results: ScreeningMatch[];
}
```

### Penalties and Enforcement Posture

- OFAC operates on **strict liability** — a violation occurs regardless of intent or knowledge, though penalty severity is affected by whether conduct was willful, reckless, or the result of adequate-but-imperfect controls.
- Penalties calculated per OFAC's Economic Sanctions Enforcement Guidelines, factoring in whether the organization self-disclosed, had a functioning sanctions compliance program, and took remedial action.
- **OFAC's Framework for Compliance Commitments** identifies five pillars regulators expect: management commitment, risk assessment, internal controls, testing/auditing, and training.

### Practical Example

A logistics platform processes a shipment booking:

1. Sales order references `Consignee: Trading Co. LLC, Dubai`.
2. Automated screening returns a fuzzy match (score 91) against an SDN List entry with a similar name and same city.
3. Match lacks a DOB/registration-number identifier on the SDN entry — analyst reviews trade registry data and confirms different legal entity (false positive), documents rationale.
4. Freight forwarder subsequently updates the ultimate consignee field to a different company in a comprehensively sanctioned jurisdiction.
5. Re-screening trigger fires on shipment update → comprehensive sanctions program match → shipment automatically blocked, compliance team escalated, no license exception path exists for comprehensive programs.

### Next Steps

- **OFAC Sanctions Compliance Program (SCP) Five Pillars Implementation**
- **Beneficial Ownership Data Sourcing for 50% Rule Automation**
- **SWIFT/Payment-Layer Sanctions Screening vs ERP-Layer Screening**
- **Transshipment Hub Risk Indicators and Enhanced Due Diligence Triggers**
- **Secondary Sanctions and Extraterritorial Compliance for Non-U.S. Entities**
- **Voluntary Self-Disclosure (VSD) Process and Penalty Mitigation**