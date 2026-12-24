## Digital Twins in Automation


### Overview

A **digital twin** is a virtual representation of a physical asset, process, or system that is linked to its real-world counterpart by data. In PLC-based automation, a digital twin mirrors machines, production lines, or entire plants so that engineers can simulate, validate, monitor, and optimize behavior without (or in parallel with) touching the physical equipment. The twin consumes data from PLCs, sensors, and drives, and it can feed results (parameters, setpoints, predictions, alarms) back into the control system.

**Key Points**

- A digital twin is more than a static 3D model or a simulation: it maintains a **live or periodically synchronized data connection** to the physical asset.
- In PLC contexts, twins are used across the lifecycle: design, virtual commissioning, operation, maintenance, and modernization.
- Twins range from simple data-driven mirrors of a single motor to physics-based, multi-domain models of an entire production system.
- The PLC remains the deterministic controller of the physical process. The twin generally acts as an advisory, validation, or optimization layer unless it has been explicitly validated for closed-loop use.

---

### Core Concepts

#### Digital Model, Digital Shadow, and Digital Twin

Terminology varies between vendors and standards bodies. A commonly used classification is based on the direction of data flow:

| Concept | Physical → Virtual Data Flow | Virtual → Physical Data Flow | Typical Use |
| --- | --- | --- | --- |
| Digital Model | Manual or none | Manual or none | Design, offline simulation |
| Digital Shadow | Automatic | Manual | Monitoring, analytics, reporting |
| Digital Twin | Automatic | Automatic (or closed feedback) | Optimization, predictive control, adaptive behavior |

[Inference] In practice, many products marketed as "digital twins" are closer to digital shadows, since automated write-back to the physical system is often restricted for safety and validation reasons.

#### Types of Twins in Automation

- **Component/Asset twin:** A single device such as a drive, pump, robot, or valve.
- **Machine twin:** A complete machine, including mechanics, kinematics, actuators, sensors, and its PLC program.
- **Line/Cell twin:** Multiple machines with material flow, buffers, and interlocks.
- **Process twin:** Continuous or batch processes (thermal, fluid, chemical) with dynamic models.
- **Plant/System twin:** Aggregated view across production, logistics, energy, and utilities.
- **Performance/Organizational twin:** KPIs, scheduling, and resource flows (often tied to MES/ERP).

#### Model Fidelity

Fidelity is the degree to which the twin reproduces real behavior. Higher fidelity increases development effort and compute cost.

- **Behavioral (signal-level):** Reproduces I/O responses (for example, a cylinder extends in 300 ms after the valve output is set).
- **Kinematic/geometric:** Includes 3D geometry, collision, and motion.
- **Physics-based (first-principles):** Differential equations for dynamics, thermal, and fluid behavior.
- **Data-driven:** Statistical or machine-learning models trained on historical data.
- **Hybrid:** Physics-based structure with data-driven parameter identification or correction.

---

### Architecture

#### Layered Reference Architecture

```mermaid
flowchart TB
    subgraph Physical["Physical Layer"]
        A[Machine, Sensors, Actuators]
        B[PLC and Drives]
        A <--> B
    end
    subgraph Conn["Connectivity Layer"]
        C[OPC UA / MQTT / Fieldbus Gateway]
    end
    subgraph Data["Data and Model Layer"]
        D[Time-Series Store]
        E[Asset Information Model]
        F[Simulation and Physics Models]
        G[ML Models]
    end
    subgraph App["Application Layer"]
        H[Monitoring and Visualization]
        I[Predictive Maintenance]
        J[What-If Simulation]
        K[Virtual Commissioning]
    end
    B <--> C
    C --> D
    D --> E
    E --> F
    E --> G
    F --> H
    G --> I
    F --> J
    F --> K
    J -.->|Validated parameters| C
    I -.->|Alerts / advisory setpoints| C
```

#### Synchronization Modes

- **Real-time (streaming):** Continuous data via OPC UA subscriptions or MQTT for live mirroring. Latency depends on network and infrastructure.
- **Near-real-time (event-driven):** Updates on state changes, alarms, or batch completions.
- **Periodic (batch):** Scheduled uploads, appropriate for slowly changing assets or long-term analytics.
- **Offline replay:** Recorded PLC data is replayed into the twin for debugging and analysis.

#### Where the Twin Runs

