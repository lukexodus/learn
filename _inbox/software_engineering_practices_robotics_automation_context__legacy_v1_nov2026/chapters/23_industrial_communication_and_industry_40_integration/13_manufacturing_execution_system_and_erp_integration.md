## Manufacturing Execution System and ERP Integration


### Overview

Enterprise Resource Planning (ERP) systems plan and account for the business: orders, bills of materials, inventory valuation, procurement, and finance. A Manufacturing Execution System (MES) executes and records production on the shop floor: dispatching work, tracking material and product genealogy, enforcing quality gates, and capturing performance data from machines and robots. Integrating the two closes the loop between *what the business plans* and *what the plant actually does*.

For robotics and automation, the integration is the path by which a planned production order becomes a robot program, a job on an AGV/AMR, or a cell dispatch. It is also the path by which cycle counts, scrap, torque curves, and fault codes return as financially meaningful confirmations and goods movements.

**Key Points**

- The ERP is the system of record for **plans, master data, and financial inventory**. The MES is the system of record for **execution events, genealogy, and real-time state**.
- ISA-95 (IEC 62264) defines the functional boundary (Level 4 vs Level 3), the object models, and the transaction vocabulary. B2MML is its XML implementation.
- Integration must tolerate failure: the plant has to keep producing when the ERP is offline, and no confirmation may be lost or posted twice.
- Prefer **message- or API-based integration with an explicit contract** over shared-database coupling.
- Master-data harmonization (material IDs, units of measure, work centers, calendars) is usually the hardest part, not the transport.
- Security follows the Purdue model and IEC 62443 zones and conduits, typically with a DMZ between IT (ERP) and OT (MES and below).

---

### Foundations: The ISA-95 Functional Hierarchy

ISA-95 (also published as IEC 62264) is the standard model for integrating enterprise and control systems. It partitions activities into levels.

| Level | Name | Typical systems | Time scale |
| --- | --- | --- | --- |
| 4 | Business planning and logistics | ERP, SCM, PLM | Days to months |
| 3 | Manufacturing operations management | MES, MOM, QMS, WMS (plant-level) | Shifts to hours |
| 2 | Supervisory control | SCADA, HMI, cell controllers | Seconds to minutes |
| 1 | Sensing and manipulating | PLCs, robot controllers, drives | Milliseconds to seconds |
| 0 | The physical process | Sensors, actuators, robot arms | Real time |

The integration discussed here sits on the **Level 3 to Level 4 boundary**. The Level 2/3 boundary, where robots and PLCs feed the MES, is the second half of the data path and is covered where it affects ERP data quality.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 450" width="720" height="450" font-family="Arial, sans-serif" font-size="13">
<title>ISA-95 Integration Layers (svg_diagram)</title>
<rect x="0" y="0" width="720" height="450" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">ISA-95 Integration Layers (svg_diagram)</text>
<rect x="40" y="45" width="640" height="60" rx="8" fill="#e8f0fe" stroke="#1a56db" />
<text x="360" y="68" text-anchor="middle" font-weight="bold" fill="#111827">Level 4: ERP (Business Planning and Logistics)</text>
<text x="360" y="89" text-anchor="middle" fill="#374151">Production orders, BOM, inventory, costing, procurement</text>
<line x1="250" y1="107" x2="250" y2="147" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="260" y="132" fill="#374151">orders, recipes, master data</text>
<line x1="480" y1="147" x2="480" y2="107" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="490" y="132" fill="#374151">confirmations, consumption</text>
<rect x="40" y="150" width="640" height="60" rx="8" fill="#e6f4ea" stroke="#188038" />
<text x="360" y="173" text-anchor="middle" font-weight="bold" fill="#111827">Level 3: MES (Manufacturing Operations Management)</text>
<text x="360" y="194" text-anchor="middle" fill="#374151">Dispatching, tracking, genealogy, quality, OEE</text>
<line x1="250" y1="212" x2="250" y2="252" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="260" y="237" fill="#374151">jobs, setpoints, programs</text>
<line x1="480" y1="252" x2="480" y2="212" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="490" y="237" fill="#374151">cycle events, faults, results</text>
<rect x="40" y="255" width="640" height="60" rx="8" fill="#fef7e0" stroke="#b06000" />
<text x="360" y="278" text-anchor="middle" font-weight="bold" fill="#111827">Level 2: SCADA / Cell Controller</text>
<text x="360" y="299" text-anchor="middle" fill="#374151">Supervision, HMI, protocol normalization (OPC UA, MQTT)</text>
<line x1="250" y1="317" x2="250" y2="357" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="260" y="342" fill="#374151">commands</text>
<line x1="480" y1="357" x2="480" y2="317" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="490" y="342" fill="#374151">signals, states</text>
<rect x="40" y="360" width="640" height="60" rx="8" fill="#fce8e6" stroke="#c5221f" />
<text x="360" y="383" text-anchor="middle" font-weight="bold" fill="#111827">Level 1 and 0: PLCs, Robot Controllers, Sensors</text>
<text x="360" y="404" text-anchor="middle" fill="#374151">Real-time control of robots, conveyors, grippers, AGVs</text>
</svg>

