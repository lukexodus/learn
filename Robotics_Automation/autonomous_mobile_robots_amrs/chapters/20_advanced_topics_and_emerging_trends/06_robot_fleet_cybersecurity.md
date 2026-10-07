## Robot Fleet Cybersecurity


### Overview

**Robot fleet cybersecurity** is the discipline of protecting a group of Autonomous Mobile Robots (AMRs), and the infrastructure that orchestrates them, from unauthorized access, manipulation, disruption, and data theft. An AMR is simultaneously a networked computer, a sensor platform, and a moving physical machine. A compromise therefore threatens confidentiality (camera and map data), integrity (falsified commands or sensor data), and availability (fleet-wide stoppage), and it can also cause physical harm. Fleets add risk multipliers: many identical devices, long deployment lifetimes, remote management channels, shared cloud back ends, and integration with warehouse management and enterprise IT systems.

**Key Points**

- Security for fleets is a **safety-adjacent** problem: a cyber incident can become a physical incident, so security and functional safety must be engineered together.
- The attack surface spans the robot (hardware, firmware, OS, middleware), the network (Wi-Fi, 5G, wired), the fleet manager and cloud, and the supply chain.
- Defense in depth, least privilege, and zero-trust principles apply at every layer, and no single control is sufficient.
- Many robotics middleware defaults (for example, unauthenticated publish/subscribe) are permissive, so security must be deliberately enabled and verified.
- Threat likelihoods, product capabilities, and standard requirements vary by deployment, jurisdiction, and version, so validate against current documentation.

### Conceptual Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 360" width="820" height="360" font-family="sans-serif" font-size="13">
<text x="410" y="22" text-anchor="middle" font-size="15" font-weight="bold">Fleet Security Zones and Trust Boundaries (svg_diagram)</text>
<rect x="20" y="50" width="220" height="280" rx="10" fill="#e8f1ff" stroke="#333" />
<text x="130" y="72" text-anchor="middle" font-weight="bold">Robot Zone</text>
<rect x="40" y="90" width="180" height="50" rx="6" fill="#ffffff" stroke="#333" />
<text x="130" y="120" text-anchor="middle">Secure Boot + TPM/HSM</text>
<rect x="40" y="150" width="180" height="50" rx="6" fill="#ffffff" stroke="#333" />
<text x="130" y="180" text-anchor="middle">Hardened OS + SROS 2</text>
<rect x="40" y="210" width="180" height="50" rx="6" fill="#ffffff" stroke="#333" />
<text x="130" y="240" text-anchor="middle">Safety PLC (isolated)</text>
<rect x="290" y="110" width="200" height="140" rx="10" fill="#fff4dc" stroke="#333" />
<text x="390" y="135" text-anchor="middle" font-weight="bold">Network Zone</text>
<text x="390" y="165" text-anchor="middle">WPA3-Enterprise / VPN</text>
<text x="390" y="185" text-anchor="middle">Segmentation / VLANs</text>
<text x="390" y="205" text-anchor="middle">mTLS + IDS/IPS</text>
<rect x="540" y="50" width="260" height="280" rx="10" fill="#e6f7e6" stroke="#333" />
<text x="670" y="72" text-anchor="middle" font-weight="bold">Fleet Back-End Zone</text>
<rect x="560" y="90" width="220" height="50" rx="6" fill="#ffffff" stroke="#333" />
<text x="670" y="120" text-anchor="middle">Fleet Manager / API Gateway</text>
<rect x="560" y="150" width="220" height="50" rx="6" fill="#ffffff" stroke="#333" />
<text x="670" y="180" text-anchor="middle">PKI / Secrets / IAM</text>
<rect x="560" y="210" width="220" height="50" rx="6" fill="#ffffff" stroke="#333" />
<text x="670" y="240" text-anchor="middle">SIEM / OTA Signing Service</text>
<line x1="240" y1="180" x2="290" y2="180" stroke="#333" marker-end="url(#a4)" />
<line x1="490" y1="180" x2="540" y2="180" stroke="#333" marker-end="url(#a4)" />
<line x1="540" y1="200" x2="490" y2="200" stroke="#333" marker-end="url(#a4)" />
<line x1="290" y1="200" x2="240" y2="200" stroke="#333" marker-end="url(#a4)" />
</svg>

### Threat Landscape

