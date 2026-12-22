## IIoT Use Cases: Asset Tracking, Condition Monitoring, and Remote Operations


### Overview

Industrial IoT (IIoT) connects physical assets (machines, vehicles, tools, pallets, pipelines, substations) to computing infrastructure so that their state can be observed, analyzed, and acted upon. Three use-case families account for a large share of production IIoT deployments:

| Use Case | Core Question | Primary Data | Typical Action |
| --- | --- | --- | --- |
| **Asset Tracking** | *Where is it, and what is its status?* | Position, identity, movement, environment | Locate, geofence, audit chain of custody, optimize utilization |
| **Condition Monitoring** | *How healthy is it?* | Vibration, temperature, current, pressure, acoustic, oil | Detect faults, schedule maintenance, predict remaining useful life |
| **Remote Operations** | *Can I observe and control it from elsewhere?* | Telemetry, video, alarms, setpoints, commands | Supervise, tune, diagnose, teleoperate, update |

All three rely on the same layered IIoT reference architecture. A brief refresher on the layers follows, since the use cases map onto them.

**Refresher: IIoT layered architecture.** Sensing and actuation devices produce data. An edge tier performs local acquisition, protocol translation, filtering, and low-latency control. A connectivity tier (wired fieldbus, Wi-Fi, cellular, LPWAN) moves data. A platform tier ingests, stores, models, and exposes data. An application tier delivers analytics, dashboards, and workflows to people and enterprise systems (ERP, CMMS, MES).

**(svg_diagram) IIoT use cases mapped onto the architecture**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" font-family="Arial, Helvetica, sans-serif">
<title>IIoT Use Cases Mapped onto the Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="470" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">IIoT Use Cases Mapped onto the Architecture (svg_diagram)</text>

<rect x="20" y="45" width="720" height="85" rx="8" fill="#e8f0fe" stroke="#3b5fc0" />
<text x="32" y="64" font-size="12" font-weight="bold" fill="#1a2f6b">APPLICATION TIER</text>
<rect x="40" y="72" width="205" height="48" rx="6" fill="#ffffff" stroke="#3b5fc0" />
<text x="142" y="92" text-anchor="middle" font-size="12" fill="#111">Asset map, geofence alerts,</text>
<text x="142" y="108" text-anchor="middle" font-size="12" fill="#111">utilization reports</text>
<rect x="277" y="72" width="205" height="48" rx="6" fill="#ffffff" stroke="#3b5fc0" />
<text x="380" y="92" text-anchor="middle" font-size="12" fill="#111">Health dashboards, CMMS work</text>
<text x="380" y="108" text-anchor="middle" font-size="12" fill="#111">orders, RUL forecasts</text>
<rect x="515" y="72" width="205" height="48" rx="6" fill="#ffffff" stroke="#3b5fc0" />
<text x="617" y="92" text-anchor="middle" font-size="12" fill="#111">HMI/SCADA web, teleoperation</text>
<text x="617" y="108" text-anchor="middle" font-size="12" fill="#111">console, AR remote assist</text>

<rect x="20" y="145" width="720" height="85" rx="8" fill="#e7f6ec" stroke="#2f8a4f" />
<text x="32" y="164" font-size="12" font-weight="bold" fill="#154d2a">PLATFORM TIER</text>
<rect x="40" y="172" width="205" height="48" rx="6" fill="#ffffff" stroke="#2f8a4f" />
<text x="142" y="192" text-anchor="middle" font-size="12" fill="#111">Location engine, device</text>
<text x="142" y="208" text-anchor="middle" font-size="12" fill="#111">registry, event store</text>
<rect x="277" y="172" width="205" height="48" rx="6" fill="#ffffff" stroke="#2f8a4f" />
<text x="380" y="192" text-anchor="middle" font-size="12" fill="#111">Time-series DB, feature store,</text>
<text x="380" y="208" text-anchor="middle" font-size="12" fill="#111">ML model serving</text>
<rect x="515" y="172" width="205" height="48" rx="6" fill="#ffffff" stroke="#2f8a4f" />
<text x="617" y="192" text-anchor="middle" font-size="12" fill="#111">Command service, digital twin,</text>
<text x="617" y="208" text-anchor="middle" font-size="12" fill="#111">audit log, RBAC</text>

<rect x="20" y="245" width="720" height="85" rx="8" fill="#fff4e0" stroke="#c77d12" />
<text x="32" y="264" font-size="12" font-weight="bold" fill="#6b4208">CONNECTIVITY TIER</text>
<rect x="40" y="272" width="205" height="48" rx="6" fill="#ffffff" stroke="#c77d12" />
<text x="142" y="292" text-anchor="middle" font-size="12" fill="#111">BLE, UWB, RFID, LoRaWAN,</text>
<text x="142" y="308" text-anchor="middle" font-size="12" fill="#111">NB-IoT / LTE-M, GNSS</text>
<rect x="277" y="272" width="205" height="48" rx="6" fill="#ffffff" stroke="#c77d12" />
<text x="380" y="292" text-anchor="middle" font-size="12" fill="#111">MQTT / Sparkplug B, OPC UA,</text>
<text x="380" y="308" text-anchor="middle" font-size="12" fill="#111">industrial Ethernet</text>
<rect x="515" y="272" width="205" height="48" rx="6" fill="#ffffff" stroke="#c77d12" />
<text x="617" y="292" text-anchor="middle" font-size="12" fill="#111">Private 5G / LTE, VPN, TLS,</text>
<text x="617" y="308" text-anchor="middle" font-size="12" fill="#111">secure remote access</text>

