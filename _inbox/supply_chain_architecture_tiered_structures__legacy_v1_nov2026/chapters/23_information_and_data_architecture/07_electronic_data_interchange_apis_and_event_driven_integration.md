## Electronic Data Interchange, APIs and Event Driven Integration


### Overview and Purpose

Supply chains depend on moving business information between organizations and between systems inside one organization. Three families of integration technology dominate this exchange:

- **Electronic Data Interchange (EDI)**: structured, standardized business documents (purchase orders, ship notices, invoices) exchanged in agreed message formats, traditionally in batches over secure channels.
- **Application Programming Interfaces (APIs)**: request and response interfaces, usually over HTTP, that let one system query or command another in near-real-time.
- **Event-driven integration**: systems publish facts about things that happened (an event) to a broker, and any interested system subscribes and reacts asynchronously.

In a **tiered supply structure**, the focal company buys from Tier 1 suppliers, who buy from Tier 2 suppliers, and so on. Partners differ widely in technical maturity, so a practical architecture supports all three styles at once. Large, established trading partners often use EDI. Digitally mature partners and platforms use APIs and events. Small suppliers may only manage a web portal or file upload.

**Key Points**

- EDI, APIs and events are complementary. Selection depends on partner capability, latency need, document standardization and transaction volume.
- All three require agreed semantics (what a field means), identifiers (who and what is referenced), and error handling, not only agreed syntax.
- Reliability engineering (idempotency, acknowledgments, retries, ordering) matters more than the transport choice.
- Vendor products and standard versions change. Verify current specifications before implementation.

### Integration Style Comparison

| Dimension | EDI | Request/response API | Event-driven |
| --- | --- | --- | --- |
| Interaction | Document exchange, usually asynchronous | Synchronous call and reply | Asynchronous publish and subscribe |
| Typical latency | Minutes to hours (batch), sometimes near-real-time | Milliseconds to seconds | Milliseconds to seconds |
| Coupling | Loose in time, tight in document format | Tight in time and interface | Loose in time and in producer-consumer knowledge |
| Standards | ANSI X12, UN/EDIFACT, GS1 EDI, others | REST/HTTP, GraphQL, gRPC, OpenAPI | CloudEvents, AsyncAPI, GS1 EPCIS |
| Partner reach | Very broad in established trading networks | Growing, requires developer effort on both sides | Growing, strongest inside enterprises and platforms |
| Strengths | Mature, legally accepted, wide partner reach | Immediate answers, rich queries, developer-friendly | Decoupling, fan-out, replay, real-time visibility |
| Weaknesses | Mapping effort per partner, rigid structure | Chatty, availability dependency, rate limits | Eventual consistency, ordering and duplicate handling |
| Typical supply chain use | PO, ASN, invoice, schedules | Availability checks, order status, rate quotes, master data lookup | Shipment milestones, inventory changes, exception alerts |

### Electronic Data Interchange

#### Core Concepts

- **Trading partner**: an organization exchanging documents, identified by qualifiers and IDs (for example, a DUNS number or an agreed partner ID).
- **Transaction set / message**: one business document type (X12 calls it a transaction set, EDIFACT calls it a message).
- **Segment, element, delimiter**: the document is a sequence of segments, each made of data elements separated by delimiters.
- **Envelope**: nested headers and trailers that identify sender, receiver, control numbers and document groupings.
- **Translation**: converting between the EDI syntax and the internal format of the business application.
- **Mapping**: the field-level rules between the EDI document and the internal schema.
- **Trading partner agreement (TPA)**: the contract and technical profile defining document versions, acknowledgment rules, timing and error handling.

#### Standards Families

| Standard | Maintained by | Typical region | Examples |
| --- | --- | --- | --- |
| ANSI X12 | ASC X12 | North America | 850, 855, 856, 810, 830, 862, 846, 214, 204, 990 |
| UN/EDIFACT | UN/CEFACT | Europe, international trade | ORDERS, ORDRSP, DESADV, INVOIC, DELFOR, DELJIT, IFTMIN, IFTSTA |
| GS1 EDI and GS1 XML | GS1 | Retail and consumer goods | Order, despatch advice, invoice with GTIN, GLN and SSCC identification |
| VDA | VDA | German automotive | Delivery schedules and labels |
| ODETTE | ODETTE | European automotive | Delivery and transport messages |
| RosettaNet | RosettaNet | Electronics and semiconductors | Partner Interface Processes |
| PEPPOL | OpenPeppol | Public procurement, e-invoicing | Invoice and order specifications |
| HIPAA transactions | US HHS | Healthcare (not supply chain core) | Mentioned for completeness |

#### Common Supply Chain Documents

