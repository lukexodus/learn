## IT and OT Convergence


### Introduction and Definitions

**Information Technology (IT)** is the set of systems used to store, process, move, and protect business data: enterprise servers, corporate networks, databases, productivity software, cloud services, and the policies that govern them.

**Operational Technology (OT)** is the hardware and software that monitors or directly controls physical equipment, processes, and events. Typical OT assets include:

- **PLC (Programmable Logic Controller):** a ruggedized, deterministic controller that runs control logic in a repeating scan cycle.
- **DCS (Distributed Control System):** a control architecture for continuous or batch processes, common in chemicals, oil and gas, and power.
- **SCADA (Supervisory Control and Data Acquisition):** software and communications infrastructure for supervising geographically distributed assets.
- **HMI (Human-Machine Interface):** the operator display for viewing and commanding a process.
- **RTU (Remote Terminal Unit):** a field device that collects telemetry and executes commands at remote sites.
- **SIS (Safety Instrumented System):** an independent system that brings a process to a safe state when hazardous conditions are detected.

**IT/OT convergence** is the progressive integration of IT systems and OT systems. It covers shared network infrastructure, shared protocols, shared data platforms, shared security controls, and shared organizational governance. The goal is to turn plant-floor data into business and engineering value while preserving safety, availability, and deterministic control.

**Key Points**

- Convergence is not "making OT behave like IT." It is a controlled integration in which each domain keeps the properties it depends on.
- The four dimensions of convergence are network, data, security, and organization.
- OT priorities are safety, availability, and integrity (often written AIC). IT traditionally prioritizes confidentiality, integrity, and availability (CIA).
- Segmentation, usually based on the Purdue Model and IEC 62443 zones and conduits, is the foundation of a safe converged architecture.
- Open, IP-based protocols such as OPC UA and MQTT are the main enablers of data convergence.

### Drivers of Convergence

| Driver | Description |
| --- | --- |
| Industry 4.0 / IIoT | Connected sensors, drives, and machines generate data that analytics platforms can use. |
| Operational efficiency | Predictive maintenance, energy optimization, and OEE (Overall Equipment Effectiveness) improvement need plant data in enterprise tools. |
| Supply-chain agility | ERP and MES integration enables real-time scheduling, traceability, and inventory accuracy. |
| Ethernet adoption | Fieldbus technologies have largely migrated to Ethernet-based protocols (PROFINET, EtherNet/IP, EtherCAT, Modbus TCP). |
| Remote operations | Remote monitoring, vendor support, and distributed workforces require secure remote access. |
| Regulation and compliance | Frameworks such as IEC 62443, NIST SP 800-82, NERC CIP, and the EU NIS2 Directive push for unified risk management. |
| Cloud and edge computing | Scalable storage and compute for historian data, machine learning, and digital twins. |
| Cost consolidation | Shared network infrastructure and standardized tooling reduce duplicated engineering. |

### Comparing IT and OT

The table below describes typical characteristics. Actual values vary by industry, site, and vendor.

| Attribute | Typical IT | Typical OT |
| --- | --- | --- |
| Primary priority | Confidentiality, then integrity, then availability | Safety, availability, integrity, then confidentiality |
| Impact of failure | Data loss, financial or reputational damage | Physical harm, environmental release, equipment damage, production loss |
| Asset lifecycle | 3 to 5 years | 15 to 30+ years |
| Patching | Frequent, automated, often immediate | Scheduled during outages; vendor validation required |
| Availability | Reboots and maintenance windows tolerated | Continuous 24/7 operation expected |
| Timing | Best-effort; latency tolerant | Deterministic; bounded latency and jitter |
| Protocols | TCP/IP, HTTP(S), TLS, SMB, SQL | Modbus, PROFINET, EtherNet/IP, EtherCAT, DNP3, OPC UA, IEC 61850 |
| Operating systems | Current mainstream OS versions | Embedded RTOS, legacy Windows, proprietary firmware |
| Security tooling | Endpoint agents, active scanning, SIEM | Passive monitoring, allow-listing, network-based controls |
| Ownership | CIO / CISO organization | Operations, engineering, and maintenance |
| Change management | ITIL-style change control | Management of Change (MOC) tied to process safety |
| Vendor relationship | Short-term, replaceable | Long-term, system-integrator and OEM dependent |

### Dimensions of Convergence