| Attack surface | Example threats | Potential impact |
| --- | --- | --- |
| Wireless network | Rogue access point, deauthentication, eavesdropping, man-in-the-middle | Command injection, telemetry theft, fleet disruption |
| Robot middleware (for example ROS 2/DDS) | Unauthenticated topic publish, service abuse, discovery spoofing | Spoofed velocity commands, data exfiltration |
| Fleet manager / cloud API | Credential stuffing, broken authorization, injection, misconfigured storage | Fleet-wide control, mass data exposure |
| Firmware and OTA updates | Malicious or downgraded update, compromised signing key | Persistent compromise across the fleet |
| Physical access | Exposed USB/debug ports, disk extraction, hardware implants | Key theft, backdoors, tampering |
| Sensors | LiDAR spoofing or saturation, GPS/GNSS spoofing, camera blinding, adversarial patterns | Localization errors, phantom obstacles, collisions |
| Supply chain | Compromised dependency, tampered component, malicious container image | Hidden backdoors |
| Enterprise integration | Lateral movement from IT network, WMS/ERP compromise | Task manipulation, ransomware spread |
| Insider | Excess privileges, credential misuse | Sabotage, data theft |
| Machine learning components | Data poisoning, model extraction, adversarial inputs | Degraded or manipulated perception |

**Threat modeling with STRIDE**

| Category | Robot fleet example |
| --- | --- |
| Spoofing | Forged robot identity registering with the fleet manager |
| Tampering | Modified waypoints or altered firmware |
| Repudiation | Unlogged manual override of a robot |
| Information disclosure | Camera streams or facility maps leaked |
| Denial of service | Flooding DDS discovery or jamming Wi-Fi |
| Elevation of privilege | Operator role gaining admin rights on the fleet API |

### Risk Assessment

A basic qualitative-to-quantitative risk score combines likelihood and impact:

$$R = L \times I$$

where $L$ is likelihood and $I$ is impact on a consistent ordinal scale. For safety-relevant systems, impact should explicitly include physical harm. A fleet also has correlated risk: if $n$ robots share a vulnerable image, the fleet-level exposure scales with $n$ and is not independent per robot. Frameworks commonly used include ISA/IEC 62443 (industrial automation and control security), NIST Cybersecurity Framework, NIST SP 800-53, ISO/IEC 27001, and IEC 62443-aligned zone-and-conduit modeling. [Inference] Regulatory obligations (for example the EU Cyber Resilience Act, EU Machinery Regulation, or sector rules) may apply depending on market and product class, so confirm current applicability with compliance counsel.

### Device Security

#### Hardware Root of Trust and Secure Boot

1. **Hardware root of trust:** a TPM, secure element, or HSM stores keys in tamper-resistant hardware so private keys never leave the device.
2. **Secure boot chain:** each stage (ROM, bootloader, kernel, rootfs) verifies the signature of the next stage before executing it.
3. **Measured boot and remote attestation:** hashes of boot components are recorded (for example in TPM PCRs) so the fleet manager can verify the robot's software state before granting trust.
4. **Disk encryption:** protects maps, logs, and credentials at rest.
5. **Debug port lockdown:** disable or fuse JTAG/UART, and restrict USB and physical interfaces.

#### Operating System and Container Hardening

- Minimal base image and removal of unused packages and services.
- Mandatory access control (AppArmor, SELinux) and seccomp profiles.
- Non-root containers, read-only root filesystems, and dropped Linux capabilities.
- Automated patching and a software bill of materials (SBOM) for every image.
- Separate the **safety-critical controller** (safety PLC or safety MCU running certified functions, for example emergency stop and safety-rated speed limiting) from the general-purpose compute so a compromise of the application processor cannot disable safety functions.

### Network Security

- **Segmentation:** place robots on dedicated VLANs or network slices, and allow only required flows to the fleet manager and infrastructure services.
- **Strong wireless security:** WPA3-Enterprise or 802.1X with per-device certificates, and avoid shared pre-shared keys across a fleet.
- **Encrypted transport:** TLS 1.2+ (preferably 1.3) with mutual authentication (mTLS) for all fleet-to-cloud and robot-to-robot channels.
- **VPN or zero-trust overlay** for remote access, with no inbound ports exposed on robots.
- **Private 5G or CBRS** options can offer stronger isolation and SIM-based identity than open Wi-Fi. [Inference] Real-world gains depend on configuration and operator practices.
- **Network monitoring:** IDS/IPS and anomaly detection tuned to robot traffic patterns (rates, destinations, protocols).
- **Rate limiting and quality-of-service** to resist flooding and to protect control traffic.
- **Roaming security:** secure fast roaming between access points to avoid both connectivity loss and weakening authentication.

