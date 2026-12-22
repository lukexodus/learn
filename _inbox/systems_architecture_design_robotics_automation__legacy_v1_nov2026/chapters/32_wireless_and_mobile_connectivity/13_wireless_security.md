## Wireless Security


Wireless links extend the attack surface of robots, drones, AMR/AGV fleets, and automation cells beyond the physical perimeter of a facility. Anyone within radio range can listen, inject frames, jam the channel, or impersonate an access point. This reference covers the threat landscape, protocol-level protections (Wi-Fi, cellular, Bluetooth, IEEE 802.15.4, LoRaWAN), identity and key management, network architecture, robot middleware security, monitoring, and validation for wireless-connected robotic systems.

The governing principle is that **the radio link is untrusted by default**. Confidentiality, integrity, authentication, and authorization are enforced at multiple layers, so that compromise of one layer (for example, a leaked Wi-Fi passphrase) does not grant control of a robot.

---

### Scope and Terminology

| Term | Meaning |
| --- | --- |
| **CIA triad** | Confidentiality, Integrity, Availability, the three core security properties |
| **AAA** | Authentication, Authorization, Accounting |
| **PSK / SAE** | Pre-Shared Key / Simultaneous Authentication of Equals (WPA3-Personal handshake) |
| **802.1X / EAP** | Port-based access control / Extensible Authentication Protocol, used for WPA-Enterprise |
| **RADIUS** | Network protocol for AAA, the back end of 802.1X |
| **PMF (802.11w)** | Protected Management Frames, which authenticate and protect certain management frames |
| **PKI / CA** | Public Key Infrastructure / Certificate Authority |
| **mTLS** | Mutual TLS, in which both client and server present certificates |
| **TPM / secure element** | Hardware that stores keys and performs cryptographic operations without exposing private keys |
| **Evil twin / rogue AP** | Attacker-controlled access point imitating a legitimate one, or an unauthorized AP on the network |
| **Deauthentication attack** | Forged management frames that disconnect clients |
| **Replay attack** | Recording valid messages and resending them later |
| **Zero trust** | Architecture in which no network location is implicitly trusted; every request is authenticated and authorized |
| **SUPI / SUCI** | 5G Subscription Permanent Identifier / Subscription Concealed Identifier |
| **SBOM** | Software Bill of Materials |

---

### Threat Model

#### Assets and Adversaries

| Asset | Why it matters |
| --- | --- |
| Control commands (velocity, tool actions, mode changes) | Direct physical consequences |
| Safety signals (wireless E-stop, heartbeats) | Loss or spoofing affects human safety |
| Sensor streams (camera, lidar, maps) | Privacy, intellectual property, facility layout |
| Credentials and keys | Gateway to everything else |
| Firmware and software update channel | Persistent compromise |
| Fleet manager and cloud services | Single point controlling many robots |
| Radio spectrum (availability) | All of the above depend on it |

| Adversary | Capability | Example goal |
| --- | --- | --- |
| Passive eavesdropper | Receives traffic in range | Steal maps, video, process data |
| Opportunistic attacker | Commodity tools, leaked passphrase | Join the network, scan for services |
| Active attacker in range | Injection, deauth, rogue AP, jamming | Hijack or halt robots |
| Insider or contractor | Legitimate credentials, physical access | Data theft, sabotage |
| Remote attacker via cloud or VPN | Internet-facing services | Fleet-wide takeover |
| Supply-chain attacker | Compromised firmware or components | Persistent backdoor |

#### Attack Catalogue

| Attack | Layer | Description | Primary defenses |
| --- | --- | --- | --- |
| Eavesdropping | PHY/MAC | Capture frames over the air | Strong link encryption (AES-CCMP/GCMP), end-to-end TLS |
| Passphrase cracking (offline) | MAC | Capture a WPA2-PSK handshake and brute-force it offline | WPA3-SAE, long random passphrases, or 802.1X |
| Deauthentication / disassociation | MAC | Forged management frames force reconnects | 802.11w PMF (required in WPA3) |
| Evil twin / rogue AP | MAC/Network | Fake AP lures clients | Server certificate validation (EAP-TLS), WIDS/WIPS, rogue AP detection |
| KRACK-class key reinstallation | MAC | Replay of handshake messages to reset keys (disclosed 2017 against WPA2) | Patched clients and APs |
| FragAttacks-class flaws | MAC | Frame aggregation and fragmentation design/implementation flaws (disclosed 2021) | Firmware updates, vendor patches |
| ARP/DNS spoofing, MITM | Network | Redirect traffic through attacker | VLAN isolation, dynamic ARP inspection, TLS with certificate validation |
| Replay | App | Resend captured commands | Sequence numbers, nonces, timestamps, authenticated encryption |
| Command injection | App | Forge control messages | Message authentication, authorization checks |
| Jamming | PHY | Raise noise floor or transmit interference | Frequency diversity, link redundancy, detection and fail-safe |
| Wireless DoS (flooding, association floods) | MAC/Network | Exhaust AP or controller | Rate limiting, client limits, PMF |
| Rogue device on network | Network | Unauthorized client plugs in | 802.1X, MAC is not an identity, NAC |
| Lateral movement | Network | Pivot from one compromised robot | Segmentation, per-robot credentials, least privilege |
| Bluetooth pairing attacks | PHY/MAC | Weak pairing, impersonation | LE Secure Connections, out-of-band pairing |
| Firmware tampering | Software | Malicious update | Signed images, secure boot, rollback protection |
| Physical extraction of keys | Hardware | Reading flash, UART/JTAG | Secure element/TPM, disabled debug ports, encrypted storage |

Behavior of specific vulnerabilities depends on the implementation and patch level, so confirm vendor advisories for the exact hardware in use.

---

### Layered Defense Model

