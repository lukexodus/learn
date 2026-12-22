## Augmented Reality for Maintenance


### Definition and Scope

**Augmented Reality (AR) for maintenance** overlays digital information (live process data, procedures, diagrams, alarms, 3D models, remote-expert annotations) onto a technician's view of real equipment. In a PLC-based plant, the overlay is driven largely by data originating in the controller: tag values, alarm states, diagnostic buffers, and operating modes.

A **Programmable Logic Controller (PLC)** executes a cyclic scan (read inputs, execute logic, write outputs) and exposes internal variables called **tags** through protocols such as OPC UA, EtherNet/IP, PROFINET/S7, Modbus TCP, and MQTT. AR maintenance applications consume a subset of these tags, usually through an intermediate layer, to show the technician what the machine is doing while they stand in front of it.

AR is distinct from related technologies:

| Technology | Relationship to the Real World | Typical Maintenance Use |
| --- | --- | --- |
| Augmented Reality (AR) | Digital content anchored onto the live view | Guided repair, live data overlays |
| Virtual Reality (VR) | Fully synthetic environment | Training simulators, virtual commissioning |
| Mixed Reality (MR) | Digital objects interact with the physical environment (occlusion, spatial mapping) | Spatially aware guidance on head-mounted displays |
| Digital Twin | Synchronized virtual model of an asset | Data source and 3D content for AR |
| HMI/SCADA | 2D screens at fixed locations | Operator monitoring, not mobile |

**Key Points**

- AR reduces the cognitive gap between a data screen and the physical machine.
- Its value depends on the quality of PLC data models, tag naming, and asset identification, not only on the headset or app.
- AR is generally a **read and guide** technology. Write access to PLCs from AR devices is a high-risk capability that requires deliberate safeguards.
- AR does not replace lockout/tagout, safety circuits, or authorized procedures.

### Use Cases in PLC-Controlled Plants

| Use Case | Description | PLC Data Involved |
| --- | --- | --- |
| Live data overlay | Show motor current, temperature, pressure, or counters floating next to the asset | Analog tags, status words |
| Guided troubleshooting | Step-by-step fault diagnosis tied to the active alarm | Alarm bits, diagnostic buffer, state machine step |
| Interlock and permissive visualization | Show which condition is blocking a start | Permissive bits, interlock tag arrays |
| Remote expert assistance | Technician streams their view, expert draws annotations | Optional tag context shared in session |
| Work instruction delivery | Procedures, torque values, and part numbers anchored to components | Work order data (CMMS), asset ID |
| Inspection rounds | Checklist verification with visual markers and data capture | Condition-monitoring tags |
| Commissioning and I/O checkout | Overlay of I/O addresses and live states on field devices | I/O image, device diagnostics |
| Predictive maintenance alerts | Display health scores or remaining-life estimates on the asset | Analytics outputs published through the data pipeline |
| Training and onboarding | Overlay guided tasks for new technicians | Simulated or live tags |

### System Architecture