| Business purpose | X12 | EDIFACT | Direction |
| --- | --- | --- | --- |
| Purchase order | 850 | ORDERS | Buyer to supplier |
| PO acknowledgment | 855 | ORDRSP | Supplier to buyer |
| PO change | 860 | ORDCHG | Buyer to supplier |
| Planning schedule or forecast | 830 | DELFOR | Buyer to supplier |
| Shipping schedule or call-off | 862 | DELJIT | Buyer to supplier |
| Advance ship notice | 856 | DESADV | Supplier to buyer |
| Invoice | 810 | INVOIC | Supplier to buyer |
| Inventory advice | 846 | INVRPT | Either |
| Load tender | 204 | IFTMIN | Shipper to carrier |
| Tender response | 990 | APERAK or IFTMBC (usage varies) | Carrier to shipper |
| Carrier shipment status | 214 | IFTSTA | Carrier to shipper |
| Functional acknowledgment | 997 (999 for implementation acknowledgment) | CONTRL | Receiver to sender |

Message coverage and version support vary by trading partner agreement.

#### Illustrative X12 Purchase Order (850)

The example below is simplified for illustration and omits many optional segments. Real documents follow the partner's implementation guide.

```text
ISA*00*          *00*          *ZZ*BIKECO         *ZZ*WHEELWORKS     *261107*1015*U*00401*000000184*0*P*>~
GS*PO*BIKECO*WHEELWORKS*20261107*1015*184*X*004010~
ST*850*0001~
BEG*00*SA*4500012345**20261107~
DTM*002*20261130~
N1*ST*BikeCo Manila Plant*92*PLT-MNL~
PO1*10*200*EA*38.50**BP*WHL-A*VP*WW-WHL-A-26~
CTT*1~
SE*8*0001~
GE*1*184~
IEA*1*000000184~
```

How to read it:

| Segment | Meaning |
| --- | --- |
| `ISA` / `IEA` | Interchange envelope (sender, receiver, control number) |
| `GS` / `GE` | Functional group envelope (here, purchase order group) |
| `ST` / `SE` | Transaction set header and trailer (850, segment count) |
| `BEG` | Beginning of the PO (purpose, type, PO number, date) |
| `DTM` | Date, here a requested delivery date (qualifier `002`) |
| `N1` | Name and location, here the ship-to (`ST`) |
| `PO1` | Line: line number, quantity, unit, price, then product ID qualifier pairs (buyer part number and vendor part number) |
| `CTT` | Transaction totals (line count) |

The `SE` segment count includes the `ST` and `SE` segments themselves, and each control number in a header must match its trailer. Delimiters are declared in the `ISA` segment and are set by the trading partner agreement.

#### Illustrative EDIFACT Despatch Advice (DESADV)

```text
UNB+UNOC:3+WHEELWORKS+BIKECO+261107:1015+000184'
UNH+1+DESADV:D:96A:UN'
BGM+351+ASN-98812+9'
DTM+137:202611071015:203'
DTM+132:202611120800:203'
NAD+SU+WHEELWORKS::91'
NAD+DP+PLT-MNL::92'
CPS+1'
PAC+10+++PX'
LIN+1++WHL-A:BP'
QTY+12:200:EA'
RFF+ON:4500012345'
UNT+13+1'
UNZ+1+000184'
```

Here `BGM+351` marks a despatch advice, the `DTM` qualifiers carry document and estimated arrival dates, `NAD` identifies the supplier and delivery party, `LIN` and `QTY` give the item and shipped quantity, and `RFF+ON` references the buyer's order number. Element details depend on the directory version and partner implementation guide.

#### EDI Architecture

```mermaid
flowchart LR
    A[Buyer ERP] --> B[Integration and mapping layer]
    B --> C[EDI translator]
    C --> D[Secure transport: AS2, SFTP or VAN]
    D --> E[Supplier EDI endpoint]
    E --> F[Supplier ERP]
    E -->|997 or 999 acknowledgment| D
    D -->|acknowledgment| C
    C -->|status update| B
    C --> G[Error and exception queue]
    G --> H[Operations team]
```

#### Transport and Security Options

| Transport | Description | Notes |
| --- | --- | --- |
| AS2 | HTTP-based, signed and encrypted messages, with signed receipts (MDN) | Widely used for direct partner connections, non-repudiation through receipts |
| AS4 | Web services based successor, used in some regional frameworks | Common in European e-delivery contexts |
| SFTP | File drop over SSH | Simple and universal, receipt semantics must be defined by agreement |
| VAN (value-added network) | Intermediary mailbox and routing service | Reduces per-partner connectivity work, adds fees and a dependency |
| HTTPS or API-based EDI | Documents posted to endpoints | Often used by cloud EDI services and portals |

Use certificate-based authentication, message signing and encryption where the agreement requires them, and manage certificate expiry as an operational task.

#### Acknowledgment Layers

