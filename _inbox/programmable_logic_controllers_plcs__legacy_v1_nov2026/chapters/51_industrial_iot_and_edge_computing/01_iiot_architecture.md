## IIoT Architecture


Industrial Internet of Things (IIoT) architecture is the layered arrangement of devices, controllers, networks, edge compute, platforms, and applications that moves data from the physical process to the people and systems that act on it, and returns decisions and configuration back to the plant floor. In a PLC-centric plant, the PLC remains the authoritative real-time controller and the first source of trustworthy process data. The IIoT architecture wraps that controller with standardized data models, secure transport, edge processing, store-and-forward buffering, and cloud or on-premises analytics, without compromising deterministic control or safety.

**Key Points**

- IIoT architecture is **layered**: field devices, control, edge, connectivity and messaging, data platform, and applications. Each layer has distinct responsibilities, latency budgets, and failure behavior.
- **Control stays local.** Closed-loop control and safety functions run in the PLC or safety controller and must not depend on a cloud connection. IIoT adds visibility, analytics, and optimization **around** control.
- **Data flows in two directions**: telemetry and events upward (northbound), and configuration, recipes, schedules, and (carefully governed) commands downward (southbound).
- **Standardized information models** (OPC UA, Sparkplug B, Asset Administration Shell, ISA-95 hierarchies) matter more than any single transport. A consistent namespace and semantic model prevents point-to-point integration sprawl.
- **Edge computing** reduces latency and bandwidth, provides **store-and-forward** during outages, performs protocol translation, and keeps sensitive or time-critical data on site.
- **Security is structural**, not an add-on: segmentation (zones and conduits per IEC 62443), authenticated and encrypted transport, certificate management, least privilege, and outbound-only connections from the OT network where feasible.
- **Delivery semantics and timestamps** (at-least-once delivery, idempotent receivers, UTC, source timestamps, quality flags) decide whether downstream data is trustworthy.
- Architecture choices are trade-offs among latency, cost, bandwidth, resilience, security, and maintainability. There is no single correct reference architecture.

---

### Core Concepts

#### Terminology

| Term | Definition |
| --- | --- |
| **IIoT** | Application of connected sensors, controllers, and analytics to industrial operations, with emphasis on interoperability, scale, and reliability. |
| **OT / IT** | Operational Technology (control systems, PLCs, SCADA) and Information Technology (enterprise networks, cloud, databases). |
| **Edge** | Compute located at or near the data source (on-machine, on-line, or on-site), as opposed to a distant cloud or data center. |
| **Gateway** | Device that translates protocols and bridges networks, often the first point of northbound publication. |
| **Northbound / southbound** | Data direction toward higher-level systems (north) or toward the field (south). |
| **Broker** | Message server that decouples publishers from subscribers (for example, an MQTT broker). |
| **Information model** | A structured, semantic description of assets, variables, methods, and relationships. |
| **Namespace / topic hierarchy** | The naming structure that organizes data points by site, area, line, and asset. |
| **Digital twin** | A synchronized digital representation of an asset or process, used for monitoring, simulation, or analysis. |
| **Unified Namespace (UNS)** | An architectural pattern in which a single, hierarchically organized, event-driven namespace holds the current state of the enterprise, and systems publish to and subscribe from it. |
| **Store-and-forward** | Local buffering of data during network outages, with later delivery on reconnection. |
| **Zone / conduit** | IEC 62443 concepts: a zone groups assets with common security requirements, and a conduit is the controlled communication path between zones. |
| **Time-series data** | Sequence of values indexed by time, the dominant shape of process telemetry. |

#### Design Drivers

| Driver | Architectural Consequence |
| --- | --- |
| **Latency** | Time-critical logic and decisions at the PLC or edge, non-time-critical analytics higher up |
| **Bandwidth and cost** | Filtering, deadbanding, aggregation, and compression at the edge before upload |
| **Availability** | Local autonomy and buffering so plant operation does not depend on the WAN or cloud |
| **Security and data sovereignty** | Segmentation, on-site retention of sensitive data, outbound-only links |
| **Interoperability** | Standard models and protocols to avoid vendor lock-in and point-to-point integrations |
| **Scalability** | Hierarchical namespaces, decoupled messaging, and automated device onboarding |
| **Lifecycle** | Long equipment life (decades) versus fast software cycles, so isolate and update layers independently |
| **Determinism** | Real-time control and safety kept on dedicated, deterministic networks and controllers |

---

### Reference Layered Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 520" width="960" height="520" role="img" font-family="sans-serif">

<title>IIoT Layered Reference Architecture (svg_diagram)</title>

<rect width="960" height="520" fill="`#ffffff`" />

<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="`#111827`">IIoT Layered Reference Architecture (svg_diagram)</text>

<rect x="30" y="46" width="620" height="56" rx="6" fill="`#ede9fe`" stroke="`#5b21b6`" />

<text x="340" y="68" text-anchor="middle" font-size="13" font-weight="bold" fill="`#3b0764`">Applications and Analytics</text>

<text x="340" y="88" text-anchor="middle" font-size="11" fill="`#4c1d95`">Dashboards, ML models, MES / ERP, maintenance, digital twin</text>

<rect x="30" y="114" width="620" height="56" rx="6" fill="`#dbeafe`" stroke="`#1e40af`" />

<text x="340" y="136" text-anchor="middle" font-size="13" font-weight="bold" fill="`#1e3a8a`">Data Platform (on-premises or cloud)</text>

<text x="340" y="156" text-anchor="middle" font-size="11" fill="`#1e40af`">Time-series store, data lake, model registry, API layer</text>