<rect x="20" y="345" width="720" height="85" rx="8" fill="#fbe9ee" stroke="#b03a5b" />
<text x="32" y="364" font-size="12" font-weight="bold" fill="#5c1429">EDGE AND DEVICE TIER</text>
<rect x="40" y="372" width="205" height="48" rx="6" fill="#ffffff" stroke="#b03a5b" />
<text x="142" y="392" text-anchor="middle" font-size="12" fill="#111">Tags / beacons, anchors,</text>
<text x="142" y="408" text-anchor="middle" font-size="12" fill="#111">gateways, scanners</text>
<rect x="277" y="372" width="205" height="48" rx="6" fill="#ffffff" stroke="#b03a5b" />
<text x="380" y="392" text-anchor="middle" font-size="12" fill="#111">Accelerometers, thermocouples,</text>
<text x="380" y="408" text-anchor="middle" font-size="12" fill="#111">edge FFT / feature extraction</text>
<rect x="515" y="372" width="205" height="48" rx="6" fill="#ffffff" stroke="#b03a5b" />
<text x="617" y="392" text-anchor="middle" font-size="12" fill="#111">PLC / RTU, safety interlocks,</text>
<text x="617" y="408" text-anchor="middle" font-size="12" fill="#111">cameras, actuators</text>


<text x="142" y="450" text-anchor="middle" font-size="13" font-weight="bold" fill="#111">Asset Tracking</text>

<text x="380" y="450" text-anchor="middle" font-size="13" font-weight="bold" fill="#111">Condition Monitoring</text>

<text x="617" y="450" text-anchor="middle" font-size="13" font-weight="bold" fill="#111">Remote Operations</text>

</svg>

**Key Points**

- The three use cases share infrastructure (connectivity, device management, time-series storage, security) but differ in *latency tolerance*, *data volume*, and *consequence of error*.
- Asset tracking is dominated by *identity and location events*, condition monitoring by *high-rate waveform and trend data*, and remote operations by *bidirectional, time-sensitive, safety-critical command and control*.
- Mature deployments chain them: tracking identifies *which* asset, monitoring decides *what* is wrong, and remote operations performs the *intervention*.

---

### Asset Tracking

#### Definition and Business Drivers

Asset tracking determines the identity, location, and often the state (idle, moving, loaded, tampered, temperature-excursion) of physical objects over time. Typical objects include forklifts, AGVs, tools, returnable transport items (RTIs), containers, trailers, work-in-progress (WIP) pallets, and mobile equipment.

Drivers:

- Reduce search time and "lost asset" costs.
- Improve utilization (the fraction of time an asset is productively used).
- Provide chain of custody and regulatory traceability (pharma cold chain, food safety, aerospace tooling calibration).
- Enable safety applications (people-vehicle proximity warnings, exclusion zones).

#### Tracking Technologies

| Technology | Mechanism | Typical Range | Typical Accuracy* | Power | Typical Use |
| --- | --- | --- | --- | --- | --- |
| Passive RFID (UHF, EPC Gen2) | Reader-powered backscatter | 1–10 m | Zone/choke-point (portal-level) | No tag battery | Inventory, dock doors, tool cribs |
| Active RFID | Battery tag beacons | 10–100+ m | Zone-level | Years (battery) | Yard, large-area zones |
| BLE beacons / BLE RSSI | Advertisement packets, RSSI | 10–50 m | ~2–5 m | Years (coin cell) | Indoor zone and room-level tracking |
| BLE Angle-of-Arrival/Departure (Bluetooth 5.1+) | Phase differences across antenna arrays | 10–30 m | Sub-meter possible | Low | Higher-accuracy indoor positioning |
| UWB (IEEE 802.15.4z) | Time-of-flight ranging, TDoA | 10–50 m LOS | ~10–30 cm | Moderate | Forklift/people safety, high-precision RTLS |
| Wi-Fi RTLS | RSSI fingerprinting, FTM | 20–50 m | ~3–10 m | Higher | Reusing existing infrastructure |
| GNSS (GPS, Galileo, etc.) | Satellite trilateration | Global (outdoor) | ~2–5 m (standalone), cm with RTK | High | Yards, trucks, outdoor equipment |
| LoRaWAN geolocation (TDoA) | Gateway time differences | km-scale | ~20–200 m | Very low | Low-cost wide-area tracking |
| Cellular (NB-IoT/LTE-M) + GNSS | Cellular backhaul, GNSS fix | Global | GNSS-bound | Low (with PSM/eDRX) | Containers, trailers |

*Accuracy values are typical ranges. Real performance varies significantly with multipath, anchor geometry, calibration, and environment.

#### Positioning Mathematics

**RSSI path-loss model.** Received signal strength falls with distance according to a log-distance model:

$$RSSI(d) = RSSI_0 - 10\,n\,\log_{10}\!\left(\frac{d}{d_0}\right) + X_\sigma$$

where $RSSI_0$ is the signal strength at reference distance $d_0$ (commonly 1 m), $n$ is the path-loss exponent (about 2 in free space, often 2.5–4 indoors), and $X_\sigma$ is zero-mean Gaussian shadowing noise. Inverting gives a distance estimate:

$$\hat{d} = d_0 \cdot 10^{\frac{RSSI_0 - RSSI}{10\,n}}$$

Because $X_\sigma$ and multipath are large, RSSI ranging is noisy, and practical systems smooth it (Kalman or median filters) or use fingerprinting.

**UWB two-way ranging (TWR).** In single-sided TWR, a tag sends a poll, an anchor replies after a known reply delay, and the tag computes the round-trip time $T_{round}$:

$$d = c \cdot \frac{T_{round} - T_{reply}}{2}$$

with $c$ the speed of light. Clock drift between devices introduces error, so double-sided TWR is preferred:

$$\hat{T}_{ToF} = \frac{T_{round1}\,T_{round2} - T_{reply1}\,T_{reply2}}{T_{round1} + T_{round2} + T_{reply1} + T_{reply2}}$$

**Trilateration.** Given $N \geq 3$ anchors at known positions $\mathbf{a}_i$ and measured ranges $r_i$, estimate the tag position $\mathbf{p}$ by minimizing the squared range residuals:

$$\hat{\mathbf{p}} = \arg\min_{\mathbf{p}} \sum_{i=1}^{N} \left(\lVert \mathbf{p} - \mathbf{a}_i \rVert - r_i\right)^2$$

**TDoA.** In time-difference-of-arrival systems the tag transmits once, anchors timestamp reception against a synchronized clock, and the position lies at the intersection of hyperbolas defined by $\lVert\mathbf{p}-\mathbf{a}_i\rVert - \lVert\mathbf{p}-\mathbf{a}_j\rVert = c\,\Delta t_{ij}$. TDoA scales better than TWR (tags transmit only once, saving battery and airtime) but requires tight anchor synchronization.

**Anchor geometry matters.** Position error is approximately the ranging error multiplied by a geometric dilution of precision (GDOP) factor. Anchors placed collinearly or clustered on one side produce poor GDOP.

#### Reference Architecture

```mermaid
flowchart LR
    T[Tags / Beacons / RFID Tags] --> A[Anchors / Readers / Gateways]
    A --> E[Edge Location Engine]
    E -->|MQTT / HTTPS| B[Broker / Ingest]
    B --> S[Stream Processor]
    S --> G[Geofence and Rules Engine]
    S --> D[(Time-series and Event Store)]
    G --> N[Alerts / Notifications]
    D --> R[Registry and Asset Metadata]
    D --> U[Dashboards / Maps / Reports]
    R --> W[ERP / WMS / CMMS Integration]
    U --> W
```

Design considerations:

- **Edge vs. cloud solving:** Solving positions at the edge (or in an on-premises location engine) reduces backhaul traffic and latency, which matters for safety zones. Aggregated results can be forwarded to the cloud.
- **Identity management:** A registry maps tag IDs (EPC, BLE MAC/UUID, DevEUI) to asset records (serial number, owner, maintenance class). Tag-to-asset binding changes must be audited.
- **Map and coordinate frames:** Maintain a site model (floors, zones, coordinate reference) and version it. Misaligned frames are a frequent source of "the asset is in the wall" errors.
- **Update rate vs. battery:** Blink rate is the dominant battery lever. Motion-triggered blinking (accelerometer wake) cuts consumption for stationary assets.

#### Event Data Model

A normalized location event keeps downstream logic technology-agnostic:

```json
{
  "event_id": "01J9ZQ4M7X8K2R5T6V0W3B1CDE",
  "asset_id": "FORKLIFT-0042",
  "tag_id": "uwb:DECA0001A2B3",
  "ts": "2026-10-06T08:15:42.317Z",
  "site": "plant-1",
  "position": { "x": 42.18, "y": 17.06, "z": 0.0, "frame": "plant-1/floor-0", "unc_m": 0.25 },
  "zone": "dock-3",
  "motion": "moving",
  "battery_pct": 87,
  "source": "uwb-tdoa",
  "quality": 0.93
}
```

Include an uncertainty estimate (`unc_m`) and a quality score so rules do not trigger on low-confidence fixes.

#### Geofencing and Rules

A geofence is a polygon (or circle) associated with a policy, such as "pallets must not leave zone A without a release," "no forklift above walking speed within the pedestrian aisle," or "tool must return to the crib within 8 hours."

**Example**

```python
import numpy as np
from scipy.optimize import least_squares

def trilaterate(anchors, ranges, x0=None):
    """Estimate 2-D position from anchor coordinates and measured ranges."""
    anchors = np.asarray(anchors, dtype=float)
    ranges = np.asarray(ranges, dtype=float)
    if x0 is None:
        x0 = anchors.mean(axis=0)

    def residual(p):
        return np.linalg.norm(anchors - p, axis=1) - ranges

    # soft_l1 loss reduces the influence of NLOS outlier ranges
    sol = least_squares(residual, x0, loss="soft_l1", f_scale=0.3)
    return sol.x

def point_in_polygon(pt, poly):
    """Ray-casting test. poly is a list of (x, y) vertices."""
    x, y = pt
    inside = False
    n = len(poly)
    for i in range(n):
        x1, y1 = poly[i]
        x2, y2 = poly[(i + 1) % n]
        if (y1 > y) != (y2 > y):
            x_cross = x1 + (y - y1) * (x2 - x1) / (y2 - y1)
            if x < x_cross:
                inside = not inside
    return inside

anchors = [(0, 0), (20, 0), (20, 20), (0, 20)]
true_pos = np.array([7.0, 12.0])
rng = np.random.default_rng(1)
ranges = np.linalg.norm(np.array(anchors) - true_pos, axis=1) + rng.normal(0, 0.1, 4)

est = trilaterate(anchors, ranges)
restricted_zone = [(5, 10), (10, 10), (10, 15), (5, 15)]

print("Estimated position:", np.round(est, 2))
print("Inside restricted zone:", point_in_polygon(est, restricted_zone))
```

**Output** (illustrative; exact values depend on the random noise draw)

```plaintext
Estimated position: [ 7.03 11.96]
Inside restricted zone: True
```

**Production hardening.** Real rules engines add *hysteresis* (require N consecutive fixes or a dwell time before firing a zone-exit event) to prevent flapping when an asset sits on a boundary, and they use position uncertainty to suppress low-confidence alerts.

#### Key Performance Indicators

- **Locate success rate** and **mean time to find** an asset.
- **Position error** (e.g., 50th and 95th percentile) against surveyed ground-truth points.
- **Utilization** $= \dfrac{T_{productive}}{T_{available}}$.
- **Dwell time** per zone and **cycle time** between process stations.
- **Tag battery life** and **read/blink delivery ratio**.

#### Common Challenges

- **Multipath and NLOS** in metal-rich environments degrade RF ranging; mitigations include more anchors, outlier-robust solvers, and sensor fusion with IMU data.
- **Tag attachment and placement** affect antenna patterns (tags mounted on metal need metal-mount designs).
- **Privacy and labor regulation** when tracking people-worn tags; apply data minimization and clear policies.
- **Integration drift:** asset master data in ERP/CMMS becomes inconsistent with tag registries without governed synchronization.