---

### Responsibilities: ERP vs MES

| Concern | ERP (Level 4) | MES (Level 3) |
| --- | --- | --- |
| Demand and planning | MRP/MPS, capacity rough-cut, planned orders | Detailed finite scheduling, sequencing, dispatching |
| Orders | Creates and releases production orders | Executes work orders, splits and merges, tracks operation status |
| Materials | Inventory valuation, procurement, goods receipt and issue accounting | Lot/serial tracking, line-side consumption, material verification |
| Quality | Quality notifications, vendor ratings | In-process inspections, SPC, hold/release, nonconformance capture |
| Equipment | Asset records, maintenance cost | Equipment state, OEE, downtime reasons, tooling and recipe validation |
| Labor | Payroll, cost centers | Operator certification checks, labor time capture per operation |
| Traceability | Batch-level genealogy (coarse) | Serial-level as-built genealogy (fine) |
| Time resolution | Daily or hourly | Seconds |
| Availability expectation | Business hours with planned downtime | 24x7 with local autonomy |

A useful rule of thumb: **if a decision needs sub-minute reaction to plant conditions, it belongs in MES (or below); if it needs financial or cross-plant context, it belongs in ERP.**

---

### Integration Data Domains and Flows

| Domain | Direction | Trigger | Typical frequency | Notes |
| --- | --- | --- | --- | --- |
| Material master | ERP to MES | Create/change | Event or nightly | Includes UoM, batch and serial management flags |
| Bill of materials and routing | ERP to MES | Release/change | Event | MES often needs an explicit revision/effectivity |
| Work center / equipment master | Both (ERP owns financial view, MES owns operational view) | Change | Rare | Mapping table required |
| Production order release | ERP to MES | Order release | Event | Primary dispatch trigger |
| Order change/cancel | ERP to MES | Planner action | Event | Needs defined behavior for in-progress work |
| Production confirmation (yield, scrap, time) | MES to ERP | Operation complete or batch of cycles | Event or periodic batching | Drives WIP and costing |
| Material consumption (goods issue) | MES to ERP | Backflush or actual scan | Event or periodic | Actual vs. BOM variance |
| Goods receipt (finished goods) | MES to ERP | Lot complete / pallet | Event | Increases stock |
| Inventory sync | Both | Reconciliation | Periodic | Detects drift |
| Quality results and holds | MES to ERP | Inspection complete | Event | May trigger blocked-stock status |
| Downtime / OEE summaries | MES to ERP (or BI) | End of shift | Periodic | Often routed to analytics rather than ERP |
| Maintenance requests | MES to ERP/CMMS | Fault threshold | Event | Link to equipment ID |

---

### ISA-95 Object Models, Transactions, and B2MML

**ISA-95 Part 2 object model families** (the data you exchange):

- **Material**: material definitions, classes, lots, sublots
- **Equipment**: equipment, equipment classes, capability tests
- **Personnel**: persons, personnel classes, qualifications
- **Physical asset**: physical assets and classes (tooling, grippers, fixtures)
- **Process segment**: reusable units of manufacturing work
- **Product definition**: how a product is made (segments, bill of resources)
- **Production schedule**: requested production (what the ERP sends)
- **Production performance**: reported production (what the MES returns)
- **Production capability**: what the plant can produce

**ISA-95 Part 5 (business-to-manufacturing transactions)** defines verbs for exchanging these objects: typically *Get*, *Process*, *Change*, *Cancel*, *Respond*, *Show*, and *Sync*. A schedule is sent with `Process`, answered with `Respond`, and later amended with `Change` or `Cancel`.

**B2MML** (Business To Manufacturing Markup Language) is an XML Schema implementation of these models, published by MESA International. Many ERP vendors provide B2MML or B2MML-like adapters. Element names and namespaces vary by schema version (for example 6.x vs 7.x), so validate against the XSD you adopt.

**Example**

A simplified production schedule sent from ERP to MES (structure illustrative; confirm element names against your B2MML version):