- **On the controller or edge device:** Low latency; limited compute. Suitable for lightweight models and anomaly detection.
- **On-premises server:** Higher compute for physics simulation and multi-machine models.
- **Cloud:** Elastic compute and fleet-wide analytics; higher latency and dependence on connectivity.
- **Hybrid:** Lightweight twin at the edge, heavyweight simulation and training in the cloud.

---

### Data Foundations

#### Data Sources from PLCs

- Process variables (temperatures, pressures, positions, speeds)
- Actuator commands and feedback
- Machine states and modes (for example, ISA-88 or PackML state models)
- Alarms, events, and diagnostic buffers
- Program version and configuration metadata
- Drive and device parameters

#### Information Modeling

A twin needs structured semantics, not just raw tags.

- **OPC UA information models and companion specifications** describe machine types, variables, and methods in a standardized way.
- **Asset Administration Shell (AAS)** from the Industrie 4.0 / Platform Industrie 4.0 ecosystem provides a standardized digital representation of an asset with submodels (nameplate, documentation, operational data).
- **AutomationML (IEC 62714)** exchanges plant engineering data (topology, geometry, kinematics, logic).
- **FMI/FMU (Functional Mock-up Interface)** packages simulation models as portable components ("Functional Mock-up Units") for co-simulation across tools.
- **DTDL (Digital Twins Definition Language)** and similar JSON-based schemas are used by some cloud platforms to describe twin structures. [Unverified] Exact features vary by platform version.

#### Data Quality Requirements

- Consistent units and scaling
- Source timestamping aligned by NTP or PTP
- Stable tag naming and namespace conventions
- Handling of missing, out-of-range, or stale data
- Versioned models tied to PLC program versions

---

### Key Use Cases in PLC-Based Automation

#### 1. Virtual Commissioning

Control software is tested against a simulated machine before the physical machine is built or installed.

**Modes of virtual commissioning:**

- **Model-in-the-Loop (MIL):** Both controller logic and plant model run in simulation software.
- **Software-in-the-Loop (SIL):** The actual PLC program runs on a virtual PLC (PLC simulator) connected to the plant model.
- **Hardware-in-the-Loop (HIL):** A real PLC is connected via real or emulated I/O to the simulated plant.

**Benefits:** Earlier detection of logic errors, shorter on-site commissioning, safer testing of fault and collision scenarios.

**Limitations:** Virtual PLCs may not perfectly replicate timing, scan-cycle behavior, or vendor-specific runtime quirks. Behavior may vary by vendor and version, so validate timing-sensitive logic on real hardware.

#### 2. Condition Monitoring and Predictive Maintenance

The twin compares expected behavior (from a model) with actual measurements. Residuals indicate degradation.

$$r(t) = y_{\text{measured}}(t) - \hat{y}_{\text{model}}(t)$$

An alarm can be raised when the residual exceeds a threshold or when a statistical test signals a persistent shift:

$$|r(t)| > k \cdot \sigma_r$$

where $\sigma_r$ is the standard deviation of the residual under healthy conditions and $k$ is a chosen sensitivity factor (commonly 3, though the appropriate value depends on the process and acceptable false-alarm rate).

#### 3. Process Optimization

The twin runs what-if experiments (changing setpoints, recipes, speeds, or buffer sizes) to find improved operating points, which are then validated and applied through the PLC via controlled change management.

#### 4. Operator Training

A simulated machine tied to a real or virtual HMI lets operators practice startup, changeover, and fault handling without production risk.

#### 5. Line Balancing and Throughput Analysis

Discrete-event simulation of a production line estimates bottlenecks and buffer sizing.

$$\text{Throughput} = \frac{1}{\max_i \, T_{c,i}}$$

where $T_{c,i}$ is the cycle time of station $i$ in a serial line without buffering effects. This is an idealized bound; real lines have blocking, starvation, and failures that lower actual throughput.

#### 6. Energy Management

Twins model energy consumption per machine state (idle, standby, production) to identify savings and validate energy-saving strategies.

#### 7. Retrofit and Change Validation

Proposed PLC program changes or layout changes are tested on the twin before deployment to reduce downtime and risk.

---

### Modeling Approaches

#### Physics-Based Modeling

A first-order thermal system, common in heating zones, is modeled as:

$$C \frac{dT}{dt} = P(t) - \frac{T(t) - T_{\text{amb}}}{R}$$

where $C$ is thermal capacitance, $R$ is thermal resistance to ambient, $P(t)$ is heater power, $T$ is temperature, and $T_{\text{amb}}$ is ambient temperature. The time constant is $\tau = RC$.

Discrete-time form for implementation (forward Euler, sample time $\Delta t$):

$$T_{k+1} = T_k + \frac{\Delta t}{C}\left(P_k - \frac{T_k - T_{\text{amb}}}{R}\right)$$

#### Data-Driven Modeling

Regression, time-series models, or neural networks learn behavior from historical PLC data. Advantages are speed of development and coverage of hard-to-model effects; drawbacks are extrapolation risk outside the training range and the need for good-quality labeled data.

#### Hybrid Modeling

A physics model provides structure, while parameters (for example $R$ and $C$) are estimated online from data, allowing the twin to track wear and environmental changes.

#### Discrete-Event Modeling

Used for material flow, queues, and resource sharing. Entities move through stations with stochastic or deterministic processing times.

---

### Practical Examples

#### Example 1: Simple Behavioral Machine Twin in Python (Virtual Plant for SIL Testing)

This sketch simulates a heated tank plant model. It could be connected to a PLC (real or virtual) through OPC UA so the PLC's control logic can be tested. Endpoint, node IDs, and library details must be adapted to the target environment.

```python
import asyncio
from asyncua import Server

# Physical parameters (assumed for illustration)
C = 5000.0      # J/K thermal capacitance
R = 0.05        # K/W thermal resistance
T_AMB = 20.0    # degC
DT = 0.1        # s simulation step
P_MAX = 2000.0  # W heater max power

async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/twin/")
    idx = await server.register_namespace("urn:example:tank-twin")

    obj = await server.nodes.objects.add_object(idx, "TankTwin")
    temp = await obj.add_variable(idx, "Temperature", T_AMB)
    heater_cmd = await obj.add_variable(idx, "HeaterCmdPct", 0.0)
    await heater_cmd.set_writable()   # PLC writes the heater command here

    T = T_AMB
    async with server:
        while True:
            cmd = await heater_cmd.read_value()
            cmd = max(0.0, min(100.0, cmd))
            P = P_MAX * cmd / 100.0
            # Forward Euler integration of thermal model
            T = T + (DT / C) * (P - (T - T_AMB) / R)
            await temp.write_value(float(T))
            await asyncio.sleep(DT)

asyncio.run(main())
```

**Output**