| Layer | Question answered | Example |
| --- | --- | --- |
| Transport receipt | Was the file or message received intact? | AS2 MDN |
| Syntax acknowledgment | Was the document well-formed and readable? | X12 997 or 999, EDIFACT CONTRL |
| Application acknowledgment | Did the receiving business system accept the content? | X12 855, EDIFACT ORDRSP |
| Business response | What did the partner commit to? | Confirmed quantities and dates |

A common failure is treating the syntax acknowledgment as business acceptance. Only the application acknowledgment indicates that the order entered the partner's system.

#### EDI Mapping Example

A mapping rule table translates internal fields to document fields. Names are illustrative.

| Internal field | X12 850 element | Transformation |
| --- | --- | --- |
| `po_number` | `BEG03` | Direct copy |
| `order_date` | `BEG05` | Format `YYYYMMDD` |
| `ship_to.location_code` | `N104` (with `N103 = 92`) | Direct copy |
| `line.line_no` | `PO101` | Integer to string |
| `line.quantity` | `PO102` | Decimal to string |
| `line.uom` | `PO103` | Map internal unit code to the partner's code list (for example, `EACH` to `EA`) |
| `line.unit_price` | `PO104` | Currency per agreement |
| `line.item_number` | `PO107` (with `PO106 = BP`) | Direct copy |
| `line.supplier_item_number` | `PO109` (with `PO108 = VP`) | Cross-reference lookup |

**Key Points**

- Maintain code cross-reference tables (units of measure, location codes, item numbers) as managed reference data.
- Version every map and keep a regression test set of sample documents per partner.
- Onboarding a partner typically costs mapping, testing and certification effort, so reuse standard maps and implementation guides where possible.

### Application Programming Interfaces

#### API Styles

| Style | Description | Strengths | Limitations | Typical supply chain use |
| --- | --- | --- | --- | --- |
| REST over HTTP/JSON | Resource-oriented endpoints using standard HTTP methods | Ubiquitous tooling, easy for partners | Overfetching, many round trips for complex graphs | Orders, shipments, items, locations |
| GraphQL | Client-specified queries over a schema | Flexible reads, fewer round trips | Harder caching and authorization, query cost control needed | Portals and dashboards reading across entities |
| gRPC | Binary protocol with strongly typed contracts | Efficient, streaming support | Less natural for external partners | High-volume internal service calls |
| SOAP / WSDL | XML-based contracts | Formal contracts, WS-Security | Verbose | Legacy enterprise and some carrier or government services |
| Webhooks | Provider calls a consumer's URL when something happens | Simple push notification | Consumer must expose a secure endpoint, delivery guarantees vary | Shipment status, order updates |
| Bulk and file APIs | Upload or download large datasets | Efficient for volume | Asynchronous, job-status handling | Master data loads, forecast files |

#### API Design Principles for Partner Integration

- **Contract first**: define the interface in a machine-readable specification such as OpenAPI before implementation, and generate documentation, mocks and tests from it.
- **Resource naming**: use nouns for resources (`/purchase-orders`, `/shipments`), standard HTTP methods for actions, and consistent identifiers.
- **Stable external identifiers**: use business keys (PO number, item number, GLN, location code) in the contract and keep internal surrogate keys private.
- **Idempotency**: require an idempotency key on create operations so retries do not duplicate orders.
- **Pagination, filtering and sorting**: cursor-based pagination for large collections, and filters such as `updatedSince` for incremental synchronization.
- **Versioning**: version in the path or headers, and keep changes within a major version backward compatible (additive fields, no removals or semantic changes).
- **Error model**: consistent machine-readable errors (for example, the structure of RFC 9457 problem details) with stable error codes.
- **Rate limiting and quotas**: publish limits and return clear retry information.
- **Concurrency control**: optimistic locking with entity tags to prevent lost updates.
- **Asynchronous operations**: for long-running work, return an accepted status with a status resource instead of holding the connection open.

#### HTTP Method and Status Semantics

| Method | Intent | Safe | Idempotent by definition |
| --- | --- | --- | --- |
| GET | Read a resource | Yes | Yes |
| POST | Create or trigger a process | No | No (add an idempotency key) |
| PUT | Replace a resource | No | Yes |
| PATCH | Partially update a resource | No | Depends on the patch semantics |
| DELETE | Remove a resource | No | Yes |

| Status class | Examples | Meaning |
| --- | --- | --- |
| 2xx | 200, 201, 202, 204 | Success, created, accepted for async processing, no content |
| 3xx | 304 | Not modified |
| 4xx | 400, 401, 403, 404, 409, 412, 422, 429 | Client-side problems, conflicts, precondition failures, throttling |
| 5xx | 500, 502, 503, 504 | Server-side or upstream failures, usually retryable with backoff |

#### Illustrative OpenAPI Fragment

