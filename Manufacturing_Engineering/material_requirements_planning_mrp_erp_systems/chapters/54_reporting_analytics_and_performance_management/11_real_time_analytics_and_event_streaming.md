## Real Time Analytics and Event Streaming


### Definition and Scope

Real-time analytics is the practice of computing and surfacing analytical results with latency low enough that the result is actionable before the underlying business condition changes — typically seconds to low minutes, as opposed to the hours-to-daily latency of traditional batch ETL. Event streaming is the underlying data infrastructure pattern that makes this possible: instead of periodically querying a database for its current state, systems publish discrete events ("work order status changed," "inventory receipt posted") to a stream as they occur, and downstream consumers process those events continuously.

In an MRP/ERP context, this distinction matters because many planning decisions are time-sensitive in a way that daily batch reporting cannot support: a stockout on the shop floor, a quality hold blocking a work order, or a supplier shipment scan should ideally propagate to relevant dashboards and alerts within seconds, not at next morning's batch refresh.

### Batch vs. Streaming: Architectural Comparison

| Attribute | Batch (ETL/ELT) | Streaming |
| --- | --- | --- |
| Latency | Minutes to hours (often daily) | Sub-second to seconds |
| Processing model | Bounded dataset, scheduled runs | Unbounded, continuous |
| Typical trigger | Cron schedule | Event occurrence |
| Infrastructure | Data warehouse + scheduler (Airflow, dbt) | Message broker + stream processor |
| MRP use case | Monthly inventory turns, supplier scorecards | Shortage alerts, live work order status, receiving dock scans |
| Failure recovery | Rerun the batch job | Replay from offset/checkpoint |

Most mature analytics architectures use both, applying streaming selectively to the subset of metrics where latency genuinely changes the decision outcome, and batch to everything else — building a fully streaming architecture for metrics that are consumed weekly is unnecessary engineering cost.

### Core Components of a Streaming Architecture

**1. Event Producers**: Application code (the ERP/MRP transactional system) emits events at the point of state change — e.g., when a work order's status field is updated, an event `work_order.status_changed` is published rather than (or in addition to) the row being updated silently.

**2. Message Broker / Log**: A durable, ordered, replayable log of events. Apache Kafka is the dominant technology; lighter-weight alternatives include Redpanda (Kafka-API-compatible, simpler ops), NATS JetStream, or cloud-managed equivalents (AWS Kinesis, Google Pub/Sub, Azure Event Hubs). PostgreSQL's own logical replication / WAL can also serve as an event source via Change Data Capture (CDC) without requiring the application to explicitly publish events.

**3. Stream Processing Layer**: Transforms, aggregates, filters, or joins events in-flight. Tools include Kafka Streams, Apache Flink, ksqlDB, or simpler consumer applications that maintain in-memory or Redis-backed aggregates. This layer is where "raw event → analytical metric" logic lives (e.g., continuously recomputing "current shortage count per plant" as receipt and consumption events arrive).

**4. Serving Layer**: Where processed results land for consumption — a real-time dashboard (via WebSocket push), a low-latency queryable store (Redis, ClickHouse, Apache Pinot, Druid), or an alerting/notification system.

### Reference Architecture: CDC-Based Streaming for an MRP System

For a system already built on PostgreSQL (as is common in TypeScript/Drizzle stacks), Change Data Capture is typically the lowest-friction entry point into streaming, since it requires no changes to application write logic — it taps the database's write-ahead log directly.

```mermaid
flowchart LR
    subgraph OLTP["Transactional Layer"]
        PG[(PostgreSQL<br/>work_orders, inventory_txns)]
    end

    subgraph CDC["Change Data Capture"]
        Debezium[Debezium Connector<br/>reads WAL]
    end

    subgraph Broker["Event Backbone"]
        Kafka[Kafka / Redpanda Topics<br/>work_order.events<br/>inventory.events]
    end

    subgraph Processing["Stream Processing"]
        Flink[Stream Processor<br/>aggregation, filtering]
    end

    subgraph Serving["Serving Layer"]
        Redis[(Redis: live aggregates)]
        WS[WebSocket Gateway]
    end

    subgraph Consumers["Consumers"]
        Dashboard[Live Shortage Dashboard]
        Alert[Alerting Service]
    end

    PG -->|WAL stream| Debezium
    Debezium --> Kafka
    Kafka --> Flink
    Flink --> Redis
    Redis --> WS
    WS --> Dashboard
    Flink --> Alert
```

**Debezium** is the standard open-source CDC connector for this pattern — it reads PostgreSQL's logical replication stream and publishes row-level change events (insert/update/delete) to Kafka topics without requiring triggers or application code changes.

### Implementation Pattern: Application-Level Event Emission

Where explicit business events (not just row diffs) are needed — e.g., "work order released to production" as a semantically meaningful event distinct from an arbitrary field update — the application emits events directly rather than relying purely on CDC:

```typescript
// Illustrative: Fastify + tRPC service emitting a domain event
// alongside the Drizzle transaction that changes state.

async function releaseWorkOrder(workOrderId: string, tx: DrizzleTransaction) {
  const updated = await tx
    .update(workOrders)
    .set({ status: 'released', releasedAt: new Date() })
    .where(eq(workOrders.id, workOrderId))
    .returning();

  await eventPublisher.publish('work_order.released', {
    workOrderId,
    plantId: updated[0].plantId,
    releasedAt: updated[0].releasedAt,
    materialShortages: await computeShortages(workOrderId, tx),
  });

  return updated[0];
}
```

This pattern (transactional outbox) requires care: publishing to a message broker and committing a database transaction are not atomic across two systems. The standard solution is the **Transactional Outbox pattern** — write the event to an `outbox` table in the same database transaction as the business change, then a separate relay process (or CDC on the outbox table itself) publishes it to the broker asynchronously, guaranteeing the event is never lost even if the broker is temporarily unavailable.

### Real-Time Metric Computation Patterns

**Windowed aggregation**: Streaming metrics are typically computed over time windows rather than as instantaneous snapshots, since "current" is ambiguous for rate-based metrics:

- **Tumbling window**: Fixed, non-overlapping intervals (e.g., "shortages per 5-minute bucket").
- **Sliding window**: Overlapping intervals that update continuously (e.g., "rolling 1-hour late-order count").
- **Session window**: Groups events by activity gaps (less common in MRP telemetry, more common in user-behavior analytics).

$$\text{Rolling Average}_t = \frac{1}{n} \sum_{i=t-n+1}^{t} x_i$$

**Stateful aggregation example** (conceptual, using a stream processor's state store): maintaining a continuously-updated "current on-hand quantity per SKU" by consuming both `inventory.received` and `inventory.consumed` events and applying deltas to a keyed state store, rather than re-querying the full inventory table on each request.

### When Real-Time Is (and Isn't) Justified

Real-time infrastructure carries meaningfully higher operational complexity (broker cluster management, exactly-once/at-least-once delivery semantics, schema evolution across producers/consumers, monitoring for consumer lag) than batch ELT. It is justified when:

- The decision it supports has a short shelf life (a shortage alert that's 4 hours stale may already be moot).
- Multiple downstream consumers need the same event independently (decoupling via a broker avoids point-to-point integration sprawl).
- The volume and velocity of events exceeds what polling-based batch queries can efficiently capture.

It is generally **not** justified for:

- Metrics consumed on a daily or weekly cadence (supplier scorecards, monthly inventory turns) — batch ELT remains simpler and cheaper to operate.
- Low-event-volume systems where a scheduled query every few minutes achieves acceptably "fresh enough" results without broker infrastructure — this is sometimes termed **micro-batching** and is a reasonable middle ground.

### Delivery Semantics and Reliability Considerations

Streaming systems must define delivery guarantees explicitly, since network/process failures are inevitable at scale:

- **At-most-once**: Events may be lost but never duplicated. Rarely acceptable for operational MRP data.
- **At-least-once**: Events may be duplicated but never lost. Requires downstream consumers to be idempotent (safe to process the same event twice) — commonly achieved by keying aggregation updates on an event ID and deduplicating.
- **Exactly-once**: Achieved via transactional guarantees within the processing framework (e.g., Kafka's transactional producer/consumer API); more complex to configure and operate correctly.

[Unverified] The specific exactly-once guarantees available vary by broker version and configuration; this should be verified against the current documentation of whichever broker is selected before architectural commitment.

### Common Anti-Patterns

- **Building streaming infrastructure before establishing batch fundamentals**: Streaming adds substantial operational surface area; teams without a solid certified-metrics/governed-data foundation (see Self Service Analytics and Data Democratization) tend to accumulate the same definitional drift problems, just faster.
- **Polling disguised as real-time**: Repeatedly querying the transactional database every few seconds from a dashboard is not streaming — it risks degrading OLTP performance and doesn't scale with dashboard/user count the way a broker-based fan-out does.
- **Ignoring consumer lag monitoring**: A stream processor falling behind the broker's incoming event rate silently degrades "real-time" into "increasingly stale" without an obvious failure signal unless lag is explicitly monitored and alerted on.
- **No replay/reprocessing strategy**: Since streaming state is often computed incrementally, a bug in aggregation logic requires the ability to replay historical events from the broker's log to correct downstream state — an architecture without event retention/replay capability cannot recover from this without a full data backfill from source.

**Related Topics**

- Change Data Capture (CDC) with Debezium and PostgreSQL Logical Replication
- Transactional Outbox Pattern for Reliable Event Publishing
- Stream Processing Frameworks: Kafka Streams vs. Apache Flink vs. ksqlDB
- Real-Time OLAP Stores: ClickHouse, Apache Pinot, and Apache Druid
- Idempotency and Exactly-Once Processing Semantics in Distributed Systems
- Event-Driven Architecture and Domain Event Design