---

### Condition Monitoring

#### Definition and Maintenance Strategies

Condition monitoring (CM) measures physical parameters that indicate machine health so that maintenance can be performed *when needed* rather than on fixed intervals or after failure.

| Strategy | Trigger | Strength | Weakness |
| --- | --- | --- | --- |
| Reactive (run-to-failure) | Failure | No monitoring cost | Unplanned downtime, secondary damage |
| Preventive (time/usage-based) | Calendar or counter | Predictable scheduling | Over-maintenance, misses random failures |
| Condition-based (CBM) | Measured condition crosses a threshold | Maintenance matched to need | Requires instrumentation and alarm tuning |
| Predictive (PdM) | Model forecasts degradation / remaining useful life | Optimal planning of parts and downtime | Requires data, models, and validation |

**The P-F curve.** Degradation begins at a *potential failure* point (P), where a fault becomes detectable, and ends at *functional failure* (F). The **P-F interval** is the time available to detect and act. Different techniques detect faults at different points: vibration and ultrasound often detect bearing faults earlier than temperature or audible noise. Monitoring cadence must be shorter than the P-F interval to be useful.

#### Measured Parameters and Sensors

| Parameter | Sensor | Detects |
| --- | --- | --- |
| Vibration (acceleration, velocity, displacement) | MEMS or piezoelectric (IEPE) accelerometer, proximity probe | Imbalance, misalignment, looseness, bearing and gear faults |
| Temperature | RTD, thermocouple, IR | Overheating, lubrication failure, electrical faults |
| Motor current / power (MCSA) | Current transformer, Rogowski coil | Rotor bar faults, load changes, eccentricity |
| Acoustic emission / ultrasound | Piezo AE sensor, ultrasonic microphone | Early bearing wear, leaks, partial discharge |
| Oil condition | Particle counter, dielectric/viscosity sensor | Wear debris, contamination, oxidation |
| Pressure / flow | Transducers | Cavitation, blockage, pump degradation |
| Thermography | IR camera | Hot spots in electrical panels and bearings |
| Process data | PLC/DCS tags | Operating regime, load context |

**Operating context is essential.** Vibration at 40% load differs from vibration at 100% load. Store speed, load, and recipe/product state with every measurement so analytics can compare like with like.

#### Signal Processing Fundamentals

**Time-domain features** computed per window of $N$ samples $x_k$:

$$RMS = \sqrt{\frac{1}{N}\sum_{k=1}^{N}x_k^2}, \qquad CF = \frac{\max|x_k|}{RMS}, \qquad Kurt = \frac{\frac{1}{N}\sum (x_k-\bar{x})^4}{\left(\frac{1}{N}\sum (x_k-\bar{x})^2\right)^2}$$

RMS tracks overall energy. The crest factor (CF) and kurtosis rise when impulsive events (bearing defects) appear. For a Gaussian signal, Pearson kurtosis is about 3, and values noticeably above that suggest impulsiveness.

**Frequency-domain analysis.** The discrete Fourier transform (computed via FFT) reveals periodic components:

$$X[m] = \sum_{k=0}^{N-1} x_k\, e^{-j 2\pi m k / N}$$

The frequency resolution is $\Delta f = f_s / N$, and the Nyquist limit is $f_s/2$. Apply a window (e.g., Hann) to reduce spectral leakage, and use an anti-aliasing filter before sampling.

**Characteristic fault frequencies.** For a rolling-element bearing with $N_b$ rolling elements, ball diameter $d$, pitch diameter $D$, contact angle $\phi$, and shaft rotation frequency $f_r$:

$$BPFO = \frac{N_b}{2} f_r\left(1 - \frac{d}{D}\cos\phi\right), \qquad BPFI = \frac{N_b}{2} f_r\left(1 + \frac{d}{D}\cos\phi\right)$$



$$BSF = \frac{D}{2d} f_r\left[1 - \left(\frac{d}{D}\cos\phi\right)^2\right], \qquad FTF = \frac{f_r}{2}\left(1 - \frac{d}{D}\cos\phi\right)$$

These are ball pass frequency outer race (BPFO), inner race (BPFI), ball spin frequency (BSF), and fundamental train (cage) frequency (FTF). They are kinematic estimates; real bearings exhibit slip, so peaks may deviate slightly.

**Envelope (demodulation) analysis.** Early bearing defects excite structural resonances in short bursts. The standard approach is to band-pass filter around a resonance band, take the Hilbert-transform envelope, and compute the spectrum of the envelope, where peaks at BPFO/BPFI and their harmonics reveal the defect.

**Other common signatures:**

| Fault | Typical Spectral Signature |
| --- | --- |
| Imbalance | Dominant peak at $1\times$ running speed, radial |
| Misalignment | Peaks at $2\times$ (and sometimes $1\times$, $3\times$), strong axial component |
| Mechanical looseness | Harmonics of $1\times$, possibly sub-harmonics |
| Gear mesh faults | Gear mesh frequency (teeth × shaft speed) with sidebands at shaft speed |
| Electrical (motor) | Peaks at line frequency multiples, sidebands around slip frequency |

#### Severity Standards

ISO 20816 (which succeeded the ISO 10816 series for many machine classes) defines evaluation zones (A through D) based on broadband vibration velocity RMS, with boundaries that depend on machine group, power rating, and support type. Zone A means newly commissioned condition, B acceptable for unrestricted operation, C unsatisfactory for long-term operation, and D likely damaging. Use the standard's tables for the specific machine class; do not apply a single universal threshold.

#### Edge vs. Cloud Processing

High-rate waveforms (kHz sampling) are expensive to transmit. A common pattern is *edge feature extraction*:

1. The sensor or edge gateway samples a waveform window on a schedule or trigger (e.g., 1–10 s windows every few minutes, or on event).
2. The edge computes features (RMS, kurtosis, band energies, order-tracked amplitudes, envelope peaks).
3. Only features and periodic or event-triggered raw snapshots are sent to the platform.
4. The cloud stores trends, trains models, and returns updated thresholds or models to the edge.

| Aspect | Edge | Cloud |
| --- | --- | --- |
| Latency | Milliseconds | Seconds or more |
| Bandwidth | Minimal | High if raw data |
| Model scope | Per-asset, simple | Fleet-wide, complex |
| Resilience | Works offline | Requires connectivity |

#### Functional Architecture (OSA-CBM)

The MIMOSA OSA-CBM specification describes a layered functional model for condition-based maintenance: **Data Acquisition → Data Manipulation → State Detection → Health Assessment → Prognostics Assessment → Advisory Generation**. It is a useful checklist when designing a CM pipeline, and it maps onto edge feature extraction (layers 1–3) and platform analytics (layers 4–6).

#### Anomaly Detection and Alarms

**Static thresholds** are simple but brittle across operating regimes. **Statistical process control** adapts better. The exponentially weighted moving average (EWMA) smooths noise while remaining sensitive to small sustained shifts:

$$z_t = \lambda x_t + (1-\lambda)z_{t-1}, \qquad UCL_t = \mu_0 + L\sigma\sqrt{\frac{\lambda}{2-\lambda}\left[1-(1-\lambda)^{2t}\right]}$$

Here $\mu_0$ and $\sigma$ come from a healthy baseline, $\lambda \in (0,1]$ is the smoothing constant (commonly 0.05–0.3), and $L$ (commonly about 3) sets the control limit width.

**Machine-learning approaches:**

- *Unsupervised anomaly detection* (Isolation Forest, autoencoders, one-class SVM, PCA reconstruction error) is practical when labeled failures are rare, which is the usual case.
- *Supervised classification* of fault types requires labeled data, often from test rigs or historical work orders.
- *Remaining useful life (RUL) estimation* uses degradation models (e.g., regression on a health index, survival analysis, or recurrent neural networks) and yields probabilistic predictions. Treat RUL estimates as uncertain and report confidence intervals.

**Alarm management.** Use multi-level alarms (alert, alarm, trip) with hysteresis, deadbands, and condition-based suppression (for example, suppress vibration alarms during startup transients). Alarm floods erode operator trust. ISA-18.2 and EEMUA 191 offer widely used alarm-management guidance.

**Example**

```python
import numpy as np
from scipy import signal, stats

def time_features(x):
    rms = np.sqrt(np.mean(x**2))
    peak = np.max(np.abs(x))
    return {
        "rms": float(rms),
        "peak": float(peak),
        "crest_factor": float(peak / rms),
        "kurtosis": float(stats.kurtosis(x, fisher=False)),  # Pearson: Gaussian ~ 3
    }

def envelope_spectrum(x, fs, band=(2000, 5000)):
    """Band-pass around a resonance, Hilbert envelope, then FFT of the envelope."""
    sos = signal.butter(4, band, btype="bandpass", fs=fs, output="sos")
    xb = signal.sosfiltfilt(sos, x)
    env = np.abs(signal.hilbert(xb))
    env = env - env.mean()
    spec = np.abs(np.fft.rfft(env * np.hanning(len(env)))) / len(env)
    freqs = np.fft.rfftfreq(len(env), d=1.0 / fs)
    return freqs, spec

def bpfo(n_balls, fr, d, D, phi_deg=0.0):
    return 0.5 * n_balls * fr * (1 - (d / D) * np.cos(np.radians(phi_deg)))

class EWMA:
    def __init__(self, mu0, sigma, lam=0.2, L=3.0):
        self.mu0, self.sigma, self.lam, self.L = mu0, sigma, lam, L
        self.z, self.t = mu0, 0

    def update(self, x):
        self.t += 1
        self.z = self.lam * x + (1 - self.lam) * self.z
        width = self.L * self.sigma * np.sqrt(
            self.lam / (2 - self.lam) * (1 - (1 - self.lam) ** (2 * self.t))
        )
        return self.z, self.mu0 + width, self.z > self.mu0 + width

# Synthetic demonstration: 25 Hz shaft, outer-race defect impacts at ~BPFO
fs, T = 25600, 2.0
t = np.arange(0, T, 1 / fs)
fr = 25.0
f_defect = bpfo(n_balls=9, fr=fr, d=7.9, D=39.0)   # about 89.5 Hz
rng = np.random.default_rng(0)

x = 0.2 * np.sin(2 * np.pi * fr * t) + 0.05 * rng.standard_normal(len(t))
impacts = np.zeros_like(t)
impacts[(np.arange(len(t)) % int(fs / f_defect)) == 0] = 1.0
ring = signal.lfilter(*signal.butter(2, [3000, 4000], btype="bandpass", fs=fs), impacts)
x += 3.0 * ring

print("Features:", {k: round(v, 3) for k, v in time_features(x).items()})
freqs, spec = envelope_spectrum(x, fs)
mask = (freqs > 20) & (freqs < 400)
peak_f = freqs[mask][np.argmax(spec[mask])]
print(f"Expected BPFO: {f_defect:.1f} Hz | Envelope spectrum peak: {peak_f:.1f} Hz")
```

**Output** (illustrative; exact numbers vary with filter details and noise)

```plaintext
Features: {'rms': 0.31, 'peak': 2.1, 'crest_factor': 6.8, 'kurtosis': 14.2}
Expected BPFO: 89.5 Hz | Envelope spectrum peak: 89.5 Hz
```

The elevated crest factor and kurtosis, together with an envelope-spectrum peak at the computed BPFO, point toward an outer-race defect.

#### Telemetry Payload and Transport

