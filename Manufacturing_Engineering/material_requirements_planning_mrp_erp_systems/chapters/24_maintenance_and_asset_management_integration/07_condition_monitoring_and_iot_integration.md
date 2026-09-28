## Condition Monitoring and IoT Integration

### Overview

Condition Monitoring and IoT Integration provides the sensing and data infrastructure that makes Predictive Maintenance (PdM) operationally feasible. Where RCM analysis determines *which* assets and failure modes justify condition-based tasks, condition monitoring technology and IoT architecture determine *how* that condition data is captured, transmitted, analyzed, and converted into actionable maintenance triggers within the EAM/ERP ecosystem.

### Core Concepts

**Condition Monitoring**

The process of measuring specific parameters of asset condition (vibration, temperature, oil quality, ultrasonic emission, electrical signature) over time to detect degradation trends before functional failure occurs.

**Industrial Internet of Things (IIoT)**

The network of sensors, edge devices, gateways, and connectivity protocols that collect and transmit equipment condition data from the shop floor to analytics and enterprise systems.

**Edge Computing**

Data processing performed locally at or near the sensor/machine, reducing latency and bandwidth requirements before data is transmitted upstream — often used for real-time anomaly detection or data filtering/aggregation.

**Digital Twin**

A virtual representation of a physical asset, synchronized with real-time condition data, used to simulate behavior, predict remaining useful life, or test maintenance scenarios without physical intervention.

**OT/IT Convergence**

The integration of Operational Technology (PLCs, SCADA, sensors) with Information Technology (ERP, cloud analytics, databases) — a foundational architectural challenge in industrial IoT deployment.

### Common Condition Monitoring Techniques

| Technique | Measures | Typical Application |
| --- | --- | --- |
| Vibration Analysis | Amplitude/frequency spectrum of mechanical vibration | Rotating equipment (motors, pumps, fans, bearings) |
| Thermography (Infrared) | Surface temperature patterns | Electrical connections, bearings, insulation degradation |
| Oil Analysis | Contamination, wear particles, chemical breakdown | Gearboxes, hydraulic systems, engines |
| Ultrasonic Analysis | High-frequency acoustic emissions | Bearing defects, compressed air/gas leaks, electrical arcing |
| Motor Current Signature Analysis (MCSA) | Electrical current waveform anomalies | Motor rotor/stator faults, load issues |
| Acoustic Emission | Stress wave signals from crack propagation | Structural integrity, pressure vessels |
| Ultrasonic Thickness Testing | Material wall thickness | Corrosion/erosion monitoring in piping, tanks |

### IoT Architecture for Condition Monitoring

```mermaid
flowchart TB
    subgraph Field["Field Layer"]
        A1[Vibration Sensor]
        A2[Temperature Sensor]
        A3[PLC/SCADA Tags]
        A4[Oil Analysis - Manual/Inline]
    end
    subgraph Edge["Edge Layer"]
        B[Edge Gateway]
        C[Local Data Filtering/Aggregation]
        D[Edge Anomaly Detection]
    end
    subgraph Cloud["Platform Layer"]
        E[Time-Series Database / Historian]
        F[Analytics Engine / ML Models]
        G[Digital Twin Simulation]
    end
    subgraph Enterprise["Enterprise Layer"]
        H[EAM/CMMS Notification Engine]
        I[MRP - Spare Parts Dependent Demand]
        J[APS - Capacity Adjustment]
        K[Maintenance Dashboard/Analytics]
    end

    A1 --> B
    A2 --> B
    A3 --> B
    A4 --> E
    B --> C
    C --> D
    D -->|Threshold Exceeded| H
    C --> E
    E --> F
    F --> G
    F -->|Anomaly/RUL Prediction| H
    H --> I
    H --> J
    E --> K
    F --> K
```

### Data Flow and Processing Pipeline

1. **Acquisition** — Sensors sample physical parameters at a defined frequency (vibration sensors often sample in the kHz range for spectral analysis)
2. **Edge Preprocessing** — Raw signal filtering, noise reduction, and feature extraction (e.g., converting raw vibration waveform into FFT spectrum) occur close to the source to reduce data volume
3. **Transmission** — Processed data or extracted features are transmitted via industrial protocols (OPC-UA, MQTT, Modbus TCP) to a central historian or cloud platform
4. **Storage** — Time-series databases optimized for high-frequency sequential data (distinct from relational ERP databases) store historical trends
5. **Analysis** — Threshold rules, statistical process control, or machine learning models evaluate current readings against baselines/trained patterns
6. **Alerting** — Anomalies exceeding defined thresholds generate a notification, typically via API integration into the EAM/CMMS notification queue
7. **Enterprise Action** — The notification triggers standard maintenance planning workflow (as covered in Work Orders and Planning), and dependent spare parts demand flows into MRP

