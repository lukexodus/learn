## APIs: REST, SOAP, OData, and GraphQL


### Overview

APIs are the connective mechanism underlying nearly every architectural pattern discussed so far — the multi-tier boundary between presentation and application layers, the composable ERP model's inter-service communication, and the integration points with CRM, SCM, PLM, MES, and WMS discussed in Enterprise Systems Landscape. This topic examines the four dominant API paradigms in ERP contexts: their technical structure, trade-offs, and where each fits within the modern ERP landscape.

```mermaid
timeline
    title API Paradigm Adoption in Enterprise Software (svg_diagram)
    1990s-2000s : SOAP - XML-based, formal contracts
    2000s : OData - RESTful convention for enterprise data
    2000s-2010s : REST - lightweight, resource-based
    2015-present : GraphQL - client-specified query flexibility
```

### SOAP (Simple Object Access Protocol)

**Definition**: A protocol-based, XML-only messaging standard for exchanging structured information between systems, built around a formal contract (WSDL — Web Services Description Language) that precisely defines every operation, parameter, and data type an API exposes.

**Key Points**

- **Strict contract enforcement**: Every SOAP service publishes a WSDL file describing its exact interface; client and server code can be auto-generated from this contract, providing strong type safety and validation before runtime.
- **Built-in standards for enterprise concerns**: SOAP has associated WS-* standards (WS-Security, WS-ReliableMessaging, WS-Transaction) that formally address security, guaranteed delivery, and distributed transaction coordination — historically valuable for mission-critical enterprise integrations requiring these guarantees natively rather than through custom implementation.
- **Verbosity and overhead**: SOAP messages carry substantial XML envelope overhead compared to lighter-weight alternatives, and the protocol's strict contract model, while providing safety, makes it comparatively slower to evolve or extend once published, since contract changes can break existing consumers.
- **Continued relevance**: [Inference] SOAP remains present in many Tier 1 ERP systems' legacy integration layers — particularly for financial transactions, EDI-adjacent integrations, and older enterprise integrations built before REST's rise to dominance — even though it is rarely chosen for new API design today.

### REST (Representational State Transfer)

**Definition**: An architectural style (not a strict protocol) for designing networked APIs around **resources** (nouns, e.g., "orders," "customers") manipulated via standard HTTP methods (GET, POST, PUT, PATCH, DELETE), typically exchanging data as JSON.

**Key Points**

- **Resource-oriented design**: Each distinct business entity is exposed as a URL-addressable resource (e.g., `/customers/12345/orders`), with HTTP methods mapping semantically to operations (GET to retrieve, POST to create, PUT/PATCH to update, DELETE to remove).
- **Statelessness**: Each REST request must contain all information needed to process it; the server does not maintain client session state between requests, which simplifies horizontal scaling (any server instance behind a load balancer can handle any request) — directly supporting the independent-scaling benefit discussed in the multi-tier and microservices topics.
- **Lightweight and widely adopted**: JSON payloads are typically far more compact than SOAP's XML envelopes, and REST's reliance on standard HTTP semantics (status codes, caching headers) makes it easier to consume from a broad range of client technologies without specialized tooling — a major factor in REST's dominance for modern web and mobile-facing APIs.
- **Under-specification trade-off**: Because REST is a style rather than a strict standard, there is more variability in how different APIs implement it (pagination conventions, filtering syntax, error response formats differ by vendor), which [Inference] can create friction when integrating multiple REST APIs from different vendors without a shared convention layer.

```mermaid
flowchart LR
    Client[Client Application] -->|GET /orders/123| API[REST API]
    Client -->|POST /orders| API
    Client -->|PATCH /orders/123| API
    Client -->|DELETE /orders/123| API
    API --> DB[(Resource Data Store)]
```

### OData (Open Data Protocol)

**Definition**: A standardized convention layered on top of REST (and, in earlier versions, also usable over other protocols) specifically designed for querying and updating structured enterprise data, with built-in support for filtering, sorting, pagination, and relationship navigation expressed directly in the URL query string.

**Key Points**