```xml
<ProcessProductionSchedule xmlns="http://www.mesa.org/xml/B2MML">
  <ApplicationArea>
    <Sender><LogicalID>ERP-PRD</LogicalID></Sender>
    <CreationDateTime>2026-10-04T01:00:00Z</CreationDateTime>
    <BODID>3f9c1c3e-2a51-4a0b-9d4c-6b1f1f0a7b11</BODID>
  </ApplicationArea>
  <DataArea>
    <Process><ActionCriteria><ActionExpression actionCode="Add"/></ActionCriteria></Process>
    <ProductionSchedule>
      <ID>SCHED-2026-W40</ID>
      <StartTime>2026-10-05T06:00:00Z</StartTime>
      <EndTime>2026-10-05T14:00:00Z</EndTime>
      <ProductionRequest>
        <ID>PO-1000451</ID>
        <Priority>3</Priority>
        <SegmentRequirement>
          <ProcessSegmentID>WELD-ROBOT-OP20</ProcessSegmentID>
          <EquipmentRequirement>
            <EquipmentID>LINE-A/CELL-03</EquipmentID>
          </EquipmentRequirement>
          <MaterialRequirement>
            <MaterialDefinitionID>BRACKET-A12</MaterialDefinitionID>
            <MaterialUse>Produced</MaterialUse>
            <Quantity>
              <QuantityString>500</QuantityString>
              <UnitOfMeasure>EA</UnitOfMeasure>
            </Quantity>
          </MaterialRequirement>
        </SegmentRequirement>
      </ProductionRequest>
    </ProductionSchedule>
  </DataArea>
</ProcessProductionSchedule>
```

Many modern integrations carry the same semantics as **JSON over REST or messaging** rather than XML. The ISA-95 *concepts* (schedule, performance, segment, material lot) remain useful as a canonical model even when the wire format is JSON.

---

### Integration Architecture Patterns

```mermaid
flowchart LR
    ERP["ERP: Orders, BOM, Inventory, Finance"] -->|"Production orders, master data"| INT{{"Integration Layer: API Gateway / Broker / iPaaS"}}
    INT -->|"Canonical work orders"| MES["MES: Dispatch, Tracking, Genealogy, Quality"]
    MES -->|"Jobs, recipes"| CELL["Cell Controller / SCADA"]
    CELL -->|"Commands"| ROBOT["Robots, PLCs, AGVs"]
    ROBOT -->|"Cycle events, faults"| CELL
    CELL -->|"Normalized events"| MES
    MES -->|"Confirmations, consumption, scrap"| INT
    INT -->|"Goods movements, confirmations"| ERP
```

| Pattern | Description | Strengths | Weaknesses | Fit |
| --- | --- | --- | --- | --- |
| Point-to-point | MES calls ERP APIs directly | Simple, low latency | Tight coupling, brittle when either side upgrades | Single plant, few interfaces |
| Database-level (shared tables / DB links) | Systems read or write each other's tables | Quick to build | Bypasses business logic, schema coupling, hard to audit | Generally an anti-pattern; legacy only |
| File-based (CSV/XML drop, flat files, IDoc files) | Batch exchange via shared folders or SFTP | Works with legacy ERP, easy to inspect | High latency, error handling is manual | Legacy environments |
| ESB / iPaaS / middleware | Central broker transforms and routes | Reuse, monitoring, transformation tooling | Extra component, licensing, potential bottleneck | Multi-system enterprises |
| API-led (REST/OData with gateway) | Versioned APIs with auth and throttling | Clear contracts, tooling, testability | Synchronous coupling unless buffered | Modern ERP/MES with APIs |
| Event-driven (Kafka, AMQP, MQTT) | Publish and subscribe with durable topics | Decoupling, replay, scalability | Eventual consistency, schema governance needed | Multi-plant, high event volume |
| Unified Namespace (UNS) | Central MQTT/broker namespace organized by ISA-95 hierarchy | Single source of live truth, easy new consumers | Needs naming governance, not a replacement for transactional ERP posting | Industry 4.0 greenfield |

**Recommended hybrid** [Inference: typical for medium-to-large plants; evaluate against your constraints]: use **event streaming or MQTT (e.g., a UNS with Sparkplug B)** for high-frequency plant telemetry, and a **transactional, idempotent API/message channel** for business documents (orders, confirmations, goods movements). Do not push raw machine telemetry into the ERP.

---

### Order Lifecycle: End-to-End Sequence

```mermaid
sequenceDiagram
    participant ERP
    participant INT as Integration Layer
    participant MES
    participant CELL as Robot Cell
    ERP->>INT: Release production order PO-1000451
    INT->>INT: Validate schema, map IDs and units
    INT->>MES: Process production schedule (canonical)
    MES-->>INT: Respond (accepted, WO-1000451)
    MES->>CELL: Dispatch job and download recipe
    CELL-->>MES: Cycle events (OK/NOK, serial, torque)
    MES->>MES: Aggregate counts, update genealogy, apply quality rules
    MES->>INT: Production confirmation with idempotency key
    INT->>ERP: Post confirmation and goods movements
    ERP-->>INT: Document numbers
    INT-->>MES: Sync status (posted)
```

Lifecycle states and their ownership:

1. **Planned** (ERP): order exists, not yet visible to the plant.
2. **Released** (ERP to MES): order transmitted; MES creates a work order.
3. **Scheduled/Dispatched** (MES): assigned to a cell, line, or robot.
4. **In progress** (MES): events accumulate.
5. **Completed** (MES): quantities final; confirmation sent.
6. **Technically complete / closed** (ERP): variances settled and costs finalized.

Define explicitly what happens on ERP-side **change or cancel** after step 3 (reject, pause, finish current lot, or compensate). Leaving this undefined is a common source of ghost inventory.

---

### Master Data Harmonization

Mapping tables are the backbone of a correct integration.

| Concept | ERP representation | MES representation | Mapping concern |
| --- | --- | --- | --- |
| Plant / site | Plant code (e.g., `1000`) | Site ID (e.g., `SITE-MNL-01`) | One-to-one table, maintained under change control |
| Work center | Work center code | Equipment hierarchy path (e.g., `LINE-A/CELL-03`) | Many-to-one or one-to-many possible |
| Material | Material number (often padded, case-sensitive) | Product/part ID | Normalize padding and case |
| Unit of measure | ERP UoM (`ST`, `PC`, `KG`) | MES UoM (`EA`, `kg`) | Conversion factor and rounding rule |
| Calendar | Factory calendar, shifts | Shift model, breaks | Time zone and daylight-saving handling |
| Revision | BOM and routing version, effectivity dates | Product definition revision | Pin work orders to a revision at release |
| Reason codes | Scrap/variance codes | Downtime and defect codes | Controlled vocabulary with crosswalk |

**Practical guidance**

- Store all timestamps in **UTC with ISO 8601** on the wire. Convert to local time only for display.
- Keep **external reference IDs** (ERP order number, ERP document number) on every MES record to enable reconciliation and audit.
- Version the canonical schema (for example `schemaVersion: "2.1"`) and support at least one prior version during rollouts.
- Treat mapping tables as data under governance, not constants hard-coded in integration services.

---

### Reliability Patterns

The integration must provide **at-least-once delivery with idempotent processing**, which in practice yields exactly-once *effects*. Behavior depends on the broker, ERP API, and configuration, so verify guarantees for your specific stack.

| Pattern | Purpose |
| --- | --- |
| **Idempotency key** | A deterministic key per business event (e.g., work order + operation + batch fingerprint) so the receiver can safely discard duplicates |
| **Transactional outbox** | Write the event to a local durable table in the same transaction as the state change, then relay asynchronously, so events cannot be lost between "state saved" and "message sent" |
| **Store-and-forward** | Buffer messages locally when the ERP/WAN is down; MES continues to run |
| **Retry with exponential backoff and jitter** | Avoid thundering-herd retries against a recovering ERP |
| **Dead-letter queue (DLQ)** | Park poison messages (validation failures, permanent 4xx) for human review instead of blocking the queue |
| **Compensation (saga)** | Issue reversing documents (e.g., a reversal goods movement) when a later step fails |
| **Correlation ID** | Carry one ID across ERP, integration layer, MES, and cell logs for tracing |
| **Ordering guarantees** | Partition by work order so events for the same order are processed in sequence |
| **Reconciliation job** | Periodic comparison of MES totals vs ERP confirmed totals to detect drift |

**Confirmation granularity trade-off**

| Granularity | Pros | Cons |
| --- | --- | --- |
| Per unit/cycle | Highest fidelity | High ERP load, may exceed ERP API capacity |
| Per batch or time window | Balanced load, still timely | Needs aggregation logic and crash-safe buffering |
| Per operation or order completion | Lowest load | Delayed WIP visibility, large single document |

---

### Implementation Example: Mapping and Confirmation Service

The example below shows two parts. First, mapping an ERP production order into a canonical MES work order. Second, an MES-side service that listens for robot cell cycle events over MQTT, aggregates them, and reliably posts confirmations to an ERP gateway using an outbox and idempotency keys.

**Example: ERP order to MES work order mapping (`erp_to_mes.py`)**