| Dimension | What Converges | Examples |
| --- | --- | --- |
| Network | Physical and logical infrastructure, addressing, switching, wireless | Industrial Ethernet on managed switches, TSN, private 5G, VLAN/VRF segmentation |
| Data | Formats, models, and flows between shop floor and enterprise | OPC UA information models, MQTT with Sparkplug B, historian-to-cloud pipelines |
| Security | Policies, monitoring, identity, incident response | IEC 62443 zones/conduits, OT-aware IDS, federated identity, joint SOC |
| Organization | People, processes, governance, skills | Joint IT/OT steering committee, shared asset inventory, cross-training |

### Reference Architectures

#### Purdue Model

The **Purdue Enterprise Reference Architecture (PERA)**, commonly called the **Purdue Model**, is a layered functional hierarchy for industrial control systems. It organizes devices and systems into levels and was adopted widely in ISA-95 and in IEC 62443 guidance. A **Level 3.5 Industrial DMZ (IDMZ)** is conventionally inserted between the OT and IT domains.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 440" width="100%" role="img" aria-labelledby="purdueTitle">
<title id="purdueTitle">Purdue Reference Model and Industrial DMZ (svg_diagram)</title>
<rect x="0" y="0" width="740" height="440" fill="#ffffff" />
<text x="370" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Purdue Reference Model and Industrial DMZ (svg_diagram)</text>
<rect x="10" y="36" width="125" height="96" fill="#1d4ed8" />
<text x="72" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">IT Domain</text>
<rect x="10" y="140" width="125" height="44" fill="#b45309" />
<text x="72" y="167" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">Boundary</text>
<rect x="10" y="192" width="125" height="200" fill="#15803d" />
<text x="72" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">OT Domain</text>
<rect x="150" y="36" width="570" height="44" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="162" y="55" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 5 - Enterprise Network</text>
<text x="162" y="72" font-family="Arial, sans-serif" font-size="11" fill="#222222">Corporate IT, email, cloud services, enterprise analytics</text>
<rect x="150" y="88" width="570" height="44" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="162" y="107" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 4 - Site Business Planning and Logistics</text>
<text x="162" y="124" font-family="Arial, sans-serif" font-size="11" fill="#222222">ERP, supply chain, production scheduling, business intelligence</text>
<rect x="150" y="140" width="570" height="44" fill="#fef3c7" stroke="#b45309" stroke-width="2" stroke-dasharray="6 3" />
<text x="162" y="159" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 3.5 - Industrial DMZ (IDMZ)</text>
<text x="162" y="176" font-family="Arial, sans-serif" font-size="11" fill="#222222">Brokers, historian replicas, jump hosts, patch relays, firewalls</text>
<rect x="150" y="192" width="570" height="44" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="162" y="211" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 3 - Site Operations</text>
<text x="162" y="228" font-family="Arial, sans-serif" font-size="11" fill="#222222">MES, historian, batch management, engineering workstations</text>
<rect x="150" y="244" width="570" height="44" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="162" y="263" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 2 - Area Supervisory Control</text>
<text x="162" y="280" font-family="Arial, sans-serif" font-size="11" fill="#222222">HMI, SCADA servers, alarm management</text>
<rect x="150" y="296" width="570" height="44" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="162" y="315" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 1 - Basic Control</text>
<text x="162" y="332" font-family="Arial, sans-serif" font-size="11" fill="#222222">PLCs, DCS controllers, RTUs, safety controllers</text>
<rect x="150" y="348" width="570" height="44" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="162" y="367" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 0 - Physical Process</text>
<text x="162" y="384" font-family="Arial, sans-serif" font-size="11" fill="#222222">Sensors, actuators, drives, instruments</text>
<text x="370" y="414" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Conduits between levels are controlled by firewalls or gateways.</text>
<text x="370" y="430" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">IT and OT exchange data through the DMZ rather than by direct connections.</text>
</svg>

**Key Points**

- Direct communication between Level 4/5 and Levels 0 to 2 is generally avoided.
- The IDMZ hosts intermediary services (brokers, replicas, jump hosts) so that no session traverses the boundary end to end.
- Modern architectures (cloud, IIoT, flat Ethernet) stress the strict layering. The Purdue Model is best treated as a logical segmentation guide rather than a literal wiring diagram.

#### ISA-95 / IEC 62264

**ISA-95** (adopted internationally as **IEC 62264**) defines the interface between enterprise business systems and manufacturing control systems. It defines functional levels 0 to 4, object models (equipment, material, personnel, and production schedules), and operations management activities such as production, maintenance, quality, and inventory. In converged architectures, ISA-95 provides the naming hierarchy (Enterprise, Site, Area, Line, Cell) used to structure data models and topic namespaces.