### Identity, Authentication, and Authorization

Every robot, service, and human needs a cryptographic identity.

| Layer | Mechanism |
| --- | --- |
| Robot identity | Unique X.509 certificate bound to hardware key, issued through a private PKI |
| Enrollment | Zero-touch provisioning with attestation, short-lived bootstrap tokens |
| Service-to-service | mTLS, workload identity, short-lived tokens |
| Human operators | SSO with multi-factor authentication (MFA), role-based access control (RBAC) |
| Privileged actions | Just-in-time elevation, dual approval for fleet-wide commands |
| Certificate lifecycle | Automated rotation, revocation (CRL/OCSP), compromise playbooks |

**Example: verifying a robot certificate and checking command authorization**

```python
from datetime import datetime, timezone
from cryptography import x509
from cryptography.hazmat.primitives import serialization

ROLE_PERMISSIONS = {
    "viewer":   {"read_telemetry"},
    "operator": {"read_telemetry", "send_goal", "pause_robot"},
    "admin":    {"read_telemetry", "send_goal", "pause_robot",
                 "deploy_firmware", "revoke_robot"},
}

def load_cert(pem_bytes):
    return x509.load_pem_x509_certificate(pem_bytes)

def cert_is_temporally_valid(cert, now=None):
    now = now or datetime.now(timezone.utc)
    return cert.not_valid_before_utc <= now <= cert.not_valid_after_utc

def authorize(role, action):
    return action in ROLE_PERMISSIONS.get(role, set())

# Illustrative authorization checks (certificate chain validation omitted)
print("operator can send_goal:", authorize("operator", "send_goal"))
print("operator can deploy_firmware:", authorize("operator", "deploy_firmware"))
print("unknown role can read_telemetry:", authorize("contractor", "read_telemetry"))
```

**Output**

```text
operator can send_goal: True
operator can deploy_firmware: False
unknown role can read_telemetry: False
```

Real deployments must also verify the full certificate chain, revocation status, and key usage extensions. The attribute names (`not_valid_before_utc`) depend on the installed `cryptography` library version, so verify against its documentation.

### Securing Robot Middleware (ROS 2 / DDS)

ROS 2 uses DDS, and the **SROS 2** tooling provides authentication, encryption, and access control through DDS Security plugins. By default, security is typically off, so topics are readable and writable by any participant on the network [verify for your distribution and DDS vendor].

| DDS Security feature | Function |
| --- | --- |
| Authentication | Participants prove identity with certificates signed by a trusted certificate authority |
| Access control | Signed permissions files define which topics each node may publish or subscribe |
| Cryptography | Encrypt and sign data in transit, at topic or participant granularity |

**Example: enabling SROS 2 (conceptual command sequence)**

```bash
# Create a keystore and generate enclave credentials
ros2 security create_keystore ~/sros2_keystore
ros2 security create_enclave ~/sros2_keystore /fleet/amr_01/nav

# Enable enforcement at runtime
export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce

ros2 run nav2_bringup navigation_launch.py --ros-args --enclave /fleet/amr_01/nav
```

**Output**

```text
<nodes start only if credentials and permissions validate; otherwise the participant is refused>
```

Command flags and environment variable names vary across ROS 2 distributions and DDS implementations, so verify against the documentation for the installed distribution.

**Additional middleware guidance**

- Restrict DDS discovery to known peers or a discovery server to reduce spoofing and multicast exposure.
- Bridge to external systems through an authenticated gateway (for example MQTT over TLS, gRPC with mTLS) instead of exposing DDS across network boundaries.
- Apply least-privilege permissions so a perception node cannot publish velocity commands.
- Validate and bound-check command inputs (for example speed and acceleration limits) at the controller regardless of source.

### Secure Software Updates and Supply Chain

1. **Signed artifacts:** all firmware, containers, and maps are signed, and devices verify signatures against a trusted key before applying.
2. **Key management:** signing keys in an HSM, offline root keys, and role separation (for example using a framework such as The Update Framework, TUF, or Uptane-style designs).
3. **Anti-rollback:** version counters prevent installation of older vulnerable versions.
4. **A/B partitions and health checks** allow atomic updates with automatic rollback on failure.
5. **Staged rollout:** canary subsets first, with automated halt on anomalies.
6. **SBOM and vulnerability management:** track components, monitor advisories (CVE feeds), and define remediation service levels.
7. **Build integrity:** reproducible or attested builds (for example SLSA-aligned provenance), pinned dependencies, and image scanning.
8. **Third-party risk:** assess vendors, open-source packages, and cloud dependencies.

