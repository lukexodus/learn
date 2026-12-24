## Integration Patterns: Point to Point, Hub and Spoke, Service Bus, and Event Driven


Integration patterns are the **architectural blueprints for how systems exchange data and coordinate behavior**. In an MRP/ERP landscape, the ERP core rarely operates alone: it exchanges item masters with PLM, production orders with MES, inventory movements with WMS, purchase orders and ASNs with suppliers via EDI, sales orders with CRM and e-commerce, forecasts with APS/demand planning, and financial postings with banking and tax systems. The pattern chosen to connect these systems determines coupling, scalability, resilience, latency, governance overhead, and total cost of ownership.

This topic compares four foundational patterns (Point to Point, Hub and Spoke, Enterprise Service Bus, and Event Driven), explains their mechanics, trade-offs, and MRP/ERP applicability, and provides practical examples and selection guidance. Real architectures are almost always **hybrids**; the patterns are lenses, not mutually exclusive choices.

### Core Concepts

**Key Points**

- An **integration pattern** describes *topology* (how endpoints connect), *interaction style* (synchronous vs. asynchronous), and *responsibility placement* (where routing, transformation, and orchestration logic live).
- **Coupling** is the central design variable: the more endpoints know about each other (addresses, formats, availability, timing), the more brittle the landscape becomes.
- **Connection growth** distinguishes the patterns: point to point grows quadratically with the number of systems, while hub-based and bus-based topologies grow linearly.
- **Synchronous** integration (request/response) couples availability and latency; **asynchronous** integration (messaging, events) decouples them at the cost of complexity in ordering, duplication, and eventual consistency.
- No pattern is universally best; suitability depends on volume, latency needs, number of systems, change frequency, team capability, and governance maturity.
- Behavior and capabilities of specific products vary by vendor and version; the pattern descriptions here are technology-neutral.

### Terminology

| Term | Definition |
| --- | --- |
| **Endpoint** | A system, application, or service that sends or receives data |
| **Interface** | A defined data exchange between two or more endpoints (format, protocol, trigger, contract) |
| **Adapter/connector** | Component that translates between an endpoint's native protocol/format and the integration layer |
| **Canonical data model (CDM)** | Shared, system-neutral message format used to reduce the number of translations |
| **Message** | Discrete unit of data with headers (metadata) and payload |
| **Event** | Immutable fact that something happened (e.g., `InventoryAdjusted`), published without knowledge of consumers |
| **Command** | Instruction to perform an action (e.g., `CreateProductionOrder`), addressed to a specific handler |
| **Queue** | Point-to-point messaging channel; each message consumed by one receiver |
| **Topic** | Publish/subscribe channel; each message delivered to all subscribers |
| **Broker** | Middleware that stores and forwards messages between producers and consumers |
| **Orchestration** | Centralized control of a multi-step process by a coordinator |
| **Choreography** | Decentralized coordination where participants react to events without a central controller |
| **Idempotency** | Property that processing the same message multiple times produces the same result as once |
| **Eventual consistency** | State converges across systems over time rather than instantly |
| **Dead letter queue (DLQ)** | Holding queue for messages that cannot be processed successfully |
| **Middleware** | Software layer providing integration services between endpoints |

### The Integration Landscape in MRP/ERP

| Integration | Systems | Typical Data | Typical Style |
| --- | --- | --- | --- |
| Item/BOM synchronization | PLM/PDM ↔ ERP | Item masters, BOMs, engineering changes | Batch or event, master-data replication |
| Production execution | ERP ↔ MES/shop floor | Production orders, confirmations, goods issues | Near-real-time messaging |
| Warehouse operations | ERP ↔ WMS | Stock transfers, goods receipts, picks, inventory counts | Near-real-time messaging |
| Supplier collaboration | ERP ↔ Supplier (EDI/API/portal) | POs, ASNs, invoices, forecasts | EDI batch, API, event |
| Customer orders | CRM/e-commerce ↔ ERP | Sales orders, availability checks, order status | Synchronous API plus async updates |
| Planning | ERP ↔ APS/demand planning | Forecasts, planned orders, constraints | Batch and scheduled sync |
| Finance | ERP ↔ banking, tax, payment | Payments, statements, tax calculations | File/API with strict controls |
| Quality | ERP ↔ QMS/LIMS | Inspection lots, results, usage decisions | Messaging |
| IoT/machine data | Sensors/machines → MES/ERP | Counts, downtime, telemetry | Event streaming |
| Analytics | ERP → data warehouse/lake | Transactions, snapshots | Batch or change data capture |

### Pattern 1: Point to Point (P2P)

#### Description

Each pair of systems that needs to exchange data is connected **directly** through a dedicated interface. There is no intermediary layer; each interface embeds its own connectivity, transformation, error handling, and scheduling logic.

```mermaid
flowchart LR
    ERP[ERP] <--> MES[MES]
    ERP <--> WMS[WMS]
    ERP <--> PLM[PLM]
    ERP <--> CRM[CRM]
    MES <--> WMS
    PLM <--> MES
    CRM <--> WMS
```

#### Connection Growth

For $n$ systems where every pair is connected, the number of interfaces is:

$$C_{p2p} = \frac{n(n-1)}{2}$$

If each pair requires a bidirectional interface implemented as two directional flows, the count doubles:

$$C_{p2p,directed} = n(n-1)$$

For example, $n = 6$ yields $15$ undirected connections; $n = 12$ yields $66$. Each additional system may need to integrate with up to $n$ existing ones, so change effort compounds.

#### Characteristics

| Attribute | Point to Point |
| --- | --- |
| **Topology** | Mesh of direct links |
| **Coupling** | Tight: each endpoint knows the other's format, protocol, address, and availability |
| **Latency** | Lowest (no hop), especially for direct API/DB calls |
| **Initial cost/speed** | Fast and cheap for one or two interfaces |
| **Scalability (number of systems)** | Poor; interface count grows quadratically |
| **Scalability (throughput)** | Depends on the two endpoints; no shared infrastructure bottleneck |
| **Reuse** | Low; transformation logic duplicated per interface |
| **Governance/visibility** | Weak; interfaces scattered, hard to inventory and monitor |
| **Resilience** | Depends on both endpoints; failure handling implemented ad hoc |
| **Change impact** | High; changing one system's model can break many interfaces |
| **Typical technologies** | Direct DB links, file drops (SFTP), REST/SOAP calls, RFC/BAPI-style calls, custom scripts |

#### Variants

- **Direct database integration:** one system reads/writes another's database tables. Extremely tight coupling; bypasses business logic and validation; generally discouraged for ERP targets [Inference: many ERP vendors do not support or explicitly discourage direct writes to their tables, which can void support or corrupt data].
- **File-based transfer:** producer writes flat/XML/CSV files to a shared location; consumer picks them up on a schedule.
- **Direct API/RPC call:** synchronous call from one system to the other's published interface.
- **Point-to-point messaging:** a queue between exactly two systems (still direct in topology, but asynchronous).

#### Practical Example: ERP to MES Production Order Release (P2P REST)

