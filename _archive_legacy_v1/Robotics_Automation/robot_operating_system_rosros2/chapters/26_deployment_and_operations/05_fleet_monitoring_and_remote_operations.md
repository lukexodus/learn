## Fleet Monitoring and Remote Operations


### Overview

Fleet monitoring and remote operations covers the tooling and architecture needed to observe, diagnose, and intervene in the operation of multiple deployed robots from a central location, rather than a single robot connected to a local developer workstation. This spans telemetry collection, remote log aggregation, health/status dashboards, and remote command/teleoperation capabilities, all built on top of standard ROS 2 mechanisms but extended to work across unreliable networks and at fleet scale.

### Why Fleet Monitoring Differs from Single-Robot Debugging

- **Network reliability**: Fleet-connected robots often operate over cellular, Wi-Fi, or intermittent connections rather than the stable local network assumed by default ROS 2 DDS discovery.
- **Scale**: Tools built for introspecting one robot's ROS graph (`rqt_graph`, `ros2 topic echo`) do not scale to observing dozens or hundreds of robots simultaneously; aggregation and summarization become necessary.
- **Security boundary**: Exposing a robot's ROS 2 graph directly to a remote operator's network raises security considerations absent in a closed lab network, requiring authenticated, bounded interfaces rather than raw DDS exposure.
- **Bandwidth constraints**: Streaming full-resolution sensor data (camera, LiDAR) to a remote operator continuously is often infeasible; monitoring systems typically transmit reduced telemetry with on-demand high-bandwidth streams.

### Architecture Pattern

```mermaid
flowchart LR
    subgraph Robot["Each Robot"]
        A[ROS 2 Node Graph] --> B[Telemetry Agent]
        B --> C[Local Buffer/Cache]
    end
    C -->|Uplink: cellular/Wi-Fi| D[Cloud/Central Gateway]
    D --> E[Time-Series Database]
    D --> F[Log Aggregation Store]
    E --> G[Fleet Dashboard]
    F --> G
    G --> H[Operator]
    H -->|Remote Command Channel| D
    D -->|Downlink| Robot
```

A typical fleet monitoring architecture separates the robot-side telemetry agent (subscribing to relevant ROS 2 topics and forwarding a summarized/sampled subset) from the central aggregation and visualization layer, connected via a bridging protocol suited to unreliable, bandwidth-constrained links rather than raw DDS.

### Telemetry Collection

- **Selective topic subscription**: A dedicated monitoring node subscribes to a curated set of topics (battery state, diagnostic status, position estimate) rather than mirroring the entire graph, keeping uplink bandwidth manageable.
- **`diagnostic_updater` / `diagnostic_aggregator`**: Standard ROS 2 packages for publishing structured health/status information (`diagnostic_msgs/msg/DiagnosticArray`) from individual nodes, which an aggregator then rolls up into a fleet-visible health summary.
- **Sampling and downsampling**: High-frequency topics (IMU, joint states) are typically downsampled before uplink transmission, since full-rate data is rarely needed for a dashboard view and would saturate constrained links.
- **Store-and-forward buffering**: Telemetry agents buffer data locally during connectivity gaps and forward once connectivity resumes, avoiding data loss during intermittent network conditions common in field deployments.

```python
from diagnostic_updater import Updater, DiagnosticTask
from diagnostic_msgs.msg import DiagnosticStatus

class BatteryCheck(DiagnosticTask):
    def __init__(self):
        super().__init__("Battery Status")

    def run(self, stat):
        voltage = get_battery_voltage()
        if voltage < 10.5:
            stat.summary(DiagnosticStatus.ERROR, "Battery critically low")
        elif voltage < 11.5:
            stat.summary(DiagnosticStatus.WARN, "Battery low")
        else:
            stat.summary(DiagnosticStatus.OK, "Battery nominal")
        stat.add("Voltage", str(voltage))
        return stat
```

### Bridging to Cloud/Central Infrastructure

Direct DDS connectivity across wide-area, NAT-traversed, or cellular networks is generally impractical due to multicast discovery assumptions and firewall traversal issues. Common bridging approaches:

- **MQTT bridges**: MQTT's publish/subscribe model and lightweight footprint suit constrained, intermittent links well; ROS 2 packages exist to bridge selected topics to/from an MQTT broker for cloud ingestion.
- **`rosbridge_suite` (WebSocket/JSON)**: Exposes ROS 2 topics/services over a WebSocket connection, usable for both dashboard visualization and remote command paths, commonly paired with a web-based operator UI.
- **Vendor fleet management platforms**: Commercial and open-source fleet management systems (e.g., Formant, Freedom Robotics, and similar categories of product) provide pre-built telemetry agents, dashboards, and remote access tooling rather than requiring a fully custom-built pipeline. [Unverified: specific product feature sets and current market positioning change frequently; treat named vendor capabilities as illustrative rather than a current feature comparison.]
- **`ROS_DISCOVERY_SERVER` over VPN**: For scenarios requiring genuine DDS-level connectivity (rather than a bridged subset), routing DDS traffic over a VPN with centralized discovery avoids multicast traversal issues, though this exposes more of the graph than a purpose-built telemetry bridge would.