A common pattern publishes feature vectors via MQTT using the Sparkplug B topic namespace `spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]`, with message types such as `NBIRTH`, `DBIRTH`, `NDATA`, `DDATA`, and `NDEATH`. Birth messages declare metrics and their data types, and death messages (via MQTT Last Will) mark devices offline, which gives the platform an explicit data-quality signal. Alternatively, OPC UA PubSub or client/server subscriptions with the OPC UA Machinery companion specification provide standardized information models.

```json
{
  "asset_id": "PUMP-A17",
  "ts": "2026-10-06T08:20:00Z",
  "context": { "speed_rpm": 1498, "load_pct": 82, "mode": "RUN" },
  "features": {
    "vib_rms_mm_s": 2.9,
    "vib_kurtosis": 3.4,
    "env_bpfo_amp": 0.011,
    "temp_bearing_c": 61.3
  },
  "health_index": 0.87,
  "quality": "GOOD"
}
```

#### Workflow from Alarm to Work Order

```mermaid
flowchart TD
    S[Sensor Waveform and Process Data] --> F[Edge Feature Extraction]
    F --> D{Anomaly or Threshold Exceeded?}
    D -- No --> T[(Trend Store)]
    D -- Yes --> V[Diagnosis: Fault Classification and Severity]
    V --> P[Prognosis: RUL Estimate with Confidence]
    P --> A[Advisory: Recommended Action and Time Window]
    A --> C[CMMS Work Order Created]
    C --> M[Maintenance Executed]
    M --> L[Outcome Feedback: Confirm or Reject Diagnosis]
    L --> R[Model Retraining and Threshold Tuning]
    R --> F
```

Closing the loop (feedback from the technician about whether the fault was real) is what turns an alerting system into an improving one.

#### KPIs

- **Availability** $A = \dfrac{MTBF}{MTBF + MTTR}$, where MTBF is mean time between failures and MTTR is mean time to repair.
- **Overall Equipment Effectiveness** $OEE = Availability \times Performance \times Quality$.
- Ratio of planned to unplanned maintenance, false-alarm rate, detection lead time (time between alert and failure or intervention), and maintenance cost per operating hour.

#### Common Challenges

- **Sensor placement and mounting** (stud vs. magnet vs. adhesive) change high-frequency response. Document the mounting method.
- **Data labeling:** failure data is scarce, and work orders often lack failure-mode detail. Invest in structured failure codes.
- **Concept drift:** model performance degrades when products, speeds, or loads change. Monitor model performance and retrain deliberately.
- **Clock synchronization:** multi-sensor correlation requires aligned timestamps (NTP/PTP).
- **Overfitting to lab data** that does not reflect plant noise and variability.

---

### Remote Operations

#### Definition and Spectrum

Remote operations means monitoring and controlling industrial assets from a location other than the asset's site. The spectrum, in increasing demands on latency, reliability, and safety assurance:

| Level | Description | Example | Typical Latency Tolerance |
| --- | --- | --- | --- |
| Remote monitoring | Read-only visibility | Wellhead dashboards, substation status | Seconds to minutes |
| Remote supervision / setpoint change | Operator adjusts parameters; local control loop runs autonomously | Change a pump setpoint, enable a schedule | Seconds |
| Remote diagnostics and service | Expert accesses engineering tools, logs, firmware | OEM connects to a machine for troubleshooting | Seconds |
| Remote command / sequencing | Start, stop, open, close, with acknowledgment | Breaker switching, valve operation | Sub-second to seconds |
| Teleoperation | Continuous human-in-the-loop control with live feedback | Remote crane, excavator, inspection robot | Tens to low hundreds of ms round trip |
| Autonomous with remote oversight | Machine acts autonomously, human intervenes on exception | Autonomous haul trucks, drone inspection | Seconds (exception handling) |

#### Reference Architecture

```mermaid
sequenceDiagram
    participant Op as Remote Operator Console
    participant Svc as Command Service (Cloud or Central)
    participant Pol as Policy and Approval Engine
    participant GW as Edge Gateway
    participant PLC as PLC / Controller with Safety Interlocks
    participant Log as Audit Log

    Op->>Svc: Request command (asset, action, params, auth token)
    Svc->>Pol: Check RBAC, state preconditions, approval rules
    Pol-->>Svc: Allowed (optionally require second approver)
    Svc->>Log: Record request and decision
    Svc->>GW: Publish signed command (command_id, TTL, expected state)
    GW->>GW: Verify signature, TTL, idempotency (command_id)
    GW->>PLC: Execute via OPC UA method / fieldbus write
    PLC->>PLC: Local interlocks and safety logic validate or reject
    PLC-->>GW: Result (accepted / rejected / executed) and new state
    GW-->>Svc: Acknowledgment with measured state
    Svc->>Log: Record outcome
    Svc-->>Op: Confirmation and live state update
```

Key design principle: **the remote layer requests; the local controller decides.** Safety interlocks, permissives, and emergency stops must be enforced locally, independent of network connectivity and cloud software.

#### Enabling Technologies

- **Connectivity:** Wired (fiber, industrial Ethernet) where available. Cellular (LTE, 5G) and satellite for remote sites. Private 5G and Time-Sensitive Networking (TSN) for deterministic local performance. 3GPP defines Ultra-Reliable Low-Latency Communication (URLLC) targets of roughly 1 ms user-plane latency with very high reliability, but achieved performance in practice depends on network configuration and deployment.
- **Protocols:** OPC UA (client/server with methods, subscriptions, and security profiles), MQTT with Sparkplug B for state and command (`NCMD` and `DCMD` message types), Modbus/DNP3/IEC 60870-5-104 in legacy utility and SCADA environments, and WebRTC or RTSP for video.
- **Edge runtimes:** Containerized gateways handling protocol translation, store-and-forward buffering during outages, and local fallback logic.
- **Digital twins:** A synchronized virtual model supports remote situational awareness, what-if checks before commands, and replay.
- **AR/VR remote assist:** Live video with annotations lets a remote expert guide an on-site technician. This is not control, so it carries lower safety risk and often yields quick return on investment.
- **Over-the-air (OTA) updates:** Signed firmware and configuration delivery with staged rollout, health checks, and automatic rollback.