AR maintenance systems are layered. The AR device does not usually talk to PLCs directly.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 450" width="880" height="450" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="880" height="450" fill="#f8fafc" />
<text x="440" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">AR Maintenance System Architecture (svg_diagram)</text>
<rect x="20" y="50" width="160" height="340" rx="8" fill="#e2e8f0" stroke="#64748b" />
<text x="100" y="72" text-anchor="middle" font-weight="bold" fill="#0f172a">Control Layer</text>
<rect x="35" y="90" width="130" height="55" rx="6" fill="#ffffff" stroke="#475569" />
<text x="100" y="123" text-anchor="middle" fill="#0f172a">PLC</text>
<rect x="35" y="160" width="130" height="55" rx="6" fill="#ffffff" stroke="#475569" />
<text x="100" y="193" text-anchor="middle" fill="#0f172a">Drives / I/O</text>
<rect x="35" y="230" width="130" height="55" rx="6" fill="#ffffff" stroke="#475569" />
<text x="100" y="263" text-anchor="middle" fill="#0f172a">Sensors</text>
<rect x="210" y="50" width="180" height="340" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="300" y="72" text-anchor="middle" font-weight="bold" fill="#0f172a">Edge / Data Layer</text>
<rect x="225" y="90" width="150" height="55" rx="6" fill="#ffffff" stroke="#2563eb" />
<text x="300" y="113" text-anchor="middle" fill="#0f172a">OPC UA / MQTT</text>
<text x="300" y="131" text-anchor="middle" font-size="11" fill="#334155">Gateway + Broker</text>
<rect x="225" y="160" width="150" height="55" rx="6" fill="#ffffff" stroke="#2563eb" />
<text x="300" y="183" text-anchor="middle" fill="#0f172a">Asset Model</text>
<text x="300" y="201" text-anchor="middle" font-size="11" fill="#334155">Context + Units</text>
<rect x="225" y="230" width="150" height="55" rx="6" fill="#ffffff" stroke="#2563eb" />
<text x="300" y="253" text-anchor="middle" fill="#0f172a">Access Control</text>
<text x="300" y="271" text-anchor="middle" font-size="11" fill="#334155">Read-only API</text>
<rect x="420" y="50" width="200" height="340" rx="8" fill="#dcfce7" stroke="#16a34a" />
<text x="520" y="72" text-anchor="middle" font-weight="bold" fill="#0f172a">AR Platform</text>
<rect x="435" y="90" width="170" height="48" rx="6" fill="#ffffff" stroke="#16a34a" />
<text x="520" y="119" text-anchor="middle" fill="#0f172a">Content Authoring</text>
<rect x="435" y="148" width="170" height="48" rx="6" fill="#ffffff" stroke="#16a34a" />
<text x="520" y="177" text-anchor="middle" fill="#0f172a">Anchor / Marker Registry</text>
<rect x="435" y="206" width="170" height="48" rx="6" fill="#ffffff" stroke="#16a34a" />
<text x="520" y="235" text-anchor="middle" fill="#0f172a">Data Binding Service</text>
<rect x="435" y="264" width="170" height="48" rx="6" fill="#ffffff" stroke="#16a34a" />
<text x="520" y="293" text-anchor="middle" fill="#0f172a">Remote Session Server</text>
<rect x="435" y="322" width="170" height="48" rx="6" fill="#ffffff" stroke="#16a34a" />
<text x="520" y="351" text-anchor="middle" fill="#0f172a">Identity and Audit</text>
<rect x="650" y="50" width="210" height="340" rx="8" fill="#fef3c7" stroke="#d97706" />
<text x="755" y="72" text-anchor="middle" font-weight="bold" fill="#0f172a">User Devices and Systems</text>
<rect x="665" y="90" width="180" height="48" rx="6" fill="#ffffff" stroke="#d97706" />
<text x="755" y="119" text-anchor="middle" fill="#0f172a">Head-Mounted Display</text>
<rect x="665" y="148" width="180" height="48" rx="6" fill="#ffffff" stroke="#d97706" />
<text x="755" y="177" text-anchor="middle" fill="#0f172a">Tablet / Smartphone</text>
<rect x="665" y="206" width="180" height="48" rx="6" fill="#ffffff" stroke="#d97706" />
<text x="755" y="235" text-anchor="middle" fill="#0f172a">CMMS / EAM</text>
<rect x="665" y="264" width="180" height="48" rx="6" fill="#ffffff" stroke="#d97706" />
<text x="755" y="293" text-anchor="middle" fill="#0f172a">Remote Expert Desktop</text>
<rect x="665" y="322" width="180" height="48" rx="6" fill="#ffffff" stroke="#d97706" />
<text x="755" y="351" text-anchor="middle" fill="#0f172a">Document Repository</text>
<line x1="180" y1="220" x2="208" y2="220" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<line x1="390" y1="220" x2="418" y2="220" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<line x1="620" y1="220" x2="648" y2="220" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<text x="440" y="420" text-anchor="middle" font-size="12" fill="#334155">PLC data reaches the AR device through a modeled, access-controlled data layer, not through direct controller connections.</text>
</svg>

The runtime interaction for a typical live-overlay session:

```mermaid
sequenceDiagram
    participant T as Technician
    participant D as AR Device
    participant P as AR Platform
    participant G as Edge Gateway
    participant C as PLC
    T->>D: Look at machine (marker or spatial anchor)
    D->>P: Resolve anchor to Asset ID
    P->>P: Authorize user for asset
    P->>G: Subscribe to asset attributes
    G->>C: Read / subscribe to tags (OPC UA)
    C-->>G: Values + quality + timestamps
    G-->>P: Modeled payload
    P-->>D: Overlay data bound to anchors
    D-->>T: Render values, alarms, instructions
    loop While session active
        C-->>G: Data change
        G-->>P: Updated attribute
        P-->>D: Refresh overlay
    end
```

### Components in Detail

#### 1. Display Hardware

| Device Class | Strengths | Limitations |
| --- | --- | --- |
| Tablet or smartphone | Low cost, familiar, rugged cases available | Hands occupied, smaller field of view |
| Optical see-through head-mounted display (HMD) | Hands-free, spatial anchoring | Limited field of view, brightness in sunlit areas, battery, cost |
| Video pass-through headset | Wide field of view, strong occlusion | Reduced direct situational awareness, may be unsuitable near moving machinery |
| Smart glasses (monocular, assisted reality) | Light, long battery, good for remote assistance | Simple overlays, little spatial anchoring |

Industrial environments add requirements: ingress protection (IP) ratings, intrinsically safe or ATEX/IECEx certification for hazardous areas, compatibility with hard hats and hearing protection, glove-friendly or voice/gaze interaction, and cleanability. Verify certifications for the exact device model for the specific hazardous area classification.

#### 2. Tracking and Registration

**Registration** aligns digital content with the physical object. Common methods:

| Method | How It Works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Fiducial markers (QR, ArUco, AprilTag) | Camera detects a printed marker with known size and ID | Reliable, cheap, encodes asset ID | Markers can be dirty, occluded, or removed |
| Model-based (object) tracking | Matches camera view to a CAD model | No markers required | Sensitive to lighting, wear, and CAD fidelity |
| Spatial anchors (SLAM) | Device builds a spatial map and stores anchor positions | Persistent in space, flexible | Drift, map changes when equipment moves |
| Image targets | Recognizes a trained image such as a nameplate | Simple setup | Needs distinctive texture |
| Beacons / UWB / RFID | Radio-based proximity or localization | Works without line of sight | Coarser accuracy, infrastructure cost |

A practical pattern is **marker for identity, SLAM for continuity**: scan a QR code on the cabinet to identify the asset and set an origin, then rely on spatial tracking for the rest of the session.

Registration error can be approximated by combining sources:

$$\epsilon_{total} \approx \sqrt{\epsilon_{track}^2 + \epsilon_{calib}^2 + \epsilon_{model}^2}$$

where $\epsilon_{track}$ is tracking error, $\epsilon_{calib}$ is display/camera calibration error, and $\epsilon_{model}$ is error from inaccurate CAD or placement. This assumes the error sources are independent, which is an approximation.

**Example**

For $\epsilon_{track} = 5$ mm, $\epsilon_{calib} = 3$ mm, $\epsilon_{model} = 4$ mm:

$$\epsilon_{total} \approx \sqrt{25 + 9 + 16} = \sqrt{50} \approx 7.07 \text{ mm}$$

**Output**

```text
Estimated registration error: about 7.1 mm
```

This is acceptable for labeling a cabinet but not for guiding sub-millimeter alignment.

#### 3. Content Authoring

AR content is composed of:

- **3D assets** (CAD-derived meshes, simplified for rendering)
- **Annotations** (arrows, highlights, labels)
- **Procedures** (ordered steps with media, warnings, and confirmations)
- **Data bindings** (links from a visual element to a tag or modeled attribute)
- **Conditional logic** (show step X only if tag Y is true)

CAD models usually need **decimation** (polygon reduction) and format conversion (for example, glTF/GLB, USDZ, FBX, or a platform-native format) before use on mobile hardware. Supported formats vary by platform.

#### 4. Data Binding Layer

The data binding layer maps visual elements to live values. A neutral example of a binding definition:

```yaml
# Illustrative AR content binding (not tied to a specific product)
asset: acme/dallas/packaging/line1/conveyor3
anchor: qr:CONV3-CAB-01
overlays:
  - id: motorCurrent
    type: gauge
    position: { x: 0.40, y: 1.10, z: 0.05 }   # meters, relative to anchor
    source: { topic: "acme/dallas/packaging/line1/conveyor3/motor/current", unit: "A" }
    thresholds: { warn: 11.0, alarm: 13.5 }
  - id: runState
    type: badge
    position: { x: 0.40, y: 1.30, z: 0.05 }
    source: { topic: "acme/dallas/packaging/line1/conveyor3/state" }
    map: { Idle: gray, Running: green, Faulted: red }
  - id: blockedReason
    type: text
    position: { x: 0.40, y: 1.45, z: 0.05 }
    source: { topic: "acme/dallas/packaging/line1/conveyor3/startPermissive/blockedBy" }
    visibleWhen: "state == 'Idle'"
staleAfterSeconds: 5
```

The `staleAfterSeconds` setting matters: AR displays must show when data is **stale** or **bad quality** rather than presenting the last value as if it were current.

### Getting Data from the PLC

#### Recommended Path

1. **PLC** exposes data through a structured UDT/data block and, ideally, an OPC UA server or protocol the gateway supports.
2. **Edge gateway or DataOps layer** reads once, applies scaling, adds units and quality, and publishes to a broker or API.
3. **AR platform** subscribes to modeled data or queries a read-only API.
4. **AR device** receives only the data needed for the asset in view.

Benefits of this path: protects the PLC from per-device polling, centralizes security, and keeps AR content independent of raw tag names.

#### PLC-Side Design for AR Support

A structured diagnostic tag makes AR content much easier to build. Example in IEC 61131-3 Structured Text:

```iecst
TYPE UDT_Conveyor_AR :
STRUCT
    State          : INT;      // 0=Idle, 1=Starting, 2=Running, 3=Held, 4=Faulted
    FaultCode      : UINT;     // 0 = no fault
    StartBlockedBy : UINT;     // 0 = none, 1=GuardOpen, 2=EStop, 3=DownstreamFull, 4=OverloadTrip
    MotorCurrent_A : REAL;     // engineering units
    Heartbeat      : UDINT;    // increments every scan or every 100 ms
END_STRUCT
END_TYPE

// Program logic populating the diagnostic structure
Conv3_AR.State := Conv3_StateMachine.CurrentState;
Conv3_AR.FaultCode := Conv3_ActiveFault;
Conv3_AR.MotorCurrent_A := Conv3_Drive.OutputCurrent;

IF NOT Guard_Closed THEN
    Conv3_AR.StartBlockedBy := 1;
ELSIF EStop_Active THEN
    Conv3_AR.StartBlockedBy := 2;
ELSIF Downstream_Full THEN
    Conv3_AR.StartBlockedBy := 3;
ELSIF Motor_OverloadTrip THEN
    Conv3_AR.StartBlockedBy := 4;
ELSE
    Conv3_AR.StartBlockedBy := 0;
END_IF;

// Heartbeat (increments each scan; edge layer watches for it to stop changing)
Conv3_AR.Heartbeat := Conv3_AR.Heartbeat + 1;
```

The `StartBlockedBy` field is a **single prioritized reason code**, which lets AR display "Cannot start: guard open" directly on the machine instead of requiring the technician to trace interlock rungs.

**Key Points**

- Expose **codes plus a text lookup** maintained outside the PLC so messages can be translated into multiple languages without changing the controller program.
- Keep AR-support logic **non-safety**. The values reflect, but do not participate in, safety functions.
- Add a **heartbeat** so the edge layer can distinguish a frozen controller from a stable process.
- Test any change to the PLC program under your site's change management process, since added logic changes scan time and memory use.

### Maintenance Workflow Example

**Scenario:** A conveyor will not start. The technician uses an AR tablet.

1. The technician scans the QR code on the cabinet. The device resolves it to asset `conveyor3`.
2. The platform checks that the technician's role permits viewing this asset.
3. The overlay shows `State = Idle`, `StartBlockedBy = 1 (GuardOpen)`.
4. The AR content highlights the guard interlock switch on the 3D-anchored model and displays the procedure.
5. The technician finds the guard slightly misaligned, corrects it, and the overlay updates to `StartBlockedBy = 0`.
6. The technician confirms the step. The platform logs the session and writes a completion record to the CMMS.