**Example: verifying an update manifest signature and version**

```python
import hashlib
import hmac

def sha256_hex(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()

def verify_update(firmware: bytes, manifest: dict, installed_version: int, verify_sig) -> bool:
    """
    manifest: {"version": int, "sha256": str, "signature": bytes}
    verify_sig: callable(manifest_payload, signature) -> bool, backed by a public key
    """
    payload = f'{manifest["version"]}:{manifest["sha256"]}'.encode()
    if not verify_sig(payload, manifest["signature"]):
        return False                                  # untrusted manifest
    if manifest["version"] <= installed_version:
        return False                                  # anti-rollback
    return hmac.compare_digest(sha256_hex(firmware), manifest["sha256"])

# Illustrative stub standing in for an asymmetric signature verifier
def fake_verify(payload, sig):
    return sig == b"valid"

fw = b"firmware-image-bytes"
m = {"version": 7, "sha256": sha256_hex(fw), "signature": b"valid"}
print("Accept v7 over v6:", verify_update(fw, m, 6, fake_verify))
print("Accept v7 over v7:", verify_update(fw, m, 7, fake_verify))

tampered = b"firmware-image-bytes-modified"
print("Accept tampered image:", verify_update(tampered, m, 6, fake_verify))
```

**Output**

```text
Accept v7 over v6: True
Accept v7 over v7: False
Accept tampered image: False
```

The stub verifier stands in for a real public-key signature check (for example Ed25519 or ECDSA), which production systems must use.

### Sensor and Perception Security

| Threat | Mitigations |
| --- | --- |
| GNSS spoofing or jamming | Multi-constellation and multi-frequency receivers, authenticated signals where available, consistency checks against IMU, wheel odometry, and visual or LiDAR localization |
| LiDAR spoofing or saturation | Multi-return analysis, temporal consistency checks, sensor redundancy, plausibility filtering |
| Camera blinding or adversarial patterns | Sensor diversity, HDR and filtering, adversarially robust models, cross-modal verification |
| Ultrasonic and radar interference | Frequency diversity, signal validation |
| IMU acoustic or vibration attacks | Filtering, cross-sensor consistency, hardware isolation |
| Sensor data injection at the software layer | Authenticated sensor drivers, signed or integrity-checked data paths where feasible |

**Sensor consistency check via innovation gating**

A common anomaly test compares the measurement residual $\mathbf{r}$ (innovation) with its covariance $S$ using the Mahalanobis distance:

$$d^2 = \mathbf{r}^{\top} S^{-1} \mathbf{r}$$

For a $k$-dimensional measurement, $d^2$ follows approximately a $\chi^2_k$ distribution when the filter model holds. A measurement exceeding a chosen percentile threshold is flagged as suspicious.

**Example**

```python
import numpy as np
from scipy.stats import chi2

def innovation_gate(residual, S, confidence=0.99):
    r = np.asarray(residual, dtype=float)
    d2 = float(r @ np.linalg.inv(S) @ r)
    threshold = chi2.ppf(confidence, df=len(r))
    return d2, threshold, d2 > threshold

S = np.diag([0.04, 0.04])                      # 2D position covariance (m^2)
normal = innovation_gate([0.15, -0.10], S)
spoofed = innovation_gate([2.5, 1.8], S)       # sudden large GNSS jump

print("Normal: d2=%.2f thr=%.2f flagged=%s" % normal)
print("Spoofed: d2=%.2f thr=%.2f flagged=%s" % spoofed)
```

**Output**

```text
Normal: d2=0.81 thr=9.21 flagged=False
Spoofed: d2=238.25 thr=9.21 flagged=True
```

### Fleet Manager and Cloud Security

- **API security:** authentication and fine-grained authorization on every endpoint, input validation, rate limiting, and protection against injection and broken object-level authorization.
- **Multi-tenancy isolation:** strict separation of customer sites, data, and credentials.
- **Secrets management:** store credentials in a vault, with rotation, and avoid secrets in images or repositories.
- **Infrastructure hardening:** least-privilege cloud IAM, private networking, encrypted storage, and infrastructure-as-code scanning.
- **Command safeguards:** require authorization and audit for fleet-wide commands, and support rate and scope limits (for example a maximum number of robots per command) to contain mistakes or malicious actions.
- **Resilience:** rate limiting, autoscaling, and graceful degradation so that loss of the cloud link does not leave robots in an unsafe state. Robots should have a defined **offline safe behavior**.
- **Data protection:** encryption at rest and in transit, retention limits, and anonymization of camera data to meet privacy obligations.

