## Digital Product Passports and Product Transparency


### Overview

A **Digital Product Passport (DPP)** is a structured, machine-readable data record that describes a specific physical product and is reachable through a data carrier on the product, such as a QR code. Its purpose is to make product information (materials, origin, carbon footprint, repairability, recyclability, compliance) available to the right actors across the product's life: manufacturers, suppliers, regulators, customs, consumers, repairers, and recyclers.

**Product transparency** is the wider discipline of disclosing verifiable product and supply chain information. The DPP is its most formalized, regulation-backed instrument.

**Key Points**

- In the EU, the DPP is the central instrument of the Ecodesign for Sustainable Products Regulation (ESPR), Regulation (EU) 2024/1781.
- The data set depends on the product group, because it is defined product by product in delegated acts or in separate laws such as the Batteries Regulation.
- A DPP is not one central database. It is a federated architecture of product identifiers, data carriers, distributed data repositories, a central registry that acts as a lookup directory, and access control by role.
- The hard part is data supply: DPPs aggregate information that originates in tier-n suppliers, so supplier data exchange, material declarations, and traceability events are prerequisites.
- Compliance shifts from documentation to structured product data management across ERP, PLM, supplier portals, and customer channels.

### Regulatory Landscape

#### ESPR Framework

The ESPR entered into force in July 2024 and establishes the framework, while product-specific requirements follow through delegated acts. The Commission must have the central DPP registry operational by 19 July 2026 under Article 13. Sources differ on whether go-live is dated 19 or 20 July 2026, so confirm the date with the Commission.

The registry going live is not a customs checkpoint that blocks goods, since mandatory obligations arrive product category by product category, each through its own delegated act. The registry is a lookup directory: given a product's unique identifier, typically scanned through a GS1 Digital Link in a QR code, it returns the location of the product's passport data, which is hosted by the economic operator or its chosen service provider.

Indicative timelines for delegated acts reported by secondary sources are:

| Product group | Indicative timing |
| --- | --- |
| Iron and steel | around 2026 |
| Textiles, tires, aluminium | around 2027 |
| Furniture | around 2028 |
| Mattresses | around 2029 |

The transition window indicated for compliance is roughly 18 months from adoption of the sector-specific delegated act. [Unverified] These dates are indicative and subject to Commission adoption, so verify against current official texts.

#### Other Instruments

| Instrument | Relevance |
| --- | --- |
| **Batteries Regulation (EU) 2023/1542** | Introduces a battery passport accessed by QR code; [Unverified] the main passport obligation is commonly cited as applying from February 2027 |
| **Construction Products Regulation** | Provides for a construction product digital passport system |
| **Toy safety rules** | [Unverified] Recent EU toy safety legislation includes a digital product passport requirement |
| **ESPR destruction rules** | [Unverified] Disclosure and restrictions concerning destruction of unsold consumer products such as apparel and footwear |
| **Corporate reporting and due diligence rules** | Create demand for product and supplier data that DPP infrastructure can reuse |
| **Green claims and consumer protection rules** | Raise the standard of evidence for environmental claims that the passport can support |

Outside the EU, equivalent mandates are less formalized. [Inference] Voluntary product transparency schemes and customer-driven data requests are the main drivers there, and exporters to the EU are directly affected.

### Architecture

#### Components

| Component | Function |
| --- | --- |
| **Unique product identifier** | Identifies the product at model, batch, or item level; a unique operator identifier and facility identifier link the product to its actors |
| **Data carrier** | Physical link to the passport: QR code, data matrix, NFC or RFID tag |
| **Identifier resolution** | Converts the scanned identifier into a link to the passport and related resources (for example through a GS1 Digital Link resolver) |
| **Passport data repository** | Stores the passport; hosted by the manufacturer or by a DPP service provider |
| **Central registry** | Directory holding identifiers and registration metadata used to locate and verify passports |
| **Access control layer** | Gives each role (public, supply chain actor, authority, recycler) the data it is entitled to |
| **Digital credentials and signatures** | Prove authenticity and integrity of the passport and its issuer |
| **Backup service** | Independent copy so the passport persists if the operator disappears |
| **Consumer and professional interfaces** | Web views, apps, repair and recycling tools |