```python
from dataclasses import dataclass
from typing import Dict, List

# ERP UoM -> (canonical UoM, multiplier to canonical)
UOM_CANON: Dict[str, tuple] = {
    "ST": ("EA", 1.0),
    "PC": ("EA", 1.0),
    "EA": ("EA", 1.0),
    "KG": ("KG", 1.0),
    "G":  ("KG", 0.001),
    "LB": ("KG", 0.45359237),
}

PLANT_MAP = {"1000": "SITE-MNL-01"}
WORK_CENTER_MAP = {"WC-ROB-01": "LINE-A/CELL-03"}


@dataclass
class ErpProductionOrder:
    order_no: str
    material: str
    plant: str
    work_center: str
    quantity: float
    uom: str
    scheduled_start: str   # ISO 8601 UTC
    scheduled_finish: str  # ISO 8601 UTC
    components: List[Dict]  # [{"material": "...", "qty": 2.0, "uom": "EA"}]


def _canon_qty(value: float, uom: str) -> Dict:
    if uom not in UOM_CANON:
        raise ValueError(f"Unmapped unit of measure: {uom}")
    canon_uom, factor = UOM_CANON[uom]
    return {"value": round(value * factor, 6), "uom": canon_uom}


def to_mes_work_order(o: ErpProductionOrder, schema_version: str = "1.0") -> dict:
    if o.plant not in PLANT_MAP:
        raise ValueError(f"Unmapped plant: {o.plant}")
    if o.work_center not in WORK_CENTER_MAP:
        raise ValueError(f"Unmapped work center: {o.work_center}")

    return {
        "schemaVersion": schema_version,
        "workOrderId": f"WO-{o.order_no.lstrip('0')}",
        "externalRef": {"system": "ERP", "orderNo": o.order_no},
        "site": PLANT_MAP[o.plant],
        "location": WORK_CENTER_MAP[o.work_center],
        "product": o.material.strip().upper(),
        "plannedQuantity": _canon_qty(o.quantity, o.uom),
        "schedule": {"start": o.scheduled_start, "end": o.scheduled_finish},
        "materialRequirements": [
            {
                "product": c["material"].strip().upper(),
                "quantity": _canon_qty(c["qty"], c["uom"]),
            }
            for c in o.components
        ],
    }
```

**Example: MES confirmation service with outbox (`mes_confirm.py`)**

```python
import hashlib
import json
import random
import sqlite3
import threading
import time
import uuid
from datetime import datetime, timezone

import paho.mqtt.client as mqtt
import requests

ERP_GATEWAY = "https://integration.example.local/erp"
CONFIRM_ENDPOINT = "/v1/production-confirmations"
BATCH_SIZE = 3                      # small value for demonstration
MQTT_TOPIC = "plant/+/+/+/cycle"    # plant/<site>/<line>/<cell>/cycle

lock = threading.Lock()
db = sqlite3.connect("outbox.db", check_same_thread=False)
db.execute(
    """CREATE TABLE IF NOT EXISTS outbox (
        id               TEXT PRIMARY KEY,
        idempotency_key  TEXT UNIQUE NOT NULL,
        endpoint         TEXT NOT NULL,
        payload          TEXT NOT NULL,
        status           TEXT NOT NULL DEFAULT 'PENDING',
        attempts         INTEGER NOT NULL DEFAULT 0,
        next_attempt_at  REAL NOT NULL DEFAULT 0,
        last_error       TEXT
    )"""
)
db.commit()

buckets = {}  # (workOrder, operation) -> aggregate


def utc_now() -> str:
    return datetime.now(timezone.utc).isoformat()


def enqueue_confirmation(key, agg):
    work_order, operation = key
    fingerprint = hashlib.sha256(
        "|".join(sorted(agg["serials"])).encode()
    ).hexdigest()[:16]
    idem_key = f"{work_order}:{operation}:{fingerprint}"
    body = {
        "workOrderId": work_order,
        "operation": operation,
        "goodQuantity": agg["good"],
        "scrapQuantity": agg["scrap"],
        "machineTimeSeconds": round(agg["machine_s"], 3),
        "reportedAt": utc_now(),
        "idempotencyKey": idem_key,
    }
    with lock:
        db.execute(
            "INSERT OR IGNORE INTO outbox (id, idempotency_key, endpoint, payload) "
            "VALUES (?, ?, ?, ?)",
            (str(uuid.uuid4()), idem_key, CONFIRM_ENDPOINT, json.dumps(body)),
        )
        db.commit()
    print(f"[ENQUEUE] {idem_key} good={agg['good']} scrap={agg['scrap']}")


def on_cycle(evt: dict):
    key = (evt["workOrder"], evt["operation"])
    agg = buckets.setdefault(
        key, {"good": 0, "scrap": 0, "machine_s": 0.0, "serials": []}
    )
    agg["good" if evt["result"] == "OK" else "scrap"] += 1
    agg["machine_s"] += float(evt["cycleTimeS"])
    agg["serials"].append(str(evt["serial"]))
    if len(agg["serials"]) >= BATCH_SIZE:
        enqueue_confirmation(key, buckets.pop(key))


def on_connect(client, userdata, flags, reason_code, properties=None):
    client.subscribe(MQTT_TOPIC, qos=1)
    print(f"[MQTT] connected ({reason_code}), subscribed to {MQTT_TOPIC}")


def on_message(client, userdata, msg):
    try:
        on_cycle(json.loads(msg.payload))
    except (ValueError, KeyError) as exc:
        print(f"[WARN] discarded malformed event on {msg.topic}: {exc}")


def dispatch_once(session: requests.Session):
    with lock:
        rows = db.execute(
            "SELECT id, idempotency_key, endpoint, payload, attempts FROM outbox "
            "WHERE status = 'PENDING' AND next_attempt_at <= ? "
            "ORDER BY rowid LIMIT 20",
            (time.time(),),
        ).fetchall()

    for row_id, idem_key, endpoint, payload, attempts in rows:
        status, error, delay = None, None, 0.0
        try:
            resp = session.post(
                ERP_GATEWAY + endpoint,
                data=payload,
                headers={
                    "Content-Type": "application/json",
                    "Idempotency-Key": idem_key,
                },
                timeout=10,
            )
            if resp.status_code in (200, 201, 202, 409):
                status = "SENT"          # 409 = duplicate already processed
            elif 400 <= resp.status_code < 500:
                status, error = "DEAD", f"HTTP {resp.status_code}: {resp.text[:200]}"
            else:
                error = f"HTTP {resp.status_code}"
        except requests.RequestException as exc:
            error = str(exc)

        with lock:
            if status:
                db.execute(
                    "UPDATE outbox SET status=?, last_error=? WHERE id=?",
                    (status, error, row_id),
                )
            else:
                delay = min(300, 2 ** (attempts + 1)) + random.uniform(0, 1)
                db.execute(
                    "UPDATE outbox SET attempts=attempts+1, next_attempt_at=?, "
                    "last_error=? WHERE id=?",
                    (time.time() + delay, error, row_id),
                )
            db.commit()
        print(f"[DISPATCH] {idem_key} -> {status or 'RETRY'} {error or ''}")


if __name__ == "__main__":
    client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="mes-confirm-svc")
    client.on_connect = on_connect
    client.on_message = on_message
    client.connect("localhost", 1883, keepalive=30)
    client.loop_start()

    http = requests.Session()
    while True:
        dispatch_once(http)
        time.sleep(1.0)
```

