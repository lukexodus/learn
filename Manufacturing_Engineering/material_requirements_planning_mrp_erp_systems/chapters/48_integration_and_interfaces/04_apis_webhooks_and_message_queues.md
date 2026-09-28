## APIs, Webhooks, and Message Queues


APIs, webhooks, and message queues are the three foundational **runtime communication mechanisms** used to connect an ERP/MRP system with the rest of the enterprise landscape. They answer different questions:

- **APIs** answer *"How do I ask a system for data or ask it to do something, right now?"* (request/response, pull, command/query).
- **Webhooks** answer *"How does a system tell me that something happened, as soon as it happens?"* (HTTP-based push notification of events).
- **Message queues** answer *"How do I hand work or data to another system reliably, without depending on its availability or speed?"* (asynchronous, durable, buffered delivery).

In an MRP/ERP context, these mechanisms carry item masters, BOM changes, sales orders, availability checks, production confirmations, goods movements, purchase order status, ASN and invoice events, and financial postings between the ERP core and MES, WMS, PLM, CRM, e-commerce, supplier portals, banks, analytics platforms, and IoT sources. Choosing the right mechanism per interaction (and combining them) determines latency, resilience, coupling, throughput, and operational cost.

This topic covers concepts, API styles and design, security, versioning, rate limiting, webhook delivery and verification, queue semantics and reliability, comparison and selection, combined architectures, testing, observability, governance, and practical MRP/ERP examples. Product behavior, limits, and delivery guarantees vary by vendor and version; the content is technology-neutral unless noted.

### Core Concepts

**Key Points**

- **Interaction style** is the primary design decision: synchronous request/response (API), HTTP-based event push (webhook), or brokered asynchronous messaging (queue).
- **Coupling** differs sharply: an API call couples caller and provider in time and availability; a webhook couples the sender to the receiver's endpoint availability; a queue decouples producer and consumer in time, rate, and availability.
- **Who initiates** matters: APIs are consumer-initiated (pull); webhooks are producer-initiated (push); queues are mediated by a broker, with consumers either pulling or being pushed to.
- **Delivery guarantees** are rarely "exactly once": most systems provide at-least-once delivery, so consumers must be **idempotent**.
- **Ordering** is typically guaranteed only within a single queue, partition, or key; global ordering does not scale.
- **Contracts** (OpenAPI, AsyncAPI, JSON Schema) are the shared agreement; without governed contracts, integrations break silently.
- Modern architectures combine all three: APIs for queries and commands, webhooks for external event notification, queues for internal reliable processing.

### Terminology

| Term | Definition |
| --- | --- |
| **API (Application Programming Interface)** | Defined contract through which one software component invokes another |
| **REST** | Architectural style using resources, HTTP methods, and representations (commonly JSON) |
| **RPC** | Remote procedure call style exposing operations (e.g., gRPC, SOAP) |
| **GraphQL** | Query language and runtime letting clients specify the exact data shape they need |
| **OData** | Standardized REST-based protocol for queryable, CRUD-style data services (common in ERP ecosystems) |
| **SOAP/WSDL** | XML-based protocol with formal service contracts, common in legacy enterprise integration |
| **Endpoint** | URL or address where an API or webhook receiver is exposed |
| **Idempotency** | Property that repeating an operation yields the same result as performing it once |
| **Webhook** | User-defined HTTP callback that a source system invokes when an event occurs |
| **Event** | Immutable fact that something happened (e.g., `ProductionOrderConfirmed`) |
| **Subscription** | Registration of interest in events, with a target URL or queue |
| **Signature (HMAC)** | Cryptographic proof that a webhook payload originated from the expected sender and was not altered |
| **Message queue** | Broker-managed buffer holding messages until consumers process them |
| **Producer / Consumer** | Sender and receiver of messages |
| **Broker** | Middleware storing and routing messages |
| **Topic / Exchange** | Publish/subscribe routing construct delivering messages to multiple subscribers |
| **Acknowledgment (ack)** | Consumer confirmation that a message was processed, allowing broker removal |
| **Visibility timeout / lease** | Period during which a delivered message is hidden from other consumers while being processed |
| **Dead letter queue (DLQ)** | Queue holding messages that repeatedly failed processing |
| **Backpressure** | Mechanism to slow producers or buffer load when consumers cannot keep up |
| **Consumer group / competing consumers** | Multiple consumers sharing a queue's workload |
| **Partition / shard** | Subdivision of a queue or log enabling parallelism and per-key ordering |
| **Poison message** | Message that consistently fails processing and can block a consumer |
| **Long polling** | Technique where a consumer request waits for data to arrive before responding |
| **Rate limit / quota** | Restriction on request volume per time window |
| **Correlation ID** | Identifier propagated across systems to trace a business transaction |

### The Three Mechanisms at a Glance

```mermaid
flowchart LR
    subgraph API[API: Request / Response]
        A1[Client] -->|1. Request| A2[Provider System]
        A2 -->|2. Response| A1
    end

    subgraph WH[Webhook: HTTP Event Push]
        W1[Source System] -->|Event occurs: HTTP POST| W2[Receiver Endpoint]
        W2 -->|2xx acknowledge| W1
    end

    subgraph MQ[Message Queue: Brokered Async]
        M1[Producer] -->|Publish| M2[(Broker: queue / topic)]
        M2 -->|Deliver| M3[Consumer]
        M3 -->|Ack| M2
    end
```

| Dimension | API (Request/Response) | Webhook | Message Queue |
| --- | --- | --- | --- |
| **Initiator** | Consumer (pull) | Producer (push over HTTP) | Producer publishes; consumer pulls or is pushed to |
| **Timing** | Synchronous (immediate answer) | Near-real-time, asynchronous notification | Asynchronous, buffered; time-decoupled |
| **Coupling** | Tight (availability and latency) | Moderate (receiver endpoint must be reachable) | Loose (broker absorbs downtime and bursts) |
| **Durability** | None inherent (caller retries) | Sender-managed retry (varies) | Broker persistence (configurable) |
| **Fan-out** | One provider per call | Multiple subscriptions supported by sender | Native via topics/exchanges |
| **Backpressure handling** | Rate limits, 429 responses | Receiver must respond quickly; sender retries | Queue depth buffers load; consumers scale |
| **Ordering** | Caller-controlled | Not guaranteed | Guaranteed per queue/partition/key (platform-dependent) |
| **Typical payload** | Query params, JSON/XML body | Small event notification (or full state) | Command or event message |
| **Best for** | Queries, immediate validation, commands needing a result | Notifying external systems/SaaS of changes | Reliable internal processing, high volume, workload smoothing |

### Part 1: APIs

#### API Styles

| Style | Description | Strengths | Limitations | Typical MRP/ERP Use |
| --- | --- | --- | --- | --- |
| **REST/JSON** | Resource-oriented HTTP APIs | Simple, ubiquitous, cacheable, tool-rich | Over/under-fetching; no built-in schema (use OpenAPI) | Item, order, partner, inventory services |
| **OData** | REST conventions with standardized querying (`$filter`, `$select`, `$expand`, `$top`) | Rich query semantics; metadata document | Complex queries can stress backends | ERP data services and cloud ERP APIs |
| **SOAP/WSDL** | XML with formal contracts, WS-Security | Strong contracts, enterprise security features | Verbose, heavier tooling | Legacy ERP and banking integrations |
| **GraphQL** | Client-specified queries against a typed schema | Precise payloads; single round trip | Caching and authorization complexity; potential expensive queries | Composite views (order, delivery, invoice) for portals |
| **gRPC** | Binary RPC over HTTP/2 with Protocol Buffers | High performance, streaming, strong typing | Less browser-native; tooling differences | Internal high-throughput microservices |
| **RFC/BAPI-style calls** | Vendor-specific remote function interfaces | Deep ERP logic access | Proprietary, tight coupling | Legacy ERP internal integrations [Inference: vendor-specific] |
| **Bulk/batch APIs** | Endpoints for large data sets, often asynchronous jobs | Efficient for volume | Job lifecycle complexity | Mass master data or historical loads |

#### REST Resource Design for MRP/ERP