```mermaid
flowchart TD
    A[Technician scans asset marker] --> B{User authorized?}
    B -- No --> X[Access denied and logged]
    B -- Yes --> C[Load asset overlay]
    C --> D[Read State and FaultCode]
    D --> E{Fault active?}
    E -- No --> F[Show StartBlockedBy reason]
    E -- Yes --> G[Show fault procedure]
    F --> H[Highlight component in 3D view]
    G --> H
    H --> I[Technician performs step]
    I --> J{Condition cleared?}
    J -- No --> K[Next step or escalate to remote expert]
    J -- Yes --> L[Confirm and log to CMMS]
    K --> I
```

### Integration with Enterprise Systems

| System | Integration Purpose | Typical Interface |
| --- | --- | --- |
| CMMS/EAM | Pull work orders, push completion and findings | REST APIs |
| Historian / time-series database | Show trends and past events in AR | REST, SQL, OPC UA HA |
| Document management | Retrieve manuals, drawings, SOPs | REST, file links |
| Identity provider | Single sign-on and role-based access | OIDC/SAML |
| Alarm management system | Show prioritized alarms with rationalization data | OPC UA A&C, REST |
| Digital twin platform | Provide 3D context and simulation | APIs, glTF-based assets |
| Spare parts inventory | Show part availability and location | REST |

### Remote Expert Assistance

Remote assistance sends the technician's camera view to an expert who can annotate the scene and talk through the repair.

**Design considerations**

- **Bandwidth and latency**: Video quality and annotation latency depend on the network. Plan Wi-Fi/5G coverage and test in the actual plant.
- **Offline fallback**: Cache procedures locally for areas with poor coverage.
- **Privacy and IP protection**: Cameras may capture proprietary processes or personnel. Define policies for recording, retention, and blurring.
- **Session context sharing**: Sharing a read-only view of PLC diagnostics with the expert shortens diagnosis, but access must follow the same authorization rules as on-site users.

A rough video bandwidth estimate:

$$B \approx \frac{W \times H \times f \times b}{C}$$

where $W \times H$ is the resolution, $f$ is frames per second, $b$ is bits per pixel (raw), and $C$ is the compression ratio. For 1280×720 at 30 fps, 12 bits per pixel (typical for 4:2:0 raw video) and $C = 100$:

$$B \approx \frac{1280 \times 720 \times 30 \times 12}{100} = 3{,}317{,}760 \text{ bit/s} \approx 3.3 \text{ Mbit/s}$$

**Output**

```text
Approximate video stream: about 3.3 Mbit/s per technician
```

This is an order-of-magnitude figure, since real codecs adapt bitrate to scene content and network conditions.

### Performance and Usability Considerations

| Factor | Consideration | Guideline |
| --- | --- | --- |
| Rendering frame rate | Low or unstable frame rates cause discomfort and jitter | Target the device's native refresh rate (often 60 Hz or higher); validate on target hardware |
| End-to-end data latency | Time from PLC change to overlay update | Define a requirement, for example under 1 s for status data. Subscription intervals, broker hops, and network all contribute |
| Information density | Too many overlays obscure the machine | Show only what is relevant to the current task; use progressive disclosure |
| Legibility | Text over bright or cluttered backgrounds | Use high-contrast labels with backing panels, size by viewing distance |
| Battery life | HMDs may last only a few hours of active use | Plan charging, hot-swap batteries, or shift-based device allocation |
| Interaction method | Gloves, noise, and PPE limit input | Offer voice, gaze/dwell, and large touch targets |
| Calibration | Interpupillary distance and fit | Provide quick calibration steps for each user |
| Network dependency | Dead zones disrupt sessions | Cache content, buffer data, and degrade gracefully |

The end-to-end latency budget can be written as:

$$L_{total} = L_{PLC} + L_{gateway} + L_{broker} + L_{network} + L_{render}$$

**Example**

With a 100 ms OPC UA publishing interval at the gateway, 10 ms broker processing, 40 ms network, and 30 ms render, plus an average 50 ms PLC-side contribution (half of a 100 ms update cycle assumed):

