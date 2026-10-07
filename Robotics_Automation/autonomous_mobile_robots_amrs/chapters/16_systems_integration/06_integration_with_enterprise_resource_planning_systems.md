## Integration with Enterprise Resource Planning Systems


### Overview

An **Enterprise Resource Planning (ERP)** system is the enterprise-wide system of record for business processes: finance, procurement, sales orders, production planning, inventory valuation, maintenance, and human resources. Common platforms include SAP S/4HANA, Oracle Fusion Cloud ERP / NetSuite, Microsoft Dynamics 365, and Infor. Product names, modules, and interfaces evolve, so verify current capabilities against vendor documentation.

Integrating an Autonomous Mobile Robot (AMR) deployment with an ERP connects physical material movement to business records. The AMR fleet and its fleet manager operate on a seconds-to-milliseconds horizon, while the ERP operates on a minutes-to-months horizon. A well-designed integration bridges these time scales without coupling robot operation to ERP availability.

Integration goals:

- **Business-to-physical traceability:** every material movement executed by robots is reflected in inventory, production, and cost records.
- **Demand-driven movement:** production orders, material requirements, and sales orders generate transport work.
- **Decoupling:** robots keep working when the ERP is slow, in maintenance, or offline.
- **Data integrity:** quantities, locations, and statuses stay consistent between systems.
- **Operational insight:** robot-derived data (utilization, cycle time, downtime) feeds cost, maintenance, and planning processes.

### Where ERP Fits in the Automation Stack

| Layer | System | Time Horizon | Relevance to AMRs |
| --- | --- | --- | --- |
| Enterprise | ERP | Days to months | Orders, materials, costing, asset records |
| Manufacturing / Operations | MES | Minutes to hours | Production order execution, line material calls |
| Warehouse | WMS / WES | Seconds to hours | Inventory locations, order release, task orchestration |
| Fleet | Fleet Manager | Sub-second to seconds | Task assignment, traffic, charging |
| Robot | AMR onboard stack | Milliseconds | Navigation, safety |

An ERP generally does not communicate directly with the fleet manager. Direct ERP-to-fleet coupling is unusual and generally discouraged because ERP transactions are heavier, slower, and subject to business validation that does not belong in a real-time control path. The recommended path is ERP to MES/WMS/WES to fleet manager. In smaller sites where no MES or WMS exists, a lightweight **integration middleware** or **adapter service** takes their place.

```mermaid
flowchart TD
    ERP[ERP: orders, materials, costing, assets] <--> MW[Integration Middleware / iPaaS / ESB]
    MW <--> MES[MES]
    MW <--> WMS[WMS / WES]
    MW <--> ADP[AMR Integration Adapter]
    MES --> ADP
    WMS --> ADP
    ADP <--> FM[AMR Fleet Manager]
    FM --> R1[AMR 1]
    FM --> R2[AMR 2]
    FM --> RN[AMR N]
    FM -- utilization, downtime, energy --> ADP
    ADP -- confirmations, KPIs --> MW
```

### Integration Use Cases

| Use Case | ERP Role | AMR Role | Data Flow |
| --- | --- | --- | --- |
| Production material supply | Production order and BOM define material needs | Deliver components to line-side locations | ERP/MES to fleet: transport request; fleet to ERP/MES: goods movement confirmation |
| Finished goods transfer | Receives production output posting | Move pallets from line to warehouse | Confirmation triggers goods receipt or stock transfer posting |
| Inbound put-away | Purchase order and goods receipt | Transport received goods to storage | Goods receipt in ERP/WMS; robot confirmation updates location |
| Outbound order fulfillment | Sales order and delivery | Move picked goods to shipping | Delivery release to task; shipment confirmation to ERP |
| Replenishment | Reorder point / min-max planning | Move stock to forward locations | Replenishment trigger to transport task |
| Inventory counting | Physical inventory document | Robots scan/count locations | Count results posted to ERP as inventory differences |
| Maintenance management | Asset records and work orders | Fleet exposes fault/hour data | Robot telemetry triggers or annotates maintenance orders |
| Asset and cost accounting | Asset register, cost centers | Robot usage and energy data | Utilization data supports cost allocation and depreciation |
| Quality and traceability | Batch/serial and quality records | Confirm batch/container identity at pick and drop | Batch-level movement history for recall and audit |

### Integration Architecture Patterns

#### Pattern Comparison