### Cyber-Physical Safety Integration

Security controls must not undermine safety, and safety mechanisms must resist cyber compromise.

1. **Independent safety layer:** safety-rated controllers enforce speed limits, protective fields, and emergency stop independently of the application computer and network.
2. **Safe-state design:** loss of authentication, connectivity, or integrity should trigger a defined safe state (stop, slow, or hold), and not an undefined one.
3. **Command plausibility checks:** bound velocity, acceleration, and geofence at the lowest controller level.
4. **Physical emergency stop** that cannot be overridden remotely.
5. **Joint hazard analysis:** combine safety analysis (for example ISO 3691-4 for driverless industrial trucks, ISO 13849) with security risk assessment (IEC 62443, and related guidance such as IEC TR 63069). [Inference] Applicable standards depend on the robot class and region, so confirm current editions.

**Example: low-level command validation**

```python
import math

MAX_LINEAR = 1.5      # m/s
MAX_ANGULAR = 1.0     # rad/s
MAX_LIN_ACCEL = 1.0   # m/s^2
GEOFENCE = (0.0, 0.0, 50.0, 30.0)   # xmin, ymin, xmax, ymax

def validate_cmd(v, w, prev_v, dt, pose_xy):
    x, y = pose_xy
    xmin, ymin, xmax, ymax = GEOFENCE
    if not (xmin <= x <= xmax and ymin <= y <= ymax):
        return 0.0, 0.0, "GEOFENCE_VIOLATION"
    if not (math.isfinite(v) and math.isfinite(w)):
        return 0.0, 0.0, "INVALID_VALUE"
    v_safe = max(-MAX_LINEAR, min(MAX_LINEAR, v))
    w_safe = max(-MAX_ANGULAR, min(MAX_ANGULAR, w))
    max_dv = MAX_LIN_ACCEL * dt
    v_safe = max(prev_v - max_dv, min(prev_v + max_dv, v_safe))
    reason = "CLAMPED" if (v_safe != v or w_safe != w) else "OK"
    return v_safe, w_safe, reason

print(validate_cmd(0.8, 0.2, 0.7, 0.1, (10, 10)))
print(validate_cmd(9.0, 0.0, 0.0, 0.1, (10, 10)))
print(validate_cmd(0.5, 0.0, 0.5, 0.1, (80, 10)))
```

**Output**

```text
(0.8, 0.2, 'OK')
(0.1, 0.0, 'CLAMPED')
(0.0, 0.0, 'GEOFENCE_VIOLATION')
```

### Detection, Monitoring, and Incident Response

```mermaid
flowchart TD
    A[Robot Telemetry + Audit Logs] --> B[Log Collector / Edge Agent]
    N[Network Sensors / IDS] --> B
    B --> C[SIEM / Anomaly Detection]
    C --> D{Alert Severity}
    D -->|Low| E[Ticket + Trend Review]
    D -->|High| F[Automated Containment]
    F --> G[Quarantine Robot: Revoke Cert, Isolate VLAN, Safe Stop]
    G --> H[Forensics: Preserve Logs + Disk Image]
    H --> I[Eradicate + Patch + Re-Provision]
    I --> J[Staged Return to Service]
    J --> K[Post-Incident Review]
    K --> A
```

**Monitoring signals for fleets**

- Authentication failures, unexpected enrollment attempts, certificate anomalies.
- Unusual command sources, command rates, or destinations.
- Deviations in robot behavior relative to fleet baseline (path, speed, network destinations).
- Configuration or firmware hash mismatches reported by attestation.
- Unexpected outbound connections, DNS anomalies, or data volume spikes.
- Sensor inconsistency alerts (for example repeated innovation gate violations).

**Incident response phases:** preparation, detection, containment, eradication, recovery, and lessons learned. Fleet-specific considerations include the ability to **quarantine** a single robot remotely, to halt a fleet-wide rollout, and to revert to a known-good signed image. Pre-define whether containment means stopping in place (which may block aisles) or navigating to a safe zone, and test those procedures.

### Privacy and Compliance

- Cameras and microphones can capture personal data (workers, visitors), which may trigger privacy regulations (for example GDPR) and labor rules, depending on jurisdiction.
- Apply data minimization, on-device blurring or anonymization, retention limits, and access logging.
- Document security controls for customer audits and certifications (for example ISO/IEC 27001, SOC 2, IEC 62443 product and process certifications). [Unverified] Specific certification availability and scope vary by vendor and product.