### Common Integration Protocols

| Protocol | Layer | Typical Use |
| --- | --- | --- |
| OPC-UA | Field-to-Edge/Enterprise | Standardized industrial data exchange, widely adopted for PLC/SCADA integration |
| MQTT | Edge-to-Cloud | Lightweight publish/subscribe messaging for constrained IoT devices |
| Modbus TCP/RTU | Field | Legacy PLC/sensor communication |
| REST/API (JSON) | Cloud-to-Enterprise | Condition monitoring platform to EAM/CMMS/ERP integration |

### Remaining Useful Life (RUL) Estimation

Analytics platforms combine current condition readings with historical failure signatures to estimate time-to-failure, feeding the P-F interval concept from RCM analysis into a quantified prediction:

$$RUL_t = f(x_1, x_2, \ldots, x_n, t)$$

where $x_i$ represents extracted condition features (vibration RMS, temperature trend, spectral peaks) at time $t$. Approaches range in complexity from simple threshold/trend extrapolation to trained machine learning models (regression, survival analysis, or deep learning architectures such as LSTMs for sequential sensor data). [Inference] Model architecture selection is highly implementation- and vendor-specific; no single approach is universally standard across industries.

### Integration with MRP/ERP Beyond Maintenance Triggering

- **Dependent Demand Generation** — A PdM alert with an estimated RUL window generates advance dependent demand for spare parts through standard MRP explosion against the maintenance BOM, timed to the predicted failure window rather than a fixed calendar interval
- **Dynamic Capacity Adjustment** — Capacity planning/APS systems can incorporate RUL-based risk flags to proactively reserve maintenance windows in the schedule before failure occurs, rather than reactively inserting emergency downtime
- **Quality Correlation** — Condition trends can be cross-referenced with quality inspection results (Quality Management module) to identify whether equipment degradation is contributing to product quality drift, not just downtime risk

### Example: Sensor-to-Work-Order Flow

A vibration sensor on a critical pump transmits data every 60 seconds via MQTT to an edge gateway. The edge layer computes a rolling RMS velocity value and forwards it to a cloud time-series database. A trained anomaly detection model flags a gradual upward trend consistent with early-stage bearing wear, estimating an RUL of approximately 3 weeks. This triggers:

1. A notification auto-created in the EAM/CMMS system, referencing the specific asset and failure mode
2. A planner reviews and creates a maintenance work order targeted within the RUL window
3. MRP checks spare bearing stock; insufficient quantity triggers a purchase requisition with expedited routing given the 3-week window
4. The scheduler reserves a maintenance slot coordinated with production, avoiding both premature (wasteful) and reactive (high-risk) intervention timing

### Key Points

- Condition monitoring technology selection should follow RCM analysis output — instrumenting assets without a documented failure mode/consequence justification wastes sensor investment
- OT/IT convergence (bridging shop-floor protocols like Modbus/OPC-UA with enterprise IT systems like ERP APIs) is typically the most significant architectural and organizational challenge in IoT-enabled maintenance programs, often more than the sensor technology itself
- Edge processing reduces bandwidth and latency but shifts some analytical complexity to distributed devices, requiring careful firmware/model deployment and update management
- Data quality (sensor calibration, sampling rate adequacy, signal noise) directly determines the reliability of downstream RUL predictions — poor sensor data produces false positives/negatives that erode trust in the PdM program
- Cybersecurity for IIoT devices (network segmentation, secure protocols) is a material concern given that condition monitoring networks often bridge previously air-gapped OT environments to enterprise IT

[Inference] Specific analytics platform architectures, ML model choices, and protocol stacks vary substantially across vendors and are evolving rapidly; the architecture described represents common industry patterns rather than a fixed standard.

### Related Topics

- Reliability Centered Maintenance (RCM) and P-F Curve Analysis
- Preventive, Predictive, and Corrective Maintenance Strategy
- Digital Twin Modeling for Asset Simulation
- OT/IT Convergence and Industrial Cybersecurity
- Time-Series Database Architecture for Industrial Data
- Machine Learning for Remaining Useful Life Prediction