<rect x="30" y="182" width="620" height="56" rx="6" fill="`#cffafe`" stroke="`#0e7490`" />

<text x="340" y="204" text-anchor="middle" font-size="13" font-weight="bold" fill="`#164e63`">Connectivity and Messaging</text>

<text x="340" y="224" text-anchor="middle" font-size="11" fill="`#155e75`">MQTT broker / OPC UA PubSub / AMQP, TLS, identity, UNS</text>

<rect x="30" y="250" width="620" height="56" rx="6" fill="`#d1fae5`" stroke="`#047857`" />

<text x="340" y="272" text-anchor="middle" font-size="13" font-weight="bold" fill="`#064e3b`">Edge Compute</text>

<text x="340" y="292" text-anchor="middle" font-size="11" fill="`#065f46`">Gateway, containers, local historian, rules, inference, buffering</text>

<rect x="30" y="318" width="620" height="56" rx="6" fill="`#dcfce7`" stroke="`#166534`" />

<text x="340" y="340" text-anchor="middle" font-size="13" font-weight="bold" fill="`#14532d`">Control Layer</text>

<text x="340" y="360" text-anchor="middle" font-size="11" fill="`#166534`">PLC, safety controller, motion, HMI (deterministic)</text>

<rect x="30" y="386" width="620" height="56" rx="6" fill="`#fef9c3`" stroke="`#a16207`" />

<text x="340" y="408" text-anchor="middle" font-size="13" font-weight="bold" fill="`#713f12`">Field Layer</text>

<text x="340" y="428" text-anchor="middle" font-size="11" fill="`#854d0e`">Sensors, actuators, drives, meters, IO-Link, vision</text>

<line x1="340" y1="386" x2="340" y2="376" stroke="`#374151`" stroke-width="2" marker-end="url(#iarr)" />

<line x1="340" y1="318" x2="340" y2="308" stroke="`#374151`" stroke-width="2" marker-end="url(#iarr)" />

<line x1="340" y1="250" x2="340" y2="240" stroke="`#374151`" stroke-width="2" marker-end="url(#iarr)" />

<line x1="340" y1="182" x2="340" y2="172" stroke="`#374151`" stroke-width="2" marker-end="url(#iarr)" />

<line x1="340" y1="114" x2="340" y2="104" stroke="`#374151`" stroke-width="2" marker-end="url(#iarr)" />

<text x="680" y="78" font-size="11" fill="`#374151`">Seconds to days</text>

<text x="680" y="146" font-size="11" fill="`#374151`">Seconds to years (storage)</text>

<text x="680" y="214" font-size="11" fill="`#374151`">Milliseconds to seconds</text>

<text x="680" y="282" font-size="11" fill="`#374151`">Milliseconds to seconds</text>

<text x="680" y="350" font-size="11" fill="`#374151`">Microseconds to milliseconds</text>

<text x="680" y="418" font-size="11" fill="`#374151`">Microseconds to milliseconds</text>

<rect x="800" y="46" width="130" height="396" rx="6" fill="`#fee2e2`" stroke="`#b91c1c`" />

<text x="865" y="70" text-anchor="middle" font-size="12" font-weight="bold" fill="`#7f1d1d`">Cross-cutting</text>

<text x="865" y="102" text-anchor="middle" font-size="11" fill="`#991b1b`">Security</text>

<text x="865" y="122" text-anchor="middle" font-size="11" fill="`#991b1b`">(IEC 62443)</text>

<text x="865" y="160" text-anchor="middle" font-size="11" fill="`#991b1b`">Identity and</text>

<text x="865" y="176" text-anchor="middle" font-size="11" fill="`#991b1b`">certificates</text>

<text x="865" y="214" text-anchor="middle" font-size="11" fill="`#991b1b`">Time sync</text>

<text x="865" y="230" text-anchor="middle" font-size="11" fill="`#991b1b`">(NTP / PTP)</text>

<text x="865" y="268" text-anchor="middle" font-size="11" fill="`#991b1b`">Data models</text>

<text x="865" y="284" text-anchor="middle" font-size="11" fill="`#991b1b`">and naming</text>

<text x="865" y="322" text-anchor="middle" font-size="11" fill="`#991b1b`">Monitoring and</text>

<text x="865" y="338" text-anchor="middle" font-size="11" fill="`#991b1b`">observability</text>

<text x="865" y="376" text-anchor="middle" font-size="11" fill="`#991b1b`">Lifecycle and</text>

<text x="865" y="392" text-anchor="middle" font-size="11" fill="`#991b1b`">update mgmt</text>

<text x="480" y="480" text-anchor="middle" font-size="12" fill="`#374151`">Arrows show northbound data flow. Configuration and recipes flow southbound through governed interfaces.</text>

<text x="480" y="498" text-anchor="middle" font-size="11" fill="`#6b7280`">Latency ranges are indicative orders of magnitude, not guarantees.</text>

</svg>

#### Layer Responsibilities

| Layer | Responsibility | Typical Technology |
| --- | --- | --- |
| **Field** | Sense and actuate | Sensors, IO-Link, drives, smart meters, vision |
| **Control** | Deterministic logic, sequencing, safety, local HMI | PLC, PAC, safety controller, motion controller |
| **Edge** | Protocol translation, local processing, buffering, security boundary | Industrial PC, gateway, edge container runtime |
| **Connectivity / messaging** | Reliable, secure, decoupled data transport | MQTT, OPC UA (client/server and PubSub), AMQP, Kafka |
| **Data platform** | Storage, contextualization, governance, APIs | Time-series DB, historian, data lake, stream processing |
| **Applications** | Visualization, analytics, optimization, business workflows | Dashboards, ML, MES, ERP, CMMS |