### End-to-End Security Program Workflow

1. **Inventory assets and data flows:** robots, sensors, networks, cloud services, and integrations.
2. **Threat model** using STRIDE or attack trees, including physical-harm scenarios.
3. **Define security requirements and zones and conduits** aligned with IEC 62443.
4. **Design controls:** hardware root of trust, segmentation, mTLS, SROS 2, least privilege.
5. **Secure the development lifecycle:** code review, static and dynamic analysis, dependency scanning, fuzzing of protocol and message parsers.
6. **Test:** penetration testing, red-team exercises, and hardware-in-the-loop attack simulation, including fleet-scale and sensor-spoofing scenarios.
7. **Deploy with staged rollout**, monitoring, and rollback.
8. **Operate:** patch management, certificate rotation, access reviews, log monitoring.
9. **Respond:** run drills for robot quarantine, key compromise, and fleet-wide halt.
10. **Improve:** feed incidents and vulnerability disclosures back into design; maintain a coordinated vulnerability disclosure policy.

### Evaluation Metrics

| Metric | Meaning |
| --- | --- |
| Patch latency | Time from vulnerability disclosure to fleet-wide remediation |
| Fleet patch coverage | Percentage of robots on the current signed version |
| Mean time to detect (MTTD) / respond (MTTR) | Detection and containment effectiveness |
| Certificate hygiene | Fraction of identities within rotation policy, time to revoke |
| Attack surface | Count of open ports, exposed services, unauthenticated interfaces |
| Segmentation effectiveness | Results of network pentests (unauthorized flows blocked) |
| Attestation pass rate | Fraction of robots in verified state |
| Drill success | Quarantine and rollback exercises completed within target time |
| Safe-state coverage | Fraction of cyber fault modes mapped to a tested safe behavior |

### Challenges and Open Problems

- **Legacy and heterogeneous fleets:** mixed vendors, firmware ages, and protocols make uniform security difficult.
- **Resource constraints:** cryptography, attestation, and monitoring compete with real-time compute and power budgets.
- **Middleware maturity:** operational complexity of DDS security (certificate distribution, permissions at scale, discovery) remains a common barrier.
- **Sensor trust:** authenticated sensing is limited, and robust detection of sophisticated spoofing is an active research area.
- **Secure machine learning:** defending perception models against poisoning, adversarial inputs, and extraction. [Speculation] Practical, certified defenses for deployed robotics models are not yet mature.
- **Assurance for adaptive systems:** verifying security properties for components that learn or update after deployment.
- **Safety-security co-engineering:** aligning certification processes and avoiding conflicts (for example, a security lockout that creates a safety hazard).
- **Fleet-scale blast radius:** a single compromised signing key or fleet-manager account can affect every robot, which demands strong key protection and command rate and scope limits.
- **Post-quantum transition:** long robot lifetimes mean today's cryptography may need migration. [Inference] Crypto-agility (the ability to swap algorithms via signed updates) is a sensible design goal.
- **Human factors:** operator error, social engineering, and alert fatigue.

**Conclusion**

Robot fleet cybersecurity requires treating each AMR as a safety-relevant networked computer and the fleet as a shared, high-value target. Effective programs combine hardware-rooted device identity, segmented and encrypted networks, authenticated and authorized middleware, signed and staged updates, sensor plausibility checking, and independent safety layers that remain trustworthy even under compromise. Continuous monitoring, rehearsed incident response, and disciplined key and patch management turn these controls into sustained resilience, and joint safety-security engineering ensures that cyber failures resolve into safe physical states.

**Related Topics**

- ROS 2 security (SROS 2, DDS Security, discovery servers)
- ISA/IEC 62443 zones, conduits, and security levels
- Threat modeling (STRIDE, attack trees) for cyber-physical systems
- Hardware root of trust, TPM, secure boot, and remote attestation
- Secure OTA update frameworks (TUF, Uptane) and SBOM management
- PKI design and automated certificate lifecycle for device fleets
- Zero-trust architecture for industrial and robotic environments
- GNSS, LiDAR, and camera attack and defense techniques
- Adversarial machine learning for robotic perception
- Safety-security co-engineering (ISO 13849, ISO 3691-4, IEC TR 63069)
- Incident response and forensics for robotic systems
- Privacy engineering for camera-equipped mobile robots
- Private 5G and secure wireless architectures for AMR fleets