```python
import requests

MES_URL = "https://mes.internal/api/v1/production-orders"

def release_order_to_mes(order):
    payload = {
        "orderNo": order["order_no"],
        "itemNo": order["item_no"],
        "qty": order["qty"],
        "uom": order["uom"],
        "startDate": order["start_date"],
        "operations": [
            {"seq": op["seq"], "workCenter": op["work_center"], "stdMinutes": op["std_minutes"]}
            for op in order["operations"]
        ],
    }
    resp = requests.post(MES_URL, json=payload, timeout=10)
    resp.raise_for_status()      # caller must handle retries, duplicates, MES downtime
    return resp.json()["mesOrderId"]
```

**Key Points**

- Simple and fast to build for a single flow, but the ERP now depends on MES availability and MES's schema; if the MES is down, the ERP release either fails or requires custom retry logic.
- The transformation from ERP fields to MES fields exists only in this interface; adding a second consumer (e.g., a scheduling tool) means duplicating the mapping.

#### When P2P Is Appropriate

- Very small landscapes (two or three systems) with stable requirements.
- Latency-critical, high-throughput links between two specific systems where an intermediary adds unacceptable overhead.
- Temporary/tactical interfaces (proofs of concept, short-lived migration bridges).
- Vendor-supplied, tightly coupled connectors between modules of the same product suite.

#### Risks and Mitigations

| Risk | Consequence | Mitigation |
| --- | --- | --- |
| "Spaghetti" architecture | Unmanageable dependency web | Maintain an interface inventory; set a threshold for moving to a hub/bus |
| Duplicated transformation logic | Inconsistent mappings and defects | Centralize mapping libraries or adopt a canonical model |
| Hidden dependencies | Unexpected breakage on upgrade | Contract testing; document each interface owner |
| Weak monitoring | Silent failures | Standard logging and alerting wrapper for every interface |
| Version lock-in | Upgrades delayed | Version interfaces; use adapters at each end |

### Pattern 2: Hub and Spoke

#### Description

A **central hub** mediates all communication. Each system (a "spoke") connects only to the hub through an adapter. The hub performs routing, transformation, and often protocol mediation. A spoke does not know about other spokes; it only knows the hub.

```mermaid
flowchart TD
    HUB((Integration Hub: routing, transformation, mediation))
    ERP[ERP] <--> HUB
    MES[MES] <--> HUB
    WMS[WMS] <--> HUB
    PLM[PLM] <--> HUB
    CRM[CRM] <--> HUB
    EDI[EDI / Supplier Gateway] <--> HUB
```

#### Connection Growth

Each of $n$ systems connects only to the hub:

$$C_{hub} = n$$

This reduces interface count from $O(n^2)$ to $O(n)$. However, translation complexity depends on the data model strategy.

Without a canonical model, the hub may still need a transformation for each source-target pair that exchanges data:

$$T_{pairwise} \le n(n-1)$$

With a canonical model, each system needs only one mapping to and from the canonical format:

$$T_{canonical} = 2n$$

(one inbound and one outbound mapping per system, at most). For $n = 12$, pairwise transformations could reach $132$ while the canonical approach needs at most $24$.

#### Characteristics

| Attribute | Hub and Spoke |
| --- | --- |
| **Topology** | Star; all traffic through a central hub |
| **Coupling** | Reduced; spokes depend on the hub, not each other |
| **Latency** | Extra hop; hub processing adds delay |
| **Scalability (number of systems)** | Good; linear connection growth |
| **Scalability (throughput)** | Hub can become a bottleneck if not scaled |
| **Reuse** | High for routing, transformation, and adapters |
| **Governance/visibility** | Strong; central monitoring, logging, and policy enforcement |
| **Resilience** | Hub is a **single point of failure** unless clustered/redundant |
| **Change impact** | Lower; changes localized to a spoke adapter and hub mapping |
| **Typical technologies** | Classic EAI brokers, integration servers, message brokers with routing rules |

#### Hub Responsibilities

1. **Routing:** determine destination(s) based on message type, content, or rules.
2. **Transformation:** convert formats between spoke and hub (or canonical) representations.
3. **Protocol mediation:** bridge REST, SOAP, JMS/AMQP, file, EDI, and proprietary protocols.
4. **Validation and enrichment:** verify structure, add reference data.
5. **Reliability:** guaranteed delivery, retries, DLQ handling.
6. **Monitoring and audit:** message tracking, correlation IDs, business-level dashboards.
7. **Security:** authentication, authorization, encryption, and rate limiting at a single control point.

#### Practical Example: Canonical Item Message Routed Through a Hub

Suppose PLM publishes an item release. The hub transforms it to a canonical form and routes it to ERP, MES, and WMS.

Canonical item message (JSON):

```json
{
  "header": {
    "messageId": "b7c1f2e0-5d3a-4c1e-9f7a-1e2d3c4b5a69",
    "messageType": "ItemMaster.Released",
    "sourceSystem": "PLM",
    "timestamp": "2025-04-02T09:15:30Z",
    "correlationId": "ECO-2025-0142"
  },
  "payload": {
    "itemNo": "AX-100-450",
    "description": "Hydraulic valve assembly",
    "baseUom": "EA",
    "itemType": "MANUFACTURED",
    "revision": "C",
    "effectiveFrom": "2025-04-15",
    "weight": { "value": 2.35, "uom": "KG" }
  }
}
```

Hub routing and transformation logic (Python sketch):

```python
ROUTES = {
    "ItemMaster.Released": ["ERP", "MES", "WMS"],
}

def to_erp(msg):
    p = msg["payload"]
    return {
        "MATNR": p["itemNo"],
        "MAKTX": p["description"],
        "MEINS": p["baseUom"],
        "MTART": "FERT" if p["itemType"] == "MANUFACTURED" else "ROH",
        "REVLV": p["revision"],
    }

def to_mes(msg):
    p = msg["payload"]
    return {"partNumber": p["itemNo"], "name": p["description"], "rev": p["revision"]}

def to_wms(msg):
    p = msg["payload"]
    return {"sku": p["itemNo"], "uom": p["baseUom"],
            "weightKg": p["weight"]["value"] if p["weight"]["uom"] == "KG" else None}

TRANSFORMERS = {"ERP": to_erp, "MES": to_mes, "WMS": to_wms}

def route(message, send):
    for target in ROUTES.get(message["header"]["messageType"], []):
        transformed = TRANSFORMERS[target](message)
        send(target, transformed, message["header"]["correlationId"])
```

**Key Points**

- Adding a new consumer (e.g., a quality system) requires only a new route and one transformer at the hub; PLM does not change.
- The hub owns the mapping logic, which centralizes maintenance but also concentrates risk; hub outages affect all flows.
- ERP field names in the example are illustrative; actual target structures depend on the ERP product.

#### When Hub and Spoke Is Appropriate

- Medium landscapes (roughly 5 to 20 systems) with growing interface counts.
- Organizations wanting centralized governance, monitoring, and transformation reuse.
- Environments needing protocol mediation between heterogeneous systems (legacy, EDI, modern APIs).
- Programs replacing a P2P mesh during ERP modernization.

#### Risks and Mitigations