#### IEC 62443 Zones and Conduits

**IEC 62443** is a series of standards for the security of Industrial Automation and Control Systems (IACS). Its central modeling concepts are:

- **Zone:** a grouping of assets that share common security requirements.
- **Conduit:** a communication path between zones, and the place where security controls are enforced.
- **Security Level (SL):** a target or achieved level of protection.

| SL | Protects Against |
| --- | --- |
| SL 1 | Casual or coincidental violation |
| SL 2 | Intentional violation using simple means, low resources, generic skills, low motivation |
| SL 3 | Intentional violation using sophisticated means, moderate resources, IACS-specific skills, moderate motivation |
| SL 4 | Intentional violation using sophisticated means, extended resources, IACS-specific skills, high motivation |

The standard defines seven **Foundational Requirements (FR)**:

1. Identification and authentication control
2. Use control
3. System integrity
4. Data confidentiality
5. Restricted data flow
6. Timely response to events
7. Resource availability

#### NAMUR Open Architecture (NOA)

**NAMUR** is an international user association for automation in the process industries. **NAMUR Open Architecture (NOA)** adds a secondary data path for **Monitoring and Optimization (M+O)** alongside the **core automation** (the control loop). Data flows from the core to M+O through a one-way gateway, and any write-back from M+O passes through a verification step. The core control path is not disturbed, which makes NOA a good fit for brownfield plants.

#### Unified Namespace (UNS)

A **Unified Namespace** is an architectural pattern in which every system publishes its current state and events to a central message broker. The broker uses a hierarchical topic structure, often derived from ISA-95. Consumers subscribe to the data they need instead of building point-to-point integrations, which turns an integration problem of order $n^2$ into one of order $n$.

$$\text{Point-to-point links} = \frac{n(n-1)}{2} \qquad \text{vs.} \qquad \text{Hub-and-spoke links} = n$$

For $n = 20$ systems, point-to-point integration can require up to $190$ interfaces, versus $20$ connections to a central broker.

Example UNS topic hierarchy:

```text
acme/dallas/packaging/line2/filler01/temperature
acme/dallas/packaging/line2/filler01/state
acme/dallas/packaging/line2/oee
```

```mermaid
flowchart TB
    subgraph IT["IT Domain - Levels 4 and 5"]
        ERP["ERP / Business Applications"]
        CLOUD["Cloud Analytics / Data Lake"]
    end
    subgraph DMZ["Industrial DMZ - Level 3.5"]
        BRK["MQTT Broker / Unified Namespace"]
        HISTR["Historian Replica"]
        JMP["Remote Access Jump Host"]
        FW1["Firewall IT-DMZ"]
        FW2["Firewall DMZ-OT"]
    end
    subgraph OT["OT Domain - Levels 0 to 3"]
        MES["MES / Historian"]
        SCADA["SCADA / HMI"]
        PLC["PLC / DCS Controllers"]
        FIELD["Sensors / Actuators / Drives"]
    end
    FIELD <--> PLC
    PLC <--> SCADA
    SCADA --> MES
    MES -->|"OT-initiated outbound"| FW2
    FW2 --> BRK
    FW2 --> HISTR
    BRK --> FW1
    HISTR --> FW1
    FW1 --> ERP
    FW1 --> CLOUD
    ERP -.->|"Approved requests only"| JMP
    JMP -.-> FW2
```

### Protocol Landscape

Convergence is driven by the shift of industrial communication onto Ethernet and IP. Industrial protocols fall into several families.

| Protocol | Family / Standard | Transport and Typical Port or EtherType | Typical Use | Security Notes |
| --- | --- | --- | --- | --- |
| Modbus TCP | Modbus Organization | TCP 502 | Simple device and PLC register access | No native authentication or encryption in the base protocol |
| EtherNet/IP (CIP) | ODVA | TCP 44818 (explicit), UDP 2222 (implicit I/O), UDP 44818 | Discrete and process control | CIP Security adds authentication and encryption |
| PROFINET | PI (PROFIBUS and PROFINET International) | Layer 2 RT (EtherType 0x8892) plus UDP/TCP for non-real-time | Factory and process automation | Security classes defined by PI |
| EtherCAT | ETG | EtherType 0x88A4 | High-speed motion control | Typically confined to a machine-level network |
| OPC UA | IEC 62541 | opc.tcp (default 4840), HTTPS, PubSub over UDP/MQTT/AMQP | Vendor-neutral data exchange | Built-in X.509 authentication, signing, and encryption |
| MQTT | OASIS / ISO/IEC 20922 | TCP 1883, TLS 8883 | Lightweight publish/subscribe for IIoT | TLS and broker access control are required |
| Sparkplug B | Eclipse Foundation | Over MQTT | Industrial payload and state management on MQTT | Inherits MQTT security |
| AMQP | ISO/IEC 19464 | TCP 5672, TLS 5671 | Enterprise messaging | TLS and SASL supported |
| DNP3 | IEEE 1815 | TCP/UDP 20000 | Utilities and SCADA | Secure Authentication extensions exist |
| IEC 60870-5-104 | IEC | TCP 2404 | Power telecontrol | Secured with IEC 62351 |
| S7comm (Siemens) | Proprietary | TCP 102 (ISO-on-TCP) | Siemens PLC access | Varies by controller generation and configuration |
| BACnet/IP | ASHRAE 135 | UDP 47808 | Building automation | BACnet/SC adds security |

