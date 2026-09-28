## Comparing MQTT, OPC UA, and REST for IIoT Integration


### Overview

MQTT, OPC UA, and REST (typically over HTTP/HTTPS) represent three distinct architectural approaches to industrial data integration, each optimized for different communication patterns, semantic requirements, and deployment contexts. Rather than being strictly competing alternatives, they frequently coexist within a single IIoT architecture, each serving the role its design is best suited for. Understanding their structural differences — communication model, semantic richness, security architecture, and typical deployment tier — is essential for choosing appropriately rather than defaulting to a single protocol for every integration need.

### Fundamental Communication Models

```mermaid
graph TD
    subgraph MQTT
        MP[Publisher] -->|publish| MB[[Broker]]
        MB -->|subscribe/deliver| MS[Subscriber]
    end
    subgraph "OPC UA"
        OC[Client] <-->|request/response, or PubSub| OS[Server]
    end
    subgraph REST
        RC[Client] -->|HTTP request| RS[Server/Resource]
        RS -->|HTTP response| RC
    end
```

- **MQTT** — broker-mediated publish/subscribe; publishers and subscribers are decoupled in space, time, and synchronization, with no direct knowledge of one another.
- **OPC UA** — dual-model: Client/Server request/response for browsing, reading, writing, and invoking methods on a rich information model, plus a PubSub extension for broker-based or brokerless cyclic data exchange.
- **REST** — client-initiated request/response over HTTP, typically synchronous, stateless between requests, addressing resources via URLs.

**Key Points**

- MQTT and OPC UA PubSub share the decoupled publish/subscribe pattern; REST and OPC UA Client/Server share the request/response pattern — the two protocols named "OPC UA" actually span both communication paradigms depending on which OPC UA service set is used.
- REST's statelessness (each request carries all information needed to process it, independent of prior requests) contrasts with MQTT's and OPC UA's typically stateful sessions (persistent connections, subscriptions, session context).

### Semantic Richness and Information Modeling

This is arguably the most consequential architectural difference among the three:

| Protocol | Semantic Model |
| --- | --- |
| MQTT | None — payloads are opaque bytes; structure and meaning are entirely an application-layer convention (e.g., Sparkplug B) |
| REST | Resource-oriented; meaning conveyed by URL design and payload schema (commonly JSON), but no protocol-level standardized industrial semantics |
| OPC UA | Rich, standardized information modeling built into the protocol itself — types, ObjectTypes, VariableTypes, and companion specifications define standardized, machine-discoverable semantics |

OPC UA's built-in address space, type hierarchy, and companion specification ecosystem allow a generic client to discover *what* a server exposes and *what it means* without prior, out-of-band documentation — a capability neither MQTT nor plain REST provides natively. MQTT and REST both rely entirely on the application layer (a payload schema, a naming convention, or a specification like Sparkplug B) to supply that meaning, since the base protocol itself carries no semantic modeling capability.

**Key Points**

- This difference is a direct consequence of design intent: OPC UA was designed from the outset as an industrial information-modeling framework; MQTT and REST were designed as general-purpose transport/messaging mechanisms and gained industrial semantic conventions only through companion efforts (Sparkplug B for MQTT; no equivalent universally adopted convention for REST in industrial contexts).
- A generic OPC UA client can browse an unfamiliar OPC UA server's address space and infer structure and units; a generic MQTT or REST client cannot do this without prior knowledge of the specific payload schema in use.

### Data Exchange Pattern: Cyclic vs. On-Demand

- **MQTT** — naturally suited to continuous, report-by-exception telemetry streams; a device publishes when its value changes, and any number of subscribers receive it without further requests.
- **OPC UA Client/Server** — naturally suited to on-demand interaction: browsing an address space, reading a specific value at the moment it's needed, invoking a method, or subscribing to a defined set of monitored items with configurable sampling and publishing intervals.
- **REST** — naturally suited to on-demand, discrete transactional interactions: fetching a specific resource's current state, submitting a configuration change, triggering an action — typically not intended for continuous high-frequency streaming (REST-based streaming exists via patterns like long polling or Server-Sent Events, but these are workarounds rather than REST's native design center).

```mermaid
graph LR
    subgraph "Continuous Telemetry"
        MQTT2[MQTT: report-by-exception streaming]
    end
    subgraph "On-Demand Interaction"
        OPCUA2[OPC UA Client/Server: browse, read, write, invoke]
        REST2[REST: discrete resource operations]
    end
    subgraph "Cyclic Subscription"
        OPCUAP[OPC UA PubSub: scheduled DataSet publishing]
    end
```

### Security Architecture

| Protocol | Security Approach |
| --- | --- |
| MQTT | TLS for transport encryption; username/password or client certificates for authentication; authorization typically enforced by the broker (ACLs) rather than the protocol itself |
| OPC UA | Security built into the protocol specification (Part 2 and Part 12): message signing and encryption, X.509 certificate-based authentication for both clients and servers, and standardized security policies negotiated as part of session establishment |
| REST | Relies entirely on the underlying transport (HTTPS/TLS) and whatever authentication scheme the API designer chooses (API keys, OAuth, bearer tokens); no protocol-mandated security model |

**Key Points**