```mermaid
flowchart LR
    S[Tier-n suppliers: material declarations, PCFs, certificates] --> A[Manufacturer data aggregation: ERP, PLM, LCA tools]
    A --> R[Passport repository: operator or service provider]
    A --> ID[Unique product identifier and registration]
    ID --> REG[Central DPP registry: lookup directory]
    R --> BK[Independent backup service]
    ID --> DC[Data carrier: QR / Data Matrix / NFC]
    C[Consumer / repairer / recycler / authority] -->|scan| DC
    DC --> RES[Identifier resolver]
    RES --> REG
    REG -->|passport location| R
    R -->|role-based view| C
    R -.->|signature verification| V[Digital credentials issuer / verifier]
```

#### Standards and Technologies

European standardization for the DPP is carried out by the CEN and CENELEC Joint Technical Committee 24 (JTC 24). The table lists technologies commonly associated with DPP design. Exact normative choices are set by the delegated and implementing acts and the resulting standards.

| Area | Typical technologies |
| --- | --- |
| Identifiers | GS1 identifiers (GTIN, serial number, batch), ISO/IEC 15459 registered identifiers |
| Encoding | GS1 Digital Link URIs in QR codes and data matrix; ISO/IEC 18975 for encoding identifiers [Unverified: confirm scope] |
| Data carriers | QR code, GS1 DataMatrix, NFC, RFID |
| Resolution | Link resolvers returning link sets (web linking, RFC 9264 format) |
| Data format | JSON and JSON-LD with shared vocabularies and per-product-group schemas |
| Authenticity | Digital signatures (for example ISO/IEC 20248 structures), W3C Verifiable Credentials, decentralized identifiers |
| Traceability events | GS1 EPCIS for supply chain events |
| Access control | OAuth 2.0 and OpenID Connect, attribute- or role-based access control |
| Carbon data | PCFs exchanged via PACT-conformant APIs |
| Pilots and reference models | CIRPASS-2 pilots; battery passport data models from industry consortia such as Battery Pass and Catena-X |

### Data Content

DPP content is determined per product group. The following categories recur across proposals and pilots.

| Category | Example attributes | Typical audience |
| --- | --- | --- |
| Identity | Model, batch or serial, manufacturer, facility, importer | Public |
| Composition | Materials, recycled content, hazardous or restricted substances, critical raw materials | Public (summary), authorities and recyclers (detail) |
| Environmental performance | Product carbon footprint, energy or water use, durability, repairability score | Public |
| Circularity | Disassembly instructions, spare parts availability, repair information, end-of-life guidance | Repairers, recyclers, consumers |
| Compliance | Declaration of conformity, test reports, certifications | Authorities, customs, market surveillance |
| Supply chain and due diligence | Origin of key materials, supplier list, social and environmental due diligence results | Authorities, selected business partners |
| Lifecycle events | Repairs, ownership transfer, refurbishment, recycling | Authorized actors |

**Access tiers.** Commercially sensitive data (supplier identities, formulations) must be protected, while safety, sustainability, and end-of-life data must be accessible to those who legitimately need it. The data model and access rules must therefore classify each attribute by audience.

### Building the Data: Aggregating Supplier Information

A DPP is only as good as the upstream data. Typical inputs are:

- **Bills of materials** from PLM or ERP with component masses and material codes.
- **Material and substance declarations** from suppliers (for example electronics and automotive material declaration formats, and chemical substance disclosure databases).
- **Supplier PCFs** exchanged through PACT-conformant systems.
- **Certificates** (certified fibre, recycled content, safety, conformity) with validity periods.
- **Traceability events** (production, shipment, transformation, transfer of ownership) from event systems.
- **Repair and service data** from after-sales systems.

Aggregation rules must be explicit. A simplified product carbon footprint from component data:

$$PCF_{product} = \sum_{k} m_k \cdot PCF_k + E_{assembly} + E_{transport}$$

where $m_k$ is the mass of component $k$, $PCF_k$ is its supplier-specific footprint per kilogram, and the remaining terms are manufacturing and inbound logistics emissions. Mass-weighted recycled content across components follows:

$$RC = \frac{\sum_k m_k \cdot r_k}{\sum_k m_k}$$

**Example: Aggregating Passport Values for a Cordless Drill**

| Component | Mass (kg) | PCF (kgCO₂e/kg) | Recycled content | Emissions (kgCO₂e) |
| --- | --- | --- | --- | --- |
| Housing (recycled ABS blend) | 0.40 | 2.5 | 60% | 1.00 |
| Motor assembly | 0.60 | 8.0 | 10% | 4.80 |
| Battery pack | 0.35 | 15.0 | 0% | 5.25 |
| Assembly energy |  |  |  | 0.80 |
| Inbound transport |  |  |  | 0.25 |