**Output**

Illustrative console output for three cycle events on one work order (the third part number scrapped), followed by an ERP outage and recovery. Actual output depends on your broker, network, and ERP gateway.

```text
[MQTT] connected (Success), subscribed to plant/+/+/+/cycle
[ENQUEUE] WO-1000451:OP20:7be3a1c9d04f5a62 good=2 scrap=1
[DISPATCH] WO-1000451:OP20:7be3a1c9d04f5a62 -> RETRY HTTPSConnectionPool(...): Max retries exceeded
[DISPATCH] WO-1000451:OP20:7be3a1c9d04f5a62 -> RETRY HTTPSConnectionPool(...): Max retries exceeded
[DISPATCH] WO-1000451:OP20:7be3a1c9d04f5a62 -> SENT
```

**Design caveats for this example**

- Aggregates in `buckets` are held in memory. A crash before a batch flushes loses un-flushed counts. In production, persist raw cycle events (or the buckets) to the same durable store, or consume from a durable log with committed offsets.
- The idempotency key is derived from the serial numbers in the batch, so a replay of the same batch yields the same key. Whether the ERP gateway honors `Idempotency-Key` is implementation-specific; verify it, or implement duplicate detection in the integration layer.
- `409` is treated as success only if your gateway defines it as "already processed." Confirm this contract.

---

### ERP-Specific Interface Notes

Interface mechanisms differ by vendor and release. Treat the following as starting points and verify against current vendor documentation. [Inference: product names and recommended interfaces change across releases.]

| ERP | Commonly used interfaces for MES integration | Notes |
| --- | --- | --- |
| SAP (ECC / S/4HANA) | IDoc, BAPI/RFC (e.g., production order confirmation and goods movement BAPIs), OData/REST APIs, SAP-provided manufacturing integration and MES products | Goods movement types such as 101 (receipt for order), 261 (issue to order), and 531 (by-product receipt) are common; confirm in your configuration |
| Oracle Fusion / E-Business Suite | REST APIs, SOAP services, interface tables, integration cloud tooling | Interface-table patterns are batch-oriented |
| Microsoft Dynamics 365 | OData/REST (Dataverse and finance and operations APIs), Azure Service Bus / Logic Apps | Throttling limits apply; plan batching |
| Odoo | JSON-RPC / XML-RPC, REST modules | Often paired with lightweight MES modules |
| Infor, Epicor, IFS | REST/SOAP APIs, ION/other middleware | Vendor middleware often mediates |

**Backflushing vs. actual consumption**

- **Backflush**: ERP computes component consumption from the BOM and confirmed quantity. It is simple and low-volume, but variance is hidden.
- **Actual consumption**: MES reports real lot-level consumption. It is more accurate and gives genealogy and variance data, but requires reliable scanning/robot feeding data.

Planned component consumption with scrap allowance:

$$Q_{plan} = Q_{BOM} \times \frac{Q_{order}}{Q_{base}} \times (1 + s)$$

