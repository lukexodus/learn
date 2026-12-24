## Edge Computing and Edge-Capable PLCs


### Overview

Edge computing moves data processing, analytics, and decision logic close to the physical process, at or near the machine, line, or cell, rather than in a remote cloud or centralized data center. An **edge-capable PLC** is a Programmable Logic Controller that retains deterministic real-time control while also providing general-purpose computing resources: a multi-core CPU, a Linux or containerized runtime, secure IIoT protocol stacks (MQTT, OPC UA), and sometimes GPU/NPU acceleration or an integrated edge-application platform.

**Key Points**

- Classic PLCs excel at deterministic scan-cycle control (typically sub-millisecond to tens of milliseconds) but historically had limited memory, no general OS services, and restricted network protocols.
- Cloud-only architectures introduce latency, bandwidth cost, and dependence on WAN availability that are unsuitable for closed-loop control.
- Edge-capable PLCs converge Operational Technology (OT) control with Information Technology (IT) workloads on a single, or tightly coupled, hardware platform.
- Typical edge workloads: data pre-processing, protocol translation, condition monitoring, machine-learning inference, local historians, visualization, and secure cloud connectivity.

---

### Core Concepts

#### Edge Computing Tiers

Industrial data processing is commonly described as a continuum:

| Tier | Location | Typical Latency | Typical Role |
| --- | --- | --- | --- |
| Device / Control | PLC, drive, sensor | µs to ms | Deterministic real-time control |
| Edge | Edge PLC, industrial PC, edge gateway | ms to 100s of ms | Filtering, analytics, inference, buffering |
| Fog / Site | Plant server, on-premises data center | 10s of ms to seconds | Cross-line aggregation, MES integration |
| Cloud | Public or private cloud | Seconds and above | Fleet analytics, model training, long-term storage |

*(Latency figures are representative ranges; actual values vary by network, hardware, and configuration.)*

#### Why Process at the Edge

- **Latency:** Local decisions avoid WAN round-trips.
- **Bandwidth:** High-frequency signals (vibration at kHz rates, vision streams) can be reduced to features or events before transmission.
- **Resilience:** Local buffering ("store and forward") keeps operations and data collection working during connectivity loss.
- **Data sovereignty and security:** Sensitive process data can remain on-premises, with only selected data leaving the site.
- **Cost:** Reduced cloud ingestion and egress volume.

#### Deterministic vs. Non-Deterministic Workloads

A central design principle is **workload isolation**. Hard real-time control tasks must not be starved by non-real-time edge workloads (analytics, containers, web services). Platforms achieve this through:

- CPU core partitioning (dedicating cores to the real-time runtime).
- Hypervisors or separation kernels running the control runtime and a general-purpose OS side by side.
- Real-time Linux kernels (for example, PREEMPT_RT patches) with priority scheduling.
- Separate physical hardware, where an edge device is coupled to the PLC over a network or backplane.

---

### Edge Architecture Patterns

#### Pattern 1: Integrated Edge PLC

Control runtime and edge applications run on the same hardware. The PLC runtime is isolated from Linux or container workloads by scheduling and resource limits.

#### Pattern 2: PLC plus Companion Edge Device

A conventional PLC handles control; a separate edge gateway or industrial PC collects data via OPC UA, Modbus TCP, or a vendor protocol and runs analytics. Common in brownfield retrofits.

#### Pattern 3: Software-Defined / Virtual PLC at the Edge

The PLC runtime runs as software (a soft PLC) on industrial PC hardware or in a container or virtual machine on an edge server, sometimes orchestrated by the platform. Real-time behavior depends on the host's real-time configuration and I/O connectivity (for example, real-time fieldbus such as EtherCAT or PROFINET).

```mermaid
flowchart LR
    subgraph Field["Field Level"]
        S[Sensors and Actuators]
        D[Drives and Remote I/O]
    end
    subgraph Edge["Edge-Capable PLC"]
        RT[Real-Time Control Runtime<br/>IEC 61131-3]
        GP[General-Purpose Runtime<br/>Linux and Containers]
        RT <-->|Shared memory or<br/>internal API| GP
    end
    subgraph Site["Site or Cloud"]
        BR[MQTT Broker or<br/>OPC UA Aggregator]
        CL[Cloud Analytics<br/>and Model Training]
    end
    S --> D
    D <-->|Fieldbus: PROFINET, EtherCAT| RT
    GP -->|MQTT / OPC UA / HTTPS| BR
    BR --> CL
    CL -.->|Updated ML models<br/>and configuration| GP
```