#### Relation to the Automation Pyramid and ISA-95

The traditional automation pyramid (field, control, supervisory, MES, ERP) is a **functional and organizational** model, and ISA-95 (IEC 62264) defines the levels and the information exchanged between control (Level 2) and operations management (Level 3). IIoT does not eliminate these functions, but it relaxes the rigid point-to-point, level-by-level data path. Data can be published once to a shared namespace and consumed by any authorized system, as in a Unified Namespace. The **security zoning** implied by the levels still matters and must be preserved as zones and conduits.

---

### Architectural Patterns

#### Pattern 1: Gateway-Mediated Northbound Publication

PLCs are polled or subscribed by an edge gateway, which normalizes data and publishes it. The PLC is not modified beyond exposing a data interface.

- **Strengths:** minimal change to certified control programs, works with legacy controllers, central point for buffering and security.
- **Weaknesses:** polling adds load and latency, the gateway needs its own tag mapping (a configuration burden), and tag changes in the PLC must be coordinated.

#### Pattern 2: Native Controller Publication

The PLC (or its communication module) acts as an OPC UA server and/or as an MQTT client, publishing directly.

- **Strengths:** fewer components, semantics defined once at the source, lower latency.
- **Weaknesses:** consumes PLC communication resources, firmware and feature support varies by vendor, and security configuration lives on the controller.

#### Pattern 3: Unified Namespace (UNS)

A central broker or data hub holds a hierarchically named, current-state view of the enterprise. Each system publishes its state to its location in the hierarchy and subscribes to what it needs.

```mermaid
flowchart TD
    subgraph Plant["Plant floor"]
        PLC1["PLC / line A"] --> EDGE1["Edge gateway A"]
        PLC2["PLC / line B"] --> EDGE2["Edge gateway B"]
    end
    EDGE1 --> UNS["UNS broker: enterprise / site / area / line / asset"]
    EDGE2 --> UNS
    MES["MES"] <--> UNS
    SCADA["SCADA / historian"] <--> UNS
    CMMS["CMMS"] <--> UNS
    UNS --> CLOUD["Cloud data platform and analytics"]
    CLOUD --> APPS["Dashboards, ML, enterprise apps"]
    ERP["ERP"] <--> UNS
```

- **Strengths:** removes point-to-point integrations, new consumers attach without changing producers, a single contextualized source of current state.
- **Weaknesses:** needs disciplined naming and governance, the broker becomes a critical, highly available component, and a pure "current state" view does not replace a historian for long-term data.

The UNS is an architectural pattern and not a product. It is often implemented with MQTT, but the principle (a single, hierarchical, event-driven namespace) does not require a specific technology.

#### Pattern 4: Edge-Centric Processing with Cloud Aggregation

Heavy analytics, inference, and filtering run at the edge. Only events, aggregates, and model outputs go to the cloud.

- **Strengths:** low bandwidth, resilient to WAN loss, keeps raw data on site.
- **Weaknesses:** distributed software management, model deployment and versioning across many sites.

#### Pattern 5: Hybrid Edge, On-Premises, and Cloud Tiers

A multi-tier arrangement places time-critical analytics on the machine or line edge, site-level aggregation and historian on-premises, and enterprise-wide analytics in the cloud.

#### Pattern Comparison

| Pattern | Best For | Key Risk |
| --- | --- | --- |
| Gateway-mediated | Brownfield, mixed vendors, minimal PLC change | Tag mapping drift, polling load |
| Native publication | Greenfield, modern controllers | Controller resource use, vendor variance |
| Unified Namespace | Many systems, frequent integrations | Governance, broker availability |
| Edge-centric | Bandwidth-limited or latency-sensitive sites | Distributed software lifecycle |
| Hybrid tiers | Large multi-site enterprises | Complexity, consistency across tiers |

---

### Connectivity and Protocols

#### Protocol Roles

| Protocol | Typical Role | Notes |
| --- | --- | --- |
| **Fieldbus / industrial Ethernet** (PROFINET, EtherNet/IP, EtherCAT, Modbus) | Controller to field devices, real-time I/O | Deterministic, local, generally not exposed beyond the control network |
| **OPC UA (client/server)** | Structured access to controller data, methods, alarms, history | Secure, information-model based, subscriptions |
| **OPC UA PubSub** | One-to-many data distribution over UDP or MQTT/AMQP | Can support real-time use with TSN. Feature support varies by device |
| **MQTT** | Lightweight publish/subscribe to a broker | Efficient over constrained WANs, session persistence, QoS levels |
| **Sparkplug B** | A specification on MQTT defining topic namespace, payload encoding, and state management | Birth and death messages let consumers detect disconnected nodes |
| **AMQP** | Enterprise messaging with richer routing | Common in cloud services |
| **HTTP/REST, gRPC** | Request/response APIs | Configuration, queries, application integration |
| **Kafka and streaming platforms** | High-throughput event streaming | Typically at the platform or enterprise tier |
| **IO-Link** | Sensor and actuator connectivity, including parameters and diagnostics | Point-to-point, supports device identification and parameterization |
| **TSN (Time-Sensitive Networking)** | Deterministic Ethernet extensions (IEEE 802.1) | Converges real-time and IT traffic. Deployment maturity varies |

#### OPC UA Essentials

