## Telemetry, Data Logging, and Instrumentation


### Definition and Purpose

Telemetry, data logging, and instrumentation comprise the sensing, acquisition, transmission, and storage infrastructure that captures a system's internal and external state during test execution — from Hardware-in-the-Loop (HIL) rigs through Vehicle/Robot-in-the-Loop testing to open field trials — so that behavior can be reconstructed, analyzed, and verified against requirements after the fact, and, where needed, observed in real time during execution. Without adequate instrumentation, even a perfectly executed test yields no usable verification evidence: the value of any test stage is bounded by what its data collection layer actually captures.

The discipline spans three related but distinct functions:

- **Instrumentation:** The physical and software sensors, probes, and measurement points added to (or already present in) the Device Under Test (DUT) and its test environment to make internal and external state observable.
- **Data logging:** The onboard or rig-side recording of instrumented signals to persistent storage at sufficient fidelity and duration for later analysis.
- **Telemetry:** The real-time transmission of a (typically reduced) subset of that data to a remote monitoring or control system during test execution, enabling live observation, safety oversight, and immediate anomaly response.

### Position Across the V&V Progression

$$\text{MIL/SIL} \rightarrow \text{PIL/HIL} \rightarrow \text{VIL/RIL} \rightarrow \text{Field Trial}$$

Instrumentation requirements grow in scope and complexity at each stage: MIL/SIL logging is typically simple structured data output from a single host process; HIL logging must capture real-time signal traces with microsecond-level timing fidelity across many I/O channels; VIL/RIL and field trials require full sensor-raw-data capture, real-time telemetry for safety oversight, and environmental/contextual metadata that earlier stages do not need.

### Instrumentation Design

#### Signal Selection and Observability Planning

Every test stage should define, in advance, the specific signals required to verify its test objectives — controller internal state (planner decisions, filter estimates, mode/state-machine transitions), raw and processed sensor data, actuator commands, and diagnostic/fault flags. Retrofitting instrumentation after a test campaign has begun is costly and often impossible for physical field trials, making upfront observability planning a first-order design activity rather than an afterthought.

#### Non-Intrusive vs. Intrusive Instrumentation

- **Non-intrusive:** Logging accomplished via existing debug/diagnostic interfaces (e.g., reading internal variables via a debugger/trace port, or tapping an existing communication bus) without modifying the production code path — preferred wherever feasible since it minimizes the risk of the instrumentation itself altering timing or behavior (a concern sometimes termed a "probe effect").
- **Intrusive:** Additional logging code compiled directly into the DUT firmware, or additional physical sensors added specifically for test purposes — sometimes unavoidable for signals not otherwise observable, but requiring explicit verification that the added instrumentation does not itself perturb real-time timing margins established during HIL testing.

#### Physical Sensor Instrumentation (Field/Track Testing)

Beyond the DUT's own production sensors, test-specific instrumentation frequently includes: high-grade reference IMUs/GPS for independent ground truth, external cameras for third-person incident reconstruction, strain gauges or accelerometers for structural/mechanical validation, and environmental sensors (temperature, humidity, lighting) providing context metadata.

### Data Logging Architecture

```mermaid
flowchart LR
    subgraph DUT["Device Under Test (svg_diagram)"]
        APPCODE["Application / Control Software"]
        DEBUGIF["Debug / Trace Interface"]
        SENSORS["Production Sensors"]
    end
    subgraph LOGGER["Onboard Data Logger (svg_diagram)"]
        BUFFER["High-Speed Ring Buffer"]
        STORAGE["Persistent Storage<br/>(SSD, removable media)"]
        TIMESTAMP["Common Time Reference<br/>(PTP / GNSS-disciplined clock)"]
    end
    subgraph TELE["Telemetry Subsystem (svg_diagram)"]
        COMPRESS["Downsampling / Compression"]
        RADIO["Wireless Uplink"]
    end
    subgraph GROUND["Remote Monitoring (svg_diagram)"]
        DASH["Live Telemetry Dashboard"]
        ALERT["Automated Anomaly Alerting"]
    end

    APPCODE --> DEBUGIF
    SENSORS --> DEBUGIF
    DEBUGIF --> BUFFER
    TIMESTAMP --> BUFFER
    BUFFER --> STORAGE
    BUFFER --> COMPRESS
    COMPRESS --> RADIO
    RADIO --> DASH
    DASH --> ALERT
```

#### Sampling Rate and Storage Sizing

Logging rate must be matched to the fastest dynamics relevant to the test objective — a full-rate capture of a 10 kHz current-control loop generates dramatically more data volume than a 100 Hz vehicle-dynamics log, directly driving storage and bandwidth requirements:

$$D = \sum_{i=1}^{N} f_i \cdot b_i \cdot t$$

where $D$ is total data volume, $f_i$ is the sample rate of signal $i$, $b_i$ is its per-sample size in bytes, $N$ is the number of logged signals, and $t$ is the logging duration — a calculation that typically must be performed during instrumentation planning to correctly size storage media and network bandwidth, particularly for long-duration field trials or high-bandwidth sensors such as camera/LIDAR raw streams.

#### Ring Buffers and Pre-Trigger Capture

For event-driven analysis (e.g., capturing the moments surrounding a fault, disengagement, or anomaly), a continuously overwritten ring buffer retains a rolling window of recent data; upon a trigger condition, both the buffered pre-event data and a defined post-event window are committed to persistent storage — essential for reconstructing the lead-up to an event that could not be predicted in advance.

