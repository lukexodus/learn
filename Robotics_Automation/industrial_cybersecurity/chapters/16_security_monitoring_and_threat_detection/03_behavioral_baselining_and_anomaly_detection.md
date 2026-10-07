## Behavioral Baselining and Anomaly Detection


### Overview

**Behavioral baselining** is the process of characterizing what "normal" looks like for an environment (its assets, network communications, protocol usage, process values, and user or engineer activity) over a defined observation period. **Anomaly detection** is the continuous comparison of live activity against that baseline, flagging deviations that may indicate compromise, misconfiguration, equipment degradation, or unsafe operation.

Industrial control system (ICS) and operational technology (OT) networks are particularly well suited to this approach. Unlike enterprise IT networks, OT traffic is typically deterministic: the same controllers poll the same devices at fixed intervals using a small, stable set of industrial protocols. Deviations from this regularity are therefore more meaningful than in IT, and signature-based detection alone (which depends on known-bad indicators) cannot cover novel or living-off-the-land activity.

**Key Points**

- Baselining answers "what is normal?"; anomaly detection answers "what is different, and does it matter?"
- OT environments have low entropy: fixed topologies, periodic polling, and limited protocol variety make behavioral models comparatively accurate.
- Anomalies are not necessarily attacks. Process changes, maintenance, commissioning, and equipment faults also cause deviations, so triage requires operational context.
- Anomaly detection complements, rather than replaces, signature, rule-based, and threat-intelligence-driven detection.

### Why Behavioral Detection Matters in Industrial Environments

| Limitation of Signature-Only Detection | How Behavioral Detection Helps |
| --- | --- |
| Cannot detect novel or custom malware | Flags unusual communications regardless of payload |
| Legitimate protocol commands can be abused (for example, a valid Modbus write) | Detects that a command came from an unexpected source or at an unexpected time |
| Attackers using valid credentials and engineering tools | Identifies unusual use of legitimate tools and accounts |
| Insider misuse or operator error | Highlights deviation from normal operating patterns |
| Legacy devices with no logging | Network-derived behavior substitutes for missing host telemetry |

### Categories of Baselines

A comprehensive program builds multiple baseline types, each covering a different detection surface.

#### Asset Baseline

The inventory of known devices, with attributes such as vendor, model, firmware version, role, and network location.

- New, unknown devices appearing on the network
- Devices changing roles (for example, a workstation acting as a server)
- MAC address changes or IP conflicts

#### Communication (Flow) Baseline

Who talks to whom, on which ports, using which protocols, and how often.

- Source, destination, protocol, and port tuples
- Direction of connection initiation (Level 2 polling Level 1, not the reverse)
- Connection frequency, duration, and volume

#### Protocol and Command Baseline

Deep-inspection knowledge of industrial protocol behavior.

- Function codes in use (for example, Modbus read versus write)
- Which hosts are permitted to issue write, program download, or firmware update commands
- Register, tag, or object addresses normally accessed

#### Process Value Baseline

Statistical characterization of the physical process itself.

- Sensor value ranges, rates of change, and correlations between variables
- Setpoint history and typical operating modes
- Cycle times of batch or discrete processes

#### Human and Account Baseline

Activity by engineers, operators, and remote-access users.

- Logon times, source hosts, and session durations
- Use of engineering software (for example, PLC programming tools)
- Vendor remote access windows

#### Temporal Baseline

Normal patterns across time, since OT behavior often varies by shift, day of week, production schedule, and season.

### The Baselining Lifecycle

```mermaid
flowchart TD
    A["1. Define scope and zones<br/>(assets, networks, processes)"] --> B["2. Collect data<br/>(passive network taps, historian, logs)"]
    B --> C["3. Learning period<br/>(observe across operating modes)"]
    C --> D["4. Validate baseline with operations<br/>(remove known-bad, confirm known-good)"]
    D --> E["5. Enable detection<br/>(alerting thresholds and models)"]
    E --> F["6. Triage alerts<br/>(security plus operations)"]
    F --> G{"Legitimate<br/>change?"}
    G -->|Yes| H["7. Update baseline<br/>(controlled, documented)"]
    G -->|No| I["Incident response"]
    H --> E
    I --> E
```

**Key Points**

- **Learning period length:** Long enough to capture all normal operating modes, including startups, shutdowns, batch changeovers, maintenance cycles, and shift patterns. Common practice is days to several weeks; the appropriate duration depends on process cycle length and is environment-specific.
- **Baseline contamination:** If the network is already compromised during learning, malicious behavior becomes part of "normal." Validation by operations and engineering staff, and ideally a review against the intended network design, reduces this risk.
- **Data collection method:** Passive collection (SPAN ports or network taps) is preferred so that monitoring does not add load or risk to fragile devices.

