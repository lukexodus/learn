## Wireless Security Considerations


### Overview

Industrial wireless networks extend Industrial Networks & Communication Protocols beyond physical cabling, connecting sensors, mobile assets, PLCs, HMIs, and gateways over radio. The shared medium means that anyone within radio range can attempt to observe or inject traffic, which changes the threat model compared with wired Ethernet or fieldbus segments. Unlike enterprise IT, industrial environments prioritize availability and safety, so security controls must not introduce unacceptable latency, jitter, or failure modes into deterministic control loops.

**Key Points**

- Radio is a broadcast medium: confidentiality, integrity, authentication, and availability must all be provided by explicit mechanisms, not by physical access control.
- Industrial wireless technologies (Wi-Fi/IEEE 802.11, WirelessHART, ISA100.11a, Bluetooth/BLE, Zigbee/IEEE 802.15.4, LoRaWAN, private LTE/5G, WIA-PA) each ship with different security primitives and different maturity.
- Long device lifecycles (10 to 20 years) mean legacy radios and weak cipher suites persist in the field.
- Denial of service at the physical layer (jamming) cannot be fully prevented by cryptography.
- Governing frameworks include IEC 62443, NIST SP 800-82, NIST SP 800-153 (Wi-Fi), and the Purdue reference model for segmentation.

---

### Threat Model

#### Attacker Capabilities

| Capability | Description | Typical Impact |
| --- | --- | --- |
| Passive eavesdropping | Capturing frames with a monitor-mode adapter or SDR | Loss of confidentiality, traffic analysis, key material capture |
| Active injection | Forging or replaying frames | Spoofed sensor values, command injection |
| Rogue access point / evil twin | Impersonating a legitimate SSID | Credential theft, man-in-the-middle |
| Deauthentication / disassociation | Forcing clients off the network | Availability loss, handshake capture |
| RF jamming | Overpowering the channel with noise | Denial of service, loss of control visibility |
| Physical device compromise | Extracting keys from a field device | Credential reuse across the fleet |
| Side-channel and supply-chain attacks | Malicious firmware, weak provisioning | Persistent backdoor |

#### Common Attack Classes

- **Eavesdropping and traffic analysis:** Even encrypted traffic leaks metadata such as frame sizes, timing, and periodicity, which can reveal process state.
- **Replay attacks:** Capturing a valid command (for example, a valve actuation) and retransmitting it later.
- **Man-in-the-middle (MITM):** Typically via rogue AP or compromised gateway.
- **Key recovery attacks:** Attacks on weak pre-shared keys (offline dictionary attacks against WPA2-PSK four-way handshakes) or flawed protocols (for example, KRACK against WPA2 key reinstallation, and FragAttacks affecting 802.11 frame aggregation and fragmentation).
- **Denial of service:** Jamming, deauthentication floods (mitigated by 802.11w), association floods, and battery-exhaustion attacks on low-power nodes.
- **Pivoting:** Using a compromised wireless endpoint to reach the control network.

---

### Security Properties and Mechanisms

#### Confidentiality

Encryption of payloads over the air. Common algorithms: AES-CCM (802.11i/WPA2, 802.15.4, WirelessHART), AES-GCM (WPA3 Enterprise 192-bit suite, GCMP-256), and AES-128 variants in LoRaWAN.

#### Integrity and Authenticity

Message integrity codes (MIC) detect modification. In AES-CCM, a CBC-MAC computes the authentication tag over header and payload:

$$T = \text{CBC-MAC}_K(\text{header} \,\|\, \text{payload})$$

The tag length (for example, 32, 64, or 128 bits in 802.15.4) trades off overhead against forgery resistance. Forgery probability for a random guess against an $n$-bit tag is approximately:

$$P_{forge} \approx 2^{-n}$$

Short tags (for example, 32 bits) are common in constrained networks and are weaker against brute-force forgery.

#### Replay Protection

Frame counters or nonces included in the cryptographic nonce. Receivers reject frames whose counter is not greater than the last seen value. Counter exhaustion and counter reset after power loss must be handled securely.

#### Authentication

- **Device authentication:** Pre-shared keys, X.509 certificates (EAP-TLS), or join keys (WirelessHART, LoRaWAN AppKey).
- **Network authentication:** IEEE 802.1X with RADIUS for Wi-Fi.
- **Mutual authentication** is preferred so that devices also verify the network.

#### Availability

Frequency diversity (channel hopping), spatial diversity (redundant APs and mesh paths), monitoring, and spectrum management. Cryptography does not protect against jamming.

---

### Technology-Specific Security

#### IEEE 802.11 (Wi-Fi)