OPC UA (IEC 62541) provides a platform-independent, secure communication stack and an object-oriented **information model**. Key concepts:

- **Nodes** (objects, variables, methods) organized in an address space.
- **Companion specifications** define standardized models for domains such as machine tools, packaging (PackML), robotics, and machine vision, which reduces custom mapping.
- **Security** through certificates, signing and encryption modes, and user authentication. Trust-list and certificate lifecycle management is an operational responsibility.
- **Subscriptions** with sampling and publishing intervals and deadbands reduce traffic compared with polling.

#### MQTT Essentials

MQTT is a publish/subscribe protocol where clients publish messages to hierarchical **topics** on a broker, and other clients subscribe to topic filters.

| Concept | Meaning |
| --- | --- |
| **QoS 0** | At most once delivery (no acknowledgment) |
| **QoS 1** | At least once delivery (duplicates possible, so receivers must be idempotent) |
| **QoS 2** | Exactly once within the MQTT session (higher overhead) |
| **Retained message** | Broker keeps the last message per topic for new subscribers (useful for current state) |
| **Persistent session** | Broker queues messages for an offline subscriber |
| **Last Will and Testament** | Message the broker publishes if a client disconnects unexpectedly |
| **Wildcards** | `+` matches one level, `#` matches remaining levels |

Delivery guarantees apply to the hop between client and broker, and not end to end. End-to-end reliability depends on the whole path, including receiver acknowledgment logic.

#### Example Topic Hierarchy (ISA-95-Style)

```plaintext
enterprise/site/area/line/cell/asset/<category>/<name>

acme/manila01/packaging/line02/filler01/state/machine_state
acme/manila01/packaging/line02/filler01/metrics/good_count
acme/manila01/packaging/line02/filler01/events/fault
acme/manila01/packaging/line02/filler01/config/recipe_active
```

Guidelines: keep levels stable and meaningful, avoid embedding values that change (such as an order number) in the topic path, use lowercase and a consistent separator, and publish **state** (retained, current value) separately from **events** (discrete occurrences).

#### Example Payload

```json
{
  "schemaVersion": "1.0",
  "assetId": "acme/manila01/packaging/line02/filler01",
  "timestampUtc": "2026-11-17T05:46:12.384Z",
  "sequence": 9582113,
  "values": {
    "machineState": {"v": "PRODUCING", "q": "GOOD"},
    "speedUnitsPerMin": {"v": 58.2, "q": "GOOD", "unit": "1/min"},
    "motorTempC": {"v": 71.4, "q": "GOOD", "unit": "degC"}
  }
}
```

Carry a **source timestamp** (when the value was sampled, not when it was published), a **quality flag**, a **sequence number** per source for de-duplication, and units. Without them, replayed or delayed data cannot be interpreted correctly.

---

### Edge Computing

#### Edge Roles

| Role | Description |
| --- | --- |
| **Protocol translation** | Convert fieldbus, Modbus, vendor protocols, and OPC UA into a common model and transport |
| **Data reduction** | Deadband filtering, change-on-exception publishing, downsampling, aggregation, compression |
| **Contextualization** | Add asset, order, shift, and unit metadata from reference data |
| **Local analytics and inference** | Rules, anomaly detection, and ML models near the source |
| **Buffering (store-and-forward)** | Persist data during outages and deliver on reconnection |
| **Security boundary** | Terminate OT-side sessions, enforce allow-lists, initiate outbound-only connections |
| **Local visualization and autonomy** | Keep dashboards and key functions available when the WAN fails |

#### Edge Hardware and Runtime Options

| Option | Typical Use |
| --- | --- |
| **Industrial PC / edge computer** | General edge workloads, container runtime |
| **Edge gateway appliance** | Protocol conversion and publication with low configuration effort |
| **PLC-resident compute / controller-hosted container** | Light workloads co-located with control (resource isolation matters) |
| **On-premises server / small cluster** | Site-level historian, stream processing, heavier analytics |

Container-based edge runtimes (for example, Docker-compatible runtimes or lightweight Kubernetes distributions) provide isolation, repeatable deployment, and versioned rollbacks. Resource limits and health checks keep a faulty workload from affecting the others, and for controller-hosted workloads, isolation from the real-time control task is a design requirement, not an option.

#### Store-and-Forward Behavior

```mermaid
flowchart TD
    A["Edge collects sample or event"] --> B["Stamp: source time, sequence, quality"]
    B --> C["Write to local durable queue"]
    C --> D{"Uplink healthy?"}
    D -- "Yes" --> E["Publish to broker or platform"]
    E --> F{"Acknowledged?"}
    F -- "Yes" --> G["Remove from queue"]
    F -- "No" --> H["Retry with backoff"]
    H --> D
    D -- "No" --> I["Keep queuing; apply retention and priority policy"]
    I --> J{"Queue limit reached?"}
    J -- "Yes" --> K["Overflow policy: drop oldest low-priority, aggregate, or alarm"]
    J -- "No" --> D
    G --> L["Receiver de-duplicates on source and sequence"]
```

Design points:

- Persist the queue on durable storage and size it from the **data rate multiplied by the longest outage** you must survive.
- Define an **overflow policy** per data class. Alarms and events usually outrank bulk telemetry, and telemetry can often be aggregated rather than dropped.
- Replay with **rate limiting** after reconnection so a backlog does not overload the receiver or the link.
- Use **idempotent receivers** keyed on `(source_id, sequence)` because at-least-once delivery produces duplicates.

#### Edge Data-Reduction Example (Deadband Publishing)