| Pattern | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Point-to-point API | Direct calls between ERP and adapter | Simple for one interface | Brittle at scale; tight coupling |
| Middleware / ESB / iPaaS | Central platform transforms, routes, monitors | Handles schema mismatch and multiple endpoints; central monitoring | Extra platform to operate and license |
| Event-driven (message broker) | ERP or MES publishes business events; adapters subscribe | Decoupled, scalable, buffered | Requires event contracts and broker operations |
| Batch / file exchange | Scheduled IDoc, CSV, or XML transfers | Works with legacy ERP; tolerant of low availability | High latency; weak real-time feedback |
| Database-level integration | Shared staging tables or views | Easy for legacy environments | Fragile, tight coupling, vendor support risk |
| API gateway + facade | Gateway exposes a stable façade to ERP | Security, throttling, versioning | Needs gateway governance |

#### Recommended Approach: Staged, Asynchronous Integration

A widely used approach places a **staging layer** between the ERP and the fleet-facing logic:

1. The ERP (or MES/WMS) emits a business document (e.g., a transfer order or production supply request).
2. Middleware validates and transforms it into a canonical **transport request**.
3. The adapter queues the request for the fleet manager, applying release rules and capacity limits.
4. The fleet executes and returns state events.
5. The adapter aggregates events into **business confirmations** (e.g., "goods moved from location X to Y") and posts them back through middleware.

The staging layer absorbs ERP downtime and lets robot operations continue on buffered work.

#### Common ERP Interface Mechanisms

| ERP Family | Typical Mechanisms (Verify per Version) |
| --- | --- |
| SAP | IDoc, BAPI/RFC, OData / REST services, SAP Business Technology Platform integration services, Extended Warehouse Management (EWM) interfaces |
| Oracle | REST APIs, SOAP web services, Oracle Integration Cloud, business events, file-based import (FBDI) |
| Microsoft Dynamics 365 | OData / Dataverse Web API, business events, Azure integration services (Service Bus, Logic Apps) |
| NetSuite | SuiteTalk (SOAP/REST), RESTlets |
| Infor | ION (Intelligent Open Network) messaging, APIs |

Interface names, versions, and licensing terms vary by product release and deployment model (cloud vs. on-premises). Confirm with vendor documentation.

### Canonical Data Model

A **canonical model** is a vendor-neutral internal representation that both sides map to. This isolates the AMR domain from ERP-specific schemas so that an ERP upgrade or replacement changes only the mapping.

#### Core Entities

| Entity | Key Attributes |
| --- | --- |
| TransportRequest | request id, source, destination, material/container, quantity, priority, due time, reference document |
| Material / Item | item number, description, unit of measure, dimensions, weight, batch/serial flag |
| Location | location id, type (rack, line-side, dock, buffer), mapped fleet waypoint |
| Container / Load | container id, type, contents, gross weight |
| Movement Confirmation | request id, actual quantity, source, destination, timestamps, robot id, status |
| Exception | code, severity, affected request, retryable flag, description |
| Asset / Robot | robot id, model, serial number, ERP asset number, cost center |
| Robot Utilization Record | robot id, period, operating time, charging time, downtime, distance, tasks completed |

#### Transport Request Example (Canonical JSON)

```json
{
  "request_id": "TR-2025-0198341",
  "idempotency_key": "PRD-4471102/comp-0030",
  "reference": { "system": "ERP", "doc_type": "PRODUCTION_ORDER", "doc_id": "4471102", "line": "0030" },
  "material": { "item": "MAT-100482", "uom": "PC", "quantity": 240, "batch": "B250114-07" },
  "source": { "location_id": "WH-RM-02-14" },
  "destination": { "location_id": "LINE3-SUPPLY-A" },
  "container": { "id": "PAL-009913", "type": "EURO_PALLET", "weight_kg": 410.0 },
  "priority": 6,
  "need_by": "2025-01-15T11:30:00Z"
}
```

#### Movement Confirmation Example

```json
{
  "request_id": "TR-2025-0198341",
  "status": "COMPLETED",
  "actual": { "quantity": 240, "batch": "B250114-07" },
  "source": { "location_id": "WH-RM-02-14" },
  "destination": { "location_id": "LINE3-SUPPLY-A" },
  "picked_at": "2025-01-15T10:58:41Z",
  "dropped_at": "2025-01-15T11:04:09Z",
  "robot_id": "amr-023",
  "verification": { "method": "BARCODE_SCAN", "container_id": "PAL-009913", "match": true }
}
```

### Data Mapping and Master Data Alignment

Integration defects most often come from master-data mismatches rather than transport failures.

#### Critical Mappings