| Principle | Guidance | Example |
| --- | --- | --- |
| **Nouns, not verbs** | Resources represent business entities | `/items`, `/purchase-orders`, `/work-orders` |
| **Hierarchy for containment** | Nest child resources under parents | `/purchase-orders/4500012345/lines` |
| **HTTP methods carry intent** | `GET` read, `POST` create/action, `PUT` replace, `PATCH` partial update, `DELETE` remove | `PATCH /items/AX-100-450` |
| **Plural collections** | Consistent naming | `/vendors`, not `/vendor` |
| **Action sub-resources for non-CRUD operations** | Model business actions explicitly | `POST /production-orders/1001/release` |
| **Filtering, sorting, paging via query parameters** | Avoid unbounded responses | `/items?plant=1000&type=FERT&page=2&pageSize=200` |
| **Consistent identifiers** | Stable, opaque IDs where possible | UUIDs or business keys documented as such |
| **Consistent error model** | Uniform problem details | RFC 7807-style `application/problem+json` |

#### HTTP Semantics: Safety and Idempotency

| Method | Safe (no state change) | Idempotent | Typical Use |
| --- | --- | --- | --- |
| `GET` | Yes | Yes | Retrieve resource |
| `HEAD` | Yes | Yes | Metadata check |
| `OPTIONS` | Yes | Yes | Capabilities |
| `PUT` | No | Yes | Full replacement / upsert |
| `DELETE` | No | Yes | Remove (repeat is harmless) |
| `PATCH` | No | Depends on design | Partial update |
| `POST` | No | No (by default) | Create, actions |

`POST` requests that create business documents (orders, goods receipts, payments) need an **idempotency key** so client retries do not create duplicates.

#### Status Codes

| Range | Meaning | Common Codes |
| --- | --- | --- |
| **2xx** | Success | `200 OK`, `201 Created`, `202 Accepted` (async), `204 No Content` |
| **3xx** | Redirection | `301`, `302`, `304 Not Modified` (caching) |
| **4xx** | Client error | `400 Bad Request`, `401 Unauthorized`, `403 Forbidden`, `404 Not Found`, `409 Conflict`, `412 Precondition Failed`, `422 Unprocessable Entity`, `429 Too Many Requests` |
| **5xx** | Server error | `500`, `502 Bad Gateway`, `503 Service Unavailable`, `504 Gateway Timeout` |

Retry guidance: retry `429`, `503`, `504`, connection errors, and timeouts (with backoff); do **not** blindly retry `400`, `401`, `403`, `404`, or `422`.

#### Example: OpenAPI Contract for a Purchase Order API

```yaml
openapi: 3.0.3
info:
  title: Purchase Order API
  version: 1.3.0
  description: Create and manage purchase orders in the ERP.
servers:
  - url: https://api.example.com/erp/v1
security:
  - oauth2: [po.read, po.write]
paths:
  /purchase-orders:
    get:
      summary: List purchase orders
      parameters:
        - { name: vendorId,  in: query, schema: { type: string } }
        - { name: status,    in: query, schema: { type: string, enum: [OPEN, PARTIAL, CLOSED] } }
        - { name: changedSince, in: query, schema: { type: string, format: date-time } }
        - { name: pageSize,  in: query, schema: { type: integer, default: 100, maximum: 500 } }
        - { name: cursor,    in: query, schema: { type: string } }
      responses:
        "200":
          description: Page of purchase orders
          content:
            application/json:
              schema:
                type: object
                properties:
                  items:
                    type: array
                    items: { $ref: "#/components/schemas/PurchaseOrder" }
                  nextCursor: { type: string, nullable: true }
    post:
      summary: Create a purchase order
      parameters:
        - name: Idempotency-Key
          in: header
          required: true
          schema: { type: string, maxLength: 64 }
      requestBody:
        required: true
        content:
          application/json:
            schema: { $ref: "#/components/schemas/PurchaseOrderCreate" }
      responses:
        "201":
          description: Created
          headers:
            Location: { schema: { type: string } }
          content:
            application/json:
              schema: { $ref: "#/components/schemas/PurchaseOrder" }
        "409": { description: Duplicate or state conflict }
        "422": { description: Business validation failed }
        "429": { description: Rate limit exceeded }
  /purchase-orders/{poNumber}:
    get:
      summary: Retrieve a purchase order
      parameters:
        - { name: poNumber, in: path, required: true, schema: { type: string } }
      responses:
        "200": { description: OK }
        "404": { description: Not found }
components:
  securitySchemes:
    oauth2:
      type: oauth2
      flows:
        clientCredentials:
          tokenUrl: https://auth.example.com/oauth/token
          scopes:
            po.read: Read purchase orders
            po.write: Create and modify purchase orders
  schemas:
    PurchaseOrderCreate:
      type: object
      required: [vendorId, currency, lines]
      properties:
        vendorId: { type: string }
        currency: { type: string, minLength: 3, maxLength: 3 }
        lines:
          type: array
          minItems: 1
          items:
            type: object
            required: [itemNo, quantity, uom, requestedDate]
            properties:
              itemNo: { type: string }
              quantity: { type: number, exclusiveMinimum: 0 }
              uom: { type: string }
              netPrice: { type: number }
              requestedDate: { type: string, format: date }
    PurchaseOrder:
      allOf:
        - $ref: "#/components/schemas/PurchaseOrderCreate"
        - type: object
          properties:
            poNumber: { type: string }
            status: { type: string }
            version: { type: integer }
```

**Key Points**

- The contract declares **idempotency requirements, scopes, error responses, and pagination** explicitly; consumers and gateways can validate against it.
- `version` (or an ETag) enables **optimistic concurrency**: updates supply the expected version to avoid overwriting concurrent changes.

#### Pagination Strategies

| Strategy | Mechanism | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **Offset/limit** | `?offset=200&limit=100` | Simple | Inconsistent under inserts/deletes; slow deep pages |
| **Page number** | `?page=3&pageSize=100` | Familiar | Same drawbacks as offset |
| **Cursor/keyset** | Opaque cursor derived from last key | Stable, efficient for large sets | Cannot jump to arbitrary page |
| **Time-based delta** | `changedSince=timestamp` | Efficient incremental sync | Clock/precision issues; use compound cursor with unique key |

Keyset pagination expressed in SQL for an order list sorted by `(changed_at, po_number)`:

```sql
SELECT po_number, changed_at, status
FROM purchase_order
WHERE (changed_at, po_number) > (:last_changed_at, :last_po_number)
ORDER BY changed_at, po_number
LIMIT 100;
```

Row-value comparison syntax varies by database; rewrite as an equivalent `OR` condition where unsupported.

#### Concurrency Control: ETags and Optimistic Locking

```http
GET /items/AX-100-450 HTTP/1.1
Host: api.example.com

HTTP/1.1 200 OK
ETag: "v17"
Content-Type: application/json

{ "itemNo": "AX-100-450", "leadTimeDays": 14, "version": 17 }
```

```http
PATCH /items/AX-100-450 HTTP/1.1
If-Match: "v17"
Content-Type: application/json

{ "leadTimeDays": 21 }

HTTP/1.1 412 Precondition Failed
```

A `412` response means another update changed the resource; the client must re-read and reconcile.

#### Example: Idempotent POST Handling (Server Side, Python)

```python
import hashlib, json

def create_purchase_order(request, db, idempotency_store):
    key = request.headers.get("Idempotency-Key")
    if not key:
        return 400, {"error": "Idempotency-Key header required"}

    body_hash = hashlib.sha256(request.raw_body).hexdigest()
    existing = idempotency_store.get(key)

    if existing:
        if existing["body_hash"] != body_hash:
            return 422, {"error": "Idempotency-Key reused with different payload"}
        return existing["status"], existing["response"]      # replay stored response

    with db.transaction():
        po = db.insert_purchase_order(json.loads(request.raw_body))
        response = {"poNumber": po.number, "status": "OPEN"}
        idempotency_store.put(key, {
            "body_hash": body_hash, "status": 201, "response": response
        }, ttl_hours=24)
    return 201, response
```

**Key Points**