```python
# Illustrative Python for an edge publisher. Library APIs vary; adapt and test.
import time

class DeadbandPublisher:
    def __init__(self, publish, deadband, max_interval_s=60.0):
        self.publish = publish            # callable(value, timestamp)
        self.deadband = deadband          # absolute change that triggers a publish
        self.max_interval_s = max_interval_s  # heartbeat so consumers know the source is alive
        self.last_value = None
        self.last_pub = 0.0

    def on_sample(self, value, quality_good=True):
        now = time.time()
        if not quality_good:
            # Always publish quality transitions (do not hide a failing sensor)
            self.publish(value, now, quality="BAD")
            self.last_pub = now
            return
        changed = (self.last_value is None) or (abs(value - self.last_value) >= self.deadband)
        stale = (now - self.last_pub) >= self.max_interval_s
        if changed or stale:
            self.publish(value, now, quality="GOOD")
            self.last_value = value
            self.last_pub = now
```

The periodic heartbeat prevents a consumer from mistaking a stable value for a dead source. Deadband size is a trade-off between data volume and resolution, and it must be chosen with the analytics use case in mind.

---

### Data Modeling and Contextualization

Raw tags such as `DB12.DBD40` carry no meaning outside the controller. IIoT architecture requires an **asset-centric semantic model** so that data is understandable and reusable.

| Concern | Approach |
| --- | --- |
| **Naming and hierarchy** | ISA-95 equipment hierarchy (enterprise, site, area, production line/cell, unit) as the basis of the namespace |
| **Asset types** | Define templates (for example, "Filler", "Conveyor", "Motor") with standard attributes, so instances inherit a consistent structure |
| **Standard models** | OPC UA companion specifications, PackML state model and PackTags, Asset Administration Shell (AAS) submodels, and domain-specific profiles |
| **Units and quality** | Explicit engineering units and per-value quality flags |
| **Reference data** | Product, order, shift, and recipe context from MES or ERP, joined to telemetry |
| **Versioning** | Version the models and schemas so consumers can evolve at their own pace |
| **Metadata and lineage** | Record source, transformation, and calibration state to support auditability |

An **Asset Administration Shell** is a standardized digital representation of an asset that groups its submodels (identification, technical data, operational data, documentation). It is associated with Industrie 4.0 and has its own specification set. Adoption and tooling maturity vary.

**Separate state from event data:**

- **State** (current value, retained, low rate): machine state, active recipe, setpoints.
- **Events** (discrete, never overwritten): fault raised, order started, reject.
- **Time series** (sampled): temperature, power, vibration features.
- **Batch/transactional records** (closed intervals with an ID): downtime intervals, quality records.

Each class suits a different transport setting (retained, QoS) and storage structure.

---

### Platform and Data Management

#### Storage Choices

| Storage | Strength | Typical Content |
| --- | --- | --- |
| **Historian / time-series database** | Efficient high-rate time-stamped data, compression, down-sampling | Process telemetry |
| **Relational database** | Transactions, joins, integrity | Orders, quality records, genealogy, reference data |
| **Document / object store (data lake)** | Cheap, flexible, large volumes | Raw archives, images, curves, files |
| **Stream processor** | Continuous computation over events | Real-time KPIs, windowed aggregates, alerts |

#### Retention and Tiering

Keep **high-resolution data short-term** at the edge or site, **down-sampled and aggregated data long-term** in the platform, and **raw archives** only where a use case or regulation justifies the cost. Define retention per data class and document it.

#### Processing Paradigms

| Paradigm | Use |
| --- | --- |
| **Stream (event-time) processing** | Windowed KPIs, alarms, anomaly flags |
| **Batch processing** | Model training, reporting, large-scale joins |
| **Request/response** | Application queries and APIs |

For streaming calculations, use **event time** (the source timestamp) rather than arrival time, and tolerate **late and out-of-order data** with defined windows and a policy for revisions.

---

### Security Architecture

#### Principles

- **Defense in depth** with segmentation, authentication, encryption, monitoring, and patching.
- **IEC 62443** provides a framework: security levels, zones and conduits, and requirements for components, systems, and the secure development and operation lifecycle. NIST SP 800-82 offers complementary guidance for industrial control system security.
- **Least privilege** for users, services, and devices, with separate roles for read-only monitoring and for configuration.
- **Outbound-only connections** from the OT zone to a DMZ or cloud where possible, so no inbound ports are opened into the control network.

#### Network Segmentation Model

```mermaid
flowchart TD
    subgraph Z0["Zone: Field and Control (OT)"]
        F["Field devices"] --> C["PLCs and safety"]
    end
    subgraph Z1["Zone: Edge / Site Operations"]
        E["Edge gateway"]
        H["Site historian and HMI/SCADA"]
    end
    subgraph Z2["DMZ"]
        B["Broker / data hub / reverse proxy"]
    end
    subgraph Z3["Enterprise and Cloud"]
        P["Platform, MES, ERP, analytics"]
    end
    C <-->|"Conduit: restricted, allow-listed"| E
    E <--> H
    E -->|"Outbound, authenticated, encrypted"| B
    B <-->|"Conduit: firewall-controlled"| P
```

Each conduit is governed by firewall rules that permit only the required protocols, ports, and directions, and each zone has defined security requirements.

#### Identity, Keys, and Certificates

