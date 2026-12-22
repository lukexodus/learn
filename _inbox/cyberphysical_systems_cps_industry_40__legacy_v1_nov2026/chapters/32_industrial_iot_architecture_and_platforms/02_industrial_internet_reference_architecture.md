## Industrial Internet Reference Architecture


### Overview

The **Industrial Internet Reference Architecture (IIRA)** is an open, standards-based architecture template for Industrial Internet of Things (IIoT) systems. It was published by the Industrial Internet Consortium (IIC), founded in 2014 and later folded into the Object Management Group (OMG) as an OMG program. The most widely cited release is **v1.9 (June 2019)**. [Unverified] Later naming, such as "Industry IoT Consortium", and the current publication status should be checked on the consortium's site.

IIRA is **not a product, a protocol, or a prescriptive design**. It is an *architecture framework* in the sense of ISO/IEC/IEEE 42010. It supplies:

- A common vocabulary for IIoT stakeholders (OT, IT, business, regulators)
- Four **viewpoints** that organize concerns from business goals down to technology
- A catalog of **functional domains** and **crosscutting functions**
- **System characteristics** (safety, security, resilience, reliability, privacy) that must be engineered into every layer
- **Architectural patterns** (three-tier, gateway-mediated edge, layered databus) that guide implementation

In Cyber-Physical Systems (CPS) and Industry 4.0 work, IIRA is used to specify the integration of sensing, control, analytics, and enterprise systems in a way that can be reviewed, compared across vendors, and evolved over time.

**Key Points**

- IIRA is a *framework for producing architectures*, not an architecture to be installed.
- Viewpoints answer different stakeholder questions: *why* (Business), *who/what does it* (Usage), *what functions* (Functional), *how it is built* (Implementation).
- Trustworthiness (security, safety, reliability, resilience, privacy) is a first-class cross-cutting concern.
- IIRA is technology-neutral and maps onto DDS, OPC UA, MQTT, oneM2M, and others.

### Architecture Framework Foundations (ISO/IEC/IEEE 42010)

IIRA follows the 42010 conceptual model:

| 42010 Concept | Meaning | IIRA Instance |
| --- | --- | --- |
| Stakeholder | Party with an interest in the system | Plant owner, OT engineer, IT architect, regulator, safety officer, vendor |
| Concern | An interest relevant to a stakeholder | Return on investment, safety integrity, latency, data ownership |
| Architecture viewpoint | Conventions for constructing a view | Business, Usage, Functional, Implementation |
| Architecture view | Representation of the system from one viewpoint | A functional decomposition diagram, an activity sequence |
| Correspondence | Relationship between views | Trace from a business objective to a function to a component |

```mermaid
flowchart TD
    S[Stakeholders] --> C[Concerns]
    C --> BV[Business Viewpoint]
    C --> UV[Usage Viewpoint]
    C --> FV[Functional Viewpoint]
    C --> IV[Implementation Viewpoint]
    BV -->|"objectives and capabilities"| UV
    UV -->|"activities and roles"| FV
    FV -->|"functions and interfaces"| IV
    IV -->|"feasibility and cost feedback"| BV
    SC[System Characteristics: Safety, Security, Resilience, Reliability, Privacy] -.-> BV
    SC -.-> UV
    SC -.-> FV
    SC -.-> IV
```

The arrows show the typical *top-down derivation*. The feedback arrow shows that implementation realities (cost, technology maturity) legitimately revise business expectations.

### The Four Viewpoints

#### Business Viewpoint

**Addresses:** business vision, values, and objectives, and the capabilities needed to reach them.

**Stakeholders:** decision-makers, business owners, product managers, system engineers, regulators.

**Typical concerns:** expected return on investment, cost of maintenance, time to market, product liability, regulatory compliance, and the safety and reputational risk of failure.

**Outputs:**

- Vision and value statements
- Key objectives with measurable targets (e.g., reduce unplanned downtime by a given percentage)
- Fundamental capabilities the system must offer (e.g., condition monitoring, remote diagnosis)
- Assumptions, constraints, and risk assessments

#### Usage Viewpoint