| Risk | Consequence | Mitigation |
| --- | --- | --- |
| Hub as bottleneck | Throughput and latency limits | Horizontal scaling, clustering, load balancing, partitioning of flows |
| Single point of failure | Enterprise-wide outage | High availability, failover, disaster recovery, isolation of critical flows |
| "Smart hub" anti-pattern | Business logic accumulates in the hub; hub becomes a monolith | Keep the hub for routing/transformation; keep business rules in owning systems |
| Vendor lock-in | Costly migration | Use open standards; document mappings and contracts |
| Central team bottleneck | Slow onboarding of new interfaces | Self-service templates, federated development with governance guardrails |
| Canonical model rigidity | Slow evolution | Versioned canonical schema; extension points |

### Pattern 3: Enterprise Service Bus (ESB)

#### Description

An ESB is a **distributed, standards-based integration backbone**: a logical bus through which services and applications communicate, providing routing, transformation, protocol mediation, orchestration, security, and management as shared infrastructure. It evolved from hub and spoke, emphasizing **service orientation** (SOA), **loose coupling via service contracts**, and **distributed deployment** of bus components rather than a single central server.

```mermaid
flowchart TD
    subgraph Consumers
        C1[Web / E-commerce]
        C2[CRM]
        C3[Mobile / Field Apps]
    end

    subgraph ESB[Enterprise Service Bus]
        S1[Service Registry and Contracts]
        S2[Routing and Mediation]
        S3[Transformation and Canonical Model]
        S4[Orchestration / Process Engine]
        S5[Security and Policy Enforcement]
        S6[Monitoring and Management]
    end

    subgraph Providers
        P1[ERP Services: orders, inventory, costing]
        P2[MES Services]
        P3[WMS Services]
        P4[Supplier / EDI Gateway]
        P5[Legacy Systems via Adapters]
    end

    C1 --> ESB
    C2 --> ESB
    C3 --> ESB
    ESB --> P1
    ESB --> P2
    ESB --> P3
    ESB --> P4
    ESB --> P5
```

#### Characteristics

| Attribute | Enterprise Service Bus |
| --- | --- |
| **Topology** | Logical bus with distributed deployable components |
| **Coupling** | Loose; consumers depend on service contracts, not provider implementations |
| **Interaction styles** | Synchronous request/response, asynchronous messaging, publish/subscribe |
| **Latency** | Moderate; mediation and transformation add overhead |
| **Scalability** | Better than a single hub through clustering and distributed deployment, but central runtime still needs capacity planning |
| **Reuse** | High; shared services, policies, and canonical schemas |
| **Governance** | Strong: service registry, versioning, policy, SLAs |
| **Orchestration** | Often centralized (process engine, BPEL-style or equivalent) |
| **Resilience** | Improved with clustering, but the bus remains critical infrastructure |
| **Typical technologies** | Commercial and open-source ESB/integration suites, message brokers, API gateways, XML/JSON transformation engines |

#### Core ESB Capabilities

1. **Protocol and transport mediation:** HTTP/REST, SOAP, JMS/AMQP, FTP/SFTP, EDI (AS2, X12, EDIFACT), database, proprietary adapters.
2. **Message transformation:** XSLT/mapping engines, canonical model conversion.
3. **Content-based and header-based routing.**
4. **Service virtualization:** consumers call a stable endpoint while providers change behind it.
5. **Orchestration and choreography support:** compose multi-step processes.
6. **Security services:** authentication, authorization, token exchange, encryption, threat protection.
7. **Reliable messaging:** guaranteed delivery, retries, transactions, DLQ.
8. **Management and monitoring:** SLA tracking, tracing, auditing.
9. **Service registry/repository:** contracts, versions, dependencies.

#### ESB vs. Hub and Spoke

| Aspect | Hub and Spoke | ESB |
| --- | --- | --- |
| **Architecture** | Central hub server | Distributed bus, logical backbone |
| **Orientation** | Application integration (EAI) | Service-oriented (SOA) |
| **Deployment** | Typically centralized | Distributed, clustered, federated |
| **Contracts** | Adapter/mapping centric | Service contract centric (WSDL/OpenAPI, schemas) |
| **Interaction styles** | Primarily message-based | Request/response, messaging, pub/sub, orchestration |
| **Governance** | Moderate | Strong with registry and policy |
| **Typical risk** | Central bottleneck | "Smart pipe" complexity and central team dependency |

[Inference: the distinction between hub and spoke, ESB, and modern integration platforms is blurred in practice; vendors use overlapping terminology, and many "ESB" products can be deployed in hub-like fashion.]

#### Practical Example: ESB-Mediated Availability-to-Promise Service

A CRM/e-commerce front end needs stock availability from ERP and WMS. The ESB exposes one stable service and composes the backend calls.

Service contract (OpenAPI excerpt, YAML):

```yaml
openapi: 3.0.3
info:
  title: Availability Service
  version: 2.1.0
paths:
  /availability:
    get:
      summary: Retrieve available-to-promise quantity for an item and plant
      parameters:
        - name: itemNo
          in: query
          required: true
          schema: { type: string }
        - name: plant
          in: query
          required: true
          schema: { type: string }
        - name: requiredDate
          in: query
          schema: { type: string, format: date }
      responses:
        "200":
          description: Availability result
          content:
            application/json:
              schema:
                type: object
                properties:
                  itemNo: { type: string }
                  plant: { type: string }
                  atpQty: { type: number }
                  uom: { type: string }
                  earliestFullDate: { type: string, format: date }
        "404":
          description: Item or plant not found
        "503":
          description: Upstream unavailable
```

ESB orchestration logic (pseudocode):

```python
def get_availability(item_no, plant, required_date):
    # Parallel calls mediated by the bus
    erp = call_service("ERP.PlannedSupply", item_no=item_no, plant=plant, date=required_date)
    wms = call_service("WMS.OnHandStock", sku=item_no, site=plant)

    on_hand = wms["unrestrictedQty"]
    inbound = sum(l["qty"] for l in erp["openReceipts"] if l["date"] <= required_date)
    committed = erp["committedDemandQty"]

    atp = max(0, on_hand + inbound - committed)
    return {
        "itemNo": item_no,
        "plant": plant,
        "atpQty": atp,
        "uom": erp["uom"],
        "earliestFullDate": erp.get("earliestFullDate"),
    }
```

The available-to-promise calculation implemented in the composition can be expressed as:

$$ATP = \max\left(0,\; Q_{on\text{-}hand} + Q_{inbound} - Q_{committed}\right)$$

where $Q_{on\text{-}hand}$ is current unrestricted stock, $Q_{inbound}$ is scheduled receipts by the required date, and $Q_{committed}$ is allocated demand [Inference: production ATP logic in real ERP systems typically includes additional rules such as safety stock, planned orders, and allocation policies].

**Key Points**

- Consumers depend only on the `Availability Service` contract; ERP or WMS can be replaced or upgraded without changing the consumers as long as the contract is preserved.
- Placing significant business calculations inside the bus is an anti-pattern risk (see below); keep the bus focused on composition and mediation, and delegate business rules to owning systems where feasible.

