## Telemetry and Remote Monitoring

### Overview

Telemetry and remote monitoring encompass the technologies and design practices used to collect data from geographically dispersed or otherwise inaccessible assets and transmit it to a central monitoring point, typically as part of a broader SCADA architecture. This item covers telemetry-specific communication technologies, data handling strategies, and remote monitoring system design considerations extending beyond the general SCADA architecture already covered.

### Telemetry Within the SCADA Context

Telemetry specifically refers to the automated measurement and wireless (or otherwise remote) transmission of data from a distant source to receiving equipment for monitoring — a functional subset and enabling technology of the broader SCADA architecture concept covered separately, with particular emphasis on the communication link connecting a remote field site to the central monitoring system.

```mermaid
flowchart LR
    A[Remote Sensor/Field Device] --> B[Telemetry Unit/RTU]
    B -->|Wireless or Wide-Area Communication Link| C[Central Monitoring System]
    C --> D[Data Storage, Alarming, Display]
```

### Telemetry Communication Technologies

**Licensed and unlicensed radio:**

- **Licensed radio:** Operates on frequency bands allocated by a national regulatory authority specifically to the licensee, generally offering more predictable interference-free performance since other unrelated users cannot legally operate on the same frequency in the same area, at the cost of licensing fees and application/approval processes.
- **Unlicensed radio (ISM bands):** Operates on unlicensed Industrial, Scientific, and Medical frequency bands (such as 900 MHz or 2.4 GHz ranges, varying by region), avoiding licensing cost and administrative burden but subject to potential interference from other unlicensed users sharing the same band in the vicinity.
- **Spread spectrum techniques:** Many unlicensed industrial radio telemetry products use spread-spectrum modulation techniques, which spread the signal across a wider frequency range in a way that provides some inherent resilience to narrowband interference compared to simple fixed-frequency transmission.

**Cellular telemetry:** Uses commercial cellular network infrastructure (3G, 4G LTE, and increasingly 5G, alongside specialized low-power wide-area cellular technologies such as LTE-M and NB-IoT designed specifically for low-bandwidth, low-power IoT/telemetry applications) to transmit data from remote sites within cellular coverage, avoiding the need for owned radio infrastructure at the cost of ongoing per-site cellular service subscription fees.

**Satellite telemetry:** Used for sites entirely outside cellular and feasible radio-link coverage, typically at higher latency and per-site cost than cellular or radio alternatives, but providing connectivity essentially independent of terrestrial infrastructure availability — relevant for extremely remote pipeline segments, offshore installations, or similar isolated assets.

```mermaid
flowchart TD
    A[Telemetry Communication Selection] --> B{Cellular Coverage Available?}
    B -->|Yes| C[Cellular - LTE-M/NB-IoT or Standard Cellular Data]
    B -->|No| D{Line-of-Sight Radio Path Feasible?}
    D -->|Yes| E[Licensed or Unlicensed Radio]
    D -->|No| F[Satellite Telemetry]
```

### Low-Power Wide-Area Network (LPWAN) Technologies

Beyond traditional cellular and radio telemetry, a category of purpose-built **Low-Power Wide-Area Network** technologies has emerged specifically targeting low-bandwidth, battery-powered, long-range telemetry applications:

- **LoRaWAN:** An open, unlicensed-spectrum LPWAN protocol offering long range (often several kilometers in suitable conditions) at very low power consumption and low data rates, well suited to simple periodic sensor telemetry (level, pressure, temperature readings) rather than high-bandwidth data needs.
- **NB-IoT and LTE-M:** Cellular-carrier-operated LPWAN technologies operating within licensed cellular spectrum, offering similar low-power, long-range characteristics to LoRaWAN but leveraging existing cellular carrier infrastructure and typically providing broader, carrier-managed coverage areas.

[Inference] The specific choice among these LPWAN technologies for a given telemetry application depends on factors including required data rate, acceptable latency, available carrier coverage in the deployment region, and whether an unlicensed self-operated network (favoring LoRaWAN) or carrier-managed service (favoring NB-IoT/LTE-M) better fits the organization's operational and cost preferences, so a general recommendation favoring one technology over another cannot be made without considering the specific deployment context.

### Telemetry Data Characteristics

Telemetry applications, particularly those using constrained/metered communication links, commonly emphasize different data handling characteristics than local, high-bandwidth PLC-to-HMI communication:

- **Low data volume per transmission:** Telemetry payloads are often deliberately kept small (a handful of sensor readings plus status/diagnostic information) to minimize transmission time, power consumption, and, for metered links, data cost.
- **Infrequent or event-driven transmission:** Rather than continuous streaming, many telemetry applications transmit at relatively long fixed intervals (e.g., every 15 minutes to several hours) or specifically upon a significant event/threshold crossing, appropriate to the actual rate of change of the monitored parameter and the communication link's cost/power constraints.
- **Battery life as a primary design constraint:** For solar/battery-powered remote telemetry units, communication frequency and transmission power directly trade off against achievable battery life between maintenance visits, making communication scheduling a first-order design consideration rather than an afterthought.