### Fleet Dashboards

A central dashboard typically aggregates:

- **Health/status overview**: Per-robot summary derived from `diagnostic_aggregator` output — OK/WARN/ERROR states per subsystem.
- **Position/map view**: Real-time or near-real-time robot locations, often overlaid on a shared map for fleets operating in the same physical area.
- **Battery and resource metrics**: Charted over time via a time-series database (e.g., InfluxDB, TimescaleDB, Prometheus) feeding a visualization layer (Grafana or a custom web dashboard).
- **Alerting**: Threshold- or anomaly-based alerts (battery critically low, node crash detected, connectivity lost) routed to operators via standard notification channels rather than requiring continuous dashboard monitoring.

### Remote Command and Teleoperation

- **Bounded command interfaces**: Rather than exposing arbitrary ROS 2 service/action calls to remote operators, production systems typically expose a curated, validated command set (pause, resume, return-to-base, teleoperation mode) to limit the blast radius of a compromised or erroneous remote command.
- **Teleoperation video/control streaming**: Low-latency video streaming (WebRTC is common for its NAT traversal and low-latency properties) paired with a control input channel for direct remote driving, used as a fallback when autonomous operation is paused or fails.
- **Command acknowledgment and timeout handling**: Remote commands over unreliable links should include acknowledgment and timeout/retry logic; a fire-and-forget command over a flaky cellular link risks being silently dropped.
- **Safety interlocks**: Remote teleoperation systems typically retain local safety behaviors (obstacle stopping, e-stop) that are not overridable by the remote link, since network latency/loss makes purely remote-controlled safety enforcement unreliable.

```mermaid
flowchart TD
    A[Operator Issues Command] --> B[Central Gateway Validates Command]
    B --> C{Command in Allowed Set?}
    C -->|No| D[Reject, Log Attempt]
    C -->|Yes| E[Forward to Robot via Uplink]
    E --> F[Robot Acknowledges Receipt]
    F --> G{Local Safety Checks Pass?}
    G -->|No| H[Robot Rejects/Holds, Reports Reason]
    G -->|Yes| I[Execute Command]
```

### Log Aggregation

- **Centralized log shipping**: Forwarding `journalctl`/application logs from each robot to a central log store (e.g., an ELK/OpenSearch stack, or a managed logging service) enables post-incident analysis without requiring physical or remote shell access to the affected device.
- **rosbag-based incident capture**: Some fleets configure automatic rosbag recording triggered by anomaly detection (a fault code, an unexpected stop) and upload the relevant bag segment for detailed offline analysis, rather than continuously recording and uploading full-rate bags from every robot.
- **Correlation with telemetry**: Effective incident diagnosis typically requires correlating aggregated logs with the telemetry timeline (battery state, position, diagnostic status) around the same timestamp window.

### Security Considerations

- Remote access channels should use authenticated, encrypted connections (TLS for MQTT/WebSocket bridges) rather than relying on network-level obscurity.
- Command channels warrant stricter authentication/authorization than read-only telemetry channels, given the physical consequences of an unauthorized command reaching a robot.
- Exposing raw DDS discovery across an open or lightly-secured network significantly increases attack surface compared to a purpose-built, bounded bridge protocol, and is generally discouraged for production fleet deployments over untrusted networks.

### Common Pitfalls

- Streaming full-resolution sensor topics to a central dashboard by default, saturating cellular uplinks and drowning out the operationally relevant summary telemetry.
- Exposing the full ROS 2 graph/DDS layer to remote operators instead of a bounded, purpose-built command/telemetry interface, expanding both bandwidth needs and security exposure.
- No store-and-forward buffering for telemetry, causing silent data gaps during connectivity interruptions that are common in field environments.
- Remote commands without acknowledgment/timeout handling, leading to operator uncertainty about whether a command was actually received and executed.
- Relying solely on remote safety enforcement for teleoperation, rather than retaining local, network-independent safety interlocks on the robot itself.

**Related Topics**

- `diagnostic_updater` and `diagnostic_aggregator` Usage
- MQTT and `rosbridge_suite` Bridging Patterns
- Deploying on Edge Hardware
- Time-Series Databases and Dashboarding (Grafana)
- WebRTC for Low-Latency Teleoperation
- Log Aggregation and Incident Diagnosis
- ROS_DISCOVERY_SERVER for Multi-Host Networks