**OPC UA** is a platform-independent, service-oriented architecture with an information-modeling framework. It supports a client/server model and a publish/subscribe (PubSub) model. **Companion specifications** (for example PackML, MTConnect, and Machinery) define standardized models for specific machine and industry types. Its security modes are `None`, `Sign`, and `SignAndEncrypt`, used with security policies such as `Basic256Sha256` and `Aes128_Sha256_RsaOaep` (available policies vary by stack version).

**MQTT with Sparkplug B** adds a defined topic namespace, payload encoding, and state management to plain MQTT. The topic format is:

```text
spBv1.0/{group_id}/{message_type}/{edge_node_id}/{device_id}
```

Message types include `NBIRTH`, `NDEATH`, `DBIRTH`, `DDEATH`, `NDATA`, `DDATA`, `NCMD`, `DCMD`, and `STATE`.

```mermaid
sequenceDiagram
    participant EN as Edge Node
    participant BR as MQTT Broker
    participant HA as Host Application
    EN->>BR: CONNECT (Last Will = NDEATH)
    EN->>BR: PUBLISH NBIRTH (all metrics, bdSeq)
    EN->>BR: PUBLISH DBIRTH (device metrics)
    BR->>HA: Forward NBIRTH / DBIRTH
    loop Report by exception
        EN->>BR: PUBLISH NDATA / DDATA (changed metrics)
        BR->>HA: Forward data
    end
    HA->>BR: PUBLISH NCMD / DCMD (write request)
    BR->>EN: Forward command
    Note over EN,BR: On ungraceful disconnect the broker publishes NDEATH
    BR->>HA: NDEATH (Last Will)
```

### Network Engineering for Converged Infrastructure

#### Segmentation

- **VLANs and subnets** separate cells, lines, and functions (control, HMI, engineering, safety, and so on).
- **VRFs (Virtual Routing and Forwarding)** provide separate routing tables for strict isolation.
- **Layer 3 boundaries with firewalls** enforce conduit policy between zones.
- **Micro-segmentation** restricts east-west traffic within a zone and is often applied at cell or machine level.

#### Quality of Service and Multicast

Control traffic must not be starved by bulk IT traffic. Common practices are:

- Classifying and marking traffic with **DSCP (Differentiated Services Code Point)** and **IEEE 802.1p** priority.
- Using **IGMP snooping with an IGMP querier** so that multicast I/O traffic (common in EtherNet/IP implicit messaging) reaches only subscribed ports.
- Applying storm control and rate limiting at access ports.

Specific DSCP mappings are vendor- and profile-dependent and should be validated against the device documentation.

#### Redundancy

| Technology | Standard | Typical Characteristic |
| --- | --- | --- |
| RSTP | IEEE 802.1w | General-purpose loop prevention; recovery commonly in the range of milliseconds to seconds depending on topology |
| MRP (Media Redundancy Protocol) | IEC 62439-2 | Ring redundancy; configurable recovery-time profiles (for example 200 ms class or faster, depending on implementation) |
| DLR (Device Level Ring) | ODVA | Ring for EtherNet/IP end devices |
| PRP (Parallel Redundancy Protocol) | IEC 62439-3 | Two independent networks, zero recovery time |
| HSR (High-availability Seamless Redundancy) | IEC 62439-3 | Ring-based, zero recovery time |

#### Time Synchronization and TSN