```yaml
openapi: 3.0.3
info:
  title: Purchase Order API
  version: 1.2.0
paths:
  /v1/purchase-orders:
    post:
      summary: Create a purchase order
      parameters:
        - in: header
          name: Idempotency-Key
          required: true
          schema: { type: string, format: uuid }
      requestBody:
        required: true
        content:
          application/json:
            schema: { $ref: '#/components/schemas/PurchaseOrder' }
      responses:
        '201': { description: Created }
        '202': { description: Accepted for asynchronous processing }
        '409': { description: Conflict with an existing order }
        '422': { description: Validation failed }
  /v1/purchase-orders/{poNumber}:
    get:
      summary: Retrieve a purchase order
      parameters:
        - in: path
          name: poNumber
          required: true
          schema: { type: string }
      responses:
        '200': { description: The purchase order }
        '404': { description: Not found }
components:
  schemas:
    PurchaseOrder:
      type: object
      required: [supplierSiteCode, destinationLocationCode, lines]
      properties:
        supplierSiteCode: { type: string }
        destinationLocationCode: { type: string }
        lines:
          type: array
          items:
            type: object
            required: [itemNumber, quantity, uom, requestedDate]
            properties:
              itemNumber: { type: string }
              quantity: { type: number }
              uom: { type: string }
              requestedDate: { type: string, format: date }
```

#### Illustrative Request and Response

```text
POST /v1/purchase-orders
Idempotency-Key: 7b1f0c52-3f0e-4d7a-9b8a-5f2f6f1d9a10
Authorization: Bearer <access token>
Content-Type: application/json

{
  "supplierSiteCode": "WW-01",
  "destinationLocationCode": "PLT-MNL",
  "lines": [
    { "itemNumber": "WHL-A", "quantity": 200, "uom": "EA", "requestedDate": "2026-11-30" }
  ]
}
```

```text
HTTP/1.1 201 Created
Location: /v1/purchase-orders/4500012345
ETag: "v1"

{ "poNumber": "4500012345", "status": "OPEN" }
```

#### Security

| Concern | Common mechanism |
| --- | --- |
| Authentication of partner applications | OAuth 2.0 client credentials flow, or mutual TLS |
| User delegation | OAuth 2.0 authorization code flow with PKCE, OpenID Connect |
| Transport protection | TLS |
| Authorization | Scopes and role or attribute-based policies, per partner and per resource |
| Webhook authenticity | Signed payloads (HMAC with a shared secret) and timestamp checks to limit replay |
| Abuse protection | Rate limits, request size limits, schema validation at the gateway |
| Auditability | Request logging with correlation identifiers, retention per policy |

Webhook signature verification example:

```python
import hmac, hashlib, time

def verify_webhook(secret: bytes, timestamp: str, body: bytes, signature_hex: str,
                   tolerance_seconds: int = 300) -> bool:
    if abs(time.time() - int(timestamp)) > tolerance_seconds:
        return False                       # reject stale or replayed deliveries
    signed_payload = timestamp.encode() + b"." + body
    expected = hmac.new(secret, signed_payload, hashlib.sha256).hexdigest()
    return hmac.compare_digest(expected, signature_hex)
```

#### Resilience: Retries and Backoff

Clients should retry only operations that are safe to repeat (idempotent, or protected by an idempotency key), use **exponential backoff with jitter**, and respect any retry-after guidance. A common formulation for attempt $n$ is

$$d_n = \text{random}\bigl(0,\ \min(d_{max},\ d_0 \cdot 2^{n})\bigr)$$

with base delay $d_0$ and cap $d_{max}$. For $d_0 = 1$ s and $d_{max} = 30$ s, the upper bound of the delay is 1, 2, 4, 8, 16, 30 seconds for attempts 0 through 5. A **circuit breaker** stops calls to a failing dependency for a cooling-off period so that failures do not cascade.

```python
import random, time

def call_with_backoff(operation, max_attempts=6, base=1.0, cap=30.0):
    for attempt in range(max_attempts):
        try:
            return operation()
        except TransientError:
            if attempt == max_attempts - 1:
                raise
            time.sleep(random.uniform(0, min(cap, base * 2 ** attempt)))
```

`TransientError` stands for a network timeout or a retryable 5xx or 429 response in your client library.

#### API Gateway and Layering

An **API gateway** is a single entry point that handles authentication, rate limiting, routing, transformation and analytics. A common layering is:

| Layer | Purpose | Example |
| --- | --- | --- |
| System APIs | Expose a back-end system in a stable, canonical form | ERP purchase-order API |
| Process APIs | Orchestrate multiple system APIs to execute a business process | Order-to-delivery orchestration |
| Experience APIs | Tailor data for a channel or partner | Supplier portal API, mobile app API |

### Event-Driven Integration

#### Core Concepts