```mermaid
flowchart TD
    A["Layer 1: Radio and Link<br/>WPA3 or 802.1X, PMF, rogue AP detection"] --> B["Layer 2: Network<br/>VLANs, firewall, NAC, VPN or private APN"]
    B --> C["Layer 3: Transport<br/>TLS 1.3 or DTLS, mTLS, certificate validation"]
    C --> D["Layer 4: Application and Middleware<br/>Message auth, authorization, SROS2 or broker ACLs"]
    D --> E["Layer 5: Device<br/>Secure boot, TPM, signed updates, hardened OS"]
    E --> F["Layer 6: Operations<br/>Logging, anomaly detection, incident response, patching"]
```

Each layer assumes the one below it may be compromised. An attacker who learns the Wi-Fi passphrase still faces network segmentation, mutual TLS, and per-topic authorization.

---

### Wi-Fi Security

#### Protocol Generations

| Protocol | Cipher / handshake | Status |
| --- | --- | --- |
| WEP | RC4, static key | Broken. Never use. |
| WPA (TKIP) | RC4-based TKIP | Deprecated. Never use. |
| WPA2-Personal (PSK) | AES-CCMP, 4-way handshake with PSK | Acceptable only with a long random passphrase; vulnerable to offline guessing of captured handshakes |
| WPA2-Enterprise (802.1X) | AES-CCMP, per-user keys via EAP | Strong when EAP-TLS with certificate validation is used |
| WPA3-Personal | AES-CCMP (or GCMP-256 in some modes), SAE handshake | Resists offline dictionary attacks; PMF mandatory; forward secrecy for session keys |
| WPA3-Enterprise | 802.1X, optional 192-bit security suite (GCMP-256, ECDH/ECDSA P-384, SHA-384) | Preferred for high-assurance deployments |
| OWE (Enhanced Open) | Opportunistic encryption, no authentication | Encrypts open networks but does not authenticate the AP; not suitable for robot fleets |

WPA3 transition mode accepts both WPA2 and WPA3 clients, which allows downgrade to the weaker protocol for clients that support both. Where all clients support WPA3, disable transition mode.

#### Choosing an Authentication Model for Fleets

| Model | Strength | Operational cost | Typical use |
| --- | --- | --- | --- |
| Shared passphrase (PSK/SAE) | Low to medium: one secret shared by all robots | Very low | Lab, prototype |
| PSK per device (e.g., PPSK, vendor-specific) | Medium: revocation per device | Medium; vendor feature | Small fleets |
| 802.1X with EAP-TLS (client certificates) | High: per-device identity, mutual authentication | Requires PKI and RADIUS | Production fleets |
| 802.1X with PEAP/MSCHAPv2 | Medium: password-based, depends on client validating the server cert | Moderate | Avoid for robots; credential theft risk |

For robot fleets, **EAP-TLS is the recommended method** because each robot has a unique certificate (ideally with a non-exportable private key in a TPM or secure element), authentication is mutual, and revocation is per device. Clients must be configured to validate the RADIUS server certificate against a pinned CA and an expected server name. Without that check, an evil twin can harvest credentials.

#### EAP-TLS Authentication Flow

```mermaid
sequenceDiagram
    participant R as Robot (Supplicant)
    participant AP as Access Point (Authenticator)
    participant RS as RADIUS Server
    R->>AP: Association request
    AP->>R: EAP-Request/Identity
    R->>AP: EAP-Response/Identity
    AP->>RS: Access-Request (EAP)
    RS->>R: TLS ServerHello and server certificate (via AP)
    R->>R: Validate server cert against pinned CA and name
    R->>RS: Client certificate and key proof (via AP)
    RS->>RS: Validate client cert, check revocation, apply policy
    RS->>AP: Access-Accept with keying material and VLAN attributes
    AP->>R: 4-way handshake using derived key
    R->>AP: Encrypted data traffic begins
```

The RADIUS server can return per-device attributes (for example a VLAN ID or dynamic ACL), which allows automatic placement of each robot into the correct network segment.

#### Roaming and Security Interaction

Full 802.1X authentication on every roam adds delay. Fast BSS Transition (802.11r) and key caching shorten reauthentication, but they distribute key material across APs, so the controller and AP infrastructure become more sensitive assets. The robot-facing trade-off between roam latency and security configuration is covered by testing on the target hardware, and the security posture should be unchanged (still WPA3 or WPA2-Enterprise with PMF) while fast roaming is enabled.

#### Hardening Checklist for Wi-Fi

- Use WPA3-Enterprise (or WPA2-Enterprise with PMF required) with EAP-TLS; disable WEP, TKIP, and WPA/WPA2 mixed modes where possible.
- Require PMF (802.11w) on the robot SSID.
- Use a dedicated SSID (and VLAN) per trust zone, but avoid broadcasting too many SSIDs because each adds management-frame overhead and consumes airtime.
- Disable WPS.
- Set a strong passphrase (random, 20 or more characters) if PSK is unavoidable, and rotate it on a defined schedule and after personnel changes.
- Enable client isolation where robots have no need to talk directly to each other.
- Restrict administrative access to APs and controllers (management VLAN, MFA, no default credentials, disable unused services).
- Keep AP and client firmware patched.
- Enable rogue AP detection and wireless intrusion detection/prevention (WIDS/WIPS).
- Do not rely on SSID hiding or MAC address filtering as security controls, because both are trivially bypassed.

---

### Cellular Security (LTE and 5G)

#### Built-in Mechanisms