$$PCF_{product} = 1.00 + 4.80 + 5.25 + 0.80 + 0.25 = 12.10\ kgCO_2e$$



$$RC = \frac{0.40 \times 0.60 + 0.60 \times 0.10 + 0.35 \times 0}{1.35} = \frac{0.30}{1.35} \approx 22.2\%$$

**Output**

The passport would publish a carbon footprint of about 12.1 $kgCO_2e$ per unit and a recycled content of about 22%, with the component-level data restricted to authorized roles. Values are illustrative and the declared method must follow the applicable delegated act.

### Implementation Examples

#### Identifier and Resolver

A GS1 Digital Link encodes the product identifier as a web address, with the GTIN under application identifier 01 and the serial number under 21:



```
https://id.example.com/01/09506000134352/21/SN-48213
```

A resolver can return different resources depending on the requested link type. A client asks for the link set:

```bash
curl -s -H "Accept: application/linkset+json" \
  "https://id.example.com/01/09506000134352/21/SN-48213"
```

**Output (illustrative)**

```json
{
  "linkset": [{
    "anchor": "https://id.example.com/01/09506000134352/21/SN-48213",
    "https://gs1.org/voc/pip": [{"href": "https://passport.example.com/p/SN-48213/public", "type": "application/json"}],
    "https://gs1.org/voc/repairInfo": [{"href": "https://passport.example.com/p/SN-48213/repair", "type": "text/html"}]
  }]
}
```

Link type names and structure depend on the vocabulary and resolver in use.

#### Passport Builder with Role-Based Views (Python)

```python
import json
import hashlib

def gtin_valid(gtin: str) -> bool:
    """Validate the GS1 check digit for GTIN-8/12/13/14."""
    if not gtin.isdigit() or len(gtin) not in (8, 12, 13, 14):
        return False
    body, check = gtin[:-1], int(gtin[-1])
    total = sum(int(d) * (3 if i % 2 == 0 else 1) for i, d in enumerate(reversed(body)))
    return (10 - total % 10) % 10 == check

def digital_link(base: str, gtin: str, serial: str) -> str:
    return f"{base}/01/{gtin}/21/{serial}"

ATTRIBUTES = [
    {"key": "productName",            "value": "Cordless drill CD-200",          "access": "public"},
    {"key": "carbonFootprintKgCO2e",  "value": 12.1,                              "access": "public"},
    {"key": "recycledContentPct",     "value": 22.2,                              "access": "public"},
    {"key": "repairabilityScore",     "value": 7.8,                               "access": "public"},
    {"key": "disassemblyInstructions","value": "https://passport.example.com/d/CD-200", "access": "recycler"},
    {"key": "substancesOfConcern",    "value": [],                                "access": "authority"},
    {"key": "supplierList",           "value": ["Supplier A", "Supplier B"],       "access": "authority"},
]

ROLE_ACCESS = {
    "public":    {"public"},
    "recycler":  {"public", "recycler"},
    "authority": {"public", "recycler", "authority"},
}

def view_for(role: str):
    allowed = ROLE_ACCESS[role]
    return {a["key"]: a["value"] for a in ATTRIBUTES if a["access"] in allowed}

def integrity_hash(attributes) -> str:
    canonical = json.dumps(attributes, sort_keys=True, separators=(",", ":")).encode()
    return "sha256:" + hashlib.sha256(canonical).hexdigest()

gtin = "09506000134352"
assert gtin_valid(gtin)
print("ID:", digital_link("https://id.example.com", gtin, "SN-48213"))
for role in ("public", "recycler", "authority"):
    print(role, "->", list(view_for(role).keys()))
print("Integrity:", integrity_hash(ATTRIBUTES)[:23] + "...")
```

**Output (illustrative)**



```
ID: https://id.example.com/01/09506000134352/21/SN-48213
public -> ['productName', 'carbonFootprintKgCO2e', 'recycledContentPct', 'repairabilityScore']
recycler -> ['productName', 'carbonFootprintKgCO2e', 'recycledContentPct', 'repairabilityScore', 'disassemblyInstructions']
authority -> ['productName', 'carbonFootprintKgCO2e', 'recycledContentPct', 'repairabilityScore', 'disassemblyInstructions', 'substancesOfConcern', 'supplierList']
Integrity: sha256:<hash prefix>...
```

In production, the integrity hash is replaced by a cryptographic signature issued under the manufacturer's key, verified against a trusted credential, and access decisions come from an identity provider, not from a hard-coded role string.