| Generation | Authentication | Encryption | Notes |
| --- | --- | --- | --- |
| WEP | Shared key | RC4 | Broken; never use |
| WPA (TKIP) | PSK / 802.1X | RC4 + TKIP | Deprecated |
| WPA2 | PSK / 802.1X | AES-CCMP | Vulnerable to offline PSK cracking and KRACK on unpatched devices |
| WPA3-Personal | SAE (Dragonfly) | AES-CCMP/GCMP | Resists offline dictionary attacks; forward secrecy |
| WPA3-Enterprise | 802.1X | AES-GCMP-256 (192-bit mode) | Suited for high-security environments |

Key recommendations:

- Prefer WPA3-Enterprise with EAP-TLS (mutual certificate authentication). Behavior of WPA3 transition modes may vary by vendor firmware.
- Enable Protected Management Frames (IEEE 802.11w), which are mandatory in WPA3, to resist deauthentication attacks.
- Disable WPS, legacy rates, and open or WEP SSIDs.
- Use unique per-device credentials rather than a shared PSK.

#### WirelessHART (IEC 62591)

WirelessHART is a TDMA-based, channel-hopping mesh built on IEEE 802.15.4 at 2.4 GHz. Security is mandatory and cannot be disabled.

- **Link layer:** AES-128 in CCM mode with a 4-byte MIC, hop-by-hop, using a Network Key shared by all devices.
- **Network layer:** End-to-end AES-128 CCM between the device and the Network Manager using a per-session Session Key.
- **Join process:** Devices use a Join Key to authenticate with the Network Manager and receive the network key and session keys.
- **Key management** is centralized in the Network Manager and Security Manager.
- Provisioning is typically done over a wired or short-range maintenance connection to protect the Join Key.

#### ISA100.11a (IEC 62734)

- Based on 802.15.4 with TDMA, channel hopping, and optional frequency slow hopping.
- Uses AES-128 CCM at the data link layer and optional end-to-end security at the transport layer.
- Join process uses symmetric or asymmetric credentials, with a Security Manager providing key distribution.
- Supports IPv6 (6LoWPAN) and tunneling of other protocols.

#### Bluetooth and BLE

- LE Secure Connections uses ECDH on P-256 for key agreement; legacy pairing is weaker.
- Pairing methods vary in MITM protection: Just Works provides none, while Passkey Entry and Numeric Comparison provide MITM protection.
- BLE advertising is unauthenticated and can leak device identity unless Resolvable Private Addresses are used.

#### Zigbee

- 128-bit AES-CCM* with a Network Key and optional Link Keys.
- Weak points: default Trust Center link keys (for example, the well-known "ZigBeeAlliance09" key) and transport of the network key in the clear during joining in older deployments.
- Prefer install codes for unique per-device join credentials.

#### LoRaWAN

- Two session keys: NwkSKey (network integrity) and AppSKey (end-to-end payload confidentiality), derived from the root keys during OTAA (Over-The-Air Activation).
- Prefer OTAA over ABP (Activation By Personalization), since ABP uses static session keys and has frame counter reset issues.
- Duty-cycle limits and low data rates constrain the use of larger security overheads.

#### Private LTE and 5G

