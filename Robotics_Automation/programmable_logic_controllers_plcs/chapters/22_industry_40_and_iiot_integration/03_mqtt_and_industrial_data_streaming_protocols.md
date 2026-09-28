## MQTT and Industrial Data Streaming Protocols


### Overview

Industrial data streaming protocols provide the transport and data-modeling layer between PLC-generated process data and IIoT/cloud analytics platforms, distinct from the deterministic fieldbus and Ethernet-based protocols (Modbus, EtherNet/IP, Profinet, S7comm) used for real-time control. MQTT has become the dominant lightweight publish-subscribe protocol in this space, often paired with the Sparkplug B specification to add industrial-specific semantics. This document covers MQTT's architecture, Sparkplug B, and the alternative streaming protocols encountered in industrial data pipelines.

### MQTT Fundamentals

**Key Points**

- **Publish-subscribe model**: Clients publish messages to named topics; other clients subscribe to topics of interest, decoupling publishers and subscribers so they need no direct knowledge of each other.
- **Broker-centric architecture**: All messages flow through a central MQTT broker, which handles topic routing, subscription matching, and message delivery.
- **Lightweight binary protocol**: Designed for constrained devices and unreliable networks, with a small fixed header overhead compared to HTTP-based alternatives.
- **Quality of Service (QoS) levels**:
  - QoS 0 — at most once delivery (fire-and-forget)
  - QoS 1 — at least once delivery (acknowledged, possible duplicates)
  - QoS 2 — exactly once delivery (four-way handshake, highest overhead)
- **Persistent sessions and Last Will and Testament (LWT)**: A client can register a "last will" message the broker publishes automatically if the client disconnects unexpectedly, allowing downstream consumers to detect device disconnection.
- **Retained messages**: The broker can retain the last message on a topic, delivering it immediately to any new subscriber, useful for representing current-state values rather than only transient events.

### MQTT Topic Structure in Industrial Contexts

MQTT itself does not mandate a topic naming convention; industrial deployments typically adopt a hierarchical structure reflecting plant organization, for example:

```plaintext
{enterprise}/{site}/{area}/{line}/{cell}/{device}/{tag}
```

Without a standardized payload/topic convention, however, different vendors and integrators can structure topics and payloads inconsistently, which is the interoperability gap Sparkplug B was designed to close.

### Sparkplug B Specification

#### Purpose

Sparkplug B, maintained under the Eclipse Foundation, defines a standardized MQTT topic namespace and Protocol Buffers-based payload format specifically for industrial telemetry, aiming to provide interoperability across vendors publishing to the same MQTT infrastructure.

#### Key Elements

| Element | Description |
| --- | --- |
| Topic namespace | Structured as `spBv1.0/{group_id}/{message_type}/{edge_node_id}/{device_id}` |
| Message types | NBIRTH/NDEATH (edge node birth/death), DBIRTH/DDEATH (device birth/death), NDATA/DDATA (data messages), NCMD/DCMD (command messages) |
| Birth/Death certificates | NBIRTH announces an edge node's full metric set and current state when it comes online; NDEATH (via MQTT's LWT mechanism) notifies subscribers if the node disconnects unexpectedly |
| Payload format | Google Protocol Buffers (protobuf), providing compact binary encoding and defined data types, rather than a self-describing format like JSON |
| Stateful model | Sparkplug's birth/death mechanism allows subscribers to always know the current online/offline state and full metric list of every edge node, addressing a common ambiguity in raw MQTT deployments |

#### Sparkplug B Message Flow

```mermaid
sequenceDiagram
    participant EdgeNode as Edge Node (Gateway)
    participant Broker as MQTT Broker
    participant Subscriber as SCADA/IIoT Platform

    EdgeNode->>Broker: Connect + register LWT (NDEATH)
    EdgeNode->>Broker: Publish NBIRTH (full metric set, sequence number reset)
    Broker->>Subscriber: Forward NBIRTH
    EdgeNode->>Broker: Publish DBIRTH (per-device metrics)
    Broker->>Subscriber: Forward DBIRTH
    loop Periodic / change-of-value
        EdgeNode->>Broker: Publish NDATA/DDATA (metric changes)
        Broker->>Subscriber: Forward NDATA/DDATA
    end
    EdgeNode--xBroker: Unexpected disconnect
    Broker->>Subscriber: Deliver NDEATH (via LWT)
```

Note: rendered here as a plaintext-fenced sequence description per this workflow's diagram formatting rules; the underlying notation follows standard sequence-diagram syntax.

### MQTT/Sparkplug B in the PLC Data Pipeline

- **Key Points**
  - PLCs generally do not natively speak MQTT or Sparkplug B; an edge gateway, dedicated communication module, or SCADA/historian's northbound driver performs the translation from the PLC's native protocol (Modbus, OPC UA, EtherNet/IP) into Sparkplug B-formatted MQTT messages.
  - The edge node in Sparkplug B terminology typically corresponds to the gateway device aggregating one or more PLCs; each PLC or logical grouping of PLC tags can be represented as a "device" beneath that edge node.
  - [Unverified] A small number of newer PLC/PAC platforms and dedicated communication modules advertise native Sparkplug B publishing capability; verify current firmware/module support against the specific vendor's latest documentation rather than assuming native support across a product line.