$$L_{total} \approx 50 + 100 + 10 + 40 + 30 = 230 \text{ ms}$$

**Output**

```text
Estimated average latency: about 230 ms
```

Treat this as an estimate. Worst-case latency is higher, and actual values depend on configuration and load.

### Safety, Security, and Compliance

#### Safety

AR must never become a safety dependency or a hazard in itself.

- **Do not treat AR displays as safety-rated indicators.** Safety status must come from safety-rated devices and procedures (for example, lockout/tagout verification, safety relays, and safety PLC diagnostics through approved means).
- **Verify de-energization physically** and with approved test methods. An overlay showing "motor stopped" does not replace verification before touching equipment.
- **Avoid distraction** near moving machinery, forklifts, and elevated work. Provide a quick way to hide overlays.
- **Check device certification** for hazardous areas.
- **Stale or wrong data risk**: Flag stale data visibly, and design overlays so ambiguity is obvious.
- **Ergonomics**: Limit continuous headset wear time per site policy.

#### Cybersecurity

| Risk | Mitigation |
| --- | --- |
| AR device with direct PLC access | Route through a gateway or API, no direct controller connectivity |
| Unauthorized command writes | Default to read-only. If write is required, use separate roles, confirmation steps, and audit logs |
| Lost or stolen device | Device management (MDM), encryption, remote wipe, short-lived tokens |
| Eavesdropping on wireless links | WPA3-Enterprise or equivalent, TLS for all application traffic |
| Cloud exposure of plant data | Segmentation, outbound-only connections, data minimization |
| Content tampering | Signed content packages, change control on procedures |
| Credential sharing | Individual authentication, SSO, session timeouts |

Align network design with **IEC 62443** zones and conduits, and keep wireless AR traffic in a segment with appropriate controls between it and the control network.

### Data Quality Handling in AR

AR overlays should reflect data quality explicitly:

| Condition | Recommended Display Behavior |
| --- | --- |
| Good quality, fresh timestamp | Normal rendering |
| Uncertain quality | Show value with a caution indicator |
| Bad quality | Hide value, show "No valid data" marker |
| Stale (no update within threshold) | Gray out with "last updated N s ago" |
| Heartbeat stopped | Show "Controller not responding" banner |
| Network lost | Show "Offline" and fall back to cached procedures |

A simple staleness test:

$$\text{stale if } (t_{now} - t_{source}) > T_{max}$$

where $t_{source}$ is the source timestamp and $T_{max}$ is the allowed age. Clocks must be synchronized (NTP or PTP) for this comparison to be meaningful.

### Example Implementation: Data Gateway for AR

The following Python sketch is a minimal read-only API that an AR client can query for modeled asset data. It subscribes to MQTT topics and serves the latest value with a staleness flag. It is a teaching sketch, not production-hardened. Library APIs (notably `paho-mqtt` 2.x vs 1.x and `Flask` versions) differ, so verify against installed versions.

```python
import json
import time
import threading
from flask import Flask, jsonify, abort
import paho.mqtt.client as mqtt

BROKER_HOST = "broker.plant.local"
BROKER_PORT = 8883
SUBSCRIBE_FILTER = "acme/dallas/packaging/line1/conveyor3/#"
STALE_AFTER_S = 5.0

latest = {}                 # topic -> {"payload": dict, "received": epoch seconds}
lock = threading.Lock()


def on_message(client, userdata, msg):
    try:
        payload = json.loads(msg.payload.decode("utf-8"))
    except (ValueError, UnicodeDecodeError):
        return  # ignore malformed payloads
    with lock:
        latest[msg.topic] = {"payload": payload, "received": time.time()}


def start_mqtt():
    client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="ar-gateway")
    client.tls_set()  # production: configure CA, client certificate, and key
    client.on_message = on_message
    client.connect(BROKER_HOST, BROKER_PORT, keepalive=30)
    client.subscribe(SUBSCRIBE_FILTER, qos=1)
    client.loop_start()


app = Flask(__name__)


@app.get("/api/v1/asset/<path:asset_path>")
def get_asset(asset_path):
    """Return all known attributes under an asset path, with staleness flags."""
    prefix = asset_path.rstrip("/") + "/"
    now = time.time()
    result = {}
    with lock:
        for topic, entry in latest.items():
            if topic.startswith(prefix):
                age = now - entry["received"]
                result[topic[len(prefix):]] = {
                    **entry["payload"],
                    "ageSeconds": round(age, 2),
                    "stale": age > STALE_AFTER_S,
                }
    if not result:
        abort(404)
    return jsonify(result)


if __name__ == "__main__":
    start_mqtt()
    # Read-only API: no endpoints that write to the PLC. Add authentication and TLS in production.
    app.run(host="0.0.0.0", port=8080)
```

