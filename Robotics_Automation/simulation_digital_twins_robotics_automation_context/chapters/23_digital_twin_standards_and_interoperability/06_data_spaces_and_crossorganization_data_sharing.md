## Data Spaces and Cross-Organization Data Sharing


### Overview

A **data space** is an architectural and governance concept for sharing data across organizational boundaries while preserving each participant's **data sovereignty** — the principle that the organization providing data retains control over who accesses it, under what conditions, and for what purpose, even after the data leaves its own infrastructure. Data Spaces defines the interaction of different technological components to promote cross-company data sharing while adhering to data sovereignty principles, in contrast to a conventional API integration or a shared central database, where control over data typically transfers or dilutes once it crosses an organizational boundary.

In digital twin contexts, this matters acutely: a plant's digital twin frequently needs to consume data from suppliers, machine OEMs, logistics partners, or regulatory bodies — none of whom will simply hand over data into a system they don't control. Data spaces provide the technical and legal scaffolding to make this exchange trustworthy, auditable, and reversible, enabling federated digital twins that span multiple independent organizations rather than a single company's IT estate.

### Key Points

- **Data sovereignty is the central design goal**: any data space participant can define the exact conditions under which their data is shared and exert control over how shared data is used by the recipient, even post-transfer.
- **Decentralized by design**: unlike a data marketplace or centralized data lake, there is no single owner of the data space itself; each organization runs its own connector and remains autonomous.
- **Policy-based access control, not just authentication**: access decisions incorporate usage policies (e.g., "may be used for analytics but not resold," "expires after 30 days") rather than a binary access/no-access permission.
- **Key standardization bodies**: the **International Data Spaces Association (IDSA)** defines the conceptual reference architecture model (RAM) and Dataspace Protocol (DSP); **Gaia-X** defines a European trust framework and federation services; the **Eclipse Dataspace Components (EDC)** project provides an open-source reference implementation of both.
- **The Connector is the core technical unit**: each participating organization deploys a connector, which is the endpoint that negotiates contracts, enforces policy, and performs the actual data exchange with other participants' connectors.
- **Industrial adoption via domain-specific data spaces**: initiatives such as **Catena-X** (automotive supply chain) and **Manufacturing-X** apply these data space principles specifically to manufacturing and digital twin data exchange.

### Architecture

#### The Core Components of a Data Space

The connector is the central component, linking the individual participants in a data space and forming the endpoint for the actual data exchange; it handles automatic contract negotiation and the subsequent exchange of data assets. A data-sharing system requires a protocol implementation for policy enforcement among participants.

```mermaid
graph TD
    A[Organization A - Data Provider] --> B[Connector A]
    C[Organization B - Data Consumer] --> D[Connector B]
    B <-->|Dataspace Protocol - DSP| D
    B --> E[Policy Enforcement]
    D --> F[Contract Negotiation]
    B --> G[Federated Catalog]
    D --> G
    H[Identity Provider / Identity Hub] --> B
    H --> D
```

Two architecture components are integral to dataspace connectors according to the current iteration of the Dataspace Protocol: the **Control Plane** and the **Data Plane**.

- **Control Plane**: Handles contract negotiation, policy evaluation, catalog exposure, and orchestration of the data exchange process — the "who can access what, under what terms" logic.
- **Data Plane**: Handles the actual movement of data once a contract has been agreed — the bytes themselves, potentially over any number of underlying transfer protocols (HTTP, S3, Kafka, etc.).

This separation allows the negotiation logic to remain protocol-agnostic while the data plane adapts to whatever transfer mechanism suits the actual dataset.

#### Identity and Trust Establishment

A data space requires participants to prove who they are before any negotiation begins. In a centralized trust model, a central dataspace authority connects identity providers; in a decentralized model, trust can be established via mechanisms such as `did:web`, and it is mandatory that at least one identity provider exists in the data space to vouch for all connected participants' identities.

Gaia-X extends this with **Self-Descriptions**: Gaia-X Credentials are W3C Verifiable Credentials serialized in JSON-LD that aggregate claims about entities (participants, services, resources) as RDF triples, published as Verifiable Presentations. Semantic interoperability for these descriptions is achieved through an ontology aligned with frameworks like DCAT (Data Catalog Vocabulary) for describing resources and the Organization Ontology for describing participants.

#### Contract Negotiation and Policy Enforcement

Before any data moves, connectors negotiate a **usage contract** derived from the provider's declared policy. The Eclipse Dataspace Connector, as the primary reference implementation, offers data assets bundled with usage policies, supports the trusted setup of usage contracts for them, and manages the resulting asset transfer. Policies can express constraints such as time-limited access, purpose limitation, geographic restriction, or prohibition on redistribution — enforced technically by the connector rather than relying solely on a legal agreement outside the system.

### Example: EDC-Style Contract Offer (Conceptual JSON)