- **Event**: an immutable record that something happened (for example, `goods receipt posted`).
- **Command**: a request that something should happen. Commands target a specific handler, whereas events are broadcast facts.
- **Producer / publisher**: the system that emits events.
- **Broker**: the infrastructure that stores and routes events (queue or log).
- **Consumer / subscriber**: a system that reacts to events.
- **Topic**: a named channel of related events.
- **Consumer group**: a set of consumers sharing the work of a topic.
- **Event schema**: the agreed structure and meaning of the event payload.

#### Messaging Models

| Model | Behavior | Typical technology | Fit |
| --- | --- | --- | --- |
| Message queue | Each message is processed by one consumer, then removed | RabbitMQ, Amazon SQS, Azure Service Bus queues | Work distribution, task handling |
| Publish-subscribe | Each subscriber receives a copy of every message | Cloud pub-sub services, MQTT | Notification fan-out |
| Distributed log (event streaming) | Append-only partitioned log, consumers track an offset and can replay | Apache Kafka, Apache Pulsar, Amazon Kinesis | High-volume events, replay, stream processing |
| MQTT | Lightweight publish-subscribe protocol | MQTT brokers | IoT devices and telemetry |
| AMQP | Standard messaging protocol with routing features | Brokers supporting AMQP | Enterprise messaging |

Product capabilities differ by vendor and version. Verify delivery guarantees and limits in the documentation of the chosen platform.

#### Event Patterns

| Pattern | Description | Use |
| --- | --- | --- |
| Event notification | Thin event ("order 123 changed"), consumer calls back for details | Low coupling, small messages |
| Event-carried state transfer | Event contains the data consumers need | Fewer callbacks, consumers keep local copies |
| Event sourcing | State is stored as a sequence of events and rebuilt by replay | Full audit trail, temporal queries |
| CQRS | Separate models for writes and reads, often fed by events | Scalable query models |
| Transactional outbox | Write business data and the outgoing event in one local transaction, publish from the outbox table | Avoids lost or phantom events |
| Change data capture | Stream database changes into events | Integrating legacy systems without changing them |
| Saga | Multi-step business transaction using local transactions and compensating actions | Cross-system processes without distributed locks |
| Event carried schema registry | Producers register schemas, consumers validate compatibility | Controlled schema evolution |

#### Delivery Guarantees and Idempotent Consumers

| Guarantee | Meaning | Consequence |
| --- | --- | --- |
| At-most-once | A message is delivered zero or one times | Loss is possible, no duplicates |
| At-least-once | A message is delivered one or more times | No loss, duplicates are possible, so consumers must be idempotent |
| Exactly-once (effect) | Each message affects state once | Achieved through broker features within a defined scope plus idempotent processing, not by network magic |

Most practical systems use **at-least-once delivery with idempotent consumers**. A common idempotent consumer keeps a table of processed event identifiers.

```sql
CREATE TABLE processed_event (
  consumer_name TEXT        NOT NULL,
  event_id      TEXT        NOT NULL,
  processed_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (consumer_name, event_id)
);
```

```python
def handle_event(db, consumer_name, event):
    with db.transaction():
        inserted = db.execute(
            "INSERT INTO processed_event (consumer_name, event_id) "
            "VALUES (%s, %s) ON CONFLICT DO NOTHING",
            (consumer_name, event["id"]),
        ).rowcount
        if inserted == 0:
            return                      # duplicate delivery: already handled
        apply_business_change(db, event) # same transaction as the dedup record
```

Because the deduplication record and the business change commit together, a crash cannot leave one without the other.

#### Ordering and Partitioning

Event logs guarantee order only within a partition. Choose a **partition key** so that all events needing relative order share a key, for example the PO number or shipment identifier. Events for different keys may be processed in parallel with no ordering guarantee between them. Consumers should also tolerate late and out-of-order events by comparing event timestamps or version numbers before overwriting state.

For $P$ partitions and consumer group size $C$, at most $\min(P, C)$ consumers process in parallel in a typical partitioned-log design, so the partition count caps parallelism.

#### Event Envelope: CloudEvents

CloudEvents is a vendor-neutral specification for the common metadata of events. Required attributes are `id`, `source`, `specversion` and `type`, with `time`, `subject`, `datacontenttype` and `data` commonly used.

```json
{
  "specversion": "1.0",
  "id": "evt-20261107-000184",
  "source": "urn:system:wms:plt-mnl",
  "type": "com.example.scm.goodsreceipt.posted",
  "subject": "PO/4500012345/10",
  "time": "2026-11-07T10:15:30Z",
  "datacontenttype": "application/json",
  "data": {
    "poNumber": "4500012345",
    "poLine": 10,
    "itemNumber": "WHL-A",
    "receivedQty": 200,
    "uom": "EA",
    "locationCode": "PLT-MNL",
    "lotNumber": "L-2026-1107-A",
    "asnReference": "ASN-98812"
  }
}
```

#### Asynchronous Contract Documentation: AsyncAPI