- **IEEE 1588 (Precision Time Protocol, PTP)** distributes sub-microsecond-class time across a network when supported by hardware timestamping. **IEEE 802.1AS** is a PTP profile for TSN.
- **Time-Sensitive Networking (TSN)** is a set of IEEE 802.1 and 802.3 standards that add deterministic behavior to standard Ethernet. Key elements are:
  - **802.1Qbv:** time-aware shaper (scheduled traffic windows)
  - **802.1Qbu / 802.3br:** frame preemption
  - **802.1CB:** frame replication and elimination for reliability (FRER)
  - **802.1AS:** time synchronization

TSN lets time-critical control traffic and best-effort IT traffic share one physical network. Real-world determinism depends on end-device and switch support, so verify per product.

#### Physical Layer Evolution

**Single Pair Ethernet (SPE)** and **Ethernet-APL (Advanced Physical Layer, based on 10BASE-T1L)** extend Ethernet to field instruments. Ethernet-APL supports 10 Mbit/s over a single twisted pair at distances up to 1000 m, with provisions for intrinsically safe operation in hazardous areas.

#### Industrial DMZ Design Patterns

1. **Brokered data exchange:** OT systems push data outbound to a broker or replica in the IDMZ, and IT systems read from the IDMZ. No end-to-end session crosses the boundary.
2. **Replicated services:** historian, patch, antivirus-definition, and file services are mirrored in the IDMZ.
3. **Remote access gateway:** users authenticate with MFA to a jump host in the IDMZ and are brokered into OT with session recording.
4. **Unidirectional gateways (data diodes):** hardware-enforced one-way transfer from high-consequence zones to lower-trust zones.

### Data Integration Patterns

A typical converged data pipeline moves values from Level 0/1 devices to enterprise consumers:

1. **Acquisition:** an edge gateway or PLC reads tags over a fieldbus or Industrial Ethernet protocol.
2. **Normalization:** values are scaled, timestamped, quality-coded, and mapped to a standard information model.
3. **Transport:** data is published to an MQTT broker or an OPC UA PubSub endpoint, using TLS and an OT-initiated outbound connection.
4. **Persistence:** a historian or time-series database stores the data, with store-and-forward buffering to handle link loss.
5. **Consumption:** MES, ERP, analytics, dashboards, and machine learning pipelines subscribe to or query the data.

**Design considerations**

- Use **report-by-exception** (deadbands) to reduce traffic.
- Always carry **timestamp** and **quality** with every value.
- Prefer **semantic models** (OPC UA companion specifications, Sparkplug metric definitions, Asset Administration Shell) over raw register addresses.
- Treat **write-back to OT** as a high-risk action that requires explicit authorization and verification.

#### Bandwidth and Volume Sizing

Assume $N = 10{,}000$ tags, each sampled at $f = 1$ Hz, with an average encoded message size $S = 50$ bytes including protocol overhead:

$$B = N \cdot f \cdot S \cdot 8 = 10{,}000 \times 1 \times 50 \times 8 = 4{,}000{,}000 \text{ bit/s} = 4 \text{ Mbit/s}$$

Daily volume:

$$V_{day} = 500{,}000 \text{ B/s} \times 86{,}400 \text{ s} = 43.2 \text{ GB}$$

Annual volume is approximately $43.2 \times 365 \approx 15{,}768$ GB, or about $15.8$ TB, before compression and deadbanding. Report-by-exception commonly reduces this substantially, though the reduction depends on process dynamics.

#### Availability Calculations

For components in series, system availability is the product of the component availabilities:

$$A_{sys} = \prod_{i=1}^{n} A_i$$

Three serial components each at $A = 0.999$:

$$A_{sys} = 0.999^3 \approx 0.997003$$

Expected annual downtime is $(1 - 0.997003) \times 8760 \text{ h} \approx 26.3$ hours.

For two redundant (parallel) components:

$$A_{par} = 1 - (1 - A_1)(1 - A_2)$$

With $A_1 = A_2 = 0.999$:

$$A_{par} = 1 - (0.001)^2 = 0.999999$$

This corresponds to roughly $10^{-6} \times 8760 \times 3600 \approx 31.5$ seconds of downtime per year. This is an idealized model that assumes independent failures and perfect failover.

### Practical Examples

#### Example: Edge Gateway Publishing PLC Data to an IDMZ Broker

The gateway sits on the OT side, reads a Modbus TCP holding register from a PLC, and publishes outbound over TLS to a broker located in the IDMZ.