#### When an ESB Is Appropriate

- Large, heterogeneous enterprises with many systems and a mix of legacy and modern platforms.
- Strong requirements for **service reuse**, contract governance, and centralized security policy.
- Need for protocol/format mediation, including EDI and legacy adapters.
- Organizations with established SOA governance and a dedicated integration competency center.

#### Risks and Mitigations

| Risk | Consequence | Mitigation |
| --- | --- | --- |
| "Smart pipe, dumb endpoints" | Business logic buried in the bus; hard to test and change | Keep logic in domain services; use the bus for mediation |
| Central team bottleneck | Delivery queue for every change | Federated model, reusable templates, clear SLAs |
| Monolithic deployment | Small change requires full redeploy and regression | Modular deployment; independent flow packaging |
| Over-engineering | High cost for simple integrations | Right-size; use lighter patterns for simple flows |
| Performance overhead | Latency from heavy XML transformation | Optimize mappings, caching, streaming, selective mediation |
| Vendor lock-in | Proprietary flows and tooling | Use standards; externalize mappings and contracts |
| Versioning complexity | Breaking changes ripple to consumers | Semantic versioning, deprecation policy, parallel versions |

### Pattern 4: Event-Driven Architecture (EDA)

#### Description

In an event-driven pattern, systems communicate by **publishing events** (facts about state changes) to a broker or event stream. Interested systems **subscribe** and react independently. Producers do not know who consumes their events, and consumers do not depend on producers' availability at the moment of publishing. Coordination emerges from event flows (**choreography**) or is managed by process managers (**orchestration**) where needed.

```mermaid
flowchart LR
    subgraph Producers
        ERP[ERP: SalesOrderCreated, GoodsReceived]
        MES[MES: OperationConfirmed, MachineDown]
        WMS[WMS: StockMoved, PickCompleted]
        IOT[IoT Sensors: Telemetry]
    end

    BROKER[(Event Broker / Streaming Platform: topics, partitions, retention)]

    subgraph Consumers
        PLAN[Planning / APS]
        INV[Inventory Service]
        COST[Costing]
        ANALYTICS[Analytics / Data Lake]
        NOTIFY[Alerts and Notifications]
        SUPP[Supplier Portal]
    end

    ERP --> BROKER
    MES --> BROKER
    WMS --> BROKER
    IOT --> BROKER
    BROKER --> PLAN
    BROKER --> INV
    BROKER --> COST
    BROKER --> ANALYTICS
    BROKER --> NOTIFY
    BROKER --> SUPP
```

#### Event vs. Command vs. Query

| Type | Meaning | Addressed To | Example |
| --- | --- | --- | --- |
| **Event** | Something happened (past tense, immutable) | Anyone interested | `GoodsReceiptPosted` |
| **Command** | Do something (imperative, may fail) | A specific handler | `PostGoodsReceipt` |
| **Query** | Retrieve current state | A specific provider | `GetStockLevel` |

#### Characteristics

| Attribute | Event-Driven |
| --- | --- |
| **Topology** | Producers → broker/stream → many consumers |
| **Coupling** | Very loose (temporal, spatial, and often schema-level via contracts) |
| **Interaction** | Asynchronous publish/subscribe or streaming |
| **Latency** | Near-real-time; depends on broker and consumer processing |
| **Scalability** | High; brokers partition load, consumers scale horizontally |
| **Extensibility** | Excellent; new consumers subscribe without changing producers |
| **Resilience** | Producers continue if consumers are down; durable logs allow replay |
| **Consistency** | Eventual consistency; requires design for out-of-order, duplicate, and delayed events |
| **Observability** | Harder; requires tracing across asynchronous flows |
| **Governance** | Requires event catalog, schema registry, ownership, and versioning |
| **Typical technologies** | Message brokers (AMQP-style), log-based streaming platforms, cloud event services, change data capture tools, webhooks |

#### Core EDA Building Blocks

1. **Event producers:** systems that emit events on state change (transactional outbox or change data capture to guarantee atomic emission).
2. **Event channels:** topics/streams with retention and partitioning.
3. **Event consumers:** independent services that react, update read models, or trigger workflows.
4. **Schema registry:** managed event contracts with compatibility rules.
5. **Event catalog:** discoverable list of events, owners, and semantics.
6. **Dead letter and retry handling:** for poison messages and transient failures.
7. **Replay capability:** reprocess historical events for recovery or new consumers.

#### Event Design

Well-formed events carry enough context to be useful without forcing consumers to call back excessively.

```json
{
  "eventId": "9d7f1a52-3c4e-4f8b-8a11-7b2d9c6e0f31",
  "eventType": "InventoryAdjusted",
  "eventVersion": "1.2",
  "occurredAt": "2025-04-02T10:22:41Z",
  "producer": "WMS",
  "correlationId": "CNT-2025-04-02-0087",
  "partitionKey": "PLANT-1000|AX-100-450",
  "data": {
    "itemNo": "AX-100-450",
    "plant": "1000",
    "storageLocation": "FG01",
    "lot": "L240315",
    "quantityDelta": -3,
    "uom": "EA",
    "reasonCode": "COUNT_DIFF",
    "resultingOnHand": 412
  }
}
```

**Event payload strategies:**

| Strategy | Description | Trade-off |
| --- | --- | --- |
| **Event notification** | Minimal payload (IDs), consumers fetch details | Small events; extra calls and coupling to provider availability |
| **Event-carried state transfer** | Payload contains needed state | Consumers autonomous; larger messages; data duplication |
| **Event sourcing** | State stored as an append-only event log | Full history and replay; higher complexity |
| **Change data capture (CDC)** | Database changes streamed as events | Low intrusion into legacy apps; events reflect table changes rather than business intent |

#### Practical Example: Idempotent Consumer with Deduplication and Ordering Guard

Consumers must tolerate duplicates and out-of-order delivery. This example maintains stock projection safely.

```python
import sqlite3

conn = sqlite3.connect("inventory_projection.db")
conn.executescript("""
CREATE TABLE IF NOT EXISTS processed_events (
    event_id TEXT PRIMARY KEY
);
CREATE TABLE IF NOT EXISTS stock_projection (
    plant TEXT,
    item_no TEXT,
    on_hand REAL,
    last_sequence INTEGER,
    PRIMARY KEY (plant, item_no)
);
""")

def handle_inventory_event(event, sequence):
    d = event["data"]
    with conn:  # single transaction
        # 1. Idempotency: skip if already processed
        try:
            conn.execute("INSERT INTO processed_events(event_id) VALUES (?)",
                         (event["eventId"],))
        except sqlite3.IntegrityError:
            return "DUPLICATE_SKIPPED"

        row = conn.execute(
            "SELECT on_hand, last_sequence FROM stock_projection WHERE plant=? AND item_no=?",
            (d["plant"], d["itemNo"])
        ).fetchone()

        if row is None:
            conn.execute("INSERT INTO stock_projection VALUES (?,?,?,?)",
                         (d["plant"], d["itemNo"], d["resultingOnHand"], sequence))
            return "CREATED"

        # 2. Ordering guard: ignore stale events
        if sequence <= row[1]:
            return "STALE_IGNORED"

        conn.execute(
            "UPDATE stock_projection SET on_hand=?, last_sequence=? WHERE plant=? AND item_no=?",
            (d["resultingOnHand"], sequence, d["plant"], d["itemNo"])
        )
        return "UPDATED"
```