- **Location mapping:** ERP storage locations, bins, and work centers must map to fleet-map waypoints or zones. Maintain the mapping as a versioned, testable artifact and review it after any layout change.
- **Unit of measure:** ERP quantity units (pieces, cases, kilograms) must be reconciled with the container-level quantities the robot handles.
- **Material and container dimensions:** robot payload and footprint constraints require accurate weight and size data on item or container master records.
- **Organizational structure:** plant, warehouse, and storage-location codes must be consistent across ERP, MES/WMS, and adapter.
- **Identifier formats:** leading zeros, length limits, and character sets differ across systems (for instance, numeric item codes padded with zeros in some ERP systems).
- **Asset records:** each robot should have an asset number, serial number, and cost center in the ERP to support depreciation, maintenance, and cost allocation.

#### Master Data Governance

| Practice | Purpose |
| --- | --- |
| Single owner per data element | Prevents conflicting edits |
| Change notification | Layout or item changes trigger updates to the mapping tables |
| Validation at intake | Reject requests referencing unknown items or locations with clear, non-retryable errors |
| Periodic consistency audits | Detect drift between ERP locations and fleet waypoints |

### Transaction Timing and Consistency

#### Time-Scale Mismatch

Robot task confirmations arrive in seconds, but ERP posting APIs can be slower and may batch or lock records. Design the adapter to **decouple confirmation capture from ERP posting**:

- Capture physical confirmation immediately in the adapter's durable store.
- Post to the ERP asynchronously, with retries.
- Track posting status separately from physical status so operators can see "moved but not yet posted."

#### Reliability Principles

Use **at-least-once delivery with idempotent processing**. A duplicate goods-movement posting corrupts inventory, so every posting carries an idempotency key derived from the request ID and line, and the adapter records which keys have been posted successfully.

The **outbox pattern** is a standard way to avoid lost or duplicated posts: the adapter writes the confirmation and an outbox entry in one local database transaction, and a separate publisher reads the outbox and delivers to the ERP, marking entries as sent after acknowledgment.

```mermaid
sequenceDiagram
    participant ERP
    participant MW as Middleware
    participant AD as Adapter
    participant FM as Fleet Manager
    ERP->>MW: Business document (transfer / supply request)
    MW->>AD: Canonical TransportRequest
    AD-->>MW: Ack (accepted, queued)
    AD->>FM: Create mission
    FM-->>AD: State events
    FM-->>AD: Completed (verified drop)
    AD->>AD: Store confirmation + outbox entry (one transaction)
    AD->>MW: Movement confirmation (idempotency key)
    MW->>ERP: Post goods movement
    ERP-->>MW: Posting result
    MW-->>AD: Result (posted / rejected)
    Note over AD,ERP: Rejected postings raise exceptions for operator review
```

#### Retry with Backoff

Retry delay for attempt $k$ follows exponential backoff with jitter:

$$d_k = \min(d_{max},\, d_0 \cdot 2^{k}) + \text{jitter}$$

Persistent failures move to a **dead-letter queue** with alerting rather than retrying indefinitely.

#### Handling ERP Rejections

An ERP may reject a posting for business reasons: insufficient stock at the source, a blocked material, closed posting period, or an inactive location. These are **non-retryable** without correction. The adapter classifies errors:

| Error Type | Example | Handling |
| --- | --- | --- |
| Transient technical | Timeout, HTTP 503 | Retry with backoff |
| Permanent technical | Malformed payload | Fix the mapping; move to dead-letter |
| Business validation | Negative stock, blocked item, closed period | Raise an exception task for operator or planner resolution |
| Authorization | Credential expired | Alert; retry after renewal |

### Inventory and Cost Integration

#### Inventory Accuracy Loop

Robots change where inventory physically is, so the ERP or WMS location record must be updated only after a **verified** move.

- Confirm pickup and drop by scan, sensor, or robot-reported load presence.
- Model in-transit stock explicitly (for example, a transit location or "robot as location"), so quantities are neither lost nor double-counted between pickup and drop.
- Post goods movements at the business-defined event (typically drop confirmation). Some processes post at pickup and again at drop through a transit stock. Follow the site's inventory process design.

#### Cost and Utilization Data

Robot data can support ERP cost accounting and maintenance planning.

| Metric | ERP Use |
| --- | --- |
| Operating hours | Depreciation by usage, maintenance intervals |
| Distance traveled | Wear-based maintenance planning |
| Energy consumption | Cost allocation to cost centers |
| Tasks completed | Activity-based costing |
| Downtime and fault events | Maintenance work order creation, availability reporting |

