## Role of PLCs in the Industrial Internet of Things


### Overview

The Industrial Internet of Things (IIoT) extends traditional automation architectures by connecting field-level devices, controllers, and process data to cloud, edge, and enterprise analytics platforms. PLCs, historically closed-loop deterministic controllers operating in isolation within the Purdue Model's lower levels, now serve as both the real-time control engine and a primary data source feeding IIoT platforms. This document covers how PLCs function within IIoT architectures, the integration patterns used, and the technical and security implications of this expanded role.

### PLCs' Traditional Role vs. Their IIoT-Extended Role

**Key Points**

- **Traditional role**: Deterministic, cyclic execution of control logic (scan cycle) reading inputs, executing logic, and writing outputs, with communication limited to HMIs, SCADA, and peer PLCs within the control network.
- **IIoT-extended role**: The PLC remains the deterministic real-time control engine, but its process data is now also replicated outward — via edge gateways, OPC UA servers, or direct cloud connectors — to platforms performing analytics, predictive maintenance, and enterprise-level visibility, without altering the PLC's core control responsibility.
- **Separation of concerns principle**: Best-practice IIoT architectures keep the PLC's real-time control function isolated from IIoT connectivity components — the PLC does not typically publish directly to the cloud; an intermediary edge device or gateway performs protocol translation and secure outward communication.

### IIoT Integration Architecture Patterns

#### 1. Edge Gateway Pattern

- A dedicated edge computing device (industrial PC, edge gateway appliance) polls the PLC via a standard industrial protocol (Modbus TCP, EtherNet/IP, OPC UA, S7 protocol) and republishes the data using an IIoT-friendly protocol (MQTT, AMQP, HTTPS/REST) to a cloud or on-premises platform.
- This pattern preserves the PLC's isolation from direct external connectivity — the PLC only communicates with the local edge gateway using its native protocol.

#### 2. Native OPC UA Server on the PLC

- Modern PLC platforms (Siemens S7-1500 with integrated OPC UA server, Rockwell CompactLogix/ControlLogix with native support via added services, Beckhoff TwinCAT) can expose an OPC UA server directly, allowing IIoT platforms and edge gateways to subscribe to structured, semantically-described data without a separate protocol-translation layer.
- OPC UA's information modeling (companion specifications, structured address space) allows richer context (units, data types, hierarchical asset structure) than raw register-based protocols like Modbus.

#### 3. MQTT Sparkplug B Pattern

- Sparkplug B is a specification built on top of MQTT, defining a standardized payload format and topic namespace specifically for industrial telemetry, including birth/death certificates for device state tracking.
- PLCs typically do not natively speak MQTT; an edge gateway or a PLC's dedicated communication module (where a vendor offers one) bridges the PLC's native protocol to Sparkplug B-compliant MQTT messages for publication to an MQTT broker.
- [Unverified] Native MQTT/Sparkplug B support directly embedded in a PLC's CPU firmware (rather than via an added communication module or external gateway) varies by vendor and product generation; verify against the specific CPU's current firmware and hardware capability documentation.

#### 4. Direct Cloud Connector Modules

- Some vendors offer add-on communication modules or firmware features enabling a controller to connect directly to a specific cloud IoT platform (e.g., modules supporting direct integration with major cloud IoT hubs).
- This reduces architectural complexity but increases the PLC's direct network exposure and ties the control system to a specific cloud vendor's connectivity model, which is a security and architectural trade-off worth evaluating against the edge gateway pattern.

### Data Flow Architecture Diagram

```mermaid
flowchart TD
    subgraph Field["Field / Control Level"]
        SENSOR["Sensors / Actuators"]
        PLC["PLC - Deterministic Control"]
    end
    subgraph Edge["Edge Layer"]
        GW["Edge Gateway - Protocol Translation"]
        OPCUA["OPC UA Server"]
    end
    subgraph Cloud["Cloud / Enterprise Layer"]
        BROKER["MQTT Broker / IIoT Platform"]
        ANALYTICS["Analytics, Predictive Maintenance, Dashboards"]
        ERP["ERP / MES Integration"]
    end

    SENSOR --> PLC
    PLC -->|"Native protocol: Modbus, EtherNet/IP, S7"| GW
    PLC -->|"OPC UA subscribe"| OPCUA
    GW -->|"Sparkplug B / MQTT"| BROKER
    OPCUA --> BROKER
    BROKER --> ANALYTICS
    ANALYTICS --> ERP
```

### Key Technical Considerations

#### Determinism Preservation