| Topic | Practice |
| --- | --- |
| **Device identity** | Unique per-device identity (certificate or hardware-backed key), not shared credentials |
| **Transport security** | TLS for MQTT, HTTPS, AMQP. OPC UA security mode Sign or SignAndEncrypt |
| **Certificate lifecycle** | Automated issuance, rotation, and revocation, with expiry monitoring (expired certificates are a frequent cause of silent outages) |
| **Secrets management** | No hard-coded credentials, and store secrets in a vault or protected store |
| **Authorization** | Per-topic or per-node access control, with write access (southbound commands) tightly restricted |
| **Time** | Synchronized clocks (NTP or PTP) because certificate validation and log correlation depend on time |

#### Command and Write-Back Governance

Southbound commands that change PLC behavior carry safety and quality risk. Recommended controls include a separate, narrowly scoped write path, an allow-list of writable parameters with range limits, validation in the PLC (never trust the sender), authenticated and audited requests, a two-step "request then confirm" pattern for sensitive changes, and a defined rollback. Safety functions must never be modifiable via IIoT interfaces.

#### Operational Security

Asset inventory, vulnerability and patch management (with a test environment, since controllers often cannot be patched on short notice), secure remote access with multifactor authentication and session recording, logging and monitoring of OT network traffic (passive monitoring tools exist for this), backup of configurations, and an incident response plan that includes OT-specific steps.

---

### Reliability, Time, and Delivery Semantics

| Concern | Guidance |
| --- | --- |
| **Time base** | Store UTC. Synchronize all devices with NTP, and use PTP (IEEE 1588) where sub-millisecond alignment is needed. Use the **source timestamp**. |
| **Clock quality** | Record whether a timestamp was assigned at the source, the gateway, or the broker, since they differ in accuracy |
| **Delivery** | At-least-once from source to platform, with idempotent receivers keyed on `(source_id, sequence)` |
| **Ordering** | Do not assume global ordering. Order by source timestamp per source, and handle late data explicitly |
| **Backpressure** | Rate-limit replay and apply bounded queues so a slow consumer does not collapse the producer |
| **High availability** | Redundant brokers, clustered storage, and redundant edge nodes where downtime is unacceptable. Test failover |
| **Graceful degradation** | Define behavior for WAN loss, broker loss, and platform loss, and rehearse it |
| **Health signals** | Heartbeats, birth/death messages, lag metrics, and queue depth, so "no data" is distinguishable from "disconnected" |

---

### Latency Budget and Sizing

A simple additive model helps decide where logic should run:

$$T_{loop} = T_{sense} + T_{scan} + T_{net} + T_{proc} + T_{act}$$

where $T_{sense}$ is sensor acquisition, $T_{scan}$ is PLC scan and I/O update, $T_{net}$ is network transit, $T_{proc}$ is processing, and $T_{act}$ is actuation. A function whose required loop time is below $T_{net}$ plus the processing time of a remote tier must run in the PLC or at the local edge. Cloud round trips commonly add tens to hundreds of milliseconds and are variable, so they suit supervisory and analytical functions only. [Inference: exact figures depend on the network path and provider, so measure on the actual link.]

Data volume estimates:

$$R_{data} = N_{tags} \times f_{pub} \times B_{msg}$$

with $N_{tags}$ the number of published tags, $f_{pub}$ the average publish rate per tag, and $B_{msg}$ the average encoded message size. Deadbanding and change-based publishing reduce $f_{pub}$ and therefore the bandwidth.

Buffer sizing for outage tolerance:

$$S_{buffer} = R_{data} \times T_{outage} \times (1 + m)$$

with $T_{outage}$ the longest outage to survive and $m$ a safety margin for overhead and bursts.

---

### Worked Example

**Scenario:** A site has 4 packaging lines. Each line has a gateway publishing 600 tags. After deadbanding, the average publish rate is 0.5 messages per second per tag. Each message averages 120 bytes including the topic and framing. The site must survive a 12-hour WAN outage with a 30% margin.

1. Tags published: $N_{tags} = 4 \times 600 = 2400$.
2. Message rate: $2400 \times 0.5 = 1200$ messages/s across the site.
3. Data rate: $R_{data} = 1200 \times 120 = 144{,}000$ B/s, which is about $144$ kB/s or roughly $1.15$ Mbit/s.
4. Hourly volume: $144{,}000 \times 3600 \approx 518.4$ MB/h.
5. Outage buffer: $S_{buffer} = 144{,}000 \times (12 \times 3600) \times 1.3 = 144{,}000 \times 43{,}200 \times 1.3 \approx 8.09 \times 10^{9}$ B, about **8.1 GB**.
6. Per gateway (four gateways, even split): about $2.0$ GB each.
7. Replay: if the uplink allows 5 Mbit/s of backlog replay on top of live traffic, the spare capacity is roughly $5 - 1.15 = 3.85$ Mbit/s, so draining the backlog of $8.09$ GB ($\approx 64.7$ Gbit) takes about $64{,}700 / 3.85 \approx 16{,}800$ s, around $4.7$ hours, assuming the stated link share is fully available.

**Interpretation:** the buffer is modest on modern storage, but the **replay time** (about 4.7 hours) shows why rate-limited, priority-aware replay matters: alarms and events should be sent first, and bulk telemetry afterward. If real-time dashboards need fresh data during recovery, live traffic must keep priority over the backlog.

**Output** (summary)

| Quantity | Value |
| --- | --- |
| Published tags | 2,400 |
| Message rate | 1,200 msg/s |
| Data rate | about 144 kB/s (about 1.15 Mbit/s) |
| 12 h buffer with 30% margin | about 8.1 GB total, about 2.0 GB per gateway |
| Backlog drain time at 5 Mbit/s link | about 4.7 hours |