**Output**

Example response to `GET /api/v1/asset/acme/dallas/packaging/line1/conveyor3`:

```json
{
  "state": {
    "value": "Idle",
    "quality": "Good",
    "sourceTimestamp": "2026-11-17T08:42:15.310000+00:00",
    "ageSeconds": 0.8,
    "stale": false
  },
  "startPermissive/blockedBy": {
    "value": "GuardOpen",
    "quality": "Good",
    "sourceTimestamp": "2026-11-17T08:42:15.310000+00:00",
    "ageSeconds": 0.8,
    "stale": false
  }
}
```

This sketch uses the broker receipt time to compute age. For stricter accuracy, compute age from the source timestamp when device clocks are synchronized.

### Platforms and Tooling Landscape

AR maintenance solutions fall into several categories. Offerings change frequently, so verify current capabilities, licensing, and supported devices in vendor documentation.

| Category | Examples | Notes |
| --- | --- | --- |
| Industrial AR platforms | PTC Vuforia (Studio, Expert Capture, Chalk), Siemens (Teamcenter-linked AR offerings), Rockwell Automation (FactoryTalk-related AR offerings) | Strong integration with CAD, PLM, or automation vendor data |
| Remote assistance and workflow platforms | TeamViewer Frontline, Microsoft Dynamics 365 Remote Assist (check current availability), XMReality | Video-centered, expert annotation |
| Headsets and devices | Microsoft HoloLens 2 (verify current support status), RealWear, Magic Leap 2, Vuzix, ruggedized tablets | Choice depends on environment and hazardous-area needs |
| Development frameworks | Unity with AR Foundation, ARKit, ARCore, OpenXR, WebXR | For custom applications |
| Data connectivity | OPC UA, MQTT, REST gateways, IoT platforms | Bridge between PLC data and AR content |

Selection criteria:

- Device support and certifications for the plant environment
- Quality and speed of tracking in your lighting and equipment conditions
- Authoring effort and reuse of existing CAD/documentation
- Data connectivity options (OPC UA, MQTT, REST) and read-only enforcement
- Offline capability
- Identity, audit, and MDM integration
- Total cost of ownership, including content maintenance

### Implementation Roadmap

1. **Define the use case and success metrics**: for example, reduced mean time to repair (MTTR), fewer repeat visits, faster onboarding.
2. **Assess data readiness**: tag naming, UDT structure, alarm texts, OPC UA availability, and asset identification.
3. **Select devices and platform** through a pilot comparison in real plant conditions.
4. **Design identification and anchoring**: marker placement standards, spatial mapping approach.
5. **Build the data path**: edge gateway, modeled topics or API, security controls.
6. **Author content for a small asset group**: reuse templates across similar machines.
7. **Pilot with technicians**: gather feedback on legibility, comfort, and trust in the data.
8. **Validate safety and security**: review by safety, IT/OT security, and operations.
9. **Measure and iterate**: compare against baseline metrics.
10. **Scale with governance**: version-controlled content, review process, device management, and training.

### Measuring Value

Common metrics:

| Metric | Definition |
| --- | --- |
| MTTR | Mean time to repair: total repair time divided by number of repairs |
| First-time fix rate | Percentage of faults resolved on the first visit |
| Travel avoided | Number of site visits replaced by remote assistance |
| Procedure compliance | Percentage of steps completed and confirmed as written |
| Onboarding time | Time for new technicians to reach independent competence |

$$MTTR = \frac{\sum_{i=1}^{n} t_{repair,i}}{n}$$

**Example**