```python
import json
import time
from datetime import datetime, timezone

import paho.mqtt.client as mqtt
from pymodbus.client import ModbusTcpClient

PLC_HOST = "10.10.10.5"                 # Level 1 device (example address)
BROKER_HOST = "broker.idmz.example"     # Broker located in the Level 3.5 IDMZ
TOPIC = "acme/dallas/packaging/line2/filler01/temperature"

plc = ModbusTcpClient(PLC_HOST, port=502, timeout=2)

# paho-mqtt 2.x requires an explicit callback API version
client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="edge-gw-01")
client.tls_set(
    ca_certs="ca.pem",
    certfile="edge-gw-01.crt",
    keyfile="edge-gw-01.key",
)
client.connect(BROKER_HOST, 8883, keepalive=60)
client.loop_start()

try:
    while True:
        if not plc.connected:
            plc.connect()

        # NOTE: the unit-identifier keyword differs across pymodbus versions
        # (e.g., "slave" in many 3.x releases, "device_id" in newer ones).
        result = plc.read_holding_registers(address=100, count=1, slave=1)

        if result.isError():
            payload = {"quality": "BAD", "ts": datetime.now(timezone.utc).isoformat()}
        else:
            raw = result.registers[0]
            payload = {
                "value": raw / 10.0,       # register holds 0.1 degC units
                "unit": "degC",
                "quality": "GOOD",
                "ts": datetime.now(timezone.utc).isoformat(),
            }

        client.publish(TOPIC, json.dumps(payload), qos=1, retain=True)
        time.sleep(1.0)
finally:
    client.loop_stop()
    client.disconnect()
    plc.close()
```

**Output**

```json
{"value": 72.4, "unit": "degC", "quality": "GOOD", "ts": "2026-11-03T08:15:42.118352+00:00"}
```

**Key Points**

- The gateway initiates the outbound connection, so no inbound firewall hole into OT is needed.
- Mutual TLS authenticates both the gateway and the broker.
- Library APIs and behavior vary across versions, so test against the versions deployed in your environment.

#### Example: IDMZ Firewall Policy (nftables)

This default-deny policy permits only specific brokered flows. Syntax and behavior can vary by nftables version and platform.

```text
table inet idmz {
  chain forward {
    type filter hook forward priority 0; policy drop;

    ct state established,related accept
    ct state invalid drop

    # OT historian pushes data to the DMZ historian replica over OPC UA
    iifname "ot0" oifname "dmz0" ip saddr 10.10.30.10 ip daddr 10.10.35.10 tcp dport 4840 accept

    # OT edge gateway publishes to the DMZ MQTT broker over TLS
    iifname "ot0" oifname "dmz0" ip saddr 10.10.30.30 ip daddr 10.10.35.15 tcp dport 8883 accept

    # Enterprise users read dashboards served from the DMZ over HTTPS
    iifname "it0" oifname "dmz0" ip saddr 10.20.0.0/16 ip daddr 10.10.35.20 tcp dport 443 accept

    # DMZ patch relay distributes approved updates to the OT patch client
    iifname "dmz0" oifname "ot0" ip saddr 10.10.35.40 ip daddr 10.10.30.20 tcp dport 8530 accept

    # No direct IT <-> OT forwarding; log and drop everything else
    log prefix "idmz-drop: " counter drop
  }
}
```

**Key Points**

- There is no rule that forwards traffic directly between `it0` and `ot0`.
- Rules are narrowly scoped by source, destination, and port.
- Dropped traffic is logged to support detection and tuning.

### Security Convergence

#### Threat Landscape

Convergence expands the attack surface, because IT-origin threats can reach OT and OT-specific attacks can target safety and control functions.

| Event | Year | Relevance to Convergence |
| --- | --- | --- |
| Stuxnet | Discovered 2010 | Malware that targeted specific Siemens PLC configurations and spread through removable media and Windows systems |
| Ukraine power grid attack | 2015 | Attackers used remote access to operator workstations and HMIs to open breakers |
| Industroyer / CrashOverride | 2016 | Malware that implemented grid protocols (such as IEC 104 and IEC 61850) |
| Triton / Trisis | 2017 | Malware that targeted a safety instrumented system controller |
| Norsk Hydro (LockerGoga) | 2019 | Ransomware in IT forced manual operation in parts of production |
| Colonial Pipeline | 2021 | Ransomware compromised IT systems and the operator proactively halted pipeline operations |

These cases show two patterns: IT compromise causing operational shutdowns even when OT was not directly infected, and OT-aware adversaries attacking control and safety systems.

#### Frameworks and Regulations

