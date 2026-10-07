## Data Privacy in Robot Sensing


### Overview

Autonomous Mobile Robots (AMRs) carry dense sensor suites (cameras, LiDAR, microphones, radio interfaces) that operate continuously in spaces where people live and work. Unlike a fixed CCTV camera, an AMR moves, builds persistent maps, runs onboard inference, and often uploads telemetry to fleet platforms. This makes it a mobile data-collection platform whose privacy impact has to be engineered, not just documented.

**Data privacy in robot sensing** is the discipline of ensuring that data about identifiable people, their behavior, and their environments is collected, processed, stored, and shared lawfully, proportionately, and securely across the robot's whole lifecycle.

> This material is technical education, not legal advice. Regulatory details vary by jurisdiction and change over time. Verify current legal text with qualified counsel.

**Key Points**

- Privacy risk comes from what can be inferred from sensor data, not only from what is explicitly recorded.
- Safety-critical perception (obstacle avoidance) rarely needs identity-level detail. Design the pipeline to discard identity-bearing information as early as possible.
- Privacy controls must be enforced in architecture (trust boundaries, redaction at the edge, retention limits), not only in policy documents.
- Security is necessary but not sufficient for privacy. A perfectly encrypted dataset can still be over-collected, retained too long, or used for unrelated purposes.

---

### Why AMRs Create Distinct Privacy Risks

| Characteristic | Privacy implication |
| --- | --- |
| Mobility | Coverage of private areas (offices, patient rooms, homes) that fixed sensors never reach |
| Persistence | Long-term maps and logs enable pattern-of-life analysis |
| Proximity | Sensors operate at short range, giving high-detail capture of faces, screens, and documents |
| Autonomy | People may be unaware of what is recorded or when |
| Connectivity | Fleet telemetry and cloud inference move data across organizational and national borders |
| Multi-purpose sensing | Data collected for navigation can be reused for analytics or surveillance (function creep) |
| Bystanders | Non-users (visitors, passers-by) cannot consent and often cannot even be notified |

---

### Sensor Modalities and Privacy Exposure

#### Exposure by Sensor Type

| Sensor | Directly identifying content | Inference risks | Typical mitigation |
| --- | --- | --- | --- |
| RGB / RGB-D camera | Faces, badges, license plates, screens, documents | Activity, emotion, health cues, relationships | On-device redaction, resolution cap, privacy masks |
| Thermal camera | Body presence, fever indicators | Health status, occupancy | Restrict to aggregate/threshold outputs |
| 2D/3D LiDAR | Usually no direct identity | Gait, body shape, occupancy patterns, room layout | Dynamic-object filtering, map sanitization |
| Radar (mmWave) | Micro-Doppler signatures | Vital signs (breathing, heart rate), gait | Limit processing to detection and tracking |
| Microphone array | Speech content, speaker voice | Conversations, speaker identity | Local wake-word/keyword processing, no raw audio upload |
| IMU / odometry | None directly | Robot path reveals where people congregate | Coarsen logs, limit retention |
| Wi-Fi / BLE scanning | Device MAC addresses, SSIDs | Device presence, tracking individuals | Hash with rotating salt, or disable scanning |
| Ultrasonic / ToF | None | Low risk | Standard security |
| Semantic maps / SLAM | Room labels ("bedroom"), object inventories | Habits, valuables, occupancy schedules | Access control, label minimization |
| Fleet telemetry / logs | Robot IDs tied to locations/times | Staff movement, schedules | Pseudonymize, aggregate |

#### Resolution and Identifiability

Sensor parameters determine identifiability, so they are privacy design parameters.

**LiDAR point spacing** at range $r$ with angular resolution $\theta$ (in radians) is approximately:

$$s \approx r\,\theta$$

For example, at $r = 5\ \text{m}$ and $\theta = 0.2^\circ \approx 0.00349\ \text{rad}$, the point spacing is about $17.5\ \text{mm}$. This is fine enough to capture body shape and gait cycle features.

**Face size in pixels** for a pinhole camera with focal length $f_{px}$ (in pixels), physical face width $w$, and distance $d$:

$$n \approx \frac{f_{px}\,w}{d}$$