where $Q_{BOM}$ is component quantity per base quantity, $Q_{order}$ is order quantity, $Q_{base}$ is the BOM base quantity, and $s$ is the component scrap fraction. Material usage variance is then:

$$\Delta Q = Q_{actual} - Q_{plan}$$



---

### Robotics and Automation Specifics

Robot cells and mobile robots shape the integration in several ways:

- **Recipe/program management**: The MES selects the robot program, weld schedule, or tool offsets from the product definition and downloads or selects them on the cell controller before a job starts. The MES validates program version and checksum so only approved versions run.
- **Cycle event normalization**: Robot controllers expose data via vendor protocols, OPC UA, or MQTT. A cell-level gateway should normalize events into a vendor-neutral schema (work order, operation, serial, result, cycle time, key process parameters) before they reach the MES.
- **Traceability data**: For each serial or lot, store process data (torque, weld current, vision result, gripper force) linked to the as-built genealogy. Only the *summary* and *quality disposition* typically flow upward to the ERP; the raw data stays in the MES or historian.
- **AGV/AMR logistics**: The MES (or a WMS/fleet manager it controls) issues transport missions when line-side stock falls below a threshold or when an order releases. Completed missions become material movements that must be reconciled with ERP inventory transfers (storage location to line-side).
- **Fault and downtime semantics**: Robot fault codes should be mapped to a controlled downtime-reason taxonomy so MES availability metrics and ERP maintenance notifications use consistent categories.
- **Safety separation**: Integration traffic must never be in the path of safety functions. Safety-rated control remains in dedicated safety controllers, independent of MES or ERP availability.

---

### Performance Metrics Flowing to the Business

Overall Equipment Effectiveness (OEE) is computed in the MES from execution events:

$$OEE = A \times P \times Q$$

with:

$$A = \frac{T_{run}}{T_{planned}}, \quad P = \frac{N_{total} \times t_{ideal}}{T_{run}}, \quad Q = \frac{N_{good}}{N_{total}}$$

where $T_{planned}$ is planned production time, $T_{run}$ is actual run time, $N_{total}$ is total cycles produced, $t_{ideal}$ is the ideal cycle time, and $N_{good}$ is the number of good units.

First-pass yield for an operation is:

$$FPY = \frac{N_{good,first}}{N_{started}}$$

Typically the ERP receives **good quantity, scrap quantity with reason code, and labor/machine time** (for costing), while OEE and detailed quality analytics go to a data platform or BI layer. Pushing every KPI into the ERP is generally unnecessary [Inference: depends on your costing model].

---

### Security and Compliance

- **Network segmentation**: Follow the Purdue model and IEC 62443 zone/conduit concepts. Place the integration layer in an industrial DMZ so that the ERP (enterprise zone) never opens direct connections into control networks. Prefer outbound-initiated connections from the plant side.
- **Authentication and authorization**: Use service accounts with least privilege and scoped tokens (e.g., OAuth 2.0 client credentials) or mutual TLS. Separate read and write roles; the MES integration identity should be able to post confirmations but not alter master data.
- **Transport security**: TLS for all channels, including MQTT and AMQP. Rotate certificates and secrets using a secrets manager.
- **Input validation**: Validate every inbound message against a schema (XSD or JSON Schema) before it touches the MES. Reject unknown units, plants, and materials explicitly.
- **Audit trail**: Log who or what created, changed, and posted each record, with correlation IDs. In regulated industries (for example pharmaceuticals or medical devices), electronic records and signatures may need to satisfy requirements such as FDA 21 CFR Part 11 or EU GMP Annex 11; confirm applicability with your quality organization.
- **Data minimization**: Do not forward personal operator data to the ERP beyond what labor accounting requires.

---

### Testing and Observability

**Testing strategies**

| Level | Technique |
| --- | --- |
| Schema | Validate sample payloads against XSD/JSON Schema in CI |
| Contract | Consumer-driven contract tests between integration layer, ERP adapter, and MES |
| Component | Mock ERP gateway returning 200, 409, 4xx, 5xx, and timeouts |
| End-to-end | Release a test order, simulate robot events (replay or digital twin), assert ERP document creation |
| Failure injection | Drop the WAN, restart services mid-batch, duplicate messages, reorder events |
| Reconciliation | Automated comparison of MES totals vs ERP confirmed quantities |

**Reconciliation query example**

```sql
SELECT m.work_order,
       m.mes_good_qty,
       e.erp_confirmed_qty,
       (m.mes_good_qty - e.erp_confirmed_qty) AS delta
FROM   mes_production_summary m
JOIN   erp_confirmation_snapshot e
       ON e.order_no = m.erp_order_no
WHERE  m.mes_good_qty <> e.erp_confirmed_qty;
```

**Observability signals**