**Addresses:** how the system is expected to be used, expressed as sequences of **activities** carried out by **parties** (human users or logical users) in **roles**, composed of **tasks**.

**Typical concerns:** what the system must do for each role, how activities are triggered and sequenced, and which activities are safety-critical.

**Outputs:** activity diagrams, role-to-task assignments, and use-case scenarios that become input to functional requirements.

#### Functional Viewpoint

**Addresses:** functional components, their structure, interrelation, interfaces, interactions, and relations with external elements.

It is organized into **five functional domains** and a set of **crosscutting functions** (see below).

#### Implementation Viewpoint

**Addresses:** the technologies and system components needed to realize the functions, along with their lifecycle.

**Typical concerns:** technology selection, deployment topology, interoperability and integrability, scalability, maintainability, and lifecycle management (provisioning through decommissioning).

This viewpoint is where **architectural patterns** such as the three-tier pattern are applied.

### Functional Viewpoint in Detail

#### The Five Functional Domains

```mermaid
flowchart TB
    subgraph BIZ[Business Domain]
        B1[Enterprise systems integration]
        B2[Business processes and compliance]
        B3[Asset, billing, and HR integration]
    end
    subgraph OPS[Operations Domain]
        O1[Provisioning and deployment]
        O2[Management and monitoring]
        O3[Diagnostics, prognostics, optimization]
    end
    subgraph INF[Information Domain]
        I1[Data collection and quality]
        I2[Data modeling and persistence]
        I3[Analytics and insight]
    end
    subgraph APP[Application Domain]
        A1[Application logic and rules]
        A2[APIs and integration]
        A3[User interfaces]
    end
    subgraph CTL[Control Domain]
        C1[Sensing and actuation]
        C2[Closed-loop control]
        C3[Entity abstraction and asset modeling]
    end
    CTL --> INF
    INF --> APP
    APP --> OPS
    OPS --> BIZ
    BIZ -.->|"optimization commands"| OPS
    OPS -.->|"decisions"| APP
    APP -.->|"setpoints and policies"| CTL
```

| Domain | Purpose | Representative Functions | Typical Timescale |
| --- | --- | --- | --- |
| **Control** | Read sensors, apply logic, drive actuators in closed loop | Sensing, actuation, controller execution, entity abstraction, asset modeling | Microseconds to milliseconds |
| **Operations** | Provision, manage, monitor, and optimize the control systems | Provisioning, deployment, device management, diagnostics, prognostics | Seconds to hours |
| **Information** | Gather, transform, store, and analyze data from all domains | Data quality, normalization, historian, analytics models | Milliseconds to days |
| **Application** | Implement specific business logic and expose it to users | Rules engines, workflows, APIs, user interfaces | Seconds to days |
| **Business** | Integrate the system with enterprise processes | ERP, MES integration, asset management, billing, regulatory reporting | Hours to months |

Data flows **upward** (sensing → insight → decision), while commands flow **downward** (optimization → operations → setpoints). The domains are logical groupings. A single physical device (e.g., an edge gateway) may host functions from several domains.

#### Crosscutting Functions

Crosscutting functions span multiple domains and enable the system's overall qualities. The commonly cited set is below. [Unverified] Exact naming and grouping vary between IIRA releases.

| Crosscutting Function | Role |
| --- | --- |
| **Connectivity** | Secure, reliable data exchange between endpoints, with transport and framework-layer standards |
| **Distributed Data Management** | Placement, replication, synchronization, and governance of data across edge, platform, and enterprise |
| **Industrial Analytics** | Descriptive, diagnostic, predictive, and prescriptive analytics deployed where latency and data gravity dictate |
| **Intelligent and Resilient Control** | Adaptive, autonomous, and fault-tolerant control behavior |
| **Trustworthiness** | Assurance of safety, security, reliability, resilience, and privacy |
| **Integrability, Interoperability, Composability** | Ability to combine components from different vendors and evolve the system over time |

### System Characteristics (Trustworthiness)

IIRA treats the following as *system characteristics* that must be addressed across all viewpoints:

| Characteristic | Definition (informal) | Example Engineering Measure |
| --- | --- | --- |
| **Safety** | The system does not endanger people, assets, or the environment | Safety instrumented functions, independent safety PLCs |
| **Security** | Protection against unauthorized access or manipulation | Device identity, network segmentation, signed firmware |
| **Reliability** | Continued correct operation over a specified time | Redundant sensors, watchdogs |
| **Resilience** | Ability to withstand and recover from disruption | Graceful degradation, local autonomy when the cloud is unreachable |
| **Privacy** | Control over personal and sensitive data | Data minimization, anonymization at the edge |

A simple availability model for a component with mean time between failures $MTBF$ and mean time to repair $MTTR$:

$$A = \frac{MTBF}{MTBF + MTTR}$$

**Example:** with $MTBF = 4000$ h and $MTTR = 4$ h, $A = 4000/4004 \approx 0.999$. For $n$ independent redundant units in parallel, the combined availability is $A_{sys} = 1 - (1 - A)^n$. Real systems have common-cause failures, so treat this as an upper-bound estimate.

### Implementation Viewpoint: Architectural Patterns

#### Three-Tier Architecture Pattern

The three-tier pattern is the central implementation pattern of IIRA. A short refresher on the networks:

- **Proximity network:** connects sensors, actuators, devices, and control systems to the edge gateway.
- **Access network:** connects the edge tier to the platform tier (wired, cellular, or satellite).
- **Service network:** connects the platform tier to the enterprise tier and other services.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" font-family="Arial, sans-serif" font-size="13">
<title>IIRA Three-Tier Implementation Pattern (svg_diagram)</title>
<rect x="0" y="0" width="900" height="440" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">IIRA Three-Tier Implementation Pattern (svg_diagram)</text>
<rect x="10" y="60" width="140" height="300" rx="8" fill="#eeeeee" stroke="#333333" />
<text x="80" y="85" text-anchor="middle" font-weight="bold" fill="#111111">Devices</text>
<text x="80" y="125" text-anchor="middle" fill="#111111">Sensors</text>
<text x="80" y="155" text-anchor="middle" fill="#111111">Actuators</text>
<text x="80" y="185" text-anchor="middle" fill="#111111">PLCs / Controllers</text>
<text x="80" y="215" text-anchor="middle" fill="#111111">Machines</text>
<rect x="205" y="60" width="185" height="300" rx="8" fill="#dbeafe" stroke="#1e3a8a" />
<text x="297" y="85" text-anchor="middle" font-weight="bold" fill="#111111">Edge Tier</text>
<text x="297" y="125" text-anchor="middle" fill="#111111">Gateway / edge compute</text>
<text x="297" y="155" text-anchor="middle" fill="#111111">Protocol translation</text>
<text x="297" y="185" text-anchor="middle" fill="#111111">Local analytics</text>
<text x="297" y="215" text-anchor="middle" fill="#111111">Local control loop</text>
<rect x="455" y="60" width="185" height="300" rx="8" fill="#dcfce7" stroke="#14532d" />
<text x="547" y="85" text-anchor="middle" font-weight="bold" fill="#111111">Platform Tier</text>
<text x="547" y="125" text-anchor="middle" fill="#111111">Device management</text>
<text x="547" y="155" text-anchor="middle" fill="#111111">Data management</text>
<text x="547" y="185" text-anchor="middle" fill="#111111">Analytics / ML</text>
<text x="547" y="215" text-anchor="middle" fill="#111111">Orchestration</text>
<rect x="705" y="60" width="185" height="300" rx="8" fill="#fef3c7" stroke="#78350f" />
<text x="797" y="85" text-anchor="middle" font-weight="bold" fill="#111111">Enterprise Tier</text>
<text x="797" y="125" text-anchor="middle" fill="#111111">Domain applications</text>
<text x="797" y="155" text-anchor="middle" fill="#111111">Decision support</text>
<text x="797" y="185" text-anchor="middle" fill="#111111">ERP / MES / CMMS</text>
<text x="797" y="215" text-anchor="middle" fill="#111111">End-user interfaces</text>
<line x1="150" y1="290" x2="205" y2="290" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<text x="178" y="275" text-anchor="middle" font-size="10" fill="#111111">Proximity</text>
<line x1="390" y1="290" x2="455" y2="290" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<text x="422" y="275" text-anchor="middle" font-size="10" fill="#111111">Access</text>
<line x1="640" y1="290" x2="705" y2="290" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<text x="672" y="275" text-anchor="middle" font-size="10" fill="#111111">Service</text>

