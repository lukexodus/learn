## Internet of Things and Smart Manufacturing


### Definition and Scope

The Internet of Things (IoT) refers to networks of physical devices — sensors, actuators, machines, and equipment — embedded with the ability to collect and transmit data, enabling real-time visibility into physical-world conditions that traditional ERP/MRP systems, which historically operate on manually-entered or batch-transactional data, could not natively capture. Smart manufacturing is the application of IoT (along with the analytics, AI, and automation capabilities discussed elsewhere in this chapter) specifically to production environments — connecting machines, work centers, and material flows to generate a continuous, granular data stream that can inform and, increasingly, directly drive MRP and shop-floor execution decisions.

This topic connects directly to several earlier entries: the event streaming architecture (Real Time Analytics and Event Streaming) is the typical data backbone for IoT telemetry; predictive maintenance (Artificial Intelligence and Machine Learning in ERP) depends on IoT sensor data as its primary input; and agentic automation (Generative AI Copilots and Agentic Automation) increasingly acts on IoT-derived signals as a trigger for autonomous workflows.

### The IoT-to-MRP Data Flow

```mermaid
flowchart LR
    subgraph Shopfloor["Shop Floor / Physical Layer"]
        Sensor1[Machine Sensors:<br/>Vibration, Temperature, Cycle Count]
        Sensor2[Material Flow Sensors:<br/>RFID, Barcode Scanners]
        PLC[PLCs / Machine Controllers]
    end

    subgraph Edge["Edge Layer"]
        Gateway[IoT Gateway:<br/>Protocol Translation,<br/>Local Aggregation]
    end

    subgraph Cloud["Cloud/Platform Layer"]
        Broker[Message Broker /<br/>Event Stream]
        TimeSeries[(Time-Series Database)]
        MLModel[Predictive Models]
    end

    subgraph ERPMRP["ERP/MRP System"]
        WorkOrder[Work Order Status]
        MRP[MRP Engine]
        Inventory[(Inventory Records)]
    end

    Sensor1 --> PLC
    Sensor2 --> PLC
    PLC --> Gateway
    Gateway --> Broker
    Broker --> TimeSeries
    Broker --> MLModel
    MLModel -->|failure predictions| WorkOrder
    Broker -->|material consumption events| Inventory
    Broker -->|machine status| WorkOrder
    WorkOrder --> MRP
    Inventory --> MRP
```

### Core IoT Architecture Components for Manufacturing

**1. Sensors and Devices**: Physical instrumentation capturing machine and process data — vibration sensors, temperature/humidity sensors, current/power draw monitors, optical/vision systems, RFID tags, and barcode scanners for material tracking. Sensor selection depends on the specific failure modes or process parameters relevant to the equipment and product involved.

**2. Edge Computing Layer**: Local processing (often on a gateway device or embedded compute) that aggregates, filters, and sometimes pre-processes sensor data before transmission to the cloud/central system — reducing bandwidth requirements and enabling lower-latency local responses (e.g., an immediate machine shutoff on an anomalous vibration reading, which cannot wait for a round-trip to a cloud service) than a fully cloud-dependent architecture would allow.

**3. Connectivity/Protocols**: Industrial IoT commonly uses protocols distinct from standard web/application protocols — MQTT (lightweight publish-subscribe messaging well-suited to constrained devices and intermittent connectivity), OPC-UA (a standard specifically designed for industrial automation interoperability, common for machine-to-system communication), and Modbus (a longstanding industrial protocol still common with older equipment). A gateway or middleware layer often translates between these industrial protocols and the standard web/messaging protocols (HTTP, Kafka, AMQP) used by the rest of the software stack.

**4. Time-Series Data Storage**: Sensor data is fundamentally time-series in nature (a continuous stream of timestamped readings), which general-purpose relational databases handle less efficiently at scale than purpose-built time-series databases (InfluxDB, TimescaleDB — the latter being a PostgreSQL extension, relevant for organizations already standardized on PostgreSQL) or the real-time OLAP stores discussed under Real Time Analytics and Event Streaming.

**5. Integration with ERP/MRP Core**: The critical architectural link — IoT data must ultimately connect to the MRP system's core entities (work orders, inventory records, equipment/work-center master data) to actually influence planning and execution, rather than remaining an isolated monitoring dashboard disconnected from operational decision-making.

### Representative Smart Manufacturing Use Cases

**1. Real-Time Work-in-Process (WIP) Tracking**: RFID or barcode-based tracking of materials and sub-assemblies as they move through production, providing real-time (rather than end-of-shift manually reported) visibility into work order progress — directly feeding the real-time operational dashboards discussed under Real Time Analytics and Event Streaming.

**2. Automated Material Consumption Recording**: Sensor or scan-triggered automatic recording of material consumption against a work order as it physically occurs, reducing both the labor of manual transaction entry and the data-quality gap between physical reality and system records that manual, batch-entered consumption reporting tends to accumulate.

**3. Predictive Maintenance (extending the AI/ML entry)**: IoT sensor streams (vibration, temperature, acoustic signatures) feed the predictive maintenance models discussed under Artificial Intelligence and Machine Learning in ERP — IoT is specifically the data-acquisition layer that makes predictive (rather than purely calendar-based or reactive) maintenance possible at all.