- SIM/USIM-based mutual authentication (EPS-AKA, 5G-AKA, EAP-AKA').
- 5G adds SUCI (concealed subscriber identity), per-slice isolation, and optional user-plane integrity protection.
- In private deployments, the operator controls the core, so SIM provisioning, key storage (secure element or eSIM), and core network hardening become the operator's responsibility.

---

### Network Architecture and Segmentation

Wireless networks must be placed within a defense-in-depth architecture aligned with the Purdue Model and IEC 62443 zones and conduits.

```mermaid
flowchart TD
    subgraph L0["Level 0-1: Field / Control"]
        WS1["Wireless Sensors"]
        WS2["Mobile Robots / AGVs"]
        GW["Wireless Gateway"]
    end
    subgraph L2["Level 2-3: Supervisory / Operations"]
        PLC["PLC / DCS"]
        SCADA["SCADA / Historian"]
        RAD["RADIUS / PKI"]
        WIDS["WIDS / Wireless Controller"]
    end
    subgraph DMZ["Level 3.5: Industrial DMZ"]
        FW["Industrial Firewall"]
        JUMP["Jump Host / Data Diode"]
    end
    subgraph L4["Level 4-5: Enterprise"]
        IT["Enterprise IT"]
    end

    WS1 -- "802.15.4 / AES-CCM" --> GW
    WS2 -- "802.11 / WPA3-Ent" --> WIDS
    GW --> PLC
    WIDS --> RAD
    WIDS --> FW
    PLC --> SCADA
    SCADA --> FW
    FW --> JUMP
    JUMP --> IT
```

Design principles:

- **Dedicated SSIDs/VLANs** per function (control, maintenance, guest, voice), with no bridging between them.
- **Firewall between wireless and control zones** with default-deny, allowing only specific protocols, ports, and endpoints (for example, only Modbus/TCP or OPC UA to specific PLCs).
- **Terminate wireless gateways in a controlled zone**, never directly on a flat control network.
- **Guest and contractor access** isolated from industrial zones with no route to Level 0-3.
- **Application-layer protection** (for example, OPC UA Security Policies, TLS) to avoid relying solely on link-layer encryption.

---

### Key Management

Weak key management defeats strong ciphers.

| Practice | Rationale |
| --- | --- |
| Unique per-device credentials | A single compromised device does not expose the fleet |
| Hardware-backed key storage (TPM, secure element) | Resists physical extraction |
| Key rotation schedules | Limits exposure window |
| Secure provisioning channel | Join keys and install codes are high-value |
| Certificate lifecycle management (PKI) | Revocation (CRL/OCSP) and renewal for EAP-TLS devices |
| Key destruction at decommissioning | Prevents reuse from discarded hardware |

Example 802.1X/EAP-TLS validation flow:

```mermaid
sequenceDiagram
    participant S as Supplicant (Device)
    participant A as Access Point (Authenticator)
    participant R as RADIUS Server
    participant C as Certificate Authority
    S->>A: EAPOL-Start
    A->>S: EAP-Request/Identity
    S->>A: EAP-Response/Identity
    A->>R: RADIUS Access-Request (EAP)
    R->>S: TLS handshake via AP (server cert)
    S->>R: Client certificate
    R->>C: Validate chain / revocation status
    C-->>R: Valid
    R->>A: Access-Accept + MSK
    A->>S: EAP-Success
    Note over S,A: 4-way handshake derives PTK from MSK
```

---

### Physical and RF Layer Considerations

#### Jamming and Interference

- Intentional jamming and unintentional interference (microwave ovens, neighboring networks, other ISM-band systems) both degrade availability.
- Mitigations: channel hopping, mesh redundancy, antenna directionality, spectrum analysis, and, where safety-critical, a wired fallback path.
- Co-existence planning among Wi-Fi, Bluetooth, and 802.15.4 in the shared 2.4 GHz band reduces self-inflicted denial of service.

#### Coverage Control

- Tune transmit power and antenna patterns to limit signal leakage beyond the facility perimeter.
- Site surveys should document both coverage and leakage. Perfect containment is generally not achievable, so security should not depend on it.

#### Link Budget and Attacker Range

Free-space path loss illustrates why attackers with directional antennas can operate well beyond intended coverage:

$$FSPL(dB) = 20\log_{10}(d) + 20\log_{10}(f) + 32.44$$

where $d$ is distance in km and $f$ is frequency in MHz. A high-gain antenna on the attacker's side adds directly to the received signal, extending the effective range [Inference: actual range depends on environment, obstructions, and receiver sensitivity].

---

### Monitoring and Detection

- **Wireless Intrusion Detection/Prevention (WIDS/WIPS):** Detect rogue APs, evil twins, deauthentication floods, unauthorized clients, and misconfigured devices.
- **Spectrum analysis:** Identify persistent interference or jamming signatures.
- **Logging and SIEM integration:** Forward RADIUS, controller, and gateway logs. Alert on repeated authentication failures, new MAC addresses, and abnormal join requests.
- **Protocol-aware anomaly detection:** Monitor industrial protocol behavior (unexpected function codes, new talkers) across the wireless-to-wired boundary.
- **Baseline behavior:** Industrial traffic is usually periodic and predictable, which makes deviations easier to detect than in enterprise IT.

Example: detecting a deauthentication flood using Scapy-style frame counting (illustrative sketch for defensive monitoring on an authorized monitor-mode interface):

```python
from scapy.all import sniff, Dot11Deauth
from collections import defaultdict
import time

WINDOW = 10          # seconds
THRESHOLD = 30       # deauth frames per window per source
counts = defaultdict(list)

def handle(pkt):
    if pkt.haslayer(Dot11Deauth):
        src = pkt.addr2
        now = time.time()
        counts[src] = [t for t in counts[src] if now - t < WINDOW]
        counts[src].append(now)
        if len(counts[src]) > THRESHOLD:
            print(f"[ALERT] Possible deauth flood from {src}: "
                  f"{len(counts[src])} frames/{WINDOW}s")

sniff(iface="wlan0mon", prn=handle, store=False)
```

Thresholds should be tuned per environment, and behavior depends on driver and adapter capabilities.

---

### Governance, Standards, and Compliance

| Standard / Guidance | Relevance |
| --- | --- |
| IEC 62443 (2-1, 3-3, 4-2) | Security program, system requirements (security levels), component requirements |
| NIST SP 800-82 | Guide to ICS security, including wireless considerations |
| NIST SP 800-153 | Guidelines for securing wireless LANs |
| IEEE 802.11i / 802.11w / 802.1X | Wi-Fi security, management frame protection, port-based access control |
| ISA-100.11a, IEC 62591 | Wireless field networks with built-in security |
| NERC CIP, NIS2 | Sector regulations that may apply (jurisdiction-dependent) |

IEC 62443 security levels (SL 1 to SL 4) classify protection against increasingly capable adversaries. Wireless links often form conduits that must be assessed against the target SL of the zones they connect.

---

### Example: Hardening a Wi-Fi Deployment for Mobile Operator Panels

**Scenario:** Wireless HMI tablets used by maintenance staff to access a SCADA server.

1. **Authentication:** WPA3-Enterprise (or WPA2-Enterprise where required) with EAP-TLS. Device certificates issued by an internal CA, stored in the tablet's hardware keystore.
2. **Segmentation:** A dedicated SSID mapped to a maintenance VLAN. A firewall policy permits only HTTPS/OPC UA from the tablets to the SCADA server's specific IP and ports.
3. **Management frame protection:** 802.11w set to required.
4. **Application security:** Role-based access control on the SCADA application and TLS on the application session, so link-layer compromise does not expose operator actions.
5. **Monitoring:** WIDS enabled on all APs, RADIUS logs forwarded to SIEM, alerts on rogue SSIDs mimicking the maintenance SSID.
6. **Lifecycle:** Certificates revoked immediately upon device loss; firmware patch cadence tracked for APs and clients.

**Example hostapd-style Enterprise configuration fragment** (illustrative; exact options depend on hostapd version and driver):

```plaintext
interface=wlan0
ssid=PLANT-MAINT
wpa=2
wpa_key_mgmt=WPA-EAP-SHA256
rsn_pairwise=CCMP
ieee80211w=2
ieee8021x=1
auth_server_addr=10.10.20.5
auth_server_port=1812
auth_server_shared_secret=<REDACTED>
disassoc_low_ack=0
wps_state=0
ignore_broadcast_ssid=0
```

Hiding the SSID (`ignore_broadcast_ssid`) is not a meaningful security control, since the name is revealed in probe and association frames.

---

### Common Pitfalls

- Using a single shared PSK across all devices and never rotating it.
- Leaving default keys or credentials (for example, Zigbee default Trust Center link key, vendor default Join Keys).
- Assuming that proprietary or "obscure" radio protocols are secure without cryptographic review.
- Flat networks where a compromised wireless node can reach PLCs directly.
- Enabling security features that increase latency beyond control-loop tolerances without testing.
- Neglecting patching of wireless infrastructure, since field devices are often not updated.
- Relying on MAC filtering or SSID hiding as primary defenses.
- Ignoring physical security of access points and gateways, which can be tampered with or replaced.

---

### Best-Practice Checklist

- Inventory all wireless devices, radios, and gateways (including unauthorized ones).
- Perform a threat and risk assessment mapped to IEC 62443 zones and conduits.
- Use the strongest authentication supported (EAP-TLS, WPA3, per-device keys).
- Enforce segmentation and default-deny firewall policies at wireless boundaries.
- Enable management frame protection and disable legacy protocols.
- Protect key material in hardware where possible; plan rotation and revocation.
- Deploy WIDS/WIPS and spectrum monitoring; integrate with SIEM.
- Test performance with security enabled to confirm determinism requirements are met.
- Maintain a patch and firmware update process for radios and gateways.
- Conduct periodic wireless penetration tests and site surveys by authorized personnel.
- Document incident response procedures, including a manual or wired fallback when wireless is degraded.

**Conclusion**

Wireless security in industrial environments is a layered discipline. Strong link-layer cryptography, mutual authentication, and managed keys protect confidentiality and integrity, while segmentation, monitoring, RF engineering, and redundancy address availability and containment. Because cryptography cannot stop jamming and because devices live for decades, effective programs combine technology selection, lifecycle management, and governance aligned with IEC 62443 and NIST guidance.

**Related Topics**

- IEC 62443 zones, conduits, and security levels
- IEEE 802.1X, RADIUS, and PKI for industrial devices
- WirelessHART and ISA100.11a network management and join procedures
- Private 5G/LTE security architecture for factories
- OPC UA security policies and certificate management
- Wireless intrusion detection and spectrum analysis tooling
- RF site surveys and coexistence planning in the 2.4 GHz and 5 GHz bands
- Industrial DMZ design and secure remote access
- Secure firmware updates and device lifecycle management
- Wireless penetration testing methodology for OT environments