**Output**

```text
handle_inventory_event(evt_A, 101) -> CREATED
handle_inventory_event(evt_A, 101) -> DUPLICATE_SKIPPED
handle_inventory_event(evt_C, 103) -> UPDATED
handle_inventory_event(evt_B, 102) -> STALE_IGNORED
```

**Key Points**

- Brokers commonly provide **at-least-once** delivery; exactly-once processing generally requires idempotent consumers or transactional coordination [Inference: delivery guarantees vary by platform and configuration].
- Ordering is typically guaranteed only **within a partition/key**; choose partition keys (e.g., plant + item) so that events affecting the same entity stay ordered.
- Using `resultingOnHand` (state transfer) with sequence guards makes projections resilient; using deltas requires strict ordering and exactly-once semantics.

#### Transactional Outbox Pattern

To avoid the **dual-write problem** (updating the database and publishing an event as two separate operations that can fail independently), write the event to an outbox table in the same transaction as the business change; a relay process publishes it.

```sql
BEGIN;
  UPDATE stock SET on_hand = on_hand - 3
   WHERE plant = '1000' AND item_no = 'AX-100-450';

  INSERT INTO outbox (event_id, event_type, partition_key, payload, created_at)
  VALUES (gen_random_uuid(), 'InventoryAdjusted', '1000|AX-100-450',
          '{"quantityDelta": -3, "reasonCode": "COUNT_DIFF"}', now());
COMMIT;
-- A relay (poller or CDC) reads unsent outbox rows and publishes them to the broker,
-- marking them sent after acknowledgment.
```

```mermaid
sequenceDiagram
    participant App as Producer Application
    participant DB as Database
    participant Relay as Outbox Relay / CDC
    participant Broker as Event Broker
    participant Cons as Consumer

    App->>DB: BEGIN; update business table; insert outbox row; COMMIT
    Relay->>DB: Read unpublished outbox rows
    Relay->>Broker: Publish event
    Broker-->>Relay: Ack
    Relay->>DB: Mark row published
    Broker->>Cons: Deliver event (at-least-once)
    Cons->>Cons: Deduplicate and process idempotently
```

#### Choreography vs. Orchestration in EDA

| Approach | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Choreography** | Each service reacts to events and emits new ones; no central controller | Decoupled, scalable, no single coordinator | Hard to see the end-to-end flow; risk of cyclic or emergent behavior |
| **Orchestration** | A coordinator (saga/process manager) directs steps via commands and events | Explicit flow, easier monitoring and compensation | Coordinator becomes a dependency; more coupling to the process |

Example choreographed flow for order fulfillment:

```mermaid
sequenceDiagram
    participant CRM as Order Channel
    participant ERP as ERP
    participant APS as Planning
    participant MES as MES
    participant WMS as WMS
    participant BR as Event Broker

    CRM->>BR: SalesOrderCreated
    BR->>ERP: SalesOrderCreated
    ERP->>BR: DemandRegistered
    BR->>APS: DemandRegistered
    APS->>BR: PlannedOrderCreated
    BR->>ERP: PlannedOrderCreated
    ERP->>BR: ProductionOrderReleased
    BR->>MES: ProductionOrderReleased
    MES->>BR: ProductionOrderCompleted
    BR->>WMS: ProductionOrderCompleted
    WMS->>BR: FinishedGoodsPutAway
    BR->>ERP: FinishedGoodsPutAway
    ERP->>BR: DeliveryReady
```

#### Saga Pattern for Distributed Consistency

Because ACID transactions rarely span systems, long-running business processes use **sagas**: a sequence of local transactions with **compensating actions** if a later step fails.

Example: `Reserve Materials → Release Production Order → Confirm Capacity`. If capacity confirmation fails, compensate by cancelling the production order release and releasing the material reservation.

```python
def run_production_release_saga(order_id, steps):
    """steps: list of (action, compensation) callables."""
    completed = []
    try:
        for action, compensation in steps:
            action(order_id)
            completed.append(compensation)
    except Exception as exc:
        for compensation in reversed(completed):
            try:
                compensation(order_id)      # compensations must be idempotent
            except Exception:
                log_for_manual_intervention(order_id)
        raise
```

**Key Points**

- Compensations are **business-level reversals**, not database rollbacks; they may not restore the exact prior state (e.g., a customer notification cannot be "unsent").
- Design compensations to be idempotent and monitor stuck sagas.

#### Delivery Semantics

| Semantic | Meaning | Implication |
| --- | --- | --- |
| **At-most-once** | Message delivered zero or one time | Possible loss; no duplicates |
| **At-least-once** | Delivered one or more times | No loss; duplicates possible; requires idempotent consumers |
| **Exactly-once (effective)** | Processed once in effect | Requires transactional support or idempotency and deduplication; behavior depends on platform |

#### When EDA Is Appropriate

- High-volume, real-time or near-real-time flows (shop-floor events, IoT telemetry, inventory movements).
- Many independent consumers of the same facts (planning, analytics, notifications, partner portals).
- Need for extensibility without touching producers.
- Systems needing resilience to consumer downtime and the ability to replay history.
- Modern, cloud-native, or microservice-oriented landscapes.

#### Risks and Mitigations

| Risk | Consequence | Mitigation |
| --- | --- | --- |
| Eventual consistency confusion | Users see stale or inconsistent data | Set consistency expectations; design read models; show status indicators |
| Duplicate and out-of-order events | Incorrect state | Idempotent consumers, sequence/version checks, partition keys |
| Event schema drift | Consumer breakage | Schema registry, compatibility rules, versioned events |
| Poison messages | Stuck partitions | Retry with backoff, DLQ, alerting |
| Hard debugging | Difficult end-to-end tracing | Correlation IDs, distributed tracing, event catalog, replay tooling |
| Event sprawl | Unmanaged, undocumented events | Ownership, cataloging, naming conventions |
| Hidden coupling via event semantics | Consumers depend on undocumented behaviors | Explicit contracts and documentation of semantics |
| Dual-write inconsistency | Lost or phantom events | Transactional outbox or CDC |
| Security and privacy of event data | Data leakage via broad subscriptions | Topic-level authorization, encryption, data minimization |

### Comparative Analysis

#### Summary Matrix