---

### Hardware and Platform Characteristics

Edge-capable PLCs commonly differ from legacy PLCs in the following ways (specifics vary by vendor and model):

- **Multi-core processors** (x86 or ARM), enabling core partitioning between control and edge workloads.
- **Larger RAM and storage** (often GBs, with SSD or eMMC/SD storage) for buffering, containers, and local databases.
- **Embedded Linux** or a real-time OS alongside the PLC runtime.
- **Multiple network interfaces**, allowing segmentation of the control network from the IT/uplink network.
- **Container support** (for example, Docker-compatible runtimes) for deploying third-party or custom applications.
- **Optional acceleration** (GPU, NPU, or dedicated AI modules) for inference.
- **Security features:** secure boot, TPM/hardware root of trust in some products, signed firmware, and role-based access.

#### Representative Vendor Approaches

The following are illustrative examples of the market; product names, features, and licensing change over time and should be verified in current vendor documentation.

| Vendor | Example Platform or Approach | Edge Characteristics |
| --- | --- | --- |
| Siemens | S7-1500 with Industrial Edge ecosystem; S7-1500 Software Controller; Industrial Edge devices | App-based edge platform with containerized apps managed centrally |
| Rockwell Automation | ControlLogix / Compact GuardLogix families with edge-oriented compute options and FactoryTalk analytics products | Integration of control with analytics and edge compute options |
| Beckhoff | TwinCAT on industrial PCs | Software PLC on x86 PCs with real-time kernel, Windows or TwinCAT/BSD environments, and optional analytics/IoT functions |
| Phoenix Contact | PLCnext Control | Linux-based PLC with open ecosystem, containers, and multi-language support alongside IEC 61131-3 |
| Schneider Electric | Modicon platforms and EcoStruxure with software-defined automation directions | Software-centric and virtualized automation concepts |
| WAGO | PFC series (e-RUNTIME / Linux-based) | Linux-based controllers with Docker support on selected models |
| Opto 22 | groov EPIC | Linux-based edge programmable industrial controller with IIoT protocols |
| Bosch Rexroth | ctrlX CORE | App-based Linux real-time platform |

---

### Edge Software Stack

A typical stack on an edge-capable PLC:

1. **Real-time layer:** IEC 61131-3 runtime executing the cyclic control program.
2. **Operating system layer:** Real-time or general-purpose Linux (or Windows/hybrid configurations on industrial PCs).
3. **Container or app runtime:** Isolated application packaging (containers, snaps, vendor app formats).
4. **Data services:** Local historian or time-series database, message broker, protocol gateways.
5. **Connectivity layer:** OPC UA server/client, MQTT client, REST APIs, vendor cloud connectors.
6. **Orchestration and lifecycle management:** Remote deployment, versioning, health monitoring, and updates.

---

### Data Flow and Protocols

#### OPC UA

OPC Unified Architecture provides a platform-independent, secure, information-modeled protocol. On edge PLCs it is typically used to:

- Expose PLC variables and structured data (companion-specification models) to edge apps and SCADA/MES systems.
- Support security via certificate-based authentication and message signing/encryption.
- Support client/server and, in newer profiles, PubSub (with UDP or MQTT transports) for scalable data distribution.

#### MQTT

MQTT is a lightweight publish/subscribe protocol suited to unreliable networks and cloud connectivity.

- Uses a broker; publishers and subscribers are decoupled.
- Provides Quality of Service levels 0, 1, and 2.
- **Sparkplug B** (an Eclipse specification) layers a defined topic namespace, payload encoding, and birth/death state management on MQTT for industrial use.

#### Other Common Interfaces

- **REST/HTTPS** for integration with web services.
- **Modbus TCP, EtherNet/IP, PROFINET** for local device connectivity.
- **AMQP, Kafka connectors** in some site-level architectures.

---

### Practical Examples

#### Example 1: Publishing PLC Data over MQTT with Report-by-Exception