AsyncAPI is to event interfaces what OpenAPI is to HTTP APIs: a machine-readable description of channels, messages and bindings.

```yaml
asyncapi: 2.6.0
info:
  title: Warehouse Events
  version: 1.0.0
channels:
  scm.goodsreceipt.posted:
    subscribe:
      summary: Receive goods receipt events
      message:
        name: GoodsReceiptPosted
        contentType: application/json
        payload:
          type: object
          required: [poNumber, itemNumber, receivedQty, uom, locationCode]
          properties:
            poNumber: { type: string }
            poLine: { type: integer }
            itemNumber: { type: string }
            receivedQty: { type: number }
            uom: { type: string }
            locationCode: { type: string }
            lotNumber: { type: string }
```

#### GS1 EPCIS for Supply Chain Events

**EPCIS** (Electronic Product Code Information Services) is a GS1 standard for capturing and sharing supply chain visibility events using four dimensions: **what** (product or logistic unit identifiers), **when**, **where** (location identifiers such as GLN-based IDs) and **why** (business step and disposition). It defines event types such as object, aggregation, transaction, transformation and association events, and a query interface. EPCIS 2.0 adds JSON and JSON-LD bindings and a REST-style capture and query interface, in addition to the earlier XML binding. It is used for traceability, for example in food, pharmaceutical and retail supply chains. Regulatory use varies by industry and jurisdiction.

Illustrative EPCIS 2.0 style object event (JSON-LD, simplified):

```json
{
  "@context": ["https://ref.gs1.org/standards/epcis/2.0.0/epcis-context.jsonld"],
  "type": "ObjectEvent",
  "eventTime": "2026-11-07T10:15:30.000+08:00",
  "eventTimeZoneOffset": "+08:00",
  "epcList": ["urn:epc:id:sscc:0614141.1234567890"],
  "action": "OBSERVE",
  "bizStep": "receiving",
  "disposition": "in_progress",
  "readPoint": { "id": "urn:epc:id:sgln:0614141.00001.0" },
  "bizLocation": { "id": "urn:epc:id:sgln:0614141.00001.0" }
}
```

The identifiers shown are sample values. Real identifiers use company prefixes issued by GS1. Exact field names and vocabulary follow the published standard version.

#### Event Flow Across a Tiered Chain

```mermaid
sequenceDiagram
    participant S as Supplier ERP
    participant G as B2B and API Gateway
    participant B as Event Broker
    participant V as Visibility Platform
    participant E as Buyer ERP
    participant W as Buyer WMS
    participant A as Analytics and Alerts
    S->>G: Advance ship notice via EDI or API
    G->>B: Publish shipment.created event
    B->>V: Deliver event
    B->>E: Deliver event
    V->>B: Publish shipment.eta.updated
    B->>E: Update expected receipt date
    B->>A: Evaluate delay rules
    A->>B: Publish shipment.delay.detected
    B->>W: Adjust dock schedule
    W->>B: Publish goodsreceipt.posted
    B->>E: Update inventory and PO status
    B->>A: Update service-level metrics
```

#### Event Design Checklist

| Topic | Guidance |
| --- | --- |
| Naming | Use business-oriented names in the past tense (`shipment.dispatched`) |
| Granularity | One business fact per event, avoid generic "entity changed" blobs where meaning matters |
| Identity | Unique event ID, plus business keys for correlation |
| Timestamps | Distinguish event time (when it occurred) from publish time, use UTC with an explicit offset |
| Schema evolution | Additive changes only within a version, register schemas, run compatibility checks in the pipeline |
| Sensitive data | Minimize personal and commercially sensitive data in events, apply access control per topic |
| Retention and replay | Define retention per topic according to replay and audit needs |
| Error handling | Retry policy, dead-letter topics, and an operational process to inspect and replay failed messages |

### Choosing Between Styles

| Scenario | Suggested approach | Reason |
| --- | --- | --- |
| High-volume standard orders with established trading partners | EDI over AS2 or VAN | Mature, broad partner support, legal acceptance |
| Real-time inventory availability check by a customer portal | Request/response API | Immediate answer needed |
| Shipment milestone tracking from many carriers | Webhooks and events into a visibility platform | Push model, many producers |
| Internal propagation of goods receipts to ERP, analytics and alerts | Event streaming | Fan-out and replay |
| Small supplier without IT staff | Web portal or file upload converted to internal events | Low barrier to entry |
| Large master data load | Bulk file API or SFTP batch | Volume, simplicity |
| Machine telemetry from plants | MQTT into an edge gateway, then events | Lightweight device protocol |
| Multi-party traceability | EPCIS capture and query | Standard event vocabulary |
| Legacy system with no integration points | Change data capture or database-level adapter | Avoids changing the source |