Availability and utilization used in reporting:

$$A = \frac{T_{operational}}{T_{total}} \qquad U = \frac{T_{productive}}{T_{operational}}$$

Cost per transport task, as a simple allocation model:

$$C_{task} = \frac{C_{depreciation} + C_{energy} + C_{maintenance} + C_{labor,oversight}}{N_{tasks}}$$

The cost inputs and allocation rules are a finance decision, and this formula is a simplified illustration.

#### Return on Investment Inputs

The ERP typically supplies the financial parameters for the business case. Simple payback:

$$T_{payback} = \frac{I_{capex}}{S_{annual} - C_{opex,annual}}$$

where $I_{capex}$ is the initial investment, $S_{annual}$ is annual savings (labor, error reduction, throughput gains), and $C_{opex,annual}$ is annual operating cost. Actual results vary with site conditions and adoption.

### Maintenance Integration (EAM / ERP Maintenance)

Fleet telemetry can trigger or enrich maintenance processes:

1. The fleet manager reports a fault or a usage threshold (e.g., a drive motor hour limit).
2. The adapter maps the robot ID to the ERP **equipment/asset record**.
3. Middleware creates a **maintenance notification or work order** with fault code, timestamps, and robot identifiers.
4. The completed work order flows back so the fleet manager can return the robot to service.

Guard against alert-driven order floods: deduplicate by robot and fault code within a time window, and require a persistence condition before creating an order.

### Batch vs. Real-Time Interfaces

| Aspect | Real-Time / Event-Driven | Batch |
| --- | --- | --- |
| Latency | Seconds | Minutes to hours |
| Best for | Transport requests, confirmations, exceptions | Utilization reports, cost postings, master data sync |
| ERP load | Continuous, small transactions | Bursty, larger loads |
| Failure recovery | Retry per message | Re-run batch with idempotent keys |
| Complexity | Higher | Lower |

A common split is **real-time for operational events** and **batch for analytical and financial data**.

### Security and Compliance

- **Authentication:** OAuth 2.0 client credentials or mutual TLS between middleware and ERP; service accounts with least privilege scoped to specific interfaces.
- **Authorization:** the integration user is permitted only the required transactions (for example, goods movement posting for defined plants), never broad administrator roles.
- **Network segmentation:** the robot and automation network is separated from the ERP and corporate network, with a controlled gateway or DMZ carrying only approved traffic.
- **Encryption:** TLS for all transport; encrypted storage for buffered business data.
- **Audit trail:** record every request, confirmation, and posting with user or system identity and timestamps.
- **Data minimization:** send only fields the ERP needs; avoid pushing raw sensor data or camera imagery into business systems.
- **Segregation of duties and financial controls:** postings that alter inventory value may be subject to audit and compliance rules such as SOX in some jurisdictions. Confirm requirements with the finance and compliance teams.
- **Safety separation:** business-system commands never bypass the robot's onboard safety functions. A compromised or misbehaving ERP interface must not be able to disable protective stops or safety-rated limits.

### Adapter Implementation Example

The sketch below shows an outbox-based confirmation publisher with idempotent posting and error classification. It is illustrative and omits authentication, connection pooling, and production observability.