### Product Transparency Beyond Compliance

| Level | Description | Typical content |
| --- | --- | --- |
| **Basic disclosure** | Static labels and web pages | Ingredients, certifications |
| **Structured data** | Machine-readable, standardized product data | Material composition, footprint, repair information |
| **Verified data** | Third-party assured or digitally signed claims | Assured PCF, certified recycled content |
| **Traceable** | Item or batch-level provenance with event history | Origin, custody, transformation events |
| **Interoperable ecosystem** | Data flows across partners with automated checks | Supplier-to-DPP pipelines, recycler feedback loops |

Business uses include customer-facing sustainability information, procurement screening of suppliers and products, automated regulatory evidence, warranty and repair services, resale and refurbishment, take-back and recycling efficiency, and anti-counterfeit authentication.

### Governance, Security, and Privacy

- **Data ownership and accountability.** The economic operator placing the product on the market is responsible for passport content, even when a service provider hosts it.
- **Longevity.** Passports must remain accessible over the product's lifetime, including after a company ceases operations, which is the purpose of backup providers. [Unverified] Exact retention durations are set per product group.
- **Authenticity.** Signatures and credentials protect against forged or altered passports.
- **Confidentiality.** Trade secrets and supplier relationships need attribute-level protection. Personal data, for example linked to ownership or repair history, falls under data protection law and should be minimized.
- **Cybersecurity.** Authentication, rate limiting, logging, and resilience against abuse of public endpoints are required, because QR codes make the endpoint widely discoverable.
- **Interoperability.** Use open schemas and standard identifiers to avoid lock-in to a single platform.
- **Versioning.** Define how corrections, repairs, and ownership changes update the passport while preserving history.

### Common Pitfalls

- **Treating the DPP as a QR code project.** The effort sits in data collection, quality, and governance, not in the code.
- **Assuming a central database.** The model is federated, and operators remain responsible for hosting or contracting hosting.
- **Ignoring supplier readiness.** Without structured supplier data, passports are incomplete or unreliable.
- **Overexposure of confidential data.** Weak access tiers can reveal supply chain or formulation details.
- **Unverified claims.** Self-declared values without method, evidence, or assurance create compliance and reputational risk.
- **Mixing methodologies.** Footprints or recycled content calculated under different rules should not be compared without metadata.
- **Waiting for final rules.** Product-specific acts arrive in stages, but data foundations (identifiers, BOM quality, supplier exchange) take long to build and can start earlier.
- **Single point of dependency.** A passport hosted only by one provider is a continuity risk.

### Implementation Roadmap

1. **Scope.** Identify which products and markets fall under current and expected delegated acts and other passport requirements.
2. **Inventory data.** Map required attributes against existing data in ERP, PLM, quality, and supplier systems; identify gaps.
3. **Establish identifiers.** Define product, operator, and facility identifiers and the granularity (model, batch, or item).
4. **Engage suppliers.** Request material declarations, supplier-specific PCFs, certificates, and traceability data in standard formats.
5. **Select architecture.** Choose hosting (in-house or service provider), resolver, signature method, and backup arrangements.
6. **Design access control.** Classify each attribute by audience and define role-based permissions.
7. **Build and pilot.** Implement for one product line, generate data carriers, test scanning, and verify registry registration once the framework is available.
8. **Integrate and automate.** Connect passport generation to product master data and change management, so updates flow automatically.
9. **Assure and monitor.** Validate data quality, plan assurance for key claims, and track regulatory updates and standards.

**Conclusion**

Digital Product Passports turn product sustainability and compliance information into structured, verifiable, access-controlled data that follows the product through its life. The EU framework combines unique identifiers, data carriers, distributed repositories, and a central registry that points to the data. Success depends less on the carrier technology than on upstream data quality, supplier engagement, clear governance, and security. Dates, scopes, and technical requirements are still being set through delegated and implementing acts and standards, so teams should verify the current official texts for each product group and market before committing to designs.

**Related Topics**

- Ecodesign for Sustainable Products Regulation and product-group delegated acts
- Battery passport requirements and data models
- GS1 Digital Link, EPCIS, and product identification standards
- Verifiable credentials and decentralized identity for product data
- Supplier Data Exchange and Product Carbon Footprint Standards (PACT)
- Material declaration and substance reporting systems
- Traceability systems and supply chain due diligence data
- Repair, reuse, and remanufacturing enabled by product data
- Sustainable Packaging data and digital labeling