- The **same key with a different payload** is rejected, preventing accidental key reuse.
- Storing the idempotency record **in the same transaction** as the business change avoids the "created but not recorded" gap.
- TTL and storage design must match the maximum realistic retry window.

#### Example: Client with Timeouts, Retries, and Backoff (Python)

```python
import random, time, uuid
import requests

def post_with_retry(url, payload, token, max_attempts=5):
    idem_key = str(uuid.uuid4())                       # same key across retries
    headers = {"Authorization": f"Bearer {token}",
               "Idempotency-Key": idem_key,
               "Content-Type": "application/json"}

    for attempt in range(1, max_attempts + 1):
        try:
            r = requests.post(url, json=payload, headers=headers, timeout=(3, 10))  # connect, read
            if r.status_code in (429, 502, 503, 504):
                raise RetryableError(r.status_code, r.headers.get("Retry-After"))
            r.raise_for_status()
            return r.json()
        except (requests.Timeout, requests.ConnectionError, RetryableError) as exc:
            if attempt == max_attempts:
                raise
            retry_after = getattr(exc, "retry_after", None)
            delay = float(retry_after) if retry_after else min(30, 0.5 * 2 ** (attempt - 1))
            time.sleep(delay + random.uniform(0, delay * 0.1))     # jitter

class RetryableError(Exception):
    def __init__(self, status, retry_after):
        self.status, self.retry_after = status, retry_after
```

Backoff delay follows:

$$d_n = \min\left(d_{max},\; d_0 \cdot 2^{\,n-1}\right) + \text{jitter}$$

where $d_0$ is the initial delay, $n$ the attempt number, and $d_{max}$ the cap.

#### API Security

| Concern | Controls |
| --- | --- |
| **Authentication** | OAuth 2.0 (client credentials for system-to-system; authorization code + PKCE for users), OpenID Connect, mutual TLS; avoid static API keys for sensitive operations |
| **Authorization** | Scopes and roles; object-level checks (can this caller see *this* purchase order?); attribute/plant-based access |
| **Transport security** | TLS 1.2+ everywhere; HSTS; certificate validation |
| **Input validation** | Schema validation, size limits, allow-lists, parameterized queries |
| **Rate limiting and quotas** | Per client, per endpoint; return `429` with `Retry-After` |
| **Secrets management** | Vault storage, rotation, no secrets in code or logs |
| **Data exposure** | Return only necessary fields; mask sensitive attributes |
| **Auditing** | Log caller identity, action, object, outcome; protect logs |
| **Common threats** | Broken object-level authorization, excessive data exposure, mass assignment, injection, SSRF, unrestricted resource consumption (as catalogued by API security guidance such as OWASP API Security Top 10) |
| **Gateway enforcement** | Central authentication, throttling, threat protection, and schema validation |

OAuth 2.0 client credentials flow:

```mermaid
sequenceDiagram
    participant C as Client System (e.g., MES)
    participant AS as Authorization Server
    participant GW as API Gateway
    participant ERP as ERP API

    C->>AS: POST /token (client_id, client_secret or signed assertion, scope)
    AS-->>C: access_token (short-lived), expires_in
    C->>GW: GET /items (Authorization: Bearer token)
    GW->>GW: Validate token, scopes, rate limit
    GW->>ERP: Forward request with identity context
    ERP-->>GW: 200 OK + data
    GW-->>C: 200 OK + data
```

#### API Versioning and Lifecycle

| Strategy | Example | Notes |
| --- | --- | --- |
| **URI versioning** | `/v1/items`, `/v2/items` | Explicit, cache-friendly, widely used |
| **Header versioning** | `Accept: application/vnd.example.v2+json` | Cleaner URLs; harder to test in browsers |
| **Query parameter** | `/items?version=2` | Simple; less RESTful |
| **Additive evolution** | Add optional fields only | Preferred; avoid new versions when possible |

**Backward-compatible changes:** adding optional fields, adding endpoints, adding enum values (if clients tolerate unknown values).

**Breaking changes:** removing/renaming fields, changing types or semantics, making optional fields required, changing error contracts.

Deprecation practice: announce, provide a `Deprecation`/`Sunset` header, run versions in parallel, monitor usage per consumer, and retire with agreed dates.

#### Synchronous vs. Asynchronous APIs

Long-running ERP operations (MRP run, mass cost roll-up, large posting batches) should not block a request.

```http
POST /mrp-runs HTTP/1.1
Content-Type: application/json

{ "plant": "1000", "horizonDays": 90 }

HTTP/1.1 202 Accepted
Location: /mrp-runs/9f1c2a
Retry-After: 30
```

```http
GET /mrp-runs/9f1c2a HTTP/1.1

HTTP/1.1 200 OK
{ "id": "9f1c2a", "status": "RUNNING", "progress": 0.42 }
```

Completion can be delivered by **polling the status resource**, a **webhook callback**, or a **queue message**.

#### Rate Limiting Models

| Algorithm | Behavior |
| --- | --- |
| **Fixed window** | Count per window; simple; allows bursts at window edges |
| **Sliding window** | Smoother enforcement by tracking recent timestamps |
| **Token bucket** | Tokens replenish at rate $r$; burst up to capacity $B$ |
| **Leaky bucket** | Requests drain at constant rate; smooths bursts |

Token bucket admits a request when a token is available. Maximum requests in a window of length $T$:

$$N_{max}(T) \le B + r \cdot T$$

where $B$ is bucket capacity and $r$ is the refill rate.

#### API Gateway Responsibilities

| Function | Description |
| --- | --- |
| **Routing/versioning** | Map external paths to backend services |
| **Authentication/authorization** | Token validation, scope enforcement |
| **Rate limiting/quotas** | Protect the ERP from overload |
| **Transformation** | Header/payload adjustments, protocol mediation |
| **Caching** | Reduce load for read-heavy resources |
| **Schema validation** | Enforce OpenAPI contracts |
| **Observability** | Metrics, logs, trace propagation |
| **Developer portal** | Documentation, key management, subscriptions |
| **Resilience** | Timeouts, circuit breakers, retries at the edge |

#### ERP-Specific API Considerations

| Concern | Guidance |
| --- | --- |
| **Protecting the ERP core** | Avoid exposing heavy transactional queries directly; use read replicas, caches, or derived data stores for high-volume reads |
| **Business logic reuse** | Use supported APIs/services so validation, authorizations, and side effects execute; avoid direct database writes [Inference: most ERP vendors discourage direct table writes] |
| **Locking and posting periods** | Handle document locks, closed periods, and blocked items with clear error semantics |
| **Bulk operations** | Provide batch endpoints or async jobs; single-record calls in loops are inefficient |
| **Master data vs. transactional data** | Different consistency, volume, and change frequency; design APIs accordingly |
| **Multi-plant / multi-company scoping** | Include organizational scope in requests and authorization |
| **Units and currencies** | Explicit units and ISO currency codes in payloads |
| **Time handling** | ISO 8601 with time zone or UTC; distinguish business dates from timestamps |

### Part 2: Webhooks

#### What a Webhook Is

A webhook is an **HTTP callback**: when an event occurs in the source system, it sends an HTTP `POST` (typically JSON) to a URL registered by the subscriber. It inverts polling: rather than the consumer repeatedly asking "anything new?", the producer tells the consumer.

```mermaid
sequenceDiagram
    participant Sub as Subscriber (Receiver)
    participant Src as Source System
    participant Evt as Event Occurs

    Sub->>Src: Register webhook: url, events, secret
    Src-->>Sub: Subscription ID
    Evt->>Src: Business event (e.g., order shipped)
    Src->>Src: Build payload, sign with secret
    Src->>Sub: HTTP POST payload + signature headers
    Sub->>Sub: Verify signature, deduplicate, enqueue
    Sub-->>Src: 2xx response quickly
    Note over Src,Sub: If no 2xx: Source retries with backoff
```

#### Polling vs. Webhooks

| Aspect | Polling API | Webhook |
| --- | --- | --- |
| **Latency** | Up to the poll interval | Near-real-time |
| **Efficiency** | Many empty requests | Requests only on events |
| **Complexity** | Simple for the consumer | Requires a publicly reachable, secured receiver |
| **Reliability** | Consumer controls retries and catch-up | Depends on sender retry policy; needs reconciliation |
| **Cost** | Usage cost scales with poll frequency | Usage scales with event count |
| **Best for** | Systems without webhook support; catch-up sync | Timely notification from SaaS or partner systems |