```json
{
  "@context": "https://w3id.org/edc/v0.0.1",
  "@type": "ContractOffer",
  "assetId": "urn:asset:motor-fleet-telemetry-2026",
  "policy": {
    "permission": [
      {
        "action": "use",
        "constraint": {
          "leftOperand": "purpose",
          "operator": "eq",
          "rightOperand": "predictive-maintenance-analytics"
        }
      }
    ],
    "prohibition": [
      {
        "action": "distribute"
      }
    ],
    "obligation": [
      {
        "action": "delete",
        "constraint": {
          "leftOperand": "expiryDate",
          "operator": "lteq",
          "rightOperand": "2027-03-31"
        }
      }
    ]
  }
}
```

**Output**

This contract offer permits a consuming digital twin system to use a motor fleet's telemetry data specifically for predictive-maintenance analytics, explicitly prohibits redistributing it to a third party, and obligates deletion of the data by a defined expiry date. The receiving connector's policy enforcement layer is expected to technically honor these terms, not merely note them contractually.

### Relevance to Digital Twins

1. **Federated, Multi-Organization Twins**: A supply-chain digital twin that spans a manufacturer, its Tier-1 suppliers, and a logistics provider requires each party's operational data (inventory levels, machine health, shipment status) without any single party hosting or fully owning the combined dataset — the data space model allows each twin's data source to remain under its originating organization's control while still being queryable as part of a larger federated twin.
2. **Provenance and Trust for Twin Inputs**: Because a data space enforces cryptographically verifiable identity and policy-bound contracts, a digital twin consuming external data can establish stronger provenance guarantees than an ad hoc file transfer or unauthenticated API call — relevant when twin outputs (e.g., predictive maintenance alerts) feed downstream business decisions.
3. **Reusable Semantic Layer Alignment**: Gaia-X's use of DCAT and RDF-based Self-Descriptions dovetails with the broader semantic modeling and ontology practices used within a single organization's digital twin knowledge graph, allowing cross-organizational data to be integrated into a twin's internal semantic model with less translation overhead.
4. **Domain-specific manufacturing data spaces**: Catena-X, built using EDC and supported by major automotive manufacturers and suppliers, demonstrates a working large-scale deployment where component-level digital twin data (traceability, carbon footprint, quality data) is exchanged across dozens of independent organizations using data space principles rather than point-to-point integrations.

```mermaid
graph LR
    A[OEM Digital Twin] -->|Data Space Connector| C[Shared Data Space - e.g. Catena-X]
    B[Tier-1 Supplier Digital Twin] -->|Data Space Connector| C
    D[Logistics Provider System] -->|Data Space Connector| C
    C --> E[Federated Catalog]
    C --> F[Policy-Enforced Data Exchange]
```

### Comparison: Data Spaces vs. Conventional Integration Approaches

| Aspect | Data Space (IDS/Gaia-X/EDC model) | Point-to-Point API Integration | Centralized Data Lake / Marketplace |
| --- | --- | --- | --- |
| Data control after transfer | Retained by provider via enforced usage policy | Typically lost once transferred | Controlled by the platform operator, not the original data owner |
| Trust model | Decentralized identity, verifiable credentials | Bilateral API keys/OAuth, negotiated per pair | Centralized platform trust |
| Scalability across many partners | High — shared protocol, federated catalog | Low — grows quadratically with partner count | High, but at the cost of sovereignty |
| Governance | Multi-stakeholder (IDSA/Gaia-X standards) | Ad hoc, per-integration | Platform-operator-defined |
| Typical fit | Multi-organization digital twins, supply chains | Two systems within trusted boundary | Aggregated analytics where sovereignty is less critical |

### Common Pitfalls in Digital Twin Integration

- **Treating the connector as "just an API gateway"**: A data space connector's contract negotiation and policy enforcement responsibilities are substantively different from a conventional API gateway's authentication/rate-limiting role; underestimating this leads to sovereignty guarantees being only nominally implemented.
- **Skipping the Control Plane / Data Plane separation**: Conflating negotiation logic with data transfer logic makes it difficult to swap transfer protocols later (e.g., moving from HTTP pull to a streaming Kafka feed) without re-architecting the whole integration.
- **Assuming a single data space standard covers everything**: IDS, Gaia-X, and EDC are related but distinct — IDS/IDSA defines conceptual standards and the Dataspace Protocol, Gaia-X defines a European trust framework and federation services, and EDC is a concrete software implementation drawing on both; conflating these can lead to mismatched expectations about what a given deployment actually guarantees.
- [Inference] **Underestimating semantic alignment cost across organizations**: Even with a working data space connector in place, two organizations' digital twins may still use incompatible internal data models; the connector solves the trust and transport problem, but semantic interoperability (see ontology-based modeling) is typically still a separate, non-trivial integration effort layered on top.

### Related Topics

- International Data Spaces Association (IDSA) Reference Architecture Model (RAM) and Dataspace Protocol (DSP)
- Gaia-X Trust Framework, Self-Descriptions, and Federation Services
- Eclipse Dataspace Components (EDC): Connector, Federated Catalog, Identity Hub, Registration Service
- Catena-X and Manufacturing-X as applied manufacturing data spaces
- Self-Sovereign Identity (SSI) and Verifiable Credentials in industrial trust establishment
- Policy languages for usage control (ODRL — Open Digital Rights Language) in data-sharing contracts