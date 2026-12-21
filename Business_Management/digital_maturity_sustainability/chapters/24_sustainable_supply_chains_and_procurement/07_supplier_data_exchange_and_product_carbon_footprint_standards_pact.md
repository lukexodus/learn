## Supplier Data Exchange and Product Carbon Footprint Standards (PACT)


### Overview

Product Carbon Footprint (PCF) data exchange lets companies share the greenhouse gas emissions of individual products along the value chain. The Partnership for Carbon Transparency (PACT), hosted by the World Business Council for Sustainable Development (WBCSD), is the main industry-led effort to standardize this. It addresses two layers:

1. **Methodology**: how a supplier calculates a cradle-to-gate PCF.
2. **Technology**: how the resulting data is represented and exchanged between different software systems without manual re-keying.

**Key Points**

- A **PCF** is the GHG emissions attributed to one declared unit of a product (for example 1 kg of resin), expressed in $kgCO_2e$.
- **Cradle-to-gate** covers raw material extraction through to the supplier's factory gate. Use and end-of-life are excluded.
- PACT's goal is that **primary, supplier-specific PCFs** replace spend-based or average-factor estimates in a buyer's **Scope 3 Category 1** (purchased goods and services) accounting.
- The Pathfinder Network design emphasizes data sovereignty and confidentiality, integrity of received data, scalability, equality among participants, and openness to all solutions. [wbcsd](https://www.wbcsd.org/news/partnership-for-carbon-transparency-publishes-new-guidance-to-enhance-consistency-of-emissions-data/)

### Why Supplier Data Exchange Matters

Most corporate emissions sit in the value chain (Scope 3), not in direct operations (Scope 1) or purchased energy (Scope 2). Buyers typically estimate supplier emissions in one of three ways:

| Approach | Data basis | Accuracy | Supplier-specific? | Reflects supplier decarbonization? |
| --- | --- | --- | --- | --- |
| Spend-based | Money spent × sector factor | Low | No | No |
| Average-data | Physical quantity × generic emission factor | Medium | No | No |
| Supplier-specific (PCF) | Measured and allocated activity data | High | Yes | Yes |

Spend-based and average-data methods cannot show a buyer that a supplier switched to renewable electricity or a lower-carbon process. Supplier-specific PCFs can, which makes them a procurement lever for supplier selection, contract targets, and product design.

### Standards Landscape

| Standard / Framework | Role | Relationship to PACT |
| --- | --- | --- |
| **GHG Protocol Product Life Cycle Standard** | Corporate-level product accounting requirements | PACT methodology builds on and aligns with it |
| **GHG Protocol Corporate Value Chain (Scope 3) Standard** | Defines Scope 3 categories | PCFs feed Category 1 data |
| **ISO 14067** | International standard for product carbon footprint quantification | PACT is designed to be consistent with it |
| **ISO 14040/14044** | Life cycle assessment (LCA) principles and requirements | Underlying LCA practice |
| **PACT Methodology** | Harmonized cradle-to-gate calculation rules | Core of this topic |
| **PACT Technical Specifications** | Data model and API for exchange | Core of this topic |
| **Industry initiatives** (for example Catena-X in automotive, Together for Sustainability in chemicals) | Sector-specific rules and networks | Build on or integrate with PACT specifications |

### PACT Ecosystem Components

1. **PACT Methodology (formerly the Pathfinder Framework).** Version 2.0 of the framework launched on 26 January 2023, and the methodology was later renamed. Methodology Version 3 was released on 30 April 2025. Version 2 is withdrawn, and PCFs calculated under Version 2 before V3's release remain valid for three years from the day of calculation unless recalculation is otherwise required. [greensutra](https://greensutra.in/question/pcf-data-exchange-pact-pathfinder/)[wbcsd](https://www.wbcsd.org/resources/pact-methodology-version-3/)
2. **Technical Specifications for PCF Data Exchange.** The first specifications, released in June 2022, consisted of a data exchange protocol and data attributes. One secondary source lists version 3.0.3 (November 2025) as current, defining a standardized data model and an HTTP REST API. [Unverified] Confirm the latest version in the official specification repository before implementation. [wbcsd](https://wbcsd.org/news/partnership-for-carbon-transparency-pact-sets-foundations-for-standardized-emissions-data-exchange/)[greensutra](https://greensutra.in/question/pcf-data-exchange-pact-pathfinder/)
3. **Pathfinder Network.** A peer-to-peer network of conformant solutions. Participants do not need to share a vendor, because any conformant system can exchange data with any other.
4. **Conformance testing.** An open-source test suite that solution providers run against their implementation to verify specification compliance.
5. **PACT Catalog.** A directory of solutions that have passed conformance testing.
6. **Data Model Extensions.** Industry-specific attributes layered on the core data model (for example sector-specific data quality or logistics fields).

### Methodology Essentials

#### Boundary and Declared Unit

Every PCF states its **declared unit** (for example kilogram, liter, cubic meter, kilowatt hour, megajoule, ton-kilometer, or square meter) and the amount of product the figure applies to. The boundary is cradle-to-gate.

#### Core Calculation

For one declared unit of product $p$:

$$PCF_p = \alpha_p \cdot \frac{\sum_{i} A_i \cdot EF_i}{Q}$$

where:

- $A_i$ is the activity data for process or input $i$ (for example kWh of electricity, kg of feedstock).
- $EF_i$ is the emission factor for $i$ in $kgCO_2e$ per activity unit, expressed with a stated GWP characterization (for example IPCC AR5 or AR6).
- $\alpha_p$ is the allocation factor assigning a share of shared-process emissions to product $p$.
- $Q$ is the total quantity of the declared unit produced in the reference period.

#### Primary Data Share

The **Primary Data Share (PDS)** indicates how much of the footprint comes from measured, supplier-specific data rather than secondary (database) factors:

$$PDS = \frac{E_{primary}}{E_{total}} \times 100\%$$

Here $E_{primary}$ is the cradle-to-gate emissions calculated from primary data and $E_{total}$ is total cradle-to-gate emissions. A high PDS gives buyers more confidence that the number reflects the actual supply chain.

#### Other Methodological Topics

- **Allocation hierarchy.** Avoid allocation where possible. Otherwise use physical relationships, then economic relationships, as the rules specify.
- **Biogenic carbon.** Biogenic emissions and removals are reported separately from fossil emissions. The data model provides both an excluding-biogenic and an including-biogenic total.
- **Land use change.** Direct land use change (dLUC), land management emissions, and indirect land use change (iLUC) are reported in dedicated fields.
- **Electricity accounting.** Methodology V3 improves electricity accounting and covers technological capture, storage and utilization, land sector emissions and removals, service-based businesses, and step-by-step verification pathways. [wbcsd](https://www.wbcsd.org/resources/pact-methodology-version-3/)
- **Aircraft transport emissions.** Reported separately from other emissions.
- **Exempted emissions.** Cut-off rules apply, and any excluded share must be disclosed.
- **Validity.** A PCF carries a validity period. Rules require recalculation after significant changes or when the period lapses.

**Example: Simple PCF Calculation**

A supplier makes 10,000 kg of a polymer compound in a month. A single production line makes two products, and 70% of shared-process emissions are allocated to this compound.

| Input / Process | Activity ($A_i$) | Emission factor ($EF_i$) | Emissions ($kgCO_2e$) |
| --- | --- | --- | --- |
| Electricity (measured) | 8,000 kWh | 0.40 $kgCO_2e/kWh$ | 3,200 |
| Natural gas (measured) | 2,500 $m^3$ | 2.0 $kgCO_2e/m^3$ | 5,000 |
| Resin feedstock (supplier-specific PCF received) | 9,000 kg | 1.8 $kgCO_2e/kg$ | 16,200 |
| Additive (database factor) | 1,000 kg | 3.0 $kgCO_2e/kg$ | 3,000 |
| **Total** |  |  | **27,400** |

Assume for simplicity that the whole 27,400 $kgCO_2e$ is shared-process emissions subject to the 70% allocation:

$$PCF_p = 0.7 \cdot \frac{27{,}400}{10{,}000} \approx 1.918\ kgCO_2e/kg$$

Emissions from primary data are electricity, gas, and resin (24,400 of 27,400), so:

$$PDS = \frac{24{,}400}{27{,}400} \times 100\% \approx 89\%$$

The figures are illustrative only. Real allocation applies to specific shared processes, not to all inputs.

### Data Model

The exchange unit is the **ProductFootprint** object. Field names and structure vary between specification versions, so the example below follows the widely implemented v2 layout. [Inference] Version 3 adjusts some structures to match Methodology V3, so verify against the specification you target.

**Core attribute groups**

| Group | Purpose | Examples |
| --- | --- | --- |
| Identification and lifecycle | Unique ID, versioning, status | `id`, `version`, `precedingPfIds`, `status`, `created`, `updated` |
| Validity | Reference and validity windows | `validityPeriodStart`, `validityPeriodEnd`, `referencePeriodStart` |
| Company | Who publishes it | `companyName`, `companyIds` |
| Product | What is declared | `productDescription`, `productIds`, `productCategoryCpc`, `productNameCompany` |
| PCF values | The numbers | `declaredUnit`, `unitaryProductAmount`, `pCfExcludingBiogenic`, `pCfIncludingBiogenic`, `fossilGhgEmissions`, `dLucGhgEmissions` |
| Method metadata | How it was calculated | `characterizationFactors`, `crossSectoralStandardsUsed`, `boundaryProcessesDescription`, `allocationRulesDescription` |
| Geography | Where it applies | `geographyCountry`, `geographyRegionOrSubregion` |
| Quality | Confidence indicators | `primaryDataShare`, `dqi`, `exemptedEmissionsPercent` |
| Assurance | Verification status | `assurance` (coverage, level, provider, standard) |

**Example: ProductFootprint (v2-style, abbreviated)**

```json
{
  "id": "3fa85f64-5717-4562-b3fc-2c963f66afa6",
  "specVersion": "2.0.0",
  "version": 1,
  "created": "2026-09-15T08:30:00Z",
  "status": "Active",
  "validityPeriodStart": "2026-01-01T00:00:00Z",
  "validityPeriodEnd": "2026-12-31T23:59:59Z",
  "companyName": "Example Polymers GmbH",
  "companyIds": ["urn:pathfinder:company:customcode:vendor-assigned:EP-001"],
  "productDescription": "Polymer compound grade A",
  "productIds": ["urn:pathfinder:product:customcode:vendor-assigned:PC-A-100"],
  "productCategoryCpc": "34790",
  "productNameCompany": "Compound A",
  "comment": "",
  "pcf": {
    "declaredUnit": "kilogram",
    "unitaryProductAmount": "1",
    "pCfExcludingBiogenic": "1.92",
    "pCfIncludingBiogenic": "1.95",
    "fossilGhgEmissions": "1.90",
    "fossilCarbonContent": "0.55",
    "biogenicCarbonContent": "0.02",
    "characterizationFactors": "AR6",
    "crossSectoralStandardsUsed": ["ISO14067"],
    "productOrSectorSpecificRules": [],
    "biogenicAccountingMethodology": "PEF",
    "boundaryProcessesDescription": "Cradle-to-gate: raw materials, transport to plant, production",
    "referencePeriodStart": "2026-01-01T00:00:00Z",
    "referencePeriodEnd": "2026-06-30T23:59:59Z",
    "geographyCountry": "DE",
    "secondaryEmissionFactorSources": [{"name": "ecoinvent", "version": "3.10"}],
    "exemptedEmissionsPercent": 1.5,
    "exemptedEmissionsDescription": "Office and admin activities",
    "packagingEmissionsIncluded": true,
    "packagingGhgEmissions": "0.03",
    "allocationRulesDescription": "Physical allocation by mass for shared line",
    "primaryDataShare": 89,
    "dqi": {
      "coveragePercent": 95,
      "technologicalDQR": 1.8,
      "temporalDQR": 1.5,
      "geographicalDQR": 1.6,
      "completenessDQR": 1.7,
      "reliabilityDQR": 2.0
    },
    "assurance": {
      "assurance": true,
      "coverage": "PCF calculation",
      "level": "limited",
      "boundary": "Gate-to-gate",
      "providerName": "Example Verifier AG",
      "standardName": "ISO 14064-3"
    }
  }
}
```

Numeric values in the JSON schema are often encoded as strings to avoid floating-point loss. Check the specification for each field.

### API and Authentication

The specification defines an HTTP REST API that every conformant host system implements, with a few core operations.

| Operation | Endpoint (v2 style) | Purpose |
| --- | --- | --- |
| Authenticate | `POST {auth-url}/auth/token` | OAuth 2.0 client-credentials token request |
| List footprints | `GET /2/footprints` | Paginated, filterable list the data owner exposes to the caller |
| Get footprint | `GET /2/footprints/{id}` | Retrieve one ProductFootprint |
| Events | `POST /2/events` | Receive asynchronous CloudEvents (requests, fulfilment, publication) |

Path prefixes change with the major version (for example `/3/` for version 3). Behavior may vary by specification version and host-system implementation.

**Example: Authentication and Retrieval**

```bash
# 1. Obtain an access token (client credentials)
curl -s -X POST "https://auth.supplier.example/auth/token" \
  -u "$CLIENT_ID:$CLIENT_SECRET" \
  -d "grant_type=client_credentials"

# 2. List footprints visible to this client
curl -s "https://pact.supplier.example/2/footprints?limit=10" \
  -H "Authorization: Bearer $ACCESS_TOKEN"

# 3. Fetch a single footprint
curl -s "https://pact.supplier.example/2/footprints/3fa85f64-5717-4562-b3fc-2c963f66afa6" \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

**Output (abbreviated)**

```json
{
  "data": [
    { "id": "3fa85f64-5717-4562-b3fc-2c963f66afa6", "productNameCompany": "Compound A", "pcf": { "pCfExcludingBiogenic": "1.92" } }
  ]
}
```

Pagination is carried by `Link` headers. Error responses use a structured body with a code (for example `BadRequest`, `AccessDenied`, `NoSuchFootprint`, `TokenExpired`, `InternalError`) and a message.

#### Asynchronous Event Flow

Besides synchronous pull, the specification supports event-based exchange, so buyers can request PCFs and suppliers can fulfil them later. Events follow the CloudEvents envelope. In v2 the type names take the form shown below. Check the target version for exact names.

| Event type (v2 form) | Meaning |
| --- | --- |
| `org.wbcsd.pathfinder.ProductFootprintRequest.Created.v1` | Buyer asks a supplier for a PCF |
| `org.wbcsd.pathfinder.ProductFootprintRequest.Fulfilled.v1` | Supplier says the request is satisfied |
| `org.wbcsd.pathfinder.ProductFootprintRequest.Rejected.v1` | Supplier declines the request |
| `org.wbcsd.pathfinder.ProductFootprint.Published.v1` | Supplier notifies that a footprint is available |

```mermaid
sequenceDiagram
    participant B as Buyer System
    participant S as Supplier System
    B->>S: POST /auth/token (client credentials)
    S-->>B: access_token
    B->>S: POST /events (ProductFootprintRequest.Created)
    S-->>B: 200 OK (request received)
    Note over S: Supplier calculates or locates PCF
    S->>B: POST /events (ProductFootprintRequest.Fulfilled)
    B-->>S: 200 OK
    B->>S: GET /footprints/{id}
    S-->>B: ProductFootprint JSON
    Note over B: Ingest into Scope 3 / procurement system
```

### Implementation Examples

#### Supplier Side: Minimal Footprint Server (Python/Flask)

This sketch shows the shape of a host-system endpoint. Production systems need full schema validation, token verification against a real identity provider, per-client access control, and conformance testing.

```python
from flask import Flask, jsonify, request, abort

app = Flask(__name__)

FOOTPRINTS = {
    "3fa85f64-5717-4562-b3fc-2c963f66afa6": {
        "id": "3fa85f64-5717-4562-b3fc-2c963f66afa6",
        "specVersion": "2.0.0",
        "status": "Active",
        "productNameCompany": "Compound A",
        "pcf": {"declaredUnit": "kilogram", "pCfExcludingBiogenic": "1.92"},
    }
}

def require_token():
    auth = request.headers.get("Authorization", "")
    if not auth.startswith("Bearer "):
        abort(401, description="AccessDenied")
    # Validate JWT signature, expiry, scope, and client identity here.

def visible_to_client(footprint, client_id):
    # Enforce data sovereignty: only return footprints the owner shared with this client.
    return True

@app.get("/2/footprints")
def list_footprints():
    require_token()
    limit = int(request.args.get("limit", 100))
    data = [f for f in FOOTPRINTS.values() if visible_to_client(f, "client")]
    return jsonify({"data": data[:limit]})

@app.get("/2/footprints/<pf_id>")
def get_footprint(pf_id):
    require_token()
    pf = FOOTPRINTS.get(pf_id)
    if not pf:
        return jsonify({"code": "NoSuchFootprint", "message": "Not found"}), 404
    return jsonify(pf)

@app.post("/2/events")
def receive_event():
    require_token()
    event = request.get_json(force=True)
    if event.get("type", "").endswith("ProductFootprintRequest.Created.v1"):
        pass  # enqueue a request for the sustainability team or LCA tool
    return "", 200
```

#### Buyer Side: Ingestion Client (Python)

```python
import requests

def get_token(auth_url, client_id, client_secret):
    r = requests.post(f"{auth_url}/auth/token",
                      auth=(client_id, client_secret),
                      data={"grant_type": "client_credentials"}, timeout=30)
    r.raise_for_status()
    return r.json()["access_token"]

def fetch_footprints(base_url, token):
    headers = {"Authorization": f"Bearer {token}"}
    url = f"{base_url}/2/footprints?limit=100"
    while url:
        r = requests.get(url, headers=headers, timeout=30)
        r.raise_for_status()
        yield from r.json()["data"]
        url = r.links.get("next", {}).get("url")  # follow Link-header pagination

def scope3_cat1_emissions(pf, purchased_qty):
    return float(pf["pcf"]["pCfExcludingBiogenic"]) * purchased_qty  # kgCO2e
```

**Output**

For a purchase of 50,000 kg of Compound A with $PCF = 1.92\ kgCO_2e/kg$:

$$E = 1.92 \times 50{,}000 = 96{,}000\ kgCO_2e = 96\ tCO_2e$$

### Data Quality, Verification, and Assurance

- **Data quality indicators.** The data model carries Primary Data Share and data quality ratings (technological, temporal, geographical, completeness, reliability). Buyers should set minimum thresholds in procurement requirements.
- **Assurance.** An `assurance` block records whether and how a PCF was verified (for example scope, level, and provider). [Inference] Many early exchanges are unverified, so buyers often distinguish verified from unverified values in reporting.
- **Version control.** When a supplier corrects or updates a PCF, the new object references its predecessors (`precedingPfIds`), which makes lineage auditable.
- **Recalculation triggers.** Process changes, new electricity contracts, methodology changes, or expired validity periods.

### Governance, Security, and Sovereignty

| Concern | Control |
| --- | --- |
| Confidentiality of supplier data | Share only footprint-level results (not recipes or bills of materials); per-client access rules |
| Authentication | OAuth 2.0 client credentials; short-lived tokens; TLS on all endpoints |
| Integrity | Signed tokens, schema validation, versioned immutable records |
| Interoperability | Conformance testing and listing in the PACT Catalog |
| Auditability | Event logs, preceding-footprint references, assurance metadata |

A buyer's system should treat received PCFs as untrusted input: validate against the schema, check units and ranges, and reject records outside their validity period.

### Regulatory and Market Drivers

- **EU Corporate Sustainability Reporting Directive (CSRD) and the European Sustainability Reporting Standards (ESRS E1):** require value-chain emissions disclosure, which favors primary supplier data.
- **EU Batter Regulation:** requires carbon footprint declarations for certain batteries. [Inference] Exchange formats aligned with PACT can reduce integration effort.
- **EU Ecodesign for Sustainable Products Regulation and Digital Product Passports:** expected to require product-level sustainability data in a machine-readable form.
- **Carbon Border Adjustment Mechanism (CBAM):** concerns embedded emissions of specified imports, using its own regulated calculation rules, which differ from PACT's methodology.
- **Customer requirements:** large buyers increasingly write PCF reporting into supplier codes of conduct and tenders.

### Implementation Roadmap for Procurement Teams

1. **Prioritize categories.** Use spend and emissions hotspots to select the 20% of suppliers or products covering most Scope 3 Category 1 emissions.
2. **Define requirements.** Specify methodology version, declared units, minimum PDS, assurance expectations, and refresh frequency in contracts.
3. **Select conformant solutions.** Choose host systems listed in the PACT Catalog or verify conformance with the test suite.
4. **Pilot with a few suppliers.** Exchange a small set of PCFs end-to-end, then measure data quality and effort.
5. **Integrate with ERP and sustainability reporting.** Map product IDs to material masters and calculate Scope 3 using PCF × purchased quantity.
6. **Use the data.** Compare suppliers, set reduction targets, and feed product design decisions.
7. **Monitor and improve.** Track PDS and verification coverage over time and request recalculation when validity periods lapse.

### Common Pitfalls

- **Mixing methodologies.** Comparing PCFs from different methodology versions or boundaries without checking metadata.
- **Treating the number alone as sufficient.** A PCF without its PDS, geography, validity, and allocation context can mislead.
- **Unit mismatches.** Declared unit differences (kg vs. m³) cause large errors when multiplying by purchased quantity.
- **Stale data.** Using footprints beyond their validity period.
- **Double counting.** Adding supplier PCFs on top of upstream emissions already counted through other categories.
- **Confusing biogenic and fossil totals.** Choose the figure that matches the reporting framework.
- **Skipping conformance.** Systems that deviate from the specification break interoperability.

### Sustainability and Digital Maturity Perspective

PACT supports digital maturity in sustainability practice by moving from spreadsheets and emailed PDFs to standardized, machine-readable, auditable data flows. It reduces manual reconciliation, enables automated Scope 3 updates, and creates a common data layer for procurement, product design, and reporting. Its limits are real: smaller suppliers may lack measurement capability, and the method requires strong data governance.

**Conclusion**

PACT combines a harmonized calculation methodology with an open technical standard for exchanging PCFs between otherwise incompatible systems. Together they let buyers replace estimated Scope 3 data with supplier-specific figures, while suppliers keep control over what they share. Success depends on correct methodology application, data quality discipline, conformant technology, and contractual requirements that make supplier participation routine.

**Related Topics**

- GHG Protocol Scope 3 Category 1 accounting in detail
- ISO 14067 and life cycle assessment practice
- Data Model Extensions for sector-specific attributes (chemicals, automotive, logistics)
- Catena-X and Together for Sustainability PCF exchange initiatives
- Digital Product Passports and EU ecodesign requirements
- PCF assurance, verification, and auditing approaches
- Supplier engagement programs and sustainability-linked procurement contracts
- API security, identity federation, and data sovereignty for supply chain data spaces