Polling cost per flow:

$$N_{polls/day} = \frac{86{,}400}{T_{interval}}$$

For $T_{interval} = 60$ s this is $1{,}440$ requests/day per flow regardless of activity.

#### Webhook Payload Strategies

| Strategy | Description | Trade-off |
| --- | --- | --- |
| **Thin event (notification)** | Payload has event type and resource ID; receiver calls the API for details | Small, safe payloads; extra API calls and dependency on provider availability |
| **Fat event (state transfer)** | Payload includes the relevant resource state | Fewer calls; larger payloads; possible stale data if event and current state diverge |
| **Delta event** | Payload includes what changed (before/after) | Useful for audit and selective processing; more complex consumers |

Example event (fat event with metadata):

```json
{
  "id": "evt_01HW9ZQ3K8M2",
  "type": "shipment.dispatched",
  "version": "2",
  "occurredAt": "2025-04-02T10:22:41Z",
  "resource": {
    "shipmentId": "SHP-778812",
    "orderNo": "4500012345",
    "carrier": "UPSN",
    "trackingNo": "1Z999AA10123456784",
    "lines": [
      { "itemNo": "AX-100-450", "quantity": 250, "uom": "EA" }
    ]
  },
  "correlationId": "ORD-2025-0402-0087"
}
```

#### Webhook Security

| Threat | Mitigation |
| --- | --- |
| **Spoofed sender** | HMAC signature verification using a shared secret; or asymmetric signatures |
| **Payload tampering** | Signature covers the raw body |
| **Replay attacks** | Include timestamp in the signed content; reject stale timestamps; deduplicate by event ID |
| **Endpoint discovery/abuse** | Unguessable URLs, allow-list sender IPs where published, rate limit |
| **Server-side request forgery (SSRF)** by senders | Senders should validate subscriber URLs and block internal addresses; receivers validate too |
| **Information leakage** | Minimal payloads for sensitive data; HTTPS only |
| **Slow/blocked receiver (DoS)** | Respond quickly, process asynchronously |
| **Secret leakage** | Vault storage, rotation with overlap period |

HMAC verification with timestamp tolerance (Python):

```python
import hmac, hashlib, time

TOLERANCE_SECONDS = 300

def verify_webhook(raw_body: bytes, headers: dict, secret: bytes) -> bool:
    timestamp = headers.get("X-Webhook-Timestamp")
    signature = headers.get("X-Webhook-Signature")     # e.g., hex HMAC-SHA256
    if not timestamp or not signature:
        return False

    if abs(time.time() - int(timestamp)) > TOLERANCE_SECONDS:
        return False                                   # possible replay

    signed_payload = timestamp.encode() + b"." + raw_body
    expected = hmac.new(secret, signed_payload, hashlib.sha256).hexdigest()
    return hmac.compare_digest(expected, signature)    # constant-time comparison
```

**Key Points**

- Verify against the **raw request body bytes** before any JSON parsing or re-serialization; whitespace or key-order changes break signatures.
- Signature header names and formats differ per provider; follow the sender's documentation.

#### Receiver Design: Acknowledge Fast, Process Async

The single most important receiver rule: **return a `2xx` quickly and do the real work asynchronously**. Slow processing triggers sender timeouts and retries, producing duplicates and failures.

```mermaid
flowchart LR
    A[Webhook HTTP POST] --> B[Verify Signature and Timestamp]
    B -- Invalid --> C[401/403 Reject]
    B -- Valid --> D[Check Duplicate by Event ID]
    D -- Duplicate --> E[200 OK, skip]
    D -- New --> F[Persist Raw Event / Enqueue to Internal Queue]
    F --> G[Return 202 or 200 within 1-3 seconds]
    F --> H[Async Worker: validate, map, post to ERP]
    H --> I{Success?}
    I -- Yes --> J[Mark Processed]
    I -- No --> K[Retry with Backoff then DLQ]
```

Receiver implementation sketch (Python, web framework agnostic):

```python
def webhook_endpoint(request, event_store, queue, secret):
    if not verify_webhook(request.raw_body, request.headers, secret):
        return 401, "invalid signature"

    event = request.json()
    event_id = event["id"]

    if not event_store.insert_if_absent(event_id, request.raw_body):
        return 200, "duplicate"                    # already received

    queue.publish("erp.inbound.events", event, key=event["resource"].get("orderNo"))
    return 202, "accepted"                         # respond before heavy processing
```

#### Sender Design: Reliable Delivery

If your ERP or platform *sends* webhooks, provide:

| Capability | Description |
| --- | --- |
| **Subscription management** | API/UI to register, update, pause, and delete endpoints and event filters |
| **Signing** | Per-subscription secrets; rotation with dual-secret grace period |
| **Retries** | Exponential backoff with jitter over a bounded window (e.g., hours to days) |
| **Timeouts** | Short per-attempt timeouts (e.g., 5 to 10 seconds) |
| **Delivery log** | Attempts, status codes, latencies, payload replays |
| **Ordering statement** | Document that ordering is not guaranteed, or provide sequence numbers/version fields |
| **Auto-disable** | Suspend endpoints after sustained failures; notify owners |
| **Replay/redelivery** | Allow manual or API-based redelivery of failed events |
| **Event catalog and schema** | Documented event types and payload schemas with versions |
| **Transactional emission** | Use an outbox so events are emitted only if the business change commits |

Retry schedule example (illustrative): immediate, 30 s, 2 min, 10 min, 1 h, 6 h, 24 h, then dead-letter/disable. The cumulative maximum retry duration should be documented for consumers.

#### Ordering, Duplicates, and Reconciliation

Because webhooks are typically **at-least-once** and **unordered**, receivers must defend against:

| Issue | Defense |
| --- | --- |
| **Duplicate delivery** | Deduplicate on event ID; make handlers idempotent |
| **Out-of-order delivery** | Compare `version`/`sequence`/`occurredAt` with stored state; ignore stale events; or fetch current state via API (thin-event pattern) |
| **Missed events** | Periodic **reconciliation** using the provider's list API with `changedSince`; reconcile counts and totals |
| **Partial failure** | Persist first, process later; retry from durable storage |

Stale-event guard:

```python
def apply_status_event(event, db):
    order = db.get_order(event["resource"]["orderNo"])
    incoming_version = event["resource"]["version"]
    if order and incoming_version <= order.last_event_version:
        return "STALE_IGNORED"
    db.update_order_status(order.no, event["resource"]["status"], incoming_version)
    return "APPLIED"
```

#### Webhooks in MRP/ERP Scenarios

| Scenario | Event Source | Consumer Action |
| --- | --- | --- |
| E-commerce order placed | Storefront | Create ERP sales order (via API or queue) |
| Carrier tracking updates | Carrier/TMS | Update delivery status; notify customer |
| Supplier portal confirms PO | Supplier portal | Update PO confirmation dates |
| Payment received | Payment gateway | Post incoming payment, release order blocks |
| CRM account changed | CRM | Update customer master data |
| Cloud PLM engineering release | PLM SaaS | Trigger item/BOM import |
| IoT/machine alerts | IoT platform | Create maintenance notification |
| E-invoice status change | E-invoicing network | Update invoice legal status in ERP |

### Part 3: Message Queues

#### Core Model

A message queue is a **durable buffer between producers and consumers**. Producers publish messages to the broker and continue; consumers process messages at their own pace and acknowledge completion. The broker persists messages until acknowledged.

```mermaid
flowchart LR
    P1[Producer: WMS] --> Q[(Queue: erp.inventory.movements)]
    P2[Producer: MES] --> Q
    Q --> C1[Consumer Instance 1]
    Q --> C2[Consumer Instance 2]
    Q --> C3[Consumer Instance 3]
    C1 --> ERP[ERP Posting Service]
    C2 --> ERP
    C3 --> ERP
    Q -. repeated failures .-> DLQ[(Dead Letter Queue)]
```

**Benefits:**