#### Latency, Bandwidth, and Reliability Budgeting

For teleoperation, the end-to-end loop is the sum of delays:

$$T_{loop} = T_{sense} + T_{encode} + T_{uplink} + T_{display} + T_{human} + T_{command} + T_{downlink} + T_{actuate}$$

Reducing $T_{loop}$ may involve edge video encoding, lower-resolution adaptive streaming, regional network paths, and QoS prioritization of control traffic over video. Because teleoperation latency tolerance is task-dependent, validate with operator trials rather than relying on generic targets. Where latency is variable, consider *shared autonomy* (local obstacle avoidance and speed limiting on the machine) and *supervisory control* (the operator issues goals; the machine executes locally).

Design for **degraded modes**: define what the machine does on loss of link (hold position, safe stop, return to a safe state), and test it.

#### Safety and Security

**Functional safety.** Remote command paths must not bypass safety functions. Standards such as IEC 61508 (general functional safety), IEC 62061 and ISO 13849 (machinery), and IEC 61511 (process industry) govern safety-instrumented functions. Remote start of machinery typically requires additional measures (confirming no one is in the hazard zone, audible/visual warnings, local enabling devices), determined by risk assessment.

**Cybersecurity.** IEC 62443 provides a framework for industrial automation and control system (IACS) security, including zones and conduits, security levels, and secure development lifecycle requirements. Typical controls:

- **Segmentation:** separate IT, DMZ, and OT zones; permit remote access only via a controlled DMZ or brokered access service.
- **Strong identity:** multi-factor authentication, per-user (not shared) accounts, short-lived credentials, device certificates (X.509) for machine identity.
- **Authorization:** role-based or attribute-based access control with least privilege, separating *view*, *acknowledge*, *setpoint*, and *command* permissions.
- **Session control:** just-in-time access with time limits, session recording for vendor access, and approval workflows.
- **Message integrity:** TLS for transport, plus application-level command signing and replay protection (nonces, TTLs, monotonic counters).
- **Auditability:** immutable logs of who commanded what, when, from where, and with what outcome.
- **Zero-trust principles:** authenticate and authorize every request, and avoid implicit trust based on network location.
- **Outbound-initiated connections:** have the edge gateway connect out to the broker, avoiding inbound firewall holes into the OT network.

**Example**

```python
import json, time, uuid, hmac, hashlib
from dataclasses import dataclass, asdict

SECRET = b"replace-with-per-device-key-from-secure-store"

@dataclass
class Command:
    command_id: str
    asset_id: str
    action: str            # e.g., "SET_SPEED_SETPOINT", "START", "STOP"
    params: dict
    issued_by: str
    issued_at: float       # epoch seconds
    ttl_s: float           # command expires after this many seconds
    expected_state: str    # precondition, e.g., "READY"

def sign(cmd: Command) -> dict:
    body = json.dumps(asdict(cmd), sort_keys=True).encode()
    sig = hmac.new(SECRET, body, hashlib.sha256).hexdigest()
    return {"body": asdict(cmd), "sig": sig}

# ---- Cloud / central side ----
def build_command(asset_id, action, params, user, ttl_s=10.0, expected_state="READY"):
    return sign(Command(str(uuid.uuid4()), asset_id, action, params,
                        user, time.time(), ttl_s, expected_state))

# ---- Edge gateway side ----
SEEN_IDS = set()   # in production: persistent store with expiry

SPEED_LIMITS = (0.0, 1500.0)  # engineering limits enforced locally

def handle(msg: dict, current_state: str, local_interlocks_ok: bool):
    body = json.dumps(msg["body"], sort_keys=True).encode()
    expected = hmac.new(SECRET, body, hashlib.sha256).hexdigest()
    c = msg["body"]

    if not hmac.compare_digest(expected, msg["sig"]):
        return {"command_id": c["command_id"], "status": "REJECTED", "reason": "bad_signature"}
    if time.time() - c["issued_at"] > c["ttl_s"]:
        return {"command_id": c["command_id"], "status": "REJECTED", "reason": "expired"}
    if c["command_id"] in SEEN_IDS:
        return {"command_id": c["command_id"], "status": "DUPLICATE_IGNORED"}
    if current_state != c["expected_state"]:
        return {"command_id": c["command_id"], "status": "REJECTED", "reason": "state_mismatch"}
    if not local_interlocks_ok:
        return {"command_id": c["command_id"], "status": "REJECTED", "reason": "interlock_active"}
    if c["action"] == "SET_SPEED_SETPOINT":
        v = c["params"]["rpm"]
        if not (SPEED_LIMITS[0] <= v <= SPEED_LIMITS[1]):
            return {"command_id": c["command_id"], "status": "REJECTED", "reason": "out_of_range"}

    SEEN_IDS.add(c["command_id"])
    # ... write to PLC (e.g., OPC UA method call or register write) and read back actual state ...
    return {"command_id": c["command_id"], "status": "EXECUTED", "measured_state": "RUNNING"}

cmd = build_command("PUMP-A17", "SET_SPEED_SETPOINT", {"rpm": 1450}, "operator.maria")
print(handle(cmd, current_state="READY", local_interlocks_ok=True))
print(handle(cmd, current_state="READY", local_interlocks_ok=True))  # replay attempt
```

**Output**

```plaintext
{'command_id': '<uuid>', 'status': 'EXECUTED', 'measured_state': 'RUNNING'}
{'command_id': '<uuid>', 'status': 'DUPLICATE_IGNORED'}
```