| Framework | Scope |
| --- | --- |
| IEC 62443 | Security for IACS: policies, systems, components, and secure development |
| NIST SP 800-82 | Guide to OT security (ICS, SCADA, DCS, PLC environments) |
| NIST Cybersecurity Framework | Cross-industry risk management: Identify, Protect, Detect, Respond, Recover (and Govern in version 2.0) |
| MITRE ATT&CK for ICS | Knowledge base of adversary tactics and techniques against ICS |
| NERC CIP | Mandatory standards for the North American bulk electric system |
| EU NIS2 Directive (2022/2555) | Cybersecurity obligations for essential and important entities in the EU |
| IEC 61511 / IEC 61508 | Functional safety (process industry and generic); safety systems should be protected against cyber compromise |

A simplified conceptual risk model is:

$$R = T \times V \times C$$

where $T$ is threat likelihood, $V$ is vulnerability exposure, and $C$ is consequence. In OT, $C$ can include physical safety and environmental impact, so consequence often dominates prioritization.

#### Defense in Depth for Converged Environments

1. **Asset inventory and visibility:** maintain a living inventory of devices, firmware, and communication flows. Passive network monitoring is generally preferred, because active scanning can disrupt fragile legacy devices.
2. **Segmentation:** apply IEC 62443 zones and conduits, an IDMZ, and cell-level micro-segmentation.
3. **Access control:** use MFA, role-based access, least privilege, and session-recorded remote access via jump hosts.
4. **Hardening:** disable unused services and ports, change default credentials, and use application allow-listing on HMIs and servers.
5. **Patch and vulnerability management:** prioritize by exposure and consequence, validate patches with the vendor, and use compensating controls where patching is not feasible.
6. **Monitoring and detection:** deploy OT-aware intrusion detection with protocol dissection and baseline behavior analysis, and feed it into a SOC with OT context.
7. **Backup and recovery:** keep offline, tested backups of PLC programs, HMI projects, and configurations, and rehearse restoration.
8. **Incident response:** build joint IT/OT playbooks that define when to isolate, when to continue operating, and who has authority to stop a process.
9. **Safety system independence:** keep SIS networks separated from basic process control, with strict change control.

#### Security Tooling Pitfalls

| Pitfall | Why It Matters |
| --- | --- |
| Running active vulnerability scans against live controllers | Legacy PLCs and embedded stacks can crash or behave unpredictably |
| Installing standard endpoint agents on validated HMIs without vendor approval | Can violate vendor support terms or degrade performance |
| Dual-homed hosts bridging IT and OT | Create an unmonitored path around firewalls |
| Flat networks | Allow lateral movement from any compromised host to controllers |
| Always-on vendor remote access | Persistent, poorly monitored entry points |
| Applying enterprise password-expiry and lockout policies to operator accounts | Can lock operators out during an emergency |

### Organizational and Governance Aspects

Technology convergence fails without organizational alignment.

**Governance Structure**

- A joint **IT/OT steering committee** with executive sponsorship.
- Clear decision rights: operations owns process risk and safety, IT/security owns enterprise infrastructure and common services, and shared ownership applies to the boundary (IDMZ, remote access, identity).
- A single, shared **asset inventory** and **risk register**.

**Illustrative RACI** (R = Responsible, A = Accountable, C = Consulted, I = Informed)

| Activity | OT / Engineering | IT | Security | Plant Management |
| --- | --- | --- | --- | --- |
| Control system change | R | C | C | A |
| IDMZ firewall rule change | C | R | A | I |
| OT patch deployment | R | C | C | A |
| Identity and access policy | C | R | A | I |
| Incident response (OT impact) | R | C | A | I |
| Data platform / UNS governance | C | R | C | A |

**Change Management**

- Process changes follow **Management of Change (MOC)** procedures tied to process safety.
- IT-style changes (patches, firmware, network changes) pass through OT impact assessment, testing in a staging or simulation environment, and scheduled windows.

**Skills and Culture**

- Cross-train IT staff in process basics, safety culture, and industrial protocols.
- Cross-train OT staff in network fundamentals, security hygiene, and secure remote access.
- Establish a shared vocabulary so that "availability," "patch," and "incident" mean the same thing to both teams.

### Implementation Roadmap

```mermaid
flowchart LR
    A["1. Assess<br/>Asset inventory, flows, risk"] --> B["2. Segment<br/>Zones, conduits, IDMZ"]
    B --> C["3. Secure<br/>Access, hardening, monitoring"]
    C --> D["4. Integrate<br/>OPC UA / MQTT, UNS, historian"]
    D --> E["5. Optimize<br/>Analytics, digital twin, AI"]
    E --> F["6. Sustain<br/>Governance, audits, drills"]
    F -.->|"Continuous improvement"| A
```