| Benefit | Explanation |
| --- | --- |
| **Temporal decoupling** | Producer and consumer need not be online simultaneously |
| **Load leveling** | Queue absorbs bursts; consumers process at sustainable rate |
| **Reliability** | Persistence, acknowledgments, and redelivery reduce loss |
| **Scalability** | Add consumers to increase throughput (competing consumers) |
| **Isolation** | Slow or failing consumers do not block producers |
| **Workflow decomposition** | Steps become independently scalable and retryable |

#### Messaging Models

| Model | Description | Example |
| --- | --- | --- |
| **Point-to-point queue** | Each message delivered to exactly one consumer among competing consumers | Work distribution: post goods movements |
| **Publish/subscribe (topic)** | Each message delivered to all subscribers | `item.released` consumed by ERP, MES, WMS |
| **Request/reply over queues** | Reply-to queue and correlation ID for asynchronous responses | Async availability request |
| **Work queue with priority** | Higher-priority messages processed first | Urgent production changes |
| **Delayed/scheduled messages** | Delivery deferred to a future time | Retry later, reminders |
| **Log/streaming (partitioned, retained)** | Append-only log; consumers track offsets; replay supported | Inventory event stream, IoT telemetry |

#### Queues vs. Logs

| Aspect | Traditional Queue (broker-managed removal) | Log/Stream (retention-based) |
| --- | --- | --- |
| **Message lifecycle** | Removed after acknowledgment | Retained for a period; consumers track positions |
| **Replay** | Limited/none | Native (reset offset) |
| **Multiple independent consumers** | Via separate queues/subscriptions | Native (consumer groups) |
| **Ordering** | Per queue | Per partition |
| **Typical use** | Task distribution, workflow steps | Event streaming, analytics, event sourcing |
| **Throughput scaling** | Add consumers, sometimes partitions | Partition count and consumer groups |

[Inference: product boundaries blur; many brokers offer both queue and log semantics with different configuration.]

#### Delivery Semantics

| Semantic | Description | Implication |
| --- | --- | --- |
| **At-most-once** | Message may be lost but never duplicated | Acceptable only for non-critical telemetry |
| **At-least-once** | Message never lost (if persisted) but may be redelivered | Most common; requires idempotent consumers |
| **Exactly-once (effectively)** | Result equals a single processing | Achieved via transactions, idempotency, and deduplication; platform-dependent [Inference] |

Duplicate redelivery arises when a consumer processes a message but fails (or times out) **before acknowledging**; the broker redelivers.

```mermaid
sequenceDiagram
    participant B as Broker
    participant C as Consumer
    participant ERP as ERP

    B->>C: Deliver message M (visibility timeout starts)
    C->>ERP: Post goods movement
    ERP-->>C: Success
    Note over C: Crash before ack
    B->>B: Timeout expires; M becomes visible again
    B->>C: Redeliver message M
    C->>C: Dedupe check: already processed?
    C-->>B: Ack (skip re-posting)
```

#### Acknowledgment and Visibility Timeout

| Mechanism | Behavior |
| --- | --- |
| **Manual ack** | Consumer acks after successful processing; failures cause redelivery |
| **Auto ack** | Broker treats delivery as processed immediately; risk of loss if consumer fails |
| **Nack / requeue** | Consumer signals failure; broker redelivers or dead-letters |
| **Visibility timeout / lease** | Message hidden during processing; must exceed max processing time or be extended (heartbeat) |
| **Prefetch / batch size** | Limits in-flight messages per consumer; protects memory and fairness |

The visibility timeout must satisfy:

$$T_{visibility} > T_{processing,p99} + T_{margin}$$

otherwise messages reappear while still being processed, producing avoidable duplicates.

#### Ordering

| Scope | Guarantee |
| --- | --- |
| **Single queue, single consumer** | FIFO in most brokers |
| **Single queue, competing consumers** | Delivery order preserved, processing order not guaranteed |
| **Partitioned log** | Order preserved per partition |
| **Global** | Not scalable; avoid |

For MRP/ERP inventory movements, order matters **per item and location**. Use a **partition/message-group key** such as `plant|itemNo|location` so all messages for the same stock record go to the same partition/consumer sequence.

Partition assignment:

$$p = hash(key) \bmod P$$

where $P$ is the number of partitions. Changing $P$ changes the mapping; plan partition counts with growth in mind.

#### Poison Messages, Retries, and Dead Letter Queues

```mermaid
flowchart TD
    A[Message Delivered] --> B{Process Successfully?}
    B -- Yes --> C[Ack]
    B -- No --> D{Error Type}
    D -- Transient: timeout, lock, 503 --> E[Retry with Backoff Delay]
    E --> F{Attempts Exhausted?}
    F -- No --> A
    F -- Yes --> G[Move to DLQ]
    D -- Permanent: validation, unknown item --> G
    G --> H[Alert and Triage]
    H --> I{Fixable?}
    I -- Yes --> J[Correct Data / Config, Redrive from DLQ]
    I -- No --> K[Discard with Audit Record]
    J --> A
```

| Practice | Description |
| --- | --- |
| **Max delivery attempts** | Cap retries (e.g., 5 to 10) before dead-lettering |
| **Delayed retry queues** | Route failures to retry queues with increasing delay tiers |
| **DLQ metadata** | Preserve original payload, error, stack, attempt count, timestamps |
| **Redrive tooling** | Controlled reprocessing after root-cause fix |
| **Alerting** | Alert on DLQ depth and message age |
| **Poison isolation** | Prevent a single bad message from blocking a partition or FIFO group |

#### Example: Idempotent Queue Consumer (Python)

```python
import json

def handle_message(msg, db, erp_client):
    payload = json.loads(msg.body)
    message_id = payload["messageId"]

    with db.transaction():
        if db.processed_messages.exists(message_id):
            msg.ack()                                   # duplicate: acknowledge and skip
            return

        try:
            result = erp_client.post_goods_movement(
                movement_id=message_id,                 # idempotency key for downstream call
                plant=payload["plant"],
                item_no=payload["itemNo"],
                quantity=payload["quantity"],
                uom=payload["uom"],
                movement_type=payload["movementType"],
            )
        except TransientError:
            msg.nack(requeue=True)                      # broker redelivers after delay
            return
        except PermanentError as exc:
            db.error_log.insert(message_id, str(exc), payload)
            msg.nack(requeue=False)                     # route to DLQ
            return

        db.processed_messages.insert(message_id, result.doc_no)

    msg.ack()                                           # ack only after durable commit
```

**Key Points**

- The **deduplication record and business effect commit together**; acknowledgment happens after commit.
- Passing `movement_id` to the ERP call provides **end-to-end idempotency** if the downstream API supports it.
- Distinguishing **transient** from **permanent** errors prevents infinite retry loops.

#### Example: Publishing with the Transactional Outbox

Avoids the dual-write problem (updating the database and publishing a message as two separate operations).

```sql
BEGIN;
  UPDATE production_order
     SET status = 'CONFIRMED', confirmed_qty = confirmed_qty + 50
   WHERE order_no = '1000456';

  INSERT INTO outbox (message_id, topic, message_key, payload, created_at)
  VALUES (gen_random_uuid(), 'mes.production.confirmed', '1000456',
          '{"orderNo":"1000456","quantity":50,"uom":"EA"}', now());
COMMIT;
-- A relay (poller or change-data-capture) publishes unsent outbox rows to the broker
-- and marks them published after broker acknowledgment.
```

```mermaid
sequenceDiagram
    participant App as Application
    participant DB as Database
    participant Relay as Outbox Relay
    participant Broker as Message Broker
    participant Cons as Consumer

    App->>DB: BEGIN; business update + outbox insert; COMMIT
    Relay->>DB: Poll or CDC: unsent outbox rows
    Relay->>Broker: Publish message
    Broker-->>Relay: Publisher confirm
    Relay->>DB: Mark row published
    Broker->>Cons: Deliver (at-least-once)
    Cons->>Cons: Deduplicate and process
    Cons-->>Broker: Ack
```

#### Queue Sizing and Capacity

Little's Law estimates concurrent in-flight work:

$$L = \lambda \cdot W$$