- OPC UA is distinguished by having security as a first-class, standardized part of the specification itself, including mutual authentication between client and server — a property that has made it attractive for direct field-to-enterprise integration where MQTT's or REST's security typically depends more heavily on how the specific deployment chooses to configure the surrounding infrastructure.
- MQTT and REST security is not weaker by protocol design flaw, but the responsibility for choosing and correctly configuring a sufficient security posture (TLS version, cipher suites, authentication method, authorization enforcement) falls more heavily on the implementer, whereas OPC UA's specification more explicitly constrains and standardizes these choices.

### Typical Deployment Tier and Use Case Fit

```mermaid
graph TB
    subgraph "Field / Device Level"
        F1["OPC UA Client/Server: PLC/controller data access"]
        F2["OPC UA FX / PubSub: deterministic controller-to-controller"]
    end
    subgraph "Plant / Edge Level"
        E1["MQTT + Sparkplug B: Unified Namespace telemetry"]
        E2["OPC UA: SCADA-to-controller integration"]
    end
    subgraph "Enterprise / Cloud Level"
        C1["REST APIs: business system integration, dashboards, mobile apps"]
        C2["MQTT: edge-to-cloud bridging"]
    end
    F1 --> E2
    F2 --> E1
    E1 --> C2
    E2 --> C1
```

- **OPC UA** is most common at the controller/PLC-to-SCADA integration layer and increasingly at the field level via OPC UA FX, where its rich semantics and built-in security suit direct multi-vendor device interoperability.
- **MQTT (with Sparkplug B)** is most common as the backbone of a plant-wide Unified Namespace and for edge-to-cloud telemetry bridging, where its lightweight footprint and broker-mediated decoupling suit many-to-many data distribution at scale.
- **REST** is most common at the enterprise integration layer — exposing business system data (MES, ERP) to dashboards, mobile apps, and external partner systems — where discrete, on-demand, stateless request/response fits typical web and application-integration patterns better than a persistent streaming connection.

### Example: A Composite Architecture Using All Three

**Example**

An illustrative (not normative) architecture combining all three protocols according to their respective strengths:



```
PLC (OPC UA Server)
   │  OPC UA Client/Server: read process values, write setpoints
   ▼
Edge Gateway
   │  Publishes contextualized data via MQTT + Sparkplug B
   ▼
MQTT Broker (Unified Namespace)
   │  Subscribed by: Historian, SCADA, Cloud Bridge
   ▼
Cloud Platform
   │  Exposes REST API
   ▼
Mobile Dashboard / Partner System (on-demand queries via REST)
```

In this pattern, OPC UA handles rich, secure, semantically self-describing field-to-edge access; MQTT/Sparkplug B handles scalable plant-wide and edge-to-cloud distribution; and REST handles discrete, on-demand access for enterprise applications and external consumers who need occasional queries rather than a continuous data feed.

### Comparative Summary Table

| Dimension | MQTT | OPC UA | REST |
| --- | --- | --- | --- |
| Communication model | Publish/subscribe (broker) | Client/server + PubSub | Request/response |
| Built-in semantics | None (needs Sparkplug B or similar) | Rich, standardized information model | None (needs application-defined schema) |
| Best-suited pattern | Continuous streaming telemetry | On-demand browsing/read/write + structured subscriptions | Discrete, on-demand transactional operations |
| Security | TLS + broker ACLs (implementation-dependent) | Built into the specification (certificates, signing, encryption) | HTTPS + implementer-chosen auth scheme |
| Typical tier | Plant-wide UNS, edge-to-cloud | Controller/PLC-to-SCADA, field-level (via FX) | Enterprise integration, external APIs |
| Payload format | Application-defined (often Sparkplug B Protobuf) | Standardized OPC UA binary or XML encoding | Typically JSON |

### Choosing Among Them

[Inference] Because these three protocols address different architectural needs rather than competing head-to-head for identical use cases, the choice in practice is rarely "MQTT versus OPC UA versus REST" for a given integration point, but rather which protocol's design center best matches that specific integration's communication pattern (streaming vs. on-demand), semantic requirements (self-describing vs. application-defined), and deployment tier (field, plant, or enterprise); most mature IIoT architectures deploy more than one of these protocols simultaneously, bridged through gateways, rather than standardizing on a single choice throughout the entire data pipeline.

### Conclusion

MQTT, OPC UA, and REST occupy distinct and largely complementary roles within IIoT integration architectures. MQTT excels at scalable, decoupled, continuous telemetry distribution, particularly as the backbone of a Unified Namespace, but carries no built-in semantics of its own. OPC UA provides rich, standardized information modeling and built-in security suited to direct, semantically self-describing device and controller integration. REST provides simple, stateless, on-demand access well suited to enterprise system integration and external-facing APIs. Effective IIoT architectures typically combine all three, using gateways and bridges to translate between them at the boundaries where their respective strengths are most needed.

**Related Topics**

- Unified Namespace Concepts in IIoT Architectures
- OPC UA Client/Server vs. PubSub Communication Models
- Sparkplug B Payload Specification and State Management
- Companion Specifications and Semantic Interoperability
- REST API Design Patterns for Industrial System Integration
- Protocol Gateways and Bridging Strategies for Multi-Tier IIoT Architectures