Before AR, five repairs took 60, 90, 45, 75, and 80 minutes. After AR, they took 45, 70, 40, 55, and 60 minutes.

$$MTTR_{before} = \frac{60+90+45+75+80}{5} = 70 \text{ min}, \quad MTTR_{after} = \frac{45+70+40+55+60}{5} = 54 \text{ min}$$

**Output**

```text
MTTR reduction: 16 min (about 22.9 %)
```

These sample numbers are illustrative. Real results depend on fault types, training, content quality, and baseline process, so compare like-for-like fault categories and avoid attributing all improvement to AR alone.

### Common Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Overlays drift or float away from equipment | Tracking loss, poor lighting, or moved equipment | Re-scan marker, add more markers, update spatial anchors |
| Overlay shows old values | Stale data not flagged, broker or gateway issue | Enforce staleness logic, check subscription and gateway health |
| Wrong asset displayed | Duplicate or mislabeled markers | Unique marker IDs, audit marker installation, include human-readable label |
| Tag values look wrong (units, scaling) | Mismatched scaling between PLC, gateway, and AR content | Verify against HMI/SCADA, centralize scaling in the data layer |
| Technician distrusts the display | Past errors or unexplained discrepancies | Show data source and timestamp, validate against known references during pilot |
| Poor Wi-Fi in dead zones | Coverage gaps and interference | Site survey, add access points, offline content caching |
| Headset unusable in bright or hot areas | Display brightness limits, thermal throttling | Choose appropriate device, use tablets in those zones |
| High PLC communication load | Multiple devices connecting directly | Route through a shared gateway with subscriptions |
| Procedure outdated vs. machine | Content not under change control | Link content version to equipment revision, review process |
| Access denied unexpectedly | Role mapping errors | Review identity provider groups and asset permission mapping |

### Governance of AR Content

- **Version control**: Store content and bindings in a repository with review and approval.
- **Linkage to equipment revisions**: Tie procedures to machine models, firmware, and program versions.
- **Review cycle**: Reassess content after PLC program changes, tag renames, or machine modifications.
- **Ownership**: Assign an owner per asset family for content accuracy.
- **Audit trail**: Record who viewed which procedures and confirmed which steps.
- **Training**: Teach technicians the limits of AR guidance and when to escalate.

### Maturity Progression

| Level | Characteristics |
| --- | --- |
| 1. Static AR | QR-triggered manuals and videos, no live data |
| 2. Live data overlays | Read-only tag values on anchored gauges |
| 3. Diagnostic guidance | Fault-aware procedures driven by alarm and state data |
| 4. Integrated workflow | CMMS, historian, and digital twin integration with logged outcomes |
| 5. Predictive and adaptive | Analytics-driven prompts, dynamic procedures, scaled across sites |

**Conclusion**

Augmented reality for maintenance gives technicians a context-rich view of PLC-controlled equipment by combining spatial registration with live, modeled controller data. Its effectiveness depends less on the headset than on the supporting foundations: structured PLC diagnostics (UDTs, reason codes, heartbeats), a shared gateway or data layer that protects the controller, reliable asset identification, explicit handling of stale and bad-quality data, and strong security and safety boundaries. Deployed as a read-and-guide tool under proper change control, it can shorten diagnosis and repair times and improve consistency across technicians and sites.

**Next Steps**

- Prototype a single-asset AR overlay: expose a UDT from a PLC simulator, publish it through an OPC UA/MQTT gateway, and bind it to a marker-anchored tablet display.
- Define a standard marker placement and asset-ID scheme for one production line.
- Create a reason-code table and multilingual text lookup for common machine faults.
- Run a pilot with defined MTTR and first-time-fix baselines.

**Related Topics**

- Industrial DataOps and Unified Namespace design
- OPC UA information models and companion specifications
- Digital twins for industrial assets
- Alarm management and rationalization (ISA-18.2)
- Computerized maintenance management systems (CMMS) integration
- Condition monitoring and predictive maintenance
- Remote access and secure connectivity (IEC 62443)
- Wireless networking for plants (Wi-Fi 6/6E, private 5G)
- Human factors and ergonomics for wearable devices
- Lockout/tagout and safe maintenance procedures