### Detection Techniques

#### Rule-Based Deviation (Allowlist or Whitelist Model)

Once the communication baseline is validated, it can be expressed as an explicit allowlist. Any flow not on the list generates an alert. This is highly effective in stable OT networks but requires disciplined change management to avoid false positives.

**Example: Expressing a communication baseline as rules (illustrative pseudo-policy)**

```plaintext
# Baseline-derived allowlist for Zone: Packaging Line 2
ALLOW  HMI-PL2       -> PLC-PL2-01    tcp/502   func: 0x03, 0x04 (reads), 0x06, 0x10 (writes, operator setpoints)
ALLOW  Historian-01  -> PLC-PL2-01    tcp/502   func: 0x03, 0x04 (reads only), interval ~1s
ALLOW  EngWS-01      -> PLC-PL2-01    tcp/44818 (programming, maintenance window only)

# Everything else in-zone is an anomaly
ALERT  any           -> PLC-PL2-01    (not matched above)
```

#### Statistical Methods

Statistical approaches model numeric features (packet rates, value distributions, inter-arrival times) and flag outliers.

A common approach is the z-score, which measures how many standard deviations an observation lies from the mean:

$$z = \frac{x - \mu}{\sigma}$$

where $x$ is the observed value, $\mu$ is the baseline mean, and $\sigma$ is the baseline standard deviation. An alert may be raised when $|z| > k$ for a chosen threshold $k$ (values such as 3 are commonly used, though the appropriate value depends on the data distribution and the tolerable false-positive rate).

Z-scores assume roughly Gaussian data, which many industrial signals are not. Robust alternatives use the median and median absolute deviation (MAD):

$$M_i = \frac{0.6745\,(x_i - \tilde{x})}{\text{MAD}}$$

where $\tilde{x}$ is the sample median and $\text{MAD} = \text{median}(|x_i - \tilde{x}|)$.

For streaming data where the baseline should adapt gradually, an exponentially weighted moving average (EWMA) is often used:

$$S_t = \alpha x_t + (1 - \alpha) S_{t-1}$$

with smoothing factor $0 < \alpha \le 1$. Smaller $\alpha$ gives smoother, slower-adapting baselines.

**Example: Python z-score check on polling interval**

```python
import numpy as np

# Baseline: observed inter-arrival times (seconds) of Historian polling a PLC
baseline = np.array([1.00, 1.01, 0.99, 1.00, 1.02, 0.98, 1.00, 1.01])
mu = baseline.mean()
sigma = baseline.std(ddof=1)  # sample standard deviation

def is_anomalous(x, mu, sigma, k=3.0):
    z = (x - mu) / sigma
    return abs(z) > k, z

for observed in [1.00, 1.03, 0.35, 5.0]:
    flag, z = is_anomalous(observed, mu, sigma)
    print(f"interval={observed:>5}s  z={z:>8.2f}  anomalous={flag}")
```

**Output** (approximate; exact values depend on floating-point and the baseline sample)

```plaintext
interval= 1.0s  z=    0.00  anomalous=False
interval= 1.03s z=    2.4x  anomalous=False
interval= 0.35s z= -5x.xx  anomalous=True
interval=  5.0s z= 4x.xx   anomalous=True
```

A polling interval collapsing to 0.35 seconds could indicate a scanning tool or a misbehaving client; a gap to 5 seconds could indicate a fault, a dropped link, or a stopped service.

#### Machine Learning Approaches

| Approach | Description | Typical OT Use | Considerations |
| --- | --- | --- | --- |
| Unsupervised clustering (k-means, DBSCAN) | Groups similar behavior; outliers fall outside clusters | Flow behavior grouping | Sensitive to feature scaling and parameters |
| Isolation Forest | Isolates outliers via random partitioning | Multivariate flow or process features | Contamination parameter must be chosen |
| One-class SVM | Learns boundary of normal data | Process state monitoring | Scales poorly on large datasets |
| Autoencoders | Neural networks reconstructing normal input; high reconstruction error suggests anomaly | Multivariate sensor data | Requires clean training data and tuning |
| LSTM and time-series forecasting | Predicts next values; large residuals indicate anomaly | Process variable drift or manipulation | Training cost; explainability is limited |
| Hidden Markov and state-machine models | Model valid sequences of states or commands | Command sequence validation | Requires well-understood process states |

**Example: Isolation Forest on flow features**

