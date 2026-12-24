## APIs, Integration and Event Driven Architecture


### Definition and Purpose

An **API (Application Programming Interface)** is a defined contract through which one software component exposes capabilities or data to another. **Integration** is the discipline of connecting applications, data stores, and business processes so they exchange information reliably and consistently. **Event-Driven Architecture (EDA)** is an architectural style in which components communicate by producing and reacting to **events**, which are immutable records that something happened, rather than by calling each other directly and waiting for answers.

Together, these three topics describe how an organization's systems talk to each other. In a modernization program they determine whether legacy and cloud systems can evolve independently or remain tightly entangled.

| Term | Core idea | Example |
| --- | --- | --- |
| API | A published contract for requesting data or actions | `GET /documents/{id}` returns a document record |
| Integration | Moving and transforming data or triggering behavior across systems | Synchronizing citizen records between a registry and a billing system |
| Event | An immutable fact about something that already happened | `DocumentApproved` with the document ID and timestamp |
| Command | A request for something to happen in the future | `ApproveDocument` |
| Query | A request for current state, with no side effects | "List pending documents" |
| Message | A generic envelope carrying a command, event, or data | A queue entry |

**Key Points**

- An API is a **product with consumers**, not just an interface. It needs ownership, documentation, versioning, and lifecycle management.
- Integration style (synchronous, asynchronous, batch, streaming) should be chosen per interaction based on coupling, latency, and reliability needs.
- Events describe **facts**, so they are named in the past tense and are not changed after publication.
- EDA reduces **temporal and structural coupling**, but it increases the cost of reasoning about end-to-end behavior, testing, and debugging.

### Why It Matters for Digital Maturity & Sustainability

| Concern | How APIs, integration, and EDA affect it |
| --- | --- |
| Digital maturity | Mature organizations expose capabilities through governed, reusable interfaces instead of point-to-point connections and spreadsheet handoffs. |
| Modernization sequencing | A stable API layer lets legacy systems be replaced behind the interface without breaking consumers (the strangler pattern). |
| Interoperability | Open, standards-based interfaces enable data exchange between agencies, partners, and vendors. |
| Resilience | Asynchronous messaging can absorb load spikes and tolerate temporary downstream outages. [Inference] The benefit depends on correct retry, idempotency, and dead-letter handling. |
| Data quality and duplication | Publishing authoritative data through APIs and events reduces uncontrolled copies and manual re-keying. |
| Cost | Reuse reduces repeated integration work, but unmanaged integration sprawl increases long-term maintenance cost. |
| Sustainability | Event-driven and on-demand processing can avoid always-on polling and idle capacity. [Inference] Net energy impact depends on message volume, broker efficiency, and how much redundant data is moved and stored. |

### Integration Styles

| Style | Description | Typical use | Main risk |
| --- | --- | --- | --- |
| **Point-to-point** | Direct connections between two systems | Small estates, quick fixes | Connection count grows roughly as $n(n-1)/2$ |
| **Hub-and-spoke / ESB** | Central broker mediates routing and transformation | Legacy enterprise integration | Central bottleneck and logic sprawl |
| **API-led** | Layered, reusable APIs expose systems and compose capabilities | Digital channels, partner access | Governance overhead if over-layered |
| **Messaging (queues, topics)** | Asynchronous exchange through a broker | Decoupled workflows, load leveling | Ordering, duplication, and visibility challenges |
| **Event streaming** | Durable, replayable ordered logs of events | Real-time data pipelines, analytics | Operational complexity, schema evolution |
| **Batch / file transfer** | Scheduled bulk exchange | Legacy systems, large periodic loads | Latency, error recovery, and stale data |
| **Data replication / CDC** | Changes captured from a source database and propagated | Read replicas, migration, analytics feeds | Coupling to internal schemas |
| **iPaaS / low-code integration** | Managed integration platform with connectors | SaaS-to-SaaS integration | Platform lock-in, hidden complexity |

The number of possible point-to-point connections between $n$ systems is:

$$C_{\text{p2p}} = \frac{n(n-1)}{2}$$

**Example**

With 12 systems, $C_{\text{p2p}} = \frac{12 \times 11}{2} = 66$ potential connections. With a shared hub or event backbone, each system needs roughly one connection, giving about 12. This is the basic maintenance argument for a shared integration layer, although a hub introduces its own dependency.

### API Fundamentals

#### API Styles

| Style | Characteristics | Best fit | Considerations |
| --- | --- | --- | --- |
| **REST (HTTP resource-oriented)** | Resources identified by URLs, standard HTTP methods, stateless interactions | Most public and internal business APIs | Over-fetching or under-fetching for complex views |
| **GraphQL** | Client specifies the exact data shape in a single query | Rich front ends with varied data needs | Query cost control, caching, and authorization complexity |
| **gRPC** | Binary, contract-first RPC over HTTP/2 with Protocol Buffers | Internal, high-performance service-to-service calls | Limited browser support, tooling needs |
| **SOAP / WS-*** | XML-based, formal contracts and standards | Legacy and some regulated integrations | Verbosity and complexity |
| **Webhooks** | Provider calls the consumer's HTTP endpoint when something happens | Lightweight event notification to external parties | Delivery guarantees, security of callback endpoints |
| **Async APIs** | Contracts for message and event channels | Event-driven interfaces | Tooling less uniform than for REST |

#### REST Design Principles

1. **Model resources as nouns**, for example `/documents` and `/documents/{id}`, and use HTTP methods for actions.
2. **Use methods correctly.** `GET` is safe and idempotent, `PUT` and `DELETE` are idempotent, and `POST` is generally neither safe nor idempotent.
3. **Return meaningful status codes** (`200`, `201`, `204`, `400`, `401`, `403`, `404`, `409`, `422`, `429`, `500`, `503`).
4. **Use a consistent error format.** RFC 9457 (Problem Details for HTTP APIs) defines a standard structure.
5. **Support pagination, filtering, and sorting** on collections to protect performance.
6. **Design for idempotency** on unsafe operations, for example through an `Idempotency-Key` header.
7. **Version deliberately** and avoid breaking changes within a version.
8. **Document with a machine-readable contract**, commonly OpenAPI for HTTP APIs.

#### Example: OpenAPI Contract

A minimal OpenAPI 3.0 description for a document service:

```yaml
openapi: 3.0.3
info:
  title: Document Service API
  version: 1.0.0
paths:
  /documents/{id}:
    get:
      summary: Get a document by ID
      parameters:
        - name: id
          in: path
          required: true
          schema:
            type: string
      responses:
        "200":
          description: The document
          content:
            application/json:
              schema:
                $ref: "#/components/schemas/Document"
        "404":
          description: Document not found
          content:
            application/problem+json:
              schema:
                $ref: "#/components/schemas/Problem"
components:
  schemas:
    Document:
      type: object
      required: [id, title, status]
      properties:
        id:
          type: string
        title:
          type: string
        status:
          type: string
          enum: [draft, pending, approved, archived]
    Problem:
      type: object
      properties:
        type:
          type: string
        title:
          type: string
        status:
          type: integer
        detail:
          type: string
```

**Output**

A successful request `GET /documents/DOC-1042` could return:

```json
{"id": "DOC-1042", "title": "Annual Budget Report", "status": "approved"}
```

A request for an unknown ID could return status `404` with a body such as:

```json
{"type": "about:blank", "title": "Not Found", "status": 404, "detail": "Document DOC-9999 does not exist"}
```

#### API Versioning and Compatibility

| Change | Backward compatible? | Notes |
| --- | --- | --- |
| Add an optional response field | Yes | Consumers must ignore unknown fields (tolerant reader) |
| Add an optional request parameter | Yes | Defaults must preserve old behavior |
| Add a new endpoint | Yes |  |
| Remove or rename a field | No | Requires a new version or a deprecation period |
| Change a field's type or meaning | No | Requires a new version |
| Make an optional parameter required | No | Breaks existing callers |
| Tighten validation | Often no | May reject previously accepted requests |