- **Standardized query capabilities**: Unlike plain REST (where filtering/sorting conventions vary by API), OData defines a formal query syntax — e.g., `$filter`, `$orderby`, `$top`, `$expand` — allowing clients to request precisely the data slice needed without requiring the API provider to build custom filtering endpoints for every use case.
- **Metadata-driven discoverability**: OData services expose a machine-readable metadata document describing the entity model, similar in spirit to SOAP's WSDL but for RESTful data access, allowing tools to auto-generate client code or dynamically discover the data model.
- **Strong presence in ERP specifically**: [Inference] OData has particularly strong adoption in Microsoft Dynamics 365 and SAP ecosystems (via SAP's Gateway/OData services) as the standard mechanism for exposing ERP business data to external consumers, reflecting its origin as a Microsoft-driven standard specifically aimed at enterprise data access patterns.
- **Relationship navigation**: OData's `$expand` parameter allows a single request to retrieve a resource along with related resources (e.g., an order plus its line items and customer record) in one round-trip, addressing a common pain point in plain REST APIs, which typically require multiple separate requests to assemble related data (the "N+1 request problem").

### GraphQL

**Definition**: A query language and runtime for APIs in which the client specifies exactly which fields and related entities it needs in a single request, and the server returns precisely that shape of data — no more, no less — via a single, typed endpoint rather than many resource-specific URLs.

**Key Points**

- **Client-specified queries eliminate over- and under-fetching**: A traditional REST endpoint returns a fixed data shape per resource, often including fields the client doesn't need (over-fetching) or requiring multiple requests to assemble a complete view (under-fetching, closely related to OData's `$expand` motivation above). GraphQL lets the client request exactly the fields needed, in one request, regardless of how many underlying resources/services must be queried to assemble it.
- **Single endpoint, strongly typed schema**: Unlike REST's many resource URLs, a GraphQL API typically exposes one endpoint, with the full data model described by a strongly typed schema that clients can introspect — providing a discoverability benefit somewhat analogous to OData's metadata document or SOAP's WSDL, but centered on query flexibility rather than a fixed operation contract.
- **Particularly well-suited to composable/microservices ERP**: Because a GraphQL layer can aggregate data from multiple underlying microservices (as discussed in Microservices and Composable ERP) behind a single client-facing query interface, it is frequently used as an API gateway pattern specifically to shield client applications from the complexity of the underlying service decomposition.
- **Caching complexity trade-off**: [Inference] Because GraphQL uses a single endpoint with client-determined query shapes, standard HTTP caching mechanisms (which key on URL) are less straightforward to apply compared to REST's naturally cacheable, resource-specific URLs — GraphQL implementations typically require dedicated caching strategies (e.g., persisted queries, field-level caching) rather than relying on standard HTTP caching infrastructure.

```mermaid
flowchart TD
    Client[Client Application] -->|Single Query: order id, customer name, line items| GQL[GraphQL Endpoint]
    GQL --> OrderSvc[Order Service]
    GQL --> CustSvc[Customer Service]
    GQL --> LineItemSvc[Line Item Service]
    OrderSvc --> GQL
    CustSvc --> GQL
    LineItemSvc --> GQL
    GQL -->|Exactly the requested shape| Client
```

### Comparative Summary

| Dimension | SOAP | REST | OData | GraphQL |
| --- | --- | --- | --- | --- |
| Format | XML only | Typically JSON | Typically JSON (REST-based) | JSON (query language) |
| Contract/schema | Strict (WSDL) | Loose/variable by implementation | Formal metadata document | Strongly typed schema |
| Query flexibility | Low (fixed operations) | Low-moderate (varies by API design) | High (standardized `$filter`, `$expand`, etc.) | Very high (client-specified shape) |
| Endpoint structure | Operation-based | Resource-based (many URLs) | Resource-based with query conventions | Single endpoint |
| Built-in enterprise features (security, transactions) | Strong (WS-* standards) | Minimal (handled externally) | Moderate (inherits REST + OData conventions) | Minimal (handled externally) |
| Typical modern ERP use | Legacy integrations, some financial/EDI contexts | General-purpose public/partner APIs | SAP Gateway, Dynamics 365 data access | API gateways aggregating microservices |

### Selection Considerations in ERP Contexts

**Key Points**

- **Legacy integration constraints**: Organizations integrating with older Tier 1 ERP modules or established EDI-adjacent processes may have no choice but to support SOAP for specific integration points, regardless of preference for newer paradigms.
- **Vendor-driven defaults**: Because OData is deeply embedded in SAP and Microsoft Dynamics ecosystems specifically, organizations building on those platforms will often default to OData for data access simply due to platform convention and tooling support, rather than making an independent paradigm choice.
- **Composable/microservices alignment**: Organizations pursuing the composable ERP strategy discussed in Microservices and Composable ERP frequently adopt GraphQL specifically as the client-facing aggregation layer sitting in front of many underlying REST or gRPC-based microservices, reconciling query flexibility for consumers with independent service decomposition on the backend.
- **New, general-purpose integration development**: For net-new API development without strong legacy or platform constraints, REST remains the most broadly adopted default due to its simplicity, wide tooling support, and alignment with standard HTTP infrastructure (caching, load balancing, monitoring).

**Conclusion**

These four API paradigms are not strictly competing alternatives but represent different points on a trade-off spectrum between contract rigor (SOAP), simplicity and broad compatibility (REST), standardized enterprise query conventions (OData), and client-driven query flexibility (GraphQL). Most real-world enterprise ERP landscapes use a mix — legacy SOAP integrations alongside modern REST/OData data access and, increasingly, GraphQL aggregation layers — reflecting the layered, evolutionary nature of enterprise integration architecture rather than a single clean paradigm choice.

**Related Topics**

- API Gateway Patterns for Aggregating Microservices (see Microservices and Composable ERP)
- WS-Security and Enterprise Message-Level Security Standards
- SAP OData Services (Gateway) and Dynamics 365 Web API Conventions
- GraphQL Federation for Multi-Service Schema Composition
- API Versioning Strategies for Long-Lived Enterprise Integrations