where $L$ is average messages in flight, $\lambda$ is arrival rate, and $W$ is average processing time. Required consumers $N_c$ for a steady arrival rate with per-consumer capacity $\mu$:

$$N_c \ge \frac{\lambda}{\mu}$$

Queue backlog grows when $\lambda > N_c \cdot \mu$. Backlog drain time after a burst:

$$T_{drain} = \frac{Q_0}{N_c \cdot \mu - \lambda}$$

where $Q_0$ is the initial queue depth, valid only if $N_c \cdot \mu > \lambda$. Example: backlog $Q_0 = 60{,}000$, arrival rate $\lambda = 50$ msg/s, capacity $N_c \cdot \mu = 200$ msg/s gives $T_{drain} = 60{,}000/150 = 400$ s [Inference: real drain time depends on downstream ERP capacity, locking, and batching effects].

#### Broker Selection Considerations

| Consideration | Questions |
| --- | --- |
| **Delivery and ordering** | Required guarantees, partitioning, FIFO groups |
| **Throughput and latency** | Messages per second, message sizes, tail latency needs |
| **Durability and HA** | Replication, quorum, cross-region failover, RPO/RTO |
| **Protocols and clients** | AMQP, MQTT, Kafka protocol, JMS, HTTP; language support |
| **Retention and replay** | Need to reprocess history? |
| **Routing features** | Topics, headers, content-based routing, priorities, delays |
| **Operations** | Managed service vs. self-hosted; monitoring; upgrades |
| **Security** | TLS, authentication, authorization per topic/queue, encryption at rest |
| **Cost** | Per-message, throughput units, storage, egress |
| **Ecosystem** | Connectors, schema registry, iPaaS integration |

Common protocol characteristics:

| Protocol | Characteristics | Typical Domain |
| --- | --- | --- |
| **AMQP** | Rich routing (exchanges, queues), reliable messaging | Enterprise messaging |
| **MQTT** | Lightweight publish/subscribe, QoS levels, small footprint | IoT, shop-floor devices |
| **JMS** | Java messaging API, semantics implemented by providers | Java enterprise systems |
| **Kafka-style log protocol** | Partitioned, retained log, consumer groups | Event streaming, high volume |
| **HTTP-based queue APIs** | Simple REST access to managed queues | Cloud-native services |
| **STOMP/WebSocket** | Simple text-based messaging | Web/mobile clients |

MQTT quality of service levels:

| QoS | Meaning |
| --- | --- |
| **0** | At most once (fire and forget) |
| **1** | At least once (acknowledged; duplicates possible) |
| **2** | Exactly once handshake (highest overhead) |

### Message Design and Contracts

#### Message Types

| Type | Description | Example |
| --- | --- | --- |
| **Command** | Request to perform an action; one handler | `PostGoodsMovement` |
| **Event** | Fact that occurred; many subscribers | `GoodsMovementPosted` |
| **Document message** | Carries a business document/state | `SalesOrder` payload |
| **Query/Reply** | Request for data with reply channel | `GetAvailability` with `replyTo` |

#### Message Envelope

Separate **metadata** from **payload**.

```json
{
  "header": {
    "messageId": "0c1d6e7a-6b7c-4d0e-9d5f-3a1b2c4d5e6f",
    "type": "InventoryMovement.Posted",
    "schemaVersion": "1.2",
    "occurredAt": "2025-04-02T10:22:41Z",
    "producer": "WMS",
    "correlationId": "TO-2025-04-02-0087",
    "causationId": "cmd-77f1",
    "partitionKey": "1000|AX-100-450|FG01",
    "traceparent": "00-4bf92f3577b34da6a3ce929d0e0e4736-00f067aa0ba902b7-01"
  },
  "payload": {
    "plant": "1000",
    "itemNo": "AX-100-450",
    "storageLocation": "FG01",
    "movementType": "311",
    "quantity": 3,
    "uom": "EA",
    "lot": "L240315"
  }
}
```

| Header Field | Purpose |
| --- | --- |
| **messageId** | Deduplication key |
| **type / schemaVersion** | Routing and compatibility |
| **occurredAt** | Business event time (distinct from broker timestamp) |
| **correlationId** | Trace a business transaction across systems |
| **causationId** | Link a message to the message/command that triggered it |
| **partitionKey** | Ordering scope |
| **traceparent** | Distributed tracing context |

#### Schema Governance

- Define schemas with **JSON Schema, Avro, Protobuf, or AsyncAPI** for event/message contracts.
- Use a **schema registry** with compatibility rules (backward, forward, full).
- Prefer **additive changes**; version breaking changes explicitly.
- Publish an **event catalog** with owner, semantics, retention, and consumers.
- Use **consumer-driven contract tests** to catch breaking changes before release.

AsyncAPI excerpt describing a message channel:

```yaml
asyncapi: 2.6.0
info:
  title: Inventory Events
  version: 1.2.0
channels:
  inventory/movements/posted:
    subscribe:
      summary: Receive posted inventory movements
      message:
        name: InventoryMovementPosted
        contentType: application/json
        headers:
          type: object
          required: [messageId, schemaVersion, occurredAt]
          properties:
            messageId: { type: string, format: uuid }
            schemaVersion: { type: string }
            occurredAt: { type: string, format: date-time }
        payload:
          type: object
          required: [plant, itemNo, quantity, uom]
          properties:
            plant: { type: string }
            itemNo: { type: string }
            quantity: { type: number }
            uom: { type: string }
```

### Comparative Analysis and Selection

#### Decision Guide

```mermaid
flowchart TD
    A[Integration Need] --> B{Caller needs an immediate result?}
    B -- Yes --> C{Operation short and fast?}
    C -- Yes --> D[Synchronous API]
    C -- No --> E[Async API: 202 Accepted + status resource or callback]
    B -- No --> F{Producer external / SaaS and HTTP-only?}
    F -- Yes --> G[Webhook receiver, then enqueue internally]
    F -- No --> H{Need buffering, retries, fan-out, high volume, or ordering?}
    H -- Yes --> I[Message Queue / Topic / Stream]
    H -- No --> J[Scheduled API poll or batch file]
    D --> K[Protect with gateway, rate limits, timeouts, idempotency]
    E --> K
    G --> L[Verify signature, dedupe, ack fast, process async]
    I --> M[Idempotent consumers, DLQ, monitoring]
```

| Requirement | Prefer |
| --- | --- |
| Immediate validation (price, credit, availability) | Synchronous API |
| Create a document and get its number back | Synchronous API (with idempotency) or async API with status |
| Long-running job (MRP run, mass update) | Async API (202 + status/webhook/queue completion) |
| External SaaS notifies you of changes | Webhook |
| Guarantee no loss when downstream ERP is down | Message queue |
| Distribute one event to many consumers | Topic / pub-sub queue |
| High-volume shop-floor or warehouse events | Queue or stream (with partition keys) |
| Smooth bursty load into a rate-limited ERP | Queue with controlled consumer concurrency |
| Source lacks webhooks/events | Polling API with watermark, or CDC |
| Ordering per entity | Partitioned queue/stream keyed by entity |
| Firm audit trail and replay | Log/stream with retention, plus stored raw events |
| Partner requires HTTP push | Webhook (and receive into internal queue) |

#### Cost and Effort Perspective

| Mechanism | Build Effort | Operating Effort | Typical Cost Drivers |
| --- | --- | --- | --- |
| **API (consuming)** | Low | Low to medium | Request volume, rate limits, retries |
| **API (providing)** | Medium | Medium | Gateway, capacity, security, lifecycle governance |
| **Webhook (receiving)** | Low to medium | Medium | Public endpoint security, dedupe store, reconciliation |
| **Webhook (providing)** | Medium to high | Medium to high | Subscription management, retries, delivery logs |
| **Message queue** | Medium | Medium to high (self-hosted) or low (managed) | Broker capacity/service fees, storage, monitoring, schema governance |

### Combined Architecture for MRP/ERP

Most real designs layer the three mechanisms.