```mermaid
flowchart TD
    A[New integration requirement] --> B{Partner has EDI or industry mandates it?}
    B -- Yes --> C[Use EDI with agreed standard and implementation guide]
    B -- No --> D{Needs immediate response?}
    D -- Yes --> E[Use request and response API]
    D -- No --> F{One producer, many consumers or replay needed?}
    F -- Yes --> G[Use event streaming or pub-sub]
    F -- No --> H{Large volume, low frequency?}
    H -- Yes --> I[Use bulk file transfer or batch API]
    H -- No --> J[Use webhook or simple queue]
    C --> K[Add reliability controls: acknowledgments, idempotency, monitoring]
    E --> K
    G --> K
    I --> K
    J --> K
```

### Integration Architecture and Governance

#### Canonical Data Model

A **canonical data model** is a vendor-neutral shared schema at the integration layer. Each system maps once to the canonical form, so adding a system requires one mapping instead of one per partner system. The cost is design effort and the risk of an over-generalized, hard-to-maintain model. A pragmatic approach is a canonical model per business domain (order, shipment, inventory, item) governed by the data owners.

For $n$ endpoints, direct pairwise mapping needs up to $\frac{n(n-1)}{2}$ mappings (counting each pair once), while a canonical model needs $n$. For $n = 10$, that is 45 versus 10, although the canonical approach adds the cost of designing and governing the shared model.

#### Reference Architecture

```mermaid
flowchart LR
    subgraph Partners
        P1[EDI partners]
        P2[API partners]
        P3[Portal users]
        P4[Carriers and visibility feeds]
    end
    subgraph Edge
        E1[B2B gateway and EDI translator]
        E2[API gateway]
        E3[Portal backend]
        E4[Webhook receiver]
    end
    subgraph Core
        C1[Canonical mapping and orchestration]
        C2[Event broker]
        C3[Schema registry]
        C4[Dead-letter and replay store]
    end
    subgraph Systems
        S1[ERP]
        S2[WMS]
        S3[TMS]
        S4[MES]
        S5[Analytics platform]
    end
    P1 --> E1
    P2 --> E2
    P3 --> E3
    P4 --> E4
    E1 --> C1
    E2 --> C1
    E3 --> C1
    E4 --> C1
    C1 --> C2
    C2 --> S1
    C2 --> S2
    C2 --> S3
    C2 --> S4
    C2 --> S5
    C3 -.-> C2
    C2 --> C4
```

#### Interface Contract Elements

A data contract for each interface should record:

| Element | Description |
| --- | --- |
| Owner | Accountable team for the interface |
| Business object and semantics | Field definitions, units, code lists, null handling |
| Schema and version | Machine-readable schema, compatibility policy |
| Latency and volume | Expected throughput, peak, freshness target |
| Delivery guarantee | At-least-once, ordering scope |
| Error handling | Rejection rules, retry policy, escalation |
| Security | Authentication, authorization, data classification |
| Change policy | Notice period and deprecation process |

#### Monitoring at the Business Level

Technical health checks are insufficient. Monitor business flow, for example:

- Orders sent but not acknowledged within the agreed window.
- ASNs received with no matching PO.
- Goods receipts with no matching ASN.
- Invoices failing three-way match.
- Events stuck in dead-letter queues.

Define service level indicators such as message success rate and end-to-end latency percentiles.

$$\text{Success rate} = \frac{\text{messages processed successfully}}{\text{messages received}}$$



$$\text{Backlog drain time} = \frac{\text{backlog size}}{\text{consumer rate} - \text{arrival rate}}, \quad \text{consumer rate} > \text{arrival rate}$$

For example, with a backlog of 12,000 messages, a consumer rate of 300 messages per minute and an arrival rate of 100 messages per minute, the drain time is $\frac{12000}{300 - 100} = 60$ minutes. If the arrival rate meets or exceeds the consumer rate, the backlog never drains and capacity must be added.

### Worked Example

**Example**

BikeCo needs to integrate three kinds of partners for purchase orders and shipments. All data is illustrative.

| Partner | Capability | Chosen approach |
| --- | --- | --- |
| WheelWorks (Tier 1) | EDI capable, high volume | X12 850, 855, 856, 810 over AS2 |
| FrameCraft (Tier 1) | Modern REST APIs | PO API with webhooks for acknowledgments and ship notices |
| Small component supplier | No integration capability | Supplier portal with manual ASN entry |
| Carriers | Mixed (EDI 214, APIs, telematics) | Feeds into a visibility platform producing shipment events |

All inbound documents, API calls and portal entries are converted to canonical events (`po.acknowledged`, `shipment.created`, `shipment.eta.updated`), published to the event broker, and consumed by ERP, WMS and analytics.

#### Step 1: Idempotent Processing of a Duplicate ASN

The supplier resends ASN-98812 after a timeout. The ERP consumer receives the same event ID twice.