Common versioning approaches include path versions (`/v1/`), header or media-type versions, and additive-only evolution with deprecation. Each approach has trade-offs, and a published deprecation policy matters more than the specific mechanism.

### API Security

| Control | Purpose |
| --- | --- |
| **Authentication** | Verify the caller. Common approaches include OAuth 2.0 and OpenID Connect for users and delegated access, and mutual TLS or signed tokens for service-to-service calls. |
| **Authorization** | Verify the caller may perform the action on the specific resource, including object-level checks. |
| **Transport encryption** | TLS for all traffic. |
| **Input validation** | Validate and bound all inputs against the contract. |
| **Rate limiting and quotas** | Protect availability and enforce fair use. |
| **Least-privilege scopes** | Issue tokens with only the access needed. |
| **Secrets management** | Avoid static keys in code, and prefer short-lived credentials. |
| **Audit logging** | Record who accessed what, without logging sensitive payloads unnecessarily. |
| **Data minimization** | Return only the fields the consumer needs. |

**Key Points**

- **Broken object-level authorization** (allowing a caller to access another user's resource by changing an ID) is consistently listed among the most serious API risks in the OWASP API Security Top 10. Check authorization on every request, not only at the gateway.
- A gateway enforces common controls, but it cannot replace authorization logic inside the service.
- Treat internal APIs with the same discipline as external ones. [Inference] Network location alone is an unreliable trust boundary.

### API Management and Gateways

An **API gateway** is an entry point that handles cross-cutting concerns before requests reach backend services. **API management** adds the lifecycle layer around it.

| Capability | Description |
| --- | --- |
| Routing and aggregation | Direct requests to backends and optionally compose responses |
| Authentication and throttling | Central enforcement of identity, quotas, and rate limits |
| Transformation | Protocol or payload adaptation, used sparingly |
| Developer portal | Catalog, documentation, onboarding, and API keys |
| Analytics and monitoring | Usage, latency, error rates, and consumer insight |
| Lifecycle management | Publication, versioning, deprecation, and retirement |
| Policy enforcement | Consistent security and compliance rules |

Avoid placing business logic in the gateway. Logic hidden there is hard to test, version, and own.

### Integration Patterns

Many reliable integration designs are variations on a small set of named patterns, widely catalogued in the Enterprise Integration Patterns literature.

| Pattern | Purpose |
| --- | --- |
| **Message Channel (queue)** | Point-to-point delivery where one consumer processes each message |
| **Publish-Subscribe (topic)** | Deliver a copy of each event to every interested subscriber |
| **Content-based router** | Route messages according to their content |
| **Message translator / canonical model** | Convert between formats; use a canonical model carefully to avoid a central bottleneck |
| **Aggregator and splitter** | Combine or break up messages |
| **Dead letter queue** | Hold messages that repeatedly fail for inspection and replay |
| **Idempotent receiver** | Ensure repeated delivery of the same message has a single effect |
| **Claim check** | Store a large payload separately and pass only a reference |
| **Anti-corruption layer** | Translate between a legacy model and a modern one to protect the new design |
| **Strangler fig** | Gradually route functionality from a legacy system to new components |
| **Circuit breaker** | Stop calling a failing dependency temporarily to prevent cascading failure |
| **Retry with backoff** | Re-attempt transient failures with increasing delay |

#### Synchronous vs. Asynchronous Interaction

| Dimension | Synchronous (request/response) | Asynchronous (messaging/events) |
| --- | --- | --- |
| Caller waits for result | Yes | No |
| Temporal coupling | High: both must be available | Low: broker buffers |
| Latency visibility | Immediate | Eventual |
| Error handling | Direct error to caller | Retries, dead letters, compensation |
| Debugging | Simpler call trace | Requires correlation IDs and distributed tracing |
| Best fit | Queries and user-facing interactions needing an answer | Workflows, notifications, data propagation |

Availability in a synchronous chain multiplies. For $k$ services in series with availabilities $A_i$:

$$A_{\text{chain}} = \prod_{i=1}^{k} A_i$$

**Example**

Five services in a synchronous call chain, each 99.9% available, give $0.999^5 \approx 0.995$, or about 99.5%. That is roughly 5 times the unavailability of a single service. Placing a queue between non-critical steps removes them from the user's critical path. Real components are not fully independent, so treat this as an approximation.

### Event-Driven Architecture

#### Core Concepts

| Concept | Meaning |
| --- | --- |
| **Producer** | Component that detects a state change and publishes an event |
| **Consumer** | Component that subscribes and reacts |
| **Broker / event backbone** | Infrastructure that receives, stores, and delivers events |
| **Topic / stream** | Named channel or ordered log of events |
| **Subscription / consumer group** | Mechanism by which consumers receive events, possibly sharing load |
| **Partition** | Subdivision of a stream that provides parallelism and per-key ordering |
| **Offset / position** | A consumer's place in a stream, enabling replay |
| **Schema** | The structure of an event payload, ideally versioned in a registry |

#### Types of Events

| Type | Content | Trade-off |
| --- | --- | --- |
| **Event notification** | Minimal data, usually an ID and event type | Small and loosely coupled, but consumers call back for details |
| **Event-carried state transfer** | Includes the changed data | Consumers need no callback, but payloads are larger and schemas matter more |
| **Domain event** | Business-meaningful fact in domain language | Strong alignment with the business, requires domain modeling |
| **Change data event** | Reflects a database row change | Easy to produce, but couples consumers to internal schema |

#### Event Delivery Guarantees

| Guarantee | Meaning | Consequence |
| --- | --- | --- |
| At-most-once | Delivered zero or one times | Possible loss, no duplicates |
| At-least-once | Delivered one or more times | No loss, possible duplicates; requires idempotent consumers |
| Exactly-once (effect) | Processing effect occurs once | Achieved through platform features plus idempotency and transactions, with scope limits that vary by product |

At-least-once delivery combined with **idempotent consumers** is the most common practical design.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" font-family="Arial, Helvetica, sans-serif">
<rect width="800" height="380" fill="#ffffff" />
<text x="400" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Event-Driven Architecture Flow (svg_diagram)</text>
<rect x="30" y="140" width="150" height="80" rx="8" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<text x="105" y="172" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Producer</text>
<text x="105" y="194" font-size="11" text-anchor="middle" fill="#1a1a1a">Document Service</text>
<rect x="260" y="110" width="200" height="140" rx="8" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="360" y="136" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Event Broker</text>
<text x="360" y="162" font-size="11" text-anchor="middle" fill="#1a1a1a">Topic: document.events</text>
<text x="360" y="182" font-size="11" text-anchor="middle" fill="#1a1a1a">Partitions, retention, replay</text>
<text x="360" y="202" font-size="11" text-anchor="middle" fill="#1a1a1a">Schema registry</text>
<text x="360" y="232" font-size="11" text-anchor="middle" fill="#1a1a1a">Dead letter topic</text>
<rect x="560" y="50" width="200" height="70" rx="8" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="660" y="80" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Consumer A</text>
<text x="660" y="100" font-size="11" text-anchor="middle" fill="#1a1a1a">Notification Service</text>
<rect x="560" y="150" width="200" height="70" rx="8" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="660" y="180" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Consumer B</text>
<text x="660" y="200" font-size="11" text-anchor="middle" fill="#1a1a1a">Search Indexer</text>
<rect x="560" y="250" width="200" height="70" rx="8" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="660" y="280" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Consumer C</text>
<text x="660" y="300" font-size="11" text-anchor="middle" fill="#1a1a1a">Analytics Pipeline</text>
<line x1="180" y1="180" x2="258" y2="180" stroke="#37474f" stroke-width="2" marker-end="url(#ea)" />
<line x1="460" y1="150" x2="558" y2="90" stroke="#37474f" stroke-width="2" marker-end="url(#ea)" />
<line x1="460" y1="185" x2="558" y2="185" stroke="#37474f" stroke-width="2" marker-end="url(#ea)" />
<line x1="460" y1="220" x2="558" y2="280" stroke="#37474f" stroke-width="2" marker-end="url(#ea)" />
<text x="219" y="170" font-size="10" text-anchor="middle" fill="#1a1a1a">publish</text>
<text x="510" y="112" font-size="10" text-anchor="middle" fill="#1a1a1a">subscribe</text>
<text x="360" y="355" font-size="11" text-anchor="middle" fill="#1a1a1a">Producers do not know which consumers exist</text>
</svg>

#### Event Design Guidelines

1. **Name events in the past tense** and in business language, for example `DocumentApproved` rather than `UpdateDocumentStatus`.
2. **Include an envelope**: unique event ID, type, source, timestamp, schema version, and correlation ID.
3. **Keep events immutable.** Corrections are new events.
4. **Choose key and partitioning deliberately.** Ordering is typically guaranteed only within a partition, so events that must be ordered share a key.
5. **Version schemas** and enforce compatibility rules (for example, backward or forward compatibility) through a registry.
6. **Avoid leaking internal data models.** Publish a stable, intentional contract.
7. **Minimize sensitive data** in events, since events may be retained and replayed for long periods.

A widely used standard envelope format for events is **CloudEvents**, a CNCF specification that defines common metadata attributes.

#### Example: Event Envelope

```json
{
  "specversion": "1.0",
  "id": "evt-7f3c9a",
  "source": "/services/documents",
  "type": "com.example.document.approved",
  "time": "2026-10-02T09:15:00Z",
  "datacontenttype": "application/json",
  "correlationid": "req-55a1",
  "data": {
    "documentId": "DOC-1042",
    "approvedBy": "user-218",
    "version": 3
  }
}
```

### Core EDA Patterns

| Pattern | Description | Benefit | Risk |
| --- | --- | --- | --- |
| **Publish-subscribe** | Producers publish, any number of consumers subscribe | Loose coupling, easy extension | Hidden dependencies; hard to see who reacts |
| **Event notification** | Small event signals a change | Simplicity | Chatty callbacks |
| **Event-carried state transfer** | Event includes the data | Consumer autonomy | Data duplication, schema coupling |
| **Event sourcing** | State stored as an append-only sequence of events | Full audit trail, temporal queries, replay | Complexity, schema evolution, rebuild time |
| **CQRS** | Separate write model and read model | Optimized reads, scalable queries | Eventual consistency, added moving parts |
| **Saga (choreography)** | Services react to each other's events to complete a distributed process | No central coordinator | Hard to follow overall flow |
| **Saga (orchestration)** | A coordinator directs steps and compensations | Explicit process, easier monitoring | Central component to maintain |
| **Transactional outbox** | Write the event to an outbox table in the same transaction as the state change, then publish it separately | Avoids dual-write inconsistency | Needs a relay or CDC publisher |
| **Inbox / idempotency table** | Record processed message IDs | Safe handling of duplicates | Storage and cleanup |
| **Dead letter queue** | Quarantine poison messages | Prevents blocking, supports analysis | Needs monitoring and replay process |

```mermaid
sequenceDiagram
    participant S as Document Service
    participant DB as Service Database
    participant R as Outbox Relay
    participant B as Event Broker
    participant C as Notification Service
    S->>DB: Begin transaction
    S->>DB: Update document status
    S->>DB: Insert event into outbox table
    S->>DB: Commit transaction
    R->>DB: Poll or capture new outbox rows
    R->>B: Publish DocumentApproved
    R->>DB: Mark outbox row as published
    B->>C: Deliver DocumentApproved
    C->>C: Check inbox for event ID
    C->>C: Process if not seen, record ID
```

The transactional outbox avoids the **dual-write problem**: if a service updates its database and then publishes to a broker as two independent steps, a failure between them leaves the two out of sync.

### Example: Idempotent Event Consumer

A minimal consumer that tolerates duplicate delivery by recording processed event IDs. This is a conceptual in-memory sketch. A production system would use a durable store and an atomic check-and-record operation.

```python
from __future__ import annotations

import json
from dataclasses import dataclass, field


@dataclass
class NotificationConsumer:
    processed_ids: set[str] = field(default_factory=set)
    sent: list[str] = field(default_factory=list)

    def handle(self, raw_event: str) -> str:
        event = json.loads(raw_event)
        event_id = event["id"]
        if event_id in self.processed_ids:
            return f"skipped duplicate {event_id}"
        if event["type"] == "com.example.document.approved":
            doc_id = event["data"]["documentId"]
            self.sent.append(f"Notification sent for {doc_id}")
        self.processed_ids.add(event_id)
        return f"processed {event_id}"


if __name__ == "__main__":
    consumer = NotificationConsumer()
    message = json.dumps({
        "id": "evt-7f3c9a",
        "type": "com.example.document.approved",
        "data": {"documentId": "DOC-1042"},
    })
    print(consumer.handle(message))
    print(consumer.handle(message))  # duplicate delivery
    print(consumer.sent)
```

**Output**

```text
processed evt-7f3c9a
skipped duplicate evt-7f3c9a
['Notification sent for DOC-1042']
```

The duplicate delivery is detected and produces no second notification. In a real deployment, the check and the side effect should be made atomic, otherwise a crash between them can still lead to duplicates or lost work.

### Messaging and Streaming Technologies

Product names and capabilities change frequently, so verify current documentation before selecting a technology.

| Category | Characteristics | Typical examples (by category) |
| --- | --- | --- |
| **Message queue broker** | Routing, acknowledgments, per-message delivery, usually transient storage | AMQP-based brokers, managed queue services |
| **Pub/sub service** | Topic-based fan-out, often fully managed | Cloud-provider pub/sub services |
| **Distributed log / streaming platform** | Durable, partitioned, replayable ordered logs; consumers track offsets | Kafka-compatible platforms, managed streaming services |
| **Stream processing** | Continuous computation over streams (filtering, joins, windows) | Stream processing frameworks and managed services |
| **Event router / bus** | Rule-based routing of events between services | Cloud event bus services |
| **iPaaS** | Prebuilt connectors and visual flows | Managed integration platforms |

**Choosing between a queue and a log**

| Question | Leans toward queue | Leans toward log / streaming |
| --- | --- | --- |
| Is each message consumed once by one worker? | Yes | No, many independent readers |
| Is replay of history needed? | No | Yes |
| Is high throughput and long retention needed? | Moderate | Yes |
| Is per-message routing and priority needed? | Yes | Less natural |

### Consistency, Ordering, and Failure Handling

| Challenge | Approach |
| --- | --- |
| **Eventual consistency** | Accept and design for a window where consumers see stale data; communicate this in the user experience |
| **Ordering** | Partition by entity key; design consumers to tolerate out-of-order events using versions or timestamps |
| **Duplicates** | Idempotent consumers and deduplication by event ID |
| **Poison messages** | Limited retries, then dead letter queue with alerting |
| **Schema evolution** | Compatibility rules, schema registry, tolerant readers, and consumer-driven contract tests |
| **Backpressure** | Bounded queues, consumer scaling, and rate controls |
| **Distributed transactions** | Prefer sagas with compensating actions over two-phase commit across services |
| **Replay** | Make consumers replay-safe, and know the side effects (such as outbound emails) a replay could repeat |
| **Observability** | Correlation IDs propagated across events, distributed tracing, consumer lag monitoring |

Consumer lag, the number of events waiting to be processed, is a key health metric:

$$\text{Lag} = O_{\text{latest}} - O_{\text{committed}}$$

where $O_{\text{latest}}$ is the newest offset in a partition and $O_{\text{committed}}$ is the offset the consumer group has processed. Sustained growth indicates that the consumers cannot keep up with the production rate.

**Example**

If the newest offset is 1,250,000 and the consumer has committed 1,238,000, the lag is 12,000 events. If consumers process 400 events per second and production averages 300 per second, the backlog drains at a net 100 events per second, or about 120 seconds. If production exceeds consumption, the lag grows without bound until capacity is added.

### Observability and Operations

| Area | Practice |
| --- | --- |
| API metrics | Request rate, error rate, and latency percentiles per endpoint and consumer |
| Event metrics | Publish rate, consumer lag, dead letter counts, retry rates |
| Tracing | Propagate trace and correlation IDs through APIs and events |
| Logging | Structured logs with event and request IDs, avoiding sensitive payloads |
| Service-level objectives | Targets for availability, latency, and freshness (how stale data can become) |
| Contract testing | Automated checks that providers still meet consumer expectations |
| Catalogs | A registry of APIs, event types, owners, and consumers (for example, an API catalog plus an event catalog) |
| Runbooks | Documented procedures for replay, dead letter handling, and broker failover |

### Governance

| Element | Description |
| --- | --- |
| **API and event standards** | Naming, error formats, security, versioning, and documentation rules |
| **Ownership** | Every API and event stream has a named owning team and a defined lifecycle stage |
| **Design review** | Lightweight review of new public interfaces before release |
| **Catalog and discoverability** | A searchable inventory to prevent duplicate or shadow interfaces |
| **Deprecation policy** | Notice periods and migration support for consumers |
| **Data governance alignment** | Classification, retention, and privacy rules apply to events and API payloads |
| **Open standards preference** | Use widely adopted specifications (OpenAPI, AsyncAPI, CloudEvents, OAuth 2.0) where practical to improve interoperability |
| **Federated governance** | Central standards with delegated team ownership, to avoid a central bottleneck |

For public-sector or multi-agency environments, interoperability frameworks and data-sharing agreements often add requirements on top of technical standards. Verify the applicable national and local rules.

### Modernization Use Cases

| Scenario | Approach |
| --- | --- |
| Legacy system with no interface | Wrap with an API facade or an anti-corruption layer; expose stable contracts while internals change |
| Replacing a monolith incrementally | Strangler fig routing at the API layer, with events to synchronize data during transition |
| Synchronizing master data across systems | Publish change events from the system of record; consumers maintain local read copies |
| Batch-to-real-time migration | Introduce change data capture and streaming alongside existing batch jobs, then retire batches once validated |
| Integrating SaaS applications | Use webhooks and provider APIs through a governed integration layer |
| Citizen or customer self-service channels | Expose capabilities through a secured API gateway for web and mobile front ends |
| Analytics and reporting | Stream events into a data platform instead of repeated bulk extracts |
| Cross-agency data exchange | Standards-based APIs with consent, audit logging, and clear data-sharing rules |

### Sustainability Considerations

- **Avoid polling.** Frequent polling of unchanged data consumes compute and network. Webhooks and event notifications trigger work only when something changes.
- **Right-size payloads.** Event-carried state transfer and verbose API responses increase network and storage use. Return only the needed fields, use compression, and apply claim-check for large payloads.
- **Retention policies.** Long retention on streams and queues stores data that may never be replayed. Set retention to match real recovery and audit needs.
- **Reduce redundant copies.** Uncontrolled replication of the same data across consumers multiplies storage. Define authoritative sources and justified copies.
- **Scale to demand.** Queue-based load leveling and event-triggered consumers can allow scale-to-zero or smaller baseline capacity. [Inference] Whether this lowers energy use depends on workload patterns and platform efficiency.
- **Retire unused interfaces.** Catalogs and usage analytics reveal APIs and topics with no consumers, which can be decommissioned.
- **Batch where latency allows.** Not every integration needs real-time streaming. Always-on streaming infrastructure for data that is used daily can waste resources.
- **Measure.** Track message volume and data transferred per integration as a proxy for resource consumption.

Approximate network transfer for an integration is:

$$D = N \times S \times (1 + r)$$

where $N$ is the number of messages, $S$ is the average message size, and $r$ is the retransmission or duplication overhead rate.

**Example**

If a service publishes 5,000,000 events per month at an average of 2 KB with a 5% duplication overhead, the transfer is $5{,}000{,}000 \times 2 \text{ KB} \times 1.05 = 10{,}500{,}000 \text{ KB}$, about 10.5 GB (decimal) per month. Halving the payload size through field minimization would roughly halve that figure. These numbers exclude headers, protocol overhead, and broker replication.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Exposing internal data models as APIs | Every internal change breaks consumers | Design consumer-oriented contracts; use an anti-corruption layer |
| Breaking changes without notice | Consumer outages after releases | Additive evolution, deprecation policy, contract tests |
| Missing object-level authorization | Users can read other users' data | Enforce authorization per resource inside the service |
| Business logic in the gateway or ESB | Hidden, untestable behavior | Keep gateways for cross-cutting concerns only |
| Treating events as commands | Tight coupling with hidden expectations | Name events as facts; use commands for directed requests |
| Dual writes | Database and broker disagree after failures | Transactional outbox or change data capture |
| Non-idempotent consumers | Duplicate side effects on redelivery | Idempotency keys and deduplication |
| Ignoring schema evolution | Consumers crash on new fields | Schema registry, compatibility checks, tolerant readers |
| Event spaghetti | No one understands the end-to-end flow | Event catalog, tracing, and orchestration where flows are critical |
| Overusing EDA | Complexity with no benefit for simple request/response needs | Use synchronous APIs where an immediate answer is required |
| No dead letter handling | Poison messages block processing or vanish | Dead letter queues with alerts and a replay process |
| Unbounded retention and payloads | Rising storage and cost | Retention policies and data minimization |
| Integration sprawl | Duplicate and undocumented interfaces | Catalog, ownership, and lifecycle management |
| Ignoring eventual consistency in the user experience | Users see stale or contradictory data | Design UX for pending states and communicate delays |

### Decision Checklist

1. Each interaction has a deliberate style: synchronous API, asynchronous message, event stream, or batch.
2. APIs have machine-readable contracts, owners, versioning, and a deprecation policy.
3. Authentication, object-level authorization, rate limiting, and input validation are implemented and tested.
4. Events use a standard envelope, past-tense business names, and versioned schemas in a registry.
5. Consumers are idempotent, and producers use the outbox pattern or an equivalent where state and events must stay consistent.
6. Dead letter handling, replay procedures, and consumer lag alerting exist.
7. Correlation IDs and distributed tracing span APIs and events.
8. An API and event catalog lists owners, consumers, and lifecycle status.
9. Data classification and retention rules cover payloads and stored events.
10. Unused interfaces and topics are reviewed and retired on a regular cadence.

**Conclusion**

APIs, integration, and event-driven architecture are the connective tissue of a modern technology estate. Well-governed APIs make capabilities reusable and let systems be replaced behind stable contracts. Messaging and event streaming decouple producers from consumers, absorb load, and enable real-time data flow, at the cost of eventual consistency and harder end-to-end reasoning. The most robust designs combine synchronous APIs for queries and immediate answers with asynchronous events for propagation and workflows, backed by idempotency, schema governance, observability, and clear ownership. For digital maturity, the aim is a managed, discoverable, standards-based interface landscape instead of a tangle of point-to-point links. For sustainability, avoiding polling, minimizing payloads and retention, and retiring unused interfaces reduce waste, although any environmental benefit should be treated as an estimate until measured.

**Related Topics**

- API gateway and API management platforms
- OpenAPI and AsyncAPI specification design
- OAuth 2.0, OpenID Connect, and API security (OWASP API Security Top 10)
- Enterprise Integration Patterns
- Apache Kafka and distributed log architecture
- Event sourcing and CQRS
- Saga pattern and distributed transactions
- Change data capture and the transactional outbox
- Strangler fig pattern and incremental modernization
- Microservices and domain-driven design
- Consumer-driven contract testing
- Data interoperability standards and government data exchange frameworks
- Observability with distributed tracing
- Green software engineering and efficient data movement