```mermaid
flowchart LR
    subgraph External[External Systems]
        ECOM[E-commerce / Storefront]
        SUP[Supplier Portal]
        CARR[Carrier / TMS]
        BANK[Payment Gateway]
    end

    subgraph Edge[Edge / Integration Layer]
        GW[API Gateway: auth, rate limits, validation]
        WHR[Webhook Receiver: verify, dedupe, ack fast]
        BROKER[(Message Broker: queues, topics, DLQ)]
        ORCH[Orchestration / Integration Flows]
    end

    subgraph Internal[Internal Systems]
        ERP[ERP / MRP Core]
        MES[MES]
        WMS[WMS]
        PLM[PLM]
        DW[(Data Warehouse)]
    end

    ECOM -->|Webhook: order placed| WHR
    CARR -->|Webhook: tracking| WHR
    BANK -->|Webhook: payment| WHR
    SUP -->|API calls| GW
    ECOM -->|API: availability query| GW
    WHR --> BROKER
    GW --> ORCH
    BROKER --> ORCH
    ORCH -->|Supported ERP API| ERP
    MES -->|Events| BROKER
    WMS -->|Events| BROKER
    PLM -->|Events| BROKER
    BROKER --> ERP
    BROKER --> MES
    BROKER --> WMS
    BROKER --> DW
    ERP -->|Outbox events| BROKER
```

**Key Points**

- **Webhooks at the edge, queues in the core:** external HTTP events are acknowledged quickly and converted into internal queue messages, decoupling third-party timing from ERP processing.
- **APIs for synchronous questions** (availability, price, status) and **queues for reliable state propagation** (orders, movements, confirmations).
- **The ERP is protected** by gateway rate limits and by queue-controlled consumer concurrency, preventing external bursts from overloading transaction processing.

### Practical Example 1: Order-to-Cash with Webhook, Queue, and API

```mermaid
sequenceDiagram
    participant Shop as E-commerce
    participant WH as Webhook Receiver
    participant Q as Broker (orders.inbound)
    participant W as Order Worker
    participant ERP as ERP API
    participant Carrier as Carrier System

    Shop->>WH: POST webhook: order.placed (signed)
    WH->>WH: Verify signature, dedupe by event id
    WH->>Q: Publish OrderPlaced (key = orderId)
    WH-->>Shop: 202 Accepted
    Q->>W: Deliver OrderPlaced
    W->>ERP: GET /availability?item&plant (sync API)
    ERP-->>W: ATP result
    W->>ERP: POST /sales-orders (Idempotency-Key = orderId)
    ERP-->>W: 201 Created (salesOrderNo)
    W->>Shop: PATCH order status: Confirmed (API)
    W-->>Q: Ack
    ERP->>Q: Publish DeliveryCreated (outbox)
    Q->>Carrier: Booking request
    Carrier->>WH: POST webhook: shipment.dispatched
    WH->>Q: Publish ShipmentDispatched
    Q->>W: Deliver ShipmentDispatched
    W->>ERP: POST /deliveries/{id}/goods-issue
    W->>Shop: PATCH order: Shipped + tracking
```

Worker logic (Python):

```python
def process_order_placed(msg, erp, shop, db):
    order = msg.payload
    order_id = order["orderId"]

    if db.processed.exists(order_id):
        return msg.ack()

    atp = erp.get_availability(item=order["itemNo"], plant=order["plant"])   # sync API
    if atp["atpQty"] < order["quantity"]:
        shop.update_status(order_id, "BACKORDERED")
        db.processed.insert(order_id, "BACKORDERED")
        return msg.ack()

    so = erp.create_sales_order(payload=map_order(order), idempotency_key=order_id)
    shop.update_status(order_id, "CONFIRMED", erp_ref=so["salesOrderNo"])
    db.processed.insert(order_id, so["salesOrderNo"])
    msg.ack()
```

### Practical Example 2: Shop-Floor Confirmations via Queue with Per-Order Ordering

```python
# Producer (MES): partition by production order so confirmations for one order stay ordered
def publish_confirmation(producer, order_no, operation, yield_qty, scrap_qty):
    producer.send(
        topic="mes.production.confirmations",
        key=order_no,                      # partition key
        value={
            "messageId": str(uuid.uuid4()),
            "orderNo": order_no,
            "operation": operation,
            "yieldQty": yield_qty,
            "scrapQty": scrap_qty,
            "sequence": next_sequence(order_no),
            "occurredAt": utcnow_iso(),
        },
    )

# Consumer (ERP integration): guard against out-of-order or duplicate confirmations
def consume_confirmation(msg, db, erp):
    m = msg.value
    state = db.get_confirmation_state(m["orderNo"])

    if m["sequence"] <= state.last_sequence:
        return msg.ack()                                   # duplicate or stale

    if m["sequence"] != state.last_sequence + 1:
        return msg.nack(requeue=True, delay_sec=15)        # gap: wait for missing message

    erp.confirm_operation(order_no=m["orderNo"], operation=m["operation"],
                          yield_qty=m["yieldQty"], scrap_qty=m["scrapQty"],
                          idempotency_key=m["messageId"])
    db.set_last_sequence(m["orderNo"], m["sequence"])
    msg.ack()
```

**Key Points**

- Keying by **production order** ensures ordering within an order across partitions.
- Gap handling (`nack` with delay) is a design choice; unbounded waiting requires a maximum wait and escalation path.

### Practical Example 3: Polling API with Watermark as Webhook Fallback

Where the source supports neither webhooks nor events, or as a reconciliation safety net:

```python
def reconcile_changes(store, api, publish):
    since = store.get("po_watermark", "1970-01-01T00:00:00Z")
    cursor, newest = None, since

    while True:
        page = api.get("/purchase-orders",
                        params={"changedSince": since, "cursor": cursor, "pageSize": 200})
        for po in page["items"]:
            publish("erp.po.changed", key=po["poNumber"], value=po)   # idempotent downstream
            newest = max(newest, po["changedAt"])
        cursor = page.get("nextCursor")
        if not cursor:
            break

    store.set("po_watermark", newest)       # advance only after all pages published
```

Run this reconciliation on a schedule (e.g., hourly) **in addition to** webhooks; it recovers missed events and reveals gaps.

### Observability

| Layer | Signals |
| --- | --- |
| **APIs** | Request rate, latency percentiles (P50/P95/P99), error rate by status, throttled requests, per-consumer usage |
| **Webhooks (receiver)** | Deliveries received, signature failures, duplicates, processing lag, ack latency |
| **Webhooks (sender)** | Delivery success rate, retry counts, endpoint failure streaks, disabled subscriptions |
| **Queues** | Depth, oldest message age, publish/consume rates, redeliveries, DLQ depth, consumer lag, in-flight count |
| **Business** | Documents in flight, stuck orders, reconciliation variances, time-to-confirm |
| **Tracing** | Correlation/trace IDs across API calls, webhooks, and messages |
| **Cost** | Requests, messages, and data volume by flow and consumer |

Key formulas:

$$ErrorRate = \frac{N_{5xx} + N_{failed}}{N_{total}} \times 100\%$$



$$ConsumerLag = Offset_{latest} - Offset_{committed}$$



$$MessageAge_{oldest} = T_{now} - T_{enqueued,\ oldest\ unprocessed}$$

Alert on sustained growth of queue age and DLQ depth rather than on depth alone, since a deep but fast-draining queue may be healthy.

Trace propagation across mechanisms:

```text
HTTP API call:     traceparent header
Webhook payload:   correlationId in payload + traceparent header if provided
Queue message:     traceparent and correlationId in message headers
```

### Testing Strategy

| Test Type | Purpose | Applies To |
| --- | --- | --- |
| **Contract tests** | Verify providers and consumers honor OpenAPI/AsyncAPI/JSON Schema | APIs, webhooks, messages |
| **Unit tests** | Validate mapping, validation, idempotency, ordering logic | All |
| **Integration tests** | Verify real or sandboxed endpoints and brokers | All |
| **Signature tests** | Valid, invalid, expired, and replayed webhook signatures | Webhooks |
| **Duplicate/out-of-order tests** | Redeliver and reorder events; verify single effect and stale handling | Webhooks, queues |
| **Failure injection** | Timeouts, 5xx, broker outage, consumer crash before ack | All |
| **Load/performance tests** | Throughput, latency, rate limit behavior, backlog drain | APIs, queues |
| **Security tests** | AuthN/Z, injection, SSRF, excessive data exposure, token handling | APIs, webhooks |
| **Reconciliation tests** | Compare source and target after replay or outage | Webhooks, queues |
| **Chaos/resilience tests** | Broker failover, partition rebalancing, network partitions | Queues |