- The PLC's scan cycle and real-time control loop must not be degraded by IIoT data collection overhead — polling frequency and payload size for IIoT reporting are typically decoupled from the control loop's own I/O scan rate, often handled by a separate communication task or the edge gateway's independent polling cycle rather than embedded directly in time-critical control logic.

#### Data Contextualization

- Raw PLC register/tag values lack inherent business context; IIoT architectures typically apply a semantic/information model (ISA-95 equipment hierarchy, OPC UA companion specifications, or a custom namespace) at the edge or platform layer to map raw tags to meaningful asset and process context before analytics consumption.

#### Time Synchronization

- Accurate timestamping across distributed IIoT data sources (multiple PLCs, edge gateways, sensors) typically relies on network time protocols (NTP, or IEEE 1588 Precision Time Protocol for tighter synchronization) to ensure analytics platforms can correctly correlate events across the process.

#### Bandwidth and Store-and-Forward

- Edge gateways commonly implement local buffering/store-and-forward logic to handle intermittent connectivity to the cloud without losing data continuity, since industrial network links to remote or cloud endpoints may be less reliable than the local control network.

### Security Implications of IIoT Integration

**Key Points**

- **Expanded attack surface**: Every new IIoT integration point (edge gateway, OPC UA server, cloud connector) is a potential entry point back toward the control network if not properly isolated and secured.
- **Unidirectional data flow enforcement**: Best practice restricts IIoT data flow to be outbound-only from the control network (PLC/edge gateway to cloud), using firewall rules, unidirectional gateways/data diodes, or protocol-level read-only configurations, to prevent inbound commands from IIoT platforms directly reaching the PLC.
- **OPC UA security configuration**: OPC UA supports certificate-based authentication and message signing/encryption, but these must be explicitly configured — a default or permissive OPC UA server configuration can expose read/write access to PLC data without adequate authentication.
- **Edge gateway hardening**: Since the edge gateway bridges OT and IIoT/cloud networks, it becomes a high-value target requiring the same hardening rigor (patching, access control, network segmentation) as any DMZ-positioned asset, consistent with IEC 62443 zone/conduit principles.
- **Cloud connector credential management**: API keys, device certificates, or connection strings used by direct cloud connector modules must be securely provisioned and rotated, since compromise of these credentials could allow an attacker to inject false telemetry or, in poorly designed architectures, issue commands back toward the control network.

### Example: OPC UA Tag Exposure Configuration (Conceptual, Siemens S7-1500)

```plaintext
1. Enable OPC UA server under CPU properties > OPC UA > Server.
2. Define the security policy: select "Basic256Sha256" (or current vendor-recommended policy) 
   rather than "None," and require certificate-based authentication.
3. In the OPC UA server's exposed node set, explicitly select only the data blocks/tags 
   intended for external consumption — avoid exposing the full symbol table by default.
4. Set access level per exposed node to "Read Only" for telemetry tags unless a specific, 
   justified use case requires external write access.
5. Configure the edge gateway or IIoT platform's OPC UA client with the corresponding 
   client certificate, trusted by the PLC's OPC UA server certificate store.
```

### IIoT Integration and the Purdue Model / IEC 62443

- IIoT connectivity is typically positioned as a conduit crossing from the control zone (Level 1/2) through the DMZ (Level 3.5) to the enterprise/cloud zone, requiring the same zone/conduit risk assessment as any other Purdue-model boundary crossing.
- The edge gateway or OPC UA server effectively becomes a new "zone boundary" component requiring its own SL-Target assignment under IEC 62443-3-2 methodology, rather than being treated as an informal bolt-on outside the security architecture.

### Common Pitfalls

- **Key Points**
  - Allowing an IIoT edge gateway or cloud connector bidirectional write access to the PLC without a justified operational need, expanding the attack surface unnecessarily.
  - Deploying OPC UA servers with security policy set to "None" for ease of initial setup and never hardening it before production use.
  - Treating IIoT data collection as functionally equivalent to control-loop communication and inadvertently introducing polling loads that affect PLC scan-cycle performance.
  - Failing to apply IEC 62443 zone/conduit risk assessment to new IIoT integration points, leaving them outside the facility's formal security architecture and asset inventory.
  - Relying solely on network obscurity for a direct cloud connector module's exposed endpoint, rather than proper certificate-based authentication and encryption.

### Related Topics

- IEC 62443 Overview
- Common ICS Vulnerabilities and Attack Vectors
- OPC UA Architecture and Security Model
- Edge Computing Architectures in Industrial Automation
- MQTT and Sparkplug B for Industrial Telemetry
- Predictive Maintenance Using PLC and Sensor Data
- Industrial Network Segmentation and the Purdue Model