- Outbox depth and age of the oldest pending message
- DLQ size and rate of growth
- End-to-end latency from cycle event to ERP posting (set targets per business need; [Inference: seconds to minutes is common for confirmations, but this varies])
- Broker consumer lag per partition
- Error rates by interface and HTTP status
- Reconciliation delta count per shift
- Distributed traces keyed by correlation ID

---

### Deployment and Resilience

- **Local autonomy**: The MES and cell-level services run on-premises (or at the edge) and must keep dispatching and recording when the ERP or WAN is unavailable. Outbox and store-and-forward buffers should be sized for the longest tolerated outage.
- **High availability**: Run integration services as redundant instances. Use competing consumers with partitioning by work order to preserve ordering while scaling.
- **Containers and orchestration**: Edge Kubernetes or container runtimes are common, with persistent volumes for outbox storage. Behavior varies by platform; test failover and recovery.
- **Time synchronization**: Use NTP or PTP so event timestamps from robots, MES, and ERP can be correlated.
- **Change management**: Version APIs and schemas, deploy integration changes during planned windows, and keep a rollback path. ERP upgrades can alter BAPI/API behavior, so rerun contract tests after each upgrade.
- **Disaster recovery**: Define recovery point and recovery time objectives for the outbox store and the MES database; rehearse restoring and replaying.

---

### Common Pitfalls and Anti-Patterns

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Direct database writes into ERP tables | Skipped business rules, corrupted valuations | Use supported APIs/BAPIs/services |
| No idempotency | Duplicate goods receipts and inflated stock | Idempotency keys and duplicate detection |
| Synchronous call chain from robot cell to ERP | Plant stops when the ERP is slow | Decouple via outbox/queue |
| Unmanaged master data mapping | Rejected postings, silent unit errors | Governed mapping tables and validation on ingest |
| Time zone confusion | Wrong shift attribution, off-by-hours costing | UTC on the wire, explicit time zones in mapping |
| Per-cycle ERP postings at high rate | ERP throttling or performance degradation | Batch or aggregate with defined windows |
| Ignoring order changes mid-execution | Work performed against cancelled orders | Explicit change/cancel policy and compensating actions |
| Treating the ERP as real-time control | Latency-sensitive logic placed in the wrong layer | Keep real-time decisions at Level 3 and below |
| No reconciliation | Drift discovered at month-end close | Scheduled automated reconciliation and alerts |
| Overloading the ERP with telemetry | Cost and performance issues | Send business-relevant summaries; keep raw data in a historian |

---

### Implementation Roadmap

1. **Scope and boundaries**: Decide which functions ERP owns and which MES owns, using ISA-95 activity models as a vocabulary.
2. **Data inventory**: List objects, owners, directions, triggers, and volumes (see the domain table).
3. **Canonical model**: Define schemas (B2MML or JSON) with versioning and mapping tables.
4. **Transport choice**: Select API, broker, or middleware per domain, with a reliability design (outbox, DLQ, idempotency).
5. **Prototype a vertical slice**: One product, one cell, order release through confirmation and goods receipt.
6. **Harden**: Failure injection, security review, observability, reconciliation.
7. **Scale out**: Add lines, plants, and domains (quality, maintenance, logistics), governed by schema versioning.
8. **Operate**: Monitor KPIs for the integration itself, own the mapping tables, and run regular disaster recovery tests.

---

**Conclusion**

MES and ERP integration turns a business plan into executed production and returns trustworthy execution data to the enterprise. A robust design relies on four things: a shared vocabulary (ISA-95 and a canonical model), disciplined master data, decoupled and idempotent messaging with local autonomy at the plant, and layered security with continuous reconciliation. For robotics-heavy environments, the integration also depends on a clean normalization layer between robot controllers and the MES, so that cycle events, quality results, and faults map consistently to confirmations and goods movements.

**Next Steps**

- Prototype the confirmation pipeline against a mock ERP gateway, then add failure injection tests.
- Draft a canonical JSON Schema for work orders and production performance, and validate it in a CI pipeline.
- Build the mapping tables (plant, work center, material, UoM, reason codes) and put them under change control.
- Design the reconciliation job and its alerting thresholds.

**Related Topics**

- ISA-95 / IEC 62264 Parts 1 to 5 in depth
- B2MML schema versions and tooling
- ISA-88 / IEC 61512 batch control and recipe models
- Unified Namespace and Sparkplug B
- OPC UA information models and the Companion Specification for robotics
- MQTT and Apache Kafka for industrial event streaming
- Industrial DMZ design and IEC 62443 zones and conduits
- Asset Administration Shell (Industry 4.0 digital twin)
- Warehouse management and AGV/AMR fleet integration
- Manufacturing data lakes, historians, and OEE analytics
- Traceability and genealogy design (serial and lot level)
- Regulated manufacturing: electronic batch records and validation