A common edge task is to publish values only when they change beyond a deadband, saving bandwidth. The following Structured Text (IEC 61131-3) sketch shows the logic; the MQTT client call is vendor-specific and shown as a placeholder function block.

```iecst
FUNCTION_BLOCK FB_PublishOnChange
VAR_INPUT
    rValue      : REAL;          // Process value
    rDeadband   : REAL := 0.5;   // Minimum change to trigger publish
    tMinInterval: TIME := T#1S;  // Rate limit
END_VAR
VAR_OUTPUT
    bPublish    : BOOL;          // Pulse to trigger MQTT publish
END_VAR
VAR
    rLastSent   : REAL;
    tonRate     : TON;
    bFirst      : BOOL := TRUE;
END_VAR

tonRate(IN := TRUE, PT := tMinInterval);
bPublish := FALSE;

IF bFirst OR (ABS(rValue - rLastSent) >= rDeadband AND tonRate.Q) THEN
    bPublish  := TRUE;
    rLastSent := rValue;
    bFirst    := FALSE;
    tonRate(IN := FALSE);   // Reset rate limiter
END_IF
```

**Output**

`bPublish` pulses for one scan when the value has moved by at least the deadband and the minimum interval has elapsed. The vendor MQTT function block would use that pulse to send a payload such as:

```json
{
  "topic": "site1/line2/press01/temperature",
  "payload": { "value": 74.3, "unit": "degC", "ts": "2025-01-15T10:22:31Z" },
  "qos": 1
}
```

#### Example 2: Edge Analytics Container Running Alongside the PLC

On a Linux-based edge PLC that supports containers, a small Python service can subscribe to PLC data, compute features, and forward results. (Adapt endpoints, credentials, and libraries to the actual platform.)

```python
import json
import time
import statistics
from collections import deque
import paho.mqtt.client as mqtt

WINDOW = deque(maxlen=200)          # Rolling window of vibration samples
BROKER = "localhost"                # Local broker on the edge device
IN_TOPIC = "site1/line2/motor07/vibration"
OUT_TOPIC = "site1/line2/motor07/features"

def on_message(client, userdata, msg):
    sample = json.loads(msg.payload)["value"]
    WINDOW.append(sample)
    if len(WINDOW) == WINDOW.maxlen:
        features = {
            "rms": (sum(x * x for x in WINDOW) / len(WINDOW)) ** 0.5,
            "mean": statistics.fmean(WINDOW),
            "stdev": statistics.stdev(WINDOW),
            "ts": time.time(),
        }
        client.publish(OUT_TOPIC, json.dumps(features), qos=1)

client = mqtt.Client()
client.on_message = on_message
client.connect(BROKER, 1883)
client.subscribe(IN_TOPIC)
client.loop_forever()
```

**Conclusion (of the example):** Raw high-rate samples stay on the device; only compact feature vectors leave the edge, reducing bandwidth while preserving condition-monitoring value.

#### Example 3: Containerized Deployment (Docker Compose)

```yaml
services:
  broker:
    image: eclipse-mosquitto:2
    ports:
      - "1883:1883"
    volumes:
      - ./mosquitto.conf:/mosquitto/config/mosquitto.conf
    restart: unless-stopped

  analytics:
    build: ./analytics
    depends_on:
      - broker
    environment:
      BROKER_HOST: broker
    deploy:
      resources:
        limits:
          cpus: "0.5"       # Protect real-time control resources
          memory: 256M
    restart: unless-stopped
```

**Key Points**

- Resource limits (`cpus`, `memory`) are a first line of defense against edge workloads interfering with control tasks. Enforcement behavior depends on the runtime and kernel configuration, and real-time isolation typically also requires CPU pinning or core isolation at the OS or hypervisor level.
- Use `restart` policies so edge services recover after faults.

---

### Edge Machine Learning (Inference at the Edge)

#### Typical Workflow

1. **Collect** labeled data from PLC tags and sensors.
2. **Train** models in the cloud or on-premises server, where compute is abundant.
3. **Optimize** models for edge (quantization, pruning, conversion to formats such as ONNX or TensorFlow Lite).
4. **Deploy** the model to the edge runtime.
5. **Infer** locally, writing results (scores, classifications) back to the PLC or forwarding them.
6. **Monitor** model drift and retrain as process conditions change.