<text x="450" y="395" text-anchor="middle" fill="`#111111`">Data flows right: telemetry and events. Control and configuration flow left.</text>

<text x="450" y="418" text-anchor="middle" fill="`#111111`">Security, safety, and resilience span all tiers.</text>

</svg>

| Tier | Responsibilities | Placement Considerations |
| --- | --- | --- |
| **Edge** | Collect data, translate protocols, run time-critical analytics and control, buffer during outages | Close to assets for latency, bandwidth, and autonomy |
| **Platform** | Aggregate, store, and analyze data from many edges, manage devices and models, orchestrate workflows | Cloud or data center, with elastic compute |
| **Enterprise** | Domain-specific applications, decision support, integration with business systems | Business-network resources |

#### Gateway-Mediated Edge Connectivity and Management

For legacy or resource-constrained devices that cannot speak modern IP protocols or be directly managed, an **edge gateway** mediates connectivity. It performs protocol bridging (e.g., Modbus to MQTT), local data aggregation, device identity brokering, and remote management. It is also the primary enforcement point for security policy at the OT/IT boundary.

#### Layered Databus Pattern

A **databus** is a logical connectivity layer providing data-centric publish/subscribe communication among components, typically with quality-of-service (QoS) policies. In the layered databus pattern, databuses are stacked by scope: a **local databus** inside a machine or cell for deterministic, low-latency exchange, and higher-level databuses at the plant or enterprise level. Gateways bridge the layers and filter or aggregate data. Data Distribution Service (DDS) is a common implementation technology for databuses. OPC UA PubSub and MQTT can serve at some layers, depending on QoS and determinism requirements.

### Connectivity and Security Frameworks

IIC published companion frameworks that detail crosscutting functions. The key ideas are summarized here without relying on external context.

**Connectivity framework.** A layered model separating *transport* (moving bits) from *framework* (structured data exchange semantics). It identifies core connectivity standards: **DDS**, **OPC UA**, **oneM2M**, and **Web Services**. Its purpose is to help architects choose among them by comparing QoS, discovery, and data-model support.

**Industrial Internet Security Framework (IISF).** It decomposes security into functional building blocks:

| IISF Building Block | Purpose |
| --- | --- |
| Endpoint protection | Hardware root of trust, secure boot, device identity |
| Communications and connectivity protection | Authenticated, encrypted channels, segmentation |
| Security monitoring and analysis | Detect and analyze threats and anomalies |
| Security configuration and management | Policy distribution, patching, credential lifecycle |
| Data protection | Confidentiality, integrity, and retention controls |
| Security model and policy | Governance and risk-based policies tying the above together |

**Analytics framework.** It guides where analytic models run (edge versus cloud), what data they need, and how to manage model lifecycle, balancing latency, bandwidth, privacy, and compute.

### Applying IIRA: A Design Process

1. **Identify stakeholders and concerns.** Interview business, operations, IT, safety, and security owners.
2. **Define the business viewpoint.** Write objectives with measurable key performance indicators (KPIs).
3. **Model usage.** Capture roles, activities, and tasks, including failure and maintenance scenarios.
4. **Derive functions.** Allocate required functions to the five domains and identify crosscutting needs.
5. **Choose patterns and technologies.** Apply the three-tier, gateway, and databus patterns and select protocols per layer.
6. **Evaluate trustworthiness.** Perform safety hazard analysis and threat modeling across all views.
7. **Establish traceability.** Maintain correspondences from objectives to functions to components.
8. **Iterate.** Use implementation feedback (cost, performance) to revise earlier viewpoints.

#### Sizing at the Edge

Raw sensor data volume at an edge gateway aggregating $N$ channels sampled at $f_s$ Hz with $b$ bits per sample:

$$R = N \cdot f_s \cdot b$$