#### Time Synchronization

All logged data streams — from HIL rig I/O boards to distributed field-trial sensors — must share a common, precise time reference (commonly Precision Time Protocol, PTP, or a GNSS-disciplined clock) so that signals originating from physically or logically separate subsystems can be correlated on a single timeline during post-test analysis. Without common time synchronization, cross-referencing a controller's internal decision against the sensor data that triggered it becomes unreliable.

### Telemetry Design for Real-Time Oversight

Telemetry differs from full data logging in that it must operate within available real-time bandwidth constraints, requiring deliberate content and rate reduction:

- **Downsampling:** Transmitting a reduced-rate subset of high-frequency signals sufficient for human/automated monitoring without requiring full-fidelity bandwidth.
- **Event-driven transmission:** Sending full-detail data only upon trigger conditions (fault flags, out-of-bounds values) rather than continuously.
- **Compression:** Lossy or lossless compression of telemetry payloads, particularly relevant for image/video-based monitoring feeds.
- **Prioritized channel allocation:** Safety-critical signals (health status, fault flags, position) are typically given guaranteed bandwidth/priority over diagnostic or convenience data on a shared wireless link.

### Data Schema and Metadata Standardization

Consistent data schemas across test stages (SIL, PIL, HIL, VIL/RIL, field trial) — using matching signal names, units, and timestamp conventions — substantially simplify cross-stage back-to-back comparison and root-cause triage, since a discrepancy investigation often requires directly comparing a field-observed signal trace against the corresponding HIL or SIL reference trace.

| Metadata Field | Purpose |
| --- | --- |
| Test/trial identifier | Unique traceability to test plan and requirements |
| Software/firmware version | Correlate behavior to specific build |
| Environmental conditions | Context for interpreting results |
| Time synchronization reference | Enable cross-subsystem correlation |
| Instrumentation configuration | Reproducibility of the specific logging setup used |

### Example: HIL Logging Configuration (Conceptual)

```yaml
# Logging configuration for a HIL regression test session
log_session:
  time_reference: PTP
  channels:
    - name: motor_current_phase_a
      rate_hz: 10000
      source: fpga_fast_loop
    - name: vehicle_speed_estimate
      rate_hz: 1000
      source: controller_debug_port
    - name: fault_flags
      rate_hz: 1000
      trigger: on_change
  ring_buffer:
    pre_trigger_ms: 500
    post_trigger_ms: 2000
    trigger_condition: "fault_flags != 0"
  storage:
    format: binary_timestamped
    max_session_size_gb: 50
```

### Post-Test Data Analysis Workflow

1. **Ingestion and validation:** Confirm logged data completeness (no dropped samples, valid time synchronization) before analysis proceeds.
2. **Signal alignment:** Merge multi-source data streams onto a common timeline using the shared time reference.
3. **Automated pass/fail evaluation:** Apply predefined assertions (tolerance bounds, timing requirements) to generate objective test verdicts.
4. **Anomaly triage:** For flagged discrepancies, replay the relevant data segment through earlier-stage tools (SIL/HIL replay) where feasible to isolate root cause.
5. **Archival and traceability:** Store results with linkage to the originating test plan, requirement, and software/hardware configuration for certification/audit purposes.

### Advantages

- Provides the objective evidentiary basis for all verification claims across every V&V stage — without adequate instrumentation, a passed test cannot be defended as genuine evidence.
- Enables root-cause diagnosis of field/track anomalies by supporting data replay through earlier, more controllable verification stages.
- Real-time telemetry supports live safety oversight during hazardous or field testing, enabling rapid anomaly response before an event escalates.
- Standardized schemas and time synchronization across stages substantially reduce the effort required for cross-stage back-to-back comparison.

### Limitations

- High-rate, high-channel-count instrumentation generates substantial data volumes, creating storage, bandwidth, and post-processing cost that scales with test campaign duration and fidelity.
- Intrusive instrumentation risks altering the DUT's real-time timing behavior (probe effect), requiring explicit verification that added logging does not itself compromise the very timing margins established during HIL testing.
- Telemetry bandwidth constraints inherently force a trade-off between real-time observability and data completeness; critical detail may be available only in the full post-trial log, not during live monitoring.
- Time synchronization and schema consistency require deliberate cross-team engineering discipline; inconsistent conventions across test stages materially increase root-cause triage effort. [Unverified] The specific instrumentation fidelity and bandwidth budgets appropriate for a given program are system- and criticality-dependent and are not governed by a single universal figure.

### Related Standards and Practices

- **ISO 26262 / DO-178C:** Both require traceable verification evidence, which in practice depends on adequately designed data logging and instrumentation across test stages.
- **IEEE 1588 (Precision Time Protocol):** Commonly referenced standard underlying common time synchronization across distributed logging and telemetry subsystems.
- **Program- and OEM-specific data schema standards:** Many organizations maintain internal signal-naming and logging-format conventions to support cross-stage traceability; these are typically internal rather than governed by a single public standard. [Unverified] Specific schema conventions vary by organization and program.

**Next Steps**

- Hardware-in-the-Loop (HIL) Test Rig Design
- Field Trial Planning and Execution
- Time Synchronization Architectures (PTP, GNSS-Disciplined Clocks)
- Incident Root-Cause Analysis and Data Replay Techniques
- Requirements Traceability Across MIL/SIL/PIL/HIL/Field Test Stages
- Statistical Reliability Demonstration and Confidence Interval Methods
- Test Track and Controlled Environment Design