The OPC UA server exposes `Temperature` (read by the PLC as its process value) and `HeaterCmdPct` (written by the PLC's PID output). The PLC's control loop can then be tuned and its alarm logic tested without a physical tank.

**Key Points**

- Wall-clock pacing with `asyncio.sleep` is not deterministic. For strict timing studies, use a simulation framework with a controlled time base.
- Match the PLC's OPC UA client update rate to the model step to avoid aliasing.

#### Example 2: PLC-Side Structured Text Interface for Twin Synchronization

The PLC program can package data for the twin with a status word, a heartbeat, and validity flags, so the twin can detect stale or invalid data.

```iecst
FUNCTION_BLOCK FB_TwinInterface
VAR_INPUT
    rTemperature : REAL;
    rSetpoint    : REAL;
    eMachineState: INT;        // e.g., 0=Idle, 1=Run, 2=Fault
END_VAR
VAR_OUTPUT
    stTwinData   : ST_TwinData;
END_VAR
VAR
    tonHeartbeat : TON;
    bHeartbeat   : BOOL;
    udiSeq       : UDINT;
END_VAR

// Heartbeat toggles every 500 ms so the twin can detect loss of update
tonHeartbeat(IN := NOT tonHeartbeat.Q, PT := T#500MS);
IF tonHeartbeat.Q THEN
    bHeartbeat := NOT bHeartbeat;
    udiSeq := udiSeq + 1;
END_IF

stTwinData.rTemperature := rTemperature;
stTwinData.rSetpoint    := rSetpoint;
stTwinData.eState       := eMachineState;
stTwinData.bHeartbeat   := bHeartbeat;
stTwinData.udiSequence  := udiSeq;
stTwinData.bValid       := (rTemperature > -50.0) AND (rTemperature < 500.0);
```

with the supporting structure:

```iecst
TYPE ST_TwinData :
STRUCT
    rTemperature : REAL;
    rSetpoint    : REAL;
    eState       : INT;
    bHeartbeat   : BOOL;
    udiSequence  : UDINT;
    bValid       : BOOL;
END_STRUCT
END_TYPE
```

**Output**

A single structured object that an OPC UA client or MQTT publisher can transmit atomically, with a sequence counter and heartbeat for detecting communication loss.

#### Example 3: Residual-Based Anomaly Detection in the Twin

```python
import numpy as np

class ResidualMonitor:
    def __init__(self, k=3.0, window=500):
        self.k = k
        self.window = window
        self.residuals = []

    def update(self, y_measured, y_model):
        r = y_measured - y_model
        self.residuals.append(r)
        if len(self.residuals) > self.window:
            self.residuals.pop(0)
        if len(self.residuals) < 50:
            return False, r   # Not enough history for a baseline
        sigma = np.std(self.residuals[:-1], ddof=1)
        return abs(r) > self.k * sigma, r
```

**Key Points**

- The baseline window should be established under known-healthy operation; otherwise, degradation may be absorbed into the baseline.
- Consider operating-mode-dependent baselines (for example, separate thresholds for startup and steady state).

#### Example 4: MQTT Payload for a Twin State Update

```json
{
  "assetId": "urn:plant1:line2:press07",
  "timestamp": "2026-09-30T08:15:42.120Z",
  "state": "RUNNING",
  "metrics": {
    "cycleTimeMs": 1840,
    "hydraulicPressureBar": 182.4,
    "oilTempC": 46.7
  },
  "quality": "GOOD",
  "programVersion": "2.4.1",
  "sequence": 918233
}
```

---

### Virtual Commissioning Workflow

```mermaid
flowchart LR
    A[Mechanical and Electrical Design] --> B[Build Plant Model<br/>Geometry, Kinematics, Behavior]
    B --> C[Map I/O List<br/>PLC Tags to Model Signals]
    C --> D[Develop PLC Program]
    D --> E{Test Mode}
    E -->|MIL| F[Simulated Logic + Model]
    E -->|SIL| G[Virtual PLC + Model]
    E -->|HIL| H[Real PLC + Simulated I/O]
    F --> I[Test Scenarios<br/>Sequences, Faults, Interlocks]
    G --> I
    H --> I
    I --> J{Pass?}
    J -->|No| D
    J -->|Yes| K[Deploy to Physical Machine]
    K --> L[Compare Twin vs. Real Behavior]
    L -.->|Model calibration| B
```

**Steps in Detail**

1. **Define scope:** Decide which functions (sequencing, safety interlocks, motion, recipes) must be tested virtually.
2. **Build or import the plant model:** From CAD, AutomationML, or a library of validated component models.
3. **Create the I/O mapping:** Bind each PLC input/output to a model signal; keep the mapping under version control.
4. **Write scenario tests:** Nominal runs, edge cases, sensor failures, emergency stops, power-loss recovery.
5. **Automate test execution:** Scripted regression suites run on every program change.
6. **Deploy and calibrate:** After installation, measure real behavior and update model parameters.

---

### Platform and Tool Landscape

The following examples illustrate the market; capabilities and product names change and should be verified against current vendor documentation.

| Category | Examples |
| --- | --- |
| PLC vendor simulation and twin tools | Siemens (PLCSIM Advanced, NX MCD, Process Simulate, SIMIT, Xcelerator portfolio), Rockwell Automation (Emulate3D, Studio 5000 Simulation Interface), Beckhoff (TwinCAT with simulation interfaces), Schneider Electric (EcoStruxure Machine Expert with simulation options), Mitsubishi and others with vendor simulators |
| Multi-domain simulation | MATLAB/Simulink, Modelica-based tools, Ansys Twin Builder |
| Discrete-event and factory simulation | Siemens Plant Simulation, FlexSim, AnyLogic, Simio |
| 3D and physics platforms | NVIDIA Omniverse and similar platforms, game-engine-based tools |
| Cloud twin services | Azure Digital Twins, AWS IoT TwinMaker, other cloud IoT platforms |
| Open-source and standards | Eclipse Ditto, Eclipse BaSyx (Asset Administration Shell), FMI/FMU tooling, open OPC UA stacks |

---

### Integration Patterns with PLCs

- **OPC UA client/server:** The twin acts as an OPC UA client subscribing to PLC data, or the twin exposes an OPC UA server that a PLC or virtual PLC consumes.
- **Vendor simulation APIs:** Direct coupling to PLC simulators (shared memory, proprietary interfaces) for high-speed co-simulation.
- **Fieldbus emulation:** Emulated PROFINET, EtherCAT, or EtherNet/IP devices exchanging I/O with a real PLC.
- **MQTT/Sparkplug B:** Publish/subscribe telemetry pipelines feeding cloud or on-premises twins.
- **Message-based write-back:** Twin-generated recommendations sent to a validation service, then to the PLC through a controlled interface (recipe download, parameter set) instead of direct tag writes.

---

### Validation, Fidelity, and Trust

A twin is only useful if it is trustworthy for its intended purpose.

- **Verification:** Does the model implement the intended equations or logic correctly?
- **Validation:** Does the model reproduce measured behavior within tolerance across the operating envelope?
- **Uncertainty quantification:** Report confidence bounds for predictions.
- **Model drift management:** Wear, fouling, and process changes shift real parameters. Recalibrate on a schedule or trigger it when residuals persist.

A common validation metric is root-mean-square error between measurement and prediction:

$$\text{RMSE} = \sqrt{\frac{1}{N}\sum_{i=1}^{N}\left(y_i - \hat{y}_i\right)^2}$$

The acceptable RMSE depends on the process tolerance and the decision the twin supports.

---

### Security and Safety Considerations

- **Safety functions stay in the safety system.** Safety-rated logic (emergency stop, safe torque off, safety interlocks) must reside in certified safety controllers. Twins may test and analyze safety logic but should not replace safety functions.
- **Write-back governance:** Treat any twin-to-PLC data path as a change to the control system. Require authentication, authorization, range checks in the PLC, and audit logging.
- **Network segmentation:** Follow IEC 62443 zone-and-conduit principles; prefer outbound-only connections from the control zone to twin platforms.
- **Data protection:** Twins concentrate process knowledge (recipes, cycle times, performance), which can be intellectual property. Encrypt in transit and at rest, and apply access control.
- **Model integrity:** Sign and version models, and protect them from tampering, since a corrupted model could produce misleading recommendations.
- **Regulated environments:** Validated processes (for example, pharmaceutical or food manufacturing) may require formal validation and change control for twin-influenced decisions.

---

### Benefits and Limitations

| Benefits | Limitations |
| --- | --- |
| Earlier error detection through virtual commissioning | Model development and maintenance effort |
| Reduced downtime and commissioning time | Fidelity gaps between model and reality |
| Safe testing of hazardous or rare scenarios | Data quality and integration complexity |
| Predictive maintenance and optimization | Compute and licensing costs |
| Knowledge retention and operator training | Cybersecurity exposure from added connectivity |
| Fleet-wide learning across similar assets | Skills spanning controls, simulation, data science, and IT |

[Inference] Reported gains in commissioning time and downtime reduction vary widely by project and are not guaranteed; measure results against your own baseline.

---

### Design Guidelines and Best Practices

1. **Start with the decision, not the model.** Define what question the twin answers (for example, "When will this bearing need service?") and choose the minimum fidelity that answers it.
2. **Version everything together.** Tie model versions to PLC program versions, I/O lists, and hardware revisions.
3. **Use standard information models.** OPC UA companion specifications, AAS, and FMI reduce integration effort and lock-in.
4. **Keep the twin's clock honest.** Use source timestamps and synchronized time to align measurements with model outputs.
5. **Handle bad data explicitly.** Detect stale, frozen, or out-of-range values before they enter the model.
6. **Phase the rollout.** Begin with a shadow (read-only) twin; add advisory outputs; only then consider controlled write-back after validation.
7. **Automate regression tests.** Run virtual commissioning scenarios in continuous integration to catch program regressions.
8. **Plan for calibration.** Build a routine to compare twin and plant and update parameters.
9. **Document assumptions.** Record simplifications, valid operating ranges, and known inaccuracies.

---

### Implementation Roadmap

1. **Identify high-value use cases** (for example, a bottleneck machine with frequent unplanned stops).
2. **Assess data availability** from PLCs, drives, and sensors; close gaps with additional instrumentation if needed.
3. **Select modeling approach and tools** appropriate to fidelity and budget.
4. **Build a minimum viable twin** for a single asset.
5. **Validate against real data** and refine the model.
6. **Integrate with operations** (dashboards, alerts, maintenance workflows).
7. **Scale** using templates and standard models across similar assets.
8. **Govern the lifecycle**: ownership, change control, security reviews, and retirement.

---

### Illustration: Physical–Digital Feedback Loop

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="Arial, sans-serif" font-size="13">
<title>Physical-Digital Feedback Loop (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-weight="bold">Physical-Digital Feedback Loop (svg_diagram)</text>
<rect x="30" y="90" width="200" height="130" rx="10" fill="#e6f4ea" stroke="#2e7d32" />
<text x="130" y="115" text-anchor="middle" font-weight="bold">Physical Asset</text>
<text x="130" y="145" text-anchor="middle">Machine / Process</text>
<text x="130" y="165" text-anchor="middle">Sensors, Actuators</text>
<text x="130" y="185" text-anchor="middle">PLC (deterministic)</text>
<rect x="530" y="90" width="200" height="130" rx="10" fill="#e8f0fe" stroke="#3b5998" />
<text x="630" y="115" text-anchor="middle" font-weight="bold">Digital Twin</text>
<text x="630" y="145" text-anchor="middle">Physics + Data Models</text>
<text x="630" y="165" text-anchor="middle">Simulation, Analytics</text>
<text x="630" y="185" text-anchor="middle">Prediction, Optimization</text>
<line x1="230" y1="125" x2="530" y2="125" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="380" y="117" text-anchor="middle" font-size="12">Telemetry (OPC UA / MQTT)</text>
<line x1="530" y1="190" x2="230" y2="190" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="380" y="212" text-anchor="middle" font-size="12">Validated parameters / advisory setpoints</text>
<rect x="300" y="245" width="160" height="34" rx="6" fill="#fff4e5" stroke="#ef6c00" />
<text x="380" y="267" text-anchor="middle" font-size="12">Validation and Governance</text>
<line x1="380" y1="245" x2="380" y2="196" stroke="#ef6c00" stroke-width="1.5" />
</svg>

---

### Common Challenges

- **Fidelity vs. cost:** Over-detailed models are expensive to build and slow to run; under-detailed models mislead.
- **Interoperability:** Heterogeneous tools and proprietary formats complicate model exchange. Standards (FMI, AutomationML, AAS, OPC UA) help but do not eliminate integration work.
- **Timing mismatch:** Simulation time, PLC scan time, and network latency may not align, causing artifacts in virtual commissioning.
- **Legacy equipment:** Older PLCs may lack accessible data or modern protocols; gateways and additional sensors may be required.
- **Organizational silos:** Twins span mechanical, electrical, controls, IT, and data-science teams; unclear ownership leads to stale models.
- **Scalability:** Managing thousands of twin instances requires templating, automated provisioning, and central governance.
- **Return on investment:** Benefits can be difficult to quantify; define KPIs before starting.

---

### Summary

**Conclusion**

Digital twins in automation link virtual models to physical machines and processes through PLC-sourced data, enabling virtual commissioning, condition monitoring, process optimization, training, and change validation. Effective implementations match model fidelity to a specific decision, use standard information models and protocols, maintain rigorous synchronization and validation, and keep deterministic control and safety functions within certified controllers while the twin serves in shadow, advisory, or carefully governed write-back roles. Product capabilities and standards evolve, so confirm details in current vendor and standards documentation.

**Related Topics**

- Virtual commissioning tools and PLC simulators (PLCSIM-style, SIL and HIL setups)
- Asset Administration Shell (AAS) and Industrie 4.0 submodels
- OPC UA information modeling and companion specifications
- Functional Mock-up Interface (FMI/FMU) and co-simulation
- AutomationML and engineering data exchange (IEC 62714)
- Discrete-event simulation for line design and throughput analysis
- Predictive maintenance and remaining-useful-life estimation
- System identification and parameter estimation
- Edge computing and edge-capable PLCs
- Time-Sensitive Networking (TSN) and time synchronization (PTP)
- IEC 62443 cybersecurity for twin-connected control systems
- Cloud twin platforms and IoT data pipelines
- Model validation, verification, and uncertainty quantification