This sketch illustrates integrity (HMAC), freshness (TTL), idempotency (command ID), precondition checks, range limits, and local interlock authority. A production design would use asymmetric signatures or a mutually authenticated TLS channel, persistent replay protection, and the platform's native security features.

#### Operational Patterns

- **Command / acknowledge / verify:** Do not treat "message delivered" as "action done." Confirm via measured process feedback (valve position sensor, current draw, flow).
- **Two-person rule** for high-consequence actions (e.g., breaker closing on an energized network segment).
- **Store-and-forward:** The edge buffers telemetry during outages and backfills with original timestamps, and the platform handles late and out-of-order data.
- **Exception-based supervision:** One operator supervises many assets by attending to alarms and anomalies instead of watching every stream.
- **Remote commissioning and configuration management:** Version-controlled configurations, diffing against the running configuration, and rollback.
- **Follow-the-sun operations:** Distributed control rooms hand over shifts with state, alarms, and open actions preserved.

#### KPIs

- Mean time to detect (MTTD) and mean time to respond (MTTR, in the sense of response) to alarms.
- Number of site visits avoided and travel cost savings.
- Command success rate and rejected-command reasons.
- Link availability and p95/p99 command round-trip latency.
- Security metrics: failed authentication attempts, privileged session count, patch latency.

#### Common Challenges

- **Legacy equipment** with no secure remote interface requires gateways and compensating controls.
- **Network variability** on cellular and satellite links complicates real-time control.
- **Organizational readiness:** remote operations changes roles, procedures, and accountability, so train and rehearse emergency scenarios.
- **Regulatory and insurance constraints** on unattended operation in some sectors.
- **Vendor remote access sprawl:** uncontrolled, always-on vendor VPNs are a significant security risk, so replace them with brokered, time-limited, audited sessions.

---

### Cross-Cutting Comparison

| Dimension | Asset Tracking | Condition Monitoring | Remote Operations |
| --- | --- | --- | --- |
| Data rate | Low–medium (events, blinks) | Medium–very high (waveforms) | Low–high (telemetry, video) |
| Latency need | Seconds (safety zones: sub-second) | Seconds–minutes (alerts) | Seconds to ~100 ms (teleoperation) |
| Directionality | Mostly uplink | Mostly uplink, model downlink | Bidirectional |
| Edge role | Position solving, filtering | Feature extraction, inference | Protocol translation, local safety and fallback |
| Typical protocols | BLE, UWB, RFID, LoRaWAN, MQTT | MQTT/Sparkplug, OPC UA, vendor sensor protocols | OPC UA, MQTT, DNP3, WebRTC |
| Dominant risk | Wrong location, privacy | False alarms/misses | Unsafe or unauthorized actuation |
| Key standards | ISO/IEC 18000-63 (UHF RFID), IEEE 802.15.4z (UWB), GS1 EPC | ISO 20816, ISO 13373, MIMOSA OSA-CBM, ISO 17359 | IEC 62443, IEC 61508/61511, ISO 13849, OPC UA (IEC 62541) |
| Success metric | Locate time, utilization | Unplanned downtime reduction | Response time, travel avoided |

### Integrated Scenario

A manufacturer operates a plant with a mixed fleet of forklifts, conveyors, and pumps:

1. **Tracking:** UWB tags on forklifts and BLE tags on pallets feed a location engine. Geofence rules slow forklifts near pedestrian aisles and log pallet dwell times.
2. **Monitoring:** Wireless vibration sensors on conveyor gearboxes and pump bearings stream features via MQTT. An envelope-spectrum peak at BPFO triggers an advisory with an estimated 3-week window.
3. **Operations:** An engineer remotely reduces the conveyor speed setpoint to lower bearing load (subject to local range limits and interlocks), confirms the effect on vibration trend, and schedules a CMMS work order. The location system identifies the nearest available maintenance cart and technician for the planned repair.

This chain shows the value of shared asset identity, a common time base, and a unified data model across the three use cases.

### Implementation Guidance

**Key Points**

- **Start with a decision, not a sensor.** Define the action the data will trigger (find, repair, adjust) and the value of that action.
- **Pilot on a critical but tractable asset class.** Prove detection lead time or locate-time improvement with baseline measurements before scaling.
- **Standardize identity and semantics early.** Use consistent asset IDs, units, coordinate frames, and information models (OPC UA companion specs, Sparkplug metric naming).
- **Engineer data quality:** timestamps from synchronized clocks, quality flags, calibration records, and explicit handling of missing data.
- **Plan lifecycle operations:** battery replacement, device provisioning and decommissioning, certificate rotation, firmware updates, and model monitoring.
- **Treat security and safety as design inputs,** not later additions, since retrofitting both is costly.
- **Measure ROI continuously:** compare against pre-deployment baselines (downtime hours, search time, travel costs), and review false positives and negatives regularly.

**Conclusion**

Asset tracking, condition monitoring, and remote operations are complementary pillars of IIoT value. Tracking supplies context (where and which), monitoring supplies insight (how healthy and how long), and remote operations supplies leverage (act without traveling). Success depends less on any single sensor or protocol than on sound architecture: edge processing where latency and bandwidth demand it, a governed data model, layered security, and local authority for safety. Behavior and performance figures cited here vary by environment, vendor, and configuration, so validate against site-specific measurements.

**Related Topics**

- Indoor positioning: sensor fusion (UWB + IMU), Kalman and particle filters, fingerprinting
- Predictive maintenance: RUL modeling, survival analysis, degradation health indices
- OPC UA information modeling and Machinery companion specifications
- MQTT Sparkplug B state management and edge-of-network node design
- Digital twin architectures and synchronization patterns
- IEC 62443 zones-and-conduits design and secure remote access
- Private 5G, TSN, and URLLC for deterministic industrial networks
- Edge ML deployment (TinyML, model quantization, over-the-air model updates)
- Alarm management (ISA-18.2) and operator human-factors design
- CMMS/EAM integration and failure-mode coding (ISO 14224)