Example idempotency test (pytest style):

```python
def test_duplicate_message_has_single_effect(consumer, message, erp_stub):
    consumer.handle(message)
    consumer.handle(message)            # simulated redelivery
    assert erp_stub.posted_count(message.id) == 1
    assert consumer.ack_count(message.id) == 2   # both deliveries acknowledged
```

### Security Across All Three

| Control | APIs | Webhooks | Queues |
| --- | --- | --- | --- |
| **Authentication** | OAuth 2.0, mTLS | Signature verification, mTLS (where supported) | Broker credentials, mTLS, IAM roles |
| **Authorization** | Scopes, object-level checks | Per-subscription secrets; endpoint allow-lists | Per-queue/topic ACLs |
| **Encryption in transit** | TLS | HTTPS only | TLS to broker |
| **Encryption at rest** | Database/storage | Stored raw events encrypted | Broker storage encryption, customer-managed keys where available |
| **Replay protection** | Idempotency keys, nonces | Timestamp tolerance, event ID dedupe | Message ID dedupe |
| **Input validation** | Schema and size limits | Schema validation before processing | Schema validation at consumer |
| **Abuse protection** | Rate limits, quotas | Rate limit endpoint, fast-fail invalid requests | Quotas, max message size, publisher authorization |
| **Data minimization** | Field-level filtering | Thin events for sensitive data | Avoid sensitive payloads; use claim-check pattern |
| **Audit** | Access logs with identity | Delivery and verification logs | Publish/consume audit, DLQ access controls |
| **Secret handling** | Vault and rotation | Secret rotation with overlap | Credential rotation, short-lived tokens |

**Claim-check pattern:** for large or sensitive payloads, store the payload in secure object storage and send only a reference (URL/ID with restricted access) through the webhook or queue.

### Governance Checklist

- Interaction-style decision guide published (when to use API, webhook, queue, batch).
- API standards defined: naming, versioning, pagination, error model, idempotency, security, rate limits.
- OpenAPI/AsyncAPI/JSON Schema contracts required, versioned, and stored in a central catalog.
- API gateway enforces authentication, throttling, schema validation, and observability.
- Deprecation and sunset policy documented and communicated with consumer tracking.
- Webhook receiver standards: signature verification, timestamp tolerance, deduplication, fast acknowledgment, asynchronous processing.
- Webhook sender standards (if applicable): subscription management, retries, delivery logs, replay, secret rotation.
- Reconciliation jobs defined for every webhook-fed data flow.
- Broker platform standards: HA, encryption, ACLs, retention, quotas, monitoring.
- Message envelope and header standards (message ID, correlation ID, schema version, partition key, trace context).
- Schema registry and compatibility rules established for events and messages.
- Idempotent consumer pattern mandated; exactly-once not assumed.
- DLQ and retry policies defined with alerting, ownership, and redrive procedure.
- Transactional outbox or CDC required where database changes must produce reliable events.
- Ownership register: every API, webhook, queue, and topic has a named owner, SLA, and runbook.
- Capacity planning and load testing performed for peak periods (month-end, promotions, MRP completion).
- Security reviews cover authentication, authorization, secrets, and data exposure.
- Cost monitoring for request, message, and data volumes with anomaly alerts.

### Common Pitfalls and Mitigations

| Pitfall | Mechanism | Consequence | Mitigation |
| --- | --- | --- | --- |
| No timeouts on outbound calls | API | Threads hang; cascading failures | Set connect/read timeouts; circuit breakers |
| Retrying non-idempotent `POST` without keys | API | Duplicate orders/postings | Idempotency keys; deduplication server-side |
| Unbounded list queries | API | ERP overload; timeouts | Mandatory pagination and limits; filters; gateway caps |
| Chatty per-record API calls | API | Rate limiting, slow processing | Bulk endpoints; batching; caching reference data |
| Breaking changes without versioning | API | Consumer outages | Additive evolution; explicit versions; deprecation policy |
| Ignoring 429 and `Retry-After` | API | Blocked clients; retry storms | Respect headers; exponential backoff with jitter |
| Direct database writes into ERP | API alternative | Bypassed validation; corruption; support issues | Use supported APIs/services |
| Long work inside webhook request | Webhook | Sender timeouts and duplicate retries | Ack fast; process asynchronously |
| Skipping signature verification | Webhook | Spoofed events, security breach | Verify HMAC/signature on raw body; timestamp checks |
| Assuming webhooks are ordered or exactly-once | Webhook | Wrong state, duplicates | Dedupe, version checks, or fetch current state |
| No reconciliation for missed webhooks | Webhook | Silent data drift | Scheduled delta reconciliation via API |
| Public endpoint without protection | Webhook | Abuse, DoS | Rate limits, WAF, unguessable paths, allow-lists |
| Non-idempotent consumers | Queue | Double postings on redelivery | Message ID dedupe; idempotency keys downstream |
| Ack before processing completes | Queue | Message loss on crash | Ack after durable commit |
| Visibility timeout shorter than processing time | Queue | Premature redelivery, duplicates | Set above P99 processing; heartbeat/extend leases |
| Infinite retry of poison messages | Queue | Blocked queues, resource waste | Max attempts; DLQ; error classification |
| Ignoring ordering requirements | Queue | Incorrect inventory or status | Partition keys by entity; sequence checks |
| Dual writes (DB then publish) | Queue/Webhook sender | Lost or phantom events | Transactional outbox or CDC |
| Huge messages | Queue/Webhook | Broker strain, latency | Claim-check pattern; size limits |
| Unmonitored DLQ | Queue | Silent business failures | Alerts, ownership, scheduled triage |
| Consumers scaled beyond ERP capacity | Queue | ERP overload, lock contention | Cap concurrency; throttle; batch |
| Schema drift without governance | All | Consumer breakage | Schema registry; contract tests; versioning |
| Time zone and date ambiguity | All | Wrong due dates | UTC timestamps; explicit business dates |
| Sensitive data in payloads/logs | All | Compliance breach | Minimization, masking, encryption, log controls |
| Treating queue as database | Queue | Unbounded retention, poor queries | Persist state in proper stores; limit retention |
| No correlation IDs | All | Hard troubleshooting | Propagate correlation/trace IDs end to end |

### Conclusion

APIs, webhooks, and message queues form a complementary toolkit for integrating MRP and ERP systems. **APIs** provide synchronous, contract-driven access for queries and commands, demanding careful attention to idempotency, pagination, concurrency control, security, versioning, and protection of the ERP core. **Webhooks** deliver near-real-time event notifications over HTTP from SaaS and partner systems, and are safe only when receivers verify signatures, respond quickly, deduplicate, tolerate disorder, and reconcile against the source. **Message queues** supply durable, decoupled, scalable asynchronous processing, with reliability that depends on idempotent consumers, explicit acknowledgment discipline, dead-letter handling, partition-based ordering, and transactional outbox patterns. In practice, robust architectures place webhooks at the edge, queues in the core, and APIs for synchronous questions and supported ERP writes, all governed by shared contracts, correlation IDs, monitoring, and clear ownership. Specific product features, delivery guarantees, limits, and pricing vary by vendor, version, and configuration, and should be validated through testing in the target environment.

### Related Topics

- Integration Patterns: Point to Point, Hub and Spoke, Service Bus, and Event Driven
- Integration Platform as a Service
- API Management and Gateway Design
- Event Streaming and Log-Based Messaging Platforms
- Transactional Outbox, Saga, and Distributed Consistency Patterns
- OAuth 2.0, OpenID Connect, and Mutual TLS for Integration Security
- Schema Registries, AsyncAPI, and Event Contract Governance
- Change Data Capture and Real-Time Replication
- Integration Monitoring, Observability, and Error Handling
- Cloud ERP Extension Points and Event Frameworks