```python
import numpy as np
from sklearn.ensemble import IsolationForest

# Features per flow window: [packets/sec, avg_payload_bytes, distinct_dst_ports]
normal = np.array([
    [50, 12, 1], [52, 12, 1], [49, 13, 1], [51, 12, 1], [50, 12, 1],
    [48, 12, 1], [53, 13, 1], [50, 12, 1], [51, 12, 1], [49, 12, 1],
])

model = IsolationForest(n_estimators=100, contamination="auto", random_state=42)
model.fit(normal)

test = np.array([
    [50, 12, 1],     # typical polling
    [400, 12, 1],    # burst traffic
    [55, 12, 45],    # port-scan-like behavior
])
print(model.predict(test))        # 1 = normal, -1 = anomaly
print(model.score_samples(test))  # lower = more anomalous
```

Predictions of `-1` for the second and third rows are expected but not guaranteed, since the model is stochastic and the toy dataset is very small. Real deployments require substantially more data and validation.

#### Process-Aware and Physics-Based Detection

Rather than examining only network traffic, these methods use knowledge of the physical process. A model of expected relationships (for example, tank level, inflow, and outflow obey mass balance) allows detection of manipulated or spoofed sensor data that looks normal at the network layer.

$$\frac{dV}{dt} = Q_{\text{in}} - Q_{\text{out}}$$

If reported level changes are inconsistent with reported flows beyond tolerance, either a sensor is faulty or data is being manipulated. This class of detection is valuable because an attacker who sends perfectly valid protocol messages can still cause physically implausible states.

### Reference Architecture

```mermaid
flowchart LR
    subgraph OT["OT Zones"]
        PLC["PLCs / RTUs"]
        HMI["HMI / SCADA"]
        EWS["Engineering WS"]
    end
    TAP["Network TAP / SPAN"]
    SENSOR["Passive OT Sensor<br/>(DPI of industrial protocols)"]
    HIST["Historian<br/>(process values)"]
    ENGINE["Baseline and Anomaly Engine<br/>(rules, statistics, ML)"]
    SIEM["SIEM / SOC"]
    OPS["Operations and Safety<br/>(triage input)"]

    PLC --- TAP
    HMI --- TAP
    EWS --- TAP
    TAP --> SENSOR
    SENSOR --> ENGINE
    HIST --> ENGINE
    ENGINE --> SIEM
    SIEM --> OPS
    OPS -->|"Baseline feedback"| ENGINE
```

**Key Points**

- Sensors sit passively on mirror ports or taps at zone boundaries and critical segments (for example, between Level 2 and Level 1).
- Process data from the historian enables process-aware detection.
- Alerts flow to a SIEM or SOC, with operations personnel participating in triage.

### Anomaly Types

| Type | Description | ICS Example |
| --- | --- | --- |
| Point anomaly | A single observation is abnormal | One Modbus write to a register never previously written |
| Contextual anomaly | Normal value, abnormal context | A PLC program download at 03:00 outside any maintenance window |
| Collective anomaly | A sequence is abnormal even if each element is normal | Slowly ramping setpoints, each within limits, that together drive the process unsafe |
| Drift | Gradual departure from baseline | Sensor calibration degradation, or slow manipulation |
| Structural anomaly | Topology or role change | A new device bridging two zones |

### Mapping Anomalies to Adversary Behavior

Behavioral alerts are most useful when mapped to adversary techniques. MITRE ATT&CK for ICS provides a common vocabulary; the mappings below are illustrative examples of how observed anomalies relate to tactics.

| Observed Anomaly | Possible Interpretation | Related ATT&CK for ICS Tactic |
| --- | --- | --- |
| New host scanning controllers | Network discovery | Discovery |
| Unexpected write commands from a non-HMI source | Unauthorized command message | Impair Process Control |
| Controller mode change (RUN to PROGRAM) | Manipulation of controller state | Execution or Inhibit Response Function |
| Program download from an unusual workstation | Modify controller tasking or program | Persistence or Execution |
| Sensor values inconsistent with related measurements | Spoofed reporting messages | Evasion or Impair Process Control |
| Vendor remote session outside agreed window | Abuse of external remote services | Initial Access |

### Challenges and Limitations

- **False positives:** Legitimate maintenance, commissioning, recipe changes, and seasonal variation produce alerts. Excess noise leads to alert fatigue. Correlating with change management records and maintenance schedules reduces this.
- **Concept drift:** Process changes, equipment replacement, and production schedule shifts make baselines stale. Baselines need controlled, documented updating.
- **Baseline poisoning:** A patient adversary can gradually shift behavior so that malicious activity is absorbed into the baseline (sometimes called "boiling the frog"). Bounded adaptation rates and periodic human review mitigate this.
- **Encrypted or proprietary protocols:** Deep inspection is limited when traffic is encrypted or protocol dissectors are unavailable, leaving only metadata-level baselining.
- **Limited visibility:** Serial links, local backplane traffic, and out-of-band channels are invisible to network sensors.
- **Explainability:** Complex ML models may flag anomalies without a clear reason, which hinders triage in safety-critical settings. [Inference] Simpler, interpretable models are often preferred first in OT for this reason.
- **Data quality:** Time synchronization errors, missing samples, and sensor noise degrade model accuracy.
- **Operational safety:** Detection tooling must not introduce risk; passive collection is standard practice, and any active querying should be validated with the vendor and operations team.