```python
processed = set()          # stands in for the processed_event table

def consume(event):
    if event["id"] in processed:
        return "DUPLICATE_IGNORED"
    processed.add(event["id"])
    return "APPLIED"

e = {"id": "evt-asn-98812"}
print(consume(e))
print(consume(e))
```

**Output**

```text
APPLIED
DUPLICATE_IGNORED
```

#### Step 2: Backoff Schedule for a Failing Supplier Endpoint

BikeCo's API client retries a PO call with $d_0 = 1$ s and $d_{max} = 30$ s. Upper bounds per attempt:

```python
base, cap = 1.0, 30.0
print([min(cap, base * 2 ** n) for n in range(6)])
```

**Output**

```text
[1.0, 2.0, 4.0, 8.0, 16.0, 30.0]
```

The actual wait for each attempt is a random value between zero and that bound (jitter), which prevents many clients from retrying at the same instant.

#### Step 3: Backlog After an Outage

The ERP consumer was down for 2 hours while events arrived at 100 per minute, giving a backlog of 12,000. After recovery it processes 300 per minute.

```python
backlog = 100 * 120
consumer_rate = 300
arrival_rate = 100
print(backlog, backlog / (consumer_rate - arrival_rate))
```

**Output**

```text
12000 60.0
```

The backlog drains in 60 minutes. Because the broker retains events, no data was lost during the outage, which shows a resilience benefit of asynchronous integration over synchronous calls.

#### Step 4: Combined Availability Comparison

Suppose a synchronous chain calls three systems in series, each with 99.9% availability, so the chain availability is

$$A_{chain} = 0.999^3 \approx 0.997$$

With a durable broker between the systems, the producer can continue accepting work while a consumer is down, so the producer's availability is not multiplied by the consumer's availability for accepting the request. End-to-end completion still waits for the consumer to recover.

### Testing and Operations

| Practice | Description |
| --- | --- |
| Contract testing | Verify that producers and consumers honor the schema and semantics, using tools driven by OpenAPI or AsyncAPI definitions |
| Partner certification | For EDI, exchange test documents and receive partner sign-off before production |
| Sandbox environments | Provide partners with a test API and sample data |
| Replay testing | Replay recorded events against new consumer versions |
| Chaos and failure testing | Simulate broker, network and partner outages to check retry and recovery behavior |
| Synthetic transactions | Send periodic test documents or events to verify the end-to-end path |
| Runbooks | Document the response for stuck messages, expired certificates, schema breaks and partner outages |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating syntax acknowledgment as business acceptance | Orders assumed placed but not entered | Require and monitor application-level acknowledgments |
| Non-idempotent consumers with at-least-once delivery | Duplicate orders or receipts | Idempotency keys, deduplication tables |
| Assuming global event ordering | Corrupted state from out-of-order updates | Partition by business key, use versions or timestamps |
| Chatty synchronous API chains | Latency and cascading failures | Aggregate with process APIs, add caching, use asynchronous patterns |
| Breaking changes to schemas without versioning | Consumer failures | Additive changes, schema registry, compatibility checks |
| Hardcoded partner-specific mappings in many places | Costly changes | Central mapping layer, versioned maps, regression tests |
| No dead-letter handling or replay process | Silent data loss | Dead-letter queues, alerting, replay tooling |
| Publishing sensitive data in broad topics | Data exposure | Data classification, topic-level access control, minimization |
| Ignoring unit, currency and time zone semantics | Quantity and date errors | Explicit units and ISO 8601 timestamps in contracts |
| Expired certificates or credentials | Outages in partner connections | Expiry monitoring and rotation procedures |
| Real-time integration for every flow | High cost with little benefit | Match latency to business need |
| Uniform expectations across tiers | Low adoption among small suppliers | Offer EDI, API and portal options |

**Conclusion**

EDI, APIs and event-driven integration solve different parts of the supply chain information exchange problem. EDI provides standardized, widely supported document exchange with established trading partners. APIs provide immediate, query-capable interfaces for digitally capable partners and portals. Event-driven integration decouples producers and consumers and supports real-time visibility and resilience. Effective architectures combine them behind a governed integration layer with a canonical data model, enforce reliability patterns (acknowledgments, idempotency, retries, dead-letter handling), and monitor business flows, not only technical components.

**Related Topics**

- ANSI X12 and UN/EDIFACT implementation guides and partner onboarding
- AS2, AS4 and SFTP secure transport configuration
- OpenAPI and AsyncAPI design and lifecycle governance
- Apache Kafka and event streaming platform architecture
- Schema registries and compatibility management
- GS1 EPCIS 2.0 capture and query implementation
- Webhook security and delivery reliability
- Saga orchestration and compensating transactions
- Control tower and multi-tier visibility platforms
- Master data synchronization and canonical data model governance
- Integration monitoring, observability and service level management