#### Integration Approaches

- **Vendor-integrated inference:** Some platforms offer function blocks or app frameworks that call a model runtime from the control program.
- **Sidecar inference service:** A container hosts the model and communicates with the PLC via OPC UA, MQTT, or a local API.
- **Loose coupling for safety:** Inference outputs should generally act as advisory inputs to the control logic, with the PLC program applying validation, range checks, and fallback behavior.

**Key Points**

- Inference latency and jitter are generally non-deterministic on general-purpose OS layers; do not place ML inference inside a hard real-time control loop without validating timing on the target hardware.
- Keep a deterministic fallback (rule-based or last-known-good behavior) if the edge service fails or times out.

---

### Security Considerations

Edge-capable PLCs enlarge the attack surface because they expose IT-style services alongside control functions.

- **Network segmentation:** Separate control, edge, and uplink interfaces; follow zone-and-conduit concepts from IEC 62443.
- **Least privilege:** Containers should run non-root with minimal capabilities and read-only file systems where possible.
- **Secure communications:** Use TLS for MQTT and HTTPS; use OPC UA security policies with certificate management.
- **Authentication and authorization:** Role-based access control and unique credentials per device and service.
- **Patch and update management:** Signed firmware and container images, with a tested rollback procedure.
- **Outbound-only connectivity:** Prefer architectures where the edge initiates outbound connections to brokers or cloud services instead of exposing inbound ports.
- **Monitoring and logging:** Forward security-relevant logs to a central system.

**Key Points**

- Deploying an edge workload on a controller does not remove the need for the controller's own hardening; a compromised container on a shared platform can potentially affect control functions. Actual isolation guarantees vary by product.
- Standards commonly referenced: IEC 62443 (industrial cybersecurity), OPC UA security specifications, and NIST guidance for ICS security.

---

### Design Guidelines and Best Practices

1. **Partition by criticality.** Keep safety and hard real-time control separate from analytics workloads. Safety functions generally belong in dedicated safety-rated controllers or safety runtime environments, not in general-purpose edge containers.
2. **Define data contracts.** Use consistent, documented tag naming, units, and information models (for example, OPC UA companion specifications).
3. **Design for disconnection.** Implement local buffering, timestamping at source, and idempotent replay on reconnect.
4. **Reduce data at the source.** Apply deadbands, aggregation, and event-driven publishing.
5. **Standardize deployment.** Use versioned, signed artifacts and a repeatable rollout process with staged deployment.
6. **Measure real-time impact.** Benchmark scan-cycle time and jitter with edge workloads running at peak load on the target hardware. [Inference] Timing headroom observed in a lab may not carry over to production without testing.
7. **Plan lifecycle.** Consider long industrial lifecycles versus faster IT software update cadences, including support windows for OS and container base images.
8. **Time synchronization.** Use NTP or PTP so timestamps across PLC, edge, and cloud are consistent.

---

### Comparison: PLC, Edge PLC, Edge Gateway, and Industrial PC

| Attribute | Classic PLC | Edge-Capable PLC | Edge Gateway | Industrial PC (Soft PLC) |
| --- | --- | --- | --- | --- |
| Deterministic control | Yes | Yes | No (typically) | Yes, with real-time extensions |
| General-purpose apps/containers | Limited or none | Yes | Yes | Yes |
| Native I/O and fieldbus | Yes | Yes | Usually limited | Depends on I/O cards or fieldbus masters |
| Ruggedization | High | High | Medium to high | Varies |
| Typical role | Machine control | Control plus local analytics | Protocol translation, cloud bridge | Flexible control and compute |
| Retrofit friendliness | N/A | Low to medium | High | Medium |

---

### Common Challenges

- **Resource contention:** Poorly bounded containers can degrade scan time. Mitigate with core isolation, limits, and monitoring.
- **Skill gap:** Teams must span PLC programming, Linux administration, networking, and DevOps practices.
- **Fleet management:** Managing versions and configuration across many edge nodes requires centralized orchestration.
- **Vendor lock-in vs. openness:** Proprietary app ecosystems may ease integration but limit portability; open standards (OPC UA, MQTT, containers) improve interoperability.
- **Data quality:** Edge analytics depend on calibrated sensors, consistent sampling, and correct time alignment.
- **Regulatory and validation requirements:** Regulated industries may require validation of any software that influences production, including edge applications.