| Mechanism | Purpose |
| --- | --- |
| SIM/USIM/eSIM credentials | Root of trust for subscriber authentication |
| Mutual authentication (EPS-AKA in LTE; 5G-AKA and EAP-AKA' in 5G) | Both device and network prove identity |
| Key hierarchy and per-session keys | Separate keys for signaling and user plane |
| NAS and AS integrity and ciphering | Protect signaling and radio traffic |
| User-plane integrity protection (5G, optional) | Protects user data against modification; support and enablement depend on device and network |
| SUCI (5G) | Subscriber identity is concealed with the home network public key, mitigating IMSI-catcher tracking |
| Network slicing isolation (5G) | Logical separation of traffic classes |
| 3GPP security features for private networks (e.g., SNPN, with 5G NPN specifications) | Dedicated enterprise cellular networks |

Mechanisms for downgrade, fake base stations, and signaling-interface abuse differ by generation and by operator configuration. Public networks may also fall back to older generations in poor coverage, which weakens protections.

#### Private 5G for Robotics

Private 5G gives the operator control of the SIM provisioning, core network, and policy. Security-relevant design points:

- Provision unique credentials per robot (physical SIM, eSIM, or a secure profile), and protect them from extraction.
- Use a local user-plane function so robot traffic stays on-premises where possible.
- Restrict access with a private APN/DNN and per-slice policy; do not bridge the cellular network directly into the corporate LAN without a firewall.
- Secure the management plane and the SIM provisioning infrastructure as high-value targets.
- Use end-to-end TLS or VPN on top of the cellular link when data crosses networks that are not fully under your control.

---

### Short-Range and Low-Power Wireless

| Technology | Security features | Key concerns |
| --- | --- | --- |
| **Bluetooth Classic / BLE** | Pairing, encryption (AES-CCM); LE Secure Connections uses ECDH | "Just Works" pairing has no MITM protection; use numeric comparison or out-of-band pairing; keep stacks patched; limit discoverability |
| **IEEE 802.15.4 (Zigbee, Thread, 6LoWPAN)** | AES-128-CCM link-layer security | Key distribution (network keys, install codes), replay counters, default keys in legacy devices |
| **LoRaWAN** | AES-128 session keys (NwkSKey, AppSKey); join procedure with root keys (AppKey; NwkKey in v1.1) | Frame counters for replay protection, protect root keys, prefer OTAA over ABP |
| **Proprietary 2.4 GHz links (RC links, wireless E-stops)** | Varies widely | Verify whether it provides authentication and replay protection; some legacy links offer none |
| **RFID/NFC** | Varies | Cloning of low-security tags; use cryptographic authentication (e.g., mutual auth) rather than UID-based identity |

In every case, link-layer encryption protects only the hop. Sensitive commands should additionally carry application-layer authentication, so an intermediate gateway cannot forge them.

---

### Identity, Keys, and Certificates

#### Principles

- **Every robot has a unique identity** (certificate and private key). Shared credentials across a fleet turn one compromised device into a fleet-wide compromise.
- **Private keys live in hardware** when possible (TPM 2.0, secure element, or an HSM-backed device key), set as non-exportable.
- **Certificates are short-lived or revocable.** Use certificate lifetimes consistent with the ability to automate renewal (for example, with EST or SCEP-style enrollment, or ACME-like internal tooling), and support revocation via CRL or OCSP.
- **Separate roles** for robot, operator, and service identities, each with least-privilege authorization.
- **Provision securely** at manufacture or commissioning: generate keys on-device, send only the certificate signing request, and use an authenticated enrollment channel.

#### Provisioning and Rotation Flow

```mermaid
sequenceDiagram
    participant R as Robot (with TPM)
    participant EP as Enrollment Service
    participant CA as Internal CA
    participant FM as Fleet Manager
    R->>R: Generate key pair inside TPM (non-exportable)
    R->>EP: CSR plus device attestation (over bootstrap trust channel)
    EP->>EP: Verify attestation and device allow-list entry
    EP->>CA: Request certificate for device ID
    CA->>EP: Signed device certificate
    EP->>R: Certificate and trust chain
    R->>FM: mTLS connection using device certificate
    FM->>FM: Authorize device ID against fleet roles
    Note over R,CA: Renew before expiry; revoke on decommission or compromise
```

#### Example: Generating a Device Key and CSR with OpenSSL

```bash
# 1. Create a private key (on a real robot, generate it inside a TPM or secure element instead)
openssl ecparam -name prime256v1 -genkey -noout -out robot-07.key
chmod 600 robot-07.key

# 2. Create a certificate signing request with the device identity in the subject and SAN
openssl req -new -key robot-07.key -out robot-07.csr \
  -subj "/O=ExampleCorp/OU=Robots/CN=amr-07" \
  -addext "subjectAltName=DNS:amr-07.robots.example.internal"

# 3. Inspect the CSR
openssl req -in robot-07.csr -noout -text
```

The CA (private, internal) then signs the CSR. This example shows only the mechanics; production systems should automate issuance, enforce short lifetimes, and keep the CA key offline or in an HSM.

---

### Transport and Application-Layer Security

#### Protocols

| Protocol | Use | Notes |
| --- | --- | --- |
| TLS 1.3 | TCP-based services (MQTT over TLS, HTTPS, gRPC) | Preferred over 1.2; forward secrecy by default |
| DTLS 1.2/1.3 | UDP-based services (CoAP, some real-time streams) | Handles datagram loss and reordering |
| QUIC (with TLS 1.3) | Low-latency multiplexed streams | Built-in encryption and connection migration |
| SSH | Administrative access | Key-based auth, no passwords |
| WireGuard / IPsec | Site-to-site or device-to-gateway VPN | Useful when applications cannot use TLS directly |
| SRTP / WebRTC (DTLS-SRTP) | Teleoperation video and audio | Encryption is mandatory in WebRTC |

**mTLS** is recommended for robot-to-service links: the server authenticates the robot (certificate) and the robot authenticates the server, so a rogue endpoint cannot receive commands or telemetry. Clients should pin or restrict trusted CAs, verify hostnames, and reject downgrades below TLS 1.2 (preferably 1.3).

#### Authenticated Commands and Replay Protection

Transport encryption protects a connection, but commands also need protection against replay within and across sessions. Authenticated encryption with associated data (AEAD, such as AES-GCM or ChaCha20-Poly1305) provides confidentiality and integrity. Replay defense comes from including a monotonic counter or timestamp-plus-nonce in each message and rejecting anything outside the acceptance window.

Replay-window logic for a receiver:

```python
class ReplayGuard:
    """Sliding-window replay protection for sequence-numbered messages."""
    def __init__(self, window: int = 64):
        self.window = window
        self.highest = -1
        self.bitmap = 0          # bit i set => (highest - i) already seen

    def accept(self, seq: int) -> bool:
        if seq > self.highest:                       # new highest: slide window
            shift = seq - self.highest
            self.bitmap = ((self.bitmap << shift) | 1) & ((1 << self.window) - 1)
            self.highest = seq
            return True
        offset = self.highest - seq
        if offset >= self.window:                    # too old
            return False
        if (self.bitmap >> offset) & 1:              # duplicate
            return False
        self.bitmap |= (1 << offset)
        return True
```

Call `accept()` only **after** the message authentication tag has verified, otherwise an attacker can advance the window with forged packets. Persist or re-negotiate counters across reboots to avoid accepting old messages after a restart.

#### Example: Message Authentication with HMAC and Expiry

```python
import hmac, hashlib, json, time

def sign_command(key: bytes, robot_id: str, seq: int, payload: dict, ttl_s: float = 0.5) -> dict:
    body = {"robot": robot_id, "seq": seq,
            "expires": time.time() + ttl_s, "payload": payload}
    raw = json.dumps(body, sort_keys=True, separators=(",", ":")).encode()
    tag = hmac.new(key, raw, hashlib.sha256).hexdigest()
    return {"body": body, "tag": tag}

def verify_command(key: bytes, msg: dict, guard: "ReplayGuard") -> bool:
    raw = json.dumps(msg["body"], sort_keys=True, separators=(",", ":")).encode()
    expected = hmac.new(key, raw, hashlib.sha256).hexdigest()
    if not hmac.compare_digest(expected, msg["tag"]):   # constant-time compare
        return False
    if time.time() > msg["body"]["expires"]:            # needs reasonably synced clocks
        return False
    return guard.accept(msg["body"]["seq"])             # replay check after auth
```

A shared symmetric key means any holder can forge commands for every other holder. For multi-party systems, prefer asymmetric signatures (for example Ed25519) or per-pair keys. Expiry based on wall-clock time requires synchronized clocks; where that is not guaranteed, rely on sequence numbers and a session-bound challenge instead.

---

### Network Architecture

#### Segmentation and Zero Trust

```mermaid
flowchart LR
    subgraph RobotZone["Robot VLAN (wireless)"]
        R1["Robot A"]
        R2["Robot B"]
    end
    subgraph Ctrl["Control Zone"]
        FM["Fleet Manager"]
        BR["MQTT Broker with ACLs"]
    end
    subgraph Ops["Operations Zone"]
        TS["Teleop Station"]
        MON["Monitoring and SIEM"]
    end
    subgraph Corp["Corporate and Cloud"]
        CL["Cloud Services"]
        IT["Corporate LAN"]
    end
    R1 --> FW1{{"Firewall: allow list"}}
    R2 --> FW1
    FW1 --> BR
    FW1 --> FM
    FW1 --> TS
    FM --> FW2{{"Firewall"}}
    FW2 --> CL
    FW2 -.->|"blocked by default"| IT
    BR --> MON
    FM --> MON
```

Design rules:

- **Robots sit in their own VLAN/subnet** with a default-deny firewall. Allow only the specific services each robot needs (broker, fleet manager, time server, update server, DNS).
- **Client isolation:** robots rarely need direct peer-to-peer traffic. Where fleet coordination needs peer communication, allow the specific ports only.
- **No direct path** from the robot network to the corporate LAN or to safety/PLC networks, except through controlled gateways.
- **Separate management plane:** AP/controller management, RADIUS, and PKI are on a restricted management network.
- **Outbound-only connections** from robots to cloud services reduce inbound exposure, and a cloud-side broker or relay provides rendezvous.
- **Network Access Control (NAC):** use 802.1X identity (not MAC addresses) to decide VLAN placement and posture.
- **Egress filtering and DNS controls:** a compromised robot should not reach arbitrary Internet hosts.
- **Industrial protocol caution:** many industrial protocols (for example Modbus/TCP and several fieldbus-over-Ethernet variants) have no built-in authentication. Do not expose them over wireless without a gateway or secure tunnel. OPC UA offers built-in security modes (signing and encryption) that should be enabled.

#### Example: nftables Rules for a Robot Gateway

```bash
# /etc/nftables.conf (illustrative: default-deny forwarding from the robot subnet)
table inet robotfw {
  set allowed_services {
    type ipv4_addr . inet_proto . inet_service
    elements = {
      10.20.0.10 . tcp . 8883,    # MQTT over TLS broker
      10.20.0.11 . tcp . 443,     # Fleet manager API (HTTPS/mTLS)
      10.20.0.12 . udp . 123      # Time server
    }
  }

  chain forward {
    type filter hook forward priority 0; policy drop;
    ct state established,related accept
    iifname "robots0" ip daddr . meta l4proto . th dport @allowed_services accept
    iifname "robots0" log prefix "robot-denied: " limit rate 5/second drop
  }
}
```

Adapt the addresses and ports to your environment. Rule syntax and set features depend on the nftables version.

---

### Robot Middleware Security

#### ROS 2 and DDS (SROS 2)

ROS 2 uses DDS, which defines the DDS-Security specification covering authentication, access control, and cryptography. **SROS 2** provides tooling to generate and manage the keystore, identities, and permissions.

| DDS-Security plugin | Function |
| --- | --- |
| Authentication | Participants prove identity using X.509 certificates issued by a CA |
| Access control | Signed permissions files state which topics, services, and actions a participant may publish or subscribe to |
| Cryptography | Encrypts and/or signs payloads and discovery; supports AES-GCM |

```bash
# Illustrative SROS 2 workflow (ROS 2 CLI; verb names can differ between distributions)
ros2 security create_keystore ~/sros2_keystore
ros2 security create_enclave ~/sros2_keystore /robot/navigation
ros2 security create_enclave ~/sros2_keystore /operator/teleop

# Enable security at runtime
export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce      # refuse to start if security is not set up properly
ros2 run demo_nodes_cpp talker --ros-args --enclave /robot/navigation
```

`ROS_SECURITY_STRATEGY=Enforce` makes participants fail instead of falling back to unsecured operation. The `Permissive` default can silently run unsecured, so verify the strategy in production. Policy design uses per-enclave permissions (for example the navigation enclave may publish `/cmd_vel`, but the camera enclave may not).

Wireless considerations:

- DDS discovery uses multicast by default, which behaves poorly on Wi-Fi and exposes participant metadata. Using unicast discovery (for example a discovery server) reduces both overhead and exposure.
- Security adds computation and message overhead. Measure latency and CPU on the target hardware, especially for high-rate sensor topics.
- Encrypted DDS does not replace network segmentation. Keep DDS ports off untrusted networks.
- Bridges (for example Zenoh-based, WebSocket, or rosbridge) have their own authentication models and must be secured separately. A rosbridge WebSocket server exposed without TLS and authentication allows anyone with network access to publish control commands.

#### MQTT

- Use TLS (port 8883) with mTLS client certificates, and map the certificate identity to the client ID.
- Define **topic-level ACLs**: a robot may publish only to `fleet/<its-id>/state` and subscribe only to `fleet/<its-id>/orders`. Wildcard subscriptions by clients should be denied.
- Disable anonymous access and default accounts on the broker.
- Be careful with **retained messages** and **Last Will** messages: an attacker with publish rights could use them to plant misleading state.
- Rate-limit connections and message sizes to resist flooding.

#### Other Interfaces

- **HTTP/gRPC APIs:** mTLS or token-based auth (short-lived OAuth 2.0 / OIDC tokens), authorization on every call, input validation.
- **Web dashboards and teleoperation UIs:** enforce operator authentication (with MFA), role-based access, session timeouts, and audit logging. Treat the UI as a privileged path to physical actuation.
- **WebRTC teleoperation:** use authenticated signaling (the signaling server should authenticate both parties), keep TURN credentials short-lived, and prefer relays under your control.
- **VDA 5050-style fleet interfaces over MQTT:** apply the same TLS and ACL controls to the connection, order, and state topics.

---

### Device and Software Security

| Control | Purpose | Practical notes |
| --- | --- | --- |
| Secure boot and measured boot | Only signed, trusted firmware runs | Chain from ROM bootloader through OS; anchor in hardware |
| Signed updates with rollback protection | Prevents installation of malicious or older vulnerable images | Use an update framework with metadata signing (for example TUF-style designs, Uptane for vehicles, or vendor OTA tools) |
| Disk encryption | Protects keys, maps, and logs if the robot is stolen | Bind keys to the TPM |
| Debug port control | UART, JTAG, and USB can bypass software protections | Disable or lock in production |
| Least privilege and sandboxing | Limits impact of a compromised process | Separate users per service, containers, mandatory access control (SELinux/AppArmor), seccomp |
| Minimal attack surface | Fewer exposed services | Remove unused daemons, close unused ports, no default passwords |
| SBOM and vulnerability management | Track third-party components | Continuous scanning and patch cadence |
| Secret management | Avoid keys in images and repos | Use a secrets manager or TPM-sealed secrets; rotate on schedule |
| Watchdog and attestation | Detect tampering and unhealthy state | Remote attestation of boot state where supported |

Physical access is part of the threat model. Robots operate in public or semi-public areas and can be stolen, opened, or connected to with a debug cable. Assume device-level secrets can be targeted.

---

### Availability: Jamming and Denial of Service

Confidentiality and integrity controls do nothing against a jammer. Radio jamming and deauthentication floods target availability.

**Detection signals:** sudden rise in noise floor or retry rate with normal signal strength, loss of many clients simultaneously, spike in management frames, and PHY-level anomalies from spectrum analyzers or APs with spectrum-analysis features.

**Mitigations:**

- **PMF (802.11w)** to block spoofed deauth/disassoc frames. This does not stop physical-layer jamming.
- **Link diversity:** a second radio on a different band or technology (for example Wi-Fi plus cellular) so that a single-band jammer is insufficient.
- **Frequency hopping or spread-spectrum technologies** where the platform supports them (for example Bluetooth hopping, some proprietary links), which raise the effort needed to jam.
- **Autonomy and fail-safe behavior:** loss of link must lead to a safe state (controlled stop, hold, return to a safe location) as defined by the robot's safety design, regardless of the cause.
- **Physical measures:** shielding, directional antennas, and physical access control for the premises make sustained jamming harder.
- **Detection and alerting** so operators know a jamming or DoS event is occurring.

Satellite navigation (GNSS) used by outdoor mobile robots and drones is also vulnerable to jamming and spoofing. Use multi-sensor fusion with plausibility checks, and consider multi-constellation and authenticated-signal receivers where available.

---

### Safety and Security Interaction

Cybersecurity failures in robots can become safety failures. The relevant standards frameworks include:

| Standard / framework | Relevance |
| --- | --- |
| **IEC 62443** (series) | Industrial automation and control system security: zones and conduits, security levels, secure development lifecycle |
| **ISO/SAE 21434** | Road vehicle cybersecurity engineering (relevant for outdoor vehicle-class robots) |
| **IEC 61508 / ISO 13849** | Functional safety; safety functions must consider foreseeable misuse including security threats |
| **NIST SP 800-53, 800-82** | Security controls and guidance for operational technology |
| **ETSI EN 303 645** | Baseline security for consumer IoT devices |
| **EU Cyber Resilience Act and Radio Equipment Directive provisions** | Regulatory cybersecurity requirements for products with digital elements and radio equipment sold in the EU; check current applicability and dates |

Design guidance:

- Do not let a general-purpose wireless link carry a safety function unless it is implemented with a safety communication protocol using the **black channel** approach (end-to-end integrity checks, sequence numbers, timeouts) and the security of that channel is part of the safety case.
- Perform **threat analysis and risk assessment (TARA)** to identify attack paths that could cause hazardous behavior, and tie mitigations to those paths.
- Keep the **safety controller independent** of the network-facing software, so compromise of the application stack does not remove the ability to stop the robot.
- Apply **defense in depth** so that no single failure of a wireless security control leads directly to a hazardous state.

---

### Monitoring, Detection, and Response

#### What to Monitor

| Data source | Indicators |
| --- | --- |
| AP / controller logs | Authentication failures, deauth bursts, rogue/unknown BSSIDs, repeated association attempts |
| RADIUS logs | Failed EAP-TLS, certificate validation errors, revoked-cert attempts |
| Network flow data and firewall logs | New destinations, unusual ports, lateral scans, denied traffic spikes |
| Broker logs | Failed auth, ACL violations, unusual publish rates, unknown topics |
| Robot telemetry | Unexpected mode changes, command source changes, reboot loops, time jumps |
| Spectrum and RF data | Noise floor, interference, unexpected transmitters |
| Update and integrity logs | Failed signature checks, boot measurement mismatches |

#### Detection Techniques

- **WIDS/WIPS** to detect rogue APs, evil twins, deauth floods, and unauthorized clients.
- **Baseline-based anomaly detection** (rate of commands, geometry of movement, RSSI patterns). [Inference: behavior-based detection works best when the fleet's normal operation is regular and well characterized; false positive rates depend on the environment.]
- **Centralized logging** with tamper-resistant storage and time synchronization to correlate events.
- **Honeypot credentials or services** on the robot network as early-warning tripwires.

#### Incident Response Basics

1. **Detect and triage:** classify the event (rogue AP, credential theft, jamming, compromised robot).
2. **Contain:** quarantine affected robots (VLAN change, revoke certificate, block at the firewall) and move them to a safe state if needed.
3. **Eradicate and recover:** reflash from known-good signed images, rotate affected keys and passphrases, patch the exploited weakness.
4. **Review:** update threat model, detection rules, and runbooks. Practice the process with tabletop exercises.

Revocation must be fast and tested: the ability to disable one robot's identity without disturbing the rest of the fleet is a core operational capability.

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 500" width="900" height="500" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Secure Wireless Robot Fleet Architecture (svg_diagram)</title>
<rect width="900" height="500" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Secure Wireless Robot Fleet Architecture (svg_diagram)</text>
<rect x="20" y="45" width="230" height="400" rx="8" fill="#eef3fb" stroke="#2b4c7e" stroke-width="1.5" />
<text x="135" y="66" text-anchor="middle" font-weight="bold" fill="#111111">Robot</text>
<rect x="38" y="80" width="194" height="52" rx="6" fill="#ffffff" stroke="#2b4c7e" />
<text x="135" y="102" text-anchor="middle" fill="#111111">Secure boot + TPM</text>
<text x="135" y="120" text-anchor="middle" font-size="12" fill="#444444">device key, signed images</text>
<rect x="38" y="146" width="194" height="52" rx="6" fill="#ffffff" stroke="#2b4c7e" />
<text x="135" y="168" text-anchor="middle" fill="#111111">Safety controller</text>
<text x="135" y="186" text-anchor="middle" font-size="12" fill="#444444">independent of network stack</text>
<rect x="38" y="212" width="194" height="52" rx="6" fill="#ffffff" stroke="#2b4c7e" />
<text x="135" y="234" text-anchor="middle" fill="#111111">SROS 2 / mTLS client</text>
<text x="135" y="252" text-anchor="middle" font-size="12" fill="#444444">per-topic permissions</text>
<rect x="38" y="278" width="194" height="52" rx="6" fill="#ffffff" stroke="#2b4c7e" />
<text x="135" y="300" text-anchor="middle" fill="#111111">Supplicant (EAP-TLS)</text>
<text x="135" y="318" text-anchor="middle" font-size="12" fill="#444444">validates server cert</text>
<rect x="38" y="344" width="194" height="52" rx="6" fill="#ffffff" stroke="#2b4c7e" />
<text x="135" y="366" text-anchor="middle" fill="#111111">Radios (Wi-Fi + 5G)</text>
<text x="135" y="384" text-anchor="middle" font-size="12" fill="#444444">link diversity</text>
<rect x="300" y="45" width="270" height="400" rx="8" fill="#f7f7f7" stroke="#777777" stroke-dasharray="6 4" />
<text x="435" y="66" text-anchor="middle" font-weight="bold" fill="#111111">Wireless Infrastructure</text>
<rect x="320" y="80" width="230" height="52" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="435" y="102" text-anchor="middle" fill="#111111">WPA3-Enterprise APs</text>
<text x="435" y="120" text-anchor="middle" font-size="12" fill="#444444">PMF required, client isolation</text>
<rect x="320" y="146" width="230" height="52" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="435" y="168" text-anchor="middle" fill="#111111">RADIUS + internal CA</text>
<text x="435" y="186" text-anchor="middle" font-size="12" fill="#444444">cert issue, revocation, VLAN</text>
<rect x="320" y="212" width="230" height="52" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="435" y="234" text-anchor="middle" fill="#111111">WIDS / WIPS</text>
<text x="435" y="252" text-anchor="middle" font-size="12" fill="#444444">rogue AP, deauth detection</text>
<rect x="320" y="278" width="230" height="52" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="435" y="300" text-anchor="middle" fill="#111111">Firewall + NAC</text>
<text x="435" y="318" text-anchor="middle" font-size="12" fill="#444444">default-deny, segmentation</text>
<rect x="320" y="344" width="230" height="52" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="435" y="366" text-anchor="middle" fill="#111111">Private 5G core (optional)</text>
<text x="435" y="384" text-anchor="middle" font-size="12" fill="#444444">per-SIM identity, slices</text>
<rect x="620" y="45" width="260" height="400" rx="8" fill="#f6eefb" stroke="#6a1b9a" stroke-width="1.5" />
<text x="750" y="66" text-anchor="middle" font-weight="bold" fill="#111111">Control and Operations</text>
<rect x="638" y="80" width="224" height="52" rx="6" fill="#ffffff" stroke="#6a1b9a" />
<text x="750" y="102" text-anchor="middle" fill="#111111">MQTT broker (TLS + ACL)</text>
<text x="750" y="120" text-anchor="middle" font-size="12" fill="#444444">per-robot topic permissions</text>
<rect x="638" y="146" width="224" height="52" rx="6" fill="#ffffff" stroke="#6a1b9a" />
<text x="750" y="168" text-anchor="middle" fill="#111111">Fleet manager</text>
<text x="750" y="186" text-anchor="middle" font-size="12" fill="#444444">mTLS, RBAC, audit log</text>
<rect x="638" y="212" width="224" height="52" rx="6" fill="#ffffff" stroke="#6a1b9a" />
<text x="750" y="234" text-anchor="middle" fill="#111111">Teleop station</text>
<text x="750" y="252" text-anchor="middle" font-size="12" fill="#444444">operator MFA, authenticated signaling</text>
<rect x="638" y="278" width="224" height="52" rx="6" fill="#ffffff" stroke="#6a1b9a" />
<text x="750" y="300" text-anchor="middle" fill="#111111">Update server</text>
<text x="750" y="318" text-anchor="middle" font-size="12" fill="#444444">signed images, rollback protection</text>
<rect x="638" y="344" width="224" height="52" rx="6" fill="#ffffff" stroke="#6a1b9a" />
<text x="750" y="366" text-anchor="middle" fill="#111111">SIEM and monitoring</text>
<text x="750" y="384" text-anchor="middle" font-size="12" fill="#444444">logs, alerts, incident response</text>
<line x1="250" y1="106" x2="300" y2="106" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="570" y1="106" x2="620" y2="106" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="250" y1="304" x2="300" y2="304" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="570" y1="304" x2="620" y2="304" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />

<text x="450" y="472" text-anchor="middle" font-size="12" fill="`#333333`">Layered trust: radio auth, network segmentation, mTLS, per-topic authorization, signed software.</text>

<text x="450" y="490" text-anchor="middle" font-size="12" fill="`#333333`">The robot-resident safety controller remains independent of the wireless stack.</text>

</svg>

**Key Points**

- Every robot has a unique, hardware-protected identity, and every layer authenticates independently.
- The wireless link is treated as hostile, so security does not depend on radio secrecy or on a single shared passphrase.
- Segmentation and default-deny rules limit the damage from any one compromised device.
- Availability attacks are met with link diversity and fail-safe behavior, not only encryption.

---

### Implementation Examples

#### Example 1: Client Configuration for WPA3-Enterprise with EAP-TLS

```ini
# /etc/wpa_supplicant/wpa_supplicant-wlan0.conf  (illustrative)
ctrl_interface=/run/wpa_supplicant
update_config=0

network={
    ssid="FACTORY-AMR"
    key_mgmt=WPA-EAP-SHA256          # use WPA-EAP-SUITE-B-192 for the 192-bit suite
    eap=TLS
    identity="amr-07.robots.example.internal"
    ieee80211w=2                      # PMF required
    ca_cert="/etc/pki/robots/ca.pem"             # pinned CA for the RADIUS server
    domain_suffix_match="radius.example.internal" # verify RADIUS server name
    client_cert="/etc/pki/robots/amr-07.crt"
    private_key="/etc/pki/robots/amr-07.key"     # or a PKCS#11/TPM URI
    private_key_passwd=""
}
```

The `ca_cert` and `domain_suffix_match` lines are what defeat evil-twin credential harvesting. Omitting them leaves the client willing to authenticate to any server presenting a certificate from any trusted CA. Option names and supported key management values depend on wpa_supplicant version and driver support.

#### Example 2: Mosquitto Broker with mTLS and Topic ACLs

```conf
# /etc/mosquitto/conf.d/robots.conf
listener 8883
cafile   /etc/mosquitto/certs/ca.pem
certfile /etc/mosquitto/certs/broker.crt
keyfile  /etc/mosquitto/certs/broker.key
tls_version tlsv1.3
require_certificate true
use_identity_as_username true     # certificate CN becomes the username
allow_anonymous false
acl_file /etc/mosquitto/acl.conf
```

```conf
# /etc/mosquitto/acl.conf
# Each robot may only touch its own subtree. %u expands to the username (cert CN).
pattern write fleet/%u/state
pattern write fleet/%u/connection
pattern read  fleet/%u/orders

# Fleet manager identity has broader rights
user fleet-manager
topic read  fleet/+/state
topic read  fleet/+/connection
topic write fleet/+/orders
```

With this setup a compromised `amr-07` cannot read another robot's orders or publish orders to the fleet. Option names (such as `tls_version`) and ACL syntax vary across Mosquitto versions, so confirm against the installed version. Other brokers (EMQX, HiveMQ, NanoMQ) provide equivalent mechanisms with different configuration formats.

#### Example 3: Detecting Deauthentication Floods with a Monitor-Mode Capture

```bash
# Requires an interface that supports monitor mode and authorization to monitor your own network
sudo ip link set wlan1 down
sudo iw dev wlan1 set type monitor
sudo ip link set wlan1 up
sudo iw dev wlan1 set channel 36

# Count deauthentication frames per 10 s window (subtype 12 = deauth)
sudo timeout 10 tcpdump -i wlan1 -e -c 100000 \
  'type mgt subtype deauth' 2>/dev/null | wc -l
```

A burst of deauth frames, especially from a BSSID that does not match an authorized AP, is an alert condition. On networks with PMF enabled, forged frames are rejected by clients, but the flood still indicates hostile activity. Only run monitoring on networks you own or are explicitly authorized to test.

#### Example 4: Python mTLS Client Context

```python
import ssl

def make_mtls_context(ca_path: str, cert_path: str, key_path: str) -> ssl.SSLContext:
    ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)     # verifies server cert and hostname by default
    ctx.minimum_version = ssl.TLSVersion.TLSv1_3
    ctx.load_verify_locations(cafile=ca_path)         # trust only the fleet CA
    ctx.load_cert_chain(certfile=cert_path, keyfile=key_path)
    ctx.check_hostname = True
    ctx.verify_mode = ssl.CERT_REQUIRED
    return ctx
```

Never disable certificate verification (`verify_mode = CERT_NONE` or equivalents) to "make it work" in the field, because doing so removes the authentication that mTLS provides.

---

### Design Patterns Summary

| Pattern | Problem solved | Mechanism |
| --- | --- | --- |
| Unique per-device identity | Fleet-wide compromise from one stolen secret | Per-robot certificate with hardware-protected key |
| Mutual authentication | Rogue servers and rogue clients | EAP-TLS at link layer, mTLS at transport layer |
| Defense in depth | Single control failure | Independent controls at link, network, transport, application, and device layers |
| Default-deny segmentation | Lateral movement | VLANs, firewalls with allow-lists, client isolation |
| Least-privilege authorization | Over-broad access after authentication | Topic ACLs, SROS 2 permissions, RBAC |
| Authenticated, expiring, sequenced commands | Replay and injection | AEAD or signatures, sequence counters, short validity |
| Signed software and secure boot | Persistent compromise via firmware | Chain of trust, rollback protection |
| Fast revocation | Contain a compromised robot | CRL/OCSP, RADIUS and broker policy updates, firewall quarantine |
| Link redundancy with fail-safe | Jamming and DoS | Multi-radio, autonomy, safe-state behavior |
| Independent safety channel | Cyber compromise becoming physical harm | Safety controller isolated from network-facing software |
| Continuous monitoring | Undetected intrusion | WIDS/WIPS, logs, SIEM, anomaly detection |

---

### Testing and Validation

**Methods**

- **Threat modeling and TARA** (for example STRIDE per component) before deployment and at each significant change.
- **Wireless penetration testing** by authorized testers: handshake capture and cracking attempts (to validate passphrase strength or EAP configuration), rogue AP and evil twin tests against actual robot clients, deauth resilience checks, and client probing behavior.
- **Configuration audits:** verify cipher suites, PMF status, EAP server certificate validation, TLS versions, and broker ACLs against a baseline, ideally automated.
- **Network segmentation tests:** from a robot VLAN, attempt to reach the corporate LAN, other robots, and management interfaces, and confirm denial.
- **Fuzzing** of exposed protocol parsers (MQTT, custom UDP protocols, ROS 2 interfaces) and review of third-party library versions.
- **Red-team and tabletop exercises** that include a jammed link, a stolen robot, and a leaked credential.
- **Revocation drills:** revoke one robot's certificate and confirm it loses link access, broker access, and API access within the target time.
- **Update-channel tests:** try installing an unsigned or older image and verify rejection.
- **Safety-security integration checks:** simulate loss of authentication and replayed commands and confirm the robot reaches its defined safe state.

**Acceptance metrics**

| Metric | Why it matters |
| --- | --- |
| Percentage of robots with unique hardware-backed identity | Measures blast-radius reduction |
| Time to revoke a compromised robot | Incident containment capability |
| Time to detect rogue AP or deauth flood | Detection effectiveness |
| Percentage of services enforcing mTLS and ACLs | Coverage of authentication and authorization |
| Patch latency for critical wireless/firmware vulnerabilities | Exposure window |
| Segmentation test pass rate | Verification of default-deny design |
| Time to reach safe state on link loss or auth failure | Safety interaction |

---

### Common Pitfalls

- **Shared PSK across the whole fleet:** one leaked or reverse-engineered passphrase compromises every robot, and rotation requires touching every device.
- **EAP clients not validating the RADIUS server certificate:** enables credential theft through an evil twin. Always pin the CA and server name.
- **Relying on SSID hiding or MAC filtering** as access control.
- **Leaving WPA2/WPA3 transition mode or legacy rates enabled** indefinitely, which permits downgrade.
- **Disabling certificate verification** during development and shipping it to production.
- **Secrets baked into images or source repositories** (Wi-Fi passwords, API keys, private keys).
- **Default or shared credentials** on APs, brokers, cameras, and robot web interfaces.
- **ROS 2 running in `Permissive` mode** or without any security, with DDS ports reachable from the wireless network. Similarly, rosbridge or web UIs exposed without TLS and authentication.
- **Flat network** where robots, PLCs, corporate hosts, and guests share a subnet.
- **Unauthenticated industrial protocols over wireless** (for example Modbus/TCP) without a gateway or tunnel.
- **No replay protection** on command channels, or accepting commands without freshness checks.
- **Encryption without authorization:** an authenticated client can still publish to any topic if ACLs are missing.
- **Treating a wireless E-stop as a normal data message** rather than using a safety-rated protocol with heartbeats.
- **Long-lived certificates with no revocation process,** so a stolen robot stays trusted indefinitely.
- **Ignoring physical security:** exposed debug ports and unencrypted storage let an attacker extract keys from a stolen unit.
- **Unpatched wireless stacks and firmware,** especially in embedded modules that rarely receive updates.
- **Security that breaks real-time behavior unnoticed:** enabling encryption or per-packet authentication without measuring latency, then disabling it in the field. Measure overhead early and size hardware accordingly.
- **No monitoring:** attacks on the wireless layer are invisible without WIDS, logs, and baselines.
- **Fail-open behavior:** a robot that continues operating on stale credentials or without authentication when the RADIUS server or CA is unreachable. Define explicit failure behavior and test it.

---

**Conclusion**

Wireless security for robotics combines cryptographic protection of the link, strong per-device identity, strict network segmentation, authenticated and authorized application messaging, hardened devices, and continuous monitoring. Because radio is a shared and hostile medium, no single control suffices. EAP-TLS or WPA3 protects the link, mTLS and per-topic permissions protect services, signed boot and updates protect the software supply chain, and an independent safety controller together with link redundancy ensures that attacks on availability or on the network stack do not translate into unsafe motion. Validate the design through threat modeling, penetration testing, revocation drills, and monitoring metrics, and revisit it whenever the fleet, facility, or software changes.

**Related Topics**

- Public key infrastructure for device fleets (EST, SCEP, certificate lifecycle automation)
- TPM 2.0 and secure element integration for robots
- SROS 2 policy design and DDS-Security tuning
- IEC 62443 zones and conduits for robotic cells
- Threat analysis and risk assessment (TARA) for mobile robots
- Private 5G security architecture (SNPN, SIM provisioning, slice isolation)
- Wireless intrusion detection and rogue AP management
- Secure OTA update frameworks (TUF, Uptane, A/B partitions)
- Zero-trust architecture for OT networks
- Functional safety and cybersecurity co-engineering (black channel, safety protocols)
- GNSS spoofing and jamming resilience
- Secure teleoperation (WebRTC security, authenticated signaling, relay design)