**Example:** $N = 200$ vibration channels, $f_s = 1000$ Hz, $b = 16$ bits gives $R = 200 \times 1000 \times 16 = 3.2 \times 10^{6}$ bit/s (3.2 Mbit/s) per gateway. Forwarding raw data from many gateways to a cloud is usually uneconomical, which is why edge feature extraction is a standard IIRA design choice.

An illustrative end-to-end latency budget for a closed-loop decision spanning tiers:

$$T_{e2e} = T_{sense} + T_{prox} + T_{edge} + T_{access} + T_{platform} + T_{return}$$

Control loops requiring millisecond response must close in the **Control domain at the edge or device tier**. Only loops tolerating $T_{access} + T_{platform}$ latency (often tens to hundreds of milliseconds or more, depending on the network) should depend on the platform tier.

### Example: Predictive Maintenance for CNC Machines

#### Four-Viewpoint Walkthrough

| Viewpoint | Content |
| --- | --- |
| **Business** | Objective: reduce unplanned spindle downtime and scrap. Capabilities: condition monitoring, remaining-useful-life estimation, maintenance scheduling. Concerns: ROI, operator safety, warranty obligations. |
| **Usage** | Roles: machine operator, maintenance planner, reliability engineer. Activities: monitor machine health, receive alert, schedule intervention, confirm repair, feed outcome back to the model. |
| **Functional** | Control: spindle drive control, vibration sensing. Information: feature extraction, historian, model scoring. Operations: model deployment and device management. Application: maintenance dashboard. Business: work-order creation in the maintenance system. |
| **Implementation** | Edge gateway per cell with a local databus. MQTT or OPC UA PubSub to the platform. Platform hosts the time-series store and model training. Enterprise tier integrates with the maintenance management system. |

```mermaid
sequenceDiagram
    participant SEN as Vibration Sensor
    participant GW as Edge Gateway
    participant PLT as Platform Tier
    participant APP as Maintenance Application
    participant ERP as Maintenance System
    SEN->>GW: Raw samples (proximity network)
    GW->>GW: Extract features, score anomaly
    GW->>PLT: Publish features and anomaly score (access network)
    PLT->>PLT: Store, run RUL model
    PLT->>APP: Health event
    APP->>ERP: Create work order (service network)
    ERP-->>APP: Order confirmed
    APP-->>PLT: Repair outcome (label for retraining)
    PLT-->>GW: Updated model version
```

#### Edge Gateway Implementation Sketch

The following Python sketch shows an edge gateway computing a rolling z-score on a vibration feature and publishing results over MQTT. The `read_rms_vibration` function is a placeholder for the actual sensor interface. Behavior may vary across `paho-mqtt` versions. Version 2.x requires an explicit callback API version argument, as used below.

```python
import json
import time
import collections
import statistics

import paho.mqtt.client as mqtt

WINDOW = 200           # samples in the rolling baseline
Z_LIMIT = 3.5          # anomaly threshold (tune per asset)
TOPIC = "plant1/cell3/cnc07/health"
BROKER_HOST = "platform.example.local"
BROKER_PORT = 8883     # TLS port; configure certificates for real deployments

baseline = collections.deque(maxlen=WINDOW)


def read_rms_vibration() -> float:
    """Placeholder: return RMS vibration (mm/s) from the proximity network."""
    raise NotImplementedError


def score(value: float) -> float:
    """Rolling z-score against the recent baseline."""
    if len(baseline) < 30:
        return 0.0
    mean = statistics.fmean(baseline)
    std = statistics.pstdev(baseline) or 1e-9
    return (value - mean) / std


def main() -> None:
    client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="cnc07-gw")
    client.tls_set()   # use CA, client cert, and key in production
    client.connect(BROKER_HOST, BROKER_PORT, keepalive=60)
    client.loop_start()

    while True:
        value = read_rms_vibration()
        z = score(value)
        baseline.append(value)

        payload = {
            "asset": "cnc07",
            "ts": time.time(),
            "rms_mm_s": value,
            "z": round(z, 3),
            "anomaly": abs(z) > Z_LIMIT,
        }
        # QoS 1: at-least-once delivery to the platform tier
        client.publish(TOPIC, json.dumps(payload), qos=1)
        time.sleep(1.0)


if __name__ == "__main__":
    main()
```