### Alternative and Complementary Industrial Streaming Protocols

#### OPC UA PubSub

- An extension to the core OPC UA client-server model, adding a publish-subscribe transport (over UDP, MQTT, or AMQP) suited to broadcast and IIoT-style data distribution while retaining OPC UA's rich information modeling.
- Where an environment already relies on OPC UA for its semantic data model, OPC UA PubSub can extend that same modeling into IIoT-style streaming without introducing Sparkplug B's separate namespace/payload conventions.

#### AMQP (Advanced Message Queuing Protocol)

- A broker-based messaging protocol offering more advanced routing (exchanges, queues, routing keys) than MQTT's simpler topic model, sometimes used for enterprise-side integration (e.g., feeding data into ERP/MES message buses) rather than at the field/edge layer.

#### Kafka

- A distributed event-streaming platform commonly used at the enterprise/cloud layer for high-throughput ingestion, buffering, and distribution of industrial telemetry after it has been collected by edge/MQTT infrastructure, rather than as a field-level protocol directly polling PLCs.

#### HTTP/REST and WebSockets

- Simpler request-response (REST) or persistent bidirectional (WebSocket) web protocols sometimes used for lighter-weight integrations or dashboard-facing data delivery, generally less efficient than MQTT for high-frequency telemetry due to higher per-message overhead.

### Protocol Comparison

| Protocol | Model | Typical Layer | Payload Format | Strength |
| --- | --- | --- | --- | --- |
| MQTT (raw) | Pub/Sub | Edge to cloud | Arbitrary (often JSON) | Lightweight, broad ecosystem support |
| MQTT + Sparkplug B | Pub/Sub | Edge to cloud | Protobuf, standardized schema | Vendor interoperability, stateful birth/death model |
| OPC UA PubSub | Pub/Sub (or client-server) | Field/edge to cloud | OPC UA binary/JSON | Rich semantic information modeling |
| AMQP | Pub/Sub with advanced routing | Enterprise integration | Arbitrary | Complex routing, enterprise messaging patterns |
| Kafka | Distributed log/streaming | Cloud/enterprise ingestion | Arbitrary (often Avro/JSON) | High-throughput, durable event streaming |

### Security Considerations for MQTT in Industrial Deployments

**Key Points**

- **TLS transport encryption**: Production MQTT deployments should use TLS (port 8883 conventionally) rather than unencrypted MQTT (port 1883), particularly when traffic traverses any network segment beyond a fully trusted local zone.
- **Broker authentication and authorization**: MQTT brokers should require client authentication (username/password, client certificates) and enforce per-topic access control lists, preventing an unauthorized client from subscribing to or publishing on sensitive topics.
- **Topic-level access segmentation**: Structuring ACLs so edge nodes can only publish to their own designated topic branch, and consumers are restricted to subscribing to topics relevant to their function, limiting blast radius if a single client's credentials are compromised.
- **Broker placement**: The MQTT broker itself should be positioned consistent with IEC 62443 zone/conduit principles — often in a DMZ or dedicated IIoT zone rather than directly inside the core control network — with unidirectional or tightly filtered flow back toward PLCs.
- **Command topic risk (NCMD/DCMD)**: Sparkplug B's command message types allow a subscriber to send commands back to an edge node/device; if this pathway is enabled without strict authorization, it introduces a potential inbound control channel into the OT environment that must be assessed with the same rigor as any other conduit into the control zone.

### Example: Sparkplug B Topic and Payload Structure (Illustrative)

```plaintext
Topic: spBv1.0/PlantA/DDATA/EdgeGateway01/PLC-Line3-CPU01

Payload (protobuf-encoded, shown conceptually as decoded fields):
{
  "timestamp": 1732650000000,
  "metrics": [
    { "name": "Line3/Temperature", "datatype": "Float", "value": 82.4 },
    { "name": "Line3/Pressure", "datatype": "Float", "value": 4.1 },
    { "name": "Line3/RunStatus", "datatype": "Boolean", "value": true }
  ],
  "seq": 42
}
```

### Common Pitfalls

- **Key Points**
  - Deploying raw MQTT without a standardized payload/topic convention across multiple integrators, resulting in inconsistent tag naming and fragile downstream parsing logic.
  - Running MQTT brokers without TLS or client authentication, exposing telemetry (and potentially command topics) to any device able to reach the broker's network segment.
  - Enabling Sparkplug B command (NCMD/DCMD) pathways without adequate authorization controls, inadvertently creating an inbound path toward OT devices.
  - Assuming Sparkplug B's protobuf schema is self-describing like JSON; consumers require the corresponding schema/definition to correctly decode payloads.
  - Placing the MQTT broker inside the core control network rather than a DMZ/IIoT zone, increasing the blast radius of a broker compromise.

### Related Topics

- Role of PLCs in the Industrial Internet of Things
- Edge Computing in Industrial Automation
- OPC UA Architecture and Security Model
- IEC 62443 Overview
- Predictive Maintenance Using PLC and Sensor Data
- Industrial Network Segmentation and the Purdue Model