---

### Implementation Roadmap

1. **Define use cases** with measurable value (for example, reduce unplanned downtime, cut data transfer volume).
2. **Assess existing assets**: controller models, firmware, network topology, and available data.
3. **Select the architecture pattern** (integrated edge PLC, companion gateway, or soft PLC).
4. **Prototype** one machine or line with a limited data set.
5. **Harden and segment** the network and device configuration.
6. **Deploy and monitor** timing, resource usage, and data quality.
7. **Scale** with standardized templates and centralized management.
8. **Iterate**: refine models, thresholds, and dashboards from operational feedback.

---

### Illustration: Edge Data Reduction Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 220" width="760" height="220" font-family="Arial, sans-serif" font-size="13">
<title>Edge Data Reduction Pipeline (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold">Edge Data Reduction Pipeline (svg_diagram)</text>
<rect x="20" y="60" width="120" height="70" rx="8" fill="#e8f0fe" stroke="#3b5998" />
<text x="80" y="90" text-anchor="middle">Sensors</text>
<text x="80" y="108" text-anchor="middle">(raw, high rate)</text>
<rect x="180" y="60" width="130" height="70" rx="8" fill="#e6f4ea" stroke="#2e7d32" />
<text x="245" y="90" text-anchor="middle">PLC Runtime</text>
<text x="245" y="108" text-anchor="middle">(control + tags)</text>
<rect x="350" y="60" width="150" height="70" rx="8" fill="#fff4e5" stroke="#ef6c00" />
<text x="425" y="90" text-anchor="middle">Edge Analytics</text>
<text x="425" y="108" text-anchor="middle">(filter, features, ML)</text>
<rect x="540" y="60" width="90" height="70" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="585" y="90" text-anchor="middle">Broker</text>
<text x="585" y="108" text-anchor="middle">(MQTT/OPC UA)</text>
<rect x="660" y="60" width="80" height="70" rx="8" fill="#fde7e9" stroke="#c62828" />
<text x="700" y="95" text-anchor="middle">Cloud</text>
<line x1="140" y1="95" x2="180" y2="95" stroke="#333" stroke-width="2" />
<line x1="310" y1="95" x2="350" y2="95" stroke="#333" stroke-width="2" />
<line x1="500" y1="95" x2="540" y2="95" stroke="#333" stroke-width="2" />
<line x1="630" y1="95" x2="660" y2="95" stroke="#333" stroke-width="2" />
<text x="160" y="150" text-anchor="middle" font-size="11">kHz</text>
<text x="330" y="150" text-anchor="middle" font-size="11">10s to 100s Hz</text>
<text x="520" y="150" text-anchor="middle" font-size="11">events/features</text>
<text x="645" y="150" text-anchor="middle" font-size="11">low rate</text>
<text x="380" y="195" text-anchor="middle" font-size="12">Data volume decreases toward the right</text>
</svg>

---

### Summary

**Conclusion**

Edge-capable PLCs unify deterministic machine control with local compute, connectivity, and analytics. Successful deployments depend on strict separation of real-time and non-real-time workloads, secure and standards-based connectivity (OPC UA, MQTT), disciplined lifecycle and fleet management, and empirical validation of timing and resource behavior on the target platform. Vendor capabilities and product specifics evolve, so confirm details against current manufacturer documentation before design decisions.

**Related Topics**

- OPC UA information modeling and PubSub
- MQTT Sparkplug B architecture and namespace design
- Containers and orchestration on industrial devices (Docker, Kubernetes variants such as K3s)
- Real-time Linux (PREEMPT_RT) and CPU isolation techniques
- Virtual PLCs and software-defined automation
- Time-Sensitive Networking (TSN) and deterministic Ethernet
- IEC 62443 zones, conduits, and secure-by-design practices
- Edge AI: model quantization, ONNX, and TinyML
- Digital twins and edge-to-cloud synchronization
- Time-series databases and local historians at the edge
- Store-and-forward patterns and data buffering strategies
- IT/OT convergence and organizational governance