| Phase | Key Activities | Typical Deliverables |
| --- | --- | --- |
| Assess | Passive discovery, protocol and flow mapping, criticality ranking, gap analysis against IEC 62443 | Asset inventory, network diagrams, risk register |
| Segment | Define zones and conduits, design the IDMZ, introduce VLANs and firewalls in a phased manner | Zone/conduit model, firewall rule baseline |
| Secure | Deploy MFA remote access, allow-listing, backup, OT monitoring | Hardened baselines, SOC integration, runbooks |
| Integrate | Standardize on OPC UA and MQTT, build edge gateways, define the namespace | Data model, broker and historian architecture, interface catalog |
| Optimize | Introduce analytics, predictive maintenance, and digital twins on trusted data | Use-case dashboards, ML pipelines |
| Sustain | Governance, periodic audits, tabletop exercises, lifecycle planning | Policies, metrics, exercise reports |

### Challenges and Mitigations

| Challenge | Mitigation |
| --- | --- |
| Legacy devices without security features | Wrap with gateways, segmentation, protocol-aware firewalls, and allow-listing |
| Unclear ownership | Define RACI and joint governance up front |
| Cultural friction between IT and OT | Joint training, shared KPIs, and site visits for IT staff |
| Real-time constraints | Separate control traffic using QoS, VLANs, or TSN; avoid sharing congested uplinks with bulk traffic |
| Vendor lock-in and proprietary protocols | Prefer open standards such as OPC UA and MQTT/Sparkplug, and specify them in procurement |
| Data quality and semantics | Enforce information models, naming conventions, and quality codes |
| Skills shortage | Establish cross-functional teams and use managed OT security services where appropriate |
| Brownfield integration | Use non-intrusive approaches such as NOA-style monitoring paths and passive taps |

### Best Practices

- Start with visibility: you cannot protect or integrate what you have not inventoried.
- Design the IDMZ first, then add data flows through it.
- Make OT-initiated outbound connections the default pattern for data export.
- Use open, standards-based protocols and require security features in procurement (for example IEC 62443-4-1 and 4-2 conformance from suppliers).
- Test changes in a lab or simulated environment before production.
- Treat remote access as a privileged, monitored, time-bound service.
- Rehearse joint IT/OT incident response, including manual-operation fallbacks.
- Align every integration with a defined business or operational use case, because data collected without a purpose adds risk without value.

### Emerging Trends

- **Private 5G and Wi-Fi 6/6E/7 in industrial settings** for mobile assets and flexible layouts. Suitability depends on latency, coverage, and spectrum conditions at the site.
- **Edge-native and containerized control** (software-defined automation, virtual PLCs). Adoption is growing, but determinism and certification requirements vary by use case.
- **Zero Trust principles adapted to OT:** identity-centric access and continuous verification. [Inference] Widespread full adoption is constrained by legacy device capabilities, so hybrid approaches are common.
- **Digital twins and AI/ML** that rely on trustworthy, well-modeled data from converged pipelines.
- **Regulatory pressure** such as NIS2 and the EU Cyber Resilience Act (Regulation (EU) 2024/2847), which raise baseline expectations for product and operator security.
- **Ethernet-APL and SPE** bringing IP connectivity down to field instruments.

**Conclusion**

IT and OT convergence connects plant-floor systems with enterprise and cloud platforms to improve efficiency, visibility, and agility, and it also exposes control systems to IT-borne risks. A successful program rests on four pillars: a layered, segmented architecture (Purdue Model, IEC 62443 zones and conduits, IDMZ), standards-based data integration (OPC UA, MQTT/Sparkplug, Unified Namespace), OT-aware security controls, and joint governance that respects the different priorities of each domain. Safety and availability remain the non-negotiable constraints on every design decision.

**Related Topics**

- Purdue Model and ISA-95 deep dive
- IEC 62443 zone and conduit design
- Industrial DMZ architecture and remote access design
- OPC UA information modeling and companion specifications
- MQTT and Sparkplug B implementation
- Unified Namespace design patterns
- Time-Sensitive Networking (TSN) configuration
- Industrial Ethernet redundancy (MRP, DLR, PRP, HSR)
- Ethernet-APL and Single Pair Ethernet
- OT network monitoring and intrusion detection
- MITRE ATT&CK for ICS threat modeling
- Functional safety and cybersecurity (IEC 61511 / IEC 61508)
- Edge computing and industrial data pipelines
- Private 5G for industrial networks
- Asset Administration Shell and digital twins