### Best Practices

1. **Start with asset and communication baselines.** They deliver value quickly and are easier to validate than statistical or ML models.
2. **Involve operations early.** Process engineers can distinguish an unusual-but-benign event from a dangerous one.
3. **Baseline per zone, not globally.** Different zones exhibit different behavior; a single global model blurs distinctions.
4. **Segment the network first.** Zoning per ISA/IEC 62443 makes baselines tighter and detection more precise.
5. **Layer techniques.** Combine allowlisting, statistical checks, and process-aware rules rather than relying on one method.
6. **Integrate with change management.** Automatically suppress or annotate alerts tied to approved work orders.
7. **Tune iteratively.** Adjust thresholds using measured alert volumes and analyst feedback.
8. **Protect the baseline.** Treat baseline data and models as sensitive, integrity-protected assets.
9. **Define response playbooks.** Specify who investigates which anomaly class and how safety considerations affect containment.
10. **Re-baseline after major changes.** Follow a documented process after upgrades, expansions, or reconfiguration.

### Example Triage Workflow

**Scenario:** The anomaly engine raises an alert: "Write command (function code 0x10) to PLC-PL2-01 from 10.20.5.77, not previously seen."

```mermaid
flowchart TD
    A["Alert: new source issuing writes to PLC"] --> B{"Is 10.20.5.77<br/>a known asset?"}
    B -->|No| C["Rogue or unauthorized device:<br/>escalate to incident response"]
    B -->|Yes| D{"Approved work order<br/>or maintenance window?"}
    D -->|Yes| E["Confirm with engineer;<br/>update baseline if permanent"]
    D -->|No| F{"Write values consistent<br/>with process limits?"}
    F -->|Yes| G["Investigate host and account;<br/>possible misuse or misconfiguration"]
    F -->|No| H["Potentially unsafe:<br/>notify operations immediately,<br/>coordinate containment with safety"]
```

### Evaluation Metrics

Detection quality is typically evaluated with the standard confusion-matrix metrics:

$$\text{Precision} = \frac{TP}{TP + FP} \qquad \text{Recall} = \frac{TP}{TP + FN}$$



$$F_1 = \frac{2 \cdot \text{Precision} \cdot \text{Recall}}{\text{Precision} + \text{Recall}}$$

In OT, the tradeoff is asymmetric: missed detections (low recall) may allow physical impact, while excessive false positives (low precision) erode operator trust and lead to ignored alerts. Tuning targets should be set with both security and operations stakeholders.

### Tooling Landscape

| Category | Examples (non-exhaustive) | Notes |
| --- | --- | --- |
| Commercial OT network detection platforms | Nozomi Networks, Claroty, Dragos, Microsoft Defender for IoT, Armis, Forescout | Passive DPI, asset discovery, behavioral and threat detection |
| Open-source network analysis | Zeek (with ICS protocol parsers), Suricata, Wireshark | Flexible but require integration and tuning effort |
| Historian and time-series analytics | OSIsoft PI (AVEVA PI), InfluxDB, TimescaleDB | Source data for process-aware models |
| SIEM and analytics | Splunk, Elastic, Microsoft Sentinel | Correlation, dashboards, alert management |

Product capabilities and naming change over time; consult current vendor documentation before selection.

**Conclusion**

Behavioral baselining and anomaly detection exploit the regularity of industrial environments to identify threats that signature-based tools miss. Effective programs combine validated asset, communication, protocol, and process baselines with layered detection techniques (allowlists, statistics, machine learning, and physics-based models), and integrate operations staff in triage. The principal challenges (false positives, drift, baseline poisoning, and limited visibility) are managed through careful scoping, controlled baseline updates, and continuous tuning. Detection results should always be interpreted in operational context, since deviation alone does not distinguish attack from legitimate change.

**Related Topics**

- Passive network monitoring and deep packet inspection of industrial protocols
- Asset discovery and OT inventory management
- MITRE ATT&CK for ICS detection engineering
- Zeek and Suricata for ICS protocol analysis
- Process-aware and physics-based intrusion detection
- Time-series anomaly detection with machine learning
- Alert triage, tuning, and reducing false positives
- SIEM integration and OT log correlation
- Change management integration for detection suppression
- Incident response playbooks for OT anomalies