With $f_{px} = 600$, $w = 0.16\ \text{m}$, and $d = 3\ \text{m}$, the face spans about $32$ pixels. Face recognition accuracy generally degrades as pixel count falls, but no single threshold guarantees non-identifiability. [Inference] Do not treat a lower resolution as a substitute for redaction without empirical testing on your own model and threat assumptions.

---

### Personal Data Categories and Inference Risks

#### Categories Relevant to Sensing

- **Direct identifiers**: face imagery, voice, license plates, name badges, device identifiers.
- **Biometric data**: face templates, gait signatures, voiceprints, vital-sign radar signatures. Many regimes treat biometric data used for identification as a special or sensitive category.
- **Behavioral data**: trajectories, dwell times, interaction patterns.
- **Environmental data that reveals private life**: home layouts, screen contents, mail, medical equipment.
- **Derived data**: embeddings, re-identification features, occupancy predictions, emotion classifications.

#### Re-identification and Linkage

Data that looks anonymous can often be linked back to individuals:

1. **Trajectory uniqueness**: a small number of spatiotemporal points can single out one person in a dataset.
2. **Cross-sensor fusion**: anonymous LiDAR tracks combined with a badge-reader log can name the person being tracked.
3. **Map differencing**: comparing maps from different times reveals what changed in a room and when.
4. **Embedding leakage**: feature vectors from recognition networks can retain identity information even if images are discarded. [Inference] The degree depends on the model and the attack.

---

### Regulatory and Standards Landscape

#### Legal Frameworks (Illustrative, Not Exhaustive)

| Instrument | Jurisdiction | Relevance to robot sensing |
| --- | --- | --- |
| General Data Protection Regulation (GDPR) | EU/EEA | Lawful basis (Art. 6), special categories incl. biometric data (Art. 9), data minimization and storage limitation (Art. 5), transparency (Arts. 12–14), data protection by design and default (Art. 25), security (Art. 32), impact assessment (Art. 35) |
| EDPB Guidelines 3/2019 on video devices | EU/EEA | Interpretive guidance on camera-based processing, applicable in principle to robot-mounted cameras |
| EU AI Act | EU | Prohibits specific practices (e.g., certain biometric identification and emotion recognition uses) and imposes obligations on high-risk systems. Check current text and applicability dates. |
| UK GDPR and Data Protection Act 2018 | UK | Parallel to GDPR with UK-specific guidance |
| Data Privacy Act of 2012 (Republic Act No. 10173) | Philippines | Transparency, legitimate purpose, and proportionality principles. Enforced by the National Privacy Commission, which also issues guidance on CCTV-type systems. |
| CCPA / CPRA | California, USA | Notice, access, deletion rights. Precise geolocation and biometric information are sensitive personal information. |
| Illinois BIPA | Illinois, USA | Written consent and retention rules for biometric identifiers |
| HIPAA | USA (healthcare) | Applies when robots in covered entities handle protected health information (e.g., hospital delivery AMRs) |
| APPI | Japan | Purpose specification and handling rules for personal information |
| PIPL | China | Consent-centered regime with strict cross-border transfer rules |
| LGPD | Brazil | GDPR-style principles and rights |

#### Standards and Frameworks

| Standard / framework | Role |
| --- | --- |
| ISO/IEC 29100 | Privacy framework: actors, principles, safeguards vocabulary |
| ISO/IEC 27001 | Information security management system |
| ISO/IEC 27701 | Privacy information management extension to ISO/IEC 27001 |
| ISO/IEC 29134 | Guidelines for privacy impact assessment |
| NIST Privacy Framework | Risk-based privacy program structure (Identify, Govern, Control, Communicate, Protect) |
| IEEE 7002 | Data privacy process for systems that handle personal data |
| IEC 62443 | Industrial automation and control system cybersecurity (relevant to fleet and facility integration) |
| ETSI EN 303 645 | Baseline security for consumer IoT, relevant for consumer-grade robots |
| LINDDUN | Privacy threat-modeling methodology |

Note that robot safety standards such as ISO 3691-4 and ANSI/A3 R15.08 address physical safety, not privacy. Safety requirements can, however, force sensing (e.g., person detection) that must then be implemented in a privacy-preserving way.

---