**Output**

An example message published on `plant1/cell3/cnc07/health`:

```json
{"asset": "cnc07", "ts": 1759640000.12, "rms_mm_s": 4.81, "z": 4.127, "anomaly": true}
```

This design keeps raw high-rate data at the edge and forwards compact features, matching the sizing rationale above. A real deployment would also add store-and-forward buffering for resilience when the access network is down.

#### Architecture-as-Code Traceability Manifest

A lightweight way to keep correspondences between viewpoints is a version-controlled manifest:

```yaml
system: cnc-predictive-maintenance
business:
  objectives:
    - id: OBJ-1
      statement: Reduce unplanned spindle downtime
      kpi: unplanned_downtime_hours_per_month
usage:
  activities:
    - id: ACT-1
      role: maintenance-planner
      task: review health alerts and schedule intervention
      satisfies: [OBJ-1]
functional:
  functions:
    - id: FN-1
      domain: information
      name: anomaly scoring
      supports: [ACT-1]
    - id: FN-2
      domain: business
      name: work-order creation
      supports: [ACT-1]
implementation:
  components:
    - id: CMP-1
      tier: edge
      realizes: [FN-1]
      tech: python-gateway, mqtt
    - id: CMP-2
      tier: enterprise
      realizes: [FN-2]
      tech: rest-api
trustworthiness:
  - characteristic: security
    applies_to: [CMP-1, CMP-2]
    measure: mutual TLS, signed model artifacts
```

A script can validate that every objective is supported by at least one function and every function is realized by a component, which makes gaps visible during review.

### Relationship to RAMI 4.0 and Other Models

**RAMI 4.0** (Reference Architectural Model Industrie 4.0) is a three-axis model with *layers* (asset, integration, communication, information, functional, business), a *life cycle and value stream* axis, and *hierarchy levels* (product through connected world). IIRA and RAMI 4.0 were designed for compatible goals but organize concerns differently, so the IIC and the German Plattform Industrie 4.0 published a joint alignment document.

| IIRA Element | Approximate RAMI 4.0 Correspondence |
| --- | --- |
| Business viewpoint | Business layer |
| Functional viewpoint (domains) | Functional and information layers |
| Implementation viewpoint, connectivity | Communication and integration layers |
| Control domain, devices | Asset layer, field and control device levels |
| Three-tier (edge, platform, enterprise) | Hierarchy levels from field device to connected world |

[Inference] This table is a simplified mental map, not an official one-to-one mapping. The two models are not isomorphic, so use the joint alignment document for detailed work.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating IIRA as a product spec | Unbounded, vague "compliance" claims | Use it to structure and document your own architecture |
| Skipping the business and usage viewpoints | Technically sound system with no measurable value | Define KPIs and roles before choosing technology |
| Cloud-only analytics | Latency, bandwidth cost, and loss of autonomy during outages | Place functions by timescale and data gravity |
| Bolting on security late | Expensive rework, exposed OT networks | Apply IISF building blocks from the first design review |
| Ignoring lifecycle | Unpatched devices, stale models | Plan provisioning, update, and decommissioning flows |
| Confusing domains with physical tiers | Rigid designs | Remember that one device can host functions from several domains |

**Conclusion**

IIRA gives IIoT and CPS teams a disciplined way to move from business objectives to concrete deployments while keeping safety, security, and resilience visible throughout. Its four viewpoints structure communication across disciplines, its functional domains offer a complete checklist of capabilities, and its implementation patterns provide proven starting topologies. Used with traceability and companion frameworks, it reduces integration risk in complex Industry 4.0 systems.

**Related Topics**

- IIC Connectivity Framework and core connectivity standards (DDS, OPC UA, oneM2M)
- Industrial Internet Security Framework (IISF) building blocks
- Industrial Analytics Framework and edge-versus-cloud model placement
- RAMI 4.0 and the Asset Administration Shell
- ISO/IEC/IEEE 42010 architecture description practice
- Edge computing architectures and gateway design
- Digital twin architectures in industrial systems
- OPC UA information modeling and PubSub
- Safety and security co-engineering (IEC 61508, IEC 62443)