```python
import json
import sqlite3
import time
import requests

DB = sqlite3.connect("adapter.db", isolation_level=None)
DB.executescript("""
CREATE TABLE IF NOT EXISTS confirmations (
  request_id TEXT PRIMARY KEY,
  payload TEXT NOT NULL,
  created_at REAL NOT NULL
);
CREATE TABLE IF NOT EXISTS outbox (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  request_id TEXT UNIQUE NOT NULL,
  status TEXT NOT NULL DEFAULT 'PENDING',   -- PENDING | SENT | DEAD
  attempts INTEGER NOT NULL DEFAULT 0,
  next_attempt_at REAL NOT NULL DEFAULT 0,
  last_error TEXT
);
""")

MIDDLEWARE_URL = "https://middleware.example.internal/goods-movements"
MAX_ATTEMPTS = 6
BASE_DELAY_S = 2.0


def record_confirmation(confirmation: dict) -> None:
    """Store the confirmation and its outbox entry in one local transaction."""
    rid = confirmation["request_id"]
    DB.execute("BEGIN")
    try:
        DB.execute(
            "INSERT OR IGNORE INTO confirmations VALUES (?, ?, ?)",
            (rid, json.dumps(confirmation), time.time()),
        )
        DB.execute("INSERT OR IGNORE INTO outbox (request_id) VALUES (?)", (rid,))
        DB.execute("COMMIT")
    except Exception:
        DB.execute("ROLLBACK")
        raise


def classify(resp: requests.Response) -> str:
    if resp.status_code < 300:
        return "OK"
    if resp.status_code in (408, 429, 500, 502, 503, 504):
        return "TRANSIENT"
    if resp.status_code in (401, 403):
        return "AUTH"
    return "PERMANENT"          # includes business validation rejections


def publish_pending() -> None:
    rows = DB.execute(
        "SELECT o.id, o.request_id, o.attempts, c.payload "
        "FROM outbox o JOIN confirmations c USING (request_id) "
        "WHERE o.status = 'PENDING' AND o.next_attempt_at <= ?",
        (time.time(),),
    ).fetchall()

    for oid, rid, attempts, payload in rows:
        try:
            resp = requests.post(
                MIDDLEWARE_URL,
                data=payload,
                headers={
                    "Content-Type": "application/json",
                    "Idempotency-Key": rid,      # ERP-side dedup
                },
                timeout=10,
            )
            kind = classify(resp)
            err = f"HTTP {resp.status_code}"
        except requests.RequestException as exc:
            kind, err = "TRANSIENT", str(exc)

        if kind == "OK":
            DB.execute("UPDATE outbox SET status='SENT' WHERE id=?", (oid,))
        elif kind in ("TRANSIENT", "AUTH") and attempts + 1 < MAX_ATTEMPTS:
            delay = min(300.0, BASE_DELAY_S * 2 ** attempts)
            DB.execute(
                "UPDATE outbox SET attempts=attempts+1, next_attempt_at=?, last_error=? WHERE id=?",
                (time.time() + delay, err, oid),
            )
        else:
            # Business/permanent errors or exhausted retries: dead-letter and alert.
            DB.execute(
                "UPDATE outbox SET status='DEAD', last_error=? WHERE id=?", (err, oid)
            )
            # raise_exception_task(rid, err)  # notify planner/operator


if __name__ == "__main__":
    while True:
        publish_pending()
        time.sleep(1.0)
```

Key design points:

- The confirmation and outbox row are written atomically, so a crash never loses a confirmation.
- The `Idempotency-Key` header lets the receiving side deduplicate; support depends on the middleware or ERP interface, and the adapter's own `SENT` tracking is a second layer.
- Errors are classified so business rejections reach humans rather than looping.
- A production system would use a durable server database and a message broker rather than SQLite polling.

### Testing and Commissioning

#### Test Stages

1. **Mapping validation:** verify every ERP location, item, and unit-of-measure combination resolves to a valid fleet waypoint and container type.
2. **Contract tests:** validate payloads against schemas in both directions.
3. **ERP sandbox / quality-system testing:** post test movements against a non-production ERP client or tenant; verify inventory, valuation, and document flow.
4. **Fault injection:** simulate ERP downtime, slow responses, duplicate deliveries, and rejections; confirm buffering, retries, and dead-letter handling.
5. **End-to-end scenario tests:** run realistic flows such as production supply, put-away, and replenishment with reconciliation of physical vs. system inventory.
6. **Reconciliation drills:** deliberately create mismatches (moved but not posted) and confirm detection and correction procedures.
7. **Cutover planning:** phased go-live by area or material group, with a documented rollback and manual fallback process.

#### Acceptance Indicators (Site-Specific Examples)

| Indicator | Example Target |
| --- | --- |
| Duplicate or lost postings | Zero in the test campaign |
| Confirmation-to-posting delay (normal operation) | Within an agreed bound, e.g., under 60 s at the 95th percentile |
| Inventory variance attributable to robot moves | Below the site's agreed tolerance |
| Recovery after ERP outage | Buffered postings clear without manual intervention |

Targets depend on the business process and must be agreed with stakeholders. Observed performance varies with ERP load, network conditions, and software versions.

### Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Inventory mismatch (moved but not posted) | Failed or delayed ERP posting | Outbox pattern, "posting status" visibility, reconciliation reports |
| Duplicate goods movement | Retried request without idempotency | Idempotency keys at adapter and ERP boundary |
| Task rejected due to unmapped location | Layout or master data change | Versioned mapping, validation at intake, change notifications |
| Robots idle awaiting ERP response | Synchronous coupling | Asynchronous staging; fleet runs on buffered work |
| ERP overload from chatty interface | Per-event synchronous posting | Batching where allowed, throttling, gateway rate limits |
| Posting rejected for closed period or blocked item | Business rule violations | Exception queue with clear ownership and resolution steps |
| Schema break after ERP upgrade | Interface version change | Canonical model isolation, contract tests in the upgrade process |
| Clock discrepancies across systems | Unsynchronized time | NTP everywhere; store source and ingest timestamps |
| Unauthorized posting | Over-privileged service account | Least privilege, credential rotation, audit review |