### Privacy Principles Mapped to Robotics

| Principle | Robotics interpretation | Concrete control |
| --- | --- | --- |
| Purpose limitation | Sensor data collected for navigation is not reused for analytics without a new legal basis | Purpose tags on data streams, policy engine enforcing allowed consumers |
| Data minimization | Collect only what the function requires | Lower resolution, cropped field of view, on-device inference that outputs only detections |
| Storage limitation | Raw data has a short, defined lifetime | Ring buffers, automatic deletion, no raw retention by default |
| Transparency | People can tell the robot senses them and why | Status LEDs, signage, QR-linked notices, published data inventory |
| Accuracy | Derived data (e.g., identity matches) is correct or not used for significant decisions | Confidence thresholds, human review |
| Integrity and confidentiality | Data is protected in use, transit, and storage | Encryption, authenticated middleware, access control |
| Accountability | Controller can demonstrate compliance | Audit logs, DPIA, records of processing |
| Data subject rights | Access, deletion, objection are operationally possible | Data indexing by pseudonymous key, deletion workflows |

---

### Privacy-Preserving Architecture

#### Design Pattern: Privacy at the Edge

The core pattern is a **trust boundary at the robot**. Raw sensor data is processed inside an isolated perception component. Only minimized, redacted, or aggregated outputs cross the boundary to storage, fleet services, or operators.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Privacy-Preserving Sensing Pipeline (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Privacy-Preserving Sensing Pipeline (svg_diagram)</text>
<rect x="20" y="50" width="590" height="250" rx="10" fill="#f4f8ff" stroke="#3366cc" stroke-width="2" stroke-dasharray="8 4" />
<text x="36" y="72" fill="#3366cc" font-weight="bold">Robot trust boundary (raw data never leaves)</text>
<rect x="40" y="95" width="110" height="60" rx="6" fill="#ffffff" stroke="#333" />
<text x="95" y="120" text-anchor="middle">Camera</text>
<text x="95" y="138" text-anchor="middle">LiDAR / Mic</text>
<rect x="40" y="195" width="110" height="60" rx="6" fill="#ffffff" stroke="#333" />
<text x="95" y="220" text-anchor="middle">Wi-Fi / BLE</text>
<text x="95" y="238" text-anchor="middle">IMU / Odom</text>
<rect x="200" y="125" width="130" height="80" rx="6" fill="#fff3e0" stroke="#e65100" />
<text x="265" y="152" text-anchor="middle">Edge redaction</text>
<text x="265" y="170" text-anchor="middle">blur / mask /</text>
<text x="265" y="188" text-anchor="middle">filter dynamic</text>
<rect x="380" y="125" width="100" height="80" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="430" y="158" text-anchor="middle">Policy</text>
<text x="430" y="176" text-anchor="middle">engine</text>
<rect x="510" y="95" width="90" height="60" rx="6" fill="#ffffff" stroke="#333" />
<text x="555" y="122" text-anchor="middle">Encrypted</text>
<text x="555" y="140" text-anchor="middle">short buffer</text>
<rect x="510" y="195" width="90" height="60" rx="6" fill="#ffffff" stroke="#333" />
<text x="555" y="222" text-anchor="middle">Navigation</text>
<text x="555" y="240" text-anchor="middle">stack</text>
<rect x="690" y="125" width="190" height="80" rx="6" fill="#fce4ec" stroke="#ad1457" />
<text x="785" y="152" text-anchor="middle">Fleet / cloud</text>
<text x="785" y="170" text-anchor="middle">aggregates, pseudonymized</text>
<text x="785" y="188" text-anchor="middle">telemetry only</text>
<line x1="150" y1="125" x2="200" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="150" y1="225" x2="200" y2="185" stroke="#333" stroke-width="1.5" />
<line x1="330" y1="165" x2="380" y2="165" stroke="#333" stroke-width="1.5" />
<line x1="480" y1="150" x2="510" y2="130" stroke="#333" stroke-width="1.5" />
<line x1="480" y1="180" x2="510" y2="220" stroke="#333" stroke-width="1.5" />
<line x1="610" y1="165" x2="690" y2="165" stroke="#ad1457" stroke-width="2" />
<text x="650" y="155" text-anchor="middle" fill="#ad1457">TLS</text>
<text x="450" y="335" text-anchor="middle" fill="#555">Only policy-approved, minimized outputs cross the boundary</text>
</svg>

#### Data Lifecycle Flow

```mermaid
flowchart TD
    A[Raw sensor frame] --> B{Needed beyond<br/>real-time control?}
    B -- No --> C[Process in RAM<br/>discard immediately]
    B -- Yes --> D[Edge redaction<br/>blur, mask, filter]
    D --> E{Contains residual<br/>personal data?}
    E -- Yes --> F[Encrypt and apply<br/>short retention limit]
    E -- No --> G[Aggregate or<br/>pseudonymize]
    F --> H[Access-controlled<br/>incident review only]
    G --> I[Fleet analytics<br/>and map updates]
    H --> J[Automatic deletion<br/>at retention expiry]
    I --> J
```

---

### Technical Controls

#### 1. Data Minimization at the Sensor

- **Field-of-view masks**: exclude regions of the image that are never needed (e.g., the upper half of the frame for a floor-facing obstacle camera).
- **Privacy zones**: geofenced areas (restrooms, treatment rooms) where cameras and microphones are disabled or restricted to range-only sensors.
- **Modality substitution**: use LiDAR or depth-only perception where RGB is not required for the function.
- **Resolution and frame-rate caps**: set to the minimum that satisfies the functional requirement, and document the justification.
- **Hardware controls**: physical shutters or hardware-level mic disable for zones or modes, since software-only disables can be bypassed by compromised firmware.

#### 2. Edge Redaction of Imagery

Redaction should run **before** any frame is written to disk or published beyond the perception process. Two points matter:

- **Fail closed**: if the detector errors or times out, drop the frame rather than pass the original through.
- **Prefer irreversible transforms**: light Gaussian blur can sometimes be partially reversed. Solid fill or heavy pixelation is stronger.

**Example**

A ROS 2 node that redacts detected faces and republishes a sanitized stream:

```python
import cv2
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import Image
from cv_bridge import CvBridge


class FaceRedactor(Node):
    def __init__(self):
        super().__init__("face_redactor")
        self.declare_parameter("mode", "fill")      # "fill" or "blur"
        self.declare_parameter("margin", 0.25)      # expand box by 25%
        self.declare_parameter("blur_kernel", 51)   # must be odd

        self.bridge = CvBridge()
        self.detector = cv2.CascadeClassifier(
            cv2.data.haarcascades + "haarcascade_frontalface_default.xml"
        )
        self.sub = self.create_subscription(
            Image, "camera/image_raw", self.on_image, 1
        )
        self.pub = self.create_publisher(Image, "camera/image_redacted", 10)

    def on_image(self, msg: Image):
        try:
            frame = self.bridge.imgmsg_to_cv2(msg, desired_encoding="bgr8")
            gray = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
            faces = self.detector.detectMultiScale(
                gray, scaleFactor=1.1, minNeighbors=3, minSize=(20, 20)
            )

            mode = self.get_parameter("mode").value
            margin = self.get_parameter("margin").value
            k = self.get_parameter("blur_kernel").value
            h, w = frame.shape[:2]

            for (x, y, fw, fh) in faces:
                dx, dy = int(fw * margin), int(fh * margin)
                x0, y0 = max(0, x - dx), max(0, y - dy)
                x1, y1 = min(w, x + fw + dx), min(h, y + fh + dy)
                if mode == "fill":
                    frame[y0:y1, x0:x1] = 0
                else:
                    roi = frame[y0:y1, x0:x1]
                    frame[y0:y1, x0:x1] = cv2.GaussianBlur(roi, (k, k), 0)

            out = self.bridge.cv2_to_imgmsg(frame, encoding="bgr8")
            out.header = msg.header
            self.pub.publish(out)
        except Exception as exc:  # fail closed: never forward the raw frame
            self.get_logger().error(f"Redaction failed, frame dropped: {exc}")


def main():
    rclpy.init()
    rclpy.spin(FaceRedactor())
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Output**

The node publishes `camera/image_redacted` with detected face regions zero-filled. Frames that cause an exception are dropped and logged.

**Limitations**

- A Haar cascade detects mostly frontal faces and has limited recall. Production systems typically use a CNN-based detector, plus detectors for license plates, screens, and text.
- Redaction recall is never 100%. Combine it with resolution limits, privacy zones, and short retention.
- Downstream consumers must subscribe only to the redacted topic. Enforce this with middleware permissions (see ROS 2 security below), not convention.

#### 3. LiDAR and Map Sanitization

- **Dynamic-object removal**: filter moving objects (people) out of persistent maps so that maps describe structure rather than occupancy history. Common approaches include occupancy-decay models and learned moving-object segmentation.
- **Semantic label minimization**: store only labels the function needs ("shelf", "door") rather than sensitive ones ("bedroom", "patient room 4").
- **Map access control**: treat maps as sensitive assets. They reveal building layouts and can support physical-security attacks.
- **Trajectory handling**: people-tracking output used for collision avoidance should live in RAM only, with no persistent track storage unless a specific purpose requires it.

#### 4. Audio Privacy

- Process wake words and commands **on-device**, and transmit only recognized intents or short post-wake-word segments with clear indicators.
- Avoid always-on recording. Use a short ring buffer that is overwritten, never flushed to disk without a trigger.
- Provide a hardware mute with a visible state indicator.

#### 5. Radio and Network Sensing

- If the robot scans Wi-Fi or BLE for localization, prefer access-point fingerprints (infrastructure) over client-device observations.
- If client devices must be observed, hash identifiers with a keyed hash and a rotating salt, and do not retain the salt beyond the rotation window.

#### 6. Differential Privacy for Aggregate Analytics

For fleet-level statistics (e.g., visitor counts per zone), **differential privacy** provides a formal bound on what the output reveals about any individual. A randomized mechanism $M$ is $\varepsilon$-differentially private if, for all neighboring datasets $D$ and $D'$ (differing in one individual's data) and all output sets $S$:

$$\Pr[M(D) \in S] \le e^{\varepsilon}\,\Pr[M(D') \in S]$$

The **Laplace mechanism** achieves this for a numeric query $f$ with sensitivity $\Delta f$:

$$M(D) = f(D) + \text{Lap}\!\left(\frac{\Delta f}{\varepsilon}\right)$$

**Example**

```python
import numpy as np

rng = np.random.default_rng()

def dp_count(true_count: int, epsilon: float, sensitivity: float = 1.0) -> float:
    """Release a zone occupancy count with epsilon-DP (Laplace mechanism)."""
    noisy = true_count + rng.laplace(loc=0.0, scale=sensitivity / epsilon)
    return max(0.0, noisy)  # post-processing does not weaken the guarantee

print(dp_count(true_count=42, epsilon=0.5))
```

**Output**

A noisy count near 42. With $\varepsilon = 0.5$ and $\Delta f = 1$, the noise scale is $2$, so typical deviations are a few units.

**Caveats**

- Sensitivity of $1$ assumes each person contributes at most once to the query. A person who appears in many time windows needs composition accounting: total privacy loss accumulates across releases.
- The choice of $\varepsilon$ is a policy decision with no universal value. [Inference] Smaller values give stronger privacy but noisier statistics, and suitable values depend on context.

#### 7. k-Anonymity for Telemetry Exports

A released dataset satisfies **k-anonymity** if every record is indistinguishable, on its quasi-identifiers (zone, time bucket, robot ID class), from at least $k-1$ other records. For robot logs this typically means coarsening timestamps, merging small zones, and suppressing rare combinations. k-anonymity alone does not defend against linkage with auxiliary data, so combine it with access controls and retention limits.

#### 8. Encryption, Authentication, and Access Control

- **In transit**: TLS for robot-to-cloud links, with mutual authentication (mTLS) for fleet services.
- **At rest**: full-disk or per-file encryption on the robot, with keys in a TPM or secure element where available.
- **On the robot network**: authenticate and encrypt inter-node traffic (see SROS2 below).
- **Role-based access**: separate roles for operators, maintenance staff, and data analysts. Raw-data access should be exceptional, time-limited, and logged.
- **Audit logging**: record who accessed which data, when, and under what justification.

#### 9. ROS 2 Security (SROS2)

ROS 2 uses DDS-Security, configured through SROS2, to provide authentication, encryption, and per-topic access control.

```bash
export ROS_SECURITY_KEYSTORE=~/sros2_keystore
ros2 security create_keystore $ROS_SECURITY_KEYSTORE
ros2 security create_enclave $ROS_SECURITY_KEYSTORE /amr/face_redactor
ros2 security create_enclave $ROS_SECURITY_KEYSTORE /amr/fleet_uplink

export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce

ros2 run my_privacy_pkg face_redactor --ros-args --enclave /amr/face_redactor
```

In each enclave's permissions policy, allow the redactor to subscribe to `camera/image_raw` and publish `camera/image_redacted`, and allow the fleet uplink to subscribe **only** to `camera/image_redacted`. Exact policy syntax and tooling vary across ROS 2 distributions, so consult the documentation for your release.

Additional OS-level hardening complements DDS-Security, since any process holding the right keys can read the topic:

- Run the redactor as a dedicated user or container with no network egress.
- Store raw frames only in memory (e.g., `tmpfs`), never on persistent storage.
- Keep keystore files readable only by the processes that need them.

#### 10. Transparency and Signaling

- **Recording indicators**: a visible LED or display state that distinguishes "navigation only" from "recording for incident review."
- **Notices**: signage at entrances and on the robot, with a QR code linking to the data inventory, purposes, retention periods, and contact point.
- **Consent where required**: for employees or patients, obtain consent or document another lawful basis. For public or bystander capture, rely on a documented basis (e.g., legitimate interests) with safeguards, and verify jurisdiction-specific rules.

#### 11. Retention and Deletion

| Data class | Suggested default | Note |
| --- | --- | --- |
| Raw camera/audio frames | RAM only, no persistence | Persist only on a defined trigger (e.g., collision event) |
| Incident clips | Short fixed window, automatic deletion | Duration set by policy and law |
| Redacted analytics | Aggregate and retain as needed | Re-assess re-identification risk |
| Maps | Retain while operational | Sanitized of dynamic objects |
| Audit logs | Per security policy | Contain personal data too |

Retention values are design parameters that depend on purpose and jurisdiction. Implement them in code (ring buffers, scheduled purge jobs), and verify deletion actually removes backups and replicas.

---

### Threat Modeling for Privacy

#### LINDDUN Categories Applied to an AMR

| Category | Robot example | Countermeasure |
| --- | --- | --- |
| Linking | Joining LiDAR tracks with badge logs | Separate datasets, access control, k-anonymity |
| Identifying | Face recognition on camera stream | Redaction, disable recognition by default |
| Non-repudiation | Logs that prove a person's presence in a zone | Minimize and coarsen logs |
| Detecting | Inferring that a person visited a room | Aggregate counts, differential privacy |
| Data disclosure | Stolen robot disk or intercepted uplink | Encryption, secure boot, TLS |
| Unawareness | Bystanders unaware of recording | Indicators, signage, notices |
| Non-compliance | Retaining data beyond policy | Automated retention, audits |

Combine LINDDUN with a security-focused model such as STRIDE, since many privacy breaches start as security failures (e.g., spoofing a fleet operator).

---

### Data Protection Impact Assessment for an AMR Deployment

A **Data Protection Impact Assessment (DPIA)**, called a Privacy Impact Assessment (PIA) in some frameworks, is a structured analysis of privacy risk before deployment. Many regimes require one for large-scale monitoring or biometric processing. Typical steps:

1. **Describe the processing**: sensors, data flows, purposes, recipients, retention, locations.
2. **Assess necessity and proportionality**: why each sensor and data type is needed, and what less intrusive alternatives exist.
3. **Identify risks** to individuals (not just to the organization).
4. **Select mitigations** and record residual risk.
5. **Consult stakeholders**, including affected staff, and the regulator where required.
6. **Review** when the robot's capabilities, software, or environment change.

**Example**

A hospital logistics AMR navigates corridors carrying supplies and uses a forward RGB-D camera plus LiDAR.

| Risk | Likelihood | Severity | Mitigation | Residual |
| --- | --- | --- | --- | --- |
| Patients and visitors captured in imagery | High | Medium–High | On-device person detection only, redaction before any storage, no cloud image upload | Low |
| Patient-room interiors visible through open doors | Medium | High | Geofenced privacy zones, camera FoV mask, LiDAR-only mode near wards | Low–Medium |
| Stolen robot exposes stored data | Low | High | Full-disk encryption, no raw retention, remote wipe | Low |
| Function creep: footfall analytics for staffing | Medium | Medium | Purpose-tagged streams, governance approval required for new purposes | Low |
| Staff movement profiling via fleet logs | Medium | Medium | Pseudonymize, aggregate, restrict access | Low–Medium |

The likelihood and severity ratings here are illustrative and must be assessed per deployment.

---

### Testing and Verification

- **Redaction recall and precision**: measure on a labeled evaluation set that reflects real conditions (lighting, angles, occlusion, distance). Report **recall** prominently: $\text{recall} = \dfrac{TP}{TP + FN}$, since each false negative is a potential disclosure.
- **Red-team re-identification**: attempt to re-identify individuals from the released or stored data using auxiliary information.
- **Data-flow verification**: capture network traffic and inspect persistent storage to confirm that raw data never leaves the trust boundary.
- **Retention testing**: confirm that deletion jobs run and that backups, caches, and logs are also purged.
- **Regression tests**: re-run privacy tests after every perception-model or firmware update, since behavior may vary between versions.

---

### Common Pitfalls

- **Redacting after storing**: writing raw frames to disk "temporarily" before redaction creates a retention and breach risk.
- **Relying on blur alone**: weak blurs can be partially reversed, and missed detections leak faces.
- **Ignoring non-visual modalities**: LiDAR gait, radar vitals, and Wi-Fi identifiers can also identify people.
- **Persistent maps with people in them**: unfiltered dynamic objects turn a map into a surveillance record.
- **Debug logging in production**: verbose logs and rosbag recordings frequently contain raw sensor data and get forgotten.
- **Treating anonymization as binary**: anonymity depends on the adversary's auxiliary information and degrades over time.
- **No plan for bystanders**: notices, signage, and complaint channels are often omitted.
- **Vendor and cloud blind spots**: third-party perception APIs may retain uploaded data. Review contracts and data-processing agreements.

---

### Design Checklist

1. Enumerate every sensor and the personal data each can capture or infer.
2. Justify each collection against a specific, documented purpose.
3. Reduce resolution, field of view, and active time to the minimum needed.
4. Place redaction and minimization inside a trust boundary on the robot, and fail closed.
5. Encrypt at rest and in transit, and authenticate all inter-component links.
6. Set and automate retention limits, including backups and logs.
7. Tag data streams with purposes and enforce allowed consumers.
8. Provide visible indicators, notices, and a contact channel.
9. Complete a DPIA or PIA, and revisit it on material changes.
10. Test redaction recall, data flows, and deletion continuously.

---

**Key Points**

- Privacy in robot sensing is an architecture problem: decide early which data crosses which trust boundary.
- Identity can be inferred from many modalities beyond cameras, including LiDAR, radar, audio, and radio.
- Edge redaction, short retention, and aggregation are the most effective practical levers. Differential privacy and k-anonymity add formal or statistical protection for released analytics.
- Legal frameworks differ, but common principles (purpose limitation, minimization, storage limitation, transparency, security, accountability) map directly to engineering controls.
- Continuous verification matters because model updates, new features, and new deployments change the privacy profile.

**Conclusion**

AMRs can operate safely and usefully without becoming surveillance platforms, but only if privacy is treated as a first-class design requirement alongside safety and performance. The practical approach is to minimize what sensors capture, redact and aggregate at the edge, restrict and encrypt what remains, be transparent with the people affected, and validate each control empirically.

**Related Topics**

- Privacy Impact Assessment methodology and documentation templates
- Biometric data regulation and consent models
- Secure boot, TPM-based key storage, and firmware integrity for robots
- SROS2 policy authoring and DDS-Security governance files
- Federated learning and on-device model training for perception
- Privacy-preserving SLAM and map sharing
- Ethics of human-robot interaction and surveillance
- Incident response and breach notification for robot fleets
- Cross-border data transfer mechanisms for fleet telemetry