| Dimension | Point to Point | Hub and Spoke | Enterprise Service Bus | Event-Driven |
| --- | --- | --- | --- | --- |
| **Topology** | Mesh | Star | Distributed logical bus | Broker/stream with pub/sub |
| **Connections ($n$ systems)** | $O(n^2)$ | $O(n)$ | $O(n)$ | $O(n)$ |
| **Coupling** | Tight | Moderate | Loose (contract-based) | Very loose |
| **Primary style** | Sync or async | Mostly message-based | Sync, async, orchestration | Async pub/sub, streaming |
| **Latency** | Lowest | Low to moderate | Moderate | Low to moderate (near-real-time) |
| **Throughput scaling** | Endpoint-limited | Hub-limited | Cluster-limited | Highly scalable (partitioning) |
| **Extensibility** | Poor | Good | Good | Excellent |
| **Governance** | Weak | Strong (central) | Very strong (registry, policy) | Requires catalog and schema governance |
| **Central bottleneck/SPOF risk** | None (but many failure paths) | High | Medium to high | Broker must be HA; producers/consumers independent |
| **Complexity (initial)** | Low | Medium | High | Medium to high |
| **Complexity (at scale)** | Very high | Medium | Medium to high | Medium (operational) |
| **Consistency model** | Often immediate | Depends on flows | Often immediate or coordinated | Eventual |
| **Best fit** | Few systems, simple links | Mid-size, heterogeneous landscapes | Large enterprise SOA with governance | Real-time, high-volume, many consumers |
| **Typical anti-pattern** | Spaghetti mesh | Smart hub monolith | Smart pipe with embedded business logic | Undisciplined event sprawl |

#### Quantitative Comparison of Interface Growth

For $n$ systems where every pair must exchange data:

| Systems ($n$) | P2P Interfaces $\frac{n(n-1)}{2}$ | Hub/Bus/EDA Connections $n$ | Canonical Mappings (max $2n$) |
| --- | --- | --- | --- |
| 4 | 6 | 4 | 8 |
| 8 | 28 | 8 | 16 |
| 12 | 66 | 12 | 24 |
| 20 | 190 | 20 | 40 |

For P2P, total maintenance effort scales with interfaces:

$$E_{p2p} \approx C_{p2p} \times e_{interface}$$

whereas for hub-based approaches:

$$E_{hub} \approx n \times e_{adapter} + E_{platform}$$

where $e_{interface}$ and $e_{adapter}$ are average per-item effort and $E_{platform}$ is the cost to build and operate the shared platform. A crossover point exists where the platform investment pays off; its location depends on change frequency and organizational context [Inference: the crossover depends on effort estimates that vary widely between organizations].

### Cross-Cutting Concerns

#### Synchronous vs. Asynchronous Interaction

| Aspect | Synchronous (request/response) | Asynchronous (messaging/events) |
| --- | --- | --- |
| **Availability coupling** | Caller needs provider up | Producer independent of consumer availability |
| **Latency semantics** | Immediate response | Deferred; response via callback or event |
| **Error handling** | Immediate exception | Retries, DLQ, compensations |
| **Throughput** | Limited by provider response time | Buffered by broker |
| **Use in ERP** | Availability checks, price lookups, validations | Order updates, movements, master data propagation |

A combined availability estimate for a synchronous chain of $k$ dependent services (each with availability $A_i$) is:

$$A_{chain} = \prod_{i=1}^{k} A_i$$

For example, three services each at $0.99$ availability yield $0.99^3 \approx 0.970$ end-to-end, illustrating why deep synchronous chains reduce reliability, while asynchronous buffering can decouple consumer downtime from producer operation [Inference: assumes independent failures and ignores retries and caching].

#### Reliability Patterns

| Pattern | Purpose | Used In |
| --- | --- | --- |
| **Retry with exponential backoff** | Handle transient failures | All patterns |
| **Circuit breaker** | Stop calling a failing dependency to allow recovery | P2P, hub, ESB (sync calls) |
| **Dead letter queue** | Isolate unprocessable messages | Hub, ESB, EDA |
| **Idempotent receiver** | Safe reprocessing of duplicates | Hub, ESB, EDA |
| **Transactional outbox / inbox** | Atomic state change and message emission; deduplicated consumption | ESB, EDA |
| **Guaranteed delivery / persistence** | Prevent message loss | Hub, ESB, EDA |
| **Timeout and fallback** | Bound waiting time and degrade gracefully | All synchronous interactions |
| **Bulkhead isolation** | Prevent one failing flow from exhausting shared resources | Hub, ESB, EDA |

Exponential backoff with jitter (Python):

```python
import random
import time

def call_with_retry(fn, max_attempts=5, base_delay=0.5, max_delay=30):
    for attempt in range(1, max_attempts + 1):
        try:
            return fn()
        except TransientError:
            if attempt == max_attempts:
                raise
            delay = min(max_delay, base_delay * (2 ** (attempt - 1)))
            time.sleep(delay + random.uniform(0, delay * 0.1))   # jitter
```

#### Data Consistency and Master Data

| Approach | Description | Pattern Fit |
| --- | --- | --- |
| **Single source of truth (system of record)** | One system owns each entity; others receive copies | All; enforce via governance |
| **Master data replication** | Owner publishes changes; consumers update local copies | Hub, ESB, EDA |
| **Synchronous lookup** | Consumers query the owner on demand | P2P, ESB |
| **Cache with invalidation** | Local caching refreshed by events | EDA, ESB |
| **Two-phase commit / distributed transaction** | Atomic across systems | Rare; limited scalability and support |
| **Saga with compensation** | Business-level consistency across services | ESB orchestration, EDA |

#### Security

| Control | Description |
| --- | --- |
| **Authentication** | Mutual TLS, OAuth 2.0 / OpenID Connect tokens, API keys (least preferred) |
| **Authorization** | Role- and scope-based access to services, topics, and queues |
| **Encryption** | TLS in transit; encryption at rest for brokers, queues, and logs |
| **Message integrity** | Signatures/hashes for sensitive documents (e.g., financial, EDI) |
| **Data minimization** | Send only required fields; mask sensitive attributes |
| **Audit** | Log access and message flow for compliance |
| **Network segmentation** | Restrict broker and bus access to defined zones |
| **Secrets management** | Vault-based credential storage and rotation |

#### Observability

| Capability | Implementation |
| --- | --- |
| **Correlation IDs** | Propagate a business/trace ID across all hops |
| **Distributed tracing** | Trace spans across sync calls and async messages |
| **Metrics** | Throughput, latency, error rate, queue depth, consumer lag |
| **Business monitoring** | Track business documents through the flow (e.g., order to delivery) |
| **Alerting** | Thresholds on DLQ growth, lag, failure rates |
| **Replay/reprocessing tools** | Safe reprocessing of failed or historical messages |

Consumer lag in event streaming is a key health metric:

$$Lag = Offset_{latest} - Offset_{consumer}$$

Sustained growth in $Lag$ indicates consumers cannot keep pace with producers.

#### Versioning and Contract Management

| Practice | Description |
| --- | --- |
| **Semantic versioning** | Major (breaking), minor (backward-compatible), patch |
| **Backward/forward compatibility rules** | Add optional fields; avoid removing or repurposing fields |
| **Schema registry** | Central store with compatibility enforcement |
| **Consumer-driven contract tests** | Providers validated against consumer expectations |
| **Deprecation policy** | Announce, run parallel versions, sunset with dates |
| **Canonical model governance** | Change board with versioned releases |

### Pattern Selection Guidance