**4. Machine Utilization and OEE (Overall Equipment Effectiveness) Measurement**: Automated capture of machine run/idle/down states enables continuous OEE calculation (availability × performance × quality) without manual shop-floor data collection, directly feeding the work-center utilization metrics referenced under Self Service Analytics and Data Democratization.

**5. Quality Control Integration**: Vision systems or in-line sensors detecting defects in real time, triggering immediate work order holds or quality-review workflows rather than defects being discovered only at a later inspection stage — reducing the cost and material waste of continuing to produce against a defective process before detection.

**6. Closed-Loop Autonomous Response**: Combining IoT telemetry with the agentic automation patterns discussed in the previous entry — e.g., a detected equipment anomaly autonomously triggering a maintenance work order, adjusting production schedule to route around the affected work center, and notifying affected downstream orders, without waiting for a human to notice the sensor alert and manually coordinate the response.

### Architectural Considerations Specific to Manufacturing IoT

**Data volume and velocity**: Industrial sensor networks can generate substantially higher data volume and velocity than typical transactional ERP data (e.g., a vibration sensor sampling at high frequency generates orders of magnitude more data points than a transactional purchase order stream) — this has direct implications for the streaming architecture design discussed under Real Time Analytics and Event Streaming, often justifying edge-level aggregation/filtering (transmitting summarized or anomaly-flagged data rather than every raw reading) to keep central infrastructure load manageable.

**Network reliability in industrial environments**: Shop-floor network connectivity is not always as reliable as office/data-center networking — physical environment factors (electromagnetic interference, physical layout) and legacy equipment with limited native connectivity require architectural tolerance for intermittent connectivity, typically via edge-level local buffering/queuing that syncs to the central system once connectivity is restored, rather than assuming constant connectivity as a given.

**Legacy equipment integration**: Not all manufacturing equipment, particularly older machinery, has native IoT connectivity; retrofitting older equipment with add-on sensors and gateway devices to bridge legacy machines into a modern IoT architecture is a common and often necessary practical step, distinct from IoT strategy for newly-purchased equipment with connectivity built in from the factory.

**Security of operational technology (OT) networks**: Industrial control systems and OT networks have historically been physically or logically isolated ("air-gapped") from IT networks partly for security reasons; connecting them to IoT/cloud infrastructure for data collection purposes introduces new attack surface that requires deliberate security architecture (network segmentation between OT and IT domains, careful control of what data flows in which direction) — extending the shared responsibility and security considerations discussed under Cloud Security and the Shared Responsibility Model into a domain (physical equipment safety and availability) where a security incident can have direct physical-world consequences, not just data confidentiality/integrity impact.

### Integrating IoT Data into MRP Decision-Making

The architectural principle connecting this entry back to the MRP core: IoT data is only valuable to planning if it actually changes what the MRP engine calculates or recommends, not merely displayed on a monitoring dashboard disconnected from planning logic. Concrete integration points include:

- **Equipment availability feeding capacity planning**: Real-time or predicted equipment downtime (from predictive maintenance models) should adjust available capacity in capacity requirements planning, rather than capacity planning assuming static, nominal equipment availability regardless of current machine health signals.
- **Automated inventory adjustment from consumption sensors**: Material consumption events captured via IoT sensors should flow into inventory records with the same rigor as manually-entered transactions, maintaining the accuracy of on-hand quantities the MRP net-requirements calculation depends on.
- **Quality hold events blocking downstream planning**: A quality-control IoT event flagging a defect should be capable of triggering an automated work order hold, preventing MRP from planning further downstream consumption of potentially defective output.

### Common Anti-Patterns

- **IoT deployment without an MRP integration plan**: Building an IoT monitoring/dashboard capability that generates genuinely useful real-time visibility but was never architected to actually feed back into MRP planning logic, leaving the investment as an isolated observability tool rather than a planning input.
- **No edge-level filtering for high-frequency sensor data**: Streaming every raw sensor reading to central infrastructure without edge-level aggregation or anomaly-based filtering, creating unnecessary bandwidth and storage cost for a manufacturing environment where most raw readings carry limited independent decision-relevant information.
- **Treating OT network security as equivalent to standard IT security**: Applying generic IT security patterns to OT/industrial control system connectivity without recognizing that OT security incidents can have direct physical safety and production-continuity consequences distinct from typical IT data-breach concerns, warranting specific OT security expertise rather than assuming standard IT security practice transfers directly.
- **Ignoring legacy equipment connectivity gaps**: Planning a smart manufacturing initiative assuming universal native equipment connectivity, without accounting for the retrofit effort required for existing legacy machinery that lacks built-in IoT capability.
- **No tolerance for intermittent shop-floor connectivity**: Architecting IoT data pipelines that assume constant, reliable connectivity, without edge-level buffering to handle the network interruptions that are more common in industrial environments than in typical office/data-center networking.

**Related Topics**

- Edge Computing Architecture for Industrial IoT
- OT/IT Network Segmentation and Industrial Control System Security
- Time-Series Database Selection for High-Volume Sensor Data
- OEE (Overall Equipment Effectiveness) Calculation and Real-Time Measurement
- MQTT and OPC-UA Protocol Fundamentals for Industrial Connectivity
- Closed-Loop Automation: From Sensor Signal to Autonomous MRP Response