### Remote Monitoring System Architecture

```mermaid
flowchart TD
    A[Remote Site 1: Sensors + Telemetry Unit] -->|Periodic/Event Transmission| D[Telemetry Gateway/Receiver]
    B[Remote Site 2: Sensors + Telemetry Unit] -->|Periodic/Event Transmission| D
    C[Remote Site 3: Sensors + Telemetry Unit] -->|Periodic/Event Transmission| D
    D --> E[Central SCADA/Monitoring Server]
    E --> F[Alarming, Trending, Reporting]
```

**Telemetry gateway/receiver:** Aggregates incoming transmissions from multiple remote telemetry units (particularly relevant for LoRaWAN and similar network architectures using dedicated gateway hardware) and forwards the collected data to the central SCADA or monitoring server, often via standard IP-based backhaul connectivity from the gateway itself.

### Alarm and Threshold Monitoring for Remote/Unattended Sites

Given that remote telemetry sites are, by definition, typically unattended, remote monitoring systems place particular emphasis on reliable, timely notification of abnormal conditions since no on-site personnel are present to directly observe a developing issue:

- **Threshold-based alerting:** Configuring alarm thresholds on key telemetry parameters (e.g., high level, low pressure, loss of communication itself) that trigger notification to responsible personnel, as covered generally under alarming and event logging.
- **Communication loss as a distinct alarm condition:** Given the inherently less reliable nature of many wide-area telemetry links compared to local wired communication, a loss-of-communication condition itself is typically configured as a distinct, actively monitored alarm condition — the absence of expected periodic data (a "missing heartbeat") is treated as information requiring investigation, rather than passively ignored as simply "no new data."
- **Multi-channel notification:** Critical remote monitoring alarms are often configured to notify responsible personnel through multiple channels (SMS text, email, phone call/paging, or a dedicated notification/dispatch system) to increase the likelihood of timely awareness, particularly for after-hours or unattended-site conditions where a single notification channel might not be reliably observed.

```mermaid
flowchart TD
    A[Remote Site Alarm Condition Detected] --> B[Central Monitoring System]
    B --> C[SMS Notification]
    B --> D[Email Notification]
    B --> E[Phone/Paging Notification]
    B --> F[Dispatch/Work Order System Integration]
```

### Data Buffering and Store-and-Forward for Unreliable Links

As covered under SCADA architecture fundamentals, telemetry units deployed on inherently less reliable wide-area communication links commonly implement local data buffering, storing collected readings during a communication outage and transmitting the accumulated backlog once connectivity is restored — ensuring the central historian record remains complete despite a temporary link interruption, rather than simply losing data recorded during the outage period.

### Security Considerations Specific to Telemetry

Wide-area telemetry communication, particularly over cellular or public network infrastructure, introduces security considerations distinct from a purely local, physically-secured facility network:

- **Encrypted communication:** Telemetry payloads transmitted over public or shared wireless infrastructure should generally be encrypted to protect against interception or tampering, particularly relevant given the physically unattended and potentially less secure nature of many remote telemetry sites compared to a controlled facility environment.
- **Device authentication:** Ensuring the central system can verify that received telemetry data genuinely originates from the expected, authorized remote device rather than a spoofed or unauthorized source, particularly important given the physically exposed nature of many remote telemetry installations.
- **Physical security of remote equipment:** Remote telemetry units are often installed in physically unattended, sometimes publicly accessible locations, making tamper detection and physical security hardening (locked enclosures, tamper-alarm switches) a relevant complementary consideration alongside communication-level security.

### Common Telemetry System Design Pitfalls

- **Underestimating battery life requirements for the actual deployed communication frequency:** Configuring a more frequent transmission schedule than the power budget for a given battery/solar system can sustain, leading to premature power depletion and unexpected communication loss before a scheduled maintenance visit.
- **No distinct alarm for communication loss itself:** Treating an unattended site's silence as merely "no new data" rather than an actively monitored fault condition, delaying awareness of what may be a significant issue (equipment failure, vandalism, or a genuine process condition coinciding with the communication failure).
- **Insufficient link margin/coverage verification before installation:** Deploying radio or cellular telemetry equipment without adequately verifying actual signal coverage/quality at the specific remote site location, leading to unreliable communication discovered only after installation.
- **Overlooking encryption/authentication for telemetry transmitted over public networks:** Leaving remote site data exposed to interception or spoofing risk when transmitted unencrypted over cellular or other shared public communication infrastructure.
- **Single notification channel for critical remote alarms:** Relying on a single notification method that may not be reliably observed, particularly for after-hours or unattended-site alarm conditions warranting prompt response.

**Related Topics:**

- SCADA Architecture Fundamentals
- Remote Terminal Units vs PLCs
- Alarming and Event Logging
- Industrial Cybersecurity for Distributed/Remote Assets
- Pressure, Temperature, Flow, and Level Sensors
- Historian Systems and Time-Series Data Integration