```mermaid
flowchart TD
    A[Integration Requirement] --> B{Number of systems and expected growth?}
    B -- 2 to 3, stable --> C[Point to Point acceptable]
    B -- Growing or heterogeneous --> D{Need central governance, protocol mediation, service contracts?}
    D -- Yes, large enterprise SOA --> E[ESB or integration platform]
    D -- Moderate, mostly message routing --> F[Hub and Spoke]
    B -- Many consumers or real-time volume --> G{Tolerate eventual consistency and async design?}
    G -- Yes --> H[Event-Driven]
    G -- No, need immediate consistency --> I[Synchronous API via ESB or gateway]
    C --> J[Review at threshold: add hub/bus when interfaces exceed capacity to govern]
    E --> K[Combine with events for real-time flows]
    F --> K
    H --> L[Combine with APIs for queries and commands]
    I --> L
```

#### Decision Criteria

| Criterion | Favors |
| --- | --- |
| Two or three systems, stable scope | Point to Point |
| Need centralized routing, monitoring, and protocol translation | Hub and Spoke or ESB |
| Requirement for reusable, versioned services with policy enforcement | ESB |
| Real-time reaction to state changes across many consumers | Event-Driven |
| High-volume telemetry or shop-floor data | Event-Driven |
| Strict transactional consistency across steps | Synchronous via ESB or a single system boundary |
| Legacy systems with limited connectivity (files, EDI) | Hub and Spoke or ESB with adapters |
| Team lacks event-streaming skills | Hub and Spoke or API-led approaches initially |
| Regulatory audit of every exchange | Hub, ESB (central audit) or EDA with durable logs |
| Rapid, temporary bridge during migration | Point to Point (time-boxed) |

#### MRP/ERP Interface Mapping Examples

| Interface | Recommended Pattern Tendency | Rationale |
| --- | --- | --- |
| PLM → ERP item/BOM release | Hub/ESB or event (with transformation) | Multiple consumers, transformation, governance |
| ERP → MES production orders | Messaging via hub/bus or event | Reliability, decoupling from MES downtime |
| MES → ERP confirmations | Event/messaging | Volume, near-real-time, resilience |
| ERP ↔ WMS stock movements | Event/messaging | High volume; ordering by item/location |
| E-commerce → ERP availability | Synchronous API via ESB/gateway | Immediate response required |
| ERP ↔ Supplier (EDI) | Hub/ESB with EDI adapters | Protocol mediation (AS2, X12, EDIFACT), audit |
| ERP → Data warehouse | CDC/events or batch | Analytical latency tolerance |
| IoT telemetry → MES/ERP | Event streaming | Volume and real-time |
| ERP ↔ Bank | Secure file/API via hub with strong controls | Compliance, audit, non-repudiation |
| Legacy ERP ↔ new ERP during migration | Time-boxed P2P or hub bridge | Coexistence and cutover support |

### Hybrid and Evolutionary Architectures

Most enterprises combine patterns.

| Hybrid | Description |
| --- | --- |
| **ESB plus events** | ESB for synchronous service mediation and legacy connectivity; broker for real-time event distribution |
| **Hub with event backbone** | Hub handles transformation and governance; events distribute state changes |
| **API-led connectivity** | Layered APIs (system, process, experience) exposed via gateway, backed by messaging for async work |
| **P2P at the edge, bus at the core** | Tightly coupled vendor-supported links inside a suite; enterprise flows via bus |
| **CDC to event stream** | Legacy databases publish changes as events without modifying applications |
| **Strangler pattern** | Gradually replace P2P interfaces with hub/event flows, decommissioning legacy links incrementally |

```mermaid
flowchart LR
    subgraph Edge[Systems]
        ERP[ERP]
        MES[MES]
        WMS[WMS]
        PLM[PLM]
        LEG[Legacy Systems]
        SUP[Suppliers via EDI]
    end

    GW[API Gateway: synchronous requests]
    ESB[Integration Layer: ESB/Hub: mediation, transformation, adapters]
    EV[(Event Broker: real-time distribution)]
    DWH[(Data Warehouse / Lake)]

    ERP --> ESB
    PLM --> ESB
    LEG --> ESB
    SUP --> ESB
    ESB --> EV
    MES --> EV
    WMS --> EV
    ERP --> EV
    EV --> DWH
    GW --> ESB
    CRM[CRM / E-commerce] --> GW
```

#### Migration Path: From P2P to Governed Integration

1. **Inventory** existing interfaces (source, target, protocol, format, volume, frequency, owner, criticality).
2. **Classify** by value and risk; identify high-change and high-failure interfaces.
3. **Define canonical models** for core entities (item, BOM, order, partner, inventory).
4. **Introduce the integration layer** (hub/bus/broker) alongside existing links.
5. **Migrate incrementally** using the strangler approach: redirect one interface at a time, run in parallel, reconcile, then retire the P2P link.
6. **Establish governance:** ownership, versioning, monitoring, standards.
7. **Add event-driven flows** for high-value real-time scenarios.
8. **Decommission** legacy interfaces and document the target architecture.

### Practical Example: Interface Inventory and Complexity Assessment (Python)

```python
import pandas as pd

interfaces = pd.DataFrame([
    # id, source, target, style, msgs_per_day, criticality, owner_defined, monitored
    ("I-01", "PLM", "ERP",  "file",  120,     "High",   True,  False),
    ("I-02", "ERP", "MES",  "rest",  8500,    "High",   True,  True),
    ("I-03", "MES", "ERP",  "rest",  42000,   "High",   False, False),
    ("I-04", "ERP", "WMS",  "db",    15000,   "High",   False, False),
    ("I-05", "CRM", "ERP",  "soap",  3200,    "Medium", True,  True),
    ("I-06", "ERP", "EDI",  "file",  900,     "High",   True,  False),
    ("I-07", "WMS", "MES",  "file",  600,     "Low",    False, False),
], columns=["id", "source", "target", "style", "msgs_per_day",
            "criticality", "owner_defined", "monitored"])

systems = set(interfaces.source) | set(interfaces.target)
n = len(systems)
max_p2p = n * (n - 1) / 2
actual = len(interfaces)

print(f"Systems: {n}")
print(f"Interfaces in place: {actual}")
print(f"Theoretical max undirected P2P links: {max_p2p:.0f}")

# Governance risk indicators
risky = interfaces[(~interfaces.owner_defined) | (~interfaces.monitored)]
print(f"\nInterfaces lacking owner or monitoring: {len(risky)} of {actual}")
print(risky[["id", "source", "target", "style", "criticality"]].to_string(index=False))

# Fragile technology styles
fragile = interfaces[interfaces["style"].isin(["db", "file"])]
print(f"\nDirect DB / file-based interfaces: {len(fragile)}")

# Candidates for event-driven: high volume
candidates = interfaces[interfaces.msgs_per_day > 10000]
print("\nHigh-volume candidates for event streaming:")
print(candidates[["id", "source", "target", "msgs_per_day"]].to_string(index=False))
```

**Output**