---

### Example: PLC Publishing Interface

A common approach is for the PLC to expose a **structured, stable interface** (a user-defined type) that the edge reads, rather than exposing internal tags. The following Structured Text (IEC 61131-3) example is vendor-neutral. Syntax, system-time functions, and retentive declarations differ between platforms (CODESYS, TwinCAT, Siemens, Rockwell), so adapt and verify for the target runtime.

```iecst
TYPE ST_IIoT_Interface :
STRUCT
    // Identity and versioning
    uiSchemaVersion  : UINT := 1;
    ulSequence       : ULINT;      // increments on each published update (retentive)
    ulTimestampMs    : ULINT;      // UTC epoch ms, sampled at the source

    // State and metrics
    uiMachineState   : UINT;
    rSpeedUnitsMin   : REAL;
    udiGoodCount     : UDINT;
    udiRejectCount   : UDINT;
    rMotorTempC      : REAL;

    // Quality flags (TRUE = value trustworthy)
    bSpeedValid      : BOOL;
    bTempValid       : BOOL;

    // Events (one-scan pulses are latched until acknowledged by the edge)
    uiActiveFaultId  : UINT;
    bFaultNew        : BOOL;

    // Heartbeat for liveness detection
    uiHeartbeat      : UINT;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_IIoT_Publisher
VAR_INPUT
    ulNowMs     : ULINT;     // UTC epoch ms from platform system-time function
    bPublishDue : BOOL;      // pulse from a periodic timer (for example, every 1 s)
END_VAR
VAR_IN_OUT
    stIf        : ST_IIoT_Interface;
END_VAR
VAR
    bPrevPub    : BOOL;
END_VAR

// Increment sequence and stamp only when a consistent snapshot is taken
IF bPublishDue AND NOT bPrevPub THEN
    stIf.ulSequence    := stIf.ulSequence + 1;
    stIf.ulTimestampMs := ulNowMs;
    stIf.uiHeartbeat   := stIf.uiHeartbeat + 1;
END_IF
bPrevPub := bPublishDue;
```

Design notes:

- Group related values in one structure and read it as one block so the snapshot is **consistent** (values from the same instant). Separate reads can produce a torn view.
- Provide a **sequence number and heartbeat** so the edge can detect missed, duplicated, or stalled updates.
- Keep the interface **versioned** (`uiSchemaVersion`) so a change in the structure does not silently break consumers.
- Expose a **narrow, documented** interface instead of raw internal tags, which decouples control program changes from IIoT consumers.
- Handle writes through a separate, validated command interface, and the PLC must validate ranges and permissions itself.

---

### Deployment, Lifecycle, and Operations

| Concern | Practice |
| --- | --- |
| **Onboarding** | Template-driven provisioning of devices, topics, and dashboards from asset models, to avoid per-device manual configuration |
| **Configuration management** | Version-controlled configuration (infrastructure as code) for gateways, brokers, and mappings |
| **Software updates** | Staged rollouts (test, pilot line, fleet), signed artifacts, and rollback capability |
| **Observability** | Metrics (throughput, latency, queue depth), logs, and traces for the data path, plus dashboards and alerts on pipeline health |
| **Capacity management** | Track message rates, storage growth, and broker load, and plan scale-out |
| **Change control** | Tag mapping and model changes follow a controlled process, since a silent change can corrupt downstream KPIs |
| **Disaster recovery** | Backups of configurations and data, documented restore procedures, and periodic tests |
| **Documentation** | Data catalog, namespace conventions, and ownership per data domain |

#### Cloud, On-Premises, and Hybrid Trade-offs

| Aspect | Cloud | On-Premises | Hybrid |
| --- | --- | --- | --- |
| **Scalability** | High, elastic | Bounded by hardware | Elastic for analytics, local for control-adjacent |
| **Latency** | Variable, WAN-dependent | Low and predictable | Local for fast paths |
| **Data sovereignty / compliance** | Depends on region and provider | Full local control | Sensitive data local |
| **Operating effort** | Provider manages the platform | Plant manages everything | Split responsibilities |
| **Resilience to WAN loss** | Needs edge autonomy | Not affected | Edge autonomy required |
| **Cost model** | Operating expense, usage-based | Capital expense plus operations | Mixed |

The right balance depends on regulations, latency needs, existing skills, and cost. Many plants adopt hybrid designs.

---

### Design Best Practices