### Common Pitfalls

- Treating the ERP as a real-time controller and placing it in the robot control path.
- Posting inventory movements at task acceptance instead of verified completion.
- Neglecting reconciliation, which leads to silent drift.
- Hard-coding ERP field names into fleet logic rather than using a canonical model.
- Underestimating master data cleanup effort: dimensions, weights, and locations are frequently incomplete or wrong.
- Ignoring the need for a manual fallback when the integration is down.
- Skipping stakeholder alignment on what "completed" means to finance, logistics, and production.

### Diagram: ERP Integration Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" font-family="sans-serif" font-size="12">
<title>ERP integration layers (svg_diagram)</title>
<rect x="0" y="0" width="640" height="380" fill="#ffffff" stroke="#cccccc" />
<text x="320" y="24" text-anchor="middle" font-weight="bold">ERP Integration Layers (svg_diagram)</text>
<rect x="60" y="44" width="520" height="52" fill="#e8f1fa" stroke="#1f77b4" />
<text x="320" y="66" text-anchor="middle" font-weight="bold">ERP</text>
<text x="320" y="84" text-anchor="middle">Orders | Materials | Costing | Assets | Maintenance</text>
<rect x="60" y="112" width="520" height="52" fill="#f3e8fa" stroke="#9467bd" />
<text x="320" y="134" text-anchor="middle" font-weight="bold">Integration Middleware (API gateway / ESB / iPaaS / broker)</text>
<text x="320" y="152" text-anchor="middle">Transform | Route | Secure | Monitor</text>
<rect x="60" y="180" width="520" height="52" fill="#eaf6ea" stroke="#2ca02c" />
<text x="320" y="202" text-anchor="middle" font-weight="bold">MES / WMS / WES and AMR Adapter</text>
<text x="320" y="220" text-anchor="middle">Canonical model | Staging | Outbox | Reconciliation</text>
<rect x="60" y="248" width="520" height="52" fill="#fff4e5" stroke="#ff7f0e" />
<text x="320" y="270" text-anchor="middle" font-weight="bold">AMR Fleet Manager</text>
<text x="320" y="288" text-anchor="middle">Task assignment | Traffic | Charging</text>
<rect x="60" y="316" width="520" height="52" fill="#fdeaea" stroke="#d62728" />
<text x="320" y="338" text-anchor="middle" font-weight="bold">AMR Onboard Stack</text>
<text x="320" y="356" text-anchor="middle">Localization | Navigation | Safety (never delegated upward)</text>
<line x1="320" y1="96" x2="320" y2="112" stroke="#333333" />
<line x1="320" y1="164" x2="320" y2="180" stroke="#333333" />
<line x1="320" y1="232" x2="320" y2="248" stroke="#333333" />
<line x1="320" y1="300" x2="320" y2="316" stroke="#333333" />
</svg>

### Conclusion

Integrating AMRs with an ERP is primarily about connecting physical movement to business truth without coupling real-time robot operation to enterprise transaction systems. The proven approach uses a staged, asynchronous architecture: business documents flow down through middleware and MES/WMS layers into a canonical transport request, the fleet executes autonomously, and verified confirmations flow back as idempotent postings via an outbox. Success depends on disciplined master data (locations, units, dimensions, assets), clear definitions of completion and posting events, robust error classification with human-owned exception queues, reconciliation, and least-privilege security. Specific interfaces and behaviors differ across ERP products and versions, so validate designs against vendor documentation and prove them under fault-injection and production-like testing.

### Related Topics

- SAP EWM, S/4HANA, and IDoc/OData interface design for material movements
- Oracle and Microsoft Dynamics 365 integration services
- MES integration and line-side material supply (kanban, milk runs)
- Outbox, saga, and idempotent-consumer patterns
- Canonical data models and schema versioning (JSON Schema, Protobuf, OpenAPI)
- Middleware platforms: ESB, iPaaS, and event brokers
- Master data management for locations, items, and assets
- Enterprise asset management and predictive maintenance integration
- Inventory reconciliation and cycle counting automation
- OT/IT security architecture and network segmentation