```text
Systems: 6
Interfaces in place: 7
Theoretical max undirected P2P links: 15

Interfaces lacking owner or monitoring: 5 of 7
  id source target style criticality
I-01    PLM    ERP  file        High
I-03    MES    ERP  rest        High
I-04    ERP    WMS    db        High
I-06    ERP    EDI  file        High
I-07    WMS    MES  file         Low

Direct DB / file-based interfaces: 4

High-volume candidates for event streaming:
  id source target  msgs_per_day
I-03    MES    ERP         42000
I-04    ERP    WMS         15000
```

**Key Points**

- An inventory like this quantifies **governance debt** and highlights where migration to a hub, bus, or event stream yields the most value.
- Thresholds (e.g., 10,000 messages/day) are illustrative; actual decision thresholds depend on infrastructure, latency needs, and cost [Inference].

### Testing Integration Patterns

| Test Type | Purpose | Pattern Emphasis |
| --- | --- | --- |
| **Contract tests** | Verify providers and consumers honor schemas | ESB, EDA, hub |
| **Unit tests for mappings** | Validate transformations field by field | Hub, ESB |
| **Integration tests** | End-to-end flow across systems in test environments | All |
| **Performance/load tests** | Verify throughput, latency, and scaling | Hub, ESB, EDA |
| **Resilience/chaos tests** | Simulate outages, slow consumers, duplicates | All, especially EDA |
| **Idempotency tests** | Replay same message and verify single effect | Hub, ESB, EDA |
| **Ordering tests** | Verify per-key ordering under concurrency | EDA |
| **Security tests** | Authentication, authorization, injection, data exposure | All |
| **Reconciliation tests** | Compare source and target after replication | All, especially master data flows |
| **Failover/disaster recovery tests** | Broker/hub failover and message durability | Hub, ESB, EDA |

Example idempotency test (pytest style):

```python
def test_duplicate_event_has_single_effect(consumer, event):
    consumer.handle(event)
    consumer.handle(event)      # simulated redelivery
    assert consumer.stock("1000", "AX-100-450") == event["data"]["resultingOnHand"]
    assert consumer.processed_count(event["eventId"]) == 1
```

### Common Pitfalls and Mitigations

| Pitfall | Pattern | Consequence | Mitigation |
| --- | --- | --- | --- |
| Uncontrolled interface proliferation | P2P | Unmaintainable mesh | Inventory, thresholds, planned migration to hub/bus |
| Direct writes into ERP tables | P2P | Data corruption, unsupported changes | Use supported APIs/BAPIs/services and validation logic |
| Hub becomes business logic repository | Hub, ESB | Fragile, hard-to-test monolith | Keep hub for mediation; place rules in domain systems |
| No high availability for hub/broker | Hub, ESB, EDA | Enterprise-wide outage | Clustering, redundancy, DR, capacity planning |
| Canonical model too generic or too rigid | Hub, ESB | Loss of meaning or slow change | Domain-scoped canonical models with versioning |
| Synchronous call chains | P2P, ESB | Cascading failures and latency | Timeouts, circuit breakers, async decoupling |
| Ignoring duplicates and ordering | EDA, messaging | Wrong stock, double postings | Idempotency keys, sequence checks, partition keys |
| No schema governance | EDA, ESB | Breaking changes | Schema registry, compatibility rules, contract tests |
| Assuming exactly-once delivery | EDA | Silent duplicates or losses | Design for at-least-once with idempotent handlers |
| Poor observability | EDA, ESB | Long incident resolution times | Correlation IDs, tracing, business monitoring |
| Treating events as remote procedure calls | EDA | Hidden coupling, chatty flows | Distinguish events, commands, queries; publish facts |
| Overusing events for queries needing immediate answers | EDA | Poor user experience | Use synchronous APIs for request/response needs |
| Big-bang replacement of interfaces | All | High risk cutover | Strangler approach with parallel runs and reconciliation |
| Undocumented interface ownership | All | Slow incident response, unclear accountability | Named owners, runbooks, SLAs |
| Security via network location only | All | Lateral movement risk | Zero-trust principles, mutual authentication, least privilege |
| Batch and real-time flows unsynchronized | Hybrid | Inconsistent snapshots | Define authoritative source and reconciliation windows |
| Large message payloads | Hub, ESB, EDA | Broker strain, latency | Claim-check pattern (store payload externally, send reference) |
| Ignoring master data ownership | All | Conflicting versions across systems | Assign system of record per entity; enforce via governance |

### Governance Checklist for Integration Architecture

- Interface inventory maintained with owner, protocol, format, volume, criticality, and SLA.
- Integration principles documented (e.g., no direct DB writes into ERP, prefer supported APIs, events for state changes, synchronous only where immediate response needed).
- Canonical models defined and versioned for core MRP/ERP entities.
- System of record identified for each master and transactional data type.
- Pattern selection criteria documented and applied through architecture review.
- Naming standards, versioning policy, and deprecation process defined.
- Schema registry and event/service catalog established.
- Security standards (authentication, authorization, encryption, secrets) enforced at integration layer.
- Monitoring, alerting, and correlation standards implemented for all interfaces.
- Resilience standards (retries, DLQ, idempotency, circuit breakers) defined and tested.
- Capacity planning and performance targets documented for hub/bus/broker.
- High availability and disaster recovery designed and tested for integration infrastructure.
- Testing strategy covers contract, load, resilience, and reconciliation tests.
- Operations runbooks and support model defined for the integration platform.
- Roadmap exists for retiring point-to-point links and legacy adapters.

### Conclusion

The four foundational integration patterns represent an evolution in managing coupling, scale, and governance. **Point to Point** offers speed and low latency for small, stable landscapes but degrades quickly as systems multiply. **Hub and Spoke** centralizes routing and transformation to tame interface growth, at the cost of a potential bottleneck and single point of failure. The **Enterprise Service Bus** extends this with service contracts, distributed deployment, policy enforcement, and orchestration for large SOA-oriented enterprises, with the risk of over-centralized, logic-heavy middleware. **Event-Driven** architecture provides the loosest coupling, high scalability, and real-time responsiveness through publish/subscribe and streaming, but demands rigorous handling of eventual consistency, duplicates, ordering, schema evolution, and observability.

In MRP and ERP environments, effective architectures blend these patterns: synchronous APIs for immediate queries such as availability checks, governed mediation for heterogeneous and legacy connectivity such as EDI, and event streams for high-volume, real-time flows such as shop-floor confirmations and inventory movements. Success depends less on the pattern label than on disciplined data ownership, versioned contracts, resilient design, comprehensive observability, and incremental evolution away from unmanaged point-to-point sprawl. Specific product capabilities, delivery guarantees, thresholds, and performance characteristics vary by vendor, version, and configuration, and should be validated through proof-of-concept and load testing in the target environment.

### Related Topics

- API-Led Connectivity and API Gateway Design
- Message Queuing and Broker Technologies (Queues, Topics, Partitions)
- Canonical Data Models and Schema Governance
- EDI, B2B Integration, and Supplier Collaboration Protocols
- Change Data Capture and Real-Time Data Replication
- Saga, Outbox, and Distributed Transaction Patterns
- Integration Monitoring, Observability, and Error Handling
- MES, WMS, and PLM Integration with ERP
- Cloud-Native Integration and iPaaS Platforms