- **Keep control and safety local and independent** of IIoT connectivity. IIoT failure must not stop or endanger the process.
- **Define the information model and namespace first**, then choose protocols and tools. A consistent model is the highest-leverage decision.
- **Publish by exception with a heartbeat**, and carry source timestamps, quality flags, sequence numbers, and units.
- **Separate state, events, time series, and records**, and use the matching transport and storage settings for each.
- **Buffer at the edge** with durable queues, explicit overflow policies, and rate-limited replay.
- **Design for at-least-once delivery** with idempotent receivers.
- **Segment the network** into zones and conduits, use outbound-only connections where possible, and manage certificates and secrets actively.
- **Restrict and validate southbound writes**, with the PLC as the final authority.
- **Use standard models and companion specifications** where they exist before inventing custom ones.
- **Automate provisioning and configuration** with templates, so scaling does not multiply manual work.
- **Monitor the pipeline itself**, since silent data loss is the most damaging failure mode.
- **Plan for brownfield reality**: mixed vendors, legacy protocols, and controllers that cannot be changed. Use gateways and wrap legacy assets in modern interfaces.
- **Start with a use case and a measurable outcome**, then scale the architecture. Connecting everything without a purpose creates data and cost without value.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Placing closed-loop control or safety behind the cloud or WAN | Process depends on connectivity, safety risk | Keep control and safety in local controllers |
| Raw tag exposure without a semantic model | Unusable, brittle integrations | Asset-centric models and a governed namespace |
| Point-to-point integrations everywhere | Combinatorial sprawl, high maintenance | Brokered or UNS-style decoupling |
| Using arrival time instead of source time | Misaligned analytics, wrong KPIs | Source timestamps and event-time processing |
| Assuming exactly-once delivery | Duplicates or silent loss | At-least-once with idempotent receivers |
| No durable edge buffer | Data gaps during outages | Persistent store-and-forward with sizing |
| Unbounded replay after reconnection | Overloaded link or receiver | Rate-limited, priority-aware replay |
| Expired or unmanaged certificates | Sudden, hard-to-diagnose outages | Automated rotation and expiry monitoring |
| Shared credentials and open inbound ports | Wide attack surface | Per-device identity, outbound-only links, segmentation |
| Unvalidated write-back to the PLC | Unsafe or out-of-range parameters | Allow-lists, range checks in the PLC, audit |
| Stable-looking value mistaken for live data | Stale data trusted as current | Heartbeats, birth/death messages, quality flags |
| Publishing every tag at high rate | Bandwidth and storage cost explosion | Deadbands, change-based publishing, tiered retention |
| Ignoring clock synchronization | Log correlation and certificate failures | NTP or PTP monitoring |
| Treating a UNS broker as the historian | Lost history, no long-term analysis | Pair the broker with proper time-series storage |
| Pilot architecture that cannot scale | Rework at rollout | Template-driven provisioning, versioned models |
| Unversioned schemas | Silent consumer breakage | Schema versions and compatibility rules |
| Vendor lock-in through proprietary models | Costly migration | Open standards and abstraction layers |

### Testing and Validation

1. **Data fidelity test:** compare values at the source with values at the platform for known test signals, including units, scaling, and timestamps.
2. **Latency measurement:** measure end-to-end latency per layer under normal and peak load, and confirm that the budget supports each use case.
3. **Outage and recovery test:** disconnect the WAN and broker, generate data, restore, and confirm no loss, no duplicates, correct ordering by source time, and controlled replay.
4. **Duplicate-delivery test:** replay the same messages and confirm idempotent handling.
5. **Failover test:** fail a broker node, edge node, and storage node, and confirm recovery time and data continuity.
6. **Time-sync test:** introduce clock offsets and confirm detection, and confirm certificate and log behavior.
7. **Security test:** verify segmentation with port scans and firewall rule review, test certificate expiry and revocation handling, attempt unauthorized publishes and writes, and review logs for visibility.
8. **Write-back test:** send out-of-range, unauthorized, and malformed commands, and confirm the PLC rejects them and the events are audited.
9. **Load and scale test:** ramp tag counts and message rates beyond the expected maximum, and observe broker, edge, and storage behavior.
10. **Schema evolution test:** deploy a new interface version and confirm that old consumers keep working or fail safely.
11. **Degradation test:** confirm that the plant continues to operate with local HMI, control, and safety when every higher tier is unavailable.
12. **Reconciliation:** compare counts and totals across tiers (PLC counters, edge, platform) to detect loss or double counting.

A useful consistency check across any hop:

$$N_{published} = N_{received} - N_{duplicates} + N_{lost}$$

Tracking sequence numbers per source lets the receiver compute $N_{lost}$ (gaps) and $N_{duplicates}$ and alert on both.

### Behavior Variability

Behavior varies by platform and vendor, including PLC communication resources and supported protocols, OPC UA and MQTT feature sets and versions, Sparkplug and PubSub support, broker clustering and persistence semantics, container runtime capabilities on edge hardware, time-synchronization accuracy, and cloud provider services and limits. Standards and specifications evolve, and some (such as TSN profiles, OPC UA PubSub, and Asset Administration Shell tooling) have varying maturity across vendors. Latency, bandwidth, and storage figures in this material are illustrative. Validate every pattern on the target hardware, network, and security policy before production use.

**Conclusion**

A sound IIoT architecture separates concerns into layers: deterministic **control and safety** stay in the PLC, **edge** nodes translate, filter, buffer, and secure the data boundary, a decoupled **messaging layer** with a governed namespace distributes information, and a **data platform** stores and analyzes it for applications. Success depends less on any one technology than on consistent information models, trustworthy timestamps and quality flags, resilient delivery semantics, structured security (zones, conduits, identity, and certificate management), and controlled write-back. Design for local autonomy and graceful degradation, monitor the data pipeline itself, and tie each architectural choice to a concrete use case that can be measured and validated.

**Related Topics**

- OPC UA information modeling and companion specifications
- MQTT and Sparkplug B topic design, QoS, and broker clustering
- Unified Namespace design and governance
- Edge computing platforms, container orchestration, and remote device management
- Industrial protocols and gateway design (Modbus, PROFINET, EtherNet/IP)
- Time-Sensitive Networking (TSN) and OPC UA PubSub
- Asset Administration Shell and digital twin modeling
- Time-series databases, historians, and stream processing
- IEC 62443 zones, conduits, and secure remote access
- Certificate management and public key infrastructure for OT
- Store-and-forward design and data quality handling
- Edge AI inference, model deployment, and drift monitoring
- Predictive maintenance data pipelines
- ISA-95 integration between control and MES layers
- Observability and monitoring of industrial data pipelines